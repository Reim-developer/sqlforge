-- SQLite TCL test corpus: statements extracted from
-- SQLite's public test/*.test files by
-- tools/extract_sqlite_tcl.py. One statement per
-- chunk, separated by --# lines.
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid <= -36028797018963969 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=2
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=2
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=2
     ORDER BY x
--#
SELECT t1.* FROM t1, t2 WHERE t1.rowid=3 AND t2.a=t1.a
--#
SELECT t2.* FROM t1 JOIN t2 USING(a) WHERE x='0000000000000003'
--#
SELECT t1.rowid, x FROM t1 JOIN t2 ON t2.r=t1.rowid WHERE t2.a=5
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid > 3 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid > 3 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=5
     ORDER BY x
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid >= 3 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid >= 3 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=5
     ORDER BY x
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid < 3 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid < 3 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=5
     ORDER BY x
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid <= 3 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid <= 3 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=5
     ORDER BY x
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= CAST(t2.r AS real)
     WHERE t2.a=5
     ORDER BY t1.rowid DESC
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid > 9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid > 9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=65
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid >= 9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid >= 9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=65
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid < 9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid < 9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=65
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid <= 9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid <= 9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=65
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=65
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid > -9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid > -9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid > t2.r
     WHERE t2.a=66
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid >= -9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid >= -9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid >= t2.r
     WHERE t2.a=66
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid < -9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid < -9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid < t2.r
     WHERE t2.a=66
     ORDER BY x
--#
SELECT t2.a FROM t1 JOIN t2 USING(a)
     WHERE t1.rowid <= -9.22337303685477580800e+18 ORDER BY t2.a
--#
SELECT t2.a FROM t2 NATURAL JOIN t1
     WHERE t1.rowid <= -9.22337303685477580800e+18 ORDER BY t1.a DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=66
     ORDER BY t1.rowid DESC
--#
SELECT t1.a FROM t1 JOIN t2 ON t1.rowid <= t2.r
     WHERE t2.a=66
     ORDER BY x
--#
INSERT INTO t1(oid,a,x) VALUES(549755813887,1,'0000007fffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-8388608,2,'ffffffffff800000');
--#
INSERT INTO t1(oid,a,x) VALUES(0,3,'0000000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-129,4,'ffffffffffffff7f');
--#
INSERT INTO t1(oid,a,x) VALUES(8388608,5,'0000000000800000');
--#
INSERT INTO t1(oid,a,x) VALUES(65535,6,'000000000000ffff');
--#
INSERT INTO t1(oid,a,x) VALUES(8388607,7,'00000000007fffff');
--#
INSERT INTO t1(oid,a,x) VALUES(1099511627776,8,'0000010000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(32767,10,'0000000000007fff');
--#
INSERT INTO t1(oid,a,x) VALUES(4294967296,11,'0000000100000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-549755813888,12,'ffffff8000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-140737488355328,13,'ffff800000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(256,14,'0000000000000100');
--#
INSERT INTO t1(oid,a,x) VALUES(16777216,15,'0000000001000000');
--#
INSERT INTO t1(oid,a,x) VALUES(72057594037927936,16,'0100000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-1,17,'ffffffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(9223372036854775807,18,'7fffffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(281474976710655,19,'0000ffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(1099511627775,20,'000000ffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-8388609,21,'ffffffffff7fffff');
--#
INSERT INTO t1(oid,a,x) VALUES(32768,22,'0000000000008000');
--#
INSERT INTO t1(oid,a,x) VALUES(36028797018963968,23,'0080000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-32769,24,'ffffffffffff7fff');
--#
INSERT INTO t1(oid,a,x) VALUES(127,25,'000000000000007f');
--#
INSERT INTO t1(oid,a,x) VALUES(-9223372036854775808,26,'8000000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(72057594037927935,27,'00ffffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-549755813889,28,'ffffff7fffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(255,29,'00000000000000ff');
--#
INSERT INTO t1(oid,a,x) VALUES(-36028797018963969,30,'ff7fffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-2147483648,31,'ffffffff80000000');
--#
INSERT INTO t1(oid,a,x) VALUES(281474976710656,32,'0001000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(65536,33,'0000000000010000');
--#
INSERT INTO t1(oid,a,x) VALUES(2147483648,36,'0000000080000000');
--#
INSERT INTO t1(oid,a,x) VALUES(4294967295,37,'00000000ffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(140737488355327,38,'00007fffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-2147483649,39,'ffffffff7fffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(36028797018963967,40,'007fffffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(128,41,'0000000000000080');
--#
INSERT INTO t1(oid,a,x) VALUES(-32768,42,'ffffffffffff8000');
--#
INSERT INTO t1(oid,a,x) VALUES(-36028797018963968,43,'ff80000000000000');
--#
INSERT INTO t1(oid,a,x) VALUES(-140737488355329,44,'ffff7fffffffffff');
--#
INSERT INTO t1(oid,a,x) VALUES(-128,45,'ffffffffffffff80');
--#
INSERT INTO t1(oid,a,x) VALUES(2147483647,46,'000000007fffffff');
--#
SELECT rowid, a, x FROM t1 ORDER BY +rowid
--#
SELECT rowid, a, x FROM t1 ORDER BY rowid
--#
SELECT rowid, a, x FROM t1 ORDER BY +rowid DESC
--#
SELECT rowid, a, x FROM t1 ORDER BY rowid DESC
--#
SELECT rowid, a, x FROM t1 ORDER BY +a
--#
SELECT rowid, a, x FROM t1 ORDER BY a
--#
SELECT rowid, a, x FROM t1 ORDER BY +a DESC
--#
SELECT rowid, a, x FROM t1 ORDER BY a DESC
--#
SELECT rowid, a, x FROM t1 ORDER BY +x
--#
SELECT rowid, a, x FROM t1 ORDER BY x
--#
SELECT rowid, a, x FROM t1 ORDER BY +x DESC
--#
SELECT rowid, a, x FROM t1 ORDER BY x DESC
--#
UPDATE t1 SET rowid=a, a=rowid
--#
SELECT a, rowid, x FROM t1 ORDER BY +a
--#
SELECT a, rowid, x FROM t1 ORDER BY a
--#
SELECT a, rowid, x FROM t1 ORDER BY +a DESC
--#
SELECT a, rowid, x FROM t1 ORDER BY a DESC
--#
SELECT a, rowid, x FROM t1 ORDER BY +rowid
--#
SELECT a, rowid, x FROM t1 ORDER BY rowid
--#
SELECT a, rowid, x FROM t1 ORDER BY +rowid DESC
--#
SELECT a, rowid, x FROM t1 ORDER BY rowid DESC
--#
SELECT a, rowid, x FROM t1 ORDER BY +x
--#
SELECT a, rowid, x FROM t1 ORDER BY x
--#
SELECT a, rowid, x FROM t1 ORDER BY +x DESC
--#
SELECT a, rowid, x FROM t1 ORDER BY x DESC
--#
ALTER TABLE t1 ADD COLUMN z; UPDATE t1 SET z=zeroblob(600)
--#
UPDATE t1 SET rowid=a, a=rowid, x=z, z=x
--#
SELECT a, rowid, z FROM t1 ORDER BY +a
--#
SELECT a, rowid, z FROM t1 ORDER BY a
--#
SELECT a, rowid, z FROM t1 ORDER BY +a DESC
--#
SELECT a, rowid, z FROM t1 ORDER BY a DESC
--#
SELECT a, rowid, z FROM t1 ORDER BY +rowid
--#
SELECT a, rowid, z FROM t1 ORDER BY rowid
--#
SELECT a, rowid, z FROM t1 ORDER BY +rowid DESC
--#
SELECT a, rowid, z FROM t1 ORDER BY rowid DESC
--#
SELECT a, rowid, z FROM t1 ORDER BY +z
--#
SELECT a, rowid, z FROM t1 ORDER BY z
--#
SELECT a, rowid, z FROM t1 ORDER BY +z DESC
--#
SELECT a, rowid, z FROM t1 ORDER BY z DESC
--#
PRAGMA page_size=65536;
--#
WITH RECURSIVE
     c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<30)
  INSERT INTO t1(a,b) SELECT i, zeroblob(6500) FROM c;
--#
UPDATE t1 SET b=zeroblob(3000);
--#
UPDATE t1 SET b=zeroblob(64000) WHERE a=2;
--#
CREATE TABLE t1(a INT PRIMARY KEY, b BLOB, c INT) WITHOUT ROWID;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT INTO t1(a,b,c) SELECT x*2, zeroblob(100), x FROM c;
--#
UPDATE t1 SET b=zeroblob(1000) WHERE a=198;
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY, y INT);
--#
INSERT INTO t2(y) VALUES(198),(187),(100);
--#
SELECT y, c FROM t2 LEFT JOIN t1 ON y=a ORDER BY x;
--#
SELECT y, c FROM t1 RIGHT JOIN t2 ON y=a ORDER BY x;
--#
CREATE TABLE t1(a TEXT, ax INTEGER, b INT, PRIMARY KEY(a,ax)) WITHOUT ROWID;
--#
WITH RECURSIVE c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<10)
    INSERT INTO t1(a,ax,b) SELECT printf('%02x',i+160), random(), i FROM c;
--#
CREATE TABLE t3(cnt);
--#
WITH RECURSIVE c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<4)
    INSERT INTO t3(cnt) SELECT i FROM c;
--#
SELECT printf('(%s,%s)',quote(a),quote(b)) FROM t1
--#
SELECT a, ax, b, cnt FROM t1 CROSS JOIN t3 WHERE b IS NOT NULL
--#
COMMIT; BEGIN
--#
CREATE TABLE t1(i INTEGER PRIMARY KEY, a, b);
--#
CREATE TABLE t2(x, y);
--#
INSERT INTO t1 VALUES(25, 25, 25);
--#
INSERT INTO t2 VALUES(25, 'a'), (25, 'b'), (25, 'c');
--#
PRAGMA journal_mode = DELETE;
--#
CREATE TABLE t1(a PRIMARY KEY, b);
--#
INSERT INTO t1 VALUES(randomblob(1000), randomblob(100));
--#
INSERT INTO t1 SELECT randomblob(1000), randomblob(1000) FROM t1;
--#
DELETE FROM t1 WHERE rowid%2;
--#
PRAGMA incremental_vacuum = 10
--#
SELECT x, y FROM t1 CROSS JOIN t2 WHERE t2.x=t1.i AND +t1.i=25 ORDER BY b
--#
DELETE FROM t1 WHERE i=25
--#
CREATE INDEX i2 ON t2(y);
--#
SELECT * FROM t1 WHERE x=1;
--#
SELECT * FROM t2 WHERE y=1;
--#
WITH s(i) AS (
      SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<1000
    )
    INSERT INTO t1 SELECT i FROM s;
--#
BEGIN IMMEDIATE
--#
PRAGMA optimize
--#
BEGIN; INSERT INTO t1 VALUES(5)
--#
BEGIN; SELECT * FROM t1
--#
PRAGMA wal_checkpoint
--#
PRAGMA wal_checkpoint = FULL
--#
PRAGMA auto_vacuum=OFF;
--#
PRAGMA journal_mode=DELETE;
--#
INSERT INTO t1 VALUES('x', 'y');
--#
INSERT INTO t2 VALUES('i', 'j');
--#
PRAGMA cache_size = 1;
--#
PRAGMA lock_status;
--#
SELECT * FROM t1 UNION SELECT * FROM t2;
--#
PRAGMA cache_size = 0;
--#
SELECT * FROM abc
--#
INSERT INTO t1 VALUES(3, 4);
--#
INSERT INTO t1 VALUES(5, 6);
--#
INSERT INTO t2 VALUES('a', 'b');
--#
INSERT INTO t1 VALUES(7, 8);
--#
INSERT INTO t2 VALUES('c', 'd');
--#
INSERT INTO t3 VALUES('i', 'ii');
--#
INSERT INTO t1 VALUES(9, 10);
--#
CREATE TABLE aux.t4(x, y);
--#
INSERT INTO t4 VALUES('A', 'B');
--#
INSERT INTO t1 VALUES(11, 12);
--#
INSERT INTO t4 VALUES('C', 'D');
--#
INSERT INTO t1 VALUES(13, 14);
--#
INSERT INTO t4 VALUES('E', 'F');
--#
CREATE TABLE ta(a, aa);
--#
CREATE TABLE tb(b, bb);
--#
INSERT INTO ta VALUES('a', randomblob(500));
--#
INSERT INTO tb VALUES('b', randomblob(500));
--#
UPDATE ta SET a = 'A';
--#
SAVEPOINT one;
--#
UPDATE tb SET b = 'B';
--#
ROLLBACK TO one;
--#
INSERT INTO tb VALUES('c', randomblob(10));
--#
INSERT INTO tb VALUES('d', randomblob(10));
--#
INSERT INTO tb VALUES('e', randomblob(10));
--#
SAVEPOINT two;
--#
UPDATE tb SET b = upper(b);
--#
ROLLBACK TO two;
--#
SELECT a FROM ta;
--#
SELECT b FROM tb;
--#
SELECT a FROM t1
--#
CREATE TABLE t1(x PRIMARY KEY);
--#
CREATE TABLE t2(y PRIMARY KEY);
--#
INSERT INTO t1 VALUES(randomblob(100));
--#
INSERT INTO t2 VALUES(randomblob(100));
--#
PRAGMA cache_size = 100;
--#
WITH s(i) AS (
        SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<200
      ) INSERT INTO t1 SELECT randomblob(900) FROM s;
--#
PRAGMA cache_spill = 0;
--#
PRAGMA cache_spill = 1;
--#
CREATE UNIQUE INDEX i1 ON t1(a)
--#
CREATE TABLE a1(message_id, name , UNIQUE(message_id, name) );
--#
INSERT INTO a1 VALUES(1, 1);
--#
SELECT * FROM t2 ORDER BY a
--#
CREATE TABLE t3(x counter);
--#
INSERT INTO t3 VALUES(1);
--#
INSERT INTO t3 VALUES(2);
--#
INSERT INTO t3 SELECT x+2 FROM t3;
--#
INSERT INTO t3 SELECT x+4 FROM t3;
--#
INSERT INTO t3 SELECT x+8 FROM t3;
--#
ROLLBACK; SELECT * FROM t1
--#
CREATE TABLE tab1(col1, col2);
--#
CREATE VIEW view1 AS SELECT * FROM  tab1;
--#
CREATE VIEW view2 AS SELECT * FROM tab1 limit 10 offset 10;
--#
INSERT INTO t3 VALUES(10);
--#
UPDATE t3 SET x=x+1
--#
UPDATE t1 SET b=b+1
--#
INSERT INTO t1 VALUES(2,4,5);
--#
INSERT INTO t4 VALUES('abcdefghij');
--#
CREATE TABLE tablename(x)
--#
CREATE TABLE t1(a VARINT, b BLOB, c VARCHAR(16));
--#
INSERT INTO t1 VALUES('one', 'two', NULL);
--#
INSERT INTO t1 VALUES(1.2, 1.3, 1.4);
--#
INSERT INTO sqlite_master VALUES(NULL,NULL,NULL,NULL,NULL);
--#
INSERT INTO sqlite_master VALUES('table',NULL,NULL,NULL,NULL);
--#
INSERT INTO t1 VALUES(1, 'int');
--#
INSERT INTO t1 VALUES(2, 'notatype');
--#
SELECT a FROM t2;
--#
SELECT a FROM t1;
--#
select * from sqlite_master;
--#
select * from sqlite_master where rowid>5;
--#
INSERT INTO t1 VALUES(3, NULL);
--#
INSERT INTO t1 VALUES(4, NULL);
--#
CREATE TABLE t3(x)
--#
CREATE TABLE t11(a VARCHAR(10), b INTEGER);
--#
CREATE TABLE t12(a VARCHAR(15), b FLOAT);
--#
CREATE TABLE t5(a INTEGER, b STRING, c DATETIME)
--#
INSERT INTO t1 VALUES(1,'one');
--#
INSERT INTO t1 VALUES(2,'two');
--#
INSERT INTO t1 VALUES(3,'three');
--#
INSERT INTO t1 VALUES(4,'four');
--#
DROP TABLE t3
--#
CREATE TABLE t4(x)
--#
CREATE TABLE t4(x,y);
--#
CREATE TABLE t1(x)
--#
ATTACH ':memory:' AS mem1
--#
DETACH mem1
--#
INSERT INTO t1 VALUES(6); INSERT INTO t1 VALUES(7);
--#
SELECT CAST('9223372036854775808' AS integer);
--#
SELECT CAST('  +000009223372036854775808' AS integer);
--#
SELECT CAST('12345678901234567890123' AS INTEGER);
--#
SELECT CAST('-9223372036854775808' AS integer);
--#
SELECT CAST('-9223372036854775809' AS integer);
--#
SELECT CAST('-12345678901234567890123' AS INTEGER);
--#
SELECT CAST('123e+5' AS INTEGER);
--#
SELECT CAST('123e+5' AS NUMERIC);
--#
SELECT CAST('123e+5' AS REAL);
--#
CREATE TABLE t1(a NUMERIC);
--#
INSERT INTO t1 VALUES
     ('9000000000000000001'),
     ('9000000000000000001 '),
     (' 9000000000000000001'),
     (' 9000000000000000001 ');
--#
SELECT CAST('-' AS NUMERIC);
--#
SELECT CAST('-0' AS NUMERIC);
--#
SELECT CAST('+' AS NUMERIC);
--#
SELECT CAST('/' AS NUMERIC);
--#
SELECT '' - 2851427734582196970;
--#
SELECT 0 - 2851427734582196970;
--#
SELECT '' - 1;
--#
CREATE TABLE t0 (c0 TEXT);
--#
INSERT INTO t0(c0) VALUES ('1.0');
--#
SELECT CAST(c0 AS NUMERIC) FROM t0;
--#
SELECT -'.';
--#
SELECT '.'+0;
--#
SELECT CAST('.' AS numeric);
--#
SELECT -CAST('.' AS numeric);
--#
SELECT CAST('-0.0' AS numeric);
--#
SELECT CAST('0.0' AS numeric);
--#
SELECT CAST('+0.0' AS numeric);
--#
SELECT CAST('-1.0' AS numeric);
--#
SELECT quote(X'310032003300')==quote(substr(X'310032003300', 1))
--#
SELECT CAST(X'310032003300' AS TEXT)
         ==CAST(substr(X'310032003300', 1) AS TEXT)
--#
INSERT INTO t0(c0) VALUES (0);
--#
CREATE VIEW v1(c0, c1) AS 
    SELECT CAST(0.0 AS NUMERIC), COUNT(*) OVER () FROM t0;
--#
SELECT v1.c0 FROM v1, t0 WHERE v1.c0=0;
--#
INSERT INTO dual VALUES('X');
--#
SELECT CAST(4 AS NUMERIC);
--#
SELECT CAST(4.0 AS NUMERIC);
--#
SELECT CAST(4.5 AS NUMERIC);
--#
SELECT x, typeof(x) FROM (SELECT CAST(4 AS NUMERIC) AS x) JOIN dual;
--#
SELECT x, typeof(x) FROM dual CROSS JOIN (SELECT CAST(4 AS NUMERIC) AS x);
--#
SELECT x, typeof(x) FROM (SELECT CAST(4.0 AS NUMERIC) AS x) JOIN dual;
--#
SELECT x, typeof(x) FROM dual CROSS JOIN (SELECT CAST(4.0 AS NUMERIC) AS x);
--#
SELECT x, typeof(x) FROM (SELECT CAST(4.5 AS NUMERIC) AS x) JOIN dual;
--#
SELECT x, typeof(x) FROM dual CROSS JOIN (SELECT CAST(4.5 AS NUMERIC) AS x);
--#
VALUES(CAST(44 AS REAL)),(55);
--#
SELECT CAST(44 AS REAL) AS 'm' UNION ALL SELECT 55;
--#
SELECT * FROM (VALUES(CAST(44 AS REAL)),(55));
--#
SELECT * FROM (SELECT CAST(44 AS REAL) AS 'm' UNION ALL SELECT 55);
--#
SELECT * FROM dual CROSS JOIN (VALUES(CAST(44 AS REAL)),(55));
--#
SELECT * FROM dual CROSS JOIN (SELECT CAST(44 AS REAL) AS 'm'
                                 UNION ALL SELECT 55);
--#
CREATE VIEW v1 AS SELECT CAST(44 AS REAL) AS 'm' UNION ALL SELECT 55;
--#
SELECT name, type FROM pragma_table_info('v1');
--#
CREATE VIEW v2 AS VALUES(CAST(44 AS REAL)),(55);
--#
SELECT type FROM pragma_table_info('v2');
--#
SELECT x'616263'
--#
SELECT typeof(x'616263')
--#
SELECT CAST(x'616263' AS text)
--#
SELECT typeof(CAST(x'616263' AS text))
--#
SELECT CAST(x'616263' AS numeric)
--#
SELECT typeof(CAST(x'616263' AS numeric))
--#
SELECT CAST(x'616263' AS blob)
--#
SELECT typeof(CAST(x'616263' AS blob))
--#
SELECT CAST(x'616263' AS integer)
--#
SELECT typeof(CAST(x'616263' AS integer))
--#
SELECT null
--#
SELECT typeof(NULL)
--#
SELECT CAST(NULL AS text)
--#
SELECT typeof(CAST(NULL AS text))
--#
SELECT CAST(NULL AS numeric)
--#
SELECT typeof(CAST(NULL AS numeric))
--#
SELECT CAST(NULL AS blob)
--#
SELECT typeof(CAST(NULL AS blob))
--#
SELECT CAST(NULL AS integer)
--#
SELECT typeof(CAST(NULL AS integer))
--#
SELECT 123
--#
SELECT typeof(123)
--#
SELECT CAST(123 AS text)
--#
SELECT typeof(CAST(123 AS text))
--#
SELECT CAST(123 AS numeric)
--#
SELECT typeof(CAST(123 AS numeric))
--#
SELECT CAST(123 AS blob)
--#
SELECT typeof(CAST(123 AS blob))
--#
SELECT CAST(123 AS integer)
--#
SELECT typeof(CAST(123 AS integer))
--#
SELECT 123.456
--#
SELECT typeof(123.456)
--#
SELECT CAST(123.456 AS text)
--#
SELECT typeof(CAST(123.456 AS text))
--#
SELECT CAST(123.456 AS numeric)
--#
SELECT typeof(CAST(123.456 AS numeric))
--#
SELECT CAST(123.456 AS blob)
--#
SELECT typeof(CAST(123.456 AS blob))
--#
SELECT CAST(123.456 AS integer)
--#
SELECT typeof(CAST(123.456 AS integer))
--#
SELECT '123abc'
--#
SELECT typeof('123abc')
--#
SELECT CAST('123abc' AS text)
--#
SELECT typeof(CAST('123abc' AS text))
--#
SELECT CAST('123abc' AS numeric)
--#
SELECT typeof(CAST('123abc' AS numeric))
--#
SELECT CAST('123abc' AS blob)
--#
SELECT typeof(CAST('123abc' AS blob))
--#
SELECT CAST('123abc' AS integer)
--#
SELECT typeof(CAST('123abc' AS integer))
--#
SELECT CAST('123.5abc' AS numeric)
--#
SELECT CAST('123.5abc' AS integer)
--#
SELECT CAST(null AS REAL)
--#
SELECT typeof(CAST(null AS REAL))
--#
SELECT CAST(1 AS REAL)
--#
SELECT typeof(CAST(1 AS REAL))
--#
SELECT CAST('1' AS REAL)
--#
SELECT typeof(CAST('1' AS REAL))
--#
SELECT CAST('abc' AS REAL)
--#
SELECT typeof(CAST('abc' AS REAL))
--#
SELECT CAST(x'31' AS REAL)
--#
SELECT typeof(CAST(x'31' AS REAL))
--#
SELECT CAST('   123' AS integer)
--#
SELECT CAST('   -123.456' AS real)
--#
SELECT CAST(9223372036854774800 AS integer)
--#
SELECT CAST(9223372036854774800 AS numeric)
--#
SELECT CAST(9223372036854774800 AS real)
--#
SELECT CAST(CAST(9223372036854774800 AS real) AS integer)
--#
SELECT CAST(-9223372036854774800 AS integer)
--#
SELECT CAST(-9223372036854774800 AS numeric)
--#
SELECT CAST(-9223372036854774800 AS real)
--#
SELECT CAST(CAST(-9223372036854774800 AS real) AS integer)
--#
SELECT CAST('9223372036854774800' AS integer)
--#
SELECT CAST('9223372036854774800' AS numeric)
--#
SELECT CAST('9223372036854774800' AS real)
--#
SELECT CAST(CAST('9223372036854774800' AS real) AS integer)
--#
SELECT CAST('-9223372036854774800' AS integer)
--#
SELECT CAST('-9223372036854774800' AS numeric)
--#
SELECT CAST('-9223372036854774800' AS real)
--#
SELECT CAST(CAST('-9223372036854774800' AS real) AS integer)
--#
SELECT CAST(x'39323233333732303336383534373734383030' AS integer)
--#
SELECT CAST(x'39323233333732303336383534373734383030' AS numeric)
--#
SELECT CAST(x'39323233333732303336383534373734383030' AS real)
--#
SELECT CAST(CAST(x'39323233333732303336383534373734383030' AS real)
                  AS integer)
--#
PRAGMA encoding='utf16'
--#
INSERT INTO t1 VALUES('abc');
--#
SELECT a, CAST(a AS integer) FROM t1;
--#
SELECT CAST(a AS integer), a FROM t1;
--#
SELECT a, CAST(a AS integer), a FROM t1;
--#
SELECT CAST(a AS integer), a, CAST(a AS real), a FROM t1;
--#
CREATE TABLE t1(a PRIMARY KEY, b, c);
--#
CREATE INDEX i2 ON t1(c, b);
--#
INSERT INTO t1 VALUES(1, 2,  randomblob(600));
--#
INSERT INTO t1 VALUES(3, 4,  randomblob(600));
--#
INSERT INTO t1 VALUES(5, 6,  randomblob(600));
--#
INSERT INTO t1 VALUES(7, 8,  randomblob(600));
--#
INSERT INTO t1 VALUES(9, 10, randomblob(600));
--#
SELECT a, b FROM t1
--#
UPDATE t1 SET b=b+1;
--#
INSERT INTO t1 VALUES(11, 12, randomblob(600))
--#
UPDATE t1 SET b=b-1;
--#
INSERT INTO t1 VALUES(-1)
--#
CREATE TABLE some_table ( 
    id INTEGER NOT NULL, value VARCHAR(40) NOT NULL, PRIMARY KEY (id)
  );
--#
INSERT INTO some_table (id, value) VALUES (1, 'v1');
--#
DROP TABLE some_table;
--#
CREATE TABLE log(t);
--#
INSERT INTO t1 VALUES (1, 'v1'), (2, 'v2');
--#
CREATE TABLE t3(x);
--#
INSERT INTO t1 VALUES (3, 'v1'), (4, 'v2');
--#
PRAGMA ignore_check_constraints=OFF;
--#
CREATE TABLE t6(a CHECK (myfunc(a)))
--#
INSERT INTO t6 VALUES(9)
--#
CREATE TABLE t810(a, CHECK( main.t810.a>0 ));
--#
CREATE TABLE t811(b, CHECK( xyzzy.t811.b BETWEEN 5 AND 10 ));
--#
CREATE TABLE t1(
    a INTEGER PRIMARY KEY,
    b INTEGER NOT NULL CONSTRAINT 'b-check' CHECK( b>a ),
    c INTEGER NOT NULL CONSTRAINT 'c-check' CHECK( c>rowid*2 ),
    d INTEGER NOT NULL CONSTRAINT 'd-check' CHECK( d BETWEEN b AND c )
  );
--#
INSERT INTO t1(a,b,c,d) VALUES(1,2,4,3),(2,4,6,5),(3,10,30,20);
--#
CREATE VIEW v1(y) AS SELECT x FROM t1;
--#
CREATE TABLE t1 (Col0 CHECK(1 COLLATE BINARY BETWEEN 1 AND 1) ) ;
--#
INSERT INTO t1 VALUES (NULL);
--#
CREATE TABLE t2(b, a CHECK(
      CASE 'abc' COLLATE nocase WHEN a THEN 1 ELSE 0 END)
  );
--#
INSERT INTO t2(a) VALUES('abc');
--#
INSERT INTO t2(b, a) VALUES(1, 'abc'||'');
--#
INSERT INTO t2(b, a) VALUES(2, 'abc');
--#
CREATE TABLE t1(a TEXT, CHECK(a=+a));
--#
INSERT INTO t1(a) VALUES(NULL),('xyz'),(5),(x'303132'),(4.75);
--#
SELECT quote(a) FROM t1 ORDER BY rowid;
--#
CREATE TABLE t1(a TEXT, CHECK(a<>+a));
--#
INSERT INTO t1(a) VALUES(NULL);
--#
CREATE TABLE t1(a TEXT, CHECK(NOT(a=+a)));
--#
CREATE TABLE t1(a TEXT, CHECK(NOT(a<>+a)));
--#
CREATE TABLE t1(a TEXT, CHECK(a BETWEEN 0 AND +a));
--#
CREATE TABLE t1(a TEXT, CHECK(a NOT BETWEEN 0 AND +a));
--#
CREATE TABLE t1(a TEXT, CHECK(a BETWEEN +a AND 999999));
--#
INSERT INTO t1(a) VALUES(NULL),(5);
--#
CREATE TABLE t1(a TEXT, CHECK(a NOT BETWEEN +a AND 999999));
--#
CREATE TABLE Table0 (Col0 , CHECK(Table0.Col0 NOT NULL ) ) ;
--#
REPLACE INTO Table0 VALUES (hex(randomblob(100000)));
--#
UPDATE OR REPLACE Table0 SET Col0 = Table0.Col0 ;
--#
SELECT length(col0) FROM table0;
--#
CREATE TABLE t2 (x , CHECK((NOT (x ISNULL) )));
--#
REPLACE INTO t2 VALUES (hex(randomblob(100000)));
--#
SELECT length(x) FROM t2
--#
UPDATE OR REPLACE t2 SET x = x;
--#
INSERT INTO t6 VALUES(11)
--#
UPDATE t1 SET b=0 WHERE a=1;
--#
UPDATE t1 SET c=a*2 WHERE a=1;
--#
INSERT INTO t1(a) VALUES('xyz');
--#
INSERT INTO t1(a) VALUES(123);
--#
INSERT INTO t1(a) VALUES(456);
--#
CREATE TABLE t1(
      x INTEGER CHECK( x<5 ),
      y REAL CHECK( y>x )
    );
--#
DELETE FROM t1 WHERE x IS NULL OR x!=3;
--#
UPDATE t1 SET x=2 WHERE x==3;
--#
CREATE TABLE t2(
      x INTEGER CONSTRAINT one CHECK( typeof(coalesce(x,0))=="integer" ),
      y REAL CONSTRAINT two CHECK( typeof(coalesce(y,0.1))=='real' ),
      z TEXT CONSTRAINT three CHECK( typeof(coalesce(z,''))=='text' )
    );
--#
CREATE TABLE t2n(
      x INTEGER CONSTRAINT one CHECK( typeof(coalesce(x,0))=="integer" ),
      y NUMERIC CONSTRAINT two CHECK( typeof(coalesce(y,0.1))=='real' ),
      z TEXT CONSTRAINT three CHECK( typeof(coalesce(z,''))=='text' )
    );
--#
INSERT INTO t2 VALUES(1,2.2,'three');
--#
INSERT INTO t2 VALUES(NULL, NULL, NULL);
--#
CREATE TABLE t2b(
      x INTEGER CHECK( typeof(coalesce(x,0))=='integer' ) CONSTRAINT one,
      y TEXT PRIMARY KEY constraint two,
      z INTEGER,
      UNIQUE(x,z) constraint three
    );
--#
CREATE TABLE t2c(
      x INTEGER CONSTRAINT x_one CONSTRAINT x_two
          CHECK( typeof(coalesce(x,0))=='integer' )
          CONSTRAINT x_two CONSTRAINT x_three,
      y INTEGER, z INTEGER,
      CONSTRAINT u_one UNIQUE(x,y,z) CONSTRAINT u_two
    );
--#
DROP TABLE IF EXISTS t2b;
--#
DROP TABLE IF EXISTS t2c;
--#
DROP TABLE IF EXISTS t2n;
--#
SELECT name FROM sqlite_master ORDER BY name
--#
INSERT INTO t3 VALUES(1,2,3);
--#
CREATE TABLE t4(x, y,
      CHECK (
           x+y==11
        OR x*y==12
        OR x/y BETWEEN 5 AND 8
        OR -x==y+10
      )
    );
--#
INSERT INTO t4 VALUES(1,10);
--#
UPDATE t4 SET x=4, y=3;
--#
UPDATE t4 SET x=12, y=2;
--#
UPDATE t4 SET x=12, y=-22;
--#
PRAGMA ignore_check_constraints=ON;
--#
UPDATE t4 SET x=0, y=1;
--#
UPDATE OR IGNORE t1 SET x=5;
--#
INSERT OR IGNORE INTO t1 VALUES(5,4.0);
--#
INSERT OR IGNORE INTO t1 VALUES(2,20.0);
--#
SELECT * FROM t6
--#
INSERT INTO t6 VALUES(8)
--#
INSERT INTO t1 VALUES(6,7);
--#
INSERT INTO t1 VALUES(4,3);
--#
INSERT INTO t1 VALUES(2,NULL);
--#
UPDATE t1 SET x=7 WHERE x==2
--#
UPDATE t1 SET x=5 WHERE x==2
--#
UPDATE t1 SET x=4, y=11 WHERE x==2
--#
INSERT INTO t2 VALUES(1.1, NULL, NULL);
--#
INSERT INTO t2 VALUES(NULL, 5, NULL);
--#
INSERT INTO t2n VALUES(NULL, 5, NULL);
--#
INSERT INTO t2 VALUES(NULL, NULL, 3.14159);
--#
INSERT INTO t2b VALUES('xyzzy','hi',5);
--#
INSERT INTO t2c VALUES('xyzzy',7,8);
--#
CREATE TABLE t3(
        x, y, z,
        CHECK( x<(SELECT min(x) FROM t1) )
      );
--#
CREATE TABLE t3(
      x, y, z,
      CHECK( q<x )
    );
--#
CREATE TABLE t3(
      x, y, z,
      CHECK( t2.x<x )
    );
--#
CREATE TABLE t3(
      x, y, z,
      CHECK( t3.x<25 )
    );
--#
INSERT INTO t3 VALUES(111,222,333);
--#
UPDATE t4 SET x=0, y=2;
--#
CREATE TABLE t5(x, y,
      CHECK( x*y<:abc )
    );
--#
CREATE TABLE t5(x, y,
      CHECK( x*y<? )
    );
--#
UPDATE OR FAIL t1 SET x=7-x, y=y+1;
--#
INSERT INTO t1 VALUES(1,30.0);
--#
INSERT OR ROLLBACK INTO t1 VALUES(8,40.0);
--#
REPLACE INTO t1 VALUES(6,7);
--#
INSERT OR IGNORE INTO t1 VALUES(6,7);
--#
CREATE TABLE t7(a CHECK (myfunc(a)))
--#
INSERT INTO t6 VALUES(12)
--#
INSERT INTO t1 VALUES ('ABCDEFG')
--#
INSERT INTO t2(a) VALUES('abc')
--#
INSERT INTO t1 VALUES('one');
--#
INSERT INTO t1 VALUES('two');
--#
INSERT INTO t1 VALUES('three');
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y INTEGER);
--#
WITH RECURSIVE
    cnt(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM cnt LIMIT 131072)
  INSERT INTO t1(x, y) SELECT i, nullif(i,1)/2 FROM cnt;
--#
CREATE VIRTUAL TABLE cx 
   USING transitive_closure(tablename=t1, idcolumn=x, parentcolumn=y);
--#
SELECT id, depth, root, tablename, idcolumn, parentcolumn FROM cx
   WHERE root=16384
     AND depth=1
   ORDER BY id;
--#
SELECT count(*), depth FROM cx WHERE root=1 AND depth<=5
   GROUP BY depth ORDER BY 1;
--#
SELECT count(*), depth FROM cx WHERE root=1 AND depth=5
   GROUP BY depth ORDER BY 1;
--#
SELECT count(*), depth FROM cx WHERE root=1 AND depth BETWEEN 3 AND 5
   GROUP BY depth ORDER BY 1;
--#
SELECT count(*), min(id), max(id) FROM c2 WHERE root=1;
--#
SELECT id FROM c2 WHERE root=10;
--#
SELECT id FROM c2 WHERE root=12;
--#
SELECT id FROM c2 WHERE root IN (10,12) ORDER BY id;
--#
SELECT id FROM c2 WHERE root IN (10,12) ORDER BY +id;
--#
CREATE VIRTUAL TABLE c2up USING transitive_closure(
    tablename = t2,
    idcolumn = y,
    parentcolumn = x
  );
--#
SELECT id FROM c2up WHERE root=20;
--#
SELECT id FROM cx
   WHERE root=20
     AND tablename='t2'
     AND idcolumn='y'
     AND parentcolumn='x';
--#
SELECT DISTINCT id FROM c2
   WHERE root IN (SELECT id FROM c2up
                   WHERE root=20 AND depth<=2)
   ORDER BY id;
--#
SELECT id FROM c2
   WHERE root=(SELECT id FROM c2up
               WHERE root=20 AND depth=2)
     AND depth=2
  EXCEPT
  SELECT id FROM c2
   WHERE root=(SELECT id FROM c2up
               WHERE root=20 AND depth=1)
     AND depth<=1
   ORDER BY id;
--#
CREATE VIRTUAL TABLE temp.closure USING transitive_closure;
--#
SELECT id FROM closure
   WHERE root=1
     AND depth=3
     AND tablename='t1'
     AND idcolumn='x'
     AND parentcolumn='y'
  ORDER BY id;
--#
CREATE TABLE t4 (
    id INTEGER PRIMARY KEY, 
    name TEXT NOT NULL,
    parent_id INTEGER
  );
--#
CREATE VIRTUAL TABLE vt4 USING transitive_closure (
    idcolumn=id, parentcolumn=parent_id, tablename=t4
  );
--#
SELECT * FROM t4, vt4 WHERE t4.id = vt4.root AND vt4.id=4 AND vt4.depth=2;
--#
SELECT id FROM cx
     WHERE root=20
       AND tablename='t3'
       AND idcolumn='y'
       AND parentcolumn='x';
--#
SELECT id FROM cx
     WHERE root=20
       AND tablename='t2'
       AND idcolumn='xyz'
       AND parentcolumn='x';
--#
SELECT id FROM cx
     WHERE root=20
       AND tablename='t2'
       AND idcolumn='x'
       AND parentcolumn='pqr';
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY, y INTEGER);
--#
INSERT INTO t2 SELECT x, y FROM t1 WHERE x<32;
--#
CREATE VIRTUAL TABLE c2 
   USING transitive_closure(tablename=t2, idcolumn=x, parentcolumn=y);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, d);
--#
INSERT INTO t1 VALUES(1, null, null, null);
--#
INSERT INTO t1 VALUES(2, 2, 99, 99);
--#
INSERT INTO t1 VALUES(3, null, 3, 99);
--#
INSERT INTO t1 VALUES(4, null, null, 4);
--#
INSERT INTO t1 VALUES(5, null, null, null);
--#
INSERT INTO t1 VALUES(6, 22, 99, 99);
--#
INSERT INTO t1 VALUES(7, null, 33, 99);
--#
INSERT INTO t1 VALUES(8, null, null, 44);
--#
SELECT coalesce(b,c,d) FROM t1 ORDER BY a;
--#
SELECT coalesce(d+c+b,d+c,d) FROM t1 ORDER BY a;
--#
SELECT ifnull(d+c+b,ifnull(d+c,d)) FROM t1 ORDER BY a;
--#
SELECT ifnull(ifnull(d+c+b,d+c),d) FROM t1 ORDER BY a;
--#
SELECT ifnull(ifnull(b,c),d) FROM t1 ORDER BY a;
--#
SELECT ifnull(b,ifnull(c,d)) FROM t1 ORDER BY a;
--#
SELECT coalesce(b,NOT b,-b,abs(b),lower(b),length(b),min(b,5),b*123,c)
      FROM t1 ORDER BY a;
--#
SELECT ifnull(nullif(a,4),99)
      FROM t1 ORDER BY a;
--#
pragma vdbe_listing=on;
--#
SELECT coalesce(
      CASE WHEN b=2 THEN 123 END,
      CASE WHEN b=3 THEN 234 END,
      CASE WHEN c=3 THEN 345 WHEN c=33 THEN 456 END,
      d
    )
    FROM t1 ORDER BY a;
--#
SELECT """""""";
--#
PRAGMA foreign_keys = ON;
--#
CREATE TABLE p1(a PRIMARY KEY COLLATE '"""');
--#
CREATE TABLE c1(x, y REFERENCES p1);
--#
INSERT INTO p1 VALUES('abc');
--#
INSERT INTO c1 VALUES(1, 'ABC');
--#
INSERT INTO p1 VALUES('abb');
--#
INSERT INTO p1 VALUES('wxz');
--#
INSERT INTO p1 VALUES('wxy');
--#
INSERT INTO c1 VALUES(2, 'abb');
--#
INSERT INTO c1 VALUES(3, 'wxz');
--#
INSERT INTO c1 VALUES(4, 'WXY');
--#
SELECT x, y FROM c1 ORDER BY y COLLATE """""""";
--#
SELECT 'abc' UNION ALL SELECT 'DEF'
    ORDER BY 1 COLLATE nocase COLLATE nocase COLLATE nocase COLLATE nocase;
--#
SELECT 'abc' UNION ALL SELECT 'DEF'
    ORDER BY 1 COLLATE nocase COLLATE nocase COLLATE nocase COLLATE binary;
--#
SELECT 'abc' UNION ALL SELECT 'DEF'
    ORDER BY 1 COLLATE binary COLLATE binary COLLATE binary COLLATE nocase;
--#
SELECT ' ' > char(20) COLLATE rtrim;
--#
SELECT '' < char(20) COLLATE rtrim;
--#
CREATE TABLE t0(c0 COLLATE RTRIM, c1 BLOB UNIQUE,
                  PRIMARY KEY (c0, c1)) WITHOUT ROWID;
--#
INSERT INTO t0 VALUES (123, 3), (' ', 1), ('	', 2), ('', 4);
--#
SELECT * FROM t0 WHERE c1 = 1;
--#
CREATE TABLE x1(a);
--#
SELECT a FROM x1 ORDER BY a COLLATE """""""";
--#
SELECT a FROM x1 ORDER BY 1 COLLATE """""""";
--#
SELECT 0 UNION SELECT 0 ORDER BY 1 COLLATE """""""";
--#
DELETE FROM p1 WHERE rowid = 1
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY,b);
--#
INSERT INTO t1 VALUES(0,NULL);
--#
CREATE TABLE t2(x UNIQUE);
--#
CREATE VIEW v1a(z,y) AS SELECT x COLLATE x FROM t2;
--#
SELECT a,b,z,y,'' FROM t1 JOIN v1a ON b IS NOT FALSE;
--#
CREATE TABLE collate1t1(c1, c2);
--#
INSERT INTO collate1t1 VALUES(45, hex(45));
--#
INSERT INTO collate1t1 VALUES(NULL, NULL);
--#
INSERT INTO collate1t1 VALUES(281, hex(281));
--#
SELECT c2 FROM collate1t1 ORDER BY 1;
--#
SELECT c2 FROM collate1t1 ORDER BY 1 COLLATE hex;
--#
SELECT c2 FROM collate1t1 ORDER BY 1 COLLATE hex DESC;
--#
SELECT c2 FROM collate1t1 ORDER BY 1 COLLATE hex ASC;
--#
SELECT c2 COLLATE hex FROM collate1t1 ORDER BY 1
--#
SELECT c2 COLLATE hex FROM collate1t1 ORDER BY 1 ASC
--#
SELECT c2 COLLATE hex FROM collate1t1 ORDER BY 1 DESC
--#
DROP TABLE collate1t1;
--#
INSERT INTO collate1t1 VALUES('5', '0x11');
--#
INSERT INTO collate1t1 VALUES('5', '0xA');
--#
INSERT INTO collate1t1 VALUES('7', '0xA');
--#
INSERT INTO collate1t1 VALUES('11', '0x11');
--#
INSERT INTO collate1t1 VALUES('11', '0x101');
--#
SELECT c1, c2 FROM collate1t1 ORDER BY 1 COLLATE numeric, 2 COLLATE hex;
--#
SELECT c1, c2 FROM collate1t1 ORDER BY 1 COLLATE binary, 2 COLLATE hex;
--#
SELECT c1, c2 FROM collate1t1 ORDER BY 1 COLLATE binary DESC, 2 COLLATE hex;
--#
SELECT c1, c2 FROM collate1t1 
        ORDER BY 1 COLLATE binary DESC, 2 COLLATE hex DESC;
--#
SELECT c1, c2 FROM collate1t1 
        ORDER BY 1 COLLATE binary ASC, 2 COLLATE hex ASC;
--#
SELECT c1 COLLATE numeric, c2 FROM collate1t1 
     ORDER BY 1, 2 COLLATE hex;
--#
SELECT c1 COLLATE hex, c2 FROM collate1t1 
     ORDER BY 1 COLLATE numeric, 2 COLLATE hex;
--#
SELECT c1, c2 COLLATE hex FROM collate1t1 
     ORDER BY 1 COLLATE numeric, 2;
--#
SELECT c1 COLLATE numeric, c2 COLLATE hex
      FROM collate1t1 
     ORDER BY 1, 2;
--#
SELECT c1 COLLATE binary, c2 COLLATE hex
      FROM collate1t1
     ORDER BY 1, 2;
--#
SELECT c1 COLLATE binary, c2 COLLATE hex
      FROM collate1t1 
     ORDER BY 1 DESC, 2 DESC;
--#
SELECT c1 COLLATE hex, c2 COLLATE binary
      FROM collate1t1 
     ORDER BY 1 COLLATE binary ASC, 2 COLLATE hex ASC;
--#
CREATE TABLE collate1t1(a COLLATE hex, b);
--#
INSERT INTO collate1t1 VALUES( '0x5', 5 );
--#
INSERT INTO collate1t1 VALUES( '1', 1 );
--#
INSERT INTO collate1t1 VALUES( '0x45', 69 );
--#
INSERT INTO collate1t1 VALUES( NULL, NULL );
--#
SELECT * FROM collate1t1 ORDER BY a;
--#
SELECT * FROM collate1t1 ORDER BY 1;
--#
SELECT * FROM collate1t1 ORDER BY collate1t1.a;
--#
SELECT * FROM collate1t1 ORDER BY main.collate1t1.a;
--#
SELECT a as c1, b as c2 FROM collate1t1 ORDER BY c1;
--#
SELECT a as c1, b as c2 FROM collate1t1 ORDER BY c1 COLLATE binary;
--#
SELECT a COLLATE binary as c1, b as c2
      FROM collate1t1 ORDER BY c1;
--#
CREATE TABLE collate1t1(c1 numeric, c2 text);
--#
INSERT INTO collate1t1 VALUES(1, 1);
--#
INSERT INTO collate1t1 VALUES(12, 12);
--#
INSERT INTO collate1t1 VALUES(101, 101);
--#
SELECT c1 FROM collate1t1 ORDER BY 1;
--#
SELECT c2+0 FROM collate1t1 ORDER BY 1;
--#
SELECT c1||'' FROM collate1t1 ORDER BY 1;
--#
SELECT (c1||'') COLLATE numeric FROM collate1t1 ORDER BY 1;
--#
CREATE TABLE c5(
      id INTEGER PRIMARY KEY,
      a TEXT COLLATE binary COLLATE nocase COLLATE rtrim,
      b TEXT COLLATE nocase COLLATE binary,
      c TEXT COLLATE rtrim COLLATE binary COLLATE rtrim COLLATE nocase
    );
--#
INSERT INTO c5 VALUES(1, 'abc','abc','abc');
--#
INSERT INTO c5 VALUES(2, 'abc   ','ABC','ABC');
--#
SELECT id FROM c5 WHERE a='abc' ORDER BY id;
--#
SELECT id FROM c5 WHERE b='abc' ORDER BY id;
--#
SELECT id FROM c5 WHERE c='abc' ORDER BY id;
--#
SELECT * FROM (
        SELECT b COLLATE nocase IN (SELECT c FROM t2) FROM t1
    );
--#
INSERT INTO t1 VALUES('b');
--#
INSERT INTO t1 VALUES('B');
--#
SELECT * FROM t1 WHERE x COLLATE nocase BETWEEN 'a' AND 'c';
--#
SELECT * FROM t1 WHERE x BETWEEN 'a' COLLATE nocase AND 'c' COLLATE nocase;
--#
SELECT * FROM t1 
  WHERE x COLLATE nocase BETWEEN 'a' COLLATE nocase AND 'c' COLLATE nocase;
--#
SELECT * FROM t1 WHERE +x COLLATE nocase BETWEEN 'a' AND 'c';
--#
SELECT * FROM t1 WHERE +x BETWEEN 'a' COLLATE nocase AND 'c' COLLATE nocase;
--#
SELECT * FROM t1 
  WHERE +x COLLATE nocase BETWEEN 'a' COLLATE nocase AND 'c' COLLATE nocase;
--#
CREATE TABLE collate2t1(
      a COLLATE BINARY, 
      b COLLATE NOCASE, 
      c COLLATE BACKWARDS
    );
--#
INSERT INTO collate2t1 VALUES( NULL, NULL, NULL );
--#
INSERT INTO collate2t1 VALUES( 'aa', 'aa', 'aa' );
--#
INSERT INTO collate2t1 VALUES( 'ab', 'ab', 'ab' );
--#
INSERT INTO collate2t1 VALUES( 'ba', 'ba', 'ba' );
--#
INSERT INTO collate2t1 VALUES( 'bb', 'bb', 'bb' );
--#
INSERT INTO collate2t1 VALUES( 'aA', 'aA', 'aA' );
--#
INSERT INTO collate2t1 VALUES( 'aB', 'aB', 'aB' );
--#
INSERT INTO collate2t1 VALUES( 'bA', 'bA', 'bA' );
--#
INSERT INTO collate2t1 VALUES( 'bB', 'bB', 'bB' );
--#
INSERT INTO collate2t1 VALUES( 'Aa', 'Aa', 'Aa' );
--#
INSERT INTO collate2t1 VALUES( 'Ab', 'Ab', 'Ab' );
--#
INSERT INTO collate2t1 VALUES( 'Ba', 'Ba', 'Ba' );
--#
INSERT INTO collate2t1 VALUES( 'Bb', 'Bb', 'Bb' );
--#
INSERT INTO collate2t1 VALUES( 'AA', 'AA', 'AA' );
--#
INSERT INTO collate2t1 VALUES( 'AB', 'AB', 'AB' );
--#
INSERT INTO collate2t1 VALUES( 'BA', 'BA', 'BA' );
--#
INSERT INTO collate2t1 VALUES( 'BB', 'BB', 'BB' );
--#
CREATE INDEX collate2t1_i1 ON collate2t1(a);
--#
CREATE INDEX collate2t1_i2 ON collate2t1(b);
--#
CREATE INDEX collate2t1_i3 ON collate2t1(c);
--#
SELECT a FROM collate2t1 WHERE a > 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE a COLLATE binary > 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE b COLLATE binary > 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE c COLLATE binary > 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE b > 'aa' ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE a COLLATE nocase > 'aa'
     ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE b COLLATE nocase > 'aa'
     ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE c COLLATE nocase > 'aa'
     ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE b > 'aa' ORDER BY +b;
--#
SELECT b FROM collate2t1 WHERE a COLLATE nocase > 'aa' ORDER BY +b;
--#
SELECT b FROM collate2t1 WHERE b COLLATE nocase > 'aa' ORDER BY +b;
--#
SELECT b FROM collate2t1 WHERE c COLLATE nocase > 'aa' ORDER BY +b;
--#
SELECT c FROM collate2t1 WHERE c > 'aa' ORDER BY 1;
--#
SELECT c FROM collate2t1 WHERE a COLLATE backwards > 'aa'
    ORDER BY 1;
--#
SELECT c FROM collate2t1 WHERE b COLLATE backwards > 'aa'
    ORDER BY 1;
--#
SELECT c FROM collate2t1 WHERE c COLLATE backwards > 'aa'
    ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE a < 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE b < 'aa' ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE b < 'aa' ORDER BY +b;
--#
SELECT c FROM collate2t1 WHERE c < 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE a = 'aa';
--#
SELECT b FROM collate2t1 WHERE b = 'aa' ORDER BY oid;
--#
SELECT c FROM collate2t1 WHERE c = 'aa';
--#
SELECT a FROM collate2t1 WHERE a >= 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE b >= 'aa' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE c >= 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE a <= 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE b <= 'aa' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE c <= 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE a BETWEEN 'Aa' AND 'Bb' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE b BETWEEN 'Aa' AND 'Bb' ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE b BETWEEN 'Aa' AND 'Bb' ORDER BY +b;
--#
SELECT c FROM collate2t1 WHERE c BETWEEN 'Aa' AND 'Bb' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE 
      CASE a WHEN 'aa' THEN 1 ELSE 0 END
        ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE 
      CASE b WHEN 'aa' THEN 1 ELSE 0 END
        ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE 
      CASE c WHEN 'aa' THEN 1 ELSE 0 END
        ORDER BY 1, oid;
--#
SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb') ORDER BY 1, oid;
--#
SELECT b FROM collate2t1 WHERE b IN ('aa', 'bb') ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE c IN ('aa', 'bb') ORDER BY 1, oid;
--#
SELECT a FROM collate2t1 
        WHERE a IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb'));
--#
SELECT b FROM collate2t1 
        WHERE b IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb'));
--#
SELECT c FROM collate2t1 
        WHERE c IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb'));
--#
SELECT a FROM collate2t1 WHERE NOT a > 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE NOT b > 'aa' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE NOT c > 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE NOT a < 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE NOT b < 'aa' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE NOT c < 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE NOT a = 'aa';
--#
SELECT b FROM collate2t1 WHERE NOT b = 'aa';
--#
SELECT c FROM collate2t1 WHERE NOT c = 'aa';
--#
SELECT a FROM collate2t1 WHERE NOT a >= 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE NOT b >= 'aa' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE NOT c >= 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE NOT a <= 'aa' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE NOT b <= 'aa' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE NOT c <= 'aa' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE a NOT BETWEEN 'Aa' AND 'Bb' ORDER BY 1;
--#
SELECT b FROM collate2t1 WHERE b NOT BETWEEN 'Aa' AND 'Bb' ORDER BY 1, oid;
--#
SELECT c FROM collate2t1 WHERE c NOT BETWEEN 'Aa' AND 'Bb' ORDER BY 1;
--#
SELECT a FROM collate2t1 WHERE NOT CASE a WHEN 'aa' THEN 1 ELSE 0 END;
--#
SELECT b FROM collate2t1 WHERE NOT CASE b WHEN 'aa' THEN 1 ELSE 0 END;
--#
SELECT c FROM collate2t1 WHERE NOT CASE c WHEN 'aa' THEN 1 ELSE 0 END;
--#
SELECT a FROM collate2t1 WHERE NOT a IN ('aa', 'bb');
--#
SELECT b FROM collate2t1 WHERE NOT b IN ('aa', 'bb');
--#
SELECT c FROM collate2t1 WHERE NOT c IN ('aa', 'bb');
--#
SELECT a FROM collate2t1 
        WHERE NOT a IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb'));
--#
SELECT b FROM collate2t1 
        WHERE NOT b IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb'));
--#
SELECT c FROM collate2t1 
        WHERE NOT c IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb'));
--#
SELECT a > 'aa' FROM collate2t1;
--#
SELECT b > 'aa' FROM collate2t1;
--#
SELECT c > 'aa' FROM collate2t1;
--#
SELECT a < 'aa' FROM collate2t1;
--#
SELECT b < 'aa' FROM collate2t1;
--#
SELECT c < 'aa' FROM collate2t1;
--#
SELECT a = 'aa' FROM collate2t1;
--#
SELECT b = 'aa' FROM collate2t1;
--#
SELECT c = 'aa' FROM collate2t1;
--#
SELECT a <= 'aa' FROM collate2t1;
--#
SELECT b <= 'aa' FROM collate2t1;
--#
SELECT c <= 'aa' FROM collate2t1;
--#
SELECT a >= 'aa' FROM collate2t1;
--#
SELECT b >= 'aa' FROM collate2t1;
--#
SELECT c >= 'aa' FROM collate2t1;
--#
SELECT a BETWEEN 'Aa' AND 'Bb' FROM collate2t1;
--#
SELECT b BETWEEN 'Aa' AND 'Bb' FROM collate2t1;
--#
SELECT c BETWEEN 'Aa' AND 'Bb' FROM collate2t1;
--#
SELECT CASE a WHEN 'aa' THEN 1 ELSE 0 END FROM collate2t1;
--#
SELECT CASE b WHEN 'aa' THEN 1 ELSE 0 END FROM collate2t1;
--#
SELECT CASE c WHEN 'aa' THEN 1 ELSE 0 END FROM collate2t1;
--#
SELECT a IN ('aa', 'bb') FROM collate2t1;
--#
SELECT b IN ('aa', 'bb') FROM collate2t1;
--#
SELECT c IN ('aa', 'bb') FROM collate2t1;
--#
SELECT a IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb')) 
        FROM collate2t1;
--#
SELECT b IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb')) 
        FROM collate2t1;
--#
SELECT c IN (SELECT a FROM collate2t1 WHERE a IN ('aa', 'bb')) 
        FROM collate2t1;
--#
CREATE TABLE collate2t2(b COLLATE binary);
--#
CREATE TABLE collate2t3(b text);
--#
INSERT INTO collate2t2 VALUES('aa');
--#
INSERT INTO collate2t3 VALUES('aa');
--#
SELECT collate2t1.a FROM collate2t1, collate2t2 
      WHERE collate2t1.b = collate2t2.b;
--#
SELECT collate2t1.a FROM collate2t1, collate2t2 
      WHERE collate2t2.b = collate2t1.b;
--#
SELECT collate2t1.a FROM collate2t1, collate2t3 
      WHERE collate2t1.b = collate2t3.b||''
      ORDER BY +collate2t1.a DESC;
--#
SELECT collate2t1.a FROM collate2t1, collate2t3 
      WHERE collate2t3.b||'' = collate2t1.b
      ORDER BY +collate2t1.a DESC;
--#
DROP TABLE collate2t3;
--#
SELECT collate2t1.b FROM collate2t1 JOIN collate2t2 USING (b);
--#
SELECT collate2t1.b FROM collate2t2 JOIN collate2t1 USING (b);
--#
SELECT collate2t1.b FROM collate2t1 NATURAL JOIN collate2t2;
--#
SELECT collate2t1.b FROM collate2t2 NATURAL JOIN collate2t1;
--#
SELECT collate2t2.b FROM collate2t1 LEFT JOIN collate2t2 USING (b) order by collate2t1.oid;
--#
SELECT collate2t2.b FROM collate2t2 RIGHT JOIN collate2t1 ON collate2t1.b=collate2t2.b
     ORDER BY collate2t1.oid;
--#
SELECT collate2t2.b FROM collate2t1 LEFT JOIN collate2t2 ON collate2t2.b=collate2t1.b
     ORDER BY collate2t1.oid;
--#
SELECT collate2t1.b, collate2t2.b FROM collate2t2 LEFT OUTER JOIN collate2t1 USING (b);
--#
SELECT collate2t1.b, collate2t2.b
      FROM collate2t1 RIGHT JOIN collate2t2 ON collate2t2.b=collate2t1.b
--#
CREATE TABLE collate3t1(c1 UNIQUE);
--#
DROP TABLE collate3t1;
--#
CREATE TABLE t1(a COLLATE caseless);
--#
INSERT INTO t1 VALUES('Abc2');
--#
INSERT INTO t1 VALUES('abc1');
--#
INSERT INTO t1 VALUES('aBc3');
--#
SELECT * FROM t1 ORDER BY a
--#
CREATE INDEX i1 ON t1(a COLLATE caseless);
--#
SELECT * FROM t1 ORDER BY a COLLATE caseless;
--#
CREATE TABLE collate3t1(c1 COLLATE string_compare, c2);
--#
CREATE INDEX collate3t1_i1 ON collate3t1(c1);
--#
INSERT INTO collate3t1 VALUES('xxx', 'yyy');
--#
CREATE TABLE collate3t1(a, b);
--#
INSERT INTO collate3t1 VALUES('hello', NULL);
--#
CREATE INDEX collate3i1 ON collate3t1(a COLLATE user_defined);
--#
INSERT INTO collate3t1 VALUES('2', NULL);
--#
INSERT INTO collate3t1 VALUES('101', NULL);
--#
INSERT INTO collate3t1 VALUES('12', NULL);
--#
CREATE VIEW collate3v1 AS SELECT * FROM collate3t1 
        ORDER BY 1 COLLATE user_defined;
--#
SELECT * FROM collate3v1;
--#
CREATE TABLE collate3t1(a COLLATE unk);
--#
SELECT * FROM collate3t1 ORDER BY 1 collate garbage;
--#
SELECT DISTINCT c1 COLLATE garbage FROM collate3t1;
--#
CREATE TABLE collate3t2(c1 collate garbage);
--#
CREATE INDEX collate3i1 ON collate3t1(c1 COLLATE garbage);
--#
REINDEX
--#
SELECT * FROM t1 ORDER BY a COLLATE caseless
--#
SELECT * FROM collate3t1 ORDER BY 1 COLLATE string_compare;
--#
SELECT * FROM collate3t1 ORDER BY c1;
--#
SELECT * FROM collate3t1 WHERE c1 = 'xxx';
--#
CREATE TABLE collate3t2(c1 COLLATE string_compare);
--#
SELECT * FROM collate3t1;
--#
SELECT count(*) FROM collate3t1 GROUP BY c1;
--#
SELECT * FROM collate3t1 GROUP BY c1;
--#
SELECT DISTINCT c1 FROM collate3t1;
--#
SELECT c1 FROM collate3t1 UNION SELECT c1 FROM collate3t1;
--#
SELECT c1 FROM collate3t1 EXCEPT SELECT c1 FROM collate3t1;
--#
SELECT c1 FROM collate3t1 INTERSECT SELECT c1 FROM collate3t1;
--#
SELECT c1 FROM collate3t1 UNION ALL SELECT c1 FROM collate3t1;
--#
SELECT 10 UNION ALL SELECT 20 ORDER BY 1 COLLATE string_compare;
--#
SELECT 10 INTERSECT SELECT 20 ORDER BY 1 COLLATE string_compare;
--#
SELECT 10 EXCEPT SELECT 20 ORDER BY 1 COLLATE string_compare;
--#
SELECT 10 UNION SELECT 20 ORDER BY 1 COLLATE string_compare;
--#
SELECT c1 FROM collate3t1 UNION ALL SELECT c1 FROM collate3t1 ORDER BY 1;
--#
INSERT INTO collate3t1 VALUES('xxx', 0);
--#
UPDATE collate3t1 SET c1 = 'xxx';
--#
UPDATE collate3t1 SET c2 = 'xxx';
--#
DELETE FROM collate3t1 WHERE 1;
--#
DELETE FROM collate3t1;
--#
CREATE INDEX collate3t1_i2 ON collate3t1(c1);
--#
SELECT * FROM collate3t1 ORDER BY a COLLATE user_defined;
--#
CREATE TABLE collate3t1(a);
--#
INSERT INTO collate3t1 VALUES(10);
--#
SELECT a FROM collate3t1 ORDER BY 1 COLLATE unk;
--#
SELECT a FROM collate3t1 ORDER BY 1;
--#
select * from collate3t1
--#
CREATE TABLE collate4t1(a COLLATE NOCASE, b COLLATE TEXT);
--#
INSERT INTO collate4t1 VALUES( 'a', 'a' );
--#
INSERT INTO collate4t1 VALUES( 'b', 'b' );
--#
INSERT INTO collate4t1 VALUES( NULL, NULL );
--#
INSERT INTO collate4t1 VALUES( 'B', 'B' );
--#
INSERT INTO collate4t1 VALUES( 'A', 'A' );
--#
CREATE INDEX collate4i1 ON collate4t1(a);
--#
CREATE INDEX collate4i2 ON collate4t1(b);
--#
CREATE TABLE collate4t2(
      a PRIMARY KEY COLLATE NOCASE, 
      b UNIQUE COLLATE TEXT
    );
--#
INSERT INTO collate4t2 VALUES( 'a', 'a' );
--#
INSERT INTO collate4t2 VALUES( NULL, NULL );
--#
INSERT INTO collate4t2 VALUES( 'B', 'B' );
--#
CREATE TABLE collate4t3(
      b COLLATE TEXT,  
      a COLLATE NOCASE, 
      UNIQUE(a), PRIMARY KEY(b)
    );
--#
INSERT INTO collate4t3 VALUES( 'a', 'a' );
--#
INSERT INTO collate4t3 VALUES( NULL, NULL );
--#
INSERT INTO collate4t3 VALUES( 'B', 'B' );
--#
CREATE TABLE collate4t4(a COLLATE NOCASE, b COLLATE TEXT);
--#
INSERT INTO collate4t4 VALUES( 'a', 'a' );
--#
INSERT INTO collate4t4 VALUES( 'b', 'b' );
--#
INSERT INTO collate4t4 VALUES( NULL, NULL );
--#
INSERT INTO collate4t4 VALUES( 'B', 'B' );
--#
INSERT INTO collate4t4 VALUES( 'A', 'A' );
--#
CREATE INDEX collate4i3 ON collate4t4(a COLLATE TEXT);
--#
CREATE INDEX collate4i4 ON collate4t4(b COLLATE NOCASE);
--#
DROP TABLE collate4t1;
--#
DROP TABLE collate4t2;
--#
DROP TABLE collate4t3;
--#
DROP TABLE collate4t4;
--#
CREATE INDEX collate4i1 ON collate4t1(a, b);
--#
CREATE TABLE collate4t2(
      a COLLATE NOCASE, 
      b COLLATE TEXT, 
      PRIMARY KEY(a, b)
    );
--#
CREATE TABLE collate4t3(a COLLATE NOCASE, b COLLATE TEXT);
--#
INSERT INTO collate4t3 VALUES( 'b', 'b' );
--#
INSERT INTO collate4t3 VALUES( 'A', 'A' );
--#
CREATE INDEX collate4i2 ON collate4t3(a COLLATE TEXT, b COLLATE NOCASE);
--#
CREATE TABLE collate4t1(a COLLATE NOCASE);
--#
CREATE TABLE collate4t2(b COLLATE TEXT);
--#
INSERT INTO collate4t1 VALUES('a');
--#
INSERT INTO collate4t1 VALUES('A');
--#
INSERT INTO collate4t1 VALUES('b');
--#
INSERT INTO collate4t1 VALUES('B');
--#
INSERT INTO collate4t1 VALUES('c');
--#
INSERT INTO collate4t1 VALUES('C');
--#
INSERT INTO collate4t1 VALUES('d');
--#
INSERT INTO collate4t1 VALUES('D');
--#
INSERT INTO collate4t1 VALUES('e');
--#
INSERT INTO collate4t2 VALUES('A');
--#
INSERT INTO collate4t2 VALUES('Z');
--#
DROP INDEX collate4i1;
--#
CREATE INDEX collate4i1 ON collate4t1(a COLLATE TEXT);
--#
CREATE TABLE collate4t1(a COLLATE nocase, b COLLATE text, c);
--#
CREATE TABLE collate4t2(a COLLATE nocase, b COLLATE text, c COLLATE TEXT);
--#
INSERT INTO collate4t1 VALUES('0', '0', '0');
--#
INSERT INTO collate4t1 VALUES('0', '0', '1');
--#
INSERT INTO collate4t1 VALUES('0', '1', '0');
--#
INSERT INTO collate4t1 VALUES('0', '1', '1');
--#
INSERT INTO collate4t1 VALUES('1', '0', '0');
--#
INSERT INTO collate4t1 VALUES('1', '0', '1');
--#
INSERT INTO collate4t1 VALUES('1', '1', '0');
--#
INSERT INTO collate4t1 VALUES('1', '1', '1');
--#
insert into collate4t2 SELECT * FROM collate4t1;
--#
CREATE INDEX collate4i1 ON collate4t1(a, b, c);
--#
CREATE INDEX collate4i1 ON collate4t1(a, b, c COLLATE text);
--#
CREATE TABLE collate4t1(a PRIMARY KEY COLLATE NOCASE);
--#
SELECT * FROM collate4t1;
--#
CREATE TABLE collate4t1(a COLLATE NOCASE UNIQUE);
--#
CREATE TABLE collate4t1(a);
--#
CREATE UNIQUE INDEX collate4i1 ON collate4t1(a COLLATE NOCASE);
--#
CREATE TABLE collate4t1(a COLLATE TEXT);
--#
INSERT INTO collate4t1 VALUES('2');
--#
INSERT INTO collate4t1 VALUES('10');
--#
INSERT INTO collate4t1 VALUES('20');
--#
INSERT INTO collate4t1 VALUES('104');
--#
CREATE INDEX collate4i1 ON collate4t1(a COLLATE NUMERIC);
--#
CREATE TABLE collate4t1(a COLLATE TEXT, b COLLATE NUMERIC);
--#
INSERT INTO collate4t1 VALUES('11', '101');
--#
INSERT INTO collate4t1 VALUES('101', '11')
--#
SELECT max(a, b) FROM collate4t1;
--#
SELECT max(b, a) FROM collate4t1;
--#
SELECT max(a, '101') FROM collate4t1;
--#
SELECT max('101', a) FROM collate4t1;
--#
SELECT max(b, '101') FROM collate4t1;
--#
SELECT max('101', b) FROM collate4t1;
--#
CREATE TABLE collate4t1(a INTEGER PRIMARY KEY);
--#
INSERT INTO collate4t1 VALUES(101);
--#
INSERT INTO collate4t1 VALUES(10);
--#
INSERT INTO collate4t1 VALUES(15);
--#
INSERT INTO collate4t1 VALUES('abc');
--#
INSERT INTO collate4t1 VALUES('ABC');
--#
INSERT INTO collate4t1 SELECT upper(a) FROM collate4t1;
--#
INSERT INTO collate4t1 VALUES(1);
--#
UPDATE collate4t1 SET a = 'abc';
--#
CREATE TABLE t1(a, b COLLATE nocase);
--#
INSERT INTO t2 VALUES(1, 'bbb');
--#
SELECT * FROM (
      SELECT a, b FROM t1 UNION ALL SELECT c, d FROM t2
  ) WHERE b='BbB';
--#
CREATE TABLE t1(a,b,c COLLATE NOCASE);
--#
INSERT INTO t1 VALUES(NULL,'C','c');
--#
CREATE VIEW v2 AS
    SELECT a,b,c FROM t1 INTERSECT SELECT a,b,b FROM t1
    WHERE 'eT"3qRkL+oJMJjQ9z0'>=b
    ORDER BY a,b,c;
--#
SELECT * FROM v2 WHERE c='c';
--#
CREATE TABLE collate5t1(a COLLATE nocase, b COLLATE text);
--#
INSERT INTO collate5t1 VALUES('a', 'apple');
--#
INSERT INTO collate5t1 VALUES('A', 'Apple');
--#
INSERT INTO collate5t1 VALUES('b', 'banana');
--#
INSERT INTO collate5t1 VALUES('B', 'banana');
--#
INSERT INTO collate5t1 VALUES('n', NULL);
--#
INSERT INTO collate5t1 VALUES('N', NULL);
--#
SELECT DISTINCT a FROM collate5t1;
--#
SELECT DISTINCT b FROM collate5t1;
--#
SELECT DISTINCT a, b FROM collate5t1;
--#
CREATE TABLE tkt3376(a COLLATE nocase PRIMARY KEY);
--#
INSERT INTO tkt3376 VALUES('abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz');
--#
INSERT INTO tkt3376 VALUES('ABXYZ012234567890123456789ABXYZ012234567890123456789ABXYZ012234567890123456789ABXYZ012234567890123456789ABXYZ012234567890123456789ABXYZ012234567890123456789ABXYZ012234567890123456789');
--#
SELECT DISTINCT a FROM tkt3376;
--#
CREATE TABLE collate5t2(a COLLATE text, b COLLATE nocase);
--#
INSERT INTO collate5t2 VALUES('a', 'apple');
--#
INSERT INTO collate5t2 VALUES('A', 'apple');
--#
INSERT INTO collate5t2 VALUES('b', 'banana');
--#
INSERT INTO collate5t2 VALUES('B', 'Banana');
--#
SELECT a FROM collate5t1 UNION select a FROM collate5t2;
--#
SELECT a FROM collate5t2 UNION select a FROM collate5t1;
--#
SELECT a, b FROM collate5t1 UNION select a, b FROM collate5t2;
--#
SELECT a, b FROM collate5t2 UNION select a, b FROM collate5t1;
--#
SELECT a FROM collate5t1 EXCEPT select a FROM collate5t2;
--#
SELECT a FROM collate5t2 EXCEPT select a FROM collate5t1 WHERE a != 'a';
--#
SELECT a, b FROM collate5t1 EXCEPT select a, b FROM collate5t2;
--#
SELECT a, b FROM collate5t2 EXCEPT select a, b FROM collate5t1 
      where a != 'a';
--#
SELECT a FROM collate5t1 INTERSECT select a FROM collate5t2;
--#
SELECT a FROM collate5t2 INTERSECT select a FROM collate5t1 WHERE a != 'a';
--#
SELECT a, b FROM collate5t1 INTERSECT select a, b FROM collate5t2;
--#
SELECT a, b FROM collate5t2 INTERSECT select a, b FROM collate5t1;
--#
CREATE TABLE collate5t3(a, b);
--#
SELECT * FROM collate5t3 UNION SELECT * FROM collate5t3;
--#
DROP TABLE collate5t3;
--#
SELECT a FROM collate5t1 UNION ALL SELECT a FROM collate5t2 ORDER BY 1;
--#
SELECT a FROM collate5t2 UNION ALL SELECT a FROM collate5t1 ORDER BY 1;
--#
SELECT a FROM collate5t1 UNION ALL SELECT a FROM collate5t2 
      ORDER BY 1 COLLATE TEXT;
--#
CREATE TABLE collate5t_cn(a COLLATE NUMERIC);
--#
CREATE TABLE collate5t_ct(a COLLATE TEXT);
--#
INSERT INTO collate5t_cn VALUES('1');
--#
INSERT INTO collate5t_cn VALUES('11');
--#
INSERT INTO collate5t_cn VALUES('101');
--#
INSERT INTO collate5t_ct SELECT * FROM collate5t_cn;
--#
SELECT a FROM collate5t_cn INTERSECT SELECT a FROM collate5t_ct ORDER BY 1;
--#
SELECT a FROM collate5t_ct INTERSECT SELECT a FROM collate5t_cn ORDER BY 1;
--#
DROP TABLE collate5t_cn;
--#
DROP TABLE collate5t_ct;
--#
DROP TABLE collate5t1;
--#
DROP TABLE collate5t2;
--#
CREATE TABLE collate5t1(a COLLATE NOCASE, b COLLATE NUMERIC);
--#
INSERT INTO collate5t1 VALUES('a', '1');
--#
INSERT INTO collate5t1 VALUES('A', '1.0');
--#
INSERT INTO collate5t1 VALUES('b', '2');
--#
INSERT INTO collate5t1 VALUES('B', '3');
--#
SELECT a, count(*) FROM collate5t1 GROUP BY a;
--#
SELECT a, b, count(*) FROM collate5t1 GROUP BY a, b ORDER BY a, b;
--#
PRAGMA encoding=UTF16le;
--#
INSERT INTO tkt3376 VALUES('abc');
--#
INSERT INTO tkt3376 VALUES('ABX');
--#
CREATE TABLE collate6log(a, b);
--#
CREATE TABLE collate6tab(a COLLATE NOCASE, b COLLATE BINARY);
--#
CREATE TRIGGER collate6trig BEFORE INSERT ON collate6tab 
      WHEN new.a = 'a' BEGIN
        INSERT INTO collate6log VALUES(new.a, new.b);
    END;
--#
INSERT INTO collate6tab VALUES('a', 'b');
--#
SELECT * FROM collate6log;
--#
INSERT INTO collate6tab VALUES('A', 'B');
--#
DROP TRIGGER collate6trig;
--#
DELETE FROM collate6log;
--#
CREATE TRIGGER collate6trig BEFORE INSERT ON collate6tab BEGIN
      INSERT INTO collate6log VALUES(new.a='a', new.b='b');
    END;
--#
DROP TABLE collate6tab;
--#
CREATE TABLE abc(a COLLATE binary, b, c);
--#
CREATE TABLE def(a, b, c);
--#
CREATE TRIGGER abc_t1 AFTER INSERT ON abc BEGIN
      INSERT INTO def SELECT * FROM abc WHERE a < new.a COLLATE nocase;
    END
--#
INSERT INTO abc VALUES('One', 'Two', 'Three');
--#
INSERT INTO abc VALUES('one', 'two', 'three');
--#
SELECT * FROM def;
--#
UPDATE abc SET a = 'four' WHERE a = 'one';
--#
CREATE TRIGGER abc_t2 AFTER UPDATE ON abc BEGIN
      INSERT INTO def SELECT * FROM abc WHERE a < new.a COLLATE nocase;
    END;
--#
SELECT 1 FROM sqlite_master WHERE name COLLATE nocase = 'hello';
--#
SELECT 1 FROM sqlite_master WHERE 'hello' = name COLLATE nocase;
--#
PRAGMA encoding='utf-16';
--#
CREATE TABLE abc16(a COLLATE CASELESS, b, c);
--#
SELECT * FROM abc16 WHERE a < 'abc';
--#
CREATE TABLE abc(a COLLATE CASELESS, b, c);
--#
SELECT 'abc'==('ABC'||'') COLLATE nocase;
--#
SELECT 'abc'==('ABC'||'' COLLATE nocase);
--#
SELECT 'abc'==('ABC'||('' COLLATE nocase));
--#
SELECT 'abc'==('ABC'||upper('' COLLATE nocase));
--#
SELECT 'abc'==('ABC'||max('' COLLATE nocase,'' COLLATE binary));
--#
SELECT 'abc'==('ABC'||max('' COLLATE binary,'' COLLATE nocase));
--#
SELECT 'abc'==('ABC'||CASE WHEN 1-1=2 THEN '' COLLATE nocase
                                        ELSE '' COLLATE binary END);
--#
SELECT 'abc'==('ABC'||CASE WHEN 1+1=2 THEN '' COLLATE nocase
                                        ELSE '' COLLATE binary END);
--#
SELECT 'abc'==('ABC'||CASE WHEN 1=2 THEN '' COLLATE binary
                                      ELSE '' COLLATE nocase END);
--#
CREATE TABLE t1(a TEXT COLLATE nocase);
--#
INSERT INTO t1 VALUES('BBB');
--#
INSERT INTO t1 VALUES('ccc');
--#
INSERT INTO t1 VALUES('DDD');
--#
SELECT a FROM t1 ORDER BY a;
--#
SELECT rowid FROM t1 WHERE a<'ccc' ORDER BY 1
--#
SELECT rowid FROM t1 WHERE a<'ccc' COLLATE binary ORDER BY 1
--#
SELECT rowid FROM t1 WHERE +a<'ccc' ORDER BY 1
--#
SELECT a FROM t1 ORDER BY +a
--#
SELECT a AS x FROM t1 ORDER BY "x";
--#
SELECT a AS x FROM t1 WHERE x<'ccc' ORDER BY 1
--#
SELECT a AS x FROM t1 WHERE x<'ccc' COLLATE binary ORDER BY [x]
--#
SELECT a AS x FROM t1 WHERE +x<'ccc' ORDER BY 1
--#
SELECT a AS x FROM t1 ORDER BY +x
--#
INSERT INTO t2 VALUES('abc');
--#
INSERT INTO t2 VALUES('ABC');
--#
SELECT a AS x FROM t2 WHERE x='abc';
--#
SELECT a AS x FROM t2 WHERE x='abc' COLLATE nocase;
--#
SELECT a AS x FROM t2 WHERE (x COLLATE nocase)='abc';
--#
SELECT a COLLATE nocase AS x FROM t2 WHERE x='abc';
--#
SELECT a COLLATE nocase AS x FROM t2 WHERE (x COLLATE binary)='abc';
--#
SELECT a COLLATE nocase AS x FROM t2 WHERE x='abc' COLLATE binary;
--#
SELECT * FROM t2 WHERE (a COLLATE nocase)='abc' COLLATE binary;
--#
SELECT a COLLATE nocase AS x FROM t2 WHERE 'abc'=x COLLATE binary;
--#
CREATE TABLE xy(x COLLATE "reverse sort", y COLLATE binary);
--#
INSERT INTO xy VALUES('one', 'one');
--#
INSERT INTO xy VALUES('two', 'two');
--#
INSERT INTO xy VALUES('three', 'three');
--#
SELECT x FROM xy ORDER BY x
--#
SELECT y FROM xy ORDER BY y
--#
CREATE INDEX xy_i ON xy(x)
--#
SELECT x, x < 'seven' FROM xy ORDER BY x
--#
SELECT y, y < 'seven' FROM xy ORDER BY x
--#
SELECT y, y COLLATE "reverse sort" < 'seven' FROM xy ORDER BY x
--#
SELECT y FROM xy ORDER BY y COLLATE "reverse sort"
--#
SELECT y COLLATE "reverse sort" AS aaa FROM xy ORDER BY aaa
--#
CREATE INDEX xy_i2 ON xy(y COLLATE "reverse sort");
--#
REINDEX "reverse sort"
--#
CREATE TABLE t1(
      a INTEGER PRIMARY KEY,
      b TEXT COLLATE BINARY,
      c TEXT COLLATE RTRIM
    );
--#
INSERT INTO t1 VALUES(1, 'abcde','abcde');
--#
INSERT INTO t1 VALUES(2, 'xyzzy ','xyzzy ');
--#
INSERT INTO t1 VALUES(3, 'xyzzy  ','xyzzy  ');
--#
INSERT INTO t1 VALUES(4, 'xyzzy   ','xyzzy   ');
--#
INSERT INTO t1 VALUES(5, '   ', '   ');
--#
INSERT INTO t1 VALUES(6, '', '');
--#
SELECT a FROM t1 WHERE b='abcde     '
--#
SELECT a FROM t1 WHERE c='abcde     '
--#
SELECT a FROM t1 WHERE b='xyzzy'
--#
SELECT a FROM t1 WHERE c='xyzzy'
--#
SELECT a FROM t1 WHERE c='xyzzy '
--#
SELECT 'abc123'='abc123                         ' COLLATE RTRIM;
--#
SELECT 'abc123                         '='abc123' COLLATE RTRIM;
--#
SELECT '  '='' COLLATE RTRIM, '  '='' COLLATE BINARY, '  '=''
--#
SELECT ''='  ' COLLATE RTRIM, ''='  ' COLLATE BINARY, ''='  '
--#
SELECT '  '='      ' COLLATE RTRIM, '  '='        '
--#
SELECT ''<>'  ' COLLATE RTRIM, ''<>'  ' COLLATE BINARY, ''<>'  '
--#
SELECT a FROM t1 WHERE c='xyzz'
--#
SELECT a FROM t1 WHERE c='xyzzyy   '
--#
SELECT a FROM t1 WHERE c='xyzz   '
--#
SELECT a FROM t1 WHERE c='abcd   '
--#
SELECT a FROM t1 WHERE c='abcd'
--#
SELECT a FROM t1 WHERE c='abc'
--#
SELECT a FROM t1 WHERE c='abcdef    '
--#
SELECT a FROM t1 WHERE c=''
--#
SELECT a FROM t1 WHERE c=' '
--#
CREATE INDEX i1b ON t1(b);
--#
CREATE INDEX i1c ON t1(c);
--#
REINDEX;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY);
--#
CREATE TABLE t2(b INTEGER PRIMARY KEY, x1 INT COLLATE NOCASE);
--#
CREATE TABLE t3(x2 INT);
--#
SELECT * FROM t3, t2, t1 WHERE x2=b AND x1=a AND a=1;
--#
INSERT INTO t1(a) VALUES(1),(2),(3);
--#
INSERT INTO t2(b,x1) VALUES(11,1),(22,2),(33,3);
--#
INSERT INTO t3(x2) VALUES(11),(22),(33);
--#
SELECT *,'|' FROM t3, t2, t1 WHERE x2=b AND x1=a AND a=1;
--#
SELECT *,'|' FROM t3, t1, t2 WHERE x2=b AND x1=a AND a=1;
--#
SELECT *,'|' FROM t2, t3, t1 WHERE x2=b AND x1=a AND a=1;
--#
SELECT *,'|' FROM t2, t1, t3 WHERE x2=b AND x1=a AND a=1;
--#
SELECT *,'|' FROM t1, t2, t3 WHERE x2=b AND x1=a AND a=1;
--#
SELECT *,'|' FROM t3, t2, t1 WHERE b=x2 AND a=x1 AND 1=a;
--#
SELECT *,'|' FROM t3, t1, t2 WHERE b=x2 AND a=x1 AND 1=a;
--#
SELECT *,'|' FROM t2, t3, t1 WHERE b=x2 AND a=x1 AND 1=a;
--#
SELECT *,'|' FROM t2, t1, t3 WHERE b=x2 AND a=x1 AND 1=a;
--#
SELECT *,'|' FROM t1, t2, t3 WHERE b=x2 AND a=x1 AND 1=a;
--#
CREATE TABLE t4(a COLLATE binary);
--#
CREATE INDEX i4 ON t4(a);
--#
INSERT INTO t4 VALUES('one'), ('two'), ('three');
--#
CREATE TABLE abc2(a PRIMARY KEY COLLATE NOCASE, b VARCHAR(32), c);
--#
CREATE TABLE abc3(a NOT NULL, b INTEGER PRIMARY KEY, c);
--#
CREATE TABLE abc5(w,x,y,z,PRIMARY KEY(x,z)) WITHOUT ROWID;
--#
CREATE TABLE abc6(rowid TEXT COLLATE rtrim, oid REAL, _rowid_ BLOB);
--#
CREATE TABLE abc4(a, b INTEGER PRIMARY KEY AUTOINCREMENT, c);
--#
CREATE VIEW v1 AS SELECT * FROM abc2;
--#
CREATE TABLE t1(aaa INT);
--#
INSERT INTO t1(aaa) VALUES(123);
--#
CREATE TABLE t2 AS SELECT BBb FROM (SELECT aaa AS Bbb FROM t1);
--#
SELECT name FROM pragma_table_info('t2');
--#
CREATE TABLE t1("with space" TEXT);
--#
CREATE TABLE t2 AS SELECT "with space" FROM t1;
--#
PRAGMA table_info(t2);
--#
CREATE TABLE t3 AS SELECT "with space" FROM t1 GROUP BY 1;
--#
PRAGMA table_info(t3);
--#
CREATE TABLE t4 AS SELECT #0;
--#
CREATE TABLE t5 AS SELECT RAISE(abort,a);
--#
PRAGMA short_column_names
--#
PRAGMA full_column_names
--#
CREATE TABLE tabc(a,b,c);
--#
INSERT INTO tabc VALUES(1,2,3);
--#
CREATE TABLE txyz(x,y,z);
--#
INSERT INTO txyz VALUES(4,5,6);
--#
CREATE TABLE tboth(a,b,c,x,y,z);
--#
INSERT INTO tboth VALUES(11,12,13,14,15,16);
--#
CREATE VIEW v1 AS SELECT tabC.a, txyZ.x, * 
      FROM tabc, txyz ORDER BY 1 LIMIT 1;
--#
CREATE VIEW v2 AS SELECT tabC.a, txyZ.x, tboTh.a, tbotH.x, *
      FROM tabc, txyz, tboth ORDER BY 1 LIMIT 1;
--#
PRAGMA short_column_names=OFF;
--#
PRAGMA full_column_names=OFF;
--#
CREATE VIEW v3 AS SELECT tabC.a, txyZ.x, *
      FROM tabc, txyz ORDER BY 1 LIMIT 1;
--#
CREATE VIEW v4 AS SELECT tabC.a, txyZ.x, tboTh.a, tbotH.x, * 
      FROM tabc, txyz, tboth ORDER BY 1 LIMIT 1;
--#
PRAGMA full_column_names=ON;
--#
CREATE VIEW v5 AS SELECT tabC.a, txyZ.x, *
      FROM tabc, txyz ORDER BY 1 LIMIT 1;
--#
CREATE VIEW v6 AS SELECT tabC.a, txyZ.x, tboTh.a, tbotH.x, * 
      FROM tabc, txyz, tboth ORDER BY 1 LIMIT 1;
--#
SELECT x.* FROM sqlite_master X LIMIT 1;
--#
CREATE TABLE t6(a, ['a'], ["a"], "[a]", [`a`]);
--#
INSERT INTO t6 VALUES(1,2,3,4,5);
--#
CREATE TABLE t7(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO t7 VALUES(1,2);
--#
CREATE TABLE "t3893"("x");
--#
INSERT INTO t3893 VALUES(123);
--#
SELECT "y"."x" FROM (SELECT "x" FROM "t3893") AS "y";
--#
CREATE VIEW v1(x,y) AS SELECT a,b FROM t1;
--#
CREATE VIEW v2(x,y) AS SELECT a,b FROM t1 LIMIT 10;
--#
INSERT INTO t2 VALUES(3,4);
--#
CREATE VIEW v3 AS SELECT c AS a, d AS b FROM t2;
--#
CREATE TABLE t1(
    x PRIMARY KEY,
    UNIQUE(x,x),
    UNIQUE(x,x) ON CONFLICT REPLACE
  );
--#
INSERT INTO t1(x) VALUES(1);
--#
INSERT OR IGNORE INTO t1(a) VALUES(4),(5),(6);
--#
CREATE TABLE t1(x NOT NULL DEFAULT NULL);
--#
REPLACE INTO t1 DEFAULT VALUES;
--#
CREATE TABLE t1(a, b, c, UNIQUE(a,b));
--#
SELECT c FROM t1 ORDER BY c;
--#
SELECT x FROM t2
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, UNIQUE(a,b));
--#
CREATE TABLE t1(a, b, c INTEGER, PRIMARY KEY(c), UNIQUE(a,b));
--#
SELECT x FROM t2;
--#
INSERT INTO t2 VALUES(1,2,1);
--#
INSERT INTO t2 VALUES(2,3,2);
--#
INSERT INTO t2 VALUES(3,4,1);
--#
INSERT INTO t2 VALUES(4,5,4);
--#
SELECT c FROM t2 ORDER BY b;
--#
pragma temp_store=file
--#
SELECT a FROM t1 ORDER BY b
--#
SELECT x FROM t3
--#
CREATE TABLE t1(a unique, b);
--#
SELECT count(*), min(a), max(b) FROM t1;
--#
PRAGMA count_changes=on;
--#
UPDATE OR IGNORE t1 SET a=1000;
--#
SELECT b FROM t1 WHERE a=1000;
--#
UPDATE OR REPLACE t1 SET a=1001;
--#
SELECT b FROM t1 WHERE a=1001;
--#
INSERT OR IGNORE INTO t1 VALUES(2,3);
--#
INSERT OR IGNORE INTO t1 VALUES(2,4);
--#
INSERT OR REPLACE INTO t1 VALUES(2,4);
--#
INSERT OR IGNORE INTO t1 SELECT * FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT a+2,b+2 FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT a+3,b+3 FROM t1;
--#
PRAGMA count_changes=0;
--#
CREATE TABLE t2(
      a INTEGER UNIQUE ON CONFLICT IGNORE,
      b INTEGER UNIQUE ON CONFLICT FAIL,
      c INTEGER UNIQUE ON CONFLICT REPLACE,
      d INTEGER UNIQUE ON CONFLICT ABORT,
      e INTEGER UNIQUE ON CONFLICT ROLLBACK
    );
--#
-- Make sure the pager is in EXCLUSIVE state.
      CREATE TABLE def(d, e, f);
--#
INSERT INTO def VALUES
          ('xxxxxxxxxxxxxxx', 'yyyyyyyyyyyyyyyy', 'zzzzzzzzzzzzzzzz');
--#
INSERT INTO def SELECT * FROM def;
--#
DELETE FROM abc WHERE a = 4;
--#
-- Make sure the pager is in EXCLUSIVE state.
      UPDATE abc SET a=a+1;
--#
CREATE TABLE def(d, e, f);
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY, b text);
--#
INSERT INTO t5 VALUES(1,'one');
--#
INSERT INTO t5 VALUES(2,'two');
--#
UPDATE OR IGNORE t5 SET a=a+1 WHERE a=1;
--#
UPDATE OR REPLACE t5 SET a=a+1 WHERE a=1;
--#
CREATE TABLE t13(a CHECK(a!=2));
--#
REPLACE INTO t13 VALUES(1);
--#
REPLACE INTO t13 VALUES(3);
--#
SELECT * FROM t13;
--#
INSERT INTO t2 VALUES(1,1,1,1,1);
--#
INSERT INTO t2 VALUES(2,2,2,2,2);
--#
INSERT INTO t2 VALUES(1,3,3,3,3);
--#
UPDATE t2 SET a=a+1 WHERE a=1;
--#
INSERT INTO t2 VALUES(3,1,3,3,3);
--#
UPDATE t2 SET b=b+1 WHERE b=1;
--#
UPDATE t3 SET x=x+1;
--#
INSERT INTO t2 VALUES(3,3,3,1,3);
--#
UPDATE t2 SET d=d+1 WHERE d=1;
--#
INSERT INTO t2 VALUES(3,3,3,3,1);
--#
UPDATE t2 SET e=e+1 WHERE e=1;
--#
INSERT INTO t2 VALUES(3,3,1,3,3);
--#
UPDATE t2 SET c=c-1 WHERE c=2;
--#
INSERT OR ROLLBACK INTO t1 VALUES(1,2);
--#
INSERT OR ROLLBACK INTO t1 VALUES(1,3);
--#
CREATE UNIQUE INDEX t4x ON t4(x);
--#
INSERT OR ROLLBACK INTO t4 VALUES(1);
--#
INSERT INTO abc SELECT 10, 20, 30 FROM def;
--#
UPDATE t5 SET a=a+1 WHERE a=1;
--#
CREATE TABLE t5b(x);
--#
INSERT INTO t5b(rowid, x) VALUES(1,10),(2,11);
--#
UPDATE t5b SET rowid=rowid+1 WHERE x=10;
--#
REPLACE INTO t13 VALUES(2);
--#
CREATE TABLE t1(
    x TEXT PRIMARY KEY NOT NULL, 
    y TEXT NOT NULL,
    z INTEGER
  );
--#
INSERT INTO t1 VALUES('alpha','beta',1);
--#
CREATE UNIQUE INDEX t1xy ON t1(x,y);
--#
REPLACE INTO t1(x,y,z) VALUES('alpha','gamma',1);
--#
SELECT x,y FROM t1 INDEXED BY t1xy;
--#
SELECT x,y,z FROM t1 NOT INDEXED;
--#
CREATE TABLE t1(
    x TEXT PRIMARY KEY NOT NULL, 
    y TEXT NOT NULL,
    z INTEGER
  ) WITHOUT ROWID;
--#
CREATE TABLE t1(a, b, c, PRIMARY KEY(a,b)) WITHOUT rowid;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, UNIQUE(a,b)) WITHOUT rowid;
--#
CREATE TABLE t1(a, b, c INTEGER, PRIMARY KEY(c), UNIQUE(a,b)) WITHOUT rowid;
--#
CREATE TABLE t1(a PRIMARY KEY, b) without rowid;
--#
CREATE TABLE t2(
      a INTEGER PRIMARY KEY ON CONFLICT IGNORE,
      b INTEGER UNIQUE ON CONFLICT FAIL,
      c INTEGER UNIQUE ON CONFLICT REPLACE,
      d INTEGER UNIQUE ON CONFLICT ABORT,
      e INTEGER UNIQUE ON CONFLICT ROLLBACK
    ) WITHOUT rowid;
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY, b text) WITHOUT rowid;
--#
CREATE TABLE t13(a PRIMARY KEY CHECK(a!=2)) WITHOUT rowid;
--#
CREATE TABLE t1(
    a INTEGER PRIMARY KEY ON CONFLICT REPLACE, 
    b UNIQUE ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL
  );
--#
INSERT INTO t1(a,b,c) VALUES(1,2,3), (2,3,4);
--#
SELECT a,b,c FROM t1 ORDER BY a;
--#
INSERT INTO t1(a,b,c) VALUES(3,2,5);
--#
CREATE TABLE t1(
    a INT PRIMARY KEY ON CONFLICT REPLACE, 
    b UNIQUE ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL
  );
--#
CREATE TABLE t1(
    a INT PRIMARY KEY ON CONFLICT REPLACE, 
    b UNIQUE ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL
  ) WITHOUT ROWID;
--#
CREATE TABLE t1(
    b UNIQUE ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL,
    a INT PRIMARY KEY ON CONFLICT REPLACE
  ) WITHOUT ROWID;
--#
CREATE TABLE t1(
    b UNIQUE ON CONFLICT IGNORE,
    a INT PRIMARY KEY ON CONFLICT REPLACE,
    c UNIQUE ON CONFLICT FAIL
  );
--#
CREATE TABLE t1(
    c UNIQUE ON CONFLICT FAIL,
    a INT PRIMARY KEY ON CONFLICT REPLACE,
    b UNIQUE ON CONFLICT IGNORE
  );
--#
CREATE TABLE t1(
    a UNIQUE ON CONFLICT REPLACE, 
    b INTEGER PRIMARY KEY ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL
  );
--#
CREATE TABLE t1(
    a UNIQUE ON CONFLICT REPLACE, 
    b INT PRIMARY KEY ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL
  );
--#
CREATE TABLE t1(
    a UNIQUE ON CONFLICT REPLACE, 
    b INT PRIMARY KEY ON CONFLICT IGNORE,
    c UNIQUE ON CONFLICT FAIL
  ) WITHOUT ROWID;
--#
CREATE TABLE t1(
    a UNIQUE ON CONFLICT REPLACE, 
    b UNIQUE ON CONFLICT IGNORE,
    c INTEGER PRIMARY KEY ON CONFLICT FAIL
  );
--#
CREATE TABLE t1(
    a UNIQUE ON CONFLICT REPLACE, 
    b UNIQUE ON CONFLICT IGNORE,
    c PRIMARY KEY ON CONFLICT FAIL
  ) WITHOUT ROWID;
--#
CREATE TABLE t2(a INTEGER PRIMARY KEY, b TEXT);
--#
INSERT INTO t2 VALUES(111, '111');
--#
REPLACE INTO t2 VALUES(NULL, '112'), (111, '111B');
--#
PRAGMA recursive_triggers = true;
--#
CREATE TABLE t0 (c0 UNIQUE, c1 UNIQUE);
--#
CREATE TRIGGER tr0 AFTER DELETE ON t0 BEGIN 
      DELETE FROM t0; 
    END;
--#
INSERT INTO t0 VALUES(1, NULL);
--#
INSERT INTO t0 VALUES(0, NULL);
--#
SELECT * FROM t0
--#
CREATE TABLE t2 (a PRIMARY KEY, b UNIQUE, c UNIQUE) WITHOUT ROWID;
--#
CREATE TRIGGER tr3 AFTER DELETE ON t2 BEGIN 
      DELETE FROM t2; 
    END;
--#
INSERT INTO t2 VALUES(1, 1, 1);
--#
INSERT INTO t2 VALUES(2, 2, 2);
--#
CREATE TABLE log(x);
--#
CREATE TRIGGER tb BEFORE UPDATE ON t1 BEGIN
      DELETE FROM t1;
    END;
--#
CREATE TRIGGER ta AFTER UPDATE ON t1 BEGIN
      INSERT INTO log VALUES('fired!');
    END;
--#
UPDATE t1 SET b=3;
--#
UPDATE OR REPLACE t0 SET c1 = 1;
--#
UPDATE OR REPLACE t2 SET c = 0;
--#
INSERT INTO t1(a,b,c) VALUES(4,5,6), (5,6,4);
--#
CREATE TABLE T1 (B INTEGER NOT NULL,
                     C INTEGER NOT NULL,
                     D INTEGER NOT NULL,
                     E INTEGER NOT NULL,
                     F INTEGER NOT NULL,
                     G INTEGER NOT NULL,
                     H INTEGER NOT NULL,
                     PRIMARY KEY (B, C, D));
--#
CREATE TABLE T2 (A INTEGER NOT NULL,
                     B INTEGER NOT NULL,
                     C INTEGER NOT NULL,
                     PRIMARY KEY (A, B, C));
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15527);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15560);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15561);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15563);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15564);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15566);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15567);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15569);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15612);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15613);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15638);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15681);
--#
INSERT INTO T2(A, B, C) VALUES(702118,16183,15682);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15527,6,0,5,5,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15560,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15561,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15563,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15564,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15566,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15567,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15569,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15612,6,0,5,5,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15613,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15638,6,0,5,2,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15681,6,0,5,5,0);
--#
INSERT INTO T1(B, C, D, E, F, G, H) VALUES(16183,15682,6,0,5,2,0);
--#
SELECT T2.A, T2.B, T1.D, T1.E, T1.F, T1.G, T1.H, MAX(T1.C), '^'
      FROM T1, T2
     WHERE T1.B = T2.B
       AND T1.C = T2.C
     GROUP BY T2.A, T2.B, T1.D, T1.E, T1.F, T1.G, T1.H
     ORDER BY +max(t1.c);
--#
SELECT T2.A, T2.B, T1.D, T1.E, T1.F, T1.G, T1.H, MAX(T1.C), '^'
     FROM T1, T2
    WHERE T1.B = T2.B
      AND T1.C = T2.C
    GROUP BY T2.A, T2.B, T1.F, T1.D, T1.E, T1.G, T1.H
    ORDER BY +max(t1.c);
--#
INSERT INTO t1 VALUES(randstr(100,100));
--#
INSERT INTO t1 VALUES(randstr(90,90));
--#
INSERT INTO t1 VALUES(randstr(80,80));
--#
INSERT INTO t1 SELECT x || randstr(5,5) FROM t1;
--#
INSERT INTO t1 SELECT x || randstr(6,6) FROM t1;
--#
INSERT INTO t1 SELECT x || randstr(7,7) FROM t1;
--#
INSERT INTO t1 SELECT x || randstr(8,8) FROM t1;
--#
INSERT INTO t1 VALUES(randstr(3000,3000));
--#
INSERT INTO t1 SELECT x || randstr(9,9) FROM t1;
--#
INSERT INTO t1 SELECT x || randstr(10,10) FROM t1;
--#
INSERT INTO t1 SELECT x || randstr(11,11) FROM t1;
--#
INSERT INTO t1 SELECT x || randstr(12,12) FROM t1;
--#
CREATE INDEX t1i1 ON t1(x);
--#
DELETE FROM t2 WHERE rowid%5!=0;
--#
SELECT rootpage FROM sqlite_master WHERE name = 't1i1'
--#
SELECT rootpage FROM sqlite_master WHERE name = 't1'
--#
PRAGMA schema_version
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT);
--#
PRAGMA page_size = 1024; CREATE TABLE t1(x);
--#
INSERT INTO t1 VALUES( randomblob(10) )
--#
DELETE FROM t1 WHERE rowid=1
--#
INSERT INTO t1 VALUES(X'000100020003000400050006000700080009000A');
--#
UPDATE t1 SET x = X'870400020003000400050006000700080009000A' 
      WHERE rowid = 10;
--#
PRAGMA secure_delete = on;
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO t1 VALUES(5, randomblob(1900));
--#
INSERT INTO t1 VALUES(5, randomblob(900));
--#
INSERT INTO t1 VALUES(6, randomblob(900));
--#
SELECT count(*) FROM sqlite_master
--#
SELECT count(*) FROM t1 WHERE x>'abcdef'
--#
CREATE TABLE t3 AS SELECT * FROM t1
--#
SELECT * FROM t1 WHERE oid = 10;
--#
SELECT * FROM t1 WHERE x = 'abcde';
--#
DELETE FROM t1 WHERE rowid = 3
--#
INSERT OR REPLACE INTO t1 VALUES(5, randomblob(1900))
--#
INSERT INTO t1 VALUES(4, randomblob(1900))
--#
INSERT INTO t1 VALUES(randomblob(3500));
--#
INSERT INTO t1 VALUES(randomblob(2500));
--#
PRAGMA auto_vacuum=0;
--#
PRAGMA freelist_count
--#
PRAGMA quick_check
--#
DELETE FROM t1 WHERE rowid < 30;
--#
PRAGMA auto_vacuum = full;
--#
SELECT x FROM t1
--#
SELECT substr(x,1,10) FROM t1
--#
PRAGMA page_size = 512;
--#
SELECT * FROM sqlite_schema;
--#
CREATE INDEX i1 ON t1(a,b);
--#
UPDATE sqlite_master SET name=NULL, sql=NULL WHERE name='i1';
--#
INSERT INTO t1(x) VALUES('varint32-01234567890123456789012345678901234567890123456789');
--#
SELECT substr(x,1,8) FROM t1
--#
INSERT INTO t1(x) VALUES(2);
--#
INSERT INTO t1(x) SELECT x+2 FROM t1;
--#
INSERT INTO t1(x) SELECT x+4 FROM t1;
--#
INSERT INTO t1(x) SELECT x+8 FROM t1;
--#
PRAGMA integrity_check(1)
--#
INSERT INTO t1(x) SELECT x+16 FROM t1;
--#
INSERT INTO t1(x) SELECT x+32 FROM t1;
--#
INSERT INTO t1(x) SELECT x+64 FROM t1;
--#
INSERT INTO t1(x) SELECT x+128 FROM t1;
--#
INSERT INTO t1(x) SELECT x+256 FROM t1;
--#
INSERT INTO t2 SELECT x, x*x FROM t1;
--#
PRAGMA auto_vacuum=NONE;
--#
CREATE INDEX i2 ON t2(b,a);
--#
DROP INDEX i2;
--#
INSERT INTO t1 VALUES(randomblob(200));
--#
INSERT INTO t1 SELECT randomblob(200) FROM t1;
--#
SELECT rootpage FROM sqlite_master
--#
SELECT rootpage FROM sqlite_master WHERE name = 't2'
--#
CREATE TABLE t1(x,y);
--#
INSERT INTO t1 VALUES(1,1);
--#
INSERT OR IGNORE INTO t1 SELECT x*2,y FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT x*3,y FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT x*5,y FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT x*7,y FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT x*11,y FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT x*13,y FROM t1;
--#
CREATE TABLE t2 AS SELECT x,2 as y FROM t1 WHERE rowid%5!=0;
--#
UPDATE t1 SET y=1
--#
UPDATE t2 SET y='abcdef-uvwxyz'
--#
BEGIN; UPDATE t2 SET y='abcdef-uvwxyz'; ROLLBACK;
--#
BEGIN; DELETE FROM t1 WHERE x>13; ROLLBACK;
--#
BEGIN; CREATE TABLE t3 AS SELECT x,3 as y FROM t2 WHERE rowid%5!=0; ROLLBACK;
--#
DELETE FROM t1 WHERE rowid = (SELECT max(rowid) FROM t1)
--#
SELECT count(*) FROM t1 WHERE x>13
--#
SELECT count(*) FROM t2 WHERE x<13
--#
BEGIN; UPDATE t1 SET y=1; ROLLBACK;
--#
BEGIN; DELETE FROM t2 WHERE x<13; ROLLBACK;
--#
DELETE FROM t1 WHERE a = 10;
--#
DELETE FROM t1 WHERE a = 20;
--#
DELETE FROM t1 WHERE a = 30;
--#
DELETE FROM t1 WHERE a = 40;
--#
SELECT * FROM t1 ORDER BY rowid
--#
INSERT OR IGNORE INTO t1 SELECT x*17,y FROM t1;
--#
INSERT OR IGNORE INTO t1 SELECT x*19,y FROM t1;
--#
CREATE TABLE t2 AS SELECT x,2 as y FROM t1 WHERE rowid%5!=0 ORDER BY rowid;
--#
CREATE TABLE t1(x);         /* root page = 2 */
--#
CREATE TABLE t2(x);         /* root page = 3 */
--#
CREATE TABLE t3(x);         /* root page = 4 */
--#
INSERT INTO t1 VALUES(str(1));
--#
INSERT INTO t1 SELECT str(rowid+1) FROM t1;
--#
INSERT INTO t1 SELECT str(rowid+2) FROM t1;
--#
INSERT INTO t1 SELECT str(rowid+4) FROM t1;
--#
INSERT INTO t1 SELECT str(rowid+8) FROM t1;
--#
INSERT INTO t1 SELECT str(rowid+16) FROM t1;
--#
INSERT INTO t1 SELECT str(rowid+32) FROM t1;
--#
INSERT INTO t1 SELECT str(rowid+64) FROM t1;
--#
PRAGMA page_size=512;
--#
INSERT INTO t1(rowid,a,b,c) VALUES(52,'abc','xyz','123');
--#
CREATE INDEX t1abc ON t1(a,b,c);
--#
SELECT c FROM t1 WHERE a>'abc';
--#
SELECT rowid FROM t1 WHERE a='abc' and b='xyz123456789XYZ';
--#
INSERT INTO t2 VALUES(randomblob(200));
--#
INSERT INTO t2 SELECT randomblob(200) FROM t2;
--#
CREATE TABLE t2(x PRIMARY KEY) WITHOUT ROWID;
--#
CREATE TABLE t2(c INTEGER PRAGMA KEY, d);
--#
INSERT INTO t2 VALUES(1, randomblob(1100));
--#
SELECT name, rootpage FROM sqlite_master
--#
PRAGMA secure_delete=1
--#
SELECT * FROM t1 WHERE a IN (1, 2)
--#
INSERT INTO t2 SELECT randomblob(100) FROM t2;
--#
DELETE FROM t2 WHERE c=1;
--#
INSERT INTO t1 VALUES('abcdefghijklmnop');
--#
WITH s(a, b) AS (
       SELECT 2, 'abcdefghij'
       UNION ALL
       SELECT a+2, b FROM s WHERe a < 40
     )
     INSERT INTO t1 SELECT * FROM s;
--#
PRAGMA page_size = 65536;
--#
PRAGMA autovacuum = 0;
--#
INSERT INTO t1 VALUES(-1, 'abcdefghij');
--#
INSERT INTO t1 VALUES(0, 'abcdefghij');
--#
INSERT INTO t1 VALUES(zeroblob(300));
--#
INSERT INTO t1 VALUES(zeroblob(600));
--#
CREATE TABLE t1(x PRIMARY KEY, y);
--#
INSERT INTO t1 VALUES('a', 'A');
--#
INSERT INTO t1 VALUES('b', 'A');
--#
INSERT INTO t1 VALUES('c', 'A');
--#
DELETE FROM sqlite_master WHERE name = 'sqlite_autoindex_t1_1';
--#
INSERT INTO t1 VALUES(9, 'klmnopqrst');
--#
CREATE TABLE r(x);
--#
INSERT INTO r VALUES('ABCDEFGHIJK');
--#
CREATE INDEX r1 ON r(x);
--#
INSERT INTO t1 VALUES(5, 'klmnopqrst')
--#
INSERT INTO t1 VALUES(7, 'klmnopqrst')
--#
PRAGMA auto_vacuum = 2;
--#
CREATE TABLE t100(x);
--#
DROP TABLE t100;
--#
DELETE FROM t1 WHERE rowid=2
--#
SELECT * FROM t1 WHERE a = 10
--#
SELECT * FROM r WHERE x >= 10.0
--#
SELECT * FROM r WHERE x >= 10
--#
DELETE FROM t1 WHERE a=0
--#
CREATE TABLE tx(x);
--#
UPDATE t1 SET x='d' AND y='D' WHERE rowid = 2
--#
WITH RECURSIVE c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<10)
    INSERT INTO t1(a,b) SELECT i, zeroblob(700) FROM c;
--#
PRAGMA secure_delete=ON; DROP TABLE t1;
--#
CREATE TABLE t1(a,b,PRIMARY KEY(a,b)) WITHOUT ROWID;
--#
WITH RECURSIVE c(i) AS (VALUES(1) UNION ALL SELECT i+1 FROM c WHERE i<100)
      INSERT INTO t1(a,b) SELECT i, zeroblob(200) FROM c;
--#
INSERT INTO t1 VALUES(randomblob(20));
--#
INSERT INTO t1 VALUES(randomblob(100));   -- make this into a free slot
--#
INSERT INTO t1 VALUES(randomblob(27));    -- this one will be corrupt
--#
INSERT INTO t1 VALUES(randomblob(800));
--#
DELETE FROM t1 WHERE rowid=2;  -- free the 100 byte slot
--#
INSERT INTO t1 VALUES(randomblob(20));    -- free this one
--#
INSERT INTO t1 VALUES(randomblob(20));    -- and this one
--#
INSERT INTO t1 VALUES(randomblob(20));    -- corrupt this one.
--#
DELETE FROM t1 WHERE rowid IN(2, 4);
--#
CREATE TABLE t3(a, b, c);
--#
CREATE TABLE t4(a, b, c);
--#
UPDATE sqlite_dbpage SET data = hex2blob('
   000: 53 51 4c 69 74 65 20 66 6f 72 6d 61 74 20 33 00 SQLite format 3.
   010: 04 00 01 01 20 40 20 20 00 00 3e d9 00 00 00 06 .... @  ..>.....
   020: 00 00 00 00 00 00 00 00 00 00 00 01 00 00 00 04 ................
   030: 0f 00 00 00 00 00 00 00 00 00 00 01 00 00 83 00 ................
   040: 00 00 00 00 00 00 00 00 00 00 00 00 00 38 00 00 .............8..
   050: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 3e d9 ..............>.
   060: 00 2d e6 07 0d 00 00 00 01 03 a0 00 03 e0 00 00 .-..............
   070: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   080: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   090: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   0a0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   0b0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   0c0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   0d0: 00 00 00 00 00 c1 00 00 00 00 00 00 00 00 00 00 ................
   0e0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   0f0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   100: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   110: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   120: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   130: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   140: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   150: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   160: 00 83 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   170: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   180: 00 00 00 00 00 00 00 00 00 00 07 00 30 00 00 00 ............0...
   190: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   1a0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   1b0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   1c0: 02 00 00 00 00 00 00 00 00 00 00 02 00 00 00 00 ................
   1d0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   1e0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   1f0: 00 02 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   200: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   210: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   220: 00 00 0e 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   230: 0c 00 00 00 00 00 00 60 00 00 00 06 00 00 c3 00 .......`........
   240: 00 06 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   250: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   260: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   270: 00 00 00 18 00 00 00 00 00 00 00 00 00 00 00 00 ................
   280: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   290: 04 00 0e 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   2a0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   2b0: 00 00 00 00 83 00 8c 00 00 00 00 00 00 00 00 00 ................
   2c0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   2d0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   2e0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   2f0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   300: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   310: 00 78 00 00 00 00 00 00 00 00 00 00 00 00 70 00 .x............p.
   320: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   330: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   340: 00 00 00 04 00 00 00 00 00 00 00 00 00 00 00 00 ................
   350: 00 00 00 00 00 68 00 00 00 00 00 00 00 00 00 00 .....h..........
   360: 00 00 00 00 00 03 00 00 00 00 00 00 00 00 00 00 ................
   370: 00 00 00 00 00 00 00 00 00 00 00 00 00 08 00 00 ................
   380: 00 00 00 00 70 00 00 00 00 00 00 00 00 00 00 00 ....p...........
   390: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 ................
   3a0: 5e 01 07 17 1b 1b 01 81 13 74 61 62 6c 65 73 65 ^........tablese
   3b0: 6e 73 6f 32 73 73 65 6e 73 6f 72 73 02 43 52 45 nso2ssensors.CRE
   3c0: 41 54 45 20 54 41 42 4c 45 20 73 65 6e 73 6f 72 ATE TABLE sensor
   3d0: 73 20 0a 20 20 24 20 20 20 20 20 20 20 20 20 20 s .  $          
   3e0: b8 6e 61 6d 65 21 74 65 78 74 2c 20 79 61 6c 20 .name!text, yal 
   3f0: 72 65 61 6c 2c 20 74 69 6d 65 20 74 65 78 74 29 real, time text)
    ') WHERE pgno=1
--#
INSERT INTO t1 VALUES(randomblob(90));
--#
INSERT INTO t1 VALUES(randomblob(900));
--#
PRAGMA writable_schema=ON; -- bypass improved sqlite_master consistency checking
--#
INSERT INTO t1(b) VALUES(X'a0fee3669f9fddefc5cba913e4225d4b6ce2b04f26b87fad3ee6f9b7d90a1ea62a169bf41e5d32707a6ca5c3d05e4bde05c9d89eaaa8c50e74333d2e9fcd7dfe95528a3a016aac1102d825c5cd70cf99d8a88e0ea7f798d4334386518b7ad359beb168b93aba059a2a3bd93112d65b44c12b9904ea786b204d80531cdf0504bf9b203dbe927061974caf7b9f30cbc3397b61f802e732012a6663d41c3607d6f1c0dbcfd489adac05ca500c0b04439d894cd93a840159225ef73b627e178b9f84b3ffe66cf22a963a8368813ff7961fc47f573211ccec95e0220dcbb3bf429f4a50ba54d7a53784ac51bfef346e6ac8ae0d0e7c3175946e62ba2b');
--#
CREATE TABLE t1(a, b, c, d INTEGER PRIMARY KEY);
--#
CREATE TABLE t2(a, b, c, d INTEGER PRIMARY KEY);
--#
INSERT INTO t1(a, b, c, d) VALUES (1, 2, 3, 100), (4, 5, 6, 101);
--#
INSERT INTO t2(a, b, c, d) VALUES (1, 100, 3, 1000), (4, 101, 6, 1001);
--#
CREATE INDEX t2a ON t2(a, b, c);
--#
UPDATE sqlite_master SET sql = 'CREATE INDEX t2a ON t2(a)' WHERE name='t2a';
--#
CREATE TABLE t1(w, x, y, z, UNIQUE(w, x), UNIQUE(y, z));
--#
INSERT INTO t1 VALUES(1, 1, 1, 1);
--#
CREATE TABLE t1idx(x, y, i INTEGER, PRIMARY KEY(x)) WITHOUT ROWID;
--#
INSERT INTO t1idx VALUES(10, NULL, 5);
--#
UPDATE sqlite_master SET rootpage = (
    SELECT rootpage FROM sqlite_master WHERE name='t1idx'
  ) WHERE type = 'index';
--#
CREATE TABLE t1(o INTEGER PRIMARY KEY, t UNIQUE);
--#
INSERT INTO t1(t) VALUES(randomblob(123));
--#
INSERT INTO t1(t) SELECT randomblob(123) FROM t1;
--#
PRAGMA journal_mode = wal;
--#
INSERT INTO t1 VALUES(-1, 'b');
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b TEXT, c INTEGER, d TEXT);
--#
CREATE INDEX i1 ON t1((NULL));
--#
INSERT INTO t1 VALUES(1, NULL, 1, 'text value');
--#
PRAGMA writable_schema = on;
--#
UPDATE sqlite_schema SET 
      sql = 'CREATE INDEX i1 ON t1(b, c, d)', 
      tbl_name = 't1', 
      type='index' 
  WHERE name='i1';
--#
PRAGMA cell_size_check = off;
--#
DROP INDEX t1x1;
--#
SELECT sum(s+length(b)) FROM t1 WHERE a IN (110,10,150) AND q IS NULL;
--#
REINDEX t1;
--#
SELECT b,c FROM t1 ORDER BY a;
--#
INSERT INTO t1 SELECT * FROM t2;
--#
INSERT INTO t3 SELECT * FROM t2;
--#
INSERT INTO t1(b) VALUES(zeroblob(40000));
--#
DROP INDEX t1x2;
--#
INSERT INTO t1(b) VALUES(1);
--#
INSERT INTO t1(b) VALUES(2);
--#
INSERT INTO t1(b,c) VALUES(5,6);
--#
SELECT * FROM t1 WHERE a<='2019-05-09' ORDER BY a DESC;
--#
DELETE FROM t3 WHERE x IN (SELECT x FROM t4);
--#
SELECT CAST((SELECT b FROM t1 WHERE 16=c) AS int) FROM t1 WHERE 16=c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x-2019 FROM c WHERE x<2)
    INSERT INTO t1(b,c) SELECT last_insert_rowid(), x FROM c;
--#
ALTER TABLE t1 RENAME TO alkjalkjdfiiiwuer987lkjwer82mx97sf98788s9789s;
--#
PRAGMA cell_size_check = 0;
--#
UPDATE c1 SET c= NOT EXISTS(SELECT 1 FROM c1 ORDER BY (SELECT 1 FROM c1 ORDER BY a)) +10 WHERE d BETWEEN 4 AND 7;
--#
INSERT INTO t1(rowid, w, x, y, z) VALUES(5, 10, 11, 10, NULL);
--#
SELECT 
    json_group_array(c) OVER win4 
  FROM t1
    WINDOW win4 AS (
        ORDER BY a COLLATE nocase RANGE BETWEEN 1.0 PRECEDING AND CURRENT ROW
    )
--#
UPDATE t1 SET a=1;
--#
SELECT a FROM t1 WHERE b GLOB b AND b GLOB '0^x]␅6␚xz]';
--#
INSERT INTO t1 VALUES(111,222,333);
--#
CREATE VIEW v2 AS SELECT 15,22;
--#
CREATE TRIGGER r1 AFTER INSERT ON t1 BEGIN SELECT 5; END;
--#
SELECT type, name, tbl_name, '|' FROM sqlite_master;
--#
UPDATE sqlite_master SET tbl_name=NULL WHERE name='t1';
--#
UPDATE sqlite_master SET tbl_name='tx' WHERE name='t1';
--#
UPDATE sqlite_master SET tbl_name='t1', type='tabl' WHERE name='t1';
--#
UPDATE sqlite_master SET tbl_name='t9',type='table',name='t9'WHERE name='t1';
--#
UPDATE sqlite_master SET name='t1',tbl_name='T1' WHERE name='t9';
--#
UPDATE sqlite_master SET type='view' WHERE name='t1';
--#
UPDATE sqlite_master SET type='table', tbl_name='t1' WHERE name='t1';
--#
UPDATE sqlite_master SET tbl_name='tx' WHERE name='i1';
--#
UPDATE sqlite_master SET type='table', tbl_name='t1' WHERE name='i1';
--#
UPDATE sqlite_master SET type='view', tbl_name='t1' WHERE name='i1';
--#
UPDATE sqlite_master SET type='index', tbl_name='t1' WHERE name='i1';
--#
UPDATE sqlite_master SET type='table', tbl_name='v2' WHERE name='v2';
--#
UPDATE sqlite_master SET type='view',name='v3',tbl_name='v3' WHERE name='v2';
--#
UPDATE sqlite_master SET type='view',name='v2',tbl_name='v2' WHERE name='v3';
--#
UPDATE sqlite_master SET type='view' WHERE name='r1';
--#
UPDATE sqlite_master SET type='trigger',tbl_name='v2' WHERE name='r1';
--#
UPDATE sqlite_schema 
      SET sql = 'CREATE TABLE sqlite_sequence(name-seq)' 
      WHERE name = 'sqlite_sequence';
--#
CREATE TABLE x1(a INTEGER PRIMARY KEY, b UNIQUE, c UNIQUE);
--#
INSERT INTO x1 VALUES(1, 1, 2);
--#
INSERT INTO x1 VALUES(2, 2, 3);
--#
INSERT INTO x1 VALUES(3, 3, 4);
--#
INSERT INTO x1 VALUES(4, 5, 6);
--#
UPDATE sqlite_schema SET rootpage = (
      SELECT rootpage FROM sqlite_schema WHERE name = 'sqlite_autoindex_x1_2'
    ) WHERE name = 'sqlite_autoindex_x1_1';
--#
UPDATE sqlite_schema 
      SET sql = strreplace(sql, 't1', 'json_each') 
      WHERE type='index';
--#
INSERT INTO t1(b) VALUES(zeroblob(300)),(zeroblob(300)),(zeroblob(300)),(zeroblob(300));
--#
CREATE TRIGGER t1tr BEFORE UPDATE ON t1 BEGIN DELETE FROM t2; END;
--#
UPDATE sqlite_schema SET rootpage=3 WHERE rowid=2;
--#
PRAGMA writable_schema=RESET;
--#
INSERT INTO t2 VALUES('active'),('boomer'),('atom'),('atomic'),
         ('alpha channel backup abandon test aback boomer atom alpha active');
--#
CREATE TABLE p1(x PRIMARY KEY);
--#
CREATE TABLE c1(y);
--#
PRAGMA schema_version = 0;
--#
PRAGMA writable_schema = RESET;
--#
INSERT INTO c1 VALUES(1000);
--#
PRAGMA table_info = p1;
--#
INSERT INTO t1(y) VALUES('abc');
--#
REPLACE INTO x1 VALUES(5, 2, 3);
--#
UPDATE t1 SET b=zeroblob(299);
--#
SELECT * FROM p1;
--#
CREATE TABLE t3(id INTEGER PRIMARY KEY, b NOT NULL);
--#
CREATE TABLE t4(c, d, e);
--#
CREATE UNIQUE INDEX i3 ON t3(b);
--#
CREATE UNIQUE INDEX i4 ON t4(c, d);
--#
CREATE TABLE t5(a INTEGER PRIMARY KEY,b,c,d,e,f,g);
--#
CREATE INDEX t5c ON t5(c);
--#
CREATE INDEX t5f ON t5(f);
--#
CREATE INDEX t5g ON t5(g);
--#
CREATE INDEX t2i1 ON t2(x);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY, b, c);
--#
CREATE INDEX t3i1 ON t3(b);
--#
CREATE INDEX t3i2 ON t3(c);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY,b,c,d,e,f,g);
--#
CREATE INDEX t1d ON t1(d);
--#
CREATE INDEX t1e ON t1(e);
--#
CREATE INDEX t1f ON t1(f);
--#
CREATE INDEX t1g ON t1(g);
--#
CREATE TABLE composer(
    cid INTEGER PRIMARY KEY,
    cname TEXT
  );
--#
CREATE TABLE album(
    aid INTEGER PRIMARY KEY,
    aname TEXT
  );
--#
CREATE TABLE track(
    tid INTEGER PRIMARY KEY,
    cid INTEGER REFERENCES composer,
    aid INTEGER REFERENCES album,
    title TEXT
  );
--#
CREATE INDEX track_i1 ON track(cid);
--#
CREATE INDEX track_i2 ON track(aid);
--#
CREATE TABLE t1(
    a,b,c,d,e, f,g,h,i,j,
    k,l,m,n,o, p,q,r,s,t
  );
--#
CREATE INDEX i1 ON t1(k,l,m,n,o,p,q,r,s,t);
--#
CREATE INDEX t6i1 ON t6(a, b);
--#
CREATE INDEX t6i2 ON t6(c);
--#
INSERT INTO t1 DEFAULT VALUES
--#
CREATE INDEX i2 ON t1(a,b,c,d,e,f,g,h,i,j);
--#
SELECT count(*) FROM t2 HAVING count(*)>1;
--#
SELECT count(*) FROM t2 HAVING count(*)<10;
--#
CREATE TABLE t5(a TEXT PRIMARY KEY, b VARCHAR(50)) WITHOUT ROWID;
--#
INSERT INTO t5 VALUES('bison','jazz');
--#
SELECT count(*) FROM t5;
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b INT, c VARCHAR(1000));
--#
INSERT INTO t1(a,b,c) values(1,2,'count.test cases for NOT INDEXED');
--#
UPDATE sqlite_stat1 SET stat='1000000 10' WHERE idx='t1b';
--#
CREATE TABLE t7(a INT,b TEXT,c BLOB,d REAL);
--#
CREATE TABLE t8(a INT,b TEXT,c BLOB,d REAL);
--#
CREATE INDEX t8a ON t8(a);
--#
CREATE TABLE t6(x);
--#
SELECT count(DISTINCT) FROM t6 GROUP BY x;
--#
SELECT * FROM t8 WHERE (a, b) IN (
      SELECT count(t8.b), count(*) FROM t7 AS ra0 ORDER BY count(*)
  ) AND t8.b=0;
--#
INSERT INTO t1 SELECT * FROM t1;          --   4
--#
INSERT INTO t1 SELECT * FROM t1;          --   8
--#
INSERT INTO t1 SELECT * FROM t1;          --  16
--#
INSERT INTO t1 SELECT * FROM t1;          --  32
--#
INSERT INTO t1 SELECT * FROM t1;          --  64
--#
INSERT INTO t1 SELECT * FROM t1;          -- 128
--#
INSERT INTO t1 SELECT * FROM t1;          -- 256
--#
INSERT INTO t1 SELECT * FROM t1;          --  512
--#
INSERT INTO t1 SELECT * FROM t1;          -- 1024
--#
INSERT INTO t1 SELECT * FROM t1;          -- 2048
--#
INSERT INTO t1 SELECT * FROM t1;          -- 4096
--#
INSERT INTO t1 SELECT * FROM t1;          --  8192
--#
INSERT INTO t1 SELECT * FROM t1;          -- 16384
--#
INSERT INTO t1 SELECT * FROM t1;          -- 32768
--#
INSERT INTO t1 SELECT * FROM t1;          -- 65536
--#
CREATE VIEW v1 AS SELECT 1 AS a
--#
CREATE VIRTUAL TABLE techo USING echo(t1);
--#
SELECT a FROM (SELECT count(*) AS a FROM t3) WHERE a==0;
--#
SELECT a FROM (SELECT count(*) AS a FROM t3) WHERE a==1;
--#
INSERT INTO t4 VALUES('a', 'b');
--#
CREATE INDEX t4i1 ON t4(b, a);
--#
CREATE INDEX t4i2 ON t4(b);
--#
DROP INDEX t4i1;
--#
SELECT count(DISTINCT *) FROM t2
--#
SELECT count(DISTINCT) FROM t2
--#
CREATE TABLE t3(f);
--#
INSERT INTO t2 VALUES(1), (2);
--#
INSERT INTO t3 VALUES(3);
--#
select c from t2 union all select f from t3 limit 1 offset 1
--#
select count(*) from (
    select c from t2 union all select f from t3 limit 1 offset 1
  )
--#
select count(*) from (
    select c from t2 union all select f from t3
  )
--#
INSERT INTO t1 VALUES(1),(99),('abc');
--#
CREATE VIEW v1(x,y) AS SELECT x,1 FROM t1 UNION ALL SELECT x,2 FROM t1;
--#
SELECT count(*) FROM v1 WHERE x<>1;
--#
SELECT count(*) FROM v1 GROUP BY y;
--#
CREATE TABLE t2(c INTEGER PRIMARY KEY, d TEXT);
--#
CREATE VIEW t3 AS SELECT a, b FROM t1 UNION ALL SELECT c, d FROM t2;
--#
SELECT count(*) FROM t3 ORDER BY sum(a);
--#
INSERT INTO t1 VALUES(1,'one'),(4,'four');
--#
INSERT INTO t2 VALUES(2,'two'),(5,'five');
--#
SELECT count(*) FROM t3 HAVING count(*)>0;
--#
SELECT count(*) FROM t3 HAVING count(*)>5;
--#
SELECT count(*) FROM t3 HAVING max(b)>'mmm';
--#
SELECT count(*) FROM t3 HAVING min(b)>'mmm';
--#
SELECT count(*) FROM (
     SELECT a, max(b) FROM t1 HAVING a<100 UNION ALL SELECT c, d FROM t2
  )
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c)
    SELECT count(*) FROM c;
--#
INSERT INTO t1 VALUES(5,4,3), (4,8,2), (3,2,1);
--#
SELECT a, c FROM t1;
--#
SELECT b FROM t1;
--#
INSERT INTO abc VALUES(4, 5, 6);
--#
SELECT sum(a), sum(b), sum(c) from abc
--#
INSERT INTO abc SELECT * FROM abc;
--#
PRAGMA aux.default_cache_size = 10;
--#
CREATE TABLE aux.abc2 AS SELECT 2*a as a, 2*b as b, 2*c as c FROM abc;
--#
CREATE TABLE abc(a, b, c);                          -- Root page 3
--#
INSERT INTO abc VALUES(randstr(1500,1500), 0, 0);   -- Overflow page 4
--#
pragma auto_vacuum
--#
SELECT count(*), md5sum(a), md5sum(b), md5sum(c) FROM abc
--#
SELECT count(*), md5sum(a), md5sum(b), md5sum(c) FROM abc2
--#
CREATE TABLE abc(a PRIMARY KEY, b, c);
--#
CREATE TABLE def(d PRIMARY KEY, e, f);
--#
PRAGMA default_cache_size = 10;
--#
INSERT INTO abc VALUES(randstr(10,1000),randstr(10,1000),randstr(10,1000));
--#
INSERT INTO abc 
      SELECT randstr(10,1000),randstr(10,1000),randstr(10,1000) FROM abc;
--#
CREATE TABLE a(id INTEGER, name CHAR(50))
--#
INSERT INTO a(id,name) VALUES(1,'one')
--#
INSERT INTO a(id,name) VALUES(2,'two')
--#
INSERT INTO a(id,name) VALUES(3,'three')
--#
INSERT INTO a(id,name) VALUES(4,'four')
--#
INSERT INTO a(id,name) VALUES(5,'five')
--#
INSERT INTO a(id,name) VALUES(6,'six')
--#
INSERT INTO a(id,name) VALUES(7,'seven')
--#
INSERT INTO a(id,name) VALUES(8,'eight')
--#
INSERT INTO a(id,name) VALUES(9,'nine')
--#
INSERT INTO a(id,name) VALUES(10,'ten')
--#
UPDATE A SET name='new text for row 3' WHERE id=3
--#
CREATE UNIQUE INDEX i1 ON t1(a);
--#
DELETE FROM t1;  -- This will put page 4 on the free list.
--#
INSERT INTO t1 VALUES('111111111', '2222222222', '33333333');
--#
INSERT INTO t1 SELECT * FROM t1;                     -- 2
--#
INSERT INTO t1 SELECT * FROM t1 WHERE rowid%2;       -- 48
--#
PRAGMA page_size=2048;
--#
CREATE TABLE abc AS SELECT 1 AS a, 2 AS b, 3 AS c;
--#
CREATE TABLE abc(a, b, c)
--#
CREATE TABLE t1(a, b, UNIQUE(a, b));
--#
INSERT INTO t1 VALUES(randomblob(100), randomblob(100));
--#
INSERT INTO t1 SELECT randomblob(100), randomblob(100) FROM t1;
--#
INSERT INTO t1 VALUES(6, randstr(1000,1000));
--#
CREATE TABLE t5(a, b);
--#
CREATE TABLE t7(a, b);
--#
CREATE TABLE t8(a, b);
--#
CREATE TABLE t9(a, b);
--#
CREATE TABLE t10(a, b);
--#
PRAGMA synchronous = off;
--#
PRAGMA journal_mode = persist;
--#
CREATE TABLE ab(a, b);
--#
INSERT INTO ab VALUES(0, 'abc');
--#
INSERT INTO ab VALUES(1, NULL);
--#
INSERT INTO ab VALUES(2, NULL);
--#
INSERT INTO ab VALUES(3, NULL);
--#
INSERT INTO ab VALUES(4, NULL);
--#
INSERT INTO ab VALUES(5, NULL);
--#
INSERT INTO ab VALUES(6, NULL);
--#
UPDATE ab SET b = randstr(1000,1000);
--#
PRAGMA aux.journal_mode = persist;
--#
CREATE TABLE aux.ab(a, b);
--#
INSERT INTO aux.ab SELECT * FROM main.ab;
--#
UPDATE aux.ab SET b = randstr(1000,1000) WHERE a>=1;
--#
UPDATE ab SET b = randstr(1000,1000) WHERE a>=1;
--#
UPDATE aux.ab SET b = 'def' WHERE a = 0;
--#
UPDATE main.ab SET b = 'def' WHERE a = 0;
--#
SELECT b FROM main.ab WHERE a = 0;
--#
SELECT b FROM aux.ab WHERE a = 0;
--#
SELECT b FROM aux.ab WHERE a = 0
--#
SELECT b FROM main.ab WHERE a = 0
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;
--#
INSERT INTO t1 SELECT randomblob(900) FROM t1;          /* 64 rows */
--#
UPDATE t1 SET x = randomblob(900);
--#
SELECT b FROM main.ab WHERE a = 1
--#
SELECT b FROM  aux.ab WHERE a = 1
--#
ATTACH 'file:test2.db?8_3_names=1' AS aux;
--#
CREATE TABLE aux.t2(x, y);
--#
CREATE INDEX aux.t2x ON t2(x);
--#
CREATE INDEX aux.t2y ON t2(y);
--#
WITH s(a) AS (
    SELECT 1 UNION ALL SELECT a+1 FROM s WHERE a<1000
  )
  INSERT INTO t1 SELECT a, randomblob(500) FROM s;
--#
WITH s(a) AS (
    SELECT 1 UNION ALL SELECT a+1 FROM s WHERE a<1000
  )
  INSERT INTO t2 SELECT a, randomblob(500) FROM s;
--#
PRAGMA main.integrity_check;
--#
PRAGMA aux.integrity_check;
--#
INSERT INTO t1 VALUES(1, hex(randomblob(200)));
--#
INSERT INTO t1 VALUES(2, hex(randomblob(200)));
--#
INSERT INTO t1 VALUES(3, hex(randomblob(200)));
--#
INSERT INTO t1 VALUES(4, hex(randomblob(200)));
--#
INSERT INTO t3 VALUES(4,5);
--#
CREATE TABLE t4(a,b);
--#
INSERT INTO t4 VALUES('abc','xyz');
--#
SELECT name FROM sqlite_master WHERE type='table' ORDER BY 1
--#
CREATE TABLE t1(a TEXT, b);
--#
INSERT INTO t1 VALUES('hello', 0);
--#
INSERT INTO t1 VALUES('world', 0);
--#
CREATE TABLE t2(x TEXT);
--#
INSERT INTO t2 VALUES('hello');
--#
INSERT INTO t2 VALUES('world');
--#
INSERT INTO t3 VALUES(1000);
--#
SELECT 1000 = y FROM t3
--#
SELECT 1000 IN (SELECT x FROM t2), 1000 = y FROM t3
--#
SELECT 0 IN (SELECT a), (SELECT a LIMIT 0) FROM t1
--#
SELECT 0 IN (SELECT a) FROM t1 WHERE a = 'hello' OR (SELECT a LIMIT 0);
--#
CREATE TABLE v0(v1 VARCHAR0);
--#
INSERT INTO v0 VALUES(2), (3);
--#
SELECT 0 IN(SELECT v1) FROM v0 WHERE v1 = 2 OR(SELECT v1 LIMIT 0);
--#
CREATE TABLE t1(a INTEGER PRIMARY KEY, b, c, d, e, f);
--#
INSERT INTO t1 VALUES(1,11,12,13,14,15);
--#
INSERT INTO t1 VALUES(2,21,22,23,24,25);
--#
SELECT b, -b, ~b, NOT b, NOT NOT b, b-b, b+b, b*b, b/b, b FROM t1
--#
SELECT b, b%b, b==b, b!=b, b<b, b<=b, b IS NULL, b NOT NULL, b FROM t1
--#
SELECT b, abs(b), coalesce(b,-b,NOT b,c,NOT c), c, -c FROM t1;
--#
SELECT CASE WHEN a==1 THEN b ELSE c END, b, c FROM t1
--#
SELECT CASE a WHEN 1 THEN b WHEN 2 THEN c ELSE d END, b, c, d FROM t1
--#
SELECT CASE b WHEN 11 THEN -b WHEN 21 THEN -c ELSE -d END, b, c, d FROM t1
--#
SELECT CASE b+1 WHEN c THEN d WHEN e THEN f ELSE 999 END, b, c, d FROM t1
--#
SELECT CASE WHEN b THEN d WHEN e THEN f ELSE 999 END, b, c, d FROM t1
--#
SELECT b, c, d, CASE WHEN b THEN d WHEN e THEN f ELSE 999 END FROM t1
--#
SELECT b, c, d, CASE WHEN 0 THEN d WHEN e THEN f ELSE 999 END FROM t1
--#
SELECT a, -a, ~a, NOT a, NOT NOT a, a-a, a+a, a*a, a/a, a FROM t1
--#
SELECT a, a%a, a==a, a!=a, a<a, a<=a, a IS NULL, a NOT NULL, a FROM t1
--#
SELECT NOT b, ~b, NOT NOT b, b FROM t1
--#
SELECT CAST(b AS integer), typeof(b), CAST(b AS text), typeof(b) FROM t1
--#
SELECT *,* FROM t1 WHERE a=2
      UNION ALL
      SELECT *,* FROM t1 WHERE a=1
--#
SELECT coalesce(b,c,d,e), a, b, c, d, e FROM t1 WHERE a=2
      UNION ALL
      SELECT coalesce(e,d,c,b), e, d, c, b, a FROM t1 WHERE a=1
--#
SELECT upper(b), typeof(b), b FROM t1
--#
SELECT b, typeof(b), upper(b), typeof(b), b FROM t1
--#
CREATE TABLE t2(a0,a1,a2,a3,a4,a5,a6,a7,a8,a9,
                    a10,a11,a12,a13,a14,a15,a16,a17,a18,a19,
                    a20,a21,a22,a23,a24,a25,a26,a27,a28,a29,
                    a30,a31,a32,a33,a34,a35,a36,a37,a38,a39,
                    a40,a41,a42,a43,a44,a45,a46,a47,a48,a49);
--#
INSERT INTO t2 VALUES(0,1,2,3,4,5,6,7,8,9,
                    10,11,12,13,14,15,16,17,18,19,
                    20,21,22,23,24,25,26,27,28,29,
                    30,31,32,33,34,35,36,37,38,39,
                    40,41,42,43,44,45,46,47,48,49);
--#
CREATE VIRTUAL TABLE temp.t1 USING csv(
    data=
'1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
',
    columns=4
  );
--#
SELECT * FROM t1 WHERE c1=10;
--#
SELECT * FROM t1 WHERE c1='10';
--#
SELECT rowid FROM t1;
--#
DROP TABLE temp.t1;
--#
CREATE VIRTUAL TABLE temp.t1 USING csv(
    data=
'a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
',
    header=1
  );
--#
SELECT * FROM t1 WHERE "soft opinion"=12;
--#
SELECT name FROM pragma_table_xinfo('t1');
--#
CREATE VIRTUAL TABLE temp.t1 USING csv(
    data=
'a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
',
    header=false
  );
--#
SELECT * FROM t1 WHERE c1='b';
--#
CREATE VIRTUAL TABLE temp.t1 USING csv(
    data=
'a,b,"mix-bloom-eel","soft opinion"
1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
',
    header,
    schema='CREATE TABLE x(x0,x1,x2,x3,x4)',
    columns=5
  );
--#
SELECT * FROM t1 WHERE x1='6';
--#
CREATE VIRTUAL TABLE temp.t2 USING csv(
    data=
'1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
',
    columns=4,
    schema='CREATE TABLE t2(a INT, b TEXT, c REAL, d BLOB)'
  );
--#
SELECT * FROM t2 WHERE a=9;
--#
SELECT * FROM t2 WHERE b=10;
--#
SELECT * FROM t2 WHERE c=11;
--#
SELECT * FROM t2 WHERE d=12;
--#
SELECT * FROM t2 WHERE d='12';
--#
SELECT * FROM t2 WHERE a='9';
--#
CREATE VIRTUAL TABLE temp.t3 USING csv(
    data=
'1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16
',
    columns=4,
    schema=
      'CREATE TABLE t3(a PRIMARY KEY,b TEXT,c TEXT,d TEXT) WITHOUT ROWID',
    testflags=1
  );
--#
SELECT a FROM t3 WHERE b=6 OR c=7 OR d=12 ORDER BY +a;
--#
SELECT a FROM t3 WHERE +b=6 OR c=7 OR d=12 ORDER BY +a;
--#
CREATE VIRTUAL TABLE temp.trent USING csv(data='1');
--#
SELECT * FROM trent;
--#
CREATE VIRTUAL TABLE t5_1 USING csv(filename='csv01.csv');
--#
SELECT name FROM temp.pragma_table_info('t5_1');
--#
SELECT *, '|' FROM t5_1;
--#
DROP TABLE t5_1;
--#
CREATE VIRTUAL TABLE t5_1 USING csv(filename='csv01.csv', header);
--#
CREATE VIRTUAL TABLE abc USING csv(filename='csv.data', header=true);
--#
SELECT count(*) FROM abc
--#
SELECT rowid, a FROM t3;
--#
CREATE VIRTUAL TABLE temp.t4 USING csv_wr(
    data=
'1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16',
    columns=4,
    schema=
      'CREATE TABLE t3(a,b,c,d,PRIMARY KEY(a,b)) WITHOUT ROWID',
    testflags=1
  );
--#
DROP TABLE IF EXISTS t4;
--#
CREATE VIRTUAL TABLE temp.t4 USING csv_wr(
    data=
'1,2,3,4
5,6,7,8
9,10,11,12
13,14,15,16',
    columns=4,
    schema=
      'CREATE TABLE t3(a,b,c,d,PRIMARY KEY(b)) WITHOUT ROWID',
    testflags=1
  );
--#
DROP TABLE IF EXISTS t5;
--#
CREATE VIRTUAL TABLE temp.t5 USING csv_wr(
      data=
      '1,2,3,4
      5,6,7,8
      9,10,11,12
      13,14,15,16',
      columns=4,
      schema=
      'CREATE TABLE t3(a,b,c,d) WITHOUT ROWID',
      testflags=1
      );
--#
CREATE VIRTUAL TABLE IF NOT EXISTS temp.t1
  USING csv(filename='FileDoesNotExist.csv');
--#
SELECT sqlite_compileoption_used('THREADSAFE=');
--#
SELECT sqlite_compileoption_used('SQLITE_OMIT_COMPILEOPTION_DIAGS');
--#
SELECT sqlite_compileoption_used('OMIT_COMPILEOPTION_DIAGS');
--#
PRAGMA compile_options();
--#
PRAGMA compile_options(NULL);
--#
PRAGMA compile_options *;
--#
PRAGMA compile_options;
--#
SELECT sqlite_compileoption_used('SQLITE_THREADSAFE');
--#
SELECT sqlite_compileoption_used('THREADSAFE');
--#
SELECT sqlite_compileoption_used("THREADSAFE");
--#
SELECT sqlite_compileoption_used('THREADSAFE=0');
--#
SELECT sqlite_compileoption_used('THREADSAFE=1');
--#
SELECT sqlite_compileoption_used('THREADSAFE=2');
--#
SELECT sqlite_compileoption_used();
--#
SELECT sqlite_compileoption_used(NULL);
--#
SELECT sqlite_compileoption_used("");
--#
SELECT sqlite_compileoption_used('');
--#
SELECT sqlite_compileoption_used(foo);
--#
SELECT sqlite_compileoption_used('THREADSAFE', 0);
--#
SELECT sqlite_compileoption_used(0);
--#
SELECT sqlite_compileoption_used('0');
--#
SELECT sqlite_compileoption_used(1.0);
--#
SELECT sqlite_compileoption_get();
--#
SELECT sqlite_compileoption_get(0, 0);
--#
SELECT sqlite_compileoption_used(sqlite_compileoption_get(0));
--#
SELECT sqlite_compileoption_get(0);
--#
PRAGMA compile_options
--#
INSERT INTO t1(a,b) VALUES(10, 15);
--#
INSERT INTO t1(a,b) VALUES(20, 25);
--#
INSERT INTO t2(x,y) VALUES('ten', 'fifteen');
--#
INSERT INTO t2(x,y) VALUES('twenty', 'twentyfive');
--#
CREATE TABLE t3(id TEXT PRIMARY KEY, a, b, c, d) WITHOUT ROWID;
--#
INSERT INTO t3(id,a,b,c,d) SELECT rowid, a, b, c, d FROM t1;
--#
CREATE TABLE t1(x TEXT PRIMARY KEY) WITHOUT ROWID;
--#
CREATE VIEW t2 AS SELECT 0 FROM t1 WHERE x>='a' OR x='1';
--#
SELECT * FROM t2 RIGHT JOIN t1 ON true;
--#
CREATE TABLE  v1 (c1, PRIMARY KEY( c1 )) WITHOUT ROWID;
--#
CREATE VIEW   v2 AS SELECT 0 FROM v1 WHERE c1 IS '' OR c1 > '';
--#
CREATE VIEW   v3 AS SELECT 0 FROM v2 JOIN (v2 RIGHT JOIN v1);
--#
CREATE VIEW   v4 AS SELECT 0 FROM v3, v3;
--#
SELECT * FROM v3 JOIN v3 AS a0, v4 AS a1, v4 AS a2, v3 AS a3,
                v3 AS a4, v4 AS a5
    ORDER BY 1;
--#
CREATE TABLE t6(a TEXT UNIQUE, b TEXT);
--#
INSERT INTO t6(a,b) VALUES('uvw','xyz'),('abc','def');
--#
WITH v1(a) AS (SELECT a COLLATE NOCASE FROM t6)
  SELECT v1.a, count(*) FROM t6 LEFT JOIN v1 ON true
   GROUP BY 1
  HAVING (SELECT true FROM t6 AS aa LEFT JOIN t6 AS bb ON length(v1.a)>5);
--#
CREATE TABLE t1(a INT PRIMARY KEY) WITHOUT ROWID;
--#
CREATE TABLE t2(b INT PRIMARY KEY) WITHOUT ROWID;
--#
CREATE TABLE t3(c INT PRIMARY KEY) WITHOUT ROWID;
--#
INSERT INTO t1(a) VALUES(1),(2);
--#
INSERT INTO t2(b) VALUES(4),(8);
--#
INSERT INTO t3(c) VALUES(16),(32);
--#
CREATE VIEW v4(d) AS SELECT c FROM t3;
--#
SELECT * FROM t1 RIGHT JOIN t2 ON true JOIN v4 ON (d IS NULL);
--#
CREATE INDEX t1bc ON t1(b,c);
--#
CREATE INDEX t2yz ON t2(y,z);
--#
CREATE TABLE x1(x, y);
--#
CREATE TABLE x2(a, b);
--#
CREATE TABLE t1 (i1 TEXT);
--#
CREATE TABLE t2 (i2 TEXT UNIQUE);
--#
INSERT INTO t1 VALUES('0');
--#
INSERT INTO t2 VALUES('0');
--#
INSERT INTO t1(x) VALUES(99);
--#
CREATE TABLE aux1.t2(y);
--#
CREATE TEMP TABLE t3(z);
--#
UPDATE t1 SET x=x+1;
--#
UPDATE t2 SET y=y+1;
--#
SELECT datetime('2000-10-29 12:00Z','utc','utc');
--#
SELECT datetime('2000-10-29 12:00:00+05:00');
--#
SELECT datetime('2000-10-29 12:00:00+05:00', 'utc');
--#
SELECT datetime('2000-10-29 12:00:00Z', 'localtime');
--#
SELECT datetime('2000-10-29 12:00:00Z', 'utc', 'localtime');
--#
SELECT datetime('2000-10-29 12:00:00Z', 'utc', 'localtime', 'utc');
--#
SELECT datetime('2000-10-29 12:00:00Z', 'utc','localtime','utc','localtime');
--#
SELECT datetime('2000-10-29 12:00:00Z', 'localtime','localtime');
--#
SELECT datetime('2000-05-29 14:16:00','localtime');
--#
SELECT strftime('%Y-%m-%d %H:%M:%f', julianday('2006-09-24T10:50:26.047'))
--#
INSERT INTO t1 VALUES(1.1);
--#
SELECT strftime('%s','2003-10-22 12:34:00')
--#
SELECT c - a FROM (SELECT julianday('now') AS a,
                               sleeper(), julianday('now') AS c);
--#
SELECT a==b FROM (SELECT current_timestamp AS a,
                               sleeper(), current_timestamp AS b);
--#
CREATE TABLE t1(x, y, CHECK( date(x) BETWEEN '2017-07-01' AND '2017-07-31' ));
--#
INSERT INTO t1(x,y) VALUES('2017-07-20','one');
--#
INSERT INTO t2(x,y) VALUES(1, '2017-07-20'), (2, 'xyzzy');
--#
CREATE INDEX t2y ON t2(date(y));
--#
SELECT x, y FROM t2 ORDER BY x;
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY,b);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
    INSERT INTO t3(a,b) SELECT x, julianday('2017-07-01')+x FROM c;
--#
UPDATE t3 SET b='now' WHERE a=500;
--#
EXPLAIN QUERY PLAN
  SELECT a FROM t3
   WHERE typeof(b)='real'
     AND datetime(b) BETWEEN '2017-07-04' AND '2017-07-08';
--#
SELECT a FROM t3
   WHERE typeof(b)='real'
     AND datetime(b) BETWEEN '2017-07-04' AND '2017-07-08'
  ORDER BY a;
--#
CREATE TABLE t4(a INTEGER PRIMARY KEY,b);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<1000)
    INSERT INTO t4(a,b) SELECT x, julianday('2017-07-01')+x FROM c;
--#
UPDATE t4 SET b='now' WHERE a=500;
--#
DELETE FROM t4 WHERE a=500;
--#
CREATE INDEX t4b1 ON t4(b)
    WHERE date(b) BETWEEN '2017-06-01' AND '2017-08-31';
--#
CREATE TABLE mods(x);
--#
INSERT INTO mods(x) VALUES
    ('+10 days'),
    ('-10 days'),
    ('+10 hours'),
    ('-10 hours'),
    ('+10 minutes'),
    ('-10 minutes'),
    ('+10 seconds'),
    ('-10 seconds'),
    ('+10 months'),
    ('-10 months'),
    ('+10 years'),
    ('-10 years'),
    ('start of month'),
    ('start of year'),
    ('start of day'),
    ('weekday 1'),
    ('unixepoch');
--#
CREATE TABLE t5(y,m);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<5)
    INSERT INTO t5(y,m) SELECT julianday('2017-07-01')+c.x, mods.x FROM c, mods;
--#
CREATE INDEX t5x1 on t5(y) WHERE datetime(y,m) IS NOT NULL;
--#
INSERT INTO t1(x,y) VALUES('now','two');
--#
INSERT INTO t1(x,y) VALUES('2017-08-01','two');
--#
CREATE TABLE t1(x, y, z AS (date()));
--#
INSERT INTO t1(x,y) VALUES(1,2);
--#
INSERT INTO t2(x,y) VALUES(3, 'now');
--#
CREATE INDEX t3b1 ON t3(datetime(b));
--#
CREATE INDEX t3b1 ON t3(datetime(b)) WHERE typeof(b)='real';
--#
INSERT INTO t4(a,b) VALUES(9999,'now');
--#
INSERT INTO t5(y,m) VALUES('2017-07-20','localtime');
--#
INSERT INTO t5(y,m) VALUES('2017-07-20','utc');
--#
CREATE TABLE t600(a REAL CHECK( a<julianday('now') ));
--#
INSERT INTO t600(a) VALUES(1.0);
--#
CREATE TABLE t601(a REAL, b TEXT, CHECK( a<julianday(b) ));
--#
INSERT INTO t601(a,b) VALUES(1.0, '1970-01-01');
--#
INSERT INTO t601(a,b) VALUES(1e100, '1970-01-01');
--#
INSERT INTO t601(a,b) VALUES(10, 'now');
--#
INSERT INTO t600(a) VALUES(julianday('now')+10);
--#
CREATE TABLE t610(a,b);
--#
CREATE INDEX t610x1 ON t610(julianday('now')+b);
--#
INSERT INTO t610(a,b) VALUES(123,456);
--#
CREATE TABLE t611(a,b);
--#
CREATE INDEX t611x1 ON t611(julianday(a)+b);
--#
INSERT INTO t611(a,b) VALUES('1970-01-01',10.0);
--#
INSERT INTO t611(a,b) VALUES('now',10.0);
--#
CREATE TABLE t620(a, b AS (a+julianday('now')));
--#
INSERT INTO t620 VALUES(10);
--#
WITH tx(timeval,datetime) AS (
     VALUES('2022-01-27 13:15:44','2022-01-27 13:15:44'),
           (2459607.05260275,'2022-01-27 13:15:44'),
           (1643289344,'2022-01-27 13:15:44')
  )
  SELECT datetime(timeval,'auto') == datetime FROM tx;
--#
WITH inc(x) AS (VALUES(-10) UNION ALL SELECT x+1 FROM inc WHERE x<100)
  SELECT count(*) FROM inc
  WHERE datetime('1970-01-01',format('%+d days',x))
     <> datetime(unixepoch('1970-01-01',format('%+d days',x)),'auto');
--#
CREATE TABLE T1(a, b);
--#
INSERT INTO t1(rowid, a ,b) VALUES(5, 'v', 'five');
--#
INSERT INTO t1(rowid, a, b) VALUES(10, 'x', 'ten');
--#
SELECT pgno, cell, field, quote(value) FROM sqlite_dbdata WHERE pgno=2;
--#
SELECT pgno, cell, field, quote(value) FROM sqlite_dbdata;
--#
INSERT INTO t1 VALUES(NULL, randomblob(5050));
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE i<10
  )
  INSERT INTO t1 SELECT randomblob(900) FROM s;
--#
SELECT * FROM sqlite_dbptr WHERE pgno=2;
--#
SELECT * FROM sqlite_dbptr WHERE pgno=3;
--#
SELECT * FROM sqlite_dbptr
--#
SELECT quote(value) FROM sqlite_dbdata WHERE pgno=2 AND cell=0 AND field=1;
--#
SELECT load_extension('../dbdata')
--#
DELETE FROM t3 WHERE x IS NOT NULL AND +rowid=6;
--#
CREATE TABLE t1(a INTEGER, b INT, c DEFAULT 0);
--#
PRAGMA locking_mode=EXCLUSIVE;
--#
PRAGMA journal_mode = memory;
--#
PRAGMA journal_mode=PERSIST;
--#
PRAGMA journal_mode=MEMORY;
--#
PRAGMA writable_schema=on; PRAGMA integrity_check
--#
SELECT pgno, quote(substr(data,1,5)) FROM sqlite_dbpage('main') ORDER BY pgno;
--#
SELECT pgno, quote(substr(data,1,5)) FROM sqlite_dbpage WHERE pgno=2;
--#
SELECT pgno, quote(substr(data,1,5)) FROM sqlite_dbpage WHERE pgno=4;
--#
SELECT pgno, quote(substr(data,1,5)) FROM sqlite_dbpage WHERE pgno=5;
--#
SELECT pgno, quote(substr(data,1,5)) FROM sqlite_dbpage WHERE pgno=0;
--#
PRAGMA aux1.page_size=4096;
--#
CREATE TABLE aux1.t2(a,b,c);
--#
INSERT INTO t2 VALUES(11,12,13);
--#
SELECT pgno, quote(substr(data,1,5)) FROM sqlite_dbpage('aux1');
--#
CREATE TABLE aux1.x3(x,y,z);
--#
INSERT INTO x3(x,y,z) VALUES(1,'main',1),(2,'aux1',1);
--#
SELECT pgno, schema, substr(data,1,6)
    FROM sqlite_dbpage, x3
   WHERE sqlite_dbpage.schema=x3.y AND sqlite_dbpage.pgno=x3.z
   ORDER BY x3.x;
--#
CREATE TEMP TABLE saved_content(x);
--#
INSERT INTO saved_content(x) SELECT data FROM sqlite_dbpage WHERE pgno=4;
--#
UPDATE sqlite_dbpage SET data=zeroblob(4096) WHERE pgno=4;
--#
UPDATE sqlite_dbpage SET data=(SELECT x FROM saved_content) WHERE pgno=4;
--#
DELETE FROM saved_content;
--#
INSERT INTO saved_content(x) 
     SELECT data FROM sqlite_dbpage WHERE schema='aux1' AND pgno=2;
--#
UPDATE sqlite_dbpage SET data=zeroblob(4096) WHERE pgno=2 AND schema='aux1';
--#
UPDATE sqlite_dbpage SET data=(SELECT x FROM saved_content)
   WHERE pgno=2 AND schema='aux1';
--#
SELECT * FROM sqlite_temp_schema, sqlite_dbpage;
--#
CREATE VIRTUAL TABLE aux1.t1 USING sqlite_dbpage;
--#
INSERT INTO t1 VALUES(17, NULL);
--#
INSERT INTO x1 VALUES( hex(randomblob(2000)) );
--#
INSERT INTO t1 VALUES(1234);
--#
CREATE TABLE aux.x1(z);
--#
INSERT INTO t1 VALUES( hex(randomblob(1000)) );
--#
PRAGMA aux1.integrity_check;
--#
PRAGMA page_size=4096;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
      INSERT INTO t1(a,b) SELECT x, printf('%d-x%.*c',x,x,'x') FROM c;
--#
SAVEPOINT abc;
--#
INSERT INTO sqlite_dbpage VALUES(2, NULL);
--#
ROLLBACK TO abc;
--#
SELECT pgno, data FROM sqlite_dbpage
--#
CREATE TABLE y1(y);
--#
INSERT INTO y1 VALUES( hex(randomblob(1000)) );
--#
CREATE TABLE x1(z, b);
--#
CREATE TRIGGER BEFORE INSERT ON x1 BEGIN
    DELETE FROM sqlite_dbpage WHERE pgno=100;
    UPDATE sqlite_dbpage SET data=null WHERE pgno=100;
  END;
--#
PRAGMA trusted_schema = 1;
--#
INSERT INTO t2 VALUES('two');
--#
CREATE TABLE aux.x1(x);
--#
INSERT INTO x1 DEFAULT VALUES;
--#
CREATE VIRTUAL TABLE t1 USING sqlite_dbpage();
--#
PRAGMA journal_mode = off
--#
UPDATE t1 SET data=zeroblob(1024) WHERE pgno=1 AND schema='aux';
--#
PRAGMA trusted_schema = 1
--#
CREATE TEMP TABLE tt(a, b, c);
--#
INSERT INTO tt VALUES(1, 2, 3);
--#
INSERT INTO t1 VALUES(zeroblob(9000));
--#
INSERT INTO t1 VALUES(1, randomblob(600));
--#
INSERT INTO t1 VALUES(2, randomblob(600));
--#
INSERT INTO t1 VALUES(3, randomblob(600));
--#
PRAGMA cache_size=3;
--#
UPDATE t1 SET b=randomblob(1000);
--#
PRAGMA mmap_size = 0
--#
SELECT b FROM t1 WHERE a=2
--#
INSERT INTO t1 VALUES(4, randomblob(600))
--#
PRAGMA journal_mode = WAL
--#
INSERT INTO t1 VALUES(5, randomblob(600))
--#
SELECT decimal(1);
--#
SELECT decimal('1.0');
--#
SELECT decimal('0001.0');
--#
SELECT decimal('+0001.0');
--#
SELECT decimal('-0001.0');
--#
SELECT decimal('1.0e72');
--#
SELECT decimal('1.0e-72');
--#
SELECT decimal('-123e-4');
--#
SELECT decimal('+123e+4');
--#
SELECT decimal_exp('+123e+4');
--#
CREATE TABLE t1(seq INTEGER PRIMARY KEY, val TEXT);
--#
INSERT INTO t1 VALUES
    (1, '-9999e99'),
    (2, '-9998.000e+99'),
    (3, '-9999.0'),
    (4, '-1'),
    (5, '-9999e-20'),
    (6, '0'),
    (7, '1e-30'),
    (8, '1e-29'),
    (9, '1'),
    (10,'1.00000000000000001'),
    (11,'+1.00001'),
    (12,'99e+99');
--#
SELECT *, '|'
    FROM t1 AS a, t1 AS b
   WHERE a.seq<b.seq
     AND decimal_cmp(a.val,b.val)>=0;
--#
SELECT *, '|'
    FROM t1 AS a, t1 AS b
   WHERE a.seq<>b.seq
     AND decimal_cmp(a.val,b.val)==0;
--#
SELECT *, '|'
    FROM t1 AS a, t1 AS b
   WHERE a.seq>b.seq
     AND decimal_cmp(a.val,b.val)<=0;
--#
SELECT seq FROM t1 ORDER BY val COLLATE decimal;
--#
SELECT seq FROM t1 ORDER BY val COLLATE decimal DESC;
--#
CREATE TABLE t3(seq INTEGER PRIMARY KEY, val TEXT);
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION SELECT x+1 FROM c WHERE x<10)
    INSERT INTO t3(seq, val) SELECT x, x FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION SELECT x+1 FROM c WHERE x<5)
    INSERT INTO t3(seq, val) SELECT x+10, x*1000 FROM c;
--#
SELECT decimal(val) FROM t3 ORDER BY seq;
--#
SELECT decimal_add(val,'0.5') FROM t3 WHERE seq>5 ORDER BY seq
--#
SELECT decimal_add(val,'-10') FROM t3 ORDER BY seq;
--#
SELECT decimal_sum(val) FROM t3;
--#
SELECT decimal_sum(decimal_add(val,val||'e+10')) FROM t3;
--#
SELECT decimal_sum(decimal_add(val||'e+20',decimal_add(val,val||'e-20')))
    FROM t3;
--#
WITH RECURSIVE c(x,y,z) AS (
    VALUES(0,'1','1')
    UNION ALL
    SELECT x+1, decimal_mul(y,'2'), decimal_mul(z,'0.5')
      FROM c WHERE x<32
  )
  SELECT count(*) FROM c WHERE decimal_mul(y,z)='1';
--#
SELECT decimal_mul('1234.00','2.00');
--#
SELECT decimal_mul('1234.00','2.0000');
--#
SELECT decimal_mul('1234.0000','2.000');
--#
SELECT decimal_mul('1234.0000','2');
--#
CREATE TABLE pow2(x INTEGER PRIMARY KEY, v TEXT);
--#
WITH RECURSIVE c(x,v) AS (
    VALUES(0,'1')
    UNION ALL
    SELECT x+1, decimal_mul(v,'2') FROM c WHERE x+1<=971
  ) INSERT INTO pow2(x,v) SELECT x, v FROM c;
--#
WITH RECURSIVE c(x,v) AS (
    VALUES(-1,'0.5')
    UNION ALL
    SELECT x-1, decimal_mul(v,'0.5') FROM c WHERE x-1>=-1075
  ) INSERT INTO pow2(x,v) SELECT x, v FROM c;
--#
WITH c(n) AS (SELECT ieee754_from_blob(x'0000000000000001'))
SELECT decimal_mul(ieee754_mantissa(c.n),pow2.v)
  FROM pow2, c WHERE pow2.x=ieee754_exponent(c.n);
--#
WITH c(n) AS (SELECT ieee754_from_blob(x'0000000000000001'))
SELECT decimal(c.n) FROM c;
--#
WITH c(n) AS (SELECT ieee754_from_blob(x'7fefffffffffffff'))
SELECT decimal_mul(ieee754_mantissa(c.n),pow2.v)
  FROM pow2, c WHERE pow2.x=ieee754_exponent(c.n);
--#
SELECT ieee754(ieee754_from_blob(x'0000000000000001'));
--#
SELECT ieee754(ieee754_from_blob(x'7fefffffffffffff'));
--#
SELECT printf('%.8e',ieee754_from_blob(x'0000000000000001'));
--#
SELECT printf('%.8e',ieee754_from_blob(x'ffefffffffffffff'));
--#
CREATE TABLE t3(
    a INTEGER PRIMARY KEY AUTOINCREMENT,
    b INT DEFAULT 12345 UNIQUE NOT NULL CHECK( b>=0 AND b<99999 ),
    c VARCHAR(123,456) DEFAULT 'hello' NOT NULL ON CONFLICT REPLACE,
    d REAL,
    e FLOATING POINT(5,10) DEFAULT 4.36,
    f NATIONAL CHARACTER(15) COLLATE RTRIM,
    g LONG INTEGER DEFAULT( 3600*12 )
  );
--#
INSERT INTO t3 VALUES(null, 5, 'row1', '5.25', 'xyz', 321, '432');
--#
SELECT a, typeof(a), b, typeof(b), c, typeof(c), 
         d, typeof(d), e, typeof(e), f, typeof(f),
         g, typeof(g) FROM t3;
--#
INSERT INTO t3 DEFAULT VALUES;
--#
CREATE TABLE t300(
    a INT DEFAULT 2147483647,
    b INT DEFAULT 2147483648,
    c INT DEFAULT +9223372036854775807,
    d INT DEFAULT -2147483647,
    e INT DEFAULT -2147483648,
    f INT DEFAULT -9223372036854775808,
    g INT DEFAULT (-(-9223372036854775808)),
    h INT DEFAULT (-(-9223372036854775807))
  );
--#
INSERT INTO t300 DEFAULT VALUES;
--#
SELECT * FROM t300;
--#
CREATE TABLE t1(a TEXT, b TEXT DEFAULT(99));
--#
UPDATE sqlite_master SET sql='CREATE TABLE t1(a TEXT, b TEXT DEFAULT(:xyz))';
--#
INSERT INTO t1(a) VALUES('xyzzy');
--#
SELECT a, quote(b) FROM t1;
--#
CREATE TABLE t2(a TEXT, b TEXT DEFAULT(:xyz));
--#
CREATE TABLE t2(a TEXT, b TEXT DEFAULT(abs(:xyz)));
--#
CREATE TABLE t2(a TEXT, b TEXT DEFAULT(98+coalesce(5,:xyz)));
--#
CREATE TABLE t1 (a,b DEFAULT(random() NOTNULL IN (RAISE(IGNORE),2,3)));
--#
INSERT INTO t1(a) VALUES(1);
--#
CREATE TABLE Table0 (Col0 DEFAULT (RAISE(IGNORE) )  ) ;
--#
INSERT INTO Table0 DEFAULT VALUES ;
--#
CREATE TABLE t1(
        a INTEGER,
        b BLOB DEFAULT x'6869'
      );
--#
SELECT * from t1;
--#
CREATE TABLE t2(
      x INTEGER,
      y INTEGER DEFAULT NULL
    );
--#
INSERT INTO t2(x) VALUES(1);
--#
CREATE TABLE t4(c DEFAULT 'abc');
--#
PRAGMA table_info(t4);
--#
INSERT INTO t4 DEFAULT VALUES;
--#
CREATE TABLE t3(
      x INTEGER,
      y INTEGER DEFAULT (max(x,5))
    )
--#
CREATE TABLE t1(a INT UNIQUE, b INT);
--#
INSERT INTO t1(a,b) VALUES('1','2');
--#
SELECT * FROM t1 WHERE a='1' AND b='2';
--#
DELETE FROM t1 WHERE a='1' AND b='2';
--#
CREATE TABLE t11(a INTEGER PRIMARY KEY, b INT);
--#
WITH RECURSIVE cnt(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM cnt WHERE x<20)
    INSERT INTO t11(a,b) SELECT x, (x*17)%100 FROM cnt;
--#
SELECT * FROM t11;
--#
DELETE FROM t11 AS xyz
   WHERE EXISTS(SELECT 1 FROM t11 WHERE t11.a>xyz.a AND t11.b<=xyz.b);
--#
CREATE TABLE t0(vkey INTEGER, pkey INTEGER,c1 INTEGER);
--#
INSERT INTO t0 VALUES(2,1,-20),(2,2,NULL),(2,3,0),(8,4,95);
--#
DELETE FROM t0 WHERE NOT (
    (t0.vkey <= t0.c1) AND
    (t0.vkey <> (SELECT vkey FROM t0 ORDER BY vkey LIMIT 1 OFFSET 2))
  );
--#
SELECT * FROM t0;
--#
DELETE FROM test1
--#
DELETE FROM sqlite_master
--#
CREATE TABLE table1(f1 int, f2 int)
--#
INSERT INTO table1 VALUES(1,2)
--#
INSERT INTO table1 VALUES(2,4)
--#
INSERT INTO table1 VALUES(3,8)
--#
INSERT INTO table1 VALUES(4,16)
--#
SELECT * FROM table1 ORDER BY f1
--#
DELETE FROM table1 WHERE f1=3
--#
CREATE INDEX index1 ON table1(f1)
--#
PRAGMA count_changes=on
--#
EXPLAIN DELETE FROM table1 WHERE f1=3
--#
DELETE FROM 'table1' WHERE f1=3
--#
DELETE FROM table1 WHERE f1=2
--#
CREATE TABLE table2(f1 int, f2 int)
--#
DELETE FROM table2 WHERE f3=5
--#
DELETE FROM table2 WHERE xyzzy(f1+4)
--#
DELETE FROM table1
--#
SELECT count(*) FROM table1
--#
PRAGMA count_changes=off
--#
SELECT f1 FROM table1 ORDER BY f1
--#
BEGIN; DELETE FROM table1
--#
DELETE FROM table2
--#
SELECT count(*) FROM table2
--#
SELECT f1 FROM table1 WHERE f1<10 ORDER BY f1
--#
SELECT f1 FROM table2 WHERE f1<10 ORDER BY f1
--#
DELETE FROM table1 WHERE f1>7
--#
DELETE FROM table2 WHERE f1>7
--#
SELECT f1 FROM table2 ORDER BY f1
--#
SELECT f1 FROM table1
--#
INSERT INTO table1 VALUES(2,3)
--#
SELECT f1 FROM table2
--#
INSERT INTO table2 VALUES(2,3)
--#
INSERT INTO t3 SELECT a+1 FROM t3;
--#
INSERT INTO t3 SELECT a+2 FROM t3;
--#
CREATE TABLE cnt(del);
--#
INSERT INTO cnt VALUES(0);
--#
CREATE TRIGGER r1 AFTER DELETE ON t3 FOR EACH ROW BEGIN
        UPDATE cnt SET del=del+1;
      END;
--#
DELETE FROM t3 WHERE a<2;
--#
SELECT * FROM cnt;
--#
CREATE TABLE t4 AS SELECT * FROM t3;
--#
PRAGMA count_changes=ON;
--#
DELETE FROM t3
--#
PRAGMA count_changes=OFF;
--#
INSERT INTO t3 VALUES(123);
--#
CREATE TABLE t6(c, d);
--#
INSERT INTO t5 VALUES(1, 2);
--#
INSERT INTO t5 VALUES(3, 4);
--#
INSERT INTO t5 VALUES(5, 6);
--#
INSERT INTO t6 VALUES('a', 'b');
--#
INSERT INTO t6 VALUES('c', 'd');
--#
CREATE INDEX i5 ON t5(a);
--#
CREATE INDEX i6 ON t6(c);
--#
DELETE FROM t5;
--#
DELETE FROM t3 WHERE 1;
--#
DELETE FROM t3 WHERE a<100;
--#
SELECT t5.rowid AS r, c, d FROM t5, t6 ORDER BY a
--#
DELETE FROM t5
--#
DELETE FROM t5 WHERE rowid = 2
--#
DELETE FROM t5 WHERE rowid = 1
--#
DELETE FROM t5 WHERE rowid = 3
--#
CREATE TABLE q(s string, id string, constraint pk_q primary key(id));
--#
INSERT INTO q(s,id) VALUES('hello','id.1');
--#
INSERT INTO q(s,id) VALUES('goodbye','id.2');
--#
INSERT INTO q(s,id) VALUES('again','id.3');
--#
SELECT * FROM q;
--#
SELECT * FROM q WHERE id='id.1';
--#
INSERT INTO t2 VALUES(5, 6);
--#
DELETE FROM q WHERE rowid=1
--#
SELECT CASE WHEN c = 5 THEN b ELSE NULL END AS b, c, d FROM t1, t2
--#
CREATE TABLE t1(x integer primary key);
--#
INSERT INTO t1 SELECT x+2 FROM t1;
--#
INSERT INTO t1 SELECT x+4 FROM t1;
--#
INSERT INTO t1 SELECT x+8 FROM t1;
--#
INSERT INTO t1 SELECT x+16 FROM t1;
--#
INSERT INTO t1 SELECT x+32 FROM t1;
--#
INSERT INTO t1 SELECT x+64 FROM t1;
--#
INSERT INTO t1 SELECT x+128 FROM t1;
--#
INSERT INTO t1 SELECT x+256 FROM t1;
--#
INSERT INTO t1 SELECT x+512 FROM t1;
--#
INSERT INTO t1 SELECT x+1024 FROM t1;
--#
INSERT INTO t1 SELECT x+2048 FROM t1;
--#
INSERT INTO t1 SELECT x+4096 FROM t1;
--#
INSERT INTO t1 SELECT x+8192 FROM t1;
--#
INSERT INTO t1 SELECT x+16384 FROM t1;
--#
INSERT INTO t1 SELECT x+32768 FROM t1;
--#
INSERT INTO t1 SELECT x+65536 FROM t1;
--#
INSERT INTO t1 SELECT x+131072 FROM t1;
--#
INSERT INTO t1 SELECT x+262144 FROM t1;
--#
DELETE FROM t1 WHERE x%2==0;
--#
INSERT INTO t1 VALUES(1, 0);
--#
INSERT INTO t1 VALUES(2, 1);
--#
INSERT INTO t1 VALUES(3, 0);
--#
INSERT INTO t1 VALUES(4, 1);
--#
INSERT INTO t1 VALUES(5, 0);
--#
INSERT INTO t1 VALUES(6, 1);
--#
INSERT INTO t1 VALUES(7, 0);
--#
INSERT INTO t1 VALUES(8, 1);
--#
DELETE FROM t1 WHERE y=1;
--#
SELECT x FROM t1;
--#
INSERT INTO t1 VALUES(1, 0, randomblob(200));
--#
INSERT INTO t1 VALUES(2, 1, randomblob(200));
--#
INSERT INTO t1 VALUES(3, 0, randomblob(200));
--#
INSERT INTO t1 VALUES(4, 1, randomblob(200));
--#
INSERT INTO t1 VALUES(5, 0, randomblob(200));
--#
INSERT INTO t1 VALUES(6, 1, randomblob(200));
--#
INSERT INTO t1 VALUES(7, 0, randomblob(200));
--#
INSERT INTO t1 VALUES(8, 1, randomblob(200));
--#
CREATE TABLE t1(a, b, PRIMARY KEY(a, b)) WITHOUT ROWID;
--#
INSERT INTO t1 VALUES(2, 4);
--#
INSERT INTO t1 VALUES(1, 5);
--#
DELETE FROM t1 WHERE a=1;
--#
SELECT printf('(%d)',changes());
--#
WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
     INSERT INTO t1(a,b) SELECT x, x+1 FROM c;
--#
CREATE INDEX i1a ON t1(a);
--#
INSERT INTO t1 VALUES(1, 'one', 'i');
--#
INSERT INTO t1 VALUES(2, 'two', 'ii');
--#
INSERT INTO t1 VALUES(3, 'three', 'iii');
--#
INSERT INTO t1 VALUES(4, 'four', 'iv');
--#
INSERT INTO t1 VALUES(5, 'one', 'i');
--#
INSERT INTO t1 VALUES(6, 'two', 'ii');
--#
INSERT INTO t1 VALUES(7, 'three', 'iii');
--#
INSERT INTO t1 VALUES(8, 'four', 'iv');
--#
DELETE FROM t1 WHERE a='two' OR b='iv';
--#
SELECT i FROM t1 ORDER BY i;
--#
CREATE TABLE t4(col0, col1);
--#
INSERT INTO "t4" VALUES(14, 'abcde');
--#
CREATE INDEX idx_t4_0 ON t4 (col1, col0);
--#
CREATE INDEX idx_t4_3 ON t4 (col0);
--#
DELETE FROM t4 WHERE col0=69 OR col0>7;
--#
CREATE TABLE t4(col0, col1, pk PRIMARY KEY) WITHOUT ROWID;
--#
INSERT INTO t4 VALUES(14, 'abcde','xyzzy');
--#
CREATE INDEX x1 ON t1(b, c);
--#
INSERT INTO t1(a,b,c) VALUES(1, 1, zeroblob(80));
--#
INSERT INTO t1(a,b,c) SELECT a+1, 1, c FROM t1;
--#
INSERT INTO t1(a,b,c) SELECT a+2, 1, c FROM t1;
--#
INSERT INTO t1(a,b,c) SELECT a+10, 2, c FROM t1 WHERE b=1;
--#
INSERT INTO t1(a,b,c) SELECT a+20, 3, c FROM t1 WHERE b=1;
--#
PRAGMA reverse_unordered_selects = ON;
--#
DELETE FROM t1 WHERE b=2;
--#
SELECT a FROM t1 WHERE b=2;
--#
CREATE TABLE t2(x INT);
--#
INSERT INTO t2(x) VALUES(1),(2),(3),(4),(5);
--#
DELETE FROM t2 WHERE EXISTS(SELECT 1 FROM t2 AS v WHERE v.x=t2.x-1);
--#
DELETE FROM t2 WHERE EXISTS(SELECT 1 FROM t2 AS v WHERE v.x=t2.x+1);
--#
CREATE TABLE t3(id INT PRIMARY KEY, a, b) WITHOUT ROWID;
--#
INSERT INTO t3 VALUES(2, 2, 2);
--#
INSERT INTO t3 VALUES(3, 3, 3);
--#
INSERT INTO t3 VALUES(4, 4, 1);
--#
DELETE FROM t3 WHERE a=4 OR b=1;
--#
CREATE TABLE t4(a PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE INDEX t4i ON t4(b);
--#
INSERT INTO t4 VALUES(1, 'hello');
--#
INSERT INTO t4 VALUES(2, 'world');
--#
CREATE TABLE t5(a PRIMARY KEY, b) WITHOUT ROWID;
--#
CREATE INDEX t5i ON t5(b);
--#
INSERT INTO t5 VALUES(1, 'hello');
--#
INSERT INTO t5 VALUES(3, 'world');
--#
UPDATE sqlite_master SET rootpage = (
    SELECT rootpage FROM sqlite_master WHERE name = 't5'
  ) WHERE name = 't4';
--#
DELETE FROM t4 WHERE b='world'
--#
INSERT INTO t3 VALUES(7, 8, 9);
--#
CREATE TRIGGER t3t BEFORE DELETE ON t3 BEGIN
    DELETE FROM t3 WHERE id=old.id+3;
  END;
--#
DELETE FROM t3 WHERE a IN(2, 5, 8);
--#
DROP TRIGGER t3t;
--#
CREATE TRIGGER t3t BEFORE DELETE ON t3 BEGIN
    DELETE FROM t3 WHERE id=old.id;
  END;
--#
WITH s(i) AS ( VALUES(1) UNION ALL SELECT i+1 FROM s WHERE i<1000 )
    INSERT INTO x1 SELECT randomblob(100), randomblob(100) FROM s;
--#
UPDATE x1 SET a=randomblob(101)
--#
UPDATE x1 SET a=randomblob(102)
--#
CREATE INDEX i1 ON t1(b ASC);
--#
CREATE INDEX i2 ON t1(a DESC);
--#
INSERT INTO t1 VALUES(2,2);
--#
INSERT INTO t1 SELECT a+2, a+2 FROM t1;
--#
INSERT INTO t1 SELECT a+4, a+4 FROM t1;
--#
SELECT b FROM t1 WHERE a>3 AND a<7;
--#
SELECT a FROM t1 WHERE b>3 AND b<7;
--#
SELECT b FROM t1 WHERE a>=3 AND a<7;
--#
SELECT b FROM t1 WHERE a>3 AND a<=7;
--#
SELECT b FROM t1 WHERE a>=3 AND a<=7;
--#
SELECT a FROM t1 WHERE b>=3 AND b<=7;
--#
CREATE TABLE t2(a INT, b TEXT, c BLOB, d REAL);
--#
CREATE INDEX i3 ON t2(a ASC, b DESC, c ASC);
--#
CREATE INDEX i4 ON t2(b DESC, a ASC, d DESC);
--#
INSERT INTO t2 VALUES(1,'one',x'31',1.0);
--#
INSERT INTO t2 VALUES(2,'two',x'3232',2.0);
--#
INSERT INTO t2 VALUES(3,'three',x'333333',3.0);
--#
INSERT INTO t2 VALUES(4,'four',x'34343434',4.0);
--#
INSERT INTO t2 VALUES(5,'five',x'3535353535',5.0);
--#
INSERT INTO t2 VALUES(6,'six',x'363636363636',6.0);
--#
INSERT INTO t2 VALUES(2,'two',x'323232',2.1);
--#
INSERT INTO t2 VALUES(2,'zwei',x'3232',2.2);
--#
INSERT INTO t2 VALUES(2,NULL,NULL,2.3);
--#
SELECT d FROM t2 ORDER BY a;
--#
SELECT d FROM t2 WHERE a>=2 ORDER BY a;
--#
SELECT d FROM t2 WHERE a>2 ORDER BY a;
--#
SELECT d FROM t2 WHERE a=2 AND b>'two';
--#
SELECT d FROM t2 WHERE a=2 AND b>='two';
--#
SELECT d FROM t2 WHERE a=2 AND b<'two';
--#
SELECT d FROM t2 WHERE a=2 AND b<='two';
--#
CREATE INDEX t3i1 ON t3(a DESC, b ASC, c DESC, d ASC);
--#
INSERT INTO t3 VALUES(0,0,0,0);
--#
INSERT INTO t3 VALUES(0,0,0,1);
--#
INSERT INTO t3 VALUES(0,0,1,0);
--#
INSERT INTO t3 VALUES(0,0,1,1);
--#
INSERT INTO t3 VALUES(0,1,0,0);
--#
INSERT INTO t3 VALUES(0,1,0,1);
--#
INSERT INTO t3 VALUES(0,1,1,0);
--#
INSERT INTO t3 VALUES(0,1,1,1);
--#
INSERT INTO t3 VALUES(1,0,0,0);
--#
INSERT INTO t3 VALUES(1,0,0,1);
--#
INSERT INTO t3 VALUES(1,0,1,0);
--#
INSERT INTO t3 VALUES(1,0,1,1);
--#
INSERT INTO t3 VALUES(1,1,0,0);
--#
INSERT INTO t3 VALUES(1,1,0,1);
--#
INSERT INTO t3 VALUES(1,1,1,0);
--#
INSERT INTO t3 VALUES(1,1,1,1);
--#
CREATE INDEX i1 ON t1(a ASC, b DESC, c ASC);
--#
INSERT INTO t1 VALUES(1,1,0);
--#
INSERT INTO t1 VALUES(1,2,1);
--#
INSERT INTO t1 VALUES(1,3,4);
--#
PRAGMA legacy_file_format=OFF
--#
CREATE TABLE t1(i INTEGER PRIMARY KEY,a,b,c,d);
--#
CREATE INDEX t1i1 ON t1(a DESC, b ASC, c DESC);
--#
CREATE INDEX t1i2 ON t1(b DESC, c ASC, d DESC);
--#
INSERT INTO t1 VALUES(1, NULL, NULL, NULL, NULL);
--#
INSERT INTO t1 VALUES(2, 2, 2, 2, 2);
--#
INSERT INTO t1 VALUES(3, 3, 3, 3, 3);
--#
INSERT INTO t1 VALUES(4, 2.5, 2.5, 2.5, 2.5);
--#
INSERT INTO t1 VALUES(5, -5, -5, -5, -5);
--#
INSERT INTO t1 VALUES(6, 'six', 'six', 'six', 'six');
--#
INSERT INTO t1 VALUES(7, x'77', x'77', x'77', x'77');
--#
INSERT INTO t1 VALUES(8, 'eight', 'eight', 'eight', 'eight');
--#
INSERT INTO t1 VALUES(9, x'7979', x'7979', x'7979', x'7979');
--#
SELECT i FROM t1 ORDER BY a;
--#
SELECT i FROM t1 ORDER BY a DESC;
--#
SELECT i FROM t1 WHERE a<=x'7979';
--#
SELECT i FROM t1 WHERE a>-99;
--#
SELECT i FROM t1 WHERE a=1 AND b>0 AND b<'zzz'
--#
SELECT i FROM t1 WHERE b>0 AND b<'zzz'
--#
SELECT i FROM t1 WHERE a=1 AND b>-9999 AND b<x'ffffffff'
--#
SELECT i FROM t1 WHERE b>-9999 AND b<x'ffffffff'
--#
UPDATE t1 SET a=2 WHERE i<6;
--#
SELECT i FROM t1 WHERE a IN (1,2) AND b>0 AND b<'zzz';
--#
UPDATE t1 SET b=2;
--#
INSERT INTO t1 VALUES(randstr(1000,1000));
--#
INSERT INTO t1 SELECT * FROM t1;
--#
CREATE TABLE t2 AS SELECT x AS a, x AS b FROM t1;
--#
CREATE INDEX t2i1 ON t2(b);
--#
CREATE UNIQUE INDEX i1 ON t1(b, c);
--#
CREATE UNIQUE INDEX i2 ON t1(d COLLATE nocase);
--#
CREATE TABLE t2(x INTEGER PRIMARY KEY, y);
--#
CREATE TABLE t3(c1 PRIMARY KEY NOT NULL, c2 NOT NULL);
--#
CREATE INDEX i3 ON t3(c2);
--#
CREATE TABLE t4(a, b NOT NULL, c NOT NULL, d NOT NULL);
--#
CREATE UNIQUE INDEX t4i1 ON t4(b, c);
--#
CREATE UNIQUE INDEX t4i2 ON t4(d COLLATE nocase);
--#
CREATE INDEX i2 ON t1(b COLLATE nocase, c COLLATE nocase);
--#
INSERT INTO t1 VALUES('A', 'B', 'C');
--#
SELECT (SELECT DISTINCT o.a FROM t1 AS i) FROM t1 AS o ORDER BY rowid;
--#
CREATE TABLE t1(a INTEGER);
--#
INSERT INTO t2
    SELECT DISTINCT
      CASE a WHEN 1 THEN x'0000000000'
             WHEN 2 THEN zeroblob(5)
             ELSE 'xyzzy' END
      FROM t1;
--#
SELECT quote(x) FROM t2 ORDER BY 1;
--#
INSERT INTO t1(x) VALUES(3),(1),(5),(2),(6),(4),(5),(1),(3);
--#
CREATE INDEX t1x ON t1(x DESC);
--#
SELECT DISTINCT x FROM t1 ORDER BY x ASC;
--#
SELECT DISTINCT x FROM t1 ORDER BY x DESC;
--#
SELECT DISTINCT x FROM t1 ORDER BY x;
--#
DROP INDEX t1x;
--#
CREATE INDEX t1x ON t1(x ASC);
--#
CREATE TABLE jjj(x);
--#
SELECT (SELECT 'mmm' UNION SELECT DISTINCT max(name) ORDER BY 1) 
    FROM sqlite_master;
--#
CREATE TABLE nnn(x);
--#
CREATE TABLE t3(a INTEGER PRIMARY KEY);
--#
CREATE TABLE t5(y);
--#
INSERT INTO t5 VALUES(1), (2), (2);
--#
INSERT INTO t4 VALUES(2);
--#
WITH t2(b) AS (
    SELECT DISTINCT y FROM t5 ORDER BY y
  )
  SELECT * FROM 
    t4 CROSS JOIN t3 CROSS JOIN t1 
  WHERE (t1.a=t3.a) AND (SELECT count(*) FROM t2 AS y WHERE t4.x!='abc')=t1.a
--#
CREATE TABLE person ( pid INT) ;
--#
CREATE UNIQUE INDEX idx ON person ( pid ) WHERE pid == 1;
--#
INSERT INTO person VALUES (1), (10), (10);
--#
SELECT DISTINCT pid FROM person where pid = 10;
--#
INSERT INTO t1 VALUES('a', 'b');
--#
INSERT INTO t1 VALUES('a', 'c');
--#
INSERT INTO t1 VALUES('b', 'a');
--#
INSERT INTO t1 VALUES('b', 'c');
--#
INSERT INTO t1 VALUES('A', 'A');
--#
INSERT INTO t1 VALUES('B', 'B');
--#
SELECT DISTINCT a, b FROM t1 ORDER BY a, b
--#
SELECT DISTINCT a COLLATE nocase, b COLLATE nocase FROM t1 
    ORDER BY a COLLATE nocase, b COLLATE nocase
--#
SELECT  DISTINCT
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1
  ORDER  BY
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x';
--#
EXPLAIN
  SELECT  DISTINCT
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1,  1,  1,  1,  1,  1,
    1,  1,  1,  1,  1
  ORDER  BY
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x','x','x','x','x','x','x',
   'x','x','x','x';
--#
EXPLAIN  CREATE  TABLE t2 AS  SELECT  DISTINCT ':memory:', 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7 ORDER  BY '%J%j%w%s', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', '%J%j%w%s', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 42e-300, 'unixepoch', 'unixepoch', 'unixepoch' LIMIT 0xda;
--#
CREATE  TABLE t0 AS  SELECT  DISTINCT 0xda, 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 0xda-0xda-42e-300, 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0', 'lit0' ORDER  BY '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%Y-%m-%d', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', 'lit0', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', 'auto', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', ':memory:', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '%%', '';
--#
SELECT count(*) FROM t0;
--#
CREATE  TABLE t2 AS  SELECT  DISTINCT ':memory:', 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 0.0*7/0, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7 ORDER  BY '%J%j%w%s', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', '%J%j%w%s', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 'unixepoch', 42e-300, 'unixepoch', 'unixepoch', 'unixepoch' LIMIT 0xda;
--#
DROP INDEX IF EXISTS i1
--#
CREATE TABLE t3(a INTEGER, b INTEGER, c, UNIQUE(a,b));
--#
INSERT INTO t3 VALUES
        (null, null, 1),
        (null, null, 2),
        (null, 3, 4),
        (null, 3, 5),
        (6, null, 7),
        (6, null, 8);
--#
SELECT DISTINCT a, b FROM t3 ORDER BY +a, +b;
--#
EXPLAIN SELECT DISTINCT a, b FROM t3 ORDER BY +a, +b;
--#
CREATE TABLE t1(x INTEGER PRIMARY KEY);
--#
INSERT INTO t1 VALUES(0),(1),(2);
--#
CREATE TABLE t2 AS
     SELECT DISTINCT a.x AS aa, b.x AS bb
      FROM t1 a, t1 b;
--#
SELECT *, '|' FROM t2 ORDER BY aa, bb;
--#
CREATE TABLE t2 AS
     SELECT DISTINCT a.x AS aa, b.x AS bb
       FROM t1 a, t1 b
      WHERE a.x IN t1 AND b.x IN t1;
--#
CREATE TABLE t102 (i0 TEXT UNIQUE NOT NULL);
--#
INSERT INTO t102 VALUES ('0'),('1'),('2');
--#
CREATE TABLE t2 AS
    SELECT DISTINCT * 
    FROM t102 AS t0 
    JOIN t102 AS t4 ON (t2.i0 IN t102)
    NATURAL JOIN t102 AS t3
    JOIN t102 AS t1 ON (t0.i0 IN t102)
    JOIN t102 AS t2 ON (t2.i0=+t0.i0 OR (t0.i0<>500 AND t2.i0=t1.i0));
--#
SELECT *, '|' FROM t2 ORDER BY 1, 2, 3, 4, 5;
--#
CREATE TABLE t4(a,b,c,d,e,f,g,h,i,j);
--#
INSERT INTO t4 VALUES(0,1,2,3,4,5,6,7,8,9);
--#
INSERT INTO t4 SELECT * FROM t4;
--#
CREATE INDEX t4x ON t4(c,d,e);
--#
SELECT DISTINCT a,b,c FROM t4 WHERE a=0 AND b=1;
--#
SELECT DISTINCT a,b,c,d FROM t4 WHERE a=0 AND b=1;
--#
SELECT DISTINCT d,a,b,c FROM t4 WHERE a=0 AND b=1;
--#
SELECT DISTINCT a,b,c,d,e FROM t4 WHERE a=0 AND b=1;
--#
SELECT DISTINCT a,b,c,d,e,f FROM t4 WHERE a=0 AND b=1;
--#
CREATE TABLE t5(a INT, b INT);
--#
CREATE UNIQUE INDEX t5x ON t5(a+b);
--#
INSERT INTO t5(a,b) VALUES(0,0),(1,0),(1,1),(0,3);
--#
CREATE TEMP TABLE out AS SELECT DISTINCT a+b FROM t5;
--#
SELECT * FROM out ORDER BY 1;
--#
CREATE TABLE t6a(x INTEGER PRIMARY KEY);
--#
INSERT INTO t6a VALUES(1);
--#
CREATE TABLE t6b(y INTEGER PRIMARY KEY);
--#
INSERT INTO t6b VALUES(2),(3);
--#
SELECT DISTINCT x, x FROM t6a, t6b;
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE (i+1)<200
  )
  INSERT INTO t7 SELECT i/100, i/50, i FROM s;
--#
SELECT DISTINCT a, b FROM t7;
--#
SELECT DISTINCT a, b+1 FROM t7;
--#
CREATE INDEX i7 ON t7(a, b+1);
--#
CREATE TABLE t8(a, b, c);
--#
WITH s(i) AS (
    SELECT 1 UNION ALL SELECT i+1 FROM s WHERE (i+1)<100
  )
  INSERT INTO t8 SELECT i/40, i/20, i/40 FROM s;
--#
SELECT DISTINCT a, b, c FROM t8;
--#
SELECT DISTINCT a, b, c FROM t8 WHERE b=3;
--#
CREATE INDEX i8 ON t8(a, c);
--#
CREATE TABLE t9(v);
--#
INSERT INTO t9 VALUES 
    ('abcd'), ('Abcd'), ('aBcd'), ('ABcd'), ('abCd'), ('AbCd'), ('aBCd'), 
    ('ABCd'), ('abcD'), ('AbcD'), ('aBcD'), ('ABcD'), ('abCD'), ('AbCD'), 
    ('aBCD'), ('ABCD'),
    ('wxyz'), ('Wxyz'), ('wXyz'), ('WXyz'), ('wxYz'), ('WxYz'), ('wXYz'), 
    ('WXYz'), ('wxyZ'), ('WxyZ'), ('wXyZ'), ('WXyZ'), ('wxYZ'), ('WxYZ'), 
    ('wXYZ'), ('WXYZ');
--#
SELECT DISTINCT v COLLATE NOCASE, v FROM t9 ORDER BY +v;
--#
CREATE INDEX i9 ON t9(v COLLATE NOCASE, v);
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<49)
    INSERT INTO t1(b) SELECT x/10 - 1 FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(-1) UNION ALL SELECT x+1 FROM c WHERE x<19)
    INSERT INTO t2(x,y) SELECT x, 1 FROM c;
--#
SELECT DISTINCT y FROM t1, t2 WHERE b=x AND b<>-1;
--#
WITH RECURSIVE c(x) AS (VALUES(0) UNION ALL SELECT x+1 FROM c WHERE x<49)
    INSERT INTO t1(b) SELECT -(x/10 - 1) FROM c;
--#
WITH RECURSIVE c(x) AS (VALUES(-1) UNION ALL SELECT x+1 FROM c WHERE x<19)
    INSERT INTO t2(x,y) SELECT -x, 1 FROM c;
--#
SELECT DISTINCT y FROM t1, t2 WHERE b=x AND b<>1 ORDER BY y DESC;
--#
CREATE INDEX t1a ON t1(a, b);
--#
-- Lots of rows of (1, 'no'), followed by a single (1, 'yes').
  WITH RECURSIVE c(x) AS (VALUES(1) UNION ALL SELECT x+1 FROM c WHERE x<100)
    INSERT INTO t1(a, b) SELECT 1, 'no' FROM c;
--#
INSERT INTO t1(a, b) VALUES(1, 'yes');
--#
CREATE TABLE t2(x PRIMARY KEY);
--#
INSERT INTO t2 VALUES('yes');
--#
SELECT DISTINCT a FROM t1, t2 WHERE x=b;
--#
CREATE TABLE t0 (c0, c1, c2, PRIMARY KEY (c0, c1));
--#
CREATE TABLE t1 (c2);
--#
INSERT INTO t0(c2) VALUES (0),(1),(3),(4),(5),(6),(7),(8),(9),(10),(11);
--#
INSERT INTO t0(c1) VALUES ('a');
--#
INSERT INTO t1(c2) VALUES (0);
--#
SELECT DISTINCT t0.c0, t1._rowid_, t0.c1 FROM t1 CROSS JOIN t0 ORDER BY t0.c0;
--#
CREATE INDEX t2ab ON t2(a, b);
--#
WITH c(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM c WHERE i<64)
    INSERT INTO t2 SELECT 'one', i%2, 'one' FROM c;
--#
WITH c(i) AS (SELECT 1 UNION ALL SELECT i+1 FROM c WHERE i<64)
    INSERT INTO t2 SELECT 'two', i%2, 'two' FROM c;
--#
CREATE TABLE t3(x INTEGER PRIMARY KEY);
--#
SELECT DISTINCT a, b, x FROM t3 CROSS JOIN t2 ORDER BY a, +b;
--#
CREATE TABLE t0 (c0, c1 NOT NULL DEFAULT 1, c2, PRIMARY KEY (c0, c1));
--#
INSERT INTO t0(c2) VALUES (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL), (NULL);
--#
INSERT INTO t0(c2) VALUES('a');
--#
SELECT DISTINCT * FROM t0 WHERE NULL IS t0.c0;
--#
SELECT DISTINCT * FROM t0 WHERE NULL IS c0;
--#
CREATE TABLE t1(a, b COLLATE RTRIM);
--#
INSERT INTO t1 VALUES(1, ''), (2, ' '), (3, '  ');
--#
SELECT b FROM t1 UNION SELECT 1;
--#
CREATE TABLE cnt(a);
--#
WITH RECURSIVE cnt2(x) AS (
    VALUES(1) UNION ALL SELECT x+1 FROM cnt2 WHERE x<50
  )
  INSERT INTO cnt SELECT x FROM cnt2;
--#
SELECT DISTINCT abs(random())%5 AS r FROM cnt ORDER BY r;
--#
SELECT abs(random())%5 AS r FROM cnt GROUP BY 1 ORDER BY 1;
--#
SELECT a FROM cnt WHERE a>45 GROUP BY 1;
--#
CREATE TABLE t0(a TEXT); INSERT INTO t0 VALUES('abcd');
--#
CREATE TABLE t1(b TEXT);
--#
CREATE TABLE t2(c TEXT);
--#
CREATE TABLE t3(d TEXT); INSERT INTO t3 VALUES('wxyz');
--#
CREATE VIEW  v4(e) AS SELECT (SELECT t2.c FROM t0, t1 GROUP BY 1) FROM t2;
--#
SELECT v4.e FROM t3 LEFT JOIN v4 ON true GROUP BY 1;
--#
DROP VIEW v4;
--#
CREATE VIEW  v4(e) AS SELECT (SELECT t2.c COLLATE nocase FROM t0, t1 GROUP BY 1) FROM t2;
--#
CREATE VIEW  v4(e) AS SELECT (SELECT unlikely(t2.c COLLATE nocase) FROM t0, t1 GROUP BY 1) FROM t2;
--#
SELECT 11 = (
                SELECT b
                  FROM (
                         SELECT a AS b
                           FROM dual
                           LEFT JOIN (SELECT 22 AS a FROM dual)
                       )
                 GROUP BY b, b
              );
--#
CREATE TABLE t2(d, e, f);
--#
INSERT INTO t1 VALUES (1, 1, 1);
--#
INSERT INTO t1 VALUES (2, 2, 2);
--#
INSERT INTO t1 VALUES (3, 3, 3);
--#
INSERT INTO t1 VALUES (4, 1, 4);
--#
INSERT INTO t1 VALUES (5, 2, 1);
--#
INSERT INTO t1 VALUES (5, 3, 2);
--#
INSERT INTO t1 VALUES (4, 1, 3);
--#
INSERT INTO t1 VALUES (3, 2, 4);
--#
INSERT INTO t1 VALUES (2, 3, 1);
--#
INSERT INTO t1 VALUES (1, 1, 2);
--#
INSERT INTO t2 VALUES('a', 'a', 'a');
--#
INSERT INTO t2 VALUES('b', 'b', 'b');
--#
INSERT INTO t2 VALUES('c', 'c', 'c');
--#
CREATE INDEX t1bc ON t1(b, c);
--#
SELECT a, count(DISTINCT b) FROM t1 GROUP BY a;
--#
INSERT INTO t1 VALUES(1, 'A', 1);
--#
INSERT INTO t1 VALUES(2, 'A', 2);
--#
INSERT INTO t1 VALUES(1, 'B', 1);
--#
INSERT INTO t1 VALUES(2, 'B', 2);
--#
INSERT INTO t1 VALUES(3, 'B', 3);
--#
INSERT INTO t1 VALUES(NULL, 'B', NULL);
--#
INSERT INTO t1 VALUES(NULL, 'C', NULL);
--#
INSERT INTO t1 VALUES('d', 'D', 'd');
--#
CREATE INDEX t2def ON t2(d, e, f);
--#
INSERT INTO t2 VALUES(1, 1, 'a');
--#
INSERT INTO t2 VALUES(1, 2, 'a');
--#
INSERT INTO t2 VALUES(1, 2, 'b');
--#
INSERT INTO t2 VALUES(1, 3, 'b');
--#
INSERT INTO t2 VALUES(1, 3, 'a');
--#
INSERT INTO t2 VALUES(2, 3, 'x');
--#
INSERT INTO t2 VALUES(2, 3, 'y');
--#
INSERT INTO t2 VALUES(2, 3, 'z');
--#
CREATE TABLE t3(x, y, z);
--#
INSERT INTO t3 VALUES(1,1,1);
--#
INSERT INTO t3 VALUES(2,2,2);
--#
CREATE INDEX t4a ON t4(a);
--#
INSERT INTO t4 VALUES(1), (2), (2), (3), (1);
--#
INSERT INTO t2 VALUES(123,456);
--#
SELECT count(DISTINCT c) FROM t1 LEFT JOIN t2;
--#
CREATE TABLE v1 ( v2 UNIQUE, v3 AS( TYPEOF ( NULL ) ) UNIQUE );
--#
SELECT COUNT ( DISTINCT TRUE ) FROM v1 GROUP BY likelihood ( v3 , 0.100000 );
--#
INSERT INTO t1 VALUES(1,3,5);
--#
SELECT count(distinct a),
           count(distinct b),
           count(distinct c),
           count(all a) FROM t1;
--#
SELECT b, count(distinct c) FROM t1 GROUP BY b
--#
INSERT INTO t1 SELECT a+1, b+3, c+5 FROM t1;
--#
INSERT INTO t1 SELECT a+2, b+6, c+10 FROM t1;
--#
INSERT INTO t1 SELECT a+4, b+12, c+20 FROM t1;
--#
SELECT count(*), count(distinct a), count(distinct b) FROM t1
--#
SELECT a, count(distinct c) FROM t1 GROUP BY a ORDER BY a
--#
SELECT count(distinct) FROM t1;
--#
SELECT string_agg(distinct a,b) FROM t1;
--#
CREATE TABLE q1(r INTEGER PRIMARY KEY, s TEXT);
--#
WITH d(a, b) AS (
    SELECT 0, '' 
      UNION ALL
    SELECT a+1, b||'.' FROM d WHERE a<10000
  )
  INSERT INTO q1 SELECT * FROM d;
--#
SELECT * FROM x1 WHERE a IN (1, -10);
--#
INSERT INTO x1 VALUES(15, val())
--#
SELECT * FROM x1 WHERE a = 15
--#
SELECT a, val() FROM x1 LIMIT 1
--#
INSERT INTO x1 VALUES(1, 'abc');
--#
SELECT * FROM x1 WHERE a=1;
--#
SELECT * FROM x1 WHERE a=-10
--#
BEGIN ; SELECT * FROM x1
--#
CREATE TABLE main.t1(a INTEGER PRIMARY KEY, b TEXT, c BLOB);
--#
CREATE TEMP TABLE t1(a INTEGER PRIMARY KEY, b TEXT, c BLOB);
--#
CREATE TABLE aux.t1(a INTEGER PRIMARY KEY, b TEXT, c BLOB);
--#
CREATE TABLE main.x1(a INTEGER PRIMARY KEY, b TEXT, c BLOB);
--#
CREATE TEMP TABLE x2(a INTEGER PRIMARY KEY, b TEXT, c BLOB);
--#
CREATE TABLE aux.x3(a INTEGER PRIMARY KEY, b TEXT, c BLOB);
--#
INSERT INTO main.t1 VALUES(1, 'main one', X'0101');
--#
INSERT INTO main.t1 VALUES(2, 'main two', X'0102');
--#
INSERT INTO main.t1 VALUES(3, 'main three', X'0103');
--#
INSERT INTO main.t1 VALUES(4, 'main four', X'0104');
--#
INSERT INTO main.t1 VALUES(5, 'main five', X'0105');
--#
INSERT INTO main.x1 VALUES(1, 'x main one', X'000101');
--#
INSERT INTO main.x1 VALUES(2, 'x main two', X'000102');
--#
INSERT INTO main.x1 VALUES(3, 'x main three', X'000103');
--#
INSERT INTO main.x1 VALUES(4, 'x main four', X'000104');
--#
INSERT INTO main.x1 VALUES(5, 'x main five', X'000105');
--#
INSERT INTO temp.t1 VALUES(1, 'temp one', X'0201');
--#
INSERT INTO temp.t1 VALUES(2, 'temp two', X'0202');
--#
INSERT INTO temp.t1 VALUES(3, 'temp three', X'0203');
--#
INSERT INTO temp.t1 VALUES(4, 'temp four', X'0204');
--#
INSERT INTO temp.t1 VALUES(5, 'temp five', X'0205');
--#
INSERT INTO temp.x2 VALUES(1, 'x temp one', X'000201');
--#
INSERT INTO temp.x2 VALUES(2, 'x temp two', X'000202');
--#
INSERT INTO temp.x2 VALUES(3, 'x temp three', X'000203');
--#
INSERT INTO temp.x2 VALUES(4, 'x temp four', X'000204');
--#
INSERT INTO temp.x2 VALUES(5, 'x temp five', X'000205');
--#
INSERT INTO aux.t1 VALUES(1, 'aux one', X'0301');
--#
INSERT INTO aux.t1 VALUES(2, 'aux two', X'0302');
--#
INSERT INTO aux.t1 VALUES(3, 'aux three', X'0303');
--#
INSERT INTO aux.t1 VALUES(4, 'aux four', X'0304');
--#
INSERT INTO aux.t1 VALUES(5, 'aux five', X'0305');
--#
INSERT INTO aux.x3 VALUES(1, 'x aux one', X'000301');
--#
INSERT INTO aux.x3 VALUES(2, 'x aux two', X'000302');
--#
INSERT INTO aux.x3 VALUES(3, 'x aux three', X'000303');
--#
INSERT INTO aux.x3 VALUES(4, 'x aux four', X'000304');
--#
INSERT INTO aux.x3 VALUES(5, 'x aux five', X'000305');
--#
INSERT INTO t1 VALUES('abcd', 152);
--#
INSERT INTO t1 VALUES(NULL, X'00010203');
--#
INSERT INTO t1 VALUES('', 154.2);
--#
CREATE TABLE t2(x PRIMARY KEY, y) WITHOUT ROWID;
--#
INSERT INTO t2 VALUES(1, 'blob');
--#
CREATE TABLE t3(a PRIMARY KEY, b, c, d, e, f, UNIQUE(e, f));
--#
INSERT INTO t3 VALUES('aaaa', 'bbbb', 'cccc', 'dddd', 'eeee', 'ffff');
--#
CREATE TABLE c1(a INTEGER PRIMARY KEY, b REFERENCES p1);
--#
INSERT INTO c1 VALUES(45, 'abc');
--#
CREATE TABLE b1(a INTEGER PRIMARY KEY, b, c UNIQUE);
--#
INSERT INTO b1 VALUES(1, '1234567890', 1);
--#
INSERT INTO b1 VALUES(2, '1234567890', 2);
--#
INSERT INTO b1 VALUES(3, '1234567890', 3);
--#
INSERT INTO b1 VALUES(4, '1234567890', 4);
--#
INSERT INTO b1 VALUES(5, '1234567890', 5);
--#
INSERT INTO b1 VALUES(6, '1234567890', 6);
--#
CREATE TABLE b2(a INTEGER PRIMARY KEY, b, c UNIQUE);
--#
INSERT INTO b2 VALUES(1, '1234567890', 1);
--#
INSERT INTO b2 VALUES(2, '1234567890', 2);
--#
INSERT INTO b2 VALUES(3, '1234567890', 3);
--#
INSERT INTO b2 VALUES(4, '1234567890', 4);
--#
INSERT INTO b2 VALUES(5, '1234567890', 5);
--#
INSERT INTO b2 VALUES(6, '1234567890', 6);
--#
CREATE TABLE b3(x INTEGER PRIMARY KEY, y TEXT, z INTEGER);
--#
INSERT INTO b3 VALUES(22, '..........', NULL);
--#
UPDATE b3 SET z = 'not null';
--#
SELECT * FROM b3;
--#
CREATE TABLE c2(i INTEGER PRIMARY KEY, j);
--#
INSERT INTO c2 VALUES(10, zeroblob(24));
--#
PRAGMA foreign_keys = ON
--#
DELETE FROM b1 WHERE a = 1
--#
DELETE FROM b1 WHERE a = 2
--#
UPDATE b1 SET c = 42 WHERE a=4
--#
UPDATE b1 SET c = 43 WHERE a=3
--#
INSERT OR REPLACE INTO b1 VALUES(10, 'abcdefghij', 5)
--#
INSERT OR REPLACE INTO b1 VALUES(11, 'abcdefghij', 6)
--#
DELETE FROM b2 WHERE a = 1
--#
DELETE FROM b2 WHERE a = 2
--#
UPDATE b2 SET c = 42 WHERE a=4
--#
UPDATE b2 SET c = 43 WHERE a=3
--#
INSERT OR REPLACE INTO b2 VALUES(10, 'abcdefghij', 5)
--#
INSERT OR REPLACE INTO b2 VALUES(11, 'abcdefghij', 6)
--#
SELECT j FROM c2
--#
UPDATE t3 SET k = 'xyz' WHERE i=1;
--#
SELECT * FROM t3 WHERE i=1;
--#
UPDATE t3 SET j = 'xyz' WHERE i=2;
--#
SELECT * FROM t3 WHERE i=2;
--#
DELETE FROM t2 WHERE b=43
--#
SELECT 1, 2, 3
--#
CREATE TABLE t2(x, y, PRIMARY KEY(x, y)) WITHOUT ROWID;
--#
CREATE TABLE p1(one PRIMARY KEY, two);
--#
CREATE TRIGGER tr_ai AFTER INSERT ON p1 BEGIN
    INSERT INTO log VALUES('insert');
  END;
--#
CREATE TRIGGER tr_bd BEFORE DELETE ON p1 BEGIN
    INSERT INTO log VALUES('delete');
  END;
--#
CREATE TRIGGER tr_au AFTER UPDATE ON p1 BEGIN
    INSERT INTO log VALUES('update');
  END;
--#
DELETE FROM p1;
--#
INSERT INTO p1 VALUES('a', 'A'), ('b', 'B'), ('c', 'C');
--#
CREATE TABLE c1(a, b, FOREIGN KEY(a) REFERENCES p1 ON DELETE SET NULL);
--#
CREATE TABLE c2(a, b, FOREIGN KEY(a) REFERENCES p1 ON DELETE SET DEFAULT);
--#
CREATE TABLE c3(a, b, FOREIGN KEY(a) REFERENCES p1 ON DELETE CASCADE);
--#
INSERT INTO c1 VALUES('a', 'aaa');
--#
INSERT INTO c2 VALUES('b', 'bbb');
--#
INSERT INTO c3 VALUES('c', 'ccc');
--#
INSERT INTO p1 VALUES('d', 'D'), ('e', 'E'), ('f', 'F');
--#
CREATE TABLE c4(a, b, FOREIGN KEY(a) REFERENCES p1 ON UPDATE SET NULL);
--#
CREATE TABLE c5(a, b, FOREIGN KEY(a) REFERENCES p1 ON UPDATE SET DEFAULT);
--#
CREATE TABLE c6(a, b, FOREIGN KEY(a) REFERENCES p1 ON UPDATE CASCADE);
--#
INSERT INTO c4 VALUES('d', 'aaa');
--#
INSERT INTO c5 VALUES('e', 'bbb');
--#
INSERT INTO c6 VALUES('f', 'ccc');
--#
SELECT * FROM c1;
--#
SELECT * FROM c2;
--#
SELECT * FROM c3;
--#
SELECT * FROM c4;
--#
SELECT * FROM c5;
--#
SELECT * FROM c6;
--#
CREATE TABLE r1(a UNIQUE, b UNIQUE);
--#
INSERT INTO r1 VALUES('i', 'i');
--#
INSERT INTO r1 VALUES('ii', 'ii');
--#
INSERT INTO r1 VALUES('iii', 'iii');
--#
INSERT INTO r1 VALUES('iv', 'iv');
--#
INSERT INTO r1 VALUES('v', 'v');
--#
INSERT INTO r1 VALUES('vi', 'vi');
--#
INSERT INTO r1 VALUES('vii', 'vii');
--#
SELECT * FROM r1 ORDER BY a;
--#
CREATE TABLE log(log);
--#
CREATE TRIGGER v1_i INSTEAD OF INSERT ON v1 BEGIN
    INSERT INTO log VALUES('insert');
  END;
--#
CREATE TRIGGER v1_u INSTEAD OF UPDATE ON v1 BEGIN
    INSERT INTO log VALUES('update'), ('update');
  END;
--#
CREATE TRIGGER v1_d INSTEAD OF DELETE ON v1 BEGIN
    INSERT INTO log VALUES('delete'), ('delete'), ('delete');
  END;
--#
INSERT INTO t1 VALUES(1, NULL);
--#
INSERT INTO t1 VALUES(2, NULL);
--#
CREATE TRIGGER AFTER UPDATE ON t1 BEGIN
    INSERT INTO t2 VALUES('a'), ('b'), ('c');
    SELECT my_changes('trigger');
  END;
--#
INSERT INTO t2 VALUES('a'), ('b');
--#
UPDATE t1 SET b = my_changes('update');
--#
INSERT INTO t1 VALUES(2, 0);
--#
CREATE TRIGGER t1_a_u AFTER UPDATE ON t1 BEGIN
    INSERT INTO log VALUES(old.b || ' -> ' || new.b || ' c = ' || changes() );
  END;
--#
INSERT INTO t2 VALUES(1), (2), (3);
--#
UPDATE t1 SET b = changes();
--#
CREATE TRIGGER t1_i BEFORE INSERT ON t1 BEGIN
    INSERT INTO t2 VALUES(new.a, new.b), (new.a, new.b);
    INSERT INTO log VALUES('t2->' || changes());
  END;
--#
CREATE TRIGGER t2_i AFTER INSERT ON t2 BEGIN
    INSERT INTO t3 VALUES(new.a, new.b), (new.a, new.b), (new.a, new.b);
    INSERT INTO log VALUES('t3->' || changes());
  END;
--#
CREATE TRIGGER t1_u AFTER UPDATE ON t1 BEGIN
    UPDATE t2 SET b=new.b WHERE a=old.a;
    INSERT INTO log VALUES('t2->' || changes());
  END;
--#
CREATE TRIGGER t2_u BEFORE UPDATE ON t2 BEGIN
    UPDATE t3 SET b=new.b WHERE a=old.a;
    INSERT INTO log VALUES('t3->' || changes());
  END;
--#
CREATE TRIGGER t1_d AFTER DELETE ON t1 BEGIN
    DELETE FROM t2 WHERE a=old.a AND b=old.b;
    INSERT INTO log VALUES('t2->' || changes());
  END;
--#
CREATE TRIGGER t2_d BEFORE DELETE ON t2 BEGIN
    DELETE FROM t3 WHERE a=old.a AND b=old.b;
    INSERT INTO log VALUES('t3->' || changes());
  END;
--#
CREATE TABLE q1(t);
--#
CREATE TABLE q2(u, v);
--#
CREATE TABLE q3(w);
--#
CREATE TRIGGER q2_insert BEFORE INSERT ON q2 BEGIN

    /* changes() returns value from previous I/U/D in callers context */
    INSERT INTO q1 VALUES('1:' || changes());

    /* changes() returns value of previous I/U/D in this context */
    INSERT INTO q3 VALUES(changes()), (2), (3);
    INSERT INTO q1 VALUES('2:' || changes());
    INSERT INTO q3 VALUES(changes() + 3), (changes()+4);
    SELECT 'this does not affect things!';
    INSERT INTO q1 VALUES('3:' || changes());
    UPDATE q3 SET w = w+10 WHERE w%2;
    INSERT INTO q1 VALUES('4:' || changes());
    DELETE FROM q3;
    INSERT INTO q1 VALUES('5:' || changes());
  END;
--#
INSERT INTO q2 VALUES('x', 'y');
--#
SELECT * FROM q1;
--#
DELETE FROM q1;
--#
INSERT INTO t1 VALUES('a', 0), ('b', 0), ('c', 0), (0, 11);
--#
INSERT INTO t1 VALUES(-1, -1)
--#
ATTACH 'test.db2' AS auxa;
--#
ATTACH 'test.db3' AS auxb;
--#
CREATE TABLE auxa.tbl1(x, y);
--#
CREATE INDEX auxa.idx1 ON tbl1(x);
--#
CREATE VIEW auxa.view1 AS SELECT * FROM tbl1;
--#
CREATE TABLE auxb.t2(x, y);
--#
CREATE TRIGGER tr1 AFTER INSERT ON t1 BEGIN
    SELECT 1;
  END;
--#
CREATE TRIGGER auxb.tr2 AFTER INSERT ON t2 BEGIN
    SELECT 1;
  END;
--#
CREATE TABLE auxa.t3(a, b);
--#
CREATE TABLE auxa.t4(a, b);
--#
SELECT name FROM auxa.sqlite_master;
--#
DROP TABLE t4
--#
CREATE TABLE t3(g BIGINT, h VARCHAR(10));
--#
CREATE TABLE t4(i BLOB, j ANYOLDATA);
--#
CREATE TABLE t5(k FLOAT, l INTEGER);
--#
CREATE TABLE t6(m DEFAULT 10, n DEFAULT 5, PRIMARY KEY(m, n));
--#
CREATE TABLE t7(x INTEGER PRIMARY KEY);
--#
CREATE TABLE t8(o COLLATE nocase DEFAULT 'abc');
--#
CREATE TABLE t9(p NOT NULL, q DOUBLE CHECK (q!=0), r STRING UNIQUE);
--#
INSERT INTO x2 DEFAULT VALUES;
--#
INSERT INTO x3 DEFAULT VALUES;
--#
INSERT INTO x4 DEFAULT VALUES;
--#
SELECT * FROM x2
--#
SELECT * FROM x3
--#
SELECT * FROM x4
--#
INSERT INTO t1 VALUES('i',   'one');
--#
INSERT INTO t1 VALUES('ii',  'two');
--#
INSERT INTO t1 VALUES('iii', 'three');
--#
CREATE TABLE t1(x VARCHAR(10), y INTEGER, z DOUBLE);
--#
CREATE TABLE t2(a DATETIME, b STRING, c REAL);
--#
CREATE TABLE t3(o, t);
--#
INSERT INTO t1 VALUES(14, 'quite a lengthy string', X'555655');
--#
INSERT INTO t2 VALUES('not a datetime', 13, '12:41:59');
--#
DELETE FROM t1; DELETE FROM t2;
--#
CREATE TABLE t4(
    a DEFAULT NULL,
    b DEFAULT 'string constant',
    c DEFAULT X'424C4F42',
    d DEFAULT 1,
    e DEFAULT -1,
    f DEFAULT 3.14,
    g DEFAULT -3.14,
    h DEFAULT ( substr('abcd', 0, 2) || 'cd' ),
    i DEFAULT CURRENT_TIME,
    j DEFAULT CURRENT_DATE,
    k DEFAULT CURRENT_TIMESTAMP
  );
--#
CREATE TABLE t5(
    a DEFAULT NULL,  
    b DEFAULT 'text value',  
    c DEFAULT X'424C4F42',
    d DEFAULT -45678.6,
    e DEFAULT 394507
  );
--#
SELECT quote(a), quote(b), quote(c), quote(d), quote(e) FROM t5;
--#
CREATE TABLE t6(a DEFAULT ( nextint() ), b DEFAULT ( nextint() ));
--#
INSERT INTO t6 DEFAULT VALUES;
--#
SELECT quote(a), quote(b) FROM t6;
--#
INSERT INTO t6(a) VALUES('X');
--#
INSERT INTO t6(a) SELECT a FROM t6;
--#
CREATE TABLE t7(
    a DEFAULT CURRENT_TIME, 
    b DEFAULT CURRENT_DATE, 
    c DEFAULT CURRENT_TIMESTAMP
  );
--#
INSERT INTO t7 DEFAULT VALUES;
--#
SELECT quote(a), quote(b), quote(c) FROM t7;
--#
CREATE TABLE t8(a COLLATE nocase, b COLLATE rtrim, c COLLATE binary, d);
--#
INSERT INTO t8 VALUES('abc',   'abc',   'abc',   'abc');
--#
INSERT INTO t8 VALUES('abc  ', 'abc  ', 'abc  ', 'abc  ');
--#
INSERT INTO t8 VALUES('ABC  ', 'ABC  ', 'ABC  ', 'ABC  ');
--#
INSERT INTO t8 VALUES('ABC',   'ABC',   'ABC',   'ABC');
--#
INSERT INTO t12 VALUES(randomblob(30000),randomblob(30000),randomblob(30000));
--#
INSERT INTO t1 VALUES(0,          'zero');
--#
INSERT INTO t1 VALUES(45.5,       'one');
--#
INSERT INTO t1 VALUES('brambles', 'two');
--#
INSERT INTO t1 VALUES(X'ABCDEF',  'three');
--#
CREATE TABLE t2(x, y, PRIMARY KEY(x, y));
--#
INSERT INTO t2 VALUES(0,          'zero');
--#
INSERT INTO t2 VALUES(45.5,       'one');
--#
INSERT INTO t2 VALUES('brambles', 'two');
--#
INSERT INTO t2 VALUES(X'ABCDEF',  'three');
--#
CREATE TABLE t3(s, u INTEGER PRIMARY KEY, v);
--#
INSERT INTO t3 VALUES(1, NULL, 2);
--#
INSERT INTO t3 VALUES('x', NULL, 'y');
--#
SELECT u FROM t3;
--#
INSERT INTO t1 VALUES(4.3, 5.5);
--#
INSERT INTO t1 VALUES('reveal', 'variableness');
--#
INSERT INTO t1 VALUES(X'123456', X'654321');
--#
INSERT INTO t4 VALUES('xyx', 1, 1);
--#
INSERT INTO t4 VALUES('xyx', 2, 1);
--#
INSERT INTO t4 VALUES('uvw', 1, 1);
--#
CREATE TABLE t1(a, b PRIMARY KEY);
--#
CREATE TABLE t2(a, b, c, UNIQUE(b, c));
--#
CREATE TABLE x1(a TEXT, b INTEGER CHECK( b>0 ));
--#
CREATE TABLE t1(a TEXT, b INTEGER, CHECK( b>0 ));
--#
INSERT INTO x1 VALUES('x', 'xx');
--#
INSERT INTO x1 VALUES('y', 'yy');
--#
INSERT INTO t1 SELECT * FROM x1;
--#
CREATE TABLE x2(a CHECK( a||b ), b);
--#
CREATE TABLE t2(a, b, CHECK( a||b ));
--#
INSERT INTO x2 VALUES(1, 'xx');
--#
INSERT INTO x2 VALUES(1, 'yy');
--#
INSERT INTO t2 SELECT * FROM x2;
--#
INSERT INTO t1 VALUES('z', NULL);
--#
INSERT INTO t2 VALUES('x', 'y');
--#
INSERT INTO t2 VALUES('z', NULL);
--#
INSERT INTO t3 VALUES('x', 'y', 'z');
--#
CREATE TABLE t1_ab(a PRIMARY KEY ON CONFLICT ABORT, b);
--#
CREATE TABLE t1_ro(a PRIMARY KEY ON CONFLICT ROLLBACK, b);
--#
CREATE TABLE t1_ig(a PRIMARY KEY ON CONFLICT IGNORE, b);
--#
CREATE TABLE t1_fa(a PRIMARY KEY ON CONFLICT FAIL, b);
--#
CREATE TABLE t1_re(a PRIMARY KEY ON CONFLICT REPLACE, b);
--#
CREATE TABLE t1_xx(a PRIMARY KEY, b);
--#
INSERT INTO t1_ab VALUES(1, 'one');
--#
INSERT INTO t1_ab VALUES(2, 'two');
--#
INSERT INTO t1_ro SELECT * FROM t1_ab;
--#
INSERT INTO t1_ig SELECT * FROM t1_ab;
--#
INSERT INTO t1_fa SELECT * FROM t1_ab;
--#
INSERT INTO t1_re SELECT * FROM t1_ab;
--#
INSERT INTO t1_xx SELECT * FROM t1_ab;
--#
CREATE TABLE t2_ab(a, b NOT NULL ON CONFLICT ABORT);
--#
CREATE TABLE t2_ro(a, b NOT NULL ON CONFLICT ROLLBACK);
--#
CREATE TABLE t2_ig(a, b NOT NULL ON CONFLICT IGNORE);
--#
CREATE TABLE t2_fa(a, b NOT NULL ON CONFLICT FAIL);
--#
CREATE TABLE t2_re(a, b NOT NULL ON CONFLICT REPLACE);
--#
CREATE TABLE t2_xx(a, b NOT NULL);
--#
INSERT INTO t2_ab VALUES(1, 'one');
--#
INSERT INTO t2_ab VALUES(2, 'two');
--#
INSERT INTO t2_ro SELECT * FROM t2_ab;
--#
INSERT INTO t2_ig SELECT * FROM t2_ab;
--#
INSERT INTO t2_fa SELECT * FROM t2_ab;
--#
INSERT INTO t2_re SELECT * FROM t2_ab;
--#
INSERT INTO t2_xx SELECT * FROM t2_ab;
--#
CREATE TABLE t3_ab(a, b, UNIQUE(a, b) ON CONFLICT ABORT);
--#
CREATE TABLE t3_ro(a, b, UNIQUE(a, b) ON CONFLICT ROLLBACK);
--#
CREATE TABLE t3_ig(a, b, UNIQUE(a, b) ON CONFLICT IGNORE);
--#
CREATE TABLE t3_fa(a, b, UNIQUE(a, b) ON CONFLICT FAIL);
--#
CREATE TABLE t3_re(a, b, UNIQUE(a, b) ON CONFLICT REPLACE);
--#
CREATE TABLE t3_xx(a, b, UNIQUE(a, b));
--#
INSERT INTO t3_ab VALUES(1, 'one');
--#
INSERT INTO t3_ab VALUES(2, 'two');
--#
INSERT INTO t3_ro SELECT * FROM t3_ab;
--#
INSERT INTO t3_ig SELECT * FROM t3_ab;
--#
INSERT INTO t3_fa SELECT * FROM t3_ab;
--#
INSERT INTO t3_re SELECT * FROM t3_ab;
--#
INSERT INTO t3_xx SELECT * FROM t3_ab;
--#
CREATE TABLE t4(a, b CHECK (b!=10));
--#
INSERT INTO t4 VALUES(1, 2);
--#
INSERT INTO t4 VALUES(3, 4);
--#
BEGIN; INSERT INTO t4 VALUES(5, 6)
--#
CREATE TABLE t5(a NOT NULL ON CONFLICT IGNORE, b NOT NULL ON CONFLICT ABORT);
--#
INSERT INTO t1 VALUES('one', 'first');
--#
INSERT INTO t1 VALUES('two', 'second');
--#
INSERT INTO t1 VALUES('three', 'third');
--#
CREATE TABLE t2(oid, b);
--#
CREATE TABLE t3(a, _rowid_);
--#
CREATE TABLE t4(a, b, rowid);
--#
INSERT INTO t2 VALUES('one', 'two');
--#
INSERT INTO t2 VALUES('three', 'four');
--#
INSERT INTO t3 VALUES('five', 'six');
--#
INSERT INTO t3 VALUES('seven', 'eight');
--#
INSERT INTO t4 VALUES('nine', 'ten', 'eleven');
--#
INSERT INTO t4 VALUES('twelve', 'thirteen', 'fourteen');
--#
CREATE TABLE t6(pk INT primary key);
--#
CREATE TABLE t7(pk BIGINT primary key);
--#
CREATE TABLE t8(pk SHORT INTEGER primary key);
--#
CREATE TABLE t9(pk UNSIGNED INTEGER primary key);
--#
INSERT INTO t6 VALUES('2.0');
--#
INSERT INTO t7 VALUES('2.0');
--#
INSERT INTO t8 VALUES('2.0');
--#
INSERT INTO t9 VALUES('2.0');
--#
SELECT typeof(pk), pk FROM t6;
--#
SELECT typeof(pk), pk FROM t7;
--#
SELECT typeof(pk), pk FROM t8;
--#
SELECT typeof(pk), pk FROM t9;
--#
INSERT INTO t10 VALUES('ten', 10);
--#
CREATE TABLE t11(a, b INTEGER PRIMARY KEY);
--#
INSERT INTO t11 VALUES('ten', 10);
--#
CREATE TABLE t12(x INTEGER PRIMARY KEY, y);
--#
INSERT INTO t12 VALUES(5, 'five');
--#
DELETE FROM t12
--#
INSERT INTO t12 VALUES(randomblob(30001),randomblob(30000),randomblob(30000));
--#
CREATE TABLE t6(a, b); --ok
--#
CREATE TABLE t7(a, b) WITHOUT ROWID; --Error, no PRIMARY KEY
--#
INSERT INTO t3 VALUES(2, 5, 3);
--#
UPDATE t3 SET u = NULL WHERE s = 2;
--#
CREATE TABLE t4(s, u INT PRIMARY KEY, v) WITHOUT ROWID;
--#
INSERT INTO t4 VALUES(1, NULL, 2);
--#
CREATE TABLE t5(s, u INT PRIMARY KEY NOT NULL, v);
--#
INSERT INTO t5 VALUES(1, NULL, 2);
--#
CREATE TABLE t6(s INT, u INT PRIMARY KEY, v INT) STRICT;
--#
INSERT INTO t6 VALUES(1, NULL, 2);
--#
CREATE TABLE t7(s INT, u INT PRIMARY KEY NOT NULL, v INT) STRICT;
--#
INSERT INTO t7 VALUES(1, NULL, 2);
--#
INSERT INTO t4 SELECT a+4, b+4 FROM t4
--#
INSERT INTO t5 VALUES(NULL, 'not null')
--#
INSERT INTO t5 VALUES('not null', NULL)
--#
INSERT INTO t6 VALUES(2)
--#
INSERT INTO t7 VALUES(2)
--#
INSERT INTO t8 VALUES(2)
--#
INSERT INTO t9 VALUES(2)
--#
CREATE TABLE t2(x PRIMARY KEY)
--#
CREATE TABLE t2(a, b, c)
--#
CREATE TABLE t2(x PRIMARY KEY, y)
--#
CREATE TABLE t3(i, j, UNIQUE(i, j) )
--#
DELETE FROM t10
--#
DELETE FROM t11
--#
DROP TABLE x1
--#
DROP TABLE t
--#
pragma database_list
--#
ATTACH 'test.db3' AS aux2;
--#
CREATE TABLE temp.t7(a, b);   INSERT INTO temp.t7 VALUES(1, 2);
--#
CREATE TABLE main.t7(a, b);   INSERT INTO main.t7 VALUES(3, 4);
--#
CREATE TABLE aux.t7(a, b);    INSERT INTO aux.t7 VALUES(5, 6);
--#
CREATE TABLE aux2.t7(a, b);   INSERT INTO aux2.t7 VALUES(7, 8);
--#
CREATE TABLE main.t8(a, b);   INSERT INTO main.t8 VALUES(1, 2);
--#
CREATE TABLE aux.t8(a, b);    INSERT INTO aux.t8 VALUES(3, 4);
--#
CREATE TABLE aux2.t8(a, b);   INSERT INTO aux2.t8 VALUES(5, 6);
--#
CREATE TABLE aux.t9(a, b);    INSERT INTO aux.t9 VALUES(1, 2);
--#
CREATE TABLE aux2.t9(a, b);   INSERT INTO aux2.t9 VALUES(3, 4);
--#
CREATE TABLE aux2.t10(a, b);  INSERT INTO aux2.t10 VALUES(1, 2);
--#
DROP TRIGGER main.tr1;
--#
DROP TRIGGER aux.tr2;
--#
DELETE FROM main.t8 WHERE oid>1;
--#
DELETE FROM aux.t8 WHERE oid>1;
--#
INSERT INTO aux.t9 VALUES(1, 2);
--#
INSERT INTO main.t7 VALUES(3, 4);
--#
SELECT count(*) FROM temp.t7 UNION ALL SELECT count(*) FROM main.t7 UNION ALL
  SELECT count(*) FROM aux.t7  UNION ALL SELECT count(*) FROM aux2.t7;
--#
SELECT count(*) FROM main.t8 UNION ALL SELECT count(*) FROM aux.t8  
  UNION ALL SELECT count(*) FROM aux2.t8;
--#
SELECT count(*) FROM aux.t9  UNION ALL SELECT count(*) FROM aux2.t9;
--#
SELECT count(*) FROM aux2.t10;
--#
CREATE TRIGGER temp.tr1 AFTER INSERT ON t7 BEGIN
    DELETE FROM t7;
    DELETE FROM t8;
    DELETE FROM t9;
    DELETE FROM t10;
  END;
--#
INSERT INTO temp.t7 VALUES('hello', 'world');
--#
CREATE INDEX i8 ON t8(a, b);
--#
INSERT INTO t1 VALUES(3, 'three');
--#
INSERT INTO t1 VALUES(4, 'four');
--#
INSERT INTO t1 VALUES(5, 'five');
--#
CREATE TABLE t1log(x);
--#
CREATE TRIGGER tr1 AFTER DELETE ON t1 BEGIN
      INSERT INTO t1log VALUES(old.a);
    END;
--#
DROP TABLE t1log
--#
CREATE VIEW "new view" AS SELECT * FROM t1 AS x, t1 AS y;
--#
SELECT * FROM "new view";
--#
DROP VIEW "new view";
--#
SELECT * FROM sqlite_master WHERE name = 'new view';
--#
SELECT * FROM temp.v1
--#
DROP VIEW temp.v1
--#
SELECT * FROM aux.v2
--#
DROP VIEW aux.v2
--#
DROP VIEW v3
--#
SELECT * FROM "new view"
--#
SELECT * FROM main.v1
--#
SELECT * FROM main.v2
--#
INSERT INTO t1 VALUES('a main', 'b main');
--#
CREATE VIEW v2 AS SELECT * FROM t1;
--#
INSERT INTO temp.t1 VALUES('a temp', 'b temp');
--#
CREATE VIEW temp.v1 AS SELECT * FROM t1;
--#
INSERT INTO aux.t1 VALUES('a aux', 'b aux');
--#
CREATE VIEW aux.v1 AS SELECT * FROM t1;
--#
CREATE VIEW aux.v2 AS SELECT * FROM t1;
--#
CREATE VIEW aux.v3 AS SELECT * FROM t1;
--#
SELECT 0 < 2 LIKE 1,   (0 < 2) LIKE 1,   0 < (2 LIKE 1)
--#
SELECT 0 LIKE 0 < 2,   (0 LIKE 0) < 2,   0 LIKE (0 < 2)
--#
SELECT 2 LIKE 2 == 1,   (2 LIKE 2) == 1,    2 LIKE (2 == 1)
--#
SELECT 2 == 2 LIKE 1,   (2 == 2) LIKE 1,    2 == (2 LIKE 1)
--#
SELECT 0 < 2 == 1,   (0 < 2) == 1,   0 < (2 == 1)
--#
SELECT 0 == 0 < 2,   (0 == 0) < 2,   0 == (0 < 2)
--#
SELECT -   10
--#
SELECT +   10
--#
SELECT ~   10
--#
SELECT NOT 10
--#
SELECT  72%5
--#
SELECT  72%-5
--#
SELECT -72%-5
--#
SELECT -72%5
--#
SELECT 72.35%5
--#
SELECT NULL IS     NULL
--#
SELECT 'ab' IS     NULL
--#
SELECT NULL IS     'ab'
--#
SELECT 'ab' IS     'ab'
--#
SELECT NULL ==     NULL
--#
SELECT 'ab' ==     NULL
--#
SELECT NULL ==     'ab'
--#
SELECT 'ab' ==     'ab'
--#
SELECT NULL IS NOT NULL
--#
SELECT 'ab' IS NOT NULL
--#
SELECT NULL IS NOT 'ab'
--#
SELECT 'ab' IS NOT 'ab'
--#
SELECT NULL !=     NULL
--#
SELECT 'ab' !=     NULL
--#
SELECT NULL !=     'ab'
--#
SELECT 'ab' !=     'ab'
--#
SELECT  'abcd' < 'bbbb'    COLLATE reverse
--#
SELECT ('abcd' < 'bbbb')   COLLATE reverse
--#
SELECT  'abcd' <= 'bbbb'   COLLATE reverse
--#
SELECT ('abcd' <= 'bbbb')  COLLATE reverse
--#
SELECT  'abcd' > 'bbbb'    COLLATE reverse
--#
SELECT ('abcd' > 'bbbb')   COLLATE reverse
--#
SELECT  'abcd' >= 'bbbb'   COLLATE reverse
--#
SELECT ('abcd' >= 'bbbb')  COLLATE reverse
--#
SELECT  'abcd' =  'ABCD'  COLLATE nocase
--#
SELECT ('abcd' =  'ABCD') COLLATE nocase
--#
SELECT  'abcd' == 'ABCD'  COLLATE nocase
--#
SELECT ('abcd' == 'ABCD') COLLATE nocase
--#
SELECT  'abcd' IS 'ABCD'  COLLATE nocase
--#
SELECT ('abcd' IS 'ABCD') COLLATE nocase
--#
SELECT  'abcd' != 'ABCD'      COLLATE nocase
--#
SELECT ('abcd' != 'ABCD')     COLLATE nocase
--#
SELECT  'abcd' <> 'ABCD'      COLLATE nocase
--#
SELECT ('abcd' <> 'ABCD')     COLLATE nocase
--#
SELECT  'abcd' IS NOT 'ABCD'  COLLATE nocase
--#
SELECT ('abcd' IS NOT 'ABCD') COLLATE nocase
--#
SELECT 'bbb' BETWEEN 'AAA' AND 'CCC' COLLATE nocase
--#
SELECT ('bbb' BETWEEN 'AAA' AND 'CCC') COLLATE nocase
--#
CREATE TABLE t24(a COLLATE NOCASE, b);
--#
INSERT INTO t24 VALUES('aaa', 1);
--#
INSERT INTO t24 VALUES('bbb', 2);
--#
INSERT INTO t24 VALUES('ccc', 3);
--#
SELECT 'BBB' = a FROM t24
--#
SELECT a = 'BBB' FROM t24
--#
SELECT 'BBB' = a COLLATE binary FROM t24
--#
SELECT a COLLATE binary = 'BBB' FROM t24
--#
SELECT typeof(5)
--#
SELECT typeof(5.1)
--#
SELECT typeof('5.1')
--#
SELECT typeof(X'ABCD')
--#
SELECT typeof(3.4e-02)
--#
SELECT typeof(3e+5)
--#
SELECT 3.4e-02
--#
SELECT 3e+4
--#
SELECT 'is not'
--#
SELECT typeof('is not')
--#
SELECT 'isn''t'
--#
SELECT typeof('isn''t')
--#
SELECT typeof(X'0123456789ABCDEF')
--#
SELECT typeof(x'0123456789ABCDEF')
--#
SELECT typeof(X'0123456789abcdef')
--#
SELECT typeof(x'0123456789abcdef')
--#
SELECT typeof(X'53514C697465')
--#
SELECT NULL
--#
SELECT 0, +0, -0
--#
SELECT 1, +1, -1
--#
SELECT 2, +2, -2
--#
SELECT 1.4, +1.4, -1.4
--#
SELECT 1.5e+5, +1.5e+5, -1.5e+5
--#
SELECT 0.0001, +0.0001, -0.0001
--#
SELECT 123.4e05
--#
SELECT 'abcde'
--#
SELECT X'414243'
--#
SELECT CURRENT_TIME
--#
SELECT CURRENT_DATE
--#
SELECT CURRENT_TIMESTAMP
--#
SELECT 1 == 10 BETWEEN 0 AND 2
--#
SELECT (1 == 10) BETWEEN 0 AND 2
--#
SELECT 1 == (10 BETWEEN 0 AND 2)
--#
SELECT  6 BETWEEN 4 AND 8 == 1
--#
SELECT (6 BETWEEN 4 AND 8) == 1
--#
SELECT  6 BETWEEN 4 AND (8 == 1)
--#
SELECT  5 BETWEEN 0 AND 0  != 1
--#
SELECT (5 BETWEEN 0 AND 0) != 1
--#
SELECT  5 BETWEEN 0 AND (0 != 1)
--#
SELECT  1 != 0  BETWEEN 0 AND 2
--#
SELECT (1 != 0) BETWEEN 0 AND 2
--#
SELECT  1 != (0 BETWEEN 0 AND 2)
--#
SELECT 1 LIKE 10 BETWEEN 0 AND 2
--#
SELECT (1 LIKE 10) BETWEEN 0 AND 2
--#
SELECT 1 LIKE (10 BETWEEN 0 AND 2)
--#
SELECT  6 BETWEEN 4 AND 8 LIKE 1
--#
SELECT (6 BETWEEN 4 AND 8) LIKE 1
--#
SELECT  6 BETWEEN 4 AND (8 LIKE 1)
--#
SELECT 0 AND 0 BETWEEN 0 AND 1
--#
SELECT 0 AND (0 BETWEEN 0 AND 1)
--#
SELECT (0 AND 0) BETWEEN 0 AND 1
--#
SELECT 0 BETWEEN -1 AND 1 AND 0
--#
SELECT (0 BETWEEN -1 AND 1) AND 0
--#
SELECT 0 BETWEEN -1 AND (1 AND 0)
--#
SELECT 2 < 3 BETWEEN 0 AND 1
--#
SELECT (2 < 3) BETWEEN 0 AND 1
--#
SELECT 2 < (3 BETWEEN 0 AND 1)
--#
SELECT 2 BETWEEN 1 AND 2 < 3
--#
SELECT 2 BETWEEN 1 AND (2 < 3)
--#
SELECT (2 BETWEEN 1 AND 2) < 3
--#
SELECT 'abc%' LIKE 'abcde'
--#
SELECT 'abcde' LIKE 'abc%'
--#
SELECT 'abde'    LIKE 'ab%de'
--#
SELECT 'abXde'   LIKE 'ab%de'
--#
SELECT 'abABCde' LIKE 'ab%de'
--#
SELECT 'abde'    LIKE 'ab_de'
--#
SELECT 'abXde'   LIKE 'ab_de'
--#
SELECT 'abABCde' LIKE 'ab_de'
--#
SELECT 'abc' LIKE 'aBc'
--#
SELECT 'aBc' LIKE 'aBc'
--#
SELECT 'ac'  LIKE 'aBc'
--#
SELECT 'A' LIKE 'a'
--#
SELECT 'abc%'  LIKE 'abcX%' ESCAPE 'X'
--#
SELECT 'abc5'  LIKE 'abcX%' ESCAPE 'X'
--#
SELECT 'abc'   LIKE 'abcX%' ESCAPE 'X'
--#
SELECT 'abcX%' LIKE 'abcX%' ESCAPE 'X'
--#
SELECT 'abc%%' LIKE 'abcX%' ESCAPE 'X'
--#
SELECT 'abc_'  LIKE 'abcX_' ESCAPE 'X'
--#
SELECT 'abc5'  LIKE 'abcX_' ESCAPE 'X'
--#
SELECT 'abc'   LIKE 'abcX_' ESCAPE 'X'
--#
SELECT 'abcX_' LIKE 'abcX_' ESCAPE 'X'
--#
SELECT 'abc__' LIKE 'abcX_' ESCAPE 'X'
--#
SELECT 'abcX'  LIKE 'abcXX' ESCAPE 'X'
--#
SELECT 'abc5'  LIKE 'abcXX' ESCAPE 'X'
--#
SELECT 'abc'   LIKE 'abcXX' ESCAPE 'X'
--#
SELECT 'abcXX' LIKE 'abcXX' ESCAPE 'X'
--#
SELECT 'abc' LIKE 'def'
--#
SELECT 'abc' LIKE 'def' ESCAPE 'X'
--#
SELECT 'abcxyz' LIKE 'ABC%'
--#
SELECT 'abc%xyz' LIKE 'ABC\%x%' ESCAPE '\'
--#
PRAGMA case_sensitive_like = 1
--#
SELECT 'abc%xyz' LIKE 'ABC\%X%' ESCAPE '\'
--#
SELECT 'ABCxyz' LIKE 'ABC%'
--#
SELECT 'ABC%xyz' LIKE 'ABC\%x%' ESCAPE '\'
--#
PRAGMA case_sensitive_like = 0
--#
SELECT 'ABC%xyz' LIKE 'ABC\%X%' ESCAPE '\'
--#
SELECT 'abcxyz' GLOB 'abc%'
--#
SELECT 'abcxyz' GLOB 'abc*'
--#
SELECT 'abcxyz' GLOB 'abc___'
--#
SELECT 'abcxyz' GLOB 'abc???'
--#
SELECT 'ABCxyz' GLOB 'abc*'
--#
SELECT 'abcxyz' GLOB 'ABC*'
--#
SELECT 'abcxyz' NOT GLOB 'ABC*'
--#
SELECT 'abcxyz' NOT GLOB 'abc*'
--#
SELECT 'abcxyz' NOT LIKE 'ABC%'
--#
SELECT 'abcxyz' NOT LIKE 'abc%'
--#
SELECT 'abdxyz' NOT LIKE 'abc%'
--#
SELECT 'abcxyz' NOT GLOB NULL
--#
SELECT 'abcxyz' NOT LIKE NULL
--#
SELECT NULL NOT GLOB 'abc*'
--#
SELECT NULL NOT LIKE 'ABC%'
--#
SELECT 'abc' GLOB 'def'
--#
SELECT 'X' NOT GLOB 'Y'
--#
SELECT 'abc' REGEXP 'def'
--#
SELECT 'X' NOT REGEXP 'Y'
--#
SELECT 'abc' MATCH 'def'
--#
SELECT 'X' NOT MATCH 'Y'
--#
SELECT CASE WHEN 1 THEN 'true' WHEN 0 THEN 'false' ELSE 'else' END;
--#
SELECT CASE 0 WHEN 1 THEN 'true' WHEN 0 THEN 'false' ELSE 'else' END;
--#
SELECT CASE WHEN var('a') THEN 'A' 
              WHEN var('b') THEN 'B' 
              WHEN var('c') THEN 'C' END
--#
SELECT CASE WHEN var('c') THEN 'C' 
              WHEN var('b') THEN 'B' 
              WHEN var('a') THEN 'A' 
              ELSE 'no result'
  END
--#
SELECT CASE WHEN var('a') THEN 'A' 
              WHEN var('b') THEN 'B' 
              WHEN var('c') THEN 'C' 
              ELSE 'no result'
  END
--#
SELECT CASE WHEN NULL THEN 'A' WHEN 1 THEN 'B' END, iif(NULL,8,99);
--#
SELECT CASE WHEN NULL THEN 'A' WHEN 1 THEN 'B' END, if(NULL,8,99);
--#
SELECT CASE WHEN 0 THEN 'A' WHEN NULL THEN 'B' ELSE 'C' END, iif(0,8,99);
--#
SELECT CASE WHEN 0 THEN 'A' WHEN NULL THEN 'B' ELSE 'C' END, if(0,8,99);
--#
SELECT CASE var('a') WHEN 1 THEN 'A' WHEN 2 THEN 'B' WHEN 3 THEN 'C' END
--#
SELECT CASE 23 WHEN 1 THEN 'A' WHEN 23 THEN 'B' WHEN 23 THEN 'C' END
--#
SELECT CASE 1 WHEN 1 THEN 'A' WHEN 23 THEN 'B' WHEN 23 THEN 'C' END
--#
SELECT CASE 24 WHEN 1 THEN 'A' WHEN 23 THEN 'B' WHEN 23 THEN 'C' ELSE 'D' END
--#
SELECT CASE 24 WHEN 1 THEN 'A' WHEN 23 THEN 'B' WHEN 23 THEN 'C' END
--#
CREATE TABLE t1(
    a TEXT     COLLATE NOCASE,
    b          COLLATE REVERSE,
    c INTEGER,
    d BLOB
  );
--#
INSERT INTO t1 VALUES('abc', 'cba', 55, 34.5);
--#
SELECT CASE a WHEN 'xyz' THEN 'A' WHEN 'AbC' THEN 'B' END FROM t1
--#
SELECT CASE 'AbC' WHEN 'abc' THEN 'A' WHEN a THEN 'B' END FROM t1
--#
SELECT CASE a WHEN b THEN 'A' ELSE 'B' END FROM t1
--#
SELECT CASE b WHEN a THEN 'A' ELSE 'B' END FROM t1
--#
SELECT CASE 55 WHEN '55' THEN 'A' ELSE 'B' END
--#
SELECT CASE c WHEN '55' THEN 'A' ELSE 'B' END FROM t1
--#
SELECT CASE '34.5' WHEN d THEN 'A' ELSE 'B' END FROM t1
--#
SELECT CASE NULL WHEN NULL THEN 'A' ELSE 'B' END
--#
SELECT CASE NULL WHEN 'abc' THEN 'A' WHEN 'def' THEN 'B' END;
--#
SELECT CASE NULL WHEN 'abc' THEN 'A' WHEN 'def' THEN 'B' ELSE 'C' END;
--#
SELECT CASE '0' WHEN var('a') THEN 'A' 
                  WHEN var('b') THEN 'B' 
                  WHEN var('c') THEN 'C' 
  END
--#
CREATE TABLE t2(x, w1, r1, w2, r2, r3);
--#
INSERT INTO t2 VALUES(1, 1, 'R1', 2, 'R2', 'R3');
--#
INSERT INTO t2 VALUES(2, 1, 'R1', 2, 'R2', 'R3');
--#
INSERT INTO t2 VALUES(3, 1, 'R1', 2, 'R2', 'R3');
--#
SELECT CASE x WHEN w1 THEN r1 WHEN w2 THEN r2 ELSE r3 END FROM t2
--#
SELECT CASE WHEN x=w1 THEN r1 WHEN x=w2 THEN r2 ELSE r3 END FROM t2
--#
SELECT CASE ceval(x) WHEN w1 THEN r1 WHEN w2 THEN r2 ELSE r3 END FROM t2
--#
SELECT CASE 
    WHEN ceval(x)=w1 THEN r1 
    WHEN ceval(x)=w2 THEN r2 
    ELSE r3 END 
  FROM t2
--#
CREATE TABLE t3(a TEXT, b REAL, c INTEGER);
--#
INSERT INTO t3 VALUES(X'555655', '1.23abc', 4.5);
--#
SELECT typeof(a), a, typeof(b), b, typeof(c), c FROM t3;
--#
SELECT 
    typeof(CAST(X'555655' as TEXT)), CAST(X'555655' as TEXT),
    typeof(CAST('1.23abc' as REAL)), CAST('1.23abc' as REAL),
    typeof(CAST(4.5 as INTEGER)), CAST(4.5 as INTEGER)
--#
WITH t1(x) AS (VALUES
     ('9000000000000000001'),
     ('9000000000000000001x'),
     ('9000000000000000001 '),
     (' 9000000000000000001 '),
     (' 9000000000000000001'),
     (' 9000000000000000001.'),
     ('9223372036854775807'),
     ('9223372036854775807 '),
     ('   9223372036854775807   '),
     ('9223372036854775808'),
     ('   9223372036854775808   '),
     ('9223372036854775807.0'),
     ('9223372036854775807e+0'),
     ('-5.0'),
     ('-5e+0'))
  SELECT typeof(CAST(x AS NUMERIC)), CAST(x AS NUMERIC)||'' FROM t1;
--#
INSERT INTO t1 VALUES(NULL, 2);
--#
INSERT INTO t1 VALUES(NULL, NULL);
--#
CREATE TABLE t4(x, y);
--#
INSERT INTO t4 VALUES(1, 'one');
--#
INSERT INTO t4 VALUES(2, 'two');
--#
INSERT INTO t4 VALUES(3, 'three');
--#
SELECT CASE WHEN NULL THEN 'true' ELSE 'false' END, iif(NULL,'true','false');
--#
SELECT CASE WHEN 0.0 THEN 'true' ELSE 'false' END, iif(0.0,'true','false');
--#
SELECT CASE WHEN 0 THEN 'true' ELSE 'false' END, iif(0,'true','false');
--#
SELECT CASE WHEN 'engligh' THEN 'true' ELSE 'false' END, iif('engligh','true','false');
--#
SELECT CASE WHEN '0' THEN 'true' ELSE 'false' END, iif('0','true','false');
--#
SELECT CASE WHEN 1 THEN 'true' ELSE 'false' END, iif(1,'true','false');
--#
SELECT CASE WHEN 1 THEN 'true' ELSE 'false' END, if(1,'true');
--#
SELECT CASE WHEN 1.0 THEN 'true' ELSE 'false' END, iif(1.0,'true','false');
--#
SELECT CASE WHEN 0.1 THEN 'true' ELSE 'false' END, iif(0.1,'true','false');
--#
SELECT CASE WHEN -0.1 THEN 'true' ELSE 'false' END, iif(-0.1,'true','false');
--#
SELECT CASE WHEN '1english' THEN 'true' ELSE 'false' END, iif('1engl','true','false');
--#
SELECT 'A' LIKE 'a' ESCAPE '12'
--#
SELECT 'A' LIKE 'a' ESCAPE ''
--#
SELECT 'A' LIKE 'a' ESCAPE 'x'
--#
SELECT regexp('abc', 'def')
--#
SELECT match('abc', 'def')
--#
ATTACH 'test.db2' AS dbname;
--#
CREATE TABLE dbname.tblname(cname);
--#
PRAGMA encoding = 'utf-16be'
--#
INSERT INTO t2 VALUES('three', NULL);
--#
INSERT INTO t2 VALUES(4, 5.0);
--#
PRAGMA encoding = 'utf-16le'
--#
CREATE TABLE p(i PRIMARY KEY);
--#
CREATE TABLE c(j REFERENCES p ON UPDATE CASCADE);
--#
INSERT INTO p VALUES('hello');
--#
INSERT INTO c VALUES('hello');
--#
UPDATE p SET i = 'world';
--#
PRAGMA foreign_key_list(c)
--#
PRAGMA foreign_keys
--#
CREATE TABLE p(i PRIMARY KEY)
--#
CREATE TABLE c(j REFERENCES p)
--#
PRAGMA table_info(c)
--#
DELETE FROM c;
--#
DELETE FROM p;
--#
PRAGMA foreign_keys;
--#
PRAGMA foreign_keys = OFF;
--#
CREATE TABLE t1(a UNIQUE, b);
--#
CREATE TABLE t2(c, d REFERENCES t1(a));
--#
INSERT INTO t2 VALUES(2, 1);
--#
CREATE TABLE artist(
      artistid    INTEGER PRIMARY KEY, 
      artistname  TEXT
    );
--#
CREATE TABLE track(
      trackid     INTEGER, 
      trackname   TEXT, 
      trackartist INTEGER,
      FOREIGN KEY(trackartist) REFERENCES artist(artistid)
    );
--#
INSERT INTO artist VALUES(2, 'artist 1')
--#
INSERT INTO track VALUES(1, 'track 1', 2)
--#
DELETE FROM track WHERE trackartist = 2;
--#
DELETE FROM artist WHERE artistid = 2;
--#
INSERT INTO track VALUES(1, 'track 1', NULL);
--#
INSERT INTO track VALUES(2, 'track 2', NULL);
--#
SELECT * FROM artist
--#
INSERT INTO artist VALUES(5, 'artist 5');
--#
UPDATE track SET trackartist = 5 WHERE trackid = 1;
--#
UPDATE track SET trackartist = NULL WHERE trackid = 1;
--#
DELETE FROM artist WHERE artistid = 5;
--#
SELECT count(*) FROM track WHERE NOT (
        trackartist IS NULL OR 
        EXISTS(SELECT 1 FROM artist WHERE artistid=trackartist)
      )
--#
CREATE TABLE track(
      trackid     INTEGER, 
      trackname   TEXT, 
      trackartist INTEGER NOT NULL,
      FOREIGN KEY(trackartist) REFERENCES artist(artistid)
    );
--#
INSERT INTO artist VALUES(1, 'Dean Martin');
--#
INSERT INTO artist VALUES(2, 'Frank Sinatra');
--#
INSERT INTO track VALUES(11, 'That''s Amore', 1);
--#
INSERT INTO track VALUES(12, 'Christmas Blues', 1);
--#
INSERT INTO track VALUES(13, 'My Way', 2);
--#
INSERT INTO track VALUES(14, 'Mr. Bojangles', NULL)
--#
INSERT INTO artist VALUES(3, 'Sammy Davis Jr.');
--#
UPDATE track SET trackartist = 3 WHERE trackname = 'Mr. Bojangles';
--#
INSERT INTO track VALUES(15, 'Boogie Woogie', 3);
--#
DELETE FROM track WHERE trackname = 'My Way';
--#
DELETE FROM artist WHERE artistname = 'Frank Sinatra';
--#
DELETE FROM track WHERE trackname IN('That''s Amore', 'Christmas Blues');
--#
UPDATE artist SET artistid=4 WHERE artistname = 'Dean Martin';
--#
CREATE TABLE par(p PRIMARY KEY);
--#
CREATE TABLE chi(c REFERENCES par);
--#
INSERT INTO par VALUES(1);
--#
INSERT INTO par VALUES('1');
--#
INSERT INTO par VALUES(X'31');
--#
SELECT typeof(p) FROM par;
--#
SELECT * FROM chi WHERE c IS NOT NULL AND c NOT IN (SELECT p FROM par)
--#
CREATE TABLE t1(a COLLATE nocase PRIMARY KEY);
--#
CREATE TABLE t2(b REFERENCES t1);
--#
INSERT INTO t1 VALUES('oNe');
--#
INSERT INTO t2 VALUES('one');
--#
INSERT INTO t2 VALUES('ONE');
--#
UPDATE t2 SET b = 'OnE';
--#
UPDATE t1 SET a = 'ONE';
--#
CREATE TABLE t1(a NUMERIC PRIMARY KEY);
--#
CREATE TABLE t2(b TEXT REFERENCES t1);
--#
INSERT INTO t2 VALUES('2.0');
--#
SELECT b, typeof(b) FROM t2;
--#
SELECT typeof(a) FROM t1
--#
CREATE TABLE t2(a REFERENCES t1(x));
--#
CREATE TABLE parent(a PRIMARY KEY, b UNIQUE, c, d, e, f);
--#
CREATE UNIQUE INDEX i1 ON parent(c, d);
--#
CREATE INDEX i2 ON parent(e);
--#
CREATE UNIQUE INDEX i3 ON parent(f COLLATE nocase);
--#
CREATE TABLE child1(f, g REFERENCES parent(a));                       -- Ok
--#
CREATE TABLE child2(h, i REFERENCES parent(b));                       -- Ok
--#
CREATE TABLE child3(j, k, FOREIGN KEY(j, k) REFERENCES parent(c, d)); -- Ok
--#
CREATE TABLE child4(l, m REFERENCES parent(e));                       -- Err
--#
CREATE TABLE child5(n, o REFERENCES parent(f));                       -- Err
--#
CREATE TABLE child6(p, q, FOREIGN KEY(p,q) REFERENCES parent(b, c));  -- Err
--#
CREATE TABLE child7(r REFERENCES parent(c));                          -- Err
--#
INSERT INTO parent VALUES(1, 2, 3, 4, 5, 6);
--#
INSERT INTO child1 VALUES('xxx', 1);
--#
INSERT INTO child2 VALUES('xxx', 2);
--#
INSERT INTO child3 VALUES(3, 4);
--#
CREATE TABLE c1(c REFERENCES nosuchtable, d);
--#
CREATE TABLE p2(a, b, UNIQUE(a, b));
--#
CREATE TABLE c2(c, d, FOREIGN KEY(c, d) REFERENCES p2(a, x));
--#
CREATE TABLE p3(a PRIMARY KEY, b);
--#
CREATE TABLE c3(c REFERENCES p3(b), d);
--#
CREATE TABLE p4(a PRIMARY KEY, b);
--#
CREATE UNIQUE INDEX p4i ON p4(b COLLATE nocase);
--#
CREATE TABLE c4(c REFERENCES p4(b), d);
--#
CREATE TABLE p5(a PRIMARY KEY, b COLLATE nocase);
--#
CREATE UNIQUE INDEX p5i ON p5(b COLLATE binary);
--#
CREATE TABLE c5(c REFERENCES p5(b), d);
--#
CREATE TABLE p6(a PRIMARY KEY, b);
--#
CREATE TABLE c6(c, d, FOREIGN KEY(c, d) REFERENCES p6);
--#
CREATE TABLE p7(a, b, PRIMARY KEY(a, b));
--#
CREATE TABLE c7(c, d REFERENCES p7);
--#
CREATE TABLE parent2(a, b, PRIMARY KEY(a,b));
--#
CREATE TABLE child8(x, y, FOREIGN KEY(x,y) REFERENCES parent2);     -- Ok
--#
CREATE TABLE child9(x REFERENCES parent2);                          -- Err
--#
CREATE TABLE child10(x,y,z, FOREIGN KEY(x,y,z) REFERENCES parent2); -- Err
--#
INSERT INTO parent2 VALUES('I', 'II');
--#
INSERT INTO child8 VALUES('I', 'II');
--#
CREATE TABLE p1(a, b, PRIMARY KEY(a, b));
--#
CREATE TABLE p2(a, b PRIMARY KEY);
--#
CREATE TABLE c1(c, d, FOREIGN KEY(c, d) REFERENCES p1);
--#
CREATE TABLE c2(a, b REFERENCES p2);
--#
CREATE TABLE parent(x, y, UNIQUE(y, x));
--#
CREATE TABLE c1(a, b, FOREIGN KEY(a, b) REFERENCES parent(x, y));
--#
CREATE TABLE c2(a, b, FOREIGN KEY(a, b) REFERENCES parent(x, y));
--#
CREATE TABLE c3(a, b, FOREIGN KEY(a, b) REFERENCES parent(x, y));
--#
CREATE INDEX c2i ON c2(a, b);
--#
CREATE UNIQUE INDEX c3i ON c2(b, a);
--#
INSERT INTO artist VALUES(6, 'artist 6');
--#
INSERT INTO artist VALUES(7, 'artist 7');
--#
INSERT INTO track VALUES(1, 'track 1', 5);
--#
INSERT INTO track VALUES(2, 'track 2', 6);
--#
SELECT rowid FROM track WHERE trackartist = 5
--#
SELECT rowid FROM track WHERE trackartist = 7
--#
SELECT rowid FROM track WHERE trackartist = 6
--#
CREATE TABLE parent(x, y, UNIQUE(y, x))
--#
PRAGMA foreign_keys = OFF
--#
DROP TABLE child
--#
CREATE TABLE track(
      trackid     INTEGER,
      trackname   TEXT, 
      trackartist INTEGER REFERENCES artist
    );
--#
CREATE INDEX trackindex ON track(trackartist);
--#
CREATE TABLE p(x PRIMARY KEY);
--#
CREATE TABLE c(a, b, FOREIGN KEY(a,b) REFERENCES p);
--#
CREATE TABLE p(x, y, PRIMARY KEY(x,y));
--#
CREATE TABLE c(a REFERENCES p);
--#
CREATE TABLE album(
      albumartist TEXT,
      albumname TEXT,
      albumcover BINARY,
      PRIMARY KEY(albumartist, albumname)
    );
--#
CREATE TABLE song(
      songid INTEGER,
      songartist TEXT,
      songalbum TEXT,
      songname TEXT,
      FOREIGN KEY(songartist, songalbum) REFERENCES album(albumartist,albumname)
    );
--#
INSERT INTO album VALUES('Elvis Presley', 'Elvis'' Christmas Album', NULL);
--#
INSERT INTO song VALUES(
      1, 'Elvis Presley', 'Elvis'' Christmas Album', 'Here Comes Santa Clause'
    );
--#
INSERT INTO song VALUES(2, 'Elvis Presley', NULL, 'Fever');
--#
INSERT INTO song VALUES(3, NULL, 'Elvis Is Back', 'Soldier Boy');
--#
CREATE TABLE king(a, b, PRIMARY KEY(a));
--#
CREATE TABLE prince(c REFERENCES king, d);
--#
CREATE TRIGGER kt AFTER INSERT ON prince WHEN
      NOT EXISTS (SELECT a FROM king WHERE a = new.c)
    BEGIN
      INSERT INTO king VALUES(new.c, NULL);
    END
--#
INSERT INTO prince VALUES(1, 2)
--#
INSERT INTO prince VALUES(2, 3);
--#
DROP TRIGGER kt;
--#
SELECT * FROM king;
--#
CREATE TABLE parent(x, y);
--#
CREATE UNIQUE INDEX pi ON parent(x, y);
--#
CREATE TABLE child(a, b,
      FOREIGN KEY(a, b) REFERENCES parent(x, y) DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE parent(x, y, z, PRIMARY KEY(x,y,z));
--#
CREATE TABLE c1(a, b, c,
      FOREIGN KEY(a, b, c) REFERENCES parent NOT DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE c2(a, b, c,
      FOREIGN KEY(a, b, c) REFERENCES parent NOT DEFERRABLE INITIALLY IMMEDIATE
    );
--#
CREATE TABLE c3(a, b, c,
      FOREIGN KEY(a, b, c) REFERENCES parent NOT DEFERRABLE
    );
--#
CREATE TABLE c4(a, b, c,
      FOREIGN KEY(a, b, c) REFERENCES parent DEFERRABLE INITIALLY IMMEDIATE
    );
--#
CREATE TABLE c5(a, b, c,
      FOREIGN KEY(a, b, c) REFERENCES parent DEFERRABLE
    );
--#
CREATE TABLE c6(a, b, c, FOREIGN KEY(a, b, c) REFERENCES parent);
--#
-- This FK constraint is the only deferrable one.
    CREATE TABLE c7(a, b, c,
      FOREIGN KEY(a, b, c) REFERENCES parent DEFERRABLE INITIALLY DEFERRED
    );
--#
INSERT INTO parent VALUES('a', 'b', 'c');
--#
INSERT INTO parent VALUES('d', 'e', 'f');
--#
INSERT INTO parent VALUES('g', 'h', 'i');
--#
INSERT INTO parent VALUES('j', 'k', 'l');
--#
INSERT INTO parent VALUES('m', 'n', 'o');
--#
INSERT INTO parent VALUES('p', 'q', 'r');
--#
INSERT INTO parent VALUES('s', 't', 'u');
--#
INSERT INTO c1 VALUES('a', 'b', 'c');
--#
INSERT INTO c2 VALUES('d', 'e', 'f');
--#
INSERT INTO c3 VALUES('g', 'h', 'i');
--#
INSERT INTO c4 VALUES('j', 'k', 'l');
--#
INSERT INTO c5 VALUES('m', 'n', 'o');
--#
INSERT INTO c6 VALUES('p', 'q', 'r');
--#
INSERT INTO c7 VALUES('s', 't', 'u');
--#
CREATE TABLE track(
      trackid     INTEGER,
      trackname   TEXT, 
      trackartist INTEGER REFERENCES artist(artistid) DEFERRABLE INITIALLY DEFERRED
    );
--#
INSERT INTO track VALUES(1, 'White Christmas', 5);
--#
INSERT INTO artist VALUES(5, 'Bing Crosby');
--#
CREATE TABLE t1(a PRIMARY KEY,
      b REFERENCES t1 DEFERRABLE INITIALLY DEFERRED
    );
--#
INSERT INTO t1 VALUES(4, 5);
--#
RELEASE one;
--#
UPDATE t1 SET a = 5 WHERE a = 4;
--#
INSERT INTO t1 VALUES(6, 7);
--#
RELEASE two;
--#
UPDATE t1 SET a = 7 WHERE a = 6;
--#
ROLLBACK TO one ; RELEASE one
--#
DELETE FROM t1 WHERE a>3;
--#
SAVEPOINT a;
--#
SAVEPOINT b;
--#
SAVEPOINT c;
--#
ROLLBACK TO c
--#
ROLLBACK TO b;
--#
RELEASE a;
--#
CREATE TABLE p(a, b PRIMARY KEY, c);
--#
CREATE TABLE c1(d, e, f DEFAULT 'k0' REFERENCES p 
      ON UPDATE SET DEFAULT
      ON DELETE SET NULL
    );
--#
INSERT INTO p VALUES(0, 'k0', '');
--#
INSERT INTO p VALUES(1, 'k1', 'I');
--#
INSERT INTO p VALUES(2, 'k2', 'II');
--#
INSERT INTO p VALUES(3, 'k3', 'III');
--#
INSERT INTO c1 VALUES(1, 'xx', 'k1');
--#
INSERT INTO c1 VALUES(2, 'xx', 'k2');
--#
INSERT INTO c1 VALUES(3, 'xx', 'k3');
--#
UPDATE p SET b = 'k4' WHERE a = 1;
--#
DELETE FROM p WHERE a = 2;
--#
CREATE UNIQUE INDEX pi ON p(c);
--#
REPLACE INTO p VALUES(5, 'k5', 'III');
--#
CREATE TABLE parent(x PRIMARY KEY, y);
--#
CREATE TABLE child1(a, 
      b REFERENCES parent ON UPDATE NO ACTION ON DELETE RESTRICT
    );
--#
CREATE TABLE child2(a, 
      b REFERENCES parent ON UPDATE RESTRICT ON DELETE SET NULL
    );
--#
CREATE TABLE child3(a, 
      b REFERENCES parent ON UPDATE SET NULL ON DELETE SET DEFAULT
    );
--#
CREATE TABLE child4(a, 
      b REFERENCES parent ON UPDATE SET DEFAULT ON DELETE CASCADE
    );
--#
-- Create some foreign keys that use the default action - "NO ACTION"
    CREATE TABLE child5(a, b REFERENCES parent ON UPDATE CASCADE);
--#
CREATE TABLE child6(a, b REFERENCES parent ON DELETE RESTRICT);
--#
CREATE TABLE child7(a, b REFERENCES parent ON DELETE NO ACTION);
--#
CREATE TABLE child8(a, b REFERENCES parent ON UPDATE NO ACTION);
--#
CREATE TABLE parent(p1, p2, PRIMARY KEY(p1, p2));
--#
CREATE TABLE child(c1, c2, 
      FOREIGN KEY(c1, c2) REFERENCES parent
      ON UPDATE NO ACTION
      ON DELETE NO ACTION
      DEFERRABLE INITIALLY DEFERRED
    );
--#
INSERT INTO parent VALUES('j', 'k');
--#
INSERT INTO parent VALUES('l', 'm');
--#
INSERT INTO child VALUES('j', 'k');
--#
INSERT INTO child VALUES('l', 'm');
--#
UPDATE parent SET p1='k' WHERE p1='j';
--#
DELETE FROM parent WHERE p1='l';
--#
SELECT * FROM child;
--#
CREATE TABLE parent(p1, p2);
--#
CREATE UNIQUE INDEX parent_i ON parent(p1, p2);
--#
CREATE TABLE child1(c1, c2, 
      FOREIGN KEY(c2, c1) REFERENCES parent(p1, p2) ON DELETE RESTRICT
    );
--#
CREATE TABLE child2(c1, c2, 
      FOREIGN KEY(c2, c1) REFERENCES parent(p1, p2) ON UPDATE RESTRICT
    );
--#
INSERT INTO parent VALUES('a', 'b');
--#
INSERT INTO parent VALUES('c', 'd');
--#
INSERT INTO child1 VALUES('b', 'a');
--#
INSERT INTO child2 VALUES('d', 'c');
--#
CREATE TABLE parent(x PRIMARY KEY);
--#
CREATE TABLE child1(c REFERENCES parent ON UPDATE RESTRICT);
--#
CREATE TABLE child2(c REFERENCES parent ON UPDATE NO ACTION);
--#
INSERT INTO parent VALUES('key1');
--#
INSERT INTO parent VALUES('key2');
--#
INSERT INTO child1 VALUES('key1');
--#
INSERT INTO child2 VALUES('key2');
--#
CREATE TRIGGER parent_t AFTER UPDATE ON parent BEGIN
      UPDATE child1 set c = new.x WHERE c = old.x;
      UPDATE child2 set c = new.x WHERE c = old.x;
    END;
--#
UPDATE parent SET x = 'key two' WHERE x = 'key2';
--#
SELECT * FROM child2;
--#
CREATE TABLE child1(c REFERENCES parent ON DELETE RESTRICT);
--#
CREATE TABLE child2(c REFERENCES parent ON DELETE NO ACTION);
--#
CREATE TRIGGER parent_t AFTER DELETE ON parent BEGIN
      UPDATE child1 SET c = NULL WHERE c = old.x;
      UPDATE child2 SET c = NULL WHERE c = old.x;
    END;
--#
DELETE FROM parent WHERE x = 'key2';
--#
REPLACE INTO parent VALUES('key2');
--#
CREATE TABLE child1(c REFERENCES parent ON UPDATE RESTRICT
      DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE child2(c REFERENCES parent ON UPDATE NO ACTION
      DEFERRABLE INITIALLY DEFERRED
    );
--#
UPDATE parent SET x = 'key two' WHERE x = 'key2'
--#
UPDATE child2 SET c = 'key two';
--#
CREATE TABLE child1(c REFERENCES parent ON DELETE RESTRICT
      DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE child2(c REFERENCES parent ON DELETE NO ACTION
      DEFERRABLE INITIALLY DEFERRED
    );
--#
DELETE FROM parent WHERE x = 'key2'
--#
UPDATE child2 SET c = NULL;
--#
CREATE TABLE pA(x PRIMARY KEY);
--#
CREATE TABLE cA(c REFERENCES pA ON DELETE SET NULL);
--#
CREATE TABLE cB(c REFERENCES pA ON UPDATE SET NULL);
--#
INSERT INTO pA VALUES(X'ABCD');
--#
INSERT INTO pA VALUES(X'1234');
--#
INSERT INTO cA VALUES(X'ABCD');
--#
INSERT INTO cB VALUES(X'1234');
--#
DELETE FROM pA WHERE rowid = 1;
--#
SELECT quote(x) FROM pA;
--#
SELECT quote(c) FROM cA;
--#
UPDATE pA SET x = X'8765' WHERE rowid = 2;
--#
SELECT quote(c) FROM cB
--#
CREATE TABLE cA(c DEFAULT X'0000' REFERENCES pA ON DELETE SET DEFAULT);
--#
CREATE TABLE cB(c DEFAULT X'9999' REFERENCES pA ON UPDATE SET DEFAULT);
--#
INSERT INTO pA(rowid, x) VALUES(1, X'0000');
--#
INSERT INTO pA(rowid, x) VALUES(2, X'9999');
--#
INSERT INTO pA(rowid, x) VALUES(3, X'ABCD');
--#
INSERT INTO pA(rowid, x) VALUES(4, X'1234');
--#
DELETE FROM pA WHERE rowid = 3;
--#
SELECT quote(x) FROM pA ORDER BY rowid;
--#
SELECT quote(c) FROM cA
--#
UPDATE pA SET x = X'8765' WHERE rowid = 4;
--#
CREATE TABLE p1(a, b UNIQUE);
--#
CREATE TABLE c1(c REFERENCES p1(b) ON DELETE CASCADE, d);
--#
INSERT INTO p1 VALUES(NULL, NULL);
--#
INSERT INTO p1 VALUES(4, 4);
--#
INSERT INTO p1 VALUES(5, 5);
--#
INSERT INTO c1 VALUES(NULL, NULL);
--#
INSERT INTO c1 VALUES(4, 4);
--#
INSERT INTO c1 VALUES(5, 5);
--#
SELECT count(*) FROM c1;
--#
DELETE FROM p1 WHERE a = 4;
--#
SELECT d, c FROM c1;
--#
SELECT * FROM p1
--#
CREATE TABLE c1(c REFERENCES p1(b) ON UPDATE CASCADE, d);
--#
UPDATE p1 SET b = 10 WHERE b = 5;
--#
UPDATE p1 SET b = 11 WHERE b = 4;
--#
UPDATE p1 SET b = 6 WHERE b IS NULL;
--#
CREATE TABLE track(
      trackid     INTEGER,
      trackname   TEXT, 
      trackartist INTEGER REFERENCES artist(artistid) ON UPDATE CASCADE
    );
--#
UPDATE artist SET artistid = 100 WHERE artistname = 'Dean Martin';
--#
SELECT * FROM track
--#
CREATE TABLE parent(a COLLATE nocase, b, c, PRIMARY KEY(c, a));
--#
CREATE TABLE child(d DEFAULT 'a', e, f DEFAULT 'c',
      FOREIGN KEY(f, d) REFERENCES parent ON UPDATE SET DEFAULT
    );
--#
INSERT INTO parent VALUES('A', 'b', 'c');
--#
INSERT INTO parent VALUES('ONE', 'two', 'three');
--#
INSERT INTO child VALUES('one', 'two', 'three');
--#
UPDATE parent SET a = '' WHERE a = 'oNe';
--#
DELETE FROM parent WHERE a = 'A';
--#
SELECT * FROM parent;
--#
CREATE TABLE track(
      trackid     INTEGER,
      trackname   TEXT, 
      trackartist INTEGER DEFAULT 0 REFERENCES artist(artistid) ON DELETE SET DEFAULT
    );
--#
INSERT INTO track VALUES(14, 'Mr. Bojangles', 3);
--#
INSERT INTO artist VALUES(0, 'Unknown Artist');
--#
DELETE FROM artist WHERE artistname = 'Sammy Davis Jr.';
--#
CREATE TRIGGER bu BEFORE UPDATE ON parent BEGIN
      INSERT INTO parent VALUES(new.x-old.x);
    END;
--#
CREATE TABLE child(
      a DEFAULT (maxparent()) REFERENCES parent ON UPDATE SET DEFAULT
    );
--#
CREATE TRIGGER au AFTER UPDATE ON parent BEGIN
      INSERT INTO parent VALUES(new.x+old.x);
    END;
--#
INSERT INTO parent VALUES(1);
--#
INSERT INTO child VALUES(1);
--#
UPDATE parent SET x = 22;
--#
SELECT * FROM parent ORDER BY rowid; SELECT 'xxx' ; SELECT a FROM child;
--#
DELETE FROM child;
--#
DELETE FROM parent;
--#
INSERT INTO parent VALUES(-1);
--#
INSERT INTO child VALUES(-1);
--#
CREATE TABLE zeus(a INTEGER COLLATE NOCASE, b, PRIMARY KEY(a, b));
--#
CREATE TABLE apollo(c, d, 
      FOREIGN KEY(c, d) REFERENCES zeus ON UPDATE CASCADE
    );
--#
INSERT INTO zeus VALUES('abc', 'xyz');
--#
INSERT INTO apollo VALUES('ABC', 'xyz');
--#
UPDATE zeus SET a = 'aBc';
--#
SELECT * FROM apollo;
--#
UPDATE zeus SET a = 1, b = 1;
--#
SELECT typeof(c), c, typeof(d), d FROM apollo;
--#
UPDATE zeus SET a = '1';
--#
UPDATE zeus SET b = '1';
--#
UPDATE zeus SET b = NULL;
--#
CREATE TABLE child(y REFERENCES parent ON UPDATE SET NULL);
--#
INSERT INTO parent VALUES('key');
--#
INSERT INTO child VALUES('key');
--#
UPDATE parent SET x = 'key';
--#
SELECT IFNULL(y, 'null') FROM child;
--#
UPDATE parent SET x = 'key2';
--#
CREATE TABLE tbl(a, b); INSERT INTO tbl VALUES(1, 2);
--#
CREATE TABLE 'p 1 "parent one"'(a REFERENCES 'p 1 "parent one"', b, PRIMARY KEY(b));
--#
CREATE TABLE c1(c, d REFERENCES 'p 1 "parent one"' ON UPDATE CASCADE);
--#
CREATE TABLE c2(e, f, FOREIGN KEY(f) REFERENCES 'p 1 "parent one"' ON UPDATE CASCADE);
--#
CREATE TABLE c3(e, 'f col 2', FOREIGN KEY('f col 2') REFERENCES 'p 1 "parent one"' ON UPDATE CASCADE);
--#
INSERT INTO 'p 1 "parent one"' VALUES(1, 1);
--#
INSERT INTO c1 VALUES(1, 1);
--#
INSERT INTO c2 VALUES(1, 1);
--#
INSERT INTO c3 VALUES(1, 1);
--#
-- CREATE TABLE q(a, b, PRIMARY KEY(b));
--#
ALTER TABLE 'p 1 "parent one"' RENAME TO p
--#
UPDATE p SET a = 'xxx', b = 'xxx';
--#
SELECT * FROM p;
--#
SELECT sql FROM sqlite_master WHERE type = 'table'
--#
CREATE TABLE p(a, b, PRIMARY KEY(a, b));
--#
CREATE TABLE c1(c, d, FOREIGN KEY(c, d) REFERENCES p ON DELETE SET NULL);
--#
CREATE TABLE c2(c, d, FOREIGN KEY(c, d) REFERENCES p ON DELETE SET DEFAULT);
--#
CREATE TABLE c3(c, d, FOREIGN KEY(c, d) REFERENCES p ON DELETE CASCADE);
--#
CREATE TABLE c4(c, d, FOREIGN KEY(c, d) REFERENCES p ON DELETE RESTRICT);
--#
CREATE TABLE c5(c, d, FOREIGN KEY(c, d) REFERENCES p ON DELETE NO ACTION);
--#
CREATE TABLE c6(c, d, 
      FOREIGN KEY(c, d) REFERENCES p ON DELETE RESTRICT 
      DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE c7(c, d, 
      FOREIGN KEY(c, d) REFERENCES p ON DELETE NO ACTION
      DEFERRABLE INITIALLY DEFERRED
    );
--#
CREATE TABLE log(msg);
--#
CREATE TRIGGER tt AFTER DELETE ON p BEGIN
      INSERT INTO log VALUES('delete ' || old.rowid);
    END;
--#
INSERT INTO p VALUES('a', 'b');
--#
INSERT INTO c1 VALUES('a', 'b');
--#
INSERT INTO c2 VALUES('a', 'b');
--#
INSERT INTO c3 VALUES('a', 'b');
--#
DROP TABLE p;
--#
SELECT * FROM c2
--#
SELECT * FROM c3
--#
SELECT * FROM log
--#
DELETE FROM c1;
--#
DELETE FROM c2;
--#
DELETE FROM c3;
--#
INSERT INTO c5 VALUES('a', 'b')
--#
SELECT * FROM p
--#
DELETE FROM c1 ; DELETE FROM c2 ; DELETE FROM c3 ;
--#
DELETE FROM c4 ; DELETE FROM c5 ; DELETE FROM c6 ;
--#
DELETE FROM c7
--#
INSERT INTO c7 VALUES('a', 'b')
--#
CREATE TABLE p(a, b, PRIMARY KEY(a, b))
--#
INSERT INTO p VALUES('a', 'b')
--#
CREATE TABLE p(a PRIMARY KEY, b REFERENCES nosuchtable);
--#
CREATE TABLE c1(c, d, FOREIGN KEY(c, d) REFERENCES a);
--#
CREATE TABLE c2(c REFERENCES p(b), d);
--#
CREATE TABLE c3(c REFERENCES p ON DELETE SET NULL, d);
--#
INSERT INTO p VALUES(1, 2);
--#
INSERT INTO c2 VALUES(1, 2);
--#
INSERT INTO c3 VALUES(1, 2);
--#
CREATE TABLE nosuchtable(x PRIMARY KEY)
--#
DROP TABLE c1
--#
DROP TABLE c2
--#
DELETE FROM p
--#
CREATE TABLE t1(a, b) ; INSERT INTO t1 VALUES(1, 2)
--#
ALTER TABLE t1 ADD COLUMN c DEFAULT 'xxx' REFERENCES t2
--#
SELECT sql FROM sqlite_master WHERE name = 't1'
--#
CREATE TABLE p(a UNIQUE);
--#
CREATE TABLE c(b REFERENCES p(a));
--#
ALTER TABLE p RENAME TO parent;
--#
SELECT sql FROM sqlite_master WHERE name = 'c';
--#
PRAGMA legacy_alter_table = ON;
--#
PRAGMA legacy_alter_table = OFF
--#
CREATE TABLE c(b REFERENCES p(a) ON DELETE SET NULL);
--#
INSERT INTO p VALUES('x');
--#
INSERT INTO c VALUES('x');
--#
INSERT INTO p VALUES(1, 2, 3)
--#
INSERT INTO c VALUES('w', 2, 3)
--#
INSERT INTO c VALUES('x', 'x', NULL)
--#
INSERT INTO c VALUES('y', NULL, 'x')
--#
INSERT INTO c VALUES('z', NULL, NULL)
--#
CREATE TABLE cd(c, d, 
      FOREIGN KEY(c, d) REFERENCES p DEFERRABLE INITIALLY DEFERRED);
--#
CREATE TABLE ci(c, d, 
      FOREIGN KEY(c, d) REFERENCES p DEFERRABLE INITIALLY IMMEDIATE);
--#
DELETE FROM cd;
--#
CREATE TABLE t0(a PRIMARY KEY, b);
--#
INSERT INTO t0 VALUES('x0', NULL);
--#
CREATE TABLE t0(a PRIMARY KEY);
--#
INSERT INTO t0 VALUES('xxx');
--#
CREATE TABLE t1(a PRIMARY KEY, b REFERENCES t1 ON DELETE CASCADE);
--#
INSERT INTO t1 VALUES(3, 2);
--#
INSERT INTO t1 VALUES(4, 3);
--#
INSERT INTO t1 VALUES(5, 4);
--#
SELECT count(*) FROM t1 WHERE a = 1
--#
DELETE FROM t1 WHERE a = 1;
--#
CREATE TABLE c(j REFERENCES p ON UPDATE CASCADE)
--#
INSERT INTO track VALUES(1, 'track 1', 1)
--#
DELETE FROM artist WHERE artistid = 2
--#
UPDATE track SET trackartist = 5 WHERE trackid = 1
--#
DELETE FROM artist WHERE artistid = 5
--#
INSERT INTO track VALUES(14, 'Mr. Bojangles', 3)
--#
UPDATE t2 SET b = 'two' WHERE rowid = 1
--#
DELETE FROM t1 WHERE rowid = 1
--#
DELETE FROM t1 WHERE rowid = 2
--#
INSERT INTO t2 VALUES(NULL)
--#
INSERT INTO child4 VALUES('xxx', 5)
--#
INSERT INTO child5 VALUES('xxx', 6)
--#
INSERT INTO child6 VALUES(2, 3)
--#
INSERT INTO child7 VALUES(3)
--#
INSERT INTO child9 VALUES('I')
--#
INSERT INTO child9 VALUES('II')
--#
INSERT INTO child9 VALUES(NULL)
--#
INSERT INTO child10 VALUES('I', 'II', 'III')
--#
INSERT INTO child10 VALUES(1, 2, 3)
--#
INSERT INTO child10 VALUES(NULL, NULL, NULL)
--#
DELETE FROM artist WHERE artistid = 7
--#
DELETE FROM artist WHERE artistid = 6
--#
INSERT INTO song VALUES(2, 'Elvis Presley', 'Elvis Is Back!', 'Fever');
--#
INSERT INTO prince VALUES(3, 4)
--#
RELEASE one
--#
RELEASE a
--#
DELETE FROM parent WHERE p1 = 'a'
--#
UPDATE parent SET p2 = 'e' WHERE p1 = 'c'
--#
UPDATE parent SET x = 'key one' WHERE x = 'key1'
--#
DELETE FROM parent WHERE x = 'key1'
--#
REPLACE INTO parent VALUES('key1')
--#
UPDATE parent SET a = '' WHERE a = 'oNe'
--#
DELETE FROM artist WHERE artistname = 'Sammy Davis Jr.'
--#
DROP TABLE p
--#
INSERT INTO c VALUES('a', 2, 4)
--#
INSERT INTO ci VALUES('x', 'y')
--#
INSERT INTO cd VALUES('x', 'y')
--#
SELECT optimize(t4) FROM t4 LIMIT 1
--#
CREATE TABLE a1(a, b);
--#
CREATE TABLE a2(a, b, c DEFAULT 'xyz');
--#
CREATE TABLE a3(x DEFAULT 1.0, y DEFAULT 'string', z);
--#
CREATE TABLE a4(c UNIQUE, d);
--#
INSERT INTO a1 VALUES('x', 'y');
--#
INSERT INTO a4 VALUES(1, 'a');
--#
INSERT INTO a4 VALUES(2, 'a');
--#
INSERT INTO a4 VALUES(3, 'a');
--#
SELECT * FROM a4
--#
CREATE TRIGGER AFTER UPDATE ON a1 BEGIN
    INSERT INTO main.a4 VALUES(new.a, new.b);
  END;
--#
CREATE TEMP TABLE IF NOT EXISTS tmptable(a, b);
--#
CREATE TRIGGER AFTER DELETE ON a3 BEGIN
    INSERT INTO temp.tmptable VALUES(1, 2);
  END;
--#
CREATE TRIGGER AFTER UPDATE ON a1 BEGIN
    INSERT INTO a4 DEFAULT VALUES;
  END;
--#
CREATE INDEX i2 ON t1(b, a);
--#
CREATE TABLE saved(a,b,c,d,e);
--#
INSERT INTO saved SELECT * FROM sqlite_master WHERE type = 'index';
--#
DELETE FROM sqlite_master WHERE type = 'index';
--#
DELETE FROM t1 WHERE a = 3;
--#
INSERT INTO sqlite_master SELECT * FROM saved;
--#
DROP TABLE saved;
--#
CREATE INDEX i1_a ON t1(x COLLATE collA);
--#
CREATE INDEX i1_b ON t1(x COLLATE collB);
--#
INSERT INTO t1 VALUES('four');
--#
INSERT INTO t1 VALUES('five');
--#
INSERT INTO t1 VALUES('six');
--#
INSERT INTO t1 VALUES('seven');
--#
INSERT INTO t1 VALUES('eight');
--#
CREATE INDEX i2_a ON t2(x COLLATE collA);
--#
CREATE INDEX i2_b ON t2(x COLLATE collB);
--#
INSERT INTO t2 SELECT x FROM t1;
--#
CREATE INDEX aux.i1_a ON t1(x COLLATE collA);
--#
CREATE INDEX aux.i1_b ON t1(x COLLATE collB);
--#
INSERT INTO aux.t1 SELECT x FROM main.t1;
--#
CREATE TABLE collA(x);
--#
CREATE INDEX icolla_a ON collA(x COLLATE collA);
--#
CREATE INDEX icolla_b ON collA(x COLLATE collB);
--#
INSERT INTO collA SELECT x FROM t1;
--#
SELECT * FROM n1
--#
SELECT * FROM n2
--#
SELECT * FROM n3
--#
SELECT * FROM n4
--#
SELECT * FROM main.n1
--#
SELECT * FROM temp.n1
--#
SELECT * FROM at1.n1
--#
SELECT * FROM at2.n1
--#
SELECT * FROM MAIN.n1
--#
SELECT * FROM tEmP.n1
--#
SELECT * FROM aT1.n1
--#
SELECT * FROM At2.n1
--#
ATTACH 'file.db' AS aux;
--#
CREATE TEMP TABLE t1(x, y);
--#
CREATE TABLE aux.t1(x, y);
--#
SELECT * FROM xxx.n1
--#
SELECT * FROM temp.n2
--#
SELECT * FROM main.n2
--#
SELECT * FROM at1.n2
--#
SELECT * FROM at2.n2
--#
SELECT * FROM temp.t1
--#
SELECT * FROM main.t1
--#
SELECT * FROM aux.t1
--#
INSERT INTO t1 VALUES('a', 'one');
--#
INSERT INTO t1 VALUES('b', 'two');
--#
INSERT INTO t1 VALUES('c', 'three');
--#
INSERT INTO t2 VALUES('a', 'I');
--#
INSERT INTO t2 VALUES('b', 'II');
--#
INSERT INTO t2 VALUES('c', 'III');
--#
CREATE TABLE t3(a, c);
--#
INSERT INTO t3 VALUES('a', 1);
--#
INSERT INTO t3 VALUES('b', 2);
--#
CREATE TABLE t4(a, c);
--#
INSERT INTO t4 VALUES('a', NULL);
--#
INSERT INTO t4 VALUES('b', 2);
--#
CREATE TABLE xx(x, y);
--#
INSERT INTO xx VALUES('IiJlsIPepMuAhU', X'10B00B897A15BAA02E3F98DCE8F2');
--#
INSERT INTO xx VALUES(NULL, -16.87);
--#
INSERT INTO xx VALUES(-17.89, 'linguistically');
--#
CREATE TABLE x2(c, d, e);
--#
CREATE TABLE x3(f, g, h, i);
--#
-- x1: 3 rows, 2 columns
  INSERT INTO x1 VALUES(24, 'converging');
--#
INSERT INTO x1 VALUES(NULL, X'CB71');
--#
INSERT INTO x1 VALUES('blonds', 'proprietary');
--#
-- x2: 2 rows, 3 columns
  INSERT INTO x2 VALUES(-60.06, NULL, NULL);
--#
INSERT INTO x2 VALUES(-58, NULL, 1.21);
--#
-- x3: 5 rows, 4 columns
  INSERT INTO x3 VALUES(-39.24, NULL, 'encompass', -1);
--#
INSERT INTO x3 VALUES('presenting', 51, 'reformation', 'dignified');
--#
INSERT INTO x3 VALUES('conducting', -87.24, 37.56, NULL);
--#
INSERT INTO x3 VALUES('coldest', -96, 'dramatists', 82.3);
--#
INSERT INTO x3 VALUES('alerting', NULL, -93.79, NULL);
--#
SELECT * FROM t1, t2
--#
SELECT * FROM t1 AS x, t1 AS y
--#
CREATE TABLE t5(a COLLATE nocase, b COLLATE binary);
--#
INSERT INTO t5 VALUES('AA', 'cc');
--#
INSERT INTO t5 VALUES('BB', 'dd');
--#
INSERT INTO t5 VALUES(NULL, NULL);
--#
CREATE TABLE t6(a COLLATE binary, b COLLATE nocase);
--#
INSERT INTO t6 VALUES('aa', 'cc');
--#
INSERT INTO t6 VALUES('bb', 'DD');
--#
INSERT INTO t6 VALUES(NULL, NULL);
--#
CREATE TABLE t8(a, d, e);
--#
INSERT INTO t7 VALUES('x', 'ex',  24);
--#
INSERT INTO t7 VALUES('y', 'why', 25);
--#
INSERT INTO t8 VALUES('x', 'abc', 24);
--#
INSERT INTO t8 VALUES('z', 'ghi', 26);
--#
CREATE TABLE t10(x, y);
--#
INSERT INTO t10 VALUES(1, 'true');
--#
INSERT INTO t10 VALUES(0, 'false');
--#
CREATE TABLE x1(k, x, y, z);
--#
INSERT INTO x1 VALUES(1, 'relinquished', 'aphasia', 78.43);
--#
INSERT INTO x1 VALUES(2, X'A8E8D66F',    X'07CF',   -81);
--#
INSERT INTO x1 VALUES(3, -22,            -27.57,    NULL);
--#
INSERT INTO x1 VALUES(4, NULL,           'bygone',  'picky');
--#
INSERT INTO x1 VALUES(5, NULL,           96.28,     NULL);
--#
INSERT INTO x1 VALUES(6, 0,              1,         2);
--#
CREATE TABLE x2(k, x, y2);
--#
INSERT INTO x2 VALUES(1, 50, X'B82838');
--#
INSERT INTO x2 VALUES(5, 84.79, 65.88);
--#
INSERT INTO x2 VALUES(3, -22, X'0E1BE452A393');
--#
INSERT INTO x2 VALUES(7, 'mistrusted', 'standardized');
--#
SELECT k FROM x1 WHERE x
--#
SELECT k FROM x1 WHERE y
--#
SELECT k FROM x1 WHERE z
--#
SELECT k FROM x1 WHERE '1'||z
--#
SELECT k FROM x1 WHERE x IS NULL
--#
SELECT k FROM x1 WHERE z - 78.43
--#
SELECT k FROM x1 LEFT JOIN x2 USING(k)
--#
SELECT k FROM x1 LEFT JOIN x2 USING(k) WHERE x2.k ORDER BY +k
--#
SELECT k FROM x1 LEFT JOIN x2 USING(k) WHERE x2.k IS NULL
--#
SELECT k FROM x1 NATURAL JOIN x2 WHERE x2.k
--#
SELECT k FROM x1 NATURAL JOIN x2 WHERE x2.k-3
--#
CREATE TABLE z1(a, b, c);
--#
CREATE TABLE z2(d, e);
--#
CREATE TABLE z3(a, b);
--#
INSERT INTO z1 VALUES(51.65, -59.58, 'belfries');
--#
INSERT INTO z1 VALUES(-5, NULL, 75);
--#
INSERT INTO z1 VALUES(-2.2, -23.18, 'suiters');
--#
INSERT INTO z1 VALUES(NULL, 67, 'quartets');
--#
INSERT INTO z1 VALUES(-1.04, -32.3, 'aspen');
--#
INSERT INTO z1 VALUES(63, 'born', -26);
--#
INSERT INTO z2 VALUES(NULL, 21);
--#
INSERT INTO z2 VALUES(36, 6);
--#
INSERT INTO z3 VALUES('subsistence', 'gauze');
--#
INSERT INTO z3 VALUES(49.17, -67);
--#
CREATE TABLE a1(one PRIMARY KEY, two);
--#
INSERT INTO a1 VALUES(2, 3);
--#
INSERT INTO a1 VALUES(3, 6);
--#
INSERT INTO a1 VALUES(4, 10);
--#
CREATE TABLE a2(one PRIMARY KEY, three);
--#
INSERT INTO a2 VALUES(1, 1);
--#
INSERT INTO a2 VALUES(3, 2);
--#
INSERT INTO a2 VALUES(6, 3);
--#
INSERT INTO a2 VALUES(10, 4);
--#
CREATE TABLE b1(one PRIMARY KEY, two);
--#
INSERT INTO b1 VALUES(1, 'o');
--#
INSERT INTO b1 VALUES(4, 'f');
--#
INSERT INTO b1 VALUES(3, 't');
--#
INSERT INTO b1 VALUES(2, 't');
--#
INSERT INTO b1 VALUES(5, 'f');
--#
INSERT INTO b1 VALUES(7, 's');
--#
INSERT INTO b1 VALUES(6, 's');
--#
CREATE TABLE b2(x, y);
--#
INSERT INTO b2 VALUES(NULL, 0);
--#
INSERT INTO b2 VALUES(NULL, 1);
--#
INSERT INTO b2 VALUES('xyz', 2);
--#
INSERT INTO b2 VALUES('abc', 3);
--#
INSERT INTO b2 VALUES('xyz', 4);
--#
CREATE TABLE b3(a COLLATE nocase, b COLLATE binary);
--#
INSERT INTO b3 VALUES('abc', 'abc');
--#
INSERT INTO b3 VALUES('aBC', 'aBC');
--#
INSERT INTO b3 VALUES('Def', 'Def');
--#
INSERT INTO b3 VALUES('dEF', 'dEF');
--#
CREATE TABLE c1(up, down);
--#
INSERT INTO c1 VALUES('x', 1);
--#
INSERT INTO c1 VALUES('x', 2);
--#
INSERT INTO c1 VALUES('x', 4);
--#
INSERT INTO c1 VALUES('x', 8);
--#
INSERT INTO c1 VALUES('y', 16);
--#
INSERT INTO c1 VALUES('y', 32);
--#
CREATE TABLE c2(i, j);
--#
INSERT INTO c2 VALUES(1, 0);
--#
INSERT INTO c2 VALUES(2, 1);
--#
INSERT INTO c2 VALUES(3, 3);
--#
INSERT INTO c2 VALUES(4, 6);
--#
INSERT INTO c2 VALUES(5, 10);
--#
INSERT INTO c2 VALUES(6, 15);
--#
INSERT INTO c2 VALUES(7, 21);
--#
INSERT INTO c2 VALUES(8, 28);
--#
INSERT INTO c2 VALUES(9, 36);
--#
CREATE TABLE c3(i PRIMARY KEY, k TEXT);
--#
INSERT INTO c3 VALUES(1,  'hydrogen');
--#
INSERT INTO c3 VALUES(2,  'helium');
--#
INSERT INTO c3 VALUES(3,  'lithium');
--#
INSERT INTO c3 VALUES(4,  'beryllium');
--#
INSERT INTO c3 VALUES(5,  'boron');
--#
INSERT INTO c3 VALUES(94, 'plutonium');
--#
CREATE TABLE h1(a, b);
--#
INSERT INTO h1 VALUES(1, 'one');
--#
INSERT INTO h1 VALUES(1, 'I');
--#
INSERT INTO h1 VALUES(1, 'i');
--#
INSERT INTO h1 VALUES(4, 'four');
--#
INSERT INTO h1 VALUES(4, 'IV');
--#
INSERT INTO h1 VALUES(4, 'iv');
--#
CREATE TABLE h2(x COLLATE nocase);
--#
INSERT INTO h2 VALUES('One');
--#
INSERT INTO h2 VALUES('Two');
--#
INSERT INTO h2 VALUES('Three');
--#
INSERT INTO h2 VALUES('Four');
--#
INSERT INTO h2 VALUES('one');
--#
INSERT INTO h2 VALUES('two');
--#
INSERT INTO h2 VALUES('three');
--#
INSERT INTO h2 VALUES('four');
--#
CREATE TABLE h3(c, d);
--#
INSERT INTO h3 VALUES(1, NULL);
--#
INSERT INTO h3 VALUES(2, NULL);
--#
INSERT INTO h3 VALUES(3, NULL);
--#
INSERT INTO h3 VALUES(4, '2');
--#
INSERT INTO h3 VALUES(5, NULL);
--#
INSERT INTO h3 VALUES(6, '2,3');
--#
INSERT INTO h3 VALUES(7, NULL);
--#
INSERT INTO h3 VALUES(8, '2,4');
--#
INSERT INTO h3 VALUES(9, '3');
--#
CREATE TABLE j1(a, b, c);
--#
CREATE TABLE j2(e, f);
--#
CREATE TABLE j3(g);
--#
CREATE TABLE q1(a TEXT, b INTEGER, c);
--#
CREATE TABLE q2(d NUMBER, e BLOB);
--#
CREATE TABLE q3(f REAL, g);
--#
INSERT INTO q1 VALUES(16, -87.66, NULL);
--#
INSERT INTO q1 VALUES('legible', 94, -42.47);
--#
INSERT INTO q1 VALUES('beauty', 36, NULL);
--#
INSERT INTO q2 VALUES('legible', 1);
--#
INSERT INTO q2 VALUES('beauty', 2);
--#
INSERT INTO q2 VALUES(-65.91, 4);
--#
INSERT INTO q2 VALUES('emanating', -16.56);
--#
INSERT INTO q3 VALUES('beauty', 2);
--#
CREATE TABLE y1(a COLLATE nocase, b COLLATE binary, c);
--#
INSERT INTO y1 VALUES('Abc', 'abc', 'aBC');
--#
CREATE TABLE w1(a TEXT, b NUMBER);
--#
CREATE TABLE w2(a, b TEXT);
--#
INSERT INTO w1 VALUES('1', 4.1);
--#
INSERT INTO w2 VALUES(1, 4.1);
--#
CREATE TABLE d1(x, y, z);
--#
INSERT INTO d1 VALUES(1, 2, 3);
--#
INSERT INTO d1 VALUES(2, 5, -1);
--#
INSERT INTO d1 VALUES(1, 2, 8);
--#
INSERT INTO d1 VALUES(1, 2, 7);
--#
INSERT INTO d1 VALUES(2, 4, 93);
--#
INSERT INTO d1 VALUES(1, 2, -20);
--#
INSERT INTO d1 VALUES(1, 4, 93);
--#
INSERT INTO d1 VALUES(1, 5, -1);
--#
CREATE TABLE d2(a, b);
--#
INSERT INTO d2 VALUES('gently', 'failings');
--#
INSERT INTO d2 VALUES('commercials', 'bathrobe');
--#
INSERT INTO d2 VALUES('iterate', 'sexton');
--#
INSERT INTO d2 VALUES('babied', 'charitableness');
--#
INSERT INTO d2 VALUES('solemnness', 'annexed');
--#
INSERT INTO d2 VALUES('rejoicing', 'liabilities');
--#
INSERT INTO d2 VALUES('pragmatist', 'guarded');
--#
INSERT INTO d2 VALUES('barked', 'interrupted');
--#
INSERT INTO d2 VALUES('reemphasizes', 'reply');
--#
INSERT INTO d2 VALUES('lad', 'relenting');
--#
CREATE TABLE d3(a);
--#
INSERT INTO d3 VALUES('text');
--#
INSERT INTO d3 VALUES(14.1);
--#
INSERT INTO d3 VALUES(13);
--#
INSERT INTO d3 VALUES(X'78787878');
--#
INSERT INTO d3 VALUES(15);
--#
INSERT INTO d3 VALUES(12.9);
--#
INSERT INTO d3 VALUES(null);
--#
CREATE TABLE d4(x COLLATE nocase);
--#
INSERT INTO d4 VALUES('abc');
--#
INSERT INTO d4 VALUES('ghi');
--#
INSERT INTO d4 VALUES('DEF');
--#
INSERT INTO d4 VALUES('JKL');
--#
SELECT a FROM d3 ORDER BY a
--#
SELECT a FROM d3 ORDER BY a DESC
--#
SELECT x FROM d4 ORDER BY 1 COLLATE binary
--#
SELECT x COLLATE binary FROM d4 ORDER BY 1 COLLATE nocase
--#
SELECT x COLLATE binary FROM d4 ORDER BY 1
--#
SELECT x COLLATE binary FROM d4 ORDER BY x
--#
SELECT x COLLATE binary AS x FROM d4 ORDER BY x
--#
SELECT x AS y FROM d4 ORDER BY y
--#
SELECT x||'' FROM d4 ORDER BY x
--#
SELECT x FROM d4 ORDER BY x||''
--#
CREATE TABLE d5(a, b);
--#
CREATE TABLE d6(c, d);
--#
CREATE TABLE d7(e, f);
--#
INSERT INTO d5 VALUES(1, 'f');
--#
INSERT INTO d6 VALUES(2, 'e');
--#
INSERT INTO d7 VALUES(3, 'd');
--#
INSERT INTO d5 VALUES(4, 'c');
--#
INSERT INTO d6 VALUES(5, 'b');
--#
INSERT INTO d7 VALUES(6, 'a');
--#
CREATE TABLE d8(x COLLATE nocase);
--#
CREATE TABLE d9(y COLLATE nocase);
--#
INSERT INTO d8 VALUES('a');
--#
INSERT INTO d9 VALUES('B');
--#
INSERT INTO d8 VALUES('c');
--#
INSERT INTO d9 VALUES('D');
--#
CREATE TABLE f1(a, b);
--#
INSERT INTO f1 VALUES(26, 'z');
--#
INSERT INTO f1 VALUES(25, 'y');
--#
INSERT INTO f1 VALUES(24, 'x');
--#
INSERT INTO f1 VALUES(23, 'w');
--#
INSERT INTO f1 VALUES(22, 'v');
--#
INSERT INTO f1 VALUES(21, 'u');
--#
INSERT INTO f1 VALUES(20, 't');
--#
INSERT INTO f1 VALUES(19, 's');
--#
INSERT INTO f1 VALUES(18, 'r');
--#
INSERT INTO f1 VALUES(17, 'q');
--#
INSERT INTO f1 VALUES(16, 'p');
--#
INSERT INTO f1 VALUES(15, 'o');
--#
INSERT INTO f1 VALUES(14, 'n');
--#
INSERT INTO f1 VALUES(13, 'm');
--#
INSERT INTO f1 VALUES(12, 'l');
--#
INSERT INTO f1 VALUES(11, 'k');
--#
INSERT INTO f1 VALUES(10, 'j');
