-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
CREATE TABLE t1(a INT PRIMARY KEY, b) WITHOUT ROWID;
--#
INSERT OR REPLACE INTO t1 VALUES(2, 'three');
--#
UPDATE OR REPLACE t1 SET a=3 WHERE a=2;
--#
SELECT * FROM log ORDER BY rowid;
--#
INSERT INTO t1(a) VALUES(0),(2),(3),(8),(9);
--#
CREATE TRIGGER tr AFTER INSERT ON t3 BEGIN
    INSERT INTO t3 SELECT new.c+1 WHERE new.c<5;
    INSERT INTO t2 SELECT new.c*100+a FROM t1 WHERE a IN (1, 2, 3, 4);
  END;
--#
SELECT c FROM t3 ORDER BY c;;
--#
CREATE TRIGGER tr AFTER INSERT ON t3 BEGIN
    INSERT INTO t3 SELECT new.c+1 WHERE new.c<5;
    INSERT INTO t2 SELECT new.c*10000+xx.a*100+yy.a
                     FROM t1 AS xx, t1 AS yy
                    WHERE xx.a IN (1,2,3,4)
                      AND yy.a IN (2,3,4,5);
  END;
--#
CREATE TRIGGER tr4 AFTER INSERT ON t4 BEGIN
    SELECT 0x2147483648e0e0099 AS y WHERE y;
  END;
--#
CREATE VIEW v0(a) AS SELECT 1234;
--#
CREATE TRIGGER t0001 INSTEAD OF DELETE ON v0 BEGIN
    SELECT old.a;
  END;
--#
SELECT a FROM v0;
--#
DELETE FROM v0;
--#
CREATE TABLE map(k, v);
--#
INSERT INTO map VALUES(1, 'one'), (2, 'two'), (3, 'three'), (4, 'four');
--#
CREATE TRIGGER tr AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET c = v FROM map WHERE k=new.a AND a=new.a;
  END;
--#
SELECT a, c FROM t1 ORDER BY a;
--#
INSERT INTO t1(a) VALUES(2), (3), (4), (5);
--#
CREATE TABLE aux.t3(x, y);
--#
INSERT INTO aux.t3 VALUES('x', 'y');
--#
CREATE TEMP TRIGGER tr2 AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET b = y FROM aux.t3 WHERE a=new.a;
  END;
--#
INSERT INTO t1(a) VALUES(10), (20);
--#
CREATE TABLE link(f, t);
--#
INSERT INTO link VALUES(5, 2), (20, 10), (2, 1);
--#
CREATE TRIGGER tr3 BEFORE DELETE ON t1 BEGIN
    UPDATE t1 SET b=coalesce(old.b,old.c) FROM main.link WHERE a=t AND old.a=f;
  END;
--#
DELETE FROM t1 WHERE a=2;
--#
CREATE TABLE mmm(x, y);
--#
INSERT INTO mmm VALUES(1, 'one');
--#
INSERT INTO mmm VALUES(2, 'two');
--#
INSERT INTO mmm VALUES(3, 'three');
--#
CREATE TABLE aux.mmm(x, y);
--#
INSERT INTO aux.mmm VALUES(1, 'ONE');
--#
INSERT INTO aux.mmm VALUES(2, 'TWO');
--#
INSERT INTO aux.mmm VALUES(3, 'THREE');
--#
CREATE TRIGGER aux.ttt AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET b=y FROM mmm WHERE x=new.a AND a=new.a;
  END;
--#
INSERT INTO t1(a) VALUES (2);
--#
CREATE TABLE t1(k, a, b);
--#
INSERT INTO t1 VALUES('a', 1, 'one');
--#
INSERT INTO t1 VALUES('b', 2, 'two');
--#
INSERT INTO t1 VALUES('c', 3, 'three');
--#
INSERT INTO t1 VALUES('d', 4, 'four');
--#
CREATE VIEW v1 AS SELECT k, a, b AS __hidden__b FROM t1;
--#
CREATE TRIGGER tr1 INSTEAD OF UPDATE ON v1 BEGIN
    INSERT INTO log VALUES(
      '('||old.a||','||old.__hidden__b||')->('||new.a||','||new.__hidden__b||')'
    );
  END;
--#
UPDATE v1 SET a='xyz' WHERE k IN ('a', 'c');
--#
INSERT INTO map VALUES('b', 'twelve');
--#
INSERT INTO map VALUES('d', 'fourteen');
--#
UPDATE v1 SET a=map.v FROM map WHERE v1.k=map.k;
--#
CREATE TRIGGER tr2 AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET b = y FROM aux.t3 WHERE k=new.a;
  END;
--#
ATTACH 'test.db' AS yyy;
--#
PRAGMA trusted_schema=OFF;
--#
CREATE TEMP TABLE temp1(a,b AS (f3(a+1)));
--#
INSERT INTO temp1(a) VALUES(100),(900);
--#
SELECT * FROM temp1;
--#
CREATE TEMP TABLE temp2(a, b, CHECK(f3(b)==b));
--#
INSERT INTO temp2(a,b) VALUES(1,2),('x','y');
--#
SELECT * FROM temp2;
--#
CREATE TEMP TABLE temp3(a, b DEFAULT(f3(31)));
--#
INSERT INTO temp3(a) VALUES(22);
--#
SELECT * FROM temp3;
--#
INSERT INTO t4 VALUES(1,2,3),('a','b','c'),(4,'d',0);
--#
CREATE TEMP TABLE temp4(a,b,c);
--#
INSERT INTO temp4 SELECT * FROM t4;
--#
CREATE INDEX t4a ON t4(a) WHERE f1(c);
--#
SELECT a FROM t4 WHERE f1(c) ORDER BY a;
--#
PRAGMA trusted_schema=ON;
--#
CREATE INDEX t4b ON t4(b) WHERE f2(c);
--#
SELECT b FROM t4 WHERE f2(c) ORDER BY b;
--#
CREATE INDEX temp4a ON temp4(a) WHERE f3(c);
--#
SELECT a FROM temp4 WHERE f2(c) ORDER BY a;
--#
CREATE TABLE t5(a,b,c);
--#
INSERT INTO t5 VALUES(1,2,3),(4,5,6),(7,0,-3);
--#
CREATE TEMP TABLE temp5(a,b,c);
--#
INSERT INTO temp5 SELECT * FROM t5;
--#
CREATE INDEX t5x1 ON t5(a+f1(b));
--#
SELECT * FROM t5 INDEXED BY t5x1 WHERE a+f1(b)=3;
--#
CREATE INDEX t5x2 ON t5(b+f2(c));
--#
SELECT * FROM t5 INDEXED BY t5x2 WHERE b+f2(c)=11;
--#
CREATE INDEX temp5x1 ON temp5(a+f3(b));
--#
SELECT * FROM temp5 INDEXED BY temp5x1 WHERE a+f3(b)=7;
--#
INSERT INTO t1 VALUES(1,2,3),(100,50,75),(-11,22,-33);
--#
CREATE VIEW v1a AS SELECT f3(a+b) FROM t1;
--#
SELECT f3(a+b) FROM t1;
--#
DROP VIEW v1a;
--#
CREATE TEMP VIEW v1a AS SELECT f3(a+b) FROM t1;
--#
SELECT * FROM v1a;
--#
CREATE VIEW v1b AS SELECT f2(b+c) FROM t1;
--#
SELECT f2(b+c) FROM t1;
--#
DROP VIEW v1b;
--#
CREATE TEMP VIEW v1b AS SELECT f2(b+c) FROM t1;
--#
SELECT * FROM v1b;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    INSERT INTO t2(x) SELECT f3(new.a);
  END;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN
    INSERT INTO t2(x) SELECT f2(new.a)+100;
  END;
--#
INSERT INTO t1 VALUES(7,6,5);
--#
CREATE VIEW test41(x) AS SELECT json_extract('{"a":123}','$.a');
--#
SELECT * FROM test41;
--#
SELECT a, b, c FROM t1;
--#
CREATE TABLE t1(a, b AS (f3(a+1)));
--#
CREATE TABLE t2(a,b,c,CHECK(f3(c)==c));
--#
PRAGMA trusted_schema=Off;
--#
CREATE TABLE t2(a,b,c,CHECK(f2(c)==c));
--#
PRAGMA trusted_schema=On;
--#
PRAGMA trusted_schema=off;
--#
CREATE TABLE t3(a,b DEFAULT(f2(25)));
--#
INSERT INTO t3(a) VALUES(1);
--#
INSERT INTO t3(a,b) VALUES(1,2);
--#
CREATE INDEX t4a ON t4(a) WHERE f3(c);
--#
CREATE INDEX t4a ON t4(a) WHERE f2(c);
--#
CREATE INDEX t5x1 ON t5(a+f3(b));
--#
CREATE INDEX t5x1 ON t5(a+f2(b));
--#
CREATE TABLE t1(a, b AS (f1(a+1)), c AS (f2(a+2)));
--#
INSERT INTO t1 VALUES(100),(200);
--#
CREATE TABLE t1(i integer, n numeric, t text, o blob);
--#
SELECT typeof(i), typeof(n), typeof(t), typeof(o) FROM t1;
--#
CREATE TABLE t1(a integer);
--#
INSERT INTO t1 VALUES(120);
--#
INSERT INTO t1 VALUES(-120);
--#
INSERT INTO t1 VALUES(30000);
--#
INSERT INTO t1 VALUES(-30000);
--#
INSERT INTO t1 VALUES(2100000000);
--#
INSERT INTO t1 VALUES(-2100000000);
--#
INSERT INTO t1 VALUES(9000000*1000000*1000000);
--#
INSERT INTO t1 VALUES(-9000000*1000000*1000000);
--#
CREATE TABLE t2(a float);
--#
INSERT INTO t2 VALUES(0.0);
--#
INSERT INTO t2 VALUES(12345.678);
--#
INSERT INTO t2 VALUES(-12345.678);
--#
CREATE TABLE t3(a nullvalue);
--#
SELECT a ISNULL FROM t3;
--#
SELECT a FROM t4;
--#
select rootpage from sqlite_master where name = 't1'
--#
select rootpage from sqlite_master where name = 't2'
--#
select rootpage from sqlite_master where name = 't3'
--#
select rootpage from sqlite_master where name = 't4'
--#
CREATE TABLE t1(
    i1 INTEGER,
    i2 INTEGER,
    n1 NUMERIC,
    n2 NUMERIC,
    t1 TEXT,
    t2 TEXT,
    o1 BLOB,
    o2 BLOB
  );
--#
INSERT INTO t1 VALUES(NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
--#
CREATE TABLE t2(i INTEGER, n NUMERIC, t TEXT, o XBLOBY);
--#
CREATE INDEX t2i1 ON t2(i);
--#
CREATE INDEX t2i2 ON t2(n);
--#
CREATE INDEX t2i3 ON t2(t);
--#
CREATE INDEX t2i4 ON t2(o);
--#
CREATE TABLE t3(i INTEGER, n NUMERIC, t TEXT, o BLOB);
--#
INSERT INTO t3 VALUES(1, 1, 1, 1);
--#
INSERT INTO t3 VALUES(2, 2, 2, 2);
--#
INSERT INTO t3 VALUES(3, 3, 3, 3);
--#
INSERT INTO t3 VALUES('1', '1', '1', '1');
--#
INSERT INTO t3 VALUES('1.0', '1.0', '1.0', '1.0');
--#
CREATE TABLE t4(i INTEGER, n NUMERIC, t VARCHAR(20), o LARGE BLOB);
--#
INSERT INTO t4 VALUES(10, 20, 20, 30);
--#
CREATE TABLE t1(x TEXT PRIMARY KEY);
--#
SELECT * FROM t1 WHERE NOT x=upper(1);
--#
SELECT * FROM t1 WHERE NOT x=add_text_type(1);
--#
SELECT * FROM t1 WHERE NOT x=add_int_type('1');
--#
INSERT INTO t1 VALUES(1.25);
--#
SELECT * FROM t1 WHERE NOT x=add_real_type('1.25');
--#
SELECT * FROM t1 WHERE NOT x=add_text_type(1.25);
--#
SELECT typeof(:V)
--#
SELECT typeof( unhex('') ), length( unhex('') );
--#
SELECT typeof( unhex(' ', ' -') ), length( unhex('-', ' -') );
--#
SELECT typeof(unhex(NULL))
--#
SELECT typeof(unhex(NULL, ' '))
--#
SELECT typeof(unhex('1234', NULL))
--#
SELECT unhex();
--#
SELECT unhex('ABCD', '1234', '');
--#
CREATE TABLE t1_c(e INTEGER PRIMARY KEY, f TEXT);
--#
INSERT INTO t1_a VALUES(1, 'one'), (4, 'four');
--#
INSERT INTO t1_b VALUES(2, 'two'), (5, 'five');
--#
INSERT INTO t1_c VALUES(3, 'three'), (6, 'six');
--#
CREATE VIEW t1 AS 
    SELECT a, b FROM t1_a   UNION ALL
    SELECT c, d FROM t1_b   UNION ALL
    SELECT e, f FROM t1_c;
--#
CREATE TABLE i1(x);
--#
INSERT INTO i1 VALUES(2), (5), (6), (1);
--#
SELECT a, b FROM (
    SELECT a, b FROM t1_a   UNION ALL
    SELECT c, d FROM t1_b   UNION ALL
    SELECT e, f FROM t1_c
  ) ORDER BY a
--#
SELECT a, b FROM t1 ORDER BY a
--#
SELECT a, b FROM i1, t1 WHERE a=x ORDER BY a
--#
CREATE VIEW t1 AS SELECT a, b FROM t1_a UNION ALL SELECT c, c FROM t1_b;
--#
SELECT * FROM (SELECT t1.a, t1.b AS b, t0.c0 FROM t0, t1);
--#
SELECT * FROM (SELECT t1.a, t1.b AS b, t0.c0 FROM t0, t1) WHERE b=2;
--#
INSERT INTO t1 VALUES(1, 'ONE');
--#
INSERT INTO t1 VALUES(2, 'TWO');
--#
INSERT INTO t1 VALUES(3, 'THREE');
--#
WITH s(i) AS (
      SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<3
  )
  SELECT * FROM (
    SELECT 0 AS i UNION ALL SELECT i FROM s UNION ALL SELECT 0
  ), t1 WHERE x=i;
--#
CREATE TABLE t2_a(k INTEGER PRIMARY KEY, v TEXT);
--#
CREATE TABLE t2_b(k INTEGER PRIMARY KEY, v TEXT);
--#
CREATE VIEW t2 AS 
    SELECT * FROM t2_a 
    UNION ALL 
    SELECT * FROM t2_b;
--#
CREATE TRIGGER t2_insert INSTEAD OF INSERT ON t2 BEGIN
    INSERT INTO t2_a SELECT new.k, new.v WHERE (new.k%2)==0;
    INSERT INTO t2_b SELECT new.k, new.v WHERE (new.k%2)==1;
  END;
--#
INSERT INTO t2 VALUES(5, 'v'), (4, 'iv'), (3, 'iii'), (2, 'ii');
--#
SELECT * FROM t1, t2 WHERE x=k;
--#
SELECT * FROM t1 LEFT JOIN t2 ON (x=k);
--#
SELECT x1.*, x2.* FROM t2 AS x1, t2 AS x2 WHERE x1.k=x2.k+1
--#
SELECT * FROM t1, t2 WHERE x=k ORDER BY y;
--#
SELECT * FROM t1, t2 WHERE x=k ORDER BY y||'';
--#
SELECT * FROM t1, t2 WHERE x=k ORDER BY v
--#
SELECT * FROM t1, t2 WHERE x=k ORDER BY v||''
--#
SELECT * FROM t1, t2 WHERE x=k ORDER BY k,v||''
--#
SELECT * FROM t1, t2 ORDER BY +k
--#
SELECT * FROM t1, t2 ORDER BY k
--#
CREATE TABLE t1(c INTEGER PRIMARY KEY, d TEXT);
--#
CREATE TABLE t3_a(k INTEGER PRIMARY KEY, v TEXT);
--#
INSERT INTO t3_a VALUES(2,'ii');
--#
CREATE TABLE t3_b(k INTEGER PRIMARY KEY, v TEXT);
--#
SELECT * FROM t1, t3 ORDER BY k;
--#
INSERT INTO t1_a VALUES(123, 't1_a');
--#
CREATE VIEW t1 AS
    SELECT a, b FROM t1_a
    UNION ALL
    SELECT c, d FROM t1_b;
--#
INSERT INTO t3_a VALUES(456, 't3_a');
--#
SELECT * FROM (SELECT * FROM t1, t3) ORDER BY k;
--#
SELECT * FROM (SELECT * FROM t1, t3), (
    SELECT max(a) OVER () FROM t1
      UNION ALL
    SELECT min(a) OVER () FROM t1
  )
  ORDER BY k;
--#
SELECT * FROM (SELECT * FROM t1, t3), (
    SELECT group_concat(a) OVER (ORDER BY a), 
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a),
           group_concat(a) OVER (ORDER BY a)
    FROM t1
  )
  ORDER BY k;
--#
SELECT * FROM (SELECT * FROM t1, t3) AS o, (
    SELECT * FROM t1 LEFT JOIN t3 ON a=k
  );
--#
INSERT INTO t1_a VALUES(0,NULL);
--#
INSERT INTO t1_b VALUES(5,'five');
--#
INSERT INTO t1_c VALUES(3,'three');
--#
INSERT INTO t1_c VALUES(6,'six');
--#
INSERT INTO t2 VALUES(5,'v');
--#
INSERT INTO t2 VALUES(4,'iv');
--#
INSERT INTO t2 VALUES(3,'iii');
--#
INSERT INTO t2 VALUES(2,'ii');
--#
INSERT INTO t3_a VALUES(4,'iv');
--#
CREATE TABLE t3_b(k INTEG5R PRIMARY KEY, v TEXT);
--#
INSERT INTO t3_b VALUES(NULL,'iii');
--#
INSERT INTO t3_b VALUES(NULL,'v');
--#
CREATE TRIGGER t3_insert INSTEAD OF INSERT ON t3 BEGIN
      INSERT INTO t3_a SELECT new.k, new.v WHERE (new.k%2)==0;
      INSERT INTO t3_b SELECT new.k, new.v WHERE (new.k%2)==1;
  END;
--#
SELECT *, '+' FROM t1 LEFT JOIN t2 ON (a NOT IN(SELECT v FROM t1, t3 WHERE a=k)=NOT EXISTS(SELECT 1 FROM t1 LEFT JOIN t3 ON (a=k)));
--#
SELECT *, '+' FROM t1 LEFT JOIN t3 ON (a NOT IN(SELECT v FROM t1 LEFT JOIN t2 ON (a=k))=k);
--#
INSERT INTO t3 VALUES(5,6);
--#
INSERT INTO t4 VALUES(7,8);
--#
INSERT INTO t5 VALUES(9,10);
--#
WITH x(c) AS (
    SELECT 1000 FROM t1 UNION ALL SELECT 800 FROM t2
  ),
  y(d) AS (
    SELECT  100 FROM t3 UNION ALL SELECT 400 FROM t4
  )
  SELECT * FROM t5, x, y;
--#
WITH c1(x) AS (VALUES(0) UNION ALL SELECT 100+x FROM c1 WHERE x<100 UNION ALL SELECT 1+x FROM c1 WHERE x<1)
  SELECT x, y, '|'
    FROM c1 AS x1, (SELECT x+1 AS y FROM c1 WHERE x<1 UNION ALL SELECT 1+x FROM c1 WHERE 1<x) AS x2
   ORDER BY x, y;
--#
INSERT INTO t1_a VALUES(4,'four');
--#
CREATE VIEW t1 AS 
    SELECT a, b FROM t1_a   UNION ALL
    SELECT c, c FROM t1_b   UNION ALL
    SELECT e, f FROM t1_c;
--#
SELECT t1.a, t1.b, t0.c0 AS c, v0.c0 AS d FROM t0 LEFT JOIN v0 ON v0.c0>'0',t1;
--#
SELECT * FROM (SELECT t1.a, t1.b, t0.c0 AS c, v0.c0 AS d FROM t0 LEFT JOIN v0 ON v0.c0>'0',t1) WHERE b=2;
--#
SELECT * FROM (SELECT t1.a, t1.b, t0.c0 AS c, v0.c0 AS d FROM t0 LEFT JOIN v0 ON v0.c0>'0',t1) WHERE b=2.0;
--#
SELECT * FROM (SELECT t1.a, t1.b, t0.c0 AS c, v0.c0 AS d FROM t0 LEFT JOIN v0 ON v0.c0>'0',t1) WHERE b='2';
--#
WITH s(i) AS (
      SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<3 UNION ALL SELECT 4
  )
  SELECT * FROM s, t1 WHERE x=i;
--#
SELECT * FROM (t1 NATURAL JOIN pragma_table_xinfo('t1_a') NATURAL JOIN t3) t1
                NATURAL JOIN t2 NATURAL JOIN t3
   WHERE rowid ISNULL>0 AND 0%y;
--#
CREATE VIEW v2 AS SELECT * FROM t1, t2;
--#
CREATE VIEW vA AS
    SELECT * FROM v1, (
      SELECT * FROM t1 LEFT JOIN t2 ON (a=c)
    )
    UNION ALL
    SELECT * FROM v1, v2
--#
SELECT 1 FROM vA, vA, vA, vA, vA, vA, vA, vA, vA, vA
--#
CREATE TABLE y1(a INTEGER, b);
--#
CREATE TABLE y2(c INTEGER, d);
--#
CREATE TABLE x3_a(a INTEGER PRIMARY KEY, b TEXT);
--#
CREATE TABLE x3_b(c INTEGER PRIMARY KEY, d TEXT);
--#
SELECT * FROM y1 CROSS JOIN y2 WHERE y1.a=y2.c AND y2.c IN (
    SELECT a FROM x3_a UNION ALL
    SELECT c FROM x3_b ORDER BY 1
  )
--#
CREATE TABLE t1(x,y,z);
--#
CREATE TABLE t3(x,y,z);
--#
SELECT * FROM t1, (
      SELECT x FROM t1 UNION ALL SELECT y FROM t1
    ), t3
--#
CREATE TABLE aux.t3(a INTEGER PRIMARY KEY, b TEXT);
--#
INSERT INTO t1 VALUES(1, 'one'), (2, 'two'), (3, 'three');
--#
INSERT INTO t2 VALUES(10, 'ten'), (11, 'eleven'), (12, 'twelve');
--#
INSERT INTO t3 VALUES(20, 'twenty'), (21, 'twenty-one'), (22, 'twenty-two');
--#
CREATE VIRTUAL TABLE temp.uuu USING unionvtab(
    "VALUES(NULL, 't1', 1, 9),  ('main', 't2', 10, 19), ('aux', 't3', 20, 29)"
  );
--#
PRAGMA table_info(uuu);
--#
SELECT * FROM uuu WHERE rowid = 3;
--#
SELECT * FROM uuu WHERE rowid = 11;
--#
SELECT * FROM uuu WHERE rowid IN (12, 10, 2);
--#
SELECT * FROM uuu WHERE rowid BETWEEN 3 AND 11;
--#
SELECT * FROM uuu WHERE rowid BETWEEN 11 AND 15;
--#
SELECT * FROM uuu WHERE rowid BETWEEN -46 AND 1500;
--#
CREATE TABLE src(db, tbl, min, max);
--#
INSERT INTO src VALUES(NULL, 't1', 1, 9);
--#
INSERT INTO src VALUES('main', 't2', 10, 19);
--#
INSERT INTO src VALUES('aux', 't3', 20, 29);
--#
CREATE VIRTUAL TABLE temp.opp USING unionvtab(src);
--#
SELECT * FROM opp;
--#
CREATE VIRTUAL TABLE temp.qll USING unionvtab(
    'SELECT * FROM src WHERE db!=''xyz'''
  );
--#
SELECT * FROM qll WHERE rowid BETWEEN 10 AND 21;
--#
CREATE TABLE wr1(a, b, c PRIMARY KEY) WITHOUT ROWID;
--#
CREATE VIEW v2 AS SELECT _rowid_, * FROM t1;
--#
CREATE TABLE wr2(a, _rowid_ INTEGER, c PRIMARY KEY) WITHOUT ROWID;
--#
CREATE TABLE wr3(a, b, _rowid_ PRIMARY KEY) WITHOUT ROWID;
--#
CREATE TABLE x1(a BLOB, b);
--#
CREATE TABLE x2(a BLOB, b);
--#
CREATE TEMP TABLE x3(a BLOB, b);
--#
CREATE TABLE aux.y1(one, two, three INTEGER PRIMARY KEY);
--#
CREATE TEMP TABLE y2(one, two, three INTEGER PRIMARY KEY);
--#
CREATE TABLE y3(one, two, three INTEGER PRIMARY KEY);
--#
CREATE TABLE tbl1(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE tbl2(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE tbl3(a INTEGER PRIMARY KEY, b);
--#
WITH ss(ii) AS ( SELECT 1 UNION ALL SELECT ii+1 FROM ss WHERE ii<100 )
  INSERT INTO tbl1 SELECT ii, '1.' || ii FROM ss;
--#
WITH ss(ii) AS ( SELECT 1 UNION ALL SELECT ii+1 FROM ss WHERE ii<100 )
  INSERT INTO tbl2 SELECT ii, '2.' || ii FROM ss;
--#
WITH ss(ii) AS ( SELECT 1 UNION ALL SELECT ii+1 FROM ss WHERE ii<100 )
  INSERT INTO tbl3 SELECT ii, '3.' || ii FROM ss;
--#
CREATE VIRTUAL TABLE temp.uu USING unionvtab(
    "VALUES(NULL,'tbl2', 26, 74), (NULL,'tbl3', 75, 100), (NULL,'tbl1', 1, 25)"
  );
--#
SELECT * FROM uu WHERE rowid = 10;
--#
SELECT * FROM uu WHERE rowid = 25;
--#
SELECT count(*) FROM uu WHERE rowid <= 24
--#
SELECT count(*) FROM uu WHERE rowid <= 25
--#
SELECT count(*) FROM uu WHERE rowid <= 26
--#
SELECT count(*) FROM uu WHERE rowid <= 73
--#
SELECT count(*) FROM uu WHERE rowid <= 74
--#
SELECT count(*) FROM uu WHERE rowid <= 75
--#
SELECT count(*) FROM uu WHERE rowid <= 99
--#
SELECT count(*) FROM uu WHERE rowid <= 100
--#
SELECT count(*) FROM uu WHERE rowid <= 101
--#
SELECT count(*) FROM uu WHERE rowid < 25
--#
SELECT count(*) FROM uu WHERE rowid < 26
--#
SELECT count(*) FROM uu WHERE rowid < 27
--#
SELECT count(*) FROM uu WHERE rowid < 73
--#
SELECT count(*) FROM uu WHERE rowid < 74
--#
SELECT count(*) FROM uu WHERE rowid < 75
--#
SELECT count(*) FROM uu WHERE rowid < 76
--#
SELECT count(*) FROM uu WHERE rowid < 99
--#
SELECT count(*) FROM uu WHERE rowid < 100
--#
SELECT count(*) FROM uu WHERE rowid < 101
--#
SELECT count(*) FROM uu WHERE rowid > 24
--#
SELECT count(*) FROM uu WHERE rowid > 25
--#
SELECT count(*) FROM uu WHERE rowid > 26
--#
SELECT count(*) FROM uu WHERE rowid > 27
--#
SELECT count(*) FROM uu WHERE rowid > 73
--#
SELECT count(*) FROM uu WHERE rowid > 74
--#
SELECT count(*) FROM uu WHERE rowid > 75
--#
SELECT count(*) FROM uu WHERE rowid > 76
--#
SELECT count(*) FROM uu WHERE rowid > 99
--#
SELECT count(*) FROM uu WHERE rowid > 100
--#
SELECT count(*) FROM uu WHERE rowid > 101
--#
SELECT count(*) FROM uu WHERE rowid >= 24
--#
SELECT count(*) FROM uu WHERE rowid >= 25
--#
SELECT count(*) FROM uu WHERE rowid >= 26
--#
SELECT count(*) FROM uu WHERE rowid >= 27
--#
SELECT count(*) FROM uu WHERE rowid >= 73
--#
SELECT count(*) FROM uu WHERE rowid >= 74
--#
SELECT count(*) FROM uu WHERE rowid >= 75
--#
SELECT count(*) FROM uu WHERE rowid >= 76
--#
SELECT count(*) FROM uu WHERE rowid >= 99
--#
SELECT count(*) FROM uu WHERE rowid >= 100
--#
SELECT count(*) FROM uu WHERE rowid >= 101
--#
SELECT count(*) FROM uu WHERE a < 25
--#
SELECT count(*) FROM uu WHERE a < 26
--#
SELECT count(*) FROM uu WHERE a < 27
--#
SELECT count(*) FROM uu WHERE a < 73
--#
SELECT count(*) FROM uu WHERE a < 74
--#
SELECT count(*) FROM uu WHERE a < 75
--#
SELECT count(*) FROM uu WHERE a < 76
--#
SELECT count(*) FROM uu WHERE a < 99
--#
SELECT count(*) FROM uu WHERE a < 100
--#
SELECT count(*) FROM uu WHERE a < 101
--#
SELECT * FROM sl;
--#
SELECT * FROM sl WHERE rowid>-9223372036854775808
--#
SELECT * FROM sl WHERE rowid>=-9223372036854775808
--#
SELECT * FROM sl WHERE rowid<=-9223372036854775808
--#
SELECT * FROM sl WHERE rowid<-9223372036854775808
--#
SELECT * FROM sl WHERE rowid<9223372036854775807
--#
SELECT * FROM sl WHERE rowid<=9223372036854775807
--#
SELECT * FROM sl WHERE rowid>=9223372036854775807
--#
SELECT * FROM sl WHERE rowid>9223372036854775807
--#
SELECT one FROM cc WHERE one>='seven'
--#
SELECT y.one FROM cc AS x, cc AS y WHERE x.one=y.one AND x.rowid>5
--#
SELECT cc.one FROM c4, cc WHERE cc.rowid>c4.rowid
--#
SELECT * FROM cc WHERE two LIKE '6'
--#
CREATE VIRTUAL TABLE u1 USING unionvtab("VALUES(NULL, 't1', 1, 100)");
--#
CREATE VIRTUAL TABLE main.u1 USING unionvtab("VALUES('', 't1', 1, 100)");
--#
CREATE VIRTUAL TABLE aux.u1 USING unionvtab("VALUES('', 't1', 1, 100)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES(NULL, 't555', 1, 100)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES('aux', 't555', 1, 100)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES('xua', 't555', 1, 100)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES('main', 'wr1', 1, 2)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES(NULL, 'v1', 1, 2)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES(NULL, 'v2', 1, 2)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES(NULL, 'wr2', 1, 2)");
--#
CREATE VIRTUAL TABLE temp.u1 USING unionvtab("VALUES(NULL, 'wr3', 1, 2)");
--#
CREATE VIRTUAL TABLE temp.b1 USING unionvtab(1, 2, 3, 4)
--#
CREATE TEMP TABLE xyz(x);
--#
SELECT * FROM uuu
--#
CREATE TABLE t2(a int, b int);
--#
INSERT INTO t2(a,b) VALUES(1,2);
--#
INSERT INTO t2(a,b) VALUES(3,4);
--#
CREATE TABLE t4(a UNIQUE, b, c, UNIQUE(b,c));
--#
INSERT INTO t4 VALUES(NULL, 2, NULL);
--#
CREATE TABLE t5(
      first_column_with_long_name,
      second_column_with_long_name,
      third_column_with_long_name,
      fourth_column_with_long_name,
      fifth_column_with_long_name,
      sixth_column_with_long_name,
      UNIQUE(
        first_column_with_long_name,
        second_column_with_long_name,
        third_column_with_long_name,
        fourth_column_with_long_name,
        fifth_column_with_long_name,
        sixth_column_with_long_name
      )
    );
--#
INSERT INTO t5 VALUES(1,2,3,4,5,6);
--#
CREATE TABLE t1(
       a int PRIMARY KEY,
       b int PRIMARY KEY,
       c text
    );
--#
CREATE TABLE t1(
       a int PRIMARY KEY,
       b int UNIQUE,
       c text
    );
--#
INSERT INTO t1(a,b,c) VALUES(1,2,3)
--#
INSERT INTO t1(a,b,c) VALUES(1,3,4)
--#
INSERT INTO t1(a,b,c) VALUES(3,2,4)
--#
INSERT INTO t1(a,b,c) VALUES(3,4,5)
--#
CREATE UNIQUE INDEX i2 ON t2(a)
--#
INSERT INTO t2 VALUES(1,5)
--#
SELECT * FROM t2 ORDER BY a, b;
--#
CREATE UNIQUE INDEX i2 ON t2(a);
--#
CREATE TABLE t3(
       a int,
       b int,
       c int,
       d int,
       unique(a,c,d)
     );
--#
INSERT INTO t3(a,b,c,d) VALUES(1,2,3,4);
--#
SELECT * FROM t3 ORDER BY a,b,c,d;
--#
INSERT INTO t3(a,b,c,d) VALUES(1,2,3,5);
--#
INSERT INTO t3(a,b,c,d) VALUES(1,4,3,5);
--#
INSERT INTO t4 VALUES(NULL, 3, 4);
--#
INSERT INTO t4 VALUES(2, 2, NULL);
--#
CREATE UNIQUE INDEX i4a ON t4(a,b)
--#
CREATE UNIQUE INDEX i4b ON t4(a,b,c)
--#
CREATE UNIQUE INDEX i4c ON t4(b)
--#
CREATE TABLE err1(a,b,c,UNIQUE(rowid));
--#
CREATE TABLE err1(a,b,c,PRIMARY KEY(rowid));
--#
CREATE UNIQUE INDEX t1y ON t1(y)
--#
CREATE UNIQUE INDEX t1yz ON t1(y,z)
--#
INSERT INTO t1(x,y) VALUES(1,1),(2,2),(3,2),(4,3)
--#
INSERT INTO t1(w,x,y,z) VALUES(1,2,3,4),(2,3,3,4)
--#
INSERT INTO t1 VALUES(1, 'xxx');
--#
UPDATE sqlite_stat1 SET stat = stat || ' unordered'
--#
DELETE FROM sqlite_stat2
--#
DELETE FROM sqlite_stat3
--#
CREATE TABLE t15(a INTEGER PRIMARY KEY, b);
--#
INSERT INTO t15(a,b) VALUES(10,'abc'),(20,'def'),(30,'ghi');
--#
ALTER TABLE t15 ADD COLUMN c;
--#
CREATE INDEX t15c ON t15(c);
--#
INSERT INTO t15(a,b)
      VALUES(5,'zyx'),(15,'wvu'),(25,'tsr'),(35,'qpo');
--#
UPDATE t15 SET c=printf('y%d',a) WHERE c IS NULL;
--#
SELECT a,b,c,'|' FROM t15 ORDER BY a;
--#
CREATE TABLE t16(a INTEGER PRIMARY KEY ON CONFLICT REPLACE, b UNIQUE);
--#
INSERT INTO t16(a,b) VALUES(1,2),(3,4),(5,6);
--#
UPDATE t16 SET a=a;
--#
SELECT * FROM t16 ORDER BY +a;
--#
CREATE INDEX t1x1 ON t1(1) WHERE 3;
--#
UPDATE t1 SET x=2, y=3 WHERE 3;
--#
PRAGMA encoding = 'UTF16';
--#
CREATE TABLE t0(c0 REAL, c1);
--#
INSERT INTO t0(c0,c1) VALUES('xyz',11),('uvw',22);
--#
CREATE INDEX i0 ON t0(c1) WHERE c0 GLOB 3;
--#
CREATE INDEX i1 ON t0(c0,c1) WHERE typeof(c0)='text' AND typeof(c1)='integer';
--#
UPDATE t0 SET c1=345;
--#
CREATE TABLE t0(c0 TEXT);
--#
CREATE INDEX i0 ON t0(0 LIKE COALESCE(c0, 0));
--#
INSERT INTO t0(c0) VALUES (0), (0);
--#
CREATE TABLE t1(
   a TEXT,
   b INTEGER PRIMARY KEY UNIQUE
  );
--#
UPDATE t1 SET a = quote(b) WHERE b>=2;
--#
CREATE TABLE t1(a UNIQUE ON CONFLICT REPLACE, b);
--#
INSERT INTO t1(a,b) VALUES(4,12),(9,13);
--#
CREATE INDEX i0 ON t1(b);
--#
CREATE TRIGGER tr0 DELETE ON t1 BEGIN
    UPDATE t1 SET b = a;
  END;
--#
CREATE TABLE t1 (vkey INTEGER, c5 INTEGER);
--#
INSERT INTO t1 VALUES(3,NULL),(6,-54);
--#
UPDATE t1 SET vkey = 100 WHERE c5 is null;
--#
SELECT * FROM t1 ORDER BY vkey, c5;
--#
UPDATE t1 SET vkey = 100 WHERE NOT (-10*(select min(vkey) from t1) >= c5);
--#
UPDATE t1 SET vkey = 100 WHERE c5 is null OR NOT (-10*(select min(vkey) from t1) >= c5);
--#
CREATE TABLE t2(d INT);
--#
UPDATE t1 SET a=0;
--#
UPDATE test1 SET f2=5 WHERE f1<1
--#
UPDATE sqlite_master SET name='xyz' WHERE name='123'
--#
CREATE TABLE test1(f1 int,f2 int)
--#
UPDATE test1 SET f1=f3*2 WHERE f2==32
--#
UPDATE test1 SET f1=test2.f1*2 WHERE f2==32
--#
UPDATE test1 SET f3=f1*2 WHERE f2==32
--#
UPDATE test1 SET f2=f2*3
--#
UPDATE test1 SET f2=f2/3 WHERE f1<=5
--#
UPDATE test1 SET f2=f2/3 WHERE f1>5
--#
UPDATE test1 SET F2=f1, F1=f2
--#
SELECT * FROM test1 ORDER BY F1
--#
DELETE FROM test1 WHERE f1<=5;
--#
INSERT INTO test1(f1,f2) VALUES(8,88);
--#
INSERT INTO test1(f1,f2) VALUES(8,888);
--#
INSERT INTO test1(f1,f2) VALUES(77,128);
--#
INSERT INTO test1(f1,f2) VALUES(777,128);
--#
SELECT * FROM test1 ORDER BY f1,f2
--#
UPDATE test1 SET f2=f2+1 WHERE f1==8
--#
UPDATE test1 SET f2=f2-1 WHERE f1==8 and f2>800
--#
UPDATE test1 SET f2=f2-1 WHERE f1==8 and f2<800
--#
UPDATE test1 SET f1=f1+1 WHERE f2==128
--#
UPDATE test1 SET f1=f1-1 WHERE f1>100 and f2==128
--#
UPDATE test1 SET f1=f1-1 WHERE f1<=100 and f2==128;
--#
CREATE INDEX idx1 ON test1(f1)
--#
SELECT * FROM test1 WHERE f1==78 ORDER BY f1,f2
--#
SELECT * FROM test1 WHERE f1==778 ORDER BY f1,f2
--#
SELECT * FROM test1 WHERE f1==8 ORDER BY f1,f2
--#
SELECT * FROM test1 WHERE f1==777 ORDER BY f1,f2
--#
SELECT * FROM test1 WHERE f1==77 ORDER BY f1,f2
--#
CREATE INDEX idx1 ON test1(f2)
--#
SELECT * FROM test1 WHERE f2==89 ORDER BY f1,f2
--#
SELECT * FROM test1 WHERE f1==88 ORDER BY f1,f2
--#
SELECT * FROM test1 WHERE f2==88 ORDER BY f1,f2
--#
UPDATE test1 SET f1=f1-1 WHERE f1<=100 and f2==128
--#
CREATE INDEX idx2 ON test1(f2)
--#
CREATE INDEX idx3 ON test1(f1,f2)
--#
UPDATE test1 SET x=11 WHERE f1=1025
--#
UPDATE test1 SET f1=x(11) WHERE f1=1025
--#
UPDATE test1 SET f1=11 WHERE x=1025
--#
UPDATE test1 SET f1=11 WHERE x(f1)=1025
--#
CREATE TABLE t1(
       a integer primary key,
       b UNIQUE, 
       c, d,
       e, f,
       UNIQUE(c,d)
    );
--#
INSERT INTO t1 VALUES(2,3,4,4,6,7);
--#
UPDATE t1 SET e=e+1 WHERE b IN (SELECT b FROM t1);
--#
SELECT b,e FROM t1;
--#
UPDATE t1 SET e=e+1 WHERE a IN (SELECT a FROM t1);
--#
SELECT a,e FROM t1;
--#
UPDATE t1 AS xyz SET e=e+1 WHERE xyz.a IN (SELECT a FROM t1);
--#
UPDATE t1 AS xyz SET e=e+1 WHERE EXISTS(SELECT 1 FROM t1 WHERE t1.a<xyz.a);
--#
INSERT INTO t2 SELECT a+2 FROM t2;
--#
INSERT INTO t2 SELECT a+4 FROM t2;
--#
INSERT INTO t2 SELECT a+8 FROM t2;
--#
INSERT INTO t2 SELECT a+16 FROM t2;
--#
INSERT INTO t2 SELECT a+32 FROM t2;
--#
INSERT INTO t2 SELECT a+64 FROM t2;
--#
INSERT INTO t2 SELECT a+128 FROM t2;
--#
INSERT INTO t2 SELECT a+256 FROM t2;
--#
INSERT INTO t2 SELECT a+512 FROM t2;
--#
INSERT INTO t2 SELECT a+1024 FROM t2;
--#
SELECT count(*) FROM t2 WHERE a=rowid;
--#
UPDATE t2 SET rowid=rowid-1;
--#
SELECT count(*) FROM t2 WHERE a=rowid+1;
--#
UPDATE t2 SET rowid=rowid+10000;
--#
UPDATE t2 SET rowid=rowid-9999;
--#
INSERT INTO t2 SELECT a+2048 FROM t2;
--#
INSERT INTO t2 SELECT a+4096 FROM t2;
--#
INSERT INTO t2 SELECT a+8192 FROM t2;
--#
CREATE TRIGGER t3r1 BEFORE UPDATE on t3 WHEN nosuchcol BEGIN
      SELECT 'illegal WHEN clause';
    END;
--#
CREATE TRIGGER t4r1 AFTER UPDATE on t4 WHEN nosuchcol BEGIN
      SELECT 'illegal WHEN clause';
    END;
--#
UPDATE t1 SET a=1, e=9 WHERE f=6;
--#
UPDATE t1 SET a=1, e=10 WHERE f=7;
--#
UPDATE t1 SET b=2, e=11 WHERE f=6;
--#
UPDATE t1 SET b=2, e=12 WHERE f=7;
--#
UPDATE t1 SET c=3, d=4, e=13 WHERE f=6;
--#
UPDATE t1 SET c=3, d=4, e=14 WHERE f=7;
--#
UPDATE t3 SET a=1;
--#
UPDATE t4 SET a=1;
--#
UPDATE t1 SET b = repeat(b, 100)
--#
CREATE INDEX t3i ON t3(b);
--#
UPDATE t3 SET c=1 WHERE b=?
--#
UPDATE t3 SET c=1 WHERE rowid=?
--#
CREATE TABLE t4(a PRIMARY KEY, b, c) WITHOUT ROWID;
--#
CREATE INDEX t4c ON t4(c);
--#
INSERT INTO t4 VALUES(2, 3, 4);
--#
UPDATE t4 SET c=c+2 WHERE c>2;
--#
SELECT a, c FROM t4 ORDER BY a;
--#
CREATE UNIQUE INDEX b1c ON b1(c);
--#
INSERT INTO b1 VALUES(1, 'a', 1);
--#
INSERT INTO b1 VALUES(2, 'b', 15);
--#
INSERT INTO b1 VALUES(3, 'c', 3);
--#
INSERT INTO b1 VALUES(4, 'd', 4);
--#
INSERT INTO b1 VALUES(5, 'e', 5);
--#
INSERT INTO b1 VALUES(6, 'f', 6);
--#
INSERT INTO b1 VALUES(7, 'g', 7);
--#
UPDATE OR REPLACE b1 SET c=c+10 WHERE a BETWEEN 4 AND 7;
--#
SELECT * FROM b1 ORDER BY a;
--#
CREATE INDEX c1d ON c1(d, b);
--#
CREATE UNIQUE INDEX c1c ON c1(c, b);
--#
INSERT INTO c1 VALUES(1, 'a', 1,  1);
--#
INSERT INTO c1 VALUES(2, 'a', 15, 2);
--#
INSERT INTO c1 VALUES(3, 'a', 3,  3);
--#
INSERT INTO c1 VALUES(4, 'a', 4,  4);
--#
INSERT INTO c1 VALUES(5, 'a', 5,  5);
--#
INSERT INTO c1 VALUES(6, 'a', 6,  6);
--#
INSERT INTO c1 VALUES(7, 'a', 7,  7);
--#
UPDATE OR REPLACE c1 SET c=c+10 WHERE d BETWEEN 4 AND 7;
--#
SELECT * FROM c1 ORDER BY a;
--#
DROP INDEX c1d;
--#
DROP INDEX c1c;
--#
CREATE INDEX c1d ON c1(d);
--#
CREATE UNIQUE INDEX c1c ON c1(c);
--#
CREATE TABLE x1(a INTEGER PRIMARY KEY, b, c);
--#
CREATE INDEX x1c ON x1(b, c);
--#
INSERT INTO x1 VALUES(1, 'a', 1);
--#
INSERT INTO x1 VALUES(2, 'a', 2);
--#
INSERT INTO x1 VALUES(3, 'a', 3);
--#
UPDATE x1 SET c=c+1 WHERE b='a';
--#
CREATE TABLE d1(a,b);
--#
CREATE INDEX d1b ON d1(a);
--#
CREATE INDEX d1c ON d1(b);
--#
INSERT INTO d1 VALUES(1,2);
--#
UPDATE d1 SET a = a+2 WHERE a>0 OR b>0;
--#
SELECT * FROM d1;
--#
CREATE UNIQUE INDEX t1x1 ON t1(x) WHERE x IS NOT NULL;
--#
CREATE INDEX t1x2 ON t1(y);
--#
SELECT quote(x), quote(y), '|' FROM t1;
--#
UPDATE OR REPLACE t1 SET x=1;
--#
DROP TABLE IF EXISTS b1; DROP TABLE IF EXISTS c1;
--#
SELECT a, repeat(b, 100) FROM t2
--#
EXPLAIN UPDATE x1 SET c=c+1 WHERE b='a'
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b INTEGER, c INTEGER) WITHOUT ROWID;
--#
INSERT INTO t2 VALUES(4, 5, 6);
--#
DROP TABLE IF EXISTS chng;
--#
CREATE TABLE chng(a INTEGER, b INTEGER, c INTEGER);
--#
INSERT INTO chng VALUES(1, 100, 1000);
--#
INSERT INTO chng VALUES(7, 700, 7000);
--#
UPDATE t2 SET b = chng.b, c = chng.c FROM chng WHERE chng.a = t2.a;
--#
UPDATE t2 SET (b, c) = (SELECT b, c FROM chng WHERE a=t2.a) 
    WHERE a IN (SELECT a FROM chng);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b INTEGER, c TEXT) WITHOUT ROWID;
--#
INSERT INTO t3 VALUES(2, 2, 'two');
--#
INSERT INTO t3 VALUES(3, 3, 'three');
--#
INSERT INTO t4 VALUES('five');
--#
UPDATE t3 SET c=x FROM t4;
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b INTEGER, c INTEGER) ;
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b INTEGER, c TEXT) ;
--#
DROP TABLE IF EXISTS m1;
--#
DROP TABLE IF EXISTS m2;
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY, b TEXT, c TEXT);
--#
CREATE TABLE m1(x INTEGER PRIMARY KEY, y TEXT);
--#
CREATE TABLE m2(u INTEGER PRIMARY KEY, v TEXT);
--#
INSERT INTO t5 VALUES(1, 'one', 'ONE');
--#
INSERT INTO t5 VALUES(2, 'two', 'TWO');
--#
INSERT INTO t5 VALUES(3, 'three', 'THREE');
--#
INSERT INTO t5 VALUES(4, 'four', 'FOUR');
--#
INSERT INTO m1 VALUES(1, 'i');
--#
INSERT INTO m1 VALUES(2, 'ii');
--#
INSERT INTO m1 VALUES(3, 'iii');
--#
INSERT INTO m2 VALUES(1, 'I');
--#
INSERT INTO m2 VALUES(3, 'II');
--#
INSERT INTO m2 VALUES(4, 'III');
--#
UPDATE t5 SET b=y, c=v FROM m1 LEFT JOIN m2 ON (x=u) WHERE x=a;
--#
UPDATE t1 SET b=sum(a) FROM t0;
--#
SELECT * FROM t0, t1;
--#
CREATE TABLE t1(x INT);  INSERT INTO t1 VALUES(1);
--#
CREATE TABLE t2(y INT);  INSERT INTO t2 VALUES(2);
--#
WITH t1 AS (SELECT y+100 AS x FROM t2) 
    UPDATE t1 SET x=(SELECT x FROM t1);
--#
SELECT x, y FROM t1, t2;
--#
WITH t1 AS (SELECT y+100 AS x FROM t2)
    UPDATE t1 SET x=x+y FROM t2;
--#
CREATE VIEW t2 AS SELECT a FROM t1 UNION ALL SELECT a FROM t1;
--#
CREATE TABLE t3(b,c);
--#
INSERT INTO t3(b,c) VALUES(1,2);
--#
UPDATE t3 SET (c,b) = (SELECT 3,4) FROM t1, t2;
--#
UPDATE t5 SET b=1 FROM t5;
--#
UPDATE t5 AS apples SET b=1 FROM t5 AS apples;
--#
WITH data(k, v) AS (
      VALUES(3, 'thirty'), (1, 'ten')
    )
    UPDATE t1 SET z=v FROM data WHERE x=k;
--#
CREATE TABLE t3(k, v);
--#
INSERT INTO t3 VALUES(5,   'v');
--#
INSERT INTO t3 VALUES(12, 'xii');
--#
INSERT INTO t2 VALUES(2, 12);
--#
INSERT INTO t2 VALUES(3, 5);
--#
UPDATE t1 SET y=v FROM t2, t3 WHERE t1.x=t2.a AND t3.k=t2.b;
--#
WITH data(k, v) AS (
      VALUES(1, 'seven'), (1, 'eight'), (2, 'eleven'), (2, 'twelve')
    )
    UPDATE t1 SET z=v FROM data WHERE x=k;
--#
CREATE TRIGGER v1tr INSTEAD OF UPDATE ON v1 BEGIN
      UPDATE t1 SET y=new.y, z=new.z WHERE x=new.x;
    END;
--#
WITH data(k, v) AS (
      VALUES(3, 'thirteen'), (3, 'fourteen'), (4, 'fifteen'), (4, 'sixteen')
    )
    UPDATE v1 SET z=v FROM data WHERE x=k;
--#
WITH data(k, v) AS (
      VALUES(3, 'thirty'), (1, 'ten')
    )
    UPDATE o1 SET z=v FROM data WHERE (1+x+w*2)=k;
--#
SELECT * FROM o1;
--#
UPDATE o1 SET y=v FROM t2, t3 WHERE (1+o1.w*2+o1.x)=t2.a AND t3.k=t2.b;
--#
WITH data(k, v) AS (
      VALUES(1, 'seven'), (1, 'eight'), (2, 'eleven'), (2, 'twelve')
    )
    UPDATE o1 SET z=v FROM data WHERE (1+w*2+x)=k;
--#
CREATE VIEW w1 AS SELECT * FROM o1;
--#
CREATE TRIGGER w1tr INSTEAD OF UPDATE ON w1 BEGIN
      UPDATE o1 SET y=new.y, z=new.z WHERE w=new.w AND x=new.x;
    END;
--#
WITH data(k, v) AS (
      VALUES(3, 'thirteen'), (3, 'fourteen'), (4, 'fifteen'), (4, 'sixteen')
    )
    UPDATE w1 SET z=v FROM data WHERE (1+w*2+x)=k;
--#
SELECT * FROM w1;
--#
CREATE TABLE data1(x, y);
--#
INSERT INTO data1 VALUES
    (1, 'eleven'), (1, 'twenty-one'), (2, 'twelve'), (2, 'twenty-two'),
    (3, 'thirteen'), (3, 'twenty-three'), (4, 'fourteen'), (4, 'twenty-four');
--#
UPDATE x1 SET b=y FROM data1 WHERE a=x ORDER BY a LIMIT 3;
--#
UPDATE x1 SET b=b||y FROM data1 WHERE a=x ORDER BY b LIMIT 3;
--#
UPDATE x1 SET b=y FROM data1 WHERE (u*2+v)=x ORDER BY u, v LIMIT 3;
--#
UPDATE x1 SET b=b||y FROM data1 WHERE (u*2+v)=x ORDER BY b LIMIT 3;
--#
CREATE TABLE data(x, y, z);
--#
CREATE VIEW t1 AS SELECT * FROM data;
--#
CREATE TRIGGER t1_insert INSTEAD OF INSERT ON t1 BEGIN
    INSERT INTO data VALUES(new.x, new.y, new.z);
  END;
--#
CREATE TRIGGER t1_update INSTEAD OF UPDATE ON t1 BEGIN
    INSERT INTO log VALUES(old.z || '->' || new.z);
  END;
--#
CREATE TABLE log(t TEXT);
--#
INSERT INTO t1 VALUES(1, 'i',   'one');
--#
INSERT INTO t1 VALUES(2, 'ii',  'two');
--#
INSERT INTO t1 VALUES(3, 'iii', 'three');
--#
INSERT INTO t1 VALUES(4, 'iv',  'four');
--#
WITH input(k, v) AS (
      VALUES(3, 'thirty'), (1, 'ten')
  )
  UPDATE t1 SET z=v FROM input WHERE x=k;
--#
INSERT INTO x1 VALUES(1, 1, 1);
--#
INSERT INTO x1 VALUES(2, 2, 2);
--#
INSERT INTO x1 VALUES(3, 3, 3);
--#
INSERT INTO x1 VALUES(4, 4, 4);
--#
INSERT INTO x1 VALUES(5, 5, 5);
--#
CREATE TABLE map(o, t);
--#
INSERT INTO map VALUES(3, 30), (4, 40), (1, 10);
--#
UPDATE x1 SET a=t FROM map WHERE a=o;
--#
SELECT * FROM x1 ORDER BY a;
--#
CREATE TABLE x2(a, b, c);
--#
UPDATE t1 SET a = 1 FROM (
      SELECT * FROM t1
  )
--#
UPDATE t1 SET a = 1 FROM (
      SELECT * FROM t1 UNION ALL SELECT * FROM t1
  )
--#
INSERT INTO t1(a) VALUES(11),(22),(33),(44),(55);
--#
CREATE VIEW t2(b,c) AS SELECT a, COUNT(*) OVER () FROM t1;
--#
CREATE TRIGGER t2r1 INSTEAD OF UPDATE ON t2 BEGIN
    INSERT INTO t3(x,y) VALUES(new.b,new.c);
  END;
--#
UPDATE t2 SET c=t1.a FROM t1 WHERE t2.b=t1.a;
--#
UPDATE x1 SET b=b||b ORDER BY b;
--#
UPDATE x1 SET b=b||y FROM data1 WHERE a=x ORDER BY b;
--#
CREATE TABLE x1(o, n);
--#
INSERT INTO x1 VALUES(1, 11);
--#
INSERT INTO x1 VALUES(2, 12);
--#
INSERT INTO x1 VALUES(3, 13);
--#
INSERT INTO x1 VALUES(4, 14);
--#
UPDATE t1 SET x=n FROM x1 WHERE x=o;
--#
SELECT x, y, z FROM t1 ORDER BY 1;
--#
INSERT INTO x1 VALUES(11, 21);
--#
INSERT INTO x1 VALUES(12, 22);
--#
INSERT INTO x1 VALUES(13, 23);
--#
INSERT INTO x1 VALUES(14, 24);
--#
INSERT INTO x1 VALUES(21, 31);
--#
INSERT INTO x1 VALUES(22, 32);
--#
INSERT INTO x1 VALUES(23, 33);
--#
INSERT INTO x1 VALUES(24, 34);
--#
INSERT INTO x1 VALUES(31, 32);
--#
INSERT INTO x1 VALUES(33, 34);
--#
UPDATE OR REPLACE t1 SET x=n FROM x1 WHERE x=o;
--#
INSERT INTO t1 VALUES(33, 'ii', 'two');
--#
INSERT INTO t1 VALUES(35, 'iv', 'four');
--#
CREATE TABLE x2(o, n, zz);
--#
INSERT INTO x2 VALUES(32, 41, 'four');
--#
INSERT INTO x2 VALUES(33, 42, 'three');
--#
UPDATE OR IGNORE t1 SET x=n, z=zz FROM x2 WHERE x=o;
--#
UPDATE OR REPLACE t1 SET x=n, z=zz FROM x2 WHERE x=o;
--#
CREATE TABLE u1(a, b, c, PRIMARY KEY(b, c)) WITHOUT ROWID;
--#
INSERT INTO u1 VALUES(0, 0, 0);
--#
INSERT INTO u1 VALUES(1, 0, 1);
--#
INSERT INTO u1 VALUES(2, 1, 0);
--#
INSERT INTO u1 VALUES(3, 1, 1);
--#
CREATE TABLE map(f, t);
--#
INSERT INTO map VALUES(0, 10);
--#
INSERT INTO map VALUES(1, 11);
--#
UPDATE u1 SET c=t FROM map WHERE c=f;
--#
SELECT * FROM u1 ORDER BY a;
--#
UPDATE u1 SET b=t FROM map WHERE b=f;
--#
CREATE TABLE map2(o1, o2, n1, n2);
--#
INSERT INTO map2 VALUES
    (10, 10, 50, 50), (10, 11, 50, 60), 
    (11, 10, 60, 50), (11, 11, 60, 60);
--#
UPDATE u1 SET b=n1, c=n2 FROM map2 WHERE b=o1 AND c=o2;
--#
UPDATE aux.g1 SET c=101 FROM main.g1;
--#
SELECT * FROM aux.g1;
--#
UPDATE g1 SET c=101 FROM g1 AS g2;
--#
SELECT * FROM g1;
--#
INSERT INTO map VALUES('a', 111);
--#
INSERT INTO map VALUES('c', 112);
--#
INSERT INTO map VALUES('eleven', 12);
--#
INSERT INTO map VALUES('eleventyone', 112);
--#
UPDATE p1 SET a=t FROM map WHERE b=f;
--#
UPDATE c1 SET y=t FROM map WHERE x=f;
--#
UPDATE t5 SET b=y, c=v FROM m2 RIGHT JOIN m1 ON (x=u) WHERE x=a;
--#
CREATE TABLE t1(a INT PRIMARY KEY, b INT, c INT);
--#
INSERT INTO t1(a) VALUES(1),(2),(8),(19);
--#
CREATE TABLE c1(x INTEGER PRIMARY KEY, b INT);
--#
INSERT INTO c1(x,b) VALUES(1,1),(8,8),(17,17),(NULL,NULL);
--#
CREATE TABLE c2(x INT,c INT);
--#
INSERT INTO c2(x,c) VALUES(2,2),(8,8),(NULL,NULL);
--#
UPDATE t1 SET b=c1.b, c=c2.c
    FROM dual, c1 NATURAL RIGHT JOIN c2
   WHERE x=a;
--#
CREATE TRIGGER AFTER INSERT ON t2 BEGIN
    UPDATE t1 SET b=c1.b, c=c2.c
      FROM dual, c1 NATURAL RIGHT JOIN c2
     WHERE x=a;
  END;
--#
CREATE TABLE t2(x,y,z PRIMARY KEY) WITHOUT ROWID;
--#
INSERT INTO t2 VALUES(89,-89,6);
--#
CREATE TABLE t1(a INT,b TEXT,c TEXT,d REAL) STRICT;
--#
INSERT INTO t1 VALUES(1,'xyz','def',4.5);
--#
CREATE TRIGGER t1tr BEFORE UPDATE ON t1 BEGIN
    INSERT INTO t1(a,b) VALUES(1000,'uvw');
    UPDATE t1 SET b=NULL FROM (SELECT CAST(a AS varchar) FROM t1 ORDER BY b) NATURAL LEFT FULL JOIN t1 AS text;
  END;
--#
UPDATE t1 SET b=b|100;
--#
CREATE TABLE t1(abc INT, def INT);
--#
INSERT INTO dual(dummy) VALUES('X');
--#
UPDATE t1
      SET (abc, def)=(SELECT  x, 123)
      FROM dual LEFT JOIN (SELECT 789 AS 'x' FROM dual) AS d2
      LIMIT 2
--#
CREATE TRIGGER tr1 BEFORE UPDATE ON t1 BEGIN
        INSERT INTO log VALUES(old.z || '->' || new.z);
      END;
--#
CREATE TRIGGER tr2 AFTER UPDATE ON t1 BEGIN
        INSERT INTO log VALUES(old.y || '->' || new.y);
      END;
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    UPDATE t1 SET a=x FROM t2 WHERE c=z;
  END;
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
      UPDATE t2 SET x=a FROM t1 WHERE c=z;
    END;
--#
INSERT INTO t1 VALUES(NULL, NULL, 1), (NULL, NULL, 3);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT, c DEFAULT 0);
--#
CREATE UNIQUE INDEX t1x1 ON t1(b);
--#
INSERT INTO t1(a,b) VALUES(1,2) ON CONFLICT DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(1,99),(99,2) ON CONFLICT DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(2,3) ON CONFLICT(a) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(2,99) ON CONFLICT(a) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(3,4) ON CONFLICT(b) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(99,4) ON CONFLICT(b) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(5,6) ON CONFLICT(b COLLATE binary) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(1,2),(3,2),(4,20),(5,20)
         ON CONFLICT(b) WHERE b>10 DO NOTHING;
--#
SELECT *, 'x' FROM t1 ORDER BY b, a;
--#
CREATE TABLE t2(a TEXT UNIQUE, b INT DEFAULT 1);
--#
INSERT INTO t2(a) VALUES('one'),('two'),('three');
--#
INSERT INTO t2(a) VALUES('one'),('one'),('three'),('four')
      ON CONFLICT(a) DO UPDATE SET b=b+1;
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y INT UNIQUE);
--#
INSERT INTO t1(x,y) SELECT 1,2 WHERE true
    ON CONFLICT(x) DO UPDATE SET y=max(t1.y,excluded.y) AND true;
--#
CREATE TABLE t1(b UNIQUE, a INT PRIMARY KEY) WITHOUT ROWID;
--#
INSERT OR IGNORE INTO t1(a) VALUES('1') ON CONFLICT(a) DO NOTHING;
--#
INSERT OR IGNORE INTO t1(a) VALUES('1'),(1) ON CONFLICT(a) DO NOTHING;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b INT, c INT, d INT, e INT);
--#
CREATE UNIQUE INDEX t1e ON t1(e);
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,2,33,44,5)
    ON CONFLICT(e) DO UPDATE SET c=excluded.c;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,2,33,44,5)
    ON CONFLICT(a) DO UPDATE SET c=excluded.c;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,2,33,44,5)
    ON CONFLICT(b) DO UPDATE SET c=excluded.c;
--#
CREATE TABLE t1(a INT, b INT, c INT, d INT, e INT);
--#
CREATE TABLE t1(a INT PRIMARY KEY, b INT, c INT, d INT, e INT) WITHOUT ROWID;
--#
CREATE TABLE t0(c0 REAL UNIQUE, c1);
--#
CREATE UNIQUE INDEX test800i0 ON t0(0 || c1);
--#
INSERT INTO t0(c0, c1) VALUES (1, 2),  (2, 1);
--#
INSERT INTO t0(c0) VALUES (1) ON CONFLICT(c0) DO UPDATE SET c1=excluded.c0;
--#
CREATE VIEW t1(a) AS SELECT 1;
--#
CREATE TRIGGER t1r1 INSTEAD OF INSERT ON t1 BEGIN
     SELECT 2;
  END;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY ON CONFLICT REPLACE, b UNIQUE);
--#
INSERT INTO t1(b) VALUES(22);
--#
INSERT INTO t1 VALUES(2,22) ON CONFLICT (b) DO NOTHING;
--#
CREATE UNIQUE INDEX t1x ON t1(b+3);
--#
INSERT INTO t1 VALUES
    (11, printf('%.9000c','a')),
    (11, printf('%.9000c','a')),
    (33, printf('%.9000c','b')),
    (33, printf('%.9000c','b'));
--#
CREATE TABLE t2(x INT UNIQUE, y TEXT);
--#
CREATE TRIGGER r1 BEFORE UPDATE ON t2 BEGIN
    SELECT raise(ABORT,'Incorrect old.y value passed to trigger!')
     WHERE old.y != new.y;
    /* ^^^ This trigger will fire and cause the ABORT if the problem has
    ** not been fixed, or if there is a regression. */
  END;
--#
INSERT INTO t2(x, y) SELECT x, y FROM t1
   WHERE true
   ON CONFLICT (x) DO UPDATE SET y = excluded.y;
--#
INSERT INTO t1(a,b) VALUES(5,6) ON CONFLICT(x) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(5,6) ON CONFLICT(c) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(5,6) ON CONFLICT(b COLLATE nocase) DO NOTHING;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b INT, c DEFAULT 0);
--#
CREATE UNIQUE INDEX t1x1 ON t1(a+b);
--#
INSERT INTO t1(a,b) VALUES(7,8) ON CONFLICT(a+b) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(8,7),(9,6) ON CONFLICT(a+b) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(8,7),(9,6) ON CONFLICT(a) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(9,10) ON CONFLICT(a+(+b)) DO NOTHING;
--#
CREATE UNIQUE INDEX t1x1 ON t1(b) WHERE b>10;
--#
INSERT INTO t1(a,b) VALUES(1,2),(3,2) ON CONFLICT(b) DO NOTHING;
--#
INSERT INTO t1(a,b) VALUES(1,2),(3,2) ON CONFLICT(b) WHERE b!=10 DO NOTHING;
--#
INSERT INTO t1 VALUES(3) ON CONFLICT(x) DO NOTHING;
--#
CREATE TABLE t0(c0 PRIMARY KEY, c1, c2 UNIQUE) WITHOUT ROWID;
--#
INSERT OR FAIL INTO t0(c2) VALUES (0), (NULL)
    ON CONFLICT(c2) DO UPDATE SET c1 = c0;
--#
INSERT INTO t1(a,b) VALUES(1,2) ON CONFLICT(b+?1) DO NOTHING;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b int, c DEFAULT 0);
--#
INSERT INTO t1(a,b) VALUES(1,2),(3,4);
--#
INSERT INTO t1(a,b) VALUES(1,8),(2,11),(3,1)
    ON CONFLICT(a) DO UPDATE SET b=excluded.b, c=c+1 WHERE t1.b<excluded.b;
--#
SELECT *, 'x' FROM t1 ORDER BY a;
--#
CREATE TABLE t1(a INT PRIMARY KEY, b int, c DEFAULT 0) WITHOUT ROWID;
--#
WITH nx(a,b) AS (VALUES(1,8),(2,11),(3,1),(2,15),(1,4),(1,99))
  INSERT INTO t1(a,b) SELECT a, b FROM nx WHERE true
    ON CONFLICT(a) DO UPDATE SET b=excluded.b, c=c+1 WHERE t1.b<excluded.b;
--#
WITH nx(a,b) AS (VALUES(1,8),(2,11),(3,1),(2,15),(1,4),(1,99))
  INSERT INTO main.t1 AS t2(a,b) SELECT a, b FROM nx WHERE true
    ON CONFLICT(a) DO UPDATE SET b=excluded.b, c=t2.c+1 WHERE t2.b<excluded.b;
--#
CREATE TABLE record(x TEXT, y TEXT);
--#
CREATE TRIGGER r1 BEFORE INSERT ON t1 BEGIN
    INSERT INTO record(x,y)
        VALUES('before-insert',format('%d,%d,%d',new.a,new.b,new.c));
  END;
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
    INSERT INTO record(x,y)
        VALUES('after-insert',printf('%d,%d,%d',new.a,new.b,new.c));
  END;
--#
CREATE TRIGGER r3 BEFORE UPDATE ON t1 BEGIN
    INSERT INTO record(x,y)
        VALUES('before-update',format('%d,%d,%d/%d,%d,%d',
                                      old.a,old.b,old.c,new.a,new.b,new.c));
  END;
--#
CREATE TRIGGER r4 AFTER UPDATE ON t1 BEGIN
    INSERT INTO record(x,y)
        VALUES('after-update',printf('%d,%d,%d/%d,%d,%d',
                                      old.a,old.b,old.c,new.a,new.b,new.c));
  END;
--#
DELETE FROM record;
--#
INSERT INTO t1(a,b) VALUES(1,2)
    ON CONFLICT(a) DO UPDATE SET c=t1.c+1;
--#
SELECT * FROM record
--#
SELECT * FROM record;
--#
INSERT INTO t1(a,b) VALUES(1,2)
    ON CONFLICT(a) DO UPDATE SET c=c+1 WHERE c<0;
--#
WITH nx(a,b) AS (VALUES(1,8),(2,11),(3,1),(2,15),(1,4),(1,99))
  INSERT INTO t1 AS t2(a,b) SELECT a, b FROM nx WHERE true
    ON CONFLICT(a) DO UPDATE SET b=excluded.b, c=t1.c+1 WHERE t1.b<excluded.b;
--#
CREATE TABLE t1(k int, v text);
--#
CREATE UNIQUE INDEX x1 ON t1(k, v);
--#
INSERT INTO t1 VALUES(0, 'abcdefghij')
      ON CONFLICT(k,v) DO NOTHING;
--#
INSERT INTO t1 VALUES(0, 'abcdefghij')
      ON CONFLICT(v,k) DO NOTHING;
--#
CREATE TABLE excluded(a INT, b INT, c INT DEFAULT 0);
--#
CREATE UNIQUE INDEX excludedab ON excluded(a,b);
--#
INSERT INTO excluded(a,b) VALUES(1,2),(1,2),(3,4),(1,2),(5,6),(3,4)
    ON CONFLICT(b,a) DO UPDATE SET c=excluded.c+1;
--#
SELECT *, 'x' FROM excluded ORDER BY a;
--#
INSERT INTO excluded AS base(a,b,c) VALUES(1,2,8),(1,2,3)
    ON CONFLICT(b,a) DO UPDATE SET c=excluded.c+1 WHERE base.c<excluded.c;
--#
INSERT INTO t1 VALUES(0,'abcdefghij')
     ON CONFLICT(k) DO NOTHING;
--#
INSERT INTO t1 VALUES(0,'abcdefghij')
     ON CONFLICT(v) DO NOTHING;
--#
INSERT INTO t1 VALUES(1, NULL, 'one');
--#
INSERT INTO t1 VALUES(2, NULL, 'two');
--#
INSERT INTO t1 VALUES(3, NULL, 'three');
--#
INSERT INTO t1 VALUES(1, NULL, 'xyz') ON CONFLICT DO NOTHING;
--#
INSERT INTO t1 VALUES(4, NULL, 'two') ON CONFLICT DO NOTHING;
--#
INSERT INTO t1 VALUES(4, NULL, 'two') ON CONFLICT (c) DO UPDATE SET b = 1;
--#
INSERT INTO t1 VALUES(2, NULL, 'zero') ON CONFLICT (a) DO UPDATE SET b=2;
--#
INSERT INTO t1 VALUES(2, NULL, 'zero') ON CONFLICT (a) 
      DO UPDATE SET (b, c) = (SELECT 'x', 'y');
--#
INSERT INTO t1 VALUES(1, NULL, NULL) ON CONFLICT (a) 
      DO UPDATE SET (c, a) = ('four', 4);
--#
SELECT * FROM t1 ORDER BY 1;
--#
INSERT INTO xyz VALUES(10, 1, 1, 'one');
--#
SELECT * FROM xyz;
--#
INSERT INTO abc VALUES(1, 'one', 'two');
--#
INSERT INTO abc VALUES(1, 'one', 1);
--#
INSERT INTO abc VALUES(2, 'two', 2);
--#
INSERT INTO abc VALUES(3, 'xyz', 3);
--#
INSERT INTO abc VALUES(4, 'XYZ', 4);
--#
INSERT INTO t1 VALUES(1, 1, 'one');
--#
INSERT INTO t1 VALUES(2, 2, 'two');
--#
INSERT OR REPLACE INTO t1 VALUES(1, 2, 'two') ON CONFLICT(b) DO NOTHING;
--#
INSERT INTO t1 VALUES(2, 2, 2);
--#
INSERT OR REPLACE INTO t1 VALUES(3, 1, 1) ON CONFLICT(b) DO NOTHING;
--#
INSERT OR REPLACE INTO t1 VALUES(3, 2, 2) ON CONFLICT(c) DO NOTHING;
--#
INSERT OR REPLACE INTO t1 VALUES(3, 1, 1) ON CONFLICT(b) 
      DO UPDATE SET b=b||'x';
--#
INSERT OR REPLACE INTO t1 VALUES(3, 2, 2) ON CONFLICT(c) 
      DO UPDATE SET c=c||'x';
--#
INSERT INTO t1 VALUES('a', 1, 1, 1);
--#
INSERT INTO t1 VALUES('b', 2, 2, 2);
--#
INSERT INTO t1 VALUES('c', 3, 3, 1) ON CONFLICT(z) 
      DO UPDATE SET w = excluded.w;
--#
INSERT INTO t1 VALUES('c', 2, 2, 3) ON CONFLICT(y, x) 
      DO UPDATE SET w = w||w;
--#
INSERT INTO t1 VALUES('c', 2, 2, 3) ON CONFLICT(y, x) 
      DO UPDATE SET w = w||t1.w;
--#
INSERT INTO t1 AS tbl VALUES('c', 2, 2, 3) ON CONFLICT(y, x) 
      DO UPDATE SET w = w||tbl.w;
--#
INSERT INTO excluded VALUES('a', 1, 1, 1);
--#
INSERT INTO excluded VALUES('b', 2, 2, 2);
--#
INSERT INTO excluded VALUES('hello', 1, 1, NULL) ON CONFLICT(x, "a b")
      DO UPDATE SET w=excluded.w;
--#
SELECT * FROM excluded;
--#
CREATE TABLE v(x INTEGER);
--#
CREATE TABLE hist(x INTEGER PRIMARY KEY, cnt INTEGER);
--#
CREATE TRIGGER vt AFTER INSERT ON v BEGIN
    INSERT INTO hist VALUES(new.x, 1) ON CONFLICT(x) DO
      UPDATE SET cnt=cnt+1;
  END;
--#
INSERT INTO v VALUES(1), (4), (1), (5), (5), (8), (9), (1);
--#
SELECT * FROM hist;
--#
INSERT INTO t1 VALUES(2, NULL, 'zero') ON CONFLICT (a) 
      DO UPDATE SET c = 'one';
--#
CREATE TABLE w1(a INT PRIMARY KEY, x, y);
--#
CREATE UNIQUE INDEX w1expr ON w1(('x' || x));
--#
INSERT INTO w1 VALUES(2, 'one', NULL)
    ON CONFLICT (('x' || x) COLLATE nocase) DO NOTHING;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,3,4,5)
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
SELECT a,b,c,d,e FROM t1;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,4,5)
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,4,5)
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,3,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,3,4,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,4,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,4,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(a) DO UPDATE SET b='a'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e'
      ON CONFLICT(a) DO UPDATE SET b='a';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e'
      ON CONFLICT(a) DO UPDATE SET b='a';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(e) DO UPDATE SET b='e'
      ON CONFLICT(a) DO UPDATE SET b='a';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(a) DO UPDATE SET b='a1'
      ON CONFLICT(a) DO UPDATE SET b='a2'
      ON CONFLICT(a) DO UPDATE SET b='a3'
      ON CONFLICT(a) DO UPDATE SET b='a4'
      ON CONFLICT(a) DO UPDATE SET b='a5'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT(a) DO UPDATE SET b='a1'
      ON CONFLICT(a) DO UPDATE SET b='a2'
      ON CONFLICT(a) DO UPDATE SET b='a3'
      ON CONFLICT(a) DO UPDATE SET b='a4'
      ON CONFLICT(a) DO UPDATE SET b='a5'
      ON CONFLICT(e) DO UPDATE SET b='e';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,4,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,4,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,4,95)
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,94,95)
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO NOTHING
      ON CONFLICT(d) DO NOTHING
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(c) DO NOTHING
      ON CONFLICT(d) DO NOTHING
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,4,95)
      ON CONFLICT(c) DO NOTHING
      ON CONFLICT(d) DO NOTHING
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,94,95)
      ON CONFLICT(c) DO NOTHING
      ON CONFLICT(d) DO NOTHING
      ON CONFLICT DO UPDATE set b='x';
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO NOTHING;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,93,94,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO NOTHING;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,94,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO NOTHING;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(91,NULL,3,4,95)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO NOTHING;
--#
INSERT INTO t1(a,b,c,d,e) VALUES(1,NULL,93,4,5)
      ON CONFLICT(c) DO UPDATE SET b='c'
      ON CONFLICT(d) DO UPDATE SET b='d'
      ON CONFLICT DO NOTHING;
--#
CREATE TABLE t2(a, b, c REAL, d, e, PRIMARY KEY(a,b)) WITHOUT ROWID;
--#
CREATE TABLE t1(aa INTEGER PRIMARY KEY, bb INT);
--#
INSERT INTO t1 VALUES(11,22);
--#
CREATE UNIQUE INDEX t1bb ON t1(bb);
--#
REPLACE INTO t1 VALUES(11,33)
    ON CONFLICT(bb) DO UPDATE SET aa = 44
    ON CONFLICT(bb) DO UPDATE SET aa = 44;
--#
SELECT * FROM t1 NOT INDEXED;
--#
SELECT * FROM t1 INDEXED BY t1bb;
--#
CREATE TABLE t1(aa INTEGER PRIMARY KEY, bb INT, cc INT);
--#
INSERT INTO t1 VALUES(10,21,32),(11,22,33),(12,23,34);
--#
CREATE UNIQUE INDEX t1cc ON t1(cc);
--#
REPLACE INTO t1 VALUES(11,44,55)
    ON CONFLICT(bb) DO UPDATE SET aa = 99
    ON CONFLICT(cc) DO UPDATE SET aa = 99
    ON CONFLICT(bb) DO UPDATE SET aa = 99;
--#
SELECT * FROM t1 NOT INDEXED ORDER BY +aa;
--#
SELECT * FROM t1 INDEXED BY t1bb ORDER BY +aa;
--#
SELECT * FROM t1 INDEXED BY t1cc ORDER BY +aa;
--#
INSERT INTO t2(a,b,c,e,d) VALUES(1,2,3,4,5)
      ON CONFLICT(c) DO UPDATE SET b=''
      ON CONFLICT((SELECT t2 FROM nosuchtable)) DO NOTHING;
--#
CREATE TABLE t1(a PRIMARY KEY, b, c, d, UNIQUE(b, c));
--#
INSERT INTO t1 VALUES(2, 2, 2, 2);
--#
INSERT INTO t1 VALUES(3, 2, 2, NULL) ON CONFLICT(b, c) DO
       UPDATE SET d=d+1;
--#
INSERT INTO t2 VALUES('c', 'd')
--#
ATTACH 'file:test.db2?vfs=tvfs2' AS aux;
--#
PRAGMA main.journal_mode = PERSIST;
--#
ATTACH 'file:test.db2?mode=rw' AS aux
--#
CREATE TABLE t1(
      id INTEGER PRIMARY KEY,
      spacer TEXT,
      a TEXT COLLATE utf16_aligned,
      b TEXT COLLATE utf16_unaligned
    );
--#
INSERT INTO t1(a) VALUES("abc");
--#
INSERT INTO t1(a) VALUES("defghi");
--#
INSERT INTO t1(a) VALUES("jklmnopqrstuv");
--#
INSERT INTO t1(a) VALUES("wxyz0123456789-");
--#
UPDATE t1 SET b=a||'-'||a;
--#
INSERT INTO t1(a,b) SELECT a||b, b||a FROM t1;
--#
INSERT INTO t1(a,b) VALUES('one','two');
--#
INSERT INTO t1(a,b) SELECT a, b FROM t1;
--#
UPDATE t1 SET spacer = CASE WHEN rowid&1 THEN 'x' ELSE 'xx' END;
--#
CREATE INDEX t1i1 ON t1(spacer, b);
--#
CREATE INDEX t1i2 ON t1(spacer, a);
--#
SELECT hex(ltrim(x'6efcda'));
--#
CREATE TABLE t1(
    a INTEGER PRIMARY KEY,
    b ANY,
    c INT AS (b+1),                          --- See "2024-04-09" block
    CHECK( typeof(b)!='integer' OR b>a-5 )   --- comment below
  );
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
  INSERT INTO t1(a,b) SELECT x, randomblob(600) FROM c;
--#
SELECT count(*), sum(a), sum(length(b)) FROM t1;
--#
VACUUM main INTO 'out.db';
--#
CREATE TABLE t2(name TEXT);
--#
INSERT INTO t2 VALUES(':memory:');
--#
VACUUM main INTO (SELECT name FROM t2);
--#
VACUUM INTO 'test.db2';
--#
VACUUM INTO 'out.db';
--#
VACUUM INTO 'out2.db';
--#
VACUUM main INTO ':memory:';
--#
VACUUM INTO null;
--#
VACUUM INTO x;
--#
VACUUM INTO t1.nosuchcol;
--#
VACUUM INTO main.t1.nosuchcol;
--#
VACUUM INTO target2()
--#
VACUUM INTO target()
--#
INSERT INTO t1 VALUES(19);
--#
SELECT count(*), sum(a), sum(length(b)) FROM t1
--#
INSERT INTO t1 VALUES(NULL,randstr(10,100),randstr(5,50));
--#
INSERT INTO t1 VALUES(123456,randstr(10,100),randstr(5,50));
--#
INSERT INTO t1 SELECT NULL, b||'-'||rowid, c||'-'||rowid FROM t1;
--#
CREATE UNIQUE INDEX i2 ON t1(c,a);
--#
CREATE TABLE t5 AS SELECT * FROM t1;
--#
CREATE TABLE t6 AS SELECT * FROM t1;
--#
CREATE TABLE t7 AS SELECT * FROM t1;
--#
INSERT INTO t7 VALUES(1234567890,'hello','world');
--#
SELECT * FROM t7 WHERE a=1234567890
--#
INSERT INTO t7 SELECT * FROM t6;
--#
SELECT count(*) FROM t7;
--#
PRAGMA empty_result_callbacks=on;
--#
CREATE TABLE "abc abc"(a, b, c);
--#
INSERT INTO "abc abc" VALUES(1, 2, 3);
--#
select * from "abc abc";
--#
DELETE FROM "abc abc";
--#
INSERT INTO "abc abc" VALUES(X'00112233', NULL, NULL);
--#
select count(*) from "abc abc" WHERE a = X'00112233';
--#
CREATE TABLE t1(t);
--#
CREATE TABLE t2(t);
--#
CREATE TABLE t3(t);
--#
pragma integrity_check;
--#
PRAGMA auto_vacuum = 1
--#
DROP TABLE 'abc abc';
--#
CREATE TABLE autoinc(a INTEGER PRIMARY KEY AUTOINCREMENT, b);
--#
INSERT INTO autoinc(b) VALUES('hi');
--#
INSERT INTO autoinc(b) VALUES('there');
--#
DELETE FROM autoinc;
--#
INSERT INTO autoinc(b) VALUES('one');
--#
INSERT INTO autoinc(b) VALUES('two');
--#
INSERT INTO t8 VALUES('a', 'b');
--#
INSERT INTO t8 VALUES('c', 'd');
--#
CREATE TABLE Test (TestID int primary key);
--#
INSERT INTO Test VALUES (NULL);
--#
CREATE VIEW viewTest AS SELECT * FROM Test;
--#
CREATE TABLE tempTest (TestID int primary key, Test2 int NULL);
--#
INSERT INTO tempTest SELECT TestID, 1 FROM Test;
--#
DROP TABLE Test;
--#
CREATE TABLE Test(TestID int primary key, Test2 int NULL);
--#
INSERT INTO Test SELECT * FROM tempTest;
--#
DROP TABLE tempTest;
--#
INSERT INTO t1 SELECT a+1, randomblob(500) FROM t1;      -- 2
--#
INSERT INTO t1 SELECT a+2, randomblob(500) FROM t1;      -- 4
--#
INSERT INTO t1 SELECT a+4, randomblob(500) FROM t1;      -- 8
--#
INSERT INTO t1 SELECT a+8, randomblob(500) FROM t1;      -- 16
--#
CREATE TABLE t6(x PRIMARY KEY COLLATE cmp, y) WITHOUT ROWID;
--#
CREATE INDEX t6y ON t6(y);
--#
INSERT INTO t6 VALUES('i', 'one');
--#
INSERT INTO t6 VALUES('ii', 'one');
--#
INSERT INTO t6 VALUES('iii', 'one');
--#
INSERT INTO t2 VALUES('out there');
--#
pragma auto_vacuum=1;
--#
create table t(a, b);
--#
insert into t values(1, 2);
--#
pragma auto_vacuum=0;
--#
vacuum;
--#
pragma page_size
--#
SELECT a, b FROM t1 WHERE a<=10
--#
INSERT INTO t1 VALUES(1, 2, 3, NULL);
--#
UPDATE t1 SET d = randomblob(1000);
--#
CREATE TABLE t1(
      c000, c001, c002, c003, c004, c005, c006, c007, c008, c009,
      c010, c011, c012, c013, c014, c015, c016, c017, c018, c019,
      c020, c021, c022, c023, c024, c025, c026, c027, c028, c029,
      c030, c031, c032, c033, c034, c035, c036, c037, c038, c039,
      c040, c041, c042, c043, c044, c045, c046, c047, c048, c049,
      c050, c051, c052, c053, c054, c055, c056, c057, c058, c059,
      c060, c061, c062, c063, c064, c065, c066, c067, c068, c069,
      c070, c071, c072, c073, c074, c075, c076, c077, c078, c079,
      c080, c081, c082, c083, c084, c085, c086, c087, c088, c089,
      c090, c091, c092, c093, c094, c095, c096, c097, c098, c099,
      c100, c101, c102, c103, c104, c105, c106, c107, c108, c109,
      c110, c111, c112, c113, c114, c115, c116, c117, c118, c119,
      c120, c121, c122, c123, c124, c125, c126, c127, c128, c129,
      c130, c131, c132, c133, c134, c135, c136, c137, c138, c139,
      c140, c141, c142, c143, c144, c145, c146, c147, c148, c149
    );
--#
CREATE TABLE t2(
      c000, c001, c002, c003, c004, c005, c006, c007, c008, c009,
      c010, c011, c012, c013, c014, c015, c016, c017, c018, c019,
      c020, c021, c022, c023, c024, c025, c026, c027, c028, c029,
      c030, c031, c032, c033, c034, c035, c036, c037, c038, c039,
      c040, c041, c042, c043, c044, c045, c046, c047, c048, c049,
      c050, c051, c052, c053, c054, c055, c056, c057, c058, c059,
      c060, c061, c062, c063, c064, c065, c066, c067, c068, c069,
      c070, c071, c072, c073, c074, c075, c076, c077, c078, c079,
      c080, c081, c082, c083, c084, c085, c086, c087, c088, c089,
      c090, c091, c092, c093, c094, c095, c096, c097, c098, c099,
      c100, c101, c102, c103, c104, c105, c106, c107, c108, c109,
      c110, c111, c112, c113, c114, c115, c116, c117, c118, c119,
      c120, c121, c122, c123, c124, c125, c126, c127, c128, c129,
      c130, c131, c132, c133, c134, c135, c136, c137, c138, c139,
      c140, c141, c142, c143, c144, c145, c146, c147, c148, c149
    );
--#
CREATE TABLE main.t1(a,b);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
    INSERT INTO t1(a,b) SELECT x, randomblob(1000) FROM c;
--#
CREATE TEMP TABLE ttemp(x,y);
--#
INSERT INTO ttemp SELECT * FROM t1;
--#
ATTACH 'test3.db' AS x3;
--#
CREATE TABLE x2.t2(c,d);
--#
CREATE TABLE x3.t3(e,f);
--#
DELETE FROM t1 WHERE (rowid%3)!=0;
--#
DELETE FROM t2 WHERE (rowid%4)!=0;
--#
DELETE FROM t3 WHERE (rowid%5)!=0;
--#
PRAGMA x2.integrity_check;
--#
PRAGMA x3.integrity_check;
--#
VACUUM main;
--#
VACUUM x2;
--#
VACUUM x3;
--#
VACUUM temp;
--#
CREATE TABLE t1(i INTEGER PRIMARY KEY, j UNIQUE);
--#
WITH s(i) AS (
      VALUES(1) UNION ALL SELECT i+1 FROM s WHERE i<1000
    )
    INSERT INTO t1 SELECT NULL, randomblob(100) FROM s;
--#
VACUUM olaf;
--#
CREATE TABLE t1(x,b);
--#
CREATE INDEX x1 ON t1(x);
--#
CREATE INDEX x2 ON t1(x);
--#
CREATE INDEX x3 ON t1(x);
--#
INSERT INTO t1 SELECT 2,'';
--#
INSERT INTO t1 VALUES(2, randomblob(1200));
--#
WITH s(i) AS (
      SELECT 8000 UNION ALL SELECT i+1 FROM s WHERE i<10000
  )
  INSERT INTO tx SELECT i, randomblob(i) FROM s;
--#
SELECT sum(length(b)) FROM tx;
--#
PRAGMA cache_size = -2000;
--#
WITH r(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM r WHERE i<100000
  )
  INSERT INTO t1 SELECT randomblob(100),randomblob(100),randomblob(100) FROM r;
--#
SELECT count(*) FROM t1 WHERE +a IS NOT NULL
--#
INSERT INTO x1 VALUES(1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 4);
--#
DELETE FROM x1
--#
INSERT INTO x1 VALUES(1, 1, 1), (2, 2, 2), (3, 3, 3) UNION ALL SELECT 4, 4, 4;
--#
INSERT INTO x1 
  VALUES(1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 4), (5, 5, 5) 
  UNION ALL SELECT 6, 6, 6;
--#
INSERT INTO x1 
  VALUES(1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 4)
  UNION ALL SELECT 6, 6, 6;
--#
INSERT INTO x1 VALUES(1, 1, 1), (2, 2, 2), (3, 3, 3) UNION ALL SELECT 6, 6, 6;
--#
INSERT INTO x1 VALUES
      (1, 1, 1), 
      (2, 2, 2), 
      (3, 3, 3), 
      (4, 4, 4), 
      (5, 5, 5), 
      (6, 6, 6), 
      (7, 7, 7), 
      (8, 8, 8), 
      (9, 9, 9), 
      (10, 10, 10)
--#
INSERT INTO x1 VALUES
      (1, 1, 1), 
      (2, 2, 2), 
      (3, 3, 3), 
      (4, 4, 4), 
      (5, 5, 5), 
      (6, 6, 6), 
      (7, 7, 7), 
      (8, 8, 8), 
      (9, 9, 9), 
      (10, 10, 10)
      UNION ALL 
      SELECT 5, 12, 12
      ORDER BY 1
--#
CREATE TABLE y1(x, y);
--#
INSERT INTO y1 VALUES(1, 2), (3, 4), (row_number() OVER (), 5);
--#
INSERT INTO y1 VALUES(1, 2), (3, 4), (row_number() OVER (), 6)
    , (row_number() OVER (), 7)
--#
CREATE TABLE x1(a PRIMARY KEY, b) WITHOUT ROWID;
--#
INSERT INTO x1 VALUES
        (1, 1),
        (2, (SELECT * FROM  (VALUES('a'), ('b'), ('c'), ('d')) ))
--#
INSERT INTO x1 VALUES
        (1, 1),
        (2, 2),
        (3, 3),
        (4, 4),
        (5, (SELECT * FROM  (VALUES('a'), ('b'), ('c'), ('d')) ))
--#
INSERT INTO x1 VALUES
        (1, (SELECT * FROM  (VALUES('a'), ('b'), ('c'), ('d'), ('e')) ))
--#
CREATE VIEW v1 AS VALUES(1, 2, 3), (4, 5, 6), (7, 8, 9);
--#
INSERT INTO t1 VALUES(1), (2);
--#
SELECT ( VALUES( x ), ( x ) ) FROM t1;
--#
INSERT INTO t1 VALUES('x'), ('y');
--#
SELECT * FROM t1, (VALUES(1), (2))
--#
WITH x1(a, b) AS (
    VALUES(1, 2), ('a', 'b')
  )
  SELECT * FROM x1 one, x1 two
--#
INSERT INTO t1 VALUES('d'), (NULL), (123)
--#
VALUES(456), (123), (NULL) UNION ALL SELECT 122 ORDER BY 1
--#
VALUES (1, 2), (3, 4), (
    ( SELECT column1 FROM ( VALUES (5, 6), (7, 8) ) ),
    ( SELECT max(column2) FROM ( VALUES (5, 1), (7, 6) ) )
  )
--#
INSERT INTO a2(a) VALUES(3),(4);
--#
INSERT INTO ft VALUES('one'), ('two');
--#
INSERT INTO t1 SELECT 1, 2 UNION ALL VALUES(3, 4), (5, 6);
--#
INSERT INTO t1 VALUES('xyz');
--#
SELECT (
      VALUES( (max(substr('abc', 1, 1), x)) ),
      (123),
      (456)
      )
  FROM t1;
--#
PRAGMA encoding = utf16;
--#
INSERT INTO t1 VALUES
    (17, 'craft'),
    (16, 'urtlek' IN(1,2,3));
--#
INSERT INTO t1 VALUES(1,2),(3,4),(5,6),
     (7,row_number()OVER()),
     (9,10), (11,12), (13,14), (15,16);
--#
SELECT * FROM t1 ORDER BY a, b;
--#
INSERT INTO t1 VALUES
     (1,row_number()OVER()),
     (2,3), (4,5), (6,7);
--#
INSERT INTO t1 VALUES
     (1,2),(3,4),
     (5,row_number()OVER()),
     (7,8),(9,10),(11,12),
     (13,row_number()OVER()),
     (15,16),(17,18),(19,20),(21,22);
--#
CREATE TABLE t1 AS SELECT * FROM (VALUES(1,2), (3,4 IN (1,2,3)));
--#
SELECT * FROM t1 LEFT JOIN (VALUES(33,44),(55,66)) AS t2 ON a=b;
--#
SELECT * FROM (VALUES(33,44),(55,66)) AS t2 RIGHT JOIN t1 ON a=b;
--#
SELECT *, '|' FROM t1 FULL JOIN (VALUES(33,44),(55,66)) AS t2 ON a=b
  ORDER BY +column1
--#
SELECT *, '|' FROM (VALUES(33,44),(55,66)) AS t2 FULL JOIN t1 ON a=b
  ORDER BY +column1
--#
CREATE TABLE t1(a,b);              INSERT INTO t1 VALUES(1,2);
--#
CREATE TABLE t2(column1,column2);  INSERT INTO t2 VALUES(11,22),(33,44);
--#
CREATE TABLE t3(d,e);              INSERT INTO t3 VALUES(3,4);
--#
SELECT *
    FROM t1 CROSS JOIN (VALUES(11,22),(33,44)) FULL JOIN t3 ON a=d
   ORDER BY +d, +column1;
--#
SELECT *
    FROM t1 CROSS JOIN (VALUES(11,22),(33,44)) FULL JOIN t3 ON a=d
   WHERE column1 IS NULL;
--#
INSERT INTO x1 VALUES
      (1, 1, 1), 
      (2, 2, 2), 
      (3, 3, 3), 
      (4, 4, 4), 
      (5, 5, 5), 
      (6, 6, 6), 
      (7, 7, 7), 
      (8, 8, 8), 
      (9, 9, 9), 
      (10, 10, 10, 10)
--#
INSERT INTO x1 VALUES
      (1, 1, 1), 
      (2, 2, 2, 2), 
      (3, 3, 3), 
      (4, 4, 4), 
      (5, 5, 5), 
      (6, 6, 6), 
      (7, 7, 7), 
      (8, 8, 8), 
      (9, 9, 9), 
      (10, 10, 10)
--#
VALUES(300), (zeroblob(300) OVER win);
--#
INSERT INTO t1 VALUES(RAISE(IGNORE)),(0);
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
    INSERT INTO t1(y) VALUES(RAISE(IGNORE)),(0);
  END;
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
    INSERT INTO t1(y) VALUES(RAISE(ABORT,'error 18.3')),(0);
  END;
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
    INSERT INTO t1(y) VALUES(1),(RAISE(ABORT,'error 18.4')),(0);
  END;
--#
CREATE TRIGGER r2 AFTER INSERT ON t1 BEGIN
    INSERT INTO t1(y) VALUES(1),
       (CASE WHEN new.z>7 THEN RAISE(ABORT,'error 18.5') ELSE 2 END);
  END;
--#
INSERT INTO t1 VALUES(1,2,13);
--#
CREATE TEMP VIEW v1temp AS SELECT a, b FROM t1;
--#
SELECT * FROM v1temp ORDER BY a;
--#
SELECT name, type FROM pragma_table_list('v1');
--#
CREATE TABLE t9(x INTEGER);
--#
CREATE VIEW v9a AS SELECT x FROM t9;
--#
CREATE VIEW v9b AS SELECT * FROM t9;
--#
CREATE VIEW v9c(x) AS SELECT x FROM t9;
--#
CREATE VIEW v9d(x) AS SELECT * FROM t9;
--#
PRAGMA table_info(v9a);
--#
PRAGMA table_info(v9b);
--#
PRAGMA table_info(v9c);
--#
PRAGMA table_info(v9d);
--#
CREATE VIEW x1 AS SELECT 123 AS '', 234 AS '', 345 AS '';
--#
CREATE TABLE t16(a, b, c UNIQUE);
--#
INSERT INTO t16 VALUES(1, 1, 1);
--#
INSERT INTO t16 VALUES(2, 2, 2);
--#
INSERT INTO t16 VALUES(3, 3, 3);
--#
CREATE VIEW v16 AS SELECT max(a) AS mx, min(b) AS mn FROM t16 GROUP BY c;
--#
SELECT * FROM v16 AS one, v16 AS two WHERE one.mx=1;
--#
WITH v17(x,y) AS (SELECT max(a), min(b) FROM t16 GROUP BY c)
  SELECT * FROM v17 AS one, v17 AS two WHERE one.x=1;
--#
CREATE TABLE t0(c0 TEXT, c1);
--#
INSERT INTO t0(c0, c1) VALUES (-1, 0);
--#
CREATE VIEW v0(c0, c1) AS SELECT t0.c0, AVG(t0.c1) FROM t0;
--#
SELECT c0, typeof(c0), c1, typeof(c1) FROM v0;
--#
SELECT c0<c1 FROM v0
--#
SELECT c1<c0 FROM v0
--#
SELECT 1 FROM v0 WHERE c1<c0
--#
SELECT 1 FROM v0 WHERE c0<c1
--#
SELECT c0<c1 FROM (SELECT t0.c0 AS c0, AVG(t0.c1) AS c1 FROM t0)
--#
SELECT c1<c0 FROM (SELECT t0.c0 AS c0, AVG(t0.c1) AS c1 FROM t0)
--#
SELECT 1 FROM (SELECT t0.c0 AS c0, AVG(t0.c1) AS c1 FROM t0) WHERE c1<c0
--#
SELECT 1 FROM (SELECT t0.c0 AS c0, AVG(t0.c1) AS c1 FROM t0) WHERE c0<c1
--#
CREATE VIEW v0(c0) AS SELECT t0.c0 FROM t0;
--#
INSERT INTO t0(c0) VALUES ('0');
--#
SELECT 0 IN (c0) FROM t0;
--#
SELECT 0 IN (c0) FROM (SELECT c0 FROM t0);
--#
CREATE TABLE t0(a INT, b TEXT);
--#
INSERT INTO t0 VALUES(1,'one');
--#
CREATE VIEW t1      AS SELECT a, b FROM t0 UNION ALL SELECT 2, 2;
--#
CREATE VIEW t2(a,b) AS SELECT a, b FROM t0 UNION ALL SELECT 2, 2;
--#
PRAGMA table_info = t1;
--#
PRAGMA table_info = t2;
--#
CREATE TABLE x2(b TEXT);
--#
CREATE TABLE x1(a TEXT);
--#
INSERT INTO x1 VALUES('123');
--#
-- Two queries get the same result even though the order of terms
  -- in the CTE is reversed
  WITH c(x) AS ( SELECT b FROM x2 UNION SELECT 123 )
    SELECT count(*) FROM x1 WHERE a IN c;
--#
WITH c(x) AS ( SELECT 123 UNION SELECT b FROM x2 )
    SELECT count(*) FROM x1 WHERE a IN c;
--#
INSERT INTO t3 VALUES(123, 123);
--#
WITH s AS ( VALUES(123), (456) ) SELECT * FROM t3 WHERE b IN s;
--#
CREATE VIEW v1err(x,y DESC,z) AS SELECT a, b+c, c-b FROM t1;
--#
DROP VIEW IF EXISTS v1err;
--#
CREATE VIEW v1err(x,y) AS SELECT a, b+c, c-b FROM t1;
--#
SELECT * FROM v1err;
--#
CREATE VIEW v1err(w,x,y,z) AS SELECT a, b+c, c-b FROM t1;
--#
CREATE VIEW IF NOT EXISTS IF AS SELECT null;
--#
CREATE TABLE t2(c,d,e);
--#
SELECT name FROM sqlite_schema ORDER BY name;
--#
CREATE VIEW IF NOT EXISTS v1 AS SELECT a,b FROM t1;
--#
SELECT * FROM v1 ORDER BY a;
--#
CREATE VIEW v1 AS SELECT a,b FROM t1;
--#
INSERT INTO t1 VALUES(4,5,6,7);
--#
INSERT INTO t1 VALUES(7,8,9,10);
--#
CREATE VIEW v2 AS SELECT * FROM t1 WHERE a>5
--#
INSERT INTO t1 VALUES(11,12,13,14);
--#
SELECT * FROM v2 ORDER BY x;
--#
SELECT x FROM v2 WHERE a>10
--#
SELECT 1 FROM t1 LIMIT 1;
--#
SELECT 1 FROM v1 LIMIT 1;
--#
CREATE TABLE t2(y,a);
--#
INSERT INTO t2 VALUES(22,2);
--#
INSERT INTO t2 VALUES(33,3);
--#
INSERT INTO t2 VALUES(44,4);
--#
INSERT INTO t2 VALUES(55,5);
--#
CREATE VIEW v5 AS
      SELECT t1.x AS v, t2.y AS w FROM t1 JOIN t2 USING(a);
--#
EXPLAIN SELECT * FROM v5;
--#
SELECT * FROM v5 AS a, t2 AS b WHERE a.w=b.y;
--#
EXPLAIN SELECT * FROM v5 AS a, t2 AS b WHERE a.w=b.y;
--#
SELECT * FROM t2 AS b, v5 AS a WHERE a.w=b.y;
--#
EXPLAIN SELECT * FROM t2 AS b, v5 AS a WHERE a.w=b.y;
--#
SELECT * FROM t1 AS a, v5 AS b, t2 AS c WHERE a.x=b.v AND b.w=c.y;
--#
EXPLAIN SELECT * FROM t1 AS a, v5 AS b, t2 AS c WHERE a.x=b.v AND b.w=c.y;
--#
SELECT min(x), min(a), min(b), min(c), min(a+b+c) FROM v2;
--#
SELECT max(x), max(a), max(b), max(c), max(a+b+c) FROM v2;
--#
CREATE TABLE test1(id integer primary key, a);
--#
CREATE TABLE test2(id integer, b);
--#
INSERT INTO test1 VALUES(1,2);
--#
INSERT INTO test2 VALUES(1,3);
--#
CREATE VIEW test AS
      SELECT test1.id, a, b
      FROM test1 JOIN test2 ON test2.id=test1.id;
--#
DROP VIEW test;
--#
CREATE VIEW test AS
      SELECT test1.id, a, b
      FROM test1 JOIN test2 USING(id);
--#
CREATE VIEW test AS
      SELECT test1.id, a, b
      FROM test1 NATURAL JOIN test2;
--#
CREATE VIEW v6 AS SELECT pqr, xyz FROM v1;
--#
SELECT * FROM v6 ORDER BY xyz;
--#
CREATE VIEW v7(a) AS SELECT pqr+xyz FROM v6;
--#
SELECT * FROM v7 ORDER BY a;
--#
CREATE VIEW v8 AS SELECT max(cnt) AS mx FROM
        (SELECT a%2 AS eo, count(*) AS cnt FROM t1 GROUP BY eo);
--#
SELECT * FROM v8;
--#
SELECT mx+10, mx*2 FROM v8;
--#
SELECT mx+10, pqr FROM v6, v8 WHERE xyz=2;
--#
SELECT mx+10, pqr FROM v6, v8 WHERE xyz>2;
--#
INSERT INTO t2 SELECT * FROM t2 WHERE a<5;
--#
INSERT INTO t2 SELECT * FROM t2 WHERE a<4;
--#
INSERT INTO t2 SELECT * FROM t2 WHERE a<3;
--#
SELECT DISTINCT count(*) FROM t2 GROUP BY a ORDER BY 1;
--#
SELECT DISTINCT count(*) FROM t2 GROUP BY a ORDER BY 1 LIMIT 3;
--#
CREATE VIEW v9 AS 
       SELECT DISTINCT count(*) FROM t2 GROUP BY a ORDER BY 1 LIMIT 3;
--#
SELECT * FROM v9;
--#
SELECT * FROM v9 ORDER BY 1 DESC;
--#
CREATE VIEW v10 AS 
       SELECT DISTINCT a, count(*) FROM t2 GROUP BY a ORDER BY 2 LIMIT 3;
--#
SELECT * FROM v10;
--#
SELECT * FROM v10 ORDER BY 1;
--#
CREATE TABLE t3("9" integer, [4] text);
--#
CREATE VIEW v_t3_a AS SELECT a.[9] FROM t3 AS a;
--#
CREATE VIEW v_t3_b AS SELECT "4" FROM t3;
--#
SELECT * FROM v_t3_a;
--#
SELECT * FROM v_t3_b;
--#
CREATE TABLE t4(a COLLATE NOCASE);
--#
INSERT INTO t4 VALUES('This');
--#
INSERT INTO t4 VALUES('this');
--#
INSERT INTO t4 VALUES('THIS');
--#
SELECT * FROM t4 WHERE a = 'THIS';
--#
SELECT * FROM (SELECT * FROM t4) WHERE a = 'THIS';
--#
CREATE VIEW v11 AS SELECT * FROM t4;
--#
SELECT * FROM v11 WHERE a = 'THIS';
--#
SELECT sql FROM sqlite_master WHERE name='v1'
--#
DROP VIEW t1;
--#
CREATE VIEW vv1 AS SELECT * FROM t1;
--#
CREATE VIEW vv2 AS SELECT * FROM vv1;
--#
CREATE VIEW vv3 AS SELECT * FROM vv2;
--#
CREATE VIEW vv4 AS SELECT * FROM vv3;
--#
CREATE VIEW vv5 AS SELECT * FROM vv4;
--#
SELECT * FROM vv5;
--#
CREATE VIEW v3308a AS SELECT rowid, * FROM t1;
--#
CREATE VIEW v3308b AS SELECT t1.rowid, t1.a, t1.b+t1.c FROM t1;
--#
CREATE VIEW v3308c AS SELECT t1.oid, A, t1.b+t1.c AS x FROM t1;
--#
DROP VIEW IF EXISTS v1;
--#
CREATE VIEW v1 AS SELECT c1 FROM (SELECT t1.c1 FROM t1);
--#
INSERT INTO v2 VALUES(1,2,3,4);
--#
UPDATE v2 SET a=10 WHERE a=5;
--#
DELETE FROM v2;
--#
DROP TABLE v1;
--#
CREATE INDEX i1v1 ON v1(xyz);
--#
CREATE VIEW v12 AS SELECT a FROM t1 WHERE b=?
--#
CREATE VIEW v12(x) AS SELECT a FROM t1 WHERE b=?
--#
CREATE TABLE two.t2(x,y);
--#
CREATE VIEW v13 AS SELECT y FROM two.t2;
--#
CREATE TEMP VIEW t1 AS SELECT a,b FROM t1;
--#
SELECT * FROM temp.t1;
--#
DROP VIEW IF EXISTS temp.t1;
--#
CREATE TEMP VIEW t1(a,b) AS SELECT a,b FROM t1;
--#
CREATE VIEW IF NOT EXISTS v1 AS SELECT * FROM t1;
--#
DROP VIEW IF EXISTS nosuchview
--#
DROP VIEW nosuchview
--#
DROP VIEW main.nosuchview
--#
CREATE TABLE t25 (x);
--#
INSERT INTO t25 (x) VALUES (1);
--#
DROP VIEW x1;
--#
CREATE VIEW v1 AS SELECT * FROM (
    WITH x1 AS (SELECT y, x FROM t1)
    SELECT * FROM x1
  );
--#
CREATE VIEW v3 AS SELECT * FROM main.t1;
--#
WITH t1(a, b) AS ( SELECT 3, 4 ) SELECT * FROM v3;
--#
WITH t1(a, b) AS ( SELECT 3, 4 ) SELECT * FROM v2;
--#
CREATE VIEW v1 AS SELECT x*2 FROM t1;
--#
CREATE VIEW v2 AS SELECT * FROM v1 UNION SELECT * FROM v1;
--#
CREATE VIEW v4 AS SELECT * FROM v2 UNION SELECT * FROM v2;
--#
CREATE VIEW v8 AS SELECT * FROM v4 UNION SELECT * FROM v4;
--#
CREATE VIEW v16 AS SELECT * FROM v8 UNION SELECT * FROM v8;
--#
CREATE VIEW v32 AS SELECT * FROM v16 UNION SELECT * FROM v16;
--#
CREATE VIEW v64 AS SELECT * FROM v32 UNION SELECT * FROM v32;
--#
CREATE VIEW v128 AS SELECT * FROM v64 UNION SELECT * FROM v64;
--#
CREATE VIEW v256 AS SELECT * FROM v128 UNION SELECT * FROM v128;
--#
CREATE VIEW v512 AS SELECT * FROM v256 UNION SELECT * FROM v256;
--#
CREATE VIEW v1024 AS SELECT * FROM v512 UNION SELECT * FROM v512;
--#
CREATE VIEW v2048 AS SELECT * FROM v1024 UNION SELECT * FROM v1024;
--#
CREATE VIEW v4096 AS SELECT * FROM v2048 UNION SELECT * FROM v2048;
--#
CREATE VIEW v8192 AS SELECT * FROM v4096 UNION SELECT * FROM v4096;
--#
CREATE VIEW v16384 AS SELECT * FROM v8192 UNION SELECT * FROM v8192;
--#
CREATE VIEW v32768 AS SELECT * FROM v16384 UNION SELECT * FROM v16384;
--#
SELECT * FROM v32768 UNION SELECT * FROM v32768;
--#
SELECT * FROM v32768;
--#
CREATE TABLE t6(a, b TEXT);
--#
CREATE INDEX i6 ON t6(b, a);
--#
INSERT INTO t6 VALUES(1, 'Peter');
--#
INSERT INTO t6 VALUES(2, 'Andrew');
--#
INSERT INTO t6 VALUES(3, '8James');
--#
INSERT INTO t6 VALUES(4, '8John');
--#
INSERT INTO t6 VALUES(5, 'Phillip');
--#
INSERT INTO t6 VALUES(6, 'Bartholomew');
--#
CREATE VIRTUAL TABLE e6 USING echo(t6);
--#
PRAGMA case_sensitive_like = ON
--#
PRAGMA case_sensitive_like = OFF
--#
CREATE TABLE t7 (a, b);
--#
CREATE TABLE t8 (c, d);
--#
CREATE INDEX i2 ON t7(a);
--#
CREATE INDEX i3 ON t7(b);
--#
CREATE INDEX i4 ON t8(c);
--#
CREATE INDEX i5 ON t8(d);
--#
CREATE VIRTUAL TABLE t7v USING echo(t7);
--#
CREATE VIRTUAL TABLE t8v USING echo(t8);
--#
SELECT a, b FROM (
      SELECT a, b FROM t7 WHERE a=11 OR b=12
      UNION ALL
      SELECT c, d FROM t8 WHERE c=5 OR d=6
  )
  ORDER BY 1, 2;
--#
SELECT a, b FROM (
      SELECT a, b FROM t7v WHERE a=11 OR b=12
      UNION ALL
      SELECT c, d FROM t8v WHERE c=5 OR d=6
  )
  ORDER BY 1, 2;
--#
CREATE TABLE t9(a,b,c);
--#
CREATE VIRTUAL TABLE t9v USING echo(t9);
--#
INSERT INTO t9 VALUES(1,2,3);
--#
INSERT INTO t9 VALUES(3,2,1);
--#
INSERT INTO t9 VALUES(2,2,2);
--#
SELECT * FROM t9v WHERE a<b;
--#
SELECT * FROM t9v WHERE a=b;
--#
SELECT * FROM t1e
--#
CREATE VIRTUAL TABLE t4 USING fts3();
--#
INSERT INTO t4 VALUES('a b c');
--#
SELECT * FROM t4 WHERE t4 MATCH 'b'
--#
INSERT INTO t4(t4) VALUES('integrity-check')
--#
CREATE VIRTUAL TABLE t5 USING fts3();
--#
CREATE VIRTUAL TABLE t1 USING wholenumber;
--#
CREATE TABLE tx(a, b, c);
--#
SELECT value FROM t1 WHERE value<5
--#
CREATE VIRTUAL TABLE t1 USING echo(t0);
--#
WITH t3(a) AS (SELECT * FROM t1 UNION ALL SELECT * FROM t1)
  UPDATE t1 SET (a,a) = (SELECT 1, 0) FROM t3;
--#
DROP TABLE treal;
--#
CREATE TABLE treal(a, b, c);
--#
CREATE VIRTUAL TABLE techo USING echo(treal);
--#
DROP TABLE techo;
--#
CREATE TABLE logmsg(log);
--#
DROP TABLE logmsg;
--#
CREATE TABLE template(a, b, c);
--#
PRAGMA table_info(template);
--#
CREATE VIRTUAL TABLE t1 USING echo(template);
--#
DROP TABLE template;
--#
CREATE TABLE treal(a INTEGER, b INTEGER, c);
--#
CREATE INDEX treal_idx ON treal(b);
--#
CREATE VIRTUAL TABLE t1 USING echo(treal);
--#
INSERT INTO treal VALUES(1, 2, 3);
--#
INSERT INTO treal VALUES(4, 5, 6);
--#
SELECT a AS d, b AS e, c AS f FROM t1;
--#
SELECT * FROM t1 WHERE b = 5;
--#
SELECT * FROM t1 WHERE b >= 5 AND b <= 10;
--#
SELECT * FROM t1 WHERE b BETWEEN 2 AND 10;
--#
SELECT * FROM t1 WHERE b MATCH 'string';
--#
INSERT INTO t1 VALUES(1, 'red', 'green');
--#
INSERT INTO t1 VALUES(2, 'blue', 'black');
--#
INSERT INTO t2 VALUES(1, 'spades', 'clubs');
--#
INSERT INTO t2 VALUES(2, 'hearts', 'diamonds');
--#
CREATE VIRTUAL TABLE et1 USING echo(t1);
--#
CREATE VIRTUAL TABLE et2 USING echo(t2);
--#
SELECT * FROM et1, et2;
--#
SELECT * FROM et1, et2 WHERE et2.d = 2;
--#
CREATE INDEX i1 ON t2(d);
--#
DROP TABLE et1;
--#
DROP TABLE et2;
--#
CREATE TABLE treal(a PRIMARY KEY, b, c);
--#
INSERT INTO techo VALUES(1, 2, 3);
--#
SELECT * FROM techo;
--#
UPDATE techo SET a = 5;
--#
UPDATE techo SET a=6 WHERE a<0;
--#
UPDATE techo set a = a||b||c;
--#
UPDATE techo set rowid = 10;
--#
SELECT rowid FROM techo;
--#
INSERT INTO techo VALUES(11,12,13);
--#
SELECT * FROM techo ORDER BY a;
--#
UPDATE techo SET b=b+1000
--#
DELETE FROM techo WHERE a=5;
--#
DELETE FROM techo;
--#
PRAGMA count_changes=OFF
--#
CREATE TABLE techo(a PRIMARY KEY, b, c);
--#
SELECT rowid, * FROM techo
--#
CREATE TABLE real_abc(a PRIMARY KEY, b, c);
--#
CREATE VIRTUAL TABLE echo_abc USING echo(real_abc);
--#
INSERT INTO echo_abc VALUES(1, 2, 3);
--#
INSERT INTO echo_abc(rowid) VALUES(31427);
--#
INSERT INTO echo_abc SELECT a||'.v2', b, c FROM echo_abc;
--#
SELECT rowid, a, b, c FROM echo_abc
--#
UPDATE echo_abc SET c = 5 WHERE b = 2;
--#
UPDATE echo_abc SET rowid = 5 WHERE rowid = 1;
--#
DELETE FROM echo_abc WHERE b = 2;
--#
SELECT rowid, a, b, c FROM real_abc
--#
DELETE FROM echo_abc;
--#
PRAGMA index_info('echo_abc');
--#
PRAGMA index_xinfo('echo_abc');
--#
CREATE VIRTUAL TABLE aux.e2 USING echo(real_abc);
--#
DROP TABLE echo_abc;
--#
DROP TABLE real_abc;
--#
CREATE TABLE r(a, b, c);
--#
CREATE VIRTUAL TABLE e USING echo(r, e_log);
--#
DROP TABLE e;
--#
CREATE VIRTUAL TABLE e USING echo(r, e_log, virtual 1 2 3 varchar(32));
--#
CREATE TABLE del(d);
--#
CREATE VIRTUAL TABLE e2 USING echo(del);
--#
DROP TABLE del;
--#
EXPLAIN SELECT * FROM e WHERE rowid = 2;
--#
EXPLAIN QUERY PLAN SELECT * FROM e WHERE rowid = 2 ORDER BY rowid;
--#
SELECT * FROM e WHERE rowid||'' MATCH 'pattern';
--#
SELECT * FROM e WHERE match('pattern', rowid, 'pattern2');
--#
INSERT INTO r(a,b,c) VALUES(1,'?',99);
--#
INSERT INTO r(a,b,c) VALUES(2,3,99);
--#
SELECT a GLOB b FROM e
--#
SELECT a like 'b' FROM e
--#
SELECT a glob '2' FROM e
--#
SELECT  glob('2',a) FROM e
--#
SELECT  glob(a,'2') FROM e
--#
CREATE TABLE b(a, b, c);
--#
CREATE TABLE c(a UNIQUE, b, c);
--#
INSERT INTO b VALUES(1, 'A', 'B');
--#
INSERT INTO b VALUES(2, 'C', 'D');
--#
INSERT INTO b VALUES(3, 'E', 'F');
--#
INSERT INTO c VALUES(3, 'G', 'H');
--#
CREATE VIRTUAL TABLE echo_c USING echo(c);
--#
SELECT * FROM c
--#
SELECT * FROM echo_c WHERE a IS NULL
--#
INSERT INTO c VALUES(NULL, 15, 16);
--#
INSERT INTO c VALUES(15, NULL, 16);
--#
SELECT * FROM echo_c WHERE b IS NULL
--#
SELECT * FROM echo_c WHERE b IS NULL AND a = 15;
--#
SELECT * FROM echo_c WHERE NULL IS b AND a IS 15;
--#
SELECT rowid, * FROM echo_c WHERE +rowid IN (1,2,3)
--#
SELECT rowid, * FROM echo_c WHERE rowid IN (1,2,3)
--#
SELECT rowid, * FROM echo_c WHERE +rowid IN (0,1,5,2,'a',3,NULL)
--#
SELECT rowid, * FROM echo_c WHERE rowid IN (0,1,5,'a',2,3,NULL)
--#
SELECT rowid, * FROM echo_c WHERE rowid NOT IN (0,1,5,'a',2,3)
--#
SELECT rowid, * FROM echo_c WHERE rowid NOT IN (0,5,'a',2,3)
--#
SELECT rowid, * FROM echo_c WHERE +rowid NOT IN (0,5,'a',2,3,NULL)
--#
SELECT rowid, * FROM echo_c WHERE rowid NOT IN (0,5,'a',2,3,NULL)
--#
SELECT * FROM echo_c WHERE +a IN (1,3,8,'x',NULL,15,24)
--#
SELECT * FROM echo_c WHERE a IN (1,3,8,'x',NULL,15,24)
--#
SELECT * FROM echo_c WHERE a NOT IN (1,8,'x',15,24)
--#
SELECT * FROM echo_c WHERE a NOT IN (1,8,'x',NULL,15,24)
--#
SELECT * FROM echo_c WHERE +a NOT IN (1,8,'x',NULL,15,24)
--#
DELETE FROM c
--#
SELECT * FROM echo_c WHERE rowid IN (1, 2, 3)
--#
SELECT * FROM echo_c WHERE rowid = 1
--#
SELECT * FROM echo_c WHERE a = 1
--#
SELECT * FROM echo_c WHERE a IN (1, 2)
--#
CREATE VIRTUAL TABLE echo_t1 USING echo(t1);
--#
INSERT INTO echo_t1(rowid) VALUES(45);
--#
SELECT rowid, * FROM echo_t1;
--#
INSERT INTO echo_t1(rowid) VALUES(NULL);
--#
CREATE TABLE t2(a PRIMARY KEY, b, c);
--#
CREATE VIRTUAL TABLE echo_t2 USING echo(t2);
--#
INSERT INTO sqlite_master VALUES(
      'table', 't3', 't3', 0, 'INSERT INTO "%s%s" VALUES(1)'
    );
--#
CREATE VIRTUAL TABLE e5 USING echo_v2(t5);
--#
INSERT INTO e5 VALUES(1, 2);
--#
DROP TABLE e5;
--#
DELETE FROM sqlite_master WHERE sql LIKE 'insert%'
--#
CREATE VIRTUAL TABLE t1 USING wholenumber
--#
CREATE TABLE t2(value);
--#
CREATE VIRTUAL TABLE t1e USING echo(t2)
--#
INSERT INTO t1e SELECT 4
--#
CREATE VIRTUAL TABLE t1 USING echo;
--#
CREATE VIRTUAL TABLE IF NOT EXISTS t1 USING echo;
--#
CREATE VIRTUAL TABLE t1 USING echo(no_such_table);
--#
CREATE VIRTUAL TABLE IF NOT EXISTS t1 USING echo(no_such_table);
--#
CREATE VIRTUAL TABLE sqlite_master USING echo;
--#
CREATE VIRTUAL TABLE IF NOT EXISTS sqlite_master USING echo;
--#
CREATE VIRTUAL TABLE treal USING echo(treal);
--#
CREATE VIRTUAL TABLE IF NOT EXISTS treal USING echo(treal);
--#
UPDATE techo SET a = 10;
--#
PRAGMA table_info(techo)
--#
CREATE VIRTUAL TABLE techo USING echo(treal, logmsg);
--#
SELECT * FROM t1 WHERE a MATCH 'string';
--#
DROP TABLE aux.e2;
--#
SELECT * FROM e2;
--#
INSERT INTO e VALUES(1, 2, 3);
--#
INSERT INTO echo_c SELECT * FROM b;
--#
INSERT INTO echo_t1(rowid) VALUES('new rowid');
--#
SELECT rowid, * FROM echo_t2 WHERE a >= 1
--#
INSERT INTO echo_t2 VALUES(7, 8, 9)
--#
ALTER TABLE echo_t2 RENAME TO another_name
--#
CREATE VIRTUAL TABLE t4 USING echo(t3);
--#
INSERT INTO t1e SELECT eval('DROP TABLE t1e')
--#
CREATE TABLE t2152b(x,y)
--#
DROP TABLE t2152a; DROP TABLE t2152b
--#
SELECT value FROM t1 WHERE value<10
--#
SELECT value FROM t2 UNION ALL 
      SELECT value FROM t1 WHERE value<10
--#
CREATE TABLE ty(x, y)
--#
PRAGMA encoding='UTF16';
--#
CREATE VIRTUAL TABLE schema USING schema;
--#
SELECT * FROM schema;
--#
SELECT length(tablename) FROM schema GROUP by tablename;
--#
SELECT tablename FROM schema GROUP by length(tablename);
--#
SELECT length(tablename) FROM schema GROUP by length(tablename);
--#
CREATE VIRTUAL TABLE vars USING tclvar;
--#
SELECT name, arrayname, value FROM vars WHERE name='abc';
--#
SELECT name, arrayname, value FROM vars WHERE name='A';
--#
SELECT name, value FROM vars
      WHERE name MATCH 'tcl_*' AND arrayname = '' 
      ORDER BY name;
--#
SELECT * FROM schema WHERE dflt_value IS NULL LIMIT 1
--#
SELECT *, b.rowid
      FROM schema a LEFT JOIN schema b ON a.dflt_value=b.dflt_value
     WHERE a.rowid=1
--#
SELECT *, b.rowid
      FROM schema a LEFT JOIN schema b ON a.dflt_value IS b.dflt_value
                                      AND a.dflt_value IS NOT NULL
     WHERE a.rowid=1
--#
CREATE TABLE fkey(
      to_tbl,
      to_col
    );
--#
INSERT INTO "fkey" VALUES('t1',NULL);
--#
CREATE VIRTUAL TABLE v_col USING schema
--#
SELECT name FROM v_col WHERE tablename = 't1' AND pk
--#
UPDATE fkey 
    SET to_col = (SELECT name FROM v_col WHERE tablename = 't1' AND pk);
--#
SELECT * FROM fkey
--#
CREATE TABLE elephant(
      name VARCHAR(32), 
      color VARCHAR(16), 
      age INTEGER, 
      UNIQUE(name, color)
    );
--#
CREATE VIRTUAL TABLE pachyderm USING echo(elephant);
--#
DROP TABLE pachyderm;
--#
UPDATE techo SET a = 2;
--#
INSERT INTO techo VALUES(4, 5, 6);
--#
INSERT INTO techo VALUES(7, 8, 9);
--#
CREATE TABLE sreal(a, b, c UNIQUE);
--#
CREATE VIRTUAL TABLE secho USING echo(sreal);
--#
INSERT INTO secho SELECT * FROM techo;
--#
SELECT * FROM secho;
--#
INSERT INTO techo SELECT * FROM secho;
--#
DELETE FROM secho;
--#
CREATE TABLE treal(a VARCHAR(16), b INTEGER, c FLOAT);
--#
INSERT INTO treal VALUES('a', 'b', 'c');
--#
INSERT INTO techo VALUES('c', 'd', 'e');
--#
DELETE FROM techo WHERE b > 'c';
--#
CREATE TABLE strings(str COLLATE NOCASE);
--#
INSERT INTO strings VALUES('abc1');
--#
INSERT INTO strings VALUES('Abc3');
--#
INSERT INTO strings VALUES('ABc2');
--#
INSERT INTO strings VALUES('aBc4');
--#
SELECT str FROM strings ORDER BY 1;
--#
CREATE VIRTUAL TABLE echo_strings USING echo(strings);
--#
SELECT str FROM echo_strings ORDER BY 1;
--#
SELECT str||'' FROM echo_strings ORDER BY 1;
--#
CREATE TRIGGER trig INSTEAD OF INSERT ON echo_strings BEGIN
        SELECT 1, 2, 3;
      END;
--#
CREATE TRIGGER trig AFTER INSERT ON echo_strings BEGIN
        SELECT 1, 2, 3;
      END;
--#
CREATE TRIGGER trig BEFORE INSERT ON echo_strings BEGIN
        SELECT 1, 2, 3;
      END;
--#
CREATE INDEX echo_strings_i ON echo_strings(str);
--#
ALTER TABLE echo_strings ADD COLUMN col2;
--#
CREATE TABLE real_t1(a,b,c);
--#
CREATE TABLE real_t2(b,c,d);
--#
CREATE TABLE real_t3(c,d,e);
--#
CREATE TABLE real_t4(d,e,f);
--#
CREATE TABLE real_t5(a INTEGER PRIMARY KEY);
--#
CREATE TABLE real_t6(a INTEGER);
--#
CREATE TABLE real_t7 (x, y);
--#
CREATE TABLE real_t8 (a integer primary key, b);
--#
CREATE TABLE real_t9(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE real_t10(x INTEGER PRIMARY KEY, y);
--#
CREATE TABLE real_t11(p INTEGER PRIMARY KEY, q);
--#
CREATE TABLE real_t12(a,b);
--#
CREATE TABLE real_t13(b,c);
--#
CREATE TABLE real_t21(a,b,c);
--#
CREATE TABLE real_t22(p,q);
--#
SELECT * FROM t1 LEFT JOIN t2 ON t1.a IS t2.d
--#
CREATE INDEX i22 ON real_t22(q);
--#
CREATE TABLE ab_r(a, b);
--#
CREATE TABLE bc_r(b, c);
--#
CREATE VIRTUAL TABLE ab USING echo(ab_r);
--#
CREATE VIRTUAL TABLE bc USING echo(bc_r);
--#
INSERT INTO ab VALUES(1, 2);
--#
INSERT INTO bc VALUES(2, 3);
--#
SELECT a, b, c FROM ab NATURAL JOIN bc;
--#
SELECT a, b, c FROM bc NATURAL JOIN ab;
--#
CREATE INDEX ab_i ON ab_r(b);
--#
CREATE INDEX bc_i ON bc_r(b);
--#
CREATE VIRTUAL TABLE abc2 USING echo(abc);
--#
INSERT INTO log VALUES('xSync');
--#
CREATE TABLE newtab(d, e, f);
--#
SELECT name FROM sqlite_master ORDER BY name;
--#
DROP TABLE newtab
--#
CREATE TABLE db2.stuff(description, shape, color);
--#
INSERT INTO db2.stuff VALUES('abc', 'square', 'green');
--#
SELECT * from stuff;
--#
INSERT INTO log VALUES('hello')
--#
CREATE VIRTUAL TABLE def2 USING echo(def);
--#
INSERT INTO def2 VALUES(1, 2, 3)
--#
CREATE VIRTUAL TABLE def3 USING echo(def)
--#
DROP TABLE def2
--#
CREATE TABLE t2244(a, b);
--#
CREATE VIRTUAL TABLE t2244e USING echo(t2244);
--#
INSERT INTO t2244 VALUES('AA', 'BB');
--#
INSERT INTO t2244 VALUES('CC', 'DD');
--#
SELECT rowid, * FROM t2244e;
--#
SELECT * FROM t2244e WHERE rowid = 10;
--#
UPDATE t2244e SET a = 'hello world' WHERE 0;
--#
CREATE TABLE t2250(a, b);
--#
INSERT INTO t2250 VALUES(10, 20);
--#
CREATE VIRTUAL TABLE t2250e USING echo(t2250);
--#
select max(rowid) from t2250;
--#
select max(rowid) from t2250e;
--#
CREATE TABLE t2260a_real(a, b);
--#
CREATE TABLE t2260b_real(a, b);
--#
CREATE INDEX i2260 ON t2260a_real(a);
--#
CREATE INDEX i2260x ON t2260b_real(a);
--#
CREATE VIRTUAL TABLE t2260a USING echo(t2260a_real);
--#
CREATE VIRTUAL TABLE t2260b USING echo(t2260b_real);
--#
SELECT * FROM t2260a, t2260b WHERE t2260a.a = t2260b.a AND t2260a.a > 101;
--#
INSERT INTO t1 SELECT 'hello';
--#
CREATE VIRTUAL TABLE t3 USING echo(t2);
--#
CREATE TABLE d1(a,b,c);
--#
INSERT INTO d1 VALUES(1,2,3);
--#
INSERT INTO d1 VALUES('a','b','c');
--#
INSERT INTO d1 VALUES(NULL,'x',123.456);
--#
INSERT INTO d1 VALUES(x'6869',123456789,-12345);
--#
INSERT INTO t3(a,b,c) SELECT * FROM d1;
--#
DELETE FROM t1e;
--#
INSERT INTO t1e SELECT 'abc','def';
--#
INSERT INTO t1e VALUES('ghi','jkl'),('mno','pqr'),('stu','vwx');
--#
SELECT a,b,c, '|' FROM t1e ORDER BY 1;
--#
CREATE TABLE t1(a, b HIDDEN VARCHAR, c INTEGER)
--#
CREATE VIRTUAL TABLE t1e USING echo(t1)
--#
PRAGMA table_info(t1e)
--#
SELECT a, b, c FROM t1e;
--#
SELECT * FROM t1e;
--#
INSERT INTO t1e SELECT * FROM t1e;
--#
SELECT * FROM t1e ORDER BY 1;
--#
INSERT INTO t1e VALUES('value a', 'value c');
--#
DROP TABLE IF EXISTS t1e;
--#
CREATE VIRTUAL TABLE vt1 USING echo(t1);
--#
CREATE VIRTUAL TABLE vt2 USING echo(t2);
--#
UPDATE vt2 SET x=(SELECT a FROM vt1 WHERE b=2) WHERE y=4;
--#
CREATE VIRTUAL TABLE temp.echo_test1 USING echo(t1);
--#
DROP TABLE echo_test1;
--#
SELECT * FROM t1 WHERE x IN (SELECT rowid FROM t2);
--#
SELECT rowid FROM echo_t2
--#
SELECT * FROM t1 WHERE x IN (SELECT rowid FROM echo_t2);
--#
SELECT * FROM t1 WHERE x IN (SELECT y FROM t2);
--#
SELECT * FROM t1 WHERE x IN (SELECT y FROM echo_t2);
--#
CREATE TABLE m(a)
--#
INSERT INTO m VALUES(1000);
--#
SELECT * FROM m;
--#
INSERT INTO m VALUES(9000000);
--#
CREATE VIRTUAL TABLE tv1 USING echo(t1);
--#
SELECT * FROM tv1 WHERE a = 1 OR b = 4
--#
SELECT * FROM tv1 WHERE a = 1 OR b = 1
--#
SELECT * FROM tv1 WHERE (a > 0 AND a < 5) OR (b > 15 AND b < 65)
--#
SELECT * FROM tv1 WHERE a < 500 OR b = 810000
--#
SELECT * FROM t1 WHERE a < 500;
--#
SELECT * FROM t1 WHERE b = 810000 AND NOT (a < 500);
--#
SELECT * FROM tv1 WHERE a < 90000 OR b = 8100000000
--#
SELECT * FROM t1 WHERE a < 90000;
--#
SELECT * FROM t1 WHERE b = 8100000000 AND NOT (a < 90000);
--#
SELECT * FROM tv1 WHERE a = 90001 OR b = 810000
--#
CREATE VIRTUAL TABLE t1 USING tclvar;
--#
CREATE VIRTUAL TABLE t2 USING tclvar;
--#
SELECT t1.name, t1.arrayname, t1.value,
           t2.name, t2.arrayname, t2.value,
           abs(t3.b + abs(t2.value + abs(t1.value)))
      FROM t1 LEFT JOIN t2 ON t2.name = t1.arrayname
           LEFT JOIN t3 ON t3.a=t2.value
     WHERE t1.name = 'vtabE'
     ORDER BY t1.value, t2.value;
--#
INSERT INTO t1 VALUES(10,110);
--#
INSERT INTO t1 VALUES(11,111);
--#
INSERT INTO t1 SELECT null, b+4 FROM t1;
--#
INSERT INTO t1 SELECT null, b+8 FROM t1;
--#
INSERT INTO t1 SELECT null, b+16 FROM t1;
--#
SELECT b FROM t1 WHERE a IS NOT NULL;
--#
SELECT b FROM tv1 WHERE a IS NOT NULL
--#
SELECT name, arrayname, value FROM vars WHERE name = 'xyz';
--#
SELECT name FROM fsdir WHERE dir = '.' AND name = 'test.db';
--#
SELECT name FROM fsdir WHERE dir = '.' AND name = '.'
--#
INSERT INTO tclvar(fullname, value)
    VALUES('vtabJ(4)',4),('vtabJ(five)',555);
--#
SELECT fullname, value FROM tclvar WHERE name='vtabJ' ORDER BY fullname;
--#
SELECT fullname FROM tclvar WHERE arrayname='two'
--#
DELETE FROM tclvar WHERE arrayname='two';
--#
INSERT INTO tclvar(fullname, value) VALUES('xx', 'a');
--#
SELECT name, value FROM tclvar where name = 'xx';
--#
UPDATE tclvar SET value = value || 't' 
  WHERE name = 'xx' OR name = 'x'||'x';
--#
UPDATE tclvar SET value = value || 't' 
  WHERE name = 'xx' OR name BETWEEN 'xx' AND 'xx';
--#
DELETE FROM tclvar WHERE name BETWEEN 'xx' AND 'xx' OR name='xx';
--#
CREATE TABLE var(k TEXT, v TEXT);
--#
INSERT INTO var VALUES('testvar1', 10);
--#
INSERT INTO var VALUES('testvar2', 20);
--#
INSERT INTO var VALUES('testvar3', 30);
--#
UPDATE tclvar SET value = var.v FROM var WHERE name = var.k;
--#
CREATE TABLE nam(k TEXT, v TEXT);
--#
INSERT INTO nam VALUES('testvar1', 'tv1');
--#
INSERT INTO nam VALUES('testvar2', 'tv2');
--#
INSERT INTO nam VALUES('testvar3', 'tv3');
--#
UPDATE tclvar SET fullname = nam.v FROM nam WHERE name = nam.k;
--#
INSERT INTO tclvar(fullname, value) VALUES('vtabJ(4)',444);
--#
INSERT INTO tclvar(fullname, value) VALUES('vtabJ(4)',NULL);
--#
UPDATE tclvar SET value=55 WHERE fullname='vtabJ(five)';
--#
UPDATE tclvar SET fullname='vtabJ(5)' WHERE fullname='vtabJ(five)';
--#
CREATE VIRTUAL TABLE sqlite_stat1 USING fts5(a);
--#
CREATE VIRTUAL TABLE t3 USING fts5(b);
--#
INSERT INTO t3 VALUES('this is a test');
--#
INSERT INTO t3(b) VALUES('Four score and seven years ago');
--#
SELECT * FROM t3 WHERE t3 MATCH 'this';
--#
SELECT * FROM t3 WHERE t3 MATCH 'four seven';
--#
INSERT INTO sqlite_stat1(a)
  VALUES('We hold these truths to be self-evident...');
--#
INSERT INTO t1 VALUES('Ebed-malech');
--#
CREATE VIRTUAL TABLE t2 USING rtree(id,x,y);
--#
CREATE VIRTUAL TABLE t1 USING rtree(a,b,c);
--#
ALTER TABLE t2 ADD d GENERATED ALWAYS AS (c IN (SELECT 1 FROM t1)) VIRTUAL;
--#
SELECT a, b FROM x1
--#
DROP TABLE IF EXISTS x1
--#
CREATE TABLE t1(a, b VARCHAR, c INTEGER)
--#
CREATE VIRTUAL TABLE t1echo USING echo(t1)
--#
ALTER TABLE t1echo RENAME TO new
--#
DROP TABLE new;
--#
CREATE TABLE t1_base(a, b, c);
--#
CREATE VIRTUAL TABLE t1 USING echo('*_base');
--#
INSERT INTO t1_base VALUES(1, 2, 3);
--#
ALTER TABLE t1 RENAME TO x
--#
SELECT * FROM x_base;
--#
CREATE TABLE y_base(a, b, c)
--#
SELECT * FROM t1echo
--#
SELECT * FROM new
--#
ALTER TABLE x RENAME TO y
--#
CREATE TABLE r(a PRIMARY KEY, b, c);
--#
CREATE VIRTUAL TABLE e USING echo(r);
--#
CREATE TABLE xyz(x);
--#
SELECT a FROM e;
--#
INSERT INTO t0 VALUES(1, 2, 3);
--#
CREATE VIRTUAL TABLE t2 USING echo(t0);
--#
CREATE VIRTUAL TABLE t3 USING echo(t0);
--#
SELECT * FROM t1 UNION ALL
      SELECT * FROM t2 UNION ALL
      SELECT * FROM t3
--#
ALTER TABLE t2 RENAME TO t5
--#
UPDATE t3 SET c = 'six' WHERE c = 6;
--#
DELETE FROM t3 WHERE c = 'six';
--#
CREATE VIRTUAL TABLE rt USING rtree(id, x1, x2);
--#
INSERT INTO rt VALUES(1, 2 ,3);
--#
SELECT * FROM rt;
--#
DROP TABLE rt
--#
INSERT INTO ft VALUES('hello world');
--#
SELECT * FROM ft;
--#
DROP TABLE ft
--#
SELECT ix FROM qpvtab WHERE vn='sqlite3_vtab_distinct';
--#
SELECT DISTINCT ix FROM qpvtab WHERE vn='sqlite3_vtab_distinct';
--#
SELECT distinct vn, ix FROM qpvtab(3)
   WHERE +vn IN ('sqlite3_vtab_distinct','nOrderBy');
--#
SELECT vn, ix FROM qpvtab
   GROUP BY vn
  HAVING vn='sqlite3_vtab_distinct';
--#
CREATE VIRTUAL TABLE ft USING fts5(x);
--#
SELECT rhs FROM qpvtab
   WHERE cn='a'
     AND a=12345
--#
SELECT rhs FROM qpvtab
   WHERE cn='a'
     AND a<>4.5
--#
SELECT rhs FROM qpvtab
   WHERE cn='a'
     AND 'quokka' < a
--#
SELECT rhs FROM qpvtab
   WHERE cn='a'
     AND a IS NULL
--#
SELECT rhs FROM qpvtab
   WHERE cn='a'
     AND a GLOB x'0123'
--#
SELECT typeof(rhs) FROM qpvtab WHERE cn='a' AND a=format('abc');
--#
SELECT typeof(rhs) FROM qpvtab WHERE cn='a' AND a=?2
--#
PRAGMA synchronous = normal
--#
INSERT INTO t1 VALUES(9, 10)
--#
INSERT INTO t1 VALUES(11, 12)
--#
INSERT INTO t1 VALUES(13, 14)
--#
COMMIT; SELECT * FROM t1
--#
BEGIN; DELETE FROM t1
--#
SAVEPOINT sp;
--#
ROLLBACK TO sp;
--#
INSERT INTO t2 VALUES(blob(400), blob(400));
--#
INSERT INTO t2 SELECT blob(400), blob(400) FROM t2; /*  2 */
--#
INSERT INTO t2 SELECT blob(400), blob(400) FROM t2; /*  4 */
--#
INSERT INTO t2 SELECT blob(400), blob(400) FROM t2; /*  8 */
--#
INSERT INTO t2 SELECT blob(400), blob(400) FROM t2; /* 16 */
--#
INSERT INTO t2 SELECT blob(400), blob(400) FROM t2; /* 32 */
--#
INSERT INTO t1 SELECT blob(400), blob(400) FROM t1; /*  2 */
--#
INSERT INTO t1 SELECT blob(400), blob(400) FROM t1; /*  4 */
--#
INSERT INTO t1 SELECT blob(400), blob(400) FROM t1; /*  8 */
--#
INSERT INTO t1 SELECT blob(400), blob(400) FROM t1; /* 16 */
--#
INSERT INTO t1 SELECT blob(400), blob(400) FROM t1; /* 32 */
--#
ROLLBACK TO tr
--#
SELECT count(*) FROM t2 ; SELECT count(*) FROM t1
--#
INSERT INTO t2 VALUES('w', 'x');
--#
SAVEPOINT save;
--#
INSERT INTO t2 VALUES('y', 'z');
--#
ROLLBACK TO save;
--#
CREATE TEMP TABLE t3(x UNIQUE);
--#
INSERT INTO t3 VALUES('abc');
--#
INSERT INTO t1 VALUES(blob(900));
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /*  4 */
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /*  8 */
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /* 16 */
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /* 32 */
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /* 64 */
--#
DELETE FROM t1 WHERE rowid<54;
--#
PRAGMA cache_size=2000;
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /* 128 */
--#
INSERT INTO t1 SELECT blob(900) FROM t1;       /* 256 */
--#
BEGIN; INSERT INTO t1 VALUES(3, 4);
--#
BEGIN ; SELECT * FROM t1
--#
INSERT INTO t1 VALUES(19, 20)
--#
SELECT * FROM t1 ; COMMIT
--#
INSERT INTO t1 VALUES( blob(900) )
--#
INSERT INTO t1 SELECT blob(900) FROM t1;   -- 2
--#
INSERT INTO t1 SELECT blob(900) FROM t1;   -- 4
--#
INSERT INTO t1 SELECT blob(900) FROM t1;   -- 8
--#
INSERT INTO t1 SELECT blob(900) FROM t1;   -- 16
--#
INSERT INTO t1 SELECT blob(900) FROM t1;   -- 32
--#
INSERT INTO t1 VALUES( blob(900) );
--#
INSERT INTO t1 VALUES('A', 1);
--#
PRAGMA synchronous = normal;
--#
UPDATE t1 SET y = 0 WHERE x = 'A';
--#
INSERT INTO t2 VALUES('B', 1)
--#
UPDATE t2 SET y = 2 WHERE x = 'B';
--#
UPDATE t1 SET y = 1 WHERE x = 'A';
--#
INSERT INTO t1 VALUES(randomblob(10), randomblob(100));
--#
INSERT INTO t1 SELECT randomblob(10), randomblob(100) FROM t1;
--#
PRAGMA main.auto_vacuum = 0;
--#
PRAGMA aux.auto_vacuum = 0;
--#
PRAGMA main.synchronous = NORMAL;
--#
PRAGMA aux.synchronous = NORMAL;
--#
CREATE TABLE main.t1(a, b, PRIMARY KEY(a, b));
--#
CREATE TABLE aux.t2(a, b, PRIMARY KEY(a, b));
--#
INSERT INTO t2 VALUES(1, randomblob(1000));
--#
INSERT INTO t2 VALUES(2, randomblob(1000));
--#
PRAGMA synchronous = FULL;
--#
CREATE TABLE t(x);
--#
INSERT INTO t VALUES(randomblob(400))
--#
INSERT INTO t1 VALUES(0, 0);
--#
INSERT INTO t1 VALUES(1, 2);          -- frames 1 and 2
--#
INSERT INTO t1 VALUES(3, 4);          -- frames 3 and 4
--#
INSERT INTO t1 VALUES(5, 6);          -- frames 5 and 6
--#
SAVEPOINT s;
--#
INSERT INTO t1 SELECT randomblob(900), randomblob(900) FROM t1;
--#
ROLLBACK TO s;
--#
INSERT INTO t3 VALUES('abc')
--#
INSERT INTO t1 VALUES(15, 16)
--#
INSERT INTO t1 VALUES(23, 24)
--#
CREATE INDEX i1 on t1(b);
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 2 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 4 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 8 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 16 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 32 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 64 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 128 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 256 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 512 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 1024 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 2048 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 4096 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 8192 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;       /* 16384 */
--#
ATTACH 'test2.db' AS t2; PRAGMA journal_mode=WAL;
--#
INSERT INTO t1 SELECT randomblob(10), randomblob(100);
--#
PRAGMA wal_autocheckpoint = 10;
--#
CREATE TABLE t1(a, b);                -- 2 wal syncs
--#
INSERT INTO t1 VALUES(1, 2);          -- 2 wal sync
--#
PRAGMA wal_checkpoint;                -- 1 wal sync, 1 db sync
--#
COMMIT;                               -- 2 wal sync
--#
SELECT count(a), sum(a) FROM t1;
--#
SELECT count(a), sum(a) FROM t1
--#
CREATE TABLE data(x);
--#
INSERT INTO data VALUES('need xShmOpen to see this');
--#
INSERT INTO x VALUES(1);
--#
Pragma Journal_Mode = Wal;
--#
Pragma Locking_Mode = Exclusive;
--#
Pragma Lock_Status;
--#
Pragma loCK_STATus;
--#
PRAGMA LOCKING_MODE = EXCLUSIVE
--#
BEGIN IMMEDIATE; COMMIT;
--#
INSERT INTO t1 VALUES('Chico');
--#
INSERT INTO t1 VALUES('Harpo');
--#
INSERT INTO t1 VALUES('Groucho');
--#
INSERT INTO t2 VALUES('V', 'VI')
--#
INSERT INTO t2 VALUES('VII', 'VIII')
--#
INSERT INTO t2 VALUES('IX', 'X')
--#
INSERT INTO t1 VALUES(zeroblob(8188*1020));
--#
SELECT rootpage>=8192 FROM sqlite_master WHERE tbl_name = 't2';
--#
INSERT INTO t3 VALUES(randomblob(900));
--#
INSERT INTO t3 SELECT randomblob(900) FROM t3;
--#
INSERT INTO t2 VALUES('goodbye');
--#
INSERT INTO x VALUES('Barton');
--#
INSERT INTO x VALUES('Deakin');
--#
INSERT INTO x VALUES('Watson')
--#
INSERT INTO tx DEFAULT VALUES
--#
INSERT INTO t1 VALUES('3.14', '2.72');
--#
PRAGMA auto_vacuum = 0; PRAGMA synchronous = FULL;
--#
INSERT INTO t1 VALUES(7, zeroblob(12*4096))
--#
INSERT INTO t1 VALUES('abc')
--#
INSERT INTO t1 VALUES('def')
--#
SELECT * FROM data
--#
INSERT INTO t1 VALUES( a_string(800) );                  /*    1 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1;             /*   64 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1;             /*  128*/
--#
INSERT INTO t1 SELECT a_string(800) FROM t1;             /*  256 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1;             /*  512 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1;             /* 1024 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1;             /* 2048 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1 LIMIT 1970;  /* 4018 */
--#
INSERT INTO t1 SELECT a_string(800) FROM t1 LIMIT 100;
--#
CREATE TABLE filler(a,b,c);
--#
PRAGMA auto_vacuum = off
--#
INSERT INTO t1 VALUES('o', 't');
--#
INSERT INTO t1 VALUES('t', 'f');
--#
INSERT INTO t1 VALUES('h', 'h');
--#
INSERT INTO t1 VALUES('l', 'b');
--#
INSERT INTO t1 VALUES('n', 'o');
--#
CREATE TABLE blue(red PRIMARY KEY, green);
--#
SELECT * FROM blue
--#
INSERT INTO blue VALUES(1, 2)
--#
INSERT INTO blue VALUES(3, 4)
--#
INSERT INTO blue VALUES(5, 6)
--#
CREATE TABLE whoami(x);
--#
INSERT INTO whoami VALUES('nobody');
--#
SELECT * FROM whoami
--#
INSERT INTO t1 VALUES('f', 's')
--#
INSERT INTO t1 VALUES('s', 'e')
--#
INSERT INTO t1 VALUES('n', 't')
--#
INSERT INTO t1 VALUES('x', 'x')
--#
PRAGMA wal_checkpoint = truncate;
--#
INSERT INTO t1 VALUES('y', 'y')
--#
INSERT INTO ab VALUES(3, 4);
--#
PRAGMA wal_checkpoint = passive
--#
SELECT test3('2.6.4')
--#
SELECT test4('3.3.2')
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<8200)
  INSERT INTO t1(a,b) SELECT x, zeroblob(300) FROM c;
--#
INSERT INTO t1 VALUES( randstr(900,1100) )
--#
PRAGMA wal_autocheckpoint=50;  -- 50 pages
--#
INSERT INTO t1 VALUES(zeroblob(200000),4);
--#
INSERT INTO t2 VALUES('hi');
--#
PRAGMA journal_size_limit=25000;
--#
PRAGMA journal_size_limit=0;
--#
INSERT INTO t VALUES(randomblob(100));
--#
INSERT INTO t SELECT randomblob(100) FROM t;
--#
INSERT INTO t VALUES('hello');
--#
INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM t1; /*  2 */
--#
INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM t1; /*  4 */
--#
INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM t1; /*  8 */
--#
INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM t1; /* 16 */
--#
INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM t1; /* 32 */
--#
INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM t1; /* 64 */
--#
UPDATE t1 SET b = randomblob(500)
--#
UPDATE t1 SET b = randomblob(500);
--#
SELECT md5sum(a, b) FROM t1;
--#
INSERT INTO t1 VALUES('III', 'IV');
--#
PRAGMA page_size = 1024 ; PRAGMA journal_mode = PERSIST
--#
INSERT INTO t2 VALUES('1', '2');
--#
INSERT INTO t2 VALUES('3', '4');
--#
INSERT INTO t1 VALUES(a_string(300), a_string(500));
--#
INSERT INTO t1 SELECT a_string(300), a_string(500) FROM t1;
--#
INSERT INTO t1 SELECT a_string(300), a_string(500) FROM t1
--#
SELECT a FROM t1 ORDER BY rowid
--#
SELECT b FROM t1 ORDER BY rowid
--#
CREATE TABLE t1 (i INTEGER PRIMARY KEY, b BLOB, t TEXT);
--#
INSERT INTO t1 VALUES(1, randomblob(2048), 'one');
--#
INSERT INTO t1 VALUES(2, randomblob(2048), 'two');
--#
INSERT INTO t1 VALUES(3, randomblob(2048), 'three');
--#
INSERT INTO t1 VALUES(4, randomblob(2048), 'four');
--#
INSERT INTO t1 VALUES(5, randomblob(2048), 'five');
--#
INSERT INTO t1 VALUES(6, randomblob(2048), 'six');
--#
INSERT INTO t1 VALUES(7, randomblob(2048), 'seven');
--#
UPDATE t1 SET b=randomblob(2048) WHERE i=5;
--#
UPDATE t1 SET b=randomblob(2048) WHERE i=6;
--#
UPDATE t1 SET b=randomblob(2048) WHERE i=7;
--#
INSERT INTO t1 VALUES(8, NULL, 'eight');
--#
SELECT i, t FROM t1
--#
INSERT INTO t1 VALUES(8, randomblob(2048), 'eight');
--#
INSERT INTO t1 VALUES(9, randomblob(2048), 'nine');
--#
INSERT INTO t1 VALUES(13, 'thirteen');
--#
INSERT INTO t1 VALUES(21, 'twentyone');
--#
INSERT INTO t1 VALUES(34, 'thirtyfour');
--#
INSERT INTO t1 VALUES(55, 'fiftyfive');
--#
INSERT INTO t1 VALUES(89, 'eightynine');
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /*   2 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /*   4 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /*   8 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /*  16 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /*  32 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /*  64 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /* 128 */
--#
INSERT INTO t1 SELECT randomblob(800) FROM t1;   /* 256 */
--#
SELECT sum(a)==max(b) FROM t1
--#
PRAGMA main.integrity_check
--#
PRAGMA aux.integrity_check
--#
SELECT count(*)==33 OR count(*)==34 FROM t1 WHERE x != 1
--#
SELECT count(*) BETWEEN 34 AND 36 FROM t1 WHERE x != 1
--#
SELECT b FROM t1 WHERE a = 1
--#
INSERT INTO t1 VALUES(randomblob(900));         --  1 row,  1  page
--#
INSERT INTO t1 SELECT * FROM t1;                --  2 rows, 3  pages
--#
INSERT INTO t1 SELECT * FROM t1;                --  4 rows, 5  pages
--#
INSERT INTO t1 SELECT * FROM t1;                --  8 rows, 9  pages
--#
INSERT INTO t1 SELECT * FROM t1;                -- 16 rows, 17 pages
--#
INSERT INTO t1 SELECT * FROM t1 LIMIT 3;        -- 20 rows, 20 pages
--#
PRAGMA wal_autocheckpoint = 128;
--#
PRAGMA journal_size_limit = 16384;
--#
CREATE TABLE t1(a BLOB, b BLOB, UNIQUE(a, b));
--#
INSERT INTO t1 VALUES(randomblob(10), randomblob(1000));
--#
INSERT INTO t1 VALUES(randomblob(25), randomblob(200));
--#
INSERT INTO t1 VALUES(randomblob(25), randomblob(200))
--#
PRAGMA main.synchronous = full;
--#
PRAGMA main.synchronous=FULL;
--#
INSERT INTO t1 VALUES( randomblob(170000) );
--#
CREATE TABLE x(y, z, UNIQUE(y, z));
--#
INSERT INTO x VALUES(randomblob(100), randomblob(100));
--#
INSERT INTO x SELECT randomblob(100), randomblob(100) FROM x;
--#
SELECT count(*) FROM x
--#
CREATE TABLE abc(a PRIMARY KEY);
--#
INSERT INTO abc VALUES(randomblob(1500));
--#
PRAGMA wal_autocheckpoint = 0
--#
INSERT INTO t1 VALUES(randomblob(400));           /* 1 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 2 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 4 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 8 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 16 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 32 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 64 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 128 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 256 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 512 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 1024 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 2048 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 4096 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 8192 */
--#
INSERT INTO t1 SELECT randomblob(400) FROM t1;    /* 16384 */
--#
INSERT INTO abc VALUES(randomblob(900));
--#
INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 1 */
--#
--INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 2 */
      --INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 4 */
      --INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 8 */
    ROLLBACK;
--#
SELECT count(*) FROM abc;
--#
SAVEPOINT spoint;
--#
INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 2 */
--#
INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 4 */
--#
INSERT INTO abc SELECT randomblob(900) FROM abc;    /* 8 */
--#
ROLLBACK TO spoint;
--#
CREATE TABLE z(zz INTEGER PRIMARY KEY, zzz BLOB);
--#
CREATE INDEX zzzz ON z(zzz);
--#
INSERT INTO z VALUES(NULL, randomblob(800));
--#
INSERT INTO z SELECT NULL, randomblob(800) FROM z;
--#
UPDATE z SET zzz = randomblob(799);
--#
INSERT INTO z VALUES(NULL, NULL)
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --    4
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --    8
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --   16
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --   32
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --   64
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --  128
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --  256
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   --  512
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   -- 1024
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   -- 2048
--#
INSERT INTO abc SELECT randomblob(1500) FROM abc;   -- 4096
--#
PRAGMA main.journal_mode = WAL
--#
ROLLBACK TO spoint
--#
SELECT count(*), sum(length(zzz)) FROM z
--#
PRAGMA wal_checkpoint = full;
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s LIMIT 30
  )
  INSERT INTO t1 SELECT randomblob(400), randomblob(400) FROM s;
--#
PRAGMA journal_size_limit = 10000;
--#
INSERT INTO t1 VALUES(1,1)
--#
PRAGMA cache_size = 2;
--#
UPDATE t1 SET a=randomblob(400);
--#
UPDATE t1 SET b=randomblob(400);
--#
CREATE TABLE t1(i PRIMARY KEY, j);
--#
INSERT INTO t1 VALUES(1, 'one')
--#
INSERT INTO t1 VALUES(2, 'two')
--#
CREATE TABLE t3(a PRIMARY KEY, b)
--#
PRAGMA synchronous = NORMAL
--#
PRAGMA wal_autocheckpoint
--#
PRAGMA two.journal_mode
--#
PRAGMA two.journal_mode = DELETE
--#
ATTACH 'test.db2' AS two
--#
INSERT INTO two.t2 DEFAULT VALUES
--#
PRAGMA main.journal_mode = wal
--#
PRAGMA temp.journal_mode = wal
--#
PRAGMA two.journal_mode=WAL;
--#
PRAGMA two.journal_mode;
--#
PRAGMA main.locking_mode;
--#
CREATE INDEX i1y ON t1(y);
--#
WITH cnt(i) AS (
      SELECT 1 UNION ALL SELECT i+1 FROM cnt WHERE i<20
    )
    INSERT INTO t1 SELECT i, randomblob(800) FROM cnt;
--#
WITH cnt(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM cnt WHERE i<20)
        INSERT INTO t2 SELECT i, randomblob(800) FROM cnt;
--#
PRAGMA wal_autocheckpoint=128;
--#
PRAGMA journal_size_limit=16384;
--#
SELECT length(a) FROM t1
--#
PRAGMA wal_autocheckpoint=OFF;
--#
PRAGMA journal_size_limit=12000;
--#
INSERT INTO t1 VALUES(randomblob(50000));
--#
UPDATE t1 SET x=randomblob(50000);
--#
CREATE TABLE b(c);
--#
INSERT INTO b VALUES('Tehran');
--#
INSERT INTO b VALUES('Qom');
--#
INSERT INTO b VALUES('Markazi');
--#
INSERT INTO b VALUES('Gilan');
--#
INSERT INTO b VALUES('Ardabil');
--#
INSERT INTO b VALUES('Qazvin')
--#
INSERT INTO x VALUES('y')
--#
INSERT INTO x VALUES('x')
--#
INSERT INTO t1 VALUES('!');
--#
WITH s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<30 ) 
    INSERT INTO t1(b) SELECT randomblob(800) FROM s;
--#
WITH s(i) AS (
        SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50
      )
      INSERT INTO t1 SELECT randomblob(500), randomblob(500) FROM s;
--#
PRAGMA wal_checkpoint = TRUNCATE
--#
INSERT INTO x1 VALUES(7, 8);
--#
INSERT INTO t1 VALUES(1, 'one'), (3, 'three');
--#
INSERT INTO t1 VALUES(9, 'ten');
--#
INSERT INTO t1 VALUES(9, 'nine');
--#
INSERT INTO t1 VALUES(11, 'eleven');
--#
INSERT INTO t1 VALUES(randomblob(100), randomblob(200));
--#
INSERT INTO t1 SELECT randomblob(100), randomblob(200) FROM t1;
--#
INSERT INTO "t1" VALUES('A',0);
--#
INSERT INTO "t2" VALUES('B',2);
--#
CREATE INDEX i2 ON t1(b)
--#
SELECT count(*) FROM t1 WHERE a!=b
--#
INSERT INTO t1 VALUES(1, randomblob(300));
--#
INSERT INTO t1 VALUES(2, randomblob(300));
--#
INSERT INTO t1 VALUES(3, randomblob(300));
--#
INSERT INTO t2 SELECT blob(400), blob(400) FROM t2
--#
INSERT INTO t1 SELECT md5sum(x) FROM t1;
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y UNIQUE)
--#
CREATE TABLE t1(cnt PRIMARY KEY, sum1, sum2);
--#
CREATE INDEX i1 ON t1(sum1);
--#
CREATE INDEX i2 ON t1(sum2);
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;      /* 32768 */
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;      /* 65536 */
--#
SELECT md5sum(x) FROM t1 WHERE rowid != (SELECT max(rowid) FROM t1);
--#
SELECT x FROM t1 WHERE rowid = (SELECT max(rowid) FROM t1);
--#
SELECT max(cnt) FROM t1
--#
SELECT sum(cnt) FROM t1
--#
SELECT sum(sum1) FROM t1
--#
SELECT cnt, sum1, sum2 FROM t1 ORDER BY cnt
--#
INSERT INTO t1 VALUES(16, 17, 18);
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s LIMIT 20
  )
  INSERT INTO t1 SELECT randomblob(750) FROM s;
--#
WITH s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s LIMIT 20 )
  INSERT INTO t1 SELECT randomblob(75) FROM s;
--#
INSERT INTO t1 VALUES(randomblob(750));
--#
PRAGMA journal_size_limit = 8000;
--#
INSERT INTO t1 VALUES(randomblob(75));
--#
SELECT hex(randomblob(4000))
--#
CREATE TABLE t181(a);
--#
CREATE TABLE t182(b,c);
--#
INSERT INTO t181 VALUES(1);
--#
SELECT DISTINCT a FROM t181 LEFT JOIN t182 ON a=b ORDER BY c IS NULL;
--#
SELECT DISTINCT a FROM t182 RIGHT JOIN t181 ON a=b ORDER BY c IS NULL;
--#
SELECT DISTINCT a FROM t181 LEFT JOIN t182 ON a=b ORDER BY +c;
--#
SELECT DISTINCT a FROM t181 LEFT JOIN t182 ON a=b ORDER BY c;
--#
SELECT DISTINCT a FROM t182 RIGHT JOIN t181 ON a=b ORDER BY c;
--#
INSERT INTO t181 VALUES(1),(1),(1),(1);
--#
SELECT DISTINCT a FROM t182 RIGHT JOIN t181 ON a=b ORDER BY +c;
--#
INSERT INTO t181 VALUES(2);
--#
SELECT DISTINCT a FROM t181 LEFT JOIN t182 ON a=b ORDER BY c IS NULL, +a;
--#
SELECT DISTINCT a FROM t181 LEFT JOIN t182 ON a=b ORDER BY +a, +c IS NULL;
--#
CREATE TABLE t191(a INT UNIQUE NOT NULL, b INT UNIQUE NOT NULL,c,d);
--#
CREATE INDEX t191a ON t1(a);
--#
CREATE INDEX t191b ON t1(b);
--#
CREATE TABLE t192(x INTEGER PRIMARY KEY,y INT, z INT);
--#
EXPLAIN QUERY PLAN
  SELECT t191.rowid FROM t192, t191 WHERE (a=y OR b=y) AND x=?1;
--#
CREATE TABLE t201(x);
--#
CREATE TABLE t202(y, z);
--#
INSERT INTO t201 VALUES('key');
--#
INSERT INTO t202 VALUES('key', -1);
--#
CREATE INDEX t202i ON t202(y, ifnull(z, 0));
--#
SELECT count(*) FROM t201 LEFT JOIN t202 ON (x=y) WHERE ifnull(z, 0) >=0;
--#
CREATE INDEX t12ab ON t12(b, a);
--#
CREATE INDEX t12ac ON t12(c, a);
--#
INSERT INTO t12 VALUES(4, 0, 1);
--#
INSERT INTO t12 VALUES(4, 1, 0);
--#
INSERT INTO t12 VALUES(5, 0, 1);
--#
INSERT INTO t12 VALUES(5, 1, 0);
--#
INSERT INTO t13 VALUES(1), (2), (3), (4);
--#
SELECT * FROM t12 WHERE 
  a = (SELECT * FROM (SELECT count(*) FROM t13 LIMIT 5) ORDER BY 1 LIMIT 10) 
  AND (b=1 OR c=1);
--#
INSERT INTO t1(a) VALUES(NULL),(NULL),(42),(NULL),(NULL);
--#
CREATE TABLE t2(dummy INT);
--#
SELECT count(*) FROM t1 LEFT JOIN t2 ON a IS NOT NULL;
--#
SELECT * FROM t1, t2 WHERE a=y AND y=3;
--#
CREATE UNIQUE INDEX i1 ON t1(c);
--#
CREATE UNIQUE INDEX i2 ON t2(c);
--#
INSERT INTO t2 VALUES(1, 'one', 'i');
--#
INSERT INTO t2 VALUES(2, 'two', 'ii');
--#
INSERT INTO t2 VALUES(3, 'three', 'iii');
--#
UPDATE sqlite_schema SET rootpage = (
    SELECT rootpage FROM sqlite_schema WHERE name = 'i2'
  ) WHERE name = 'i1';
--#
CREATE TABLE t1(a PRIMARY KEY, b, c) WITHOUT ROWID;
--#
CREATE TABLE t0(c0 INTEGER PRIMARY KEY, c1 TEXT);
--#
INSERT INTO t0(c0, c1) VALUES (1, 'a');
--#
CREATE TABLE t1(c0 INT PRIMARY KEY, c1 TEXT);
--#
INSERT INTO t1(c0, c1) VALUES (1, 'a');
--#
SELECT * FROM t0 WHERE '-1' BETWEEN 0 AND t0.c0;
--#
SELECT * FROM t1 WHERE '-1' BETWEEN 0 AND t1.c0;
--#
SELECT * FROM t0 WHERE '-1'>=0 AND '-1'<=t0.c0;
--#
SELECT * FROM t1 WHERE '-1'>=0 AND '-1'<=t1.c0;
--#
SELECT '-1' BETWEEN 0 AND t0.c0 FROM t0;
--#
SELECT '-1' BETWEEN 0 AND t1.c0 FROM t1;
--#
SELECT '-1'>=0 AND '-1'<=t0.c0 FROM t0;
--#
SELECT '-1'>=0 AND '-1'<=t1.c0 FROM t1;
--#
INSERT INTO t1(a) VALUES(9223372036854775807);
--#
SELECT 1 FROM t1 WHERE a>=(9223372036854775807+1);
--#
SELECT a>=9223372036854775807+1 FROM t1;
--#
CREATE INDEX t1b ON t1(b,b,b,b,b,b,b,b,b,b,b,b,b);
--#
INSERT INTO t1(a,b) VALUES(1,1),(15,2),(19,5);
--#
UPDATE t1 SET b=999 WHERE a IN (SELECT 15) AND b IN (1,2);
--#
SELECT DISTINCT 'xyz' FROM pragma_cache_size
      WHERE rowid OR abs(0)
      ORDER BY
      1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
      1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
      1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
      1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
      1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
      1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
      1, 1, 1, 1;
--#
DELETE FROM t1 WHERE c='iii'
--#
INSERT INTO t1 VALUES(4, 'four', 'iii') 
    ON CONFLICT(c) DO UPDATE SET b=NULL
--#
SELECT * FROM t1 WHERE c='iii'
--#
INSERT INTO t2 SELECT 101-w, x, (SELECT max(y) FROM t1)+1-y, y FROM t1;
--#
CREATE INDEX i1w ON t1("w");  -- Verify quoted identifier names
--#
CREATE INDEX i1xy ON t1(`x`,'y' ASC); -- Old MySQL compatibility
--#
CREATE INDEX i2p ON t2(p);
--#
CREATE INDEX i2r ON t2(r);
--#
CREATE INDEX i2qs ON t2(q, s);
--#
SELECT 99 WHERE 0
--#
SELECT 99 WHERE 1
--#
SELECT 99 WHERE 0.1
--#
SELECT 99 WHERE 0.0
--#
SELECT count(*) FROM t1 WHERE t1.w
--#
CREATE INDEX t3bc ON t3(b,c);
--#
CREATE INDEX t3acb ON t3(a,c,b);
--#
INSERT INTO t3 SELECT w, 101-w, y FROM t1;
--#
SELECT count(*), sum(a), sum(b), sum(c) FROM t3;
--#
CREATE INDEX i4xy ON t4(x,y);
--#
CREATE TABLE t5(x PRIMARY KEY);
--#
SELECT * FROM t5 WHERE x<10;
--#
SELECT * FROM t5 WHERE x<10 ORDER BY x DESC;
--#
SELECT * FROM t5 WHERE x=10;
--#
SELECT 1 WHERE abs(random())<0
--#
SELECT count(*) FROM t1 WHERE tclvar('v1');
--#
CREATE TABLE t99(Dte INT, X INT);
--#
DELETE FROM t99 WHERE (Dte = 2451337) OR (Dte = 2451339) OR
     (Dte BETWEEN 2451345 AND 2451347) OR (Dte = 2451351) OR 
     (Dte BETWEEN 2451355 AND 2451356) OR (Dte = 2451358) OR
     (Dte = 2451362) OR (Dte = 2451365) OR (Dte = 2451367) OR
     (Dte BETWEEN 2451372 AND 2451376) OR (Dte BETWEEN 2451382 AND 2451384) OR
     (Dte = 2451387) OR (Dte BETWEEN 2451389 AND 2451391) OR 
     (Dte BETWEEN 2451393 AND 2451395) OR (Dte = 2451400) OR 
     (Dte = 2451402) OR (Dte = 2451404) OR (Dte BETWEEN 2451416 AND 2451418) OR 
     (Dte = 2451422) OR (Dte = 2451426) OR (Dte BETWEEN 2451445 AND 2451446) OR
     (Dte = 2451456) OR (Dte = 2451458) OR (Dte BETWEEN 2451465 AND 2451467) OR
     (Dte BETWEEN 2451469 AND 2451471) OR (Dte = 2451474) OR
     (Dte BETWEEN 2451477 AND 2451501) OR (Dte BETWEEN 2451503 AND 2451509) OR
     (Dte BETWEEN 2451511 AND 2451514) OR (Dte BETWEEN 2451518 AND 2451521) OR
     (Dte BETWEEN 2451523 AND 2451531) OR (Dte BETWEEN 2451533 AND 2451537) OR
     (Dte BETWEEN 2451539 AND 2451544) OR (Dte BETWEEN 2451546 AND 2451551) OR
     (Dte BETWEEN 2451553 AND 2451555) OR (Dte = 2451557) OR
     (Dte BETWEEN 2451559 AND 2451561) OR (Dte = 2451563) OR
     (Dte BETWEEN 2451565 AND 2451566) OR (Dte BETWEEN 2451569 AND 2451571) OR 
     (Dte = 2451573) OR (Dte = 2451575) OR (Dte = 2451577) OR (Dte = 2451581) OR
     (Dte BETWEEN 2451583 AND 2451586) OR (Dte BETWEEN 2451588 AND 2451592) OR 
     (Dte BETWEEN 2451596 AND 2451598) OR (Dte = 2451600) OR
     (Dte BETWEEN 2451602 AND 2451603) OR (Dte = 2451606) OR (Dte = 2451611);
--#
CREATE TABLE t6(a INTEGER PRIMARY KEY, b TEXT);
--#
INSERT INTO t6 VALUES(1,'one');
--#
INSERT INTO t6 VALUES(4,'four');
--#
CREATE INDEX t6i1 ON t6(b);
--#
CREATE TABLE t7(a INTEGER PRIMARY KEY, b TEXT);
--#
INSERT INTO t7 VALUES(1,'one');
--#
INSERT INTO t7 VALUES(4,'four');
--#
CREATE INDEX t7i1 ON t7(b);
--#
CREATE TABLE t8(a INTEGER PRIMARY KEY, b TEXT UNIQUE, c CHAR(100));
--#
INSERT INTO t8(a,b) VALUES(1,'one');
--#
INSERT INTO t8(a,b) VALUES(4,'four');
--#
CREATE TEMP TABLE t1 (a, b, c, d, e);
--#
CREATE TEMP TABLE t2 (f);
--#
SELECT t1.e AS alias FROM t2, t1 WHERE alias = 1 ;
--#
CREATE TABLE a1(id INTEGER PRIMARY KEY, v);
--#
CREATE TABLE a2(id INTEGER PRIMARY KEY, v);
--#
INSERT INTO a1 VALUES(1, 'one');
--#
INSERT INTO a1 VALUES(2, 'two');
--#
INSERT INTO a2 VALUES(1, 'one');
--#
INSERT INTO a2 VALUES(2, 'two');
--#
SELECT * FROM a2 CROSS JOIN a1 WHERE a1.id=1 AND a1.v='one';
--#
CREATE TEMP TABLE foo(idx INTEGER);
--#
INSERT INTO foo VALUES(1);
--#
INSERT INTO foo VALUES(2);
--#
CREATE TEMP TABLE bar(stuff INTEGER);
--#
INSERT INTO bar VALUES(100);
--#
INSERT INTO bar VALUES(200);
--#
INSERT INTO bar VALUES(300);
--#
SELECT bar.RowID id FROM foo, bar WHERE foo.idx = bar.RowID AND id = 2;
--#
CREATE TABLE tbooking (
      id INTEGER PRIMARY KEY,
      eventtype INTEGER NOT NULL
    );
--#
INSERT INTO tbooking VALUES(42, 3);
--#
INSERT INTO tbooking VALUES(43, 4);
--#
SELECT a.id
    FROM tbooking AS a
    WHERE a.eventtype=3;
--#
SELECT a.id, (SELECT b.id FROM tbooking AS b WHERE b.id>a.id)
    FROM tbooking AS a
    WHERE a.eventtype=3;
--#
SELECT a.id, (SELECT b.id FROM tbooking AS b WHERE b.id>a.id)
    FROM (SELECT 1.5 AS id) AS a
--#
CREATE TABLE tother(a, b);
--#
INSERT INTO tother VALUES(1, 3.7);
--#
SELECT id, a FROM tbooking, tother WHERE id>a;
--#
SELECT x, y, w FROM t1 WHERE +w=10
--#
SELECT w, x, y FROM t1 WHERE x IN (1,5) AND y IN (9,8,3025,1000,3969)
       ORDER BY x, y
--#
SELECT w, x, y FROM t1 WHERE x IN (1,5) AND y IN (9,8,3025,1000,3969)
       ORDER BY x DESC, y DESC
--#
SELECT w, x, y FROM t1 WHERE x IN (1,5) AND y IN (9,8,3025,1000,3969)
       ORDER BY x DESC, y
--#
SELECT w, x, y FROM t1 WHERE x IN (1,5) AND y IN (9,8,3025,1000,3969)
       ORDER BY x, y DESC
--#
CREATE TABLE raw(country,date,total,delta, UNIQUE(country,date));
--#
EXPLAIN QUERY PLAN
    WITH
      -- Find the country and min/max date
      init(country, date, fin) AS (SELECT country, min(date), max(date)
         FROM raw WHERE total > 0 GROUP BY country),
    
      -- Generate the date stream for each country
      src(country, date) AS (SELECT raw.country, raw.date
          FROM raw JOIN init i on raw.country = i.country AND raw.date > i.date
          ORDER BY raw.country, raw.date),
    
      -- Generate the x & y for each entry in the country/date stream
      vals(country, date, x, y) AS (SELECT src.country, src.date,
                julianday(raw.date) - julianday(src.date), log(delta+1)
          FROM src JOIN raw on raw.country = src.country
                        AND raw.date > date(src.date,'-7 days')
                        AND raw.date <= src.date AND delta >= 0),
    
      -- Accumulate the data we need
      sums(country, date, x2, x, n, xy, y) AS (SELECT country, date,
              sum(x*x*1.0), sum(x*1.0), sum(1.0), sum(x*y*1.0), sum(y*1.0)
         FROM vals GROUP BY 1, 2),
    
      -- use these to calculate to divisor for the inverse matrix
      mult(country, date, m) AS (SELECT country, date, 1.0/(x2 * n - x * x)
         FROM sums),
    
      -- Build the inverse matrix
      inv(country, date, a,b,c,d) AS (SELECT mult.country, mult.date, n * m,
                -x * m, -x * m, x2 * m
          FROM mult JOIN sums on sums.country=mult.country
                         AND mult.date=sums.date),
    
      -- Calculate the coefficients for the least squares fit
      fit(country, date, a, b) AS (SELECT inv.country, inv.date,
               a * xy + b * y, c * xy + d * y
          FROM inv
          JOIN mult on mult.country = inv.country AND mult.date = inv.date
          JOIN sums on sums.country = mult.country AND sums.date = mult.date
    )
    SELECT *, nFin/nPrev - 1 AS growth, log(2)/log(nFin/nPrev) AS doubling
      FROM (SELECT f.*, exp(b) - 1 AS nFin, exp(a* (-1) + b) - 1 AS nPrev
              FROM fit f JOIN init i on i.country = f.country
                          AND f.date <= date(i.fin,'-3 days'))
     WHERE nPrev > 0 AND nFin > 0;
--#
CREATE INDEX t13a ON t13(a);
--#
INSERT INTO t13 VALUES(4,5);
--#
SELECT * FROM t13 WHERE (1=2 AND a=3) OR a=4;
--#
CREATE TABLE t14a(x INTEGER PRIMARY KEY);
--#
INSERT INTO t14a(x) VALUES(1),(2),(3),(4);
--#
CREATE TABLE t14b(y INTEGER PRIMARY KEY);
--#
INSERT INTO t14b(y) VALUES(1);
--#
SELECT x FROM t14a WHERE x NOT IN (SELECT x FROM t14b);
--#
CREATE TABLE t2249a(a TEXT UNIQUE, x CHAR(100));
--#
CREATE TABLE t2249b(b INTEGER);
--#
INSERT INTO t2249a(a) VALUES('0123');
--#
INSERT INTO t2249b VALUES(123);
--#
SELECT * FROM t1 WHERE x IN (20,21) AND y IN (1,2)
--#
SELECT * FROM t1 WHERE x IN (1,2) AND y IN (-5,-6)
--#
CREATE TABLE tx AS SELECT * FROM t1
--#
SELECT w FROM t1
       WHERE x IN (SELECT x FROM tx WHERE rowid<0)
         AND +y IN (SELECT y FROM tx WHERE rowid=1)
--#
SELECT w FROM t1
       WHERE x IN (SELECT x FROM tx WHERE rowid=1)
         AND y IN (SELECT y FROM tx WHERE rowid<0)
--#
CREATE INDEX tx_xyz ON tx(x, y, z, w);
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 12 AND 14)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 12 AND 14)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 12 AND 14)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 2 AND 4)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 2 AND 4)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 2 AND 4)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN -4 AND -2)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN -4 AND -2)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN -4 AND -2)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 200 AND 300)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 200 AND 300)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE w BETWEEN 200 AND 300)
         AND y IN (SELECT y FROM t1 WHERE w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE +w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE +w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE +w BETWEEN 200 AND 300)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE +w BETWEEN 10 AND 20)
         AND y IN (SELECT y FROM t1 WHERE +w BETWEEN 200 AND 300)
         AND z IN (SELECT z FROM t1 WHERE +w BETWEEN 10 AND 20)
--#
SELECT w FROM tx
       WHERE x IN (SELECT x FROM t1 WHERE +w BETWEEN 200 AND 300)
         AND y IN (SELECT y FROM t1 WHERE +w BETWEEN 10 AND 20)
         AND z IN (SELECT z FROM t1 WHERE +w BETWEEN 10 AND 20)
--#
INSERT INTO t10 VALUES(1,1,1);
--#
INSERT INTO t10 VALUES(1,2,2);
--#
INSERT INTO t10 VALUES(1,3,3);
--#
CREATE INDEX i10 ON t10(a,b);
--#
SELECT count(*) FROM t10;
--#
CREATE TABLE t11(a,b,c,d);
--#
CREATE INDEX i11aba ON t11(a,b,a,c); -- column A occurs twice.
--#
INSERT INTO t11 VALUES(1,2,3,4);
--#
INSERT INTO t11 VALUES(5,6,7,8);
--#
INSERT INTO t11 VALUES(1,2,9,10);
--#
INSERT INTO t11 VALUES(5,11,12,13);
--#
SELECT c FROM t11 WHERE a=1 AND b=2 ORDER BY c;
--#
CREATE INDEX i11cccccccc ON t11(c,c,c,c,c,c,c,c); -- repeated column
--#
SELECT d FROM t11 WHERE c=9;
--#
SELECT d FROM t11 WHERE c IN (1,2,3,4,5);
--#
SELECT d FROM t11 WHERE c=7 OR (a=1 AND b=2) ORDER BY d;
--#
CREATE TABLE x1(a INTEGER PRIMARY KEY, b DEFAULT 1);
--#
WITH RECURSIVE
       cnt(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM cnt WHERE x<50)
    INSERT INTO x1 SELECT x, 1 FROM cnt;
--#
CREATE TABLE x2(x INTEGER PRIMARY KEY);
--#
INSERT INTO x2 VALUES(1);
--#
CREATE TABLE t301(a INTEGER PRIMARY KEY,b,c);
--#
CREATE INDEX t301c ON t301(c);
--#
INSERT INTO t301 VALUES(1,2,3);
--#
INSERT INTO t301 VALUES(2,2,3);
--#
CREATE TABLE t302(x, y);
--#
INSERT INTO t302 VALUES(4,5);
--#
SELECT * FROM t301 WHERE c=3 AND a IS NULL;
--#
SELECT * FROM t301 WHERE c=3 AND a IS NOT NULL;
--#
CREATE TABLE t400(a INTEGER PRIMARY KEY, b, c);
--#
CREATE TABLE t401(p INTEGER PRIMARY KEY, q, r);
--#
CREATE TABLE t402(x INTEGER PRIMARY KEY, y, z);
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t400, t401, t402 WHERE t402.z GLOB 'abc*';
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t400, t401, t402 WHERE t401.r GLOB 'abc*';
--#
EXPLAIN QUERY PLAN
  SELECT * FROM t400, t401, t402 WHERE t400.c GLOB 'abc*';
--#
CREATE TABLE aaa (id INTEGER PRIMARY KEY, type INTEGER,
                    fk INTEGER DEFAULT NULL, parent INTEGER,
                    position INTEGER, title LONGVARCHAR,
                    keyword_id INTEGER, folder_type TEXT,
                    dateAdded INTEGER, lastModified INTEGER);
--#
CREATE INDEX aaa_111 ON aaa (fk, type);
--#
CREATE INDEX aaa_222 ON aaa (parent, position);
--#
CREATE INDEX aaa_333 ON aaa (fk, lastModified);
--#
CREATE TABLE bbb (id INTEGER PRIMARY KEY, type INTEGER,
                    fk INTEGER DEFAULT NULL, parent INTEGER,
                    position INTEGER, title LONGVARCHAR,
                    keyword_id INTEGER, folder_type TEXT,
                    dateAdded INTEGER, lastModified INTEGER);
--#
CREATE INDEX bbb_111 ON bbb (fk, type);
--#
CREATE INDEX bbb_222 ON bbb (parent, position);
--#
CREATE INDEX bbb_333 ON bbb (fk, lastModified);
--#
CREATE TABLE t71(x1 INTEGER PRIMARY KEY, y1);
--#
CREATE TABLE t72(x2 INTEGER PRIMARY KEY, y2);
--#
CREATE TABLE t73(x3, y3);
--#
CREATE TABLE t74(x4, y4);
--#
INSERT INTO t71 VALUES(123,234);
--#
INSERT INTO t72 VALUES(234,345);
--#
INSERT INTO t73 VALUES(123,234);
--#
INSERT INTO t74 VALUES(234,345);
--#
INSERT INTO t74 VALUES(234,678);
--#
SELECT x1 FROM t71 LEFT JOIN t72 ON x2=y1;
--#
SELECT x1 FROM t71 LEFT JOIN t72 ON x2=y1 WHERE y2 IS NULL;
--#
SELECT x1 FROM t71 LEFT JOIN t72 ON x2=y1 WHERE y2 IS NOT NULL;
--#
SELECT x1 FROM t71 LEFT JOIN t72 ON x2=y1 AND y2 IS NULL;
--#
SELECT x1 FROM t71 LEFT JOIN t72 ON x2=y1 AND y2 IS NOT NULL;
--#
SELECT x3 FROM t73 LEFT JOIN t72 ON x2=y3;
--#
SELECT DISTINCT x3 FROM t73 LEFT JOIN t72 ON x2=y3;
--#
SELECT x3 FROM t73 LEFT JOIN t74 ON x4=y3;
--#
SELECT DISTINCT x3 FROM t73 LEFT JOIN t74 ON x4=y3;
--#
CREATE TABLE t1(a,b,c,d);  INSERT INTO t1 VALUES(1,2,3,4);
--#
CREATE TABLE t2(x,y);      INSERT INTO t2 VALUES(3,4);
--#
SELECT 1 FROM t1 JOIN t2 ON x=c AND y=d WHERE d>0;
--#
CREATE TABLE t2(p, q);
--#
INSERT INTO t1 VALUES(111,'one');
--#
INSERT INTO t1 VALUES(222,'two');
--#
INSERT INTO t1 VALUES(333,'three');
--#
INSERT INTO t2 VALUES(1,111);
--#
INSERT INTO t2 VALUES(2,222);
--#
INSERT INTO t2 VALUES(4,444);
--#
CREATE INDEX t2i1 ON t2(p);
--#
INSERT INTO t3 VALUES(999,'nine');
--#
CREATE INDEX t3i1 ON t3(x);
--#
SELECT * FROM t1, t2 LEFT JOIN t3 ON q=x WHERE p=2 AND a=q;
--#
CREATE TABLE parent1(parent1key, child1key, Child2key, child3key);
--#
CREATE TABLE child1 ( child1key NVARCHAR, value NVARCHAR );
--#
CREATE UNIQUE INDEX PKIDXChild1 ON child1 ( child1key );
--#
CREATE TABLE child2 ( child2key NVARCHAR, value NVARCHAR );
--#
INSERT INTO parent1(parent1key,child1key,child2key)
       VALUES ( 1, 'C1.1', 'C2.1' );
--#
INSERT INTO child1 ( child1key, value ) VALUES ( 'C1.1', 'Value for C1.1' );
--#
INSERT INTO child2 ( child2key, value ) VALUES ( 'C2.1', 'Value for C2.1' );
--#
INSERT INTO parent1 ( parent1key, child1key, child2key )
       VALUES ( 2, 'C1.2', 'C2.2' );
--#
INSERT INTO child2 ( child2key, value ) VALUES ( 'C2.2', 'Value for C2.2' );
--#
INSERT INTO parent1 ( parent1key, child1key, child2key )
       VALUES ( 3, 'C1.3', 'C2.3' );
--#
INSERT INTO child1 ( child1key, value ) VALUES ( 'C1.3', 'Value for C1.3' );
--#
INSERT INTO child2 ( child2key, value ) VALUES ( 'C2.3', 'Value for C2.3' );
--#
SELECT parent1.parent1key, child1.value, child2.value
    FROM parent1
    LEFT OUTER JOIN child1 ON child1.child1key = parent1.child1key
    INNER JOIN child2 ON child2.child2key = parent1.child2key;
--#
CREATE TABLE tA(apk integer primary key, ax);
--#
CREATE TABLE tB(bpk integer primary key, bx);
--#
CREATE TABLE tC(cpk integer primary key, cx);
--#
CREATE TABLE tD(dpk integer primary key, dx);
--#
CREATE TABLE t6w(a, w);
--#
INSERT INTO t6w VALUES(1, 'w-one');
--#
INSERT INTO t6w VALUES(2, 'w-two');
--#
INSERT INTO t6w VALUES(9, 'w-nine');
--#
CREATE TABLE t6x(a, x);
--#
INSERT INTO t6x VALUES(1, 'x-one');
--#
INSERT INTO t6x VALUES(3, 'x-three');
--#
INSERT INTO t6x VALUES(9, 'x-nine');
--#
CREATE TABLE t6y(a, y);
--#
INSERT INTO t6y VALUES(1, 'y-one');
--#
INSERT INTO t6y VALUES(4, 'y-four');
--#
INSERT INTO t6y VALUES(9, 'y-nine');
--#
CREATE TABLE t6z(a, z);
--#
INSERT INTO t6z VALUES(1, 'z-one');
--#
INSERT INTO t6z VALUES(5, 'z-five');
--#
INSERT INTO t6z VALUES(9, 'z-nine');
--#
CREATE TABLE u9(a UNIQUE, b);
--#
INSERT INTO u9 VALUES(NULL, 1);
--#
INSERT INTO u9 VALUES(NULL, 2);
--#
SELECT * FROM u9 WHERE a IS NULL
--#
CREATE TABLE t1(w, x, y);
--#
CREATE INDEX i1wxy ON t1(w,x,y);
--#
INSERT INTO t1 VALUES(1,NULL,3);
--#
INSERT INTO t1 VALUES('a','b','c');
--#
INSERT INTO t1 VALUES('a',NULL,'c');
--#
INSERT INTO t1 VALUES(X'78',x'79',x'7a');
--#
INSERT INTO t1 VALUES(X'78',NULL,X'7A');
--#
SELECT rowid FROM t1 ORDER BY w, x, y
--#
SELECT rowid FROM t1 ORDER BY w DESC, x, y
--#
SELECT rowid FROM t1 ORDER BY w, x DESC, y
--#
CREATE TABLE t3(x,y,UNIQUE("x",'y' ASC)); -- Goofy syntax allowed
--#
SELECT * FROM t2 LEFT JOIN t3 ON a=x WHERE +y IS NULL;
--#
SELECT * FROM t2 LEFT JOIN t3 ON a=x WHERE y IS NULL;
--#
SELECT * FROM t2 LEFT JOIN t3 ON a=x WHERE NULL is y;
--#
CREATE TABLE test(col1 TEXT PRIMARY KEY);
--#
INSERT INTO test(col1) values('a');
--#
INSERT INTO test(col1) values('b');
--#
INSERT INTO test(col1) values('c');
--#
CREATE TABLE test2(col1 TEXT PRIMARY KEY);
--#
INSERT INTO test2(col1) values('a');
--#
INSERT INTO test2(col1) values('b');
--#
INSERT INTO test2(col1) values('c');
--#
SELECT * FROM test t1 LEFT OUTER JOIN test2 t2 ON t1.col1 = t2.col1
      WHERE +t2.col1 IS NULL;
--#
SELECT * FROM test t1 LEFT OUTER JOIN test2 t2 ON t1.col1 = t2.col1
      WHERE t2.col1 IS NULL;
--#
SELECT * FROM test t1 LEFT OUTER JOIN test2 t2 ON t1.col1 = t2.col1
      WHERE +t1.col1 IS NULL;
--#
SELECT * FROM test t1 LEFT OUTER JOIN test2 t2 ON t1.col1 = t2.col1
      WHERE t1.col1 IS NULL;
--#
SELECT *
      FROM t2 LEFT JOIN t4 b1
              LEFT JOIN t4 b2 ON b2.x=b1.x AND b2.y IN (b1.y);
--#
INSERT INTO t4 VALUES(1,1,11);
--#
INSERT INTO t4 VALUES(1,2,12);
--#
INSERT INTO t4 VALUES(1,3,13);
--#
INSERT INTO t4 VALUES(2,2,22);
--#
SELECT rowid FROM t4 WHERE x IN (1,9,2,5) AND y IN (1,3,NULL,2) AND z!=13;
--#
SELECT rowid FROM t4 WHERE x IN (1,9,NULL,2) AND y IN (1,3,2) AND z!=13;
--#
CREATE TABLE t5(a,b,c,d,e,f,UNIQUE(a,b,c,d,e,f));
--#
INSERT INTO t5 VALUES(1,1,1,1,1,11111);
--#
INSERT INTO t5 VALUES(2,2,2,2,2,22222);
--#
INSERT INTO t5 VALUES(1,2,3,4,5,12345);
--#
INSERT INTO t5 VALUES(2,3,4,5,6,23456);
--#
SELECT rowid FROM t5
     WHERE a IN (1,9,2) AND b=2 AND c IN (1,2,3,4) AND d>0
--#
SELECT rowid FROM t5
     WHERE a IN (1,NULL,2) AND b=2 AND c IN (1,2,3,4) AND d>0
--#
CREATE TABLE t6(y,z,PRIMARY KEY(y,z));
--#
SELECT * FROM t6 WHERE y=NULL AND z IN ('hello');
--#
CREATE TABLE t8(a, b, c, d);
--#
CREATE INDEX t8_i ON t8(a, b, c);
--#
CREATE TABLE t7(i);
--#
INSERT INTO t7 SELECT i*2 FROM t7;
--#
SELECT sum((
      SELECT d FROM t8 WHERE a = i AND b = i AND c < NULL
    )) FROM t7;
--#
INSERT INTO t1 VALUES(-1);
--#
SELECT * FROM t1 WHERE x<0
--#
SELECT * FROM t1 WHERE x<=0
--#
SELECT * FROM t1 WHERE x=0
--#
SELECT * FROM t1 WHERE x>=0
--#
SELECT * FROM t1 WHERE x>0
--#
SELECT * FROM t1 WHERE x<>0
--#
SELECT * FROM t1 WHERE x<NULL
--#
SELECT * FROM t1 WHERE x<=NULL
--#
SELECT * FROM t1 WHERE x=NULL
--#
SELECT * FROM t1 WHERE x>=NULL
--#
SELECT * FROM t1 WHERE x>NULL
--#
SELECT * FROM t1 WHERE x!=NULL
--#
SELECT * FROM t1 WHERE x IS NULL
--#
SELECT * FROM t1 WHERE x IS NOT NULL
--#
SELECT * FROM t2 WHERE x<0
--#
SELECT * FROM t2 WHERE x<=0
--#
SELECT * FROM t2 WHERE x=0
--#
SELECT * FROM t2 WHERE x>=0
--#
SELECT * FROM t2 WHERE x>0
--#
SELECT * FROM t2 WHERE x<>0
--#
SELECT * FROM t2 WHERE x<NULL
--#
SELECT * FROM t2 WHERE x<=NULL
--#
SELECT * FROM t2 WHERE x=NULL
--#
SELECT * FROM t2 WHERE x>=NULL
--#
SELECT * FROM t2 WHERE x>NULL
--#
SELECT * FROM t2 WHERE x!=NULL
--#
SELECT * FROM t2 WHERE x IS NULL
--#
SELECT * FROM t2 WHERE x IS NOT NULL
--#
SELECT * FROM t3 WHERE x<0
--#
SELECT * FROM t3 WHERE x<=0
--#
SELECT * FROM t3 WHERE x=0
--#
SELECT * FROM t3 WHERE x>=0
--#
SELECT * FROM t3 WHERE x>0
--#
SELECT * FROM t3 WHERE x<>0
--#
SELECT * FROM t3 WHERE x<NULL
--#
SELECT * FROM t3 WHERE x<=NULL
--#
SELECT * FROM t3 WHERE x=NULL
--#
SELECT * FROM t3 WHERE x>=NULL
--#
SELECT * FROM t3 WHERE x>NULL
--#
SELECT * FROM t3 WHERE x!=NULL
--#
SELECT * FROM t3 WHERE x IS NULL
--#
SELECT * FROM t3 WHERE x IS NOT NULL
--#
SELECT x<NULL FROM t3
--#
SELECT x<=NULL FROM t3
--#
SELECT x==NULL FROM t3
--#
SELECT x>NULL FROM t3
--#
SELECT x>=NULL FROM t3
--#
SELECT x!=NULL FROM t3
--#
SELECT x IS NULL FROM t3
--#
SELECT x IS NOT NULL FROM t3
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY,b,c);
--#
INSERT INTO t1 VALUES(1,3,1);
--#
INSERT INTO t1 VALUES(2,4,2);
--#
SELECT * FROM t1 LEFT JOIN t2 ON b=x AND c=1;
--#
SELECT * FROM t1 LEFT JOIN t2 ON x=b AND c=1;
--#
SELECT * FROM t1 LEFT JOIN t2 ON x=b AND 1=c;
--#
SELECT * FROM t1 LEFT JOIN t2 ON b=x AND 1=c;
--#
SELECT * FROM t1 LEFT JOIN t2 ON b=x WHERE c=1;
--#
SELECT * FROM t1 LEFT JOIN t2 ON x=b WHERE c=1;
--#
SELECT * FROM t1 LEFT JOIN t2 ON b=x WHERE 1=c;
--#
SELECT * FROM t1 LEFT JOIN t2 ON x=b WHERE 1=c;
--#
CREATE TABLE t4(x UNIQUE);
--#
INSERT INTO t4 VALUES('def');
--#
INSERT INTO t4 VALUES('ghi');
--#
CREATE TABLE t5(a, b, c, PRIMARY KEY(a,b));
--#
INSERT INTO t5 VALUES('abc','def',123);
--#
INSERT INTO t5 VALUES('def','ghi',456);
--#
SELECT t4a.x, t4b.x, t5.c, t6.v
      FROM t4 AS t4a
           INNER JOIN t4 AS t4b
           LEFT JOIN t5 ON t5.a=t4a.x AND t5.b=t4b.x
           LEFT JOIN (SELECT 1 AS v) AS t6 ON t4a.x=t4b.x
     ORDER BY 1, 2, 3;
--#
CREATE TABLE t(a);
--#
CREATE INDEX ta ON t(a);
--#
INSERT INTO t(a) VALUES(1),(2);
--#
SELECT * FROM t ORDER BY a;
--#
SELECT * FROM t WHERE a<2 OR a<3 ORDER BY a;
--#
DELETE FROM t WHERE a<2 OR a<3;
--#
SELECT * FROM t;
--#
DROP TABLE t;
--#
CREATE TABLE t301 (
      c8 INTEGER PRIMARY KEY,
      c6 INTEGER,
      c4 INTEGER,
      c7 INTEGER,
      FOREIGN KEY (c4) REFERENCES series(c4)
  );
--#
CREATE INDEX t301_c6 on t301(c6);
--#
CREATE INDEX t301_c4 on t301(c4);
--#
CREATE INDEX t301_c7 on t301(c7);
--#
CREATE TABLE t302 (
      c1 INTEGER PRIMARY KEY,
      c8 INTEGER,
      c5 INTEGER,
      c3 INTEGER,
      c2 INTEGER,
      c4 INTEGER,
      FOREIGN KEY (c8) REFERENCES t301(c8)
  );
--#
CREATE INDEX t302_c3 on t302(c3);
--#
CREATE INDEX t302_c8_c3 on t302(c8, c3);
--#
CREATE INDEX t302_c5 on t302(c5);
--#
CREATE TABLE t1(x INT, y INT PRIMARY KEY, z);
--#
INSERT INTO t1 VALUES(0,111,222);
--#
CREATE INDEX t1zxy ON t1(z,x,y);
--#
SELECT y FROM t1
   WHERE (z=222 OR y=111)
     AND (false OR EXISTS(SELECT 1 FROM t0 WHERE t1.y));
--#
INSERT INTO t1 VALUES(2,3,4,5);
--#
INSERT INTO t1 VALUES(3,4,6,8);
--#
INSERT INTO t1 VALUES(4,5,10,15);
--#
INSERT INTO t1 VALUES(5,10,100,1000);
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY,b,c,d,e,f TEXT,g);
--#
INSERT INTO t2 VALUES(1,11,1001,1.001,100.1,'bcdefghij','yxwvuts');
--#
INSERT INTO t2 VALUES(2,22,1001,2.002,100.1,'cdefghijk','yxwvuts');
--#
INSERT INTO t2 VALUES(3,33,1001,3.0029999999999997,100.1,'defghijkl','xwvutsr');
--#
INSERT INTO t2 VALUES(4,44,2002,4.004,200.2,'efghijklm','xwvutsr');
--#
INSERT INTO t2 VALUES(5,55,2002,5.004999999999999,200.2,'fghijklmn','xwvutsr');
--#
INSERT INTO t2 VALUES(6,66,2002,6.005999999999999,200.2,'ghijklmno','xwvutsr');
--#
INSERT INTO t2 VALUES(7,77,3003,7.007,300.29999999999995,'hijklmnop','xwvutsr');
--#
INSERT INTO t2 VALUES(8,88,3003,8.008,300.29999999999995,'ijklmnopq','wvutsrq');
--#
INSERT INTO t2 VALUES(9,99,3003,9.008999999999999,300.29999999999995,'jklmnopqr','wvutsrq');
--#
INSERT INTO t2 VALUES(10,110,4004,10.009999999999998,400.4,'klmnopqrs','wvutsrq');
--#
INSERT INTO t2 VALUES(11,121,4004,11.011,400.4,'lmnopqrst','wvutsrq');
--#
INSERT INTO t2 VALUES(12,132,4004,12.011999999999999,400.4,'mnopqrstu','wvutsrq');
--#
INSERT INTO t2 VALUES(13,143,5005,13.012999999999998,500.5,'nopqrstuv','vutsrqp');
--#
INSERT INTO t2 VALUES(14,154,5005,14.014,500.5,'opqrstuvw','vutsrqp');
--#
INSERT INTO t2 VALUES(15,165,5005,15.014999999999999,500.5,'pqrstuvwx','vutsrqp');
--#
INSERT INTO t2 VALUES(16,176,6006,16.016,600.5999999999999,'qrstuvwxy','vutsrqp');
--#
INSERT INTO t2 VALUES(17,187,6006,17.017,600.5999999999999,'rstuvwxyz','vutsrqp');
--#
INSERT INTO t2 VALUES(18,198,6006,18.017999999999997,600.5999999999999,'stuvwxyza','utsrqpo');
--#
INSERT INTO t2 VALUES(19,209,7007,19.019,700.6999999999999,'tuvwxyzab','utsrqpo');
--#
INSERT INTO t2 VALUES(20,220,7007,20.019999999999996,700.6999999999999,'uvwxyzabc','utsrqpo');
--#
INSERT INTO t2 VALUES(21,231,7007,21.020999999999997,700.6999999999999,'vwxyzabcd','utsrqpo');
--#
INSERT INTO t2 VALUES(22,242,8008,22.022,800.8,'wxyzabcde','utsrqpo');
--#
INSERT INTO t2 VALUES(23,253,8008,23.022999999999996,800.8,'xyzabcdef','tsrqpon');
--#
INSERT INTO t2 VALUES(24,264,8008,24.023999999999997,800.8,'yzabcdefg','tsrqpon');
--#
INSERT INTO t2 VALUES(25,275,9009,25.025,900.9,'zabcdefgh','tsrqpon');
--#
INSERT INTO t2 VALUES(26,286,9009,26.025999999999996,900.9,'abcdefghi','tsrqpon');
--#
INSERT INTO t2 VALUES(27,297,9009,27.026999999999997,900.9,'bcdefghij','tsrqpon');
--#
INSERT INTO t2 VALUES(28,308,10010,28.028,1001.0,'cdefghijk','srqponm');
--#
INSERT INTO t2 VALUES(29,319,10010,29.028999999999996,1001.0,'defghijkl','srqponm');
--#
INSERT INTO t2 VALUES(30,330,10010,30.029999999999998,1001.0,'efghijklm','srqponm');
--#
INSERT INTO t2 VALUES(31,341,11011,31.030999999999995,1101.1,'fghijklmn','srqponm');
--#
INSERT INTO t2 VALUES(32,352,11011,32.032,1101.1,'ghijklmno','srqponm');
--#
INSERT INTO t2 VALUES(33,363,11011,33.032999999999994,1101.1,'hijklmnop','rqponml');
--#
INSERT INTO t2 VALUES(34,374,12012,34.034,1201.1999999999998,'ijklmnopq','rqponml');
--#
INSERT INTO t2 VALUES(35,385,12012,35.035,1201.1999999999998,'jklmnopqr','rqponml');
--#
INSERT INTO t2 VALUES(36,396,12012,36.035999999999994,1201.1999999999998,'klmnopqrs','rqponml');
--#
INSERT INTO t2 VALUES(37,407,13013,37.037,1301.3,'lmnopqrst','rqponml');
--#
INSERT INTO t2 VALUES(38,418,13013,38.038,1301.3,'mnopqrstu','qponmlk');
--#
INSERT INTO t2 VALUES(39,429,13013,39.038999999999994,1301.3,'nopqrstuv','qponmlk');
--#
INSERT INTO t2 VALUES(40,440,14014,40.03999999999999,1401.3999999999999,'opqrstuvw','qponmlk');
--#
INSERT INTO t2 VALUES(41,451,14014,41.041,1401.3999999999999,'pqrstuvwx','qponmlk');
--#
INSERT INTO t2 VALUES(42,462,14014,42.041999999999994,1401.3999999999999,'qrstuvwxy','qponmlk');
--#
INSERT INTO t2 VALUES(43,473,15015,43.04299999999999,1501.5,'rstuvwxyz','ponmlkj');
--#
INSERT INTO t2 VALUES(44,484,15015,44.044,1501.5,'stuvwxyza','ponmlkj');
--#
INSERT INTO t2 VALUES(45,495,15015,45.044999999999995,1501.5,'tuvwxyzab','ponmlkj');
--#
INSERT INTO t2 VALUES(46,506,16016,46.04599999999999,1601.6,'uvwxyzabc','ponmlkj');
--#
INSERT INTO t2 VALUES(47,517,16016,47.047,1601.6,'vwxyzabcd','ponmlkj');
--#
INSERT INTO t2 VALUES(48,528,16016,48.047999999999995,1601.6,'wxyzabcde','onmlkji');
--#
INSERT INTO t2 VALUES(49,539,17017,49.04899999999999,1701.6999999999998,'xyzabcdef','onmlkji');
--#
INSERT INTO t2 VALUES(50,550,17017,50.05,1701.6999999999998,'yzabcdefg','onmlkji');
--#
INSERT INTO t2 VALUES(51,561,17017,51.050999999999995,1701.6999999999998,'zabcdefgh','onmlkji');
--#
INSERT INTO t2 VALUES(52,572,18018,52.05199999999999,1801.8,'abcdefghi','onmlkji');
--#
INSERT INTO t2 VALUES(53,583,18018,53.053,1801.8,'bcdefghij','nmlkjih');
--#
INSERT INTO t2 VALUES(54,594,18018,54.053999999999995,1801.8,'cdefghijk','nmlkjih');
--#
INSERT INTO t2 VALUES(55,605,19019,55.05499999999999,1901.8999999999999,'defghijkl','nmlkjih');
--#
INSERT INTO t2 VALUES(56,616,19019,56.056,1901.8999999999999,'efghijklm','nmlkjih');
--#
INSERT INTO t2 VALUES(57,627,19019,57.056999999999995,1901.8999999999999,'fghijklmn','nmlkjih');
--#
INSERT INTO t2 VALUES(58,638,20020,58.05799999999999,2002.0,'ghijklmno','mlkjihg');
--#
INSERT INTO t2 VALUES(59,649,20020,59.05899999999999,2002.0,'hijklmnop','mlkjihg');
--#
INSERT INTO t2 VALUES(60,660,20020,60.059999999999995,2002.0,'ijklmnopq','mlkjihg');
--#
INSERT INTO t2 VALUES(61,671,21021,61.06099999999999,2102.1,'jklmnopqr','mlkjihg');
--#
INSERT INTO t2 VALUES(62,682,21021,62.06199999999999,2102.1,'klmnopqrs','mlkjihg');
--#
INSERT INTO t2 VALUES(63,693,21021,63.062999999999995,2102.1,'lmnopqrst','lkjihgf');
--#
INSERT INTO t2 VALUES(64,704,22022,64.064,2202.2,'mnopqrstu','lkjihgf');
--#
INSERT INTO t2 VALUES(65,715,22022,65.065,2202.2,'nopqrstuv','lkjihgf');
--#
INSERT INTO t2 VALUES(66,726,22022,66.06599999999999,2202.2,'opqrstuvw','lkjihgf');
--#
INSERT INTO t2 VALUES(67,737,23023,67.067,2302.2999999999997,'pqrstuvwx','lkjihgf');
--#
INSERT INTO t2 VALUES(68,748,23023,68.068,2302.2999999999997,'qrstuvwxy','kjihgfe');
--#
INSERT INTO t2 VALUES(69,759,23023,69.06899999999999,2302.2999999999997,'rstuvwxyz','kjihgfe');
--#
INSERT INTO t2 VALUES(70,770,24024,70.07,2402.3999999999996,'stuvwxyza','kjihgfe');
--#
INSERT INTO t2 VALUES(71,781,24024,71.071,2402.3999999999996,'tuvwxyzab','kjihgfe');
--#
INSERT INTO t2 VALUES(72,792,24024,72.07199999999999,2402.3999999999996,'uvwxyzabc','kjihgfe');
--#
INSERT INTO t2 VALUES(73,803,25025,73.073,2502.5,'vwxyzabcd','jihgfed');
--#
INSERT INTO t2 VALUES(74,814,25025,74.074,2502.5,'wxyzabcde','jihgfed');
--#
INSERT INTO t2 VALUES(75,825,25025,75.07499999999999,2502.5,'xyzabcdef','jihgfed');
--#
INSERT INTO t2 VALUES(76,836,26026,76.076,2602.6,'yzabcdefg','jihgfed');
--#
INSERT INTO t2 VALUES(77,847,26026,77.077,2602.6,'zabcdefgh','jihgfed');
--#
INSERT INTO t2 VALUES(78,858,26026,78.07799999999999,2602.6,'abcdefghi','ihgfedc');
--#
INSERT INTO t2 VALUES(79,869,27027,79.079,2702.7,'bcdefghij','ihgfedc');
--#
INSERT INTO t2 VALUES(80,880,27027,80.07999999999998,2702.7,'cdefghijk','ihgfedc');
--#
INSERT INTO t2 VALUES(81,891,27027,81.08099999999999,2702.7,'defghijkl','ihgfedc');
--#
INSERT INTO t2 VALUES(82,902,28028,82.082,2802.7999999999997,'efghijklm','ihgfedc');
--#
INSERT INTO t2 VALUES(83,913,28028,83.08299999999998,2802.7999999999997,'fghijklmn','hgfedcb');
--#
INSERT INTO t2 VALUES(84,924,28028,84.08399999999999,2802.7999999999997,'ghijklmno','hgfedcb');
--#
INSERT INTO t2 VALUES(85,935,29029,85.085,2902.8999999999996,'hijklmnop','hgfedcb');
--#
INSERT INTO t2 VALUES(86,946,29029,86.08599999999998,2902.8999999999996,'ijklmnopq','hgfedcb');
--#
INSERT INTO t2 VALUES(87,957,29029,87.08699999999999,2902.8999999999996,'jklmnopqr','hgfedcb');
--#
INSERT INTO t2 VALUES(88,968,30030,88.088,3003.0,'klmnopqrs','gfedcba');
--#
INSERT INTO t2 VALUES(89,979,30030,89.08899999999998,3003.0,'lmnopqrst','gfedcba');
--#
INSERT INTO t2 VALUES(90,990,30030,90.08999999999999,3003.0,'mnopqrstu','gfedcba');
--#
INSERT INTO t2 VALUES(91,1001,31031,91.091,3103.1,'nopqrstuv','gfedcba');
--#
INSERT INTO t2 VALUES(92,1012,31031,92.09199999999998,3103.1,'opqrstuvw','gfedcba');
--#
INSERT INTO t2 VALUES(93,1023,31031,93.09299999999999,3103.1,'pqrstuvwx','fedcbaz');
--#
INSERT INTO t2 VALUES(94,1034,32032,94.094,3203.2,'qrstuvwxy','fedcbaz');
--#
INSERT INTO t2 VALUES(95,1045,32032,95.09499999999998,3203.2,'rstuvwxyz','fedcbaz');
--#
INSERT INTO t2 VALUES(96,1056,32032,96.09599999999999,3203.2,'stuvwxyza','fedcbaz');
--#
INSERT INTO t2 VALUES(97,1067,33033,97.097,3303.2999999999997,'tuvwxyzab','fedcbaz');
--#
INSERT INTO t2 VALUES(98,1078,33033,98.09799999999998,3303.2999999999997,'uvwxyzabc','edcbazy');
--#
INSERT INTO t2 VALUES(99,1089,33033,99.09899999999999,3303.2999999999997,'vwxyzabcd','edcbazy');
--#
INSERT INTO t2 VALUES(100,1100,34034,100.1,3403.3999999999996,'wxyzabcde','edcbazy');
--#
CREATE INDEX t2f ON t2(f);
--#
CREATE INDEX t2g ON t2(g);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY,b,c,d,e,f TEXT,g);
--#
CREATE INDEX t3b ON t3(b,c);
--#
CREATE INDEX t3c ON t3(c,e);
--#
CREATE INDEX t3d ON t3(d,g);
--#
CREATE INDEX t3e ON t3(e,f,g);
--#
CREATE INDEX t3f ON t3(f,b,d,c);
--#
CREATE INDEX t3g ON t3(g,f);
--#
CREATE TABLE t600(a PRIMARY KEY, b) WITHOUT rowid;
--#
CREATE INDEX t600b ON t600(b);
--#
INSERT INTO t600 VALUES('state','screen'),('exact','dolphin'),('green','mercury');
--#
SELECT a, b, '|' FROM t600 WHERE a=='state' OR b='mercury' ORDER BY +a;
--#
CREATE TABLE t1(a, b TEXT, c);
--#
INSERT INTO t1 VALUES(3,  'three', 'III');
--#
INSERT INTO t1 VALUES(6,  'six',   'VI');
--#
INSERT INTO t1 VALUES(9,  'nine',  'IX');
--#
SELECT b FROM e1;
--#
SELECT c FROM e1 WHERE a=1 OR b='three';
--#
CREATE INDEX i3 ON t2(d);
--#
CREATE INDEX i4 ON t2(e);
--#
INSERT INTO t2 VALUES(1,  NULL,         'I');
--#
INSERT INTO t2 VALUES(2,  'four',       'IV');
--#
INSERT INTO t2 VALUES(3,  NULL,         'IX');
--#
INSERT INTO t2 VALUES(4,  'sixteen',    'XVI');
--#
INSERT INTO t2 VALUES(5,  NULL,         'XXV');
--#
INSERT INTO t2 VALUES(6,  'thirtysix',  'XXXVI');
--#
INSERT INTO t2 VALUES(7,  'fortynine',  'XLIX');
--#
INSERT INTO t2 VALUES(8,  'sixtyeight', 'LXIV');
--#
INSERT INTO t2 VALUES(9,  'eightyone',  'LXXXIX');
--#
INSERT INTO t2 VALUES(10, NULL,         'C');
--#
CREATE TABLE t3(a INTEGER, b REAL, c TEXT);
--#
CREATE TABLE t4(f INTEGER, g REAL, h TEXT);
--#
INSERT INTO t3 VALUES('hills', NULL, 1415926535);
--#
INSERT INTO t3 VALUES('and', 'of', NULL);
--#
INSERT INTO t3 VALUES('have', 'towering', 53594.08128);
--#
INSERT INTO t3 VALUES(NULL, 45.64856692, 'Not');
--#
INSERT INTO t3 VALUES('same', 5028841971, NULL);
--#
INSERT INTO t3 VALUES('onlookers', 'in', 8214808651);
--#
INSERT INTO t3 VALUES(346.0348610, 2643383279, NULL);
--#
INSERT INTO t3 VALUES(1415926535, 'of', 'are');
--#
INSERT INTO t3 VALUES(NULL, 0.4811174502, 'snapshots');
--#
INSERT INTO t3 VALUES('over', 'the', 8628034825);
--#
INSERT INTO t3 VALUES(8628034825, 66.59334461, 2847564.823);
--#
INSERT INTO t3 VALUES('onlookers', 'same', 'and');
--#
INSERT INTO t3 VALUES(NULL, 'light', 6939937510);
--#
INSERT INTO t3 VALUES('from', 'their', 'viewed');
--#
INSERT INTO t3 VALUES('from', 'Alpine', 'snapshots');
--#
INSERT INTO t3 VALUES('from', 'sometimes', 'unalike');
--#
INSERT INTO t3 VALUES(1339.360726, 'light', 'have');
--#
INSERT INTO t3 VALUES(6939937510, 3282306647, 'other');
--#
INSERT INTO t3 VALUES('paintings', 8628034825, 'all');
--#
INSERT INTO t3 VALUES('paintings', NULL, 'same');
--#
INSERT INTO t3 VALUES('Alpine', 378678316.5, 'unalike');
--#
INSERT INTO t3 VALUES('Alpine', NULL, 'same');
--#
INSERT INTO t3 VALUES(1339.360726, 2847564.823, 'over');
--#
INSERT INTO t3 VALUES('villages', 'their', 'have');
--#
INSERT INTO t3 VALUES('unalike', 'remarkably', 'in');
--#
INSERT INTO t3 VALUES('and', 8979323846, 'and');
--#
INSERT INTO t3 VALUES(NULL, 1415926535, 'an');
--#
INSERT INTO t3 VALUES(271.2019091, 8628034825, 0.4811174502);
--#
INSERT INTO t3 VALUES('all', 3421170679, 'the');
--#
INSERT INTO t3 VALUES('Not', 'and', 1415926535);
--#
INSERT INTO t3 VALUES('of', 'other', 'light');
--#
INSERT INTO t3 VALUES(NULL, 'towering', 'Not');
--#
INSERT INTO t3 VALUES(346.0348610, NULL, 'other');
--#
INSERT INTO t3 VALUES('Not', 378678316.5, NULL);
--#
INSERT INTO t3 VALUES('snapshots', 8628034825, 'of');
--#
INSERT INTO t3 VALUES(3282306647, 271.2019091, 'and');
--#
INSERT INTO t3 VALUES(50.58223172, 378678316.5, 5028841971);
--#
INSERT INTO t3 VALUES(50.58223172, 2643383279, 'snapshots');
--#
INSERT INTO t3 VALUES('writings', 8979323846, 8979323846);
--#
INSERT INTO t3 VALUES('onlookers', 'his', 'in');
--#
INSERT INTO t3 VALUES('unalike', 8628034825, 1339.360726);
--#
INSERT INTO t3 VALUES('of', 'Alpine', 'and');
--#
INSERT INTO t3 VALUES('onlookers', NULL, 'from');
--#
INSERT INTO t3 VALUES('writings', 'it', 1339.360726);
--#
INSERT INTO t3 VALUES('it', 'and', 'villages');
--#
INSERT INTO t3 VALUES('an', 'the', 'villages');
--#
INSERT INTO t3 VALUES(8214808651, 8214808651, 'same');
--#
INSERT INTO t3 VALUES(346.0348610, 'light', 1415926535);
--#
INSERT INTO t3 VALUES(NULL, 8979323846, 'and');
--#
INSERT INTO t3 VALUES(NULL, 'same', 1339.360726);
--#
INSERT INTO t4 VALUES('his', 'from', 'an');
--#
INSERT INTO t4 VALUES('snapshots', 'or', NULL);
--#
INSERT INTO t4 VALUES('Alpine', 'have', 'it');
--#
INSERT INTO t4 VALUES('have', 'peak', 'remarkably');
--#
INSERT INTO t4 VALUES('hills', NULL, 'Not');
--#
INSERT INTO t4 VALUES('same', 'from', 2643383279);
--#
INSERT INTO t4 VALUES('have', 'angle', 8628034825);
--#
INSERT INTO t4 VALUES('sometimes', 'it', 2847564.823);
--#
INSERT INTO t4 VALUES(0938446095, 'peak', 'of');
--#
INSERT INTO t4 VALUES(8628034825, 'and', 'same');
--#
INSERT INTO t4 VALUES('and', 271.2019091, 'their');
--#
INSERT INTO t4 VALUES('the', 'of', 'remarkably');
--#
INSERT INTO t4 VALUES('and', 3421170679, 1415926535);
--#
INSERT INTO t4 VALUES('and', 'in', 'all');
--#
INSERT INTO t4 VALUES(378678316.5, 0.4811174502, 'snapshots');
--#
INSERT INTO t4 VALUES('it', 'are', 'have');
--#
INSERT INTO t4 VALUES('angle', 'snapshots', 378678316.5);
--#
INSERT INTO t4 VALUES('from', 1415926535, 8628034825);
--#
INSERT INTO t4 VALUES('snapshots', 'angle', 'have');
--#
INSERT INTO t4 VALUES(3421170679, 0938446095, 'Not');
--#
INSERT INTO t4 VALUES('peak', NULL, 0.4811174502);
--#
INSERT INTO t4 VALUES('same', 'have', 'Alpine');
--#
INSERT INTO t4 VALUES(271.2019091, 66.59334461, 0938446095);
--#
INSERT INTO t4 VALUES(8979323846, 'his', 'an');
--#
INSERT INTO t4 VALUES(NULL, 'and', 3282306647);
--#
INSERT INTO t4 VALUES('remarkably', NULL, 'Not');
--#
INSERT INTO t4 VALUES('villages', 4543.266482, 'his');
--#
INSERT INTO t4 VALUES(2643383279, 'paintings', 'onlookers');
--#
INSERT INTO t4 VALUES(1339.360726, 'of', 'the');
--#
INSERT INTO t4 VALUES('peak', 'other', 'peak');
--#
INSERT INTO t4 VALUES('it', 'or', 8979323846);
--#
INSERT INTO t4 VALUES('onlookers', 'Not', 'towering');
--#
INSERT INTO t4 VALUES(NULL, 'peak', 'Not');
--#
INSERT INTO t4 VALUES('of', 'have', 6939937510);
--#
INSERT INTO t4 VALUES('light', 'hills', 0.4811174502);
--#
INSERT INTO t4 VALUES(5028841971, 'Not', 'it');
--#
INSERT INTO t4 VALUES('and', 'Not', NULL);
--#
INSERT INTO t4 VALUES(346.0348610, 'villages', NULL);
--#
INSERT INTO t4 VALUES(8979323846, NULL, 6939937510);
--#
INSERT INTO t4 VALUES('an', 'light', 'peak');
--#
INSERT INTO t4 VALUES(5028841971, 6939937510, 'light');
--#
INSERT INTO t4 VALUES('sometimes', 'peak', 'peak');
--#
INSERT INTO t4 VALUES(378678316.5, 5028841971, 'an');
--#
INSERT INTO t4 VALUES(378678316.5, 'his', 'Alpine');
--#
INSERT INTO t4 VALUES('from', 'of', 'all');
--#
INSERT INTO t4 VALUES(0938446095, 'same', NULL);
--#
INSERT INTO t4 VALUES(0938446095, 'Alpine', NULL);
--#
INSERT INTO t4 VALUES('his', 'of', 378678316.5);
--#
INSERT INTO t4 VALUES(271.2019091, 'viewed', 3282306647);
--#
INSERT INTO t4 VALUES('hills', 'all', 'peak');
--#
CREATE TABLE t5(s);
--#
INSERT INTO t5 VALUES('tab-t5');
--#
CREATE TABLE t6(t);
--#
INSERT INTO t6 VALUES(123456);
--#
DROP INDEX IF EXISTS i5;
--#
DROP INDEX IF EXISTS i6;
--#
DROP INDEX IF EXISTS i7;
--#
DROP INDEX IF EXISTS i8;
--#
CREATE TABLE tA(
      a, b, c, d, e, f, g, h, 
      i, j, k, l, m, n, o, p
    );
--#
SELECT * FROM tA WHERE
      a=1 AND b=2 AND c=3 AND d=4 AND e=5 AND f=6 AND g=7 AND h=8 AND
      i=1 AND j=2 AND k=3 AND l=4 AND m=5 AND n=6 AND o=7 AND
      (p = 1 OR p = 2 OR p = 3)
--#
SELECT * FROM tA WHERE
      a=1 AND b=2 AND c=3 AND d=4 AND e=5 AND f=6 AND g=7 AND h=8 AND
      i=1 AND j=2 AND k=3 AND l=4 AND m=5 AND
      (p = 1 OR p = 2 OR p = 3) AND n=6 AND o=7
--#
INSERT INTO tA VALUES(1, 2, 3, 4, 5, 6, 7, 8, 1, 2, 3, 4, 5, 6, 7, 8);
--#
CREATE UNIQUE INDEX tAI ON tA(p);
--#
CREATE TABLE tB(x);
--#
INSERT INTO tB VALUES('x');
--#
SELECT a, x FROM tA LEFT JOIN tB ON (
      a=1 AND b=2 AND c=3 AND d=4 AND e=5 AND f=6 AND g=7 AND h=8 AND
      i=1 AND j=2 AND k=3 AND l=4 AND m=5 AND n=6 AND o=7 AND
      (p = 1 OR p = 2 OR p = 3)
    )
--#
SELECT 1 FROM t1 JOIN t1 USING(a)
   WHERE (a=1)
      OR (a=2 AND (SELECT 4 FROM t2,(SELECT 5 FROM t1 ORDER BY a) WHERE a));
--#
CREATE TABLE t5(a, b, c, d, e, f, g, x, y);
--#
INSERT INTO t5
     SELECT a, b, c, e, d, f, g,
            CASE WHEN (a&1)!=0 THEN 'y' ELSE 'n' END,
            CASE WHEN (a&2)!=0 THEN 'y' ELSE 'n' END
       FROM t1;
--#
CREATE INDEX t5xb ON t5(x, b);
--#
CREATE INDEX t5xc ON t5(x, c);
--#
CREATE INDEX t5xd ON t5(x, d);
--#
CREATE INDEX t5xe ON t5(x, e);
--#
CREATE INDEX t5xf ON t5(x, f);
--#
CREATE INDEX t5xg ON t5(x, g);
--#
CREATE INDEX t5yb ON t5(y, b);
--#
CREATE INDEX t5yc ON t5(y, c);
--#
CREATE INDEX t5yd ON t5(y, d);
--#
CREATE INDEX t5ye ON t5(y, e);
--#
CREATE INDEX t5yf ON t5(y, f);
--#
CREATE INDEX t5yg ON t5(y, g);
--#
CREATE TABLE t6(a, b, c, e, d, f, g, x, y);
--#
INSERT INTO t6 SELECT * FROM t5;
--#
ANALYZE t5;
--#
SELECT a FROM t6 WHERE x='y' AND (b=913 OR c=27027) ORDER BY a;
--#
SELECT a FROM t6 WHERE x='n' AND (b=913 OR c=27027) ORDER BY a;
--#
SELECT a FROM t6 WHERE (x='y' OR y='y') AND b=913 ORDER BY a;
--#
SELECT a FROM t6 WHERE (x='y' OR y='y') AND c=27027 ORDER BY a;
--#
SELECT a FROM t1 INDEXED BY t1b
     WHERE +b>1000
       AND (c=31031 OR d IS NULL)
     ORDER BY +a
--#
SELECT a FROM t1 INDEXED BY t1c
     WHERE b>1000
       AND (c=31031 OR d IS NULL)
     ORDER BY +a
--#
SELECT a FROM t1 INDEXED BY t1d
     WHERE b>1000
       AND (c=31031 OR d IS NULL)
     ORDER BY +a
--#
DELETE FROM t1 INDEXED BY t1b
     WHERE (+b IS NULL AND c NOT NULL AND d NOT NULL)
        OR (b NOT NULL AND c IS NULL AND d NOT NULL)
        OR (b NOT NULL AND c NOT NULL AND d IS NULL)
--#
UPDATE t1 INDEXED BY t1b SET a=a+100
     WHERE (+b IS NULL AND c NOT NULL AND d NOT NULL)
        OR (b NOT NULL AND c IS NULL AND d NOT NULL)
        OR (b NOT NULL AND c NOT NULL AND d IS NULL)
--#
UPDATE t1 INDEXED BY t1b SET a=a+100
       WHERE (b IS NULL AND c NOT NULL AND d NOT NULL)
          OR (b NOT NULL AND c IS NULL AND d NOT NULL)
          OR (b NOT NULL AND c NOT NULL AND d IS NULL)
--#
DELETE FROM t1 INDEXED BY t1b
       WHERE (b IS NULL AND c NOT NULL AND d NOT NULL)
          OR (b NOT NULL AND c IS NULL AND d NOT NULL)
          OR (b NOT NULL AND c NOT NULL AND d IS NULL)
--#
INSERT INTO t1 VALUES(1,11,1001,1.001,100.1,'bcdefghij','yxwvuts');
--#
INSERT INTO t1 VALUES(2,22,1001,2.002,100.1,'cdefghijk','yxwvuts');
--#
INSERT INTO t1 VALUES(3,33,1001,3.003,100.1,'defghijkl','xwvutsr');
--#
INSERT INTO t1 VALUES(4,44,2002,4.004,200.2,'efghijklm','xwvutsr');
--#
INSERT INTO t1 VALUES(5,55,2002,5.005,200.2,'fghijklmn','xwvutsr');
--#
INSERT INTO t1 VALUES(6,66,2002,6.006,200.2,'ghijklmno','xwvutsr');
--#
INSERT INTO t1 VALUES(7,77,3003,7.007,300.3,'hijklmnop','xwvutsr');
--#
INSERT INTO t1 VALUES(8,88,3003,8.008,300.3,'ijklmnopq','wvutsrq');
--#
INSERT INTO t1 VALUES(9,99,3003,9.009,300.3,'jklmnopqr','wvutsrq');
--#
INSERT INTO t1 VALUES(10,110,4004,10.01,400.4,'klmnopqrs','wvutsrq');
--#
INSERT INTO t1 VALUES(11,121,4004,11.011,400.4,'lmnopqrst','wvutsrq');
--#
INSERT INTO t1 VALUES(12,132,4004,12.012,400.4,'mnopqrstu','wvutsrq');
--#
INSERT INTO t1 VALUES(13,143,5005,13.013,500.5,'nopqrstuv','vutsrqp');
--#
INSERT INTO t1 VALUES(14,154,5005,14.014,500.5,'opqrstuvw','vutsrqp');
--#
INSERT INTO t1 VALUES(15,165,5005,15.015,500.5,'pqrstuvwx','vutsrqp');
--#
INSERT INTO t1 VALUES(16,176,6006,16.016,600.6,'qrstuvwxy','vutsrqp');
--#
INSERT INTO t1 VALUES(17,187,6006,17.017,600.6,'rstuvwxyz','vutsrqp');
--#
INSERT INTO t1 VALUES(18,198,6006,18.018,600.6,'stuvwxyza','utsrqpo');
--#
INSERT INTO t1 VALUES(19,209,7007,19.019,700.7,'tuvwxyzab','utsrqpo');
--#
INSERT INTO t1 VALUES(20,220,7007,20.02,700.7,'uvwxyzabc','utsrqpo');
--#
INSERT INTO t1 VALUES(21,231,7007,21.021,700.7,'vwxyzabcd','utsrqpo');
--#
INSERT INTO t1 VALUES(22,242,8008,22.022,800.8,'wxyzabcde','utsrqpo');
--#
INSERT INTO t1 VALUES(23,253,8008,23.023,800.8,'xyzabcdef','tsrqpon');
--#
INSERT INTO t1 VALUES(24,264,8008,24.024,800.8,'yzabcdefg','tsrqpon');
--#
INSERT INTO t1 VALUES(25,275,9009,25.025,900.9,'zabcdefgh','tsrqpon');
--#
INSERT INTO t1 VALUES(26,286,9009,26.026,900.9,'abcdefghi','tsrqpon');
--#
INSERT INTO t1 VALUES(27,297,9009,27.027,900.9,'bcdefghij','tsrqpon');
--#
INSERT INTO t1 VALUES(28,308,10010,28.028,1001.0,'cdefghijk','srqponm');
--#
INSERT INTO t1 VALUES(29,319,10010,29.029,1001.0,'defghijkl','srqponm');
--#
INSERT INTO t1 VALUES(30,330,10010,30.03,1001.0,'efghijklm','srqponm');
--#
INSERT INTO t1 VALUES(31,341,11011,31.031,1101.1,'fghijklmn','srqponm');
--#
INSERT INTO t1 VALUES(32,352,11011,32.032,1101.1,'ghijklmno','srqponm');
--#
INSERT INTO t1 VALUES(33,363,11011,33.033,1101.1,'hijklmnop','rqponml');
--#
INSERT INTO t1 VALUES(34,374,12012,34.034,1201.2,'ijklmnopq','rqponml');
--#
INSERT INTO t1 VALUES(35,385,12012,35.035,1201.2,'jklmnopqr','rqponml');
--#
INSERT INTO t1 VALUES(36,396,12012,36.036,1201.2,'klmnopqrs','rqponml');
--#
INSERT INTO t1 VALUES(37,407,13013,37.037,1301.3,'lmnopqrst','rqponml');
--#
INSERT INTO t1 VALUES(38,418,13013,38.038,1301.3,'mnopqrstu','qponmlk');
--#
INSERT INTO t1 VALUES(39,429,13013,39.039,1301.3,'nopqrstuv','qponmlk');
--#
INSERT INTO t1 VALUES(40,440,14014,40.04,1401.4,'opqrstuvw','qponmlk');
--#
INSERT INTO t1 VALUES(41,451,14014,41.041,1401.4,'pqrstuvwx','qponmlk');
--#
INSERT INTO t1 VALUES(42,462,14014,42.042,1401.4,'qrstuvwxy','qponmlk');
--#
INSERT INTO t1 VALUES(43,473,15015,43.043,1501.5,'rstuvwxyz','ponmlkj');
--#
INSERT INTO t1 VALUES(44,484,15015,44.044,1501.5,'stuvwxyza','ponmlkj');
--#
INSERT INTO t1 VALUES(45,495,15015,45.045,1501.5,'tuvwxyzab','ponmlkj');
--#
INSERT INTO t1 VALUES(46,506,16016,46.046,1601.6,'uvwxyzabc','ponmlkj');
--#
INSERT INTO t1 VALUES(47,517,16016,47.047,1601.6,'vwxyzabcd','ponmlkj');
--#
INSERT INTO t1 VALUES(48,528,16016,48.048,1601.6,'wxyzabcde','onmlkji');
--#
INSERT INTO t1 VALUES(49,539,17017,49.049,1701.7,'xyzabcdef','onmlkji');
--#
INSERT INTO t1 VALUES(50,550,17017,50.05,1701.7,'yzabcdefg','onmlkji');
--#
INSERT INTO t1 VALUES(51,561,17017,51.051,1701.7,'zabcdefgh','onmlkji');
--#
INSERT INTO t1 VALUES(52,572,18018,52.052,1801.8,'abcdefghi','onmlkji');
--#
INSERT INTO t1 VALUES(53,583,18018,53.053,1801.8,'bcdefghij','nmlkjih');
--#
INSERT INTO t1 VALUES(54,594,18018,54.054,1801.8,'cdefghijk','nmlkjih');
--#
INSERT INTO t1 VALUES(55,605,19019,55.055,1901.9,'defghijkl','nmlkjih');
--#
INSERT INTO t1 VALUES(56,616,19019,56.056,1901.9,'efghijklm','nmlkjih');
--#
INSERT INTO t1 VALUES(57,627,19019,57.057,1901.9,'fghijklmn','nmlkjih');
--#
INSERT INTO t1 VALUES(58,638,20020,58.058,2002.0,'ghijklmno','mlkjihg');
--#
INSERT INTO t1 VALUES(59,649,20020,59.059,2002.0,'hijklmnop','mlkjihg');
--#
INSERT INTO t1 VALUES(60,660,20020,60.06,2002.0,'ijklmnopq','mlkjihg');
--#
INSERT INTO t1 VALUES(61,671,21021,61.061,2102.1,'jklmnopqr','mlkjihg');
--#
INSERT INTO t1 VALUES(62,682,21021,62.062,2102.1,'klmnopqrs','mlkjihg');
--#
INSERT INTO t1 VALUES(63,693,21021,63.063,2102.1,'lmnopqrst','lkjihgf');
--#
INSERT INTO t1 VALUES(64,704,22022,64.064,2202.2,'mnopqrstu','lkjihgf');
--#
INSERT INTO t1 VALUES(65,715,22022,65.065,2202.2,'nopqrstuv','lkjihgf');
--#
INSERT INTO t1 VALUES(66,726,22022,66.066,2202.2,'opqrstuvw','lkjihgf');
--#
INSERT INTO t1 VALUES(67,737,23023,67.067,2302.3,'pqrstuvwx','lkjihgf');
--#
INSERT INTO t1 VALUES(68,748,23023,68.068,2302.3,'qrstuvwxy','kjihgfe');
--#
INSERT INTO t1 VALUES(69,759,23023,69.069,2302.3,'rstuvwxyz','kjihgfe');
--#
INSERT INTO t1 VALUES(70,770,24024,70.07,2402.4,'stuvwxyza','kjihgfe');
--#
INSERT INTO t1 VALUES(71,781,24024,71.071,2402.4,'tuvwxyzab','kjihgfe');
--#
INSERT INTO t1 VALUES(72,792,24024,72.072,2402.4,'uvwxyzabc','kjihgfe');
--#
INSERT INTO t1 VALUES(73,803,25025,73.073,2502.5,'vwxyzabcd','jihgfed');
--#
INSERT INTO t1 VALUES(74,814,25025,74.074,2502.5,'wxyzabcde','jihgfed');
--#
INSERT INTO t1 VALUES(75,825,25025,75.075,2502.5,'xyzabcdef','jihgfed');
--#
INSERT INTO t1 VALUES(76,836,26026,76.076,2602.6,'yzabcdefg','jihgfed');
--#
INSERT INTO t1 VALUES(77,847,26026,77.077,2602.6,'zabcdefgh','jihgfed');
--#
INSERT INTO t1 VALUES(78,858,26026,78.078,2602.6,'abcdefghi','ihgfedc');
--#
INSERT INTO t1 VALUES(79,869,27027,79.079,2702.7,'bcdefghij','ihgfedc');
--#
INSERT INTO t1 VALUES(80,880,27027,80.08,2702.7,'cdefghijk','ihgfedc');
--#
INSERT INTO t1 VALUES(81,891,27027,81.081,2702.7,'defghijkl','ihgfedc');
--#
INSERT INTO t1 VALUES(82,902,28028,82.082,2802.8,'efghijklm','ihgfedc');
--#
INSERT INTO t1 VALUES(83,913,28028,83.083,2802.8,'fghijklmn','hgfedcb');
--#
INSERT INTO t1 VALUES(84,924,28028,84.084,2802.8,'ghijklmno','hgfedcb');
--#
INSERT INTO t1 VALUES(85,935,29029,85.085,2902.9,'hijklmnop','hgfedcb');
--#
INSERT INTO t1 VALUES(86,946,29029,86.086,2902.9,'ijklmnopq','hgfedcb');
--#
INSERT INTO t1 VALUES(87,957,29029,87.087,2902.9,'jklmnopqr','hgfedcb');
--#
INSERT INTO t1 VALUES(88,968,30030,88.088,3003.0,'klmnopqrs','gfedcba');
--#
INSERT INTO t1 VALUES(89,979,30030,89.089,3003.0,'lmnopqrst','gfedcba');
--#
INSERT INTO t1 VALUES(90,NULL,30030,90.09,3003.0,'mnopqrstu','gfedcba');
--#
INSERT INTO t1 VALUES(91,1001,NULL,91.091,3103.1,'nopqrstuv','gfedcba');
--#
INSERT INTO t1 VALUES(92,1012,31031,NULL,3103.1,'opqrstuvw','gfedcba');
--#
INSERT INTO t1 VALUES(93,1023,31031,93.093,NULL,'pqrstuvwx','fedcbaz');
--#
INSERT INTO t1 VALUES(94,1034,32032,94.094,3203.2,NULL,'fedcbaz');
--#
INSERT INTO t1 VALUES(95,1045,32032,95.095,3203.2,'rstuvwxyz',NULL);
--#
INSERT INTO t1 VALUES(96,NULL,NULL,96.096,3203.2,'stuvwxyza','fedcbaz');
--#
INSERT INTO t1 VALUES(97,1067,33033,NULL,NULL,'tuvwxyzab','fedcbaz');
--#
INSERT INTO t1 VALUES(98,1078,33033,98.098,3303.3,NULL,NULL);
--#
INSERT INTO t1 VALUES(99,NULL,NULL,NULL,NULL,NULL,NULL);
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY,b,c,d,e,f,g);
--#
CREATE INDEX t2b ON t2(b,c);
--#
CREATE INDEX t2c ON t2(c,e);
--#
CREATE INDEX t2d ON t2(d,g);
--#
CREATE INDEX t2e ON t2(e,f,g);
--#
CREATE INDEX t2f ON t2(f,b,d,c);
--#
CREATE INDEX t2g ON t2(g,f);
--#
INSERT INTO t3 VALUES(1,80);
--#
INSERT INTO t3 VALUES(2,80);
--#
CREATE TABLE t4(a INTEGER PRIMARY KEY,b,c,d,e,f,g);
--#
INSERT INTO t4 SELECT * FROM t1;
--#
CREATE INDEX t4b ON t4(b);
--#
SELECT count(*) FROM t1 UNION ALL SELECT a FROM t1 WHERE a>=85
--#
SELECT count(*) FROM t1 UNION ALL
    SELECT a FROM t1 WHERE a>=85;
--#
SELECT count(*) FROM t1 UNION ALL
    SELECT a FROM t1 WHERE a BETWEEN 85 AND 100;
--#
SELECT count(*) FROM t1 UNION ALL
    SELECT a FROM t1 WHERE a BETWEEN 85 AND 200;
--#
SELECT count(*) FROM t1 UNION ALL
    SELECT a FROM t1 WHERE a IN (5,31,57,82,83,84,85,86,87);
--#
SELECT count(*) FROM t1 UNION ALL
    SELECT a FROM t1 WHERE a%100 IN (5,31,57,82,83,84,85,86,87) ORDER BY rowid;
--#
CREATE TABLE t81(a INTEGER PRIMARY KEY, b, c, d);
--#
CREATE TABLE t82(x INTEGER PRIMARY KEY, y);
--#
CREATE TABLE t83(p INTEGER PRIMARY KEY, q);
--#
INSERT INTO t81 VALUES(2,3,4,5);
--#
INSERT INTO t81 VALUES(3,4,5,6);
--#
INSERT INTO t82 VALUES(2,4);
--#
INSERT INTO t83 VALUES(5,55);
--#
SELECT *
      FROM t81 LEFT JOIN t82 ON y=b JOIN t83
     WHERE c==p OR d==p
     ORDER BY +a;
--#
SELECT *
      FROM t81 LEFT JOIN (t82) ON y=b JOIN t83
     WHERE c==p OR d==p
     ORDER BY +a;
--#
SELECT *
      FROM (t81) LEFT JOIN (main.t82) ON y=b JOIN t83
     WHERE c==p OR d==p
     ORDER BY +a;
--#
CREATE TABLE t91(x); INSERT INTO t91 VALUES(1);
--#
CREATE TABLE t92(y INTEGER PRIMARY KEY,a,b);
--#
INSERT INTO t92 VALUES(1,2,3);
--#
SELECT 1 FROM t91 LEFT JOIN t92 ON a=2 OR b=3;
--#
SELECT 2 FROM t91 LEFT JOIN t92 ON a=2 AND b=3;
--#
SELECT 3 FROM t91 LEFT JOIN t92 ON (a=2 OR b=3) AND y IS NULL;
--#
SELECT 4 FROM t91 LEFT JOIN t92 ON (a=2 AND b=3) AND y IS NULL;
--#
CREATE TEMP TABLE x9 AS SELECT * FROM t91 LEFT JOIN t92 ON a=2 OR b=3;
--#
SELECT 5 FROM x9 WHERE y IS NULL;
--#
SELECT 6 FROM t91 LEFT JOIN t92 ON a=2 OR b=3 WHERE y IS NULL;
--#
SELECT 7 FROM t91 LEFT JOIN t92 ON a=2 AND b=3 WHERE y IS NULL;
--#
SELECT 8 FROM t91 LEFT JOIN t92 ON a=22 OR b=33 WHERE y IS NULL;
--#
SELECT 9 FROM t91 LEFT JOIN t92 ON a=22 AND b=33 WHERE y IS NULL;
--#
CREATE TABLE t101 (id INTEGER PRIMARY KEY);
--#
INSERT INTO t101 VALUES (1);
--#
SELECT * FROM t101 AS t0
         LEFT JOIN t101 AS t1 ON t1.id BETWEEN 10 AND 20
         JOIN t101 AS t2 ON (t2.id = t0.id OR (t2.id<>555 AND t2.id=t1.id));
--#
CREATE TABLE t102 (id TEXT UNIQUE NOT NULL);
--#
INSERT INTO t102 VALUES ('1');
--#
SELECT * FROM t102 AS t0
         LEFT JOIN t102 AS t1 ON t1.id GLOB 'abc%'
         JOIN t102 AS t2 ON (t2.id = t0.id OR (t2.id<>555 AND t2.id=t1.id));
--#
SELECT * FROM t1 WHERE b=2 AND a IS NULL;
--#
SELECT * FROM t1 WHERE b=2 AND a IS NOT NULL;
--#
PRAGMA reverse_unordered_selects=on;
--#
SELECT a FROM t1 WHERE b=-99 OR b>1;
--#
CREATE INDEX t1aa ON t1(a,a);
--#
UPDATE sqlite_stat1 SET stat='27 3 3' WHERE idx='t1aa';
--#
PRAGMA reverse_unordered_selects (1) ;
--#
SELECT a FROM t1 WHERE  a=1 OR a=2;
--#
INSERT INTO t1 values(2,'hello','world');
--#
INSERT INTO t1 VALUES(3,4.53,NULL);
--#
PRAGMA reverse_unordered_selects=1;
--#
SELECT * FROM t1 ORDER BY rowid;
--#
PRAGMA reverse_unordered_selects;
--#
PRAGMA reverse_unordered_selects=0;
--#
SELECT * FROM t1 WHERE a>0;
--#
SELECT * FROM t1 WHERE a>0 ORDER BY rowid;
--#
SELECT * FROM t1 WHERE b>0;
--#
SELECT * FROM t1 WHERE b>0 ORDER BY b;
--#
DROP INDEX t2x;
--#
CREATE TABLE t1(x,y);    -- affinity of t1.y is NONE
--#
INSERT INTO t1 VALUES(1,99);
--#
CREATE TABLE t2(a, b TEXT);  -- affinity of t2.b is TEXT
--#
INSERT INTO t2 VALUES(2,99);
--#
SELECT x, a, y=b FROM t1, t2 ORDER BY +x, +a;
--#
SELECT x, a, y=b FROM t1, t2 WHERE y=b;
--#
SELECT x, a, y=b FROM t1, t2 WHERE b=y;
--#
SELECT x, a, y=b FROM t1, t2 WHERE +y=+b;
--#
CREATE TABLE t1(x, y TEXT);    -- affinity of t1.y is TEXT
--#
CREATE TABLE t2(a, b BLOB);  -- affinity of t2.b is NONE
--#
CREATE TABLE t1(x, y BLOB);    -- affinity of t1.y is NONE
--#
INSERT INTO t2 VALUES(2,'99');
--#
SELECT x, a, y=b FROM t1, t2;
--#
INSERT INTO t1 VALUES(1,'99');
--#
CREATE TABLE t2(a, b NUMERIC);  -- affinity of t2.b is NUMERIC
--#
CREATE TABLE t2(a, b INT);  -- affinity of t2.b is INTEGER
--#
CREATE TABLE t2(a, b REAL);  -- affinity of t2.b is REAL
--#
INSERT INTO t2 VALUES(2,99.0);
--#
CREATE TABLE t1(x, y NUMERIC);  -- affinity of t1.y is NUMERIC
--#
CREATE TABLE t1(x, y INT);  -- affinity of t1.y is INTEGER
--#
CREATE TABLE t1(x, y REAL);  -- affinity of t1.y is REAL
--#
INSERT INTO t1 VALUES(1,99.0);
--#
CREATE TABLE t1(i INTEGER PRIMARY KEY, a, b INTEGER);
--#
INSERT INTO t1 VALUES(2, 1, 1);
--#
INSERT INTO t1 VALUES(3, 1, 2);
--#
INSERT INTO t1 VALUES(4, 1, 2);
--#
INSERT INTO t1 VALUES(5, 1, 2);
--#
INSERT INTO t1 VALUES(6, 1, 3);
--#
INSERT INTO t1 VALUES(7, 1, 3);
--#
INSERT INTO t1 VALUES(8, 2, 1);
--#
INSERT INTO t1 VALUES(9, 2, 1);
--#
INSERT INTO t1 VALUES(10, 2, 2);
--#
INSERT INTO t1 VALUES(11, 2, 2);
--#
INSERT INTO t1 VALUES(12, 2, 2);
--#
INSERT INTO t1 VALUES(13, 2, 3);
--#
INSERT INTO t1 VALUES(14, 2, 3);
--#
INSERT INTO t1 VALUES(15, 2, 1);
--#
INSERT INTO t1 VALUES(16, 2, 1);
--#
INSERT INTO t1 VALUES(17, 2, 2);
--#
INSERT INTO t1 VALUES(18, 2, 2);
--#
INSERT INTO t1 VALUES(19, 2, 2);
--#
INSERT INTO t1 VALUES(20, 2, 3);
--#
INSERT INTO t1 VALUES(21, 2, 3);
--#
CREATE TABLE t(i,j,k,m,n);
--#
CREATE INDEX ijk ON t(i,j,k);
--#
CREATE INDEX jmn ON t(j,m,n);
--#
INSERT INTO t VALUES(3, 3, 'three', 3, 'tres');
--#
INSERT INTO t VALUES(2, 2, 'two', 2, 'dos');
--#
INSERT INTO t VALUES(1, 1, 'one', 1, 'uno');
--#
INSERT INTO t VALUES(4, 4, 'four', 4, 'cuatro');
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2);
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (+i=2 AND j=2);
--#
SELECT n FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2);
--#
SELECT k, n FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2);
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2) OR (i=3 AND j=3);
--#
SELECT n FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2) OR (i=3 AND j=3);
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (j=2 AND m=2);
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2) OR (j=3 AND m=3);
--#
SELECT n FROM t WHERE (i=1 AND j=1) OR (i=2 AND j=2) OR (j=3 AND m=3);
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (j=2 AND m=2) OR (i=3 AND j=3);
--#
SELECT n FROM t WHERE (i=1 AND j=1) OR (j=2 AND m=2) OR (i=3 AND j=3);
--#
SELECT k FROM t WHERE (j=1 AND m=1) OR (i=2 AND j=2) OR (i=3 AND j=3);
--#
SELECT k FROM t WHERE (i=1 AND j=1) OR (j=2 AND i=2) OR (i=3 AND j=3);
--#
SELECT k FROM t WHERE (i=1 AND j=2) OR (i=2 AND j=1) OR (i=3 AND j=4);
--#
SELECT k FROM t WHERE (i=1 AND (j=1 or j=2)) OR (i=3 AND j=3);
--#
INSERT INTO t1 VALUES(5,6,7,8);
--#
INSERT INTO t2 VALUES(2,7);
--#
SELECT a, x FROM t1 JOIN t2 ON +y=d OR x=7 ORDER BY a, x;
--#
SELECT a, x FROM t1 JOIN t2 ON y=d OR x=7 ORDER BY a, x;
--#
CREATE UNIQUE INDEX i3 ON t3(a, b);
--#
INSERT INTO t3 VALUES(1, 'one', 'i');
--#
INSERT INTO t3 VALUES(3, 'three', 'iii');
--#
INSERT INTO t3 VALUES(6, 'six', 'vi');
--#
INSERT INTO t3 VALUES(2, 'two', 'ii');
--#
INSERT INTO t3 VALUES(4, 'four', 'iv');
--#
INSERT INTO t3 VALUES(5, 'five', 'v');
--#
CREATE TABLE t4(x PRIMARY KEY, y);
--#
INSERT INTO t4 VALUES('a', 'one');
--#
INSERT INTO t4 VALUES('b', 'two');
--#
CREATE TABLE t44(a INTEGER, b INTEGER);
--#
INSERT INTO t44 VALUES(1,2);
--#
INSERT INTO t44 VALUES(3,4);
--#
SELECT *
    FROM t44 AS x
       LEFT JOIN (SELECT a AS c, b AS d FROM t44) AS y ON a=c
   WHERE d=4 OR d IS NULL;
--#
SELECT *
    FROM t44 AS x
       LEFT JOIN (SELECT a AS c, b AS d FROM t44) AS y ON a=c
   WHERE d=4 OR d IS NULL
   ORDER BY a;
--#
CREATE TABLE t46(c INTEGER, d INTEGER);
--#
INSERT INTO t46 SELECT a, b FROM t44;
--#
SELECT * FROM t44 LEFT JOIN t46 ON a=c
   WHERE d=4 OR d IS NULL;
--#
SELECT * FROM t44 LEFT JOIN t46 ON a=c
   WHERE d=4 OR d IS NULL
   ORDER BY a;
--#
CREATE TABLE t(c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12,c13,c14,c15,c16,c17);
--#
CREATE INDEX tc0 ON t(c0);
--#
CREATE INDEX tc1 ON t(c1);
--#
CREATE INDEX tc2 ON t(c2);
--#
CREATE INDEX tc3 ON t(c3);
--#
CREATE INDEX tc4 ON t(c4);
--#
CREATE INDEX tc5 ON t(c5);
--#
CREATE INDEX tc6 ON t(c6);
--#
CREATE INDEX tc7 ON t(c7);
--#
CREATE INDEX tc8 ON t(c8);
--#
CREATE INDEX tc9 ON t(c9);
--#
CREATE INDEX tc10 ON t(c10);
--#
CREATE INDEX tc11 ON t(c11);
--#
CREATE INDEX tc12 ON t(c12);
--#
CREATE INDEX tc13 ON t(c13);
--#
CREATE INDEX tc14 ON t(c14);
--#
CREATE INDEX tc15 ON t(c15);
--#
CREATE INDEX tc16 ON t(c16);
--#
CREATE INDEX tc17 ON t(c17);
--#
INSERT INTO t(c0, c16) VALUES (1,1);
--#
SELECT * FROM t WHERE
    c0=1 or  c1=1 or  c2=1 or  c3=1 or
    c4=1 or  c5=1 or  c6=1 or  c7=1 or
    c8=1 or  c9=1 or c10=1 or c11=1 or
    c12=1 or c13=1 or c14=1 or c15=1 or
    c16=1 or c17=1;
--#
DELETE FROM t;
--#
INSERT INTO t(c0,c17) VALUES(1,1);
--#
INSERT INTO t(c0,c15) VALUES(1,1);
--#
CREATE TABLE x1(a, b, c, d, e);
--#
CREATE INDEX x1a  ON x1(a);
--#
CREATE INDEX x1bc ON x1(b, c);
--#
CREATE INDEX x1cd ON x1(c, d);
--#
INSERT INTO x1 VALUES(1, 2, 3, 4, 'A');
--#
INSERT INTO x1 VALUES(5, 6, 7, 8, 'B');
--#
INSERT INTO x1 VALUES(9, 10, 11, 12, 'C');
--#
INSERT INTO x1 VALUES(13, 14, 15, 16, 'D');
--#
INSERT INTO t1(a,b) VALUES(null,2);
--#
CREATE VIEW t2 AS SELECT * FROM t1 WHERE b<10 OR a<7 ORDER BY b;
--#
SELECT t1.* FROM t1 LEFT JOIN t2 ON abs(t1.a)=abs(t2.b);
--#
CREATE TABLE y2(x, y);
--#
CREATE INDEX y2xy ON y2(x, y);
--#
INSERT INTO y1 VALUES(1, 1);
--#
INSERT INTO y2 VALUES(3, 3);
--#
SELECT * FROM y1 LEFT JOIN y2 ON ((x=1 AND y=b) OR (x=2 AND y=b))
--#
CREATE TABLE foo (Id INTEGER PRIMARY KEY, fa INTEGER, fb INTEGER);
--#
CREATE TABLE bar (Id INTEGER PRIMARY KEY, ba INTEGER, bb INTEGER);
--#
INSERT INTO foo VALUES(1, 1, 1);
--#
INSERT INTO foo VALUES(2, 1, 2);
--#
INSERT INTO foo VALUES(3, 1, 3);
--#
INSERT INTO foo VALUES(4, 1, 4);
--#
INSERT INTO foo VALUES(5, 1, 5);
--#
INSERT INTO foo VALUES(6, 1, 6);
--#
INSERT INTO foo VALUES(7, 1, 7);
--#
INSERT INTO foo VALUES(8, 1, 8);
--#
INSERT INTO foo VALUES(9, 1, 9);
--#
INSERT INTO bar VALUES(NULL, 1, 1);
--#
INSERT INTO bar VALUES(NULL, 2, 2);
--#
INSERT INTO bar VALUES(NULL, 3, 3);
--#
INSERT INTO bar VALUES(NULL, 1, 4);
--#
INSERT INTO bar VALUES(NULL, 2, 5);
--#
INSERT INTO bar VALUES(NULL, 3, 6);
--#
INSERT INTO bar VALUES(NULL, 1, 7);
--#
INSERT INTO bar VALUES(NULL, 2, 8);
--#
INSERT INTO bar VALUES(NULL, 3, 9);
--#
SELECT 
    bar.Id, bar.ba, bar.bb, foo.fb
    FROM foo LEFT JOIN bar
           ON (bar.ba = 1 AND bar.bb = foo.fb)
           OR (bar.ba = 5 AND bar.bb = foo.fb);
--#
CREATE INDEX idx_bar ON bar(ba, bb);
--#
CREATE TABLE t41(a,b,c);
--#
INSERT INTO t41 VALUES(1,2,3), (4,5,6);
--#
CREATE TABLE t42(d,e,f);
--#
INSERT INTO t42 VALUES(3,6,9), (4,8,12);
--#
SELECT * FROM t41 AS x LEFT JOIN t42 AS y ON (y.d=x.c) OR (y.e=x.b);
--#
CREATE INDEX t42d ON t42(d);
--#
CREATE INDEX t42e ON t42(e);
--#
SELECT * FROM t41 AS x LEFT JOIN t42 AS y ON (y.d=x.c) OR (y.d=x.b);
--#
INSERT INTO t1 VALUES(1,10), (2,20), (3,30), (2,22), (3, 33);
--#
UPDATE t1 SET c=a*rowid+10000;
--#
INSERT INTO t2 VALUES(4,44),(5,55),(6,66),(7,77);
--#
INSERT INTO t2 SELECT x+4, (x+4)*11 FROM t2;
--#
INSERT INTO t2 SELECT x+8, (x+8)*11 FROM t2;
--#
INSERT INTO t2 SELECT x+16, (x+16)*11 FROM t2;
--#
INSERT INTO t2 SELECT x+32, (x+32)*11 FROM t2;
--#
INSERT INTO t2 SELECT x+64, (x+32)*11 FROM t2;
--#
ALTER TABLE t2 ADD COLUMN z;
--#
UPDATE t2 SET z=2;
--#
CREATE UNIQUE INDEX t2zx ON t2(z,x);
--#
EXPLAIN QUERY PLAN SELECT x FROM t1, t2 WHERE a=z AND c=x;
--#
EXPLAIN QUERY PLAN SELECT x FROM t2, t1 WHERE a=z AND c=x;
--#
CREATE UNIQUE INDEX i2 ON t2(d);
--#
CREATE UNIQUE INDEX i2 ON t1(b);
--#
CREATE UNIQUE INDEX i3 ON t2(d);
--#
CREATE UNIQUE INDEX i1 ON t1(a, b);
--#
CREATE TABLE t4(a,b,c,d,e, PRIMARY KEY(a,b,c));
--#
CREATE INDEX t4adc ON t4(a,d,c);
--#
CREATE UNIQUE INDEX t4aebc ON t4(a,e,b,c);
--#
EXPLAIN QUERY PLAN SELECT rowid FROM t4 WHERE a=? AND b=?;
--#
CREATE TABLE t1(f1);
--#
CREATE TABLE t2(f2);
--#
CREATE INDEX t2f ON t2(f2);
--#
WITH w(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM w WHERE i<1000
  )
  INSERT INTO t2 SELECT -1 FROM w;
--#
SELECT count(*) FROM t1, t2 WHERE t2.rowid = +t1.rowid
--#
SELECT count(*) FROM t1, t2 WHERE (
    t2.rowid = +t1.rowid OR t2.f2 = t1.f1
  )
--#
SELECT count(*) FROM t1, t2 WHERE (
    t2.rowid = +t1.rowid OR (t2.f2 = t1.f1 AND t1.f1!=-1)
  )
--#
SELECT * FROM t6 WHERE 1 IN (SELECT value FROM json_each(x));
--#
INSERT INTO t6 VALUES
     (0,null,'{"a":0,"b":[3,4,5],"c":{"x":4.5,"y":7.8}}'),
     (1,null,'{"a":1,"b":[3,4,5],"c":{"x":4.5,"y":7.8}}'),
     (2,null,'{"a":9,"b":[3,4,5],"c":{"x":4.5,"y":7.8}}');
--#
SELECT * FROM t6
     WHERE (EXISTS (SELECT 1 FROM json_each(t6.c) AS x WHERE x.value=1));
--#
CREATE TABLE t(json JSON);
--#
SELECT * FROM t
     WHERE(EXISTS(SELECT 1 FROM json_each(t.json,"$.foo") j
                   WHERE j.value = 'meep'));
--#
INSERT INTO t VALUES('{"xyzzy":null}');
--#
INSERT INTO t VALUES('{"foo":"meep","other":12345}');
--#
INSERT INTO t VALUES('{"foo":"bingo","alt":5.25}');
--#
DROP TABLE IF EXISTS cd;
--#
CREATE TABLE cd ( cdid INTEGER PRIMARY KEY NOT NULL, genreid integer );
--#
CREATE INDEX cd_idx_genreid ON cd (genreid);
--#
INSERT INTO cd  ( cdid, genreid ) VALUES
                     ( 1,    1 ),
                     ( 2, NULL ),
                     ( 3, NULL ),
                     ( 4, NULL ),
                     ( 5, NULL );
--#
SELECT cdid
    FROM cd me
  WHERE 2 > (
    SELECT COUNT( * )
      FROM cd rownum__emulation
    WHERE
      (
        me.genreid IS NOT NULL
          AND
        rownum__emulation.genreid IS NULL
      )
        OR
      (
        me.genreid IS NOT NULL
          AND
        rownum__emulation.genreid IS NOT NULL
          AND
        rownum__emulation.genreid < me.genreid
      )
        OR
      (
        ( me.genreid = rownum__emulation.genreid OR ( me.genreid IS NULL
  AND rownum__emulation.genreid IS NULL ) )
          AND
        rownum__emulation.cdid > me.cdid
      )
  );
--#
INSERT INTO t1(a,b) VALUES(1,1);
--#
CREATE TABLE t2(aa INTEGER PRIMARY KEY, bb);
--#
INSERT INTO t2(aa,bb) VALUES(1,1),(2,NULL),(3,NULL);
--#
SELECT (
    SELECT COUNT(*) FROM t2
     WHERE ( t1.b IS NOT NULL AND t2.bb IS NULL )
        OR ( t2.bb < t1.b )
        OR ( t1.b IS t2.bb AND t2.aa > t1.a )
    )
    FROM t1;
--#
INSERT INTO t1(a,b) VALUES(1,'abcxyz');
--#
CREATE TABLE t2(aa INTEGER PRIMARY KEY, bb TEXT);
--#
INSERT INTO t2(aa,bb) VALUES(1,'abc'),(2,'wxyz'),(3,'xyz');
--#
CREATE INDEX t2bb ON t2(bb);
--#
EXPLAIN SELECT (
    SELECT COUNT(*) FROM t2
     WHERE ( t1.b GLOB 'a*z' AND t2.bb='xyz' )
        OR ( t2.bb = t1.b )
        OR ( t2.aa = t1.a )
    )
    FROM t1;
--#
INSERT INTO composer VALUES(1, 'W. A. Mozart');
--#
INSERT INTO composer VALUES(2, 'Beethoven');
--#
INSERT INTO composer VALUES(3, 'Thomas Tallis');
--#
INSERT INTO composer VALUES(4, 'Joseph Hayden');
--#
INSERT INTO composer VALUES(5, 'Thomas Weelkes');
--#
INSERT INTO composer VALUES(6, 'J. S. Bach');
--#
INSERT INTO composer VALUES(7, 'Orlando Gibbons');
--#
INSERT INTO composer VALUES(8, 'Josquin des Prés');
--#
INSERT INTO composer VALUES(9, 'Byrd');
--#
INSERT INTO composer VALUES(10, 'Francis Poulenc');
--#
INSERT INTO composer VALUES(11, 'Mendelsshon');
--#
INSERT INTO composer VALUES(12, 'Zoltán Kodály');
--#
INSERT INTO composer VALUES(13, 'Handel');
--#
INSERT INTO album VALUES(100, 'Kodály: Missa Brevis');
--#
INSERT INTO album VALUES(101, 'Messiah');
--#
INSERT INTO album VALUES(102, 'Missa Brevis in D-, K.65');
--#
INSERT INTO album VALUES(103, 'The complete English anthems');
--#
INSERT INTO album VALUES(104, 'Mass in B Minor, BWV 232');
--#
INSERT INTO track VALUES(10005, 12, 100, 'Sanctus');
--#
INSERT INTO track VALUES(10007, 12, 100, 'Agnus Dei');
--#
INSERT INTO track VALUES(10115, 13, 101, 'Surely He Hath Borne Our Griefs');
--#
INSERT INTO track VALUES(10129, 13, 101, 'Since By Man Came Death');
--#
INSERT INTO track VALUES(10206, 1, 102, 'Agnus Dei');
--#
INSERT INTO track VALUES(10301, 3, 103, 'If Ye Love Me');
--#
INSERT INTO track VALUES(10402, 6, 104, 'Domine Deus');
--#
INSERT INTO track VALUES(10403, 6, 104, 'Qui tollis');
--#
SELECT DISTINCT aname
    FROM album, composer, track
   WHERE unlikely(cname LIKE '%bach%')
     AND composer.cid=track.cid
     AND album.aid=track.aid;
--#
SELECT DISTINCT aname
    FROM album, composer, track
   WHERE likelihood(cname LIKE '%bach%', 0.5)
     AND composer.cid=track.cid
     AND album.aid=track.aid;
--#
SELECT DISTINCT aname
    FROM album, composer, track
   WHERE cname LIKE '%bach%'
     AND composer.cid=track.cid
     AND album.aid=track.aid;
--#
SELECT DISTINCT aname
    FROM album, composer, track
   WHERE cname LIKE '%bach%'
     AND unlikely(composer.cid=track.cid)
     AND unlikely(album.aid=track.aid);
--#
CREATE TABLE a(a1 PRIMARY KEY, a2);
--#
CREATE TABLE b(b1 PRIMARY KEY, b2);
--#
INSERT INTO t4 VALUES('right'),('wrong');
--#
SELECT DISTINCT x
   FROM (SELECT x FROM t4 GROUP BY x)
   WHERE x='right'
   ORDER BY x;
--#
CREATE TABLE t1(i int, x, y, z);
--#
INSERT INTO t1 VALUES (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4);
--#
CREATE TABLE t2(i int, bool char);
--#
INSERT INTO t2 VALUES(1,'T'), (2,'F');
--#
SELECT count(*) FROM t1 LEFT JOIN t2 ON t1.i=t2.i AND bool='T';
--#
SELECT count(*) FROM t1 LEFT JOIN t2 ON likely(t1.i=t2.i) AND bool='T';
--#
INSERT INTO t1 VALUES(9,1),(1,2);
--#
SELECT likely(a), x FROM t1, t2 ORDER BY 1, 2;
--#
SELECT unlikely(a), x FROM t1, t2 ORDER BY 1, 2;
--#
SELECT likelihood(a,0.5), x FROM t1, t2 ORDER BY 1, 2;
--#
SELECT coalesce(a,a), x FROM t1, t2 ORDER BY 1, 2;
--#
SELECT LIKELY(t0.rowid) <= '0' FROM t0;
--#
SELECT * FROM t0 WHERE LIKELY(t0.rowid) <= '0';
--#
SELECT (t0.rowid) <= '0' FROM t0;
--#
SELECT * FROM t0 WHERE (t0.rowid) <= '0';
--#
SELECT unlikely(t0.rowid) <= '0', likelihood(t0.rowid,0.5) <= '0' FROM t0;
--#
SELECT * FROM t0 WHERE unlikely(t0.rowid) <= '0';
--#
SELECT * FROM t0 WHERE likelihood(t0.rowid, 0.5) <= '0';
--#
SELECT unlikely(t0.rowid <= '0'),
         likely(t0.rowid <= '0'),
         likelihood(t0.rowid <= '0',0.5)
    FROM t0;
--#
SELECT * FROM t0 WHERE unlikely(t0.rowid <= '0');
--#
SELECT * FROM t0 WHERE likelihood(t0.rowid <= '0', 0.5);
--#
INSERT INTO t1(c0) VALUES (NULL);
--#
CREATE INDEX i46 ON t1(CAST( (c0 IS TRUE) AS TEXT));
--#
CREATE VIEW v0(c2) AS SELECT CAST( (c0 IS TRUE) AS TEXT ) FROM t1;
--#
SELECT quote(c0), quote(c2) FROM t1, v0 WHERE  (0 < LIKELY(v0.c2));
--#
SELECT quote(c0), quote(c2) FROM t1, v0 WHERE  (0 < LIKELY(v0.c2)) IS TRUE;
--#
CREATE TABLE t1(a, b FLOAT);
--#
INSERT INTO t1(a) VALUES(''),(NULL),('X'),(NULL);
--#
SELECT coalesce(max(quote(a)),10) FROM t1 GROUP BY a;
--#
CREATE TABLE a(b TEXT);  INSERT INTO a VALUES(0),(4),(9);
--#
CREATE TABLE c(d NUM);
--#
CREATE VIEW f(g, h) AS SELECT b, 0 FROM a UNION SELECT d, d FROM c;
--#
SELECT g = g FROM f GROUP BY h;
--#
INSERT INTO t1 VALUES('AAA', 'BBB');
--#
INSERT INTO t2 VALUES('t2');
--#
CREATE TABLE t3(x PRIMARY KEY, y);
--#
INSERT INTO t3 VALUES('AAA', 'AAA');
--#
SELECT * FROM t1 JOIN t2 ON unlikely(x=y) AND y='AAA'
--#
SELECT * FROM t1 JOIN t2 ON likely(x=y) AND y='AAA'
--#
SELECT * FROM t1 JOIN t2 ON x=y AND y='AAA'
--#
SELECT * FROM t3 JOIN t2 ON unlikely(x=y) AND y='AAA'
--#
SELECT * FROM t3 JOIN t2 ON likely(x=y) AND y='AAA'
--#
SELECT * FROM t3 JOIN t2 ON x=y AND y='AAA'
--#
CREATE INDEX t1x1 ON t1(likely(a));
--#
SELECT typeof(likely(a)) FROM t1 NOT INDEXED;
--#
SELECT typeof(likely(a)) FROM t1 INDEXED BY t1x1;
--#
CREATE INDEX t1x2 ON t1(abs(a));
--#
SELECT typeof(abs(a)) FROM t1 NOT INDEXED;
--#
SELECT typeof(abs(a)) FROM t1 INDEXED BY t1x2;
--#
INSERT INTO t1 SELECT 'def', b, c FROM t1;
--#
SELECT DISTINCT aname
      FROM album, composer, track
     WHERE likelihood(cname LIKE '%bach%', -0.01)
       AND composer.cid=track.cid
       AND album.aid=track.aid;
--#
SELECT DISTINCT aname
      FROM album, composer, track
     WHERE likelihood(cname LIKE '%bach%', 1.01)
       AND composer.cid=track.cid
       AND album.aid=track.aid;
--#
SELECT DISTINCT aname
      FROM album, composer, track
     WHERE likelihood(cname LIKE '%bach%', track.cid)
       AND composer.cid=track.cid
       AND album.aid=track.aid;
--#
EXPLAIN QUERY PLAN
  SELECT d FROM t1 WHERE a=? AND b=? AND c>=? ORDER BY c;
--#
CREATE TABLE t1(a,b,c,d,e);
--#
CREATE INDEX t1abcd ON t1(a,b,c,d);
--#
EXPLAIN QUERY PLAN
  SELECT d FROM t1 WHERE a=? AND b=? AND c=? AND d>=? ORDER BY d;
--#
CREATE TABLE t1(a, b, c, PRIMARY KEY(a)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(1, 'a', 'z');
--#
INSERT INTO t1 VALUES(2, 'b', 'y');
--#
INSERT INTO t1 VALUES(3, 'c', 'x');
--#
INSERT INTO t1 VALUES(4, 'd', 'w');
--#
SELECT a FROM t1 WHERE b='b' OR c='x'
--#
SELECT a FROM t1 WHERE b='a' OR c='z'
--#
CREATE TABLE t2(a, b, c, PRIMARY KEY(a)) WITHOUT ROWID;
--#
INSERT INTO t2 VALUES('i', 'a', 'z');
--#
INSERT INTO t2 VALUES('ii', 'b', 'y');
--#
INSERT INTO t2 VALUES('iii', 'c', 'x');
--#
INSERT INTO t2 VALUES('iv', 'd', 'w');
--#
CREATE INDEX i3 ON t2(b);
--#
CREATE INDEX i4 ON t2(c);
--#
SELECT a FROM t2 WHERE b='b' OR c='x'
--#
SELECT a FROM t2 WHERE b='a' OR c='z'
--#
CREATE TABLE t3(a, b, c, d, PRIMARY KEY(c, b)) WITHOUT ROWID;
--#
INSERT INTO t3 VALUES('f', 1, 1, 'o');
--#
INSERT INTO t3 VALUES('o', 2, 1, 't');
--#
INSERT INTO t3 VALUES('t', 1, 2, 't');
--#
INSERT INTO t3 VALUES('t', 2, 2, 'f');
--#
CREATE INDEX t3i1 ON t3(d);
--#
CREATE INDEX t3i2 ON t3(a);
--#
SELECT c||'.'||b FROM t3 WHERE a='t' OR d='t'
--#
CREATE TABLE tx1 (
    est,
    cid,
    sid,	
    fid,
    aid,
    edate,
    rstat,
    ftype,
    cx,
    fyear,
    fp,
    acode,
    a1,
    curx,
    tdate,
    gstat,
    trgtpx,
    effdate,
    adate,
    ytime,
    mstat
  );
--#
CREATE INDEX ix0 on tx1(a1,curx,aid,cid,sid,ftype,fp,fyear DESC,edate DESC,fid);
--#
CREATE INDEX ix1 on tx1(a1,curx,aid,ftype,fp,fyear DESC,fid,edate DESC,cid,sid);
--#
CREATE INDEX ix2 on tx1(a1,curx,cid,sid,ftype,fp,fyear DESC,edate DESC,aid,fid);
--#
CREATE INDEX ix3 on tx1(a1,curx,fid,ftype,fp,fyear DESC,cid,sid,aid,edate DESC);
--#
CREATE INDEX ix4 on tx1(a1,curx,ftype,cid,sid,aid,edate DESC,fid,fp,fyear DESC);
--#
CREATE INDEX ix5 on tx1(a1,curx,ftype,aid,fid,cid,sid,edate DESC,fp,fyear DESC);
--#
CREATE INDEX ix6 on tx1(ftype,fp,fyear DESC,cid,sid,edate DESC,a1,fid,aid,curx,est,rstat,cx,acode,tdate,gstat,trgtpx,effdate,adate,ytime,mstat);
--#
CREATE INDEX ix7 on tx1(cid,a1,curx,sid,ftype,est,fid,aid,edate,rstat,cx,fyear,fp,acode,tdate,gstat,trgtpx,effdate,adate,ytime,mstat);
--#
CREATE INDEX ix8 on tx1(cid,sid,edate DESC,aid,est);
--#
CREATE INDEX ix9 on tx1(aid,edate DESC,a1,curx);
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix9','11680827 289 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix8','11680827 286 250 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix7','11680827 286 194 98 88 83 18 7 6 2 2 2 2 2 2 2 2 2 2 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix6','11680827 5840414 5840414 5840414 240 212 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix5','11680827 5840414 2920207 1668690 114 90 8 8 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix4','11680827 5840414 2920207 1668690 92 83 9 2 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix3','11680827 5840414 2920207 2048 1835 1835 1835 12 11 8 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix2','11680827 5840414 2920207 98 88 83 83 83 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix1','11680827 5840414 2920207 117 114 114 114 90 2 2 2');
--#
INSERT INTO sqlite_stat1 VALUES('tx1','ix0','11680827 5840414 2920207 117 9 9 9 9 9 2 2');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','6736 21 21 21 1','29210 29404 29404 29404 29424','44 12184 13020 13079 29424',X'06030409080416C1150133512800B01FCA');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','6658 24 21 21 1','452220 453273 453276 453276 453296','622 226258 235279 236774 453296',X'06030409080416F34501332ADC00AA1BD3');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','820 2 2 2 1','1297771 1297869 1297869 1297869 1297869','1964 681724 711020 715822 1297869',X'06030409080317875501332C6C55AF4D');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','26985 2216 2216 2216 1','1797607 1797782 1797782 1797782 1799997','3162 970307 1008879 1016089 1799997',X'0603040809041A08040132401A0099A334');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','10434 19 17 17 1','2118117 2120403 2120405 2120405 2120421','3815 1136110 1181459 1190207 2120421',X'0603040908041AD36901332CD000861A2F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','437 1 1 1 1','2595414 2595739 2595739 2595739 2595739','5005 1409452 1464066 1475163 2595739',X'0603040808031CE7FD01317FD46BFBCC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','12619 38 38 38 1','2595957 2600212 2600212 2600212 2600249','5007 1410347 1464961 1476068 2600249',X'0603040808041CE87E01328F61008CE96A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','7534 23 18 18 1','3329985 3334890 3334895 3334895 3334912','6901 1834013 1902216 1917268 3334912',X'060304090804244E1901328F59008CAA39');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','5693 1 1 1 1','3891665 3893609 3893609 3893609 3893609','8357 2164400 2245393 2263185 3893609',X'0603040808043063B70132B66800A28A43');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','44405 2588 2223 1527 1','4220255 4221633 4221998 4222694 4224220','9221 2354858 2441973 2461511 4224220',X'0603040909043377630133517A00B0DE4F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','6883 32 28 28 1','4423918 4429926 4429930 4429930 4429957','9690 2452276 2543443 2563995 4429957',X'06030409080434F46801328F5C008CC3DA');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','6974 27 26 26 1','5048404 5051129 5051130 5051130 5051155','11703 2817010 2920184 2944013 5051155',X'0603040908043C1C5C0132DEA5009F7473');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','476 2 2 2 1','5191322 5191479 5191479 5191479 5191479','12242 2901130 3006663 3031222 5191479',X'0603040908033DC6080132DEA478849A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','627 4 4 4 1','6488823 6489349 6489349 6489349 6489349','16423 3644815 3778857 3809866 6489349',X'0603040808035AA00E0131F4AE342150');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','145 2 2 1 1','7787091 7787218 7787218 7787219 7787219','20223 4343720 4510110 4547961 7787219',X'0603040809037254890132189C703706');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','20 1 1 1 1','9085074 9085089 9085089 9085089 9085089','25315 5033102 5230788 5275692 9085089',X'06040408080300EAE6CA01326657620652');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','229621 6135 5934 5934 1','9507353 9572696 9572696 9572696 9576801','27189 5255584 5463962 5511784 9576801',X'06040408080300F2FA440132DF1A7D1A60');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','6376 24 22 22 1','10381524 10382938 10382940 10382940 10382959','30519 5581705 5804515 5856651 10382959',X'06040409080400F9DBF3013305AC00A688A4');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','7761 45 9 9 1','10569039 10572476 10572512 10572512 10572520','31455 5661599 5888691 5941811 10572520',X'06040409080400FB31560132DDD800A05DF5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','8382 37 37 37 1','10866664 10867565 10867565 10867565 10867601','33475 5809193 6042611 6097741 10867601',X'06040409080400FFA4A701332A0E00A93957');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','76136 4099 3018 3018 1','11283107 11308143 11309224 11309224 11312241','37001 6022861 6264510 6322923 11312241',X'060404090804010B0A5C0133517200B0E8E0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','23472 2188 2188 2181 1','11365285 11380281 11380281 11380288 11382468','37055 6026680 6268909 6327509 11382468',X'060404080904010B3C6701332B2E00AA4374');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','59591 4087 4073 4 1','11415316 11448759 11448773 11452842 11452845','37350 6040743 6283483 6342389 11452845',X'060404090904010BFA810133512800B010AE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix9','43891 3029 3021 4 1','11598477 11622881 11622889 11625906 11625909','39110 6107644 6353109 6413914 11625909',X'0604040909040113B9960133512800B01235');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7340 4977 19 1 1 1','206533 206533 208739 208757 208757 208757','125 164 111403 207397 207399 208757',X'070308040407030187840132B54B0101A0D1401C0000000000004C87E5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','8877 8788 45 1 1 1','1221375 1221375 1224509 1224553 1224553 1224553','931 1117 679933 1216705 1216722 1224553',X'07030804040703018D3F0133023D010B9B67401C0000000000007A99EF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7204 7204 39 1 1 1','1240162 1240162 1242572 1242610 1242610 1242610','942 1131 688420 1234655 1234672 1242610',X'07030804040703018D4F0132DB820105D324401C0000000000007EC569');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','9608 9608 44 1 1 1','1264939 1264939 1266529 1266572 1266572 1266572','952 1145 699518 1258423 1258440 1266572',X'07030804040704018D61013305B9010D3CEB406E8000000000000081E17A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','6636 6636 1 1 1 1','1294580 1294580 1297869 1297869 1297869 1297869','964 1159 713121 1289522 1289540 1297869',X'07030804030704018D7801328F693482A2403400000000000000A26728');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7822 6629 26 1 1 1','2375708 2375708 2381333 2381358 2381358 2381358','3423 3833 1371902 2366527 2366559 2381358',X'0703080403070301B1F501317F16403B7B403F00000000000060D67A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','1403 1303 5 1 1 1','2594767 2594767 2595737 2595739 2595739 2595739','3914 4427 1512042 2580073 2580114 2595739',X'0703080403070301B6480131CC18558082407120000000000029CC12');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7901 6067 26 1 1 1','3424107 3424107 3425939 3425964 3425964 3425964','5872 6630 2032411 3406550 3406594 3425964',X'0703080404070401C3F90132B7A100FDCC04403E00000000000000A014CE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7483 6161 22 1 1 1','3549446 3549446 3555223 3555244 3555244 3555244','5932 6752 2099309 3535259 3535304 3555244',X'0703080403070301C4490131573F4104F8403400000000000067FD1E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','12076 8263 37 1 1 1','3558079 3558079 3560036 3560072 3560072 3560072','5935 6758 2101989 3540078 3540123 3560072',X'0703080404070301C44E0132DD0901076DA9404200000000000076F994');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','1123 1113 1 1 1 1','3892913 3892913 3893609 3893609 3893609 3893609','6594 7611 2305483 3871711 3871770 3893609',X'0703080403070301CA280131CA1C215083401C00000000000071F6B2');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','9344 7315 41 1 1 1','4213510 4213510 4219434 4219474 4219474 4219474','7200 8390 2503024 4196141 4196204 4219474',X'0703080404070301CE8C01317DE800FE4E8B4034000000000000458317');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','8062 3291 1 1 1 1','5037060 5037060 5040350 5040350 5040350 5040350','10201 11915 3045602 5012912 5012997 5040350',X'070308040307030213B20130B83A16DF86403600000000000028F8CD');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','9125 2926 1 1 1 1','5046490 5052665 5055590 5055590 5055590 5055590','10203 11926 3055524 5028097 5028182 5055590',X'070302040307030213B5232A013107F01745AF40330000000000002B57DE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','591 591 1 1 1 1','5190991 5190991 5191479 5191479 5191479 5191479','10649 12426 3145181 5163206 5163296 5191479',X'070308040307030244AD0131315217C1CD401C00000000000003BC32');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7381 4689 1 1 1 1','6112248 6112248 6116936 6116936 6116936 6116936','13780 16308 3748958 6083681 6083797 6116936',X'0703080403070402A9D1013108B531A21C401C0000000000000092F5C6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7569 7381 28 1 1 1','6280084 6280084 6281842 6281869 6281869 6281869','14559 17217 3856803 6247722 6247841 6281869',X'0703080404070302C14C0132DBF101044CC7401C00000000000074FB16');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','8289 7047 28 1 1 1','6290764 6290764 6296854 6296881 6296881 6296881','14569 17229 3863206 6262658 6262777 6296881',X'0703080403070302C16401317CC348B670401C0000000000006824BB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','2209 2209 1 1 1 1','6489075 6489075 6489349 6489349 6489349 6489349','15377 18147 3986912 6454194 6454318 6489349',X'0703080403070402EA5901332A656C6F5E401C00000000000000AE7C03');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7381 6799 1 1 1 1','7314420 7314420 7321218 7321218 7321218 7321218','18403 21722 4532963 7281695 7281847 7321218',X'07030804030703049EE501310667176DC940438000000000005ED2B5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','7163 7001 31 1 1 1','7652849 7652849 7658600 7658630 7658630 7658630','19462 22956 4750159 7617449 7617608 7658630',X'070308040407030503EB01317DEF010ADD3F402800000000000061C3EF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','1433 1433 2 1 1 1','7785842 7785842 7787219 7787219 7787219 7787219','20001 23575 4834605 7745315 7745477 7787219',X'07030804030703055010013156D81B11AC404380000000000004A313');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','2247 2247 1 1 1 1','9083272 9083272 9085089 9085089 9085089 9085089','24940 29143 5668423 9036693 9036887 9085089',X'070308040307031A620A01323EEB5CE39C406FE000000000006F8177');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix8','107 107 5 1 1 1','10382912 10382912 10382957 10382959 10382959 10382959','31251 36297 6541362 10329764 10330008 10382959',X'0704080403070400955501013350516AA9D0406060000000000000884648');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7340 4770 4527 3331 3331 970 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','206533 206533 206533 206533 206533 206596 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565 207565','125 202 402 512 560 6209 20696 25885 206260 206260 206260 206260 206260 206260 206260 206260 206260 206260 206260 206260 206260 207565',X'1703080808080704030408030808010308070808080803018784401C000000000000024FD353493F8801317E4700FFFF0F00FFFFC0F869E0000000002642C5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','8877 4669 71 3 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','1221375 1225583 1230181 1230249 1230249 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251 1230251','931 1504 2992 3495 3751 39629 120561 147424 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1222711 1230251',X'1703090902080704030408090808010108070404040804018D3F03E8405680000000000000822B981EB823013351F00F0C4086E00000000000013351F0013351F053870D7500B22A8C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7204 4801 193 193 4 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','1240162 1240162 1244770 1244770 1244959 1244961 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962 1244962','942 1520 3024 3531 3791 40098 122274 149540 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1237296 1244962',X'1703080908010703030408030808010308070408040803018D4F07406FE000000000000602CF16DE05013303C300FFFF0300FFFFC0F869E000000000013303C3008000004BD756');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','9608 6098 5910 5910 5910 2149 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','1264939 1264939 1264939 1264939 1264939 1265217 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365 1267365','952 1536 3055 3576 3841 40616 124132 151876 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1259547 1267365',X'1703080808080704030408090808010101070404040803018D61401C0000000000000131374D1726AB0132DD780F0C0540390000000000000132DD780132DD784E2789C6190CA9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','6636 4411 4237 4237 4237 33 8 8 1 1 1 1 1 1 1 1 1 1 1 1 1 1','1294580 1294580 1294580 1294580 1294580 1297842 1297862 1297862 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869','964 1557 3097 3622 3888 41246 126538 154868 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1289863 1297869',X'1703080808080703030408090808010308070808080803018D7840420000000000007332F1227B5901321AF80800FFFF40260000000000006D0CEB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7822 4817 260 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','2375708 2375708 2380265 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524 2380524','3423 5117 10120 11184 11775 86237 242937 294878 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2366404 2380524',X'170308090308070304040803080801030807040408080401B1F501831C405C40000000000077646800EAD44C0132697000FFFF0300FFFFC0F869E0000000000132696F0132696F0094935E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','1403 1022 82 74 74 55 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','2594767 2594767 2595707 2595707 2595707 2595708 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739','3914 5817 11518 12879 13613 98100 278304 342850 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2580971 2595739',X'170308090808070303040803080801030807080808080301B648405C400000000000038EAC243F770131A6F700FFFF0E00FFFFC0F869E0000000005C8664');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7901 5298 291 55 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','3424107 3424107 3429114 3429350 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404 3429404','5872 8944 17727 19769 20846 145206 401995 498360 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3411279 3429404',X'170308090201070404040803080801030807040808080401C3F9232807405C40000000000000FF559400F2FA440133294600FFFF0300FFFFC0F869E000000000013329460083157B');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7483 5407 230 8 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','3549446 3549446 3554623 3554845 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852 3554852','5932 9041 17921 20139 21264 149060 417718 520064 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3536268 3554852',X'170308090201070404040803080801030807040808080401C449232807405C40000000000000FF559400F2FA440133294600FFFF0300FFFFC0F869E000000000013329460083162A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','12076 8365 7981 5546 5546 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','3558079 3558079 3558079 3558079 3558079 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624 3563624','5935 9046 17930 20154 21279 149235 418443 521109 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3544970 3563624',X'170308080808070303040803080801030107040408080301C44E4074300000000000029EB13BB98E01328EFE00FFFF0E00FFFF0AC0F869E00000000001328F0001328F0071D802');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','1123 916 875 875 875 93 22 22 1 1 1 1 1 1 1 1 1 1 1 1 1 1','3892913 3892913 3892913 3892913 3892913 3893531 3893602 3893602 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609','6594 10057 19942 22653 23964 165533 468498 587524 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3873325 3893609',X'170308080808070403040802080801030107040404080301CA28403F00000000000000832DC71933330132DB8800FC0F00FFFF054050C000000000000132DB870132DB8A4D5E35A2107205');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','9344 6359 6022 9 9 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','4213510 4213510 4213510 4219523 4219523 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531 4219531','7200 11025 21872 25036 26543 181203 517345 652858 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4198057 4219531',X'170308080308070303040803080801030807080808080301CE8C0186A0403F00000000000002C2142F19870131554100FFFF0F00FFFFC0F869E0000000000687F7');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','8062 4993 241 53 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','5037060 5037060 5041812 5042000 5042051 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052 5042052','10201 15484 30736 35196 37326 231854 654010 829510 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5017193 5042052',X'17030809020107030404080308080103080704080808030213B2245407406FE0000000000002C0AA00F6ABA101332A7E00FFFF0300FFFFC0F869E00000000001332A7E5287C0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','9125 5761 264 5 5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','5046490 5046490 5051987 5052246 5052246 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250 5052250','10203 15488 30744 35230 37365 232178 654964 830718 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5027358 5052250',X'17030809030807030304080308080103080708080808030213B501831F406FE00000000000029E627136F901328DD500FFFF0300FFFFC0F869E000000000290DD6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','591 591 566 566 566 27 18 8 1 1 1 1 1 1 1 1 1 1 1 1 1 1','5190991 5190991 5190991 5190991 5190991 5191461 5191464 5191474 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479','10649 16115 31973 36593 38793 239550 673441 853755 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5165855 5191479',X'17030808080807030404080108080101080708080808040244AD4045800000000000029E6200EAE8740132690D0A0F0C402E00000000000000941EAF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7381 3728 83 16 16 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','6112248 6115901 6119546 6119613 6119613 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628 6119628','13780 20707 41067 47538 50438 296473 834203 1056686 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6089878 6119628',X'170309090208070304040809080801010807040404080402A9D12328407360000000000002172300EABCFF0133517F0F0C404AA6665E02EA960133517F01335239538BC5C1008B5EC9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7569 5785 274 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','6280084 6280084 6285595 6285867 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868 6285868','14559 21811 43240 50020 53057 307264 862871 1092992 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6255378 6285868',X'170308090301070404040803080801030807040808080302C14C01832707405C40000000000000FF559400F2FA440133294600FFFF0300FFFFC0F869E000000000013329461E5109');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','8289 5734 266 33 3 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','6290764 6290764 6296232 6296465 6296495 6296495 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497 6296497','14569 21827 43272 50056 53096 307563 864043 1094585 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6265950 6296497',X'170308090201070404040803080801030807040808080402C164232807405C40000000000000FF559400F2FA440133294600FFFF0300FFFFC0F869E0000000000133294600A90415');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','2209 1450 1369 1369 1369 597 13 8 1 1 1 1 1 1 1 1 1 1 1 1 1 1','6489075 6489075 6489075 6489075 6489075 6489139 6489344 6489344 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349','15377 22998 45584 52641 55837 319564 895653 1134252 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6458046 6489349',X'170308080808070303040802080801030807040404080302EA59401C0000000000000D4B201AD8B30132DF0400FC0600FFFF40180000000000000132DF040132DF054EBA338714FBBA');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7381 5446 171 11 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','7314420 7314420 7319695 7319855 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865 7319865','18403 27319 54152 62541 66337 369851 1032180 1306261 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7284923 7319865',X'1703080902010703030408030808010308070408080804049EE503E907405C400000000000029EC32E97BE0133061F00FFFF0300FFFFC0F869E0000000000133061F00A9ECEF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','7163 4782 209 5 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','7652849 7652849 7657422 7657626 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630 7657630','19462 28830 57147 65962 69945 388539 1084446 1372423 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7621247 7657630',X'17030809020107040404080308080103080704080808040503EB03EA07405C40000000000000FF559400F2FA440133294600FFFF0300FFFFC0F869E0000000000133294600831554');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','1433 582 571 571 571 15 15 15 1 1 1 1 1 1 1 1 1 1 1 1 1 1','7785842 7786693 7786693 7786693 7786693 7787208 7787208 7787208 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219','20001 29582 58632 67649 71736 396840 1107204 1400830 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7750264 7787219',X'1703090808080703040408090808010108070404040804055010406E80000000000001C7A600FC429201332D890F0C402C00000000000001332D890133505352D7248A008775D8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','2247 682 657 657 657 117 45 45 1 1 1 1 1 1 1 1 1 1 1 1 1 1','9083272 9084837 9084837 9084837 9084837 9085088 9085088 9085088 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089','24940 36384 72113 82665 87632 474987 1318830 1664527 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9042708 9085089',X'17030908080807030304080208080103010704040408031A620A403E00000000000001C3D332CF850132DE9D00FC0200FFFF054050E000000000000132DE9D0132DE9D4E8C092E790553');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix7','107 77 69 69 69 11 5 5 1 1 1 1 1 1 1 1 1 1 1 1 1 1','10382912 10382942 10382942 10382942 10382942 10382952 10382956 10382956 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959','31251 45639 90416 102896 109225 567280 1544395 1943661 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10337289 10382959',X'170409080808070303040809080801010807040404080300955501403E000000000000029E686E250B01332D220F0C402E00000000000001332D220133504E52CFCF4F21CD7F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7337 4975 19 19 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 206462 206462 210789 210789 210807 210807 210807 210807 210807 210807 210807 210807 210807 210807 210807 210807 210807 210807 210807','0 0 0 125 164 112407 128579 207456 209489 209490 209490 209490 209490 209490 209490 209490 209490 209490 209490 209490 209490 210807',X'170808080308040804030807080301030807080808080301878401317F26024FD3531E2DAF404200000000000000FFFF0200FFFFC0F869E0000000002642C4');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 8874 8785 45 25 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 1221012 1221012 1224145 1224165 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189 1224189','0 0 0 931 1117 679896 773861 1207582 1216653 1216673 1216673 1216673 1216673 1216673 1216673 1216673 1216673 1216673 1216673 1216673 1216673 1224189',X'1708080803080409040408070809010308070404040803018D3F0133023D01940C420106B14D40420000000000000F00FFFF4070E000000000000133023D0133023D4F2053654AE525');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7200 7200 39 15 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 1239793 1239793 1242199 1242223 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237 1242237','0 0 0 942 1131 688381 783660 1225441 1234602 1234622 1234622 1234622 1234622 1234622 1234622 1234622 1234622 1234622 1234622 1234622 1234622 1242237',X'1708080803080409040308070809010301070404040804018D4F0132DB820113FAB92F19C5401C0000000000000F00FFFF0F403A0000000000000132DB820132DB824D542A4F009B5C72');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 9606 9606 44 25 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 1264560 1264560 1266149 1266168 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192 1266192','0 0 0 952 1145 699479 796008 1249062 1258369 1258391 1258391 1258391 1258391 1258391 1258391 1258391 1258391 1258391 1258391 1258391 1258391 1266192',X'1708080803080409040308070809010101070404040803018D61013305B9017CDF4916F8B140280000000000000F0C0A403600000000000001330557013305B9507EA8DD212E79');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 6635 6635 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 1294199 1294199 1297868 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869 1297869','0 0 0 964 1159 713241 812408 1280435 1289849 1289871 1289871 1289871 1289871 1289871 1289871 1289871 1289871 1289871 1289871 1289871 1289871 1297869',X'1708080803080409030308070803010308070808080803018D78013267DC0EF747387106403F00000000000000FFFF0F00FFFFC0F869E00000000006B968');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7815 6624 26 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 2374939 2374939 2380559 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584 2380584','0 0 0 3423 3833 1371803 1539928 2350493 2366415 2366460 2366460 2366460 2366460 2366460 2366460 2366460 2366460 2366460 2366460 2366460 2366460 2380584',X'170808080308040903030807080301030807080808080301B1F501317F160DDEA51C46AB405280000000000000FFFF0F00FFFFC0F869E0000000006ADDA9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 3595 3459 10 7 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 2595336 2595336 2595734 2595737 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739 2595739','0 0 0 3918 4433 1512586 1693312 2557025 2580917 2580967 2580967 2580967 2580967 2580967 2580967 2580967 2580967 2580967 2580967 2580967 2580967 2595739',X'170808080308040903030807080101010107040404080301B64F01332ACC029E833D19084028000000000000320F0C054074A0000000000001332A0901332ACC518A316F1F30D6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7894 6061 26 10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 3422592 3422592 3424418 3424434 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443 3424443','0 0 0 5872 6630 2032185 2267240 3366727 3406294 3406363 3406363 3406363 3406363 3406363 3406363 3406363 3406363 3406363 3406363 3406363 3406363 3424443',X'170808080308040904030807080101030807040404080401C3F90132B7A100D6FD7F6CE97F4070500000000000100F00FFFF40560000000000000132B7310132DB2D4D3F72D9009AE8EE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7479 6158 22 22 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 3547845 3547845 3553619 3553619 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640 3553640','0 0 0 5932 6752 2099067 2343370 3491679 3534981 3535053 3535053 3535053 3535053 3535053 3535053 3535053 3535053 3535053 3535053 3535053 3535053 3553640',X'170808080308040804030807080301030807080808080301C4490131573F008E7AC03077E0403E00000000000000FFFF0F00FFFFC0F869E00000000065B45A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 12068 8257 37 17 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 3556474 3556474 3558426 3558446 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462 3558462','0 0 0 5935 6758 2101744 2346448 3496404 3539797 3539869 3539869 3539869 3539869 3539869 3539869 3539869 3539869 3539869 3539869 3539869 3539869 3558462',X'170808080308040904030807080201010107040404080301C44E0132DD09016891C11788EB404200000000000000FC0F0C0F400199999999999A0132DD090132DD094DE5DCE3763299');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 1510 1497 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 3892149 3892149 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609 3893609','0 0 0 6596 7614 2306358 2572095 3823194 3873232 3873319 3873319 3873319 3873319 3873319 3873319 3873319 3873319 3873319 3873319 3873319 3873319 3893609',X'170808080308040803030807080301030807080808080301CA2E01312E3A038EE6257265400000000000000000FFFF0600FFFFC0F869E00000000032518F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 9341 7313 41 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 4211282 4211282 4217204 4217243 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244 4217244','0 0 0 7200 8390 2502650 2792131 4139620 4195704 4195798 4195798 4195798 4195798 4195798 4195798 4195798 4195798 4195798 4195798 4195798 4195798 4217244',X'170808080308040903030807080301030807080808080301CE8C01317DE8029E9D3B6D23403E00000000000000FFFF0F00FFFFC0F869E00000000008EF7D');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 8055 3290 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 5033936 5033936 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225 5037225','0 0 0 10201 11915 3045026 3383481 4941323 5012256 5012369 5012369 5012369 5012369 5012369 5012369 5012369 5012369 5012369 5012369 5012369 5012369 5037225',X'17080808030804090303080708030803080708080808030213B20130B83A018A7516DF86403600000000000000FFFF00FFFFC0F869E00000000028F8CD');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 9117 2923 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 5043358 5049528 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450 5052450','0 0 0 10203 11926 3054947 3394812 4956408 5027439 5027552 5027552 5027552 5027552 5027552 5027552 5027552 5027552 5027552 5027552 5027552 5027552 5052450',X'17080808030204080303080708030103080708080808030213B5232A013107F00217231745AF403300000000000000FFFF0200FFFFC0F869E0000000002B57DE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 333 333 4 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 5191271 5191271 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479 5191479','0 0 0 10672 12452 3147059 3494842 5093162 5165710 5165827 5165827 5165827 5165827 5165827 5165827 5165827 5165827 5165827 5165827 5165827 5165827 5191479',X'17080808030804080303080708030103080708080808030244F00131CB4201C1C917188E403F00000000000000FFFF0800FFFFC0F869E00000000001C5CB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7374 4684 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 6107894 6107894 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577 6112577','0 0 0 13780 16308 3748117 4153600 5995776 6082692 6082834 6082834 6082834 6082834 6082834 6082834 6082834 6082834 6082834 6082834 6082834 6082834 6112577',X'170808080308040803030807080301030807080808080402A9D1013108B5029E6831A21C401C00000000000000FFFF0200FFFFC0F869E0000000000092F5C6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7562 7376 28 11 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 6275521 6275521 6277274 6277291 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301 6277301','0 0 0 14559 17217 3855913 4271255 6156622 6246677 6246823 6246823 6246823 6246823 6246823 6246823 6246823 6246823 6246823 6246823 6246823 6246823 6277301',X'170808080308040904030807080201030107040404080302C14C0132DBF100832DC739FF53403F00000000000000FC0F00FFFF05402C0000000000000132DBF10132DBF34D89B7AA1114CB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 8282 7043 28 28 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 6286191 6286191 6292277 6292277 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304 6292304','0 0 0 14569 17229 3862314 4278722 6171137 6261611 6261757 6261757 6261757 6261757 6261757 6261757 6261757 6261757 6261757 6261757 6261757 6261757 6292304',X'170808080308040804030807080301030807080808080302C16401317CC301B5AA4A1AB270405680000000000000FFFF0F00FFFFC0F869E00000000048FD4C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 3101 3101 2 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 6486495 6486495 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349 6489349','0 0 0 15379 18149 3988504 4417216 6363796 6457879 6458036 6458036 6458036 6458036 6458036 6458036 6458036 6458036 6458036 6458036 6458036 6458036 6489349',X'170808080308040803030807080301030807080808080302EA6601317F7301C3EB17C4CE401C00000000000000FFFF0F00FFFFC0F869E000000000398198');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 7379 6798 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 7308682 7308682 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479 7315479','0 0 0 18403 21722 4531809 5008068 7172304 7280343 7280536 7280536 7280536 7280536 7280536 7280536 7280536 7280536 7280536 7280536 7280536 7280536 7315479',X'1708080803080408040308070803010308070808080803049EE501310667008390D0176DC9404380000000000000FFFF0500FFFFC0F869E0000000005ED2B5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 211 211 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 7787150 7787150 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219','0 0 0 20027 23602 4837427 5341824 7634169 7750020 7750224 7750224 7750224 7750224 7750224 7750224 7750224 7750224 7750224 7750224 7750224 7750224 7787219',X'17080808030804080303080708090103080704040808030550B30132B73501A79C17C3D840340000000000000F00FFFF40140000000000000132B6D00132B7400D1DB9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 26 26 2 2 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 9085083 9085083 9085088 9085088 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089 9085089','0 0 0 24964 29171 5671673 6246216 8904392 9042441 9042684 9042684 9042684 9042684 9042684 9042684 9042684 9042684 9042684 9042684 9042684 9042684 9085089',X'17080808030804080303080708030103080708080808031AA25C0131CA197A6D831B1D84401C00000000000000FFFF0F00FFFFC0F869E00000000071E307');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','11668540 11668540 11668540 1261 1261 9 8 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','0 0 0 10381872 10381872 10382956 10382956 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959 10382959','0 0 0 31297 36344 6545140 7198586 10180602 10336983 10337266 10337266 10337266 10337266 10337266 10337266 10337266 10337266 10337266 10337266 10337266 10337266 10382959',X'17080808040804080303080708010101080708080808030095A4C401321BB603010141073C401C000000000000080F0C40308000000000007E55BE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix6','12287 12287 12287 17 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1','11668540 11668540 11668540 11672111 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127 11672127','1 1 1 43128 49243 7431284 8170740 11452355 11624787 11625093 11625093 11625093 11625093 11625093 11625093 11625093 11625093 11625093 11625093 11625093 11625093 11672127',X'1701080803020408040409070803010308070408040804070267C127130133041E00AB540900E64074405C40000000000000FFFF0300FFFFC0F869E0000000000133041E0080000000A3EE16');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 24157 24157 29 29 1 1 1 1','0 0 0 1236590 1236590 1251799 1251799 1251827 1251827 1251827 1251827','0 0 0 3120 4771 71527 72755 1238782 1238782 1238782 1251827',X'0C08080803040308040808031A080400FF5594029BB30131CD372B1368');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 1209 1209 129 129 1 1 1 1','0 0 0 1296873 1296873 1297744 1297744 1297869 1297869 1297869 1297869','0 0 0 3203 4902 74577 75831 1284645 1284645 1284645 1297869',X'0C08080803030308040808041A215F04C9D901B0A30131066F0087162A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 12129 9261 428 428 1 1 1 1','0 0 0 1790076 1790076 1790076 1790076 1790503 1790503 1790503 1790503','0 0 0 4938 7561 108783 110860 1774402 1774402 1774402 1790503',X'0C08080803030308040808031CE87E029E6B018700013219C1373BA8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 273 273 5 5 1 1 1 1','0 0 0 2595625 2595625 2595738 2595738 2595739 2595739 2595739 2595739','0 0 0 7863 12132 166423 169877 2575172 2575172 2575172 2595739',X'0C08080803030308040808042F020502DA0E02C73A0133049700A711F8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 7735 7735 29 29 1 1 1 1','0 0 0 2924165 2924165 2929754 2929754 2929782 2929782 2929782 2929782','0 0 0 9123 14045 191316 195293 2907742 2907742 2907742 2929782',X'0C080808030403080408080333776300FF559475928D013329435A824F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 360 229 27 27 1 1 1 1','0 0 0 3893374 3893505 3893605 3893605 3893609 3893609 3893609 3893609','0 0 0 13912 21124 273265 278784 3866425 3866425 3866425 3893609',X'0C08080803030308040808044717710E070B01E88F0131A5B80098D0A5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 683 671 32 32 1 1 1 1','0 0 0 5191447 5191459 5191477 5191477 5191479 5191479 5191479 5191479','0 0 0 20361 30776 381171 389104 5158962 5158962 5158962 5191479',X'0C08080803030308040808037370D10F00290188450132B537354C5E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 213354 213354 113 113 1 1 1 1','0 0 0 6102233 6102233 6155183 6155183 6155295 6155295 6155295 6155295','0 0 0 26812 39489 472780 483115 6119281 6119281 6119281 6155295',X'0C080808040403080408080300F2FA4400FF5594019B6D01324067714AE8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 3675 3675 241 241 1 1 1 1','0 0 0 6486701 6486701 6489287 6489287 6489349 6489349 6489349 6489349','0 0 0 28380 41383 502486 513750 6452691 6452691 6452691 6489349',X'0C080808040304080408080300F6ABAC6C967D009F84B60132DBDD155A2A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 24063 24063 38 38 1 1 1 1','0 0 0 7080911 7080911 7102380 7102380 7102417 7102417 7102417 7102417','0 0 0 35724 49844 582928 595393 7065320 7065320 7065320 7102417',X'0C0808080404040804080803010B0A5C00FF559400CCD3EE0133294559DDCD');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 7173953 7173950 20284 20284 38 38 1 1 1 1','0 0 0 7107237 7107237 7126606 7126606 7126643 7126643 7126643 7126643','0 0 0 35764 49885 586473 599030 7089546 7089546 7089546 7126643',X'0C0808080404040804080803010B3C6700FF55940114CE73013329432225CC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 630326 618063 11855 11855 3 1 1 1 1 1','0 7173953 7173953 7665258 7665258 7672559 7672561 7672561 7672561 7672561 7672561','0 1 2 64320 91213 1077048 1100563 7630436 7630436 7630436 7672561',X'0C080908040403020408080400F2FA4400FF559405DD0A23280132DD75009F3468');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 630326 618063 4 4 1 1 1 1 1 1','0 7173953 7173953 7787218 7787218 7787219 7787219 7787219 7787219 7787219 7787219','0 1 2 74034 102405 1189484 1215034 7745001 7745001 7745001 7787219',X'0C0809080403040804080803010DDABE0368B700FEBFF60133068F22D1E5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','7804279 630326 12263 1433 1433 1 1 1 1 1 1','0 7173953 7792016 7797877 7797877 7799309 7799309 7799309 7799309 7799309 7799309','0 1 3 76213 104626 1201397 1227113 7757087 7757087 7757087 7799309',X'0C08090104040408040808030700F2FA4400FF559401C3969E013329461E5052');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 8657 8657 605 605 1 1 1 1','7804279 7804279 7804279 8360485 8360485 8364643 8364643 8365247 8365247 8365247 8365247','1 2 4 77865 106290 1217527 1243460 8321843 8321843 8321843 8365247',X'0C09080803030308040808031AD369021FFC0DC36E01328E2F3D9128');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 33421 33421 57 26 1 1 1 1','7804279 7804279 7804279 8873934 8873934 8891008 8891039 8891064 8891064 8891064 8891064','1 2 4 78914 107340 1231432 1257622 8846644 8846644 8846644 8891064',X'0C090808030403020408080433776300FF55940CE166232801332A1800836DFB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 2182 2182 94 94 1 1 1 1','7804279 7804279 7804279 9083187 9083187 9085006 9085006 9085089 9085089 9085089 9085089','1 2 4 79307 107733 1237174 1263453 9040316 9040316 9040316 9085089',X'0C09080803030308040808033AC92C021FFC04AF670132B5FC38DBD0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 6023 6023 50 50 1 1 1 1','7804279 7804279 7804279 9393480 9393480 9395815 9395815 9395864 9395864 9395864 9395864','1 2 4 79973 108402 1245294 1271679 9350536 9350536 9350536 9395864',X'0C09080803030308040808034CDD9A7E1C2301C30D0132908703CC11');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 79 79 6 6 1 1 1 1','7804279 7804279 7804279 10382946 10382946 10382956 10382956 10382959 10382959 10382959 10382959','1 2 4 82501 110947 1276304 1303221 10336296 10336296 10336296 10382959',X'0C090808040303080408080400E9A10A0CC31602A47201332C6C00ABCD60');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 8251 8251 280 280 1 1 1 1','7804279 7804279 7804279 11067468 11067468 11072690 11072690 11072969 11072969 11072969 11072969','1 2 4 85529 113989 1307763 1335183 11025935 11025935 11025935 11072969',X'0C090808040404080408080300FFA4A7008A66AD0089DBDD0132B5FF6AE2B8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 44772 44772 58 58 1 1 1 1','7804279 7804279 7804279 11268036 11268036 11269261 11269261 11269318 11269318 11269318 11269318','1 2 4 87132 115597 1321101 1348736 11222284 11222284 11222284 11269318',X'0C0908080404030804080804010B0A5C00FF5594018ACD0133294300B0E291');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 53775 53775 37 19 1 1 1 1','7804279 7804279 7804279 11330929 11330929 11355027 11355045 11355063 11355063 11355063 11355063','1 2 4 87335 115800 1327560 1355328 11308029 11308029 11308029 11355063',X'0C0908080404030204080803010BFA8100FF5594026C24232801332B2E1F8BB5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 3718791 3718791 39430 39430 39 39 1 1 1 1','7804279 7804279 7804279 11458789 11458789 11476757 11476757 11476795 11476795 11476795 11476795','1 2 4 88502 116970 1340484 1368500 11429761 11429761 11429761 11476795',X'0C09080804040308040808030113B99600FF559402F6AF01332B2E1F8A54');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix5','3876548 157757 157736 5317 5317 1 1 1 1 1 1','7804279 11523070 11523070 11652823 11652823 11658139 11658139 11658139 11658139 11658139 11658139','1 3 5 100045 128561 1480184 1510648 11611105 11611105 11611105 11658139',X'0C0909080404040204080803010BFA8100FF559402594CCB2328013351E85B0F5D');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 4748 4629 308 1 1 1 1 1','0 0 0 634880 634880 639119 639426 639426 639426 639426 639426','0 0 0 779 907 26900 633919 633920 633920 633920 639426',X'0C0808080308040403080803018C4A00F450A80132671F029EAC271DA5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 4608 4608 246 1 1 1 1 1','0 0 0 752580 752580 755578 755823 755823 755823 755823 755823','0 0 0 936 1089 31876 749384 749385 749385 749385 755823',X'0C0808080308030403080804018D4F347FD20131547D018A7500936FE2');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 4776 4776 240 1 1 1 1 1','0 0 0 762070 762070 764545 764784 764784 764784 764784 764784','0 0 0 940 1097 32187 758274 758275 758275 758275 764784',X'0C0808080308030403080804018D562E0EAB0131A68F029E9300994D36');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5910 5910 257 1 1 1 1 1','0 0 0 771353 771353 772646 772902 772902 772902 772902 772902','0 0 0 946 1103 32460 766333 766334 766334 766334 772902',X'0C0808080308030404080803018D611726F40130E13C00822B980302A0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 1834 1834 46 1 1 1 1 1','0 0 0 1296866 1296866 1297832 1297869 1297869 1297869 1297869 1297869','0 0 0 2621 2842 56932 1287063 1287064 1287064 1287064 1297869',X'0C080808030803040308080301A6E33010BC01317F2005516E3932DB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5007 3959 317 1 1 1 1 1','0 0 0 2152400 2152400 2153781 2154097 2154097 2154097 2154097 2154097','0 0 0 5683 6304 111431 2139450 2139457 2139457 2139457 2154097',X'0C080808030803040308080301C3F91E114001315549029F74635F36');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 4768 4609 397 1 1 1 1 1','0 0 0 2200466 2200466 2200700 2201096 2201096 2201096 2201096 2201096','0 0 0 5714 6370 114266 2186220 2186227 2186227 2186227 2201096',X'0C080808030803040308080401C42217887E01312D72036D5B009AF3F8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5177 4669 264 1 1 1 1 1','0 0 0 2234078 2234078 2235865 2236128 2236128 2236128 2236128 2236128','0 0 0 5743 6422 116499 2221108 2221115 2221115 2221115 2236128',X'0C080808030803040308080401C4491EF49D013155450D4B200091BFB3');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 7981 5546 272 1 1 1 1 1','0 0 0 2239923 2239923 2242583 2242854 2242854 2242854 2242854 2242854','0 0 0 5746 6428 116800 2227775 2227782 2227782 2227782 2242854',X'0C080808030803040308080301C44E2EFF35013109E67764687E36D6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 351 336 15 1 1 1 1 1','0 0 0 2595725 2595725 2595725 2595739 2595739 2595739 2595739 2595739','0 0 0 6747 7717 144364 2578697 2578708 2578708 2578708 2595739',X'0C080808030803040308080401CCC91782C20131CC1902D7C0008E7A4F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 6022 4942 304 1 1 1 1 1','0 0 0 2648510 2648510 2648849 2649152 2649152 2649152 2649152 2649152','0 0 0 6934 7959 149030 2631886 2631900 2631900 2631900 2649152',X'0C080808030803040308080301CE8C17887E01312D6E036D5B424939');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 4752 1965 5 1 1 1 1 1','0 0 0 3161780 3161780 3163740 3163744 3163744 3163744 3163744 3163744','0 0 0 9707 11219 194477 3143873 3143896 3143896 3143896 3163744',X'0C08080803080404030808030213B20116290C01332B9D0270102494C2');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5497 1880 3 1 1 1 1 1','0 0 0 3167643 3167643 3169520 3169522 3169522 3169522 3169522 3169522','0 0 0 9709 11226 194760 3149632 3149655 3149655 3149655 3169522',X'0C08080803080404040808030213B5010B0A5C0133294500FF55941DCA72');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 2185 2126 134 1 1 1 1 1','0 0 0 3891669 3891669 3893607 3893609 3893609 3893609 3893609 3893609','0 0 0 13596 15952 257364 3869701 3869733 3869733 3869733 3893609',X'0C080808030804040308080302BD5F01010F13013350517B8BF356D913');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5511 5355 345 1 1 1 1 1','0 0 0 3931849 3931849 3931954 3932298 3932298 3932298 3932298 3932298','0 0 0 13793 16188 260160 3908172 3908206 3908206 3908206 3932298',X'0C080808030803040308080402C14C17887E01312D75036D5B009AF4B1');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5468 5115 310 1 1 1 1 1','0 0 0 3939090 3939090 3939894 3940203 3940203 3940203 3940203 3940203','0 0 0 13803 16200 260571 3916034 3916068 3916068 3916068 3940203',X'0C080808030803040308080302C164191E7F0131A4FC0606F30CE25A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 5275 4792 252 1 1 1 1 1','0 0 0 4590216 4590216 4591340 4591591 4591591 4591591 4591591 4591591','0 0 0 17456 20455 315887 4563939 4563981 4563981 4563981 4591591',X'0C0808080308030403080804049EE51EB67B01317C5204C9D900AE08CD');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 339 339 20 1 1 1 1 1','0 0 0 5191257 5191257 5191475 5191479 5191479 5191479 5191479 5191479','0 0 0 20754 24230 366257 5160652 5160701 5160701 5160701 5191479',X'0C08080803080404030808030CEE9300E50D8D013242BE018A755F6BC3');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 7173953 7173950 13 13 1 1 1 1 1 1','0 0 0 6489337 6489337 6489349 6489349 6489349 6489349 6489349 6489349','0 0 0 29449 33987 481632 6453309 6453378 6453378 6453378 6489349',X'0C08080804080304030808030091B3AB600E9801323F54029F7403EF0C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 630326 618063 10 9 1 1 1 1 1 1','0 7173953 7173953 7787217 7787217 7787219 7787219 7787219 7787219 7787219 7787219','0 1 2 74978 85458 1107555 7744920 7744997 7744997 7744997 7787219',X'0C0809080408030403080804014F459B48960801332ADC01C7A600AA1BA3');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','7804279 630326 12263 17 1 1 1 1 1 1 1','0 7173953 7792016 7795570 7795586 7795586 7795586 7795586 7795586 7795586 7795586','0 1 3 78329 89057 1115864 7753287 7753364 7753364 7753364 7795586',X'0C0809010302040404080804070267C1271300E640740133041E00AB540900A3EE16');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','3876548 3718791 3718791 397 397 46 1 1 1 1 1','7804279 7804279 7804279 9084892 9084892 9085088 9085089 9085089 9085089 9085089 9085089','1 2 4 87584 99143 1159195 9040539 9040616 9040616 9040616 9085089',X'0C090808030804040308080301CBAF00E5C288013351810C390F26671E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','3876548 3718791 3718791 141 141 20 1 1 1 1 1','7804279 7804279 7804279 10382921 10382921 10382951 10382959 10382959 10382959 10382959 10382959','1 2 4 95054 107437 1210217 10336699 10336776 10336776 10336776 10382959',X'0C09080803080304030808030DB5C14114E301332A7E018A751F17C1');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix4','3876548 157757 157736 83 16 1 1 1 1 1 1','7804279 11523070 11523070 11587733 11587800 11587815 11587815 11587815 11587815 11587815 11587815','1 3 5 112412 126326 1332792 11540704 11540781 11540781 11540781 11587815',X'0C090908030204040308080402A9D12328010B92880133517F029E9D008B5B23');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 213279 213279 213279 213279 376 212 101 1 1','0 0 12394 12394 12394 12394 18421 18421 18421 18424 18424','0 0 3 3 3 3 810 1027 1949 18324 18424',X'0C0808030808080308030403018A75018788178574013265FC611E2A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 86515 86515 86515 86515 377 377 377 1 1','0 0 271240 271240 271240 271240 274521 274521 274521 274780 274780','0 0 8 8 8 8 9766 10762 19602 273178 274780',X'0C080803080808030803040401A79C01886F174AEF0132678B00A4AEFF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 193482 193482 193482 193482 444 444 444 1 1','0 0 542802 542802 542802 542802 575453 575453 575453 575505 575505','0 0 27 27 27 27 24310 25597 43165 571774 575505',X'0C080803080808030803040401C3EB018CCE55312F013305B700AF487C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 126108 126108 126108 126108 200 200 28 1 1','0 0 747801 747801 747801 747801 762121 762121 762293 762320 762320','0 0 33 33 33 33 30770 32410 56629 757315 762320',X'0C080803080808030803040301C7A6018A9D6AB1100131F17D04364A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 149712 149712 149712 149712 216 216 5 1 1','0 0 1107747 1107747 1107747 1107747 1147090 1147090 1147301 1147305 1147305','0 0 98 98 98 98 51603 53785 94043 1139967 1147305',X'0C080803080808030803040302172301B84D2E828501317B95651924');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 87289 87289 87289 87289 27 27 12 1 1','0 0 1257751 1257751 1257751 1257751 1297850 1297850 1297865 1297869 1297869','0 0 100 100 100 100 57625 60123 107069 1289807 1297869',X'0C0808030808080308040403021FFC02554D00E643C7013242692A9BBC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 192597 192597 192597 192597 291 291 3 1 1','0 0 1464077 1464077 1464077 1464077 1512946 1512946 1513234 1513236 1513236','0 0 134 134 134 134 67476 70262 123260 1502886 1513236',X'0C0808030808080308040404029E6201B94000F8341701330419008B74DA');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 196917 196917 196917 196917 326 326 12 1 1','0 0 1677739 1677739 1677739 1677739 1797333 1797333 1797647 1797658 1797658','0 0 136 136 136 136 76717 80026 143308 1785522 1797658',X'0C0808030808080308040404029E6802B7DC0108ACBA0132DD7B0087795F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 140297 140297 140297 140297 206 188 90 1 1','0 0 1951850 1951850 1951850 1951850 2020506 2020524 2020622 2020711 2020711','0 0 146 146 146 146 85439 89181 160816 2006993 2020711',X'0C0808030808080302040403029E8102171603E800FA82B20132B5AD384ECD');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 132041 132041 132041 132041 173 173 20 1 1','0 0 2415706 2415706 2415706 2415706 2428962 2428962 2429115 2429134 2429134','0 0 163 163 163 163 100984 105182 186071 2412732 2429134',X'0C0808030808080308030403029EB1018BF55020D60131A3D23BB156');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 6830 6830 6830 6830 35 35 35 1 1','0 0 2595444 2595444 2595444 2595444 2595711 2595711 2595711 2595739 2595739','0 0 169 169 169 169 108584 113037 199947 2578183 2595739',X'0C0808030808080308030403029EC001878C17A7520131A43A6E513C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 101615 101615 101615 101615 244 33 33 1 1','0 0 2999185 2999185 2999185 2999185 3019255 3019466 3019466 3019498 3019498','0 0 213 213 213 213 131035 136293 237357 2999333 3019498',X'0C080803080808030203040302D7C001B93E03F041A96D013303017C72B6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 26914 26914 26914 26914 87 87 73 1 1','0 0 3868553 3868553 3868553 3868553 3893568 3893568 3893582 3893609 3893609','0 0 387 387 387 387 172456 180121 311050 3869040 3893609',X'0C08080308080803080304040498C86B7EF347CC5A0132B678008A4646');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 97492 97492 97492 97492 410 410 44 1 1','0 0 4948831 4948831 4948831 4948831 5009456 5009456 5009822 5009865 5009865','0 0 751 751 751 751 226745 236274 399260 4980988 5009865',X'0C08080308080803080404030E565F03686C00F89CD001332A115479DC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 1782 1782 1782 1782 52 52 52 1 1','0 0 5190938 5190938 5190938 5190938 5191434 5191434 5191434 5191479 5191479','0 0 800 800 800 800 236362 246237 414618 5161779 5191479',X'0C08080308080803080304040EBD0F0268E064A6DB013242CB00875BAF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 4645 4645 4645 4645 17 17 17 1 1','0 0 6485214 6485214 6485214 6485214 6489339 6489339 6489339 6489349 6489349','0 0 1396 1396 1396 1396 317293 329836 538486 6453712 6489349',X'0C080804080808040803040300ABD9B000A69D33737CBB01328F6B0F6298');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 7173953 290196 290196 290196 290196 138 138 26 1 1','0 0 6734628 6734628 6734628 6734628 6744872 6744872 6744984 6745009 6745009','0 0 1641 1641 1641 1641 338986 352099 569319 6708651 6745009',X'0C080804080808030804040400FF5594018819010B3C670133294300B1674C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','7804279 630326 24310 1435 1435 1435 1 1 1 1 1','0 7173953 7763625 7786500 7786500 7786500 7787219 7787219 7787219 7787219 7787219','0 1 3518 4119 4119 4119 726018 753845 1215054 7745002 7787219',X'0C080904010808030204040400FF5594070357AB232800F2FA440133294600A90441');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','3876548 3718791 114188 114188 114188 114188 463 61 61 1 1','7804279 7804279 7809377 7809377 7809377 7809377 7864755 7865157 7865157 7865217 7865217','1 2 3751 4413 4413 4413 740133 768607 1233927 7822883 7865217',X'0C0908030808080302030403018A750213B2245416DF860131CB3A2879CC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','3876548 3718791 86108 86108 86108 86108 605 605 605 1 1','7804279 7804279 8403815 8403815 8403815 8403815 8463845 8463845 8463845 8464449 8464449','1 2 3805 4467 4467 4467 760796 789718 1255047 8421249 8464449',X'0C0908030808080308030403021FFC0DC36E1AD36901328E2F3D9128');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','3876548 3718791 60490 60490 60490 60490 44 44 44 1 1','7804279 7804279 9062901 9062901 9062901 9062901 9085056 9085056 9085056 9085089 9085089','1 2 3845 4507 4507 4507 778931 808217 1273550 9040805 9085089',X'0C0908030808080308040403029EB101C30B00E889140132697F092505');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','3876548 3718791 57304 57304 57304 57304 2 2 2 1 1','7804279 7804279 10328144 10328144 10328144 10328144 10382958 10382958 10382958 10382959 10382959','1 2 4106 4768 4768 4768 823966 853934 1319290 10336860 10382959',X'0C09080308080804080404040E565F00CE8C3100E7F68D0133517900B0B4CE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','3876548 3718791 174377 174377 174377 174377 81 81 66 1 1','7804279 7804279 11246252 11246252 11246252 11246252 11358749 11358749 11358764 11358829 11358829','1 2 4517 5179 5179 5179 867595 898252 1363807 11311829 11358829',X'0C090804080808030804040300FF55940E584300F2FA44013240670E2E89');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix3','3876548 157757 15066 15066 15066 15066 1 1 1 1 1','7804279 11523070 11657249 11657249 11657249 11657249 11672314 11672314 11672314 11672314 11672314','1 3 5503 6167 6167 6167 1025351 1059076 1524822 11625280 11672314',X'0C090904080808040203040300FF5594025D19032328337763013351F2277A3E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 4748 4629 4629 4629 4629 17 1 1 1','0 0 634880 634880 634880 634880 634880 639175 639191 639191 639191','0 0 779 907 907 907 907 415429 633684 633685 639191',X'0C0808030808080804030303018C4A013157983CE7FE05E54B6BB7FB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 4608 4608 4608 4608 4608 33 1 1 1','0 0 752580 752580 752580 752580 752580 755506 755538 755538 755538','0 0 936 1089 1089 1089 1089 491324 749126 749127 755538',X'0C0808030808080804030303018D4F0131A682512ECF029E6A70A9E9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 4776 4776 4776 4776 4776 27 1 1 1','0 0 762070 762070 762070 762070 762070 763357 763383 763383 763383','0 0 940 1097 1097 1097 1097 495628 756890 756891 763383',X'0C0808030808080804040303018D560132DB8800F3416D029EA654D9AC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5910 5910 5910 5910 5910 37 2 2 1','0 0 771353 771353 771353 771353 771353 775562 775597 775597 775598','0 0 946 1103 1103 1103 1103 501111 769013 769014 775598',X'0C0808030808080804030303018D610131CADE4C6E2D01D5860141A9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 1834 1834 1834 1834 1834 6 1 1 1','0 0 1296866 1296866 1296866 1296866 1296866 1297867 1297869 1297869 1297869','0 0 2621 2842 2842 2842 2842 857867 1287063 1287064 1297869',X'0C080803080808080403030301A6E30132419A1E1B7F0567EE2880C0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5007 3959 3959 3959 3959 25 1 1 1','0 0 2152400 2152400 2152400 2152400 2152400 2155551 2155575 2155575 2155575','0 0 5683 6304 6304 6304 6304 1442790 2140930 2140937 2155575',X'0C080803080808080404030301C3F901317CC701044CC7029E6834F7E2');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 4768 4609 4609 4609 4609 26 1 1 1','0 0 2200466 2200466 2200466 2200466 2200466 2204364 2204389 2204389 2204389','0 0 5714 6370 6370 6370 6370 1470393 2189496 2189503 2204389',X'0C080803080808080403030301C4220131586B3EB735018A7567CE9E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5177 4669 4669 4669 4669 22 1 1 1','0 0 2234078 2234078 2234078 2234078 2234078 2238366 2238387 2238387 2238387','0 0 5743 6422 6422 6422 6422 1490145 2223355 2223362 2238387',X'0C080803080808080403030301C4490131573F4104F802D9CA67FD1E');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 7981 5546 5546 5546 5546 32 1 1 1','0 0 2239923 2239923 2239923 2239923 2239923 2243388 2243419 2243419 2243419','0 0 5746 6428 6428 6428 6428 1492784 2228358 2228365 2243419',X'0C080803080808080404030301C44E0131A4FE00FDCC04029E8175076B');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 351 336 336 336 336 1 1 1 1','0 0 2595725 2595725 2595725 2595725 2595725 2595739 2595739 2595739 2595739','0 0 6747 7717 7717 7717 7717 1732397 2578697 2578708 2595739',X'0C080803080808080404030301CCC901332A7700F17E5D0E5D6F523B01');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 6022 4942 4942 4942 4942 38 1 1 1','0 0 2648510 2648510 2648510 2648510 2648510 2652126 2652163 2652163 2652163','0 0 6934 7959 7959 7959 7959 1770411 2634884 2634898 2652163',X'0C080803080808080404030301CE8C01317DE800FE4E8B029E81458317');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 4752 1965 1965 1965 1965 1 1 1 1','0 0 3161780 3161780 3161780 3161780 3161780 3163744 3163744 3163744 3163744','0 0 9707 11219 11219 11219 11219 2143797 3143873 3143896 3163744',X'0C08080308080808040303030213B20130BC9216F939029E815B86EE');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5497 1880 1880 1880 1880 1 1 1 1','0 0 3167643 3167643 3167643 3167643 3167643 3169522 3169522 3169522 3169522','0 0 9709 11226 11226 11226 11226 2148088 3149632 3149655 3169522',X'0C08080308080808040303030213B50130BBC616FC6501C7A62A1BB2');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 2185 2126 2126 2126 2126 4 1 1 1','0 0 3891670 3891670 3891670 3891670 3891670 3893609 3893609 3893609 3893609','0 0 13596 15952 15953 15953 15953 2677069 3869700 3869732 3893609',X'0C080803080808080403030302BD5F01317CC81782F704C9D95EFF0C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5511 5355 5355 5355 5355 21 1 1 1','0 0 3931850 3931850 3931850 3931850 3931850 3936206 3936226 3936226 3936226','0 0 13793 16188 16189 16189 16189 2705655 3912091 3912125 3936226',X'0C080803080808080403030302C14C01317C514010FA01B64235E688');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5468 5115 5115 5115 5115 27 1 1 1','0 0 3939091 3939091 3939091 3939091 3939091 3943255 3943281 3943281 3943281','0 0 13803 16200 16201 16201 16201 2709082 3919099 3919133 3943281',X'0C080803080808080403030302C16401317CC348B67001C3EB6824BB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 5275 4792 4792 4792 4792 31 1 1 1','0 0 4590217 4590217 4590217 4590217 4590217 4591639 4591669 4591669 4591669','0 0 17456 20455 20456 20456 20456 3175906 4564022 4564064 4591669',X'0C0808030808080804040403049EE50132915200FA2F9300EA0DC50554E0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 339 339 339 339 339 2 1 1 1','0 0 5191258 5191258 5191258 5191258 5191258 5191478 5191479 5191479 5191479','0 0 20754 24230 24231 24231 24231 3601696 5160652 5160701 5191479',X'0C08080308080808040303030CEE930132671A1B8AFF01B6426386D0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 7173953 13 13 13 13 13 1 1 1 1','0 0 6489339 6489339 6489339 6489339 6489339 6489349 6489349 6489349 6489349','0 0 29449 33987 33989 33989 33989 4540005 6453309 6453378 6489349',X'0C08080408080808040303030091B3AB01321B5A4F26F2018A750B6686');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','7804279 630326 19 19 18 18 18 1 1 1 1','0 7173953 7787203 7787203 7787203 7787203 7787203 7787219 7787219 7787219 7787219','0 1 73522 83967 91688 91688 91688 5643606 7744920 7744997 7787219',X'0C080904080808080404030300FF69210132DB2900FB0715029EB573EB9F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','3876548 3718791 4598 4512 4512 4512 4512 38 1 1 1','7804279 7804279 8237877 8237877 8237877 8237877 8237877 8238986 8239023 8239023 8239023','1 2 76726 87349 95641 95641 95641 5923145 8195880 8195957 8239023',X'0C0908030808080804040404018D3F01332A780111068001FB6F840083BEF9');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','3876548 3718791 397 397 397 397 397 2 1 1 1','7804279 7804279 9084892 9084892 9084892 9084892 9084892 9085089 9085089 9085089 9085089','1 2 79826 90851 99143 99143 99143 6505397 9040540 9040617 9085089',X'0C090803080808080403030301CBAF0133028A4E35BE715A2A49098C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','3876548 3718791 141 141 141 141 141 2 1 1 1','7804279 7804279 10382921 10382921 10382921 10382921 10382921 10382958 10382959 10382959 10382959','1 2 87296 99145 107437 107437 107437 7432077 10336699 10336776 10382959',X'0C09080308080808040403030DB5C101332BF7010E37310EB97420BFF6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix2','3876548 157757 83 16 16 16 16 1 1 1 1','7804279 11523070 11587750 11587817 11587817 11587817 11587817 11587832 11587832 11587832 11587832','1 3 104655 118035 126343 126343 126343 8311754 11540721 11540798 11587832',X'0C090903020808080404030402A9D1232801332CC300EB7D35029E83008581B1');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 24157 24157 24157 24157 24157 133 1 1 1','0 0 1236590 1236590 1236590 1236590 1236590 1241150 1241282 1241282 1241282','0 0 3120 3120 3120 3120 4771 741878 1223262 1228239 1241282',X'0C08080308080804040408031A080400FF559401321BC20099C49F3BE84C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 1209 1209 1209 1209 1209 2 1 1 1','0 0 1296873 1296873 1296873 1296873 1296873 1297868 1297869 1297869 1297869','0 0 3203 3203 3203 3203 4902 763298 1279554 1284645 1297869',X'0C08080308080803040308031A215F04C9D901317D1501B0A355A290');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 12129 12129 12129 12129 9261 38 1 1 1','0 0 1790076 1790076 1790076 1790076 1790076 1791737 1791774 1791774 1791774','0 0 4938 4938 4938 4938 7561 1075153 1767990 1775629 1791774',X'0C08080308080803040408031CE87E029E6B01328F6100B473FD5BE552');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 273 273 273 273 273 1 1 1 1','0 0 2595625 2595625 2595625 2595625 2595625 2595739 2595739 2595739 2595739','0 0 7863 7863 7863 7863 12132 1580849 2562484 2575172 2595739',X'0C08080308080803040308032F020502DA0E013241A16B73DE01E021');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 7735 7735 7735 7735 7735 503 1 1 1','0 0 2924165 2924165 2924165 2924165 2924165 2931394 2931896 2931896 2931896','0 0 9123 9123 9123 9123 14045 1794002 2895440 2909856 2931896',X'0C080803080808040404080433776300FF55940133294301C56631008BCB5A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 360 360 360 360 229 1 1 1 1','0 0 3893374 3893374 3893374 3893374 3893505 3893609 3893609 3893609 3893609','0 0 13912 13912 13912 13912 21124 2420346 3846830 3866425 3893609',X'0C08080308080803040308034717710E070B01317F7102C73A396CE1');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 683 683 683 683 671 2 1 1 1','0 0 5191447 5191447 5191447 5191447 5191459 5191479 5191479 5191479 5191479','0 0 20361 20361 20361 20361 30776 3226670 5127525 5158962 5191479',X'0C08080308080803040308037370D10F00290132B59A018F7A694C9B');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 213354 213354 213354 213354 213354 5934 1 1 1','0 0 6102233 6102233 6102233 6102233 6102233 6154276 6155650 6155650 6155650','0 0 26812 26812 26812 26812 39489 3770219 6079715 6119855 6155650',X'0C080804080808040403080300F2FA4400FF55940132DF1A01C0C115D4D4');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 3675 3675 3675 3675 3675 14 1 1 1','0 0 6486701 6486701 6486701 6486701 6486701 6489347 6489349 6489349 6489349','0 0 28380 28380 28380 28380 41383 3868787 6409451 6452691 6489349',X'0C080804080808030403020300F6ABAC6C967D0132B672026C8D03E8155844');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 24063 24063 24063 24063 24063 1799 1 1 1','0 0 7080914 7080914 7080914 7080914 7080914 7103178 7104976 7104976 7104976','0 0 35724 35725 35725 35725 49845 4189282 7019641 7067879 7104976',X'0C0808040808080404040804010B0A5C00FF55940133294301D2C35700A877B5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 7173953 20284 20284 20284 20284 20284 1518 1 1 1','0 0 7107240 7107240 7107240 7107240 7107240 7124584 7126101 7126101 7126101','0 0 35764 35765 35765 35765 49886 4191089 7040717 7089004 7126101',X'0C0808040808080404040803010B3C6700FF55940133294501F0A829511573');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 630326 13288 11855 11855 11855 11855 5449 1 1 1','0 7173953 7671119 7671119 7671119 7671119 7671119 7676514 7676526 7676526 7676526','0 1 64320 65543 65543 65543 92453 4431581 7580039 7634401 7676526',X'0C080904080808040403080400F2FA4400FF5594013329430186CB00A866E4');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','7804279 630326 61 61 61 61 61 14 1 1 1','0 7173953 7787172 7787172 7787172 7787172 7787172 7787217 7787219 7787219 7787219','0 1 73272 75274 75274 75274 103642 4468650 7689369 7745002 7787219',X'0C0809040808080304030803010ABA910DD2420133068F05DE6223042F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 8657 8657 8657 8657 8657 18 1 1 1','7804279 7804279 8360485 8360485 8360485 8360485 8360485 8360977 8360994 8360994 8360994','1 2 75785 77865 77865 77865 106290 4756698 8258979 8317590 8360994',X'0C09080308080803040408031AD369021FFC0133517F01B017F259F6C3');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 33421 33421 33421 33421 33421 2221 1 1 1','7804279 7804279 8873934 8873934 8873934 8873934 8873934 8874868 8877088 8877088 8877088','1 2 76834 78914 78914 78914 107340 5041847 8770182 8832668 8877088',X'0C090803080808040404020333776300FF5594013351790241FEE4232825FB3D');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 2182 2182 2182 2182 2182 20 1 1 1','7804279 7804279 9083187 9083187 9083187 9083187 9083187 9085087 9085089 9085089 9085089','1 2 77227 79307 79307 79307 107733 5141706 8974619 9040316 9085089',X'0C09080308080803040308043AC92C021FFC0132B668018BAB00964778');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 6008 6008 6008 6008 6008 26 1 1 1','7804279 7804279 9124662 9124662 9124662 9124662 9124662 9128286 9128311 9128311 9128311','1 2 77300 79380 79380 79380 107806 5160088 9016921 9083451 9128311',X'0C09080308080804040408033C1C5C00F024880132DB2100B88E8A420C1B');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 6023 6023 6023 6023 6023 91 1 1 1','7804279 7804279 9393480 9393480 9393480 9393480 9393480 9396519 9396609 9396609 9396609','1 2 77893 79973 79973 79973 108402 5311949 9282988 9351281 9396609',X'0C09080308080803040408044CDD9A7E1C230132DE4200D105C800A087F7');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 79 79 79 79 79 1 1 1 1','7804279 7804279 10382946 10382946 10382946 10382946 10382946 10382959 10382959 10382959 10382959','1 2 80421 82501 82501 82501 110947 5821380 10258569 10336296 10382959',X'0C090804080808030403080300E9A10A0CC3160133505F0D25365733C6');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 8251 8251 8251 8251 8251 37 1 1 1','7804279 7804279 11067468 11067468 11067468 11067468 11067468 11068084 11068120 11068120 11068120','1 2 83449 85529 85529 85529 113989 6177561 10936213 11021086 11068120',X'0C090804080808040404080400FFA4A7008A66AD01332AD10170A8B10084054A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 44772 44772 44772 44772 44772 3018 1 1 1','7804279 7804279 11268036 11268036 11268036 11268036 11268036 11282829 11285846 11285846 11285846','1 2 85052 87132 87132 87132 115597 6281979 11151347 11238812 11285846',X'0C0908040808080404040804010B0A5C00FF5594013351720249087400B0523C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 53775 53775 53775 53775 53775 4069 1 1 1','7804279 7804279 11330929 11330929 11330929 11330929 11330929 11359035 11363103 11363103 11363103','1 2 85255 87335 87335 87335 115800 6292285 11227544 11316069 11363103',X'0C0908040808080404040804010BFA8100FF5594013351280252F8A000B01818');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 3718791 39430 39430 39430 39430 39430 3018 1 1 1','7804279 7804279 11458789 11458789 11458789 11458789 11458789 11468188 11471205 11471205 11471205','1 2 86422 88502 88502 88502 116970 6333877 11333316 11424171 11471205',X'0C09080408080804040408040113B99600FF559401335174024530C4008AC82C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix1','3876548 157757 5317 5317 5317 5317 5317 12 1 1 1','7804279 11523070 11652844 11652844 11652844 11652844 11652844 11658149 11658160 11658160 11658160','1 3 97969 100051 100051 100051 128567 6429914 11517744 11611126 11658160',X'0C0909040808080404040804010BFA8100FF559401332B2E01521E0B008447F4');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 24157 29 29 29 29 29 1 1 1','0 0 1236590 1251799 1251799 1251799 1251799 1251799 1251827 1251827 1251827','0 0 3120 62451 63798 63798 63798 63798 1238772 1238782 1251827',X'0C08080303080808080404031A0804029BB30131CD3700FF55942B1368');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 1209 129 129 129 129 129 1 1 1','0 0 1296873 1297744 1297744 1297744 1297744 1297744 1297869 1297869 1297869','0 0 3203 65280 66657 66657 66657 66657 1284635 1284645 1297869',X'0C08080303080808080403041A215F01B0A30131066F04C9D90087162A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 12129 604 604 604 604 604 1 1 1','0 0 1790076 1790076 1790076 1790076 1790076 1790076 1790679 1790679 1790679','0 0 4938 95334 97612 97612 97612 97612 1774566 1774578 1790679',X'0C08080303080808080403031CE87E01870001317C4D0CED622FE2E8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 273 5 5 5 5 5 1 1 1','0 0 2595625 2595738 2595738 2595738 2595738 2595738 2595739 2595739 2595739','0 0 7863 145612 149427 149427 149427 149427 2575145 2575172 2595739',X'0C08080303080808080403042F020502C73A0133049702DA0E00A711F8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 7735 29 29 29 29 29 1 1 1','0 0 2924165 2929754 2929754 2929754 2929754 2929754 2929782 2929782 2929782','0 0 9123 167852 172269 172269 172269 172269 2907715 2907742 2929782',X'0C080803030808080804040333776375928D0133294300FF55945A824F');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 360 6 6 6 6 6 1 1 1','0 0 3893374 3893607 3893607 3893607 3893607 3893607 3893609 3893609 3893609','0 0 13912 240908 247109 247109 247109 247109 3866384 3866425 3893609',X'0C080803030808080804030347177104AF8701317D220E070B687905');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 683 32 32 32 32 32 2 2 1','0 0 5191447 5191465 5191465 5191465 5191465 5191465 5191479 5191479 5191479','0 0 20361 336764 345696 345696 345696 345696 5158907 5158962 5191479',X'0C08080303080808080403037370D101884501328F690F002900A69C');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 213354 113 113 113 113 113 1 1 1','0 0 6102233 6155183 6155183 6155183 6155183 6155183 6155295 6155295 6155295','0 0 26812 421693 433202 433202 433202 433202 6119212 6119281 6155295',X'0C080804030808080804040300F2FA44019B6D0132406700FF5594714AE8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 3675 241 241 241 241 241 1 1 1','0 0 6486701 6489287 6489287 6489287 6489287 6489287 6489349 6489349 6489349','0 0 28380 450494 462953 462953 462953 462953 6452616 6452691 6489349',X'0C080804040808080804030300F6ABAC009F84B60132DBDD6C967D155A2A');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 24063 38 38 38 38 38 1 1 1','0 0 7080914 7102383 7102383 7102383 7102383 7102383 7102420 7102420 7102420','0 0 35724 528136 541855 541858 541858 541858 7065247 7065323 7102420',X'0C0808040408080808040403010B0A5C00CCD3EE0133294500FF559459DDCD');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 7173953 20284 38 38 38 38 38 1 1 1','0 0 7107240 7126609 7126609 7126609 7126609 7126609 7126646 7126646 7126646','0 0 35764 531673 545484 545487 545487 545487 7089473 7089549 7126646',X'0C0808040408080808040403010B3C670114CE730133294300FF55942225CC');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 630326 13288 5 1 1 1 1 1 1 1','0 7173953 7671119 7675167 7675171 7675171 7675171 7675171 7675171 7675171 7675171','0 1 64320 967583 993386 999414 999414 999414 7632969 7633046 7675171',X'0C080904030308080804040400F2FA4401D16F0183350132DEFE00FF5594009FA501');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','7804279 630326 61 1 1 1 1 1 1 1 1','0 7173953 7787172 7787219 7787219 7787219 7787219 7787219 7787219 7787219 7787219','0 1 73272 1068631 1096442 1107608 1107608 1107608 7744925 7745002 7787219',X'0C0809040408080808040304010ABA9100AA4C1F013351DB0DD242008BFFEF');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 8657 605 605 605 605 605 1 1 1','7804279 7804279 8360485 8364643 8364643 8364643 8364643 8364643 8365247 8365247 8365247','1 2 75785 1096159 1124446 1135923 1135923 1135923 8321766 8321843 8365247',X'0C09080303080808080403031AD3690DC36E01328E2F021FFC3D9128');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 33421 57 26 26 26 26 1 1 1','7804279 7804279 8873934 8891008 8891039 8891039 8891039 8891039 8891064 8891064 8891064','1 2 76834 1110063 1138607 1150084 1150084 1150084 8846567 8846644 8891064',X'0C09080303020808080404043377630CE166232801332A1800FF559400836DFB');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 2182 94 94 94 94 94 1 1 1','7804279 7804279 9083187 9085006 9085006 9085006 9085006 9085006 9085089 9085089 9085089','1 2 77227 1115805 1144438 1155915 1155915 1155915 9040239 9040316 9085089',X'0C09080303080808080403033AC92C04AF670132B5FC021FFC38DBD0');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 6008 277 277 277 277 277 1 1 1','7804279 7804279 9124662 9124662 9124662 9124662 9124662 9124662 9124938 9124938 9124938','1 2 77300 1116652 1145304 1156781 1156781 1156781 9080000 9080077 9124938',X'0C09080303080808080404033C1C5C01B49901328DDA00F024883D6052');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 6023 50 50 50 50 50 1 1 1','7804279 7804279 9393480 9395815 9395815 9395815 9395815 9395815 9395864 9395864 9395864','1 2 77893 1123924 1152663 1164140 1164140 1164140 9350459 9350536 9395864',X'0C09080303080808080403034CDD9A01C30D013290877E1C2303CC11');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 79 6 6 6 6 6 1 1 1','7804279 7804279 10382946 10382956 10382956 10382956 10382956 10382956 10382959 10382959 10382959','1 2 80421 1154920 1184197 1195674 1195674 1195674 10336219 10336296 10382959',X'0C090804030808080804030400E9A10A02A47201332C6C0CC31600ABCD60');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 8251 280 280 280 280 280 1 1 1','7804279 7804279 11067468 11072690 11072690 11072690 11072690 11072690 11072969 11072969 11072969','1 2 83449 1186373 1216159 1227636 1227636 1227636 11025858 11025935 11072969',X'0C090804040808080804040300FFA4A70089DBDD0132B5FF008A66AD6AE2B8');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 44772 58 58 58 58 58 1 1 1','7804279 7804279 11268036 11269261 11269261 11269261 11269261 11269261 11269318 11269318 11269318','1 2 85052 1199706 1229712 1241189 1241189 1241189 11222207 11222284 11269318',X'0C0908040308080808040404010B0A5C018ACD0133294300FF559400B0E291');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 53775 37 19 19 19 19 1 1 1','7804279 7804279 11330929 11355027 11355045 11355045 11355045 11355045 11355063 11355063 11355063','1 2 85255 1206165 1236304 1247781 1247781 1247781 11307952 11308029 11355063',X'0C0908040302080808040403010BFA81026C24232801332B2E00FF55941F8BB5');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 3718791 39430 39 39 39 39 39 1 1 1','7804279 7804279 11458789 11476757 11476757 11476757 11476757 11476757 11476795 11476795 11476795','1 2 86422 1219089 1249476 1260953 1260953 1260953 11429684 11429761 11476795',X'0C09080403080808080404030113B99602F6AF01332B2E00FF55941F8A54');
--#
INSERT INTO sqlite_stat4 VALUES('tx1','ix0','3876548 157757 5317 1 1 1 1 1 1 1 1','7804279 11523070 11652844 11658160 11658160 11658160 11658160 11658160 11658160 11658160 11658160','1 3 97969 1358780 1391643 1403122 1403122 1403122 11611049 11611126 11658160',X'0C0909040402080808040403010BFA8102594CCB2328013351E800FF55945B0F5D');
--#
EXPLAIN QUERY PLAN
  SELECT aid, sid, MAX(edate) edate
    FROM tx1
   WHERE cid = 115790
     AND sid = 9100
     AND edate <= 20140430 AND edate >= 20120429
   GROUP BY aid;
--#
CREATE TABLE tab(
    id INTEGER PRIMARY KEY,
    minChild INTEGER REFERENCES t1,
    maxChild INTEGER REFERENCES t1,
    x INTEGER
  );
--#
EXPLAIN QUERY PLAN
  SELECT t4.x
    FROM tab AS t0, tab AS t1, tab AS t2, tab AS t3, tab AS t4
   WHERE t0.id=0
     AND t1.id BETWEEN t0.minChild AND t0.maxChild
     AND t2.id BETWEEN t1.minChild AND t1.maxChild
     AND t3.id BETWEEN t2.minChild AND t2.maxChild
     AND t4.id BETWEEN t3.minChild AND t3.maxChild
  ORDER BY t4.x;
--#
EXPLAIN QUERY PLAN
  SELECT t4.x
    FROM tab AS t0a, tab AS t0b,
         tab AS t1a, tab AS t1b,
         tab AS t2a, tab AS t2b,
         tab AS t3a, tab AS t3b,
         tab AS t4
   WHERE 1
     AND t0a.id=1
     AND t1a.id BETWEEN t0a.minChild AND t0a.maxChild
     AND t2a.id BETWEEN t1a.minChild AND t1a.maxChild
     AND t3a.id BETWEEN t2a.minChild AND t2a.maxChild
     AND t0b.id=2
     AND t1b.id BETWEEN t0b.minChild AND t0b.maxChild
     AND t2b.id BETWEEN t1b.minChild AND t1b.maxChild
     AND t3b.id BETWEEN t2b.minChild AND t2b.maxChild
     AND t4.id BETWEEN t3a.minChild AND t3b.maxChild
  ORDER BY t4.x;
--#
SELECT a, count(*) FROM t1 GROUP BY a HAVING a < 8;
--#
CREATE INDEX idx_ab ON t1(a, b);
--#
CREATE INDEX idx_c ON t1(c);
--#
CREATE TABLE le(
    le_id largeint,
    xid char(31),
    type smallint,
    name char(255) DEFAULT '',
    mtime largeint DEFAULT 0,
    muuid int DEFAULT 0
  );
--#
CREATE TABLE cx(
    cx_id largeint,
    code char(31),
    type smallint,
    name char(31),
    description varchar,
    role smallint,
    mtime largeint DEFAULT 0,
    muuid int DEFAULT 0,
    le_id largeint DEFAULT 0,
    imco smallint DEFAULT 0
  );
--#
CREATE TABLE px(
    px_id largeint,
    cx_id largeint,
    px_tid largeint,
    name char(31),
    description varchar DEFAULT '',
    ia smallint,
    sl smallint,
    le_id largeint DEFAULT 0,
    mtime largeint DEFAULT 0,
    muuid int DEFAULT 0
  );
--#
CREATE INDEX le_id on le (le_id);
--#
CREATE INDEX c_id on cx (cx_id);
--#
CREATE INDEX c_leid on cx (le_id);
--#
CREATE INDEX p_id on px (px_id);
--#
CREATE INDEX p_cid0 on px (cx_id);
--#
CREATE INDEX p_pt on px (px_tid);
--#
CREATE INDEX p_leid on px (le_id);
--#
INSERT INTO sqlite_stat1 VALUES('le','le_id','1979 1');
--#
INSERT INTO sqlite_stat1 VALUES('cx','c_leid','852 171');
--#
INSERT INTO sqlite_stat1 VALUES('cx','c_id','852 1');
--#
INSERT INTO sqlite_stat1 VALUES('px','p_leid','114443 63');
--#
INSERT INTO sqlite_stat1 VALUES('px','p_pt','114443 22889');
--#
INSERT INTO sqlite_stat1 VALUES('px','p_cid0','114443 181');
--#
INSERT INTO sqlite_stat1 VALUES('px','p_id','114443 1');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','162 162','162 162',X'030202013903fb');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','208 208','208 208',X'0302020253012d');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','219 219','219 219',X'030202025e0131');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','248 248','248 248',X'030202027b014e');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','265 265','265 265',X'030202028c015f');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','358 358','358 358',X'03020202e901bc');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','439 439','439 439',X'030202033a020d');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','657 657','657 657',X'030202041402b4');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','659 659','659 659',X'030202041602b6');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','681 681','681 681',X'030202042c02cc');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','831 831','831 831',X'03020204c20482');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','852 852','852 852',X'03020204d70497');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','870 870','870 870',X'03020204e904a9');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','879 879','879 879',X'03020204f204b2');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1099 1099','1099 1099',X'03020205ce058e');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1273 1273','1273 1273',X'030202067c05a9');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1319 1319','1319 1319',X'03020206e30730');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1330 1330','1330 1330',X'0302020700035b');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1539 1539','1539 1539',X'03020207d105d8');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1603 1603','1603 1603',X'03020208390780');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1759 1759','1759 1759',X'030202092f0618');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1843 1843','1843 1843',X'03020209880650');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1915 1915','1915 1915',X'03020209d0068b');
--#
INSERT INTO sqlite_stat4 VALUES('le','le_id','1 1','1927 1927','1927 1927',X'03020209dc0697');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 94','0 94',X'0308015f');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 189','0 189',X'03080200be');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 284','0 284',X'0308020120');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 379','0 379',X'030802017f');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 474','0 474',X'03080201de');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 569','0 569',X'030802023d');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 664','0 664',X'030802029f');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','846 1','0 759','0 759',X'03080202fe');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','3 1','846 847','1 847',X'0301024500e6');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','1 1','849 849','2 849',X'03010246027e');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','1 1','850 850','3 850',X'0301024700c9');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_leid','1 1','851 851','4 851',X'03010248027f');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','94 94','94 94',X'03020200b801a8');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','113 113','113 113',X'03020200d101ad');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','171 171','171 171',X'030201011d2a');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','177 177','177 177',X'030202012600f2');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','189 189','189 189',X'030202013501c8');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','206 206','206 206',X'030201014f2d');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','231 231','231 231',X'030202016d00fc');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','284 284','284 284',X'03020201b702d0');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','291 291','291 291',X'03020101c042');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','311 311','311 311',X'03020201d801e7');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','339 339','339 339',X'03020101f74b');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','347 347','347 347',X'03020202030118');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','379 379','379 379',X'030202022f01fa');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','393 393','393 393',X'030201023f55');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','407 407','407 407',X'03020202500201');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','413 413','413 413',X'03020102565a');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','468 468','468 468',X'030201029468');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','474 474','474 474',X'030202029a0211');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','517 517','517 517',X'03020102cc76');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','548 548','548 548',X'03020202f00223');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','569 569','569 569',X'03020203090087');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','664 664','664 664',X'03020203740163');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','759 759','759 759',X'03020203e800b3');
--#
INSERT INTO sqlite_stat4 VALUES('cx','c_id','1 1','803 803','803 803',X'030202041b026f');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 12715','0 12715',X'030802345b');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 25431','0 25431',X'0308026718');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 38147','0 38147',X'030803009a5c');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 50863','0 50863',X'03080300cdbe');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 63579','0 63579',X'0308030100e8');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 76295','0 76295',X'03080301351d');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 89011','0 89011',X'03080301674c');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110728 1','0 101727','0 101727',X'030803019b99');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','28 1','110824 110843','16 110843',X'0301037a0107f1');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','53 1','110873 110875','25 110875',X'0302020095275a');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','32 1','110927 110936','27 110936',X'030203009b009b4a');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','51 1','110980 111017','30 111017',X'03020300a4016c00');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','67 1','111047 111059','38 111059',X'03020200af2611');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','60 1','111136 111156','43 111156',X'03020300bc009aeb');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','42 1','111222 111239','59 111239',X'03020300d200b17b');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','36 1','111264 111266','60 111266',X'03020200d426d6');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','27 1','111733 111757','159 111757',X'030203014e017e1b');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','36 1','111760 111773','160 111773',X'030203014f00a2b9');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','29 1','111822 111833','167 111833',X'0302030176009c22');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','75 1','113031 113095','1190 113095',X'030203068501912c');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','132 1','113230 113263','1252 113263',X'0302030711009ee6');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','110 1','113851 113918','1572 113918',X'03020308e9011ca2');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','78 1','114212 114217','1791 114217',X'03020209e13b24');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_leid','112 1','114303 114351','1799 114351',X'03020309ea0128f2');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 12715','0 12715',X'030802477e');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 25431','0 25431',X'0308027c20');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 38147','0 38147',X'03080300c211');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 50863','0 50863',X'03080300fbe5');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 63579','0 63579',X'0308030140ff');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 76295','0 76295',X'03080301792d');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','89824 1','0 89011','0 89011',X'03080301bb68');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','24217 1','89824 101727','1 101727',X'03090300da12');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','154 1','114041 114154','2 114154',X'0301030200e5e9');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','198 1','114195 114351','3 114351',X'03010303015cb1');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_pt','50 1','114393 114441','4 114441',X'0301030401b2ef');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','3867 1','3 3736','2 3736',X'03010337015c6a');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','4194 1','4177 8209','5 8209',X'0301033b015075');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','4335 1','8371 11129','6 11129',X'0301033d0156fc');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1740 1','12706 12715','7 12715',X'0301023e34b9');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1680 1','14446 15487','8 15487',X'0301033f011694');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','7163 1','20116 25431','32 25431',X'03020300a400ed26');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1525 1','29100 29302','42 29302',X'03020200bb00d1');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','3703 1','30655 33323','45 33323',X'03020300be013fa5');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','2612 1','37767 38147','61 38147',X'03020200e32828');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1882 1','40545 41584','63 41584',X'03020300ea01a35a');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','6984 1','44110 50863','73 50863',X'0302030102017467');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1728 1','51230 51680','75 51680',X'030203010400b3e0');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','2805 1','55491 57936','95 57936',X'030203014101a004');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','2837 1','58934 59506','103 59506',X'030203015900a283');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','94 1','63492 63579','137 63579',X'0302030191016319');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','3573 1','63591 64497','140 64497',X'030203019c00822e');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','5037 1','70917 73033','160 73033',X'03020301c70091d9');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1940 1','75954 76295','161 76295',X'03020201c817f1');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1927 1','83926 84371','209 84371',X'03020202114295');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1522 1','86601 88117','213 88117',X'030203021b01b7b5');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','210 1','88906 89011','226 89011',X'030203022800dbbb');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','6165 1','92125 98066','258 98066',X'030203024d0189ac');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','2900 1','100721 101727','293 101727',X'030203027500cf39');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_cid0','1501 1','110012 110154','503 110154',X'0302020380493a');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','11129 11129','11129 11129',X'03030300d84e014d51');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','12715 12715','12715 12715',X'03030200de816f51');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','13030 13030','13030 13030',X'03030200e05b6fc4');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','25431 25431','25431 25431',X'0303030123df00efb0');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','29302 29302','29302 29302',X'030302013a2812c7');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','35463 35463','35463 35463',X'03030301666e00f866');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','38147 38147','38147 38147',X'030302017a391b74');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','38525 38525','38525 38525',X'030303017c6e00fb58');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','50863 50863','50863 50863',X'03030201b68724dd');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','58461 58461','58461 58461',X'03030201d95b2e1e');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','59506 59506','59506 59506',X'03030301dd7000a0fb');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','63468 63468','63468 63468',X'03030301ecea011405');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','63579 63579','63579 63579',X'03030201ed5932d5');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','64497 64497','64497 64497',X'03030301f0ef00a680');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','73033 73033','73033 73033',X'0303030225b90190e5');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','75650 75650','75650 75650',X'030303023a19019362');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','76295 76295','76295 76295',X'030303023e9801940c');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','79152 79152','79152 79152',X'030303024be50196b9');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','83249 83249','83249 83249',X'0303030261750123b1');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','89011 89011','89011 89011',X'030303027b3900c3af');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','98066 98066','98066 98066',X'03030302a76500ce54');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','101590 101590','101590 101590',X'03030302b63d00d3b5');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','101727 101727','101727 101727',X'03030202b6f24e9b');
--#
INSERT INTO sqlite_stat4 VALUES('px','p_id','1 1','107960 107960','107960 107960',X'03030302d8ce0136ad');
--#
EXPLAIN QUERY PLAN
  SELECT
     px.name,
     px.description
  FROM
     le,
     cx,
     px
  WHERE
     cx.code = '2990'
     AND cx.type=2
     AND px.cx_id = cx.cx_id
     AND px.px_tid = 0
     AND px.le_id = le.le_id;
--#
CREATE TABLE t1(a,b,c,d,e,f,g,h);
--#
CREATE INDEX t1abe ON t1(a,b,e);
--#
CREATE INDEX t1abf ON t1(a,b,f);
--#
INSERT INTO sqlite_stat1(tbl,idx,stat)
      VALUES('t1','t1abc','2000000 8000 1600 800'),
            ('t1','t1abe','2000000 8000 1600 150'),
            ('t1','t1abf','2000000 8000 1600 150');
--#
EXPLAIN QUERY PLAN
    SELECT * FROM t1
     WHERE (a=1 OR a=2)
       AND (b=3 OR b=4)
       AND (d>=5 AND d<=5)
       AND ((e>=7 AND e<=7) OR (f>=8 AND f<=8))
       AND g>0;
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<99)
    INSERT INTO t1(a,b,c) SELECT x, x/10, x%10 FROM c;
--#
SELECT a FROM t1 WHERE b>9 OR b=9 ORDER BY +a;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 WHERE b>9 OR b=9 ORDER BY +a;
--#
SELECT a FROM t1 WHERE b>8 OR (b=8 AND c>7) ORDER BY +a;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 WHERE b>8 OR (b=8 AND c>7) ORDER BY +a;
--#
SELECT a FROM t1 WHERE (b=8 AND c>7) OR b>8 ORDER BY +a;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 WHERE (b=8 AND c>7) OR b>8 ORDER BY +a;
--#
SELECT a FROM t1 WHERE (b=8 AND c>7) OR 8<b ORDER BY +a;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 WHERE (b=8 AND c>7) OR 8<b ORDER BY +a;
--#
SELECT a FROM t1 WHERE (b=8 AND c>7) OR (b>8 AND c NOT IN (4,5,6))
   ORDER BY +a;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t1 WHERE (b=8 AND c>7) OR (b>8 AND c NOT IN (4,5,6))
   ORDER BY +a;
--#
CREATE TABLE t1(a INT PRIMARY KEY, b, c, d, e);
--#
CREATE TABLE t2(a INT PRIMARY KEY, f, g, h, i);
--#
CREATE TABLE t3(a INT PRIMARY KEY, j, k, l, m);
--#
CREATE VIEW v4 AS SELECT * FROM t2 UNION ALL SELECT * FROM t3;
--#
CREATE TABLE c3(x COLLATE binary, y COLLATE nocase, z COLLATE binary);
--#
CREATE INDEX c3x ON c3(x);
--#
INSERT INTO c3 VALUES('ABC', 'ABC', 'abc');
--#
SELECT * FROM c3 WHERE x=y AND y=z AND z='abc';
--#
SELECT * FROM c3 WHERE x='abc' AND y='abc' AND z='abc';
--#
CREATE TABLE A(id INTEGER PRIMARY KEY, label TEXT);
--#
CREATE TABLE B(id INTEGER PRIMARY KEY, label TEXT, Aid INTEGER);
--#
CREATE TABLE C(
    id INTEGER PRIMARY KEY,
    xx INTEGER NOT NULL,
    yy INTEGER,
    zz INTEGER
  );
--#
CREATE UNIQUE INDEX x2 ON C(yy);
--#
CREATE UNIQUE INDEX x4 ON C(yy, zz);
--#
INSERT INTO A(id) VALUES(1);
--#
INSERT INTO B(id) VALUES(2);
--#
INSERT INTO C(id,xx,yy,zz) VALUES(99,50,1,2);
--#
SELECT 1
    FROM A,
         (SELECT id,xx,yy,zz FROM C) subq,
         B
   WHERE A.id='1'
     AND A.id=subq.yy
     AND B.id=subq.zz;
--#
SELECT 1
    FROM A,
         (SELECT id,xx,yy,zz FROM C) subq,
         B
   WHERE A.id=1
     AND A.id=subq.yy
     AND B.id=subq.zz;
--#
SELECT 1
    FROM A,
         (SELECT id,yy,zz FROM C) subq,
         B
   WHERE A.id='1'
     AND A.id=subq.yy
     AND B.id=subq.zz;
--#
CREATE TABLE x(a, b, c);
--#
CREATE TABLE y(a, b);
--#
INSERT INTO x VALUES (1, 0, 1);
--#
INSERT INTO y VALUES (1, 2);
--#
SELECT x.a FROM x JOIN y ON x.c = y.a WHERE x.b = 1 AND x.b = 1;
--#
INSERT INTO t0 VALUES('0');
--#
CREATE VIEW v0(c0) AS SELECT CAST(0 AS INT) FROM t0;
--#
SELECT 200, * FROM t0, v0 WHERE 0 = t0.c0 AND t0.c0 = v0.c0;
--#
SELECT 200, * FROM t0, v0 WHERE t0.c0 = 0 AND t0.c0 = v0.c0;
--#
SELECT 200, * FROM t0, v0 WHERE 0 = t0.c0 AND v0.c0 = t0.c0;
--#
SELECT 200, * FROM t0, v0 WHERE t0.c0 = 0 AND v0.c0 = t0.c0;
--#
INSERT INTO t1 VALUES('good'),('bad');
--#
INSERT INTO t2 VALUES('good'),('bad');
--#
SELECT * FROM t1 JOIN t2 ON x=y
   WHERE x='good' AND y='good';
--#
CREATE TABLE tableA(
    ID           int,
    RunYearMonth int
  );
--#
INSERT INTO tableA VALUES(1,202003),(2,202003),(3,202003),(4,202004),
    (5,202004),(6,202004),(7,202004),(8,202004);
--#
CREATE TABLE tableB (
    ID           int,
    RunYearMonth int
  );
--#
INSERT INTO tableB VALUES(1,202004),(2,202004),(3,202004),(4,202004),
  (5,202004);
--#
SELECT *
   FROM (
        SELECT *
        FROM tableA
        WHERE RunYearMonth = 202004
    ) AS A
    INNER JOIN (
        SELECT *
        FROM tableB
        WHERE RunYearMonth = 202004
    ) AS B
    ON A.ID = B.ID
    AND A.RunYearMonth = B.RunYearMonth;
--#
CREATE TABLE t1(v INTEGER);
--#
WITH RECURSIVE c(x) AS (VALUES(-10) UNION ALL SELECT x+1 FROM c WHERE x<10)
    INSERT INTO t1(v) SELECT x FROM c;
--#
CREATE INDEX idx ON t1( abs(v) );
--#
SELECT v FROM t1 WHERE abs(v)=1 and v=1;
--#
CREATE TABLE t0(c0, c1);
--#
CREATE TABLE t1(c2);
--#
CREATE INDEX i0 ON t1(NULL);
--#
INSERT INTO t1(c2) VALUES (0.2);
--#
CREATE VIEW v0(c3) AS SELECT DISTINCT c2 FROM t1;
--#
SELECT * FROM v0 LEFT JOIN t0 ON c3<NULL LEFT JOIN t1 ON 1;
--#
SELECT * FROM v0 LEFT JOIN t0 ON c3<NULL LEFT JOIN t1 ON 1 WHERE c2/0.1;
--#
SELECT * FROM (SELECT 1.0 AS abc) WHERE abc=1;
--#
SELECT * FROM (SELECT 1.0 AS abc) WHERE abc LIKE '1.0';
--#
SELECT * FROM (SELECT 1.0 AS abc) WHERE abc=1 AND abc LIKE '1.0';
--#
CREATE TABLE IF NOT EXISTS t0 (c0 BLOB);
--#
CREATE TABLE IF NOT EXISTS t1 (c0 INTEGER);
--#
INSERT INTO t1 VALUES ('1');
--#
INSERT INTO t0 VALUES (''), (''), ('2');
--#
SELECT *
    FROM (SELECT 0.0 AS col_0) as subQuery
    LEFT JOIN t0 ON ((CASE ''
          WHEN t0.c0 THEN subQuery.col_0
          ELSE (t0.c0) END) LIKE (((((subQuery.col_0))))))
    LEFT JOIN t1 ON ((subQuery.col_0) == (false));
--#
SELECT *
    FROM (SELECT 0.0 AS col_0) as subQuery
    LEFT JOIN t0 ON ((CASE ''
          WHEN t0.c0 THEN subQuery.col_0
          ELSE (t0.c0) END) LIKE (((((subQuery.col_0))))))
    LEFT JOIN t1 ON ((subQuery.col_0) == (false)) WHERE t1.c0;
--#
CREATE TABLE t1(a, b INTEGER, c TEXT, d REAL, e BLOB);
--#
INSERT INTO t1 VALUES(10.0, 10.0, 10.0, 10.0, 10.0);
--#
SELECT a=10, a = '10.0', a LIKE '10.0' FROM t1;
--#
SELECT count(*) FROM t1 WHERE a=10 AND a = '10.0'
--#
SELECT count(*) FROM t1 WHERE a=10 AND a LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE a='10.0' AND a LIKE '10.0'
--#
SELECT b=10, b = '10.0', b LIKE '10.0', b LIKE '10' FROM t1;
--#
SELECT count(*) FROM t1 WHERE b=10 AND b = '10.0'
--#
SELECT count(*) FROM t1 WHERE b=10 AND b LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE b='10.0' AND b LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE b=10 AND b LIKE '10'
--#
SELECT count(*) FROM t1 WHERE b='10.0' AND b LIKE '10'
--#
SELECT c=10, c = 10.0, c = '10.0', c LIKE '10.0' FROM t1;
--#
SELECT count(*) FROM t1 WHERE c=10 AND c = '10.0'
--#
SELECT count(*) FROM t1 WHERE c=10 AND c LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE c='10.0' AND c LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE c=10.0 AND c = '10.0'
--#
SELECT count(*) FROM t1 WHERE c=10.0 AND c LIKE '10.0'
--#
SELECT d=10, d = 10.0, d = '10.0', d LIKE '10.0', d LIKE '10' FROM t1;
--#
SELECT count(*) FROM t1 WHERE d=10 AND d = '10.0'
--#
SELECT count(*) FROM t1 WHERE d=10 AND d LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE d='10.0' AND d LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE d='10' AND d LIKE '10.0'
--#
SELECT e=10, e = '10.0', e LIKE '10.0', e LIKE '10' FROM t1;
--#
SELECT count(*) FROM t1 WHERE e=10 AND e = '10.0'
--#
SELECT count(*) FROM t1 WHERE e=10 AND e LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE e='10.0' AND e LIKE '10.0'
--#
SELECT count(*) FROM t1 WHERE e=10.0 AND e LIKE '10.0'
--#
CREATE TABLE datasource(dsid INT, name TEXT);
--#
INSERT INTO datasource VALUES(1,'ds-one'),(2,'ds-two'),(3,'ds-three');
--#
CREATE INDEX ds1 ON datasource(name, dsid);
--#
CREATE TABLE rule(rid INT, team_id INT, dsid INT);
--#
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<9)
    INSERT INTO rule(rid,team_id,dsid) SELECT n, 1, 1 FROM c;
--#
WITH RECURSIVE c(n) AS (VALUES(10) UNION ALL SELECT n+1 FROM c WHERE n<24)
    INSERT INTO rule(rid,team_id,dsid) SELECT n, 2, 2 FROM c;
--#
CREATE INDEX rule2 ON rule(dsid, rid);
--#
CREATE TABLE violation(vid INT, rid INT, vx BLOB);
--#
/***  Uncomment to insert actual data
  WITH src(rid, cnt) AS (VALUES(1,3586),(2,1343),(3,6505),(5,76230),
                               (6,740),(7,287794),(8,457),(12,1),
                               (14,1),(16,1),(17,1),(18,1),(19,1))
    INSERT INTO violation(vid, rid, vx)
      SELECT rid*1000000+value, rid, randomblob(15)
        FROM src, generate_series(1,cnt);
  ***/
  CREATE INDEX v1 ON violation(rid, vid);
--#
CREATE INDEX v2 ON violation(vid);
--#
INSERT INTO sqlite_stat1 VALUES
    ('violation','v2','376661 1'),
    ('violation','v1','376661 28974 1'),
    ('rule','rule2','24 12 1'),
    ('datasource','ds1','3 1 1');
--#
CREATE TABLE t1(
      a INT AS (c*11),
      b TEXT AS (substr(d,1,3)) STORED, 
      c INTEGEB PRIMARI KEY, d TEXT
    );
--#
SELECT * FROM (SELECT a FROM t1 NATURAL JOIN t1 WHERE a IN (SELECT b FROM t1 ORDER BY b)) WHERE (SELECT a FROM t1 NATURAL JOIN (SELECT * FROM (SELECT a FROM t1 NATURAL JOIN t1 WHERE a IN (SELECT CASE b WHEN 82 THEN 207 WHEN 869 THEN 406 WHEN 85 THEN 83 WHEN 705 THEN 698 ELSE 1992229051 END%5 FROM t1 ORDER BY b)) WHERE (SELECT a FROM t1 NATURAL JOIN (SELECT b FROM t1 ORDER BY b) WHERE a IN (SELECT b FROM t1 ORDER BY b))) WHERE a );
--#
INSERT INTO t1 VALUES(1, 'f');
--#
INSERT INTO t1 VALUES(2, 'e');
--#
INSERT INTO t1 VALUES(3, 'd');
--#
INSERT INTO t1 VALUES(4, 'c');
--#
INSERT INTO t1 VALUES(5, 'b');
--#
INSERT INTO t1 VALUES(6, 'a');
--#
CREATE TABLE log(op, a);
--#
CREATE TRIGGER v1del INSTEAD OF DELETE ON v1 BEGIN
    INSERT INTO log VALUES('delete', old.a);
  END;
--#
CREATE TRIGGER v1upd INSTEAD OF UPDATE ON v1 BEGIN
    INSERT INTO log VALUES('update', old.a);
  END;
--#
CREATE TABLE t2(a, b, c, PRIMARY KEY(a, b)) WITHOUT ROWID;
--#
DELETE FROM v1 ORDER BY a LIMIT 3;
--#
UPDATE v1 SET b = 555 ORDER BY a LIMIT 3
--#
DELETE FROM t2 WHERE c=? ORDER BY a DESC LIMIT 10
--#
CREATE TABLE t1(a int);
--#
CREATE TABLE t2(a int);
--#
INSERT INTO t2 SELECT a+100 FROM t1;
--#
CREATE VIEW tv(r,a) AS
       SELECT rowid, a FROM t2 UNION ALL SELECT rowid, a FROM t1;
--#
CREATE TRIGGER tv_del INSTEAD OF DELETE ON tv
    BEGIN
      DELETE FROM t1 WHERE rowid=old.r;
      DELETE FROM t2 WHERE rowid=old.r;
    END;
--#
CREATE TABLE t3(a,b,c,d TEXT, PRIMARY KEY(a,b)) WITHOUT ROWID;
--#
INSERT INTO t3(a,b,c,d) VALUES(1,2,3,4),(5,6,7,8),(9,10,11,12);
--#
SELECT a,b,c,d FROM t3 ORDER BY 1;
--#
DELETE FROM tv WHERE 1 LIMIT 2;
--#
DELETE FROM tv WHERE 1 ORDER BY a LIMIT 2;
--#
DELETE FROM t3 WHERE a=5 LIMIT 2;
--#
DELETE FROM t1 LIMIT 5
--#
DELETE FROM t1 ORDER BY x LIMIT 5
--#
DELETE FROM t1 RETURNING x, y, '|' ORDER BY x, y LIMIT 5
--#
DELETE FROM t1 RETURNING x, y, '|' ORDER BY x  LIMIT 5 OFFSET 2
--#
DELETE FROM t1 ORDER BY x LIMIT 5 OFFSET -2
--#
DELETE FROM t1 ORDER BY x LIMIT 2, -5
--#
DELETE FROM t1 ORDER BY x LIMIT -2, 5
--#
DELETE FROM t1 ORDER BY x LIMIT -2, -5
--#
DELETE FROM t1 ORDER BY x LIMIT 2, 5
--#
DELETE FROM t1 ORDER BY x LIMIT 5 OFFSET 5
--#
DELETE FROM t1 ORDER BY x LIMIT 50 OFFSET 30
--#
DELETE FROM t1 ORDER BY x LIMIT 30, 50
--#
DELETE FROM t1 ORDER BY x LIMIT 50 OFFSET 50
--#
DELETE FROM t1 WHERE x=1
--#
DELETE FROM t1 WHERE x=1 LIMIT 5
--#
DELETE FROM t1 WHERE x=1 ORDER BY x LIMIT 5
--#
DELETE FROM t1 WHERE x=2 ORDER BY x LIMIT 5 OFFSET 2
--#
DELETE FROM t1 WHERE x=2 ORDER BY x LIMIT 5 OFFSET -2
--#
DELETE FROM t1 WHERE x=3 ORDER BY x LIMIT 2, -5
--#
DELETE FROM t1 WHERE x=3 ORDER BY x LIMIT -2, 5
--#
DELETE FROM t1 WHERE x=4 ORDER BY x LIMIT -2, -5
--#
DELETE FROM t1 WHERE x=5 ORDER BY x LIMIT 2, 5
--#
DELETE FROM t1 WHERE x=6 ORDER BY x LIMIT 5 OFFSET 5
--#
DELETE FROM t1 WHERE x=1 ORDER BY x LIMIT 50 OFFSET 30
--#
DELETE FROM t1 WHERE x=2 ORDER BY x LIMIT 30, 50
--#
DELETE FROM t1 WHERE x=3 ORDER BY x LIMIT 50 OFFSET 50
--#
UPDATE t1 SET y=1 WHERE x=1
--#
SELECT count(*) FROM t1 WHERE y=1
--#
UPDATE t1 SET y=1 WHERE x=1 RETURNING x, y, '|' LIMIT 5
--#
UPDATE t1 SET y=2 WHERE x=2 ORDER BY x LIMIT 5
--#
SELECT count(*) FROM t1 WHERE y=2
--#
UPDATE t1 SET y=2 WHERE x=2 ORDER BY x LIMIT 5 OFFSET 2
--#
UPDATE t1 SET y=2 WHERE x=2 ORDER BY x LIMIT 5 OFFSET -2
--#
UPDATE t1 SET y=3 WHERE x=3 ORDER BY x LIMIT 2, -5
--#
SELECT count(*) FROM t1 WHERE y=3
--#
UPDATE t1 SET y=3 WHERE x=3 ORDER BY x LIMIT -2, 5
--#
UPDATE t1 SET y=4 WHERE x=4 ORDER BY x LIMIT -2, -5
--#
SELECT count(*) FROM t1 WHERE y=4
--#
UPDATE t1 SET y=4 WHERE x=5 ORDER BY x LIMIT 2, 5
--#
UPDATE t1 SET y=4 WHERE x=6 ORDER BY x LIMIT 5 OFFSET 5
--#
UPDATE t1 SET y=1 WHERE x=1 ORDER BY x LIMIT 50 OFFSET 30
--#
UPDATE t1 SET y=1 WHERE x=2 ORDER BY x LIMIT 30, 50
--#
UPDATE t1 SET y=1 WHERE x=3 ORDER BY x LIMIT 50 OFFSET 50
--#
DELETE FROM t1 ORDER BY x
--#
DELETE FROM t1 WHERE x=1 ORDER BY x
--#
UPDATE t1 SET y=1 WHERE x=1 ORDER BY x
--#
DELETE FROM t1 AS a WHERE a.x=1
--#
UPDATE t1 AS a SET y=1 WHERE x=1
--#
UPDATE t1 AS a SET y=1 WHERE t1.x=1
--#
DELETE FROM t1 WHERE x=1 OFFSET 2
--#
UPDATE t1 SET y=1 WHERE x=1 OFFSET 2
--#
SELECT * FROM log; DELETE FROM log;
--#
DELETE FROM v1 ORDER BY b LIMIT 3;
--#
UPDATE v1 SET b = 555 ORDER BY a LIMIT 3;
--#
UPDATE v1 SET b = 555 ORDER BY b LIMIT 3;
--#
INSERT INTO t2 VALUES(1, 1, 'h');
--#
INSERT INTO t2 VALUES(1, 2, 'g');
--#
INSERT INTO t2 VALUES(2, 1, 'f');
--#
INSERT INTO t2 VALUES(2, 2, 'e');
--#
INSERT INTO t2 VALUES(3, 1, 'd');
--#
INSERT INTO t2 VALUES(3, 2, 'c');
--#
INSERT INTO t2 VALUES(4, 1, 'b');
--#
INSERT INTO t2 VALUES(4, 2, 'a');
--#
DELETE FROM t2 WHERE b=1 ORDER BY c LIMIT 2;
--#
SELECT c FROM t2 ORDER BY 1;
--#
UPDATE t2 SET c=NULL ORDER BY a, b DESC LIMIT 3 OFFSET 1;
--#
SELECT a, b, c FROM t2;
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b, c) WITHOUT ROWID;
--#
INSERT INTO t2 VALUES(2, 2, 'g');
--#
INSERT INTO t2 VALUES(3, 1, 'f');
--#
INSERT INTO t2 VALUES(4, 2, 'e');
--#
INSERT INTO t2 VALUES(5, 1, 'd');
--#
INSERT INTO t2 VALUES(6, 2, 'c');
--#
INSERT INTO t2 VALUES(7, 1, 'b');
--#
INSERT INTO t2 VALUES(8, 2, 'a');
--#
UPDATE t2 SET c=NULL ORDER BY a DESC LIMIT 3 OFFSET 1;
--#
INSERT INTO ft(rowid, x) VALUES(-45,   'a a');
--#
INSERT INTO ft(rowid, x) VALUES(12,    'a b');
--#
INSERT INTO ft(rowid, x) VALUES(444,   'a c');
--#
INSERT INTO ft(rowid, x) VALUES(12300, 'a d');
--#
INSERT INTO ft(rowid, x) VALUES(25400, 'a c');
--#
INSERT INTO ft(rowid, x) VALUES(25401, 'a b');
--#
INSERT INTO ft(rowid, x) VALUES(50000, 'a a');
--#
DELETE FROM ft ORDER BY rowid LIMIT 3;
--#
SELECT x FROM ft;
--#
DELETE FROM ft WHERE ft MATCH 'a' ORDER BY rowid LIMIT 3;
--#
DELETE FROM ft WHERE ft MATCH 'b' ORDER BY rowid ASC LIMIT 1 OFFSET 1;
--#
SELECT rowid FROM ft;
--#
UPDATE ft SET x='hello' ORDER BY rowid LIMIT 2 OFFSET 2;
--#
UPDATE ft SET x='hello' WHERE ft MATCH 'a' 
          ORDER BY rowid DESC LIMIT 2 OFFSET 2;
--#
INSERT INTO x1 VALUES(1,1,1,1);
--#
INSERT INTO x1 VALUES(2,1,2,2);
--#
INSERT INTO x1 VALUES(3,2,1,3);
--#
INSERT INTO x1 VALUES(4,2,2,3);
--#
INSERT INTO x1 VALUES(5,3,1,2);
--#
INSERT INTO x1 VALUES(6,3,2,1);
--#
DELETE FROM x1 ORDER BY a LIMIT 2;
--#
SELECT a FROM x1;
--#
DELETE FROM x1 INDEXED BY x1bc WHERE b=3 LIMIT 1;
--#
UPDATE x1 INDEXED BY x1bc SET d=5 WHERE b=2 LIMIT 1;
--#
SELECT a, d FROM x1;
--#
CREATE TABLE "x y"("a b" PRIMARY KEY, "c d") WITHOUT ROWID;
--#
CREATE INDEX xycd ON "x y"("c d");
--#
INSERT INTO "x y" VALUES('a', 'a');
--#
INSERT INTO "x y" VALUES('b', 'b');
--#
INSERT INTO "x y" VALUES('c', 'c');
--#
INSERT INTO "x y" VALUES('d', 'd');
--#
INSERT INTO "x y" VALUES('e', 'a');
--#
INSERT INTO "x y" VALUES('f', 'b');
--#
INSERT INTO "x y" VALUES('g', 'c');
--#
INSERT INTO "x y" VALUES('h', 'd');
--#
DELETE FROM "x y" WHERE "c d"!='e' ORDER BY "c d" LIMIT 2 OFFSET 2;
--#
SELECT * FROM "x y" ORDER BY 1;
--#
UPDATE "x y" SET "c d"='e' WHERE "c d"!='e' ORDER BY "c d" LIMIT 2 OFFSET 2;
--#
CREATE VIEW "v w" AS SELECT * FROM "x y";
--#
CREATE TRIGGER tr1 INSTEAD OF DELETE ON "v w" BEGIN
    SELECT log(old."a b", old."c d");
  END;
--#
CREATE TRIGGER tr2 INSTEAD OF UPDATE ON "v w" BEGIN
    SELECT log(new."a b", new."c d");
  END;
--#
INSERT INTO t2(x) VALUES(1),(2),(3),(5),(8),(13);
--#
WITH t2 AS MATERIALIZED (VALUES(5))
  DELETE FROM t2 ORDER BY rank()OVER() LIMIT 2;
--#
CREATE TABLE t1(a INT); INSERT INTO t1(a) VALUES(0);
--#
WITH t1(b) AS (SELECT * FROM (SELECT * FROM (VALUES(2))))
  UPDATE t1 SET a=3 LIMIT 1;
--#
DELETE FROM "v w" ORDER BY "a b" LIMIT 3
--#
UPDATE "v w" SET "a b" = "a b" || 'x' ORDER BY "a b" LIMIT 5;
--#
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<1000)
    INSERT INTO t1 SELECT n, n FROM c;
--#
CREATE TABLE a(
   a00, a01, a02, a03, a04, a05, a06, a07, a08, a09,
   a10, a11, a12, a13, a14, a15, a16, a17, a18, a19,
   a20, a21, a22, a23, a24, a25, a26, a27, a28, a29,
   a30, a31, a32, a33, a34, a35, a36, a37, a38, a39,
   a40, a41, a42, a43, a44, a45, a46, a47, a48, a49,
   a50, a51, a52, a53, a54, a55, a56, a57, a58, a59,
   pd, bn, vb, bc, cn, ie, qm);
--#
CREATE INDEX a1 on a(pd, bn, vb, bc, cn); -- preferred index
--#
CREATE INDEX a2 on a(pd, bc, ie, qm);     -- suboptimal index
--#
CREATE TABLE b(bg, bc, bn, iv, ln, mg);
--#
CREATE INDEX b1 on b(bn, iv, bg);
--#
CREATE TABLE t1(
    c00,c01,c02,c03,c04,c05,c06,c07,c08,c09,
    c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,
    c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,
    c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,
    c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,
    c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,
    c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,
    c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,
    c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,
    c90,c91,c92,c93,c94,c95,c96,c97,c98,c99,
    a,b,c,d,e
  );
--#
CREATE INDEX t1x1 on t1(c00,a,b,
        c01,c02,c03,c04,c05,c06,c07,c08,c09,
    c10,c11,c12,c13,c14,c15,c16,c17,c18,c19,
    c20,c21,c22,c23,c24,c25,c26,c27,c28,c29,
    c30,c31,c32,c33,c34,c35,c36,c37,c38,c39,
    c40,c41,c42,c43,c44,c45,c46,c47,c48,c49,
    c50,c51,c52,c53,c54,c55,c56,c57,c58,c59,
    c60,c61,c62,c63,c64,c65,c66,c67,c68,c69,
    c70,c71,c72,c73,c74,c75,c76,c77,c78,c79,
    c80,c81,c82,c83,c84,c85,c86,c87,c88,c89,
    c90,c91,c92,c93,c94,c00,c96,c97,c98,c99
  );
--#
CREATE INDEX t1x2 ON t1(c01,c02,c03,a,b);
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1000 FROM c WHERE x<9000)
  INSERT INTO t1 SELECT
    x+00, x+01, x+02, x+03, x+04, x+05, x+06, x+07, x+08, x+09,
    x+10, x+11, x+12, x+13, x+14, x+15, x+16, x+17, x+18, x+19,
    x+20, x+21, x+22, x+23, x+24, x+25, x+26, x+27, x+28, x+29,
    x+30, x+31, x+32, x+33, x+34, x+35, x+36, x+37, x+38, x+39,
    x+40, x+41, x+42, x+43, x+44, x+45, x+46, x+47, x+48, x+49,
    x+50, x+51, x+52, x+53, x+54, x+55, x+56, x+57, x+58, x+59,
    x+60, x+61, x+62, x+63, x+64, x+65, x+66, x+67, x+68, x+69,
    x+70, x+71, x+72, x+73, x+74, x+75, x+76, x+77, x+78, x+79,
    x+80, x+81, x+82, x+83, x+84, x+85, x+86, x+87, x+88, x+89,
    x+90, x+91, x+92, x+93, x+94, x+95, x+96, x+97, x+98, x+99,
    x+100, x+101, x+102, x+103, x+104 FROM c;
--#
SELECT sum(c62) FROM t1;
--#
SELECT sum(c63) FROM t1;
--#
SELECT sum(c64) FROM t1;
--#
SELECT sum(c65) FROM t1;
--#
UPDATE t1 SET c62=c62+1 WHERE c00=1000;
--#
UPDATE t1 SET c65=c65+1 WHERE c00=1000;
--#
DELETE FROM t1 WHERE c=3102;
--#
SELECT COUNT(*) FROM t1;
--#
DELETE FROM t1 WHERE c=3102 AND d=3103;
--#
DELETE FROM t1 WHERE (c,d) IN (VALUES(3102,3103),(4102,4103),(5102,5103),(1,2));
--#
DROP INDEX t1cd;
--#
CREATE INDEX t1x3 ON t1(c00,c05,c08);
--#
SELECT sum(c08) FROM t1 WHERE c00 IN (1000,5000);
--#
SELECT sum(c63) FROM t1 WHERE c00 IN (1000,5000);
--#
SELECT sum(c64) FROM t1 WHERE c00 IN (1000,5000);
--#
DROP INDEX t1x3;
--#
CREATE INDEX t1x4 ON t1(c00, c62, a, b);
--#
CREATE INDEX t2x4 ON t2(c01, c62, c63, b, c);
--#
SELECT t1.b, t2.b FROM t1 JOIN t2 ON t2.c01=t1.c00+1 WHERE +t1.b<7000
   ORDER BY +t1.b;
--#
INSERT INTO t1 VALUES(1,randomblob(100000));
--#
INSERT INTO t1 VALUES(2,randomblob(50000));
