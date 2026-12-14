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
-- source: t/ctype_utf8.test:785
select * from t1 where 'd' < s1 and s1 = 'CH';
--#
-- source: t/ctype_utf8.test:786
select * from t1 where s1 = 'cH' and s1 <> 'ch';
--#
-- source: t/ctype_utf8.test:787
select * from t1 where 'cH' = s1 and s1 <> 'ch';
--#
-- source: t/ctype_utf8.test:793
create table t1 (a varchar(255)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:794
insert into t1 values (1.0);
--#
-- source: t/ctype_utf8.test:801
create table t1 (
 id int not null,
 city varchar(20) not null,
 key (city(7),id)
) character set=utf8mb3;
--#
-- source: t/ctype_utf8.test:806
insert into t1 values (1,'Durban North');
--#
-- source: t/ctype_utf8.test:807
insert into t1 values (2,'Durban');
--#
-- source: t/ctype_utf8.test:808
select * from t1 where city = 'Durban';
--#
-- source: t/ctype_utf8.test:809
select * from t1 where city = 'Durban ';
--#
-- source: t/ctype_utf8.test:816
create table t1 (x set('A', 'B') default 0) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:818
create table t1 (x enum('A', 'B') default 0) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:827
CREATE TABLE t1 (
  `id` int(20) NOT NULL auto_increment,
  `country` varchar(100) NOT NULL default '',
  `shortcode` varchar(100) NOT NULL default '',
  `operator` varchar(100) NOT NULL default '',
  `momid` varchar(30) NOT NULL default '',
  `keyword` varchar(160) NOT NULL default '',
  `content` varchar(160) NOT NULL default '',
  `second_token` varchar(160) default NULL,
  `gateway_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  `msisdn` varchar(15) NOT NULL default '',
  PRIMARY KEY  (`id`),
  UNIQUE KEY `MSCCSPK_20030521130957121` (`momid`),
  KEY `IX_mobile_originated_message_keyword` (`keyword`),
  KEY `IX_mobile_originated_message_created` (`created`),
  KEY `IX_mobile_originated_message_support` (`msisdn`,`momid`,`keyword`,`gateway_id`,`created`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:850
CREATE TABLE t2 (
  `msisdn` varchar(15) NOT NULL default '',
  `operator_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY `PK_user` (`msisdn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:857
INSERT INTO t2 VALUES ('1234567890',2,'2005-05-24 13:53:25');
--#
-- source: t/ctype_utf8.test:860
SELECT content, t2.msisdn FROM t1, t2 WHERE t1.msisdn = '1234567890';
--#
-- source: t/ctype_utf8.test:869
create table t1 (a char(20) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:872
select char_length(a), length(a), a from t1 order by a;
--#
-- source: t/ctype_utf8.test:886
select 'a\\' like 'a\\';
--#
-- source: t/ctype_utf8.test:887
select 'aa\\' like 'a%\\';
--#
-- source: t/ctype_utf8.test:889
create table t1 (a char(10), key(a)) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:892
select * from t1 where a like concat("abc","%");
--#
-- source: t/ctype_utf8.test:893
select * from t1 where a like "ABC%";
--#
-- source: t/ctype_utf8.test:896
select * from t1 where a like "%a%";
--#
-- source: t/ctype_utf8.test:897
select * from t1 where a like "%abcd%";
--#
-- source: t/ctype_utf8.test:898
select * from t1 where a like "%abc\d%";
--#
-- source: t/ctype_utf8.test:905
CREATE TABLE t1 (
  a varchar(255) NOT NULL default '',
  KEY a (a)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:919
create table t1 (a varchar(255)) default charset=utf8mb3;
--#
-- source: t/ctype_utf8.test:920
select * from t1 where find_in_set('-1', a);
--#
-- source: t/ctype_utf8.test:927
insert into t1 values (48),(49),(50);
--#
-- source: t/ctype_utf8.test:929
select distinct char(a) from t1;
--#
-- source: t/ctype_utf8.test:935
CREATE TABLE t1 (t TINYTEXT CHARACTER SET utf8mb3);
--#
-- source: t/ctype_utf8.test:936
INSERT INTO t1 VALUES(REPEAT('a', 100));
--#
-- source: t/ctype_utf8.test:937
CREATE TEMPORARY TABLE t2 SELECT COALESCE(t) AS bug FROM t1;
--#
-- source: t/ctype_utf8.test:938
SELECT LENGTH(bug) FROM t2;
--#
-- source: t/ctype_utf8.test:945
CREATE TABLE t1 (item varchar(255)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:946
INSERT INTO t1 VALUES (N'\\');
--#
-- source: t/ctype_utf8.test:947
INSERT INTO t1 VALUES (_utf8mb3'\\');
--#
-- source: t/ctype_utf8.test:948
INSERT INTO t1 VALUES (N'Cote d\'Ivoire');
--#
-- source: t/ctype_utf8.test:949
INSERT INTO t1 VALUES (_utf8mb3'Cote d\'Ivoire');
--#
-- source: t/ctype_utf8.test:950
SELECT item FROM t1 ORDER BY item;
--#
-- source: t/ctype_utf8.test:960
CREATE TABLE t1(a VARCHAR(255), KEY(a)) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:962
INSERT INTO t1 VALUES('uu');
--#
-- source: t/ctype_utf8.test:964
INSERT INTO t1 VALUES('uU');
--#
-- source: t/ctype_utf8.test:968
INSERT INTO t1 VALUES('uuABC');
--#
-- source: t/ctype_utf8.test:970
INSERT INTO t1 VALUES('UuABC');
--#
-- source: t/ctype_utf8.test:974
alter table t1 add b int;
--#
-- source: t/ctype_utf8.test:977
delete from t1 where b=1;
--#
-- source: t/ctype_utf8.test:982
delete from t1 where b=3;
--#
-- source: t/ctype_utf8.test:991
create table t1 (s1 char(5) character set utf8mb3);
--#
-- source: t/ctype_utf8.test:994
create index it1 on t1 (s1);
--#
-- source: t/ctype_utf8.test:996
delete from t1 where s1 = 'Y';
--#
-- source: t/ctype_utf8.test:1001
create table t1 (s1 char(5) character set utf8mb3 COLLATE utf8mb3_unicode_ci);
--#
-- source: t/ctype_utf8.test:1011
create table t1 (s1 char(5) character set utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_utf8.test:1023
create table t1 (a varchar(30) not null primary key)
engine=innodb  default character set utf8mb3 COLLATE utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1032
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb3 COLLATE utf8mb3_unicode_ci;
--#
-- source: t/ctype_utf8.test:1041
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb3 COLLATE utf8mb3_bin;
--#
-- source: t/ctype_utf8.test:1056
CREATE TABLE t1 (id int PRIMARY KEY,
                 a varchar(16) COLLATE utf8mb3_unicode_ci NOT NULL default '',
                 b int,
                 f varchar(128) default 'XXX',
                 INDEX (a(4))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
--#
-- source: t/ctype_utf8.test:1062
INSERT INTO t1(id, a, b) VALUES
  (1, 'cccc', 50), (2, 'cccc', 70), (3, 'cccc', 30),
  (4, 'cccc', 30), (5, 'cccc', 20), (6, 'bbbbbb', 40),
  (7, 'dddd', 30), (8, 'aaaa', 10), (9, 'aaaa', 50),
  (10, 'eeeee', 40), (11, 'bbbbbb', 60);
--#
-- source: t/ctype_utf8.test:1069
SELECT id, a, b FROM t1;
--#
-- source: t/ctype_utf8.test:1072
SELECT id, a, b FROM t1 WHERE a BETWEEN 'aaaa' AND 'bbbbbb';
--#
-- source: t/ctype_utf8.test:1075
SELECT id, a FROM t1 WHERE a='bbbbbb';
--#
-- source: t/ctype_utf8.test:1076
SELECT id, a FROM t1 WHERE a='bbbbbb' ORDER BY b;
--#
-- source: t/ctype_utf8.test:1086
CREATE TABLE t1 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1096
CREATE TABLE t2 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/ctype_utf8.test:1101
INSERT INTO t2 VALUES
 ('Kali Kali 2-4'), ('Kali Kali 2-4'),
 ('Kali Kali 2+4'), ('Kali Kali 2+4'),
 ('Kali Kali 2-6'), ('Kali Kali 2-6');
--#
-- source: t/ctype_utf8.test:1105
INSERT INTO t2 SELECT * FROM t2;
--#
-- source: t/ctype_utf8.test:1108
SELECT a FROM t2 WHERE a LIKE 'Kali Kali 2+4';
--#
-- source: t/ctype_utf8.test:1112
EXPLAIN SELECT a FROM t2 WHERE a LIKE 'Kali Kali 2+4';
--#
-- source: t/ctype_utf8.test:1113
EXPLAIN SELECT a FROM t2 WHERE a = 'Kali Kali 2+4';
--#
-- source: t/ctype_utf8.test:1117
CREATE TABLE t1 (
  a char(255) DEFAULT '', 
  KEY(a(10))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1127
CREATE TABLE t1 (
  a char(255) DEFAULT ''
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;
--#
-- source: t/ctype_utf8.test:1144
CREATE TABLE t1 (
  id int(11) NOT NULL default '0',
  tid int(11) NOT NULL default '0',
  val text NOT NULL,
  INDEX idx(tid, val(10))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1158
SELECT * FROM t1 WHERE tid=72 and val LIKE 'VOLNY ADSL';
--#
-- source: t/ctype_utf8.test:1173
create table t1(a char(200) COLLATE utf8mb3_unicode_ci NOT NULL default '')
  default charset=utf8mb3 collate=utf8mb3_unicode_ci;
--#
-- source: t/ctype_utf8.test:1175
insert into t1 values (unhex('65')), (unhex('C3A9')), (unhex('65'));
--#
-- source: t/ctype_utf8.test:1181
explain select distinct a from t1;
--#
-- source: t/ctype_utf8.test:1182
select distinct a from t1;
--#
-- source: t/ctype_utf8.test:1183
explain select a from t1 group by a;
--#
-- source: t/ctype_utf8.test:1184
select a from t1 group by a;
--#
-- source: t/ctype_utf8.test:1191
create table t1(a char(10)) default charset utf8mb3;
--#
-- source: t/ctype_utf8.test:1192
insert into t1 values ('123'), ('456');
--#
-- source: t/ctype_utf8.test:1198
explain
  select substr(z.a,-1), z.a from t1 as y join t1 as z on y.a=z.a order by 1;
--#
-- source: t/ctype_utf8.test:1200
select substr(z.a,-1), z.a from t1 as y join t1 as z on y.a=z.a order by 1;
--#
-- source: t/ctype_utf8.test:1211
CREATE TABLE crashtest (crash char(10)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1212
INSERT INTO crashtest VALUES ('35'), ('36'), ('37');
--#
-- source: t/ctype_utf8.test:1214
INSERT INTO crashtest VALUES ('-1000');
--#
-- source: t/ctype_utf8.test:1222
DROP TABLE crashtest;
--#
-- source: t/ctype_utf8.test:1233
CREATE TABLE t1(id varchar(20) NOT NULL) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1234
INSERT INTO t1 VALUES ('xxx'), ('aa'), ('yyy'), ('aa');
--#
-- source: t/ctype_utf8.test:1236
SELECT id FROM t1;
--#
-- source: t/ctype_utf8.test:1238
SELECT DISTINCT id FROM t1;
--#
-- source: t/ctype_utf8.test:1239
SELECT DISTINCT id FROM t1 ORDER BY id;
--#
-- source: t/ctype_utf8.test:1248
create table t1 (
  a varchar(26) not null
) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1251
insert into t1 (a) values ('abcdefghijklmnopqrstuvwxyz');
--#
-- source: t/ctype_utf8.test:1270
create table t1 (
  a varchar(4000) not null
) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1273
insert into t1 values (repeat('a',4000));
--#
-- source: t/ctype_utf8.test:1275
select length(a) from t1;
--#
-- source: t/ctype_utf8.test:1309
select hex(char(195));
--#
-- source: t/ctype_utf8.test:1310
select hex(char(196));
--#
-- source: t/ctype_utf8.test:1311
select hex(char(2557));
--#
-- source: t/ctype_utf8.test:1319
create table t1 (a char(1)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1320
create table t2 (a char(1)) default character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1321
insert into t1 values('a'),('a'),(0xE38182),(0xE38182);
--#
-- source: t/ctype_utf8.test:1322
insert into t1 values('i'),('i'),(0xE38184),(0xE38184);
--#
-- source: t/ctype_utf8.test:1323
select * from t1 union distinct select * from t2;
--#
-- source: t/ctype_utf8.test:1331
create table t1 (a char(10), b varchar(10));
--#
-- source: t/ctype_utf8.test:1332
insert into t1 values ('bar','kostja');
--#
-- source: t/ctype_utf8.test:1333
insert into t1 values ('kostja','bar');
--#
-- source: t/ctype_utf8.test:1349
drop view if exists v1, v2;
--#
-- source: t/ctype_utf8.test:1352
create table t1(col1 varchar(12) character set utf8mb3 COLLATE utf8mb3_unicode_ci);
--#
-- source: t/ctype_utf8.test:1353
insert into t1 values('t1_val');
--#
-- source: t/ctype_utf8.test:1354
create view v1 as select 'v1_val' as col1;
--#
-- source: t/ctype_utf8.test:1355
select coercibility(col1), collation(col1) from v1;
--#
-- source: t/ctype_utf8.test:1356
create view v2 as select col1 from v1 union select col1 from t1;
--#
-- source: t/ctype_utf8.test:1357
select coercibility(col1), collation(col1)from v2;
--#
-- source: t/ctype_utf8.test:1358
drop view v1, v2;
--#
-- source: t/ctype_utf8.test:1359
create view v1 as select 'v1_val' COLLATE utf8mb3_swedish_ci as col1;
--#
-- source: t/ctype_utf8.test:1362
select coercibility(col1), collation(col1) from v2;
--#
-- source: t/ctype_utf8.test:1372
create table t1 (a varchar(10) character set latin1, b int);
--#
-- source: t/ctype_utf8.test:1374
select concat(a, if(b>10, N'x', N'y')) from t1;
--#
-- source: t/ctype_utf8.test:1382
select concat(a, if(b>10, _utf8mb3'x', _utf8mb3'y')) from t1;
--#
-- source: t/ctype_utf8.test:1398
select concat(a, if(b>10, 'x' 'x', 'y' 'y')) from t1;
--#
-- source: t/ctype_utf8.test:1407
CREATE TABLE t1 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb3 NOT NULL,
   PRIMARY KEY  (colA)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8.test:1412
INSERT INTO t1 (colA, colB) VALUES (1, 'foo'), (2, 'foo bar');
--#
-- source: t/ctype_utf8.test:1413
CREATE TABLE t2 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb3 NOT NULL,
   KEY bad  (colA,colB(3))
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8.test:1418
INSERT INTO t2 (colA, colB) VALUES (1, 'foo'),(2, 'foo bar');
--#
-- source: t/ctype_utf8.test:1419
SELECT * FROM t1 JOIN t2 ON t1.colA=t2.colA AND t1.colB=t2.colB
WHERE t1.colA < 3;
--#
-- source: t/ctype_utf8.test:1434
CREATE TABLE t1 (c VARCHAR(11)) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8.test:1435
CREATE TABLE t2 (b CHAR(1) CHARACTER SET binary, i INT);
--#
-- source: t/ctype_utf8.test:1438
INSERT INTO t2 (b, i) VALUES ('1', 1);
--#
-- source: t/ctype_utf8.test:1440
SELECT c FROM t1 UNION SELECT b FROM t2;
--#
-- source: t/ctype_utf8.test:1441
SELECT c FROM t1 UNION SELECT i FROM t2;
--#
-- source: t/ctype_utf8.test:1443
SELECT b FROM t2 UNION SELECT c FROM t1;
--#
-- source: t/ctype_utf8.test:1444
SELECT i FROM t2 UNION SELECT c FROM t1;
--#
-- source: t/ctype_utf8.test:1478
CREATE TABLE t1 (id int not null primary key, name varchar(10)) character set utf8mb3;
--#
-- source: t/ctype_utf8.test:1482
SELECT * FROM t1 ORDER BY BINARY(name);
--#
-- source: t/ctype_utf8.test:1488
CREATE TABLE t1 (a INT NOT NULL, b INT NOT NULL);
--#
-- source: t/ctype_utf8.test:1489
INSERT INTO t1 VALUES (70000, 1092), (70001, 1085), (70002, 1065);
--#
-- source: t/ctype_utf8.test:1493
SELECT CONVERT(a, CHAR), CONVERT(b, CHAR) FROM t1 GROUP BY b;
--#
-- source: t/ctype_utf8.test:1495
SELECT CONVERT(a, CHAR), CONVERT(b, CHAR) FROM t1;
--#
-- source: t/ctype_utf8.test:1500
DROP INDEX b ON t1;
--#
-- source: t/ctype_utf8.test:1506
SELECT CONVERT(a, CHAR), CONVERT(b, CHAR) from t1 GROUP BY b;
--#
-- source: t/ctype_utf8.test:1533
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_mysql500_ci);
--#
-- source: t/ctype_utf8.test:1537
SELECT a, COUNT(*) FROM t1 GROUP BY a;
--#
-- source: t/ctype_utf8.test:1550
CREATE TABLE t1 (a CHAR CHARACTER SET utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_utf8.test:1553
SELECT _utf8mb3'test';
--#
-- source: t/ctype_utf8.test:1558
CREATE TABLE t1 (
  clipid INT NOT NULL,
  Tape TINYTEXT,
  PRIMARY KEY (clipid),
  KEY tape(Tape(85))
) CHARACTER SET=utf8mb3;
--#
-- source: t/ctype_utf8.test:1574
CREATE TABLE t1 (
        predicted_order int NOT NULL,
        utf8_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8.test:1578
INSERT INTO t1 VALUES (19, x'E0B696'), (30, x'E0B69AE0B798'), (61, x'E0B6AF'), (93, x'E0B799'), (52, x'E0B6A6'), (73, x'E0B6BBE0B78AE2808D'), (3, x'E0B686'), (56, x'E0B6AA'), (55, x'E0B6A9'), (70, x'E0B6B9'), (94, x'E0B79A'), (80, x'E0B785'), (25, x'E0B69AE0B791'), (48, x'E0B6A2'), (13, x'E0B690'), (86, x'E0B793'), (91, x'E0B79F'), (81, x'E0B786'), (79, x'E0B784'), (14, x'E0B691'), (99, x'E0B78A'), (8, x'E0B68B'), (68, x'E0B6B7'), (22, x'E0B69A'), (16, x'E0B693'), (33, x'E0B69AE0B7B3'), (38, x'E0B69AE0B79D'), (21, x'E0B683'), (11, x'E0B68E'), (77, x'E0B782'), (40, x'E0B69AE0B78A'), (101, x'E0B78AE2808DE0B6BB'), (35, x'E0B69AE0B79A'), (1, x'E0B7B4'), (9, x'E0B68C'), (96, x'E0B79C'), (6, x'E0B689'), (95, x'E0B79B'), (88, x'E0B796'), (64, x'E0B6B3'), (26, x'E0B69AE0B792'), (82, x'E0B78F'), (28, x'E0B69AE0B794'), (39, x'E0B69AE0B79E'), (97, x'E0B79D'), (2, x'E0B685'), (75, x'E0B780'), (34, x'E0B69AE0B799'), (69, x'E0B6B8'), (83, x'E0B790'), (18, x'E0B695'), (90, x'E0B7B2'), (17, x'E0B694'), (72, x'E0B6BB'), (66, x'E0B6B5'), (59, x'E0B6AD'), (44, x'E0B69E'), (15, x'E0B692'), (23, x'E0B69AE0B78F'), (65, x'E0B6B4'), (42, x'E0B69C'), (63, x'E0B6B1'), (85, x'E0B792'), (47, x'E0B6A1'), (49, x'E0B6A3'), (92, x'E0B7B3'), (78, x'E0B783'), (36, x'E0B69AE0B79B'), (4, x'E0B687'), (24, x'E0B69AE0B790'), (87, x'E0B794'), (37, x'E0B69AE0B79C'), (32, x'E0B69AE0B79F'), (29, x'E0B69AE0B796'), (43, x'E0B69D'), (62, x'E0B6B0'), (100, x'E0B78AE2808DE0B6BA'), (60, x'E0B6AE'), (45, x'E0B69F'), (12, x'E0B68F'), (46, x'E0B6A0'), (50, x'E0B6A5'), (51, x'E0B6A4'), (5, x'E0B688'), (76, x'E0B781'), (89, x'E0B798'), (74, x'E0B6BD'), (10, x'E0B68D'), (57, x'E0B6AB'), (71, x'E0B6BA'), (58, x'E0B6AC'), (27, x'E0B69AE0B793'), (54, x'E0B6A8'), (84, x'E0B791'), (31, x'E0B69AE0B7B2'), (98, x'E0B79E'), (53, x'E0B6A7'), (41, x'E0B69B'), (67, x'E0B6B6'), (7, x'E0B68A'), (20, x'E0B682');
--#
-- source: t/ctype_utf8.test:1579
SELECT predicted_order, hex(utf8_encoding) FROM t1 ORDER BY utf8_encoding COLLATE utf8mb3_sinhala_ci;
--#
-- source: t/ctype_utf8.test:1585
CREATE TABLE t1 (s1 VARCHAR(10) COLLATE utf8mb3_sinhala_ci);
--#
-- source: t/ctype_utf8.test:1587
SELECT s1,hex(s1) FROM t1 ORDER BY s1;
--#
-- source: t/ctype_utf8.test:1600
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf8mb3,
  s2 TEXT CHARACTER SET utf8mb3,
  s3 MEDIUMTEXT CHARACTER SET utf8mb3,
  s4 LONGTEXT CHARACTER SET utf8mb3
);
--#
-- source: t/ctype_utf8.test:1724
INSERT INTO t1 VALUES (0), (0), (1), (0), (0);
--#
-- source: t/ctype_utf8.test:1725
SELECT COUNT(*) FROM t1, t1 t2 
GROUP BY INSERT('', t2.a, t1.a, (@@global.max_binlog_size));
--#
-- source: t/ctype_utf8.test:1776
select @@max_sort_length;
--#
-- source: t/ctype_utf8.test:1777
create table t1 (a varchar(128) character set utf8mb3 COLLATE utf8mb3_general_ci);
--#
-- source: t/ctype_utf8.test:1804
INSERT INTO t1 VALUES(1),(2),(3);
--#
-- source: t/ctype_utf8.test:1814
CREATE TABLE t1(c1 TINYTEXT CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8.test:1815
CREATE TABLE t2(c2 TINYTEXT CHARACTER SET latin1);
--#
-- source: t/ctype_utf8.test:1817
INSERT INTO t1 (c1) VALUES(REPEAT('A', 255));
--#
-- source: t/ctype_utf8.test:1819
INSERT INTO t1 (c1) VALUES(REPEAT('A', 256));
--#
-- source: t/ctype_utf8.test:1821
INSERT INTO t1 (c1) VALUES(REPEAT(X'C385', 127));
--#
-- source: t/ctype_utf8.test:1825
INSERT INTO t1 (c1) VALUES(REPEAT(X'C385', 128));
--#
-- source: t/ctype_utf8.test:1827
INSERT INTO t1 (c1) VALUES(REPEAT(X'C385', 129));
--#
-- source: t/ctype_utf8.test:1830
INSERT INTO t1 (c1) VALUES(CONCAT('a', REPEAT(X'C385', 128)));
--#
-- source: t/ctype_utf8mb4.test:29
select locate('HE','hello' collate utf8mb4_bin);
--#
-- source: t/ctype_utf8mb4.test:30
select locate('HE','hello' collate utf8mb4_bin,2);
--#
-- source: t/ctype_utf8mb4.test:31
select locate('LO','hello' collate utf8mb4_bin,2);
--#
-- source: t/ctype_utf8mb4.test:43
select 'A' like 'a' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:73
SELECT 'a' = 'a ' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:74
SELECT 'a\0' < 'a' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:75
SELECT 'a\0' < 'a ' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:76
SELECT 'a\t' < 'a' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:77
SELECT 'a\t' < 'a ' collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4.test:79
CREATE TABLE t1 (a char(10) character set utf8mb4 not null);
--#
-- source: t/ctype_utf8mb4.test:135
create table t1 (s1 char(1) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:142
create table t1 (s1 tinytext character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:152
create table t1 (s1 text character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:165
create table t1 (s1 char(10) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:170
create table t1 (s1 varchar(10) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:185
create table t1 (a text character set utf8mb4, primary key(a(371)));
--#
-- source: t/ctype_utf8mb4.test:192
CREATE TABLE t1 ( a varchar(10) ) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:199
create table t1 (a char(255) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:217
CREATE TABLE t1 (a enum ('Y', 'N') DEFAULT 'N' COLLATE utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:239
create table t1 (c varchar(30) character set utf8mb4, unique(c(10)));
--#
-- source: t/ctype_utf8mb4.test:261
create table t1 (c char(3) character set utf8mb4, unique (c(2)));
--#
-- source: t/ctype_utf8mb4.test:288
create table t1 (
c char(10) character set utf8mb4,
unique key a using hash (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:312
create table t1 (
c char(10) character set utf8mb4,
unique key a using btree (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:336
create table t1 (c varchar(30) character set utf8mb4 collate utf8mb4_bin, unique(c(10)));
--#
-- source: t/ctype_utf8mb4.test:358
create table t1 (c char(3) character set utf8mb4 collate utf8mb4_bin, unique (c(2)));
--#
-- source: t/ctype_utf8mb4.test:386
create table t1 (
c char(10) character set utf8mb4 collate utf8mb4_bin,
unique key a using hash (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:410
create table t1 (
c char(10) character set utf8mb4 collate utf8mb4_bin,
unique key a using btree (c(1))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:433
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str  (str(2))
);
--#
-- source: t/ctype_utf8mb4.test:445
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str using btree (str(2))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:457
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str using hash (str(2))
) engine=heap;
--#
-- source: t/ctype_utf8mb4.test:469
CREATE TABLE t1 (a varchar(32) BINARY) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:477
CREATE TABLE t1 (
    id       int unsigned NOT NULL auto_increment,
    list_id  smallint unsigned NOT NULL,
    term     TEXT NOT NULL,
    PRIMARY KEY(id),
    INDEX(list_id, term(4))
) CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:499
CREATE TABLE t1 (
    id int unsigned NOT NULL auto_increment,
    list_id smallint unsigned NOT NULL,
    term text NOT NULL,
    PRIMARY KEY(id),
    INDEX(list_id, term(19))
) ENGINE=MyISAM CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:522
create table t2 select concat(a,_utf8mb4'') as a, concat(b,_utf8mb4'')as b from t1;
--#
-- source: t/ctype_utf8mb4.test:541
create table t1 (id integer, a varchar(100) character set utf8mb4 collate utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:570
CREATE TABLE t1 (
	user varchar(255) NOT NULL default ''
) DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4.test:582
create table t1 (f1 varchar(1) not null) default charset utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:596
create table t1 (a varchar(10)) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:600
select repeat(_utf8mb4'+',3) as h union select NULL;
--#
-- source: t/ctype_utf8mb4.test:601
select ifnull(NULL, _utf8mb4'string');
--#
-- source: t/ctype_utf8mb4.test:607
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_lithuanian_ci);
--#
-- source: t/ctype_utf8mb4.test:613
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_czech_ci);
--#
-- source: t/ctype_utf8mb4.test:624
create table t1 (a varchar(255)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:632
create table t1 (
 id int not null,
 city varchar(20) not null,
 key (city(7),id)
) character set=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:647
create table t1 (x set('A', 'B') default 0) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:649
create table t1 (x enum('A', 'B') default 0) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:658
CREATE TABLE t1 (
  `id` int(20) NOT NULL auto_increment,
  `country` varchar(100) NOT NULL default '',
  `shortcode` varchar(100) NOT NULL default '',
  `operator` varchar(100) NOT NULL default '',
  `momid` varchar(30) NOT NULL default '',
  `keyword` varchar(160) NOT NULL default '',
  `content` varchar(160) NOT NULL default '',
  `second_token` varchar(160) default NULL,
  `gateway_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  `msisdn` varchar(15) NOT NULL default '',
  PRIMARY KEY  (`id`),
  UNIQUE KEY `MSCCSPK_20030521130957121` (`momid`),
  KEY `IX_mobile_originated_message_keyword` (`keyword`),
  KEY `IX_mobile_originated_message_created` (`created`),
  KEY `IX_mobile_originated_message_support` (`msisdn`,`momid`,`keyword`,`gateway_id`,`created`)
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:682
CREATE TABLE t2 (
  `msisdn` varchar(15) NOT NULL default '',
  `operator_id` int(11) NOT NULL default '0',
  `created` datetime NOT NULL default '0000-00-00 00:00:00',
  UNIQUE KEY `PK_user` (`msisdn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:701
create table t1 (a char(20) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:721
create table t1 (a char(10), key(a)) character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:738
CREATE TABLE t1 (
  a varchar(255) NOT NULL default '',
  KEY a (a)
) DEFAULT CHARSET=utf8mb4 COLLATE utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:752
create table t1 (a varchar(255)) default charset=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:768
CREATE TABLE t1 (t TINYTEXT CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:778
CREATE TABLE t1 (item varchar(255)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:780
INSERT INTO t1 VALUES (_utf8mb4'\\');
--#
-- source: t/ctype_utf8mb4.test:782
INSERT INTO t1 VALUES (_utf8mb4'Cote d\'Ivoire');
--#
-- source: t/ctype_utf8mb4.test:793
CREATE TABLE t1(a VARCHAR(255), KEY(a)) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:824
create table t1 (s1 char(5) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:834
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:844
create table t1 (s1 char(5) character set utf8mb4 collate utf8mb4_bin);
--#
-- source: t/ctype_utf8mb4.test:858
CREATE TABLE t1 (id int PRIMARY KEY,
                 a varchar(16) collate utf8mb4_unicode_ci NOT NULL default '',
                 b int,
                 f varchar(128) default 'XXX',
                 INDEX (a(4))
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4.test:887
CREATE TABLE t1 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:897
CREATE TABLE t2 (
  a CHAR(13) DEFAULT '',
  INDEX(a)
) DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/ctype_utf8mb4.test:918
CREATE TABLE t1 (
  a char(255) DEFAULT '', 
  KEY(a(10))
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:928
CREATE TABLE t1 (
  a char(255) DEFAULT ''
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4.test:945
CREATE TABLE t1 (
  id int(11) NOT NULL default '0',
  tid int(11) NOT NULL default '0',
  val text NOT NULL,
  INDEX idx(tid, val(10))
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:974
create table t1(a char(200) collate utf8mb4_unicode_ci NOT NULL default '')
  default charset=utf8mb4 collate=utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4.test:992
create table t1(a char(10)) default charset utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1012
CREATE TABLE crashtest (crash char(10)) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1034
CREATE TABLE t1(id varchar(20) NOT NULL) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1049
create table t1 (
  a varchar(26) not null
) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1071
create table t1 (
  a varchar(4000) not null
) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1121
create table t1 (a char(1)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1122
create table t2 (a char(1)) default character set utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1154
create table t1(col1 varchar(12) character set utf8mb4 collate utf8mb4_unicode_ci);
--#
-- source: t/ctype_utf8mb4.test:1161
create view v1 as select 'v1_val' collate utf8mb4_swedish_ci as col1;
--#
-- source: t/ctype_utf8mb4.test:1184
select concat(a, if(b>10, _utf8mb4'x', _utf8mb4'y')) from t1;
--#
-- source: t/ctype_utf8mb4.test:1216
CREATE TABLE t1 (c VARCHAR(11)) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1289
CREATE TABLE t1 (
        predicted_order int NOT NULL,
        utf8mb4_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1294
SELECT predicted_order, hex(utf8mb4_encoding) FROM t1 ORDER BY utf8mb4_encoding COLLATE utf8mb4_sinhala_ci;
--#
-- source: t/ctype_utf8mb4.test:1300
create table t1 (utf8mb4 char(1) character set utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:1302
insert into t1 values (0xF0908080);
--#
-- source: t/ctype_utf8mb4.test:1303
insert into t1 values (0xF0BFBFBF);
--#
-- source: t/ctype_utf8mb4.test:1304
insert ignore into t1 values (0xF08F8080);
--#
-- source: t/ctype_utf8mb4.test:1305
select hex(utf8mb4) from t1;
--#
-- source: t/ctype_utf8mb4.test:1309
insert into t1 values (0xF2808080);
--#
-- source: t/ctype_utf8mb4.test:1310
insert into t1 values (0xF2BFBFBF);
--#
-- source: t/ctype_utf8mb4.test:1316
insert into t1 values (0xF4808080);
--#
-- source: t/ctype_utf8mb4.test:1317
insert into t1 values (0xF48F8080);
--#
-- source: t/ctype_utf8mb4.test:1318
insert ignore into t1 values (0xF4908080);
--#
-- source: t/ctype_utf8mb4.test:1329
create table t1 (a varchar(128) character set utf8mb4 collate utf8mb4_general_ci);
--#
-- source: t/ctype_utf8mb4.test:1341
CREATE TABLE t1 (
  clipid INT NOT NULL,
  Tape TINYTEXT,
  PRIMARY KEY (clipid),
  KEY tape(Tape(255))
) CHARACTER SET=utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1372
CREATE TABLE t1 (
        u_decimal int NOT NULL,
        utf8mb4_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1378
INSERT INTO t1 VALUES (119040, x'f09d8480'),

                      (119070, x'f09d849e'),

                      (119134, x'f09d859e'),

                      (119247, x'f09d878f'),

                      (120607, x'f09d9c9f'),

                      (120735, x'f09d9e9f'),

                      (1114111, x'f48fbfbf'),

                      (917999, x'f3a087af');
--#
-- source: t/ctype_utf8mb4.test:1394
INSERT INTO t1 VALUES (119070, x'f09d849ef09d859ef09d859ef09d8480f09d859ff09d859ff09d859ff09d85a0f09d85a0f09d8480');
--#
-- source: t/ctype_utf8mb4.test:1396
INSERT INTO t1 VALUES (65131, x'efb9abf09d849ef09d859ef09d859ef09d8480f09d859fefb9abefb9abf09d85a0efb9ab');
--#
-- source: t/ctype_utf8mb4.test:1398
INSERT IGNORE INTO t1 VALUES (119070, x'f09d849ef09d859ef09d859ef09d8480f09d859ff09d859ff09d859ff09d85a0f09d85a0f09d8480f09d85a0');
--#
-- source: t/ctype_utf8mb4.test:1403
INSERT IGNORE INTO t1 VALUES (1114111, x'f5808080');
--#
-- source: t/ctype_utf8mb4.test:1405
SELECT character_maximum_length, character_octet_length FROM information_schema.columns WHERE
       table_name= 't1' AND column_name= 'utf8mb4_encoding';
--#
-- source: t/ctype_utf8mb4.test:1411
CREATE TABLE t2 (
        u_decimal int NOT NULL,
        utf8mb3_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1416
INSERT INTO t2 VALUES (42856, x'ea9da8');
--#
-- source: t/ctype_utf8mb4.test:1418
INSERT INTO t2 VALUES (65131, x'efb9ab');
--#
-- source: t/ctype_utf8mb4.test:1420
INSERT IGNORE INTO t2 VALUES (1114111, x'f48fbfbf');
--#
-- source: t/ctype_utf8mb4.test:1422
SELECT character_maximum_length, character_octet_length FROM information_schema.columns WHERE
       table_name= 't2' AND column_name= 'utf8mb3_encoding';
--#
-- source: t/ctype_utf8mb4.test:1426
UPDATE IGNORE t2 SET utf8mb3_encoding= x'f48fbfbd' where u_decimal= 42856;
--#
-- source: t/ctype_utf8mb4.test:1434
SELECT HEX(CONCAT(utf8mb4_encoding, utf8mb3_encoding)) FROM t1,t2;
--#
-- source: t/ctype_utf8mb4.test:1441
SELECT count(*) FROM t1, t2
   WHERE t1.utf8mb4_encoding > t2.utf8mb3_encoding;
--#
-- source: t/ctype_utf8mb4.test:1449
SELECT u_decimal,hex(utf8mb4_encoding),utf8mb4_encoding FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1454
SELECT u_decimal,hex(utf8mb3_encoding) FROM t2;
--#
-- source: t/ctype_utf8mb4.test:1464
SELECT u_decimal,hex(utf8mb4_encoding) FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1479
CREATE TABLE t3 (
        u_decimal int NOT NULL,
        utf8mb3_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1486
INSERT INTO t3 SELECT * FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1489
DROP TABLE IF EXISTS t4;
--#
-- source: t/ctype_utf8mb4.test:1491
CREATE TABLE t4 (
        u_decimal int NOT NULL,
        utf8mb4_encoding VARCHAR(10) NOT NULL
) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_utf8mb4.test:1497
INSERT INTO t3 SELECT * FROM t2;
--#
-- source: t/ctype_utf8mb4.test:1507
SELECT CHARSET(CONCAT(_utf8mb4'a',_utf8mb3'b'));
--#
-- source: t/ctype_utf8mb4.test:1509
CREATE TABLE t1 (utf8mb4 VARCHAR(10) CHARACTER SET utf8mb4 NOT NULL);
--#
-- source: t/ctype_utf8mb4.test:1510
INSERT INTO t1 VALUES (x'ea9da8'),(x'f48fbfbf');
--#
-- source: t/ctype_utf8mb4.test:1513
CREATE TABLE t2 (utf8mb3 VARCHAR(10) CHARACTER SET utf8mb3 NOT NULL);
--#
-- source: t/ctype_utf8mb4.test:1514
INSERT INTO t2 VALUES (x'ea9da8');
--#
-- source: t/ctype_utf8mb4.test:1516
SELECT HEX(CONCAT(utf8mb4, utf8mb3)) FROM t1,t2 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1517
SELECT CHARSET(CONCAT(utf8mb4, utf8mb3)) FROM t1, t2 LIMIT 1;
--#
-- source: t/ctype_utf8mb4.test:1519
CREATE TEMPORARY TABLE t3 AS SELECT *, concat(utf8mb4,utf8mb3) FROM t1, t2;
--#
-- source: t/ctype_utf8mb4.test:1523
SELECT * FROM t1, t2 WHERE t1.utf8mb4 > t2.utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1524
SELECT * FROM t1, t2 WHERE t1.utf8mb4 = t2.utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1525
SELECT * FROM t1, t2 WHERE t1.utf8mb4 < t2.utf8mb3;
--#
-- source: t/ctype_utf8mb4.test:1534
CREATE TABLE t1 (utf8mb4 VARCHAR(10) CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:1535
INSERT INTO t1 VALUES (x'f48fbfbf');
--#
-- source: t/ctype_utf8mb4.test:1548
CREATE TABLE t1 ( 
  subject varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci, 
  p VARCHAR(15) CHARACTER SET utf8mb3 
) DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4.test:1565
INSERT INTO t1(subject) VALUES ('abcd');
--#
-- source: t/ctype_utf8mb4.test:1567
INSERT INTO t1(subject) VALUES(x'f0909080');
--#
-- source: t/ctype_utf8mb4.test:1573
CREATE TABLE t1 (a TEXT CHARACTER SET utf8mb4, FULLTEXT INDEX(a));
--#
-- source: t/ctype_utf8mb4.test:1574
INSERT INTO t1 VALUES (0xF0A08080   );
--#
-- source: t/ctype_utf8mb4.test:1581
CREATE TABLE t1 ( 
  subject varchar(255) character set utf8mb4 collate utf8mb4_unicode_ci, 
  p varchar(15) character set utf8mb4 
) DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4.test:1587
INSERT INTO t1(subject) VALUES(0xF0909080);
--#
-- source: t/ctype_utf8mb4.test:1589
INSERT INTO t1(subject) VALUES(0x616263F0909080646566);
--#
-- source: t/ctype_utf8mb4.test:1591
SELECT *  FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1592
SELECT hex(subject), length(subject), char_length(subject), octet_length(subject) FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1593
SELECT subject FROM t1 ORDER BY 1;
--#
-- source: t/ctype_utf8mb4.test:1599
CREATE TABLE t1 (
  s1 TINYTEXT CHARACTER SET utf8mb4,
  s2 TEXT CHARACTER SET utf8mb4,
  s3 MEDIUMTEXT CHARACTER SET utf8mb4,
  s4 LONGTEXT CHARACTER SET utf8mb4
);
--#
-- source: t/ctype_utf8mb4.test:1621
CREATE TABLE t1(f1 LONGTEXT CHARACTER SET utf8mb4);
--#
-- source: t/ctype_utf8mb4.test:1624
SELECT @a:= CAST(f1 AS SIGNED) FROM t1
UNION ALL
SELECT CAST(f1 AS SIGNED) FROM t1;
--#
-- source: t/ctype_utf8mb4.test:1669
CREATE TABLE t1(a CHAR(10)) COLLATE utf8mb4_0900_bin;
--#
-- source: t/ctype_utf8mb4.test:1670
INSERT INTO t1 VALUES('aaa'), ('aaaa'), ('aaaaa');
--#
-- source: t/ctype_utf8mb4.test:1672
SELECT a FROM t1 WHERE a = 'aaa ';
--#
-- source: t/ctype_utf8mb4.test:1675
CREATE TABLE t1(a CHAR(10)) COLLATE latin1_swedish_ci;
--#
-- source: t/ctype_utf8mb4_innodb.test:9
create table t1 (c varchar(30) character set utf8mb4, unique(c(10))) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:33
create table t1 (c char(3) character set utf8mb4, unique (c(2))) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:62
create table t1 (
c char(10) character set utf8mb4,
unique key a (c(1))
) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:87
create table t1 (
c char(10) character set utf8mb4 collate utf8mb4_bin,
unique key a (c(1))
) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:111
create table t1 (
  str varchar(255) character set utf8mb4 not null,
  key str  (str(2))
) engine=innodb;
--#
-- source: t/ctype_utf8mb4_innodb.test:141
CREATE TABLE t1 (
  subject varchar(255) character set utf8mb4 collate utf8mb4_unicode_ci,
  p varchar(15) character set utf8mb4
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4_innodb.test:156
create table t1 (a varchar(30) not null primary key)
engine=innodb  default character set utf8mb4 collate utf8mb4_general_ci;
--#
-- source: t/ctype_utf8mb4_innodb.test:167
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb4 collate utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4_innodb.test:178
create table t1 (a varchar(30) not null primary key)
engine=innodb default character set utf8mb4 collate utf8mb4_bin;
--#
-- source: t/ctype_utf8mb4_innodb.test:192
create table t1 (
  a int primary key,
  b varchar(6),
  index b3(b(3))
) engine=innodb character set=utf8mb4;
--#
-- source: t/ctype_utf8mb4_innodb.test:211
CREATE TABLE t1 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb4 NOT NULL,
   PRIMARY KEY  (colA)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4_innodb.test:219
CREATE TABLE t2 (
  colA int(11) NOT NULL,
  colB varchar(255) character set utf8mb4 NOT NULL,
   KEY bad  (colA,colB(3))
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/ctype_utf8mb4_uca.test:11
CREATE TABLE t1 (c1 CHAR(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin);
--#
-- source: t/ctype_utf8mb4_uca.test:15
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:16
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_icelandic_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:17
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_latvian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:18
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_romanian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:19
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_slovenian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:20
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_polish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:21
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_estonian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:22
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_spanish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:23
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_swedish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:24
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_turkish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:25
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_czech_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:26
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_danish_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:27
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_lithuanian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:28
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_slovak_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:29
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_spanish2_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:30
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_roman_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:31
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_esperanto_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:32
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_hungarian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:33
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_croatian_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:34
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_german2_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:35
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_unicode_520_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:36
SELECT GROUP_CONCAT(c1 ORDER BY c1 SEPARATOR '') FROM t1 GROUP BY c1 COLLATE utf8mb4_vietnamese_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:61
CREATE TABLE t1 (chr CHAR(4)) CHARSET = utf8mb4 COLLATE = utf8mb4_unicode_ci;
--#
-- source: t/ctype_utf8mb4_uca.test:62
INSERT INTO t1 VALUES(@A),(@B);
--#
-- source: t/ctype_utf8mb4_uca.test:63
SELECT HEX(chr), HEX(WEIGHT_STRING(chr)) FROM t1 ORDER BY chr;
--#
-- source: t/ctype_utf8mb4_uca.test:64
SELECT STRCMP(@B, @A COLLATE utf8mb4_unicode_ci);
--#
-- source: t/current_authid_in_functions.test:19
SELECT USER() AS login_user, CURRENT_USER() AS `current_user`;
--#
-- source: t/current_authid_in_functions.test:22
SELECT CURRENT_USER_IN('cu1@localhost') AS should_be_1;
--#
-- source: t/current_authid_in_functions.test:23
SELECT CURRENT_USER_IN('cu1@localhost, someone') AS should_be_1_from_list;
--#
-- source: t/current_authid_in_functions.test:24
SELECT CURRENT_USER_IN('root@localhost') AS should_be_0_not_root;
--#
-- source: t/current_authid_in_functions.test:26
SELECT CURRENT_USER_IN('cu1') AS missing_host_should_be_0;
--#
-- source: t/current_authid_in_functions.test:29
SELECT CURRENT_USER_IN('CU1@localhost') AS should_be_0_case_sensitive_user;
--#
-- source: t/current_authid_in_functions.test:32
SELECT CURRENT_USER_IN('cu1@LOCALHOST') AS host_case_insensitive_should_be_1;
--#
-- source: t/current_authid_in_functions.test:33
SELECT CURRENT_USER_IN('cu1@LoCaLhOsT') AS host_mixed_case_should_be_1;
--#
-- source: t/current_authid_in_functions.test:34
SELECT CURRENT_USER_IN('cu1@127.0.0.1') AS host_specific_no_match_should_be_0;
--#
-- source: t/current_authid_in_functions.test:37
SELECT CURRENT_USER_IN('"cu1@localhost"') AS double_quoted_token_should_be_0;
--#
-- source: t/current_authid_in_functions.test:38
SELECT CURRENT_USER_IN('`cu1`@`LOCALHOST`') AS backticked_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:41
SELECT CURRENT_USER_IN('  cu1@localhost  ,    nobody  ') AS whitespace_csv_should_be_1;
--#
-- source: t/current_authid_in_functions.test:44
SELECT CURRENT_USER_IN(NULL) IS NULL AS null_returns_null;
--#
-- source: t/current_authid_in_functions.test:47
CREATE TABLE tt(n INT);
--#
-- source: t/current_authid_in_functions.test:48
INSERT INTO tt VALUES (1),(2),(3);
--#
-- source: t/current_authid_in_functions.test:49
SELECT COUNT(*) AS cnt_all_rows FROM tt;
--#
-- source: t/current_authid_in_functions.test:50
SELECT COUNT(*) AS cnt_when_user_matches FROM tt WHERE CURRENT_USER_IN('cu1@localhost');
--#
-- source: t/current_authid_in_functions.test:51
SELECT COUNT(*) AS cnt_when_user_not_matching FROM tt WHERE CURRENT_USER_IN('root@localhost');
--#
-- source: t/current_authid_in_functions.test:53
SELECT COUNT(DISTINCT CURRENT_USER_IN('cu1@localhost')) AS distinct_values_should_be_1 FROM tt;
--#
-- source: t/current_authid_in_functions.test:58
SELECT CURRENT_ROLE_IN('r1') AS r1_active_should_be_1;
--#
-- source: t/current_authid_in_functions.test:59
SELECT CURRENT_ROLE_IN('r2') AS r2_not_active_should_be_0;
--#
-- source: t/current_authid_in_functions.test:60
SELECT CURRENT_ROLE_IN('r2, r1') AS list_with_one_match_should_be_1;
--#
-- source: t/current_authid_in_functions.test:61
SELECT CURRENT_ROLE_IN('"Role_Mix"') AS double_quoted_role_should_be_1;
--#
-- source: t/current_authid_in_functions.test:62
SELECT CURRENT_ROLE_IN('`space role`') AS space_role_not_active_should_be_0;
--#
-- source: t/current_authid_in_functions.test:65
SELECT CURRENT_ROLE_IN('r1@LOCALHOST') AS role_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:66
SELECT CURRENT_ROLE_IN('r1@localhost') AS role_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:70
SELECT CURRENT_ROLE_IN('`space role`') AS space_role_now_active_should_be_1;
--#
-- source: t/current_authid_in_functions.test:73
SELECT COUNT(*) AS cnt_when_role_active FROM tt WHERE CURRENT_ROLE_IN('r1');
--#
-- source: t/current_authid_in_functions.test:75
SELECT CURRENT_ROLE_IN('r1') AS after_set_role_none_should_be_0;
--#
-- source: t/current_authid_in_functions.test:76
SELECT COUNT(*) AS cnt_when_role_inactive FROM tt WHERE CURRENT_ROLE_IN('r1');
--#
-- source: t/current_authid_in_functions.test:77
SELECT COUNT(DISTINCT CURRENT_ROLE_IN('r1')) AS distinct_values_should_be_1_or_0 FROM tt;
--#
-- source: t/current_authid_in_functions.test:82
SELECT CURRENT_USER_IN('root@localhost') AS root_should_be_1;
--#
-- source: t/current_authid_in_functions.test:83
SELECT CURRENT_USER_IN('root@LOCALHOST') AS root_with_host_should_be_1;
--#
-- source: t/current_authid_in_functions.test:85
SELECT CURRENT_USER_IN('root') AS root_missing_host_should_be_0;
--#
-- source: t/current_authid_in_functions.test:86
SELECT CURRENT_USER_IN('ROOT@LOCALHOST') AS root_uppercase_should_be_0_case_sensitive_user;
--#
-- source: t/current_authid_in_functions.test:91
DROP TABLE tt;
--#
-- source: t/date_formats.test:5
select str_to_date(concat('15-01-2001',' 2:59:58.999'),
	           concat('%d-%m-%Y',' ','%H:%i:%s.%f'));
--#
-- source: t/date_formats.test:7
select STR_TO_DATE('2004.12.12 22.30.61','%Y.%m.%d %T');
--#
-- source: t/date_formats.test:10
create table t1 (date char(30), format char(30) not null);
--#
-- source: t/date_formats.test:11
insert into t1 values
('2003-01-02 10:11:12', '%Y-%m-%d %H:%i:%S'),
('03-01-02 8:11:2.123456', '%y-%m-%d %H:%i:%S.%#'),
('0003-01-02 8:11:2.123456', '%Y-%m-%d %H:%i:%S.%#'),
('03-01-02 8:11:2.123456',   '%Y-%m-%d %H:%i:%S.%#'),
('2003-01-02 10:11:12 PM', '%Y-%m-%d %h:%i:%S %p'),
('2003-01-02 01:11:12.12345AM', '%Y-%m-%d %h:%i:%S.%f%p'),
('2003-01-02 02:11:12.12345AM', '%Y-%m-%d %h:%i:%S.%f %p'),
('2003-01-02 12:11:12.12345 am', '%Y-%m-%d %h:%i:%S.%f%p'),
('2003-01-02 11:11:12Pm', '%Y-%m-%d %h:%i:%S%p'),
('10:20:10', '%H:%i:%s'),
('10:20:10', '%h:%i:%s.%f'),
('10:20:10', '%T'),
('10:20:10AM', '%h:%i:%s%p'),
('10:20:10AM', '%r'),
('10:20:10.44AM', '%h:%i:%s.%f%p'),
('15-01-2001 12:59:58', '%d-%m-%Y %H:%i:%S'),
('15 September 2001', '%d %M %Y'),
('15 SEPTEMB 2001', '%d %M %Y'),
('15 MAY 2001', '%d %b %Y'),
('15th May 2001', '%D %b %Y'),
('Sunday 15 MAY 2001', '%W %d %b %Y'),
('Sund 15 MAY 2001', '%W %d %b %Y'),
('Tuesday 00 2002', '%W %U %Y'),
('Thursday 53 1998', '%W %u %Y'),
('Sunday 01 2001', '%W %v %x'),
('Tuesday 52 2001', '%W %V %X'),
('060 2004', '%j %Y'),
('4 53 1998', '%w %u %Y'),
('15-01-2001', '%d-%m-%Y %H:%i:%S'),
('15-01-20', '%d-%m-%y'),
('15-2001-1', '%d-%Y-%c');
--#
-- source: t/date_formats.test:44
select date,format,str_to_date(date, format) as str_to_date from t1;
--#
-- source: t/date_formats.test:46
select date,format,concat('',str_to_date(date, format)) as con from t1;
--#
-- source: t/date_formats.test:48
select date,format,cast(str_to_date(date, format) as datetime) as datetime from t1;
--#
-- source: t/date_formats.test:49
select date,format,DATE(str_to_date(date, format)) as date2 from t1;
--#
-- source: t/date_formats.test:50
select date,format,TIME(str_to_date(date, format)) as time from t1;
--#
-- source: t/date_formats.test:51
select date,format,concat(TIME(str_to_date(date, format))) as time2 from t1;
--#
-- source: t/date_formats.test:53
select concat('',str_to_date('8:11:2.123456 03-01-02','%H:%i:%S.%f %y-%m-%d'));
--#
-- source: t/date_formats.test:58
insert into t1 values
('2003-01-02 10:11:12 PM', '%Y-%m-%d %H:%i:%S %p'),
('2003-01-02 10:11:12.123456', '%Y-%m-%d %h:%i:%S %p'),
('2003-01-02 10:11:12AM', '%Y-%m-%d %h:%i:%S.%f %p'),
('2003-01-02 10:11:12AN', '%Y-%m-%d %h:%i:%S%p'),
('2003-01-02 10:11:12 PM', '%y-%m-%d %H:%i:%S %p'),
('10:20:10AM', '%H:%i:%s%p'),
('15 Septembei 2001', '%d %M %Y'),
('15 Ju 2001', '%d %M %Y'),
('Sund 15 MA', '%W %d %b %Y'),
('Thursdai 12 1998', '%W %u %Y'),
('Sunday 01 2001', '%W %v %X'),
('Tuesday 52 2001', '%W %V %x'),
('Tuesday 52 2001', '%W %V %Y'),
('Tuesday 52 2001', '%W %u %x'),
('7 53 1998', '%w %u %Y'),
(NULL, get_format(DATE,'USA'));
--#
-- source: t/date_formats.test:76
select date,format,concat(str_to_date(date, format),'') as con from t1;
--#
-- source: t/date_formats.test:81
insert into t1 values
('10:20:10AM', '%h:%i:%s'),
('2003-01-02 10:11:12', '%Y-%m-%d %h:%i:%S'),
('03-01-02 10:11:12 PM', '%Y-%m-%d %h:%i:%S %p');
--#
-- source: t/date_formats.test:95
select get_format(DATE, 'USA') as a;
--#
-- source: t/date_formats.test:96
select get_format(TIME, 'internal') as a;
--#
-- source: t/date_formats.test:97
select get_format(DATETIME, 'eur') as a;
--#
-- source: t/date_formats.test:98
select get_format(TIMESTAMP, 'eur') as a;
--#
-- source: t/date_formats.test:99
select get_format(DATE, 'TEST') as a;
--#
-- source: t/date_formats.test:100
select str_to_date('15-01-2001 12:59:59', GET_FORMAT(DATE,'USA'));
--#
-- source: t/date_formats.test:102
explain select makedate(1997,1), addtime("31.12.97 11.59.59.999999 PM", "1 1.1.1.000002"),subtime("31.12.97 11.59.59.999999 PM", "1 1.1.1.000002"),timediff("01.01.97 11:59:59.000001 PM","31.12.95 11:59:59.000002 PM"),cast(str_to_date("15-01-2001 12:59:59", "%d-%m-%Y %H:%i:%S") as TIME), maketime(23,11,12),microsecond("1997-12-31 23:59:59.000001");
--#
-- source: t/date_formats.test:108
create table t1 (d date);
--#
-- source: t/date_formats.test:109
insert into t1 values ('2004-07-14'),('2005-07-14');
--#
-- source: t/date_formats.test:110
select date_format(d,"%d") from t1 order by 1;
--#
-- source: t/date_formats.test:113
select str_to_date("2003-....01ABCD-02 10:11:12.0012", "%Y-%.%m%@-%d %H:%i:%S.%f") as a;
--#
-- source: t/date_formats.test:116
create table t1 select str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S.%f") as f1,
			str_to_date("10:11:12.0012", "%H:%i:%S.%f") as f2,
			str_to_date("2003-01-02", "%Y-%m-%d") as f3,
			str_to_date("02", "%d") as f4, str_to_date("02 10", "%d %H") as f5;
--#
-- source: t/date_formats.test:124
create table t1 select "02 10" as a, "%d %H" as b;
--#
-- source: t/date_formats.test:125
select str_to_date(a,b) from t1;
--#
-- source: t/date_formats.test:126
create table t2 select str_to_date(a,b) from t1;
--#
-- source: t/date_formats.test:128
select str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S.%f") as f1,
       str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S") as f2,
       str_to_date("2003-01-02", "%Y-%m-%d") as f3,
       str_to_date("02 10:11:12", "%d %H:%i:%S.%f") as f4,
       str_to_date("02 10:11:12", "%d %H:%i:%S") as f5,
       str_to_date("02 10", "%d %f") as f6;
--#
-- source: t/date_formats.test:135
select str_to_date("2003-01-02 10:11:12.0012ABCD", "%Y-%m-%d %H:%i:%S.%f") as f1,
       addtime("-01:01:01.01 GGG", "-23:59:59.1") as f2,
       microsecond("1997-12-31 23:59:59.01XXXX") as f3;
--#
-- source: t/date_formats.test:139
select str_to_date("2003-04-05  g", "%Y-%m-%d") as f1,
       str_to_date("2003-04-05 10:11:12.101010234567", "%Y-%m-%d %H:%i:%S.%f") as f2;
--#
-- source: t/date_formats.test:147
select date_format('2004-01-01','%W (%a), %e %M (%b) %Y');
--#
-- source: t/date_formats.test:160
create table t1 (f1 datetime);
--#
-- source: t/date_formats.test:161
insert into t1 (f1) values ("2005-01-01");
--#
-- source: t/date_formats.test:162
insert into t1 (f1) values ("2005-02-01");
--#
-- source: t/date_formats.test:163
select date_format(f1, "%m") as d1, date_format(f1, "%M") as d2 from t1 order by date_format(f1, "%M");
--#
-- source: t/date_formats.test:169
select str_to_date( 1, NULL );
--#
-- source: t/date_formats.test:170
select str_to_date( NULL, 1 );
--#
-- source: t/date_formats.test:171
select str_to_date( 1, IF(1=1,NULL,NULL) );
--#
-- source: t/date_formats.test:181
SELECT TIME_FORMAT("24:00:00", '%r');
--#
-- source: t/date_formats.test:182
SELECT TIME_FORMAT("00:00:00", '%r');
--#
-- source: t/date_formats.test:183
SELECT TIME_FORMAT("12:00:00", '%r');
--#
-- source: t/date_formats.test:184
SELECT TIME_FORMAT("15:00:00", '%r');
--#
-- source: t/date_formats.test:185
SELECT TIME_FORMAT("01:00:00", '%r');
--#
-- source: t/date_formats.test:186
SELECT TIME_FORMAT("25:00:00", '%r');
--#
-- source: t/date_formats.test:196
SELECT TIME_FORMAT("00:00:00", '%l %p');
--#
-- source: t/date_formats.test:197
SELECT TIME_FORMAT("01:00:00", '%l %p');
--#
-- source: t/date_formats.test:198
SELECT TIME_FORMAT("12:00:00", '%l %p');
--#
-- source: t/date_formats.test:199
SELECT TIME_FORMAT("23:00:00", '%l %p');
--#
-- source: t/date_formats.test:200
SELECT TIME_FORMAT("24:00:00", '%l %p');
--#
-- source: t/date_formats.test:201
SELECT TIME_FORMAT("25:00:00", '%l %p');
--#
-- source: t/date_formats.test:206
SELECT DATE_FORMAT('%Y-%m-%d %H:%i:%s', 1151414896);
--#
-- source: t/date_formats.test:212
select str_to_date('04 /30/2004', '%m /%d/%Y');
--#
-- source: t/date_formats.test:213
select str_to_date('04/30 /2004', '%m /%d /%Y');
--#
-- source: t/date_formats.test:214
select str_to_date('04/30/2004 ', '%m/%d/%Y ');
--#
-- source: t/date_formats.test:223
SELECT DATE_FORMAT("0000-01-01",'%W %d %M %Y') as valid_date;
--#
-- source: t/date_formats.test:224
SELECT DATE_FORMAT("0000-02-28",'%W %d %M %Y') as valid_date;
--#
-- source: t/date_formats.test:226
SELECT DATE_FORMAT("2009-01-01",'%W %d %M %Y') as valid_date;
--#
-- source: t/date_formats.test:239
SELECT LEAST('%', GET_FORMAT(datetime, 'eur'), CAST(GET_FORMAT(datetime, 'eur') AS CHAR(65535)));
--#
-- source: t/date_formats.test:255
SELECT CAST(TIME_FORMAT(NULL, '%s') AS CHAR);
--#
-- source: t/date_formats.test:256
SELECT CAST(TIME_FORMAT(NULL, '%s') AS SIGNED);
--#
-- source: t/date_formats.test:257
SELECT CAST(TIME_FORMAT(NULL, '%s') AS DECIMAL(23,6));
--#
-- source: t/date_formats.test:258
SELECT CAST(TIME_FORMAT(NULL, '%s') AS TIME);
--#
-- source: t/date_formats.test:259
SELECT CAST(TIME_FORMAT(NULL, '%s') AS DATE);
--#
-- source: t/date_formats.test:260
SELECT CAST(TIME_FORMAT(NULL, '%s') AS DATETIME);
--#
-- source: t/date_formats.test:261
SELECT TIME_FORMAT(NULL, '%s')+0e0;
--#
-- source: t/date_formats.test:286
CREATE TABLE t1 (a varchar(10), PRIMARY KEY (a));
--#
-- source: t/date_formats.test:287
CREATE TABLE t2 (a varchar(10), b date, PRIMARY KEY(a,b));
--#
-- source: t/date_formats.test:288
CREATE TABLE t3 (a varchar(10), b TIME, PRIMARY KEY(a,b));
--#
-- source: t/date_formats.test:289
INSERT INTO t1 VALUES ('test1');
--#
-- source: t/date_formats.test:290
INSERT INTO t2 VALUES
('test1','2016-12-13'),('test1','2016-12-14'),('test1','2016-12-15');
--#
-- source: t/date_formats.test:292
INSERT INTO t3 VALUES
('test1','11:13:14'), ('test1','12:13:14'), ('test1','10:13:14');
--#
-- source: t/date_formats.test:298
SELECT *
FROM t1 LEFT JOIN t2
  ON t2.a = 'test1' AND t2.b = '20161213'
WHERE t1.a = 'test1';
--#
-- source: t/date_formats.test:304
SELECT *
FROM t1 LEFT JOIN t2 IGNORE INDEX(PRIMARY)
  ON t2.a = 'test1' AND t2.b = '20161213'
WHERE t1.a = 'test1';
--#
-- source: t/date_formats.test:314
SELECT b, b = '20161213',
       CASE b WHEN '20161213' then 'found' ELSE 'not found' END FROM t2;
--#
-- source: t/date_formats.test:316
SELECT b, b IN ('20161213'), b in ('20161213', 0) FROM t2;
--#
-- source: t/date_formats.test:319
SELECT b, b = '121314',
       CASE b WHEN '121314' then 'found' ELSE 'not found' END FROM t3;
--#
-- source: t/date_formats.test:321
SELECT b, b in ('121314'), b in ('121314', 0) FROM t3;
--#
-- source: t/date_formats.test:340
PREPARE ps FROM "SELECT GET_FORMAT(?, 'ISO')";
--#
-- source: t/date_formats.test:346
SELECT STR_TO_DATE('31/11/22', '%d/%m/%Y');
--#
-- source: t/date_formats.test:347
SELECT STR_TO_DATE('2023-02-31','%Y-%m-%d');
--#
-- source: t/date_formats.test:348
SELECT STR_TO_DATE('2004.09.12 10:61:59','%Y.%m.%d %T');
--#
-- source: t/date_formats.test:349
SELECT STR_TO_DATE('0000-00-00','%Y-%m-%d');
--#
-- source: t/date_formats.test:356
SELECT STR_TO_DATE(IFNULL(PERIOD_ADD('*(+(', 0xa0),
                          BIT_OR(OCT(18446744073709551616))), '%i%m%T%V%U');
--#
-- source: t/date_formats.test:360
SELECT (ST_SIMPLIFY(PERIOD_DIFF(15898334837425003442, -9223372036854775807),
                    10) <> CURRENT_TIMESTAMP);
--#
-- source: t/dd_bootstrap_debug.test:152
SELECT t.comment FROM mysql.tables AS t, mysql.schemata AS s WHERE
  t.name = 'schemata' AND
  t.schema_id = s.id AND
  s.name = 'mysql';
--#
-- source: t/dd_column_and_index_name_collation.test:25
SELECT table_name, column_name FROM INFORMATION_SCHEMA.COLUMNS WHERE table_name= 't1' ORDER BY column_name;
--#
-- source: t/dd_column_and_index_name_collation.test:26
SELECT table_name, column_name FROM INFORMATION_SCHEMA.COLUMNS WHERE table_name= 't2' ORDER BY column_name;
--#
-- source: t/dd_column_and_index_name_collation.test:28
SELECT table_name, index_name, column_name FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_NAME= 't1' ORDER BY index_name;
--#
-- source: t/dd_column_and_index_name_collation.test:29
SELECT table_name, index_name, column_name FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_NAME= 't2' ORDER BY index_name;
--#
-- source: t/dd_debug.test:25
CREATE TABLE t1 (pk INT, col1 INT) ENGINE=InnoDB PARTITION BY KEY(pk) PARTITIONS 2;
--#
-- source: t/dd_debug.test:119
SELECT COUNT(*) FROM mysql.schemata WHERE name LIKE 's1';
--#
-- source: t/dd_debug.test:129
CREATE TABLE t1 (pk INT PRIMARY KEY);
--#
-- source: t/dd_debug.test:135
CREATE TABLE t1 (pk INT PRIMARY KEY) TABLESPACE no_such_tablespace;
--#
-- source: t/dd_debug.test:166
ALTER TABLE t1 ADD COLUMN c1 INT;
--#
-- source: t/dd_debug.test:183
CREATE TABLE v1_base_table (pk INT PRIMARY KEY);
--#
-- source: t/dd_debug.test:186
CREATE VIEW v1 AS SELECT * from v1_base_table;
--#
-- source: t/dd_debug.test:189
CREATE VIEW v1 AS SELECT pk from v1_base_table;
--#
-- source: t/dd_debug.test:206
DROP TABLE v1_base_table;
--#
-- source: t/dd_debug.test:222
SELECT COUNT(*) FROM mysql.tablespaces WHERE name LIKE 'ts1';
--#
-- source: t/dd_debug.test:274
CREATE VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/dd_debug.test:281
CREATE TABLE t2 (i INT);
--#
-- source: t/dd_debug.test:282
CREATE VIEW v1 AS SELECT * FROM t1, t2;
--#
-- source: t/dd_debug.test:289
CREATE TABLE t1(a INT PRIMARY KEY);
--#
-- source: t/dd_debug.test:301
CREATE TABLE t2 (fk INT, FOREIGN KEY (FK) REFERENCES t1 (PK));
--#
-- source: t/dd_debug.test:306
SELECT foreign_key_column_usage.referenced_column_name
FROM mysql.foreign_key_column_usage, mysql.foreign_keys, mysql.tables
WHERE tables.name= 't2'
AND tables.id = foreign_keys.table_id
AND foreign_keys.id = foreign_key_column_usage.foreign_key_id;
--#
-- source: t/dd_debug.test:318
CREATE TABLE t1(a INT) Engine=InnoDB;
--#
-- source: t/dd_debug.test:346
CREATE TABLE t1(pk INT PRIMARY KEY, s VARCHAR(10), FULLTEXT idx(s));
--#
-- source: t/dd_debug_lowercase1.test:13
CREATE TABLE t1 (c1 INT PRIMARY KEY);
--#
-- source: t/dd_debug_lowercase1.test:14
CREATE TABLE t2 (c1 INT, FOREIGN KEY (c1) REFERENCES TEST.T1 (c1));
--#
-- source: t/dd_debug_lowercase1.test:17
SELECT unique_constraint_schema, referenced_table_name
  FROM information_schema.referential_constraints WHERE table_name = 't2';
--#
-- source: t/dd_debug_lowercase1.test:20
SELECT referenced_table_schema, referenced_table_name
   FROM mysql.foreign_keys, mysql.tables
  WHERE tables.name= 't2' AND foreign_keys.table_id = tables.id;
--#
-- source: t/dd_is_compatibility_cs.test:8
Failed to compress the gtid_executed table
Failed to save the set of Global Transaction Identifiers
;
--#
-- source: t/dd_is_compatibility_cs.test:36
CREATE TABLE t1 (i INTEGER, KEY cached_key(i)) ENGINE=INNODB STATS_PERSISTENT=0;
--#
-- source: t/dd_is_compatibility_cs.test:37
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
(11), (12), (13), (14), (15), (16), (17), (18), (19);
--#
-- source: t/dd_is_compatibility_cs.test:49
CREATE TABLE t1 (i INTEGER, KEY latest_key(i));
--#
-- source: t/dd_is_compatibility_cs.test:50
INSERT INTO t1 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/dd_is_compatibility_cs.test:77
SELECT table_name FROM information_schema.tables
  WHERE TABLE_NAME LIKE 'tables' AND TABLE_SCHEMA LIKE 'mysql'
  ORDER BY table_name COLLATE utf8mb3_general_ci;
--#
-- source: t/dd_is_compatibility_cs.test:81
SELECT table_name FROM information_schema.tables
  WHERE TABLE_NAME LIKE '%tables%' AND TABLE_SCHEMA LIKE 'mysql'
  ORDER BY table_name COLLATE utf8mb3_general_ci;
--#
-- source: t/dd_is_compatibility_cs.test:95
SELECT table_name FROM information_schema.tables
  WHERE table_schema = 'no such schema';
--#
-- source: t/dd_is_compatibility_cs.test:99
SELECT table_name as 'table_name' FROM information_schema.tables
  WHERE table_schema = 'no such schema';
--#
-- source: t/dd_is_compatibility_cs.test:116
CREATE TABLE t1 (f1 int);
--#
-- source: t/dd_is_compatibility_cs.test:117
INSERT INTO t1 VALUES (20);
--#
-- source: t/dd_is_compatibility_cs.test:120
SELECT TABLE_NAME,
       IF(CREATE_TIME IS NULL, 'no create time', 'have create time')
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME='t1';
--#
-- source: t/dd_is_compatibility_cs.test:142
CREATE TABLE t1 LIKE information_schema.CHARACTER_SETS;
--#
-- source: t/dd_is_compatibility_cs.test:145
CREATE TABLE t1 AS SELECT * FROM information_schema.CHARACTER_SETS;
--#
-- source: t/dd_is_compatibility_cs.test:150
CREATE TABLE t1 LIKE information_schema.processlist;
--#
-- source: t/dd_is_compatibility_cs.test:161
SELECT table_name FROM information_schema.tables
  WHERE table_name LIKE 'no_such_table';
--#
-- source: t/dd_is_compatibility_cs.test:163
SELECT table_name AS 'table_name'
  FROM information_schema.tables
  WHERE table_name LIKE 'no_such_table';
--#
-- source: t/dd_is_compatibility_cs.test:169
CREATE VIEW v1 AS SELECT table_name
  FROM information_schema.tables
  WHERE table_schema LIKE 'information_schema'
        AND table_name NOT LIKE 'INNODB%'
        AND table_name NOT LIKE 'ndb%'
  ORDER BY table_name COLLATE utf8mb3_GENERAL_CI;
--#
-- source: t/dd_is_compatibility_cs.test:183
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME LIKE 'no_such_table';
--#
-- source: t/dd_is_compatibility_cs.test:189
SELECT count(*) = IF(@@lower_case_table_names = 0, 6, 11)
  FROM information_schema.tables
  WHERE table_name LIKE 'TAB%';
--#
-- source: t/dd_is_compatibility_cs.test:192
SELECT count(*) = IF(@@lower_case_table_names = 0, 5, 11)
  FROM information_schema.tables
  WHERE table_name LIKE 'tab%';
--#
-- source: t/dd_is_compatibility_cs.test:209
SELECT COUNT(*)+IF(@@lower_case_table_names=0, 1, 0) FROM
INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='INFORMATION_SCHEMA' AND
TABLE_NAME='TABLES';
--#
-- source: t/dd_is_compatibility_cs.test:247
CREATE TABLE t1(a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/dd_is_compatibility_cs.test:310
select count(*) = 1 from information_schema.processlist
  where state = "Waiting for table metadata lock" and
        info = "CREATE TABLE t2 AS SELECT * FROM t1";
--#
-- source: t/dd_is_compatibility_cs.test:320
SELECT table_name, table_type, auto_increment, table_comment
       FROM information_schema.tables
       WHERE table_schema='test' and table_name='t2';
--#
-- source: t/dd_is_compatibility_cs.test:341
CREATE TABLE t1 (c1 INT(11) DEFAULT NULL, c2 INT(11) DEFAULT NULL);
--#
-- source: t/dd_is_compatibility_cs.test:342
INSERT INTO t1 VALUES(5, 5);
--#
-- source: t/dd_is_compatibility_cs.test:344
CREATE VIEW v1 AS SELECT A.c1 AS c1 FROM t1 A
                  WHERE EXISTS(SELECT B.c2 FROM t1 B WHERE (B.c2 = A.c1));
--#
-- source: t/dd_is_compatibility_cs.test:350
SELECT table_name, is_updatable FROM INFORMATION_SCHEMA.VIEWS
                                WHERE table_name = 'v1';
--#
-- source: t/dd_is_compatibility_cs.test:353
INSERT INTO v1 VALUES (10);
--#
-- source: t/dd_is_compatibility_cs.test:355
UPDATE v1 SET c1=25;
--#
-- source: t/dd_is_compatibility_cs.test:357
DELETE FROM v1;
--#
-- source: t/dd_is_compatibility_cs.test:376
CREATE TABLE t1(f1 int);
--#
-- source: t/dd_is_compatibility_cs.test:377
CREATE VIEW v1 AS SELECT f1+1 AS a FROM t1;
--#
-- source: t/dd_is_compatibility_cs.test:380
SELECT table_name, is_updatable FROM INFORMATION_SCHEMA.VIEWS
    WHERE table_schema != 'sys' ORDER BY table_name;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:35
CREATE TABLE t1 ( a INT, KEY (a) INVISIBLE );
--#
-- source: t/dd_is_compatibility_cs_myisam.test:36
CREATE TABLE t2 ( a INT, KEY (a) INVISIBLE ) ENGINE=MyISAM;
--#
-- source: t/dd_is_compatibility_cs_myisam.test:39
CREATE TABLE t3 ( a INT, KEY (a));
--#
-- source: t/dd_is_compatibility_cs_myisam.test:43
CREATE TABLE t4 ( a INT, KEY (a)) ENGINE=MyISAM;
--#
-- source: t/dd_is_concurrency.test:15
CREATE TABLE t1 (f1 int) COMMENT='abc';
--#
-- source: t/dd_is_concurrency.test:18
CREATE VIEW not_system_view AS
  SELECT name as table_name, comment FROM mysql.tables;
--#
-- source: t/dd_is_concurrency.test:34
UPDATE mysql.tables SET comment='mno' where name='t1';
--#
-- source: t/dd_is_concurrency.test:40
SELECT table_name, table_comment
  FROM INFORMATION_SCHEMA.TABLES
  WHERE table_name='t1';
--#
-- source: t/dd_is_concurrency.test:52
performance_schema.data_locks
  WHERE OBJECT_SCHEMA='mysql' AND
        OBJECT_NAME='tables' and LOCK_STATUS='WAITING';
--#
-- source: t/dd_is_concurrency.test:58
rollback;
--#
-- source: t/dd_is_concurrency.test:64
commit;
--#
-- source: t/dd_is_concurrency.test:88
SELECT table_name, comment
  FROM not_system_view
  WHERE table_name='t1';
--#
-- source: t/dd_is_concurrency.test:175
SELECT table_name, table_comment
  FROM INFORMATION_SCHEMA.TABLES
  WHERE table_name='t1'
  LOCK IN SHARE MODE;
--#
-- source: t/dd_is_concurrency.test:182
SELECT table_name, table_comment
  FROM INFORMATION_SCHEMA.TABLES
  WHERE table_name='t1'
  FOR UPDATE;
--#
-- source: t/dd_is_concurrency.test:212
SELECT table_name, comment
  FROM not_system_view
  WHERE table_name='t1'
  LOCK IN SHARE MODE;
--#
-- source: t/dd_is_concurrency.test:218
SELECT table_name, comment
  FROM not_system_view
  WHERE table_name='t1'
  FOR UPDATE;
--#
-- source: t/dd_is_concurrency.test:232
DROP VIEW not_system_view;
--#
-- source: t/dd_is_debug.test:15
CREATE TABLE t1 (a VARCHAR(200), b TEXT, FULLTEXT (a,b));
--#
-- source: t/dd_is_debug.test:16
INSERT INTO t1 VALUES ('a','b');
--#
-- source: t/dd_is_debug.test:18
SELECT table_name, cardinality  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE cardinality > 0 and table_schema='test';
--#
-- source: t/dd_is_debug.test:47
CREATE TABLE t1(f1 INT, s VARCHAR(10));
--#
-- source: t/dd_is_debug.test:48
SELECT TABLE_NAME, CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME='t1';
--#
-- source: t/dd_is_debug.test:51
update mysql.tables set options=concat(options,"abc") where name='t1';
--#
-- source: t/dd_is_debug.test:64
CREATE TABLE t1 (f1 INT );
--#
-- source: t/dd_is_debug.test:98
SELECT * FROM INFORMATION_SCHEMA.EVENTS, t2;
--#
-- source: t/dd_is_debug.test:122
SELECT SCHEMA_NAME, OPTIONS FROM INFORMATION_SCHEMA.SCHEMATA_EXTENSIONS
  WHERE SCHEMA_NAME = 's';
--#
-- source: t/dd_is_debug.test:126
UPDATE mysql.schemata SET options = 'abc' WHERE name = 's';
--#
-- source: t/dd_is_debug.test:127
SELECT options FROM mysql.schemata WHERE name = 's';
--#
-- source: t/dd_is_debug_myisam.test:16
CREATE TABLE time_zone(f1 INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/dd_is_debug_myisam.test:17
INSERT INTO time_zone VALUES (10);
--#
-- source: t/dd_is_debug_myisam.test:23
SELECT * FROM INFORMATION_SCHEMA.STATISTICS WHERE TABLE_SCHEMA='test' AND
                                                  TABLE_NAME = 'time_zone';
--#
-- source: t/dd_is_debug_myisam.test:27
DROP TABLE time_zone;
--#
-- source: t/dd_is_gcov.test:13
CREATE TABLE t1 (a1 INTEGER,
                 a2 INTEGER GENERATED ALWAYS AS (a1 * 2) STORED,
                 a3 INTEGER GENERATED ALWAYS AS (a1 * 3) VIRTUAL,
                 KEY (a1) );
--#
-- source: t/dd_is_gcov_myisam.test:25
SELECT CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME='t1' OR TABLE_NAME='t2';
--#
-- source: t/dd_is_gcov_myisam.test:35
CREATE TEMPORARY TABLE t1 (
  a INTEGER NOT NULL DEFAULT 1,
  b INTEGER NOT NULL AUTO_INCREMENT PRIMARY KEY,
  c INTEGER,
  d INTEGER GENERATED ALWAYS AS (a * 2) STORED,
  e POINT NOT NULL SRID 0,
  f CHAR(30),
  g INT,
  h TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  KEY(g), SPATIAL KEY(e), FULLTEXT(f)) engine=myisam;
--#
-- source: t/dd_is_gcov_myisam.test:46
CREATE INDEX b_index USING btree ON t1( b );
--#
-- source: t/dd_is_gcov_myisam.test:47
CREATE INDEX h_index USING hash ON t1( c );
--#
-- source: t/dd_is_gcov_myisam.test:48
CREATE INDEX g_index ON t1( f(4) ) COMMENT 'ABC';
--#
-- source: t/dd_is_gcov_myisam.test:49
CREATE INDEX r_index USING rtree ON t1( a ) USING btree;
--#
-- source: t/dd_is_view_usage.test:10
CREATE TABLE t1 (c1 INT);
--#
-- source: t/dd_is_view_usage.test:13
CREATE VIEW v1 AS SELECT f1() AS f1;
--#
-- source: t/dd_is_view_usage.test:14
CREATE VIEW v2 AS SELECT f1, f2() AS f2  FROM v1;
--#
-- source: t/dd_is_view_usage.test:15
CREATE VIEW v3 AS SELECT c1, f2 FROM t1, v2;
--#
-- source: t/dd_is_view_usage.test:19
SELECT * FROM INFORMATION_SCHEMA.VIEW_TABLE_USAGE
  WHERE VIEW_SCHEMA='db1' ORDER BY VIEW_NAME, TABLE_NAME;
--#
-- source: t/dd_is_view_usage.test:24
SELECT * FROM INFORMATION_SCHEMA.VIEW_ROUTINE_USAGE
  WHERE TABLE_SCHEMA='db1';
--#
-- source: t/dd_is_view_usage.test:30
ALTER TABLE t1 RENAME COLUMN c1 TO c2;
--#
-- source: t/dd_is_view_usage.test:31
SELECT * FROM INFORMATION_SCHEMA.VIEW_TABLE_USAGE
  WHERE VIEW_SCHEMA='db1' AND VIEW_NAME='v3';
--#
-- source: t/dd_is_view_usage.test:33
ALTER TABLE t1 RENAME COLUMN c2 TO c1;
--#
-- source: t/dd_is_view_usage.test:41
SELECT * FROM INFORMATION_SCHEMA.VIEW_ROUTINE_USAGE
  WHERE TABLE_SCHEMA='db1' AND TABLE_NAME='v1';
--#
-- source: t/dd_is_view_usage.test:98
DROP VIEW v1, v2, v3;
--#
-- source: t/dd_is_view_usage.test:106
CREATE VIEW v1 AS SELECT c1 FROM t1;
--#
-- source: t/dd_is_view_usage.test:143
CREATE VIEW v2 AS SELECT f1();
--#
-- source: t/dd_is_view_usage.test:146
CREATE TABLE t2(c1 INT);
--#
-- source: t/dd_is_view_usage.test:147
CREATE VIEW v3 AS SELECT c1 FROM t2;
--#
-- source: t/dd_is_view_usage.test:149
CREATE VIEW v4 AS SELECT f2();
--#
-- source: t/dd_is_view_usage.test:164
DROP VIEW v1,v2;
--#
-- source: t/dd_is_view_usage.test:170
DROP VIEW v3,v4;
--#
-- source: t/dd_pfs.test:20
create table s.t1(i int);
--#
-- source: t/dd_pfs.test:21
create table s.t2(i int) tablespace innodb_system;
--#
-- source: t/dd_pfs.test:200
CREATE TABLE test.tables (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `schema_id` bigint unsigned NOT NULL,
  `name` varchar(64) COLLATE utf8mb3_bin NOT NULL,
  `type` enum('BASE TABLE','VIEW','SYSTEM VIEW') COLLATE utf8mb3_bin NOT NULL,
  `engine` varchar(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `mysql_version_id` int unsigned NOT NULL,
  `row_format` enum('Fixed','Dynamic','Compressed','Redundant','Compact','Paged') COLLATE utf8mb3_bin DEFAULT NULL,
  `collation_id` bigint unsigned DEFAULT NULL,
  `comment` varchar(2048) COLLATE utf8mb3_bin NOT NULL,
  `hidden` enum('Visible','System','SE','DDL') COLLATE utf8mb3_bin NOT NULL,
  `options` mediumtext COLLATE utf8mb3_bin,
  `se_private_data` mediumtext COLLATE utf8mb3_bin,
  `se_private_id` bigint unsigned DEFAULT NULL,
  `tablespace_id` bigint unsigned DEFAULT NULL,
  `partition_type` enum('HASH','KEY_51','KEY_55','LINEAR_HASH','LINEAR_KEY_51','LINEAR_KEY_55','RANGE','LIST','RANGE_COLUMNS','LIST_COLUMNS','AUTO','AUTO_LINEAR') COLLATE utf8mb3_bin DEFAULT NULL,
  `partition_expression` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `partition_expression_utf8` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `default_partitioning` enum('NO','YES','NUMBER') COLLATE utf8mb3_bin DEFAULT NULL,
  `subpartition_type` enum('HASH','KEY_51','KEY_55','LINEAR_HASH','LINEAR_KEY_51','LINEAR_KEY_55') COLLATE utf8mb3_bin DEFAULT NULL,
  `subpartition_expression` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `subpartition_expression_utf8` varchar(2048) COLLATE utf8mb3_bin DEFAULT NULL,
  `default_subpartitioning` enum('NO','YES','NUMBER') COLLATE utf8mb3_bin DEFAULT NULL,
  `created` timestamp NOT NULL,
  `last_altered` timestamp NOT NULL,
  `view_definition` longblob,
  `view_definition_utf8` longtext COLLATE utf8mb3_bin,
  `view_check_option` enum('NONE','LOCAL','CASCADED') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_is_updatable` enum('NO','YES') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_algorithm` enum('UNDEFINED','TEMPTABLE','MERGE') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_security_type` enum('DEFAULT','INVOKER','DEFINER') COLLATE utf8mb3_bin DEFAULT NULL,
  `view_definer` varchar(192) COLLATE utf8mb3_bin DEFAULT NULL,
  `view_client_collation_id` bigint unsigned DEFAULT NULL,
  `view_connection_collation_id` bigint unsigned DEFAULT NULL,
  `view_column_names` longtext COLLATE utf8mb3_bin,
  `last_checked_for_upgrade_version_id` int unsigned NOT NULL,
  `engine_attribute` json DEFAULT NULL,
  `secondary_engine_attribute` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `schema_id` (`schema_id`,`name`),
  UNIQUE KEY `engine` (`engine`,`se_private_id`),
  KEY `engine_2` (`engine`),
  KEY `collation_id` (`collation_id`),
  KEY `tablespace_id` (`tablespace_id`),
  KEY `type` (`type`),
  KEY `view_client_collation_id` (`view_client_collation_id`),
  KEY `view_connection_collation_id` (`view_connection_collation_id`),
  KEY `type_2` (`type`,`view_definer`),
  CONSTRAINT `tables_ibfk_1` FOREIGN KEY (`schema_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_2` FOREIGN KEY (`collation_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_3` FOREIGN KEY (`tablespace_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_4` FOREIGN KEY (`view_client_collation_id`) REFERENCES test.dummy (`id`),
  CONSTRAINT `tables_ibfk_5` FOREIGN KEY (`view_connection_collation_id`) REFERENCES test.dummy (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin STATS_PERSISTENT=0 ROW_FORMAT=DYNAMIC;
--#
-- source: t/dd_pfs.test:269
DROP TABLE test.tables;
--#
-- source: t/dd_pfs.test:404
CREATE TABLE s1.t_myisam(i INT) ENGINE=MYISAM;
--#
-- source: t/dd_pfs.test:405
CREATE VIEW s1.v1 AS SELECT * FROM s1.t_myisam;
--#
-- source: t/dd_pfs.test:406
SELECT * FROM s1.v1;
--#
-- source: t/dd_pfs.test:442
CREATE TABLE s2.t_innodb(i INT) TABLESPACE=innodb_system;
--#
-- source: t/dd_pfs.test:443
CREATE VIEW v2 AS SELECT * FROM s2.t_innodb;
--#
-- source: t/dd_pfs.test:444
SELECT * FROM v2;
--#
-- source: t/dd_pfs.test:480
CREATE TABLE s3.t_innodb(i INT) TABLESPACE=innodb_system;
--#
-- source: t/dd_pfs.test:481
CREATE VIEW s3.v3 AS SELECT * FROM s3.t_innodb;
--#
-- source: t/dd_pfs.test:482
SELECT * FROM s3.v3;
--#
-- source: t/dd_pfs.test:518
CREATE VIEW s4.v4 AS SELECT 1 AS i;
--#
-- source: t/dd_pfs.test:519
CREATE VIEW s4.v5 AS SELECT * FROM s4.v4;
--#
-- source: t/dd_pfs.test:520
SELECT * FROM s4.v5;
--#
-- source: t/dd_schema_definition_debug.test:132
CREATE TABLE dd_check_table (id INT(11) NOT NULL AUTO_INCREMENT PRIMARY KEY,
   t TEXT NOT NULL,
   row_hash VARCHAR(64) DEFAULT NULL);
--#
-- source: t/dd_schema_definition_debug.test:144
INSERT INTO dd_check_table(t)
  SELECT CONCAT(id, '-', catalog_id, '-',
    name, '-', default_collation_id, '-',
    IFNULL(options, 'NULL'))
  FROM mysql.schemata
  WHERE name = 'mysql';
--#
-- source: t/dd_schema_definition_debug.test:152
INSERT INTO dd_check_table(t)
  SELECT CONCAT(id, '-', name, '-',
    IFNULL(options, 'NULL'), '-',
    IFNULL(INSERT(se_private_data,
             INSTR(se_private_data, 'server_version'),
             20, 'server_version=x'),
      'NULL'),
    '-', comment, '-', engine)
  FROM mysql.tablespaces
  WHERE name = 'mysql';
--#
-- source: t/dd_schema_definition_debug.test:271
UPDATE dd_check_table SET row_hash = SHA2(t, 256);
--#
-- source: t/dd_schema_definition_debug.test:278
CREATE TABLE whole_schema(row_checksums LONGTEXT, checksum VARCHAR(64));
--#
-- source: t/dd_schema_definition_debug.test:279
INSERT INTO whole_schema (row_checksums)
  SELECT GROUP_CONCAT(row_hash ORDER BY id)
    FROM dd_check_table;
--#
-- source: t/dd_schema_definition_debug.test:282
UPDATE whole_schema SET checksum = SHA2(row_checksums, 256);
--#
-- source: t/dd_schema_definition_debug.test:285
< @@group_concat_max_len;
--#
-- source: t/dd_schema_definition_debug.test:296
CREATE TABLE dd_published_schema(
  version VARCHAR(20),
  lctn BOOL,
  checksum VARCHAR(64),
  PRIMARY KEY (version, lctn));
--#
-- source: t/dd_schema_definition_debug.test:303
INSERT INTO dd_published_schema
  VALUES ('80004', 0,
    '7de8b2fe214be4dbb15c3d8e4c08ab74f190bca269dd08861a4cf66ea5de1804');
--#
-- source: t/dd_schema_definition_debug.test:306
INSERT INTO dd_published_schema
  VALUES ('80004', 1,
    'f607ab08b2d2b2d93d8867ad75116655d9c942647245d7846be440ec916c440f');
--#
-- source: t/dd_schema_definition_debug.test:309
INSERT INTO dd_published_schema
  VALUES ('80011', 0,
    'e849364aeb724ff89f9d4d01bea6e933b9f0ef5087b4098a83acbe584a2f0702');
--#
-- source: t/dd_schema_definition_debug.test:312
INSERT INTO dd_published_schema
  VALUES ('80011', 1,
    'ac9e620d1fcd8389cce7660c7f7bbc0acbe3a31fd52799ef8816981bf6de73fd');
--#
-- source: t/dd_schema_definition_debug.test:315
INSERT INTO dd_published_schema
  VALUES ('80012', 0,
    '99a69f08be21df8b57153fa84f393dee3deb01ad43551d7268718db479c4d102');
--#
-- source: t/dd_schema_definition_debug.test:318
INSERT INTO dd_published_schema
  VALUES ('80012', 1,
    '3ae447b4c0b3d3575978bad87c6d8b47de6066a28d408d2ba563fb7b84f6fdfa');
--#
-- source: t/dd_schema_definition_debug.test:321
INSERT INTO dd_published_schema
  VALUES ('80013', 0,
    '2839a06b849f7f622b51ddc9ad8c8b73d8d8437a930ddbdc7224e76ab0ea65c5');
--#
-- source: t/dd_schema_definition_debug.test:324
INSERT INTO dd_published_schema
  VALUES ('80013', 1,
    'cabd11189d82dd3f93c9affa5a998d684f8ed617848d9787a38ba098472bae02');
--#
-- source: t/dd_schema_definition_debug.test:327
INSERT INTO dd_published_schema
  VALUES ('80014', 0,
    'a1602dbb8a2af87654c3880adb8dfb977d2f0fab6e3a54d8b44f5ceff7782959');
--#
-- source: t/dd_schema_definition_debug.test:330
INSERT INTO dd_published_schema
  VALUES ('80014', 1,
    'cc5651651505fe0a4ebccb74d82e6fcd9555a4bd29478e21637c95da98f4537c');
--#
-- source: t/dd_schema_definition_debug.test:334
INSERT INTO dd_published_schema
  VALUES('80016', 0,
    '53c96d1a123e9b4370aef8e9f0d0396860f78f7dd0b8e6ce89faa9c3fddd1da6');
--#
-- source: t/dd_schema_definition_debug.test:337
INSERT INTO dd_published_schema
  VALUES('80016', 1,
    '4dfe903c56e29601504a494bcc881055115b2f5d32cee32462708c233f5e1434');
--#
-- source: t/dd_schema_definition_debug.test:340
INSERT INTO dd_published_schema
  VALUES('80017', 0,
    '096c3d8c87873eb917cb03cd0a701f74e49587904836061ef9ca33c253eeb3ca');
--#
-- source: t/dd_schema_definition_debug.test:343
INSERT INTO dd_published_schema
  VALUES('80017', 1,
    '76c4ef5922cfd8e2a736e538ada4b03b6b122fbd0df2ac5abfbd999e3316b17b');
--#
-- source: t/dd_schema_definition_debug.test:346
INSERT INTO dd_published_schema
  VALUES('80021', 0,
    '80557e59b7af79e8a43e4b5efb7d5bab6a2db966935f0fe411b05b81cfdd1252');
--#
-- source: t/dd_schema_definition_debug.test:349
INSERT INTO dd_published_schema
  VALUES('80021', 1,
    '1e886824945b448e2636e16360fc2078c33cf7980d07d13d62913d8a1d33e7f5');
--#
-- source: t/dd_schema_definition_debug.test:352
INSERT INTO dd_published_schema
  VALUES('80022', 0,
    '5329f0032a5ea7cae6adcbfa5519c2aca93f8eacc99db4d9ff463320196e87e5');
--#
-- source: t/dd_schema_definition_debug.test:355
INSERT INTO dd_published_schema
  VALUES('80022', 1,
    '90493021c4a9565f9bd050481f046dbf7e0741f647397a1d8b46aaadd8581484');
--#
-- source: t/dd_schema_definition_debug.test:358
INSERT INTO dd_published_schema
  VALUES('80023', 0,
    'ba451f47c6774de7dddec4417b8a923e9ada805ec9ca68e9ef56b3ba6bd414f3');
--#
-- source: t/dd_schema_definition_debug.test:361
INSERT INTO dd_published_schema
  VALUES('80023', 1,
    '6e3311099b985c198bb3acbc88495825847dac79588dea4f0be2e4219ad7c52b');
--#
-- source: t/dd_schema_definition_debug.test:364
INSERT INTO dd_published_schema
  VALUES('80200', 0,
    'a3e8513fa7db0783beba8ced3371196cc20ecb05291a6d0cdef545f1a4e8be25');
--#
-- source: t/dd_schema_definition_debug.test:367
INSERT INTO dd_published_schema
  VALUES('80200', 1,
    '8ee19626f672bcb6e487fe3555cc9580e9de021144aa047a09446244002aaa05');
--#
-- source: t/dd_schema_definition_debug.test:370
INSERT INTO dd_published_schema
  VALUES('90000', 0,
    '86dd5133e2341df99d857ecc95b14015eb959d923a14daf05b750c608173bb28');
--#
-- source: t/dd_schema_definition_debug.test:373
INSERT INTO dd_published_schema
  VALUES('90000', 1,
    'ef7f041211ae273122471bec470459f852c72d53d00832b8ab4c51697acf9872');
--#
-- source: t/dd_schema_definition_debug.test:376
INSERT INTO dd_published_schema
  VALUES('90200', 0,
    '5415a58136cdced035b195994cb452b90fa502bf3a37d90d454d84243eafb6c1');
--#
-- source: t/dd_schema_definition_debug.test:379
INSERT INTO dd_published_schema
  VALUES('90200', 1,
    'bab8c1820f40ff7c8a8ff6776962b9e90605918637bd5345789ed703fa911fc3');
--#
-- source: t/dd_schema_definition_debug.test:382
INSERT INTO dd_published_schema
  VALUES('90500', 0,
    '1d90fc6269b2b4241a357c6af818e5639021249f7ce213ec8d6445bc6a2000e5');
--#
-- source: t/dd_schema_definition_debug.test:385
INSERT INTO dd_published_schema
  VALUES('90500', 1,
    '74da9e2f339801697f9daef2635d24c6d3bf982365d4b06dd67bd8b578e1ac1c');
--#
-- source: t/dd_schema_definition_debug.test:389
SELECT IFNULL(CONCAT('The schema checksum corresponds to DD version ',
                     version, '.'),
              CONCAT('No DD version found with schema checksum ',
                     whole_schema.checksum, '.')) AS CHECK_STATUS
  FROM dd_published_schema
    RIGHT OUTER JOIN whole_schema
    ON dd_published_schema.checksum= whole_schema.checksum;
--#
-- source: t/dd_stages.test:17
update performance_schema.threads set instrumented = 'NO' where processlist_id = connection_id();
--#
-- source: t/dd_stages.test:38
insert into t1 values (1), (2), (3), (4), (5);
--#
-- source: t/dd_stages.test:44
select event_name from performance_schema.events_stages_history_long
  where thread_id = @con1_thread_id and
        event_name like '%Opening %tables' or
        event_name like '%Locking system tables' or
        event_name like '%System lock';
--#
-- source: t/dd_stages.test:56
update performance_schema.threads set instrumented = 'YES' where processlist_id = connection_id();
--#
-- source: t/dd_string.test:8
CREATE TABLE t1(i int);
--#
-- source: t/dd_string.test:17
CREATE TABLE baseline AS
  SELECT * FROM performance_schema.memory_summary_global_by_event_name
    WHERE EVENT_NAME = 'memory/sql/dd::String_type';
--#
-- source: t/dd_string.test:30
CREATE TABLE after_create AS
  SELECT * FROM performance_schema.memory_summary_global_by_event_name
    WHERE EVENT_NAME = 'memory/sql/dd::String_type';
--#
-- source: t/dd_string.test:63
CREATE TABLE percents (EVENT_NAME VARCHAR(512), ALLOC_PCT DECIMAL(10,3),
                       FREE_PCT DECIMAL(10,3), BYTES_ALLOC_PCT DECIMAL(10,3),
                       BYTES_FREE_PCT DECIMAL(10,3));
--#
-- source: t/dd_string.test:67
INSERT INTO percents
  SELECT
    baseline.EVENT_NAME,
    100 * ROUND(diffs.COUNT_ALLOC_DIFF / baseline.COUNT_ALLOC, 5),
    100 * ROUND(diffs.COUNT_FREE_DIFF / baseline.COUNT_FREE, 5),
    100 * ROUND(diffs.SUM_NUMBER_OF_BYTES_ALLOC_DIFF / baseline.SUM_NUMBER_OF_BYTES_ALLOC, 5),
    100 * ROUND(diffs.SUM_NUMBER_OF_BYTES_FREE_DIFF / baseline.SUM_NUMBER_OF_BYTES_FREE, 5)
  FROM diffs, baseline
  WHERE diffs.EVENT_NAME = baseline.EVENT_NAME;
--#
-- source: t/dd_string.test:83
SELECT
  baseline.EVENT_NAME AS 'PSI MEMORY EVENT NAME',
  baseline.COUNT_ALLOC AS 'BASE ALLOC',
  after_create.COUNT_ALLOC AS 'POST ALLOC',
  diffs.COUNT_ALLOC_DIFF AS DELTA,
  percents.ALLOC_PCT AS PCT_CHANGE,
  'Exceeds threshold of +19%' AS REASON
FROM baseline JOIN (after_create, diffs, percents) ON
  (baseline.EVENT_NAME = after_create.EVENT_NAME AND
   baseline.EVENT_NAME = diffs.EVENT_NAME AND
   baseline.EVENT_NAME = percents.EVENT_NAME)
WHERE percents.ALLOC_PCT > 19;
--#
-- source: t/dd_string.test:99
SELECT
  baseline.EVENT_NAME AS 'PSI MEMORY EVENT NAME',
  baseline.SUM_NUMBER_OF_BYTES_ALLOC AS 'BASE ALLOC BYTES',
  after_create.SUM_NUMBER_OF_BYTES_ALLOC AS 'POST ALLOC BYTES',
  diffs.SUM_NUMBER_OF_BYTES_ALLOC_DIFF AS DELTA,
  percents.BYTES_ALLOC_PCT AS PCT_CHANGE,
  'Exceeds threshold of +29%' AS REASON
FROM baseline JOIN (after_create, diffs, percents) ON
  (baseline.EVENT_NAME = after_create.EVENT_NAME AND
   baseline.EVENT_NAME = diffs.EVENT_NAME AND
   baseline.EVENT_NAME = percents.EVENT_NAME)
WHERE percents.BYTES_ALLOC_PCT > 29;
--#
-- source: t/dd_string.test:114
DROP TABLE percents;
--#
-- source: t/dd_string.test:115
DROP TABLE diffs;
--#
-- source: t/dd_string.test:116
DROP TABLE after_create;
--#
-- source: t/dd_string.test:118
DROP TABLE baseline;
--#
-- source: t/dd_table_access.test:31
CREATE TABLE table_not_white_listed (pk INTEGER PRIMARY KEY) TABLESPACE mysql;
--#
-- source: t/dd_table_access.test:34
CREATE TABLE t (pk BIGINT UNSIGNED PRIMARY KEY);
--#
-- source: t/dd_table_access.test:52
SELECT @old_description:= stat_description FROM  mysql.innodb_index_stats
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:55
UPDATE mysql.innodb_index_stats SET stat_description= 'Updated'
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:58
SELECT stat_description FROM mysql.innodb_index_stats
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:61
UPDATE mysql.innodb_index_stats SET stat_description= @old_description
    WHERE database_name= 'mysql' AND table_name= 't' AND
          index_name= 'PRIMARY' AND stat_name= 'size';
--#
-- source: t/dd_table_access.test:67
DROP TABLE mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:69
CREATE TABLE mysql.innodb_index_stats(i INTEGER);
--#
-- source: t/dd_table_access.test:72
CREATE TABLE t1 SELECT * FROM mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:78
CREATE TABLE t1 LIKE mysql.innodb_index_stats;
--#
-- source: t/dd_table_access.test:94
SELECT TABLE_NAME, TABLE_COMMENT FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='innodb_index_stats';
--#
-- source: t/dd_upgrade_36890891.test:83
SELECT "errlog>>" AS indent, prio, data
  FROM performance_schema.error_log
 WHERE error_code IN("MY-014078", "MY-014079", "MY-015652")
 ORDER BY logged ASC;
--#
-- source: t/dd_upgrade_cs.test:104
INSERT INTO t1 VALUES (100);
--#
-- source: t/dd_upgrade_cs.test:146
SELECT TABLE_NAME, TABLE_COMMENT FROM INFORMATION_SCHEMA.TABLES
         WHERE TABLE_NAME = 'schema_auto_increment_columns' OR
               TABLE_NAME = 'schema_object_overview' OR
               TABLE_NAME = 'schema_redundant_indexes' OR
               TABLE_NAME = 'schema_unused_indexes' OR
               TABLE_NAME = 'x$schema_flattened_keys'
         ORDER BY TABLE_NAME;
--#
-- source: t/dd_upgrade_cs.test:160
SELECT COUNT(*) FROM mysql.global_grants
  WHERE user = 'mysql.session'
        AND host = 'localhost'
        AND priv = 'TABLE_ENCRYPTION_ADMIN';
--#
-- source: t/dd_upgrade_cs.test:392
ALTER TABLE t1 ADD COLUMN col2 VARCHAR(15);
--#
-- source: t/dd_upgrade_error_debug.test:52
SELECT mysql.schemata.name, mysql.tables.name, mysql.indexes.name,
       mysql.indexes.options
FROM mysql.tables, mysql.indexes, mysql.schemata
WHERE mysql.tables.name = 'users' AND
      mysql.schemata.name = 'test' AND
      mysql.indexes.table_id = mysql.tables.id AND
      mysql.schemata.id = mysql.tables.schema_id;
--#
-- source: t/dd_upgrade_error_debug.test:119
CREATE TABLE t2 (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) charset utf8mb4;
--#
-- source: t/dd_view_columns.test:14
CREATE TABLE t2 (f2 INT);
--#
-- source: t/dd_view_columns.test:15
CREATE TABLE t3 (f3 INT);
--#
-- source: t/dd_view_columns.test:30
CREATE VIEW v2 AS SELECT * FROM t2;
--#
-- source: t/dd_view_columns.test:36
CREATE VIEW v3 AS SELECT * FROM v2, t3;
--#
-- source: t/dd_view_columns.test:42
CREATE VIEW v4 AS SELECT sf1() AS sf;
--#
-- source: t/dd_view_columns.test:48
create view v5 as select * from v4;
--#
-- source: t/dd_view_columns.test:58
ALTER TABLE t1 ADD f2 INT;
--#
-- source: t/dd_view_columns.test:95
ALTER TABLE t1 DROP f1;
--#
-- source: t/dd_view_columns.test:106
ALTER TABLE t2 ADD f1 DATETIME;
--#
-- source: t/dd_view_columns.test:108
ALTER TABLE t2 DROP f1;
--#
-- source: t/dd_view_columns.test:120
ALTER TABLE t1 ADD f1 int;
--#
-- source: t/dd_view_columns.test:175
CREATE TABLE t2(f4 int);
--#
-- source: t/dd_view_columns.test:190
CREATE TABLE t2(f2 int);
--#
-- source: t/dd_view_columns.test:209
CREATE VIEW vw AS SELECT * FROM t5;
--#
-- source: t/dd_view_columns.test:230
DROP VIEW vw;
--#
-- source: t/dd_view_columns.test:318
SELECT table_schema, table_name, is_updatable FROM information_schema.views
  WHERE table_name='v2';
--#
-- source: t/dd_view_columns.test:322
CREATE VIEW vw AS SELECT * FROM v2;
--#
-- source: t/dd_view_columns.test:325
SELECT table_schema, table_name, is_updatable FROM information_schema.views
  WHERE table_name='v2' OR table_name='vw';
--#
-- source: t/dd_view_columns.test:346
ALTER TABLE t1 ADD f3 INT;
--#
-- source: t/dd_view_columns.test:469
DROP VIEW v1,v2,v3,v4,v5;
--#
-- source: t/dd_view_columns.test:486
CREATE TABLE t1 (f1 DATETIME default '2016-11-01');
--#
-- source: t/dd_view_columns.test:491
CREATE VIEW v2 AS SELECT f2() AS f2;
--#
-- source: t/dd_view_columns.test:492
CREATE VIEW v1 AS SELECT v2.f2 AS f2,
                         a3.x as f3 from v2,
                  (SELECT a.x FROM (SELECT f1() AS x)
                          as a HAVING a.x=1) as a3;
--#
-- source: t/dd_view_columns.test:496
CREATE VIEW z1 AS SELECT t1.f1 AS f1, v2.f2 AS f2 FROM t1, v2;
--#
-- source: t/dd_view_columns.test:519
DROP VIEW v1, v2, z1;
--#
-- source: t/dd_view_columns.test:533
CREATE TABLE t1 ENGINE=InnoDB SELECT 1 AS i;
--#
-- source: t/dd_view_columns.test:541
CREATE TABLE t1(f1 LONGTEXT);
--#
-- source: t/dd_view_columns.test:544
CREATE VIEW v1 AS SELECT f2 FROM t2;
--#
-- source: t/dd_view_columns.test:545
CREATE VIEW v2 AS SELECT func(f1), f2
                         FROM t1 AS stmt
                         JOIN v1 AS tab1;
--#
-- source: t/dd_view_columns.test:549
SELECT table_name, view_definition FROM information_schema.views
                                   WHERE table_name='v2';
--#
-- source: t/dd_view_columns.test:566
DROP VIEW v1, v2;
--#
-- source: t/debug_sync2.test:9
CREATE TABLE t1 (pk INT, PRIMARY KEY(pk));
--#
-- source: t/debug_sync2.test:21
REPLACE INTO t1 ( pk ) VALUES ( 1 );
--#
-- source: t/debug_sync2.test:33
INSERT INTO t1 VALUES (0);
--#
-- source: t/debug_sync2.test:34
INSERT INTO t2 VALUES (0);
--#
-- source: t/debug_sync_myisam.test:27
CREATE TABLE t1 (c1 INT) ENGINE=myisam;
--#
-- source: t/debug_sync_myisam.test:53
SELECT RELEASE_LOCK('mysqltest_lock');
--#
-- source: t/default.test:9
drop table if exists t1,t2,t3,t4,t5,t6;
--#
-- source: t/default.test:16
CREATE TABLE t1 (a varchar(30) binary NOT NULL DEFAULT ' ',
                 b varchar(1) binary NOT NULL DEFAULT ' ',
		 c varchar(4) binary NOT NULL DEFAULT '0000',
		 d tinyblob NULL,
		 e tinyblob NULL,
		 f tinyblob NULL,
		 g tinyblob NULL,
		 h tinyblob NULL,
		 i tinyblob NULL,
		 j tinyblob NULL,
		 k tinyblob NULL,
		 l tinyblob NULL,
		 m tinyblob NULL,
		 n tinyblob NULL,
		 o tinyblob NULL,
		 p tinyblob NULL,
                 q varchar(30) binary NOT NULL DEFAULT ' ',
                 r varchar(30) binary NOT NULL DEFAULT ' ',
		 s tinyblob NULL,
                 t varchar(4) binary NOT NULL DEFAULT ' ',
                 u varchar(1) binary NOT NULL DEFAULT ' ',
                 v varchar(30) binary NOT NULL DEFAULT ' ',
                 w varchar(30) binary NOT NULL DEFAULT ' ',
		 x tinyblob NULL,
                 y varchar(5) binary NOT NULL DEFAULT ' ',
                 z varchar(20) binary NOT NULL DEFAULT ' ',
                 a1 varchar(30) binary NOT NULL DEFAULT ' ',
		 b1 tinyblob NULL)
ENGINE=InnoDB DEFAULT CHARACTER SET = latin1 COLLATE latin1_bin;
--#
-- source: t/default.test:47
INSERT into t1 (b) values ('1');
--#
-- source: t/default.test:51
CREATE TABLE t2 (a varchar(30) binary NOT NULL DEFAULT ' ',
                 b varchar(1) binary NOT NULL DEFAULT ' ',
		 c varchar(4) binary NOT NULL DEFAULT '0000',
		 d tinyblob NULL,
		 e tinyblob NULL,
		 f tinyblob NULL,
		 g tinyblob NULL,
		 h tinyblob NULL,
		 i tinyblob NULL,
		 j tinyblob NULL,
		 k tinyblob NULL,
		 l tinyblob NULL,
		 m tinyblob NULL,
		 n tinyblob NULL,
		 o tinyblob NULL,
		 p tinyblob NULL,
                 q varchar(30) binary NOT NULL DEFAULT ' ',
                 r varchar(30) binary NOT NULL DEFAULT ' ',
		 s tinyblob NULL,
                 t varchar(4) binary NOT NULL DEFAULT ' ',
                 u varchar(1) binary NOT NULL DEFAULT ' ',
                 v varchar(30) binary NOT NULL DEFAULT ' ',
                 w varchar(30) binary NOT NULL DEFAULT ' ',
		 x tinyblob NULL,
                 y varchar(5) binary NOT NULL DEFAULT ' ',
                 z varchar(20) binary NOT NULL DEFAULT ' ',
                 a1 varchar(30) binary NOT NULL DEFAULT ' ',
		 b1 tinyblob NULL)
DEFAULT CHARACTER SET = latin1 COLLATE latin1_bin;
--#
-- source: t/default.test:82
INSERT into t2 (b) values ('1');
--#
-- source: t/default.test:110
create table bug20691 (i int, d datetime NOT NULL, dn datetime not null default '0000-00-00 00:00:00');
--#
-- source: t/default.test:112
insert into bug20691 (i) values (2);
--#
-- source: t/default.test:115
insert into bug20691 (i) values (4);
--#
-- source: t/default.test:122
select * from bug20691 order by i asc;
--#
-- source: t/default.test:123
drop table bug20691;
--#
-- source: t/default.test:126
create table bug20691 (
  a set('one', 'two', 'three') not null,
  b enum('small', 'medium', 'large', 'enormous', 'ellisonego') not null,
  c time not null,
  d date not null,
  e int not null,
  f long not null,
  g blob not null,
  h datetime not null,
  i decimal not null,
  x int);
--#
-- source: t/default.test:137
insert into bug20691 values (2, 3, 5, '0007-01-01', 11, 13, 17, '0019-01-01 00:00:00', 23, 1);
--#
-- source: t/default.test:138
insert into bug20691 (x) values (2);
--#
-- source: t/default.test:139
insert into bug20691 values (2, 3, 5, '0007-01-01', 11, 13, 17, '0019-01-01 00:00:00', 23, 3);
--#
-- source: t/default.test:141
select * from bug20691 order by x asc;
--#
-- source: t/default.test:144
create table t1 (id int not null);
--#
-- source: t/default.test:147
create view v1 (c) as select id from t1;
--#
-- source: t/default.test:157
create table t1 (a int unique);
--#
-- source: t/default.test:158
create table t2 (b int default 10);
--#
-- source: t/default.test:160
insert into t2 (b) values (1);
--#
-- source: t/default.test:162
insert into t1 (a) select b from t2 on duplicate key update a=default;
--#
-- source: t/default.test:199
CREATE TABLE t1 (f1 BINARY(6)  NOT NULL DEFAULT 0x414243FAFA00,
                 f2 VARCHAR(6) CHARACTER SET ujis DEFAULT 0xA4A2,
                 f3 BIT(4) DEFAULT b'1101');
--#
-- source: t/default.test:214
SELECT data_type,character_set_name,
       column_default
  FROM information_schema.columns
 WHERE table_name='t1'
   AND column_name='f1';
--#
-- source: t/default.test:242
SELECT data_type,
       character_set_name,
       column_default
  FROM information_schema.columns
 WHERE table_name='t1'
   AND column_name='f3';
--#
-- source: t/default.test:255
SELECT "--base--";
--#
-- source: t/default.test:256
SELECT HEX(f1),HEX(f2),HEX(f3) FROM t1;
--#
-- source: t/default.test:275
SELECT "--base,dump--";
--#
-- source: t/default_as_expr.test:4
CREATE TABLE t1 (i int, b JSON DEFAULT (JSON_OBJECT("key", i)));
--#
-- source: t/default_as_expr.test:5
INSERT INTO t1(i) VALUES (1);
--#
-- source: t/default_as_expr.test:6
INSERT INTO t1 SET i = 10;
--#
-- source: t/default_as_expr.test:8
INSERT INTO t1 SET i = 20, b = DEFAULT;
--#
-- source: t/default_as_expr.test:9
INSERT INTO t1(i, b) VALUES (3, JSON_OBJECT("key", 3));
--#
-- source: t/default_as_expr.test:10
INSERT INTO t1 SET i = 30, b = JSON_OBJECT("key", 30);
--#
-- source: t/default_as_expr.test:18
CREATE TABLE t1 (i int, b char(255) DEFAULT (sha2(i, 0)), INDEX (b(10)));
--#
-- source: t/default_as_expr.test:21
INSERT INTO t1(i, b) VALUES (3, "some string");
--#
-- source: t/default_as_expr.test:28
CREATE TABLE t1 (i int);
--#
-- source: t/default_as_expr.test:29
INSERT INTO t1(i) VALUES (1),(2);
--#
-- source: t/default_as_expr.test:30
ALTER TABLE t1 ADD COLUMN b JSON DEFAULT (JSON_OBJECT("key",i));
--#
-- source: t/default_as_expr.test:31
INSERT INTO t1(i) VALUES (3);
--#
-- source: t/default_as_expr.test:33
INSERT INTO t1(i, b) VALUES (5, JSON_OBJECT("key", 5));
--#
-- source: t/default_as_expr.test:42
ALTER TABLE t1 ADD COLUMN b JSON;
--#
-- source: t/default_as_expr.test:56
ALTER TABLE t1 ADD COLUMN b JSON DEFAULT (JSON_ARRAY());
--#
-- source: t/default_as_expr.test:57
INSERT INTO t1(i) VALUES (4);
--#
-- source: t/default_as_expr.test:59
INSERT INTO t1(i) VALUES (5);
--#
-- source: t/default_as_expr.test:61
INSERT INTO t1(i, new_b) VALUES (7, JSON_OBJECT("key", 7));
--#
-- source: t/default_as_expr.test:65
CREATE TABLE t1 (i int, b int DEFAULT (123 * 1));
--#
-- source: t/default_as_expr.test:80
INSERT INTO t1(i, b) VALUES (7, JSON_OBJECT("key", 7));
--#
-- source: t/default_as_expr.test:92
CREATE TABLE t1 (i JSON DEFAULT (JSON_ARRAY(b)), b int DEFAULT 123);
--#
-- source: t/default_as_expr.test:94
CREATE TABLE t1 (b int DEFAULT 123, i JSON DEFAULT (JSON_ARRAY(b)));
--#
-- source: t/default_as_expr.test:97
CREATE TABLE t1 (i JSON DEFAULT (JSON_ARRAY(b)), b int DEFAULT (123 * 1));
--#
-- source: t/default_as_expr.test:98
CREATE TABLE t1 (b int DEFAULT (123 * 1), i JSON DEFAULT (JSON_ARRAY(b)));
--#
-- source: t/default_as_expr.test:105
CREATE TABLE t1 (i int, b JSON);
--#
-- source: t/default_as_expr.test:112
INSERT INTO t1(i, b) VALUES (6, NULL);
--#
-- source: t/default_as_expr.test:120
CREATE TABLE t1 (id int(11) PRIMARY KEY auto_increment,
                 f1 JSON DEFAULT (JSON_OBJECT("key", id)));
--#
-- source: t/default_as_expr.test:127
CREATE TABLE t1 (a varchar(64), b varchar(1024) DEFAULT (load_file(a)));
--#
-- source: t/default_as_expr.test:132
CREATE TABLE t1 (f1 JSON DEFAULT (JSON_OBJECT("key", id)), id int(11));
--#
-- source: t/default_as_expr.test:133
INSERT INTO t1(id) VALUES(1), (2), (3);
--#
-- source: t/default_as_expr.test:140
CREATE TABLE t1 (id char(2) DEFAULT (uuid()));
--#
-- source: t/default_as_expr.test:159
CREATE TABLE t1 (id char(36) DEFAULT (uuid()));
--#
-- source: t/default_as_expr.test:161
CREATE TABLE t2 as SELECT * from t1;
--#
-- source: t/default_as_expr.test:163
CREATE TABLE t3 LIKE t1;
--#
-- source: t/default_as_expr.test:166
SELECT LENGTH(id) FROM t1;
--#
-- source: t/default_as_expr.test:187
CREATE TABLE t3 (a INT PRIMARY KEY,
d INT DEFAULT (-a + 1),
c INT DEFAULT (-d)
);
--#
-- source: t/default_as_expr.test:197
ALTER TABLE t3 DROP COLUMN d;
--#
-- source: t/default_as_expr.test:204
SELECT COLUMN_NAME, COLUMN_DEFAULT, DATA_TYPE, EXTRA, GENERATION_EXPRESSION
FROM information_schema.columns WHERE table_name= "t1";
--#
-- source: t/default_as_expr.test:215
CREATE TABLE test (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  data VARCHAR(64) DEFAULT NULL,
  something VARCHAR(64) NOT NULL DEFAULT (CONCAT ('[', data, ']')),
  PRIMARY KEY (id)
);
--#
-- source: t/default_as_expr.test:223
SELECT * FROM test;
--#
-- source: t/default_as_expr.test:226
DROP TABLE test;
--#
-- source: t/default_as_expr.test:232
CREATE TABLE t(i INT, b TINYBLOB  DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:238
SELECT i, length(b) FROM t;
--#
-- source: t/default_as_expr.test:241
CREATE TABLE t(i INT);
--#
-- source: t/default_as_expr.test:242
INSERT INTO t values(254), (255), (256);
--#
-- source: t/default_as_expr.test:244
ALTER TABLE t ADD COLUMN b TINYBLOB DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:246
DELETE FROM t where i = 256;
--#
-- source: t/default_as_expr.test:247
ALTER TABLE t ADD COLUMN b TINYBLOB;
--#
-- source: t/default_as_expr.test:257
INSERT INTO t(i) values(128);
--#
-- source: t/default_as_expr.test:267
CREATE TABLE t(i BIGINT, b MEDIUMBLOB  DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:276
CREATE TABLE t(i BIGINT);
--#
-- source: t/default_as_expr.test:277
INSERT INTO t values(16777214), (16777215), (16777216);
--#
-- source: t/default_as_expr.test:279
ALTER TABLE t ADD COLUMN b MEDIUMBLOB DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:281
DELETE FROM t where i = 16777216;
--#
-- source: t/default_as_expr.test:282
ALTER TABLE t ADD COLUMN b MEDIUMBLOB;
--#
-- source: t/default_as_expr.test:302
CREATE TABLE t(i INT, b BLOB DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:312
INSERT INTO t values(65534), (65535), (65536);
--#
-- source: t/default_as_expr.test:314
ALTER TABLE t ADD COLUMN b BLOB DEFAULT (repeat('b', i));
--#
-- source: t/default_as_expr.test:316
DELETE FROM t where i = 65536;
--#
-- source: t/default_as_expr.test:317
ALTER TABLE t ADD COLUMN b BLOB;
--#
-- source: t/default_as_expr.test:336
CREATE TABLE t(i BIGINT, b LONGBLOB  DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:374
CREATE TABLE t(i INT, b VARCHAR(20) DEFAULT (repeat('b', i)));
--#
-- source: t/default_as_expr.test:380
CREATE TABLE t1(a INT PRIMARY KEY, b GEOMETRY NOT NULL DEFAULT
                (ST_GEOMFROMTEXT('LINESTRING(0 0,9.299720368548e18 0,0 0,0 0)')));
--#
-- source: t/default_as_expr.test:384
INSERT INTO t1 VALUES(3, (ST_GEOMFROMTEXT('LINESTRING(0 0,9.2234818 0,0 0,0 0)')));
--#
-- source: t/default_as_expr.test:385
SELECT a, ST_AsText(b) FROM t1;
--#
-- source: t/default_as_expr.test:392
CREATE TABLE t1 (a INT, b TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 1,'2003-01-02'))
                 ON UPDATE NOW());
--#
-- source: t/default_as_expr.test:395
INSERT INTO t1(a) VALUES (5);
--#
-- source: t/default_as_expr.test:398
UPDATE t1 SET a = 10 WHERE a = 5;
--#
-- source: t/default_as_expr.test:403
CREATE TABLE t1 (a INT, b TIMESTAMP NOT NULL DEFAULT (TIMESTAMPADD(MINUTE, 1,'2003-01-02')));
--#
-- source: t/default_as_expr.test:405
insert into t1(a) values (1);
--#
-- source: t/default_as_expr.test:408
CREATE TABLE t1 (a INT, c TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 5,'2003-01-02')));
--#
-- source: t/default_as_expr.test:410
INSERT INTO t1(a) VALUES (5),(6);
--#
-- source: t/default_as_expr.test:411
ALTER TABLE t1 ADD COLUMN d TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 10,'2003-01-03')) ON UPDATE CURRENT_TIMESTAMP;
--#
-- source: t/default_as_expr.test:416
ALTER TABLE t1 DROP COLUMN d;
--#
-- source: t/default_as_expr.test:417
ALTER TABLE t1 ADD COLUMN d TIMESTAMP DEFAULT (TIMESTAMPADD(MINUTE, 15,'2003-01-04'));
--#
-- source: t/default_as_expr.test:424
CREATE TABLE t1 (i INT, b char(255) DEFAULT (sha2(i, 0)));
--#
-- source: t/default_as_expr.test:433
CREATE TABLE t1 (i INT, b char(255) DEFAULT (sha2(i, 0)), j INT GENERATED ALWAYS AS (i*2));
--#
-- source: t/default_as_expr.test:446
CREATE TABLE t(a int);
--#
-- source: t/default_as_expr.test:447
ALTER TABLE t ADD COLUMN b int DEFAULT(
date_sub(a, INTERVAL A MONTH));
--#
-- source: t/default_as_expr.test:450
ALTER TABLE t ADD COLUMN c int DEFAULT (SUM(a));
--#
-- source: t/default_as_expr.test:456
CREATE TABLE t1 (b double DEFAULT (rand()));
--#
-- source: t/default_as_expr.test:463
CREATE TABLE t1 (a varchar(30), b VARCHAR(100) DEFAULT (statement_digest(a)));
--#
-- source: t/default_as_expr.test:464
INSERT INTO t1 (a) VALUES ("SELECT 1;");
--#
-- source: t/default_as_expr.test:470
CREATE TABLE t1 (a varchar(30), b varchar(100) DEFAULT (statement_digest_text(a)));
--#
-- source: t/default_as_expr.test:471
INSERT INTO t1 (a) VALUES ("SELECT 2;");
--#
-- source: t/default_as_expr.test:477
CREATE TABLE t1 (a datetime DEFAULT (curdate()));
--#
-- source: t/default_as_expr.test:491
CREATE TABLE t1 (a datetime DEFAULT (current_date));
--#
-- source: t/default_as_expr.test:505
CREATE TABLE t1 (a datetime DEFAULT (current_time));
--#
-- source: t/default_as_expr.test:519
CREATE TABLE t1 (a datetime DEFAULT (current_timestamp));
--#
-- source: t/default_as_expr.test:526
CREATE TABLE t1 (a datetime DEFAULT (localtime()));
--#
-- source: t/default_as_expr.test:540
CREATE TABLE t1 (a datetime DEFAULT (curtime()));
--#
-- source: t/default_as_expr.test:547
CREATE TABLE t1 (a datetime, b varchar(20) DEFAULT (localtimestamp()));
--#
-- source: t/default_as_expr.test:548
INSERT INTO t1(a) VALUES (now());
--#
-- source: t/default_as_expr.test:561
CREATE TABLE t1 (a datetime, b varchar(20) DEFAULT (now()));
--#
-- source: t/default_as_expr.test:568
CREATE TABLE t1 (b varchar(100) DEFAULT (sysdate()));
--#
-- source: t/default_as_expr.test:575
CREATE TABLE t1 (a datetime, b INT DEFAULT (unix_timestamp()));
--#
-- source: t/default_as_expr.test:582
CREATE TABLE t1 (a datetime, b datetime DEFAULT (utc_date()));
--#
-- source: t/default_as_expr.test:589
CREATE TABLE t1 (a datetime, b datetime DEFAULT (utc_time()));
--#
-- source: t/default_as_expr.test:596
CREATE TABLE t1 (a datetime, b datetime DEFAULT (utc_timestamp()));
--#
-- source: t/default_as_expr.test:603
CREATE TABLE t1 (a int DEFAULT (connection_id()));
--#
-- source: t/default_as_expr.test:610
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (database()));
--#
-- source: t/default_as_expr.test:617
CREATE TABLE t1 (a varchar(288) DEFAULT (CURRENT_USER()));
--#
-- source: t/default_as_expr.test:624
CREATE TABLE t1 (a varchar(288) DEFAULT (SESSION_USER()));
--#
-- source: t/default_as_expr.test:631
CREATE TABLE t1 (a varchar(288) DEFAULT (USER()));
--#
-- source: t/default_as_expr.test:642
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (found_rows()));
--#
-- source: t/default_as_expr.test:646
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (is_free_lock(a)));
--#
-- source: t/default_as_expr.test:648
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (is_used_lock(a)));
--#
-- source: t/default_as_expr.test:650
CREATE TABLE t1 (a int DEFAULT (last_insert_id()));
--#
-- source: t/default_as_expr.test:652
CREATE TABLE t1 (a int DEFAULT (row_count()));
--#
-- source: t/default_as_expr.test:656
CREATE TABLE t1 (a varchar(1024), b varchar(1024) DEFAULT (version()));
--#
-- source: t/default_as_expr.test:659
CREATE TABLE t1 (id char(40) DEFAULT (uuid()) DEFAULT 4);
--#
-- source: t/default_as_expr.test:661
CREATE TABLE t1 (id char(40) DEFAULT 4 DEFAULT (uuid()));
--#
-- source: t/default_as_expr.test:663
CREATE TABLE t1 (id char(40) DEFAULT 4 DEFAULT (uuid()) DEFAULT 10);
--#
-- source: t/default_as_expr.test:664
CREATE TABLE t1 (id char(40) DEFAULT 4 DEFAULT 5);
--#
-- source: t/default_as_expr_debug.test:12
CREATE TABLE t1 (i int,a TIMESTAMP DEFAULT CURRENT_TIMESTAMP, b JSON DEFAULT (JSON_OBJECT("key", i)));
--#
-- source: t/default_as_expr_debug.test:13
SELECT CONCAT(t.name, ".", c.name) as col_name,
              c.default_option, c.default_value_utf8
FROM mysql.tables AS t JOIN mysql.columns as c ON t.id = c.table_id
WHERE t.name = 't1' ORDER BY c.id;
--#
-- source: t/default_as_expr_debug.test:85
CREATE TABLE t1 (f1 INT NOT NULL DEFAULT (32));
--#
-- source: t/delete.test:6
drop table if exists t1,t2,t3,t11,t12;
--#
-- source: t/delete.test:8
CREATE TABLE t1 (a tinyint(3), b tinyint(5));
--#
-- source: t/delete.test:10
INSERT LOW_PRIORITY INTO t1 VALUES (1,2);
--#
-- source: t/delete.test:11
INSERT INTO t1 VALUES (1,3);
--#
-- source: t/delete.test:12
DELETE from t1 where a=1 limit 1;
--#
-- source: t/delete.test:13
DELETE LOW_PRIORITY from t1 where a=1;
--#
-- source: t/delete.test:16
DELETE from t1;
--#
-- source: t/delete.test:18
INSERT INTO t1 VALUES (1,2);
--#
-- source: t/delete.test:32
create table t1 (
	a bigint not null,
	b bigint not null default 0,
	c bigint not null default 0,
	d bigint not null default 0,
	e bigint not null default 0,
	f bigint not null default 0,
	g bigint not null default 0,
	h bigint not null default 0,
	i bigint not null default 0,
	j bigint not null default 0,
	primary key (a,b,c,d,e,f,g,h,i,j));
--#
-- source: t/delete.test:44
insert into t1 (a) values (2),(4),(6),(8),(10),(12),(14),(16),(18),(20),(22),(24),(26),(23);
--#
-- source: t/delete.test:45
delete from t1 where a=26;
--#
-- source: t/delete.test:59
insert into t1 (a) values (2),(4),(6),(8),(10),(12),(14),(16),(18),(20),(22),(24),(26),(23),(27);
--#
-- source: t/delete.test:60
delete from t1 where a=27;
--#
-- source: t/delete.test:63
CREATE TABLE `t1` (
  `i` int(10) NOT NULL default '0',
  `i2` int(10) NOT NULL default '0',
  PRIMARY KEY  (`i`)
);
--#
-- source: t/delete.test:69
DELETE FROM t1 USING t1 WHERE post='1';
--#
-- source: t/delete.test:76
CREATE TABLE t1 (
  bool     char(0) default NULL,
  not_null varchar(20) binary NOT NULL default '',
  misc     integer not null,
  PRIMARY KEY  (not_null)
) ;
--#
-- source: t/delete.test:83
INSERT INTO t1 VALUES (NULL,'a',4), (NULL,'b',5), (NULL,'c',6), (NULL,'d',7);
--#
-- source: t/delete.test:85
select * from t1 where misc > 5 and bool is null;
--#
-- source: t/delete.test:86
delete   from t1 where misc > 5 and bool is null;
--#
-- source: t/delete.test:90
delete from t1 where 1 > 2;
--#
-- source: t/delete.test:92
delete from t1 where 3 > 2;
--#
-- source: t/delete.test:100
create table t1 (a int not null auto_increment primary key, b char(32));
--#
-- source: t/delete.test:101
insert into t1 (b) values ('apple'), ('apple');
--#
-- source: t/delete.test:103
delete t1 from t1, t1 as t2 where t1.b = t2.b and t1.a > t2.a;
--#
-- source: t/delete.test:110
create table t11 (a int NOT NULL, b int, primary key (a));
--#
-- source: t/delete.test:111
create table t12 (a int NOT NULL, b int, primary key (a));
--#
-- source: t/delete.test:112
create table t2 (a int NOT NULL, b int, primary key (a));
--#
-- source: t/delete.test:113
insert into t11 values (0, 10),(1, 11),(2, 12);
--#
-- source: t/delete.test:114
insert into t12 values (33, 10),(0, 11),(2, 12);
--#
-- source: t/delete.test:115
insert into t2 values (1, 21),(2, 12),(3, 23);
--#
-- source: t/delete.test:117
select * from t11;
--#
-- source: t/delete.test:118
select * from t12;
--#
-- source: t/delete.test:126
DELETE FROM t11 WHERE a = 2;
--#
-- source: t/delete.test:130
insert into t11 values (2, 12);
--#
-- source: t/delete.test:133
delete from t11 where t11.b <> (select b from t2 where t11.a < t2.a);
--#
-- source: t/delete.test:136
delete ignore from t11 where t11.b <> (select b from t2 where t11.a < t2.a);
--#
-- source: t/delete.test:139
drop table t11, t12, t2;
--#
-- source: t/delete.test:143
CREATE TABLE t (a INTEGER);
--#
-- source: t/delete.test:144
INSERT INTO t VALUES (1), (2), (3), (4), (5), (6), (7);
--#
-- source: t/delete.test:148
DELETE FROM t;
--#
-- source: t/delete.test:150
DELETE FROM t ORDER BY a;
--#
-- source: t/delete.test:152
DELETE FROM t WHERE a = 6;
--#
-- source: t/delete.test:154
DELETE FROM t ORDER BY a LIMIT 1;
--#
-- source: t/delete.test:169
SELECT * FROM t ORDER BY a;
--#
-- source: t/delete.test:176
CREATE TABLE t1(a INTEGER PRIMARY KEY);
--#
-- source: t/delete.test:177
INSERT INTO t1 VALUES(10),(20);
--#
-- source: t/delete.test:179
CREATE TABLE t2(b INTEGER);
--#
-- source: t/delete.test:180
INSERT INTO t2 VALUES(10),(20);
--#
-- source: t/delete.test:184
EXPLAIN DELETE t2 FROM t1 JOIN t2 WHERE t1.a = 10;
--#
-- source: t/delete.test:186
DELETE t2 FROM t1 JOIN t2 WHERE t1.a = 10;
--#
-- source: t/delete.test:196
create table t1 (a int, b int, unique key (a), key (b));
--#
-- source: t/delete.test:197
insert into t1 values (3, 3), (7, 7);
--#
-- source: t/delete.test:198
delete t1 from t1 where a = 3;
--#
-- source: t/delete.test:207
CREATE TABLE t1 ( a int PRIMARY KEY );
--#
-- source: t/delete.test:208
DELETE FROM t1 WHERE t1.a > 0 ORDER BY t1.a;
--#
-- source: t/delete.test:209
INSERT INTO t1 VALUES (0),(1),(2);
--#
-- source: t/delete.test:210
DELETE FROM t1 WHERE t1.a > 0 ORDER BY t1.a LIMIT 1;
--#
-- source: t/delete.test:220
delete `4.t1` from t1 as `4.t1` where `4.t1`.a = 5;
--#
-- source: t/delete.test:221
delete FROM `4.t1` USING t1 as `4.t1` where `4.t1`.a = 5;
--#
-- source: t/delete.test:228
create table t1(f1 int primary key);
--#
-- source: t/delete.test:229
insert into t1 values (4),(3),(1),(2);
--#
-- source: t/delete.test:230
delete from t1 where (@a:= f1) order by f1 limit 1;
--#
-- source: t/delete.test:235
CREATE TABLE t1 (
  `date` date ,
  `time` time ,
  `seq` int(10) unsigned NOT NULL auto_increment,
  PRIMARY KEY  (`seq`),
  KEY `seq` (`seq`),
  KEY `time` (`time`),
  KEY `date` (`date`)
);
--#
-- source: t/delete.test:244
DELETE FROM t1 ORDER BY date ASC, time ASC LIMIT 1;
--#
-- source: t/delete.test:253
CREATE TABLE t1 (a int not null,b int not null);
--#
-- source: t/delete.test:254
CREATE TABLE t2 (a int not null, b int not null, primary key (a,b));
--#
-- source: t/delete.test:255
CREATE TABLE t3 (a int not null, b int not null, primary key (a,b));
--#
-- source: t/delete.test:256
insert into t1 values (1,1),(2,1),(1,3);
--#
-- source: t/delete.test:257
insert into t2 values (1,1),(2,2),(3,3);
--#
-- source: t/delete.test:258
insert into t3 values (1,1),(2,1),(1,3);
--#
-- source: t/delete.test:259
select * from t1,t2,t3 where t1.a=t2.a AND t2.b=t3.a and t1.b=t3.b order by t1.a,t1.b;
--#
-- source: t/delete.test:263
explain select * from t1,t2,t3 where t1.a=t2.a AND t2.b=t3.a and t1.b=t3.b;
--#
-- source: t/delete.test:273
create table t1(a date not null);
--#
-- source: t/delete.test:274
insert ignore into t1 values (0);
--#
-- source: t/delete.test:275
select * from t1 where a is null;
--#
-- source: t/delete.test:276
delete from t1 where a is null;
--#
-- source: t/delete.test:286
DELETE FROM t1 ORDER BY x;
--#
-- source: t/delete.test:290
DELETE FROM t1 ORDER BY t2.x;
--#
-- source: t/delete.test:294
DELETE FROM t1 ORDER BY (SELECT x);
--#
-- source: t/delete.test:305
CREATE TABLE t2 (
  a INT
);
--#
-- source: t/delete.test:310
CREATE TABLE db1.t1 (
  a INT
);
--#
-- source: t/delete.test:313
INSERT INTO db1.t1 (a) SELECT * FROM t1;
--#
-- source: t/delete.test:316
CREATE TABLE db2.t1 (
  a INT
);
--#
-- source: t/delete.test:319
INSERT INTO db2.t1 (a) SELECT * FROM t2;
--#
-- source: t/delete.test:323
DELETE FROM alias USING t1, t2 alias WHERE t1.a = alias.a;
--#
-- source: t/delete.test:324
DELETE FROM t1, alias USING t1, t2 alias WHERE t1.a = alias.a;
--#
-- source: t/delete.test:326
DELETE FROM t1, t2 USING t1, t2 alias WHERE t1.a = alias.a;
--#
-- source: t/delete.test:329
DELETE FROM alias USING db1.t1, db2.t1 alias WHERE db1.t1.a = alias.a;
--#
-- source: t/delete.test:331
DELETE FROM db2.alias USING db1.t1, db2.t1 alias WHERE db1.t1.a = alias.a;
--#
-- source: t/delete.test:332
DELETE FROM t1 USING t1 WHERE a = 1;
--#
-- source: t/delete.test:351
DELETE FROM t1 ORDER BY (f1(10)) LIMIT 1;
--#
-- source: t/delete.test:391
CREATE TABLE db1.t1 (a INT, b INT);
--#
-- source: t/delete.test:392
INSERT INTO db1.t1 VALUES (1,1),(2,2),(3,3);
--#
-- source: t/delete.test:393
CREATE TABLE db1.t2 AS SELECT * FROM db1.t1;
--#
-- source: t/delete.test:394
CREATE TABLE db2.t1 AS SELECT * FROM db1.t2;
--#
-- source: t/delete.test:395
CREATE TABLE db2.t2 AS SELECT * FROM db2.t1;
--#
-- source: t/delete.test:396
CREATE TABLE t1 AS SELECT * FROM db2.t2;
--#
-- source: t/delete_myisam.test:9
CREATE TABLE t1 (a INT,    b INT,    c INT,
                 INDEX(a), INDEX(b), INDEX(c)) engine=myisam;
--#
-- source: t/delete_myisam.test:11
INSERT INTO t1 VALUES (1,2,3), (4,5,6), (7,8,9);
--#
-- source: t/delete_myisam.test:13
DELETE FROM t1 WHERE a = 10 OR b = 20 ORDER BY c LIMIT 1;
--#
-- source: t/delete_myisam.test:23
CREATE TABLE t1 (a INT) ENGINE=MyISAM;
--#
-- source: t/delete_myisam.test:26
CREATE TABLE t2 (b INT) ENGINE=MyISAM;
--#
-- source: t/delete_myisam.test:27
INSERT INTO t2 VALUES (8);
--#
-- source: t/delete_myisam.test:28
INSERT INTO t2 VALUES (24);
--#
-- source: t/delete_myisam.test:30
CREATE TABLE t3 (c INT) ENGINE=MyISAM;
--#
-- source: t/delete_myisam.test:31
INSERT INTO t3 VALUES (43);
--#
-- source: t/delete_myisam.test:32
INSERT INTO t3 VALUES (1);
--#
-- source: t/delete_myisam.test:39
DROP TABLE t1,t2,t3;
--#
-- source: t/deprecate_eof.test:21
INSERT INTO t2 VALUES (1), (2);
--#
-- source: t/deprecate_eof.test:35
CREATE PROCEDURE t1_sel()
BEGIN
SET @var1=20;
SELECT * FROM t1 ORDER BY 1;
END |
DELIMITER ;|

CALL t1_sel();

DELIMITER;
--#
-- source: t/deprecate_eof.test:45
CREATE PROCEDURE t1_inssel()
BEGIN
SET @a=1;
INSERT INTO t1 VALUES (3),(4);
SELECT * FROM t1 ORDER BY 1;
SELECT "session state sent as part of above SELECT" AS col_heading;
END |
DELIMITER ;|

CALL t1_inssel();

DELIMITER;
--#
-- source: t/deprecate_eof.test:57
CREATE PROCEDURE t1_selins()
BEGIN
SELECT * FROM t1 ORDER BY 1;
INSERT INTO t1 VALUES (5),(6);
SELECT "no session state exists" AS col_heading;
END |
DELIMITER ;|

CALL t1_selins();

DELIMITER;
--#
-- source: t/deprecate_eof.test:68
CREATE PROCEDURE t2t1_sel()
BEGIN
SET @a=20;
SELECT MIN(a) FROM t2;
SET @@session.sql_mode='traditional';
SELECT MAX(2) FROM t1;
END |
DELIMITER ;|

--echo session state sent for both SELECT statement
CALL t2t1_sel();

DELIMITER;
--#
-- source: t/deprecate_eof.test:81
CREATE PROCEDURE t1_call()
BEGIN
SET @a=20;
CALL t1_sel();
SELECT "session state sent for SELECT inside t1_sel()" AS col_heading;
END |
DELIMITER ;|

CALL t1_call();

DELIMITER;
--#
-- source: t/deprecate_eof.test:92
CREATE PROCEDURE t1_inout(
  IN v0 INT,
  OUT v_str_1 CHAR(32),
  OUT v_dbl_1 DOUBLE(4, 2),
  OUT v_dec_1 DECIMAL(6, 3),
  OUT v_int_1 INT,
  IN v1 INT,
  INOUT v_str_2 CHAR(64),
  INOUT v_dbl_2 DOUBLE(5, 3),
  INOUT v_dec_2 DECIMAL(7, 4),
  INOUT v_int_2 INT)
 BEGIN
  SET v0 = -1;
  SET v1 = -1;
  SET v_str_1 = 'test_1';
  SET v_dbl_1 = 12.34;
  SET v_dec_1 = 567.891;
  SET v_int_1 = 2345;
  SET v_str_2 = 'test_2';
  SET v_dbl_2 = 67.891;
  SET v_dec_2 = 234.6789;
  SET v_int_2 = 6789;
  SET @@session.time_zone='Europe/Moscow';
  SELECT * FROM t1;
  SET @@session.TIMESTAMP=200;
  SELECT * FROM t2;
 END |
DELIMITER ;|

CALL t1_inout(@a,@b,@c,@d,@e,@f,@g,@h,@i,@j);
SELECT @a,@b,@c,@d,@e,@f,@g,@h,@i,@j;

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/deprecate_eof.test:129
CREATE FUNCTION f1 () RETURNS int
BEGIN
SET NAMES 'big5';
RETURN (SELECT COUNT(*) FROM t1);
END |
DELIMITER ;|

SELECT f1();
CREATE VIEW v1 AS SELECT f1();
SELECT * FROM v1;

DELIMITER;
--#
-- source: t/deprecate_eof.test:141
CREATE PROCEDURE sp1(OUT x INT)
BEGIN
SELECT MIN(a) INTO x FROM t1;
END |
CREATE FUNCTION f2() RETURNS int
BEGIN
DECLARE a int;
SET @a=20;
CALL sp1(a);
RETURN a;
END |
DELIMITER ;|

SELECT f2();

DELIMITER;
--#
-- source: t/deprecate_eof.test:157
CREATE FUNCTION f3() RETURNS int
 BEGIN
   DECLARE a, b int;
   DROP TEMPORARY TABLE IF EXISTS t3;
   CREATE TEMPORARY TABLE t3 (id INT);
   INSERT INTO t3 VALUES (1), (2), (3);
   SET a:= (SELECT COUNT(*) FROM t3);
   SET b:= (SELECT COUNT(*) FROM t3 t3_alias);
   RETURN a + b;
 END |
DELIMITER ;|

SELECT f3();

DELIMITER;
--#
-- source: t/deprecate_eof.test:172
CREATE FUNCTION f4() RETURNS int
 BEGIN
   DECLARE x int;
   DECLARE c CURSOR FOR SELECT * FROM t1 limit 1;
   SET NAMES 'utf8mb3';
   SET @var1=20;
   OPEN c;
   FETCH c INTO x;
   CLOSE c;
   RETURN x;
 END |
DELIMITER ;|

SELECT f4();

--echo
--echo 
--echo

DELIMITER;
--#
-- source: t/deprecate_eof.test:192
CREATE PROCEDURE cursor1()
BEGIN
  DECLARE v1 int;
  DECLARE done INT DEFAULT FALSE;
  DECLARE cur1 CURSOR FOR SELECT * FROM t1;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
  SET @@session.transaction_isolation='READ-COMMITTED';
  OPEN cur1;
  read_loop: LOOP
    FETCH cur1 INTO v1;
    IF done THEN
      LEAVE read_loop;
    END IF;
  END LOOP;
  SELECT v1;
  CLOSE cur1;
END |
DELIMITER ;|

CALL cursor1();

DELIMITER;
--#
-- source: t/deprecate_eof.test:214
CREATE PROCEDURE cursor2()
BEGIN
  DECLARE x int;
  DECLARE y int;
  DECLARE c1 CURSOR FOR SELECT * FROM t1 limit 1;
  DECLARE c2 CURSOR FOR SELECT * FROM t2 limit 1;
  SET @@session.transaction_isolation='READ-COMMITTED';
  OPEN c1;
  OPEN c2;

  FETCH c1 INTO x;
  FETCH c2 INTO y;
  SELECT (x+y);
  SELECT "session state sent as part of above SELECT" AS col_heading;
  CLOSE c1;
  CLOSE c2;
END |
DELIMITER ;|

CALL cursor2();

DROP DATABASE wl7766;

--echo 
--echo 
--echo 
--echo 

SET @@session.session_track_state_change=ON;

CREATE DATABASE bug19550875;
USE bug19550875;

CREATE TABLE t1 (a int);
INSERT INTO t1 VALUES (1), (2);

DELIMITER;
--#
-- source: t/deprecate_eof.test:251
CREATE PROCEDURE t_cache()
BEGIN
  SET @A= 20;
  SELECT * FROM t1;
  SELECT * FROM t1;
  PREPARE x FROM 'SELECT 1';
  SELECT * FROM t1;
  SELECT * FROM t1;
END |
DELIMITER ;|

CALL t_cache();

DELIMITER;
--#
-- source: t/deprecate_eof.test:265
CREATE PROCEDURE sel_with_session()
BEGIN
SET @var1=20;
SELECT * FROM t1 ORDER BY 1;
END |

CREATE PROCEDURE sel_with_no_session()
BEGIN
SELECT * FROM t1 ORDER BY 1;
END |
DELIMITER ;|

--echo 
DROP DATABASE bug19550875;

--echo
--echo End of tests
--#
-- source: t/deprecate_user_defined_collations.test:7
create table t (t text collate utf8mb4_test_ci);
--#
-- source: t/deprecated_features.test:6
select @@table_type='MyISAM';
--#
-- source: t/deprecated_features.test:8
backup table t1 to 'data.txt';
--#
-- source: t/deprecated_features.test:10
restore table t1 from 'data.txt';
--#
-- source: t/deprecated_features.test:12
show plugin;
--#
-- source: t/deprecated_features.test:14
load table t1 from master;
--#
-- source: t/deprecated_features.test:18
SHOW INNODB STATUS;
--#
-- source: t/deprecated_features.test:20
create table t1 (t6 timestamp) type=myisam;
--#
-- source: t/deprecated_features.test:22
show table types;
--#
-- source: t/deprecated_features.test:24
show mutex status;
--#
-- source: t/deprecated_features.test:30
select 2 || 3;
--#
-- source: t/deprecated_features.test:31
select 2 or 3;
--#
-- source: t/deprecated_features.test:32
select concat(2,3);
--#
-- source: t/deprecated_features.test:43
create table t1 (v varchar(10) binary);
--#
-- source: t/deprecated_features.test:51
create table t1 (v varchar(10) binary character set latin1);
--#
-- source: t/deprecated_features.test:70
create table t1 (v varchar(10));
--#
-- source: t/deprecated_features.test:80
select collation(cast('a' as char(2))), collation(cast('a' as char(2) binary));
--#
-- source: t/deprecated_features.test:81
select collation(convert('a', char(2))), collation(convert('a', char(2) binary));
--#
-- source: t/deprecated_features.test:89
create table t1 (v binary(10));
--#
-- source: t/deprecated_features.test:95
create table t1 (v varchar(10)) character set binary;
--#
-- source: t/deprecated_features.test:118
select @@character_set_client;
--#
-- source: t/deprecated_features.test:149
insert into t1 values("xyz");
--#
-- source: t/deprecation_56.test:19
select @@global.profiling;
--#
-- source: t/deprecation_56.test:20
select @@local.profiling;
--#
-- source: t/deprecation_56.test:21
select @@global.profiling_history_size;
--#
-- source: t/deprecation_56.test:22
select @@local.profiling_history_size;
--#
-- source: t/deprecation_56.test:23
select @@global.have_profiling;
--#
-- source: t/deprecation_56.test:79
select count(*) from information_schema.tables where table_name like 'host' and table_schema like 'mysql' and table_type like 'BASE TABLE';
--#
-- source: t/deprecation_56.test:81
create table mysql.host(c1 int) engine MyISAM;
--#
-- source: t/deprecation_56.test:82
insert into mysql.host values(1);
--#
-- source: t/deprecation_56.test:88
drop table mysql.host;
--#
-- source: t/deprecation_56.test:89
create view mysql.host as select HOST from mysql.db;
--#
-- source: t/deprecation_56.test:91
select count(*) from mysql.host;
--#
-- source: t/deprecation_56.test:98
drop view mysql.host;
--#
-- source: t/deprecation_56.test:112
SELECT * FROM INFORMATION_SCHEMA.profiling;
--#
-- source: t/derived.test:13
select * from (select 2 from DUAL) AS b;
--#
-- source: t/derived.test:15
SELECT 1 as a FROM (SELECT 1 UNION SELECT a) AS b;
--#
-- source: t/derived.test:17
SELECT 1 as a FROM (SELECT a UNION SELECT 1) AS b;
--#
-- source: t/derived.test:19
select dt.a from (select 1 as a) as dt;
--#
-- source: t/derived.test:21
select test.dt.a from (select 1 as a) as dt;
--#
-- source: t/derived.test:23
CREATE TABLE t1 (a int not null, b char (10) not null);
--#
-- source: t/derived.test:24
insert into t1 values(1,'a'),(2,'b'),(3,'c'),(3,'c');
--#
-- source: t/derived.test:25
CREATE TABLE t2 (a int not null, b char (10) not null);
--#
-- source: t/derived.test:26
insert into t2 values (3,'c'),(4,'d'),(5,'f'),(6,'e');
--#
-- source: t/derived.test:27
select t1.a,t3.y from t1,(select a as y from t2  where b='c') as t3  where t1.a = t3.y;
--#
-- source: t/derived.test:28
select t1.a,t3.a from t1,(select * from t2  where b='c') as t3  where t1.a = t3.a;
--#
-- source: t/derived.test:29
CREATE TABLE t3 (a int not null, b char (10) not null);
--#
-- source: t/derived.test:30
insert into t3 values (3,'f'),(4,'y'),(5,'z'),(6,'c');
--#
-- source: t/derived.test:31
select t1.a,t4.y from t1,(select t2.a as y from t2,(select t3.b from t3 where t3.a>3) as t5  where t2.b=t5.b) as t4  where t1.a = t4.y;
--#
-- source: t/derived.test:33
SELECT a FROM (SELECT 1 FROM (SELECT 1) a HAVING a=1) b;
--#
-- source: t/derived.test:35
SELECT a,b as a FROM (SELECT '1' as a,'2' as b) b  HAVING a=1;
--#
-- source: t/derived.test:36
SELECT a,2 as a FROM (SELECT '1' as a) b HAVING a=2;
--#
-- source: t/derived.test:37
SELECT a,2 as a FROM (SELECT '1' as a) b HAVING a=1;
--#
-- source: t/derived.test:39
SELECT 1 FROM (SELECT 1) a WHERE a=2;
--#
-- source: t/derived.test:41
SELECT (SELECT 1) as a FROM (SELECT 1 FROM t1  HAVING a=1) as a;
--#
-- source: t/derived.test:43
select * from t1 as x1, (select * from t1) as x2;
--#
-- source: t/derived.test:44
explain select * from t1 as x1, (select * from t1) as x2;
--#
-- source: t/derived.test:45
drop table if exists  t2,t3;
--#
-- source: t/derived.test:46
select * from (select 1) as a;
--#
-- source: t/derived.test:47
select a from (select 1 as a) as b;
--#
-- source: t/derived.test:48
select 1 from (select 1) as a;
--#
-- source: t/derived.test:49
select * from (select * from t1 union select * from t1) a;
--#
-- source: t/derived.test:50
select * from (select * from t1 union all select * from t1) a;
--#
-- source: t/derived.test:51
select * from (select * from t1 union all select * from t1 limit 2) a;
--#
-- source: t/derived.test:52
select * from (select * from t1 intersect all select * from t1 order by a,b limit 2) a;
--#
-- source: t/derived.test:53
select * from (select * from t1 except all select * from t1 limit 2) a;
--#
-- source: t/derived.test:54
explain select * from (select * from t1 union select * from t1) a;
--#
-- source: t/derived.test:55
explain select * from (select * from t1 union all select * from t1) a;
--#
-- source: t/derived.test:56
CREATE TABLE t2 (a int not null);
--#
-- source: t/derived.test:57
insert into t2 values(1);
--#
-- source: t/derived.test:58
select * from (select * from t1 where t1.a=(select a from t2 where t2.a=t1.a)) a;
--#
-- source: t/derived.test:59
select * from (select * from t1 where t1.a=(select t2.a from t2 where t2.a=t1.a) union select t1.a, t1.b from t1) a;
--#
-- source: t/derived.test:60
explain select * from (select t1.*, t2.a as t2a from t1,t2 where t1.a=t2.a) t1;
--#
-- source: t/derived.test:62
create table t1(a int not null, t char(8), index(a));
--#
-- source: t/derived.test:71
SELECT * FROM (SELECT * FROM t1) as b ORDER BY a  ASC LIMIT 0,20;
--#
-- source: t/derived.test:72
explain select count(*) from t1 as tt1, (select * from t1) as tt2;
--#
-- source: t/derived.test:74
SELECT * FROM (SELECT (SELECT * FROM (SELECT 1 as a) as a )) as b;
--#
-- source: t/derived.test:75
select * from (select 1 as a) b  left join (select 2 as a) c using(a);
--#
-- source: t/derived.test:77
SELECT * FROM (SELECT 1 UNION SELECT a) b;
--#
-- source: t/derived.test:79
SELECT 1 as a FROM (SELECT a UNION SELECT 1) b;
--#
-- source: t/derived.test:81
SELECT 1 as a FROM (SELECT 1 UNION SELECT a) b;
--#
-- source: t/derived.test:83
select 1 from  (select 2) a order by 0;
--#
-- source: t/derived.test:89
create table t1 (id int);
--#
-- source: t/derived.test:90
insert into t1 values (1),(2),(3);
--#
-- source: t/derived.test:97
create table t1 (mat_id MEDIUMINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY, matintnum CHAR(6) NOT NULL, test MEDIUMINT UNSIGNED NULL) charset utf8mb4;
--#
-- source: t/derived.test:98
create table t2 (mat_id MEDIUMINT UNSIGNED NOT NULL, pla_id MEDIUMINT UNSIGNED NOT NULL);
--#
-- source: t/derived.test:99
insert into t1 values (NULL, 'a', 1), (NULL, 'b', 2), (NULL, 'c', 3), (NULL, 'd', 4), (NULL, 'e', 5), (NULL, 'f', 6), (NULL, 'g', 7), (NULL, 'h', 8), (NULL, 'i', 9);
--#
-- source: t/derived.test:100
insert into t2 values (1, 100), (1, 101), (1, 102), (2, 100), (2, 103), (2, 104), (3, 101), (3, 102), (3, 105);
--#
-- source: t/derived.test:105
SELECT STRAIGHT_JOIN d.pla_id, m2.mat_id FROM t1 m2 INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:107
SELECT STRAIGHT_JOIN d.pla_id, m2.test FROM t1 m2  INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:109
explain SELECT STRAIGHT_JOIN d.pla_id, m2.mat_id FROM t1 m2 INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:110
explain SELECT STRAIGHT_JOIN d.pla_id, m2.test FROM t1 m2  INNER JOIN (SELECT mp.pla_id, MIN(m1.matintnum) AS matintnum FROM t2 mp INNER JOIN t1 m1 ON mp.mat_id=m1.mat_id GROUP BY mp.pla_id) d ON d.matintnum=m2.matintnum;
--#
-- source: t/derived.test:116
SELECT a.x FROM (SELECT 1 AS x) AS a HAVING a.x = 1;
--#
-- source: t/derived.test:123
create table t1 select 1 as a;
--#
-- source: t/derived.test:127
select 2 as a from (select * from t1) b;
--#
-- source: t/derived.test:132
select mail_id,  if(folder.f_description!='', folder.f_description, folder.f_name) as folder_name,  date, address_id, phrase, address,  subject from folder, (select  mail.mail_id as mail_id,  date_format(mail.h_date, '%b %e, %Y %h:%i') as date,  mail.folder_id,  sender.address_id as address_id,  sender.phrase as phrase, sender.address as address,    mail.h_subject as subject from    mail left join mxa as mxa_sender on mail.mail_id=mxa_sender.mail_id and mxa_sender.type='from' left join address as sender on mxa_sender.address_id=sender.address_id  mxa as mxa_recipient,   address as recipient, where 1     and mail.mail_id=mxa_recipient.mail_id   and mxa_recipient.address_id=recipient.address_id   and mxa_recipient.type='to'  and  match(sender.phrase, sender.address, sender.comment) against ('jeremy' in boolean mode)   and  match(recipient.phrase, recipient.address, recipient.comment) against ('monty' in boolean mode) order by mail.h_date desc limit 0, 25 ) as query where query.folder_id=folder.folder_id;
--#
-- source: t/derived.test:144
delete from (select * from t1);
--#
-- source: t/derived.test:146
delete from (select * from t1) as t1, t1 as t2;
--#
-- source: t/derived.test:149
insert into  (select * from t1) values (5);
--#
-- source: t/derived.test:155
create table t1 (E1 INTEGER UNSIGNED NOT NULL, E2 INTEGER UNSIGNED NOT NULL, E3 INTEGER UNSIGNED NOT NULL, PRIMARY KEY(E1)
);
--#
-- source: t/derived.test:157
insert into t1 VALUES(1,1,1), (2,2,1);
--#
-- source: t/derived.test:158
select count(*) from t1 INNER JOIN (SELECT A.E1, A.E2, A.E3 FROM t1 AS A WHERE A.E3 = (SELECT MAX(B.E3) FROM t1 AS B WHERE A.E2 = B.E2)) AS themax ON t1.E1 = themax.E2 AND t1.E1 = t1.E2;
--#
-- source: t/derived.test:159
explain select count(*) from t1 INNER JOIN (SELECT a.E1, a.E2, a.E3 FROM t1 AS a WHERE a.E3 = (SELECT max(b.E3) FROM t1 AS b WHERE a.E2 = b.E2)) AS themax ON t1.E1 = themax.E2 AND t1.E1 = t1.E2;
--#
-- source: t/derived.test:163
insert into t1 values (1),(2);
--#
-- source: t/derived.test:165
select * from ( select * from t1 union select * from t1) a,(select * from t1 union select * from t1) b;
--#
-- source: t/derived.test:166
explain select * from ( select * from t1 union select * from t1) a,(select * from t1 union select * from t1) b;
--#
-- source: t/derived.test:172
CREATE TABLE `t1` (
  `N` int(11) unsigned NOT NULL default '0',
  `M` tinyint(1) default '0'
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:176
INSERT INTO `t1` (N, M) VALUES (1, 0),(1, 0),(1, 0),(2, 0),(2, 0),(3, 0);
--#
-- source: t/derived.test:177
UPDATE `t1` AS P1 INNER JOIN (SELECT N FROM `t1` GROUP BY N HAVING Count(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2;
--#
-- source: t/derived.test:180
UPDATE `t1` AS P1 INNER JOIN (SELECT N FROM `t1` GROUP BY N HAVING Count(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2, P2.N = 2;
--#
-- source: t/derived.test:182
UPDATE `t1` AS P1 INNER JOIN (SELECT aaaa FROM `t1` GROUP BY N HAVING Count(M) > 1) AS P2 ON P1.N = P2.N SET P1.M = 2;
--#
-- source: t/derived.test:195
CREATE TABLE t1 (
  OBJECTID int(11) NOT NULL default '0',
  SORTORDER int(11) NOT NULL auto_increment,
  KEY t1_SortIndex (SORTORDER),
  KEY t1_IdIndex (OBJECTID)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:201
CREATE TABLE t2 (
  ID int(11) default NULL,
  PARID int(11) default NULL,
  UNIQUE KEY t2_ID_IDX (ID),
  KEY t2_PARID_IDX (PARID)
) engine=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:207
INSERT INTO t2 VALUES (1000,0),(1001,0),(1002,0),(1003,0),(1008,1),(1009,1),(1010,1),(1011,1),(1016,2);
--#
-- source: t/derived.test:208
CREATE TABLE t3 (
  ID int(11) default NULL,
  DATA decimal(10,2) default NULL,
  UNIQUE KEY t3_ID_IDX (ID)
) engine=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/derived.test:213
INSERT INTO t3 VALUES (1000,0.00),(1001,0.25),(1002,0.50),(1003,0.75),(1008,1.00),(1009,1.25),(1010,1.50),(1011,1.75);
--#
-- source: t/derived.test:214
select 497, TMP.ID, NULL from (select 497 as ID, MAX(t3.DATA) as DATA      from t1 join t2 on (t1.ObjectID = t2.ID) join t3 on (t1.ObjectID = t3.ID) group by t2.ParID order by DATA DESC) as TMP;
--#
-- source: t/derived.test:220
CREATE TABLE t1 (name char(1) default NULL, val int(5) default NULL);
--#
-- source: t/derived.test:221
INSERT INTO t1 VALUES ('a',1),  ('a',2),  ('a',2),  ('a',2),  ('a',3),  ('a',6), ('a',7), ('a',11), ('a',11), ('a',12), ('a',13), ('a',13), ('a',20), ('b',2), ('b',3), ('b',4), ('b',5);
--#
-- source: t/derived.test:222
SELECT s.name, AVG(s.val) AS median FROM (SELECT x.name, x.val FROM t1 x, t1 y WHERE x.name=y.name GROUP BY x.name, x.val HAVING SUM(y.val <= x.val) >= COUNT(*)/2 AND SUM(y.val >= x.val) >= COUNT(*)/2) AS s GROUP BY s.name;
--#
-- source: t/derived.test:223
explain SELECT s.name, AVG(s.val) AS median FROM (SELECT x.name, x.val FROM t1 x, t1 y WHERE x.name=y.name GROUP BY x.name, x.val HAVING SUM(y.val <= x.val) >= COUNT(*)/2 AND SUM(y.val >= x.val) >= COUNT(*)/2) AS s GROUP BY s.name;
--#
-- source: t/derived.test:229
create table t2 (a int, b int, primary key (a));
--#
-- source: t/derived.test:230
insert into t2 values (1,7),(2,7);
--#
-- source: t/derived.test:231
explain select a from t2 where a>1;
--#
-- source: t/derived.test:232
explain select a from (select a from t2 where a>1) tt;
--#
-- source: t/derived.test:239
CREATE TABLE `t1` ( `itemid` int(11) NOT NULL default '0', `grpid` varchar(15) NOT NULL default '', `vendor` int(11) NOT NULL default '0', `date_` date NOT NULL default '0000-00-00', `price` decimal(12,2) NOT NULL default '0.00', PRIMARY KEY  (`itemid`,`grpid`,`vendor`,`date_`), KEY `itemid` (`itemid`,`vendor`), KEY `itemid_2` (`itemid`,`date_`));
--#
-- source: t/derived.test:240
insert into t1 values (128, 'rozn', 2, curdate(), 10),
  (128, 'rozn', 1, curdate(), 10);
--#
-- source: t/derived.test:242
SELECT MIN(price) min, MAX(price) max, AVG(price) avg FROM (SELECT SUBSTRING( MAX(concat(date_,";",price)), 12) price FROM t1 WHERE itemid=128 AND  grpid='rozn' GROUP BY itemid, grpid, vendor) lastprices;
--#
-- source: t/derived.test:248
create table t1 (a integer, b integer);
--#
-- source: t/derived.test:249
insert into t1 values (1,4), (2,2),(2,2), (4,1),(4,1),(4,1),(4,1);
--#
-- source: t/derived.test:250
select distinct sum(b) from t1 group by a;
--#
-- source: t/derived.test:251
select distinct sum(b) from (select a,b from t1) y group by a;
--#
-- source: t/derived.test:262
CREATE TABLE t1 (a char(10), b char(10));
--#
-- source: t/derived.test:263
INSERT INTO t1 VALUES ('root','localhost'), ('root','%');
--#
-- source: t/derived.test:265
SELECT * FROM (SELECT (SELECT a.a FROM t1 AS a WHERE a.a = b.a) FROM t1 AS b) AS c;
--#
-- source: t/derived.test:271
create table t2(a int);
--#
-- source: t/derived.test:272
create table t3(a int);
--#
-- source: t/derived.test:273
insert into t1 values(1),(1);
--#
-- source: t/derived.test:274
insert into t2 values(2),(2);
--#
-- source: t/derived.test:275
insert into t3 values(3),(3);
--#
-- source: t/derived.test:276
select * from t1 union distinct select * from t2 union all select * from t3;
--#
-- source: t/derived.test:277
select * from (select * from t1 union distinct select * from t2 union all select * from t3) X;
--#
-- source: t/derived.test:286
select * from (select * from t1,t2) foo;
--#
-- source: t/derived.test:292
create table t1 (ID int unsigned not null auto_increment,
                 DATA varchar(5) not null, primary key (ID));
--#
-- source: t/derived.test:294
create table t2 (ID int unsigned not null auto_increment,
                 DATA varchar(5) not null, FID int unsigned not null,
                 primary key (ID));
--#
-- source: t/derived.test:297
select A.* from (t1 inner join (select * from t2) as A on t1.ID = A.FID);
--#
-- source: t/derived.test:298
select t2.* from ((select * from t1) as A inner join t2 on A.ID = t2.FID);
--#
-- source: t/derived.test:299
select t2.* from (select * from t1) as A inner join t2 on A.ID = t2.FID;
--#
-- source: t/derived.test:315
SELECT 0 FROM
(SELECT 0) t01, (SELECT 0) t02, (SELECT 0) t03, (SELECT 0) t04, (SELECT 0) t05,
(SELECT 0) t06, (SELECT 0) t07, (SELECT 0) t08, (SELECT 0) t09, (SELECT 0) t10,
(SELECT 0) t11, (SELECT 0) t12, (SELECT 0) t13, (SELECT 0) t14, (SELECT 0) t15,
(SELECT 0) t16, (SELECT 0) t17, (SELECT 0) t18, (SELECT 0) t19, (SELECT 0) t20,
(SELECT 0) t21, (SELECT 0) t22, (SELECT 0) t23, (SELECT 0) t24, (SELECT 0) t25,
(SELECT 0) t26, (SELECT 0) t27, (SELECT 0) t28, (SELECT 0) t29, (SELECT 0) t30,
(SELECT 0) t31, (SELECT 0) t32, (SELECT 0) t33, (SELECT 0) t34, (SELECT 0) t35,
(SELECT 0) t36, (SELECT 0) t37, (SELECT 0) t38, (SELECT 0) t39, (SELECT 0) t40,
(SELECT 0) t41, (SELECT 0) t42, (SELECT 0) t43, (SELECT 0) t44, (SELECT 0) t45,
(SELECT 0) t46, (SELECT 0) t47, (SELECT 0) t48, (SELECT 0) t49, (SELECT 0) t50,
(SELECT 0) t51, (SELECT 0) t52, (SELECT 0) t53, (SELECT 0) t54, (SELECT 0) t55,
(SELECT 0) t56, (SELECT 0) t57, (SELECT 0) t58, (SELECT 0) t59, (SELECT 0) t60,
(SELECT 0) t61;
--#
-- source: t/derived.test:335
CREATE TABLE t1 (i INT, j BIGINT);
--#
-- source: t/derived.test:336
INSERT INTO t1 VALUES (1, 2), (2, 2), (3, 2);
--#
-- source: t/derived.test:337
SELECT * FROM (SELECT MIN(i) FROM t1
WHERE j = SUBSTRING('12', (SELECT * FROM (SELECT MIN(j) FROM t1) t2))) t3;
--#
-- source: t/derived.test:346
CREATE TABLE C (
  `col_int_key` int(11) DEFAULT NULL,
  `col_varchar_key` varchar(1) DEFAULT NULL,
  `col_varchar_nokey` varchar(1) DEFAULT NULL,
  KEY `col_varchar_key` (`col_varchar_key`,`col_int_key`)
);
--#
-- source: t/derived.test:353
INSERT INTO C VALUES (2,'w','w');
--#
-- source: t/derived.test:354
INSERT INTO C VALUES (2,'d','d');
--#
-- source: t/derived.test:356
SELECT SUM(DISTINCT table2.col_int_key) field1,
       table1.col_varchar_key field2
FROM
  (SELECT * FROM C  ) table1
  JOIN (SELECT * FROM C  ) table2
  ON table2 .`col_varchar_key` = table1 .`col_varchar_nokey`
GROUP  BY field2
ORDER  BY field1;
--#
-- source: t/derived.test:365
DROP TABLE C;
--#
-- source: t/derived.test:371
CREATE TABLE C (
  col_int int DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL
);
--#
-- source: t/derived.test:376
INSERT INTO `C` VALUES (0,NULL);
--#
-- source: t/derived.test:377
INSERT INTO `C` VALUES (5,'y');
--#
-- source: t/derived.test:379
SELECT table1.col_varchar
FROM
 ( SELECT * FROM C  ) table1
 JOIN ( SELECT * FROM C  ) table2  ON table2.col_varchar = table1.col_varchar
WHERE
  table2.col_varchar < table2.col_varchar
  AND table1.col_varchar != 'k'
LIMIT  1;
--#
-- source: t/derived.test:393
CREATE TABLE C (
  col_varchar_10_key varchar(10) DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  pk int NOT NULL AUTO_INCREMENT,
  col_date_key date DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `col_varchar_10_key` (`col_varchar_10_key`),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_date_key` (`col_date_key`)
);
--#
-- source: t/derived.test:404
INSERT INTO C VALUES ('ok',3,1,'2003-04-02');
--#
-- source: t/derived.test:420
DROP VIEW viewC;
--#
-- source: t/derived.test:427
CREATE TABLE `cc` (
  `i1` varchar(1) DEFAULT NULL,
  `i2` varchar(1) DEFAULT NULL
) charset utf8mb4;
--#
-- source: t/derived.test:432
INSERT INTO `cc` VALUES ('m','m');
--#
-- source: t/derived.test:433
INSERT INTO `cc` VALUES ('c','c');
--#
-- source: t/derived.test:435
CREATE TABLE `C` (
  `o1` varchar(1) DEFAULT NULL
) charset utf8mb4;
--#
-- source: t/derived.test:439
INSERT INTO `C` VALUES ('m');
--#
-- source: t/derived.test:441
SELECT table1 . o1
FROM C table1
  JOIN ( C table2
    JOIN ( SELECT * FROM cc ) table3
    ON table3 .`i1`  = table2 .o1
  ) ON table3 .`i2`  = table2 .o1
;
--#
-- source: t/derived.test:453
EXPLAIN SELECT table1 . o1
FROM C table1
  JOIN ( C table2
    JOIN ( SELECT * FROM cc ) table3
    ON table3 .`i1`  = table2 .o1
  ) ON table3 .`i2`  = table2 .o1
;
--#
-- source: t/derived.test:474
DROP TABLE cc;
--#
-- source: t/derived.test:482
CREATE TABLE `t1` (
  `pk` int(11) NOT NULL,
  `col_int_key` int(11) DEFAULT NULL,
  `col_datetime_key` datetime DEFAULT NULL
) ENGINE=MyISAM;
--#
-- source: t/derived.test:487
INSERT INTO t1 VALUES (2, 9, NULL), (3, 3, '1900-01-01 00:00:00'),
(8, 8, '1900-01-01 00:00:00'), (15, 0, '2007-12-15 12:39:34');
--#
-- source: t/derived.test:491
SELECT * FROM (
  SELECT DISTINCT tableb.col_datetime_key
  FROM t1 tablea LEFT JOIN t1 tableb ON tablea.pk < tableb.col_int_key
) AS from_subquery;
--#
-- source: t/derived.test:496
EXPLAIN SELECT * FROM (
  SELECT DISTINCT tableb.col_datetime_key
  FROM t1 tablea LEFT JOIN t1 tableb ON tablea.pk < tableb.col_int_key
) AS from_subquery;
--#
-- source: t/derived.test:501
EXPLAIN SELECT * FROM (
  SELECT DISTINCT tablea.col_datetime_key
  FROM t1 tablea LEFT JOIN t1 tableb ON tablea.pk < tableb.col_int_key
) AS from_subquery;
--#
-- source: t/derived.test:514
CREATE TABLE t2 (b INT, KEY (b));
--#
-- source: t/derived.test:515
INSERT INTO t1 VALUES (1),(1);
--#
-- source: t/derived.test:516
INSERT INTO t2 VALUES (1),(1);
--#
-- source: t/derived.test:524
EXPLAIN SELECT 1 FROM t1 JOIN v1 ON 1 > (SELECT 1 FROM v2);
--#
-- source: t/derived.test:534
CREATE TABLE t1(f1 int, f11 int);
--#
-- source: t/derived.test:535
CREATE TABLE t2(f2 int, f22 int);
--#
-- source: t/derived.test:536
INSERT INTO t1 VALUES(1,1),(2,2),(3,3),(5,5),(9,9),(7,7);
--#
-- source: t/derived.test:537
INSERT INTO t2 VALUES(1,1),(3,3),(2,2),(4,4),(8,8),(6,6);
--#
-- source: t/derived.test:541
EXPLAIN SELECT * FROM (SELECT * FROM t1) tt;
--#
-- source: t/derived.test:542
SELECT * FROM (SELECT * FROM t1) tt;
--#
-- source: t/derived.test:544
EXPLAIN SELECT * FROM (SELECT * FROM t1 JOIN t2 ON f1=f2) tt;
--#
-- source: t/derived.test:546
SELECT * FROM (SELECT * FROM t1 JOIN t2 ON f1=f2) tt;
--#
-- source: t/derived.test:549
EXPLAIN
  SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt WHERE f11=2;
--#
-- source: t/derived.test:554
SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt WHERE f11=2;
--#
-- source: t/derived.test:559
EXPLAIN
  SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt JOIN
  (SELECT * FROM t1 WHERE f1 IN (1,2)) aa ON tt.f1=aa.f1;
--#
-- source: t/derived.test:562
SELECT * FROM (SELECT * FROM t1 WHERE f1 IN (2,3)) tt JOIN
  (SELECT * FROM t1 WHERE f1 IN (1,2)) aa ON tt.f1=aa.f1;
--#
-- source: t/derived.test:567
CREATE VIEW v2 AS SELECT * FROM t1 JOIN t2 ON f1=f2;
--#
-- source: t/derived.test:568
CREATE VIEW v3 AS SELECT * FROM t1 WHERE f1 IN (2,3);
--#
-- source: t/derived.test:569
CREATE VIEW v4 AS SELECT * FROM t2 WHERE f2 IN (2,3);
--#
-- source: t/derived.test:571
EXPLAIN SELECT * FROM v1;
--#
-- source: t/derived.test:575
EXPLAIN SELECT * FROM v2;
--#
-- source: t/derived.test:579
EXPLAIN SELECT * FROM v3 WHERE f11 IN (1,3);
--#
-- source: t/derived.test:580
SELECT * FROM v3 WHERE f11 IN (1,3);
--#
-- source: t/derived.test:582
EXPLAIN
  SELECT * FROM v3 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:585
SELECT * FROM v3 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:588
EXPLAIN SELECT * FROM v4 WHERE f2 IN (1,3);
--#
-- source: t/derived.test:592
SELECT * FROM v4 WHERE f2 IN (1,3);
--#
-- source: t/derived.test:601
EXPLAIN SELECT * FROM (SELECT * FROM t1 GROUP BY f1) tt;
--#
-- source: t/derived.test:602
SELECT * FROM (SELECT * FROM t1 HAVING f1=f1) tt;
--#
-- source: t/derived.test:605
EXPLAIN
  SELECT * FROM t1 JOIN (SELECT * FROM t2 GROUP BY f2) tt ON f1=f2;
--#
-- source: t/derived.test:611
SELECT * FROM t1 JOIN (SELECT * FROM t2 GROUP BY f2) tt ON f1=f2;
--#
-- source: t/derived.test:616
DROP VIEW v1,v2,v3;
--#
-- source: t/derived.test:617
CREATE VIEW v1 AS SELECT * FROM t1 GROUP BY f1;
--#
-- source: t/derived.test:618
CREATE VIEW v2 AS SELECT * FROM t2 GROUP BY f2;
--#
-- source: t/derived.test:619
CREATE VIEW v3 AS SELECT t1.f1,t1.f11 FROM t1 JOIN t1 AS t11 HAVING t1.f1<100;
--#
-- source: t/derived.test:634
EXPLAIN SELECT * FROM t1 JOIN v2 ON f1=f2;
--#
-- source: t/derived.test:639
SELECT * FROM t1 JOIN v2 ON f1=f2;
--#
-- source: t/derived.test:643
EXPLAIN
  SELECT * FROM t1,v3 AS v31,v3 WHERE t1.f1=v31.f1 and t1.f1=v3.f1;
--#
-- source: t/derived.test:647
SELECT * FROM t1,v3 AS v31,v3 WHERE t1.f1=v31.f1 and t1.f1=v3.f1;
--#
-- source: t/derived.test:651
EXPLAIN SELECT * FROM v1 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:653
SELECT * FROM v1 JOIN v4 ON f1=f2;
--#
-- source: t/derived.test:656
EXPLAIN SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:659
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:663
EXPLAIN  SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:666
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) zz;
--#
-- source: t/derived.test:670
EXPLAIN SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:673
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:677
EXPLAIN  SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:680
SELECT * FROM (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) zz;
--#
-- source: t/derived.test:684
EXPLAIN  SELECT * FROM
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) x
JOIN
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:691
SELECT * FROM
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) x
JOIN
 (SELECT * FROM (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:701
EXPLAIN  SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:709
SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 ) tt WHERE f1 > 2 ) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:719
EXPLAIN  SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:727
SELECT * FROM
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) x
JOIN
 (SELECT * FROM
  (SELECT * FROM t1 WHERE f1 < 7 GROUP BY f1) tt WHERE f1 > 2 GROUP BY f1) z
 ON x.f1 = z.f1;
--#
-- source: t/derived.test:736
EXPLAIN
SELECT * FROM (SELECT * FROM v4 GROUP BY 1) tt;
--#
-- source: t/derived.test:739
SELECT * FROM (SELECT * FROM v4 GROUP BY 1) tt;
--#
-- source: t/derived.test:746
EXPLAIN
SELECT * FROM ( SELECT * FROM v1 WHERE f1 < 7) tt;
--#
-- source: t/derived.test:748
SELECT * FROM ( SELECT * FROM v1 WHERE f1 < 7) tt;
--#
-- source: t/derived.test:751
CREATE VIEW v6 AS SELECT * FROM v4 WHERE f2 < 7;
--#
-- source: t/derived.test:752
EXPLAIN SELECT * FROM (SELECT * FROM v6) tt;
--#
-- source: t/derived.test:753
SELECT * FROM (SELECT * FROM v6) tt;
--#
-- source: t/derived.test:756
CREATE VIEW v7 AS SELECT * FROM v1;
--#
-- source: t/derived.test:757
EXPLAIN SELECT * FROM (SELECT * FROM v7 GROUP BY 1) tt;
--#
-- source: t/derived.test:759
SELECT * FROM (SELECT * FROM v7 GROUP BY 1) tt;
--#
-- source: t/derived.test:762
EXPLAIN SELECT * FROM v6 JOIN v7 ON f2=f1;
--#
-- source: t/derived.test:764
SELECT * FROM v6 JOIN v7 ON f2=f1;
--#
-- source: t/derived.test:767
CREATE TABLE t3(f3 INT, f33 INT);
--#
-- source: t/derived.test:768
INSERT INTO t1 VALUES(6,6),(8,8);
--#
-- source: t/derived.test:769
INSERT INTO t3 VALUES(1,1),(2,2),(3,3),(5,5);
--#
-- source: t/derived.test:778
DROP VIEW v1,v2,v3,v4,v6,v7;
--#
-- source: t/derived.test:787
CREATE TABLE t1 (
  col_int_key INT,
  col_time_key time,
  col_varchar_key VARCHAR(1),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) ENGINE=INNODB;
--#
-- source: t/derived.test:794
SELECT alias1.col_time_key AS field1
FROM ( ( SELECT SQ1_alias1.* FROM t1 AS SQ1_alias1 ) AS alias1
  INNER JOIN t1 AS alias2
  ON (alias2.col_int_key = alias1.col_int_key)
  )
WHERE alias1.col_int_key = 207
ORDER BY alias1.col_varchar_key, field1;
--#
-- source: t/derived.test:806
CREATE TABLE t1 (
  f1 int(11) DEFAULT NULL
);
--#
-- source: t/derived.test:810
SELECT 1
FROM (
  SELECT 1, 2 FROM DUAL
  WHERE EXISTS  (
    SELECT f1
    FROM  t1
    )) AS tt
;
--#
-- source: t/derived.test:825
CREATE TABLE t1 (
  pk INT NOT NULL AUTO_INCREMENT,
  col_int_key INT,
  col_time_key time,
  col_varchar_key VARCHAR(1),
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) ENGINE=InnoDB;
--#
-- source: t/derived.test:834
SELECT tt.col_time_key
FROM ( ( SELECT * FROM t1 ) AS tt
  INNER JOIN t1
  ON (t1.col_int_key = tt.col_int_key)
  )
WHERE tt.col_int_key = 207
ORDER BY tt.col_varchar_key, tt.pk ASC, 1;
--#
-- source: t/derived.test:847
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key,col_int_key)
);
--#
-- source: t/derived.test:855
INSERT INTO t1 VALUES (10,8,'v'), (29,4,'c');
--#
-- source: t/derived.test:857
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:864
INSERT INTO t2 VALUES (16,1,'c'), (20,4,'d');
--#
-- source: t/derived.test:866
CREATE TABLE t3 (
  `field1` varchar(1) DEFAULT NULL,
  `field2` int(11) DEFAULT NULL
);
--#
-- source: t/derived.test:871
INSERT INTO t3 VALUES ('m',6),('c',4);
--#
-- source: t/derived.test:873
SELECT *
FROM t3
WHERE (field1, field2) IN (
  SELECT t1.col_varchar_key AS field1,
         t1.col_int_key AS field2
  FROM ( t1 INNER JOIN (
      SELECT t2.*
      FROM t2
      WHERE t2.col_int_nokey < t2.pk ) AS alias2
    ON (alias2.col_varchar_key = t1.col_varchar_key ) )
  GROUP BY field1, field2
  ORDER BY t1.col_int_key, t1 .pk DESC )
;
--#
-- source: t/derived.test:894
CREATE TABLE t1 (a INTEGER);
--#
-- source: t/derived.test:895
INSERT INTO t1 VALUES (NULL),(NULL);
--#
-- source: t/derived.test:897
SELECT * FROM t1
WHERE (a, a) NOT IN
  (SELECT * FROM (SELECT 8, 4 UNION SELECT 2, 3) tt) ;
--#
-- source: t/derived.test:906
CREATE TABLE t1 (pk int);
--#
-- source: t/derived.test:909
CREATE TABLE t2 (col_varchar_nokey varchar(1));
--#
-- source: t/derived.test:910
INSERT INTO t2 VALUES ('m'), ('f');
--#
-- source: t/derived.test:912
EXPLAIN SELECT pk
FROM t1
WHERE (2) IN
  ( SELECT *
     FROM (SELECT COUNT(col_varchar_nokey) FROM t2) d
  )
;
--#
-- source: t/derived.test:925
CREATE TABLE t1 (f1 VARCHAR(1), key(f1));
--#
-- source: t/derived.test:927
CREATE VIEW v1 AS SELECT f1 FROM t1 ORDER BY 1 LIMIT 0;
--#
-- source: t/derived.test:937
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey int(11) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:945
INSERT INTO t1 VALUES (10,1,'v'), (24,18,'h');
--#
-- source: t/derived.test:947
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_date_key date NOT NULL,
  col_date_nokey date NOT NULL,
  col_time_nokey time NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_date_key (col_date_key),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:959
INSERT INTO t2 VALUES (1,'1900-01-01','1900-01-01','00:00:00','k','k');
--#
-- source: t/derived.test:961
SELECT OUTR.col_date_key
FROM t2 AS OUTR2
  LEFT JOIN t2 AS OUTR ON OUTR2.pk < OUTR.pk
WHERE ( OUTR.col_varchar_nokey , OUTR.col_varchar_key )
  IN (
    SELECT DISTINCT col_varchar_key , col_varchar_key
    FROM t1
    WHERE col_int_nokey XOR OUTR.col_time_nokey
  )
  XOR OUTR.col_date_nokey IS NULL
;
--#
-- source: t/derived.test:980
insert into t1 values('1'),('2'),('3'),('4'),('5'),('6'),('7'),('8'),('9'),('0');
--#
-- source: t/derived.test:991
select count(*) from t1 join (
  select t1.f1 from t1 join t1 as t2 join t1 as t3) tt on t1.f1 = tt.f1;
--#
-- source: t/derived.test:1019
SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func1(f1);
--#
-- source: t/derived.test:1020
EXPLAIN SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func1(f1);
--#
-- source: t/derived.test:1021
SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func2(f1);
--#
-- source: t/derived.test:1022
EXPLAIN SELECT * FROM (SELECT * FROM t1) tt WHERE f1 = func2(f1);
--#
-- source: t/derived.test:1032
CREATE TABLE t1 ( fk INT) ENGINE=INNODB;
--#
-- source: t/derived.test:1033
CREATE TABLE t2 (
f1 INT,  f2 INT,  f3 INT,  f4 INT,  f5 INT,  f6 INT,
f7 INT,  f8 INT,  f9 INT,  f10 INT, f11 INT, f12 INT,
f13 INT, f14 INT, f15 INT, f16 INT, f17 INT, f18 INT,
f19 INT, f20 INT, f21 INT, f22 INT, f23 INT, f24 INT,
f25 INT, f26 INT, f27 INT, f28 INT, f29 INT, f30 INT,
f31 INT, f32 TEXT, fk INT) ENGINE=INNODB;
--#
-- source: t/derived.test:1042
SELECT alias2.fk AS field1 FROM t1 AS alias1 JOIN
  (SELECT * FROM t2 ) AS alias2 ON alias1.fk = alias2.fk;
--#
-- source: t/derived.test:1044
EXPLAIN
SELECT alias2.fk AS field1 FROM t1 AS alias1 JOIN
  (SELECT * FROM t2 ) AS alias2 ON alias1.fk = alias2.fk;
--#
-- source: t/derived.test:1054
CREATE TABLE t1 (f1 int) ENGINE=myisam;
--#
-- source: t/derived.test:1055
CREATE TABLE t2 (f1 text) ENGINE=innodb;
--#
-- source: t/derived.test:1056
SELECT 1 FROM (
  ( SELECT * FROM ( SELECT * FROM t2 ) AS alias1 ) AS alias1,
  ( SELECT * FROM t1 ) AS alias2 );
--#
-- source: t/derived.test:1068
CREATE TABLE t1 ( pk integer auto_increment,
col_blob_key blob, primary key (pk)) ENGINE=innodb;
--#
-- source: t/derived.test:1071
CREATE TABLE t2 (col_tinytext tinytext null,
pk integer auto_increment, col_text text,
col_blob blob, primary key (pk)) ENGINE=innodb;
--#
-- source: t/derived.test:1075
SELECT alias1.col_text AS field1 ,
       alias1.col_tinytext AS field2
FROM t2 AS alias1
  LEFT OUTER JOIN ( SELECT * FROM t1 ) AS alias2 ON alias1.pk = alias2.pk
WHERE alias2.pk >=1  AND alias2.pk < 3
ORDER BY field1,field2 ASC;
--#
-- source: t/derived.test:1092
CREATE TABLE t1 (pk INTEGER PRIMARY KEY, vc VARCHAR(20)) charset utf8mb4;
--#
-- source: t/derived.test:1094
INSERT INTO t1 VALUES(7, 'seven'), (13, 'thirteen');
--#
-- source: t/derived.test:1096
CREATE TABLE t2 (pk INTEGER PRIMARY KEY, vc1 VARCHAR(20), vc2 VARCHAR(20)) charset utf8mb4;
--#
-- source: t/derived.test:1098
INSERT INTO t2 VALUES(7, 'seven', 's'), (14, 'fourteen', 'f');
--#
-- source: t/derived.test:1100
CREATE TABLE t3 (pk INTEGER PRIMARY KEY, vc VARCHAR(20)) charset utf8mb4;
--#
-- source: t/derived.test:1102
INSERT INTO t3 VALUES(5, 'f'), (6, 's'), (7, 's');
--#
-- source: t/derived.test:1105
SELECT derived.vc
FROM (SELECT * FROM t1) AS derived
WHERE derived.vc IN (
  SELECT t2.vc1
  FROM t2 JOIN t3 ON t2.vc2=t3.vc);
--#
-- source: t/derived.test:1126
CREATE TABLE t1 (
  `col_int_key` int(11) NOT NULL,
  `col_varchar_nokey` varchar(1) NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/derived.test:1131
INSERT INTO t1 VALUES (8,'m'), (4,'b'), (4,'x'), (7,'g'), (4,'p');
--#
-- source: t/derived.test:1135
SELECT col_int_key
FROM t1
WHERE ( NOT EXISTS (
  SELECT col_varchar_nokey
  FROM t1
  WHERE ( 7 ) IN (
      SELECT v1.col_int_key
      FROM ( v1 JOIN ( SELECT * FROM t1 ) AS d1
        ON ( d1.col_varchar_nokey = v1.col_varchar_nokey ) )
    )
) )
;
--#
-- source: t/derived.test:1156
CREATE TABLE t1 (pk int(11)) ENGINE=InnoDB;
--#
-- source: t/derived.test:1159
CREATE TABLE t2 (pk int(11)) ENGINE=InnoDB;
--#
-- source: t/derived.test:1162
CREATE VIEW v1 AS SELECT DISTINCT pk FROM t1;
--#
-- source: t/derived.test:1164
SELECT pk
FROM t2
WHERE pk IN ( SELECT * FROM v1 ) ;
--#
-- source: t/derived.test:1176
CREATE TABLE t1 (
  col_varchar varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL,
  stub1 varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL,
  stub2 varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL,
  stub3 varchar(1024) CHARACTER SET utf8mb3 DEFAULT NULL
);
--#
-- source: t/derived.test:1183
INSERT INTO t1 VALUES
  ('d','d','l','ther'),
  (NULL,'s','NJBIQ','trzetuchv'),
  (-715390976,'coul','MYWFB','cfhtrzetu'),
  (1696792576,'f','i\'s','c'),
  (1,'i','ltpemcfhtr','gsltpemcf'),
  (-663027712,'mgsltpemcf','sa','amgsltpem'),
  (-1686700032,'JPRVK','i','vamgsltpe'),
  (NULL,'STUNB','UNVJV','u'),
  (5,'oka','qyihvamgsl','AXSMD'),
  (NULL,'tqwmqyihva','h','yntqwmqyi'),
  (3,'EGMJN','e','e');
--#
-- source: t/derived.test:1196
CREATE TABLE t2 (
  col_varchar varchar(10) DEFAULT NULL,
  col_int INT DEFAULT NULL
) charset utf8mb4;
--#
-- source: t/derived.test:1201
INSERT INTO t2 VALUES ('d',9);
--#
-- source: t/derived.test:1208
SELECT t2.col_int
FROM t2
    RIGHT JOIN ( SELECT * FROM t1 ) AS dt
  ON t2.col_varchar = dt.col_varchar
WHERE t2.col_int IS NOT NULL ;
--#
-- source: t/derived.test:1215
EXPLAIN
SELECT t2.col_int
FROM t2
    RIGHT JOIN ( SELECT * FROM t1 ) AS dt
  ON t2.col_varchar = dt.col_varchar
WHERE t2.col_int IS NOT NULL ;
--#
-- source: t/derived.test:1232
CREATE TABLE t1 (
  col_int_key INT DEFAULT NULL,
  col_time_nokey TIME DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  col_varchar_nokey VARCHAR(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) charset latin1;
--#
-- source: t/derived.test:1241
INSERT INTO t1 VALUES
 (8,'22:55:23','x','x'),
 (7,'10:19:31','d','d'),
 (1,'14:40:36','r','r'),
 (7,'04:37:47','f','f'),
 (9,'19:34:06','y','y'),
 (NULL,'20:35:33','u','u'),
 (1,NULL,'m','m'),
 (9,'14:43:37',NULL,NULL),
 (2,'02:23:09','o','o'),
 (9,'01:22:45','w','w'),
 (2,'00:00:00','m','m'),
 (4,'00:13:25','q','q'),
 (0,'03:47:16',NULL,NULL),
 (4,'01:41:48','d','d'),
 (8,'00:00:00','g','g'),
 (NULL,'22:32:04','x','x'),
 (NULL,'16:44:14','f','f'),
 (0,'17:38:37','p','p'),
 (NULL,'08:46:48','j','j'),
 (8,'14:11:27','c','c');
--#
-- source: t/derived.test:1263
CREATE TABLE t2 (
  col_int_key INT DEFAULT NULL,
  col_time_nokey TIME DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  col_varchar_nokey VARCHAR(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) charset latin1;
--#
-- source: t/derived.test:1272
INSERT INTO t2 VALUES
 (4,'22:34:09','v','v'),
 (62,'14:26:02','v','v'),
 (7,'14:03:03','c','c'),
 (1,'01:46:09',NULL,NULL),
 (0,'16:21:18','x','x'),
 (7,'18:56:33','i','i'),
 (7,NULL,'e','e'),
 (1,'09:29:08','p','p'),
 (7,'19:11:10','s','s'),
 (1,'11:57:26','j','j'),
 (5,'00:39:46','z','z'),
 (2,'03:28:15','c','c'),
 (0,'06:44:18','a','a'),
 (1,'14:36:39','q','q'),
 (8,'18:42:45','y','y'),
 (1,'02:57:29',NULL,NULL),
 (1,'16:46:13','r','r'),
 (9,'19:39:02','v','v'),
 (1,NULL,NULL,NULL),
 (5,'20:58:33','r','r');
--#
-- source: t/derived.test:1294
CREATE TABLE t3 (
  col_int_key INT DEFAULT NULL,
  col_time_nokey TIME DEFAULT NULL,
  col_varchar_key VARCHAR(1) DEFAULT NULL,
  col_varchar_nokey VARCHAR(1) DEFAULT NULL,
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) charset latin1;
--#
-- source: t/derived.test:1303
INSERT INTO t3 VALUES (8,'04:07:22','g','g');
--#
-- source: t/derived.test:1309
SELECT col_time_nokey AS x
FROM (SELECT * FROM t2) AS outr
WHERE col_varchar_nokey IN (
  SELECT innr.col_varchar_key
  FROM (SELECT * FROM t3) AS innr2
    LEFT JOIN (SELECT * FROM t1) AS innr
    ON innr2.col_varchar_key >= innr.col_varchar_key
  WHERE outr.col_varchar_nokey = 'e'
  )
  AND outr.col_varchar_key <> 'r'
;
--#
-- source: t/derived.test:1330
create table t1 (
field00 int, field01 int, field02 int, field03 int,
field04 int, field05 int, field06 int, field07 int,
field10 int, field11 int, field12 int, field13 int,
field14 int, field15 int, field16 int, field17 int,
field20 int, field21 int, field22 int, field23 int,
field24 int, field25 int, field26 int, field27 int,
field30 int, field31 int, field32 int, field33 int,
field34 int, field35 int, field36 int, field37 int,
field40 int, field41 int, field42 int, field43 int,
field44 int, field45 int, field46 int, field47 int,
field50 int, field51 int, field52 int, field53 int,
field54 int, field55 int, field56 int, field57 int,
field60 int, field61 int, field62 int, field63 int,
field64 int, field65 int, field66 int, field67 int,
field70 int, field71 int, field72 int, field73 int,
field74 int, field75 int, field76 int, field77 int,
field100 int
);
--#
-- source: t/derived.test:1350
insert into t1(field100) values (1),(2),(3),(4),(5),(6),(7),(8),(9),(0);
--#
-- source: t/derived.test:1351
insert into t1 select * from t1;
--#
-- source: t/derived.test:1358
select tt.field100 from t1 join (select * from t1) tt where t1.field100=tt.field100
limit 1;
--#
-- source: t/derived.test:1361
explain
select tt.field100 from t1 join (select * from t1) tt where t1.field100=tt.field100
limit 1;
--#
-- source: t/derived.test:1373
CREATE TABLE t1 (
  col_varchar_key varchar(1),
  col_varchar_nokey varchar(1),
  KEY col_varchar_key (col_varchar_key)
) charset utf8mb4 ENGINE=MyISAM;
--#
-- source: t/derived.test:1379
INSERT INTO t1 VALUES ('r','r');
--#
-- source: t/derived.test:1381
CREATE TABLE t2 (
  col_varchar_key varchar(1),
  col_varchar_nokey varchar(1),
  KEY col_varchar_key (col_varchar_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1387
INSERT INTO t2 VALUES
 (NULL,NULL),
 ('r','r');
--#
-- source: t/derived.test:1391
CREATE TABLE t3 (
  col_int_key int,
  col_varchar_key varchar(1),
  col_varchar_nokey varchar(1),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1399
INSERT INTO t3 VALUES
 (9,'f','f'),
 (4,'y','y'),
 (3,'u','u'),
 (2,'m','m'),
 (NULL,NULL,NULL),
 (2,'o','o'),
 (NULL,'r','r'),
 (6,'m','m'),
 (7,'q','q'),
 (6,'c','c');
--#
-- source: t/derived.test:1415
SELECT grandparent.col_varchar_nokey AS g1
FROM (SELECT * FROM t3) AS grandparent
WHERE grandparent.col_varchar_nokey IN
 (SELECT parent.col_varchar_key AS p1
  FROM (SELECT * FROM t2) AS parent
  WHERE grandparent.col_varchar_key IN (
    SELECT child1.col_varchar_key AS c1
    FROM (SELECT * FROM t1) AS child1
      LEFT JOIN (SELECT * FROM t2) AS child2
      ON child1.col_varchar_nokey <> child2.col_varchar_key
    )
    AND grandparent.col_int_key IS UNKNOWN
  )
ORDER BY grandparent.col_varchar_nokey;
--#
-- source: t/derived.test:1441
CREATE TABLE t1 ( pk INT, col_blob BLOB ) ENGINE = MyISAM;
--#
-- source: t/derived.test:1442
CREATE TABLE t2 ( pk INT, col_blob BLOB ) ENGINE = InnoDB;
--#
-- source: t/derived.test:1446
SELECT pk FROM ( SELECT col_blob, pk FROM t2 ) AS A NATURAL JOIN t1;
--#
-- source: t/derived.test:1450
EXPLAIN SELECT pk FROM ( SELECT col_blob, pk FROM t2 ) AS a NATURAL JOIN t1;
--#
-- source: t/derived.test:1458
CREATE TABLE t1 (a INT, b BLOB) ENGINE=InnoDB;
--#
-- source: t/derived.test:1459
CREATE TABLE t2 (c INT);
--#
-- source: t/derived.test:1460
CREATE TABLE t3 (d INT);
--#
-- source: t/derived.test:1476
CREATE TABLE t1 (
 a INTEGER NOT NULL,
 b VARCHAR(1000) NOT NULL,
 c TEXT NOT NULL
)ENGINE=InnoDB;
--#
-- source: t/derived.test:1482
INSERT INTO t1 VALUES (1, 'xxx', 'abc');
--#
-- source: t/derived.test:1483
INSERT INTO t1 VALUES (2, 'yyy', 'abc');
--#
-- source: t/derived.test:1484
INSERT INTO t1 SELECT a, b, c FROM t1 WHERE b='yyy';
--#
-- source: t/derived.test:1488
CREATE TABLE t2 (
 a INTEGER NOT NULL
)ENGINE=InnoDB;
--#
-- source: t/derived.test:1499
EXPLAIN SELECT a1.a, a1.b, a1.c FROM (SELECT a, b, c FROM t1 ) a1
JOIN t2 ON a1.a=t2.a WHERE a1.b='xxx';
--#
-- source: t/derived.test:1502
SELECT a1.a, a1.b, a1.c FROM (SELECT a, b, c FROM t1 ) a1
JOIN t2 ON a1.a=t2.a WHERE a1.b='xxx';
--#
-- source: t/derived.test:1515
CREATE TABLE t1(a INTEGER, b INTEGER);
--#
-- source: t/derived.test:1516
CREATE TABLE t2(a INTEGER, b INTEGER);
--#
-- source: t/derived.test:1518
INSERT INTO t1 VALUES(1, 10), (2, 20);
--#
-- source: t/derived.test:1519
INSERT INTO t2 VALUES(1, 100), (2, 200);
--#
-- source: t/derived.test:1526
SELECT *
FROM t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1532
SELECT *
FROM t1, (SELECT * FROM t2) AS dt WHERE t1.a=dt.a;
--#
-- source: t/derived.test:1538
SELECT *
FROM (t1 JOIN t2 ON t1.a=t2.a) JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1544
SELECT *
FROM t1 JOIN (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1550
SELECT *
FROM (t1 JOIN t2 USING (a))
     JOIN
     (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt
     ON t1.a=dt.a;
--#
-- source: t/derived.test:1559
SELECT *
FROM (t1 JOIN t2 USING (a))
     JOIN
     (SELECT t1.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt1
     ON t1.a=dt1.a AND t2.b=dt1.b
     JOIN
     (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)) AS dt2
     ON dt1.a=dt2.a;
--#
-- source: t/derived.test:1571
SELECT *
FROM t1 JOIN (SELECT t2.a, t2.b FROM t1 JOIN t2 USING (a)
              WHERE t1.b > 15) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1580
SELECT *
FROM t1 JOIN (SELECT * FROM t2
              WHERE a IN (SELECT a FROM t1)) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1589
SELECT *
FROM t1 JOIN (SELECT * FROM t2 UNION SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1595
SELECT *
FROM t1 JOIN (SELECT * FROM t2 UNION ALL SELECT * FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1602
SELECT *
FROM t1 JOIN (SELECT DISTINCT a, b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1608
SELECT *
FROM t1 JOIN (SELECT SUM(a) AS a, SUM(b) AS b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1614
SELECT *
FROM t1 JOIN (SELECT a, SUM(b) AS b FROM t2 GROUP BY a) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1620
SELECT *
FROM t1 JOIN (SELECT 1 AS a FROM t2 HAVING COUNT(*) > 1) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1626
SELECT *
FROM t1 JOIN (SELECT * FROM t2 LIMIT 1) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1632
SELECT *
FROM t1 JOIN (SELECT * FROM t2 LIMIT 2 OFFSET 1) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1638
SELECT *
FROM t1 JOIN (SELECT 1 AS a) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1644
SELECT *
FROM t1 JOIN (SELECT a, b, @c:= a+b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1654
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt;
--#
-- source: t/derived.test:1660
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt;
--#
-- source: t/derived.test:1666
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt
WHERE dt.a > 0;
--#
-- source: t/derived.test:1673
SELECT *
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt
WHERE dt.a > 0;
--#
-- source: t/derived.test:1682
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1688
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1696
SELECT dt.a, COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt
GROUP BY dt.a;
--#
-- source: t/derived.test:1703
SELECT dt.a, COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt
GROUP BY dt.a;
--#
-- source: t/derived.test:1710
SELECT COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt;
--#
-- source: t/derived.test:1716
SELECT COUNT(*)
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt;
--#
-- source: t/derived.test:1722
SELECT DISTINCT *
FROM (SELECT * FROM t2 ORDER BY t2.a) AS dt;
--#
-- source: t/derived.test:1728
SELECT DISTINCT *
FROM (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt;
--#
-- source: t/derived.test:1736
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a) AS dt ON t1.a=dt.a
ORDER BY t1.b;
--#
-- source: t/derived.test:1743
SELECT *
FROM t1 JOIN (SELECT * FROM t2 ORDER BY t2.a DESC) AS dt ON t1.a=dt.a
ORDER BY t1.b;
--#
-- source: t/derived.test:1752
SELECT *
FROM t1 JOIN (SELECT a, (SELECT COUNT(*) FROM t1) AS b FROM t2) AS dt
     ON t1.a=dt.a;
--#
-- source: t/derived.test:1761
SELECT *
FROM t1 JOIN (SELECT a, (SELECT b) AS b FROM t2) AS dt ON t1.a=dt.a;
--#
-- source: t/derived.test:1789
INSERT INTO (SELECT * FROM t1) AS dt VALUES(9, 99);
--#
-- source: t/derived.test:1792
INSERT INTO (SELECT * FROM t1) AS dt SELECT 9, 99;
--#
-- source: t/derived.test:1798
UPDATE t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a SET dt.b=dt.b+1;
--#
-- source: t/derived.test:1801
DELETE FROM (SELECT * FROM t1) AS dt WHERE a=1;
--#
-- source: t/derived.test:1804
DELETE dt FROM t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a WHERE t1.a=1;
--#
-- source: t/derived.test:1808
UPDATE t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a SET t1.b=t1.b+1;
--#
-- source: t/derived.test:1810
DELETE t1 FROM t1 JOIN (SELECT * FROM t2) AS dt ON t1.a=dt.a WHERE t1.a=1;
--#
-- source: t/derived.test:1820
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_key int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1828
INSERT INTO t1 VALUES
(1,4,'j'), (2,6,'v'), (3,3,'c'), (4,5,'m'), (5,3,'d'), (6,246,'d'), (7,2,'y'), (8,9,'t'),
(9,3,'d'), (10,8,'s'), (11,1,'r'), (12,8,'m'), (13,8,'b'), (14,5,'x'), (15,7,'g'), (16,5,'p'),
(17,1,'q'), (18,6,'w'), (19,2,'d'), (20,9,'e');
--#
-- source: t/derived.test:1833
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_int_key int NOT NULL,
  col_date_key date NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1844
INSERT INTO t2 VALUES (1,1,7,'1900-01-01','k');
--#
-- source: t/derived.test:1846
CREATE TABLE t3 (
  pk int NOT NULL ,
  col_date_nokey date NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4;
--#
-- source: t/derived.test:1853
INSERT INTO t3 VALUES (10,'1900-01-01','b');
--#
-- source: t/derived.test:1856
SELECT outr.col_date_key AS x
FROM (SELECT * FROM t1) AS outr2 LEFT JOIN (SELECT * FROM t2) AS outr
     ON outr2.col_varchar_key = outr.col_varchar_nokey
WHERE (outr.col_int_key, outr.col_int_key) IN
       (SELECT innr.pk AS x, innr.pk AS y
        FROM (SELECT * FROM t3) AS innr
        WHERE innr.col_date_nokey IS NOT NULL XOR
              innr.col_varchar_nokey > 'p'
        ORDER BY innr.col_date_nokey) XOR
      (outr.col_int_nokey < 2 OR
       NOT outr.col_int_key IS NULL)
ORDER BY outr.col_int_key,
         outr.pk;
--#
-- source: t/derived.test:1877
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/derived.test:1885
INSERT INTO t1 VALUES
 (10,1,'v'), (11,7,'s'), (12,4,'l'), (13,7,'y'), (14,0,'c'), (15,2,'i');
--#
-- source: t/derived.test:1888
CREATE TABLE t2 (
  pk int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/derived.test:1896
INSERT INTO t2 VALUES (1,'k','k');
--#
-- source: t/derived.test:1898
CREATE TABLE t3 (
  pk int NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4 ENGINE=InnoDB;
--#
-- source: t/derived.test:1904
INSERT INTO t3 VALUES
 (1,'j'), (2,'v'), (3,'c'), (4,'m'), (5,'d');
--#
-- source: t/derived.test:1934
CREATE TABLE t1 (
  col_time_nokey time NOT NULL
);
--#
-- source: t/derived.test:1938
INSERT INTO t1 VALUES ('00:00:00');
--#
-- source: t/derived.test:1940
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_int_key int NOT NULL,
  col_date_nokey date NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key(col_int_key),
  KEY col_varchar_key(col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1952
INSERT INTO t2 VALUES
(1,4,0,'0001-01-01','j','j'), (2,6,8,'2004-09-18','v','v'),
(3,3,1,'2009-12-01','c','c'), (4,5,8,'2004-12-17','m','m'),
(5,3,9,'2000-03-14','d','d'), (6,246,24,'2000-10-08','d','d'),
(7,2,6,'2006-05-25','y','y'), (8,9,1,'2008-01-23','t','t'),
(9,3,6,'2007-06-18','d','d'), (10,8,2,'2002-10-13','s','s'),
(11,1,4,'1900-01-01','r','r'), (12,8,8,'0001-01-01','m','m'),
(13,8,4,'2006-03-09','b','b'), (14,5,4,'2001-06-05','x','x'),
(15,7,7,'2006-05-28','g','g'), (16,5,4,'2001-04-19','p','p'),
(17,1,1,'1900-01-01','q','q'), (18,6,9,'2004-08-20','w','w'),
(19,2,4,'2004-10-10','d','d'), (20,9,8,'2000-04-02','e','e');
--#
-- source: t/derived.test:1964
CREATE TABLE t3 (
  pk int NOT NULL,
  col_int_key int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1972
INSERT INTO t3 VALUES
(10,1,'v'), (11,7,'s'), (12,4,'l'), (13,7,'y'), (14,0,'c'),
(15,2,'i'), (16,9,'h'), (17,4,'q'), (18,0,'a'), (19,9,'v'),
(20,1,'u'), (21,3,'s'), (22,8,'y'), (23,8,'z'), (24,18,'h'),
(25,84,'p'), (26,6,'e'), (27,3,'i'), (28,6,'y'), (29,6,'w');
--#
-- source: t/derived.test:1978
CREATE TABLE t4 (
  pk int NOT NULL,
  col_int_nokey int NOT NULL,
  col_int_key int NOT NULL,
  col_varchar_nokey varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:1987
INSERT INTO t4 VALUES (10,8,7,'b');
--#
-- source: t/derived.test:1990
SELECT outr.pk AS x
FROM (SELECT * FROM t1) AS outr2
     LEFT JOIN (SELECT * FROM t2) AS outr
     ON outr2.col_time_nokey >= outr.col_date_nokey
WHERE (outr.col_int_nokey, outr.col_int_key) IN
       (SELECT innr.col_int_key AS x,
               innr.col_int_nokey AS y
        FROM (SELECT * FROM t3) AS innr2
             LEFT JOIN (SELECT * FROM t4) AS innr
             ON innr2.col_varchar_key <> innr.col_varchar_nokey
        WHERE innr.col_int_key <> innr.pk OR innr.pk = 9
       ) AND
       outr.pk < 7 XOR outr.col_varchar_nokey <> 'i'
ORDER BY outr.col_varchar_key, outr.pk;
--#
-- source: t/derived.test:2012
CREATE TABLE t1 (
  pk int NOT NULL
);
--#
-- source: t/derived.test:2016
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_key int DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_varchar_key (col_varchar_key, col_int_key)
);
--#
-- source: t/derived.test:2025
CREATE TABLE t3 (
  pk int NOT NULL AUTO_INCREMENT,
  col_int_nokey int DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2063
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY
);
--#
-- source: t/derived.test:2069
CREATE TABLE t2 (
  pk INTEGER PRIMARY KEY
);
--#
-- source: t/derived.test:2073
INSERT INTO t2 VALUES (0),(1),(2);
--#
-- source: t/derived.test:2076
SELECT SHA2(pk,256) IN (SELECT * FROM (SELECT '' FROM t2) a) FROM t1;
--#
-- source: t/derived.test:2087
CREATE TABLE t1 (
  pk int NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:2093
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_key int NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) engine=innodb;
--#
-- source: t/derived.test:2100
CREATE TABLE t3 (
  pk int NOT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:2105
CREATE TABLE t4 (
  pk int NOT NULL ,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:2139
CREATE TABLE t1 (
  pk int NOT NULL ,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2146
CREATE TABLE t2 (
  pk int NOT NULL,
  col_int_nokey int DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2181
CREATE TABLE t1 (
  pk int NOT NULL,
  col_int_nokey int DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  col_date_key date DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_varchar_key (col_varchar_key, col_int_key)
) charset utf8mb4;
--#
-- source: t/derived.test:2193
CREATE TABLE t2 (
  pk int NOT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4;
--#
-- source: t/derived.test:2199
CREATE TABLE t3 (
  pk int NOT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk)
) charset utf8mb4;
--#
-- source: t/derived.test:2207
SELECT STRAIGHT_JOIN alias1.col_date_key AS field1
FROM t1 AS alias1
     INNER JOIN
     ((SELECT  sq1_alias1.col_varchar_key
       FROM t1 AS sq1_alias1 RIGHT OUTER JOIN t2 AS sq1_alias2
            ON sq1_alias2.pk = sq1_alias1.col_int_key
       WHERE ('n', 'l') IN
          (SELECT
                  c_sq1_alias1.col_varchar_nokey AS c_sq1_field1,
                  c_sq1_alias1.col_varchar_key AS c_sq1_field2
           FROM t3 AS c_sq1_alias1
                INNER JOIN
                 (t1 AS c_sq1_alias2
                  INNER JOIN t1 AS c_sq1_alias3
                  ON c_sq1_alias3.col_varchar_key = c_sq1_alias2.col_varchar_key
                 )
                 ON c_sq1_alias3.pk = c_sq1_alias2.pk
           WHERE c_sq1_alias3.col_int_nokey <> c_sq1_alias2.col_int_nokey
          ) AND
             sq1_alias2.col_varchar_key = 't'
       ) AS alias2
        INNER JOIN t3 AS alias3
        ON alias3.col_varchar_nokey = alias2.col_varchar_key
      )
      ON alias3.col_varchar_key = alias2.col_varchar_key;
--#
-- source: t/derived.test:2240
CREATE TABLE t(a INTEGER);
--#
-- source: t/derived.test:2241
CREATE VIEW v AS SELECT * FROM t;
--#
-- source: t/derived.test:2257
CREATE TABLE t1
 (pk INTEGER PRIMARY KEY,
  col_int_nokey INTEGER,
  col_varchar_nokey VARCHAR(1),
  col_varchar_key VARCHAR(1),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 engine=innodb;
--#
-- source: t/derived.test:2265
INSERT INTO t1 (pk) VALUES
 (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
 (11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/derived.test:2269
CREATE TABLE t2
 (pk INTEGER PRIMARY KEY,
  col_varchar_key VARCHAR(1),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 engine=innodb;
--#
-- source: t/derived.test:2275
INSERT INTO t2 (pk) VALUES
 (1), (2), (3), (4), (5), (6), (7), (8), (9), (10),
 (11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: t/derived.test:2279
CREATE TABLE t3
 (pk INTEGER PRIMARY KEY,
  col_varchar_key VARCHAR(1),
  KEY col_varchar_key(col_varchar_key)
) charset utf8mb4 engine=innodb;
--#
-- source: t/derived.test:2285
INSERT INTO t3 (pk) VALUES
 (1), (2);
--#
-- source: t/derived.test:2291
SELECT MIN(alias1.col_varchar_nokey) AS field1
FROM (SELECT sq1_alias1.*
      FROM t1 AS sq1_alias1, t1 AS sq1_alias2
      WHERE sq1_alias1.col_varchar_nokey IN
                (SELECT c_sq1_alias2.col_varchar_key AS c_sq1_field1
                 FROM t1 AS c_sq1_alias1 INNER JOIN
                      t1 AS c_sq1_alias2
                      ON c_sq1_alias2.col_varchar_nokey = c_sq1_alias1.col_varchar_key
                 WHERE c_sq1_alias1.col_int_nokey <> c_sq1_alias1.col_int_nokey
                ) AND
            sq1_alias2.pk = sq1_alias1.pk
     ) AS alias1,
     (SELECT sq2_alias1.*
      FROM t2 AS sq2_alias1 RIGHT JOIN
           t3 AS sq2_alias2
           ON sq2_alias2.col_varchar_key = sq2_alias1.col_varchar_key
     ) AS alias2;
--#
-- source: t/derived.test:2319
CREATE TABLE t(id INT PRIMARY KEY,
               c1 INT, c2 INT, key(c2)) engine=InnoDB;
--#
-- source: t/derived.test:2321
INSERT INTO t(id, c1, c2) VALUES(1, 2, 3), (2, 3, 4), (3, 3, 4), (4, 3, 4);
--#
-- source: t/derived.test:2325
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3
              GROUP BY t1.c1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2331
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.id
              GROUP BY t1.id, t2.c2) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2337
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3 AND t2.c2= 3
              GROUP BY t1.c1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2343
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3 AND t2.c2= 3
              GROUP BY t1.c1, t2.c2) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2349
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3 AND t2.c2= 3
              GROUP BY t1.c1, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2355
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.c1
              GROUP BY t2.c1, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2361
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.id
              GROUP BY t2.c1, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2367
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON t1.id=1 AND t1.c1=t2.id
              GROUP BY t2.c2, t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2379
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 INNER JOIN t t3 ON t1.id=1 AND t1.c1=t2.id AND t2.c1=t3.id
              GROUP BY t1.id, t2.c2, t3.c2) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2386
EXPLAIN SELECT * FROM
             (SELECT DISTINCT t1.id
              FROM t t1
              WHERE t1.id= 1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2393
EXPLAIN SELECT * FROM
             (SELECT t1.id + 1
              FROM t t1 INNER JOIN t t2 ON t1.id= 1
              GROUP BY t1.id + 1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2399
EXPLAIN SELECT * FROM
             (SELECT t1.c1
              FROM t t1 INNER JOIN t t2 ON t1.c1= 3
              GROUP BY 1.5) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2405
EXPLAIN SELECT * FROM
             (SELECT t1.id
              FROM t t1 INNER JOIN t t2 ON mod(t1.id,1000)= 1
              GROUP BY t1.id) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2411
EXPLAIN SELECT * FROM
             (SELECT t1.id + 1
              FROM t t1 INNER JOIN t t2 ON t1.id + 1= 2
              GROUP BY t1.id + 1) a, t b
             WHERE b.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2418
CREATE VIEW v1 AS SELECT c1 a FROM t WHERE c1 = 3;
--#
-- source: t/derived.test:2419
CREATE VIEW v2 AS SELECT c2 b FROM t WHERE c2 > 3;
--#
-- source: t/derived.test:2420
EXPLAIN SELECT * FROM (SELECT v1.a
               FROM v1 LEFT OUTER JOIN v2 ON v1.a = v2.b
               GROUP BY v1.a) p, t q
               WHERE q.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2426
CREATE VIEW v1 AS SELECT c1 a FROM t;
--#
-- source: t/derived.test:2428
EXPLAIN SELECT * FROM (SELECT v1.a
               FROM v1 LEFT OUTER JOIN v2 ON v1.a = v2.b AND v1.a = 10
               GROUP BY v1.a) p, t q
               WHERE q.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2433
EXPLAIN SELECT * FROM (SELECT v1.a
               FROM v1 LEFT OUTER JOIN v2 ON v1.a = v2.b
               WHERE v1.a = 3
               GROUP BY v1.a) p, t q
               WHERE q.id BETWEEN 1 AND 10;
--#
-- source: t/derived.test:2444
CREATE TABLE t1(
  pk INTEGER PRIMARY KEY,
  k INTEGER,
  KEY k(k),
  nk INTEGER);
--#
-- source: t/derived.test:2450
INSERT INTO t1 VALUES(1, 10, 100), (2, 20, 200);
--#
-- source: t/derived.test:2456
SELECT t1.k
FROM t1 RIGHT JOIN
     (SELECT t2.*
      FROM t1 AS t2 JOIN t1 AS t3
           ON TRUE
      WHERE t3.k IN (SELECT k FROM t1 AS t4 WHERE k>1)
     ) AS dt
     ON t1.pk = dt.pk;
--#
-- source: t/derived.test:2476
CREATE TABLE t1(a INTEGER, b VARCHAR(10));
--#
-- source: t/derived.test:2478
INSERT INTO t1 VALUES (1,'a');
--#
-- source: t/derived.test:2480
CREATE TABLE t2(c INTEGER);
--#
-- source: t/derived.test:2482
INSERT INTO t2 VALUES(0);
--#
-- source: t/derived.test:2484
SELECT 1
FROM (SELECT b FROM t1 WHERE a) AS dt1
     RIGHT JOIN t2
     ON c NOT BETWEEN 1 AND 2
     NATURAL JOIN t1 AS t3;
--#
-- source: t/derived.test:2494
CREATE TABLE t1 (
 pk INTEGER,
 col_varchar JSON NOT NULL,
 PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2500
CREATE TABLE t2 (
 pk INTEGER,
 col_date_key DATE NOT NULL,
 PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:2507
SELECT *
FROM (SELECT alias2.pk AS field1
      FROM t1 AS alias1
           LEFT OUTER JOIN t2 AS alias2
           ON JSON_UNQUOTE(JSON_EXTRACT(alias1.col_varchar,'$.varc'))
              COLLATE utf8mb4_general_ci = alias2.col_date_key
      GROUP BY JSON_QUOTE(JSON_EXTRACT(field1,'$.intc'))
     ) AS dt;
--#
-- source: t/derived.test:2521
CREATE TABLE t1 (
  c1n varchar(1) NOT NULL,
  c1k varchar(2) DEFAULT NULL,
  KEY c1k (c1k)
);
--#
-- source: t/derived.test:2527
INSERT INTO t1 VALUES ('j','jj'),('r','rr');
--#
-- source: t/derived.test:2529
CREATE TABLE t2 (
  c2k varchar(1) NOT NULL,
  c2n varchar(2) DEFAULT NULL,
  KEY c2k (c2k)
);
--#
-- source: t/derived.test:2535
INSERT INTO t2 VALUES
('f','ff'),('t','tt'),('c','cc'),('c','cc'),('r','rr'),('k','kk');
--#
-- source: t/derived.test:2538
CREATE TABLE `empty` (dummy INTEGER);
--#
-- source: t/derived.test:2540
CREATE VIEW vr AS
SELECT t2.c2n AS v_field
FROM t1 RIGHT JOIN t2
     ON t2.c2k = t1.c1k;
--#
-- source: t/derived.test:2545
CREATE VIEW vl AS
SELECT t2.c2n AS v_field
FROM t2 LEFT JOIN t1
     ON t2.c2k = t1.c1k;
--#
-- source: t/derived.test:2554
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t1 RIGHT JOIN t2
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2569
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t2 LEFT JOIN t1
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2585
SELECT alias1.v_field AS field1
FROM vl AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.v_field;
--#
-- source: t/derived.test:2590
SELECT alias1.v_field AS field1
FROM vr AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.v_field;
--#
-- source: t/derived.test:2597
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t1 RIGHT JOIN
             (`empty` RIGHT JOIN t2
              ON TRUE)
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2607
SELECT alias1.dt_field AS field1
FROM (SELECT t2.c2n AS dt_field
      FROM t1 RIGHT JOIN
             (t2 LEFT JOIN `empty`
              ON TRUE)
           ON t2.c2k = t1.c1k
     ) AS alias1
     RIGHT JOIN t2 AS alias2
     ON alias2.c2n = alias1.dt_field;
--#
-- source: t/derived.test:2617
DROP VIEW vl, vr;
--#
-- source: t/derived.test:2618
DROP TABLE t1, t2, `empty`;
--#
-- source: t/derived.test:2622
CREATE TABLE t1 (id INTEGER PRIMARY KEY, d INTEGER);
--#
-- source: t/derived.test:2627
DELETE FROM t1
WHERE id IN (SELECT * FROM (SELECT id FROM t1) AS dt);
--#
-- source: t/derived.test:2636
UPDATE t1 SET d= NULL
WHERE id IN (SELECT * FROM (SELECT id FROM t1) AS dt);
--#
-- source: t/derived.test:2643
INSERT INTO t1 SELECT id+10, d FROM t1;
--#
-- source: t/derived.test:2649
INSERT INTO t1 SELECT id+20, d FROM (SELECT * FROM t1) AS dt;
--#
-- source: t/derived.test:2658
CREATE TABLE t1 (
  t1_rowid bigint unsigned NOT NULL,
  t1_co varchar(1) NOT NULL,
  t1_inv_date char(3) NOT NULL,
  UNIQUE KEY rowid (t1_rowid),
  KEY invdate (t1_co, t1_inv_date)
) charset latin1;
--#
-- source: t/derived.test:2666
INSERT INTO t1 VALUES (505975,'D','s:1'),(505981,'D','s:1'),(505869,'D','s:3');
--#
-- source: t/derived.test:2668
CREATE TABLE t2 (
  t2_rowid bigint unsigned NOT NULL,
  t2_end_date char(3) NOT NULL,
  UNIQUE KEY rowid (t2_rowid),
  KEY end_date (t2_end_date)
) charset latin1;
--#
-- source: t/derived.test:2675
INSERT INTO t2 VALUES (9,'_:L'), (10,'_<2'), (11,'_<N');
--#
-- source: t/derived.test:2678
t1_inv_date
FROM t1 LEFT JOIN
     (SELECT curr.t2_end_date As end_date,
             (SELECT prev.t2_end_date
              FROM t2 AS prev
              WHERE prev.t2_end_date < curr.t2_end_date
              ORDER BY prev.t2_end_date DESC LIMIT 1) AS prev_end_date
      FROM t2 AS curr
      WHERE curr.t2_end_date >= 's:1'
     ) AS periods
     ON periods.prev_end_date < t1_inv_date AND
        periods.end_date >= t1_inv_date;
--#
-- source: t/derived.test:2702
CREATE TABLE t1 (a INT, KEY(a));
--#
-- source: t/derived.test:2703
INSERT INTO t1 VALUES  (1), (NULL);
--#
-- source: t/derived.test:2705
CREATE TABLE t2 (b INT, KEY(b));
--#
-- source: t/derived.test:2706
INSERT INTO t2 VALUES (7), (NULL), (1), (5), (8), (6), (4), (0), (3), (NULL);
--#
-- source: t/derived.test:2708
CREATE TABLE t3 (c INT);
--#
-- source: t/derived.test:2709
INSERT INTO t3 VALUES (NULL), (1), (5);
--#
-- source: t/derived.test:2712
SELECT * FROM t1 LEFT JOIN (
  SELECT t3.* FROM t2 INNER JOIN t3 ON b = c
) AS sq ON a <= sq.c;
--#
-- source: t/derived.test:2725
CREATE TABLE users (
 id int unsigned AUTO_INCREMENT,
 name varchar(255),
 position int DEFAULT NULL,
 PRIMARY KEY (id));
--#
-- source: t/derived.test:2731
INSERT INTO users (name, position) VALUES
 ('user1','1'), ('user2','2'), ('user3','3'), ('user4','4'), ('user5','5');
--#
-- source: t/derived.test:2735
UPDATE users
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT DISTINCT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2743
UPDATE users
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2750
UPDATE users, (SELECT 1) AS dummy
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT DISTINCT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2757
UPDATE users, (SELECT 1) AS dummy
SET position = (SELECT COUNT(pos) + 1
                FROM (SELECT position AS pos FROM users) AS t2
                WHERE t2.pos < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2764
UPDATE users
SET position = (SELECT COUNT(t2.position) + 1
                FROM users AS t2
                WHERE t2.position < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2771
UPDATE users, (SELECT 1) AS dummy
SET position = (SELECT COUNT(t2.position) + 1
                FROM users AS t2
                WHERE t2.position < users.position)
WHERE id = 3;
--#
-- source: t/derived.test:2777
DROP TABLE users;
--#
-- source: t/derived.test:2782
CREATE TABLE t(a INTEGER) engine=innodb;
--#
-- source: t/derived.test:2783
INSERT INTO t VALUES(1);
--#
-- source: t/derived.test:2786
SELECT (SELECT 1 FROM (SELECT 1 FROM t WHERE SUM(1)) AS t);
--#
-- source: t/derived.test:2787
SELECT (SELECT 1 FROM (SELECT 1 FROM t WHERE SUM(0)) AS t);
--#
-- source: t/derived.test:2793
CREATE TABLE t1 (id INTEGER, d1 INTEGER);
--#
-- source: t/derived.test:2794
CREATE TABLE t2 (id INTEGER, d2 INTEGER);
--#
-- source: t/derived.test:2795
DELETE t1, t2
FROM t1 LEFT JOIN t2 ON t1.id = t2.id
WHERE t1.id IN (SELECT * FROM (SELECT id FROM t1) AS t1sub);
--#
-- source: t/derived.test:2802
CREATE TABLE t1
(integer1 INTEGER NULL,
 integer2 INTEGER NULL,
 varchar1 VARCHAR(255) NULL);
--#
-- source: t/derived.test:2807
CREATE TABLE t2
(integer1 INTEGER NULL,
 integer2 INTEGER NULL,
 varchar1 VARCHAR(255) NULL,
 varchar2 VARCHAR(255) NULL);
--#
-- source: t/derived.test:2813
INSERT INTO t1 VALUES
 (11,12,'test1'), (21,22,'test2'), (31,32,'test3');
--#
-- source: t/derived.test:2815
INSERT INTO t2 VALUES
 (11,12,'test1','test12'), (21,22,'test2','test22'), (31,32,'test3','test32');
--#
-- source: t/derived.test:2818
SELECT g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
FROM (SELECT g_t0.integer1 AS g_f1,
             g_t0.integer2 AS g_f2,
             g_t0.varchar1 AS g_f3
      FROM t1 g_t0
     ) g_t3
GROUP BY g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
HAVING g_t3.g_f3 = (select varchar1
                    from t2
                    where integer1 = g_t3.g_f1
                    );
--#
-- source: t/derived.test:2835
CREATE TABLE K (col_int int(11), col_varchar varchar(255)) charset latin1;
--#
-- source: t/derived.test:2836
INSERT INTO K VALUES (NULL,'m'), (NULL,'z');
--#
-- source: t/derived.test:2838
CREATE TABLE H (col_varchar varchar(255)) charset latin1;
--#
-- source: t/derived.test:2839
INSERT INTO H VALUES ('m'), ('z');
--#
-- source: t/derived.test:2846
SELECT t1.col_int
FROM (SELECT * FROM K) t1 JOIN (SELECT * FROM H) t2 USING(col_varchar)
WHERE t1.col_int IS NULL
ORDER BY t1.col_int;
--#
-- source: t/derived.test:2855
DROP TABLE K, H;
--#
-- source: t/derived.test:2862
CREATE TABLE t1 (c11 int);
--#
-- source: t/derived.test:2867
SELECT *
FROM (SELECT (1) alias1,
             (SELECT alias1) alias2
      FROM t1) X ;
--#
-- source: t/derived.test:2881
SELECT alias2
FROM (SELECT (1) alias1,
             (SELECT alias1) alias2
      FROM t1) X ;
--#
-- source: t/derived.test:2901
CREATE TABLE t1 (
  col_varchar_key varchar(1) ,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2908
CREATE TABLE t2 (
  col_int int(11) ,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar varchar(1) ,
  col_varchar_key varchar(1) ,
  PRIMARY KEY (pk)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2915
INSERT INTO t2 VALUES (4,1,'s','r'), (9,19,'p','a');
--#
-- source: t/derived.test:2917
CREATE TABLE t3 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) ,
  col_varchar_key varchar(1) ,
  col_varchar varchar(1) ,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2925
INSERT INTO t3 VALUES (100,2,'g',NULL);
--#
-- source: t/derived.test:2928
SELECT table1.col_int
FROM t3 AS table1
  LEFT JOIN (
      SELECT subquery1_t1.*
      FROM t1 AS subquery1_t1
        RIGHT JOIN t2 AS subquery1_t2
        ON (subquery1_t2.col_varchar_key = subquery1_t1.col_varchar_key)
    ) AS table3
    ON (table3.col_varchar_key = table1.col_varchar_key)
WHERE table3.col_varchar_key  IN (
  SELECT subquery2_t3.col_varchar
  FROM t3 AS subquery2_t3
  WHERE subquery2_t3.pk < table3.pk
);
--#
-- source: t/derived.test:2954
CREATE TABLE t1 (
  col_int int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2964
INSERT INTO t1 VALUES (0,1,'i','n',125);
--#
-- source: t/derived.test:2965
INSERT INTO t1 VALUES (3,20,'b','o',0);
--#
-- source: t/derived.test:2967
CREATE TABLE t2 (
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int int(11) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2977
INSERT INTO t2 VALUES (3,'y','p',4,1);
--#
-- source: t/derived.test:2979
CREATE TABLE t3 (
  col_int int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key)
) ENGINE=MyISAM;
--#
-- source: t/derived.test:2989
CREATE TABLE t4 (  col_int int(11) DEFAULT NULL,
  col_varchar varchar(1) DEFAULT NULL,
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=MyISAM
;
--#
-- source: t/derived.test:2998
INSERT INTO t4 VALUES (7,'k',9,'z',20);
--#
-- source: t/derived.test:3001
SELECT
  table2.col_int_key AS field3
FROM
  (
    SELECT subquery2_t2.*
    FROM t1 AS subquery2_t1
      INNER JOIN t2 AS subquery2_t2
      ON (subquery2_t2.pk = subquery2_t1.col_int)
  ) AS table1
    RIGHT OUTER JOIN (
      SELECT subquery3_t1.*
      FROM t2 AS subquery3_t1
    ) AS table2
    ON (table1.col_varchar_key = table2.col_varchar_key)
WHERE table1.col_varchar_key IN (
  SELECT subquery4_t1.col_varchar AS subquery4_field1
  FROM t3 AS subquery4_t1);
--#
-- source: t/derived.test:3028
CREATE TABLE t1(a INTEGER);
--#
-- source: t/derived.test:3029
CREATE TABLE t2(a INTEGER);
--#
-- source: t/derived.test:3030
UPDATE t1
SET a=5
WHERE a IN (SELECT a FROM t2
            ORDER BY (SELECT a FROM (SELECT SUM(a) FROM t1) AS dt));
--#
-- source: t/derived.test:3041
CREATE TABLE t1 (t1_id INT PRIMARY KEY);
--#
-- source: t/derived.test:3043
CREATE TABLE t2 (t2_id INT, t1_id INT);
--#
-- source: t/derived.test:3045
INSERT INTO t1 VALUES (-1), (1);
--#
-- source: t/derived.test:3046
INSERT INTO t2 SELECT t1_id, t1_id FROM t1;
--#
-- source: t/derived.test:3057
SELECT * FROM t2 AS ot
WHERE
( SELECT t1_id AS it1
  FROM ( SELECT * FROM t1 AS it2
         WHERE t1_id = ( SELECT t1_id
                         FROM ( SELECT * FROM t2 AS it3
                                WHERE t2_id=ot.t2_id
                              ) AS dt1
                       )
       ) AS dt2
) IS NOT NULL;
--#
-- source: t/derived.test:3095
CREATE TABLE tbl1 (
  id BIGINT NOT NULL,
  rec_id INTEGER NOT NULL,
  id_value2 BIGINT DEFAULT NULL,
  PRIMARY KEY (id, rec_id)
) ENGINE=INNODB;
--#
-- source: t/derived.test:3102
CREATE TABLE tbl2 (
  t_id BIGINT NOT NULL,
  s_date DATETIME DEFAULT NULL,
  PRIMARY KEY (t_id)
) ENGINE=INNODB;
--#
-- source: t/derived.test:3109
SELECT t1.rec_id
FROM tbl1 AS t1 INNER JOIN
       (SELECT a.id, a.rec_id,s_date
        FROM tbl2 AS b, tbl1 AS a
        WHERE a.id_value2 = b.t_id AND a.id = 6889877970355107670
        ORDER BY s_date DESC) t2
     ON t1.id = t2.id AND t1.rec_id = t2.rec_id;
--#
-- source: t/derived.test:3118
UPDATE tbl1 AS t1 INNER JOIN
       (SELECT a.id, a.rec_id, b.s_date
        FROM tbl2 AS b, tbl1 AS a
        WHERE a.id_value2 = b.t_id AND a.id = 6889877970355107670
        ORDER BY s_date DESC) t2
       ON t1.id = t2.id AND t1.rec_id = t2.rec_id
SET t1.rec_id = @ROWNUM:= @ROWNUM+1;
--#
-- source: t/derived.test:3132
DROP TABLE tbl1, tbl2;
--#
-- source: t/derived.test:3136
CREATE TABLE t1 (
  c1 varchar(10) DEFAULT NULL,
  c2 datetime DEFAULT NULL,
  c3 varchar(255) DEFAULT NULL,
  c4 varchar(255) DEFAULT NULL,
  pk int NOT NULL,
  c5 varchar(255) DEFAULT NULL,
  c6 date DEFAULT NULL,
  c7 int DEFAULT NULL,
  c8 date DEFAULT NULL,
  c9 varchar(255) DEFAULT NULL,
  c10 int DEFAULT NULL,
  c11 varchar(10) DEFAULT NULL,
  c12 varchar(10) DEFAULT NULL,
  c13 datetime DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY k5 (c5)
) engine=innodb;
--#
-- source: t/derived.test:3155
INSERT INTO t1 VALUES
('gjnhugwevl','1000-01-01 00:00:00','m','UJVFB',2,'j','1000-01-01',208797696,'1000-01-01','LRNWI',NULL,'look','ISVAL','2001-03-02 00:00:00'),
('nhugwevltb','1000-01-01 00:00:00','m','h',3,'can\'t','2004-06-07',2052784128,'2000-12-19','r',NULL,'ugwevltbgy','something','1000-01-01 00:00:00');
--#
-- source: t/derived.test:3159
CREATE TABLE t2 (
  c1 varchar(255) DEFAULT NULL,
  c2 varchar(10) DEFAULT NULL,
  c3 int DEFAULT NULL,
  c4 datetime DEFAULT NULL,
  c5 varchar(10) DEFAULT NULL,
  c6 varchar(255) DEFAULT NULL,
  c7 varchar(255) DEFAULT NULL,
  c8 varchar(255) DEFAULT NULL,
  c9 varchar(10) DEFAULT NULL,
  c10 datetime DEFAULT NULL,
  pk int NOT NULL,
  c11 date DEFAULT NULL,
  c12 int DEFAULT NULL,
  PRIMARY KEY (pk)
) engine=innodb;
--#
-- source: t/derived.test:3176
INSERT INTO t2 VALUES
('be','njhqcbglns',NULL,'2002-07-20 19:40:02','YHBGN','go','NSPET','j','MKFNT','2007-08-25 14:41:26',1,'2002-04-21',6),
('b','glnspcqnog',2,'1000-01-01 00:00:00','YEJTV','on','z','PPPCH','YRXFT','1000-01-01 00:00:00',4,'2003-07-25',0),
('c','qnogpabsxs',6,'1000-01-01 00:00:00','nogpabsxsr','b','we','og','e','2000-11-01 15:48:07',7,'1000-01-01',3),
('OFZJT','was',6,'2007-01-14 21:01:33','as','was','r','a','but','2009-01-20 17:58:56',9,'2005-02-14',7),
('d','bsxsrumtna',9,'1000-01-01 00:00:00','would','he','o','VESLR','sxsrumtnab','2007-09-25 12:13:37',10,'2005-02-11',772472832);
--#
-- source: t/derived.test:3185
SELECT field1
FROM (SELECT alias1.c5 AS field1,
             alias1.c13 AS field2,
             alias1.c1 AS field4
      FROM t1 AS alias1 RIGHT JOIN t2 AS alias2
           ON alias1.pk = alias2.c12
      ORDER BY field2
     ) as dt;
--#
-- source: t/derived.test:3194
SELECT field1
FROM (SELECT *
      FROM (SELECT alias1.c5 AS field1,
                   alias1.c13 AS field2,
                   alias1.c1 AS field4
            FROM t1 AS alias1 RIGHT JOIN t2 AS alias2
                 ON alias1.pk = alias2.c12
            ORDER BY field2
           ) AS dt_inner
     ) AS dt_outer;
--#
-- source: t/derived.test:3210
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  c1 INTEGER DEFAULT NULL,
  c2 INTEGER DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/derived.test:3217
CREATE TABLE t2 (
  c1 integer DEFAULT NULL
);
--#
-- source: t/derived.test:3239
SELECT t1.i
FROM t1
WHERE FALSE AND
      t1.i > (SELECT MAX(a)
              FROM (SELECT 8 AS a UNION SELECT 3) AS tt);
--#
-- source: t/derived.test:3249
CREATE TABLE t(
  w INTEGER NOT NULL,
  h INTEGER NOT NULL,
  u SMALLINT NOT NULL,
  PRIMARY KEY (u)
);
--#
-- source: t/derived.test:3255
INSERT INTO t VALUES(1,2,3),(3,4,5),(6,6,7);
--#
-- source: t/derived.test:3280
CREATE TABLE t1 ( a INTEGER ) Engine=InnoDB;
--#
-- source: t/derived.test:3281
INSERT INTO t1 VALUES (123);
--#
-- source: t/derived.test:3282
SELECT * FROM t1 LEFT JOIN ( SELECT 1 FROM t1 ) d1 ON TRUE ORDER BY a;
--#
-- source: t/derived.test:3292
SELECT (
  SELECT 1 FROM (
    SELECT avg(1) FROM t1
    WHERE dayofyear(1) AND max(1)
  ) d1
  GROUP BY a
) FROM t1;
--#
-- source: t/derived.test:3306
CREATE TABLE t1 (a LONGTEXT);
--#
-- source: t/derived.test:3308
CREATE TABLE t2 (b INTEGER);
--#
-- source: t/derived.test:3316
SELECT 1 FROM t2, (
  SELECT a, rand() FROM t1 GROUP BY a
) d1
GROUP BY b;
--#
-- source: t/derived.test:3325
CREATE TABLE t1
 (a INTEGER,
  b INTEGER,
  c INTEGER
 );
--#
-- source: t/derived.test:3331
INSERT INTO t1 VALUES
 (1, 1, 10), (1, 2, 20), (1, 3, 30), (2, 1, 40), (2, 2, 50), (2, 3, 60);
--#
-- source: t/derived.test:3334
CREATE TABLE t2
 (a INTEGER,
  d INTEGER,
  e INTEGER
 );
--#
-- source: t/derived.test:3340
INSERT INTO t2 VALUES
 (1, 6, 60), (2, 6, 60), (3, 6, 60);
--#
-- source: t/derived.test:3343
WITH
cte AS
 (SELECT SUM(c) AS c, SUM(b) AS b, a
  FROM t1
  GROUP BY a)
SELECT t2.a, (SELECT MIN(c) FROM cte AS cte2 WHERE t2.d = cte2.b)
FROM t2 LEFT JOIN cte AS cte1 ON t2.a = cte1.a
        LEFT JOIN t2 AS tx ON tx.e = cte1.c;
--#
-- source: t/derived.test:3359
SELECT *
FROM t1 AS ot1
     LEFT JOIN
     t1 AS ot2 ON ot1.a IN
        (SELECT * FROM (SELECT ot3.a) AS d
        )
     LEFT JOIN t1 AS ot3 ON TRUE;
--#
-- source: t/derived.test:3368
SELECT *
FROM t1 AS ot1
     LEFT JOIN
     t1 AS ot2 ON ot1.a IN
        (SELECT ot3.a
        )
     LEFT JOIN t1 AS ot3 ON TRUE;
--#
-- source: t/derived.test:3380
CREATE TABLE t1 (a INTEGER, b INTEGER);
--#
-- source: t/derived.test:3382
INSERT INTO t1 (a, b) VALUES (777, a);
--#
-- source: t/derived.test:3383
INSERT INTO t1 (a, b) VALUES (888, (SELECT a));
--#
-- source: t/derived.test:3384
INSERT INTO t1 (a, b) VALUES (999, (SELECT a UNION SELECT a));
--#
-- source: t/derived.test:3385
SELECT a, b FROM t1;
--#
-- source: t/derived.test:3393
WITH x(y) AS (SELECT 1 UNION SELECT 1)
SELECT (SELECT y FROM x WHERE y = 1) FROM x;
--#
-- source: t/derived.test:3400
CREATE TABLE t1 (f1 LONGTEXT, f2 INTEGER);
--#
-- source: t/derived.test:3401
INSERT INTO t1 VALUES (NULL, NULL), (1,2);
--#
-- source: t/derived.test:3402
SELECT f1
FROM (SELECT *
      FROM (SELECT t1.*
            FROM t1 LEFT JOIN t1 AS t2
                 ON (t1.f1 = t2.f1)) AS dt1 ORDER BY f1 asc) AS dt2;
--#
-- source: t/derived.test:3410
CREATE TABLE t1
 (a LONGTEXT,
  b BIGINT DEFAULT NULL,
  c DOUBLE DEFAULT NULL,
  d DATETIME DEFAULT NULL)
 ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: t/derived.test:3417
INSERT INTO t1 VALUES
(NULL,NULL,NULL,NULL),('Cat1',0,0.5,'2013-06-10 11:10:10'),
('Cat2',1,1.5,'2013-06-11 12:11:11'),('Cat1',2,2.5,'2013-06-12 13:12:12'),
('Cat2',3,3.5,'2013-06-13 14:13:13'),('Cat1',4,4.5,'2013-06-14 15:14:14'),
('Cat2',5,5.5,'2013-06-15 16:15:15'),('Cat1',6,6.5,'2013-06-16 17:16:16'),
('Cat2',7,7.5,'2013-06-17 18:17:17'),('Cat1',8,8.5,'2013-06-18 19:18:18');
--#
-- source: t/derived.test:3424
SELECT a, b
FROM (SELECT a, b, count1, count2
      FROM (SELECT dt3.a, dt3.b, dt3.count1, count2
            FROM (SELECT dt1.a, dt1.b, count1
                  FROM (SELECT a, b
                        FROM (SELECT a, b FROM t1) AS dt GROUP BY a, b) AS dt1
                       LEFT JOIN
                       (SELECT a, COUNT(*) AS count1 FROM t1 GROUP BY a) AS dt2
                       ON (dt2.a = dt1.a)) AS dt3
                 LEFT JOIN
                 (SELECT a, COUNT(*) AS count2
                  FROM (SELECT a FROM t1) AS dt5 GROUP BY a) AS dt4
                 ON (dt3.a = dt4.a)) AS dt5
      ORDER BY count1 desc, a, count2 desc, b) AS dt6;
--#
-- source: t/derived.test:3443
CREATE TABLE t (
  a INTEGER GENERATED ALWAYS AS (1) VIRTUAL,
  KEY (a)
) ENGINE = InnoDB;
--#
-- source: t/derived.test:3449
WITH cte1 AS (
  SELECT (SELECT a) AS a
  FROM t AS r
  WHERE a > 0
  GROUP BY r.a, r.a
)
SELECT a, a FROM cte1 WHERE cte1.a <= r.a;
--#
-- source: t/derived.test:3464
CREATE TABLE t
(a VARCHAR(10) CHARACTER SET ascii,
 b VARCHAR(10) CHARACTER SET latin1,
 c VARCHAR(10) CHARACTER SET latin2,
 d VARCHAR(10) CHARACTER SET utf16
);
--#
-- source: t/derived.test:3471
SELECT _utf8mb4 'a' AS a UNION SELECT a FROM t;
--#
-- source: t/derived.test:3472
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT a FROM t;
--#
-- source: t/derived.test:3479
SELECT _utf8mb4 'a' AS a UNION SELECT b FROM t;
--#
-- source: t/derived.test:3480
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT b FROM t;
--#
-- source: t/derived.test:3485
SELECT _utf8mb4 'a' AS a UNION SELECT c FROM t;
--#
-- source: t/derived.test:3486
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT c FROM t;
--#
-- source: t/derived.test:3493
SELECT _utf8mb4 'a' AS a UNION SELECT d FROM t;
--#
-- source: t/derived.test:3494
SELECT * FROM (SELECT _utf8mb4 'a' AS a) AS dt UNION SELECT d FROM t;
--#
-- source: t/derived.test:3496
SELECT _latin1 'a' AS a UNION SELECT a FROM t;
--#
-- source: t/derived.test:3497
SELECT * FROM (SELECT _latin1 'a' AS a) AS dt UNION SELECT a FROM t;
--#
-- source: t/derived.test:3504
SELECT _latin1 'a' AS a UNION SELECT c FROM t;
--#
-- source: t/derived.test:3505
SELECT * FROM (SELECT _latin1 'a' AS a) AS dt UNION SELECT c FROM t;
--#
-- source: t/derived.test:3519
CREATE TABLE t(id INT PRIMARY KEY, d DATE, t TIME, dt DATETIME);
--#
-- source: t/derived.test:3520
INSERT INTO t(id, d, t, dt) VALUES
 (1, '2025-01-01', '00:00:00', '2025-01-01 00:00:00'),
 (2, '2025-01-02', '01:02:03', '2025-01-02 01:02:03');
--#
-- source: t/derived.test:3591
CREATE TABLE t1 (a INTEGER, b INTEGER, c INTEGER, f json);
--#
-- source: t/derived.test:3592
CREATE TABLE t2 (a INTEGER, d INTEGER, e INTEGER);
--#
-- source: t/derived.test:3594
INSERT INTO t1 VALUES
 (1, 1, 10, '{"name":"John Smith","sku":"20223","price":23.95,"shipTo":{"name":"Jane Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"},"billTo":{"name":"John Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"}}'),
 (1, 2, 20, '{"name":"John Smith","sku":"20223","price":23.95,"shipTo":{"name":"Jane Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"},"billTo":{"name":"John Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"}}'),
 (1, 3, 30, '{"name":"John Smith","sku":"20223","price":23.95,"shipTo":{"name":"Jane Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"},"billTo":{"name":"John Smith","address":"123 Maple Street","city":"Pretendville","state":"NY","zip":"12345"}}'),
 (2, 1, 40, '{"name":"Alice Brown","sku":"54321","price":199.95,"shipTo":{"name":"Bob Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"},"billTo":{"name":"Alice Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"}}'),
 (2, 2, 50, '{"name":"Alice Brown","sku":"54321","price":199.95,"shipTo":{"name":"Bob Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"},"billTo":{"name":"Alice Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"}}'),
 (2, 3, 60, '{"name":"Alice Brown","sku":"54321","price":199.95,"shipTo":{"name":"Bob Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"},"billTo":{"name":"Alice Brown","address":"456 Oak Lane","city":"Pretendville","state":"HI","zip":"98999"}}');
--#
-- source: t/derived.test:3610
WITH cte AS
 (SELECT SUM(c) AS c, SUM(b) AS b, a, f
  FROM t1
  GROUP BY a, f)
SELECT t2.a, (SELECT MIN(c) FROM cte AS cte2 WHERE t2.d = cte2.b)
FROM t2 LEFT JOIN cte AS cte1 ON t2.a = cte1.a
        LEFT JOIN t2 AS tx ON tx.e = cte1.c;
--#
-- source: t/derived_ci.test:7
select QN.a from (select 1 as a) as qn;
--#
-- source: t/derived_ci.test:8
select QN.a from (select 1 as a) as QN;
--#
-- source: t/derived_ci.test:9
select qn.a from (select 1 as a) as QN;
--#
-- source: t/derived_ci.test:11
select 3 from (select 1) as qn, (select 2) as QN;
--#
-- source: t/derived_ci.test:13
with qn as (select 1) select * from QN;
--#
-- source: t/derived_ci.test:14
with QN as (select 1) select * from QN;
--#
-- source: t/derived_ci.test:15
with QN as (select 1) select * from qn;
--#
-- source: t/derived_ci.test:16
with qn as (select 1 as a) select QN.a from qn;
--#
-- source: t/derived_ci.test:18
with qn as (select 1), QN as (select 2) select 3;
--#
-- source: t/derived_ci.test:20
with qn as (select 1 as a), QN as (select 2 as a) select QN.a from QN;
--#
-- source: t/derived_correlated.test:5
select json_extract(trace,"$.steps[*].join_optimization.steps[*].refine_plan") from information_schema.optimizer_trace;
--#
-- source: t/derived_correlated.test:9
create table t1(a int, b int);
--#
-- source: t/derived_correlated.test:10
insert into t1 (a) values(1),(2);
--#
-- source: t/derived_correlated.test:24
select * from t1 where
 (select count(*) from (select * from (select * from t1 t2
    where 2=(select 2 from (select t1.a) dt1))dt3)dt4);
--#
-- source: t/derived_correlated.test:34
select * from t1 where
 (select count(*) from (select * from (select * from t1 t2
    where 2=(select 2 from (select 42) dt1))dt3)dt4);
--#
-- source: t/derived_correlated.test:46
select
(select dt.a from
  (select t1.a as a, t2.a as b from t2) dt where dt.b=t1.a)
as subq
from t1;
--#
-- source: t/derived_correlated.test:59
select
(select dt.b from
  (select t2.a as b from t2 where t1.a=t2.a) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:77
select
(select dt.b from
  (select sum(t2.a) as b from t2 group by t1.a) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:95
select
(select dt.b from
  (select sum(t2.a) as b from t2 having t1.a=sum(t2.a)-1) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:106
select
(select dt.b from
  (select sum(t2.a) as b from t2 having t1.a=sum(t2.a)-2) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:119
select
(select dt.b from
  (select t2.a as b from t2 order by if(t1.a=1,t2.a,-t2.a) limit 1) dt)
as subq
from t1;
--#
-- source: t/derived_correlated.test:132
select
(select dt.b from
  (select t2.a, sum(t1.a*10+t2.a) over (order by if(t1.a=1,t2.a,-t2.a)) as b
   from t2) dt where dt.a=1)
as subq
from t1;
--#
-- source: t/derived_correlated.test:146
select
(with dt as (select t1.a as a, t2.a as b from t2)
 select dt2.a from dt dt1, dt dt2 where dt1.b=t1.a and dt2.b=dt1.b)
as subq
from t1;
--#
-- source: t/derived_correlated.test:167
select
  (with recursive dt as
    (select t1.a as a union select a+1 from dt where a<10)
   select dt1.a from dt dt1 where dt1.a=t1.a
  ) as subq
from t1;
--#
-- source: t/derived_correlated.test:174
select
  (with recursive dt as
    (select t1.a as a union select a+1 from dt where a<10)
   select concat(count(*), ' - ', avg(dt.a)) from dt
  ) as subq
from t1;
--#
-- source: t/derived_correlated.test:182
select
  (with recursive dt as
    (select t1.a as a union all select a+1 from dt where a<10)
   select concat(count(*), ' - ', avg(dt.a)) from dt
  ) as subq
from t1;
--#
-- source: t/derived_correlated.test:213
select (with dt as (select t1.a as a from t2 limit 1) select * from dt dt1 where dt1.a=(select * from dt as dt2)) as subq from t1;
--#
-- source: t/derived_correlated.test:224
select (with dt as (select t2.a as a from t2 having t1.a=t2.a limit 1) select * from dt dt1 where dt1.a=(select * from dt as dt2)) as subq from t1;
--#
-- source: t/derived_correlated.test:231
select (select * from (select t1.a) cte) from t1;
--#
-- source: t/derived_correlated.test:236
select (with cte as (select t1.a) select * from cte) from t1;
--#
-- source: t/derived_correlated.test:242
with cte as (select t1.a) select (select * from cte) from t1;
--#
-- source: t/derived_correlated.test:247
select * from t1
where a not in (select dt.f+1 from (select t2.a as f from t2) dt);
--#
-- source: t/derived_correlated.test:259
select * from t1
where a not in (select dt.f+1 from (select 0*t1.a+t2.a as f from t2) dt);
--#
-- source: t/derived_correlated.test:269
create table t11 (a int);
--#
-- source: t/derived_correlated.test:270
insert into t11
 with recursive cte as (select 1 as a union all select a+1 from cte where a<124)
 select * from cte;
--#
-- source: t/derived_correlated.test:274
create table t12 like t11;
--#
-- source: t/derived_correlated.test:277
explain select
  
 * from t11 where a in (select   *
                       from (select t12.a from t12) dt);
--#
-- source: t/derived_correlated.test:282
explain select
  
 * from t11 where a in (select   *
                       from (select t12.a+0*t11.a from t12) dt);
--#
-- source: t/derived_correlated.test:286
DROP TABLE t11,t12;
--#
-- source: t/derived_correlated.test:347
create view v1 as select a, b from t1;
--#
-- source: t/derived_correlated.test:371
select (select dt.a from   (select 1 as a, t2.a as b from t2 having
t1.a) dt where dt.b=t1.a) as subq from t1;
--#
-- source: t/derived_correlated.test:374
select (select dt.a from   (select 1 as a, 3 as b from t2 having t1.a)
dt where dt.b=t1.a) as subq from t1;
--#
-- source: t/derived_correlated.test:384
select (select f from (select max(t1.a) as f) as dt) as g from t1;
--#
-- source: t/derived_correlated.test:407
select (select * from (select * from (select t1.a from t2) as dt limit 1) dt2) from t1;
--#
-- source: t/derived_correlated.test:426
select a from t1 where a in (select a from (select t1.a) dt);
--#
-- source: t/derived_correlated.test:433
create table t3 as with recursive cte as (select 1 as a union select a+1 from cte where a<20) select * from cte;
--#
-- source: t/derived_correlated.test:444
select min(a),max(a) from t3 where a in (select   a from (select t3.a from t1) dt);
--#
-- source: t/derived_correlated.test:522
select a from t1 where a in (with cte as (select t1.a)
                             select   a from cte);
--#
-- source: t/derived_correlated.test:629
select trace from information_schema.optimizer_trace;
--#
-- source: t/derived_correlated.test:633
create table t3(a int) engine=innodb;
--#
-- source: t/derived_correlated.test:634
insert into t3 values(3);
--#
-- source: t/derived_correlated.test:688
CREATE TABLE t11 (t11a int, t11b int);
--#
-- source: t/derived_correlated.test:689
INSERT INTO t11 VALUES (99, NULL),(99, 3),(99,0);
--#
-- source: t/derived_correlated.test:690
CREATE TABLE t12 (t12a int, t12b int, KEY idx (t12b));
--#
-- source: t/derived_correlated.test:691
INSERT INTO t12 VALUES (100,0),(150,200),(999, 0),(999, NULL);
--#
-- source: t/derived_correlated.test:711
create table t3 (a int, b int);
--#
-- source: t/derived_correlated.test:712
insert into t3 values(1, 10), (1, 11), (2, 10), (2, 11);
--#
-- source: t/derived_correlated.test:730
create table lateral(a int);
--#
-- source: t/derived_correlated.test:741
SELECT 1 FROM
  (SELECT 1 FROM (SELECT (SELECT y FROM t) FROM t) AS a) AS b;
--#
-- source: t/derived_correlated.test:749
CREATE TABLE bb (
pk INTEGER AUTO_INCREMENT,
col_int INTEGER ,
col_int_key INTEGER ,
col_time_key TIME ,
col_time TIME ,
col_datetime_key DATETIME ,
col_datetime DATETIME ,
col_varchar_key VARCHAR(20) ,
col_varchar VARCHAR(20) ,
PRIMARY KEY (pk DESC),
KEY (col_time_key),
KEY (col_time_key DESC)
);
--#
-- source: t/derived_correlated.test:766
SELECT
grandparent1.col_varchar_key AS g1 FROM bb AS grandparent1
LEFT JOIN bb AS grandparent2 USING ( col_time )
WHERE grandparent1.col_int_key IN
(
  WITH qn AS (
               SELECT  parent1.col_int AS p1
               FROM bb AS parent1 LEFT JOIN bb AS parent2 USING ( col_varchar )
               WHERE parent1.col_varchar_key IN
               (
                 WITH qn1 AS (
                               SELECT DISTINCT child1.col_varchar_key AS C1
                               FROM bb AS child1 LEFT JOIN bb AS child2
                               ON child1.col_varchar_key <= child2.col_varchar
                               WHERE child1.col_time > grandparent1.col_datetime
                             )
                 SELECT  * FROM qn1
               )
               AND parent1.col_time_key BETWEEN '2008-03-18' AND
               '2004-11-14'
             )
  SELECT   * FROM qn
)
GROUP BY grandparent1.col_int;
--#
-- source: t/derived_correlated.test:798
DROP TABLE bb;
--#
-- source: t/derived_correlated.test:805
CREATE TABLE t1 (
  f1 integer
);
--#
-- source: t/derived_correlated.test:809
INSERT INTO t1 VALUES (0),(1);
--#
-- source: t/derived_correlated.test:811
CREATE TABLE t2 (
  f2 integer
);
--#
-- source: t/derived_correlated.test:823
CREATE TABLE t1 ( f1 INTEGER );
--#
-- source: t/derived_correlated.test:824
CREATE TABLE t2 ( f2 LONGBLOB );
--#
-- source: t/derived_correlated.test:827
INSERT INTO t2 VALUES ('abc'),('def');
--#
-- source: t/derived_correlated.test:839
CREATE TABLE t1 (
 pk INTEGER,
 col_int INT not null,
 col_int_key INT not null,
 col_time_gckey TIME,
 col_varchar VARCHAR(20) not null,
 col_varchar_key VARCHAR(15)  not null
);
--#
-- source: t/derived_correlated.test:848
CREATE TABLE t2 (
 pk INTEGER,
 col_int INT not null,
 col_varchar VARCHAR(20) not null,
 col_varchar_key VARCHAR(15) not null
);
--#
-- source: t/derived_correlated.test:895
CREATE TABLE t1 (
pk INTEGER, col_int_key INTEGER NOT NULL,
col_date_key DATE NOT NULL, col_datetime DATETIME NOT NULL
);
--#
-- source: t/derived_correlated.test:900
INSERT INTO t1 VALUES (0, 0, '2006-07-18', '2001-09-06 02:13:59.021506');
--#
-- source: t/derived_correlated.test:904
SELECT    outr.pk AS x
FROM ( SELECT * FROM  t1  ) AS  outr
WHERE outr.col_int_key  IN
( SELECT   2
  FROM (SELECT 1 AS x FROM t1 AS  innr WHERE outr.col_date_key ) AS
  qn )
ORDER BY outr.col_datetime;
--#
-- source: t/derived_correlated.test:932
CREATE TABLE t1(pk INT PRIMARY KEY, a INT);
--#
-- source: t/derived_correlated.test:934
EXPLAIN SELECT pk FROM t1 GROUP BY a;
--#
-- source: t/derived_correlated.test:936
EXPLAIN SELECT (SELECT pk FROM (SELECT t1.pk) dt) FROM t1 GROUP BY a;
--#
-- source: t/derived_correlated.test:944
CREATE TABLE t0007 (
  c0008 date NOT NULL,
  c0009 char(234) NOT NULL
);
--#
-- source: t/derived_correlated.test:949
CREATE TABLE t0008 (
  c0005 tinytext NOT NULL
);
--#
-- source: t/derived_correlated.test:953
CREATE TABLE t0009 (
  c0000 time NOT NULL
);
--#
-- source: t/derived_correlated.test:959
SELECT (SELECT t0007.c0009         FROM (SELECT t0007.c0008 AS c0003
     FROM t0009                   ) AS t0005                 ) FROM t0007
GROUP BY -23;
--#
-- source: t/derived_correlated.test:963
SELECT (SELECT c0009
        FROM (SELECT 1 AS c0003
              FROM t0009 INNER JOIN t0008
                   ON t0008.c0005
              WHERE t0007.c0008
             ) AS t0005
        GROUP BY c0008
       ),
       COUNT(c0009)
FROM t0007
GROUP BY 1, 1;
--#
-- source: t/derived_correlated.test:975
DROP TABLE t0007, t0008, t0009;
--#
-- source: t/derived_correlated.test:988
CREATE TABLE t1 (id INTEGER);
--#
-- source: t/derived_correlated.test:989
CREATE TABLE t2 (id INTEGER);
--#
-- source: t/derived_correlated.test:990
INSERT INTO t1 VALUES (10), (20), (30);
--#
-- source: t/derived_correlated.test:991
INSERT INTO t2 VALUES (20), (20);
--#
-- source: t/derived_correlated.test:1002
CREATE TABLE t1 ( f1 INTEGER NOT NULL, f2 INTEGER NOT NULL );
--#
-- source: t/derived_correlated.test:1003
CREATE TABLE t2 ( f1 INTEGER NOT NULL, f2 INTEGER NOT NULL );
--#
-- source: t/derived_correlated.test:1025
CREATE TABLE t1(
a INT,
b INT NOT NULL,
c INT NOT NULL,
d INT,
UNIQUE KEY (c,b)
);
--#
-- source: t/derived_correlated.test:1032
INSERT INTO t1 VALUES (1,1,1,50), (1,2,3,40), (2,1,3,4);
--#
-- source: t/derived_correlated.test:1033
CREATE TABLE t2(
a INT,
b INT,
UNIQUE KEY(a,b)
);
--#
-- source: t/derived_correlated.test:1038
INSERT INTO t2 VALUES (NULL, NULL), (NULL, NULL), (NULL, 1), (1, NULL), (1, 1), (1,2);
--#
-- source: t/derived_correlated.test:1053
CREATE TABLE t1 (c1 VARCHAR(1));
--#
-- source: t/derived_correlated.test:1072
CREATE TABLE t1 ( id INTEGER );
--#
-- source: t/derived_correlated.test:1075
CREATE TABLE t2 ( table_id integer );
--#
-- source: t/derived_correlated.test:1076
INSERT INTO t2 VALUES (363);
--#
-- source: t/derived_correlated.test:1078
CREATE TABLE t3 ( id integer );
--#
-- source: t/derived_correlated.test:1079
INSERT INTO t3 VALUES (362);
--#
-- source: t/derived_correlated.test:1080
INSERT INTO t3 VALUES (363);
--#
-- source: t/derived_correlated.test:1108
CREATE TABLE t1 ( a INTEGER );
--#
-- source: t/derived_correlated.test:1128
CREATE TABLE t1(id int NOT NULL);
--#
-- source: t/derived_correlated.test:1129
INSERT into t1 VALUES (364), (365);
--#
-- source: t/derived_correlated.test:1131
CREATE TABLE t2 (id int NOT NULL);
--#
-- source: t/derived_correlated.test:1132
INSERT into t2 VALUES (365);
--#
-- source: t/derived_correlated.test:1152
CREATE TABLE t(x INT, b BLOB);
--#
-- source: t/derived_correlated.test:1153
INSERT INTO t VALUES (0, 'zero'), (1, 'one'), (2, 'two');
--#
-- source: t/derived_correlated.test:1184
SELECT (SELECT ti1.a
        FROM t1 AS ti1,
             (SELECT to1.a AS c00,
                     to1.a AS c11
              FROM t1) AS subq_0
        ORDER BY ti1.a DESC
        LIMIT 1) AS c1
FROM t1 AS to1
GROUP BY c1;
--#
-- source: t/derived_correlated.test:1194
SELECT (SELECT to1.a
        FROM t1 AS ti1,
             (SELECT to1.a AS c00,
                     to1.a AS c11
              FROM t1) AS subq_0
        ORDER BY to1.a
        LIMIT 1) AS c1
FROM t1 AS to1
GROUP BY c1;
--#
-- source: t/derived_correlated.test:1204
SELECT to1.a AS c2,
       to1.a AS c3,
       (to1.a, to1.a) IN (
           SELECT to1.a AS c1,
                  to1.a AS c2
           FROM t1 AS ti1,
                (SELECT to1.a AS c00,
                        to1.a AS c11
                 FROM t1) AS subq_0) AS c1
FROM t1 AS to1;
--#
-- source: t/derived_correlated.test:1222
CREATE TABLE t2
(integer1 INTEGER NULL,
 integer2 INTEGER NULL,
 varchar1 VARCHAR(255) NULL);
--#
-- source: t/derived_correlated.test:1232
SELECT g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
FROM (SELECT g_t0.integer1 AS g_f1,
             g_t0.integer2 AS g_f2,
             g_t0.varchar1 AS g_f3
      FROM t1 g_t0
     ) g_t3
GROUP BY g_t3.g_f1, g_t3.g_f2, g_t3.g_f3
HAVING (g_t3.g_f3, 3) = (SELECT g_t3.g_f1 AS c1,
                                g_t3.g_f1 AS c2
                          FROM t2
                          ORDER BY c2 LIMIT 1
                          );
--#
-- source: t/derived_correlated.test:1253
INSERT INTO t(x) VALUES (1), (2), (3);
--#
-- source: t/derived_correlated_hypergraph.test:9
CREATE TABLE t1(x INT);
--#
-- source: t/derived_correlated_hypergraph.test:10
CREATE TABLE t2(pk INT PRIMARY KEY);
--#
-- source: t/derived_correlated_hypergraph.test:12
INSERT INTO t2 VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/derived_limit.test:13
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: t/derived_limit.test:19
WITH cte AS (SELECT * FROM t1 LIMIT 5) SELECT * FROM cte;
--#
-- source: t/derived_limit.test:28
WITH cte AS (SELECT a+20 FROM t1 UNION SELECT a+40 FROM t1 LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:37
WITH cte AS (SELECT a+20 FROM t1 UNION ALL SELECT a+40 FROM t1 LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:46
WITH cte AS (SELECT a+20 FROM t1 UNION SELECT a+40 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:56
WITH cte AS (SELECT a+20 FROM t1 UNION DISTINCT SELECT a+40 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:64
WITH cte AS (SELECT a+20 FROM t1 UNION ALL SELECT a+40 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:74
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:82
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:92
WITH cte AS (SELECT * FROM t1 LIMIT 5 OFFSET 1) SELECT * FROM cte;
--#
-- source: t/derived_limit.test:99
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:107
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:117
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte LIMIT 4 OFFSET 7;
--#
-- source: t/derived_limit.test:125
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15 OFFSET 1)
SELECT * FROM cte LIMIT 2 OFFSET 7;
--#
-- source: t/derived_limit.test:135
WITH cte AS (SELECT a FROM t1 UNION ALL SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte LIMIT 4;
--#
-- source: t/derived_limit.test:143
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 15)
SELECT * FROM cte LIMIT 2;
--#
-- source: t/derived_limit.test:153
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 10 OFFSET 8)
 SELECT   * FROM cte cte1, cte cte2;
--#
-- source: t/derived_limit.test:165
WITH cte AS (SELECT a FROM t1 UNION SELECT a+2 FROM t1 LIMIT 10 OFFSET 8)
SELECT   *
FROM cte cte1,
     (SELECT 100 UNION SELECT 101) dt;
--#
-- source: t/derived_limit.test:178
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a+1 FROM cte LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:187
WITH RECURSIVE cte AS (SELECT 1 AS a UNION SELECT a+1 FROM cte LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:198
WITH RECURSIVE cte AS (SELECT 1 AS a UNION DISTINCT SELECT a+1 FROM cte LIMIT 5)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:209
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a FROM cte)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:215
WITH RECURSIVE cte AS (SELECT 1 AS a UNION SELECT a+1 FROM cte)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:223
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a FROM cte LIMIT 199999)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:231
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
  SELECT * FROM cte;
--#
-- source: t/derived_limit.test:241
WITH RECURSIVE cte AS (SELECT 1 AS a UNION
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
SELECT * FROM cte;
--#
-- source: t/derived_limit.test:253
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
  SELECT * FROM cte LIMIT 1 OFFSET 2;
--#
-- source: t/derived_limit.test:263
WITH RECURSIVE cte AS (SELECT 1 AS a UNION
                       SELECT a+1 FROM cte LIMIT 5 OFFSET 1)
SELECT * FROM cte LIMIT 1 OFFSET 2;
--#
-- source: t/derived_limit.test:275
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL
                       SELECT a+1 FROM cte LIMIT 5)
  SELECT * FROM cte LIMIT 3;
--#
-- source: t/derived_limit.test:287
WITH RECURSIVE cte AS (SELECT 1 AS a UNION ALL SELECT a+1 FROM cte LIMIT 1.3)
SELECT * FROM cte;
--#
-- source: t/dictionary_timestamp.test:22
SELECT * FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='event1';
--#
-- source: t/dictionary_timestamp.test:24
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='v1';
--#
-- source: t/dictionary_timestamp.test:25
CREATE TABLE t1(a int);
--#
-- source: t/dictionary_timestamp.test:26
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='t1';
--#
-- source: t/dictionary_timestamp.test:28
SELECT * FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME='hello';
--#
-- source: t/dictionary_timestamp.test:35
SELECT * FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='event2';
--#
-- source: t/dictionary_timestamp.test:41
SELECT * FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME='t2';
--#
-- source: t/dictionary_timestamp.test:77
CREATE VIEW v1 AS SELECT 5;
--#
-- source: t/dirty_close.test:9
dirty_close con1;
--#
-- source: t/dirty_close.test:16
CREATE TABLE t1 (n INT);
--#
-- source: t/dirty_close.test:52
SELECT RELEASE_LOCK('dangling');
--#
-- source: t/disable_drop_rename_user.test:13
CREATE table t1(i int);
--#
-- source: t/disable_drop_rename_user.test:134
DROP TRIGGER trig1;
--#
-- source: t/disable_drop_rename_user.test:229
SELECT f1();
--#
-- source: t/disabled_replication.test:26
SELECT SOURCE_POS_WAIT('non-existent', 0);
--#
-- source: t/disabled_storage_engines.test:23
CREATE TABLE t1(c1 int) ENGINE=HEAP;
--#
-- source: t/disabled_storage_engines.test:26
CREATE TEMPORARY TABLE t1(c1 INT) ENGINE=HEAP;
--#
-- source: t/disabled_storage_engines.test:28
CREATE TABLE t1 (c1 int) ENGINE=MYISAM;
--#
-- source: t/disabled_storage_engines.test:32
CREATE TABLE tp1 (c1 int) PARTITION BY KEY (c1) PARTITIONS 1;
--#
-- source: t/disabled_storage_engines.test:50
ALTER TABLE t1 ADD COLUMN c3 INT;
--#
-- source: t/disabled_storage_engines.test:56
CREATE TEMPORARY TABLE t2 LIKE t1;
--#
-- source: t/disabled_storage_engines.test:62
CREATE TEMPORARY TABLE t2 AS SELECT * FROM t1;
--#
-- source: t/disabled_storage_engines.test:102
CREATE TEMPORARY TABLE t1 (c1 int) ENGINE=INNODB;
--#
-- source: t/disabled_storage_engines.test:105
CREATE TEMPORARY TABLE t1 (c1 int) ENGINE=HEAP;
--#
-- source: t/distinct.test:8
CREATE TABLE t1 (id int,facility char(20));
--#
-- source: t/distinct.test:9
CREATE TABLE t2 (facility char(20));
--#
-- source: t/distinct.test:10
INSERT INTO t1 VALUES (NULL,NULL);
--#
-- source: t/distinct.test:11
INSERT INTO t1 VALUES (-1,'');
--#
-- source: t/distinct.test:12
INSERT INTO t1 VALUES (0,'');
--#
-- source: t/distinct.test:13
INSERT INTO t1 VALUES (1,'/L');
--#
-- source: t/distinct.test:14
INSERT INTO t1 VALUES (2,'A01');
--#
-- source: t/distinct.test:15
INSERT INTO t1 VALUES (3,'ANC');
--#
-- source: t/distinct.test:16
INSERT INTO t1 VALUES (4,'F01');
--#
-- source: t/distinct.test:17
INSERT INTO t1 VALUES (5,'FBX');
--#
-- source: t/distinct.test:18
INSERT INTO t1 VALUES (6,'MT');
--#
-- source: t/distinct.test:19
INSERT INTO t1 VALUES (7,'P');
--#
-- source: t/distinct.test:20
INSERT INTO t1 VALUES (8,'RV');
--#
-- source: t/distinct.test:21
INSERT INTO t1 VALUES (9,'SRV');
--#
-- source: t/distinct.test:22
INSERT INTO t1 VALUES (10,'VMT');
--#
-- source: t/distinct.test:23
INSERT INTO t2 SELECT DISTINCT FACILITY FROM t1;
--#
-- source: t/distinct.test:25
select id from t1 group by id;
--#
-- source: t/distinct.test:27
select id-5,facility from t1 order by "id-5";
--#
-- source: t/distinct.test:29
select id,concat(facility) from t1 group by id ;
--#
-- source: t/distinct.test:30
select id+0 as a,max(id),concat(facility) as b from t1 group by a order by b desc,a;
--#
-- source: t/distinct.test:32
select id >= 0 and id <= 5 as grp,count(*) from t1 group by grp;
--#
-- source: t/distinct.test:34
SELECT DISTINCT FACILITY FROM t1;
--#
-- source: t/distinct.test:35
SELECT FACILITY FROM t2;
--#
-- source: t/distinct.test:36
SELECT count(*) from t1,t2 where t1.facility=t2.facility;
--#
-- source: t/distinct.test:37
select count(facility) from t1;
--#
-- source: t/distinct.test:39
select count(*) from t1 where facility IS NULL;
--#
-- source: t/distinct.test:40
select count(*) from t1 where facility = NULL;
--#
-- source: t/distinct.test:41
select count(*) from t1 where facility IS NOT NULL;
--#
-- source: t/distinct.test:42
select count(*) from t1 where id IS NULL;
--#
-- source: t/distinct.test:43
select count(*) from t1 where id IS NOT NULL;
--#
-- source: t/distinct.test:50
CREATE TABLE t1 (UserId int(11) DEFAULT '0' NOT NULL);
--#
-- source: t/distinct.test:52
INSERT INTO t1 VALUES (27);
--#
-- source: t/distinct.test:54
SELECT UserId FROM t1 WHERE Userid=22;
--#
-- source: t/distinct.test:55
SELECT UserId FROM t1 WHERE UserId=22 group by Userid;
--#
-- source: t/distinct.test:56
SELECT DISTINCT UserId FROM t1 WHERE UserId=22 group by Userid;
--#
-- source: t/distinct.test:57
SELECT DISTINCT UserId FROM t1 WHERE UserId=22;
--#
-- source: t/distinct.test:64
CREATE TABLE t1 (a int(10) unsigned not null primary key,b int(10) unsigned);
--#
-- source: t/distinct.test:65
INSERT INTO t1 VALUES (1,1),(2,1),(3,1),(4,1);
--#
-- source: t/distinct.test:66
CREATE TABLE t2 (a int(10) unsigned not null, key (A));
--#
-- source: t/distinct.test:68
CREATE TABLE t3 (a int(10) unsigned, key(A), b text);
--#
-- source: t/distinct.test:69
INSERT INTO t3 VALUES (1,'1'),(2,'2');
--#
-- source: t/distinct.test:70
SELECT DISTINCT t3.b FROM t3,t2,t1 WHERE t3.a=t1.b AND t1.a=t2.a;
--#
-- source: t/distinct.test:71
INSERT INTO t2 values (1),(2),(3);
--#
-- source: t/distinct.test:72
INSERT INTO t3 VALUES (1,'1'),(2,'2'),(1,'1'),(2,'2');
--#
-- source: t/distinct.test:74
explain SELECT distinct t3.a FROM t3,t2,t1 WHERE t3.a=t1.b AND t1.a=t2.a;
--#
-- source: t/distinct.test:75
SELECT distinct t3.a FROM t3,t2,t1 WHERE t3.a=t1.b AND t1.a=t2.a;
--#
-- source: t/distinct.test:78
create temporary table t4 select * from t3;
--#
-- source: t/distinct.test:79
insert into t3 select * from t4;
--#
-- source: t/distinct.test:80
insert into t4 select * from t3;
--#
-- source: t/distinct.test:89
explain select distinct t1.a from t1,t3 where t1.a=t3.a;
--#
-- source: t/distinct.test:102
select distinct t1.a from t1,t3 where t1.a=t3.a;
--#
-- source: t/distinct.test:106
select distinct 1 from t1,t3 where t1.a=t3.a;
--#
-- source: t/distinct.test:128
drop table t1,t2,t3,t4;
--#
-- source: t/distinct.test:130
CREATE TABLE t1 (name varchar(255));
--#
-- source: t/distinct.test:131
INSERT INTO t1 VALUES ('aa'),('ab'),('ac'),('ad'),('ae');
--#
-- source: t/distinct.test:132
SELECT DISTINCT * FROM t1 LIMIT 2;
--#
-- source: t/distinct.test:133
SELECT DISTINCT name FROM t1 LIMIT 2;
--#
-- source: t/distinct.test:134
SELECT DISTINCT 1 FROM t1 LIMIT 2;
--#
-- source: t/distinct.test:137
CREATE TABLE t1 (
  ID int(11) NOT NULL auto_increment,
  NAME varchar(75) DEFAULT '' NOT NULL,
  LINK_ID int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (ID),
  KEY NAME (NAME),
  KEY LINK_ID (LINK_ID)
);
--#
-- source: t/distinct.test:146
INSERT INTO t1 (ID, NAME, LINK_ID) VALUES (1,'Mike',0),(2,'Jack',0),(3,'Bill',0);
--#
-- source: t/distinct.test:148
CREATE TABLE t2 (
  ID int(11) NOT NULL auto_increment,
  NAME varchar(150) DEFAULT '' NOT NULL,
  PRIMARY KEY (ID),
  KEY NAME (NAME)
);
--#
-- source: t/distinct.test:157
SELECT DISTINCT
    t2.id AS key_link_id,
    t2.name AS link
FROM t1
LEFT JOIN t2 ON t1.link_id=t2.id
GROUP BY t1.id
ORDER BY link;
--#
-- source: t/distinct.test:171
create table t1 (
    id		int not null,
    name	tinytext not null,
    unique	(id)
);
--#
-- source: t/distinct.test:176
create table t2 (
    id		int not null,
    idx		int not null,
    unique	(id, idx)
);
--#
-- source: t/distinct.test:181
create table t3 (
    id		int not null,
    idx		int not null,
    unique	(id, idx)
);
--#
-- source: t/distinct.test:186
insert into t1 values (1,'yes'), (2,'no');
--#
-- source: t/distinct.test:187
insert into t2 values (1,1);
--#
-- source: t/distinct.test:188
insert into t3 values (1,1);
--#
-- source: t/distinct.test:189
EXPLAIN
SELECT DISTINCT
    t1.id
from
    t1
    straight_join
    t2
    straight_join
    t3
    straight_join
    t1 as j_lj_t2 left join t2 as t2_lj
        on j_lj_t2.id=t2_lj.id
    straight_join
    t1 as j_lj_t3 left join t3 as t3_lj
        on j_lj_t3.id=t3_lj.id
WHERE
    ((t1.id=j_lj_t2.id AND t2_lj.id IS NULL) OR (t1.id=t2.id AND t2.idx=2))
    AND ((t1.id=j_lj_t3.id AND t3_lj.id IS NULL) OR (t1.id=t3.id AND t3.idx=2));
--#
-- source: t/distinct.test:207
SELECT DISTINCT
    t1.id
from
    t1
    straight_join
    t2
    straight_join
    t3
    straight_join
    t1 as j_lj_t2 left join t2 as t2_lj
        on j_lj_t2.id=t2_lj.id
    straight_join
    t1 as j_lj_t3 left join t3 as t3_lj
        on j_lj_t3.id=t3_lj.id
WHERE
    ((t1.id=j_lj_t2.id AND t2_lj.id IS NULL) OR (t1.id=t2.id AND t2.idx=2))
    AND ((t1.id=j_lj_t3.id AND t3_lj.id IS NULL) OR (t1.id=t3.id AND t3.idx=2));
--#
-- source: t/distinct.test:231
create table t1 (a int not null, b int not null, t time);
--#
-- source: t/distinct.test:232
insert into t1 values (1,1,"00:06:15"),(1,2,"00:06:15"),(1,2,"00:30:15"),(1,3,"00:06:15"),(1,3,"00:30:15");
--#
-- source: t/distinct.test:233
select a,sec_to_time(sum(time_to_sec(t))) from t1 group by a,b;
--#
-- source: t/distinct.test:234
select distinct a,sec_to_time(sum(time_to_sec(t))) from t1 group by a,b;
--#
-- source: t/distinct.test:235
create table t2 (a int not null primary key, b int);
--#
-- source: t/distinct.test:237
select t1.a,sec_to_time(sum(time_to_sec(t))) from t1 left join t2 on (t1.b=t2.a) group by t1.a,t2.b;
--#
-- source: t/distinct.test:238
select distinct t1.a,sec_to_time(sum(time_to_sec(t))) from t1 left join t2 on (t1.b=t2.a) group by t1.a,t2.b;
--#
-- source: t/distinct.test:244
create table t1 (a int not null,b char(5), c text);
--#
-- source: t/distinct.test:245
insert into t1 (a) values (1),(2),(3),(4),(1),(2),(3),(4);
--#
-- source: t/distinct.test:246
select distinct a from t1 group by b,a having a > 2 order by a desc;
--#
-- source: t/distinct.test:247
select distinct a,c from t1 group by b,c,a having a > 2 order by a desc;
--#
-- source: t/distinct.test:254
create table t1 (a char(1), key(a)) engine=myisam;
--#
-- source: t/distinct.test:255
insert into t1 values('1'),('1');
--#
-- source: t/distinct.test:256
select * from t1 where a >= '1';
--#
-- source: t/distinct.test:257
select distinct a from t1 order by a desc;
--#
-- source: t/distinct.test:258
select distinct a from t1 where a >= '1' order by a desc;
--#
-- source: t/distinct.test:265
CREATE TABLE t1 (email varchar(50), infoID BIGINT, dateentered DATETIME);
--#
-- source: t/distinct.test:266
CREATE TABLE t2 (infoID BIGINT, shipcode varchar(10));
--#
-- source: t/distinct.test:268
INSERT INTO t1 (email, infoID, dateentered) VALUES
      ('test1@testdomain.com', 1, '2002-07-30 22:56:38'),
      ('test1@testdomain.com', 1, '2002-07-27 22:58:16'),
      ('test2@testdomain.com', 1, '2002-06-19 15:22:19'),
      ('test2@testdomain.com', 2, '2002-06-18 14:23:47'),
      ('test3@testdomain.com', 1, '2002-05-19 22:17:32');
--#
-- source: t/distinct.test:275
INSERT INTO t2(infoID, shipcode) VALUES
      (1, 'Z001'),
      (2, 'R002');
--#
-- source: t/distinct.test:280
SELECT DISTINCTROW email, shipcode FROM t1, t2 WHERE t1.infoID=t2.infoID;
--#
-- source: t/distinct.test:282
SELECT DISTINCTROW email FROM t1 ORDER BY dateentered DESC;
--#
-- source: t/distinct.test:283
SELECT DISTINCTROW email, shipcode FROM t1, t2 WHERE t1.infoID=t2.infoID ORDER BY dateentered DESC;
--#
-- source: t/distinct.test:291
CREATE TABLE t1 (privatemessageid int(10) unsigned NOT NULL auto_increment,  folderid smallint(6) NOT NULL default '0',  userid int(10) unsigned NOT NULL default '0',  touserid int(10) unsigned NOT NULL default '0',  fromuserid int(10) unsigned NOT NULL default '0',  title varchar(250) NOT NULL default '',  message mediumtext NOT NULL,  dateline int(10) unsigned NOT NULL default '0',  showsignature smallint(6) NOT NULL default '0',  iconid smallint(5) unsigned NOT NULL default '0',  messageread smallint(6) NOT NULL default '0',  readtime int(10) unsigned NOT NULL default '0',  receipt smallint(6) unsigned NOT NULL default '0',  deleteprompt smallint(6) unsigned NOT NULL default '0',  multiplerecipients smallint(6) unsigned NOT NULL default '0',  PRIMARY KEY  (privatemessageid),  KEY userid (userid)) ENGINE=MyISAM;
--#
-- source: t/distinct.test:292
INSERT INTO t1 VALUES (128,0,33,33,8,':D','',996121863,1,0,2,996122850,2,0,0);
--#
-- source: t/distinct.test:293
CREATE TABLE t2 (userid int(10) unsigned NOT NULL auto_increment,  usergroupid smallint(5) unsigned NOT NULL default '0',  username varchar(50) NOT NULL default '',  password varchar(50) NOT NULL default '',  email varchar(50) NOT NULL default '',  styleid smallint(5) unsigned NOT NULL default '0',  parentemail varchar(50) NOT NULL default '',  coppauser smallint(6) NOT NULL default '0',  homepage varchar(100) NOT NULL default '',  icq varchar(20) NOT NULL default '',  aim varchar(20) NOT NULL default '',  yahoo varchar(20) NOT NULL default '',  signature mediumtext NOT NULL,  adminemail smallint(6) NOT NULL default '0',  showemail smallint(6) NOT NULL default '0',  invisible smallint(6) NOT NULL default '0',  usertitle varchar(250) NOT NULL default '',  customtitle smallint(6) NOT NULL default '0',  joindate int(10) unsigned NOT NULL default '0',  cookieuser smallint(6) NOT NULL default '0',  daysprune smallint(6) NOT NULL default '0',  lastvisit int(10) unsigned NOT NULL default '0',  lastactivity int(10) unsigned NOT NULL default '0',  lastpost int(10) unsigned NOT NULL default '0',  posts smallint(5) unsigned NOT NULL default '0',  timezoneoffset varchar(4) NOT NULL default '',  emailnotification smallint(6) NOT NULL default '0',  buddylist mediumtext NOT NULL,  ignorelist mediumtext NOT NULL,  pmfolders mediumtext NOT NULL,  receivepm smallint(6) NOT NULL default '0',  emailonpm smallint(6) NOT NULL default '0',  pmpopup smallint(6) NOT NULL default '0',  avatarid smallint(6) NOT NULL default '0',  avatarrevision int(6) unsigned NOT NULL default '0',  options smallint(6) NOT NULL default '15',  birthday date NOT NULL default '0000-00-00',  maxposts smallint(6) NOT NULL default '-1',  startofweek smallint(6) NOT NULL default '1',  ipaddress varchar(20) NOT NULL default '',  referrerid int(10) unsigned NOT NULL default '0',  nosessionhash smallint(6) NOT NULL default '0',  autorefresh smallint(6) NOT NULL default '-1',  messagepopup tinyint(2) NOT NULL default '0',  inforum smallint(5) unsigned NOT NULL default '0',  ratenum smallint(5) unsigned NOT NULL default '0',  ratetotal smallint(5) unsigned NOT NULL default '0',  allowrate smallint(5) unsigned NOT NULL default '1',  PRIMARY KEY  (userid),  KEY usergroupid (usergroupid),  KEY username (username),  KEY inforum (inforum)) ENGINE=MyISAM;
--#
-- source: t/distinct.test:294
INSERT INTO t2 VALUES (33,6,'Kevin','0','kevin@stileproject.com',1,'',0,'http://www.stileproject.com','','','','',1,1,0,'Administrator',0,996120694,1,-1,1030996168,1031027028,1030599436,36,'-6',0,'','','',1,0,1,0,0,15,'0000-00-00',-1,1,'64.0.0.0',0,1,-1,0,0,4,19,1);
--#
-- source: t/distinct.test:295
SELECT DISTINCT t1.*, t2.* FROM t1 LEFT JOIN t2 ON (t2.userid = t1.touserid);
--#
-- source: t/distinct.test:302
CREATE TABLE t1 (a int primary key, b int, c int);
--#
-- source: t/distinct.test:303
INSERT t1 VALUES (1,2,3);
--#
-- source: t/distinct.test:304
CREATE TABLE t2 (a int primary key, b int, c int);
--#
-- source: t/distinct.test:305
INSERT t2 VALUES (3,4,5);
--#
-- source: t/distinct.test:307
SELECT DISTINCT t1.a, t2.b FROM t1, t2 WHERE t1.a=1 ORDER BY t2.c;
--#
-- source: t/distinct.test:315
CREATE table t1 (  `id` int(11) NOT NULL auto_increment,  `name` varchar(50) NOT NULL default '',  PRIMARY KEY  (`id`)) ENGINE=MyISAM AUTO_INCREMENT=3 ;
--#
-- source: t/distinct.test:316
INSERT INTO t1 VALUES (1, 'aaaaa');
--#
-- source: t/distinct.test:317
INSERT INTO t1 VALUES (3, 'aaaaa');
--#
-- source: t/distinct.test:318
INSERT INTO t1 VALUES (2, 'eeeeeee');
--#
-- source: t/distinct.test:319
select distinct left(name,1) as name from t1;
--#
-- source: t/distinct.test:335
INSERT INTO t1 (ID, NAME, LINK_ID) VALUES (1,'Mike',0);
--#
-- source: t/distinct.test:336
INSERT INTO t1 (ID, NAME, LINK_ID) VALUES (2,'Jack',0);
--#
-- source: t/distinct.test:337
INSERT INTO t1 (ID, NAME, LINK_ID) VALUES (3,'Bill',0);
--#
-- source: t/distinct.test:360
CREATE TABLE t1 (
  html varchar(5) default NULL,
  rin int(11) default '0',
  rout int(11) default '0'
) ENGINE=MyISAM;
--#
-- source: t/distinct.test:366
INSERT INTO t1 VALUES ('1',1,0);
--#
-- source: t/distinct.test:368
SELECT DISTINCT html,SUM(rout)/(SUM(rin)+1) as 'prod' FROM t1 GROUP BY rin;
--#
-- source: t/distinct.test:377
INSERT INTO t1 VALUES (1),(2),(3),(4),(5);
--#
-- source: t/distinct.test:378
SELECT DISTINCT a, 1 FROM t1;
--#
-- source: t/distinct.test:379
SELECT DISTINCT 1, a FROM t1;
--#
-- source: t/distinct.test:381
CREATE TABLE t2 (a int, b int);
--#
-- source: t/distinct.test:382
INSERT INTO t2 VALUES (1,1),(2,2),(2,3),(2,4),(3,5);
--#
-- source: t/distinct.test:383
SELECT DISTINCT a, b, 2 FROM t2;
--#
-- source: t/distinct.test:384
SELECT DISTINCT 2, a, b FROM t2;
--#
-- source: t/distinct.test:385
SELECT DISTINCT a, 2, b FROM t2;
--#
-- source: t/distinct.test:392
CREATE TABLE t1(a INT PRIMARY KEY, b INT);
--#
-- source: t/distinct.test:393
INSERT INTO t1 VALUES (1,1), (2,1), (3,1);
--#
-- source: t/distinct.test:395
EXPLAIN SELECT DISTINCT a FROM t1;
--#
-- source: t/distinct.test:396
EXPLAIN SELECT DISTINCT a,b FROM t1;
--#
-- source: t/distinct.test:397
EXPLAIN SELECT DISTINCT t1_1.a, t1_1.b FROM t1 t1_1, t1 t1_2;
--#
-- source: t/distinct.test:398
EXPLAIN SELECT DISTINCT t1_1.a, t1_1.b FROM t1 t1_1, t1 t1_2
  WHERE t1_1.a = t1_2.a;
--#
-- source: t/distinct.test:400
EXPLAIN SELECT a FROM t1 GROUP BY a;
--#
-- source: t/distinct.test:401
EXPLAIN SELECT a,b FROM t1 GROUP BY a,b;
--#
-- source: t/distinct.test:402
EXPLAIN SELECT DISTINCT a,b FROM t1 GROUP BY a,b;
--#
-- source: t/distinct.test:404
CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT, 
                PRIMARY KEY (a,b));
--#
-- source: t/distinct.test:406
INSERT INTO t2 VALUES (1,1,1,50), (1,2,3,40), (2,1,3,4);
--#
-- source: t/distinct.test:408
EXPLAIN SELECT DISTINCT a FROM t2;
--#
-- source: t/distinct.test:409
EXPLAIN SELECT DISTINCT a,a FROM t2;
--#
-- source: t/distinct.test:410
EXPLAIN SELECT DISTINCT b,a FROM t2;
--#
-- source: t/distinct.test:411
EXPLAIN SELECT DISTINCT a,c FROM t2;
--#
-- source: t/distinct.test:412
EXPLAIN SELECT DISTINCT c,a,b FROM t2;
--#
-- source: t/distinct.test:415
EXPLAIN SELECT DISTINCT a,b,d FROM t2 GROUP BY c,b,d;
--#
-- source: t/distinct.test:418
CREATE UNIQUE INDEX c_b_unq ON t2 (c,b);
--#
-- source: t/distinct.test:426
create table t1 (id int, dsc varchar(50));
--#
-- source: t/distinct.test:427
insert into t1 values (1, "line number one"), (2, "line number two"), (3, "line number three");
--#
-- source: t/distinct.test:428
select distinct id, IFNULL(dsc, '-') from t1;
--#
-- source: t/distinct.test:434
CREATE TABLE t1 (a int primary key, b int);
--#
-- source: t/distinct.test:436
INSERT INTO t1 (a,b) values (1,1), (2,3), (3,2);
--#
-- source: t/distinct.test:438
explain SELECT DISTINCT a, b FROM t1 ORDER BY b;
--#
-- source: t/distinct.test:439
SELECT DISTINCT a, b FROM t1 ORDER BY b;
--#
-- source: t/distinct.test:448
CREATE TABLE t1 (
  ID int(11) NOT NULL auto_increment,
  x varchar(20) default NULL,
  y decimal(10,0) default NULL,
  PRIMARY KEY  (ID),
  KEY (y)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: t/distinct.test:456
INSERT INTO t1 VALUES
(1,'ba','-1'),
(2,'ba','1150'),
(306,'ba','-1'),
(307,'ba','1150'),
(611,'ba','-1'),
(612,'ba','1150');
--#
-- source: t/distinct.test:464
select count(distinct x,y) from t1;
--#
-- source: t/distinct.test:465
select count(distinct concat(x,y)) from t1;
--#
-- source: t/distinct.test:471
CREATE TABLE t1 (a INT, b INT, PRIMARY KEY (a,b));
--#
-- source: t/distinct.test:473
INSERT INTO t1 VALUES (1, 101);
--#
-- source: t/distinct.test:474
INSERT INTO t1 SELECT a + 1, a + 101 FROM t1;
--#
-- source: t/distinct.test:475
INSERT INTO t1 SELECT a + 2, a + 102 FROM t1;
--#
-- source: t/distinct.test:476
INSERT INTO t1 SELECT a + 4, a + 104 FROM t1;
--#
-- source: t/distinct.test:477
INSERT INTO t1 SELECT a + 8, a + 108 FROM t1;
--#
-- source: t/distinct.test:479
EXPLAIN SELECT DISTINCT a,a FROM t1 WHERE b < 12 ORDER BY a;
--#
-- source: t/distinct.test:480
SELECT DISTINCT a,a FROM t1 WHERE b < 12 ORDER BY a;
--#
-- source: t/distinct.test:489
CREATE TABLE t1 (id INT NOT NULL, fruit_id INT NOT NULL, fruit_name varchar(20)
default NULL);
--#
-- source: t/distinct.test:492
INSERT INTO t1 VALUES (1,1,'ORANGE');
--#
-- source: t/distinct.test:493
INSERT INTO t1 VALUES (2,2,'APPLE');
--#
-- source: t/distinct.test:494
INSERT INTO t1 VALUES (3,2,'APPLE');
--#
-- source: t/distinct.test:495
INSERT INTO t1 VALUES (4,3,'PEAR');
--#
-- source: t/distinct.test:497
SELECT DISTINCT fruit_id, fruit_name INTO @v1, @v2 FROM t1 WHERE fruit_name = 
'APPLE';
--#
-- source: t/distinct.test:499
SELECT @v1, @v2;
--#
-- source: t/distinct.test:501
SELECT DISTINCT fruit_id, fruit_name INTO @v3, @v4 FROM t1 GROUP BY fruit_id, 
fruit_name HAVING fruit_name = 'APPLE';
--#
-- source: t/distinct.test:503
SELECT @v3, @v4;
--#
-- source: t/distinct.test:505
SELECT DISTINCT @v5:= fruit_id, @v6:= fruit_name INTO @v7, @v8 FROM t1 WHERE 
fruit_name = 'APPLE';
--#
-- source: t/distinct.test:507
SELECT @v5, @v6, @v7, @v8;
--#
-- source: t/distinct.test:509
SELECT DISTINCT @v5 + fruit_id, CONCAT(@v6, fruit_name) INTO @v9, @v10 FROM t1 
WHERE fruit_name = 'APPLE';
--#
-- source: t/distinct.test:511
SELECT @v5, @v6, @v7, @v8, @v9, @v10;
--#
-- source: t/distinct.test:513
SELECT DISTINCT @v11:= @v5 + fruit_id, @v12:= CONCAT(@v6, fruit_name) INTO 
@v13, @v14 FROM t1 WHERE fruit_name = 'APPLE';
--#
-- source: t/distinct.test:515
SELECT @v11, @v12, @v13, @v14;
--#
-- source: t/distinct.test:517
SELECT DISTINCT @v13, @v14 INTO @v15, @v16 FROM t1 WHERE fruit_name = 'APPLE';
--#
-- source: t/distinct.test:518
SELECT @v15, @v16;
--#
-- source: t/distinct.test:520
SELECT DISTINCT 2 + 2, 'Bob' INTO @v17, @v18 FROM t1 WHERE fruit_name = 
'APPLE';
--#
-- source: t/distinct.test:522
SELECT @v17, @v18;
--#
-- source: t/distinct.test:528
CREATE TABLE t2 (fruit_id INT NOT NULL, fruit_name varchar(20)
default NULL);
--#
-- source: t/distinct.test:542
SELECT @v19, @v20;
--#
-- source: t/distinct.test:551
INSERT INTO t1 VALUES('A'), (0);
--#
-- source: t/distinct.test:552
SELECT a FROM t1 WHERE a=0;
--#
-- source: t/distinct.test:554
SELECT DISTINCT a FROM t1 WHERE a=0;
--#
-- source: t/distinct.test:556
CREATE TABLE t1 (a DATE);
--#
-- source: t/distinct.test:557
INSERT INTO t1 VALUES ('1972-07-29'), ('1972-02-06');
--#
-- source: t/distinct.test:559
EXPLAIN SELECT (SELECT DISTINCT a FROM t1 WHERE a = '2002-08-03');
--#
-- source: t/distinct.test:560
EXPLAIN SELECT (SELECT DISTINCT ADDDATE(a,1) FROM t1
                WHERE ADDDATE(a,1) = '2002-08-03');
--#
-- source: t/distinct.test:562
CREATE TABLE t2 (a CHAR(5) CHARACTER SET latin1 COLLATE latin1_general_ci);
--#
-- source: t/distinct.test:563
INSERT INTO t2 VALUES (0xf6);
--#
-- source: t/distinct.test:564
INSERT INTO t2 VALUES ('oe');
--#
-- source: t/distinct.test:566
SELECT COUNT(*) FROM (SELECT DISTINCT a FROM t2) dt;
--#
-- source: t/distinct.test:569
SELECT COUNT(*) FROM 
  (SELECT DISTINCT a FROM t2 WHERE a='oe' COLLATE latin1_german2_ci) dt;
--#
-- source: t/distinct.test:577
CREATE TABLE t1 (a INT, UNIQUE (a));
--#
-- source: t/distinct.test:578
INSERT INTO t1 VALUES (4),(null),(2),(1),(null),(3);
--#
-- source: t/distinct.test:582
SELECT DISTINCT a FROM t1;
--#
-- source: t/distinct.test:585
SELECT a FROM t1 GROUP BY a;
--#
-- source: t/distinct.test:594
CREATE TABLE t1 (a INT, b INT);
--#
-- source: t/distinct.test:595
INSERT INTO t1 VALUES(1,1),(1,2),(1,3);
--#
-- source: t/distinct.test:596
SELECT DISTINCT a, b FROM t1;
--#
-- source: t/distinct.test:597
SELECT DISTINCT a, a, b FROM t1;
--#
-- source: t/distinct.test:605
CREATE TABLE t1(a INT, b INT, c INT, d INT, e INT,
                PRIMARY KEY(a,b,c,d,e),
                KEY(a,b,d,c)
);
--#
-- source: t/distinct.test:610
INSERT IGNORE INTO t1(a, b, c) VALUES (1, 1, 1),
                                      (1, 1, 2),
                                      (1, 1, 3),
                                      (1, 2, 1),
                                      (1, 2, 2),
                                      (1, 2, 3);
--#
-- source: t/distinct.test:618
EXPLAIN SELECT DISTINCT a, b, d, c FROM t1;
--#
-- source: t/distinct.test:620
SELECT DISTINCT a, b, d, c FROM t1;
--#
-- source: t/distinct.test:638
CREATE TABLE t1(c1 int, c2 VARCHAR(20));
--#
-- source: t/distinct.test:639
INSERT INTO t1 VALUES (1, '1'), (1, '1'), (2, '2'), (3, '1'), (3, '1'), (4, '4');
--#
-- source: t/distinct.test:642
INSERT INTO t1 SELECT 5 + 10000 * RAND(), '5' FROM t1;
--#
-- source: t/distinct.test:654
SELECT c1, c2, COUNT(*) FROM t1 GROUP BY c1 LIMIT 4;
--#
-- source: t/distinct.test:660
SELECT DISTINCT c2 FROM t1 GROUP BY c1 HAVING COUNT(*) > 1;
--#
-- source: t/distinct.test:676
CREATE TABLE t1 (a INT(1), b INT(1));
--#
-- source: t/distinct.test:677
INSERT INTO t1 VALUES (1111, 2222), (3333, 4444);
--#
-- source: t/distinct.test:678
SELECT DISTINCT CONCAT(a,b) AS c FROM t1 ORDER BY 1;
--#
-- source: t/distinct.test:690
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8);
--#
-- source: t/distinct.test:691
INSERT INTO t1 SELECT a+8 FROM t1;
--#
-- source: t/distinct.test:692
INSERT INTO t1 SELECT a+16 FROM t1;
--#
-- source: t/distinct.test:693
INSERT INTO t1 SELECT a+32 FROM t1;
--#
-- source: t/distinct.test:694
INSERT INTO t1 SELECT a+64 FROM t1;
--#
-- source: t/distinct.test:696
SELECT COUNT(DISTINCT a) FROM t1;
--#
-- source: t/distinct.test:697
SELECT COUNT(DISTINCT (a+0)) FROM t1;
--#
-- source: t/distinct.test:700
create table tb(
id int auto_increment primary key,
v varchar(32))
engine=myisam charset=gbk;
--#
-- source: t/distinct.test:704
insert into tb(v) values("aaa");
--#
-- source: t/distinct.test:705
insert into tb(v) (select v from tb);
--#
-- source: t/distinct.test:712
update tb set v=concat(v, id);
--#
-- source: t/distinct.test:713
select count(distinct case when id<=64 then id end) from tb;
--#
-- source: t/distinct.test:714
select count(distinct case when id<=63 then id end) from tb;
--#
-- source: t/distinct.test:715
drop table tb;
--#
-- source: t/distinct.test:726
CREATE TABLE t1 (
  a INT,
  b INT NOT NULL
);
--#
-- source: t/distinct.test:730
INSERT INTO t1 VALUES (1,2), (3,3);
--#
-- source: t/distinct.test:736
SELECT DISTINCT subselect.b
FROM t1 LEFT JOIN 
     (SELECT it_b.* FROM t1 as it_a LEFT JOIN t1 as it_b ON true) AS subselect 
     ON t1.a = subselect.b
;
