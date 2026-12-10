-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
INSERT INTO f1 VALUES(4, 'd');
--#
INSERT INTO f1 VALUES(3, 'c');
--#
INSERT INTO f1 VALUES(2, 'b');
--#
INSERT INTO f1 VALUES(1, 'a');
--#
SELECT count(*) FROM t1, t2 ON (t1.a=t2.a) USING (a)
--#
SELECT count(*) FROM t1, t2 USING (a) ON (t1.a=t2.a)
--#
SELECT * FROM x1, x2
--#
SELECT * FROM x2 JOIN x3
--#
SELECT * FROM x3 CROSS JOIN x1
--#
SELECT * FROM x3 INNER JOIN x3 AS x4
--#
CREATE TABLE t3(b COLLATE nocase);
--#
INSERT INTO t1 VALUES(2, 'B');
--#
INSERT INTO t1 VALUES(1, 'A');
--#
INSERT INTO t1 VALUES(4, 'D');
--#
INSERT INTO t2 VALUES(1, 'A');
--#
INSERT INTO t2 VALUES(2, NULL);
--#
INSERT INTO t2 VALUES(5, 'E');
--#
INSERT INTO t2 VALUES(NULL, NULL);
--#
INSERT INTO t2 VALUES(3, 'C');
--#
INSERT INTO t3 VALUES('a');
--#
INSERT INTO t3 VALUES('c');
--#
INSERT INTO t3 VALUES('b');
--#
CREATE TABLE t4(x TEXT COLLATE nocase);
--#
CREATE TABLE t5(y INTEGER, z TEXT COLLATE binary);
--#
INSERT INTO t4 VALUES('2.0');
--#
INSERT INTO t4 VALUES('TWO');
--#
INSERT INTO t5 VALUES(2, 'two');
--#
DROP INDEX i3
--#
CREATE INDEX t1_b ON t1(b);
--#
CREATE INDEX t2_y ON t2(y);
--#
CREATE TABLE t3(a, b UNIQUE);
--#
CREATE TABLE t6(x, y);
--#
CREATE TEMP TABLE t4(x, y);
--#
CREATE TEMP TABLE t6(x, y);
--#
CREATE TABLE aux.t5(a, b);
--#
INSERT INTO main.t1 VALUES(1, 'i');
--#
INSERT INTO main.t1 VALUES(2, 'ii');
--#
INSERT INTO main.t1 VALUES(3, 'iii');
--#
INSERT INTO aux.t1 VALUES(1, 'I');
--#
INSERT INTO aux.t1 VALUES(2, 'II');
--#
INSERT INTO aux.t1 VALUES(3, 'III');
--#
DELETE FROM main.t1;
--#
INSERT INTO main.t1 VALUES(NULL, '');
--#
INSERT INTO t2(rowid, a, b, c) VALUES(1,  3, 1, 4);
--#
INSERT INTO t2(rowid, a, b, c) VALUES(2,  1, 5, 9);
--#
INSERT INTO t2(rowid, a, b, c) VALUES(3,  2, 6, 5);
--#
INSERT INTO t3 VALUES(1, 'one');
--#
INSERT INTO t3 VALUES(2, 'two');
--#
INSERT INTO t3 VALUES(3, 'three');
--#
INSERT INTO t3 VALUES(4, 'four');
--#
SELECT 'main', tbl_name FROM main.sqlite_master WHERE type = 'table';
--#
SELECT 'temp', tbl_name FROM sqlite_temp_master WHERE type = 'table';
--#
SELECT 'aux', tbl_name FROM aux.sqlite_master WHERE type = 'table';
--#
DELETE FROM main.t6;
--#
DELETE FROM temp.t6;
--#
INSERT INTO main.t6 VALUES(1, 2);
--#
INSERT INTO temp.t6 VALUES(1, 2);
--#
CREATE TRIGGER temp.tr1 AFTER INSERT ON t4 BEGIN
    UPDATE t6 SET x=x+1;
  END;
--#
SELECT * FROM main.t6;
--#
SELECT * FROM temp.t6;
--#
DELETE FROM aux.t1;
--#
INSERT INTO main.t1 VALUES(1, 2);
--#
INSERT INTO aux.t1 VALUES(1, 2);
--#
CREATE TRIGGER temp.tr2 AFTER DELETE ON t4 BEGIN
    UPDATE t1 SET a=a+1;
  END;
--#
SELECT * FROM main.t1;
--#
DELETE FROM aux.t5;
--#
INSERT INTO aux.t5 VALUES(1, 2);
--#
INSERT INTO t4 VALUES('x', 'y');
--#
CREATE TRIGGER temp.tr3 AFTER UPDATE ON t4 BEGIN
    UPDATE t5 SET a=a+1;
  END;
--#
UPDATE t4 SET x=10;
--#
SELECT * FROM aux.t5;
--#
CREATE TABLE t7(q, r, s);
--#
INSERT INTO t7 VALUES(1, 'one',   'X');
--#
INSERT INTO t7 VALUES(2, 'two',   'X');
--#
INSERT INTO t7 VALUES(3, 'three', 'X');
--#
INSERT INTO t7 VALUES(4, 'four',  'X');
--#
INSERT INTO t7 VALUES(5, 'five',  'X');
--#
INSERT INTO t7 VALUES(6, 'six',   'X');
--#
INSERT INTO t7 VALUES(7, 'seven', 'X');
--#
INSERT INTO t7 VALUES(8, 'eight', 'X');
--#
INSERT INTO t7 VALUES(9, 'nine',  'X');
--#
INSERT INTO t7 VALUES(10, 'ten',  'X');
--#
CREATE TABLE t8(x);
--#
CREATE TRIGGER tr7 BEFORE UPDATE ON t7 BEGIN
    INSERT INTO t8 VALUES(old.q);
  END;
--#
CREATE TABLE t1(a, b) ; INSERT INTO t1 VALUES('a', 'b') ;
--#
INSERT INTO t1 VALUES('ok');
--#
INSERT INTO t1 VALUES('ko');
--#
DELETE FROM t1 WHERE a%2;
--#
INSERT INTO t1 SELECT b, a FROM t2 WHERE a%2;
--#
UPDATE t1 SET b=randomblob(600) WHERE (a%2)==0;
--#
PRAGMA aux.page_size = 1024;
--#
CREATE TABLE aux.t3 AS SELECT * FROM t1;
--#
VACUUM aux;
--#
INSERT INTO t4(x) VALUES('x');
--#
INSERT INTO t4(x) VALUES('y');
--#
INSERT INTO t4(x) VALUES('z');
--#
DELETE FROM t4 WHERE x = 'y';
--#
SELECT rowid, x FROM t4;
--#
CREATE TABLE t5(x, y INTEGER PRIMARY KEY);
--#
INSERT INTO t5(x) VALUES('x');
--#
INSERT INTO t5(x) VALUES('y');
--#
INSERT INTO t5(x) VALUES('z');
--#
DELETE FROM t5 WHERE x = 'y';
--#
SELECT rowid, x FROM t5;
--#
CREATE TABLE t5(x);
--#
VACUUM INTO 'test2.db';
--#
ATTACH 'test2.db' AS aux1;
--#
SELECT rowid, x FROM aux1.t5;
--#
DETACH aux1;
--#
CREATE TABLE t5(x,y,z);
--#
UPDATE t5 SET y=x, z=random();
--#
CREATE INDEX t5x ON t5(x);
--#
CREATE UNIQUE INDEX t5y ON t5(y);
--#
CREATE INDEX t5zxy ON t5(z,x,y);
--#
SAVEPOINT x
--#
CREATE TABLE t1(a PRIMARY KEY, b UNIQUE);
--#
INSERT INTO t1 VALUES(1, randomblob(400));
--#
INSERT INTO t1 SELECT a+1,  randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT a+2,  randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT a+4,  randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT a+8,  randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT a+16, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT a+32, randomblob(400) FROM t1;
--#
INSERT INTO t1 SELECT a+64, randomblob(400) FROM t1;
--#
CREATE TABLE t2(a PRIMARY KEY, b UNIQUE);
--#
CREATE VIRTUAL TABLE temp.stat USING dbstat
--#
DROP TABLE temp.stat
--#
PRAGMA page_size ; PRAGMA auto_vacuum
--#
PRAGMA page_size = 2048
--#
PRAGMA auto_vacuum = NONE
--#
PRAGMA journal_mode = delete
--#
PRAGMA journal_mode = wal
--#
PRAGMA auto_vacuum = FULL
--#
SELECT pageno FROM stat WHERE name = 't1' ORDER BY pageno
--#
PRAGMA journal_mode = WAL;
--#
PRAGMA locking_mode = EXCLUSIVE;
--#
PRAGMA locking_mode = NORMAL;
--#
CREATE TABLE t1(x, y)
--#
PRAGMA journal_mode = wAL
--#
PRAGMA locking_mode = EXCLUSIVE
--#
INSERT INTO t1 VALUES(3, 4)
--#
CREATE TABLE t1(a, b)
--#
PRAGMA auto_vacuum = 0
--#
INSERT INTO t1 VALUES(randomblob(100), randomblob(100))
--#
BEGIN; SELECT * FROM t1 LIMIT 10;
--#
ATTACH 'test.db4' AS aux3;
--#
CREATE TABLE aux.t2(x);
--#
CREATE TABLE aux2.t3(x);
--#
CREATE TABLE aux3.t4(x);
--#
PRAGMA main.journal_mode = WAL;
--#
PRAGMA aux.journal_mode = WAL;
--#
PRAGMA aux2.journal_mode = WAL;
--#
/* Leave aux4 in rollback mode */
--#
INSERT INTO t1 VALUES('xyz')
--#
SELECT * FROM t1 UNION ALL SELECT * FROM t2;
--#
INSERT INTO t2 VALUES(7, 8);
--#
INSERT INTO t2 VALUES(9, 10);
--#
ATTACH 'test.db2' AS aux2;
--#
ATTACH 'test.db3' AS aux3;
--#
PRAGMA aux3.journal_mode = WAL;
--#
CREATE TABLE main.t1(x,y);
--#
CREATE TABLE aux2.t2(x,y);
--#
CREATE TABLE aux3.t3(x,y);
--#
INSERT INTO t3 VALUES('a', 'b');
--#
INSERT INTO t1 VALUES(5,6);
--#
BEGIN; INSERT INTO t2 VALUES('d', 'e');
--#
BEGIN; SELECT * FROM t1;
--#
INSERT INTO t1 VALUES(7)
--#
INSERT INTO t1 VALUES(8)
--#
INSERT INTO t1 VALUES(9)
--#
INSERT INTO t1 VALUES(2)
--#
INSERT INTO t1 VALUES(5)
--#
PRAGMA aux.journal_mode = wal;
--#
INSERT INTO t2 VALUES('a')
--#
INSERT INTO t1 VALUES(6)
--#
INSERT INTO t1 VALUES(10)
--#
INSERT INTO t1 VALUES(11)
--#
INSERT INTO t1 VALUES(12)
--#
PRAGMA wal_autocheckpoint = 1000
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT INTO t1(a) SELECT x FROM c;
--#
CREATE TABLE empty(x);
--#
SELECT count(*) FROM t1, t1, t1, t1, t1, t1, empty;
--#
SELECT count(*) FROM t1, t1 LEFT JOIN empty;
--#
SELECT count(*) FROM t1, t1 LEFT JOIN t1, empty;
--#
PRAGMA encoding = 'utf-8';
--#
CREATE TABLE aux.t3(x, y, z);
--#
INSERT INTO t3 VALUES('xxx', 'yyy', 'zzz');
--#
PRAGMA encoding;
--#
PRAGMA encoding = 'UTF-16le';
--#
PRAGMA encoding = 'UTF-8';
--#
CREATE TEMP TABLE t1(a, b, c);
--#
INSERT INTO t1 VALUES('xxx', 'yyy', 'zzz');
--#
WITH t1(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM t1 WHERE x<3)
    SELECT rtreecheck('t3') FROM t1;
--#
CREATE TABLE ab(a COLLATE test_collate, b);
--#
INSERT INTO ab VALUES(CAST (X'C388' AS TEXT), X'888800');
--#
INSERT INTO ab VALUES(CAST (X'C0808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808388' AS TEXT), X'888800');
--#
CREATE INDEX ab_i ON ab(a, b);
--#
PRAGMA encoding=UTF16; CREATE TABLE t2(y); INSERT INTO t2 VALUES('utf16');
--#
PRAGMA function_list
--#
CREATE VIRTUAL TABLE t3 USING rtree(id,x1,x2)
--#
INSERT INTO t2 VALUES('d', 'e', 'f');
--#
PRAGMA encoding=UTF8;
--#
CREATE TEMP TABLE t1(x);
--#
INSERT INTO t1 VALUES('this is a test');
--#
PRAGMA encoding=UTF16;
--#
INSERT INTO t1 VALUES('two', 'II', 2);
--#
INSERT INTO t1 VALUES('three','III',3);
--#
INSERT INTO t1 VALUES('four','IV',4);
--#
INSERT INTO t1 VALUES('five','V',5);
--#
SELECT * FROM t1 WHERE a = 'one';
--#
SELECT * FROM t1 WHERE a = 'four';
--#
SELECT * FROM t1 WHERE a IN ('one', 'two');
--#
CREATE TABLE t5(a);
--#
INSERT INTO t5 VALUES('one');
--#
INSERT INTO t5 VALUES('two');
--#
INSERT INTO t5 VALUES('five');
--#
INSERT INTO t5 VALUES('three');
--#
INSERT INTO t5 VALUES('four');
--#
SELECT * FROM t5 ORDER BY 1 COLLATE test_collate;
--#
SELECT * FROM t5 ORDER BY 1 COLLATE test_collate
--#
pragma encoding = 'UTF-16LE'
--#
pragma encoding = 'UTF-16BE'
--#
CREATE TABLE t1(a varchar collate test_collate);
--#
pragma encoding = 'UTF-8'
--#
SELECT test_function('sqlite')
--#
INSERT INTO t5 VALUES('sqlite');
--#
PRAGMA encoding=UTF16le
--#
PRAGMA encoding=utf16le;
--#
INSERT INTO t1 VALUES('abc''123',5);
--#
SELECT quote(x) || ' ' || quote(y) FROM t1
--#
INSERT INTO t1 VALUES(x'616263646566',NULL);
--#
INSERT INTO t2 VALUES(x'61006200630064006500');
--#
SELECT CAST(a AS text) FROM t2 WHERE CAST(a AS text) LIKE 'abc%';
--#
SELECT CAST(x'61006200630064006500' AS text);
--#
SELECT rowid FROM t2
       WHERE CAST(a AS text) LIKE CAST(x'610062002500' AS text);
--#
ATTACH 'test.db' AS utf16;
--#
SELECT 1 FROM utf16.sqlite_master LIMIT 1;
--#
SELECT 1 FROM sqlite_master LIMIT 1
--#
CREATE TABLE t1(a INT, b INT, ex TEXT);
--#
CREATE TABLE t2(a INT, b INT, ex TEXT);
--#
CREATE TABLE t3(a INT, b INT, ex TEXT);
--#
CREATE TABLE t1(x INT, y INT, ex TEXT);
--#
CREATE TABLE t2(x INT, y INT, ex TEXT);
--#
CREATE TABLE t1(a INT, b INT, ex TEXT)
--#
CREATE INDEX i2 ON t1(a, b)
--#
CREATE TABLE t2(c INT, d INT, ex TEXT)
--#
CREATE INDEX i3 ON t1(b)
--#
CREATE INDEX i4 ON t2(c)
--#
CREATE TABLE t1(a INT, b INT, ex CHAR(100));
--#
CREATE TABLE t2(a INT, b INT, ex CHAR(100));
--#
CREATE INDEX i1 ON t2(a);
--#
INSERT INTO t1(a,b) VALUES(1, 2);
--#
INSERT INTO t1(a,b) VALUES(3, 4);
--#
INSERT INTO t2(a,b) VALUES(1, 2);
--#
INSERT INTO t2(a,b) VALUES(3, 4);
--#
INSERT INTO t2(a,b) VALUES(5, 6);
--#
CREATE TABLE t1(a, b, c, PRIMARY KEY(b, c)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES('abc', 'def');
--#
INSERT INTO t2 VALUES('abc', 'def');
--#
CREATE TABLE t1 as select 1 as aa;
--#
CREATE VIEW t2 AS
     WITH t3 AS (SELECT 1 FROM t1 AS bb, t1 AS cc WHERE cc.aa <= sts.aa)
     SELECT 1 FROM t3 AS dd;
--#
SELECT count(*), max(x) FROM t1;
--#
SELECT x, test_eval('SELECT max(x) FROM t1 WHERE x<' || x) FROM t1 LIMIT 5
--#
INSERT INTO t2 SELECT x, x+1 FROM t1 WHERE x<5;
--#
SELECT x, test_eval('DELETE FROM t2 WHERE x='||x), y FROM t2;
--#
SELECT x, test_eval('DELETE FROM t2 WHERE x='||x), y FROM t2
     ORDER BY rowid DESC;
--#
SELECT x, test_eval('UPDATE t2 SET y=y+100 WHERE x='||x), y FROM t2;
--#
SELECT test_eval('SELECT ''abcdefghij''')
--#
INSERT INTO t4 VALUES('Eden', 1955);
--#
INSERT INTO t4 VALUES('Macmillan', 1957);
--#
INSERT INTO t4 VALUES('Douglas-Home', 1963);
--#
INSERT INTO t4 VALUES('Wilson', 1964);
--#
pragma locking_mode;
--#
pragma main.locking_mode;
--#
pragma temp.locking_mode;
--#
pragma locking_mode = exclusive;
--#
pragma locking_mode = normal;
--#
pragma locking_mode = invalid;
--#
pragma aux.locking_mode;
--#
pragma main.locking_mode = normal;
--#
pragma aux2.locking_mode;
--#
pragma aux.locking_mode = normal;
--#
ATTACH 'test4.db' as aux3;
--#
pragma aux3.locking_mode;
--#
DETACH aux3;
--#
PRAGMA locking_mode = exclusive;
--#
INSERT INTO abc VALUES(7, 8, 9);
--#
PRAGMA locking_mode = normal;
--#
DELETE FROM abc;
--#
INSERT INTO abc VALUES('A', 'B', 'C');
--#
UPDATE abc SET a = 1, b = 2, c = 3;
--#
CREATE TABLE abc(a UNIQUE, b UNIQUE, c UNIQUE);
--#
INSERT INTO abc SELECT a+1, b+1, c+1 FROM abc;
--#
INSERT INTO abc VALUES(5, 6, 7);
--#
INSERT INTO abc SELECT a+10, b+10, c+10 FROM abc;
--#
PRAGMA user_version;
--#
SELECT count(*), md5sum(a) FROM t1
--#
INSERT INTO t1(a, b) VALUES(randstr(10, 400), 0);
--#
INSERT INTO t1(a, b) SELECT randstr(10, 400), 0 FROM t1;
--#
PRAGMA cache_size
--#
UPDATE t1 SET b=a, a=0;
--#
PRAGMA cache_size=1000;
--#
INSERT INTO t1(a) VALUES(randstr(10, 400));
--#
INSERT INTO t1(a) SELECT randstr(10, 400) FROM t1;
--#
PRAGMA locking_mode = normal
--#
CREATE TABLE t1(a UNIQUE);
--#
INSERT INTO t1 VALUES(randstr(200, 200));
--#
SELECT "" <= '';
--#
SELECT '' <= "";
--#
INSERT INTO t1 VALUES(0),(1),(NULL),(0.5),('1x'),('0x');
--#
SELECT count(*) FROM t1
   WHERE (x OR (8==9)) != (CASE WHEN x THEN 1 ELSE 0 END);
--#
SELECT count(*) FROM t1
   WHERE (x OR (8==9)) != (NOT NOT x);
--#
SELECT sum(NOT x) FROM t1
   WHERE x
--#
SELECT sum(CASE WHEN x THEN 0 ELSE 1 END) FROM t1
   WHERE x
--#
CREATE TABLE dual(dummy);
--#
SELECT implies_nonnull_row( (b=1 AND 0)>(b=3 AND 0),a)
  FROM dual LEFT JOIN t1;
--#
SELECT implies_nonnull_row( (b=1 AND 0)>(b=3 AND a=4),a)
  FROM dual LEFT JOIN t1;
--#
SELECT implies_nonnull_row( (b=1 AND a=2)>(b=3 AND a=4),a)
  FROM dual LEFT JOIN t1;
--#
SELECT 1 IS #1;
--#
CREATE TABLE test1(i1 int, i2 int, r1 real, r2 real, t1 text, t2 text)
--#
INSERT INTO test1 VALUES(1,2,1.1,2.2,'hello','world')
--#
CREATE TABLE test1(i1 int, i2 int, t1 text, t2 text)
--#
INSERT INTO test1 VALUES(1,2,'hello','world')
--#
BEGIN; UPDATE test1 SET %s; SELECT %s FROM test1; ROLLBACK;
--#
DROP TABLE test1
--#
CREATE TABLE test1(a int, b int);
--#
SELECT * FROM test1 ORDER BY a
--#
SELECT a FROM test1 WHERE %s ORDER BY a
--#
SELECT CURRENT_TIME==time('now');
--#
SELECT CURRENT_DATE==date('now');
--#
SELECT CURRENT_TIMESTAMP==datetime('now');
--#
SELECT round(-('-'||'123'))
--#
SELECT typeof(9223372036854775807)
--#
SELECT typeof(00000009223372036854775807)
--#
SELECT typeof(+9223372036854775807)
--#
SELECT typeof(+000000009223372036854775807)
--#
SELECT typeof(9223372036854775808)
--#
SELECT typeof(00000009223372036854775808)
--#
SELECT typeof(+9223372036854775808)
--#
SELECT typeof(+0000009223372036854775808)
--#
SELECT typeof(-9223372036854775808)
--#
SELECT typeof(-00000009223372036854775808)
--#
SELECT typeof(-9223372036854775809)
--#
SELECT typeof(-00000009223372036854775809)
--#
SELECT 12345678901234567890;
--#
SELECT 0+'9223372036854775807'
--#
SELECT '9223372036854775807'+0
--#
SELECT 0+'9223372036854775808'
--#
SELECT '9223372036854775808'+0
--#
SELECT 0+'9223372036854775807.0'
--#
SELECT '9223372036854775807.0'+0
--#
SELECT 'abc' LIKE 'abc' ESCAPE ''
--#
SELECT 'abc' LIKE 'abc' ESCAPE 'ab'
--#
SELECT (CASE a>4 THEN 1 ELSE 0 END) FROM test1;
--#
SELECT (CASE WHEN a>4 THEN 1 ELSE 0) FROM test1;
--#
INSERT INTO t0(c0) VALUES ('val');
--#
SELECT * FROM t0 WHERE (
      ( (0 IS NOT FALSE) OR NOT (0 IS FALSE OR (t0.c0 = 1)) ) IS 0
  )
--#
SELECT 
      ( (0 IS NOT FALSE) OR NOT (0 IS FALSE OR (t0.c0 = 1)) ) IS 0
  FROM t0
--#
SELECT 
      ( (0 IS NOT FALSE) OR NOT (0 IS 0 OR (t0.c0 = 1)) ) IS 0
  FROM t0
--#
SELECT ( (0 IS NOT FALSE) OR NOT (0 IS FALSE OR (t0.c0 = 1)) ) FROM t0
--#
SELECT (0 IS NOT FALSE) FROM t0
--#
SELECT NOT (0 IS FALSE OR (t0.c0 = 1)) FROM t0
--#
SELECT a = ( SELECT d FROM (SELECT d FROM t2) ) FROM t1
--#
SELECT hex ( unhex('ABCDEF') );
--#
CREATE TABLE t1(a,b,c,d,f,PRIMARY KEY(b,b));
--#
CREATE TABLE t2(x INT PRIMARY KEY, y, z);
--#
CREATE TABLE t3(a,b,c,d,e,PRIMARY KEY(a,b))WITHOUT ROWID;
--#
UPDATE t3 SET (d,d,d,d, a )=(SELECT EXISTS(SELECT 1 NOT IN(SELECT EXISTS(SELECT 1 IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT y FROM t2 UNION SELECT (SELECT max( 1 IN(SELECT x NOT IN(SELECT 1 NOT IN(SELECT EXISTS(SELECT 1 IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT y FROM t2 UNION SELECT (SELECT max( (SELECT x NOT IN(SELECT 1 NOT IN(SELECT EXISTS(SELECT 1 IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT y FROM t2 UNION SELECT (SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT (SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) ORDERa)| (SELECT 1 x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) a)| (SELECT 1 IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(ORDER BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT x ORDER BY 1) ORDER BY 1) z)|9 AS blob) IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))EXCEPT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) z) ORDER BY 1) IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT (SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) ORDERa)| (SELECT 1 x ORDER BY 1)))EXCEPT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) a)| (SELECT 1 IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT x ORDER BY 1) ORDER BY 1) z)|9 AS blob) IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))EXCEPT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) z) ORDER BY 1)) OVER(PARTITION BY sum((SELECT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) ORDERa)| (SELECT 1 x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 5 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) ORDERa)| (SELECT 1 IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(ORDER BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT x ORDER BY 1) ORDER BY 1) z)| 1 AS blob) IN(SELECT max( 1 IN(SELECT x ORDER BY 1)) OVER(PARTITION BY sum((SELECT DISTINCT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 UNION SELECT d ORDER BY 1) ORDER BY 1) z)| (SELECT 1 IN(SELECT max( 1 IN(SELECT c ORDER BY 1)) OVER(PARTITION BY sum((SELECT y FROM t2 UNION SELECT x ORDER BY 1)))INTERSECT SELECT (SELECT 1 FROM t2 UNION SELECT x ORDER BY 1) ORDER BY 1) e)|9 AS blob) FROM t2 WHERE a<x), e= BY 1) FROM t2 UNION SELECT 1 ORDER BY 1) ORDER BY 1)) a) FILTER (GROUP BY 1 HAVING b<= OVER(ORDER BY (SELECT max(x INPARTITION BY sum((SELECT y FROM t2 UNION SELECT x IN(SELECT 1 ORDER BY 1) ORDER 1)))INTERSECT SELECT EXISTS(SELECT 1 FROM t2 WHERE xBY 1) ORDER BY 1)) FROM77;
--#
INSERT INTO t1 VALUES(1, readfile('./file1.txt'));
--#
INSERT INTO t1 VALUES(2, readfile(NULL)),(3, readfile('file2.txt'));
--#
SELECT a, b, typeof(b) FROM t1;
--#
SELECT writefile('./file2.txt', 'A second test line');
--#
SELECT writefile('./file2.txt', NULL);
--#
SELECT writefile('./file2.txt', 'Another test');
--#
SELECT writefile(NULL, 'Another test');
--#
PRAGMA max_page_count = 100;
--#
INSERT INTO t1 VALUES(1, zeroblob(1024*900))
--#
INSERT INTO t1 VALUES(2, zeroblob(1024*900))
--#
DELETE FROM t1 WHERE a = 1
--#
DELETE FROM t1 WHERE a = 2
--#
BEGIN; INSERT INTO t1 VALUES(1, 2);
--#
INSERT INTO t1 VALUES(1, zeroblob(35*1024))
--#
INSERT INTO t1 VALUES(2, randomblob(35*1024));
--#
PRAGMA wal_checkpoint;
--#
INSERT INTO t1 VALUES(3, randomblob(128));
--#
BEGIN ; SELECT count(a) FROM t1
--#
INSERT INTO t1 VALUES(4, randomblob(128));
--#
SELECT count(b) FROM t1
--#
INSERT INTO t1 (x) VALUES(RANDOMBLOB(1048576));
--#
CREATE TEMP TABLE x(y);
--#
INSERT INTO t1 VALUES(a_string(3000));
--#
INSERT INTO t2 VALUES(2)
--#
ROLLBACK TO a;
--#
INSERT INTO t2 SELECT randomblob(100), randomblob(100) FROM t1;
--#
PRAGMA page_size=512; CREATE TABLE t1(x)
--#
INSERT INTO t1 VALUES(1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
SELECT sum(a) FROM t1;
--#
SELECT sum(a) FILTER( WHERE a<5 ) FROM t1;
--#
SELECT sum(a) FILTER( WHERE a>9 ),
         sum(a) FILTER( WHERE a>8 ),
         sum(a) FILTER( WHERE a>7 ),
         sum(a) FILTER( WHERE a>6 ),
         sum(a) FILTER( WHERE a>5 ),
         sum(a) FILTER( WHERE a>4 ),
         sum(a) FILTER( WHERE a>3 ),
         sum(a) FILTER( WHERE a>2 ),
         sum(a) FILTER( WHERE a>1 ),
         sum(a) FILTER( WHERE a>0 )
  FROM t1;
--#
SELECT max(a) FILTER (WHERE (a % 2)==0) FROM t1
--#
SELECT min(a) FILTER (WHERE a>4) FROM t1
--#
SELECT count(*) FILTER (WHERE a!=5) FROM t1
--#
SELECT min(a) FILTER (WHERE a>3) FROM t1 GROUP BY (a%2) ORDER BY 1;
--#
CREATE VIEW vv AS 
  SELECT sum(a) FILTER( WHERE a>9 ),
         sum(a) FILTER( WHERE a>8 ),
         sum(a) FILTER( WHERE a>7 ),
         sum(a) FILTER( WHERE a>6 ),
         sum(a) FILTER( WHERE a>5 ),
         sum(a) FILTER( WHERE a>4 ),
         sum(a) FILTER( WHERE a>3 ),
         sum(a) FILTER( WHERE a>2 ),
         sum(a) FILTER( WHERE a>1 ),
         sum(a) FILTER( WHERE a>0 )
  FROM t1;
--#
SELECT b, max(a) FILTER (WHERE b='x') FROM t1;
--#
INSERT INTO t2 VALUES(1, 2, 3);
--#
INSERT INTO t2 VALUES(1, 3, 4);
--#
INSERT INTO t2 VALUES(2, 5, 6);
--#
INSERT INTO t2 VALUES(2, 7, 8);
--#
SELECT a, c, max(b) FILTER (WHERE c='x') FROM t2 GROUP BY a;
--#
INSERT INTO t2 VALUES(1, 5, 'x');
--#
INSERT INTO t2 VALUES(1, 4, 'x');
--#
INSERT INTO t1 VALUES('a', 0, 5);
--#
INSERT INTO t1 VALUES('a', 1, 10);
--#
INSERT INTO t1 VALUES('a', 0, 15);
--#
INSERT INTO t1 VALUES('b', 0, 5);
--#
INSERT INTO t1 VALUES('b', 1, 1000);
--#
INSERT INTO t1 VALUES('c', 0, 1);
--#
INSERT INTO t1 VALUES('c', 1, 2);
--#
INSERT INTO t1 VALUES('c', 0, 3);
--#
SELECT avg(c) FILTER (WHERE b!=1) AS h FROM t1 GROUP BY a ORDER BY h;
--#
SELECT avg(c) FILTER (WHERE b!=1) AS h FROM t1 GROUP BY a ORDER BY (h+1.0);
--#
SELECT a, avg(c) FILTER (WHERE b!=1) AS h FROM t1 GROUP BY a ORDER BY avg(c);
--#
SELECT a, avg(c) FILTER (WHERE b!=1) FROM t1 GROUP BY a ORDER BY 2
--#
INSERT INTO t1 VALUES(1, 3);
--#
SELECT count(*) FILTER (WHERE b>2) FROM (SELECT * FROM t1)
--#
SELECT count(*) FILTER (WHERE b>2) OVER () FROM (SELECT * FROM t1)
--#
SELECT count(*) FILTER (WHERE b>2) OVER (ORDER BY b) FROM (SELECT * FROM t1)
--#
INSERT INTO t2 VALUES(1,1);
--#
SELECT (SELECT COUNT(a) FILTER(WHERE x) FROM t2) FROM t1;
--#
SELECT (SELECT COUNT(a+x) FROM t2) FROM t1;
--#
SELECT (SELECT COUNT(a) FROM t2) FROM t1;
--#
INSERT INTO t1 VALUES(321, 100000);
--#
INSERT INTO t1 VALUES(111, 110000);
--#
INSERT INTO t1 VALUES(444, 120000);
--#
INSERT INTO t1 VALUES(222, 130000);
--#
SELECT max(a), max(a) FILTER (WHERE b<12345), b FROM t1;
--#
CREATE TABLE t0(c0 INT);
--#
CREATE TABLE t1a(a INTEGER PRIMARY KEY, b TEXT);
--#
INSERT INTO t1a VALUES(1,'one'),(2,NULL),(3,'three');
--#
CREATE TABLE t1b(c INTEGER PRIMARY KEY, d TEXT);
--#
INSERT INTO t1b VALUES(4,'four'),(5,NULL),(6,'six');
--#
CREATE VIEW t1 AS SELECT a, b FROM t1a UNION ALL SELECT c, d FROM t1b;
--#
SELECT count()FILTER(WHERE b IS NULL) FROM t1;
--#
SELECT upper(a) FILTER (WHERE a=1) FROM t1
--#
SELECT sum(a) FILTER (WHERE 1 - max(a) OVER () > 0) FROM t1
--#
SELECT sum(a) FILTER (WHERE 1 - count(a)) FROM t1
--#
INSERT INTO t1 VALUES
   (1, 7), (2, 3), (3, 5), (4, 30), (5, 26), (6, 23), (7, 27),
   (8, 3), (9, 17), (10, 26), (11, 33), (12, 25), (13, NULL), (14, 47),
   (15, 36), (16, 13), (17, 45), (18, 31), (19, 11), (20, 36), (21, 37),
   (22, 21), (23, 22), (24, 14), (25, 16), (26, 3), (27, 7), (28, 29),
   (29, 50), (30, 38), (31, 3), (32, 36), (33, 12), (34, 4), (35, 46),
   (36, 3), (37, 48), (38, 23), (39, NULL), (40, 24), (41, 5), (42, 46),
   (43, 11), (44, NULL), (45, 18), (46, 25), (47, 15), (48, 18), (49, 23);
--#
SELECT sum(b) FROM t1
--#
SELECT sum(b) FILTER (WHERE a<10) FROM t1
--#
SELECT count(DISTINCT b) FROM t1
--#
SELECT count(DISTINCT b) FILTER (WHERE a!=19) FROM t1
--#
SELECT min(b) FILTER (WHERE a>19),
         min(b) FILTER (WHERE a>0),
         max(a+b) FILTER (WHERE a>19),
         max(b+a) FILTER (WHERE a BETWEEN 10 AND 40)
  FROM t1;
--#
SELECT min(b),
         min(b),
         max(a+b),
         max(b+a)
  FROM t1
  GROUP BY (a%10)
  ORDER BY 1, 2, 3, 4;
--#
SELECT min(b) FILTER (WHERE a>19),
         min(b) FILTER (WHERE a>0),
         max(a+b) FILTER (WHERE a>19),
         max(b+a) FILTER (WHERE a BETWEEN 10 AND 40)
  FROM t1
  GROUP BY (a%10)
  ORDER BY 1, 2, 3, 4;
--#
SELECT sum(a+b) FILTER (WHERE a=NULL) FROM t1
--#
SELECT (a%5) FROM t1 GROUP BY (a%5) 
  HAVING sum(b) FILTER (WHERE b<20) > 34
  ORDER BY 1
--#
SELECT (a%5), sum(b) FILTER (WHERE b<20) AS bbb
  FROM t1
  GROUP BY (a%5) HAVING sum(b) FILTER (WHERE b<20) >34
  ORDER BY 1
--#
SELECT (a%5), sum(b) FILTER (WHERE b<20) AS bbb
  FROM t1
  GROUP BY (a%5) HAVING sum(b) FILTER (WHERE b<20) >34
  ORDER BY 2
--#
SELECT (a%5), 
    sum(b) FILTER (WHERE b<20) AS bbb,
    count(distinct b) FILTER (WHERE b<20 OR a=13) AS ccc
  FROM t1 GROUP BY (a%5)
  ORDER BY 2
--#
SELECT 
    string_agg(CAST(b AS TEXT), '_') FILTER (WHERE b%2!=0),
    group_concat(CAST(b AS TEXT), '_') FILTER (WHERE b%2!=1),
    count(*) FILTER (WHERE b%2!=0),
    count(*) FILTER (WHERE b%2!=1)
  FROM t1;
--#
SELECT 
    a/5,
    sum(b) FILTER (WHERE a%5=0),
    sum(b) FILTER (WHERE a%5=1),
    sum(b) FILTER (WHERE a%5=2),
    sum(b) FILTER (WHERE a%5=3),
    sum(b) FILTER (WHERE a%5=4)
  FROM t1 GROUP BY (a/5) ORDER BY 1;
--#
SELECT 
    avg(b) FILTER (WHERE b>a),
    avg(b) FILTER (WHERE b<a)
  FROM t1 GROUP BY (a%2) ORDER BY 1,2;
--#
INSERT INTO t1 VALUES(5, 6, 7, 8);
--#
INSERT INTO t1 VALUES(9, 10, 11, 12);
--#
SELECT sum(a) FILTER (WHERE b<5),
           count() FILTER (WHERE d!=c) 
      FROM t1 GROUP BY c ORDER BY 1;
--#
PRAGMA foreign_keys=ON;
--#
CREATE TABLE "xx1"("xx2" TEXT PRIMARY KEY, "xx3" TEXT);
--#
INSERT INTO "xx1"("xx2","xx3") VALUES('abc','def');
--#
CREATE TABLE "xx4"("xx5" TEXT REFERENCES "xx1" ON DELETE CASCADE);
--#
INSERT INTO "xx4"("xx5") VALUES('abc');
--#
INSERT INTO "xx1"("xx2","xx3") VALUES('uvw','xyz');
--#
SELECT 1, "xx5" FROM "xx4";
--#
DELETE FROM "xx1";
--#
SELECT 2, "xx5" FROM "xx4";
--#
CREATE TABLE """1"("""2" TEXT PRIMARY KEY, """3" TEXT);
--#
INSERT INTO """1"("""2","""3") VALUES('abc','def');
--#
CREATE TABLE """4"("""5" TEXT REFERENCES """1" ON DELETE CASCADE);
--#
INSERT INTO """4"("""5") VALUES('abc');
--#
INSERT INTO """1"("""2","""3") VALUES('uvw','xyz');
--#
SELECT 1, """5" FROM """4";
--#
DELETE FROM """1";
--#
SELECT 2, """5" FROM """4";
--#
PRAGMA table_info="""1";
--#
CREATE TABLE t11(
    x INTEGER PRIMARY KEY, 
    parent REFERENCES t11 ON DELETE CASCADE
  );
--#
INSERT INTO t11 VALUES (1, NULL), (2, 1), (3, 2);
--#
CREATE TABLE Foo (
    Id INTEGER PRIMARY KEY, 
    ParentId INTEGER REFERENCES Foo(Id) ON DELETE CASCADE, C1
  );
--#
INSERT OR REPLACE INTO Foo(Id, ParentId, C1) VALUES (1, null, 'A');
--#
INSERT OR REPLACE INTO Foo(Id, ParentId, C1) VALUES (2, 1, 'A-2-1');
--#
INSERT OR REPLACE INTO Foo(Id, ParentId, C1) VALUES (3, 2, 'A-3-2');
--#
INSERT OR REPLACE INTO Foo(Id, ParentId, C1) VALUES (4, 3, 'A-4-3');
--#
CREATE TABLE p1(x, y);
--#
CREATE UNIQUE INDEX p1x ON p1(x) WHERE y<2;
--#
INSERT INTO p1 VALUES(1, 1);
--#
CREATE TABLE c1(a REFERENCES p1(x));
--#
CREATE UNIQUE INDEX p1x2 ON p1(x);
--#
INSERT INTO c1 VALUES(1);
--#
PRAGMA foreign_keys=OFF;
--#
CREATE TABLE t1(a,b,c,FOREIGN KEY(a,a,a,a,a,a,a,a,a,a,a,a,a,a) REFERENCES t0);
--#
PRAGMA foreign_key_check;
--#
CREATE TABLE t1(a,b,c AS(1),d, FOREIGN KEY(c,d,b,a,b,d,b,c) REFERENCES t0);
--#
CREATE TABLE sqlite_stat1 (tbl INTEGER PRIMARY KEY DESC, idx UNIQUE DEFAULT NULL) WITHOUT ROWID;
--#
CREATE TABLE sqlsim4(stat PRIMARY KEY);;
--#
CREATE TABLE t1(sqlsim7 REFERENCES sqlite_stat1 ON DELETE CASCADE);
--#
DROP table "sqlsim4";
--#
CREATE TABLE t1(a REFERENCES sqlite_stat1 ON DELETE CASCADE);
--#
CREATE TABLE t2(a TEXT PRIMARY KEY);
--#
CREATE TABLE sqlite_stat1(tbl INTEGER PRIMARY KEY DESC, idx UNIQUE DEFAULT NULL) WITHOUT ROWID;
--#
UPDATE sqlite_schema SET name='sqlite_autoindex_sqlite_stat1_1' WHERE name='sqlite_autoindex_sqlite_stat1_2';
--#
CREATE TABLE """1"("""2", """3" PRIMARY KEY);
--#
CREATE TABLE """4"("""5" REFERENCES """1" ON DELETE RESTRICT);
--#
INSERT OR REPLACE INTO t11 VALUES (2, 3);
--#
INSERT OR REPLACE INTO Foo(Id, ParentId, C1) VALUES (2, 3, 'A-2-3');
--#
CREATE TABLE t1(
      a INTEGER PRIMARY KEY,
      b INTEGER
           REFERENCES t1 ON DELETE CASCADE
           REFERENCES t2,
      c TEXT,
      FOREIGN KEY (b,c) REFERENCES t2(x,y) ON UPDATE CASCADE
    );
--#
CREATE TABLE t2(
      x INTEGER PRIMARY KEY,
      y TEXT
    );
--#
CREATE TABLE t3(
      a INTEGER REFERENCES t2,
      b INTEGER REFERENCES t1,
      FOREIGN KEY (a,b) REFERENCES t2(x,y)
    );
--#
CREATE TABLE t4(a integer primary key);
--#
CREATE TABLE t5(x references t4);
--#
CREATE TABLE t6(x references t4);
--#
CREATE TABLE t7(x references t4);
--#
CREATE TABLE t8(x references t4);
--#
CREATE TABLE t9(x references t4);
--#
CREATE TABLE t10(x references t4);
--#
DROP TABLE t7;
--#
DROP TABLE t9;
--#
DROP TABLE t8;
--#
DROP TABLE t6;
--#
CREATE TABLE t5(a PRIMARY KEY, b, c);
--#
CREATE TABLE t6(
      d REFERENCES t5,
      e REFERENCES t5(c)
    );
--#
PRAGMA foreign_key_list(t6);
--#
CREATE TABLE t7(d, e, f,
      FOREIGN KEY (d, e) REFERENCES t5(a, b)
    );
--#
PRAGMA foreign_key_list(t7);
--#
CREATE TABLE t8(d, e, f,
      FOREIGN KEY (d, e) REFERENCES t5 ON DELETE CASCADE ON UPDATE SET NULL
    );
--#
PRAGMA foreign_key_list(t8);
--#
CREATE TABLE t9(d, e, f,
      FOREIGN KEY (d, e) REFERENCES t5 ON DELETE CASCADE ON UPDATE SET DEFAULT
    );
--#
PRAGMA foreign_key_list(t9);
--#
INSERT OR REPLACE INTO t11 VALUES(2,3);
--#
CREATE TABLE t3(x PRIMARY KEY REFERENCES t3 ON DELETE SET NULL);
--#
INSERT INTO t3(x) VALUES(12345);
--#
PRAGMA foreign_keys = on
--#
PRAGMA foreign_key_check(t1)
--#
PRAGMA foreign_key_check(t2)
--#
PRAGMA foreign_key_check(t3)
--#
PRAGMA foreign_key_check(t4)
--#
PRAGMA foreign_key_check(t7)
--#
PRAGMA foreign_key_check(t8)
--#
PRAGMA count_changes = 1
--#
PRAGMA count_changes = 0
--#
CREATE TABLE i(i INTEGER PRIMARY KEY);
--#
CREATE TABLE j(j REFERENCES i);
--#
INSERT INTO i VALUES(35);
--#
INSERT INTO j VALUES('35.0');
--#
SELECT j, typeof(j) FROM j;
--#
CREATE TABLE i(i INT UNIQUE);
--#
CREATE TABLE j(j REFERENCES i(i));
--#
INSERT INTO i VALUES('35.0');
--#
SELECT i, typeof(i) FROM i;
--#
CREATE TABLE i(i TEXT COLLATE nocase PRIMARY KEY);
--#
CREATE TABLE j(j TEXT COLLATE binary REFERENCES i(i));
--#
INSERT INTO i VALUES('SQLite');
--#
INSERT INTO j VALUES('sqlite');
--#
CREATE TABLE i(i TEXT PRIMARY KEY);        -- Colseq is "BINARY"
--#
CREATE TABLE j(j TEXT COLLATE nocase REFERENCES i(i));
--#
INSERT INTO i VALUES('sqlite');
--#
DELETE FROM i WHERE i = 'SQLite';
--#
CREATE TABLE ab(a PRIMARY KEY, b);
--#
CREATE TABLE cd(
      c PRIMARY KEY REFERENCES ab ON UPDATE CASCADE ON DELETE CASCADE, 
      d
    );
--#
CREATE TABLE ef(
      e REFERENCES cd ON UPDATE CASCADE, 
      f, CHECK (e!=5)
    );
--#
INSERT INTO ab VALUES(1, 'b');
--#
INSERT INTO cd VALUES(1, 'd');
--#
INSERT INTO ef VALUES(1, 'e');
--#
SELECT * FROM ab
--#
SELECT * FROM ab; SELECT * FROM cd; SELECT * FROM ef
--#
CREATE TABLE t1(
      node PRIMARY KEY, 
      parent REFERENCES t1 ON DELETE CASCADE
    );
--#
CREATE TABLE t2(node PRIMARY KEY, parent);
--#
CREATE TRIGGER t2t AFTER DELETE ON t2 BEGIN
      DELETE FROM t2 WHERE parent = old.node;
    END;
--#
INSERT INTO t1 VALUES(3, 1);
--#
INSERT INTO t1 VALUES(4, 2);
--#
INSERT INTO t1 VALUES(5, 2);
--#
INSERT INTO t1 VALUES(6, 3);
--#
INSERT INTO t1 VALUES(7, 3);
--#
PRAGMA recursive_triggers = off
--#
DELETE FROM t1 WHERE node = 1;
--#
SELECT node FROM t1;
--#
DELETE FROM t2 WHERE node = 1;
--#
SELECT node FROM t2;
--#
PRAGMA recursive_triggers = on
--#
CREATE TABLE t2(a PRIMARY KEY, b REFERENCES t1(a));
--#
INSERT INTO t2 VALUES('key', 'hello');
--#
PRAGMA foreign_keys = off
--#
CREATE TABLE t1(a REFERENCES t2(c), b);
--#
CREATE TABLE t2(c UNIQUE, b);
--#
CREATE TABLE t2(c INTEGER PRIMARY KEY REFERENCES t1, b);
--#
INSERT INTO t1 VALUES(2, 3);
--#
UPDATE t2 SET c = 2
--#
CREATE TABLE t2(
      c INTEGER PRIMARY KEY,
      d INTEGER DEFAULT 1 REFERENCES t1 ON DELETE SET DEFAULT
    );
--#
UPDATE t2 SET d = 2;
--#
CREATE TABLE pp(a, b, c, PRIMARY KEY(b, c));
--#
CREATE TABLE cc(d DEFAULT 3, e DEFAULT 1, f DEFAULT 2,
        FOREIGN KEY(f, d) REFERENCES pp 
        ON UPDATE SET DEFAULT 
        ON DELETE SET NULL
    );
--#
INSERT INTO pp VALUES(1, 2, 3);
--#
INSERT INTO pp VALUES(4, 5, 6);
--#
INSERT INTO pp VALUES(7, 8, 9);
--#
INSERT INTO cc VALUES(6, 'A', 5);
--#
INSERT INTO cc VALUES(6, 'B', 5);
--#
INSERT INTO cc VALUES(9, 'A', 8);
--#
INSERT INTO cc VALUES(9, 'B', 8);
--#
UPDATE pp SET b = 1 WHERE a = 7;
--#
SELECT * FROM cc;
--#
DELETE FROM pp WHERE a = 4;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, rowid, _rowid_, oid);
--#
CREATE TABLE t2(c, d, FOREIGN KEY(c) REFERENCES t1(a) ON UPDATE CASCADE);
--#
INSERT INTO t1 VALUES(10, 100, 'abc', 'def', 'ghi');
--#
INSERT INTO t2 VALUES(10, 100);
--#
UPDATE t1 SET a = 15;
--#
CREATE TABLE t2(
      x REFERENCES t1 ON UPDATE RESTRICT DEFERRABLE INITIALLY DEFERRED 
    );
--#
CREATE TABLE t1(x COLLATE NOCASE PRIMARY KEY);
--#
CREATE TRIGGER tt1 AFTER DELETE ON t1 
      WHEN EXISTS ( SELECT 1 FROM t2 WHERE old.x = y )
    BEGIN
      INSERT INTO t1 VALUES(old.x);
    END;
--#
CREATE TABLE t2(y REFERENCES t1);
--#
INSERT INTO t1 VALUES('A');
--#
CREATE TABLE t2(y REFERENCES t1 ON DELETE RESTRICT);
--#
CREATE TABLE up(
      c00, c01, c02, c03, c04, c05, c06, c07, c08, c09,
      c10, c11, c12, c13, c14, c15, c16, c17, c18, c19,
      c20, c21, c22, c23, c24, c25, c26, c27, c28, c29,
      c30, c31, c32, c33, c34, c35, c36, c37, c38, c39,
      PRIMARY KEY(c34, c35)
    );
--#
CREATE TABLE down(
      c00, c01, c02, c03, c04, c05, c06, c07, c08, c09,
      c10, c11, c12, c13, c14, c15, c16, c17, c18, c19,
      c20, c21, c22, c23, c24, c25, c26, c27, c28, c29,
      c30, c31, c32, c33, c34, c35, c36, c37, c38, c39,
      FOREIGN KEY(c39, c38) REFERENCES up ON UPDATE CASCADE
    );
--#
INSERT INTO up(c34, c35) VALUES('yes', 'no');
--#
INSERT INTO down(c39, c38) VALUES('yes', 'no');
--#
UPDATE up SET c34 = 'possibly';
--#
SELECT c38, c39 FROM down;
--#
DELETE FROM down;
--#
DELETE FROM up WHERE c34 = 'possibly';
--#
SELECT c34, c35 FROM up;
--#
SELECT c39, c38 FROM down;
--#
CREATE TABLE pp(a UNIQUE, b, c, PRIMARY KEY(b, c));
--#
CREATE TABLE cc(d, e, f UNIQUE, FOREIGN KEY(d, e) REFERENCES pp);
--#
INSERT INTO cc VALUES(2, 3, 1);
--#
SELECT * FROM pp;
--#
REPLACE INTO pp(rowid, a, b, c) VALUES(1, 2, 2, 3);
--#
SELECT rowid, * FROM pp;
--#
REPLACE INTO pp(rowid, a, b, c) VALUES(2, 2, 2, 3);
--#
CREATE TABLE t1(a PRIMARY KEY);
--#
PRAGMA foreign_keys = off;
--#
ALTER TABLE t2 ADD COLUMN h DEFAULT 'text' REFERENCES t1;
--#
SELECT sql FROM sqlite_master WHERE name='t2';
--#
CREATE TABLE t1(a PRIMARY KEY, b REFERENCES t1);
--#
CREATE TABLE t2(a PRIMARY KEY, b REFERENCES t1, c REFERENCES t2);
--#
CREATE TABLE t3(a REFERENCES t1, b REFERENCES t2, c REFERENCES t1);
--#
ALTER TABLE t1 RENAME TO t4
--#
INSERT INTO t4 VALUES(1, NULL)
--#
INSERT INTO t3 VALUES(1, NULL, 1)
--#
CREATE TEMP TABLE t1(a PRIMARY KEY);
--#
CREATE TEMP TABLE t2(a, b);
--#
INSERT INTO temp.t2 VALUES(1,2);
--#
SELECT sql FROM temp.sqlite_master WHERE name='t2';
--#
CREATE TEMP TABLE t1(a PRIMARY KEY, b REFERENCES t1);
--#
CREATE TEMP TABLE t2(a PRIMARY KEY, b REFERENCES t1, c REFERENCES t2);
--#
CREATE TEMP TABLE t3(a REFERENCES t1, b REFERENCES t2, c REFERENCES t1);
--#
SELECT sql FROM sqlite_temp_master WHERE type = 'table'
--#
SELECT sql FROM temp.sqlite_master WHERE type = 'table'
--#
ATTACH ':memory:' AS aux;
--#
CREATE TABLE aux.t1(a PRIMARY KEY);
--#
CREATE TABLE aux.t2(a, b);
--#
INSERT INTO aux.t2(a,b) VALUES(1,2);
--#
SELECT sql FROM aux.sqlite_master WHERE name='t2';
--#
CREATE TABLE aux.t1(a PRIMARY KEY, b REFERENCES t1);
--#
CREATE TABLE aux.t2(a PRIMARY KEY, b REFERENCES t1, c REFERENCES t2);
--#
CREATE TABLE aux.t3(a REFERENCES t1, b REFERENCES t2, c REFERENCES t1);
--#
SELECT sql FROM aux.sqlite_master WHERE type = 'table'
--#
CREATE TABLE t1(a, b REFERENCES nosuchtable);
--#
INSERT INTO t1 VALUES('a', 1);
--#
CREATE TABLE t2(x REFERENCES t1);
--#
INSERT INTO t2 VALUES('x')
--#
CREATE TABLE pp(x, y, PRIMARY KEY(x, y));
--#
CREATE TABLE cc(a, b, FOREIGN KEY(a, b) REFERENCES pp(x, z));
--#
DROP TABLE cc
--#
CREATE TABLE cc(a, b, 
      FOREIGN KEY(a, b) REFERENCES pp DEFERRABLE INITIALLY DEFERRED
    );
--#
INSERT INTO pp VALUES('a', 'b');
--#
INSERT INTO cc VALUES('a', 'b');
--#
DROP TABLE pp;
--#
INSERT INTO pp VALUES(1, 'a', 'b');
--#
DROP TABLE cc;
--#
CREATE TABLE b1(a, b);
--#
CREATE TABLE b2(a, b REFERENCES b1);
--#
DROP TABLE b1;
--#
CREATE TABLE b3(a, b REFERENCES b2 DEFERRABLE INITIALLY DEFERRED);
--#
DROP TABLE b2;
--#
CREATE TABLE t1(x REFERENCES v);
--#
CREATE VIEW v AS SELECT * FROM t1;
--#
CREATE VIRTUAL TABLE v USING echo(t1)
--#
DROP TABLE v;
--#
CREATE TABLE pp(a PRIMARY KEY, b);
--#
CREATE TABLE cc(x, y REFERENCES pp DEFERRABLE INITIALLY DEFERRED);
--#
INSERT INTO pp VALUES(1, 'one');
--#
INSERT INTO pp VALUES(2, 'two');
--#
INSERT INTO cc VALUES('neung', 1);
--#
INSERT INTO cc VALUES('song', 2);
--#
INSERT INTO cc VALUES('see', 4);    -- Violates deferred constraint
--#
DELETE FROM cc WHERE x = 'see'
--#
DELETE FROM pp WHERE a = 2;
--#
INSERT INTO self VALUES(13, 13)
--#
UPDATE self SET a = 14, b = 14
--#
DELETE FROM self
--#
CREATE TABLE one(a, b, c, UNIQUE(b, c));
--#
CREATE TABLE two(d, e, f, FOREIGN KEY(e, f) REFERENCES one(b, c));
--#
INSERT INTO one VALUES(1, 2, 3);
--#
INSERT INTO one VALUES(2, 3, 4);
--#
INSERT INTO one VALUES(3, 4, 5);
--#
INSERT INTO two VALUES(1, 2, 3);
--#
INSERT INTO two VALUES(2, 3, 4);
--#
INSERT INTO two VALUES(3, 4, 5);
--#
SELECT * FROM one
--#
SELECT * FROM two
--#
CREATE TABLE three(
      g, h, i, 
      FOREIGN KEY(h, i) REFERENCES one(b, c) DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE high("a'b!" PRIMARY KEY, b);
--#
CREATE TABLE low(
      c, 
      "d&6" REFERENCES high ON UPDATE CASCADE ON DELETE CASCADE
    );
--#
INSERT INTO high VALUES('a', 'b');
--#
INSERT INTO low VALUES('b', 'a');
--#
UPDATE high SET "a'b!" = 'c'
--#
SELECT * FROM high ; SELECT * FROM low
--#
DELETE FROM high
--#
CREATE TABLE long(a, b PRIMARY KEY, c);
--#
CREATE TABLE short(d, e, f REFERENCES long);
--#
CREATE TABLE mid(g, h, i REFERENCES long DEFERRABLE INITIALLY DEFERRED);
--#
INSERT INTO long VALUES(1, 2, 3)
--#
INSERT INTO short VALUES(1, 3, 2)
--#
INSERT INTO mid VALUES(1, 3, 2)
--#
CREATE TABLE nought(a, b PRIMARY KEY, c);
--#
CREATE TABLE cross(d, e, f,
        FOREIGN KEY(e) REFERENCES nought(b) ON UPDATE CASCADE
      );
--#
INSERT INTO nought VALUES(2, 1, 2)
--#
INSERT INTO cross VALUES(0, 1, 0)
--#
UPDATE nought SET b = 5
--#
SELECT * FROM cross
--#
CREATE TABLE one(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE two(b, c REFERENCES one);
--#
INSERT INTO one VALUES(101, 102);
--#
INSERT INTO two VALUES(100, 101);
--#
INSERT INTO short VALUES(1, 3, NULL)
--#
SELECT * FROM short
--#
CREATE TABLE main(id INTEGER PRIMARY KEY);
--#
CREATE TABLE sub(id INT REFERENCES main(id));
--#
INSERT INTO main VALUES(1);
--#
INSERT INTO main VALUES(2);
--#
INSERT INTO sub VALUES(2);
--#
CREATE TABLE cc(c PRIMARY KEY, d REFERENCES pp);
--#
SELECT * FROM cc
--#
INSERT INTO cc VALUES(1, 2);
--#
COMMIT ; SELECT * FROM cc
--#
DELETE FROM cc ; DELETE FROM pp
--#
SELECT * FROM pp
--#
INSERT INTO pp VALUES(3, 'three');
--#
COMMIT ; SELECT * FROM pp
--#
INSERT INTO cc VALUES(2, 2);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, UNIQUE(b, c));
--#
CREATE TABLE t2(e REFERENCES t1, f);
--#
CREATE TABLE t3(g, h, i, FOREIGN KEY (h, i) REFERENCES t1(b, c));
--#
INSERT INTO t2 VALUES(NULL, 3)
--#
UPDATE t2 SET e = 1 WHERE e IS NULL
--#
UPDATE t2 SET e = NULL WHERE f = 3
--#
UPDATE t2 SET e = NULL
--#
UPDATE t1 SET a = 10;
--#
INSERT INTO t3 VALUES(1, NULL, NULL);
--#
INSERT INTO t3 VALUES(1, 2, NULL);
--#
INSERT INTO t3 VALUES(1, NULL, 3);
--#
INSERT INTO t1 VALUES(1, 1, 4);
--#
INSERT INTO t3 VALUES(3, 1, 4);
--#
UPDATE t1 SET a = 10
--#
CREATE TABLE t2(e REFERENCES t1 ON UPDATE CASCADE ON DELETE CASCADE, f);
--#
CREATE TABLE t3(g, h, i, 
        FOREIGN KEY (h, i) 
        REFERENCES t1(b, c) ON UPDATE CASCADE ON DELETE CASCADE
    );
--#
INSERT INTO t2 VALUES(1, 'one');
--#
INSERT INTO t2 VALUES(4, 'four');
--#
UPDATE t1 SET a = 2 WHERE a = 1;
--#
DELETE FROM t1 WHERE a = 4;
--#
INSERT INTO t3 VALUES('hello', 2, 3);
--#
UPDATE t1 SET c = 2;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, UNIQUE(c, b));
--#
CREATE TABLE t2(e REFERENCES t1 ON UPDATE SET NULL ON DELETE SET NULL, f);
--#
CREATE TABLE t3(g, h, i, 
        FOREIGN KEY (h, i) 
        REFERENCES t1(b, c) ON UPDATE SET NULL ON DELETE SET NULL
    );
--#
UPDATE t3 SET h = 2, i = 2;
--#
CREATE TABLE tdd08(a INTEGER PRIMARY KEY, b);
--#
CREATE UNIQUE INDEX idd08 ON tdd08(a,b);
--#
INSERT INTO tdd08 VALUES(200,300);
--#
CREATE TABLE tdd08_b(w,x,y, FOREIGN KEY(x,y) REFERENCES tdd08(a,b));
--#
INSERT INTO tdd08_b VALUES(100,200,300);
--#
SELECT * FROM tdd08;
--#
CREATE TABLE tce71(a INTEGER PRIMARY KEY, b);
--#
CREATE UNIQUE INDEX ice71 ON tce71(a,b);
--#
INSERT INTO tce71 VALUES(100,200);
--#
CREATE TABLE tce72(w, x, y, FOREIGN KEY(x,y) REFERENCES tce71(a,b));
--#
INSERT INTO tce72 VALUES(300,100,200);
--#
UPDATE tce71 set b = 200 where a = 100;
--#
SELECT * FROM tce71, tce72;
--#
CREATE TABLE tce73(a INTEGER PRIMARY KEY, b, UNIQUE(a,b));
--#
INSERT INTO tce73 VALUES(100,200);
--#
CREATE TABLE tce74(w, x, y, FOREIGN KEY(x,y) REFERENCES tce73(a,b));
--#
INSERT INTO tce74 VALUES(300,100,200);
--#
UPDATE tce73 set b = 200 where a = 100;
--#
SELECT * FROM tce73, tce74;
--#
DELETE FROM i
--#
INSERT INTO j VALUES('sqlite')
--#
DELETE FROM i WHERE i = 'sqlite'
--#
UPDATE ab SET a = 5
--#
DELETE FROM ab
--#
UPDATE t2 SET c = 3
--#
UPDATE t1 SET a = 3
--#
UPDATE t2 SET rowid = 3
--#
INSERT INTO c DEFAULT VALUES
--#
CREATE TABLE t2(c, d, FOREIGN KEY(rowid) REFERENCES t1(a));
--#
CREATE TABLE t2(rowid, d, FOREIGN KEY(rowid) REFERENCES t1(a));
--#
CREATE TABLE t2(c, d, FOREIGN KEY(c) REFERENCES t1(rowid));
--#
INSERT INTO t1(rowid, a, b) VALUES(1, 1, 1);
--#
CREATE TABLE t1(rowid PRIMARY KEY, b);
--#
INSERT INTO t1(rowid, b) VALUES(1, 1);
--#
INSERT INTO down(c39, c38) VALUES('yes', 'no')
--#
DELETE FROM up WHERE c34 = 'yes'
--#
ALTER TABLE t2 ADD COLUMN c REFERENCES t1
--#
ALTER TABLE t2 ADD COLUMN d DEFAULT NULL REFERENCES t1
--#
ALTER TABLE t2 ADD COLUMN e REFERENCES t1 DEFAULT NULL
--#
ALTER TABLE t2 ADD COLUMN f REFERENCES t1 DEFAULT 'text'
--#
ALTER TABLE t2 ADD COLUMN g DEFAULT CURRENT_TIME REFERENCES t1
--#
INSERT INTO t3 VALUES(1, 2, 3)
--#
UPDATE t4 SET b = 5
--#
UPDATE t4 SET b = 1
--#
INSERT INTO cc VALUES(1, 2)
--#
UPDATE self SET b = 15
--#
UPDATE self SET a = 15
--#
UPDATE self SET a = 15, b = 16
--#
UPDATE self SET a = 17, b = 17
--#
INSERT INTO self VALUES(20, 21)
--#
INSERT INTO one VALUES(0, 0, 0);
--#
UPDATE two SET e=e+1, f=f+1;
--#
UPDATE short SET f = 2 WHERE f IS NULL
--#
INSERT INTO t2 VALUES(1, 2)
--#
UPDATE t2 SET e = 5 WHERE e IS NULL
--#
UPDATE t1 SET a = NULL
--#
INSERT INTO t3 VALUES(3, 1, 4)
--#
UPDATE t1 SET b = 10
--#
UPDATE t3 SET h = 'hello' WHERE i = 3
--#
DELETE FROM tdd08;
--#
INSERT INTO tdd08_b VALUES(400,500,300);
--#
UPDATE tdd08_b SET x=x+1;
--#
UPDATE tdd08 SET a=a+1;
--#
UPDATE tce71 set b = 201 where a = 100;
--#
UPDATE tce71 set a = 101 where a = 100;
--#
UPDATE tce73 set b = 201 where a = 100;
--#
UPDATE tce73 set a = 101 where a = 100;
--#
PRAGMA foreign_keys=1;
--#
CREATE TABLE t(y REFERENCES t0(x)ON DELETE SET DEFAULT);
--#
CREATE TABLE t0(y REFERENCES t1 ON DELETE SET NULL);
--#
REPLACE INTO t1 SELECT(0);CREATE TABLE t2(x);CREATE TABLE t3;
--#
CREATE TABLE t3(a, b, c, d, 
    UNIQUE(a, b),
    FOREIGN KEY(c, d) REFERENCES t3(a, b)
  );
--#
INSERT INTO t3 VALUES(1, 2, 1, 2);
--#
CREATE TABLE t4(a UNIQUE, b REFERENCES t4(a));
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY, b REFERENCES t5(a));
--#
INSERT INTO t5 VALUES(NULL, 1);
--#
CREATE TABLE t6(a INTEGER PRIMARY KEY, b, c, d,
    FOREIGN KEY(c, d) REFERENCES t6(a, b)
  );
--#
CREATE UNIQUE INDEX t6i ON t6(b, a);
--#
INSERT INTO t6 VALUES(NULL, 'a', 1, 'a');
--#
INSERT INTO t6 VALUES(2, 'a', 2, 'a');
--#
INSERT INTO t6 VALUES(5, 'a', 2, 'a');
--#
INSERT INTO t6 VALUES(100, 'one', 100, 'one');
--#
DELETE FROM t6 WHERE a = 100;
--#
UPDATE t6 SET c = 1, d = 'a' WHERE a = 100;
--#
CREATE TABLE t7(a, b, c, d INTEGER PRIMARY KEY,
    FOREIGN KEY(c, d) REFERENCES t7(a, b)
  );
--#
CREATE UNIQUE INDEX t7i ON t7(a, b);
--#
INSERT INTO t7 VALUES('x', 1, 'x', NULL)
--#
INSERT INTO t7 VALUES('x', 2, 'x', 2)
--#
CREATE TABLE t8(a, b, c, d, e, FOREIGN KEY(c, d) REFERENCES t8(a, b));
--#
CREATE UNIQUE INDEX t8i1 ON t8(a, b);
--#
CREATE UNIQUE INDEX t8i2 ON t8(c);
--#
INSERT INTO t8 VALUES(1, 1, 1, 1, 1);
--#
UPDATE t8 SET d = 1;
--#
UPDATE t8 SET e = 2;
--#
INSERT INTO t3 VALUES(NULL, 2, 5, 2);
--#
INSERT INTO t3 VALUES(NULL, 3, 5, 2);
--#
INSERT INTO t4 VALUES(NULL, 1);
--#
INSERT INTO t5 VALUES(NULL, 3);
--#
INSERT INTO t6 VALUES(NULL, 'a', 65, 'a');
--#
INSERT INTO t7 VALUES('x', 450, 'x', NULL);
--#
INSERT INTO t7 VALUES('x', 450, 'x', 451);
--#
UPDATE t8 SET d = 2;
--#
CREATE TABLE TestTable (
    id INTEGER PRIMARY KEY,
    name text,
    source_id integer not null,
    parent_id integer,

    foreign key(source_id, parent_id) references TestTable(source_id, id)
  );
--#
CREATE UNIQUE INDEX testindex on TestTable(source_id, id);
--#
INSERT INTO TestTable VALUES (1, 'parent', 1, null);
--#
INSERT INTO TestTable VALUES (2, 'child', 1, 1);
--#
UPDATE TestTable SET parent_id=1000 where id=2;
--#
INSERT INTO t1 VALUES(101);
--#
CREATE TABLE t2(y INTEGER REFERENCES t1 (x));
--#
INSERT INTO t2 VALUES(100);
--#
INSERT INTO t2 VALUES(101);
--#
SELECT 1, x FROM t1;
--#
SELECT 2, y FROM t2;
--#
CREATE TABLE t2(y INTEGER PRIMARY KEY REFERENCES t1 (x) ON UPDATE SET NULL);
--#
DELETE FROM t1 WHERE x=100;
--#
CREATE TABLE t2(c REFERENCES t1 DEFERRABLE INITIALLY DEFERRED, d);
--#
INSERT INTO t2 VALUES(1,3);
--#
PRAGMA foreign_key_list(c5);
--#
CREATE TABLE k1(x REFERENCES s1);
--#
PRAGMA foreign_key_check(k1);
--#
INSERT INTO k1 VALUES(NULL);
--#
INSERT INTO k1 VALUES(1);
--#
CREATE TABLE k2(x, y, FOREIGN KEY(x, y) REFERENCES s1(a, b));
--#
PRAGMA foreign_key_check(k2);
--#
INSERT INTO k2 VALUES(NULL, 'five');
--#
INSERT INTO k2 VALUES('one', NULL);
--#
INSERT INTO k2 VALUES('six', 'seven');
--#
CREATE TABLE p30 (id INTEGER PRIMARY KEY);
--#
CREATE TABLE IF NOT EXISTS c30 (
      line INTEGER, 
      master REFERENCES p30(id), 
      PRIMARY KEY(master)
  ) WITHOUT ROWID;
--#
INSERT INTO p30 (id) VALUES (1);
--#
INSERT INTO c30 (master, line)  VALUES (1, 999);
--#
INSERT INTO c30 VALUES(45, 45);
--#
CREATE TABLE tt(y);
--#
CREATE TABLE c11(x REFERENCES tt(y));
--#
ATTACH ':memory:' as aux;
--#
CREATE TABLE aux.t1(a INTEGER PRIMARY KEY, b TEXT REFERENCES t2);
--#
CREATE TABLE main.t2(x TEXT PRIMARY KEY, y INT);
--#
INSERT INTO main.t2 VALUES('abc',11),('def',22),('xyz',99);
--#
INSERT INTO aux.t1 VALUES(5,'abc'),(7,'xyz'),(9,'oops');
--#
PRAGMA foreign_key_check=t1;
--#
CREATE TABLE aux.t2(x TEXT PRIMARY KEY, y INT);
--#
INSERT INTO aux.t2 VALUES('abc',11),('def',22),('xyz',99);
--#
SELECT *, 'x' FROM pragma_foreign_key_check('t1');
--#
SELECT *, 'x' FROM pragma_foreign_key_check('t1','aux');
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT REFERENCES t2);
--#
CREATE TABLE t2(x TEXT PRIMARY KEY, y INT);
--#
CREATE TABLE t3(w TEXT, z INT REFERENCES t1);
--#
INSERT INTO t2 VALUES('abc',11),('def',22),('xyz',99);
--#
INSERT INTO t1 VALUES(5,'abc'),(7,'xyz'),(9,'oops');
--#
INSERT INTO t3 VALUES(11,7),(22,19);
--#
SELECT x.*, '|'
      FROM sqlite_schema, pragma_foreign_key_check(name) AS x
      WHERE type='table'
      ORDER BY x."table";
--#
SELECT *, '|'
      FROM pragma_foreign_key_check AS x
      ORDER BY x."table";
--#
SELECT *, 'x' FROM pragma_foreign_key_check('t1','main');
--#
PRAGMA temp.foreign_key_check(c2);
--#
CREATE TABLE p1(a INTEGER PRIMARY KEY); INSERT INTO p1 VALUES(88),(89);
--#
CREATE TABLE p2(a INT PRIMARY KEY); INSERT INTO p2 VALUES(77),(78);
--#
CREATE TABLE p3(a TEXT PRIMARY KEY);
--#
INSERT INTO p3 VALUES(66),(67),('alpha'),('BRAVO');
--#
CREATE TABLE p4(a TEXT PRIMARY KEY COLLATE nocase);
--#
INSERT INTO p4 VALUES('alpha'),('BRAVO'),('55'),('Delta'),('ECHO');
--#
CREATE TABLE p5(a INTEGER PRIMARY KEY, b, c, UNIQUE(b,c));
--#
INSERT INTO p5 VALUES(1,'Alpha','abc'),(2,'beta','def');
--#
CREATE TABLE p6(a INTEGER PRIMARY KEY, b TEXT COLLATE nocase,
                    c TEXT COLLATE rtrim, UNIQUE(b,c));
--#
INSERT INTO p6 VALUES(1,'Alpha','abc '),(2,'bETA','def    ');
--#
CREATE TABLE c1(x INTEGER PRIMARY KEY references p1);
--#
CREATE TABLE c2(x INTEGER PRIMARY KEY references p2);
--#
CREATE TABLE c3(x INTEGER PRIMARY KEY references p3);
--#
CREATE TABLE c4(x INTEGER PRIMARY KEY references p4);
--#
CREATE TABLE c5(x INT references p1);
--#
CREATE TABLE c6(x INT references p2);
--#
CREATE TABLE c7(x INT references p3);
--#
CREATE TABLE c8(x INT references p4);
--#
CREATE TABLE c9(x TEXT UNIQUE references p1);
--#
CREATE TABLE c10(x TEXT UNIQUE references p2);
--#
CREATE TABLE c11(x TEXT UNIQUE references p3);
--#
CREATE TABLE c12(x TEXT UNIQUE references p4);
--#
CREATE TABLE c13(x TEXT COLLATE nocase references p3);
--#
CREATE TABLE c14(x TEXT COLLATE nocase references p4);
--#
CREATE TABLE c15(x, y, FOREIGN KEY(x,y) REFERENCES p5(b,c));
--#
CREATE TABLE c16(x, y, FOREIGN KEY(x,y) REFERENCES p5(c,b));
--#
CREATE TABLE c17(x, y, FOREIGN KEY(x,y) REFERENCES p6(b,c));
--#
CREATE TABLE c18(x, y, FOREIGN KEY(x,y) REFERENCES p6(c,b));
--#
CREATE TABLE c19(x TEXT COLLATE nocase, y TEXT COLLATE rtrim,
                     FOREIGN KEY(x,y) REFERENCES p5(b,c));
--#
CREATE TABLE c20(x TEXT COLLATE nocase, y TEXT COLLATE rtrim,
                     FOREIGN KEY(x,y) REFERENCES p5(c,b));
--#
CREATE TABLE c21(x TEXT COLLATE nocase, y TEXT COLLATE rtrim,
                     FOREIGN KEY(x,y) REFERENCES p6(b,c));
--#
CREATE TABLE c22(x TEXT COLLATE nocase, y TEXT COLLATE rtrim,
                     FOREIGN KEY(x,y) REFERENCES p6(c,b));
--#
INSERT INTO c1 VALUES(90),(87),(88);
--#
PRAGMA main.foreign_key_check;
--#
PRAGMA temp.foreign_key_check;
--#
PRAGMA foreign_key_check(c1);
--#
PRAGMA foreign_key_check(c2);
--#
PRAGMA main.foreign_key_check(c2);
--#
INSERT INTO c5 SELECT x FROM c1;
--#
PRAGMA foreign_key_check(c5);
--#
INSERT INTO c9 SELECT x FROM c5;
--#
DELETE FROM c5;
--#
PRAGMA foreign_key_check(c9);
--#
DELETE FROM c9;
--#
INSERT INTO c2 VALUES(79),(77),(76);
--#
INSERT INTO c6 SELECT x FROM c2;
--#
PRAGMA foreign_key_check(c6);
--#
INSERT INTO c10 SELECT x FROM c6;
--#
DELETE FROM c6;
--#
PRAGMA foreign_key_check(c10);
--#
DELETE FROM c10;
--#
INSERT INTO c3 VALUES(68),(67),(65);
--#
PRAGMA foreign_key_check(c3);
--#
INSERT INTO c7 SELECT x FROM c3;
--#
INSERT INTO c7 VALUES('Alpha'),('alpha'),('foxtrot');
--#
PRAGMA foreign_key_check(c7);
--#
INSERT INTO c11 SELECT x FROM c7;
--#
DELETE FROM c7;
--#
PRAGMA foreign_key_check(c11);
--#
DELETE FROM c11;
--#
INSERT INTO c4 VALUES(54),(55),(56);
--#
PRAGMA foreign_key_check(c4);
--#
INSERT INTO c8 SELECT x FROM c4;
--#
INSERT INTO c8 VALUES('Alpha'),('ALPHA'),('foxtrot');
--#
DELETE FROM c4;
--#
PRAGMA foreign_key_check(c8);
--#
INSERT INTO c12 SELECT x FROM c8;
--#
DELETE FROM c8;
--#
PRAGMA foreign_key_check(c12);
--#
INSERT OR IGNORE INTO c13 SELECT * FROM c12;
--#
INSERT OR IGNORE INTO C14 SELECT * FROM c12;
--#
DELETE FROM c12;
--#
PRAGMA foreign_key_check(c14);
--#
PRAGMA foreign_key_check(c13);
--#
DELETE FROM c13;
--#
DELETE FROM c14;
--#
INSERT INTO c19 VALUES('alpha','abc');
--#
PRAGMA foreign_key_check(c19);
--#
DELETE FROM c19;
--#
INSERT INTO c19 VALUES('Alpha','abc');
--#
INSERT INTO c20 VALUES('Alpha','abc');
--#
PRAGMA foreign_key_check(c20);
--#
DELETE FROM c20;
--#
INSERT INTO c20 VALUES('abc','Alpha');
--#
INSERT INTO c21 VALUES('alpha','abc    ');
--#
PRAGMA foreign_key_check(c21);
--#
DELETE FROM c21;
--#
INSERT INTO c22 VALUES('Alpha','abc');
--#
PRAGMA foreign_key_check(c22);
--#
DELETE FROM c22;
--#
INSERT INTO c22 VALUES('abc  ','ALPHA');
--#
PRAGMA defer_foreign_keys;
--#
CREATE TABLE t2(y INTEGER PRIMARY KEY,
          z INTEGER REFERENCES t1(x) DEFERRABLE INITIALLY DEFERRED);
--#
CREATE INDEX t2z ON t2(z);
--#
CREATE TABLE t3(u INTEGER PRIMARY KEY, v INTEGER REFERENCES t1(x));
--#
CREATE INDEX t3v ON t3(v);
--#
INSERT INTO t1 VALUES(1),(2),(3),(4),(5);
--#
INSERT INTO t2 VALUES(1,1),(2,2);
--#
INSERT INTO t3 VALUES(3,3),(4,4);
--#
PRAGMA defer_foreign_keys=ON;
--#
CREATE TABLE p1(a PRIMARY KEY);
--#
INSERT INTO p1 VALUES('one'), ('two');
--#
INSERT INTO c1 VALUES('two'), ('one');
--#
PRAGMA defer_foreign_keys = 1;
--#
DROP TABLE p1;
--#
PRAGMA vdbe_trace = 0;
--#
DROP TABLE c1;
--#
INSERT INTO c1 VALUES('three');
--#
CREATE TABLE p2(a PRIMARY KEY, b);
--#
CREATE TABLE c2(x, y REFERENCES p2 ON DELETE RESTRICT ON UPDATE RESTRICT);
--#
INSERT INTO p2 VALUES(1, 'one');
--#
INSERT INTO p2 VALUES(2, 'two');
--#
INSERT INTO c2 VALUES('i', 1);
--#
UPDATE p2 SET a=a-1;
--#
CREATE TRIGGER p2t AFTER DELETE ON p2 BEGIN
    INSERT INTO p2 VALUES(old.a, 'deleted!');
  END;
--#
DELETE FROM p2 WHERE a=1;
--#
SELECT * FROM p2;
--#
CREATE TABLE p1(a INTEGER PRIMARY KEY, b UNIQUE);
--#
CREATE TABLE c1(x REFERENCES p1(b));
--#
INSERT INTO p1 VALUES(1, 'one'), (2, 'two'), (3, 'three');
--#
INSERT INTO c1 VALUES('two');
--#
DELETE FROM p1 WHERE a=2;
--#
CREATE TABLE p1(a INTEGER PRIMARY KEY, b);
--#
CREATE TABLE c1(x REFERENCES p1 DEFERRABLE INITIALLY DEFERRED);
--#
INSERT INTO c1 VALUES(123);
--#
INSERT INTO p1 VALUES(123, 'one two three');
--#
INSERT INTO sqlite_schema 
      VALUES('table', 't1', 't1', 2, 'CREATE TABLE t1(x INTEGER PRIMARY KEY)');
--#
CREATE TABLE t2(
        y INTEGER PRIMARY KEY,
        z INTEGER REFERENCES t1(x) DEFERRABLE INITIALLY DEFERRED
    );
--#
INSERT INTO t2 VALUES(1,0),(2,1);
--#
CREATE VIRTUAL TABLE t3 USING fts5(a, b, content='', tokendata=1);
--#
INSERT INTO t3 VALUES(3,3);
--#
DELETE FROM t1 WHERE x=1;
--#
DELETE FROM t1 WHERE x=3;
--#
DELETE FROM t2 WHERE y=1;
--#
DELETE FROM t1 WHERE x=2;
--#
DELETE FROM t1 WHERE x=3
--#
CREATE TABLE s1(a PRIMARY KEY, b);
--#
CREATE TABLE par(a, b REFERENCES s1, c UNIQUE, PRIMARY KEY(a));
--#
CREATE TABLE c1(a, b REFERENCES par);
--#
CREATE TABLE c2(a, b REFERENCES par);
--#
CREATE TABLE c3(a, b REFERENCES par(c));
--#
CREATE TABLE pX(x PRIMARY KEY);
--#
CREATE TABLE cX(a INTEGER PRIMARY KEY, b REFERENCES pX);
--#
CREATE TABLE p4 (id INTEGER NOT NULL PRIMARY KEY);
--#
INSERT INTO p4 VALUES(1), (2), (3);
--#
CREATE TABLE c4(x INTEGER REFERENCES p4(id) DEFERRABLE INITIALLY DEFERRED);
--#
CREATE INDEX c4_x ON c4(x);
--#
INSERT INTO c4 VALUES(1), (2), (3);
--#
INSERT INTO p4(id) VALUES(4);
--#
PRAGMA foreign_keys = true;
--#
CREATE TABLE parent(
    p PRIMARY KEY
  );
--#
CREATE TABLE child(
    c UNIQUE REFERENCES parent(p)
  );
--#
INSERT INTO cX VALUES(11, zeroblob(40));
--#
INSERT OR FAIL INTO child VALUES(123), (123);
--#
INSERT INTO parent VALUES(123);
--#
CREATE TABLE p1(a PRIMARY KEY, b) WITHOUT ROWID;
--#
INSERT INTO p1 VALUES(1, 'one');
--#
INSERT INTO p1 VALUES(2, 'two');
--#
INSERT INTO c1 VALUES(2);
--#
CREATE TABLE c2(
    x PRIMARY KEY,
    y REFERENCES p2 DEFERRABLE INITIALLY DEFERRED
  ) WITHOUT ROWID;
--#
CREATE TABLE p3(a PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE TABLE c3(x REFERENCES p3);
--#
INSERT INTO p3 VALUES(1, 'one');
--#
INSERT INTO p3 VALUES(2, 'two');
--#
INSERT INTO c3 VALUES(1);
--#
INSERT INTO c3 VALUES(2);
--#
CREATE TRIGGER p3d AFTER DELETE ON p3 WHEN old.a=1 BEGIN
    INSERT OR REPLACE INTO p3 VALUES(2, 'three');
  END;
--#
CREATE TABLE t2(
    a PRIMARY KEY, b, c, d, e,
      FOREIGN KEY(b, c) REFERENCES t2(d, e)
  ) WITHOUT ROWID;
--#
CREATE UNIQUE INDEX idx ON t2(d, e);
--#
INSERT INTO t2 VALUES(1, 'one', 'one', 'one', 'one'); -- row is parent of self
--#
INSERT INTO t2 VALUES(2, 'one', 'one', 'one', NULL);  -- parent is row 1
--#
CREATE TABLE t1 (
      c1 PRIMARY KEY,
      c2 NUMERIC,
      FOREIGN KEY(c1) REFERENCES t1(c2)
      ) WITHOUT ROWID ;
--#
CREATE INDEX t1c1 ON t1(c1);
--#
CREATE UNIQUE INDEX t1c1unique ON t1(c2);
--#
INSERT OR REPLACE INTO t1 VALUES(20000, 20000);
--#
CREATE TABLE parent(
    p TEXT PRIMARY KEY
  );
--#
CREATE TABLE child(
    c INTEGER UNIQUE, 
    FOREIGN KEY(c) REFERENCES parent(p) DEFERRABLE INITIALLY DEFERRED
  );
--#
INSERT INTO child VALUES(123);
--#
INSERT INTO parent VALUES('123');
--#
INSERT INTO parent VALUES(1200);
--#
INSERT INTO child VALUES(456);
--#
UPDATE parent SET p = '456' WHERE p=1200;
--#
CREATE TABLE c1(b);
--#
CREATE TABLE aux.p1(a INTEGER PRIMARY KEY);
--#
CREATE TABLE aux.c1(b REFERENCES p1(a) ON DELETE RESTRICT);
--#
INSERT INTO aux.p1 VALUES(123);
--#
DELETE FROM aux.p1 WHERE a=123;
--#
DELETE FROM p1 WHERE a=1;
--#
INSERT OR REPLACE INTO p1 VALUES(2, 'two');
--#
INSERT INTO c2 VALUES(13, 13);
--#
INSERT OR REPLACE INTO c2 VALUES(13, 13);
--#
DELETE FROM p3 WHERE a=1
--#
DELETE FROM t2 WHERE a=1;
--#
INSERT OR REPLACE INTO t1 VALUES(10000, 20000);
--#
CREATE TABLE x1(a INTEGER PRIMARY KEY, b, c, d);
--#
CREATE TABLE x2(a INTEGER PRIMARY KEY, b, c, d);
--#
DELETE FROM p1 WHERE one = 'a';
--#
CREATE TABLE tbl(a PRIMARY KEY, b, c);
--#
CREATE TABLE log(a, b, c);
--#
INSERT INTO "tbl" VALUES(1,2,3);
--#
CREATE TRIGGER the_trigger BEFORE DELETE ON tbl BEGIN 
    INSERT INTO log VALUES(1, 2,3);
  END;
--#
DELETE FROM tbl WHERE a=1;
--#
BEGIN IMMEDIATE;
--#
SELECT * FROM x2;
--#
CREATE TABLE t1(x0,x1,x2,x3,x4,x5,x6,x7,x8,x9);
--#
INSERT INTO t1 VALUES(0,0,0,0,0,0,0,0,0,0);
--#
UPDATE t1 SET x0=1, x1=1, x2=1, x3=1, x4=1, x5=1, x6=1, x7=1, x8=1, x9=1
--#
UPDATE t1 SET x0=2, x1=2, x2=2, x3=2, x4=2, x5=2, x6=2, x7=2, x8=2, x9=2
--#
WITH RECURSIVE
       /* Number of random floating-point values to try.
       ** On a circa 2016 x64 linux box, this test runs at
       ** about 80000 cases per second  -------------------vvvvvv */
    c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100000),
    fp(y) AS MATERIALIZED (
       SELECT CAST( format('%+d.%019d0e%+03d',
                           random()%10,abs(random()),random()%200) AS real)
        FROM c
    )
  SELECT y FROM fp
   WHERE -log10(abs(decimal_sub(dtostr(y,24),format('%!.24e',y))/y))<15.0;
--#
/* Number of digits of accuracy required -------^^^^ */
--#
CREATE VIRTUAL TABLE fts USING fts3( tags TEXT);
--#
INSERT INTO fts (tags) VALUES ('tag1');
--#
SELECT * FROM fts WHERE tags MATCH 'tag1';
--#
CREATE VIRTUAL TABLE fts USING fts3(tags TEXT);
--#
INSERT INTO fts (docid, tags) VALUES (1, 'tag1');
--#
INSERT INTO fts (docid, tags) VALUES (2, NULL);
--#
INSERT INTO fts (docid, tags) VALUES (3, 'three');
--#
UPDATE fts SET tags = 'tag1' WHERE rowid = 1;
--#
UPDATE fts SET tags = 'two' WHERE rowid = 2;
--#
SELECT * FROM fts WHERE tags MATCH 'two';
--#
CREATE VIRTUAL TABLE t2 USING fts3(xyz=abc);
--#
SELECT xyz FROM t2;
--#
CREATE VIRTUAL TABLE t3 USING fts3(tokenize=simple, tokenize=simple);
--#
SELECT tokenize FROM t3;
--#
CREATE VIRTUAL TABLE t0 USING fts4(order=desc);
--#
INSERT INTO t0(rowid, content) VALUES(1, 'abc');
--#
UPDATE t0 SET docid=5 WHERE docid=1;
--#
INSERT INTO t0(rowid, content) VALUES(6, 'abc');
--#
SELECT docid FROM t0 WHERE t0 MATCH 'abc';
--#
SELECT docid FROM t0 WHERE t0 MATCH '"abc abc"';
--#
CREATE VIRTUAL TABLE t9 USING fts4(a, "", '---');
--#
CREATE VIRTUAL TABLE t10 USING fts3(<, b, c);
--#
CREATE VIRTUAL TABLE z1 USING fts3;
--#
INSERT INTO z1 VALUES('one two three'),('four one five'),('six two five');
--#
CREATE TRIGGER z1r1 AFTER DELETE ON z1_content BEGIN
    DELETE FROM z1;
  END;
--#
CREATE VIRTUAL TABLE t3 USING fts4(xyz=abc);
--#
CREATE VIRTUAL TABLE t3 USING fts4(xyz = abc);
--#
CREATE VIRTUAL TABLE t4 USING fts4(tokenize=simple, tokenize=simple);
--#
DELETE FROM z1;
--#
SELECT rowid FROM t1 WHERE content MATCH 'one'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one two'
--#
SELECT rowid FROM t1 WHERE content MATCH 'two one'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one two three'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one three two'
--#
SELECT rowid FROM t1 WHERE content MATCH 'two three one'
--#
SELECT rowid FROM t1 WHERE content MATCH 'two one three'
--#
SELECT rowid FROM t1 WHERE content MATCH 'three one two'
--#
SELECT rowid FROM t1 WHERE content MATCH 'three two one'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one two THREE'
--#
SELECT rowid FROM t1 WHERE content MATCH '  ONE    Two   three  '
--#
SELECT rowid FROM t1 WHERE content MATCH '"one"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one two"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"two one"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one two three"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one three two"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one two three four"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one three two four"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one three five"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one three" five'
--#
SELECT rowid FROM t1 WHERE content MATCH 'five "one three"'
--#
SELECT rowid FROM t1 WHERE content MATCH 'five "one three" four'
--#
SELECT rowid FROM t1 WHERE content MATCH 'five four "one three"'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one three" four five'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one -two'
--#
SELECT rowid FROM t1 WHERE content MATCH '-two one'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one OR two'
--#
SELECT rowid FROM t1 WHERE content MATCH '"one two" OR three'
--#
SELECT rowid FROM t1 WHERE content MATCH 'three OR "one two"'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one two OR three'
--#
SELECT rowid FROM t1 WHERE content MATCH 'three OR two one'
--#
SELECT rowid FROM t1 WHERE content MATCH 'one two OR three OR four'
--#
SELECT rowid FROM t1 WHERE content MATCH 'two OR three OR four one'
--#
INSERT INTO t1(content) VALUES(NULL)
--#
SELECT rowid FROM t1 WHERE content MATCH NULL
--#
INSERT INTO t1(rowid, content) VALUES(0, 'four five')
--#
SELECT content FROM t1 WHERE rowid = 0
--#
INSERT INTO t1(rowid, content) VALUES(-1, 'three four')
--#
SELECT content FROM t1 WHERE rowid = -1
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'four'
--#
CREATE VIRTUAL TABLE t1 USING fts3(content);
--#
INSERT INTO t1(content) VALUES('one');
--#
INSERT INTO t1(content) VALUES('two');
--#
INSERT INTO t1(content) VALUES('one two');
--#
INSERT INTO t1(content) VALUES('three');
--#
INSERT INTO t1(content) VALUES('one three');
--#
INSERT INTO t1(content) VALUES('two three');
--#
INSERT INTO t1(content) VALUES('one two three');
--#
INSERT INTO t1(content) VALUES('four');
--#
INSERT INTO t1(content) VALUES('one four');
--#
INSERT INTO t1(content) VALUES('two four');
--#
INSERT INTO t1(content) VALUES('one two four');
--#
INSERT INTO t1(content) VALUES('three four');
--#
INSERT INTO t1(content) VALUES('one three four');
--#
INSERT INTO t1(content) VALUES('two three four');
--#
INSERT INTO t1(content) VALUES('one two three four');
--#
INSERT INTO t1(content) VALUES('five');
--#
INSERT INTO t1(content) VALUES('one five');
--#
INSERT INTO t1(content) VALUES('two five');
--#
INSERT INTO t1(content) VALUES('one two five');
--#
INSERT INTO t1(content) VALUES('three five');
--#
INSERT INTO t1(content) VALUES('one three five');
--#
INSERT INTO t1(content) VALUES('two three five');
--#
INSERT INTO t1(content) VALUES('one two three five');
--#
INSERT INTO t1(content) VALUES('four five');
--#
INSERT INTO t1(content) VALUES('one four five');
--#
INSERT INTO t1(content) VALUES('two four five');
--#
INSERT INTO t1(content) VALUES('one two four five');
--#
INSERT INTO t1(content) VALUES('three four five');
--#
INSERT INTO t1(content) VALUES('one three four five');
--#
INSERT INTO t1(content) VALUES('two three four five');
--#
INSERT INTO t1(content) VALUES('one two three four five');
--#
SELECT rowid FROM t1 WHERE english MATCH 'one'
--#
SELECT rowid FROM t1 WHERE spanish MATCH 'one'
--#
SELECT rowid FROM t1 WHERE german MATCH 'one'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'one'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'one dos drei'
--#
SELECT english, spanish, german FROM t1 WHERE rowid=1
--#
SELECT rowid FROM t1 WHERE t1 MATCH '"one un"'
--#
CREATE VIRTUAL TABLE t2 USING fts3(from,to);
--#
INSERT INTO t2([from],[to]) VALUES ('one two three', 'four five six');
--#
SELECT [from], [to] FROM t2
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'norm:one'
--#
SELECT rowid FROM t4 WHERE norm MATCH 'one'
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'one'
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'plusone:one'
--#
SELECT rowid FROM t4 WHERE plusone MATCH 'one'
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'norm:one plusone:two'
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'norm:one two'
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'plusone:two norm:one'
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'two norm:one'
--#
CREATE VIRTUAL TABLE t1 USING fts3(english,spanish,german);
--#
CREATE VIRTUAL TABLE t4 USING fts3([norm],'plusone',"invert");
--#
SELECT rowid FROM email WHERE email MATCH 'mark'
--#
SELECT rowid FROM email WHERE email MATCH 'susan'
--#
SELECT rowid FROM email WHERE email MATCH 'mark susan'
--#
SELECT rowid FROM email WHERE email MATCH 'susan mark'
--#
SELECT rowid FROM email WHERE email MATCH '"mark susan"'
--#
SELECT rowid FROM email WHERE email MATCH 'mark -susan'
--#
SELECT rowid FROM email WHERE email MATCH '-mark susan'
--#
SELECT rowid FROM email WHERE email MATCH 'mark OR susan'
--#
SELECT rowid, offsets(email) FROM email
     WHERE email MATCH 'gas reminder'
--#
SELECT rowid, offsets(email) FROM email
     WHERE email MATCH 'subject:gas reminder'
--#
SELECT rowid, offsets(email) FROM email
     WHERE email MATCH 'body:gas reminder'
--#
SELECT rowid, offsets(email) FROM email
     WHERE subject MATCH 'gas reminder'
--#
SELECT rowid, offsets(email) FROM email
     WHERE body MATCH 'gas reminder'
--#
SELECT rowid, offsets(email) FROM email
     WHERE body MATCH 'child product' AND +rowid=32
--#
SELECT rowid, offsets(email) FROM email
     WHERE body MATCH '"child product"'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'subject:gas reminder'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'christmas candlelight'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'deal sheet potential reuse'
--#
SELECT snippet(email,'<<<','>>>',' ') FROM email
     WHERE email MATCH 'deal sheet potential reuse'
--#
SELECT snippet(email,'<<<','>>>',' ') FROM email
     WHERE email MATCH 'first things'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'chris is here'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH '"pursuant to"'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'ancillary load davis'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'questar enron OR com'
--#
SELECT snippet(email) FROM email
     WHERE email MATCH 'enron OR com questar'
--#
CREATE VIRTUAL TABLE ft USING fts3(one, two);
--#
INSERT INTO ft VALUES('', 'foo');
--#
INSERT INTO ft VALUES('foo', 'foo');
--#
SELECT offsets(ft) FROM ft WHERE ft MATCH 'foo';
--#
DELETE FROM ft WHERE one = 'foo';
--#
CREATE VIRTUAL TABLE email USING fts3([from],[to],subject,body);
--#
INSERT INTO email([from],[to],subject,body) VALUES('savita.puthigai@enron.com', 'traders.eol@enron.com, traders.eol@enron.com', 'EnronOnline- Change to Autohedge', 'Effective Monday, October 22, 2001 the following changes will be made to the Autohedge functionality on EnronOnline.

The volume on the hedge will now respect the minimum volume and volume increment settings on the parent product. See rules below: 

?	If the transaction volume on the child is less than half of the parent''s minimum volume no hedge will occur.
?	If the transaction volume on the child is more than half the parent''s minimum volume but less than half the volume increment on the parent, the hedge will volume will be the parent''s minimum volume.
?	For all other volumes, the same rounding rules will apply based on the volume increment on the parent product.

Please see example below:

Parent''s Settings:
Minimum: 	5000
Increment:  1000

Volume on Autohedge transaction			Volume Hedged
1      - 2499							0
2500 - 5499							5000
5500 - 6499							6000');
--#
INSERT INTO email([from],[to],subject,body) VALUES('dana.davis@enron.com', 'laynie.east@enron.com, lisa.king@enron.com, lisa.best@enron.com,', 'Leaving Early', 'FYI:  
If it''s ok with everyone''s needs, I would like to leave @4pm. If you think 
you will need my assistance past the 4 o''clock hour just let me know;  I''ll 
be more than willing to stay.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('enron_update@concureworkplace.com', 'louise.kitchen@enron.com', '<<Concur Expense Document>> - CC02.06.02', 'The following expense report is ready for approval:

Employee Name: Christopher F. Calger
Status last changed by: Mollie E. Gustafson Ms
Expense Report Name: CC02.06.02
Report Total: $3,972.93
Amount Due Employee: $3,972.93


To approve this expense report, click on the following link for Concur Expense.
http://expensexms.enron.com');
--#
INSERT INTO email([from],[to],subject,body) VALUES('jeff.duff@enron.com', 'julie.johnson@enron.com', 'Work request', 'Julie,

Could you print off the current work request report by 1:30 today?

Gentlemen,

I''d like to review this today at 1:30 in our office.  Also, could you provide 
me with your activity reports so I can have Julie enter this information.

JD');
--#
INSERT INTO email([from],[to],subject,body) VALUES('v.weldon@enron.com', 'gary.l.carrier@usa.dupont.com, scott.joyce@bankofamerica.com', 'Enron News', 'This could turn into something big.... 
http://biz.yahoo.com/rf/010129/n29305829.html');
--#
INSERT INTO email([from],[to],subject,body) VALUES('mark.haedicke@enron.com', 'paul.simons@enron.com', 'Re: First Polish Deal!', 'Congrats!  Things seem to be building rapidly now on the Continent.  Mark');
--#
INSERT INTO email([from],[to],subject,body) VALUES('e..carter@enron.com', 't..robinson@enron.com', 'FW: Producers Newsletter 9-24-2001', '
The producer lumber pricing sheet.
 -----Original Message-----
From: 	Johnson, Jay  
Sent:	Tuesday, October 16, 2001 3:42 PM
To:	Carter, Karen E.
Subject:	FW: Producers Newsletter 9-24-2001



 -----Original Message-----
From: 	Daigre, Sergai  
Sent:	Friday, September 21, 2001 8:33 PM
Subject:	Producers Newsletter 9-24-2001

 ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('david.delainey@enron.com', 'kenneth.lay@enron.com', 'Greater Houston Partnership', 'Ken, in response to the letter from Mr Miguel San Juan, my suggestion would 
be to offer up the Falcon for their use; however, given the tight time frame 
and your recent visit with Mr. Fox that it would be difficult for either you 
or me to participate.

I spoke to Max and he agrees with this approach.

I hope this meets with your approval.

Regards
Delainey');
--#
INSERT INTO email([from],[to],subject,body) VALUES('lachandra.fenceroy@enron.com', 'lindy.donoho@enron.com', 'FW: Bus Applications Meeting Follow Up', 'Lindy,

Here is the original memo we discussed earlier.  Please provide any information that you may have.

Your cooperation is greatly appreciated.

Thanks,

lachandra.fenceroy@enron.com
713.853.3884
877.498.3401 Pager

 -----Original Message-----
From: 	Bisbee, Joanne  
Sent:	Wednesday, September 26, 2001 7:50 AM
To:	Fenceroy, LaChandra
Subject:	FW: Bus Applications Meeting Follow Up

Lachandra, Please get with David Duff today and see what this is about.  Who are our TW accounting business users?

 -----Original Message-----
From: 	Koh, Wendy  
Sent:	Tuesday, September 25, 2001 2:41 PM
To:	Bisbee, Joanne
Subject:	Bus Applications Meeting Follow Up

Lisa brought up a TW change effective Nov 1.  It involves eliminating a turnback surcharge.  I have no other information, but you might check with the business folks for any system changes required.

Wendy');
--#
INSERT INTO email([from],[to],subject,body) VALUES('danny.mccarty@enron.com', 'fran.fagan@enron.com', 'RE: worksheets', 'Fran,
    If Julie''s merit needs to be lump sum, just move it over to that column.  Also, send me Eric Gadd''s sheets as well.  Thanks.
Dan

 -----Original Message-----
From: 	Fagan, Fran  
Sent:	Thursday, December 20, 2001 11:10 AM
To:	McCarty, Danny
Subject:	worksheets

As discussed, attached are your sheets for bonus and merit.

Thanks,

Fran Fagan
Sr. HR Rep
713.853.5219


 << File: McCartyMerit.xls >>  << File: mccartyBonusCommercial_UnP.xls >> 

');
--#
INSERT INTO email([from],[to],subject,body) VALUES('bert.meyers@enron.com', 'shift.dl-portland@enron.com', 'OCTOBER SCHEDULE', 'TEAM,

PLEASE SEND ME ANY REQUESTS THAT YOU HAVE FOR OCTOBER.  SO FAR I HAVE THEM FOR LEAF.  I WOULD LIKE TO HAVE IT DONE BY THE 15TH OF THE MONTH.  ANY QUESTIONS PLEASE GIVE ME A CALL.

BERT');
--#
INSERT INTO email([from],[to],subject,body) VALUES('errol.mclaughlin@enron.com', 'john.arnold@enron.com, bilal.bajwa@enron.com, john.griffith@enron.com,', 'TRV Notification:  (NG - PROPT P/L - 09/27/2001)', 'The report named: NG - PROPT P/L <http://trv.corp.enron.com/linkFromExcel.asp?report_cd=11&report_name=NG+-+PROPT+P/L&category_cd=5&category_name=FINANCIAL&toc_hide=1&sTV1=5&TV1Exp=Y&current_efct_date=09/27/2001>, published as of 09/27/2001 is now available for viewing on the website.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('patrice.mims@enron.com', 'calvin.eakins@enron.com', 'Re: Small business supply assistance', 'Hi Calvin


I spoke with Rickey (boy, is he long-winded!!).  Gave him the name of our 
credit guy, Russell Diamond.

Thank for your help!');
--#
INSERT INTO email([from],[to],subject,body) VALUES('legal <.hall@enron.com>', 'stephanie.panus@enron.com', 'Termination update', 'City of Vernon and Salt River Project terminated their contracts.  I will fax these notices to you.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('d..steffes@enron.com', 'richard.shapiro@enron.com', 'EES / ENA Government Affairs Staffing & Outside Services', 'Rick --

Here is the information on staffing and outside services.  Call if you need anything else.

Jim

 ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('gelliott@industrialinfo.com', 'pcopello@industrialinfo.com', 'ECAAR (Gavin), WSCC (Diablo Canyon), & NPCC (Seabrook)', 'Dear Power Outage Database Customer, 
Attached you will find an excel document. The outages contained within are forced or rescheduled outages. Your daily delivery will still contain these outages. 
In addition to the two excel documents, there is a dbf file that is formatted like your daily deliveries you receive nightly. This will enable you to load the data into your regular database. Any questions please let me know. Thanks. 
Greg Elliott 
IIR, Inc. 
713-783-5147 x 3481 
outages@industrialinfo.com 
THE INFORMATION CONTAINED IN THIS E-MAIL IS LEGALLY PRIVILEGED AND CONFIDENTIAL INFORMATION INTENDED ONLY FOR THE USE OF THE INDIVIDUAL OR ENTITY NAMED ABOVE.  YOU ARE HEREBY NOTIFIED THAT ANY DISSEMINATION, DISTRIBUTION, OR COPY OF THIS E-MAIL TO UNAUTHORIZED ENTITIES IS STRICTLY PROHIBITED. IF YOU HAVE RECEIVED THIS 
E-MAIL IN ERROR, PLEASE DELETE IT.
 - OUTAGE.dbf 
 - 111201R.xls 
 - 111201.xls ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('enron.announcements@enron.com', 'all_ena_egm_eim@enron.com', 'EWS Brown Bag', 'MARK YOUR LUNCH CALENDARS NOW !

You are invited to attend the EWS Brown Bag Lunch Series

Featuring:   RAY BOWEN, COO

Topic:  Enron Industrial Markets

Thursday, March 15, 2001
11:30 am - 12:30 pm
EB 5 C2


You bring your lunch,           Limited Seating
We provide drinks and dessert.          RSVP  x 3-9610');
--#
INSERT INTO email([from],[to],subject,body) VALUES('chris.germany@enron.com', 'ingrid.immer@williams.com', 'Re: About St Pauls', 'Sounds good to me.  I bet this is next to the Warick?? Hotel.




"Immer, Ingrid" <Ingrid.Immer@Williams.com> on 12/21/2000 11:48:47 AM
To: "''chris.germany@enron.com''" <chris.germany@enron.com>
cc:  
Subject: About St Pauls




 <<About St Pauls.url>>  
? 
?http://www.stpaulshouston.org/about.html 

Chris, 

I like the looks of this place.? What do you think about going here Christmas 
eve?? They have an 11:00 a.m. service and a candlelight service at 5:00 p.m., 
among others.

Let me know.?? ii 

 - About St Pauls.url

');
--#
INSERT INTO email([from],[to],subject,body) VALUES('nas@cpuc.ca.gov', 'skatz@sempratrading.com, kmccrea@sablaw.com, thompson@wrightlaw.com,', 'Reply Brief filed July 31, 2000', ' - CPUC01-#76371-v1-Revised_Reply_Brief__Due_today_7_31_.doc');
--#
INSERT INTO email([from],[to],subject,body) VALUES('gascontrol@aglresources.com', 'dscott4@enron.com, lcampbel@enron.com', 'Alert Posted 10:00 AM November 20,2000: E-GAS Request Reminder', 'Alert Posted 10:00 AM November 20,2000: E-GAS Request Reminder
As discussed in the Winter Operations Meeting on Sept.29,2000, 
E-Gas(Emergency Gas) will not be offered this winter as a service from AGLC.  
Marketers and Poolers can receive gas via Peaking and IBSS nominations(daisy 
chain) from other marketers up to the 6 p.m. Same Day 2 nomination cycle.
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('dutch.quigley@enron.com', 'rwolkwitz@powermerchants.com', '', ' 

Here is a goody for you');
--#
INSERT INTO email([from],[to],subject,body) VALUES('ryan.o''rourke@enron.com', 'k..allen@enron.com, randy.bhatia@enron.com, frank.ermis@enron.com,', 'TRV Notification:  (West VaR - 11/07/2001)', 'The report named: West VaR <http://trv.corp.enron.com/linkFromExcel.asp?report_cd=36&report_name=West+VaR&category_cd=2&category_name=WEST&toc_hide=1&sTV1=2&TV1Exp=Y&current_efct_date=11/07/2001>, published as of 11/07/2001 is now available for viewing on the website.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('mjones7@txu.com', 'cstone1@txu.com, ggreen2@txu.com, timpowell@txu.com,', 'Enron / HPL Actuals for July 10, 2000', 'Teco Tap       10.000 / Enron ; 110.000 / HPL IFERC

LS HPL LSK IC       30.000 / Enron
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('susan.pereira@enron.com', 'kkw816@aol.com', 'soccer practice', 'Kathy-

Is it safe to assume that practice is cancelled for tonight??

Susan Pereira');
--#
INSERT INTO email([from],[to],subject,body) VALUES('mark.whitt@enron.com', 'barry.tycholiz@enron.com', 'Huber Internal Memo', 'Please look at this.  I didn''t know how deep to go with the desk.  Do you think this works.

 ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('m..forney@enron.com', 'george.phillips@enron.com', '', 'George,
Give me a call and we will further discuss opportunities on the 13st floor.

Thanks,
JMForney
3-7160');
--#
INSERT INTO email([from],[to],subject,body) VALUES('brad.mckay@enron.com', 'angusmcka@aol.com', 'Re: (no subject)', 'not yet');
--#
INSERT INTO email([from],[to],subject,body) VALUES('adam.bayer@enron.com', 'jonathan.mckay@enron.com', 'FW: Curve Fetch File', 'Here is the curve fetch file sent to me.  It has plenty of points in it.  If you give me a list of which ones you need we may be able to construct a secondary worksheet to vlookup the values.

adam
35227


 -----Original Message-----
From: 	Royed, Jeff  
Sent:	Tuesday, September 25, 2001 11:37 AM
To:	Bayer, Adam
Subject:	Curve Fetch File

Let me know if it works.   It may be required to have a certain version of Oracle for it to work properly.

 

Jeff Royed
Enron 
Energy Operations
Phone: 713-853-5295');
--#
INSERT INTO email([from],[to],subject,body) VALUES('matt.smith@enron.com', 'yan.wang@enron.com', 'Report Formats', 'Yan,

The merged reports look great.  I believe the only orientation changes are to 
"unmerge" the following six reports:  

31 Keystone Receipts
15 Questar Pipeline
40 Rockies Production
22 West_2
23 West_3
25 CIG_WIC

The orientation of the individual reports should be correct.  Thanks.

Mat

PS.  Just a reminder to add the "*" by the title of calculated points.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('michelle.lokay@enron.com', 'jimboman@bigfoot.com', 'Egyptian Festival', '---------------------- Forwarded by Michelle Lokay/ET&S/Enron on 09/07/2000 
10:08 AM ---------------------------


"Karkour, Randa" <Randa.Karkour@COMPAQ.com> on 09/07/2000 09:01:04 AM
To: "''Agheb (E-mail)" <Agheb@aol.com>, "Leila Mankarious (E-mail)" 
<Leila_Mankarious@mhhs.org>, "''Marymankarious (E-mail)" 
<marymankarious@aol.com>, "Michelle lokay (E-mail)" <mlokay@enron.com>, "Ramy 
Mankarious (E-mail)" <Mankarious@aol.com>
cc:  

Subject: Egyptian Festival


 <<Egyptian Festival.url>>

 http://www.egyptianfestival.com/

 - Egyptian Festival.url
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('errol.mclaughlin@enron.com', 'sherry.dawson@enron.com', 'Urgent!!! --- New EAST books', 'This has to be done..................................

Thanks
---------------------- Forwarded by Errol McLaughlin/Corp/Enron on 12/20/2000 
08:39 AM ---------------------------
   
	
	
	From:  William Kelly @ ECT                           12/20/2000 08:31 AM
	

To: Kam Keiser/HOU/ECT@ECT, Darron C Giron/HOU/ECT@ECT, David 
Baumbach/HOU/ECT@ECT, Errol McLaughlin/Corp/Enron@ENRON
cc: Kimat Singla/HOU/ECT@ECT, Kulvinder Fowler/NA/Enron@ENRON, Kyle R 
Lilly/HOU/ECT@ECT, Jeff Royed/Corp/Enron@ENRON, Alejandra 
Chavez/NA/Enron@ENRON, Crystal Hyde/HOU/ECT@ECT 

Subject: New EAST books

We have new book names in TAGG for our intramonth portfolios and it is 
extremely important that any deal booked to the East is communicated quickly 
to someone on my team.  I know it will take some time for the new names to 
sink in and I do not want us to miss any positions or P&L.  

Thanks for your help on this.

New:
Scott Neal :         East Northeast
Dick Jenkins:     East Marketeast

WK 
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('david.forster@enron.com', 'eol.wide@enron.com', 'Change to Stack Manager', 'Effective immediately, there is a change to the Stack Manager which will 
affect any Inactive Child.

An inactive Child with links to Parent products will not have their 
calculated prices updated until the Child product is Activated.

When the Child Product is activated, the price will be recalculated and 
updated BEFORE it is displayed on the web.

This means that if you are inputting a basis price on a Child product, you 
will not see the final, calculated price until you Activate the product, at 
which time the customer will also see it.

If you have any questions, please contact the Help Desk on:

Americas: 713 853 4357
Europe: + 44 (0) 20 7783 7783
Asia/Australia: +61 2 9229 2300

Dave');
--#
INSERT INTO email([from],[to],subject,body) VALUES('vince.kaminski@enron.com', 'jhh1@email.msn.com', 'Re: Light reading - see pieces beginning on page 7', 'John,

I saw it. Very interesting.

Vince





"John H Herbert" <jhh1@email.msn.com> on 07/28/2000 08:38:08 AM
To: "Vince J Kaminski" <Vince_J_Kaminski@enron.com>
cc:  
Subject: Light reading - see pieces beginning on page 7


Cheers and have a nice weekend,


JHHerbert




 - gd000728.pdf



');
--#
INSERT INTO email([from],[to],subject,body) VALUES('matthew.lenhart@enron.com', 'mmmarcantel@equiva.com', 'RE:', 'i will try to line up a pig for you ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('jae.black@enron.com', 'claudette.harvey@enron.com, chaun.roberts@enron.com, judy.martinez@enron.com,', 'Disaster Recovery Equipment', 'As a reminder...there are several pieces of equipment that are set up on the 30th Floor, as well as on our floor, for the Disaster Recovery Team.  PLEASE DO NOT TAKE, BORROW OR USE this equipment.  Should you need to use another computer system, other than yours, or make conference calls please work with your Assistant to help find or set up equipment for you to use.

Thanks for your understanding in this matter.

T.Jae Black
East Power Trading
Assistant to Kevin Presto
off. 713-853-5800
fax 713-646-8272
cell 713-539-4760');
--#
INSERT INTO email([from],[to],subject,body) VALUES('eric.bass@enron.com', 'dale.neuner@enron.com', '5 X 24', 'Dale,

Have you heard anything more on the 5 X 24s?  We would like to get this 
product out ASAP.


Thanks,

Eric');
--#
INSERT INTO email([from],[to],subject,body) VALUES('messenger@smartreminders.com', 'm..tholt@enron.com', '10% Coupon - PrintPal Printer Cartridges - 100% Guaranteed', '[IMAGE]
[IMAGE][IMAGE][IMAGE] 
Dear  SmartReminders Member,
       [IMAGE]         [IMAGE]        [IMAGE]     [IMAGE]    [IMAGE]    [IMAGE]        [IMAGE]      [IMAGE]     	


  
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 
 

We respect  your privacy and are a Certified Participant of the BBBOnLine
 Privacy Program.  To be removed from future offers,click  here. 
SmartReminders.com  is a permission based service. To unsubscribe click  here .  ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('benjamin.rogers@enron.com', 'mark.bernstein@enron.com', '', 'The guy you are talking about left CIN under a "cloud of suspicion" sort of 
speak.  He was the one who got into several bad deals and PPA''s in California 
for CIN, thus he left on a bad note.  Let me know if you need more detail 
than that, I felt this was the type of info you were looking for.  Thanks!
Ben');
--#
INSERT INTO email([from],[to],subject,body) VALUES('enron_update@concureworkplace.com', 'michelle.cash@enron.com', 'Expense Report Receipts Not Received', 'Employee Name: Michelle Cash
Report Name:   Houston Cellular 8-11-01
Report Date:   12/13/01
Report ID:     594D37C9ED2111D5B452
Submitted On:  12/13/01

You are only allowed 2 reports with receipts outstanding.  Your expense reports will not be paid until you meet this requirement.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('susan.mara@enron.com', 'ray.alvarez@enron.com, mark.palmer@enron.com, karen.denne@enron.com,', 'CAISO Emergency Motion -- to discontinue market-based rates for', 'FYI.  the latest broadside against the generators.

Sue Mara
Enron Corp.
Tel: (415) 782-7802
Fax:(415) 782-7854
----- Forwarded by Susan J Mara/NA/Enron on 06/08/2001 12:24 PM -----


	"Milner, Marcie" <MMilner@coral-energy.com> 06/08/2001 11:13 AM 	   To: "''smara@enron.com''" <smara@enron.com>  cc:   Subject: CAISO Emergency Motion	


Sue, did you see this emergency motion the CAISO filed today?  Apparently
they are requesting that FERC discontinue market-based rates immediately and
grant refunds plus interest on the difference between cost-based rates and
market revenues received back to May 2000.  They are requesting the
commission act within 14 days.  Have you heard anything about what they are
doing?

Marcie

http://www.caiso.com/docs/2001/06/08/200106081005526469.pdf 
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('fletcher.sturm@enron.com', 'eloy.escobar@enron.com', 'Re: General Brinks Position Meeting', 'Eloy,

Who is General Brinks?

Fletch');
--#
INSERT INTO email([from],[to],subject,body) VALUES('nailia.dindarova@enron.com', 'richard.shapiro@enron.com', 'Documents for Mark Frevert (on EU developments and lessons from', 'Rick,

Here are the documents that Peter has prepared for Mark Frevert. 

Nailia
---------------------- Forwarded by Nailia Dindarova/LON/ECT on 25/06/2001 
16:36 ---------------------------


Nailia Dindarova
25/06/2001 15:36
To: Michael Brown/Enron@EUEnronXGate
cc: Ross Sankey/Enron@EUEnronXGate, Eric Shaw/ENRON@EUEnronXGate, Peter 
Styles/LON/ECT@ECT 

Subject: Documents for Mark Frevert (on EU developments and lessons from 
California)

Michael,


These are the documents that Peter promised to give to you for Mark Frevert. 
He has now handed them to him in person but asked me to transmit them 
electronically to you, as well as Eric and Ross.

Nailia





');
--#
INSERT INTO email([from],[to],subject,body) VALUES('peggy.a.kostial@accenture.com', 'dave.samuels@enron.com', 'EOL-Accenture Deal Sheet', 'Dave -

Attached are our comments and suggested changes. Please call to review.

On the time line for completion, we have four critical steps to complete:
     Finalize market analysis to refine business case, specifically
     projected revenue stream
     Complete counterparty surveying, including targeting 3 CPs for letters
     of intent
     Review Enron asset base for potential reuse/ licensing
     Contract negotiations

Joe will come back to us with an updated time line, but it is my
expectation that we are still on the same schedule (we just begun week
three) with possibly a week or so slippage.....contract negotiations will
probably be the critical path.

We will send our cut at the actual time line here shortly. Thanks,

Peggy

(See attached file: accenture-dealpoints v2.doc)
 - accenture-dealpoints v2.doc ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('thomas.martin@enron.com', 'thomas.martin@enron.com', 'Re: Guadalupe Power Partners LP', '---------------------- Forwarded by Thomas A Martin/HOU/ECT on 03/20/2001 
03:49 PM ---------------------------


Thomas A Martin
10/11/2000 03:55 PM
To: Patrick Wade/HOU/ECT@ECT
cc:  
Subject: Re: Guadalupe Power Partners LP  

The deal is physically served at Oasis Waha or Oasis Katy and is priced at 
either HSC, Waha or Katytailgate GD at buyers option three days prior to 
NYMEX  close.

');
--#
INSERT INTO email([from],[to],subject,body) VALUES('judy.townsend@enron.com', 'dan.junek@enron.com, chris.germany@enron.com', 'Columbia Distribution''s Capacity Available for Release - Sum', '---------------------- Forwarded by Judy Townsend/HOU/ECT on 03/09/2001 11:04 
AM ---------------------------


agoddard@nisource.com on 03/08/2001 09:16:57 AM
To: "        -         *Koch, Kent" <kkoch@nisource.com>, "        -         
*Millar, Debra" <dmillar@nisource.com>, "        -         *Burke, Lynn" 
<lburke@nisource.com>
cc: "        -         *Heckathorn, Tom" <theckathorn@nisource.com> 
Subject: Columbia Distribution''s Capacity Available for Release - Sum


Attached is Columbia Distribution''s notice of capacity available for release
for
the summer of 2001 (Apr. 2001 through Oct. 2001).

Please note that the deadline for bids is 3:00pm EST on March 20, 2001.

If you have any questions, feel free to contact any of the representatives
listed
at the bottom of the attachment.

Aaron Goddard




 - 2001Summer.doc
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('rhonda.denton@enron.com', 'tim.belden@enron.com, dana.davis@enron.com, genia.fitzgerald@enron.com,', 'Split Rock Energy LLC', 'We have received the executed EEI contract from this CP dated 12/12/2000.  
Copies will be distributed to Legal and Credit.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('kerrymcelroy@dwt.com', 'jack.speer@alcoa.com, crow@millernash.com, michaelearly@earthlink.net,', 'Oral Argument Request', ' - Oral Argument Request.doc');
--#
INSERT INTO email([from],[to],subject,body) VALUES('mike.carson@enron.com', 'rlmichaelis@hormel.com', '', 'Did you come in town this wk end..... My new number at our house is : 
713-668-3712...... my cell # is 281-381-7332

the kid');
--#
INSERT INTO email([from],[to],subject,body) VALUES('cooper.richey@enron.com', 'trycooper@hotmail.com', 'FW: Contact Info', '

-----Original Message-----
From: Punja, Karim 
Sent: Thursday, December 13, 2001 2:35 PM
To: Richey, Cooper
Subject: Contact Info


Cooper,

Its been a real pleasure working with you (even though it was for only a small amount of time)
I hope we can stay in touch.

Home# 234-0249
email: kpunja@hotmail.com

Take Care, 

Karim.
  ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('bjm30@earthlink.net', 'mcguinn.k@enron.com, mcguinn.ian@enron.com, mcguinn.stephen@enron.com,', 'email address change', 'Hello all.

I haven''t talked to many of you via email recently but I do want to give you
my new address for your email file:

    bjm30@earthlink.net

I hope all is well.

Brian McGuinn');
--#
INSERT INTO email([from],[to],subject,body) VALUES('shelley.corman@enron.com', 'steve.hotte@enron.com', 'Flat Panels', 'Can you please advise what is going on with the flat panels that we had planned to distribute to our gas logistics team.  It was in the budget and we had the okay, but now I''m hearing there is some hold-up & the units are stored on 44.

Shelley');
--#
INSERT INTO email([from],[to],subject,body) VALUES('sara.davidson@enron.com', 'john.schwartzenburg@enron.com, scott.dieball@enron.com, recipients@enron.com,', '2001 Enron Law Conference (Distribution List 2)', '    Enron Law Conference

San Antonio, Texas    May 2-4, 2001    Westin Riverwalk

                   See attached memo for more details!!


? Registration for the law conference this year will be handled through an 
Online RSVP Form on the Enron Law Conference Website at 
http://lawconference.corp.enron.com.  The website is still under construction 
and will not be available until Thursday, March 15, 2001.  

? We will send you another e-mail to confirm when the Law Conference Website 
is operational. 

? Please complete the Online RSVP Form as soon as it is available  and submit 
it no later than Friday, March 30th.  




');
--#
INSERT INTO email([from],[to],subject,body) VALUES('tori.kuykendall@enron.com', 'heath.b.taylor@accenture.com', 'Re:', 'hey - thats funny about john - he definitely remembers him - i''ll call pat 
and let him know - we are coming on saturday - i just havent had a chance to 
call you guys back --  looking forward to it -- i probably need the 
directions again though');
--#
INSERT INTO email([from],[to],subject,body) VALUES('darron.giron@enron.com', 'bryce.baxter@enron.com', 'Re: Feedback for Audrey Cook', 'Bryce,

I''ll get it done today.  

DG    3-9573


   
	
	
	From:  Bryce Baxter                           06/12/2000 07:15 PM
	

To: Darron C Giron/HOU/ECT@ECT
cc:  
Subject: Feedback for Audrey Cook

You were identified as a reviewer for Audrey Cook.  If possible, could you 
complete her feedback by end of business Wednesday?  It will really help me 
in the PRC process to have your input.  Thanks.

');
--#
INSERT INTO email([from],[to],subject,body) VALUES('casey.evans@enron.com', 'stephanie.sever@enron.com', 'Gas EOL ID', 'Stephanie,

In conjunction with the recent movement of several power traders, they are changing the names of their gas books as well.  The names of the new gas books and traders are as follows:

PWR-NG-LT-SPP:  Mike Carson
PWR-NG-LT-SERC:  Jeff King

If you need to know their power desk to map their ID to their gas books, those desks are as follows:

EPMI-LT-SPP:  Mike Carson
EPMI-LT-SERC:  Jeff King

I will be in training this afternoon, but will be back when class is over.  Let me know if you have any questions.

Thanks for your help!
Casey');
--#
INSERT INTO email([from],[to],subject,body) VALUES('darrell.schoolcraft@enron.com', 'david.roensch@enron.com, kimberly.watson@enron.com, michelle.lokay@enron.com,', 'Postings', 'Please see the attached.


ds


  

 ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('mcominsky@aol.com', 'cpatman@bracepatt.com, james_derrick@enron.com', 'Jurisprudence Luncheon', 'Carrin & Jim --

It was an honor and a pleasure to meet both of you yesterday.  I know we will
have fun working together on this very special event.

Jeff left the jurisprudence luncheon lists for me before he left on vacation.
 I wasn''t sure whether he transmitted them to you as well.  Would you please
advise me if you would like them sent to you?  I can email the MS Excel files
or I can fax the hard copies to you.   Please advise what is most convenient.

I plan to be in town through the holidays and can be reached by phone, email,
or cell phone at any time.  My cell phone number is 713/705-4829.

Thanks again for your interest in the ADL''s work.  Martin.

Martin B. Cominsky
Director, Southwest Region
Anti-Defamation League
713/627-3490, ext. 122
713/627-2011 (fax)
MCominsky@aol.com');
--#
INSERT INTO email([from],[to],subject,body) VALUES('phillip.love@enron.com', 'todagost@utmb.edu, gbsonnta@utmb.edu', 'New President', 'I had a little bird put a word in my ear.  Is there any possibility for Ben 
Raimer to be Bush''s secretary of HHS?  Just curious about that infamous UTMB 
rumor mill.  Hope things are well, happy holidays.
PL');
--#
INSERT INTO email([from],[to],subject,body) VALUES('marie.heard@enron.com', 'ehamilton@fna.com', 'ISDA Master Agreement', 'Erin:

Pursuant to your request, attached are the Schedule to the ISDA Master Agreement, together with Paragraph 13 to the ISDA Credit Support Annex.  Please let me know if you need anything else.  We look forward to hearing your comments.

Marie

Marie Heard
Senior Legal Specialist
Enron North America Corp.
Phone:  (713) 853-3907
Fax:  (713) 646-3490
marie.heard@enron.com

				 ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('andrea.ring@enron.com', 'beverly.beaty@enron.com', 'Re: Tennessee Buy - Louis Dreyfus', 'Beverly -  once again thanks so much for your help on this.

           

                                                                     ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('karolyn.criado@enron.com', 'j..bonin@enron.com, felicia.case@enron.com, b..clapp@enron.com,', 'Price List week of Oct. 8-9, 2001', '
Please contact me if you have any questions regarding last weeks prices.

Thank you,
Karolyn Criado
3-9441


 

');
--#
INSERT INTO email([from],[to],subject,body) VALUES('kevin.presto@enron.com', 'edward.baughman@enron.com, billy.braddock@enron.com', 'Associated', 'Please begin working on filling our Associated short position in 02.   I would like to take this risk off the books.

In addition, please find out what a buy-out of VEPCO would cost us.   With Rogers transitioning to run our retail risk management, I would like to clean up our customer positions.

We also need to continue to explore a JEA buy-out.

Thanks.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('stacy.dickson@enron.com', 'gregg.penman@enron.com', 'RE: Constellation TC 5-7-01', 'Gregg, 

I am at home with a sick baby.  (Lots of fun!)  I will call you about this 
tomorrow.

Stacy');
--#
INSERT INTO email([from],[to],subject,body) VALUES('joe.quenet@enron.com', 'dfincher@utilicorp.com', '', 'hey big guy.....check this out.....

 w ww.gorelieberman-2000.com/');
--#
INSERT INTO email([from],[to],subject,body) VALUES('k..allen@enron.com', 'jacqestc@aol.com', '', 'Jacques,

I sent you a fax of Kevin Kolb''s comments on the release.  The payoff on the note would be $36,248 ($36090(principal) + $158 (accrued interest)).
This is assuming we wrap this up on Tuesday.  

Please email to confirm that their changes are ok so I can set up a meeting on Tuesday to reach closure.

Phillip');
--#
INSERT INTO email([from],[to],subject,body) VALUES('kourtney.nelson@enron.com', 'mike.swerzbin@enron.com', 'Adjusted L/R Balance', 'Mike,

I placed the adjusted L/R Balance on the Enronwest site.  It is under the "Staff/Kourtney Nelson".  There are two links:  

1)  "Adj L_R" is the same data/format from the weekly strategy meeting. 
2)  "New Gen 2001_2002" link has all of the supply side info that is used to calculate the L/R balance
	-Please note the Data Flag column, a value of "3" indicates the project was cancelled, on hold, etc and is not included in the calc.  

Both of these sheets are interactive Excel spreadsheets and thus you can play around with the data as you please.  Also, James Bruce is working to get his gen report on the web.  That will help with your access to information on new gen.

Please let me know if you have any questions or feedback,

Kourtney



Kourtney Nelson
Fundamental Analysis 
Enron North America
(503) 464-8280
kourtney.nelson@enron.com');
--#
INSERT INTO email([from],[to],subject,body) VALUES('d..thomas@enron.com', 'naveed.ahmed@enron.com', 'FW: Current Enron TCC Portfolio', '

-----Original Message-----
From: Grace, Rebecca M. 
Sent: Monday, December 17, 2001 9:44 AM
To: Thomas, Paul D.
Cc: Cashion, Jim; Allen, Thresa A.; May, Tom
Subject: RE: Current Enron TCC Portfolio


Paul,

I reviewed NY''s list.  I agree with all of their contracts numbers and mw amounts.

Call if you have any more questions.

Rebecca



 -----Original Message-----
From: 	Thomas, Paul D.  
Sent:	Monday, December 17, 2001 9:08 AM
To:	Grace, Rebecca M.
Subject:	FW: Current Enron TCC Portfolio

 << File: enrontccs.xls >> 
Rebecca,
Let me know if you see any differences.

Paul
X 3-0403
-----Original Message-----
From: Thomas, Paul D. 
Sent: Monday, December 17, 2001 9:04 AM
To: Ahmed, Naveed
Subject: FW: Current Enron TCC Portfolio




-----Original Message-----
From: Thomas, Paul D. 
Sent: Thursday, December 13, 2001 10:01 AM
To: Baughman, Edward D.
Subject: Current Enron TCC Portfolio


');
--#
INSERT INTO email([from],[to],subject,body) VALUES('stephanie.panus@enron.com', 'william.bradford@enron.com, debbie.brackett@enron.com,', 'Coastal Merchant Energy/El Paso Merchant Energy', 'Coastal Merchant Energy, L.P. merged with and into El Paso Merchant Energy, 
L.P., effective February 1, 2001, with the surviving entity being El Paso 
Merchant Energy, L.P.  We currently have ISDA Master Agreements with both 
counterparties.  Please see the attached memo regarding the existing Masters 
and let us know which agreement should be terminated.

Thanks,
Stephanie
');
--#
INSERT INTO email([from],[to],subject,body) VALUES('kam.keiser@enron.com', 'c..kenne@enron.com', 'RE: What about this too???', ' 

 -----Original Message-----
From: 	Kenne, Dawn C.  
Sent:	Wednesday, February 06, 2002 11:50 AM
To:	Keiser, Kam
Subject:	What about this too???


 << File: Netco Trader Matrix.xls >> 
 ');
--#
INSERT INTO email([from],[to],subject,body) VALUES('chris.meyer@enron.com', 'joe.parks@enron.com', 'Centana', 'Talked to Chip.  We do need Cash Committe approval given the netting feature of your deal, which means Batch Funding Request.  Please update per my previous e-mail and forward.

Thanks

chris
x31666');
--#
INSERT INTO email([from],[to],subject,body) VALUES('debra.perlingiere@enron.com', 'jworman@academyofhealth.com', '', 'Have a great weekend!   Happy Fathers Day!


Debra Perlingiere
Enron North America Corp.
1400 Smith Street, EB 3885
Houston, Texas 77002
dperlin@enron.com
Phone 713-853-7658
Fax  713-646-3490');
--#
INSERT INTO email([from],[to],subject,body) VALUES('outlook.team@enron.com', '', 'Demo by Martha Janousek of Dashboard & Pipeline Profile / Julia  &', 'CALENDAR ENTRY:	APPOINTMENT

Description:
	Demo by Martha Janousek of Dashboard & Pipeline Profile / Julia  & Dir Rpts. - 4102

Date:		1/5/2001
Time:		9:00 AM - 10:00 AM (Central Standard Time)

Chairperson:	Outlook Migration Team

Detailed Description:');
--#
INSERT INTO email([from],[to],subject,body) VALUES('diana.seifert@enron.com', 'mark.taylor@enron.com', 'Guest access Chile', 'Hello Mark,

Justin Boyd told me that your can help me with questions regarding Chile.
We got a request for guest access through MG.
The company is called Escondida and is a subsidiary of BHP Australia.

Please advise if I can set up a guest account or not.
F.Y.I.: MG is planning to put a "in w/h Chile" contract for Copper on-line as 
soon as Enron has done the due diligence for this country.
Thanks !


Best regards

Diana Seifert
EOL PCG');
--#
INSERT INTO email([from],[to],subject,body) VALUES('enron_update@concureworkplace.com', 'mark.whitt@enron.com', '<<Concur Expense Document>> - 121001', 'The Approval status has changed on the following report:

Status last changed by: Barry L. Tycholiz
Expense Report Name: 121001
Report Total: $198.98
Amount Due Employee: $198.98
Amount Approved: $198.98
Amount Paid: $0.00
Approval Status: Approved
Payment Status: Pending


To review this expense report, click on the following link for Concur Expense.
http://expensexms.enron.com');
--#
INSERT INTO email([from],[to],subject,body) VALUES('kevin.hyatt@enron.com', '', 'Technical Support', 'Outside the U.S., please refer to the list below:

Australia:
1800 678-515
support@palm-au.com

Canada:
1905 305-6530
support@palm.com

New Zealand:
0800 446-398
support@palm-nz.com

U.K.:
0171 867 0108
eurosupport@palm.3com.com

Please refer to the Worldwide Customer Support card for a complete technical support contact list.');
--#
INSERT INTO email([from],[to],subject,body) VALUES('geoff.storey@enron.com', 'dutch.quigley@enron.com', 'RE:', 'duke contact?

 -----Original Message-----
From: 	Quigley, Dutch  
Sent:	Wednesday, October 31, 2001 10:14 AM
To:	Storey, Geoff
Subject:	RE: 

bp corp	Albert LaMore	281-366-4962

running the reports now


 -----Original Message-----
From: 	Storey, Geoff  
Sent:	Wednesday, October 31, 2001 10:10 AM
To:	Quigley, Dutch
Subject:	RE: 

give me a contact over there too
BP


 -----Original Message-----
From: 	Quigley, Dutch  
Sent:	Wednesday, October 31, 2001 9:42 AM
To:	Storey, Geoff
Subject:	

Coral	Jeff Whitnah	713-767-5374
Relaint	Steve McGinn	713-207-4000');
--#
INSERT INTO email([from],[to],subject,body) VALUES('pete.davis@enron.com', 'pete.davis@enron.com', 'Start Date: 4/22/01; HourAhead hour: 3;  <CODESITE>', 'Start Date: 4/22/01; HourAhead hour: 3;  No ancillary schedules awarded.  
Variances detected.
Variances detected in Load schedule.

    LOG MESSAGES:

PARSING FILE -->> O:\Portland\WestDesk\California Scheduling\ISO Final 
Schedules\2001042203.txt

---- Load Schedule ----
$$$ Variance found in table tblLoads.
     Details: (Hour: 3 / Preferred:   1.92 / Final:   1.89)
  TRANS_TYPE: FINAL
  LOAD_ID: PGE4
  MKT_TYPE: 2
  TRANS_DATE: 4/22/01
  SC_ID: EPMI

');
--#
INSERT INTO email([from],[to],subject,body) VALUES('john.postlethwaite@enron.com', 'john.zufferli@enron.com', 'Reference', 'John, hope things are going well up there for you. The big day is almost here for you and Jessica. I was wondering if I could use your name as a job reference if need be. I am just trying to get everything in order just in case something happens. 

John');
--#
INSERT INTO email([from],[to],subject,body) VALUES('jeffrey.shankman@enron.com', 'lschiffm@jonesday.com', 'Re:', 'I saw you called on the cell this a.m.  Sorry I missed you.  (I was in the 
shower).  I have had a shitty week--I suspect my silence (not only to you, 
but others) after our phone call is a result of the week.  I''m seeing Glen at 
11:15....talk to you');
--#
INSERT INTO email([from],[to],subject,body) VALUES('litebytz@enron.com', '', 'Lite Bytz RSVP', '
This week''s Lite Bytz presentation will feature the following TOOLZ speaker:

Richard McDougall
Solaris 8
Thursday, June 7, 2001

If you have not already signed up, please RSVP via email to litebytz@enron.com by the end of the day Tuesday, June 5, 2001.

*Remember: this is now a Brown Bag Event--so bring your lunch and we will provide cookies and drinks.

Click below for more details.

http://home.enron.com:84/messaging/litebytztoolzprint.jpg');
--#
CREATE VIRTUAL TABLE t1 USING fts3(content, tokenize porter);
--#
INSERT INTO t1(rowid, content) VALUES(1, 'running and jumping');
--#
SELECT rowid FROM t1 WHERE content MATCH 'run jump';
--#
SELECT snippet(t1) FROM t1 WHERE t1 MATCH 'run jump';
--#
INSERT INTO t1(rowid, content) 
          VALUES(2, 'abcdefghijklmnopqrstuvwyxz');
--#
SELECT rowid, snippet(t1) FROM t1 WHERE t1 MATCH 'abcdefghijqrstuvwyxz'
--#
SELECT rowid, snippet(t1) FROM t1 WHERE t1 MATCH 'abcdefghijXXXXqrstuvwyxz'
--#
INSERT INTO t1(rowid, content) 
          VALUES(3, 'The value is 123456789');
--#
SELECT rowid, snippet(t1) FROM t1 WHERE t1 MATCH '123789'
--#
SELECT rowid, snippet(t1) FROM t1 WHERE t1 MATCH '123000000789'
--#
CREATE VIRTUAL TABLE t1 USING fts3(content, tokenize=   porter);
--#
CREATE VIRTUAL TABLE t1 USING fts3(content, tokenize=   simple);
--#
CREATE VIRTUAL TABLE t1 USING fts3(content,	   tokenize =   porter);
--#
SELECT COUNT(*) FROM t1
--#
SELECT rowid FROM t1 WHERE content MATCH 'two'
--#
SELECT rowid FROM t1 WHERE content MATCH 'three'
--#
SELECT rowid FROM t1 WHERE content MATCH 'four'
--#
SELECT rowid FROM t1 WHERE content MATCH 'five'
--#
INSERT INTO t1 (rowid, content) VALUES(1, 'one');
--#
INSERT INTO t1 (rowid, content) VALUES(2, 'two');
--#
INSERT INTO t1 (rowid, content) VALUES(3, 'one two');
--#
INSERT INTO t1 (rowid, content) VALUES(4, 'three');
--#
DELETE FROM t1 WHERE rowid = 1;
--#
INSERT INTO t1 (rowid, content) VALUES(5, 'one three');
--#
INSERT INTO t1 (rowid, content) VALUES(6, 'two three');
--#
INSERT INTO t1 (rowid, content) VALUES(7, 'one two three');
--#
DELETE FROM t1 WHERE rowid = 4;
--#
INSERT INTO t1 (rowid, content) VALUES(8, 'four');
--#
INSERT INTO t1 (rowid, content) VALUES(9, 'one four');
--#
INSERT INTO t1 (rowid, content) VALUES(10, 'two four');
--#
DELETE FROM t1 WHERE rowid = 7;
--#
INSERT INTO t1 (rowid, content) VALUES(11, 'one two four');
--#
INSERT INTO t1 (rowid, content) VALUES(12, 'three four');
--#
INSERT INTO t1 (rowid, content) VALUES(13, 'one three four');
--#
DELETE FROM t1 WHERE rowid = 10;
--#
INSERT INTO t1 (rowid, content) VALUES(14, 'two three four');
--#
INSERT INTO t1 (rowid, content) VALUES(15, 'one two three four');
--#
INSERT INTO t1 (rowid, content) VALUES(16, 'five');
--#
DELETE FROM t1 WHERE rowid = 13;
--#
INSERT INTO t1 (rowid, content) VALUES(17, 'one five');
--#
INSERT INTO t1 (rowid, content) VALUES(18, 'two five');
--#
INSERT INTO t1 (rowid, content) VALUES(19, 'one two five');
--#
DELETE FROM t1 WHERE rowid = 16;
--#
INSERT INTO t1 (rowid, content) VALUES(20, 'three five');
--#
INSERT INTO t1 (rowid, content) VALUES(21, 'one three five');
--#
INSERT INTO t1 (rowid, content) VALUES(22, 'two three five');
--#
DELETE FROM t1 WHERE rowid = 19;
--#
DELETE FROM t1 WHERE rowid = 22;
--#
SELECT rowid FROM t1 WHERE content MATCH 'update'
--#
UPDATE t1 SET content = 'update one three' WHERE rowid = 1;
--#
UPDATE t1 SET content = 'update two five' WHERE rowid = 8;
--#
UPDATE t1 SET content = 'update' WHERE rowid = 15;
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'something'
--#
SELECT rowid FROM t1 WHERE t1 MATCH '-this something'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'this -something'
--#
SELECT rowid FROM t1 WHERE t1 MATCH '"this something"'
--#
SELECT rowid FROM t1 WHERE t1 MATCH '"something is"'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'something OR this'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'this OR something'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'something this'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'this something'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'this OR also'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'also OR this'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'something OR nothing'
--#
SELECT rowid FROM t1 WHERE t1 MATCH '-this -something'
--#
INSERT INTO t1 (rowid, content) VALUES(1, 'this is a test');
--#
INSERT INTO t1 (rowid, content) VALUES(2, 'also a test');
--#
INSERT INTO t1 (rowid, content) VALUES(1, 'one')
--#
SELECT content FROM t1 WHERE rowid = 1
--#
SELECT content FROM t1 WHERE rowid = 2
--#
SELECT content FROM t1 WHERE rowid = 3
--#
SELECT content FROM t1 WHERE rowid = 4
--#
SELECT content FROM t1 WHERE rowid = 5
--#
PRAGMA encoding = "UTF-16le";
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'hello';
--#
CREATE VIRTUAL TABLE two.t2 USING fts3(content);
--#
INSERT INTO t2 (rowid, content) VALUES(1, 'hello world');
--#
INSERT INTO t2 (rowid, content) VALUES(2, 'hello there');
--#
INSERT INTO t2 (rowid, content) VALUES(3, 'cruel world');
--#
SELECT rowid FROM t2 WHERE t2 MATCH 'hello';
--#
CREATE VIRTUAL TABLE two.t3 USING fts3(content);
--#
INSERT INTO two.t3 (rowid, content) VALUES(2, 'hello there');
--#
INSERT INTO two.t3 (rowid, content) VALUES(3, 'cruel world');
--#
SELECT rowid FROM two.t3 WHERE t3 MATCH 'hello';
--#
CREATE VIRTUAL TABLE t3 USING fts3(content);
--#
INSERT INTO t3 (rowid, content) VALUES(1, 'hello world');
--#
INSERT INTO t1 (rowid, content) VALUES(1, 'hello world');
--#
INSERT INTO t1 (rowid, content) VALUES(2, 'hello there');
--#
INSERT INTO t1 (rowid, content) VALUES(3, 'cruel world');
--#
INSERT INTO t1 (rowid, content) VALUES(4, 'false world');
--#
INSERT INTO t1 (rowid, content) VALUES(5, 'false door');
--#
COMMIT TRANSACTION;
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'world';
--#
INSERT INTO t1 (rowid, content) VALUES(6, 'another world');
--#
INSERT INTO t1 (rowid, content) VALUES(7, 'another test');
--#
INSERT INTO t1 (rowid, content) VALUES(8, 'second world');
--#
INSERT INTO t1 (rowid, content) VALUES(9, 'second sight');
--#
ROLLBACK TRANSACTION;
--#
INSERT INTO t1 (rowid, content) VALUES(10, 'second world');
--#
INSERT INTO t1 (rowid, content) VALUES(11, 'second sight');
--#
INSERT INTO t1 (rowid, content) VALUES(12, 'third world');
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'third';
--#
INSERT INTO t1 (rowid, content) VALUES(13, 'third dimension');
--#
CREATE TABLE x (c);
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'dimension';
--#
SELECT rowid, length(snippet(t4)) FROM t4 WHERE t4 MATCH 'target'
--#
CREATE VIRTUAL TABLE t4 USING fts3(content)
--#
SELECT COUNT(col_a), COUNT(col_b), COUNT(*) FROM t1;
--#
DELETE FROM t1 WHERE rowid = 2;
--#
DELETE FROM t1 WHERE rowid = 3;
--#
CREATE VIRTUAL TABLE t1 USING fts3(col_a, col_b);
--#
INSERT INTO t1(rowid, col_a, col_b) VALUES(1, 'testing', 'testing');
--#
INSERT INTO t1(rowid, col_a, col_b) VALUES(2, 'only a', null);
--#
INSERT INTO t1(rowid, col_a, col_b) VALUES(3, null, 'only b');
--#
INSERT INTO t1(rowid, col_a, col_b) VALUES(4, null, null);
--#
CREATE VIRTUAL TABLE ft USING fts3(x)
--#
INSERT INTO ft VALUES(NULL)
--#
INSERT INTO ft SELECT * FROM ft
--#
UPDATE ft SET x = 'abc' || rowid
--#
SELECT count(*) FROM ft WHERE x MATCH 'abc*'
--#
SELECT offsets(t3) as o FROM t3 WHERE t3 MATCH 'l*'
--#
SELECT snippet(t5, '[', ']') FROM t5 WHERE t5 MATCH 'the'
--#
CREATE VIRTUAL TABLE t7 USING FTS4;
--#
INSERT INTO t7 VALUES('coined by a German clinician');
--#
SELECT count(*) FROM sqlite_master WHERE name LIKE 't7%';
--#
SELECT count(*) FROM sqlite_master WHERE name LIKE 't8%';
--#
SELECT rowid, snippet(t1) FROM t1 WHERE c MATCH 'four';
--#
SELECT rowid, snippet(t1) FROM t1 WHERE b MATCH 'four';
--#
SELECT rowid, snippet(t1) FROM t1 WHERE a MATCH 'four';
--#
SELECT tbl_name FROM sqlite_master WHERE type = 'table'
--#
ALTER TABLE t1 RENAME to fts_t1;
--#
SELECT rowid, snippet(fts_t1) FROM fts_t1 WHERE a MATCH 'four';
--#
INSERT INTO fts_t1(a, b, c) VALUES('one two three', 'one four', 'one two');
--#
SELECT rowid, snippet( fts_t1 ) FROM fts_t1 WHERE a MATCH 'four';
--#
SELECT a FROM fts_t1
--#
SELECT a, b, c FROM fts_t1 WHERE c MATCH 'four';
--#
CREATE VIRTUAL TABLE t1 USING fts3(a, b, c);
--#
INSERT INTO t1(a, b, c) VALUES('one three four', 'one four', 'one two');
--#
SELECT a, b, c FROM t1 WHERE c MATCH 'two';
--#
CREATE VIRTUAL TABLE aux.t1 USING fts3(a, b, c);
--#
INSERT INTO aux.t1(a, b, c) VALUES(
      'neung song sahm', 'neung see', 'neung see song'
    );
--#
SELECT a, b, c FROM aux.t1 WHERE a MATCH 'song';
--#
ALTER TABLE aux.t1 RENAME TO t2
--#
SELECT a, b, c FROM t2 WHERE a MATCH 'song';
--#
CREATE VIRTUAL TABLE t4 USING fts3;
--#
INSERT INTO t4 VALUES('the quick brown fox');
--#
INSERT INTO t4 VALUES('jumped over the');
--#
INSERT INTO t5 VALUES('lazy dog');
--#
INSERT INTO t5 VALUES('Down came a jumbuck to drink at that billabong');
--#
ALTER TABLE t5 RENAME TO t6;
--#
INSERT INTO t6 VALUES('Down came the troopers, one, two, three');
--#
CREATE TABLE t1_segdir(a, b, c);
--#
ALTER TABLE fts_t1 RENAME to t1;
--#
INSERT INTO t1(a, b, c) VALUES('one three four', 'one four', 'one four two');
--#
CREATE VIRTUAL TABLE x1 USING fts3(name,TOKENIZE icu en_US);
--#
insert into x1 (name) values (NULL);
--#
delete from x1;
--#
SELECT fts3_tokenizer('blah', fts3_tokenizer('simple')) IS NULL;
--#
CREATE VIEW v110(x) AS
      SELECT fts3_tokenizer('tok110', fts3_tokenizer('simple')) IS NULL;
--#
SELECT * FROM v110;
--#
CREATE TABLE t110(a,b);
--#
CREATE TRIGGER r110 AFTER INSERT ON t110 BEGIN
      SELECT fts3_tokenizer('tok110', fts3_tokenizer('simple')) IS NULL;
  END;
--#
INSERT INTO t110(a,b) VALUES(1,2);
--#
SELECT * FROM t110;
--#
CREATE VIRTUAL TABLE t3 USING fts4(tokenize="");
--#
CREATE VIRTUAL TABLE t3 USING fts4(tokenize=);
--#
CREATE VIRTUAL TABLE t3 USING fts4(tokenize="   ");
--#
SELECT fts3_tokenizer(NULL);
--#
SELECT fts3_tokenizer(NULL, X'1234567812345678');
--#
SELECT fts3_tokenizer(NULL, X'12345678');
--#
SELECT fts3_tokenizer('blah') == fts3_tokenizer('simple');
--#
INSERT INTO t1(content) VALUES('There was movement at the station');
--#
INSERT INTO t1(content) VALUES('For the word has passed around');
--#
INSERT INTO t1(content) VALUES('That the colt from ol regret had got');
--#
SELECT content FROM t1 WHERE content MATCH 'movement'
--#
SELECT fts3_tokenizer_test('simple', 'I don''t see how');
--#
SELECT fts3_tokenizer_test('porter', 'I don''t see how');
--#
SELECT fts3_tokenizer_test('icu', 'I don''t see how');
--#
SELECT fts3_tokenizer_internal_test()
--#
CREATE VIRTUAL TABLE t1 USING fts3(content, tokenize blah);
--#
SELECT fts3_tokenizer('nosuchtokenizer');
--#
INSERT INTO t1(docid, x) VALUES(-2, 'a b c d e f g h i j k');
--#
INSERT INTO t1(docid, x) VALUES(-1, 'b c d e f g h i j k a');
--#
INSERT INTO t1(docid, x) VALUES(0, 'c d e f g h i j k a b');
--#
INSERT INTO t1(docid, x) VALUES(1, 'd e f g h i j k a b c');
--#
INSERT INTO t1(docid, x) VALUES(2, 'e f g h i j k a b c d');
--#
INSERT INTO t1(docid, x) VALUES(3, 'f g h i j k a b c d e');
--#
INSERT INTO t1(docid, x) VALUES(4, 'a c e g i k');
--#
INSERT INTO t1(docid, x) VALUES(5, 'a d g j');
--#
INSERT INTO t1(docid, x) VALUES(6, 'c a b');
--#
SELECT docid FROM t1 WHERE t1 MATCH 'on* NEAR/3 fi*'
--#
INSERT INTO t1(t1) VALUES('optimize')
--#
UPDATE t1_stat SET value=x'' WHERE id=0
--#
CREATE VIRTUAL TABLE t1 USING fts4;
--#
INSERT INTO t1 VALUES('one two three four');
--#
INSERT INTO t1 VALUES('three four five six');
--#
INSERT INTO t1 VALUES('one three five seven');
--#
CREATE VIRTUAL TABLE terms USING fts4aux(t1);
--#
SELECT term, documents, occurrences FROM terms WHERE col = '*';
--#
INSERT INTO t1 VALUES('one one one three three three');
--#
INSERT INTO t1 VALUES('a b a b a b a');
--#
DROP TABLE terms;
--#
CREATE VIRTUAL TABLE x1 USING fts4(x);
--#
INSERT INTO x1(x1) VALUES('nodesize=24');
--#
CREATE VIRTUAL TABLE terms USING fts4aux(x1);
--#
CREATE VIEW terms_v AS 
  SELECT term, documents, occurrences FROM terms WHERE col = '*';
--#
INSERT INTO x1 VALUES('braes brag bragged bragger bragging');
--#
INSERT INTO x1 VALUES('brags braid braided braiding braids');
--#
INSERT INTO x1 VALUES('brain brainchild brained braining brains');
--#
INSERT INTO x1 VALUES('brainstem brainstems brainstorm brainstorms');
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE term='braid'
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE +term='braid'
--#
SELECT * FROM terms_v WHERE term='braid'
--#
SELECT * FROM terms_v WHERE +term='braid'
--#
SELECT * FROM terms_v WHERE term='breakfast'
--#
SELECT * FROM terms_v WHERE +term='breakfast'
--#
SELECT * FROM terms_v WHERE term='cba'
--#
SELECT * FROM terms_v WHERE +term='cba'
--#
SELECT * FROM terms_v WHERE term='abc'
--#
SELECT * FROM terms_v WHERE +term='abc'
--#
SELECT * FROM terms WHERE term=NULL
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE term>'brain'
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE +term>'brain'
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE term<'brain'
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE +term<'brain'
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE term BETWEEN 'brags' AND 'brain'
--#
EXPLAIN QUERY PLAN SELECT * FROM terms WHERE +term BETWEEN 'brags' AND 'brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE term>'brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE +term>'brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE term>='brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE +term>='brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE term>='abc'
--#
SELECT term, documents, occurrences FROM terms_v WHERE +term>='abc'
--#
SELECT term, documents, occurrences FROM terms_v WHERE term>='brainstorms'
--#
SELECT * FROM terms_v WHERE term>'brainstorms'
--#
SELECT * FROM terms_v WHERE term>'cba'
--#
SELECT term, documents, occurrences FROM terms_v WHERE term<'brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE +term<'brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE term<='brain'
--#
SELECT term, documents, occurrences FROM terms_v WHERE +term<='brain'
--#
SELECT term, documents, occurrences FROM terms_v 
  WHERE rec('cnt', term) AND term BETWEEN 'brags' AND 'brain'
--#
SELECT term, documents, occurrences FROM terms_v 
  WHERE rec('cnt', term) AND +term BETWEEN 'brags' AND 'brain'
--#
SELECT term, documents, occurrences FROM terms_v 
  WHERE rec('cnt', term) AND term > 'brags' AND term < 'brain'
--#
SELECT term, documents, occurrences FROM terms_v 
  WHERE rec('cnt', term) AND +term > 'brags' AND +term < 'brain'
--#
CREATE VIRTUAL TABLE t2 USING fts4;
--#
CREATE VIRTUAL TABLE terms3 USING fts4aux(does_not_exist)
--#
CREATE TABLE x2(y);
--#
CREATE TABLE x3(y);
--#
CREATE INDEX i1 ON x3(y);
--#
INSERT INTO x1 VALUES('a b c d e');
--#
INSERT INTO x1 VALUES('f g h i j');
--#
INSERT INTO x1 VALUES('k k l l a');
--#
INSERT INTO x2 SELECT term FROM terms WHERE col = '*';
--#
INSERT INTO x3 SELECT term FROM terms WHERE col = '*';
--#
CREATE VIRTUAL TABLE "abc '!' def" USING fts4(x, y);
--#
INSERT INTO "abc '!' def" VALUES('XX', 'YY');
--#
CREATE VIRTUAL TABLE terms3 USING fts4aux("abc '!' def");
--#
SELECT * FROM terms3;
--#
CREATE VIRTUAL TABLE "%%^^%%" USING fts4aux('abc ''!'' def');
--#
SELECT * FROM "%%^^%%";
--#
CREATE VIRTUAL TABLE ft1 USING fts4(x, y);
--#
INSERT INTO ft1 VALUES('a b', 'c d');
--#
INSERT INTO ft1 VALUES('e e', 'c d');
--#
INSERT INTO ft1 VALUES('a a', 'b b');
--#
CREATE VIRTUAL TABLE temp.aux1 USING fts4aux(main, ft1);
--#
SELECT * FROM aux1;
--#
ATTACH 'test.db2' AS att;
--#
CREATE VIRTUAL TABLE att.ft1 USING fts4(x, y);
--#
INSERT INTO att.ft1 VALUES('v w', 'x y');
--#
INSERT INTO att.ft1 VALUES('z z', 'x y');
--#
INSERT INTO att.ft1 VALUES('v v', 'w w');
--#
CREATE VIRTUAL TABLE temp.aux2 USING fts4aux(att, ft1);
--#
SELECT * FROM aux2;
--#
CREATE VIRTUAL TABLE terms2 USING fts4aux;
--#
CREATE VIRTUAL TABLE terms2 USING fts4aux(t2, t2);
--#
SELECT * FROM terms3
--#
SELECT * FROM terms3 WHERE term = 'abc'
--#
INSERT INTO terms VALUES(1,2,3);
--#
DELETE FROM terms
--#
UPDATE terms set documents = documents+1;
--#
SELECT * FROM terms_v WHERE rec('cnt', term) AND term='braid'
--#
SELECT * FROM terms_v WHERE rec('cnt', term) AND +term='braid'
--#
SELECT * FROM terms_v WHERE rec('cnt', term) AND term='breakfast'
--#
SELECT * FROM terms_v WHERE rec('cnt', term) AND +term='breakfast'
--#
SELECT * FROM terms WHERE rec('cnt', term) AND term>'brain'
--#
SELECT * FROM terms WHERE rec('cnt', term) AND +term>'brain'
--#
SELECT * FROM terms WHERE rec('cnt', term) AND term<'brain'
--#
SELECT * FROM terms WHERE rec('cnt', term) AND +term<'brain'
--#
SELECT term, documents, occurrences FROM terms 
    WHERE rec('cnt', term) AND term BETWEEN 'brags' AND 'brain'
--#
SELECT term, documents, occurrences FROM terms 
    WHERE rec('cnt', term) AND +term BETWEEN 'brags' AND 'brain'
--#
DETACH att
--#
CREATE VIRTUAL TABLE att.aux3 USING fts4aux(main, ft1)
--#
SELECT * FROM aux2
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, languageid=l);
--#
INSERT INTO t1(a, b, l) VALUES
    ('zero zero', 'zero zero', 0),
    ('one two', 'three four', 1),
    ('five six', 'seven eight', 2)
  ;
--#
SELECT term, documents, occurrences, languageid FROM terms WHERE col = '*';
--#
SELECT * FROM terms;
--#
SELECT * FROM terms WHERE languageid='';
--#
SELECT * FROM terms WHERE languageid=-1;
--#
SELECT * FROM terms WHERE languageid=9223372036854775807;
--#
SELECT * FROM terms WHERE languageid=-9223372036854775808;
--#
SELECT * FROM terms WHERE languageid=NULL;
--#
SELECT term, documents, occurrences, languageid 
  FROM terms WHERE col = '*' AND languageid=1;
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE languageid=1;
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE languageid=1 AND term='zero'
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE languageid='1' AND term='two'
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE languageid='+1' AND term>'four'
--#
SELECT term, documents, occurrences, languageid 
  FROM terms WHERE col = '*' AND languageid=2;
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE languageid=2;
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE languageid=2 AND term='five';
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE term='five' AND languageid=2
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE term>='seven' AND languageid=2
--#
SELECT term, col, documents, occurrences, languageid 
  FROM terms WHERE term>='e' AND term<'seven' AND languageid=2
--#
CREATE VIRTUAL TABLE ft USING fts3();
--#
INSERT INTO ft VALUES('a_234567890123456789');
--#
INSERT INTO ft VALUES('b_234567890123456789');
--#
INSERT INTO ft VALUES('c_234567890123456789');
--#
CREATE VIRTUAL TABLE t2 USING fts4aux(ft);
--#
SELECT term FROM t2 WHERE term=X'625f323334353637383930313233343536373839';
--#
SELECT term FROM t2 WHERE term<X'625f003334353637383930313233343536373839';
--#
SELECT term FROM t2 WHERE term=X'625f003334353637383930313233343536373839';
--#
SELECT rowid FROM t1 WHERE c MATCH 'this';
--#
SELECT rowid FROM t2 WHERE c MATCH 'lorem';
--#
SELECT snippet(t3) FROM t3 WHERE t3 MATCH 'test';
--#
SELECT * FROM t3 WHERE rowid = 1;
--#
INSERT INTO t3 VALUES ('another test');
--#
SELECT rowid FROM t4 WHERE rowid <> docid;
--#
SELECT * FROM t4 WHERE rowid = 1;
--#
SELECT docid, * FROM t4 WHERE rowid = 1;
--#
SELECT docid, * FROM t4 WHERE docid = 1;
--#
INSERT INTO t4 VALUES ('another test');
--#
INSERT INTO t4 (docid, c) VALUES (10, 'yet another test');
--#
SELECT * FROM t4 WHERE docid = 10;
--#
INSERT INTO t4 (docid, c) VALUES (12, 'still testing');
--#
SELECT * FROM t4 WHERE docid = 12;
--#
SELECT docid FROM t4 WHERE t4 MATCH 'testing'
--#
UPDATE t4 SET docid = 14 WHERE docid = 12;
--#
SELECT docid FROM t4 WHERE t4 MATCH 'testing';
--#
SELECT * FROM t4 WHERE rowid = 14;
--#
SELECT * FROM t4 WHERE rowid = 12;
--#
SELECT docid FROM t4 WHERE t4 MATCH 'still';
--#
INSERT INTO t4 (rowid, docid, c) VALUES (14, 15, 'bad test');
--#
SELECT * FROM t4 WHERE docid = 14;
--#
CREATE VIRTUAL TABLE t1 USING fts3(c);
--#
INSERT INTO t1 (c) VALUES('this is a test');
--#
INSERT INTO t1 (c) VALUES('that was a test');
--#
INSERT INTO t1 (c) VALUES('this is fun');
--#
DELETE FROM t1 WHERE c = 'that was a test';
--#
CREATE VIRTUAL TABLE t2 USING fts3(c)
--#
CREATE VIRTUAL TABLE t3 USING fts3(c);
--#
INSERT INTO t3 (c) VALUES('this is a test');
--#
INSERT INTO t3 (c) VALUES('that was a test');
--#
INSERT INTO t3 (c) VALUES('this is fun');
--#
DELETE FROM t3 WHERE c = 'that was a test';
--#
CREATE VIRTUAL TABLE t4 USING fts3(c);
--#
INSERT INTO t4 (c) VALUES('this is a test');
--#
INSERT INTO t4 (c) VALUES('that was a test');
--#
INSERT INTO t4 (c) VALUES('this is fun');
--#
DELETE FROM t4 WHERE c = 'that was a test';
--#
SELECT level, idx FROM t1_segdir ORDER BY level, idx;
--#
SELECT OFFSETS(t1) FROM t1
     WHERE t1 MATCH 'this OR that OR was OR a OR is OR test' ORDER BY docid;
--#
INSERT INTO t1 (docid, c) VALUES (1, 'This is a test');
--#
INSERT INTO t1 (docid, c) VALUES (2, 'That was a test');
--#
INSERT INTO t1 (docid, c) VALUES (3, 'This is a test');
--#
DELETE FROM t1 WHERE docid = 1;
--#
DELETE FROM t1 WHERE docid IN (1,3);
--#
DROP TABLE IF EXISTS t1old;
--#
ALTER TABLE t1 RENAME TO t1old;
--#
INSERT INTO t1 (docid, c) SELECT docid, c FROM t1old;
--#
DROP TABLE t1old;
--#
INSERT INTO t1 VALUES('one two three', 'two four six');
--#
SELECT a, b FROM t1;
--#
SELECT c0a, c1b FROM t1_content;
--#
INSERT INTO t1 VALUES('three six nine', 'four eight twelve');
--#
SELECT a, b FROM t1 WHERE docid = 2
--#
SELECT a, b FROM t1 WHERE t1 MATCH 'two'
--#
SELECT c0a, c1b FROM t1_content
--#
CREATE VIRTUAL TABLE t2 USING fts4(x, compress=zip)
--#
CREATE VIRTUAL TABLE t2 USING fts4(x, uncompress=unzip)
--#
CREATE VIRTUAL TABLE t1 USING fts3(x);
--#
INSERT INTO t1(rowid, x) VALUES(1, 'a b c d');
--#
INSERT INTO t1(rowid, x) VALUES(2, 'e f g h');
--#
CREATE TABLE source(a, b);
--#
INSERT INTO source VALUES(4, 'z');
--#
INSERT INTO source VALUES(2, 'y');
--#
INSERT INTO t1 VALUES('a b c');
--#
INSERT INTO t1 VALUES('x y z');
--#
CREATE VIRTUAL TABLE t3 USING fts4;
--#
REPLACE INTO t3(docid, content) VALUES (1, 'one two');
--#
SELECT quote(matchinfo(t3, 'na')) FROM t3 WHERE t3 MATCH 'one'
--#
REPLACE INTO t3(docid, content) VALUES (2, 'one two three four');
--#
SELECT quote(matchinfo(t3, 'na')) FROM t3 WHERE t3 MATCH 'four'
--#
REPLACE INTO t3(docid, content) VALUES (1, 'one two three four five six');
--#
SELECT quote(matchinfo(t3, 'na')) FROM t3 WHERE t3 MATCH 'six'
--#
UPDATE OR REPLACE t3 SET docid = 2 WHERE docid=1;
--#
UPDATE OR REPLACE t3 SET docid = 3 WHERE docid=2;
--#
REPLACE INTO t3(docid, content) VALUES (3, 'one two');
--#
REPLACE INTO t3(docid, content) VALUES(NULL,'one two three four');
--#
REPLACE INTO t3(docid, content) VALUES(NULL,'one two three four five six');
--#
SELECT docid FROM t3;
--#
UPDATE OR REPLACE t3 SET docid = 5, content='three four' WHERE docid = 4;
--#
SELECT * FROM t0 WHERE t0 MATCH 'abc';
--#
INSERT INTO t0(t0) VALUES('integrity-check');
--#
CREATE VIRTUAL TABLE t01 USING fts4;
--#
INSERT INTO t01 VALUES('a b c');
--#
SELECT * FROM t01 WHERE t01 MATCH 'b';
--#
INSERT INTO t01(t01) VALUES('integrity-check');
--#
CREATE VIRTUAL TABLE t02 USING fts4;
--#
INSERT INTO t01 VALUES('1 1 1');
--#
INSERT INTO t02 VALUES('2 2 2');
--#
INSERT INTO t02 VALUES('a b c');
--#
CREATE TABLE A(ID INTEGER PRIMARY KEY, AnotherID INTEGER, Notes TEXT);
--#
CREATE VIRTUAL TABLE AFTS USING FTS4 (Notes);
--#
CREATE TRIGGER A_DeleteTrigger AFTER DELETE ON A FOR EACH ROW BEGIN 
    DELETE FROM AFTS WHERE rowid=OLD.ID; 
  END;
--#
CREATE TABLE B(ID INTEGER PRIMARY KEY,Notes TEXT);
--#
CREATE VIRTUAL TABLE BFTS USING FTS3 (Notes);
--#
CREATE TRIGGER B_DeleteTrigger AFTER DELETE ON B FOR EACH ROW BEGIN 
    DELETE FROM BFTS WHERE rowid=OLD.ID; 
  END;
--#
DELETE FROM A WHERE AnotherID=1;
--#
DELETE FROM B WHERE ID=1;
--#
INSERT INTO t1(docid, x) VALUES(0, 'a b c');
--#
INSERT INTO t1(docid, x) VALUES(1, 'a b c');
--#
REPLACE INTO t1(docid, x) VALUES('zero', 'd e f');
--#
CREATE VIRTUAL TABLE t0 USING fts4;
--#
INSERT INTO t0(rowid, content) SELECT
      1, 'abc' UNION ALL SELECT
      2, 'def' UNION ALL SELECT
      1, 'ghi';
--#
INSERT INTO t1(rowid, x) VALUES(3, 'i j k l');
--#
DROP TABLE fts3check;
--#
DROP TABLE temp.fts3check2;
--#
DROP TABLE temp.fts3check3;
--#
CREATE VIRTUAL TABLE t1 USING fts3;
--#
INSERT INTO t1 VALUES('hello');
--#
INSERT INTO t1 VALUES('world');
--#
INSERT INTO t1(t1) VALUES('nodesize=24');
--#
CREATE VIRTUAL TABLE f USING fts3(a);
--#
INSERT INTO f(f) VALUES('nodesize=24');
--#
INSERT INTO f VALUES('abcdefghijklmnopqrstuvwxyz0123456789');
--#
INSERT INTO f VALUES('abcdefghijklmnopqrstuvwxyz012345678X');
--#
SELECT count(*) FROM f_segments;
--#
UPDATE f_segments SET block = (
    SELECT block FROM f_segments WHERE blockid=1
  ) WHERE blockid=2
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'hello'
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'world'
--#
UPDATE t1_segdir SET root = X'FFFFFFFFFFFFFFFF';
--#
UPDATE t1_stat SET value = X'0000';
--#
SELECT matchinfo(t1, 'nxa') FROM t1 WHERE t1 MATCH 't*';
--#
UPDATE t1_stat SET value = NULL;
--#
CREATE VIRTUAL TABLE f using fts3(a,b);
--#
CREATE TABLE f_stat(id INTEGER PRIMARY KEY, value BLOB);
--#
INSERT INTO f_segdir VALUES (2000, 0,0,0, '16', '');
--#
INSERT INTO f_segdir VALUES (1999, 0,0,0, '0 18',
                               x'000131030102000103323334050101010200');
--#
INSERT INTO f_segments (blockid) values (16);
--#
INSERT INTO f_segments values (0, x'');
--#
INSERT INTO f_stat VALUES (1,x'cf0f01');
--#
INSERT INTO f(f) VALUES ('merge=1');
--#
CREATE VIRTUAL TABLE f USING fts3(a,b);
--#
INSERT INTO f_segdir VALUES (0,0,1,0,'0 0',x'01010101020101');
--#
SELECT  matchinfo( f , 'pcx')  FROM f WHERE b MATCH x'c533';
--#
INSERT INTO f(f) VALUES('merge=2,2');
--#
INSERT INTO t1 VALUES('one')
--#
INSERT INTO t1 VALUES('two')
--#
INSERT INTO t1 VALUES('three')
--#
INSERT INTO t1 VALUES('four')
--#
CREATE VIRTUAL TABLE t2 USING FTS3(a, b);
--#
INSERT INTO t2(t2) VALUES('nodesize=32')
--#
SELECT count(*) FROM t2_segments
--#
SELECT * FROM t2 WHERE t2 MATCH 'a*'
--#
SELECT rowid, length(block), block FROM t2_segments
--#
SELECT rowid, length(root), root FROM t2_segdir
--#
SELECT quote(root) from t1_segdir;
--#
UPDATE t1_segdir SET root = X'00036F6E650EFFFFFFFFFFFFFFFFFFFFFFFF0200';
--#
SELECT quote(root) from t2_segdir;
--#
CREATE VIRTUAL TABLE ft USING fts3;
--#
INSERT INTO ft VALUES('aback');
--#
INSERT INTO ft VALUES('abaft');
--#
INSERT INTO ft VALUES('abandon');
--#
SELECT quote(root) FROM ft_segdir;
--#
UPDATE ft_segdir SET root = blob(
    '0005616261636B03010200 FFFFFFFF0702 66740302020003046E646F6E03030200'
  );
--#
INSERT INTO ft(ft) VALUES('nodesize=32');
--#
INSERT INTO ft(ft) VALUES('merge=1,4');
--#
SELECT count(*) FROM ft_segdir;
--#
SELECT count(*) FROM ft_segments;
--#
SELECT quote(block) FROM ft_segments WHERE blockid=2
--#
UPDATE ft_segments SET block = 
    blob('00056162633130031F0200 FFFFFFFF07FF55 66740302020003046E646F6E03030200')
    WHERE blockid=2;
--#
UPDATE ft_segments SET block = 
    blob('00056162633130031F0200 02FFFFFFFF07 66740302020003046E646F6E03030200')
    WHERE blockid=2;
--#
UPDATE ft_segments SET block = 
    blob('00056162633130031F0200 0202 6674 FFFFFF070302020003046E646F6E030200')
    WHERE blockid=2;
--#
SELECT quote(root) FROM ft_segdir
--#
UPDATE ft_segdir 
  SET root = blob('0101056162633132FFFFFFFF070236030132030136');
--#
CREATE VIRTUAL TABLE t1 USING fts3();
--#
INSERT INTO t1 VALUES('one two three');
--#
UPDATE t1_segdir SET start_block = 1;
--#
CREATE VIRTUAL TABLE Table0 USING fts3();
--#
INSERT INTO Table0_segdir VALUES(1,NULL,1,NULL,NULL,NULL);
--#
SELECT count(*) FROM t1 WHERE t1 MATCH '"json1 enable"';
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<10)
    INSERT INTO t1(a) SELECT randomblob(3000) FROM c;
--#
CREATE VIRTUAL TABLE t1 USING fts3(a, content="");
--#
INSERT INTO t1_segdir VALUES(0,0,0,0,'0 665',X'000261640303040002086970697363696e670301080001056c6971756103020c00050269700304040001036d65740301060001036e6a6d03080900010375746503050300000663696c6c756d0306020001066f6d6d6f646f0304070002096e736563746574757203010700050471756174030408000104756c7061030804000207706964617461740307050000086465736572756e740308070001016f0302030002036c6f720601040004050005016506020a00040300010375697303050200000265610304060001066975736d6f640302040001036c69740301090001036e696d13030300010373736503050b0002017403080b0001017403020900010175030604000101780304050002076365707465757203070100020a65726369746174696f6e030309000006667567696174030605000002696403080a0001016e070506040003030002086369646964756e740302060001047073756d030103000104727572650305040000066c61626f7265030208000502697303030b000502756d03080c0001046f72656d0301020000056d61676e6103020b000104696e696d0303050001056f6c6c69740308080000046e6973690304020001026f6e0307060002057374727564030308000104756c6c610306060000086f636361656361740307040001066666696369610308060000087061726961747572030607000107726f6964656e740307070000037175690308050003017303030700000d726570726568656e6465726974030507000003736564030202000103696e7403070300020174030105000103756e7403080200000674656d706f72030205000007756c6c616d636f03030a0001017409020700010200010300000576656c697403050a0002046e69616d0303060001086f6c75707461746503050900');
--#
SELECT quote(matchinfo(t1, t1 ))==0 FROM t1 WHERE t1 MATCH 'e*';
--#
INSERT INTO t1(t1) SELECT x FROM t2;
--#
UPDATE t1 SET b=quote(zeroblob(200)) WHERE a MATCH 'thread*';
--#
SELECT count(*) FROM (
    SELECT t1, (t1) FROM t1 WHERE b MATCH 'x'
  )
--#
UPDATE t1 SET b=a;
--#
CREATE VIRTUAL TABLE t1 USING fts3(a,b,c);
--#
INSERT INTO t1_segdir VALUES(0,0,0,0,'0 592',X'00016dcb048ce6fbd3b2d68bfebf0101020200808080808080808020010202008080808080808080100102020080808080808080800801020200808080808080808004010202008080808080808080020102020080808080808080800101020200808080808080804001020200808080808080802001020200808080808080801001020200808080808080800801020200808080808080800401020200808080808080800201020200808080808080800101020200808080808080400102020080808080808020010202008080808080801001020200808080808080080102020080808080808004010202008080808080800201020200808080808080010102020080808080804001020200808080808020010202008080808080100102020080808080800801020200808080808004010202008080808080020102020080808080800101020200808080804001020200808080802001020200808080801001020200808080800801020200808080800401020200808080800201020200808080800101020200808080400102020080808020010202008080801001020200808080080102020080808004010202008080800201020200808080010102020080804001020200808020010202008080100102020080800801020200808004010202008080020102020080800101020200804001020200802001020200801001020200800801020200800401020200800201020200800101020200400102020020010202001001020200080102020004010202000201020200010102020001010202008080808080808080800101020200');
--#
INSERT INTO t1_segdir VALUES(0,1,0,0,'0 18',X'00026d6d0d8ee6fbd3b2d68bfe7f01020200');
--#
INSERT INTO f VALUES (1, '1234');
--#
INSERT INTO f_segdir VALUES (1,255,0,0,'1 255',x'00');
--#
UPDATE f_segdir SET level = 0 WHERE level IN (
    SELECT level FROM f_segdir LIMIT 1 OFFSET 1
  );
--#
INSERT INTO f_segdir VALUES (255,249,0,121,'0 0',x'00');
--#
INSERT INTO f_content VALUES (255,0,x'ff');
--#
INSERT INTO f_segdir VALUES (1,255,16,0,'1 255',x'00');
--#
INSERT INTO f_segdir VALUES (1,255,0,0,'1 255',x'0001ff000001ff000001ff000001ff000001ff00c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5bec5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5c5');
--#
CREATE TABLE 'f_stat'(id INTEGER PRIMARY KEY, value BLOB);
--#
INSERT INTO f_stat VALUES (1,x'11014101000101c5c5014b010164c5014b010101c50101c5c5010201010101014101000101c5c5014b010101c5014b010101c50101c5c501010100c50101c5c5010101010101e40201010101014101000201010101014101000101010201010101014101000101c5c503b5fefefe3afeffffc5c5c5c50101010101010201010101014101adadadadadadadadadadadad91adadadadadadadad0101c50101c5c501f9ffffffffffffffff0001010102010101010140f5000101c5c5014b010101c50101c5c501010101e6010201010101014101000101c5c5014b010101c50101c5c5010101114b0101c5c50101010a0101020101e60101');
--#
INSERT INTO f_segdir VALUES (28,0,0,0,'0 0',x'00');
--#
INSERT INTO f_segdir VALUES (0,241,0,0,'0 0',x'0001000030310000f1');
--#
CREATE VIRTUAL TABLE t0 USING fts3(
    col0 INTEGER PRIMARY KEY,
    col1 VARCHAR(8),
    col2 BINARY,
    col3 BINARY
  );
--#
INSERT INTO t0_content VALUES(1,1,'1234','aaaa','bbbb');
--#
INSERT INTO t0_segdir VALUES(0,0,0,0,'0 42',X'000131030782000103323334050101010200000461616161050101020200000462626262050101030200');
--#
CREATE VIRTUAL TABLE t0 USING fts3(col0 INTEGER PRIMARY KEY, col1, col2 ,col3 );
--#
INSERT INTO t0_segdir VALUES(0,0,0,0,'0 42',
      X'0001310301020001033233340500010102000004616161bc050101020200000462626262050101030200'
  );
--#
SELECT 0==matchinfo(t0,'sx') FROM t0 WHERE t0 MATCH '1* 2 3 4 5 6 OR 1';
--#
INSERT INTO t1_segdir VALUES(0,0,0,0,'0 835',X'000130120106000106000106001f030001030001030000083230313630363039090107000107000107000001340901050001050001050000013509010400010400010400010730303030303030091c0400010400010400000662696e6172793c0301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000008636f3870696c657209010200010200010200000664627374617409070300010300010300010465627567090402000102000102000006656e61626c653f07020001020001020001020001020001020001020001020001020001030001010002020001020001020001020001120001020001020001020001020001020001087874656e73696f6e091f0400010400010400000466747334090a0300010300010400030135090d03000103000103000003676363090103000103000103000106656f706f6c790910030001030001030000056a736f6e310913030001030001030000046c6f6164091f030001030001030000036d6178091c02000102000102000105656d6f7279091c03000103000103000304737973350916030001030001030000066e6f636173653c02010202000301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000301020200030102020000046f6d6974091f020001020001020000057274726565091903000103000103000302696d3c010102020003010202000301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000301020200000a746872656164736166650922020001020001020000047674616209070400010400010400000178b401010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200');
--#
SELECT offsets(t1) FROM t1 WHERE t1 MATCH 'rtree ner "json1^enable"';
--#
CREATE VIRTUAL TABLE f USING fts3(a, b);
--#
INSERT INTO f_segdir VALUES(0,2,1111,0,0,X'00');
--#
INSERT INTO f_segdir VALUES(0,3,0   ,0,0,X'00013003010200');
--#
INSERT INTO f(f) VALUES ('merge=107,2');
--#
CREATE VIRTUAL TABLE def USING fts3(xyz);
--#
INSERT INTO def_segdir VALUES(0,0,0,0,0, X'0001310301c9000103323334050d81');
--#
SELECT rowid FROM def WHERE def MATCH '1 NEAR 1'
--#
CREATE VIRTUAL TABLE t0 USING fts3(col0 INTEGER PRIMARY KEY,col1 VARCHAR(8),col2 BINARY,col3 BINARY);
--#
INSERT INTO t0_content VALUES(0,NULL,NULL,NULL,NULL);
--#
INSERT INTO t0_segdir VALUES(0,0,0,0,'0 42',X'00013103010200010332333405010201ba00000461616161050101020200000462626262050101030200');
--#
SELECT matchinfo(t0, t0) IS NULL FROM t0 WHERE t0 MATCH '1*'
--#
CREATE VIRTUAL TABLE t0 USING fts3(a INTEGER PRIMARY KEY,b,c,d);
--#
INSERT INTO t0_segdir VALUES(0,0,0,0,'0 42',X'0001310301c9000103323334050d8000f200000461616161050101020200000462626262050101030200');
--#
INSERT INTO t1_segdir VALUES(0,0,0,0,0,X'000130120106000106000106001f030001030001030000083230313630363039090107000107000107000001340901050001050001050000013509010400010400010400010730303030303030091c0400010400010400000662696e6172793c0301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000008636f6d70696c657209010200010200010200000664627374617409070300010300010300010465627567090402000102000102000006656e61626c653f07020001020001020001020001020001020001020001020001020001020001020001020001010001020001020001020001020001020001020001020001020001087874656e73696f6e091f0400010400010400000466747334090a0300010300010300030135090d03000103000103000003676363090103000103000103000106656f706f6c790910030001030001030000056a736f6e310913030001030001030000046c6f6164091f030001030001030000036d6178091c02000102000102000105656d6f7279091c03000103000103000304737973350916030001030001030000066e6f636173653c02010202000301020200030102020003010202000301020200030102020003010202000301020200030102020003010202000301020200030102020000046f6d6974091f020001020001020000057274726565091903000103000103000302696d3c01010202000301020200030102020003010202000301020200030102020003010202000301a202000301020200030102020003010202000301020200000a746872656164736166650922020001020001020000047674616209070400010400010400000178b401010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200010101020001010102000101010200');
--#
INSERT INTO t1_segdir VALUES(0,1,0,0,0,X'0001300425061b000008323031363036303903250700000134032505000001350325040001073030303030303003251a000008636f6d70696c657203250200000664627374617403250a00010465627567032508000006656e61626c650925090504040404040001087874656e73696f6e03251d0000046674733403250d0003013503250f000003676363032503000106656f706f6c790325110000056a736f6e310325130000046c6f616403251c0000036d6178032518000105656d6f7279032519000304737973350325150000046f6d697403251b000005727472656503251700000a7468726561647361666503251e0000047674616333250b00');
--#
SELECT NULL FROM t1 WHERE t1 MATCH '"^enable"'
--#
SELECT*FROM t1 WHERE t1 MATCH'ATE"0"OR"2D:P"""ATE"0"OR"2:P"""';
--#
SELECT rowid, quote(matchinfo(t1,'pcxybspcxybs')) FROM t1 WHERE t1 MATCH'ATE"0"OR"2:P"""';
--#
SELECT * FROM ft WHERE ft MATCH 'abandon';
--#
SELECT * FROM ft WHERE ft MATCH 'abc20'
--#
SELECT * FROM t1 WHERE t1 MATCH 'one';
--#
SELECT * FROM t1 WHERE t1 MATCH 'two';
--#
SELECT * FROM t1 WHERE t1 MATCH 'three';
--#
SELECT * FROM t1 WHERE t1 MATCH 'abandon';
--#
SELECT * FROM Table0 WHERE Table0 MATCH 'a';
--#
INSERT INTO Table0(Table0) VALUES('optimize');
--#
SELECT matchinfo(t1,'y') FROM t1 WHERE t1 MATCH 'e*';
--#
SELECT matchinfo(t1,'x') FROM t1 WHERE t1 MATCH 'e*';
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT OR IGNORE INTO t1(a,c) SELECT x,null FROM c
    UNION ALL SELECT 180-x,printf('[%,d]',x*-5844627) FROM c;
--#
SELECT rowid, quote(matchinfo(t1,'pcxybs')) FROM t1 WHERE t1 MATCH 'e*'
--#
SELECT rowid, quote(matchinfo(t1,'pcxybspcxybs')) 
  FROM t1 WHERE t1 MATCH 'e*e*'
--#
SELECT quote(matchinfo(t1,'pcxybs'))==0 FROM t1 WHERE b MATCH 'e*';
--#
SELECT rowid,a,c,snippet(t1,85101090932165,-1,10) FROM t1 WHERE a MATCH 'rtree';
--#
SELECT offsets(t1) FROM t1 WHERE t1 MATCH 'R*';
--#
SELECT snippet(t1,'', '', '--',-1,01)==0
    FROM t1 WHERE a MATCH 'rtree OR json1rtree OR json1';
--#
SELECT 'FyzLy'FROM t1 WHERE t1 MATCH 'j';
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT '4hE'+x FROM c WHERE x<72)
    INSERT INTO t1(a) SELECT randomblob(2829) FROM c;
--#
UPDATE t1 SET b=quote((true) ) WHERE t1 MATCH 'h';
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT 3+x FROM c WHERE x<72)
    INSERT INTO t1(a) SELECT randomblob(2829) FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT null<<x FROM c WHERE x<72)
    INSERT INTO t1(a) SELECT randomblob(2829) FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x%1 FROM c WHERE x<599237)
    INSERT INTO t1( a ) SELECT randomblob(3000) FROM t2 ;
--#
UPDATE t1 SET b=quote((true) ) WHERE t1 MATCH 'h*';
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x +x FROM c WHERE 72<x)
    INSERT INTO t1(a) SELECT randomblob(2829) FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x%1 FROM c WHERE 599237<x)
    INSERT INTO t1(a) SELECT randomblob(3000) FROM t2 ;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x GLOB 2.16770 FROM x)
    INSERT INTO t1(a) SELECT randomblob(3000) FROM t2 ;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT 3+x FROM c WHERE x<2.653)
    INSERT INTO t1(a) SELECT randomblob(-current_time) FROM c;
--#
UPDATE t1 SET b=quote((true) ) WHERE t1 MATCH 'h*h*';
--#
WITH c(x) AS (VALUES(1) UNION ALL SELECT 3<<x FROM c WHERE x<72)
    INSERT INTO t1(a) SELECT randomblob(2829) FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+3 FROM c WHERE x<72)
    INSERT INTO t1(a) SELECT randomblob(2829) FROM c;
--#
INSERT INTO t1(a) SELECT X'819192E578DE3F';
--#
UPDATE t1 SET b=quote(zeroblob(current_date)) WHERE t1 MATCH 't*';
--#
INSERT INTO t1(b) VALUES(x'78');
--#
SELECT (matchinfo(null)) FROM t1 WHERE t1 MATCH 'ee*e*e*e*e*e*e*Re*e*e*e**'
--#
SELECT (matchinfo(t1, c ) ) FROM t1 WHERE t1 MATCH 'M*M*M*M*';
--#
UPDATE t1 SET b=quote(zeroblob(6.51158946e+5)) WHERE a MATCH '*t*';
--#
CREATE VIRTUAL TABLE f USING fts3(a,b,tokenize=icu);
--#
CREATE TABLE 'f_docsize'(docid INTEGER PRIMARY KEY, size BLOB);
--#
INSERT INTO f_stat VALUES (1,x'0000000165656565db6569746565c5c52bc5c5c53e3a003bc502ffffffffc5c5c53e3a003bc502fffffffffb8b2afbfb6565f0740100650000000165656565db6569746565c5c52bc5c5c53e3a003bc502ffffffffc5c5c53e3a003b8b00c5c5c5c5c5bfc5');
--#
INSERT INTO f(f) VALUES ('merge=198,49');
--#
UPDATE f SET b = x'00' WHERE b IN (SELECT b FROM f LIMIT 1 OFFSET 0);
--#
INSERT INTO f(f) VALUES ('integrity-check');
--#
CREATE VIRTUAL TABLE f USING fts3(a,tokenize=porter);
--#
INSERT INTO f VALUES (1);
--#
INSERT INTO f_stat VALUES (1,x'00000000000101010119013d00ffff0400fa83717b71a69297979701f63d010101010101010101010101190000000000000000fa83717b71a601f63d01010101010101010101010119013d00ffffff0400fa83717b71a69297979701f63d010101010101010101010101190000000000000000fa83717b71a69201f63d010101f63d01010101010101010101010119013d00ffffff0400fa83717b71a6929797010101010101010101010119013d00ffff01f63d01010101010101010101010119013d00ffffff0400fa83717b71a69297979701f63d00fa03ffffffa69297979701f63d010101000000000101010101197e9797976567656565ffa63535354e');
--#
INSERT INTO f(f) VALUES ('merge=53,216');
--#
INSERT INTO f(f) VALUES ('merge=59,59');
--#
INSERT INTO f VALUES (0,x'00');
--#
SELECT b FROM t1 WHERE a MATCH 'e*e*e*e*e*e*e*e*e*e*e*e*e*e*e*e*'
--#
INSERT INTO x1(x1) VALUES( 'merge=1' )
--#
SELECT * FROM t0
    WHERE t0 MATCH x'2b0a312b0a312a312a2a0b5d0a0b0b0a312a0a0b0b0a312a0b310a392a0b0a27312a2a0b5d0a312a0b310a31315d0b310a312a316d2a0b313b15bceaa50a312a0b0a27312a2a0b5d0a312a0b310a312b0b2a310a312a0b2a0b2a0b2e5d0a0bff313336e34a2a312a0b0a3c310b0a0b4b4b0b4b2a4bec40322b2a0b310a0a312a0a0a0a0a0a0a0a0a0b310a312a2a2a0b5d0a0b0b0a312a0b310a312a0b0a4e4541530b310a5df5ced70a0a0a0a0a4f520a0a0a0a0a0a0a312a0b0a4e4541520b310a5d616161610a0a0a0a4f520a0a0a0a0a0a312b0a312a312a0a0a0a0a0a0a004a0b0a310b220a0b0a310a4a22310a0b0a7e6fe0e0e030e0e0e0e0e01176e02000e0e0e0e0e01131320226310a0b0a310a4a22310a0b0a310a766f8b8b4ee0e0300ae0090909090909090909090909090909090909090909090909090909090909090947aaaa540b09090909090909090909090909090909090909090909090909090909090909fae0e0f2f22164e0e0f273e07fefefef7d6dfafafafa6d6d6d6d';
--#
SELECT matchinfo(t1) FROM t1 WHERE t1 MATCH '"json1 enable"';
--#
INSERT INTO x1(x1) VALUES('nodesize=24'),('merge=3,4');
--#
INSERT INTO x1(x1) VALUES( 'merge=3,4' ),('merge=3,4');
--#
DELETE FROM t1 WHERE t1 MATCH 'c*';
--#
SELECT matchinfo(t1,'pcx') IS NULL FROM t1 WHERE t1 MATCH 'f*e*';
--#
SELECT 'xyzzy',offsets(t1) FROM t1 WHERE t1 MATCH 'rtree OR json1''rtree NEAR "json1 enable"';
--#
SELECT * FROM t1, t2;
--#
SELECT rowid FROM t0 WHERE t0 MATCH '1 NEAR 1'
--#
SELECT matchinfo(t0,'yxy') FROM t0 WHERE t0 MATCH x'2b0a312b0a312a312a2a0b5d0a0b0b0a312a0a0b0b0a312a0b310a392a0b0a27312a2a0b5d0a312a0b310a31315d0b310a312a316d2a0b313b15bceaa50a312a0b0a27312a2a0b5d0a312a0b310a312b0b2a310a312a0b2a0b2a0b2e5d0a0bff313336e34a2a312a0b0a3c310b0a0b4b4b0b4b2a4bec40322b2a0b310a0a312a0a0a0a0a0a0a0a0a0b310a312a2a2a0b5d0a0b0b0a312a0b310a312a0b0a4e4541530b310a5df5ced70a0a0a0a0a4f520a0a0a0a0a0a0a312a0b0a4e4541520b310a5d616161610a0a0a0a4f520a0a0a0a0a0a312b0a312a312a0a0a0a0a0a0a004a0b0a310b220a0b0a310a4a22310a0b0a7e6fe0e0e030e0e0e0e0e01176e02000e0e0e0e0e01131320226310a0b0a310a4a22310a0b0a310a766f8b8b4ee0e0300ae0090909090909090909090909090909090909090909090909090909090909090947aaaa540b09090909090909090909090909090909090909090909090909090909090909fae0e0f2f22164e0e0f273e07fefefef7d6dfafafafa6d6d6d6d';
--#
CREATE VIRTUAL TABLE ft USING fts3(a, b, c);
--#
INSERT INTO ft VALUES('one', 'one', 'one');
--#
SELECT * FROM ft WHERE ft MATCH 'b:one'
--#
CREATE TABLE t_content(col0 INTEGER);
--#
INSERT INTO t0_segdir VALUES(0,0,0,0,'0 42',X'000131030102000103323334050101010200000461616161050101020200000462626262050101030200');
--#
SELECT 0+matchinfo(t0,'yxyyxy') FROM t0 WHERE t0 MATCH CAST( x'2b0a312b0a312a312a2a0b5d0a0b0b0a312a0a0b0b0a312a0b310a392a0b0a27312a2a0b5d0a312a0b310a31315d0b310a312a316d2a0b313b15bceaa50a312a0b0a27312a2a0b5d0a312a0b310a312b0b2a310a312a0b2a0b2a0b2e5d0a0bff313336e34a2a312a0b0a3c310b0a0b4b4b0b4b2a4bec40322b2a0b310a0a312a0a0a0a0a0a0a0a0a0b310a312a2a2a0b5d0a0b0b0a312a0b310a312a0b0a4e4541530b310a5df5ced70a0a0a0a0a4f520a0a0a0a0a0a0a312a0b0a4e4541520b310a5d616161610a0a0a0a4f520a0a0a0a0a0a312b0a312a312a0a0a0a0a0a0a004a0b0a310b220a0b0a310a4a22310a0b0a7e6fe0e0e030e0e0e0e0e01176e02000e0e0e0e0e01131320226310a0b0a310a4a22310a0b0a310a766f8b8b4ee0e0300ae0090909090909090909090909090909090909090909090909090909090909090947aaaa540b09090909090909090909090909090909090909090909090909090909090909fae0e0f2f22164e0e0f273e07fefefef7d6dfafafafa6d6d6d6d' AS TEXT);
--#
CREATE VIRTUAL TABLE t1 USING fts3(col0 INTEGER PRIMARY KEY,col1 VARCHAR(8),col2 BINARY,col3 BINARY);
--#
INSERT INTO t1_content VALUES(0,NULL,NULL,NULL,NULL);
--#
INSERT INTO t1_segdir VALUES(0,0,0,0,'0 42',X'000131030102000103323334050101010200000461616161050101020200000462626262050101030200');
--#
SELECT 42+matchinfo(t1,'yxyyxy')  FROM t1 WHERE t1 MATCH  x'2b0a312b0a312a312a2a0b5d0a0b0b0a312a0a0b0b0a312a0b310a392a0b0a27312a2a0b5d0a312a0b310a31315d0b310a312a316d2a0b313b15bceaa50a312a0b0a27312a2a0b5d0a312a0b310a312b0b2a310a312a0b2a0b2a0b2e5d0a0bff313336e34a2a312a0b0a3c310b0a0b4b4b0b4b2a4bec40322b2a0b310a0a312a0a0a0a0a0a0a0a0a0b310a312a2a2a0b5d0a0b0b0a312a0b310a312a0b0a4e4541530b310a5df5ced70a0a0a0a0a4f520a0a0a0a0a0a0a312a0b0a4e4541520b310a5d616161610a0a0a0a4f520a0a0a0a0a0a312b0a312a312a0a0a0a0a0a0a004a0b0a310b220a0b0a310a4a22310a0b0a7e6fe0e0e030e0e0e0e0e01176e02000e0e0e0e0e01131320226310a0b0a310a4a22310a0b0a310a766f8b8b4ee0e0300ae0090909090909090909090909090909090909090909090909090909090909090947aaaa540b09090909090909090909090909090909090909090909090909090909090909fae0e0f2f22164e0e0f273e07fefefef7d6dfafafafa6d6d6d6d';
--#
CREATE VIRTUAL TABLE t0 USING fts3(a);
--#
INSERT INTO t0_segdir VALUES(0,0,0,0,'0 42',X'000131030782000103323334050100fff200010461616161050101020200000462626262050101030200');
--#
SELECT count(*) FROM t0 WHERE t0 MATCH '(1 NEAR 1) AND (aaaa OR 1)';
--#
CREATE VIRTUAL TABLE main.Table0 USING fts3();
--#
INSERT INTO Table0 VALUES (1), (printf('%8.1280000X') ), (1), (printf('%8.1280000X') ), (1)  ;
--#
INSERT INTO Table0 VALUES (0), (printf('%8.1280000X%8.1280000X') ), (1), (printf('%1280000.1280000X%#1280000.1280000E%8.1280000X') ), (1)  ;
--#
INSERT INTO Table0 VALUES (1)  ;
--#
UPDATE Table0_segdir SET start_block = 1;
--#
INSERT INTO Table0(Table0) VALUES('merge=6,8');
--#
SELECT offsets(t1) FROM t1 WHERE t1 MATCH 'rtree NEAR rtree NEAR "json1 enable"';
--#
SELECT 0 FROM t1 WHERE t1 MATCH 'rtree NEAR rtree"json1 enable"';
--#
CREATE VIRTUAL TABLE t14 USING fts4(a, b);
--#
INSERT INTO t14 VALUES('one two three', 'one three four');
--#
INSERT INTO t14 VALUES('a b c', 'd e a');
--#
SELECT rowid FROM t14 WHERE t14 MATCH '"one two three"'
--#
SELECT rowid FROM t14 WHERE t14 MATCH '"one four"'
--#
SELECT rowid FROM t14 WHERE t14 MATCH '"e a"'
--#
SELECT rowid FROM t14 WHERE t14 MATCH '"e b"'
--#
CREATE VIRTUAL TABLE t15 USING fts4(a, b, c);
--#
INSERT INTO t15 VALUES('abc def ghi', 'abc2 def2 ghi2', 'abc3 def3 ghi3');
--#
INSERT INTO t15 VALUES('abc2 def2 ghi2', 'abc2 def2 ghi2', 'abc def3 ghi3');
--#
SELECT rowid FROM t15 WHERE t15 MATCH '"abc* def2"'
--#
CREATE VIRTUAL TABLE t16 USING fts4;
--#
INSERT INTO t16 VALUES('theoretical work to examine the relationship');
--#
INSERT INTO t16 VALUES('solution of our problems on the invisible');
--#
DELETE FROM t16_content WHERE rowid = 2;
--#
CREATE VIRTUAL TABLE t17 USING fts4;
--#
INSERT INTO t17(content) VALUES('one one one');
--#
UPDATE t17_segdir SET root = X'00036F6E65FFFFFFFFFFFFFFFFFFFFFF02030300'
--#
SELECT rowid FROM t14 WHERE rowid MATCH 'one'
--#
SELECT rowid FROM t14 WHERE docid MATCH 'one'
--#
SELECT * FROM t16 WHERE t16 MATCH 'invisible'
--#
SELECT * FROM t17 WHERE t17 MATCH 'one'
--#
INSERT INTO t1 VALUES('Is the night chilly and dark?');
--#
INSERT INTO t1 VALUES('The night is chilly, but not dark.');
--#
INSERT INTO t1 VALUES('The thin gray cloud is spread on high,');
--#
INSERT INTO t1 VALUES('It covers but not hides the sky.');
--#
SELECT count(*)>0 FROM t1_segments;
--#
INSERT INTO t1 VALUES('The moon is behind, and at the full;');
--#
INSERT INTO t1 VALUES('And yet she looks both small and dull.');
--#
INSERT INTO t1 VALUES('The night is chill, the cloud is gray:');
--#
INSERT INTO t1 VALUES('''T is a month before the month of May,');
--#
INSERT INTO t1 VALUES('And the Spring comes slowly up this way.');
--#
INSERT INTO t1 VALUES('The lovely lady, Christabel,');
--#
INSERT INTO t1 VALUES('Whom her father loves so well,');
--#
INSERT INTO t1 VALUES('What makes her in the wood so late,');
--#
INSERT INTO t1 VALUES('A furlong from the castle gate?');
--#
INSERT INTO t1 VALUES('She had dreams all yesternight');
--#
INSERT INTO t1 VALUES('Of her own betrothed knight;');
--#
INSERT INTO t1 VALUES('And she in the midnight wood will pray');
--#
INSERT INTO t1 VALUES('For the weal of her lover that''s far away.');
--#
SELECT substr(hex(root), 1, 2) FROM t1_segdir;
--#
CREATE VIRTUAL TABLE t3 USING fts3(x);
--#
INSERT INTO t3(t3) VALUES('nodesize=24');
--#
INSERT INTO t3(t3) VALUES('maxpending=100');
--#
CREATE VIRTUAL TABLE t4 USING fts3(x);
--#
INSERT INTO t4(t4) VALUES('nodesize=24');
--#
INSERT INTO t4 VALUES('extra!')
--#
INSERT INTO t4 VALUES('more extra!')
--#
CREATE VIRTUAL TABLE t5 USING fts3(x)
--#
SELECT count(*) FROM t5_segdir
--#
CREATE VIRTUAL TABLE t7 USING fts3(a, b, c);
--#
INSERT INTO t7 VALUES('A', 'B', 'C');
--#
UPDATE t7 SET docid = 5;
--#
SELECT docid, * FROM t7;
--#
INSERT INTO t7 VALUES('D', 'E', 'F');
--#
UPDATE t7 SET docid = 1 WHERE docid = 6;
--#
CREATE VIRTUAL TABLE xx USING fts3
--#
INSERT INTO xx(xx) VALUES('optimize')
--#
CREATE VIRTUAL TABLE xx USING fts3;
--#
INSERT INTO xx VALUES('one two three');
--#
INSERT INTO xx VALUES('four five six');
--#
DELETE FROM xx WHERE docid = 1;
--#
SELECT * FROM xx WHERE xx MATCH 'two'
--#
SELECT OPTIMIZE(t1) FROM t1 LIMIT 1;
--#
UPDATE t1_segdir SET level = 2 WHERE level = 1 AND idx = 0;
--#
INSERT INTO xyz(xyz) VALUES('merge=2,2')
--#
ALTER TABLE xyz RENAME TO ott;
--#
SELECT name FROM sqlite_master WHERE name GLOB '???_*' ORDER BY 1;
--#
DELETE FROM t1 WHERE 1=1; -- Delete each row rather than dropping table.
--#
INSERT INTO t1 (rowid, c) VALUES (1, 'This is a test');
--#
INSERT INTO t1 (rowid, c) VALUES (2, 'That was a test');
--#
INSERT INTO t1 (rowid, c) VALUES (3, 'This is a test');
--#
UPDATE t1 SET c = 'This is a test one' WHERE rowid = 1;
--#
UPDATE t1 SET c = 'That was a test one' WHERE rowid = 2;
--#
UPDATE t1 SET c = 'This is a test one' WHERE rowid = 3;
--#
UPDATE t1 SET c = 'This is a test two' WHERE rowid = 1;
--#
UPDATE t1 SET c = 'That was a test two' WHERE rowid = 2;
--#
UPDATE t1 SET c = 'This is a test two' WHERE rowid = 3;
--#
UPDATE t1 SET c = 'This is a test three' WHERE rowid = 1;
--#
UPDATE t1 SET c = 'That was a test three' WHERE rowid = 2;
--#
UPDATE t1 SET c = 'This is a test three' WHERE rowid = 3;
--#
UPDATE t1 SET c = 'This is a test four' WHERE rowid = 1;
--#
UPDATE t1 SET c = 'That was a test four' WHERE rowid = 2;
--#
UPDATE t1 SET c = 'This is a test four' WHERE rowid = 3;
--#
UPDATE t1 SET c = 'This is a test' WHERE rowid = 1;
--#
UPDATE t1 SET c = 'That was a test' WHERE rowid = 2;
--#
UPDATE t1 SET c = 'This is a test' WHERE rowid = 3;
--#
CREATE VIRTUAL TABLE fts USING fts3(a,b,c);
--#
ALTER TABLE fts RENAME TO xyz;
--#
PRAGMA encoding=UTF16be;
--#
SELECT count(*) FROM t1_segments WHERE length(block)>10000;
--#
UPDATE t1_segments 
    SET block = zeroblob(length(block)) 
    WHERE length(block)>10000;
--#
SELECT count(*) FROM t1_segments WHERE length(block)>10000
--#
CREATE VIRTUAL TABLE x1 USING fts4(a, b);
--#
INSERT INTO x1 VALUES('a b c', 'd e f');
--#
INSERT INTO x1 SELECT * FROM x1;
--#
SELECT count(*) FROM x1 WHERE x1 MATCH '"d e f"'
--#
CREATE VIRTUAL TABLE x2 USING FTS4(x);
--#
INSERT INTO x2 VALUES('m m m m m m m m m m m m m m m m m m m m m m m m m m');
--#
INSERT INTO x2 SELECT * FROM x2;
--#
INSERT INTO x2 VALUES('a b c d e f g h i j k l m n o p q r s t u v w x y m');
--#
SELECT * FROM x2 WHERE x2 MATCH 'a b c d e f g h i j k l m n o p q r s';
--#
INSERT INTO x3 VALUES('b b b b b b b b b b b', 'b b b b b b b b b b b b b');
--#
INSERT INTO x3 SELECT * FROM x3;
--#
INSERT INTO x3 VALUES('a b c', NULL);
--#
INSERT INTO x3 VALUES('a x c', NULL);
--#
SELECT * FROM x3 WHERE x3 MATCH 'a b';
--#
DROP TABLE x3
--#
INSERT INTO t1 VALUES('')
--#
CREATE VIRTUAL TABLE t1 USING FTS3
--#
CREATE VIRTUAL TABLE t1 USING FTS4
--#
CREATE VIRTUAL TABLE t1 USING FTS4(matchinfo=fts3)
--#
INSERT INTO t1 VALUES('a b c d e f a x y');
--#
INSERT INTO t1 VALUES('');
--#
SELECT content FROM t1 WHERE t1 MATCH 'f (e a)';
--#
SELECT content FROM t1 WHERE t1 MATCH 'f (e NEAR/2 a)';
--#
SELECT snippet(t1, '[', ']'), offsets(t1), mit(matchinfo(t1, 'pcxnal'))
  FROM t1 WHERE t1 MATCH 'f (e NEAR/2 a)';
--#
SELECT snippet(t1, '[', ']'), offsets(t1), mit(matchinfo(t1, 'pcxnal'))
  FROM t1 WHERE t1 MATCH 'f (e NEAR/3 a)';
--#
INSERT INTO t2 VALUES('a b c d e f g z');
--#
INSERT INTO t2 VALUES('a b c d e f g');
--#
SELECT mit(matchinfo(t2, 'pcxnal')) FROM t2 WHERE t2 MATCH 'a b';
--#
SELECT mit(matchinfo(t2, 'x')) FROM t2 WHERE t2 MATCH 'g z';
--#
SELECT mit(matchinfo(t2, 'x')) FROM t2 WHERE t2 MATCH 'g OR (g z)';
--#
SELECT mit(matchinfo(t2, 'x')) FROM t2 WHERE t2 MATCH 'e "g z"';
--#
INSERT INTO t3 VALUES('a b c d e f');
--#
INSERT INTO t3 VALUES('x b c d e f');
--#
INSERT INTO t3 VALUES('d e f a b c');
--#
INSERT INTO t3 VALUES('b c d e f');
--#
INSERT INTO t3 VALUES('');
--#
SELECT docid, mit(matchinfo(t3, 'pcxnal')) FROM t3 WHERE t3 MATCH '"a b c"';
--#
INSERT INTO t3(t3) VALUES('rebuild');
--#
SELECT rowid, length(offsets(t3)) FROM t3 WHERE t3 MATCH '(a NEAR a)';
--#
SELECT rowid, length(offsets(t3)) FROM t3 WHERE t3 MATCH '(a NEAR b NEAR a)';
--#
SELECT rowid, length(offsets(t3)) FROM t3 WHERE t3 MATCH '(a NEAR b)';
--#
SELECT rowid, length(matchinfo(t3)) FROM t3 WHERE t3 MATCH '(a NEAR a)';
--#
SELECT rowid, length(matchinfo(t3)) FROM t3 WHERE t3 MATCH '(a NEAR b NEAR a)'
--#
SELECT rowid, length(matchinfo(t3)) FROM t3 WHERE t3 MATCH '(a NEAR b)';
--#
SELECT rowid, length(matchinfo(t3)) FROM t3 
  WHERE t3 MATCH '(a NEAR b NEAR a NEAR b NEAR a)'
--#
SELECT blockid, length(block) FROM t1_segments;
--#
SELECT docid, content FROM t1 WHERE t1 MATCH 'a b';
--#
SELECT count(*) FROM t1 WHERE t1 MATCH 'a b';
--#
SELECT count(*) FROM t1 WHERE t1 MATCH 'b';
--#
CREATE VIRTUAL TABLE f1 USING fts3;
--#
INSERT INTO f1 VALUES('a b c');
--#
INSERT INTO f1 VALUES('d e f');
--#
INSERT INTO f1 VALUES('g h i');
--#
DROP TABLE f1;
--#
SELECT * FROM f1;
--#
INSERT INTO f1 VALUES('j k l');
--#
CREATE VIRTUAL TABLE t1 USING fts4(x);
--#
CREATE VIRTUAL TABLE t2 USING fts4(x);
--#
CREATE VIRTUAL TABLE t2 USING fts3(x);
--#
SELECT docid FROM t1 ORDER BY docid;
--#
SELECT docid FROM t1 WHERE c LIKE '%test' ORDER BY docid;
--#
SELECT docid FROM t1 WHERE c LIKE 'That%' ORDER BY docid;
--#
SELECT docid FROM t1 WHERE docid in (1, 2, 10);
--#
SELECT rowid FROM t1 WHERE rowid in (1, 2, 10);
--#
SELECT docid, weight FROM t1, t2 WHERE t2.id = t1.docid ORDER BY weight;
--#
SELECT t1.rowid, weight FROM t1, t2 WHERE t2.id = t1.rowid ORDER BY weight;
--#
SELECT docid, weight FROM t1, t2
           WHERE t2.weight>5 AND t2.id = t1.docid ORDER BY weight;
--#
SELECT t1.rowid, weight FROM t1, t2
           WHERE t2.weight>5 AND t2.id = t1.rowid ORDER BY weight;
--#
SELECT docid FROM t1 WHERE t1 MATCH 'this' ORDER BY docid;
--#
SELECT docid, weight FROM t1, t2
     WHERE t1 MATCH 'this' AND t1.docid = t2.id ORDER BY weight;
--#
CREATE TABLE t2(id INTEGER PRIMARY KEY AUTOINCREMENT, weight INTEGER UNIQUE);
--#
INSERT INTO t2 VALUES (null, 10);
--#
INSERT INTO t1 (docid, c) VALUES (last_insert_rowid(), 'This is a test');
--#
INSERT INTO t2 VALUES (null, 5);
--#
INSERT INTO t1 (docid, c) VALUES (last_insert_rowid(), 'That was a test');
--#
INSERT INTO t2 VALUES (null, 20);
--#
CREATE VIRTUAL TABLE t1 USING fts3(a, b, c)
--#
CREATE VIRTUAL TABLE t1 USING fts3(a);
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'five four one' ORDER BY rowid
--#
CREATE VIRTUAL TABLE test USING fts3 (keyword);
--#
INSERT INTO test VALUES ('abc');
--#
SELECT * FROM test WHERE keyword MATCH '""';
--#
SELECT * FROM t1 WHERE t1 MATCH 'example AND (hello OR world))'
--#
SELECT * FROM t1 WHERE t1 MATCH 'example AND (hello OR world'
--#
SELECT * FROM t1 WHERE t1 MATCH '(hello'
--#
SELECT * FROM t1 WHERE t1 MATCH '('
--#
SELECT * FROM t1 WHERE t1 MATCH ')'
--#
SELECT * FROM t1 WHERE t1 MATCH 'example (hello world'
--#
SELECT * FROM t1 WHERE t1 MATCH 'example OR "hello world'
--#
SELECT * FROM t1 WHERE t1 MATCH 'example OR hello world"'
--#
SELECT * FROM t1 WHERE t1 MATCH 'OR hello world'
--#
SELECT * FROM t1 WHERE t1 MATCH 'hello world OR'
--#
SELECT * FROM t1 WHERE t1 MATCH 'one (hello world OR) two'
--#
SELECT * FROM t1 WHERE t1 MATCH 'one (OR hello world) two'
--#
SELECT * FROM t1 WHERE t1 MATCH '(hello OR world) NEAR one'
--#
SELECT * FROM t1 WHERE t1 MATCH 'one NEAR (hello OR world)'
--#
SELECT fts3_exprtest('simple', 'a b')
--#
SELECT fts3_exprtest('doesnotexist', 'a b', 'c')
--#
SELECT fts3_exprtest('simple', 'a b OR', 'c')
--#
CREATE VIRTUAL TABLE t0 USING fts3(x);
--#
SELECT rowid FROM t0 WHERE x MATCH '';
--#
SELECT rowid FROM t0 WHERE x MATCH '""';
--#
SELECT rowid FROM t0 WHERE x MATCH '"" ""';
--#
SELECT rowid FROM t0 WHERE x MATCH '"" OR ""';
--#
SELECT rowid FROM t0 WHERE x MATCH '"" NOT ""';
--#
SELECT rowid FROM t0 WHERE x MATCH '""""';
--#
CREATE VIRTUAL TABLE ft USING fts3(x);
--#
INSERT INTO ft VALUES('a one'), ('b one'), ('c one');
--#
SELECT docid, optimize(ft) FROM ft WHERE ft MATCH 'one'
--#
SELECT docid FROM ft WHERE ft MATCH 'one'
--#
INSERT INTO t1 VALUES('test renaming the table');
--#
INSERT INTO t1 VALUES(' after it has been written');
--#
CREATE VIRTUAL TABLE t1 USING fts3(a, b);
--#
INSERT INTO t1 VALUES('registers the FTS3 module');
--#
INSERT INTO t1 VALUES('various support functions');
--#
INSERT INTO t3(t3) VALUES('nodesize=50')
--#
SELECT * FROM t3 WHERE t3 MATCH 'x'
--#
SELECT count(rowid) FROM t3 WHERE t3 MATCH 'aa*'
--#
CREATE VIRTUAL TABLE t4 USING fts4;
--#
INSERT INTO t4 VALUES('The British Government called on');
--#
INSERT INTO t4 VALUES('as pesetas then became much');
--#
SELECT content FROM t4
--#
CREATE VIRTUAL TABLE t5 USING fts4;
--#
INSERT INTO t5 VALUES('The British Government called on');
--#
INSERT INTO t5 VALUES('as pesetas then became much');
--#
INSERT INTO t5 VALUES('influential in shaping his future outlook');
--#
INSERT INTO t5 VALUES('might be acceptable to the British electorate');
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'british'
--#
CREATE VIRTUAL TABLE t6 USING fts4
--#
SELECT rowid FROM t6
--#
DROP TABLE t6
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, matchinfo=fts3)
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, matchinfo=fs3)
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, matchnfo=fts3)
--#
CREATE VIRTUAL TABLE t8 USING fts4
--#
SELECT mit(matchinfo(t8, 'x')) FROM t8 WHERE t8 MATCH 'a b c'
--#
SELECT mit(matchinfo(t8, 's')) FROM t8 WHERE t8 MATCH 'a b c'
--#
SELECT mit(matchinfo(t8, 'a')) FROM t8 WHERE t8 MATCH 'a b c'
--#
SELECT mit(matchinfo(t8, 'l')) FROM t8 WHERE t8 MATCH 'a b c'
--#
SELECT mit(matchinfo(t8, 'l')) FROM t8 WHERE t8 MATCH '"a b c"'
--#
CREATE VIRTUAL TABLE t9 USING fts4(tokenize=porter);
--#
INSERT INTO t9 VALUES(
      'this record is used toooooooooooooooooooooooooooooooooooooo try to'
    );
--#
SELECT offsets(t9) FROM t9 WHERE t9 MATCH 'to*';
--#
SELECT offsets(t9) FROM t9 WHERE t9 MATCH 'to*'
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, languageid=d)
--#
CREATE VIRTUAL TABLE t7 USING fts4(x,prefix=2);
--#
INSERT INTO t7 VALUES('the quick brown fox');
--#
INSERT INTO t7 VALUES('jumped over the');
--#
INSERT INTO t7 VALUES('lazy dog');
--#
CREATE VIRTUAL TABLE t8 USING fts3;
--#
INSERT INTO t8 VALUES('the quick brown fox');
--#
INSERT INTO t8 VALUES('jumped over the');
--#
INSERT INTO t8 VALUES('lazy dog');
--#
INSERT INTO t8(t8) VALUES('automerge=8');
--#
SELECT name FROM sqlite_master WHERE name LIKE 't8%';
--#
CREATE VIRTUAL TABLE t9 USING fts3;
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50
  )
  INSERT INTO t9 SELECT 'one two three' FROM s;
--#
INSERT INTO t1 VALUES('c d e');
--#
CREATE VIRTUAL TABLE tx USING fts4(a, b);
--#
INSERT INTO tx VALUES('a b c', 'x y z');
--#
CREATE VIRTUAL TABLE terms2 USING fts4aux(tx);
--#
CREATE VIRTUAL TABLE tt USING fts4(content="xx yy");
--#
CREATE VIRTUAL TABLE tt USING fts4(compress=zip, uncompress=unzip);
--#
CREATE VIRTUAL TABLE ft USING fts4(a, b);
--#
INSERT INTO ft VALUES('U U T C O', 'F N D E S');
--#
INSERT INTO ft VALUES('P H X G B', 'I D M R U');
--#
INSERT INTO ft VALUES('P P X D M', 'Y V N T C');
--#
INSERT INTO ft VALUES('Z L Q O W', 'D F U N Q');
--#
INSERT INTO ft VALUES('A J D U P', 'C H M Q E');
--#
INSERT INTO ft VALUES('P S A O H', 'S Z C W D');
--#
INSERT INTO ft VALUES('T B N L W', 'C A K T I');
--#
INSERT INTO ft VALUES('K E Z L O', 'L L Y C E');
--#
INSERT INTO ft VALUES('C R E S V', 'Q V F W P');
--#
INSERT INTO ft VALUES('S K H G W', 'R W Q F G');
--#
INSERT INTO ft(ft) VALUES('rebuild')
--#
CREATE VIRTUAL TABLE ft USING fts4(a, tokenize=unicode61);
--#
INSERT INTO ft VALUES('the quick brown fox');
--#
INSERT INTO ft VALUES(
       'theunusuallylongtokenthatjustdragsonandonandonandthendragsonsomemoreeof'
      );
--#
SELECT docid FROM ft WHERE ft MATCH 'th*'
--#
CREATE VIRTUAL TABLE t6 USING fts4(x,order=DESC);
--#
INSERT INTO t6(docid, x) VALUES(-1,'a b');
--#
INSERT INTO t6(docid, x) VALUES(1, 'b');
--#
SELECT docid FROM t6 WHERE t6 MATCH '"a* b"'
--#
SELECT docid FROM t7 WHERE t7 MATCH 't*'
--#
INSERT INTO t8 VALUES('one two three')
--#
ALTER TABLE t8 RENAME TO t8ii
--#
SELECT count(*) FROM t9 WHERE t9 MATCH '"one two three"'
--#
CREATE TABLE 'xx yy'(a, b);
--#
INSERT INTO t1 VALUES(' actually other stuff instead');
--#
WITH s(i) AS (
      SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50
  )
  INSERT INTO t1 SELECT 'abc def ghi jkl mno pqr' FROM s;
--#
DELETE FROM t1 WHERE rowid=2;
--#
CREATE TABLE x1(a PRIMARY KEY);
--#
CREATE VIRTUAL TABLE x1 USING FTS4(a, b, c);
--#
INSERT INTO x1(docid,a,b,c) VALUES(0, 'K H D S T', 'V M N Y K', 'S Z N Q S');
--#
INSERT INTO x1(docid,a,b,c) VALUES(1, 'K N J L W', 'S Z W J Q', 'D U W S E');
--#
INSERT INTO x1(docid,a,b,c) VALUES(2, 'B P M O I', 'R P H W S', 'R J L L E');
--#
INSERT INTO x1(docid,a,b,c) VALUES(3, 'U R Q M L', 'M J K A V', 'Q W J T J');
--#
INSERT INTO x1(docid,a,b,c) VALUES(4, 'N J C Y N', 'R U D X V', 'B O U A Q');
--#
INSERT INTO x1(docid,a,b,c) VALUES(5, 'Q L X L U', 'I F N X S', 'U Q A N Y');
--#
INSERT INTO x1(docid,a,b,c) VALUES(6, 'M R G U T', 'U V I Q P', 'X Y D L S');
--#
INSERT INTO x1(docid,a,b,c) VALUES(7, 'D Y P O I', 'X J P K R', 'V O T H V');
--#
INSERT INTO x1(docid,a,b,c) VALUES(8, 'R Y D L R', 'U U E S J', 'N W L M R');
--#
INSERT INTO x1(docid,a,b,c) VALUES(9, 'Z P F N P', 'W A X D U', 'V A E Q A');
--#
INSERT INTO x1(docid,a,b,c) VALUES(10, 'Q I A Q M', 'N D K H C', 'A H T Q Z');
--#
INSERT INTO x1(docid,a,b,c) VALUES(11, 'T E R Q B', 'C I B C B', 'F Z U W R');
--#
INSERT INTO x1(docid,a,b,c) VALUES(12, 'E S V U W', 'T P F W H', 'A M D J Q');
--#
INSERT INTO x1(docid,a,b,c) VALUES(13, 'X S B X Y', 'U D N D P', 'X Z Y G F');
--#
INSERT INTO x1(docid,a,b,c) VALUES(14, 'K H A B L', 'S R C C Z', 'D W E H J');
--#
INSERT INTO x1(docid,a,b,c) VALUES(15, 'C E U C C', 'W F M N M', 'T Z U X T');
--#
INSERT INTO x1(docid,a,b,c) VALUES(16, 'Q G C G H', 'H N N B H', 'B Q I H Y');
--#
INSERT INTO x1(docid,a,b,c) VALUES(17, 'Q T S K B', 'W B D Y N', 'V J P E C');
--#
INSERT INTO x1(docid,a,b,c) VALUES(18, 'A J M O Q', 'L G Y Y A', 'G N M R N');
--#
INSERT INTO x1(docid,a,b,c) VALUES(19, 'T R Y P Y', 'N V Y B X', 'L Z T N T');
--#
CREATE VIRTUAL TABLE x2 USING FTS4(a, b, c, order=DESC);
--#
INSERT INTO x2(docid, a, b, c) SELECT docid, a, b, c FROM x1;
--#
CREATE VIRTUAL TABLE x3 USING fts3;
--#
INSERT INTO x3 VALUES('A B C');
--#
INSERT INTO x3 VALUES('B A C');
--#
CREATE VIRTUAL TABLE x4 USING fts4;
--#
INSERT INTO x4 VALUES('A B C');
--#
INSERT INTO x4 VALUES('B A C');
--#
SELECT * FROM x3 WHERE x3 MATCH '^A';
--#
SELECT * FROM x4 WHERE x4 MATCH '^A';
--#
CREATE VIRTUAL TABLE x1 USING fts3(x);
--#
INSERT INTO x1(x1) VALUES('merge=10,2')
--#
PRAGMA writable_schema=on; -- disable schema corruption detection
--#
INSERT INTO t1(t1) VALUES('integrity-check');
--#
INSERT INTO t1 VALUES('first row');
--#
INSERT INTO t1 VALUES('second row');
--#
INSERT INTO t2 VALUES('first row');
--#
INSERT INTO t2 VALUES('second row');
--#
CREATE VIRTUAL TABLE ft1 USING fts4(x);
--#
INSERT INTO ft1 VALUES('aaa aaa');
--#
INSERT INTO ft1 VALUES('aaa bbb');
--#
INSERT INTO ft1 VALUES('bbb aaa');
--#
INSERT INTO ft1 VALUES('bbb bbb');
--#
CREATE TABLE t1(id, y);
--#
INSERT INTO t1 VALUES(1, 'aaa');
--#
INSERT INTO t1 VALUES(2, 'bbb');
--#
SELECT docid FROM ft1, t1 WHERE ft1 MATCH y AND id=1;
--#
SELECT docid FROM ft1, t1 WHERE ft1 MATCH y AND id=1 ORDER BY docid;
--#
CREATE VIRTUAL TABLE ft2 USING fts4(x);
--#
CREATE VIRTUAL TABLE ft3 USING fts4(y);
--#
INSERT INTO ft2 VALUES('abc');
--#
INSERT INTO ft2 VALUES('def');
--#
INSERT INTO ft3 VALUES('ghi');
--#
INSERT INTO ft3 VALUES('abc');
--#
SELECT * FROM ft2, ft3 WHERE x MATCH y;
--#
SELECT * FROM ft2, ft3 WHERE y MATCH x;
--#
SELECT * FROM ft3, ft2 WHERE x MATCH y;
--#
SELECT * FROM ft3, ft2 WHERE y MATCH x;
--#
CREATE VIRTUAL TABLE vt USING fts3(x);
--#
INSERT INTO vt VALUES('abc');
--#
INSERT INTO vt VALUES('xyz');
--#
CREATE TABLE tt(a INTEGER PRIMARY KEY);
--#
INSERT INTO tt VALUES(1), (2);
--#
SELECT * FROM tt LEFT JOIN (
    SELECT rowid AS rrr, * FROM vt WHERE vt MATCH 'abc'
  ) ON tt.a = rrr
--#
SELECT * FROM tt LEFT JOIN vt ON (vt MATCH 'abc')
--#
CREATE VIRTUAL TABLE ft4 USING fts3(x);
--#
CREATE TABLE t4(y, z);
--#
CREATE INDEX t4y ON t1(y);
--#
SELECT * FROM ft3, ft2 WHERE y MATCH x AND x MATCH y;
--#
DROP TABLE ft1;
--#
DROP TABLE ft2;
--#
DROP TABLE ft3;
--#
DROP TABLE ft4;
--#
DROP TABLE ft6;
--#
DROP TABLE ft7;
--#
CREATE VIRTUAL TABLE ft USING fts3(a, b)
--#
DELETE FROM ft WHERE docid>=32
--#
SELECT a FROM ft
--#
CREATE VIRTUAL TABLE ft8 USING fts3(x, tokenize porter)
--#
ATTACH 'test2.db' AS aux
--#
CREATE VIRTUAL TABLE t1 USING fts4(matchinfo=fts3);
--#
SELECT name FROM sqlite_master WHERE type = 'table';
--#
INSERT INTO t1(content) VALUES('I wandered lonely as a cloud');
--#
INSERT INTO t1(content) VALUES('That floats on high o''er vales and hills,');
--#
INSERT INTO t1(content) VALUES('When all at once I saw a crowd,');
--#
INSERT INTO t1(content) VALUES('A host, of golden daffodils,');
--#
SELECT mit(matchinfo(t1)) FROM t1 WHERE t1 MATCH 'I';
--#
SELECT mit(matchinfo(t2)) FROM t2 WHERE t2 MATCH 'I';
--#
CREATE VIRTUAL TABLE t3 USING fts3(mtchinfo=fts3);
--#
INSERT INTO t3(mtchinfo) VALUES('Beside the lake, beneath the trees');
--#
SELECT mtchinfo FROM t3;
--#
CREATE VIRTUAL TABLE xx USING FTS4;
--#
SELECT * FROM xx WHERE xx MATCH 'abc';
--#
SELECT * FROM xx WHERE xx MATCH 'a b c';
--#
CREATE VIRTUAL TABLE t4 USING fts4(x, y);
--#
INSERT INTO t4 VALUES('a b c d e', 'f g h i j');
--#
INSERT INTO t4 VALUES('f g h i j', 'a b c d e');
--#
INSERT INTO t5 VALUES('a a a a a');
--#
INSERT INTO t5 VALUES('a b a b a');
--#
INSERT INTO t5 VALUES('c b c b c');
--#
INSERT INTO t5 VALUES('x x x x x');
--#
INSERT INTO t5(t5) VALUES('optimize')
--#
UPDATE t5_segments 
    SET block = zeroblob(length(block)) 
    WHERE length(block)>10000;
--#
CREATE VIRTUAL TABLE t6 USING fts4(a, b, c);
--#
INSERT INTO t6 VALUES('a', 'b', 'c');
--#
CREATE VIRTUAL TABLE t7 USING fts3(a, b);
--#
INSERT INTO t7 VALUES('u v w', 'x y z');
--#
CREATE VIRTUAL TABLE t8 USING fts4(a, b, matchinfo=fts3);
--#
INSERT INTO t8 VALUES('u v w', 'x y z');
--#
CREATE VIRTUAL TABLE t9 USING fts4;
--#
INSERT INTO t9 VALUES(
    'this record is used to try to dectect corruption'
  );
--#
SELECT offsets(t9) FROM t9 WHERE t9 MATCH 'to';
--#
CREATE VIRTUAL TABLE t10 USING fts4;
--#
INSERT INTO t10 VALUES('first record');
--#
INSERT INTO t10 VALUES('second record');
--#
SELECT typeof(matchinfo(t10)), length(matchinfo(t10)) FROM t10;
--#
SELECT typeof(matchinfo(t10)), length(matchinfo(t10)) FROM t10 WHERE docid=1;
--#
SELECT typeof(matchinfo(t10)), length(matchinfo(t10)) 
  FROM t10 WHERE t10 MATCH 'record'
--#
CREATE VIRTUAL TABLE t11 USING fts4;
--#
INSERT INTO t11(t11) VALUES('nodesize=24');
--#
INSERT INTO t11 VALUES('quitealongstringoftext');
--#
INSERT INTO t11 VALUES('anotherquitealongstringoftext');
--#
INSERT INTO t11 VALUES('athirdlongstringoftext');
--#
INSERT INTO t11 VALUES('andonemoreforgoodluck');
--#
SELECT mit(matchinfo(t11, 'nxa')) FROM t11 WHERE t11 MATCH 'a*'
--#
UPDATE t11_stat SET value = X'0000';
--#
UPDATE t11_stat SET value = X'00';
--#
UPDATE t11_stat SET value = NULL;
--#
CREATE VIRTUAL TABLE t12 USING fts4;
--#
INSERT INTO t12 VALUES('a b c d');
--#
SELECT mit(matchinfo(t12, 'x')) FROM t12 WHERE t12 MATCH 'a NEAR/1 d OR a';
--#
INSERT INTO t12 VALUES('a d c d');
--#
INSERT INTO t12 VALUES('a d d a');
--#
CREATE VIRTUAL TABLE ft2 USING fts4;
--#
INSERT INTO ft2 VALUES('a b c d e');
--#
INSERT INTO ft2 VALUES('f a b c d');
--#
SELECT snippet(ft2, '[', ']', '', -1, 1) FROM ft2 WHERE ft2 MATCH 'c';
--#
CREATE VIRTUAL TABLE t10 USING fts4(idx, value);
--#
INSERT INTO t10 values (1, 'one'),(2, 'two'),(3, 'three');
--#
SELECT docId, t10.*
    FROM t10
    JOIN (SELECT 1 AS idx UNION SELECT 2 UNION SELECT 3) AS x
   WHERE t10 MATCH x.idx
     AND matchinfo(t10) not null
   GROUP BY docId
   ORDER BY 1;
--#
CREATE VIRTUAL TABLE tt USING fts3(x, y);
--#
INSERT INTO tt VALUES('c d a c d d', 'e a g b d a');   -- 1
--#
INSERT INTO tt VALUES('c c g a e b', 'c g d g e c');   -- 2
--#
INSERT INTO tt VALUES('b e f d e g', 'b a c b c g');   -- 3
--#
INSERT INTO tt VALUES('a c f f g d', 'd b f d e g');   -- 4
--#
INSERT INTO tt VALUES('g a c f c f', 'd g g b c c');   -- 5
--#
INSERT INTO tt VALUES('g a c e b b', 'd b f b g g');   -- 6
--#
INSERT INTO tt VALUES('f d a a f c', 'e e a d c f');   -- 7
--#
INSERT INTO tt VALUES('a c b b g f', 'a b a e d f');   -- 8
--#
INSERT INTO tt VALUES('b a f e c c', 'f d b b a b');   -- 9
--#
INSERT INTO tt VALUES('f d c e a c', 'f a f a a f');   -- 10
--#
INSERT INTO tt (rowid, c4, c45) VALUES(1, 'abc', 'abc');
--#
SELECT mit(matchinfo(tt, 'b')) FROM tt WHERE tt MATCH 'abc';
--#
CREATE VIRTUAL TABLE x1 USING fts4(matchinfo=fs3);
--#
CREATE VIRTUAL TABLE x2 USING fts4(mtchinfo=fts3);
--#
CREATE VIRTUAL TABLE x2 USING fts4(matchinfo=fts5);
--#
SELECT matchinfo(t7, 'a') FROM t7 WHERE t7 MATCH 'x y'
--#
SELECT matchinfo(t7, 'l') FROM t7 WHERE t7 MATCH 'x y'
--#
SELECT matchinfo(t7, 'n') FROM t7 WHERE t7 MATCH 'x y'
--#
SELECT matchinfo(t8, 'l') FROM t8 WHERE t8 MATCH 'x y'
--#
UPDATE t9_content SET c0content = 'this record is used to';
--#
INSERT INTO t11 VALUES('')
--#
INSERT INTO t11(t11) VALUES('optimize')
--#
INSERT INTO t0 VALUES (1, '1234','aaaa','bbbb');
--#
SELECT hex(matchinfo(t0,'yxy'))  FROM t0 WHERE t0 MATCH  x'2b0a312b0a312a312a2a0b5d0a0b0b0a312a0a0b0b0a312a0b310a392a0b0a27312a2a0b5d0a312a0b310a31315d0b310a312a316d2a0b313b15bceaa50a312a0b0a27312a2a0b5d0a312a0b310a312b0b2a310a312a0b2a0b2a0b2e5d0a0bff313336e34a2a312a0b0a3c310b0a0b4b4b0b4b2a4bec40322b2a0b310a0a312a0a0a0a0a0a0a0a0a0b310a312a2a2a0b5d0a0b0b0a312a0b310a312a0b0a4e4541530b310a5df5ced70a0a0a0a0a4f520a0a0a0a0a0a0a312a0b0a4e4541520b310a5d616161610a0a0a0a4f520a0a0a0a0a0a312b0a312a312a0a0a0a0a0a0a004a0b0a310b220a0b0a310a4a22310a0b0a7e6fe0e0e030e0e0e0e0e01176e02000e0e0e0e0e01131320226310a0b0a310a4a22310a0b0a310a766f8b8b4ee0e0300ae0090909090909090909090909090909090909090909090909090909090909090947aaaa540b09090909090909090909090909090909090909090909090909090909090909fae0e0f2f22164e0e0f273e07fefefef7d6dfafafafa6d6d6d6d';
--#
INSERT INTO t1 VALUES('one', 'i');
--#
INSERT INTO t1 VALUES('one', 'ii');
--#
INSERT INTO t1 VALUES('two', 'i');
--#
INSERT INTO t1 VALUES('two', 'ii');
--#
SELECT a.a, b.b FROM t1 a, t1 b WHERE a.t1 MATCH 'two' AND b.t1 MATCH 'i'
--#
SELECT rowid FROM t2 WHERE t2 MATCH '"a b c"'
--#
SELECT rowid FROM t2 WHERE t2 MATCH '"g h i"'
--#
SELECT rowid FROM t2 WHERE t2 MATCH '"i h"'
--#
SELECT rowid FROM t2 WHERE t2 MATCH '"f e"'
--#
SELECT rowid FROM t2 WHERE t2 MATCH '"e f"'
--#
SELECT rowid FROM t2 WHERE t2 MATCH 'e' AND rowid BETWEEN NULL AND 45;
--#
SELECT rowid FROM t2 WHERE t2 MATCH 'e' AND rowid BETWEEN 11.5 AND 48.2;
--#
SELECT rowid FROM t2 WHERE t2 MATCH 'e' AND rowid BETWEEN '11.5' AND '48.2';
--#
CREATE VIRTUAL TABLE t3 USING fts3;
--#
INSERT INTO t3 VALUES('a b c');
--#
INSERT INTO t3 VALUES('d e f');
--#
INSERT INTO t3 VALUES('a b d');
--#
INSERT INTO t3 VALUES('1 2 3 4 5 6 7 8 9 10 11');
--#
SELECT * FROM t3 WHERE t3 MATCH '"a b x y"' ORDER BY docid DESC
--#
SELECT * FROM t3 WHERE t3 MATCH '"a b c" OR "a b x y"' ORDER BY docid DESC
--#
SELECT * FROM t3 WHERE t3 MATCH '"a* b* x* a*"'
--#
SELECT rowid FROM t3 WHERE t3 MATCH '"2 3 4 5 6 7 8 9"'
--#
WITH s(i) AS ( SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<8000 )
    INSERT INTO t4 SELECT 'a b c a b c a b c' FROM s;
--#
SELECT count(*) FROM t4 WHERE t4 MATCH '"a b c" OR "c a b"'
--#
SELECT quote(value) from t4_stat where id=0
--#
UPDATE t4_stat SET value = X'C03EC0B204C0A60800' WHERE id=0;
--#
UPDATE t4_stat SET value = X'00C03EC0B204C0A608' WHERE id=0;
--#
INSERT INTO t5 VALUES('a x x x x b x x x x c');
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'a NEAR/4 b NEAR/4 c'
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'a NEAR/3 b NEAR/4 c'
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'a NEAR/4 b NEAR/3 c'
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'y NEAR/4 b NEAR/4 c'
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'x OR a NEAR/3 b NEAR/3 c'
--#
SELECT rowid FROM t5 WHERE t5 MATCH 'x OR y NEAR/3 b NEAR/3 c'
--#
CREATE VIRTUAL TABLE t6 USING fts4;
--#
WITH s(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<50000)
    INSERT INTO t6 SELECT 'x x x x x x x x x x x' FROM s;
--#
INSERT INTO t6 VALUES('x x x x x x x x x x x A');
--#
INSERT INTO t6 VALUES('x x x x x x x x x x x B');
--#
SELECT rowid FROM t6 WHERE t6 MATCH 'b OR "x a"'
--#
CREATE VIRTUAL TABLE vt0 USING fts3(c0);
--#
INSERT INTO vt0 VALUES (x'00');
--#
INSERT INTO vt0(vt0) VALUES('integrity-check');
--#
CREATE VIRTUAL TABLE vt0 USING fts4(c0, order=DESC);
--#
INSERT INTO vt0(c0) VALUES (0), (0);
--#
CREATE VIRTUAL TABLE vt0 USING fts4(c0, order=ASC);
--#
CREATE VIRTUAL TABLE ft USING fts4(c0, c1, order=DESC, prefix=1);
--#
INSERT INTO ft VALUES('a b c d', 'hello world');
--#
INSERT INTO ft VALUES('negative', 'positive');
--#
INSERT INTO ft VALUES('hello world', 'a b c d');
--#
CREATE VIRTUAL TABLE vt0 USING fts4(c0, prefix=1);
--#
INSERT INTO vt0 VALUES (0);
--#
INSERT INTO vt0(vt0) VALUES('optimize');
--#
CREATE VIRTUAL TABLE t1 using fts4(mailcontent);
--#
insert into t1(rowid, mailcontent) values
      (-4764623217061966105, 'we are going to upgrade'),
      (8324454597464624651, 'we are going to upgrade');
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'upgrade';
--#
INSERT INTO f_stat VALUES (1,x'3b3b3b3b3b3b3b28ffffffffffffffffff1807f9073481f1d43bc93b3b3b3b3b3b3b3b3b3b18073b3b3b3b3b3b3b9b003b');
--#
CREATE VIRTUAL TABLE xyz USING fts3();
--#
SELECT * FROM xyz WHERE xyz MATCH 'a NEAR/4294836224 a';
--#
INSERT INTO f(f) VALUES ('merge=69,59');
--#
WITH data(i) AS (
      SELECT 1 UNION ALL SELECT i+1 FROM data WHERE i<200
    )
    INSERT INTO t2(c198, c199) SELECT v1(i), v2(i) FROM data;
--#
CREATE VIRTUAL TABLE x USING fts4(y,z);
--#
INSERT INTO x VALUES('aaa bbb ccc ddd', 'bbb ddd aaa ccc');
--#
SELECT * FROM x where y MATCH 'bbb NEAR/6 aaa';
--#
CREATE VIRTUAL TABLE t2 USING fts4(a, b);
--#
INSERT INTO t2 VALUES('A B C', 'A D E');
--#
SELECT * FROM t2 where t2 MATCH 'a:A NEAR E'
--#
SELECT docid FROM t1 WHERE content MATCH 'one NEAR/0 three'
--#
SELECT docid FROM t1 WHERE content MATCH 'one NEAR/1 two'
--#
SELECT docid FROM t1 WHERE content MATCH 'one NEAR/1 three'
--#
SELECT docid FROM t1 WHERE content MATCH 'three NEAR/1 one'
--#
SELECT docid FROM t1 WHERE content MATCH '"one two" NEAR/1 five'
--#
SELECT docid FROM t1 WHERE content MATCH '"one two" NEAR/2 five'
--#
SELECT docid FROM t1 WHERE content MATCH 'one NEAR four'
--#
SELECT docid FROM t1 WHERE content MATCH 'four NEAR three'
--#
SELECT docid FROM t1 WHERE content MATCH '"four five" NEAR/0 three'
--#
SELECT docid FROM t1 WHERE content MATCH '"four five" NEAR/2 one'
--#
SELECT docid FROM t1 WHERE content MATCH '"four five" NEAR/1 one'
--#
SELECT docid FROM t1 WHERE content MATCH 'five NEAR/1 "two three"'
--#
SELECT docid FROM t1 WHERE content MATCH 'one NEAR five'
--#
SELECT docid FROM t1 WHERE content MATCH 'four NEAR four'
--#
SELECT docid FROM t1 WHERE content MATCH 'one NEAR two NEAR one'
--#
SELECT docid FROM t1 WHERE content MATCH '"one three" NEAR/0 "four five"'
--#
SELECT docid FROM t1 WHERE content MATCH '"four five" NEAR/0 "one three"'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'A NEAR/0 B'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'B NEAR/0 A'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH '"C D" NEAR/0 A'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'A NEAR/0 "C D"'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'A NEAR A'
--#
INSERT INTO t1 VALUES('A A A');
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'A NEAR/2 A';
--#
INSERT INTO t1 VALUES('A A A A');
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'A NEAR A NEAR A';
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'three NEAR/1 one'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'one NEAR/1 three'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'three NEAR/1 two'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'three NEAR/2 two'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'two NEAR/2 three'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH 'three NEAR/0 "two four"'
--#
SELECT offsets(t1) FROM t1 WHERE content MATCH '"two four" NEAR/0 three'
--#
SELECT snippet(t1) FROM t1 WHERE content MATCH 'specification NEAR supports'
--#
SELECT docid FROM t1 WHERE content MATCH 'specification attach'
--#
SELECT docid FROM t1 WHERE content MATCH 'specification NEAR attach'
--#
SELECT docid FROM t1 WHERE content MATCH 'specification NEAR/18 attach'
--#
SELECT docid FROM t1 WHERE content MATCH 'specification NEAR/19 attach'
--#
SELECT docid FROM t1 WHERE content MATCH 'specification NEAR/000018 attach'
--#
SELECT docid FROM t1 WHERE content MATCH 'specification NEAR/000019 attach'
--#
SELECT docid FROM t1 WHERE content MATCH 'abbrev zygosis'
--#
SELECT docid FROM t1 WHERE content MATCH 'abbrev NEAR zygosis'
--#
SELECT docid FROM t1 WHERE content MATCH 'abbrev NEAR/100 zygosis'
--#
SELECT docid FROM t1 WHERE content MATCH 'abbrev NEAR/1000 zygosis'
--#
SELECT docid FROM t1 WHERE content MATCH 'abbrev NEAR/10000 zygosis'
--#
INSERT INTO t1(content) VALUES('A X B C D A B');
--#
INSERT INTO t1(content) VALUES(
    'one two three two four six three six nine four eight twelve'
  );
--#
INSERT INTO t1(content) VALUES('
    This specification defines Cascading Style Sheets, level 2 (CSS2). CSS2 is a style sheet language that allows authors and users to attach style (e.g., fonts, spacing, and aural cues) to structured documents (e.g., HTML documents and XML applications). By separating the presentation style of documents from the content of documents, CSS2 simplifies Web authoring and site maintenance.

    CSS2 builds on CSS1 (see [CSS1]) and, with very few exceptions, all valid CSS1 style sheets are valid CSS2 style sheets. CSS2 supports media-specific style sheets so that authors may tailor the presentation of their documents to visual browsers, aural devices, printers, braille devices, handheld devices, etc. This specification also supports content positioning, downloadable fonts, table layout, features for internationalization, automatic counters and numbering, and some properties related to user interface.
  ')
--#
INSERT INTO t1 VALUES('
      abbrev aberrations abjurations aboding abr abscesses absolutistic
      abstention abuses acanthuses acceptance acclaimers accomplish
      accoutring accusation acetonic acid acolytes acquitting acrylonitrile
      actives acyclic addicted adenoid adjacently adjusting admissible
      adoption adulated advantaging advertisers aedes aerogramme aetiology
      affiliative afforest afterclap agamogenesis aggrade agings agonize
      agron ailurophile airfreight airspeed alarmists alchemizing
      alexandrines alien aliped all allergenic allocator allowances almost
      alphabetizes altho alvine amaurosis ambles ameliorate amicability amnio
      amour ampicillin amusement anadromous analogues anarchy anchormen
      anecdota aneurin angst animating anlage announcements anodized
      answerable antemeridian anthracene antiabortionist anticlimaxes
      antifriction antimitotic antiphon antiques antithetic anviled
      apatosaurus aphrodisia apodal aposiopesis apparatus appendectomies
      applications appraisingly appropriate apteryx arabinose
      arboricultural archdeaconates archipelago ardently arguers armadillo
      arnicas arrayed arrowy arthroscope artisans ascensive ashier
      aspersorium assail assentor assignees assonants astereognosis
      astringency astutest atheistical atomize attachment attenuates
      attrahent audibility augite auricle auteurists autobus autolysis
      autosome avenge avidest aw awl ayes babirusa backbeats backgrounder
      backseat backswings baddie bagnios baked balefuller ballista balmily
      bandbox bandylegged bankruptcy baptism barbering bargain barneys
      barracuda barterer bashes bassists bathers batterer bavardage
      beachfront beanstalk beauteous become bedim bedtimes beermats begat
      begun belabors bellarmine belongings bending benthos bereavements
      besieger bestialized betide bevels biases bicarbonates bidentate bigger
      bile billow bine biodynamics biomedicine biotites birding bisection
      bitingly bkg blackheads blaeberry blanking blatherer bleeper blindage
      blithefulness blockish bloodstreams bloused blubbing bluestocking
      blurted boatbill bobtailed boffo bold boltrope bondservant bonks
      bookbinding bookworm booting borating boscages botchers bougainvillea
      bounty bowlegged boyhood bracketed brainstorm brandishes
      braunschweigers brazilin breakneck breathlessness brewage bridesmaids
      brighter brisker broader brokerages bronziest browband brunets bryology
      bucking budlike bugleweed bulkily bulling bummer bunglers bureau burgs
      burrito bushfire buss butlery buttressing bylines cabdriver cached
      cadaverousnesses cafeterias cakewalk calcifies calendula callboy calms
      calyptra camisoles camps candelabrum caned cannolis canoodling cantors
      cape caponize capsuling caracoled carbolics carcase carditis caretakers
      carnallite carousel carrageenan cartels carves cashbook castanets
      casuistry catalyzer catchers categorizations cathexis caucuses
      causeway cavetto cede cella cementite centenary centrals ceramics ceria
      cervixes chafferer chalcopyrites chamfers change chaotically
      characteristically charivari chases chatterer cheats cheeks chef
      chemurgy chetah chickaree chigoes chillies chinning chirp chive
      chloroforms chokebore choplogic chorioids chromatic chronically
      chubbiest chunder chutzpah cimetidine cinque circulated circumscribe
      cirrose citrin claddagh clamorousness clapperboards classicalism
      clauses cleanse clemency clicker clinchers cliquiest clods closeting
      cloudscape clucking cnidarian coalfish coatrack coca cockfights coddled
      coeducation coexistence cognitively coiffed colatitude collage
      collections collinear colonelcy colorimetric columelliform combos
      comforters commence commercialist commit commorancy communized compar
      compendiously complainers compliance composition comprised comradery
      concelebrants concerted conciliation concourses condensate
      condonations confab confessionals confirmed conforming congeal
      congregant conjectured conjurers connoisseurs conscripting
      conservator consolable conspired constricting consuls contagious
      contemporaneity contesters continuities contractors contrarian
      contrive convalescents convents convexly convulsed cooncan coparcenary
      coprolite copyreader cordially corklike cornflour coroner corralling
      corrigible corsages cosies cosmonauts costumer cottontails counselings
      counterclaim counterpane countertenors courageously couth coveting
      coworker cozier cracklings crampon crappies craved cream credenzas
      crematoriums cresol cricoid crinkle criterion crocodile crore crossover
      crowded cruelest crunch cruzeiros cryptomeria cubism cuesta culprit
      cumquat cupped curdle curly cursoring curvy customized cutting cyclamens
      cylindrical cytaster dachshund daikon damages damselfly dangling
      darkest databanks dauphine dazzling deadpanned deathday debauchers
      debunking decameter decedents decibel decisions declinations
      decomposition decoratively decretive deduct deescalated defecating
      deferentially definiendum defluxion defrocks degrade deice dekaliters
      deli delinquencies deludedly demarcates demineralizers demodulating
      demonstrabilities demurred deniabilities denouncement denudation
      departure deplorable deposing depredatory deputizes derivational
      desalinization descriptors desexes desisted despising destitute
      detectability determiner detoxifying devalued devilries devotions
      dextrous diagenesis dialling diaphoresis diazonium dickeys diddums
      differencing dig dignified dildo dimetric dineric dinosaurs diplodocus
      directer dirty disagrees disassembler disburses disclosures
      disconcerts discountability discrete disembarrass disenthrone
      disgruntled dishpans disintegrators dislodged disobedient
      dispassionate dispiritednesses dispraised disqualifying
      dissatisfying dissidence dissolvers distich distracting distrusts
      ditto diverse divineness dizzily dockyard dodgers doggish doited dom
      dominium doohickey doozie dorsum doubleheaders dourer downbeats
      downshifted doyennes draftsman dramatic drawling dredge drifter
      drivelines droopier drowsed drunkards dubiosities duding dulcifying
      dumpcart duodecillion durable duteous dyed dysgenic eagles earplugs
      earwitness ebonite echoers economical ectothermous edibility educates
      effected effigies eggbeaters egresses ejaculates elasticize elector
      electrodynamometer electrophorus elem eligibly eloped emaciating
      embarcaderos embezzlers embosses embryectomy emfs emotionalizing
      empiricist emu enamels enchained encoded encrusts endeavored endogamous
      endothelioma energizes engager engrosses enl enologist enrolls ensphere
      enters entirety entrap entryways envies eosinophil epicentral
      epigrammatized episodic epochs equestrian equitably erect ernes
      errorless escalated eschatology espaliers essonite estop eternity
      ethnologically eudemonics euphonious euthenist evangelizations
      eventuality evilest evulsion examinee exceptionably exciter
      excremental execrably exemplars exhalant exhorter exocrine exothermic
      expected expends explainable exploratory expostulatory expunges
      extends externals extorts extrapolative extrorse eyebolt eyra
      facetiously factor faeries fairings fallacies falsities fancifulness
      fantasticalness farmhouse fascinate fatalistically fattener fave
      fearlessly featly federates feints fellowman fencers ferny
      fertilenesses feta feudality fibers fictionalize fiefs fightback
      filefish filmier finaglers fingerboards finochio firefly firmament
      fishmeal fitted fjords flagitiousnesses flamen flaps flatfooting
      flauntier fleapit fleshes flickertail flints floaty floorboards
      floristic flow fluffily fluorescein flutes flyspecks foetal folderols
      followable foolhardier footlockers foppish forceless foredo foreknows
      foreseeing foretaste forgather forlorn formidableness fortalice
      forwarding founding foxhunting fragmentarily frangipani fray freeform
      freezable freshening fridges frilliest frizzed frontbench frottages
      fruitcake fryable fugleman fulminated functionalists fungoid furfuran
      furtive fussy fwd gadolinium galabias gallinaceous galvanism gamers
      gangland gaoling garganey garrisoning gasp gate gauger gayety geed
      geminately generalissimos genii gentled geochronology geomorphic
      geriatricians gesellschaft ghat gibbeting giggles gimps girdlers
      glabella glaive glassfuls gleefully glistered globetrotted glorifier
      gloving glutathione glyptodont goaled gobsmacked goggliest golliwog
      goobers gooseberries gormandizer gouramis grabbier gradually grampuses
      grandmothers granulated graptolite gratuitously gravitates greaten
      greenmailer greys grills grippers groan gropingly grounding groveling
      grueled grunter guardroom guggle guineas gummed gunnysacks gushingly
      gutturals gynecoid gyrostabilizer habitudes haemophilia hailer hairs
      halest hallow halters hamsters handhelds handsaw hangup haranguer
      hardheartedness harlotry harps hashing hated hauntingly hayrack
      headcases headphone headword heartbreakers heaters hebephrenia
      hedonist heightening heliozoan helots hemelytron hemorrhagic hent
      herbicides hereunto heroines heteroclitics heterotrophs hexers
      hidebound hies hightails hindmost hippopotomonstrosesquipedalian
      histologist hittable hobbledehoys hogans holdings holocrine homegirls
      homesteader homogeneousness homopolar honeys hoodwinks hoovered
      horizontally horridness horseshoers hospitalization hotdogging houri
      housemate howitzers huffier humanist humid humors huntress husbandmen
      hyaenas hydride hydrokinetics hydroponically hygrothermograph
      hyperbolically hypersensitiveness hypnogogic hypodermically
      hypothermia iatrochemistry ichthyological idealist ideograms idling
      igniting illegal illuminatingly ilmenite imbibing immateriality
      immigrating immortalizes immures imparts impeder imperfection
      impersonated implant implying imposition imprecating imprimis
      improvising impv inanenesses inaugurate incapably incentivize
      incineration incloses incomparableness inconsequential incorporate
      incrementing incumbered indecorous indentation indicative indignities
      indistinguishably indoors indulges ineducation inerrable
      inexperienced infants infestations infirmnesses inflicting
      infracostal ingathered ingressions inheritances iniquity
      injuriousnesses innervated inoculates inquisitionist insectile
      insiders insolate inspirers instatement instr insulates intactness
      intellects intensifies intercalations intercontinental interferon
      interlarded intermarrying internalizing interpersonally
      interrelatednesses intersperse interviewees intolerance
      intransigents introducing intubates invades inventing inveterate
      invocate iodides irenicism ironsmith irreducibly irresistibility
      irriguous isobarisms isometrically issuable itineracies jackdaws
      jaggery jangling javelins jeeringly jeremiad jeweler jigsawing jitter
      jocosity jokester jot jowls judicative juicy jungly jurists juxtaposed
      kalpa karstify keddah kendo kermesses keynote kibbutznik kidnaper
      kilogram kindred kingpins kissers klatch kneads knobbed knowingest
      kookaburras kruller labefaction labyrinths lacquer laddered lagoons
      lambency laminates lancinate landscapist lankiness lapse larked lasso
      laterite laudableness laundrywomen lawgiver laypersons leafhoppers
      leapfrogs leaven leeches legated legislature leitmotifs lenients
      leprous letterheads levelling lexicographically liberalists
      librettist licorice lifesaving lightheadedly likelier limekiln limped
      lines linkers lipoma liquidator listeners litharge litmus
      liverishnesses loamier lobeline locative locutionary loggier loiterer
      longevity loomed loping lotion louts lowboys luaus lucrativeness lulus
      lumpier lungi lush luthern lymphangial lythraceous machinists maculate
      maggot magnetochemistry maharani maimers majored malaprops malignants
      maloti mammary manchineel manfully manicotti manipulativenesses
      mansards manufactories maraschino margin markdown marooning marshland
      mascaraing massaging masticate matchmark matings mattes mausoleum
      mayflies mealworm meataxe medevaced medievalist meetings megavitamin
      melded melodramatic memorableness mendaciousnesses mensurable
      mercenaries mere meronymous mesmerizes mestee metallurgical
      metastasize meterages meticulosity mewed microbe microcrystalline
      micromanager microsporophyll midiron miffed milder militiamen
      millesimal milometer mincing mingily minims minstrelsy mires
      misanthropic miscalculate miscomprehended misdefines misery mishears
      misled mispickel misrepresent misspending mistranslate miswriting
      mixologists mobilizers moderators modulate mojo mollies momentum monde
      monied monocles monographs monophyletic monotonousness moocher
      moorages morality morion mortally moseyed motherly motorboat mouldering
      mousers moveables mucky mudslides mulatto multicellularity
      multipartite multivalences mundanities murkiest mushed muskiness
      mutability mutisms mycelia myosotis mythicist nacred namable napkin
      narghile nastiness nattering nauseations nearliest necessitate
      necrophobia neg negotiators neologizes nephrotomy netiquette
      neurophysiology newbie newspaper niccolite nielsbohriums nightlong
      nincompoops nitpicked nix noddling nomadize nonadhesive noncandidates
      nonconducting nondigestible nones nongreasy nonjoinder nonoccurrence
      nonporousness nonrestrictive nonstaining nonuniform nooses northwards
      nostalgic notepaper nourishment noyades nuclides numberless numskulls
      nutmegged nymphaea oatmeal obis objurgators oblivious obsequiousness
      obsoletism obtruding occlusions ocher octettes odeums offcuts
      officiation ogival oilstone olestras omikron oncogenesis onsetting
      oomphs openly ophthalmoscope opposites optimum orangutans
      orchestrations ordn organophosphates origin ornithosis orthognathous
      oscillatory ossuaries ostracized ounce outbreaks outearning outgrows
      outlived outpoints outrunning outspends outwearing overabound
      overbalance overcautious overcrowds overdubbing overexpanding
      overgraze overindustrialize overlearning overoptimism overproducing
      overripe overshadowing overspreading overstuff overtones overwind ow
      oxidizing pacer packs paganish painstakingly palate palette pally
      palsying pandemic panhandled pantheism papaws papped parading
      parallelize paranoia parasitically pardners parietal parodied pars
      participator partridgeberry passerines password pastors
      paterfamiliases patination patrolman paunch pawnshops peacekeeper
      peatbog peculator pedestrianism peduncles pegboard pellucidnesses
      pendency penitentiary penstock pentylenetetrazol peptidase perched
      perennial performing perigynous peripheralize perjurer permissively
      perpetuals persistency perspicuously perturbingly pesky petcock
      petrologists pfennige pharmacies phenformin philanderers
      philosophically phonecards phosgenes photocomposer photogenic photons
      phototype phylloid physiotherapeutics picadores pickup pieces pigging
      pilaster pillion pimples pinioned pinpricks pipers pirogi pit
      pitifullest pizza placental plainly planing plasmin platforming
      playacts playwrights plectra pleurisy plopped plug plumule plussed
      poaches poetasters pointless polarize policyholder polkaed
      polyadelphous polygraphing polyphonous pomace ponderers pooch poplar
      porcelains portableness portly positioning postage posthumously
      postponed potages potholed poulard powdering practised pranksters
      preadapt preassigning precentors precipitous preconditions predefined
      predictors preengage prefers prehumans premedical prenotification
      preplanning prepuberty presbytery presentation presidia prestissimo
      preterites prevailer prewarmed priding primitively principalships
      prisage privileged probed prochurch proctoscope products proficients
      prognathism prohibiting proletarianisms prominence promulgates
      proofreading property proportions prorate proselytize prosthesis
      proteins prototypic provenances provitamin prudish pseudonymities
      psychoanalysts psychoneuroses psychrometer publishable pufferies
      pullet pulses punchy punkins purchased purities pursers pushover
      putridity pylons pyrogenous pzazz quadricepses quaff qualmish quarriers
      quasilinear queerness questionnaires quieten quintals quislings quoits
      rabidness racketeers radiative radioisotope radiotherapists ragingly
      rainband rakishness rampagers rands raped rare raspy ratiocinator
      rattlebrain ravening razz reactivation readoption realm reapportioning
      reasoning reattempts rebidding rebuts recapitulatory receptiveness
      recipes reckonings recognizee recommendatory reconciled reconnoiters
      recontaminated recoupments recruits recumbently redact redefine
      redheaded redistributable redraw redwing reeled reenlistment reexports
      refiles reflate reflowing refortified refried refuses regelate
      registrant regretting rehabilitative reigning reinduced reinstalled
      reinvesting rejoining relations relegates religiosities reluctivity
      remastered reminisce remodifying remounted rends renovate reordered
      repartee repel rephrase replicate repossessing reprint reprogramed
      repugnantly requiter rescheduling resegregate resettled residually
      resold resourcefulness respondent restating restrainedly resubmission
      resurveyed retaliating retiarius retorsion retreated retrofitting
      returning revanchism reverberated reverted revitalization
      revolutionize rewind rhapsodizing rhizogenic rhythms ricketinesses
      ridicule righteous rilles rinks rippliest ritualize riyals roast rockery
      roguish romanizations rookiest roquelaure rotation rotundity rounder
      routinizing rubberize rubricated ruefully ruining rummaged runic
      russets ruttish sackers sacrosanctly safeguarding said salaciousness
      salinity salsas salutatorians sampan sandbag saned santonin
      saprophagous sarnies satem saturant savaged sawbucks scablike scalp
      scant scared scatter schedulers schizophrenics schnauzers schoolmarms
      scintillae scleroses scoped scotched scram scratchiness screwball
      scripting scrubwomen scrutinizing scumbled scuttled seals seasickness
      seccos secretions secularizing seditiousnesses seeking segregators
      seize selfish semeiology seminarian semitropical sensate sensors
      sentimo septicemic sequentially serener serine serums
      sesquicentennials seventeen sexiest sforzandos shadowing shallot
      shampooing sharking shearer sheered shelters shifter shiner shipper
      shitted shoaled shofroth shorebirds shortsightedly showboated shrank
      shrines shucking shuttlecocks sickeningly sideling sidewise sigil
      signifiers siliceous silty simony simulative singled sinkings sirrah
      situps skateboarder sketchpad skim skirmished skulkers skywalk slander
      slating sleaziest sleepyheads slicking slink slitting slot slub
      slumlords smallest smattered smilier smokers smriti snailfish snatch
      snides snitching snooze snowblowers snub soapboxing socialite sockeyes
      softest sold solicitings solleret sombreros somnolencies sons sopor
      sorites soubrette soupspoon southpaw spaces spandex sparkers spatially
      speccing specking spectroscopists speedsters spermatics sphincter
      spiffied spindlings spirals spitball splayfeet splitter spokeswomen
      spooled sportily spousals sprightliness sprogs spurner squalene
      squattered squelches squirms stablish staggerings stalactitic stamp
      stands starflower starwort stations stayed steamroll steeplebush
      stemmatics stepfathers stereos steroid sticks stillage stinker
      stirringly stockpiling stomaching stopcock stormers strabismuses
      strainer strappado strawberries streetwise striae strikeouts strives
      stroppiest stubbed study stunting style suavity subchloride subdeb
      subfields subjoin sublittoral subnotebooks subprograms subside
      substantial subtenants subtreasuries succeeding sucked sufferers
      sugarier sulfaguanidine sulphating summerhouse sunbonnets sunned
      superagency supercontinent superheroes supernatural superscribing
      superthin supplest suppositive surcease surfs surprise survey
      suspiration svelte swamplands swashes sweatshop swellhead swindling
      switching sworn syllabuses sympathetics synchrocyclotron syndic
      synonymously syringed tablatures tabulation tackling taiga takas talker
      tamarisks tangential tans taproom tarpapers taskmaster tattiest
      tautologically taxied teacup tearjerkers technocracies teepee
      telegenic telephony telexed temperaments temptress tenderizing tensed
      tenuring tergal terned terror testatrices tetherball textile thatched
      their theorem thereof thermometers thewy thimerosal thirsty
      thoroughwort threateningly thrived through thumbnails thwacks
      ticketing tie til timekeepers timorousness tinkers tippers tisane
      titrating toastmaster toff toking tomb tongs toolmakings topes topple
      torose tortilla totalizing touchlines tousling townsmen trachea
      tradeable tragedienne traitorous trances transcendentalists
      transferrable tranship translating transmogrifying transportable
      transvestism traumatize treachery treed trenail tressing tribeswoman
      trichromatism triennials trikes trims triplicate tristich trivializes
      trombonist trots trouts trued trunnion tryster tubes tulle tundras turban
      turgescence turnround tutelar tweedinesses twill twit tympanum typists
      tzarists ulcered ultramodern umbles unaccountability unamended
      unassertivenesses unbanned unblocked unbundled uncertified unclaimed
      uncoated unconcerns unconvinced uncrossing undefined underbodice
      underemphasize undergrowth underpayment undershirts understudy
      underwritten undissolved unearthed unentered unexpended unfeeling
      unforeseen unfussy unhair unhinges unifilar unimproved uninvitingly
      universalization unknowns unlimbering unman unmet unnaturalness
      unornament unperturbed unprecedentedly unproportionate unread
      unreflecting unreproducible unripe unsatisfying unseaworthiness
      unsharable unsociable unstacking unsubtly untactfully untied untruest
      unveils unwilled unyokes upheave upraised upstart upwind urethrae
      urtexts usurers uvula vacillators vailed validation valvule vanities
      varia variously vassaled vav veggies velours venerator ventrals
      verbalizes verification vernacularized verticality vestigially via
      vicariously victoriousness viewpoint villainies vines violoncellist
      virtual viscus vital vitrify viviparous vocalizers voidable volleys
      volutes vouches vulcanology wackos waggery wainwrights waling wallowing
      wanking wardroom warmup wartiest washwoman watchman watermarks waverer
      wayzgoose weariest weatherstripped weediness weevil welcomed
      wentletrap whackers wheatworm whelp whf whinged whirl whistles whithers
      wholesomeness whosoever widows wikiup willowier windburned windsail
      wingspread winterkilled wisecracking witchgrass witling wobbliest
      womanliness woodcut woodworking woozy working worldwide worthiest
      wrappings wretched writhe wynd xylophone yardarm yea yelped yippee yoni
      yuks zealotry zigzagger zitherists zoologists zygosis');
--#
CREATE VIRTUAL TABLE xx USING fts3(x);
--#
INSERT INTO xx VALUES('A x x x B C x x');
--#
INSERT INTO xx VALUES('A B C x B x x C');
--#
INSERT INTO xx VALUES('A x x B C x x x');
--#
SELECT oid,extract(offsets(xx), x) FROM xx WHERE xx MATCH 'a OR (b NEAR/1 c)';
--#
DELETE FROM xx;
--#
INSERT INTO xx VALUES('A x x C x x x C');
--#
INSERT INTO xx(rowid, x) VALUES(1, 'A B C');
--#
INSERT INTO xx(rowid, x) VALUES(2, 'A x');
--#
INSERT INTO xx(rowid, x) VALUES(3, 'A B C');
--#
INSERT INTO xx(rowid, x) VALUES(4, 'A B C x x x x x x x B');
--#
INSERT INTO xx(rowid, x) VALUES(5, 'A x x x x x x x x x C');
--#
INSERT INTO xx(rowid, x) VALUES(6, 'A x x x x x x x x x x x B');
--#
INSERT INTO xx(rowid, x) VALUES(7, 'A B C');
--#
INSERT INTO xx(rowid, x) VALUES(6, 'A x');
--#
INSERT INTO xx(rowid, x) VALUES(5, 'A B C');
--#
INSERT INTO xx(rowid, x) VALUES(3, 'A x x x x x x x x x C');
--#
INSERT INTO xx(rowid, x) VALUES(2, 'A x x x x x x x x x x x B');
--#
SELECT oid,extract(offsets(xx), x) FROM xx WHERE xx MATCH 'a OR (b NEAR/1 c)'
  ORDER BY docid DESC;
--#
INSERT INTO x1 VALUES('A A A');
--#
SELECT offsets(x1) FROM x1 WHERE x1 MATCH 'a OR b AND c NEAR d'
--#
CREATE VIRTUAL TABLE t1 USING fts4(prefix='1,3,6');
--#
CREATE VIRTUAL TABLE p1 USING fts4term(t1, 1);
--#
CREATE VIRTUAL TABLE p2 USING fts4term(t1, 2);
--#
CREATE VIRTUAL TABLE p3 USING fts4term(t1, 3);
--#
CREATE VIRTUAL TABLE terms USING fts4term(t1);
--#
INSERT INTO t1 VALUES('sqlite mysql firebird');
--#
SELECT term FROM p1
--#
SELECT term FROM p2
--#
SELECT term FROM p3
--#
SELECT term FROM terms;
--#
INSERT INTO t1 VALUES('FTS3 and FTS4 are an SQLite virtual table modules');
--#
INSERT INTO t1 VALUES('that allows users to perform full-text searches on');
--#
INSERT INTO t1 VALUES('a set of documents. The most common (and');
--#
INSERT INTO t1 VALUES('effective) way to describe full-text searches is');
--#
INSERT INTO t1 VALUES('"what Google, Yahoo and Altavista do with');
--#
INSERT INTO t1 VALUES('documents placed on the World Wide Web". Users');
--#
INSERT INTO t1 VALUES('input a term, or series of terms, perhaps');
--#
INSERT INTO t1 VALUES('connected by a binary operator or grouped together');
--#
INSERT INTO t1 VALUES('into a phrase, and the full-text query system');
--#
INSERT INTO t1 VALUES('finds the set of documents that best matches those');
--#
INSERT INTO t1 VALUES('terms considering the operators and groupings the');
--#
INSERT INTO t1 VALUES('user has specified. This article describes the');
--#
INSERT INTO t1 VALUES('deployment and usage of FTS3 and FTS4.');
--#
INSERT INTO t1 VALUES('FTS1 and FTS2 are obsolete full-text search');
--#
INSERT INTO t1 VALUES('modules for SQLite. There are known issues with');
--#
INSERT INTO t1 VALUES('these older modules and their use should be');
--#
INSERT INTO t1 VALUES('avoided. Portions of the original FTS3 code were');
--#
INSERT INTO t1 VALUES('contributed to the SQLite project by Scott Hess of');
--#
INSERT INTO t1 VALUES('Google. It is now developed and maintained as part');
--#
INSERT INTO t1 VALUES('of SQLite. ');
--#
DELETE FROM t1 WHERE docid%2;
--#
CREATE VIRTUAL TABLE t2 USING fts4(prefix='1,2,3');
--#
INSERT INTO t2 VALUES('On 12 September the wind direction turned and');
--#
INSERT INTO t2 VALUES('William''s fleet sailed. A storm blew up and the');
--#
INSERT INTO t2 VALUES('fleet was forced to take shelter at');
--#
INSERT INTO t2 VALUES('Saint-Valery-sur-Somme and again wait for the wind');
--#
INSERT INTO t2 VALUES('to change. On 27 September the Norman fleet');
--#
INSERT INTO t2 VALUES('finally set sail, landing in England at Pevensey');
--#
INSERT INTO t2 VALUES('Bay (Sussex) on 28 September. William then moved');
--#
INSERT INTO t2 VALUES('to Hastings, a few miles to the east, where he');
--#
INSERT INTO t2 VALUES('built a prefabricated wooden castle for a base of');
--#
INSERT INTO t2 VALUES('operations. From there, he ravaged the hinterland');
--#
INSERT INTO t2 VALUES('and waited for Harold''s return from the north.');
--#
SELECT optimize(t2) FROM t2 LIMIT 1
--#
CREATE VIRTUAL TABLE t3 USING fts4(prefix="1,4");
--#
INSERT INTO t3 VALUES('one two three');
--#
INSERT INTO t3 VALUES('four five six');
--#
INSERT INTO t3 VALUES('seven eight nine');
--#
SELECT * FROM t3 WHERE t3 MATCH 'f*'
--#
SELECT * FROM t3 WHERE t3 MATCH 'four*'
--#
SELECT * FROM t3 WHERE t3 MATCH 's*'
--#
SELECT * FROM t3 WHERE t3 MATCH 'sev*'
--#
SELECT * FROM t3 WHERE t3 MATCH 'one*'
--#
CREATE VIRTUAL TABLE t1 USING fts4(prefix=0);
--#
INSERT INTO t1 VALUES('Twas Mulga Bill, from Eaglehawk, ');
--#
INSERT INTO t2 VALUES('Twas Mulga Bill, from Eaglehawk, ');
--#
SELECT md5sum(quote(root)) FROM t1_segdir;
--#
CREATE VIRTUAL TABLE t1 USING fts4(prefix="1,0,2");
--#
CREATE VIRTUAL TABLE t2 USING fts4(prefix="1,2");
--#
INSERT INTO t1 VALUES('that caught the cycling craze;');
--#
INSERT INTO t2 VALUES('that caught the cycling craze;');
--#
CREATE VIRTUAL TABLE t1 USING fts4(prefix="1,3,2");
--#
INSERT INTO t1 VALUES('He turned away the good old horse');
--#
INSERT INTO t2 VALUES('He turned away the good old horse');
--#
CREATE VIRTUAL TABLE t1 USING fts4(prefix="1,600,2");
--#
INSERT INTO t1 VALUES('that served him many days;');
--#
INSERT INTO t2 VALUES('that served him many days;');
--#
CREATE VIRTUAL TABLE t1 USING fts4(prefix="2147483647,2147483648,2147483649");
--#
CREATE VIRTUAL TABLE t2 USING fts4(prefix=);
--#
INSERT INTO t1 VALUES('He dressed himself in cycling clothes');
--#
INSERT INTO t2 VALUES('He dressed himself in cycling clothes');
--#
SELECT docid FROM t6 WHERE t6 MATCH '"a* b"';
--#
SELECT docid FROM t6 WHERE t6 MATCH 'a*';
--#
SELECT docid FROM t6 WHERE t6 MATCH 'a* b';
--#
CREATE VIRTUAL TABLE t4 USING fts4(prefix="abc");
--#
CREATE VIRTUAL TABLE t4 USING fts4(prefix="");
--#
CREATE VIRTUAL TABLE t5 USING fts4(prefix="-1");
--#
DROP TABLE temp.prefixes
--#
DROP TABLE temp.terms
--#
DROP TABLE IF EXISTS fts3check1;
--#
DROP TABLE IF EXISTS fts3check2;
--#
DROP TABLE IF EXISTS temp.terms;
--#
DROP TABLE IF EXISTS temp.prefixes;
--#
CREATE TEMP TABLE terms AS SELECT * FROM fts3check1;
--#
CREATE TEMP TABLE prefixes AS SELECT * FROM fts3check2;
--#
CREATE INDEX temp.idx ON prefixes(term);
--#
DROP TABLE fts3check1;
--#
DROP TABLE fts3check2;
--#
SELECT term, docid, col, pos FROM temp.terms
--#
SELECT md5sum(quote(root)) FROM t2_segdir
--#
SELECT md5sum(quote(root)) FROM t1_segdir
--#
CREATE VIRTUAL TABLE t1 USING fts4(x, prefix="2,3");
--#
INSERT INTO t1 VALUES('T TX T TX T TX T TX T TX');
--#
INSERT INTO t1 SELECT * FROM t1 LIMIT 10;
--#
DELETE FROM t1 WHERE docid > 5;
--#
SELECT * FROM t1 WHERE t1 MATCH 'T*';
--#
CREATE VIRTUAL TABLE t2 USING FTS4;
--#
INSERT INTO t2 VALUES('it was the first time in history');
--#
UPDATE t2_content SET c0content = X'1234'
--#
CREATE VIRTUAL TABLE t3 USING FTS4(a, b);
--#
INSERT INTO t3 VALUES('no gestures', 'another intriguing discovery by observing the hand gestures (called beats) people make while speaking. Research has shown that such gestures do more than add visual emphasis to our words (many people gesture while they''re on the telephone, for example); it seems they actually help our brains find words');
--#
CREATE VIRTUAL TABLE ft4 USING fts4(x);
--#
SELECT matchinfo(t2, 'abcd') FROM t2 WHERE t2 MATCH 'history'
--#
INSERT INTO t1 VALUES('The source code for SQLite is in the public');
--#
CREATE VIRTUAL TABLE zoink USING fts3;
--#
INSERT INTO zoink VALUES('The apple falls far from the tree');
--#
SELECT docid FROM zoink WHERE zoink MATCH '(apple oranges) AND apple'
--#
SELECT docid FROM zoink WHERE zoink MATCH 'apple AND (oranges apple)'
--#
CREATE VIRTUAL TABLE foobar using FTS3(description, tokenize porter);
--#
INSERT INTO foobar (description) values ('
      Filed under: Emerging Technologies, EV/Plug-in, Hybrid, Chevrolet, GM, 
      ZENN 2011 Chevy Volt - Click above for high-res image gallery There are 
      16 days left in the month of December. Besides being time for most 
      Americans to kick their Christmas shopping sessions into high gear and
      start planning their resolutions for 2010, it also means that there''s
      precious little time for EEStor to "deliver functional technology" to
      Zenn Motors as promised. Still, the promises held out by the secretive
      company are too great for us to forget about entirely. We''d love for
      EEStor''s claims to be independently verified and proven accurate, as
      would just about anyone else looking to break free of petroleum in fav
    ');
--#
SELECT docid FROM foobar WHERE description MATCH '"high sp d"'
--#
SELECT mit(matchinfo(foobar)) FROM foobar WHERE foobar MATCH 'the'
--#
CREATE TABLE t1(number INTEGER PRIMARY KEY, date);
--#
CREATE INDEX i1 ON t1(date);
--#
CREATE VIRTUAL TABLE ft USING fts3(title);
--#
CREATE TABLE bt(title);
--#
SELECT rowid FROM t4
--#
INSERT INTO t1 VALUES('one two', 'one');
--#
INSERT INTO t1 VALUES('one two', 'three');
--#
INSERT INTO t1 VALUES('one two', 'two');
--#
SELECT * FROM t1 WHERE t1 MATCH 'one' 
  ORDER BY rank(matchinfo(t1), 1.0, 1.0) DESC, rowid
--#
SELECT * FROM t1 WHERE t1 MATCH 'two' 
  ORDER BY rank(matchinfo(t1), 1.0, 1.0) DESC, rowid
--#
SELECT * FROM t1 ORDER BY rank(matchinfo(t1), 1.0, 1.0) DESC, rowid
--#
SELECT * FROM t1 ORDER BY rank(x'0000000000000000') DESC, rowid
--#
SELECT * FROM t1 ORDER BY rank(x'0100000001000000') DESC, rowid
--#
SELECT * FROM t1 ORDER BY rank(x'0000000100000001') DESC, rowid
--#
INSERT INTO t1 VALUES('We listened and looked sideways up!');
--#
INSERT INTO t1 VALUES('Fear at my heart, as at a cup,');
--#
INSERT INTO t1 VALUES('My life-blood seemed to sip!');
--#
INSERT INTO t1 VALUES('The stars were dim, and thick the night');
--#
INSERT INTO t1 VALUES('The steersman''s face by his lamp gleamed white;');
--#
CREATE TABLE t2ext(a, b);
--#
CREATE VIRTUAL TABLE t2 USING fts4(content=t2ext);
--#
CREATE VIRTUAL TABLE t1aux USING fts4aux(t1);
--#
CREATE VIRTUAL TABLE t2aux USING fts4aux(t2);
--#
INSERT INTO t2(rowid, a, b) VALUES(1, 'd e f', 'g h i');
--#
INSERT INTO t1 VALUES('j k l');
--#
INSERT INTO t2(rowid, a, b) VALUES(2, 'j k l', 'm n o');
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'stars'
--#
INSERT INTO t2 VALUES('one two three four five');
--#
INSERT INTO t2 VALUES('two three four five one');
--#
INSERT INTO t2 VALUES('three four five one two');
--#
INSERT INTO t2 VALUES('four five one two three');
--#
INSERT INTO t2 VALUES('five one two three four');
--#
SELECT snippet(t2, '[', ']') FROM t2 WHERE t2 MATCH 'one OR (four AND six)'
--#
SELECT snippet(t2, '[', ']') FROM t2 
  WHERE t2 MATCH 'one OR (four AND six)' 
  ORDER BY docid DESC
--#
INSERT INTO t2 VALUES('six');
--#
INSERT INTO t3 VALUES('[one two three]');
--#
SELECT snippet(t3) FROM t3 WHERE t3 MATCH 'one';
--#
SELECT snippet(t3) FROM t3 WHERE t3 MATCH 'two';
--#
SELECT snippet(t3) FROM t3 WHERE t3 MATCH 'three';
--#
SELECT snippet(t3) FROM t3 WHERE t3 MATCH 'one OR two OR three';
--#
INSERT INTO t4 VALUES('a b c d');
--#
SELECT snippet(t4, '[', ']', '...', 0, 0) FROM t4 WHERE t4 MATCH 'b';
--#
CREATE VIRTUAL TABLE t5 USING fts3(x);
--#
INSERT INTO t5 VALUES('a1 a2 a3');
--#
INSERT INTO t5 VALUES('a4 a5 a6');
--#
INSERT INTO t5 VALUES('a70 a71 a72');
--#
SELECT snippet(t5, '[', ']') FROM t5 WHERE t5 MATCH 
  'a1 OR a2 OR a3 OR a4 OR a5 OR a6 OR a7 OR a8 OR a9 OR a10 OR ' ||
  'a11 OR a12 OR a13 OR a14 OR a15 OR a16 OR a17 OR a18 OR a19 OR a10 OR ' ||
  'a21 OR a22 OR a23 OR a24 OR a25 OR a26 OR a27 OR a28 OR a29 OR a20 OR ' ||
  'a31 OR a32 OR a33 OR a34 OR a35 OR a36 OR a37 OR a38 OR a39 OR a30 OR ' ||
  'a41 OR a42 OR a43 OR a44 OR a45 OR a46 OR a47 OR a48 OR a49 OR a40 OR ' ||
  'a51 OR a52 OR a53 OR a54 OR a55 OR a56 OR a57 OR a58 OR a59 OR a50 OR ' ||
  'a61 OR a62 OR a63 OR a64 OR a65 OR a66 OR a67 OR a68 OR a69 OR a60 OR ' ||
  'a71 OR a72 OR a73 OR a74 OR a75 OR a76 OR a77 OR a78 OR a79 OR a70'
--#
SELECT snippet(t5, '[', ']', -1, 0) FROM t5 WHERE t5 MATCH 'a5'
--#
INSERT INTO ft VALUES('xxx xxx xxx xxx');
--#
DROP TABLE IF EXISTS ft;
--#
INSERT INTO ft VALUES('one two three four five six seven eight nine ten');
--#
INSERT INTO ft VALUES(
           'one two three four five '
        || 'six seven eight nine ten '
        || 'eleven twelve thirteen fourteen fifteen '
        || 'sixteen seventeen eighteen nineteen twenty '
        || 'one two three four five '
        || 'six seven eight nine ten '
        || 'eleven twelve thirteen fourteen fifteen '
        || 'sixteen seventeen eighteen nineteen twenty'
      );
--#
INSERT INTO ft VALUES(
        'one two three four five', 
        'four five six seven eight', 
        'seven eight nine ten eleven'
      );
--#
UPDATE ft SET b = NULL
--#
CREATE VIRTUAL TABLE ft USING fts3(x, y);
--#
CREATE VIRTUAL TABLE f USING fts3(b);
--#
INSERT INTO f VALUES ( x'746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001380230018218');
--#
SELECT  length(snippet(f))>0  FROM f WHERE b MATCH x'1065616e656d655a616c702a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e082a010f42014001380230018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a2f0a3d746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c2a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e082a011065616e656d655a616c702a2f65732e0f42014001380230018218021001081e0a3d746e6e6d64612e0f42';
--#
SELECT snippet(t0)  FROM t0 WHERE t0 MATCH x'0a4d4d4d4d320a4f52d70a310a310a4e4541520a0a31f6ce0a4f520a0a310a310a310a4f520a75fc2a242424' ;
--#
CREATE VIRTUAL TABLE t0 USING fts3(
      col0 INTEGER PRIMARY KEY,col1 VARCHAR(8),col2 BINARY,col3 BINARY
  );
--#
INSERT INTO t0 VALUES ('one', '1234','aaaa','bbbb');
--#
SELECT snippet(t0)  FROM t0 WHERE t0 MATCH 
  '(def AND (one NEAR abc)) OR one'
--#
INSERT INTO f VALUES (101,x'056522650565056505650d051e056505650565286505650565056505056505650565056505650565056505650565056505650565056505656505650565056505650d05650505656505650565ef65056505844c746e65650565056505650565056505650565056505650565058405800565056505650565056505651e650565056505650565056505650d056505056565056505650565056505840580056505650565056f05650565056505650565056505650565050565056505640565056505650565056505651e05650565056505650565056505650505656565056505650565056505651e0565056505650565056505650565052265056505650569056505650565056505650565056505650565056505650500406505650565056505650565056505000101e5c501014b010101c501c5c501010101f5010201010101014101017373737373737373737373737373737373737373737373737373737330737373737373737373737373737365056505650d051e05650565056528056505650d05650505656505650565650565056505650565056505e505650565056505656505650565056505650d05650505656505650565ef65056505844c746e65650565056505650565056505650565056505650565058405800565056505650565056505651e650565056505650565056505650d056505056565056505650565056505840580056505650565286505c705650565050565059494949494949494949494949494949494949494949494949494949494949494949494650565056505650565056505650565056505650565056505656505650565056505650d05650505656505650565ef650565058405056505650565056505650565056505650565056505650565058405800565056505650565056505651e650565056505650565056505650d056505056565056505650565056505840580056505650565056505650565056505650505650565056505650565056505650565056500000000000000000000000000000000000000000000000000000000000000000565056505656505650565056505650d056500000000000000000000000000000000000000000000000000000000000000000100000000000000ed0000000000ffffffffffffffffffffff0007ffffff0001c5c50001c5c50001c5c50001c5c50001c5c50001c5c50001e5c50001c5c50001c5c50001c5c50001c5c50001c5c5000100000014720000000000000016dac5c50001c5c50001c5c50001c5c50001c5c50001c5c50d0505656505650565ef650565058405056505650565056505650565056505650565056505650565058405800465056505650565056505651e650565056505650565056505650d05650505656505650565050565650584058005650565056505650565056505650565056522650565056505650d051e056505650561286505c70565056505056505650565056505650565056505650565056505650565056505656505650565056505650d05650505656505650565ef650565058405056505650565056505650565056505650565056505650565058405800565056505650565056505651e650565056505650565056505650d056505056565056505650565056505840580056505650565056505650565056505650565226505737373737373737373737373737373737373737373737373737373737373737373737373737373737373737373737373733a73737373737373737373737373737373737373737373737373737373737373737373737373737373737c7373737365056505650d051e05650565056528650565056505650505650565056505650565056505650565056505e505650565056505656505650565056505650d05650505656505650565ef65056505');
--#
SELECT  length(snippet(f))  FROM f WHERE b MATCH x'0565056505650565056505650565056505650565058405800565056505650565056505651e650565056505650565056505650d056505056565056505650565056505840580056505650565056505650565056505650565056505650565050565056505640565056505650565056505651e05650565056522650565056505650d051e056505650565286505650565056505056505650565056505650565056505650565056505650565056505656505650565056505650d05650505656505650565ef65056505844c746e65650565056505650565056505650565056505650565058405800565056505650565056505651e650565056505650565056505650d056505056565056505650565056505840580056505650565056f05650565056505650565056505650565050565056505640565056505650565056505651e05650565056505650565056505650505656565056505650565056505651e0565056505650565056505650565052265056505650569056505650565056505650565056505650565056505650500406505650565056505650565056505000101e5c501014b010101c501c5c501010101f50102010101010141010141010001017bf15905000000000017';
--#
CREATE VIRTUAL TABLE t2 USING fts4(order=desc);
--#
INSERT INTO t2 VALUES('aa bb');
--#
INSERT INTO t2 VALUES('bb cc');
--#
INSERT INTO t2 VALUES('cc aa');
--#
SELECT docid FROM t2 WHERE t2 MATCH 'aa';
--#
SELECT docid FROM t2 WHERE t2 MATCH 'aa' ORDER BY content;
--#
CREATE VIRTUAL TABLE t3 USING fts4(x, order=DESC);
--#
INSERT INTO t3(docid, x) VALUES(113382409004785664, 'aa');
--#
INSERT INTO t3(docid, x) VALUES(1, 'ab');
--#
SELECT rowid FROM t3 WHERE x MATCH 'a*' ORDER BY docid DESC;
--#
CREATE VIRTUAL TABLE t4 USING fts4(x);
--#
INSERT INTO t4(docid, x) VALUES(-113382409004785664, 'aa');
--#
INSERT INTO t4(docid, x) VALUES(1, 'ab');
--#
SELECT rowid FROM t4 WHERE x MATCH 'a*';
--#
CREATE VIRTUAL TABLE t1 USING fts3tokenize(simple);
--#
CREATE VIRTUAL TABLE t2 USING fts3tokenize();
--#
CREATE VIRTUAL TABLE t3 USING fts3tokenize(simple, '', 'xyz ');
--#
SELECT token FROM t3 WHERE input = '1x2x3x'
--#
SELECT token FROM t1 WHERE input = '1x2x3x'
--#
SELECT token FROM t3 WHERE input = '1''2x3x'
--#
SELECT token FROM t3 WHERE input = ''
--#
SELECT token FROM t3 WHERE input = NULL
--#
SELECT * FROM t3 WHERE input = 123
--#
SELECT * FROM t1 WHERE input = 'a b c' AND token = 'b';
--#
SELECT * FROM t1 WHERE token = 'b' AND input = 'a b c';
--#
SELECT * FROM t1 WHERE input < 'b' AND input = 'a b c';
--#
CREATE TABLE c1(x);
--#
INSERT INTO c1(x) VALUES('a b c');
--#
INSERT INTO c1(x) VALUES('d e f');
--#
SELECT * FROM c1, t1 WHERE input = x AND c1.rowid=t1.rowid;
--#
CREATE VIRTUAL TABLE tX USING fts3tokenize(nosuchtokenizer);
--#
CREATE VIRTUAL TABLE t4 USING fts3tokenize;
--#
CREATE VIRTUAL TABLE t USING fts4(tokenize=simple"");
--#
CREATE VIRTUAL TABLE u USING fts4(tokenize=unicode61"");
--#
CREATE VIRTUAL TABLE t1 USING fts3tokenize("simple");
--#
SELECT token FROM t1 WHERE input = 'A galaxy far, far away'
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, c, d, e,f,g,h,i,j,k,l,m,n,o,p,q,r);
--#
INSERT INTO t1 VALUES('X Y', '2', '3', '4', '5', '6', '7', '8', '9', '0',
                        'a','b','c','d','e','f','g','h');
--#
UPDATE t1_docsize SET size=x'88' WHERE docid=1;
--#
CREATE VIRTUAL TABLE t1 USING fts4(a,b,c,d);
--#
INSERT INTO t1 VALUES('one two','three four','five six','seven eight');
--#
SELECT quote(matchinfo(t1, 'l')) FROM t1 WHERE t1 MATCH 'X Y';
--#
UPDATE t1_stat SET value=x'01010101' WHERE id=0;
--#
SELECT quote(matchinfo(t1,'a')) FROM t1 WHERE t1 MATCH 'one two';
--#
UPDATE t1_stat SET value=x'010101' WHERE id=0;
--#
UPDATE t1_stat SET value=x'01' WHERE id=0;
--#
UPDATE t1_stat SET value=x'' WHERE id=0;
--#
CREATE VIRTUAL TABLE f USING fts4();
--#
INSERT INTO f_segdir VALUES (77,91,0,0,'255 77',x'0001308000004d5c4ddddddd4d4d7b4d4d4d614d8019ff4d05000001204d4d2e4d6e4d4d4d4b4d6c4d004d4d4d4d4d4d3d000000004d5d4d4d645d4d004d4d4d4d4d4d4d4d4d454d6910004d05ffff054d646c4d004d5d4d4d4d4d3d000000004d4d4d4d4d4d4d4d4d4d4d69624d4d4d04004d4d4d4d4d604d4ce1404d554d45');
--#
INSERT INTO f_segdir VALUES (77,108,0,0,'255 77',x'0001310000fa64004d4d4d3c5d4d654d4d4d614d8000ff4d05000001204d4d2e4d6e4d4d4dff4d4d4d4d4d4d00104d4d4d4d000000004d4d4d0400311d4d4d4d4d4d4d4d4d4d684d6910004d05ffff054d4d6c4d004d4d4d4d4d4d3d000000004d4d4d4d644d4d4d4d4d4d69624d4d4d03ed4d4d4d4d4d604d4ce1404d550080');
--#
INSERT INTO f_stat VALUES (0,x'80808080100000000064004d4d4d3c4d4d654d4d4d614d8000ff4df6ff1a00204d4d2e4d6e4d4d4d104d4d4d4d4d4d00104d4d4d4d4d4d69574d4d4d000031044d4d4d3e4d4d4c4d05004d6910');
--#
SELECT quote(matchinfo(f,'pnax')) from f where f match '0 1';
--#
INSERT INTO f_segdir VALUES (63,60,60,60,'60 60',x'3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c483c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c20003c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c283c3c3c3c3c3c3c3c3c3c3c223c3c3c3c3c3c3c3c3c');
--#
INSERT INTO f_segments VALUES (60,x'3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c5a3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c2a3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c5e3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c803c3c3c3c3c3c233c3c3c3c1c3c3c3c3c3c3c3c3c3c3c3c1b3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c273c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c1a3c3c3c3c3c3c000200003c3c3c3c3c3c3c3c3c3c3c3c3c383c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d898d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d3c3c3c3c3c3c3c3c3c3cba3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c1c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c00023c3c3c3c3c3c383c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3cbc3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c2c3c3c3c403c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c16161616161616163c3c3c3c3c3c3c3c3c3c3c3c3c583c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c2b3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c1c013c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c20003c3c3c3c3c3c3c3c3c3c3c800000003c3c3c3c3c3c3c2c3c3c3c3c3c3c353c08080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808f4080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808083c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c323c3c3c3c3c3c3c3c3c3c3c4f3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3cfcfcfcfcfcfcfcfcfcfcfc10fcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfd02fcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfcfc03e8fcfcfcfc3c3c3c3c3c3c8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d8d3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c553c3c3c3c3c3c3c3c3c3c3c3c3c573c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c000000803c3c4dd5d5a6d52cf3d5d5d5d5d5d5d5d5d5d5d5d5d5d53c3c3c3c3f3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c2d3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c013c3c3c3c00643c3c3c3ce93c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c263c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c363c3c3c3c3c3c3c3c3c3c3c3c3c3c543c3c3c3c3c3c3c3c3c3c273c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c330000003c3c3c3c3c3c3c3c3c3c3c3c3c3c4d3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c000010003c3c3c3c3c3c413c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c1c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c403c3c3c3c3c3c3c3c3c3c3c3cec0000fa3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c2d3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c4c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c5e3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c1b3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c593c3c3c3c3c3c243c3c373c3c3c3c3cff3c3c3c3c3c3c3c3c3c3c3c3c3c000080003c3c3c3c3c3c3c3c3c3c353c3c3c3c3c3d3c3c3c3c3c3c3c3c3c3c3c3c4d3c3c3c3c3c3c3c3c3c3c3c3c3c40003c3c3c3c3c293c3c3c3c3c3c3c3c3c3d3c3c3c3c3c3c3c3c353c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c4f3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3f3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3cff7f3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c2d3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3ca43c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3cbf3c3c3c3c3c3c3c3c3c008000003c3c3c3c3c3c3c3c343c3c373c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c593c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c3c');
--#
SELECT * from f where f match '0';
--#
CREATE VIRTUAL TABLE t1 USING fts4(words, tokenize porter);
--#
SELECT docid FROM t1 EXCEPT SELECT docid FROM t1_docsize
--#
SELECT docid FROM t1_docsize EXCEPT SELECT docid FROM t1
--#
SELECT docid, mit(matchinfo(t1, 'pcxnal')) FROM t1 WHERE t1 MATCH 'melchizedek';
--#
SELECT docid, mit(matchinfo(t1, 'pcxnal')) FROM t1
     WHERE t1 MATCH 'spake hebrew'
     ORDER BY docid;
--#
SELECT docid, mit(matchinfo(t1, 'pcxnal')) FROM t1
     WHERE t1 MATCH 'laban overtook jacob'
     ORDER BY docid;
--#
DELETE FROM t1 WHERE docid!=1050026;
--#
SELECT hex(size) FROM t1_docsize;
--#
SELECT hex(value) FROM t1_stat;
--#
SELECT docid, mit(matchinfo(t1, 'pcxnal')) FROM t1
       WHERE t1 MATCH 'joseph died in egypt'
       ORDER BY docid;
--#
CREATE VIRTUAL TABLE t1 USING fts3(words, tokenize porter);
--#
CREATE VIRTUAL TABLE t4 USING fts4(a, b, c, notindexed=b);
--#
INSERT INTO t4 VALUES('text one', 'text two', 'text three');
--#
INSERT INTO t4(t4) VALUES('integrity-check');
--#
UPDATE sqlite_master 
    SET sql = 'CREATE VIRTUAL TABLE t4 USING fts4(a, b, c)' 
    WHERE name = 't4';
--#
CREATE VIRTUAL TABLE t5 USING fts4(a, prefix="1,2,3");
--#
INSERT INTO t5 VALUES('And down by Kosiosko, where the reed-banks sweep');
--#
INSERT INTO t5 VALUES('and sway, and the rolling plains are wide, the');
--#
INSERT INTO t5 VALUES('man from snowy river is a household name today,');
--#
INSERT INTO t5 VALUES('and the stockmen tell the story of his ride');
--#
INSERT INTO t5(t5) VALUES('integrity-check');
--#
INSERT INTO t1 (t1) VALUES('integrity-check')
--#
INSERT INTO t2 (t2) VALUES('integrity-check')
--#
INSERT INTO t3 (t3) VALUES('integrity-check')
--#
INSERT INTO t5_content VALUES(5, 'his hardy mountain pony');
--#
CREATE VIRTUAL TABLE t3 USING fts4(x, y, prefix="2,3", languageid=langid);
--#
SELECT docid FROM t1 ORDER BY 1 ASC
--#
PRAGMA integrity_check(t2);
--#
INSERT INTO t1 VALUES('w x', 'x y', 'y z');
--#
CREATE VIRTUAL TABLE ft1 USING fts4(content=t1);
--#
PRAGMA table_info(ft1);
--#
SELECT *, rowid FROM ft1
--#
SELECT a, c FROM ft1 WHERE rowid=1
--#
INSERT INTO ft1(ft1) VALUES('rebuild')
--#
SELECT rowid FROM ft1 WHERE ft1 MATCH 'x'
--#
SELECT rowid FROM ft1 WHERE ft1 MATCH 'a'
--#
CREATE VIRTUAL TABLE ft1 USING fts4(content=t1, b);
--#
INSERT INTO t2 VALUES('O S W W F U C R Q I C N P Z Y Y E Y Y E');  -- 1
--#
INSERT INTO t2 VALUES('Y X U V L B E H Y J C Y A I A P V F V K');  -- 2
--#
INSERT INTO t2 VALUES('P W I N J H I I N I F B K D U Q B Z S F');  -- 3
--#
INSERT INTO t2 VALUES('N R O R H J R H G M D I U U B O M P A U');  -- 4
--#
INSERT INTO t2 VALUES('Y O V O G T P N G T N F I V B U M J M G');  -- 5
--#
INSERT INTO t2 VALUES('J O B N K N E C H Z R K J O U G M K L S');  -- 6
--#
INSERT INTO t2 VALUES('S Z S R I Q U A P W R X H K C Z U L S P');  -- 7
--#
INSERT INTO t2 VALUES('J C H N R C K R V N M O F Z M Z A I H W');  -- 8
--#
INSERT INTO t2 VALUES('O Y G I S J U U W O D Z F J K N R P R L');  -- 9
--#
INSERT INTO t2 VALUES('B G L K U R U P V X Z I H V R W C Q A S');  -- 10
--#
INSERT INTO t2 VALUES('T F T J F F Y V F W N X K Q A Y L X W G');  -- 11
--#
INSERT INTO t2 VALUES('C J U H B Q X L C M M Y E G V F W V Z C');  -- 12
--#
INSERT INTO t2 VALUES('B W L T F S G X D P H N G M R I O A X I');  -- 13
--#
INSERT INTO t2 VALUES('N G Y O K Q K Z N M H U J E D H U W R K');  -- 14
--#
INSERT INTO t2 VALUES('U D T R U Y F J D S J X E H Q G V A S Z');  -- 15
--#
INSERT INTO t2 VALUES('M I W P J S H R J D Q I C G P C T P H R');  -- 16
--#
INSERT INTO t2 VALUES('J M N I S L X Q C A B F C B Y D H V R J');  -- 17
--#
INSERT INTO t2 VALUES('F V Z W J Q L P X Y E W B U Q N H X K T');  -- 18
--#
INSERT INTO t2 VALUES('R F S R Y O F Q E I E G H C B H R X Y N');  -- 19
--#
INSERT INTO t2 VALUES('U Q Q Q T E P D M F X P J G H X C Q D L');  -- 20
--#
CREATE VIRTUAL TABLE ft2 USING fts4(content=t2);
--#
INSERT INTO ft2(ft2) VALUES('rebuild');
--#
-- Modify the backing table a bit: Row 17 is missing and the contents 
  -- of row 20 do not match the FTS index contents. 
  DELETE FROM t2 WHERE rowid = 17;
--#
UPDATE t2 SET x = 'a b c d e f g h i j' WHERE rowid = 20;
--#
CREATE TABLE t3(x, y);
--#
CREATE VIRTUAL TABLE ft3 USING fts4(content=t3);
--#
INSERT INTO ft3(docid, x, y) VALUES(21, 'a b c', 'd e f');
--#
SELECT rowid FROM ft3 WHERE ft3 MATCH '"a b c"';
--#
DELETE FROM ft3;
--#
INSERT INTO t3(rowid, x, y) VALUES(21, 'a b c', 'd e f');
--#
SELECT rowid FROM t3
--#
INSERT INTO ft3(rowid, x, y) VALUES(0, 'R T M S M', 'A F O K H');
--#
INSERT INTO ft3(rowid, x, y) VALUES(1, 'C Z J O X', 'U S Q D K');
--#
INSERT INTO ft3(rowid, x, y) VALUES(2, 'N G H P O', 'N O P O C');
--#
INSERT INTO ft3(rowid, x, y) VALUES(3, 'V H S D R', 'K N G E C');
--#
INSERT INTO ft3(rowid, x, y) VALUES(4, 'J T R V U', 'U X S L C');
--#
INSERT INTO ft3(rowid, x, y) VALUES(5, 'N A Y N G', 'X D G P Y');
--#
INSERT INTO ft3(rowid, x, y) VALUES(6, 'I Q I S P', 'D R O Q B');
--#
INSERT INTO ft3(rowid, x, y) VALUES(7, 'T K T Z J', 'B W D G O');
--#
INSERT INTO ft3(rowid, x, y) VALUES(8, 'Y K F X T', 'D F G V G');
--#
INSERT INTO ft3(rowid, x, y) VALUES(9, 'E L E T L', 'P W N F Z');
--#
INSERT INTO ft3(rowid, x, y) VALUES(10, 'O G J G X', 'G J F E P');
--#
INSERT INTO ft3(rowid, x, y) VALUES(11, 'O L N N Z', 'K E Z F D');
--#
INSERT INTO ft3(rowid, x, y) VALUES(12, 'R Z M R J', 'X G I M Z');
--#
INSERT INTO ft3(rowid, x, y) VALUES(13, 'L X N N X', 'R R N S T');
--#
INSERT INTO ft3(rowid, x, y) VALUES(14, 'F L B J H', 'K W F L C');
--#
INSERT INTO ft3(rowid, x, y) VALUES(15, 'P E B M V', 'E A A B U');
--#
INSERT INTO ft3(rowid, x, y) VALUES(16, 'V E C F P', 'L U T V K');
--#
INSERT INTO ft3(rowid, x, y) VALUES(17, 'T N O Z N', 'T P Q X N');
--#
INSERT INTO ft3(rowid, x, y) VALUES(18, 'V W U W R', 'H O A A V');
--#
INSERT INTO ft3(rowid, x, y) VALUES(19, 'A H N L F', 'I G H B O');
--#
INSERT INTO t3(rowid, x, y) VALUES(0, 'R T M S M', 'A F O K H');
--#
INSERT INTO t3(rowid, x, y) VALUES(1, 'C Z J O X', 'U S Q D K');
--#
INSERT INTO t3(rowid, x, y) VALUES(2, 'N G H P O', 'N O P O C');
--#
INSERT INTO t3(rowid, x, y) VALUES(3, 'V H S D R', 'K N G E C');
--#
INSERT INTO t3(rowid, x, y) VALUES(4, 'J T R V U', 'U X S L C');
--#
INSERT INTO t3(rowid, x, y) VALUES(5, 'N A Y N G', 'X D G P Y');
--#
UPDATE ft3 SET x = y, y = x;
--#
INSERT INTO t3(rowid, x, y) VALUES(15, 'P E B M V', 'E A A B U');
--#
INSERT INTO t3(rowid, x, y) VALUES(16, 'V E C F P', 'L U T V K');
--#
INSERT INTO t3(rowid, x, y) VALUES(17, 'T N O Z N', 'T P Q X N');
--#
INSERT INTO t3(rowid, x, y) VALUES(18, 'V W U W R', 'H O A A V');
--#
INSERT INTO t3(rowid, x, y) VALUES(19, 'A H N L F', 'I G H B O');
--#
CREATE VIRTUAL TABLE ft4 USING fts4(content=t4);
--#
CREATE VIRTUAL TABLE ft4x USING fts4(x);
--#
INSERT INTO ft4x(ft4x) VALUES('rebuild');
--#
INSERT INTO ft4(ft4) VALUES('rebuild');
--#
SELECT id, quote(value) FROM ft4_stat
--#
SELECT id, quote(value) FROM ft4x_stat
--#
INSERT INTO ft4x VALUES('M G M F T');
--#
INSERT INTO ft4x VALUES('Z Q C A U');
--#
INSERT INTO ft4x VALUES('N L L V');
--#
INSERT INTO ft4x VALUES('T F D X D');
--#
INSERT INTO ft4x VALUES('Z H I S D');
--#
INSERT INTO ft4(rowid, x) SELECT rowid, * FROM ft4x;
--#
SELECT docid, quote(size) FROM ft4_docsize
--#
SELECT id, quote(value) FROM ft4x_stat;
--#
SELECT docid, quote(size) FROM ft4x_docsize
--#
SELECT id, quote(value) FROM ft4_stat;
--#
INSERT INTO t4(rowid, x) SELECT rowid, x FROM ft4x;
--#
CREATE VIRTUAL TABLE ft5 USING fts4(content=t5);
--#
SELECT name FROM sqlite_master WHERE name LIKE '%t5%';
--#
ALTER TABLE ft5 RENAME TO ft6;
--#
SELECT name FROM sqlite_master WHERE name LIKE '%t6%';
--#
INSERT INTO t5 VALUES('a', 'b', 'c', 'd');
--#
INSERT INTO ft6(ft6) VALUES('rebuild');
--#
SELECT rowid FROM ft6 WHERE ft6 MATCH 'b';
--#
CREATE TABLE t5_content(a, b);
--#
DROP TABLE ft5;
--#
CREATE TABLE t7(one, two);
--#
CREATE VIRTUAL TABLE ft7 USING fts4(content=t7);
--#
INSERT INTO t7 VALUES('A B', 'B A');
--#
INSERT INTO t7 VALUES('C D', 'A A');
--#
SELECT * FROM ft7;
--#
SELECT name FROM sqlite_master WHERE name LIKE '%t7%'
--#
CREATE TABLE t7(x, y);
--#
INSERT INTO ft7(ft7) VALUES('rebuild');
--#
SELECT rowid FROM ft7 WHERE ft7 MATCH '"A A"';
--#
CREATE TABLE t7(x);
--#
CREATE VIRTUAL TABLE ft8 USING fts4(content=nosuchtable, x);
--#
INSERT INTO ft8(docid, x) VALUES(13, 'U O N X G');
--#
INSERT INTO ft8(docid, x) VALUES(14, 'C J J U B');
--#
INSERT INTO ft8(docid, x) VALUES(15, 'N J Y G X');
--#
INSERT INTO ft8(docid, x) VALUES(16, 'R Y D O R');
--#
INSERT INTO ft8(docid, x) VALUES(17, 'I Y T Q O');
--#
SELECT docid FROM ft8 WHERE ft8 MATCH 'N';
--#
CREATE VIRTUAL TABLE ft9 USING fts4(content=, x);
--#
INSERT INTO ft9(docid, x) VALUES(13, 'U O N X G');
--#
INSERT INTO ft9(docid, x) VALUES(14, 'C J J U B');
--#
INSERT INTO ft9(docid, x) VALUES(15, 'N J Y G X');
--#
INSERT INTO ft9(docid, x) VALUES(16, 'R Y D O R');
--#
INSERT INTO ft9(docid, x) VALUES(17, 'I Y T Q O');
--#
SELECT docid FROM ft9 WHERE ft9 MATCH 'N';
--#
SELECT name FROM sqlite_master WHERE name LIKE 'ft9_%';
--#
INSERT INTO t10 VALUES(
      'abasia abasic abask', 'Abassin abastardize abatable');
--#
INSERT INTO t10 VALUES(
      'abate abatement abater', 'abatis abatised abaton');
--#
INSERT INTO t10 VALUES(
      'abator abattoir Abatua', 'abature abave abaxial');
--#
CREATE VIRTUAL TABLE ft10 USING fts4(content=t10, prefix="2,4", a, b);
--#
SELECT * FROM ft10 WHERE a MATCH 'ab*';
--#
INSERT INTO ft10(ft10) VALUES('rebuild');
--#
SELECT rowid FROM ft10 WHERE a MATCH 'ab*';
--#
SELECT rowid FROM ft10 WHERE b MATCH 'abav*';
--#
SELECT rowid FROM ft10 WHERE ft10 MATCH 'abas*';
--#
CREATE TABLE tbl1(a, b);
--#
INSERT INTO tbl1 VALUES('a b', 'c d');
--#
INSERT INTO tbl1 VALUES('e f', 'a b');
--#
CREATE VIRTUAL TABLE e1 USING echo(tbl1);
--#
CREATE VIRTUAL TABLE ft1 USING fts4(content=e1);
--#
INSERT INTO ft1(ft1) VALUES('rebuild');
--#
SELECT rowid, * FROM ft1 WHERE ft1 MATCH 'e'
--#
SELECT rowid, * FROM ft1 WHERE ft1 MATCH 'a'
--#
DELETE FROM ft1 WHERE docid=1;
--#
CREATE TABLE idx(id INTEGER PRIMARY KEY, path TEXT);
--#
INSERT INTO idx VALUES (1, 't1.txt');
--#
INSERT INTO idx VALUES (2, 't2.txt');
--#
INSERT INTO idx VALUES (3, 't3.txt');
--#
CREATE VIRTUAL TABLE vt USING fs(idx);
--#
SELECT path, data FROM vt;
--#
SELECT path, data FROM vt WHERE rowid = 2;
--#
CREATE VIRTUAL TABLE ft USING fts4(content=vt);
--#
INSERT INTO ft(ft) VALUES('rebuild');
--#
SELECT snippet(ft, '[', ']', '...', -1, 5) FROM ft WHERE ft MATCH 'e'
--#
SELECT snippet(ft, '[', ']', '...', -1, 5) FROM ft WHERE ft MATCH 't'
--#
DELETE FROM ft WHERE docid=2
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, content=t1 );
--#
INSERT INTO t1(rowid, a) VALUES(1, 'abc');
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, content=t2 );
--#
CREATE VIRTUAL TABLE t2 USING fts4(a, content=t1 );
--#
INSERT INTO ft3 VALUES('a b c', 'd e f');
--#
SELECT * FROM ft7 WHERE ft7 MATCH '"A A"';
--#
SELECT rowid, * FROM ft7 WHERE ft7 MATCH '"A A"';
--#
SELECT * FROM ft9 WHERE ft9 MATCH 'N';
--#
CREATE VIRTUAL TABLE x1 USING fts4(content=x1);
--#
SELECT * FROM t1('abc');
--#
SELECT docid FROM t1 WHERE docid = 5
--#
SELECT docid FROM t1 WHERE docid = '5'
--#
SELECT docid FROM t1 WHERE docid = +5
--#
SELECT docid FROM t1 WHERE docid = +'5'
--#
SELECT docid FROM t1 WHERE docid < 5
--#
SELECT docid FROM t1 WHERE docid < '5'
--#
SELECT rowid FROM t1 WHERE rowid = 5
--#
SELECT rowid FROM t1 WHERE rowid = '5'
--#
SELECT rowid FROM t1 WHERE rowid = +5
--#
SELECT rowid FROM t1 WHERE rowid = +'5'
--#
SELECT rowid FROM t1 WHERE rowid < 5
--#
SELECT rowid FROM t1 WHERE rowid < '5'
--#
CREATE VIRTUAL TABLE x1 USING fts3;
--#
INSERT INTO x1(x1) VALUES('optimize');
--#
SELECT level, end_block, length(root) FROM x1_segdir;
--#
SELECT length(block) FROM x1_segments;
--#
SELECT sum(length(block)) FROM x1_segments WHERE blockid IN (224,225,226)
--#
CREATE TABLE t1(docid, words);
--#
CREATE VIRTUAL TABLE x2 USING fts4;
--#
SELECT count(*) FROM x2_segdir WHERE level=2;
--#
SELECT count(*) FROM x2_segdir WHERE level=3;
--#
INSERT INTO x2(x2) VALUES('merge=4,4');
--#
SELECT end_block FROM x2_segdir WHERE level=3;
--#
SELECT sum(length(block)) FROM x2_segdir, x2_segments WHERE 
    blockid BETWEEN start_block AND leaves_end_block
    AND level=3
--#
INSERT INTO x2(x2) VALUES('merge=1000,4');
--#
CREATE VIRTUAL TABLE x3 USING fts4
--#
DROP TABLE IF EXISTS x4;
--#
CREATE VIRTUAL TABLE x4 USING fts4(words);
--#
SELECT level, idx, second(end_block) FROM x4_segdir
--#
INSERT INTO x4(x4) VALUES('merge=10,2');
--#
SELECT count(*) FROM x4_segdir;
--#
INSERT INTO x4(x4) VALUES('merge=1000,2');
--#
DROP TABLE IF EXISTS x2;
--#
UPDATE x2_segdir SET end_block = CAST( first(end_block) AS INTEGER );
--#
SELECT end_block, typeof(end_block) FROM x2_segdir;
--#
INSERT INTO x2 SELECT words FROM t1 LIMIT 50;
--#
SELECT level, idx, end_block FROM x2_segdir
--#
UPDATE x2_segdir SET end_block = end_block || ' 1926' WHERE level=2;
--#
INSERT INTO x2 SELECT words FROM t1 LIMIT 40;
--#
CREATE VIRTUAL TABLE x5 USING fts4;
--#
INSERT INTO x5 SELECT words FROM t1 LIMIT 100 OFFSET 0;
--#
INSERT INTO x5 SELECT words FROM t1 LIMIT 100 OFFSET 25;
--#
INSERT INTO x5 SELECT words FROM t1 LIMIT 100 OFFSET 50;
--#
INSERT INTO x5 SELECT words FROM t1 LIMIT 100 OFFSET 75;
--#
SELECT count(*) FROM x5_segdir
--#
INSERT INTO x5(x5) VALUES('merge=2,4');
--#
SELECT level, idx, end_block FROM x5_segdir;
--#
INSERT INTO x5 SELECT words FROM t1 LIMIT 100 OFFSET 100;
--#
INSERT INTO x5(x5) VALUES('merge=200,4');
--#
INSERT INTO x5 SELECT words FROM t1;
--#
CREATE VIRTUAL TABLE x6 USING fts4;
--#
INSERT INTO x6 SELECT words FROM t1;
--#
SELECT level, idx, end_block FROM x6_segdir;
--#
INSERT INTO x6(x6) VALUES('merge=25,4');
--#
UPDATE x6_segdir SET end_block = first(end_block) WHERE level=1;
--#
INSERT INTO x6(x6) VALUES('merge=2500,4');
--#
SELECT level, idx, start_block, leaves_end_block, end_block FROM x6_segdir;
--#
INSERT INTO x6(x6) VALUES('merge=2500,2');
--#
SELECT sum(length(block)) FROM x6_segments
--#
SELECT end_block, length(root) FROM x1_segdir
--#
INSERT INTO x1(x1) VALUES('merge=4,4');
--#
SELECT level, idx, second(end_block) FROM x3_segdir
--#
SELECT count(*) FROM x3_segdir
--#
INSERT INTO x3(x3) VALUES('optimize')
--#
DELETE FROM x3
--#
INSERT INTO x3(x3) VALUES('merge=500,10')
--#
SELECT level, idx, second(end_block) FROM x3_segdir WHERE level=1
--#
INSERT INTO x4 SELECT words FROM t1
--#
INSERT INTO x2(x2) VALUES('optimize');
--#
SELECT docid FROM t1
--#
SELECT docid FROM t1 LIMIT -1 OFFSET 20
--#
SELECT docid FROM t1 LIMIT 2
--#
CREATE VIRTUAL TABLE x1 USING fts4;
--#
INSERT INTO x1(x1) VALUES('automerge=2');
--#
DELETE FROM t1 WHERE rowid>16;
--#
DROP TABLE IF EXISTS x1;
--#
SELECT max(level) FROM x1_segdir;
--#
SELECT count(*) FROM x1_segdir WHERE level=2;
--#
SELECT max(level) FROM x1_segdir
--#
SELECT level, count(*) FROM x1_segdir GROUP BY level
--#
SELECT min(docid), max(docid) FROM t1;
--#
SELECT count(*) FROM t2 WHERE t2 MATCH '"never zero"'
--#
SELECT count(*) FROM t2 WHERE t2 MATCH '"two zero"'
--#
CREATE VIRTUAL TABLE t1 USING fts4(words)
--#
CREATE VIRTUAL TABLE t2 USING fts4(order=DESC);
--#
INSERT INTO t2(t2) VALUES('optimize')
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT, c TEXT AS (slang(b)));
--#
INSERT INTO t1(b) VALUES('the quick fox jumps over the lazy brown dog');
--#
SELECT c FROM t1;
--#
CREATE VIRTUAL TABLE t2 USING fts4(content="t1", c);
--#
INSERT INTO t2(t2) VALUES('rebuild');
--#
SELECT docid FROM t2 WHERE t2 MATCH 'deh';
--#
INSERT INTO x1 VALUES('one', 'two');
--#
INSERT INTO x1 VALUES('three', 'four');
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, b, languageid=lang_id);
--#
SELECT sql FROM sqlite_master WHERE name = 't1_content';
--#
SELECT lang_id FROM t1
--#
INSERT INTO t1(a, b) VALUES('aaa', 'bbb')
--#
INSERT INTO t1(a, b, lang_id) VALUES('aaa', 'bbb', 4)
--#
INSERT INTO t1(a, b, lang_id) VALUES('aaa', 'bbb', 'xyz')
--#
SELECT rowid FROM t2 WHERE content MATCH 'abc'
--#
CREATE VIRTUAL TABLE t1 USING fts4(languageid=lang_id);
--#
INSERT INTO t1(content)          VALUES('a b c');
--#
INSERT INTO t1(content, lang_id) VALUES('a b c', 1);
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'b';
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'b' AND lang_id = 0;
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'b' AND lang_id = 1;
--#
INSERT INTO t1(content, lang_id) VALUES('A', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('B', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('C', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('D', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('E', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('F', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('G', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('H', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('I', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('J', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('K', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('L', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('M', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('N', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('O', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('P', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('Q', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('R', 13);
--#
INSERT INTO t1(content, lang_id) VALUES('S', 13);
--#
SELECT rowid FROM t1 WHERE t1 MATCH 'A';
--#
INSERT INTO t2(t2) VALUES('optimize');
--#
SELECT count(*) FROM t2_segdir;
--#
CREATE VIRTUAL TABLE t2 USING fts4(content=t3_data, languageid=l);
--#
CREATE VIRTUAL TABLE t2 USING fts4(x, y, languageid=l, content=nosuchtable);
--#
INSERT INTO t2(docid, x, y, l) SELECT rowid, x, y, l FROM t3_data;
--#
DROP TABLE t3_data;
--#
CREATE TABLE t8c(a, b);
--#
CREATE VIRTUAL TABLE t8 USING fts4(content=t8c, languageid=langid);
--#
INSERT INTO t8(docid, a, b) VALUES(-1, 'one two three', 'x y z');
--#
SELECT docid FROM t8 WHERE t8 MATCH 'one x' AND langid=0
--#
SELECT docid FROM t4 WHERE t4 MATCH 'quick';
--#
SELECT docid FROM t4 WHERE t4 MATCH 'quick' AND lid=1;
--#
SELECT docid FROM t4 WHERE t4 MATCH 'Quick' AND lid=1;
--#
SELECT level FROM t5_segdir;
--#
SELECT docid FROM t5 WHERE t5 MATCH 'language'
--#
CREATE VIRTUAL TABLE t6 USING fts4(languageid=lid);
--#
INSERT INTO t6 VALUES('I belong to language 0!');
--#
INSERT INTO t6(t6) VALUES('optimize')
--#
SELECT docid FROM t6 WHERE t6 MATCH 'belong'
--#
DELETE FROM t6;
--#
SELECT count(*) FROM t6_segdir;
--#
SELECT count(*) FROM t6_segments;
--#
CREATE VIRTUAL TABLE vt0 USING fts4(c0, languageid="lid");
--#
INSERT INTO vt0 VALUES ('a'), ('b');
--#
UPDATE vt0 SET lid = 1 WHERE lid=0;
--#
INSERT INTO t1(content, lang_id) VALUES('123', -1);
--#
INSERT INTO t4(content, lid) VALUES('hello world', 101)
--#
INSERT INTO t2(t2) VALUES('rebuild')
--#
CREATE TABLE t3_data(l, x, y);
--#
INSERT INTO t3_data(rowid, l, x, y) SELECT docid, l, x, y FROM t2;
--#
CREATE VIRTUAL TABLE t2 USING fts4(x, y, languageid=l)
--#
CREATE TABLE data(x, y, l);
--#
INSERT INTO data(rowid, x, y, l) SELECT docid, x, y, l FROM t2;
--#
CREATE VIRTUAL TABLE t4 USING fts4(
        tokenize=testtokenizer, 
        languageid=lid
    );
--#
CREATE VIRTUAL TABLE t5 USING fts4(languageid=lid);
--#
CREATE VIRTUAL TABLE t1 USING fts4(str);
--#
INSERT INTO t1 VALUES('one string');
--#
INSERT INTO t1 VALUES('two string');
--#
INSERT INTO t1 VALUES('three string');
--#
SELECT last_insert_rowid();
--#
INSERT INTO t1(rowid, str) VALUES(-22, 'some more text');
--#
INSERT INTO t1(rowid, str) VALUES(45, 'some more text');
--#
INSERT INTO t1(rowid, str) VALUES(46, 'some more text');
--#
INSERT INTO t1(rowid, str) VALUES(222, 'some more text');
--#
CREATE TABLE x1(x);
--#
INSERT INTO x1 VALUES('john'), ('paul'), ('george'), ('ringo');
--#
INSERT INTO t1 SELECT x FROM x1;
--#
INSERT INTO t1(rowid, str) SELECT rowid+10, x FROM x1;
--#
SELECT level, string_agg(idx, ' ') FROM t1_segdir GROUP BY level
--#
INSERT INTO t1(t1) VALUES('merge=1')
--#
SELECT docid FROM t1 WHERE t1 MATCH 'zero one two three'
--#
SELECT level, group_concat(idx, ' ') FROM t1_segdir GROUP BY level
--#
INSERT INTO t1(t1) VALUES('merge=1,4')
--#
SELECT level, string_agg(idx, ' ') FROM t2_segdir GROUP BY level
--#
INSERT INTO t2(t2) VALUES('merge=1000000,2');
--#
SELECT level, group_concat(idx, ' ') FROM t2_segdir GROUP BY level
--#
INSERT INTO t4(t4) VALUES('merge=1,16');
--#
SELECT level, group_concat(idx, ' ') FROM t4_segdir GROUP BY level;
--#
SELECT quote(value) FROM t4_stat WHERE rowid=1
--#
DELETE FROM t4_stat WHERE rowid=1;
--#
INSERT INTO t4(t4) VALUES('merge=1,12');
--#
SELECT level, string_agg(idx, ' ') FROM t4_segdir GROUP BY level;
--#
SELECT level, group_concat(idx, ' ') FROM t1_segdir GROUP BY level;
--#
INSERT INTO t1(t1) VALUES('merge=1,5');
--#
SELECT level, string_agg(idx, ' ') FROM t1_segdir GROUP BY level;
--#
SELECT quote(value) from t1_stat WHERE rowid=1
--#
SELECT quote(value) from t1_stat WHERE rowid=1;
--#
INSERT INTO t1(t1) VALUES('merge=1,6');
--#
CREATE VIRTUAL TABLE t1 USING fts4(a, order=DESC);
--#
INSERT INTO t1(a) VALUES (0);
--#
UPDATE t1 SET a = NULL;
--#
INSERT INTO t1(t1) VALUES('merge=1,4');
--#
SELECT level, string_agg(idx, ' ') FROM t4_segdir GROUP BY level
--#
INSERT INTO t1(t1) VALUES('merge=1,2');
--#
INSERT INTO t1(t1) VALUES('merge=2,10')
--#
INSERT INTO t1(t1) VALUES('merge=200,10')
--#
INSERT INTO t1(t1) VALUES('merge=32,4')
--#
INSERT INTO t1(t1) VALUES('merge=1,2')
--#
CREATE VIRTUAL TABLE t1 USING fts4
--#
SELECT count(*) FROM t1_segdir;
--#
INSERT INTO t1 VALUES('a b c d e f g h i j k l');
--#
INSERT INTO t1(t1) VALUES('merge=8,50');
--#
SELECT level, count(*) FROM t2_segdir GROUP BY level
--#
INSERT INTO x1(x1) VALUES('nodesize=64');
--#
INSERT INTO x1(x1) VALUES('maxpending=64');
--#
INSERT INTO x1(docid, content) SELECT * FROM t1;
--#
INSERT INTO x1(x1) VALUES('merge=1,2');
--#
INSERT INTO x1(x1) VALUES('integrity-check');
--#
CREATE TABLE t1(a NOT NULL, b);
--#
CREATE VIRTUAL TABLE ft USING fts3(c);
--#
INSERT INTO ft(docid, c) VALUES(22, 'hello world');
--#
INSERT INTO ft(docid, c) VALUES(44, 'hello world');
--#
INSERT INTO ft(docid, c) VALUES(11, 'hello world');
--#
SELECT max(rowid) FROM ft
--#
SELECT min(rowid) FROM ft
--#
CREATE TABLE cc(a, b, c);
--#
INSERT INTO t1(docid,a,b,c) VALUES(1, 'one two', 'three four', 'five six');
--#
INSERT INTO t1(docid,a,b,c) VALUES(2, 'three four', 'five six', 'one two');
--#
SELECT docid FROM t1 WHERE t1 MATCH 'one'
--#
SELECT docid FROM t1 WHERE t1 MATCH 'three'
--#
SELECT docid FROM t1 WHERE t1 MATCH 'five'
--#
INSERT INTO t1(t1) VALUES('rebuild')
--#
SELECT a,b,c FROM t1 WHERE docid=1
--#
SELECT a,b,c FROM t1 WHERE docid=2
--#
CREATE VIRTUAL TABLE t2 USING fts4(x, y, notindexed=x);
--#
SELECT x FROM t2 WHERE t2 MATCH '2'
--#
SELECT x FROM t2 WHERE t2 MATCH '1'
--#
SELECT x FROM t2 WHERE t2 MATCH 'x'
--#
SELECT x FROM t2 WHERE t2 MATCH 'x 1'
--#
CREATE VIRTUAL TABLE t2 USING fts4(poi, addr, notindexed=poi);
--#
INSERT INTO t2 VALUES(114, 'x x x');
--#
INSERT INTO t2 VALUES(X'1234', 'y y y');
--#
INSERT INTO t2 VALUES(NULL, 'z z z');
--#
INSERT INTO t2 VALUES(113.2, 'w w w');
--#
INSERT INTO t2 VALUES('poi', 'v v v');
--#
SELECT typeof(poi) FROM t2 WHERE t2 MATCH 'x'
--#
SELECT typeof(poi) FROM t2 WHERE t2 MATCH 'y'
--#
SELECT typeof(poi) FROM t2 WHERE t2 MATCH 'z'
--#
SELECT typeof(poi) FROM t2 WHERE t2 MATCH 'w'
--#
SELECT typeof(poi) FROM t2 WHERE t2 MATCH 'v'
--#
CREATE VIRTUAL TABLE t2 USING fts4(
      notindexed="three", one, two, three, notindexed="one",
  );
--#
INSERT INTO t2 VALUES('a', 'b', 'c');
--#
INSERT INTO t2 VALUES('c', 'a', 'b');
--#
INSERT INTO t2 VALUES('b', 'c', 'a');
--#
SELECT docid FROM t2 WHERE t2 MATCH 'a'
--#
SELECT docid FROM t2 WHERE t2 MATCH 'b'
--#
SELECT docid FROM t2 WHERE t2 MATCH 'c'
--#
CREATE VIRTUAL TABLE t1 USING fts4(
    poiCategory, poiCategoryId, notindexed=poiCategoryId
  );
--#
INSERT INTO t1(poiCategory, poiCategoryId) values ('Restaurant', 6021);
--#
SELECT * FROM t1 WHERE t1 MATCH 'restaurant';
--#
SELECT * FROM t1 WHERE t1 MATCH 're*';
--#
SELECT * FROM t1 WHERE t1 MATCH '6021';
--#
SELECT * FROM t1 WHERE t1 MATCH '60*';
--#
CREATE VIRTUAL TABLE t1 USING fts4(
    poiCategory, poiCategoryId, notindexed=poiCategory
  );
--#
CREATE VIRTUAL TABLE t1 USING fts4(abc, ab, a, notindexed=abc);
--#
CREATE VIRTUAL TABLE t2 USING fts4(a, ab, abc, notindexed=abc);
--#
INSERT INTO t1 VALUES('no', 'yes', 'yep');
--#
INSERT INTO t2 VALUES('yep', 'yes', 'no');
--#
SELECT count(*) FROM t1 WHERE t1 MATCH 'no';
--#
SELECT count(*) FROM t1 WHERE t1 MATCH 'yes';
--#
SELECT count(*) FROM t1 WHERE t1 MATCH 'yep';
--#
SELECT count(*) FROM t2 WHERE t2 MATCH 'no';
--#
SELECT count(*) FROM t2 WHERE t2 MATCH 'yes';
--#
SELECT count(*) FROM t2 WHERE t2 MATCH 'yep';
--#
INSERT INTO ft(rowid, content) VALUES(1, '1 2 3');
--#
INSERT INTO ft(rowid, content) VALUES(2, '4 5 6');
--#
INSERT INTO ft(rowid, content) VALUES(3, '7 8 9');
--#
CREATE TRIGGER t1_ai AFTER INSERT ON t1 BEGIN
    DELETE FROM ft WHERE rowid=new.x;
  END;
--#
CREATE TRIGGER t1_ad AFTER DELETE ON t1 BEGIN
    UPDATE ft SET content = 'a b c' WHERE rowid=old.x;
  END;
--#
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 BEGIN
    DELETE FROM ft WHERE rowid=old.x;
  END;
--#
DROP TABLE IF EXISTS ft2;
--#
INSERT INTO ft2(rowid, content) VALUES(1, 'a b c');
--#
INSERT INTO ft2(rowid, content) VALUES(2, 'a b d');
--#
INSERT INTO ft2(rowid, content) VALUES(3, 'a b e');
--#
SELECT rowid, content FROM ft2
--#
INSERT INTO ft2(ft2) VALUES('integrity-check');
--#
CREATE VIRTUAL TABLE zt USING fts4(a, b);
--#
INSERT INTO zt(rowid, a, b) VALUES(1, 'unus duo', NULL);
--#
INSERT INTO zt(rowid, a, b) VALUES(2, NULL, NULL);
--#
UPDATE zt SET b='septum' WHERE rowid = 1;
--#
UPDATE zt SET b='octo' WHERE rowid = 1;
--#
SELECT count(*) FROM zt_segdir;
--#
CREATE TABLE t1(docid, words)
--#
INSERT INTO t2(t2) VALUES('integrity-check')
--#
INSERT INTO t2(words) SELECT words FROM t1;
--#
SELECT level, count(*) FROM t2_segdir GROUP BY level;
--#
CREATE VIRTUAL TABLE fts USING fts4 (t);
--#
INSERT INTO fts (fts) VALUES ('optimize');
--#
INSERT INTO fts(fts) VALUES('integrity-check');
--#
SELECT count(*) FROM fts_segdir;
--#
INSERT INTO fts (rowid, t) VALUES (2, 'test');
--#
SELECT level, idx FROM fts_segdir;
--#
SELECT rowid FROM fts WHERE fts MATCH 'test';
--#
CREATE VIRTUAL TABLE t2 USING fts4(words, prefix="1,2,3")
--#
INSERT INTO t2(t2) VALUES('merge=5,2')
--#
INSERT INTO fts (fts) VALUES ('optimize')
--#
INSERT INTO fts (rowid, t) VALUES (3, 'xyz')
--#
INSERT INTO t1 VALUES('terma terma terma termb');
--#
SELECT quote(root) FROM t1_segdir
--#
select quote( 
    record(0,    5, 'terma', 5, 1, 2, 3, 3, 0, 
              4, 1, 'b'    , 3, 1, 5, 0
  ) );
--#
UPDATE t1_segdir SET root = 
    record(0,    5, 'terma', 5, 1, 2, 3, 3, 0, 
              4, 1, 'b'    , 3, 1, 5, 
              1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0
          );
--#
UPDATE t1_segdir SET root = 
    record(0,    5, 'terma', 5, 1, 2, 3, 3, 0, 
              4, 1, 'b'    , 4, 1, 5, 
              256, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
              1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0
          );
--#
UPDATE t1_segdir SET root = 
  X'00057465726D61050102030300040162040105FF00010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010100'
--#
SELECT snippet(t1) FROM t1 WHERE t1 MATCH 'term*'
--#
CREATE VIRTUAL TABLE temp.t1 USING fts3(a);
--#
ALTER TABLE t1_content RENAME c0a TO docid;
--#
UPDATE t1 SET Col0 = 1 ;
--#
CREATE VIRTUAL TABLE t1 USING fts4(x, tokenize=unicode61);
--#
CREATE VIRTUAL TABLE t2 USING fts4(
      x, 
      tokenize=unicode61 "remove_diacritics=2"
  );
--#
CREATE VIRTUAL TABLE t1 USING fts4(tokenize=unicode61, x, y);
--#
INSERT INTO t1 VALUES(NULL, 'a b c');
--#
SELECT snippet(t1, '[', ']') FROM t1 WHERE t1 MATCH 'b'
--#
INSERT INTO t1 VALUES('b b b b b b b b b b b', 'b b b b b b b b b b b b b');
--#
INSERT INTO t1 VALUES('a b c', NULL);
--#
INSERT INTO t1 VALUES('a x c', NULL);
--#
SELECT * FROM t1 WHERE t1 MATCH 'a b';
--#
SELECT rowid FROM t3 WHERE t3 MATCH 'o';
--#
SELECT rowid FROM t3 WHERE t3 MATCH 'a';
--#
CREATE VIRTUAL TABLE t4 USING fts4(tokenize=unicode61 "remove_diacritics=0");
--#
INSERT INTO t4 SELECT * FROM t3;
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'o';
--#
SELECT rowid FROM t4 WHERE t4 MATCH 'a';
--#
DROP TABLE IF EXISTS t5aux;
--#
DROP TABLE IF EXISTS t6;
--#
DROP TABLE IF EXISTS t6aux;
--#
DROP TABLE IF EXISTS t7;
--#
DROP TABLE IF EXISTS t7aux;
--#
CREATE VIRTUAL TABLE t5aux USING fts4aux(t5);
--#
INSERT INTO t5 VALUES('one two three/four.five.six');
--#
SELECT * FROM t5aux;
--#
CREATE VIRTUAL TABLE t6aux USING fts4aux(t6);
--#
INSERT INTO t6 VALUES('alpha=beta"gamma/delta[epsilon]zeta');
--#
SELECT * FROM t6aux;
--#
CREATE VIRTUAL TABLE t7aux USING fts4aux(t7);
--#
INSERT INTO t7 VALUES('alephxbeth\xC4gimel');
--#
SELECT * FROM t7aux;
--#
CREATE VIRTUAL TABLE t1 USING fts4(tokenize=unicode61
    "tokenchars=xyz" "tokenchars=.=" "separators=.=" "separators=xy"
    "separators=a" "separators=a" "tokenchars=a" "tokenchars=a"
  );
--#
INSERT INTO t1 VALUES('oneatwoxthreeyfour');
--#
INSERT INTO t1 VALUES('a.single=word');
--#
SELECT * FROM t1aux;
--#
CREATE VIRTUAL TABLE t2 USING fts4(tokenize=unicode61 "separators=aB");
--#
INSERT INTO t2 VALUES('oneatwoBthree');
--#
INSERT INTO t2 VALUES('onebtwoAthree');
--#
SELECT * FROM t2aux;
--#
CREATE VIRTUAL TABLE ft1 USING fts3tokenize(
    "unicode61", "tokenchars=@.", "separators=1234567890"
  );
--#
SELECT token FROM ft1 WHERE input = 'berlin@street123sydney.road';
--#
CREATE VIRTUAL TABLE t12 USING fts4(tokenize=unicode61);
--#
INSERT INTO t12 VALUES('abc' || char(0) || 'def');
--#
SELECT hex(CAST(content AS blob)) FROM t12;
--#
INSERT INTO t12(t12) VALUES('integrity-check');
--#
CREATE VIRTUAL TABLE t12aux USING fts4aux(t12);
--#
SELECT * FROM t12aux;
--#
SELECT hex(CAST(content AS blob)) FROM t12 WHERE t12 MATCH 'abc'
--#
CREATE VIRTUAL TABLE t2 USING fts4(tokenize=unicode61, x);
--#
INSERT INTO ft(a, b, c) VALUES('a', NULL, 'apple');
--#
INSERT INTO ft(a, b, c) VALUES('b', NULL, 'banana');
--#
INSERT INTO ft(a, b, c) VALUES('c', NULL, 'cherry');
--#
INSERT INTO ft(a, b, c) VALUES('d', NULL, 'damson plum');
--#
SELECT a, b, c FROM ft ORDER BY rowid;
--#
UPDATE ft SET b=o.c FROM ft AS o WHERE (ft.a == char(unicode(o.a)+1))
--#
create view changes(k, v) AS 
      VALUES( 'd', 'dewberry' ) UNION ALL
      VALUES( 'c', 'clementine' ) UNION ALL
      VALUES( 'b', 'blueberry' ) UNION ALL
      VALUES( 'a', 'apricot' ) 
    ;
--#
UPDATE ft SET c=v FROM changes WHERE a=k;
--#
SELECT rowid, a, b, c FROM ft ORDER BY rowid;
--#
DROP VIEW IF EXISTS changes
--#
DROP TABLE IF EXISTS ft
--#
DROP VIEW IF EXISTS ft
--#
SELECT octet_length(t1) FROM tbl1 ORDER BY t1;
--#
SELECT octet_length(12345);
--#
SELECT octet_length(NULL);
--#
SELECT octet_length(7.5);
--#
SELECT octet_length(x'30313233');
--#
WITH c(x) AS (VALUES(char(350,351,352,353,354)))
  SELECT length(x), octet_length(x) FROM c;
--#
SELECT round(123.456 , 4294967297);
--#
WITH RECURSIVE c(x) AS (
     VALUES(1)
     UNION ALL
     SELECT x+1 FROM c WHERE x<1040
  )
  SELECT 
    count(*),
    sum(length(replace(printf('abc%.*cxyz',x,'m'),'m','nnnn'))-(6+x*4))
  FROM c;
--#
SELECT test_auxdata('constant') FROM t4;
--#
SELECT quote(4.2e+859), quote(-7.8e+904);
--#
SELECT typeof(replace(1,'',0));
--#
SELECT trim('xyzzy',x'c0808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080808080');
--#
CREATE TABLE t29b(a,b,c,d,e,f,g,h,i);
--#
INSERT INTO t29b 
   VALUES(1, hex(randomblob(2000)), null, 0, 1, '', zeroblob(0),'x',x'01');
--#
SELECT typeof(c), typeof(d), typeof(e), typeof(f),
         typeof(g), typeof(h), typeof(i) FROM t29b;
--#
SELECT length(f), length(g), length(h), length(i) FROM t29b;
--#
SELECT quote(f), quote(g), quote(h), quote(i) FROM t29b;
--#
SELECT unicode('$');
--#
SELECT char(36,162,8364);
--#
SELECT char(), length(char()), typeof(char())
--#
SELECT test_frombind(1,2,3,4);
--#
SELECT test_frombind(1,2,?,4);
--#
SELECT test_frombind(1,(?),4,?+7);
--#
SELECT * FROM (SELECT testdirectonly(15)) AS v33;
--#
WITH c(x) AS (SELECT testdirectonly(15))
  SELECT * FROM c;
--#
CREATE TABLE t33a(a,b);
--#
CREATE TABLE t33b(x,y);
--#
CREATE TRIGGER r1 AFTER INSERT ON t33a BEGIN
    INSERT INTO t33b(x,y) VALUES(testdirectonly(new.a),new.b);
  END;
--#
ALTER TABLE t33a RENAME COLUMN a TO aaa;
--#
SELECT sql FROM sqlite_master WHERE name='r1';
--#
CREATE TABLE t1(a INT CHECK(
     datetime( 0, 1, 2, 3, 4, 5, 6, 7, 8, 9,
              10,11,12,13,14,15,16,17,18,19,
              20,21,22,23,24,25,26,27,28,29,
              30,31,32,33,34,35,36,37,38,39,
              40,41,42,43,44,45,46,47,48,a)
   )
  );
--#
SELECT coalesce(x, abs(-9223372036854775808)) FROM t1;
--#
SELECT coalesce(x, 'xyz' LIKE printf('%.1000000c','y')) FROM t1;
--#
CREATE TABLE t0(c0 CHECK(ABS(-9223372036854775808)));
--#
SELECT 123 -> 456
--#
SELECT 123 ->> 456
--#
WITH t1(x) AS (VALUES(9e+999)) SELECT sum(x), avg(x), total(x) FROM t1;
--#
WITH t1(x) AS (VALUES(-9e+999)) SELECT sum(x), avg(x), total(x) FROM t1;
--#
WITH RECURSIVE c(n) AS (VALUES(1) UNION ALL SELECT n+1 FROM c WHERE n<1)
  SELECT sum(1.7976931348623157e308),
         avg(1.7976931348623157e308),
         total(1.7976931348623157e308)
    FROM c;
--#
INSERT INTO t6 VALUES(1<<62);
--#
SELECT sum(x) - ((1<<62)*2.0+1) from t6;
--#
SELECT total(x) - ((1<<62)*2.0+1) FROM t6
--#
CREATE VIEW v33(y) AS SELECT testdirectonly(15);
--#
SELECT * FROM v33;
--#
WITH c(x) AS (SELECT * FROM v33)
  SELECT * FROM c;
--#
INSERT INTO t33a VALUES(1,2);
--#
WITH c(x) AS (VALUES(9223372036854775807),(9223372036854775807),
                      (123),(-9223372036854775807),(-9223372036854775807))
  SELECT sum(x) FROM c;
--#
WITH c(x) AS (VALUES(9223372036854775807),(1))
  SELECT sum(x) FROM c;
--#
WITH c(x) AS (VALUES(9223372036854775807),(10000),(-10010))
  SELECT sum(x) FROM c;
--#
CREATE TABLE tbl1(t1 text)
--#
SELECT t1 FROM tbl1 ORDER BY t1
--#
INSERT INTO t2 VALUES(NULL);
--#
INSERT INTO t2 VALUES(345);
--#
INSERT INTO t2 VALUES(67890);
--#
SELECT length(t1) FROM tbl1 ORDER BY t1
--#
SELECT length(*) FROM tbl1 ORDER BY t1
--#
SELECT length(t1,5) FROM tbl1 ORDER BY t1
--#
SELECT length(t1), count(*) FROM tbl1 GROUP BY length(t1)
           ORDER BY length(t1)
--#
SELECT coalesce(length(a),-1) FROM t2
--#
SELECT substr(t1,1,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,2,1) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,3,3) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-1,1) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-1,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-2,1) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-2,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-4,2) FROM tbl1 ORDER BY t1
--#
SELECT t1 FROM tbl1 ORDER BY substr(t1,2,20)
--#
SELECT substr(a,1,1) FROM t2
--#
SELECT substr(a,2,2) FROM t2
--#
SELECT substr('abcdefg',0x100000001,2)
--#
SELECT substr('abcdefg',1,0x100000002)
--#
SELECT quote(substr(x'313233343536373839',0x7ffffffffffffffe,5))
--#
DELETE FROM tbl1
--#
SELECT substr(t1,1,3) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,2,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,2,3) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,3,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,4,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-3,2) FROM tbl1 ORDER BY t1
--#
SELECT substr(t1,-4,3) FROM tbl1 ORDER BY t1
--#
SELECT t1 FROM tbl1
--#
INSERT INTO t1 VALUES(2,12345678901234,-1234567890);
--#
INSERT INTO t1 VALUES(3,-2,-5);
--#
INSERT INTO t1 VALUES(2,1.2345678901234,-12345.67890);
--#
SELECT abs(a) FROM t2
--#
SELECT abs(t1) FROM tbl1
--#
SELECT coalesce(round(a,2),'nil') FROM t2
--#
SELECT round(t1,2) FROM tbl1
--#
SELECT typeof(round(5.1,1));
--#
SELECT typeof(round(5.1));
--#
SELECT round(40223.4999999999);
--#
SELECT round(40224.4999999999);
--#
SELECT round(40225.4999999999);
--#
SELECT round(1234567890.5);
--#
SELECT round(12345678901.5);
--#
SELECT round(123456789012.5);
--#
SELECT round(1234567890123.5);
--#
SELECT round(12345678901234.5);
--#
SELECT round(1234567890123.35,1);
--#
SELECT round(1234567890123.445,2);
--#
SELECT round(99999999999994.5);
--#
SELECT round(9999999999999.55,1);
--#
SELECT round(9999999999999.556,2);
--#
SELECT upper(t1) FROM tbl1
--#
SELECT lower(upper(t1)) FROM tbl1
--#
SELECT upper(a), lower(a) FROM t2
--#
SELECT coalesce(a,'xyz') FROM t2
--#
SELECT coalesce(upper(a),'nil') FROM t2
--#
SELECT coalesce(nullif(1,1),'nil')
--#
SELECT coalesce(nullif(1,2),'nil')
--#
SELECT coalesce(nullif(1,NULL),'nil')
--#
SELECT last_insert_rowid()
--#
EXPLAIN SELECT sum(a) FROM t2;
--#
SELECT sum(a), count(a), round(avg(a),2), min(a), max(a), count(*) FROM t2;
--#
SELECT sum(a), count(a), avg(a), min(a), max(a), count(*) FROM t2;
--#
SELECT max('z+'||a||'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOP') FROM t2;
--#
CREATE TEMP TABLE t3 AS SELECT a FROM t2 ORDER BY a DESC;
--#
SELECT min('z+'||a||'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOP') FROM t3;
--#
CREATE TABLE t3 AS SELECT a FROM t2 ORDER BY a DESC;
--#
SELECT max('z+'||a||'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOP') FROM t3;
--#
SELECT sum(x) FROM (SELECT '9223372036' || '854775807' AS x
                          UNION ALL SELECT -9223372036854775807)
--#
SELECT typeof(sum(x)) FROM (SELECT '9223372036' || '854775807' AS x
                          UNION ALL SELECT -9223372036854775807)
--#
SELECT typeof(sum(x)) FROM (SELECT '9223372036' || '854775808' AS x
                          UNION ALL SELECT -9223372036854775807)
--#
SELECT sum(x)>0.0 FROM (SELECT '9223372036' || '854775808' AS x
                          UNION ALL SELECT -9223372036850000000)
--#
SELECT sum(x)>0 FROM (SELECT '9223372036' || '854775808' AS x
                          UNION ALL SELECT -9223372036850000000)
--#
SELECT random() is not null;
--#
SELECT typeof(random());
--#
SELECT randomblob(32) is not null;
--#
SELECT typeof(randomblob(32));
--#
SELECT length(randomblob(32)), length(randomblob(-5)),
           length(randomblob(2000))
--#
SELECT hex(x'00112233445566778899aAbBcCdDeEfF')
--#
SELECT hex(replace('abcdefg','ef','12'))
--#
SELECT hex(replace('abcdefg','','12'))
--#
SELECT hex(replace('aabcdefg','a','aaa'))
--#
SELECT testfunc(
     'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
     'int', 1234
    );
--#
SELECT testfunc(
     'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
     'string', NULL
    );
--#
SELECT testfunc(
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'double', 1.234
      );
--#
SELECT testfunc(
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'int', 1234,
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'string', NULL,
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'double', 1.234,
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'int', 1234,
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'string', NULL,
       'string', 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ',
       'double', 1.234
      );
--#
SELECT sqlite_version(*);
--#
SELECT test_destructor('hello world'), test_destructor_count();
--#
SELECT test_destructor16('hello world'), test_destructor_count();
--#
SELECT test_destructor_count();
--#
SELECT test_destructor('hello')||' world'
--#
INSERT INTO t4 VALUES(test_destructor('hello'));
--#
INSERT INTO t4 VALUES(test_destructor('world'));
--#
SELECT min(test_destructor(x)), max(test_destructor(x)) FROM t4;
--#
SELECT test_auxdata('hello world');
--#
INSERT INTO t4 VALUES('abc', 'def');
--#
INSERT INTO t4 VALUES('ghi', 'jkl');
--#
SELECT test_auxdata('hello world') FROM t4;
--#
SELECT test_auxdata('hello world', 123) FROM t4;
--#
SELECT test_auxdata('hello world', a) FROM t4;
--#
SELECT test_auxdata('hello'||'world', a) FROM t4;
--#
CREATE TABLE tbl2(a, b);
--#
SELECT quote(a), quote(b) FROM tbl2;
--#
INSERT INTO t5 VALUES(1);
--#
INSERT INTO t5 VALUES(-99);
--#
INSERT INTO t5 VALUES(10000);
--#
SELECT sum(x) FROM t5;
--#
INSERT INTO t5 VALUES(0.0);
--#
SELECT sum(x), total(x) FROM t5;
--#
INSERT INTO t5 VALUES(NULL);
--#
SELECT sum(x), total(x) FROM t5
--#
INSERT INTO t5 VALUES(123);
--#
CREATE TABLE t6(x INTEGER);
--#
SELECT sum(x) - ((1<<62)+1) from t6;
--#
SELECT typeof(sum(x)) FROM t6
--#
SELECT sum(-9223372036854775805);
--#
SELECT match(a,b) FROM t1 WHERE 0;
--#
SELECT typeof(replace('This is the main test string', NULL, 'ALT'));
--#
SELECT typeof(replace(NULL, 'main', 'ALT'));
--#
SELECT typeof(replace('This is the main test string', 'main', NULL));
--#
SELECT replace('This is the main test string', 'main', 'ALT');
--#
SELECT replace('This is the main test string', 'main', 'larger-main');
--#
SELECT replace('aaaaaaa', 'a', '0123456789');
--#
SELECT trim('  hi  ');
--#
SELECT ltrim('  hi  ');
--#
SELECT rtrim('  hi  ');
--#
SELECT trim('  hi  ','xyz');
--#
SELECT ltrim('  hi  ','xyz');
--#
SELECT rtrim('  hi  ','xyz');
--#
SELECT trim('xyxzy  hi  zzzy','xyz');
--#
SELECT ltrim('xyxzy  hi  zzzy','xyz');
--#
SELECT rtrim('xyxzy  hi  zzzy','xyz');
--#
SELECT trim('  hi  ','');
--#
SELECT hex(trim(x'c280e1bfbff48fbfbf6869',x'6162e1bfbfc280'))
--#
SELECT hex(trim(x'6869c280e1bfbff48fbfbf61',
                             x'6162e1bfbfc280f48fbfbf'))
--#
SELECT hex(trim(x'ceb1ceb2ceb3',x'ceb1'));
--#
SELECT typeof(trim(NULL));
--#
SELECT typeof(trim(NULL,'xyz'));
--#
SELECT typeof(trim('hello',NULL));
--#
SELECT legacy_count() FROM t6;
--#
SELECT group_concat(t1), string_agg(t1,',') FROM tbl1
--#
SELECT group_concat(t1,' '), string_agg(t1,' ') FROM tbl1
--#
SELECT group_concat(t1,' ' || rowid || ' ') FROM tbl1
--#
SELECT group_concat(NULL,t1) FROM tbl1
--#
SELECT group_concat(t1,NULL), string_agg(t1,NULL) FROM tbl1
--#
SELECT 'BEGIN-'||group_concat(t1) FROM tbl1
--#
SELECT group_concat(CASE t1 WHEN 'this' THEN '' ELSE t1 END) FROM tbl1
--#
SELECT group_concat(CASE WHEN t1!='software' THEN '' ELSE t1 END) FROM tbl1
--#
SELECT group_concat(CASE t1 WHEN 'this' THEN null ELSE t1 END) FROM tbl1
--#
SELECT group_concat(CASE WHEN t1!='software' THEN null ELSE t1 END) FROM tbl1
--#
SELECT group_concat(CASE t1 WHEN 'this' THEN ''
                          WHEN 'program' THEN null ELSE t1 END) FROM tbl1
--#
SELECT typeof(group_concat(x)) FROM (SELECT '' AS x);
--#
SELECT typeof(group_concat(x,''))
      FROM (SELECT '' AS x UNION ALL SELECT '');
--#
SELECT test_isolation(t1,t1) FROM tbl1
--#
SELECT abs(a,b) FROM t1
--#
SELECT abs() FROM t1
--#
SELECT abs(b) FROM t1 ORDER BY a
--#
SELECT abs(c) FROM t1 ORDER BY a
--#
SELECT round(a,b,c) FROM t1
--#
SELECT round(b,2) FROM t1 ORDER BY b
--#
SELECT round(b,0) FROM t1 ORDER BY a
--#
SELECT round(c) FROM t1 ORDER BY a
--#
SELECT round(c,a) FROM t1 ORDER BY a
--#
SELECT 'x' || round(c,a) || 'y' FROM t1 ORDER BY a
--#
SELECT round() FROM t1 ORDER BY a
--#
SELECT round(b,2.0) FROM t1 ORDER BY b
--#
SELECT upper(a,5) FROM t2
--#
SELECT upper(*) FROM t2
--#
SELECT testfunc(NULL,NULL);
--#
select test_error(NULL)
--#
select test_error('this is the error message')
--#
select test_error('this is the error message',12)
--#
SELECT testfunc1(1,2,3);
--#
SELECT sum(x) FROM 
       (SELECT 9223372036854775807 AS x UNION ALL
        SELECT 10 AS x);
--#
SELECT sum(x) FROM 
         (SELECT 9223372036854775807 AS x UNION ALL
          SELECT -10 AS x);
--#
SELECT sum(x) FROM 
         (SELECT -9223372036854775807 AS x UNION ALL
          SELECT 10 AS x);
--#
SELECT sum(x) FROM 
       (SELECT -9223372036854775807 AS x UNION ALL
        SELECT -10 AS x);
--#
SELECT sum(x) FROM (SELECT 9 AS x UNION ALL SELECT -10 AS x);
--#
SELECT sum(x) FROM (SELECT -9 AS x UNION ALL SELECT 10 AS x);
--#
SELECT sum(x) FROM (SELECT -10 AS x UNION ALL SELECT 9 AS x);
--#
SELECT sum(x) FROM (SELECT 10 AS x UNION ALL SELECT -9 AS x);
--#
SELECT abs(-9223372036854775807);
--#
SELECT abs(-9223372036854775807-1);
--#
SELECT 'abc' MATCH 'xyz';
--#
SELECT 'abc' NOT MATCH 'xyz';
--#
SELECT match(1,2,3);
--#
SELECT replace(1,2);
--#
SELECT replace(1,2,3,4);
--#
SELECT trim(1,2,3)
--#
SELECT ltrim(1,2,3)
--#
SELECT rtrim(1,2,3)
--#
SELECT coalesce()
--#
SELECT coalesce(1)
--#
SELECT coalesce(1,2)
--#
INSERT INTO t28(x) VALUES(1);
--#
SELECT round(1e500), round(-1e500);
--#
SELECT soundex('hello')
--#
CREATE TABLE t28(x, y DEFAULT(nosuchfunc(1)));
--#
CREATE TABLE t29(id INTEGER PRIMARY KEY, x, y);
--#
INSERT INTO t29 VALUES(1, 2, 3), (2, NULL, 4), (3, 4.5, 5);
--#
INSERT INTO t29 VALUES(4, randomblob(1000000), 6);
--#
INSERT INTO t29 VALUES(5, 'hello', 7);
--#
SELECT typeof(x), length(x), typeof(y) FROM t29 ORDER BY id
--#
SELECT typeof(+x) FROM t29 ORDER BY id
--#
SELECT sum(length(x)) FROM t29
--#
SELECT testdirectonly(15)
--#
SELECT 'Supercalifragilisticexpialidocious'
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 30)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 34)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 35)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 36)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -30)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -34)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -35)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -36)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 0, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 0, 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 1, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 2, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 2, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 2, 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 30, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 34, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 35, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 36, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -0, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -1, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -1, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -1, 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -2, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -30, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -34, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -34, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -34, 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -35, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -35, 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -36, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -36, 1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -36, 2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', -36, 3)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 0, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 0, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 0, -2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 1, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 1, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 2, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 2, -2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 3, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 3, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 3, -2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 30, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 30, -2)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 34, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 35, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 36, 0)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 36, -1)
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 36, -2)
--#
SELECT '' IN (zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(
      zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(zerobloB(1)
      )))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))
--#
SELECT SUBSTR()
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious')
--#
SELECT SUBSTR('Supercalifragilisticexpialidocious', 1,1,1)
--#
SELECT SUBSTR(x'1234')
--#
SELECT SUBSTR(x'1234', 1,1,1)
--#
SELECT likelihood(9223372036854775807, 0.5);
--#
SELECT likelihood(-9223372036854775808, 0.5);
--#
SELECT likelihood(14.125, 0.5);
--#
SELECT likelihood(NULL, 0.5);
--#
SELECT likelihood('test-string', 0.5);
--#
SELECT quote(likelihood(x'010203000405', 0.5));
--#
SELECT likelihood(123, 1.0), likelihood(456, 0.0);
--#
SELECT unlikely(9223372036854775807);
--#
SELECT unlikely(-9223372036854775808);
--#
SELECT unlikely(14.125);
--#
SELECT unlikely(NULL);
--#
SELECT unlikely('test-string');
--#
SELECT quote(unlikely(x'010203000405'));
--#
SELECT likely(CAST(1 AS INT))=='1';
--#
SELECT unlikely(CAST(1 AS INT))=='1';
--#
SELECT likelihood(CAST(1 AS INT),0.5)=='1';
--#
SELECT likely(9223372036854775807);
--#
SELECT likely(-9223372036854775808);
--#
SELECT likely(14.125);
--#
SELECT likely(NULL);
--#
SELECT likely('test-string');
--#
SELECT quote(likely(x'010203000405'));
--#
SELECT likelihood(123, 1.000001);
--#
SELECT likelihood(123, -0.000001);
--#
SELECT likelihood(123, 0.5+0.3);
--#
EXPLAIN SELECT likelihood(min(1.0+'2.0',4*11), 0.5)
--#
EXPLAIN SELECT min(1.0+'2.0',4*11)
--#
EXPLAIN SELECT unlikely(min(1.0+'2.0',4*11))
--#
EXPLAIN SELECT likely(min(1.0+'2.0',4*11))
--#
SELECT tointeger(NULL);
--#
SELECT tointeger('');
--#
SELECT tointeger('   ');
--#
SELECT tointeger('1234');
--#
SELECT tointeger('   1234');
--#
SELECT tointeger('bad');
--#
SELECT tointeger('0xBAD');
--#
SELECT tointeger('123BAD');
--#
SELECT tointeger('0x123BAD');
--#
SELECT tointeger('123NO');
--#
SELECT tointeger('0x123NO');
--#
SELECT tointeger('-0x1');
--#
SELECT tointeger('-0x0');
--#
SELECT tointeger('0x0');
--#
SELECT tointeger('0x1');
--#
SELECT tointeger(-1);
--#
SELECT tointeger(-0);
--#
SELECT tointeger(0);
--#
SELECT tointeger(1);
--#
SELECT tointeger(-1.79769313486232e308 - 1);
--#
SELECT tointeger(-1.79769313486232e308);
--#
SELECT tointeger(-1.79769313486232e308 + 1);
--#
SELECT tointeger(-9223372036854775808 - 1);
--#
SELECT tointeger(-9223372036854775808);
--#
SELECT tointeger(-9223372036854775808 + 1);
--#
SELECT tointeger(-9223372036854775807 - 1);
--#
SELECT tointeger(-9223372036854775807);
--#
SELECT tointeger(-9223372036854775807 + 1);
--#
SELECT tointeger(-2147483648 - 1);
--#
SELECT tointeger(-2147483648);
--#
SELECT tointeger(-2147483648 + 1);
--#
SELECT tointeger(2147483647 - 1);
--#
SELECT tointeger(2147483647);
--#
SELECT tointeger(2147483647 + 1);
--#
SELECT tointeger(9223372036854775807 - 1);
--#
SELECT tointeger(9223372036854775807);
--#
SELECT tointeger(9223372036854775807 + 1);
--#
SELECT tointeger(1.79769313486232e308 - 1);
--#
SELECT tointeger(1.79769313486232e308);
--#
SELECT tointeger(1.79769313486232e308 + 1);
--#
SELECT tointeger(4503599627370496 - 1);
--#
SELECT tointeger(4503599627370496);
--#
SELECT tointeger(4503599627370496 + 1);
--#
SELECT tointeger(9007199254740992 - 1);
--#
SELECT tointeger(9007199254740992);
--#
SELECT tointeger(9007199254740992 + 1);
--#
SELECT tointeger(9223372036854775808 - 1);
--#
SELECT tointeger(9223372036854775808);
--#
SELECT tointeger(9223372036854775808 + 1);
--#
SELECT tointeger(18446744073709551616 - 1);
--#
SELECT tointeger(18446744073709551616);
--#
SELECT tointeger(18446744073709551616 + 1);
--#
SELECT toreal(NULL);
--#
SELECT toreal('');
--#
SELECT toreal('   ');
--#
SELECT toreal('1234');
--#
SELECT toreal('   1234');
--#
SELECT toreal('bad');
--#
SELECT toreal('0xBAD');
--#
SELECT toreal('123BAD');
--#
SELECT toreal('0x123BAD');
--#
SELECT toreal('123NO');
--#
SELECT toreal('0x123NO');
--#
SELECT toreal('-0x1');
--#
SELECT toreal('-0x0');
--#
SELECT toreal('0x0');
--#
SELECT toreal('0x1');
--#
SELECT toreal(-1);
--#
SELECT toreal(-0);
--#
SELECT toreal(0);
--#
SELECT toreal(1);
--#
SELECT toreal(-1.79769313486232e308 - 1);
--#
SELECT toreal(-1.79769313486232e308);
--#
SELECT toreal(-1.79769313486232e308 + 1);
--#
SELECT toreal(-9223372036854775808 - 1);
--#
SELECT toreal(-9223372036854775808);
--#
SELECT toreal(-9223372036854775808 + 1);
--#
SELECT toreal(-9223372036854775807 - 1);
--#
SELECT toreal(-9223372036854775807);
--#
SELECT toreal(-9223372036854775807 + 1);
--#
SELECT toreal(-2147483648 - 1);
--#
SELECT toreal(-2147483648);
--#
SELECT toreal(-2147483648 + 1);
--#
SELECT toreal(2147483647 - 1);
--#
SELECT toreal(2147483647);
--#
SELECT toreal(2147483647 + 1);
--#
SELECT toreal(9223372036854775807 - 1);
--#
SELECT toreal(9223372036854775807);
--#
SELECT toreal(9223372036854775807 + 1);
--#
SELECT toreal(1.79769313486232e308 - 1);
--#
SELECT toreal(1.79769313486232e308);
--#
SELECT toreal(1.79769313486232e308 + 1);
--#
SELECT toreal(4503599627370496 - 1);
--#
SELECT toreal(4503599627370496);
--#
SELECT toreal(4503599627370496 + 1);
--#
SELECT toreal(9007199254740992 - 1);
--#
SELECT toreal(9007199254740992);
--#
SELECT toreal(9007199254740992 + 1);
--#
SELECT toreal(9007199254740992 + 2);
--#
SELECT toreal(tointeger(9223372036854775808) - 1);
--#
SELECT toreal(tointeger(9223372036854775808));
--#
SELECT toreal(tointeger(9223372036854775808) + 1);
--#
SELECT toreal(tointeger(18446744073709551616) - 1);
--#
SELECT toreal(tointeger(18446744073709551616));
--#
SELECT toreal(tointeger(18446744073709551616) + 1);
--#
CREATE TABLE t1(
      x INTEGER CHECK(tointeger(x) IS NOT NULL)
    );
--#
SELECT x FROM t1 WHERE x>0 ORDER BY x;
--#
CREATE TABLE t2(
        x REAL CHECK(toreal(x) IS NOT NULL)
      );
--#
SELECT x FROM t2 ORDER BY x;
--#
SELECT tointeger(toreal('1234'));
--#
SELECT tointeger(toreal(-1));
--#
SELECT tointeger(toreal(-0));
--#
SELECT tointeger(toreal(0));
--#
SELECT tointeger(toreal(1));
--#
SELECT tointeger(toreal(-9223372036854775808 - 1));
--#
SELECT tointeger(toreal(-9223372036854775808));
--#
SELECT tointeger(toreal(-9223372036854775808 + 1));
--#
SELECT tointeger(toreal(-2147483648 - 1));
--#
SELECT tointeger(toreal(-2147483648));
--#
SELECT tointeger(toreal(-2147483648 + 1));
--#
SELECT tointeger(toreal(2147483647 - 1));
--#
SELECT tointeger(toreal(2147483647));
--#
SELECT tointeger(toreal(2147483647 + 1));
--#
SELECT tointeger(toreal(9223372036854775807 - 1));
--#
SELECT tointeger(toreal(9223372036854775807));
--#
SELECT tointeger(toreal(9223372036854775807 + 1));
--#
SELECT tointeger(toreal(4503599627370496 - 1));
--#
SELECT tointeger(toreal(4503599627370496));
--#
SELECT tointeger(toreal(4503599627370496 + 1));
--#
SELECT tointeger(toreal(9007199254740992 - 1));
--#
SELECT tointeger(toreal(9007199254740992));
--#
SELECT tointeger(toreal(9007199254740992 + 1));
--#
SELECT tointeger(toreal(9007199254740992 + 2));
--#
SELECT tointeger(toreal(9223372036854775808 - 1));
--#
SELECT tointeger(toreal(9223372036854775808));
--#
SELECT tointeger(toreal(9223372036854775808 + 1));
--#
SELECT tointeger(toreal(18446744073709551616 - 1));
--#
SELECT tointeger(toreal(18446744073709551616));
--#
SELECT tointeger(toreal(18446744073709551616 + 1));
--#
SELECT tointeger(x'0102030405060708');
--#
SELECT tointeger(x'0807060504030201');
--#
SELECT toreal(x'ffefffffffffffff');
--#
SELECT toreal(x'8010000000000000');
--#
SELECT toreal(x'c000000000000000');
--#
SELECT toreal(x'bff0000000000000');
--#
SELECT toreal(x'8000000000000000');
--#
SELECT toreal(x'0000000000000000');
--#
SELECT toreal(x'3ff0000000000000');
--#
SELECT toreal(x'4000000000000000');
--#
SELECT toreal(x'0010000000000000');
--#
SELECT toreal(x'7fefffffffffffff');
--#
SELECT toreal(x'8000000000000001');
--#
SELECT toreal(x'800fffffffffffff');
--#
SELECT toreal(x'0000000000000001');
--#
SELECT toreal(x'000fffffffffffff');
--#
SELECT toreal(x'fff0000000000000');
--#
SELECT toreal(x'7ff0000000000000');
--#
SELECT toreal(x'fff8000000000000');
--#
SELECT toreal(x'fff0000000000001');
--#
SELECT toreal(x'fff7ffffffffffff');
--#
SELECT toreal(x'7ff0000000000001');
--#
SELECT toreal(x'7ff7ffffffffffff');
--#
SELECT toreal(x'fff8000000000001');
--#
SELECT toreal(x'ffffffffffffffff');
--#
SELECT toreal(x'7ff8000000000000');
--#
SELECT toreal(x'7fffffffffffffff');
--#
INSERT INTO t1 (x) VALUES (NULL);
--#
INSERT INTO t1 (x) VALUES ('');
--#
INSERT INTO t1 (x) VALUES ('bad');
--#
INSERT INTO t1 (x) VALUES ('1234bad');
--#
INSERT INTO t1 (x) VALUES ('1234.56bad');
--#
INSERT INTO t1 (x) VALUES (1234);
--#
INSERT INTO t1 (x) VALUES (1234.56);
--#
INSERT INTO t1 (x) VALUES ('1234');
--#
INSERT INTO t1 (x) VALUES ('1234.56');
--#
INSERT INTO t1 (x) VALUES (ZEROBLOB(4));
--#
INSERT INTO t1 (x) VALUES (X'');
--#
INSERT INTO t1 (x) VALUES (X'1234');
--#
INSERT INTO t1 (x) VALUES (X'12345678');
--#
INSERT INTO t1 (x) VALUES ('1234.00');
--#
INSERT INTO t1 (x) VALUES (1234.00);
--#
INSERT INTO t1 (x) VALUES ('-9223372036854775809');
--#
INSERT INTO t1 (x) VALUES (9223372036854775808);
--#
INSERT INTO t2 (x) VALUES (NULL);
--#
INSERT INTO t2 (x) VALUES ('');
--#
INSERT INTO t2 (x) VALUES ('bad');
--#
INSERT INTO t2 (x) VALUES ('1234bad');
--#
INSERT INTO t2 (x) VALUES ('1234.56bad');
--#
INSERT INTO t2 (x) VALUES (1234);
--#
INSERT INTO t2 (x) VALUES (1234.56);
--#
INSERT INTO t2 (x) VALUES ('1234');
--#
INSERT INTO t2 (x) VALUES ('1234.56');
--#
INSERT INTO t2 (x) VALUES (ZEROBLOB(4));
--#
INSERT INTO t2 (x) VALUES (X'');
--#
INSERT INTO t2 (x) VALUES (X'1234');
--#
INSERT INTO t2 (x) VALUES (X'12345678');
--#
CREATE TABLE t1(x,a,b,c);
--#
INSERT INTO t1 VALUES(1,'ab','cd',1);
--#
INSERT INTO t1 VALUES(2,'gh','ef',5);
--#
INSERT INTO t1 VALUES(3,'pqr','fuzzy',99);
--#
INSERT INTO t1 VALUES(4,'abcdefg','xy',22);
--#
INSERT INTO t1 VALUES(5,'shoe','mayer',2953);
--#
SELECT x FROM t1 WHERE c=instr('abcdefg',b) OR a='abcdefg' ORDER BY +x;
--#
SELECT x FROM t1 WHERE a='abcdefg' OR c=instr('abcdefg',b) ORDER BY +x;
--#
INSERT INTO t2 VALUES(1,2),(3,4),(5,6),(7,8);
--#
SELECT x, y FROM t2 WHERE x+5=5+x ORDER BY +x;
--#
SELECT x, y FROM t2
   WHERE x+counter1('hello')=counter1('hello')+x
   ORDER BY +x;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
   INSERT INTO t1(a,b,c,d) SELECT printf('abc%03x',x), x, 1000-x, NULL FROM c;
--#
CREATE TABLE t2(x TEXT PRIMARY KEY, y) WITHOUT ROWID;
--#
INSERT INTO t2(x,y) SELECT a, b FROM t1;
--#
SELECT sqlite_offset(d) FROM t1 ORDER BY rowid LIMIT 1;
--#
SELECT offrec(sqlite_offset(d), a, b, c, d) FROM t1 ORDER BY rowid
--#
SELECT a, typeof(sqlite_offset(+a)) FROM t1
   ORDER BY rowid LIMIT 2;
--#
SELECT offrec(sqlite_offset(a), a, rowid) FROM t1 ORDER BY a
--#
SELECT offrec(sqlite_offset(d), a, b, c, d) FROM t1 ORDER BY a
--#
SELECT offrec(sqlite_offset(a), a, rowid),
         offrec(sqlite_offset(d), a, b, c, d)
  FROM t1 ORDER BY a
--#
SELECT offrec(sqlite_offset(b), b, c, rowid),
         offrec(sqlite_offset(c), b, c, rowid),
         offrec(sqlite_offset(d), a, b, c, d)
  FROM t1
  ORDER BY b
--#
SELECT offrec( sqlite_offset(y), x, y ) FROM t2 ORDER BY x
--#
CREATE TABLE t2(a INT, b INT PRIMARY KEY) WITHOUT ROWID;
--#
CREATE INDEX x3 ON t2(b);
--#
CREATE TABLE t1(a INT PRIMARY KEY, b TEXT);
--#
SELECT * FROM t1 WHERE a IN (SELECT sqlite_offset(b) FROM t2);
--#
SELECT ceil(99.9), ceiling(-99.01), floor(17), floor(-17.99);
--#
SELECT quote(ceil(NULL)), ceil('-99.99');
--#
SELECT round(ln(5),2), log(100.0), log(100), log(2,'256');
--#
SELECT ln(-5), log(-5,100.0);
--#
SELECT abs(-17.4)
--#
SELECT ceil(42.2)
--#
SELECT ceil(-42.2)
--#
SELECT round(exp(1.0),7)
--#
SELECT floor(42.8)
--#
SELECT floor(-42.8)
--#
SELECT round(ln(2.0),7)
--#
SELECT log(100.0)
--#
SELECT log10(1000.0)
--#
SELECT format('%.30f', log10(100.0) );
--#
SELECT format('%.30f', ln(exp(2.0)) );
--#
SELECT log(2.0, 64.0)
--#
SELECT mod(9,4);
--#
SELECT round(pi(),7);
--#
SELECT power(9,3);
--#
SELECT round(radians(45.0),7);
--#
SELECT round(42.4);
--#
SELECT round(42.4382,2);
--#
SELECT sign(-8.4);
--#
SELECT round( sqrt(2), 7);
--#
SELECT trunc(42.8), trunc(-42.8);
--#
SELECT acos(1);
--#
SELECT format('%f',degrees(acos(0.5)));
--#
SELECT round( asin(1), 7);
--#
SELECT format('%f',degrees( asin(0.5) ));
--#
SELECT round( atan(1), 7);
--#
SELECT degrees( atan(1) );
--#
SELECT round( atan2(1,0), 7);
--#
SELECT degrees( atan2(1,0) );
--#
SELECT cos(0);
--#
SELECT cos( radians(60.0) );
--#
SELECT round( sin(1), 7);
--#
SELECT sin( radians(30) );
--#
SELECT round( tan(1), 7);
--#
SELECT round(tan( radians(45) ),10);
--#
SELECT round( sinh(1), 7);
--#
SELECT round( cosh(0), 7);
--#
SELECT round( tanh(1), 7);
--#
SELECT round( asinh(1), 7);
--#
SELECT round( acosh(1), 7);
--#
SELECT round( atanh(0.5), 7);
--#
SELECT acos(1.0001);
--#
SELECT round( acos(0.0), 7);
--#
SELECT round( asin(0.2), 7);
--#
SELECT asin('foo');
--#
SELECT round( atan(2), 7), round( atan(-2), 7);
--#
SELECT round( atan2(-2,2), 7), round( atan2(pi(),0), 7);
--#
SELECT ceiling(1.23), ceiling(-1.23);
