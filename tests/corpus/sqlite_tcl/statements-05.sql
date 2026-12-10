-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
SELECT * FROM t1 JOIN t2 USING (y) JOIN t3 USING(x);
--#
SELECT * FROM t1 NATURAL JOIN t2 NATURAL JOIN t3;
--#
CREATE TABLE t1(a,x,y);
--#
INSERT INTO t1 VALUES(1,91,92);
--#
INSERT INTO t1 VALUES(2,93,94);
--#
CREATE TABLE t2(b,y,z);
--#
INSERT INTO t2 VALUES(3,92,93);
--#
INSERT INTO t2 VALUES(4,94,95);
--#
CREATE TABLE t3(c,x,z);
--#
INSERT INTO t3 VALUES(5,91,93);
--#
INSERT INTO t3 VALUES(6,99,95);
--#
SELECT * FROM t1 JOIN t2 NATURAL JOIN t3;
--#
SELECT * FROM t1 JOIN t2 USING(y) NATURAL JOIN t3;
--#
SELECT * FROM t1 NATURAL JOIN t2 JOIN t3 USING(x,z);
--#
SELECT * FROM t1 NATURAL JOIN t2 JOIN t3 USING(x);
--#
SELECT * FROM t1 NATURAL JOIN t2 JOIN t3 USING(z);
--#
SELECT * FROM
         (SELECT 1 AS a, 91 AS x, 92 AS y UNION SELECT 2, 93, 94)
         NATURAL JOIN t2 NATURAL JOIN t3
--#
SELECT * FROM t1 NATURAL JOIN
         (SELECT 3 AS b, 92 AS y, 93 AS z UNION SELECT 4, 94, 95)
         NATURAL JOIN t3
--#
SELECT * FROM t1 NATURAL JOIN t2 NATURAL JOIN
         (SELECT 5 AS c, 91 AS x, 93 AS z UNION SELECT 6, 99, 95)
--#
SELECT b, d FROM t1 FULL OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT a, c FROM t1 FULL OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT * FROM t1 FULL OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c
     WHERE b=c
     ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c
     WHERE b>0
     ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c
     WHERE b>0 OR b IS NULL
     ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c AND b>3 AND c>4
     ORDER BY coalesce(b,c,0);
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c AND b>3 WHERE c>4
     ORDER BY coalesce(b,c,0);
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c WHERE b>3 AND c>4
     ORDER BY coalesce(b,c,0);
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c WHERE b>3 OR c>4
     ORDER BY coalesce(b,c,0);
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c AND (b>3 OR c>4)
     ORDER BY coalesce(b,c,0);
--#
SELECT * FROM t1 RIGHT OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT * FROM dual JOIN t1 ON true RIGHT OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT t1.*, t2.* 
      FROM t2 LEFT JOIN (dual JOIN t1 ON true) ON b=c ORDER BY +b;
--#
SELECT * FROM dual CROSS JOIN t1 RIGHT OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT dual.*, t1.*, t2.*
      FROM t1 CROSS JOIN dual RIGHT OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT * FROM t1 LEFT OUTER JOIN t2 ON b=c ORDER BY +b;
--#
SELECT * FROM t1 FULL OUTER JOIN t2 ON b=c AND a=1 ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c AND a=1 ORDER BY +b;
--#
SELECT * FROM t1 FULL OUTER JOIN t2 ON b=c WHERE a=1 ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c WHERE a=1 ORDER BY +b;
--#
SELECT * FROM t1 FULL OUTER JOIN t2 ON b=c
     WHERE a=1 OR a IS NULL ORDER BY +b;
--#
SELECT t1.*, t2.* FROM t2 FULL OUTER JOIN t1 ON b=c
     WHERE a=1 OR a IS NULL ORDER BY +b;
--#
SELECT * FROM t1 FULL OUTER JOIN t2 ON b=c WHERE a IS NULL ORDER BY +d;
--#
SELECT * FROM t1 FULL OUTER JOIN t2 ON b=c AND d<=0 ORDER BY +b, +d;
--#
SELECT a, b, c, d
      FROM t2 FULL OUTER JOIN t1 ON b=c AND d<=0 ORDER BY +b, +d;
--#
SELECT a, b, c, d
      FROM t2 FULL OUTER JOIN t1 ON b=c AND d<=0
     ORDER BY +b, +d LIMIT 2 OFFSET 2
--#
CREATE INDEX t2x ON t2(x);
--#
SELECT avg(DISTINCT b) FROM (SELECT * FROM t2 LEFT RIGHT JOIN t1 ON c);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY AUTOINCREMENT,b,c,d,e,f,g,h,j,k,l,m,n,o,p,q,r,s);
--#
CREATE INDEX t1x1 ON t1(g+h,j,k);
--#
CREATE INDEX t1x2 ON t1(b);
--#
INSERT INTO t1 VALUES(1,2,3),(4,5,6);
--#
CREATE TABLE t2(d int, e int);
--#
INSERT INTO t2 VALUES(3,333),(4,444);
--#
CREATE TABLE t3(f int, g int);
--#
PRAGMA automatic_index=off;
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, a INT);
--#
CREATE TABLE t2(id INTEGER PRIMARY KEY, b INT);
--#
CREATE TABLE t3(id INTEGER PRIMARY KEY, c INT);
--#
CREATE TABLE t4(id INTEGER PRIMARY KEY, d INT);
--#
CREATE TABLE t5(id INTEGER PRIMARY KEY, e INT);
--#
CREATE TABLE t6(id INTEGER PRIMARY KEY, f INT);
--#
CREATE TABLE t7(id INTEGER PRIMARY KEY, g INT);
--#
CREATE TABLE t8(id INTEGER PRIMARY KEY, h INT);
--#
INSERT INTO t1 SELECT value, 1 FROM generate_series(1,256) WHERE value & 1;
--#
INSERT INTO t2 SELECT value, 1 FROM generate_series(1,256) WHERE value & 2;
--#
INSERT INTO t3 SELECT value, 1 FROM generate_series(1,256) WHERE value & 4;
--#
INSERT INTO t4 SELECT value, 1 FROM generate_series(1,256) WHERE value & 8;
--#
INSERT INTO t5 SELECT value, 1 FROM generate_series(1,256) WHERE value & 16;
--#
INSERT INTO t6 SELECT value, 1 FROM generate_series(1,256) WHERE value & 32;
--#
INSERT INTO t7 SELECT value, 1 FROM generate_series(1,256) WHERE value & 64;
--#
INSERT INTO t8 SELECT value, 1 FROM generate_series(1,256) WHERE value & 128;
--#
CREATE TABLE t9 AS
    SELECT id, h, g, f, e, d, c, b, a
      FROM t1
      NATURAL FULL JOIN t2
      NATURAL FULL JOIN t3
      NATURAL FULL JOIN t4
      NATURAL FULL JOIN t5
      NATURAL FULL JOIN t6
      NATURAL FULL JOIN t7
      NATURAL FULL JOIN t8;
--#
SELECT count(*) FROM t9;
--#
SELECT id, count(*) FROM t9 GROUP BY id HAVING count(*)!=1;
--#
UPDATE t9 SET a=0 WHERE a IS NULL;
--#
UPDATE t9 SET b=0 WHERE b IS NULL;
--#
UPDATE t9 SET c=0 WHERE c IS NULL;
--#
UPDATE t9 SET d=0 WHERE d IS NULL;
--#
UPDATE t9 SET e=0 WHERE e IS NULL;
--#
UPDATE t9 SET f=0 WHERE f IS NULL;
--#
UPDATE t9 SET g=0 WHERE g IS NULL;
--#
UPDATE t9 SET h=0 WHERE h IS NULL;
--#
SELECT count(*) FROM t9 WHERE id=128*h+64*g+32*f+16*e+8*d+4*c+2*b+a;
--#
SELECT * FROM t9 WHERE id<>128*h+64*g+32*f+16*e+8*d+4*c+2*b+a;
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, a, b);
--#
INSERT INTO t1 VALUES(1,5555,4);
--#
SELECT a FROM t1 NATURAL RIGHT JOIN t1 WHERE a=5555 OR (1,b)==(SELECT 2 IN (2,2),4);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT, c TEXT, d REAL);
--#
INSERT INTO t1 VALUES(1,'A','aa',2.5);
--#
SELECT * FROM t1 AS t2 NATURAL RIGHT JOIN t1 AS t3
   WHERE (a,b) IN (SELECT rowid, b FROM t1);
--#
CREATE TABLE t1(a INT PRIMARY KEY, b TEXT, c TEXT, d INT) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(15,'xray','baker',42);
--#
SELECT value, t1.* FROM json_each('7') NATURAL RIGHT JOIN t1
   WHERE (a,b) IN (SELECT a, b FROM t1);
--#
INSERT INTO t1 VALUES(0,NULL),(1,2);
--#
SELECT value, t1.* FROM json_each('17') NATURAL RIGHT JOIN t1
   WHERE (a,b) IN (SELECT rowid, b FROM t1);
--#
SELECT value, t1.* FROM json_each('null') NATURAL RIGHT JOIN t1
   WHERE (a,b) IN (SELECT rowid, b FROM t1);
--#
CREATE TABLE a(key TEXT);
--#
INSERT INTO a(key) VALUES('a'),('b');
--#
SELECT quote(a.key), b.value
    FROM a RIGHT JOIN json_each('["a","c"]') AS b ON a.key=b.value;
--#
CREATE TABLE t1(a INT, b INT, c INT, d INT);
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<10)
    INSERT INTO t1(a,b,c,d) SELECT x, x+100, x+200, x+300 FROM c;
--#
INSERT INTO t2(b,x) SELECT b, a FROM t1 WHERE a%2=0;
--#
INSERT INTO t3(c,y) SELECT c, a FROM t1 WHERE a%3=0;
--#
CREATE TABLE t4(d INT, z INT);
--#
INSERT INTO t4(d,z) SELECT d, a FROM t1 WHERE a%5=0;
--#
CREATE INDEX t4d ON t4(d);
--#
INSERT INTO t1(a,b,c,d) VALUES
    (96,NULL,296,396),
    (97,197,NULL,397),
    (98,198,298,NULL),
    (99,NULL,NULL,NULL);
--#
INSERT INTO sqlite_stat1 VALUES('t4','t4d','20 1');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3c','32 1');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2b','48 1');
--#
INSERT INTO sqlite_stat1 VALUES('t1',NULL,'100');
--#
WITH t0 AS MATERIALIZED (
    SELECT t1.*, t2.*, t3.*
      FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
        RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  )
  SELECT * FROM t0 FULL JOIN t4 ON t0.a=t4.d AND t4.z>0
   ORDER BY coalesce(t0.a, t0.y+200, t4.d);
--#
WITH t0 AS MATERIALIZED (
    SELECT t1.*, t2.*, t3.*
      FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
        RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  )
  SELECT * FROM t0 LEFT RIGHT JOIN t4 ON t0.a=t4.d AND t4.z>0
   ORDER BY coalesce(t0.a, t0.y+200, t4.d);
--#
EXPLAIN QUERY PLAN
  WITH t0 AS MATERIALIZED (
    SELECT t1.*, t2.*, t3.*
      FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
        RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  )
  SELECT * FROM t0 FULL JOIN t4 ON t0.a=t4.d AND t4.z>0
   ORDER BY coalesce(t0.a, t0.y+200, t4.d);
--#
CREATE TABLE t3(e INT, f INT);
--#
INSERT INTO t3 VALUES(5, 6);
--#
SELECT *
    FROM t3 LEFT JOIN t2 ON true
            JOIN t1 ON (t3.e IS t2.c);
--#
SELECT *
    FROM t3 LEFT JOIN t2 ON true
            JOIN t1 ON (t3.e IS NOT DISTINCT FROM t2.c);
--#
INSERT INTO t1 VALUES(1,'E','bb',NULL),(2,NULL,NULL,NULL);
--#
SELECT * FROM t1 NATURAL RIGHT JOIN t1 AS t2 WHERE (a,b) IN (SELECT a+0, b FROM t1);
--#
CREATE TABLE t1(c0 INT UNIQUE);
--#
CREATE TABLE t2(c0);
--#
CREATE TABLE t2i(c0 INT);
--#
CREATE TABLE t3(c0 INT);
--#
INSERT INTO t2i VALUES(2);
--#
SELECT DISTINCT t1.c0, t3.c0
    FROM t2 NATURAL JOIN t1 RIGHT JOIN t3 ON t1.c0;
--#
SELECT t1.c0, t3.c0
    FROM t2 NATURAL JOIN t1 RIGHT JOIN t3 ON t1.c0;
--#
SELECT DISTINCT t1.c0, t3.c0
    FROM t2 NATURAL CROSS JOIN t1 RIGHT JOIN t3 ON t1.c0;
--#
SELECT t1.c0, t3.c0
    FROM t1 NATURAL CROSS JOIN t2 RIGHT JOIN t3 ON t1.c0;
--#
SELECT DISTINCT t1.c0, t3.c0
    FROM t2i NATURAL JOIN t1 RIGHT JOIN t3 ON t1.c0;
--#
SELECT DISTINCT +t1.c0, t3.c0
    FROM t2 NATURAL JOIN t1 RIGHT JOIN t3 ON t1.c0;
--#
SELECT DISTINCT +t1.c0, t3.c0
    FROM t1 NATURAL CROSS JOIN t2 RIGHT JOIN t3 ON t1.c0;
--#
SELECT DISTINCT t1.c0, t3.c0
    FROM t2 NATURAL JOIN t1 RIGHT JOIN t3 ON t1.c0<>0;
--#
INSERT INTO t2 VALUES(0),(1),(2);
--#
SELECT * FROM t1 RIGHT JOIN t2 ON (a=b) WHERE 99+(b+1)!=99;
--#
CREATE INDEX t2b ON t2(b+1) WHERE b IS NOT NULL;
--#
INSERT INTO t2 VALUES(1, 3, 'not-4');
--#
SELECT b, d FROM t1 RIGHT JOIN t2 WHERE (b+0)=1 AND d!=4;
--#
CREATE INDEX i2 ON t2((b+0), d);
--#
CREATE INDEX i2 ON t2((b+0), d) WHERE d IS NOT NULL;
--#
CREATE TABLE t1(a INT);  INSERT INTO t1 VALUES(0),(1);
--#
CREATE TABLE t2(a INT);  INSERT INTO t2 VALUES(0),(2);
--#
CREATE TABLE t3(a INT);  INSERT INTO t3 VALUES(0),(3);
--#
CREATE TABLE t0(t TEXT, u TEXT);  INSERT INTO t0 VALUES('t', 'u');
--#
CREATE TABLE t1(v TEXT, w TEXT);  INSERT INTO t1 VALUES('v', 'w');
--#
CREATE TABLE t2(x TEXT, y TEXT);  INSERT INTO t2 VALUES('x', 'y');
--#
SELECT * FROM t0 JOIN t1 ON (t2.x NOTNULL) LEFT JOIN t2 ON false;
--#
SELECT * FROM t0 JOIN t1 ON (t2.x NOTNULL) LEFT JOIN t2 ON false
   WHERE t2.y ISNULL;
--#
CREATE TABLE t0(a TEXT, b TEXT, c TEXT);
--#
CREATE VIEW v0 AS SELECT 'xyz' AS d;
--#
SELECT * FROM v0 RIGHT JOIN t1 ON t1.a<>'' INNER JOIN t0 ON t0.c<>'';
--#
SELECT * FROM v0 RIGHT JOIN t1 ON t1.a<>'' INNER JOIN t0 ON t0.c<>'' WHERE b ISNULL;
--#
CREATE TABLE y0(a INT);
--#
CREATE TABLE y1(b INT); INSERT INTO y1 VALUES(1), (2);
--#
CREATE TABLE y2(c INT); INSERT INTO y2 VALUES(3), (4);
--#
SELECT * FROM y0 RIGHT JOIN y1 ON true INNER JOIN y2 ON true WHERE y2.c!=99 AND y2.c!=98;
--#
CREATE TABLE t2(y INT);
--#
CREATE TABLE t3(z INT);
--#
INSERT INTO t3 VALUES(20),(30);
--#
SELECT * FROM t1 LEFT JOIN t2 ON true JOIN t3 ON t2.y IS NOT NULL;
--#
SELECT * FROM t1 LEFT JOIN t2 ON true JOIN t3 ON t2.y IS NOT NULL
   WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600);
--#
CREATE TABLE t4(x TEXT);
--#
CREATE TABLE t5(y TEXT);
--#
CREATE TABLE t6(z TEXT);
--#
INSERT INTO t4 VALUES('a'), ('b');
--#
INSERT INTO t5 VALUES('b'), ('c');
--#
INSERT INTO t6 VALUES('a'), ('d');
--#
SELECT * FROM t4 LEFT JOIN t5 ON x=y LEFT JOIN t6 ON (x=z) ORDER BY +x;
--#
SELECT * FROM t4 LEFT JOIN t5 ON x=y LEFT JOIN t6 ON (x=z)
   WHERE t5.y!='x' AND t4.x!='x';
--#
CREATE TABLE t3(c TEXT);
--#
INSERT INTO t2(b) VALUES ('x');
--#
INSERT INTO t3(c) VALUES ('y'), ('z');
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true LEFT JOIN t3 ON a<>'';
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true LEFT JOIN t3 ON a<>'' WHERE c IS NULL;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true JOIN t3 ON a<>'' WHERE c IS NULL;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true JOIN t3 ON a<>'';
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true LEFT JOIN t3 ON a<>'' WHERE c<>'';
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true LEFT JOIN t3 ON a<>'' WHERE c IS NOT NULL;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true JOIN t3 ON a<>'' WHERE c<>'';
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true JOIN t3 ON a<>'' WHERE c IS NOT NULL;
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, x INT, y INT);
--#
CREATE TABLE t2(z INT);
--#
INSERT INTO t1(id,x,y) VALUES(1, 0, 0);
--#
SELECT 99=id AND 0=y AS "truth" FROM t2 RIGHT JOIN t1 ON true;
--#
SELECT (99, 0)==(id, y) AS "truth" FROM t2 RIGHT JOIN t1;
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE 99=id AND 0=y;
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE 99=+id AND 0=y;
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE (99, 0)==(id,y);
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE (99, 0)==(+id,y);
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE 1=id AND 0=y;
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE 1=+id AND 0=y;
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE (1, 0)==(id,y);
--#
SELECT * FROM t2 RIGHT JOIN t1 WHERE (1, 0)==(+id,y);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b INT);
--#
INSERT INTO t3(a,b) VALUES(1, 3);
--#
SELECT t3.a FROM t4 RIGHT JOIN t3 ON (x=a) WHERE (b, 4)=(SELECT 3, 4);
--#
SELECT t3.a FROM t4 RIGHT JOIN t3 ON (x=a) WHERE (b, 4) IS (SELECT 3, 4);
--#
CREATE TABLE t1(a BOOLEAN); INSERT INTO t1 VALUES (false);
--#
CREATE TABLE t2(x INT);     INSERT INTO t2 VALUES (0);
--#
SELECT *, x NOTNULL, (x NOTNULL)=a FROM t2 RIGHT JOIN t1 ON true WHERE (x NOTNULL)=a;
--#
INSERT INTO t3 VALUES('t3value');
--#
SELECT *, x NOTNULL, (x NOTNULL)=a FROM t2 RIGHT JOIN t1 ON true INNER JOIN t3 ON (x NOTNULL)=a;
--#
CREATE VIRTUAL TABLE rtree1 USING rtree(a, x1, x2);
--#
INSERT INTO rtree1 VALUES(0, 0, 0);
--#
SELECT *, x NOTNULL, (x NOTNULL)=a FROM t2 
      RIGHT JOIN rtree1 ON true INNER JOIN t3 ON (x NOTNULL)=+a;
--#
SELECT *, x NOTNULL, (x NOTNULL)=a FROM t2 
      RIGHT JOIN rtree1 ON true INNER JOIN t3 ON (x NOTNULL)=a;
--#
CREATE TABLE t2(b INT, c INT);
--#
INSERT INTO t2 VALUES(50,51);
--#
INSERT INTO t3 VALUES(299);
--#
CREATE INDEX t2b ON t2( (b IS NOT NULL) );
--#
SELECT * FROM t1 LEFT JOIN t2 ON true INNER JOIN t3 ON (b IS NOT NULL)=0;
--#
INSERT INTO t1(x) VALUES('aaa');
--#
CREATE VIEW v0(y) AS SELECT x FROM t1;
--#
CREATE TABLE t2(z TEXT);
--#
SELECT * FROM t2 JOIN v0 ON z<>'bbb' RIGHT JOIN t1 ON z<>'ccc';
--#
SELECT * FROM t2 JOIN v0 ON z<>'bbb' RIGHT JOIN t1 ON z<>'ccc' ORDER BY z;
--#
SELECT 99 as "m" FROM t2 JOIN v0 ON z<>'bbb' RIGHT JOIN t1 ON z<>'ccc';
--#
SELECT 99 as "m" FROM t2 JOIN v0 ON z<>'bbb' RIGHT JOIN t1 ON z<>'ccc' ORDER BY z;
--#
SELECT count(*)
    FROM (SELECT 99 as "m" FROM t2 JOIN v0 ON z<>'' RIGHT JOIN t1 ON z<>'') AS "t3";
--#
SELECT count(*) 
    FROM (SELECT 99 as "m" FROM t2 JOIN v0 ON z<>'' RIGHT JOIN t1 ON z<>'' ORDER BY z) AS "t3";
--#
CREATE TABLE t1(a INT,b BOOLEAN);
--#
CREATE TABLE t2(c INT);  INSERT INTO t2 VALUES(NULL);
--#
SELECT (b IS TRUE) FROM t1 JOIN t3 ON (b=TRUE) RIGHT JOIN t2 ON TRUE;
--#
SELECT * FROM t1 JOIN t3 ON (b=TRUE) RIGHT JOIN t2 ON TRUE WHERE (b IS TRUE);
--#
CREATE TABLE t3(c INTEGER PRIMARY KEY, d INT);
--#
CREATE INDEX t3d ON t3(d);
--#
INSERT INTO t3 VALUES(0, 0);
--#
CREATE TABLE t3(c TEXT);  INSERT INTO t3 VALUES('x');
--#
CREATE TABLE t4(d TEXT);  INSERT INTO t4 VALUES('y');
--#
SELECT 99
    FROM t1
         LEFT JOIN t2 ON true
         RIGHT JOIN t3 ON true
         RIGHT JOIN t4 ON true
   WHERE a=b;
--#
CREATE TABLE t2(b TEXT, c TEXT NOT NULL);
--#
CREATE TABLE t3(d TEXT);
--#
INSERT INTO t3 VALUES('x');
--#
CREATE TABLE t4(e TEXT);
--#
INSERT INTO t4 VALUES('y');
--#
SELECT *
    FROM t1
         LEFT JOIN t2 ON TRUE
         JOIN t3 ON c=''
         RIGHT JOIN t4 ON b='';
--#
SELECT *
    FROM t1
         LEFT JOIN t2 ON TRUE
         JOIN t3 ON c=''
         RIGHT JOIN t4 ON b=''
   WHERE d ISNULL
--#
CREATE TABLE t4(b INT, c INT);
--#
CREATE TABLE t5(a INT, f INT);
--#
INSERT INTO t5 VALUES(1,2);
--#
WITH t7(x, y) AS (SELECT 100, 200 FROM t5)
    SELECT * FROM t4 JOIN t7 ON true RIGHT JOIN (SELECT y AS z FROM t7) AS t6 ON (x=z);
--#
CREATE TABLE t1(a1 INT);
--#
CREATE TABLE t2(b2 INT);
--#
CREATE TABLE t3(c3 INT, d3 INT UNIQUE);
--#
CREATE TABLE t4(e4 INT, f4 TEXT);
--#
INSERT INTO t3(c3, d3) VALUES (2, 1);
--#
INSERT INTO t4(f4) VALUES ('x');
--#
CREATE INDEX i0 ON t3(c3) WHERE d3 ISNULL;
--#
SELECT * FROM t1 LEFT JOIN t2 ON true JOIN t3 ON (b2 IN (a1)) FULL JOIN t4 ON true;
--#
SELECT 1 FROM t1 LEFT JOIN t2 ON true JOIN t3 ON (b2 IN (a1)) FULL JOIN t4 ON true;
--#
CREATE VIEW t3(d) AS SELECT NULL FROM t2 FULL OUTER JOIN t1 ON c=a UNION ALL SELECT b FROM t2;
--#
INSERT INTO t1(a) VALUES (NULL);
--#
INSERT INTO t2(b, c) VALUES (99, NULL);
--#
SELECT DISTINCT b, c, d FROM t2, t3 WHERE b<>0
   UNION SELECT DISTINCT b, c, d FROM t2, t3 WHERE b ISNULL;
--#
SELECT a
    FROM (
          SELECT a
            FROM (
                  SELECT a
                    FROM (
                          SELECT a FROM t1 NATURAL LEFT JOIN t1
                           WHERE (b, 2 ) IS ( SELECT 2 IN(2,2),2)
                         )
                    NATURAL LEFT FULL JOIN t1
                   WHERE ( rowid , 1 )<=(CASE 5 WHEN 619 THEN 841 ELSE 3374391096 END,0)
                   ORDER BY a ASC
                 )
            NATURAL LEFT JOIN t1
           WHERE (b, 2 ) IS ( SELECT 3 IN(3,3),3)
         )
    NATURAL LEFT FULL JOIN t1
   WHERE ( rowid , 1 )<=(CASE 5 WHEN 619 THEN 841 ELSE 3374391096 END,0)
   ORDER BY a ASC;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON c=d JOIN t3 ON f=e;
--#
INSERT INTO t1(x) VALUES(NULL),(NULL);
--#
INSERT INTO t2(c,d) SELECT x, x FROM t1;
--#
CREATE INDEX t2dc ON t2(d, c);
--#
SELECT (SELECT c FROM sqlite_temp_schema FULL JOIN t2 ON d IN (1,2,3) ORDER BY d) AS x FROM t1;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON t2.a<>0 NATURAL RIGHT JOIN t3;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON t2.a<>0 NATURAL LEFT JOIN t3;
--#
SELECT * FROM t1 LEFT JOIN t2 ON t2.a<>0 NATURAL RIGHT JOIN t3;
--#
SELECT * FROM t1 LEFT JOIN t2 ON t2.a<>0 NATURAL LEFT JOIN t3;
--#
SELECT * FROM t1 JOIN t2 ON d>b RIGHT JOIN t3 ON true WHERE +d = 0;
--#
SELECT * FROM t1 JOIN t2 ON d>b RIGHT JOIN t3 ON true WHERE d = 0;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 NATURAL LEFT JOIN t5 NATURAL LEFT JOIN t6
     ORDER BY 1;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 NATURAL LEFT JOIN t5 NATURAL LEFT JOIN t6
     ORDER BY id;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 LEFT JOIN t5 USING(id) LEFT JOIN t6 USING(id)
     ORDER BY id;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t5 NATURAL RIGHT JOIN t4 NATURAL LEFT JOIN t6
     ORDER BY 1;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t5 NATURAL RIGHT JOIN t4 NATURAL LEFT JOIN t6
     ORDER BY id;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 NATURAL RIGHT JOIN t5 NATURAL RIGHT JOIN t6
     ORDER BY 1;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 NATURAL RIGHT JOIN t5 NATURAL RIGHT JOIN t6
     ORDER BY id;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 NATURAL FULL JOIN t5 NATURAL FULL JOIN t6
     ORDER BY 1;
--#
SELECT *, t4.id, t5.id, t6.id
      FROM t4 NATURAL FULL JOIN t5 NATURAL FULL JOIN t6
     ORDER BY id;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t4 NATURAL FULL JOIN t6 NATURAL FULL JOIN t5
     ORDER BY id;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t5 NATURAL FULL JOIN t4 NATURAL FULL JOIN t6
     ORDER BY id;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t5 NATURAL FULL JOIN t6 NATURAL FULL JOIN t4
     ORDER BY id;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t6 NATURAL FULL JOIN t4 NATURAL FULL JOIN t5
     ORDER BY id;
--#
SELECT id, x, y, z, t4.id, t5.id, t6.id
      FROM t6 NATURAL FULL JOIN t5 NATURAL FULL JOIN t4
     ORDER BY id;
--#
SELECT id, w, x, y, z
      FROM t3 FULL JOIN t4 USING(id)
              NATURAL FULL JOIN t5
              FULL JOIN t6 USING(id)
      ORDER BY 1;
--#
SELECT id, w, x, y, z
       FROM t3 JOIN dual AS d1 ON true
               FULL JOIN t4 USING(id)
               JOIN dual AS d2 ON true
               NATURAL FULL JOIN t5
               JOIN dual AS d3 ON true
               FULL JOIN t6 USING(id)
               CROSS JOIN dual AS d4
      ORDER BY 1;
--#
SELECT id, w, x, y, z
       FROM t3 JOIN dual AS d1 ON true
               FULL JOIN t4 USING(id)
               JOIN dual AS d2 ON true
               NATURAL FULL JOIN t5
               JOIN dual AS d3 ON true
               FULL JOIN t6 USING(id)
               CROSS JOIN dual AS d4
      WHERE x<>'bob' OR x IS NULL
      ORDER BY 1;
--#
WITH t7(id,a) AS MATERIALIZED (SELECT * FROM t4 WHERE false)
    SELECT *
      FROM t7 
           JOIN t7 AS t7b USING(id)
           FULL JOIN t3 USING(id);
--#
SELECT *
      FROM (t3 NATURAL FULL JOIN t4)
           NATURAL FULL JOIN
           (t5 NATURAL FULL JOIN t6)
    ORDER BY 1;
--#
SELECT *
      FROM t3 NATURAL FULL JOIN 
           (t4 NATURAL FULL JOIN
            (t5 NATURAL FULL JOIN t6))
    ORDER BY 1;
--#
SELECT *
      FROM t3 FULL JOIN (
                t4 FULL JOIN (
                    t5 FULL JOIN t6 USING (id)
                ) USING(id)
           ) USING(id)
    ORDER BY 1;
--#
SELECT *
      FROM t3 FULL JOIN (
               t4 FULL JOIN (
                   t5 FULL JOIN t6 USING(id)
               ) USING(id)
           ) AS j1 ON j1.id=t3.id
     ORDER BY coalesce(t3.id,j1.id);
--#
SELECT *
      FROM t3 FULL JOIN (
                t4 RIGHT JOIN (
                    t5 FULL JOIN t6 USING(id)
                ) USING(id)
           ) AS j1 ON j1.id=t3.id
     ORDER BY coalesce(t3.id,j1.id);
--#
SELECT *
      FROM t3 FULL JOIN (
                t4 LEFT JOIN (
                    t5 FULL JOIN t6 USING(id)
                ) USING(id)
           ) AS j1 ON j1.id=t3.id
     ORDER BY coalesce(t3.id,j1.id);
--#
WITH t56(id,y,z) AS (SELECT * FROM t5 FULL JOIN t6 USING(id) LIMIT 50)
    SELECT id,x,y,z FROM t4 JOIN t56 USING(id)
    ORDER BY 1;
--#
SELECT id,x,y,z
      FROM t4 INNER JOIN (t5 FULL JOIN t6 USING(id)) USING(id)
     ORDER BY 1;
--#
SELECT id,x,y,z
      FROM t4 FULL JOIN t5 USING(id) INNER JOIN t6 USING(id)
     ORDER BY 1;
--#
WITH t45(id,x,y) AS (SELECT * FROM t4 FULL JOIN t5 USING(id) LIMIT 50)
    SELECT id,x,y,z FROM t45 JOIN t6 USING(id)
    ORDER BY 1;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           INNER JOIN t2 USING(c,d)
           INNER JOIN t3 USING(a,b,f)
           INNER JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           LEFT JOIN t2 USING(c,d)
           LEFT JOIN t3 USING(a,b,f)
           LEFT JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           LEFT JOIN t2 USING(c,d)
           RIGHT JOIN t3 USING(a,b,f)
           LEFT JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           RIGHT JOIN t2 USING(c,d)
           LEFT JOIN t3 USING(a,b,f)
           RIGHT JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           FULL JOIN t2 USING(c,d)
           LEFT JOIN t3 USING(a,b,f)
           RIGHT JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           RIGHT JOIN t2 USING(c,d)
           FULL JOIN t3 USING(a,b,f)
           RIGHT JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           RIGHT JOIN t2 USING(c,d)
           LEFT JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           LEFT JOIN t2 USING(c,d)
           RIGHT JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           FULL JOIN t2 USING(c,d)
           FULL JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e,t1.a
      FROM t1
           FULL JOIN t2 USING(c,d)
           FULL JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
     WHERE t1.a!=0
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e,t3.a
      FROM t1
           FULL JOIN t2 USING(c,d)
           FULL JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
     WHERE t3.a!=0
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e,t4.a
      FROM t1
           FULL JOIN t2 USING(c,d)
           FULL JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
     WHERE t4.a!=0
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a,b,c,d,t2.e,f,t3.e
      FROM t1
           FULL JOIN t2 USING(c,d)
           FULL JOIN t3 USING(a,b,f)
           FULL JOIN t4 USING(a,c,d,f)
     WHERE t2.e!=0
    ORDER BY 1 nulls first, 3 nulls first;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL INNER JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL INNER JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL INNER JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL INNER JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL FULL JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL FULL JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL FULL JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  INNER JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  INNER JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  INNER JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL INNER JOIN t2
  NATURAL FULL JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  LEFT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  LEFT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  LEFT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL LEFT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL INNER JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  RIGHT JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  RIGHT JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  RIGHT JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL RIGHT JOIN t2
  NATURAL FULL JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL INNER JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL INNER JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL INNER JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 INNER JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  INNER JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  INNER JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL INNER JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 LEFT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  LEFT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  LEFT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL LEFT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 RIGHT JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  RIGHT JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  RIGHT JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL RIGHT JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  INNER JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  INNER JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  INNER JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL FULL JOIN t3
  NATURAL INNER JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  LEFT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  LEFT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  LEFT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL FULL JOIN t3
  NATURAL LEFT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  RIGHT JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  RIGHT JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  RIGHT JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL FULL JOIN t3
  NATURAL RIGHT JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  INNER JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  INNER JOIN t5 USING(a,b)
  WHERE a<>13
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  LEFT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, c, d, e, f, g
  FROM t1
  FULL JOIN (t2 FULL JOIN t3 USING(a)) USING(a)
  FULL JOIN (t4 LEFT JOIN t5 USING(a)) USING(a)
  WHERE a<=18
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  RIGHT JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, b, c, d, e, f, g
  FROM t1
  FULL JOIN t2 USING(a,b)
  FULL JOIN t3 USING(a,b)
  FULL JOIN t4 USING(a,b)
  RIGHT JOIN t5 USING(a,b)
  WHERE d<>33 OR d IS NULL
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1
  FULL JOIN t2 USING(a)
  FULL JOIN t3 USING(a)
  FULL JOIN t4 USING(a)
  FULL JOIN t5 USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT b, c, d, e, f, g
  FROM t1
  NATURAL FULL JOIN t2
  NATURAL FULL JOIN t3
  NATURAL FULL JOIN t4
  NATURAL FULL JOIN t5
  WHERE b BETWEEN 12 AND 17
  ORDER BY 1 NULLS FIRST;
--#
CREATE TABLE t2(a INT, b INT, d INT);
--#
CREATE TABLE t3(a INT, b INT, e INT);
--#
CREATE TABLE t4(a INT, b INT, f INT);
--#
CREATE TABLE t5(a INT, b INT, g INT);
--#
INSERT INTO t1 VALUES(11,21,31),(12,22,32),(15,25,35),(17,27,37);
--#
INSERT INTO t2 VALUES(12,22,32),(13,23,33),(15,25,35),(18,28,38),
                       (NULL,NULL,36);
--#
INSERT INTO t4 VALUES(11,21,31),(13,23,33),(15,25,35),(19,29,39);
--#
INSERT INTO t3 SELECT * FROM t1 UNION SELECT * FROM t2 UNION SELECT * FROM t4;
--#
INSERT INTO t5 SELECT * FROM t3 WHERE a>=15;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 INNER JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 LEFT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 RIGHT JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 INNER JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 LEFT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 RIGHT JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 INNER JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 LEFT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 RIGHT JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 INNER JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 LEFT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 RIGHT JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT a, t1.a, t2.a, t3.a, t4.a, t5.a
  FROM t1 FULL JOIN (
  t2 FULL JOIN (
  t3 FULL JOIN (
  t4 FULL JOIN t5 USING(a)
  ) USING(a)
  ) USING(a)
  ) USING(a)
  ORDER BY 1 NULLS FIRST;
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 INNER JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 LEFT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IS NOT DISTINCT FROM t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b IS NOT DISTINCT FROM t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 RIGHT JOIN t2 ON t1.b IN (t2.b,-2,-3) AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  INNER JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  INNER JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  INNER JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  LEFT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  LEFT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  LEFT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  RIGHT JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c IS NOT DISTINCT FROM t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  RIGHT JOIN t3 ON t1.c IS NOT DISTINCT FROM t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  RIGHT JOIN t3 ON t1.c IN (-4,t3.c,-5) AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  INNER JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  INNER JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  INNER JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  LEFT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  LEFT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  LEFT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  RIGHT JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  RIGHT JOIN t4 ON t1.d IS NOT DISTINCT FROM t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  RIGHT JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d IS NOT DISTINCT FROM t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE (t2.x>0 OR t2.x IS NULL)
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON true
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t1.b=t2.b AND t2.x>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t3.y>0 OR t3.y IS NULL
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z IS NULL OR t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t4.z>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d AND t4.z>0
  WHERE t2.x>0 AND t3.y>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b=t2.b
  FULL JOIN t3 ON t1.c=t3.c
  FULL JOIN t4 ON t1.d=t4.d
  WHERE t2.x>0 AND t3.y>0 AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t1.b = t2.b AND t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t3.y>0
  FULL JOIN t4 ON t1.d = t4.d AND t4.z>0
  WHERE t1.b = t2.b AND t1.c = t3.c
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
SELECT t1.*, t2.*, t3.*, t4.*
  FROM t1 FULL JOIN t2 ON t2.x>0
  FULL JOIN t3 ON t1.c = t3.c AND t3.y>0
  FULL JOIN t4 ON t4.z>0
  WHERE t1.b = t2.b AND t1.d = t4.d
  ORDER BY coalesce(t1.a,t2.b,t3.c,t4.d,0);
--#
CREATE VIEW v1 AS
    SELECT *
    FROM t1 INNER JOIN t2 ON t1.b=t2.b AND t2.x>0
    RIGHT JOIN t3 ON t1.c=t3.c AND t3.y>0
    LEFT JOIN t4 ON t1.d=t4.d AND t4.z>0;
--#
CREATE TRIGGER v1r1 INSTEAD OF UPDATE OF c ON v1 BEGIN
    UPDATE t1 SET c=new.c WHERE (a,b,c,d) IS (old.a,old.b,old.c,old.d);
    UPDATE t3 SET c=new.c WHERE (c,y) IS (old.c,old.y);
  END;
--#
SELECT * FROM v1 WHERE y BETWEEN 30 AND 40 ORDER BY y;
--#
UPDATE v1 SET c=c+1000 WHERE y BETWEEN 30 and 40;
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<95)
    INSERT INTO t1(a,b,c,d) SELECT x, x+100, x+200, x+300 FROM c;
--#
SELECT a, b
  FROM t1 INNER JOIN t2 ON true
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 INNER JOIN t2 ON true WHERE a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 INNER JOIN t2 ON a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 INNER JOIN t2 ON true WHERE b IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 INNER JOIN t2 ON b IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 LEFT JOIN t2 ON true
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 LEFT JOIN t2 ON true WHERE a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 LEFT JOIN t2 ON a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 LEFT JOIN t2 ON true WHERE b IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 LEFT JOIN t2 ON b IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 RIGHT JOIN t2 ON true
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 RIGHT JOIN t2 ON true WHERE a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 RIGHT JOIN t2 ON a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 RIGHT JOIN t2 ON true WHERE b IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 RIGHT JOIN t2 ON b IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 FULL JOIN t2 ON true
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 FULL JOIN t2 ON true WHERE a IS NULL
  ORDER BY coalesce(a,b,3);
--#
SELECT a, b
  FROM t1 FULL JOIN t2 ON true WHERE b IS NULL
  ORDER BY coalesce(a,b,3);
--#
INSERT INTO t1 VALUES(1),(NULL);
--#
INSERT INTO t2 VALUES(2),(NULL);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 INNER JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 LEFT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  INNER JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  LEFT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  INNER JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  LEFT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
SELECT *
  FROM t1 RIGHT JOIN t2 ON true
  RIGHT JOIN t3 ON t2.y IS NOT NULL
  RIGHT JOIN t4 ON true
  WHERE (t3.z!=400 AND t3.z!=500 AND t3.z!=600)
  ORDER BY coalesce(t1.x,t2.y,t3.z,t4.w,0);
--#
CREATE TABLE t4(w INT);
--#
INSERT INTO t4 VALUES(50);
--#
INSERT INTO t2(b) VALUES(NULL);
--#
SELECT DISTINCT a FROM t1 FULL JOIN t2 ON true WHERE (b ISNULL);
--#
SELECT a FROM t1 FULL JOIN t2 ON true;
--#
SELECT a FROM t1 FULL JOIN t2 ON true WHERE (b ISNULL);
--#
SELECT DISTINCT a FROM t1 FULL JOIN t2 ON true;
--#
CREATE TABLE r3(x);
--#
CREATE TABLE r4(y INTEGER PRIMARY KEY);
--#
INSERT INTO r4 VALUES(55);
--#
SELECT 'value!' FROM r3 FULL JOIN r4 ON (y=x);
--#
SELECT 'value!' FROM r3 FULL JOIN r4 ON (y=x) WHERE +y=55;
--#
CREATE TABLE t2 (c0 , c1 , c2 , UNIQUE (c0), UNIQUE (c2 DESC));
--#
INSERT INTO t2 VALUES ('x', 'y', 'z');
--#
CREATE VIEW v0(c0) AS SELECT FALSE;
--#
CREATE TABLE t1(a,b,c,d,e,f,g,h,PRIMARY KEY(a,b,c)) WITHOUT ROWID;
--#
CREATE TABLE t2(i, j);
--#
INSERT INTO t2 VALUES(10, 20);
--#
SELECT (d IS NULL) FROM t1 RIGHT JOIN t2 ON (j=33);
--#
CREATE INDEX i1 ON t1( (d IS NULL), d );
--#
CREATE TABLE t0(w);
--#
INSERT INTO t3 VALUES('t3val');
--#
SELECT * FROM t1 INNER JOIN t2 ON (0) RIGHT OUTER JOIN t3;
--#
SELECT * FROM t1 INNER JOIN t2 ON (0) FULL OUTER JOIN t3;
--#
SELECT * FROM t3 LEFT JOIN t2 ON (0);
--#
SELECT * FROM t0 RIGHT JOIN t1 INNER JOIN t2 ON (0) RIGHT JOIN t3
--#
SELECT * FROM t0 RIGHT JOIN t1 INNER JOIN t2 ON (0)
--#
SELECT CASE WHEN t2.b THEN 0 ELSE 1 END FROM t1 LEFT JOIN t2 ON true;
--#
SELECT * FROM t1 LEFT JOIN t2 ON true WHERE CASE WHEN t2.b THEN 0 ELSE 1 END;
--#
INSERT INTO t1 VALUES ('a', 'a');
--#
INSERT INTO t2 VALUES ('ddd');
--#
INSERT INTO t3 VALUES(1234);
--#
SELECT t2.rowid FROM t1 JOIN (t2 JOIN t3);
--#
UPDATE t1 SET b = t2.rowid FROM t2, t3;
--#
CREATE TABLE x2(c, d);
--#
CREATE TABLE x3(rowid, _rowid_);
--#
CREATE TABLE x4(rowid, _rowid_, oid);
--#
INSERT INTO x1 VALUES(1000, 'thousand');
--#
INSERT INTO x2 VALUES('c', 'd');
--#
INSERT INTO x3(oid, rowid, _rowid_) VALUES(43, 'hello', 'world');
--#
INSERT INTO x4(oid, rowid, _rowid_) VALUES('forty three', 'hello', 'world');
--#
SELECT x3.oid FROM x1 JOIN (x2 JOIN x3 ON c='c')
--#
SELECT x3.rowid FROM x1 JOIN (x2 JOIN x3 ON c='c')
--#
SELECT x4.oid FROM x1 JOIN (x2 JOIN x4 ON c='c')
--#
CREATE TABLE x3(c);
--#
CREATE TABLE wo1(a PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE TABLE wo2(a PRIMARY KEY, rowid) WITHOUT ROWID;
--#
CREATE TABLE wo3(a PRIMARY KEY, b) WITHOUT ROWID;
--#
INSERT INTO x1(rowid, a) VALUES(101, 'A');
--#
INSERT INTO x2(rowid, b) VALUES(55, 'B');
--#
SELECT * FROM x1 NATURAL JOIN x2;
--#
INSERT INTO wo1(a, b) VALUES('mya', 'myb');
--#
INSERT INTO wo2(a, rowid) VALUES('mypk', 'myrowid');
--#
INSERT INTO wo3(a, b) VALUES('MYA', 'MYB');
--#
INSERT INTO x3(rowid, c) VALUES(99, 'x3B');
--#
CREATE TABLE rt0 (c0 INTEGER, c1 INTEGER, c2 INTEGER, c3 INTEGER, c4 INTEGER);
--#
CREATE TABLE rt3 (c3 INTEGER);
--#
INSERT INTO rt0(c3, c1) VALUES (x'', '1');
--#
INSERT INTO rt0(c3, c1) VALUES ('-1', -1e500);
--#
INSERT INTO rt0(c3, c1) VALUES (1, x'');
--#
CREATE VIEW v6(c0, c1, c2) AS SELECT 0, 0, 0;
--#
SELECT COUNT(*) FROM rt0 LEFT JOIN rt3 JOIN v6 ON ((CASE v6.c0 WHEN rt0.c4 THEN rt3.c3 END) NOT BETWEEN (rt0.c4) AND (NULL)) WHERE (rt0.c1); -- 2
--#
SELECT COUNT(*) FROM rt0 LEFT JOIN rt3 RIGHT OUTER JOIN v6 ON ((CASE v6.c0 WHEN rt0.c4 THEN rt3.c3 END) NOT BETWEEN (rt0.c4) AND (NULL)) WHERE (rt0.c1); -- 2
--#
INSERT INTO t3 VALUES(3, 3);
--#
SELECT * FROM t1 LEFT JOIN t2 RIGHT JOIN t3 ON (t2.c=10)
--#
SELECT * FROM t1 LEFT JOIN t2 RIGHT JOIN t3 ON (t2.c=10) WHERE t1.a=1
--#
CREATE TABLE t1(a1 INT, b1 TEXT);
--#
INSERT INTO t1 VALUES(88,'');
--#
CREATE TABLE t2(c2 INT, d2 TEXT);
--#
INSERT INTO t2 VALUES(88,'');
--#
CREATE TABLE t3(e3 TEXT PRIMARY KEY);
--#
SELECT * FROM t1 LEFT JOIN t2 ON true RIGHT JOIN t3 ON d2=e3 WHERE c2 BETWEEN NULL AND a1;
--#
CREATE TABLE t1(a INT AS (b), b INT);
--#
INSERT INTO t1(b) VALUES(123);
--#
CREATE TABLE t2(a INT, c INT);
--#
SELECT a FROM t2 NATURAL RIGHT JOIN t1;
--#
CREATE TABLE t3(a INT, b INT);
--#
CREATE UNIQUE INDEX t3x ON t3(a, a+b);
--#
INSERT INTO t3(a,b) VALUES(1,2),(4,8),(16,32),(4,80),(1,-300);
--#
INSERT INTO t4(x,y) SELECT a, b FROM t3;
--#
INSERT INTO t4(x,y) VALUES(99,99);
--#
SELECT a1.a, sum( a1.a+a1.b ) FROM t3 AS a1 RIGHT JOIN t4 ON a=x
   GROUP BY a1.a ORDER BY 1;
--#
SELECT sum( a1.a+a1.b ) FROM t3 AS a1 RIGHT JOIN t3 ON true
   GROUP BY a1.a ORDER BY 1;
--#
CREATE TABLE t1(c0 INT);
--#
CREATE TABLE t2(c0 BLOB);
--#
CREATE TABLE t3(c0 BLOB);
--#
CREATE TABLE t4(c4 BLOB);
--#
INSERT INTO t1(c0) VALUES(0);
--#
INSERT INTO t3(c0) VALUES('0');
--#
SELECT * FROM t1 NATURAL LEFT JOIN t2 NATURAL JOIN t3;
--#
SELECT * FROM t1 NATURAL LEFT JOIN t2 NATURAL JOIN t3 FULL JOIN t4 ON true;
--#
SELECT * FROM (t1 NATURAL LEFT JOIN t2 NATURAL JOIN t3) FULL JOIN t4 ON true;
--#
SELECT * 
  FROM (t1 NATURAL LEFT JOIN t2 NATURAL JOIN t3) AS qq FULL JOIN t4 ON true;
--#
SELECT * FROM t3 NATURAL LEFT JOIN t2 NATURAL JOIN t1;
--#
SELECT * FROM t3 NATURAL LEFT JOIN t2 NATURAL JOIN t1 FULL JOIN t4 ON true;
--#
SELECT * FROM (t3 NATURAL LEFT JOIN t2 NATURAL JOIN t1) FULL JOIN t4 ON true;
--#
SELECT * 
  FROM (t3 NATURAL LEFT JOIN t2 NATURAL JOIN t1) AS qq FULL JOIN t4 ON true;
--#
INSERT INTO t0 VALUES ('1.0');
--#
INSERT INTO t2(c0) VALUES (9);
--#
SELECT t0.c0,t2.c0 FROM (SELECT CAST(t0.c0 as REAL) AS c0 FROM t0) as subquery NATURAL LEFT JOIN t1  NATURAL JOIN t0  RIGHT JOIN t2 ON 1;
--#
CREATE TABLE x1(x COLLATE nocase);
--#
CREATE TABLE x3(x);
--#
INSERT INTO x1 VALUES('ABC');
--#
INSERT INTO x3 VALUES('abc');
--#
SELECT lower(x), quote(y) FROM x1 LEFT JOIN x2 USING (x) JOIN x3 USING (x) FULL JOIN t4;
--#
SELECT * FROM t0 LEFT OUTER JOIN t1 ON v0.c0 INNER JOIN v0 INNER JOIN t2 ON (t2.c2 NOT NULL);
--#
SELECT rowid FROM wo1, x1, x2;
--#
SELECT rowid FROM wo1, (x1, x2);
--#
SELECT rowid FROM wo1 JOIN (x1 JOIN x2);
--#
SELECT a FROM wo1, x1, x2;
--#
SELECT * FROM x1 JOIN x2 USING (rowid);
--#
SELECT * FROM wo2 JOIN x2 USING (rowid);
--#
SELECT rowid FROM x1 JOIN (x2 JOIN wo2);
--#
SELECT _rowid_ FROM wo1 JOIN (wo3 JOIN x3)
--#
SELECT oid FROM wo1 JOIN (wo3 JOIN x3)
--#
SELECT oid FROM wo2 JOIN (wo3 JOIN x3)
--#
INSERT INTO t1 VALUES(1,randstr(10,400));
--#
INSERT INTO t1 VALUES(2,randstr(10,400));
--#
INSERT INTO t1 SELECT a+2, a||b FROM t1;
--#
INSERT INTO t1 SELECT a+4, a||b FROM t1;
--#
PRAGMA journal_mode = truncate;
--#
PRAGMA journal_mode = truncate
--#
INSERT INTO t1 VALUES(5, 6)
--#
CREATE TABLE t2(a UNIQUE, b UNIQUE);
--#
INSERT INTO t2 VALUES(a_string(200), a_string(300));
--#
INSERT INTO t2 SELECT a_string(200), a_string(300) FROM t2;  --  2
--#
INSERT INTO t2 SELECT a_string(200), a_string(300) FROM t2;  --  4
--#
INSERT INTO t2 SELECT a_string(200), a_string(300) FROM t2;  --  8
--#
INSERT INTO t2 SELECT a_string(200), a_string(300) FROM t2;  -- 16
--#
INSERT INTO t2 SELECT a_string(200), a_string(300) FROM t2;  -- 32
--#
INSERT INTO t2 SELECT a_string(200), a_string(300) FROM t2;  -- 64
--#
INSERT INTO t2 SELECT randomblob(200), randomblob(300) FROM t2;  -- 128
--#
PRAGMA journal_mode = persist
--#
INSERT INTO t1 VALUES(3.14159);
--#
CREATE TABLE tx(y, z)
--#
INSERT INTO tx DEFAULT VALUES;
--#
PRAGMA locking_mode=EXCLUSIVE
--#
INSERT INTO t1 VALUES(123)
--#
PRAGMA journal_mode=PERSIST
--#
PRAGMA journal_mode=DELETE
--#
PRAGMA journal_mode=TRUNCATE
--#
CREATE TABLE t2(y)
--#
INSERT INTO t2 VALUES(456)
--#
PRAGMA locking_mode=NORMAL
--#
CREATE TABLE t3(z)
--#
CREATE TABLE t4(w)
--#
CREATE TABLE tx(a);
--#
PRAGMA journal_mode = off;
--#
PRAGMA temp.journal_mode
--#
PRAGMA journal_mode;
--#
PRAGMA main.journal_mode;
--#
PRAGMA temp.journal_mode;
--#
PRAGMA journal_mode = delete;
--#
PRAGMA Temp.journal_mode;
--#
PRAGMA journal_mode = invalid;
--#
PRAGMA journal_mode = PERSIST;
--#
ATTACH ':memory:' as aux1;
--#
PRAGMA aux1.journal_mode;
--#
PRAGMA main.journal_mode = OFF;
--#
ATTACH ':memory:' as aux2;
--#
PRAGMA aux2.journal_mode;
--#
PRAGMA aux1.journal_mode = DELETE;
--#
ATTACH ':memory:' as aux3;
--#
PRAGMA aux3.journal_mode;
--#
PRAGMA journal_mode = TRUNCATE;
--#
PRAGMA main.journal_mode = persist;
--#
CREATE TABLE aux.def(d, e, f);
--#
CREATE TABLE x(n INTEGER);
--#
ATTACH 'test2.db' AS a;
--#
create table a.x ( n integer );
--#
insert into a.x values(1);
--#
insert into a.x values (2);
--#
insert into a.x values (3);
--#
insert into a.x values (4);
--#
PRAGMA journal_mode=off;
--#
INSERT OR IGNORE INTO main.x SELECT * FROM a.x;
--#
INSERT INTO abc VALUES(1, 2, randomblob(2000))
--#
pragma page_size=1024
--#
pragma journal_mode=persist
--#
PRAGMA journal_size_limit
--#
PRAGMA aux.journal_mode=persist;
--#
PRAGMA aux.journal_size_limit;
--#
PRAGMA aux.journal_size_limit = 999999999999
--#
PRAGMA aux.journal_size_limit = 10240
--#
PRAGMA main.journal_size_limit = 20480
--#
PRAGMA aux.journal_size_limit
--#
ATTACH 'test3.db' AS aux2;
--#
PRAGMA aux2.journal_mode=persist;
--#
CREATE TABLE aux.t2(a, b, c);
--#
CREATE TABLE aux2.t3(a, b, c);
--#
INSERT INTO t3 VALUES(randomblob(1000),randomblob(1000),randomblob(1000));
--#
INSERT INTO t3 
          SELECT randomblob(1000),randomblob(1000),randomblob(1000) FROM t3;
--#
UPDATE t1 SET a = randomblob(1000);
--#
UPDATE t2 SET a = randomblob(1000);
--#
UPDATE t3 SET a = randomblob(1000);
--#
PRAGMA journal_size_limit = -4;
--#
PRAGMA journal_size_limit = 0;
--#
PRAGMA journal_mode = MEMORY;
--#
BEGIN IMMEDIATE; INSERT INTO t4 VALUES(1,2); COMMIT;
--#
PRAGMA user_version = 5;
--#
CREATE TEMP TABLE t(l); PRAGMA journal_mode=off;
--#
PRAGMA journal_mode=OFF;
--#
PRAGMA main.journal_mode
--#
SELECT json_array(1,2.5,null,'hello');
--#
SELECT json_array(1,'{"abc":2.5,"def":null,"ghi":hello}',99);
--#
-- the second term goes in as a string:
--#
SELECT json_array(1,json('{"abc":2.5,"def":null,"ghi":"hello"}'),99);
--#
-- the second term goes in as JSON
--#
SELECT json_array(1,json_object('abc',2.5,'def',null,'ghi','hello'),99);
--#
SELECT hex(json_array('String "\ Test'));
--#
SELECT json_array(-9223372036854775808,9223372036854775807,0,1,-1,
                    0.0, 1.0, -1.0, -1e99, +2e100,
                    'one','two','three',
                    4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18,
                    19, NULL, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31,
                    'abcdefghijklmnopqrstuvwyxzABCDEFGHIJKLMNOPQRSTUVWXYZ',
                    'abcdefghijklmnopqrstuvwyxzABCDEFGHIJKLMNOPQRSTUVWXYZ',
                    'abcdefghijklmnopqrstuvwyxzABCDEFGHIJKLMNOPQRSTUVWXYZ',
                    99);
--#
SELECT json(jsonb_array(-9223372036854775808,9223372036854775807,0,1,-1,
                    0.0, 1.0, -1.0, -1e99, +2e100,
                    'one','two','three',
                    4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18,
                    19, NULL, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31,
                    'abcdefghijklmnopqrstuvwyxzABCDEFGHIJKLMNOPQRSTUVWXYZ',
                    'abcdefghijklmnopqrstuvwyxzABCDEFGHIJKLMNOPQRSTUVWXYZ',
                    'abcdefghijklmnopqrstuvwyxzABCDEFGHIJKLMNOPQRSTUVWXYZ',
                    99));
--#
SELECT json_object('a',1,'b',2.5,'c',null,'d','String Test');
--#
SELECT json(jsonb_object('a',1,'b',2.5,'c',null,'d','String Test'));
--#
SELECT json_object('a',json_array('xyx',77,4.5),'x',2.5);
--#
SELECT json(jsonb_object('a',json_array('xyx',77,4.5),'x',2.5));
--#
SELECT json_object('a',jsonb_array('xyx',77,4.5),'x',2.5);
--#
SELECT json(jsonb_object('a',jsonb_array('xyx',77,4.5),'x',2.5));
--#
SELECT json_object('a',printf('%.10c','x'),'b',jsonb_array(1,2,3));
--#
SELECT json_replace('{"a":1,"b":2}','$.a','[3,4,5]');
--#
SELECT json(jsonb_replace('{"a":1,"b":2}','$.a','[3,4,5]'));
--#
SELECT json_replace('{"a":1,"b":2}','$.a',json('[3,4,5]'));
--#
SELECT json_replace('{"a":1,"b":2}','$.a',jsonb('[3,4,5]'));
--#
SELECT json_type(json_set('{"a":1,"b":2}','$.b','{"x":3,"y":4}'),'$.b');
--#
SELECT json_type(jsonb_set('{"a":1,"b":2}','$.b','{"x":3,"y":4}'),'$.b');
--#
SELECT json_type(json_set('{"a":1,"b":2}','$.b',json('{"x":3,"y":4}')),'$.b');
--#
SELECT json_type(jsonb_set('{"a":1,"b":2}','$.b',jsonb('{"x":3,"y":4}')),'$.b');
--#
SELECT fullkey, atom, '|' FROM json_tree(json_set('{}','$.x',123,'$.x',456));
--#
SELECT fullkey, atom, '|' FROM json_tree(jsonb_set('{}','$.x',123,'$.x',456));
--#
CREATE TABLE j1(x);
--#
INSERT INTO j1(x)
   VALUES('true'),('false'),('null'),('123'),('-234'),('34.5e+6'),
         ('""'),('"\""'),('"\\"'),('"abcdefghijlmnopqrstuvwxyz"'),
         ('[]'),('{}'),('[true,false,null,123,-234,34.5e+6,{},[]]'),
         ('{"a":true,"b":{"c":false}}');
--#
SELECT * FROM j1 WHERE NOT json_valid(x);
--#
SELECT * FROM j1 WHERE NOT json_valid(char(0x20,0x09,0x0a,0x0d)||x);
--#
SELECT * FROM j1 WHERE NOT json_valid(x||char(0x20,0x09,0x0a,0x0d));
--#
SELECT json_valid(''), json_valid(char(0x20,0x09,0x0a,0x0d));
--#
SELECT x FROM j1 WHERE json_remove(x)<>x;
--#
SELECT x FROM j1 WHERE json_replace(x)<>x;
--#
SELECT x FROM j1 WHERE json_set(x)<>x;
--#
SELECT x FROM j1 WHERE json_insert(x)<>x;
--#
SELECT json_insert('{"a":1}','$.b',CAST(x'0000' AS text));
--#
SELECT count(*) FROM j1 WHERE json_type(x) IN ('object','array');
--#
SELECT x FROM j1
   WHERE json_extract(x,'$')<>x
     AND json_type(x) IN ('object','array');
--#
CREATE TABLE j1b AS SELECT jsonb(x) AS "x" FROM j1;
--#
SELECT count(*) FROM j1b WHERE json_type(x) IN ('object','array');
--#
SELECT json(x) FROM j1b
   WHERE json_extract(x,'$')<>json(x)
     AND json_type(x) IN ('object','array');
--#
CREATE TABLE j2(id INTEGER PRIMARY KEY, json, src);
--#
INSERT INTO j2(id,json,src)
  VALUES(1,'{
    "firstName": "John",
    "lastName": "Smith",
    "isAlive": true,
    "age": 25,
    "address": {
      "streetAddress": "21 2nd Street",
      "city": "New York",
      "state": "NY",
      "postalCode": "10021-3100"
    },
    "phoneNumbers": [
      {
        "type": "home",
        "number": "212 555-1234"
      },
      {
        "type": "office",
        "number": "646 555-4567"
      }
    ],
    "children": [],
    "spouse": null
  }','https://en.wikipedia.org/wiki/JSON');
--#
INSERT INTO j2(id,json,src)
  VALUES(2, '{
	"id": "0001",
	"type": "donut",
	"name": "Cake",
	"ppu": 0.55,
	"batters":
		{
			"batter":
				[
					{ "id": "1001", "type": "Regular" },
					{ "id": "1002", "type": "Chocolate" },
					{ "id": "1003", "type": "Blueberry" },
					{ "id": "1004", "type": "Devil''s Food" }
				]
		},
	"topping":
		[
			{ "id": "5001", "type": "None" },
			{ "id": "5002", "type": "Glazed" },
			{ "id": "5005", "type": "Sugar" },
			{ "id": "5007", "type": "Powdered Sugar" },
			{ "id": "5006", "type": "Chocolate with Sprinkles" },
			{ "id": "5003", "type": "Chocolate" },
			{ "id": "5004", "type": "Maple" }
		]
   }','https://adobe.github.io/Spry/samples/data_region/JSONDataSetSample.html');
--#
INSERT INTO j2(id,json,src)
   VALUES(3,'[
	{
		"id": "0001",
		"type": "donut",
		"name": "Cake",
		"ppu": 0.55,
		"batters":
			{
				"batter":
					[
						{ "id": "1001", "type": "Regular" },
						{ "id": "1002", "type": "Chocolate" },
						{ "id": "1003", "type": "Blueberry" },
						{ "id": "1004", "type": "Devil''s Food" }
					]
			},
		"topping":
			[
				{ "id": "5001", "type": "None" },
				{ "id": "5002", "type": "Glazed" },
				{ "id": "5005", "type": "Sugar" },
				{ "id": "5007", "type": "Powdered Sugar" },
				{ "id": "5006", "type": "Chocolate with Sprinkles" },
				{ "id": "5003", "type": "Chocolate" },
				{ "id": "5004", "type": "Maple" }
			]
	},
	{
		"id": "0002",
		"type": "donut",
		"name": "Raised",
		"ppu": 0.55,
		"batters":
			{
				"batter":
					[
						{ "id": "1001", "type": "Regular" }
					]
			},
		"topping":
			[
				{ "id": "5001", "type": "None" },
				{ "id": "5002", "type": "Glazed" },
				{ "id": "5005", "type": "Sugar" },
				{ "id": "5003", "type": "Chocolate" },
				{ "id": "5004", "type": "Maple" }
			]
	},
	{
		"id": "0003",
		"type": "donut",
		"name": "Old Fashioned",
		"ppu": 0.55,
		"batters":
			{
				"batter":
					[
						{ "id": "1001", "type": "Regular" },
						{ "id": "1002", "type": "Chocolate" }
					]
			},
		"topping":
			[
				{ "id": "5001", "type": "None" },
				{ "id": "5002", "type": "Glazed" },
				{ "id": "5003", "type": "Chocolate" },
				{ "id": "5004", "type": "Maple" }
			]
	}
   ]','https://adobe.github.io/Spry/samples/data_region/JSONDataSetSample.html');
--#
SELECT count(*) FROM j2;
--#
CREATE TABLE j2b(id INTEGER PRIMARY KEY, json, src);
--#
INSERT INTO J2b(id,json,src) SELECT id, jsonb(json), src FROM j2;
--#
SELECT count(*) FROM j2b;
--#
SELECT id, json_valid(json), json_type(json), '|' FROM j2 ORDER BY id;
--#
SELECT id, json_valid(json,5), json_type(json), '|' FROM j2b ORDER BY id;
--#
SELECT j2.rowid, jx.rowid, fullkey, path, key
    FROM j2, json_tree(j2.json) AS jx
   WHERE fullkey!=(path || CASE WHEN typeof(key)=='integer' THEN '['||key||']'
                                ELSE '.'||key END);
--#
SELECT j2b.rowid, jx.rowid, fullkey, path, key
    FROM j2b, json_tree(j2b.json) AS jx
   WHERE fullkey!=(path || CASE WHEN typeof(key)=='integer' THEN '['||key||']'
                                ELSE '.'||key END);
--#
SELECT j2.rowid, jx.rowid, fullkey, path, key
    FROM j2, json_each(j2.json) AS jx
   WHERE fullkey!=(path || CASE WHEN typeof(key)=='integer' THEN '['||key||']'
                                ELSE '.'||key END);
--#
SELECT j2.rowid, jx.rowid, fullkey, path, key
    FROM j2, json_each(j2.json) AS jx
   WHERE jx.json<>j2.json;
--#
SELECT j2.rowid, jx.rowid, fullkey, path, key
    FROM j2, json_tree(j2.json) AS jx
   WHERE jx.json<>j2.json;
--#
SELECT j2.rowid, jx.rowid, fullkey, path, key
    FROM j2, json_each(j2.json) AS jx
   WHERE jx.value<>jx.atom AND type NOT IN ('array','object');
--#
SELECT j2.rowid, jx.rowid, fullkey, path, key
    FROM j2, json_tree(j2.json) AS jx
   WHERE jx.value<>jx.atom AND type NOT IN ('array','object');
--#
SELECT json_insert('{}','$.a',value) FROM json_tree('[1,2,3]') WHERE atom IS NULL;
--#
SELECT json_insert('{}','$.a',value) FROM json_tree('"[1,2,3]"');
--#
SELECT json_valid('{"a":55,"b":72,}');
--#
SELECT json_error_position('{"a":55,"b":72,}');
--#
SELECT json_valid(json('{"a":55,"b":72,}'));
--#
SELECT json_valid('{"a":55,"b":72 , }');
--#
SELECT json_error_position('{"a":55,"b":72 , }');
--#
SELECT json_error_position('{"a":55,"b":72,,}');
--#
SELECT json_valid('{"a":55,"b":72}');
--#
SELECT json_error_position('["a",55,"b",72,]');
--#
SELECT json_error_position('["a",55,"b",72 , ]');
--#
SELECT json_error_position('["a",55,"b",72,,]');
--#
SELECT json_valid('["a",55,"b",72]');
--#
CREATE TABLE t8(a,b);
--#
INSERT INTO t8(a) VALUES('abc' || char(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35) || 'xyz');
--#
UPDATE t8 SET b=json_array(a);
--#
SELECT b FROM t8;
--#
UPDATE t8 SET b=jsonb_array(a);
--#
SELECT json(b) FROM t8;
--#
SELECT a=json_extract(b,'$[0]') FROM t8;
--#
SELECT json_valid(char(0x22,0xe4,0x22));
--#
SELECT unicode(json_extract(char(0x22,228,0x22),'$'));
--#
SELECT json_quote('abc"xyz');
--#
SELECT json_quote(3.14159);
--#
SELECT json_quote(12345);
--#
SELECT json_quote(null);
--#
SELECT json_valid('" \  "');
--#
SELECT json_valid('" \! "');
--#
SELECT json_valid('" \" "');
--#
SELECT json_valid('" \# "');
--#
SELECT json_valid('" \$ "');
--#
SELECT json_valid('" \% "');
--#
SELECT json_valid('" \& "');
--#
SELECT json_valid('" \'' "');
--#
SELECT json_valid('" \( "');
--#
SELECT json_valid('" \) "');
--#
SELECT json_valid('" \* "');
--#
SELECT json_valid('" \+ "');
--#
SELECT json_valid('" \, "');
--#
SELECT json_valid('" \- "');
--#
SELECT json_valid('" \. "');
--#
SELECT json_valid('" \/ "');
--#
SELECT json_valid('" \0 "');
--#
SELECT json_valid('" \1 "');
--#
SELECT json_valid('" \2 "');
--#
SELECT json_valid('" \3 "');
--#
SELECT json_valid('" \4 "');
--#
SELECT json_valid('" \5 "');
--#
SELECT json_valid('" \6 "');
--#
SELECT json_valid('" \7 "');
--#
SELECT json_valid('" \8 "');
--#
SELECT json_valid('" \9 "');
--#
SELECT json_valid('" \: "');
--#
SELECT json_valid('" \; "');
--#
SELECT json_valid('" \< "');
--#
SELECT json_valid('" \= "');
--#
SELECT json_valid('" \> "');
--#
SELECT json_valid('" \? "');
--#
SELECT json_valid('" \@ "');
--#
SELECT json_valid('" \A "');
--#
SELECT json_valid('" \B "');
--#
SELECT json_valid('" \C "');
--#
SELECT json_valid('" \D "');
--#
SELECT json_valid('" \E "');
--#
SELECT json_valid('" \F "');
--#
SELECT json_valid('" \G "');
--#
SELECT json_valid('" \H "');
--#
SELECT json_valid('" \I "');
--#
SELECT json_valid('" \J "');
--#
SELECT json_valid('" \K "');
--#
SELECT json_valid('" \L "');
--#
SELECT json_valid('" \M "');
--#
SELECT json_valid('" \N "');
--#
SELECT json_valid('" \O "');
--#
SELECT json_valid('" \P "');
--#
SELECT json_valid('" \Q "');
--#
SELECT json_valid('" \R "');
--#
SELECT json_valid('" \S "');
--#
SELECT json_valid('" \T "');
--#
SELECT json_valid('" \U "');
--#
SELECT json_valid('" \V "');
--#
SELECT json_valid('" \W "');
--#
SELECT json_valid('" \X "');
--#
SELECT json_valid('" \Y "');
--#
SELECT json_valid('" \Z "');
--#
SELECT json_valid('" \[ "');
--#
SELECT json_valid('" \\ "');
--#
SELECT json_valid('" \] "');
--#
SELECT json_valid('" \^ "');
--#
SELECT json_valid('" \_ "');
--#
SELECT json_valid('" \` "');
--#
SELECT json_valid('" \a "');
--#
SELECT json_valid('" \b "');
--#
SELECT json_valid('" \c "');
--#
SELECT json_valid('" \d "');
--#
SELECT json_valid('" \e "');
--#
SELECT json_valid('" \f "');
--#
SELECT json_valid('" \g "');
--#
SELECT json_valid('" \h "');
--#
SELECT json_valid('" \i "');
--#
SELECT json_valid('" \j "');
--#
SELECT json_valid('" \k "');
--#
SELECT json_valid('" \l "');
--#
SELECT json_valid('" \m "');
--#
SELECT json_valid('" \n "');
--#
SELECT json_valid('" \o "');
--#
SELECT json_valid('" \p "');
--#
SELECT json_valid('" \q "');
--#
SELECT json_valid('" \r "');
--#
SELECT json_valid('" \s "');
--#
SELECT json_valid('" \t "');
--#
SELECT json_valid('" \u "');
--#
SELECT json_valid('" \ua "');
--#
SELECT json_valid('" \uab "');
--#
SELECT json_valid('" \uabc "');
--#
SELECT json_valid('" \uabcd "');
--#
SELECT json_valid('" \uFEDC "');
--#
SELECT json_valid('" \u1234 "');
--#
SELECT json_valid('" \v "');
--#
SELECT json_valid('" \w "');
--#
SELECT json_valid('" \x "');
--#
SELECT json_valid('" \y "');
--#
SELECT json_valid('" \z "');
--#
SELECT json_valid('" \{ "');
--#
SELECT json_valid('" \| "');
--#
SELECT json_valid('" \} "');
--#
SELECT json_valid('" \~ "');
--#
CREATE TABLE t12(x);
--#
INSERT INTO t12(x) VALUES(
    '{"settings":
        {"layer2":
           {"hapax.legomenon":
              {"forceDisplay":true,
               "transliterate":true,
               "add.footnote":true,
               "summary.report":true},
            "dis.legomenon":
              {"forceDisplay":true,
               "transliterate":false,
               "add.footnote":false,
               "summary.report":true},
            "tris.legomenon":
              {"forceDisplay":true,
               "transliterate":false,
               "add.footnote":false,
               "summary.report":false}
           }
        }
     }');
--#
SELECT json_remove(x, '$.settings.layer2."dis.legomenon".forceDisplay')
    FROM t12;
--#
SELECT json_remove(jsonb(x), '$.settings.layer2."dis.legomenon".forceDisplay')
    FROM t12;
--#
SELECT json_extract(x, '$.settings.layer2."tris.legomenon"."summary.report"')
    FROM t12;
--#
SELECT json_extract(jsonb(x), '$.settings.layer2."tris.legomenon"."summary.report"')
    FROM t12;
--#
CREATE TABLE t1(id, json);
--#
INSERT INTO t1(id,json) VALUES(1,'{"items":[3,5]}');
--#
CREATE TABLE t2(id, json);
--#
INSERT INTO t2(id,json) VALUES(2,'{"value":2}');
--#
INSERT INTO t2(id,json) VALUES(3,'{"value":3}');
--#
INSERT INTO t2(id,json) VALUES(4,'{"value":4}');
--#
INSERT INTO t2(id,json) VALUES(5,'{"value":5}');
--#
INSERT INTO t2(id,json) VALUES(6,'{"value":6}');
--#
SELECT * FROM t1 CROSS JOIN t2
   WHERE EXISTS(SELECT 1 FROM json_each(t1.json,'$.items') AS Z
                 WHERE Z.value==t2.id);
--#
SELECT * FROM t2 CROSS JOIN t1
   WHERE EXISTS(SELECT 1 FROM json_each(t1.json,'$.items') AS Z
                 WHERE Z.value==t2.id);
--#
SELECT fullkey FROM json_each('123');
--#
SELECT fullkey FROM json_each('123.56');
--#
SELECT fullkey FROM json_each('"hello"');
--#
SELECT fullkey FROM json_each('null');
--#
SELECT fullkey FROM json_tree('123');
--#
SELECT fullkey FROM json_tree('123.56');
--#
SELECT fullkey FROM json_tree('"hello"');
--#
SELECT fullkey FROM json_tree('null');
--#
SELECT * FROM JSON_EACH('{"a":1, "b":2}');
--#
SELECT xyz.* FROM JSON_EACH('{"a":1, "b":2}') AS xyz;
--#
SELECT * FROM (JSON_EACH('{"a":1, "b":2}'));
--#
SELECT xyz.* FROM (JSON_EACH('{"a":1, "b":2}')) AS xyz;
--#
SELECT length(json_extract('"abc\uD834\uDD1Exyz"','$'));
--#
SELECT length(json_extract('"\uD834\uDD1E"','$'));
--#
SELECT unicode(json_extract('"\uD834\uDD1E"','$'));
--#
SELECT * FROM t1 LEFT JOIN t2 ON (SELECT b FROM json_each ORDER BY 1);
--#
SELECT json_valid('{"":5}');
--#
SELECT json_extract('{"":5}', '$.""');
--#
SELECT json_extract('[3,{"a":4,"":[5,{"hi":6},7]},8]', '$[1].""[1].hi');
--#
SELECT json_extract('[3,{"a":4,"":[5,{"hi":6},7]},8]', '$[1].""[1]."hi"');
--#
SELECT json_object('a',2e370,'b',-3e380);
--#
SELECT json_object('a',2e370,'b',-3e380)->>'a';
--#
SELECT json_object('a',2e370,'b',-3e380)->>'b';
--#
SELECT json_valid(NULL);
--#
SELECT json_error_position(NULL);
--#
SELECT json(NULL);
--#
SELECT json_array(NULL);
--#
SELECT json_extract(NULL);
--#
SELECT json_insert(NULL,'$',123);
--#
SELECT NULL->0;
--#
SELECT NULL->>0;
--#
SELECT '{a:5}'->NULL;
--#
SELECT '{a:5}'->>NULL;
--#
SELECT json_patch(NULL,'{a:5}');
--#
SELECT json_patch('{a:5}',NULL);
--#
SELECT json_patch(NULL,NULL);
--#
SELECT json_remove(NULL,'$');
--#
SELECT json_remove('{a:5,b:7}',NULL);
--#
SELECT json_replace(NULL,'$.a',123);
--#
SELECT json_replace('{a:5,b:7}',NULL,NULL);
--#
SELECT json_set(NULL,'$.a',123);
--#
SELECT json_set('{a:5,b:7}',NULL,NULL);
--#
SELECT json_type(NULL);
--#
SELECT json_type('{a:5,b:7}',NULL);
--#
SELECT json_quote(NULL);
--#
SELECT count(*) FROM json_each(NULL);
--#
SELECT count(*) FROM json_tree(NULL);
--#
WITH c(x) AS (VALUES(1),(2.0),(NULL),('three'))
  SELECT json_group_array(x) FROM c;
--#
WITH c(x,y) AS (VALUES('a',1),('b',2.0),('c',NULL),(NULL,'three'),('e','four'))
  SELECT json_group_object(x,y) FROM c;
--#
SELECT json_set(
    '{}',
    '$.a', json('1'),
    '$.a', json('2'),
    '$.b', json('3'),
    '$.b', json('4'),
    '$.c', json('5'),
    '$.c', json('6')
  );
--#
SELECT json_replace(
    '{"a":7,"b":8,"c":9}',
    '$.a', json('1'),
    '$.a', json('2'),
    '$.b', json('3'),
    '$.b', json('4'),
    '$.c', json('5'),
    '$.c', json('6')
  );
--#
SELECT j, j->>0, j->>1
    FROM (SELECT json_set(json_set('[]','$[#]',0), '$[#]',1) AS j);
--#
SELECT j, j->>0, j->>1
    FROM (SELECT json_set('[]','$[#]',0,'$[#]',1) AS j);
--#
SELECT json_array(1,printf('%.1000c','x'),x'abcd',3);
--#
SELECT jsonb_array(1,printf('%.1000c','x'),x'abcd',3);
--#
SELECT json_object('a',printf('%.1000c','x'),2,2.5);
--#
SELECT jsonb_object('a',printf('%.1000c','x'),2,2.5);
--#
SELECT json_object('a',1,'b');
--#
SELECT json_object('a',printf('%.1000c','x'),'b',x'abcd');
--#
SELECT json_quote(x'3031323334');
--#
SELECT json_quote(123,456)
--#
SELECT json_quote()
--#
SELECT json_extract('{"":8}', '$.');
--#
INSERT INTO t1 VALUES(0), (json('not-valid-json'));
--#
SELECT json_object(NULL,5);
--#
SELECT json_object('ex','[52,3.14159]');
--#
SELECT json(jsonb_object('ex','[52,3.14159]'));
--#
SELECT json_object('ex',json('[52,3.14159]'));
--#
SELECT json(jsonb_object('ex',json('[52,3.14159]')));
--#
SELECT json_object('ex',jsonb('[52,3.14159]'));
--#
SELECT json(jsonb_object('ex',jsonb('[52,3.14159]')));
--#
SELECT json_object('ex',json_array(52,3.14159));
--#
SELECT json(jsonb_object('ex',json_array(52,3.14159)));
--#
SELECT json_object('ex',jsonb_array(52,3.14159));
--#
SELECT json(jsonb_object('ex',jsonb_array(52,3.14159)));
--#
SELECT json(' { "this" : "is", "a": [ "test" ] } ');
--#
SELECT json(jsonb(' { "this" : "is", "a": [ "test" ] } '));
--#
SELECT json_array(1,2,'3',4);
--#
SELECT json(jsonb_array(1,2,'3',4));
--#
SELECT json_array('[1,2]');
--#
SELECT json(jsonb_array('[1,2]'));
--#
SELECT json_array(json_array(1,2));
--#
SELECT json_array(jsonb_array(1,2));
--#
SELECT json(jsonb_array(json_array(1,2)));
--#
SELECT json(jsonb_array(jsonb_array(1,2)));
--#
SELECT json_array(1,null,'3','[4,5]','{"six":7.7}');
--#
SELECT json(jsonb_array(1,null,'3','[4,5]','{"six":7.7}'));
--#
SELECT json_array(1,null,'3',json('[4,5]'),json('{"six":7.7}'));
--#
SELECT json_array(1,null,'3',jsonb('[4,5]'),json('{"six":7.7}'));
--#
SELECT json(jsonb_array(1,null,'3',json('[4,5]'),json('{"six":7.7}')));
--#
SELECT json(jsonb_array(1,null,'3',jsonb('[4,5]'),jsonb('{"six":7.7}')));
--#
SELECT json_array_length('[1,2,3,4]');
--#
SELECT json_array_length(jsonb('[1,2,3,4]'));
--#
SELECT json_array_length( json_remove('[1,2,3,4]','$[2]') );
--#
SELECT json_array_length( jsonb_remove('[1,2,3,4]','$[2]') );
--#
SELECT json_array_length('[1,2,3,4]', '$');
--#
SELECT json_array_length(jsonb('[1,2,3,4]'), '$');
--#
SELECT json_array_length('[1,2,3,4]', '$[2]');
--#
SELECT json_array_length(jsonb('[1,2,3,4]'), '$[2]');
--#
SELECT json_array_length('{"one":[1,2,3]}');
--#
SELECT json_array_length(jsonb('{"one":[1,2,3]}'), '$.one');
--#
SELECT json_array_length('{"one":[1,2,3]}', '$.two');
--#
SELECT json_array_length(jsonb('{"one":[1,2,3]}'), '$.two');
--#
SELECT json_extract('{"a":2,"c":[4,5,{"f":7}]}', '$');
--#
SELECT json_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$');
--#
SELECT json(jsonb_extract('{"a":2,"c":[4,5,{"f":7}]}', '$'));
--#
SELECT json(jsonb_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$'));
--#
SELECT json_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.c');
--#
SELECT json_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$.c');
--#
SELECT json(jsonb_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.c'));
--#
SELECT json(jsonb_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$.c'));
--#
SELECT json_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.c[2]');
--#
SELECT json_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$.c[2]');
--#
SELECT json(jsonb_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$.c[2]'));
--#
SELECT json(jsonb_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.c[2]'));
--#
SELECT json_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.c[2].f');
--#
SELECT jsonb_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.c[2].f');
--#
SELECT json_extract('{"a":2,"c":[4,5],"f":7}','$.c','$.a');
--#
SELECT json_extract(jsonb('{"a":2,"c":[4,5],"f":7}'),'$.c','$.a');
--#
SELECT json(jsonb_extract('{"a":2,"c":[4,5],"f":7}','$.c','$.a'));
--#
SELECT json(jsonb_extract(jsonb('{"a":2,"c":[4,5],"f":7}'),'$.c','$.a'));
--#
SELECT json_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.x');
--#
SELECT jsonb_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.x');
--#
SELECT json_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.x', '$.a');
--#
SELECT json_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$.x', '$.a');
--#
SELECT json(jsonb_extract(jsonb('{"a":2,"c":[4,5,{"f":7}]}'), '$.x', '$.a'));
--#
SELECT json(jsonb_extract('{"a":2,"c":[4,5,{"f":7}]}', '$.x', '$.a'));
--#
SELECT json_insert('{"a":2,"c":4}', '$.a', 99);
--#
SELECT json_insert(jsonb('{"a":2,"c":4}'), '$.a', 99);
--#
SELECT json(jsonb_insert('{"a":2,"c":4}', '$.a', 99));
--#
SELECT json(jsonb_insert(jsonb('{"a":2,"c":4}'), '$.a', 99));
--#
SELECT json_insert('{"a":2,"c":4}', '$.e', 99);
--#
SELECT json_insert(jsonb('{"a":2,"c":4}'), '$.e', 99);
--#
SELECT json(jsonb_insert('{"a":2,"c":4}', '$.e', 99));
--#
SELECT json(jsonb_insert(jsonb('{"a":2,"c":4}'), '$.e', 99));
--#
SELECT json_replace('{"a":2,"c":4}', '$.a', 99);
--#
SELECT json_replace(jsonb('{"a":2,"c":4}'), '$.a', 99);
--#
SELECT json(jsonb_replace('{"a":2,"c":4}', '$.a', 99));
--#
SELECT json(jsonb_replace(jsonb('{"a":2,"c":4}'), '$.a', 99));
--#
SELECT json_replace('{"a":2,"c":4}', '$.e', 99);
--#
SELECT json_replace(jsonb('{"a":2,"c":4}'), '$.e', 99);
--#
SELECT json(jsonb_replace('{"a":2,"c":4}', '$.e', 99));
--#
SELECT json(jsonb_replace(jsonb('{"a":2,"c":4}'), '$.e', 99));
--#
SELECT json_set('{"a":2,"c":4}', '$.a', 99);
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.a', 99);
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.a', 99));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.a', 99));
--#
SELECT json_set('{"a":2,"c":4}', '$.e', 99);
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.e', 99);
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.e', 99));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.e', 99));
--#
SELECT json_set('{"a":2,"c":4}', '$.c', '[97,96]');
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.c', '[97,96]');
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.c', '[97,96]'));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.c', '[97,96]'));
--#
SELECT json_set('{"a":2,"c":4}', '$.c', json('[97,96]'));
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.c', json('[97,96]'));
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.c', json('[97,96]')));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.c', json('[97,96]')));
--#
SELECT json_set('{"a":2,"c":4}', '$.c', jsonb('[97,96]'));
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.c', jsonb('[97,96]'));
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.c', jsonb('[97,96]')));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.c', jsonb('[97,96]')));
--#
SELECT json_set('{"a":2,"c":4}', '$.c', json_array(97,96));
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.c', json_array(97,96));
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.c', json_array(97,96)));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.c', json_array(97,96)));
--#
SELECT json_set('{"a":2,"c":4}', '$.c', jsonb_array(97,96));
--#
SELECT json_set(jsonb('{"a":2,"c":4}'), '$.c', jsonb_array(97,96));
--#
SELECT json(jsonb_set('{"a":2,"c":4}', '$.c', jsonb_array(97,96)));
--#
SELECT json(jsonb_set(jsonb('{"a":2,"c":4}'), '$.c', jsonb_array(97,96)));
--#
SELECT json_object('a',2,'c',4);
--#
SELECT json(jsonb_object('a',2,'c',4));
--#
SELECT json_object('a',2,'c','{e:5}');
--#
SELECT json(jsonb_object('a',2,'c','{e:5}'));
--#
SELECT json_object('a',2,'c',json_object('e',5));
--#
SELECT json(jsonb_object('a',2,'c',json_object('e',5)));
--#
SELECT json_object('a',2,'c',jsonb_object('e',5));
--#
SELECT json(jsonb_object('a',2,'c',jsonb_object('e',5)));
--#
SELECT json_remove('[0,1,2,3,4]','$[2]');
--#
SELECT json_remove(jsonb('[0,1,2,3,4]'),'$[2]');
--#
SELECT json(jsonb_remove('[0,1,2,3,4]','$[2]'));
--#
SELECT json(jsonb_remove(jsonb('[0,1,2,3,4]'),'$[2]'));
--#
SELECT json_remove('[0,1,2,3,4]','$[2]','$[0]');
--#
SELECT json_remove(jsonb('[0,1,2,3,4]'),'$[2]','$[0]');
--#
SELECT json(jsonb_remove('[0,1,2,3,4]','$[2]','$[0]'));
--#
SELECT json(jsonb_remove(jsonb('[0,1,2,3,4]'),'$[2]','$[0]'));
--#
SELECT json_remove('[0,1,2,3,4]','$[0]','$[2]');
--#
SELECT json_remove(jsonb('[0,1,2,3,4]'),'$[0]','$[2]');
--#
SELECT json(jsonb_remove('[0,1,2,3,4]','$[0]','$[2]'));
--#
SELECT json(jsonb_remove(jsonb('[0,1,2,3,4]'),'$[0]','$[2]'));
--#
SELECT json_remove('{"x":25,"y":42}');
--#
SELECT json_remove(jsonb('{"x":25,"y":42}'));
--#
SELECT json(jsonb_remove('{"x":25,"y":42}'));
--#
SELECT json(jsonb_remove(jsonb('{"x":25,"y":42}')));
--#
SELECT json_remove('{"x":25,"y":42}','$.z');
--#
SELECT json_remove(jsonb('{"x":25,"y":42}'),'$.z');
--#
SELECT json(jsonb_remove('{"x":25,"y":42}','$.z'));
--#
SELECT json(jsonb_remove(jsonb('{"x":25,"y":42}'),'$.z'));
--#
SELECT json_remove('{"x":25,"y":42}','$.y');
--#
SELECT json_remove(jsonb('{"x":25,"y":42}'),'$.y');
--#
SELECT json(jsonb_remove('{"x":25,"y":42}','$.y'));
--#
SELECT json(jsonb_remove(jsonb('{"x":25,"y":42}'),'$.y'));
--#
SELECT json_remove('{"x":25,"y":42}','$');
--#
SELECT json_remove(jsonb('{"x":25,"y":42}'),'$');
--#
SELECT json(jsonb_remove('{"x":25,"y":42}','$'));
--#
SELECT json(jsonb_remove(jsonb('{"x":25,"y":42}'),'$'));
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[0]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[0]');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[1]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[1]');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[2]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[2]');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[3]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[3]');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[4]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[4]');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[5]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[5]');
--#
SELECT json_type('{"a":[2,3.5,true,false,null,"x"]}','$.a[6]');
--#
SELECT json_type(x'cc0f1761cb0b133235332e350102001778','$.a[6]');
--#
SELECT json_valid(char(123)||'"x":35'||char(125));
--#
SELECT json_valid(char(123)||'"x":35');
--#
CREATE TABLE user(name,phone,phoneb);
--#
INSERT INTO user(name,phone) VALUES
     ('Alice','["919-555-2345","804-555-3621"]'),
     ('Bob','["201-555-8872"]'),
     ('Cindy','["704-555-9983"]'),
     ('Dave','["336-555-8421","704-555-4321","803-911-4421"]');
--#
UPDATE user SET phoneb=jsonb(phone);
--#
SELECT DISTINCT user.name
    FROM user, json_each(user.phone)
   WHERE json_each.value LIKE '704-%'
   ORDER BY 1;
--#
SELECT DISTINCT user.name
    FROM user, json_each(user.phoneb)
   WHERE json_each.value LIKE '704-%'
   ORDER BY 1;
--#
UPDATE user
     SET phone=json_extract(phone,'$[0]')
   WHERE json_array_length(phone)<2;
--#
SELECT name, substr(phone,1,5) FROM user ORDER BY name;
--#
SELECT name FROM user WHERE phone LIKE '704-%'
  UNION
  SELECT user.name
    FROM user, json_each(user.phone)
   WHERE json_valid(user.phone)
     AND json_each.value LIKE '704-%';
--#
CREATE TABLE big(json JSON);
--#
INSERT INTO big(json) VALUES('{
    "id":123,
    "stuff":[1,2,3,4],
    "partlist":[
       {"uuid":"bb108722-572e-11e5-9320-7f3b63a4ca74"},
       {"uuid":"c690dc14-572e-11e5-95f9-dfc8861fd535"},
       {"subassembly":[
          {"uuid":"6fa5181e-5721-11e5-a04e-57f3d7b32808"}
       ]}
    ]
  }');
--#
INSERT INTO big(json) VALUES('{
    "id":456,
    "stuff":["hello","world","xyzzy"],
    "partlist":[
       {"uuid":false},
       {"uuid":"c690dc14-572e-11e5-95f9-dfc8861fd535"}
    ]
  }');
--#
SELECT big.rowid, fullkey, value
    FROM big, json_tree(big.json)
   WHERE json_tree.type NOT IN ('object','array')
   ORDER BY +big.rowid, +json_tree.id
--#
SELECT big.rowid, fullkey, value
    FROM big, json_tree(jsonb(big.json))
   WHERE json_tree.type NOT IN ('object','array')
   ORDER BY +big.rowid, +json_tree.id
--#
SELECT big.rowid, fullkey, atom
    FROM big, json_tree(big.json)
   WHERE atom IS NOT NULL
   ORDER BY +big.rowid, +json_tree.id
--#
SELECT DISTINCT json_extract(big.json,'$.id')
    FROM big, json_tree(big.json,'$.partlist')
   WHERE json_tree.key='uuid'
     AND json_tree.value='6fa5181e-5721-11e5-a04e-57f3d7b32808';
--#
SELECT DISTINCT json_extract(big.json,'$.id')
    FROM big, json_tree(big.json,'$')
   WHERE json_tree.key='uuid'
     AND json_tree.value='6fa5181e-5721-11e5-a04e-57f3d7b32808';
--#
SELECT DISTINCT json_extract(big.json,'$.id')
    FROM big, json_tree(big.json)
   WHERE json_tree.key='uuid'
     AND json_tree.value='6fa5181e-5721-11e5-a04e-57f3d7b32808';
--#
SELECT json_valid(char(32)  || '"xyz"')
--#
SELECT json_valid(char(200) || '"xyz"')
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<0x20)
  SELECT x FROM c WHERE json_valid(printf('{"a":"x%sz"}', char(x))) ORDER BY x;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<0x1f)
  SELECT sum(json_valid(json_quote('a'||char(x)||'z'))) FROM c ORDER BY x;
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY, x JSON);
--#
INSERT INTO t1(id,x) VALUES
   (1, '{"a":null}'),
   (2, '{"a":123}'),
   (3, '{"a":4.5}'),
   (4, '{"a":"six"}'),
   (5, '{"a":[7,8]}'),
   (6, '{"a":{"b":9}}'),
   (7, '{"b":999}');
--#
SELECT
    id,
    x->'a' AS '->',
    CASE WHEN subtype(x->'a') THEN 'json' ELSE typeof(x->'a') END AS 'type',
    x->>'a' AS '->>',
    CASE WHEN subtype(x->>'a') THEN 'json' ELSE typeof(x->>'a') END AS 'type',
    json_extract(x,'$.a') AS 'json_extract',
    CASE WHEN subtype(json_extract(x,'$.a'))
         THEN 'json' ELSE typeof(json_extract(x,'$.a')) END AS 'type'
    FROM t1 ORDER BY id;
--#
INSERT INTO t1(x) VALUES('[null,123,4.5,"six",[7,8],{"b":9}]');
--#
WITH c(y) AS (VALUES(0),(1),(2),(3),(4),(5),(6))
  SELECT
    y,
    x->y AS '->',
    CASE WHEN subtype(x->y) THEN 'json' ELSE typeof(x->y) END AS 'type',
    x->>y AS '->>',
    CASE WHEN subtype(x->>y) THEN 'json' ELSE typeof(x->>y) END AS 'type',
    json_extract(x,format('$[%d]',y)) AS 'json_extract',
    CASE WHEN subtype(json_extract(x,format('$[%d]',y)))
      THEN 'json' ELSE typeof(json_extract(x,format('$[%d]',y))) END AS 'type'
  FROM c, t1 ORDER BY y;
--#
WITH c(y) AS (VALUES(0),(1),(2),(3),(4),(5),(6))
  SELECT
    y,
    x->y AS '->',
    CASE WHEN subtype(if(json_valid(x),x->y)) THEN 'json'
         ELSE typeof(x->y) END AS 'type',
    x->>y AS '->>',
    CASE WHEN subtype(x->>y) THEN 'json' ELSE typeof(x->>y) END AS 'type',
    json_extract(x,format('$[%d]',y)) AS 'json_extract',
    CASE WHEN subtype(json_extract(x,format('$[%d]',y)))
      THEN 'json' ELSE typeof(json_extract(x,format('$[%d]',y))) END AS 'type'
  FROM c, t1 ORDER BY y;
--#
CREATE TABLE t1(a1 DATE, a2 INTEGER PRIMARY KEY, a3 INTEGER, memo TEXT);
--#
CREATE INDEX t1x1 ON t1(a3, a1, memo->>'y');
--#
INSERT INTO t1(a2,a1,a3,memo) VALUES (876, '2023-08-03', 5, '{"x":77,"y":4}');
--#
UPDATE t1 SET memo = JSON_REMOVE(memo, '$.y');
--#
UPDATE t1 SET memo = JSON_SET(memo, '$.y', 6)
    WHERE a2 IN (876) AND JSON_TYPE(memo, '$.y') IS NULL;
--#
SELECT '{"1":"one","2":"two","3":"three"}'->>'2';
--#
SELECT '{"1":"one","2":"two","3":"three"}'->>2;
--#
SELECT '["zero","one","two"]'->>'1';
--#
SELECT '["zero","one","two"]'->>1;
--#
SELECT '{"1":"one","2":"two","3":"three"}'->'2';
--#
SELECT '{"1":"one","2":"two","3":"three"}'->2;
--#
SELECT '["zero","one","two"]'->'1';
--#
SELECT '["zero","one","two"]'->1;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION SELECT x+1 FROM c WHERE x<100)
  INSERT INTO t1(a,b,c) SELECT x, x%3, printf('n%d',x)  FROM c;
--#
UPDATE t1 SET a='orange' WHERE rowid=39;
--#
UPDATE t1 SET a=32.5 WHERE rowid=31;
--#
UPDATE t1 SET a=x'303132' WHERE rowid=29;
--#
UPDATE t1 SET a=NULL WHERE rowid=37;
--#
SELECT json_group_array(a) FROM t1 WHERE a<0 AND typeof(a)!='blob';
--#
SELECT json_group_array(a) FROM t1
   WHERE rowid BETWEEN 31 AND 39;
--#
SELECT json_array_length(json_group_array(a)) FROM t1
   WHERE rowid BETWEEN 31 AND 39;
--#
SELECT b, json_group_array(a) FROM t1 WHERE rowid<10 GROUP BY b ORDER BY b;
--#
SELECT json_group_object(c,a) FROM t1 WHERE a<0 AND typeof(a)!='blob';
--#
SELECT json_group_object(c,a) FROM t1
   WHERE rowid BETWEEN 31 AND 39 AND rowid%2==1;
--#
SELECT b, json_group_object(c,a) FROM t1
   WHERE rowid<7 GROUP BY b ORDER BY b;
--#
INSERT INTO t1 VALUES(1),('abc');
--#
SELECT
     json_group_array(x),
     json_group_array(json_object('x',x))
    FROM t1;
--#
INSERT INTO t4 VALUES
      (1),
      ('a,b'),
      (3),
      ('x"y'),
      (5),
      (6),
      (7);
--#
SELECT json_group_array(x) OVER (ROWS 2 PRECEDING) FROM t4;
--#
SELECT json_group_object(rowid, x) OVER (ROWS 2 PRECEDING) FROM t4;
--#
SELECT json_group_array(a) FROM t1;
--#
SELECT json_group_object(c,a) FROM t1;
--#
SELECT json_patch('{
       "a": "b",
       "c": {
         "d": "e",
         "f": "g"
       }
     }','{
       "a":"z",
       "c": {
         "f": null
       }
     }');
--#
SELECT json_patch('{
       "a": "b",
       "c": {
         "d": "e",
         "f": "g"
       }
     }','{
       a:"z",
       c: {
         f: null
       }
     }');
--#
SELECT json_patch('{
       a: "b",
       c: {
         d: "e",
         f: "g"
       }
     }','{
       "a":"z",
       "c": {
         "f": null
       }
     }');
--#
SELECT json_patch('{
       a: "b",
       c: {
         d: "e",
         f: "g"
       }
     }','{
       a:"z",
       c: {
         f: null
       }
     }');
--#
SELECT json_patch('{
       "title": "Goodbye!",
       "author" : {
         "givenName" : "John",
         "familyName" : "Doe"
       },
       "tags":[ "example", "sample" ],
       "content": "This will be unchanged"
     }','{
       "title": "Hello!",
       "phoneNumber": "+01-123-456-7890",
       "author": {
         "familyName": null
       },
       "tags": [ "example" ]
     }');
--#
SELECT json_patch('[1,2,3]','{"x":null}');
--#
SELECT json_patch('[1,2,3]','{"x":null,"y":1,"z":null}');
--#
SELECT json_patch('{}','{"a":{"bb":{"ccc":null}}}');
--#
SELECT json_patch('{}','{"a":{"bb":{"ccc":[1,null,3]}}}');
--#
SELECT json_patch('{}','{"a":{"bb":{"ccc":[1,{"dddd":null},3]}}}');
--#
SELECT json_patch('{"a":"b"}','{"a":"c"}');
--#
SELECT coalesce(json_patch(null,'{"a":"c"}'), 'real-null');
--#
SELECT json_patch('{"a":"b"}','{"b":"c"}');
--#
SELECT json_patch('{"a":"b"}','{"a":null}');
--#
SELECT json_patch('{"a":"b","b":"c"}','{"a":null}');
--#
SELECT json_patch('{"a":["b"]}','{"a":"c"}');
--#
SELECT json_patch('{"a":"c"}','{"a":["b"]}');
--#
SELECT json_patch('{"a":{"b":"c"}}','{"a":{"b":"d","c":null}}');
--#
SELECT json_patch('{"a":[{"b":"c"}]}','{"a":[1]}');
--#
SELECT json_patch('["a","b"]','["c","d"]');
--#
SELECT json_patch('{"a":"b"}','["c"]');
--#
SELECT json_patch('{"a":"foo"}','null');
--#
SELECT coalesce(json_patch('{"a":"foo"}',null), 'real-null');
--#
SELECT json_patch('{"a":"foo"}','"bar"');
--#
SELECT json_patch('{"e":null}','{"a":1}');
--#
SELECT json_patch('[1,2]','{"a":"b","c":null}');
--#
SELECT json_patch('{"x":{"one":1}}','{"x":{"two":2},"x":"three"}');
--#
CREATE TABLE obj(x);
--#
INSERT INTO obj VALUES('{"a":1,"b":2}');
--#
SELECT * FROM obj;
--#
UPDATE obj SET x = json_insert(x, '$.c', 3);
--#
SELECT json_extract(x, '$.b') FROM obj;
--#
SELECT json_extract(x, '$."b"') FROM obj;
--#
UPDATE obj SET x = json_set(x, '$."b"', 555);
--#
UPDATE obj SET x = json_set(x, '$."d"', 4);
--#
SELECT json_extract(x, '$."d"') FROM obj;
--#
SELECT json_extract(j, '$.b[#-]') FROM t1;
--#
SELECT json_extract(j, '$.b[#9]') FROM t1;
--#
SELECT json_extract(j, '$.b[#+2]') FROM t1;
--#
SELECT json_extract(j, '$.b[#-1') FROM t1;
--#
SELECT json_extract(j, '$.b[#-1x]') FROM t1;
--#
CREATE TABLE t1(j);
--#
INSERT INTO t1(j) VALUES('{"a":1,"b":[1,[2,3],4],"c":99}');
--#
SELECT count(*)
      FROM t1, json_tree(j0) AS rt
     WHERE rt.type NOT IN ('object','array')
       AND rt.atom IS NOT (j0 ->> rt.fullkey);
--#
SELECT count(*)
      FROM t1, json_tree(j5) AS rt
     WHERE rt.type NOT IN ('object','array')
       AND rt.atom IS NOT (j0 ->> rt.fullkey);
--#
DELETE FROM kv;
--#
INSERT INTO kv
      SELECT rt.rowid, rt.fullkey, rt.atom
        FROM t1, json_tree(j0) AS rt
       WHERE rt.type NOT IN ('object','array');
--#
SELECT count(*)
      FROM t1, kv
     WHERE key NOT LIKE '%]'
       AND json_remove(j5,key)->>key IS NOT NULL
--#
SELECT count(*)
      FROM t1, kv
     WHERE key NOT LIKE '%]'
       AND json_insert(json_remove(j5,key),key,val)->>key IS NOT val
--#
UPDATE t1 SET p=json_patch(j0,j5);
--#
SELECT count(*)
      FROM t1, kv
     WHERE p->>key IS NOT val
--#
SELECT j0 FROM t1 WHERE json(j0)!=json(json_pretty(j0));
--#
SELECT j5 FROM t1 WHERE json(j5)!=json(json_pretty(j5));
--#
CREATE TEMP TABLE t1(j0,j5,p);
--#
CREATE TEMP TABLE kv(n,key,val);
--#
SELECT json_valid( CAST('{"a":1}' AS BLOB) );
--#
SELECT json_valid( CAST('{"a":1}' AS BLOB), 1);
--#
SELECT json_valid( CAST('{"a":1}' AS BLOB), 2);
--#
SELECT json_valid( CAST('{"a":1}' AS BLOB), 4);
--#
SELECT json_valid( CAST('{"a":1}' AS BLOB), 8);
--#
SELECT CAST('{"a":123}' AS blob) -> 'a';
--#
SELECT CAST('{"a":123}' AS blob) ->> 'a';
--#
SELECT json_extract(CAST('{"a":123}' AS blob), '$.a');
--#
SELECT json_insert(CAST('{"a":123}' AS blob),'$.b',456);
--#
SELECT json_remove(CAST('{"a":123,"b":456}' AS blob),'$.a');
--#
SELECT json_set(CAST('{"a":123,"b":456}' AS blob),'$.a',789);
--#
SELECT json_replace(CAST('{"a":123,"b":456}' AS blob),'$.a',789);
--#
SELECT json_type(CAST('{"a":123,"b":456}' AS blob));
--#
SELECT json(CAST('{"a":123,"b":456}' AS blob));
--#
SELECT key, value FROM json_tree( CAST('{"a":123,"b":456}' AS blob) )
      WHERE atom;
--#
SELECT count(*) FROM t1 WHERE json(j0)==json(json_pretty(j0,NULL));
--#
SELECT count(*) FROM t1 WHERE json(j0)==json(json_pretty(j0,''));
--#
SELECT count(*) FROM t1 WHERE json(j0)==json(json_pretty(j0,char(9)));
--#
SELECT count(*) FROM t1 WHERE json(j0)==json(json_pretty(j0,'/*hello*/'));
--#
CREATE TEMP TABLE t1(j0,j5);
--#
WITH RECURSIVE c(n) AS (VALUES(0) UNION ALL SELECT n+1 FROM c WHERE n<9)
  INSERT INTO t1 SELECT random_json(n), random_json5(n) FROM c;
--#
WITH c(x) AS (VALUES('{a:5,b:6}'))
  SELECT x->>'a', json(x), json_valid(x), NOT json_error_position(x) FROM c;
--#
SELECT '[7,null,{a:5,b:6},[8,9]]'->>'$[2].b';
--#
SELECT '{ $123 : 789 }'->>'$."$123"';
--#
SELECT '{ _123$xyz : 789 }'->>'$."_123$xyz"';
--#
SELECT '{ MNO_123$xyz : 789 }'->>'$."MNO_123$xyz"';
--#
SELECT json('{ MNO_123$xyz : 789 }');
--#
SELECT '{ MNO_123æxyz : 789 }'->>'MNO_123æxyz';
--#
WITH c(x) AS (VALUES('{"a":5, "b":6, }'))
  SELECT x->>'b', json(x), json_valid(x), NOT json_error_position(x) FROM c;
--#
SELECT '{a:5, b:6 , }'->>'b';
--#
WITH c(x) AS (VALUES('[5, 6,]'))
  SELECT x->>1, json(x), json_valid(x), NOT json_error_position(x) FROM c;
--#
SELECT '[5, 6 , ]'->>1;
--#
WITH c(x) AS (VALUES('{"a": ''abcd''}'))
  SELECT x->>'a', json(x), json_valid(x), NOT json_error_position(x) FROM c;
--#
SELECT '{b: 123, ''a'': ''ab\''cd''}'->>'a';
--#
WITH c(x) AS (VALUES('{a: "abc'||char(0x5c,0x0a)||'xyz"}'))
  SELECT x->>'a', json(x), json_valid(x), NOT json_error_position(x) FROM c;
--#
SELECT ('{a: "abc'||char(0x5c,0x0d)||'xyz"}')->>'a';
--#
SELECT ('{a: "abc'||char(0x5c,0x0d,0x0a)||'xyz"}')->>'a';
--#
SELECT ('{a: "abc'||char(0x5c,0x2028)||'xyz"}')->>'a';
--#
SELECT ('{a: "abc'||char(0x5c,0x2029)||'xyz"}')->>'a';
--#
SELECT ('{a: "abc'||char(0x5c,0x27)||'xyz"}')->>'a';
--#
SELECT ('{a: "abc'||char(0x5c,0x22)||'xyz"}')->>'a';
--#
SELECT ('{a: "abc'||char(0x5c,0x5c)||'xyz"}')->>'a';
--#
SELECT hex(('{a: "abc\bxyz"}')->>'a');
--#
SELECT hex(('{a: "abc\f\n\r\t\vxyz"}')->>'a');
--#
SELECT hex(('{a: "abc\0xyz"}')->>'a');
--#
SELECT '{a: "abc\x35\x4f\x6Exyz"}'->>'a';
--#
SELECT '{a: "\x6a\x6A\x6b\x6B\x6c\x6C\x6d\x6D\x6e\x6E\x6f\x6F"}'->>'a';
--#
SELECT '{a: 0x0}'->>'a';
--#
SELECT '{a: -0x0}'->>'a';
--#
SELECT '{a: +0x0}'->>'a';
--#
SELECT '{a: 0xabcdef}'->>'a';
--#
SELECT '{a: -0xaBcDeF}'->>'a';
--#
SELECT '{a: +0xABCDEF}'->>'a';
--#
WITH c(x) AS (VALUES('{x: 4.}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: +4.}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: -4.}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: .5}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: -.5}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: +.5}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: 4.e0}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: +4.e1}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: -4.e2}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: .5e3}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: -.5e-1}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: +.5e-2}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: +Infinity}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: -Infinity}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: Infinity}')) SELECT x->>'x', json(x) FROM c;
--#
WITH c(x) AS (VALUES('{x: NaN}')) SELECT x->>'x', json(x) FROM c;
--#
SELECT '{a: +123}'->'a';
--#
SELECT ' /* abc */ { /*def*/ aaa /* xyz */ : // to the end of line
          123 /* xyz */ , /* 123 */ }'->>'aaa';
--#
SELECT (char(0x09,0x0a,0x0b,0x0c,0x0d,0x20,0xa0,0x2028,0x2029)
          || '{a: "xyz"}')->>'a';
--#
SELECT ('{a:' || char(0x09,0x0a,0x0b,0x0c,0x0d,0x20,0xa0,0x2028,0x2029)
          || '"xyz"}')->>'a';
--#
SELECT (char(0x1680,0x2000,0x2001,0x2002,0x2003,0x2004,0x2005,
               0x2006,0x2007,0x2008,0x2009,0x200a,0x3000,0xfeff)
          || '{a: "xyz"}')->>'a';
--#
SELECT ('{a: ' ||char(0x1680,0x2000,0x2001,0x2002,0x2003,0x2004,0x2005,
                        0x2006,0x2007,0x2008,0x2009,0x200a,0x3000,0xfeff)
          || ' "xyz"}')->>'a';
--#
SELECT json('{x:''a "b" c''}');
--#
SELECT json('{ MNO_123/xyz : 789 }');
--#
SELECT '{a:5, b:6 ,, }'->>'b';
--#
SELECT '{a:5, b:6, ,}'->>'b';
--#
SELECT '[5, 6,,]'->>1;
--#
SELECT '[5, 6 , , ]'->>1;
--#
CREATE TABLE t1(x JSON);
--#
INSERT INTO t1(x) VALUES('{a:{b:{c:"hello",},},}');
--#
SELECT fullkey FROM t1, json_tree(x);
--#
SELECT json_error_position('{a:null,{"h":[1,[1,2,3]],"j":"abc"}:true}');
--#
SELECT '{"a\x62c":123}' ->> 'abc';
--#
SELECT '{"abc":123}' ->> 'a\x62c';
--#
INSERT INTO t1 VALUES(json_insert('{}','$.a\',111,'$."b\\"',222));
--#
INSERT INTO t1 VALUES(jsonb_insert('{}','$.a\',111,'$."b\\"',222));
--#
SELECT x->'$.a\', x->'$.a\\', x->'$."a\\"', x->'$."b\\"' FROM t1;
--#
SELECT json_patch('{"a\x62c":123}','{"ab\x63":456}') ->> 'abc';
--#
SELECT * FROM json_tree('{"\u0017":1}','$."\x17"');
--#
SELECT json_extract('{"A\"Key":1}', '$.A"Key');
--#
SELECT json_extract('{"A\"Key":1}', '$."A\"Key"');
--#
SELECT JSON_SET('{}', '$."\"Key"', 1);
--#
SELECT json('{a:null,{"h":[1,[1,2,3]],"j":"abc"}:true}');
--#
SELECT '{a:null,{"h":[1,[1,2,3]],"j":"abc"}:true}'->'$h[#-1]';
--#
CREATE TABLE t1(x JSON BLOB);
--#
INSERT INTO t1 VALUES(jsonb('{a:5,b:{x:10,y:11},c:[1,2,3,4]}'));
--#
SELECT x'8ce6ffffffff171333' -> '$';
--#
CREATE TRIGGER after_t2 AFTER INSERT ON t2 BEGIN
      INSERT INTO t3 VALUES(new.x, new.y);
    END;
--#
INSERT INTO t2 VALUES(5000000000, 1);
--#
create table t1 (k integer primary key);
--#
insert into t1 values (1);
--#
insert into t1 values (NULL);
--#
select last_insert_rowid();
--#
create table t1w (k integer primary key) WITHOUT ROWID;
--#
insert into t1w values (123456);
--#
select last_insert_rowid(); -- returns 3 from above.
--#
update t1 set k=4 where k=2;
--#
delete from t1 where k=4;
--#
create table t2 (k integer primary key, val1, val2, val3);
--#
create view v as select * from t1;
--#
delete from t2;
--#
create trigger r1 after insert on t1 for each row begin
            insert into t2 values (NEW.k*2, last_insert_rowid(), NULL, NULL);
            update t2 set k=k+10, val2=100+last_insert_rowid();
            update t2 set val3=1000+last_insert_rowid();
        end;
--#
insert into t1 values (13);
--#
select val1 from t2;
--#
select val2 from t2;
--#
select val3 from t2;
--#
drop trigger r1;
--#
create trigger r1 after update on t1 for each row begin
            insert into t2 values (NEW.k*2, last_insert_rowid(), NULL, NULL);
            update t2 set k=k+10, val2=100+last_insert_rowid();
            update t2 set val3=1000+last_insert_rowid();
        end;
--#
update t1 set k=14 where k=3;
--#
create trigger r1 instead of insert on v for each row begin
            insert into t2 values (NEW.k*2, last_insert_rowid(), NULL, NULL);
            update t2 set k=k+10, val2=100+last_insert_rowid();
            update t2 set val3=1000+last_insert_rowid();
        end;
--#
insert into v values (15);
--#
drop trigger r1;  -- This was not created if views are disabled.
--#
create trigger r1 before delete on t1 for each row begin
            insert into t2 values (77, last_insert_rowid(), NULL, NULL);
            update t2 set k=k+10, val2=100+last_insert_rowid();
            update t2 set val3=1000+last_insert_rowid();
        end;
--#
delete from t1 where k=1;
--#
create trigger r1 instead of update on v for each row begin
            insert into t2 values (NEW.k*2, last_insert_rowid(), NULL, NULL);
            update t2 set k=k+10, val2=100+last_insert_rowid();
            update t2 set val3=1000+last_insert_rowid();
        end;
--#
update v set k=16 where k=14;
--#
drop table t1; drop table t2; drop trigger r1;
--#
create temp table t1 (k integer primary key);
--#
create temp table t2 (k integer primary key);
--#
create temp view v1 as select * from t1;
--#
create temp view v2 as select * from t2;
--#
create temp table rid (k integer primary key, rin, rout);
--#
insert into rid values (1, NULL, NULL);
--#
insert into rid values (2, NULL, NULL);
--#
create temp trigger r1 instead of insert on v1 for each row begin
            update rid set rin=last_insert_rowid() where k=1;
            insert into t1 values (100+NEW.k);
            insert into v2 values (100+last_insert_rowid());
            update rid set rout=last_insert_rowid() where k=1;
        end;
--#
create temp trigger r2 instead of insert on v2 for each row begin
            update rid set rin=last_insert_rowid() where k=2;
            insert into t2 values (1000+NEW.k);
            update rid set rout=last_insert_rowid() where k=2;
        end;
--#
insert into t1 values (77);
--#
insert into v1 values (5);
--#
select rin from rid where k=1;
--#
select rout from rid where k=1;
--#
select rin from rid where k=2;
--#
select rout from rid where k=2;
--#
INSERT INTO t2 VALUES(123456789012345,0)
--#
select changes()
--#
update t0 set x=3 where x=4
--#
SELECT changes();
--#
DELETE FROM t3 WHERE a IS NOT NULL;
--#
CREATE INDEX t3_i1 ON t3(a);
--#
SELECT total_changes()
--#
SELECT total_changes();
--#
create table t0 (x);
--#
insert into t0 values (1);
--#
insert into t0 values (2);
--#
select changes(), total_changes();
--#
update t0 set x=3 where x=1;
--#
update t0 set x=x+changes() where x=3;
--#
select count() from t0 where x=8;
--#
update t0 set x=77 where x=88;
--#
select changes();
--#
delete from t0 where x=2;
--#
create table t2 (k integer primary key, v1, v2);
--#
create trigger r1 after insert on t1 for each row begin
            insert into t2 values (NULL, changes(), NULL);
            update t0 set x=x;
            update t2 set v2=changes();
        end;
--#
select v1 from t2;
--#
select v2 from t2;
--#
delete from t2; delete from t2;
--#
create trigger r1 after update on t1 for each row begin
            insert into t2 values (NULL, changes(), NULL);
            delete from t0 where oid=1 or oid=2;
            update t2 set v2=changes();
        end;
--#
update t1 set k=k;
--#
create trigger r1 before delete on t1 for each row begin
            insert into t2 values (NULL, changes(), NULL);
            insert into t0 values (5);
            update t2 set v2=changes();
        end;
--#
delete from t1;
--#
drop table t0; drop table t1; drop table t2;
--#
create temp table t0(x);
--#
create temp table n1 (k integer primary key, n);
--#
create temp table n2 (k integer primary key, n);
--#
create temp trigger r1 instead of insert on v1 for each row begin
            insert into n1 values (NULL, changes());
            update t0 set x=x*10 where x=1;
            insert into n1 values (NULL, changes());
            insert into t1 values (NEW.k);
            insert into n1 values (NULL, changes());
            update t0 set x=x*10 where x=0;
            insert into v2 values (100+NEW.k);
            insert into n1 values (NULL, changes());
        end;
--#
create temp trigger r2 instead of insert on v2 for each row begin
            insert into n2 values (NULL, changes());
            insert into t2 values (1000+NEW.k);
            insert into n2 values (NULL, changes());
            update t0 set x=x*100 where x=0;
            insert into n2 values (NULL, changes());
            delete from t0 where x=2;
            insert into n2 values (NULL, changes());
        end;
--#
delete from t1 where k=88;
--#
select n from n1;
--#
select n from n2;
--#
CREATE TABLE t12nc(id INTEGER, x TEXT UNIQUE COLLATE nocase);
--#
INSERT INTO t12nc VALUES(1,'abcde'),(2,'uvwxy'),(3,'ABCDEF');
--#
CREATE TABLE t12b(id INTEGER, x TEXT UNIQUE COLLATE binary);
--#
INSERT INTO t12b VALUES(1,'abcde'),(2,'uvwxy'),(3,'ABCDEF');
--#
SELECT id FROM t12nc WHERE x LIKE 'abc%' ORDER BY +id;
--#
SELECT id FROM t12b WHERE x LIKE 'abc%' ORDER BY +id;
--#
SELECT id FROM t12nc WHERE x LIKE 'abc%' COLLATE binary ORDER BY +id;
--#
SELECT id FROM t12b WHERE x LIKE 'abc%' COLLATE binary ORDER BY +id;
--#
SELECT id FROM t12nc WHERE x LIKE 'abc%' COLLATE nocase ORDER BY +id;
--#
SELECT id FROM t12b WHERE x LIKE 'abc%' COLLATE nocase ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t12nc WHERE x LIKE 'abc%' ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t12b WHERE x LIKE 'abc%' ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t12nc WHERE x LIKE 'abc%' COLLATE nocase ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t12b WHERE x LIKE 'abc%' COLLATE nocase ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t12nc WHERE x LIKE 'abc%' COLLATE binary ORDER BY +id;
--#
EXPLAIN QUERY PLAN
  SELECT id FROM t12b WHERE x LIKE 'abc%' COLLATE binary ORDER BY +id;
--#
SELECT char(0x304d) LIKE char(0x306d);
--#
SELECT char(0x4d) LIKE char(0x306d);
--#
SELECT char(0x304d) LIKE char(0x6d);
--#
SELECT char(0x4d) LIKE char(0x6d);
--#
CREATE TABLE t15(x TEXT COLLATE nocase, y, PRIMARY KEY(x));
--#
INSERT INTO t15(x,y) VALUES
    ('abcde',1), ('ab%de',2), ('a_cde',3),
    ('uvwxy',11),('uvwx%',12),('uvwx_',13),
    ('_bcde',21),('%bcde',22),
    ('abcd_',31),('abcd%',32),
    ('ab%xy',41);
--#
SELECT y FROM t15 WHERE x LIKE 'ab/%d%' ESCAPE '/';
--#
EXPLAIN QUERY PLAN
  SELECT y FROM t15 WHERE x LIKE 'ab/%d%' ESCAPE '/';
--#
EXPLAIN QUERY PLAN
  SELECT y FROM t15 WHERE x LIKE 'ab/%d%' ESCAPE '//';
--#
EXPLAIN QUERY PLAN
  SELECT y FROM t15 WHERE x LIKE 'ab/%d%' ESCAPE '';
--#
SELECT y FROM t15 WHERE x LIKE 'abcdx%%' ESCAPE 'x';
--#
SELECT y FROM t15 WHERE x LIKE 'abx%%' ESCAPE 'x' ORDER BY +y
--#
EXPLAIN QUERY PLAN
  SELECT y FROM t15 WHERE x LIKE 'abx%%' ESCAPE 'x' ORDER BY +y
--#
SELECT y FROM t15 WHERE x LIKE '/%bc%' ESCAPE '/';
--#
EXPLAIN QUERY PLAN
  SELECT y FROM t15 WHERE x LIKE '/%bc%' ESCAPE '/';
--#
CREATE TABLE t1(a INTEGER COLLATE NOCASE);
--#
INSERT INTO t1 VALUES(' 1x');
--#
INSERT INTO t1 VALUES(' 1-');
--#
SELECT * FROM t1 WHERE a LIKE ' 1%';
--#
SELECT * FROM t1 WHERE a LIKE ' 1-';
--#
SELECT 'x' LIKE '%' ESCAPE '_';
--#
INSERT INTO t1 VALUES(1,'abc'),(2,'ABC'),(3,'Abc');
--#
CREATE VIEW t2 AS SELECT * FROM t1 WHERE y LIKE 'a%';
--#
PRAGMA case_sensitive_like=OFF;
--#
PRAGMA case_sensitive_like=ON;
--#
SELECT x FROM t1 WHERE x LIKE 'abc' ORDER BY 1;
--#
SELECT x FROM t1 WHERE x GLOB 'abc' ORDER BY 1;
--#
SELECT x FROM t1 WHERE x LIKE 'ABC' ORDER BY 1;
--#
SELECT x FROM t1 WHERE x LIKE 'aBc' ORDER BY 1;
--#
PRAGMA case_sensitive_like; -- no argument; does not change setting
--#
PRAGMA case_sensitive_like;  -- No argument, does not change setting.
--#
SELECT x FROM t1 WHERE x REGEXP 'abc' ORDER BY 1;
--#
SELECT x FROM t1 WHERE x REGEXP '^abc' ORDER BY 1;
--#
SELECT x FROM t1 WHERE x MATCH '*abc*' ORDER BY 1;
--#
SELECT x FROM t1 WHERE x MATCH 'abc*' ORDER BY 1;
--#
PRAGMA case_sensitive_like=on;
--#
PRAGMA case_sensitive_like=on
--#
PRAGMA case_sensitive_like=off
--#
CREATE TABLE t2(x TEXT COLLATE NOCASE);
--#
INSERT INTO t2 SELECT * FROM t1 ORDER BY rowid;
--#
CREATE INDEX i2 ON t2(x COLLATE NOCASE);
--#
INSERT INTO t2 VALUES('ZZ-upper-upper');
--#
INSERT INTO t2 VALUES('zZ-lower-upper');
--#
INSERT INTO t2 VALUES('Zz-upper-lower');
--#
INSERT INTO t2 VALUES('zz-lower-lower');
--#
SELECT * FROM t2 WHERE x LIKE '''a%'
--#
SELECT rowid, * FROM t1 WHERE rowid GLOB '1*' ORDER BY rowid;
--#
CREATE TABLE t10(
        a INTEGER PRIMARY KEY,
        b INTEGER COLLATE nocase UNIQUE,
        c NUMBER COLLATE nocase UNIQUE,
        d BLOB COLLATE nocase UNIQUE,
        e COLLATE nocase UNIQUE,
        f TEXT COLLATE nocase UNIQUE
      );
--#
INSERT INTO t10 VALUES(1,1,1,1,1,1);
--#
INSERT INTO t10 VALUES(12,12,12,12,12,12);
--#
INSERT INTO t10 VALUES(123,123,123,123,123,123);
--#
INSERT INTO t10 VALUES(234,234,234,234,234,234);
--#
INSERT INTO t10 VALUES(345,345,345,345,345,345);
--#
INSERT INTO t10 VALUES(45,45,45,45,45,45);
--#
CREATE TABLE t10b(
        a INTEGER PRIMARY KEY,
        b INTEGER UNIQUE,
        c NUMBER UNIQUE,
        d BLOB UNIQUE,
        e UNIQUE,
        f TEXT UNIQUE
      );
--#
INSERT INTO t10b SELECT * FROM t10;
--#
CREATE TABLE t11(
      a INTEGER PRIMARY KEY,
      b TEXT COLLATE nocase,
      c TEXT COLLATE binary
    );
--#
INSERT INTO t11 VALUES(1, 'a','a');
--#
INSERT INTO t11 VALUES(2, 'ab','ab');
--#
INSERT INTO t11 VALUES(3, 'abc','abc');
--#
INSERT INTO t11 VALUES(4, 'abcd','abcd');
--#
INSERT INTO t11 VALUES(5, 'A','A');
--#
INSERT INTO t11 VALUES(6, 'AB','AB');
--#
INSERT INTO t11 VALUES(7, 'ABC','ABC');
--#
INSERT INTO t11 VALUES(8, 'ABCD','ABCD');
--#
INSERT INTO t11 VALUES(9, 'x','x');
--#
INSERT INTO t11 VALUES(10, 'yz','yz');
--#
INSERT INTO t11 VALUES(11, 'X','X');
--#
INSERT INTO t11 VALUES(12, 'YZ','YZ');
--#
SELECT count(*) FROM t11;
--#
INSERT INTO t1 VALUES(:str)
--#
INSERT INTO t3 VALUES('ZZ-upper-upper');
--#
INSERT INTO t3 VALUES('zZ-lower-upper');
--#
INSERT INTO t3 VALUES('Zz-upper-lower');
--#
INSERT INTO t3 VALUES('zz-lower-lower');
--#
INSERT INTO t8 VALUES('abcdef');
--#
INSERT INTO t8 VALUES('ghijkl');
--#
INSERT INTO t8 VALUES('mnopqr');
--#
SELECT 1, x FROM t8 WHERE x LIKE '%h%';
--#
SELECT 2, x FROM t8 WHERE x LIKE '%h%' ESCAPE 'x';
--#
CREATE INDEX t11b ON t11(b);
--#
DROP INDEX t11b;
--#
CREATE INDEX t11bnc ON t11(b COLLATE nocase);
--#
CREATE INDEX t11bb ON t11(b COLLATE binary);
--#
CREATE INDEX t11cnc ON t11(c COLLATE nocase);
--#
CREATE INDEX t11cb ON t11(c COLLATE binary);
--#
PRAGMA trusted_schema=OFF
--#
CREATE TABLE t1(x INT, y COLLATE NOCASE);
--#
INSERT INTO t1(x,y) VALUES(1,CAST(x'01' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(2,CAST(x'02' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(3,CAST(x'03' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(4,CAST(x'04' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(5,CAST(x'05' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(6,CAST(x'06' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(7,CAST(x'07' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(8,CAST(x'08' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(9,CAST(x'09' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(10,CAST(x'0a' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(11,CAST(x'0b' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(12,CAST(x'0c' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(13,CAST(x'0d' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(14,CAST(x'0e' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(15,CAST(x'0f' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(16,CAST(x'10' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(17,CAST(x'11' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(18,CAST(x'12' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(19,CAST(x'13' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(20,CAST(x'14' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(21,CAST(x'15' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(22,CAST(x'16' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(23,CAST(x'17' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(24,CAST(x'18' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(25,CAST(x'19' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(26,CAST(x'1a' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(27,CAST(x'1b' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(28,CAST(x'1c' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(29,CAST(x'1d' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(30,CAST(x'1e' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(31,CAST(x'1f' AS TEXT));
--#
INSERT INTO t1(x,y) VALUES(32,' ');
--#
INSERT INTO t1(x,y) VALUES(33,'!');
--#
INSERT INTO t1(x,y) VALUES(34,'"');
--#
INSERT INTO t1(x,y) VALUES(35,'#');
--#
INSERT INTO t1(x,y) VALUES(36,'$');
--#
INSERT INTO t1(x,y) VALUES(37,'%');
--#
INSERT INTO t1(x,y) VALUES(38,'&');
--#
INSERT INTO t1(x,y) VALUES(39,'''');
--#
INSERT INTO t1(x,y) VALUES(40,'(');
--#
INSERT INTO t1(x,y) VALUES(41,')');
--#
INSERT INTO t1(x,y) VALUES(42,'*');
--#
INSERT INTO t1(x,y) VALUES(43,'+');
--#
INSERT INTO t1(x,y) VALUES(44,',');
--#
INSERT INTO t1(x,y) VALUES(45,'-');
--#
INSERT INTO t1(x,y) VALUES(46,'.');
--#
INSERT INTO t1(x,y) VALUES(47,'/');
--#
INSERT INTO t1(x,y) VALUES(48,'0');
--#
INSERT INTO t1(x,y) VALUES(49,'1');
--#
INSERT INTO t1(x,y) VALUES(50,'2');
--#
INSERT INTO t1(x,y) VALUES(51,'3');
--#
INSERT INTO t1(x,y) VALUES(52,'4');
--#
INSERT INTO t1(x,y) VALUES(53,'5');
--#
INSERT INTO t1(x,y) VALUES(54,'6');
--#
INSERT INTO t1(x,y) VALUES(55,'7');
--#
INSERT INTO t1(x,y) VALUES(56,'8');
--#
INSERT INTO t1(x,y) VALUES(57,'9');
--#
INSERT INTO t1(x,y) VALUES(58,':');
--#
INSERT INTO t1(x,y) VALUES(59,';');
--#
INSERT INTO t1(x,y) VALUES(60,'<');
--#
INSERT INTO t1(x,y) VALUES(61,'=');
--#
INSERT INTO t1(x,y) VALUES(62,'>');
--#
INSERT INTO t1(x,y) VALUES(63,'?');
--#
INSERT INTO t1(x,y) VALUES(64,'@');
--#
INSERT INTO t1(x,y) VALUES(65,'A');
--#
INSERT INTO t1(x,y) VALUES(66,'B');
--#
INSERT INTO t1(x,y) VALUES(67,'C');
--#
INSERT INTO t1(x,y) VALUES(68,'D');
--#
INSERT INTO t1(x,y) VALUES(69,'E');
--#
INSERT INTO t1(x,y) VALUES(70,'F');
--#
INSERT INTO t1(x,y) VALUES(71,'G');
--#
INSERT INTO t1(x,y) VALUES(72,'H');
--#
INSERT INTO t1(x,y) VALUES(73,'I');
--#
INSERT INTO t1(x,y) VALUES(74,'J');
--#
INSERT INTO t1(x,y) VALUES(75,'K');
--#
INSERT INTO t1(x,y) VALUES(76,'L');
--#
INSERT INTO t1(x,y) VALUES(77,'M');
--#
INSERT INTO t1(x,y) VALUES(78,'N');
--#
INSERT INTO t1(x,y) VALUES(79,'O');
--#
INSERT INTO t1(x,y) VALUES(80,'P');
--#
INSERT INTO t1(x,y) VALUES(81,'Q');
--#
INSERT INTO t1(x,y) VALUES(82,'R');
--#
INSERT INTO t1(x,y) VALUES(83,'S');
--#
INSERT INTO t1(x,y) VALUES(84,'T');
--#
INSERT INTO t1(x,y) VALUES(85,'U');
--#
INSERT INTO t1(x,y) VALUES(86,'V');
--#
INSERT INTO t1(x,y) VALUES(87,'W');
--#
INSERT INTO t1(x,y) VALUES(88,'X');
--#
INSERT INTO t1(x,y) VALUES(89,'Y');
--#
INSERT INTO t1(x,y) VALUES(90,'Z');
--#
INSERT INTO t1(x,y) VALUES(91,'[');
--#
INSERT INTO t1(x,y) VALUES(92,'\');
--#
INSERT INTO t1(x,y) VALUES(93,']');
--#
INSERT INTO t1(x,y) VALUES(94,'^');
--#
INSERT INTO t1(x,y) VALUES(95,'_');
--#
INSERT INTO t1(x,y) VALUES(96,'`');
--#
INSERT INTO t1(x,y) VALUES(97,'a');
--#
INSERT INTO t1(x,y) VALUES(98,'b');
--#
INSERT INTO t1(x,y) VALUES(99,'c');
--#
INSERT INTO t1(x,y) VALUES(100,'d');
--#
INSERT INTO t1(x,y) VALUES(101,'e');
--#
INSERT INTO t1(x,y) VALUES(102,'f');
--#
INSERT INTO t1(x,y) VALUES(103,'g');
--#
INSERT INTO t1(x,y) VALUES(104,'h');
--#
INSERT INTO t1(x,y) VALUES(105,'i');
--#
INSERT INTO t1(x,y) VALUES(106,'j');
--#
INSERT INTO t1(x,y) VALUES(107,'k');
--#
INSERT INTO t1(x,y) VALUES(108,'l');
--#
INSERT INTO t1(x,y) VALUES(109,'m');
--#
INSERT INTO t1(x,y) VALUES(110,'n');
--#
INSERT INTO t1(x,y) VALUES(111,'o');
--#
INSERT INTO t1(x,y) VALUES(112,'p');
--#
INSERT INTO t1(x,y) VALUES(113,'q');
--#
INSERT INTO t1(x,y) VALUES(114,'r');
--#
INSERT INTO t1(x,y) VALUES(115,'s');
--#
INSERT INTO t1(x,y) VALUES(116,'t');
--#
INSERT INTO t1(x,y) VALUES(117,'u');
--#
INSERT INTO t1(x,y) VALUES(118,'v');
--#
INSERT INTO t1(x,y) VALUES(119,'w');
--#
INSERT INTO t1(x,y) VALUES(120,'x');
--#
INSERT INTO t1(x,y) VALUES(121,'y');
--#
INSERT INTO t1(x,y) VALUES(122,'z');
--#
INSERT INTO t1(x,y) VALUES(123,'{');
--#
INSERT INTO t1(x,y) VALUES(124,'|');
--#
INSERT INTO t1(x,y) VALUES(125,'}');
--#
INSERT INTO t1(x,y) VALUES(126,'~');
--#
INSERT INTO t1(x,y) VALUES(127,CAST(x'7f' AS TEXT));
--#
CREATE TABLE t2(x INT, y COLLATE NOCASE);
--#
CREATE TABLE t3(x INT, y COLLATE NOCASE);
--#
INSERT INTO t3 SELECT x, 'abc' || y || 'xyz' FROM t1;
--#
CREATE INDEX i3 ON t3(y);
--#
CREATE TABLE t1(a,b TEXT COLLATE nocase);
--#
INSERT INTO t1(a,b)
     VALUES(1,'abc'),
           (2,'ABX'),
           (3,'BCD'),
           (4,x'616263'),
           (5,x'414258'),
           (6,x'424344');
--#
CREATE INDEX t1ba ON t1(b,a);
--#
SELECT a, b FROM t1 WHERE b LIKE 'aB%' ORDER BY +a;
--#
SELECT a, b FROM t1 WHERE +b LIKE 'aB%' ORDER BY +a;
--#
CREATE TABLE t2(a, b TEXT);
--#
INSERT INTO t2 SELECT a, b FROM t1;
--#
CREATE INDEX t2ba ON t2(b,a);
--#
SELECT a, b FROM t2 WHERE b GLOB 'ab*' ORDER BY +a;
--#
SELECT a, b FROM t2 WHERE +b GLOB 'ab*' ORDER BY +a;
--#
SELECT a, b FROM t2 WHERE b>=x'6162' AND b GLOB 'ab*'
--#
SELECT a, b FROM t2 WHERE +b>=x'6162' AND +b GLOB 'ab*'
--#
SELECT a, b FROM t2 WHERE b GLOB 'ab*' AND b>=x'6162'
--#
SELECT a, b FROM t2 WHERE +b GLOB 'ab*' AND +b>=x'6162'
--#
CREATE TABLE t3(x TEXT PRIMARY KEY COLLATE nocase);
--#
INSERT INTO t3(x) VALUES('aaa'),('abc'),('abd'),('abe'),('acz');
--#
INSERT INTO t3(x) SELECT CAST(x AS blob) FROM t3;
--#
SELECT quote(x) FROM t3 WHERE x LIKE 'ab%' ORDER BY x;
--#
SELECT quote(x) FROM t3 WHERE x LIKE 'ab%' ORDER BY x DESC;
--#
SELECT quote(x) FROM t3 WHERE x LIKE 'ab%' ORDER BY +x DESC;
--#
SELECT quote(x) FROM t3 WHERE x LIKE 'ab%' ORDER BY x ASC;
--#
SELECT quote(x) FROM t3 WHERE x LIKE 'ab%' ORDER BY +x ASC;
--#
CREATE INDEX t4x ON t4(x DESC);
--#
INSERT INTO t4(x) SELECT x FROM t3;
--#
SELECT quote(x) FROM t4 WHERE x LIKE 'ab%' ORDER BY x;
--#
SELECT quote(x) FROM t4 WHERE x LIKE 'ab%' ORDER BY x DESC;
--#
SELECT quote(x) FROM t4 WHERE x LIKE 'ab%' ORDER BY +x DESC;
--#
SELECT quote(x) FROM t4 WHERE x LIKE 'ab%' ORDER BY x ASC;
--#
SELECT quote(x) FROM t4 WHERE x LIKE 'ab%' ORDER BY +x ASC;
--#
CREATE TABLE t5a(x INT UNIQUE COLLATE nocase);
--#
INSERT INTO t5a(x) VALUES('/abc'),(123),(-234);
--#
SELECT x FROM t5a WHERE x LIKE '/%';
--#
SELECT x FROM t5a WHERE x LIKE '/a%';
--#
SELECT x FROM t5a WHERE x LIKE '^12%' ESCAPE '^';
--#
SELECT x FROM t5a WHERE x LIKE '^-2%' ESCAPE '^';
--#
CREATE TABLE t5b(x INT UNIQUE COLLATE binary);
--#
INSERT INTO t5b(x) VALUES('/abc'),(123),(-234);
--#
SELECT x FROM t5b WHERE x GLOB '/*';
--#
SELECT x FROM t5b WHERE x GLOB '/a*';
--#
CREATE TABLE t5c (c0 REAL);
--#
CREATE INDEX t5c_0 ON t5c(c0 COLLATE NOCASE);
--#
INSERT INTO t5c(rowid, c0) VALUES (99,'+/');
--#
SELECT * FROM t5c WHERE (c0 LIKE '+/');
--#
CREATE TABLE t0(c0 INT UNIQUE COLLATE NOCASE);
--#
INSERT INTO t0(c0) VALUES ('./');
--#
SELECT * FROM t0 WHERE t0.c0 LIKE './';
--#
INSERT INTO t0(c0) VALUES ('.1%');
--#
SELECT * FROM t0 WHERE t0.c0 LIKE '.1%';
--#
CREATE TABLE t0(c0 UNIQUE);
--#
INSERT INTO t0(c0) VALUES(-1);
--#
SELECT * FROM t0 WHERE t0.c0 GLOB '-*';
--#
SELECT t0.c0 GLOB '-*' FROM t0;
--#
CREATE TABLE t1(path TEXT COLLATE nocase PRIMARY KEY,a,b,c) WITHOUT ROWID;
--#
CREATE TABLE t2(path TEXT,x,y,z);
--#
CREATE INDEX t2path ON t2(path COLLATE nocase);
--#
CREATE INDEX t2path2 ON t2(path);
--#
PRAGMA encoding = 'UTF-16be';
--#
CREATE TABLE Example(word TEXT NOT NULL);
--#
CREATE INDEX Example_word on Example(word);
--#
INSERT INTO Example VALUES(char(0x307F));
--#
SELECT char(0x307F)=='み';
--#
SELECT * FROM Example WHERE word GLOB 'み*'
--#
SELECT * FROM Example WHERE word >= char(0x307F) AND word < char(0x3080);
--#
SELECT typeof(x) FROM t1
--#
PRAGMA case_sensitive_like=ON
--#
SELECT 123 LIMIT 1 OFFSET 0
--#
SELECT 123 LIMIT 1 OFFSET 1
--#
SELECT 123 LIMIT 0 OFFSET 0
--#
SELECT 123 LIMIT 0 OFFSET 1
--#
SELECT 123 LIMIT -1 OFFSET 0
--#
SELECT 123 LIMIT -1 OFFSET 1
--#
CREATE TABLE t1(a PRIMARY KEY, b TEXT);
--#
CREATE TABLE t4(c PRIMARY KEY, d);
--#
CREATE TABLE t5(e PRIMARY KEY, f);
--#
CREATE TABLE t6(g, h);
--#
CREATE TABLE t3_a(k, v);
--#
CREATE TABLE t3_b(k, v);
--#
INSERT INTO t5(e,f) VALUES(500000,'orange');
--#
INSERT INTO t4(c,d) VALUES(300000,'blue'),(400,'green'),(8000,'grey');
--#
INSERT INTO t1(a,b) VALUES(300000,'purple');
--#
INSERT INTO t3_a VALUES(300000,'yellow'),(500,'pink'),(8000,'red');
--#
INSERT INTO t6 default values;
--#
SELECT (
      SELECT 100000 FROM
          (SELECT 200000 FROM t6 WHERE a = ( SELECT 300000 FROM t3 WHERE a ) ),
          (SELECT 400000 FROM t5 WHERE e=500000),
          (SELECT 600000 FROM t4 WHERE c=a)
  ) FROM t1;
--#
CREATE TABLE t1(x int, y int);
--#
SELECT count(*) FROM t1 LIMIT  5
--#
SELECT x FROM t1 ORDER BY x LIMIT 5
--#
SELECT x FROM t1 ORDER BY x LIMIT 5 OFFSET 2
--#
SELECT x FROM t1 ORDER BY x+1 LIMIT 5 OFFSET -2
--#
SELECT x FROM t1 ORDER BY x+1 LIMIT 2, -5
--#
SELECT x FROM t1 ORDER BY x+1 LIMIT -2, 5
--#
SELECT x FROM t1 ORDER BY x+1 LIMIT -2, -5
--#
SELECT x FROM t1 ORDER BY x LIMIT 2, 5
--#
SELECT x FROM t1 ORDER BY x LIMIT 5 OFFSET 5
--#
SELECT x FROM t1 ORDER BY x LIMIT 50 OFFSET 30
--#
SELECT x FROM t1 ORDER BY x LIMIT 30, 50
--#
SELECT x FROM t1 ORDER BY x LIMIT 50 OFFSET 50
--#
SELECT * FROM t1 AS a, t1 AS b ORDER BY a.x, b.x LIMIT 5
--#
SELECT * FROM t1 AS a, t1 AS b ORDER BY a.x, b.x LIMIT 5 OFFSET 32
--#
CREATE VIEW v1 AS SELECT * FROM t1 LIMIT 2;
--#
SELECT count(*) FROM (SELECT * FROM v1);
--#
CREATE TABLE t2 AS SELECT * FROM t1 LIMIT 2;
--#
SELECT count(*) FROM t1 WHERE rowid IN (SELECT rowid FROM t1 LIMIT 2);
--#
SELECT z FROM (SELECT y*10+x AS z FROM t1 ORDER BY x LIMIT 10)
      ORDER BY z LIMIT 5;
--#
INSERT INTO t3 SELECT x FROM t1 ORDER BY x LIMIT 10 OFFSET 1;
--#
INSERT INTO t3 SELECT x+(SELECT max(x) FROM t3) FROM t3;
--#
SELECT max(x) FROM t3
--#
SELECT x FROM t3 LIMIT 2 OFFSET 10000
--#
CREATE TABLE t4 AS SELECT x,
       'abcdefghijklmnopqrstuvwyxz ABCDEFGHIJKLMNOPQRSTUVWYXZ' || x ||
       'abcdefghijklmnopqrstuvwyxz ABCDEFGHIJKLMNOPQRSTUVWYXZ' || x ||
       'abcdefghijklmnopqrstuvwyxz ABCDEFGHIJKLMNOPQRSTUVWYXZ' || x ||
       'abcdefghijklmnopqrstuvwyxz ABCDEFGHIJKLMNOPQRSTUVWYXZ' || x ||
       'abcdefghijklmnopqrstuvwyxz ABCDEFGHIJKLMNOPQRSTUVWYXZ' || x AS y
    FROM t3 LIMIT 1000;
--#
SELECT x FROM t4 ORDER BY y DESC LIMIT 1 OFFSET 999;
--#
INSERT INTO t5 SELECT x-y, x+y FROM t1 WHERE x BETWEEN 10 AND 15
        ORDER BY x LIMIT 2;
--#
SELECT * FROM t5 ORDER BY x;
--#
INSERT INTO t5 SELECT x-y, x+y FROM t1 WHERE x BETWEEN 10 AND 15
        ORDER BY x DESC LIMIT 2;
--#
INSERT INTO t5 SELECT x-y, x+y FROM t1 WHERE x ORDER BY x DESC LIMIT 31;
--#
SELECT * FROM t5 ORDER BY x LIMIT 2;
--#
SELECT * FROM t5 ORDER BY x DESC, y DESC LIMIT 2;
--#
INSERT INTO t5 SELECT a.x*100+b.x, a.y*100+b.y FROM t1 AS a, t1 AS b
                   ORDER BY 1, 2 LIMIT 1000;
--#
SELECT count(*), sum(x), sum(y), min(x), max(x), min(y), max(y) FROM t5;
--#
CREATE TABLE t6(a);
--#
INSERT INTO t6 VALUES(2);
--#
INSERT INTO t6 SELECT a+2 FROM t6;
--#
SELECT * FROM t6 LIMIT -1 OFFSET -1;
--#
SELECT * FROM t6 LIMIT 2 OFFSET -123;
--#
SELECT * FROM t6 LIMIT -432 OFFSET 2;
--#
SELECT * FROM t6 LIMIT -1
--#
SELECT * FROM t6 LIMIT -1 OFFSET 1
--#
SELECT * FROM t6 LIMIT 0
--#
SELECT * FROM t6 LIMIT 0 OFFSET 1
--#
SELECT x FROM t2 UNION ALL SELECT a FROM t6 LIMIT 5;
--#
SELECT x FROM t2 UNION ALL SELECT a FROM t6 LIMIT 3 OFFSET 1;
--#
SELECT x FROM t2 UNION ALL SELECT a FROM t6 ORDER BY 1 LIMIT 3 OFFSET 1;
--#
SELECT x FROM t2 UNION SELECT x+2 FROM t2 LIMIT 2 OFFSET 1;
--#
SELECT x FROM t2 UNION SELECT x+2 FROM t2 ORDER BY 1 DESC LIMIT 2 OFFSET 1;
--#
SELECT a+9 FROM t6 EXCEPT SELECT y FROM t2 LIMIT 2;
--#
SELECT a+9 FROM t6 EXCEPT SELECT y FROM t2 ORDER BY 1 DESC LIMIT 2;
--#
SELECT a+26 FROM t6 INTERSECT SELECT x FROM t2 LIMIT 1;
--#
SELECT a+27 FROM t6 INTERSECT SELECT x FROM t2 LIMIT 1;
--#
SELECT a+27 FROM t6 INTERSECT SELECT x FROM t2 LIMIT 1 OFFSET 1;
--#
SELECT a+27 FROM t6 INTERSECT SELECT x FROM t2 
       ORDER BY 1 DESC LIMIT 1 OFFSET 1;
--#
SELECT DISTINCT cast(round(x/100) as integer) FROM t3 LIMIT 5;
--#
SELECT DISTINCT cast(round(x/100) as integer) FROM t3 LIMIT 5 OFFSET 5;
--#
SELECT DISTINCT cast(round(x/100) as integer) FROM t3 LIMIT 5 OFFSET 25;
--#
SELECT * FROM (SELECT * FROM t6 LIMIT 3);
--#
CREATE TABLE t7 AS SELECT * FROM t6;
--#
SELECT * FROM (SELECT * FROM t7 LIMIT 3);
--#
SELECT * FROM (SELECT * FROM t6 LIMIT 3)
        UNION
        SELECT * FROM (SELECT * FROM t7 LIMIT 3)
        ORDER BY 1
--#
SELECT * FROM (SELECT * FROM t6 LIMIT 3)
        UNION
        SELECT * FROM (SELECT * FROM t7 LIMIT 3)
        ORDER BY 1
        LIMIT 2
--#
SELECT x FROM t2 LIMIT 5 UNION ALL SELECT a FROM t6;
--#
SELECT x FROM t2 LIMIT 5 UNION SELECT a FROM t6;
--#
SELECT x FROM t2 LIMIT 5 EXCEPT SELECT a FROM t6 LIMIT 3;
--#
SELECT x FROM t2 LIMIT 0,5 INTERSECT SELECT a FROM t6;
--#
SELECT * FROM t6 LIMIT 3
      UNION
      SELECT * FROM t7 LIMIT 3
--#
SELECT * FROM t1 LIMIT replace(1)
--#
SELECT * FROM t1 LIMIT 5 OFFSET replace(1)
--#
SELECT * FROM t1 LIMIT x
--#
SELECT * FROM t1 LIMIT 1 OFFSET x
--#
SELECT x FROM t1 LIMIT :limit;
--#
SELECT x FROM t1 LIMIT :limit OFFSET :offset;
--#
SELECT x FROM t1 WHERE x<10 LIMIT :limit;
--#
SELECT x FROM (SELECT x FROM t1 ORDER BY x LIMIT 0) ORDER BY x
--#
CREATE TABLE t13(x);
--#
INSERT INTO t13 VALUES(1),(2);
--#
CREATE VIEW v13a AS SELECT x AS y FROM t13;
--#
CREATE VIEW v13b AS SELECT y AS z FROM v13a UNION ALL SELECT y+10 FROM v13a;
--#
CREATE VIEW v13c AS SELECT z FROM v13b UNION ALL SELECT z+20 FROM v13b;
--#
SELECT z FROM v13c LIMIT 1
--#
SELECT z FROM v13c LIMIT 2
--#
SELECT z FROM v13c LIMIT 3
--#
SELECT z FROM v13c LIMIT 4
--#
SELECT z FROM v13c LIMIT 5
--#
SELECT z FROM v13c LIMIT 6
--#
SELECT z FROM v13c LIMIT 7
--#
SELECT z FROM v13c LIMIT 8
--#
SELECT z FROM v13c LIMIT 9
--#
SELECT z FROM v13c LIMIT 1 OFFSET 1
--#
SELECT z FROM v13c LIMIT 2 OFFSET 1
--#
SELECT z FROM v13c LIMIT 3 OFFSET 1
--#
SELECT z FROM v13c LIMIT 4 OFFSET 1
--#
SELECT z FROM v13c LIMIT 5 OFFSET 1
--#
SELECT z FROM v13c LIMIT 6 OFFSET 1
--#
SELECT z FROM v13c LIMIT 7 OFFSET 1
--#
SELECT z FROM v13c LIMIT 8 OFFSET 1
--#
SELECT z FROM v13c LIMIT 1 OFFSET 2
--#
SELECT z FROM v13c LIMIT 2 OFFSET 2
--#
SELECT z FROM v13c LIMIT 3 OFFSET 2
--#
SELECT z FROM v13c LIMIT 4 OFFSET 2
--#
SELECT z FROM v13c LIMIT 5 OFFSET 2
--#
SELECT z FROM v13c LIMIT 6 OFFSET 2
--#
SELECT z FROM v13c LIMIT 7 OFFSET 2
--#
SELECT z FROM v13c LIMIT 1 OFFSET 3
--#
SELECT z FROM v13c LIMIT 2 OFFSET 3
--#
SELECT z FROM v13c LIMIT 3 OFFSET 3
--#
SELECT z FROM v13c LIMIT 4 OFFSET 3
--#
SELECT z FROM v13c LIMIT 5 OFFSET 3
--#
SELECT z FROM v13c LIMIT 6 OFFSET 3
--#
SELECT z FROM v13c LIMIT 1 OFFSET 4
--#
SELECT z FROM v13c LIMIT 2 OFFSET 4
--#
SELECT z FROM v13c LIMIT 3 OFFSET 4
--#
SELECT z FROM v13c LIMIT 4 OFFSET 4
--#
SELECT z FROM v13c LIMIT 5 OFFSET 4
--#
SELECT z FROM v13c LIMIT 1 OFFSET 5
--#
SELECT z FROM v13c LIMIT 2 OFFSET 5
--#
SELECT z FROM v13c LIMIT 3 OFFSET 5
--#
SELECT z FROM v13c LIMIT 4 OFFSET 5
--#
SELECT z FROM v13c LIMIT 1 OFFSET 6
--#
SELECT z FROM v13c LIMIT 2 OFFSET 6
--#
SELECT z FROM v13c LIMIT 3 OFFSET 6
--#
SELECT z FROM v13c LIMIT 1 OFFSET 7
--#
SELECT z FROM v13c LIMIT 2 OFFSET 7
--#
SELECT z FROM v13c LIMIT 1 OFFSET 8
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
    INSERT INTO t1(a,b) SELECT 1, (x*17)%1000 + 1000 FROM c;
--#
INSERT INTO t1(a,b) VALUES(2,2),(3,1006),(4,4),(5,9999);
--#
SELECT a, b, '|' FROM t1 WHERE a IN (2,4,5,3,1) ORDER BY b LIMIT 5;
--#
SELECT a, b, '|' FROM t1 WHERE a IN (2,4,5,3,1) ORDER BY +b LIMIT 5;
--#
INSERT INTO t2(x,y) VALUES('a',1),('a',2),('a',3),('a',4);
--#
INSERT INTO t2(x,y) VALUES('b',1),('c',2),('d',3),('e',4);
--#
CREATE INDEX t2xy ON t2(x,y);
--#
SELECT a, b, '|' FROM t2, t1 WHERE t2.x='a' AND t1.a=t2.y ORDER BY t1.b LIMIT 5;
--#
SELECT a, b, '|' FROM t2, t1 WHERE t2.x='a' AND t1.a=t2.y ORDER BY +t1.b LIMIT 5;
--#
DROP INDEX t1ab;
--#
CREATE INDEX t1ab ON t1(a,b DESC);
--#
SELECT a, b, '|' FROM t1 WHERE a IN (2,4,5,3,1) ORDER BY b DESC LIMIT 5;
--#
SELECT a, b, '|' FROM t1 WHERE a IN (2,4,5,3,1) ORDER BY +b DESC LIMIT 5;
--#
CREATE TABLE t200(a, b);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
    INSERT INTO t200(a,b) SELECT x, x FROM c;
--#
CREATE TABLE t201(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO t201(x,y) VALUES(2,12345);
--#
SELECT *, '|' FROM t200, t201 WHERE x=b ORDER BY y LIMIT 3;
--#
SELECT *, '|' FROM t200 LEFT JOIN t201 ON x=b ORDER BY y LIMIT 3;
--#
CREATE TABLE t300(a,b,c);
--#
CREATE INDEX t300x ON t300(a,b,c);
--#
INSERT INTO t300 VALUES(0,1,99),(0,1,0),(0,0,0);
--#
SELECT *,'.' FROM t300 WHERE a=0 AND (c=0 OR c=99) ORDER BY c DESC;
--#
SELECT *,'.' FROM t300 WHERE a=0 AND (c=0 OR c=99) ORDER BY c DESC LIMIT 1;
--#
CREATE TABLE t400(a,b);
--#
CREATE INDEX t400_ab ON t400(a,b);
--#
INSERT INTO t400(a,b) VALUES(1,90),(1,40),(2,80),(2,30),(3,70),(3,20);
--#
SELECT *,'x' FROM t400 WHERE a IN (1,2,3) ORDER BY b DESC LIMIT 3;
--#
SELECT *,'y' FROM t400 WHERE a IN (1,2,3) ORDER BY +b DESC LIMIT 3;
--#
CREATE TABLE t500(i INTEGER PRIMARY KEY, j);
--#
INSERT INTO t500 VALUES(1, 1);
--#
INSERT INTO t500 VALUES(2, 2);
--#
INSERT INTO t500 VALUES(3, 3);
--#
INSERT INTO t500 VALUES(4, 0);
--#
INSERT INTO t500 VALUES(5, 5);
--#
SELECT j FROM t500 WHERE i IN (1,2,3,4,5) ORDER BY j DESC LIMIT 3;
--#
CREATE TABLE t501(i INTEGER PRIMARY KEY, j);
--#
INSERT INTO t501 VALUES(1, 5);
--#
INSERT INTO t501 VALUES(2, 4);
--#
INSERT INTO t501 VALUES(3, 3);
--#
INSERT INTO t501 VALUES(4, 6);
--#
INSERT INTO t501 VALUES(5, 1);
--#
SELECT j FROM t501 WHERE i IN (1,2,3,4,5) ORDER BY j LIMIT 3;
--#
CREATE TABLE t502(i INT PRIMARY KEY, j);
--#
INSERT INTO t502 VALUES(1, 5);
--#
INSERT INTO t502 VALUES(2, 4);
--#
INSERT INTO t502 VALUES(3, 3);
--#
INSERT INTO t502 VALUES(4, 6);
--#
INSERT INTO t502 VALUES(5, 1);
--#
SELECT j FROM t502 WHERE i IN (1,2,3,4,5) ORDER BY j LIMIT 3;
--#
CREATE TABLE t1(a, b);  INSERT INTO t1 VALUES(1,2);
--#
CREATE TABLE t2(x, y);  INSERT INTO t2 VALUES(1,3);
--#
SELECT y FROM t1, t2 WHERE a=x AND b<=y ORDER BY b DESC;
--#
CREATE TABLE t1(aa VARCHAR PRIMARY KEY NOT NULL,bb,cc,x VARCHAR(400));
--#
INSERT INTO t1(aa,bb,cc) VALUES('maroon','meal','lecture');
--#
INSERT INTO t1(aa,bb,cc) VALUES('reality','meal','catsear');
--#
CREATE TABLE t2(aa VARCHAR PRIMARY KEY, dd INT DEFAULT 1, ee, x VARCHAR(100));
--#
INSERT INTO t2(aa,dd,ee) VALUES('maroon',0,'travel'),('reality',0,'hour');
--#
CREATE INDEX t2x1 ON t2(dd,ee);
--#
INSERT INTO sqlite_stat1 VALUES
    ('t2','t2x1','3 3 3'),
    ('t2','sqlite_autoindex_t2_1','3 1'),
    ('t1','sqlite_autoindex_t1_1','2 1');
--#
SELECT *
    FROM t1 LEFT JOIN t2 ON t1.aa=t2.aa
   WHERE t1.bb='meal'
   ORDER BY t2.dd DESC
   LIMIT 1;
--#
INSERT INTO t1 VALUES('maroon','meal');
--#
CREATE TABLE t2(cc, dd, ee, x VARCHAR(100));
--#
INSERT INTO t2(cc,dd,ee) VALUES('maroon',1,'one');
--#
INSERT INTO t2(cc,dd,ee) VALUES('maroon',2,'two');
--#
INSERT INTO t2(cc,dd,ee) VALUES('maroon',0,'zero');
--#
CREATE INDEX t2ddee ON t2(dd,ee);
--#
CREATE INDEX t2cc ON t2(cc);
--#
SELECT t2.cc, t2.dd, t2.ee FROM t1 CROSS JOIN t2 ON t1.aa=t2.cc
  ORDER BY t2.dd LIMIT 1;
--#
SELECT t2.cc, t2.dd, t2.ee FROM t1 CROSS JOIN t2 ON t1.aa=t2.cc
  WHERE t1.bb='meal'
  ORDER BY t2.dd LIMIT 1;
--#
SELECT 1 ORDER BY 2_3;
--#
SELECT 123_456
--#
SELECT 0xFF_FF
--#
SELECT 0xFF_EF
--#
SELECT 0XFF_FF
--#
SELECT 0XFF_EF
--#
SELECT 123__456
--#
SELECT 0xFF__EF
--#
SELECT 0xFFEF_
--#
SELECT 0XFF__EF
--#
SELECT 0XFFEF_
--#
SELECT 1.0e1_2
--#
SELECT half(1.0);
--#
SELECT half(5);
--#
SELECT sqlite3_status('MEMORY_USED_X') AS mused
--#
SELECT sqlite3_status(4.53) AS mused
--#
SELECT sqlite3_status(23) AS mused
--#
SELECT sqlite3_status('MEMORY_USED') AS mused
--#
SELECT sqr(2)
--#
SELECT cube(2)
--#
CREATE TABLE t1(a int, b int)
--#
INSERT INTO t1 VALUES(1,2)
--#
CREATE TABLE t2(x int, y int)
--#
INSERT INTO t2 VALUES(8,9)
--#
BEGIN; SELECT rowid FROM sqlite_master LIMIT 1
--#
CREATE TEMP TABLE t3(x);
--#
CREATE TABLE t4(a PRIMARY KEY, b);
--#
SELECT a FROM t4 ORDER BY a
--#
UPDATE t4 SET a = 10 WHERE 0;
--#
UPDATE t1 SET a=0
--#
INSERT INTO t1(a,b) SELECT 3, tx_exec('SELECT y FROM t2 LIMIT 1');
--#
INSERT INTO t3 SELECT tx_exec('SELECT y FROM t2 LIMIT 1');
--#
UPDATE t1 SET a=tx_exec('SELECT x FROM t2');
--#
UPDATE t3 SET x=tx_exec('SELECT x FROM t2');
--#
UPDATE t2 SET x=y, y=x
--#
UPDATE t1 SET a=0 WHERE 0
--#
PRAGMA busy_timeout
--#
PRAGMA busy_timeout(400)
--#
PRAGMA busy_timeout(0)
--#
pragma lock_status
--#
CREATE TABLE def(d, e, f)
--#
BEGIN DEFERRED TRANSACTION
--#
BEGIN IMMEDIATE TRANSACTION
--#
BEGIN EXCLUSIVE TRANSACTION
--#
INSERT INTO t1 VALUES(3)
--#
INSERT INTO t2 VALUES(1)
--#
UPDATE t1 SET z=z+1, x=hex(randomblob(20));
--#
WITH s(i) AS (
        SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<10000
      )
      INSERT INTO t1 SELECT i, i+1 FROM s;
--#
WITH s(i) AS (
        SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<1000
      )
      INSERT INTO t1 SELECT hex(randomblob(20)), hex(randomblob(500)), i FROM s;
--#
PRAGMA lock_proxy_file=":auto:";
--#
PRAGMA lock_proxy_file;
--#
PRAGMA lock_proxy_file="mine";
--#
PRAGMA lock_proxy_file="notmine";
--#
INSERT INTO t1 VALUES(1, 1)
--#
INSERT INTO t1 VALUES(2, 2)
--#
CREATE TABLE t1(w,x,y,z);
--#
SELECT 1
--#
SELECT * from T1 where x!!5
--#
SELECT * from T1 where ^x
--#
create table T1(X REAL);  /* C-style comments allowed */
--#
insert into T1 values(0.5);
--#
insert into T1 values(0.5e2);
--#
insert into T1 values(0.5e-002);
--#
insert into T1 values(5e-002);
--#
insert into T1 values(-5.0e-2);
--#
insert into T1 values(-5.1e-2);
--#
insert into T1 values(0.5E+02);
--#
insert into T1 values(5E+02);
--#
insert into T1 values(5.0E+03);
--#
select x*10 from T1 order by x*5;
--#
create bogus
--#
create
--#
select 'abc
--#
select "abc
--#
select x'4869
--#
select x'4869'
--#
select x'48695'
--#
select x'486x'
--#
select $(abc)
--#
select cast(3.14e+4 AS integer)
--#
select cast(3.14e+04 AS integer)
--#
select cast(3.14e+004 AS integer)
--#
select cast(3.14e4 AS integer)
--#
select cast(3.14e04 AS integer)
--#
select cast(3.14e004 AS integer)
--#
select cast(3.14E+4 AS integer)
--#
select cast(3.14E+04 AS integer)
--#
select cast(3.14E+004 AS integer)
--#
select cast(3.14E4 AS integer)
--#
select cast(3.14E04 AS integer)
--#
select cast(3.14E004 AS integer)
--#
select cast(3.14e-4 * 1e8 AS integer)
--#
select cast(3.14E-04 * 1E08 AS integer)
--#
select cast(3.14e-004 * 01.0E+8 AS integer)
--#
select 123/*abc
--#
select 123/***abc
--#
select 123/*/*2
--#
select 123/**/*2
--#
select 123/
--#
select 123--5
--#
SELECT 'abc' + #9
--#
INSERT INTO t1 VALUES('fghij');
--#
INSERT INTO t1 VALUES('pqrst');
--#
INSERT INTO t1 VALUES('abcde');
--#
INSERT INTO t1 VALUES('uvwxy');
--#
INSERT INTO t1 VALUES('klmno');
--#
SELECT * FROM t1 ORDER BY 1 COLLATE utf16bin;
--#
CREATE VIEW a002 AS SELECT *, sum(b) AS m FROM t2 GROUP BY a;
--#
CREATE TABLE t1(a, b COLLATE string_compare);
--#
INSERT INTO t1 VALUES(10, 'string');
--#
INSERT INTO t1 VALUES(10, 'string2');
--#
PRAGMA encoding = "UTF16be";
--#
SELECT t1.z, a002.m
    FROM t1 JOIN a002 ON t1.y=a002.m
    WHERE t1.x IN (1,2,3);
--#
INSERT INTO abc 
        VALUES(randstr(100,100), randstr(100,100), randstr(100,100));
--#
INSERT INTO abc 
        SELECT randstr(100,100), randstr(100,100), randstr(100,100) FROM abc;
--#
UPDATE abc SET a = 0 WHERE oid%2
--#
SELECT * FROM abc LIMIT 10
--#
SELECT a FROM abc ORDER BY a
--#
INSERT INTO t1 VALUES(1, randomblob(210))
--#
INSERT INTO t1 VALUES(randstr(500,500));
--#
UPDATE t1 SET a = a + 3
--#
UPDATE t1 SET a = a + 3;
--#
INSERT INTO abc VALUES(randstr(100,100), randstr(1000,1000))
--#
CREATE TABLE abc(a PRIMARY KEY, b)
--#
PRAGMA locking_mode
--#
PRAGMA journal_mode = DELETE;    /* For inmemory_journal permutation */
--#
SELECT tbl_name FROM sqlite_master;
--#
SELECT * FROM abc ORDER BY a DESC;
--#
SELECT name, tbl_name FROM sqlite_master ORDER BY name;
--#
SELECT min(
          (oid == a) AND 'String value ' || a == b AND a == length(c) 
      ) FROM abc;
--#
SELECT a, b, c FROM abc
--#
SELECT a, count(*) FROM abc GROUP BY a;
--#
SELECT name, tbl_name FROM sqlite_master;
--#
SELECT * FROM def, ghi WHERE d = g;
--#
SELECT * FROM v1 WHERE d = g;
--#
SELECT * FROM tbl2, def WHERE d = x;
--#
SELECT * FROM ghi
--#
CREATE TABLE tbl(
    the_first_reasonably_long_column_name that_also_has_quite_a_lengthy_type
  );
--#
INSERT INTO tbl VALUES(
    'An extra long string. Far too long to be stored in NBFS bytes.'
  );
--#
PRAGMA cache_size=2; SELECT * FROM sqlite_master
--#
INSERT INTO def VALUES(10,11,12);
--#
SELECT * FROM abc; COMMIT
--#
SELECT * FROM def; COMMIT
--#
PRAGMA cache_size=2000
--#
SELECT count(*), sum(a), sum(b) FROM abc;
--#
INSERT INTO abc VALUES('abcdefghi', 1234567890, NULL);
--#
SELECT * FROM abc ORDER BY a;
--#
PRAGMA default_cache_size=2;
--#
INSERT INTO abc VALUES(randstr(50,50), randstr(75,75), randstr(100,100));
--#
INSERT INTO abc 
        SELECT randstr(50,50), randstr(75,75), randstr(100,100) FROM abc;
--#
UPDATE abc SET c = randstr(100,100) 
    WHERE rowid = 1 OR rowid = (SELECT max(rowid) FROM abc);
--#
PRAGMA cache_size=1
--#
PRAGMA cache_size=2
--#
INSERT INTO t1 VALUES('abc', 'w'); -- rowid=1
--#
INSERT INTO t1 VALUES('abc', 'x'); -- rowid=2
--#
INSERT INTO t1 VALUES('abc', 'y'); -- rowid=3
--#
INSERT INTO t1 VALUES('abc', 'z'); -- rowid=4
--#
INSERT INTO t1 VALUES('def', 'w'); -- rowid=5
--#
INSERT INTO t1 VALUES('def', 'x'); -- rowid=6
--#
INSERT INTO t1 VALUES('def', 'y'); -- rowid=7
--#
INSERT INTO t1 VALUES('def', 'z'); -- rowid=8
--#
SELECT rowid FROM t1 WHERE a='abc' AND b='x'
--#
SELECT rowid FROM t1 WHERE a='abc' AND b<'y'
--#
WITH r(x,y) AS (
      SELECT 1, randomblob(100)
      UNION ALL
      SELECT x+1, randomblob(100) FROM r
      LIMIT 1000
    )
    SELECT count(x), length(y) FROM r GROUP BY (x%5)
--#
CREATE TABLE t1(a COLLATE NOCASE,b,c);
--#
INSERT INTO t1 VALUES(1,2,4);
--#
CREATE INDEX t1i2 ON t1(b,c);
--#
CREATE TABLE t0(a, b, c);
--#
CREATE TABLE t1(x UNIQUE, y);
--#
INSERT INTO t1 VALUES(1, 2, 3)
--#
Select CAST(1 AS blob)
--#
CREATE TABLE t3(a TEXT, b TEXT COLLATE utf16_aligned, c);
--#
INSERT INTO t3 VALUES('one', '.....', 0);
--#
INSERT INTO t3 VALUES('one', '....x', 1);
--#
INSERT INTO t3 VALUES('one', '...x.', 2);
--#
INSERT INTO t3 VALUES('one', '...xx', 3);
--#
INSERT INTO t3 VALUES('one', '..x..', 4);
--#
INSERT INTO t3 VALUES('one', '..x.x', 5);
--#
INSERT INTO t3 VALUES('one', '..xx.', 6);
--#
INSERT INTO t3 VALUES('one', '..xxx', 7);
--#
INSERT INTO t3 VALUES('one', '.x...', 8);
--#
INSERT INTO t3 VALUES('one', '.x..x', 9);
--#
INSERT INTO t3 VALUES('one', '.x.x.', 10);
--#
INSERT INTO t3 VALUES('one', '.x.xx', 11);
--#
INSERT INTO t3 VALUES('one', '.xx..', 12);
--#
INSERT INTO t3 VALUES('one', '.xx.x', 13);
--#
INSERT INTO t3 VALUES('one', '.xxx.', 14);
--#
INSERT INTO t3 VALUES('one', '.xxxx', 15);
--#
INSERT INTO t3 VALUES('two', 'x....', 16);
--#
INSERT INTO t3 VALUES('two', 'x...x', 17);
--#
INSERT INTO t3 VALUES('two', 'x..x.', 18);
--#
INSERT INTO t3 VALUES('two', 'x..xx', 19);
--#
INSERT INTO t3 VALUES('two', 'x.x..', 20);
--#
INSERT INTO t3 VALUES('two', 'x.x.x', 21);
--#
INSERT INTO t3 VALUES('two', 'x.xx.', 22);
--#
INSERT INTO t3 VALUES('two', 'x.xxx', 23);
--#
INSERT INTO t3 VALUES('two', 'xx...', 24);
--#
INSERT INTO t3 VALUES('two', 'xx..x', 25);
--#
INSERT INTO t3 VALUES('two', 'xx.x.', 26);
--#
INSERT INTO t3 VALUES('two', 'xx.xx', 27);
--#
INSERT INTO t3 VALUES('two', 'xxx..', 28);
--#
INSERT INTO t3 VALUES('two', 'xxx.x', 29);
--#
INSERT INTO t3 VALUES('two', 'xxxx.', 30);
--#
INSERT INTO t3 VALUES('two', 'xxxxx', 31);
--#
INSERT INTO t3 SELECT * FROM t3;
--#
CREATE INDEX i3 ON t3(a, b);
--#
SELECT 'x' > '.';
--#
CREATE TABLE x2(x TEXT, y TEXT);
--#
WITH data(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM data
  )
  INSERT INTO x2 SELECT isqrt(i), isqrt(i) FROM data LIMIT 400;
--#
CREATE INDEX x2x ON x2(x);
--#
CREATE INDEX x2y ON x2(y);
--#
DELETE FROM x2;
--#
SELECT * FROM x1 WHERE a = (SELECT 1)
--#
SELECT * FROM x2 WHERE x = str('19') AND y = str('4')
--#
CREATE VIRTUAL TABLE t2 USING echo(t1);
--#
SELECT DISTINCT c FROM t3 WHERE b BETWEEN '.xx..' AND '.xxxx'
--#
SELECT instr(x'', x'')
--#
SELECT instr(x'12345678', x'')
--#
SELECT instr(x'', x'1234')
--#
SELECT 'abc' FROM ( SELECT 'xyz' FROM t1 WHERE (SELECT 1) )
--#
SELECT instr (x'00', zeroblob(1))
--#
SELECT instr (zeroblob(1), x'00')
--#
PRAGMA synchronous=FULL
--#
PRAGMA synchronous=NORMAL
