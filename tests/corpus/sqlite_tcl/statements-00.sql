-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
PRAGMA cache_size=10;
--#
CREATE TABLE t1(x);
--#
INSERT INTO t1 VALUES(randomblob(20000));
--#
BEGIN;
--#
DELETE FROM t1;
--#
INSERT INTO t1 VALUES(randomblob(15000));
--#
ROLLBACK;
--#
SELECT length(x) FROM t1
--#
COMMIT;
--#
INSERT INTO t1 VALUES(1);
--#
ATTACH 'file:./test2.db?8_3_names=1' AS db2;
--#
CREATE TABLE db2.t2(y);
--#
INSERT INTO t2 VALUES(2);
--#
INSERT INTO t1 VALUES(3);
--#
INSERT INTO t2 VALUES(4);
--#
SELECT * FROM t1, t2 ORDER BY x, y
--#
PRAGMA journal_mode=WAL;
--#
CREATE VIRTUAL TABLE nums USING wholenumber;
--#
INSERT INTO t1 SELECT value FROM nums WHERE value BETWEEN 1 AND 1000;
--#
UPDATE t1 SET x=x*2;
--#
SELECT sum(x) FROM t1;
--#
PRAGMA integrity_check;
--#
SELECT length(x) FROM t1;
--#
CREATE TABLE t1(
    xi INTEGER,
    xr REAL,
    xb BLOB,
    xn NUMERIC,
    xt TEXT
  );
--#
INSERT INTO t1(rowid,xi,xr,xb,xn,xt) VALUES(1,1,1,1,1,1);
--#
INSERT INTO t1(rowid,xi,xr,xb,xn,xt) VALUES(2,'2','2','2','2','2');
--#
INSERT INTO t1(rowid,xi,xr,xb,xn,xt) VALUES(3,'03','03','03','03','03');
--#
SELECT xi, typeof(xi) FROM t1 ORDER BY rowid;
--#
SELECT xr, typeof(xr) FROM t1 ORDER BY rowid;
--#
SELECT xb, typeof(xb) FROM t1 ORDER BY rowid;
--#
SELECT xn, typeof(xn) FROM t1 ORDER BY rowid;
--#
SELECT xt, typeof(xt) FROM t1 ORDER BY rowid;
--#
SELECT rowid, xi==xt, xi==xb, xi==+xt FROM t1 ORDER BY rowid;
--#
SELECT rowid, xr==xt, xr==xb, xr==+xt FROM t1 ORDER BY rowid;
--#
SELECT rowid, xn==xt, xn==xb, xn==+xt FROM t1 ORDER BY rowid;
--#
SELECT rowid, xt==+xi, xt==xi, xt==xb FROM t1 ORDER BY rowid;
--#
CREATE TABLE ttt(c0, c1);
--#
CREATE INDEX ii ON ttt(CAST(c0 AS NUMERIC));
--#
INSERT INTO ttt VALUES('abc', '-1');
--#
SELECT * FROM ttt WHERE CAST(c0 AS NUMERIC) > c1 GROUP BY rowid;
--#
SELECT * FROM ttt INDEXED BY ii WHERE CAST(c0 AS NUMERIC) > c1 GROUP BY rowid;
--#
CREATE TABLE t3(a, b, c INTEGER);
--#
CREATE INDEX t3ac ON t3(a, c-1);
--#
INSERT INTO t3 VALUES(1, 1, 1);
--#
INSERT INTO t3 VALUES(2, 1, 0);
--#
INSERT INTO t3 VALUES(3, 1, 1);
--#
INSERT INTO t3 VALUES(4, 1, 0);
--#
INSERT INTO t3 VALUES(5, 1, 1);
--#
SELECT * FROM t3 WHERE c='0' ORDER BY a;
--#
DROP TABLE IF EXISTS t0;
--#
CREATE TABLE t0(c0 TEXT UNIQUE, c1);
--#
INSERT INTO t0(c0) VALUES (-1);
--#
SELECT quote(- x'ce'), quote(t0.c0), quote(- x'ce' >= t0.c0) FROM t0;
--#
SELECT * FROM t0 WHERE - x'ce' >= t0.c0;
--#
SELECT quote(+-+x'ce'), quote(t0.c0), quote(+-+x'ce' >= t0.c0) FROM t0;
--#
SELECT * FROM t0 WHERE +-+x'ce' >= t0.c0;
--#
SELECT quote(- 'ce'), quote(t0.c0), quote(- 'ce' >= t0.c0) FROM t0;
--#
SELECT * FROM t0 WHERE - 'ce' >= t0.c0;
--#
SELECT quote(+-+'ce'), quote(t0.c0), quote(+-+'ce' >= t0.c0) FROM t0;
--#
SELECT * FROM t0 WHERE +-+'ce' >= t0.c0;
--#
CREATE TABLE t0(c0 REAL UNIQUE);
--#
INSERT INTO t0(c0) VALUES (3175546974276630385);
--#
SELECT 3175546974276630385 < c0 FROM t0;
--#
SELECT 1 FROM t0 WHERE 3175546974276630385 < c0;
--#
CREATE TABLE customer (id INT PRIMARY KEY);
--#
CREATE TABLE apr (id INT PRIMARY KEY, apr REAL);
--#
CREATE VIEW v1 AS
  SELECT c.id, i.apr
  FROM customer c
  LEFT JOIN apr i ON i.id=c.id;
--#
CREATE VIEW v1rj AS
  SELECT c.id, i.apr
  FROM apr i
  RIGHT JOIN customer c ON i.id=c.id;
--#
CREATE VIEW v2 AS
  SELECT c.id, v1.apr
  FROM customer c
  LEFT JOIN v1 ON v1.id=c.id;
--#
CREATE VIEW v2rj AS
  SELECT c.id, v1.apr
  FROM v1 RIGHT JOIN customer c ON v1.id=c.id;
--#
CREATE VIEW v2rjrj AS
  SELECT c.id, v1rj.apr
  FROM v1rj RIGHT JOIN customer c ON v1rj.id=c.id;
--#
INSERT INTO customer (id) VALUES (1);
--#
INSERT INTO apr (id, apr) VALUES (1, 12);
--#
INSERT INTO customer (id) VALUES (2);
--#
INSERT INTO apr (id, apr) VALUES (2, 12.01);
--#
PRAGMA automatic_index=ON;
--#
SELECT id, (apr / 100), typeof(apr) apr_type  FROM v1;
--#
SELECT id, (apr / 100), typeof(apr) apr_type  FROM v1rj;
--#
SELECT id, (apr / 100), typeof(apr) apr_type  FROM v2;
--#
SELECT id, (apr / 100), typeof(apr) apr_type  FROM v2rj;
--#
SELECT id, (apr / 100), typeof(apr) apr_type  FROM v2rjrj;
--#
PRAGMA automatic_index=OFF;
--#
CREATE TABLE map_integer (id INT, name);
--#
INSERT INTO map_integer VALUES(1,'a');
--#
CREATE TABLE map_text (id TEXT, name);
--#
INSERT INTO map_text VALUES('4','e');
--#
CREATE TABLE data (id TEXT, name);
--#
INSERT INTO data VALUES(1,'abc');
--#
INSERT INTO data VALUES('4','xyz');
--#
CREATE VIEW idmap as
      SELECT * FROM map_integer
      UNION SELECT * FROM map_text;
--#
CREATE TABLE mzed AS SELECT * FROM idmap;
--#
SELECT * FROM data JOIN idmap USING(id);
--#
SELECT * FROM data JOIN mzed USING(id);
--#
CREATE TABLE t1(a);
--#
INSERT INTO t1 VALUES(2);
--#
INSERT INTO t1 SELECT a+2 FROM t1;
--#
INSERT INTO t1 SELECT a+4 FROM t1;
--#
INSERT INTO t1 SELECT a+8 FROM t1;
--#
INSERT INTO t1 SELECT a+16 FROM t1;
--#
INSERT INTO t1 SELECT a+32 FROM t1 ORDER BY a LIMIT 7;
--#
SELECT x_count(*) FROM t1;
--#
INSERT INTO t1 VALUES(40);
--#
UPDATE t1 SET a=41 WHERE a=40
--#
SELECT x_count(*) FROM t1
--#
INSERT INTO t1 VALUES(42);
--#
SELECT x_count(a) FROM t1;
--#
CREATE INDEX t1x ON t1(x, x=0);
--#
SELECT * FROM sqlite_schema
--#
SELECT * FROM t1 AS a1 WHERE (
      SELECT count(x AND 0=a1.x) FROM t1 GROUP BY abs(1)
    ) AND x=(
      SELECT * FROM t1 AS a1 
      WHERE (SELECT count(x IS 1 AND a1.x=0) 
      FROM t1 
      GROUP BY abs(1)) AND x=0
    );
--#
DROP TABLE IF EXISTS aa;
--#
DROP TABLE IF EXISTS bb;
--#
CREATE TABLE aa(x INT);  INSERT INTO aa(x) VALUES(123);
--#
CREATE TABLE bb(y INT);  INSERT INTO bb(y) VALUES(456);
--#
SELECT (SELECT sum(x+(SELECT y)) FROM bb) FROM aa;
--#
SELECT (SELECT sum(x+y) FROM bb) FROM aa;
--#
DROP TABLE IF EXISTS tx;
--#
DROP TABLE IF EXISTS ty;
--#
CREATE TABLE tx(x INT);
--#
INSERT INTO tx VALUES(1),(2),(3),(4),(5);
--#
CREATE TABLE ty(y INT);
--#
INSERT INTO ty VALUES(91),(92),(93);
--#
SELECT min((SELECT count(y) FROM ty)) FROM tx;
--#
SELECT max((SELECT a FROM (SELECT count(*) AS a FROM ty) AS s)) FROM tx;
--#
CREATE TABLE x1(a, b);
--#
INSERT INTO x1 VALUES(1, 2);
--#
CREATE TABLE x2(x);
--#
INSERT INTO x2 VALUES(NULL), (NULL), (NULL);
--#
SELECT ( SELECT total( (SELECT b FROM x1) ) ) FROM x2;
--#
SELECT ( SELECT total( (SELECT 2 FROM x1) ) ) FROM x2;
--#
CREATE TABLE t2(b);
--#
SELECT(
    SELECT max(b) LIMIT (
      SELECT total( (SELECT a FROM t1) )
    )
  )
  FROM t2;
--#
CREATE TABLE a(b);
--#
WITH c AS(SELECT a)
    SELECT(SELECT(SELECT string_agg(b, b)
          LIMIT(SELECT 0.100000 *
            AVG(DISTINCT(SELECT 0 FROM a ORDER BY b, b, b))))
        FROM a GROUP BY b,
        b, b) FROM a EXCEPT SELECT b FROM a ORDER BY b,
    b, b;
--#
INSERT INTO t1 VALUES('x');
--#
INSERT INTO t2 VALUES(1);
--#
SELECT ( 
    SELECT t2.b FROM (SELECT t2.b AS c FROM t1) GROUP BY 1 HAVING t2.b
  )
  FROM t2 GROUP BY 'constant_string';
--#
SELECT ( 
    SELECT c FROM (SELECT t2.b AS c FROM t1) GROUP BY c HAVING t2.b
  )
  FROM t2 GROUP BY 'constant_string';
--#
UPDATE t2 SET b=0
--#
CREATE TABLE invoice (
      id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
      amount DOUBLE PRECISION DEFAULT NULL,
      name VARCHAR(100) DEFAULT NULL
  );
--#
INSERT INTO invoice (amount, name) VALUES 
      (4.0, 'Michael'), (15.0, 'Bara'), (4.0, 'Michael'), (6.0, 'John');
--#
SELECT sum(amount), name
    from invoice
  group by name
  having (select v > 6 from (select sum(amount) v) t)
--#
SELECT (select 1 from (select sum(amount))) FROM invoice
--#
CREATE TABLE t1(x INT);
--#
INSERT INTO t1 VALUES(100);
--#
INSERT INTO t1 VALUES(20);
--#
SELECT (SELECT y FROM (SELECT sum(x) AS y) AS t2 ) FROM t1;
--#
SELECT (
    SELECT y FROM (
      SELECT z AS y FROM (SELECT sum(x) AS z) AS t2 
    ) 
  ) FROM t1;
--#
SELECT (
    SELECT a FROM (
      SELECT y AS a FROM (
        SELECT z AS y FROM (SELECT sum(x) AS z) AS t2 
      ) 
    )
  ) FROM t1;
--#
WITH out(i, j, k) AS ( 
      VALUES(1234, 5678, 9012) 
  )
  SELECT (
    SELECT (
      SELECT min(abc) = ( SELECT ( SELECT 1234 fROM (SELECT abc) ) ) 
      FROM (
        SELECT sum( out.i ) + ( SELECT sum( out.i ) ) AS abc FROM (SELECT out.j)
      )
    ) 
  ) FROM out;
--#
INSERT INTO t1 VALUES(1), (2), (3);
--#
INSERT INTO t2 VALUES(4), (5), (6);
--#
SELECT ( 
    SELECT min(y) + (SELECT x) FROM (
      SELECT sum(a) AS x, b AS y FROM t2
    )
  )
  FROM t1;
--#
SELECT ( 
    SELECT min(y) + (SELECT (SELECT x)) FROM (
      SELECT sum(a) AS x, b AS y FROM t2
    )
  )
  FROM t1;
--#
SELECT (
    SELECT (SELECT x) FROM (
      SELECT sum(a) AS x, b AS y FROM t2
      ) GROUP BY y
    )
  FROM t1;
--#
SELECT (
    SELECT (SELECT (SELECT x)) FROM (
      SELECT sum(a) AS x, b AS y FROM t2
      ) GROUP BY y
    )
  FROM t1;
--#
DROP TABLE IF EXISTS t1;
--#
CREATE TABLE t0(c1, c2);  INSERT INTO t0 VALUES(1,2);
--#
CREATE TABLE t1(c3, c4);  INSERT INTO t1 VALUES(3,4);
--#
SELECT * FROM t0 WHERE EXISTS (SELECT 1 FROM t1 GROUP BY c3 HAVING ( SELECT count(*) FROM (SELECT 1 UNION ALL SELECT sum(DISTINCT c1) ) ) ) BETWEEN 1 AND 1;
--#
SELECT max(value1), (SELECT sum(value2=max(value1)) FROM t2)
      FROM t1
     GROUP BY id1;
--#
CREATE TABLE t1(a1 INTEGER);
--#
CREATE TABLE t2(b1 INTEGER);
--#
INSERT INTO t2 VALUES(4), (5);
--#
SELECT (SELECT string_agg(a1,'x') FROM t2) FROM t1;
--#
SELECT
     (SELECT string_agg(a1,'x') || '-' || string_agg(b1,'y') FROM t2)
    FROM t1;
--#
SELECT (SELECT string_agg(b1,a1) FROM t2) FROM t1;
--#
SELECT (SELECT group_concat(a1,b1) FROM t2) FROM t1;
--#
CREATE TABLE AAA (
      aaa_id       INTEGER PRIMARY KEY AUTOINCREMENT
    );
--#
CREATE TABLE RRR (
      rrr_id      INTEGER     PRIMARY KEY AUTOINCREMENT,
      rrr_date    INTEGER     NOT NULL,
      rrr_aaa     INTEGER
    );
--#
CREATE TABLE TTT (
      ttt_id      INTEGER PRIMARY KEY AUTOINCREMENT,
      target_aaa  INTEGER NOT NULL,
      source_aaa  INTEGER NOT NULL
    );
--#
insert into AAA (aaa_id) values (2);
--#
insert into TTT (ttt_id, target_aaa, source_aaa)
    values (4469, 2, 2);
--#
insert into TTT (ttt_id, target_aaa, source_aaa)
    values (4476, 2, 1);
--#
insert into RRR (rrr_id, rrr_date, rrr_aaa)
    values (0, 0, NULL);
--#
insert into RRR (rrr_id, rrr_date, rrr_aaa)
    values (2, 4312, 2);
--#
SELECT i.aaa_id,
      (SELECT sum(CASE WHEN (t.source_aaa == i.aaa_id) THEN 1 ELSE 0 END)
         FROM TTT t
      ) AS segfault
    FROM
     (SELECT curr.rrr_aaa as aaa_id
        FROM RRR curr
          -- you also can comment out the next line
          -- it causes segfault to happen after one row is outputted
          INNER JOIN AAA a ON (curr.rrr_aaa = aaa_id)
          LEFT JOIN RRR r ON (r.rrr_id <> 0 AND r.rrr_date < curr.rrr_date)
       GROUP BY curr.rrr_id
      HAVING r.rrr_date IS NULL
    ) i;
--#
DROP TABLE IF EXISTS t2;
--#
CREATE TABLE t1 (
      id1 INTEGER PRIMARY KEY AUTOINCREMENT,
      value1 INTEGER
    );
--#
INSERT INTO t1 VALUES(4469,2),(4476,1);
--#
CREATE TABLE t2 (
      id2 INTEGER PRIMARY KEY AUTOINCREMENT,
      value2 INTEGER
    );
--#
INSERT INTO t2 VALUES(0,1),(2,2);
--#
SELECT
     (SELECT sum(value2==xyz) FROM t2)
    FROM
     (SELECT curr.value1 as xyz
        FROM t1 AS curr LEFT JOIN t1 AS other
       GROUP BY curr.id1);
--#
SELECT
     (SELECT sum(value2==xyz) FROM t2)
    FROM
     (SELECT curr.value1 as xyz
        FROM t1 AS other RIGHT JOIN t1 AS curr
       GROUP BY curr.id1);
--#
CREATE TABLE t1 (
      id1 INTEGER,
      value1 INTEGER,
      x1 INTEGER
    );
--#
INSERT INTO t1 VALUES(4469,2,98),(4469,1,99),(4469,3,97);
--#
CREATE TABLE t2 (
      value2 INTEGER
    );
--#
SELECT
     (SELECT sum(value2==xyz) FROM t2)
    FROM
     (SELECT value1 as xyz, max(x1) AS pqr
        FROM t1
       GROUP BY id1);
--#
SELECT
     (SELECT sum(value2<>xyz) FROM t2)
    FROM
     (SELECT value1 as xyz, max(x1) AS pqr
        FROM t1
       GROUP BY id1);
--#
CREATE TABLE t1(id1, value1);
--#
INSERT INTO t1 VALUES(4469,2),(4469,1);
--#
CREATE TABLE t2 (value2);
--#
SELECT (SELECT sum(value2=value1) FROM t2), max(value1)
      FROM t1
     GROUP BY id1;
--#
INSERT INTO t1 VALUES(4469,12),(4469,11),(4470,34);
--#
CREATE INDEX t1id1 ON t1(id1);
--#
INSERT INTO t2 VALUES(12),(34),(34);
--#
INSERT INTO t2 SELECT value2 FROM t2;
--#
SELECT max(value1), (SELECT count(*) FROM t2 WHERE value2=max(value1))
      FROM t1
     GROUP BY id1;
--#
SELECT max(value1), (SELECT count(*) FROM t2 WHERE value2=value1)
      FROM t1
     GROUP BY id1;
--#
SELECT value1, (SELECT sum(value2=value1) FROM t2)
      FROM t1;
--#
SELECT value1, (SELECT sum(value2=value1) FROM t2)
      FROM t1
     WHERE value1 IN (SELECT max(value1) FROM t1 GROUP BY id1);
--#
SELECT max(value1), (SELECT sum(value2=value1) FROM t2)
      FROM t1
     GROUP BY id1;
--#
CREATE TABLE t1 (A1 INTEGER NOT NULL,A2 INTEGER NOT NULL,A3 INTEGER NOT 
    NULL,A4 INTEGER NOT NULL,PRIMARY KEY(A1));
--#
REPLACE INTO t1 VALUES(1,11,111,1111);
--#
REPLACE INTO t1 VALUES(2,22,222,2222);
--#
REPLACE INTO t1 VALUES(3,33,333,3333);
--#
CREATE TABLE t2 (B1 INTEGER NOT NULL,B2 INTEGER NOT NULL,B3 INTEGER NOT 
    NULL,B4 INTEGER NOT NULL,PRIMARY KEY(B1));
--#
REPLACE INTO t2 VALUES(1,88,888,8888);
--#
REPLACE INTO t2 VALUES(2,99,999,9999);
--#
SELECT (SELECT GROUP_CONCAT(CASE WHEN a1=1 THEN'A' ELSE 'B' END) FROM t2),
            t1.* 
    FROM t1;
--#
CREATE TABLE t1(a TEXT,b INT,c INT,d INT);
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<9)
  INSERT INTO t1(a,b,c,d) SELECT printf('%d',(x*7)%10),1,x,10-x FROM c;
--#
INSERT INTO t1(a,b,c,d) SELECT a, 2, c, 10-d FROM t1;
--#
CREATE INDEX t1b ON t1(b);
--#
SELECT group_concat(a ORDER BY a) FROM t1 WHERE b=1;
--#
SELECT group_concat(a ORDER BY c) FROM t1 WHERE b=1;
--#
SELECT group_concat(a ORDER BY b, d) FROM t1;
--#
SELECT string_agg(a, ',' ORDER BY b DESC, d) FROM t1;
--#
SELECT b, group_concat(a ORDER BY d) FROM t1 GROUP BY b ORDER BY b;
--#
SELECT group_concat(DISTINCT a ORDER BY a) FROM t1;
--#
SELECT group_concat(DISTINCT a ORDER BY c) FROM t1;
--#
SELECT count(ORDER BY a) FROM t1;
--#
SELECT c, max(a ORDER BY a) FROM t1;
--#
DROP TABLE IF EXISTS t3;
--#
CREATE TABLE t1(a TEXT);  INSERT INTO t1 VALUES('aaa'),('bbb');
--#
CREATE TABLE t3(d TEXT);  INSERT INTO t3 VALUES('/'),('-');
--#
SELECT (SELECT string_agg(a,d) FROM t3) FROM t1;
--#
SELECT (SELECT group_concat(a,d ORDER BY d) FROM t3) FROM t1;
--#
SELECT (SELECT string_agg(a,d ORDER BY d DESC) FROM t3) FROM t1;
--#
SELECT (SELECT string_agg(a,'#' ORDER BY d) FROM t3) FROM t1;
--#
WITH c(x) AS (VALUES('abc'),('DEF'),('xyz'),('ABC'),('XYZ'))
  SELECT string_agg(x,',' ORDER BY x COLLATE nocase),
         string_agg(x,',' ORDER BY x) FROM c;
--#
WITH c(x,y) AS (VALUES(1,'a'),(2,'B'),(3,'c'),(4,'D'))
  SELECT group_concat(x ORDER BY y COLLATE nocase),
         group_concat(x ORDER BY y COLLATE binary) FROM c;
--#
WITH c(x) AS (VALUES(1),(NULL),(2.5),(NULL),('three'))
  SELECT json_group_array(x ORDER BY x NULLS FIRST),
         json_group_array(x ORDER BY x NULLS LAST) FROM c;
--#
WITH c(x,y) AS (VALUES(1,9),(2,null),(3,5),(4,null),(5,1))
  SELECT json_group_array(x ORDER BY y NULLS FIRST, x),
         json_group_array(x ORDER BY y NULLS LAST, x) FROM c;
--#
WITH c(x,y,z) AS (VALUES('a',4,5),('b',3,6),('c',2,7),('c',1,8))
  SELECT group_concat(DISTINCT x ORDER BY y, z) FROM c;
--#
WITH c(x,y,z) AS (VALUES('a',4,5),('b',3,6),('b',2,7),('c',1,8))
  SELECT group_concat(DISTINCT x ORDER BY y, z) FROM c;
--#
WITH c(x,y) AS (VALUES(1,1),(2,2),(3,3),(3,4),(3,5),(3,6))
  SELECT sum(DISTINCT x ORDER BY y) FROM c;
--#
WITH c(x,y) AS (VALUES
    ('{a:3}', 3),
    ('[1,1]', 1),
    ('[4,4]', 4),
    ('{x:2}', 2))
  SELECT json_group_array(json(x) ORDER BY y) FROM c;
--#
WITH c(x,y) AS (VALUES
    ('[4,4]', 4),
    ('{a:3}', 3),
    ('[4,4]', 4),
    ('[1,1]', 1),
    ('[4,4]', 4),
    ('{x:2}', 2))
  SELECT json_group_array(DISTINCT json(x) ORDER BY y) FROM c;
--#
WITH c(x,y) AS (VALUES
    ('{a:3}', 3),
    ('[1,1]', 1),
    ('[4,4]', 4),
    ('{x:2}', 2))
  SELECT json_group_array(json(x) ORDER BY json(x)) FROM c;
--#
WITH c(x,y) AS (VALUES
    ('[4,4]', 4),
    ('{a:3}', 3),
    ('[4,4]', 4),
    ('[1,1]', 1),
    ('[4,4]', 4),
    ('{x:2}', 2))
  SELECT json_group_array(DISTINCT json(x) ORDER BY json(x)) FROM c;
--#
SELECT b, group_concat(a ORDER BY max(d)) FROM t1 GROUP BY b;
--#
SELECT abs(a ORDER BY max(d)) FROM t1;
--#
INSERT INTO t1 VALUES(9);
--#
INSERT INTO t1 VALUES(8);
--#
INSERT INTO t1 VALUES(7);
--#
SELECT x, sequence() FROM t1;
--#
SELECT x, sequence() AS y FROM t1 WHERE y>0
--#
SELECT x, sequence() AS y FROM t1 WHERE y>0 AND y<99
--#
SELECT x, sequence() AS y FROM t1 WHERE y>0 AND y<99 AND y!=55
--#
SELECT x, sequence() AS y FROM t1
     WHERE y>0 AND y<99 AND y!=55 AND y NOT IN (56,57,58)
       AND y NOT LIKE 'abc%' AND y%10==2
--#
SELECT x, sequence() AS y FROM t1 WHERE y BETWEEN 0 AND 99
--#
SELECT x, 1-sequence() AS y FROM t1 ORDER BY y
--#
SELECT x, sequence() AS y FROM t1 ORDER BY -y
--#
SELECT x, sequence() AS y FROM t1 ORDER BY x%2, y
--#
SELECT random()&2147483647 AS r FROM t1, t1, t1, t1 ORDER BY r
--#
SELECT 4 UNION SELECT 1 ORDER BY 1
--#
SELECT 4 UNION SELECT 1 UNION SELECT 9 ORDER BY 1
--#
SELECT sequence(*) AS y, count(*) AS z FROM t1 GROUP BY y ORDER BY z, y
--#
CREATE TABLE t16a(a TEXT, b REAL, c INT, PRIMARY KEY(a,b)) WITHOUT rowid;
--#
INSERT INTO t16a VALUES('abc',1.25,99);
--#
ALTER TABLE t16a ADD COLUMN d TEXT DEFAULT 'xyzzy';
--#
INSERT INTO t16a VALUES('cba',5.5,98,'fizzle');
--#
SELECT * FROM t16a ORDER BY a;
--#
ALTER TABLE t16a RENAME TO t16a_rn;
--#
SELECT * FROM t16a_rn ORDER BY a;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b);
--#
CREATE VIRTUAL TABLE t2 USING rtree(id,x0,x1);
--#
INSERT INTO t1 VALUES(1,'apple'),(2,'fig'),(3,'pear');
--#
INSERT INTO t2 VALUES(1,1.0,2.0),(2,2.0,3.0),(3,1.5,3.5);
--#
CREATE TRIGGER r1 AFTER UPDATE ON t1 BEGIN
      DELETE FROM t2 WHERE id = OLD.a;
    END;
--#
ALTER TABLE t1 RENAME TO t3;
--#
UPDATE t3 SET b='peach' WHERE a=2;
--#
SELECT * FROM t2 ORDER BY 1;
--#
CREATE TABLE t2(c);
--#
CREATE TRIGGER r1 AFTER INSERT ON t2 BEGIN
    UPDATE t2 SET (c)=(
       EXISTS(SELECT 1 WHERE (WITH cte1(a) AS (SELECT 1 FROM t1 WHERE (SELECT 1 WHERE (WITH cte2(b) AS (VALUES(1))SELECT b FROM cte2)))SELECT a FROM cte1))
    );
  END;
--#
ALTER TABLE t2 RENAME TO t3;
--#
SELECT name FROM sqlite_schema WHERE sql LIKE '%t2%';
--#
SELECT name FROM sqlite_schema WHERE sql LIKE '%t3%' ORDER BY name;
--#
CREATE TABLE t1(a INT) STRICT;
--#
INSERT INTO t1(a) VALUES(45);
--#
ALTER TABLE t1 ADD COLUMN b TEXT DEFAULT x'313233';
--#
CREATE TABLE t1(a,b,c,d);
--#
CREATE TABLE t2(a,b,c,d,x);
--#
CREATE TRIGGER r1 AFTER INSERT ON t2 BEGIN
    SELECT unknown_function(a ORDER BY (SELECT group_concat(DISTINCT a ORDER BY a) FROM t1)) FROM t1;
  END;
--#
ALTER TABLE t2 RENAME TO e;
--#
SELECT name, type FROM sqlite_schema ORDER BY name;
--#
DROP TRIGGER r1;
--#
CREATE TRIGGER r2 AFTER INSERT ON e BEGIN
    SELECT unknown_function(a ORDER BY (SELECT group_concat(a ORDER BY a) FROM (SELECT b FROM t1))) FROM t1;
  END;
--#
ALTER TABLE e RENAME TO t99;
--#
SELECT sqlite_rename_table(0,0,0,0,0,0,0);
--#
CREATE TABLE t1(a,b,c);
--#
CREATE TABLE log(a INTEGER PRIMARY KEY,b,c);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    INSERT INTO logx(a,b,c) VALUES(new.a,new.b,new.c)
    ON CONFLICT(a) DO UPDATE SET c=excluded.c, b=new.b;
  END;
--#
ALTER TABLE log RENAME COLUMN a TO x;
--#
INSERT INTO objlist SELECT type, name, tbl_name 
          FROM temp.sqlite_master WHERE NAME!='objlist';
--#
SELECT type, name, tbl_name FROM objlist ORDER BY tbl_name, type desc, name;
--#
SELECT 't1', * FROM [-t1-];
--#
SELECT 't2', * FROM t2;
--#
SELECT * FROM temptab;
--#
DELETE FROM objlist;
--#
INSERT INTO objlist SELECT type, name, tbl_name
        FROM sqlite_master WHERE NAME!='objlist';
--#
CREATE TEMP TABLE objlist(type, name, tbl_name);
--#
INSERT INTO objlist SELECT type, name, tbl_name FROM sqlite_master;
--#
DROP TABLE TempTab;
--#
ATTACH 'test2.db' AS aux;
--#
CREATE TABLE t4(a PRIMARY KEY, b, c);
--#
CREATE TABLE aux.t4(a PRIMARY KEY, b, c);
--#
CREATE INDEX i4 ON t4(b);
--#
CREATE INDEX aux.i4 ON t4(b);
--#
INSERT INTO t4 VALUES('main', 'main', 'main');
--#
INSERT INTO aux.t4 VALUES('aux', 'aux', 'aux');
--#
SELECT * FROM t4 WHERE a = 'main';
--#
ALTER TABLE t4 RENAME TO t5;
--#
SELECT * FROM t4 WHERE a = 'aux';
--#
SELECT * FROM t5;
--#
SELECT * FROM t5 WHERE b = 'main';
--#
ALTER TABLE aux.t4 RENAME TO t5;
--#
SELECT * FROM aux.t5 WHERE b = 'aux';
--#
CREATE TABLE tbl1   (a, b, c);
--#
INSERT INTO tbl1 VALUES(1, 2, 3);
--#
SELECT * FROM tbl1;
--#
ALTER TABLE tbl1 RENAME TO tbl2;
--#
SELECT * FROM tbl2;
--#
DROP TABLE tbl2;
--#
CREATE TABLE t3(p,q,r);
--#
CREATE TABLE t6(a, b, c);
--#
-- Different case for the table name in the trigger.
    CREATE TRIGGER trig1 AFTER INSERT ON T6 BEGIN
      SELECT trigfunc('trig1', new.a, new.b, new.c);
    END;
--#
INSERT INTO t6 VALUES(1, 2, 3);
--#
ALTER TABLE t6 RENAME TO t7;
--#
INSERT INTO t7 VALUES(4, 5, 6);
--#
DROP TRIGGER trig1;
--#
CREATE TRIGGER trig2 AFTER INSERT ON main.t7 BEGIN
      SELECT trigfunc('trig2', new.a, new.b, new.c);
    END;
--#
INSERT INTO t7 VALUES(1, 2, 3);
--#
ALTER TABLE t7 RENAME TO t8;
--#
INSERT INTO t8 VALUES(4, 5, 6);
--#
DROP TRIGGER trig2;
--#
CREATE TRIGGER trig3 AFTER INSERT ON main.'t8'BEGIN
      SELECT trigfunc('trig3', new.a, new.b, new.c);
    END;
--#
INSERT INTO t8 VALUES(1, 2, 3);
--#
ALTER TABLE t8 RENAME TO t9;
--#
INSERT INTO t9 VALUES(4, 5, 6);
--#
DROP TABLE t10;
--#
INSERT INTO tbl1 VALUES('a', 'b', 'c');
--#
INSERT INTO tbl2 VALUES('d', 'e', 'f');
--#
ALTER TABLE tbl2 RENAME TO tbl3;
--#
INSERT INTO tbl3 VALUES('g', 'h', 'i');
--#
UPDATE tbl3 SET a = 'G' where a = 'g';
--#
DROP TABLE tbl3;
--#
SELECT * FROM temp.sqlite_master WHERE type = 'trigger';
--#
CREATE TABLE tbl1(a INTEGER PRIMARY KEY AUTOINCREMENT);
--#
INSERT INTO tbl1 VALUES(10);
--#
INSERT INTO tbl1 VALUES(NULL);
--#
SELECT a FROM tbl1;
--#
DELETE FROM tbl2;
--#
INSERT INTO tbl2 VALUES(NULL);
--#
SELECT a FROM tbl2;
--#
CREATE TABLE tbl1(a, b, c);
--#
INSERT INTO tbl1 VALUES('x', 'y', 'z');
--#
SELECT name FROM sqlite_master
   WHERE type='table' AND name NOT GLOB 'sqlite*'
--#
SELECT max(oid) FROM sqlite_master
--#
CREATE TABLE t1(a TEXT COLLATE BINARY);
--#
ALTER TABLE t1 ADD COLUMN b INTEGER COLLATE NOCASE;
--#
INSERT INTO t1 VALUES(1,'-2');
--#
INSERT INTO t1 VALUES(5.4e-08,'5.4e-08');
--#
SELECT typeof(a), a, typeof(b), b FROM t1;
--#
CREATE TABLE t2(a INTEGER);
--#
ALTER TABLE t2 ADD COLUMN b INTEGER DEFAULT 9;
--#
SELECT sum(b) FROM t2;
--#
SELECT a, sum(b) FROM t2 GROUP BY a;
--#
SELECT SQLITE_RENAME_COLUMN(0,0,0,0,0,0,0,0,0)
--#
SELECT name FROM sqlite_master WHERE name GLOB 'xyz*'
--#
SELECT name FROM sqlite_master WHERE name GLOB 'sqlite_autoindex*'
--#
ALTER TABLE t11 ADD COLUMN abc;
--#
INSERT INTO t11 VALUES(1,2)
--#
ALTER TABLE t11b ADD COLUMN abc;
--#
INSERT INTO t11b VALUES(3,4)
--#
ALTER TABLE t11c ADD COLUMN abc;
--#
INSERT INTO t11c VALUES(5,6)
--#
CREATE TABLE t12(a, b, c);
--#
CREATE VIEW v1 AS SELECT * FROM t12;
--#
SELECT * FROM v1;
--#
CREATE TABLE /* hi */ t3102a(x);
--#
CREATE TABLE t3102b -- comment
    (y);
--#
CREATE INDEX t3102c ON t3102a(x);
--#
SELECT name FROM sqlite_master WHERE name GLOB 't3102*' ORDER BY 1;
--#
ALTER TABLE t3102a RENAME TO t3102a_rename;
--#
ALTER TABLE t3102b RENAME TO t3102b_rename;
--#
INSERT INTO objlist SELECT type, name, tbl_name 
        FROM sqlite_temp_master WHERE NAME!='objlist';
--#
SELECT substr(name,1,3) FROM sqlite_master
--#
ALTER TABLE none RENAME TO hi;
--#
ALTER TABLE [<t2>] RENAME TO t3;
--#
ALTER TABLE [<t2>] RENAME TO i3;
--#
ALTER TABLE SqLiTe_master RENAME TO master;
--#
ALTER TABLE t3 RENAME TO sqlite_t3;
--#
ALTER TABLE t3 ADD COLUMN (ALTER TABLE t3 ADD COLUMN);
--#
ATTACH 'test3.db' AS ON;
--#
ATTACH 'test3.db' AS 'ON';
--#
CREATE TABLE ON.t1(a, b, c);
--#
CREATE TABLE 'ON'.t1(a, b, c);
--#
CREATE TABLE 'ON'.ON(a, b, c);
--#
CREATE TABLE 'ON'.'ON'(a, b, c);
--#
CREATE TABLE t10(a, ON, c);
--#
CREATE TABLE t10(a, 'ON', c);
--#
CREATE TRIGGER trig4 AFTER INSERT ON ON BEGIN SELECT 1; END;
--#
CREATE TRIGGER 'on'.trig4 AFTER INSERT ON 'ON' BEGIN SELECT 1; END;
--#
ALTER TABLE v1 RENAME TO v2;
--#
ALTER TABLE v1 ADD COLUMN new_column;
--#
CREATE TABLE t3651(a UNIQUE);
--#
INSERT INTO t3651 VALUES(5);
--#
ALTER TABLE t3651 ADD COLUMN b UNIQUE;
--#
ALTER TABLE t3651 ADD COLUMN b PRIMARY KEY;
--#
CREATE TABLE abc(a, b);
--#
INSERT INTO abc VALUES(1, 2);
--#
INSERT INTO abc VALUES(3, 4);
--#
INSERT INTO abc VALUES(5, 6);
--#
SELECT * FROM abc;
--#
UPDATE abc SET c = 10 WHERE a = 1;
--#
CREATE INDEX abc_i ON abc(c);
--#
SELECT c FROM abc ORDER BY c;
--#
SELECT * FROM abc WHERE c = 10;
--#
SELECT sum(a), c FROM abc GROUP BY c;
--#
UPDATE abc SET d = 11 WHERE c IS NULL AND a<4;
--#
SELECT typeof(d) FROM abc;
--#
DROP TABLE abc;
--#
CREATE TABLE abc2(a, b, c);
--#
INSERT INTO abc2 VALUES(1, 2, 10);
--#
INSERT INTO abc2 VALUES(3, 4, NULL);
--#
INSERT INTO abc2 VALUES(5, 6, NULL);
--#
CREATE VIEW abc2_v AS SELECT * FROM abc2;
--#
SELECT * FROM abc2_v;
--#
DROP TABLE abc2;
--#
DROP VIEW abc2_v;
--#
CREATE TABLE abc3(a, b);
--#
CREATE TABLE blog(o, n);
--#
CREATE TRIGGER abc3_t AFTER UPDATE OF b ON abc3 BEGIN
        INSERT INTO blog VALUES(old.b, new.b);
      END;
--#
INSERT INTO abc3 VALUES(1, 4);
--#
UPDATE abc3 SET b = 2 WHERE b = 4;
--#
SELECT * FROM blog;
--#
INSERT INTO abc3 VALUES(3, 4);
--#
INSERT INTO abc3 VALUES(5, 6);
--#
SELECT * FROM abc3;
--#
UPDATE abc3 SET b = b*2 WHERE a<4;
--#
CREATE TABLE clog(o, n);
--#
CREATE TRIGGER abc3_t2 AFTER UPDATE OF c ON abc3 BEGIN
        INSERT INTO clog VALUES(old.c, new.c);
      END;
--#
UPDATE abc3 SET c = a*2;
--#
SELECT * FROM clog;
--#
SELECT 1 FROM sqlite_master LIMIT 1;
--#
VACUUM
--#
CREATE TABLE aux.t1(a, b);
--#
CREATE TABLE t1(a, b);
--#
DROP TABLE t1;
--#
INSERT INTO t1 VALUES(4);
--#
SELECT * FROM t1;
--#
SELECT * FROM t1 LIMIT 1;
--#
SELECT a, typeof(a), b, typeof(b), c, typeof(c) FROM t1 LIMIT 1;
--#
CREATE TRIGGER trig1 BEFORE UPDATE ON t1 BEGIN
      SELECT set_val(
          old.b||' '||typeof(old.b)||' '||old.c||' '||typeof(old.c)||' '||
          new.b||' '||typeof(new.b)||' '||new.c||' '||typeof(new.c) 
      );
      END;
--#
UPDATE t1 SET c = 10 WHERE a = 1;
--#
CREATE TRIGGER trig2 BEFORE DELETE ON t1 BEGIN
      SELECT set_val(
          old.b||' '||typeof(old.b)||' '||old.c||' '||typeof(old.c)
      );
      END;
--#
DELETE FROM t1 WHERE a = 2;
--#
CREATE TABLE t2(a);
--#
INSERT INTO t2 VALUES('a');
--#
INSERT INTO t2 VALUES('b');
--#
INSERT INTO t2 VALUES('c');
--#
INSERT INTO t2 VALUES('d');
--#
SELECT quote(a), quote(b), quote(c) FROM t2 LIMIT 1;
--#
CREATE INDEX i1 ON t2(b);
--#
SELECT a FROM t2 WHERE b = X'ABCD';
--#
DELETE FROM t2 WHERE a = 'c';
--#
SELECT count(b) FROM t2 WHERE b = X'ABCD';
--#
SELECT substr('abcdefg',1,3)
--#
SELECT * FROM sqlite_master;
--#
CREATE TABLE t1(a,b);
--#
INSERT INTO t1 VALUES(1, 2), ('null!',NULL), (3,4);
--#
CREATE TEMP TABLE t0(m,n);
--#
INSERT INTO t0 VALUES(1, 2), ('null!',NULL), (3,4);
--#
ATTACH ':memory:' AS aux1;
--#
CREATE TABLE aux1.t2(x,y);
--#
INSERT INTO t2 VALUES(1, 2), ('null!',NULL), (3,4);
--#
ALTER TABLE t1 ADD COLUMN c CHECK(a!=1);
--#
ALTER TABLE t1 ADD COLUMN c CHECK(a!=3);
--#
ALTER TABLE t1 ADD COLUMN c CHECK(a!=2);
--#
ALTER TABLE t1 ADD COLUMN d AS (b+1) NOT NULL;
--#
ALTER TABLE t1 ADD COLUMN d AS (b+1) NOT NULL CHECK(a!=1);
--#
ALTER TABLE t1 ADD COLUMN d AS (b+1) NOT NULL CHECK(a!=3);
--#
ALTER TABLE t0 ADD COLUMN xtra1 AS (n+1) NOT NULL CHECK(m!=1);
--#
ALTER TABLE t0 ADD COLUMN xtra1 AS (n+1) NOT NULL CHECK(m!=3);
--#
ALTER TABLE t2 ADD COLUMN xtra1 AS (y+1) NOT NULL CHECK(x!=1);
--#
ALTER TABLE t2 ADD COLUMN xtra1 AS (y+1) NOT NULL CHECK(x!=3);
--#
CREATE TABLE abc(a, b, c);
--#
SELECT sql FROM sqlite_master;
--#
ALTER TABLE abc ADD d INTEGER;
--#
ALTER TABLE abc ADD e
--#
CREATE TABLE main.t1(a, b);
--#
ALTER TABLE t1 ADD c;
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 't1';
--#
ALTER TABLE t1 ADD d CHECK (a>d);
--#
CREATE TABLE t2(a, b, UNIQUE(a, b));
--#
ALTER TABLE t2 ADD c REFERENCES t1(c)  ;
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 't2' AND type = 'table';
--#
CREATE TABLE t3(a, b, UNIQUE(a, b));
--#
ALTER TABLE t3 ADD COLUMN c VARCHAR(10, 20);
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 't3' AND type = 'table';
--#
DROP TABLE t3;
--#
INSERT INTO t1 VALUES(1,2);
--#
CREATE VIEW v1 AS SELECT * FROM t1;
--#
INSERT INTO t1 VALUES(1, 100);
--#
INSERT INTO t1 VALUES(2, 300);
--#
PRAGMA schema_version = 10;
--#
PRAGMA schema_version;
--#
PRAGMA schema_version = 20;
--#
ALTER TABLE t1 ADD c DEFAULT 'hello world';
--#
INSERT INTO t1 VALUES(1, 'one');
--#
INSERT INTO t1 VALUES(2, 'two');
--#
CREATE TABLE aux.t1 AS SELECT * FROM t1;
--#
PRAGMA aux.schema_version = 30;
--#
SELECT sql FROM aux.sqlite_master;
--#
ALTER TABLE aux.t1 ADD COLUMN c VARCHAR(128);
--#
SELECT * FROM aux.t1;
--#
PRAGMA aux.schema_version;
--#
ALTER TABLE aux.t1 ADD COLUMN d DEFAULT 1000;
--#
DROP TABLE aux.t1;
--#
CREATE TABLE log(trig, a, b);
--#
CREATE TRIGGER t1_a AFTER INSERT ON t1 BEGIN
        INSERT INTO log VALUES('a', new.a, new.b);
      END;
--#
CREATE TEMP TRIGGER t1_b AFTER INSERT ON t1 BEGIN
        INSERT INTO log VALUES('b', new.a, new.b);
      END;
--#
INSERT INTO t1 VALUES(1, 2);
--#
SELECT * FROM log;
--#
ALTER TABLE t1 ADD COLUMN c DEFAULT 'c';
--#
INSERT INTO t1(a, b) VALUES(3, 4);
--#
VACUUM;
--#
ALTER TABLE abc ADD d DEFAULT NULL;
--#
ALTER TABLE abc ADD e DEFAULT 10;
--#
ALTER TABLE abc ADD f DEFAULT NULL;
--#
CREATE TABLE t4(c1);
--#
SELECT sql FROM sqlite_master WHERE name = 't4';
--#
ALTER TABLE t1 ADD c PRIMARY KEY;
--#
ALTER TABLE t1 ADD c UNIQUE
--#
ALTER TABLE t1 ADD b VARCHAR(10)
--#
ALTER TABLE t1 ADD c NOT NULL;
--#
ALTER TABLE t1 ADD c NOT NULL DEFAULT 10;
--#
alter table v1 add column d;
--#
alter table t1 add column d DEFAULT CURRENT_TIME;
--#
CREATE TABLE t5(
    a INTEGER DEFAULT -9223372036854775808,
    b INTEGER DEFAULT (-(-9223372036854775808))
  );
--#
INSERT INTO t5 DEFAULT VALUES;
--#
SELECT typeof(a), a, typeof(b), b FROM t5;
--#
ALTER TABLE t5 ADD COLUMN c INTEGER DEFAULT (-(-9223372036854775808));
--#
SELECT typeof(c), c FROM t5;
--#
CREATE TABLE t1(c INTEGER PRIMARY KEY, d);
--#
INSERT INTO t1(c,d) VALUES(1,2);
--#
PRAGMA foreign_keys = on;
--#
ALTER TABLE t1 ADD COLUMN e;
--#
ALTER TABLE t1 ADD COLUMN f REFERENCES t1;
--#
CREATE VIRTUAL TABLE fff USING fts5(f);
--#
ALTER TABLE t1 ADD COLUMN g REFERENCES t1 DEFAULT 4;
--#
ALTER TABLE t2 ADD COLUMN g;
--#
ALTER TABLE fff ADD COLUMN g;
--#
CREATE TEMP TABLE abc(a, b, c);
--#
SELECT sql FROM sqlite_temp_master;
--#
SELECT sql FROM temp.sqlite_master;
--#
CREATE TABLE temp.t1(a, b);
--#
SELECT sql FROM sqlite_temp_master WHERE tbl_name = 't1';
--#
SELECT sql FROM temp.sqlite_master WHERE tbl_name = 't1';
--#
CREATE TEMP TABLE t2(a, b, UNIQUE(a, b));
--#
SELECT sql FROM sqlite_temp_master
       WHERE tbl_name = 't2' AND type = 'table';
--#
CREATE TEMPORARY TABLE t3(a, b, UNIQUE(a, b));
--#
SELECT sql FROM sqlite_temp_master
     WHERE tbl_name = 't3' AND type = 'table';
--#
CREATE TEMPORARY VIEW v1 AS SELECT * FROM t1;
--#
CREATE TEMP TABLE t1(a, b);
--#
CREATE TEMP TABLE log(trig, a, b);
--#
SELECT * FROM log ORDER BY trig, a, b;
--#
CREATE TEMP TABLE t4(c1);
--#
SELECT sql FROM sqlite_temp_master WHERE name = 't4';
--#
alter table t1 add column d default (-5+1);
--#
CREATE INDEX t1a ON t1(a DESC);
--#
INSERT INTO t1 VALUES(1,2,3);
--#
INSERT INTO t1 VALUES(2,3,4);
--#
ALTER TABLE t1 ADD COLUMN d;
--#
CREATE TABLE t1(a, b, c);
--#
ALTER TABLE t1 RENAME TO t2
--#
ALTER TABLE t2 RENAME c TO ccc
--#
ALTER TABLE t2 ADD COLUMN d
--#
ALTER TABLE t2 RENAME TO t3
--#
ALTER TABLE t2 RENAME d TO ddd
--#
ALTER TABLE t2 ADD COLUMN e
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    DELETE FROM t1 WHERE a<new.a;
  END;
--#
CREATE TEMP TRIGGER tr2 AFTER UPDATE OF a, b ON t1 BEGIN
    UPDATE t1 SET a=a+1 WHERE new.b<b;
  END;
--#
INSERT INTO t1 VALUES(1, 2, 3);
--#
ALTER TABLE t1 RENAME COLUMN b TO d;
--#
SELECT sql FROM sqlite_master WHERE tbl_name='t1' AND sql!=''
--#
CREATE TABLE t3(a, b, c, d, e, f, g, h, i, j, k, l, m, FOREIGN KEY (b, c, d, e, f, g, h, i, j, k, l, m) REFERENCES t4);
--#
ALTER TABLE t3 RENAME b TO biglongname;
--#
SELECT sql FROM sqlite_master WHERE name='t3';
--#
CREATE TABLE t4(x, y, z);
--#
CREATE TRIGGER ttt AFTER INSERT ON t4 WHEN new.y<0 BEGIN
    SELECT x, y, z FROM t4;
    DELETE FROM t4 WHERE y=32;
    UPDATE t4 SET x=y+1, y=0 WHERE y=32;
    INSERT INTO t4(x, y, z) SELECT 4, 5, 6 WHERE 0;
  END;
--#
INSERT INTO t4 VALUES(3, 2, 1);
--#
ALTER TABLE t4 RENAME y TO abc;
--#
SELECT sql FROM sqlite_master WHERE name='t4';
--#
SELECT * FROM t4;
--#
INSERT INTO t4 VALUES(6, 5, 4);
--#
SELECT sql FROM sqlite_master WHERE type='trigger'
--#
CREATE TABLE c1(a, b, FOREIGN KEY (a, b) REFERENCES p1(c, d));
--#
CREATE TABLE p1(c, d, PRIMARY KEY(c, d));
--#
PRAGMA foreign_keys = 1;
--#
INSERT INTO p1 VALUES(1, 2);
--#
INSERT INTO p1 VALUES(3, 4);
--#
ALTER TABLE p1 RENAME d TO "silly name";
--#
SELECT sql FROM sqlite_master WHERE name IN ('c1', 'p1');
--#
INSERT INTO c1 VALUES(1, 2);
--#
CREATE TABLE c2(a, b, FOREIGN KEY (a, b) REFERENCES p1);
--#
ALTER TABLE p1 RENAME "silly name" TO reasonable;
--#
SELECT sql FROM sqlite_master WHERE name IN ('c1', 'c2', 'p1');
--#
CREATE TABLE t5(a, b, c);
--#
CREATE INDEX t5a ON t5(a);
--#
INSERT INTO t5 VALUES(1, 2, 3), (4, 5, 6);
--#
ANALYZE;
--#
ALTER TABLE t5 RENAME b TO big;
--#
SELECT big FROM t5;
--#
CREATE TABLE blob(
    rid INTEGER PRIMARY KEY,
    rcvid INTEGER,
    size INTEGER,
    uuid TEXT UNIQUE NOT NULL,
    content BLOB,
    CHECK( length(uuid)>=40 AND rid>0 )
  );
--#
ALTER TABLE "blob" RENAME COLUMN "rid" TO "a1";
--#
SELECT "where" FROM blob;
--#
CREATE TABLE c(x);
--#
INSERT INTO c VALUES(0);
--#
CREATE TABLE t6("col a", "col b", "col c");
--#
CREATE TRIGGER zzz AFTER UPDATE OF "col a", "col c" ON t6 BEGIN
    UPDATE c SET x=x+1;
  END;
--#
INSERT INTO t6 VALUES(0, 0, 0);
--#
UPDATE t6 SET "col c" = 1;
--#
SELECT * FROM c;
--#
ALTER TABLE t6 RENAME "col c" TO "col 3";
--#
UPDATE t6 SET "col 3" = 0;
--#
CREATE TABLE a1(x INTEGER, y TEXT, z BLOB, PRIMARY KEY(x));
--#
CREATE TABLE a2(a, b, c);
--#
CREATE VIEW v1 AS SELECT x, y, z FROM a1;
--#
ALTER TABLE a1 RENAME y TO yyy;
--#
SELECT sql FROM sqlite_master WHERE type='view';
--#
DROP VIEW v1;
--#
CREATE VIEW v2 AS SELECT x, x+x, a, a+a FROM a1, a2;
--#
ALTER TABLE a1 RENAME x TO xxx;
--#
DROP TABLE a2;
--#
DROP VIEW v2;
--#
CREATE TABLE a2(a INTEGER PRIMARY KEY, b, c);
--#
CREATE VIEW v2 AS SELECT xxx, xxx+xxx, a, a+a FROM a1, a2;
--#
ALTER TABLE a1 RENAME xxx TO x;
--#
CREATE TABLE b1(a, b, c);
--#
CREATE TABLE b2(x, y, z);
--#
CREATE VIEW vvv AS SELECT c+c || coalesce(c, c) FROM b1, b2 WHERE x=c GROUP BY c HAVING c>0;
--#
ALTER TABLE b1 RENAME c TO "a;b";
--#
SELECT sql FROM sqlite_master WHERE name='vvv';
--#
CREATE VIEW www AS SELECT b FROM b1 UNION ALL SELECT y FROM b2;
--#
ALTER TABLE b1 RENAME b TO bbb;
--#
SELECT sql FROM sqlite_master WHERE name='www';
--#
CREATE VIEW xxx AS SELECT a FROM b1 UNION SELECT x FROM b2 ORDER BY 1 COLLATE nocase;
--#
ALTER TABLE b2 RENAME x TO hello;
--#
SELECT sql FROM sqlite_master WHERE name='xxx';
--#
DROP VIEW zzz;
--#
CREATE TABLE t5(a TEXT, b INT);
--#
INSERT INTO t5(a,b) VALUES('aaa',7),('bbb',3),('ccc',4);
--#
CREATE VIEW vt5(x) AS SELECT group_concat(a ORDER BY b) FROM t5;
--#
SELECT x FROM vt5;
--#
ALTER TABLE t5 RENAME COLUMN b TO bbb;
--#
SELECT sql FROM sqlite_schema WHERE name='vt5';
--#
SELECT sql FROM sqlite_master WHERE sql!='' ORDER BY 1
--#
SELECT sql FROM sqlite_master ORDER BY 1
--#
CREATE TABLE x1(a, b, c);
--#
CREATE VIRTUAL TABLE e1 USING echo(x1);
--#
ALTER TABLE x1 RENAME b TO bbb;
--#
CREATE VIEW v1 AS SELECT e1.*, x1.c FROM e1, x1;
--#
CREATE INDEX t1a ON t1(a);
--#
INSERT INTO t1 VALUES(1, 1), (2, 2), (3, 4);
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 'sqlite_stat1'
--#
CREATE VIEW v2(c, d) AS SELECT * FROM t1;
--#
CREATE VIRTUAL TABLE ft USING fts5(a, b, c);
--#
CREATE TABLE t2(x, y, z);
--#
CREATE TABLE x1(i INTEGER, t TEXT UNIQUE);
--#
CREATE TRIGGER tr1 AFTER INSERT ON x1 BEGIN
    SELECT * FROM nosuchtable;
  END;
--#
DROP TRIGGER tr1;
--#
CREATE INDEX x1i ON x1(i);
--#
SELECT sql FROM sqlite_master WHERE name='x1i';
--#
PRAGMA writable_schema = ON;
--#
UPDATE sqlite_master SET sql = 'CREATE INDEX x1i ON x1(j)' WHERE name='x1i';
--#
PRAGMA writable_schema = OFF;
--#
UPDATE sqlite_master SET sql = '' WHERE name='x1i';
--#
DELETE FROM sqlite_master WHERE name = 'x1i';
--#
CREATE TABLE data(x UNIQUE, y, z);
--#
CREATE TABLE ddd(sql, type, object, db, tbl, icol, znew, bquote);
--#
INSERT INTO ddd VALUES(
      'CREATE TABLE x1(i INTEGER, t TEXT)',
      'table', 'x1', 'main', 'x1', -1, 'zzz', 0
  ), (
      'CREATE TABLE x1(i INTEGER, t TEXT)',
      'table', 'x1', 'main', 'x1', 2, 'zzz', 0
  ), (
      'CREATE TABLE x1(i INTEGER, t TEXT)',
      'table', 'x1', 'main', 'notable', 0, 'zzz', 0
  ), (
      'CREATE TABLE x1(i INTEGER, t TEXT)',
      'table', 'x1', 'main', 'ddd', -1, 'zzz', 0
  );
--#
SELECT 
  sqlite_rename_column(sql, type, object, db, tbl, icol, znew, bquote, 0)
  FROM ddd;
--#
CREATE TABLE xxx(a, b, c);
--#
SELECT a AS d FROM xxx WHERE d=0;
--#
CREATE VIEW vvv AS SELECT a AS d FROM xxx WHERE d=0;
--#
ALTER TABLE xxx RENAME a TO xyz;
--#
CREATE TABLE t2(d,e,f);
--#
INSERT INTO t2 VALUES(4,5,6);
--#
CREATE VIEW v4 AS SELECT a, d FROM t1, t2;
--#
SELECT * FROM v4;
--#
CREATE UNIQUE INDEX t2d ON t2(d);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    INSERT INTO t2 VALUES(new.a, new.b, new.c)
      ON CONFLICT(d) DO UPDATE SET f = excluded.f;
  END;
--#
INSERT INTO t1 VALUES(4, 8, 456);
--#
SELECT * FROM t2;
--#
ALTER TABLE t2 RENAME COLUMN f TO "big f";
--#
INSERT INTO t1 VALUES(4, 0, 20456);
--#
ALTER TABLE t1 RENAME COLUMN c TO "big c";
--#
INSERT INTO t1 VALUES(4, 0, 0);
--#
CREATE VIEW temp.v5 AS SELECT "big c" FROM t1;
--#
SELECT * FROM v5;
--#
ALTER TABLE t1 RENAME COLUMN "big c" TO reallybigc;
--#
CREATE TABLE u7(x, y, z);
--#
CREATE TRIGGER u7t AFTER INSERT ON u7 BEGIN
    INSERT INTO u8 VALUES(new.x, new.y, new.z);
  END;
--#
CREATE TEMP TABLE uu7(x, y, z);
--#
CREATE TRIGGER uu7t AFTER INSERT ON uu7 BEGIN
    INSERT INTO u8 VALUES(new.x, new.y, new.z);
  END;
--#
ATTACH 'test.db2' AS aux;
--#
CREATE TABLE aux.log(v);
--#
CREATE TEMP TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    INSERT INTO log VALUES(new.a);
  END;
--#
INSERT INTO t1 VALUES(111);
--#
SELECT v FROM log;
--#
ALTER TABLE t1 RENAME a TO b;
--#
CREATE TABLE t2(c, d);
--#
CREATE VIEW v2(e) AS SELECT coalesce(t2.c,t1.a) FROM t1, t2 WHERE t1.b=t2.d;
--#
ALTER TABLE t1 RENAME a TO f;
--#
SELECT sql FROM sqlite_master WHERE name = 'v2';
--#
CREATE TABLE t1(aaa,b,c,UNIQUE(aaA),PRIMARY KEY(aAa),UNIQUE(aAA));
--#
ALTER TABLE t1 RENAME aaa TO bbb;
--#
SELECT sql FROM sqlite_master WHERE name='t1';
--#
CREATE TABLE t1(aaa,b,c,UNIQUE(aaA),PRIMARY KEY(aAa),UNIQUE(aAA))WITHOUT ROWID;
--#
CREATE TABLE t1(aa UNIQUE,bb UNIQUE,cc UNIQUE,UNIQUE(aA),PRIMARY KEY(bB),UNIQUE(cC));
--#
ALTER TABLE t1 RENAME aa TO xx;
--#
ALTER TABLE t1 RENAME bb TO yy;
--#
ALTER TABLE t1 RENAME cc TO zz;
--#
CREATE TABLE t1(a, b, c NOT NULL);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 WHEN new.c IS NOT NULL BEGIN
    SELECT c NOT NULL FROM t1;
  END;
--#
ALTER TABLE t1 RENAME c TO d;
--#
SELECT sql FROM sqlite_schema WHERE name IS 'tr1'
--#
CREATE TABLE t2(c, othername, extra AS (c + 1));
--#
ALTER TABLE t1 RENAME a to othername;
--#
SELECT sql FROM sqlite_schema;
--#
CREATE INDEX x1 on t1("c"=b);
--#
INSERT INTO t1 VALUES('a', 'a');
--#
INSERT INTO t1 VALUES('b', 'b');
--#
INSERT INTO t1 VALUES('c', 'c');
--#
ALTER TABLE t1 RENAME COLUMN a TO "c";
--#
CREATE TABLE t1('a'"b",c);
--#
CREATE INDEX i1 ON t1('a');
--#
INSERT INTO t1 VALUES(1,2), (3,4);
--#
ALTER TABLE t1 RENAME COLUMN a TO x;
--#
SELECT sql FROM sqlite_schema WHERE name='t1';
--#
CREATE TABLE t1(a INT, b REAL, c TEXT, d BLOB, e ANY);
--#
CREATE INDEX t1abx ON t1(a, b, a+b) WHERE c IS NOT NULL;
--#
CREATE VIEW t2 AS SELECT a+10, b*5.0, xyz FROM t1; -- unknown column "xyz"
--#
CREATE TABLE schema_copy(name TEXT, sql TEXT);
--#
INSERT INTO schema_copy(name,sql) SELECT name, sql FROM sqlite_schema WHERE sql IS NOT NULL;
--#
SELECT name, sql FROM sqlite_master
    EXCEPT SELECT name, sql FROM schema_copy;
--#
PRAGMA writable_schema=ON;
--#
ALTER TABLE t1 RENAME COLUMN e TO eeee;
--#
PRAGMA writable_schema=OFF;
--#
SELECT name FROM sqlite_master
     WHERE (name, sql) NOT IN (SELECT name, sql FROM schema_copy);
--#
DROP VIEW t2;
--#
CREATE TRIGGER r3 AFTER INSERT ON t1 BEGIN
    INSERT INTO t3(x,y) VALUES(new.a, new.b);
    INSERT INTO t4(p) VALUES(new.c);    -- no such table "t4"
  END;
--#
DELETE FROM schema_copy;
--#
CREATE TABLE t4(id INTEGER PRIMARY KEY, c1 INT, c2 INT);
--#
CREATE VIEW t4v1 AS SELECT id, c1, c99 FROM t4;
--#
INSERT INTO schema_copy SELECT name, sql FROM sqlite_schema;
--#
ALTER TABLE t4 RENAME to t4new;
--#
SELECT name FROM sqlite_schema WHERE (name,sql) NOT IN (SELECT * FROM schema_copy);
--#
ALTER TABLE sqlite_stat1 RENAME tbl TO thetable;
--#
ALTER TABLE "blob" RENAME COLUMN "a1" TO [where];
--#
CREATE VIEW zzz AS SELECT george, ringo FROM b1;
--#
ALTER TABLE b1 RENAME a TO aaa;
--#
ALTER TABLE x1 RENAME c TO ccc;
--#
ALTER TABLE sqlite_stat1 RENAME idx TO theindex;
--#
ALTER TABLE v1 RENAME a TO z;
--#
ALTER TABLE v2 RENAME c TO y;
--#
ALTER TABLE ft RENAME a TO z;
--#
ALTER TABLE t2 RENAME COLUMN a TO b;
--#
ALTER TABLE t3 RENAME COLUMN a TO b;
--#
ALTER TABLE x1 RENAME COLUMN t TO ttt;
--#
SELECT sqlite_rename_column(0,0,0,0,0,0,0,0,0);
--#
ALTER TABLE t2 RENAME d TO a;
--#
ALTER TABLE u7 RENAME x TO xxx;
--#
ALTER TABLE uu7 RENAME x TO xxx;
--#
ALTER TABLE t2 DROP COLUMN e;
--#
ALTER TABLE t1 DROP COLUMN f;
--#
ALTER TABLE t1 DROP COLUMN a;
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY, y, z UNIQUE);
--#
CREATE INDEX t2y ON t2(y);
--#
CREATE TABLE t3(q, r, s);
--#
CREATE INDEX t3rs ON t3(r+s);
--#
CREATE VIRTUAL TABLE ft1 USING fts5(one, two);
--#
ALTER TABLE t1 DROP COLUMN b;
--#
SELECT sql FROM sqlite_schema WHERE name = 't1'
--#
ALTER TABLE t1 DROP COLUMN c;
--#
ALTER TABLE t1 DROP COLUMN x;
--#
ALTER TABLE t1 DROP COLUMN z;
--#
CREATE TABLE t12(a, b, c, CHECK(c>10));
--#
CREATE TABLE t13(a, b, c CHECK(c>10));
--#
INSERT INTO "my table"(a, b, d) VALUES(1, 2, 'hello');
--#
INSERT INTO "my table"(a, b, d) VALUES(3, 4, 'world');
--#
SELECT * FROM "my table"
--#
ALTER TABLE "my table" DROP COLUMN c;
--#
INSERT INTO x1(a, b, c, e) VALUES(1, 2, 3, 4);
--#
INSERT INTO x1(a, b, c, e) VALUES(5, 6, 7, 8);
--#
INSERT INTO x1(a, b, c, e) VALUES(9, 10, 11, 12);
--#
SELECT * FROM x1;
--#
ALTER TABLE x1 DROP COLUMN a
--#
SELECT * FROM x1
--#
ALTER TABLE x1 DROP COLUMN e
--#
CREATE TABLE p1(a PRIMARY KEY, b UNIQUE);
--#
CREATE TABLE c1(x, y, z REFERENCES p1(c));
--#
CREATE TABLE c2(x, y, z, w REFERENCES p1(b));
--#
ALTER TABLE c1 DROP COLUMN z;
--#
ALTER TABLE c2 DROP COLUMN z;
--#
SELECT sql FROM sqlite_schema WHERE name IN ('c1', 'c2');
--#
CREATE VIEW v1 AS SELECT d, e FROM p1
--#
CREATE VIEW v1 AS SELECT x, y FROM c1;
--#
CREATE TRIGGER tr AFTER INSERT ON c1 BEGIN
    INSERT INTO p1 VALUES(new.y, new.xyz);
  END;
--#
DROP TRIGGER tr;
--#
CREATE TRIGGER tr AFTER INSERT ON c1 BEGIN
    INSERT INTO p1 VALUES(new.y, new.z);
  END;
--#
CREATE TABLE t1(a, b, c, PRIMARY KEY(a COLLATE nocase, a)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(4, 5, 6);
--#
PRAGMA writable_schema = 1;
--#
UPDATE sqlite_schema 
  SET sql = 'CREATE TABLE t1(a INTEGER PRIMARY KEY AUTOINCREMENT, b)'
--#
WITH s(i) AS (
        SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50000
    )
    INSERT INTO t1(a, b, c) SELECT i, 123, 456 FROM s;
--#
SELECT count(*), c FROM t1 GROUP BY c;
--#
ALTER TABLE nosuch DROP COLUMN z;
--#
ALTER TABLE v1 DROP COLUMN c;
--#
ALTER TABLE ft1 DROP COLUMN two;
--#
ALTER TABLE sqlite_schema DROP COLUMN sql;
--#
ALTER TABLE t1 DROP COLUMN d;
--#
ALTER TABLE t2 DROP COLUMN z
--#
ALTER TABLE t2 DROP COLUMN x
--#
ALTER TABLE t2 DROP COLUMN y
--#
ALTER TABLE t3 DROP COLUMN s
--#
ALTER TABLE t12 DROP COLUMN c;
--#
ALTER TABLE t13 DROP COLUMN c;
--#
ALTER TABLE c1 DROP COLUMN x
--#
ALTER TABLE c1 DROP COLUMN y
--#
CREATE TABLE t2(x,y,z);
--#
UPDATE sqlite_schema SET sql='CREATE INDEX t1b ON t1(b)' WHERE name='t2';
--#
ALTER TABLE t2 DROP COLUMN z;
--#
UPDATE sqlite_schema SET sql='CREATE VIEW t2(x,y,z) AS SELECT b,a,c FROM t1'
   WHERE name='t2';
--#
CREATE TABLE t1(c, b, a, PRIMARY KEY(b, a)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(1, 2, 3), (4, 5, 6);
--#
ALTER TABLE t1 DROP c;
--#
CREATE TABLE yyy(q, w, e CHECK (e > 0), r);
--#
INSERT INTO yyy VALUES(1,1,1,1), (2,2,2,2);
--#
CREATE TABLE zzz(q, w, e, r, CHECK (e > 0));
--#
INSERT INTO zzz VALUES(1,1,1,1), (2,2,2,2);
--#
ALTER TABLE yyy DROP e;
--#
INSERT INTO yyy VALUES(0,0,0,0);
--#
ALTER TABLE zzz DROP e;
--#
ALTER TABLE t1 ADD COLUMN b CHECK (a!=1)
--#
PRAGMA legacy_alter_table = 1;
--#
CREATE TABLE t1(a, b, CHECK(t1.a != t1.b));
--#
CREATE TABLE t2(a, b);
--#
CREATE INDEX t2expr ON t2(a) WHERE t2.b>0;
--#
SELECT sql FROM sqlite_master
--#
CREATE TABLE t3(c, d);
--#
ALTER TABLE t3 RENAME TO t3new;
--#
DROP TABLE t3new;
--#
INSERT INTO abc VALUES(1, 2, 3);
--#
CREATE VIRTUAL TABLE eee USING echo('abc');
--#
SELECT * FROM eee;
--#
ALTER TABLE eee RENAME TO fff;
--#
SELECT * FROM fff;
--#
CREATE TABLE txx(a, b, c);
--#
INSERT INTO txx VALUES(1, 2, 3);
--#
CREATE VIEW vvv AS SELECT main.txx.a, txx.b, c FROM txx;
--#
CREATE VIEW uuu AS SELECT main.one.a, one.b, c FROM txx AS one;
--#
CREATE VIEW temp.ttt AS SELECT main.txx.a, txx.b, one.b, main.one.a FROM txx AS one, txx;
--#
SELECT * FROM vvv;
--#
ALTER TABLE txx RENAME TO "t xx";
--#
SELECT sql FROM sqlite_master WHERE name='uuu';;
--#
SELECT sql FROM sqlite_temp_master WHERE name='ttt';
--#
CREATE table t1(x, y);
--#
CREATE table t2(a, b);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    SELECT t1.x, * FROM t1, t2;
    INSERT INTO t2 VALUES(new.x, new.y);
  END;
--#
INSERT INTO t1 VALUES(1, 1);
--#
ALTER TABLE t1 RENAME TO t11;
--#
ALTER TABLE t11 RENAME TO t1;
--#
ALTER TABLE t2 RENAME TO t22;
--#
CREATE TABLE t9(a, b, c);
--#
CREATE TABLE t10(a, b, c);
--#
CREATE TEMP TABLE t9(a, b, c);
--#
CREATE TRIGGER temp.t9t AFTER INSERT ON temp.t9 BEGIN
    INSERT INTO t10 VALUES(new.a, new.b, new.c);
  END;
--#
INSERT INTO temp.t9 VALUES(1, 2, 3);
--#
SELECT * FROM t10;
--#
ALTER TABLE temp.t9 RENAME TO 't1234567890'
--#
INSERT INTO t2 VALUES(3, 4);
--#
CREATE VIEW v AS SELECT one.a, one.b, t2.a, t2.b FROM t1 AS one, t2;
--#
SELECT * FROM v;
--#
ALTER TABLE t2 RENAME TO one;
--#
ALTER TABLE one RENAME TO t2;
--#
DROP VIEW v;
--#
CREATE VIEW temp.vv AS SELECT one.a, one.b, t2.a, t2.b FROM t1 AS one, t2;
--#
SELECT * FROM vv;
--#
CREATE VIRTUAL TABLE x1 USING tcl(tcl_command);
--#
ALTER TABLE x1 RENAME TO x2;
--#
SELECT sql FROM sqlite_master WHERE name = 'x2'
--#
CREATE TABLE ddd(db, sql, zOld, zNew, bTemp);
--#
INSERT INTO ddd VALUES(
        'main', 'CREATE TABLE x1(i INTEGER, t TEXT)', 'ddd', NULL, 0
    ), (
        'main', 'CREATE TABLE x1(i INTEGER, t TEXT)', NULL, 'eee', 0
    ), (
        'main', NULL, 'ddd', 'eee', 0
    );
--#
CREATE TABLE aux.p1(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE aux.c1(x INTEGER PRIMARY KEY, y REFERENCES p1(a));
--#
INSERT INTO aux.p1 VALUES(1, 1);
--#
INSERT INTO aux.p1 VALUES(2, 2);
--#
INSERT INTO aux.c1 VALUES(NULL, 2);
--#
CREATE TABLE aux.c2(x INTEGER PRIMARY KEY, y REFERENCES c1(a));
--#
ALTER TABLE aux.p1 RENAME TO ppp;
--#
INSERT INTO aux.c1 VALUES(NULL, 1);
--#
SELECT sql FROM aux.sqlite_master WHERE name = 'c1';
--#
CREATE VIEW v1 AS SELECT * FROM t2;
--#
ALTER TABLE t3 RENAME TO t1;
--#
CREATE TRIGGER tr AFTER INSERT ON t1 BEGIN
    INSERT INTO t2 VALUES(new.a);
  END;
--#
CREATE TRIGGER tr AFTER INSERT ON t1 WHEN new.a IS NULL BEGIN SELECT 1, 2, 3; END;
--#
CREATE TABLE aux.t1(x);
--#
CREATE TEMP TRIGGER tr AFTER INSERT ON aux.t1 BEGIN SELECT 1, 2, 3; END;
--#
ALTER TABLE main.t1 RENAME TO t3;
--#
SELECT sql FROM sqlite_master WHERE type='trigger';
--#
CREATE VIRTUAL TABLE fff USING fts5(x, y, z);
--#
INSERT INTO fff VALUES('a', 'b', 'c');
--#
ALTER TABLE fff RENAME TO ggg;
--#
SELECT * FROM ggg;
--#
CREATE TABLE aux.t1(a, b, c);
--#
CREATE TABLE main.t1(a, b, c);
--#
CREATE TEMP TRIGGER tr AFTER INSERT ON aux.t1 BEGIN
    SELECT trigger(new.a, new.b, new.c);
  END;
--#
INSERT INTO main.t1 VALUES(1, 2, 3);
--#
INSERT INTO aux.t1 VALUES(4, 5, 6);
--#
SELECT name, tbl_name FROM sqlite_temp_master;
--#
ALTER TABLE main.t1 RENAME TO t2;
--#
ALTER TABLE aux.t1 RENAME TO t2;
--#
INSERT INTO aux.t2 VALUES(7, 8, 9);
--#
CREATE TABLE t2(w);
--#
CREATE TRIGGER temp.r1 AFTER INSERT ON main.t2 BEGIN
    INSERT INTO t1(a) VALUES(new.w);
  END;
--#
CREATE TEMP TABLE t2(x);
--#
ALTER TABLE main.t2 RENAME TO t3;
--#
INSERT INTO t3 VALUES('WWW');
--#
CREATE VIRTUAL TABLE rt USING rtree(id, minx, maxx, miny, maxy);
--#
CREATE TABLE "mytable" ( "fid" INTEGER PRIMARY KEY, "geom" BLOB);
--#
CREATE TRIGGER tr1 AFTER UPDATE OF "geom" ON "mytable" 
          WHEN OLD."fid" = NEW."fid" AND NEW."geom" IS NULL BEGIN 
      DELETE FROM rt WHERE id = OLD."fid"; 
    END;
--#
INSERT INTO mytable VALUES(1, X'abcd');
--#
UPDATE mytable SET geom = X'1234'
--#
ALTER TABLE mytable RENAME TO mytable_renamed;
--#
CREATE TRIGGER tr2 AFTER INSERT ON mytable_renamed BEGIN
      DELETE FROM rt WHERE id=(SELECT min(id) FROM rt);
    END;
--#
ALTER TABLE mytable_renamed RENAME TO mytable2;
--#
CREATE TRIGGER xyz AFTER INSERT ON t1 BEGIN
    SELECT a, b FROM v1;
  END;
--#
ALTER TABLE t1 RENAME TO tt1;
--#
ALTER TABLE t1 RENAME TO t1new;
--#
ALTER TABLE t2 RENAME TO t2new;
--#
SELECT * FROM uuu;
--#
SELECT * FROM ttt;
--#
INSERT INTO t11 VALUES(2, 2);
--#
INSERT INTO t1 VALUES(3, 3);
--#
SELECT  *  FROM v
--#
SELECT  *  FROM vv
--#
SELECT squish(sql) FROM sqlite_master WHERE name = 'tr1'
--#
ALTER TABLE t1echo RENAME TO t1_echo
--#
CREATE TABLE t1(a, b VARCHAR, c INTEGER);
--#
CREATE VIRTUAL TABLE t1echo USING echo(t1);
--#
CREATE TABLE t1(abcd, efgh);
--#
PRAGMA encoding = 'utf-16';
--#
CREATE VIEW v1 AS SELECT * FROM t1 WHERE abcd>efgh;
--#
CREATE TABLE rr(a, b);
--#
CREATE VIEW vv AS SELECT * FROM rr;
--#
CREATE TRIGGER vv1 INSTEAD OF INSERT ON vv BEGIN
    SELECT 1, 2, 3;
  END;
--#
CREATE TRIGGER tr1 AFTER INSERT ON rr BEGIN
    INSERT INTO vv VALUES(new.a, new.b);
  END;
--#
CREATE VIEW vv AS SELECT * FROM (
    WITH abc(d, e) AS (SELECT * FROM rr)
    SELECT * FROM abc
  );
--#
ALTER TABLE t1 RENAME abcd TO dcba
--#
SELECT * FROM sqlite_master
--#
ALTER TABLE rr RENAME a TO c;
--#
ALTER TABLE rr RENAME TO c;
--#
CREATE TABLE x1(
      one, two, three, PRIMARY KEY(one), 
      CHECK (three!="xyz"), CHECK (two!="one")
  ) WITHOUT ROWID;
--#
CREATE INDEX x1i ON x1(one+"two"+"four") WHERE "five";
--#
CREATE TEMP TRIGGER AFTER INSERT ON x1 BEGIN
    UPDATE x1 SET two=new.three || "new" WHERE one=new.one||"";
  END;
--#
CREATE TABLE t1(a, b, c, d, PRIMARY KEY(d, b)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(1, 2, 3, 4);
--#
CREATE TABLE t2(k,v);
--#
CREATE TRIGGER r2 AFTER INSERT ON t2 BEGIN
    UPDATE t2 SET (k,v)= (
       (WITH cte1(a) AS ( SELECT 1 FROM ( SELECT * FROM t2 ) )
       SELECT a FROM cte1
    ), 1);
  END;
--#
CREATE TRIGGER r1 AFTER INSERT ON t2 BEGIN
    UPDATE t2 SET k=1 FROM t2 AS one, t2 AS two NATURAL JOIN t2 AS three 
    WHERE one.k=two.v;
  END;
--#
ALTER TABLE t2 RENAME TO t2x;
--#
ALTER TABLE t1 DROP COLUMN c
--#
ALTER TABLE x1 RENAME two TO 'four';
--#
SELECT sql FROM sqlite_temp_schema;
--#
INSERT INTO t11 VALUES(3, 3);
--#
SELECT 
    sqlite_rename_table(db, 0, 0, sql, zOld, zNew, bTemp)
    FROM ddd;
--#
CREATE TABLE t1(x, y);
--#
CREATE TABLE log(c);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    INSERT INTO log SELECT y FROM t1, t2;
  END;
--#
CREATE TABLE t1(a integer NOT NULL PRIMARY KEY);
--#
CREATE VIEW v1 AS SELECT a FROM t1;
--#
CREATE TRIGGER tr1 INSTEAD OF INSERT ON v1 BEGIN 
    UPDATE t1 SET a = NEW.a;
  END;
--#
CREATE TRIGGER tr2 INSTEAD OF INSERT ON v1 BEGIN 
    SELECT new.a;
  END;
--#
CREATE TABLE t2 (b);
--#
INSERT INTO v1 VALUES(1);
--#
CREATE TABLE x(f1 integer NOT NULL);
--#
CREATE VIEW y AS SELECT f1 AS f1 FROM x;
--#
CREATE TRIGGER t INSTEAD OF UPDATE OF f1 ON y BEGIN 
    UPDATE x SET f1 = NEW.f1; 
  END;
--#
CREATE TABLE z (f1 integer NOT NULL PRIMARY KEY);
--#
ALTER TABLE z RENAME TO z2;
--#
INSERT INTO x VALUES(1), (2), (3);
--#
ALTER TABLE x RENAME f1 TO f2;
--#
SELECT * FROM x;
--#
UPDATE y SET f1 = 'x' WHERE f1 = 1;
--#
SELECT sql FROM sqlite_master WHERE name = 'y';
--#
CREATE VIRTUAL TABLE y1 USING fts3;
--#
ALTER TABLE y1 RENAME TO z1;
--#
SELECT * FROM z1_segments;
--#
CREATE TABLE sqlite1234 (id integer);
--#
ALTER TABLE sqlite1234 RENAME TO User;
--#
SELECT name, sql FROM sqlite_master WHERE sql IS NOT NULL;
--#
CREATE TABLE t0 (c0 INTEGER, PRIMARY KEY(c0)) WITHOUT ROWID;
--#
ALTER TABLE t0 RENAME COLUMN c0 TO c1;
--#
CREATE TABLE t0 (c0 INTEGER, PRIMARY KEY(c0));
--#
CREATE VIEW t2 AS SELECT 1 FROM t1, (t1 AS a0, t1);
--#
INSERT INTO t3(x) VALUES(123);
--#
INSERT INTO t3(x) VALUES('xyz');
--#
CREATE TABLE a(a);
--#
CREATE VIEW b AS SELECT(SELECT *FROM c JOIN a USING(d, a, a, a) JOIN a) IN();
--#
ALTER TABLE a RENAME a TO e;
--#
CREATE VIEW c AS 
      SELECT NULL INTERSECT 
      SELECT NULL ORDER BY
      likelihood(NULL, (d, (SELECT c)));
--#
CREATE TABLE t1(a INT, b TEXT NOT NULL);
--#
INSERT INTO t1 VALUES(1,2),('a','b');
--#
UPDATE sqlite_schema SET sql='CREATE TABLE t1(a INT, b TEXT)' WHERE name LIKE 't1';
--#
PRAGMA schema_version=1234;
--#
ALTER TABLE t1 ADD COLUMN c INT DEFAULT 78;
--#
CREATE TABLE gigo(a text);
--#
CREATE TABLE idx(x text COLLATE compare64);
--#
CREATE VIEW v1 AS SELECT * FROM idx WHERE x='abc';
--#
alter table gigo rename to ggiiggoo;
--#
alter table idx rename to idx2;
--#
ALTER TABLE idx2 RENAME x TO y;
--#
CREATE TRIGGER AFTER INSERT ON t1 BEGIN
    INSERT INTO nosuchtable VALUES(new.a) ON CONFLICT(a) DO NOTHING;
  END;
--#
CREATE TRIGGER AFTER INSERT ON t1 BEGIN
    INSERT INTO v1 VALUES(new.a) ON CONFLICT(a) DO NOTHING;
  END;
--#
CREATE VIEW v1 AS SELECT * FROM nosuchtable;
--#
CREATE TABLE xx(x);
--#
CREATE VIEW v3(b) AS WITH b AS (SELECT b FROM (SELECT * FROM t2)) VALUES(1);
--#
CREATE TABLE t1(k,v);
--#
CREATE TABLE t2_a(k,v);
--#
CREATE VIEW t2 AS SELECT * FROM t2_a;
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
    UPDATE t1 
       SET (k,v)=((WITH cte1(a) AS (SELECT 1 FROM t2) SELECT t2.k FROM t2, cte1),1);
  END;
--#
ALTER TABLE t1 RENAME TO t1x;
--#
INSERT INTO t2_a VALUES(2,3);
--#
INSERT INTO t1x VALUES(98,99);
--#
SELECT * FROM t1x;
--#
create table t_sa (
 c_muyat INTEGER NOT NULL,
 c_d4u TEXT 
 );
--#
create table t2 ( abc );
--#
CREATE TRIGGER trig AFTER DELETE ON t_sa
   BEGIN
   DELETE FROM t_sa WHERE (
       SELECT 123 FROM t2
       WINDOW oamat7fzf AS ( PARTITION BY t_sa.c_d4u )
   );
   END;
--#
alter table t_sa rename column c_muyat to c_dg;
--#
INSERT INTO t1 VALUES('a', 'b', 'c');
--#
CREATE VIEW v0 AS
    WITH p AS ( SELECT 1 FROM t1 ),
         g AS ( SELECT 1 FROM p, t1 )
    SELECT 1 FROM g;
--#
SELECT * FROM v0
--#
SELECT sql FROM sqlite_schema WHERE name='v0'
--#
CREATE VIEW v2 AS
    WITH p AS ( SELECT 1 FROM t2 ),
         g AS ( SELECT 1 FROM (
           WITH i AS (SELECT 1 FROM p, t2)
           SELECT * FROM i
         )
    )
    SELECT 1 FROM g;
--#
SELECT * FROM v2;
--#
SELECT sql FROM sqlite_schema WHERE name='v2'
--#
CREATE TABLE t2(b,c);
--#
CREATE TABLE t4(b,c);
--#
INSERT INTO t2 VALUES(1,2),(1,3),(2,5);
--#
INSERT INTO t4 VALUES(1,2),(1,3),(2,5);
--#
CREATE VIEW v3 AS 
    WITH RECURSIVE t3(x,y,z) AS (
        SELECT b,c,NULL FROM t4
        UNION
        SELECT x,y,NULL FROM t3, t2
    )
  SELECT * FROM t3 AS xyz;
--#
SELECT * FROM v3
--#
ALTER TABLE t1 RENAME a TO a2; -- fails in v3
--#
ALTER TABLE t2 RENAME TO t5;
--#
SELECT sql FROM sqlite_schema WHERE name='v3'
--#
CREATE TABLE t1(a,b,c,d,e,f);
--#
CREATE TABLE t2(a,b,c);
--#
CREATE INDEX t1abc ON t1(a,b,c+d+e);
--#
CREATE VIEW v1(x,y) AS 
    SELECT t1.b,t2.b FROM t1,t2 WHERE t1.a=t2.a 
      GROUP BY 1 HAVING t2.c NOT NULL LIMIT 10;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 WHEN 'no' NOT NULL BEGIN
    INSERT INTO t2(a,a,b,c) VALUES(new.b,new.a,new.c-7);
    WITH c1(x) AS (
      VALUES(0) 
        UNION ALL 
      SELECT current_time+x FROM c1 WHERE x 
        UNION ALL 
      SELECT 1+x FROM c1 WHERE x<1
    ), c2(x) AS (VALUES(0),(1))
    SELECT * FROM c1 AS x1, c2 AS x2, (
      SELECT x+1 FROM c1 WHERE x IS NOT TRUE 
        UNION ALL 
      SELECT 1+x FROM c1 WHERE 1<x
    ) AS x3, c2 x5;
  END;
--#
SELECT sql FROM sqlite_schema ORDER BY rowid
--#
CREATE TABLE t1(q);
--#
CREATE VIEW vvv AS WITH x AS (WITH y AS (SELECT * FROM x) SELECT 1) SELECT 1;
--#
ALTER TABLE t1x RENAME q TO x;
--#
CREATE TABLE t1(a TEXT);
--#
INSERT INTO t1(a) VALUES('abc'),('def'),(NULL);
--#
CREATE TABLE t2(b TEXT);
--#
CREATE TRIGGER r3 AFTER INSERT ON t1 BEGIN
   UPDATE t2 SET (b,a)=(SELECT 1) FROM t1 JOIN t2 ON (SELECT * FROM (SELECT a));
  END;
--#
SELECT quote(a) FROM t1 ORDER BY +a;
--#
ALTER TABLE t2 RENAME b TO y;
--#
INSERT INTO y1_segments VALUES(1, X'1234567890');
--#
DROP TABLE y1_segments;
--#
ALTER TABLE y1_segments RENAME TO abc;
--#
CREATE TABLE y1_segments AS SELECT * FROM abc;
--#
CREATE VIEW y1_segments AS SELECT * FROM abc;
--#
ALTER TABLE abc RENAME TO y1_segments;
--#
SELECT likelihood(NULL, (d, (SELECT c)));
--#
ALTER TABLE a RENAME TO e;
--#
ALTER TABLE t1 RENAME TO t2;
--#
ALTER TABLE json_each RENAME TO t4;
--#
CREATE TRIGGER r1 BEFORE INSERT ON t1 BEGIN 
    UPDATE t1 SET x=x FROM (SELECT*);
  END;
--#
ALTER TABLE t1 RENAME TO x;
--#
ALTER TABLE t1 RENAME COLUMN a TO b;
--#
CREATE VIRTUAL TABLE ff USING fts5(a, b);
--#
CREATE TRIGGER tr1 AFTER INSERT ON rr BEGIN
      INSERT INTO ff VALUES(new.a, new.b);
    END;
--#
INSERT INTO rr VALUES('hello', 'world');
--#
SELECT * FROM ff;
--#
ALTER TABLE ff RENAME TO ffff;
--#
INSERT INTO rr VALUES('in', 'tcl');
--#
SELECT * FROM ffff;
--#
CREATE TABLE p1(a PRIMARY KEY, b);
--#
CREATE TABLE c1(x REFERENCES p1);
--#
CREATE TABLE c2(x, FOREIGN KEY (x) REFERENCES p1);
--#
CREATE TABLE c3(x, FOREIGN KEY (x) REFERENCES p1(a));
--#
ALTER TABLE p1 RENAME TO p2;
--#
SELECT sql FROM sqlite_master WHERE name LIKE 'c%';
--#
ALTER TABLE p2 RENAME TO p3;
--#
ALTER TABLE p3 RENAME TO p2;
--#
ALTER TABLE log_entry RENAME TO newname;
--#
ALTER TABLE log_entry RENAME col1 TO newname;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 WHEN new.a NOT NULL BEGIN
    UPDATE t1 SET (c,d)=(a,b);
  END;
--#
SELECT sql FROM sqlite_master WHERE type = 'trigger';
--#
ALTER TABLE t1x RENAME a TO aaa;
--#
ALTER TABLE t1x RENAME d TO ddd;
--#
CREATE TRIGGER r2 AFTER INSERT ON t2 WHEN new.a NOT NULL BEGIN
    SELECT a, sum(a) OVER w1 FROM t2
      WINDOW w1 AS (
        PARTITION BY a ORDER BY a 
        ROWS BETWEEN 2 PRECEDING AND 3 FOLLOWING
      ),
      w2 AS (
        PARTITION BY a
        ORDER BY rowid ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING
      );
  END;
--#
SELECT sql FROM sqlite_master WHERE name = 'r2';
--#
ALTER TABLE t2x RENAME a TO aaaa;
--#
INSERT INTO t2x VALUES(1);
--#
CREATE TABLE t3(a,b,c,d);
--#
CREATE TRIGGER r3 AFTER INSERT ON t3 WHEN new.a NOT NULL BEGIN
    SELECT a,b,c FROM t3 EXCEPT SELECT a,b,c FROM t3 ORDER BY a;
    SELECT rowid, * FROM t3;
  END;
--#
ALTER TABLE t3 RENAME TO t3x;
--#
SELECT sql FROM sqlite_master WHERE name = 'r3';
--#
ALTER TABLE t3x RENAME a TO abcd;
--#
INSERT INTO t1 VALUES(1,2,3,4,5,6);
--#
SELECT a,b,c FROM t1 UNION SELECT d,e,f FROM t1 ORDER BY b,c;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    INSERT INTO t2
    SELECT a,b,c FROM t1 UNION SELECT d,e,f FROM t1 ORDER BY b,c;
  END;
--#
INSERT INTO t1 VALUES(2,3,4,5,6,7);
--#
ALTER TABLE t1 RENAME TO xyzzy;
--#
SELECT sql FROM sqlite_master WHERE name='r1'
--#
ALTER TABLE xyzzy RENAME c TO ccc;
--#
CREATE TABLE t2(a, b, c);
--#
CREATE TABLE t3(d, e, f);
--#
CREATE TRIGGER tr AFTER INSERT ON t3 BEGIN
    UPDATE t2 SET a = new.d;
    SELECT a, b, c FROM v1;
  END;
--#
INSERT INTO t3 VALUES(1, 2, 3);
--#
INSERT INTO t3 VALUES(4, 5, 6);
--#
CREATE TABLE t4(a, b);
--#
CREATE VIEW v4 AS SELECT * FROM t4 WHERE (a=1 AND 0) OR b=2;
--#
ALTER TABLE t4 RENAME a TO c;
--#
SELECT sql FROM sqlite_master WHERE name = 'v4'
--#
CREATE TRIGGER AFTER INSERT ON t2 BEGIN

    SELECT group_conct(
        123 ORDER BY (
          SELECT 1 FROM ( VALUES(a, 'b'), ('c') )
          )) 
    FROM t1;

  END;
--#
ALTER TABLE t1 RENAME a TO aaa;
--#
CREATE TABLE t0(c0);
--#
CREATE INDEX i0 ON t0(likelihood(1,2) AND 0);
--#
ALTER TABLE t0 RENAME TO t1;
--#
SELECT sql FROM sqlite_master WHERE name='i0';
--#
ALTER TABLE t2 RENAME TO newname;
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    SELECT sum(b) OVER w FROM t1 WINDOW w AS (ORDER BY a);
  END;
--#
SELECT sql FROM sqlite_master WHERE name='tr1'
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 WHEN new.a NOT NULL BEGIN
    SELECT a,b, a name FROM t1 
      INTERSECT 
    SELECT a,b,c FROM t1 WHERE b>='d' ORDER BY name;
    SELECT new.c;
  END;
--#
SELECT sql FROM sqlite_master WHERE name = 'r1';
--#
CREATE TABLE t1(a, b, c, d);
--#
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a=1 OR (b IN ());
--#
ALTER TABLE t1 RENAME b TO bbb;
--#
SELECT sql FROM sqlite_master WHERE name = 'v1'
--#
CREATE TABLE t3(e, f);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    INSERT INTO t2 VALUES(new.a, new.b);
  END;
--#
SELECT type, name, tbl_name, sql 
  FROM sqlite_master WHERE type='table' AND name!='t1';
--#
CREATE TABLE t1 (
      c1 integer, c2, PRIMARY KEY(c1 collate rtrim),
      UNIQUE(c2)
  )
--#
ALTER TABLE t1 RENAME c1 TO c3;
--#
CREATE TEMPORARY TABLE Table0 (
    Col0 INTEGER, 
    PRIMARY KEY(Col0 COLLATE RTRIM), 
    FOREIGN KEY (Col0) REFERENCES Table0
  );
--#
ALTER TABLE Table0 RENAME Col0 TO Col0;
--#
CREATE TRIGGER AFTER INSERT ON t1 BEGIN
    SELECT a, rank() OVER w1 FROM t1
    WINDOW w1 AS (PARTITION BY b, percent_rank() OVER w1);
  END;
--#
DROP TRIGGER after;
--#
CREATE TRIGGER AFTER INSERT ON t1x BEGIN
    SELECT a, rank() OVER w1 FROM t1x
    WINDOW w1 AS (PARTITION BY b, percent_rank() OVER w1 ORDER BY d);
  END;
--#
CREATE INDEX i0 ON t0('1' IN ());
--#
CREATE TABLE t2 (c0);
--#
CREATE INDEX i2 ON t2((LIKELIHOOD(c0, 1.0) IN ()));
--#
ALTER TABLE t2 RENAME COLUMN c0 TO c1;
--#
SELECT sql FROM sqlite_master WHERE tbl_name = 't2';
--#
CREATE TRIGGER AFTER INSERT ON t1 WHEN new.a NOT NULL BEGIN
    SELECT true WHERE (SELECT a, b FROM (t1)) IN ();
  END;
--#
CREATE VIEW v1 AS SELECT * FROM t1 WHERE (
    SELECT t1.a FROM t1, t2
  ) IN () OR t1.a=5;
--#
SELECT sql FROM sqlite_master WHERE name='v1';
--#
CREATE TABLE t1(
      a,b,c,d,e,f,g,h,j,jj,jjb,k,aa,bb,cc,dd,ee DEFAULT 3.14,
      ff DEFAULT('hiccup'),Wg NOD NULL DEFAULT(false)
  );
--#
CREATE TRIGGER b AFTER INSERT ON t1 WHEN new.a BEGIN
    SELECT a, sum() w3 FROM t1 
    WINDOW b AS (ORDER BY NOT EXISTS(SELECT 1 FROM abc));
  END;
--#
DROP TRIGGER b;
--#
CREATE TRIGGER b AFTER INSERT ON t1 WHEN new.a BEGIN
    SELECT a, sum() w3 FROM t1 
    WINDOW b AS (ORDER BY NOT EXISTS(SELECT 1 FROM t1));
  END;
--#
SELECT sql FROM sqlite_master WHERE name = 'b';
--#
CREATE TABLE t1(a,b,c,d,e,f,g,h,j,jj,Zjj,k,aQ,bb,cc,dd,ee DEFAULT 3.14,
ff DEFAULT('hiccup'),gg NOD NULL DEFAULT(false));
--#
CREATE TRIGGER AFTER INSERT ON t1 WHEN new.a NOT NULL BEGIN

SELECT b () OVER , dense_rank() OVER d, d () OVER w1
FROM t1
WINDOW
w1 AS
( w1 ORDER BY d
ROWS BETWEEN 2 NOT IN(SELECT a, sum(d) w2,max(d)OVER FROM t1
WINDOW
w1 AS
(PARTITION BY d
ROWS BETWEEN '' PRECEDING AND false FOLLOWING),
d AS
(PARTITION BY b ORDER BY d
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
) PRECEDING AND 1 FOLLOWING),
w2 AS
(PARTITION BY b ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW),
w3 AS
(PARTITION BY b ORDER BY d
ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)
;
SELECT a, sum(d) w2,max(d)OVER FROM t1
WINDOW
w1 AS
(PARTITION BY d
ROWS BETWEEN '' PRECEDING AND false FOLLOWING),
d AS
(PARTITION BY b ORDER BY d
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
;

END;
--#
CREATE TRIGGER r1 INSERT ON t1 BEGIN
    SELECT a(*) OVER (ORDER BY (SELECT 1)) FROM t1;
  END;
--#
CREATE TRIGGER AFTER INSERT ON t1 BEGIN
    SELECT sum() FILTER (WHERE (SELECT sum() FILTER (WHERE 0)) AND a);
  END;
--#
CREATE TRIGGER AFTER INSERT ON t1 BEGIN
    SELECT (WITH t2 AS (WITH t3 AS (SELECT true)
          SELECT * FROM t3 ORDER BY true COLLATE nocase)
        SELECT 11);

    WITH t4 AS (SELECT * FROM t1) SELECT 33;
  END;
--#
CREATE TRIGGER AFTER INSERT ON t1 WHEN new.a NOT NULL BEGIN
    SELECT a () FILTER (WHERE a>0) FROM t1;
  END;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    SELECT a, b FROM t1
    INTERSECT SELECT b,a FROM t1
    ORDER BY b IN (
        SELECT a UNION SELECT b
        FROM t1
        ORDER BY b COLLATE nocase
        )
    ;
  END;
--#
CREATE TABLE a(a,h CONSTRAINT a UNIQUE ON CONFLICT FAIL,CONSTRAINT a);
--#
CREATE TABLE s(col);
--#
CREATE VIEW v AS SELECT ( 
    WITH x(a) AS(SELECT * FROM s) VALUES(RIGHT) 
  ) IN() ;
--#
ALTER TABLE a RENAME a TO b;
--#
CREATE VIEW v2(b) AS SELECT * FROM v2;
--#
CREATE VIEW v2(b) AS WITH t3 AS (SELECT b FROM v2) SELECT * FROM t3;
--#
CREATE VIEW v2(b) AS WITH t3 AS (SELECT b FROM v2) VALUES(1);
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET (c,d)=((SELECT 1 FROM t1 JOIN t2 ON b=x),1);
  END;
--#
CREATE TABLE v0 (a);
--#
CREATE VIEW v2 (v3) AS 
    WITH x1 AS (SELECT * FROM v2) 
    SELECT v3 AS x, v3 AS y FROM v2;
--#
CREATE TABLE v0 (v1);
--#
CREATE TABLE v2 (v3 INTEGER UNIQUE ON CONFLICT ABORT);
--#
CREATE TRIGGER x AFTER INSERT ON v2 WHEN ( 
      ( SELECT v1 AS PROMO_REVENUE FROM v2 JOIN v0 USING ( VALUE ) ) AND 0 ) 
  BEGIN 
    DELETE FROM v2; 
  END;
--#
DROP TRIGGER x;
--#
CREATE TRIGGER x AFTER INSERT ON v2 WHEN (
    0 AND (SELECT rowid FROM v0)
  ) BEGIN
    DELETE FROM v2;
  END;
--#
ALTER TABLE v0 RENAME TO xyz;
--#
CREATE TRIGGER ttt AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET a=t2.a FROM t2 WHERE t1.a=t2.a; 
  END;
--#
CREATE TABLE t3(y);
--#
CREATE TABLE t4(z);
--#
CREATE TRIGGER tr1 INSERT ON t3 BEGIN
    UPDATE t3 SET y=z FROM (SELECT z FROM t4);
  END;
--#
CREATE TRIGGER tr2 INSERT ON t3 BEGIN
    UPDATE t3 SET y=abc FROM (SELECT x AS abc FROM t1);
  END;
--#
ALTER TABLE t2 RENAME x TO xx;
--#
SELECT sql FROM sqlite_schema WHERE name='tr2'
--#
CREATE TABLE t1(xx);
--#
CREATE TRIGGER xx INSERT ON t1 BEGIN
     UPDATE t1 SET xx=xx FROM(SELECT xx);
  END;
--#
CREATE TABLE t1(a, b AS ((WITH w1 (xyz) AS  ( SELECT t1.b FROM t1 )  SELECT 123) IN ()), c);
--#
SELECT sql FROM sqlite_schema WHERE name = 't1';
--#
CREATE TRIGGER AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET (c,d)=(a,b);
  END;
--#
SELECT sql FROM sqlite_schema WHERE type='trigger'
--#
CREATE TRIGGER Trigger1 DELETE ON t1 
  BEGIN 
    SELECT t1.*, t1.x FROM t1 ORDER BY t1.x;
  END;
--#
ALTER TABLE t1 RENAME x TO z;
--#
CREATE TRIGGER tr2 AFTER DELETE ON t2 BEGIN
    SELECT z, y FROM (
      SELECT t2.* FROM t2
    );
  END;
--#
DELETE FROM t2
--#
CREATE VIEW v1 AS 
      SELECT ( VALUES(a), (b) ) FROM (
        SELECT a, b FROM t1
      )
  ;
--#
SELECT * FROM v1
--#
SELECT sql FROM sqlite_schema WHERE type='view'
--#
CREATE TABLE t1(ii INTEGER PRIMARY KEY, tt INTEGER, rr REAL);
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50000
  )
  INSERT INTO t1 SELECT NULL, i, 5.0 FROM s;
--#
SELECT rr FROM t1 LIMIT 1
--#
ALTER TABLE t3 RENAME TO t4;
--#
ALTER TABLE t3 RENAME e TO eee;
--#
ALTER TABLE t1x RENAME TO t1;
--#
SELECT a, b FROM t1
    INTERSECT 
    SELECT b,a FROM t1
    ORDER BY b IN (
        SELECT a UNION SELECT b
        FROM t1
        ORDER BY b COLLATE nocase
        );
--#
ALTER TABLE a RENAME TO g;
--#
CREATE TABLE s(a, b, c);
--#
CREATE INDEX k ON s( (WITH s AS( SELECT * ) VALUES(2) ) IN () );
--#
ALTER TABLE s RENAME a TO a2;
--#
ALTER TABLE t1 RENAME TO t4;
--#
SELECT * FROM v2
--#
ALTER TABLE v0 RENAME TO t3 ;
--#
ALTER TABLE v0 RENAME TO x ;
--#
ALTER TABLE t1 DROP COLUMN tt;
--#
INSERT INTO t2 VALUES (1), (2), (3)
--#
CREATE TABLE t2(y);
--#
CREATE TABLE t3(z);
--#
CREATE TABLE t4(a);
--#
CREATE TRIGGER r1 INSERT ON t1 BEGIN 
    UPDATE t1 SET d='xyz' FROM t2, t3; 
  END;
--#
CREATE TRIGGER r1 INSERT ON t1 BEGIN 
    UPDATE t1 SET d='xyz' FROM t2, (SELECT * FROM t5); 
  END;
--#
CREATE TABLE t2(c,d);
--#
CREATE TABLE t3(e,f);
--#
CREATE TABLE t4(e,f);
--#
CREATE TABLE costs(iLang, cFrom, cTo, Cost);
--#
INSERT INTO costs VALUES(0, '', '?', 100);
--#
INSERT INTO costs VALUES(0, '?', '', 100);
--#
INSERT INTO costs VALUES(0, '?', '?', 150);
--#
CREATE TABLE vocab(w TEXT UNIQUE);
--#
INSERT OR IGNORE INTO vocab SELECT term FROM t1aux;
--#
CREATE VIRTUAL TABLE t2 USING approximate_match(
      vocabulary_table=t1aux,
      vocabulary_word=term,
      edit_distances=costs
    );
--#
CREATE VIRTUAL TABLE t3 USING approximate_match(
      vocabulary_table=vocab,
      vocabulary_word=w,
      edit_distances=costs
    );
--#
CREATE VIRTUAL TABLE t4 USING approximate_match(
        vocabulary_table=vtemp,
        vocabulary_word=w,
        edit_distances=costs
      );
--#
SELECT word, distance FROM t2
       WHERE word MATCH 'josxph' AND distance<300;
--#
SELECT word, distance FROM t3
       WHERE word MATCH 'josxph' AND distance<300;
--#
CREATE TEMP TABLE vtemp(w TEXT UNIQUE);
--#
INSERT OR IGNORE INTO vtemp SELECT term FROM t1aux;
--#
SELECT word, distance FROM t4
       WHERE word MATCH 'josxph' AND distance<300;
--#
SELECT word, distance FROM t2
     WHERE word MATCH 'joxxph' AND distance<=300;
--#
SELECT word, distance FROM t3
     WHERE word MATCH 'joxxph' AND distance<=300;
--#
SELECT word, distance FROM t2
     WHERE word MATCH 'joxxph' AND distance<300;
--#
SELECT word, distance FROM t3
     WHERE word MATCH 'joxxph' AND distance<300;
--#
CREATE VIRTUAL TABLE t1 USING fts4(words); --, tokenize porter);
--#
INSERT INTO t1(t1) VALUES('optimize');
--#
CREATE VIRTUAL TABLE temp.t1aux USING fts4aux(main, t1);
--#
SELECT term FROM t1aux WHERE col=0 ORDER BY 1 LIMIT 5
--#
SELECT term FROM t1aux WHERE term>'b' AND col=0 ORDER BY 1 LIMIT 5
--#
SELECT term FROM t1aux WHERE term>'b' AND col=0 LIMIT 5
--#
CREATE TABLE sqliteDemo(a);
--#
INSERT INTO sqliteDemo(a) VALUES(1),(2),(3),(4),(5);
--#
CREATE TABLE SQLiteDemo2(a INTEGER PRIMARY KEY AUTOINCREMENT);
--#
INSERT INTO SQLiteDemo2 SELECT * FROM sqliteDemo;
--#
CREATE TABLE t1(b);
--#
INSERT INTO t1(b) SELECT a FROM sqliteDemo;
--#
SELECT tbl FROM sqlite_stat1 WHERE idx IS NULL ORDER BY tbl;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b INTEGER);
--#
INSERT INTO t1 VALUES(1, 7223372036854775);
--#
INSERT INTO t1 VALUES(2, 7223372036854776);
--#
INSERT INTO t1 VALUES(3, 7223372036854777);
--#
CREATE INDEX i1 ON t1(b);
--#
UPDATE sqlite_stat4 SET sample = substr(sample, 0, 4);
--#
ANALYZE sqlite_schema;
--#
SELECT * FROM t1 WHERE b>7223372036854775
--#
SELECT count(*) FROM sqlite_master WHERE name='sqlite_stat1'
--#
SELECT * FROM sqlite_stat1 WHERE idx NOT NULL
--#
SELECT * FROM sqlite_stat1
--#
CREATE INDEX t1i1 ON t1(a);
--#
ANALYZE main.t1;
--#
SELECT * FROM sqlite_stat1 ORDER BY idx;
--#
CREATE INDEX t1i2 ON t1(b);
--#
ANALYZE t1;
--#
CREATE INDEX t1i3 ON t1(a,b);
--#
ANALYZE main;
--#
INSERT INTO t1 VALUES(1,3);
--#
SELECT idx, stat FROM sqlite_stat1 ORDER BY idx;
--#
INSERT INTO t1 VALUES(1,4);
--#
INSERT INTO t1 VALUES(1,5);
--#
INSERT INTO t1 VALUES(2,5);
--#
CREATE TABLE t2 AS SELECT * FROM t1;
--#
CREATE INDEX t2i1 ON t2(a);
--#
CREATE INDEX t2i2 ON t2(b);
--#
CREATE INDEX t2i3 ON t2(a,b);
--#
DROP INDEX t2i3;
--#
ANALYZE t2;
--#
DROP INDEX t2i2;
--#
CREATE TABLE t3 AS SELECT a, b, rowid AS c, 'hi' AS d FROM t1;
--#
CREATE INDEX t3i1 ON t3(a);
--#
CREATE INDEX t3i2 ON t3(a,b,c,d);
--#
CREATE INDEX t3i3 ON t3(d,b,c,a);
--#
DROP TABLE t2;
--#
DROP INDEX "foolish ' name";
--#
DROP TABLE "silly "" name";
--#
PRAGMA writable_schema=on;
--#
INSERT INTO sqlite_stat1 VALUES(null,null,null);
--#
PRAGMA writable_schema=off;
--#
SELECT * FROM t4 WHERE x=1234;
--#
DELETE FROM sqlite_stat1;
--#
INSERT INTO sqlite_stat1 VALUES('t4','t4i1','nonsense');
--#
INSERT INTO sqlite_stat1 VALUES('t4','t4i2','120897349817238741092873198273409187234918720394817209384710928374109827172901827349871928741910');
--#
INSERT INTO sqlite_stat1 VALUES('t4','xyzzy','0 1 2 3');
--#
DELETE FROM t3;
--#
DELETE FROM t4;
--#
INSERT INTO t3 VALUES(1,2,3,4);
--#
INSERT INTO t3 VALUES(5,6,7,8);
--#
INSERT INTO t3 SELECT a+8, b+8, c+8, d+8 FROM t3;
--#
INSERT INTO t3 SELECT a+16, b+16, c+16, d+16 FROM t3;
--#
INSERT INTO t3 SELECT a+32, b+32, c+32, d+32 FROM t3;
--#
INSERT INTO t3 SELECT a+64, b+64, c+64, d+64 FROM t3;
--#
INSERT INTO t4 SELECT a, b, c FROM t3;
--#
SELECT DISTINCT idx FROM sqlite_stat1 ORDER BY 1;
--#
SELECT DISTINCT tbl FROM sqlite_stat1 ORDER BY 1;
--#
SELECT DISTINCT idx FROM sqlite_stat4 ORDER BY 1;
--#
SELECT DISTINCT tbl FROM sqlite_stat4 ORDER BY 1;
--#
DROP INDEX t3i2;
--#
UPDATE sqlite_master SET sql='nonsense' WHERE name='sqlite_stat1';
--#
ANALYZE no_such_table
--#
ANALYZE no_such_db.no_such_table
--#
ANALYZE
--#
PRAGMA empty_result_callbacks=1;
--#
CREATE INDEX stat1idx ON sqlite_stat1(idx);
--#
CREATE INDEX main.stat1idx ON SQLite_stat1(idx);
--#
ANALYZE main
--#
CREATE TABLE t4(x,y,z);
--#
CREATE INDEX t4i1 ON t4(x);
--#
CREATE INDEX t4i2 ON t4(y);
--#
INSERT INTO t4 SELECT a,b,c FROM t3;
--#
SELECT count(*) FROM t1 WHERE x>200 AND x<300;
--#
SELECT count(*) FROM t1 WHERE x>0 AND x<1100;
--#
SELECT count(*) FROM t2 WHERE x>1 AND x<2;
--#
SELECT count(*) FROM t2 WHERE x>0 AND x<99;
--#
SELECT count(*) FROM t3 WHERE x>200 AND x<300;
--#
SELECT count(*) FROM t3 WHERE x>0 AND x<1100
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c);
--#
INSERT INTO t1 VALUES(1,1,'0000');
--#
CREATE INDEX t0b ON t1(b);
--#
SELECT c FROM t1 WHERE b=3 AND a BETWEEN 30 AND hex(1);
--#
SELECT * FROM sqlite_stat1;
--#
INSERT INTO sqlite_stat1(tbl,idx,stat) VALUES('t1','t1a','12000');
--#
ANALYZE sqlite_master;
--#
CREATE TABLE t1(a PRIMARY KEY, v) WITHOUT ROWID;
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1','1 1');
--#
INSERT INTO sqlite_stat4 VALUES('t1','t1','1','0','0',X'021b76657273696f6e');
--#
INSERT INTO sqlite_stat4 VALUES('T1','T1','1','0','0',X'021b76657273696f6e');
--#
CREATE TABLE t1(a INT PRIMARY KEY, b INT) WITHOUT ROWID;
--#
INSERT INTO sqlite_stat4 VALUES
     ('t1','t1','1','2','2',X'03000103'),
     ('t1','sqlite_autoindex_t1_1','1','2','2',X'03000103');
--#
CREATE TABLE t1(x INTEGER, y);
--#
CREATE INDEX i1 ON t1(x);
--#
SELECT count(*)>0 FROM sqlite_stat4;
--#
CREATE TABLE t2(x TEXT, y);
--#
INSERT INTO t2 SELECT * FROM t1;
--#
CREATE INDEX i2 ON t2(x);
--#
CREATE TABLE t3(y TEXT, x INTEGER);
--#
INSERT INTO t3 SELECT y, x FROM t1;
--#
CREATE INDEX i3 ON t3(x);
--#
PRAGMA case_sensitive_like=off;
--#
CREATE TABLE t1(a, b TEXT COLLATE nocase);
--#
CREATE TABLE t4(x, y TEXT COLLATE NOCASE);
--#
CREATE INDEX i4 ON t4(y);
--#
DROP TABLE t1
--#
CREATE TABLE t2(d, e, f)
--#
CREATE TABLE t1(x TEXT COLLATE NOCASE);
--#
INSERT INTO t1 VALUES('aaa');
--#
INSERT INTO t1 VALUES('abb');
--#
INSERT INTO t1 VALUES('acc');
--#
INSERT INTO t1 VALUES('baa');
--#
INSERT INTO t1 VALUES('bbb');
--#
INSERT INTO t1 VALUES('bcc');
--#
DROP TABLE IF EXISTS t1
--#
CREATE TABLE t1(a, b, c)
--#
CREATE INDEX i1 ON t1(a, b);
--#
CREATE INDEX i2 ON t1(c);
--#
INSERT INTO t1 VALUES(1,NULL);
--#
INSERT INTO t1 SELECT a+1, b FROM t1;
--#
INSERT INTO t1 SELECT a+2, b FROM t1;
--#
INSERT INTO t1 SELECT a+4, b FROM t1;
--#
INSERT INTO t1 SELECT a+8, b FROM t1;
--#
INSERT INTO t1 SELECT a+16, b FROM t1;
--#
INSERT INTO t1 SELECT a+32, b FROM t1;
--#
INSERT INTO t1 SELECT a+64, b FROM t1;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE a=5 AND b IS NULL
--#
SELECT idx, stat FROM sqlite_stat1 WHERE tbl='t1' ORDER BY idx;
--#
UPDATE t1 SET b='x' WHERE a%2;
--#
UPDATE t1 SET b=NULL;
--#
ALTER TABLE t1 ADD COLUMN c;
--#
UPDATE t1 SET c=a/4, d=a/2;
--#
CREATE INDEX t1bcd ON t1(b,c,d);
--#
CREATE INDEX t1cdb ON t1(c,d,b);
--#
CREATE INDEX t1cbd ON t1(c,b,d);
--#
CREATE TABLE t2(
      x INTEGER PRIMARY KEY,
      a TEXT COLLATE nocase,
      b TEXT COLLATE rtrim,
      c TEXT COLLATE binary
    );
--#
CREATE INDEX t2a ON t2(a);
--#
CREATE INDEX t2b ON t2(b);
--#
CREATE INDEX t2c ON t2(c);
--#
CREATE INDEX t2c2 ON t2(c COLLATE nocase);
--#
CREATE INDEX t2c3 ON t2(c COLLATE rtrim);
--#
INSERT INTO t2 VALUES(1, 'abc', 'abc', 'abc');
--#
INSERT INTO t2 VALUES(2, 'abC', 'abC', 'abC');
--#
INSERT INTO t2 VALUES(3, 'abc ', 'abc ', 'abc ');
--#
INSERT INTO t2 VALUES(4, 'abC ', 'abC ', 'abC ');
--#
INSERT INTO t2 VALUES(5, 'aBc', 'aBc', 'aBc');
--#
INSERT INTO t2 VALUES(6, 'aBC', 'aBC', 'aBC');
--#
INSERT INTO t2 VALUES(7, 'aBc ', 'aBc ', 'aBc ');
--#
INSERT INTO t2 VALUES(8, 'aBC ', 'aBC ', 'aBC ');
--#
SELECT idx, stat FROM sqlite_stat1 WHERE tbl='t2' ORDER BY idx;
--#
CREATE TABLE t1(t,u,v TEXT COLLATE nocase,w,x,y,z)
--#
CREATE INDEX t1t ON t1(t);  -- 0.5, 1.5, 2.5, and 3.5
--#
CREATE INDEX t1u ON t1(u);  -- text
--#
CREATE INDEX t1v ON t1(v);  -- mixed case text
--#
CREATE INDEX t1w ON t1(w);  -- integers 0, 1, 2 and a few NULLs
--#
CREATE INDEX t1x ON t1(x);  -- integers 1, 2, 3 and many NULLs
--#
CREATE INDEX t1y ON t1(y);  -- integers 0 and very few 1s
--#
CREATE INDEX t1z ON t1(z);  -- integers 0, 1, 2, and 3
--#
SELECT DISTINCT lindex(test_decode(sample),0) 
      FROM sqlite_stat4 WHERE idx='t1u' ORDER BY nlt;
--#
SELECT DISTINCT lower(lindex(test_decode(sample), 0)) 
      FROM sqlite_stat4 WHERE idx='t1v' ORDER BY 1
--#
SELECT idx, count(*) FROM sqlite_stat4 GROUP BY 1 ORDER BY 1
--#
UPDATE t1 SET x=NULL;
--#
UPDATE t1 SET x=rowid
    WHERE rowid IN (SELECT rowid FROM t1 ORDER BY random() LIMIT 5);
--#
CREATE TABLE t201(x INTEGER PRIMARY KEY, y UNIQUE, z);
--#
CREATE INDEX t201z ON t201(z);
--#
INSERT INTO t201 VALUES(1,2,3),(2,3,4),(3,4,5);
--#
ANALYZE t201;
--#
INSERT INTO t201 VALUES(4,5,7);
--#
INSERT INTO t201 SELECT x+100, y+100, z+100 FROM t201;
--#
INSERT INTO t201 SELECT x+200, y+200, z+200 FROM t201;
--#
INSERT INTO t201 SELECT x+400, y+400, z+400 FROM t201;
--#
CREATE TABLE cat(x INT, yz TEXT);
--#
CREATE UNIQUE INDEX catx ON cat(x);
--#
/* Give cat 16 unique integers */
    INSERT INTO cat(x) VALUES(1);
--#
INSERT INTO cat(x) VALUES(2);
--#
INSERT INTO cat(x) SELECT x+2 FROM cat;
--#
INSERT INTO cat(x) SELECT x+4 FROM cat;
--#
INSERT INTO cat(x) SELECT x+8 FROM cat;
--#
CREATE TABLE ev(y INT);
--#
CREATE INDEX evy ON ev(y);
--#
/* ev will hold 32 copies of 16 integers found in cat */
    INSERT INTO ev SELECT x FROM cat;
--#
INSERT INTO ev SELECT x FROM cat;
--#
INSERT INTO ev SELECT y FROM ev;
--#
SELECT count(*) FROM cat;
--#
SELECT count(*) FROM ev;
--#
CREATE INDEX t1cd ON t1(c,d);
--#
INSERT INTO t1 SELECT value, value, value/100, value FROM nums
                    WHERE value BETWEEN 1 AND 256;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE a=123;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE b=123;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE c=2;
--#
ANALYZE t1a;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE a=123 AND b=123
--#
ANALYZE t1cd;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE c=?;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE c=123 AND b=123
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE a=123 AND c=123
--#
EXPLAIN QUERY PLAN SELECT * FROM t1 WHERE c=123 AND d=123 AND b=123
--#
SELECT count(*) FROM t1 WHERE b BETWEEN 30 AND 34;
--#
SELECT count(*) FROM t1 WHERE c BETWEEN 0 AND 100000;
--#
SELECT count(*) FROM t1 WHERE c BETWEEN 800000 AND 900000;
--#
CREATE INDEX t1c ON t1(c);
--#
CREATE TABLE t1(a TEXT, b TEXT);
--#
INSERT INTO t1 VALUES('(0)', '(0)');
--#
INSERT INTO t1 VALUES('(1)', '(1)');
--#
INSERT INTO t1 VALUES('(2)', '(2)');
--#
INSERT INTO t1 VALUES('(3)', '(3)');
--#
INSERT INTO t1 VALUES('(4)', '(4)');
--#
SELECT tbl,idx,nEq,nLt,nDLt,test_decode(sample) FROM sqlite_stat4;
--#
SELECT tbl,idx,nEq,nLt,nDLt,s(sample) FROM sqlite_stat4;
--#
INSERT INTO t1 VALUES('some text', 14, NULL);
--#
INSERT INTO t1 VALUES(22.0, NULL, x'656667');
--#
CREATE INDEX i1 ON t1(a, b, c);
--#
SELECT test_decode(sample) FROM sqlite_stat4;
--#
CREATE INDEX i2 ON t2(a, b);
--#
SELECT count(*) FROM t2 GROUP BY a;
--#
SELECT lindex(nEq, 0) FROM sqlite_stat4;
--#
INSERT INTO t1 VALUES(1, 1, 'one-a');
--#
INSERT INTO t1 VALUES(11, 1, 'one-b');
--#
INSERT INTO t1 VALUES(21, 1, 'one-c');
--#
INSERT INTO t1 VALUES(31, 1, 'one-d');
--#
INSERT INTO t1 VALUES(41, 1, 'one-e');
--#
INSERT INTO t1 VALUES(51, 1, 'one-f');
--#
INSERT INTO t1 VALUES(61, 1, 'one-g');
--#
INSERT INTO t1 VALUES(71, 1, 'one-h');
--#
INSERT INTO t1 VALUES(81, 1, 'one-i');
--#
INSERT INTO t1 VALUES(91, 1, 'one-j');
--#
INSERT INTO t1 SELECT a+1,2,'two' || substr(c,4) FROM t1;
--#
INSERT INTO t1 SELECT a+2,3,'three'||substr(c,4) FROM t1 WHERE c GLOB 'one-*';
--#
INSERT INTO t1 SELECT a+3,4,'four'||substr(c,4) FROM t1 WHERE c GLOB 'one-*';
--#
INSERT INTO t1 SELECT a+4,5,'five'||substr(c,4) FROM t1 WHERE c GLOB 'one-*';
--#
INSERT INTO t1 SELECT a+5,6,'six'||substr(c,4) FROM t1 WHERE c GLOB 'one-*';
--#
SELECT c FROM t1 WHERE b=3 AND a BETWEEN 30 AND 60;
--#
CREATE INDEX i1 ON t1(c, b, a);
--#
SELECT 
    neq,
    lrange(nlt, 0, 2),
    lrange(ndlt, 0, 2),
    lrange(test_decode(sample), 0, 2)
    FROM sqlite_stat4
  ORDER BY rowid LIMIT 16;
--#
SELECT 
    neq,
    lrange(nlt, 0, 2),
    lrange(ndlt, 0, 2),
    lrange(test_decode(sample), 0, 1)
    FROM sqlite_stat4
  ORDER BY rowid DESC LIMIT 2;
--#
SELECT count(DISTINCT c) FROM t1 WHERE c<201
--#
SELECT count(DISTINCT c) FROM t1 WHERE c<200
--#
SELECT count(*) FROM sqlite_stat4
  WHERE lindex(test_decode(sample), 3) IN 
    ('34', '68', '102', '136', '170', '204', '238', '272')
--#
CREATE TABLE t0(v);
--#
CREATE INDEX i1 ON t1(a);
--#
CREATE INDEX i2 ON t1(b);
--#
INSERT INTO t1 VALUES(2, 2);
--#
INSERT INTO t1 VALUES(4, 4);
--#
INSERT INTO t1 VALUES(5, 5);
--#
CREATE TEMP TABLE x1 AS
    SELECT tbl,idx,neq,nlt,ndlt,sample FROM sqlite_stat4
    ORDER BY (rowid%5), rowid;
--#
DELETE FROM sqlite_stat4;
--#
INSERT INTO sqlite_stat4 SELECT * FROM x1;
--#
PRAGMA writable_schema = 0;
--#
SELECT * FROM t1 WHERE a = 'abc';
--#
UPDATE sqlite_stat4 SET sample = X'' WHERE rowid = 1;
--#
UPDATE sqlite_stat4 SET sample = X'FFFF';
--#
SELECT * FROM t1 WHERE a = 1;
--#
UPDATE sqlite_stat4 SET neq = '0 0 0';
--#
UPDATE sqlite_stat4 SET ndlt = '0 0 0';
--#
SELECT * FROM t1 WHERE a = 3;
--#
UPDATE sqlite_stat4 SET nlt = '0 0 0';
--#
SELECT * FROM t1 WHERE a = 5;
--#
CREATE TABLE t1(x TEXT);
--#
INSERT INTO t1 VALUES('1');
--#
INSERT INTO t1 VALUES('2');
--#
INSERT INTO t1 VALUES('3');
--#
INSERT INTO t1 VALUES('4');
--#
SELECT * FROM t1 WHERE x = 3;
--#
CREATE TABLE t1(a, b, c, d, e);
--#
CREATE INDEX i1 ON t1(a, b, c, d);
--#
CREATE INDEX i2 ON t1(e);
--#
CREATE TABLE t3(a, b);
--#
CREATE INDEX t3a ON t3(a);
--#
CREATE INDEX t3b ON t3(b);
--#
CREATE TABLE t3(x, a, b);
--#
CREATE INDEX t3a ON t3(x, a);
--#
CREATE INDEX t3b ON t3(x, b);
--#
SELECT lrange(test_decode(sample), 0, 1) AS s FROM sqlite_stat4
  WHERE lindex(s, 1)=='1' ORDER BY rowid
--#
CREATE TABLE x1(a, b, UNIQUE(a, b));
--#
INSERT INTO x1 VALUES(3, 4);
--#
INSERT INTO x1 VALUES(5, 6);
--#
INSERT INTO sqlite_stat4 VALUES(NULL, NULL, NULL, NULL, NULL, NULL);
--#
INSERT INTO sqlite_stat4 VALUES(42, 42, 42, 42, 42, 42);
--#
UPDATE sqlite_stat1 SET stat = NULL;
--#
UPDATE sqlite_stat1 SET tbl = 'no such tbl';
--#
UPDATE sqlite_stat4 SET neq = NULL, nlt=NULL, ndlt=NULL;
--#
UPDATE sqlite_stat1 SET stat = stat || ' unordered';
--#
CREATE INDEX i2 ON t1(c, d);
--#
ANALYZE main.i2;
--#
CREATE INDEX i2 ON t2(a);
--#
CREATE TABLE t3(a, b, c, d, PRIMARY KEY(a, b)) WITHOUT ROWID;
--#
SELECT * FROM t3;
--#
WITH r(x) AS (
    SELECT 1
    UNION ALL
    SELECT x+1 FROM r WHERE x<=100
  )

  INSERT INTO t3 SELECT
    CASE WHEN (x>45 AND x<96) THEN 'B' ELSE 'A' END,  /* Column "a" */
    x,                                                /* Column "b" */
    CASE WHEN (x<51) THEN 'one' ELSE 'two' END,       /* Column "c" */
    x                                                 /* Column "d" */
  FROM r;
--#
CREATE INDEX i3 ON t3(c);
--#
CREATE INDEX i4 ON t3(d);
--#
CREATE TABLE t4(
    a COLLATE nocase, b, c, 
    d, e, f, 
    PRIMARY KEY(c, b, a)
  ) WITHOUT ROWID;
--#
CREATE INDEX i41 ON t4(e);
--#
CREATE INDEX i42 ON t4(f);
--#
WITH data(a, b, c, d, e, f) AS (
    SELECT int_to_char(0), 'xyz', 'zyx', '*', 0, 0
    UNION ALL
    SELECT 
      int_to_char(f+1), b, c, d, (e+1) % 2, f+1
    FROM data WHERE f<1024
  )
  INSERT INTO t4 SELECT a, b, c, d, e, f FROM data;
--#
CREATE TABLE t5(c, d, b, e, a, PRIMARY KEY(a, b, c)) WITHOUT ROWID;
--#
WITH data(a, b, c, d, e) AS (
    SELECT 'z', 'y', 0, 0, 0
    UNION ALL
    SELECT 
      a, CASE WHEN b='y' THEN 'n' ELSE 'y' END, c+1, e/250, e+1 
    FROM data
    WHERE e<1000
  )
  INSERT INTO t5(a, b, c, d, e) SELECT * FROM data;
--#
CREATE INDEX t5d ON t5(d);
--#
CREATE INDEX t5e ON t5(e);
--#
CREATE TABLE t6(a, b);
--#
WITH ints(i,j) AS (
      SELECT 1,1 UNION ALL SELECT i+1,j+1 FROM ints WHERE i<100
    ) INSERT INTO t6 SELECT * FROM ints;
--#
CREATE INDEX aa ON t6(a);
--#
CREATE INDEX bb ON t6(b);
--#
SELECT count(*) FROM t1 WHERE x = 10000 AND y < 50;
--#
SELECT count(*) FROM t1 WHERE z = 444;
--#
CREATE TABLE t1(x, y, z);
--#
CREATE INDEX i1 ON t1(x, y);
--#
CREATE INDEX i2 ON t1(z);
--#
WITH 
    cnt(y) AS (SELECT 0 UNION ALL SELECT y+1 FROM cnt WHERE y<99),
    letters(x) AS (
      SELECT 'A' UNION SELECT 'B' UNION SELECT 'C' UNION SELECT 'D'
    )
    INSERT INTO t1(x, y) SELECT x, y FROM letters, cnt;
--#
WITH
    letters(x) AS (
      SELECT 'A' UNION SELECT 'B' UNION SELECT 'C' UNION SELECT 'D'
    )
    INSERT INTO t1(x, y) SELECT x, 70 FROM letters;
--#
WITH
    cnt(i) AS (SELECT 0 UNION ALL SELECT i+1 FROM cnt WHERE i<9999)
    INSERT INTO t1(x, y) SELECT i, i FROM cnt;
--#
UPDATE t1 SET z = (rowid / 95);
--#
ANALYZE temp.t1;
--#
BEGIN
--#
INSERT INTO t1(c, b, a) VALUES(200, 1, 'a');
--#
INSERT INTO t1(c, b, a) VALUES(200, 1, 'b');
--#
INSERT INTO t1(c, b, a) VALUES(200, 1, 'c');
--#
INSERT INTO t1(c, b, a) VALUES(200, 2, 'e');
--#
INSERT INTO t1(c, b, a) VALUES(200, 2, 'f');
--#
INSERT INTO t1(c, b, a) VALUES(201, 3, 'g');
--#
INSERT INTO t1(c, b, a) VALUES(201, 4, 'h');
--#
SELECT count(*) FROM sqlite_stat4;
--#
SELECT count(*) FROM t1;
--#
CREATE TABLE t1(o,t INTEGER PRIMARY KEY);
--#
CREATE INDEX i1 ON t1(o);
--#
CREATE INDEX i2 ON t1(b, c);
--#
CREATE TABLE t1(a, b INTEGER, c)
--#
CREATE INDEX i1 ON t1(a,b,c,d);
--#
DELETE FROM t1
--#
CREATE INDEX i1 ON t1(a, b) WHERE d IS NOT NULL;
--#
INSERT INTO t1 VALUES(-1, -1, -1, NULL);
--#
INSERT INTO t1 SELECT 2*a,2*b,2*c,d FROM t1;
--#
ANALYZE main.t1
--#
SELECT count(*) FROM sqlite_stat4
--#
CREATE INDEX t1xy ON t1(x, y);
--#
CREATE INDEX t1z ON t1(z);
--#
UPDATE t1 SET z = rowid / 20;
--#
SELECT a, b, c, d FROM t1
--#
SELECT test_decode(sample) FROM sqlite_stat4 WHERE idx='i1'
--#
SELECT test_decode(sample) AS s FROM sqlite_stat4 WHERE idx='i1'
--#
INSERT INTO t1(a,b,c)
    VALUES(1,2,3),(7,8,9),(4,5,6),(10,11,12),(4,8,12),(1,11,111);
--#
INSERT INTO sqlite_stat1(tbl,idx,stat)
    VALUES('t1','t1a','12345 2'),('t1','t1b','12345 4');
--#
SELECT *, '#' FROM t1 WHERE a BETWEEN 3 AND 8 ORDER BY c;
--#
EXPLAIN QUERY PLAN
  SELECT *, '#' FROM t1 WHERE a BETWEEN 3 AND 8 ORDER BY c;
--#
SELECT c FROM t1 ORDER BY a;
--#
EXPLAIN QUERY PLAN
  SELECT c FROM t1 ORDER BY a;
--#
UPDATE sqlite_stat1 SET stat='12345 2 unordered' WHERE idx='t1a';
--#
UPDATE sqlite_stat1 SET stat='12345 2 whatever=5 unordered xyzzy=11'
   WHERE idx='t1a';
--#
DROP INDEX t1a;
--#
CREATE INDEX t1ab ON t1(a,b);
--#
CREATE INDEX t1ca ON t1(c,a);
--#
INSERT INTO sqlite_stat1(tbl,idx,stat)
    VALUES('t1','t1ab','12345 3 2 sz=10'),('t1','t1ca','12345 3 2 sz=20');
--#
SELECT count(a) FROM t1;
--#
EXPLAIN QUERY PLAN
  SELECT count(a) FROM t1;
--#
INSERT INTO sqlite_stat1(tbl,idx,stat)
    VALUES('t1','t1ab','12345 3 2 sz=20'),('t1','t1ca','12345 3 2 sz=10');
--#
DROP TABLE IF EXISTS t44;
--#
CREATE TABLE t44(a PRIMARY KEY);
--#
INSERT INTO sqlite_stat1 VALUES('t44',null,'sz=0');
--#
SELECT 0 FROM t44 WHERE a IN(1,2,3);
--#
INSERT INTO sqlite_stat1(tbl,idx,stat)
    VALUES('t1','t1ab','12345 3 2 x=5 sz=10 y=10'),
          ('t1','t1ca','12345 3 2 whatever sz=20 junk');
--#
INSERT INTO sqlite_stat1(tbl,idx,stat)
    VALUES('t1','t1ca','12345 3 2 x=5 sz=10 y=10'),
          ('t1','t1ab','12345 3 2 whatever sz=20 junk');
--#
INSERT INTO t1 VALUES(3001, 3001, 3001);
--#
INSERT INTO t1 VALUES(3001, 3001, 3002);
--#
INSERT INTO t1 VALUES(3001, 3001, 3003);
--#
INSERT INTO t1 VALUES(3001, 3001, 3004);
--#
INSERT INTO t1 VALUES(3001, 3001, 3005);
--#
INSERT INTO t1 VALUES(3001, 3001, 3006);
--#
INSERT INTO t1 VALUES(3001, 3001, 3007);
--#
CREATE INDEX t1_ab ON t1(a, b);
--#
CREATE INDEX t1_c ON t1(c);
--#
DELETE FROM sqlite_stat1
--#
UPDATE t1 SET a=13 WHERE a = 3001;
--#
WITH RECURSIVE
    cnt(x) AS (VALUES(1000) UNION ALL SELECT x+1 FROM cnt WHERE x<2000)
  INSERT INTO t1(a,b) SELECT x, x FROM cnt;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 500 AND 2500;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 2900 AND 3000;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 1700 AND 1750;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 1 AND 500
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 3000 AND 3000000
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a<500
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a>2500
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a>1900
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a>1100
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a<1100
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a<1900
--#
WITH RECURSIVE
    cnt(x) AS (VALUES(1000) UNION ALL SELECT x+1 FROM cnt WHERE x<2000)
  INSERT INTO t1(a,b,c) SELECT x, x, 123 FROM cnt;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 500 AND 2500 AND c=123;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 2900 AND 3000 AND c=123;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 1700 AND 1750 AND c=123;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 1 AND 500 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a BETWEEN 3000 AND 3000000 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a<500 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a>2500 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a>1900 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a>1100 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a<1100 AND c=123
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t1 WHERE a<1900 AND c=123
--#
DROP INDEX t1ca;
--#
CREATE INDEX t1ca ON t1(c ASC,a DESC);
--#
PRAGMA encoding = 'UTF-16';
--#
CREATE TABLE t0 (c1 TEXT);
--#
INSERT INTO t0 VALUES ('');
--#
CREATE INDEX i0 ON t0(c1);
--#
SELECT * FROM t0 WHERE t0.c1 BETWEEN '' AND (ABS(''));
--#
CREATE INDEX i1 ON t1(x,x,x,x,x||2);
--#
CREATE INDEX i2 ON t1(1<2);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
    INSERT INTO t1(x) SELECT x FROM c;
--#
SELECT count(*)>1 FROM sqlite_stat4 WHERE idx='i2' AND neq='1000 1';
--#
SELECT count(*) FROM sqlite_stat4 WHERE idx='i2' AND neq<>'1000 1';
--#
SELECT count(*)>1 FROM sqlite_stat4 WHERE idx='i1' AND neq='1 1 1 1 1 1';
--#
SELECT count(*) FROM sqlite_stat4 WHERE idx='i1' AND neq<>'1 1 1 1 1 1';
--#
CREATE TABLE t1(a TEXT COLLATE binary);
--#
CREATE INDEX t1x ON t1(a);
--#
INSERT INTO t1(a) VALUES(0),('apple'),(NULL),(''),('banana');
--#
SELECT format('(%s)',a) FROM t1 WHERE t1.a > CAST(zeroblob(5) AS TEXT);
--#
SELECT format('(%s)',a) FROM t1 WHERE t1.a <= CAST(zeroblob(5) AS TEXT);
--#
CREATE TABLE t1(x INTEGER, y INTEGER);
--#
WITH data(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM data
  )
  INSERT INTO t1 SELECT isqrt(i), isqrt(i) FROM data LIMIT 400;
--#
CREATE INDEX t1x ON t1(x);
--#
CREATE INDEX t1y ON t1(y);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT, c INT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<10000)
    INSERT INTO t1(a, c) SELECT x, x FROM c;
--#
UPDATE t1 SET b=printf('x%02x',a/500) WHERE a>4000;
--#
UPDATE t1 SET b='xyz' where a>=9998;
--#
SELECT count(*), b FROM t1 GROUP BY 2 ORDER BY 2;
--#
explain query plan
  SELECT * FROM t1 WHERE b='xyz' AND b IS NOT NULL ORDER BY +a;
--#
/*                  v---- Should be "=", not ">"  */
--#
SELECT * FROM t1 WHERE b='xyz' AND b IS NOT NULL ORDER BY +a;
--#
SELECT * FROM t1 WHERE x = substr('145', 2, 1) AND y = func(1, 2, 3)
--#
UPDATE t1 SET y=y+1 WHERE x = substr('145', 2, 1) AND y = func(1, 2, 3)
--#
SELECT * FROM t1 WHERE x = error('error one') AND y = 4;
--#
SELECT * FROM t1 WHERE x = zeroblob(2200000000) AND y = 4;
--#
SELECT * FROM t1 WHERE x = dstr() AND y = 11;
--#
SELECT * FROM t1 WHERE x = test_zeroblob(1100000) AND y = 4;
--#
PRAGMA automatic_index = 0;
--#
CREATE TABLE t1(a, x);
--#
CREATE TABLE t2(b, y);
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<100
  )
  INSERT INTO t1 SELECT (i%50), NULL FROM s;
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<100
  )
  INSERT INTO t2 SELECT (CASE WHEN i<95 THEN 44 ELSE i END), NULL FROM s;
--#
CREATE TABLE t2(a INT PRIMARY KEY, b) WITHOUT ROWID;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<250)
    INSERT INTO t1(a,b) SELECT x, randomblob(200) FROM c;
--#
INSERT INTO t2(a,b) SELECT a, b FROM t1;
--#
PRAGMA encoding = 'UTF16be';
--#
INSERT INTO t1(rowid,a) VALUES (1,x'00'),(2,3);
--#
SELECT substr(a,',') is true FROM t1 ORDER BY rowid;
--#
SELECT substr(a,',') is true FROM t1 ORDER BY rowid DESC;
--#
SELECT count(*) FROM t1 WHERE substr(a,',');
--#
SELECT randomblob(0) - 1;
--#
WITH RECURSIVE bigval(i,vtxt) AS (
    SELECT 0, '18446744073709550000'
    UNION ALL
    SELECT i+1, format('1844674407370955%04d',i+1) FROM bigval
     WHERE i+1<=9999
  )
  SELECT vtxt, CAST(vtxt AS REAL) FROM bigval
   WHERE CAST(vtxt AS REAL) NOT GLOB '1.8446744073709[56]*';
--#
WITH RECURSIVE bigval(i,vtxt) AS (
    SELECT 0, '18.446744073709550000'
    UNION ALL
    SELECT i+1, format('18.44674407370955%04d',i+1) FROM bigval
     WHERE i+1<=9999
  )
  SELECT vtxt, CAST(vtxt AS REAL) FROM bigval
   WHERE CAST(vtxt AS REAL) NOT GLOB '18.446744073709*';
--#
WITH RECURSIVE exp(n,v1,v2) AS (
    SELECT -200, '1.8446744073709550592e-200', '1.8446744073709551609e-200'
    UNION ALL
    SELECT n+1, ('1.8446744073709550592e'||n),('1.8446744073709551609e'||n)
      FROM exp WHERE n<200
  )
  SELECT n, v1, v2
    FROM exp
   WHERE format('%.10e',CAST(v1 AS REAL)) NOT GLOB '1.8446*'
      OR format('%.10e',CAST(v2 AS REAL)) NOT GLOB '1.8446*';
--#
CREATE INDEX i1x ON t1(x);
--#
CREATE INDEX i2x ON t1(y);
--#
WITH s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<100 )
  INSERT INTO t1 SELECT randomblob(400), randomblob(400) FROM s;
--#
SELECT count(*) FROM t1; PRAGMA integrity_check
--#
ATTACH printf('file:%09000x/x.db?mode=memory&cache=shared',1) AS aux1;
--#
CREATE TABLE aux1.t1(x,y);
--#
INSERT INTO aux1.t1(x,y) VALUES(1,2),(3,4);
--#
SELECT * FROM aux1.t1;
--#
CREATE TABLE Table1 (col TEXT NOT NULL PRIMARY KEY);
--#
ATTACH ':memory:' AS db2;
--#
CREATE TABLE db2.Table2(col1 INTEGER, col2 INTEGER, col3 INTEGER, col4);
--#
CREATE UNIQUE INDEX db2.idx_col1_unique ON Table2 (col1);
--#
CREATE UNIQUE INDEX db2.idx_col23_unique ON Table2 (col2, col3);
--#
CREATE INDEX db2.idx_col2 ON Table2 (col2);
--#
INSERT INTO Table2 VALUES(1,2,3,4);
--#
ATTACH 'test.db' as main;
--#
ATTACH 'test.db' as MAIN;
--#
INSERT INTO t1 VALUES(3,4);
--#
CREATE TABLE t2(x,y);
--#
INSERT INTO t2 VALUES(1,'x');
--#
INSERT INTO t2 VALUES(2,'y');
--#
ATTACH DATABASE 'test2.db' AS two;
--#
SELECT * FROM two.t2;
--#
DETACH DATABASE two;
--#
ATTACH 'test.db' AS db2;
--#
ATTACH 'test.db' AS db3;
--#
ATTACH 'test.db' AS db4;
--#
ATTACH 'test.db' AS db5;
--#
ATTACH 'test.db' AS db6;
--#
ATTACH 'test.db' AS db7;
--#
ATTACH 'test.db' AS db8;
--#
ATTACH 'test.db' AS db9;
--#
PRAGMA database_list
--#
DETACH db5;
--#
select * from temp.sqlite_master
--#
CREATE TABLE tx(x1,x2,y1,y2);
--#
CREATE TRIGGER r1 AFTER UPDATE ON t2 FOR EACH ROW BEGIN
      INSERT INTO tx(x1,x2,y1,y2) VALUES(OLD.x,NEW.x,OLD.y,NEW.y);
    END;
--#
SELECT * FROM tx;
--#
UPDATE t2 SET x=x+10;
--#
ATTACH 'test2.db' AS db2;
--#
UPDATE db2.t2 SET x=x+10;
--#
SELECT * FROM db2.tx;
--#
SELECT * FROM main.tx;
--#
SELECT type, name, tbl_name FROM db2.sqlite_master;
--#
SELECT * FROM t2 WHERE x>5;
--#
SELECT type, name, tbl_name FROM sqlite_master;
--#
SELECT * FROM t1
--#
SELECT * FROM t2
--#
UPDATE t2 SET x=x+1 WHERE x=50;
--#
UPDATE t2 SET x=0 WHERE 0
--#
ROLLBACK
--#
DETACH db2
--#
CREATE TABLE t3(x,y);
--#
CREATE UNIQUE INDEX t3i1 ON t3(x);
--#
INSERT INTO t3 VALUES(1,2);
--#
CREATE TABLE t3(a,b);
--#
CREATE UNIQUE INDEX t3i1b ON t3(a);
--#
INSERT INTO t3 VALUES(9,10);
--#
ATTACH DATABASE 'test2.db' AS db2;
--#
SELECT * FROM db2.t3;
--#
SELECT * FROM main.t3;
--#
INSERT INTO db2.t3 VALUES(9,10);
--#
DETACH db2;
--#
CREATE TABLE t4(x);
--#
CREATE TRIGGER t3r3 AFTER INSERT ON t3 BEGIN
        INSERT INTO t4 VALUES('db2.' || NEW.x);
      END;
--#
INSERT INTO t3 VALUES(6,7);
--#
CREATE TABLE t4(y);
--#
CREATE TRIGGER t3r3 AFTER INSERT ON t3 BEGIN
        INSERT INTO t4 VALUES('main.' || NEW.a);
      END;
--#
INSERT INTO main.t3 VALUES(11,12);
--#
SELECT * FROM main.t4;
--#
INSERT INTO t4 VALUES('db2.6');
--#
INSERT INTO t4 VALUES('db2.13');
--#
INSERT INTO t4 VALUES('main.11');
--#
INSERT INTO db2.t3 VALUES(13,14);
--#
SELECT * FROM db2.t4 UNION ALL SELECT * FROM main.t4;
--#
INSERT INTO main.t4 VALUES('main.15')
--#
INSERT INTO main.t3 VALUES(15,16);
--#
DETACH DATABASE db2;
--#
CREATE VIEW v3 AS SELECT x*100+y FROM t3;
--#
SELECT * FROM v3;
--#
CREATE VIEW v3 AS SELECT a*100+b FROM t3;
--#
SELECT * FROM db2.v3;
--#
SELECT * FROM main.v3;
--#
ATTACH 'test4.db' AS aux1;
--#
CREATE TABLE aux1.t1(a, b);
--#
INSERT INTO aux1.t1 VALUES(1, 2);
--#
ATTACH 'test4.db' AS aux2;
--#
SELECT * FROM aux2.t1;
--#
ATTACH '' AS noname;
--#
ATTACH ':memory:' AS inmem;
--#
CREATE TABLE noname.noname(x);
--#
CREATE TABLE inmem.inmem(y);
--#
CREATE TABLE main.main(z);
--#
SELECT name FROM noname.sqlite_master;
--#
SELECT name FROM inmem.sqlite_master;
--#
PRAGMA database_list;
--#
ATTACH DATABASE 'test3.db' AS three;
--#
SELECT * FROM three.sqlite_master;
--#
DETACH DATABASE [three];
--#
ATTACH 'test.db' as db2;
--#
ATTACH 'test.db' as db5;
--#
ATTACH 'test.db' as db9;
--#
ATTACH 'test.db' as temp;
--#
ATTACH 'test.db' as db10;
--#
ATTACH 'test.db' as db11;
--#
ATTACH 'test.db' as db12;
--#
ATTACH 'test.db' as db13;
--#
DETACH "db14";
--#
DETACH db12;
--#
DETACH main;
--#
DETACH Temp;
--#
DETACH db11;
--#
DETACH db10;
--#
DETACH db9;
--#
DETACH db8;
--#
DETACH db7;
--#
DETACH db6;
--#
DETACH db4;
--#
DETACH db3;
--#
UPDATE t1 SET a=a+1
--#
UPDATE t2 SET x=x+1 WHERE x=50
--#
ATTACH DATABASE 'test.db' AS orig;
--#
CREATE TRIGGER r1 AFTER INSERT ON orig.t1 BEGIN
      SELECT 'no-op';
    END;
--#
CREATE TABLE t5(x,y);
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
      SELECT 'no-op';
    END;
--#
DROP TRIGGER r5;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
      SELECT 'no-op' FROM orig.t1;
    END;
--#
CREATE TEMP TABLE t6(p,q,r);
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        SELECT 'no-op' FROM temp.t6;
      END;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        SELECT 'no-op' || (SELECT * FROM temp.t6);
      END;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        SELECT 'no-op' FROM t1 WHERE x<(SELECT min(x) FROM temp.t6);
      END;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        SELECT 'no-op' FROM t1 GROUP BY 1 HAVING x<(SELECT min(x) FROM temp.t6);
      END;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        SELECT max(1,x,(SELECT min(x) FROM temp.t6)) FROM t1;
      END;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        INSERT INTO t1 VALUES((SELECT min(x) FROM temp.t6),5);
      END;
--#
CREATE TRIGGER r5 AFTER INSERT ON t5 BEGIN
        DELETE FROM t1 WHERE x<(SELECT min(x) FROM temp.t6);
      END;
--#
ATTACH DATABASE 'no-such-file' AS nosuch;
--#
ATTACH DATABASE 'cannot-read' AS noread;
--#
CREATE TABLE no_such_db.t1(a, b, c);
--#
DETACH RAISE ( IGNORE ) IN ( SELECT "AAAAAA" . * ORDER BY 
      REGISTER LIMIT "AAAAAA" . "AAAAAA" OFFSET RAISE ( IGNORE ) NOT NULL )
--#
ATTACH 'test2.db' AS t2;
--#
INSERT INTO aux1.t1 VALUES(3, 4);
--#
INSERT INTO aux2.t1 VALUES(5, 6);
--#
CREATE TABLE t2(a,b);
--#
CREATE TRIGGER x1 AFTER INSERT ON t1 BEGIN
        INSERT INTO t2(a,b) SELECT key, value FROM json_each(NEW.x);
      END;
--#
INSERT INTO t1(x) VALUES('{"a":1}');
--#
CREATE TABLE base(x);
--#
SELECT a FROM t1 WHERE b IN (SELECT a FROM t2);
--#
DELETE FROM t2;
--#
INSERT INTO t2 VALUES(21, 'x');
--#
INSERT INTO t2 VALUES(22, 'y');
--#
INSERT INTO tx VALUES(1, 11, 'x', 'x');
--#
INSERT INTO tx VALUES(2, 12, 'y', 'y');
--#
INSERT INTO tx VALUES(11, 21, 'x', 'x');
--#
INSERT INTO tx VALUES(12, 22, 'y', 'y');
--#
ATTACH 'test.db' AS aux;
--#
INSERT INTO aux.t1(x) VALUES('{"b":2}');
--#
SELECT * FROM aux.t2;
--#
CREATE TABLE t1(x); BEGIN EXCLUSIVE
--#
PRAGMA encoding = 'utf16';
--#
ATTACH 'test.db4' AS aux;
--#
ATTACH 'test.db3' AS aux;
--#
rollback
--#
PRAGMA lock_status
--#
ATTACH 'test2.db' as file2
--#
INSERT INTO file2.t1 VALUES(1, 2)
--#
SELECT * FROM file2.t1
--#
INSERT INTO t1 VALUES(1, 2)
--#
CREATE TABLE tbl(a, b, c);
--#
CREATE TABLE aux.tbl(a, b, c);
--#
DROP TABLE aux.tbl;
--#
DROP TABLE tbl;
--#
SELECT name FROM t2.sqlite_master;
--#
SELECT name FROM main.sqlite_master;
--#
INSERT INTO t1 VALUES(8,9);
--#
INSERT INTO t2.t1 VALUES(1,2);
--#
COMMIT
--#
SELECT * FROM file2.t1;
--#
UPDATE file2.t1 SET a=0;
--#
ATTACH 'test3.db' as aux2;
--#
DETACH aux2;
--#
DETACH aux;
--#
CREATE INDEX x1 ON t1(a);
--#
DETACH t2
--#
UPDATE t1 SET a = 0 WHERE 0
--#
CREATE TABLE aux.t3(e, f);
--#
SELECT * FROM sqlite_master WHERE name = 't3';
--#
SELECT * FROM aux.sqlite_master WHERE name = 't3';
--#
INSERT INTO t3 VALUES(1, 2);
--#
CREATE INDEX aux.i1 on t3(e);
--#
SELECT * FROM sqlite_master WHERE name = 'i1';
--#
SELECT * FROM aux.sqlite_master WHERE name = 'i1';
--#
DROP INDEX aux.i1;
--#
DROP INDEX i1;
--#
SELECT name FROM aux.sqlite_master;
--#
CREATE VIEW aux.v1 AS SELECT * FROM t3;
--#
SELECT * FROM aux.sqlite_master WHERE name = 'v1';
--#
INSERT INTO aux.t3 VALUES('hello', 'world');
--#
DROP VIEW aux.v1;
--#
CREATE TRIGGER aux.tr1 AFTER INSERT ON t3 BEGIN
      INSERT INTO t3 VALUES(new.e*2, new.f*2);
    END;
--#
INSERT INTO t3 VALUES(10, 20);
--#
SELECT * FROM aux.sqlite_master WHERE name = 'tr1';
--#
DROP TRIGGER aux.tr1;
--#
CREATE TABLE main.t4(a, b, c);
--#
CREATE TABLE aux.t4(a, b, c);
--#
CREATE TEMP TRIGGER tst_trigger BEFORE INSERT ON aux.t4 BEGIN 
        SELECT 'hello world';
      END;
--#
SELECT count(*) FROM temp.sqlite_master;
--#
DROP TABLE main.t4;
--#
SELECT count(*) FROM sqlite_temp_master;
--#
DROP TABLE aux.t4;
--#
create temp table dummy(dummy)
--#
ATTACH DATABASE ? AS ?
--#
DETACH aux
--#
DETACH ?
--#
ATTACH DATABASE '' AS ''
--#
DETACH ''
--#
ATTACH DATABASE '' AS ?
--#
ATTACH DATABASE '' AS NULL
--#
DETACH '';
--#
pragma recursive_triggers = off
--#
INSERT INTO aux.sqlite_master VALUES(1, 2, 3, 4, 5);
--#
ATTACH DATABASE '/nodir/nofile.x' AS notadb;
--#
ATTACH DATABASE ':memory:' AS notadb;
--#
DETACH DATABASE notadb;
--#
DETACH NULL
--#
ATTACH null AS null;
--#
ATTACH '' AS '';
--#
ATTACH DATABASE '' AS aux;
--#
CREATE TABLE IF NOT EXISTS aux.t1(a, b);
--#
CREATE TEMPORARY TRIGGER tr1 DELETE ON t1 BEGIN 
    DELETE FROM t1; 
  END;
--#
DETACH DATABASE aux;
--#
ATTACH 'x.db' AS next;
--#
DETACH three
--#
ALTER TABLE t5 DROP COLUMN new_col_1;
--#
SELECT 1 FROM sqlite_schema WHERE name='t5' AND sql LIKE '%new_col_1%';
--#
SELECT name FROM pragma_table_info('t1') ORDER BY cid;
--#
CREATE TABLE t7(a, b, c);
--#
CREATE VIEW v7 AS SELECT * FROM t7;
--#
DROP INDEX di205.t1x;
--#
WITH
       auth1311(x,y) AS (SELECT a+b, b-a FROM t1)
    SELECT * FROM auth1311 ORDER BY x;
--#
WITH RECURSIVE
       auth1312(x,y) AS (SELECT a+b, b-a FROM t1)
    SELECT x, y FROM auth1312 ORDER BY x;
--#
WITH RECURSIVE
       auth1313(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM auth1313 WHERE x<5)
    SELECT * FROM t1;
--#
WITH RECURSIVE
       auth1314(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM auth1314 WHERE x<5)
    SELECT * FROM t1 LEFT JOIN auth1314;
--#
SELECT count(*) FROM t7
--#
SELECT name FROM sqlite_master
--#
SELECT name FROM temp.sqlite_master
--#
SELECT name FROM sqlite_temp_master
--#
ATTACH DATABASE 'test.db' AS two
--#
DETACH DATABASE two
--#
INSERT INTO t2 VALUES(11, 2, 33)
--#
INSERT INTO t2 VALUES(7, 8, 9);
--#
SELECT name FROM sqlite_master WHERE type='trigger'
--#
INSERT INTO t2 VALUES(1,2,3);
--#
DROP TABLE tx;
--#
DELETE FROM t2 WHERE a=1 AND b=2 AND c=3;
--#
SELECT name FROM sqlite_master;
--#
ATTACH DATABASE ':memory:' AS test1
--#
DETACH DATABASE test1
--#
SELECT name FROM sqlite_temp_master WHERE type='table'
--#
SELECT name FROM temp.sqlite_master WHERE type='table'
--#
SELECT name FROM sqlite_master WHERE type='table'
--#
CREATE TABLE t3(a PRIMARY KEY, b, c);
--#
CREATE INDEX t3_idx1 ON t3(c COLLATE BINARY);
--#
CREATE INDEX t3_idx2 ON t3(b COLLATE NOCASE);
--#
REINDEX t3_idx1;
--#
REINDEX BINARY;
--#
REINDEX NOCASE;
--#
REINDEX t3;
--#
CREATE TEMP TABLE t3(a PRIMARY KEY, b, c);
--#
REINDEX temp.t3_idx1;
--#
REINDEX temp.t3;
--#
CREATE TABLE t4(a,b,c);
--#
CREATE INDEX t4i1 ON t4(a);
--#
CREATE INDEX t4i2 ON t4(b,a,c);
--#
INSERT INTO t4 VALUES(1,2,3);
--#
SELECT count(*) FROM sqlite_stat1;
--#
CREATE TABLE t5(x)
--#
SELECT sql FROM sqlite_master WHERE name='t5'
--#
SELECT sql FROM temp.sqlite_master WHERE type='t5'
--#
DROP TABLE t5
--#
CREATE TABLE t3(x INTEGER PRIMARY KEY, y, z)
--#
INSERT INTO t3 VALUES(44,55,66)
--#
CREATE TABLE tx(a1,a2,b1,b2,c1,c2);
--#
CREATE TRIGGER r1 AFTER UPDATE ON t2 FOR EACH ROW BEGIN
        INSERT INTO tx VALUES(OLD.a,NEW.a,OLD.b,NEW.b,OLD.c,NEW.c);
      END;
--#
UPDATE t2 SET a=a+1;
--#
DELETE FROM tx;
--#
UPDATE t2 SET a=a+100;
--#
CREATE VIEW v1 AS SELECT a+b AS x FROM t2;
--#
CREATE TABLE v1chng(x1,x2);
--#
CREATE TRIGGER r2 INSTEAD OF UPDATE ON v1 BEGIN
      INSERT INTO v1chng VALUES(OLD.x,NEW.x);
    END;
--#
UPDATE v1 SET x=1 WHERE x=117
--#
CREATE TRIGGER r3 INSTEAD OF DELETE ON v1 BEGIN
      INSERT INTO v1chng VALUES(OLD.x,NULL);
    END;
--#
DELETE FROM v1 WHERE x=117
--#
SELECT count(a) AS cnt FROM t4 ORDER BY cnt
--#
DROP TABLE v1chng;
--#
SELECT name FROM (
        SELECT * FROM sqlite_master UNION ALL SELECT * FROM temp.sqlite_master)
      WHERE type='table'
      ORDER BY name
--#
CREATE TABLE t5 ( x );
--#
CREATE TRIGGER t5_tr1 AFTER INSERT ON t5 BEGIN 
        UPDATE t5 SET x = 1 WHERE NEW.x = 0;
      END;
--#
INSERT INTO t5 (x) values(0)
--#
SELECT * FROM t5
--#
CREATE TABLE t6(a,b,c,d,e,f,g,h);
--#
INSERT INTO t6 VALUES(1,2,3,4,5,6,7,8);
--#
UPDATE t6 SET rowID=rowID+100
--#
SELECT rowid, * FROM t6
--#
SELECT a, c FROM v7
--#
SELECT a, c FROM t7
--#
SELECT a, c FROM t7 AS v7
--#
SELECT t6.a FROM t6, t7
--#
CREATE TABLE t1(a,b,c)
--#
SELECT x;
--#
CREATE TEMP TABLE t1(a,b,c)
--#
CREATE TABLE t2(a,b,c)
--#
DROP TABLE t2
--#
INSERT INTO t2 VALUES(1,2,3)
--#
SELECT * FROM two.t2
--#
SELECT * FROM t2 WHERE b=2
--#
SELECT * FROM t2 WHERE b IS NULL
--#
SELECT a,c FROM t2 WHERE b IS NULL
--#
UPDATE t2 SET a=11
--#
UPDATE t2 SET b=22, c=33
--#
DELETE FROM t2 WHERE a=11
--#
CREATE VIEW v1 AS SELECT a+1,b+1 FROM t2
--#
CREATE TEMPORARY VIEW v1 AS SELECT a+1,b+1 FROM t2
--#
CREATE VIEW v2 AS SELECT a+1,b+1 FROM t2;
--#
DROP VIEW v2
--#
CREATE TEMP VIEW v1 AS SELECT a+1,b+1 FROM t1;
--#
DROP VIEW v1
--#
CREATE TRIGGER r2 DELETE on t2 BEGIN
        SELECT NULL;
    END;
--#
CREATE TABLE tx(id);
--#
CREATE TRIGGER r2 AFTER INSERT ON t2 BEGIN
       INSERT INTO tx VALUES(NEW.rowid);
    END;
--#
CREATE TRIGGER r1 DELETE on t1 BEGIN
        SELECT NULL;
    END;
--#
DROP TRIGGER r2
--#
DROP TRIGGER r1
--#
CREATE INDEX i2 ON t2(a)
--#
CREATE INDEX i2 ON t2(b)
--#
CREATE INDEX i1 ON t1(a)
--#
CREATE INDEX i1 ON t1(b)
--#
CREATE INDEX i1 ON t1(c)
--#
DROP INDEX i2
--#
DROP INDEX i1
--#
PRAGMA full_column_names=on
--#
PRAGMA full_column_names=OFF
--#
BEGIN; INSERT INTO t2 VALUES(44,55,66); COMMIT
--#
ATTACH DATABASE ':memory:' AS test1;
--#
DETACH DATABASE test1;
--#
ALTER TABLE t1 RENAME TO t1x
--#
ALTER TABLE t1x RENAME TO t1
--#
ALTER TABLE t2 RENAME TO t2x
--#
ALTER TABLE t2x RENAME TO t2
--#
ALTER TABLE t5 ADD COLUMN new_col_1;
--#
ALTER TABLE t5 ADD COLUMN new_col_2;
--#
ALTER TABLE t5 ADD COLUMN new_col_3
--#
ALTER TABLE t1 RENAME COLUMN b TO bcdefg;
--#
ALTER TABLE t1 RENAME COLUMN bcdefg TO b;
--#
SELECT * FROM pragma_table_list WHERE name='xyzzy';
--#
SELECT * FROM t3
--#
SELECT y,z FROM t3
--#
SELECT ROWID,y,z FROM t3
--#
SELECT OID,y,z FROM t3
--#
SELECT rowid,y,z FROM t3
--#
SELECT ROWID,b,c FROM t2
--#
SELECT * FROM t2, t3
--#
ATTACH ':memory:' as di205;
--#
CREATE TABLE di205.t1(x);
--#
CREATE INDEX di205.t1x ON t1(x);
--#
DETACH di205;
--#
DETACH test1
--#
ATTACH ':mem' || 'ory:' AS test1
--#
INSERT INTO t1 VALUES(1,2),(3,4),(5,6);
--#
SELECT sql FROM temp.sqlite_master
--#
SELECT sql FROM main.sqlite_master
--#
SELECT max(a,b,c) FROM t1
--#
SELECT min(a,b,c) FROM t1
--#
SELECT coalesce(min(a,b,c),999) FROM t1
--#
SELECT coalesce(a,b,c) FROM t1
--#
CREATE VIEW v2 AS SELECT x+y AS a, y+z AS b from t2;
--#
SELECT a, b FROM v2;
--#
SELECT b, a FROM v2;
--#
CREATE TEMPORARY TABLE TempTable (
        key TEXT NOT NULL ON CONFLICT FAIL UNIQUE ON CONFLICT REPLACE,
        value TEXT NOT NULL ON CONFLICT FAIL);
--#
ALTER TABLE TempTable RENAME TO DoNotRead;
--#
SELECT name FROM temp.sqlite_master;
--#
SELECT (flgs & 0x0100)!=0 FROM pragma_stats WHERE tbl='t1' AND idx IS NULL;
--#
SELECT * FROM t1 WHERE a=55;
--#
SELECT * FROM t1 WHERE a IN (55,199,299);
--#
SELECT * FROM t1 WHERE (b,c)=(45,45);
--#
SELECT * FROM t1 WHERE d=45;
--#
SELECT * FROM t1 WHERE d=45 AND a=45;
--#
SELECT * FROM t1 WHERE d=45 AND a IN (45,46);
--#
SELECT * FROM t1 WHERE b=45;
--#
DELETE FROM sqlite_sequence;
--#
CREATE TABLE t10a(a INTEGER PRIMARY KEY AUTOINCREMENT, b UNIQUE);
--#
INSERT INTO t10a VALUES(888,9999);
--#
CREATE TABLE t10b(x INTEGER PRIMARY KEY AUTOINCREMENT, y UNIQUE);
--#
INSERT INTO t10b SELECT * FROM t10a;
--#
SELECT * FROM sqlite_sequence;
--#
CREATE TABLE t11(a INTEGER PRIMARY KEY AUTOINCREMENT,b UNIQUE);
--#
INSERT INTO t11(a,b) VALUES(2,3),(5,6),(4,3),(1,2)
    ON CONFLICT(b) DO UPDATE SET a=a+1000;
--#
SELECT seq FROM sqlite_sequence WHERE name='t11';
--#
CREATE TABLE t1(i INTEGER PRIMARY KEY AUTOINCREMENT, j);
--#
CREATE TABLE t2(i INTEGER PRIMARY KEY AUTOINCREMENT, j);
--#
CREATE TABLE t3(i INTEGER PRIMARY KEY AUTOINCREMENT, j);
--#
INSERT INTO t1 VALUES(NULL, 1);
--#
INSERT INTO t2 VALUES(NULL, 2);
--#
INSERT INTO t3 VALUES(NULL, 3);
--#
SELECT name FROM sqlite_sequence;
--#
UPDATE sqlite_sequence SET name=NULL WHERE name='t2';
--#
INSERT INTO t3 VALUES(NULL, 4);
--#
INSERT INTO t3 VALUES(NULL, 5);
--#
SELECT name FROM sqlite_master WHERE type='table';
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY AUTOINCREMENT, y);
--#
SELECT * FROM sqlite_sequence
--#
INSERT INTO t1 VALUES(12,34);
--#
INSERT INTO t1 VALUES(1,23);
--#
INSERT INTO t1 VALUES(123,456);
--#
INSERT INTO t1 VALUES(NULL,567);
--#
DELETE FROM t1 WHERE y=567;
--#
INSERT INTO t1 VALUES(125,456);
--#
INSERT INTO t1 VALUES(-1234567,-1);
--#
INSERT INTO t1 VALUES(234,5678);
--#
INSERT INTO t1 VALUES(NULL,1);
--#
UPDATE sqlite_sequence SET seq=1234 WHERE name='t1';
--#
INSERT INTO t1 VALUES(NULL,2);
--#
UPDATE sqlite_sequence SET seq=NULL WHERE name='t1';
--#
INSERT INTO t1 VALUES(NULL,3);
--#
UPDATE sqlite_sequence SET seq='a-string' WHERE name='t1';
--#
INSERT INTO t1 VALUES(NULL,4);
--#
DELETE FROM sqlite_sequence WHERE name='t1';
--#
INSERT INTO t1 VALUES(NULL,5);
--#
UPDATE sqlite_sequence SET seq='-12345678901234567890'
      WHERE name='t1';
--#
INSERT INTO t1 VALUES(NULL,6);
--#
DELETE FROM t1 WHERE y>=3;
--#
INSERT INTO t1 SELECT NULL, y+2 FROM t1;
--#
CREATE TEMP TABLE t2 AS SELECT y FROM t1;
--#
INSERT INTO t1 SELECT NULL, y+4 FROM t2;
--#
INSERT INTO t1 SELECT NULL, y FROM t2;
--#
CREATE TABLE t2(d, e INTEGER PRIMARY KEY AUTOINCREMENT, f);
--#
INSERT INTO t2(d) VALUES(1);
--#
INSERT INTO t2(d) VALUES(2);
--#
INSERT INTO t1(x) VALUES(10000);
--#
CREATE TABLE t3(g INTEGER PRIMARY KEY AUTOINCREMENT, h);
--#
INSERT INTO t3(h) VALUES(1);
--#
INSERT INTO t2(d,e) VALUES(3,100);
--#
SELECT name FROM sqlite_sequence
--#
SELECT 1, name FROM sqlite_master WHERE type='table';
--#
SELECT 2, name FROM temp.sqlite_master WHERE type='table';
--#
CREATE TEMP TABLE t3(a INTEGER PRIMARY KEY AUTOINCREMENT, b);
--#
SELECT 2, name FROM sqlite_temp_master WHERE type='table';
--#
SELECT 1, * FROM main.sqlite_sequence;
--#
SELECT 2, * FROM temp.sqlite_sequence;
--#
INSERT INTO t1 VALUES(10,1);
--#
INSERT INTO t3 VALUES(20,2);
--#
INSERT INTO t3 VALUES(NULL,4);
--#
SELECT * FROM t1 UNION ALL SELECT * FROM t3;
--#
INSERT INTO t1 SELECT * FROM t3;
--#
INSERT INTO t3 SELECT x+100, y  FROM t1;
--#
CREATE TEMP TABLE t2(p INTEGER PRIMARY KEY AUTOINCREMENT, q);
--#
CREATE TABLE t4(m INTEGER PRIMARY KEY AUTOINCREMENT, n);
--#
CREATE TABLE t5(o, p INTEGER PRIMARY KEY AUTOINCREMENT);
--#
ATTACH 'test2.db' as aux;
--#
SELECT 3, * FROM aux.sqlite_sequence;
--#
INSERT INTO t4 VALUES(NULL,1);
--#
INSERT INTO t5 VALUES(100,200);
--#
CREATE TABLE t6(v INTEGER PRIMARY KEY AUTOINCREMENT, w);
--#
INSERT INTO t6 VALUES(2147483647,1);
--#
SELECT seq FROM main.sqlite_sequence WHERE name='t6';
--#
INSERT INTO t6 VALUES(9223372036854775807,1);
--#
CREATE TABLE t7(x INTEGER, y REAL, PRIMARY KEY(x AUTOINCREMENT));
--#
INSERT INTO t7(y) VALUES(123);
--#
INSERT INTO t7(y) VALUES(234);
--#
DELETE FROM t7;
--#
INSERT INTO t7(y) VALUES(345);
--#
SELECT * FROM t7;
--#
INSERT INTO t1 VALUES(NULL);
--#
CREATE INDEX seqidx ON sqlite_sequence(name)
--#
DROP TABLE sqlite_sequence
--#
INSERT INTO t6 VALUES(NULL,1);
--#
CREATE TABLE t8(x TEXT PRIMARY KEY AUTOINCREMENT);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY AUTOINCREMENT, y);
--#
INSERT INTO t2 VALUES(NULL, 1);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY AUTOINCREMENT, b);
--#
INSERT INTO t3 SELECT * FROM t2 WHERE y>1;
--#
SELECT * FROM sqlite_sequence WHERE name='t3';
--#
CREATE TABLE t3928(a INTEGER PRIMARY KEY AUTOINCREMENT, b);
--#
CREATE TRIGGER t3928r1 BEFORE INSERT ON t3928 BEGIN
        INSERT INTO t3928(b) VALUES('before1');
        INSERT INTO t3928(b) VALUES('before2');
      END;
--#
CREATE TRIGGER t3928r2 AFTER INSERT ON t3928 BEGIN
        INSERT INTO t3928(b) VALUES('after1');
        INSERT INTO t3928(b) VALUES('after2');
      END;
--#
INSERT INTO t3928(b) VALUES('test');
--#
SELECT * FROM t3928 ORDER BY a;
--#
SELECT * FROM sqlite_sequence WHERE name='t3928'
--#
DROP TRIGGER t3928r1;
--#
DROP TRIGGER t3928r2;
--#
CREATE TRIGGER t3928r3 BEFORE UPDATE ON t3928 
        WHEN typeof(new.b)=='integer' BEGIN
           INSERT INTO t3928(b) VALUES('before-int-' || new.b);
      END;
--#
CREATE TRIGGER t3928r4 AFTER UPDATE ON t3928 
        WHEN typeof(new.b)=='integer' BEGIN
           INSERT INTO t3928(b) VALUES('after-int-' || new.b);
      END;
--#
DELETE FROM t3928 WHERE a!=1;
--#
UPDATE t3928 SET b=456 WHERE a=1;
--#
CREATE TABLE t3928b(x);
--#
INSERT INTO t3928b VALUES(100);
--#
INSERT INTO t3928b VALUES(200);
--#
INSERT INTO t3928b VALUES(300);
--#
DELETE FROM t3928;
--#
CREATE TABLE t3928c(y INTEGER PRIMARY KEY AUTOINCREMENT, z);
--#
CREATE TRIGGER t3928br1 BEFORE DELETE ON t3928b BEGIN
        INSERT INTO t3928(b) VALUES('before-del-'||old.x);
        INSERT INTO t3928c(z) VALUES('before-del-'||old.x);
      END;
--#
CREATE TRIGGER t3928br2 AFTER DELETE ON t3928b BEGIN
        INSERT INTO t3928(b) VALUES('after-del-'||old.x);
        INSERT INTO t3928c(z) VALUES('after-del-'||old.x);
      END;
--#
DELETE FROM t3928b;
--#
SELECT * FROM t3928c ORDER BY y;
--#
SELECT * FROM sqlite_sequence WHERE name LIKE 't3928%' ORDER BY name;
--#
CREATE TABLE ta69637_1(x INTEGER PRIMARY KEY AUTOINCREMENT, y);
--#
CREATE TABLE ta69637_2(z);
--#
CREATE TRIGGER ra69637_1 AFTER INSERT ON ta69637_2 BEGIN
        INSERT INTO ta69637_1(y) VALUES(new.z+1);
      END;
--#
INSERT INTO ta69637_2 VALUES(123);
--#
SELECT * FROM ta69637_1;
--#
CREATE VIEW va69637_2 AS SELECT * FROM ta69637_2;
--#
CREATE TRIGGER ra69637_2 INSTEAD OF INSERT ON va69637_2 BEGIN
        INSERT INTO ta69637_1(y) VALUES(new.z+10000);
      END;
--#
INSERT INTO va69637_2 VALUES(123);
--#
CREATE TABLE fake_sequence(name TEXT PRIMARY KEY,seq) WITHOUT ROWID;
--#
UPDATE sqlite_master SET
     sql=replace(sql,'fake_','sqlite_'),
     name='sqlite_sequence',
     tbl_name='sqlite_sequence'
     WHERE name='fake_sequence';
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY AUTOINCREMENT, b TEXT);
--#
INSERT INTO t1(b) VALUES('one');
--#
UPDATE sqlite_master SET
     sql=replace(sql,'sqlite_','x_'),
     name='x_sequence',
     tbl_name='x_sequence'
    WHERE name='sqlite_sequence';
--#
INSERT INTO t1(b) VALUES('two');
--#
UPDATE sqlite_master SET
     sql='CREATE VIRTUAL TABLE sqlite_sequence USING sqlite_dbpage'
    WHERE name='sqlite_sequence';
--#
CREATE TABLE fake(name TEXT PRIMARY KEY,seq) WITHOUT ROWID;
--#
UPDATE sqlite_master SET
       sql='CREATE TABLE sqlite_sequence(x)'
      WHERE name='sqlite_sequence';
--#
UPDATE sqlite_master SET
       sql='CREATE TABLE sqlite_sequence(x,y INTEGER PRIMARY KEY)'
      WHERE name='sqlite_sequence';
--#
INSERT INTO t1(b) VALUES('two'),('three'),('four');
--#
INSERT INTO t1(b) VALUES('five');
--#
UPDATE sqlite_master SET
       sql='CREATE TABLE sqlite_sequence(y INTEGER PRIMARY KEY,x)'
      WHERE name='sqlite_sequence';
--#
UPDATE sqlite_stat1 SET stat='10000' WHERE tbl='t2';
--#
EXPLAIN QUERY PLAN
  SELECT b, d FROM t1 CROSS JOIN t2 ON (c=a);
--#
CREATE TABLE t501(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE t502(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO sqlite_stat1(tbl,idx,stat) VALUES('t501',null,'1000000');
--#
INSERT INTO sqlite_stat1(tbl,idx,stat) VALUES('t502',null,'1000');
--#
CREATE TABLE flock_owner(
    owner_rec_id INTEGER CONSTRAINT flock_owner_key PRIMARY KEY,
    flock_no VARCHAR(6) NOT NULL REFERENCES flock (flock_no),
    owner_person_id INTEGER NOT NULL REFERENCES person (person_id),
    owner_change_date TEXT, last_changed TEXT NOT NULL,
    CONSTRAINT fo_owner_date UNIQUE (flock_no, owner_change_date)
  );
--#
CREATE TABLE sheep (
    Sheep_No char(7) NOT NULL,
    Date_of_Birth char(8),
    Sort_DoB text,
    Flock_Book_Vol char(2),
    Breeder_No char(6),
    Breeder_Person integer,
    Originating_Flock char(6),
    Registering_Flock char(6),
    Tag_Prefix char(9),
    Tag_No char(15),
    Sort_Tag_No integer,
    Breeders_Temp_Tag char(15),
    Sex char(1),
    Sheep_Name char(32),
    Sire_No char(7),
    Dam_No char(7),
    Register_Code char(1),
    Colour char(48),
    Colour_Code char(2),
    Pattern_Code char(8),
    Horns char(1),
    Litter_Size char(1),
    Coeff_of_Inbreeding real,
    Date_of_Registration text,
    Date_Last_Changed text,
    UNIQUE(Sheep_No));
--#
CREATE INDEX fo_flock_no_index  
              ON flock_owner (flock_no);
--#
CREATE INDEX fo_owner_change_date_index  
              ON flock_owner (owner_change_date);
--#
CREATE INDEX fo_owner_person_id_index  
              ON flock_owner (owner_person_id);
--#
CREATE INDEX sheep_org_flock_index  
           ON sheep (originating_flock);
--#
CREATE INDEX sheep_reg_flock_index  
           ON sheep (registering_flock);
--#
CREATE TABLE accounts(
    _id INTEGER PRIMARY KEY AUTOINCREMENT,
    account_name TEXT,
    account_type TEXT,
    data_set TEXT
  );
--#
CREATE TABLE data(
    _id INTEGER PRIMARY KEY AUTOINCREMENT,
    package_id INTEGER REFERENCES package(_id),
    mimetype_id INTEGER REFERENCES mimetype(_id) NOT NULL,
    raw_contact_id INTEGER REFERENCES raw_contacts(_id) NOT NULL,
    is_read_only INTEGER NOT NULL DEFAULT 0,
    is_primary INTEGER NOT NULL DEFAULT 0,
    is_super_primary INTEGER NOT NULL DEFAULT 0,
    data_version INTEGER NOT NULL DEFAULT 0,
    data1 TEXT,
    data2 TEXT,
    data3 TEXT,
    data4 TEXT,
    data5 TEXT,
    data6 TEXT,
    data7 TEXT,
    data8 TEXT,
    data9 TEXT,
    data10 TEXT,
    data11 TEXT,
    data12 TEXT,
    data13 TEXT,
    data14 TEXT,
    data15 TEXT,
    data_sync1 TEXT,
    data_sync2 TEXT,
    data_sync3 TEXT,
    data_sync4 TEXT 
  );
--#
CREATE TABLE mimetypes(
    _id INTEGER PRIMARY KEY AUTOINCREMENT,
    mimetype TEXT NOT NULL
  );
--#
CREATE TABLE raw_contacts(
    _id INTEGER PRIMARY KEY AUTOINCREMENT,
    account_id INTEGER REFERENCES accounts(_id),
    sourceid TEXT,
    raw_contact_is_read_only INTEGER NOT NULL DEFAULT 0,
    version INTEGER NOT NULL DEFAULT 1,
    dirty INTEGER NOT NULL DEFAULT 0,
    deleted INTEGER NOT NULL DEFAULT 0,
    contact_id INTEGER REFERENCES contacts(_id),
    aggregation_mode INTEGER NOT NULL DEFAULT 0,
    aggregation_needed INTEGER NOT NULL DEFAULT 1,
    custom_ringtone TEXT,
    send_to_voicemail INTEGER NOT NULL DEFAULT 0,
    times_contacted INTEGER NOT NULL DEFAULT 0,
    last_time_contacted INTEGER,
    starred INTEGER NOT NULL DEFAULT 0,
    display_name TEXT,
    display_name_alt TEXT,
    display_name_source INTEGER NOT NULL DEFAULT 0,
    phonetic_name TEXT,
    phonetic_name_style TEXT,
    sort_key TEXT,
    sort_key_alt TEXT,
    name_verified INTEGER NOT NULL DEFAULT 0,
    sync1 TEXT,
    sync2 TEXT,
    sync3 TEXT,
    sync4 TEXT,
    sync_uid TEXT,
    sync_version INTEGER NOT NULL DEFAULT 1,
    has_calendar_event INTEGER NOT NULL DEFAULT 0,
    modified_time INTEGER,
    is_restricted INTEGER DEFAULT 0,
    yp_source TEXT,
    method_selected INTEGER DEFAULT 0,
    custom_vibration_type INTEGER DEFAULT 0,
    custom_ringtone_path TEXT,
    message_notification TEXT,
    message_notification_path TEXT
  );
--#
CREATE INDEX data_mimetype_data1_index ON data (mimetype_id,data1);
--#
CREATE INDEX data_raw_contact_id ON data (raw_contact_id);
--#
CREATE UNIQUE INDEX mime_type ON mimetypes (mimetype);
--#
CREATE INDEX raw_contact_sort_key1_index ON raw_contacts (sort_key);
--#
CREATE INDEX raw_contact_sort_key2_index ON raw_contacts (sort_key_alt);
--#
CREATE INDEX raw_contacts_contact_id_index ON raw_contacts (contact_id);
--#
CREATE INDEX raw_contacts_source_id_account_id_index
      ON raw_contacts (sourceid, account_id);
--#
INSERT INTO sqlite_stat1
     VALUES('raw_contacts','raw_contact_sort_key2_index','1600 4');
--#
INSERT INTO sqlite_stat1
     VALUES('raw_contacts','raw_contact_sort_key1_index','1600 4');
--#
INSERT INTO sqlite_stat1
     VALUES('raw_contacts','raw_contacts_source_id_account_id_index',
            '1600 1600 1600');
--#
INSERT INTO sqlite_stat1
     VALUES('raw_contacts','raw_contacts_contact_id_index','1600 1');
--#
INSERT INTO sqlite_stat1 VALUES('mimetypes','mime_type','12 1');
--#
INSERT INTO sqlite_stat1
     VALUES('data','data_mimetype_data1_index','9819 2455 3');
--#
INSERT INTO sqlite_stat1 VALUES('data','data_raw_contact_id','9819 7');
--#
INSERT INTO sqlite_stat1 VALUES('accounts',NULL,'1');
--#
DROP TABLE IF EXISTS sqlite_stat3;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM 
        data JOIN mimetypes ON (data.mimetype_id=mimetypes._id) 
             JOIN raw_contacts ON (data.raw_contact_id=raw_contacts._id) 
             JOIN accounts ON (raw_contacts.account_id=accounts._id)
   WHERE mimetype_id=10 AND data14 IS NOT NULL;
--#
EXPLAIN QUERY PLAN
  SELECT * FROM 
        data JOIN mimetypes ON (data.mimetype_id=mimetypes._id) 
             JOIN raw_contacts ON (data.raw_contact_id=raw_contacts._id) 
             JOIN accounts ON (raw_contacts.account_id=accounts._id)
   WHERE mimetypes._id=10 AND data14 IS NOT NULL;
--#
CREATE TABLE messages (ROWID INTEGER PRIMARY KEY AUTOINCREMENT, message_id, document_id BLOB, in_reply_to, remote_id INTEGER, sender INTEGER, subject_prefix, subject INTEGER, date_sent INTEGER, date_received INTEGER, date_created INTEGER, date_last_viewed INTEGER, mailbox INTEGER, remote_mailbox INTEGER, original_mailbox INTEGER, flags INTEGER, read, flagged, size INTEGER, color, encoding, type INTEGER, pad, conversation_id INTEGER DEFAULT -1, snippet TEXT DEFAULT NULL, fuzzy_ancestor INTEGER DEFAULT NULL, automated_conversation INTEGER DEFAULT 0, root_status INTEGER DEFAULT -1, conversation_position INTEGER DEFAULT -1);
--#
CREATE INDEX date_index ON messages(date_received);
--#
CREATE INDEX date_last_viewed_index ON messages(date_last_viewed);
--#
CREATE INDEX date_created_index ON messages(date_created);
--#
CREATE INDEX message_message_id_mailbox_index ON messages(message_id, mailbox);
--#
CREATE INDEX message_document_id_index ON messages(document_id);
--#
CREATE INDEX message_read_index ON messages(read);
--#
CREATE INDEX message_flagged_index ON messages(flagged);
--#
CREATE INDEX message_mailbox_index ON messages(mailbox, date_received);
--#
CREATE INDEX message_remote_mailbox_index ON messages(remote_mailbox, remote_id);
--#
CREATE INDEX message_type_index ON messages(type);
--#
CREATE INDEX message_conversation_id_conversation_position_index ON messages(conversation_id, conversation_position);
--#
CREATE INDEX message_fuzzy_ancestor_index ON messages(fuzzy_ancestor);
--#
CREATE INDEX message_subject_fuzzy_ancestor_index ON messages(subject, fuzzy_ancestor);
--#
CREATE INDEX message_sender_subject_automated_conversation_index ON messages(sender, subject, automated_conversation);
--#
CREATE INDEX message_sender_index ON messages(sender);
--#
CREATE INDEX message_root_status ON messages(root_status);
--#
CREATE TABLE subjects (ROWID INTEGER PRIMARY KEY, subject COLLATE RTRIM, normalized_subject COLLATE RTRIM);
--#
CREATE INDEX subject_subject_index ON subjects(subject);
--#
CREATE INDEX subject_normalized_subject_index ON subjects(normalized_subject);
--#
CREATE TABLE addresses (ROWID INTEGER PRIMARY KEY, address COLLATE NOCASE, comment, UNIQUE(address, comment));
--#
CREATE INDEX addresses_address_index ON addresses(address);
--#
CREATE TABLE mailboxes (ROWID INTEGER PRIMARY KEY, url UNIQUE, total_count INTEGER DEFAULT 0, unread_count INTEGER DEFAULT 0, unseen_count INTEGER DEFAULT 0, deleted_count INTEGER DEFAULT 0, unread_count_adjusted_for_duplicates INTEGER DEFAULT 0, change_identifier, source INTEGER, alleged_change_identifier);
--#
CREATE INDEX mailboxes_source_index ON mailboxes(source);
--#
CREATE TABLE labels (ROWID INTEGER PRIMARY KEY, message_id INTEGER NOT NULL, mailbox_id INTEGER NOT NULL, UNIQUE(message_id, mailbox_id));
--#
CREATE INDEX labels_message_id_mailbox_id_index ON labels(message_id, mailbox_id);
--#
CREATE INDEX labels_mailbox_id_index ON labels(mailbox_id);
--#
explain query plan
  SELECT messages.ROWID,
         messages.message_id,
         messages.remote_id,
         messages.date_received,
         messages.date_sent,
         messages.flags,
         messages.size,
         messages.color,
         messages.date_last_viewed,
         messages.subject_prefix,
         subjects.subject,
         sender.comment,
         sender.address,
         NULL,
         messages.mailbox,
         messages.original_mailbox,
         NULL,
         NULL,
         messages.type,
         messages.document_id,
         sender,
         NULL,
         messages.conversation_id,
         messages.conversation_position,
         agglabels.labels
   FROM mailboxes AS mailbox
        JOIN messages ON mailbox.ROWID = messages.mailbox
        LEFT OUTER JOIN subjects ON messages.subject = subjects.ROWID
        LEFT OUTER JOIN addresses AS sender ON messages.sender = sender.ROWID
        LEFT OUTER JOIN (
               SELECT message_id, group_concat(mailbox_id) as labels
               FROM labels GROUP BY message_id
             ) AS agglabels ON messages.ROWID = agglabels.message_id
  WHERE (mailbox.url = 'imap://email.app@imap.gmail.com/%5BGmail%5D/All%20Mail')
    AND (messages.ROWID IN (
            SELECT labels.message_id
              FROM labels JOIN mailboxes ON labels.mailbox_id = mailboxes.ROWID
             WHERE mailboxes.url = 'imap://email.app@imap.gmail.com/INBOX'))
    AND messages.mailbox in (6,12,18,24,30,36,42,1,7,13,19,25,31,37,43,2,8,
                             14,20,26,32,38,3,9,15,21,27,33,39,4,10,16,22,28,
                             34,40,5,11,17,23,35,41)
   ORDER BY date_received DESC;
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y, z);
--#
CREATE VIEW agg2 AS SELECT a, sum(b) AS m FROM t2 GROUP BY a;
--#
EXPLAIN QUERY PLAN
  SELECT t1.z, agg2.m
    FROM t1 JOIN agg2 ON t1.y=agg2.m
   WHERE t1.x IN (1,2,3);
--#
CREATE TABLE t920(x);
--#
INSERT INTO t920 VALUES(3),(4),(5);
--#
SELECT * FROM t920,(SELECT 0 FROM t920),(VALUES(9)) WHERE 5 IN (x);
--#
CREATE TABLE t11(w);
--#
CREATE TABLE t12(y);
--#
INSERT INTO t11 VALUES(NULL);
--#
INSERT INTO t12 VALUES('notnull');
--#
SELECT count(*) FROM t11 LEFT JOIN t12 WHERE t12.y IS t11.w;
--#
CREATE TABLE t1(a INT, b INT);
--#
CREATE TABLE t2(c INT, d INT);
--#
CREATE TABLE t3(e TEXT, f TEXT);
--#
INSERT INTO t2 VALUES(1, 2);
--#
INSERT INTO t3 VALUES('abc', 'def');
--#
SELECT * FROM t1, t2 LEFT JOIN t3 ON (t2.d=1) WHERE t2.c = +t1.a;
--#
SELECT * FROM t1 LEFT JOIN t2 ON (t2.c=+t1.a) LEFT JOIN t3 ON (t2.d IS NULL);
--#
CREATE TABLE t1(a INT, b INT, x INT, PRIMARY KEY(a,b)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(1,2,90),(1,3,91),(1,4,92);
--#
CREATE TABLE t2a(c INTEGER PRIMARY KEY, i1 INT);
--#
CREATE TABLE t2b(i1 INTEGER PRIMARY KEY, d INT);
--#
CREATE VIEW t2(c,d) AS SELECT c, d FROM t2a NATURAL JOIN t2b;
--#
INSERT INTO t2a VALUES(3,93),(4,94),(5,95),(6,96),(7,97);
--#
INSERT INTO t2b VALUES(91,11),(92,22),(93,33),(94,44),(95,55);
--#
CREATE TABLE dual(dummy TEXT);
--#
INSERT INTO dual(dummy) VALUES('x');
--#
SELECT t1.*, t2.* FROM t2 LEFT OUTER JOIN t1 ON b=c ORDER BY +b;
--#
EXPLAIN QUERY PLAN
  SELECT t1.*, t2.* FROM t2 LEFT OUTER JOIN t1 ON b=c ORDER BY +b;
--#
INSERT INTO t1 VALUES(1,11);
--#
INSERT INTO t1 VALUES(2,22);
--#
INSERT INTO t1 SELECT a+2, b+22 FROM t1;
--#
INSERT INTO t1 SELECT a+4, b+44 FROM t1;
--#
INSERT INTO t2 SELECT a, 900+b FROM t1;
--#
SELECT b, d FROM t1 JOIN t2 ON a=c ORDER BY b;
--#
SELECT b, (SELECT d FROM t2 WHERE c=a) FROM t1;
--#
UPDATE sqlite_stat1 SET stat='10000' WHERE tbl='t1';
--#
-- Table t2 actually contains 8 rows.
    UPDATE sqlite_stat1 SET stat='16' WHERE tbl='t2';
--#
SELECT b, d FROM t1 CROSS JOIN t2 ON (c=a)
--#
UPDATE t2 SET d=d+1
--#
SELECT d FROM t2 ORDER BY d
--#
INSERT INTO t4 VALUES(1,2);
--#
INSERT INTO t4 VALUES(2,3);
--#
SELECT count(*) FROM t4;
--#
SELECT count(*)
      FROM t4 AS x1
      JOIN t4 AS x2 ON x2.a=x1.b
      JOIN t4 AS x3 ON x3.a=x2.b
      JOIN t4 AS x4 ON x4.a=x3.b
      JOIN t4 AS x5 ON x5.a=x4.b
      JOIN t4 AS x6 ON x6.a=x5.b
      JOIN t4 AS x7 ON x7.a=x6.b
      JOIN t4 AS x8 ON x8.a=x7.b
      JOIN t4 AS x9 ON x9.a=x8.b
      JOIN t4 AS x10 ON x10.a=x9.b;
--#
CREATE TABLE t1(
    t1_id largeint,
    did char(9),
    ptime largeint,
    exbyte char(4),
    pe_id int,
    field_id int,
    mass float,
    param10 float,
    param11 float,
    exmass float,
    deviation float,
    trange float,
    vstatus int,
    commit_status int,
    formula char(329),
    tier int DEFAULT 2,
    ssid int DEFAULT 0,
    last_operation largeint DEFAULT 0,
    admin_uuid int DEFAULT 0,
    previous_value float,
    job_id largeint,
    last_t1 largeint DEFAULT 0,
    data_t1 int,
    previous_date largeint DEFAULT 0,
    flg8 int DEFAULT 1,
    failed_fields char(100)
  );
--#
CREATE INDEX t1x0 on t1 (t1_id);
--#
CREATE INDEX t1x1 on t1 (ptime, vstatus);
--#
CREATE INDEX t1x2 on t1 (did, ssid, ptime, vstatus, exbyte, t1_id);
--#
CREATE INDEX t1x3 on t1 (job_id);
--#
CREATE TABLE t2(
    did char(9),
    client_did char(30),
    description char(49),
    uid int,
    tzid int,
    privilege int,
    param2 int,
    type char(30),
    subtype char(32),
    dparam1 char(7) DEFAULT '',
    param5 char(3) DEFAULT '',
    notional float DEFAULT 0.000000,
    create_time largeint,
    sample_time largeint DEFAULT 0,
    param6 largeint,
    frequency int,
    expiration largeint,
    uw_status int,
    next_sample largeint,
    last_sample largeint,
    reserve1 char(29) DEFAULT '',
    reserve2 char(29) DEFAULT '',
    reserve3 char(29) DEFAULT '',
    bxcdr char(19) DEFAULT 'XY',
    ssid int DEFAULT 1,
    last_t1_id largeint,
    reserve4 char(29) DEFAULT '',
    reserve5 char(29) DEFAULT '',
    param12 int DEFAULT 0,
    long_did char(100) DEFAULT '',
    gr_code int DEFAULT 0,
    drx char(100) DEFAULT '',
    parent_id char(9) DEFAULT '',
    param13 int DEFAULT 0,
    position float DEFAULT 1.000000,
    client_did3 char(100) DEFAULT '',
    client_did4 char(100) DEFAULT '',
    dlib_id char(9) DEFAULT ''
  );
--#
CREATE INDEX t2x0 on t2 (did);
--#
CREATE INDEX t2x1 on t2 (client_did);
--#
CREATE INDEX t2x2 on t2 (long_did);
--#
CREATE INDEX t2x3 on t2 (uid);
--#
CREATE INDEX t2x4 on t2 (param2);
--#
CREATE INDEX t2x5 on t2 (type);
--#
CREATE INDEX t2x6 on t2 (subtype);
--#
CREATE INDEX t2x7 on t2 (last_sample);
--#
CREATE INDEX t2x8 on t2 (param6);
--#
CREATE INDEX t2x9 on t2 (frequency);
--#
CREATE INDEX t2x10 on t2 (privilege);
--#
CREATE INDEX t2x11 on t2 (sample_time);
--#
CREATE INDEX t2x12 on t2 (notional);
--#
CREATE INDEX t2x13 on t2 (tzid);
--#
CREATE INDEX t2x14 on t2 (gr_code);
--#
CREATE INDEX t2x15 on t2 (parent_id);
--#
CREATE TABLE t3(
    uid int,
    param3 int,
    uuid int,
    acc_id int,
    cust_num int,
    numerix_id int,
    pfy char(29),
    param4 char(29),
    param15 int DEFAULT 0,
    flg7 int DEFAULT 0,
    param21 int DEFAULT 0,
    bxcdr char(2) DEFAULT 'PC',
    c31 int DEFAULT 0,
    c33 int DEFAULT 0,
    c35 int DEFAULT 0,
    c37 int,
    mgr_uuid int,
    back_up_uuid int,
    priv_mars int DEFAULT 0,
    is_qc int DEFAULT 0,
    c41 int DEFAULT 0,
    deleted int DEFAULT 0,
    c47 int DEFAULT 1
  );
--#
CREATE INDEX t3x0 on t3 (uid);
--#
CREATE INDEX t3x1 on t3 (param3);
--#
CREATE INDEX t3x2 on t3 (uuid);
--#
CREATE INDEX t3x3 on t3 (acc_id);
--#
CREATE INDEX t3x4 on t3 (param4);
--#
CREATE INDEX t3x5 on t3 (pfy);
--#
CREATE INDEX t3x6 on t3 (is_qc);
--#
SELECT count(*) FROM sqlite_master;
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1x3','10747267 260');
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1x2','10747267 121 113 2 2 2 1');
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1x1','10747267 50 40');
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1x0','10747267 1');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x15','39667 253');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x14','39667 19834');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x13','39667 13223');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x12','39667 7');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x11','39667 17');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x10','39667 19834');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x9','39667 7934');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x8','39667 11');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x7','39667 5');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x6','39667 242');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x5','39667 1984');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x4','39667 4408');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x3','39667 81');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x2','39667 551');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x1','39667 2');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2x0','39667 1');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x6','569 285');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x5','569 2');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x4','569 2');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x3','569 5');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x2','569 3');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x1','569 6');
--#
INSERT INTO sqlite_stat1 VALUES('t3','t3x0','569 1');
--#
EXPLAIN QUERY PLAN
  SELECT
     t1_id,
     t1.did,
     param2,
     param3,
     t1.ptime,
     t1.trange,
     t1.exmass,
     t1.mass,
     t1.vstatus,
     type,
     subtype,
     t1.deviation,
     t1.formula,
     dparam1,
     reserve1,
     reserve2,
     param4,
     t1.last_operation,
     t1.admin_uuid,
     t1.previous_value,
     t1.job_id,
     client_did, 
     t1.last_t1,
     t1.data_t1,
     t1.previous_date,
     param5,
     param6,
     mgr_uuid
  FROM
     t1,
     t2,
     t3
  WHERE
     t1.ptime > 1393520400
     AND param3<>9001
     AND t3.flg7 = 1
     AND t1.did = t2.did
     AND t2.uid = t3.uid
  ORDER BY t1.ptime desc LIMIT 500;
--#
CREATE TABLE t1(a,b,x);
--#
CREATE TABLE t2(c,d,y);
--#
CREATE INDEX t2d ON t2(d);
--#
INSERT INTO sqlite_stat1 VALUES('t1','t1b','10000 500');
--#
INSERT INTO sqlite_stat1 VALUES('t2','t2d','10000 500');
--#
EXPLAIN QUERY PLAN SELECT * FROM t1, t2 WHERE d=b;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1, t2 WHERE d>b AND x=y;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1, t2 WHERE d<b AND x=y;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1, t2 WHERE d IS NULL AND x=y;
--#
EXPLAIN QUERY PLAN SELECT * FROM t1, t2 WHERE d IN (5,b) AND x=y;
--#
CREATE TABLE v(b, d, e);
--#
CREATE TABLE u(a, b, c);
--#
INSERT INTO "sqlite_stat1" VALUES('u','uab','40000 400 1');
--#
INSERT INTO "sqlite_stat1" VALUES('v','vbde','40000 400 1 1');
--#
INSERT INTO "sqlite_stat1" VALUES('v','ve','40000 21');
--#
CREATE INDEX uab on u(a, b);
--#
CREATE INDEX ve on v(e);
--#
CREATE INDEX vbde on v(b,d,e);
--#
DROP TABLE IF EXISTS sqlite_stat4;
--#
CREATE TABLE t1(id INTEGER PRIMARY KEY);
--#
CREATE TABLE t2(cid INT, pid INT, rx INT, PRIMARY KEY(cid, pid, rx));
--#
CREATE INDEX x1 ON t2(pid, rx);
--#
REPLACE INTO sqlite_stat1(tbl, idx, stat) VALUES
    ('t2', 'x1', '500000 250 250'),
    ('t2','sqlite_autoindex_t2_1','500000 1 1 1');
--#
INSERT INTO t1 VALUES(123,'abc'),(234,'def'),(234,'ghi'),(345,'jkl');
--#
INSERT INTO t2 VALUES(987,'zyx'),(654,'wvu'),(987,'rqp');
--#
SELECT *, '|' FROM t1, t2 WHERE a=234 AND x=987 ORDER BY +b;
--#
SELECT *, '|' FROM t1, t2 WHERE a=234 AND x=555;
--#
SELECT *, '|' FROM t1 LEFT JOIN t2 ON a=234 AND x=555;
--#
SELECT t1.*, t2.*, '|' FROM t2 RIGHT JOIN t1 ON a=234 AND x=555;
--#
SELECT *, '|' FROM t1 LEFT JOIN t2 ON x=555 WHERE a=234;
--#
SELECT t1.*, t2.*, '|' FROM t2 RIGHT JOIN t1 ON x=555 WHERE a=234;
--#
SELECT *, '|' FROM t1 LEFT JOIN t2 WHERE a=234 AND x=555;
--#
SELECT t1.*, t2.*, '|' FROM t2 RIGHT JOIN t1 WHERE a=234 AND x=555;
--#
INSERT INTO t3 VALUES(123,654),(555,444),(234,987);
--#
SELECT (SELECT count(*) FROM t1, t2 WHERE a=e AND x=f), e, f, '|'
    FROM t3
   ORDER BY rowid;
--#
CREATE TABLE A(Name text);
--#
CREATE TABLE Items(ItemName text , Name text);
--#
INSERT INTO Items VALUES('Item1','Parent');
--#
INSERT INTO Items VALUES('Item2','Parent');
--#
CREATE TABLE B(Name text);
--#
SELECT Items.ItemName
    FROM Items
      LEFT JOIN A ON (A.Name = Items.ItemName and Items.ItemName = 'dummy')
      LEFT JOIN B ON (B.Name = Items.ItemName)
    WHERE Items.Name = 'Parent'
    ORDER BY Items.ItemName;
--#
SELECT Items.ItemName
    FROM A
      RIGHT JOIN Items ON (A.Name = Items.ItemName and Items.ItemName = 'dummy')
      LEFT JOIN B ON (B.Name = Items.ItemName)
    WHERE Items.Name = 'Parent'
    ORDER BY Items.ItemName;
--#
CREATE INDEX Items_x1 ON Items(ItemName,Name) WHERE ItemName = 'dummy';
--#
CREATE TABLE t2(x INT, y INT);
--#
CREATE TABLE source_package_status
          (bug_name TEXT NOT NULL,
           package INTEGER NOT NULL,
           vulnerable INTEGER NOT NULL,
           urgency TEXT NOT NULL,
           PRIMARY KEY (bug_name, package));
--#
CREATE INDEX source_package_status_package
              ON source_package_status(package);
--#
CREATE TABLE source_packages
              (name TEXT NOT NULL,
              release TEXT NOT NULL,
              subrelease TEXT NOT NULL,
              archive TEXT NOT NULL,
              version TEXT NOT NULL,
              version_id INTEGER NOT NULL DEFAULT 0,
              PRIMARY KEY (name, release, subrelease, archive));
--#
CREATE TABLE bugs
          (name TEXT NOT NULL PRIMARY KEY,
           cve_status TEXT NOT NULL
               CHECK (cve_status IN
                      ('', 'CANDIDATE', 'ASSIGNED', 'RESERVED', 'REJECTED')),
           not_for_us INTEGER NOT NULL CHECK (not_for_us IN (0, 1)),
           description TEXT NOT NULL,
           release_date TEXT NOT NULL,
           source_file TEXT NOT NULL,
           source_line INTEGER NOT NULL);
--#
CREATE TABLE package_notes
          (id INTEGER NOT NULL PRIMARY KEY,
           bug_name TEXT NOT NULL,
           package TEXT NOT NULL,
           fixed_version TEXT
               CHECK (fixed_version IS NULL OR fixed_version <> ''),
           fixed_version_id INTEGER NOT NULL DEFAULT 0,
           release TEXT NOT NULL,
           package_kind TEXT NOT NULL DEFAULT 'unknown',
           urgency TEXT NOT NULL,
           bug_origin TEXT NOT NULL DEFAULT '');
--#
CREATE INDEX package_notes_package
              ON package_notes(package);
--#
CREATE UNIQUE INDEX package_notes_bug
              ON package_notes(bug_name, package, release);
--#
CREATE TABLE debian_bugs
          (bug INTEGER NOT NULL,
           note INTEGER NOT NULL,
           PRIMARY KEY (bug, note));
--#
CREATE VIEW debian_cve AS
              SELECT DISTINCT debian_bugs.bug, st.bug_name
              FROM package_notes, debian_bugs, source_package_status AS st
              WHERE package_notes.bug_name = st.bug_name
              AND debian_bugs.note = package_notes.id
              ORDER BY debian_bugs.bug;
--#
CREATE TABLE one(o);
--#
INSERT INTO one DEFAULT VALUES;
--#
CREATE TABLE t1(x, z);
--#
INSERT INTO t1 VALUES('aaa', 4.0);
--#
CREATE VIEW vvv AS
    SELECT * FROM t1
    UNION ALL
    SELECT 0, 0 WHERE 0;
--#
SELECT (
      SELECT sum(z) FROM vvv WHERE x='aaa'
  ) FROM one;
--#
CREATE TABLE t1 (a); INSERT INTO t1 (a) VALUES (104);
--#
CREATE TABLE t2 (b); INSERT INTO t2 (b) VALUES (104);
--#
CREATE TABLE t3 (c); INSERT INTO t3 (c) VALUES (104);
--#
CREATE TABLE t4 (d); INSERT INTO t4 (d) VALUES (104);
--#
SELECT *
  FROM t1 CROSS JOIN t2 ON (t1.a = t2.b) WHERE t2.b IN (
    SELECT t3.c
    FROM t3
    WHERE t3.c IN (
      SELECT d FROM (SELECT DISTINCT d FROM t4) AS x WHERE x.d=104
    )
  );
--#
CREATE TABLE t5(a, b, c, d);
--#
CREATE INDEX t5b ON t5(b);
--#
CREATE TABLE t6(e);
--#
INSERT INTO t6 VALUES(1);
--#
INSERT INTO t5 VALUES(1,1,1,1), (2,2,2,2);
--#
SELECT * FROM t5 WHERE (a=1 OR b=2) AND c IN (
    SELECT e FROM (SELECT DISTINCT e FROM t6) WHERE e=1
  );
--#
CREATE TABLE t1(a1, a2, a3);
--#
CREATE INDEX t1a2 ON t1(a2, a1);
--#
CREATE INDEX t1a3 ON t1(a3, a1);
--#
CREATE TABLE t2(d);
--#
INSERT INTO t1 VALUES(3, 1, 1), (3, 2, 2);
--#
INSERT INTO t2 VALUES(3);
--#
SELECT *, 'x' FROM t1 WHERE (a2=1 OR a3=2) AND a1 = (
    SELECT d FROM (SELECT DISTINCT d FROM t2) WHERE d=3
  );
--#
CREATE TABLE t1(aaa);
--#
INSERT INTO t1(aaa) VALUES(9);
--#
SELECT (
    SELECT aaa FROM t1 GROUP BY (
      SELECT bbb FROM (
        SELECT ccc AS bbb FROM (
           SELECT 1 ccc
        ) WHERE rowid IS NOT 1
      ) WHERE bbb = 1
    )
  );
--#
INSERT INTO t1 VALUES(25, randomblob(104));
--#
REPLACE INTO t1 VALUES(25, randomblob(1117));
--#
PRAGMA auto_vacuum = 1;
--#
CREATE TABLE av1(a);
--#
CREATE INDEX av1_idx ON av1(a);
--#
pragma integrity_check
--#
select a from av1 order by rowid
--#
DROP TABLE av1;
--#
CREATE TABLE av1(x);
--#
SELECT rootpage FROM sqlite_master ORDER BY rootpage;
--#
CREATE TABLE av2(x);
--#
CREATE TABLE av3(x);
--#
CREATE TABLE av4(x);
--#
select * from av1
--#
INSERT INTO av2 SELECT 'av1' || x FROM av1;
--#
INSERT INTO av3 SELECT 'av2' || x FROM av1;
--#
INSERT INTO av4 SELECT 'av3' || x FROM av1;
--#
select x from av2
--#
select x from av3
--#
select x from av4
--#
DROP TABLE av2;
--#
SELECT x FROM av3;
--#
SELECT x FROM av4;
--#
DROP TABLE av3;
--#
DROP TABLE av4;
--#
SELECT rootpage FROM sqlite_master ORDER by rootpage
--#
CREATE TABLE av1(a PRIMARY KEY, b, c);
--#
INSERT INTO av1 VALUES('av1 a', 'av1 b', 'av1 c');
--#
CREATE TABLE av2(a PRIMARY KEY, b, c);
--#
CREATE INDEX av2_i1 ON av2(b);
--#
CREATE INDEX av2_i2 ON av2(c);
--#
INSERT INTO av2 VALUES('av2 a', 'av2 b', 'av2 c');
--#
CREATE TABLE av3(a PRIMARY KEY, b, c);
--#
CREATE INDEX av3_i1 ON av3(b);
--#
INSERT INTO av3 VALUES('av3 a', 'av3 b', 'av3 c');
--#
CREATE TABLE av4(a, b, c);
--#
CREATE INDEX av4_i1 ON av4(a);
--#
CREATE INDEX av4_i2 ON av4(b);
--#
CREATE INDEX av4_i3 ON av4(c);
--#
CREATE INDEX av4_i4 ON av4(a, b, c);
--#
INSERT INTO av4 VALUES('av4 a', 'av4 b', 'av4 c');
--#
SELECT name, rootpage FROM sqlite_master;
--#
SELECT * FROM av1 WHERE a = 'av1 a';
--#
SELECT * FROM av2 WHERE a = 'av2 a' AND b = 'av2 b' AND c = 'av2 c'
--#
SELECT * FROM av3 WHERE a = 'av3 a' AND b = 'av3 b';
--#
SELECT * FROM av4 WHERE a = 'av4 a' AND b = 'av4 b' AND c = 'av4 c';
--#
PRAGMA auto_vacuum;
--#
PRAGMA auto_vacuum = 0;
--#
CREATE TABLE av1(a, b);
--#
SELECT sum(a) FROM av1;
--#
PRAGMA auto_vacuum=1;
--#
CREATE TABLE t1(a, b, PRIMARY KEY(a, b));
--#
INSERT INTO t1 VALUES(randstr(400,400),randstr(400,400));
--#
INSERT INTO t1 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 2
--#
INSERT INTO t1 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 4
--#
INSERT INTO t1 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 8
--#
INSERT INTO t1 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 16
--#
INSERT INTO t1 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 32
--#
CREATE TABLE t2(a, b, PRIMARY KEY(a, b));
--#
INSERT INTO t2 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 2
--#
CREATE TABLE t3(a, b, PRIMARY KEY(a, b));
--#
INSERT INTO t3 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 2
--#
CREATE TABLE t4(a, b, PRIMARY KEY(a, b));
--#
INSERT INTO t4 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 2
--#
CREATE TABLE t5(a, b, PRIMARY KEY(a, b));
--#
INSERT INTO t5 SELECT randstr(400,400), randstr(400,400) FROM t1; -- 2
--#
DROP TABLE t4;
--#
DROP TABLE t5;
--#
PRAGMA page_count;
--#
INSERT INTO t1 VALUES(NULL, randstr(50,50));
--#
INSERT INTO t1 SELECT NULL, randstr(50,50) FROM t1
--#
DELETE FROM t1 WHERE rowid > (SELECT max(a)/2 FROM t1)
--#
CREATE UNIQUE INDEX av1_i ON av1(a);
--#
PRAGMA auto_vacuum
--#
CREATE TABLE t3(a);
--#
CREATE INDEX i3 ON t2(a);
--#
CREATE INDEX x ON t1(b);
--#
BEGIN EXCLUSIVE
--#
PRAGMA page_size=1024;
--#
PRAGMA auto_vacuum=FULL;
--#
INSERT INTO t1(x) VALUES(zeroblob(10000));
--#
PRAGMA freelist_count;
--#
CREATE TABLE t2(x);
--#
PRAGMA cache_size = 10;
--#
CREATE TABLE abc(a);
--#
INSERT INTO abc VALUES(randstr(1100,1100)); -- Page 4 is overflow
--#
INSERT INTO abc VALUES(randstr(1100,1100)); -- Page 5 is overflow
--#
INSERT INTO abc VALUES(randstr(100,100));
--#
PRAGMA auto_vacuum=full
--#
CREATE TABLE one(a int PRIMARY KEY, b text);
--#
INSERT INTO one VALUES(1,'one');
--#
INSERT INTO one VALUES(2,'two');
--#
INSERT INTO one VALUES(3,'three');
--#
SELECT b FROM one ORDER BY a;
--#
CREATE TABLE two(a int PRIMARY KEY, b text);
--#
INSERT INTO two VALUES(1,'I');
--#
INSERT INTO two VALUES(5,'V');
--#
INSERT INTO two VALUES(10,'X');
--#
SELECT b FROM two ORDER BY a;
--#
SELECT b FROM one ORDER BY a
--#
SELECT b FROM two ORDER BY a
--#
BEGIN TRANSACTION
--#
COMMIT TRANSACTION
--#
BEGIN TRANSACTION 'foo'
--#
ROLLBACK TRANSACTION 'foo'
--#
SELECT a FROM one ORDER BY a;
--#
SELECT a FROM two ORDER BY a;
--#
END;
--#
UPDATE one SET a = 0 WHERE 0;
--#
DROP TABLE one;
--#
DROP TABLE two;
--#
SELECT name FROM sqlite_master WHERE type='table' ORDER BY name
--#
CREATE TABLE one(a text, b int)
--#
SELECT a,b FROM one ORDER BY b
--#
INSERT INTO one(a,b) VALUES('hello', 1)
--#
SELECT name fROM sqlite_master 
    WHERE type='table' OR type='index'
    ORDER BY name
--#
BEGIN TRANSACTION;
--#
CREATE TABLE t1(a int, b int, c int);
--#
SELECT name fROM sqlite_master 
    WHERE type='table' OR type='index'
    ORDER BY name;
--#
CREATE TABLE t2(a int, b int, c int);
--#
CREATE INDEX i2a ON t2(a);
--#
CREATE INDEX i2b ON t2(b);
--#
CREATE TABLE t2(x int, y int, z int);
--#
CREATE INDEX i2x ON t2(x);
--#
CREATE INDEX i2y ON t2(y);
--#
SELECT x FROM t2 WHERE y=2;
--#
CREATE TABLE t1(a integer primary key,b,c);
--#
INSERT INTO t1 VALUES(1,-2,-3);
--#
INSERT INTO t1 VALUES(4,-5,-6);
--#
SELECT * FROM t1 WHERE b<1;
--#
CREATE INDEX i1 ON t1(c);
--#
SELECT * FROM t1 WHERE c<1;
--#
CREATE TABLE t1(a int unique,b,c);
--#
SELECT * FROM t1 ORDER BY a;
--#
SELECT md5sum(x,y,z) FROM t2
--#
SELECT md5sum(type,name,tbl_name,rootpage,sql) FROM sqlite_master
--#
SELECT count(*) FROM t2
--#
SELECT md5sum(x,y,z) FROM t2;
--#
INSERT INTO t2 SELECT * FROM t2;
--#
CREATE TABLE t3 AS SELECT * FROM t2;
--#
INSERT INTO t2 SELECT * FROM t3;
--#
CREATE TEMP TABLE t3 AS SELECT * FROM t2;
--#
DROP INDEX i2x;
--#
DROP INDEX i2y;
--#
CREATE INDEX i3a ON t3(x);
--#
PRAGMA default_cache_size=10;
--#
CREATE TABLE t3(x TEXT);
--#
INSERT INTO t3 VALUES(randstr(10,400));
--#
INSERT INTO t3 SELECT randstr(10,400) FROM t3;
--#
SELECT count(*) FROM t3;
--#
PRAGMA fullfsync=ON
--#
PRAGMA fullfsync=OFF
--#
DELETE FROM t3 WHERE random()%10!=0;
--#
INSERT INTO t3 SELECT randstr(10,10)||x FROM t3;
--#
INSERT INTO t3 SELECT randstr(10,400) FROM t3 WHERE random()%10==0;
--#
INSERT INTO one VALUES(4,'four');
--#
INSERT INTO two VALUES(4,'IV');
--#
UPDATE two SET a = 0 WHERE 0;
--#
PRAGMA default_cache_size=20;
--#
SELECT count(*), md5sum(x) FROM t3
--#
INSERT INTO t1 VALUES(1, randstr(1000,1000));
--#
INSERT INTO t1 VALUES(2, randstr(1000,1000));
--#
INSERT INTO t1 VALUES(3, randstr(1000,1000));
--#
INSERT INTO t1 VALUES(4, randstr(1000,1000));
--#
INSERT INTO t1 VALUES(5, randstr(1000,1000));
--#
PRAGMA page_size = 1024;
--#
PRAGMA page_size = 1024
--#
ATTACH 'test3.db' AS aux1;
--#
CREATE TABLE aux2.t2(a, b);
--#
PRAGMA page_size = 4096;
--#
PRAGMA page_count
--#
UPDATE t1 SET a = a + 1
--#
INSERT INTO t1 SELECT '', randstr(1000,1000) FROM t1;
--#
UPDATE t1 SET a = a + 1;
--#
UPDATE t1 SET b = randstr(1000,1000)
--#
PRAGMA page_size = 2048;
--#
PRAGMA auto_vacuum = incremental;
--#
PRAGMA incremental_vacuum;
--#
CREATE TABLE t2(a PRIMARY KEY, b)
--#
INSERT INTO t1 SELECT a+ 1, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 SELECT a+ 2, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 SELECT a+ 4, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 SELECT a+ 8, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 SELECT a+16, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 SELECT a+32, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 SELECT a+64, randstr(1000,1000) FROM t1;
--#
INSERT INTO t1 VALUES(1, 4);
--#
BEGIN ; CREATE TABLE t2(a, b);
--#
UPDATE t1 SET b = randstr(500,500);
--#
PRAGMA integrity_check
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b BLOB);
--#
INSERT INTO t1 VALUES(NULL, randomblob(200));
--#
INSERT INTO t1 SELECT NULL, randomblob(200) FROM t1;
--#
pragma page_count
--#
UPDATE t1 SET b = randomblob(200) WHERE a IN (1, 250)
--#
DETACH aux2
--#
PRAGMA page_size = 512
--#
select * from sqlite_master
--#
PRAGMA page_size = 4096
--#
INSERT INTO t1 VALUES(randstr(8000,8000));
--#
CREATE VIEW v1 AS SELECT substr(x,10,10) FROM t1;
--#
INSERT INTO t2 VALUES(1,2);
--#
INSERT INTO t2 VALUES(2,4);
--#
INSERT INTO t2 SELECT a+2, (a+2)*2 FROM t2;
--#
INSERT INTO t2 SELECT a+4, (a+4)*2 FROM t2;
--#
INSERT INTO t2 SELECT a+8, (a+8)*2 FROM t2;
--#
INSERT INTO t2 SELECT a+16, (a+16)*2 FROM t2;
--#
INSERT INTO t2 SELECT a+32, (a+32)*2 FROM t2;
--#
INSERT INTO t2 SELECT a+64, (a+64)*2 FROM t2;
--#
INSERT INTO t2 SELECT a+128, (a+128)*2 FROM t2;
--#
CREATE INDEX t2i1 ON t2(a,b);
--#
CREATE TRIGGER r1 AFTER INSERT ON t2 BEGIN
      SELECT 'hello';
    END;
--#
CREATE TABLE t1(x, y, UNIQUE(x, y));
--#
INSERT INTO t1 VALUES('one', 'two');
--#
SELECT * FROM t1 WHERE x='one';
--#
INSERT INTO t2 VALUES(1, 1);
--#
INSERT INTO t2 VALUES(2, 2);
--#
INSERT INTO t2 VALUES(3, 3);
--#
INSERT INTO t1 VALUES(zeroblob(1000), zeroblob(1000));
--#
INSERT INTO t1 VALUES(randomblob(1000), randomblob(1000));
--#
INSERT INTO t1 SELECT a+64, randstr(1000,1000) FROM t1
--#
UPDATE t1 SET b = randstr(1000,1000) WHERE a < 50
--#
PRAGMA page_size = 16384;
--#
PRAGMA cache_size = 10
--#
PRAGMA encoding=UTF8
--#
PRAGMA encoding=UTF16be
--#
SELECT base64(x'')||base85(x'');
--#
SELECT hex(x'01'||base64('')||base85('')||x'02');
--#
SELECT base64(x'000102030405');
--#
SELECT base64(x'0001020304');
--#
SELECT base64(x'00010203');
--#
SELECT hex(base64('AAECAwQF'));
--#
SELECT hex(base64('AAECAwQ='));
--#
SELECT hex(base64('AAECAw=='));
--#
SELECT hex(base64(' AAECAwQF '));
--#
SELECT hex(base64(' AAECAwQ'));
--#
SELECT hex(base64('AAECAw '));
--#
SELECT base85(x'000102030405');
--#
SELECT base85(x'0001020304');
--#
SELECT base85(x'00010203');
--#
SELECT hex(base85('##/2,#2/'));
--#
SELECT hex(base85('##/2,#*'));
--#
SELECT hex(base85('##/2,'));
--#
SELECT hex(base85(' ##/2,#2/ '));
--#
SELECT hex(base85(' ##/2,#*'));
--#
SELECT hex(base85('##/2, '));
--#
CREATE TEMP TABLE rb( len int, b blob ) STRICT;
--#
INSERT INTO rb(len) VALUES (1),(2),(3),(4),(5),(150),(151),(152),(153),(1054);
--#
UPDATE rb SET b = randomblob(len);
--#
SELECT len, base64(base64(b))=b, base85(base85(b))=b
  FROM rb ORDER BY len;
--#
CREATE TEMP TABLE junk(j text, rank int);
--#
INSERT INTO junk VALUES ('',0),(' ',1),('~',2);
--#
SELECT len, base64(j.j||base64(b)||j.j)=b, base85(j.j||base85(b)||j.j)=b
  FROM rb r, junk j WHERE j.rank=(r.len+r.len/25)%3 ORDER BY len;
--#
SELECT is_base85(' '||base85(x'123456')||char(10)),
  is_base85('#$%&*+,-./0123456789:;<=>?@'
   ||'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
   ||'[\]^_`'
   ||'abcdefghijklmnopqrstuvwxyz'),
  is_base85('!'), is_base85('"'), is_base85(''''), is_base85('('),
  is_base85(')'), is_base85(char(123)), is_base85('|'), is_base85(char(125)),
  is_base85('~'), is_base85(char(127));
--#
SELECT is_base85(NULL) IS NULL;
--#
CREATE TABLE bs(b blob, num);
--#
INSERT INTO bs SELECT randomblob(4000 + n%3), n 
   FROM ( 
     WITH RECURSIVE seq(n) AS (
      VALUES(1) UNION ALL SELECT n+1
      FROM seq WHERE n<100
     ) SELECT n FROM seq);
--#
SELECT num FROM bs WHERE base64(base64(b))!=b;
--#
SELECT num FROM bs WHERE base85(base85(b))!=b;
--#
SELECT len, base64(b) FROM rb WHERE len>200;
--#
SELECT len, base85(b) FROM rb WHERE len>200;
--#
SELECT length(base85(b))=1335 FROM rb WHERE len=1054;
--#
SELECT is_base85(1);
--#
SELECT is_base85(1.1);
--#
SELECT is_base85(x'00');
--#
CREATE VIRTUAL TABLE x1 USING tcl(vtab_command);
--#
CREATE TABLE t1x(i INTEGER PRIMARY KEY, a, b);
--#
INSERT INTO t1x VALUES(1, 'one', 1);
--#
INSERT INTO t1x VALUES(2, 'two', 2);
--#
INSERT INTO t1x VALUES(3, 'three', 3);
--#
INSERT INTO t1x VALUES(4, 'four', 4);
--#
SELECT rowid FROM t1
--#
SELECT rowid FROM t1 WHERE a='two'
--#
SELECT rowid FROM t1 WHERE a IN ('one', 'four') ORDER BY +rowid
--#
CREATE VIRTUAL TABLE VirtualTableA USING tcl(vtab_command);
--#
CREATE VIRTUAL TABLE VirtualTableB USING tcl(vtab_command);
--#
SELECT primarykey FROM VirtualTableA
--#
SELECT * FROM 
  VirtualTableA a CROSS JOIN VirtualTableB b ON b.PrimaryKey=a.PrimaryKey
  WHERE a.ColumnA IN ('ValueA', 'ValueB') AND a.FlagA=0
--#
SELECT * FROM 
  VirtualTableA a CROSS JOIN VirtualTableB b ON b.PrimaryKey=a.PrimaryKey
  WHERE a.FlagA=0 AND a.ColumnA IN ('ValueA', 'ValueB')
--#
SELECT * FROM tcl('abc');
--#
SELECT * FROM x1 WHERE a=? AND b BETWEEN ? AND ? AND c IN (1, 2, 3, 4);
--#
CREATE VIRTUAL TABLE t1 USING tcl("vtab_cmd t1 {a b}");
--#
CREATE VIRTUAL TABLE t2 USING tcl("vtab_cmd t2 {c d}");
--#
CREATE VIRTUAL TABLE t3 USING tcl("vtab_cmd t3 {e f}");
--#
CREATE VIRTUAL TABLE t1 USING tcl("vtab_cmd 0");
--#
CREATE TABLE ttt(a, b, c);
--#
INSERT INTO ttt VALUES(1, 'two',   'three');
--#
INSERT INTO ttt VALUES(2, 'one',   'two');
--#
INSERT INTO ttt VALUES(3, 'three', 'one');
--#
INSERT INTO ttt VALUES(4, 'y',     'one');
--#
INSERT INTO ttt VALUES(5, 'x',     'two');
--#
INSERT INTO ttt VALUES(6, 'y',     'three');
--#
SELECT rowid FROM t1 WHERE c LIKE 'o%'
--#
SELECT rowid FROM t1 WHERE c LIKE 'o%' OR b='y'
--#
SELECT rowid FROM t1 WHERE c = 'three' OR c LIKE 'o%'
--#
CREATE TABLE t2(x TEXT COLLATE nocase, y TEXT);
--#
CREATE INDEX t2x ON t2(x COLLATE nocase);
--#
CREATE VIRTUAL TABLE t3 USING tcl('vvv_command')
--#
CREATE VIRTUAL TABLE t4 USING tcl('yyy_command')
--#
CREATE TABLE t1 (x INT PRIMARY KEY);
--#
CREATE VIRTUAL TABLE t1 USING tcl('vtab_cmd');
--#
CREATE TABLE t1x(a INTEGER, b TEXT, c REAL);
--#
INSERT INTO t1x VALUES(1, 2, 3);
--#
INSERT INTO t1x VALUES(4, 5, 6);
--#
INSERT INTO t1x VALUES(7, 8, 9);
--#
CREATE VIRTUAL TABLE t2 USING tcl('vtab_simple');
--#
CREATE TABLE t2x(x INTEGER);
--#
DELETE FROM t1x;
--#
INSERT INTO t1x VALUES('a', 'b', 'c');
--#
SELECT * FROM t1 WHERE (a, b) != ('a', 'b');
--#
SELECT * FROM t1 WHERE (a, b) != (7, '8')
--#
SELECT * FROM t1 WHERE a!=7 OR b!='8'
--#
CREATE TABLE t3(a INTEGER, b TEXT);
--#
INSERT INTO t3 VALUES(45, 46);
--#
SELECT * FROM t3 WHERE (a, b) != (45, 46);
--#
SELECT * FROM t3 WHERE (a, b) != ('45', '46');
--#
SELECT * FROM t3 WHERE (a, b) == (45, 46);
--#
SELECT * FROM t3 WHERE (a, b) == ('45', '46');
--#
CREATE TABLE t4x(a INTEGER);
--#
INSERT INTO t4x VALUES(245);
--#
CREATE VIRTUAL TABLE t4 USING tcl('vtab_simple_integer');
--#
SELECT rowid, * FROM t4 WHERE x=245;
--#
SELECT rowid, * FROM t4 WHERE x='245';
--#
SELECT rowid, * FROM t4 WHERE x!=245;
--#
SELECT rowid, * FROM t4 WHERE x!='245';
--#
SELECT rowid, * FROM t4 WHERE rowid!=1 OR x!='245';
--#
CREATE TABLE t1(id int, value text);
--#
CREATE TABLE t2(ctx int, id int, value text);
--#
INSERT INTO t1 VALUES(1,'try');
--#
INSERT INTO t2 VALUES(1,1,'good');
--#
INSERT INTO t2 VALUES(2,2,'evil');
--#
CREATE VIRTUAL TABLE vt1 USING tcl(vtab_command t1);
--#
CREATE VIRTUAL TABLE vt2 USING tcl(vtab_command t2);
--#
select * from t2 left join t1 on t1.id=t2.ctx where t1.value is null;
--#
select * from vt2 left join vt1 on vt1.id=vt2.ctx where vt1.value is null;
--#
select * from t2 left join vt1 on vt1.id=t2.ctx where vt1.value = 3
--#
INSERT INTO t1 VALUES(0), (2);
--#
select * from vt1
--#
select * from vt1 WHERE a=0
--#
select * from vt1 WHERE a=1
--#
select * from vt1 WHERE a=1 OR a=0
--#
UPDATE t1 SET x=NULL WHERE x=2;
--#
select * from vt1 WHERE a IN (2)
--#
select * from vt1 WHERE a IN (0,1,2,3)
--#
select * from vt1 WHERE a IN (0, NULL)
--#
select * from vt1 WHERE a IN (NULL)
--#
INSERT INTO t1 VALUES('a', 'b'), ('c', 'd');
--#
INSERT INTO t0(c0) VALUES (1), (0);
--#
INSERT INTO t1 VALUES(2, 3, 4);
--#
INSERT INTO t1 VALUES(3, 4, 5);
--#
INSERT INTO t1 VALUES(1, 5, 6);
--#
INSERT INTO t1 VALUES(2, 6, 7);
--#
INSERT INTO t1 VALUES(3, 7, 8);
--#
INSERT INTO t1 VALUES(1, 8, 9);
--#
INSERT INTO t1 VALUES(2, 9, 0);
--#
SELECT * FROM vt1 LIMIT 10
--#
SELECT * FROM vt1 LIMIT 5 OFFSET 50
--#
SELECT * FROM vt1 ORDER BY a, b LIMIT 1 OFFSET 1
--#
SELECT * FROM vt1 ORDER BY a, +b LIMIT 1 OFFSET 1
--#
CREATE VIRTUAL TABLE t1 USING tcl(vtab_command);
--#
CREATE TABLE y1(a, b);
--#
CREATE TABLE y2(a, b);
--#
INSERT INTO y1 VALUES(1, 2) RETURNING rowid;
--#
CREATE TRIGGER y1tr BEFORE INSERT ON y1 BEGIN
    SELECT * FROM x1;
  END;
--#
INSERT INTO y1 VALUES(3, 4) RETURNING rowid;
--#
INSERT INTO y1 VALUES(5, 6) RETURNING rowid;
--#
CREATE VIRTUAL TABLE x1 USING tcl(vtab_command "a b c d e f");
--#
CREATE VIRTUAL TABLE x2 USING tcl(vtab_command "A B C D E F a b");
--#
CREATE TEMP TABLE t_unionall AS 
    SELECT * FROM x1 UNION ALL SELECT * FROM x2;
--#
CREATE TEMP TABLE t_intersect AS 
    SELECT * FROM x1 INTERSECT SELECT * FROM x2;
--#
CREATE TEMP TABLE t_union AS 
    SELECT * FROM x1 UNION SELECT * FROM x2;
--#
CREATE TEMP TABLE t_except AS 
    SELECT * FROM x1 EXCEPT SELECT * FROM x2;
--#
CREATE VIRTUAL TABLE x2 USING tcl(vtab_command "a b e f");
--#
SELECT * FROM x1 
    EXCEPT
  SELECT * FROM x2
  LIMIT 3
--#
CREATE VIRTUAL TABLE y1 USING tcl(vtab_command "1 2 3 4 5 6 7 8 9 10");
--#
SELECT * FROM y1 WHERE a = COALESCE('8', a) LIMIT 3
--#
SELECT * FROM y1 WHERE a = '2' LIMIT 3
--#
SELECT * FROM generate_series(1, 5) WHERE value = (value & 14) LIMIT 3
--#
SELECT value FROM generate_series(1,10) WHERE value>2 LIMIT 4 OFFSET 1;
--#
SELECT * FROM y1 LIMIT 5 OFFSET 3
--#
CREATE VIRTUAL TABLE x1 USING tcl(vtab_command t1);
--#
SELECT * FROM x1 WHERE (a, b, c) = (?, ?, ?);
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(1, 'x', 'y', 'z', 'one');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(2, 'X', 'Y', 'Z', 'two');
--#
SELECT * FROM x1 WHERE (a, b, c) = ('X', 'Y', 'Z');
--#
SELECT * FROM x1 WHERE a='x' AND b='y' AND c='z';
--#
SELECT * FROM x1 
  WHERE a='x' COLLATE nocase AND b='y' COLLATE nocase AND c='z'COLLATE nocase;
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(0, 'x', 'y', 'z', 'zero');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(1, 'x', 'y', 'Z', 'one');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(2, 'x', 'Y', 'z', 'two');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(3, 'x', 'Y', 'Z', 'three');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(4, 'X', 'y', 'z', 'four');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(5, 'X', 'y', 'Z', 'five');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(6, 'X', 'Y', 'z', 'six');
--#
INSERT INTO t1(rowid, a, b, c, d) VALUES(7, 'X', 'Y', 'z', 'seven');
--#
SELECT d FROM x1 
  WHERE a='x' AND ((b='y' AND c='z') OR (b='Y' AND c='z' COLLATE nocase))
--#
SELECT d FROM x1 
  WHERE a='x' COLLATE nocase 
  AND ((b='y' AND c='z') OR (b='Y' AND c='z' COLLATE nocase))
--#
CREATE VIRTUAL TABLE y1 USING tcl(vtab_command 1);
--#
CREATE VIRTUAL TABLE y1 USING tcl(vtab_command "PRAGMA page_size=1024");
--#
CREATE VIRTUAL TABLE y1 USING tcl(vtab_command "CREATE TABLE x1(");
--#
CREATE VIRTUAL TABLE y1 USING tcl(vtab_command "CREATE TABLE x1(insert)");
--#
CREATE TABLE t1(x TEXT, y TEXT COLLATE nocase);
--#
INSERT INTO t1 VALUES('0', 'abc');
--#
CREATE TABLE t1(w int, x int, y int, z int);
--#
INSERT INTO t1 VALUES(:w,:x,:y,:z)
--#
CREATE UNIQUE INDEX i1w ON t1(w);
--#
CREATE INDEX i1xy ON t1(x,y);
--#
CREATE INDEX i1zyx ON t1(z,y,x);
--#
INSERT INTO t1 VALUES('abcdefghijklmnopqrstuvwxyz');
--#
INSERT INTO t1 SELECT rowid || ' ' || x FROM t1;
--#
SELECT md5sum(x) FROM t1;
--#
SELECT md5sum(x) FROM t2;
--#
CREATE TABLE t3 AS SELECT * FROM t1;
--#
SELECT md5sum(x) FROM t3;
--#
CREATE TABLE t4 AS SELECT * FROM t1;
--#
SELECT md5sum(x) FROM t4;
--#
CREATE TABLE t0(a INTEGER PRIMARY KEY, b, c, UNIQUE(b, c));
--#
WITH  s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s LIMIT 100 )
  INSERT INTO t0 SELECT i, 't0', randomblob(800) FROM s;
--#
PRAGMA main.mmap_size
--#
SELECT compile_options AS x FROM pragma_compile_options 
  WHERE x LIKE 'max_mmap_size=%'
--#
CREATE TABLE t1(a text, b text, c text);
--#
SELECT name FROM sqlite_master
      WHERE type='table' OR type='index'
      ORDER BY name
--#
SELECT a, c FROM t1
--#
SELECT b FROM t1
--#
SELECT b FROM t1 ORDER BY c
--#
SELECT c FROM t1 ORDER BY c
--#
DELETE FROM t1 WHERE a='abc2'
--#
SELECT c FROM t1
--#
UPDATE t1 SET a=b, b=a;
--#
SELECT b,c FROM t1
--#
INSERT INTO t1 VALUES('1','2','3');
--#
INSERT INTO t1 VALUES('A','B','C');
--#
SELECT b FROM t1 WHERE a=='1';
--#
UPDATE t1 SET a=b, b=a
--#
INSERT INTO t1(a,b,c) VALUES('one','abcdefghijklmnopqrstuvwxyz0123','hi');
--#
SELECT a,length(b),c FROM t1
--#
UPDATE t1 SET b=b||b;
--#
UPDATE t1 SET b=substr(b,1,65515)
--#
SELECT a,length(b),c FROM t1;
--#
SELECT length(b) FROM t1
--#
UPDATE t1 SET b=b||b
--#
WITH data(x,y) AS (
    SELECT 1, zeroblob(10000)
    UNION ALL
    SELECT x+1, y FROM data WHERE x < 300000
  )
  INSERT INTO t1 SELECT * FROM data;
--#
PRAGMA cache_size = 4194304;
--#
SELECT rowid, * FROM t1
--#
SELECT typeof(a), typeof(b), typeof(c) FROM t1
--#
SELECT  hex(a), hex(b), hex(c) FROM t1
--#
CREATE TABLE t2(a,b,c,d,e,f);
--#
pragma encoding
--#
CREATE TABLE t3(x BLOB);
--#
SELECT typeof(x), length(x), quote(x),
             length(cast(x AS BLOB)), quote(cast(x AS BLOB)) FROM t3
--#
SELECT quote(cast(x_coalesce(x) AS blob)) FROM t3
--#
PRAGMA encoding
--#
CREATE TABLE t4(a,b,c,d,e,f,g,h);
--#
SELECT * FROM t4
--#
DELETE FROM t4
--#
CREATE TABLE t1(a REAL);
--#
INSERT INTO t1 VALUES(42.0);
--#
UPDATE t1 SET a=43;
--#
SELECT X'01020304';
--#
SELECT x'ABCDEF';
--#
SELECT x'';
--#
SELECT x'abcdEF12';
--#
SELECT x'0123456789abcdefABCDEF';
--#
CREATE TABLE t1(a BLOB, b BLOB);
--#
INSERT INTO t1 VALUES(X'123456', x'7890ab');
--#
INSERT INTO t1 VALUES(X'CDEF12', x'345678');
--#
SELECT * FROM t1 where a = X'123456'
--#
SELECT * FROM t1 where a = X'CDEF12'
--#
SELECT * FROM t1 where a = X'CD12'
--#
SELECT X'01020k304', 100
--#
SELECT X'01020, 100
--#
SELECT X'01020 100'
--#
SELECT X'01001'
--#
SELECT x'012/45'
--#
SELECT x'012:45'
--#
SELECT x'012@45'
--#
SELECT x'012G45'
--#
SELECT x'012`45'
--#
SELECT x'012g45'
--#
CREATE TABLE t2(c INTEGER PRIMARY KEY, d);
--#
INSERT INTO t1 VALUES('hello', 'world');
--#
INSERT INTO t2 VALUES(14, 'fourteen');
--#
INSERT INTO sqlite_stat1 VALUES('t2','idx1','6 6');
--#
SELECT 'affinity!' FROM t1 CROSS JOIN t2 WHERE t2.c = '14';
--#
CREATE TABLE t1(a, b TEXT);
--#
CREATE TABLE t3(e INTEGER PRIMARY KEY, f);
--#
INSERT INTO sqlite_stat1 VALUES('t1','idx1','600 6');
--#
INSERT INTO sqlite_stat1 VALUES('t3','idx2','6 6');
--#
INSERT INTO t1 VALUES(1, '123');
--#
INSERT INTO t2 VALUES(123, 'one');
--#
INSERT INTO t3 VALUES(123, 'two');
--#
SELECT 'result' FROM t1, t2, t3 
  WHERE t2.c=t1.b AND t2.d!='silly'
    AND t3.e=t1.b AND t3.f!='silly'
--#
CREATE TABLE objs(c INTEGER, s INTEGER, p INTEGER, o INTEGER);
--#
CREATE UNIQUE INDEX objs_cspo ON objs(o,p,c,s);
--#
INSERT INTO sqlite_stat1 VALUES('objs','objs_cspo','520138 21 20 19 1');
--#
CREATE TABLE t0(x TEXT COLLATE rtrim);
--#
INSERT INTO t0(x) VALUES ('a'), ('b'), ('c');
--#
CREATE VIEW v0(y) AS SELECT DISTINCT x FROM t0;
--#
SELECT count(*) FROM t0, v0 WHERE x='b ';
--#
CREATE TABLE t1(x INT COLLATE rtrim);
--#
INSERT INTO t1(x) VALUES ('a'), ('b'), ('c');
--#
CREATE VIEW v1(y) AS SELECT DISTINCT x FROM t1;
--#
SELECT count(*) FROM t1, v1 WHERE x='b ';
--#
CREATE TABLE t1(x TEXT, y INT, z TEXT);
--#
INSERT INTO t1(rowid,x,y,z) VALUES(12,'aa','bb','aa');
--#
CREATE INDEX i1x ON t1(1 IS true,z);
--#
CREATE TABLE t0(x TEXT);
--#
INSERT INTO t0(rowid,x) VALUES(4,'aa');
--#
INSERT INTO sqlite_stat1 VALUES('t0',NULL,'20');
--#
INSERT INTO sqlite_stat1 VALUES('t1','i1x','18 18 2');
--#
SELECT * FROM t0 NATURAL JOIN t1 WHERE z=t1.x;
--#
DROP TABLE t0;
--#
CREATE TABLE t0(a TEXT);
--#
INSERT INTO t0 VALUES ('xyz');
--#
CREATE INDEX t0x ON t0(a IS FALSE) WHERE false;
--#
CREATE TABLE t1(b INT);
--#
INSERT INTO t1 VALUES('aaa'),('bbb'),('ccc'),('ddd'),(NULL);
--#
CREATE TABLE t2(c REAL);
--#
INSERT INTO t2 VALUES(7);
--#
CREATE INDEX t2x ON t2(true IN ());
--#
SELECT * FROM t0 LEFT JOIN t1 LEFT JOIN t2 ON (b NOTNULL)==(c IN ()) WHERE c;
--#
CREATE TABLE t1 (c1);
--#
INSERT INTO t1 VALUES (101);
--#
CREATE TABLE t2 ( x );
--#
INSERT INTO t2 VALUES(404);
--#
SELECT 'val' in (
      select 'val' from ( select 'valueB' from t1 order by 1 ) 
      union all 
      select 'val'
  );
--#
select * from t2
    where 'val' in (
        select 'val' from ( select 'valueB' from t1 order by 1 ) 
        union all 
        select 'val'
    );
--#
SELECT subq_1.c_0 as c_0 
  FROM ( SELECT 0 as c_0) as subq_1
  WHERE (subq_1.c_0) IN (
    SELECT subq_2.c_0 as c_0
    FROM (
      SELECT 0 as c_0
      FROM t1 as ref_1
      WHERE (ref_1.c1) = (2)
      ORDER BY c_0 desc
    ) as subq_2
    UNION ALL
    SELECT 0 as c_0
  );
--#
SELECT 111 IN (
    SELECT 222 FROM (SELECT 333 ORDER BY 1)
    UNION ALL
    SELECT 444 FROM (SELECT 555 FROM t1 ORDER BY 1)
  );
--#
CREATE TABLE t1(a,x);
--#
INSERT INTO t1(oid,a,x) VALUES(-8388609,1,'ffffffffff7fffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-36028797018963969,2,'ff7fffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(9223372036854775807,3,'7fffffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(127,4,'000000000000007f');
--#
INSERT INTO t1(oid,a,x) VALUES(3,5,'0000000000000003');
--#
INSERT INTO t1(oid,a,x) VALUES(16777216,6,'0000000001000000');
--#
INSERT INTO t1(oid,a,x) VALUES(4398046511103,7,'000003ffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(16383,8,'0000000000003fff');
--#
INSERT INTO t1(oid,a,x) VALUES(16777215,9,'0000000000ffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(281474976710655,10,'0000ffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-2147483648,11,'ffffffff80000000');
--#
INSERT INTO t1(oid,a,x) VALUES(268435455,12,'000000000fffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(562949953421311,13,'0001ffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(4294967295,14,'00000000ffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(2097151,15,'00000000001fffff');
--#
INSERT INTO t1(oid,a,x) VALUES(16384,16,'0000000000004000');
--#
INSERT INTO t1(oid,a,x) VALUES(72057594037927935,17,'00ffffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(8388607,18,'00000000007fffff');
--#
INSERT INTO t1(oid,a,x) VALUES(1099511627776,19,'0000010000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(2147483647,20,'000000007fffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-140737488355329,21,'ffff7fffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(34359738368,22,'0000000800000000');
--#
INSERT INTO t1(oid,a,x) VALUES(32767,23,'0000000000007fff');
--#
INSERT INTO t1(oid,a,x) VALUES(8388608,24,'0000000000800000');
--#
INSERT INTO t1(oid,a,x) VALUES(140737488355327,25,'00007fffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(281474976710656,26,'0001000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(36028797018963967,27,'007fffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(72057594037927936,28,'0100000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-32769,29,'ffffffffffff7fff');
--#
INSERT INTO t1(oid,a,x) VALUES(255,30,'00000000000000ff');
--#
INSERT INTO t1(oid,a,x) VALUES(4,31,'0000000000000004');
--#
INSERT INTO t1(oid,a,x) VALUES(-32768,32,'ffffffffffff8000');
--#
INSERT INTO t1(oid,a,x) VALUES(-2,33,'fffffffffffffffe');
--#
INSERT INTO t1(oid,a,x) VALUES(140737488355328,34,'0000800000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(549755813888,35,'0000008000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(4294967296,36,'0000000100000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-8388608,37,'ffffffffff800000');
--#
INSERT INTO t1(oid,a,x) VALUES(-1,38,'ffffffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(34359738367,39,'00000007ffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(268435456,40,'0000000010000000');
--#
INSERT INTO t1(oid,a,x) VALUES(2,41,'0000000000000002');
--#
INSERT INTO t1(oid,a,x) VALUES(2097152,42,'0000000000200000');
--#
INSERT INTO t1(oid,a,x) VALUES(562949953421312,43,'0002000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-140737488355328,44,'ffff800000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(36028797018963968,45,'0080000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(549755813887,46,'0000007fffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-2147483649,47,'ffffffff7fffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(65535,48,'000000000000ffff');
--#
INSERT INTO t1(oid,a,x) VALUES(128,49,'0000000000000080');
--#
INSERT INTO t1(oid,a,x) VALUES(32768,50,'0000000000008000');
--#
INSERT INTO t1(oid,a,x) VALUES(2147483648,51,'0000000080000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-3,52,'fffffffffffffffd');
--#
INSERT INTO t1(oid,a,x) VALUES(-128,53,'ffffffffffffff80');
--#
INSERT INTO t1(oid,a,x) VALUES(-129,54,'ffffffffffffff7f');
--#
INSERT INTO t1(oid,a,x) VALUES(-9223372036854775808,55,'8000000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(4398046511104,56,'0000040000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(1099511627775,57,'000000ffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-549755813889,58,'ffffff7fffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(0,59,'0000000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(1,60,'0000000000000001');
--#
INSERT INTO t1(oid,a,x) VALUES(256,61,'0000000000000100');
--#
INSERT INTO t1(oid,a,x) VALUES(65536,62,'0000000000010000');
--#
INSERT INTO t1(oid,a,x) VALUES(-549755813888,63,'ffffff8000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-36028797018963968,64,'ff80000000000000');
--#
CREATE INDEX t1i2 ON t1(x);
--#
SELECT count(*) FROM t1
--#
SELECT * FROM t1 WHERE rowid=72057594037927935
--#
SELECT rowid, a FROM t1 WHERE x='00ffffffffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=17
--#
SELECT a FROM t1 WHERE rowid > 72057594037927935 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 72057594037927935 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 72057594037927935 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 72057594037927935 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 72057594037927935 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927935 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927935 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927935 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927935 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927935 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 72057594037927935 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 72057594037927935 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 72057594037927935 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 72057594037927935 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 72057594037927935 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927935 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927935 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927935 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927935 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927935 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=16384
--#
SELECT rowid, a FROM t1 WHERE x='0000000000004000'
--#
SELECT rowid, x FROM t1 WHERE a=16
--#
SELECT a FROM t1 WHERE rowid > 16384 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 16384 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 16384 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 16384 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 16384 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 16384 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 16384 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 16384 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 16384 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 16384 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 16384 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 16384 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 16384 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 16384 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 16384 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 16384 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 16384 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 16384 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 16384 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 16384 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=4294967296
--#
SELECT rowid, a FROM t1 WHERE x='0000000100000000'
--#
SELECT rowid, x FROM t1 WHERE a=36
--#
SELECT a FROM t1 WHERE rowid > 4294967296 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 4294967296 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 4294967296 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 4294967296 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 4294967296 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 4294967296 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 4294967296 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 4294967296 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 4294967296 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 4294967296 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 4294967296 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 4294967296 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 4294967296 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 4294967296 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 4294967296 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 4294967296 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 4294967296 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 4294967296 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 4294967296 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 4294967296 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=16777216
--#
SELECT rowid, a FROM t1 WHERE x='0000000001000000'
--#
SELECT rowid, x FROM t1 WHERE a=6
--#
SELECT a FROM t1 WHERE rowid > 16777216 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 16777216 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 16777216 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 16777216 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 16777216 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 16777216 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 16777216 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 16777216 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 16777216 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 16777216 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 16777216 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 16777216 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 16777216 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 16777216 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 16777216 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 16777216 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 16777216 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 16777216 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 16777216 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 16777216 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-32769
--#
SELECT rowid, a FROM t1 WHERE x='ffffffffffff7fff'
--#
SELECT rowid, x FROM t1 WHERE a=29
--#
SELECT a FROM t1 WHERE rowid > -32769 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -32769 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -32769 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -32769 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -32769 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -32769 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -32769 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -32769 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -32769 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -32769 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -32769 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -32769 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -32769 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -32769 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -32769 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -32769 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -32769 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -32769 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -32769 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -32769 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-140737488355329
--#
SELECT rowid, a FROM t1 WHERE x='ffff7fffffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=21
--#
SELECT a FROM t1 WHERE rowid > -140737488355329 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -140737488355329 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -140737488355329 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -140737488355329 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -140737488355329 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -140737488355329 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -140737488355329 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -140737488355329 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -140737488355329 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -140737488355329 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -140737488355329 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -140737488355329 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -140737488355329 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -140737488355329 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -140737488355329 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -140737488355329 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -140737488355329 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -140737488355329 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -140737488355329 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -140737488355329 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=2
--#
SELECT rowid, a FROM t1 WHERE x='0000000000000002'
--#
SELECT rowid, x FROM t1 WHERE a=41
--#
SELECT a FROM t1 WHERE rowid > 2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 2 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 2 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 2 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 2 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=4
--#
SELECT rowid, a FROM t1 WHERE x='0000000000000004'
--#
SELECT rowid, x FROM t1 WHERE a=31
--#
SELECT a FROM t1 WHERE rowid > 4 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 4 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 4 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 4 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 4 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 4 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 4 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 4 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 4 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 4 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 4 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 4 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 4 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 4 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 4 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 4 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 4 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 4 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 4 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 4 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=562949953421311
--#
SELECT rowid, a FROM t1 WHERE x='0001ffffffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=13
--#
SELECT a FROM t1 WHERE rowid > 562949953421311 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 562949953421311 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 562949953421311 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 562949953421311 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 562949953421311 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 562949953421311 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 562949953421311 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 562949953421311 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 562949953421311 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 562949953421311 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 562949953421311 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 562949953421311 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 562949953421311 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 562949953421311 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 562949953421311 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 562949953421311 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 562949953421311 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 562949953421311 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 562949953421311 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 562949953421311 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=256
--#
SELECT rowid, a FROM t1 WHERE x='0000000000000100'
--#
SELECT rowid, x FROM t1 WHERE a=61
--#
SELECT a FROM t1 WHERE rowid > 256 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 256 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 256 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 256 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 256 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 256 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 256 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 256 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 256 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 256 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 256 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 256 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 256 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 256 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 256 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 256 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 256 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 256 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 256 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 256 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=34359738368
--#
SELECT rowid, a FROM t1 WHERE x='0000000800000000'
--#
SELECT rowid, x FROM t1 WHERE a=22
--#
SELECT a FROM t1 WHERE rowid > 34359738368 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 34359738368 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 34359738368 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 34359738368 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 34359738368 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 34359738368 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 34359738368 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 34359738368 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 34359738368 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 34359738368 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 34359738368 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 34359738368 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 34359738368 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 34359738368 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 34359738368 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 34359738368 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 34359738368 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 34359738368 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 34359738368 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 34359738368 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=65536
--#
SELECT rowid, a FROM t1 WHERE x='0000000000010000'
--#
SELECT rowid, x FROM t1 WHERE a=62
--#
SELECT a FROM t1 WHERE rowid > 65536 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 65536 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 65536 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 65536 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 65536 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 65536 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 65536 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 65536 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 65536 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 65536 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 65536 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 65536 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 65536 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 65536 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 65536 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 65536 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 65536 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 65536 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 65536 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 65536 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=268435456
--#
SELECT rowid, a FROM t1 WHERE x='0000000010000000'
--#
SELECT rowid, x FROM t1 WHERE a=40
--#
SELECT a FROM t1 WHERE rowid > 268435456 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 268435456 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 268435456 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 268435456 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 268435456 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 268435456 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 268435456 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 268435456 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 268435456 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 268435456 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 268435456 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 268435456 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 268435456 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 268435456 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 268435456 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 268435456 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 268435456 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 268435456 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 268435456 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 268435456 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-140737488355328
--#
SELECT rowid, a FROM t1 WHERE x='ffff800000000000'
--#
SELECT rowid, x FROM t1 WHERE a=44
--#
SELECT a FROM t1 WHERE rowid > -140737488355328 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -140737488355328 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -140737488355328 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -140737488355328 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -140737488355328 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -140737488355328 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -140737488355328 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -140737488355328 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -140737488355328 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -140737488355328 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -140737488355328 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -140737488355328 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -140737488355328 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -140737488355328 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -140737488355328 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -140737488355328 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -140737488355328 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -140737488355328 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -140737488355328 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -140737488355328 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=1099511627776
--#
SELECT rowid, a FROM t1 WHERE x='0000010000000000'
--#
SELECT rowid, x FROM t1 WHERE a=19
--#
SELECT a FROM t1 WHERE rowid > 1099511627776 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 1099511627776 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 1099511627776 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 1099511627776 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 1099511627776 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 1099511627776 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 1099511627776 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 1099511627776 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 1099511627776 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 1099511627776 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 1099511627776 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 1099511627776 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 1099511627776 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 1099511627776 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 1099511627776 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 1099511627776 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 1099511627776 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 1099511627776 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 1099511627776 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 1099511627776 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid > 9223372036854775807 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 9223372036854775807 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 9223372036854775807 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 9223372036854775807 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 9223372036854775807 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 9223372036854775807 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 9223372036854775807 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 9223372036854775807 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 9223372036854775807 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 9223372036854775807 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 9223372036854775807 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 9223372036854775807 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 9223372036854775807 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 9223372036854775807 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 9223372036854775807 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 9223372036854775807 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 9223372036854775807 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 9223372036854775807 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 9223372036854775807 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 9223372036854775807 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=32768
--#
SELECT rowid, a FROM t1 WHERE x='0000000000008000'
--#
SELECT rowid, x FROM t1 WHERE a=50
--#
SELECT a FROM t1 WHERE rowid > 32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 32768 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 32768 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 32768 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 32768 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-36028797018963968
--#
SELECT rowid, a FROM t1 WHERE x='ff80000000000000'
--#
SELECT rowid, x FROM t1 WHERE a=64
--#
SELECT a FROM t1 WHERE rowid > -36028797018963968 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -36028797018963968 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -36028797018963968 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -36028797018963968 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -36028797018963968 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -36028797018963968 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -36028797018963968 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -36028797018963968 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -36028797018963968 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -36028797018963968 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -36028797018963968 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -36028797018963968 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -36028797018963968 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -36028797018963968 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -36028797018963968 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -36028797018963968 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -36028797018963968 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -36028797018963968 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -36028797018963968 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -36028797018963968 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=65535
--#
SELECT rowid, a FROM t1 WHERE x='000000000000ffff'
--#
SELECT rowid, x FROM t1 WHERE a=48
--#
SELECT a FROM t1 WHERE rowid > 65535 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 65535 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 65535 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 65535 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 65535 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 65535 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 65535 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 65535 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 65535 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 65535 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 65535 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 65535 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 65535 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 65535 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 65535 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 65535 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 65535 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 65535 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 65535 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 65535 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=4294967295
--#
SELECT rowid, a FROM t1 WHERE x='00000000ffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=14
--#
SELECT a FROM t1 WHERE rowid > 4294967295 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 4294967295 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 4294967295 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 4294967295 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 4294967295 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 4294967295 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 4294967295 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 4294967295 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 4294967295 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 4294967295 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 4294967295 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 4294967295 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 4294967295 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 4294967295 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 4294967295 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 4294967295 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 4294967295 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 4294967295 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 4294967295 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 4294967295 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=1099511627775
--#
SELECT rowid, a FROM t1 WHERE x='000000ffffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=57
--#
SELECT a FROM t1 WHERE rowid > 1099511627775 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 1099511627775 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 1099511627775 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 1099511627775 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 1099511627775 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 1099511627775 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 1099511627775 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 1099511627775 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 1099511627775 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 1099511627775 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 1099511627775 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 1099511627775 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 1099511627775 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 1099511627775 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 1099511627775 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 1099511627775 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 1099511627775 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 1099511627775 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 1099511627775 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 1099511627775 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-8388608
--#
SELECT rowid, a FROM t1 WHERE x='ffffffffff800000'
--#
SELECT rowid, x FROM t1 WHERE a=37
--#
SELECT a FROM t1 WHERE rowid > -8388608 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -8388608 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -8388608 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -8388608 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -8388608 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -8388608 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -8388608 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -8388608 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -8388608 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -8388608 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -8388608 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -8388608 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -8388608 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -8388608 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -8388608 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -8388608 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -8388608 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -8388608 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -8388608 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -8388608 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=549755813888
--#
SELECT rowid, a FROM t1 WHERE x='0000008000000000'
--#
SELECT rowid, x FROM t1 WHERE a=35
--#
SELECT a FROM t1 WHERE rowid > 549755813888 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 549755813888 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 549755813888 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 549755813888 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 549755813888 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 549755813888 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 549755813888 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 549755813888 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 549755813888 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 549755813888 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 549755813888 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 549755813888 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 549755813888 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 549755813888 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 549755813888 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 549755813888 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 549755813888 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 549755813888 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 549755813888 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 549755813888 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=8388607
--#
SELECT rowid, a FROM t1 WHERE x='00000000007fffff'
--#
SELECT rowid, x FROM t1 WHERE a=18
--#
SELECT a FROM t1 WHERE rowid > 8388607 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 8388607 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 8388607 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 8388607 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 8388607 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 8388607 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 8388607 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 8388607 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 8388607 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 8388607 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 8388607 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 8388607 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 8388607 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 8388607 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 8388607 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 8388607 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 8388607 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 8388607 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 8388607 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 8388607 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-3
--#
SELECT rowid, a FROM t1 WHERE x='fffffffffffffffd'
--#
SELECT rowid, x FROM t1 WHERE a=52
--#
SELECT a FROM t1 WHERE rowid > -3 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -3 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -3 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -3 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -3 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -3 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -3 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -3 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -3 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -3 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -3 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -3 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -3 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -3 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -3 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -3 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -3 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -3 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -3 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -3 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=0
--#
SELECT rowid, a FROM t1 WHERE x='0000000000000000'
--#
SELECT rowid, x FROM t1 WHERE a=59
--#
SELECT a FROM t1 WHERE rowid > 0 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 0 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 0 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 0 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 0 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 0 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 0 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 0 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 0 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 0 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 0 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 0 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 0 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 0 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 0 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 0 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 0 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 0 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 0 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 0 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-1
--#
SELECT rowid, a FROM t1 WHERE x='ffffffffffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=38
--#
SELECT a FROM t1 WHERE rowid > -1 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -1 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -1 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -1 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -1 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -1 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -1 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -1 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -1 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -1 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -1 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -1 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -1 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -1 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -1 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -1 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -1 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -1 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -1 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -1 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-2
--#
SELECT rowid, a FROM t1 WHERE x='fffffffffffffffe'
--#
SELECT rowid, x FROM t1 WHERE a=33
--#
SELECT a FROM t1 WHERE rowid > -2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -2 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -2 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -2 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -2 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -2 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -2 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -2 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -2 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=2097152
--#
SELECT rowid, a FROM t1 WHERE x='0000000000200000'
--#
SELECT rowid, x FROM t1 WHERE a=42
--#
SELECT a FROM t1 WHERE rowid > 2097152 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 2097152 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 2097152 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 2097152 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 2097152 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 2097152 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 2097152 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 2097152 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 2097152 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 2097152 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 2097152 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 2097152 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 2097152 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 2097152 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 2097152 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 2097152 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 2097152 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 2097152 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 2097152 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 2097152 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=128
--#
SELECT rowid, a FROM t1 WHERE x='0000000000000080'
--#
SELECT rowid, x FROM t1 WHERE a=49
--#
SELECT a FROM t1 WHERE rowid > 128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 128 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 128 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 128 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 128 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=255
--#
SELECT rowid, a FROM t1 WHERE x='00000000000000ff'
--#
SELECT rowid, x FROM t1 WHERE a=30
--#
SELECT a FROM t1 WHERE rowid > 255 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 255 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 255 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 255 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 255 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 255 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 255 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 255 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 255 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 255 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 255 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 255 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 255 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 255 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 255 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 255 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 255 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 255 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 255 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 255 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-2147483648
--#
SELECT rowid, a FROM t1 WHERE x='ffffffff80000000'
--#
SELECT rowid, x FROM t1 WHERE a=11
--#
SELECT a FROM t1 WHERE rowid > -2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -2147483648 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -2147483648 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -2147483648 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -2147483648 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=34359738367
--#
SELECT rowid, a FROM t1 WHERE x='00000007ffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=39
--#
SELECT a FROM t1 WHERE rowid > 34359738367 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 34359738367 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 34359738367 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 34359738367 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 34359738367 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 34359738367 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 34359738367 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 34359738367 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 34359738367 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 34359738367 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 34359738367 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 34359738367 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 34359738367 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 34359738367 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 34359738367 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 34359738367 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 34359738367 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 34359738367 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 34359738367 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 34359738367 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-549755813889
--#
SELECT rowid, a FROM t1 WHERE x='ffffff7fffffffff'
--#
SELECT rowid, x FROM t1 WHERE a=58
--#
SELECT a FROM t1 WHERE rowid > -549755813889 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -549755813889 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -549755813889 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -549755813889 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -549755813889 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -549755813889 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -549755813889 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -549755813889 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -549755813889 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -549755813889 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -549755813889 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -549755813889 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -549755813889 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -549755813889 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -549755813889 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -549755813889 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -549755813889 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -549755813889 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -549755813889 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -549755813889 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-32768
--#
SELECT rowid, a FROM t1 WHERE x='ffffffffffff8000'
--#
SELECT rowid, x FROM t1 WHERE a=32
--#
SELECT a FROM t1 WHERE rowid > -32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -32768 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -32768 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -32768 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -32768 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -32768 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -32768 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -32768 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -32768 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=2147483647
--#
SELECT rowid, a FROM t1 WHERE x='000000007fffffff'
--#
SELECT rowid, x FROM t1 WHERE a=20
--#
SELECT a FROM t1 WHERE rowid > 2147483647 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 2147483647 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 2147483647 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 2147483647 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 2147483647 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 2147483647 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 2147483647 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 2147483647 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 2147483647 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 2147483647 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 2147483647 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 2147483647 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 2147483647 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 2147483647 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 2147483647 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 2147483647 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 2147483647 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 2147483647 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 2147483647 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 2147483647 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-129
--#
SELECT rowid, a FROM t1 WHERE x='ffffffffffffff7f'
--#
SELECT rowid, x FROM t1 WHERE a=54
--#
SELECT a FROM t1 WHERE rowid > -129 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -129 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -129 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -129 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -129 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -129 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -129 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -129 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -129 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -129 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -129 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -129 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -129 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -129 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -129 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -129 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -129 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -129 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -129 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -129 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=-128
--#
SELECT rowid, a FROM t1 WHERE x='ffffffffffffff80'
--#
SELECT rowid, x FROM t1 WHERE a=53
--#
SELECT a FROM t1 WHERE rowid > -128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > -128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > -128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > -128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > -128 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= -128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= -128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= -128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= -128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= -128 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < -128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < -128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < -128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < -128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < -128 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= -128 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= -128 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= -128 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= -128 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= -128 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=72057594037927936
--#
SELECT rowid, a FROM t1 WHERE x='0100000000000000'
--#
SELECT rowid, x FROM t1 WHERE a=28
--#
SELECT a FROM t1 WHERE rowid > 72057594037927936 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 72057594037927936 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 72057594037927936 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 72057594037927936 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 72057594037927936 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927936 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927936 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927936 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927936 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 72057594037927936 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 72057594037927936 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 72057594037927936 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 72057594037927936 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 72057594037927936 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 72057594037927936 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927936 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927936 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927936 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927936 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid <= 72057594037927936 ORDER BY x
--#
SELECT * FROM t1 WHERE rowid=2147483648
--#
SELECT rowid, a FROM t1 WHERE x='0000000080000000'
--#
SELECT rowid, x FROM t1 WHERE a=51
--#
SELECT a FROM t1 WHERE rowid > 2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid > 2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid > 2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid > 2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid > 2147483648 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid >= 2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid >= 2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid >= 2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid >= 2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid >= 2147483648 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid < 2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid < 2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid < 2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid < 2147483648 ORDER BY rowid DESC
--#
SELECT a FROM t1 WHERE rowid < 2147483648 ORDER BY x
--#
SELECT a FROM t1 WHERE rowid <= 2147483648 ORDER BY a
--#
SELECT a FROM t1 WHERE rowid <= 2147483648 ORDER BY a DESC
--#
SELECT a FROM t1 WHERE rowid <= 2147483648 ORDER BY rowid
--#
SELECT a FROM t1 WHERE rowid <= 2147483648 ORDER BY rowid DESC
