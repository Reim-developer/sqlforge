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
-- source: t/limit.test:75
(SELECT * FROM t1 LIMIT 5) UNION ALL
SELECT * FROM t2
LIMIT 8;
--#
-- source: t/limit.test:79
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION ALL
SELECT * FROM t2
LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:83
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION ALL
SELECT * FROM t2
LIMIT 8;
--#
-- source: t/limit.test:87
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION ALL
SELECT * FROM t2
LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:91
(SELECT * FROM t1 LIMIT 5) UNION ALL
SELECT * FROM t2
ORDER BY a LIMIT 8;
--#
-- source: t/limit.test:95
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION ALL
SELECT * FROM t2
ORDER BY a LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:99
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION ALL
SELECT * FROM t2
ORDER BY a LIMIT 8;
--#
-- source: t/limit.test:103
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION ALL
SELECT * FROM t2
ORDER BY a LIMIT 8 OFFSET 1;
--#
-- source: t/limit.test:107
(SELECT * FROM t1 LIMIT 5) UNION
(SELECT * FROM t2 LIMIT 4)
LIMIT 7;
--#
-- source: t/limit.test:111
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION
(SELECT * FROM t2 LIMIT 4 OFFSET 2)
LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:115
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4)
LIMIT 7;
--#
-- source: t/limit.test:119
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4 OFFSET 2)
LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:123
(SELECT * FROM t1 LIMIT 5) UNION
(SELECT * FROM t2 LIMIT 4)
ORDER BY a LIMIT 7;
--#
-- source: t/limit.test:127
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION
(SELECT * FROM t2 LIMIT 4 OFFSET 2)
ORDER BY a LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:131
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4)
ORDER BY a LIMIT 7;
--#
-- source: t/limit.test:135
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4 OFFSET 2)
ORDER BY a LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:139
(SELECT * FROM t1 LIMIT 5) UNION ALL
(SELECT * FROM t2 LIMIT 4)
LIMIT 7;
--#
-- source: t/limit.test:143
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION ALL
(SELECT * FROM t2 LIMIT 4 OFFSET 2)
LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:147
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION ALL
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4)
LIMIT 7;
--#
-- source: t/limit.test:151
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION ALL
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4 OFFSET 2)
LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:155
(SELECT * FROM t1 LIMIT 5) UNION ALL
(SELECT * FROM t2 LIMIT 4)
ORDER BY a LIMIT 7;
--#
-- source: t/limit.test:159
(SELECT * FROM t1 LIMIT 5 OFFSET 4) UNION ALL
(SELECT * FROM t2 LIMIT 4 OFFSET 2)
ORDER BY a LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:163
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5) UNION ALL
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4)
ORDER BY a LIMIT 7;
--#
-- source: t/limit.test:167
(SELECT * FROM t1 ORDER BY a DESC LIMIT 5 OFFSET 4) UNION ALL
(SELECT * FROM t2 ORDER BY a DESC LIMIT 4 OFFSET 2)
ORDER BY a LIMIT 7 OFFSET 1;
--#
-- source: t/limit.test:177
create table t1 (a int not null default 0 primary key, b int not null default 0);
--#
-- source: t/limit.test:179
insert into t1 values (1,1),(2,1),(3,1);
--#
-- source: t/limit.test:180
update t1 set a=4 where b=1 limit 1;
--#
-- source: t/limit.test:182
update t1 set b=2 where b=1 limit 2;
--#
-- source: t/limit.test:184
update t1 set b=4 where b=1;
--#
-- source: t/limit.test:186
delete from t1 where b=2 limit 1;
--#
-- source: t/limit.test:193
insert into t1 (i) values(1),(1),(1);
--#
-- source: t/limit.test:195
update t1 set i=2 limit 1;
--#
-- source: t/limit.test:196
delete from t1 limit 0;
--#
-- source: t/limit.test:197
update t1 set i=3 limit 0;
--#
-- source: t/limit.test:203
select 0 limit 0;
--#
-- source: t/limit.test:209
CREATE TABLE t1(id int auto_increment primary key, id2 int, index(id2));
--#
-- source: t/limit.test:210
INSERT INTO t1 (id2) values (0),(0),(0);
--#
-- source: t/limit.test:211
DELETE FROM t1 WHERE id=1;
--#
-- source: t/limit.test:212
INSERT INTO t1 SET id2=0;
--#
-- source: t/limit.test:214
DELETE FROM t1 WHERE id2 = 0 ORDER BY id LIMIT 1;
--#
-- source: t/limit.test:217
DELETE FROM t1 WHERE id2 = 0 ORDER BY id desc LIMIT 1;
--#
-- source: t/limit.test:224
create table t1 (a integer);
--#
-- source: t/limit.test:227
select 1 as a from t1 union all select 1 from dual limit 1;
--#
-- source: t/limit.test:228
(select 1 as a from t1) union all (select 1 from dual) limit 1;
--#
-- source: t/limit.test:235
insert into t1 values (1),(2),(3),(4),(5),(6),(7);
--#
-- source: t/limit.test:237
explain select count(*) c FROM t1 WHERE a > 0 ORDER BY c LIMIT 3;
--#
-- source: t/limit.test:238
select count(*) c FROM t1 WHERE a > 0 ORDER BY c LIMIT 3;
--#
-- source: t/limit.test:239
explain select sum(a) c FROM t1 WHERE a > 0 ORDER BY c LIMIT 3;
--#
-- source: t/limit.test:240
select sum(a) c FROM t1 WHERE a > 0 ORDER BY c LIMIT 3;
--#
-- source: t/limit.test:273
select 1 as a limit 4294967296,10;
--#
-- source: t/limit.test:281
SELECT COUNT(*) FROM t1 LIMIT 1 OFFSET 3;
--#
-- source: t/limit.test:290
SELECT t1.pk FROM (SELECT DISTINCT * FROM t1) AS t1 WHERE t1.pk=1 LIMIT 1 OFFSET 2;
--#
-- source: t/limit.test:309
SELECT JSON_OBJECTAGG(NULL, '') FROM t1, t1 AS t2 GROUP BY t1.pk LIMIT 2 OFFSET 5;
--#
-- source: t/limit.test:319
CREATE TABLE t1 (
  col_int_key INT DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  KEY idx_CC_col_int_key (col_int_key),
  KEY idx_CC_col_varchar_key (col_varchar_key)
);
--#
-- source: t/limit.test:326
INSERT INTO t1 VALUES(1,'A');
--#
-- source: t/limit.test:328
SELECT col_varchar_key AS f1
  FROM t1
  WHERE (col_int_key NOT BETWEEN 10 AND 15 OR col_varchar_key < '2') AND col_int_key IS NULL
  GROUP BY f1 LIMIT 100;
--#
-- source: t/limit.test:333
EXPLAIN
SELECT col_varchar_key AS f1
  FROM t1
  WHERE (col_int_key NOT BETWEEN 10 AND 15 OR col_varchar_key < '2') AND col_int_key IS NULL
  GROUP BY f1 LIMIT 100;
--#
-- source: t/limit.test:346
CREATE TEMPORARY TABLE t1 (i INT);
--#
-- source: t/limit.test:351
SELECT * FROM (SELECT * FROM t1 ORDER BY i DESC LIMIT 3) AS alias LIMIT 2;
--#
-- source: t/limit.test:353
(SELECT * FROM t1 ORDER BY i DESC LIMIT 3) LIMIT 2;
--#
-- source: t/limit.test:355
WITH cte AS (SELECT 1) (SELECT * FROM t1 ORDER BY i DESC LIMIT 3) LIMIT 2;
--#
-- source: t/limit.test:376
CREATE TABLE a (
  col_int int,
  col_varchar_255 varchar(255),
  pk integer auto_increment  primary key
) ENGINE=myisam;
--#
-- source: t/limit.test:382
CREATE TABLE b (
  col_varchar_10 varchar(10),
  pk integer primary key
) ENGINE=myisam;
--#
-- source: t/limit.test:388
SELECT STRAIGHT_JOIN a.pk
FROM a
  JOIN b ON a.col_varchar_255 = b.col_varchar_10
WHERE b.pk <= a.col_int
ORDER BY a.pk LIMIT 10;
--#
-- source: t/limit.test:394
INSERT INTO a(col_int,col_varchar_255) VALUES (0,""),(1,"");
--#
-- source: t/limit.test:404
INSERT INTO a(col_int,col_varchar_255) SELECT col_int,col_varchar_255 FROM a;
--#
-- source: t/limit.test:423
DROP TABLE b;
--#
-- source: t/limit.test:428
CREATE TABLE t1(id INTEGER);
--#
-- source: t/limit.test:429
INSERT INTO t1 (id) VALUES (1), (2), (3);
--#
-- source: t/limit.test:441
CREATE TABLE t1(id INTEGER, c1 INTEGER, c2 INTEGER, c3 INTEGER);
--#
-- source: t/limit.test:442
INSERT INTO t1 VALUES(1,1,1,1),(2,2,2,2),(3,9,9,9),(4,10,10,10),(6,1,2,888);
--#
-- source: t/limit.test:456
SELECT (SELECT 1 LIMIT 10 OFFSET 1) AS res;
--#
-- source: t/limit.test:457
SELECT (SELECT 1 LIMIT 0) AS res;
--#
-- source: t/limit.test:458
SELECT (SELECT 1 LIMIT 10 OFFSET 0) AS res;
--#
-- source: t/limit.test:459
SELECT (SELECT 1 LIMIT 1) AS res;
--#
-- source: t/limit_myisam.test:9
CREATE TABLE t1 (a INT, KEY (a)) ENGINE=Myisam;
--#
-- source: t/limit_myisam.test:11
EXPLAIN SELECT * FROM t1 ORDER BY a LIMIT 1;
--#
-- source: t/loaddata.test:5
create table t1 (a date, b date, c date not null, d date);
--#
-- source: t/loaddata.test:39
create table t1 (a text, b text);
--#
-- source: t/loaddata.test:41
select concat('|',a,'|'), concat('|',b,'|') from t1;
--#
-- source: t/loaddata.test:44
create table t1 (a int, b char(10)) charset latin1;
--#
-- source: t/loaddata.test:58
create table t1(id integer not null auto_increment primary key);
--#
-- source: t/loaddata.test:70
FIELDS TERMINATED BY '' OPTIONALLY ENCLOSED BY '' LINES TERMINATED BY '\r\n'
FROM t1;
--#
-- source: t/loaddata.test:74
FIELDS TERMINATED BY '' OPTIONALLY ENCLOSED BY '' LINES TERMINATED BY '\r\n';
--#
-- source: t/loaddata.test:85
create table t1 (a varchar(20), b varchar(20));
--#
-- source: t/loaddata.test:95
CREATE TABLE t1 (
  id INT AUTO_INCREMENT PRIMARY KEY,
  c1 VARCHAR(255)
);
--#
-- source: t/loaddata.test:100
CREATE TABLE t2 (
  id INT,
  c2 VARCHAR(255)
);
--#
-- source: t/loaddata.test:105
INSERT INTO t1 (c1) VALUES
  ('r'),   ('rr'),   ('rrr'),   ('rrrr'),
  ('.r'),  ('.rr'),  ('.rrr'),  ('.rrrr'),
  ('r.'),  ('rr.'),  ('rrr.'),  ('rrrr.'),
  ('.r.'), ('.rr.'), ('.rrr.'), ('.rrrr.');
--#
-- source: t/loaddata.test:118
SELECT t1.id, c1, c2 FROM t1 LEFT  JOIN t2 ON t1.id=t2.id WHERE c1 != c2;
--#
-- source: t/loaddata.test:119
SELECT t1.id, c1, c2 FROM t1 RIGHT JOIN t2 ON t1.id=t2.id WHERE c1 != c2;
--#
-- source: t/loaddata.test:129
create table t1 (a int default 100, b int, c varchar(60));
--#
-- source: t/loaddata.test:165
create table t2 (num int primary key, str varchar(10));
--#
-- source: t/loaddata.test:166
insert into t2 values (10,'Ten'), (15,'Fifteen');
--#
-- source: t/loaddata.test:198
insert into t1 values(1),(null);
--#
-- source: t/loaddata.test:199
create table t2(f2 int auto_increment primary key);
--#
-- source: t/loaddata.test:214
create table t1(f1 int, f2 timestamp not null default current_timestamp);
--#
-- source: t/loaddata.test:215
create table t2(f1 int);
--#
-- source: t/loaddata.test:223
select f1 from t1 where f2 <> '0000-00-00 00:00:00' order by f1;
--#
-- source: t/loaddata.test:228
FIELDS TERMINATED BY '' OPTIONALLY ENCLOSED BY '' LINES TERMINATED BY '\r\n'
FROM t2;
--#
-- source: t/loaddata.test:243
CREATE TABLE t1 (c1 INT, c2 TIMESTAMP, c3 REAL, c4 DOUBLE);
--#
-- source: t/loaddata.test:245
INSERT INTO t1 (c1, c2, c3, c4) VALUES (10, '1970-02-01 01:02:03', 1.1E-100, 1.1E+100);
--#
-- source: t/loaddata.test:274
DROP VIEW IF EXISTS v3;
--#
-- source: t/loaddata.test:278
CREATE TABLE t1(c1 INT, c2 VARCHAR(255));
--#
-- source: t/loaddata.test:282
CREATE VIEW v2 AS SELECT 1 + 2 AS c0, c1, c2 FROM t1;
--#
-- source: t/loaddata.test:283
CREATE VIEW v3 AS SELECT 1 AS d1, 2 AS d2;
--#
-- source: t/loaddata.test:389
CREATE TABLE t1 (id INT, val1 CHAR(3));
--#
-- source: t/loaddata.test:409
INSERT INTO t1 (id, val1) VALUES (1, '\aa');
--#
-- source: t/loaddata.test:424
CREATE TABLE t1 (id INT PRIMARY KEY, val1 CHAR(4));
--#
-- source: t/loaddata.test:430
INSERT INTO t1 (id, val1) VALUES (5, '\ttab');
--#
-- source: t/loaddata.test:431
INSERT INTO t1 (id, val1) VALUES (4, '\\r');
--#
-- source: t/loaddata.test:433
INSERT INTO t1 (id, val1) VALUES (3, '\tx');
--#
-- source: t/loaddata.test:443
SELECT 'before' AS t, id, val1, hex(val1) FROM t1 UNION
 SELECT 'after' AS t, id, val1, hex(val1) FROM t2 ORDER BY id,t DESC;
--#
-- source: t/loaddata.test:529
select load_file(0x0A9FB76C661B409C4BEC88098C5DD71B1072F9691F2E827D7EC8F092B299868A3CE196C04F0FB18CAB4E1557EB72331D812379DE7A75CA21C32E7C722C59E5CC33EF262EF04187B0F0EE756FA984DF2EAD37B1E4ADB064C3C5038F2E3B2D661B1C1150AAEB5425512E14D7506166D92D4533872E662F4B2D1428AAB5CCA72E75AA2EF325E196A5A02E2E8278873C64375845994B0F39BE2FF7B478332A7B0AA5E48877C47B6F513E997848AF8CCB8A899F3393AB35333CF0871E36698193862D486B4B9078B70C0A0A507B8A250F3F876F5A067632D5E65193E4445A1EC3A2C9B4C6F07AC334F0F62BC33357CB502E9B1C19D2398B6972AEC2EF21630F8C9134C4F7DD662D8AD7BDC9E19C46720F334B66C22D4BF32ED275144E20E7669FFCF6FC143667C9F02A577F32960FA9F2371BE1FA90E49CBC69C01531F140556854D588DD0E55E1307D78CA38E975CD999F9AEA604266329EE62BFB5ADDA67F549E211ECFBA906C60063696352ABB82AA782D25B17E872EA587871F450446DB1BAE0123D20404A8F2D2698B371002E986C8FCB969A99FF0E150A2709E2ED7633D02ADA87D5B3C9487D27B2BD9D21E2EC3215DCC3CDCD884371281B95A2E9987AAF82EB499C058D9C3E7DC1B66635F60DB121C72F929622DD47B6B2E69F59FF2AE6B63CC2EC60FFBA20EA50569DBAB5DAEFAEB4F03966C9637AB55662EDD28439155A82D053A5299448EDB2E7BEB0F62889E2F84E6C7F34B3212C9AAC32D521D5AB8480993F1906D5450FAB342A0FA6ED223E178BAC036B81E15783604C32A961EA1EF20BE2EBB93D34ED37BC03142B7583303E4557E48551E4BD7CBDDEA146D5485A5D212C35189F0BD6497E66912D2780A59A53B532E12C0A5ED1EC0445D96E8F2DD825221CFE4A65A87AA21DC8750481B9849DD81694C3357A0ED9B78D608D8EDDE28FAFBEC17844DE5709F41E121838DB55639D77E32A259A416D7013B2EB1259FDE1B498CBB9CAEE1D601DF3C915EA91C69B44E6B72062F5F4B3C73F06F2D5AD185E1692E2E0A01E7DD5133693681C52EE13B2BE42D03BDCF48E4E133CF06662339B778E1C3034F9939A433E157449172F7969ACCE1F5D2F65A4E09E4A5D5611EBEDDDBDB0C0C0A);
--#
-- source: t/loaddata.test:544
select @@character_set_filesystem;
--#
-- source: t/loaddata.test:566
CREATE TABLE t1(col0 LONGBLOB);
--#
-- source: t/loaddata.test:583
CREATE TABLE t1 (id INT NOT NULL);
--#
-- source: t/loaddata.test:654
create table t1(a point);
--#
-- source: t/loaddata.test:669
CREATE VIEW v1 AS SELECT t1.a FROM t1, t1 AS t2;
--#
-- source: t/loaddata.test:681
CREATE TABLE t1 (fld1 INT);
--#
-- source: t/loaddata.test:691
FIELDS TERMINATED BY 't' LINES TERMINATED BY '';
--#
-- source: t/loaddata.test:703
CREATE TABLE t1 (val TEXT);
--#
-- source: t/loaddata.test:706
SELECT HEX(val) FROM t1;
--#
-- source: t/loaddata.test:716
DROP TABLE d1.t1, d2.t1;
--#
-- source: t/loaddata.test:723
CREATE TABLE t(a INTEGER PRIMARY KEY, b INTEGER, c INTEGER);
--#
-- source: t/loaddata.test:724
CREATE VIEW v AS SELECT a, b+c AS d FROM t;
--#
-- source: t/loaddata.test:740
CREATE TABLE t1(a VARCHAR(20)) CHARSET utf8mb4;
--#
-- source: t/loaddata.test:745
CREATE TABLE t1(a VARCHAR(20)) CHARSET gb18030;
--#
-- source: t/loaddata.test:758
CREATE TABLE t1(a VARCHAR(20));
--#
-- source: t/loaddata.test:779
CREATE TABLE t2(a BLOB);
--#
-- source: t/loaddata.test:787
CREATE TABLE t3(a VARCHAR(20), i INT NOT NULL);
--#
-- source: t/loaddata.test:803
CREATE TABLE t1 (x DOUBLE, y DOUBLE, g GEOMETRY NOT NULL SRID 4326);
--#
-- source: t/loaddata.test:815
SELECT x, y, ST_AsText(g), ST_SRID(g) FROM t1;
--#
-- source: t/loaddata.test:826
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, j INT);
--#
-- source: t/loaddata.test:827
INSERT INTO t1 VALUES (0, 1);
--#
-- source: t/loaddata.test:873
INSERT INTO t1 VALUES('[]');
--#
-- source: t/loaddata.test:907
CREATE TABLE t1 (c1 varchar(5), c2 varchar(5));
--#
-- source: t/loaddata.test:909
CREATE TABLE t2 (d1 varchar(5), d2 varchar(5));
--#
-- source: t/loaddata.test:910
INSERT INTO t2 VALUES ('a','a'), ('b','b');
--#
-- source: t/loaddata.test:928
CREATE TABLE t1 (c1 CHAR(10) NOT NULL);
--#
-- source: t/loaddata.test:929
INSERT INTO t1 VALUES ('236451');
--#
-- source: t/loaddata.test:930
CREATE TABLE t2(c1 SMALLINT, c2 CHAR(10));
--#
-- source: t/loaddata.test:931
INSERT INTO t2 VALUES (0,'236451');
--#
-- source: t/loaddata.test:932
INSERT INTO t2 VALUES (1,'236451');
--#
-- source: t/loaddata.test:933
CREATE TABLE t3(c1 SMALLINT, c2 CHAR(10));
--#
-- source: t/loaddata.test:934
INSERT INTO t3 VALUES (0,'236451');
--#
-- source: t/loaddata.test:954
CREATE TABLE ibstd_03 (
  a INT NOT NULL,
  d INT NOT NULL,
  b BLOB NOT NULL,
  c TEXT,
  vadcol INT AS (a+length(d)) STORED,
  vbcol CHAR(2) AS (substr(b,2,2)) VIRTUAL,
  vbidxcol CHAR(3) AS (substr(b,1,3)) VIRTUAL
  )
;
--#
-- source: t/loaddata.test:975
DROP TABLE ibstd_03;
--#
-- source: t/loaddata.test:987
CREATE TABLE t2 (
  id INT NOT NULL,
  a CHAR(20) NOT NULL DEFAULT '',
  b CHAR(20) NOT NULL DEFAULT '',
  c JSON NOT NULL,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/loaddata.test:1005
INSERT INTO t2 VALUES (501, 'abc', 'bb', '{"abc":2}');
--#
-- source: t/loaddata.test:1007
SELECT * FROM t2 ORDER BY id;
--#
-- source: t/loaddata.test:1018
CREATE TABLE t3 (
  id INT NOT NULL,
  b CHAR(20) NOT NULL DEFAULT '',
  PRIMARY KEY (id)
);
--#
-- source: t/loaddata.test:1035
SELECT id, b, b = '' AS b_is_default FROM t3 ORDER BY id;
--#
-- source: t/loaddata_special.test:8
select load_file("/proc/uptime");
--#
-- source: t/loaddata_special.test:16
select load_file("/proc/modules");
--#
-- source: t/loaddata_special.test:24
select load_file("/proc/self/fd/0");
--#
-- source: t/loadxml.test:10
create table t1 (a int, b varchar(64));
--#
-- source: t/loadxml.test:40
select 1 as xml;
--#
-- source: t/loadxml.test:49
insert into t1 values (1, '12345678900987654321'), (2, 'asdfghjkl;asdfghjkl;');
--#
-- source: t/loadxml.test:68
create table t2(fl text);
--#
-- source: t/loadxml.test:100
create table t1 (
  id int(11) not null,
  text text,
  primary key (id)
) default charset=latin1;
--#
-- source: t/loadxml.test:112
CREATE TABLE t1 (a text, b text);
--#
-- source: t/loadxml.test:122
CREATE TABLE t1 (col1 VARCHAR(3), col2 VARCHAR(3), col3 VARCHAR(3), col4 VARCHAR(4));
--#
-- source: t/loadxml.test:124
SELECT * FROM t1 ORDER BY col1, col2, col3, col4;
--#
-- source: t/loadxml.test:127
CREATE TABLE t1 (col1 VARCHAR(3), col2 VARCHAR(3), col3 INTEGER);
--#
-- source: t/loadxml.test:129
SELECT * FROM t1 ORDER BY col1, col2, col3;
--#
-- source: t/loadxml.test:137
CREATE TABLE t2(i INT NOT NULL);
--#
-- source: t/loadxml.test:146
CREATE TABLE t3 (col1 VARCHAR(3), col2 VARCHAR(3), col3 INTEGER);
--#
-- source: t/loadxml.test:156
CREATE TABLE t4 (col1 VARCHAR(3), col2 VARCHAR(3), col3 INTEGER, col4 INT NOT NULL);
--#
-- source: t/loadxml.test:167
CREATE TABLE t1(a INT NOT NULL PRIMARY KEY, p INT NULL);
--#
-- source: t/loadxml.test:172
CREATE TABLE t1(a INT NOT NULL PRIMARY KEY, p INT NULL, s VARCHAR(100));
--#
-- source: t/loadxml.test:183
CREATE TABLE t1 (a VARCHAR(100));
--#
-- source: t/locale.test:15
SELECT @@lc_time_names;
--#
-- source: t/locale.test:18
INSERT INTO t1 VALUES
('2006-01-01'),('2006-01-02'),('2006-01-03'),
('2006-01-04'),('2006-01-05'),('2006-01-06'),('2006-01-07');
--#
-- source: t/locale.test:21
SELECT a, date_format(a,'%a') as abday, dayname(a) as day FROM t1 ORDER BY a;
--#
-- source: t/locale.test:25
INSERT INTO t1 VALUES
('2006-01-01'),('2006-02-01'),('2006-03-01'),
('2006-04-01'),('2006-05-01'),('2006-06-01'),
('2006-07-01'),('2006-08-01'),('2006-09-01'),
('2006-10-01'),('2006-11-01'),('2006-12-01');
--#
-- source: t/locale.test:30
SELECT a, date_format(a,'%b') as abmon, monthname(a) as mon FROM t1 ORDER BY a;
--#
-- source: t/locale.test:32
SELECT format(123456.789, 3, 'el_GR');
--#
-- source: t/locale.test:43
SELECT format(123456.789, 3, 'sr_RS');
--#
-- source: t/locale.test:50
SELECT DATE_FORMAT('2001-01-01', '%w %a %W');
--#
-- source: t/locale.test:51
SELECT DATE_FORMAT('2001-01-02', '%w %a %W');
--#
-- source: t/locale.test:52
SELECT DATE_FORMAT('2001-01-03', '%w %a %W');
--#
-- source: t/locale.test:53
SELECT DATE_FORMAT('2001-01-04', '%w %a %W');
--#
-- source: t/locale.test:54
SELECT DATE_FORMAT('2001-01-05', '%w %a %W');
--#
-- source: t/locale.test:55
SELECT DATE_FORMAT('2001-01-06', '%w %a %W');
--#
-- source: t/locale.test:56
SELECT DATE_FORMAT('2001-01-07', '%w %a %W');
--#
-- source: t/locale.test:72
SELECT DATE_FORMAT('2001-03-01', '%c %b %M');
--#
-- source: t/locale.test:81
SELECT DATE_FORMAT('2001-01-01', '%c %b %M');
--#
-- source: t/locale.test:82
SELECT DATE_FORMAT('2001-02-01', '%c %b %M');
--#
-- source: t/locale.test:84
SELECT DATE_FORMAT('2001-04-01', '%c %b %M');
--#
-- source: t/locale.test:85
SELECT DATE_FORMAT('2001-05-01', '%c %b %M');
--#
-- source: t/locale.test:86
SELECT DATE_FORMAT('2001-06-01', '%c %b %M');
--#
-- source: t/locale.test:87
SELECT DATE_FORMAT('2001-07-01', '%c %b %M');
--#
-- source: t/locale.test:88
SELECT DATE_FORMAT('2001-08-01', '%c %b %M');
--#
-- source: t/locale.test:89
SELECT DATE_FORMAT('2001-09-01', '%c %b %M');
--#
-- source: t/locale.test:90
SELECT DATE_FORMAT('2001-10-01', '%c %b %M');
--#
-- source: t/locale.test:91
SELECT DATE_FORMAT('2001-11-01', '%c %b %M');
--#
-- source: t/locale.test:92
SELECT DATE_FORMAT('2001-12-01', '%c %b %M');
--#
-- source: t/locale.test:98
SELECT DATE_FORMAT('2010-03-23 11:00:00','%h %p');
--#
-- source: t/locale.test:99
SELECT DATE_FORMAT('2010-03-23 13:00:00','%h %p');
--#
-- source: t/locale.test:102
SELECT format(123456789,2,'rm_CH');
--#
-- source: t/locale.test:107
SELECT * FROM non_existent;
--#
-- source: t/lock.test:18
drop table t2, t3, t1;
--#
-- source: t/lock.test:25
alter table t2 add column c2 int;
--#
-- source: t/lock.test:30
create table t1 ( a int(11) not null auto_increment, primary key(a));
--#
-- source: t/lock.test:31
create table t2 ( a int(11) not null auto_increment, primary key(a));
--#
-- source: t/lock.test:33
delete from t1 using t1,t2 where t1.a=t2.a;
--#
-- source: t/lock.test:34
delete t1 from t1,t2 where t1.a=t2.a;
--#
-- source: t/lock.test:36
delete from t2 using t1,t2 where t1.a=t2.a;
--#
-- source: t/lock.test:38
delete t2 from t1,t2 where t1.a=t2.a;
--#
-- source: t/lock.test:101
drop view if exists v_bug5719;
--#
-- source: t/lock.test:105
create temporary table t2 (a int);
--#
-- source: t/lock.test:107
create view v_bug5719 as select 1;
--#
-- source: t/lock.test:117
select * from v_bug5719;
--#
-- source: t/lock.test:119
drop view v_bug5719;
--#
-- source: t/lock.test:126
create or replace view v_bug5719 as select * from t1;
--#
-- source: t/lock.test:164
create view v_bug5719 as select * from t2;
--#
-- source: t/lock.test:173
CREATE TABLE t1 (
table1_rowid SMALLINT NOT NULL
);
--#
-- source: t/lock.test:176
CREATE TABLE t2 (
table2_rowid SMALLINT NOT NULL
);
--#
-- source: t/lock.test:183
DELETE FROM t1 
WHERE EXISTS 
( 
SELECT 'x' 
FROM t2
WHERE t1.table1_rowid = t2.table2_rowid
) ;
--#
-- source: t/lock.test:193
SELECT * FROM t1 WHERE 1 IN (SELECT * FROM t2 FOR UPDATE);
--#
-- source: t/lock.test:207
create temporary table t1 (a int);
--#
-- source: t/lock.test:226
insert into t1 values (33);
--#
-- source: t/lock.test:275
create view v1 as select * from t2;
--#
-- source: t/lock.test:278
alter table t2 add column k int;
--#
-- source: t/lock.test:287
create function f1 () returns int
begin
  insert into t2 values (1);
  return 0;
end|
delimiter ;|
create table t2 (j int);
create view v1 as select f1() from t1;
lock tables v1 read;
flush table t2;
alter table t2 add column k int;
create trigger t2_bi before insert on t2 for each row set @a:=1;
repair table t2;
drop table t2;
unlock tables;
drop view v1;
drop function f1;
--echo 
--echo 
create trigger t1_ai after insert on t1 for each row insert into t2 values (1);
create table t2 (j int);
lock tables t1 write;
alter table t2 add column k int;
create trigger t2_bi before insert on t2 for each row set @a:=1;
repair table t2;
flush table t2;
drop table t2;
unlock tables;
drop trigger t1_ai;
drop tables t1;


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
create table t1 (i int);
lock tables t1 write, t1 as a read, t1 as b read;
alter table t1 add column j int;
unlock tables;
drop table t1;
create temporary table t1 (i int);
--echo 
--echo 
--echo 
--echo 
--error ER_CANT_REOPEN_TABLE
lock tables t1 write, t1 as a read, t1 as b read;
alter table t1 add column j int;
unlock tables;
drop table t1;
--echo 


--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT);
LOCK TABLE t1 WRITE;

--echo 
--error ER_LOCK_OR_ACTIVE_TRANSACTION
HANDLER t1 OPEN;
--error ER_LOCK_OR_ACTIVE_TRANSACTION
HANDLER t1 READ FIRST;
--error ER_LOCK_OR_ACTIVE_TRANSACTION
HANDLER t1 CLOSE;

UNLOCK TABLES;
DROP TABLE t1;


--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT);

LOCK TABLE t1 READ;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
FLUSH TABLES;

LOCK TABLE t1 WRITE;
FLUSH TABLES;

--echo 
--echo 
--echo 
LOCK TABLE t1 READ;
--error ER_LOCK_OR_ACTIVE_TRANSACTION
FLUSH TABLES WITH READ LOCK;

LOCK TABLE t1 WRITE;
--error ER_LOCK_OR_ACTIVE_TRANSACTION
FLUSH TABLES WITH READ LOCK;

UNLOCK TABLES;
DROP TABLE t1;


--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (f1 INT, f2 INT) ENGINE = MEMORY;
CREATE TRIGGER t1_ai AFTER INSERT ON t1 FOR EACH ROW 
  UPDATE LOW_PRIORITY t1 SET f2 = 7; 

--echo 
--echo 
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t1(f1) VALUES(0);

DROP TABLE t1;


--echo 
--echo 
--echo 

connect (con2, localhost, root);
CREATE TABLE t1 (id INT);
CREATE TABLE t2 (id INT);

--echo 
connection default;
LOCK TABLE t1 WRITE;
ANALYZE TABLE t1;

--echo 
connection con2;
LOCK TABLE t2 WRITE;
--echo 
--echo 
FLUSH TABLE t2;

UNLOCK TABLES;

--echo 
connection default;
UNLOCK TABLES;
DROP TABLE t1, t2;
disconnect con2;


--echo 
--echo 
--echo 



--source include/wait_until_count_sessions.inc

call mtr.add_suppression("Can't open and lock privilege tables: Table 'user' was not locked with LOCK TABLES");
--echo 
--echo 
--echo 
--echo 
--echo 
--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings
CREATE TABLE t1 (c1 INT);
LOCK TABLES t1 READ;
--error ER_TABLE_NOT_LOCKED
FLUSH PRIVILEGES;
UNLOCK TABLES;
FLUSH PRIVILEGES;
DROP TABLE t1;
--#
-- source: t/lock_backup_ddl.test:25
CREATE TABLE testtable_1 (c1 int, c2 varchar(10));
--#
-- source: t/lock_backup_ddl.test:27
CREATE VIEW testview_1 AS SELECT c2 FROM testtable_1;
--#
-- source: t/lock_backup_ddl.test:29
CREATE INDEX testindex_1 ON testtable_1(c1);
--#
-- source: t/lock_backup_ddl.test:34
CREATE PROCEDURE testproc_1()
BEGIN
SELECT * FROM testtable_1;
END//
DELIMITER ;//

--error ER_LOCK_WAIT_TIMEOUT
CREATE EVENT testevent_1 ON SCHEDULE EVERY 10 SECOND DO SELECT 1;
--error ER_LOCK_WAIT_TIMEOUT
CREATE TRIGGER testtrigger_1 BEFORE INSERT ON testtable_1 FOR EACH ROW SET @a:=1;
INSERT INTO t1 VALUES(1),(2),(3);
CREATE TEMPORARY TABLE temptable_1 (tt1 int);
INSERT INTO temptable_1 SELECT * FROM t1;
SELECT * FROM temptable_1;

--error ER_LOCK_WAIT_TIMEOUT,ER_FEATURE_UNSUPPORTED
CREATE RESOURCE GROUP rg1 TYPE=USER;

--disable_testcase BUG

--error ER_LOCK_WAIT_TIMEOUT
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a WITH 5 BUCKETS;

--error ER_LOCK_WAIT_TIMEOUT
ANALYZE TABLE t1 DROP HISTOGRAM ON a;

--enable_testcase

--connection default
UNLOCK INSTANCE;

--connection con1
CREATE DATABASE testdb;
CREATE TABLESPACE testtablespace ADD DATAFILE 'ts.ibd' ENGINE=InnoDB;
CREATE TABLE testtable_1 (c1 int, c2 varchar(10)) TABLESPACE testtablespace;

CREATE TABLE testtable_3 (c1 int, c2 varchar(10)) PARTITION BY RANGE (c1)(
   PARTITION p0 VALUES LESS THAN (10),
   PARTITION p2 VALUES LESS THAN (100),
   PARTITION p3 VALUES LESS THAN (1000));
INSERT testtable_3 VALUES (1,'a'),(11,'b'),(101,'c');
ALTER TABLE testtable_3 ADD PARTITION (PARTITION p4 VALUES LESS THAN (5000));

CREATE VIEW testview_1 AS SELECT c2 FROM testtable_1;
CREATE INDEX testindex_1 ON testtable_1(c1);
DELIMITER;
--#
-- source: t/lock_backup_ddl.test:80
CREATE PROCEDURE testproc_1()
BEGIN
SELECT * FROM testtable_1;
END//
DELIMITER ;//
CREATE EVENT testevent_1 ON SCHEDULE EVERY 10 SECOND DO SELECT 1;
CREATE TRIGGER testtrigger_1 BEFORE INSERT ON testtable_1 FOR EACH ROW SET @a:=1;
CREATE SERVER s FOREIGN DATA WRAPPER mysql OPTIONS (DATABASE 'test');

--connection default
LOCK INSTANCE FOR BACKUP;
LOCK INSTANCE FOR BACKUP;

--connection con1
INSERT INTO testtable_1 VALUES(1,'aaa'),(2,'bbbbbb'),(3,'cccccccc');
INSERT INTO testtable_1 VALUES(4,'ddd'),(5,'eeeee'),(3,'fffffff');
UPDATE testtable_1 SET c1=11, c2='yyy' WHERE c1=1;
DELETE FROM testtable_1 WHERE c2 LIKE "aa";
call testproc_1;
INSERT testtable_3 VALUES (4999,'aa');
--error ER_LOCK_WAIT_TIMEOUT
ALTER DATABASE testdb CHARACTER SET 'latin1';
--error ER_LOCK_WAIT_TIMEOUT
ALTER TABLE testtable_1 ADD INDEX i2(c2);
--error ER_LOCK_WAIT_TIMEOUT
ALTER VIEW testview_1 AS SELECT c1 FROM testtable_1;
--error ER_LOCK_WAIT_TIMEOUT
ALTER PROCEDURE testproc_1 COMMENT 'procedure';
--error ER_LOCK_WAIT_TIMEOUT
ALTER EVENT testevent_1 ON SCHEDULE EVERY 100 SECOND DO SELECT 1;
--error ER_LOCK_WAIT_TIMEOUT
ALTER SERVER s OPTIONS (USER 'sally');
--error ER_LOCK_WAIT_TIMEOUT
ALTER TABLE testtable_1 ALGORITHM=INPLACE, ADD COLUMN c3 VARCHAR(255);
--error ER_LOCK_WAIT_TIMEOUT
ALTER TABLE testtable_3 ADD PARTITION (PARTITION p5 VALUES LESS THAN (10000));

--connection default
UNLOCK INSTANCE;
UNLOCK INSTANCE;

--connection con1
ALTER DATABASE testdb CHARACTER SET 'latin1';
ALTER TABLE testtable_1 ADD INDEX i2(c2);
ALTER VIEW testview_1 AS SELECT c1 FROM testtable_1;
ALTER PROCEDURE testproc_1 COMMENT 'procedure';
ALTER EVENT testevent_1 ON SCHEDULE EVERY 100 SECOND DO SELECT 1;
ALTER SERVER s OPTIONS (USER 'sally');
ALTER TABLE testtable_1 ALGORITHM=INPLACE, ADD COLUMN c3 VARCHAR(255);
ALTER TABLE testtable_3 ADD PARTITION (PARTITION p5 VALUES LESS THAN (10000));
INSERT testtable_3 VALUES (9999,'aa');

--connection default

--connection con1
DROP DATABASE testdb;
DROP TABLE testtable_1;
DROP TABLE testtable_3;
DROP VIEW testview_1;
DROP TABLESPACE testtablespace;
DROP PROCEDURE testproc_1;
DROP EVENT testevent_1;
DROP SERVER s;

--connection default
--disconnect con1

LOCK INSTANCE FOR BACKUP;

--echo 
--source include/restart_mysqld.inc

CREATE TABLE t2 (c1 int);

DROP USER 'testuser1'@'localhost';
DROP TABLE t1, t2;
--#
-- source: t/lock_backup_ddl_myisam.test:24
CREATE TABLE testtable_2 (c1 int, c2 varchar(10)) ENGINE=MyISAM;
--#
-- source: t/lock_backup_ddl_myisam.test:38
INSERT INTO testtable_2 VALUES(4,'ddd'),(5,'eeeee'),(3,'fffffff');
--#
-- source: t/lock_backup_ddl_myisam.test:48
DROP TABLE testtable_2;
--#
-- source: t/lock_backup_sessions.test:21
CREATE TABLE testtable_11 (c1 int, c2 varchar(10));
--#
-- source: t/lock_backup_sessions.test:22
CREATE TEMPORARY TABLE temptable_11 (tt1 int);
--#
-- source: t/lock_backup_sessions.test:28
CREATE TABLE testtable_21 (c1 int, c2 varchar(10));
--#
-- source: t/lock_backup_sessions.test:29
CREATE TEMPORARY TABLE temptable_21 (tt1 int);
--#
-- source: t/lock_backup_sessions.test:35
CREATE TABLE testtable_31 (c1 int, c2 varchar(10));
--#
-- source: t/lock_backup_sessions.test:36
CREATE TEMPORARY TABLE temptable_31 (tt1 int);
--#
-- source: t/lock_backup_sessions.test:43
CREATE TABLE testtable_12 (c1 int, c2 varchar(10));
--#
-- source: t/lock_backup_sessions.test:74
DROP TABLE IF EXISTS testtable_11;
--#
-- source: t/lock_backup_sessions.test:76
DROP TABLE IF EXISTS testtable_12;
--#
-- source: t/lock_backup_sessions.test:80
DROP TABLE IF EXISTS testtable_21;
--#
-- source: t/lock_backup_sessions.test:84
DROP TABLE IF EXISTS testtable_31;
--#
-- source: t/lock_multi.test:39
update low_priority t1 set n = 4;
--#
-- source: t/lock_multi.test:43
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "update low_priority t1 set n = 4";
--#
-- source: t/lock_multi.test:48
select n from t1;
--#
-- source: t/lock_multi.test:52
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "select n from t1";
--#
-- source: t/lock_multi.test:56
select release_lock("mysqltest_lock");
--#
-- source: t/lock_multi.test:116
UPDATE t1 SET col1 = 4;
--#
-- source: t/lock_multi.test:120
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for table level lock" AND
        INFO = "UPDATE t1 SET col1 = 4";
--#
-- source: t/lock_multi.test:124
SELECT HIGH_PRIORITY col1 FROM t1;
--#
-- source: t/lock_multi.test:126
SELECT release_lock("mysqltest_lock");
--#
-- source: t/lock_multi.test:145
create table t2 (c int, d int);
--#
-- source: t/lock_multi.test:146
insert into t1 values(1,1);
--#
-- source: t/lock_multi.test:147
insert into t1 values(2,2);
--#
-- source: t/lock_multi.test:148
insert into t2 values(1,2);
--#
-- source: t/lock_multi.test:160
update t1,t2 set c=a where b=d;
--#
-- source: t/lock_multi.test:162
select c from t2;
--#
-- source: t/lock_multi.test:190
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "update t1,t2 set c=a where b=d";
--#
-- source: t/lock_multi.test:218
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "update t1,t2 set c=a where b=d";
--#
-- source: t/lock_multi.test:278
insert t1 select * from t2;
--#
-- source: t/lock_multi.test:281
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "insert t1 select * from t2";
--#
-- source: t/lock_multi.test:349
SELECT user.Select_priv FROM user, db WHERE user.user = db.user LIMIT 1;
--#
-- source: t/lock_multi.test:354
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND info =
  "SELECT user.Select_priv FROM user, db WHERE user.user = db.user LIMIT 1";
--#
-- source: t/lock_multi.test:386
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "FLUSH TABLES WITH READ LOCK";
--#
-- source: t/lock_multi.test:458
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock"
  and info = "DROP DATABASE mysqltest_1";
--#
-- source: t/lock_multi.test:483
create table t1 (f1 int(12) unsigned not null auto_increment, primary key(f1)) engine=innodb;
--#
-- source: t/lock_multi.test:492
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 auto_increment=0";
--#
-- source: t/lock_multi.test:501
select count(*) = 2 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 auto_increment=0";
--#
-- source: t/lock_multi.test:535
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "flush tables with read lock";
--#
-- source: t/lock_multi.test:545
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "select * from t2 for update";
--#
-- source: t/lock_multi.test:595
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "update t2 set a = 1";
--#
-- source: t/lock_multi.test:623
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for global read lock" and
        info = "lock tables t2 write";
--#
-- source: t/lock_multi.test:665
update t1 set i= 10;
--#
-- source: t/lock_multi.test:668
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "update t1 set i= 10";
--#
-- source: t/lock_multi.test:676
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "select * from t1";
--#
-- source: t/lock_multi_bug38499.test:16
CREATE TABLE t1( a INT, b INT );
--#
-- source: t/lock_multi_bug38499.test:17
INSERT INTO t1 VALUES (1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: t/lock_multi_bug38499.test:33
ALTER TABLE t1 DROP COLUMN c;
--#
-- source: t/lock_multi_bug38499.test:73
ALTER TABLE t1 ADD COLUMN a int(11) unsigned default NULL;
--#
-- source: t/lock_multi_bug38499.test:74
UPDATE t1 SET a=b;
--#
-- source: t/lock_multi_bug38499.test:81
ALTER TABLE t1 DROP COLUMN a;
--#
-- source: t/lock_multi_bug38499.test:99
ALTER TABLE t1 ADD COLUMN a INT;
--#
-- source: t/lock_multi_bug38691.test:22
CREATE TABLE t1 (
  a int(11) unsigned default NULL,
  b varchar(255) default NULL,
  UNIQUE KEY a (a),
  KEY b (b)
);
--#
-- source: t/lock_multi_bug38691.test:29
INSERT INTO t1 VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: t/lock_multi_bug38691.test:31
CREATE TABLE t3 SELECT * FROM t1;
--#
-- source: t/lock_multi_bug38691.test:91
UPDATE t2 SET a=b;
--#
-- source: t/lock_myisam.test:12
CREATE TABLE t1 (  `id` int(11) NOT NULL default '0', `id2` int(11) NOT NULL default '0', `id3` int(11) NOT NULL default '0', `dummy1` char(30) default NULL, PRIMARY KEY  (`id`,`id2`), KEY `index_id3` (`id3`)) ENGINE=MyISAM;
--#
-- source: t/lock_myisam.test:13
insert into t1 (id,id2) values (1,1),(1,2),(1,3);
--#
-- source: t/lock_myisam.test:15
select dummy1,count(distinct id) from t1 group by dummy1;
--#
-- source: t/lock_myisam.test:16
update t1 set id=-1 where id=1;
--#
-- source: t/lock_myisam.test:19
update t1 set id=1 where id=1;
--#
-- source: t/lock_myisam.test:21
create table t2 SELECT * from t1;
--#
-- source: t/lock_myisam.test:22
create temporary table t2 SELECT * from t1;
--#
-- source: t/lock_myisam.test:27
insert into t2 SELECT * from t1;
--#
-- source: t/lock_myisam.test:28
update t1 set id=1 where id=-1;
--#
-- source: t/lock_myisam.test:35
CREATE TABLE t1 (
  index1 smallint(6) default NULL,
  nr smallint(6) default NULL,
  KEY index1(index1)
) ENGINE=MyISAM;
--#
-- source: t/lock_myisam.test:41
CREATE TABLE t2 (
  nr smallint(6) default NULL,
  name varchar(20) default NULL
) ENGINE=MyISAM;
--#
-- source: t/lock_myisam.test:46
INSERT INTO t2 VALUES (1,'item1');
--#
-- source: t/lock_myisam.test:47
INSERT INTO t2 VALUES (2,'item2');
--#
-- source: t/lock_myisam.test:51
insert into t1 select 1,nr from t2 where name='item1';
--#
-- source: t/lock_myisam.test:52
insert into t1 select 2,nr from t2 where name='item2';
--#
-- source: t/lock_myisam.test:60
insert into t1 select index1,nr from t1;
--#
-- source: t/lock_myisam.test:63
insert into t1 select index1,nr from t1 as t1_alias;
--#
-- source: t/lock_myisam.test:73
create table t1 (a int) engine=myisam;
--#
-- source: t/lock_myisam.test:74
create table t2 (a int) engine=myisam;
--#
-- source: t/lock_myisam.test:90
CREATE TABLE t1(a INT) ENGINE = MYISAM;
--#
-- source: t/lock_myisam.test:99
DROP TABLE m1, t1;
--#
-- source: t/lock_sync.test:43
select @@global.concurrent_insert;
--#
-- source: t/lock_sync.test:74
create table t1 (i int primary key);
--#
-- source: t/lock_sync.test:76
create table t2 (j int primary key);
--#
-- source: t/lock_sync.test:78
create table t3 (k int primary key);
--#
-- source: t/lock_sync.test:80
create table t4 (l int primary key);
--#
-- source: t/lock_sync.test:82
create table t5 (l int primary key);
--#
-- source: t/lock_tables_lost_commit.test:13
CREATE TABLE t1(a INT) ENGINE=innodb;
--#
-- source: t/locking_clause.test:17
CREATE TABLE t ( of INT );
--#
-- source: t/locking_clause.test:18
CREATE TABLE t0 ( skip INT, locked INT, nowait INT );
--#
-- source: t/locking_clause.test:24
CREATE PROCEDURE p() BEGIN of: LOOP LEAVE of; END LOOP of; END|
CREATE PROCEDURE p1() BEGIN skip: LOOP LEAVE skip; END LOOP skip; END|
CREATE PROCEDURE p2() BEGIN locked: LOOP LEAVE locked; END LOOP locked; END|
CREATE PROCEDURE p3() BEGIN nowait: LOOP LEAVE nowait; END LOOP nowait; END|

delimiter ;|

DROP PROCEDURE p1;
DROP PROCEDURE p2;
DROP PROCEDURE p3;

--echo 
--echo 
--echo 

--echo 
--echo 
--echo 
SELECT * FROM t1 FOR UPDATE;
SELECT * FROM t1 FOR UPDATE NOWAIT;
SELECT * FROM t1 FOR UPDATE SKIP LOCKED;

--echo 
--echo 
--echo 
SELECT * FROM t1 FOR SHARE;
SELECT * FROM t1 FOR SHARE NOWAIT;
SELECT * FROM t1 FOR SHARE SKIP LOCKED;

--echo 
--echo 
--echo 
SELECT * FROM t1 FOR SHARE OF t1;
SELECT * FROM t1 FOR SHARE OF t1 NOWAIT;
SELECT * FROM t1 FOR SHARE OF t1 SKIP LOCKED;

SELECT * FROM t1 FOR UPDATE OF t1;
SELECT * FROM t1 FOR UPDATE OF t1 NOWAIT;
SELECT * FROM t1 FOR UPDATE OF t1 SKIP LOCKED;

--echo 
--echo 
--echo 
SELECT * FROM t1, t2 FOR SHARE OF t1, t2;
SELECT * FROM t1, t2 FOR SHARE OF t1, t2 NOWAIT;
SELECT * FROM t1, t2 FOR SHARE OF t1, t2 SKIP LOCKED;

SELECT * FROM t1, t2 FOR UPDATE OF t1, t2;
SELECT * FROM t1, t2 FOR UPDATE OF t1, t2 NOWAIT;
SELECT * FROM t1, t2 FOR UPDATE OF t1, t2 SKIP LOCKED;

--echo 
--echo 
--echo 
SELECT * FROM t1 JOIN t2 FOR UPDATE;
SELECT * FROM t1 JOIN t2 FOR SHARE;
SELECT * FROM t1 STRAIGHT_JOIN t2 FOR UPDATE;
SELECT * FROM t1 STRAIGHT_JOIN t2 AS t12 FOR UPDATE OF t12;
SELECT * FROM t1 STRAIGHT_JOIN t2 FOR SHARE;
SELECT * FROM t1 STRAIGHT_JOIN t2 FOR SHARE OF t1;
SELECT * FROM t1 STRAIGHT_JOIN t2 FOR SHARE OF t1 FOR UPDATE OF t2;
SELECT * FROM t1 STRAIGHT_JOIN t2 AS t12 FOR UPDATE OF t12, t1 ;
SELECT * FROM t1 JOIN t2 FOR SHARE OF t1 FOR UPDATE OF t2;
SELECT * FROM t1 NATURAL JOIN t2 FOR SHARE OF t1 FOR UPDATE OF t2;
SELECT * FROM t1, t2 FOR SHARE OF t1 FOR UPDATE OF t2;
SELECT * FROM t1, t2 FOR SHARE OF t1 FOR SHARE OF t2;
SELECT * FROM t1 FOR SHARE OF t1 NOWAIT;
SELECT * FROM t1 FOR SHARE OF t1 SKIP LOCKED;
SELECT * FROM t1, t2 FOR SHARE OF t1 NOWAIT FOR SHARE OF t2 NOWAIT;

--echo 
--echo 
--echo 
SELECT 1 FROM ( SELECT 1 ) AS t2 FOR UPDATE;
SELECT 1 FROM v1 FOR UPDATE;

--echo 
--echo 
--echo 

--error ER_PARSE_ERROR
SELECT * FROM t1 FOR SHARE WAIT WAIT;
--error ER_PARSE_ERROR
SELECT * FROM t1 FOR SHARE WAIT NOWAIT;
--error ER_PARSE_ERROR
SELECT * FROM t1 FOR SHARE WAIT SKIP LOCKED;
--error ER_PARSE_ERROR
SELECT 1 FOR UPDATE UNION SELECT 2;
--error ER_PARSE_ERROR
SELECT 1 LOCK IN SHARE MODE UNION SELECT 2;
--error ER_PARSE_ERROR
SELECT 1 FOR SHARE UNION SELECT 2;
--error ER_PARSE_ERROR
SELECT * FROM t1 LEFT JOIN t2 FOR UPDATE;
--error ER_PARSE_ERROR
SELECT * FROM t1 LEFT JOIN t2 FOR SHARE;
--error ER_PARSE_ERROR
SELECT * FROM t1 LEFT JOIN t2 FOR SHARE OF t1 FOR UPDATE OF t2;
--error ER_PARSE_ERROR
SELECT * FROM t1 RIGHT JOIN t2 FOR SHARE OF t1 FOR UPDATE OF t2;

--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/locking_clause.test:131
CREATE PROCEDURE p1()
BEGIN
  DECLARE c CURSOR FOR SELECT a FROM t1 FOR UPDATE;
END|

CREATE PROCEDURE p2()
BEGIN
  DECLARE c CURSOR FOR SELECT a FROM t1 LOCK IN SHARE MODE;
END|

delimiter ;|

DROP PROCEDURE p1;
DROP PROCEDURE p2;

SELECT MIN(a) FROM t1 FOR UPDATE;
SELECT MAX(a) FROM t1 FOR UPDATE;
SELECT SUM(a) FROM t1 FOR UPDATE;
SELECT DISTINCT * FROM t1 FOR UPDATE;
SELECT MIN(b) FROM t1 GROUP BY a FOR UPDATE;

SELECT MIN(a) FROM t1 LOCK IN SHARE MODE;
SELECT MAX(a) FROM t1 LOCK IN SHARE MODE;
SELECT SUM(a) FROM t1 LOCK IN SHARE MODE;
SELECT DISTINCT * FROM t1 LOCK IN SHARE MODE;
SELECT MIN(b) FROM t1 GROUP BY a LOCK IN SHARE MODE;

SELECT 1 UNION SELECT 2 FOR UPDATE;
SELECT 1 UNION SELECT 2 LOCK IN SHARE MODE;


--echo 
--echo 
--echo 

--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 FOR SHARE OF t2;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 t1a FOR SHARE OF t1;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 t1a, t2 t2a FOR SHARE OF t1a, t2;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 STRAIGHT JOIN t2 FOR SHARE OF t1;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 STRAIGHT JOIN t2 FOR SHARE OF t1 FOR UPDATE OF t2;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 STRAIGHT JOIN t2 AS t12 FOR UPDATE OF t12, t1 ;

--error ER_BAD_DB_ERROR
SELECT * FROM no_such_database.t1 FOR SHARE OF no_such_database.t1;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM no_such_database.t1 t1a FOR SHARE OF no_such_database.t1;
--error ER_BAD_DB_ERROR
SELECT * FROM no_such_database.t1 t1a FOR SHARE OF t1a;
--error ER_BAD_DB_ERROR
SELECT * FROM no_such_database.t1 FOR SHARE OF t1;
--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 FOR SHARE OF no_such_database.t1;

CREATE DATABASE db1;
CREATE TABLE db1.t1 ( a INT, b INT );
INSERT INTO t1 VALUES (10, 10);

--error ER_UNRESOLVED_TABLE_LOCK
SELECT * FROM t1 FOR SHARE OF db1.t1;

--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1 FOR UPDATE OF t1 FOR SHARE OF t1;

--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR UPDATE OF t2 FOR SHARE OF t1 FOR UPDATE OF t2;

--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR UPDATE FOR SHARE OF t1;
--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR UPDATE FOR SHARE OF t2;
--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR SHARE FOR UPDATE OF t1;
--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR SHARE FOR UPDATE OF t2;
--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR UPDATE OF t1 FOR SHARE;
--error ER_DUPLICATE_TABLE_LOCK
SELECT * FROM t1, t2 FOR UPDATE OF t2 FOR SHARE;

SELECT MIN(a) FROM t1 FOR UPDATE SKIP LOCKED;
SELECT MAX(a) FROM t1 FOR UPDATE SKIP LOCKED;
SELECT SUM(a) FROM t1 FOR UPDATE SKIP LOCKED;

SELECT MIN(a) FROM t1 FOR UPDATE NOWAIT;
SELECT MAX(a) FROM t1 FOR UPDATE NOWAIT;
SELECT SUM(a) FROM t1 FOR UPDATE NOWAIT;

SELECT DISTINCT * FROM t1 FOR UPDATE SKIP LOCKED;
SELECT DISTINCT * FROM t1 FOR UPDATE NOWAIT;

SELECT MIN(b) FROM t1 GROUP BY a FOR UPDATE OF t1;
SELECT MIN(b) FROM t1 GROUP BY a FOR UPDATE SKIP LOCKED;
SELECT MIN(b) FROM t1 GROUP BY a FOR SHARE;

--echo 
--echo 
--echo 

DROP DATABASE db1;
DROP VIEW v1;
DROP TABLE t1, t2;

--echo 
--echo 
--echo 
CREATE USER test@localhost;
GRANT CREATE, SELECT, UPDATE on *.* to test@localhost;

CREATE USER test2@localhost;
GRANT CREATE, SELECT, UPDATE on *.* to test2@localhost;

CREATE TABLE t1 ( a INT ) ENGINE=InnoDB;
INSERT INTO t1 VALUES ( 1 );

connect (con1, localhost, test, , test);

BEGIN;
SELECT * FROM t1 WHERE a = 2 FOR UPDATE ;

connect (con2,localhost,test2,,test);
BEGIN;

--error ER_LOCK_NOWAIT
SELECT * FROM t1 FOR UPDATE NOWAIT;

COMMIT;

connection default;
disconnect con1;
disconnect con2;

--source include/wait_until_count_sessions.inc

DROP TABLE t1;
DROP USER test@localhost;
DROP USER test2@localhost;

--echo 
--echo 
--echo 

CREATE USER user_1@localhost;
GRANT CREATE, SELECT, UPDATE on *.* to user_1@localhost;

CREATE USER user_2@localhost;
GRANT CREATE, SELECT, UPDATE on *.* to user_2@localhost;

CREATE TABLE t1 (a INT);
INSERT INTO t1 VALUES (1);

connect (con1, localhost, user_1, , test);

BEGIN;
(SELECT * FROM t1 FOR UPDATE) LIMIT 1;

connect (con2,localhost,user_2,,test);
BEGIN;

--error ER_LOCK_NOWAIT
SELECT * FROM t1 FOR UPDATE NOWAIT;

COMMIT;

connection default;
disconnect con1;
disconnect con2;

--source include/wait_until_count_sessions.inc

DROP TABLE t1;
DROP USER user_1@localhost;
DROP USER user_2@localhost;

--echo 
--echo 
--echo 
--echo 

SELECT 1 FROM DUAL LIMIT 1 INTO @var FOR UPDATE;
SELECT 1 FROM DUAL LIMIT 1 FOR UPDATE INTO @var;


--error ER_PARSE_ERROR
SELECT 1 FROM DUAL LIMIT 1 INTO @var FOR UPDATE INTO @var;

SELECT 1 UNION SELECT 1 FOR UPDATE INTO @var;
SELECT 1 UNION SELECT 1 INTO @var FOR UPDATE;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE tt (id INT PRIMARY KEY, age INT);
INSERT INTO tt VALUES (1,1),(2,2);

BEGIN;
SELECT * FROM tt WHERE id = 2 FOR UPDATE;

connect (con1, localhost, root);
connection con1;

--error ER_LOCK_NOWAIT
SELECT * FROM tt WHERE id = 2 FOR UPDATE NOWAIT;
--error ER_LOCK_NOWAIT
SELECT * FROM tt WHERE id = 2 FOR UPDATE NOWAIT;
--error ER_LOCK_NOWAIT
SELECT * FROM tt WHERE id = 2 FOR UPDATE NOWAIT;

--echo 
connection default;
disconnect con1;
--source include/wait_until_count_sessions.inc

DROP TABLE tt;
--#
-- source: t/locking_clause_myisam.test:9
CREATE TABLE t1 ( a INT ) ENGINE = MyISAM;
--#
-- source: t/locking_clause_privileges.test:11
CREATE ROLE of;
--#
-- source: t/locking_clause_privileges.test:19
CREATE TABLE db1.t1( a INT );
--#
-- source: t/locking_clause_privileges.test:20
CREATE TABLE db1.t2( a INT );
--#
-- source: t/locking_clause_privileges.test:87
INSERT INTO db1.t1 VALUES ( 1 );
--#
-- source: t/locking_clause_privileges.test:95
SELECT * FROM t1 WHERE a = 1 FOR UPDATE;
--#
-- source: t/locking_part.test:20
CREATE TABLE t1 (
a char(2) NOT NULL,
b char(2) NOT NULL,
c int(10) unsigned NOT NULL,
d varchar(255) DEFAULT NULL,
e varchar(1000) DEFAULT NULL,
PRIMARY KEY (a, b, c),
KEY (a),
KEY (a, b)
) charset latin1 PARTITION BY KEY (a) PARTITIONS 20;
--#
-- source: t/locking_part.test:31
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
('11', '04', 343, '14', '11_04_343')
;
--#
-- source: t/locking_part.test:54
INSERT INTO t2 VALUES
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
-- source: t/locking_part.test:76
SELECT d,a,b,c FROM t1 partition (p0);
--#
-- source: t/locking_part.test:77
SELECT d,a,b,c FROM t1 partition (p1);
--#
-- source: t/locking_part.test:78
SELECT d,a,b,c FROM t1 partition (p2);
--#
-- source: t/locking_part.test:79
SELECT d,a,b,c FROM t1 partition (p3);
--#
-- source: t/locking_part.test:80
SELECT d,a,b,c FROM t1 partition (p4);
--#
-- source: t/locking_part.test:81
SELECT d,a,b,c FROM t1 partition (p5);
--#
-- source: t/locking_part.test:82
SELECT d,a,b,c FROM t1 partition (p6);
--#
-- source: t/locking_part.test:83
SELECT d,a,b,c FROM t1 partition (p7);
--#
-- source: t/locking_part.test:84
SELECT d,a,b,c FROM t1 partition (p8);
--#
-- source: t/locking_part.test:85
SELECT d,a,b,c FROM t1 partition (p9);
--#
-- source: t/locking_part.test:86
SELECT d,a,b,c FROM t1 partition (p10);
--#
-- source: t/locking_part.test:87
SELECT d,a,b,c FROM t1 partition (p11);
--#
-- source: t/locking_part.test:88
SELECT d,a,b,c FROM t1 partition (p12);
--#
-- source: t/locking_part.test:89
SELECT d,a,b,c FROM t1 partition (p13);
--#
-- source: t/locking_part.test:90
SELECT d,a,b,c FROM t1 partition (p14);
--#
-- source: t/locking_part.test:91
SELECT d,a,b,c FROM t1 partition (p15);
--#
-- source: t/locking_part.test:92
SELECT d,a,b,c FROM t1 partition (p16);
--#
-- source: t/locking_part.test:93
SELECT d,a,b,c FROM t1 partition (p17);
--#
-- source: t/locking_part.test:94
SELECT d,a,b,c FROM t1 partition (p18);
--#
-- source: t/locking_part.test:95
SELECT d,a,b,c FROM t1 partition (p19);
--#
-- source: t/locking_part.test:97
SELECT * FROM t1 WHERE a='01' FOR UPDATE ;
--#
-- source: t/locking_part.test:98
SELECT * FROM t3 FORCE INDEX(a) WHERE a='01' FOR UPDATE ;
--#
-- source: t/locking_part.test:107
SELECT * FROM t1 FOR SHARE;
--#
-- source: t/locking_part.test:109
SELECT * FROM t1 FOR SHARE NOWAIT;
--#
-- source: t/locking_part.test:110
SELECT * FROM t1 ORDER BY d FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_part.test:111
SELECT a,count(b) FROM t1 GROUP BY a ORDER BY a FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_part.test:112
SELECT d,a,b,c FROM t1 partition (p1,p9,p11,p17) ORDER BY d 
   FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_part.test:114
SELECT d,a,b,c FROM t1 ORDER BY d FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_part.test:116
SELECT d,a,b,c FROM t3 ORDER BY d FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_part.test:117
explain SELECT d,a,b,c FROM t3 ORDER BY d 
   FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_part.test:126
SELECT * FROM t1 ORDER BY a FOR UPDATE SKIP LOCKED;
--#
-- source: t/locking_part.test:127
SELECT a,count(b) FROM t1 GROUP BY a ORDER BY a FOR UPDATE SKIP LOCKED;
--#
-- source: t/locking_part.test:128
SELECT d,a,b,c FROM t1 partition (p1,p9,p11,p17) ORDER BY d 
   FOR UPDATE SKIP LOCKED;
--#
-- source: t/locking_part.test:130
SELECT d,a,b,c FROM t1 ORDER BY d FOR UPDATE SKIP LOCKED;
--#
-- source: t/locking_part.test:131
SELECT d,a,b,c FROM t3 ORDER BY d FOR UPDATE SKIP LOCKED;
--#
-- source: t/locking_part.test:136
SELECT * FROM t1, t2 FOR SHARE OF t1 FOR UPDATE OF t2;
--#
-- source: t/locking_part.test:138
SELECT * FROM t1, t2 FOR SHARE OF t1 FOR SHARE OF t2;
--#
-- source: t/locking_part.test:140
SELECT * FROM t1 FOR SHARE OF t1 NOWAIT;
--#
-- source: t/locking_part.test:141
SELECT * FROM t1 FOR SHARE OF t1 SKIP LOCKED;
--#
-- source: t/locking_part.test:143
SELECT * FROM t1, t2 FOR SHARE OF t1 NOWAIT FOR SHARE OF t2 NOWAIT;
--#
-- source: t/locking_part.test:151
SELECT * FROM t1 WHERE a='01' FOR SHARE ;
--#
-- source: t/locking_part.test:152
SELECT * FROM t3 FORCE INDEX(a) WHERE a='01' FOR SHARE ;
--#
-- source: t/locking_readonly_db.test:15
CREATE TABLE t1 ( a INT, b INT) ENGINE=InnoDB;
--#
-- source: t/locking_readonly_db.test:18
INSERT INTO t1 VALUES (3, 3);
--#
-- source: t/locking_readonly_db.test:22
CREATE TABLE t2 ( a INT) ENGINE=InnoDB;
--#
-- source: t/locking_readonly_db.test:24
INSERT INTO t2 VALUES (20);
--#
-- source: t/locking_readonly_db.test:25
INSERT INTO t2 VALUES (30);
--#
-- source: t/locking_readonly_db.test:33
SELECT * FROM t1 WHERE a=2 FOR UPDATE ;
--#
-- source: t/locking_readonly_db.test:53
SELECT * FROM t1 FOR SHARE SKIP LOCKED;
--#
-- source: t/locking_readonly_db.test:116
SELECT * FROM t1 WHERE a=2 FOR SHARE ;
--#
-- source: t/locking_readonly_db.test:163
SELECT * FROM t1, t2 FOR UPDATE OF t1 FOR SHARE OF t2;
--#
-- source: t/locking_service.test:60
SELECT service_get_read_locks();
--#
-- source: t/locking_service.test:63
SELECT service_get_read_locks('negative');
--#
-- source: t/locking_service.test:66
SELECT service_get_read_locks('negative', 'lock1');
--#
-- source: t/locking_service.test:70
SELECT service_get_read_locks(         1, 'lock1', 'lock2', 0);
--#
-- source: t/locking_service.test:73
SELECT service_get_read_locks(        '', 'lock1', 'lock2', 0);
--#
-- source: t/locking_service.test:76
SELECT service_get_read_locks('negative',       1, 'lock2', 0);
--#
-- source: t/locking_service.test:86
SELECT service_get_write_locks();
--#
-- source: t/locking_service.test:89
SELECT service_get_write_locks('negative');
--#
-- source: t/locking_service.test:92
SELECT service_get_write_locks('negative', 'lock1');
--#
-- source: t/locking_service.test:96
SELECT service_get_write_locks(         1, 'lock1', 'lock2', 0);
--#
-- source: t/locking_service.test:99
SELECT service_get_write_locks(        '', 'lock1', 'lock2', 0);
--#
-- source: t/locking_service.test:102
SELECT service_get_write_locks('negative',       1, 'lock2', 0);
--#
-- source: t/locking_service.test:105
SELECT service_get_write_locks('negative',      '', 'lock2', 0);
--#
-- source: t/locking_service.test:108
SELECT service_get_write_locks('negative', 'lock1',       1, 0);
--#
-- source: t/locking_service.test:111
SELECT service_get_write_locks('negative', 'lock1',      '', 0);
--#
-- source: t/locking_service.test:114
SELECT service_get_write_locks('negative', 'lock1', 'lock2', 'hello');
--#
-- source: t/locking_service.test:122
SELECT service_release_locks();
--#
-- source: t/locking_service.test:125
SELECT service_release_locks('negative', 'hello');
--#
-- source: t/locking_service.test:129
SELECT service_release_locks(         1);
--#
-- source: t/locking_service.test:132
SELECT service_release_locks(        '');
--#
-- source: t/locking_service.test:139
UPDATE performance_schema.setup_instruments SET enabled = 'NO', timed = 'YES';
--#
-- source: t/locking_service.test:144
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/locking_service.test:147
SELECT COUNT(*) = 0 AS expect_1 FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:150
SELECT service_get_read_locks('pfs_check', 'lock1', 'lock2', 0);
--#
-- source: t/locking_service.test:151
SELECT service_get_write_locks('pfs_check', 'lock3', 'lock4', 0);
--#
-- source: t/locking_service.test:154
SELECT OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, LOCK_TYPE, LOCK_DURATION,
       LOCK_STATUS
FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:159
SELECT service_release_locks('pfs_check');
--#
-- source: t/locking_service.test:166
SELECT service_get_write_locks("namespace1", "lock1", 60);
--#
-- source: t/locking_service.test:167
SELECT service_get_write_locks("namespace2", "lock1", "lock2", 60);
--#
-- source: t/locking_service.test:168
SELECT service_release_locks("namespace1");
--#
-- source: t/locking_service.test:169
SELECT service_release_locks("namespace2");
--#
-- source: t/locking_service.test:179
SELECT COUNT(*) = 0 AS expect_1 FROM performance_schema.events_waits_current
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:182
SELECT service_get_write_locks("namespace1", "lock1", "lock2", 60);
--#
-- source: t/locking_service.test:186
SELECT service_get_write_locks("namespace1", "lock1", 1);
--#
-- source: t/locking_service.test:188
SELECT service_get_write_locks("namespace1", "lock2", 1);
--#
-- source: t/locking_service.test:190
SELECT service_get_read_locks("namespace1", "lock1", 1);
--#
-- source: t/locking_service.test:192
SELECT service_get_write_locks("namespace1", "lock1", 0);
--#
-- source: t/locking_service.test:194
SELECT service_get_write_locks("namespace1", "lock2", 0);
--#
-- source: t/locking_service.test:196
SELECT service_get_read_locks("namespace1", "lock1", 0);
--#
-- source: t/locking_service.test:201
SELECT OBJECT_SCHEMA, OBJECT_NAME, OBJECT_TYPE, OPERATION
FROM performance_schema.events_waits_history_long
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:206
SELECT COUNT(*) = 1 AS expect_1 FROM performance_schema.events_waits_current
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:214
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for locking service lock";
--#
-- source: t/locking_service.test:218
SELECT COUNT(*) = 1 AS expect_1 FROM information_schema.processlist
WHERE state = 'Waiting for locking service lock';
--#
-- source: t/locking_service.test:221
SELECT OBJECT_SCHEMA, OBJECT_NAME, OBJECT_TYPE, OPERATION
FROM performance_schema.events_waits_current
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:231
SELECT COUNT(*) = 0 AS expect_1 FROM information_schema.processlist
WHERE state = 'Waiting for locking service lock';
--#
-- source: t/locking_service.test:242
SELECT service_get_write_locks('holder_name_space',
                               'first', 'middle', 'last', 1);
--#
-- source: t/locking_service.test:246
SELECT service_get_write_locks('holder_name_space',
                               'first', 'l2_1', 'l3_1', 0);
--#
-- source: t/locking_service.test:249
SELECT service_get_write_locks('holder_name_space',
                               'l1_2', 'middle', 'l3_2', 0);
--#
-- source: t/locking_service.test:252
SELECT service_get_write_locks('holder_name_space',
                               'l1_3', 'l2_3', 'last', 0);
--#
-- source: t/locking_service.test:257
SELECT object_schema, object_name, lock_type, lock_status
  FROM performance_schema.metadata_locks
  WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:265
SELECT service_release_locks("holder_name_space");
--#
-- source: t/locking_service.test:283
SELECT service_get_write_locks(RPAD('holder_name_space_', 64, 'a'),
                              'l1', 'l2', 'l3', 0) AS col1;
--#
-- source: t/locking_service.test:285
SELECT service_release_locks(RPAD('holder_name_space_', 64, 'a')) AS col1;
--#
-- source: t/locking_service.test:287
SELECT service_get_write_locks(RPAD('holder_name_space_', 65, 'a'),
                              'l1', 'l2', 'l3', 0) AS col1;
--#
-- source: t/locking_service.test:292
SELECT service_get_write_locks('holder_name_space',
       RPAD('l1_', 64, 'a'), RPAD('l2_', 64, 'a'), RPAD('l3_', 64, 'a'), 0) AS col1;
--#
-- source: t/locking_service.test:294
SELECT service_release_locks('holder_name_space') AS col1;
--#
-- source: t/locking_service.test:296
SELECT service_get_write_locks('holder_name_space',
                              RPAD('l1_', 65, 'a'), 'l2_1', 'l3_1', 0) AS col1;
--#
-- source: t/locking_service.test:299
SELECT service_get_write_locks('holder_name_space',
                              'l1_2', RPAD('l2_', 65, 'a'), 'l3_2', 0) AS col1;
--#
-- source: t/locking_service.test:302
SELECT service_get_write_locks('holder_name_space',
                              'l1_3', 'l2_3', RPAD('l3_', 65, 'a'), 0) AS col1;
--#
-- source: t/locking_service.test:309
SELECT service_get_write_locks('holder_name_space',
       'l1_1', 'l2_1', 'l3_1',
       'l1_2', 'l2_2', 'l3_2',
       'l1_3', 'l2_3', 'l3_3', 1) AS col1;
--#
-- source: t/locking_service.test:322
SELECT service_get_write_locks('holder_name_space', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:328
SELECT service_get_write_locks('holder_name_space ', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:329
SELECT service_release_locks('holder_name_space ') AS col1;
--#
-- source: t/locking_service.test:330
SELECT service_get_write_locks(' holder_name_space', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:331
SELECT service_release_locks(' holder_name_space') AS col1;
--#
-- source: t/locking_service.test:332
SELECT service_get_write_locks('holder_name_spac', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:333
SELECT service_release_locks('holder_name_spac') AS col1;
--#
-- source: t/locking_service.test:334
SELECT service_get_write_locks('older_name_space', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:335
SELECT service_release_locks('older_name_space') AS col1;
--#
-- source: t/locking_service.test:338
SELECT service_get_write_locks('holder_name_space', 'lock ', 0) AS col1;
--#
-- source: t/locking_service.test:340
SELECT service_get_write_locks('holder_name_space', ' lock', 0) AS col1;
--#
-- source: t/locking_service.test:342
SELECT service_get_write_locks('holder_name_space', 'loc', 0) AS col1;
--#
-- source: t/locking_service.test:344
SELECT service_get_write_locks('holder_name_space', 'ock', 0) AS col1;
--#
-- source: t/locking_service.test:365
SELECT service_release_locks('older_name_spac') AS col1;
--#
-- source: t/locking_service.test:382
SELECT COUNT(*) = 1 FROM information_schema.processlist
WHERE state = 'Waiting for locking service lock' AND id = ;
--#
-- source: t/locking_service.test:431
SELECT service_get_write_locks('holder_name_space', 'l1', 'l1', 0) AS col1;
--#
-- source: t/locking_service.test:434
SELECT COUNT(*) = 2 AS expect_1 FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:437
SELECT service_get_write_locks('holder_name_space', 'l2', 0) AS col1,
       service_get_write_locks('holder_name_space', 'l2', 0);
--#
-- source: t/locking_service.test:440
SELECT service_get_write_locks('holder_name_space', 'l3', 0) AS col1;
--#
-- source: t/locking_service.test:443
SELECT COUNT(*) = 6 AS expect_1 FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:455
SELECT service_get_write_locks('holder_name_space',
                              'first', 'middle', 'last', 0) AS col1;
--#
-- source: t/locking_service.test:459
SELECT service_get_write_locks('holder_name_space',
                              'first', 'l2_1', 'l3_1', 0) AS col1;
--#
-- source: t/locking_service.test:462
SELECT service_get_write_locks('holder_name_space',
                              'l1_2', 'middle', 'l3_2', 0) AS col1;
--#
-- source: t/locking_service.test:465
SELECT service_get_write_locks('holder_name_space',
                              'l1_3', 'l2_3', 'last', 0) AS col1;
--#
-- source: t/locking_service.test:472
SELECT service_get_write_locks('holder_name_space',
       'l1_1', 'l2_1', 'l3_1',
       'l1_2', 'l2_2', 'l3_2',
       'l1_3', 'l2_3', 'l3_3', 0) AS col1;
--#
-- source: t/locking_service.test:510
SELECT service_get_write_locks('holder_name_space', 'lock', 10) AS col1;
--#
-- source: t/locking_service.test:626
SELECT service_get_read_locks('holder_name_space', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:631
SELECT service_get_read_locks('holder_name_space', 'lock', 10) AS col1;
--#
-- source: t/locking_service.test:752
SELECT service_get_read_locks('holder_name_space', 'l1', 0) AS col1;
--#
-- source: t/locking_service.test:754
SELECT service_get_read_locks('holder_name_space', 'l1', 'l2', 0) AS col1;
--#
-- source: t/locking_service.test:758
SELECT service_get_write_locks('holder_name_space', 'l1', 10) AS col1;
--#
-- source: t/locking_service.test:780
CREATE TEMPORARY TABLE t1 AS SELECT 1 AS col1;
--#
-- source: t/locking_service.test:782
CREATE TEMPORARY TABLE t1
AS SELECT service_get_write_locks('holder_name_space', 'lock', 0) AS col1;
--#
-- source: t/locking_service.test:797
SELECT service_get_write_locks('holder_name_space', 'l2', 0) AS col1;
--#
-- source: t/locking_service.test:799
SELECT COUNT(*) = 1 AS expect_1 FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'LOCKING SERVICE';
--#
-- source: t/locking_service.test:803
SELECT service_get_write_locks('holder_name_space', 'l1', 0) AS col1,
       service_get_write_locks('holder_name_space', 'l2', 0);
--#
-- source: t/locking_service.test:818
CREATE TABLE t1 (col1 VARCHAR(10));
--#
-- source: t/locking_service.test:819
INSERT INTO t1 VALUES ('l1'), ('l2'), ('l3');
--#
-- source: t/locking_service.test:820
SELECT service_get_write_locks('holder_name_space', 'l2', 0);
--#
-- source: t/locking_service.test:824
CREATE TEMPORARY TABLE t2 ENGINE = InnoDB AS
SELECT service_get_write_locks('holder_name_space', col1, 0) AS col1 FROM t1
ORDER BY col1;
--#
-- source: t/locking_service.test:866
SELECT service_get_write_locks('holder_name_space', 'lock', 0);
--#
-- source: t/locking_service.test:870
SELECT service_release_locks('holder_name_space');
--#
-- source: t/locking_service.test:877
UPDATE performance_schema.setup_instruments SET enabled = 'YES';
--#
-- source: t/locking_with_out_key.test:65
explain SELECT * FROM t1, t2 FOR SHARE OF t1 SKIP LOCKED 
   FOR UPDATE OF t2 NOWAIT;
--#
-- source: t/locking_with_out_key.test:92
UPDATE t1 SET b=4 WHERE a=3;
--#
-- source: t/locking_with_out_key.test:93
UPDATE t1 SET b=5 WHERE a=1;
--#
-- source: t/locking_with_out_key.test:102
SELECT * FROM t1 ORDER BY a FOR SHARE SKIP LOCKED;
--#
-- source: t/log_backtrace.test:49
SELECT COUNT(*)
  FROM performance_schema.error_log
 WHERE JSON_EXTRACT(data,'$.err_symbol')="ER_STACK_BACKTRACE";
--#
-- source: t/log_backtrace.test:63
SELECT ">",logged,subsystem,JSON_EXTRACT(data,'$.time'),
       JSON_EXTRACT(data,'$.msg')
  FROM performance_schema.error_log
 WHERE JSON_EXTRACT(data,'$.err_symbol')="ER_STACK_BACKTRACE";
--#
-- source: t/log_backtrace_debug.test:46
SELECT "--- STACKTRACE TO FOLLOW ---";
--#
-- source: t/log_backtrace_debug.test:102
SELECT data
  FROM performance_schema.error_log
 WHERE data LIKE "%--- STACKTRACE TO FOLLOW ---%";
--#
-- source: t/log_backtrace_debug.test:110
SELECT COUNT(*)
  FROM performance_schema.error_log
 WHERE error_code=@err_code
   AND data LIKE "% UTC - mysqld got %";
--#
-- source: t/log_buffered-big.test:49
SELECT "[ PASS ] Server has restarted.";
--#
-- source: t/log_components.test:44
SELECT "*** SWITCHING ERROR LOG TO JSON ***";
--#
-- source: t/log_components.test:85
SELECT "logging as JSON";
--#
-- source: t/log_components.test:90
SELECT "*** SWITCHING ERROR LOG TO TRAD AND JSON ***";
--#
-- source: t/log_components.test:93
SELECT "logging as traditional MySQL error log and as JSON";
--#
-- source: t/log_components.test:100
SELECT "*** TRYING TO LOG THINGS FROM EXTERNAL SERVICE ***";
--#
-- source: t/log_components_config.test:47
SELECT "Let's do the double dutch!";
--#
-- source: t/log_components_config.test:52
SELECT "Jacob Toot-Toot";
--#
-- source: t/log_components_config.test:59
SELECT "I should NOT be visible in the error log!";
--#
-- source: t/log_components_config.test:62
SELECT "I SHOULD be visible in the error log!";
--#
-- source: t/log_components_config.test:68
SELECT "I should be visible with \"System\" label!";
--#
-- source: t/log_components_eventlog.test:47
SELECT @@syseventlog.tag;
--#
-- source: t/log_components_eventlog.test:49
SELECT "*** SWITCHING ERROR LOG TO SYSEVENTLOG ***";
--#
-- source: t/log_components_eventlog.test:53
SELECT @@global.syseventlog.tag;
--#
-- source: t/log_components_eventlog.test:60
SELECT "logging to syslog";
--#
-- source: t/log_components_filter.test:41
SELECT variable_value AS decompiled_filter_rules FROM performance_schema.global_status WHERE variable_name="dragnet.Status";
--#
-- source: t/log_components_filter.test:321
SELECT @@global.dragnet.log_error_filter_rules;
--#
-- source: t/log_components_filter.test:330
SELECT @@session.dragnet.log_error_filter_rules;
--#
-- source: t/log_components_filter.test:501
CREATE TABLE my_rules (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, rule VARCHAR(256));
--#
-- source: t/log_components_filter.test:502
INSERT INTO my_rules VALUES(NULL, 'IF EXISTS source_line THEN unset source_line.');
--#
-- source: t/log_components_filter.test:503
INSERT INTO my_rules VALUES(NULL, 'IF EXISTS thread THEN set thread:=0.'),
                           (NULL, 'IF EXISTS user THEN unset user.'),
                           (NULL, 'IF EXISTS host THEN unset host.'),
                           (NULL, 'IF EXISTS query_id THEN set query_id:=0.'),
                           (NULL, 'IF EXISTS time THEN set time:="1970-01-01T00:00:00.012345Z".'),
                           (NULL, 'IF EXISTS _pid THEN unset _pid.'),
                           (NULL, 'IF EXISTS _platform THEN unset platform.'),
                           (NULL, 'IF EXISTS _client_version THEN unset _client_version.'),
                           (NULL, 'IF EXISTS _os THEN unset _os.');
--#
-- source: t/log_components_filter.test:515
INSERT INTO my_rules VALUES(NULL, 'IF wl9651_val1 < 1 THEN set wl9651_result1:="IF" ELSE IF wl9651_val1 == 1 THEN set wl9651_result1:="ELSEIF1" ELSE IF wl9651_val1 == 2 THEN set wl9651_result1:="ELSEIF2" ELSE set wl9651_result1:="ELSE".');
--#
-- source: t/log_components_filter.test:518
INSERT INTO my_rules VALUES(NULL, 'IF wl9651_val2==1 OR wl9651_val2==2 OR wl9651_val2==3 THEN set wl9651_result2:="SUCCESS" ELSE set wl9651_result2:="FAILURE".');
--#
-- source: t/log_components_filter.test:521
INSERT INTO my_rules VALUES(NULL, 'IF wl9651_val3a==1 AND wl9651_val3b==2 AND wl9651_val3c==3 THEN set wl9651_result3:="SUCCESS" ELSE set wl9651_result3:="FAILURE".');
--#
-- source: t/log_components_filter.test:524
INSERT INTO my_rules VALUES(NULL, 'IF err_code==011825 THEN drop.');
--#
-- source: t/log_components_filter.test:526
SELECT group_concat(rule ORDER BY id SEPARATOR ' ') FROM my_rules INTO @rules;
--#
-- source: t/log_components_filter.test:529
INSERT INTO my_rules VALUES(NULL, 'IF NOT EXISTS does_not_exist THEN set s1:="string". IF s1=="string" THEN set cmp01:="EQ/S works" ELSE set cmp01:="EQ/S is broken".');
--#
-- source: t/log_components_filter.test:531
INSERT INTO my_rules VALUES(NULL, 'IF s1!="stringx" THEN set cmp02:="NE/S works" ELSE set cmp02:="NE/S is broken".');
--#
-- source: t/log_components_filter.test:533
INSERT INTO my_rules VALUES(NULL, 'IF s1>="string" THEN set cmp03:="GE/S works" ELSE set cmp03:="GE/S is broken".');
--#
-- source: t/log_components_filter.test:534
INSERT INTO my_rules VALUES(NULL, 'IF s1>="strin" THEN set cmp04:="GE/S works" ELSE set cmp04:="GE/S is broken".');
--#
-- source: t/log_components_filter.test:535
INSERT INTO my_rules VALUES(NULL, 'IF s1>="strinx" THEN set cmp04:="GE/S is broken" ELSE set cmp04:="GE/S works".');
--#
-- source: t/log_components_filter.test:537
INSERT INTO my_rules VALUES(NULL, 'IF s1>"strinx" THEN set cmp05:="GT/S is broken" ELSE set cmp05:="GT/S works".');
--#
-- source: t/log_components_filter.test:538
INSERT INTO my_rules VALUES(NULL, 'IF s1>"string" THEN set cmp06:="GT/S is broken" ELSE set cmp06:="GT/S works".');
--#
-- source: t/log_components_filter.test:539
INSERT INTO my_rules VALUES(NULL, 'IF s1>"strin" THEN set cmp07:="GT/S works" ELSE set cmp07:="GT/S is broken".');
--#
-- source: t/log_components_filter.test:541
INSERT INTO my_rules VALUES(NULL, 'IF s1<="string" THEN set cmp08:="LE/S works" ELSE set cmp08:="LE/S is broken".');
--#
-- source: t/log_components_filter.test:542
INSERT INTO my_rules VALUES(NULL, 'IF s1<="strin" THEN set cmp09:="LE/S is broken" ELSE set cmp09:="LE/S works".');
--#
-- source: t/log_components_filter.test:543
INSERT INTO my_rules VALUES(NULL, 'IF s1<="strinx" THEN set cmp10:="LE/S works" ELSE set cmp10:="LE/S is broken".');
--#
-- source: t/log_components_filter.test:545
INSERT INTO my_rules VALUES(NULL, 'IF s1<"string" THEN set cmp11:="LT/S is broken" ELSE set cmp11:="LT/S works".');
--#
-- source: t/log_components_filter.test:546
INSERT INTO my_rules VALUES(NULL, 'IF s1<"strin" THEN set cmp12:="LT/S is broken" ELSE set cmp12:="LT/S works".');
--#
-- source: t/log_components_filter.test:547
INSERT INTO my_rules VALUES(NULL, 'IF s1<"strinx" THEN set cmp1:="LT/S works" ELSE set cmp13:="LT/S is broken".');
--#
-- source: t/log_components_filter.test:549
INSERT INTO my_rules VALUES(NULL, 'IF NOT EXISTS does_not_exist THEN set f1:=1.4. IF f1>=1.4 THEN set cmp14:="GE/# works" ELSE set cmp14:="GE/# is broken".');
--#
-- source: t/log_components_filter.test:550
INSERT INTO my_rules VALUES(NULL, 'IF f1>=1 THEN set cmp15:="GE/# works" ELSE set cmp15:="GE/# is broken".');
--#
-- source: t/log_components_filter.test:551
INSERT INTO my_rules VALUES(NULL, 'IF f1>=1.5 THEN set cmp16:="GE/# is broken" ELSE set cmp16:="GE/# works".');
--#
-- source: t/log_components_filter.test:557
DROP TABLE my_rules;
--#
-- source: t/log_components_implicit.test:67
SELECT component_urn FROM mysql.component;
--#
-- source: t/log_components_implicit.test:89
SELECT prio,error_code,subsystem,
       JSON_EXTRACT(data,'$.err_symbol'),JSON_EXTRACT(data,'$.msg')
  FROM performance_schema.error_log
 WHERE logged>@pfs_errlog_latest
   AND LEFT(data,1)='{'
   AND JSON_EXTRACT(data,'$.err_symbol')="ER_PARSER_TRACE"
 ORDER BY logged;
--#
-- source: t/log_components_notwin.test:21
SELECT "*** SWITCHING ERROR LOG TO SYSLOG/EVENTLOG ***";
--#
-- source: t/log_components_notwin.test:24
SELECT "logging to syseventlog";
--#
-- source: t/log_components_notwin.test:52
SELECT @@global.syseventlog.facility, @start_value;
--#
-- source: t/log_components_notwin.test:55
SELECT @@global.syseventlog.facility;
--#
-- source: t/log_components_notwin.test:116
SELECT @@global.syseventlog.include_pid;
--#
-- source: t/log_components_split.test:62
SELECT "double dutch!";
--#
-- source: t/log_components_split.test:66
SELECT "Too long as well: 
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                ";
--#
-- source: t/log_components_split.test:187
SELECT @@global.innodb_monitor_enable;
--#
-- source: t/log_components_syslog.test:79
SELECT "log_sink_syseventlog-mark";
--#
-- source: t/log_components_syslog.test:80
SELECT error_code, data
  FROM performance_schema.error_log
 WHERE DATA LIKE "%log_sink_syseventlog-mark%" LIMIT 1;
--#
-- source: t/log_components_syslog.test:113
SELECT @@syseventlog.include_pid;
--#
-- source: t/log_components_syslog.test:114
SELECT @@syseventlog.facility;
--#
-- source: t/log_options_cmdline.test:30
INSERT INTO t1 SELECT FOUND_ROWS();
--#
-- source: t/log_options_cmdline.test:155
SELECT @@GLOBAL.LOG_ERROR_SERVICES;
--#
-- source: t/log_options_cmdline.test:190
SELECT component_urn from mysql.component WHERE component_urn LIKE "log_%";
--#
-- source: t/log_options_cmdline.test:278
SELECT error_code, data
  FROM performance_schema.error_log
 WHERE data LIKE "%'file://component_log_sink_json'%"
   AND error_code="MY-013129" AND data LIKE "%MY-003529%";
--#
-- source: t/log_options_cmdline.test:320
SELECT @@log_error_services;
--#
-- source: t/log_options_cmdline.test:321
SELECT @@dragnet.log_error_filter_rules;
--#
-- source: t/log_options_cmdline.test:417
SELECT @@global.log_error_suppression_list;
--#
-- source: t/log_options_cmdline.test:565
SELECT JSON_EXTRACT(data,'$.err_symbol'),JSON_EXTRACT(data,'$.cat')
  FROM performance_schema.error_log
 WHERE LEFT(data,1)='{'
   AND JSON_EXTRACT(data,'$.err_symbol')="ER_BASEDIR_SET_TO"
 ORDER BY logged DESC LIMIT 1;
--#
-- source: t/log_slow.test:14
SELECT @@global.slow_query_log INTO @save_sql;
--#
-- source: t/log_slow.test:21
SELECT variable_name,variable_value
  FROM performance_schema.session_status
 WHERE variable_name = "Slow_queries";
--#
-- source: t/log_state.test:27
select * from mysql.general_log;
--#
-- source: t/log_state.test:54
select * from mysql.slow_log where sql_text NOT LIKE '%slow_log%';
--#
-- source: t/log_state.test:269
CREATE TABLE t2 (b INT, PRIMARY KEY (b));
--#
-- source: t/log_state.test:270
INSERT INTO t2 VALUES (3),(4);
--#
-- source: t/log_state.test:282
SELECT rows_examined,sql_text FROM mysql.slow_log;
--#
-- source: t/log_state.test:308
SELECT @@general_log_file INTO @my_glf;
--#
-- source: t/log_state.test:311
SELECT @@general_log_file;
--#
-- source: t/log_state.test:320
SELECT @@general_log_file = @my_glf;
--#
-- source: t/log_tables-big.test:29
select release_lock('bug27638');
--#
-- source: t/log_tables.test:27
SELECT @saved_long_query_time, @saved_log_output, @saved_general_log, @saved_slow_query_log;
--#
-- source: t/log_tables.test:38
select * from general_log;
--#
-- source: t/log_tables.test:41
select * from slow_log;
--#
-- source: t/log_tables.test:53
select * from general_log where argument like '%general_log%';
--#
-- source: t/log_tables.test:62
create table join_test (verbose_comment varchar (80), command_type varchar(64));
--#
-- source: t/log_tables.test:64
insert into join_test values ("User performed a usual SQL query", "Query");
--#
-- source: t/log_tables.test:65
insert into join_test values ("New DB connection was registered", "Connect");
--#
-- source: t/log_tables.test:66
insert into join_test values ("Get the table info", "Field List");
--#
-- source: t/log_tables.test:70
select verbose_comment, user_host, argument
  from  mysql.general_log join join_test
    on (mysql.general_log.command_type = join_test.command_type);
--#
-- source: t/log_tables.test:74
drop table join_test;
--#
-- source: t/log_tables.test:172
drop table bug16905;
--#
-- source: t/log_tables.test:182
select * from mysql.slow_log;
--#
-- source: t/log_tables.test:203
drop table if exists mysql.renamed_general_log;
--#
-- source: t/log_tables.test:204
drop table if exists mysql.renamed_slow_log;
--#
-- source: t/log_tables.test:205
drop table if exists mysql.general_log_new;
--#
-- source: t/log_tables.test:206
drop table if exists mysql.slow_log_new;
--#
-- source: t/log_tables.test:225
create table general_log_new like general_log;
--#
-- source: t/log_tables.test:228
create table slow_log_new like slow_log;
--#
-- source: t/log_tables.test:239
select * from renamed_general_log;
--#
-- source: t/log_tables.test:245
select * from renamed_slow_log;
--#
-- source: t/log_tables.test:270
drop table renamed_general_log, renamed_slow_log;
--#
-- source: t/log_tables.test:334
drop table slow_log_new, general_log_new;
--#
-- source: t/log_tables.test:350
use test//
create procedure proc25422_truncate_slow (loops int)
begin
  declare v1 int default 0;
  declare continue handler for sqlexception  
    begin end;
  while v1 < loops do
    truncate mysql.slow_log;
    set v1 = v1 + 1;
    end while;
end//

create procedure proc25422_truncate_general (loops int)
begin
  declare v1 int default 0;
  declare continue handler for sqlexception  
    begin end;
  while v1 < loops do
    truncate mysql.general_log;
    set v1 = v1 + 1;
    end while;
end//

create procedure proc25422_alter_slow (loops int)
begin
  declare v1 int default 0;
  declare ER_BAD_LOG_STATEMENT condition for 1575;
  declare continue handler for ER_BAD_LOG_STATEMENT begin end;

  while v1 < loops do
    set @old_log_state = @@global.slow_query_log;
    set global slow_query_log = 'OFF';
    alter table mysql.slow_log engine = CSV;
    set global slow_query_log = @old_log_state;
    set v1 = v1 + 1;
    end while;
end//

create procedure proc25422_alter_general (loops int)
begin
  declare v1 int default 0;
  declare ER_BAD_LOG_STATEMENT condition for 1575;
  declare continue handler for ER_BAD_LOG_STATEMENT begin end;

  while v1 < loops do
    set @old_log_state = @@global.general_log;
    set global general_log = 'OFF';
    alter table mysql.general_log engine = CSV;
    set global general_log = @old_log_state;
    set v1 = v1 + 1;
    end while;
end//

delimiter ;//

set @iterations=100;

--echo "Serial test (proc25422_truncate_slow)"
call proc25422_truncate_slow(@iterations);
--echo "Serial test (proc25422_truncate_general)"
call proc25422_truncate_general(@iterations);
--echo "Serial test (proc25422_alter_slow)"
call proc25422_alter_slow(@iterations);
--echo "Serial test (proc25422_alter_general)"
call proc25422_alter_general(@iterations);

--echo "Parallel test"





connect (addconroot1, localhost, root,,);
connect (addconroot2, localhost, root,,);
connect (addconroot3, localhost, root,,);
connect (addconroot4, localhost, root,,);
connect (addconroot5, localhost, root,,);
connect (addconroot6, localhost, root,,);
connect (addconroot7, localhost, root,,);
connect (addconroot8, localhost, root,,);

connection addconroot1;
send call proc25422_truncate_slow(@iterations);
connection addconroot2;
send call proc25422_truncate_slow(@iterations);

connection addconroot3;
send call proc25422_truncate_general(@iterations);
connection addconroot4;
send call proc25422_truncate_general(@iterations);

connection addconroot5;
send call proc25422_alter_slow(@iterations);
connection addconroot6;
send call proc25422_alter_slow(@iterations);

connection addconroot7;
send call proc25422_alter_general(@iterations);
connection addconroot8;
send call proc25422_alter_general(@iterations);

connection addconroot1;
reap;
connection addconroot2;
reap;
connection addconroot3;
reap;
connection addconroot4;
reap;
connection addconroot5;
reap;
connection addconroot6;
reap;
connection addconroot7;
reap;
connection addconroot8;
reap;

connection default;

disconnect addconroot1;
disconnect addconroot2;
disconnect addconroot3;
disconnect addconroot4;
disconnect addconroot5;
disconnect addconroot6;
disconnect addconroot7;
disconnect addconroot8;

drop procedure proc25422_truncate_slow;
drop procedure proc25422_truncate_general;
drop procedure proc25422_alter_slow;
drop procedure proc25422_alter_general;

--enable_ps_protocol






FLUSH TABLE mysql.general_log;
show warnings;

FLUSH TABLE mysql.slow_log;
show warnings;





SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--disable_warnings
DROP TABLE IF EXISTS `db_17876.slow_log_data`;
DROP TABLE IF EXISTS `db_17876.general_log_data`;
DROP PROCEDURE IF EXISTS `db_17876.archiveSlowLog`;
DROP PROCEDURE IF EXISTS `db_17876.archiveGeneralLog`;
DROP DATABASE IF EXISTS `db_17876`;
--enable_warnings

CREATE DATABASE db_17876;

CREATE TABLE `db_17876.slow_log_data` (
  `start_time` timestamp  default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP,
  `user_host` mediumtext ,
  `query_time` time ,
  `lock_time` time ,
  `rows_sent` int(11) ,
  `rows_examined` int(11) ,
  `db` varchar(512) default NULL,
  `last_insert_id` int(11) default NULL,
  `insert_id` int(11) default NULL,
  `server_id` int(11) default NULL,
  `sql_text` mediumblob,
  `thread_id` bigint(21) unsigned not NULL
);

CREATE TABLE `db_17876.general_log_data` (
  `event_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `user_host` mediumtext,
  `thread_id` bigint(21) unsigned not NULL,
  `server_id` int(11) DEFAULT NULL,
  `command_type` varchar(64) DEFAULT NULL,
  `argument` mediumblob
);

DELIMITER;
--#
-- source: t/log_tables_debug.test:88
SELECT @@session.long_query_time INTO @old_long_query_time;
--#
-- source: t/log_tables_debug.test:97
SELECT rows_examined,db,query_time,lock_time,sql_text FROM mysql.slow_log WHERE rows_examined > 0;
--#
-- source: t/log_tables_myisam.test:33
drop table mysql.general_log;
--#
-- source: t/log_tables_myisam.test:35
drop table mysql.slow_log;
--#
-- source: t/log_tables_myisam.test:116
CREATE TABLE `general_log` (
  `event_time` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
                         ON UPDATE CURRENT_TIMESTAMP(6),
  `user_host` mediumtext NOT NULL,
  `thread_id` bigint(21) unsigned NOT NULL,
  `server_id` int(10) unsigned NOT NULL,
  `command_type` varchar(64) NOT NULL,
  `argument` mediumblob NOT NULL
) ENGINE=CSV DEFAULT CHARSET=utf8mb3 COMMENT='General log';
--#
-- source: t/log_tables_myisam.test:126
CREATE TABLE `slow_log` (
  `start_time` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
                         ON UPDATE CURRENT_TIMESTAMP(6),
  `user_host` mediumtext NOT NULL,
  `query_time` time(6) NOT NULL,
  `lock_time` time(6) NOT NULL,
  `rows_sent` int(11) NOT NULL,
  `rows_examined` int(11) NOT NULL,
  `db` varchar(512) NOT NULL,
  `last_insert_id` int(11) NOT NULL,
  `insert_id` int(11) NOT NULL,
  `server_id` int(10) unsigned NOT NULL,
  `sql_text` mediumblob NOT NULL,
  `thread_id` bigint(21) unsigned NOT NULL
) ENGINE=CSV DEFAULT CHARSET=utf8mb3 COMMENT='Slow log';
--#
-- source: t/log_tables_upgrade.test:13
CREATE TABLE bug49823 (event_time TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6), user_host MEDIUMTEXT NOT NULL, thread_id BIGINT(21) UNSIGNED NOT NULL, server_id INTEGER UNSIGNED NULL, command_type VARCHAR(64) NOT NULL, argument MEDIUMBLOB NOT NULL) engine=MYISAM CHARACTER SET utf8mb3 comment="General log";
--#
-- source: t/log_tables_upgrade.test:28
DROP TABLE general_log;
--#
-- source: t/log_timestamp_ts.test:18
SELECT JSON_EXTRACT(data,'$.ts')/1000,
       JSON_EXTRACT(data,'$.time')
  INTO @my_ts, @my_time
  FROM performance_schema.error_log
  WHERE LEFT(data,1)="{"
  ORDER BY logged DESC LIMIT 1;
--#
-- source: t/log_timestamp_ts.test:27
SELECT SUBSTRING(@my_time, 2, LENGTH(@my_time)-2) INTO @my_time;
--#
-- source: t/log_timestamp_ts.test:29
SELECT TRUNCATE(UNIX_TIMESTAMP(@my_time),3) INTO @my_time;
--#
-- source: t/log_timestamp_ts.test:34
SELECT IF((@my_ts-@my_time)=0,"SUCCESS","FAILURE");
--#
-- source: t/long_table_name.test:14
PARTITION BY LIST(MOD(i, 2))
 SUBPARTITION BY KEY(i)
 (PARTITION p1 VALUES IN (-1) (SUBPARTITION sp1, SUBPARTITION sp2),
  PARTITION p2 VALUES IN (0)  (SUBPARTITION sp3, SUBPARTITION sp5),
  PARTITION p3 VALUES IN (1)  (SUBPARTITION sp4, SUBPARTITION sp6));
--#
-- source: t/long_tmpdir.test:7
create view v1 as select table_name from information_schema.tables;
--#
-- source: t/loose_scan.test:6
CREATE TABLE t1 (
  c1 CHAR(1) NOT NULL,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  PRIMARY KEY (c1,i1),
  UNIQUE KEY k1 (c1,i2)
) ENGINE=InnoDB, CHARSET utf8mb4;
--#
-- source: t/loose_scan.test:14
INSERT INTO t1 VALUES ('A',0,999),('A',6,993),('A',12,987),
   ('A',18,981),('A',24,975),('A',30,969),('A',36,963),('A',42,957),
   ('A',48,951),('A',54,945),('A',60,939),('A',66,933),('A',72,927),
   ('A',78,921),('A',84,915),('A',90,909),('A',96,903),('A',102,897),
   ('A',108,891),('A',114,885),('A',120,879),('A',126,873),('A',132,867),
   ('A',138,861),('A',144,855),('A',150,849),('A',156,843),('A',162,837),
   ('A',168,831),('A',174,825),('A',180,819),('A',186,813),('A',192,807),
   ('A',198,801),('A',204,795),('B',210,789),('B',216,783),('B',222,777),
   ('B',228,771),('B',234,765),('B',240,759),('B',246,753),('B',252,747),
   ('B',258,741),('B',264,735),('B',270,729),('B',276,723),('B',282,717),
   ('B',288,711),('B',294,705),('B',300,699),('B',306,693),('B',312,687),
   ('B',318,681),('B',324,675),('B',330,669),('B',336,663),('B',342,657),
   ('B',348,651),('B',354,645),('B',360,639),('B',366,633),('B',372,627),
   ('B',378,621),('C',384,615),('C',390,609),('C',396,603),('C',402,597),
   ('C',408,591),('C',414,585),('C',420,579),('C',426,573),('C',432,567),
   ('C',438,561),('C',444,555),('C',450,549),('C',456,543),('C',462,537),
   ('C',468,531),('C',474,525),('C',480,519),('C',486,513),('C',492,507),
   ('C',498,501),('C',504,495),('C',510,489),('C',516,483),('C',522,477),
   ('C',528,471),('C',534,465),('C',540,459),('C',546,453),('C',552,447),
   ('C',558,441),('C',564,435),('C',570,429),('C',576,423),('C',582,417),
   ('C',588,411),('C',594,405);
--#
-- source: t/loose_scan.test:44
SELECT COUNT(DISTINCT c1) FROM t1;
--#
-- source: t/loose_scan.test:87
select c1,count(distinct i2) from t1 group by c1;
--#
-- source: t/loose_scan.test:105
CREATE TABLE t (a INT, b INT,KEY k(a,b));
--#
-- source: t/loose_scan.test:106
INSERT INTO t VALUES (1,2),
       (NULL,3),(3,3),(1,NULL),
       (NULL,2), (NULL,NULL);
--#
-- source: t/loose_scan.test:111
EXPLAIN SELECT COUNT(DISTINCT a,b) FROM t;
--#
-- source: t/loose_scan.test:112
SELECT COUNT(DISTINCT a,b) FROM t;
--#
-- source: t/loose_scan.test:114
EXPLAIN SELECT COUNT(DISTINCT a,b) FROM t IGNORE INDEX (k);
--#
-- source: t/loose_scan.test:115
SELECT COUNT(DISTINCT a,b) FROM t IGNORE INDEX (k);
--#
-- source: t/loose_scan.test:123
CREATE TABLE t1 (
  pk INTEGER,
  col_int INTEGER,
  PRIMARY KEY (pk)
);
--#
-- source: t/loose_scan.test:129
CREATE TABLE t2 (
  pk INTEGER,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY (col_varchar_key)
) CHARSET utf8mb4;
--#
-- source: t/loose_scan.test:136
INSERT INTO t2 VALUES (1, 'g');
--#
-- source: t/loose_scan.test:138
CREATE TABLE t3 (
  pk INTEGER,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY (col_varchar_key)
) CHARSET utf8mb4;
--#
-- source: t/loose_scan.test:145
INSERT INTO t3 VALUES (1, 'v'),(2, NULL);
--#
-- source: t/loose_scan.test:150
SELECT  t1.col_int
  FROM t1, t3
  WHERE  t3.col_varchar_key IN (
     SELECT t2.col_varchar_key FROM t2 WHERE t2.pk > t1.col_int
  );
--#
-- source: t/loose_scan.test:169
INSERT INTO t1 VALUES (2),(2);
--#
-- source: t/loose_scan.test:171
CREATE TABLE t2 (
  b INTEGER
);
--#
-- source: t/loose_scan.test:174
INSERT INTO t2 VALUES (2),(11),(11);
--#
-- source: t/loose_scan.test:176
CREATE TABLE t3 (
  b INTEGER,
  pk INTEGER,
  KEY b_key (b)
);
--#
-- source: t/loose_scan.test:181
INSERT INTO t3 VALUES (2,5);
--#
-- source: t/loose_scan.test:183
CREATE TABLE t4 (
  pk INTEGER NOT NULL
);
--#
-- source: t/loose_scan.test:186
INSERT INTO t4 VALUES (5),(7);
--#
-- source: t/loose_scan.test:191
SELECT *
FROM t1
  JOIN t2 ON t1.a = t2.b
WHERE t2.b IN (
  SELECT t3.b
  FROM t3 JOIN t4 ON t3.pk = t4.pk
);
--#
-- source: t/loose_scan.test:212
CREATE TABLE t1 (
  col_int INTEGER,
  col_varchar_key VARCHAR(1)
);
--#
-- source: t/loose_scan.test:217
CREATE TABLE t2 (
  pk INTEGER,
  j JSON
);
--#
-- source: t/loose_scan.test:222
INSERT INTO t2 VALUES (1,'true'),(2,'true'),(3,'true'),(4,'true'),(5,'true');
--#
-- source: t/loose_scan.test:230
SELECT SUM(t1.col_int)
  FROM t1, t2
WHERE t2.j IN (
  SELECT t3.j FROM t2 JOIN t2 AS t3 ON t2.pk <> t3.pk
) AND t1.col_varchar_key='';
--#
-- source: t/lowercase_fs_off.test:44
CREATE TABLE T1(f1 INT);
--#
-- source: t/lowercase_fs_off.test:51
select * from T1;
--#
-- source: t/lowercase_fs_off.test:56
select * from information_schema.table_privileges;
--#
-- source: t/lowercase_fs_off.test:79
select f1(1);
--#
-- source: t/lowercase_mixed_tmpdir_innodb.test:7
create table t1 (id int) engine=InnoDB;
--#
-- source: t/lowercase_mixed_tmpdir_innodb.test:9
create temporary table t2 engine=InnoDB select * from t1;
--#
-- source: t/lowercase_table.test:12
drop table if exists t0,t5,t6,t7,t8,t9;
--#
-- source: t/lowercase_table.test:14
drop view if exists v0, v1, v2, v3, v4;
--#
-- source: t/lowercase_table.test:17
create table T1 (id int primary key, Word varchar(40) not null, Index(Word));
--#
-- source: t/lowercase_table.test:18
create table t4 (id int primary key, Word varchar(40) not null);
--#
-- source: t/lowercase_table.test:19
INSERT INTO T1 VALUES (1, 'a'), (2, 'b'), (3, 'c');
--#
-- source: t/lowercase_table.test:20
INSERT INTO T4 VALUES(1,'match');
--#
-- source: t/lowercase_table.test:22
SELECT T1.id from T1 LIMIT 1;
--#
-- source: t/lowercase_table.test:23
SELECT T2.id from t1 as T2 LIMIT 1;
--#
-- source: t/lowercase_table.test:24
SELECT * from t1 left join t4 on (test.t1.id= TEST.t4.id) where TEST.t1.id >= test.t4.id;
--#
-- source: t/lowercase_table.test:26
SELECT T2.id from t1 as t2 LIMIT 1;
--#
-- source: t/lowercase_table.test:28
ALTER TABLE T2 ADD new_col int not null;
--#
-- source: t/lowercase_table.test:31
drop table t3,t4;
--#
-- source: t/lowercase_table.test:36
select count(*) from T1;
--#
-- source: t/lowercase_table.test:38
select count(T1.a) from t1;
--#
-- source: t/lowercase_table.test:39
select count(bags.a) from t1 as Bags;
--#
-- source: t/lowercase_table.test:48
select T1.a from MYSQLTEST.T1;
--#
-- source: t/lowercase_table.test:49
select t1.a from MYSQLTEST.T1;
--#
-- source: t/lowercase_table.test:54
alter table t1 rename to T1;
--#
-- source: t/lowercase_table.test:66
update t1 as p1, t2 as p2 SET p1.a=1,P2.a=1 where p1.a=P2.a;
--#
-- source: t/lowercase_table.test:67
update t1 as P1, t2 as P2 SET P1.a=1,p2.a=1 where P1.a=p2.a;
--#
-- source: t/lowercase_table.test:76
select * from t1 c, t2 C;
--#
-- source: t/lowercase_table.test:78
select C.a, c.a from t1 c, t2 C;
--#
-- source: t/lowercase_table.test:86
create table t2 like T1;
--#
-- source: t/lowercase_table.test:140
SELECT @@general_log;
--#
-- source: t/lowercase_table.test:141
SELECT @@lower_case_table_names;
--#
-- source: t/lowercase_table2.test:9
DROP TABLE IF EXISTS t1,t2,t3,t2aA,t1Aa;
--#
-- source: t/lowercase_table2.test:15
CREATE TABLE T1 (a int) ENGINE=MyISAM;
--#
-- source: t/lowercase_table2.test:16
INSERT INTO T1 VALUES (1);
--#
-- source: t/lowercase_table2.test:27
ALTER TABLE T1 add b int;
--#
-- source: t/lowercase_table2.test:33
ALTER TABLE T2 drop b;
--#
-- source: t/lowercase_table2.test:38
SELECT * from T1;
--#
-- source: t/lowercase_table2.test:39
DROP TABLE T1;
--#
-- source: t/lowercase_table2.test:53
CREATE TABLE T1 (a int) engine=innodb;
--#
-- source: t/lowercase_table2.test:83
create table T1 (EVENT_ID int auto_increment primary key,  LOCATION char(20));
--#
-- source: t/lowercase_table2.test:84
insert into T1 values (NULL,"Mic-4"),(NULL,"Mic-5"),(NULL,"Mic-6");
--#
-- source: t/lowercase_table2.test:85
SELECT LOCATION FROM T1 WHERE EVENT_ID=2 UNION ALL  SELECT LOCATION FROM T1 WHERE EVENT_ID=3;
--#
-- source: t/lowercase_table2.test:88
drop table T1;
--#
-- source: t/lowercase_table2.test:94
create table T1 (A int);
--#
-- source: t/lowercase_table2.test:105
create temporary table T1(a int(11), b varchar(8));
--#
-- source: t/lowercase_table2.test:106
insert into T1 values (1, 'abc');
--#
-- source: t/lowercase_table2.test:117
create table myUC (i int);
--#
-- source: t/lowercase_table2.test:118
insert into myUC values (1),(2),(3);
--#
-- source: t/lowercase_table2.test:119
select * from myUC;
--#
-- source: t/lowercase_table2.test:132
create table t2aA (col1 int);
--#
-- source: t/lowercase_table2.test:133
create table t1Aa (col1 int);
--#
-- source: t/lowercase_table2.test:134
select t1Aa.col1 from t1aA,t2Aa where t1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_table2.test:135
drop table t2aA, t1Aa;
--#
-- source: t/lowercase_table2.test:145
select TABLE_SCHEMA,TABLE_NAME FROM information_schema.TABLES
where TABLE_SCHEMA ='mysqltest_LC2';
--#
-- source: t/lowercase_table2.test:158
CREATE TABLE BUP_XPFM_COMPAT_DB2.TABLE2 (c13 INT) DEFAULT CHARSET latin1;
--#
-- source: t/lowercase_table2.test:159
CREATE TABLE BUP_XPFM_COMPAT_DB2.table1 (c13 INT) DEFAULT CHARSET latin1;
--#
-- source: t/lowercase_table2.test:160
CREATE TABLE bup_xpfm_compat_db2.table3 (c13 INT) DEFAULT CHARSET latin1;
--#
-- source: t/lowercase_table2.test:164
CREATE TRIGGER BUP_XPFM_COMPAT_DB2.trigger1 AFTER INSERT
  ON BUP_XPFM_COMPAT_DB2.table1 FOR EACH ROW
  update BUP_XPFM_COMPAT_DB2.table1 set c13=12;
|
CREATE TRIGGER BUP_XPFM_COMPAT_DB2.TRIGGER2 AFTER INSERT
  ON BUP_XPFM_COMPAT_DB2.TABLE2 FOR EACH ROW
  update BUP_XPFM_COMPAT_DB2.table1 set c13=12;
|
CREATE TRIGGER BUP_XPFM_COMPAT_DB2.TrigGer3 AFTER INSERT
  ON BUP_XPFM_COMPAT_DB2.TaBle3 FOR EACH ROW
  update BUP_XPFM_COMPAT_DB2.table1 set c13=12;
|
delimiter ;|

SELECT trigger_schema, trigger_name, event_object_table FROM
INFORMATION_SCHEMA.TRIGGERS
  WHERE trigger_schema COLLATE utf8mb3_bin = 'BUP_XPFM_COMPAT_DB2'
  ORDER BY trigger_schema, trigger_name;

DROP DATABASE BUP_XPFM_COMPAT_DB2;

--echo 


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--disable_warnings
drop database if exists mysqltest_UPPERCASE;
drop table if exists t_bug44738_UPPERCASE;
--enable_warnings
create database mysqltest_UPPERCASE;
use mysqltest_UPPERCASE;
create table t_bug44738_UPPERCASE (i int) comment='Old comment';
create table t_bug44738_lowercase (i int) comment='Old comment';
select table_schema, table_name, table_comment from information_schema.tables
  where table_schema like 'mysqltest_%' and table_name like 't_bug44738_%'
  order by table_name;
alter table t_bug44738_UPPERCASE comment='New comment';
alter table t_bug44738_lowercase comment='New comment';
--echo 
--echo 
--echo 
select table_schema, table_name, table_comment from information_schema.tables
  where table_schema like 'mysqltest_%' and table_name like 't_bug44738_%'
  order by table_name;
drop database mysqltest_UPPERCASE;
use test;

--echo 
--echo 
create table t_bug44738_UPPERCASE (i int);
select table_schema, table_name, table_comment from information_schema.tables
  where table_schema = 'test' and table_name like 't_bug44738_%';
drop table t_bug44738_UPPERCASE;
--echo 
--echo 
create table t_bug44738_UPPERCASE (i int);
drop table t_bug44738_UPPERCASE;

--echo 
--echo 
--echo 

CREATE TABLE TestTable1 (a int);
SHOW TABLES;
CREATE TABLE TestTable2 LIKE TestTable1;
SHOW TABLES;
DROP TABLE TestTable1, TestTable2;

--echo 
--echo 
--echo 
--echo 

CREATE SCHEMA S1;
DROP SCHEMA S1;
CREATE SCHEMA S1;
CREATE TABLE S1.t1(i INT);
DROP TABLE S1.t1;
DROP SCHEMA S1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE T1 (i INT);
RENAME TABLE T1 to T2;
RENAME TABLE T2 to T1;
SELECT * FROM T1;
DROP TABLE T1;

CREATE TABLE T1 (i INT) ENGINE= MyISAM;
CREATE TABLE T2 LIKE T1;
ALTER TABLE T2 ENGINE= InnoDB;
DROP TABLE T2;
RENAME TABLE T1 to T2;
SELECT * FROM T2;
DROP TABLE T2;

--echo 
--echo 
--echo 
--echo 



CREATE TABLE t1(a INT PRIMARY KEY);

CREATE TABLE T2(a INT, FOREIGN KEY(a) REFERENCES t1(a));
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 'T2' ORDER BY constraint_name;
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 'T2' ORDER BY constraint_name;

RENAME TABLE T2 TO T3;
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 'T3' ORDER BY constraint_name;
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 'T3' ORDER BY constraint_name;

RENAME TABLE t3 TO T4;
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 'T4' ORDER BY constraint_name;
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 'T4' ORDER BY constraint_name;

DROP TABLE T4;

CREATE TABLE T2(a INT, CONSTRAINT T2_ibfk_1 FOREIGN KEY(a) REFERENCES t1(a));
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 'T2' ORDER BY constraint_name;
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 'T2' ORDER BY constraint_name;

RENAME TABLE T2 TO T3;
SELECT constraint_name FROM information_schema.referential_constraints
  WHERE table_name = 'T3' ORDER BY constraint_name;
SELECT constraint_name FROM information_schema.table_constraints
  WHERE table_name = 'T3' ORDER BY constraint_name;

ALTER TABLE T3 DROP FOREIGN KEY t2_ibfk_1;

DROP TABLE T3, t1;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE `T1` (
`id` INT NOT NULL AUTO_INCREMENT,
`creation_utc` DATETIME NOT NULL,
PRIMARY KEY (`id`));

DELIMITER $$;
CREATE TRIGGER `test`.`test_table_t1_before_insert` BEFORE INSERT ON `T1`
FOR EACH ROW
BEGIN
  SET NEW.creation_utc = UTC_TIMESTAMP();
END
$$
DELIMITER ;$$
--echo 
--replace_column 7 
SHOW CREATE TRIGGER `test`.`test_table_t1_before_insert`;
DROP TABLE `T1`;
--#
-- source: t/lowercase_table4.test:28
primary key(a, b), unique(a)) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:33
ADD CONSTRAINT C1 FOREIGN KEY (c, b) REFERENCES XY.T_1 (a, b);
--#
-- source: t/lowercase_table4.test:36
ADD CONSTRAINT C2 FOREIGN KEY (b) REFERENCES XY.T_1(a);
--#
-- source: t/lowercase_table4.test:49
PRIMARY KEY(a, b), UNIQUE(b)) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:73
DROP TABLE IF EXISTS `Table2`;
--#
-- source: t/lowercase_table4.test:74
DROP TABLE IF EXISTS `Table1`;
--#
-- source: t/lowercase_table4.test:77
CREATE TABLE `Table1`(c1 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:78
CREATE TABLE `Table2`(c1 INT PRIMARY KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:83
DROP TABLE `Table2`;
--#
-- source: t/lowercase_table4.test:84
DROP TABLE `Table1`;
--#
-- source: t/lowercase_table4.test:87
DROP TABLE IF EXISTS Product_Order;
--#
-- source: t/lowercase_table4.test:88
DROP TABLE IF EXISTS Product;
--#
-- source: t/lowercase_table4.test:89
DROP TABLE IF EXISTS Customer;
--#
-- source: t/lowercase_table4.test:92
CREATE TABLE Product (Category INT NOT NULL, Id INT NOT NULL,
	Price DECIMAL, PRIMARY KEY(Category, Id)) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:94
CREATE TABLE Customer (Id INT NOT NULL, PRIMARY KEY (Id)) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:95
CREATE TABLE Product_Order (No INT NOT NULL AUTO_INCREMENT,
	Product_Category INT NOT NULL,
	Product_Id INT NOT NULL,
	Customer_Id INT NOT NULL,
	PRIMARY KEY(No),
	INDEX (Product_Category, Product_Id),
	FOREIGN KEY (Product_Category, Product_Id)
		REFERENCES Product(Category, Id) ON UPDATE CASCADE ON DELETE RESTRICT,
	INDEX (Customer_Id),
	FOREIGN KEY (Customer_Id)
		REFERENCES Customer(Id)
	) ENGINE=INNODB;
--#
-- source: t/lowercase_table4.test:113
DROP TABLE Product_Order;
--#
-- source: t/lowercase_table4.test:114
DROP TABLE Product;
--#
-- source: t/lowercase_table4.test:115
DROP TABLE Customer;
--#
-- source: t/lowercase_table4.test:123
CREATE TABLE UPPERCASE_MYISAM (a INT) ENGINE=MYISAM;
--#
-- source: t/lowercase_table4.test:124
CREATE TABLE lowercase_myisam (a INT) ENGINE=MYISAM;
--#
-- source: t/lowercase_table4.test:125
CREATE TABLE UPPERCASE_INNODB (a INT) ENGINE=InnoDB;
--#
-- source: t/lowercase_table4.test:126
CREATE TABLE lowercase_innodb (a INT) ENGINE=InnoDB;
--#
-- source: t/lowercase_table_grant.test:14
select * from db where user = 'mysqltest_1';
--#
-- source: t/lowercase_table_grant.test:15
update db set db = 'MYSQLtest' where db = 'mysqltest' and user = 'mysqltest_1' and host = 'localhost';
--#
-- source: t/lowercase_table_grant.test:23
delete from db where db = 'MYSQLtest' and user = 'mysqltest_1' and host = 'localhost';
--#
-- source: t/lowercase_view.test:29
drop table if exists t1Aa,t2Aa,v1Aa,v2Aa;
--#
-- source: t/lowercase_view.test:30
drop view if exists t1Aa,t2Aa,v1Aa,v2Aa;
--#
-- source: t/lowercase_view.test:39
create table TaB (Field int);
--#
-- source: t/lowercase_view.test:40
create view ViE as select * from TAb;
--#
-- source: t/lowercase_view.test:50
create view v1Aa as select * from t1aA;
--#
-- source: t/lowercase_view.test:51
create view v2aA as select * from v1aA;
--#
-- source: t/lowercase_view.test:52
create view v3Aa as select v2Aa.col1 from v2aA,t2Aa where v2Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:54
update v2aA set col1 = (select max(col1) from v1Aa);
--#
-- source: t/lowercase_view.test:56
update v2Aa set col1 = (select max(col1) from t1Aa);
--#
-- source: t/lowercase_view.test:58
update v2aA set col1 = (select max(col1) from v2Aa);
--#
-- source: t/lowercase_view.test:60
update v2aA,t2Aa set v2Aa.col1 = (select max(col1) from v1aA) where v2aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:62
update t1aA,t2Aa set t1Aa.col1 = (select max(col1) from v1Aa) where t1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:64
update v1aA,t2Aa set v1Aa.col1 = (select max(col1) from v1aA) where v1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:66
update t2Aa,v2Aa set v2aA.col1 = (select max(col1) from v1aA) where v2Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:68
update t2Aa,t1Aa set t1aA.col1 = (select max(col1) from v1Aa) where t1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:70
update t2Aa,v1aA set v1Aa.col1 = (select max(col1) from v1aA) where v1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:72
update v2aA,t2Aa set v2Aa.col1 = (select max(col1) from t1aA) where v2aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:74
update t1Aa,t2Aa set t1aA.col1 = (select max(col1) from t1Aa) where t1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:76
update v1aA,t2Aa set v1Aa.col1 = (select max(col1) from t1Aa) where v1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:78
update t2Aa,v2Aa set v2aA.col1 = (select max(col1) from t1aA) where v2Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:80
update t2Aa,t1Aa set t1aA.col1 = (select max(col1) from t1Aa) where t1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:82
update t2Aa,v1Aa set v1aA.col1 = (select max(col1) from t1Aa) where v1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:84
update v2aA,t2Aa set v2Aa.col1 = (select max(col1) from v2aA) where v2Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:86
update t1aA,t2Aa set t1Aa.col1 = (select max(col1) from v2aA) where t1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:88
update v1aA,t2Aa set v1Aa.col1 = (select max(col1) from v2Aa) where v1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:90
update t2Aa,v2aA set v2Aa.col1 = (select max(col1) from v2aA) where v2Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:92
update t2Aa,t1Aa set t1aA.col1 = (select max(col1) from v2aA) where t1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:94
update t2Aa,v1Aa set v1aA.col1 = (select max(col1) from v2Aa) where v1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:96
update v3aA set v3Aa.col1 = (select max(col1) from v1aA);
--#
-- source: t/lowercase_view.test:98
update v3aA set v3Aa.col1 = (select max(col1) from t1aA);
--#
-- source: t/lowercase_view.test:100
update v3aA set v3Aa.col1 = (select max(col1) from v2aA);
--#
-- source: t/lowercase_view.test:102
update v3aA set v3Aa.col1 = (select max(col1) from v3aA);
--#
-- source: t/lowercase_view.test:104
delete from v2Aa where col1 = (select max(col1) from v1Aa);
--#
-- source: t/lowercase_view.test:106
delete from v2aA where col1 = (select max(col1) from t1Aa);
--#
-- source: t/lowercase_view.test:108
delete from v2Aa where col1 = (select max(col1) from v2aA);
--#
-- source: t/lowercase_view.test:110
delete v2Aa from v2aA,t2Aa where (select max(col1) from v1aA) > 0 and v2Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:112
delete t1aA from t1Aa,t2Aa where (select max(col1) from v1Aa) > 0 and t1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:114
delete v1aA from v1Aa,t2Aa where (select max(col1) from v1aA) > 0 and v1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:116
delete v2aA from v2Aa,t2Aa where (select max(col1) from t1Aa) > 0 and v2aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:118
delete t1aA from t1Aa,t2Aa where (select max(col1) from t1aA) > 0 and t1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:120
delete v1aA from v1Aa,t2Aa where (select max(col1) from t1aA) > 0 and v1aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:122
delete v2Aa from v2aA,t2Aa where (select max(col1) from v2Aa) > 0 and v2aA.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:124
delete t1Aa from t1aA,t2Aa where (select max(col1) from v2Aa) > 0 and t1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:126
delete v1Aa from v1aA,t2Aa where (select max(col1) from v2aA) > 0 and v1Aa.col1 = t2aA.col1;
--#
-- source: t/lowercase_view.test:128
insert into v2Aa values ((select max(col1) from v1aA));
--#
-- source: t/lowercase_view.test:130
insert into t1aA values ((select max(col1) from v1Aa));
--#
-- source: t/lowercase_view.test:132
insert into v2aA values ((select max(col1) from v1aA));
--#
-- source: t/lowercase_view.test:134
insert into v2Aa values ((select max(col1) from t1Aa));
--#
-- source: t/lowercase_view.test:136
insert into t1aA values ((select max(col1) from t1Aa));
--#
-- source: t/lowercase_view.test:138
insert into v2aA values ((select max(col1) from t1aA));
--#
-- source: t/lowercase_view.test:140
insert into v2Aa values ((select max(col1) from v2aA));
--#
-- source: t/lowercase_view.test:142
insert into t1Aa values ((select max(col1) from v2Aa));
--#
-- source: t/lowercase_view.test:144
insert into v2aA values ((select max(col1) from v2Aa));
--#
-- source: t/lowercase_view.test:146
insert into v3Aa (col1) values ((select max(col1) from v1Aa));
--#
-- source: t/lowercase_view.test:148
insert into v3aA (col1) values ((select max(col1) from t1aA));
--#
-- source: t/lowercase_view.test:150
insert into v3Aa (col1) values ((select max(col1) from v2aA));
--#
-- source: t/lowercase_view.test:151
drop view v3aA,v2Aa,v1aA;
--#
-- source: t/lowercase_view.test:152
drop table t1Aa,t2Aa;
--#
-- source: t/lowercase_view.test:158
create view v1Aa as select col1 from t1Aa as AaA;
--#
-- source: t/lowercase_view.test:160
drop view v1AA;
--#
-- source: t/lowercase_view.test:161
select Aaa.col1 from t1Aa as AaA;
--#
-- source: t/lowercase_view.test:162
create view v1Aa as select Aaa.col1 from t1Aa as AaA;
--#
-- source: t/lowercase_view.test:164
create view v1Aa as select AaA.col1 from t1Aa as AaA;
--#
-- source: t/lowercase_view.test:167
drop table t1Aa;
--#
-- source: t/lowercase_view.test:177
select X.a from t1 AS X group by X.b having (X.a = 1);
--#
-- source: t/lowercase_view.test:178
select X.a from t1 AS X group by X.b having (x.a = 1);
--#
-- source: t/lowercase_view.test:179
select X.a from t1 AS X group by X.b having (x.b = 1);
--#
-- source: t/lowercase_view.test:181
CREATE OR REPLACE VIEW v1 AS
select X.a from t1 AS X group by X.b having (X.a = 1);
--#
-- source: t/lowercase_view.test:201
CREATE TABLE `ttt` (
  `f1` char(3) NOT NULL,
  PRIMARY KEY (`f1`)
)DEFAULT CHARSET=latin1;
--#
-- source: t/lowercase_view.test:206
SELECT count(COLUMN_NAME) FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_NAME =
'TTT';
--#
-- source: t/lowercase_view.test:208
SELECT count(*) FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_NAME = 'TTT';
--#
-- source: t/lowercase_view.test:210
DROP TABLE `ttt`;
--#
-- source: t/lpad.test:4
SELECT LPAD(NULL, 5, 'x') AS result;
--#
-- source: t/lpad.test:5
SELECT LPAD(NULL, NULL, 'x') AS result;
--#
-- source: t/lpad.test:6
SELECT LPAD(NULL, NULL, NULL) AS result;
--#
-- source: t/lpad.test:7
SELECT LPAD('a', NULL, 'x') AS result;
--#
-- source: t/lpad.test:8
SELECT LPAD('a', NULL, NULL) AS result;
--#
-- source: t/lpad.test:9
SELECT LPAD('a', 5, NULL) AS result;
--#
-- source: t/lpad.test:10
SELECT LPAD(NULL, 5, NULL) AS result;
--#
-- source: t/lpad.test:13
SELECT LPAD('a', 0, 'x') AS result;
--#
-- source: t/lpad.test:14
SELECT LPAD('a', 0, '') AS result;
--#
-- source: t/lpad.test:15
SELECT LPAD('', 0, 'x') AS result;
--#
-- source: t/lpad.test:16
SELECT LPAD('', 0, '') AS result;
--#
-- source: t/lpad.test:19
SELECT LPAD('a', -1, 'x');
--#
-- source: t/lpad.test:21
SELECT LPAD('a', -9223372036854775808, 'x');
--#
-- source: t/lpad.test:23
SELECT LPAD('a', -9223372036854775809, 'x');
--#
-- source: t/lpad.test:28
SELECT LPAD('a', 9223372036854775807, 'x');
--#
-- source: t/lpad.test:30
SELECT LPAD('a', 9223372036854775808, 'x');
--#
-- source: t/lpad.test:32
SELECT LPAD('a', 18446744073709551615, 'x');
--#
-- source: t/lpad.test:34
SELECT LPAD('a', 18446744073709551616, 'x');
--#
-- source: t/lpad.test:37
SELECT LPAD('a', 5, '') AS result;
--#
-- source: t/lpad.test:41
SELECT LPAD('12345', 5, 'x');
--#
-- source: t/lpad.test:45
SELECT LPAD('123456787890', 1, 'x');
--#
-- source: t/lpad.test:46
SELECT LPAD('123456787890', 5, 'x');
--#
-- source: t/lpad.test:50
SELECT LPAD('123', 5, 'x');
--#
-- source: t/lpad.test:53
SELECT LPAD('a', 5, 'xy');
--#
-- source: t/lpad.test:59
SELECT LPAD("I LOVE SQL", 20, "");
--#
-- source: t/lpad.test:60
SELECT LPAD("I LOVE SQL in the morning", 20, "");
--#
-- source: t/masking_policy.test:47
CREATE TABLE t2(i VARCHAR(256));
--#
-- source: t/masking_policy.test:55
CREATE TABLE t1(i VARCHAR(256));
--#
-- source: t/masking_policy.test:77
ALTER TABLE t1 DROP COLUMN j;
--#
-- source: t/masking_policy.test:92
CREATE TABLE t5(k INT);
--#
-- source: t/masking_policy.test:94
SELECT column_name, extra
FROM information_schema.columns
WHERE table_schema = database() AND table_name = 't4'
ORDER BY column_name;
--#
-- source: t/masking_policy.test:99
SELECT DISTINCT table_name
FROM information_schema.columns
WHERE table_schema = database()
  AND table_name IN ('t4', 't5')
  AND extra LIKE '%MASKING POLICY%'
ORDER BY table_name;
--#
-- source: t/masking_policy.test:126
DROP TABLE t4, t5;
--#
-- source: t/masking_policy.test:183
SELECT j FROM t1;
--#
-- source: t/masking_policy.test:190
SELECT i FROM t1;
--#
-- source: t/masking_policy.test:192
SELECT j FROM t1 WHERE i < 10;
--#
-- source: t/masking_policy.test:194
SELECT j FROM t1 ORDER BY i;
--#
-- source: t/masking_policy.test:196
SELECT SUM(i) FROM t1;
--#
-- source: t/masking_policy.test:198
SELECT SUM(j) FROM t1 GROUP BY i;
--#
-- source: t/masking_policy.test:200
SELECT FIRST_VALUE(i) OVER () FROM t1;
--#
-- source: t/masking_policy.test:202
SELECT ROW_NUMBER() OVER (PARTITION BY i) FROM t1;
--#
-- source: t/masking_policy.test:204
SELECT ROW_NUMBER() OVER (ORDER BY i) FROM t1;
--#
-- source: t/masking_policy.test:206
SELECT 1 FROM t1 JOIN t1 AS t2 USING (i);
--#
-- source: t/masking_policy.test:208
SELECT 1 FROM t1 NATURAL JOIN t1 AS t2;
--#
-- source: t/masking_policy.test:213
INSERT INTO t1 VALUES (1, 2), (2, 3);
--#
-- source: t/masking_policy.test:215
INSERT INTO t1(j) VALUES (4);
--#
-- source: t/masking_policy.test:219
INSERT INTO t1(j) SELECT j FROM t1 WHERE i <> 0;
--#
-- source: t/masking_policy.test:220
INSERT INTO t1 SELECT j, j FROM t1 WHERE j <> 0;
--#
-- source: t/masking_policy.test:229
UPDATE t1 SET j = i;
--#
-- source: t/masking_policy.test:231
UPDATE t1, t1 AS t2 SET t1.j = t2.i;
--#
-- source: t/masking_policy.test:233
UPDATE t1 SET i = i + 1;
--#
-- source: t/masking_policy.test:235
UPDATE t1, t1 AS t2 SET t1.i = t2.i + 1;
--#
-- source: t/masking_policy.test:237
UPDATE t1 SET j = i + 1;
--#
-- source: t/masking_policy.test:239
UPDATE t1 SET j = i + 2;
--#
-- source: t/masking_policy.test:241
UPDATE t1 SET j = j + 1 WHERE i < 10;
--#
-- source: t/masking_policy.test:243
UPDATE t1 SET i = j + 1;
--#
-- source: t/masking_policy.test:251
UPDATE t1, t1 AS t2 SET t1.i = t2.j + 2 WHERE t1.j = t2.j;
--#
-- source: t/masking_policy.test:260
DELETE FROM t1 WHERE i < j;
--#
-- source: t/masking_policy.test:262
DELETE t1 FROM t1, t1 AS t2 WHERE t1.i < t2.j;
--#
-- source: t/masking_policy.test:264
DELETE t2 FROM t1, t1 AS t2 WHERE t1.i < t2.j;
--#
-- source: t/masking_policy.test:266
DELETE FROM t1 WHERE t1.j > 3;
--#
-- source: t/masking_policy.test:267
DELETE t1 FROM t1, t1 AS t2 WHERE t1.j = t2.j AND t2.j < 3;
--#
-- source: t/masking_policy.test:278
INSERT INTO t2 VALUES (1, 1, 1), (2, 2, 2), (3, 3, 3);
--#
-- source: t/masking_policy.test:280
INSERT INTO t2 (id) VALUES (1) ON DUPLICATE KEY UPDATE b = a + 1;
--#
-- source: t/masking_policy.test:281
INSERT INTO t2 (id) VALUES (2) ON DUPLICATE KEY UPDATE a = b + 1;
--#
-- source: t/materialize_cost_hypergraph.test:8
CREATE TABLE tv(id INT, id2 INT, id3 INT);
--#
-- source: t/materialize_cost_hypergraph.test:9
INSERT INTO tv VALUES (1, 2, 3), (4, 5, 6), (7, 8, 9), (10, 11, 12);
--#
-- source: t/materialize_cost_hypergraph.test:10
INSERT INTO tv SELECT * FROM tv;
--#
-- source: t/max_statement_time.test:17
SELECT 1 FROM t1 WHERE a IN (SELECT   1);
--#
-- source: t/max_statement_time.test:19
SELECT (SELECT   a FROM t1);
--#
-- source: t/max_statement_time.test:20
SELECT a FROM t1 WHERE a IN (SELECT   a FROM t1);
--#
-- source: t/max_statement_time.test:21
SELECT * FROM t1 WHERE a IN (SELECT   a FROM t1);
--#
-- source: t/max_statement_time.test:24
SELECT * FROM t1
  WHERE a IN (SELECT a FROM t1 UNION SELECT   a FROM t1);
--#
-- source: t/max_statement_time.test:29
SELECT * FROM t1 UNION SELECT   * FROM t1;
--#
-- source: t/max_statement_time.test:34
CREATE TABLE t3 AS SELECT 1 A UNION SELECT 2 UNION SELECT   3;
--#
-- source: t/max_statement_time.test:36
CREATE   TABLE t5 (a int);
--#
-- source: t/max_statement_time.test:38
UPDATE   t1 SET a=20;
--#
-- source: t/max_statement_time.test:39
ALTER TABLE   t1 ADD b VARCHAR(200);
--#
-- source: t/max_statement_time.test:40
ALTER   TABLE t1 ADD c VARCHAR(200);
--#
-- source: t/max_statement_time.test:50
SELECT @@max_execution_time;
--#
-- source: t/max_statement_time.test:74
CREATE TABLE t1 (a INT, b VARCHAR(300));
--#
-- source: t/max_statement_time.test:77
INSERT INTO t1 VALUES (1, 'string');
--#
-- source: t/max_statement_time.test:117
ALTER TABLE t2 ADD c VARCHAR(200) default 'new_col';
--#
-- source: t/max_statement_time.test:120
UPDATE t1 SET b= 'new_string';
--#
-- source: t/mdl_sync.test:113
select column_name from information_schema.columns where
  table_schema='test' and table_name='t1';
--#
-- source: t/mdl_sync.test:117
insert low_priority into t1 values (1);
--#
-- source: t/mdl_sync.test:175
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 add column c2 int";
--#
-- source: t/mdl_sync.test:190
alter table t1 drop column c2;
--#
-- source: t/mdl_sync.test:246
insert into t1 values (1), (1);
--#
-- source: t/mdl_sync.test:247
delete low_priority from t1 limit 1;
--#
-- source: t/mdl_sync.test:409
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and 
        info = "lock table t1 write";
--#
-- source: t/mdl_sync.test:527
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "lock table t1 read";
--#
-- source: t/mdl_sync.test:557
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 add primary key (c1)";
--#
-- source: t/mdl_sync.test:644
insert low_priority into t1 values (1), (1);
--#
-- source: t/mdl_sync.test:718
delete low_priority from t1 limit 2;
--#
-- source: t/mdl_sync.test:937
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "delete from t1 limit 2";
--#
-- source: t/mdl_sync.test:963
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "insert low_priority into t1 values (1)";
--#
-- source: t/mdl_sync.test:1105
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "delete from t1 limit 1";
--#
-- source: t/mdl_sync.test:1140
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "delete low_priority from t1 limit 1";
--#
-- source: t/mdl_sync.test:1303
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "select count(*) from t1";
--#
-- source: t/mdl_sync.test:1521
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "handler t1 open";
--#
-- source: t/mdl_sync.test:1567
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info like "select table_name, table_type, auto_increment%";
--#
-- source: t/mdl_sync.test:1889
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "rename table t1 to t3";
--#
-- source: t/mdl_sync.test:1936
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "insert into t1 values (1)";
--#
-- source: t/mdl_sync.test:2350
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "insert into t1 values (1),(1)";
--#
-- source: t/mdl_sync.test:2722
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "alter table t1 add index (not_exist)";
--#
-- source: t/mdl_sync.test:2915
insert into t2 values (1), (1);
--#
-- source: t/mdl_sync.test:3066
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "alter table t2 add column c2 int";
--#
-- source: t/mdl_sync.test:3078
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "select count(*) from t2";
--#
-- source: t/mdl_sync.test:3116
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "alter table t2 drop column c2";
--#
-- source: t/mdl_sync.test:3237
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "delete from t2 limit 1";
--#
-- source: t/mdl_sync.test:3311
insert into t1 values (1, 1);
--#
-- source: t/mdl_sync.test:3349
select count(*) = 1 from information_schema.processlist
where state = "Waiting for table metadata lock" and
      info = "rename table t2 to t3";
--#
-- source: t/mdl_sync.test:3547
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 add column j int";
--#
-- source: t/mdl_sync.test:3602
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 drop column j";
--#
-- source: t/mdl_sync.test:3737
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "update t2 set j=3";
--#
-- source: t/mdl_sync.test:3809
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table level lock" and
        info = "handler t2 read first";
--#
-- source: t/mdl_sync.test:3817
alter table t1 drop column j;
--#
-- source: t/mdl_sync.test:3857
create table t3 (k int);
--#
-- source: t/mdl_sync.test:3858
create table t4 (k int);
--#
-- source: t/mdl_sync.test:3888
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "rename table t2 to t0, t3 to t2, t0 to t3";
--#
-- source: t/mdl_sync.test:3904
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "select * from t2";
--#
-- source: t/mdl_sync.test:3941
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "rename table t1 to t0, t3 to t1, t0 to t3";
--#
-- source: t/mdl_sync.test:3962
insert into t2 values (2);
--#
-- source: t/mdl_sync.test:3976
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "rename table t2 to t0, t1 to t2, t0 to t1";
--#
-- source: t/mdl_sync.test:4036
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "rename table t1 to t0, t2 to t1, t0 to t2";
--#
-- source: t/mdl_sync.test:4096
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "alter table t1 add column j int, rename to t2";
--#
-- source: t/mdl_sync.test:4145
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "lock tables t1 write, t2 write";
--#
-- source: t/mdl_sync.test:4251
create table t1(i int);
--#
-- source: t/mdl_sync.test:4252
create table t2(j int);
--#
-- source: t/mdl_sync.test:4256
select * from t1, t2;
--#
-- source: t/mdl_sync.test:4288
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush" and
        info = "flush tables t1, t2 with read lock";
--#
-- source: t/mdl_sync.test:4339
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "select * from t1 where i in (select j from t2 for update)";
--#
-- source: t/mdl_sync.test:4388
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table flush" and
        info = "flush tables t2 with read lock";
--#
-- source: t/mdl_sync.test:4402
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "drop tables t1, t2";
--#
-- source: t/mdl_sync.test:4446
create table t3(j int);
--#
-- source: t/mdl_sync.test:4468
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "rename table t1 to t0, t2 to t1, t3 to t2, t0 to t3";
--#
-- source: t/mdl_sync.test:4483
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "lock table t3 write";
--#
-- source: t/mdl_sync.test:4512
drop trigger t3_bi;
--#
-- source: t/mdl_sync.test:4611
create table t4 (l int);
--#
-- source: t/mdl_sync.test:4717
CREATE TABLE t2 (c1 INT, c2 VARCHAR(100), KEY(c1));
--#
-- source: t/mdl_sync.test:4786
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "lock tables t1 write";
--#
-- source: t/mdl_sync.test:4798
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "create table t2 select * from t1";
--#
-- source: t/mdl_sync.test:4811
select column_name from information_schema.columns
  where table_schema='test' and table_name='t2';
--#
-- source: t/mdl_sync.test:4818
select table_name, table_type, auto_increment, table_comment
  from information_schema.tables where table_schema='test' and table_name='t2';
--#
-- source: t/mdl_sync.test:4872
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "show fields from t2";
--#
-- source: t/mdl_sync.test:4941
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info like "rename table t1 to t2%";
--#
-- source: t/mdl_sync.test:4955
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info like "select table_name, table_type, auto_increment, table_comment from information_schema.tables%";
--#
-- source: t/mdl_sync.test:4991
create table t1 (c1 int primary key, c2 int, c3 int);
--#
-- source: t/mdl_sync.test:4995
select * from t1 where c2 = 3;
--#
-- source: t/mdl_sync.test:5012
update t1 set c3=c3+1 where c2 = 3;
--#
-- source: t/mdl_sync.test:5055
delete from t1 where i = 1;
--#
-- source: t/mdl_sync.test:5198
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table level lock" and info = "SELECT 1";
--#
-- source: t/mdl_sync.test:5205
ALTER TABLE t1 ADD COLUMN j INT;
--#
-- source: t/mdl_sync.test:5246
create table t1 (i int) engine=InnoDB;
--#
-- source: t/mdl_sync.test:5268
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "truncate table t1";
--#
-- source: t/mdl_sync.test:5342
select count(*) = 2 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "insert into t1 values (1)";
--#
-- source: t/mdl_sync.test:5706
CREATE TABLE db1.t1 (a INT);
--#
-- source: t/mdl_sync.test:5740
CREATE TABLE test.t2 (a INT);
--#
-- source: t/mdl_sync.test:5770
DROP TABLE test.t2;
--#
-- source: t/mdl_sync.test:5897
DROP TABLE IF EXISTS t1, t2, m1;
--#
-- source: t/mdl_sync.test:5900
CREATE TABLE t1(a INT) engine=MyISAM;
--#
-- source: t/mdl_sync.test:5901
CREATE TABLE t2(a INT) engine=MyISAM;
--#
-- source: t/mdl_sync.test:5905
INSERT INTO t2 VALUES (3), (4);
--#
-- source: t/mdl_sync.test:5931
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info = "DELETE FROM t2 WHERE a = 3";
--#
-- source: t/mdl_sync.test:5938
SELECT * FROM m1;
--#
-- source: t/mdl_sync.test:5952
DROP TABLE m1, t1, t2;
--#
-- source: t/mdl_sync.test:5961
CREATE TABLE t1(c1 INT NOT NULL) ENGINE = csv;
--#
-- source: t/mdl_sync.test:5962
CREATE TABLE t2(c1 INT NOT NULL);
--#
-- source: t/mdl_sync.test:5991
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "DROP TABLES t1, t2";
--#
-- source: t/mdl_sync.test:6035
INSERT INTO t1 VALUES (0), (1);
--#
-- source: t/mdl_sync.test:6087
CREATE TABLE t2 (g1 INT, g2 INT);
--#
-- source: t/mdl_sync.test:6088
CREATE VIEW v1 AS SELECT f2 FROM t1, t2;
--#
-- source: t/mdl_sync.test:6110
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "REPAIR TABLE t2";
--#
-- source: t/mdl_tablespace.test:110
SELECT COUNT(*) = 1 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for tablespace metadata lock' AND
          info LIKE 'ALTER TABLESPACE%';
--#
-- source: t/mdl_tablespace.test:211
CREATE TABLE t1 (pk INTEGER PRIMARY KEY) TABLESPACE ts1;
--#
-- source: t/mdl_tablespace.test:212
CREATE TABLE t2 (pk INTEGER PRIMARY KEY) TABLESPACE ts1;
--#
-- source: t/mdl_tablespace.test:213
CREATE TABLE t3 (pk INTEGER PRIMARY KEY) TABLESPACE ts2;
--#
-- source: t/mdl_tablespace.test:271
SELECT COUNT(*) = 2 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for tablespace metadata lock' AND
          info LIKE '%TABLESPACE%';
--#
-- source: t/mdl_tablespace.test:301
SELECT COUNT(*) = 0 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for tablespace metadata lock' AND
          info LIKE 'ALTER TABLESPACE%';
--#
-- source: t/mdl_tablespace.test:343
CREATE TABLE s1.t1 (pk INTEGER PRIMARY KEY) TABLESPACE ts1;
--#
-- source: t/mdl_tablespace.test:344
CREATE TABLE s1.t2 (pk INTEGER PRIMARY KEY) TABLESPACE ts2;
--#
-- source: t/mdl_tablespace.test:376
SELECT COUNT(*) = 2 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for tablespace metadata lock' AND
          info LIKE 'DROP TABLESPACE%';
--#
-- source: t/mdl_tablespace.test:392
SELECT COUNT(*) = 0 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for tablespace metadata lock' AND
          info LIKE 'DROP TABLESPACE%';
--#
-- source: t/mdl_tablespace.test:425
CREATE TABLE t2 (pk INTEGER PRIMARY KEY) TABLESPACE ts2;
--#
-- source: t/mdl_tablespace.test:426
CREATE TABLE t3 (pk INTEGER PRIMARY KEY) TABLESPACE ts3;
--#
-- source: t/mdl_tablespace.test:615
INSERT INTO t1 (pk) VALUES (1);
--#
-- source: t/mdl_tablespace.test:744
SELECT COUNT(*) = 1 FROM information_schema.processlist
    WHERE state LIKE 'Waiting for tablespace metadata lock' AND
          info LIKE 'DROP TABLESPACE%';
--#
-- source: t/mdl_tablespace.test:943
CREATE TABLE t1_src (pk INTEGER PRIMARY KEY) TABLESPACE ts1;
--#
-- source: t/mdl_tablespace.test:944
CREATE TABLE t2_src (pk INTEGER PRIMARY KEY);
--#
-- source: t/mdl_tablespace.test:950
CREATE TABLE t1_new LIKE t1_src;
--#
-- source: t/mdl_tablespace.test:952
DROP TABLE t1_new;
--#
-- source: t/mdl_tablespace.test:954
CREATE TABLE t2_new LIKE t2_src;
--#
-- source: t/mdl_tablespace.test:956
DROP TABLE t2_new;
--#
-- source: t/mdl_tablespace.test:962
DROP TABLE t1_src;
--#
-- source: t/mdl_tablespace.test:963
DROP TABLE t2_src;
--#
-- source: t/mdl_tablespace.test:992
CREATE TABLE t2 (pk INTEGER PRIMARY KEY) TABLESPACE ``;
--#
-- source: t/mdl_tablespace.test:998
CREATE TABLE t2 (pk INTEGER PRIMARY KEY) TABLESPACE `xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx`;
--#
-- source: t/mdl_tablespace.test:1044
SELECT COUNT(*) = 2 FROM performance_schema.metadata_locks
    WHERE object_type LIKE 'TABLESPACE';
--#
-- source: t/mdl_tablespace.test:1048
SELECT object_type, object_name, lock_type, lock_duration, lock_status
  FROM performance_schema.metadata_locks
  WHERE object_type LIKE 'TABLESPACE'
  ORDER BY lock_status;
--#
-- source: t/mdl_tablespace.test:1054
SELECT COUNT(*) = 1 FROM performance_schema.events_waits_current
    WHERE object_type LIKE 'TABLESPACE';
--#
-- source: t/mdl_tablespace.test:1058
SELECT event_name, object_name, object_type, operation
  FROM performance_schema.events_waits_current
  WHERE object_type LIKE 'TABLESPACE';
--#
-- source: t/mdl_tablespace.test:1085
SELECT COUNT(*) = 0 FROM performance_schema.metadata_locks
    WHERE object_type LIKE 'TABLESPACE';
--#
-- source: t/mdl_tablespace.test:1090
SELECT COUNT(*) = 1 FROM performance_schema.events_waits_history_long
    WHERE object_type LIKE 'TABLESPACE' AND object_name LIKE 'ts1';
--#
-- source: t/mdl_tablespace.test:1098
SELECT event_name, object_name, object_type, operation
  FROM performance_schema.events_waits_history_long
  WHERE object_type LIKE 'TABLESPACE' AND object_name LIKE 'ts1';
--#
-- source: t/mdl_tablespace.test:1150
CREATE TABLE t1 (
  a INT NOT NULL,
  PRIMARY KEY (a)
)
ENGINE=InnoDB
TABLESPACE ts1;
--#
-- source: t/mdl_tablespace.test:1172
SELECT COUNT(*) = 1 FROM performance_schema.metadata_locks
    WHERE object_type LIKE 'TABLESPACE' AND object_name LIKE 'ts1';
--#
-- source: t/mdl_tablespace.test:1308
SELECT COUNT(*) = 1 FROM performance_schema.metadata_locks
    WHERE object_type LIKE 'TABLESPACE' AND object_name LIKE 'ts2';
--#
-- source: t/mdl_tablespace.test:1410
CREATE TABLE t1(i INT) TABLESPACE ts1;
--#
-- source: t/mdl_tablespace.test:1511
CREATE TABLE test1(a INT NOT NULL, b CHAR(2) NOT NULL, PRIMARY KEY(a, b))
ENGINE=INNODB;
--#
-- source: t/mdl_tablespace.test:1514
CREATE TABLE test2(a INT NOT NULL, b CHAR(2) NOT NULL, PRIMARY KEY(a, b))
ENGINE=INNODB;
--#
-- source: t/mdl_tablespace.test:1519
SELECT OBJECT_TYPE, OBJECT_NAME, LOCK_TYPE, LOCK_DURATION, LOCK_STATUS
FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'table' AND OBJECT_SCHEMA = 'test' OR
      OBJECT_TYPE = 'tablespace'
ORDER BY OBJECT_NAME;
--#
-- source: t/mdl_tablespace.test:1557
DROP TABLE test1_tmp;
--#
-- source: t/mdl_tablespace.test:1558
DROP TABLE test1;
--#
-- source: t/mdl_tablespace.test:1561
CREATE TABLE part1(a INT) PARTITION BY HASH (a) PARTITIONS 10;
--#
-- source: t/mdl_tablespace.test:1562
CREATE TABLE part2(a INT) PARTITION BY HASH (a) PARTITIONS 10;
--#
-- source: t/mdl_tablespace.test:1566
SELECT OBJECT_TYPE, REPLACE(OBJECT_NAME, '#p#', '#P#'), LOCK_TYPE,
LOCK_DURATION, LOCK_STATUS
FROM performance_schema.metadata_locks
WHERE OBJECT_TYPE = 'table' AND OBJECT_SCHEMA = 'test' OR
OBJECT_TYPE = 'tablespace'
ORDER BY OBJECT_NAME;
--#
-- source: t/mdl_tablespace.test:1574
ALTER TABLE part1 RENAME TO part1_tmp;
--#
-- source: t/mdl_tablespace.test:1586
ALTER TABLE part2 RENAME TO part1;
--#
-- source: t/mdl_tablespace.test:1608
DROP TABLE part1_tmp;
--#
-- source: t/mdl_tablespace.test:1609
DROP TABLE part1;
--#
-- source: t/mem_cnt_sql_keys.test:17
CREATE TABLE t1(f1 INT, f2 INT, KEY(f1), KEY(f2));
--#
-- source: t/mem_cnt_sql_keys.test:18
INSERT INTO t1 VALUES
(1,1), (2,2), (3,3), (4,4), (5, 5), (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/mem_cnt_sql_keys.test:24
INSERT INTO t1 SELECT f1 + 10, f2 + 10 FROM t1;
--#
-- source: t/mem_cnt_sql_keys.test:25
INSERT INTO t1 SELECT f1 + 20, f2 + 20 FROM t1;
--#
-- source: t/mem_cnt_sql_keys.test:56
CREATE TABLE t2( a TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP );
--#
-- source: t/mem_cnt_sql_keys.test:74
INSERT INTO t2 VALUES (10), (100), (200), (300), (400);
--#
-- source: t/mem_cnt_sql_keys.test:82
CREATE TABLE t2 (f1 LONGTEXT , f2  INTEGER);
--#
-- source: t/mem_cnt_sql_keys.test:83
INSERT INTO t2 VALUES
(REPEAT('abcdeabcdeabcdeabcde', 30000), 0),
(REPEAT('bcdefbcdefbcdefbcdef', 30000), 1),
(REPEAT('cdefgcdefgcdefgcdefg', 30000), 2);
--#
-- source: t/mem_cnt_sql_keys.test:93
CREATE TABLE t2(a CHAR(2), b CHAR(2) NOT NULL DEFAULT '', c INT);
--#
-- source: t/mem_cnt_sql_keys.test:94
INSERT INTO t2(c) VALUES
(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0);
--#
-- source: t/mem_cnt_sql_keys.test:97
INSERT INTO t2(c)VALUES
(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),
(0),(0),(0),(0),(0),(0),(0);
--#
-- source: t/mem_cnt_sql_keys.test:100
REPLACE INTO t2(c) SELECT 3 FROM t2,t2 AS c;
--#
-- source: t/mem_cnt_sql_keys.test:101
INSERT INTO t2(c)  SELECT a as b FROM t2;
--#
-- source: t/mem_cnt_sql_keys.test:109
INSERT INTO t2 VALUES(0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/mem_cnt_sql_keys.test:121
CREATE TABLE t2 (
  FieldKey varchar(36) NOT NULL default '',
  LongVal bigint(20) default NULL,
  StringVal mediumtext,
  KEY FieldKey (FieldKey),
  KEY LongField (FieldKey,LongVal),
  KEY StringField (FieldKey,StringVal(32))
) charset utf8mb4;
--#
-- source: t/mem_cnt_sql_keys.test:129
INSERT INTO t2 VALUES ('0',3,'0'),('0',2,'1'),('0',1,'2'),('1',2,'1'),('1',1,'3'), ('1',0,'2'),('2',3,'0'),('2',2,'1'),('2',1,'2'),
('2',3,'0'),('2',2,'1'),('2',1,'2'),('3',2,'1'),('3',1,'2'),('3','3','3');
--#
-- source: t/mem_cnt_sql_keys.test:138
CREATE TABLE t2(a BLOB, b INT);
--#
-- source: t/mem_cnt_sql_keys.test:151
CREATE TABLE t3 (
  id int NOT NULL auto_increment PRIMARY KEY,
  b int NOT NULL,
  c datetime NOT NULL,
  INDEX idx_b(b),
  INDEX idx_c(c)
) ENGINE=InnoDB;
--#
-- source: t/mem_cnt_sql_keys.test:175
INSERT INTO t3(b,c) SELECT b,c FROM t2;
--#
-- source: t/mem_cnt_sql_keys.test:189
DROP TABLE t3,t2;
--#
-- source: t/mem_cnt_sql_keys.test:193
INSERT INTO t2 VALUES (1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/mem_cnt_sql_keys.test:194
INSERT INTO t2 SELECT a+8 FROM t2;
--#
-- source: t/mem_cnt_sql_keys.test:195
INSERT INTO t2 SELECT a+16 FROM t2;
--#
-- source: t/mem_cnt_sql_keys.test:196
INSERT INTO t2 SELECT a+32 FROM t2;
--#
-- source: t/mem_cnt_sql_keys.test:197
INSERT INTO t2 SELECT a+64 FROM t2;
--#
-- source: t/mem_cnt_sql_keys.test:211
CREATE TABLE t3(c0 DOUBLE);
--#
-- source: t/mem_cnt_sql_keys.test:213
INSERT INTO t0 VALUES (0), (1), (2), (3), (4), (5), (6);
--#
-- source: t/mem_cnt_sql_keys.test:214
INSERT INTO t3 SELECT c0 + 1 FROM t0;
--#
-- source: t/mem_cnt_sql_keys.test:218
DROP TABLE t0, t3;
--#
-- source: t/mem_cnt_sql_keys.test:224
CREATE TABLE t1 (i BIGINT);
--#
-- source: t/mem_cnt_sql_keys.test:225
CREATE TABLE t2 (i BIGINT);
--#
-- source: t/mem_cnt_sql_keys.test:242
COUNT(*) FROM t2 WHERE (t2.i) IN (SELECT t1.i FROM t1);
--#
-- source: t/mem_cnt_temptable_keys.test:20
CREATE TABLE t1 (
  id INT NOT NULL AUTO_INCREMENT,
  c1 CHAR(60) NOT NULL,
  c2 CHAR(60),
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/mem_cnt_temptable_keys.test:26
INSERT INTO t1 (c1, c2) VALUES
('abcdefghij', 'ABCDEFGHIJ'),
('mnopqrstuv', 'MNOPQRSTUV');
--#
-- source: t/mem_cnt_temptable_keys.test:36
CREATE TABLE t (c LONGBLOB);
--#
-- source: t/mem_cnt_temptable_keys.test:37
INSERT INTO t VALUES
(REPEAT('a', 128)),
(REPEAT('b', 128)),
(REPEAT('c', 128)),
(REPEAT('d', 128));
--#
-- source: t/mem_status_limit.test:29
INSERT INTO t1 VALUES
(REPEAT('a', 1024), 0), (REPEAT('b', 1024), 1),
(REPEAT('c', 1024), 2), (REPEAT('d', 1024), 3),
(REPEAT('e', 1024), 4), (REPEAT('f', 1024), 5);
--#
-- source: t/mem_status_limit.test:33
INSERT INTO t1 SELECT f1, f2 + 6 FROM t1;
--#
-- source: t/mem_status_limit.test:34
INSERT INTO t1 SELECT f1, f2 + 12 FROM t1;
--#
-- source: t/mem_status_limit.test:35
INSERT INTO t1 SELECT f1, f2 + 24 FROM t1;
--#
-- source: t/mem_status_limit.test:36
INSERT INTO t1 SELECT f1, f2 + 48 FROM t1;
--#
-- source: t/mem_status_limit.test:37
INSERT INTO t1 SELECT f1, f2 + 96 FROM t1;
--#
-- source: t/mem_status_limit.test:38
INSERT INTO t1 SELECT f1, f2 + 192 FROM t1;
--#
-- source: t/mem_status_limit.test:39
INSERT INTO t1 SELECT f1, f2 + 384 FROM t1;
--#
-- source: t/mem_status_limit.test:40
INSERT INTO t1 SELECT f1, f2 + 768 FROM t1;
--#
-- source: t/mem_status_limit.test:41
INSERT INTO t1 SELECT f1, f2 + 1536 FROM t1;
--#
-- source: t/mem_status_limit.test:42
INSERT INTO t1 SELECT f1, f2 + 3072 FROM t1;
--#
-- source: t/mem_status_limit.test:43
INSERT INTO t1 SELECT f1, f2 + 6144 FROM t1;
--#
-- source: t/mem_status_limit.test:44
INSERT INTO t1 SELECT f1, f2 + 12288 FROM t1;
--#
-- source: t/mem_status_limit.test:46
SELECT SUM(LENGTH(f1)) FROM t1;
--#
-- source: t/mem_status_limit.test:75
SELECT COUNT(*)
FROM (SELECT SQL_SMALL_RESULT COUNT(*) FROM t1 GROUP By CONCAT(f1,f2)) AS subquery;
--#
-- source: t/memory_skip_lock_nowait.test:3
CREATE TABLE t1 ( a INT) ENGINE=memory;
--#
-- source: t/merge-big.test:42
CREATE TABLE t1 (c1 INT) ENGINE= MyISAM;
--#
-- source: t/merge_innodb.test:11
DROP TABLE IF EXISTS t1, t2, t3, t4, t5;
--#
-- source: t/merge_innodb.test:17
CREATE TABLE t1 (c1 varchar(100)) ENGINE=MyISAM;
--#
-- source: t/merge_innodb.test:18
CREATE TABLE t2 (c1 varchar(100)) ENGINE=MyISAM;
--#
-- source: t/merge_innodb.test:19
CREATE TABLE t3 (c1 varchar(100)) ENGINE=InnoDB;
--#
-- source: t/merge_innodb.test:20
INSERT INTO t1 VALUES ('Ann'), ('Alice');
--#
-- source: t/merge_innodb.test:21
INSERT INTO t2 VALUES ('Bob'), ('Brian');
--#
-- source: t/merge_innodb.test:22
INSERT INTO t3 VALUES ('Chris'), ('Charlie');
--#
-- source: t/merge_innodb.test:33
DELETE FROM t2 LIMIT 1;
--#
-- source: t/merge_innodb.test:37
INSERT INTO t4 VALUES ('Beware');
--#
-- source: t/merge_mmap.test:11
DROP TABLE IF EXISTS t1, t2, m1, m2;
--#
-- source: t/merge_mmap.test:27
INSERT INTO t2 VALUES (2), (3), (4);
--#
-- source: t/merge_mmap.test:28
INSERT INTO m2 SELECT * FROM m1;
--#
-- source: t/merge_mmap.test:29
SELECT * FROM m2;
--#
-- source: t/merge_mmap.test:31
DROP TABLE m2, m1, t2, t1;
--#
-- source: t/merge_myisam.test:30
create table t1 (a int not null primary key auto_increment, message char(20));
--#
-- source: t/merge_myisam.test:31
create table t2 (a int not null primary key auto_increment, message char(20));
--#
-- source: t/merge_myisam.test:32
INSERT INTO t1 (message) VALUES ("Testing"),("table"),("t1");
--#
-- source: t/merge_myisam.test:33
INSERT INTO t2 (message) VALUES ("Testing"),("table"),("t2");
--#
-- source: t/merge_myisam.test:37
select * from t3 order by a desc;
--#
-- source: t/merge_myisam.test:39
insert into t1 select NULL,message from t2;
--#
-- source: t/merge_myisam.test:40
insert into t2 select NULL,message from t1;
--#
-- source: t/merge_myisam.test:51
explain select * from t3 where a < 10;
--#
-- source: t/merge_myisam.test:52
explain select * from t3 where a > 10 and a < 20;
--#
-- source: t/merge_myisam.test:54
select * from t3 where a = 10;
--#
-- source: t/merge_myisam.test:56
select * from t3 where a < 10;
--#
-- source: t/merge_myisam.test:58
select * from t3 where a > 10 and a < 20;
--#
-- source: t/merge_myisam.test:59
explain select a from t3 order by a desc limit 10;
--#
-- source: t/merge_myisam.test:60
select a from t3 order by a desc limit 10;
--#
-- source: t/merge_myisam.test:61
select a from t3 order by a desc limit 300,10;
--#
-- source: t/merge_myisam.test:62
delete from t3 where a=3;
--#
-- source: t/merge_myisam.test:65
delete from t3 where a >= 6 and a <= 8;
--#
-- source: t/merge_myisam.test:68
update t3 set a=3 where a=9;
--#
-- source: t/merge_myisam.test:71
update t3 set a=6 where a=7;
--#
-- source: t/merge_myisam.test:79
select * from t4;
--#
-- source: t/merge_myisam.test:81
alter table t4 add column c int;
--#
-- source: t/merge_myisam.test:90
create table mysqltest.t6 (a int not null primary key auto_increment, message char(20));
--#
-- source: t/merge_myisam.test:94
drop table t5, mysqltest.t6;
--#
-- source: t/merge_myisam.test:98
drop table t4,t3,t1,t2;
--#
-- source: t/merge_myisam.test:100
create table t1 (c char(10)) engine=myisam;
--#
-- source: t/merge_myisam.test:101
create table t2 (c char(10)) engine=myisam;
--#
-- source: t/merge_myisam.test:103
insert into t1 (c) values ('test1');
--#
-- source: t/merge_myisam.test:106
insert into t2 (c) values ('test2');
--#
-- source: t/merge_myisam.test:111
delete from t3 where 1=1;
--#
-- source: t/merge_myisam.test:114
drop table t3,t2,t1;
--#
-- source: t/merge_myisam.test:120
CREATE TABLE t1 (incr int not null, othr int not null, primary key(incr));
--#
-- source: t/merge_myisam.test:121
CREATE TABLE t2 (incr int not null, othr int not null, primary key(incr));
--#
-- source: t/merge_myisam.test:125
SELECT * from t3;
--#
-- source: t/merge_myisam.test:127
INSERT INTO t1 VALUES ( 1,10),( 3,53),( 5,21),( 7,12),( 9,17);
--#
-- source: t/merge_myisam.test:128
INSERT INTO t2 VALUES ( 2,24),( 4,33),( 6,41),( 8,26),( 0,32);
--#
-- source: t/merge_myisam.test:129
INSERT INTO t1 VALUES (11,20),(13,43),(15,11),(17,22),(19,37);
--#
-- source: t/merge_myisam.test:130
INSERT INTO t2 VALUES (12,25),(14,31),(16,42),(18,27),(10,30);
--#
-- source: t/merge_myisam.test:132
SELECT * from t3 where incr in (1,2,3,4) order by othr;
--#
-- source: t/merge_myisam.test:154
create table t1 (a int not null, key(a)) engine=merge;
--#
-- source: t/merge_myisam.test:162
create table t1 (a int not null, b int not null, key(a,b));
--#
-- source: t/merge_myisam.test:163
create table t2 (a int not null, b int not null, key(a,b));
--#
-- source: t/merge_myisam.test:165
insert into t1 values (1,2),(2,1),(0,0),(4,4),(5,5),(6,6);
--#
-- source: t/merge_myisam.test:166
insert into t2 values (1,1),(2,2),(0,0),(4,4),(5,5),(6,6);
--#
-- source: t/merge_myisam.test:168
select * from t3 where a=1 order by b limit 2;
--#
-- source: t/merge_myisam.test:169
drop table t3,t1,t2;
--#
-- source: t/merge_myisam.test:176
create table t1 (a int not null, b int not null auto_increment, primary key(a,b));
--#
-- source: t/merge_myisam.test:177
create table t2 (a int not null, b int not null auto_increment, primary key(a,b));
--#
-- source: t/merge_myisam.test:186
insert into t1 values (1,NULL),(1,NULL),(1,NULL),(1,NULL);
--#
-- source: t/merge_myisam.test:187
insert into t2 values (2,NULL),(2,NULL),(2,NULL),(2,NULL);
--#
-- source: t/merge_myisam.test:188
select * from t3 order by b,a limit 3;
--#
-- source: t/merge_myisam.test:189
select * from t4 order by b,a limit 3;
--#
-- source: t/merge_myisam.test:190
select * from t5 order by b,a limit 3,3;
--#
-- source: t/merge_myisam.test:191
select * from t6 order by b,a limit 6,3;
--#
-- source: t/merge_myisam.test:193
insert into t5 values (5,1),(5,2);
--#
-- source: t/merge_myisam.test:194
insert into t6 values (6,1),(6,2);
--#
-- source: t/merge_myisam.test:195
select * from t1 order by a,b;
--#
-- source: t/merge_myisam.test:196
select * from t2 order by a,b;
--#
-- source: t/merge_myisam.test:197
select * from t4 order by a,b;
--#
-- source: t/merge_myisam.test:199
insert into t3 values (3,1),(3,2),(3,3),(3,4);
--#
-- source: t/merge_myisam.test:200
select * from t3 order by a,b;
--#
-- source: t/merge_myisam.test:208
insert into t4 values (4,1),(4,2);
--#
-- source: t/merge_myisam.test:213
select * from t5 order by a,b;
--#
-- source: t/merge_myisam.test:216
insert into t5 values (1,NULL),(5,NULL);
--#
-- source: t/merge_myisam.test:217
insert into t6 values (2,NULL),(6,NULL);
--#
-- source: t/merge_myisam.test:221
select * from t6 order by a,b;
--#
-- source: t/merge_myisam.test:222
insert into t1 values (99,NULL);
--#
-- source: t/merge_myisam.test:223
select * from t4 where a+0 > 90;
--#
-- source: t/merge_myisam.test:226
insert t5 values (1,1);
--#
-- source: t/merge_myisam.test:228
insert t6 values (2,1);
--#
-- source: t/merge_myisam.test:229
insert t5 values (1,1) on duplicate key update b=b+10;
--#
-- source: t/merge_myisam.test:230
insert t6 values (2,1) on duplicate key update b=b+20;
--#
-- source: t/merge_myisam.test:232
select * from t5 where a < 3;
--#
-- source: t/merge_myisam.test:233
drop table t6, t5, t4, t3, t2, t1;
--#
-- source: t/merge_myisam.test:235
CREATE TABLE t1 (  a int(11) NOT NULL default '0',  b int(11) NOT NULL default '0',  PRIMARY KEY  (a,b)) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:236
INSERT INTO t1 VALUES (1,1), (2,1);
--#
-- source: t/merge_myisam.test:237
CREATE TABLE t2 (  a int(11) NOT NULL default '0',  b int(11) NOT NULL default '0',  PRIMARY KEY  (a,b)) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:240
select max(b) from t3 where a = 2;
--#
-- source: t/merge_myisam.test:241
select max(b) from t1 where a = 2;
--#
-- source: t/merge_myisam.test:248
CREATE TABLE t2 (c1 INT NOT NULL);
--#
-- source: t/merge_myisam.test:253
CREATE TEMPORARY TABLE t4 (c1 INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:254
CREATE TEMPORARY TABLE t5 (c1 INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:255
INSERT INTO t4 VALUES (4);
--#
-- source: t/merge_myisam.test:256
INSERT INTO t5 VALUES (5);
--#
-- source: t/merge_myisam.test:259
DROP TABLE t6, t3, t1, t2, t4, t5;
--#
-- source: t/merge_myisam.test:265
create temporary table t1 (a int not null);
--#
-- source: t/merge_myisam.test:266
create temporary table t2 (a int not null);
--#
-- source: t/merge_myisam.test:275
create temporary table t2 (a int not null) engine=myisam;
--#
-- source: t/merge_myisam.test:286
CREATE TEMPORARY TABLE t1 (c1 INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:287
CREATE TEMPORARY TABLE t2 (c1 INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:288
CREATE TABLE t3 (c1 INT NOT NULL);
--#
-- source: t/merge_myisam.test:289
INSERT INTO t3 VALUES (3), (33);
--#
-- source: t/merge_myisam.test:299
INSERT INTO t4 SELECT * FROM t3;
--#
-- source: t/merge_myisam.test:308
SELECT * FROM t4 WHERE c1 < f1();
--#
-- source: t/merge_myisam.test:310
DROP TABLE t4, t3, t2, t1;
--#
-- source: t/merge_myisam.test:316
CREATE TABLE t1 (
  fileset_id tinyint(3) unsigned NOT NULL default '0',
  file_code varchar(32) NOT NULL default '',
  fileset_root_id tinyint(3) unsigned NOT NULL default '0',
  PRIMARY KEY  (fileset_id,file_code),
  KEY files (fileset_id,fileset_root_id)
) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:323
INSERT INTO t1 VALUES (2, '0000000111', 1), (2, '0000000112', 1), (2, '0000000113', 1),
(2, '0000000114', 1), (2, '0000000115', 1), (2, '0000000116', 1), (2, '0000000117', 1),
(2, '0000000118', 1), (2, '0000000119', 1), (2, '0000000120', 1);
--#
-- source: t/merge_myisam.test:334
EXPLAIN SELECT * FROM t2 IGNORE INDEX (files) WHERE fileset_id = 2
AND file_code BETWEEN '0000000115' AND '0000000120' LIMIT 1;
--#
-- source: t/merge_myisam.test:336
EXPLAIN SELECT * FROM t2 WHERE fileset_id = 2
AND file_code BETWEEN '0000000115' AND '0000000120' LIMIT 1;
--#
-- source: t/merge_myisam.test:338
EXPLAIN SELECT * FROM t1 WHERE fileset_id = 2
AND file_code BETWEEN '0000000115' AND '0000000120' LIMIT 1;
--#
-- source: t/merge_myisam.test:340
EXPLAIN SELECT * FROM t2 WHERE fileset_id = 2
AND file_code = '0000000115' LIMIT 1;
--#
-- source: t/merge_myisam.test:348
create table t1 (x int, y int, index xy(x, y));
--#
-- source: t/merge_myisam.test:349
create table t2 (x int, y int, index xy(x, y));
--#
-- source: t/merge_myisam.test:351
insert into t1 values(1, 2);
--#
-- source: t/merge_myisam.test:352
insert into t2 values(1, 3);
--#
-- source: t/merge_myisam.test:353
select * from t3 where x = 1 and y < 5 order by y;
--#
-- source: t/merge_myisam.test:355
select * from t3 where x = 1 and y < 5 order by y desc;
--#
-- source: t/merge_myisam.test:387
create table t2 (
 a double(14,4),
 b varchar(10),
 index (a,b)
) engine=myisam;
--#
-- source: t/merge_myisam.test:393
create table t3 (
 a double(14,4),
 b varchar(10),
 index (a,b)
) engine=myisam;
--#
-- source: t/merge_myisam.test:399
insert into t2 values ( null, '');
--#
-- source: t/merge_myisam.test:400
insert into t2 values ( 9999999999.999, '');
--#
-- source: t/merge_myisam.test:402
select min(a), max(a) from t1;
--#
-- source: t/merge_myisam.test:407
create table t1 (a int,b int,c int, index (a,b,c));
--#
-- source: t/merge_myisam.test:408
create table t2 (a int,b int,c int, index (a,b,c));
--#
-- source: t/merge_myisam.test:411
insert into t1 (a,b,c) values (1,1,0),(1,2,0);
--#
-- source: t/merge_myisam.test:412
insert into t2 (a,b,c) values (1,1,1),(1,2,1);
--#
-- source: t/merge_myisam.test:414
explain select a,b,c from t3 force index (a) where a=1 order by a,b,c;
--#
-- source: t/merge_myisam.test:415
select a,b,c from t3 force index (a) where a=1 order by a,b,c;
--#
-- source: t/merge_myisam.test:418
explain select a,b,c from t3 force index (a) where a=1 order by a desc, b desc, c desc;
--#
-- source: t/merge_myisam.test:419
select a,b,c from t3 force index (a) where a=1 order by a desc, b desc, c desc;
--#
-- source: t/merge_myisam.test:429
CREATE TABLE t1 ( a INT AUTO_INCREMENT PRIMARY KEY, b VARCHAR(10), UNIQUE (b) )
  ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:433
INSERT INTO t2 (b) VALUES (1) ON DUPLICATE KEY UPDATE b=2;
--#
-- source: t/merge_myisam.test:434
INSERT INTO t2 (b) VALUES (1) ON DUPLICATE KEY UPDATE b=3;
--#
-- source: t/merge_myisam.test:435
SELECT b FROM t2;
--#
-- source: t/merge_myisam.test:451
insert t2 select * from t2;
--#
-- source: t/merge_myisam.test:454
insert t3 select * from t1;
--#
-- source: t/merge_myisam.test:457
insert t1 select * from t3;
--#
-- source: t/merge_myisam.test:469
INSERT INTO t1 VALUES(2),(1);
--#
-- source: t/merge_myisam.test:472
SELECT * FROM t2 WHERE a=2;
--#
-- source: t/merge_myisam.test:479
CREATE TABLE t1(a INT) ENGINE=MEMORY;
--#
-- source: t/merge_myisam.test:492
CREATE TABLE t1(a INT, b TEXT);
--#
-- source: t/merge_myisam.test:495
SELECT * FROM tm1;
--#
-- source: t/merge_myisam.test:496
DROP TABLE t1, tm1;
--#
-- source: t/merge_myisam.test:498
CREATE TABLE t1(a SMALLINT, b SMALLINT);
--#
-- source: t/merge_myisam.test:504
CREATE TABLE t1(a SMALLINT, b SMALLINT, KEY(a, b));
--#
-- source: t/merge_myisam.test:510
CREATE TABLE t1(a SMALLINT, b SMALLINT, KEY(b));
--#
-- source: t/merge_myisam.test:520
CREATE TABLE t1(c1 VARCHAR(1));
--#
-- source: t/merge_myisam.test:521
CREATE TABLE m1 LIKE t1;
--#
-- source: t/merge_myisam.test:526
CREATE TABLE t1(c1 VARCHAR(4), c2 TINYINT, c3 TINYINT, c4 TINYINT,
                c5 TINYINT, c6 TINYINT, c7 TINYINT, c8 TINYINT, c9 TINYINT);
--#
-- source: t/merge_myisam.test:536
CREATE TABLE t1 (a VARCHAR(255) CHARACTER SET latin1 COLLATE latin1_german2_ci,
                 b INT, INDEX(a,b));
--#
-- source: t/merge_myisam.test:541
INSERT INTO t1 VALUES ('ss',1);
--#
-- source: t/merge_myisam.test:542
INSERT INTO t2 VALUES ('ss',2),(0xDF,2);
--#
-- source: t/merge_myisam.test:543
SELECT COUNT(*) FROM t3 WHERE a=0xDF AND b=2;
--#
-- source: t/merge_myisam.test:551
create table t1 (b bit(1));
--#
-- source: t/merge_myisam.test:552
create table t2 (b bit(1));
--#
-- source: t/merge_myisam.test:555
drop table tm, t1, t2;
--#
-- source: t/merge_myisam.test:560
create table t1 (a int) insert_method = last engine = merge;
--#
-- source: t/merge_myisam.test:563
create table t2 (a int) engine = myisam;
--#
-- source: t/merge_myisam.test:591
DROP TABLE tm1, t1, t2;
--#
-- source: t/merge_myisam.test:611
CREATE TABLE t1 (id INT NOT NULL, ref INT NOT NULL, INDEX (id)) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:614
INSERT INTO t2 (id, ref) VALUES (1,3), (2,1), (3,2), (4,5), (4,4);
--#
-- source: t/merge_myisam.test:621
SELECT * FROM t3 AS a INNER JOIN t3 AS b USING (id) WHERE a.ref < b.ref;
--#
-- source: t/merge_myisam.test:623
DELETE FROM a USING t3 AS a INNER JOIN t3 AS b USING (id) WHERE a.ref < b.ref;
--#
-- source: t/merge_myisam.test:632
CREATE TABLE m1(a INT) ENGINE=MERGE;
--#
-- source: t/merge_myisam.test:646
CREATE TABLE t1(a INT, KEY(a)) ENGINE=merge;
--#
-- source: t/merge_myisam.test:647
SELECT MAX(a) FROM t1;
--#
-- source: t/merge_myisam.test:654
CREATE TABLE t2(a VARCHAR(10));
--#
-- source: t/merge_myisam.test:661
DROP TABLE t1, t2, m1, m2;
--#
-- source: t/merge_myisam.test:668
create table t1 (c1 int, index(c1));
--#
-- source: t/merge_myisam.test:694
CREATE TABLE t1 (c1 INT, INDEX(c1));
--#
-- source: t/merge_myisam.test:695
CREATE TABLE t2 (c1 INT, INDEX(c1));
--#
-- source: t/merge_myisam.test:728
CREATE TEMPORARY TABLE t1 (c1 INT, INDEX(c1)) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:729
CREATE TEMPORARY TABLE t2 (c1 INT, INDEX(c1)) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:745
CREATE TABLE t4 (c1 INT, INDEX(c1));
--#
-- source: t/merge_myisam.test:880
CREATE TABLE t3 ENGINE=MRG_MYISAM INSERT_METHOD=LAST SELECT * FROM t2;
--#
-- source: t/merge_myisam.test:902
CREATE TABLE t4 LIKE t3;
--#
-- source: t/merge_myisam.test:918
CREATE TEMPORARY TABLE t4 LIKE t3;
--#
-- source: t/merge_myisam.test:929
CREATE TABLE t4 (c1 INT);
--#
-- source: t/merge_myisam.test:931
SELECT * FROM t4 ORDER BY c1;
--#
-- source: t/merge_myisam.test:933
SELECT * FROM t5 ORDER BY c1;
--#
-- source: t/merge_myisam.test:939
SELECT * FROM t3 ORDER BY c1;
--#
-- source: t/merge_myisam.test:957
ALTER TABLE t2 RENAME TO t5;
--#
-- source: t/merge_myisam.test:960
ALTER TABLE t5 RENAME TO t2;
--#
-- source: t/merge_myisam.test:984
ALTER TABLE t3 RENAME TO t5;
--#
-- source: t/merge_myisam.test:987
DROP TABLE t1, t2, t5;
--#
-- source: t/merge_myisam.test:1021
CREATE TABLE t3 (c1 INT, INDEX(c1));
--#
-- source: t/merge_myisam.test:1150
DELETE FROM t4 WHERE c1 = 4;
--#
-- source: t/merge_myisam.test:1154
SELECT @a;
--#
-- source: t/merge_myisam.test:1156
DROP TRIGGER t4_ai;
--#
-- source: t/merge_myisam.test:1173
INSERT INTO t3 VALUES (33);
--#
-- source: t/merge_myisam.test:1176
DROP TRIGGER t3_ai;
--#
-- source: t/merge_myisam.test:1186
DELETE FROM t4 WHERE c1 = 33;
--#
-- source: t/merge_myisam.test:1197
DELETE FROM t4 WHERE c1 = 22;
--#
-- source: t/merge_myisam.test:1269
CREATE TABLE t1 (c1 INT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1270
CREATE TABLE t2 (c1 INT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1295
INSERT INTO t1 (id, grp, id_rev) SELECT id, grp, id_rev FROM t2;
--#
-- source: t/merge_myisam.test:1296
INSERT INTO t2 (id, grp, id_rev) SELECT id, grp, id_rev FROM t1;
--#
-- source: t/merge_myisam.test:1353
CREATE TABLE t1 ( a INT ) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1373
CREATE TABLE t1 (c1 INT, c2 INT) ENGINE= MyISAM;
--#
-- source: t/merge_myisam.test:1374
CREATE TABLE t2 (c1 INT, c2 INT) ENGINE= MyISAM;
--#
-- source: t/merge_myisam.test:1381
INSERT INTO t1 VALUES (0, 0);
--#
-- source: t/merge_myisam.test:1390
CREATE TABLE t1 (c1 INT, KEY(c1));
--#
-- source: t/merge_myisam.test:1412
CREATE TABLE t1 (ID INT) ENGINE=MYISAM;
--#
-- source: t/merge_myisam.test:1434
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE
TABLE_SCHEMA = 'test' and TABLE_NAME='tm1';
--#
-- source: t/merge_myisam.test:1443
CREATE TABLE t1(C1 INT, C2 INT, KEY C1(C1), KEY C2(C2)) ENGINE=MYISAM;
--#
-- source: t/merge_myisam.test:1444
CREATE TABLE t2(C1 INT, C2 INT, KEY C1(C1), KEY C2(C2)) ENGINE=MYISAM;
--#
-- source: t/merge_myisam.test:1445
CREATE TABLE t3(C1 INT, C2 INT, KEY C1(C1), KEY C2(C2)) ENGINE=MYISAM;
--#
-- source: t/merge_myisam.test:1448
INSERT INTO t1 VALUES (1,1), (1,2),(1,3), (1,4);
--#
-- source: t/merge_myisam.test:1449
INSERT INTO t2 VALUES (2,1), (2,2),(2,3), (2,4);
--#
-- source: t/merge_myisam.test:1450
INSERT INTO t3 VALUES (3,1), (3,2),(3,3), (3,4);
--#
-- source: t/merge_myisam.test:1451
EXPLAIN SELECT COUNT(*) FROM t1;
--#
-- source: t/merge_myisam.test:1452
EXPLAIN SELECT COUNT(*) FROM t4;
--#
-- source: t/merge_myisam.test:1459
INSERT INTO t1 VALUES(0),(1),(2),(3),(4);
--#
-- source: t/merge_myisam.test:1463
SELECT CARDINALITY FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA='test' AND TABLE_NAME='m1';
--#
-- source: t/merge_myisam.test:1478
CREATE TABLE t2(a INT, b INT, dummy CHAR(16) DEFAULT '', KEY(a), KEY(b));
--#
-- source: t/merge_myisam.test:1479
INSERT INTO t2(a,b) VALUES
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),
(1,2);
--#
-- source: t/merge_myisam.test:1508
INSERT INTO t3(a,b) VALUES(1,2);
--#
-- source: t/merge_myisam.test:1511
SELECT t3.a FROM t1,t3 WHERE t3.b=2 AND t3.a=1;
--#
-- source: t/merge_myisam.test:1523
create table t1 (
        col1 int(10),
        primary key (col1)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/merge_myisam.test:1532
insert into m1 (col1) values (1);
--#
-- source: t/merge_myisam.test:1536
drop table m1, t1;
--#
-- source: t/merge_myisam.test:1543
CREATE TABLE t1 (c1 INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1545
INSERT INTO m1  VALUES (666);
--#
-- source: t/merge_myisam.test:1548
REPLACE INTO m1 VALUES (666);
--#
-- source: t/merge_myisam.test:1558
INSERT INTO m1 VALUES (666) ON DUPLICATE KEY UPDATE c1=c1+1;
--#
-- source: t/merge_myisam.test:1563
CREATE TABLE t1 (c1 INT, c2 INT, UNIQUE (c1), UNIQUE (c2));
--#
-- source: t/merge_myisam.test:1565
INSERT INTO m1 VALUES (1,2);
--#
-- source: t/merge_myisam.test:1568
INSERT INTO m1 VALUES (3,2);
--#
-- source: t/merge_myisam.test:1569
DROP TABLE m1,t1;
--#
-- source: t/merge_myisam.test:1572
CREATE TABLE t1 (c1 INT, c2 INT, UNIQUE (c1));
--#
-- source: t/merge_myisam.test:1578
INSERT INTO m1 VALUES (1,4);
--#
-- source: t/merge_myisam.test:1586
CREATE TABLE t1 (
        col1 INT(10)
) ENGINE=MyISAM  DEFAULT CHARSET=latin1;
--#
-- source: t/merge_myisam.test:1590
CREATE VIEW v1 as SELECT * FROM t1;
--#
-- source: t/merge_myisam.test:1607
CREATE TABLE t1(c1 INT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1627
DROP TABLE IF EXISTS m1,t1;
--#
-- source: t/merge_myisam.test:1630
CREATE TABLE t1(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1631
CREATE TABLE t2(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1632
CREATE TABLE t3(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1633
CREATE TABLE t4(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1634
CREATE TABLE t5(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1635
CREATE TABLE t6(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1636
CREATE TABLE t7(a int)engine=myisam;
--#
-- source: t/merge_myisam.test:1638
SELECT 1 FROM m1;
--#
-- source: t/merge_myisam.test:1641
DROP TABLE m1,t1,t2,t3,t4,t5,t6,t7;
--#
-- source: t/merge_myisam.test:1649
CREATE TABLE t2(a int);
--#
-- source: t/merge_myisam.test:1654
DROP TRIGGER tr1;
--#
-- source: t/merge_myisam.test:1663
CREATE TABLE `test/1`.`t/1`(a INT);
--#
-- source: t/merge_myisam.test:1670
SELECT * FROM `test/1`.m1;
--#
-- source: t/merge_myisam.test:1672
DROP TABLE `test/1`.m1;
--#
-- source: t/merge_myisam.test:1673
DROP TABLE `test/1`.`t/1`;
--#
-- source: t/merge_myisam.test:1675
CREATE TEMPORARY TABLE `test/1`.`t/1`(a INT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1694
CREATE TABLE t1 (a INT) ENGINE=MYISAM;
--#
-- source: t/merge_myisam.test:1697
CREATE TABLE t2 (b INT NOT NULL,c INT,d INT,e BLOB NOT NULL,
KEY idx0 (d, c)) ENGINE=MERGE;
--#
-- source: t/merge_myisam.test:1700
EXPLAIN SELECT * FROM t1 NATURAL RIGHT JOIN
t2 WHERE b SOUNDS LIKE e AND d = 1;
--#
-- source: t/merge_myisam.test:1709
DROP TABLE IF EXISTS m1, t1;
--#
-- source: t/merge_myisam.test:1714
CREATE TABLE t1 (c1 INT) ENGINE=MYISAM;
--#
-- source: t/merge_myisam.test:1743
CREATE TABLE t1 (f1 BIGINT) ENGINE = MyISAM;
--#
-- source: t/merge_myisam.test:1769
CREATE TEMPORARY TABLE t1 (f1 BIGINT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1792
drop table if exists t_parent;
--#
-- source: t/merge_myisam.test:1819
prepare stmt from @a;
--#
-- source: t/merge_myisam.test:1844
drop table t_parent;
--#
-- source: t/merge_myisam.test:1862
DATA DIRECTORY='$MYSQLTEST_VARDIR/tmp'
  INDEX DIRECTORY='$MYSQLTEST_VARDIR/tmp';
--#
-- source: t/merge_myisam.test:1873
INSERT INTO mysql_test1.t2 VALUES (2);
--#
-- source: t/merge_myisam.test:1876
DROP TABLE t1, mysql_test1.t2, m1;
--#
-- source: t/merge_myisam.test:1883
INSERT INTO t1 (c1) VALUES (1);
--#
-- source: t/merge_myisam.test:1886
INSERT INTO t3 (c1) VALUES (1);
--#
-- source: t/merge_myisam.test:1888
CREATE VIEW v1 AS SELECT foo.c1 c1, f1() c2, bar.c1 c3, f1() c4
                    FROM tm1 foo, tm1 bar, t3;
--#
-- source: t/merge_myisam.test:1893
DROP TABLE tm1, t1, t2, t3;
--#
-- source: t/merge_myisam.test:1897
CREATE TEMPORARY TABLE t1 (c1 INT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1898
CREATE TEMPORARY TABLE t2 (c1 INT) ENGINE=MyISAM;
--#
-- source: t/merge_myisam.test:1902
INSERT INTO tm1 (c1) VALUES (1);
--#
-- source: t/merge_myisam.test:1903
SELECT f1() FROM (SELECT 1) AS c1;
--#
-- source: t/merge_myisam.test:1910
CREATE FUNCTION f1() RETURNS INT
BEGIN
  CREATE TEMPORARY TABLE t1 (c1 INT) ENGINE=MyISAM;
  CREATE TEMPORARY TABLE t2 (c1 INT) ENGINE=MyISAM;
  CREATE TEMPORARY TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1,t2);
  INSERT INTO t1 (c1) VALUES (1);
  RETURN (SELECT MAX(c1) FROM tm1);
END|
DELIMITER ;|
SELECT f1() FROM (SELECT 1 UNION SELECT 1) c1;
DROP FUNCTION f1;
DROP TABLE tm1, t1, t2;

CREATE TEMPORARY TABLE t1 (c1 INT);
INSERT INTO t1 (c1) VALUES (1);
CREATE TEMPORARY TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1);
DELIMITER;
--#
-- source: t/merge_myisam.test:1949
CREATE FUNCTION f1() RETURNS INT
BEGIN
  INSERT INTO tm1 VALUES (1);
  RETURN (SELECT MAX(c1) FROM tm1);
END|
DELIMITER ;|
CREATE TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1) INSERT_METHOD=LAST;
SELECT f1();
DROP FUNCTION f1;
DROP TABLE tm1, t1;



CREATE TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1) INSERT_METHOD=LAST;
LOCK TABLE tm1 WRITE;
INSERT INTO tm1 VALUES (1);
SELECT * FROM tm1;
UNLOCK TABLES;
DROP TABLE tm1, t1;



DELIMITER;
--#
-- source: t/merge_myisam.test:1974
CREATE FUNCTION f1() RETURNS INT
BEGIN
  INSERT INTO tm1 VALUES (1);
  RETURN (SELECT MAX(c1) FROM tm1);
END|
DELIMITER ;|
CREATE TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1) INSERT_METHOD=LAST;
LOCK TABLE tm1 WRITE;
SELECT f1();
UNLOCK TABLES;
DROP FUNCTION f1;
DROP TABLE tm1, t1;





CREATE TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TABLE t2 (c1 INT) ENGINE=MyISAM;
CREATE TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1) INSERT_METHOD=LAST;
CREATE TRIGGER t2_ai AFTER INSERT ON t2
  FOR EACH ROW INSERT INTO tm1 VALUES(11);
LOCK TABLE t2 WRITE;
INSERT INTO t2 VALUES (2);
SELECT * FROM tm1;
SELECT * FROM t2;
UNLOCK TABLES;
DROP TRIGGER t2_ai;
DROP TABLE tm1, t1, t2;



CREATE TEMPORARY TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TEMPORARY TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1)
  INSERT_METHOD=LAST;
INSERT INTO tm1 VALUES (1);
SELECT * FROM tm1;
DROP TABLE tm1, t1;



DELIMITER;
--#
-- source: t/merge_myisam.test:2017
CREATE FUNCTION f1() RETURNS INT
BEGIN
  INSERT INTO tm1 VALUES (1);
  RETURN (SELECT MAX(c1) FROM tm1);
END|
DELIMITER ;|
CREATE TEMPORARY TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TEMPORARY TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1)
  INSERT_METHOD=LAST;
SELECT f1();
DROP FUNCTION f1;
DROP TABLE tm1, t1;



CREATE TEMPORARY TABLE t1 (c1 INT) ENGINE=MyISAM;
CREATE TEMPORARY TABLE tm1 (c1 INT) ENGINE=MRG_MYISAM UNION=(t1)
  INSERT_METHOD=LAST;
CREATE TABLE t9 (c1 INT) ENGINE=MyISAM;
LOCK TABLE t9 WRITE;
INSERT INTO tm1 VALUES (1);
SELECT * FROM tm1;
UNLOCK TABLES;
DROP TABLE tm1, t1, t9;



DELIMITER;
--#
-- source: t/metadata.test:13
select 1, 1.0, -1, "hello", NULL;
--#
-- source: t/metadata.test:17
select a b, b c from t1 as t2;
--#
-- source: t/metadata.test:24
CREATE TABLE t1 (id tinyint(3) default NULL, data varchar(255) default NULL);
--#
-- source: t/metadata.test:25
INSERT INTO t1 VALUES (1,'male'),(2,'female');
--#
-- source: t/metadata.test:26
CREATE TABLE t2 (id tinyint(3) unsigned default NULL, data char(3) default '0');
--#
-- source: t/metadata.test:27
INSERT INTO t2 VALUES (1,'yes'),(2,'no');
--#
-- source: t/metadata.test:29
select t1.id, t1.data, t2.data from t1, t2 where t1.id = t2.id;
--#
-- source: t/metadata.test:30
select t1.id, t1.data, t2.data from t1, t2 where t1.id = t2.id order by t1.id;
--#
-- source: t/metadata.test:31
select t1.id from t1 union select t2.id from t2;
--#
-- source: t/metadata.test:37
create table t1 ( a int, b varchar(30), primary key(a));
--#
-- source: t/metadata.test:38
insert into t1 values (1,'one');
--#
-- source: t/metadata.test:39
insert into t1 values (2,'two');
--#
-- source: t/metadata.test:41
select @arg00 FROM t1 where a=1 union distinct select 1 FROM t1 where a=1;
--#
-- source: t/metadata.test:42
select * from (select @arg00) aaa;
--#
-- source: t/metadata.test:43
select 1 union select 1;
--#
-- source: t/metadata.test:44
select * from (select 1 union select 1) aaa;
--#
-- source: t/metadata.test:54
create table t1 (i int);
insert into t1 values (1),(2),(3);
select * from t1 where i = 2;
drop table t1;//
delimiter ;//
--disable_info




--enable_metadata
select a.* from (select 2147483648 as v_large) a;
select a.* from (select 214748364 as v_small) a;
--disable_metadata






CREATE TABLE t1 (c1 CHAR(1));
CREATE TABLE t2 (c2 CHAR(1));
CREATE VIEW v1 AS SELECT t1.c1 FROM t1;
CREATE VIEW v2 AS SELECT t2.c2 FROM t2;
INSERT INTO t1 VALUES ('1'), ('2'), ('3');
INSERT INTO t2 VALUES ('1'), ('2'), ('3'), ('2');

--enable_metadata
--skip_if_hypergraph  
SELECT v1.c1 FROM v1 JOIN t2 ON c1=c2 ORDER BY 1;
--sorted_result
SELECT v1.c1, v2.c2 FROM v1 JOIN v2 ON c1=c2;
--skip_if_hypergraph  
SELECT v1.c1, v2.c2 FROM v1 JOIN v2 ON c1=c2 GROUP BY v1.c1;
--skip_if_hypergraph  
SELECT v1.c1, v2.c2 FROM v1 JOIN v2 ON c1=c2 GROUP BY v1.c1 ORDER BY v2.c2;
--disable_metadata

DROP VIEW v1,v2;
DROP TABLE t1,t2;






CREATE TABLE t1 (i INT, d DATE);
INSERT INTO t1 VALUES (1, '2008-01-01'), (2, '2008-01-02'), (3, '2008-01-03');

--skip_if_hypergraph   
--enable_metadata
--sorted_result
SELECT COALESCE(d, d), IFNULL(d, d), IF(i, d, d),
       CASE i WHEN i THEN d ELSE d END, GREATEST(d, d), LEAST(d, d)
  FROM t1 ORDER BY RAND(); 
--disable_metadata

DROP TABLE t1;

--echo 
--echo 
--echo 

CREATE TABLE t1 (f1 INT);
CREATE VIEW v1 AS SELECT f1 FROM t1;
--enable_metadata
SELECT f1 FROM v1 va;
--disable_metadata

DROP VIEW v1;
DROP TABLE t1;

--echo End of 5.0 tests




create table t1(

bool_col bool,
boolean_col boolean,
bit_col bit(5),
tiny tinyint,
tiny_uns tinyint unsigned,
small smallint,
small_uns smallint unsigned,
medium mediumint,
medium_uns mediumint unsigned,
int_col int,
int_col_uns int unsigned,
big bigint,
big_uns bigint unsigned,
decimal_col decimal(10,5),

numeric_col numeric(10),
fixed_col fixed(10),
dec_col dec(10),
decimal_col_uns decimal(10,5) unsigned,
fcol float,
fcol_uns float unsigned,
dcol double,
double_precision_col double precision,
dcol_uns double unsigned,

date_col date,
time_col time,
timestamp_col timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
year_col year,
datetime_col datetime,

char_col char(5),
varchar_col varchar(10),
binary_col binary(10),
varbinary_col varbinary(10),
tinyblob_col tinyblob,
blob_col blob,
mediumblob_col mediumblob,
longblob_col longblob,
text_col text,
mediumtext_col mediumtext,
longtext_col longtext,
enum_col enum("A","B","C"),
set_col set("F","E","D")
);

--enable_metadata
select * from t1;
--disable_metadata

drop table t1;


--echo 
--echo 
--echo 
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
CREATE TABLE t1 (
  t6 TIME(6), t5 TIME(5), t4 TIME(4),
  t3 TIME(3), t2 TIME(2), t1 TIME(1),
  t0 TIME,
  dt6 DATETIME(6), dt5 DATETIME(5), dt4 DATETIME(4),
  dt3 DATETIME(3), dt2 DATETIME(2), dt1 DATETIME(1),
  dt0 DATETIME,
  ts6 TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6),
  ts5 TIMESTAMP(5) NOT NULL DEFAULT '0000-00-00 00:00:00', 
  ts4 TIMESTAMP(4) NOT NULL DEFAULT '0000-00-00 00:00:00',
  ts3 TIMESTAMP(3) NOT NULL DEFAULT '0000-00-00 00:00:00',
  ts2 TIMESTAMP(2) NOT NULL DEFAULT '0000-00-00 00:00:00',
  ts1 TIMESTAMP(1) NOT NULL DEFAULT '0000-00-00 00:00:00',
  ts0 TIMESTAMP NOT NULL DEFAULT '0000-00-00 00:00:00'
);
--enable_metadata
SELECT * FROM t1;
--disable_metadata
DROP TABLE t1;
SET sql_mode = default;

--echo 
--echo 
--echo 

CREATE TABLE t1 (f1 INTEGER, f2 CHAR(1));
INSERT INTO t1 VALUES (10, 'A');
CREATE VIEW v1 AS SELECT f1, f2 FROM t1;
CREATE VIEW v2 AS SELECT DISTINCT f1 FROM t1;

--enable_metadata
SELECT * FROM (SELECT f1 FROM t1) AS dt;
SELECT * FROM (SELECT f1 FROM (SELECT f1 FROM t1) AS dt1) AS dt2;
SELECT *
FROM (SELECT t1.f1 AS a, t2.f1 AS b, t1.f1+t2.f1 AS d FROM t1 JOIN t1 AS t2) AS dt;
SELECT * FROM (SELECT DISTINCT f1 FROM t1) AS dt;
SELECT * FROM (SELECT DISTINCT t1.f1+t2.f1 AS d FROM t1 JOIN t1 AS t2) AS dt;
SELECT * FROM v1;
SELECT * FROM v2;
SELECT * FROM (SELECT * FROM v1) AS dt;
SELECT * FROM (SELECT * FROM v2) AS dt;
--disable_metadata

DROP VIEW v1,v2;
DROP TABLE t1;

--echo 

--echo 

create table t(a int);
create view v as select a as d, 2*a as two from t;

--enable_metadata
select a as d from t limit 1;

select * from (select a as d, 2*a as two from t) dt;
select d, two from (select a as d, 2*a as two from t) dt;
select d as e, two as f from (select a as d, 2*a as two from t) dt;

select * from v;
select d, two from v;
select d as e, two as f from v;

set optimizer_switch="derived_merge=off";

select * from (select a as d, 2*a as two from t) dt;
select d from (select a as d, 2*a as two from t) dt;
select d as e from (select a as d, 2*a as two from t) dt;

select * from v;
select d, two from v;
select d as e, two as f from v;

--disable_metadata
set optimizer_switch=default;
drop view v;
drop table t;

--echo 
--echo 
--echo 
CREATE TABLE test (
    id INT NOT NULL,
    col VARCHAR(255) DEFAULT NULL
);

INSERT INTO test (id, col) VALUES (1, 'test1'), (2, 'test2');

--echo 
--enable_metadata
SELECT col FROM test GROUP BY col;
--disable_metadata
DROP TABLE test;
--#
-- source: t/metadata_myisam.test:14
create table t1 (id int(10)) ENGINE=MyISAM;
--#
-- source: t/metadata_myisam.test:16
CREATE  VIEW v1 AS select t1.id as id from t1;
--#
-- source: t/metadata_myisam.test:17
CREATE  VIEW v2 AS select t1.id as renamed from t1;
--#
-- source: t/metadata_myisam.test:18
CREATE  VIEW v3 AS select t1.id + 12 as renamed from t1;
--#
-- source: t/metadata_myisam.test:19
select * from v1 group by id limit 1;
--#
-- source: t/metadata_myisam.test:20
select * from v1 group by id limit 0;
--#
-- source: t/metadata_myisam.test:21
select * from v1 where id=1000 group by id;
--#
-- source: t/metadata_myisam.test:22
select * from v1 where id=1 group by id;
--#
-- source: t/metadata_myisam.test:23
select * from v2 where renamed=1 group by renamed;
--#
-- source: t/metadata_myisam.test:24
select * from v3 where renamed=1 group by renamed;
--#
-- source: t/metadata_myisam.test:26
drop view v1,v2,v3;
--#
-- source: t/multi_plugin_load_add.test:10
SELECT PLUGIN_NAME, PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME IN ('test_plugin_server', 'qa_auth_server')
  ORDER BY 1;
--#
-- source: t/multi_plugin_load_add.test:13
SELECT * FROM mysql.plugin ORDER BY name;
--#
-- source: t/multi_statement.test:8
select 2;
select 3;
select 4||||
delimiter 'abcd'||||
select 5;
select 6;
select 50, 'abc';'abcd'
select "abcd'";'abcd'select "'abcd";'abcd'
select 5'abcd'
delimiter ;'abcd'
select 'finish';



flush status;
delimiter;
--#
-- source: t/multi_statement.test:24
create table t1 (i int);
insert into t1 values (1);
select * from t1 where i = 1;
insert into t1 values (2),(3),(4);
select * from t1 where i = 2;
select * from t1 where i = 3||||
show status like 'Slow_queries'||||
drop table t1||||

delimiter ;||||
--#
-- source: t/multi_update.test:52
select count(*) from t1 where id1 > 95;
--#
-- source: t/multi_update.test:53
select count(*) from t2 where id2 > 95;
--#
-- source: t/multi_update.test:54
select count(*) from t3 where id3 > 95;
--#
-- source: t/multi_update.test:56
update t1,t2,t3 set t1.t="aaa", t2.t="bbb", t3.t="cc" where  t1.id1 = t2.id2 and t2.id2 = t3.id3  and t1.id1 > 90;
--#
-- source: t/multi_update.test:57
select count(*) from t1 where t = "aaa";
--#
-- source: t/multi_update.test:58
select count(*) from t1 where id1 > 90;
--#
-- source: t/multi_update.test:59
select count(*) from t2 where t = "bbb";
--#
-- source: t/multi_update.test:60
select count(*) from t2 where id2 > 90;
--#
-- source: t/multi_update.test:61
select count(*) from t3 where t = "cc";
--#
-- source: t/multi_update.test:62
select count(*) from t3 where id3 > 90;
--#
-- source: t/multi_update.test:71
delete t1, t2, t3  from t1,t2,t3 where t1.id1 = t2.id2 and t2.id2 = t3.id3  and t1.id1 > 5;
--#
-- source: t/multi_update.test:72
select count(*) from t1 where id1 > 5;
--#
-- source: t/multi_update.test:73
select count(*) from t2 where id2 > 5;
--#
-- source: t/multi_update.test:74
select count(*) from t3 where id3 > 5;
--#
-- source: t/multi_update.test:76
delete from t1, t2, t3  using t1,t2,t3 where t1.id1 = t2.id2 and t2.id2 = t3.id3  and t1.id1 > 0;
--#
-- source: t/multi_update.test:79
select count(*) from t1 where id1;
--#
-- source: t/multi_update.test:80
select count(*) from t2 where id2;
--#
-- source: t/multi_update.test:81
select count(*) from t3 where id3;
--#
-- source: t/multi_update.test:84
create table t1(id1 int not null  primary key, t varchar(100)) pack_keys = 1;
--#
-- source: t/multi_update.test:85
create table t2(id2 int not null, t varchar(100), index(id2)) pack_keys = 1;
--#
-- source: t/multi_update.test:100
delete t1  from t1,t2 where t1.id1 = t2.id2 and t1.id1 > 500;
--#
-- source: t/multi_update.test:103
CREATE TABLE t1 (
  id int(11) NOT NULL default '0',
  name varchar(10) default NULL,
  PRIMARY KEY  (id)
);
--#
-- source: t/multi_update.test:108
INSERT INTO t1 VALUES (1,'aaa'),(2,'aaa'),(3,'aaa');
--#
-- source: t/multi_update.test:109
CREATE TABLE t2 (
  id int(11) NOT NULL default '0',
  name varchar(10) default NULL,
  PRIMARY KEY  (id)
);
--#
-- source: t/multi_update.test:114
INSERT INTO t2 VALUES (2,'bbb'),(3,'bbb'),(4,'bbb');
--#
-- source: t/multi_update.test:115
CREATE TABLE t3 (
  id int(11) NOT NULL default '0',
  mydate datetime default NULL,
  PRIMARY KEY  (id)
);
--#
-- source: t/multi_update.test:120
INSERT INTO t3 VALUES (1,'2002-02-04 00:00:00'),(3,'2002-05-12 00:00:00'),(5,'2002-05-12 00:00:00'),(6,'2002-06-22
00:00:00'),(7,'2002-07-22 00:00:00');
--#
-- source: t/multi_update.test:122
delete t1,t2,t3 from t1,t2,t3 where to_days(now())-to_days(t3.mydate)>=30 and t3.id=t1.id and t3.id=t2.id;
--#
-- source: t/multi_update.test:126
CREATE TABLE IF NOT EXISTS `t1` (
  `id` int(11) NOT NULL auto_increment,
  `tst` text,
  `tst1` text,
  PRIMARY KEY  (`id`)
);
--#
-- source: t/multi_update.test:133
CREATE TABLE IF NOT EXISTS `t2` (
  `ID` int(11) NOT NULL auto_increment,
  `ParId` int(11) default NULL,
  `tst` text,
  `tst1` text,
  PRIMARY KEY  (`ID`),
  KEY `IX_ParId_t2` (`ParId`),
  FOREIGN KEY (`ParId`) REFERENCES `t1` (`id`)
);
--#
-- source: t/multi_update.test:143
INSERT INTO t1(tst,tst1) VALUES("MySQL","MySQL AB"), ("MSSQL","Microsoft"), ("ORACLE","ORACLE");
--#
-- source: t/multi_update.test:145
INSERT INTO t2(ParId) VALUES(1), (2), (3);
--#
-- source: t/multi_update.test:149
UPDATE t2, t1 SET t2.tst = t1.tst, t2.tst1 = t1.tst1 WHERE t2.ParId = t1.Id;
--#
-- source: t/multi_update.test:152
drop table t2, t1 ;
--#
-- source: t/multi_update.test:154
create table t1 (n numeric(10));
--#
-- source: t/multi_update.test:155
create table t2 (n numeric(10));
--#
-- source: t/multi_update.test:156
insert into t2 values (1),(2),(4),(8),(16),(32);
--#
-- source: t/multi_update.test:157
select * from t2 left outer join t1  using (n);
--#
-- source: t/multi_update.test:158
delete  t1,t2 from t2 left outer join t1  using (n);
--#
-- source: t/multi_update.test:160
drop table t1,t2 ;
--#
-- source: t/multi_update.test:166
create table t1 (n int(10) not null primary key, d int(10));
--#
-- source: t/multi_update.test:167
create table t2 (n int(10) not null primary key, d int(10));
--#
-- source: t/multi_update.test:169
insert into t2 values(1,10),(2,20);
--#
-- source: t/multi_update.test:174
UPDATE t1,t2 SET t1.d=t2.d,t2.d=30 WHERE t1.n=t2.n;
--#
-- source: t/multi_update.test:175
UPDATE t1,t2 SET t1.d=t2.d WHERE t1.n=t2.n;
--#
-- source: t/multi_update.test:193
create table t1 (n int(10), d int(10));
--#
-- source: t/multi_update.test:194
create table t2 (n int(10), d int(10));
--#
-- source: t/multi_update.test:202
create table t1 (n int(10) not null primary key, d int(10), t timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/multi_update.test:203
create table t2 (n int(10) not null primary key, d int(10), t timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP);
--#
-- source: t/multi_update.test:204
insert into t1(n,d) values(1,1);
--#
-- source: t/multi_update.test:205
insert into t2(n,d) values(1,10),(2,20);
--#
-- source: t/multi_update.test:208
select n,d,unix_timestamp(t) from t1;
--#
-- source: t/multi_update.test:209
select n,d,unix_timestamp(t) from t2;
--#
-- source: t/multi_update.test:211
UPDATE t1,t2 SET 1=2 WHERE t1.n=t2.n;
--#
-- source: t/multi_update.test:217
insert into t1 values(1,1), (3,3);
--#
-- source: t/multi_update.test:219
UPDATE t2 left outer join t1 on t1.n=t2.n  SET t1.d=t2.d;
--#
-- source: t/multi_update.test:225
insert into t1 values(1,1),(1,2);
--#
-- source: t/multi_update.test:235
insert into t1 values(1,1),(3,2);
--#
-- source: t/multi_update.test:236
insert into t2 values(1,10),(1,20);
--#
-- source: t/multi_update.test:246
UPDATE t1 a ,t2 b SET a.d=b.d,b.d=30 WHERE a.n=b.n;
--#
-- source: t/multi_update.test:251
DELETE a, b  FROM t1 a,t2 b where a.n=b.n;
--#
-- source: t/multi_update.test:258
CREATE TABLE t1 ( broj int(4) unsigned NOT NULL default '0',  naziv char(25) NOT NULL default 'NEPOZNAT',  PRIMARY KEY  (broj));
--#
-- source: t/multi_update.test:259
INSERT INTO t1 VALUES (1,'jedan'),(2,'dva'),(3,'tri'),(4,'xxxxxxxxxx'),(5,'a'),(10,''),(11,''),(12,''),(13,'');
--#
-- source: t/multi_update.test:260
CREATE TABLE t2 ( broj int(4) unsigned NOT NULL default '0',  naziv char(25) NOT NULL default 'NEPOZNAT',  PRIMARY KEY  (broj));
--#
-- source: t/multi_update.test:261
INSERT INTO t2 VALUES (1,'jedan'),(2,'dva'),(3,'tri'),(4,'xxxxxxxxxx'),(5,'a');
--#
-- source: t/multi_update.test:262
CREATE TABLE t3 ( broj int(4) unsigned NOT NULL default '0',  naziv char(25) NOT NULL default 'NEPOZNAT',  PRIMARY KEY  (broj));
--#
-- source: t/multi_update.test:263
INSERT INTO t3 VALUES (1,'jedan'),(2,'dva');
--#
-- source: t/multi_update.test:264
update t1,t2 set t1.naziv="aaaa" where t1.broj=t2.broj;
--#
-- source: t/multi_update.test:265
update t1,t2,t3 set t1.naziv="bbbb", t2.naziv="aaaa" where t1.broj=t2.broj and t2.broj=t3.broj;
--#
-- source: t/multi_update.test:272
CREATE TABLE t1 (a int not null primary key, b int not null, key (b));
--#
-- source: t/multi_update.test:273
CREATE TABLE t2 (a int not null primary key, b int not null, key (b));
--#
-- source: t/multi_update.test:274
INSERT INTO t1 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: t/multi_update.test:275
INSERT INTO t2 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: t/multi_update.test:278
update t1,t2 set t1.a=t1.a+100;
--#
-- source: t/multi_update.test:283
update t1,t2 set t1.a=t1.a+100 where t1.a=101;
--#
-- source: t/multi_update.test:288
update t1,t2 set t1.b=t1.b+10 where t1.b=2;
--#
-- source: t/multi_update.test:293
update t1,t2 set t1.b=t1.b+2,t2.b=t1.b+10 where t1.b between 3 and 5 and t2.a=t1.a-100;
--#
-- source: t/multi_update.test:307
update t1,t2 set t1.b=t2.b, t1.a=t2.a where t1.a=t2.a and not exists (select * from t2 where t2.a > 10);
--#
-- source: t/multi_update.test:310
CREATE TABLE t3 (  KEY1 varchar(50) NOT NULL default '',  PARAM_CORR_DISTANCE_RUSH double default NULL,  PARAM_CORR_DISTANCE_GEM double default NULL,  PARAM_AVG_TARE double default NULL,  PARAM_AVG_NB_DAYS double default NULL,  PARAM_DEFAULT_PROP_GEM_SRVC varchar(50) default NULL,  PARAM_DEFAULT_PROP_GEM_NO_ETIK varchar(50) default NULL,  PARAM_SCENARIO_COSTS varchar(50) default NULL,  PARAM_DEFAULT_WAGON_COST double default NULL,  tmp int(11) default NULL,  PRIMARY KEY  (KEY1));
--#
-- source: t/multi_update.test:311
INSERT INTO t3 VALUES ('A',1,1,22,3.2,'R','R','BASE2',0.24,NULL);
--#
-- source: t/multi_update.test:312
create table t1 (A varchar(1));
--#
-- source: t/multi_update.test:313
insert into t1 values  ("A") ,("B"),("C"),("D");
--#
-- source: t/multi_update.test:314
create table t2(Z varchar(15));
--#
-- source: t/multi_update.test:315
insert into t2(Z)  select concat(a.a,b.a,c.a,d.a) from t1 as a, t1 as b, t1 as c, t1 as d;
--#
-- source: t/multi_update.test:316
update t2,t3 set Z =param_scenario_costs;
--#
-- source: t/multi_update.test:321
insert into t2 values (1,1), (3,1);
--#
-- source: t/multi_update.test:322
update t1 left join t2  on t1.a=t2.a set t1.b=2, t2.b=2 where t1.b=1 and t2.b=1 or t2.a is NULL;
--#
-- source: t/multi_update.test:323
select t1.a, t1.b,t2.a, t2.b from t1 left join t2  on t1.a=t2.a where t1.b=1 and t2.b=1 or t2.a is NULL;
--#
-- source: t/multi_update.test:330
create table t1 (a int not null auto_increment primary key, b int not null);
--#
-- source: t/multi_update.test:331
insert into t1 (b) values (1),(2),(3),(4);
--#
-- source: t/multi_update.test:332
update t1, t1 as t2 set t1.b=t2.b+1 where t1.a=t2.a;
--#
-- source: t/multi_update.test:338
create table t1(id1 smallint(5), field char(5));
--#
-- source: t/multi_update.test:339
create table t2(id2 smallint(5), field char(5));
--#
-- source: t/multi_update.test:341
insert into t1 values (1, 'a'), (2, 'aa');
--#
-- source: t/multi_update.test:342
insert into t2 values (1, 'b'), (2, 'bb');
--#
-- source: t/multi_update.test:347
update t2 inner join t1 on t1.id1=t2.id2
  set t2.field=t1.field
  where 0=1;
--#
-- source: t/multi_update.test:350
update t2, t1 set t2.field=t1.field
  where t1.id1=t2.id2 and 0=1;
--#
-- source: t/multi_update.test:353
delete t1, t2 from t2 inner join t1 on t1.id1=t2.id2
  where 0=1;
--#
-- source: t/multi_update.test:355
delete t1, t2 from t2,t1
  where t1.id1=t2.id2 and 0=1;
--#
-- source: t/multi_update.test:366
DELETE t1 FROM t1, t2 AS t3;
--#
-- source: t/multi_update.test:367
DELETE t4 FROM t1, t1 AS t4;
--#
-- source: t/multi_update.test:368
DELETE t3 FROM t1 AS t3, t1 AS t4;
--#
-- source: t/multi_update.test:370
DELETE t1 FROM t1 AS t3, t2 AS t4;
--#
-- source: t/multi_update.test:371
INSERT INTO t1 values (1),(2);
--#
-- source: t/multi_update.test:372
INSERT INTO t2 values (1),(2);
--#
-- source: t/multi_update.test:373
DELETE t1 FROM t1 AS t2, t2 AS t1 where t1.a=t2.a and t1.a=1;
--#
-- source: t/multi_update.test:376
DELETE t2 FROM t1 AS t2, t2 AS t1 where t1.a=t2.a and t1.a=2;
--#
-- source: t/multi_update.test:384
create table `t1` (`p_id` int(10) unsigned NOT NULL auto_increment, `p_code` varchar(20) NOT NULL default '', `p_active` tinyint(1) unsigned NOT NULL default '1', PRIMARY KEY (`p_id`) );
--#
-- source: t/multi_update.test:385
create table `t2` (`c2_id` int(10) unsigned NOT NULL auto_increment, `c2_p_id` int(10) unsigned NOT NULL default '0', `c2_note` text NOT NULL, `c2_active` tinyint(1) unsigned NOT NULL default '1', PRIMARY KEY (`c2_id`), KEY `c2_p_id` (`c2_p_id`) );
--#
-- source: t/multi_update.test:386
insert into t1 values (0,'A01-Comp',1);
--#
-- source: t/multi_update.test:387
insert into t1 values (0,'B01-Comp',1);
--#
-- source: t/multi_update.test:388
insert into t2 values (0,1,'A Note',1);
--#
-- source: t/multi_update.test:389
update t1 left join t2 on p_id = c2_p_id set c2_note = 'asdf-1' where p_id = 2;
--#
-- source: t/multi_update.test:403
create table mysqltest.t1 (a int, b int, primary key (a));
--#
-- source: t/multi_update.test:404
create table mysqltest.t2 (a int, b int, primary key (a));
--#
-- source: t/multi_update.test:405
create table mysqltest.t3 (a int, b int, primary key (a));
--#
-- source: t/multi_update.test:411
update t1, t2 set t1.b=1 where t1.a=t2.a;
--#
-- source: t/multi_update.test:412
update t1, t2 set t1.b=(select t3.b from t3 where t1.a=t3.a) where t1.a=t2.a;
--#
-- source: t/multi_update.test:425
create table t1 (a int, primary key (a));
--#
-- source: t/multi_update.test:426
create table t2 (a int, primary key (a));
--#
-- source: t/multi_update.test:427
create table t3 (a int, primary key (a));
--#
-- source: t/multi_update.test:429
delete t1,t3 from t1,t2 where t1.a=t2.a and t2.a=(select t3.a from t3 where t1.a=t3.a);
--#
-- source: t/multi_update.test:435
create table t1 (col1 int);
--#
-- source: t/multi_update.test:436
create table t2 (col1 int);
--#
-- source: t/multi_update.test:438
update t1,t2 set t1.col1 = (select max(col1) from t1) where t1.col1 = t2.col1;
--#
-- source: t/multi_update.test:440
delete t1 from t1,t2 where t1.col1 < (select max(col1) from t1) and t1.col1 = t2.col1;
--#
-- source: t/multi_update.test:445
create table t1 (
  aclid bigint not null primary key,
  status tinyint(1) not null
) engine = innodb;
--#
-- source: t/multi_update.test:450
create table t2 (
  refid bigint not null primary key,
  aclid bigint, index idx_acl(aclid)
) engine = innodb;
--#
-- source: t/multi_update.test:455
insert into t2 values(1,null);
--#
-- source: t/multi_update.test:456
delete t2, t1 from t2 left join t1 on (t2.aclid=t1.aclid) where t2.refid='1';
--#
-- source: t/multi_update.test:465
delete from t1,t2 using t1,t2 where t1.a=(select a from t1);
--#
-- source: t/multi_update.test:473
create table t1 ( c char(8) not null ) engine=innodb;
--#
-- source: t/multi_update.test:476
insert into t1 values ('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7'),('8'),('9');
--#
-- source: t/multi_update.test:477
insert into t1 values ('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: t/multi_update.test:479
alter table t1 add b char(8) not null;
--#
-- source: t/multi_update.test:480
alter table t1 add a char(8) not null;
--#
-- source: t/multi_update.test:482
update t1 set a=c, b=c;
--#
-- source: t/multi_update.test:487
delete t1,t2 from t2,t1 where t1.a<'B' and t2.b=t1.b;
--#
-- source: t/multi_update.test:517
insert into t1 values (1, 2), (2, 3), (3, 4);
--#
-- source: t/multi_update.test:519
insert into t2 values (10), (20), (30);
--#
-- source: t/multi_update.test:520
create view v1 as select a as b, a/10 as a from t2;
--#
-- source: t/multi_update.test:568
create table t1 (i1 int, i2 int, i3 int);
--#
-- source: t/multi_update.test:569
create table t2 (id int, c1 varchar(20), c2 varchar(20));
--#
-- source: t/multi_update.test:570
insert into t1 values (1,5,10),(3,7,12),(4,5,2),(9,10,15),(2,2,2);
--#
-- source: t/multi_update.test:571
insert into t2 values (9,"abc","def"),(5,"opq","lmn"),(2,"test t","t test");
--#
-- source: t/multi_update.test:572
select * from t1 order by i1;
--#
-- source: t/multi_update.test:574
update t1,t2 set t1.i2=15, t2.c2="ppc" where t1.i1=t2.id;
--#
-- source: t/multi_update.test:576
select * from t2 order by id;
--#
-- source: t/multi_update.test:581
create table t1 (i1 int auto_increment not null, i2 int, i3 int, primary key (i1));
--#
-- source: t/multi_update.test:582
create table t2 (id int auto_increment not null, c1 varchar(20), c2 varchar(20), primary key(id));
--#
-- source: t/multi_update.test:603
CREATE TABLE t1 (a int, PRIMARY KEY (a));
--#
-- source: t/multi_update.test:604
CREATE TABLE t2 (a int, PRIMARY KEY (a));
--#
-- source: t/multi_update.test:605
CREATE TABLE t3 (a int, PRIMARY KEY (a));
--#
-- source: t/multi_update.test:608
insert into t2 values (1),(2);
--#
-- source: t/multi_update.test:609
insert into t3 values (1),(2);
--#
-- source: t/multi_update.test:620
select count(*) from t1  ;
--#
-- source: t/multi_update.test:621
select count(*) from t3  ;
--#
-- source: t/multi_update.test:634
CREATE TABLE t1( a INT, KEY( a ) );
--#
-- source: t/multi_update.test:639
UPDATE IGNORE t1, t1 t1a SET t1.a = 1 WHERE t1a.a = 1;
--#
-- source: t/multi_update.test:655
CREATE TABLE t3 ( a INT );
--#
-- source: t/multi_update.test:681
INSERT INTO t1 VALUES('2001-01-01');
--#
-- source: t/multi_update.test:686
CREATE TABLE t1(a TEXT, FULLTEXT(a)) engine = blackhole;
--#
-- source: t/multi_update.test:696
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:697
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:698
INSERT INTO t1 VALUES (5, 7);
--#
-- source: t/multi_update.test:699
INSERT INTO t2 VALUES (6, 97);
--#
-- source: t/multi_update.test:707
UPDATE v1 SET f1 = 1;
--#
-- source: t/multi_update.test:721
CREATE TABLE t1 (id INT PRIMARY KEY);
--#
-- source: t/multi_update.test:725
UPDATE IGNORE t1, (SELECT 1 AS duplicate_id) AS t2 SET t1.id=t2.duplicate_id;
--#
-- source: t/multi_update.test:737
CREATE VIEW v AS SELECT t1.a FROM t1,t1 q;
--#
-- source: t/multi_update.test:740
UPDATE v SET a=1 ORDER BY a;
--#
-- source: t/multi_update.test:742
UPDATE v SET a=1 LIMIT 3;
--#
-- source: t/multi_update.test:750
CREATE TABLE t1 (f1 INTEGER PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:751
CREATE TABLE t2 (f1 INTEGER PRIMARY KEY, f2 INTEGER) ENGINE=InnoDB;
--#
-- source: t/multi_update.test:752
CREATE TABLE t3 (f1 INTEGER) ENGINE=INNODB;
--#
-- source: t/multi_update.test:755
INSERT INTO t2 VALUES (1, 1), (2, 2);
--#
-- source: t/multi_update.test:762
SELECT * FROM t1 JOIN v2 ON t1.f1=v2.f1;
--#
-- source: t/multi_update.test:764
UPDATE t1 JOIN v2 ON t1.f1=v2.f1
SET f2 = f2 + 1
WHERE t1.f1=1;
--#
-- source: t/multi_update.test:769
UPDATE t1 JOIN v2 ON t1.f1=v2.f1
SET f2 = f2 + 1
WHERE t1.f1=2;
--#
-- source: t/multi_update.test:782
CREATE TABLE t1 (c1 INTEGER, c2 INTEGER, KEY(c1));
--#
-- source: t/multi_update.test:783
CREATE TABLE t2 (c1 INTEGER, c2 INTEGER);
--#
-- source: t/multi_update.test:784
CREATE TABLE t3 (c1 INTEGER, c2 INTEGER);
--#
-- source: t/multi_update.test:785
INSERT INTO t1 VALUES(1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/multi_update.test:786
INSERT INTO t2 VALUES(11,1),(12,1),(13,1),(14,2),(15,6);
--#
-- source: t/multi_update.test:787
INSERT INTO t3 VALUES(21,11),(22,11),(23,13),(24,14),(25,15);
--#
-- source: t/multi_update.test:801
SELECT enabled FROM performance_schema.setup_instruments
    WHERE name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:805
UPDATE performance_schema.setup_instruments, (SELECT 1) AS dt
    SET enabled = 'NO' WHERE name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:825
UPDATE t1 STRAIGHT_JOIN performance_schema.setup_instruments
    SET t1.b = 2 WHERE t1.a = 1 AND name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:832
UPDATE performance_schema.setup_instruments STRAIGHT_JOIN t1
    SET t1.b = 3 WHERE t1.a = 1 AND name = 'wait/lock/metadata/sql/mdl';
--#
-- source: t/multi_update.test:847
SELECT ROW_COUNT();
--#
-- source: t/multi_update2.test:40
CREATE TABLE t1 ( a INT NOT NULL, b INT NOT NULL) ;
--#
-- source: t/multi_update2.test:43
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),(4,4);
--#
-- source: t/multi_update2.test:55
DELETE FROM t1 WHERE a > 2000000;
--#
-- source: t/multi_update2.test:59
SELECT 't2 rows before small delete', COUNT(*) FROM t1;
--#
-- source: t/multi_update2.test:60
DELETE t1,t2 FROM t1,t2 WHERE t1.b=t2.a AND t1.a < 2;
--#
-- source: t/multi_update2.test:61
SELECT 't2 rows after small delete', COUNT(*) FROM t2;
--#
-- source: t/multi_update2.test:62
SELECT 't1 rows after small delete', COUNT(*) FROM t1;
--#
-- source: t/multi_update2.test:66
DELETE t1,t2 FROM t1,t2 WHERE t1.b=t2.a AND t1.a < 100*1000;
--#
-- source: t/multi_update2.test:67
SELECT 't2 rows after big delete', COUNT(*) FROM t2;
--#
-- source: t/multi_update2.test:68
SELECT 't1 rows after big delete', COUNT(*) FROM t1;
--#
-- source: t/multi_update_innodb.test:9
CREATE TABLE t1(
  pk INT,
  a INT,
  b INT,
  PRIMARY KEY (pk)
) ENGINE=InnoDB;
--#
-- source: t/multi_update_innodb.test:16
INSERT INTO t1 VALUES (0,0,0);
--#
-- source: t/multi_update_innodb.test:18
UPDATE t1 AS A, t1 AS B SET A.pk = 1, B.a = 2;
--#
-- source: t/multi_update_innodb.test:23
UPDATE v1 AS A, t1 AS B SET A.pk = 1, B.a = 2;
--#
-- source: t/multi_update_innodb.test:26
UPDATE t1 AS A, t1 AS B SET A.a = 1, B.b = 2;
--#
-- source: t/multi_update_innodb.test:40
CREATE TABLE t1 ( 
  col_int_key int, 
  pk int, 
  col_int int, 
  key(col_int_key), 
  primary key (pk)
) ENGINE=InnoDB;
--#
-- source: t/multi_update_innodb.test:50
CREATE TABLE t2 ( 
  col_int_key int, 
  pk_1 int, 
  pk_2 int, 
  col_int int, 
  key(col_int_key), 
  primary key (pk_1,pk_2)
) ENGINE=InnoDB;
--#
-- source: t/multi_update_innodb.test:58
INSERT INTO t2 VALUES (1,2,3,4);
--#
-- source: t/multi_update_innodb.test:62
UPDATE t1 AS A NATURAL JOIN t1 B SET A.pk=5,B.pk=7;
--#
-- source: t/multi_update_innodb.test:68
UPDATE t2 AS A NATURAL JOIN t2 B SET A.pk_1=5,B.pk_1=7;
--#
-- source: t/multi_update_innodb.test:71
UPDATE t2 AS A NATURAL JOIN t2 B SET A.pk_2=10,B.pk_2=11;
--#
-- source: t/multi_update_innodb.test:83
CREATE TABLE table_11757486 (field1 tinyint) ENGINE=INNODB;
--#
-- source: t/multi_update_innodb.test:84
INSERT INTO table_11757486 VALUES (0),(0);
--#
-- source: t/multi_update_innodb.test:92
DROP TABLE table_11757486;
--#
-- source: t/multi_update_innodb.test:98
CREATE TABLE t1(c1 INT) ENGINE=INNODB;
--#
-- source: t/multi_update_innodb.test:99
INSERT INTO t1 VALUES (0),(0),(1);
--#
-- source: t/multi_update_innodb.test:100
CREATE TABLE t2(b INT) ENGINE=INNODB;
--#
-- source: t/multi_update_innodb.test:101
INSERT INTO t2 VALUES(0),(0);
--#
-- source: t/multi_update_innodb.test:126
CREATE TABLE t1 (c1 CHAR(255) NOT NULL);
--#
-- source: t/multi_update_innodb.test:127
CREATE TABLE t2 (c1 CHAR(255) NOT NULL, c2 CHAR(255) NOT NULL,
                 c3 CHAR(255) NOT NULL,  PRIMARY KEY (c1, c2, c3));
--#
-- source: t/multi_update_innodb.test:129
INSERT INTO t1 VALUES ('x'), ('x');
--#
-- source: t/multi_update_innodb.test:130
INSERT INTO t2 VALUES ('x', '', '');
--#
-- source: t/multi_update_innodb.test:131
UPDATE t1, t2 SET t2.c2 = 'y', t2.c3 = 'y' WHERE t2.c1 = t1.c1;
--#
-- source: t/multi_update_innodb.test:141
CREATE TABLE t1(c1 VARCHAR(350), c2 VARCHAR(350),
                c3 INT, PRIMARY KEY(c1,c2)) charset=utf8mb4;
--#
-- source: t/multi_update_innodb.test:148
INSERT INTO t1 VALUES ('a','a',1);
--#
-- source: t/multi_update_innodb.test:149
INSERT INTO t1 VALUES ('a','b',2);
--#
-- source: t/multi_update_innodb.test:150
INSERT INTO t1 VALUES ('a','c',3);
--#
-- source: t/multi_update_innodb.test:151
INSERT INTO t1 VALUES ('a','d',4);
--#
-- source: t/multi_update_innodb.test:152
INSERT INTO t1 VALUES ('a','e',5);
--#
-- source: t/multi_update_innodb.test:153
INSERT INTO t1 VALUES ('a','f',6);
--#
-- source: t/multi_update_innodb.test:154
INSERT INTO t1 VALUES ('a','g',7);
--#
-- source: t/multi_update_innodb.test:155
INSERT INTO t1 VALUES ('a','h',8);
--#
-- source: t/multi_update_innodb.test:156
INSERT INTO t1 VALUES ('a','i',9);
--#
-- source: t/multi_update_innodb.test:157
INSERT INTO t1 VALUES ('a','j',10);
--#
-- source: t/multi_update_innodb.test:158
INSERT INTO t1 VALUES ('a','k',11);
--#
-- source: t/multi_update_innodb.test:163
UPDATE t1 a, t1 b SET a.c3=22 WHERE a.c1 = b.c1;
--#
-- source: t/multi_update_innodb.test:164
SELECT COUNT(*) FROM t1 WHERE c3=22;
--#
-- source: t/multi_update_myisam.test:14
CREATE TABLE t1(
  pk INT,
  a INT,
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:20
INSERT INTO t1 VALUES (0,0);
--#
-- source: t/multi_update_myisam.test:35
CREATE TABLE t1 (
  col_int_key int,
  pk int,
  col_int int,
  key(col_int_key),
  primary key (pk)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:45
CREATE TABLE t2 (
  col_int_key int,
  pk_1 int,
  pk_2 int,
  col_int int,
  key(col_int_key),
  primary key (pk_1,pk_2)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:76
CREATE TABLE table_11757486 (field1 tinyint) ENGINE=MYISAM;
--#
-- source: t/multi_update_myisam.test:92
CREATE TABLE `t1` (
  `a` int(11) NOT NULL auto_increment,
  `b` int(11) default NULL,
  PRIMARY KEY  (`a`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 ;
--#
-- source: t/multi_update_myisam.test:98
CREATE TABLE `t2` (
  `a` int(11) NOT NULL auto_increment,
  `b` int(11) default NULL,
  PRIMARY KEY  (`a`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 ;
--#
-- source: t/multi_update_myisam.test:110
insert into t1 values (1,1),(2,2);
--#
-- source: t/multi_update_myisam.test:111
insert into t2 values (1,1),(4,4);
--#
-- source: t/multi_update_myisam.test:114
UPDATE t2,t1 SET t2.a=t1.a+2;
--#
-- source: t/multi_update_myisam.test:116
select * from t2  ;
--#
-- source: t/multi_update_myisam.test:122
delete from t2;
--#
-- source: t/multi_update_myisam.test:123
insert into t1 values (1,2),(3,4),(4,4);
--#
-- source: t/multi_update_myisam.test:124
insert into t2 values (1,2),(3,4),(4,4);
--#
-- source: t/multi_update_myisam.test:127
UPDATE t2,t1  SET t2.a=t2.b where t2.a=t1.a;
--#
-- source: t/multi_update_myisam.test:136
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int int DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/multi_update_myisam.test:142
INSERT INTO t1 VALUES (2,9), (6,NULL), (0,7);
--#
-- source: t/multi_update_tiny_hash.test:23
CREATE TABLE t1 (ID INT);
--#
-- source: t/multi_update_tiny_hash.test:24
CREATE TABLE t2 (ID INT,
  s1 TEXT, s2 TEXT, s3 VARCHAR(10), s4 TEXT, s5 VARCHAR(10));
--#
-- source: t/multi_update_tiny_hash.test:28
INSERT INTO t2 VALUES (1,'test', 'test', 'test', 'test', 'test'),
                      (2,'test', 'test', 'test', 'test', 'test');
--#
-- source: t/multi_update_tiny_hash.test:31
SELECT * FROM t1 LEFT JOIN t2 USING(ID);
--#
-- source: t/multi_update_tiny_hash.test:32
UPDATE t1 LEFT JOIN t2 USING(ID) SET s1 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:33
UPDATE t1 JOIN t2 USING(ID) SET s2 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:34
UPDATE t1 LEFT JOIN t2 USING(ID) SET s3 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:35
UPDATE t1 LEFT JOIN t2 USING(ID) SET s4 = 'changed', s5 = 'changed';
--#
-- source: t/multi_update_tiny_hash.test:44
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/multi_update_tiny_hash.test:45
CREATE TABLE t2 (id INT, s1 CHAR(255));
--#
-- source: t/multi_update_tiny_hash.test:48
INSERT INTO t1 VALUES (0), (0), (0), (0), (0), (0), (0), (0);
--#
-- source: t/multi_update_tiny_hash.test:55
UPDATE t1 LEFT JOIN t2 USING(id) SET s1 = 'b';
--#
-- source: t/multi_update_tiny_hash.test:57
SELECT DISTINCT s1 FROM t1 LEFT JOIN t2 USING(id);
--#
-- source: t/multiaddress_bind.test:37
SELECT @@global.bind_address;
--#
-- source: t/myisam-blob.test:20
CREATE TABLE t1 (data LONGBLOB) ENGINE=myisam;
--#
-- source: t/myisam-blob.test:21
INSERT INTO t1 (data) VALUES (NULL);
--#
-- source: t/myisam-blob.test:22
UPDATE t1 set data=repeat('a',18*1024*1024);
--#
-- source: t/myisam-blob.test:23
select length(data) from t1;
--#
-- source: t/myisam-blob.test:24
delete from t1 where left(data,1)='a';
--#
-- source: t/myisam-blob.test:27
INSERT INTO t1 (data) VALUES (repeat('a',1*1024*1024));
--#
-- source: t/myisam-blob.test:28
INSERT INTO t1 (data) VALUES (repeat('b',16*1024*1024-1024));
--#
-- source: t/myisam-blob.test:29
delete from t1 where left(data,1)='b';
--#
-- source: t/myisam-blob.test:35
UPDATE t1 set data=repeat('c',17*1024*1024);
--#
-- source: t/myisam-blob.test:37
delete from t1 where left(data,1)='c';
--#
-- source: t/myisam-blob.test:40
INSERT INTO t1 set data=repeat('a',18*1024*1024);
--#
-- source: t/myisam-blob.test:46
CREATE TABLE t1 (data BLOB) ENGINE=myisam;
--#
-- source: t/myisam-blob.test:48
UPDATE IGNORE t1 set data=repeat('a',18*1024*1024);
--#
-- source: t/myisam.test:27
CREATE TABLE t1 (
  STRING_DATA char(255) default NULL,
  KEY string_data (STRING_DATA)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:32
INSERT INTO t1 VALUES ('AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA');
--#
-- source: t/myisam.test:33
INSERT INTO t1 VALUES ('DDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDDD');
--#
-- source: t/myisam.test:34
INSERT INTO t1 VALUES ('FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF');
--#
-- source: t/myisam.test:35
INSERT INTO t1 VALUES ('FGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGGG');
--#
-- source: t/myisam.test:36
INSERT INTO t1 VALUES ('HHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH');
--#
-- source: t/myisam.test:37
INSERT INTO t1 VALUES ('WWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWWW');
--#
-- source: t/myisam.test:45
create table t1 (a tinyint not null auto_increment, b blob not null, primary key (a));
--#
-- source: t/myisam.test:61
delete from t1 where (a & 1);
--#
-- source: t/myisam.test:71
create table t1 (a int not null auto_increment, b int not null, primary key (a), index(b));
--#
-- source: t/myisam.test:72
insert into t1 (b) values (1),(2),(2),(2),(2);
--#
-- source: t/myisam.test:85
create table t1 (a int not null, b int not null, c int not null, primary key (a),key(b)) engine=myisam;
--#
-- source: t/myisam.test:86
insert into t1 values (3,3,3),(1,1,1),(2,2,2),(4,4,4);
--#
-- source: t/myisam.test:87
explain select * from t1 order by a;
--#
-- source: t/myisam.test:88
explain select * from t1 order by b;
--#
-- source: t/myisam.test:89
explain select * from t1 order by c;
--#
-- source: t/myisam.test:90
explain select a from t1 order by a;
--#
-- source: t/myisam.test:91
explain select b from t1 order by b;
--#
-- source: t/myisam.test:92
explain select a,b from t1 order by b;
--#
-- source: t/myisam.test:93
explain select a,b from t1;
--#
-- source: t/myisam.test:94
explain select a,b,c from t1;
--#
-- source: t/myisam.test:112
create table t1 ( t1 char(255), key(t1(250)));
--#
-- source: t/myisam.test:113
insert t1 values ('137513751375137513751375137513751375137569516951695169516951695169516951695169');
--#
-- source: t/myisam.test:114
insert t1 values ('178417841784178417841784178417841784178403420342034203420342034203420342034203');
--#
-- source: t/myisam.test:115
insert t1 values ('213872387238723872387238723872387238723867376737673767376737673767376737673767');
--#
-- source: t/myisam.test:116
insert t1 values ('242624262426242624262426242624262426242607890789078907890789078907890789078907');
--#
-- source: t/myisam.test:117
insert t1 values ('256025602560256025602560256025602560256011701170117011701170117011701170117011');
--#
-- source: t/myisam.test:118
insert t1 values ('276027602760276027602760276027602760276001610161016101610161016101610161016101');
--#
-- source: t/myisam.test:119
insert t1 values ('281528152815281528152815281528152815281564956495649564956495649564956495649564');
--#
-- source: t/myisam.test:120
insert t1 values ('292129212921292129212921292129212921292102100210021002100210021002100210021002');
--#
-- source: t/myisam.test:121
insert t1 values ('380638063806380638063806380638063806380634483448344834483448344834483448344834');
--#
-- source: t/myisam.test:122
insert t1 values ('411641164116411641164116411641164116411616301630163016301630163016301630163016');
--#
-- source: t/myisam.test:123
insert t1 values ('420842084208420842084208420842084208420899889988998899889988998899889988998899');
--#
-- source: t/myisam.test:124
insert t1 values ('438443844384438443844384438443844384438482448244824482448244824482448244824482');
--#
-- source: t/myisam.test:125
insert t1 values ('443244324432443244324432443244324432443239613961396139613961396139613961396139');
--#
-- source: t/myisam.test:126
insert t1 values ('485448544854485448544854485448544854485477847784778477847784778477847784778477');
--#
-- source: t/myisam.test:127
insert t1 values ('494549454945494549454945494549454945494555275527552755275527552755275527552755');
--#
-- source: t/myisam.test:128
insert t1 values ('538647864786478647864786478647864786478688918891889188918891889188918891889188');
--#
-- source: t/myisam.test:129
insert t1 values ('565556555655565556555655565556555655565554845484548454845484548454845484548454');
--#
-- source: t/myisam.test:130
insert t1 values ('607860786078607860786078607860786078607856665666566656665666566656665666566656');
--#
-- source: t/myisam.test:131
insert t1 values ('640164016401640164016401640164016401640141274127412741274127412741274127412741');
--#
-- source: t/myisam.test:132
insert t1 values ('719471947194719471947194719471947194719478717871787178717871787178717871787178');
--#
-- source: t/myisam.test:133
insert t1 values ('742574257425742574257425742574257425742549604960496049604960496049604960496049');
--#
-- source: t/myisam.test:134
insert t1 values ('887088708870887088708870887088708870887035963596359635963596359635963596359635');
--#
-- source: t/myisam.test:135
insert t1 values ('917791779177917791779177917791779177917773857385738573857385738573857385738573');
--#
-- source: t/myisam.test:136
insert t1 values ('933293329332933293329332933293329332933278987898789878987898789878987898789878');
--#
-- source: t/myisam.test:137
insert t1 values ('963896389638963896389638963896389638963877807780778077807780778077807780778077');
--#
-- source: t/myisam.test:138
delete from t1 where t1>'2';
--#
-- source: t/myisam.test:139
insert t1 values ('70'), ('84'), ('60'), ('20'), ('76'), ('89'), ('49'), ('50'),
('88'), ('61'), ('42'), ('98'), ('39'), ('30'), ('25'), ('66'), ('61'), ('48'),
('80'), ('84'), ('98'), ('19'), ('91'), ('42'), ('47');
--#
-- source: t/myisam.test:150
create table t1 (i1 int, i2 int, i3 int, i4 int, i5 int, i6 int, i7 int, i8
int, i9 int, i10 int, i11 int, i12 int, i13 int, i14 int, i15 int, i16 int, i17
int, i18 int, i19 int, i20 int, i21 int, i22 int, i23 int, i24 int, i25 int,
i26 int, i27 int, i28 int, i29 int, i30 int, i31 int, i32 int, i33 int, i34
int, i35 int, i36 int, i37 int, i38 int, i39 int, i40 int, i41 int, i42 int,
i43 int, i44 int, i45 int, i46 int, i47 int, i48 int, i49 int, i50 int, i51
int, i52 int, i53 int, i54 int, i55 int, i56 int, i57 int, i58 int, i59 int,
i60 int, i61 int, i62 int, i63 int, i64 int, i65 int, i66 int, i67 int, i68
int, i69 int, i70 int, i71 int, i72 int, i73 int, i74 int, i75 int, i76 int,
i77 int, i78 int, i79 int, i80 int, i81 int, i82 int, i83 int, i84 int, i85
int, i86 int, i87 int, i88 int, i89 int, i90 int, i91 int, i92 int, i93 int,
i94 int, i95 int, i96 int, i97 int, i98 int, i99 int, i100 int, i101 int, i102
int, i103 int, i104 int, i105 int, i106 int, i107 int, i108 int, i109 int, i110
int, i111 int, i112 int, i113 int, i114 int, i115 int, i116 int, i117 int, i118
int, i119 int, i120 int, i121 int, i122 int, i123 int, i124 int, i125 int, i126
int, i127 int, i128 int, i129 int, i130 int, i131 int, i132 int, i133 int, i134
int, i135 int, i136 int, i137 int, i138 int, i139 int, i140 int, i141 int, i142
int, i143 int, i144 int, i145 int, i146 int, i147 int, i148 int, i149 int, i150
int, i151 int, i152 int, i153 int, i154 int, i155 int, i156 int, i157 int, i158
int, i159 int, i160 int, i161 int, i162 int, i163 int, i164 int, i165 int, i166
int, i167 int, i168 int, i169 int, i170 int, i171 int, i172 int, i173 int, i174
int, i175 int, i176 int, i177 int, i178 int, i179 int, i180 int, i181 int, i182
int, i183 int, i184 int, i185 int, i186 int, i187 int, i188 int, i189 int, i190
int, i191 int, i192 int, i193 int, i194 int, i195 int, i196 int, i197 int, i198
int, i199 int, i200 int, i201 int, i202 int, i203 int, i204 int, i205 int, i206
int, i207 int, i208 int, i209 int, i210 int, i211 int, i212 int, i213 int, i214
int, i215 int, i216 int, i217 int, i218 int, i219 int, i220 int, i221 int, i222
int, i223 int, i224 int, i225 int, i226 int, i227 int, i228 int, i229 int, i230
int, i231 int, i232 int, i233 int, i234 int, i235 int, i236 int, i237 int, i238
int, i239 int, i240 int, i241 int, i242 int, i243 int, i244 int, i245 int, i246
int, i247 int, i248 int, i249 int, i250 int, i251 int, i252 int, i253 int, i254
int, i255 int, i256 int, i257 int, i258 int, i259 int, i260 int, i261 int, i262
int, i263 int, i264 int, i265 int, i266 int, i267 int, i268 int, i269 int, i270
int, i271 int, i272 int, i273 int, i274 int, i275 int, i276 int, i277 int, i278
int, i279 int, i280 int, i281 int, i282 int, i283 int, i284 int, i285 int, i286
int, i287 int, i288 int, i289 int, i290 int, i291 int, i292 int, i293 int, i294
int, i295 int, i296 int, i297 int, i298 int, i299 int, i300 int, i301 int, i302
int, i303 int, i304 int, i305 int, i306 int, i307 int, i308 int, i309 int, i310
int, i311 int, i312 int, i313 int, i314 int, i315 int, i316 int, i317 int, i318
int, i319 int, i320 int, i321 int, i322 int, i323 int, i324 int, i325 int, i326
int, i327 int, i328 int, i329 int, i330 int, i331 int, i332 int, i333 int, i334
int, i335 int, i336 int, i337 int, i338 int, i339 int, i340 int, i341 int, i342
int, i343 int, i344 int, i345 int, i346 int, i347 int, i348 int, i349 int, i350
int, i351 int, i352 int, i353 int, i354 int, i355 int, i356 int, i357 int, i358
int, i359 int, i360 int, i361 int, i362 int, i363 int, i364 int, i365 int, i366
int, i367 int, i368 int, i369 int, i370 int, i371 int, i372 int, i373 int, i374
int, i375 int, i376 int, i377 int, i378 int, i379 int, i380 int, i381 int, i382
int, i383 int, i384 int, i385 int, i386 int, i387 int, i388 int, i389 int, i390
int, i391 int, i392 int, i393 int, i394 int, i395 int, i396 int, i397 int, i398
int, i399 int, i400 int, i401 int, i402 int, i403 int, i404 int, i405 int, i406
int, i407 int, i408 int, i409 int, i410 int, i411 int, i412 int, i413 int, i414
int, i415 int, i416 int, i417 int, i418 int, i419 int, i420 int, i421 int, i422
int, i423 int, i424 int, i425 int, i426 int, i427 int, i428 int, i429 int, i430
int, i431 int, i432 int, i433 int, i434 int, i435 int, i436 int, i437 int, i438
int, i439 int, i440 int, i441 int, i442 int, i443 int, i444 int, i445 int, i446
int, i447 int, i448 int, i449 int, i450 int, i451 int, i452 int, i453 int, i454
int, i455 int, i456 int, i457 int, i458 int, i459 int, i460 int, i461 int, i462
int, i463 int, i464 int, i465 int, i466 int, i467 int, i468 int, i469 int, i470
int, i471 int, i472 int, i473 int, i474 int, i475 int, i476 int, i477 int, i478
int, i479 int, i480 int, i481 int, i482 int, i483 int, i484 int, i485 int, i486
int, i487 int, i488 int, i489 int, i490 int, i491 int, i492 int, i493 int, i494
int, i495 int, i496 int, i497 int, i498 int, i499 int, i500 int, i501 int, i502
int, i503 int, i504 int, i505 int, i506 int, i507 int, i508 int, i509 int, i510
int, i511 int, i512 int, i513 int, i514 int, i515 int, i516 int, i517 int, i518
int, i519 int, i520 int, i521 int, i522 int, i523 int, i524 int, i525 int, i526
int, i527 int, i528 int, i529 int, i530 int, i531 int, i532 int, i533 int, i534
int, i535 int, i536 int, i537 int, i538 int, i539 int, i540 int, i541 int, i542
int, i543 int, i544 int, i545 int, i546 int, i547 int, i548 int, i549 int, i550
int, i551 int, i552 int, i553 int, i554 int, i555 int, i556 int, i557 int, i558
int, i559 int, i560 int, i561 int, i562 int, i563 int, i564 int, i565 int, i566
int, i567 int, i568 int, i569 int, i570 int, i571 int, i572 int, i573 int, i574
int, i575 int, i576 int, i577 int, i578 int, i579 int, i580 int, i581 int, i582
int, i583 int, i584 int, i585 int, i586 int, i587 int, i588 int, i589 int, i590
int, i591 int, i592 int, i593 int, i594 int, i595 int, i596 int, i597 int, i598
int, i599 int, i600 int, i601 int, i602 int, i603 int, i604 int, i605 int, i606
int, i607 int, i608 int, i609 int, i610 int, i611 int, i612 int, i613 int, i614
int, i615 int, i616 int, i617 int, i618 int, i619 int, i620 int, i621 int, i622
int, i623 int, i624 int, i625 int, i626 int, i627 int, i628 int, i629 int, i630
int, i631 int, i632 int, i633 int, i634 int, i635 int, i636 int, i637 int, i638
int, i639 int, i640 int, i641 int, i642 int, i643 int, i644 int, i645 int, i646
int, i647 int, i648 int, i649 int, i650 int, i651 int, i652 int, i653 int, i654
int, i655 int, i656 int, i657 int, i658 int, i659 int, i660 int, i661 int, i662
int, i663 int, i664 int, i665 int, i666 int, i667 int, i668 int, i669 int, i670
int, i671 int, i672 int, i673 int, i674 int, i675 int, i676 int, i677 int, i678
int, i679 int, i680 int, i681 int, i682 int, i683 int, i684 int, i685 int, i686
int, i687 int, i688 int, i689 int, i690 int, i691 int, i692 int, i693 int, i694
int, i695 int, i696 int, i697 int, i698 int, i699 int, i700 int, i701 int, i702
int, i703 int, i704 int, i705 int, i706 int, i707 int, i708 int, i709 int, i710
int, i711 int, i712 int, i713 int, i714 int, i715 int, i716 int, i717 int, i718
int, i719 int, i720 int, i721 int, i722 int, i723 int, i724 int, i725 int, i726
int, i727 int, i728 int, i729 int, i730 int, i731 int, i732 int, i733 int, i734
int, i735 int, i736 int, i737 int, i738 int, i739 int, i740 int, i741 int, i742
int, i743 int, i744 int, i745 int, i746 int, i747 int, i748 int, i749 int, i750
int, i751 int, i752 int, i753 int, i754 int, i755 int, i756 int, i757 int, i758
int, i759 int, i760 int, i761 int, i762 int, i763 int, i764 int, i765 int, i766
int, i767 int, i768 int, i769 int, i770 int, i771 int, i772 int, i773 int, i774
int, i775 int, i776 int, i777 int, i778 int, i779 int, i780 int, i781 int, i782
int, i783 int, i784 int, i785 int, i786 int, i787 int, i788 int, i789 int, i790
int, i791 int, i792 int, i793 int, i794 int, i795 int, i796 int, i797 int, i798
int, i799 int, i800 int, i801 int, i802 int, i803 int, i804 int, i805 int, i806
int, i807 int, i808 int, i809 int, i810 int, i811 int, i812 int, i813 int, i814
int, i815 int, i816 int, i817 int, i818 int, i819 int, i820 int, i821 int, i822
int, i823 int, i824 int, i825 int, i826 int, i827 int, i828 int, i829 int, i830
int, i831 int, i832 int, i833 int, i834 int, i835 int, i836 int, i837 int, i838
int, i839 int, i840 int, i841 int, i842 int, i843 int, i844 int, i845 int, i846
int, i847 int, i848 int, i849 int, i850 int, i851 int, i852 int, i853 int, i854
int, i855 int, i856 int, i857 int, i858 int, i859 int, i860 int, i861 int, i862
int, i863 int, i864 int, i865 int, i866 int, i867 int, i868 int, i869 int, i870
int, i871 int, i872 int, i873 int, i874 int, i875 int, i876 int, i877 int, i878
int, i879 int, i880 int, i881 int, i882 int, i883 int, i884 int, i885 int, i886
int, i887 int, i888 int, i889 int, i890 int, i891 int, i892 int, i893 int, i894
int, i895 int, i896 int, i897 int, i898 int, i899 int, i900 int, i901 int, i902
int, i903 int, i904 int, i905 int, i906 int, i907 int, i908 int, i909 int, i910
int, i911 int, i912 int, i913 int, i914 int, i915 int, i916 int, i917 int, i918
int, i919 int, i920 int, i921 int, i922 int, i923 int, i924 int, i925 int, i926
int, i927 int, i928 int, i929 int, i930 int, i931 int, i932 int, i933 int, i934
int, i935 int, i936 int, i937 int, i938 int, i939 int, i940 int, i941 int, i942
int, i943 int, i944 int, i945 int, i946 int, i947 int, i948 int, i949 int, i950
int, i951 int, i952 int, i953 int, i954 int, i955 int, i956 int, i957 int, i958
int, i959 int, i960 int, i961 int, i962 int, i963 int, i964 int, i965 int, i966
int, i967 int, i968 int, i969 int, i970 int, i971 int, i972 int, i973 int, i974
int, i975 int, i976 int, i977 int, i978 int, i979 int, i980 int, i981 int, i982
int, i983 int, i984 int, i985 int, i986 int, i987 int, i988 int, i989 int, i990
int, i991 int, i992 int, i993 int, i994 int, i995 int, i996 int, i997 int, i998
int, i999 int, i1000 int, b blob) row_format=dynamic;
--#
-- source: t/myisam.test:275
insert into t1 values (1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, "Sergei");
--#
-- source: t/myisam.test:314
update t1 set b=repeat('a',256);
--#
-- source: t/myisam.test:315
update t1 set i1=0, i2=0, i3=0, i4=0, i5=0, i6=0, i7=0;
--#
-- source: t/myisam.test:317
delete from t1 where i8=1;
--#
-- source: t/myisam.test:318
select i1,i2 from t1;
--#
-- source: t/myisam.test:325
CREATE TABLE `t1` (
  `post_id` mediumint(8) unsigned NOT NULL auto_increment,
  `topic_id` mediumint(8) unsigned NOT NULL default '0',
  `post_time` datetime NOT NULL default '0000-00-00 00:00:00',
  `post_text` text NOT NULL,
  `icon_url` varchar(10) NOT NULL default '',
  `sign` tinyint(1) unsigned NOT NULL default '0',
  `post_edit` varchar(150) NOT NULL default '',
  `poster_login` varchar(35) NOT NULL default '',
  `ip` varchar(15) NOT NULL default '',
  PRIMARY KEY  (`post_id`),
  KEY `post_time` (`post_time`),
  KEY `ip` (`ip`),
  KEY `poster_login` (`poster_login`),
  KEY `topic_id` (`topic_id`),
  FULLTEXT KEY `post_text` (`post_text`)
) ENGINE=MyISAM;
--#
-- source: t/myisam.test:343
INSERT INTO t1 (post_text) VALUES ('ceci est un test'),('ceci est un test'),('ceci est un test'),('ceci est un test'),('ceci est un test');
--#
-- source: t/myisam.test:354
CREATE TABLE t1 (a varchar(255), b varchar(255), c varchar(255), d varchar(255), e varchar(255), KEY t1 (a, b, c, d, e));
--#
-- source: t/myisam.test:355
CREATE TABLE t1 (a varchar(255), b varchar(255), c varchar(255), d varchar(255), e varchar(255));
--#
-- source: t/myisam.test:364
CREATE TABLE t1 (a int not null, b int, c int, key(b), key(c), key(a,b), key(c,a));
--#
-- source: t/myisam.test:365
INSERT into t1 values (0, null, 0), (0, null, 1), (0, null, 2), (0, null,3), (1,1,4);
--#
-- source: t/myisam.test:366
create table t2 (a int not null, b int, c int, key(b), key(c), key(a));
--#
-- source: t/myisam.test:367
INSERT into t2 values (1,1,1), (2,2,2);
--#
-- source: t/myisam.test:371
explain select * from t1,t2 where t1.a=t2.a;
--#
-- source: t/myisam.test:372
explain select * from t1,t2 force index(a) where t1.a=t2.a;
--#
-- source: t/myisam.test:373
explain select * from t1 force index(a),t2 force index(a) where t1.a=t2.a;
--#
-- source: t/myisam.test:374
explain select * from t1,t2 where t1.b=t2.b;
--#
-- source: t/myisam.test:375
explain select * from t1,t2 force index(c) where t1.a=t2.a;
--#
-- source: t/myisam.test:376
explain select * from t1 where a=0 or a=2;
--#
-- source: t/myisam.test:377
explain select * from t1 force index (a) where a=0 or a=2;
--#
-- source: t/myisam.test:378
explain select * from t1 where c=1;
--#
-- source: t/myisam.test:379
explain select * from t1 use index() where c=1;
--#
-- source: t/myisam.test:386
create table t1 (a int not null auto_increment primary key, b varchar(255));
--#
-- source: t/myisam.test:387
insert into t1 (b) values (repeat('a',100)),(repeat('b',100)),(repeat('c',100));
--#
-- source: t/myisam.test:388
update t1 set b=repeat(left(b,1),200) where a=1;
--#
-- source: t/myisam.test:389
delete from t1 where (a & 1)= 0;
--#
-- source: t/myisam.test:390
update t1 set b=repeat('e',200) where a=1;
--#
-- source: t/myisam.test:406
update t1 set b=repeat(left(b,1),255) where a between 1 and 5;
--#
-- source: t/myisam.test:407
update t1 set b=repeat(left(b,1),10) where a between 32 and 43;
--#
-- source: t/myisam.test:408
update t1 set b=repeat(left(b,1),2) where a between 64 and 66;
--#
-- source: t/myisam.test:409
update t1 set b=repeat(left(b,1),65) where a between 67 and 70;
--#
-- source: t/myisam.test:411
insert into t1 (b) values (repeat('z',100));
--#
-- source: t/myisam.test:412
update t1 set b="test" where left(b,1) > 'n';
--#
-- source: t/myisam.test:419
create table t1 ( a text collate latin1_swedish_ci not null, key a (a(20)));
--#
-- source: t/myisam.test:420
insert into t1 values ('aaa   '),('aaa'),('aa');
--#
-- source: t/myisam.test:423
select concat(a,'.') from t1 where a='aaa';
--#
-- source: t/myisam.test:425
update t1 set a='bbb' where a='aaa';
--#
-- source: t/myisam.test:426
select concat(a,'.') from t1;
--#
-- source: t/myisam.test:433
create table t1(a text not null, b text not null, c text not null, index (a(10),b(10),c(10)));
--#
-- source: t/myisam.test:434
insert into t1 values('807780', '477', '165');
--#
-- source: t/myisam.test:435
insert into t1 values('807780', '477', '162');
--#
-- source: t/myisam.test:436
insert into t1 values('807780', '472', '162');
--#
-- source: t/myisam.test:437
select * from t1 where a='807780' and b='477' and c='165';
--#
-- source: t/myisam.test:443
CREATE TABLE t1 (a varchar(150) NOT NULL, KEY (a)) charset latin1;
--#
-- source: t/myisam.test:444
INSERT t1 VALUES ("can \tcan");
--#
-- source: t/myisam.test:445
INSERT t1 VALUES ("can   can");
--#
-- source: t/myisam.test:446
INSERT t1 VALUES ("can");
--#
-- source: t/myisam.test:456
insert into t1 values('a '),('a');
--#
-- source: t/myisam.test:457
select concat(a,'.') from t1 where a='a';
--#
-- source: t/myisam.test:458
select concat(a,'.') from t1 where a='a ';
--#
-- source: t/myisam.test:467
create table t1 (a int not null auto_increment primary key, b text not null, unique b (b(20)));
--#
-- source: t/myisam.test:468
insert into t1 (b) values ('a'),('b'),('c');
--#
-- source: t/myisam.test:469
select concat(b,'.') from t1;
--#
-- source: t/myisam.test:470
update t1 set b='b\b' where a=2;
--#
-- source: t/myisam.test:472
update t1 set b='B' where a > 1;
--#
-- source: t/myisam.test:474
insert into t1 (b) values ('b');
--#
-- source: t/myisam.test:476
delete from t1 where b='b';
--#
-- source: t/myisam.test:477
select a,concat(b,'.') from t1;
--#
-- source: t/myisam.test:484
create table t2 (a int not null, primary key (a));
--#
-- source: t/myisam.test:489
select sql_big_result distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:491
select distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:494
select sql_big_result distinct t1.a from t1,t2;
--#
-- source: t/myisam.test:495
explain select sql_big_result distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:496
explain select distinct t1.a from t1,t2 order by t2.a;
--#
-- source: t/myisam.test:504
create table t1 (
  c1 varchar(32),
  key (c1)
) engine=myisam;
--#
-- source: t/myisam.test:509
insert into t1 values ('a'), ('b');
--#
-- source: t/myisam.test:510
select c1 from t1 order by c1 limit 1;
--#
-- source: t/myisam.test:517
create table t1 (a int not null, primary key(a));
--#
-- source: t/myisam.test:518
create table t2 (a int not null, b int not null, primary key(a,b));
--#
-- source: t/myisam.test:519
insert into t1 values (1),(2),(3),(4),(5),(6);
--#
-- source: t/myisam.test:520
insert into t2 values (1,1),(2,1);
--#
-- source: t/myisam.test:522
select straight_join * from t1,t2 force index (primary) where t1.a=t2.a;
--#
-- source: t/myisam.test:524
insert into t2 values(2,0);
--#
-- source: t/myisam.test:532
CREATE TABLE t1 (c1 varchar(250) NOT NULL);
--#
-- source: t/myisam.test:533
CREATE TABLE t2 (c1 varchar(250) NOT NULL, PRIMARY KEY (c1));
--#
-- source: t/myisam.test:534
INSERT INTO t1 VALUES ('test000001'), ('test000002'), ('test000003');
--#
-- source: t/myisam.test:535
INSERT INTO t2 VALUES ('test000002'), ('test000003'), ('test000004');
--#
-- source: t/myisam.test:537
SELECT t1.c1 AS t1c1, t2.c1 AS t2c1 FROM t1, t2
  WHERE t1.c1 = t2.c1 HAVING t1c1 != t2c1;
--#
-- source: t/myisam.test:541
INSERT INTO t2 VALUES ('test000001'), ('test000005');
--#
-- source: t/myisam.test:555
CREATE TABLE t1 (`a` int(11) NOT NULL default '0', `b` int(11) NOT NULL default '0', UNIQUE KEY `a` USING RTREE (`a`,`b`)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:560
create table t1 (a int, b varchar(200), c text not null) checksum=1;
--#
-- source: t/myisam.test:561
create table t2 (a int, b varchar(200), c text not null) checksum=0;
--#
-- source: t/myisam.test:562
insert t1 values (1, "aaa", "bbb"), (NULL, "", "ccccc"), (0, NULL, "");
--#
-- source: t/myisam.test:563
insert t2 select * from t1;
--#
-- source: t/myisam.test:570
create table t1 (a int, key (a));
--#
-- source: t/myisam.test:583
insert t2 values (rand()*100000);
--#
-- source: t/myisam.test:601
create table t1 ( a tinytext, b char(1), index idx (a(1),b) );
--#
-- source: t/myisam.test:602
insert into t1 values (null,''), (null,'');
--#
-- source: t/myisam.test:603
explain select count(*) from t1 where a is null;
--#
-- source: t/myisam.test:604
select count(*) from t1 where a is null;
--#
-- source: t/myisam.test:610
create table t1 (c1 int, c2 varchar(4) not null default '',
                 key(c2(3))) default charset=utf8mb3;
--#
-- source: t/myisam.test:612
insert into t1 values (1,'A'), (2, 'B'), (3, 'A');
--#
-- source: t/myisam.test:613
update t1 set c2='A  B' where c1=2;
--#
-- source: t/myisam.test:623
insert into t1 values (1),(2),(3),(4);
--#
-- source: t/myisam.test:625
delete from t1 where c1 = 1;
--#
-- source: t/myisam.test:640
insert into t1 values (0),(1),(2),(3),(4);
--#
-- source: t/myisam.test:641
insert into t1 select NULL from t1;
--#
-- source: t/myisam.test:646
insert into t1 values (11);
--#
-- source: t/myisam.test:647
delete from t1 where a=11;
--#
-- source: t/myisam.test:690
create table t1 (
  a char(3), b char(4), c char(5), d char(6),
  key(a,b,c,d)
);
--#
-- source: t/myisam.test:694
insert into t1 values ('bcd','def1', NULL, 'zz');
--#
-- source: t/myisam.test:695
insert into t1 values ('bcd','def2', NULL, 'zz');
--#
-- source: t/myisam.test:696
insert into t1 values ('bce','def1', 'yuu', NULL);
--#
-- source: t/myisam.test:697
insert into t1 values ('bce','def2', NULL, 'quux');
--#
-- source: t/myisam.test:709
create table t1(
  cip INT NOT NULL,
  time TIME NOT NULL,
  score INT NOT NULL DEFAULT 0,
  bob TINYBLOB
);
--#
-- source: t/myisam.test:716
insert into t1 (cip, time) VALUES (1, '00:01'), (2, '00:02'), (3,'00:03');
--#
-- source: t/myisam.test:717
insert into t1 (cip, bob, time) VALUES (4, 'a', '00:04'), (5, 'b', '00:05'), 
                                       (6, 'c', '00:06');
--#
-- source: t/myisam.test:719
select * from t1 where bob is null and cip=1;
--#
-- source: t/myisam.test:720
create index bug on t1 (bob(22), cip, time);
--#
-- source: t/myisam.test:727
create table t1 (
  id1 int not null auto_increment,
  id2 int not null default '0',
  t text not null,
  primary key  (id1),
  key x (id2, t(32))
) engine=myisam;
--#
-- source: t/myisam.test:734
insert into t1 (id2, t) values
(10, 'abc'), (10, 'abc'), (10, 'abc'),
(20, 'abc'), (20, 'abc'), (20, 'def'),
(10, 'abc'), (10, 'abc');
--#
-- source: t/myisam.test:738
select count(*)   from t1 where id2 = 10;
--#
-- source: t/myisam.test:739
select count(id1) from t1 where id2 = 10;
--#
-- source: t/myisam.test:746
CREATE TABLE t1(a TINYINT, KEY(a)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:748
SELECT MAX(a) FROM t1 IGNORE INDEX(a);
--#
-- source: t/myisam.test:757
CREATE TABLE t1(a CHAR(9), b VARCHAR(7)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:758
INSERT INTO t1(a) VALUES('xxxxxxxxx'),('xxxxxxxxx');
--#
-- source: t/myisam.test:759
UPDATE t1 AS ta1,t1 AS ta2 SET ta1.b='aaaaaa',ta2.b='bbbbbb';
--#
-- source: t/myisam.test:768
CREATE TABLE t1 (
  `_id` int(11) NOT NULL default '0',
  `url` text,
  `email` text,
  `description` text,
  `loverlap` int(11) default NULL,
  `roverlap` int(11) default NULL,
  `lneighbor_id` int(11) default NULL,
  `rneighbor_id` int(11) default NULL,
  `length_` int(11) default NULL,
  `sequence` mediumtext,
  `name` text,
  `_obj_class` text NOT NULL,
  PRIMARY KEY  (`_id`),
  UNIQUE KEY `sequence_name_index` (`name`(50)),
  KEY (`length_`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/myisam.test:786
INSERT INTO t1 VALUES
  (1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample1',''),
  (2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample2',''),
  (3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample3',''),
  (4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample4',''),
  (5,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample5',''),
  (6,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample6',''),
  (7,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample7',''),
  (8,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample8',''),
  (9,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'sample9','');
--#
-- source: t/myisam.test:797
SELECT _id FROM t1;
--#
-- source: t/myisam.test:798
DELETE FROM t1 WHERE _id < 8;
--#
-- source: t/myisam.test:862
CREATE TABLE t1(a VARCHAR(16));
--#
-- source: t/myisam.test:863
INSERT INTO t1 VALUES('aaaaaaaa'),(NULL);
--#
-- source: t/myisam.test:864
UPDATE t1 AS ta1, t1 AS ta2 SET ta1.a='aaaaaaaaaaaaaaaa';
--#
-- source: t/myisam.test:871
UPDATE t1,t1 AS t2 SET t1.a=t1.a+2 WHERE t1.a=t2.a-1;
--#
-- source: t/myisam.test:878
CREATE TABLE t1 (c1 TEXT) AVG_ROW_LENGTH=70100 MAX_ROWS=4100100100;
--#
-- source: t/myisam.test:888
CREATE TABLE t1 (c1 TEXT NOT NULL, KEY c1 (c1(10))) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:890
INSERT INTO t1 VALUES
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)), (CHAR(9,65)),
  (''), (''), (''), (''),
  (' B'), (' B'), (' B'), (' B');
--#
-- source: t/myisam.test:1021
SELECT DISTINCT COUNT(*) FROM t1 WHERE c1 = '';
--#
-- source: t/myisam.test:1022
SELECT DISTINCT length(c1), c1 FROM t1 WHERE c1 = '';
--#
-- source: t/myisam.test:1023
SELECT DISTINCT COUNT(*) FROM t1 IGNORE INDEX (c1) WHERE c1 = '';
--#
-- source: t/myisam.test:1024
SELECT DISTINCT length(c1), c1 FROM t1 IGNORE INDEX (c1) WHERE c1 = '';
--#
-- source: t/myisam.test:1025
SELECT DISTINCT length(c1), c1 FROM t1 ORDER BY c1;
--#
-- source: t/myisam.test:1042
create table t1 (v varchar(65530), key(v)) charset latin1;
--#
-- source: t/myisam.test:1044
create table t1 (v varchar(65536));
--#
-- source: t/myisam.test:1047
create table t1 (v varchar(65530) character set utf8mb3);
--#
-- source: t/myisam.test:1053
create table t1 (v varchar(65535)) charset latin1;
--#
-- source: t/myisam.test:1069
insert into t1 values(6),(7);
--#
-- source: t/myisam.test:1072
delete from t1 where a>=3 and a<=4;
--#
-- source: t/myisam.test:1077
insert into t1 values (8),(9);
--#
-- source: t/myisam.test:1081
insert into t1 values (10),(11),(12);
--#
-- source: t/myisam.test:1088
create table t1 (a int, b varchar(30) default "hello");
--#
-- source: t/myisam.test:1089
insert into t1 (a) values (1),(2),(3),(4),(5);
--#
-- source: t/myisam.test:1094
insert into t1 (a) values(6),(7);
--#
-- source: t/myisam.test:1102
insert into t1 (a) values (8),(9);
--#
-- source: t/myisam.test:1106
insert into t1 (a) values (10),(11),(12);
--#
-- source: t/myisam.test:1107
select a from t1;
--#
-- source: t/myisam.test:1118
insert into t1 values (1),(2),(3),(4),(NULL),(NULL),(NULL),(NULL);
--#
-- source: t/myisam.test:1133
create table t1 (c1 int) engine=myisam pack_keys=0;
--#
-- source: t/myisam.test:1134
create table t2 (c1 int) engine=myisam pack_keys=1;
--#
-- source: t/myisam.test:1135
create table t3 (c1 int) engine=myisam pack_keys=default;
--#
-- source: t/myisam.test:1144
CREATE TABLE t1(a INT, b INT, KEY inx (a), UNIQUE KEY uinx (b)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1145
INSERT INTO t1(a,b) VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: t/myisam.test:1146
SELECT a FROM t1 FORCE INDEX (inx) WHERE a=1;
--#
-- source: t/myisam.test:1149
SELECT a FROM t1 USE INDEX (inx) WHERE a=1;
--#
-- source: t/myisam.test:1150
SELECT b FROM t1 FORCE INDEX (uinx) WHERE b=1;
--#
-- source: t/myisam.test:1151
SELECT b FROM t1 USE INDEX (uinx) WHERE b=1;
--#
-- source: t/myisam.test:1152
SELECT a FROM t1 FORCE INDEX (inx,uinx) WHERE a=1;
--#
-- source: t/myisam.test:1160
CREATE TABLE t1 (c1 INT, c2 INT, UNIQUE INDEX (c1), INDEX (c2)) ENGINE=MYISAM;
--#
-- source: t/myisam.test:1197
CREATE TABLE t1 (id int NOT NULL, ref int NOT NULL, INDEX (id)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1203
SELECT * FROM t1 AS a INNER JOIN t1 AS b USING (id) WHERE a.ref < b.ref;
--#
-- source: t/myisam.test:1205
DELETE FROM a USING t1 AS a INNER JOIN t1 AS b USING (id) WHERE a.ref < b.ref;
--#
-- source: t/myisam.test:1214
CREATE TABLE t1 (a INT) ENGINE=MyISAM CHECKSUM=1 ROW_FORMAT=DYNAMIC;
--#
-- source: t/myisam.test:1216
UPDATE t1 SET a=1;
--#
-- source: t/myisam.test:1219
INSERT INTO t1 VALUES (0), (5), (4), (2);
--#
-- source: t/myisam.test:1220
UPDATE t1 SET a=2;
--#
-- source: t/myisam.test:1229
CREATE TABLE t1(
a VARCHAR(1), b VARCHAR(1), c VARCHAR(1),
f VARCHAR(1), g VARCHAR(1), h VARCHAR(1),
i VARCHAR(1), j VARCHAR(1), k VARCHAR(1)) CHECKSUM=1;
--#
-- source: t/myisam.test:1233
INSERT INTO t1 VALUES('', '', '', '', '', '', '', '', '');
--#
-- source: t/myisam.test:1244
SELECT 1 FROM t1 AS a1, t1 AS a2, t1 AS a3, t1 AS a4 FOR UPDATE;
--#
-- source: t/myisam.test:1246
SELECT TABLE_ROWS, DATA_LENGTH FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME='t1';
--#
-- source: t/myisam.test:1258
create table t1 (a int not null, key `a` (a) key_block_size=1024);
--#
-- source: t/myisam.test:1262
create table t1 (a int not null, key `a` (a) key_block_size=2048);
--#
-- source: t/myisam.test:1266
create table t1 (a varchar(2048), key `a` (a));
--#
-- source: t/myisam.test:1270
create table t1 (a varchar(2048), key `a` (a) key_block_size=1024);
--#
-- source: t/myisam.test:1274
create table t1 (a int not null, b varchar(2048), key (a), key(b)) key_block_size=1024;
--#
-- source: t/myisam.test:1285
create table t1 (a int not null, b varchar(2048), key (a), key(b)) key_block_size=8192;
--#
-- source: t/myisam.test:1289
create table t1 (a int not null, b varchar(2048), key (a) key_block_size=1024, key(b)) key_block_size=8192;
--#
-- source: t/myisam.test:1293
create table t1 (a int not null, b int, key (a) key_block_size=1024, key(b) key_block_size=8192) key_block_size=16384;
--#
-- source: t/myisam.test:1300
create table t1 (a int not null, key `a` (a) key_block_size=512);
--#
-- source: t/myisam.test:1304
create table t1 (a varchar(2048), key `a` (a) key_block_size=1000000000000000000);
--#
-- source: t/myisam.test:1308
create table t1 (a int not null, key `a` (a) key_block_size=1025);
--#
-- source: t/myisam.test:1313
create table t1 (a int not null, key key_block_size=1024 (a));
--#
-- source: t/myisam.test:1315
create table t1 (a int not null, key `a` key_block_size=1024 (a));
--#
-- source: t/myisam.test:1320
CREATE TABLE t1 (
  c1 INT,
  c2 VARCHAR(300),
  KEY (c1) KEY_BLOCK_SIZE 1024,
  KEY (c2) KEY_BLOCK_SIZE 8192
  ) charset latin1;
--#
-- source: t/myisam.test:1326
INSERT INTO t1 VALUES (10, REPEAT('a', CEIL(RAND(10) * 300))),
  (11, REPEAT('b', CEIL(RAND() * 300))),
  (12, REPEAT('c', CEIL(RAND() * 300))),
  (13, REPEAT('d', CEIL(RAND() * 300))),
  (14, REPEAT('e', CEIL(RAND() * 300))),
  (15, REPEAT('f', CEIL(RAND() * 300))),
  (16, REPEAT('g', CEIL(RAND() * 300))),
  (17, REPEAT('h', CEIL(RAND() * 300))),
  (18, REPEAT('i', CEIL(RAND() * 300))),
  (19, REPEAT('j', CEIL(RAND() * 300))),
  (20, REPEAT('k', CEIL(RAND() * 300))),
  (21, REPEAT('l', CEIL(RAND() * 300))),
  (22, REPEAT('m', CEIL(RAND() * 300))),
  (23, REPEAT('n', CEIL(RAND() * 300))),
  (24, REPEAT('o', CEIL(RAND() * 300))),
  (25, REPEAT('p', CEIL(RAND() * 300))),
  (26, REPEAT('q', CEIL(RAND() * 300))),
  (27, REPEAT('r', CEIL(RAND() * 300))),
  (28, REPEAT('s', CEIL(RAND() * 300))),
  (29, REPEAT('t', CEIL(RAND() * 300))),
  (30, REPEAT('u', CEIL(RAND() * 300))),
  (31, REPEAT('v', CEIL(RAND() * 300))),
  (32, REPEAT('w', CEIL(RAND() * 300))),
  (33, REPEAT('x', CEIL(RAND() * 300))),
  (34, REPEAT('y', CEIL(RAND() * 300))),
  (35, REPEAT('z', CEIL(RAND() * 300)));
--#
-- source: t/myisam.test:1356
DELETE FROM t1 WHERE c1 >= 10;
--#
-- source: t/myisam.test:1367
CREATE TABLE t1 (
  c1 CHAR(130),
  c2 VARCHAR(1)
) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1371
INSERT INTO t1 VALUES(REPEAT("a",128), 'b');
--#
-- source: t/myisam.test:1403
INSERT INTO t1 VALUES('b', 'b');
--#
-- source: t/myisam.test:1404
INSERT INTO t1 VALUES('c', 'b');
--#
-- source: t/myisam.test:1405
DELETE FROM t1 WHERE c1='b';
--#
-- source: t/myisam.test:1415
CREATE TABLE t1 (
  c1 CHAR(130),
  c2 VARCHAR(1),
  KEY (c1)
) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1429
INSERT INTO t1 VALUES ('a', 'b');
--#
-- source: t/myisam.test:1435
UPDATE t1 SET c1=REPEAT("a",128) LIMIT 90;
--#
-- source: t/myisam.test:1448
CREATE TABLE t1 (
  c1 CHAR(50),
  c2 VARCHAR(1)
) ENGINE=MyISAM DEFAULT CHARSET utf8mb3;
--#
-- source: t/myisam.test:1499
CREATE TABLE t1 (
  c1 CHAR(50),
  c2 VARCHAR(1),
  KEY (c1)
) ENGINE=MyISAM DEFAULT CHARSET utf8mb3;
--#
-- source: t/myisam.test:1533
CREATE TABLE t1 (
  c1 VARCHAR(10) NOT NULL,
  c2 CHAR(10) DEFAULT NULL,
  c3 VARCHAR(10) NOT NULL,
  KEY (c1),
  KEY (c2)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 PACK_KEYS=0;
--#
-- source: t/myisam.test:1548
CREATE TABLE t1 (
  c INT,
  d bit(1),
  e INT,
  f VARCHAR(1),
  g BIT(1),
  h BIT(1),
  KEY (h, d, e, g)
);
--#
-- source: t/myisam.test:1557
INSERT INTO t1 VALUES
  (  3, 1, 1, 'a', 0, 0 ),
  (  3, 1, 5, 'a', 0, 0 ),
  ( 10, 1, 2, 'a', 0, 1 ),
  ( 10, 1, 3, 'a', 0, 1 ),
  ( 10, 1, 4, 'a', 0, 1 );
--#
-- source: t/myisam.test:1564
SELECT f FROM t1 WHERE d = 1 AND e = 2 AND g = 0 AND h = 1;
--#
-- source: t/myisam.test:1566
SELECT h+0, d + 0, e, g + 0 FROM t1;
--#
-- source: t/myisam.test:1575
CREATE TABLE t1 (line LINESTRING NOT NULL) engine=myisam;
--#
-- source: t/myisam.test:1577
INSERT INTO t1 VALUES (ST_GeomFromText("POINT(0 0)"));
--#
-- source: t/myisam.test:1579
CREATE TABLE t2 (line LINESTRING NOT NULL) engine=myisam;
--#
-- source: t/myisam.test:1581
INSERT INTO t2 VALUES (ST_GeomFromText("POINT(0 0)"));
--#
-- source: t/myisam.test:1583
CREATE TABLE t3 select * from t1;
--#
-- source: t/myisam.test:1592
CREATE TABLE t1(a INT, b CHAR(10), KEY(a), KEY(b)) charset latin1;
--#
-- source: t/myisam.test:1593
INSERT INTO t1 VALUES(1,'0'),(2,'0'),(3,'0'),(4,'0'),(5,'0'),
                     (6,'0'),(7,'0');
--#
-- source: t/myisam.test:1595
INSERT INTO t1 SELECT a+10,b FROM t1;
--#
-- source: t/myisam.test:1596
INSERT INTO t1 SELECT a+20,b FROM t1;
--#
-- source: t/myisam.test:1597
INSERT INTO t1 SELECT a+40,b FROM t1;
--#
-- source: t/myisam.test:1598
INSERT INTO t1 SELECT a+80,b FROM t1;
--#
-- source: t/myisam.test:1599
INSERT INTO t1 SELECT a+160,b FROM t1;
--#
-- source: t/myisam.test:1600
INSERT INTO t1 SELECT a+320,b FROM t1;
--#
-- source: t/myisam.test:1601
INSERT INTO t1 SELECT a+640,b FROM t1;
--#
-- source: t/myisam.test:1602
INSERT INTO t1 SELECT a+1280,b FROM t1;
--#
-- source: t/myisam.test:1603
INSERT INTO t1 SELECT a+2560,b FROM t1;
--#
-- source: t/myisam.test:1604
INSERT INTO t1 SELECT a+5120,b FROM t1;
--#
-- source: t/myisam.test:1620
CREATE TABLE t1(a INT, b LONGTEXT, UNIQUE(a));
--#
-- source: t/myisam.test:1621
REPLACE INTO t1 VALUES
(1, REPEAT('a', 129015)),(1, NULL),
(2, NULL),(3, NULL),(4, NULL),(5, NULL),(6, NULL),(7, NULL),
(1, REPEAT('b', 129016)),(1, NULL),
(1, REPEAT('c', 129015)),(1, REPEAT('d', 129015));
--#
-- source: t/myisam.test:1634
CREATE TABLE t1(a INT, b BIT(1));
--#
-- source: t/myisam.test:1635
INSERT INTO t1 VALUES(1, 0), (2, 1);
--#
-- source: t/myisam.test:1645
CREATE TABLE t1(a CHAR(255), KEY(a)) charset latin1;
--#
-- source: t/myisam.test:1646
SELECT * FROM t1, t1 AS a1;
--#
-- source: t/myisam.test:1648
INSERT INTO t1 VALUES
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),('0'),
('0'),('0'),('0'),('0'),('0'),('0'),('0');
--#
-- source: t/myisam.test:1666
INSERT INTO t1 VALUES('1');
--#
-- source: t/myisam.test:1667
SELECT * FROM t1, t1 AS a1 WHERE t1.a=1 AND a1.a=1;
--#
-- source: t/myisam.test:1677
DELETE FROM t1 WHERE a=1;
--#
-- source: t/myisam.test:1708
CREATE TABLE t1 (
  a int NOT NULL
) engine= myisam;
--#
-- source: t/myisam.test:1712
CREATE TABLE t2 (
  a int NOT NULL,
  b int NOT NULL,
  filler char(100) DEFAULT NULL,
  KEY a (a,b)
) engine= myisam;
--#
-- source: t/myisam.test:1720
insert into t2 select A.a + 10 *B.a, 1, 'filler' from t1 A, t1 B;
--#
-- source: t/myisam.test:1722
explain select * from t1, t2 where t2.a=t1.a and t2.b + 1;
--#
-- source: t/myisam.test:1724
select * from t1, t2 where t2.a=t1.a and t2.b + 1;
--#
-- source: t/myisam.test:1740
SELECT @@global.myisam_recover_options;
--#
-- source: t/myisam.test:1741
CREATE TABLE t1 (a INT, KEY (a)) ENGINE=MyISAM;
--#
-- source: t/myisam.test:1764
CREATE TABLE t1 (f1 year, key k1(f1)) ENGINE=MYISAM;
--#
-- source: t/myisam.test:1765
INSERT INTO t1 VALUES(0000),(0000);
--#
-- source: t/myisam.test:1766
SELECT * FROM t1 FORCE INDEX(k1) WHERE f1 = 'lhsi';
--#
-- source: t/myisam.test:1774
CREATE TABLE t1 (
  col1 VARCHAR(255) DEFAULT NULL,
  col1_id INT(11) DEFAULT NULL,
  KEY col1 (col1),
  KEY col1_id (col1_id)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:1781
INSERT INTO t1 (col1, col1_id) VALUES
  ('5cm', 10000), ('people', 10000), ('king', 10000), ('queen', 10000),
  ('minister', 10000), ('servent', 13000);
--#
-- source: t/myisam.test:1784
INSERT INTO t1 (col1, col1_id)
  SELECT col1, col1_id FROM t1 WHERE col1 <> '5cm';
--#
-- source: t/myisam.test:1790
INSERT INTO t1 (col1, col1_id) VALUES
  ('5cm ', 10000), ('5cm ', 10000);
--#
-- source: t/myisam.test:1792
SELECT col1, hex(col1), col1_id, count(*) from t1
  WHERE col1= '5cm' GROUP BY hex(col1), col1_id;
--#
-- source: t/myisam.test:1794
UPDATE t1 SET col1_id= 1414 WHERE col1= '5cm';
--#
-- source: t/myisam.test:1795
SELECT count(*) FROM t1 WHERE col1= '5cm';
--#
-- source: t/myisam.test:1796
SELECT count(*) FROM t1 WHERE col1_id= 1414;
--#
-- source: t/myisam.test:1797
DELETE FROM t1 WHERE col1= '5cm';
--#
-- source: t/myisam.test:1804
CREATE TABLE t1 (
  col1 VARCHAR(255) DEFAULT NULL,
  col1_dummy VARCHAR(25) DEFAULT NULL,
  col1_id INT(11) DEFAULT NULL,
  col1_id_dummy INT(10) DEFAULT NULL,

  KEY col1 (col1, col1_dummy),
  KEY col1_id (col1, col1_id_dummy)
) charset latin1 ENGINE=MyISAM;
--#
-- source: t/myisam.test:1814
INSERT INTO t1 (col1, col1_dummy, col1_id, col1_id_dummy) VALUES
  ('5cm', '5cm' , 10000, 100), ('people', 'people', 10000, 100),
  ('king', 'king' , 10000, 100), ('queen', 'queen', 10000, 100),
  ('minister', 'minister', 10000, 100), ('servent', 'servent', 13000, 100);
--#
-- source: t/myisam.test:1818
INSERT INTO t1 (col1, col1_dummy, col1_id, col1_id_dummy)
  SELECT col1, col1_dummy, col1_id, col1_id_dummy FROM t1
    WHERE col1 <> '5cm';
--#
-- source: t/myisam.test:1827
INSERT INTO t1 (col1, col1_dummy, col1_id, col1_id_dummy) VALUES
  ('5cm ', '5cm ',  10000, 100), ('5cm ', '5cm ', 10000, 100);
--#
-- source: t/myisam.test:1831
UPDATE t1 SET col1_id= 1414 WHERE col1= '5cm' AND col1_dummy= '5cm';
--#
-- source: t/myisam.test:1834
DELETE FROM t1 WHERE col1= '5cm' AND col1_dummy= '5cm';
--#
-- source: t/myisam_crash_before_flush_keys.test:20
CREATE TABLE t1(a INT, 
                b INT, 
                PRIMARY KEY(a , b), 
                KEY(b)) ENGINE=MyISAM DELAY_KEY_WRITE = 1;
--#
-- source: t/myisam_crash_before_flush_keys.test:24
INSERT INTO t1 VALUES (1,2),(2,3),(3,4),(4,5),(5,6);
--#
-- source: t/myisam_debug.test:13
CREATE TABLE `t1` (
`id` BIGINT(20) ,
`id1` BIGINT(20) AUTO_INCREMENT,
 KEY(id1), KEY(id)
) ENGINE=MyISAM;
--#
-- source: t/myisam_debug.test:19
CREATE TABLE `t2` (
`id` BIGINT(20) ,
`id1` BIGINT(20) AUTO_INCREMENT,
 KEY (id1), KEY(id)
) ENGINE=MyISAM;
--#
-- source: t/myisam_debug.test:25
INSERT INTO t2 (id) VALUES (123);
--#
-- source: t/myisam_debug.test:30
INSERT INTO t2 (id) SELECT id  FROM t2;
--#
-- source: t/myisam_debug.test:45
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE STATE = "wait_in_enable_indexes" AND 
  INFO = "INSERT INTO t1(id) SELECT id  FROM t2";
--#
-- source: t/myisam_debug.test:50
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST
WHERE STATE = 'wait_in_enable_indexes' AND 
INFO = "INSERT INTO t1(id) SELECT id  FROM t2" 
INTO @thread_id;
--#
-- source: t/myisam_mrr.test:32
select @@read_rnd_buffer_size;
--#
-- source: t/myisam_optimize_table.test:15
CREATE TABLE t1(id int, name varchar(255), description varchar(255), count int, primary key(id)) ENGINE=myisam;
--#
-- source: t/myisam_optimize_table.test:16
INSERT INTO t1 VALUES (1, "test1", "description1", 1), (2, "test2", "description2", 2), (3, "test3", "description3", 3);
--#
-- source: t/myisam_optimize_table.test:19
SELECT * FROM test_bug30869674.t1;
--#
-- source: t/myisam_optimize_table.test:21
UPDATE t1 SET name="testing test2" WHERE id=2;
--#
-- source: t/myisam_row_rpl.test:20
CREATE TABLE tmp (a VARCHAR(10), b INT) ENGINE=Memory;
--#
-- source: t/myisam_row_rpl.test:21
INSERT INTO tmp VALUES ('aZa', 1), ('zAz', 2), ('M', 3);
--#
-- source: t/myisam_row_rpl.test:23
INSERT INTO tmp SELECT * FROM tmp;
--#
-- source: t/myisam_row_rpl.test:35
CREATE TABLE t
(a VARCHAR(10),
 b INT,
 KEY a (a))
ENGINE = MyISAM;
--#
-- source: t/myisam_row_rpl.test:43
INSERT INTO t SELECT * FROM tmp;
--#
-- source: t/myisam_row_rpl.test:48
SELECT COUNT(*) FROM t WHERE b > -1;
--#
-- source: t/myisam_skip_lock_nowait.test:19
CREATE TABLE t1 ( a INT, b INT) ENGINE=MyISAM;
--#
-- source: t/myisam_skip_lock_nowait.test:34
SELECT * FROM t2 WHERE a=20 FOR UPDATE ;
--#
-- source: t/myisampack.test:15
CREATE TABLE t1(c1 DOUBLE, c2 DOUBLE, c3 DOUBLE, c4 DOUBLE, c5 DOUBLE,
  c6 DOUBLE, c7 DOUBLE, c8 DOUBLE, c9 DOUBLE, a INT PRIMARY KEY);
--#
-- source: t/myisampack.test:17
INSERT INTO t1 VALUES
(-3.31168791059336e-06,-3.19054655887874e-06,-1.06528081684847e-05,-1.227278240089e-06,-1.66718069164799e-06,-2.59038972510885e-06,-2.83145227805303e-06,-4.09678491270648e-07,-2.22610091291797e-06,6),
(0.0030743000272545,2.53222044316438e-05,2.78674650061845e-05,1.95914465544536e-05,1.7347572525984e-05,1.87513810069614e-05,1.69882826885005e-05,2.44449336987598e-05,1.89914629921774e-05,9),
(2.85229319423495e-05,3.05970988282259e-05,3.77161100113133e-05,2.3055238978766e-05,2.08241267364615e-05,2.28009504270553e-05,2.12070165658947e-05,2.84350091565409e-05,2.3366822910704e-05,3),
(0,0,0,0,0,0,0,0,0,12),
(3.24544577570754e-05,3.44619021870993e-05,4.37561613201124e-05,2.57556808726748e-05,2.3195354640561e-05,2.58532400758869e-05,2.34934241667179e-05,3.1621640063232e-05,2.58229982746189e-05,19),
(2.53222044316438e-05,0.00445071933455582,2.97447268116016e-05,2.12379514059868e-05,1.86777776502663e-05,2.0170058676712e-05,1.8946030385445e-05,2.66040037173511e-05,2.09161899668946e-05,20),
(3.03462382611645e-05,3.26517930083994e-05,3.5242025468662e-05,2.53219745106391e-05,2.24384532945004e-05,2.4052346047657e-05,2.23865572957053e-05,3.1634313969082e-05,2.48285463481801e-05,21),
(1.95914465544536e-05,2.12379514059868e-05,2.27808649037128e-05,0.000341724375366877,1.4512761275113e-05,1.56475828693953e-05,1.44372366441415e-05,2.07952121981765e-05,1.61488256935919e-05,28),
(1.7347572525984e-05,1.86777776502663e-05,2.04116907052727e-05,1.4512761275113e-05,0.000432162526082388,1.38116514014465e-05,1.2712914948904e-05,1.82503165178506e-05,1.43043075345922e-05,30),
(1.68339762136661e-05,1.77836497166611e-05,2.36328309295222e-05,1.30183423732016e-05,1.18674654241553e-05,1.32467273128652e-05,1.24581739117775e-05,1.55624190959406e-05,1.33010638508213e-05,31),
(1.89643062824415e-05,2.06997140070717e-05,2.29045490159364e-05,1.57918175731019e-05,1.39864987449492e-05,1.50580274578455e-05,1.45908734129609e-05,1.95329296993327e-05,1.5814709481221e-05,32),
(1.69882826885005e-05,1.8946030385445e-05,2.00820439721439e-05,1.44372366441415e-05,1.2712914948904e-05,1.35209686474184e-05,0.00261563314789896,1.78285095864627e-05,1.46699314500019e-05,34),
(2.0278186540684e-05,2.18923409729654e-05,2.39981539939738e-05,1.71774589459438e-05,1.54654355357383e-05,1.62731485707636e-05,1.49253140625051e-05,2.18229800160297e-05,1.71923561673718e-05,35),
(2.44449336987598e-05,2.66040037173511e-05,2.84860148925308e-05,2.07952121981765e-05,1.82503165178506e-05,1.97667730441441e-05,1.78285095864627e-05,0.00166478601822712,2.0299952103232e-05,36),
(1.89914629921774e-05,2.09161899668946e-05,2.26026841007872e-05,1.61488256935919e-05,1.43043075345922e-05,1.52609063290127e-05,1.46699314500019e-05,2.0299952103232e-05,0.00306670170971682,39),
(0,0,0,0,0,0,0,0,0,41),
(0,0,0,0,0,0,0,0,0,17),
(0,0,0,0,0,0,0,0,0,18),
(2.51880677333017e-05,2.63051795435778e-05,2.79874748974906e-05,2.02888886670845e-05,1.8178636318197e-05,1.91308527003585e-05,1.83260023644133e-05,2.4422300558171e-05,1.96411467520551e-05,44),
(2.22402118719591e-05,2.37546284320705e-05,2.58463051055541e-05,1.83391609130854e-05,1.6300720519646e-05,1.74559091886791e-05,1.63733785575587e-05,2.26616253279828e-05,1.79541237435621e-05,45),
(3.01092775359837e-05,3.23865212934412e-05,4.09444584045994e-05,0,2.15470966302776e-05,2.39082636344032e-05,2.28296706429177e-05,2.9007671511595e-05,2.44201138973326e-05,46);
--#
-- source: t/myisampack.test:55
create table t1(f1 int, f2 char(255));
--#
-- source: t/myisampack.test:56
insert into t1 values(1, 'foo'), (2, 'bar');
--#
-- source: t/myisampack.test:79
CREATE TABLE  t1(f1 VARCHAR(200), f2 TEXT);
--#
-- source: t/myisampack.test:80
INSERT INTO  t1 VALUES ('foo', 'foo1'), ('bar', 'bar1');
--#
-- source: t/myisampack.test:100
CREATE TABLE mysql_db1.t1 (c1 VARCHAR(5), c2 int);
--#
-- source: t/myisampack.test:101
CREATE INDEX i1 ON mysql_db1.t1 (c1, c2);
--#
-- source: t/myisampack.test:102
INSERT INTO mysql_db1.t1 VALUES ('A',1);
--#
-- source: t/myisampack.test:103
INSERT INTO mysql_db1.t1 SELECT * FROM mysql_db1.t1;
--#
-- source: t/myisampack.test:117
SELECT COUNT(*) FROM mysql_db1.t1 WHERE c2 < 5;
--#
-- source: t/myisampack.test:124
INSERT INTO t1 VALUES('aaaa'),('bbbb'),('cccc');
--#
-- source: t/myisampack.test:134
CREATE TABLE t1(a CHAR(30), FULLTEXT(a));
--#
-- source: t/myisampack.test:170
CREATE TABLE db1.t1(c1 INT) ENGINE=MyISAM;
--#
-- source: t/myisampack.test:203
CREATE TABLE t1(a CHAR(4)) ENGINE=MYISAM;
--#
-- source: t/myisampack.test:204
SELECT table_rows, row_format, table_comment FROM information_schema.tables
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME='t1';
--#
-- source: t/mysql-bug41486.test:30
CREATE TABLE t1(data LONGBLOB);
--#
-- source: t/mysql-bug41486.test:31
INSERT INTO t1 SELECT REPEAT('1', 2*1024*1024);
--#
-- source: t/mysql-bug41486.test:43
SELECT LENGTH(data) FROM t1;
