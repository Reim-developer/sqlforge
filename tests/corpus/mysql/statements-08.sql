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
-- source: t/func_system.test:17
select charset(user());
--#
-- source: t/func_system.test:19
select version()>="3.23.29";
--#
-- source: t/func_system.test:20
select version()>=_utf8mb3"3.23.29";
--#
-- source: t/func_system.test:21
select version()>=_latin1"3.23.29";
--#
-- source: t/func_system.test:22
select charset(version());
--#
-- source: t/func_system.test:23
explain select database(), user();
--#
-- source: t/func_system.test:32
select charset(charset(_utf8mb3'a')), charset(collation(_utf8mb3'a'));
--#
-- source: t/func_system.test:33
select collation(charset(_utf8mb3'a')), collation(collation(_utf8mb3'a'));
--#
-- source: t/func_system.test:34
create table t1 select charset(_utf8mb3'a'), collation(_utf8mb3'a');
--#
-- source: t/func_system.test:41
select TRUE,FALSE,NULL;
--#
-- source: t/func_system.test:47
create table t1 (c1 char(5)) character set=latin1;
--#
-- source: t/func_system.test:48
insert into t1 values('row 1');
--#
-- source: t/func_system.test:49
insert into t1 values('row 2');
--#
-- source: t/func_system.test:50
insert into t1 values('row 3');
--#
-- source: t/func_system.test:51
select concat(user(), '--', c1) from t1;
--#
-- source: t/func_system.test:52
select concat(database(), '--', c1) from t1;
--#
-- source: t/func_system.test:58
create table t1 (a char(10)) character set latin1;
--#
-- source: t/func_system.test:59
select * from t1 where a=version();
--#
-- source: t/func_system.test:60
select * from t1 where a=database();
--#
-- source: t/func_system.test:61
select * from t1 where a=user();
--#
-- source: t/func_system.test:63
select left(concat(a,version()),1) from t1;
--#
-- source: t/func_system.test:85
SELECT DATABASE();
--#
-- source: t/func_system.test:86
SELECT DATABASE() UNION SELECT DATABASE();
--#
-- source: t/func_system.test:87
SELECT DATABASE() UNION ALL SELECT DATABASE();
--#
-- source: t/func_test.test:7
select 0=0,1>0,1>=1,1<0,1<=0,1!=0,strcmp("abc","abcd"),strcmp("b","a"),strcmp("a","a") ;
--#
-- source: t/func_test.test:8
select "a"<"b","a"<="b","b">="a","b">"a","a"="A","a"<>"b";
--#
-- source: t/func_test.test:9
select "a "="A", "A "="a", "a  " <= "A b";
--#
-- source: t/func_test.test:10
select "abc" like "a%", "abc" not like "%d%", "a%" like "a\%","abc%" like "a%\%","abcd" like "a%b_%d", "a" like "%%a","abcde" like "a%_e","abc" like "abc%";
--#
-- source: t/func_test.test:11
select "a" like "%%b","a" like "%%ab","ab" like "a\%", "ab" like "_", "ab" like "ab_", "abc" like "%_d", "abc" like "abc%d";
--#
-- source: t/func_test.test:12
select '?' like '|%', '?' like '|%' ESCAPE '|', '%' like '|%', '%' like '|%' ESCAPE '|', '%' like '%';
--#
-- source: t/func_test.test:13
select 'abc' like '%c','abcabc' like '%c',  "ab" like "", "ab" like "a", "ab" like "ab";
--#
-- source: t/func_test.test:15
select "aba" regexp concat("^","a");
--#
-- source: t/func_test.test:16
select !0,NOT 0=1,!(0=0),1 AND 1,1 && 0,0 OR 1,1 || NULL, 1=1 or 1=1 and 1=0;
--#
-- source: t/func_test.test:17
select 2 between 1 and 3, "monty" between "max" and "my",2=2 and "monty" between "max" and "my" and 3=3;
--#
-- source: t/func_test.test:18
select 'b' between 'a' and 'c', 'B' between 'a' and 'c';
--#
-- source: t/func_test.test:19
select 2 in (3,2,5,9,5,1),"monty" in ("david","monty","allan"), 1.2 in (1.4,1.2,1.0);
--#
-- source: t/func_test.test:20
select -1.49 or -1.49,0.6 or 0.6;
--#
-- source: t/func_test.test:21
select 3 ^ 11, 1 ^ 1, 1 ^ 0, 1 ^ NULL, NULL ^ 1;
--#
-- source: t/func_test.test:22
explain select 3 ^ 11, 1 ^ 1, 1 ^ 0, 1 ^ NULL, NULL ^ 1;
--#
-- source: t/func_test.test:23
select 1 XOR 1, 1 XOR 0, 0 XOR 1, 0 XOR 0, NULL XOR 1, 1 XOR NULL, 0 XOR NULL;
--#
-- source: t/func_test.test:24
select 1 like 2 xor 2 like 1;
--#
-- source: t/func_test.test:25
select 10 % 7, 10 mod 7, 10 div 3;
--#
-- source: t/func_test.test:26
explain select 10 % 7, 10 mod 7, 10 div 3;
--#
-- source: t/func_test.test:27
select 18446744073709551615, 18446744073709551615 DIV 1, 18446744073709551615 DIV 2;
--#
-- source: t/func_test.test:28
explain select (1 << 64)-1, ((1 << 64)-1) DIV 1, ((1 << 64)-1) DIV 2;
--#
-- source: t/func_test.test:33
select * from t1 where 1 xor 1;
--#
-- source: t/func_test.test:34
explain select * from t1 where 1 xor 1;
--#
-- source: t/func_test.test:35
select - a from t1;
--#
-- source: t/func_test.test:36
explain select - a from t1;
--#
-- source: t/func_test.test:43
select 5 between 0 and 10 between 0 and 1,(5 between 0 and 10) between 0 and 1;
--#
-- source: t/func_test.test:44
select 1 and 2 between 2 and 10, 2 between 2 and 10 and 1;
--#
-- source: t/func_test.test:45
select 1 and 0 or 2, 2 or 1 and 0;
--#
-- source: t/func_test.test:50
select _koi8r'a' = _koi8r'A';
--#
-- source: t/func_test.test:51
select _koi8r'a' = _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:52
explain select _koi8r'a' = _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:53
select _koi8r'a' = _koi8r'A' COLLATE koi8r_bin;
--#
-- source: t/func_test.test:54
select _koi8r'a' COLLATE koi8r_general_ci = _koi8r'A';
--#
-- source: t/func_test.test:55
select _koi8r'a' COLLATE koi8r_bin = _koi8r'A';
--#
-- source: t/func_test.test:57
select _koi8r'a' COLLATE koi8r_bin = _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:59
select _koi8r'a' = _latin1'A';
--#
-- source: t/func_test.test:61
select strcmp(_koi8r'a', _koi8r'A');
--#
-- source: t/func_test.test:62
select strcmp(_koi8r'a', _koi8r'A' COLLATE koi8r_general_ci);
--#
-- source: t/func_test.test:63
select strcmp(_koi8r'a', _koi8r'A' COLLATE koi8r_bin);
--#
-- source: t/func_test.test:64
select strcmp(_koi8r'a' COLLATE koi8r_general_ci, _koi8r'A');
--#
-- source: t/func_test.test:65
select strcmp(_koi8r'a' COLLATE koi8r_bin, _koi8r'A');
--#
-- source: t/func_test.test:67
select strcmp(_koi8r'a' COLLATE koi8r_general_ci, _koi8r'A' COLLATE koi8r_bin);
--#
-- source: t/func_test.test:69
select strcmp(_koi8r'a', _latin1'A');
--#
-- source: t/func_test.test:71
select _koi8r'a' LIKE _koi8r'A';
--#
-- source: t/func_test.test:72
select _koi8r'a' LIKE _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:73
select _koi8r'a' LIKE _koi8r'A' COLLATE koi8r_bin;
--#
-- source: t/func_test.test:74
select _koi8r'a' COLLATE koi8r_general_ci LIKE _koi8r'A';
--#
-- source: t/func_test.test:75
select _koi8r'a' COLLATE koi8r_bin LIKE _koi8r'A';
--#
-- source: t/func_test.test:77
select _koi8r'a' COLLATE koi8r_general_ci LIKE _koi8r'A' COLLATE koi8r_bin;
--#
-- source: t/func_test.test:79
select _koi8r'a' LIKE _latin1'A';
--#
-- source: t/func_test.test:88
INSERT INTO t2 VALUES (1,'Everyone',2),(2,'Help',3),(3,'Customer Support',1);
--#
-- source: t/func_test.test:89
SELECT f_acc.`rank`, a1.`rank`, a2.`rank`  FROM t1 LEFT JOIN t1 f1 ON  (f1.access_id=1 AND f1.faq_group_id = t1.faq_group_id) LEFT JOIN t2 a1 ON (a1.access_id =  f1.access_id) LEFT JOIN t1 f2 ON (f2.access_id=3 AND  f2.faq_group_id = t1.faq_group_id) LEFT  JOIN t2 a2 ON (a2.access_id = f2.access_id), t2 f_acc WHERE LEAST(a1.`rank`,a2.`rank`) =  f_acc.`rank`;
--#
-- source: t/func_test.test:95
CREATE TABLE t1 (d varchar(6), k int);
--#
-- source: t/func_test.test:96
INSERT INTO t1 VALUES (NULL, 2);
--#
-- source: t/func_test.test:97
SELECT GREATEST(d,d) FROM t1 WHERE k=2;
--#
-- source: t/func_test.test:104
select 1197.90 mod 50;
--#
-- source: t/func_test.test:105
select 5.1 mod 3, 5.1 mod -3, -5.1 mod 3, -5.1 mod -3;
--#
-- source: t/func_test.test:111
select 5 mod 3, 5 mod -3, -5 mod 3, -5 mod -3;
--#
-- source: t/func_test.test:117
select (12%0) <=> null      as '1';
--#
-- source: t/func_test.test:118
select (12%0) is null       as '1';
--#
-- source: t/func_test.test:119
select 12%0                 as 'NULL';
--#
-- source: t/func_test.test:120
select 12%2                 as '0';
--#
-- source: t/func_test.test:121
select 12%NULL              as 'NULL';
--#
-- source: t/func_test.test:122
select 12 % null            as 'NULL';
--#
-- source: t/func_test.test:123
select null % 12            as 'NULL';
--#
-- source: t/func_test.test:124
select null % 0             as 'NULL';
--#
-- source: t/func_test.test:125
select 0 % null             as 'NULL';
--#
-- source: t/func_test.test:126
select null % null          as 'NULL';
--#
-- source: t/func_test.test:128
select (12 mod 0) <=> null  as '1';
--#
-- source: t/func_test.test:129
select (12 mod 0) is null   as '1';
--#
-- source: t/func_test.test:130
select 12 mod 0             as 'NULL';
--#
-- source: t/func_test.test:131
select 12 mod 2             as '0';
--#
-- source: t/func_test.test:132
select 12 mod null          as 'NULL';
--#
-- source: t/func_test.test:133
select null mod 12          as 'NULL';
--#
-- source: t/func_test.test:134
select null mod 0           as 'NULL';
--#
-- source: t/func_test.test:135
select 0 mod null           as 'NULL';
--#
-- source: t/func_test.test:136
select null mod null        as 'NULL';
--#
-- source: t/func_test.test:138
select mod(12.0, 0)         as 'NULL';
--#
-- source: t/func_test.test:139
select mod(12, 0.0)         as 'NULL';
--#
-- source: t/func_test.test:140
select mod(12, NULL)        as 'NULL';
--#
-- source: t/func_test.test:141
select mod(12.0, NULL)      as 'NULL';
--#
-- source: t/func_test.test:142
select mod(NULL, 2)         as 'NULL';
--#
-- source: t/func_test.test:143
select mod(NULL, 2.0)       as 'NULL';
--#
-- source: t/func_test.test:150
insert into t1 values (1,2), (2,3), (3,4), (4,5);
--#
-- source: t/func_test.test:151
select * from t1 where a not between 1 and 2;
--#
-- source: t/func_test.test:152
select * from t1 where a not between 1 and 2 and b not between 3 and 4;
--#
-- source: t/func_test.test:159
SELECT GREATEST(1,NULL) FROM DUAL;
--#
-- source: t/func_test.test:160
SELECT LEAST('xxx','aaa',NULL,'yyy') FROM DUAL;
--#
-- source: t/func_test.test:161
SELECT LEAST(1.1,1.2,NULL,1.0) FROM DUAL;
--#
-- source: t/func_test.test:162
SELECT GREATEST(1.5E+2,1.3E+2,NULL) FROM DUAL;
--#
-- source: t/func_test.test:171
SELECT greatest( 9223372036854775807 , 9223372036854775808 ) as g;
--#
-- source: t/func_test.test:172
SELECT least   ( 9223372036854775807 , 9223372036854775808 ) as l;
--#
-- source: t/func_test.test:174
SELECT greatest (9223372036854775808, -1, 18446744073709551615 ) as g;
--#
-- source: t/func_test.test:175
SELECT least    (9223372036854775808, -1, 18446744073709551615 ) as l;
--#
-- source: t/func_test.test:177
SELECT greatest (9223372036854775808, 18446744073709551615) as g;
--#
-- source: t/func_test.test:178
SELECT least    (9223372036854775808, 18446744073709551615) as l;
--#
-- source: t/func_test.test:180
CREATE TABLE t1 AS SELECT greatest(-1, 9223372036854775808);
--#
-- source: t/func_test.test:181
CREATE TABLE t2 AS SELECT greatest(9223372036854775808, 9223372036854775808);
--#
-- source: t/func_test.test:193
select greatest(1,_utf16'.',_utf8mb3'');
--#
-- source: t/func_test.test:297
SELECT GREATEST('11', '5', '2');
--#
-- source: t/func_test.test:298
SELECT GREATEST('11', 5, 2);
--#
-- source: t/func_test.test:299
SELECT GREATEST(11, 5, 2);
--#
-- source: t/func_test.test:300
SELECT LEAST('11', '5', '2');
--#
-- source: t/func_test.test:301
SELECT LEAST('11', 5, 2);
--#
-- source: t/func_test.test:302
SELECT LEAST(11, 5, 2);
--#
-- source: t/func_test.test:323
SELECT GREATEST('11', '5', '2') + 0;
--#
-- source: t/func_test.test:324
SELECT GREATEST('11', 5, 2) + 0;
--#
-- source: t/func_test.test:325
SELECT GREATEST(11, 5, 2) + 0;
--#
-- source: t/func_test.test:331
SELECT GREATEST('11', '5', '2') + 0.00;
--#
-- source: t/func_test.test:332
SELECT GREATEST('11', 5, 2) + 0.00;
--#
-- source: t/func_test.test:333
SELECT GREATEST(11, 5, 2) + 0.00;
--#
-- source: t/func_test.test:347
CREATE TABLE t1 (a DATETIME, b BLOB, c TEXT, d CHAR(10), e BINARY(10),
f VARBINARY(10));
--#
-- source: t/func_test.test:350
INSERT INTO t1 VALUES ('2017-02-02 12:00:00', @a, @a, @a, @a, @a);
--#
-- source: t/func_test.test:351
SELECT GREATEST(a, b), GREATEST(a, c), GREATEST(a, d), GREATEST(a, e),
GREATEST(a, f) FROM t1;
--#
-- source: t/func_test.test:360
CREATE TABLE t1 (a INT PRIMARY KEY, b BIGINT(20) UNSIGNED);
--#
-- source: t/func_test.test:361
INSERT INTO t1 VALUES (1, 13836376518955650385);
--#
-- source: t/func_test.test:362
INSERT INTO t1 VALUES (1, 13836376518955650385) ON DUPLICATE KEY UPDATE b=GREATEST(b, VALUES(b));
--#
-- source: t/func_test.test:381
CREATE TABLE t0017 (
  c0002 bigint(20) NOT NULL
);
--#
-- source: t/func_test.test:385
INSERT INTO t0017 (c0002)
VALUES (0);
--#
-- source: t/func_test.test:388
SELECT greatest(18446744073709551615, NULL)
FROM t0017;
--#
-- source: t/func_test.test:391
SELECT
count(greatest(18446744073709551615, NULL))
FROM t0017;
--#
-- source: t/func_test.test:395
DROP TABLE t0017;
--#
-- source: t/func_test.test:403
CREATE TABLE t1 (c1 INT UNSIGNED, c2 INT UNSIGNED);
--#
-- source: t/func_test.test:404
INSERT INTO t1 VALUES (202, 1);
--#
-- source: t/func_test.test:405
SELECT * FROM t1 WHERE (GREATEST(c1, c2) = 42) AND (c2 = 1);
--#
-- source: t/func_test.test:420
CREATE TABLE t1 (a DOUBLE, b DOUBLE);
--#
-- source: t/func_test.test:421
CREATE TABLE t2 (a INTEGER, b INTEGER);
--#
-- source: t/func_test.test:423
INSERT INTO t1 values(1, NULL), (1, 1);
--#
-- source: t/func_test.test:424
INSERT INTO t2 values(1, NULL), (1, 1);
--#
-- source: t/func_test.test:426
SELECT SUM(LEAST(a, b)) FROM t1;
--#
-- source: t/func_test.test:427
SELECT SUM(LEAST(a, b)) FROM t2;
--#
-- source: t/func_test.test:437
CREATE TABLE t1 (
c1 VARCHAR(10),
c2 VARCHAR(10),
c3 DATE NOT NULL,
c4 INT,
UNIQUE KEY ix (c1, c3 DESC, c4 DESC));
--#
-- source: t/func_test.test:444
EXPLAIN
SELECT c1 FROM t1
WHERE c1= 'abc' AND
      c2 IN ('def') AND
      c3 BETWEEN '2022-03-16' AND '2022-03-16'
ORDER BY c3 DESC;
--#
-- source: t/func_test.test:457
CREATE TABLE T4 (
  F1 DATE,
  F2 DATETIME,
  F3 TIMESTAMP,
  F4 INTEGER,
  F5 TIME
);
--#
-- source: t/func_test.test:465
INSERT INTO T4 VALUES
('2018-10-10', '2018-11-11 01:01:01', '2018-10-10 02:02:02', 19590425, '838:01:01'),
('2018-12-31', '2018-12-31 23:59:59', '2019-01-01 00:00:01', 19590425, '000:01:01'),
('1901-12-31', '1901-12-31 23:59:59', '1971-01-01 00:00:01', 20220801, '800:01:01'),
('2060-12-31', '2060-12-31 23:59:59', '2037-01-01 00:00:01', 12350101, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 12350101, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 20601231, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 20601231, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 20601231, '01:01:01');
--#
-- source: t/func_test.test:475
SELECT GREATEST(F4, F1) FROM T4;
--#
-- source: t/func_test.test:476
SELECT GREATEST(F1, F4) FROM T4;
--#
-- source: t/func_test.test:478
SELECT GREATEST(F1, F4, F3) FROM T4;
--#
-- source: t/func_test.test:479
SELECT GREATEST(F3, F4, F1) FROM T4;
--#
-- source: t/func_test.test:481
SELECT GREATEST(F1, F4, F2) FROM T4;
--#
-- source: t/func_test.test:483
DROP TABLE T4;
--#
-- source: t/func_test.test:490
CREATE TABLE t1 (
  c1 datetime NOT NULL,
  c2 varchar(7) NOT NULL
);
--#
-- source: t/func_test.test:495
INSERT INTO t1 VALUES
('1900-01-01 10:10:10','zgkt'),
('2000-08-19 10:10:10','yzgk'),
('2005-10-18 17:41:54','tyz'),
('2000-03-03 23:40:04','ityzg'),
('1900-01-01 10:10:10','wityzg');
--#
-- source: t/func_test.test:503
SELECT
  CONVERT(LEAST(c1,
                CASE (COT(c2)) WHEN c1 THEN c2 ELSE 0 END ),
          SIGNED)
FROM t1;
--#
-- source: t/func_test.test:517
CREATE TABLE t1 (
  c1 datetime NOT NULL
) ;
--#
-- source: t/func_test.test:520
INSERT INTO t1 VALUES
('2007-05-16 19:15:59'),
('2004-10-19 22:37:33'),
('2000-08-16 05:05:15'),
('2001-11-04 19:07:55');
--#
-- source: t/func_test.test:527
SELECT
STD( c1 % '2006-08-23 21:41:12.036166' )
FROM t1
GROUP BY BIN_TO_UUID( c1 ),
         CAST( LEAST( c1, CONVERT(c1, UNSIGNED) ) AS DECIMAL );
--#
-- source: t/func_test.test:539
CREATE TABLE t(id INT PRIMARY KEY,
               set_col SET('a', 'b', 'c'),
               enum_col ENUM('d', 'e'));
--#
-- source: t/func_test.test:543
INSERT INTO t VALUES (1, 'a,b', 'd'), (2, 'b,c', 'e');
--#
-- source: t/func_test.test:546
SELECT LEAST(set_col, NULL) AS col1,
       LEAST(NULL, set_col) AS col2,
       LEAST(set_col, set_col) AS col3,
       LEAST(set_col, enum_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:553
SELECT GREATEST(set_col, NULL) AS col1,
       GREATEST(NULL, set_col) AS col2,
       GREATEST(set_col, set_col) AS col3,
       GREATEST(set_col, enum_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:560
SELECT LEAST(enum_col, NULL) AS col1,
       LEAST(NULL, enum_col) AS col2,
       LEAST(enum_col, enum_col) AS col3,
       LEAST(enum_col, set_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:567
SELECT GREATEST(enum_col, NULL) AS col1,
       GREATEST(NULL, enum_col) AS col2,
       GREATEST(enum_col, enum_col) AS col3,
       GREATEST(enum_col, set_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:585
INSERT INTO t VALUES('a', 'a', 'a', 'a');
--#
-- source: t/func_test.test:586
SELECT GREATEST(_utf8mb4 'a', a) FROM t;
--#
-- source: t/func_test.test:592
SELECT GREATEST(_utf8mb4 'a', b) FROM t;
--#
-- source: t/func_test.test:596
SELECT GREATEST(_utf8mb4 'a', c) FROM t;
--#
-- source: t/func_test.test:602
SELECT GREATEST(_utf8mb4 'a', d) FROM t;
--#
-- source: t/func_test.test:604
SELECT GREATEST(_latin1 'a', a) FROM t;
--#
-- source: t/func_test.test:610
SELECT GREATEST(_latin1 'a', c) FROM t;
--#
-- source: t/func_test.test:624
CREATE TABLE t1 (
  id INT UNSIGNED NOT NULL
);
--#
-- source: t/func_test.test:628
SELECT id FROM t1 WHERE LEAST(id, id) AND -1 = id;
--#
-- source: t/func_test.test:635
CREATE TABLE t1(t TIME, d DATE, y YEAR);
--#
-- source: t/func_test.test:641
SELECT FROM_UNIXTIME(GREATEST(d, t, y)) FROM t1;
--#
-- source: t/func_test.test:651
CREATE TABLE t0(c0 LONGTEXT);
--#
-- source: t/func_test.test:652
INSERT INTO t0(c0) VALUES(0.1);
--#
-- source: t/func_test.test:653
CREATE TABLE t1(c0 INT ZEROFILL PRIMARY KEY);
--#
-- source: t/func_test.test:654
INSERT IGNORE INTO t1(c0) VALUES(NULL);
--#
-- source: t/func_test.test:656
SELECT NOT (LEAST(t0.c0, t1.c0) OR t1.c0) AS c FROM t1, t0;
--#
-- source: t/func_test.test:657
SELECT * FROM t1, t0 WHERE NOT (LEAST(t0.c0, t1.c0) OR t1.c0);
--#
-- source: t/func_test.test:659
DROP TABLE t0, t1;
--#
-- source: t/func_time.test:11
select from_days(to_days("960101")),to_days(960201)-to_days("19960101"),to_days(date_add(curdate(), interval 1 day))-to_days(curdate()),weekday("1997-11-29");
--#
-- source: t/func_time.test:12
select period_add("9602",-12),period_diff(199505,"9404") ;
--#
-- source: t/func_time.test:14
select now()-now(),weekday(curdate())-weekday(now()),unix_timestamp()-unix_timestamp(now());
--#
-- source: t/func_time.test:15
select from_unixtime(unix_timestamp("1994-03-02 10:11:12")),from_unixtime(unix_timestamp("1994-03-02 10:11:12"),"%Y-%m-%d %h:%i:%s"),from_unixtime(unix_timestamp("1994-03-02 10:11:12"))+0;
--#
-- source: t/func_time.test:16
select sec_to_time(9001),sec_to_time(9001)+0,time_to_sec("15:12:22"),
  sec_to_time(time_to_sec("0:30:47")/6.21);
--#
-- source: t/func_time.test:18
select sec_to_time(time_to_sec('-838:59:59'));
--#
-- source: t/func_time.test:19
select now()-curdate()*1000000-curtime();
--#
-- source: t/func_time.test:23
select date_format("1997-01-02 03:04:05", "%M %W %D %Y %y %m %d %h %i %s %w");
--#
-- source: t/func_time.test:24
select date_format("1997-01-02", concat("%M %W %D ","%Y %y %m %d %h %i %s %w"));
--#
-- source: t/func_time.test:25
select dayofmonth("1997-01-02"),dayofmonth(19970323);
--#
-- source: t/func_time.test:26
select month("1997-01-02"),year("98-02-03"),dayofyear("1997-12-31");
--#
-- source: t/func_time.test:27
select month("2001-02-00"),year("2001-00-00");
--#
-- source: t/func_time.test:28
select DAYOFYEAR("1997-03-03"), WEEK("1998-03-03"), QUARTER(980303);
--#
-- source: t/func_time.test:29
select HOUR("1997-03-03 23:03:22"), MINUTE("23:03:22"), SECOND(230322);
--#
-- source: t/func_time.test:32
select week(19980101),week(19970101),week(19980101,1),week(19970101,1);
--#
-- source: t/func_time.test:33
select week(19981231),week(19971231),week(19981231,1),week(19971231,1);
--#
-- source: t/func_time.test:34
select week(19950101),week(19950101,1);
--#
-- source: t/func_time.test:35
select yearweek('1981-12-31',1),yearweek('1982-01-01',1),yearweek('1982-12-31',1),yearweek('1983-01-01',1);
--#
-- source: t/func_time.test:36
select yearweek('1987-01-01',1),yearweek('1987-01-01');
--#
-- source: t/func_time.test:37
select week("2000-01-01",0) as '2000', week("2001-01-01",0) as '2001', week("2002-01-01",0) as '2002',week("2003-01-01",0) as '2003', week("2004-01-01",0) as '2004', week("2005-01-01",0) as '2005', week("2006-01-01",0) as '2006';
--#
-- source: t/func_time.test:38
select week("2000-01-06",0) as '2000', week("2001-01-06",0) as '2001', week("2002-01-06",0) as '2002',week("2003-01-06",0) as '2003', week("2004-01-06",0) as '2004', week("2005-01-06",0) as '2005', week("2006-01-06",0) as '2006';
--#
-- source: t/func_time.test:39
select week("2000-01-01",1) as '2000', week("2001-01-01",1) as '2001', week("2002-01-01",1) as '2002',week("2003-01-01",1) as '2003', week("2004-01-01",1) as '2004', week("2005-01-01",1) as '2005', week("2006-01-01",1) as '2006';
--#
-- source: t/func_time.test:40
select week("2000-01-06",1) as '2000', week("2001-01-06",1) as '2001', week("2002-01-06",1) as '2002',week("2003-01-06",1) as '2003', week("2004-01-06",1) as '2004', week("2005-01-06",1) as '2005', week("2006-01-06",1) as '2006';
--#
-- source: t/func_time.test:41
select yearweek("2000-01-01",0) as '2000', yearweek("2001-01-01",0) as '2001', yearweek("2002-01-01",0) as '2002',yearweek("2003-01-01",0) as '2003', yearweek("2004-01-01",0) as '2004', yearweek("2005-01-01",0) as '2005', yearweek("2006-01-01",0) as '2006';
--#
-- source: t/func_time.test:42
select yearweek("2000-01-06",0) as '2000', yearweek("2001-01-06",0) as '2001', yearweek("2002-01-06",0) as '2002',yearweek("2003-01-06",0) as '2003', yearweek("2004-01-06",0) as '2004', yearweek("2005-01-06",0) as '2005', yearweek("2006-01-06",0) as '2006';
--#
-- source: t/func_time.test:43
select yearweek("2000-01-01",1) as '2000', yearweek("2001-01-01",1) as '2001', yearweek("2002-01-01",1) as '2002',yearweek("2003-01-01",1) as '2003', yearweek("2004-01-01",1) as '2004', yearweek("2005-01-01",1) as '2005', yearweek("2006-01-01",1) as '2006';
--#
-- source: t/func_time.test:44
select yearweek("2000-01-06",1) as '2000', yearweek("2001-01-06",1) as '2001', yearweek("2002-01-06",1) as '2002',yearweek("2003-01-06",1) as '2003', yearweek("2004-01-06",1) as '2004', yearweek("2005-01-06",1) as '2005', yearweek("2006-01-06",1) as '2006';
--#
-- source: t/func_time.test:45
select week(19981231,2), week(19981231,3), week(20000101,2), week(20000101,3);
--#
-- source: t/func_time.test:46
select week(20001231,2),week(20001231,3);
--#
-- source: t/func_time.test:48
select week(19981231,0) as '0', week(19981231,1) as '1', week(19981231,2) as '2', week(19981231,3) as '3', week(19981231,4) as '4', week(19981231,5) as '5', week(19981231,6) as '6', week(19981231,7) as '7';
--#
-- source: t/func_time.test:49
select week(20000101,0) as '0', week(20000101,1) as '1', week(20000101,2) as '2', week(20000101,3) as '3', week(20000101,4) as '4', week(20000101,5) as '5', week(20000101,6) as '6', week(20000101,7) as '7';
--#
-- source: t/func_time.test:50
select week(20000106,0) as '0', week(20000106,1) as '1', week(20000106,2) as '2', week(20000106,3) as '3', week(20000106,4) as '4', week(20000106,5) as '5', week(20000106,6) as '6', week(20000106,7) as '7';
--#
-- source: t/func_time.test:51
select week(20001231,0) as '0', week(20001231,1) as '1', week(20001231,2) as '2', week(20001231,3) as '3', week(20001231,4) as '4', week(20001231,5) as '5', week(20001231,6) as '6', week(20001231,7) as '7';
--#
-- source: t/func_time.test:52
select week(20010101,0) as '0', week(20010101,1) as '1', week(20010101,2) as '2', week(20010101,3) as '3', week(20010101,4) as '4', week(20010101,5) as '5', week(20010101,6) as '6', week(20010101,7) as '7';
--#
-- source: t/func_time.test:54
select yearweek(20001231,0), yearweek(20001231,1), yearweek(20001231,2), yearweek(20001231,3), yearweek(20001231,4), yearweek(20001231,5), yearweek(20001231,6), yearweek(20001231,7);
--#
-- source: t/func_time.test:57
select week(20001231), week(20001231,6);
--#
-- source: t/func_time.test:61
select week(20001231),week(20001231,2),week(20001231,0);
--#
-- source: t/func_time.test:64
select date_format('1998-12-31','%x-%v'),date_format('1999-01-01','%x-%v');
--#
-- source: t/func_time.test:65
select date_format('1999-12-31','%x-%v'),date_format('2000-01-01','%x-%v');
--#
-- source: t/func_time.test:67
select dayname("1962-03-03"),dayname("1962-03-03")+0;
--#
-- source: t/func_time.test:68
select monthname("1972-03-04"),monthname("1972-03-04")+0;
--#
-- source: t/func_time.test:69
select time_format(19980131000000,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:70
select time_format(19980131010203,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:71
select time_format(19980131131415,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:72
select time_format(19980131010015,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:73
select date_format(concat('19980131',131415),'%H|%I|%k|%l|%i|%p|%r|%S|%T| %M|%W|%D|%Y|%y|%a|%b|%j|%m|%d|%h|%s|%w');
--#
-- source: t/func_time.test:74
select date_format(19980021000000,'%H|%I|%k|%l|%i|%p|%r|%S|%T| %M|%W|%D|%Y|%y|%a|%b|%j|%m|%d|%h|%s|%w');
--#
-- source: t/func_time.test:75
select date_add("1997-12-31 23:59:59",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:76
select date_add("1997-12-31 23:59:59",INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:77
select date_add("1997-12-31 23:59:59",INTERVAL 1 HOUR);
--#
-- source: t/func_time.test:78
select date_add("1997-12-31 23:59:59",INTERVAL 1 DAY);
--#
-- source: t/func_time.test:79
select date_add("1997-12-31 23:59:59",INTERVAL 1 MONTH);
--#
-- source: t/func_time.test:80
select date_add("1997-12-31 23:59:59",INTERVAL 1 YEAR);
--#
-- source: t/func_time.test:81
select date_add("1997-12-31 23:59:59",INTERVAL "1:1" MINUTE_SECOND);
--#
-- source: t/func_time.test:82
select date_add("1997-12-31 23:59:59",INTERVAL "1:1" HOUR_MINUTE);
--#
-- source: t/func_time.test:83
select date_add("1997-12-31 23:59:59",INTERVAL "1:1" DAY_HOUR);
--#
-- source: t/func_time.test:84
select date_add("1997-12-31 23:59:59",INTERVAL "1 1" YEAR_MONTH);
--#
-- source: t/func_time.test:85
select date_add("1997-12-31 23:59:59",INTERVAL "1:1:1" HOUR_SECOND);
--#
-- source: t/func_time.test:86
select date_add("1997-12-31 23:59:59",INTERVAL "1 1:1" DAY_MINUTE);
--#
-- source: t/func_time.test:87
select date_add("1997-12-31 23:59:59",INTERVAL "1 1:1:1" DAY_SECOND);
--#
-- source: t/func_time.test:89
select date_sub("1998-01-01 00:00:00",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:90
select date_sub("1998-01-01 00:00:00",INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:91
select date_sub("1998-01-01 00:00:00",INTERVAL 1 HOUR);
--#
-- source: t/func_time.test:92
select date_sub("1998-01-01 00:00:00",INTERVAL 1 DAY);
--#
-- source: t/func_time.test:93
select date_sub("1998-01-01 00:00:00",INTERVAL 1 MONTH);
--#
-- source: t/func_time.test:94
select date_sub("1998-01-01 00:00:00",INTERVAL 1 YEAR);
--#
-- source: t/func_time.test:95
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1" MINUTE_SECOND);
--#
-- source: t/func_time.test:96
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1" HOUR_MINUTE);
--#
-- source: t/func_time.test:97
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1" DAY_HOUR);
--#
-- source: t/func_time.test:98
select date_sub("1998-01-01 00:00:00",INTERVAL "1 1" YEAR_MONTH);
--#
-- source: t/func_time.test:99
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1:1" HOUR_SECOND);
--#
-- source: t/func_time.test:100
select date_sub("1998-01-01 00:00:00",INTERVAL "1 1:1" DAY_MINUTE);
--#
-- source: t/func_time.test:101
select date_sub("1998-01-01 00:00:00",INTERVAL "1 1:1:1" DAY_SECOND);
--#
-- source: t/func_time.test:103
select date_add("1997-12-31 23:59:59",INTERVAL 100000 SECOND);
--#
-- source: t/func_time.test:104
select date_add("1997-12-31 23:59:59",INTERVAL -100000 MINUTE);
--#
-- source: t/func_time.test:105
select date_add("1997-12-31 23:59:59",INTERVAL 100000 HOUR);
--#
-- source: t/func_time.test:106
select date_add("1997-12-31 23:59:59",INTERVAL -100000 DAY);
--#
-- source: t/func_time.test:107
select date_add("1997-12-31 23:59:59",INTERVAL 100000 MONTH);
--#
-- source: t/func_time.test:108
select date_add("1997-12-31 23:59:59",INTERVAL -100000 YEAR);
--#
-- source: t/func_time.test:109
select date_add("1997-12-31 23:59:59",INTERVAL "10000:1" MINUTE_SECOND);
--#
-- source: t/func_time.test:110
select date_add("1997-12-31 23:59:59",INTERVAL "-10000:1" HOUR_MINUTE);
--#
-- source: t/func_time.test:111
select date_add("1997-12-31 23:59:59",INTERVAL "10000:1" DAY_HOUR);
--#
-- source: t/func_time.test:112
select date_add("1997-12-31 23:59:59",INTERVAL "-100 1" YEAR_MONTH);
--#
-- source: t/func_time.test:113
select date_add("1997-12-31 23:59:59",INTERVAL "10000:99:99" HOUR_SECOND);
--#
-- source: t/func_time.test:114
select date_add("1997-12-31 23:59:59",INTERVAL " -10000 99:99" DAY_MINUTE);
--#
-- source: t/func_time.test:115
select date_add("1997-12-31 23:59:59",INTERVAL "10000 99:99:99" DAY_SECOND);
--#
-- source: t/func_time.test:116
select "1997-12-31 23:59:59" + INTERVAL 1 SECOND;
--#
-- source: t/func_time.test:118
select "1998-01-01 00:00:00" - INTERVAL 1 SECOND;
--#
-- source: t/func_time.test:120
select date_sub("1998-01-02",INTERVAL 31 DAY);
--#
-- source: t/func_time.test:121
select date_add("1997-12-31",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:122
select date_add("1997-12-31",INTERVAL 1 DAY);
--#
-- source: t/func_time.test:123
select date_add(NULL,INTERVAL 100000 SECOND);
--#
-- source: t/func_time.test:124
select date_add("1997-12-31 23:59:59",INTERVAL NULL SECOND);
--#
-- source: t/func_time.test:125
select date_add("1997-12-31 23:59:59",INTERVAL NULL MINUTE_SECOND);
--#
-- source: t/func_time.test:126
select date_add("9999-12-31 23:59:59",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:127
select date_sub("0000-00-00 00:00:00",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:128
select date_add('1998-01-30',Interval 1 month);
--#
-- source: t/func_time.test:129
select date_add('1998-01-30',Interval '2:1' year_month);
--#
-- source: t/func_time.test:130
select date_add('1996-02-29',Interval '1' year);
--#
-- source: t/func_time.test:131
select extract(YEAR FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:132
select extract(YEAR_MONTH FROM "1999-01-02");
--#
-- source: t/func_time.test:133
select extract(DAY FROM "1999-01-02");
--#
-- source: t/func_time.test:134
select extract(DAY_HOUR FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:135
select extract(DAY_MINUTE FROM "02 10:11:12");
--#
-- source: t/func_time.test:136
select extract(DAY_SECOND FROM "225 10:11:12");
--#
-- source: t/func_time.test:137
select extract(HOUR FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:138
select extract(HOUR_MINUTE FROM "10:11:12");
--#
-- source: t/func_time.test:139
select extract(HOUR_SECOND FROM "10:11:12");
--#
-- source: t/func_time.test:140
select extract(MINUTE FROM "10:11:12");
--#
-- source: t/func_time.test:141
select extract(MINUTE_SECOND FROM "10:11:12");
--#
-- source: t/func_time.test:142
select extract(SECOND FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:143
select extract(MONTH FROM "2001-02-00");
--#
-- source: t/func_time.test:149
SELECT EXTRACT(QUARTER FROM '2004-01-15') AS quarter;
--#
-- source: t/func_time.test:150
SELECT EXTRACT(QUARTER FROM '2004-02-15') AS quarter;
--#
-- source: t/func_time.test:151
SELECT EXTRACT(QUARTER FROM '2004-03-15') AS quarter;
--#
-- source: t/func_time.test:152
SELECT EXTRACT(QUARTER FROM '2004-04-15') AS quarter;
--#
-- source: t/func_time.test:153
SELECT EXTRACT(QUARTER FROM '2004-05-15') AS quarter;
--#
-- source: t/func_time.test:154
SELECT EXTRACT(QUARTER FROM '2004-06-15') AS quarter;
--#
-- source: t/func_time.test:155
SELECT EXTRACT(QUARTER FROM '2004-07-15') AS quarter;
--#
-- source: t/func_time.test:156
SELECT EXTRACT(QUARTER FROM '2004-08-15') AS quarter;
--#
-- source: t/func_time.test:157
SELECT EXTRACT(QUARTER FROM '2004-09-15') AS quarter;
--#
-- source: t/func_time.test:158
SELECT EXTRACT(QUARTER FROM '2004-10-15') AS quarter;
--#
-- source: t/func_time.test:159
SELECT EXTRACT(QUARTER FROM '2004-11-15') AS quarter;
--#
-- source: t/func_time.test:160
SELECT EXTRACT(QUARTER FROM '2004-12-15') AS quarter;
--#
-- source: t/func_time.test:164
SELECT DATE_SUB(str_to_date('9999-12-31 00:01:00','%Y-%m-%d %H:%i:%s'), INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:165
SELECT DATE_ADD(str_to_date('9999-12-30 23:59:00','%Y-%m-%d %H:%i:%s'), INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:170
SELECT "1900-01-01 00:00:00" + INTERVAL 2147483648 SECOND;
--#
-- source: t/func_time.test:171
SELECT "1900-01-01 00:00:00" + INTERVAL "1:2147483647" MINUTE_SECOND;
--#
-- source: t/func_time.test:172
SELECT "1900-01-01 00:00:00" + INTERVAL "100000000:214748364700" MINUTE_SECOND;
--#
-- source: t/func_time.test:172
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<37 SECOND;
--#
-- source: t/func_time.test:173
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<31 MINUTE;
--#
-- source: t/func_time.test:174
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<20 HOUR;
--#
-- source: t/func_time.test:176
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<38 SECOND;
--#
-- source: t/func_time.test:177
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<33 MINUTE;
--#
-- source: t/func_time.test:178
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<30 HOUR;
--#
-- source: t/func_time.test:179
SELECT "1900-01-01 00:00:00" + INTERVAL "1000000000:214748364700" MINUTE_SECOND;
--#
-- source: t/func_time.test:185
create table t1 (ctime varchar(20));
--#
-- source: t/func_time.test:186
insert into t1 values ('2001-01-12 12:23:40');
--#
-- source: t/func_time.test:187
select ctime, hour(ctime) from t1;
--#
-- source: t/func_time.test:188
select ctime from t1 where extract(MONTH FROM ctime) = 1 AND extract(YEAR FROM ctime) = 2001;
--#
-- source: t/func_time.test:196
create table t2 (id int, date date);
--#
-- source: t/func_time.test:198
insert ignore into t2 values (1, "0000-00-00");
--#
-- source: t/func_time.test:199
insert into t1 values (2);
--#
-- source: t/func_time.test:200
insert into t2 values (2, "2000-01-01");
--#
-- source: t/func_time.test:201
select monthname(date) from t1 inner join t2 on t1.id = t2.id;
--#
-- source: t/func_time.test:202
select monthname(date) from t1 inner join t2 on t1.id = t2.id order by t1.id;
--#
-- source: t/func_time.test:208
CREATE TABLE t1 (updated text) ENGINE=Innodb;
--#
-- source: t/func_time.test:210
SELECT month(updated) from t1;
--#
-- source: t/func_time.test:211
SELECT year(updated) from t1;
--#
-- source: t/func_time.test:219
create table t1 (d date, dt datetime, t timestamp, c char(10));
--#
-- source: t/func_time.test:220
insert ignore into t1 values ("0000-00-00", "0000-00-00", "0000-00-00", "0000-00-00");
--#
-- source: t/func_time.test:221
select dayofyear("0000-00-00"),dayofyear(d),dayofyear(dt),dayofyear(t),dayofyear(c) from t1;
--#
-- source: t/func_time.test:222
select dayofmonth("0000-00-00"),dayofmonth(d),dayofmonth(dt),dayofmonth(t),dayofmonth(c) from t1;
--#
-- source: t/func_time.test:223
select month("0000-00-00"),month(d),month(dt),month(t),month(c) from t1;
--#
-- source: t/func_time.test:224
select quarter("0000-00-00"),quarter(d),quarter(dt),quarter(t),quarter(c) from t1;
--#
-- source: t/func_time.test:225
select week("0000-00-00"),week(d),week(dt),week(t),week(c) from t1;
--#
-- source: t/func_time.test:226
select year("0000-00-00"),year(d),year(dt),year(t),year(c) from t1;
--#
-- source: t/func_time.test:227
select yearweek("0000-00-00"),yearweek(d),yearweek(dt),yearweek(t),yearweek(c) from t1;
--#
-- source: t/func_time.test:228
select to_days("0000-00-00"),to_days(d),to_days(dt),to_days(t),to_days(c) from t1;
--#
-- source: t/func_time.test:229
select extract(MONTH FROM "0000-00-00"),extract(MONTH FROM d),extract(MONTH FROM dt),extract(MONTH FROM t),extract(MONTH FROM c) from t1;
--#
-- source: t/func_time.test:237
CREATE TABLE t1 ( start datetime default NULL);
--#
-- source: t/func_time.test:238
INSERT INTO t1 VALUES ('2002-10-21 00:00:00'),('2002-10-28 00:00:00'),('2002-11-04 00:00:00');
--#
-- source: t/func_time.test:239
CREATE TABLE t2 ( ctime1 timestamp NOT NULL, ctime2 timestamp NOT NULL);
--#
-- source: t/func_time.test:240
INSERT INTO t2 VALUES (20021029165106,20021105164731);
--#
-- source: t/func_time.test:241
CREATE TABLE t3 (ctime1 char(19) NOT NULL, ctime2 char(19) NOT NULL);
--#
-- source: t/func_time.test:242
INSERT INTO t3 VALUES ("2002-10-29 16:51:06","2002-11-05 16:47:31");
--#
-- source: t/func_time.test:245
select * from t1, t2 where t1.start between t2.ctime1 and t2.ctime2;
--#
-- source: t/func_time.test:246
select * from t1, t2 where t1.start >= t2.ctime1 and t1.start <= t2.ctime2;
--#
-- source: t/func_time.test:247
select * from t1, t3 where t1.start between t3.ctime1 and t3.ctime2;
--#
-- source: t/func_time.test:253
select @a:=FROM_UNIXTIME(1);
--#
-- source: t/func_time.test:254
select unix_timestamp(@a);
--#
-- source: t/func_time.test:255
select unix_timestamp('1969-12-01 19:00:01');
--#
-- source: t/func_time.test:267
select from_unixtime(-1);
--#
-- source: t/func_time.test:268
SELECT FROM_UNIXTIME(-0.000001);
--#
-- source: t/func_time.test:271
select from_unixtime(0);
--#
-- source: t/func_time.test:282
SELECT COERCIBILITY(MONTHNAME('1970-01-01')),COERCIBILITY(DAYNAME('1970-01-01'));
--#
-- source: t/func_time.test:288
CREATE TABLE t1 (datetime datetime, timestamp timestamp, date date, time time);
--#
-- source: t/func_time.test:289
INSERT INTO t1 values ("2001-01-02 03:04:05", "2002-01-02 03:04:05", "2003-01-02", "06:07:08");
--#
-- source: t/func_time.test:292
select date_add("1997-12-31",INTERVAL "1 1" YEAR_MONTH);
--#
-- source: t/func_time.test:294
select date_add(datetime, INTERVAL 1 SECOND) from t1;
--#
-- source: t/func_time.test:295
select date_add(datetime, INTERVAL 1 YEAR) from t1;
--#
-- source: t/func_time.test:297
select date_add(date,INTERVAL 1 SECOND) from t1;
--#
-- source: t/func_time.test:298
select date_add(date,INTERVAL 1 MINUTE) from t1;
--#
-- source: t/func_time.test:299
select date_add(date,INTERVAL 1 HOUR) from t1;
--#
-- source: t/func_time.test:300
select date_add(date,INTERVAL 1 DAY) from t1;
--#
-- source: t/func_time.test:301
select date_add(date,INTERVAL 1 MONTH) from t1;
--#
-- source: t/func_time.test:302
select date_add(date,INTERVAL 1 YEAR) from t1;
--#
-- source: t/func_time.test:303
select date_add(date,INTERVAL "1:1" MINUTE_SECOND) from t1;
--#
-- source: t/func_time.test:304
select date_add(date,INTERVAL "1:1" HOUR_MINUTE) from t1;
--#
-- source: t/func_time.test:305
select date_add(date,INTERVAL "1:1" DAY_HOUR) from t1;
--#
-- source: t/func_time.test:306
select date_add(date,INTERVAL "1 1" YEAR_MONTH) from t1;
--#
-- source: t/func_time.test:307
select date_add(date,INTERVAL "1:1:1" HOUR_SECOND) from t1;
--#
-- source: t/func_time.test:308
select date_add(date,INTERVAL "1 1:1" DAY_MINUTE) from t1;
--#
-- source: t/func_time.test:309
select date_add(date,INTERVAL "1 1:1:1" DAY_SECOND) from t1;
--#
-- source: t/func_time.test:310
select date_add(date,INTERVAL "1" WEEK) from t1;
--#
-- source: t/func_time.test:311
select date_add(date,INTERVAL "1" QUARTER) from t1;
--#
-- source: t/func_time.test:312
select timestampadd(MINUTE, 1, date) from t1;
--#
-- source: t/func_time.test:313
select timestampadd(WEEK, 1, date) from t1;
--#
-- source: t/func_time.test:314
select timestampadd(SQL_TSI_SECOND, 1, date) from t1;
--#
-- source: t/func_time.test:316
select timestampdiff(MONTH, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:317
select timestampdiff(YEAR, '2002-05-01', '2001-01-01') as a;
--#
-- source: t/func_time.test:318
select timestampdiff(QUARTER, '2002-05-01', '2001-01-01') as a;
--#
-- source: t/func_time.test:319
select timestampdiff(MONTH, '2000-03-28', '2000-02-29') as a;
--#
-- source: t/func_time.test:320
select timestampdiff(MONTH, '1991-03-28', '2000-02-29') as a;
--#
-- source: t/func_time.test:321
select timestampdiff(SQL_TSI_WEEK, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:322
select timestampdiff(SQL_TSI_HOUR, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:323
select timestampdiff(SQL_TSI_DAY, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:324
select timestampdiff(SQL_TSI_MINUTE, '2001-02-01 12:59:59', '2001-05-01 12:58:59') as a;
--#
-- source: t/func_time.test:325
select timestampdiff(SQL_TSI_SECOND, '2001-02-01 12:59:59', '2001-05-01 12:58:58') as a;
--#
-- source: t/func_time.test:327
select timestampdiff(SQL_TSI_DAY, '1986-02-01', '1986-03-01') as a1,
       timestampdiff(SQL_TSI_DAY, '1900-02-01', '1900-03-01') as a2,
       timestampdiff(SQL_TSI_DAY, '1996-02-01', '1996-03-01') as a3,
       timestampdiff(SQL_TSI_DAY, '2000-02-01', '2000-03-01') as a4;
--#
-- source: t/func_time.test:333
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-11 14:30:27');
--#
-- source: t/func_time.test:334
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-11 14:30:28');
--#
-- source: t/func_time.test:335
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-11 14:30:29');
--#
-- source: t/func_time.test:336
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-12 14:30:27');
--#
-- source: t/func_time.test:337
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-12 14:30:28');
--#
-- source: t/func_time.test:338
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-12 14:30:29');
--#
-- source: t/func_time.test:340
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-17 14:30:27');
--#
-- source: t/func_time.test:341
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-17 14:30:28');
--#
-- source: t/func_time.test:342
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-17 14:30:29');
--#
-- source: t/func_time.test:343
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-24 14:30:27');
--#
-- source: t/func_time.test:344
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-24 14:30:28');
--#
-- source: t/func_time.test:345
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-24 14:30:29');
--#
-- source: t/func_time.test:347
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-02-10 14:30:27');
--#
-- source: t/func_time.test:348
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-02-10 14:30:28');
--#
-- source: t/func_time.test:349
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-02-10 14:30:29');
--#
-- source: t/func_time.test:350
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-03-10 14:30:27');
--#
-- source: t/func_time.test:351
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-03-10 14:30:28');
--#
-- source: t/func_time.test:352
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-03-10 14:30:29');
--#
-- source: t/func_time.test:354
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2007-01-10 14:30:27');
--#
-- source: t/func_time.test:355
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2007-01-10 14:30:28');
--#
-- source: t/func_time.test:356
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2007-01-10 14:30:29');
--#
-- source: t/func_time.test:357
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2008-01-10 14:30:27');
--#
-- source: t/func_time.test:358
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2008-01-10 14:30:28');
--#
-- source: t/func_time.test:359
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2008-01-10 14:30:29');
--#
-- source: t/func_time.test:363
select date_add(time,INTERVAL 1 SECOND) from t1;
--#
-- source: t/func_time.test:367
select last_day('2000-02-05') as f1, last_day('2002-12-31') as f2,
       last_day('2003-03-32') as f3, last_day('2003-04-01') as f4,
       last_day('2001-01-01 01:01:01') as f5, last_day(NULL),
       last_day('2001-02-12');
--#
-- source: t/func_time.test:372
create table t1 select last_day('2000-02-05') as a,
                from_days(to_days("960101")) as b;
--#
-- source: t/func_time.test:377
select last_day('2000-02-05') as a,
       from_days(to_days("960101")) as b;
--#
-- source: t/func_time.test:380
select date_add(last_day("1997-12-1"), INTERVAL 1 DAY);
--#
-- source: t/func_time.test:381
select length(last_day("1997-12-1"));
--#
-- source: t/func_time.test:382
select last_day("1997-12-1")+0;
--#
-- source: t/func_time.test:383
select last_day("1997-12-1")+0.0;
--#
-- source: t/func_time.test:388
select strcmp(date_sub(localtimestamp(), interval 3 hour), utc_timestamp())=0;
--#
-- source: t/func_time.test:389
select strcmp(date_format(date_sub(localtimestamp(), interval 3 hour),"%T"), utc_time())=0;
--#
-- source: t/func_time.test:390
select strcmp(date_format(date_sub(localtimestamp(), interval 3 hour),"%Y-%m-%d"), utc_date())=0;
--#
-- source: t/func_time.test:391
select strcmp(date_format(utc_timestamp(),"%T"), utc_time())=0;
--#
-- source: t/func_time.test:392
select strcmp(date_format(utc_timestamp(),"%Y-%m-%d"), utc_date())=0;
--#
-- source: t/func_time.test:393
select strcmp(concat(utc_date(),' ',utc_time()),utc_timestamp())=0;
--#
-- source: t/func_time.test:398
CREATE TABLE t1 (d DATETIME);
--#
-- source: t/func_time.test:399
INSERT INTO t1 VALUES ('2007-08-01 12:22:59');
--#
-- source: t/func_time.test:400
INSERT INTO t1 VALUES ('2007-08-01 12:23:01');
--#
-- source: t/func_time.test:401
INSERT INTO t1 VALUES ('2007-08-01 12:23:20');
--#
-- source: t/func_time.test:402
SELECT count(*) FROM t1 WHERE d>FROM_DAYS(TO_DAYS(@TMP)) AND d<=FROM_DAYS(TO_DAYS(@TMP)+1);
--#
-- source: t/func_time.test:409
select last_day('2005-00-00');
--#
-- source: t/func_time.test:410
select last_day('2005-00-01');
--#
-- source: t/func_time.test:411
select last_day('2005-01-00');
--#
-- source: t/func_time.test:417
select monthname(str_to_date(null, '%m')), monthname(str_to_date(null, '%m')),
       monthname(str_to_date(1, '%m')), monthname(str_to_date(0, '%m'));
--#
-- source: t/func_time.test:425
create table t1(a timestamp);
--#
-- source: t/func_time.test:426
insert into t1 values (19691231190001);
--#
-- source: t/func_time.test:434
create table t1(f1 date, f2 time, f3 datetime);
--#
-- source: t/func_time.test:435
insert into t1 values ("2006-01-01", "12:01:01", "2006-01-01 12:01:01");
--#
-- source: t/func_time.test:436
insert into t1 values ("2006-01-02", "12:01:02", "2006-01-02 12:01:02");
--#
-- source: t/func_time.test:437
select f1 from t1 where f1 between CAST("2006-1-1" as date) and CAST(20060101 as date);
--#
-- source: t/func_time.test:438
select f1 from t1 where f1 between cast("2006-1-1" as date) and cast("2006.1.1" as date);
--#
-- source: t/func_time.test:439
select f1 from t1 where date(f1) between cast("2006-1-1" as date) and cast("2006.1.1" as date);
--#
-- source: t/func_time.test:440
select f2 from t1 where f2 between cast("12:1:2" as time) and cast("12:2:2" as time);
--#
-- source: t/func_time.test:441
select f2 from t1 where time(f2) between cast("12:1:2" as time) and cast("12:2:2" as time);
--#
-- source: t/func_time.test:442
select f3 from t1 where f3 between cast("2006-1-1 12:1:1" as datetime) and cast("2006-1-1 12:1:2" as datetime);
--#
-- source: t/func_time.test:443
select f3 from t1 where timestamp(f3) between cast("2006-1-1 12:1:1" as datetime) and cast("2006-1-1 12:1:2" as datetime);
--#
-- source: t/func_time.test:444
select f1 from t1 where cast("2006-1-1" as date) between f1 and f3;
--#
-- source: t/func_time.test:445
select f1 from t1 where cast("2006-1-1" as date) between date(f1) and date(f3);
--#
-- source: t/func_time.test:446
select f1 from t1 where cast("2006-1-1" as date) between f1 and cast('zzz' as date);
--#
-- source: t/func_time.test:447
select f1 from t1 where makedate(2006,1) between date(f1) and date(f3);
--#
-- source: t/func_time.test:448
select f1 from t1 where makedate(2006,2) between date(f1) and date(f3);
--#
-- source: t/func_time.test:455
create table t1 select now() - now(), curtime() - curtime(), 
                       sec_to_time(1) + 0, from_unixtime(1) + 0;
--#
-- source: t/func_time.test:464
SELECT SEC_TO_TIME(3300000);
--#
-- source: t/func_time.test:465
SELECT SEC_TO_TIME(3300000)+0;
--#
-- source: t/func_time.test:466
SELECT SEC_TO_TIME(3600 * 4294967296);
--#
-- source: t/func_time.test:469
SELECT TIME_TO_SEC('916:40:00');
--#
-- source: t/func_time.test:472
SELECT ADDTIME('500:00:00', '416:40:00');
--#
-- source: t/func_time.test:473
SELECT ADDTIME('916:40:00', '416:40:00');
--#
-- source: t/func_time.test:476
SELECT SUBTIME('916:40:00', '416:40:00');
--#
-- source: t/func_time.test:477
SELECT SUBTIME('-916:40:00', '416:40:00');
--#
-- source: t/func_time.test:480
SELECT MAKETIME(916,0,0);
--#
-- source: t/func_time.test:481
SELECT MAKETIME(-916,0,0);
--#
-- source: t/func_time.test:482
SELECT MAKETIME(4294967296, 0, 0);
--#
-- source: t/func_time.test:483
SELECT MAKETIME(-4294967296, 0, 0);
--#
-- source: t/func_time.test:484
SELECT MAKETIME(0, 4294967296, 0);
--#
-- source: t/func_time.test:485
SELECT MAKETIME(0, 0, 4294967296);
--#
-- source: t/func_time.test:486
SELECT MAKETIME(CAST(-1 AS UNSIGNED), 0, 0);
--#
-- source: t/func_time.test:489
SELECT EXTRACT(HOUR FROM '100000:02:03');
--#
-- source: t/func_time.test:493
CREATE TABLE t1(f1 TIME);
--#
-- source: t/func_time.test:494
INSERT IGNORE INTO t1 VALUES('916:00:00 a');
--#
-- source: t/func_time.test:502
SELECT SEC_TO_TIME(CAST(-1 AS UNSIGNED));
--#
-- source: t/func_time.test:513
CREATE TABLE testBug8868 (field1 DATE, field2 VARCHAR(32) CHARACTER SET BINARY);
--#
-- source: t/func_time.test:514
INSERT INTO testBug8868 VALUES ('2006-09-04', 'abcd');
--#
-- source: t/func_time.test:516
SELECT DATE_FORMAT(field1,'%b-%e %l:%i%p') as fmtddate, field2 FROM testBug8868;
--#
-- source: t/func_time.test:518
DROP TABLE testBug8868;
--#
-- source: t/func_time.test:529
INSERT INTO t1 VALUES (now()), (now());
--#
-- source: t/func_time.test:530
SELECT 1 FROM t1 ORDER BY MAKETIME(1, 1, a);
--#
-- source: t/func_time.test:536
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%H') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%H') As H);
--#
-- source: t/func_time.test:539
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%k') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%k') As H);
--#
-- source: t/func_time.test:542
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%H') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%H') As H);
--#
-- source: t/func_time.test:546
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%k') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%k') As H);
--#
-- source: t/func_time.test:554
select last_day('0000-00-00');
--#
-- source: t/func_time.test:560
select isnull(week(now() + 0)), isnull(week(now() + 0.2)),
  week(20061108), week(20061108.01), week(20061108085411.000002);
--#
-- source: t/func_time.test:569
select time_format('100:00:00', '%H %k %h %I %l');
--#
-- source: t/func_time.test:578
create table t1 (a timestamp default '2005-05-05 01:01:01',
                 b timestamp default '2005-05-05 01:01:01');
--#
-- source: t/func_timestamp.test:13
create table t1 (Zeit time, Tag tinyint not null, Monat tinyint not null,
Jahr smallint not null, index(Tag), index(Monat), index(Jahr) );
--#
-- source: t/func_timestamp.test:15
insert into t1 values ("09:26:00",16,9,1998),("09:26:00",16,9,1998);
--#
-- source: t/func_timestamp.test:16
SELECT CONCAT(Jahr,'-',Monat,'-',Tag,' ',Zeit) AS Date,
   UNIX_TIMESTAMP(CONCAT(Jahr,'-',Monat,'-',Tag,' ',Zeit)) AS Unix
FROM t1;
--#
-- source: t/func_unixtime.test:7
SELECT FROM_UNIXTIME(32536771199);
--#
-- source: t/func_unixtime.test:8
SELECT UNIX_TIMESTAMP('3001-01-18 23:59:59');
--#
-- source: t/func_unixtime.test:10
SELECT FROM_UNIXTIME(32536771200);
--#
-- source: t/func_unixtime.test:11
SELECT UNIX_TIMESTAMP('3001-01-19 00:00:00');
--#
-- source: t/func_unixtime.test:22
SELECT UNIX_TIMESTAMP('3001-01-19 00:59:59');
--#
-- source: t/func_unixtime.test:25
SELECT UNIX_TIMESTAMP('3001-01-19 01:00:00');
--#
-- source: t/func_unixtime.test:29
SELECT UNIX_TIMESTAMP("3001-01-19 08:59:59");
--#
-- source: t/func_unixtime.test:31
SELECT UNIX_TIMESTAMP("3001-01-19 09:00:00");
--#
-- source: t/func_unixtime.test:36
SELECT UNIX_TIMESTAMP('3001-01-18 22:59:59');
--#
-- source: t/func_unixtime.test:43
SELECT UNIX_TIMESTAMP('3001-01-18 15:59:59');
--#
-- source: t/func_unixtime.test:45
SELECT UNIX_TIMESTAMP('3001-01-18 16:00:00');
--#
-- source: t/func_unixtime.test:48
SELECT FROM_UNIXTIME(9223372036854775807);
--#
-- source: t/func_unixtime.test:49
SELECT FROM_UNIXTIME(-9223372036854775808);
--#
-- source: t/func_unixtime.test:50
SELECT FROM_UNIXTIME(9223372036854775808);
--#
-- source: t/func_unixtime.test:52
SELECT FROM_UNIXTIME(99999999999999999999999999999999999999999999999999999999999999999);
--#
-- source: t/func_uuid.test:10
SELECT HEX(uuid_to_bin('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}', TRUE)) AS a,
       HEX(uuid_to_bin('{e60c88ba-083f-4ceb-be59-f67636d718a2}', TRUE)) AS b;
--#
-- source: t/func_uuid.test:12
SELECT HEX(uuid_to_bin('c8eb4b15cb0948bbbbb2e6a0b6b4d5c7', TRUE)) AS a,
       HEX(uuid_to_bin('e60c88ba083f4cebbe59f67636d718a2', TRUE)) AS b;
--#
-- source: t/func_uuid.test:14
SELECT HEX(uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7', TRUE)) AS a,
       HEX(uuid_to_bin('e60c88ba-083f-4ceb-be59-f67636d718a2', TRUE)) AS b;
--#
-- source: t/func_uuid.test:19
SELECT uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5cc7', TRUE) AS a;
--#
-- source: t/func_uuid.test:22
SELECT uuid_to_bin('12345678123456Z81234567812345678', TRUE) AS a;
--#
-- source: t/func_uuid.test:24
SELECT uuid_to_bin('12345678-1234-5678-1234-56781234567Z', TRUE) AS a;
--#
-- source: t/func_uuid.test:26
SELECT uuid_to_bin('e60c88ba-083f-4ceb-be59-f67636d718aa2', TRUE) AS b;
--#
-- source: t/func_uuid.test:29
SELECT uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a04d5cc7', TRUE) AS a;
--#
-- source: t/func_uuid.test:31
SELECT uuid_to_bin('e60c88ba-083f-4ceb-be59-f676318aa2', TRUE) AS b;
--#
-- source: t/func_uuid.test:33
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac798ffcc984ab68')) AS a, bin_to_uuid(unhex('7f9d04ae61b34468ac898ffcc984ab68'),TRUE) AS b;
--#
-- source: t/func_uuid.test:36
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac798ffcc984ab668')) AS a;
--#
-- source: t/func_uuid.test:38
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac898ffcc984ab668'), TRUE) AS b;
--#
-- source: t/func_uuid.test:41
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac798ffcc98468')) AS a;
--#
-- source: t/func_uuid.test:43
SELECT bin_to_uuid(unhex('7f9d04ab34468ac898ffcc984ab668'), TRUE) AS b;
--#
-- source: t/func_uuid.test:45
SELECT uuid_to_bin('{c8eb4b15-CB09-48bb-bbb2-e6a0b6b4d5c7}') = x'c8eb4b15cb0948bbbbb2e6a0b6b4d5c7';
--#
-- source: t/func_uuid.test:46
SELECT uuid_to_bin('{c8eb4b15-CB09-48bb-bbb2-e6a0b6b4d5c7}', TRUE) = x'48bbcb09c8eb4b15bbb2e6a0b6b4d5c7';
--#
-- source: t/func_uuid.test:47
SELECT bin_to_uuid(x'7f9d04ae61b34468ac798ffcc984ab68') = '7f9d04ae-61b3-4468-ac79-8ffcc984ab68';
--#
-- source: t/func_uuid.test:48
SELECT bin_to_uuid(x'7f9d04ae61b34468ac798ffcc984ab68', TRUE) = '61b34468-04ae-7f9d-ac79-8ffcc984ab68';
--#
-- source: t/func_uuid.test:51
SELECT bin_to_uuid(NULL) AS a, bin_to_uuid(NULL, TRUE) AS b;
--#
-- source: t/func_uuid.test:52
SELECT uuid_to_bin(NULL) AS a, uuid_to_bin(NULL, TRUE) AS b;
--#
-- source: t/func_uuid.test:53
SELECT is_uuid(NULL);
--#
-- source: t/func_uuid.test:56
SELECT is_uuid('{12345678-1234-5678-1234-567812345678}');
--#
-- source: t/func_uuid.test:57
SELECT is_uuid('12345678123456781234567812345678');
--#
-- source: t/func_uuid.test:58
SELECT is_uuid('12345678-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:61
SELECT is_uuid('{2345678-1234-5678-1234-567812345678}');
--#
-- source: t/func_uuid.test:62
SELECT is_uuid('2345678123456781234567812345678');
--#
-- source: t/func_uuid.test:63
SELECT is_uuid('2345678-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:66
SELECT is_uuid('{9912345678-1234-5678-1234-567812345678}');
--#
-- source: t/func_uuid.test:67
SELECT is_uuid('9912345678123456781234567812345678');
--#
-- source: t/func_uuid.test:68
SELECT is_uuid('9912345678-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:71
SELECT is_uuid('{12345678-12345678-1234-567812345678}');
--#
-- source: t/func_uuid.test:72
SELECT is_uuid('1234567812345-6781234567812345678');
--#
-- source: t/func_uuid.test:73
SELECT is_uuid('12345678-12345678-1234-567812345678');
--#
-- source: t/func_uuid.test:76
SELECT is_uuid('{12345678-123456-78-1234-567812345678}');
--#
-- source: t/func_uuid.test:77
SELECT is_uuid('12345678-123456-78-1234-567812345678');
--#
-- source: t/func_uuid.test:80
CREATE TABLE t(a binary(16));
--#
-- source: t/func_uuid.test:81
INSERT into t VALUES(unhex('7f9d04ae61b34468ac798ffcc984ab68')),(unhex('d00653b290b940d193c2194456bd4f3d')),(unhex('e60c88ba083f4cebbe59f67636d718a2')),(unhex('c8eb4b15cb0948bbbbb2e6a0b6b4d5c7'));
--#
-- source: t/func_uuid.test:83
SELECT bin_to_uuid(a), bin_to_uuid(a,TRUE) FROM t;
--#
-- source: t/func_uuid.test:84
SELECT HEX(uuid_to_bin(bin_to_uuid(a))) AS c1,
       uuid_to_bin(bin_to_uuid(a)) = a AS c2,
       HEX(uuid_to_bin(bin_to_uuid(a, TRUE), TRUE)) AS c3,
       uuid_to_bin(bin_to_uuid(a, TRUE), TRUE) = a AS c4
FROM t;
--#
-- source: t/func_uuid.test:89
SELECT bin_to_uuid(uuid_to_bin(bin_to_uuid(a))), bin_to_uuid(uuid_to_bin(bin_to_uuid(a, TRUE), TRUE), TRUE) FROM t;
--#
-- source: t/func_uuid.test:91
SELECT bin_to_uuid(uuid_to_bin('{12345678-1234-5678-1234-567812345678}')), bin_to_uuid(uuid_to_bin('{12345678-1234-5678-1234-567812345678}')) = '12345678-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:92
SELECT bin_to_uuid(uuid_to_bin('12345678123456781234567812345678')),bin_to_uuid(uuid_to_bin('12345678123456781234567812345678')) = '12345678-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:93
SELECT bin_to_uuid(uuid_to_bin('12345678-1234-5678-1234-567812345678')), bin_to_uuid(uuid_to_bin('12345678-1234-5678-1234-567812345678')) = '12345678-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:97
CREATE TABLE at(_bin binary(16),
                _vbn varbinary(16),
                _tbl tinyblob,
                _ttx tinytext,
                _blb blob);
--#
-- source: t/func_uuid.test:103
INSERT into at VALUES(
x'12345678123456781234567812345678',
x'12345678123456781234567812345678',
x'12345678123456781234567812345678',
x'12345678123456781234567812345678',
x'12345678123456781234567812345678');
--#
-- source: t/func_uuid.test:111
SELECT
bin_to_uuid(_bin),
bin_to_uuid(_vbn),
bin_to_uuid(_tbl),
bin_to_uuid(_ttx),
bin_to_uuid(_blb)
FROM at;
--#
-- source: t/func_uuid.test:130
DELETE FROM at;
--#
-- source: t/func_uuid.test:131
INSERT into at(_bin,_blb) VALUES('c8eb4b15cb0948bb','c8eb4b15cb0948bb');
--#
-- source: t/func_uuid.test:132
CREATE TABLE t3 AS SELECT hex('c8eb4b15cb0948bb'),hex(_bin),hex(_blb) FROM at;
--#
-- source: t/func_uuid.test:138
CREATE TABLE t3 AS SELECT
uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7') AS a,
uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7', true) AS b;
--#
-- source: t/func_uuid.test:145
CREATE TABLE t3 AS SELECT unhex(_bin) FROM at;
--#
-- source: t/func_uuid.test:153
SELECT bin_to_uuid(2);
--#
-- source: t/func_uuid.test:155
SELECT uuid_to_bin(2);
--#
-- source: t/func_uuid.test:158
SELECT bin_to_uuid();
--#
-- source: t/func_uuid.test:160
SELECT uuid_to_bin();
--#
-- source: t/func_uuid.test:163
SELECT bin_to_uuid(x'12345678123456781234567812345678', true, false);
--#
-- source: t/func_uuid.test:165
SELECT uuid_to_bin('12345678-1234-5678-1234-567812345678', true, false);
--#
-- source: t/func_uuid.test:168
SELECT bin_to_uuid(x'');
--#
-- source: t/func_uuid.test:170
SELECT bin_to_uuid(x'', true);
--#
-- source: t/func_uuid.test:172
SELECT uuid_to_bin('');
--#
-- source: t/func_uuid.test:174
SELECT uuid_to_bin('', true);
--#
-- source: t/func_uuid.test:177
SELECT bin_to_uuid(uuid_to_bin(@a)) = @a;
--#
-- source: t/func_uuid.test:190
CREATE TABLE t1(col1 varchar(100), gcol2 binary(16) AS (uuid_to_bin(col1)) virtual, index(gcol2));
--#
-- source: t/func_uuid.test:192
INSERT into t1(col1) VALUES
('{12345678-1234-5678-1234-567812345678}'),
('12345679123456781234567812345678'),
('12345670-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:197
EXPLAIN SELECT col1, HEX(gcol2) FROM t1 where gcol2=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:198
SELECT col1, HEX(gcol2) FROM t1 where gcol2=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:201
EXPLAIN SELECT col1, HEX(gcol2) FROM t1 where uuid_to_bin(col1)=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:202
SELECT col1, HEX(gcol2) FROM t1 where uuid_to_bin(col1)=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:204
CREATE TABLE t2(col1 binary(16), gcol2 varchar(36) AS (bin_to_uuid(col1)) virtual, index(col1), index(gcol2));
--#
-- source: t/func_uuid.test:206
INSERT into t2(col1) VALUES
(x'12345678123456781234567812345678'),
(x'12345679123456781234567812345678'),
(x'12345670123456781234567812345678');
--#
-- source: t/func_uuid.test:211
EXPLAIN SELECT HEX(col1), gcol2 FROM t2 where col1=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:212
SELECT HEX(col1), gcol2 FROM t2 where col1=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:214
EXPLAIN SELECT HEX(col1), gcol2 FROM t2 where gcol2='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:215
SELECT HEX(col1), gcol2 FROM t2 where gcol2='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:216
EXPLAIN SELECT HEX(col1), gcol2 FROM t2 where bin_to_uuid(col1)='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:217
SELECT HEX(col1), gcol2 FROM t2 where bin_to_uuid(col1)='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:225
CREATE TABLE t as SELECT replace(uuid(), '-', '=') as v from mysql.user;
--#
-- source: t/func_uuid.test:226
SELECT COUNT(DISTINCT v) FROM t;
--#
-- source: t/func_weight_string.test:14
select hex(weight_string(0x010203));
--#
-- source: t/func_weight_string.test:28
select hex(weight_string('a' as char(-1)));
--#
-- source: t/func_weight_string.test:30
select hex(weight_string('a' as char(0)));
--#
-- source: t/func_weight_string.test:42
select hex(weight_string('ab'));
--#
-- source: t/func_weight_string.test:49
select hex(weight_string(cast('aa' as binary(3))));
--#
-- source: t/func_weight_string.test:57
create table t1 charset latin1 select weight_string('test') as w;
--#
-- source: t/func_weight_string.test:63
create table t1 charset latin1 select weight_string(repeat('t',66000)) as w;
--#
-- source: t/func_weight_string.test:73
select weight_string(NULL);
--#
-- source: t/func_weight_string.test:78
select 1 as weight_string, 2 as reverse;
--#
-- source: t/func_weight_string.test:83
select coercibility(weight_string('test'));
--#
-- source: t/func_weight_string.test:84
select coercibility(weight_string('test' collate latin1_swedish_ci));
--#
-- source: t/func_weight_string.test:90
create table t1 (s1 varchar(5)) charset latin1;
--#
-- source: t/func_weight_string.test:91
insert into t1 values ('a'),(null);
--#
-- source: t/func_weight_string.test:92
select hex(weight_string(s1)) from t1 order by s1;
--#
-- source: t/func_weight_string.test:118
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET latin2 COLLATE latin2_czech_cs);
--#
-- source: t/func_weight_string.test:119
INSERT INTO t1 VALUES ('abcd');
--#
-- source: t/func_weight_string.test:120
INSERT INTO t1 VALUES ('dcba');
--#
-- source: t/func_weight_string.test:121
CREATE VIEW v1 AS SELECT WEIGHT_STRING(_latin1 'ab') AS b;
--#
-- source: t/func_weight_string.test:128
DROP VIEW v5;
--#
-- source: t/func_weight_string.test:129
DROP VIEW v6;
--#
-- source: t/func_weight_string.test:131
CREATE TABLE t1 (a VARCHAR(10)) charset latin1;
--#
-- source: t/func_weight_string.test:135
CREATE VIEW v2 AS SELECT WEIGHT_STRING(a) AS b FROM t1;
--#
-- source: t/func_weight_string.test:146
SELECT HEX(b) FROM v1;
--#
-- source: t/func_weight_string.test:147
SELECT HEX(WEIGHT_STRING(_latin1 'ab'));
--#
-- source: t/func_weight_string.test:148
SELECT HEX(b) FROM v2;
--#
-- source: t/func_weight_string.test:149
SELECT HEX(b) FROM v3;
--#
-- source: t/func_weight_string.test:150
SELECT HEX(b) FROM v4;
--#
-- source: t/func_weight_string.test:151
SELECT HEX(b) FROM v5;
--#
-- source: t/func_weight_string.test:153
SELECT HEX(b) FROM v6;
--#
-- source: t/func_weight_string.test:157
DROP VIEW v3;
--#
-- source: t/func_weight_string.test:158
DROP VIEW v4;
--#
-- source: t/func_weight_string.test:167
SELECT HEX(WEIGHT_STRING(JSON_UNQUOTE(JSON_SET('{}','$',''))));
--#
-- source: t/func_weight_string.test:173
CREATE TABLE t1 ( ch VARCHAR(1) COLLATE latin2_czech_cs );
--#
-- source: t/func_weight_string.test:174
INSERT INTO t1 VALUES (0x4F);
--#
-- source: t/func_weight_string.test:175
SELECT DISTINCT HEX(WEIGHT_STRING(ch)) FROM t1;
--#
-- source: t/functional_index.test:3
CREATE TABLE t1 (int_col INTEGER, string_col VARCHAR(255));
--#
-- source: t/functional_index.test:4
INSERT INTO t1 (int_col, string_col) VALUES (-1, "foo"), (1, "bar");
--#
-- source: t/functional_index.test:6
CREATE INDEX int_func_index ON t1 ((ABS(int_col)));
--#
-- source: t/functional_index.test:7
CREATE INDEX string_func_index ON t1 ((SUBSTRING(string_col, 1, 2)));
--#
-- source: t/functional_index.test:15
SELECT * FROM INFORMATION_SCHEMA.STATISTICS
WHERE INDEX_NAME IN ('int_func_index', 'string_func_index');
--#
-- source: t/functional_index.test:20
SELECT COUNT(*) AS should_be_2 FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = "t1";
--#
-- source: t/functional_index.test:25
SELECT COUNT(*) AS should_be_2 FROM INFORMATION_SCHEMA.INNODB_COLUMNS c
JOIN INFORMATION_SCHEMA.INNODB_TABLES t ON (c.TABLE_ID = t.TABLE_ID)
WHERE t.NAME = "test/t1";
--#
-- source: t/functional_index.test:32
EXPLAIN SELECT * FROM t1 WHERE SUBSTRING(string_col, 1, 2) = "fo";
--#
-- source: t/functional_index.test:33
EXPLAIN SELECT * FROM t1 WHERE ABS(int_col) = 1;
--#
-- source: t/functional_index.test:37
CREATE TABLE t2 (
  col1 INT,
  INDEX ((col1 * 2)),
  INDEX ((col1 * 4)),
  INDEX ((col1 * 6)));
--#
-- source: t/functional_index.test:48
CREATE INDEX combined_index ON t1 ((int_col + int_col), string_col);
--#
-- source: t/functional_index.test:53
EXPLAIN SELECT * FROM t1 WHERE int_col + int_col = 2 AND string_col = "bar";
--#
-- source: t/functional_index.test:58
ALTER TABLE t1 ADD COLUMN rand VARCHAR(255);
--#
-- source: t/functional_index.test:60
CREATE INDEX name_collision ON t1 ((rand(2)));
--#
-- source: t/functional_index.test:62
CREATE INDEX name_collision ON t1 ((`rand`(2)));
--#
-- source: t/functional_index.test:68
CREATE TABLE t1 (f1 JSON, f2 VARCHAR(255));
--#
-- source: t/functional_index.test:69
CREATE INDEX my_functional_index ON t1 ((CAST(f1 AS DECIMAL(2, 1))));
--#
-- source: t/functional_index.test:70
CREATE INDEX my_functional_index_2 ON t1 ((CAST(f2 AS CHAR(1))));
--#
-- source: t/functional_index.test:73
CREATE INDEX idx1 ON t1 ((CAST(f2 AS JSON)));
--#
-- source: t/functional_index.test:76
INSERT INTO t1 (f1) VALUES (CAST(1000 AS JSON));
--#
-- source: t/functional_index.test:78
INSERT INTO t1 (f2) VALUES ("lorem ipsum");
--#
-- source: t/functional_index.test:88
CREATE TABLE t1 (t1_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/functional_index.test:90
CREATE INDEX idx1 ON t1 ((t1_id + t1_id));
--#
-- source: t/functional_index.test:96
CREATE TABLE t1 (col1 INT, col2 INT);
--#
-- source: t/functional_index.test:97
CREATE INDEX idx1 ON t1 (col1, (col1 + col2));
--#
-- source: t/functional_index.test:101
CREATE INDEX idx2
  ON t1 ((col1 + 1), (col1 + 2), (col1 + 3), (col1 + 4), (col1 + 5));
--#
-- source: t/functional_index.test:109
ALTER TABLE t1 ADD COLUMN `!hidden!idx1!1!0` INT NOT NULL;
--#
-- source: t/functional_index.test:114
ALTER TABLE t1 ADD COLUMN `!hidden!idx3!0!0` INT NOT NULL;
--#
-- source: t/functional_index.test:115
CREATE INDEX idx3 ON t1 ((col1-col2));
--#
-- source: t/functional_index.test:119
ALTER TABLE t1 ADD COLUMN `!hidden!idx3!0!1` INT NOT NULL;
--#
-- source: t/functional_index.test:136
CREATE TABLE t1 (col1 INT, INDEX ((ABS(col1))));
--#
-- source: t/functional_index.test:143
CREATE INDEX idx ON t1 ((ABS(a)));
--#
-- source: t/functional_index.test:148
CREATE TABLE t1 (col1 INT, INDEX ((CONCAT(''))));
--#
-- source: t/functional_index.test:152
CREATE TABLE t1 (col1 INT, PRIMARY KEY ((ABS(col1))));
--#
-- source: t/functional_index.test:154
CREATE TABLE t1 (col1 INT, PRIMARY KEY (col1, (ABS(col1))));
--#
-- source: t/functional_index.test:156
CREATE TABLE t1 (col1 INT, col2 INT, PRIMARY KEY (col1, (ABS(col1)), col2));
--#
-- source: t/functional_index.test:168
CREATE TABLE t1 (col1 INT, INDEX ((ABS(col1)) DESC));
--#
-- source: t/functional_index.test:169
EXPLAIN SELECT col1 FROM t1 WHERE ABS(col1) < 1 ORDER BY ABS(col1) DESC;
--#
-- source: t/functional_index.test:173
CREATE TABLE t1(f1 JSON, INDEX idx1 ((CAST(f1->"$.id" AS UNSIGNED))));
--#
-- source: t/functional_index.test:174
INSERT INTO t1 VALUES(CAST('{"id":1}' AS JSON)), (CAST('{"id":2}' AS JSON)),
  (CAST('{"id":3}' AS JSON)), (CAST('{"id":4}' AS JSON)),
  (CAST('{"id":5}' AS JSON)), (CAST('{"id":6}' AS JSON)),
  (CAST('{"id":7}' AS JSON)), (CAST('{"id":8}' AS JSON)),
  (CAST('{"id":9}' AS JSON)), (CAST('{"id":10}' AS JSON));
--#
-- source: t/functional_index.test:181
SELECT * FROM t1 WHERE f1->"$.id"= 5;
--#
-- source: t/functional_index.test:182
EXPLAIN SELECT * FROM t1 WHERE f1->"$.id"= 5;
--#
-- source: t/functional_index.test:183
SELECT * FROM t1 WHERE f1->"$.id" IN (1,2,3);
--#
-- source: t/functional_index.test:184
EXPLAIN SELECT * FROM t1 WHERE f1->"$.id" IN (1,2,3);
--#
-- source: t/functional_index.test:190
CREATE TABLE t1(f1 JSON, INDEX idx1 ((CAST(f1->>"$.id" AS CHAR(10)))));
--#
-- source: t/functional_index.test:192
INSERT INTO t1 VALUES
  (CAST('{"id":"a"}' AS JSON)), (CAST('{"id":"b"}' AS JSON)),
  (CAST('{"id":"v"}' AS JSON)), (CAST('{"id":"c"}' AS JSON)),
  (CAST('{"id":"x"}' AS JSON)), (CAST('{"id":"\'z"}' AS JSON)),
  (JSON_OBJECT("id",JSON_QUOTE("n"))), (CAST('{"id":"w"}' AS JSON)),
  (CAST('{"id":"m"}' AS JSON)), (CAST('{"id":"q"}' AS JSON));
--#
-- source: t/functional_index.test:200
SELECT * FROM t1 WHERE CAST(f1->>"$.id" AS CHAR(10)) = "\"n\"";
--#
-- source: t/functional_index.test:202
EXPLAIN SELECT * FROM t1 WHERE CAST(f1->>"$.id" AS CHAR(10)) = "\"n\"";
--#
-- source: t/functional_index.test:204
SELECT * FROM t1 WHERE CAST(f1->>"$.id" AS CHAR(10)) IN ("'z", "\"n\"","a");
--#
-- source: t/functional_index.test:206
EXPLAIN SELECT * FROM t1 WHERE CAST(f1->>"$.id" AS CHAR(10)) IN ("'z", "\"n\"","a");
--#
-- source: t/functional_index.test:210
CREATE TABLE t1(f1 JSON, INDEX idx1 ((CAST(f1->>"$.name" AS CHAR(30)) COLLATE utf8mb4_bin)));
--#
-- source: t/functional_index.test:212
INSERT INTO t1 VALUES
  ('{"name": "james"}'),
  ('{"name": "JAMES"}'),
  ('{"name": "Peter"}'),
  ('{"name": "parker"}');
--#
-- source: t/functional_index.test:220
SELECT * FROM t1 WHERE f1->>"$.name" = "James";
--#
-- source: t/functional_index.test:221
EXPLAIN SELECT * FROM t1 WHERE f1->>"$.name" = "James";
--#
-- source: t/functional_index.test:224
SELECT * FROM t1 WHERE f1->>"$.name" = "james";
--#
-- source: t/functional_index.test:225
EXPLAIN SELECT * FROM t1 WHERE f1->>"$.name" = "james";
--#
-- source: t/functional_index.test:228
SELECT * FROM t1 WHERE CAST(f1->>"$.name" AS CHAR(30)) COLLATE utf8mb4_bin = "james";
--#
-- source: t/functional_index.test:229
EXPLAIN SELECT * FROM t1 WHERE CAST(f1->>"$.name" AS CHAR(30)) COLLATE utf8mb4_bin = "james";
--#
-- source: t/functional_index.test:241
CREATE TABLE t1 (col1 INT, INDEX idx1 ((col1 + col1)));
--#
-- source: t/functional_index.test:245
UPDATE t1 SET `!hidden!idx1!0!0` = 123;
--#
-- source: t/functional_index.test:252
CREATE TABLE t3 (c1 INT);
--#
-- source: t/functional_index.test:253
CREATE INDEX int_func_index ON t3 ((ABS(c1)));
--#
-- source: t/functional_index.test:256
SELECT * FROM t3 WHERE `!hidden!int_func_index!0!0`=1;
--#
-- source: t/functional_index.test:262
CREATE TABLE t6 (c1 INT, c2 INT);
--#
-- source: t/functional_index.test:263
CREATE INDEX int_func_index ON t6 ((ABS(c1)));
--#
-- source: t/functional_index.test:264
ALTER TABLE t6 DROP COLUMN c2;
--#
-- source: t/functional_index.test:270
CREATE TABLE t1(x VARCHAR(100), KEY ((ST_GeomFromText(x))));
--#
-- source: t/functional_index.test:274
CREATE TABLE t1(x VARCHAR(30), INDEX idx ((CAST(x->>'$.name' AS CHAR(30)))));
--#
-- source: t/functional_index.test:275
INSERT INTO t1 VALUES ('{"name":"knut"}');
--#
-- source: t/functional_index.test:285
CREATE TABLE t(x INT, KEY((1+1)));
--#
-- source: t/functional_index.test:287
ALTER TABLE t DROP COLUMN x;
--#
-- source: t/functional_index.test:292
CREATE TABLE t (x INT);
--#
-- source: t/functional_index.test:293
CREATE INDEX idx ON t ((x+1));
--#
-- source: t/functional_index.test:295
CREATE INDEX idx ON t ((x+2));
--#
-- source: t/functional_index.test:303
CREATE TABLE t2(a INT, b INT, INDEX id2 ((a)));
--#
-- source: t/functional_index.test:309
CREATE TABLE t2(a INT, b INT, INDEX id2 ((a+b+c)));
--#
-- source: t/functional_index.test:316
CREATE TABLE IF NOT EXISTS table470 ( pk INTEGER AUTO_INCREMENT, a1
VARCHAR(3) NOT NULL, b1 DATETIME NOT NULL, c1 TEXT NOT NULL, d1 TEXT NULL,
PRIMARY KEY (a1), KEY ((VALUES(d1))));
--#
-- source: t/functional_index.test:321
CREATE TABLE  table44 ( pk INTEGER AUTO_INCREMENT, a1 TEXT NOT NULL, b1
DATETIME NOT NULL, c1 TIME NOT NULL, d1 BLOB NOT NULL, PRIMARY KEY (a1), KEY
((VALUES(d1))));
--#
-- source: t/functional_index.test:328
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey int(11) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_date_nokey date DEFAULT NULL,
  col_time_key time DEFAULT NULL,
  col_time_nokey time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_datetime_nokey datetime DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key,col_int_key),
  KEY ind25 ((dayofmonth(col_time_nokey))),
  KEY ind211 ((cast(col_date_nokey as date))),
  KEY ind602 ((is_uuid(col_time_nokey)))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/functional_index.test:353
CREATE INDEX ind320 ON t1 ((pk >= col_time_nokey LIKE
ST_GeomFromGeoJSON(col_varchar_key) ));
--#
-- source: t/functional_index.test:361
CREATE TABLE t(a INT, b INT, INDEX c((null)));
--#
-- source: t/functional_index.test:365
CREATE TABLE t1(x INT, KEY `` ((x + 1)));
--#
-- source: t/functional_index.test:369
CREATE TABLE t(x VARCHAR(10), KEY k ((CAST(CONCAT(x,x) AS BINARY))));
--#
-- source: t/functional_index.test:370
INSERT INTO t VALUES ('x');
--#
-- source: t/functional_index.test:372
EXPLAIN SELECT * FROM t WHERE CONCAT(x,x) = 'XX';
--#
-- source: t/functional_index_debug.test:42
CREATE TABLE t1 (col1 INT, INDEX my_index((FLOOR(col1))));
--#
-- source: t/functional_index_debug.test:53
CREATE TABLE t1 (
  col1 INT
, col2 INT
, INDEX idx1 ((ABS(col1)))
, INDEX idx2 ((col1 + 1), (col2 + 2)));
--#
-- source: t/functional_index_debug.test:68
SELECT `!hidden!mv_idx!0!0` FROM t1;
--#
-- source: t/functional_index_debug.test:69
EXPLAIN SELECT `!hidden!mv_idx!0!0` FROM t1 ;
--#
-- source: t/functional_index_debug.test:76
CREATE TABLE t(
  x INT,
  KEY this_is_a_very_long_index_name_in_fact_it_is_64_characters_long_
  ((x+1), (x+2), (x+3))
);
--#
-- source: t/functional_index_debug.test:90
CREATE TABLE t2 (c1 INT);
--#
-- source: t/functional_index_debug.test:92
CREATE INDEX name_collision ON t2((ABS(cq)));
--#
-- source: t/functional_index_debug.test:99
CREATE TABLE t1 (
  col1 INT,
  INDEX idx ((PI()))
);
--#
-- source: t/functional_index_debug.test:109
CREATE TABLE t1 (
  col1 VARCHAR(255),
  INDEX idx1 ((col1 * col1))
);
--#
-- source: t/functional_index_debug.test:120
CREATE TABLE table10_innodb_int_autoinc (
  col_int_key int(11) DEFAULT NULL,
  col_char_32_key char(32) DEFAULT NULL,
  col_char_32_not_null_key char(32) NOT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_not_null_key int(11) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_char_32_key (col_char_32_key),
  KEY col_char_32_not_null_key (col_char_32_not_null_key),
  KEY col_int_not_null_key (col_int_not_null_key),
  KEY i1 (((col_int_key + col_int_key))),
  KEY i2 (((col_int_key < 5))),
  KEY i3 (((col_int_key < 9))),
  KEY i5 (((col_int_not_null_key > 1)))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4
COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/functional_index_debug.test:137
INSERT INTO table10_innodb_int_autoinc VALUES
  (43,'if','that',1,99)
, (1,'we','she',2,1203568640)
, (7,'f','kxc',3,40)
, (-1846411264,'xce','mean',4,5)
, (9,'r','c',5,0)
, (5,'ek','the',6,138)
, (77,'l','i',7,-1414922240)
, (1,'k','q',8,1)
, (-1284505600,'sa','w',9,8)
, (NULL,'ate','t',10,4);
--#
-- source: t/functional_index_debug.test:150
DROP TABLE table10_innodb_int_autoinc;
--#
-- source: t/functional_index_debug.test:154
CREATE TABLE t1 (
  col1 INT
, INDEX myKey ((ABS(col1))));
--#
-- source: t/functional_index_debug.test:164
ALTER TABLE t1 DROP COLUMN `!HIdDEN!MYkEY!0!0`;
--#
-- source: t/functional_index_debug.test:182
CREATE TABLE table1130 ( pk INTEGER AUTO_INCREMENT, a1 INTEGER NOT NULL, b1
INTEGER NULL, c1 BLOB NULL, d1 VARCHAR(2) NULL, PRIMARY KEY (pk), KEY
((COALESCE(a1))));
--#
-- source: t/functional_index_debug.test:185
DROP TABLE table1130;
--#
-- source: t/functional_index_debug.test:188
CREATE TABLE table29 (
  pk INTEGER AUTO_INCREMENT
, a1 VARCHAR(5) NOT NULL
, PRIMARY KEY (pk)
, KEY ((a1)));
--#
-- source: t/functional_index_debug.test:198
CREATE TABLE t1(a INT, b INT, c INT, UNIQUE INDEX i((a+b)));
--#
-- source: t/functional_index_debug.test:210
CREATE TABLE table1286 (a1 BIT(24) NULL, KEY ((a1)));
--#
-- source: t/functional_index_debug.test:213
CREATE TABLE  table276 ( pk INTEGER AUTO_INCREMENT, a1
SET('Nebraska','gfjzdfpngmbhvftlmiwrgduhdsbnkswbacwjvotkav','fjzdf') NULL,
PRIMARY KEY (pk), KEY ((a1)) );
--#
-- source: t/functional_index_debug.test:217
CREATE TABLE t1(
  e ENUM('a', 'bbb', 'cccccc')
, s SET('a', 'bbb', 'cccccc')
, b BIT(5)
, KEY ((NULLIF(e, null)))
, KEY ((NULLIF(s, null)))
, KEY ((NULLIF(b, null))));
--#
-- source: t/functional_index_debug.test:230
CREATE TABLE table121 (
  pk INTEGER AUTO_INCREMENT
, a1 SET('Michigan','w','d') NOT NULL
, PRIMARY KEY (pk)
, KEY ((ST_Centroid(a1))));
--#
-- source: t/functional_index_debug.test:240
CREATE TABLE t1 (
  col1 INT
, INDEX idx1 ((SOUNDEX(col1))));
--#
-- source: t/functional_index_debug.test:247
EXPLAIN SELECT * FROM t1 WHERE SOUNDEX(col1) = "aa";
--#
-- source: t/functional_index_debug.test:257
CREATE TABLE t1 (col1 INT, INDEX functional_index_1 ((col1 + 1)));
--#
-- source: t/functional_index_debug.test:259
CREATE INDEX functional_index_2 ON t1 ((col1 + 2));
--#
-- source: t/functional_index_debug.test:261
CREATE INDEX functional_index_3 ON t1 ((col1 + 3));
--#
-- source: t/functional_index_debug.test:263
CREATE INDEX functional_index_4 ON t1 ((col1 + 4));
--#
-- source: t/functional_index_debug.test:265
ALTER TABLE t1 ADD COLUMN col2 INT;
--#
-- source: t/functional_index_debug.test:267
CREATE INDEX functional_index_5 ON t1 ((col1 + col2));
--#
-- source: t/functional_index_debug.test:271
CREATE TABLE t1 (
  col1 BIT(5),
  col2 BIT(10),
  KEY functional_index_1 ((NULLIF(col1, NULL))),
  KEY functional_index_2 ((NULLIF(col2, NULL)))
);
--#
-- source: t/functional_index_debug.test:286
CREATE TABLE t (x INTEGER, KEY ((x+1)));
--#
-- source: t/functional_index_debug.test:291
SELECT * FROM t
WHERE x + 1 = JSON_CONTAINS(JSON_ARRAY(CAST('12:32:69' AS TIME)), 'false');
--#
-- source: t/gcc296.test:7
CREATE TABLE t1 (
  kodoboru varchar(10) default NULL,
  obor tinytext,
  aobor tinytext,
  UNIQUE INDEX kodoboru (kodoboru),
  FULLTEXT KEY obor (obor),
  FULLTEXT KEY aobor (aobor)
);
--#
-- source: t/gcc296.test:15
INSERT INTO t1 VALUES ('0101000000','aaa','AAA');
--#
-- source: t/gcc296.test:16
INSERT INTO t1 VALUES ('0102000000','bbb','BBB');
--#
-- source: t/gcc296.test:17
INSERT INTO t1 VALUES ('0103000000','ccc','CCC');
--#
-- source: t/gcc296.test:18
INSERT INTO t1 VALUES ('0104000000','xxx','XXX');
--#
-- source: t/generated_invisible_primary_key.test:17
CREATE TABLE t1(f1 INT, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:34
CREATE TEMPORARY TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:48
CREATE TABLE t1 (f1 INT, f2 INT) ENGINE = MyISAM;
--#
-- source: t/generated_invisible_primary_key.test:54
CREATE TABLE t1 (my_row_id INT, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:59
CREATE TABLE t1(f1 INT NOT NULL AUTO_INCREMENT, f2 INT, key(f1));
--#
-- source: t/generated_invisible_primary_key.test:63
CREATE TABLE t1 (f1 INT, f2 DATE) PARTITION BY KEY(f2) PARTITIONS 2;
--#
-- source: t/generated_invisible_primary_key.test:81
CREATE TEMPORARY TABLE t1(f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:88
CREATE TABLE t1(f1 INT NOT NULL UNIQUE);
--#
-- source: t/generated_invisible_primary_key.test:95
CREATE TEMPORARY TABLE t1 (f1 INT NOT NULL UNIQUE);
--#
-- source: t/generated_invisible_primary_key.test:103
CREATE TABLE IF NOT EXISTS t1 (f1 INT, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:107
CREATE TEMPORARY TABLE t2 (f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:108
CREATE TEMPORARY TABLE IF NOT EXISTS t2 (f1 INT, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:112
CREATE VIEW t1 AS SELECT 1;
--#
-- source: t/generated_invisible_primary_key.test:113
CREATE TABLE IF NOT EXISTS t1 (f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:115
DROP VIEW t1;
--#
-- source: t/generated_invisible_primary_key.test:156
CREATE TABLE t2 AS SELECT f1, my_row_id FROM t1;
--#
-- source: t/generated_invisible_primary_key.test:170
CREATE TABLE t2 (f1 INT, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:173
ALTER TABLE t1 DROP COLUMN my_row_id;
--#
-- source: t/generated_invisible_primary_key.test:193
CREATE TABLE t2 (f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:194
CREATE TABLE t3 (f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:195
CREATE TEMPORARY TABLE t4 (f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:221
DROP INDEX `PRIMARY` ON t3;
--#
-- source: t/generated_invisible_primary_key.test:282
CREATE TEMPORARY TABLE t2 (f1 INT, f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:307
ALTER TABLE t1 RENAME COLUMN my_row_id TO id;
--#
-- source: t/generated_invisible_primary_key.test:309
ALTER TABLE t2 RENAME COLUMN my_row_id TO id;
--#
-- source: t/generated_invisible_primary_key.test:361
CREATE TEMPORARY TABLE t1 (f1 INT);
--#
-- source: t/generated_invisible_primary_key.test:380
CREATE TABLE t1(my_row_id bigint unsigned NOT NULL AUTO_INCREMENT INVISIBLE,
                f1 INT, primary key(my_row_id)) ENGINE = 'MyISAM';
--#
-- source: t/generated_invisible_primary_key.test:394
CREATE TEMPORARY TABLE t1(my_row_id bigint unsigned NOT NULL AUTO_INCREMENT INVISIBLE,
                f1 INT, primary key(my_row_id)) ENGINE = 'MyISAM';
--#
-- source: t/generated_invisible_primary_key.test:413
CREATE TABLE t1 (f2 INT, f3 INT);
--#
-- source: t/generated_invisible_primary_key.test:414
CREATE TEMPORARY TABLE t2 (f2 INT, f3 INT);
--#
-- source: t/generated_invisible_primary_key.test:472
CREATE TABLE t1(f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:478
CREATE TEMPORARY TABLE t1(f2 INT);
--#
-- source: t/generated_invisible_primary_key.test:555
CREATE PROCEDURE p1() BEGIN
  CREATE TABLE t1(f1 INT PRIMARY KEY, f2 INT);
  SHOW CREATE TABLE t1;

  CREATE TABLE t2 (f1 INT);
  SHOW CREATE TABLE t2;

  CREATE TABLE t3 AS SELECT * FROM t2;
  SHOW CREATE TABLE t3;

  DROP TABLE t1, t2, t3;
end
$
DELIMITER ;$

CALL p1();
CALL p1();

SET SESSION sql_generate_invisible_primary_key = OFF;
call p1();
call p1();

SET SESSION sql_generate_invisible_primary_key = ON;
call p1();
call p1();

DROP PROCEDURE p1;


--echo 
--echo 
--echo 
CREATE TABLE t(f1 INT);
PREPARE stmt1 FROM 'CREATE TABLE t1(f1 INT, f2 INT)';
PREPARE stmt2 FROM 'CREATE TABLE t2 AS SELECT * FROM t';

EXECUTE stmt1;
EXECUTE stmt2;

SHOW CREATE TABLE t1;
SHOW CREATE TABLE t2;

DROP TABLE t1, t2;

EXECUTE stmt1;
EXECUTE stmt2;

SHOW CREATE TABLE t1;
SHOW CREATE TABLE t2;
DROP TABLE t1, t2;

SET SESSION sql_generate_invisible_primary_key = OFF;
EXECUTE stmt1;
EXECUTE stmt2;

SHOW CREATE TABLE t1;
SHOW CREATE TABLE t2;
DROP TABLE t1, t2;

SET SESSION sql_generate_invisible_primary_key = ON;
EXECUTE stmt1;
EXECUTE stmt2;

SHOW CREATE TABLE t1;
SHOW CREATE TABLE t2;

DROP TABLE t, t1, t2;
DROP PREPARE stmt1;
DROP PREPARE stmt2;


--echo 
--echo 
--echo 
--echo 
DELIMITER;
--#
-- source: t/get_diagnostics.test:16
CREATE TABLE t1 (get INT);
--#
-- source: t/get_diagnostics.test:20
CREATE PROCEDURE p1()
BEGIN
  DECLARE get INT DEFAULT 1;
END|
DELIMITER ;|

--echo 

CREATE TABLE t1 (`get` INT);
INSERT INTO t1 (`get`) values (1);
SELECT `get` FROM t1 WHERE `get` = 1;
DROP TABLE t1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:34
CREATE PROCEDURE p1()
BEGIN
  DECLARE `get` INT DEFAULT 1;
  SELECT `get`;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

CREATE TABLE t1 (current INT, diagnostics INT, number INT, returned_sqlstate INT);
INSERT INTO t1 (current, diagnostics, number, returned_sqlstate) values (1,2,3,4);
SELECT current, diagnostics, number, returned_sqlstate FROM t1 WHERE number = 3;
SELECT `current`, `number` FROM t1 WHERE `current` = 1 AND `number` = 3;
DROP TABLE t1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:61
CREATE PROCEDURE p1()
BEGIN
  DECLARE current INT DEFAULT 1;
  DECLARE diagnostics INT DEFAULT 2;
  DECLARE number INT DEFAULT 3;
  DECLARE returned_sqlstate INT DEFAULT 4;
  SELECT current, diagnostics, number, returned_sqlstate;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--disable_warnings
DROP PROCEDURE IF EXISTS p1;
--enable_warnings

--error ER_PARSE_ERROR
GET;
--error ER_PARSE_ERROR
GET CURRENT;
--error ER_PARSE_ERROR
GET DIAGNOSTICS;
--error ER_PARSE_ERROR
GET CURRENT DIAGNOSTICS;

--echo
--echo 
--echo

--error ER_PARSE_ERROR
GET DIAGNOSTICS @var;

--error ER_SP_UNDECLARED_VAR
GET DIAGNOSTICS var;

DELIMITER;
--#
-- source: t/get_diagnostics.test:112
CREATE PROCEDURE p1()
BEGIN
  DECLARE var INT;
  GET DIAGNOSTICS var;
END|
DELIMITER ;|

--error ER_PARSE_ERROR
GET DIAGNOSTICS @var =;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var = INVALID;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var = MORE;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var = INVALID,;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var1 = NUMBER, @var2;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var1 = NUMBER, @var2 = INVALID;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @@var1 = NUMBER;
--error ER_PARSE_ERROR
GET DIAGNOSTICS @var1 = NUMBER, @@var2 = NUMBER;

DELIMITER;
--#
-- source: t/get_diagnostics.test:140
CREATE PROCEDURE p1()
BEGIN
  DECLARE var INT;
  GET DIAGNOSTICS var = INVALID;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/get_diagnostics.test:171
CREATE PROCEDURE p1()
BEGIN
  DECLARE var  INT;
  DECLARE var1 INT;
  DECLARE var2 INT;
  GET DIAGNOSTICS var = NUMBER;
  GET DIAGNOSTICS var = ROW_COUNT;
  GET DIAGNOSTICS var1 = NUMBER, var2 = ROW_COUNT;
  GET DIAGNOSTICS var1 = ROW_COUNT, var2 = NUMBER;
END|
DELIMITER ;|

DROP PROCEDURE p1;

--echo
--echo 
--echo

--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION a;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1;

--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var;

--error ER_SP_UNDECLARED_VAR
GET DIAGNOSTICS CONDITION 1 var;

DELIMITER;
--#
-- source: t/get_diagnostics.test:212
CREATE PROCEDURE p1()
BEGIN
  DECLARE var INT;
  GET DIAGNOSTICS CONDITION 1 var;
END|
DELIMITER ;|

--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var =;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var = INVALID;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var = NUMBER;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var = INVALID,;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var1 = CLASS_ORIGIN, @var2;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var1 = CLASS_ORIGIN, @var2 = INVALID;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @@var1 = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1 @var1 = CLASS_ORIGIN, @@var2 = CLASS_ORIGIN;

DELIMITER;
--#
-- source: t/get_diagnostics.test:238
CREATE PROCEDURE p1()
BEGIN
  DECLARE var INT;
  GET DIAGNOSTICS CONDITION 1 var = INVALID;
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/get_diagnostics.test:269
CREATE PROCEDURE p1()
BEGIN
  DECLARE var  INT;
  DECLARE var1 INT;
  DECLARE var2 INT;
  GET DIAGNOSTICS CONDITION 1 var = CLASS_ORIGIN;
  GET DIAGNOSTICS CONDITION 1 var = SUBCLASS_ORIGIN;
  GET DIAGNOSTICS CONDITION 1 var1 = CLASS_ORIGIN, var2 = SUBCLASS_ORIGIN;
  GET DIAGNOSTICS CONDITION 1 var1 = SUBCLASS_ORIGIN, var2 = CLASS_ORIGIN;
END|
DELIMITER ;|

DROP PROCEDURE p1;

--echo 

--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION -1 @var = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION 1+1 @var = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION ? @var = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION (1) @var = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION p1() @var = CLASS_ORIGIN;
--error ER_PARSE_ERROR
GET DIAGNOSTICS CONDITION ABS(2) @var = CLASS_ORIGIN;


GET DIAGNOSTICS CONDITION 1.1 @var = CLASS_ORIGIN;
GET DIAGNOSTICS CONDITION "1" @var = CLASS_ORIGIN;


SELECT COUNT(max_questions) INTO @var FROM mysql.user;

GET DIAGNOSTICS CONDITION 9999 @var = CLASS_ORIGIN;
GET DIAGNOSTICS CONDITION NULL @var = CLASS_ORIGIN;
GET DIAGNOSTICS CONDITION a @var = CLASS_ORIGIN;


SELECT COUNT(max_questions) INTO @var FROM mysql.user;

SET @cond = 1;
GET DIAGNOSTICS CONDITION @cond @var1 = CLASS_ORIGIN;

SET @cond = "invalid";
GET DIAGNOSTICS CONDITION @cond @var1 = CLASS_ORIGIN;


SELECT COUNT(max_questions) INTO @var FROM mysql.user;

DELIMITER;
--#
-- source: t/get_diagnostics.test:322
CREATE PROCEDURE p1()
BEGIN
  DECLARE cond INT DEFAULT 1;
  DECLARE var INT;
  GET DIAGNOSTICS CONDITION cond var = CLASS_ORIGIN;
END|
DELIMITER ;|

DROP PROCEDURE p1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:333
CREATE PROCEDURE p1()
BEGIN
  DECLARE cond TEXT;
  DECLARE var INT;
  GET DIAGNOSTICS CONDITION cond var = CLASS_ORIGIN;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--echo
--echo 
--echo

--error ER_UNSUPPORTED_PS
PREPARE stmt FROM "GET DIAGNOSTICS CONDITION 1 @var = CLASS_ORIGIN";
--error ER_UNSUPPORTED_PS
PREPARE stmt FROM "GET DIAGNOSTICS @var = NUMBER";

--echo
--echo 
--echo

SELECT CAST(-19999999999999999999 AS SIGNED);
GET DIAGNOSTICS @var = NUMBER;
SHOW WARNINGS;

--echo 
--echo 
--echo 

SELECT CAST(-19999999999999999999 AS SIGNED);
GET DIAGNOSTICS CONDITION 99999 @var = CLASS_ORIGIN;
SHOW WARNINGS;

--echo
--echo 
--echo
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
SELECT CAST(-19999999999999999999 AS SIGNED),
       CAST(-19999999999999999999 AS SIGNED);
GET DIAGNOSTICS @var = NUMBER;
SELECT @var;

SELECT COUNT(max_questions) INTO @var FROM mysql.user;
GET DIAGNOSTICS @var = NUMBER;
SELECT @var;

SELECT 1;
GET DIAGNOSTICS @var = ROW_COUNT;
SELECT @var;

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1),(2),(3);
GET DIAGNOSTICS @var = ROW_COUNT;
SELECT @var;
DROP TABLE t1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:398
CREATE PROCEDURE p1()
BEGIN
  DECLARE number INT;
  DECLARE row_count INT;

  SELECT CAST(-19999999999999999999 AS SIGNED),
         CAST(-19999999999999999999 AS SIGNED);

  GET DIAGNOSTICS number = NUMBER;

  CREATE TABLE t1 (a INT);
  INSERT INTO t1 VALUES (1),(2),(3);
  GET DIAGNOSTICS row_count = ROW_COUNT;
  DROP TABLE t1;

  SELECT number, row_count;

END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo
--echo 
--echo

SELECT CAST(-19999999999999999999 AS SIGNED);

GET DIAGNOSTICS CONDITION 1
  @class_origin = CLASS_ORIGIN,
  @subclass_origin = SUBCLASS_ORIGIN,
  @constraint_catalog = CONSTRAINT_CATALOG,
  @constraint_schema = CONSTRAINT_SCHEMA,
  @constraint_name = CONSTRAINT_NAME,
  @catalog_name = CATALOG_NAME,
  @schema_name = SCHEMA_NAME,
  @table_name = TABLE_NAME,
  @column_name = COLUMN_NAME,
  @cursor_name = CURSOR_NAME,
  @message_text = MESSAGE_TEXT,
  @mysql_errno = MYSQL_ERRNO,
  @returned_sqlstate = RETURNED_SQLSTATE;

--vertical_results
SELECT
  @class_origin,
  @subclass_origin,
  @constraint_catalog,
  @constraint_schema,
  @constraint_name,
  @catalog_name,
  @schema_name,
  @table_name,
  @column_name,
  @cursor_name,
  @message_text,
  @mysql_errno,
  @returned_sqlstate;
--horizontal_results

DELIMITER;
--#
-- source: t/get_diagnostics.test:461
CREATE PROCEDURE p1()
BEGIN
    DECLARE class_origin TEXT DEFAULT "a";
    DECLARE subclass_origin TEXT DEFAULT "a";
    DECLARE constraint_catalog TEXT DEFAULT "a";
    DECLARE constraint_schema TEXT DEFAULT "a";
    DECLARE constraint_name TEXT DEFAULT "a";
    DECLARE catalog_name TEXT DEFAULT "a";
    DECLARE schema_name TEXT DEFAULT "a";
    DECLARE table_name TEXT DEFAULT "a";
    DECLARE column_name TEXT DEFAULT "a";
    DECLARE cursor_name TEXT DEFAULT "a";
    DECLARE message_text TEXT DEFAULT "a";
    DECLARE mysql_errno INT DEFAULT 1;
    DECLARE returned_sqlstate TEXT DEFAULT "a";

  SELECT CAST(-19999999999999999999 AS SIGNED);

  GET DIAGNOSTICS CONDITION 1
    class_origin = CLASS_ORIGIN,
    subclass_origin = SUBCLASS_ORIGIN,
    constraint_catalog = CONSTRAINT_CATALOG,
    constraint_schema = CONSTRAINT_SCHEMA,
    constraint_name = CONSTRAINT_NAME,
    catalog_name = CATALOG_NAME,
    schema_name = SCHEMA_NAME,
    table_name = TABLE_NAME,
    column_name = COLUMN_NAME,
    cursor_name = CURSOR_NAME,
    message_text = MESSAGE_TEXT,
    mysql_errno = MYSQL_ERRNO,
    returned_sqlstate = RETURNED_SQLSTATE;

  SELECT
    class_origin,
    subclass_origin,
    constraint_catalog,
    constraint_schema,
    constraint_name,
    catalog_name,
    schema_name,
    table_name,
    column_name,
    cursor_name,
    message_text,
    mysql_errno,
    returned_sqlstate;
END|
DELIMITER ;|

--vertical_results
CALL p1();
--horizontal_results

DROP PROCEDURE p1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:518
CREATE PROCEDURE p1()
BEGIN
  DECLARE errno1 INT;
  DECLARE errno2 INT;
  DECLARE msg1 TEXT;
  DECLARE msg2 TEXT;

  SELECT CAST(-19999999999999999999 AS SIGNED);
  GET DIAGNOSTICS CONDITION 99999 msg1 = MESSAGE_TEXT;

  GET DIAGNOSTICS CONDITION 1 errno1 = MYSQL_ERRNO, msg1 = MESSAGE_TEXT;
  GET DIAGNOSTICS CONDITION 2 errno2 = MYSQL_ERRNO, msg2 = MESSAGE_TEXT;

  SELECT errno1, msg1, errno2, msg2;
END|
DELIMITER ;|

--vertical_results
CALL p1();
--horizontal_results

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:546
CREATE PROCEDURE p1()
BEGIN
  DECLARE errno INT DEFAULT 0;
  DECLARE msg TEXT DEFAULT "foo";
  DECLARE cond CONDITION FOR SQLSTATE "01234";
  DECLARE CONTINUE HANDLER for 1012
  BEGIN
    GET DIAGNOSTICS CONDITION 1 errno = MYSQL_ERRNO, msg = MESSAGE_TEXT;
  END;

  SIGNAL cond SET MESSAGE_TEXT = "Signal message", MYSQL_ERRNO = 1012;

  SELECT errno, msg;
END|
DELIMITER ;|

--vertical_results
CALL p1();
--horizontal_results

DROP PROCEDURE p1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:589
CREATE PROCEDURE p1()
BEGIN
  DECLARE cond CONDITION FOR SQLSTATE '12345';
  SIGNAL cond SET
    CLASS_ORIGIN = 'CLASS_ORIGIN text',
    SUBCLASS_ORIGIN = 'SUBCLASS_ORIGIN text',
    CONSTRAINT_CATALOG = 'CONSTRAINT_CATALOG text',
    CONSTRAINT_SCHEMA = 'CONSTRAINT_SCHEMA text',
    CONSTRAINT_NAME = 'CONSTRAINT_NAME text',
    CATALOG_NAME = 'CATALOG_NAME text',
    SCHEMA_NAME = 'SCHEMA_NAME text',
    TABLE_NAME = 'TABLE_NAME text',
    COLUMN_NAME = 'COLUMN_NAME text',
    CURSOR_NAME = 'CURSOR_NAME text',
    MESSAGE_TEXT = 'MESSAGE_TEXT text',
    MYSQL_ERRNO = 9999;
END|
DELIMITER ;|

--error 9999
CALL p1();

GET DIAGNOSTICS CONDITION 1
  @class_origin = CLASS_ORIGIN,
  @subclass_origin = SUBCLASS_ORIGIN,
  @constraint_catalog = CONSTRAINT_CATALOG,
  @constraint_schema = CONSTRAINT_SCHEMA,
  @constraint_name = CONSTRAINT_NAME,
  @catalog_name = CATALOG_NAME,
  @schema_name = SCHEMA_NAME,
  @table_name = TABLE_NAME,
  @column_name = COLUMN_NAME,
  @cursor_name = CURSOR_NAME,
  @message_text = MESSAGE_TEXT,
  @mysql_errno = MYSQL_ERRNO,
  @returned_sqlstate = RETURNED_SQLSTATE;

--vertical_results
SELECT
  @class_origin,
  @subclass_origin,
  @constraint_catalog,
  @constraint_schema,
  @constraint_name,
  @catalog_name,
  @schema_name,
  @table_name,
  @column_name,
  @cursor_name,
  @message_text,
  @mysql_errno,
  @returned_sqlstate;
--horizontal_results

DROP PROCEDURE p1;

--echo 
--echo 
--echo 

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:654
CREATE PROCEDURE p1()
BEGIN
  DECLARE var INT;
  GET DIAGNOSTICS var = NUMBER, @var = NUMBER;
  SELECT var, @var;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:671
CREATE PROCEDURE p1()
BEGIN
  DECLARE v VARCHAR(64);
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    GET DIAGNOSTICS CONDITION 1 v = TABLE_NAME;
  DROP TABLE no_such_table;
  SELECT v;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:690
CREATE PROCEDURE p1()
BEGIN
  DECLARE v CHAR(1);
  CREATE TABLE IF NOT EXISTS t1 (a INT);
  GET DIAGNOSTICS CONDITION 1 v = MESSAGE_TEXT;
  SELECT v;
END|
DELIMITER ;|

CREATE TABLE t1 (a INT);
CALL p1();
DROP TABLE t1;

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:710
CREATE PROCEDURE p1(IN param INT)
LANGUAGE SQL
BEGIN
  DECLARE v INT DEFAULT 0;
  DECLARE rcount_each INT;
  DECLARE rcount_total INT DEFAULT 0;
  WHILE v < 5 DO
    UPDATE t1 SET a = a * 1.1  WHERE b = param;
    GET DIAGNOSTICS rcount_each = ROW_COUNT;
    SET rcount_total = rcount_total + rcount_each;
    SET v = v + 1;
    END WHILE;
  SELECT rcount_total;
END|
DELIMITER ;|

CREATE TABLE t1 (a REAL, b INT);
INSERT INTO t1 VALUES (1.1, 1);
CALL p1(1);
DROP TABLE t1;

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:738
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      GET CURRENT DIAGNOSTICS CONDITION 1 @x = RETURNED_SQLSTATE;
      SIGNAL SQLSTATE '01002';
      GET CURRENT DIAGNOSTICS CONDITION 1 @y = RETURNED_SQLSTATE;
    END;
  SIGNAL SQLSTATE '01001';
END|
DELIMITER ;|

CALL p1();
SELECT @x, @y;

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:760
CREATE PROCEDURE p1(OUT number INT, INOUT message TEXT)
BEGIN
  DECLARE warn CONDITION FOR SQLSTATE "01234";
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      GET DIAGNOSTICS number = NUMBER;
      GET DIAGNOSTICS CONDITION 1 message = MESSAGE_TEXT;
    END;
  SELECT message;
  SIGNAL warn SET MESSAGE_TEXT = "inout parameter";
END|
DELIMITER ;|

SET @var1 = 0;
SET @var2 = "message text";
CALL p1(@var1, @var2);
SELECT @var1, @var2;

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:785
CREATE PROCEDURE p1(IN number INT)
BEGIN
  SELECT number;
  GET DIAGNOSTICS number = NUMBER;
  SELECT number;
END|
DELIMITER ;|

SET @var1 = 9999;
CALL p1(@var1);
SELECT @var1;

DROP PROCEDURE p1;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/get_diagnostics.test:804
CREATE FUNCTION f1() RETURNS TEXT
BEGIN
  DECLARE message TEXT;
  DECLARE warn CONDITION FOR SQLSTATE "01234";
  DECLARE CONTINUE HANDLER FOR SQLWARNING
    BEGIN
      GET DIAGNOSTICS CONDITION 1 message = MESSAGE_TEXT;
    END;
  SIGNAL warn SET MESSAGE_TEXT = "message text";
  return message;
END|
DELIMITER ;|

SELECT f1();

DROP FUNCTION f1;

--echo
--echo 
--echo

CREATE TABLE t1 (a INT);

DELIMITER;
--#
-- source: t/get_diagnostics.test:828
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE var INT DEFAULT row_count();
  GET DIAGNOSTICS @var1 = ROW_COUNT;
  SET @var2 = var;
END|
DELIMITER ;|

SET @var1 = 9999, @var2 = 9999;
INSERT INTO t1 VALUES (1), (2);
SELECT @var1, @var2;

DROP TRIGGER trg1;
DROP TABLE t1;

--echo
--echo 
--echo

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1);
GET DIAGNOSTICS @var1 = ROW_COUNT;
GET DIAGNOSTICS @var2 = ROW_COUNT;
SELECT @var1, @var2;
DROP TABLE t1;

--echo
--echo 
--echo

SELECT CAST(-19999999999999999999 AS SIGNED);
GET DIAGNOSTICS CONDITION 1 @var1 = MESSAGE_TEXT, @var2 = CLASS_ORIGIN;
SELECT CHARSET(@var1), COLLATION(@var1), COERCIBILITY(@var1);
SELECT CHARSET(@var2), COLLATION(@var2), COERCIBILITY(@var2);

--echo 
--echo 
--echo 

FLUSH STATUS;
SHOW STATUS LIKE 'Com%get_diagnostics';
GET DIAGNOSTICS @var1 = NUMBER;
SHOW STATUS LIKE 'Com%get_diagnostics';


--echo 
--echo 
--echo 

--echo 
--echo 

CREATE TABLE t1 (stacked INT);
INSERT INTO t1 (stacked) values (1);
SELECT stacked FROM t1 WHERE stacked = 1;
SELECT `stacked` FROM t1 WHERE `stacked` = 1;
DROP TABLE t1;

DELIMITER;
--#
-- source: t/get_diagnostics.test:887
CREATE PROCEDURE p1()
BEGIN
  DECLARE stacked INT DEFAULT 1;
  SELECT stacked;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 

--error ER_PARSE_ERROR
GET STACKED;
--error ER_PARSE_ERROR
GET STACKED DIAGNOSTICS;

--echo 
--echo 

--error ER_GET_STACKED_DA_WITHOUT_ACTIVE_HANDLER
GET STACKED DIAGNOSTICS @var1 = NUMBER;

CREATE PROCEDURE p1() GET STACKED DIAGNOSTICS @var1 = NUMBER;
--error ER_GET_STACKED_DA_WITHOUT_ACTIVE_HANDLER
CALL p1();
DROP PROCEDURE p1;

delimiter;
--#
-- source: t/get_diagnostics.test:918
CREATE FUNCTION f1() RETURNS INT
BEGIN
  GET STACKED DIAGNOSTICS @var1 = NUMBER;
  RETURN 1;
END|
delimiter ;|
--error ER_GET_STACKED_DA_WITHOUT_ACTIVE_HANDLER
SELECT f1();
DROP FUNCTION f1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT);

delimiter;
--#
-- source: t/get_diagnostics.test:936
CREATE PROCEDURE p1()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
    
    GET CURRENT DIAGNOSTICS CONDITION 1 @msg1 = MESSAGE_TEXT, @errno1 = MYSQL_ERRNO;
    GET STACKED DIAGNOSTICS CONDITION 1 @msg2 = MESSAGE_TEXT, @errno2 = MYSQL_ERRNO;

    SELECT @msg1, @errno1;
    SELECT @msg2, @errno2;

    SELECT * FROM t1;   

    
    GET CURRENT DIAGNOSTICS @cno = NUMBER;
    SELECT @cno;
    GET STACKED DIAGNOSTICS CONDITION 1 @msg4 = MESSAGE_TEXT, @errno4 = MYSQL_ERRNO;
    SELECT @msg4, @errno4;
  END;
  DROP TABLE non_existent;
END|
delimiter ;|
CALL p1();
DROP PROCEDURE p1;
DROP TABLE t1;

--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/get_diagnostics.test:967
CREATE PROCEDURE p1()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    
    GET CURRENT DIAGNOSTICS CONDITION 1 @msg1 = MESSAGE_TEXT, @errno1 = MYSQL_ERRNO;
    SELECT @msg1, @errno1;
    GET STACKED DIAGNOSTICS CONDITION 1 @msg2 = MESSAGE_TEXT, @errno2 = MYSQL_ERRNO;
    SELECT @msg2, @errno2;

    RESIGNAL SET MYSQL_ERRNO= 9999, MESSAGE_TEXT= 'Changed by resignal';

    
    GET CURRENT DIAGNOSTICS CONDITION 1 @msg3 = MESSAGE_TEXT, @errno3 = MYSQL_ERRNO;
    SELECT @msg3, @errno3;
    GET STACKED DIAGNOSTICS CONDITION 1 @msg4 = MESSAGE_TEXT, @errno4 = MYSQL_ERRNO;
    SELECT @msg4, @errno4;

    RESIGNAL SET MYSQL_ERRNO= 9999, MESSAGE_TEXT= 'Changed by resignal, for caller';
  END;
  SELECT 10 + 'a';
END|
delimiter ;|
CALL p1();
DROP PROCEDURE p1;
SET sql_mode = default;
--#
-- source: t/get_diagnostics_debug.test:10
CREATE PROCEDURE p1()
BEGIN
  INSERT INTO t1 VALUES(1);
END|
delimiter ;|

PREPARE stmt FROM 'INSERT INTO t1 VALUES (1)';

CALL p1();
EXECUTE stmt;

FLUSH TABLES;
SET DEBUG='+d,simulate_max_reprepare_attempts_hit_case';

--error ER_NEED_REPREPARE
CALL p1();

--echo 
--echo 
--echo 
--echo 
--echo 
GET DIAGNOSTICS CONDITION 1 @varErrorMessage = message_text, @varErrorNo = mysql_errno;
SELECT @varErrorMessage, @varErrorNo;

--error ER_NEED_REPREPARE
EXECUTE stmt;

--echo 
--echo 
--echo 
--echo 
--echo 
GET DIAGNOSTICS CONDITION 1 @varErrorMessage = message_text, @varErrorNo = mysql_errno;
SELECT @varErrorMessage, @varErrorNo;

DROP TABLE t1;
DROP PROCEDURE p1;
DROP PREPARE stmt;
SET DEBUG='-d,simulate_max_reprepare_attempts_hit_case';
--#
-- source: t/get_table_share.test:57
CREATE TABLE ta (pk integer primary key);
--#
-- source: t/get_table_share.test:58
CREATE TABLE tb (pk integer primary key);
--#
-- source: t/get_table_share.test:108
SELECT COUNT(*) = 1 FROM performance_schema.events_waits_current
    WHERE event_name LIKE '%COND_open';
--#
-- source: t/get_table_share.test:115
SELECT event_id FROM performance_schema.events_waits_current
  WHERE event_name LIKE '%COND_open' INTO @first_wait_id;
--#
-- source: t/get_table_share.test:128
SELECT event_id != @first_wait_id
    FROM performance_schema.events_waits_current
    WHERE event_name LIKE '%COND_open';
--#
-- source: t/get_table_share.test:152
DROP TABLE ta, tb;
--#
-- source: t/get_table_share.test:339
DROP TABLE tb;
--#
-- source: t/get_table_share.test:388
SELECT COUNT(*) = 1 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for table flush' AND info LIKE 'FLUSH TABLES';
--#
-- source: t/get_table_share.test:462
SELECT COUNT(*) = 1 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for table flush' AND info LIKE 'FLUSH TABLES tb';
--#
-- source: t/get_table_share.test:572
SELECT COUNT(*) = 0 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for table flush' AND info LIKE 'FLUSH TABLES';
--#
-- source: t/get_table_share.test:653
SELECT COUNT(*) = 1 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for table metadata lock'
      AND info LIKE 'CREATE TABLE tb%';
--#
-- source: t/get_table_share.test:695
INSERT INTO ta VALUES(0);
--#
-- source: t/gis-precise.test:18
select 1, ST_Intersects(ST_GeomFromText('POLYGON((0 0,20 0,20 20,0 20,0 0))'), ST_GeomFromText('POLYGON((10 10,30 10,30 30,10 30,10 10))'));
--#
-- source: t/gis-precise.test:19
select 0, ST_Intersects(ST_GeomFromText('POLYGON((0 0,20 10,10 30, 0 0))'), ST_GeomFromText('POLYGON((10 40, 40 50, 20 70, 10 40))'));
--#
-- source: t/gis-precise.test:20
select 1, ST_Intersects(ST_GeomFromText('POLYGON((0 0,20 10,10 30, 0 0))'), ST_GeomFromText('POINT(10 10)'));
--#
-- source: t/gis-precise.test:21
select 1, ST_Intersects(ST_GeomFromText('POLYGON((0 0,20 10,10 30, 0 0))'), ST_GeomFromText('POLYGON((10 10,30 20,20 40, 10 10))'));
--#
-- source: t/gis-precise.test:22
select 0, ST_Within(ST_GeomFromText('POLYGON((0 0,20 10,10 30, 0 0))'), ST_GeomFromText('POLYGON((10 10,30 20,20 40, 10 10))'));
--#
-- source: t/gis-precise.test:23
select 1, ST_Within(ST_GeomFromText('POLYGON((1 1,20 10,10 30, 1 1))'), ST_GeomFromText('POLYGON((0 0,30 5,10 40, 0 0))'));
--#
-- source: t/gis-precise.test:26
create table t1 (g point);
--#
-- source: t/gis-precise.test:27
insert into t1 values 
(ST_GeomFromText('POINT(2 2)')), (ST_GeomFromText('POINT(2 4)')), (ST_GeomFromText('POINT(2 6)')), (ST_GeomFromText('POINT(2 8)')),
(ST_GeomFromText('POINT(4 2)')), (ST_GeomFromText('POINT(4 4)')), (ST_GeomFromText('POINT(4 6)')), (ST_GeomFromText('POINT(4 8)')),
(ST_GeomFromText('POINT(6 2)')), (ST_GeomFromText('POINT(6 4)')), (ST_GeomFromText('POINT(6 6)')), (ST_GeomFromText('POINT(6 8)')),
(ST_GeomFromText('POINT(8 2)')), (ST_GeomFromText('POINT(8 4)')), (ST_GeomFromText('POINT(8 6)')), (ST_GeomFromText('POINT(8 8)'));
--#
-- source: t/gis-precise.test:33
select ST_astext(g) from t1 where ST_Within(g, ST_GeomFromText('POLYGON((5 1, 7 1, 7 7, 5 7, 3 3, 5 3, 5 1))'));
--#
-- source: t/gis-precise.test:34
select 'Contains';
--#
-- source: t/gis-precise.test:35
select ST_astext(g) from t1 where ST_Contains(ST_GeomFromText('POLYGON((5 1, 7 1, 7 7, 5 7, 3 3, 5 3, 5 1))'), g);
--#
-- source: t/gis-precise.test:36
select 'st_Intersects';
--#
-- source: t/gis-precise.test:37
select ST_astext(g) from t1 where ST_Intersects(ST_GeomFromText('POLYGON((5 1, 7 1, 7 7, 5 7, 3 3, 5 3, 5 1))'), g);
--#
-- source: t/gis-precise.test:40
select 'Contains2';
--#
-- source: t/gis-precise.test:41
select ST_astext(g) from t1 where ST_Contains(ST_GeomFromText('POLYGON((5 1, 7 1, 7 7, 5 7, 3 3, 5 3, 5 1), (5.01 3.01, 6 5, 9 5, 8 3, 5.01 3.01))'), g);
--#
-- source: t/gis-precise.test:45
select 0, ST_Within(ST_GeomFromText('LINESTRING(15 15, 50 50, 60 60)'), ST_GeomFromText('POLYGON((10 10,30 20,20 40, 10 10))'));
--#
-- source: t/gis-precise.test:46
select 1, ST_Within(ST_GeomFromText('LINESTRING(15 15, 16 16)'), ST_GeomFromText('POLYGON((10 10,30 20,20 40, 10 10))'));
--#
-- source: t/gis-precise.test:49
select 1, ST_Intersects(ST_GeomFromText('LINESTRING(15 15, 50 50)'), ST_GeomFromText('LINESTRING(50 15, 15 50)'));
--#
-- source: t/gis-precise.test:50
select 1, ST_Intersects(ST_GeomFromText('LINESTRING(15 15, 50 50)'), ST_GeomFromText('LINESTRING(16 16, 51 51)'));
--#
-- source: t/gis-precise.test:52
select 1, ST_Intersects(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('POLYGON((50 5, 55 10, 0 45, 50 5))'));
--#
-- source: t/gis-precise.test:54
select ST_astext(ST_Union(ST_geometryfromtext('point(1 1)'), ST_geometryfromtext('polygon((0 0, 2 0, 1 2, 0 0))')));
--#
-- source: t/gis-precise.test:55
select ST_astext(ST_Intersection(ST_geometryfromtext('point(1 1)'), ST_geometryfromtext('polygon((0 0, 2 0, 1 2, 0 0))')));
--#
-- source: t/gis-precise.test:57
select ST_Intersects(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('POLYGON((50 5, 55 10, 0 45, 50 5))'));
--#
-- source: t/gis-precise.test:58
select ST_contains(ST_GeomFromText('MULTIPOLYGON(((0 0, 0 5, 5 5, 5 0, 0 0)), ((6 6, 6 11, 11 11, 11 6, 6 6)))'), ST_GeomFromText('POINT(5 10)'));
--#
-- source: t/gis-precise.test:59
select ST_Disjoint(ST_GeomFromText('POLYGON((0 0, 0 5, 5 5, 5 0, 0 0))'), ST_GeomFromText('POLYGON((10 10, 10 15, 15 15, 15 10, 10 10))'));
--#
-- source: t/gis-precise.test:60
select ST_Disjoint(ST_GeomFromText('POLYGON((0 0, 0 5, 5 5, 5 0, 0 0))'), ST_GeomFromText('POLYGON((10 10, 10 4, 4 4, 4 10, 10 10))'));
--#
-- source: t/gis-precise.test:61
select ST_Overlaps(ST_GeomFromText('POLYGON((0 0, 0 5, 5 5, 5 0, 0 0))'), ST_GeomFromText('POLYGON((10 10, 10 4, 4 4, 4 10, 10 10))'));
--#
-- source: t/gis-precise.test:62
select ST_Overlaps(ST_GeomFromText('POLYGON((0 0, 0 5, 5 5, 5 0, 0 0))'), ST_GeomFromText('POLYGON((1 1, 1 4, 4 4, 4 1, 1 1))'));
--#
-- source: t/gis-precise.test:65
select ST_DISTANCE(ST_GeomFromText('polygon((0 0, 1 2, 2 1, 0 0))'), ST_GeomFromText('polygon((2 2, 3 4, 4 3, 2 2))'));
--#
-- source: t/gis-precise.test:66
select ST_DISTANCE(ST_GeomFromText('polygon((0 0, 1 2, 2 1, 0 0))'), ST_GeomFromText('linestring(0 1, 1 0)'));
--#
-- source: t/gis-precise.test:67
select ST_DISTANCE(ST_GeomFromText('polygon((0 0, 3 6, 6 3, 0 0))'), ST_GeomFromText('polygon((2 2, 3 4, 4 3, 2 2))'));
--#
-- source: t/gis-precise.test:68
select ST_DISTANCE(ST_GeomFromText('polygon((0 0, 3 6, 6 3, 0 0),(2 2, 3 4, 4 3, 2 2))'), ST_GeomFromText('point(3 3)'));
--#
-- source: t/gis-precise.test:69
select ST_DISTANCE(ST_GeomFromText('linestring(0 0, 3 6, 6 3, 0 0)'), ST_GeomFromText('polygon((2 2, 3 4, 4 3, 2 2))'));
--#
-- source: t/gis-precise.test:73
select ST_astext(ST_Intersection(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('POLYGON((50 5, 55 10, 0 45, 50 5))')));
--#
-- source: t/gis-precise.test:74
select ST_astext(ST_Intersection(ST_GeomFromText('LINESTRING(0 0, 50 45, 40 50, 0 0)'), ST_GeomFromText('LINESTRING(50 5, 55 10, 0 45, 50 5)')));
--#
-- source: t/gis-precise.test:75
select ST_astext(ST_Intersection(ST_GeomFromText('LINESTRING(0 0, 50 45, 40 50)'), ST_GeomFromText('LINESTRING(50 5, 55 10, 0 45)')));
--#
-- source: t/gis-precise.test:76
select ST_astext(ST_Intersection(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('POINT(20 20)')));
--#
-- source: t/gis-precise.test:77
select ST_astext(ST_Intersection(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('LINESTRING(-10 -10, 200 200)')));
--#
-- source: t/gis-precise.test:78
select ST_astext(ST_Intersection(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('LINESTRING(-10 -10, 200 200, 199 201, -11 -9)')));
--#
-- source: t/gis-precise.test:79
select ST_astext(ST_UNION(ST_GeomFromText('POLYGON((0 0, 50 45, 40 50, 0 0))'), ST_GeomFromText('LINESTRING(-10 -10, 200 200, 199 201, -11 -9)')));
--#
-- source: t/gis-precise.test:81
select ST_astext(ST_intersection(ST_GeomFromText('polygon((0 0, 1 0, 0 1, 0 0))'), ST_GeomFromText('polygon((0 0, 1 1, 0 2, 0 0))')));
--#
-- source: t/gis-precise.test:83
select ST_astext(ST_symdifference(ST_GeomFromText('polygon((0 0, 1 0, 0 1, 0 0))'), ST_GeomFromText('polygon((0 0, 1 1, 0 2, 0 0))')));
--#
-- source: t/gis-precise.test:88
select ST_astext(ST_buffer(ST_geometryfromtext('point(1 1)'), 1));
--#
-- source: t/gis-precise.test:89
create table t1(geom geometrycollection);
--#
-- source: t/gis-precise.test:91
insert into t1 values (ST_GeomFromText('POLYGON((0 0, 10 10, 0 8, 0 0))'));
--#
-- source: t/gis-precise.test:93
insert into t1 values (ST_GeomFromText('POLYGON((1 1, 10 10, 0 8, 1 1))'));
--#
-- source: t/gis-precise.test:94
select ST_astext(geom), ST_area(geom),ST_area(ST_buffer(geom,2)) from t1;
--#
-- source: t/gis-precise.test:95
select ST_NUMPOINTS(ST_EXTERIORRING(ST_buffer(geom,2))) from t1;
--#
-- source: t/gis-precise.test:99
select ST_NUMPOINTS(ST_EXTERIORRING(@buff)) from t1;
--#
-- source: t/gis-precise.test:105
select st_touches(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'));
--#
-- source: t/gis-precise.test:106
select st_touches(ST_GeomFromText('point(1 1)'), ST_GeomFromText('point(1 1)'));
--#
-- source: t/gis-precise.test:107
select st_touches(ST_GeomFromText('polygon((0 0, 2 2, 0 4, 0 0))'), ST_GeomFromText('point(1 1)'));
--#
-- source: t/gis-precise.test:108
select st_touches(ST_GeomFromText('polygon((0 0, 2 2, 0 4, 0 0))'), ST_GeomFromText('point(1 0)'));
--#
-- source: t/gis-precise.test:109
select st_touches(ST_GeomFromText('polygon((0 0, 2 2, 0 4, 0 0))'), ST_GeomFromText('point(1 2)'));
--#
-- source: t/gis-precise.test:110
select st_touches(ST_GeomFromText('polygon((0 0, 2 2, 0 4, 0 0))'), ST_GeomFromText('polygon((1 1.2, 1 0, 2 0, 1 1.2))'));
--#
-- source: t/gis-precise.test:111
select st_touches(ST_GeomFromText('polygon((0 0, 2 2, 0 4, 0 0))'), ST_GeomFromText('polygon((1 1, 1 0, 2 0, 1 1))'));
--#
-- source: t/gis-precise.test:114
SELECT ST_Equals(ST_PolyFromText('POLYGON((67 13, 67 18, 67 18, 59 18, 59 13, 67 13) )'),ST_PolyFromText('POLYGON((67 13, 67 18, 59 19, 59 13, 59 13, 67 13) )')) as result;
--#
-- source: t/gis-precise.test:115
SELECT ST_Equals(ST_PolyFromText('POLYGON((67 13, 67 18, 67 18, 59 18, 59 13, 67 13) )'),ST_PolyFromText('POLYGON((67 13, 67 18, 59 18, 59 13, 59 13, 67 13) )')) as result;
--#
-- source: t/gis-precise.test:116
SELECT ST_Equals(ST_PointFromText('POINT (12 13)'),ST_PointFromText('POINT (12 13)')) as result;
--#
-- source: t/gis-precise.test:119
select mbrcoveredby(ST_GeomFromText("point(2 4)"), ST_GeomFromText("polygon((2 2, 10 2, 10 10, 2 10, 2 2))"));
--#
-- source: t/gis-precise.test:120
select mbrcontains(ST_GeomFromText("polygon((2 2, 10 2, 10 10, 2 10, 2 2))"), ST_GeomFromText("point(2 4)"));
--#
-- source: t/gis-precise.test:121
select mbrcovers(ST_GeomFromText("polygon((2 2, 10 2, 10 10, 2 10, 2 2))"), ST_GeomFromText("point(2 4)"));
--#
-- source: t/gis-precise.test:122
select mbrtouches(ST_GeomFromText("point (2 4)"), ST_GeomFromText("point (2 4)"));
--#
-- source: t/gis-precise.test:123
select mbrtouches(ST_GeomFromText("point(2 4)"), ST_GeomFromText("linestring(2 0, 2 6)"));
--#
-- source: t/gis-precise.test:124
select mbrtouches(ST_GeomFromText("point(2 4)"), ST_GeomFromText("linestring(2 0, 2 4)"));
--#
-- source: t/gis-precise.test:125
select mbrtouches(ST_GeomFromText("point(2 4)"), ST_GeomFromText("polygon((2 2, 6 2, 6 6, 2 6, 2 2))"));
--#
-- source: t/gis-precise.test:126
select mbrtouches(ST_GeomFromText("linestring(1 0, 2 0)"), ST_GeomFromText("polygon((0 0, 3 0, 3 3, 0 3, 0 0))"));
--#
-- source: t/gis-precise.test:127
select mbrtouches(ST_GeomFromText("linestring(3 2, 4 2)"), ST_GeomFromText("polygon((0 0, 3 0, 3 3, 0 3, 0 0))"));
--#
-- source: t/gis-precise.test:128
select mbrwithin(ST_GeomFromText("point(2 4)"), ST_GeomFromText("point(2 4)"));
--#
-- source: t/gis-precise.test:129
select mbrwithin(ST_GeomFromText("point(2 4)"), ST_GeomFromText("linestring(2 0, 2 6)"));
--#
-- source: t/gis-precise.test:130
select mbrwithin(ST_GeomFromText("point(2 4)"), ST_GeomFromText("linestring(2 0, 2 4)"));
--#
-- source: t/gis-precise.test:131
select mbrwithin(ST_GeomFromText("point(2 4)"), ST_GeomFromText("polygon((2 2, 10 2, 10 10, 2 10, 2 2))"));
--#
-- source: t/gis-precise.test:132
select mbrwithin(ST_GeomFromText("linestring(1 0, 2 0)"), ST_GeomFromText("linestring(0 0, 3 0)"));
--#
-- source: t/gis-precise.test:133
select mbrwithin(ST_GeomFromText("linestring(1 0, 2 0)"), ST_GeomFromText("polygon((0 0, 3 0, 3 3, 0 3, 0 0))"));
--#
-- source: t/gis-precise.test:134
select mbrwithin(ST_GeomFromText("linestring(1 1, 2 1)"), ST_GeomFromText("polygon((0 0, 3 0, 3 3, 0 3, 0 0))"));
--#
-- source: t/gis-precise.test:135
select mbrwithin(ST_GeomFromText("linestring(0 1, 3 1)"), ST_GeomFromText("polygon((0 0, 3 0, 3 3, 0 3, 0 0))"));
--#
-- source: t/gis-precise.test:162
SELECT ST_ASTEXT(ST_TOUCHES(@a, ST_GEOMFROMTEXT('point(0 0)'))) t;
--#
-- source: t/gis-precise.test:171
select st_union((cast(linestring(point(6,-68), point(-22,-4)) as binary(13))),
                st_intersection(point(6,8),multipoint(point(3,1),point(-4,-6),point(1,6),point(-3,-5),point(5,4))));
--#
-- source: t/gis-precise.test:178
select ST_astext(ST_geomfromwkb(ST_AsWKB(st_intersection(linestring(point(-59,82),point(32,29)), point(2,-5))))) as result;
--#
-- source: t/gis-precise.test:180
SELECT ST_AsText(ST_Symdifference(ST_GeomFromText('POLYGON((5 0,15 25,25 0,15 5,5 0))'),ST_GeomFromText('POLYGON((5 0,15 25,25 0,15 5,5 0))')));
--#
-- source: t/gis-precise.test:181
SELECT st_equals(ST_GeomFromWKB(ST_AsWKB(Polygon(Linestring(Point(0, 0),Point(1, 0),Point(1, 1),Point(0, 1), Point(0, 0))))),
                                  ST_GeomFromText('POLYGON((0 0, 1 0, 1 1, 0 1, 0 0))'));
--#
-- source: t/gis-precise.test:186
SELECT ST_equals(ST_GeomFromWKB(@plgnwkb), ST_GeomFromText('polygon((0 0, 1 0, 1 1, 0 1, 0 0))'));
--#
-- source: t/gis-precise.test:191
select ST_astext(st_union(
             st_intersection(
                               multipoint(point(-1,-1)),
                               point(1,-1)
                                  ),
              st_difference(
                              multipoint(point(-1,1)),
                              point(-1,-1)
                                 )));
--#
-- source: t/gis-precise.test:202
select ST_astext(st_union(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                       st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:204
select ST_astext(st_intersection(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                              st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:206
select ST_astext(st_difference(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                            st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:208
select ST_astext(st_symdifference(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                               st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:213
select ST_astext(st_intersection(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                              st_difference(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:215
select ST_astext(st_difference(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                            st_difference(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:217
select ST_astext(st_symdifference(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                               st_difference(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:222
select ST_astext(st_union(ST_GeomFromText('multipoint(2 2, 3 3)'), st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:223
select ST_astext(st_intersection(ST_GeomFromText('multipoint(2 2, 3 3)'), st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:224
select ST_astext(st_symdifference(ST_GeomFromText('multipoint(2 2, 3 3)'), st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:225
select ST_astext(st_difference(ST_GeomFromText('multipoint(2 2, 3 3)'), st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)'))));
--#
-- source: t/gis-precise.test:228
select ST_astext(st_difference(ST_GeomFromText('multipoint(2 2, 3 3)'), ST_GeomFromText('multipoint(0 0, 4 4)')));
--#
-- source: t/gis-precise.test:229
select ST_astext(st_difference(ST_GeomFromText('multipoint(2 2, 3 3)'), ST_GeomFromText('multipoint(2 2, 3 3)')));
--#
-- source: t/gis-precise.test:230
select ST_astext(st_symdifference(ST_GeomFromText('multipoint(2 2, 3 3)'), ST_GeomFromText('multipoint(0 0, 4 4)')));
--#
-- source: t/gis-precise.test:231
select ST_astext(st_symdifference(ST_GeomFromText('multipoint(2 2, 3 3)'), ST_GeomFromText('multipoint(2 2, 3 3)')));
--#
-- source: t/gis-precise.test:235
select st_intersects(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                     st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:237
select st_disjoint(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:239
select st_equals(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                 st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:241
select st_contains(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:243
select st_within(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                 st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:245
select st_touches(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                  st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:247
select st_overlaps(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:249
select st_crosses(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                  st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:254
select st_intersects(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                     st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:256
select st_disjoint(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:258
select st_equals(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                 st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:260
select st_contains(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:262
select st_within(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                 st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:264
select st_touches(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                  st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:266
select st_overlaps(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:268
select st_crosses(st_intersection(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                  st_union(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:273
select st_intersects(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                     st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:275
select st_disjoint(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:277
select st_equals(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                 st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:279
select st_contains(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:281
select st_within(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                 st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:283
select st_touches(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                  st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:285
select st_overlaps(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                   st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:287
select st_crosses(st_union(ST_GeomFromText('point(1 1)'), ST_GeomFromText('multipoint(2 2, 3 3)')), 
                  st_intersection(ST_GeomFromText('point(0 0)'), ST_GeomFromText('point(1 1)')));
--#
-- source: t/gis-precise.test:294
select
st_within(
           multipoint(point(4,2),point(-6,-8)),
           polygon(
                      linestring(point(13,0),point(13,0)),
                      linestring(point(2,4), point(2,4))
                         ));
--#
-- source: t/gis-precise.test:306
SELECT ST_AsText(ST_GeomFromText('GeometryCollection()'));
--#
-- source: t/gis-precise.test:307
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(GeometryCollection())'));
--#
-- source: t/gis-precise.test:309
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(,)'));
--#
-- source: t/gis-precise.test:311
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(())'));
--#
-- source: t/gis-precise.test:313
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(point(0 0),)'));
--#
-- source: t/gis-precise.test:315
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(,point(0 0))'));
--#
-- source: t/gis-precise.test:319
SELECT ST_AsText(ST_GeomFromText('GeometryCollection((point(0 0)))'));
--#
-- source: t/gis-precise.test:321
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)))'));
--#
-- source: t/gis-precise.test:323
SELECT ST_AsText(ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)), GeometryCollection(linestring(1 1, 2 2)))'));
--#
-- source: t/gis-precise.test:327
SELECT ST_AsText(st_union(ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)), GeometryCollection(linestring(1 1, 2 2)))'),
                       ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)))')));
--#
-- source: t/gis-precise.test:329
SELECT ST_AsText(st_difference(ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)), GeometryCollection(linestring(1 1, 2 2)))'),
                            ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)))')));
--#
-- source: t/gis-precise.test:333
SELECT ST_AsText(st_intersection(ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)), GeometryCollection(linestring(1 1, 2 2)))'),
                              ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)))')));
--#
-- source: t/gis-precise.test:335
SELECT ST_AsText(st_symdifference(ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1)), GeometryCollection(linestring(1 1, 2 2)))'),
                               ST_GeomFromText('GeometryCollection(GeometryCollection(Point(1 1), Point(2 2)))')));
--#
-- source: t/gis-precise.test:388
select ST_astext(st_difference(ST_GeomFromText('polygon((0 0, 1 0, 0 1, 0 0))'), ST_GeomFromText('polygon((0 0, 0 1, 1 1, 1 0, 0 0))'))) as result;
--#
-- source: t/gis-precise.test:390
select ST_astext(st_symdifference(ST_GeomFromText('polygon((0 0, 1 0, 0 1, 0 0))'), ST_GeomFromText('polygon((0 0, 0 1, 1 1, 1 0, 0 0))'))) as result;
--#
-- source: t/gis-precise.test:393
select ST_astext(ST_symdifference(ST_GeomFromText('polygon((0 0, 1 0, 0 1, 0 0))'), ST_GeomFromText('polygon((0 0, 1 0, 0 0,0 1, 0 0))'))) as result;
--#
-- source: t/gis-precise.test:395
SELECT ST_Equals(ST_GeomFromText('polygon((0 0, 1 0, 0 1, 0 0))'), ST_GeomFromText('polygon((0 0, 1 0, 0 0,0 1, 0 0))')) as result;
--#
-- source: t/gis-precise.test:399
select ST_astext(ST_PolyFromWKB(ST_AsWKB(Polygon(LineString(Point(0, 0), Point(30, 0), Point(30, 30), Point(1, 0), Point(0, 0))))));
--#
-- source: t/gis-precise.test:400
select ST_AsText(ST_PolygonFromText('POLYGON((10 10,20 10,20 20,10 20, 10 10))'));
--#
-- source: t/gis-precise.test:401
select ST_area(ST_PolygonFromText('POLYGON((10 10,20 10,20 20,10 20, 10 10))'));
--#
-- source: t/gis-precise.test:403
select ST_AsText(Polygon(LineString(Point(0, 0), Point(1, 0), Point(1,1), Point(0, 1), Point(0, 0))));
--#
-- source: t/gis-precise.test:405
select ST_AsText(ST_GeometryFromWKB(ST_AsWKB(GeometryCollection(POINT(0, 0),
                                                        MULTIPOINT(point(0, 0), point(1, 1)), LINESTRING(point(0, 0),point(10, 10)),
                                                        MULTILINESTRING(LINESTRING(point(1, 2), point(1, 3))),
                                                        POLYGON(LineString(Point(10, 20), Point(1, 1), Point(2, 2), Point(1, 1),
                                                                           Point(10, 20))), MULTIPOLYGON(Polygon(LineString(Point(0, 0), Point(1, 0),
                                                                                                                            Point(1, 1), Point(0, 0)))))))) as Result;
--#
-- source: t/gis-precise.test:413
select ST_AsText(ST_GeometryFromWKB(ST_AsWKB(GeometryCollection(POINT(0, 0),
                                                      MULTIPOINT(point(0, 0), point(1, 1)), LINESTRING(point(0, 0),point(10, 10)),
                                                      MULTILINESTRING(LINESTRING(point(1, 2), point(1, 3))),
                                                      POLYGON(LineString(Point(10, 20), Point(1, 1), Point(2, 2), Point(10, 20))),
                                                      MULTIPOLYGON(Polygon(LineString(Point(0, 0), Point(1, 0), Point(1, 1),
                                                                                      Point(0, 0)))))))) as Result;
--#
-- source: t/gis-precise.test:420
select st_touches(ST_GeometryFromText('geometrycollection(polygon((0 0, 1 0, 1 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: t/gis-precise.test:421
select st_overlaps(ST_GeometryFromText('geometrycollection(polygon((0 0, 2 0, 2 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 3 0, 3 1, 1 1, 1 0)))'));
--#
-- source: t/gis-precise.test:422
select st_crosses(ST_GeometryFromText('geometrycollection(multipoint(0 0, 1 0, 1 1, 0 1, 0 0))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 2 0, 2 1, 1 1, 1 0)))'));
--#
-- source: t/gis-precise.test:423
select st_astext(st_union(ST_GeometryFromText('geometrycollection(polygon((0 0, 1 0, 1 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 2 0, 2 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:424
select st_astext(st_union(ST_GeometryFromText('geometrycollection(polygon((0 0, 2 0, 2 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 3 0, 3 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:425
select st_astext(st_intersection(ST_GeometryFromText('geometrycollection(polygon((0 0, 1 0, 1 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 2 0, 2 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:426
select st_astext(st_intersection(ST_GeometryFromText('geometrycollection(polygon((0 0, 2 0, 2 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 3 0, 3 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:427
select st_astext(st_difference(ST_GeometryFromText('geometrycollection(polygon((0 0, 1 0, 1 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 2 0, 2 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:428
select st_astext(st_difference(ST_GeometryFromText('geometrycollection(polygon((0 0, 2 0, 2 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 3 0, 3 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:429
select st_astext(st_symdifference(ST_GeometryFromText('geometrycollection(polygon((0 0, 1 0, 1 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 2 0, 2 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:430
select st_astext(st_symdifference(ST_GeometryFromText('geometrycollection(polygon((0 0, 2 0, 2 1, 0 1, 0 0)))'), ST_GeometryFromText('geometrycollection(polygon((1 0, 3 0, 3 1, 1 1, 1 0)))')));
--#
-- source: t/gis-precise.test:432
select ST_astext(Polygon(LineString(Point(0, 0), Point(30, 0), Point(30, 30), Point(1, 0), Point(0, 0))));
--#
-- source: t/gis-precise.test:433
select ST_astext(ST_envelope(ST_PolyFromWKB(ST_AsWKB(Polygon(LineString(Point(0, 0), Point(30, 0), Point(30, 30), Point(1, 0), Point(0, 0)))))));
--#
-- source: t/gis-precise.test:435
select ST_astext(ST_centroid(ST_PolyFromWKB(ST_AsWKB(Polygon(LineString(Point(0, 0), Point(30, 0), Point(30, 30), Point(1, 0), Point(0, 0)))))));
--#
-- source: t/gis-precise.test:437
select ST_astext(ST_convexhull(ST_PolyFromWKB(ST_AsWKB(Polygon(LineString(Point(0, 0), Point(30, 0), Point(30, 30), Point(1, 0), Point(0, 0)))))));
--#
-- source: t/gis-precise.test:440
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: t/gis-precise.test:442
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('linestring(0 0, 1 1, 2 2)')));
--#
-- source: t/gis-precise.test:443
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('multipoint(0 0, 1 1, 2 2)')));
--#
-- source: t/gis-precise.test:444
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('multilinestring((0 0, 1 1, 2 2), (3 3, 4 4, 5 5))')));
--#
-- source: t/gis-precise.test:446
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('polygon((0 0, 1 1, 2 2, 0 0), (3 3, 4 4, 5 5, 3 3))')));
--#
-- source: t/gis-precise.test:448
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('multipolygon(((0 0, 1 1, 2 2, 0 0), (3 3, 4 4, 5 5, 3 3)), ((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:449
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('geometrycollection(polygon((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)), polygon((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:450
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('multipolygon(((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)), ((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:451
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('multipolygon(((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)))')));
--#
-- source: t/gis-precise.test:452
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('polygon((0 0, 1 0, 1 1, 0 1, 0 0))')));
--#
-- source: t/gis-precise.test:453
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('multipoint(0 0, 3 0, 3 3, 0 3, 0 0, 1 1, 2 1, 2 2, 1 2, 1 1)')));
--#
-- source: t/gis-precise.test:456
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('GEOMETRYCOLLECTION(POINT(10 10),MULTIPOINT(0 0,10 10))')));
--#
-- source: t/gis-precise.test:457
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('linestring(0 0, 1 1, 2 2)')));
--#
-- source: t/gis-precise.test:458
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('multipoint(0 0, 1 1, 2 2)')));
--#
-- source: t/gis-precise.test:459
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('multilinestring((0 0, 1 1, 2 2), (3 3, 4 4, 5 5))')));
--#
-- source: t/gis-precise.test:461
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('polygon((0 0, 1 1, 2 2, 0 0), (3 3, 4 4, 5 5, 3 3))')));
--#
-- source: t/gis-precise.test:463
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('multipolygon(((0 0, 1 1, 2 2, 0 0), (3 3, 4 4, 5 5, 3 3)), ((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:464
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('geometrycollection(polygon((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)), polygon((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:465
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('multipolygon(((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)), ((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:466
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('multipolygon(((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)))')));
--#
-- source: t/gis-precise.test:467
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('polygon((0 0, 1 0, 1 1, 0 1, 0 0))')));
--#
-- source: t/gis-precise.test:468
SELECT ST_AsText(ST_Convexhull(ST_GeomFromText('multipoint(0 0, 3 0, 3 3, 0 3, 0 0, 1 1, 2 1, 2 2, 1 2, 1 1)')));
--#
-- source: t/gis-precise.test:473
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(MULTIPOINT(0 0,10 10))')));
--#
-- source: t/gis-precise.test:474
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:478
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('GEOMETRYCOLLECTION()')));
--#
-- source: t/gis-precise.test:479
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('GEOMETRYCOLLECTION()')));
--#
-- source: t/gis-precise.test:480
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION()')));
--#
-- source: t/gis-precise.test:481
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION()'),ST_GeomFromText('GEOMETRYCOLLECTION()'));
--#
-- source: t/gis-precise.test:482
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION()'),ST_GeomFromText('POINT(10 10)'));
--#
-- source: t/gis-precise.test:483
SELECT ST_Distance(ST_GeomFromText('POINT(10 10)'),ST_GeomFromText('GEOMETRYCOLLECTION()'));
--#
-- source: t/gis-precise.test:486
Select ST_Area(ST_PolygonFromText('POLYGON((0 0, 30 30, 30 0, 0 5, 0 0, 30 5, 30 0, 0 10, 0 0, 30 10, 30 0, 0 0))')) as Result;
--#
-- source: t/gis-precise.test:487
Select ST_Area(ST_PolygonFromText('POLYGON((1 1, 10 1, 1 0, 10 0, 1 -1, 10 -1, 7 2, 7 -2, 4 2, 4 -2, 1 1))')) as Result;
--#
-- source: t/gis-precise.test:489
Select ST_AsText(ST_Centroid(ST_PolyFromText('POLYGON((1 1, 10 1, 10 20, 1 20, 1 1), (-1 -1, -10 -1, -10 -15, -1 -15, -1 -1))'))) as Result;
--#
-- source: t/gis-precise.test:492
Select ST_AsText(ST_Centroid(ST_MultiPolygonFromText('MULTIPOLYGON(((1 1, 10 1, 10 20, 1 20, 1 1),(-1 -1, -10 -1, -10 -15, -1 -15, -1 -1)))'))) as Result;
--#
-- source: t/gis-precise.test:494
Select ST_AsText(ST_Centroid(ST_PolyFromText('POLYGON((1 1, 10 1, 10 20, 1 20, 1 1), (5 5))'))) as Result;
--#
-- source: t/gis-precise.test:497
Select ST_AsText(ST_Centroid(ST_PolyFromText('POLYGON((1 1, 10 1, 10 20, 1 20, 1 1), (1 1))'))) as Result;
--#
-- source: t/gis-precise.test:499
Select ST_AsText(ST_Centroid(ST_PolyFromText('POLYGON((1 1, 10 1, 10 20, 1 20, 1 1), (5 5, 6 5, 6 6, 5 6, 5 5))'))) as Result;
--#
-- source: t/gis-precise.test:502
Select ST_AsText(ST_Centroid(ST_PolyFromText('POLYGON((1 0, 2 0, 3 0, 4 0, 5 0, 1 0))'))) as Result;
--#
-- source: t/gis-precise.test:505
Select ST_AsText(ST_Centroid(ST_PolyFromText('POLYGON((1 0, 2 0, 3 0, 4 0, 5 0, 1 0), (2 0, 3 0, 2 0))'))) as Result;
--#
-- source: t/gis-precise.test:508
Select ST_AsText(ST_Centroid(ST_MultiPolygonFromText('MULTIPOLYGON(((1 1, 2 1, 2 3, 1 3, 1 1),(1 1, 2 1, 2 3, 1 3, 1 1)),((1 1, 2 1, 2 3, 1 3, 1 1)))'))) as Result;
--#
-- source: t/gis-precise.test:509
Select ST_AsText(ST_Centroid(ST_MultiPolygonFromText('MULTIPOLYGON(((1 1, 2 1, 2 3, 1 3, 1 1),(1 1, 2 1, 2 3, 1 3, 1 1)),((20 20, 30 20, 30 40, 20 40, 20 20)))'))) as Result;
--#
-- source: t/gis-precise.test:513
select ST_astext(ST_MPointFromWKB(ST_AsWKB(MultiPoint(Point('0', '0'),Point('-0', '0'), Point('0', '-0'))))) as result;
--#
-- source: t/gis-precise.test:514
select ST_Astext(ST_Envelope(ST_MPointFromWKB(ST_AsWKB(MultiPoint(Point('0', '0'),Point('-0', '0'), Point('0', '-0')))))) as result;
--#
-- source: t/gis-precise.test:515
select ST_astext(ST_MPointFromWKB(ST_AsWKB(MultiPoint(Point('0', '-0'),Point('-0', '0'), Point('0', '0'))))) as result;
--#
-- source: t/gis-precise.test:516
select ST_Astext(ST_Envelope(ST_MPointFromWKB(ST_AsWKB(MultiPoint(Point('0', '-0'),Point('-0', '0'), Point('0', '0')))))) as result;
--#
-- source: t/gis-precise.test:524
Select ST_AsText(ST_ConvexHull(ST_GeomFromText('MULTIPOINT(5 0,25 0,15 10,15 25)')));
--#
-- source: t/gis-precise.test:526
Select ST_AsText(ST_ConvexHull(ST_GeomFromText('POLYGON((5 0,15 25,25 0,15 5,5 0))')));
--#
-- source: t/gis-precise.test:528
Select ST_AsText(ST_ConvexHull(ST_GeomFromText('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((4 4,4 6,6 6,6 4,4 4)))')));
--#
-- source: t/gis-precise.test:530
SELECT ST_AsText(ST_convexhull(ST_GeomFromText('MULTIPOINT(5 -3,0 2,5 7,10 2,10 0,10 -2)')));
--#
-- source: t/gis-precise.test:532
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('MULTIPOINT(5 0,0 5,5 10,10 5,10 -5)')));
--#
-- source: t/gis-precise.test:534
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('MULTIPOINT(2 -5,2 5,8 5,8 2,8 0)')));
--#
-- source: t/gis-precise.test:536
SELECT ST_AsText(st_ConvexHull(ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: t/gis-precise.test:538
SELECT ST_AsText(st_ConvexHull(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0,0 0),LINESTRING(0 0,10 0,10 -10,0 -10,0 0))')));
--#
-- source: t/gis-precise.test:540
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('MULTILINESTRING((4 7,1 0,1 7),(4 9,8 6,9 4))')));
--#
-- source: t/gis-precise.test:542
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('POLYGON((5 2,5 5,2 8,5 2))')));
--#
-- source: t/gis-precise.test:543
SELECT ST_AsText(st_Convexhull(ST_GeomFromText('multipoint(0 0, 3 0, 3 3, 0 3, 0 0, 1 1, 2 1, 2 2, 1 2, 1 1)')));
--#
-- source: t/gis-precise.test:544
SELECT ST_AsText(st_Convexhull(ST_GeomFromText('multipolygon(((0 0, 3 0, 3 3, 0 3, 0 0), (1 1, 2 1, 2 2, 1 2, 1 1)), ((0 0, 1 0, 1 1, 0 1, 0 0)))')));
--#
-- source: t/gis-precise.test:549
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0),LINESTRING(0 0,10 0,10 -10,0 -10))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:550
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('MULTILINESTRING((0 0,0 10,10 10,10 0),(0 0,10 0,10 -10,0 -10))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:552
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,10 0,10 10,0 10),LINESTRING(0 0,10 0,10 -10,0 -10))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:553
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('MULTILINESTRING((0 0,10 0,10 10,0 10),(0 0,10 0,10 -10,0 -10))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:555
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:556
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((0 0,10 0,10 -10,0 -10,0 0)))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:557
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10,10 0,0 0),LINESTRING(0 0,10 0,10 -10,0 -10,0 0))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:558
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('MULTILINESTRING((0 0,0 10,10 10,10 0,0 0),(0 0,10 0,10 -10,0 -10,0 0))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:560
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(multipoint(0 0, 1 1, 2 2), LINESTRING(5 5, 10 10), point(-1 -1),POLYGON((0 0,0 10,10 10,10 0,0 0)),point(3 8), LINESTRING(0 1, 1 0, 2 2), MULTILINESTRING((3 3, 0 3, -3 0), (0 8, 0 0, 8 0)), point( 8 3), POLYGON((0 0,10 0,10 -10,0 -10,0 0)), MULTILINESTRING((4 4, 8 8, 8 4), (0 3, 3 0, 0 -3)), point(9 9), multipoint(10 10, 20 20))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:561
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 1, 1 0, 2 2), point(3 8), point( 8 3), MULTILINESTRING((3 3, 0 3, -3 0), (0 8, 0 0, 8 0)), LINESTRING(5 5, 10 10), multipoint(0 0, 1 1, 2 2), point(-1 -1), MULTILINESTRING((4 4, 8 8, 8 4), (0 3, 3 0, 0 -3)), point(9 9), multipoint(10 10, 20 20))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:562
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(point(3 8), point( 8 3), multipoint(0 0, 1 1, 2 2), point(-1 -1), point(9 9), multipoint(10 10, 20 20))'))) as ST_centroid;
--#
-- source: t/gis-precise.test:564
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,-10 10,-10 0,0 0)),POLYGON((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:565
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,0 -10,10 -10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:566
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)),POLYGON((0 0,10 0,10 -10,0 -10,0 0)))')));
--#
-- source: t/gis-precise.test:572
select (ST_aswkb(cast(st_union(multipoint(
                                       point(8,6), point(1,-17679),
                                       point(-9,-9)),
                            linestring(point(91,12), point(-77,49),
                                       point(53,-81)))as binary(40))))
in  ('1','2');
--#
-- source: t/gis-precise.test:583
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GeomFromText('LINESTRING(5 0,10 0)'));
--#
-- source: t/gis-precise.test:584
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION())'),ST_GeomFromText('multipoint(5 0,10 0)'));
--#
-- source: t/gis-precise.test:585
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20))'),ST_GeomFromText('LINESTRING(5 0,10 0)'));
--#
-- source: t/gis-precise.test:587
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GeomFromText('GEOMETRYCOLLECTION()'));
--#
-- source: t/gis-precise.test:588
SELECT ST_Distance(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,10 10,20 20),GEOMETRYCOLLECTION(point(2 4), GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION()))))'),ST_GeomFromText('GEOMETRYCOLLECTION(multipoint(5 0,10 0), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION()))'));
--#
-- source: t/gis-precise.test:591
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION())')));
--#
-- source: t/gis-precise.test:592
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')));
--#
-- source: t/gis-precise.test:593
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10,10 10),GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), point(4 4), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')));
--#
-- source: t/gis-precise.test:595
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION(), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))')));
--#
-- source: t/gis-precise.test:597
SELECT ST_intersects(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GeomFromText('GEOMETRYCOLLECTION()'));
--#
-- source: t/gis-precise.test:598
SELECT ST_disjoint(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GeomFromText('GEOMETRYCOLLECTION()'));
--#
-- source: t/gis-precise.test:604
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POINT(-0 0)')));
--#
-- source: t/gis-precise.test:606
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POINT(0 -0)')));
--#
-- source: t/gis-precise.test:608
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('POINT(0 -0)')));
--#
-- source: t/gis-precise.test:610
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('POINT(-0 0)')));
--#
-- source: t/gis-precise.test:612
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('POINT(0 -0)'))) =ST_AsText(ST_ConvexHull(ST_GeomFromText('POINT(-0 0)'))) ;
--#
-- source: t/gis-precise.test:618
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POLYGON((0 0))')));
--#
-- source: t/gis-precise.test:620
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POLYGON((0 0,5 5))')));
--#
-- source: t/gis-precise.test:621
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POLYGON((0 0,5 5,10 10, 0 0))')));
--#
-- source: t/gis-precise.test:623
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('MULTIPOLYGON(((0 0,5 5)),((1 1,1 1,1 1,1 1)))')));
--#
-- source: t/gis-precise.test:628
Select st_astext(st_centroid(ST_GeomFromText('geometrycollection(polygon((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:629
Select st_astext(st_centroid(ST_GeomFromText('geometrycollection(geometrycollection(),polygon((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:630
Select st_astext(st_convexhull(ST_GeomFromText('geometrycollection(polygon((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:631
Select st_astext(st_convexhull(ST_GeomFromText('geometrycollection(geometrycollection(),polygon((0 0,0 10,10 10,10 0,0 0)))')));
--#
-- source: t/gis-precise.test:632
select st_distance(ST_GeomFromText('geometrycollection(geometrycollection(),polygon((0 0,0 10,10 10,10 0,0 0)))'),ST_GeomFromText('linestring(0 0,10 10)'));
--#
-- source: t/gis-precise.test:633
select st_distance(ST_GeomFromText('geometrycollection(geometrycollection(),polygon((0 0,0 10,10 10,10 0,0 0)))'),ST_GeomFromText('point(100 100)'));
--#
-- source: t/gis-precise.test:634
Select st_distance(ST_GeomFromText('geometrycollection(polygon((0 0,0 10,10 10,10 0,0 0)))'),ST_GeomFromText('point(100 100)'));
--#
-- source: t/gis-precise.test:635
Select st_distance(ST_GeomFromText('geometrycollection(polygon((0 0,0 10,10 10,10 0,0 0)))'),ST_GeomFromText('linestring(0 0,10 10)'));
--#
-- source: t/gis-precise.test:641
SELECT ST_AsText(ST_ConvexHull(ST_GeomFromText('GeometryCollection(POLYGON((0 0)))')));
--#
-- source: t/gis-precise.test:643
SELECT ST_AsText(ST_Centroid(ST_GeomFromText('GeometryCollection(POLYGON((0 0)))')));
--#
-- source: t/gis-precise.test:645
SELECT ST_DISTANCE(ST_GeomFromText('POLYGON((0 0, 1 1))'), ST_GeomFromText('POLYGON((1 0, 0 1))'));
--#
-- source: t/gis-precise.test:647
select st_astext(st_makeenvelope(st_geomfromtext('point(0 0)'), st_geomfromtext('point(2 2)')));
--#
-- source: t/gis-precise.test:648
select st_astext(st_makeenvelope(st_geomfromtext('point(0 0)'), st_geomfromtext('point(-22 -11)')));
--#
-- source: t/gis-precise.test:650
select st_distance_sphere(st_geomfromtext('point(-120 45)'), st_geomfromtext('point(30.24 68.37)'));
--#
-- source: t/gis-precise.test:655
SELECT 1, MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'),ST_GEOMFROMTEXT('MULTIPOINT(5 10,5 15)'));
--#
-- source: t/gis-precise.test:656
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(5 0,5 10),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('LINESTRING(5 0,5 10)'));
--#
-- source: t/gis-precise.test:657
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOINT(5 0,5 10),GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'));
--#
-- source: t/gis-precise.test:658
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'),ST_GEOMFROMTEXT('MULTIPOINT(5 1,5 11)'));
--#
-- source: t/gis-precise.test:660
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'),ST_GEOMFROMTEXT('MULTIPOINT(5 11,5 15)'));
--#
-- source: t/gis-precise.test:662
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(3 0,15 0)'));
--#
-- source: t/gis-precise.test:663
SELECT 1, MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(3 0,5 0)'));
--#
-- source: t/gis-precise.test:664
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(3 0,4 0)'));
--#
-- source: t/gis-precise.test:666
SELECT 1, MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'),ST_GEOMFROMTEXT('MULTIPOINT(5 3,15 3)'));
--#
-- source: t/gis-precise.test:667
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,5 10)'),ST_GEOMFROMTEXT('MULTIPOINT(0 3,15 3)'));
--#
-- source: t/gis-precise.test:668
SELECT 1, MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(6 0,6 10)'));
--#
-- source: t/gis-precise.test:669
SELECT MBRTOUCHES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 0)'),ST_GEOMFROMTEXT('MULTIPOINT(6 -5,6 10)'));
--#
-- source: t/gis-precise.test:686
select ST_Length(ST_MLineFromWKB(0x0000000005000000020000000002000000035FB317E5EF3AB327E3A4B378469B67320000000000000000C0240000000000003FF05FD8ADAB9F560000000000000000000000000200000003000000000000000000000000000000000000000000000000BFF08B439581062540240000000000004341C37937E08000)) as length;
--#
-- source: t/gis-precise.test:696
select st_distance(linestring(point(26,87),point(13,95)),
                   geometrycollection(point(4.297374e+307,8.433875e+307))) as dist;
--#
-- source: t/gis-precise.test:699
select st_distance(linestring(point(26,87),point(13,95)),
                   geometrycollection(point(4.297374e+307,8.433875e+307), point(1e308, 1e308))) as dist;
--#
-- source: t/gis-precise.test:706
create table t1(a int)engine=innodb;
--#
-- source: t/gis-precise.test:707
delete from t1 where
st_touches(
  linestring(point(4294967224,4294967212),
  point(-4398046511107,-4611686018427387904),
  point(4294967226,4294967293),
  point(4294967273,47)
),
multilinestring(linestring(point(1,2),point(1,2)),
  linestring(point(1,2),point(4294967270,4294967270))
)
);
--#
-- source: t/gis-precise.test:723
select ST_GeomFromText("POLYGON((0 0, 0 10, 10 10, 10 0, 0 0))") into @a;
--#
-- source: t/gis-precise.test:724
select ST_GeomFromText('linestring(-2 -2, 12 7)') into @l;
--#
-- source: t/gis-precise.test:725
select st_intersects(@a, @l);
--#
-- source: t/gis-precise.test:727
select ST_GeomFromText('linestring(5 5, 15 4)') into @l;
--#
-- source: t/gis-precise.test:730
select ST_GeomFromText('linestring(7 6, 15 4)') into @l;
--#
-- source: t/gis-precise.test:733
select ST_GeomFromText('linestring(6 2, 12 1)') into @l;
--#
-- source: t/gis-precise.test:740
drop table if exists tbl_polygon;
--#
-- source: t/gis-precise.test:741
create table tbl_polygon(id varchar(32), geom POLYGON);
--#
-- source: t/gis-precise.test:742
insert into tbl_polygon (id, geom) values
('POLY1',ST_GeomFromText('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: t/gis-precise.test:744
insert into tbl_polygon (id, geom) values
('POLY2',ST_GeomFromText('POLYGON((0 0,0 -10,10 -10,10 0,0 0))'));
--#
-- source: t/gis-precise.test:747
select 100, st_area(t.geom) from tbl_polygon t
where t.id like 'POLY%';
--#
-- source: t/gis-precise.test:750
select 1, ST_touches(t.geom, p.geom)
from tbl_polygon t, tbl_polygon p
where t.id = 'POLY1' and p.id = 'POLY2';
--#
-- source: t/gis-precise.test:754
select 1, st_intersects(t.geom, p.geom)
from tbl_polygon t, tbl_polygon p
where t.id = 'POLY1' and p.id = 'POLY2';
--#
-- source: t/gis-precise.test:758
select 0, st_overlaps(t.geom, p.geom)
from tbl_polygon t, tbl_polygon p
where t.id = 'POLY1' and p.id = 'POLY2';
--#
-- source: t/gis-precise.test:763
select 1, st_touches(t.geom, p.geom)
from tbl_polygon t, tbl_polygon p
where t.id = 'POLY1' and p.id = 'POLY2';
--#
-- source: t/gis-precise.test:781
SELECT
ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((-7 -2,-9 3,-2 -8),(3 7,5 6,-7 -9,7 -1,-2 -8,2 9,4 6,-5 -5)),
                                               MULTILINESTRING((2 -2,2 -3,2 -1,-10 7,1 -2,-2 0,-9 -2,10 5,-7 -8,-9 -1,1 -1,-2 3,5 -9,-8 -9,-10 -9)),
                                               MULTIPOINT(-7 -5,6 9,7 4))'));
--#
-- source: t/gis-precise.test:790
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'));
--#
-- source: t/gis-precise.test:792
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4))'));
--#
-- source: t/gis-precise.test:794
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)))'));
--#
-- source: t/gis-precise.test:796
SELECT ST_ISVALID(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,0 0)),((14 14,14 16,16 16,16 14,14 14)))'));
--#
-- source: t/gis-precise.test:802
SELECT st_astext(ST_VALIDATE(ST_GEOMFROMTEXT('POINT(0 0)')));
--#
-- source: t/gis-precise.test:803
SELECT st_astext(ST_VALIDATE(ST_GEOMFROMTEXT('LINESTRING(0 0,10 10)')));
--#
-- source: t/gis-precise.test:804
SELECT st_astext(ST_VALIDATE(ST_GEOMFROMTEXT('POLYGON((0 0, 10 0, 10 10, 0 10, 0 0))')));
--#
-- source: t/gis-precise.test:810
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0, 0 0))'));
--#
-- source: t/gis-precise.test:811
SELECT ST_ISVALID(ST_GEOMFROMTEXT('LINESTRING(0 0,0 10)'));
--#
-- source: t/gis-precise.test:812
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: t/gis-precise.test:814
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0)))'));
--#
-- source: t/gis-precise.test:815
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0,0 10))'));
--#
-- source: t/gis-precise.test:816
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: t/gis-precise.test:818
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0, 0 0))))'));
--#
-- source: t/gis-precise.test:819
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(LINESTRING(0 0,0 10)))'));
--#
-- source: t/gis-precise.test:820
SELECT ST_ISVALID(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(0 0)))'));
--#
-- source: t/gis-precise.test:827
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)', 4236),
                                 ST_GEOMFROMTEXT('POINT(0 0)', 0)));
--#
-- source: t/gis-precise.test:830
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)', 4145),
                                 ST_GEOMFROMTEXT('POINT(0 0)', 0)));
--#
-- source: t/gis-precise.test:833
SELECT ST_ASTEXT(ST_MAKEENVELOPE(ST_GEOMFROMTEXT('POINT(0 1)', 0),
                                 ST_GEOMFROMTEXT('POINT(0 0)', 2000)));
--#
-- source: t/gis-precise.test:839
SELECT
ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:842
SELECT
ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:845
SELECT
ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:848
SELECT
ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:853
SELECT
ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:856
SELECT
ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:859
SELECT
ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:862
SELECT
ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:865
SELECT
ST_ASTEXT(ST_DIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:868
SELECT
ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:871
SELECT
ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:874
SELECT
ST_ASTEXT(ST_SYMDIFFERENCE(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(1 1), GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())))'))) as geom;
--#
-- source: t/gis-precise.test:881
SELECT ST_AsText(ST_Union(ST_GeomFromText('MULTIPOINT(0 0,100 100)'),
                       ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'))) as result;
--#
-- source: t/gis-precise.test:883
SELECT ST_AsText(ST_Difference(ST_GeomFromText('MULTIPOLYGON(((4 4,4 6,6 6,6 4, 4 4)),((0 0,0 10,10 10,10 0, 0 0)))'),
                            ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'))) as result;
--#
-- source: t/gis-precise.test:885
SELECT ST_AsText(ST_Difference(ST_GeomFromText('MULTILinestring((4 4,4 6,6 6,6 4),(0 0,0 10,10 10,10 0))'),
                            ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(GEOMETRYCOLLECTION()))'))) as result;
--#
-- source: t/gis-precise.test:888
SELECT ST_AsText(ST_Union(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(MULTIPOINT(0 0,100 100), MULTIPOINT(1 1, 2 2)))'),
                       ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'))) as result;
--#
-- source: t/gis-precise.test:890
SELECT ST_AsText(ST_Union(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(linestring(0 0,100 100), MULTIPOINT(1 1, 2 2)))'),
                       ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'))) as result;
--#
-- source: t/gis-precise.test:892
SELECT ST_AsText(ST_Union(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(polygon((0 0,10 0, 10 10, 0 10, 0 0)), MULTIPOINT(1 1, 2 2)))'),
                       ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'))) as result;
--#
-- source: t/gis-precise.test:894
SELECT ST_AsText(ST_Union(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(MULTIPOINT(0 0,100 100), linestring(1 1, 2 2)))'),
                       ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'))) as result;
--#
-- source: t/gis-precise.test:896
SELECT ST_AsText(ST_Union(ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(polygon((0 0,10 0, 10 10, 0 10, 0 0)), polygon((0 0, 1 0, 1 1, 0 1, 0 0))))'),
                       ST_GeomFromText('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(),GEOMETRYCOLLECTION())'))) as result;
--#
-- source: t/gis-precise.test:914
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),
                  ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: t/gis-precise.test:916
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),
                  ST_GEOMFROMTEXT('POINT(1 1)'));
--#
-- source: t/gis-precise.test:918
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(1 0)'),
                  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: t/gis-precise.test:920
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POINT(0 0)'),
                  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: t/gis-precise.test:922
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLlECTION(POINT(0 0))'),
                  ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: t/gis-precise.test:924
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLlECTION(POINT(0 0))'),
                  ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(0 0))'));
--#
-- source: t/gis-precise.test:930
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 5,10 10)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: t/gis-precise.test:931
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(0 0,5 0,3 3)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: t/gis-precise.test:937
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 10)'),ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5, 0 0))'));
--#
-- source: t/gis-precise.test:938
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 5 0,10 10)'),ST_GEOMFROMTEXT('POLYGON((0 0,5 0,5 5,0 5, 0 0))'));
--#
-- source: t/gis-precise.test:939
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(5 0,10 10,20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: t/gis-precise.test:940
SELECT ST_CROSSES(ST_GEOMFROMTEXT('MULTIPOINT(2 2, 5 0,10 10,20 20)'),ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'));
--#
-- source: t/gis-precise.test:946
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(3 3,13 13)'));
--#
-- source: t/gis-precise.test:947
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((5 0,0 5,10 5,5 0)),((5 0,0 -5,10 -5,5 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(5 0)'));
--#
-- source: t/gis-precise.test:948
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('POLYGON((0 0,0 5,5 5,5 0,0 0))'), ST_GEOMFROMTEXT('MULTIPOINT(5 2,15 14)'));
--#
-- source: t/gis-precise.test:953
SELECT ST_ASTEXT(ST_INTERSECTION(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'), 
                                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((4 4,4 6,6 6,6 4,4 4)),
                                                                     POLYGON((5 5,5 7,7 7,7 5,5 5)))'))) as result;
--#
-- source: t/gis-precise.test:984
SELECT ST_ASTEXT(ST_UNION(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(5 9,-1 10,-2 -6,2 9,2 0,3 6,-3 3,9 -2,-3 -10,-7 -4,1 4)')),
                       ST_UNION(ST_GEOMFROMTEXT('MULTILINESTRING((6 -8,10 -8,3 0,-6 1,0 8,-1 8,-3 -3,6 -6,0 6,1 -6,-1 7,8 3),(-9 -10,-4 0,0 1,-9 1,6 9,-8 7,-2 -6,2 10,-1 -5,3 -5,-1 -10))'), 
                                ST_GEOMFROMTEXT('MULTILINESTRING((8 7,2 6,-6 -8,-2 10,4 1,9 7,5 9,4 1,8 2,-2 10,8 -5))')))) as result;
--#
-- source: t/gis-precise.test:995
SELECT ST_CONTAINS(ST_UNION(ST_INTERSECTION(ST_GEOMFROMTEXT('POINT(-3 3)'),
                                            ST_GEOMFROMTEXT('POLYGON((8 3,-2 9,-10 2,-10 -9,7 -1,4 1,7 6,5 -10,5 3,2 1,-10 0, 8 3))')), 
                            ST_CONVEXHULL(ST_GEOMFROMTEXT('MULTIPOINT(8 -8,-7 5)'))), 
                   ST_UNION(ST_GEOMFROMTEXT('POINT(4 1)'), 
                            ST_GEOMFROMTEXT('MULTIPOINT(-10 -10,5 -2,-6 -7,1 5,-3 0)'))) as result;
--#
-- source: t/gis-precise.test:1011
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'),
                          ST_GEOMFROMTEXT('POINT(180 0)')) as result;
--#
-- source: t/gis-precise.test:1013
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('POINT(0 0)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(180 0)')) as result;
--#
-- source: t/gis-precise.test:1015
SELECT ST_DISTANCE_SPHERE(ST_GEOMFROMTEXT('MULTIPOINT(0 0)'),
                          ST_GEOMFROMTEXT('MULTIPOINT(180 0)')) as result;
--#
-- source: t/gis-precise.test:1037
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', -1));
--#
-- source: t/gis-precise.test:1039
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 1));
--#
-- source: t/gis-precise.test:1041
SELECT ST_ISVALID(ST_GEOMFROMTEXT('POINT(0 0)', 1000));
--#
-- source: t/gis-precise.test:1049
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: t/gis-precise.test:1051
SELECT ST_ISVALID(ST_GEOMFROMTEXT(@star_all_points,-1));
--#
-- source: t/gis-precise.test:1059
SELECT ST_VALIDATE(ST_GEOMFROMTEXT(@star_center,-1024));
--#
-- source: t/gis-precise.test:1061
SELECT ST_VALIDATE(ST_GEOMFROMTEXT(@star_all_points,-1));
--#
-- source: t/gis-precise.test:1066
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,10 0)'),
                  ST_GEOMFROMTEXT('MULTIPOINT(10 0)')) as result;
--#
-- source: t/gis-precise.test:1068
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('LINESTRING(0 0,5 0,10 0)'),
                  ST_GEOMFROMTEXT('MULTIPOINT(0 0,10 0)')) as result;
--#
-- source: t/gis-precise.test:1075
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOINT(0 0)'));
--#
-- source: t/gis-precise.test:1076
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 10)'));
--#
-- source: t/gis-precise.test:1077
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),ST_GEOMFROMTEXT('MULTIPOINT(0 0,0 10,10 10)'));
--#
-- source: t/gis-precise.test:1083
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)),POLYGON((0 0,0 -5,-5 -5,-5 0,0 0)))'),ST_GEOMFROMTEXT('MULTIPOINT(4 2,-4 -2)')) as result;
--#
-- source: t/gis-precise.test:1085
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,0 10,10 10, 5 0)),POLYGON((5 0,0 -10,10 -10, 5 0)))'),ST_GEOMFROMTEXT('MULTIPOINT(5 2,5 -2)')) as result;
--#
-- source: t/gis-precise.test:1086
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0, 8 0, 8 8, 0 8,0 0)),POLYGON((0 0,-8 0,-8 -8, 0 -8, 0 0)))'),
                   ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOlygon(((2 2,4 2, 4 4, 2 4, 2 2)), ((-2 -2, -4 -2, -4 -4, -2 -4, -2 -2))), MULTIPOINT(4 4, -4 -4))')) as result;
--#
-- source: t/gis-precise.test:1093
SELECT ST_EQUALS(ST_GEOMFROMTEXT('MULTIPOINT(2 2,3 3)'),ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(2 2),POINT(3 3))')) as result;
--#
-- source: t/gis-precise.test:1094
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTIPOlygon(((2 2,4 2, 4 4, 2 4, 2 2)), ((-2 -2, -4 -2, -4 -4, -2 -4, -2 -2))), MULTIPOINT(4 4, -4 -4))'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POlygon((2 2,4 2, 4 4, 2 4, 2 2)), POLYGON((-2 -2, -4 -2, -4 -4, -2 -4, -2 -2)), POINT(4 4), POINT(-4 -4))')) as result;
--#
-- source: t/gis-precise.test:1101
select ST_Intersects(ST_GeomFromText('LINESTRING(15 10,10 0)'),ST_GeomFromText('POINT(15 10)')) as result;
--#
-- source: t/gis-precise.test:1103
select ST_Touches(ST_GeomFromText('LINESTRING(15 5,15 25)'),ST_GeomFromText('LINESTRING(15 5,15 25)')) as result;
--#
-- source: t/gis-precise.test:1104
select ST_Touches(ST_GeomFromText('POLYGON((0 0,5 0,5 5,0 5,0 0),(1 1,3 1,3 3,1 3,1 1))'),ST_GeomFromText('LINESTRING(3 3,10 10)')) as result;
--#
-- source: t/gis-precise.test:1106
select ST_Contains(ST_GeomFromText('POLYGON((0 0,5 0,5 5,0 5,0 0))'),ST_GeomFromText('LINESTRING(1 2,5 5)')) as result;
--#
-- source: t/gis-precise.test:1108
select ST_Crosses(ST_GeomFromText('MULTIPOINT(0 0,3 3)'),ST_GeomFromText('LINESTRING(1 1,10 10)')) as result;
--#
-- source: t/gis-precise.test:1109
select ST_Crosses(ST_GeomFromText('MULTIPOINT(1 0,15 0,10 10)'),ST_GeomFromText('MULTILINESTRING((15 0,20 0,20 20),(10 10,20 20,15 0))')) as result;
--#
-- source: t/gis-precise.test:1110
select ST_Crosses(ST_GeomFromText('MULTIPOINT(1 0,15 0,10 10)'),ST_GeomFromText('LINESTRING(15 0,20 0,10 10,20 20)')) as result;
--#
-- source: t/gis-precise.test:1112
select ST_Crosses(ST_GeomFromText('MULTIPOINT(1 0,15 0,10 10)'),ST_GeomFromText('MULTILINESTRING((15 0,20 0,20 20,15 0))')) as result;
--#
-- source: t/gis-precise.test:1119
SELECT ST_ASTEXT(ST_INTERSECTION(
     ST_GEOMFROMTEXT(
          'MULTIPOLYGON(((3 2,7 5,0 0,-9.9 9,10.0002 1,2.232432 2,4 -0.7654,3 2)))'),
     ST_GEOMFROMWKB(ST_AsWKB(
          MULTILINESTRING(
               LINESTRING(POINT(7,0)),LINESTRING(POINT(4,6),POINT(7,5),POINT(5,2),POINT(6,9),POINT(1,8.4),POINT(4,6),POINT(6,9),POINT(0,5),POINT(9,8),POINT(-3.6,+.5)),
               LINESTRING(POINT(+.9,5)),
               LINESTRING(POINT(2,5),POINT(7,1),POINT(2,5),POINT(2.8,6),POINT(1,3),POINT(3,9),POINT(9,7),POINT(6.1,4),POINT(2,7),POINT(8,6),POINT(0,0),POINT(1,9),POINT(4,6.5)),
               LINESTRING(POINT(-.5,6)))))));
--#
-- source: t/gis-precise.test:1133
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1134
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1135
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1136
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1137
SELECT ST_WITHIN(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1138
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1139
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1140
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1142
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1144
SELECT ST_DISJOINT(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1146
SELECT ST_INTERSECTS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1148
SELECT ST_EQUALS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1150
SELECT ST_WITHIN(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1152
SELECT ST_TOUCHES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1154
SELECT ST_CROSSES(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1156
SELECT ST_OVERLAPS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(GEOMETRYCOLLECTION())'),ST_GEOMFROMTEXT('POINT(0 0)')) as result;
--#
-- source: t/gis-precise.test:1162
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(4 4,5 5)'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,6 4,4 4)))')) as result;
--#
-- source: t/gis-precise.test:1165
SELECT ST_WITHIN(ST_GEOMFROMTEXT('MULTIPOINT(4 4,3 3)'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,6 4,4 4)))')) as result;
--#
-- source: t/gis-precise.test:1171
SELECT ST_EQUALS(ST_GEOMFROMTEXT('POLYGON((0 0,0 10,10 10,10 0,0 0))'),
                 ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0),(4 4,4 6,6 6,6 4,4 4)),POLYGON((4 4,4 6,6 6,4 4)))')) as result;
--#
-- source: t/gis-precise.test:1178
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 10,10 10,10 0,5 5,0 0)))'), ST_GEOMFROMTEXT('MULTIPOINT(2 9, 1 0)')) as result;
--#
-- source: t/gis-precise.test:1179
SELECT ST_CONTAINS(ST_GEOMFROMTEXT('GeometryCollection(point(1 1), MULTIPOLYGON(((0 0,0 10,10 10,10 0,5 5,0 0))))'), ST_GEOMFROMTEXT('MULTIPOINT(2 9, 1 0)')) as result;
--#
-- source: t/gis-precise.test:1185
SELECT ST_ASTEXT(ST_SIMPLIFY(0x000000000200000000000000000000000000000000, 1)) as result;
--#
-- source: t/gis-precise.test:1192
SELECT ST_ASTEXT(ST_VALIDATE(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((-7 -9,-3 7,0 -10,-6 5,10 10,-3 -4,7 9,2 -9)),((1 -10,-3 10,-2 5)))'),
                                      ST_GEOMFROMTEXT('POLYGON((6 10,-7 10,-1 -6,0 5,5 4,1 -9,1 3,-10 -7,-10 8))')))) as result;
--#
-- source: t/gis-precise.test:1195
SELECT ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('MULTIPOLYGON(((-7 -9,-3 7,0 -10,-6 5,10 10,-3 -4,7 9,2 -9)),((1 -10,-3 10,-2 5)))'),
                          ST_GEOMFROMTEXT('POLYGON((6 10,-7 10,-1 -6,0 5,5 4,1 -9,1 3,-10 -7,-10 8))'))) as result;
--#
-- source: t/gis-precise.test:1201
SELECT ST_ASTEXT(ST_SIMPLIFY(ST_GEOMFROMTEXT('MULTIPOINT(19 -4, -2 -6, -8 2)'), 1)) as result;
--#
-- source: t/gis-precise.test:1206
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'), -10));
--#
-- source: t/gis-precise.test:1207
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'), -8));
--#
-- source: t/gis-precise.test:1208
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('POLYGON((0 0,10 0,10 10,0 10,0 0))'), -6));
--#
-- source: t/gis-precise.test:1215
SELECT
ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((12 -12,-15 19),(2 -9,-4 -8,18 3,-9 -8),(13 11,-15 9,-16 6,-17 5)),
                                                        LINESTRING(14 -16,-3 18,-13 -7,-10 1))'), 6561)) as result;
--#
-- source: t/gis-precise.test:1222
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 10,10 10,10 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -1)) as result;
--#
-- source: t/gis-precise.test:1223
SELECT ST_ASTEXT(ST_BUFFER(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0,0 5,5 5,5 0,0 0)), POLYGON((10 10,10 20,20 20,20 10,10 10)))'), -1)) as result;
--#
-- source: t/gis-precise.test:1231
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTILINESTRING((9 8))'),ST_GEOMFROMTEXT('POINT(2 9)'));
--#
-- source: t/gis-precise.test:1233
SELECT ST_DISTANCE(ST_GEOMFROMTEXT('MULTIPOINT(-.1 5,3 6,2 2,9 5)'),ST_GEOMFROMTEXT('LINESTRING(0 8)'));
--#
-- source: t/gis-precise.test:1235
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(0 0)'))) as result;
--#
-- source: t/gis-precise.test:1237
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0))'))) as result;
--#
-- source: t/gis-precise.test:1239
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POLYGON((0 0, 1 1))'))) as result;
--#
-- source: t/gis-precise.test:1241
SELECT HEX(LINESTRING(POINT(0,0)));
--#
-- source: t/gis-precise.test:1243
SELECT HEX(ST_GeomFromGeoJSON('{"type":"LineString","coordinates":[[0,0]]}'));
--#
-- source: t/gis-precise.test:1245
SELECT HEX(POLYGON(LINESTRING(POINT(0,0))));
--#
-- source: t/gis-precise.test:1247
SELECT HEX(POLYGON(LINESTRING(POINT(0,0),POINT(1,0))));
--#
-- source: t/gis-precise.test:1249
SELECT HEX(POLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(0,0))));
--#
-- source: t/gis-precise.test:1254
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('POINT(10 10)')));
--#
-- source: t/gis-precise.test:1255
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(0 10,10 10)')));
--#
-- source: t/gis-precise.test:1256
SELECT ST_ASTEXT(ST_ENVELOPE(ST_GEOMFROMTEXT('LINESTRING(0 0,0 10)')));
--#
-- source: t/gis-precise.test:1261
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POLYGON((0 0, 1 0, 2 0, 0 0))')));
--#
-- source: t/gis-precise.test:1262
SELECT ST_AsText(ST_Envelope(ST_GeomFromText('POLYGON((0 0, 0 0, 0 0, 0 0))')));
--#
-- source: t/gis-precise.test:1269
select st_astext(st_buffer(point(-5,0),8772,
                           st_buffer_strategy( 'point_circle',1024*1024*1024)))
as result;
--#
-- source: t/gis-precise.test:1292
SELECT
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,0 10,10 10,5 0)),
                                                POLYGON((5 0,0 -10,10 -10,5 0)))'),
            ST_GEOMFROMTEXT('LINESTRING(5 -2,5 2)')) as result;
--#
-- source: t/gis-precise.test:1297
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((5 0,0 10,10 10,5 0)),
                                                POLYGON((5 0,0 -10,10 -10,5 0)))'),
            ST_GEOMFROMTEXT('MULTIPOINT(4 -3,4 2)')) as result;
--#
-- source: t/gis-precise.test:1301
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0, 2 0, 2 2, 0 2, 0 0)),
                                                POLYGON((2 0, 4 0, 4 2, 2 2, 2 0)))'),
ST_GEOMFROMTEXT('POLYGON((1 0, 3 0, 3 1, 1 1, 1 0))')) as result;
--#
-- source: t/gis-precise.test:1306
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 3 0), LINESTRING(3 0, 6 0))'),
ST_GEOMFROMTEXT('LINESTRING(2 0, 4 0)')) as result;
--#
-- source: t/gis-precise.test:1310
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 3 0), LINESTRING(2 0, 2 8))'),
ST_GEOMFROMTEXT('LINESTRING(0 0, 2 0, 2 4)')) as result;
--#
-- source: t/gis-precise.test:1314
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 3 0), LINESTRING(3 0, 6 0))'),
ST_GEOMFROMTEXT('MULTIPOINT(2 0, 4 0)')) as result;
--#
-- source: t/gis-precise.test:1318
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(LINESTRING(0 0, 3 0), LINESTRING(2 0, 2 8))'),
ST_GEOMFROMTEXT('MULTIPOINT(0 0, 2 0, 2 4)')) as result;
--#
-- source: t/gis-precise.test:1322
SELECT 1,
ST_CONTAINS(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POLYGON((0 0, 3 0, 3 3, 0 3, 0 0)),
                                                LINESTRING(3 1, 5 1))'),
ST_GEOMFROMTEXT('LINESTRING(2 1, 4 1)')) as result;
--#
-- source: t/gis-precise.test:1328
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(POLYGON((5 0,0 10,10 10,5 0)),
                           POLYGON((5 0,0 -10,10 -10,5 0)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1332
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(POLYGON((0 0, 5 0, 5 5, 0 5,0 0)),
                           POLYGON((5 0,10 0, 10 3,5 3,5 0)))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1336
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(POLYGON((0 0, 3 0, 3 3, 0 3, 0 0)),
                           LINESTRING(0 1, 4 1))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1341
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(POLYGON((0 0, 3 0, 3 3, 0 3, 0 0)),
                           LINESTRING(3 0, 3 1, 4 2))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1345
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(POLYGON((0 0, 3 0, 3 3, 0 3, 0 0)),
                           LINESTRING(3 1, 4 1))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1351
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(LINESTRING(4 1, 6 1),
                           LINESTRING(0 1, 4 1))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1355
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(LINESTRING(3 1, 6 1),
                           LINESTRING(0 1, 4 1))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1359
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(LINESTRING(3 1, 3 3),
                           LINESTRING(0 1, 4 1))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1363
SELECT ST_AsText(ST_Union(ST_GEOMFROMTEXT(
       'GEOMETRYCOLLECTION(LINESTRING(3 0, 3 3),
                           LINESTRING(0 1, 4 1))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION()'))) as result;
--#
-- source: t/gis-precise.test:1372
select ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 -14,13 -8),(-5 -3,8 7),(-6 18,17 -11,-12 19,19 5),(16 11,9 -5),(17 -5,5 10),(-4 17,6 4),(-12 15,17 13,-18 11,15 10),(7 0,2 -16,-18 13,-6 4),(-17 -6,-6 -7,1 4,-18 0)),MULTILINESTRING((-11 -2,17 -14),(18 -12,18 -8),(-13 -16,9 16,9 -10,-7 20),(-14 -5,10 -9,4 1,17 -8),(-9 -4,-2 -12,9 -13,-5 4),(15 17,13 20)))'),
                         ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((-13 -18,-16 0),(17 11,-1 11,-18 -19,-4 -18),(-8 -8,-15 -13,3 -18,6 8)),LINESTRING(5 16,0 -9,-6 4,-15 17))'))) as result;
--#
-- source: t/gis-precise.test:1375
select ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 -14,13 -8),(-5 -3,8 7),(-6 18,17 -11,-12 19,19 5),(16 11,9 -5),(17 -5,5 10),(-4 17,6 4),(-12 15,17 13,-18 11,15 10),(7 0,2 -16,-18 13,-6 4),(-17 -6,-6 -7,1 4,-18 0)),MULTIPOINT(0 14,-9 -11),MULTILINESTRING((-11 -2,17 -14),(18 -12,18 -8),(-13 -16,9 16,9 -10,-7 20),(-14 -5,10 -9,4 1,17 -8),(-9 -4,-2 -12,9 -13,-5 4),(15 17,13 20)),MULTIPOINT(16 1,-9 -17,-16 6,-17 3),POINT(-18 13))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(7 0),MULTILINESTRING((-13 -18,-16 0),(17 11,-1 11,-18 -19,-4 -18),(-8 -8,-15 -13,3 -18,6 8)),LINESTRING(5 16,0 -9,-6 4,-15 17),MULTIPOINT(-9 -5,5 15,12 -11,12 11))'))) as result;
--#
-- source: t/gis-precise.test:1378
select ST_ASTEXT(ST_UNION(ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(MULTILINESTRING((0 -14,13 -8),(-5 -3,8 7),(-6 18,17 -11,-12 19,19 5),(16 11,9 -5),(17 -5,5 10),(-4 17,6 4),(-12 15,17 13,-18 11,15 10),(7 0,2 -16,-18 13,-6 4),(-17 -6,-6 -7,1 4,-18 0)),GEOMETRYCOLLECTION(MULTIPOINT(0 14,-9 -11),MULTILINESTRING((-11 -2,17 -14),(18 -12,18 -8),(-13 -16,9 16,9 -10,-7 20),(-14 -5,10 -9,4 1,17 -8),(-9 -4,-2 -12,9 -13,-5 4),(15 17,13 20))),MULTIPOINT(16 1,-9 -17,-16 6,-17 3),POINT(-18 13))'),
                          ST_GEOMFROMTEXT('GEOMETRYCOLLECTION(POINT(7 0),MULTILINESTRING((-13 -18,-16 0),(17 11,-1 11,-18 -19,-4 -18),(-8 -8,-15 -13,3 -18,6 8)),LINESTRING(5 16,0 -9,-6 4,-15 17),MULTIPOINT(-9 -5,5 15,12 -11,12 11))'))) as result;
--#
-- source: t/gis-precise.test:1384
select st_astext(geometrycollection()) as result;
--#
-- source: t/gis-precise.test:1386
select 1, @empty_geom = st_geomfromtext('geometrycollection()') as equal;
--#
-- source: t/gis-precise.test:1392
SELECT HEX(POLYGON(POINT(0,0)));
--#
-- source: t/gis-precise.test:1394
SELECT HEX(POINT(POINT(0,0),0));
--#
-- source: t/gis-precise.test:1396
SELECT ST_ASTEXT(POINT(LINESTRING(POINT(0,0),POINT(1,1)),LINESTRING(POINT(2,2),POINT(3,3))));
--#
-- source: t/gis-precise.test:1399
SELECT ST_ASTEXT(POINT(HEX(POINT(0,0)),HEX(LINESTRING(POINT(0, 0), POINT(1, 1)))));
--#
-- source: t/gis-precise.test:1400
SELECT ST_AsText(Point('123', '456'));
--#
-- source: t/gis-precise.test:1401
SELECT ST_AsText(Point('123abc', '456def'));
--#
-- source: t/gis-precise.test:1402
SELECT ST_AsText(Point('abc123', 'def456'));
--#
-- source: t/gis-precise.test:1405
SELECT
HEX(MULTIPOLYGON(LINESTRING(POINT(0,0),POINT(1,0),POINT(1,1),POINT(0,0))));
--#
-- source: t/gis-precise.test:1408
SELECT HEX(MULTIPOLYGON(POINT(0,0)));
--#
-- source: t/gis-precise.test:1410
SELECT HEX(MULTIPOINT(LINESTRING(POINT(0,0),POINT(1,1))));
--#
-- source: t/gis-precise.test:1414
SELECT ST_GeomFromWKB(0x020100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1417
SELECT ST_GeomFromWKB(0x01040000000100000001020000000100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1420
SELECT ST_GeomFromWKB(0x01040000000100000002020000000100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1423
SELECT ST_GeomFromWKB(0x01050000000100000001040000000100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1426
SELECT ST_GeomFromWKB(0x01050000000100000002040000000100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1429
SELECT ST_GeomFromWKB(0x01060000000100000001020000000100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1432
SELECT ST_GeomFromWKB(0x01060000000100000003020000000100000000000000000000000000000000000000);
--#
-- source: t/gis-precise.test:1435
SELECT ST_GeomFromWKB(0x01070000000100000002010000000000000000000000);
--#
-- source: t/gis-precise.test:1441
SELECT ST_ASTEXT(ST_ConvexHull(ST_GEOMFROMTEXT(
'MULTILINESTRING((0 10,10 0),(10 0,0 0),(0 0,10 10))'))) as result;
--#
-- source: t/gis-precise.test:1443
SELECT ST_ASTEXT(ST_ConvexHull(ST_GEOMFROMTEXT('MULTIPOINT(1 2, 1 2)')))
AS result;
--#
-- source: t/gis-precise.test:1449
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 1 0, 1 1, 0 1, 0 0))'),
st_geomfromtext('polygon((2 0, 3 0, 3 1, 2 1, 2 0))')))
as result;
--#
-- source: t/gis-precise.test:1454
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 2 0, 2 1, 0 1, 0 0))'),
st_geomfromtext('polygon((1 0, 3 0, 3 1, 1 1, 1 0))')))
as result;
--#
-- source: t/gis-precise.test:1459
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 1 0, 1 1, 0 1, 0 0))'),
st_geomfromtext('polygon((1 0, 2 0, 2 1, 1 1, 1 0))')))
as result;
--#
-- source: t/gis-precise.test:1464
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 2 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1469
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 2 5, 3 3, 4 3, 4 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1475
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 2 5, 3 2, 6 2, 6 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1480
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 4 3, 4 2, 6 2, 6 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1485
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 4 3, 4 0, 6 0, 6 3, 5 3, 5 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1490
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 2 5, 3 3, 4 3, 4 2, 6 2, 6 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1495
select st_astext(st_intersection(
st_geomfromtext('polygon((0 0, 10 0, 10 3, 0 3, 0 0))'),
st_geomfromtext('polygon((0 5, 1 3, 2 5, 3 3, 4 3, 4 0,
                          10 0, 10 3, 6 3, 6 5, 0 5))')))
as result;
--#
-- source: t/gis-precise.test:1507
SELECT ST_AsText(ST_GeomFromText("POINT(10 11) POINT(11 12)")) as result;
--#
-- source: t/gis-precise.test:1510
SELECT ST_AsText(ST_PointFromText("POINT(10 11) POINT(11 12)")) as result;
--#
-- source: t/gis-precise.test:1513
SELECT ST_AsText(ST_GeomFromText("MULTIPOINT(10 11, 12 13), 14 15")) as result;
--#
-- source: t/gis-precise.test:1516
SELECT ST_AsText(ST_GeomFromText("POINT(10 11)FOOBAR")) as result;
--#
-- source: t/gis-precise.test:1518
SELECT HEX(ST_AsWKB(ST_GeomFromText("POINT(10 10)    "))) as result;
--#
-- source: t/gis-precise.test:1519
SELECT HEX(ST_AsWKB(ST_GeomFromText("GEOMETRYCOLLECTION(GEOMETRYCOLLECTION(POINT(10 10)), LINESTRING(0 0, 1 1), GEOMETRYCOLLECTION())   "))) as result;
--#
-- source: t/gis-precise.test:1521
SELECT ST_AsText(ST_GeomFromWKB(0x010100000000000000000024400000000000002440)) as result;
--#
-- source: t/gis-precise.test:1523
SELECT ST_AsText(ST_GeomFromWKB(0x01010000000000000000002440000000000000244011111111)) as result;
--#
-- source: t/gis-precise.test:1525
SELECT ST_AsText(ST_GeomFromWKB(0x01070000000300000001070000000100000001010000000000000000002440000000000000244001020000000200000000000000000000000000000000000000000000000000F03F000000000000F03F010700000000000000)) as result;
--#
-- source: t/gis-precise.test:1527
SELECT ST_AsText(ST_GeomFromWKB(0x01070000000300000001070000000100000001010000000000000000002440000000000000244001020000000200000000000000000000000000000000000000000000000000F03F000000000000F03F01070000000000000011111111)) as result;
--#
-- source: t/gis-precise.test:1537
select st_astext(st_union(cast(point(1,1)as binary(15)),point(1,1))) as res;
--#
-- source: t/gis-precise.test:1543
CREATE TABLE t2 (id INT PRIMARY KEY AUTO_INCREMENT, g GEOMETRY NOT
                 NULL SRID 0, SPATIAL INDEX(g)) ENGINE=INNODB;
--#
-- source: t/gis-precise.test:1545
INSERT INTO t2(g) VALUES (ST_GEOMFROMTEXT('POINT(0 0)'));
--#
-- source: t/gis-precise.test:1546
INSERT INTO t2(g) VALUES (ST_GEOMFROMTEXT('POINT(10 0)'));
--#
-- source: t/gis-precise.test:1547
INSERT INTO t2(g) VALUES (ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: t/gis-precise.test:1548
SELECT id FROM t2;
--#
-- source: t/gis-precise.test:1551
CREATE TABLE t3 (id INT PRIMARY KEY, g GEOMETRY NOT NULL SRID 0,
                 SPATIAL INDEX(g)) ENGINE=INNODB;
--#
-- source: t/gis-precise.test:1553
INSERT INTO t3(id, g) VALUES
(1, ST_GEOMFROMTEXT('POINT(0 0)')),
(2, ST_GEOMFROMTEXT('POINT(10 0)')),
(3, ST_GEOMFROMTEXT('POINT(10 10)'));
--#
-- source: t/gis-precise.test:1557
SELECT id FROM t3;
--#
-- source: t/gis-precise.test:1565
SELECT ST_AsText(ST_PointFromText('POINT(1 . 1)'));
--#
-- source: t/gis-precise.test:1566
SELECT ST_AsText(ST_PointFromText('POINT(1 .1)'));
--#
-- source: t/gis-precise.test:1567
SELECT ST_AsText(ST_LineFromText('LINESTRING(.0 0,0 0,0 0)'));
--#
-- source: t/gis-precise.test:1568
SELECT ST_X(ST_PointFromText('POINT(.0  0)'));
--#
-- source: t/gis-precise.test:1569
SELECT ST_Y(ST_PointFromText('point(0  .0)'));
--#
-- source: t/gis-precise.test:1571
CREATE TABLE t1 (col_1 CHAR(7));
--#
-- source: t/gis-precise.test:1572
INSERT INTO t1 VALUES ('POINT(.');
--#
-- source: t/gis-precise.test:1574
SELECT ST_GeomFromText(col_1) FROM t1;
--#
-- source: t/gis-precise.test:1581
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT(0 0, 1 1), (2 2)'));
--#
-- source: t/gis-precise.test:1583
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT(0 0, (1 1, 2 2))'));
--#
-- source: t/gis-precise.test:1585
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT(0 0, (1 1), 2 2)'));
--#
-- source: t/gis-precise.test:1587
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1), 2 2, (3 3), 4 4, 5 5, (6 6))'));
--#
-- source: t/gis-precise.test:1588
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT((0 0), (1 1), (2 2), (3 3), (4 4), (5 5), (6 6))'));
--#
-- source: t/gis-precise.test:1590
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT()'));
--#
-- source: t/gis-precise.test:1592
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT(())'));
--#
-- source: t/gis-precise.test:1594
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT((()))'));
--#
-- source: t/gis-precise.test:1596
SELECT ST_ASTEXT(ST_GEOMFROMTEXT('MULTIPOINT((), ())'));
--#
-- source: t/gis-rt-precise.test:10
CREATE TABLE t1 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
  g GEOMETRY NOT NULL SRID 0,
  SPATIAL KEY(g)
) ENGINE=MyISAM;
--#
-- source: t/gis-rt-precise.test:29
SELECT count(*) FROM t1;
--#
-- source: t/gis-rt-precise.test:30
EXPLAIN SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g, ST_GeomFromText('Polygon((140 140,160 140,160 160,140 140))'));
--#
-- source: t/gis-rt-precise.test:32
SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g, ST_GeomFromText('Polygon((140 140,160 140,160 160,140 160,140 140))'));
--#
-- source: t/gis-rt-precise.test:36
CREATE TABLE t1 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
  g GEOMETRY NOT NULL SRID 0
) ENGINE=MyISAM;
--#
-- source: t/gis-rt-precise.test:58
EXPLAIN SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g, 
  ST_GeomFromText('Polygon((40 40,60 40,60 60,40 40))'));
--#
-- source: t/gis-rt-precise.test:60
SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g, 
  ST_GeomFromText('Polygon((40 40,60 40,60 60,40 40))'));
--#
-- source: t/gis-rtree.test:36
EXPLAIN SELECT fid, ST_AsText(g) FROM t1 WHERE ST_Within(g, ST_GeomFromText('Polygon((140 140,160 140,160 160,140 160,140 140))'));
--#
-- source: t/gis-rtree.test:42
CREATE TABLE t2 (
  fid INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
  g GEOMETRY NOT NULL SRID 0
) ENGINE=MyISAM;
--#
-- source: t/gis-rtree.test:61
SELECT count(*) FROM t2;
--#
-- source: t/gis-rtree.test:62
EXPLAIN SELECT fid, ST_AsText(g) FROM t2 WHERE ST_Within(g, 
  ST_GeomFromText('Polygon((40 40,60 40,60 60,40 60,40 40))'));
--#
-- source: t/gis-rtree.test:65
SELECT fid, ST_AsText(g) FROM t2 WHERE ST_Within(g, 
  ST_GeomFromText('Polygon((40 40,60 40,60 60,40 60,40 40))'));
--#
-- source: t/gis-rtree.test:71
CREATE TABLE t1 (a geometry NOT NULL SRID 0, SPATIAL (a));
--#
-- source: t/gis-rtree.test:72
INSERT INTO t1 VALUES (ST_GeomFromText("LINESTRING(100 100, 200 200, 300 300)"));
--#
-- source: t/gis-rtree.test:115
INSERT INTO t1 (g) VALUES (ST_GeomFromText('LineString(1 2, 2 3)')),(ST_GeomFromText('LineString(1 2, 2 4)'));
--#
-- source: t/gis-rtree.test:119
CREATE TABLE t1 (
  line LINESTRING NOT NULL SRID 0,
  kind ENUM('po', 'pp', 'rr', 'dr', 'rd', 'ts', 'cl') NOT NULL DEFAULT 'po',
  name VARCHAR(32),

  SPATIAL KEY (line)


) engine=myisam;
--#
-- source: t/gis-rtree.test:131
INSERT INTO t1 (name, kind, line) VALUES 
  ("Aadaouane", "pp", ST_GeomFromText("POINT(32.816667 35.983333)")),
  ("Aadassiye", "pp", ST_GeomFromText("POINT(35.816667 36.216667)")),
  ("Aadbel", "pp", ST_GeomFromText("POINT(34.533333 36.100000)")),
  ("Aadchit", "pp", ST_GeomFromText("POINT(33.347222 35.423611)")),
  ("Aadchite", "pp", ST_GeomFromText("POINT(33.347222 35.423611)")),
  ("Aadchit el Qoussair", "pp", ST_GeomFromText("POINT(33.283333 35.483333)")),
  ("Aaddaye", "pp", ST_GeomFromText("POINT(36.716667 40.833333)")),
  ("'Aadeissa", "pp", ST_GeomFromText("POINT(32.823889 35.698889)")),
  ("Aaderup", "pp", ST_GeomFromText("POINT(55.216667 11.766667)")),
  ("Qalaat Aades", "pp", ST_GeomFromText("POINT(33.503333 35.377500)")),
  ("A ad'ino", "pp", ST_GeomFromText("POINT(54.812222 38.209167)")),
  ("Aadi Noia", "pp", ST_GeomFromText("POINT(13.800000 39.833333)")),
  ("Aad La Macta", "pp", ST_GeomFromText("POINT(35.779444 -0.129167)")),
  ("Aadland", "pp", ST_GeomFromText("POINT(60.366667 5.483333)")),
  ("Aadliye", "pp", ST_GeomFromText("POINT(33.366667 36.333333)")),
  ("Aadloun", "pp", ST_GeomFromText("POINT(33.403889 35.273889)")),
  ("Aadma", "pp", ST_GeomFromText("POINT(58.798333 22.663889)")),
  ("Aadma Asundus", "pp", ST_GeomFromText("POINT(58.798333 22.663889)")),
  ("Aadmoun", "pp", ST_GeomFromText("POINT(34.150000 35.650000)")),
  ("Aadneram", "pp", ST_GeomFromText("POINT(59.016667 6.933333)")),
  ("Aadneskaar", "pp", ST_GeomFromText("POINT(58.083333 6.983333)")),
  ("Aadorf", "pp", ST_GeomFromText("POINT(47.483333 8.900000)")),
  ("Aadorp", "pp", ST_GeomFromText("POINT(52.366667 6.633333)")),
  ("Aadouane", "pp", ST_GeomFromText("POINT(32.816667 35.983333)")),
  ("Aadoui", "pp", ST_GeomFromText("POINT(34.450000 35.983333)")),
  ("Aadouiye", "pp", ST_GeomFromText("POINT(34.583333 36.183333)")),
  ("Aadouss", "pp", ST_GeomFromText("POINT(33.512500 35.601389)")),
  ("Aadra", "pp", ST_GeomFromText("POINT(33.616667 36.500000)")),
  ("Aadzi", "pp", ST_GeomFromText("POINT(38.100000 64.850000)"));
--#
-- source: t/gis-rtree.test:163
INSERT INTO t1 (name, kind, line) VALUES ("austria", "pp", ST_GeomFromText('LINESTRING(14.9906 48.9887,14.9946 48.9904,14.9947 48.9916)'));
--#
-- source: t/gis-rtree.test:166
CREATE TABLE t1 (st varchar(100));
--#
-- source: t/gis-rtree.test:167
INSERT INTO t1 VALUES ("Fake string");
--#
-- source: t/gis-rtree.test:168
CREATE TABLE t2 (geom GEOMETRY NOT NULL SRID 0, SPATIAL KEY gk(geom));
--#
-- source: t/gis-rtree.test:170
INSERT INTO t2 SELECT ST_GeomFromText(st) FROM t1;
--#
-- source: t/gis-rtree.test:173
CREATE TABLE t1 (`geometry` geometry NOT NULL SRID 0,SPATIAL KEY `gndx` (`geometry`)) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/gis-rtree.test:175
INSERT INTO t1 (geometry) VALUES
(ST_PolygonFromText('POLYGON((-18.6086111000 -66.9327777000, -18.6055555000
-66.8158332999, -18.7186111000 -66.8102777000, -18.7211111000 -66.9269443999,
-18.6086111000 -66.9327777000))'));
--#
-- source: t/gis-rtree.test:180
INSERT INTO t1 (geometry) VALUES
(ST_PolygonFromText('POLYGON((-65.7402776999 -96.6686111000, -65.7372222000
-96.5516666000, -65.8502777000 -96.5461111000, -65.8527777000 -96.6627777000,
-65.7402776999 -96.6686111000))'));
--#
-- source: t/gis-rtree.test:191
CREATE TABLE t1 (
  c1 geometry NOT NULL SRID 0,
  SPATIAL KEY i1 (c1)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/gis-rtree.test:195
INSERT INTO t1 (c1) VALUES (
  ST_PolygonFromText('POLYGON((-18.6086111000 -66.9327777000,
                            -18.6055555000 -66.8158332999,
                            -18.7186111000 -66.8102777000,
                            -18.7211111000 -66.9269443999,
                            -18.6086111000 -66.9327777000))'));
--#
-- source: t/gis-rtree.test:215
INSERT INTO t1 (c1) VALUES (
  ST_PolygonFromText('POLYGON((-65.7402776999 -96.6686111000,
                            -65.7372222000 -96.5516666000,
                            -65.8502777000 -96.5461111000,
                            -65.8527777000 -96.6627777000,
                            -65.7402776999 -96.6686111000))'));
--#
-- source: t/gis-rtree.test:235
CREATE TABLE t1 (foo GEOMETRY NOT NULL SRID 0, SPATIAL INDEX(foo) );
--#
-- source: t/gis-rtree.test:236
INSERT INTO t1 (foo) VALUES (POINT(1,1));
--#
-- source: t/gis-rtree.test:237
INSERT INTO t1 (foo) VALUES (POINT(1,0));
--#
-- source: t/gis-rtree.test:238
INSERT INTO t1 (foo) VALUES (POINT(0,1));
--#
-- source: t/gis-rtree.test:239
INSERT INTO t1 (foo) VALUES (POINT(0,0));
--#
-- source: t/gis-rtree.test:240
SELECT 1 FROM t1 WHERE foo != POINT(0,0);
--#
-- source: t/gis-rtree.test:246
CREATE TABLE t1 (id bigint(12) unsigned NOT NULL auto_increment,
  c2 varchar(15) COLLATE utf8mb3_bin default NULL,
  c1 varchar(15) COLLATE utf8mb3_bin default NULL,
  c3 varchar(10) COLLATE utf8mb3_bin default NULL,
  spatial_point point NOT NULL SRID 0,
  PRIMARY KEY(id),
  SPATIAL KEY (spatial_point)
  )ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin;
--#
-- source: t/gis-rtree.test:255
INSERT INTO t1 (c2, c1, c3, spatial_point) VALUES
  ('y', 's', 'j', ST_GeomFromText('POINT(167 74)')),
  ('r', 'n', 'd', ST_GeomFromText('POINT(215 118)')),
  ('g', 'n', 'e', ST_GeomFromText('POINT(203 98)')),
  ('h', 'd', 'd', ST_GeomFromText('POINT(54 193)')),
  ('r', 'x', 'y', ST_GeomFromText('POINT(47 69)')),
  ('t', 'q', 'r', ST_GeomFromText('POINT(109 42)')),
  ('a', 'z', 'd', ST_GeomFromText('POINT(0 154)')),
  ('x', 'v', 'o', ST_GeomFromText('POINT(174 131)')),
  ('b', 'r', 'a', ST_GeomFromText('POINT(114 253)')),
  ('x', 'z', 'i', ST_GeomFromText('POINT(163 21)')),
  ('w', 'p', 'i', ST_GeomFromText('POINT(42 102)')),
  ('g', 'j', 'j', ST_GeomFromText('POINT(170 133)')),
  ('m', 'g', 'n', ST_GeomFromText('POINT(28 22)')),
  ('b', 'z', 'h', ST_GeomFromText('POINT(174 28)')),
  ('q', 'k', 'f', ST_GeomFromText('POINT(233 73)')),
  ('w', 'w', 'a', ST_GeomFromText('POINT(124 200)')),
  ('t', 'j', 'w', ST_GeomFromText('POINT(252 101)')),
  ('d', 'r', 'd', ST_GeomFromText('POINT(98 18)')),
  ('w', 'o', 'y', ST_GeomFromText('POINT(165 31)')),
  ('y', 'h', 't', ST_GeomFromText('POINT(14 220)')),
  ('d', 'p', 'u', ST_GeomFromText('POINT(223 196)')),
  ('g', 'y', 'g', ST_GeomFromText('POINT(207 96)')),
  ('x', 'm', 'n', ST_GeomFromText('POINT(214 3)')),
  ('g', 'v', 'e', ST_GeomFromText('POINT(140 205)')),
  ('g', 'm', 'm', ST_GeomFromText('POINT(10 236)')),
  ('i', 'r', 'j', ST_GeomFromText('POINT(137 228)')),
  ('w', 's', 'p', ST_GeomFromText('POINT(115 6)')),
  ('o', 'n', 'k', ST_GeomFromText('POINT(158 129)')),
  ('j', 'h', 'l', ST_GeomFromText('POINT(129 72)')),
  ('f', 'x', 'l', ST_GeomFromText('POINT(139 207)')),
  ('u', 'd', 'n', ST_GeomFromText('POINT(125 109)')),
  ('b', 'a', 'z', ST_GeomFromText('POINT(30 32)')),
  ('m', 'h', 'o', ST_GeomFromText('POINT(251 251)')),
  ('f', 'r', 'd', ST_GeomFromText('POINT(243 211)')),
  ('b', 'd', 'r', ST_GeomFromText('POINT(232 80)')),
  ('g', 'k', 'v', ST_GeomFromText('POINT(15 100)')),
  ('i', 'f', 'c', ST_GeomFromText('POINT(109 66)')),
  ('r', 't', 'j', ST_GeomFromText('POINT(178 6)')),
  ('y', 'n', 'f', ST_GeomFromText('POINT(233 211)')),
  ('f', 'y', 'm', ST_GeomFromText('POINT(99 16)')),
  ('z', 'q', 'l', ST_GeomFromText('POINT(39 49)')),
  ('j', 'c', 'r', ST_GeomFromText('POINT(75 187)')),
  ('c', 'y', 'y', ST_GeomFromText('POINT(246 253)')),
  ('w', 'u', 'd', ST_GeomFromText('POINT(56 190)')),
  ('n', 'q', 'm', ST_GeomFromText('POINT(73 149)')),
  ('d', 'y', 'a', ST_GeomFromText('POINT(134 6)')),
  ('z', 's', 'w', ST_GeomFromText('POINT(216 225)')),
  ('d', 'u', 'k', ST_GeomFromText('POINT(132 70)')),
  ('f', 'v', 't', ST_GeomFromText('POINT(187 141)')),
  ('r', 'r', 'a', ST_GeomFromText('POINT(152 39)')),
  ('y', 'p', 'o', ST_GeomFromText('POINT(45 27)')),
  ('p', 'n', 'm', ST_GeomFromText('POINT(228 148)')),
  ('e', 'g', 'e', ST_GeomFromText('POINT(88 81)')),
  ('m', 'a', 'h', ST_GeomFromText('POINT(35 29)')),
  ('m', 'h', 'f', ST_GeomFromText('POINT(30 71)')),
  ('h', 'k', 'i', ST_GeomFromText('POINT(244 78)')),
  ('z', 'v', 'd', ST_GeomFromText('POINT(241 38)')),
  ('q', 'l', 'j', ST_GeomFromText('POINT(13 71)')),
  ('s', 'p', 'g', ST_GeomFromText('POINT(108 38)')),
  ('q', 's', 'j', ST_GeomFromText('POINT(92 101)')),
  ('l', 'h', 'g', ST_GeomFromText('POINT(120 78)')),
  ('w', 't', 'b', ST_GeomFromText('POINT(193 109)')),
  ('b', 's', 's', ST_GeomFromText('POINT(223 211)')),
  ('w', 'w', 'y', ST_GeomFromText('POINT(122 42)')),
  ('q', 'c', 'c', ST_GeomFromText('POINT(104 102)')),
  ('w', 'g', 'n', ST_GeomFromText('POINT(213 120)')),
  ('p', 'q', 'a', ST_GeomFromText('POINT(247 148)')),
  ('c', 'z', 'e', ST_GeomFromText('POINT(18 106)')),
  ('z', 'u', 'n', ST_GeomFromText('POINT(70 133)')),
  ('j', 'n', 'x', ST_GeomFromText('POINT(232 13)')),
  ('e', 'h', 'f', ST_GeomFromText('POINT(22 135)')),
  ('w', 'l', 'f', ST_GeomFromText('POINT(9 180)')),
  ('a', 'v', 'q', ST_GeomFromText('POINT(163 228)')),
  ('i', 'z', 'o', ST_GeomFromText('POINT(180 100)')),
  ('e', 'c', 'l', ST_GeomFromText('POINT(182 231)')),
  ('c', 'k', 'o', ST_GeomFromText('POINT(19 60)')),
  ('q', 'f', 'p', ST_GeomFromText('POINT(79 95)')),
  ('m', 'd', 'r', ST_GeomFromText('POINT(3 127)')),
  ('m', 'e', 't', ST_GeomFromText('POINT(136 154)')),
  ('w', 'w', 'w', ST_GeomFromText('POINT(102 15)')),
  ('l', 'n', 'q', ST_GeomFromText('POINT(71 196)')),
  ('p', 'k', 'c', ST_GeomFromText('POINT(47 139)')),
  ('j', 'o', 'r', ST_GeomFromText('POINT(177 128)')),
  ('j', 'q', 'a', ST_GeomFromText('POINT(170 6)')),
  ('b', 'a', 'o', ST_GeomFromText('POINT(63 211)')),
  ('g', 's', 'o', ST_GeomFromText('POINT(144 251)')),
  ('w', 'u', 'w', ST_GeomFromText('POINT(221 214)')),
  ('g', 'a', 'm', ST_GeomFromText('POINT(14 102)')),
  ('u', 'q', 'z', ST_GeomFromText('POINT(86 200)')),
  ('k', 'a', 'm', ST_GeomFromText('POINT(144 222)')),
  ('j', 'u', 'r', ST_GeomFromText('POINT(216 142)')),
  ('q', 'k', 'v', ST_GeomFromText('POINT(121 236)')),
  ('p', 'o', 'r', ST_GeomFromText('POINT(108 102)')),
  ('b', 'd', 'x', ST_GeomFromText('POINT(127 198)')),
  ('k', 's', 'a', ST_GeomFromText('POINT(2 150)')),
  ('f', 'm', 'f', ST_GeomFromText('POINT(160 191)')),
  ('q', 'y', 'x', ST_GeomFromText('POINT(98 111)')),
  ('o', 'f', 'm', ST_GeomFromText('POINT(232 218)')),
  ('c', 'w', 'j', ST_GeomFromText('POINT(156 165)')),
  ('s', 'q', 'v', ST_GeomFromText('POINT(98 161)'));
--#
-- source: t/gis-rtree.test:357
DELETE FROM t1 ORDER BY RAND() LIMIT 10;
--#
-- source: t/gis-rtree.test:366
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(230 9)') where  c1 like 'y%';
--#
-- source: t/gis-rtree.test:367
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(95 35)') where  c1 like 'j%';
--#
-- source: t/gis-rtree.test:368
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(93 99)') where  c1 like 'a%';
--#
-- source: t/gis-rtree.test:369
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(19 81)') where  c1 like 'r%';
--#
-- source: t/gis-rtree.test:370
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(20 177)') where  c1 like 'h%';
--#
-- source: t/gis-rtree.test:371
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(221 193)') where  c1 like 'u%';
--#
-- source: t/gis-rtree.test:372
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(195 205)') where  c1 like 'd%';
--#
-- source: t/gis-rtree.test:373
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(15 213)') where  c1 like 'u%';
--#
-- source: t/gis-rtree.test:374
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(214 63)') where  c1 like 'n%';
--#
-- source: t/gis-rtree.test:375
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(243 171)') where  c1 like 'c%';
--#
-- source: t/gis-rtree.test:376
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(198 82)') where  c1 like 'y%';
--#
-- source: t/gis-rtree.test:377
INSERT INTO t1 (c2, c1, c3, spatial_point) VALUES
  ('f', 'y', 'p', ST_GeomFromText('POINT(109 235)')),
  ('b', 'e', 'v', ST_GeomFromText('POINT(20 48)')),
  ('i', 'u', 'f', ST_GeomFromText('POINT(15 55)')),
  ('o', 'r', 'z', ST_GeomFromText('POINT(105 64)')),
  ('a', 'p', 'a', ST_GeomFromText('POINT(142 236)')),
  ('g', 'i', 'k', ST_GeomFromText('POINT(10 49)')),
  ('x', 'z', 'x', ST_GeomFromText('POINT(192 200)')),
  ('c', 'v', 'r', ST_GeomFromText('POINT(94 168)')),
  ('y', 'z', 'e', ST_GeomFromText('POINT(141 51)')),
  ('h', 'm', 'd', ST_GeomFromText('POINT(35 251)')),
  ('v', 'm', 'q', ST_GeomFromText('POINT(44 90)')),
  ('j', 'l', 'z', ST_GeomFromText('POINT(67 237)')),
  ('i', 'v', 'a', ST_GeomFromText('POINT(75 14)')),
  ('b', 'q', 't', ST_GeomFromText('POINT(153 33)')),
  ('e', 'm', 'a', ST_GeomFromText('POINT(247 49)')),
  ('l', 'y', 'g', ST_GeomFromText('POINT(56 203)')),
  ('v', 'o', 'r', ST_GeomFromText('POINT(90 54)')),
  ('r', 'n', 'd', ST_GeomFromText('POINT(135 83)')),
  ('j', 't', 'u', ST_GeomFromText('POINT(174 239)')),
  ('u', 'n', 'g', ST_GeomFromText('POINT(104 191)')),
  ('p', 'q', 'y', ST_GeomFromText('POINT(63 171)')),
  ('o', 'q', 'p', ST_GeomFromText('POINT(192 103)')),
  ('f', 'x', 'e', ST_GeomFromText('POINT(244 30)')),
  ('n', 'x', 'c', ST_GeomFromText('POINT(92 103)')),
  ('r', 'q', 'z', ST_GeomFromText('POINT(166 20)')),
  ('s', 'a', 'j', ST_GeomFromText('POINT(137 205)')),
  ('z', 't', 't', ST_GeomFromText('POINT(99 134)')),
  ('o', 'm', 'j', ST_GeomFromText('POINT(217 3)')),
  ('n', 'h', 'j', ST_GeomFromText('POINT(211 17)')),
  ('v', 'v', 'a', ST_GeomFromText('POINT(41 137)')),
  ('q', 'o', 'j', ST_GeomFromText('POINT(5 92)')),
  ('z', 'y', 'e', ST_GeomFromText('POINT(175 212)')),
  ('j', 'z', 'h', ST_GeomFromText('POINT(224 194)')),
  ('a', 'g', 'm', ST_GeomFromText('POINT(31 119)')),
  ('p', 'c', 'f', ST_GeomFromText('POINT(17 221)')),
  ('t', 'h', 'k', ST_GeomFromText('POINT(26 203)')),
  ('u', 'w', 'p', ST_GeomFromText('POINT(47 185)')),
  ('z', 'a', 'c', ST_GeomFromText('POINT(61 133)')),
  ('u', 'k', 'a', ST_GeomFromText('POINT(210 115)')),
  ('k', 'f', 'h', ST_GeomFromText('POINT(125 113)')),
  ('t', 'v', 'y', ST_GeomFromText('POINT(12 239)')),
  ('u', 'v', 'd', ST_GeomFromText('POINT(90 24)')),
  ('m', 'y', 'w', ST_GeomFromText('POINT(25 243)')),
  ('d', 'n', 'g', ST_GeomFromText('POINT(122 92)')),
  ('z', 'm', 'f', ST_GeomFromText('POINT(235 110)')),
  ('q', 'd', 'f', ST_GeomFromText('POINT(233 217)')),
  ('a', 'v', 'u', ST_GeomFromText('POINT(69 59)')),
  ('x', 'k', 'p', ST_GeomFromText('POINT(240 14)')),
  ('i', 'v', 'r', ST_GeomFromText('POINT(154 42)')),
  ('w', 'h', 'l', ST_GeomFromText('POINT(178 156)')),
  ('d', 'h', 'n', ST_GeomFromText('POINT(65 157)')),
  ('c', 'k', 'z', ST_GeomFromText('POINT(62 33)')),
  ('e', 'l', 'w', ST_GeomFromText('POINT(162 1)')),
  ('r', 'f', 'i', ST_GeomFromText('POINT(127 71)')),
  ('q', 'm', 'c', ST_GeomFromText('POINT(63 118)')),
  ('c', 'h', 'u', ST_GeomFromText('POINT(205 203)')),
  ('d', 't', 'p', ST_GeomFromText('POINT(234 87)')),
  ('s', 'g', 'h', ST_GeomFromText('POINT(149 34)')),
  ('o', 'b', 'q', ST_GeomFromText('POINT(159 179)')),
  ('k', 'u', 'f', ST_GeomFromText('POINT(202 254)')),
  ('u', 'f', 'g', ST_GeomFromText('POINT(70 15)')),
  ('x', 's', 'b', ST_GeomFromText('POINT(25 181)')),
  ('s', 'c', 'g', ST_GeomFromText('POINT(252 17)')),
  ('a', 'c', 'f', ST_GeomFromText('POINT(89 67)')),
  ('r', 'e', 'q', ST_GeomFromText('POINT(55 54)')),
  ('f', 'i', 'k', ST_GeomFromText('POINT(178 230)')),
  ('p', 'e', 'l', ST_GeomFromText('POINT(198 28)')),
  ('w', 'o', 'd', ST_GeomFromText('POINT(204 189)')),
  ('c', 'a', 'g', ST_GeomFromText('POINT(230 178)')),
  ('r', 'o', 'e', ST_GeomFromText('POINT(61 116)')),
  ('w', 'a', 'a', ST_GeomFromText('POINT(178 237)')),
  ('v', 'd', 'e', ST_GeomFromText('POINT(70 85)')),
  ('k', 'c', 'e', ST_GeomFromText('POINT(147 118)')),
  ('d', 'q', 't', ST_GeomFromText('POINT(218 77)')),
  ('k', 'g', 'f', ST_GeomFromText('POINT(192 113)')),
  ('w', 'n', 'e', ST_GeomFromText('POINT(92 124)')),
  ('r', 'm', 'q', ST_GeomFromText('POINT(130 65)')),
  ('o', 'r', 'r', ST_GeomFromText('POINT(174 233)')),
  ('k', 'n', 't', ST_GeomFromText('POINT(175 147)')),
  ('q', 'm', 'r', ST_GeomFromText('POINT(18 208)')),
  ('l', 'd', 'i', ST_GeomFromText('POINT(13 104)')),
  ('w', 'o', 'y', ST_GeomFromText('POINT(207 39)')),
  ('p', 'u', 'o', ST_GeomFromText('POINT(114 31)')),
  ('y', 'a', 'p', ST_GeomFromText('POINT(106 59)')),
  ('a', 'x', 'z', ST_GeomFromText('POINT(17 57)')),
  ('v', 'h', 'x', ST_GeomFromText('POINT(170 13)')),
  ('t', 's', 'u', ST_GeomFromText('POINT(84 18)')),
  ('z', 'z', 'f', ST_GeomFromText('POINT(250 197)')),
  ('l', 'z', 't', ST_GeomFromText('POINT(59 80)')),
  ('j', 'g', 's', ST_GeomFromText('POINT(54 26)')),
  ('g', 'v', 'm', ST_GeomFromText('POINT(89 98)')),
  ('q', 'v', 'b', ST_GeomFromText('POINT(39 240)')),
  ('x', 'k', 'v', ST_GeomFromText('POINT(246 207)')),
  ('k', 'u', 'i', ST_GeomFromText('POINT(105 111)')),
  ('w', 'z', 's', ST_GeomFromText('POINT(235 8)')),
  ('d', 'd', 'd', ST_GeomFromText('POINT(105 4)')),
  ('c', 'z', 'q', ST_GeomFromText('POINT(13 140)')),
  ('m', 'k', 'i', ST_GeomFromText('POINT(208 120)')),
  ('g', 'a', 'g', ST_GeomFromText('POINT(9 182)')),
  ('z', 'j', 'r', ST_GeomFromText('POINT(149 153)')),
  ('h', 'f', 'g', ST_GeomFromText('POINT(81 236)')),
  ('m', 'e', 'q', ST_GeomFromText('POINT(209 215)')),
  ('c', 'h', 'y', ST_GeomFromText('POINT(235 70)')),
  ('i', 'e', 'g', ST_GeomFromText('POINT(138 26)')),
  ('m', 't', 'u', ST_GeomFromText('POINT(119 237)')),
  ('o', 'w', 's', ST_GeomFromText('POINT(193 166)')),
  ('f', 'm', 'q', ST_GeomFromText('POINT(85 96)')),
  ('x', 'l', 'x', ST_GeomFromText('POINT(58 115)')),
  ('x', 'q', 'u', ST_GeomFromText('POINT(108 210)')),
  ('b', 'h', 'i', ST_GeomFromText('POINT(250 139)')),
  ('y', 'd', 'x', ST_GeomFromText('POINT(199 135)')),
  ('w', 'h', 'p', ST_GeomFromText('POINT(247 233)')),
  ('p', 'z', 't', ST_GeomFromText('POINT(148 249)')),
  ('q', 'a', 'u', ST_GeomFromText('POINT(174 78)')),
  ('v', 't', 'm', ST_GeomFromText('POINT(70 228)')),
  ('t', 'n', 'f', ST_GeomFromText('POINT(123 2)')),
  ('x', 't', 'b', ST_GeomFromText('POINT(35 50)')),
  ('r', 'j', 'f', ST_GeomFromText('POINT(200 51)')),
  ('s', 'q', 'o', ST_GeomFromText('POINT(23 184)')),
  ('u', 'v', 'z', ST_GeomFromText('POINT(7 113)')),
  ('v', 'u', 'l', ST_GeomFromText('POINT(145 190)')),
  ('o', 'k', 'i', ST_GeomFromText('POINT(161 122)')),
  ('l', 'y', 'e', ST_GeomFromText('POINT(17 232)')),
  ('t', 'b', 'e', ST_GeomFromText('POINT(120 50)')),
  ('e', 's', 'u', ST_GeomFromText('POINT(254 1)')),
  ('d', 'd', 'u', ST_GeomFromText('POINT(167 140)')),
  ('o', 'b', 'x', ST_GeomFromText('POINT(186 237)')),
  ('m', 's', 's', ST_GeomFromText('POINT(172 149)')),
  ('t', 'y', 'a', ST_GeomFromText('POINT(149 85)')),
  ('x', 't', 'r', ST_GeomFromText('POINT(10 165)')),
  ('g', 'c', 'e', ST_GeomFromText('POINT(95 165)')),
  ('e', 'e', 'z', ST_GeomFromText('POINT(98 65)')),
  ('f', 'v', 'i', ST_GeomFromText('POINT(149 144)')),
  ('o', 'p', 'm', ST_GeomFromText('POINT(233 67)')),
  ('t', 'u', 'b', ST_GeomFromText('POINT(109 215)')),
  ('o', 'o', 'b', ST_GeomFromText('POINT(130 48)')),
  ('e', 'm', 'h', ST_GeomFromText('POINT(88 189)')),
  ('e', 'v', 'y', ST_GeomFromText('POINT(55 29)')),
  ('e', 't', 'm', ST_GeomFromText('POINT(129 55)')),
  ('p', 'p', 'i', ST_GeomFromText('POINT(126 222)')),
  ('c', 'i', 'c', ST_GeomFromText('POINT(19 158)')),
  ('c', 'b', 's', ST_GeomFromText('POINT(13 19)')),
  ('u', 'y', 'a', ST_GeomFromText('POINT(114 5)')),
  ('a', 'o', 'f', ST_GeomFromText('POINT(227 232)')),
  ('t', 'c', 'z', ST_GeomFromText('POINT(63 62)')),
  ('d', 'o', 'k', ST_GeomFromText('POINT(48 228)')),
  ('x', 'c', 'e', ST_GeomFromText('POINT(204 2)')),
  ('e', 'e', 'g', ST_GeomFromText('POINT(125 43)')),
  ('o', 'r', 'f', ST_GeomFromText('POINT(171 140)'));
--#
-- source: t/gis-rtree.test:527
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(163 157)') where  c1 like 'w%';
--#
-- source: t/gis-rtree.test:528
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(53 151)') where  c1 like 'd%';
--#
-- source: t/gis-rtree.test:529
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(96 183)') where  c1 like 'r%';
--#
-- source: t/gis-rtree.test:530
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(57 91)') where  c1 like 'q%';
--#
-- source: t/gis-rtree.test:531
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(202 110)') where  c1 like 'c%';
--#
-- source: t/gis-rtree.test:532
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(120 137)') where  c1 like 'w%';
--#
-- source: t/gis-rtree.test:533
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(207 147)') where  c1 like 'c%';
--#
-- source: t/gis-rtree.test:534
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(31 125)') where  c1 like 'e%';
--#
-- source: t/gis-rtree.test:535
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(27 36)') where  c1 like 'r%';
--#
-- source: t/gis-rtree.test:536
INSERT INTO t1 (c2, c1, c3, spatial_point) VALUES
  ('b', 'c', 'e', ST_GeomFromText('POINT(41 137)')),
  ('p', 'y', 'k', ST_GeomFromText('POINT(50 22)')),
  ('s', 'c', 'h', ST_GeomFromText('POINT(208 173)')),
  ('x', 'u', 'l', ST_GeomFromText('POINT(199 175)')),
  ('s', 'r', 'h', ST_GeomFromText('POINT(85 192)')),
  ('j', 'k', 'u', ST_GeomFromText('POINT(18 25)')),
  ('p', 'w', 'h', ST_GeomFromText('POINT(152 197)')),
  ('e', 'd', 'c', ST_GeomFromText('POINT(229 3)')),
  ('o', 'x', 'k', ST_GeomFromText('POINT(187 155)')),
  ('o', 'b', 'k', ST_GeomFromText('POINT(208 150)')),
  ('d', 'a', 'j', ST_GeomFromText('POINT(70 87)')),
  ('f', 'e', 'k', ST_GeomFromText('POINT(156 96)')),
  ('u', 'y', 'p', ST_GeomFromText('POINT(239 193)')),
  ('n', 'v', 'p', ST_GeomFromText('POINT(223 98)')),
  ('z', 'j', 'r', ST_GeomFromText('POINT(87 89)')),
  ('h', 'x', 'x', ST_GeomFromText('POINT(92 0)')),
  ('r', 'v', 'r', ST_GeomFromText('POINT(159 139)')),
  ('v', 'g', 'g', ST_GeomFromText('POINT(16 229)')),
  ('z', 'k', 'u', ST_GeomFromText('POINT(99 52)')),
  ('p', 'p', 'o', ST_GeomFromText('POINT(105 125)')),
  ('w', 'h', 'y', ST_GeomFromText('POINT(105 154)')),
  ('v', 'y', 'z', ST_GeomFromText('POINT(134 238)')),
  ('x', 'o', 'o', ST_GeomFromText('POINT(178 88)')),
  ('z', 'w', 'd', ST_GeomFromText('POINT(123 60)')),
  ('q', 'f', 'u', ST_GeomFromText('POINT(64 90)')),
  ('s', 'n', 't', ST_GeomFromText('POINT(50 138)')),
  ('v', 'p', 't', ST_GeomFromText('POINT(114 91)')),
  ('a', 'o', 'n', ST_GeomFromText('POINT(78 43)')),
  ('k', 'u', 'd', ST_GeomFromText('POINT(185 161)')),
  ('w', 'd', 'n', ST_GeomFromText('POINT(25 92)')),
  ('k', 'w', 'a', ST_GeomFromText('POINT(59 238)')),
  ('t', 'c', 'f', ST_GeomFromText('POINT(65 87)')),
  ('g', 's', 'p', ST_GeomFromText('POINT(238 126)')),
  ('d', 'n', 'y', ST_GeomFromText('POINT(107 173)')),
  ('l', 'a', 'w', ST_GeomFromText('POINT(125 152)')),
  ('m', 'd', 'j', ST_GeomFromText('POINT(146 53)')),
  ('q', 'm', 'c', ST_GeomFromText('POINT(217 187)')),
  ('i', 'r', 'r', ST_GeomFromText('POINT(6 113)')),
  ('e', 'j', 'b', ST_GeomFromText('POINT(37 83)')),
  ('w', 'w', 'h', ST_GeomFromText('POINT(83 199)')),
  ('k', 'b', 's', ST_GeomFromText('POINT(170 64)')),
  ('s', 'b', 'c', ST_GeomFromText('POINT(163 130)')),
  ('c', 'h', 'a', ST_GeomFromText('POINT(141 3)')),
  ('k', 'j', 'u', ST_GeomFromText('POINT(143 76)')),
  ('r', 'h', 'o', ST_GeomFromText('POINT(243 92)')),
  ('i', 'd', 'b', ST_GeomFromText('POINT(205 13)')),
  ('r', 'y', 'q', ST_GeomFromText('POINT(138 8)')),
  ('m', 'o', 'i', ST_GeomFromText('POINT(36 45)')),
  ('v', 'g', 'm', ST_GeomFromText('POINT(0 40)')),
  ('f', 'e', 'i', ST_GeomFromText('POINT(76 6)')),
  ('c', 'q', 'q', ST_GeomFromText('POINT(115 248)')),
  ('x', 'c', 'i', ST_GeomFromText('POINT(29 74)')),
  ('l', 's', 't', ST_GeomFromText('POINT(83 18)')),
  ('t', 't', 'a', ST_GeomFromText('POINT(26 168)')),
  ('u', 'n', 'x', ST_GeomFromText('POINT(200 110)')),
  ('j', 'b', 'd', ST_GeomFromText('POINT(216 136)')),
  ('s', 'p', 'w', ST_GeomFromText('POINT(38 156)')),
  ('f', 'b', 'v', ST_GeomFromText('POINT(29 186)')),
  ('v', 'e', 'r', ST_GeomFromText('POINT(149 40)')),
  ('v', 't', 'm', ST_GeomFromText('POINT(184 24)')),
  ('y', 'g', 'a', ST_GeomFromText('POINT(219 105)')),
  ('s', 'f', 'i', ST_GeomFromText('POINT(114 130)')),
  ('e', 'q', 'h', ST_GeomFromText('POINT(203 135)')),
  ('h', 'g', 'b', ST_GeomFromText('POINT(9 208)')),
  ('o', 'l', 'r', ST_GeomFromText('POINT(245 79)')),
  ('s', 's', 'v', ST_GeomFromText('POINT(238 198)')),
  ('w', 'w', 'z', ST_GeomFromText('POINT(209 232)')),
  ('v', 'd', 'n', ST_GeomFromText('POINT(30 193)')),
  ('q', 'w', 'k', ST_GeomFromText('POINT(133 18)')),
  ('o', 'h', 'o', ST_GeomFromText('POINT(42 140)')),
  ('f', 'f', 'h', ST_GeomFromText('POINT(145 1)')),
  ('u', 's', 'r', ST_GeomFromText('POINT(70 62)')),
  ('x', 'n', 'q', ST_GeomFromText('POINT(33 86)')),
  ('u', 'p', 'v', ST_GeomFromText('POINT(232 220)')),
  ('z', 'e', 'a', ST_GeomFromText('POINT(130 69)')),
  ('r', 'u', 'z', ST_GeomFromText('POINT(243 241)')),
  ('b', 'n', 't', ST_GeomFromText('POINT(120 12)')),
  ('u', 'f', 's', ST_GeomFromText('POINT(190 212)')),
  ('a', 'd', 'q', ST_GeomFromText('POINT(235 191)')),
  ('f', 'q', 'm', ST_GeomFromText('POINT(176 2)')),
  ('n', 'c', 's', ST_GeomFromText('POINT(218 163)')),
  ('e', 'm', 'h', ST_GeomFromText('POINT(163 108)')),
  ('c', 'f', 'l', ST_GeomFromText('POINT(220 115)')),
  ('c', 'v', 'q', ST_GeomFromText('POINT(66 45)')),
  ('w', 'v', 'x', ST_GeomFromText('POINT(251 220)')),
  ('f', 'w', 'z', ST_GeomFromText('POINT(146 149)')),
  ('h', 'n', 'h', ST_GeomFromText('POINT(148 128)')),
  ('y', 'k', 'v', ST_GeomFromText('POINT(28 110)')),
  ('c', 'x', 'q', ST_GeomFromText('POINT(13 13)')),
  ('e', 'd', 's', ST_GeomFromText('POINT(91 190)')),
  ('c', 'w', 'c', ST_GeomFromText('POINT(10 231)')),
  ('u', 'j', 'n', ST_GeomFromText('POINT(250 21)')),
  ('w', 'n', 'x', ST_GeomFromText('POINT(141 69)')),
  ('f', 'p', 'y', ST_GeomFromText('POINT(228 246)')),
  ('d', 'q', 'f', ST_GeomFromText('POINT(194 22)')),
  ('d', 'z', 'l', ST_GeomFromText('POINT(233 181)')),
  ('c', 'a', 'q', ST_GeomFromText('POINT(183 96)')),
  ('m', 'i', 'd', ST_GeomFromText('POINT(117 226)')),
  ('z', 'y', 'y', ST_GeomFromText('POINT(62 81)')),
  ('g', 'v', 'm', ST_GeomFromText('POINT(66 158)'));
--#
-- source: t/gis-rtree.test:647
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(61 203)') where  c1 like 'y%';
--#
-- source: t/gis-rtree.test:648
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(202 194)') where  c1 like 'f%';
--#
-- source: t/gis-rtree.test:649
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(228 18)') where  c1 like 'h%';
--#
-- source: t/gis-rtree.test:650
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(88 18)') where  c1 like 'l%';
--#
-- source: t/gis-rtree.test:651
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(176 94)') where  c1 like 'e%';
--#
-- source: t/gis-rtree.test:652
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(44 47)') where  c1 like 'g%';
--#
-- source: t/gis-rtree.test:653
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(95 191)') where  c1 like 'b%';
--#
-- source: t/gis-rtree.test:654
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(179 218)') where  c1 like 'y%';
--#
-- source: t/gis-rtree.test:655
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(239 40)') where  c1 like 'g%';
--#
-- source: t/gis-rtree.test:656
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(248 41)') where  c1 like 'q%';
--#
-- source: t/gis-rtree.test:657
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(167 82)') where  c1 like 't%';
--#
-- source: t/gis-rtree.test:658
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(13 104)') where  c1 like 'u%';
--#
-- source: t/gis-rtree.test:659
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(139 84)') where  c1 like 'a%';
--#
-- source: t/gis-rtree.test:660
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(145 108)') where  c1 like 'p%';
--#
-- source: t/gis-rtree.test:661
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(147 57)') where  c1 like 't%';
--#
-- source: t/gis-rtree.test:662
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(217 144)') where  c1 like 'n%';
--#
-- source: t/gis-rtree.test:663
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(160 224)') where  c1 like 'w%';
--#
-- source: t/gis-rtree.test:664
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(38 28)') where  c1 like 'j%';
--#
-- source: t/gis-rtree.test:665
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(104 114)') where  c1 like 'q%';
--#
-- source: t/gis-rtree.test:666
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(88 19)') where  c1 like 'c%';
--#
-- source: t/gis-rtree.test:667
INSERT INTO t1 (c2, c1, c3, spatial_point) VALUES
  ('f', 'x', 'p', ST_GeomFromText('POINT(92 181)')),
  ('s', 'i', 'c', ST_GeomFromText('POINT(49 60)')),
  ('c', 'c', 'i', ST_GeomFromText('POINT(7 57)')),
  ('n', 'g', 'k', ST_GeomFromText('POINT(252 105)')),
  ('g', 'b', 'm', ST_GeomFromText('POINT(180 11)')),
  ('u', 'l', 'r', ST_GeomFromText('POINT(32 90)')),
  ('c', 'x', 'e', ST_GeomFromText('POINT(143 24)')),
  ('x', 'u', 'a', ST_GeomFromText('POINT(123 92)')),
  ('s', 'b', 'h', ST_GeomFromText('POINT(190 108)')),
  ('c', 'x', 'b', ST_GeomFromText('POINT(104 100)')),
  ('i', 'd', 't', ST_GeomFromText('POINT(214 104)')),
  ('r', 'w', 'g', ST_GeomFromText('POINT(29 67)')),
  ('b', 'f', 'g', ST_GeomFromText('POINT(149 46)')),
  ('r', 'r', 'd', ST_GeomFromText('POINT(242 196)')),
  ('j', 'l', 'a', ST_GeomFromText('POINT(90 196)')),
  ('e', 't', 'b', ST_GeomFromText('POINT(190 64)')),
  ('l', 'x', 'w', ST_GeomFromText('POINT(250 73)')),
  ('q', 'y', 'r', ST_GeomFromText('POINT(120 182)')),
  ('s', 'j', 'a', ST_GeomFromText('POINT(180 175)')),
  ('n', 'i', 'y', ST_GeomFromText('POINT(124 136)')),
  ('s', 'x', 's', ST_GeomFromText('POINT(176 209)')),
  ('u', 'f', 's', ST_GeomFromText('POINT(215 173)')),
  ('m', 'j', 'x', ST_GeomFromText('POINT(44 140)')),
  ('v', 'g', 'x', ST_GeomFromText('POINT(177 233)')),
  ('u', 't', 'b', ST_GeomFromText('POINT(136 197)')),
  ('f', 'g', 'b', ST_GeomFromText('POINT(10 8)')),
  ('v', 'c', 'j', ST_GeomFromText('POINT(13 81)')),
  ('d', 's', 'q', ST_GeomFromText('POINT(200 100)')),
  ('a', 'p', 'j', ST_GeomFromText('POINT(33 40)')),
  ('i', 'c', 'g', ST_GeomFromText('POINT(168 204)')),
  ('k', 'h', 'i', ST_GeomFromText('POINT(93 243)')),
  ('s', 'b', 's', ST_GeomFromText('POINT(157 13)')),
  ('v', 'l', 'l', ST_GeomFromText('POINT(103 6)')),
  ('r', 'b', 'k', ST_GeomFromText('POINT(244 137)')),
  ('l', 'd', 'r', ST_GeomFromText('POINT(162 254)')),
  ('q', 'b', 'z', ST_GeomFromText('POINT(136 246)')),
  ('x', 'x', 'p', ST_GeomFromText('POINT(120 37)')),
  ('m', 'e', 'z', ST_GeomFromText('POINT(203 167)')),
  ('q', 'n', 'p', ST_GeomFromText('POINT(94 119)')),
  ('b', 'g', 'u', ST_GeomFromText('POINT(93 248)')),
  ('r', 'v', 'v', ST_GeomFromText('POINT(53 88)')),
  ('y', 'a', 'i', ST_GeomFromText('POINT(98 219)')),
  ('a', 's', 'g', ST_GeomFromText('POINT(173 138)')),
  ('c', 'a', 't', ST_GeomFromText('POINT(235 135)')),
  ('q', 'm', 'd', ST_GeomFromText('POINT(224 208)')),
  ('e', 'p', 'k', ST_GeomFromText('POINT(161 238)')),
  ('n', 'g', 'q', ST_GeomFromText('POINT(35 204)')),
  ('t', 't', 'x', ST_GeomFromText('POINT(230 178)')),
  ('w', 'f', 'a', ST_GeomFromText('POINT(150 221)')),
  ('z', 'm', 'z', ST_GeomFromText('POINT(119 42)')),
  ('l', 'j', 's', ST_GeomFromText('POINT(97 96)')),
  ('f', 'z', 'x', ST_GeomFromText('POINT(208 65)')),
  ('i', 'v', 'c', ST_GeomFromText('POINT(145 79)')),
  ('l', 'f', 'k', ST_GeomFromText('POINT(83 234)')),
  ('u', 'a', 's', ST_GeomFromText('POINT(250 49)')),
  ('o', 'k', 'p', ST_GeomFromText('POINT(46 50)')),
  ('d', 'e', 'z', ST_GeomFromText('POINT(30 198)')),
  ('r', 'r', 'l', ST_GeomFromText('POINT(78 189)')),
  ('y', 'l', 'f', ST_GeomFromText('POINT(188 132)')),
  ('d', 'q', 'm', ST_GeomFromText('POINT(247 107)')),
  ('p', 'j', 'n', ST_GeomFromText('POINT(148 227)')),
  ('b', 'o', 'i', ST_GeomFromText('POINT(172 25)')),
  ('e', 'v', 'd', ST_GeomFromText('POINT(94 248)')),
  ('q', 'd', 'f', ST_GeomFromText('POINT(15 29)')),
  ('w', 'b', 'b', ST_GeomFromText('POINT(74 111)')),
  ('g', 'q', 'f', ST_GeomFromText('POINT(107 215)')),
  ('o', 'h', 'r', ST_GeomFromText('POINT(25 168)')),
  ('u', 't', 'w', ST_GeomFromText('POINT(251 188)')),
  ('h', 's', 'w', ST_GeomFromText('POINT(254 247)')),
  ('f', 'f', 'b', ST_GeomFromText('POINT(166 103)'));
--#
-- source: t/gis-rtree.test:739
INSERT INTO t1 (c2, c1, c3, spatial_point) VALUES
  ('l', 'c', 'l', ST_GeomFromText('POINT(202 98)')),
  ('k', 'c', 'b', ST_GeomFromText('POINT(46 206)')),
  ('r', 'y', 'm', ST_GeomFromText('POINT(74 140)')),
  ('y', 'z', 'd', ST_GeomFromText('POINT(200 160)')),
  ('s', 'y', 's', ST_GeomFromText('POINT(156 205)')),
  ('u', 'v', 'p', ST_GeomFromText('POINT(86 82)')),
  ('j', 's', 's', ST_GeomFromText('POINT(91 233)')),
  ('x', 'j', 'f', ST_GeomFromText('POINT(3 14)')),
  ('l', 'z', 'v', ST_GeomFromText('POINT(123 156)')),
  ('h', 'i', 'o', ST_GeomFromText('POINT(145 229)')),
  ('o', 'r', 'd', ST_GeomFromText('POINT(15 22)')),
  ('f', 'x', 't', ST_GeomFromText('POINT(21 60)')),
  ('t', 'g', 'h', ST_GeomFromText('POINT(50 153)')),
  ('g', 'u', 'b', ST_GeomFromText('POINT(82 85)')),
  ('v', 'a', 'p', ST_GeomFromText('POINT(231 178)')),
  ('n', 'v', 'o', ST_GeomFromText('POINT(183 25)')),
  ('j', 'n', 'm', ST_GeomFromText('POINT(50 144)')),
  ('e', 'f', 'i', ST_GeomFromText('POINT(46 16)')),
  ('d', 'w', 'a', ST_GeomFromText('POINT(66 6)')),
  ('f', 'x', 'a', ST_GeomFromText('POINT(107 197)')),
  ('m', 'o', 'a', ST_GeomFromText('POINT(142 80)')),
  ('q', 'l', 'g', ST_GeomFromText('POINT(251 23)')),
  ('c', 's', 's', ST_GeomFromText('POINT(158 43)')),
  ('y', 'd', 'o', ST_GeomFromText('POINT(196 228)')),
  ('d', 'p', 'l', ST_GeomFromText('POINT(107 5)')),
  ('h', 'a', 'b', ST_GeomFromText('POINT(183 166)')),
  ('m', 'w', 'p', ST_GeomFromText('POINT(19 59)')),
  ('b', 'y', 'o', ST_GeomFromText('POINT(178 30)')),
  ('x', 'w', 'i', ST_GeomFromText('POINT(168 94)')),
  ('t', 'k', 'z', ST_GeomFromText('POINT(171 5)')),
  ('r', 'm', 'a', ST_GeomFromText('POINT(222 19)')),
  ('u', 'v', 'e', ST_GeomFromText('POINT(224 80)')),
  ('q', 'r', 'k', ST_GeomFromText('POINT(212 218)')),
  ('d', 'p', 'j', ST_GeomFromText('POINT(169 7)')),
  ('d', 'r', 'v', ST_GeomFromText('POINT(193 23)')),
  ('n', 'y', 'y', ST_GeomFromText('POINT(130 178)')),
  ('m', 'z', 'r', ST_GeomFromText('POINT(81 200)')),
  ('j', 'e', 'w', ST_GeomFromText('POINT(145 239)')),
  ('v', 'h', 'x', ST_GeomFromText('POINT(24 105)')),
  ('z', 'm', 'a', ST_GeomFromText('POINT(175 129)')),
  ('b', 'c', 'v', ST_GeomFromText('POINT(213 10)')),
  ('t', 't', 'u', ST_GeomFromText('POINT(2 129)')),
  ('r', 's', 'v', ST_GeomFromText('POINT(209 192)')),
  ('x', 'p', 'g', ST_GeomFromText('POINT(43 63)')),
  ('t', 'e', 'u', ST_GeomFromText('POINT(139 210)')),
  ('l', 'e', 't', ST_GeomFromText('POINT(245 148)')),
  ('a', 'i', 'k', ST_GeomFromText('POINT(167 195)')),
  ('m', 'o', 'h', ST_GeomFromText('POINT(206 120)')),
  ('g', 'z', 's', ST_GeomFromText('POINT(169 240)')),
  ('z', 'u', 's', ST_GeomFromText('POINT(202 120)')),
  ('i', 'b', 'a', ST_GeomFromText('POINT(216 18)')),
  ('w', 'y', 'g', ST_GeomFromText('POINT(119 236)')),
  ('h', 'y', 'p', ST_GeomFromText('POINT(161 24)'));
--#
-- source: t/gis-rtree.test:793
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(33 100)') where  c1 like 't%';
--#
-- source: t/gis-rtree.test:794
UPDATE t1 set spatial_point=ST_GeomFromText('POINT(41 46)') where  c1 like 'f%';
--#
-- source: t/gis-rtree.test:802
create table t1 (a geometry not null SRID 0, spatial index(a));
--#
-- source: t/gis-rtree.test:803
insert into t1 values (POINT(1.1517219314031e+164, 131072));
--#
-- source: t/gis-rtree.test:804
insert into t1 values (POINT(9.1248812352444e+192, 2.9740338169556e+284));
--#
-- source: t/gis-rtree.test:805
insert into t1 values (POINT(4.7783097267365e-299, -0));
--#
-- source: t/gis-rtree.test:806
insert into t1 values (POINT(1.49166814624e-154, 2.0880974297595e-53));
--#
-- source: t/gis-rtree.test:807
insert into t1 values (POINT(4.0917382598702e+149, 1.2024538023802e+111));
--#
-- source: t/gis-rtree.test:808
insert into t1 values (POINT(2.0349165139404e+236, 2.9993936277913e-241));
--#
-- source: t/gis-rtree.test:809
insert into t1 values (POINT(2.5243548967072e-29, 1.2024538023802e+111));
--#
-- source: t/gis-rtree.test:810
insert into t1 values (POINT(0, 6.9835074892995e-251));
--#
-- source: t/gis-rtree.test:811
insert into t1 values (POINT(2.0880974297595e-53, 3.1050361846014e+231));
--#
-- source: t/gis-rtree.test:812
insert into t1 values (POINT(2.8728483499323e-188, 2.4600631144627e+260));
--#
-- source: t/gis-rtree.test:813
insert into t1 values (POINT(3.0517578125e-05, 2.0349165139404e+236));
--#
-- source: t/gis-rtree.test:814
insert into t1 values (POINT(1.1517219314031e+164, 1.1818212630766e-125));
--#
-- source: t/gis-rtree.test:815
insert into t1 values (POINT(2.481040258324e-265, 5.7766220027675e-275));
--#
-- source: t/gis-rtree.test:816
insert into t1 values (POINT(2.0880974297595e-53, 2.5243548967072e-29));
--#
-- source: t/gis-rtree.test:817
insert into t1 values (POINT(5.7766220027675e-275, 9.9464647281957e+86));
--#
-- source: t/gis-rtree.test:818
insert into t1 values (POINT(2.2181357552967e+130, 3.7857669957337e-270));
--#
-- source: t/gis-rtree.test:819
insert into t1 values (POINT(4.5767114681874e-246, 3.6893488147419e+19));
--#
-- source: t/gis-rtree.test:820
insert into t1 values (POINT(4.5767114681874e-246, 3.7537584144024e+255));
--#
-- source: t/gis-rtree.test:821
insert into t1 values (POINT(3.7857669957337e-270, 1.8033161362863e-130));
--#
-- source: t/gis-rtree.test:822
insert into t1 values (POINT(0, 5.8774717541114e-39));
--#
-- source: t/gis-rtree.test:823
insert into t1 values (POINT(1.1517219314031e+164, 2.2761049594727e-159));
--#
-- source: t/gis-rtree.test:824
insert into t1 values (POINT(6.243497100632e+144, 3.7857669957337e-270));
--#
-- source: t/gis-rtree.test:825
insert into t1 values (POINT(3.7857669957337e-270, 2.6355494858076e-82));
--#
-- source: t/gis-rtree.test:826
insert into t1 values (POINT(2.0349165139404e+236, 3.8518598887745e-34));
--#
-- source: t/gis-rtree.test:827
insert into t1 values (POINT(4.6566128730774e-10, 2.0880974297595e-53));
--#
-- source: t/gis-rtree.test:828
insert into t1 values (POINT(2.0880974297595e-53, 1.8827498946116e-183));
--#
-- source: t/gis-rtree.test:829
insert into t1 values (POINT(1.8033161362863e-130, 9.1248812352444e+192));
--#
-- source: t/gis-rtree.test:830
insert into t1 values (POINT(4.7783097267365e-299, 2.2761049594727e-159));
--#
-- source: t/gis-rtree.test:831
insert into t1 values (POINT(1.94906280228e+289, 1.2338789709327e-178));
--#
-- source: t/gis-rtree.test:839
CREATE TABLE t1(foo GEOMETRY NOT NULL SRID 0, SPATIAL INDEX(foo) );
--#
-- source: t/gis-rtree.test:841
INSERT INTO t1(foo) VALUES (NULL);
--#
-- source: t/gis-rtree.test:845
INSERT INTO t1(foo) VALUES ('');
--#
-- source: t/gis-rtree.test:853
CREATE TABLE t1 (a INT AUTO_INCREMENT, b POINT NOT NULL SRID 0, KEY (a), SPATIAL KEY (b));
--#
-- source: t/gis-rtree.test:855
INSERT INTO t1 (b) VALUES (ST_GeomFromText('POINT(1 2)'));
--#
-- source: t/gis-rtree.test:856
INSERT INTO t1 (b) SELECT b FROM t1;
--#
-- source: t/gis-rtree.test:870
CREATE TABLE t1 (a INT, b GEOMETRY NOT NULL SRID 0, SPATIAL KEY b(b));
--#
-- source: t/gis-rtree.test:871
INSERT INTO t1 VALUES (1, ST_GEOMFROMTEXT('LINESTRING(1102218.456 1,2000000 2)'));
--#
-- source: t/gis-rtree.test:872
INSERT INTO t1 VALUES (2, ST_GEOMFROMTEXT('LINESTRING(1102218.456 1,2000000 2)'));
--#
-- source: t/gis-rtree.test:875
SELECT COUNT(*) FROM t1 WHERE
  MBRINTERSECTS(b, ST_GEOMFROMTEXT('LINESTRING(1 1,1102219 2)') );
--#
-- source: t/gis-rtree.test:877
SELECT COUNT(*) FROM t1 IGNORE INDEX (b) WHERE
  MBRINTERSECTS(b, ST_GEOMFROMTEXT('LINESTRING(1 1,1102219 2)') );
--#
-- source: t/gis-rtree.test:886
CREATE TABLE t1(a LINESTRING NOT NULL SRID 0, SPATIAL KEY(a));
--#
-- source: t/gis-rtree.test:887
INSERT INTO t1 VALUES
  (ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)')),
  (ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)'));
--#
-- source: t/gis-rtree.test:890
EXPLAIN SELECT 1 FROM t1 WHERE a = ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:891
SELECT 1 FROM t1 WHERE a = ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:893
EXPLAIN SELECT 1 FROM t1 WHERE a < ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:895
SELECT 1 FROM t1 WHERE a < ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:897
EXPLAIN SELECT 1 FROM t1 WHERE a <= ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:899
SELECT 1 FROM t1 WHERE a <= ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:901
EXPLAIN SELECT 1 FROM t1 WHERE a > ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:903
SELECT 1 FROM t1 WHERE a > ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:905
EXPLAIN SELECT 1 FROM t1 WHERE a >= ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:907
SELECT 1 FROM t1 WHERE a >= ST_GEOMFROMTEXT('LINESTRING(-1 -1, 1 -1, -1 -1, -1 1, 1 1)');
--#
-- source: t/gis-rtree.test:915
CREATE TABLE t1(a GEOMETRY NOT NULL SRID 0,SPATIAL INDEX a(a));
--#
-- source: t/gis-rtree.test:926
INSERT INTO t1 VALUES (ST_GeomFromText('Polygon((40 40,60 40,60 60,40 60,40 40))'));
--#
-- source: t/gis-rtree.test:944
CREATE TABLE t1(a LINESTRING NOT NULL SRID 0, b GEOMETRY NOT NULL SRID 0,
  SPATIAL KEY(a), SPATIAL KEY(b)) ENGINE=MyISAM;
--#
-- source: t/gis-rtree.test:947
INSERT INTO t1 VALUES(ST_GEOMFROMTEXT("point (0 0)"), ST_GEOMFROMTEXT("point (1 1)"));
--#
-- source: t/gis-rtree.test:949
INSERT IGNORE INTO t1 SET a=ST_GEOMFROMTEXT("point (-6 0)"), b=ST_GEOMFROMTEXT("error");
--#
-- source: t/gis-rtree.test:951
INSERT IGNORE INTO t1 SET a=ST_GEOMFROMTEXT("point (-6 0)"), b=NULL;
--#
-- source: t/gis-rtree.test:952
SELECT ST_ASTEXT(a), ST_ASTEXT(b) FROM t1;
--#
-- source: t/gis-rtree.test:955
CREATE TABLE t1(a INT NOT NULL, b GEOMETRY NOT NULL SRID 0,
  KEY(a), SPATIAL KEY(b)) ENGINE=MyISAM;
--#
-- source: t/gis-rtree.test:957
INSERT INTO t1 VALUES(0, ST_GEOMFROMTEXT("point (1 1)"));
--#
-- source: t/gis-rtree.test:959
INSERT IGNORE INTO t1 SET a=0, b=ST_GEOMFROMTEXT("error");
--#
-- source: t/gis-rtree.test:961
INSERT IGNORE INTO t1 SET a=1, b=NULL;
--#
-- source: t/gis-rtree.test:962
SELECT a, ST_ASTEXT(b) FROM t1;
--#
-- source: t/gis-rtree.test:974
CREATE TABLE t1 (g GEOMETRY NOT NULL SRID 0, SPATIAL KEY (g)) ENGINE=MyISAM;
--#
-- source: t/gis-rtree.test:975
DELETE FROM t1 WHERE ST_DISJOINT(g, POINT(1,1));
--#
-- source: t/gis.test:19
DROP TABLE IF EXISTS t1, gis_point, gis_line, gis_polygon, gis_multi_point, gis_multi_line, gis_multi_polygon, gis_geometrycollection, gis_geometry;
--#
-- source: t/gis.test:22
CREATE TABLE gis_point (fid INTEGER NOT NULL PRIMARY KEY, g POINT);
--#
-- source: t/gis.test:23
CREATE TABLE gis_line  (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING);
--#
-- source: t/gis.test:24
CREATE TABLE gis_polygon   (fid INTEGER NOT NULL PRIMARY KEY, g POLYGON);
--#
-- source: t/gis.test:25
CREATE TABLE gis_multi_point (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOINT);
--#
-- source: t/gis.test:26
CREATE TABLE gis_multi_line (fid INTEGER NOT NULL PRIMARY KEY, g MULTILINESTRING);
--#
-- source: t/gis.test:27
CREATE TABLE gis_multi_polygon  (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOLYGON);
--#
-- source: t/gis.test:28
CREATE TABLE gis_geometrycollection  (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRYCOLLECTION);
--#
-- source: t/gis.test:29
CREATE TABLE gis_geometry (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY);
--#
-- source: t/gis.test:41
INSERT INTO gis_point VALUES 
(101, ST_PointFromText('POINT(10 10)')),
(102, ST_PointFromText('POINT(20 10)')),
(103, ST_PointFromText('POINT(20 20)')),
(104, ST_PointFromWKB(ST_AsWKB(ST_PointFromText('POINT(10 20)'))));
--#
-- source: t/gis.test:47
INSERT INTO gis_line VALUES
(105, ST_LineFromText('LINESTRING(0 0,0 10,10 0)')),
(106, ST_LineStringFromText('LINESTRING(10 10,20 10,20 20,10 20,10 10)')),
(107, ST_LineStringFromWKB(ST_AsWKB(LineString(Point(10, 10), Point(40, 10)))));
--#
-- source: t/gis.test:52
INSERT INTO gis_polygon VALUES
(108, ST_PolygonFromText('POLYGON((10 10,20 10,20 20,10 20,10 10))')),
(109, ST_PolyFromText('POLYGON((0 0,50 0,50 50,0 50,0 0), (10 10,20 10,20 20,10 20,10 10))')),
(110, ST_PolyFromWKB(ST_AsWKB(Polygon(LineString(Point(0, 0), Point(30, 0), Point(30, 30), Point(0, 0))))));
--#
-- source: t/gis.test:57
INSERT INTO gis_multi_point VALUES
(111, ST_MultiPointFromText('MULTIPOINT(0 0,10 10,10 20,20 20)')),
(112, ST_MPointFromText('MULTIPOINT(1 1,11 11,11 21,21 21)')),
(113, ST_MPointFromWKB(ST_AsWKB(MultiPoint(Point(3, 6), Point(4, 10)))));
--#
-- source: t/gis.test:62
INSERT INTO gis_multi_line VALUES
(114, ST_MultiLineStringFromText('MULTILINESTRING((10 48,10 21,10 0),(16 0,16 23,16 48))')),
(115, ST_MLineFromText('MULTILINESTRING((10 48,10 21,10 0))')),
(116, ST_MLineFromWKB(ST_AsWKB(MultiLineString(LineString(Point(1, 2), Point(3, 5)), LineString(Point(2, 5), Point(5, 8), Point(21, 7))))));
--#
-- source: t/gis.test:68
INSERT INTO gis_multi_polygon VALUES
(117, ST_MultiPolygonFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))')),
(118, ST_MPolyFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))')),
(119, ST_MPolyFromWKB(ST_AsWKB(MultiPolygon(Polygon(LineString(Point(0, 3), Point(3, 3), Point(3, 0), Point(0, 3)))))));
--#
-- source: t/gis.test:73
INSERT INTO gis_geometrycollection VALUES
(120, ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))')),
(121, ST_GeometryFromWKB(ST_AsWKB(GeometryCollection(Point(44, 6), LineString(Point(3, 6), Point(7, 9))))));
--#
-- source: t/gis.test:77
INSERT into gis_geometry SELECT * FROM gis_point;
--#
-- source: t/gis.test:78
INSERT into gis_geometry SELECT * FROM gis_line;
--#
-- source: t/gis.test:79
INSERT into gis_geometry SELECT * FROM gis_polygon;
--#
-- source: t/gis.test:80
INSERT into gis_geometry SELECT * FROM gis_multi_point;
--#
-- source: t/gis.test:81
INSERT into gis_geometry SELECT * FROM gis_multi_line;
--#
-- source: t/gis.test:82
INSERT into gis_geometry SELECT * FROM gis_multi_polygon;
--#
-- source: t/gis.test:83
INSERT into gis_geometry SELECT * FROM gis_geometrycollection;
--#
-- source: t/gis.test:85
SELECT fid, ST_AsText(g) FROM gis_point;
--#
-- source: t/gis.test:86
SELECT fid, ST_AsText(g) FROM gis_line;
--#
-- source: t/gis.test:87
SELECT fid, ST_AsText(g) FROM gis_polygon;
--#
-- source: t/gis.test:88
SELECT fid, ST_AsText(g) FROM gis_multi_point;
--#
-- source: t/gis.test:89
SELECT fid, ST_AsText(g) FROM gis_multi_line;
--#
-- source: t/gis.test:90
SELECT fid, ST_AsText(g) FROM gis_multi_polygon;
--#
-- source: t/gis.test:91
SELECT fid, ST_AsText(g) FROM gis_geometrycollection;
--#
-- source: t/gis.test:92
SELECT fid, ST_AsText(g) FROM gis_geometry;
--#
-- source: t/gis.test:94
SELECT fid, ST_Dimension(g) FROM gis_geometry;
--#
-- source: t/gis.test:95
SELECT fid, ST_GeometryType(g) FROM gis_geometry;
--#
-- source: t/gis.test:96
SELECT fid, ST_IsEmpty(g) FROM gis_geometry;
--#
-- source: t/gis.test:97
SELECT fid, ST_AsText(ST_Envelope(g)) FROM gis_geometry;
--#
-- source: t/gis.test:98
explain select ST_Dimension(g), ST_GeometryType(g), ST_IsEmpty(g), ST_AsText(ST_Envelope(g)) from gis_geometry;
--#
-- source: t/gis.test:100
SELECT fid, ST_X(g) FROM gis_point;
--#
-- source: t/gis.test:101
SELECT fid, ST_Y(g) FROM gis_point;
--#
-- source: t/gis.test:102
explain select ST_X(g),ST_Y(g) FROM gis_point;
--#
-- source: t/gis.test:104
SELECT fid, ST_AsText(ST_StartPoint(g)) FROM gis_line;
--#
-- source: t/gis.test:105
SELECT fid, ST_AsText(ST_EndPoint(g)) FROM gis_line;
--#
-- source: t/gis.test:106
SELECT fid, ST_Length(g) FROM gis_line;
--#
-- source: t/gis.test:107
SELECT fid, ST_NumPoints(g) FROM gis_line;
--#
-- source: t/gis.test:108
SELECT fid, ST_AsText(ST_PointN(g, 2)) FROM gis_line;
--#
-- source: t/gis.test:109
SELECT fid, ST_IsClosed(g) FROM gis_line;
--#
-- source: t/gis.test:110
explain select ST_AsText(ST_StartPoint(g)),ST_AsText(ST_EndPoint(g)),ST_Length(g),ST_NumPoints(g),ST_AsText(ST_PointN(g, 2)),ST_IsClosed(g) FROM gis_line;
--#
-- source: t/gis.test:112
SELECT fid, ST_AsText(ST_Centroid(g)) FROM gis_polygon;
--#
-- source: t/gis.test:113
SELECT fid, ST_Area(g) FROM gis_polygon;
--#
-- source: t/gis.test:114
SELECT fid, ST_AsText(ST_ExteriorRing(g)) FROM gis_polygon;
--#
-- source: t/gis.test:115
SELECT fid, ST_NumInteriorRings(g) FROM gis_polygon;
--#
-- source: t/gis.test:116
SELECT fid, ST_AsText(ST_InteriorRingN(g, 1)) FROM gis_polygon;
--#
-- source: t/gis.test:117
explain select ST_AsText(ST_Centroid(g)),ST_Area(g),ST_AsText(ST_ExteriorRing(g)),ST_NumInteriorRings(g),ST_AsText(ST_InteriorRingN(g, 1)) FROM gis_polygon;
--#
-- source: t/gis.test:119
SELECT fid, ST_IsClosed(g) FROM gis_multi_line;
--#
-- source: t/gis.test:121
SELECT fid, ST_AsText(ST_Centroid(g)) FROM gis_multi_polygon;
--#
-- source: t/gis.test:122
SELECT fid, ST_Area(g) FROM gis_multi_polygon;
--#
-- source: t/gis.test:124
SELECT fid, ST_NumGeometries(g) from gis_multi_point;
--#
-- source: t/gis.test:125
SELECT fid, ST_NumGeometries(g) from gis_multi_line;
--#
-- source: t/gis.test:126
SELECT fid, ST_NumGeometries(g) from gis_multi_polygon;
--#
-- source: t/gis.test:127
SELECT fid, ST_NumGeometries(g) from gis_geometrycollection;
--#
-- source: t/gis.test:128
explain SELECT fid, ST_NumGeometries(g) from gis_multi_point;
--#
-- source: t/gis.test:130
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_point;
--#
-- source: t/gis.test:131
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_line;
--#
-- source: t/gis.test:132
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_polygon;
--#
-- source: t/gis.test:133
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_geometrycollection;
--#
-- source: t/gis.test:134
SELECT fid, ST_AsText(ST_GeometryN(g, 1)) from gis_geometrycollection;
--#
-- source: t/gis.test:135
explain SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_point;
--#
-- source: t/gis.test:137
SELECT g1.fid as first, g2.fid as second,
MBRWithin(g1.g, g2.g) as w, MBRContains(g1.g, g2.g) as c, MBROverlaps(g1.g, g2.g) as o,
MBREquals(g1.g, g2.g) as e, MBRDisjoint(g1.g, g2.g) as d, ST_Touches(g1.g, g2.g) as t,
MBRIntersects(g1.g, g2.g) as i, ST_Crosses(g1.g, g2.g) as r
FROM gis_geometrycollection g1, gis_geometrycollection g2 ORDER BY first, second;
--#
-- source: t/gis.test:142
explain SELECT g1.fid as first, g2.fid as second,
MBRWithin(g1.g, g2.g) as w, MBRContains(g1.g, g2.g) as c, MBROverlaps(g1.g, g2.g) as o,
MBREquals(g1.g, g2.g) as e, MBRDisjoint(g1.g, g2.g) as d, ST_Touches(g1.g, g2.g) as t,
MBRIntersects(g1.g, g2.g) as i, ST_Crosses(g1.g, g2.g) as r
FROM gis_geometrycollection g1, gis_geometrycollection g2 ORDER BY first, second;
--#
-- source: t/gis.test:148
DROP TABLE gis_point, gis_line, gis_polygon, gis_multi_point, gis_multi_line, gis_multi_polygon, gis_geometrycollection, gis_geometry;
--#
-- source: t/gis.test:153
CREATE TABLE t1 (
  gp  point,
  ln  linestring,
  pg  polygon,
  mp  multipoint,
  mln multilinestring,
  mpg multipolygon,
  gc  geometrycollection,
  gm  geometry
);
--#
-- source: t/gis.test:165
ALTER TABLE t1 ADD fid INT NOT NULL;
--#
-- source: t/gis.test:169
SELECT ST_AsText(ST_GeometryFromWKB(ST_AsWKB(ST_GeometryFromText('POINT(1 4)'))));
--#
-- source: t/gis.test:170
explain SELECT ST_AsText(ST_GeometryFromWKB(ST_AsWKB(ST_GeometryFromText('POINT(1 4)'))));
--#
-- source: t/gis.test:171
explain SELECT ST_AsText(ST_GeometryFromWKB(ST_AsWKB(ST_PointFromText('POINT(1 4)'))));
--#
-- source: t/gis.test:172
SELECT ST_SRID(ST_GeomFromText('LineString(1 1,2 2)'));
--#
-- source: t/gis.test:173
explain SELECT ST_SRID(ST_GeomFromText('LineString(1 1,2 2)'));
--#
-- source: t/gis.test:175
explain select ST_issimple(MultiPoint(Point(3, 6), Point(4, 10))), ST_issimple(Point(3, 6));
--#
-- source: t/gis.test:177
create table t1 (a geometry not null SRID 0);
--#
-- source: t/gis.test:178
insert into t1 values (ST_GeomFromText('Point(1 2)'));
--#
-- source: t/gis.test:180
insert into t1 values ('Garbage');
--#
-- source: t/gis.test:182
insert IGNORE into t1 values ('Garbage');
--#
-- source: t/gis.test:191
create table t1(a geometry not null SRID 0, spatial index(a));
--#
-- source: t/gis.test:192
insert into t1 values
(ST_GeomFromText('POINT(1 1)')), (ST_GeomFromText('POINT(3 3)')), 
(ST_GeomFromText('POINT(4 4)')), (ST_GeomFromText('POINT(6 6)'));
--#
-- source: t/gis.test:195
select ST_AsText(a) from t1 where
  MBRContains(ST_GeomFromText('Polygon((0 0, 0 2, 2 2, 2 0, 0 0))'), a)
  or
  MBRContains(ST_GeomFromText('Polygon((2 2, 2 5, 5 5, 5 2, 2 2))'), a);
--#
-- source: t/gis.test:199
select ST_AsText(a) from t1 where
  MBRContains(ST_GeomFromText('Polygon((0 0, 0 2, 2 2, 2 0, 0 0))'), a)
  and
  MBRContains(ST_GeomFromText('Polygon((0 0, 0 7, 7 7, 7 0, 0 0))'), a);
--#
-- source: t/gis.test:205
CREATE TABLE t1 (Coordinates POINT NOT NULL SRID 0, SPATIAL INDEX(Coordinates));
--#
-- source: t/gis.test:206
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(383293632 1754448)'));
--#
-- source: t/gis.test:207
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(564952612 157516260)'));
--#
-- source: t/gis.test:208
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(903994614 180726515)'));
--#
-- source: t/gis.test:209
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(98128178 141127631)'));
--#
-- source: t/gis.test:210
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(862547902 799334546)'));
--#
-- source: t/gis.test:211
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(341989013 850270906)'));
--#
-- source: t/gis.test:212
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(803302376 93039099)'));
--#
-- source: t/gis.test:213
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(857439153 817431356)'));
--#
-- source: t/gis.test:214
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(319757546 343162742)'));
--#
-- source: t/gis.test:215
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(826341972 717484432)'));
--#
-- source: t/gis.test:216
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(305066789 201736238)'));
--#
-- source: t/gis.test:217
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(626068992 616241497)'));
--#
-- source: t/gis.test:218
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(55789424 755830108)'));
--#
-- source: t/gis.test:219
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(802874458 312435220)'));
--#
-- source: t/gis.test:220
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(153795660 551723671)'));
--#
-- source: t/gis.test:221
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(242207428 537089292)'));
--#
-- source: t/gis.test:222
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(553478119 807160039)'));
--#
-- source: t/gis.test:223
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(694605552 457472733)'));
--#
-- source: t/gis.test:224
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(987886554 792733729)'));
--#
-- source: t/gis.test:225
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(598600363 850434457)'));
--#
-- source: t/gis.test:226
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(592068275 940589376)'));
--#
-- source: t/gis.test:227
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(700705362 395370650)'));
--#
-- source: t/gis.test:228
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(33628474 558144514)'));
--#
-- source: t/gis.test:229
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(212802006 353386020)'));
--#
-- source: t/gis.test:230
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(901307256 39143977)'));
--#
-- source: t/gis.test:231
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(70870451 206374045)'));
--#
-- source: t/gis.test:232
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(240880214 696939443)'));
--#
-- source: t/gis.test:233
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(822615542 296669638)'));
--#
-- source: t/gis.test:234
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(452769551 625489999)'));
--#
-- source: t/gis.test:235
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(609104858 606565210)'));
--#
-- source: t/gis.test:236
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(177213669 851312285)'));
--#
-- source: t/gis.test:237
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(143654501 730691787)'));
--#
-- source: t/gis.test:238
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(658472325 838260052)'));
--#
-- source: t/gis.test:239
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(188164520 646358878)'));
--#
-- source: t/gis.test:240
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(630993781 786764883)'));
--#
-- source: t/gis.test:241
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(496793334 223062055)'));
--#
-- source: t/gis.test:242
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(727354258 197498696)'));
--#
-- source: t/gis.test:243
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(618432704 760982731)'));
--#
-- source: t/gis.test:244
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(755643210 831234710)'));
--#
-- source: t/gis.test:245
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(114368751 656950466)'));
--#
-- source: t/gis.test:246
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(870378686 185239202)'));
--#
-- source: t/gis.test:247
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(863324511 111258900)'));
--#
-- source: t/gis.test:248
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(882178645 685940052)'));
--#
-- source: t/gis.test:249
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(407928538 334948195)'));
--#
-- source: t/gis.test:250
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(311430051 17033395)'));
--#
-- source: t/gis.test:251
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(941513405 488643719)'));
--#
-- source: t/gis.test:252
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(868345680 85167906)'));
--#
-- source: t/gis.test:253
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(219335507 526818004)'));
--#
-- source: t/gis.test:254
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(923427958 407500026)'));
--#
-- source: t/gis.test:255
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(173176882 554421738)'));
--#
-- source: t/gis.test:256
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(194264908 669970217)'));
--#
-- source: t/gis.test:257
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(777483793 921619165)'));
--#
-- source: t/gis.test:258
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(867468912 395916497)'));
--#
-- source: t/gis.test:259
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(682601897 623112122)'));
--#
-- source: t/gis.test:260
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(227151206 796970647)'));
--#
-- source: t/gis.test:261
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(280062588 97529892)'));
--#
-- source: t/gis.test:262
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(982209849 143387099)'));
--#
-- source: t/gis.test:263
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(208788792 864388493)'));
--#
-- source: t/gis.test:264
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(829327151 616717329)'));
--#
-- source: t/gis.test:265
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(199336688 140757201)'));
--#
-- source: t/gis.test:266
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(633750724 140850093)'));
--#
-- source: t/gis.test:267
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(629400920 502096404)'));
--#
-- source: t/gis.test:268
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(226017998 848736426)'));
--#
-- source: t/gis.test:269
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(28914408 149445955)'));
--#
-- source: t/gis.test:270
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(256236452 202091290)'));
--#
-- source: t/gis.test:271
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(703867693 450501360)'));
--#
-- source: t/gis.test:272
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(872061506 481351486)'));
--#
-- source: t/gis.test:273
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(372120524 739530418)'));
--#
-- source: t/gis.test:274
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(877267982 54722420)'));
--#
-- source: t/gis.test:275
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(362642540 104419188)'));
--#
-- source: t/gis.test:276
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(851693067 642705127)'));
--#
-- source: t/gis.test:277
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(201949080 833902916)'));
--#
-- source: t/gis.test:278
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(786092225 410737872)'));
--#
-- source: t/gis.test:279
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(698291409 615419376)'));
--#
-- source: t/gis.test:280
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(27455201 897628096)'));
--#
-- source: t/gis.test:281
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(756176576 661205925)'));
--#
-- source: t/gis.test:282
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(38478189 385577496)'));
--#
-- source: t/gis.test:283
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(163302328 264496186)'));
--#
-- source: t/gis.test:284
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(234313922 192216735)'));
--#
-- source: t/gis.test:285
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(413942141 490550373)'));
--#
-- source: t/gis.test:286
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(394308025 117809834)'));
--#
-- source: t/gis.test:287
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(941051732 266369530)'));
--#
-- source: t/gis.test:288
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(599161319 313172256)'));
--#
-- source: t/gis.test:289
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(5899948 476429301)'));
--#
-- source: t/gis.test:290
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(367894677 368542487)'));
--#
-- source: t/gis.test:291
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(580848489 219587743)'));
--#
-- source: t/gis.test:292
INSERT INTO t1 VALUES(ST_GeomFromText('POINT(11247614 782797569)'));
--#
-- source: t/gis.test:295
create table t1 select ST_GeomFromWKB(St_AsWKB(POINT(1,3)));
--#
-- source: t/gis.test:299
CREATE TABLE `t1` (`object_id` bigint(20) unsigned NOT NULL default '0', `geo`
geometry NOT NULL) ENGINE=MyISAM ;
--#
-- source: t/gis.test:302
insert into t1 values ('85984',ST_GeomFromText('MULTIPOLYGON(((-115.006363
36.305435,-114.992394 36.305202,-114.991219 36.305975,-114.991163
36.306845,-114.989432 36.309452,-114.978275 36.312642,-114.977363
36.311978,-114.975327 36.312344,-114.96502 36.31597,-114.963364
36.313629,-114.961723 36.313721,-114.956398 36.316057,-114.951882
36.320979,-114.947073 36.323475,-114.945207 36.326451,-114.945207
36.326451,-114.944132 36.326061,-114.94003 36.326588,-114.924017
36.334484,-114.923281 36.334146,-114.92564 36.331504,-114.94072
36.319282,-114.945348 36.314812,-114.948091 36.314762,-114.951755
36.316211,-114.952446 36.313883,-114.952644 36.309488,-114.944725
36.313083,-114.93706 36.32043,-114.932478 36.323497,-114.924556
36.327708,-114.922608 36.329715,-114.92009 36.328695,-114.912105
36.323566,-114.901647 36.317952,-114.897436 36.313968,-114.895344
36.309573,-114.891699 36.304398,-114.890569 36.303551,-114.886356
36.302702,-114.885141 36.301351,-114.885709 36.297391,-114.892499
36.290893,-114.902142 36.288974,-114.904941 36.288838,-114.905308
36.289845,-114.906325 36.290395,-114.909916 36.289549,-114.914527
36.287535,-114.918797 36.284423,-114.922982 36.279731,-114.924113
36.277282,-114.924057 36.275817,-114.927733 36.27053,-114.929354
36.269029,-114.929354 36.269029,-114.950856 36.268715,-114.950768
36.264324,-114.960206 36.264293,-114.960301 36.268943,-115.006662
36.268929,-115.008583 36.265619,-115.00665 36.264247,-115.006659
36.246873,-115.006659 36.246873,-115.006838 36.247697,-115.010764
36.247774,-115.015609 36.25113,-115.015765 36.254505,-115.029517
36.254619,-115.038573 36.249317,-115.038573 36.249317,-115.023403
36.25841,-115.023873 36.258994,-115.031845 36.259829,-115.03183
36.261053,-115.025561 36.261095,-115.036417 36.274632,-115.033729
36.276041,-115.032217 36.274851,-115.029845 36.273959,-115.029934
36.274966,-115.025763 36.274896,-115.025406 36.281044,-115.028731
36.284471,-115.036497 36.290377,-115.042071 36.291039,-115.026759
36.298478,-115.008995 36.301966,-115.006363 36.305435),(-115.079835
36.244369,-115.079735 36.260186,-115.076435 36.262369,-115.069758
36.265,-115.070235 36.268757,-115.064542 36.268655,-115.061843
36.269857,-115.062676 36.270693,-115.06305 36.272344,-115.059051
36.281023,-115.05918 36.283008,-115.060591 36.285246,-115.061913
36.290022,-115.062499 36.306353,-115.062499 36.306353,-115.060918
36.30642,-115.06112 36.289779,-115.05713 36.2825,-115.057314
36.279446,-115.060779 36.274659,-115.061366 36.27209,-115.057858
36.26557,-115.055805 36.262883,-115.054688 36.262874,-115.047335
36.25037,-115.044234 36.24637,-115.052434 36.24047,-115.061734
36.23507,-115.061934 36.22677,-115.061934 36.22677,-115.061491
36.225267,-115.062024 36.218194,-115.060134 36.218278,-115.060133
36.210771,-115.057833 36.210771,-115.057433 36.196271,-115.062233
36.196271,-115.062233 36.190371,-115.062233 36.190371,-115.065533
36.190371,-115.071333 36.188571,-115.098331 36.188275,-115.098331
36.188275,-115.098435 36.237569,-115.097535 36.240369,-115.097535
36.240369,-115.093235 36.240369,-115.089135 36.240469,-115.083135
36.240569,-115.083135 36.240569,-115.079835
36.244369)))')),('85998',ST_GeomFromText('MULTIPOLYGON(((-115.333107
36.264587,-115.333168 36.280638,-115.333168 36.280638,-115.32226
36.280643,-115.322538 36.274311,-115.327222 36.274258,-115.32733
36.263026,-115.330675 36.262984,-115.332132 36.264673,-115.333107
36.264587),(-115.247239 36.247066,-115.247438 36.218267,-115.247438
36.218267,-115.278525 36.219263,-115.278525 36.219263,-115.301545
36.219559,-115.332748 36.219197,-115.332757 36.220041,-115.332757
36.220041,-115.332895 36.233514,-115.349023 36.233479,-115.351489
36.234475,-115.353681 36.237021,-115.357106 36.239789,-115.36519
36.243331,-115.368156 36.243487,-115.367389 36.244902,-115.364553
36.246014,-115.359219 36.24616,-115.356186 36.248025,-115.353347
36.248004,-115.350813 36.249507,-115.339673 36.25387,-115.333069
36.255018,-115.333069 36.255018,-115.333042 36.247767,-115.279039
36.248666,-115.263639 36.247466,-115.263839 36.252766,-115.261439
36.252666,-115.261439 36.247366,-115.247239 36.247066)))'));
--#
-- source: t/gis.test:366
select object_id, ST_geometrytype(geo), ST_ISSIMPLE(GEO), ST_ASTEXT(ST_centroid(geo)) from
t1 where object_id=85998;
--#
-- source: t/gis.test:369
select object_id, ST_geometrytype(geo), ST_ISSIMPLE(GEO), ST_ASTEXT(ST_centroid(geo)) from
t1 where object_id=85984;
--#
-- source: t/gis.test:374
create table t1 (fl geometry not null);
--#
-- source: t/gis.test:378
insert into t1 values (1.11);
--#
-- source: t/gis.test:380
insert into t1 values ("qwerty");
--#
-- source: t/gis.test:383
insert into t1 values (ST_pointfromtext('point(1,1)'));
--#
-- source: t/gis.test:387
select (ST_asWKT(ST_geomfromwkb((0x000000000140240000000000004024000000000000))));
--#
-- source: t/gis.test:388
select (ST_asWKT(ST_geomfromwkb((0x010100000000000000000024400000000000002440))));
--#
-- source: t/gis.test:391
create table t1 (g GEOMETRY);
--#
-- source: t/gis.test:393
select ST_asbinary(g) from t1;
--#
-- source: t/gis.test:397
create table t1 (a TEXT, b GEOMETRY NOT NULL SRID 0, SPATIAL KEY(b));
--#
-- source: t/gis.test:408
create table t1 (a int, b blob);
--#
-- source: t/gis.test:409
insert into t1 values (1, ''), (2, NULL), (3, '1');
--#
-- source: t/gis.test:413
select
  ST_geometryfromtext(b) IS NULL, ST_geometryfromwkb(b) IS NULL, ST_astext(b) IS NULL, 
  ST_aswkb(b) IS NULL, ST_geometrytype(b) IS NULL, ST_centroid(b) IS NULL,
  ST_envelope(b) IS NULL, ST_startpoint(b) IS NULL, ST_endpoint(b) IS NULL,
  ST_exteriorring(b) IS NULL, ST_pointn(b, 1) IS NULL, ST_geometryn(b, 1) IS NULL,
  ST_interiorringn(b, 1) IS NULL, multipoint(b) IS NULL, ST_isempty(b) IS NULL,
  ST_issimple(b) IS NULL, ST_isclosed(b) IS NULL, ST_dimension(b) IS NULL,
  ST_numgeometries(b) IS NULL, ST_numinteriorrings(b) IS NULL, ST_numpoints(b) IS NULL,
  ST_area(b) IS NULL, ST_length(b) IS NULL, ST_srid(b) IS NULL, ST_x(b) IS NULL, 
  ST_y(b) IS NULL
from t1;
--#
-- source: t/gis.test:426
select 
  MBRwithin(b, b) IS NULL, MBRcontains(b, b) IS NULL, MBRoverlaps(b, b) IS NULL, 
  MBRequals(b, b) IS NULL, MBRdisjoint(b, b) IS NULL, ST_touches(b, b) IS NULL, 
  MBRintersects(b, b) IS NULL, ST_crosses(b, b) IS NULL
from t1;
--#
-- source: t/gis.test:433
select 
  point(b, b) IS NULL, linestring(b) IS NULL, polygon(b) IS NULL, multipoint(b) IS NULL, 
  multilinestring(b) IS NULL, multipolygon(b) IS NULL, 
  geometrycollection(b) IS NULL
from t1;
--#
-- source: t/gis.test:444
CREATE TABLE t1(a POINT) ENGINE=MyISAM;
--#
-- source: t/gis.test:452
CREATE TABLE `t1` ( `col9` set('a'), `col89` date);
--#
-- source: t/gis.test:453
INSERT INTO `t1` VALUES ('','0000-00-00');
--#
-- source: t/gis.test:455
select ST_geomfromtext(col9,col89) as a from t1;
--#
-- source: t/gis.test:462
CREATE TABLE t1 (
  geomdata polygon NOT NULL SRID 0,
  SPATIAL KEY index_geom (geomdata)
) ENGINE=MyISAM DEFAULT CHARSET=latin2 DELAY_KEY_WRITE=1 ROW_FORMAT=FIXED;
--#
-- source: t/gis.test:467
CREATE TABLE t2 (
  geomdata polygon NOT NULL SRID 0,
  SPATIAL KEY index_geom (geomdata)
) ENGINE=MyISAM DEFAULT CHARSET=latin2 DELAY_KEY_WRITE=1 ROW_FORMAT=FIXED;
--#
-- source: t/gis.test:472
CREATE TABLE t3
select 
    ST_aswkb(ws.geomdata) AS geomdatawkb 
  from 
    t1 ws
union 
  select 
    ST_aswkb(ws.geomdata) AS geomdatawkb 
  from 
    t2 ws;
--#
-- source: t/gis.test:493
create table t1(col1 geometry default null,col15 geometrycollection not
null SRID 0,spatial index(col15))engine=myisam;
--#
-- source: t/gis.test:496
insert into t1 set col15 = ST_GeomFromText('POINT(6 5)');
--#
-- source: t/gis.test:508
create table t1 (s1 geometry not null,s2 char(100));
--#
-- source: t/gis.test:511
insert into t1 values (null,null);
--#
-- source: t/gis.test:522
select ST_astext(fn3());
--#
-- source: t/gis.test:528
create table t1(pt POINT);
--#
-- source: t/gis.test:532
create table t1(pt GEOMETRY);
--#
-- source: t/gis.test:540
create table t1 select ST_GeomFromText('point(1 1)');
--#
-- source: t/gis.test:547
create table t1 (g geometry not null);
--#
-- source: t/gis.test:555
CREATE TABLE t1 (a GEOMETRY);
--#
-- source: t/gis.test:556
CREATE VIEW v1 AS SELECT ST_GeomFromwkb(ST_ASBINARY(a)) FROM t1;
--#
-- source: t/gis.test:557
CREATE VIEW v2 AS SELECT a FROM t1;
--#
-- source: t/gis.test:572
create table t1 (name VARCHAR(100), square GEOMETRY);
--#
-- source: t/gis.test:574
INSERT INTO t1 VALUES("center", ST_GeomFromText('POLYGON (( 0 0, 0 2, 2 2, 2 0, 0 0))'));
--#
-- source: t/gis.test:576
INSERT INTO t1 VALUES("small",  ST_GeomFromText('POLYGON (( 0 0, 0 1, 1 1, 1 0, 0 0))'));
--#
-- source: t/gis.test:577
INSERT INTO t1 VALUES("big",    ST_GeomFromText('POLYGON (( 0 0, 0 3, 3 3, 3 0, 0 0))'));
--#
-- source: t/gis.test:579
INSERT INTO t1 VALUES("up",     ST_GeomFromText('POLYGON (( 0 1, 0 3, 2 3, 2 1, 0 1))'));
--#
-- source: t/gis.test:580
INSERT INTO t1 VALUES("up2",    ST_GeomFromText('POLYGON (( 0 2, 0 4, 2 4, 2 2, 0 2))'));
--#
-- source: t/gis.test:581
INSERT INTO t1 VALUES("up3",    ST_GeomFromText('POLYGON (( 0 3, 0 5, 2 5, 2 3, 0 3))'));
--#
-- source: t/gis.test:583
INSERT INTO t1 VALUES("down",   ST_GeomFromText('POLYGON (( 0 -1, 0  1, 2  1, 2 -1, 0 -1))'));
--#
-- source: t/gis.test:584
INSERT INTO t1 VALUES("down2",  ST_GeomFromText('POLYGON (( 0 -2, 0  0, 2  0, 2 -2, 0 -2))'));
--#
-- source: t/gis.test:585
INSERT INTO t1 VALUES("down3",  ST_GeomFromText('POLYGON (( 0 -3, 0 -1, 2 -1, 2 -3, 0 -3))'));
--#
-- source: t/gis.test:587
INSERT INTO t1 VALUES("right",  ST_GeomFromText('POLYGON (( 1 0, 1 2, 3 2, 3 0, 1 0))'));
--#
-- source: t/gis.test:588
INSERT INTO t1 VALUES("right2", ST_GeomFromText('POLYGON (( 2 0, 2 2, 4 2, 4 0, 2 0))'));
--#
-- source: t/gis.test:589
INSERT INTO t1 VALUES("right3", ST_GeomFromText('POLYGON (( 3 0, 3 2, 5 2, 5 0, 3 0))'));
--#
-- source: t/gis.test:591
INSERT INTO t1 VALUES("left",   ST_GeomFromText('POLYGON (( -1 0, -1 2,  1 2,  1 0, -1 0))'));
--#
-- source: t/gis.test:592
INSERT INTO t1 VALUES("left2",  ST_GeomFromText('POLYGON (( -2 0, -2 2,  0 2,  0 0, -2 0))'));
--#
-- source: t/gis.test:593
INSERT INTO t1 VALUES("left3",  ST_GeomFromText('POLYGON (( -3 0, -3 2, -1 2, -1 0, -3 0))'));
--#
-- source: t/gis.test:595
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbrcontains  FROM t1 a1 JOIN t1 a2 ON MBRContains(   a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:596
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbrdisjoint  FROM t1 a1 JOIN t1 a2 ON MBRDisjoint(   a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:597
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbrequals     FROM t1 a1 JOIN t1 a2 ON MBREquals(      a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:598
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbrintersect FROM t1 a1 JOIN t1 a2 ON MBRIntersects( a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:599
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbroverlaps  FROM t1 a1 JOIN t1 a2 ON MBROverlaps(   a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:600
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbrtouches   FROM t1 a1 JOIN t1 a2 ON MBRTouches(    a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:601
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS mbrwithin    FROM t1 a1 JOIN t1 a2 ON MBRWithin(     a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:603
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS MBRcontains     FROM t1 a1 JOIN t1 a2 ON MBRContains(      a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:604
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS MBRdisjoint     FROM t1 a1 JOIN t1 a2 ON MBRDisjoint(      a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:605
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS MBRequals       FROM t1 a1 JOIN t1 a2 ON MBREquals(        a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:606
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS `intersect`    FROM t1 a1 JOIN t1 a2 ON MBRIntersects(    a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:607
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS MBRoverlaps     FROM t1 a1 JOIN t1 a2 ON MBROverlaps(      a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:608
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS ST_touches      FROM t1 a1 JOIN t1 a2 ON ST_Touches(       a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:609
SELECT GROUP_CONCAT(a2.name ORDER BY a2.name) AS MBRwithin       FROM t1 a1 JOIN t1 a2 ON MBRWithin(        a1.square, a2.square) WHERE a1.name = "center" GROUP BY a1.name;
--#
-- source: t/gis.test:626
SELECT GROUP_CONCAT(a1.name ORDER BY a1.name) AS MBRoverlaps FROM t1 a1 WHERE MBROverlaps(a1.square, @vert1) GROUP BY a1.name;
--#
-- source: t/gis.test:627
SELECT GROUP_CONCAT(a1.name ORDER BY a1.name) AS MBRoverlaps FROM t1 a1 WHERE MBROverlaps(a1.square, @horiz1) GROUP BY a1.name;
--#
-- source: t/gis.test:628
SELECT MBROverlaps(@horiz1, @vert1) FROM DUAL;
--#
-- source: t/gis.test:629
SELECT MBROverlaps(@horiz1, @horiz2) FROM DUAL;
--#
-- source: t/gis.test:630
SELECT MBROverlaps(@horiz1, @horiz3) FROM DUAL;
--#
-- source: t/gis.test:631
SELECT MBROverlaps(@horiz1, @point1) FROM DUAL;
--#
-- source: t/gis.test:632
SELECT MBROverlaps(@horiz1, @point2) FROM DUAL;
--#
-- source: t/gis.test:639
create table t1(f1 geometry, f2 point, f3 linestring);
--#
-- source: t/gis.test:640
select f1 from t1 union select f1 from t1;
--#
-- source: t/gis.test:641
insert into t1 (f2,f3) values (ST_GeomFromText('POINT(1 1)'),
  ST_GeomFromText('LINESTRING(0 0,1 1,2 2)'));
--#
-- source: t/gis.test:643
select ST_AsText(f2),ST_AsText(f3) from t1;
--#
-- source: t/gis.test:644
select ST_AsText(a) from (select f2 as a from t1 union select f3 from t1) t;
--#
-- source: t/gis.test:645
create table t2 as select f2 as a from t1 union select f3 from t1;
--#
-- source: t/gis.test:647
select ST_AsText(a) from t2;
--#
-- source: t/gis.test:659
SELECT ST_AsText(ST_GeometryFromText(CONCAT(
  'MULTIPOLYGON(((',
  REPEAT ('-0.00000000001234567890123456789012 -0.123456789012345678,', 1000),
  '-0.00000000001234567890123456789012 -0.123456789012345678',
  ')))'
))) AS a;
--#
-- source: t/gis.test:675
create table `t1` (`col002` point)engine=myisam;
--#
-- source: t/gis.test:678
select min(`col002`) from t1 union select `col002` from t1;
--#
-- source: t/gis.test:685
CREATE TABLE t1(a INT, b MULTIPOLYGON);
--#
-- source: t/gis.test:686
INSERT INTO t1 VALUES 
  (0,
   ST_GEOMFROMTEXT(
    'multipolygon(((1 2,3 4,5 6,7 8,9 8, 1 2),(7 6,5 4,3 2,1 2,3 4, 7 6)))'));
--#
-- source: t/gis.test:692
SELECT 1 FROM t1 WHERE a <> (SELECT ST_GEOMETRYCOLLECTIONFROMWKB(St_AsWKB(b)) FROM t1);
--#
-- source: t/gis.test:704
CREATE TABLE t2(col1 MULTIPOLYGON NOT NULL);
--#
-- source: t/gis.test:708
ALTER TABLE t2 ADD SPATIAL INDEX USING BTREE (col1);
--#
-- source: t/gis.test:717
create table t1 (f1 tinyint(1), f2 char(1), f3 varchar(1), f4 geometry, f5 datetime);
--#
-- source: t/gis.test:728
SELECT MultiPoint(12345,'');
--#
-- source: t/gis.test:755
SELECT 1 FROM (SELECT GREATEST(1,GEOMETRYCOLLECTION('00000','00000')) b FROM DUAL) AS d WHERE (LINESTRING(d.b));
--#
-- source: t/gis.test:773
create table t1(a polygon NOT NULL)engine=myisam;
--#
-- source: t/gis.test:775
insert into t1 values (ST_geomfromtext("point(0 1)"));
--#
-- source: t/gis.test:777
insert into t1 values (ST_geomfromtext("point(1 0)"));
--#
-- source: t/gis.test:778
select * from (select polygon(t1.a) as p from t1 order by t1.a) d;
--#
-- source: t/gis.test:786
create table t1(a char(32) not null) engine=myisam;
--#
-- source: t/gis.test:788
create spatial index i on t1 (a);
--#
-- source: t/gis.test:800
CREATE TABLE t0 (a BINARY(32) NOT NULL);
--#
-- source: t/gis.test:802
CREATE SPATIAL INDEX i on t0 (a);
--#
-- source: t/gis.test:803
INSERT INTO t0 VALUES (1);
--#
-- source: t/gis.test:806
CREATE TABLE t1(
  col0 BINARY NOT NULL,
  col2 TIMESTAMP,
  SPATIAL INDEX i1 (col0)
) ENGINE=MyISAM;
--#
-- source: t/gis.test:813
CREATE TABLE t1 (
  col0 BINARY NOT NULL,
  col2 TIMESTAMP
) ENGINE=MyISAM;
--#
-- source: t/gis.test:819
CREATE SPATIAL INDEX idx0 ON t1(col0);
--#
-- source: t/gis.test:824
CREATE TABLE t2 (
  col0 INTEGER NOT NULL,
  col1 POINT,
  col2 POINT
);
--#
-- source: t/gis.test:831
CREATE SPATIAL INDEX idx0 ON t2 (col1, col2);
--#
-- source: t/gis.test:834
CREATE TABLE t3 (
  col0 INTEGER NOT NULL,
  col1 POINT,
  col2 LINESTRING,
  SPATIAL INDEX i1 (col1, col2)
);
--#
-- source: t/gis.test:849
SELECT ST_ISCLOSED(CONVERT(CONCAT('     ', 0x2), BINARY(20)));
--#
-- source: t/gis.test:857
SELECT GEOMETRYCOLLECTION((SELECT @@CORE_FILE));
--#
-- source: t/gis.test:867
CREATE TABLE g1
(a geometry NOT NULL) engine=myisam;
--#
-- source: t/gis.test:870
INSERT INTO g1 VALUES (ST_geomfromtext('point(1 1)'));
--#
-- source: t/gis.test:871
INSERT INTO g1 VALUES (ST_geomfromtext('point(1 2)'));
--#
-- source: t/gis.test:875
SELECT 1 FROM g1 WHERE a = date_sub(now(), interval 2808.4 year_month);
--#
-- source: t/gis.test:877
DROP TABLE g1;
--#
-- source: t/gis.test:883
CREATE TABLE g1(a TEXT NOT NULL, KEY(a(255))) charset latin1;
--#
-- source: t/gis.test:885
INSERT INTO g1 VALUES ('a'),('a');
--#
-- source: t/gis.test:898
SELECT ST_ASTEXT(0x0100000000030000000100000000000010);
--#
-- source: t/gis.test:902
SELECT ST_ENVELOPE(0x0100000000030000000100000000000010);
--#
-- source: t/gis.test:906
SELECT
  ST_GEOMETRYN(0x0100000000070000000100000001030000000200000000000000ffff0000, 1);
--#
-- source: t/gis.test:911
SELECT
  ST_GEOMETRYN(0x0100000000070000000100000001030000000200000000000000ffffff0f, 1);
--#
-- source: t/gis.test:940
CREATE TABLE lakes ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  shore POLYGON);
--#
-- source: t/gis.test:945
CREATE TABLE road_segments ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  aliases CHARACTER VARYING(64), 
  num_lanes INTEGER, 
  centerline LINESTRING);
--#
-- source: t/gis.test:952
CREATE TABLE divided_routes ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  num_lanes INTEGER, 
  centerlines MULTILINESTRING);
--#
-- source: t/gis.test:958
CREATE TABLE forests ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  boundary MULTIPOLYGON);
--#
-- source: t/gis.test:963
CREATE TABLE bridges ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  position POINT);
--#
-- source: t/gis.test:968
CREATE TABLE streams ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  centerline LINESTRING);
--#
-- source: t/gis.test:973
CREATE TABLE buildings ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  address CHARACTER VARYING(64), 
  position POINT, 
  footprint POLYGON);
--#
-- source: t/gis.test:979
CREATE TABLE ponds ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  type CHARACTER VARYING(64), 
  shores MULTIPOLYGON);
--#
-- source: t/gis.test:985
CREATE TABLE named_places ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  name CHARACTER VARYING(64), 
  boundary POLYGON);
--#
-- source: t/gis.test:990
CREATE TABLE map_neatlines ( 
  fid INTEGER NOT NULL PRIMARY KEY, 
  neatline POLYGON);
--#
-- source: t/gis.test:1016
INSERT INTO lakes VALUES ( 
101, 'BLUE LAKE', 
ST_PolyFromText( 
'POLYGON( 
(52 18,66 23,73 9,48 6,52 18), 
(59 18,67 18,67 13,59 13,59 18) 
)', 
0));
--#
-- source: t/gis.test:1028
INSERT INTO road_segments VALUES(102, 'Route 5', NULL, 2, 
ST_LineFromText( 
'LINESTRING( 0 18, 10 21, 16 23, 28 26, 44 31 )' ,0));
--#
-- source: t/gis.test:1032
INSERT INTO road_segments VALUES(103, 'Route 5', 'Main Street', 4, 
ST_LineFromText( 
'LINESTRING( 44 31, 56 34, 70 38 )' ,0));
--#
-- source: t/gis.test:1036
INSERT INTO road_segments VALUES(104, 'Route 5', NULL, 2, 
ST_LineFromText( 
'LINESTRING( 70 38, 72 48 )' ,0));
--#
-- source: t/gis.test:1040
INSERT INTO road_segments VALUES(105, 'Main Street', NULL, 4, 
ST_LineFromText( 
'LINESTRING( 70 38, 84 42 )' ,0));
--#
-- source: t/gis.test:1044
INSERT INTO road_segments VALUES(106, 'Dirt Road by Green Forest', NULL, 
1, 
ST_LineFromText( 
'LINESTRING( 28 26, 28 0 )',0));
--#
-- source: t/gis.test:1051
INSERT INTO divided_routes VALUES(119, 'Route 75', 4, 
ST_MLineFromText( 
'MULTILINESTRING((10 48,10 21,10 0), 
(16 0,16 23,16 48))', 0));
--#
-- source: t/gis.test:1058
INSERT INTO forests VALUES(109, 'Green Forest', 
ST_MPolyFromText( 
'MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26), 
(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))', 
0));
--#
-- source: t/gis.test:1066
INSERT INTO bridges VALUES(110, 'Cam Bridge', ST_PointFromText( 
'POINT( 44 31 )', 0));
--#
-- source: t/gis.test:1071
INSERT INTO streams VALUES(111, 'Cam Stream', 
ST_LineFromText( 
'LINESTRING( 38 48, 44 41, 41 36, 44 31, 52 18 )', 0));
--#
-- source: t/gis.test:1075
INSERT INTO streams VALUES(112, NULL, 
ST_LineFromText( 
'LINESTRING( 76 0, 78 4, 73 9 )', 0));
--#
-- source: t/gis.test:1081
INSERT INTO buildings VALUES(113, '123 Main Street', 
ST_PointFromText( 
'POINT( 52 30 )', 0), 
ST_PolyFromText( 
'POLYGON( ( 50 31, 54 31, 54 29, 50 29, 50 31) )', 0));
--#
-- source: t/gis.test:1087
INSERT INTO buildings VALUES(114, '215 Main Street', 
ST_PointFromText( 
'POINT( 64 33 )', 0), 
ST_PolyFromText( 
'POLYGON( ( 66 34, 62 34, 62 32, 66 32, 66 34) )', 0));
--#
-- source: t/gis.test:1096
INSERT INTO ponds VALUES(120, NULL, 'Stock Pond', 
ST_MPolyFromText( 
'MULTIPOLYGON( ( ( 24 44, 22 42, 24 40, 24 44) ), 
( ( 26 44, 26 40, 28 42, 26 44) ) )', 0));
--#
-- source: t/gis.test:1103
INSERT INTO named_places VALUES(117, 'Ashton', 
ST_PolyFromText( 
'POLYGON( ( 62 48, 84 48, 84 30, 56 30, 56 34, 62 48) )', 0));
--#
-- source: t/gis.test:1107
INSERT INTO named_places VALUES(118, 'Goose Island', 
ST_PolyFromText( 
'POLYGON( ( 67 13, 67 18, 59 18, 59 13, 67 13) )', 0));
--#
-- source: t/gis.test:1113
INSERT INTO map_neatlines VALUES(115, 
ST_PolyFromText( 
'POLYGON( ( 0 0, 0 48, 84 48, 84 0, 0 0 ) )', 0));
--#
-- source: t/gis.test:1152
SELECT ST_Dimension(shore) 
FROM lakes 
WHERE name = 'Blue Lake';
--#
-- source: t/gis.test:1158
SELECT ST_GeometryType(centerlines) 
FROM divided_routes
WHERE name = 'Route 75';
--#
-- source: t/gis.test:1164
SELECT ST_AsText(boundary) 
FROM named_places 
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1170
SELECT ST_AsText(ST_PolyFromWKB(ST_AsBinary(boundary),0)) 
FROM named_places 
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1176
SELECT ST_SRID(boundary) 
FROM named_places 
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1182
SELECT ST_IsEmpty(centerline) 
FROM road_segments 
WHERE name = 'Route 5' 
AND aliases = 'Main Street';
--#
-- source: t/gis.test:1203
SELECT ST_AsText(ST_Envelope(boundary)) 
FROM named_places 
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1209
SELECT ST_X(position) 
FROM bridges 
WHERE name = 'Cam Bridge';
--#
-- source: t/gis.test:1215
SELECT ST_Y(position) 
FROM bridges 
WHERE name = 'Cam Bridge';
--#
-- source: t/gis.test:1221
SELECT ST_AsText(ST_StartPoint(centerline)) 
FROM road_segments 
WHERE fid = 102;
--#
-- source: t/gis.test:1227
SELECT ST_AsText(ST_EndPoint(centerline)) 
FROM road_segments 
WHERE fid = 102;
--#
-- source: t/gis.test:1246
SELECT ST_Length(centerline) 
FROM road_segments 
WHERE fid = 106;
--#
-- source: t/gis.test:1252
SELECT ST_NumPoints(centerline) 
FROM road_segments 
WHERE fid = 102;
--#
-- source: t/gis.test:1258
SELECT ST_AsText(ST_PointN(centerline, 1)) 
FROM road_segments 
WHERE fid = 102;
--#
-- source: t/gis.test:1264
SELECT ST_AsText(ST_Centroid(boundary)) 
FROM named_places 
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1276
SELECT ST_Area(boundary) 
FROM named_places 
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1282
SELECT ST_AsText(ST_ExteriorRing(shore)) 
FROM lakes 
WHERE name = 'Blue Lake';
--#
-- source: t/gis.test:1288
SELECT ST_NumInteriorRings(shore) 
FROM lakes 
WHERE name = 'Blue Lake';
--#
-- source: t/gis.test:1294
SELECT ST_AsText(ST_InteriorRingN(shore, 1)) 
FROM lakes 
WHERE name = 'Blue Lake';
--#
-- source: t/gis.test:1300
SELECT ST_NumGeometries(centerlines) 
FROM divided_routes 
WHERE name = 'Route 75';
--#
-- source: t/gis.test:1306
SELECT ST_AsText(ST_GeometryN(centerlines, 2)) 
FROM divided_routes 
WHERE name = 'Route 75';
--#
-- source: t/gis.test:1312
SELECT ST_IsClosed(centerlines) 
FROM divided_routes 
WHERE name = 'Route 75';
--#
-- source: t/gis.test:1318
SELECT ST_Length(centerlines) 
FROM divided_routes 
WHERE name = 'Route 75';
--#
-- source: t/gis.test:1324
SELECT ST_AsText(ST_Centroid(shores)) 
FROM ponds 
WHERE fid = 120;
--#
-- source: t/gis.test:1336
SELECT ST_Area(shores) 
FROM ponds 
WHERE fid = 120;
--#
-- source: t/gis.test:1342
SELECT ST_Equals(boundary,
ST_PolyFromText('POLYGON( ( 67 13, 67 18, 59 18, 59 13, 67 13) )',0))
FROM named_places
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1348
SELECT ST_Equals(boundary,
ST_PolyFromText('POLYGON( ( 67 13, 67 18, 59 18, 59 13, 67 13) )',4145))
FROM named_places
WHERE name = 'Goose Island';
--#
-- source: t/gis.test:1354
SELECT ST_Disjoint(centerlines, boundary) 
FROM divided_routes, named_places 
WHERE divided_routes.name = 'Route 75' 
AND named_places.name = 'Ashton';
--#
-- source: t/gis.test:1360
SELECT ST_Touches(centerline, shore) 
FROM streams, lakes 
WHERE streams.name = 'Cam Stream' 
AND lakes.name = 'Blue Lake';
--#
-- source: t/gis.test:1381
SELECT ST_Crosses(road_segments.centerline, divided_routes.centerlines)
FROM road_segments, divided_routes 
WHERE road_segments.fid = 102 
AND divided_routes.name = 'Route 75';
--#
-- source: t/gis.test:1387
SELECT ST_Intersects(road_segments.centerline, divided_routes.centerlines) 
FROM road_segments, divided_routes 
WHERE road_segments.fid = 102 
AND divided_routes.name = 'Route 75';
--#
-- source: t/gis.test:1393
SELECT ST_Contains(forests.boundary, named_places.boundary) 
FROM forests, named_places 
WHERE forests.name = 'Green Forest' 
AND named_places.name = 'Ashton';
--#
-- source: t/gis.test:1406
SELECT ST_Distance(position, boundary) 
FROM bridges, named_places 
WHERE bridges.name = 'Cam Bridge' 
AND named_places.name = 'Ashton';
--#
-- source: t/gis.test:1419
SELECT ST_AsText(ST_Difference(named_places.boundary, forests.boundary)) 
FROM named_places, forests 
WHERE named_places.name = 'Ashton' 
AND forests.name = 'Green Forest';
--#
-- source: t/gis.test:1425
SELECT ST_AsText(ST_Union(shore, boundary)) 
FROM lakes, named_places 
WHERE lakes.name = 'Blue Lake' 
AND named_places.name = 'Goose Island';
--#
-- source: t/gis.test:1431
SELECT ST_AsText(ST_SymDifference(shore, boundary)) 
FROM lakes, named_places 
WHERE lakes.name = 'Blue Lake' 
AND named_places.name = 'Ashton';
--#
-- source: t/gis.test:1437
SELECT count(*) 
FROM buildings, bridges 
WHERE ST_Contains(ST_Buffer(bridges.position, 15.0), buildings.footprint) = 1;
--#
-- source: t/gis.test:1454
SELECT ST_Union('', ''), SHA2(1,256);
--#
-- source: t/gis.test:1462
CREATE TABLE t1(a POINT NOT NULL SRID 0, SPATIAL KEY(a)) engine=myisam;
--#
-- source: t/gis.test:1466
INSERT INTO t1 VALUES ("");
--#
-- source: t/gis.test:1470
INSERT IGNORE INTO t1 VALUES ("");
--#
-- source: t/gr_member_actions.test:14
SELECT group_replication_disable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION");
--#
-- source: t/gr_member_actions.test:17
SELECT group_replication_enable_member_action("mysql_disable_super_read_only_if_primary", "AFTER_PRIMARY_ELECTION");
--#
-- source: t/gr_member_actions.test:20
SELECT group_replication_reset_member_actions();
--#
-- source: t/gr_member_actions.test:23
SELECT * FROM performance_schema.replication_group_member_actions;
--#
-- source: t/gr_member_actions.test:26
SELECT * FROM performance_schema.replication_group_configuration_version;
--#
-- source: t/grant.test:44
delete from mysql.user where user='mysqltest_1';
--#
-- source: t/grant.test:45
delete from mysql.db where user='mysqltest_1';
--#
-- source: t/grant.test:46
delete from mysql.tables_priv where user='mysqltest_1';
--#
-- source: t/grant.test:47
delete from mysql.columns_priv where user='mysqltest_1';
--#
-- source: t/grant.test:61
select table_priv,column_priv from mysql.tables_priv where user="mysqltest_1";
--#
-- source: t/grant.test:79
delete from mysql.user where user='mysqltest_1' or user="mysqltest_2" or user="mysqltest_3";
--#
-- source: t/grant.test:80
delete from mysql.db where user='mysqltest_1' or user="mysqltest_2" or user="mysqltest_3";
--#
-- source: t/grant.test:81
delete from mysql.tables_priv where user='mysqltest_1' or user="mysqltest_2" or user="mysqltest_3";
--#
-- source: t/grant.test:82
delete from mysql.columns_priv where user='mysqltest_1' or user="mysqltest_2" or user="mysqltest_3";
--#
-- source: t/grant.test:90
create table t1 (abcdefghijklmnopqrstuvwxyz int);
--#
-- source: t/grant.test:107
insert ignore into mysql.user (host, user) values ('localhost', 'test11');
--#
-- source: t/grant.test:108
insert into mysql.db (host, db, user, select_priv) values
('localhost', 'a%', 'test11', 'Y'), ('localhost', 'ab%', 'test11', 'Y');
--#
-- source: t/grant.test:116
delete from mysql.user where user='test11';
--#
-- source: t/grant.test:117
delete from mysql.db where user='test11';
--#
-- source: t/grant.test:125
select host,db,user,select_priv,insert_priv from mysql.db where db="mysqltest1";
--#
-- source: t/grant.test:126
delete from mysql.user where user='test6123';
--#
-- source: t/grant.test:223
CREATE TABLE t1 (a int );
--#
-- source: t/grant.test:226
CREATE TABLE t4 LIKE t1;
--#
-- source: t/grant.test:227
CREATE TABLE t5 LIKE t1;
--#
-- source: t/grant.test:228
CREATE TABLE t6 LIKE t1;
--#
-- source: t/grant.test:229
CREATE TABLE t7 LIKE t1;
--#
-- source: t/grant.test:230
CREATE TABLE t8 LIKE t1;
--#
-- source: t/grant.test:231
CREATE TABLE t9 LIKE t1;
--#
-- source: t/grant.test:232
CREATE TABLE t10 LIKE t1;
--#
-- source: t/grant.test:276
DROP TABLE t1,t2,t3,t4,t5,t6,t7,t8,t9,t10;
--#
-- source: t/grant.test:292
create table t1(a int, b int, c int, d int);
--#
-- source: t/grant.test:296
select Host,Db,User,Table_name,Column_name,Column_priv from mysql.columns_priv order by Column_name;
--#
-- source: t/grant.test:299
select Host,Db,User,Table_name,Column_name,Column_priv from mysql.columns_priv;
--#
-- source: t/grant.test:308
create table mysqltest_1.t1 select 1 a, 2 q;
--#
-- source: t/grant.test:309
create table mysqltest_1.t2 select 1 b, 2 r;
--#
-- source: t/grant.test:310
create table mysqltest_2.t1 select 1 c, 2 s;
--#
-- source: t/grant.test:311
create table mysqltest_2.t2 select 1 d, 2 t;
--#
-- source: t/grant.test:321
SELECT * FROM INFORMATION_SCHEMA.COLUMN_PRIVILEGES
 WHERE GRANTEE = '''mysqltest_3''@''localhost'''
 ORDER BY TABLE_NAME,COLUMN_NAME,PRIVILEGE_TYPE;
--#
-- source: t/grant.test:324
SELECT * FROM INFORMATION_SCHEMA.TABLE_PRIVILEGES
 WHERE GRANTEE = '''mysqltest_3''@''localhost'''
 ORDER BY TABLE_NAME,PRIVILEGE_TYPE;
--#
-- source: t/grant.test:327
SELECT * from INFORMATION_SCHEMA.SCHEMA_PRIVILEGES
 WHERE GRANTEE = '''mysqltest_3''@''localhost'''
 ORDER BY TABLE_SCHEMA,PRIVILEGE_TYPE;
--#
-- source: t/grant.test:330
SELECT * from INFORMATION_SCHEMA.USER_PRIVILEGES
 WHERE GRANTEE = '''mysqltest_3''@''localhost'''
 ORDER BY TABLE_CATALOG,PRIVILEGE_TYPE;
--#
-- source: t/grant.test:334
update mysqltest_1.t1, mysqltest_1.t2 set q=10 where b=1;
--#
-- source: t/grant.test:336
update mysqltest_1.t2, mysqltest_2.t2 set d=20 where d=1;
--#
-- source: t/grant.test:338
update mysqltest_1.t1, mysqltest_2.t2 set d=20 where d=1;
--#
-- source: t/grant.test:340
update mysqltest_2.t1, mysqltest_1.t2 set c=20 where b=1;
--#
-- source: t/grant.test:342
update mysqltest_2.t1, mysqltest_2.t2 set d=10 where s=2;
--#
-- source: t/grant.test:344
update mysqltest_1.t1, mysqltest_2.t2 set a=10,d=10;
--#
-- source: t/grant.test:345
update mysqltest_1.t1, mysqltest_2.t1 set a=20 where c=20;
--#
-- source: t/grant.test:347
select t1.*,t2.* from mysqltest_1.t1,mysqltest_1.t2;
--#
-- source: t/grant.test:348
select t1.*,t2.* from mysqltest_2.t1,mysqltest_2.t2;
--#
-- source: t/grant.test:364
update mysqltest_2.t1, mysqltest_2.t2 set c=500,d=600;
--#
-- source: t/grant.test:367
update mysqltest_1.t1, mysqltest_1.t2 set a=100,b=200;
--#
-- source: t/grant.test:373
update mysqltest_2.t1, mysqltest_1.t2 set c=100,b=200;
--#
-- source: t/grant.test:375
update mysqltest_1.t1, mysqltest_2.t2 set a=100,d=200;
--#
-- source: t/grant.test:381
delete from mysql.user where user='mysqltest_3';
--#
-- source: t/grant.test:382
delete from mysql.db where user="mysqltest_3";
--#
-- source: t/grant.test:383
delete from mysql.tables_priv where user="mysqltest_3";
--#
-- source: t/grant.test:384
delete from mysql.columns_priv where user="mysqltest_3";
--#
-- source: t/grant.test:385
delete from mysql.global_grants where user="mysqltest_3";
--#
-- source: t/grant.test:403
create table mysqltest.t1 (a int,b int,c int);
--#
-- source: t/grant.test:413
delete from mysql.user where user=_binary'mysqltest_1';
--#
-- source: t/grant.test:423
CREATE TABLE mysqltest.dummytable (dummyfield INT);
--#
-- source: t/grant.test:424
CREATE VIEW mysqltest.dummyview AS SELECT dummyfield FROM mysqltest.dummytable;
--#
-- source: t/grant.test:430
SELECT TABLE_SCHEMA, TABLE_NAME, GROUP_CONCAT(PRIVILEGE_TYPE ORDER BY
PRIVILEGE_TYPE SEPARATOR ', ') AS PRIVILEGES FROM TABLE_PRIVILEGES WHERE GRANTEE
= '\'dummy\'@\'localhost\'' GROUP BY TABLE_SCHEMA, TABLE_NAME;
--#
-- source: t/grant.test:494
insert into tables_priv values ('','test_db','mysqltest_1','test_table','test_grantor',CURRENT_TIMESTAMP,'Select','Select');
--#
-- source: t/grant.test:496
delete from tables_priv where host = '' and user = 'mysqltest_1';
--#
-- source: t/grant.test:505
select * from mysql.db where user=@user123;
--#
-- source: t/grant.test:542
delete from mysql.user where user='mysqltest1';
--#
-- source: t/grant.test:543
delete from mysql.db where user='mysqltest1';
--#
-- source: t/grant.test:544
delete from mysql.tables_priv where user='mysqltest1';
--#
-- source: t/grant.test:580
create table t2 as select * from mysql.user where user='';
--#
-- source: t/grant.test:581
delete from mysql.user where user='';
--#
-- source: t/grant.test:597
select user, QUOTE(host) from mysql.user where user="mysqltest_8";
--#
-- source: t/grant.test:607
select * from  information_schema.schema_privileges
where grantee like "'mysqltest_8'%";
--#
-- source: t/grant.test:638
select * from  information_schema.column_privileges;
--#
-- source: t/grant.test:662
select * from  information_schema.table_privileges where table_schema NOT IN ('sys','mysql');
--#
-- source: t/grant.test:688
select * from  information_schema.user_privileges
where grantee like "'mysqltest_8'%";
--#
-- source: t/grant.test:718
insert into mysql.user select * from t2;
--#
-- source: t/grant.test:733
CREATE TABLE t_nn (c1 INT);
--#
-- source: t/grant.test:734
CREATE VIEW  v_nn AS SELECT * FROM t_nn;
--#
-- source: t/grant.test:741
CREATE VIEW  v_yn AS SELECT * FROM t_nn;
--#
-- source: t/grant.test:742
CREATE VIEW  v_gy AS SELECT * FROM t_nn;
--#
-- source: t/grant.test:743
CREATE VIEW  v_ny AS SELECT * FROM t_nn;
--#
-- source: t/grant.test:744
CREATE VIEW  v_yy AS SELECT * FROM t_nn WHERE c1=55;
--#
-- source: t/grant.test:811
DROP VIEW  mysqltest2.v_nn;
--#
-- source: t/grant.test:812
DROP VIEW  mysqltest2.v_yn;
--#
-- source: t/grant.test:813
DROP VIEW  mysqltest2.v_ny;
--#
-- source: t/grant.test:814
DROP VIEW  mysqltest2.v_yy;
--#
-- source: t/grant.test:815
DROP TABLE mysqltest2.t_nn;
--#
-- source: t/grant.test:817
DROP VIEW  mysqltest3.v_nn;
--#
-- source: t/grant.test:818
DROP TABLE mysqltest3.t_nn;
--#
-- source: t/grant.test:848
CREATE TABLE mysqltest1.t1 (
  int_field INTEGER UNSIGNED NOT NULL,
  char_field CHAR(10),
  INDEX(`int_field`)
);
--#
-- source: t/grant.test:853
CREATE TABLE mysqltest1.t2 (int_field INT);
--#
-- source: t/grant.test:895
DROP TABLE mysqltest1.t2;
--#
-- source: t/grant.test:902
ALTER TABLE t2 RENAME TO t1;
--#
-- source: t/grant.test:1155
CREATE TABLE mysqltest1.t1(c INT);
--#
-- source: t/grant.test:1156
CREATE TABLE mysqltest2.t2(c INT);
--#
-- source: t/grant.test:1231
CREATE TABLE t1 (f1 int, f2 int);
--#
-- source: t/grant.test:1232
INSERT INTO t1 VALUES(1,1), (2,2);
--#
-- source: t/grant.test:1245
UPDATE v1 SET f2 = 4;
--#
-- source: t/grant.test:1247
SELECT * FROM test.t1;
--#
-- source: t/grant.test:1261
CREATE TEMPORARY TABLE mysql.user (id INT);
--#
-- source: t/grant.test:1263
DROP TABLE mysql.user;
--#
-- source: t/grant.test:1272
create table test (col1 varchar(30));
--#
-- source: t/grant.test:1769
CREATE PROCEDURE db1.proc1(p1 INT)
 BEGIN
 SET @x = 0;
 REPEAT SET @x = @x + 1; UNTIL @x > p1 END REPEAT;
 END ;||
DELIMITER ;||

connect (con2,localhost,user2,,);
--echo ** Connect as user2 and create a procedure.
--echo ** Implicitly assignment of privileges will
--echo ** fail because the user2@localhost is an
--echo ** unknown user.
DELIMITER |;
--#
-- source: t/grant.test:3240
CREATE PROCEDURE sp_test()
BEGIN
    SELECT 'Hello, World!';
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/grant.test:3247
CREATE FUNCTION fc_test()
RETURNS VARCHAR(50)
BEGIN
    RETURN 'Hello, World!';
END|
DELIMITER ;|

CREATE TABLE t1 (
    id INT PRIMARY KEY
);

CREATE USER test;

GRANT EXECUTE ON FUNCTION fc_test TO test;

GRANT EXECUTE ON PROCEDURE sp_test TO test;

GRANT SELECT ON t1 TO test;

GRANT ALL ON test_db.t1 TO test;

GRANT EXECUTE ON test_db.* TO test;

SET sql_mode='ANSI_QUOTES';

CREATE DATABASE "test_.'`db";
USE "test_.'`db";

DELIMITER;
--#
-- source: t/grant.test:3276
CREATE PROCEDURE "sp.'`_test"()
BEGIN
    SELECT 'Hello, World!';
END|
DELIMITER ;|

DELIMITER;
--#
-- source: t/grant.test:3283
CREATE FUNCTION "fc_.'`test"()
RETURNS VARCHAR(50)
BEGIN
    RETURN 'Hello, World!';
END|
DELIMITER ;|

CREATE TABLE "t.'`1" (
    id INT PRIMARY KEY
);

GRANT EXECUTE ON FUNCTION "fc_.'`test" TO test;

GRANT EXECUTE ON PROCEDURE "sp.'`_test" TO test;

GRANT SELECT ON "t.'`1" TO test;

GRANT ALL ON "test_.'`db"."t.'`1" TO test;

GRANT EXECUTE ON "test_.'`db".* TO test;

SHOW GRANTS FOR test;

SET sql_mode='';

SHOW GRANTS FOR test;

SET SQL_MODE='ANSI_QUOTES';

DROP DATABASE "test_.'`db";
DROP DATABASE test_db;
DROP USER test;


--source include/wait_until_count_sessions.inc
--#
-- source: t/grant2.test:8
create temporary table user_copy as select * from mysql.user;
--#
-- source: t/grant2.test:33
delete from mysql.user where user like 'mysqltest\_%';
--#
-- source: t/grant2.test:34
delete from mysql.db where user like 'mysqltest\_%';
--#
-- source: t/grant2.test:35
delete from mysql.tables_priv where user like 'mysqltest\_%';
--#
-- source: t/grant2.test:36
delete from mysql.columns_priv where user like 'mysqltest\_%';
--#
-- source: t/grant2.test:78
select current_user();
--#
-- source: t/grant2.test:122
create table t1 (id int primary key, data varchar(255));
--#
-- source: t/grant2.test:127
insert into t1 values (1, 'I can''t change it!');
--#
-- source: t/grant2.test:129
update t1 set data='I can change it!' where id = 1;
--#
-- source: t/grant2.test:132
insert into t1 values (1, 'XXX') on duplicate key update data= 'I can change it!';
--#
-- source: t/grant2.test:211
delete from mysql.user where user like 'mysqltest\_1';
--#
-- source: t/grant2.test:212
delete from mysql.db where user like 'mysqltest\_1';
--#
-- source: t/grant2.test:223
create table t1(c1 int);
--#
-- source: t/grant2.test:224
create table t2(c1 int, c2 int);
--#
-- source: t/grant2.test:237
select host,user,length(authentication_string) from mysql.user where user like 'mysqltest_%' order by host,user,authentication_string;
--#
-- source: t/grant2.test:238
select host,db,user from mysql.db where user like 'mysqltest_%' order by host,db,user;
--#
-- source: t/grant2.test:239
select host,db,user,table_name from mysql.tables_priv where user like 'mysqltest_%' order by host,db,user,table_name;
--#
-- source: t/grant2.test:240
select host,db,user,table_name,column_name from mysql.columns_priv where user like 'mysqltest_%' order by host,db,user,table_name,column_name;
--#
-- source: t/grant2.test:268
insert into mysql.db set user='mysqltest_1', db='%', host='%';
--#
-- source: t/grant2.test:275
select host,db,user from mysql.db where user = 'mysqltest_1' order by host,db,user;
--#
-- source: t/grant2.test:278
insert into mysql.tables_priv set host='%', db='test', user='mysqltest_1', table_name='t1';
--#
-- source: t/grant2.test:283
select host,db,user,table_name from mysql.tables_priv where user = 'mysqltest_1' order by host,db,user,table_name;
--#
-- source: t/grant2.test:286
insert into mysql.columns_priv set host='%', db='test', user='mysqltest_1', table_name='t1', column_name='c1';
--#
-- source: t/grant2.test:291
select host,db,user,table_name,column_name from mysql.columns_priv where user = 'mysqltest_1' order by host,db,user,table_name,column_name;
--#
-- source: t/grant2.test:317
drop user 'mysqltest_2' identified by 'Mysqltest-2';
