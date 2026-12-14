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
-- source: t/ctype_latin1.test:27
INSERT INTO t1 VALUES (0x40),(0x41),(0x42),(0x43),(0x44),(0x45),(0x46),(0x47);
--#
-- source: t/ctype_latin1.test:28
INSERT INTO t1 VALUES (0x48),(0x49),(0x4A),(0x4B),(0x4C),(0x4D),(0x4E),(0x4F);
--#
-- source: t/ctype_latin1.test:29
INSERT INTO t1 VALUES (0x50),(0x51),(0x52),(0x53),(0x54),(0x55),(0x56),(0x57);
--#
-- source: t/ctype_latin1.test:30
INSERT INTO t1 VALUES (0x58),(0x59),(0x5A),(0x5B),(0x5C),(0x5D),(0x5E),(0x5F);
--#
-- source: t/ctype_latin1.test:31
INSERT INTO t1 VALUES (0x60),(0x61),(0x62),(0x63),(0x64),(0x65),(0x66),(0x67);
--#
-- source: t/ctype_latin1.test:32
INSERT INTO t1 VALUES (0x68),(0x69),(0x6A),(0x6B),(0x6C),(0x6D),(0x6E),(0x6F);
--#
-- source: t/ctype_latin1.test:33
INSERT INTO t1 VALUES (0x70),(0x71),(0x72),(0x73),(0x74),(0x75),(0x76),(0x77);
--#
-- source: t/ctype_latin1.test:34
INSERT INTO t1 VALUES (0x78),(0x79),(0x7A),(0x7B),(0x7C),(0x7D),(0x7E),(0x7F);
--#
-- source: t/ctype_latin1.test:35
INSERT INTO t1 VALUES (0x80),(0x81),(0x82),(0x83),(0x84),(0x85),(0x86),(0x87);
--#
-- source: t/ctype_latin1.test:36
INSERT INTO t1 VALUES (0x88),(0x89),(0x8A),(0x8B),(0x8C),(0x8D),(0x8E),(0x8F);
--#
-- source: t/ctype_latin1.test:37
INSERT INTO t1 VALUES (0x90),(0x91),(0x92),(0x93),(0x94),(0x95),(0x96),(0x97);
--#
-- source: t/ctype_latin1.test:38
INSERT INTO t1 VALUES (0x98),(0x99),(0x9A),(0x9B),(0x9C),(0x9D),(0x9E),(0x9F);
--#
-- source: t/ctype_latin1.test:39
INSERT INTO t1 VALUES (0xA0),(0xA1),(0xA2),(0xA3),(0xA4),(0xA5),(0xA6),(0xA7);
--#
-- source: t/ctype_latin1.test:40
INSERT INTO t1 VALUES (0xA8),(0xA9),(0xAA),(0xAB),(0xAC),(0xAD),(0xAE),(0xAF);
--#
-- source: t/ctype_latin1.test:41
INSERT INTO t1 VALUES (0xB0),(0xB1),(0xB2),(0xB3),(0xB4),(0xB5),(0xB6),(0xB7);
--#
-- source: t/ctype_latin1.test:42
INSERT INTO t1 VALUES (0xB8),(0xB9),(0xBA),(0xBB),(0xBC),(0xBD),(0xBE),(0xBF);
--#
-- source: t/ctype_latin1.test:43
INSERT INTO t1 VALUES (0xC0),(0xC1),(0xC2),(0xC3),(0xC4),(0xC5),(0xC6),(0xC7);
--#
-- source: t/ctype_latin1.test:44
INSERT INTO t1 VALUES (0xC8),(0xC9),(0xCA),(0xCB),(0xCC),(0xCD),(0xCE),(0xCF);
--#
-- source: t/ctype_latin1.test:45
INSERT INTO t1 VALUES (0xD0),(0xD1),(0xD2),(0xD3),(0xD4),(0xD5),(0xD6),(0xD7);
--#
-- source: t/ctype_latin1.test:46
INSERT INTO t1 VALUES (0xD8),(0xD9),(0xDA),(0xDB),(0xDC),(0xDD),(0xDE),(0xDF);
--#
-- source: t/ctype_latin1.test:47
INSERT INTO t1 VALUES (0xE0),(0xE1),(0xE2),(0xE3),(0xE4),(0xE5),(0xE6),(0xE7);
--#
-- source: t/ctype_latin1.test:48
INSERT INTO t1 VALUES (0xE8),(0xE9),(0xEA),(0xEB),(0xEC),(0xED),(0xEE),(0xEF);
--#
-- source: t/ctype_latin1.test:49
INSERT INTO t1 VALUES (0xF0),(0xF1),(0xF2),(0xF3),(0xF4),(0xF5),(0xF6),(0xF7);
--#
-- source: t/ctype_latin1.test:50
INSERT INTO t1 VALUES (0xF8),(0xF9),(0xFA),(0xFB),(0xFC),(0xFD),(0xFE),(0xFF);
--#
-- source: t/ctype_latin1.test:82
select 'a' regexp 'A' collate latin1_general_ci;
--#
-- source: t/ctype_latin1.test:83
select 'a' regexp 'A' collate latin1_general_cs;
--#
-- source: t/ctype_latin1.test:84
select 'a' regexp 'A' collate latin1_bin;
--#
-- source: t/ctype_latin1.test:87
SET collation_connection='latin1_swedish_ci';
--#
-- source: t/ctype_latin1.test:90
SET collation_connection='latin1_bin';
--#
-- source: t/ctype_latin1.test:139
SELECT '' LIKE '' ESCAPE EXPORT_SET(1, 1, 1, 1, '');
--#
-- source: t/ctype_latin1.test:150
set @@collation_connection=latin1_swedish_ci;
--#
-- source: t/ctype_latin1.test:154
set @@collation_connection=latin1_bin;
--#
-- source: t/ctype_latin1.test:158
set @@collation_connection=latin1_general_cs;
--#
-- source: t/ctype_latin1_de.test:12
set @@collation_connection=latin1_german2_ci;
--#
-- source: t/ctype_latin1_de.test:14
select @@collation_connection;
--#
-- source: t/ctype_latin1_de.test:20
create table t1 (a char (20) not null, b int not null primary key auto_increment, index (a,b));
--#
-- source: t/ctype_latin1_de.test:27
select a,b from t1 order by a,b;
--#
-- source: t/ctype_latin1_de.test:28
select a,b from t1 order by upper(a),b;
--#
-- source: t/ctype_latin1_de.test:29
select a from t1 order by a desc,b;
--#
-- source: t/ctype_latin1_de.test:38
select * from t1 where a like "%U%";
--#
-- source: t/ctype_latin1_de.test:40
select * from t1 where a like "%ss%";
--#
-- source: t/ctype_latin1_de.test:69
create table t1 (word varchar(255) not null, word2 varchar(255) not null default '', index(word));
--#
-- source: t/ctype_latin1_de.test:71
insert into t1 (word) values ('ss'),(0xDF),(0xE4),('ae');
--#
-- source: t/ctype_latin1_de.test:72
update t1 set word2=word;
--#
-- source: t/ctype_latin1_de.test:74
select word, word=cast(0xdf AS CHAR) as t from t1 having t > 0;
--#
-- source: t/ctype_latin1_de.test:76
select * from t1 where word=CAST(0xDF as CHAR);
--#
-- source: t/ctype_latin1_de.test:78
select * from t1 where word2=CAST(0xDF as CHAR);
--#
-- source: t/ctype_latin1_de.test:79
select * from t1 where word='ae';
--#
-- source: t/ctype_latin1_de.test:80
select * from t1 where word= 0xe4 or word=CAST(0xe4 as CHAR);
--#
-- source: t/ctype_latin1_de.test:82
select * from t1 where word between CAST(0xDF AS CHAR) and CAST(0xDF AS CHAR);
--#
-- source: t/ctype_latin1_de.test:83
select * from t1 where word like 'ae';
--#
-- source: t/ctype_latin1_de.test:84
select * from t1 where word like 'AE';
--#
-- source: t/ctype_latin1_de.test:86
select * from t1 where word like CAST(0xDF as CHAR);
--#
-- source: t/ctype_latin1_de.test:92
CREATE TABLE t1 (
  autor varchar(80) NOT NULL default '',
  PRIMARY KEY  (autor)
);
--#
-- source: t/ctype_latin1_de.test:96
INSERT INTO t1 VALUES ('Powell, B.'),('Powell, Bud.'),('Powell, L. H.'),('Power, H.'),
('Poynter, M. A. L. Lane'),('Poynting, J. H. und J. J. Thomson.'),('Pozzi, S(amuel-Jean).'),
('Pozzi, Samuel-Jean.'),('Pozzo, A.'),('Pozzoli, Serge.');
--#
-- source: t/ctype_latin1_de.test:99
SELECT * FROM t1 WHERE autor LIKE 'Poz%' ORDER BY autor;
--#
-- source: t/ctype_latin1_de.test:106
CREATE TABLE t1 (
s1 CHAR(5) CHARACTER SET latin1 COLLATE latin1_german2_ci
);
--#
-- source: t/ctype_latin1_de.test:111
INSERT INTO t1 VALUES ('ue');
--#
-- source: t/ctype_latin1_de.test:112
SELECT DISTINCT s1 FROM t1;
--#
-- source: t/ctype_latin1_de.test:113
SELECT s1,COUNT(*) FROM t1 GROUP BY s1;
--#
-- source: t/ctype_latin1_de.test:114
SELECT COUNT(DISTINCT s1) FROM t1;
--#
-- source: t/ctype_latin1_de.test:126
create table t1 (s1 char(5) character set latin1 collate latin1_german2_ci);
--#
-- source: t/ctype_latin1_de.test:127
insert into t1 values (0xf6)  ;
--#
-- source: t/ctype_latin1_de.test:128
select * from t1 where length(s1)=1 and s1='oe';
--#
-- source: t/ctype_latin1_de.test:151
select hex(weight_string('S'));
--#
-- source: t/ctype_latin1_de.test:152
select hex(weight_string('s'));
--#
-- source: t/ctype_latin1_de_myisam.test:26
create table t1 (a varchar(10), key(a), fulltext (a)) engine=myisam;
--#
-- source: t/ctype_latin1_de_myisam.test:27
insert into t1 values ("a"),("abc"),("abcd"),("hello"),("test");
--#
-- source: t/ctype_latin1_de_myisam.test:28
select * from t1 where a like "abc%";
--#
-- source: t/ctype_latin1_de_myisam.test:29
select * from t1 where a like "test%";
--#
-- source: t/ctype_latin1_de_myisam.test:30
select * from t1 where a like "te_t";
--#
-- source: t/ctype_latin1_de_myisam.test:42
CREATE TABLE t1 (
  col1 varchar(255) NOT NULL default ''
) ENGINE=MyISAM DEFAULT CHARSET=latin1 collate latin1_german2_ci;
--#
-- source: t/ctype_latin1_de_myisam.test:46
ALTER TABLE t1 ADD KEY ifword(col1);
--#
-- source: t/ctype_latin2.test:9
SET NAMES latin2;
--#
-- source: t/ctype_latin2.test:10
CREATE TABLE t1 (a char(1) character set latin2);
--#
-- source: t/ctype_latin2.test:43
SELECT hex(a) ha, hex(lower(a)) hl, hex(upper(a)) hu
from t1 order by ha;
--#
-- source: t/ctype_latin2.test:66
set names latin2;
--#
-- source: t/ctype_latin2.test:69
set collation_connection=latin2_bin;
--#
-- source: t/ctype_latin2_ch.test:14
select 'A' = 'a' collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:15
create table t1 (
    id  int(5) not null,    
    tt  char(255) not null
) character set latin2 collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:19
insert into t1 values (1,'Aa');
--#
-- source: t/ctype_latin2_ch.test:20
insert into t1 values (2,'Aas');
--#
-- source: t/ctype_latin2_ch.test:22
select * from t1 where tt like 'Aa%';
--#
-- source: t/ctype_latin2_ch.test:23
select * from t1 ignore index (primary) where tt like 'Aa%';
--#
-- source: t/ctype_latin2_ch.test:24
select * from t1 where tt like '%Aa%';
--#
-- source: t/ctype_latin2_ch.test:25
select * from t1 where tt like 'AA%';
--#
-- source: t/ctype_latin2_ch.test:26
select * from t1 ignore index (primary) where tt like 'AA%';
--#
-- source: t/ctype_latin2_ch.test:27
select * from t1 where tt like '%AA%';
--#
-- source: t/ctype_latin2_ch.test:33
set names latin2 collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:44
create table t1 (
  a varchar(2) character set latin2 collate latin2_czech_cs,
  primary key(a)
);
--#
-- source: t/ctype_latin2_ch.test:48
insert into t1 set a=0x5ff;
--#
-- source: t/ctype_latin2_ch.test:49
insert into t1 set a=0xff;
--#
-- source: t/ctype_latin2_ch.test:57
create table t1 (
  ch varchar(1),
  name varchar(64)
) character set latin2 collate latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:62
insert into t1 values (0x6F,'LATIN SMALL LETTER O');
--#
-- source: t/ctype_latin2_ch.test:63
insert into t1 values (0xF3,'LATIN SMALL LETTER O WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:64
insert into t1 values (0xF4,'LATIN SMALL LETTER O WITH CIRCUMFLEX');
--#
-- source: t/ctype_latin2_ch.test:65
insert into t1 values (0xF6,'LATIN SMALL LETTER O WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:66
insert into t1 values (0xF5,'LATIN SMALL LETTER O WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:67
insert into t1 values (0x4F,'LATIN CAPITAL LETTER O');
--#
-- source: t/ctype_latin2_ch.test:68
insert into t1 values (0xD3,'LATIN CAPITAL LETTER O WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:69
insert into t1 values (0xD4,'LATIN CAPITAL LETTER O WITH CURCUMFLEX');
--#
-- source: t/ctype_latin2_ch.test:70
insert into t1 values (0xD6,'LATIN CAPITAL LETTER O WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:71
insert into t1 values (0xD5,'LATIN CAPITAL LETTER O WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:73
insert into t1 values (0x75,'LATIN SMALL LETTER U');
--#
-- source: t/ctype_latin2_ch.test:74
insert into t1 values (0xFA,'LATIN SMALL LETTER U WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:75
insert into t1 values (0xF9,'LATIN SMALL LETTER U WITH RING ABOVE');
--#
-- source: t/ctype_latin2_ch.test:76
insert into t1 values (0xFC,'LATIN SMALL LETTER U WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:77
insert into t1 values (0xFB,'LATIN SMALL LETTER U WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:78
insert into t1 values (0x55,'LATIN CAPITAL LETTER U');
--#
-- source: t/ctype_latin2_ch.test:79
insert into t1 values (0xDA,'LATIN CAPITAL LETTER U WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:80
insert into t1 values (0xD9,'LATIN CAPITAL LETTER U WITH RING ABOVE');
--#
-- source: t/ctype_latin2_ch.test:81
insert into t1 values (0xDC,'LATIN CAPITAL LETTER U WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:82
insert into t1 values (0xDB,'LATIN CAPITAL LETTER U WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:83
select hex(weight_string(ch)) w, name from t1 order by ch;
--#
-- source: t/ctype_latin2_ch.test:99
insert into t1 values (0x75,'LATIN _SMALL_ LETTER U');
--#
-- source: t/ctype_latin2_ch.test:100
insert into t1 values (0xFA,'LATIN _SMALL_ LETTER U WITH ACUTE');
--#
-- source: t/ctype_latin2_ch.test:101
insert into t1 values (0xF9,'LATIN _SMALL_ LETTER U WITH RING ABOVE');
--#
-- source: t/ctype_latin2_ch.test:102
insert into t1 values (0xFC,'LATIN _SMALL_ LETTER U WITH DIAERESIS');
--#
-- source: t/ctype_latin2_ch.test:103
insert into t1 values (0xFB,'LATIN _SMALL_ LETTER U WITH DOUBLE ACUTE');
--#
-- source: t/ctype_latin2_ch.test:106
alter table t1 modify ch char(1), modify name char(64);
--#
-- source: t/ctype_latin2_ch.test:110
select hex(weight_string(ch)) w, name from t1 order by concat(ch);
--#
-- source: t/ctype_latin2_ch.test:114
CREATE TABLE t1 ENGINE=INNODB AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch.test:116
INSERT INTO t1 VALUES ('x'),('y'),('z'),('X'),('Y'),('Z');
--#
-- source: t/ctype_latin2_ch.test:117
SELECT * FROM t1 GROUP BY s1;
--#
-- source: t/ctype_latin2_ch.test:118
SELECT * FROM t1 ORDER BY s1;
--#
-- source: t/ctype_latin2_ch.test:119
CREATE INDEX i1 ON t1 (s1);
--#
-- source: t/ctype_latin2_ch.test:126
CREATE TABLE t1 ENGINE=FALCON AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch.test:127
SET sql_mode=DEFAULT;
--#
-- source: t/ctype_latin2_ch.test:139
CREATE TABLE t1 ENGINE=MARIA AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch.test:155
CREATE TABLE t2(colours SET('red','blue','yellow'))CHARACTER SET latin2 COLLATE
latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:157
CREATE TABLE t1(continent ENUM('Asia', 'Europe','Africa','Antartica'))CHARACTER SET latin2
COLLATE latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch.test:159
INSERT INTO t1 VALUES('Asia');
--#
-- source: t/ctype_latin2_ch.test:160
INSERT INTO t2 VALUES('blue');
--#
-- source: t/ctype_latin2_ch_myisam.test:9
SET collation_connection=latin2_czech_cs;
--#
-- source: t/ctype_latin2_ch_myisam.test:10
CREATE TABLE t1 ENGINE=MYISAM AS SELECT repeat('a', 5) AS s1 LIMIT 0;
--#
-- source: t/ctype_latin2_ch_myisam.test:25
CREATE TABLE `t1` (
  `ID` smallint(5) unsigned zerofill NOT NULL AUTO_INCREMENT,
  `Post` enum('','B','O','Z','U') COLLATE latin2_czech_cs DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=MyISAM AUTO_INCREMENT=135 DEFAULT CHARSET=latin2;
--#
-- source: t/ctype_latin2_ch_myisam.test:31
INSERT INTO t1 (ID,Post) VALUES (00041,'');
--#
-- source: t/ctype_latin2_ch_myisam.test:32
SELECT ID, Post, HEX(WEIGHT_STRING(Post)) FROM t1;
--#
-- source: t/ctype_ldml.test:11
show variables like 'character_sets_dir%';
--#
-- source: t/ctype_ldml.test:13
show collation like 'utf8mb3_phone_ci';
--#
-- source: t/ctype_ldml.test:14
CREATE TABLE t1 (
 name VARCHAR(64),
 phone VARCHAR(64) CHARACTER SET utf8mb3 COLLATE utf8mb3_phone_ci
);
--#
-- source: t/ctype_ldml.test:18
INSERT INTO t1 VALUES ('Svoj','+7 912 800 80 02');
--#
-- source: t/ctype_ldml.test:19
INSERT INTO t1 VALUES ('Hf','+7 (912) 800 80 04');
--#
-- source: t/ctype_ldml.test:20
INSERT INTO t1 VALUES ('Bar','+7-912-800-80-01');
--#
-- source: t/ctype_ldml.test:21
INSERT INTO t1 VALUES ('Ramil','(7912) 800 80 03');
--#
-- source: t/ctype_ldml.test:22
INSERT INTO t1 VALUES ('Sanja','+380 (912) 8008005');
--#
-- source: t/ctype_ldml.test:23
SELECT * FROM t1 ORDER BY phone;
--#
-- source: t/ctype_ldml.test:24
SELECT * FROM t1 WHERE phone='+7(912)800-80-01';
--#
-- source: t/ctype_ldml.test:25
SELECT * FROM t1 WHERE phone='79128008001';
--#
-- source: t/ctype_ldml.test:26
SELECT * FROM t1 WHERE phone='7 9 1 2 8 0 0 8 0 0 1';
--#
-- source: t/ctype_ldml.test:29
show collation like 'utf8mb3_test_ci';
--#
-- source: t/ctype_ldml.test:30
create table t1 (c1 char(1) character set utf8mb3 COLLATE utf8mb3_test_ci);
--#
-- source: t/ctype_ldml.test:31
insert into t1 values ('a');
--#
-- source: t/ctype_ldml.test:32
select * from t1 where c1='b';
--#
-- source: t/ctype_ldml.test:35
show collation like 'ucs2_test_ci';
--#
-- source: t/ctype_ldml.test:36
create table t1 (c1 char(1) character set ucs2 collate ucs2_test_ci);
--#
-- source: t/ctype_ldml.test:41
show collation like 'utf8mb4_test_ci';
--#
-- source: t/ctype_ldml.test:42
create table t1 (c1 char(1) character set utf8mb4 collate utf8mb4_test_ci);
--#
-- source: t/ctype_ldml.test:47
show collation like 'utf16_test_ci';
--#
-- source: t/ctype_ldml.test:48
create table t1 (c1 char(1) character set utf16 collate utf16_test_ci);
--#
-- source: t/ctype_ldml.test:53
show collation like 'utf32_test_ci';
--#
-- source: t/ctype_ldml.test:54
create table t1 (c1 char(1) character set utf32 collate utf32_test_ci);
--#
-- source: t/ctype_ldml.test:60
SELECT hex(weight_string(_utf8mb4'a' collate utf8mb4_test_ci));
--#
-- source: t/ctype_ldml.test:84
CREATE TABLE t1 (
  col1 varchar(100) character set utf8mb3 COLLATE utf8mb3_test_ci
);
--#
-- source: t/ctype_ldml.test:87
INSERT INTO t1 (col1) VALUES ('abcd'),('efgh'),('ijkl');
--#
-- source: t/ctype_ldml.test:88
ALTER TABLE t1 ADD FULLTEXT INDEX (col1);
--#
-- source: t/ctype_ldml.test:91
ALTER TABLE t1 ADD (col2 varchar(100) character set latin1);
--#
-- source: t/ctype_ldml.test:92
UPDATE t1 SET col2=col1;
--#
-- source: t/ctype_ldml.test:93
SELECT * FROM t1 WHERE col1=col2 ORDER BY col1;
--#
-- source: t/ctype_ldml.test:99
CREATE TABLE t1 (a VARCHAR(10)) CHARACTER SET utf8mb3 COLLATE utf8mb3_test_ci;
--#
-- source: t/ctype_ldml.test:100
INSERT INTO t1 (a) VALUES ('hello!');
--#
-- source: t/ctype_ldml.test:101
SELECT * FROM t1 WHERE LOWER(a)=LOWER('N');
--#
-- source: t/ctype_ldml.test:107
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_test_ci);
--#
-- source: t/ctype_ldml.test:108
INSERT INTO t1 (a) VALUES ('Hello');
--#
-- source: t/ctype_ldml.test:109
SELECT a, UPPER(a), LOWER(a) FROM t1;
--#
-- source: t/ctype_ldml.test:117
CREATE TABLE t1 (c1 VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_test_ci);
--#
-- source: t/ctype_ldml.test:118
INSERT IGNORE INTO t1 SELECT REPEAT('a',11);
--#
-- source: t/ctype_ldml.test:126
show collation like 'ucs2_vn_ci';
--#
-- source: t/ctype_ldml.test:127
create table t1 (c1 char(1) character set ucs2 collate ucs2_vn_ci);
--#
-- source: t/ctype_ldml.test:128
insert into t1 values (0x0061),(0x0041),(0x00E0),(0x00C0),(0x1EA3),(0x1EA2),
                      (0x00E3),(0x00C3),(0x00E1),(0x00C1),(0x1EA1),(0x1EA0);
--#
-- source: t/ctype_ldml.test:130
insert into t1 values (0x0103),(0x0102),(0x1EB1),(0x1EB0),(0x1EB3),(0x1EB2),
                      (0x1EB5),(0x1EB4),(0x1EAF),(0x1EAE),(0x1EB7),(0x1EB6);
--#
-- source: t/ctype_ldml.test:132
insert into t1 values (0x00E2),(0x00C2),(0x1EA7),(0x1EA6),(0x1EA9),(0x1EA8),
                      (0x1EAB),(0x1EAA),(0x1EA5),(0x1EA4),(0x1EAD),(0x1EAC);
--#
-- source: t/ctype_ldml.test:134
insert into t1 values ('b'),('B'),('c'),('C');
--#
-- source: t/ctype_ldml.test:135
insert into t1 values ('d'),('D'),(0x0111),(0x0110);
--#
-- source: t/ctype_ldml.test:136
insert into t1 values (0x0065),(0x0045),(0x00E8),(0x00C8),(0x1EBB),(0x1EBA),
                      (0x1EBD),(0x1EBC),(0x00E9),(0x00C9),(0x1EB9),(0x1EB8);
--#
-- source: t/ctype_ldml.test:138
insert into t1 values (0x00EA),(0x00CA),(0x1EC1),(0x1EC0),(0x1EC3),(0x1EC2),
                      (0x1EC5),(0x1EC4),(0x1EBF),(0x1EBE),(0x1EC7),(0x1EC6);
--#
-- source: t/ctype_ldml.test:140
insert into t1 values ('g'),('G'),('h'),('H');
--#
-- source: t/ctype_ldml.test:141
insert into t1 values (0x0069),(0x0049),(0x00EC),(0x00CC),(0x1EC9),(0x1EC8),
                      (0x0129),(0x0128),(0x00ED),(0x00CD),(0x1ECB),(0x1ECA);
--#
-- source: t/ctype_ldml.test:143
insert into t1 values ('k'),('K'),('l'),('L'),('m'),('M');
--#
-- source: t/ctype_ldml.test:144
insert into t1 values (0x006F),(0x004F),(0x00F2),(0x00D2),(0x1ECF),(0x1ECE),
                      (0x00F5),(0x00D5),(0x00F3),(0x00D3),(0x1ECD),(0x1ECC);
--#
-- source: t/ctype_ldml.test:146
insert into t1 values (0x00F4),(0x00D4),(0x1ED3),(0x1ED2),(0x1ED5),(0x1ED4),
                      (0x1ED7),(0x1ED6),(0x1ED1),(0x1ED0),(0x1ED9),(0x1ED8);
--#
-- source: t/ctype_ldml.test:148
insert into t1 values (0x01A1),(0x01A0),(0x1EDD),(0x1EDC),(0x1EDF),(0x1EDE),
                      (0x1EE1),(0x1EE0),(0x1EDB),(0x1EDA),(0x1EE3),(0x1EE2);
--#
-- source: t/ctype_ldml.test:150
insert into t1 values ('p'),('P'),('q'),('Q'),('r'),('R'),('s'),('S'),('t'),('T');
--#
-- source: t/ctype_ldml.test:151
insert into t1 values (0x0075),(0x0055),(0x00F9),(0x00D9),(0x1EE7),(0x1EE6),
                      (0x0169),(0x0168),(0x00FA),(0x00DA),(0x1EE5),(0x1EE4);
--#
-- source: t/ctype_ldml.test:153
insert into t1 values (0x01B0),(0x01AF),(0x1EEB),(0x1EEA),(0x1EED),(0x1EEC),
                      (0x1EEF),(0x1EEE),(0x1EE9),(0x1EE8),(0x1EF1),(0x1EF0);
--#
-- source: t/ctype_ldml.test:155
insert into t1 values ('v'),('V'),('x'),('X');
--#
-- source: t/ctype_ldml.test:156
insert into t1 values (0x0079),(0x0059),(0x1EF3),(0x1EF2),(0x1EF7),(0x1EF6),
                      (0x1EF9),(0x1EF8),(0x00FD),(0x00DD),(0x1EF5),(0x1EF4);
--#
-- source: t/ctype_ldml.test:158
select hex(c1) as h, c1 from t1 order by c1, h;
--#
-- source: t/ctype_ldml.test:159
select group_concat(hex(c1) order by hex(c1)) from t1 group by c1;
--#
-- source: t/ctype_ldml.test:160
select group_concat(c1 order by hex(c1) SEPARATOR '') from t1 group by c1;
--#
-- source: t/ctype_ldml.test:165
show collation like 'latin1_test';
--#
-- source: t/ctype_ldml.test:166
select "foo" = "foo " collate latin1_test;
--#
-- source: t/ctype_ldml.test:172
select collation_name, character_set_name, id from information_schema.collations where id>256 order by id;
--#
-- source: t/ctype_ldml.test:173
show collation like '%test%';
--#
-- source: t/ctype_ldml.test:179
set @@character_set_results=NULL;
--#
-- source: t/ctype_ldml.test:187
CREATE TABLE t1 (s1 char(10) character set utf8mb3 COLLATE utf8mb3_maxuserid_ci);
--#
-- source: t/ctype_ldml.test:188
INSERT INTO t1 VALUES ('a'),('b');
--#
-- source: t/ctype_ldml.test:196
SET NAMES utf8mb3 COLLATE utf8mb3_phone_ci;
--#
-- source: t/ctype_ldml.test:197
SHOW COLLATION LIKE 'utf8mb3_phone_ci';
--#
-- source: t/ctype_ldml.test:201
SELECT hex(weight_string(_utf8mb4'a' collate utf8mb4_test_400_ci));
--#
-- source: t/ctype_ldml.test:211
SET NAMES utf8mb3 COLLATE utf8mb3_5624_1;
--#
-- source: t/ctype_ldml.test:212
CREATE TABLE t1 AS SELECT REPEAT(' ', 16) AS a LIMIT 0;
--#
-- source: t/ctype_ldml.test:215
INSERT INTO t1 VALUES ('012345'),('001234'),('000123'),('000012'),('000001');
--#
-- source: t/ctype_ldml.test:216
INSERT INTO t1 VALUES ('12345'),('01234'),('00123'),('00012'),('00001');
--#
-- source: t/ctype_ldml.test:217
INSERT INTO t1 VALUES ('1234'),('0123'),('0012'),('0001');
--#
-- source: t/ctype_ldml.test:218
INSERT INTO t1 VALUES ('123'),('012'),('001');
--#
-- source: t/ctype_ldml.test:219
INSERT INTO t1 VALUES ('12'),('01');
--#
-- source: t/ctype_ldml.test:220
INSERT INTO t1 VALUES ('1'),('9');
--#
-- source: t/ctype_ldml.test:224
INSERT INTO t1 VALUES ('a'),('b'),('c'),('d'),('e');
--#
-- source: t/ctype_ldml.test:233
INSERT INTO t1 VALUES ('a'),('~'),('!'),('@'),('#'),('$'),('%'),('^');
--#
-- source: t/ctype_ldml.test:234
INSERT INTO t1 VALUES ('('),(')'),('-'),('+'),('|'),('='),(':'),(';');
--#
-- source: t/ctype_ldml.test:235
INSERT INTO t1 VALUES ('"'),('\''),('?');
--#
-- source: t/ctype_ldml.test:237
INSERT INTO t1 VALUES ('ch'),('k'),('cs'),('ccs'),('cscs');
--#
-- source: t/ctype_ldml.test:239
INSERT INTO t1 VALUES ('aa-'),('ab-'),('ac-'),('ad-'),('ae-'),('af-'),('az-');
--#
-- source: t/ctype_ldml.test:241
INSERT INTO t1 VALUES ('lp-fni'),('lp-lni');
--#
-- source: t/ctype_ldml.test:242
INSERT INTO t1 VALUES ('lp-fpi'),('lp-lpi');
--#
-- source: t/ctype_ldml.test:243
INSERT INTO t1 VALUES ('lp-fsi'),('lp-lsi');
--#
-- source: t/ctype_ldml.test:244
INSERT INTO t1 VALUES ('lp-fti'),('lp-lti');
--#
-- source: t/ctype_ldml.test:245
INSERT INTO t1 VALUES ('lp-ft'),('lp-lt');
--#
-- source: t/ctype_ldml.test:246
INSERT INTO t1 VALUES ('lp-fv'),('lp-lv');
--#
-- source: t/ctype_ldml.test:248
INSERT INTO t1 VALUES ('lb-fni'),('lb-lni');
--#
-- source: t/ctype_ldml.test:249
INSERT INTO t1 VALUES ('lb-fv'),('lb-lv');
--#
-- source: t/ctype_ldml.test:258
ALTER TABLE t1 CONVERT TO CHARACTER SET ucs2 COLLATE ucs2_5624_1;
--#
-- source: t/ctype_ldml.test:259
SELECT a, HEX(WEIGHT_STRING(a)) FROM t1 ORDER BY a, LENGTH(a), BINARY(a);
--#
-- source: t/ctype_ldml.test:267
SET NAMES utf8mb3 COLLATE utf8mb3_5624_2;
--#
-- source: t/ctype_ldml.test:274
SET NAMES utf8mb3 COLLATE utf8mb3_5624_3;
--#
-- source: t/ctype_ldml.test:280
SET NAMES utf8mb3 COLLATE utf8mb3_5624_4;
--#
-- source: t/ctype_ldml.test:281
CREATE TABLE t1 AS SELECT REPEAT(' ', 10) AS a LIMIT 0;
--#
-- source: t/ctype_ldml.test:282
INSERT INTO t1 VALUES ('\\'),('u'),('x'),('X');
--#
-- source: t/ctype_ldml.test:289
SET NAMES utf8mb3, collation_connection=utf8mb3_bengali_standard_ci;
--#
-- source: t/ctype_ldml.test:290
CREATE TABLE t1 AS SELECT REPEAT (' ', 10) AS a LIMIT 0;
--#
-- source: t/ctype_ldml.test:299
SET NAMES utf8mb3, collation_connection=utf8mb3_bengali_traditional_ci;
--#
-- source: t/ctype_ldml.test:346
SET NAMES utf8mb3 COLLATE utf8mb3_5624_5;
--#
-- source: t/ctype_ldml.test:349
INSERT INTO t1 VALUES ('a'),('b'),('c'),('d'),('e'),('f'),('g'),('h'),('i');
--#
-- source: t/ctype_ldml.test:350
INSERT INTO t1 VALUES ('j'),('k'),('l'),('m'),('n'),('o'),('p'),('q'),('r');
--#
-- source: t/ctype_ldml.test:351
INSERT INTO t1 VALUES ('s'),('t'),('u'),('v'),('w'),('x'),('y'),('z');
--#
-- source: t/ctype_ldml.test:352
INSERT INTO t1 VALUES ('aa'),('aaa');
--#
-- source: t/ctype_ldml.test:353
INSERT INTO t1 VALUES ('A'),('B'),('C'),('D'),('E'),('F'),('G'),('H'),('I');
--#
-- source: t/ctype_ldml.test:354
INSERT INTO t1 VALUES ('J'),('K'),('L'),('M'),('N'),('O'),('P'),('Q'),('R');
--#
-- source: t/ctype_ldml.test:355
INSERT INTO t1 VALUES ('S'),('T'),('U'),('V'),('W'),('X'),('Y'),('Z');
--#
-- source: t/ctype_ldml.test:356
INSERT INTO t1 VALUES ('AA'),('AAA');
--#
-- source: t/ctype_like_range.test:5
DROP VIEW IF EXISTS v1;
--#
-- source: t/ctype_like_range.test:8
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, a VARBINARY(32));
--#
-- source: t/ctype_like_range.test:9
INSERT INTO t1 (a) VALUES (''),('_'),('%'),('\_'),('\%'),('\\');
--#
-- source: t/ctype_like_range.test:10
INSERT INTO t1 (a) VALUES ('a'),('c');
--#
-- source: t/ctype_like_range.test:11
INSERT INTO t1 (a) VALUES ('a_'),('c_');
--#
-- source: t/ctype_like_range.test:12
INSERT INTO t1 (a) VALUES ('a%'),('c%');
--#
-- source: t/ctype_like_range.test:13
INSERT INTO t1 (a) VALUES ('aa'),('cc'),('ch');
--#
-- source: t/ctype_like_range.test:14
INSERT INTO t1 (a) VALUES ('aa_'),('cc_'),('ch_');
--#
-- source: t/ctype_like_range.test:15
INSERT INTO t1 (a) VALUES ('aa%'),('cc%'),('ch%');
--#
-- source: t/ctype_like_range.test:16
INSERT INTO t1 (a) VALUES ('aaa'),('ccc'),('cch');
--#
-- source: t/ctype_like_range.test:17
INSERT INTO t1 (a) VALUES ('aaa_'),('ccc_'),('cch_');
--#
-- source: t/ctype_like_range.test:18
INSERT INTO t1 (a) VALUES ('aaa%'),('ccc%'),('cch%');
--#
-- source: t/ctype_like_range.test:19
INSERT INTO t1 (a) VALUES ('aaaaaaaaaaaaaaaaaaaa');
--#
-- source: t/ctype_like_range.test:20
INSERT INTO t1 (a) VALUES ('caaaaaaaaaaaaaaaaaaa');
--#
-- source: t/ctype_like_range.test:22
CREATE VIEW v1 AS
  SELECT id, 'a' AS name, a AS val FROM t1
UNION
  SELECT id, 'mn', HEX(LIKE_RANGE_MIN(a, 16)) AS min FROM t1
UNION
  SELECT id, 'mx', HEX(LIKE_RANGE_MAX(a, 16)) AS max FROM t1
UNION
  SELECT id, 'sp', REPEAT('-', 32) AS sep FROM t1
ORDER BY id, name;
--#
-- source: t/ctype_like_range.test:33
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET latin1;
--#
-- source: t/ctype_like_range.test:36
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_like_range.test:39
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci;
--#
-- source: t/ctype_like_range.test:42
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_czech_ci;
--#
-- source: t/ctype_like_range.test:48
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb3 COLLATE utf8mb3_danish_ci;
--#
-- source: t/ctype_like_range.test:51
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb4;
--#
-- source: t/ctype_like_range.test:54
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
--#
-- source: t/ctype_like_range.test:57
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_czech_ci;
--#
-- source: t/ctype_like_range.test:63
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_danish_ci;
--#
-- source: t/ctype_like_range.test:66
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_520_ci;
--#
-- source: t/ctype_like_range.test:69
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET ucs2;
--#
-- source: t/ctype_like_range.test:72
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_unicode_ci;
--#
-- source: t/ctype_like_range.test:75
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_czech_ci;
--#
-- source: t/ctype_like_range.test:78
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_danish_ci;
--#
-- source: t/ctype_like_range.test:81
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf16;
--#
-- source: t/ctype_like_range.test:84
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf16 COLLATE utf16_unicode_ci;
--#
-- source: t/ctype_like_range.test:87
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf16 COLLATE utf16_czech_ci;
--#
-- source: t/ctype_like_range.test:93
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf16 COLLATE utf16_danish_ci;
--#
-- source: t/ctype_like_range.test:96
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf16 COLLATE utf16_unicode_520_ci;
--#
-- source: t/ctype_like_range.test:99
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf32;
--#
-- source: t/ctype_like_range.test:102
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf32 COLLATE utf32_unicode_ci;
--#
-- source: t/ctype_like_range.test:105
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf32 COLLATE utf32_czech_ci;
--#
-- source: t/ctype_like_range.test:108
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf32 COLLATE utf32_danish_ci;
--#
-- source: t/ctype_like_range.test:111
ALTER TABLE t1 MODIFY a VARCHAR(32) CHARACTER SET utf32 COLLATE utf32_unicode_520_ci;
--#
-- source: t/ctype_many.test:22
ALTER TABLE t1 CHANGE comment comment CHAR(32) CHARACTER SET latin2 NOT NULL;
--#
-- source: t/ctype_many.test:27
ALTER TABLE t1 ADD latin5_f CHAR(32) NOT NULL;
--#
-- source: t/ctype_many.test:32
ALTER TABLE t1 DEFAULT CHARSET=latin2;
--#
-- source: t/ctype_many.test:33
ALTER TABLE t1 ADD latin2_f CHAR(32) NOT NULL;
--#
-- source: t/ctype_many.test:38
ALTER TABLE t1 DROP latin2_f, DROP latin5_f;
--#
-- source: t/ctype_many.test:44
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('a','LAT SMALL A');
--#
-- source: t/ctype_many.test:45
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('b','LAT SMALL B');
--#
-- source: t/ctype_many.test:46
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('c','LAT SMALL C');
--#
-- source: t/ctype_many.test:47
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('d','LAT SMALL D');
--#
-- source: t/ctype_many.test:48
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('e','LAT SMALL E');
--#
-- source: t/ctype_many.test:49
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('f','LAT SMALL F');
--#
-- source: t/ctype_many.test:50
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('g','LAT SMALL G');
--#
-- source: t/ctype_many.test:51
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('h','LAT SMALL H');
--#
-- source: t/ctype_many.test:52
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('i','LAT SMALL I');
--#
-- source: t/ctype_many.test:53
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('j','LAT SMALL J');
--#
-- source: t/ctype_many.test:54
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('k','LAT SMALL K');
--#
-- source: t/ctype_many.test:55
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('l','LAT SMALL L');
--#
-- source: t/ctype_many.test:56
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('m','LAT SMALL M');
--#
-- source: t/ctype_many.test:57
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('n','LAT SMALL N');
--#
-- source: t/ctype_many.test:58
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('o','LAT SMALL O');
--#
-- source: t/ctype_many.test:59
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('p','LAT SMALL P');
--#
-- source: t/ctype_many.test:60
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('q','LAT SMALL Q');
--#
-- source: t/ctype_many.test:61
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('r','LAT SMALL R');
--#
-- source: t/ctype_many.test:62
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('s','LAT SMALL S');
--#
-- source: t/ctype_many.test:63
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('t','LAT SMALL T');
--#
-- source: t/ctype_many.test:64
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('u','LAT SMALL U');
--#
-- source: t/ctype_many.test:65
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('v','LAT SMALL V');
--#
-- source: t/ctype_many.test:66
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('w','LAT SMALL W');
--#
-- source: t/ctype_many.test:67
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('x','LAT SMALL X');
--#
-- source: t/ctype_many.test:68
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('y','LAT SMALL Y');
--#
-- source: t/ctype_many.test:69
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('z','LAT SMALL Z');
--#
-- source: t/ctype_many.test:70
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('A','LAT CAPIT A');
--#
-- source: t/ctype_many.test:71
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('B','LAT CAPIT B');
--#
-- source: t/ctype_many.test:72
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('C','LAT CAPIT C');
--#
-- source: t/ctype_many.test:73
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('D','LAT CAPIT D');
--#
-- source: t/ctype_many.test:74
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('E','LAT CAPIT E');
--#
-- source: t/ctype_many.test:75
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('F','LAT CAPIT F');
--#
-- source: t/ctype_many.test:76
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('G','LAT CAPIT G');
--#
-- source: t/ctype_many.test:77
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('H','LAT CAPIT H');
--#
-- source: t/ctype_many.test:78
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('I','LAT CAPIT I');
--#
-- source: t/ctype_many.test:79
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('J','LAT CAPIT J');
--#
-- source: t/ctype_many.test:80
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('K','LAT CAPIT K');
--#
-- source: t/ctype_many.test:81
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('L','LAT CAPIT L');
--#
-- source: t/ctype_many.test:82
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('M','LAT CAPIT M');
--#
-- source: t/ctype_many.test:83
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('N','LAT CAPIT N');
--#
-- source: t/ctype_many.test:84
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('O','LAT CAPIT O');
--#
-- source: t/ctype_many.test:85
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('P','LAT CAPIT P');
--#
-- source: t/ctype_many.test:86
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('Q','LAT CAPIT Q');
--#
-- source: t/ctype_many.test:87
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('R','LAT CAPIT R');
--#
-- source: t/ctype_many.test:88
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('S','LAT CAPIT S');
--#
-- source: t/ctype_many.test:89
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('T','LAT CAPIT T');
--#
-- source: t/ctype_many.test:90
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('U','LAT CAPIT U');
--#
-- source: t/ctype_many.test:91
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('V','LAT CAPIT V');
--#
-- source: t/ctype_many.test:92
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('W','LAT CAPIT W');
--#
-- source: t/ctype_many.test:93
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('X','LAT CAPIT X');
--#
-- source: t/ctype_many.test:94
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('Y','LAT CAPIT Y');
--#
-- source: t/ctype_many.test:95
INSERT INTO t1 (koi8_ru_f,comment) VALUES ('Z','LAT CAPIT Z');
--#
-- source: t/ctype_many.test:162
SELECT koi8_ru_f,MIN(comment),COUNT(*) FROM t1 GROUP BY 1;
--#
-- source: t/ctype_many.test:164
ALTER TABLE t1 ADD utf8_f CHAR(32) CHARACTER SET utf8mb3 NOT NULL default '';
--#
-- source: t/ctype_many.test:171
UPDATE t1 SET bin_f=koi8_ru_f;
--#
-- source: t/ctype_many.test:172
SELECT COUNT(DISTINCT bin_f),COUNT(DISTINCT koi8_ru_f),COUNT(DISTINCT utf8_f) FROM t1;
--#
-- source: t/ctype_many.test:174
SELECT koi8_ru_f,MIN(comment) FROM t1 GROUP BY 1;
--#
-- source: t/ctype_many.test:175
SELECT utf8_f,MIN(comment) FROM t1 GROUP BY 1;
--#
-- source: t/ctype_many.test:176
SELECT DISTINCT koi8_ru_f FROM t1;
--#
-- source: t/ctype_many.test:177
SELECT DISTINCT utf8_f FROM t1;
--#
-- source: t/ctype_many.test:178
SELECT lower(koi8_ru_f) FROM t1 ORDER BY 1 DESC;
--#
-- source: t/ctype_many.test:179
SELECT lower(utf8_f) FROM t1 ORDER BY 1 DESC;
--#
-- source: t/ctype_many.test:191
ALTER TABLE t1 ADD ucs2_f CHAR(32) CHARACTER SET ucs2;
--#
-- source: t/ctype_many.test:197
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0391,'GREEK CAPIT ALPHA');
--#
-- source: t/ctype_many.test:198
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0392,'GREEK CAPIT BETA');
--#
-- source: t/ctype_many.test:199
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0393,'GREEK CAPIT GAMMA');
--#
-- source: t/ctype_many.test:200
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0394,'GREEK CAPIT DELTA');
--#
-- source: t/ctype_many.test:201
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0395,'GREEK CAPIT EPSILON');
--#
-- source: t/ctype_many.test:202
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B1,'GREEK SMALL ALPHA');
--#
-- source: t/ctype_many.test:203
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B2,'GREEK SMALL BETA');
--#
-- source: t/ctype_many.test:204
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B3,'GREEK SMALL GAMMA');
--#
-- source: t/ctype_many.test:205
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B4,'GREEK SMALL DELTA');
--#
-- source: t/ctype_many.test:206
INSERT INTO t1 (ucs2_f,comment) VALUES (0x03B5,'GREEK SMALL EPSILON');
--#
-- source: t/ctype_many.test:207
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0531,'ARMENIAN CAPIT AYB');
--#
-- source: t/ctype_many.test:208
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0532,'ARMENIAN CAPIT BEN');
--#
-- source: t/ctype_many.test:209
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0533,'ARMENIAN CAPIT GIM');
--#
-- source: t/ctype_many.test:210
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0534,'ARMENIAN CAPIT DA');
--#
-- source: t/ctype_many.test:211
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0535,'ARMENIAN CAPIT ECH');
--#
-- source: t/ctype_many.test:212
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0536,'ARMENIAN CAPIT ZA');
--#
-- source: t/ctype_many.test:213
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0561,'ARMENIAN SMALL YAB');
--#
-- source: t/ctype_many.test:214
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0562,'ARMENIAN SMALL BEN');
--#
-- source: t/ctype_many.test:215
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0563,'ARMENIAN SMALL GIM');
--#
-- source: t/ctype_many.test:216
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0564,'ARMENIAN SMALL DA');
--#
-- source: t/ctype_many.test:217
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0565,'ARMENIAN SMALL ECH');
--#
-- source: t/ctype_many.test:218
INSERT INTO t1 (ucs2_f,comment) VALUES (0x0566,'ARMENIAN SMALL ZA');
--#
-- source: t/ctype_many.test:220
ALTER TABLE t1 ADD armscii8_f CHAR(32) CHARACTER SET armscii8 NOT NULL;
--#
-- source: t/ctype_many.test:221
ALTER TABLE t1 ADD greek_f CHAR(32) CHARACTER SET greek NOT NULL;
--#
-- source: t/ctype_many.test:226
SELECT comment, koi8_ru_f, utf8_f, hex(bin_f), ucs2_f, armscii8_f, greek_f FROM t1;
--#
-- source: t/ctype_many.test:231
SELECT min(comment),count(*) FROM t1 GROUP BY ucs2_f;
--#
-- source: t/ctype_many.test:262
CREATE TABLE t1 (
  utf8mb3 CHAR CHARACTER SET utf8mb3,
  utf8mb4 CHAR CHARACTER SET utf8mb4,
  ucs2 CHAR CHARACTER SET ucs2,
  utf16 CHAR CHARACTER SET utf16,
  utf32 CHAR CHARACTER SET utf32
);
--#
-- source: t/ctype_many.test:269
INSERT INTO t1 VALUES ('','','','','');
--#
-- source: t/ctype_many.test:272
SELECT CHARSET(CONCAT(utf8mb3, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:274
SELECT CHARSET(CONCAT(utf8mb3, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:276
SELECT CHARSET(CONCAT(utf8mb3, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:277
SELECT CHARSET(CONCAT(utf8mb3, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:281
SELECT CHARSET(CONCAT(utf8mb4, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:282
SELECT CHARSET(CONCAT(utf8mb4, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:283
SELECT CHARSET(CONCAT(utf8mb4, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:284
SELECT CHARSET(CONCAT(utf8mb4, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:289
SELECT CHARSET(CONCAT(ucs2, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:290
SELECT CHARSET(CONCAT(ucs2, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:292
SELECT CHARSET(CONCAT(ucs2, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:293
SELECT CHARSET(CONCAT(ucs2, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:298
SELECT CHARSET(CONCAT(utf16, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:300
SELECT CHARSET(CONCAT(utf16, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:301
SELECT CHARSET(CONCAT(utf16, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:302
SELECT CHARSET(CONCAT(utf16, utf32)) FROM t1;
--#
-- source: t/ctype_many.test:306
SELECT CHARSET(CONCAT(utf32, utf8mb3)) FROM t1;
--#
-- source: t/ctype_many.test:307
SELECT CHARSET(CONCAT(utf32, ucs2)) FROM t1;
--#
-- source: t/ctype_many.test:308
SELECT CHARSET(CONCAT(utf32, utf8mb4)) FROM t1;
--#
-- source: t/ctype_many.test:309
SELECT CHARSET(CONCAT(utf32, utf16)) FROM t1;
--#
-- source: t/ctype_many.test:316
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET utf32);
--#
-- source: t/ctype_many.test:317
CREATE TABLE t2 (a VARCHAR(10) CHARACTER SET ucs2);
--#
-- source: t/ctype_many.test:318
INSERT INTO t1 VALUES (0x10082), (0x12345);
--#
-- source: t/ctype_many.test:320
SELECT HEX(a) FROM t2;
--#
-- source: t/ctype_many.test:334
INSERT INTO t1 VALUES ('a'), ('b');
--#
-- source: t/ctype_many.test:335
CREATE TABLE t2 (a BINARY(1));
--#
-- source: t/ctype_many.test:336
INSERT INTO t2 VALUES ('x'),('z');
--#
-- source: t/ctype_many.test:338
SELECT * FROM t2 WHERE a=(SELECT a FROM t1) AND a=_LATIN1'x';
--#
-- source: t/ctype_mb.test:11
ALTER TABLE t1 ADD c3 CHAR(4) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_mb.test:13
INSERT IGNORE INTO t1 VALUES ('aaaabbbbccccdddd','aaaabbbbccccdddd','aaaabbbbccccdddd');
--#
-- source: t/ctype_mb.test:17
CREATE TABLE t1 (a CHAR(4) CHARACTER SET utf8mb3, KEY key_a(a(3)));
--#
-- source: t/ctype_mb.test:20
SHOW KEYS FROM t1;
--#
-- source: t/ctype_mb.test:21
ALTER TABLE t1 CHANGE a a CHAR(4);
--#
-- source: t/ctype_mb.test:25
ALTER TABLE t1 CHANGE a a CHAR(4) CHARACTER SET utf8mb3;
--#
-- source: t/ctype_recoding.test:13
CREATE TABLE t2 (a CHAR(10) CHARACTER SET utf8mb3);
--#
-- source: t/ctype_recoding.test:20
INSERT t2 SELECT * FROM t1;
--#
-- source: t/ctype_recoding.test:28
CREATE TABLE t1 (description text character set cp1250 NOT NULL);
--#
-- source: t/ctype_recoding.test:29
INSERT INTO t1 (description) VALUES (_latin2'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaasssssssssssaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbcccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddde');
--#
-- source: t/ctype_recoding.test:30
SELECT description FROM t1;
--#
-- source: t/ctype_recoding.test:35
CREATE TABLE t2 (a TEXT CHARACTER SET utf8mb3);
--#
-- source: t/ctype_recoding.test:57
SET CHARACTER SET cp1251;
--#
-- source: t/ctype_recoding.test:83
CREATE TABLE t1 (t text) DEFAULT CHARSET utf8mb3;
--#
-- source: t/ctype_recoding.test:84
INSERT INTO t1 (t) VALUES ('x');
--#
-- source: t/ctype_recoding.test:85
SELECT 1 FROM t1 WHERE CONCAT(_latin1'x') = t;
--#
-- source: t/ctype_recoding.test:99
SET NAMES koi8r;
--#
-- source: t/ctype_recoding.test:101
SET character_set_connection=cp1251;
--#
-- source: t/ctype_recoding.test:125
SET character_set_connection=utf8mb3;
--#
-- source: t/ctype_recoding.test:146
SHOW COLUMNS FROM t1;
--#
-- source: t/ctype_recoding.test:171
create table t1 (a char(10) character set koi8r, b text character set koi8r);
--#
-- source: t/ctype_recoding.test:172
insert into t1 values ('test','test');
--#
-- source: t/ctype_recoding.test:183
set names koi8r;
--#
-- source: t/ctype_recoding.test:184
create table t1 (a char(10) character set cp1251);
--#
-- source: t/ctype_recoding.test:200
create table t1 (a char(1) character set latin1);
--#
-- source: t/ctype_recoding.test:202
select * from t1 where a='a';
--#
-- source: t/ctype_recoding.test:209
create table t1 (a char(10) character set utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_recoding.test:210
insert into t1 values ('       xxx');
--#
-- source: t/ctype_recoding.test:211
select * from t1 where a=lpad('xxx',10,' ');
--#
-- source: t/ctype_recoding.test:218
create table t1 (c1 char(10) character set cp1251);
--#
-- source: t/ctype_sjis.test:6
set names sjis;
--#
-- source: t/ctype_sjis.test:8
select 'a' like 'a';
--#
-- source: t/ctype_sjis.test:9
select 'A' like 'a';
--#
-- source: t/ctype_sjis.test:10
select 'A' like 'a' collate sjis_bin;
--#
-- source: t/ctype_sjis.test:22
select hex(@utf81);
--#
-- source: t/ctype_sjis.test:23
select hex(@utf82);
--#
-- source: t/ctype_sjis.test:24
select hex(@utf83);
--#
-- source: t/ctype_sjis.test:25
select hex(@utf84);
--#
-- source: t/ctype_sjis.test:36
create table t1 (a char(10) character set sjis);
--#
-- source: t/ctype_sjis.test:37
insert into t1 values (0x878A);
--#
-- source: t/ctype_sjis.test:47
insert into t1 values (0x9353);
--#
-- source: t/ctype_sjis.test:48
insert into t1 values (0x9373);
--#
-- source: t/ctype_sjis.test:49
select hex(c) from t1;
--#
-- source: t/ctype_sjis.test:55
SET NAMES sjis;
--#
-- source: t/ctype_sjis.test:56
CREATE TABLE t1 (
 c char(16) default NULL
) DEFAULT CHARSET=sjis;
--#
-- source: t/ctype_sjis.test:59
insert into t1 values(0xb1),(0xb2),(0xb3);
--#
-- source: t/ctype_sjis.test:64
SET collation_connection='sjis_japanese_ci';
--#
-- source: t/ctype_sjis.test:69
SET collation_connection='sjis_bin';
--#
-- source: t/ctype_tis620.test:64
SET NAMES tis620;
--#
-- source: t/ctype_tis620.test:79
CREATE TABLE t1 (a char(10) not null) CHARACTER SET tis620;
--#
-- source: t/ctype_tis620.test:88
CREATE TABLE t1 (
  `id` int(11) NOT NULL auto_increment,
  `url` varchar(200) NOT NULL default '',
  `name` varchar(250) NOT NULL default '',
  `type` int(11) NOT NULL default '0',
  `website` varchar(250) NOT NULL default '',
  `adddate` date NOT NULL default '0000-00-00',
  `size` varchar(20) NOT NULL default '',
  `movieid` int(11) NOT NULL default '0',
  `musicid` int(11) NOT NULL default '0',
  `star` varchar(20) NOT NULL default '',
  `download` int(11) NOT NULL default '0',
  `lastweek` int(11) NOT NULL default '0',
  `thisweek` int(11) NOT NULL default '0',
  `page` varchar(250) NOT NULL default '',
  PRIMARY KEY  (`id`),
  UNIQUE KEY `url` (`url`)
) CHARACTER SET tis620;
--#
-- source: t/ctype_tis620.test:107
INSERT INTO t1 VALUES
(1,'http://www.siamzone.com/download/download/000001-frodo_1024.jpg','The Lord
of the Rings
Wallpapers',1,'http://www.lordoftherings.net','2002-01-22','',448,0,'',3805,0,0,
'');
--#
-- source: t/ctype_tis620.test:112
INSERT INTO t1 VALUES (2,'http://www.othemovie.com/OScreenSaver1.EXE','O
Screensaver',2,'','2002-01-22','',491,0,'',519,0,0,'');
--#
-- source: t/ctype_tis620.test:114
INSERT INTO t1 VALUES
(3,'http://www.siamzone.com/download/download/000003-jasonx2(800x600).jpg','Jaso
n X Wallpapers',1,'','2002-05-31','',579,0,'',1091,0,0,'');
--#
-- source: t/ctype_tis620.test:117
select * from t1 order by id;
--#
-- source: t/ctype_tis620.test:121
SET collation_connection='tis620_thai_ci';
--#
-- source: t/ctype_tis620.test:125
SET collation_connection='tis620_bin';
--#
-- source: t/ctype_tis620.test:140
set names tis620;
--#
-- source: t/ctype_tis620.test:141
set collation_connection=tis620_thai_ci;
--#
-- source: t/ctype_tis620.test:143
select hex(weight_string(cast(0xE0A1 as char)));
--#
-- source: t/ctype_tis620.test:146
set collation_connection=tis620_bin;
--#
-- source: t/ctype_tis620_myisam.test:11
CREATE TABLE t1 (
  recid int(11) NOT NULL auto_increment,
  dyninfo text,
  PRIMARY KEY  (recid)
) ENGINE=MyISAM CHARACTER SET tis620;
--#
-- source: t/ctype_tis620_myisam.test:19
INSERT INTO t1 VALUES (1,'color=\"STB,NPG\"\r\nengine=\"J30A13\"\r\nframe=\"MRHCG1640YP4\"\r\ngrade=\"V6\"\r\nmodel=\"ACCORD\"\r\nmodelcode=\"CG164YEN\"\r\ntype=\"VT6\"\r\n');
--#
-- source: t/ctype_tis620_myisam.test:20
INSERT INTO t1 VALUES (2,'color=\"HTM,NPG,DEG,RGS\"\r\nengine=\"F23A5YP1\"\r\nframe=\"MRHCF8640YP3\"\r\ngrade=\"EXi AT\"\r\nmodel=\"ACCORD\"\r\nmodelcode=\"CF864YE\"\r\ntype=\"EXA\"\r\n');
--#
-- source: t/ctype_tis620_myisam.test:22
SELECT DISTINCT 
 (IF( LOCATE( 'year=\"', dyninfo ) = 1, 
  SUBSTRING( dyninfo, 6+1, LOCATE('\"\r',dyninfo) - 6 -1), 
  IF( LOCATE( '\nyear=\"', dyninfo ), 
  SUBSTRING( dyninfo, LOCATE( '\nyear=\"', dyninfo ) + 7, 
  LOCATE( '\"\r', SUBSTRING( dyninfo, LOCATE( '\nyear=\"', dyninfo ) +7 )) - 1), '' ))) AS year 
FROM t1
HAVING year != '' ORDER BY year;
--#
-- source: t/ctype_tis620_myisam.test:33
CREATE TABLE t1
(
  name varchar(50) NOT NULL default '',
  excelorder int(11) NOT NULL default '0',
  neworder int(11) NOT NULL default '0'
) ENGINE=MyISAM DEFAULT CHARSET=tis620;
--#
-- source: t/ctype_tis620_myisam.test:41
SELECT name FROM t1 ORDER BY name;
--#
-- source: t/ctype_uca.test:4
call mtr.add_suppression("Plugin \'InnoDB\'");
--#
-- source: t/ctype_uca.test:18
set collation_connection=utf8mb3_unicode_ci;
--#
-- source: t/ctype_uca.test:20
select 'a' = 'a', 'a' = 'a ', 'a ' = 'a';
--#
-- source: t/ctype_uca.test:22
select 'a\t' = 'a' , 'a\t' < 'a' , 'a\t' > 'a';
--#
-- source: t/ctype_uca.test:23
select 'a\t' = 'a ', 'a\t' < 'a ', 'a\t' > 'a ';
--#
-- source: t/ctype_uca.test:25
select 'a' = 'a\t', 'a' < 'a\t', 'a' > 'a\t';
--#
-- source: t/ctype_uca.test:26
select 'a ' = 'a\t', 'a ' < 'a\t', 'a ' > 'a\t';
--#
-- source: t/ctype_uca.test:28
select 'a  a' > 'a', 'a  \t' < 'a';
--#
-- source: t/ctype_uca.test:33
select 'c' like '\_' as want0;
--#
-- source: t/ctype_uca.test:36
create table t1 (c1 char(10) character set utf8mb3 COLLATE utf8mb3_bin);
--#
-- source: t/ctype_uca.test:40
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_unicode_ci;
--#
-- source: t/ctype_uca.test:41
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_icelandic_ci;
--#
-- source: t/ctype_uca.test:42
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_latvian_ci;
--#
-- source: t/ctype_uca.test:43
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_romanian_ci;
--#
-- source: t/ctype_uca.test:44
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_slovenian_ci;
--#
-- source: t/ctype_uca.test:45
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_polish_ci;
--#
-- source: t/ctype_uca.test:46
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_estonian_ci;
--#
-- source: t/ctype_uca.test:47
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_spanish_ci;
--#
-- source: t/ctype_uca.test:48
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_swedish_ci;
--#
-- source: t/ctype_uca.test:49
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_turkish_ci;
--#
-- source: t/ctype_uca.test:51
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_czech_ci;
--#
-- source: t/ctype_uca.test:52
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_danish_ci;
--#
-- source: t/ctype_uca.test:53
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_lithuanian_ci;
--#
-- source: t/ctype_uca.test:54
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_slovak_ci;
--#
-- source: t/ctype_uca.test:55
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_spanish2_ci;
--#
-- source: t/ctype_uca.test:56
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_roman_ci;
--#
-- source: t/ctype_uca.test:57
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_esperanto_ci;
--#
-- source: t/ctype_uca.test:58
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_hungarian_ci;
--#
-- source: t/ctype_uca.test:59
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_croatian_ci;
--#
-- source: t/ctype_uca.test:60
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_german2_ci;
--#
-- source: t/ctype_uca.test:61
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_unicode_520_ci;
--#
-- source: t/ctype_uca.test:62
select group_concat(c1 order by c1) from t1 group by c1 COLLATE utf8mb3_vietnamese_ci;
--#
-- source: t/ctype_uca.test:64
ALTER TABLE t1 CONVERT TO CHARACTER SET ucs2 COLLATE ucs2_bin;
--#
-- source: t/ctype_uca.test:65
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_unicode_ci;
--#
-- source: t/ctype_uca.test:66
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_icelandic_ci;
--#
-- source: t/ctype_uca.test:67
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_latvian_ci;
--#
-- source: t/ctype_uca.test:68
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_romanian_ci;
--#
-- source: t/ctype_uca.test:69
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_slovenian_ci;
--#
-- source: t/ctype_uca.test:70
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_polish_ci;
--#
-- source: t/ctype_uca.test:71
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_estonian_ci;
--#
-- source: t/ctype_uca.test:72
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_spanish_ci;
--#
-- source: t/ctype_uca.test:73
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_swedish_ci;
--#
-- source: t/ctype_uca.test:74
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_turkish_ci;
--#
-- source: t/ctype_uca.test:75
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_czech_ci;
--#
-- source: t/ctype_uca.test:76
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_danish_ci;
--#
-- source: t/ctype_uca.test:77
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_lithuanian_ci;
--#
-- source: t/ctype_uca.test:78
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_slovak_ci;
--#
-- source: t/ctype_uca.test:79
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_spanish2_ci;
--#
-- source: t/ctype_uca.test:80
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_roman_ci;
--#
-- source: t/ctype_uca.test:81
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_esperanto_ci;
--#
-- source: t/ctype_uca.test:82
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_hungarian_ci;
--#
-- source: t/ctype_uca.test:83
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_croatian_ci;
--#
-- source: t/ctype_uca.test:84
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_german2_ci;
--#
-- source: t/ctype_uca.test:85
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_unicode_520_ci;
--#
-- source: t/ctype_uca.test:86
SELECT GROUP_CONCAT(c1 ORDER BY c1) FROM t1 GROUP BY c1 COLLATE ucs2_vietnamese_ci;
--#
-- source: t/ctype_uca.test:95
CREATE TABLE t1 (c varchar(255) NOT NULL COLLATE utf8mb3_general_ci, INDEX (c));
--#
-- source: t/ctype_uca.test:106
CREATE TABLE t1 (c varchar(255) NOT NULL COLLATE ucs2_unicode_ci, INDEX (c));
--#
-- source: t/ctype_uca.test:116
CREATE TABLE t1 (c varchar(255) NOT NULL COLLATE utf8mb3_unicode_ci, INDEX (c));
--#
-- source: t/ctype_uca.test:126
CREATE TABLE t1 (
  col1 CHAR(32) CHARACTER SET utf8mb3 NOT NULL
);
--#
-- source: t/ctype_uca.test:320
CREATE TABLE t1 (
  a VARCHAR(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_persian_ci,
  offs INT NOT NULL
);
--#
-- source: t/ctype_uca.test:366
SET @test_character_set= 'utf8mb3';
--#
-- source: t/ctype_uca.test:367
SET @test_collation= 'utf8mb3_swedish_ci';
--#
-- source: t/ctype_uca.test:373
create table t1 (a varchar(1)) character set utf8mb3 COLLATE utf8mb3_estonian_ci;
--#
-- source: t/ctype_uca.test:374
insert into t1 values ('A'),('B'),('C'),('a'),('b'),('c');
--#
-- source: t/ctype_uca.test:378
SET collation_connection='utf8mb3_unicode_ci';
--#
-- source: t/ctype_uca.test:389
CREATE TABLE t1 (id int, a varchar(30) character set utf8mb3);
--#
-- source: t/ctype_uca.test:393
SELECT a, length(a) la, @l:=lower(a) l, length(@l) ll, @u:=upper(a) u, length(@u) lu
FROM t1 ORDER BY id;
--#
-- source: t/ctype_uca.test:395
ALTER TABLE t1 MODIFY a VARCHAR(30) character set utf8mb3 COLLATE utf8mb3_turkish_ci;
--#
-- source: t/ctype_uca.test:404
create table t1 (
  a varchar(255),
  key a(a)
) character set utf8mb3 COLLATE utf8mb3_danish_ci;
--#
-- source: t/ctype_uca.test:409
select a as like_a from t1 where a like 'a%';
--#
-- source: t/ctype_uca.test:410
select a as like_aa from t1 where a like 'aa%';
--#
-- source: t/ctype_uca.test:411
select a as like_aaa from t1 where a like 'aaa%';
--#
-- source: t/ctype_uca.test:412
select a as like_aaaa from t1 where a like 'aaaa%';
--#
-- source: t/ctype_uca.test:413
select a as like_aaaaa from t1 where a like 'aaaaa%';
--#
-- source: t/ctype_uca.test:414
alter table t1 convert to character set ucs2 collate ucs2_danish_ci;
--#
-- source: t/ctype_uca.test:422
create table t1 (
  a varchar(255),
  key(a)
) character set utf8mb3 COLLATE utf8mb3_spanish2_ci;
--#
-- source: t/ctype_uca.test:426
insert into t1 values ('aaaaa'),('lllll'),('zzzzz');
--#
-- source: t/ctype_uca.test:427
select a as like_l from t1 where a like 'l%';
--#
-- source: t/ctype_uca.test:428
select a as like_ll from t1 where a like 'll%';
--#
-- source: t/ctype_uca.test:429
select a as like_lll from t1 where a like 'lll%';
--#
-- source: t/ctype_uca.test:430
select a as like_llll from t1 where a like 'llll%';
--#
-- source: t/ctype_uca.test:431
select a as like_lllll from t1 where a like 'lllll%';
--#
-- source: t/ctype_uca.test:432
alter table t1 convert to character set ucs2 collate ucs2_spanish2_ci;
--#
-- source: t/ctype_uca.test:440
create table t1 (
  a varchar(255),
  key a(a)
) character set utf8mb3 COLLATE utf8mb3_czech_ci;
--#
-- source: t/ctype_uca.test:445
insert into t1 values
('b'),('c'),('d'),('e'),('f'),('g'),('h'),('ch'),('i'),('j');
--#
-- source: t/ctype_uca.test:447
select * from t1 where a like 'c%';
--#
-- source: t/ctype_uca.test:448
alter table t1 convert to character set ucs2 collate ucs2_czech_ci;
--#
-- source: t/ctype_uca.test:452
set collation_connection=ucs2_unicode_ci;
--#
-- source: t/ctype_uca.test:466
SET collation_connection=utf8mb3_czech_ci;
--#
-- source: t/ctype_uca.test:469
SET collation_connection=ucs2_czech_ci;
--#
-- source: t/ctype_uca.test:489
set @@collation_connection=utf8mb3_unicode_ci;
--#
-- source: t/ctype_uca.test:493
set @@collation_connection=utf8mb3_czech_ci;
--#
-- source: t/ctype_uca.test:496
set @@collation_connection=ucs2_czech_ci;
--#
-- source: t/ctype_uca.test:507
CREATE TABLE t1 (s1 VARCHAR(10) COLLATE utf8mb3_german2_ci);
--#
-- source: t/ctype_uca.test:508
INSERT INTO t1 VALUES ('a'),('ae'),('af');
--#
-- source: t/ctype_uca.test:509
SELECT s1,hex(s1),hex(weight_string(s1)) FROM t1 ORDER BY s1;
--#
-- source: t/ctype_uca.test:515
SET collation_connection=utf8mb3_german2_ci;
--#
-- source: t/ctype_uca.test:521
SET NAMES utf8mb4 COLLATE utf8mb4_unicode_520_ci;
--#
-- source: t/ctype_uca.test:536
SHOW COLLATION LIKE 'utf8mb3_test';
--#
-- source: t/ctype_uca.test:540
CREATE TABLE t1(id INT PRIMARY KEY, c CHAR(1) COLLATE utf8mb3_test);
--#
-- source: t/ctype_uca.test:544
call mtr.add_suppression("Shift expected at '' for COLLATION : utf8mb3_test");
--#
-- source: t/ctype_uca.test:567
CREATE TABLE t1 (
        f1 CHAR(4) NOT NULL
);
--#
-- source: t/ctype_uca.test:574
SELECT DISTINCT f1 FROM t1;
--#
-- source: t/ctype_uca.test:575
SELECT SQL_BIG_RESULT DISTINCT f1 FROM t1;
--#
-- source: t/ctype_uca.test:584
CREATE TABLE t1 (
    f1 CHAR(20) COLLATE utf8mb4_0900_ai_ci  
);
--#
-- source: t/ctype_uca.test:587
INSERT INTO t1 VALUES ('ABC  ');
--#
-- source: t/ctype_uca.test:588
INSERT INTO t1 VALUES ('XYZ');
--#
-- source: t/ctype_uca.test:589
INSERT INTO t1 VALUES ('XYZ ');
--#
-- source: t/ctype_uca.test:597
SELECT CONCAT(f1, '|') FROM t1 WHERE f1 = 'XYZ';
--#
-- source: t/ctype_uca.test:598
SELECT CONCAT(f1, '|') FROM t1 WHERE f1 = 'XYZ ';
--#
-- source: t/ctype_uca.test:599
CREATE INDEX f1_index ON t1 ( f1 );
--#
-- source: t/ctype_uca.test:609
CREATE TABLE t1(c1 float);
--#
-- source: t/ctype_uca.test:610
INSERT INTO t1 VALUES
(-9999999999999),
(-99999999999999),
(-999999999999999),
(-9999999999999999);
--#
-- source: t/ctype_uca.test:615
SELECT GROUP_CONCAT(c1) FROM t1 GROUP BY c1 COLLATE utf8mb3_icelandic_ci;
--#
-- source: t/ctype_uca.test:619
CREATE TABLE t1double(c1 double);
--#
-- source: t/ctype_uca.test:620
INSERT INTO t1double values(0.00000000000002123456789123456789);
--#
-- source: t/ctype_uca.test:622
SELECT c1 FROM t1double;
--#
-- source: t/ctype_uca.test:623
SELECT CONCAT(c1) FROM t1double;
--#
-- source: t/ctype_uca.test:624
SELECT CAST(CONCAT(c1) AS DOUBLE) FROM t1double;
--#
-- source: t/ctype_uca.test:625
SELECT GROUP_CONCAT(c1) FROM t1double GROUP BY c1 COLLATE utf8mb3_icelandic_ci;
--#
-- source: t/ctype_uca.test:627
DROP TABLE t1double;
--#
-- source: t/ctype_uca.test:634
CREATE TABLE t1 (
  col_real_key double DEFAULT NULL,
  col_bigint_key bigint DEFAULT NULL
);
--#
-- source: t/ctype_uca.test:638
INSERT INTO t1 VALUES (-20162.341,8262411111801246601);
--#
-- source: t/ctype_uca.test:640
SELECT alias1.col_real_key / alias1.col_bigint_key AS field1,
       alias1.col_bigint_key AS field2
       FROM t1 AS alias1
       ORDER BY LEAST(field2, field1 COLLATE utf8mb4_croatian_ci);
--#
-- source: t/ctype_uca_myisam.test:8
CREATE TABLE t (
  c char(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
--#
-- source: t/ctype_uca_myisam.test:11
INSERT INTO t VALUES ('a'),('ab'),('aba');
--#
-- source: t/ctype_uca_myisam.test:12
ALTER TABLE t ADD INDEX (c);
--#
-- source: t/ctype_uca_myisam.test:13
SELECT c FROM t WHERE c LIKE 'a%';
--#
-- source: t/ctype_uca_myisam.test:20
CREATE TABLE t1 (
 c1 text character set ucs2 collate ucs2_polish_ci NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/ctype_uca_myisam.test:23
insert into t1 values (''),('a');
--#
-- source: t/ctype_uca_myisam.test:24
SELECT COUNT(*), c1 FROM t1 GROUP BY c1;
--#
-- source: t/ctype_ucs.test:4
call mtr.add_suppression(".InnoDB. Compare_key: table=.*, index=.*");
--#
-- source: t/ctype_ucs.test:11
SET @test_character_set= 'ucs2';
--#
-- source: t/ctype_ucs.test:12
SET @test_collation= 'ucs2_general_ci';
--#
-- source: t/ctype_ucs.test:19
SET character_set_connection=ucs2;
--#
-- source: t/ctype_ucs.test:25
create table t1 (a varchar(2) character set ucs2 collate ucs2_bin, key(a));
--#
-- source: t/ctype_ucs.test:26
insert into t1 values ('A'),('A'),('B'),('C'),('D'),('A\t');
--#
-- source: t/ctype_ucs.test:27
insert into t1 values ('A\0'),('A\0'),('A\0'),('A\0'),('AZ');
--#
-- source: t/ctype_ucs.test:28
select hex(a) from t1 where a like 'A_' order by a;
--#
-- source: t/ctype_ucs.test:29
select hex(a) from t1 ignore key(a) where a like 'A_' order by a;
--#
-- source: t/ctype_ucs.test:42
CREATE TABLE t1 (word VARCHAR(64) CHARACTER SET ucs2, word2 CHAR(64) CHARACTER SET ucs2);
--#
-- source: t/ctype_ucs.test:44
SELECT hex(word) FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs.test:45
SELECT hex(word2) FROM t1 ORDER BY word2;
--#
-- source: t/ctype_ucs.test:52
INSERT INTO t1 VALUES (X'042000200020',X'042000200020'), (X'200400200020', X'200400200020');
--#
-- source: t/ctype_ucs.test:112
create table t2(f1 Char(30));
--#
-- source: t/ctype_ucs.test:113
insert into t2 values ("103000"), ("22720000"), ("3401200"), ("78000");
--#
-- source: t/ctype_ucs.test:114
select lpad(f1, 12, "-o-/") from t2;
--#
-- source: t/ctype_ucs.test:126
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET ucs2);
--#
-- source: t/ctype_ucs.test:169
SELECT hex(cast(0xAA as char character set ucs2));
--#
-- source: t/ctype_ucs.test:175
CREATE TABLE t1 (a char(10) character set ucs2);
--#
-- source: t/ctype_ucs.test:176
INSERT INTO t1 VALUES (0xA),(0xAA),(0xAAA),(0xAAAA),(0xAAAAA);
--#
-- source: t/ctype_ucs.test:180
CREATE TABLE t1 (a varchar(10) character set ucs2);
--#
-- source: t/ctype_ucs.test:185
CREATE TABLE t1 (a text character set ucs2);
--#
-- source: t/ctype_ucs.test:190
CREATE TABLE t1 (a mediumtext character set ucs2);
--#
-- source: t/ctype_ucs.test:195
CREATE TABLE t1 (a longtext character set ucs2);
--#
-- source: t/ctype_ucs.test:208
create table t1 (s1 char character set `ucs2` collate `ucs2_czech_ci`);
--#
-- source: t/ctype_ucs.test:209
insert into t1 values ('0'),('1'),('2'),('a'),('b'),('c');
--#
-- source: t/ctype_ucs.test:210
select s1 from t1 where s1 > 'a' order by s1;
--#
-- source: t/ctype_ucs.test:217
create table t1(a char(1)) default charset = ucs2;
--#
-- source: t/ctype_ucs.test:218
insert into t1 values ('a'),('b'),('c');
--#
-- source: t/ctype_ucs.test:219
alter table t1 modify a char(5);
--#
-- source: t/ctype_ucs.test:220
select a, hex(a) from t1;
--#
-- source: t/ctype_ucs.test:227
set @ivar= 1234;
--#
-- source: t/ctype_ucs.test:228
set @str1 = 'select ?';
--#
-- source: t/ctype_ucs.test:230
prepare stmt1 from @str2;
--#
-- source: t/ctype_ucs.test:231
execute stmt1 using @ivar;
--#
-- source: t/ctype_ucs.test:238
create table t1 (a enum('x','y','z') character set ucs2);
--#
-- source: t/ctype_ucs.test:240
insert into t1 values ('x');
--#
-- source: t/ctype_ucs.test:241
insert into t1 values ('y');
--#
-- source: t/ctype_ucs.test:242
insert into t1 values ('z');
--#
-- source: t/ctype_ucs.test:243
select a, hex(a) from t1 order by a;
--#
-- source: t/ctype_ucs.test:246
insert into t1 values ('D');
--#
-- source: t/ctype_ucs.test:247
insert into t1 values ('E ');
--#
-- source: t/ctype_ucs.test:259
insert into t1 values ('x,y');
--#
-- source: t/ctype_ucs.test:268
create table t1(a enum('a','b','c')) default character set ucs2;
--#
-- source: t/ctype_ucs.test:269
insert into t1 values('a'),('b'),('c');
--#
-- source: t/ctype_ucs.test:270
alter table t1 add b char(1);
--#
-- source: t/ctype_ucs.test:272
select * from t1 order by a;
--#
-- source: t/ctype_ucs.test:275
SET collation_connection='ucs2_general_ci';
--#
-- source: t/ctype_ucs.test:281
SET collation_connection='ucs2_bin';
--#
-- source: t/ctype_ucs.test:305
SET collation_connection='ucs2_swedish_ci';
--#
-- source: t/ctype_ucs.test:306
CREATE TABLE t1 (Field1 int(10) default '0');
--#
-- source: t/ctype_ucs.test:308
INSERT INTO t1 VALUES ('-1');
--#
-- source: t/ctype_ucs.test:311
CREATE TABLE t1 (Field1 int(10) unsigned default '0');
--#
-- source: t/ctype_ucs.test:313
INSERT IGNORE INTO t1 VALUES ('-1');
--#
-- source: t/ctype_ucs.test:329
create table t1(f1 varchar(5) CHARACTER SET ucs2 COLLATE ucs2_bin NOT NULL) engine=InnoDB;
--#
-- source: t/ctype_ucs.test:331
insert into t1 values('a');
--#
-- source: t/ctype_ucs.test:332
create index t1f1 on t1(f1);
--#
-- source: t/ctype_ucs.test:333
select f1 from t1 where f1 like 'a%';
--#
-- source: t/ctype_ucs.test:339
create table t1 (utext varchar(20) character set ucs2);
--#
-- source: t/ctype_ucs.test:340
insert into t1 values ("lily");
--#
-- source: t/ctype_ucs.test:341
insert into t1 values ("river");
--#
-- source: t/ctype_ucs.test:342
prepare stmt from 'select utext from t1 where utext like ?';
--#
-- source: t/ctype_ucs.test:343
set @param1='%%';
--#
-- source: t/ctype_ucs.test:344
execute stmt using @param1;
--#
-- source: t/ctype_ucs.test:346
select utext from t1 where utext like '%%';
--#
-- source: t/ctype_ucs.test:348
deallocate prepare stmt;
--#
-- source: t/ctype_ucs.test:355
CREATE TABLE t1 (id int, s char(5) CHARACTER SET ucs2 COLLATE ucs2_unicode_ci);
--#
-- source: t/ctype_ucs.test:356
INSERT INTO t1 VALUES (1, 'ZZZZZ'), (1, 'ZZZ'), (2, 'ZZZ'), (2, 'ZZZZZ');
--#
-- source: t/ctype_ucs.test:358
SELECT id, MIN(s) FROM t1 GROUP BY id;
--#
-- source: t/ctype_ucs.test:367
drop table if exists bug20536;
--#
-- source: t/ctype_ucs.test:371
create table bug20536 (id bigint not null auto_increment primary key, name
varchar(255) character set ucs2 not null);
--#
-- source: t/ctype_ucs.test:374
select sha2(name,256) from bug20536;
--#
-- source: t/ctype_ucs.test:375
select make_set(3, name, upper(name)) from bug20536;
--#
-- source: t/ctype_ucs.test:376
select export_set(5, name, upper(name)) from bug20536;
--#
-- source: t/ctype_ucs.test:377
select export_set(5, name, upper(name), ",", 5) from bug20536;
--#
-- source: t/ctype_ucs.test:383
CREATE TABLE t1 (
  status enum('active','passive') collate latin1_general_ci 
    NOT NULL default 'passive'
);
--#
-- source: t/ctype_ucs.test:388
ALTER TABLE t1 ADD a int NOT NULL AFTER status;
--#
-- source: t/ctype_ucs.test:390
CREATE TABLE t2 (
  status enum('active','passive') collate ucs2_turkish_ci 
    NOT NULL default 'passive'
);
--#
-- source: t/ctype_ucs.test:395
ALTER TABLE t2 ADD a int NOT NULL AFTER status;
--#
-- source: t/ctype_ucs.test:413
select quote(name) from bug20536;
--#
-- source: t/ctype_ucs.test:415
drop table bug20536;
--#
-- source: t/ctype_ucs.test:421
set names ucs2;
--#
-- source: t/ctype_ucs.test:423
set names ucs2 collate ucs2_bin;
--#
-- source: t/ctype_ucs.test:425
set character_set_client= ucs2;
--#
-- source: t/ctype_ucs.test:427
set character_set_client= concat('ucs', substr('2', 1));
--#
-- source: t/ctype_ucs.test:434
CREATE TABLE t1 (a varchar(64) character set ucs2, b decimal(10,3));
--#
-- source: t/ctype_ucs.test:435
INSERT INTO t1 VALUES ("1.1", 0), ("2.1", 0);
--#
-- source: t/ctype_ucs.test:436
update t1 set b=a;
--#
-- source: t/ctype_ucs.test:458
set character_set_connection=ucs2;
--#
-- source: t/ctype_ucs.test:459
select soundex(''),soundex('he'),soundex('hello all folks'),soundex('#3556 in bugdb');
--#
-- source: t/ctype_ucs.test:460
select hex(soundex('')),hex(soundex('he')),hex(soundex('hello all folks')),hex(soundex('#3556 in bugdb'));
--#
-- source: t/ctype_ucs.test:461
select 'mood' sounds like 'mud';
--#
-- source: t/ctype_ucs.test:473
select data_type, character_octet_length, character_maximum_length
  from information_schema.columns where table_name='t1';
--#
-- source: t/ctype_ucs.test:480
create table t1 (a char(1) character set ucs2);
--#
-- source: t/ctype_ucs.test:482
select hex(group_concat(a)) from t1;
--#
-- source: t/ctype_ucs.test:483
select collation(group_concat(a)) from t1;
--#
-- source: t/ctype_ucs.test:490
select hex(group_concat(a separator ',')) from t1;
--#
-- source: t/ctype_ucs.test:491
select collation(group_concat(a separator ',')) from t1;
--#
-- source: t/ctype_ucs.test:498
create table t1 (s1 char(1) character set ascii, s2 char(1) character set ucs2);
--#
-- source: t/ctype_ucs.test:499
insert into t1 (s1) values (0x7f);
--#
-- source: t/ctype_ucs.test:500
update t1 set s2 = s1;
--#
-- source: t/ctype_ucs.test:501
select hex(s2) from t1;
--#
-- source: t/ctype_ucs.test:509
create table t1 (a varchar(15) character set ascii not null, b int);
--#
-- source: t/ctype_ucs.test:510
insert into t1 values ('a',1);
--#
-- source: t/ctype_ucs.test:534
CREATE TABLE t1 (s1 CHAR(5) CHARACTER SET UCS2);
--#
-- source: t/ctype_ucs.test:536
SET @@sql_mode=pad_char_to_full_length;
--#
-- source: t/ctype_ucs.test:537
SELECT HEX(s1) FROM t1;
--#
-- source: t/ctype_ucs.test:538
SET @@sql_mode=default;
--#
-- source: t/ctype_ucs.test:542
set collation_connection=ucs2_general_ci;
--#
-- source: t/ctype_ucs.test:554
SELECT CHARSET(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:555
SELECT CHARSET(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:556
SELECT LOWER(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:557
SELECT LOWER(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:558
SELECT UPPER(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:559
SELECT UPPER(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:560
SELECT HEX(MONTHNAME(19700101));
--#
-- source: t/ctype_ucs.test:561
SELECT HEX(DAYNAME(19700101));
--#
-- source: t/ctype_ucs.test:562
SET LC_TIME_NAMES=ru_RU;
--#
-- source: t/ctype_ucs.test:573
SET character_set_connection=latin1;
--#
-- source: t/ctype_ucs.test:598
SET collation_connection=ucs2_general_ci;
--#
-- source: t/ctype_ucs.test:606
CREATE TABLE t1 (c1 SET('','') CHARACTER SET ucs2);
--#
-- source: t/ctype_ucs.test:608
SELECT COALESCE(c1) FROM t1 ORDER BY 1;
--#
-- source: t/ctype_ucs.test:629
set collation_connection=ucs2_bin;
--#
-- source: t/ctype_ucs.test:645
INSERT INTO t1 values ('abc'),('bcd'),('abc');
--#
-- source: t/ctype_ucs.test:647
ALTER TABLE t1 ADD UNIQUE Index_1 (f1);
--#
-- source: t/ctype_ucs.test:660
SET collation_connection=ucs2_german2_ci;
--#
-- source: t/ctype_ucs.test:675
CREATE TABLE t1 (a DECIMAL(2,0));
--#
-- source: t/ctype_ucs.test:677
SET sql_mode=default;
--#
-- source: t/ctype_ucs2_def.test:4
show variables like 'collation_server';
--#
-- source: t/ctype_ucs2_def.test:9
show variables like "%character_set_ser%";
--#
-- source: t/ctype_ucs2_def.test:32
CREATE TABLE t1(col1 VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_bin NOT NULL, 
                col2 VARCHAR(32) CHARACTER SET ucs2 COLLATE ucs2_bin NOT NULL, 
                UNIQUE KEY key1 USING HASH (col1, col2)) ENGINE=MEMORY;
--#
-- source: t/ctype_ucs2_def.test:35
INSERT INTO t1 VALUES('A', 'A'), ('B', 'B'), ('C', 'C');
--#
-- source: t/ctype_ucs2_def.test:37
INSERT INTO t1 VALUES('A ', 'A ');
--#
-- source: t/ctype_ucs2_def_myisam.test:8
CREATE TABLE t1 (
  c1 CHAR(255) CHARACTER SET UCS2 COLLATE UCS2_BIN NOT NULL,
  KEY(c1)
  ) ENGINE=MyISAM;
--#
-- source: t/ctype_ucs2_def_myisam.test:12
INSERT INTO t1 VALUES ('marshall\'s');
--#
-- source: t/ctype_ucs2_def_myisam.test:13
INSERT INTO t1 VALUES ('marsh');
--#
-- source: t/ctype_ucs_myisam.test:10
CREATE TABLE t1 (word varchar(64) NOT NULL, PRIMARY KEY (word))
ENGINE=MyISAM CHARACTER SET ucs2 COLLATE ucs2_general_ci;
--#
-- source: t/ctype_ucs_myisam.test:12
INSERT INTO t1 (word) VALUES ("cat");
--#
-- source: t/ctype_ucs_myisam.test:13
SELECT * FROM t1 WHERE word LIKE "c%";
--#
-- source: t/ctype_ucs_myisam.test:14
SELECT * FROM t1 WHERE word LIKE "ca_";
--#
-- source: t/ctype_ucs_myisam.test:15
SELECT * FROM t1 WHERE word LIKE "cat";
--#
-- source: t/ctype_ucs_myisam.test:49
CREATE TABLE t1 (
   word VARCHAR(64),
   bar INT(11) default 0,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET ucs2
   COLLATE ucs2_general_ci ;
--#
-- source: t/ctype_ucs_myisam.test:57
INSERT INTO t1 (word) VALUES ("aar");
--#
-- source: t/ctype_ucs_myisam.test:58
INSERT INTO t1 (word) VALUES ("a");
--#
-- source: t/ctype_ucs_myisam.test:59
INSERT INTO t1 (word) VALUES ("aardvar");
--#
-- source: t/ctype_ucs_myisam.test:60
INSERT INTO t1 (word) VALUES ("aardvark");
--#
-- source: t/ctype_ucs_myisam.test:61
INSERT INTO t1 (word) VALUES ("aardvara");
--#
-- source: t/ctype_ucs_myisam.test:62
INSERT INTO t1 (word) VALUES ("aardvarz");
--#
-- source: t/ctype_ucs_myisam.test:63
EXPLAIN SELECT * FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:64
SELECT * FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:65
EXPLAIN SELECT word FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:66
SELECT word FROM t1 ORDER by word;
--#
-- source: t/ctype_ucs_myisam.test:73
CREATE TABLE t1 (
   word VARCHAR(64) ,
   PRIMARY KEY (word))
   ENGINE=MyISAM
   CHARSET ucs2
   COLLATE ucs2_general_ci;
--#
-- source: t/ctype_ucs_myisam.test:86
EXPLAIN SELECT * FROM t1 ORDER BY WORD;
--#
-- source: t/ctype_ucs_myisam.test:94
CREATE TABLE t1 (
   word TEXT,
   bar INT(11) AUTO_INCREMENT,
   PRIMARY KEY (bar))
   ENGINE=MyISAM
   CHARSET ucs2
   COLLATE ucs2_general_ci ;
--#
-- source: t/ctype_ucs_myisam.test:102
INSERT INTO t1 (word) VALUES ("a" );
--#
-- source: t/ctype_ucs_myisam.test:110
SELECT word FROM t1 ORDER BY word;
--#
-- source: t/ctype_ucs_myisam.test:121
CREATE TABLE t1 (
  a varchar(255) NOT NULL default '',
  KEY a (a)
) ENGINE=MyISAM DEFAULT CHARSET=ucs2 COLLATE ucs2_general_ci;
--#
-- source: t/ctype_ucs_myisam.test:125
insert into t1 values (0x803d);
--#
-- source: t/ctype_ucs_myisam.test:126
insert into t1 values (0x005b);
--#
-- source: t/ctype_ucs_myisam.test:235
insert into t1 values (repeat(0x201f, 10));
--#
-- source: t/ctype_ucs_myisam.test:236
insert into t1 values (repeat(0x2020, 10));
--#
-- source: t/ctype_ucs_myisam.test:237
insert into t1 values (repeat(0x2021, 10));
--#
-- source: t/ctype_ucs_myisam.test:239
explain select hex(a) from t1 order by a;
--#
-- source: t/ctype_ucs_myisam.test:240
select hex(a) from t1 order by a;
--#
-- source: t/ctype_ucs_myisam.test:241
alter table t1 drop index a;
--#
-- source: t/ctype_ucs_myisam.test:250
INSERT INTO t1 VALUES('abcd');
--#
-- source: t/ctype_ujis.test:10
set names ujis;
--#
-- source: t/ctype_ujis.test:17
create table t1 (c text character set ujis);
--#
-- source: t/ctype_ujis.test:18
insert into t1 values (0xa4a2),(0xa4a3);
--#
-- source: t/ctype_ujis.test:19
select hex(left(c,1)) from t1 group by c;
--#
-- source: t/ctype_ujis.test:25
select locate(0xa2a1,0xa1a2a1a3);
--#
-- source: t/ctype_ujis.test:28
select locate('he','hello');
--#
-- source: t/ctype_ujis.test:29
select locate('he','hello',2);
--#
-- source: t/ctype_ujis.test:30
select locate('lo','hello',2);
--#
-- source: t/ctype_ujis.test:31
select locate('HE','hello');
--#
-- source: t/ctype_ujis.test:32
select locate('HE','hello',2);
--#
-- source: t/ctype_ujis.test:33
select locate('LO','hello',2);
--#
-- source: t/ctype_ujis.test:34
select locate('HE','hello' collate ujis_bin);
--#
-- source: t/ctype_ujis.test:35
select locate('HE','hello' collate ujis_bin,2);
--#
-- source: t/ctype_ujis.test:36
select locate('LO','hello' collate ujis_bin,2);
--#
-- source: t/ctype_ujis.test:39
select 0xa1a2a1a3 like concat(_binary'%',0xa2a1,_binary'%');
--#
-- source: t/ctype_ujis.test:44
select 'A' like 'a' collate ujis_bin;
--#
-- source: t/ctype_ujis.test:71
insert into t1 values (0xA4A2),(0xA2A2),(0xA4A2);
--#
-- source: t/ctype_ujis.test:72
select c1 as 'no index' from t1 where c1 like cast(concat(0xA4A2, '%') as char character set ujis);
--#
-- source: t/ctype_ujis.test:73
create index idx_c1 on t1(c1);
--#
-- source: t/ctype_ujis.test:74
select c1 as 'using index' from t1 where c1 like cast(concat(0xA4A2, '%') as char character set ujis);
--#
-- source: t/ctype_ujis.test:75
select c1 as 'no index' from t1 where c1 like cast(concat('%',0xA4A2, '%') as char character set ujis);
--#
-- source: t/ctype_ujis.test:104
INSERT INTO t1 (a, b) VALUES (0, 'aaabbbcccddd');
--#
-- source: t/ctype_ujis.test:105
INSERT INTO t1 (a, b) VALUES (1, 'eeefffggghhh');
--#
-- source: t/ctype_ujis.test:106
INSERT INTO t1 (a, b) VALUES (2, 'iiijjjkkkl');
--#
-- source: t/ctype_ujis.test:107
SELECT t1.* FROM t1 WHERE b='aaabbbcccddd' ORDER BY a;
--#
-- source: t/ctype_ujis.test:108
SELECT t1.* FROM t1 WHERE b='eeefffggghhh' ORDER BY a;
--#
-- source: t/ctype_ujis.test:109
SELECT t1.* FROM t1 WHERE b='iiijjjkkkl'   ORDER BY a;
--#
-- source: t/ctype_ujis.test:112
CREATE TABLE t1(c char(1)) character set ujis;
--#
-- source: t/ctype_ujis.test:113
INSERT INTO t1 VALUES(0xA2AF);
--#
-- source: t/ctype_ujis.test:114
INSERT INTO t1 VALUES(0xA2B0);
--#
-- source: t/ctype_ujis.test:115
INSERT INTO t1 VALUES(0xA2B1);
--#
-- source: t/ctype_ujis.test:116
INSERT INTO t1 VALUES(0xA2B2);
--#
-- source: t/ctype_ujis.test:117
INSERT INTO t1 VALUES(0xA2B3);
--#
-- source: t/ctype_ujis.test:118
INSERT INTO t1 VALUES(0xA2B4);
--#
-- source: t/ctype_ujis.test:119
INSERT INTO t1 VALUES(0xA2B5);
--#
-- source: t/ctype_ujis.test:120
INSERT INTO t1 VALUES(0xA2B6);
--#
-- source: t/ctype_ujis.test:121
INSERT INTO t1 VALUES(0xA2B7);
--#
-- source: t/ctype_ujis.test:122
INSERT INTO t1 VALUES(0xA2B8);
--#
-- source: t/ctype_ujis.test:123
INSERT INTO t1 VALUES(0xA2B9);
--#
-- source: t/ctype_ujis.test:124
INSERT INTO t1 VALUES(0xA2C2);
--#
-- source: t/ctype_ujis.test:125
INSERT INTO t1 VALUES(0xA2C3);
--#
-- source: t/ctype_ujis.test:126
INSERT INTO t1 VALUES(0xA2C4);
--#
-- source: t/ctype_ujis.test:127
INSERT INTO t1 VALUES(0xA2C5);
--#
-- source: t/ctype_ujis.test:128
INSERT INTO t1 VALUES(0xA2C6);
--#
-- source: t/ctype_ujis.test:129
INSERT INTO t1 VALUES(0xA2C7);
--#
-- source: t/ctype_ujis.test:130
INSERT INTO t1 VALUES(0xA2C8);
--#
-- source: t/ctype_ujis.test:131
INSERT INTO t1 VALUES(0xA2C9);
--#
-- source: t/ctype_ujis.test:132
INSERT INTO t1 VALUES(0xA2D1);
--#
-- source: t/ctype_ujis.test:133
INSERT INTO t1 VALUES(0xA2D2);
--#
-- source: t/ctype_ujis.test:134
INSERT INTO t1 VALUES(0xA2D3);
--#
-- source: t/ctype_ujis.test:135
INSERT INTO t1 VALUES(0xA2D4);
--#
-- source: t/ctype_ujis.test:136
INSERT INTO t1 VALUES(0xA2D5);
--#
-- source: t/ctype_ujis.test:137
INSERT INTO t1 VALUES(0xA2D6);
--#
-- source: t/ctype_ujis.test:138
INSERT INTO t1 VALUES(0xA2D7);
--#
-- source: t/ctype_ujis.test:139
INSERT INTO t1 VALUES(0xA2D8);
--#
-- source: t/ctype_ujis.test:140
INSERT INTO t1 VALUES(0xA2D9);
--#
-- source: t/ctype_ujis.test:141
INSERT INTO t1 VALUES(0xA2DA);
--#
-- source: t/ctype_ujis.test:142
INSERT INTO t1 VALUES(0xA2DB);
--#
-- source: t/ctype_ujis.test:143
INSERT INTO t1 VALUES(0xA2EB);
--#
-- source: t/ctype_ujis.test:144
INSERT INTO t1 VALUES(0xA2EC);
--#
-- source: t/ctype_ujis.test:145
INSERT INTO t1 VALUES(0xA2ED);
--#
-- source: t/ctype_ujis.test:146
INSERT INTO t1 VALUES(0xA2EE);
--#
-- source: t/ctype_ujis.test:147
INSERT INTO t1 VALUES(0xA2EF);
--#
-- source: t/ctype_ujis.test:148
INSERT INTO t1 VALUES(0xA2F0);
--#
-- source: t/ctype_ujis.test:149
INSERT INTO t1 VALUES(0xA2F1);
--#
-- source: t/ctype_ujis.test:150
INSERT INTO t1 VALUES(0xA2FA);
--#
-- source: t/ctype_ujis.test:151
INSERT INTO t1 VALUES(0xA2FB);
--#
-- source: t/ctype_ujis.test:152
INSERT INTO t1 VALUES(0xA2FC);
--#
-- source: t/ctype_ujis.test:153
INSERT INTO t1 VALUES(0xA2FD);
--#
-- source: t/ctype_ujis.test:154
INSERT INTO t1 VALUES(0xA3A1);
--#
-- source: t/ctype_ujis.test:155
INSERT INTO t1 VALUES(0xA3A2);
--#
-- source: t/ctype_ujis.test:156
INSERT INTO t1 VALUES(0xA3A3);
--#
-- source: t/ctype_ujis.test:157
INSERT INTO t1 VALUES(0xA3A4);
--#
-- source: t/ctype_ujis.test:158
INSERT INTO t1 VALUES(0xA3A5);
--#
-- source: t/ctype_ujis.test:159
INSERT INTO t1 VALUES(0xA3A6);
--#
-- source: t/ctype_ujis.test:160
INSERT INTO t1 VALUES(0xA3A7);
--#
-- source: t/ctype_ujis.test:161
INSERT INTO t1 VALUES(0xA3A8);
--#
-- source: t/ctype_ujis.test:162
INSERT INTO t1 VALUES(0xA3A9);
--#
-- source: t/ctype_ujis.test:163
INSERT INTO t1 VALUES(0xA3AA);
--#
-- source: t/ctype_ujis.test:164
INSERT INTO t1 VALUES(0xA3AB);
--#
-- source: t/ctype_ujis.test:165
INSERT INTO t1 VALUES(0xA3AC);
--#
-- source: t/ctype_ujis.test:166
INSERT INTO t1 VALUES(0xA3AD);
--#
-- source: t/ctype_ujis.test:167
INSERT INTO t1 VALUES(0xA3AE);
--#
-- source: t/ctype_ujis.test:168
INSERT INTO t1 VALUES(0xA3AF);
--#
-- source: t/ctype_ujis.test:169
INSERT INTO t1 VALUES(0xA3BA);
--#
-- source: t/ctype_ujis.test:170
INSERT INTO t1 VALUES(0xA3BB);
--#
-- source: t/ctype_ujis.test:171
INSERT INTO t1 VALUES(0xA3BC);
--#
-- source: t/ctype_ujis.test:172
INSERT INTO t1 VALUES(0xA3BD);
--#
-- source: t/ctype_ujis.test:173
INSERT INTO t1 VALUES(0xA3BE);
--#
-- source: t/ctype_ujis.test:174
INSERT INTO t1 VALUES(0xA3BF);
--#
-- source: t/ctype_ujis.test:175
INSERT INTO t1 VALUES(0xA3C0);
--#
-- source: t/ctype_ujis.test:176
INSERT INTO t1 VALUES(0xA3DB);
--#
-- source: t/ctype_ujis.test:177
INSERT INTO t1 VALUES(0xA3DC);
--#
-- source: t/ctype_ujis.test:178
INSERT INTO t1 VALUES(0xA3DD);
--#
-- source: t/ctype_ujis.test:179
INSERT INTO t1 VALUES(0xA3DE);
--#
-- source: t/ctype_ujis.test:180
INSERT INTO t1 VALUES(0xA3DF);
--#
-- source: t/ctype_ujis.test:181
INSERT INTO t1 VALUES(0xA3E0);
--#
-- source: t/ctype_ujis.test:182
INSERT INTO t1 VALUES(0xA3FB);
--#
-- source: t/ctype_ujis.test:183
INSERT INTO t1 VALUES(0xA3FC);
--#
-- source: t/ctype_ujis.test:184
INSERT INTO t1 VALUES(0xA3FD);
--#
-- source: t/ctype_ujis.test:185
INSERT INTO t1 VALUES(0xA3FE);
--#
-- source: t/ctype_ujis.test:186
INSERT INTO t1 VALUES(0xA4F4);
--#
-- source: t/ctype_ujis.test:187
INSERT INTO t1 VALUES(0xA4F5);
--#
-- source: t/ctype_ujis.test:188
INSERT INTO t1 VALUES(0xA4F6);
--#
-- source: t/ctype_ujis.test:189
INSERT INTO t1 VALUES(0xA4F7);
--#
-- source: t/ctype_ujis.test:190
INSERT INTO t1 VALUES(0xA4F8);
--#
-- source: t/ctype_ujis.test:191
INSERT INTO t1 VALUES(0xA4F9);
--#
-- source: t/ctype_ujis.test:192
INSERT INTO t1 VALUES(0xA4FA);
--#
-- source: t/ctype_ujis.test:193
INSERT INTO t1 VALUES(0xA4FB);
--#
-- source: t/ctype_ujis.test:194
INSERT INTO t1 VALUES(0xA4FC);
--#
-- source: t/ctype_ujis.test:195
INSERT INTO t1 VALUES(0xA4FD);
--#
-- source: t/ctype_ujis.test:196
INSERT INTO t1 VALUES(0xA4FE);
--#
-- source: t/ctype_ujis.test:197
INSERT INTO t1 VALUES(0xA5F7);
--#
-- source: t/ctype_ujis.test:198
INSERT INTO t1 VALUES(0xA5F8);
--#
-- source: t/ctype_ujis.test:199
INSERT INTO t1 VALUES(0xA5F9);
--#
-- source: t/ctype_ujis.test:200
INSERT INTO t1 VALUES(0xA5FA);
--#
-- source: t/ctype_ujis.test:201
INSERT INTO t1 VALUES(0xA5FB);
--#
-- source: t/ctype_ujis.test:202
INSERT INTO t1 VALUES(0xA5FC);
--#
-- source: t/ctype_ujis.test:203
INSERT INTO t1 VALUES(0xA5FD);
--#
-- source: t/ctype_ujis.test:204
INSERT INTO t1 VALUES(0xA5FE);
--#
-- source: t/ctype_ujis.test:205
INSERT INTO t1 VALUES(0xA6B9);
--#
-- source: t/ctype_ujis.test:206
INSERT INTO t1 VALUES(0xA6BA);
--#
-- source: t/ctype_ujis.test:207
INSERT INTO t1 VALUES(0xA6BB);
--#
-- source: t/ctype_ujis.test:208
INSERT INTO t1 VALUES(0xA6BC);
--#
-- source: t/ctype_ujis.test:209
INSERT INTO t1 VALUES(0xA6BD);
--#
-- source: t/ctype_ujis.test:210
INSERT INTO t1 VALUES(0xA6BE);
--#
-- source: t/ctype_ujis.test:211
INSERT INTO t1 VALUES(0xA6BF);
--#
-- source: t/ctype_ujis.test:212
INSERT INTO t1 VALUES(0xA6C0);
--#
-- source: t/ctype_ujis.test:213
INSERT INTO t1 VALUES(0xA6D9);
--#
-- source: t/ctype_ujis.test:214
INSERT INTO t1 VALUES(0xA6DA);
--#
-- source: t/ctype_ujis.test:215
INSERT INTO t1 VALUES(0xA6DB);
--#
-- source: t/ctype_ujis.test:216
INSERT INTO t1 VALUES(0xA6DC);
--#
-- source: t/ctype_ujis.test:217
INSERT INTO t1 VALUES(0xA6DD);
--#
-- source: t/ctype_ujis.test:218
INSERT INTO t1 VALUES(0xA6DE);
--#
-- source: t/ctype_ujis.test:219
INSERT INTO t1 VALUES(0xA6DF);
--#
-- source: t/ctype_ujis.test:220
INSERT INTO t1 VALUES(0xA6E0);
--#
-- source: t/ctype_ujis.test:221
INSERT INTO t1 VALUES(0xA6E1);
--#
-- source: t/ctype_ujis.test:222
INSERT INTO t1 VALUES(0xA6E2);
--#
-- source: t/ctype_ujis.test:223
INSERT INTO t1 VALUES(0xA6E3);
--#
-- source: t/ctype_ujis.test:224
INSERT INTO t1 VALUES(0xA6E4);
--#
-- source: t/ctype_ujis.test:225
INSERT INTO t1 VALUES(0xA6E5);
--#
-- source: t/ctype_ujis.test:226
INSERT INTO t1 VALUES(0xA6E6);
--#
-- source: t/ctype_ujis.test:227
INSERT INTO t1 VALUES(0xA6E7);
--#
-- source: t/ctype_ujis.test:228
INSERT INTO t1 VALUES(0xA6E8);
--#
-- source: t/ctype_ujis.test:229
INSERT INTO t1 VALUES(0xA6E9);
--#
-- source: t/ctype_ujis.test:230
INSERT INTO t1 VALUES(0xA6EA);
--#
-- source: t/ctype_ujis.test:231
INSERT INTO t1 VALUES(0xA6EB);
--#
-- source: t/ctype_ujis.test:232
INSERT INTO t1 VALUES(0xA6EC);
--#
-- source: t/ctype_ujis.test:233
INSERT INTO t1 VALUES(0xA6ED);
--#
-- source: t/ctype_ujis.test:234
INSERT INTO t1 VALUES(0xA6EE);
--#
-- source: t/ctype_ujis.test:235
INSERT INTO t1 VALUES(0xA6EF);
--#
-- source: t/ctype_ujis.test:236
INSERT INTO t1 VALUES(0xA6F0);
--#
-- source: t/ctype_ujis.test:237
INSERT INTO t1 VALUES(0xA6F1);
--#
-- source: t/ctype_ujis.test:238
INSERT INTO t1 VALUES(0xA6F2);
--#
-- source: t/ctype_ujis.test:239
INSERT INTO t1 VALUES(0xA6F3);
--#
-- source: t/ctype_ujis.test:240
INSERT INTO t1 VALUES(0xA6F4);
--#
-- source: t/ctype_ujis.test:241
INSERT INTO t1 VALUES(0xA6F5);
--#
-- source: t/ctype_ujis.test:242
INSERT INTO t1 VALUES(0xA6F6);
--#
-- source: t/ctype_ujis.test:243
INSERT INTO t1 VALUES(0xA6F7);
--#
-- source: t/ctype_ujis.test:244
INSERT INTO t1 VALUES(0xA6F8);
--#
-- source: t/ctype_ujis.test:245
INSERT INTO t1 VALUES(0xA6F9);
--#
-- source: t/ctype_ujis.test:246
INSERT INTO t1 VALUES(0xA6FA);
--#
-- source: t/ctype_ujis.test:247
INSERT INTO t1 VALUES(0xA6FB);
--#
-- source: t/ctype_ujis.test:248
INSERT INTO t1 VALUES(0xA6FC);
--#
-- source: t/ctype_ujis.test:249
INSERT INTO t1 VALUES(0xA6FD);
--#
-- source: t/ctype_ujis.test:250
INSERT INTO t1 VALUES(0xA6FE);
--#
-- source: t/ctype_ujis.test:251
INSERT INTO t1 VALUES(0xA7C2);
--#
-- source: t/ctype_ujis.test:252
INSERT INTO t1 VALUES(0xA7C3);
--#
-- source: t/ctype_ujis.test:253
INSERT INTO t1 VALUES(0xA7C4);
--#
-- source: t/ctype_ujis.test:254
INSERT INTO t1 VALUES(0xA7C5);
--#
-- source: t/ctype_ujis.test:255
INSERT INTO t1 VALUES(0xA7C6);
--#
-- source: t/ctype_ujis.test:256
INSERT INTO t1 VALUES(0xA7C7);
--#
-- source: t/ctype_ujis.test:257
INSERT INTO t1 VALUES(0xA7C8);
--#
-- source: t/ctype_ujis.test:258
INSERT INTO t1 VALUES(0xA7C9);
--#
-- source: t/ctype_ujis.test:259
INSERT INTO t1 VALUES(0xA7CA);
--#
-- source: t/ctype_ujis.test:260
INSERT INTO t1 VALUES(0xA7CB);
--#
-- source: t/ctype_ujis.test:261
INSERT INTO t1 VALUES(0xA7CC);
--#
-- source: t/ctype_ujis.test:262
INSERT INTO t1 VALUES(0xA7CD);
--#
-- source: t/ctype_ujis.test:263
INSERT INTO t1 VALUES(0xA7CE);
--#
-- source: t/ctype_ujis.test:264
INSERT INTO t1 VALUES(0xA7CF);
--#
-- source: t/ctype_ujis.test:265
INSERT INTO t1 VALUES(0xA7D0);
--#
-- source: t/ctype_ujis.test:266
INSERT INTO t1 VALUES(0xA7F2);
--#
-- source: t/ctype_ujis.test:267
INSERT INTO t1 VALUES(0xA7F3);
--#
-- source: t/ctype_ujis.test:268
INSERT INTO t1 VALUES(0xA7F4);
--#
-- source: t/ctype_ujis.test:269
INSERT INTO t1 VALUES(0xA7F5);
--#
-- source: t/ctype_ujis.test:270
INSERT INTO t1 VALUES(0xA7F6);
--#
-- source: t/ctype_ujis.test:271
INSERT INTO t1 VALUES(0xA7F7);
--#
-- source: t/ctype_ujis.test:272
INSERT INTO t1 VALUES(0xA7F8);
--#
-- source: t/ctype_ujis.test:273
INSERT INTO t1 VALUES(0xA7F9);
--#
-- source: t/ctype_ujis.test:274
INSERT INTO t1 VALUES(0xA7FA);
--#
-- source: t/ctype_ujis.test:275
INSERT INTO t1 VALUES(0xA7FB);
--#
-- source: t/ctype_ujis.test:276
INSERT INTO t1 VALUES(0xA7FC);
--#
-- source: t/ctype_ujis.test:277
INSERT INTO t1 VALUES(0xA7FD);
--#
-- source: t/ctype_ujis.test:278
INSERT INTO t1 VALUES(0xA7FE);
--#
-- source: t/ctype_ujis.test:279
INSERT INTO t1 VALUES(0xA8C1);
--#
-- source: t/ctype_ujis.test:280
INSERT INTO t1 VALUES(0xA8C2);
--#
-- source: t/ctype_ujis.test:281
INSERT INTO t1 VALUES(0xA8C3);
--#
-- source: t/ctype_ujis.test:282
INSERT INTO t1 VALUES(0xA8C4);
--#
-- source: t/ctype_ujis.test:283
INSERT INTO t1 VALUES(0xA8C5);
--#
-- source: t/ctype_ujis.test:284
INSERT INTO t1 VALUES(0xA8C6);
--#
-- source: t/ctype_ujis.test:285
INSERT INTO t1 VALUES(0xA8C7);
--#
-- source: t/ctype_ujis.test:286
INSERT INTO t1 VALUES(0xA8C8);
--#
-- source: t/ctype_ujis.test:287
INSERT INTO t1 VALUES(0xA8C9);
--#
-- source: t/ctype_ujis.test:288
INSERT INTO t1 VALUES(0xA8CA);
--#
-- source: t/ctype_ujis.test:289
INSERT INTO t1 VALUES(0xA8CB);
--#
-- source: t/ctype_ujis.test:290
INSERT INTO t1 VALUES(0xA8CC);
--#
-- source: t/ctype_ujis.test:291
INSERT INTO t1 VALUES(0xA8CD);
--#
-- source: t/ctype_ujis.test:292
INSERT INTO t1 VALUES(0xA8CE);
--#
-- source: t/ctype_ujis.test:293
INSERT INTO t1 VALUES(0xA8CF);
--#
-- source: t/ctype_ujis.test:294
INSERT INTO t1 VALUES(0xA8D0);
--#
-- source: t/ctype_ujis.test:295
INSERT INTO t1 VALUES(0xA8D1);
--#
-- source: t/ctype_ujis.test:296
INSERT INTO t1 VALUES(0xA8D2);
--#
-- source: t/ctype_ujis.test:297
INSERT INTO t1 VALUES(0xA8D3);
--#
-- source: t/ctype_ujis.test:298
INSERT INTO t1 VALUES(0xA8D4);
--#
-- source: t/ctype_ujis.test:299
INSERT INTO t1 VALUES(0xA8D5);
--#
-- source: t/ctype_ujis.test:300
INSERT INTO t1 VALUES(0xA8D6);
--#
-- source: t/ctype_ujis.test:301
INSERT INTO t1 VALUES(0xA8D7);
--#
-- source: t/ctype_ujis.test:302
INSERT INTO t1 VALUES(0xA8D8);
--#
-- source: t/ctype_ujis.test:303
INSERT INTO t1 VALUES(0xA8D9);
--#
-- source: t/ctype_ujis.test:304
INSERT INTO t1 VALUES(0xA8DA);
--#
-- source: t/ctype_ujis.test:305
INSERT INTO t1 VALUES(0xA8DB);
--#
-- source: t/ctype_ujis.test:306
INSERT INTO t1 VALUES(0xA8DC);
--#
-- source: t/ctype_ujis.test:307
INSERT INTO t1 VALUES(0xA8DD);
--#
-- source: t/ctype_ujis.test:308
INSERT INTO t1 VALUES(0xA8DE);
--#
-- source: t/ctype_ujis.test:309
INSERT INTO t1 VALUES(0xA8DF);
--#
-- source: t/ctype_ujis.test:310
INSERT INTO t1 VALUES(0xA8E0);
--#
-- source: t/ctype_ujis.test:311
INSERT INTO t1 VALUES(0xA8E1);
--#
-- source: t/ctype_ujis.test:312
INSERT INTO t1 VALUES(0xA8E2);
--#
-- source: t/ctype_ujis.test:313
INSERT INTO t1 VALUES(0xA8E3);
--#
-- source: t/ctype_ujis.test:314
INSERT INTO t1 VALUES(0xA8E4);
--#
-- source: t/ctype_ujis.test:315
INSERT INTO t1 VALUES(0xA8E5);
--#
-- source: t/ctype_ujis.test:316
INSERT INTO t1 VALUES(0xA8E6);
--#
-- source: t/ctype_ujis.test:317
INSERT INTO t1 VALUES(0xA8E7);
--#
-- source: t/ctype_ujis.test:318
INSERT INTO t1 VALUES(0xA8E8);
--#
-- source: t/ctype_ujis.test:319
INSERT INTO t1 VALUES(0xA8E9);
--#
-- source: t/ctype_ujis.test:320
INSERT INTO t1 VALUES(0xA8EA);
--#
-- source: t/ctype_ujis.test:321
INSERT INTO t1 VALUES(0xA8EB);
--#
-- source: t/ctype_ujis.test:322
INSERT INTO t1 VALUES(0xA8EC);
--#
-- source: t/ctype_ujis.test:323
INSERT INTO t1 VALUES(0xA8ED);
--#
-- source: t/ctype_ujis.test:324
INSERT INTO t1 VALUES(0xA8EE);
--#
-- source: t/ctype_ujis.test:325
INSERT INTO t1 VALUES(0xA8EF);
--#
-- source: t/ctype_ujis.test:326
INSERT INTO t1 VALUES(0xA8F0);
--#
-- source: t/ctype_ujis.test:327
INSERT INTO t1 VALUES(0xA8F1);
--#
-- source: t/ctype_ujis.test:328
INSERT INTO t1 VALUES(0xA8F2);
--#
-- source: t/ctype_ujis.test:329
INSERT INTO t1 VALUES(0xA8F3);
--#
-- source: t/ctype_ujis.test:330
INSERT INTO t1 VALUES(0xA8F4);
--#
-- source: t/ctype_ujis.test:331
INSERT INTO t1 VALUES(0xA8F5);
--#
-- source: t/ctype_ujis.test:332
INSERT INTO t1 VALUES(0xA8F6);
--#
-- source: t/ctype_ujis.test:333
INSERT INTO t1 VALUES(0xA8F7);
--#
-- source: t/ctype_ujis.test:334
INSERT INTO t1 VALUES(0xA8F8);
--#
-- source: t/ctype_ujis.test:335
INSERT INTO t1 VALUES(0xA8F9);
--#
-- source: t/ctype_ujis.test:336
INSERT INTO t1 VALUES(0xA8FA);
--#
-- source: t/ctype_ujis.test:337
INSERT INTO t1 VALUES(0xA8FB);
--#
-- source: t/ctype_ujis.test:338
INSERT INTO t1 VALUES(0xA8FC);
--#
-- source: t/ctype_ujis.test:339
INSERT INTO t1 VALUES(0xA8FD);
--#
-- source: t/ctype_ujis.test:340
INSERT INTO t1 VALUES(0xA8FE);
--#
-- source: t/ctype_ujis.test:341
INSERT INTO t1 VALUES(0xA9A1);
--#
-- source: t/ctype_ujis.test:342
INSERT INTO t1 VALUES(0xA9A2);
--#
-- source: t/ctype_ujis.test:343
INSERT INTO t1 VALUES(0xA9A3);
--#
-- source: t/ctype_ujis.test:344
INSERT INTO t1 VALUES(0xA9A4);
--#
-- source: t/ctype_ujis.test:345
INSERT INTO t1 VALUES(0xA9A5);
--#
-- source: t/ctype_ujis.test:346
INSERT INTO t1 VALUES(0xA9A6);
--#
-- source: t/ctype_ujis.test:347
INSERT INTO t1 VALUES(0xA9A7);
--#
-- source: t/ctype_ujis.test:348
INSERT INTO t1 VALUES(0xA9A8);
--#
-- source: t/ctype_ujis.test:349
INSERT INTO t1 VALUES(0xA9A9);
--#
-- source: t/ctype_ujis.test:350
INSERT INTO t1 VALUES(0xA9AA);
--#
-- source: t/ctype_ujis.test:351
INSERT INTO t1 VALUES(0xA9AB);
--#
-- source: t/ctype_ujis.test:352
INSERT INTO t1 VALUES(0xA9AC);
--#
-- source: t/ctype_ujis.test:353
INSERT INTO t1 VALUES(0xA9AD);
--#
-- source: t/ctype_ujis.test:354
INSERT INTO t1 VALUES(0xA9AE);
--#
-- source: t/ctype_ujis.test:355
INSERT INTO t1 VALUES(0xA9AF);
--#
-- source: t/ctype_ujis.test:356
INSERT INTO t1 VALUES(0xA9B0);
--#
-- source: t/ctype_ujis.test:357
INSERT INTO t1 VALUES(0xA9B1);
--#
-- source: t/ctype_ujis.test:358
INSERT INTO t1 VALUES(0xA9B2);
--#
-- source: t/ctype_ujis.test:359
INSERT INTO t1 VALUES(0xA9B3);
--#
-- source: t/ctype_ujis.test:360
INSERT INTO t1 VALUES(0xA9B4);
--#
-- source: t/ctype_ujis.test:361
INSERT INTO t1 VALUES(0xA9B5);
--#
-- source: t/ctype_ujis.test:362
INSERT INTO t1 VALUES(0xA9B6);
--#
-- source: t/ctype_ujis.test:363
INSERT INTO t1 VALUES(0xA9B7);
--#
-- source: t/ctype_ujis.test:364
INSERT INTO t1 VALUES(0xA9B8);
--#
-- source: t/ctype_ujis.test:365
INSERT INTO t1 VALUES(0xA9B9);
--#
-- source: t/ctype_ujis.test:366
INSERT INTO t1 VALUES(0xA9BA);
--#
-- source: t/ctype_ujis.test:367
INSERT INTO t1 VALUES(0xA9BB);
--#
-- source: t/ctype_ujis.test:368
INSERT INTO t1 VALUES(0xA9BC);
--#
-- source: t/ctype_ujis.test:369
INSERT INTO t1 VALUES(0xA9BD);
--#
-- source: t/ctype_ujis.test:370
INSERT INTO t1 VALUES(0xA9BE);
--#
-- source: t/ctype_ujis.test:371
INSERT INTO t1 VALUES(0xA9BF);
--#
-- source: t/ctype_ujis.test:372
INSERT INTO t1 VALUES(0xA9C0);
--#
-- source: t/ctype_ujis.test:373
INSERT INTO t1 VALUES(0xA9C1);
--#
-- source: t/ctype_ujis.test:374
INSERT INTO t1 VALUES(0xA9C2);
--#
-- source: t/ctype_ujis.test:375
INSERT INTO t1 VALUES(0xA9C3);
--#
-- source: t/ctype_ujis.test:376
INSERT INTO t1 VALUES(0xA9C4);
--#
-- source: t/ctype_ujis.test:377
INSERT INTO t1 VALUES(0xA9C5);
--#
-- source: t/ctype_ujis.test:378
INSERT INTO t1 VALUES(0xA9C6);
--#
-- source: t/ctype_ujis.test:379
INSERT INTO t1 VALUES(0xA9C7);
--#
-- source: t/ctype_ujis.test:380
INSERT INTO t1 VALUES(0xA9C8);
--#
-- source: t/ctype_ujis.test:381
INSERT INTO t1 VALUES(0xA9C9);
--#
-- source: t/ctype_ujis.test:382
INSERT INTO t1 VALUES(0xA9CA);
--#
-- source: t/ctype_ujis.test:383
INSERT INTO t1 VALUES(0xA9CB);
--#
-- source: t/ctype_ujis.test:384
INSERT INTO t1 VALUES(0xA9CC);
--#
-- source: t/ctype_ujis.test:385
INSERT INTO t1 VALUES(0xA9CD);
--#
-- source: t/ctype_ujis.test:386
INSERT INTO t1 VALUES(0xA9CE);
--#
-- source: t/ctype_ujis.test:387
INSERT INTO t1 VALUES(0xA9CF);
--#
-- source: t/ctype_ujis.test:388
INSERT INTO t1 VALUES(0xA9D0);
--#
-- source: t/ctype_ujis.test:389
INSERT INTO t1 VALUES(0xA9D1);
--#
-- source: t/ctype_ujis.test:390
INSERT INTO t1 VALUES(0xA9D2);
--#
-- source: t/ctype_ujis.test:391
INSERT INTO t1 VALUES(0xA9D3);
--#
-- source: t/ctype_ujis.test:392
INSERT INTO t1 VALUES(0xA9D4);
--#
-- source: t/ctype_ujis.test:393
INSERT INTO t1 VALUES(0xA9D5);
--#
-- source: t/ctype_ujis.test:394
INSERT INTO t1 VALUES(0xA9D6);
--#
-- source: t/ctype_ujis.test:395
INSERT INTO t1 VALUES(0xA9D7);
--#
-- source: t/ctype_ujis.test:396
INSERT INTO t1 VALUES(0xA9D8);
--#
-- source: t/ctype_ujis.test:397
INSERT INTO t1 VALUES(0xA9D9);
--#
-- source: t/ctype_ujis.test:398
INSERT INTO t1 VALUES(0xA9DA);
--#
-- source: t/ctype_ujis.test:399
INSERT INTO t1 VALUES(0xA9DB);
--#
-- source: t/ctype_ujis.test:400
INSERT INTO t1 VALUES(0xA9DC);
--#
-- source: t/ctype_ujis.test:401
INSERT INTO t1 VALUES(0xA9DD);
--#
-- source: t/ctype_ujis.test:402
INSERT INTO t1 VALUES(0xA9DE);
--#
-- source: t/ctype_ujis.test:403
INSERT INTO t1 VALUES(0xA9DF);
--#
-- source: t/ctype_ujis.test:404
INSERT INTO t1 VALUES(0xA9E0);
--#
-- source: t/ctype_ujis.test:405
INSERT INTO t1 VALUES(0xA9E1);
--#
-- source: t/ctype_ujis.test:406
INSERT INTO t1 VALUES(0xA9E2);
--#
-- source: t/ctype_ujis.test:407
INSERT INTO t1 VALUES(0xA9E3);
--#
-- source: t/ctype_ujis.test:408
INSERT INTO t1 VALUES(0xA9E4);
--#
-- source: t/ctype_ujis.test:409
INSERT INTO t1 VALUES(0xA9E5);
--#
-- source: t/ctype_ujis.test:410
INSERT INTO t1 VALUES(0xA9E6);
--#
-- source: t/ctype_ujis.test:411
INSERT INTO t1 VALUES(0xA9E7);
--#
-- source: t/ctype_ujis.test:412
INSERT INTO t1 VALUES(0xA9E8);
--#
-- source: t/ctype_ujis.test:413
INSERT INTO t1 VALUES(0xA9E9);
--#
-- source: t/ctype_ujis.test:414
INSERT INTO t1 VALUES(0xA9EA);
--#
-- source: t/ctype_ujis.test:415
INSERT INTO t1 VALUES(0xA9EB);
--#
-- source: t/ctype_ujis.test:416
INSERT INTO t1 VALUES(0xA9EC);
--#
-- source: t/ctype_ujis.test:417
INSERT INTO t1 VALUES(0xA9ED);
--#
-- source: t/ctype_ujis.test:418
INSERT INTO t1 VALUES(0xA9EE);
--#
-- source: t/ctype_ujis.test:419
INSERT INTO t1 VALUES(0xA9EF);
--#
-- source: t/ctype_ujis.test:420
INSERT INTO t1 VALUES(0xA9F0);
--#
-- source: t/ctype_ujis.test:421
INSERT INTO t1 VALUES(0xA9F1);
--#
-- source: t/ctype_ujis.test:422
INSERT INTO t1 VALUES(0xA9F2);
--#
-- source: t/ctype_ujis.test:423
INSERT INTO t1 VALUES(0xA9F3);
--#
-- source: t/ctype_ujis.test:424
INSERT INTO t1 VALUES(0xA9F4);
--#
-- source: t/ctype_ujis.test:425
INSERT INTO t1 VALUES(0xA9F5);
--#
-- source: t/ctype_ujis.test:426
INSERT INTO t1 VALUES(0xA9F6);
--#
-- source: t/ctype_ujis.test:427
INSERT INTO t1 VALUES(0xA9F7);
--#
-- source: t/ctype_ujis.test:428
INSERT INTO t1 VALUES(0xA9F8);
--#
-- source: t/ctype_ujis.test:429
INSERT INTO t1 VALUES(0xA9F9);
--#
-- source: t/ctype_ujis.test:430
INSERT INTO t1 VALUES(0xA9FA);
--#
-- source: t/ctype_ujis.test:431
INSERT INTO t1 VALUES(0xA9FB);
--#
-- source: t/ctype_ujis.test:432
INSERT INTO t1 VALUES(0xA9FC);
--#
-- source: t/ctype_ujis.test:433
INSERT INTO t1 VALUES(0xA9FD);
--#
-- source: t/ctype_ujis.test:434
INSERT INTO t1 VALUES(0xA9FE);
--#
-- source: t/ctype_ujis.test:435
INSERT INTO t1 VALUES(0xAAA1);
--#
-- source: t/ctype_ujis.test:436
INSERT INTO t1 VALUES(0xAAA2);
--#
-- source: t/ctype_ujis.test:437
INSERT INTO t1 VALUES(0xAAA3);
--#
-- source: t/ctype_ujis.test:438
INSERT INTO t1 VALUES(0xAAA4);
--#
-- source: t/ctype_ujis.test:439
INSERT INTO t1 VALUES(0xAAA5);
--#
-- source: t/ctype_ujis.test:440
INSERT INTO t1 VALUES(0xAAA6);
--#
-- source: t/ctype_ujis.test:441
INSERT INTO t1 VALUES(0xAAA7);
--#
-- source: t/ctype_ujis.test:442
INSERT INTO t1 VALUES(0xAAA8);
--#
-- source: t/ctype_ujis.test:443
INSERT INTO t1 VALUES(0xAAA9);
--#
-- source: t/ctype_ujis.test:444
INSERT INTO t1 VALUES(0xAAAA);
--#
-- source: t/ctype_ujis.test:445
INSERT INTO t1 VALUES(0xAAAB);
--#
-- source: t/ctype_ujis.test:446
INSERT INTO t1 VALUES(0xAAAC);
--#
-- source: t/ctype_ujis.test:447
INSERT INTO t1 VALUES(0xAAAD);
--#
-- source: t/ctype_ujis.test:448
INSERT INTO t1 VALUES(0xAAAE);
--#
-- source: t/ctype_ujis.test:449
INSERT INTO t1 VALUES(0xAAAF);
--#
-- source: t/ctype_ujis.test:450
INSERT INTO t1 VALUES(0xAAB0);
--#
-- source: t/ctype_ujis.test:451
INSERT INTO t1 VALUES(0xAAB1);
--#
-- source: t/ctype_ujis.test:452
INSERT INTO t1 VALUES(0xAAB2);
--#
-- source: t/ctype_ujis.test:453
INSERT INTO t1 VALUES(0xAAB3);
--#
-- source: t/ctype_ujis.test:454
INSERT INTO t1 VALUES(0xAAB4);
--#
-- source: t/ctype_ujis.test:455
INSERT INTO t1 VALUES(0xAAB5);
--#
-- source: t/ctype_ujis.test:456
INSERT INTO t1 VALUES(0xAAB6);
--#
-- source: t/ctype_ujis.test:457
INSERT INTO t1 VALUES(0xAAB7);
--#
-- source: t/ctype_ujis.test:458
INSERT INTO t1 VALUES(0xAAB8);
--#
-- source: t/ctype_ujis.test:459
INSERT INTO t1 VALUES(0xAAB9);
--#
-- source: t/ctype_ujis.test:460
INSERT INTO t1 VALUES(0xAABA);
--#
-- source: t/ctype_ujis.test:461
INSERT INTO t1 VALUES(0xAABB);
--#
-- source: t/ctype_ujis.test:462
INSERT INTO t1 VALUES(0xAABC);
--#
-- source: t/ctype_ujis.test:463
INSERT INTO t1 VALUES(0xAABD);
--#
-- source: t/ctype_ujis.test:464
INSERT INTO t1 VALUES(0xAABE);
--#
-- source: t/ctype_ujis.test:465
INSERT INTO t1 VALUES(0xAABF);
--#
-- source: t/ctype_ujis.test:466
INSERT INTO t1 VALUES(0xAAC0);
--#
-- source: t/ctype_ujis.test:467
INSERT INTO t1 VALUES(0xAAC1);
--#
-- source: t/ctype_ujis.test:468
INSERT INTO t1 VALUES(0xAAC2);
--#
-- source: t/ctype_ujis.test:469
INSERT INTO t1 VALUES(0xAAC3);
--#
-- source: t/ctype_ujis.test:470
INSERT INTO t1 VALUES(0xAAC4);
--#
-- source: t/ctype_ujis.test:471
INSERT INTO t1 VALUES(0xAAC5);
--#
-- source: t/ctype_ujis.test:472
INSERT INTO t1 VALUES(0xAAC6);
--#
-- source: t/ctype_ujis.test:473
INSERT INTO t1 VALUES(0xAAC7);
--#
-- source: t/ctype_ujis.test:474
INSERT INTO t1 VALUES(0xAAC8);
--#
-- source: t/ctype_ujis.test:475
INSERT INTO t1 VALUES(0xAAC9);
--#
-- source: t/ctype_ujis.test:476
INSERT INTO t1 VALUES(0xAACA);
--#
-- source: t/ctype_ujis.test:477
INSERT INTO t1 VALUES(0xAACB);
--#
-- source: t/ctype_ujis.test:478
INSERT INTO t1 VALUES(0xAACC);
--#
-- source: t/ctype_ujis.test:479
INSERT INTO t1 VALUES(0xAACD);
--#
-- source: t/ctype_ujis.test:480
INSERT INTO t1 VALUES(0xAACE);
--#
-- source: t/ctype_ujis.test:481
INSERT INTO t1 VALUES(0xAACF);
--#
-- source: t/ctype_ujis.test:482
INSERT INTO t1 VALUES(0xAAD0);
--#
-- source: t/ctype_ujis.test:483
INSERT INTO t1 VALUES(0xAAD1);
--#
-- source: t/ctype_ujis.test:484
INSERT INTO t1 VALUES(0xAAD2);
--#
-- source: t/ctype_ujis.test:485
INSERT INTO t1 VALUES(0xAAD3);
--#
-- source: t/ctype_ujis.test:486
INSERT INTO t1 VALUES(0xAAD4);
--#
-- source: t/ctype_ujis.test:487
INSERT INTO t1 VALUES(0xAAD5);
--#
-- source: t/ctype_ujis.test:488
INSERT INTO t1 VALUES(0xAAD6);
--#
-- source: t/ctype_ujis.test:489
INSERT INTO t1 VALUES(0xAAD7);
--#
-- source: t/ctype_ujis.test:490
INSERT INTO t1 VALUES(0xAAD8);
--#
-- source: t/ctype_ujis.test:491
INSERT INTO t1 VALUES(0xAAD9);
--#
-- source: t/ctype_ujis.test:492
INSERT INTO t1 VALUES(0xAADA);
--#
-- source: t/ctype_ujis.test:493
INSERT INTO t1 VALUES(0xAADB);
--#
-- source: t/ctype_ujis.test:494
INSERT INTO t1 VALUES(0xAADC);
--#
-- source: t/ctype_ujis.test:495
INSERT INTO t1 VALUES(0xAADD);
--#
-- source: t/ctype_ujis.test:496
INSERT INTO t1 VALUES(0xAADE);
--#
-- source: t/ctype_ujis.test:497
INSERT INTO t1 VALUES(0xAADF);
--#
-- source: t/ctype_ujis.test:498
INSERT INTO t1 VALUES(0xAAE0);
--#
-- source: t/ctype_ujis.test:499
INSERT INTO t1 VALUES(0xAAE1);
--#
-- source: t/ctype_ujis.test:500
INSERT INTO t1 VALUES(0xAAE2);
--#
-- source: t/ctype_ujis.test:501
INSERT INTO t1 VALUES(0xAAE3);
--#
-- source: t/ctype_ujis.test:502
INSERT INTO t1 VALUES(0xAAE4);
--#
-- source: t/ctype_ujis.test:503
INSERT INTO t1 VALUES(0xAAE5);
--#
-- source: t/ctype_ujis.test:504
INSERT INTO t1 VALUES(0xAAE6);
--#
-- source: t/ctype_ujis.test:505
INSERT INTO t1 VALUES(0xAAE7);
--#
-- source: t/ctype_ujis.test:506
INSERT INTO t1 VALUES(0xAAE8);
--#
-- source: t/ctype_ujis.test:507
INSERT INTO t1 VALUES(0xAAE9);
--#
-- source: t/ctype_ujis.test:508
INSERT INTO t1 VALUES(0xAAEA);
--#
-- source: t/ctype_ujis.test:509
INSERT INTO t1 VALUES(0xAAEB);
--#
-- source: t/ctype_ujis.test:510
INSERT INTO t1 VALUES(0xAAEC);
--#
-- source: t/ctype_ujis.test:511
INSERT INTO t1 VALUES(0xAAED);
--#
-- source: t/ctype_ujis.test:512
INSERT INTO t1 VALUES(0xAAEE);
--#
-- source: t/ctype_ujis.test:513
INSERT INTO t1 VALUES(0xAAEF);
--#
-- source: t/ctype_ujis.test:514
INSERT INTO t1 VALUES(0xAAF0);
--#
-- source: t/ctype_ujis.test:515
INSERT INTO t1 VALUES(0xAAF1);
--#
-- source: t/ctype_ujis.test:516
INSERT INTO t1 VALUES(0xAAF2);
--#
-- source: t/ctype_ujis.test:517
INSERT INTO t1 VALUES(0xAAF3);
--#
-- source: t/ctype_ujis.test:518
INSERT INTO t1 VALUES(0xAAF4);
--#
-- source: t/ctype_ujis.test:519
INSERT INTO t1 VALUES(0xAAF5);
--#
-- source: t/ctype_ujis.test:520
INSERT INTO t1 VALUES(0xAAF6);
--#
-- source: t/ctype_ujis.test:521
INSERT INTO t1 VALUES(0xAAF7);
--#
-- source: t/ctype_ujis.test:522
INSERT INTO t1 VALUES(0xAAF8);
--#
-- source: t/ctype_ujis.test:523
INSERT INTO t1 VALUES(0xAAF9);
--#
-- source: t/ctype_ujis.test:524
INSERT INTO t1 VALUES(0xAAFA);
--#
-- source: t/ctype_ujis.test:525
INSERT INTO t1 VALUES(0xAAFB);
--#
-- source: t/ctype_ujis.test:526
INSERT INTO t1 VALUES(0xAAFC);
--#
-- source: t/ctype_ujis.test:527
INSERT INTO t1 VALUES(0xAAFD);
--#
-- source: t/ctype_ujis.test:528
INSERT INTO t1 VALUES(0xAAFE);
--#
-- source: t/ctype_ujis.test:529
INSERT INTO t1 VALUES(0xABA1);
--#
-- source: t/ctype_ujis.test:530
INSERT INTO t1 VALUES(0xABA2);
--#
-- source: t/ctype_ujis.test:531
INSERT INTO t1 VALUES(0xABA3);
--#
-- source: t/ctype_ujis.test:532
INSERT INTO t1 VALUES(0xABA4);
--#
-- source: t/ctype_ujis.test:533
INSERT INTO t1 VALUES(0xABA5);
--#
-- source: t/ctype_ujis.test:534
INSERT INTO t1 VALUES(0xABA6);
--#
-- source: t/ctype_ujis.test:535
INSERT INTO t1 VALUES(0xABA7);
--#
-- source: t/ctype_ujis.test:536
INSERT INTO t1 VALUES(0xABA8);
--#
-- source: t/ctype_ujis.test:537
INSERT INTO t1 VALUES(0xABA9);
--#
-- source: t/ctype_ujis.test:538
INSERT INTO t1 VALUES(0xABAA);
--#
-- source: t/ctype_ujis.test:539
INSERT INTO t1 VALUES(0xABAB);
--#
-- source: t/ctype_ujis.test:540
INSERT INTO t1 VALUES(0xABAC);
--#
-- source: t/ctype_ujis.test:541
INSERT INTO t1 VALUES(0xABAD);
--#
-- source: t/ctype_ujis.test:542
INSERT INTO t1 VALUES(0xABAE);
--#
-- source: t/ctype_ujis.test:543
INSERT INTO t1 VALUES(0xABAF);
--#
-- source: t/ctype_ujis.test:544
INSERT INTO t1 VALUES(0xABB0);
--#
-- source: t/ctype_ujis.test:545
INSERT INTO t1 VALUES(0xABB1);
--#
-- source: t/ctype_ujis.test:546
INSERT INTO t1 VALUES(0xABB2);
--#
-- source: t/ctype_ujis.test:547
INSERT INTO t1 VALUES(0xABB3);
--#
-- source: t/ctype_ujis.test:548
INSERT INTO t1 VALUES(0xABB4);
--#
-- source: t/ctype_ujis.test:549
INSERT INTO t1 VALUES(0xABB5);
--#
-- source: t/ctype_ujis.test:550
INSERT INTO t1 VALUES(0xABB6);
--#
-- source: t/ctype_ujis.test:551
INSERT INTO t1 VALUES(0xABB7);
--#
-- source: t/ctype_ujis.test:552
INSERT INTO t1 VALUES(0xABB8);
--#
-- source: t/ctype_ujis.test:553
INSERT INTO t1 VALUES(0xABB9);
--#
-- source: t/ctype_ujis.test:554
INSERT INTO t1 VALUES(0xABBA);
--#
-- source: t/ctype_ujis.test:555
INSERT INTO t1 VALUES(0xABBB);
--#
-- source: t/ctype_ujis.test:556
INSERT INTO t1 VALUES(0xABBC);
--#
-- source: t/ctype_ujis.test:557
INSERT INTO t1 VALUES(0xABBD);
--#
-- source: t/ctype_ujis.test:558
INSERT INTO t1 VALUES(0xABBE);
--#
-- source: t/ctype_ujis.test:559
INSERT INTO t1 VALUES(0xABBF);
--#
-- source: t/ctype_ujis.test:560
INSERT INTO t1 VALUES(0xABC0);
--#
-- source: t/ctype_ujis.test:561
INSERT INTO t1 VALUES(0xABC1);
--#
-- source: t/ctype_ujis.test:562
INSERT INTO t1 VALUES(0xABC2);
--#
-- source: t/ctype_ujis.test:563
INSERT INTO t1 VALUES(0xABC3);
--#
-- source: t/ctype_ujis.test:564
INSERT INTO t1 VALUES(0xABC4);
--#
-- source: t/ctype_ujis.test:565
INSERT INTO t1 VALUES(0xABC5);
--#
-- source: t/ctype_ujis.test:566
INSERT INTO t1 VALUES(0xABC6);
--#
-- source: t/ctype_ujis.test:567
INSERT INTO t1 VALUES(0xABC7);
--#
-- source: t/ctype_ujis.test:568
INSERT INTO t1 VALUES(0xABC8);
--#
-- source: t/ctype_ujis.test:569
INSERT INTO t1 VALUES(0xABC9);
--#
-- source: t/ctype_ujis.test:570
INSERT INTO t1 VALUES(0xABCA);
--#
-- source: t/ctype_ujis.test:571
INSERT INTO t1 VALUES(0xABCB);
--#
-- source: t/ctype_ujis.test:572
INSERT INTO t1 VALUES(0xABCC);
--#
-- source: t/ctype_ujis.test:573
INSERT INTO t1 VALUES(0xABCD);
--#
-- source: t/ctype_ujis.test:574
INSERT INTO t1 VALUES(0xABCE);
--#
-- source: t/ctype_ujis.test:575
INSERT INTO t1 VALUES(0xABCF);
--#
-- source: t/ctype_ujis.test:576
INSERT INTO t1 VALUES(0xABD0);
--#
-- source: t/ctype_ujis.test:577
INSERT INTO t1 VALUES(0xABD1);
--#
-- source: t/ctype_ujis.test:578
INSERT INTO t1 VALUES(0xABD2);
--#
-- source: t/ctype_ujis.test:579
INSERT INTO t1 VALUES(0xABD3);
--#
-- source: t/ctype_ujis.test:580
INSERT INTO t1 VALUES(0xABD4);
--#
-- source: t/ctype_ujis.test:581
INSERT INTO t1 VALUES(0xABD5);
--#
-- source: t/ctype_ujis.test:582
INSERT INTO t1 VALUES(0xABD6);
--#
-- source: t/ctype_ujis.test:583
INSERT INTO t1 VALUES(0xABD7);
--#
-- source: t/ctype_ujis.test:584
INSERT INTO t1 VALUES(0xABD8);
--#
-- source: t/ctype_ujis.test:585
INSERT INTO t1 VALUES(0xABD9);
--#
-- source: t/ctype_ujis.test:586
INSERT INTO t1 VALUES(0xABDA);
--#
-- source: t/ctype_ujis.test:587
INSERT INTO t1 VALUES(0xABDB);
--#
-- source: t/ctype_ujis.test:588
INSERT INTO t1 VALUES(0xABDC);
--#
-- source: t/ctype_ujis.test:589
INSERT INTO t1 VALUES(0xABDD);
--#
-- source: t/ctype_ujis.test:590
INSERT INTO t1 VALUES(0xABDE);
--#
-- source: t/ctype_ujis.test:591
INSERT INTO t1 VALUES(0xABDF);
--#
-- source: t/ctype_ujis.test:592
INSERT INTO t1 VALUES(0xABE0);
--#
-- source: t/ctype_ujis.test:593
INSERT INTO t1 VALUES(0xABE1);
--#
-- source: t/ctype_ujis.test:594
INSERT INTO t1 VALUES(0xABE2);
--#
-- source: t/ctype_ujis.test:595
INSERT INTO t1 VALUES(0xABE3);
--#
-- source: t/ctype_ujis.test:596
INSERT INTO t1 VALUES(0xABE4);
--#
-- source: t/ctype_ujis.test:597
INSERT INTO t1 VALUES(0xABE5);
--#
-- source: t/ctype_ujis.test:598
INSERT INTO t1 VALUES(0xABE6);
--#
-- source: t/ctype_ujis.test:599
INSERT INTO t1 VALUES(0xABE7);
--#
-- source: t/ctype_ujis.test:600
INSERT INTO t1 VALUES(0xABE8);
--#
-- source: t/ctype_ujis.test:601
INSERT INTO t1 VALUES(0xABE9);
--#
-- source: t/ctype_ujis.test:602
INSERT INTO t1 VALUES(0xABEA);
--#
-- source: t/ctype_ujis.test:603
INSERT INTO t1 VALUES(0xABEB);
--#
-- source: t/ctype_ujis.test:604
INSERT INTO t1 VALUES(0xABEC);
--#
-- source: t/ctype_ujis.test:605
INSERT INTO t1 VALUES(0xABED);
--#
-- source: t/ctype_ujis.test:606
INSERT INTO t1 VALUES(0xABEE);
--#
-- source: t/ctype_ujis.test:607
INSERT INTO t1 VALUES(0xABEF);
--#
-- source: t/ctype_ujis.test:608
INSERT INTO t1 VALUES(0xABF0);
--#
-- source: t/ctype_ujis.test:609
INSERT INTO t1 VALUES(0xABF1);
--#
-- source: t/ctype_ujis.test:610
INSERT INTO t1 VALUES(0xABF2);
--#
-- source: t/ctype_ujis.test:611
INSERT INTO t1 VALUES(0xABF3);
--#
-- source: t/ctype_ujis.test:612
INSERT INTO t1 VALUES(0xABF4);
--#
-- source: t/ctype_ujis.test:613
INSERT INTO t1 VALUES(0xABF5);
--#
-- source: t/ctype_ujis.test:614
INSERT INTO t1 VALUES(0xABF6);
--#
-- source: t/ctype_ujis.test:615
INSERT INTO t1 VALUES(0xABF7);
--#
-- source: t/ctype_ujis.test:616
INSERT INTO t1 VALUES(0xABF8);
--#
-- source: t/ctype_ujis.test:617
INSERT INTO t1 VALUES(0xABF9);
--#
-- source: t/ctype_ujis.test:618
INSERT INTO t1 VALUES(0xABFA);
--#
-- source: t/ctype_ujis.test:619
INSERT INTO t1 VALUES(0xABFB);
--#
-- source: t/ctype_ujis.test:620
INSERT INTO t1 VALUES(0xABFC);
--#
-- source: t/ctype_ujis.test:621
INSERT INTO t1 VALUES(0xABFD);
--#
-- source: t/ctype_ujis.test:622
INSERT INTO t1 VALUES(0xABFE);
--#
-- source: t/ctype_ujis.test:623
INSERT INTO t1 VALUES(0xACA1);
--#
-- source: t/ctype_ujis.test:624
INSERT INTO t1 VALUES(0xACA2);
--#
-- source: t/ctype_ujis.test:625
INSERT INTO t1 VALUES(0xACA3);
--#
-- source: t/ctype_ujis.test:626
INSERT INTO t1 VALUES(0xACA4);
--#
-- source: t/ctype_ujis.test:627
INSERT INTO t1 VALUES(0xACA5);
--#
-- source: t/ctype_ujis.test:628
INSERT INTO t1 VALUES(0xACA6);
--#
-- source: t/ctype_ujis.test:629
INSERT INTO t1 VALUES(0xACA7);
--#
-- source: t/ctype_ujis.test:630
INSERT INTO t1 VALUES(0xACA8);
--#
-- source: t/ctype_ujis.test:631
INSERT INTO t1 VALUES(0xACA9);
--#
-- source: t/ctype_ujis.test:632
INSERT INTO t1 VALUES(0xACAA);
--#
-- source: t/ctype_ujis.test:633
INSERT INTO t1 VALUES(0xACAB);
--#
-- source: t/ctype_ujis.test:634
INSERT INTO t1 VALUES(0xACAC);
--#
-- source: t/ctype_ujis.test:635
INSERT INTO t1 VALUES(0xACAD);
--#
-- source: t/ctype_ujis.test:636
INSERT INTO t1 VALUES(0xACAE);
--#
-- source: t/ctype_ujis.test:637
INSERT INTO t1 VALUES(0xACAF);
--#
-- source: t/ctype_ujis.test:638
INSERT INTO t1 VALUES(0xACB0);
--#
-- source: t/ctype_ujis.test:639
INSERT INTO t1 VALUES(0xACB1);
--#
-- source: t/ctype_ujis.test:640
INSERT INTO t1 VALUES(0xACB2);
--#
-- source: t/ctype_ujis.test:641
INSERT INTO t1 VALUES(0xACB3);
--#
-- source: t/ctype_ujis.test:642
INSERT INTO t1 VALUES(0xACB4);
--#
-- source: t/ctype_ujis.test:643
INSERT INTO t1 VALUES(0xACB5);
--#
-- source: t/ctype_ujis.test:644
INSERT INTO t1 VALUES(0xACB6);
--#
-- source: t/ctype_ujis.test:645
INSERT INTO t1 VALUES(0xACB7);
--#
-- source: t/ctype_ujis.test:646
INSERT INTO t1 VALUES(0xACB8);
--#
-- source: t/ctype_ujis.test:647
INSERT INTO t1 VALUES(0xACB9);
--#
-- source: t/ctype_ujis.test:648
INSERT INTO t1 VALUES(0xACBA);
--#
-- source: t/ctype_ujis.test:649
INSERT INTO t1 VALUES(0xACBB);
--#
-- source: t/ctype_ujis.test:650
INSERT INTO t1 VALUES(0xACBC);
--#
-- source: t/ctype_ujis.test:651
INSERT INTO t1 VALUES(0xACBD);
--#
-- source: t/ctype_ujis.test:652
INSERT INTO t1 VALUES(0xACBE);
--#
-- source: t/ctype_ujis.test:653
INSERT INTO t1 VALUES(0xACBF);
--#
-- source: t/ctype_ujis.test:654
INSERT INTO t1 VALUES(0xACC0);
--#
-- source: t/ctype_ujis.test:655
INSERT INTO t1 VALUES(0xACC1);
--#
-- source: t/ctype_ujis.test:656
INSERT INTO t1 VALUES(0xACC2);
--#
-- source: t/ctype_ujis.test:657
INSERT INTO t1 VALUES(0xACC3);
--#
-- source: t/ctype_ujis.test:658
INSERT INTO t1 VALUES(0xACC4);
--#
-- source: t/ctype_ujis.test:659
INSERT INTO t1 VALUES(0xACC5);
--#
-- source: t/ctype_ujis.test:660
INSERT INTO t1 VALUES(0xACC6);
--#
-- source: t/ctype_ujis.test:661
INSERT INTO t1 VALUES(0xACC7);
--#
-- source: t/ctype_ujis.test:662
INSERT INTO t1 VALUES(0xACC8);
--#
-- source: t/ctype_ujis.test:663
INSERT INTO t1 VALUES(0xACC9);
--#
-- source: t/ctype_ujis.test:664
INSERT INTO t1 VALUES(0xACCA);
--#
-- source: t/ctype_ujis.test:665
INSERT INTO t1 VALUES(0xACCB);
--#
-- source: t/ctype_ujis.test:666
INSERT INTO t1 VALUES(0xACCC);
--#
-- source: t/ctype_ujis.test:667
INSERT INTO t1 VALUES(0xACCD);
--#
-- source: t/ctype_ujis.test:668
INSERT INTO t1 VALUES(0xACCE);
--#
-- source: t/ctype_ujis.test:669
INSERT INTO t1 VALUES(0xACCF);
--#
-- source: t/ctype_ujis.test:670
INSERT INTO t1 VALUES(0xACD0);
--#
-- source: t/ctype_ujis.test:671
INSERT INTO t1 VALUES(0xACD1);
--#
-- source: t/ctype_ujis.test:672
INSERT INTO t1 VALUES(0xACD2);
--#
-- source: t/ctype_ujis.test:673
INSERT INTO t1 VALUES(0xACD3);
--#
-- source: t/ctype_ujis.test:674
INSERT INTO t1 VALUES(0xACD4);
--#
-- source: t/ctype_ujis.test:675
INSERT INTO t1 VALUES(0xACD5);
--#
-- source: t/ctype_ujis.test:676
INSERT INTO t1 VALUES(0xACD6);
--#
-- source: t/ctype_ujis.test:677
INSERT INTO t1 VALUES(0xACD7);
--#
-- source: t/ctype_ujis.test:678
INSERT INTO t1 VALUES(0xACD8);
--#
-- source: t/ctype_ujis.test:679
INSERT INTO t1 VALUES(0xACD9);
--#
-- source: t/ctype_ujis.test:680
INSERT INTO t1 VALUES(0xACDA);
--#
-- source: t/ctype_ujis.test:681
INSERT INTO t1 VALUES(0xACDB);
--#
-- source: t/ctype_ujis.test:682
INSERT INTO t1 VALUES(0xACDC);
--#
-- source: t/ctype_ujis.test:683
INSERT INTO t1 VALUES(0xACDD);
--#
-- source: t/ctype_ujis.test:684
INSERT INTO t1 VALUES(0xACDE);
--#
-- source: t/ctype_ujis.test:685
INSERT INTO t1 VALUES(0xACDF);
--#
-- source: t/ctype_ujis.test:686
INSERT INTO t1 VALUES(0xACE0);
--#
-- source: t/ctype_ujis.test:687
INSERT INTO t1 VALUES(0xACE1);
--#
-- source: t/ctype_ujis.test:688
INSERT INTO t1 VALUES(0xACE2);
--#
-- source: t/ctype_ujis.test:689
INSERT INTO t1 VALUES(0xACE3);
--#
-- source: t/ctype_ujis.test:690
INSERT INTO t1 VALUES(0xACE4);
--#
-- source: t/ctype_ujis.test:691
INSERT INTO t1 VALUES(0xACE5);
--#
-- source: t/ctype_ujis.test:692
INSERT INTO t1 VALUES(0xACE6);
--#
-- source: t/ctype_ujis.test:693
INSERT INTO t1 VALUES(0xACE7);
--#
-- source: t/ctype_ujis.test:694
INSERT INTO t1 VALUES(0xACE8);
--#
-- source: t/ctype_ujis.test:695
INSERT INTO t1 VALUES(0xACE9);
--#
-- source: t/ctype_ujis.test:696
INSERT INTO t1 VALUES(0xACEA);
--#
-- source: t/ctype_ujis.test:697
INSERT INTO t1 VALUES(0xACEB);
--#
-- source: t/ctype_ujis.test:698
INSERT INTO t1 VALUES(0xACEC);
--#
-- source: t/ctype_ujis.test:699
INSERT INTO t1 VALUES(0xACED);
--#
-- source: t/ctype_ujis.test:700
INSERT INTO t1 VALUES(0xACEE);
--#
-- source: t/ctype_ujis.test:701
INSERT INTO t1 VALUES(0xACEF);
--#
-- source: t/ctype_ujis.test:702
INSERT INTO t1 VALUES(0xACF0);
--#
-- source: t/ctype_ujis.test:703
INSERT INTO t1 VALUES(0xACF1);
--#
-- source: t/ctype_ujis.test:704
INSERT INTO t1 VALUES(0xACF2);
--#
-- source: t/ctype_ujis.test:705
INSERT INTO t1 VALUES(0xACF3);
--#
-- source: t/ctype_ujis.test:706
INSERT INTO t1 VALUES(0xACF4);
--#
-- source: t/ctype_ujis.test:707
INSERT INTO t1 VALUES(0xACF5);
--#
-- source: t/ctype_ujis.test:708
INSERT INTO t1 VALUES(0xACF6);
--#
-- source: t/ctype_ujis.test:709
INSERT INTO t1 VALUES(0xACF7);
--#
-- source: t/ctype_ujis.test:710
INSERT INTO t1 VALUES(0xACF8);
--#
-- source: t/ctype_ujis.test:711
INSERT INTO t1 VALUES(0xACF9);
--#
-- source: t/ctype_ujis.test:712
INSERT INTO t1 VALUES(0xACFA);
--#
-- source: t/ctype_ujis.test:713
INSERT INTO t1 VALUES(0xACFB);
--#
-- source: t/ctype_ujis.test:714
INSERT INTO t1 VALUES(0xACFC);
--#
-- source: t/ctype_ujis.test:715
INSERT INTO t1 VALUES(0xACFD);
--#
-- source: t/ctype_ujis.test:716
INSERT INTO t1 VALUES(0xACFE);
--#
-- source: t/ctype_ujis.test:717
INSERT INTO t1 VALUES(0xADA1);
--#
-- source: t/ctype_ujis.test:718
INSERT INTO t1 VALUES(0xADA2);
--#
-- source: t/ctype_ujis.test:719
INSERT INTO t1 VALUES(0xADA3);
--#
-- source: t/ctype_ujis.test:720
INSERT INTO t1 VALUES(0xADA4);
--#
-- source: t/ctype_ujis.test:721
INSERT INTO t1 VALUES(0xADA5);
--#
-- source: t/ctype_ujis.test:722
INSERT INTO t1 VALUES(0xADA6);
--#
-- source: t/ctype_ujis.test:723
INSERT INTO t1 VALUES(0xADA7);
--#
-- source: t/ctype_ujis.test:724
INSERT INTO t1 VALUES(0xADA8);
--#
-- source: t/ctype_ujis.test:725
INSERT INTO t1 VALUES(0xADA9);
--#
-- source: t/ctype_ujis.test:726
INSERT INTO t1 VALUES(0xADAA);
--#
-- source: t/ctype_ujis.test:727
INSERT INTO t1 VALUES(0xADAB);
--#
-- source: t/ctype_ujis.test:728
INSERT INTO t1 VALUES(0xADAC);
--#
-- source: t/ctype_ujis.test:729
INSERT INTO t1 VALUES(0xADAD);
--#
-- source: t/ctype_ujis.test:730
INSERT INTO t1 VALUES(0xADAE);
--#
-- source: t/ctype_ujis.test:731
INSERT INTO t1 VALUES(0xADAF);
--#
-- source: t/ctype_ujis.test:732
INSERT INTO t1 VALUES(0xADB0);
--#
-- source: t/ctype_ujis.test:733
INSERT INTO t1 VALUES(0xADB1);
--#
-- source: t/ctype_ujis.test:734
INSERT INTO t1 VALUES(0xADB2);
--#
-- source: t/ctype_ujis.test:735
INSERT INTO t1 VALUES(0xADB3);
--#
-- source: t/ctype_ujis.test:736
INSERT INTO t1 VALUES(0xADB4);
--#
-- source: t/ctype_ujis.test:737
INSERT INTO t1 VALUES(0xADB5);
--#
-- source: t/ctype_ujis.test:738
INSERT INTO t1 VALUES(0xADB6);
--#
-- source: t/ctype_ujis.test:739
INSERT INTO t1 VALUES(0xADB7);
--#
-- source: t/ctype_ujis.test:740
INSERT INTO t1 VALUES(0xADB8);
--#
-- source: t/ctype_ujis.test:741
INSERT INTO t1 VALUES(0xADB9);
--#
-- source: t/ctype_ujis.test:742
INSERT INTO t1 VALUES(0xADBA);
--#
-- source: t/ctype_ujis.test:743
INSERT INTO t1 VALUES(0xADBB);
--#
-- source: t/ctype_ujis.test:744
INSERT INTO t1 VALUES(0xADBC);
--#
-- source: t/ctype_ujis.test:745
INSERT INTO t1 VALUES(0xADBD);
--#
-- source: t/ctype_ujis.test:746
INSERT INTO t1 VALUES(0xADBE);
--#
-- source: t/ctype_ujis.test:747
INSERT INTO t1 VALUES(0xADBF);
--#
-- source: t/ctype_ujis.test:748
INSERT INTO t1 VALUES(0xADC0);
--#
-- source: t/ctype_ujis.test:749
INSERT INTO t1 VALUES(0xADC1);
--#
-- source: t/ctype_ujis.test:750
INSERT INTO t1 VALUES(0xADC2);
--#
-- source: t/ctype_ujis.test:751
INSERT INTO t1 VALUES(0xADC3);
--#
-- source: t/ctype_ujis.test:752
INSERT INTO t1 VALUES(0xADC4);
--#
-- source: t/ctype_ujis.test:753
INSERT INTO t1 VALUES(0xADC5);
--#
-- source: t/ctype_ujis.test:754
INSERT INTO t1 VALUES(0xADC6);
--#
-- source: t/ctype_ujis.test:755
INSERT INTO t1 VALUES(0xADC7);
--#
-- source: t/ctype_ujis.test:756
INSERT INTO t1 VALUES(0xADC8);
--#
-- source: t/ctype_ujis.test:757
INSERT INTO t1 VALUES(0xADC9);
--#
-- source: t/ctype_ujis.test:758
INSERT INTO t1 VALUES(0xADCA);
--#
-- source: t/ctype_ujis.test:759
INSERT INTO t1 VALUES(0xADCB);
--#
-- source: t/ctype_ujis.test:760
INSERT INTO t1 VALUES(0xADCC);
--#
-- source: t/ctype_ujis.test:761
INSERT INTO t1 VALUES(0xADCD);
--#
-- source: t/ctype_ujis.test:762
INSERT INTO t1 VALUES(0xADCE);
--#
-- source: t/ctype_ujis.test:763
INSERT INTO t1 VALUES(0xADCF);
--#
-- source: t/ctype_ujis.test:764
INSERT INTO t1 VALUES(0xADD0);
--#
-- source: t/ctype_ujis.test:765
INSERT INTO t1 VALUES(0xADD1);
--#
-- source: t/ctype_ujis.test:766
INSERT INTO t1 VALUES(0xADD2);
--#
-- source: t/ctype_ujis.test:767
INSERT INTO t1 VALUES(0xADD3);
--#
-- source: t/ctype_ujis.test:768
INSERT INTO t1 VALUES(0xADD4);
--#
-- source: t/ctype_ujis.test:769
INSERT INTO t1 VALUES(0xADD5);
--#
-- source: t/ctype_ujis.test:770
INSERT INTO t1 VALUES(0xADD6);
--#
-- source: t/ctype_ujis.test:771
INSERT INTO t1 VALUES(0xADD7);
--#
-- source: t/ctype_ujis.test:772
INSERT INTO t1 VALUES(0xADD8);
--#
-- source: t/ctype_ujis.test:773
INSERT INTO t1 VALUES(0xADD9);
--#
-- source: t/ctype_ujis.test:774
INSERT INTO t1 VALUES(0xADDA);
--#
-- source: t/ctype_ujis.test:775
INSERT INTO t1 VALUES(0xADDB);
--#
-- source: t/ctype_ujis.test:776
INSERT INTO t1 VALUES(0xADDC);
--#
-- source: t/ctype_ujis.test:777
INSERT INTO t1 VALUES(0xADDD);
--#
-- source: t/ctype_ujis.test:778
INSERT INTO t1 VALUES(0xADDE);
--#
-- source: t/ctype_ujis.test:779
INSERT INTO t1 VALUES(0xADDF);
--#
-- source: t/ctype_ujis.test:780
INSERT INTO t1 VALUES(0xADE0);
--#
-- source: t/ctype_ujis.test:781
INSERT INTO t1 VALUES(0xADE1);
--#
-- source: t/ctype_ujis.test:782
INSERT INTO t1 VALUES(0xADE2);
--#
-- source: t/ctype_ujis.test:783
INSERT INTO t1 VALUES(0xADE3);
--#
-- source: t/ctype_ujis.test:784
INSERT INTO t1 VALUES(0xADE4);
--#
-- source: t/ctype_ujis.test:785
INSERT INTO t1 VALUES(0xADE5);
--#
-- source: t/ctype_ujis.test:786
INSERT INTO t1 VALUES(0xADE6);
--#
-- source: t/ctype_ujis.test:787
INSERT INTO t1 VALUES(0xADE7);
--#
-- source: t/ctype_ujis.test:788
INSERT INTO t1 VALUES(0xADE8);
--#
-- source: t/ctype_ujis.test:789
INSERT INTO t1 VALUES(0xADE9);
--#
-- source: t/ctype_ujis.test:790
INSERT INTO t1 VALUES(0xADEA);
--#
-- source: t/ctype_ujis.test:791
INSERT INTO t1 VALUES(0xADEB);
--#
-- source: t/ctype_ujis.test:792
INSERT INTO t1 VALUES(0xADEC);
--#
-- source: t/ctype_ujis.test:793
INSERT INTO t1 VALUES(0xADED);
--#
-- source: t/ctype_ujis.test:794
INSERT INTO t1 VALUES(0xADEE);
--#
-- source: t/ctype_ujis.test:795
INSERT INTO t1 VALUES(0xADEF);
--#
-- source: t/ctype_ujis.test:796
INSERT INTO t1 VALUES(0xADF0);
--#
-- source: t/ctype_ujis.test:797
INSERT INTO t1 VALUES(0xADF1);
--#
-- source: t/ctype_ujis.test:798
INSERT INTO t1 VALUES(0xADF2);
--#
-- source: t/ctype_ujis.test:799
INSERT INTO t1 VALUES(0xADF3);
--#
-- source: t/ctype_ujis.test:800
INSERT INTO t1 VALUES(0xADF4);
--#
-- source: t/ctype_ujis.test:801
INSERT INTO t1 VALUES(0xADF5);
--#
-- source: t/ctype_ujis.test:802
INSERT INTO t1 VALUES(0xADF6);
--#
-- source: t/ctype_ujis.test:803
INSERT INTO t1 VALUES(0xADF7);
--#
-- source: t/ctype_ujis.test:804
INSERT INTO t1 VALUES(0xADF8);
--#
-- source: t/ctype_ujis.test:805
INSERT INTO t1 VALUES(0xADF9);
--#
-- source: t/ctype_ujis.test:806
INSERT INTO t1 VALUES(0xADFA);
--#
-- source: t/ctype_ujis.test:807
INSERT INTO t1 VALUES(0xADFB);
--#
-- source: t/ctype_ujis.test:808
INSERT INTO t1 VALUES(0xADFC);
--#
-- source: t/ctype_ujis.test:809
INSERT INTO t1 VALUES(0xADFD);
--#
-- source: t/ctype_ujis.test:810
INSERT INTO t1 VALUES(0xADFE);
--#
-- source: t/ctype_ujis.test:811
INSERT INTO t1 VALUES(0xAEA1);
--#
-- source: t/ctype_ujis.test:812
INSERT INTO t1 VALUES(0xAEA2);
--#
-- source: t/ctype_ujis.test:813
INSERT INTO t1 VALUES(0xAEA3);
--#
-- source: t/ctype_ujis.test:814
INSERT INTO t1 VALUES(0xAEA4);
--#
-- source: t/ctype_ujis.test:815
INSERT INTO t1 VALUES(0xAEA5);
--#
-- source: t/ctype_ujis.test:816
INSERT INTO t1 VALUES(0xAEA6);
--#
-- source: t/ctype_ujis.test:817
INSERT INTO t1 VALUES(0xAEA7);
--#
-- source: t/ctype_ujis.test:818
INSERT INTO t1 VALUES(0xAEA8);
--#
-- source: t/ctype_ujis.test:819
INSERT INTO t1 VALUES(0xAEA9);
--#
-- source: t/ctype_ujis.test:820
INSERT INTO t1 VALUES(0xAEAA);
--#
-- source: t/ctype_ujis.test:821
INSERT INTO t1 VALUES(0xAEAB);
--#
-- source: t/ctype_ujis.test:822
INSERT INTO t1 VALUES(0xAEAC);
--#
-- source: t/ctype_ujis.test:823
INSERT INTO t1 VALUES(0xAEAD);
--#
-- source: t/ctype_ujis.test:824
INSERT INTO t1 VALUES(0xAEAE);
--#
-- source: t/ctype_ujis.test:825
INSERT INTO t1 VALUES(0xAEAF);
--#
-- source: t/ctype_ujis.test:826
INSERT INTO t1 VALUES(0xAEB0);
--#
-- source: t/ctype_ujis.test:827
INSERT INTO t1 VALUES(0xAEB1);
--#
-- source: t/ctype_ujis.test:828
INSERT INTO t1 VALUES(0xAEB2);
--#
-- source: t/ctype_ujis.test:829
INSERT INTO t1 VALUES(0xAEB3);
--#
-- source: t/ctype_ujis.test:830
INSERT INTO t1 VALUES(0xAEB4);
--#
-- source: t/ctype_ujis.test:831
INSERT INTO t1 VALUES(0xAEB5);
--#
-- source: t/ctype_ujis.test:832
INSERT INTO t1 VALUES(0xAEB6);
--#
-- source: t/ctype_ujis.test:833
INSERT INTO t1 VALUES(0xAEB7);
--#
-- source: t/ctype_ujis.test:834
INSERT INTO t1 VALUES(0xAEB8);
--#
-- source: t/ctype_ujis.test:835
INSERT INTO t1 VALUES(0xAEB9);
--#
-- source: t/ctype_ujis.test:836
INSERT INTO t1 VALUES(0xAEBA);
--#
-- source: t/ctype_ujis.test:837
INSERT INTO t1 VALUES(0xAEBB);
--#
-- source: t/ctype_ujis.test:838
INSERT INTO t1 VALUES(0xAEBC);
--#
-- source: t/ctype_ujis.test:839
INSERT INTO t1 VALUES(0xAEBD);
--#
-- source: t/ctype_ujis.test:840
INSERT INTO t1 VALUES(0xAEBE);
--#
-- source: t/ctype_ujis.test:841
INSERT INTO t1 VALUES(0xAEBF);
--#
-- source: t/ctype_ujis.test:842
INSERT INTO t1 VALUES(0xAEC0);
--#
-- source: t/ctype_ujis.test:843
INSERT INTO t1 VALUES(0xAEC1);
--#
-- source: t/ctype_ujis.test:844
INSERT INTO t1 VALUES(0xAEC2);
--#
-- source: t/ctype_ujis.test:845
INSERT INTO t1 VALUES(0xAEC3);
--#
-- source: t/ctype_ujis.test:846
INSERT INTO t1 VALUES(0xAEC4);
--#
-- source: t/ctype_ujis.test:847
INSERT INTO t1 VALUES(0xAEC5);
--#
-- source: t/ctype_ujis.test:848
INSERT INTO t1 VALUES(0xAEC6);
--#
-- source: t/ctype_ujis.test:849
INSERT INTO t1 VALUES(0xAEC7);
--#
-- source: t/ctype_ujis.test:850
INSERT INTO t1 VALUES(0xAEC8);
--#
-- source: t/ctype_ujis.test:851
INSERT INTO t1 VALUES(0xAEC9);
--#
-- source: t/ctype_ujis.test:852
INSERT INTO t1 VALUES(0xAECA);
--#
-- source: t/ctype_ujis.test:853
INSERT INTO t1 VALUES(0xAECB);
--#
-- source: t/ctype_ujis.test:854
INSERT INTO t1 VALUES(0xAECC);
--#
-- source: t/ctype_ujis.test:855
INSERT INTO t1 VALUES(0xAECD);
--#
-- source: t/ctype_ujis.test:856
INSERT INTO t1 VALUES(0xAECE);
--#
-- source: t/ctype_ujis.test:857
INSERT INTO t1 VALUES(0xAECF);
--#
-- source: t/ctype_ujis.test:858
INSERT INTO t1 VALUES(0xAED0);
--#
-- source: t/ctype_ujis.test:859
INSERT INTO t1 VALUES(0xAED1);
--#
-- source: t/ctype_ujis.test:860
INSERT INTO t1 VALUES(0xAED2);
--#
-- source: t/ctype_ujis.test:861
INSERT INTO t1 VALUES(0xAED3);
--#
-- source: t/ctype_ujis.test:862
INSERT INTO t1 VALUES(0xAED4);
--#
-- source: t/ctype_ujis.test:863
INSERT INTO t1 VALUES(0xAED5);
--#
-- source: t/ctype_ujis.test:864
INSERT INTO t1 VALUES(0xAED6);
--#
-- source: t/ctype_ujis.test:865
INSERT INTO t1 VALUES(0xAED7);
--#
-- source: t/ctype_ujis.test:866
INSERT INTO t1 VALUES(0xAED8);
--#
-- source: t/ctype_ujis.test:867
INSERT INTO t1 VALUES(0xAED9);
--#
-- source: t/ctype_ujis.test:868
INSERT INTO t1 VALUES(0xAEDA);
--#
-- source: t/ctype_ujis.test:869
INSERT INTO t1 VALUES(0xAEDB);
--#
-- source: t/ctype_ujis.test:870
INSERT INTO t1 VALUES(0xAEDC);
--#
-- source: t/ctype_ujis.test:871
INSERT INTO t1 VALUES(0xAEDD);
--#
-- source: t/ctype_ujis.test:872
INSERT INTO t1 VALUES(0xAEDE);
--#
-- source: t/ctype_ujis.test:873
INSERT INTO t1 VALUES(0xAEDF);
--#
-- source: t/ctype_ujis.test:874
INSERT INTO t1 VALUES(0xAEE0);
--#
-- source: t/ctype_ujis.test:875
INSERT INTO t1 VALUES(0xAEE1);
--#
-- source: t/ctype_ujis.test:876
INSERT INTO t1 VALUES(0xAEE2);
--#
-- source: t/ctype_ujis.test:877
INSERT INTO t1 VALUES(0xAEE3);
--#
-- source: t/ctype_ujis.test:878
INSERT INTO t1 VALUES(0xAEE4);
--#
-- source: t/ctype_ujis.test:879
INSERT INTO t1 VALUES(0xAEE5);
--#
-- source: t/ctype_ujis.test:880
INSERT INTO t1 VALUES(0xAEE6);
--#
-- source: t/ctype_ujis.test:881
INSERT INTO t1 VALUES(0xAEE7);
--#
-- source: t/ctype_ujis.test:882
INSERT INTO t1 VALUES(0xAEE8);
--#
-- source: t/ctype_ujis.test:883
INSERT INTO t1 VALUES(0xAEE9);
--#
-- source: t/ctype_ujis.test:884
INSERT INTO t1 VALUES(0xAEEA);
--#
-- source: t/ctype_ujis.test:885
INSERT INTO t1 VALUES(0xAEEB);
--#
-- source: t/ctype_ujis.test:886
INSERT INTO t1 VALUES(0xAEEC);
--#
-- source: t/ctype_ujis.test:887
INSERT INTO t1 VALUES(0xAEED);
--#
-- source: t/ctype_ujis.test:888
INSERT INTO t1 VALUES(0xAEEE);
--#
-- source: t/ctype_ujis.test:889
INSERT INTO t1 VALUES(0xAEEF);
--#
-- source: t/ctype_ujis.test:890
INSERT INTO t1 VALUES(0xAEF0);
--#
-- source: t/ctype_ujis.test:891
INSERT INTO t1 VALUES(0xAEF1);
--#
-- source: t/ctype_ujis.test:892
INSERT INTO t1 VALUES(0xAEF2);
--#
-- source: t/ctype_ujis.test:893
INSERT INTO t1 VALUES(0xAEF3);
--#
-- source: t/ctype_ujis.test:894
INSERT INTO t1 VALUES(0xAEF4);
--#
-- source: t/ctype_ujis.test:895
INSERT INTO t1 VALUES(0xAEF5);
--#
-- source: t/ctype_ujis.test:896
INSERT INTO t1 VALUES(0xAEF6);
--#
-- source: t/ctype_ujis.test:897
INSERT INTO t1 VALUES(0xAEF7);
--#
-- source: t/ctype_ujis.test:898
INSERT INTO t1 VALUES(0xAEF8);
--#
-- source: t/ctype_ujis.test:899
INSERT INTO t1 VALUES(0xAEF9);
--#
-- source: t/ctype_ujis.test:900
INSERT INTO t1 VALUES(0xAEFA);
--#
-- source: t/ctype_ujis.test:901
INSERT INTO t1 VALUES(0xAEFB);
--#
-- source: t/ctype_ujis.test:902
INSERT INTO t1 VALUES(0xAEFC);
--#
-- source: t/ctype_ujis.test:903
INSERT INTO t1 VALUES(0xAEFD);
--#
-- source: t/ctype_ujis.test:904
INSERT INTO t1 VALUES(0xAEFE);
--#
-- source: t/ctype_ujis.test:905
INSERT INTO t1 VALUES(0xAFA1);
--#
-- source: t/ctype_ujis.test:906
INSERT INTO t1 VALUES(0xAFA2);
--#
-- source: t/ctype_ujis.test:907
INSERT INTO t1 VALUES(0xAFA3);
--#
-- source: t/ctype_ujis.test:908
INSERT INTO t1 VALUES(0xAFA4);
--#
-- source: t/ctype_ujis.test:909
INSERT INTO t1 VALUES(0xAFA5);
--#
-- source: t/ctype_ujis.test:910
INSERT INTO t1 VALUES(0xAFA6);
--#
-- source: t/ctype_ujis.test:911
INSERT INTO t1 VALUES(0xAFA7);
--#
-- source: t/ctype_ujis.test:912
INSERT INTO t1 VALUES(0xAFA8);
--#
-- source: t/ctype_ujis.test:913
INSERT INTO t1 VALUES(0xAFA9);
--#
-- source: t/ctype_ujis.test:914
INSERT INTO t1 VALUES(0xAFAA);
--#
-- source: t/ctype_ujis.test:915
INSERT INTO t1 VALUES(0xAFAB);
--#
-- source: t/ctype_ujis.test:916
INSERT INTO t1 VALUES(0xAFAC);
--#
-- source: t/ctype_ujis.test:917
INSERT INTO t1 VALUES(0xAFAD);
--#
-- source: t/ctype_ujis.test:918
INSERT INTO t1 VALUES(0xAFAE);
--#
-- source: t/ctype_ujis.test:919
INSERT INTO t1 VALUES(0xAFAF);
--#
-- source: t/ctype_ujis.test:920
INSERT INTO t1 VALUES(0xAFB0);
--#
-- source: t/ctype_ujis.test:921
INSERT INTO t1 VALUES(0xAFB1);
--#
-- source: t/ctype_ujis.test:922
INSERT INTO t1 VALUES(0xAFB2);
--#
-- source: t/ctype_ujis.test:923
INSERT INTO t1 VALUES(0xAFB3);
--#
-- source: t/ctype_ujis.test:924
INSERT INTO t1 VALUES(0xAFB4);
--#
-- source: t/ctype_ujis.test:925
INSERT INTO t1 VALUES(0xAFB5);
--#
-- source: t/ctype_ujis.test:926
INSERT INTO t1 VALUES(0xAFB6);
--#
-- source: t/ctype_ujis.test:927
INSERT INTO t1 VALUES(0xAFB7);
--#
-- source: t/ctype_ujis.test:928
INSERT INTO t1 VALUES(0xAFB8);
--#
-- source: t/ctype_ujis.test:929
INSERT INTO t1 VALUES(0xAFB9);
--#
-- source: t/ctype_ujis.test:930
INSERT INTO t1 VALUES(0xAFBA);
--#
-- source: t/ctype_ujis.test:931
INSERT INTO t1 VALUES(0xAFBB);
--#
-- source: t/ctype_ujis.test:932
INSERT INTO t1 VALUES(0xAFBC);
--#
-- source: t/ctype_ujis.test:933
INSERT INTO t1 VALUES(0xAFBD);
--#
-- source: t/ctype_ujis.test:934
INSERT INTO t1 VALUES(0xAFBE);
--#
-- source: t/ctype_ujis.test:935
INSERT INTO t1 VALUES(0xAFBF);
--#
-- source: t/ctype_ujis.test:936
INSERT INTO t1 VALUES(0xAFC0);
--#
-- source: t/ctype_ujis.test:937
INSERT INTO t1 VALUES(0xAFC1);
--#
-- source: t/ctype_ujis.test:938
INSERT INTO t1 VALUES(0xAFC2);
--#
-- source: t/ctype_ujis.test:939
INSERT INTO t1 VALUES(0xAFC3);
--#
-- source: t/ctype_ujis.test:940
INSERT INTO t1 VALUES(0xAFC4);
--#
-- source: t/ctype_ujis.test:941
INSERT INTO t1 VALUES(0xAFC5);
--#
-- source: t/ctype_ujis.test:942
INSERT INTO t1 VALUES(0xAFC6);
--#
-- source: t/ctype_ujis.test:943
INSERT INTO t1 VALUES(0xAFC7);
--#
-- source: t/ctype_ujis.test:944
INSERT INTO t1 VALUES(0xAFC8);
--#
-- source: t/ctype_ujis.test:945
INSERT INTO t1 VALUES(0xAFC9);
--#
-- source: t/ctype_ujis.test:946
INSERT INTO t1 VALUES(0xAFCA);
--#
-- source: t/ctype_ujis.test:947
INSERT INTO t1 VALUES(0xAFCB);
--#
-- source: t/ctype_ujis.test:948
INSERT INTO t1 VALUES(0xAFCC);
--#
-- source: t/ctype_ujis.test:949
INSERT INTO t1 VALUES(0xAFCD);
--#
-- source: t/ctype_ujis.test:950
INSERT INTO t1 VALUES(0xAFCE);
--#
-- source: t/ctype_ujis.test:951
INSERT INTO t1 VALUES(0xAFCF);
--#
-- source: t/ctype_ujis.test:952
INSERT INTO t1 VALUES(0xAFD0);
--#
-- source: t/ctype_ujis.test:953
INSERT INTO t1 VALUES(0xAFD1);
--#
-- source: t/ctype_ujis.test:954
INSERT INTO t1 VALUES(0xAFD2);
--#
-- source: t/ctype_ujis.test:955
INSERT INTO t1 VALUES(0xAFD3);
--#
-- source: t/ctype_ujis.test:956
INSERT INTO t1 VALUES(0xAFD4);
--#
-- source: t/ctype_ujis.test:957
INSERT INTO t1 VALUES(0xAFD5);
--#
-- source: t/ctype_ujis.test:958
INSERT INTO t1 VALUES(0xAFD6);
--#
-- source: t/ctype_ujis.test:959
INSERT INTO t1 VALUES(0xAFD7);
--#
-- source: t/ctype_ujis.test:960
INSERT INTO t1 VALUES(0xAFD8);
--#
-- source: t/ctype_ujis.test:961
INSERT INTO t1 VALUES(0xAFD9);
--#
-- source: t/ctype_ujis.test:962
INSERT INTO t1 VALUES(0xAFDA);
--#
-- source: t/ctype_ujis.test:963
INSERT INTO t1 VALUES(0xAFDB);
--#
-- source: t/ctype_ujis.test:964
INSERT INTO t1 VALUES(0xAFDC);
--#
-- source: t/ctype_ujis.test:965
INSERT INTO t1 VALUES(0xAFDD);
--#
-- source: t/ctype_ujis.test:966
INSERT INTO t1 VALUES(0xAFDE);
--#
-- source: t/ctype_ujis.test:967
INSERT INTO t1 VALUES(0xAFDF);
--#
-- source: t/ctype_ujis.test:968
INSERT INTO t1 VALUES(0xAFE0);
--#
-- source: t/ctype_ujis.test:969
INSERT INTO t1 VALUES(0xAFE1);
--#
-- source: t/ctype_ujis.test:970
INSERT INTO t1 VALUES(0xAFE2);
--#
-- source: t/ctype_ujis.test:971
INSERT INTO t1 VALUES(0xAFE3);
--#
-- source: t/ctype_ujis.test:972
INSERT INTO t1 VALUES(0xAFE4);
--#
-- source: t/ctype_ujis.test:973
INSERT INTO t1 VALUES(0xAFE5);
--#
-- source: t/ctype_ujis.test:974
INSERT INTO t1 VALUES(0xAFE6);
--#
-- source: t/ctype_ujis.test:975
INSERT INTO t1 VALUES(0xAFE7);
--#
-- source: t/ctype_ujis.test:976
INSERT INTO t1 VALUES(0xAFE8);
--#
-- source: t/ctype_ujis.test:977
INSERT INTO t1 VALUES(0xAFE9);
--#
-- source: t/ctype_ujis.test:978
INSERT INTO t1 VALUES(0xAFEA);
--#
-- source: t/ctype_ujis.test:979
INSERT INTO t1 VALUES(0xAFEB);
--#
-- source: t/ctype_ujis.test:980
INSERT INTO t1 VALUES(0xAFEC);
--#
-- source: t/ctype_ujis.test:981
INSERT INTO t1 VALUES(0xAFED);
--#
-- source: t/ctype_ujis.test:982
INSERT INTO t1 VALUES(0xAFEE);
--#
-- source: t/ctype_ujis.test:983
INSERT INTO t1 VALUES(0xAFEF);
--#
-- source: t/ctype_ujis.test:984
INSERT INTO t1 VALUES(0xAFF0);
--#
-- source: t/ctype_ujis.test:985
INSERT INTO t1 VALUES(0xAFF1);
--#
-- source: t/ctype_ujis.test:986
INSERT INTO t1 VALUES(0xAFF2);
--#
-- source: t/ctype_ujis.test:987
INSERT INTO t1 VALUES(0xAFF3);
--#
-- source: t/ctype_ujis.test:988
INSERT INTO t1 VALUES(0xAFF4);
--#
-- source: t/ctype_ujis.test:989
INSERT INTO t1 VALUES(0xAFF5);
--#
-- source: t/ctype_ujis.test:990
INSERT INTO t1 VALUES(0xAFF6);
--#
-- source: t/ctype_ujis.test:991
INSERT INTO t1 VALUES(0xAFF7);
--#
-- source: t/ctype_ujis.test:992
INSERT INTO t1 VALUES(0xAFF8);
--#
-- source: t/ctype_ujis.test:993
INSERT INTO t1 VALUES(0xAFF9);
--#
-- source: t/ctype_ujis.test:994
INSERT INTO t1 VALUES(0xAFFA);
--#
-- source: t/ctype_ujis.test:995
INSERT INTO t1 VALUES(0xAFFB);
--#
-- source: t/ctype_ujis.test:996
INSERT INTO t1 VALUES(0xAFFC);
--#
-- source: t/ctype_ujis.test:997
INSERT INTO t1 VALUES(0xAFFD);
--#
-- source: t/ctype_ujis.test:998
INSERT INTO t1 VALUES(0xAFFE);
--#
-- source: t/ctype_ujis.test:999
INSERT INTO t1 VALUES(0xCFD4);
--#
-- source: t/ctype_ujis.test:1000
INSERT INTO t1 VALUES(0xCFD5);
--#
-- source: t/ctype_ujis.test:1001
INSERT INTO t1 VALUES(0xCFD6);
--#
-- source: t/ctype_ujis.test:1002
INSERT INTO t1 VALUES(0xCFD7);
--#
-- source: t/ctype_ujis.test:1003
INSERT INTO t1 VALUES(0xCFD8);
--#
-- source: t/ctype_ujis.test:1004
INSERT INTO t1 VALUES(0xCFD9);
--#
-- source: t/ctype_ujis.test:1005
INSERT INTO t1 VALUES(0xCFDA);
--#
-- source: t/ctype_ujis.test:1006
INSERT INTO t1 VALUES(0xCFDB);
--#
-- source: t/ctype_ujis.test:1007
INSERT INTO t1 VALUES(0xCFDC);
--#
-- source: t/ctype_ujis.test:1008
INSERT INTO t1 VALUES(0xCFDD);
--#
-- source: t/ctype_ujis.test:1009
INSERT INTO t1 VALUES(0xCFDE);
--#
-- source: t/ctype_ujis.test:1010
INSERT INTO t1 VALUES(0xCFDF);
--#
-- source: t/ctype_ujis.test:1011
INSERT INTO t1 VALUES(0xCFE0);
--#
-- source: t/ctype_ujis.test:1012
INSERT INTO t1 VALUES(0xCFE1);
--#
-- source: t/ctype_ujis.test:1013
INSERT INTO t1 VALUES(0xCFE2);
--#
-- source: t/ctype_ujis.test:1014
INSERT INTO t1 VALUES(0xCFE3);
--#
-- source: t/ctype_ujis.test:1015
INSERT INTO t1 VALUES(0xCFE4);
--#
-- source: t/ctype_ujis.test:1016
INSERT INTO t1 VALUES(0xCFE5);
--#
-- source: t/ctype_ujis.test:1017
INSERT INTO t1 VALUES(0xCFE6);
--#
-- source: t/ctype_ujis.test:1018
INSERT INTO t1 VALUES(0xCFE7);
--#
-- source: t/ctype_ujis.test:1019
INSERT INTO t1 VALUES(0xCFE8);
--#
-- source: t/ctype_ujis.test:1020
INSERT INTO t1 VALUES(0xCFE9);
--#
-- source: t/ctype_ujis.test:1021
INSERT INTO t1 VALUES(0xCFEA);
--#
-- source: t/ctype_ujis.test:1022
INSERT INTO t1 VALUES(0xCFEB);
--#
-- source: t/ctype_ujis.test:1023
INSERT INTO t1 VALUES(0xCFEC);
--#
-- source: t/ctype_ujis.test:1024
INSERT INTO t1 VALUES(0xCFED);
--#
-- source: t/ctype_ujis.test:1025
INSERT INTO t1 VALUES(0xCFEE);
--#
-- source: t/ctype_ujis.test:1026
INSERT INTO t1 VALUES(0xCFEF);
--#
-- source: t/ctype_ujis.test:1027
INSERT INTO t1 VALUES(0xCFF0);
--#
-- source: t/ctype_ujis.test:1028
INSERT INTO t1 VALUES(0xCFF1);
--#
-- source: t/ctype_ujis.test:1029
INSERT INTO t1 VALUES(0xCFF2);
--#
-- source: t/ctype_ujis.test:1030
INSERT INTO t1 VALUES(0xCFF3);
--#
-- source: t/ctype_ujis.test:1031
INSERT INTO t1 VALUES(0xCFF4);
--#
-- source: t/ctype_ujis.test:1032
INSERT INTO t1 VALUES(0xCFF5);
--#
-- source: t/ctype_ujis.test:1033
INSERT INTO t1 VALUES(0xCFF6);
--#
-- source: t/ctype_ujis.test:1034
INSERT INTO t1 VALUES(0xCFF7);
--#
-- source: t/ctype_ujis.test:1035
INSERT INTO t1 VALUES(0xCFF8);
--#
-- source: t/ctype_ujis.test:1036
INSERT INTO t1 VALUES(0xCFF9);
--#
-- source: t/ctype_ujis.test:1037
INSERT INTO t1 VALUES(0xCFFA);
--#
-- source: t/ctype_ujis.test:1038
INSERT INTO t1 VALUES(0xCFFB);
--#
-- source: t/ctype_ujis.test:1039
INSERT INTO t1 VALUES(0xCFFC);
--#
-- source: t/ctype_ujis.test:1040
INSERT INTO t1 VALUES(0xCFFD);
--#
-- source: t/ctype_ujis.test:1041
INSERT INTO t1 VALUES(0xCFFE);
--#
-- source: t/ctype_ujis.test:1042
INSERT INTO t1 VALUES(0xF4A7);
--#
-- source: t/ctype_ujis.test:1043
INSERT INTO t1 VALUES(0xF4A8);
--#
-- source: t/ctype_ujis.test:1044
INSERT INTO t1 VALUES(0xF4A9);
--#
-- source: t/ctype_ujis.test:1045
INSERT INTO t1 VALUES(0xF4AA);
--#
-- source: t/ctype_ujis.test:1046
INSERT INTO t1 VALUES(0xF4AB);
--#
-- source: t/ctype_ujis.test:1047
INSERT INTO t1 VALUES(0xF4AC);
--#
-- source: t/ctype_ujis.test:1048
INSERT INTO t1 VALUES(0xF4AD);
--#
-- source: t/ctype_ujis.test:1049
INSERT INTO t1 VALUES(0xF4AE);
--#
-- source: t/ctype_ujis.test:1050
INSERT INTO t1 VALUES(0xF4AF);
--#
-- source: t/ctype_ujis.test:1051
INSERT INTO t1 VALUES(0xF4B0);
--#
-- source: t/ctype_ujis.test:1052
INSERT INTO t1 VALUES(0xF4B1);
--#
-- source: t/ctype_ujis.test:1053
INSERT INTO t1 VALUES(0xF4B2);
--#
-- source: t/ctype_ujis.test:1054
INSERT INTO t1 VALUES(0xF4B3);
--#
-- source: t/ctype_ujis.test:1055
INSERT INTO t1 VALUES(0xF4B4);
--#
-- source: t/ctype_ujis.test:1056
INSERT INTO t1 VALUES(0xF4B5);
--#
-- source: t/ctype_ujis.test:1057
INSERT INTO t1 VALUES(0xF4B6);
--#
-- source: t/ctype_ujis.test:1058
INSERT INTO t1 VALUES(0xF4B7);
--#
-- source: t/ctype_ujis.test:1059
INSERT INTO t1 VALUES(0xF4B8);
--#
-- source: t/ctype_ujis.test:1060
INSERT INTO t1 VALUES(0xF4B9);
--#
-- source: t/ctype_ujis.test:1061
INSERT INTO t1 VALUES(0xF4BA);
--#
-- source: t/ctype_ujis.test:1062
INSERT INTO t1 VALUES(0xF4BB);
--#
-- source: t/ctype_ujis.test:1063
INSERT INTO t1 VALUES(0xF4BC);
--#
-- source: t/ctype_ujis.test:1064
INSERT INTO t1 VALUES(0xF4BD);
--#
-- source: t/ctype_ujis.test:1065
INSERT INTO t1 VALUES(0xF4BE);
--#
-- source: t/ctype_ujis.test:1066
INSERT INTO t1 VALUES(0xF4BF);
--#
-- source: t/ctype_ujis.test:1067
INSERT INTO t1 VALUES(0xF4C0);
--#
-- source: t/ctype_ujis.test:1068
INSERT INTO t1 VALUES(0xF4C1);
--#
-- source: t/ctype_ujis.test:1069
INSERT INTO t1 VALUES(0xF4C2);
--#
-- source: t/ctype_ujis.test:1070
INSERT INTO t1 VALUES(0xF4C3);
--#
-- source: t/ctype_ujis.test:1071
INSERT INTO t1 VALUES(0xF4C4);
--#
-- source: t/ctype_ujis.test:1072
INSERT INTO t1 VALUES(0xF4C5);
--#
-- source: t/ctype_ujis.test:1073
INSERT INTO t1 VALUES(0xF4C6);
--#
-- source: t/ctype_ujis.test:1074
INSERT INTO t1 VALUES(0xF4C7);
--#
-- source: t/ctype_ujis.test:1075
INSERT INTO t1 VALUES(0xF4C8);
--#
-- source: t/ctype_ujis.test:1076
INSERT INTO t1 VALUES(0xF4C9);
--#
-- source: t/ctype_ujis.test:1077
INSERT INTO t1 VALUES(0xF4CA);
--#
-- source: t/ctype_ujis.test:1078
INSERT INTO t1 VALUES(0xF4CB);
--#
-- source: t/ctype_ujis.test:1079
INSERT INTO t1 VALUES(0xF4CC);
--#
-- source: t/ctype_ujis.test:1080
INSERT INTO t1 VALUES(0xF4CD);
--#
-- source: t/ctype_ujis.test:1081
INSERT INTO t1 VALUES(0xF4CE);
--#
-- source: t/ctype_ujis.test:1082
INSERT INTO t1 VALUES(0xF4CF);
--#
-- source: t/ctype_ujis.test:1083
INSERT INTO t1 VALUES(0xF4D0);
--#
-- source: t/ctype_ujis.test:1084
INSERT INTO t1 VALUES(0xF4D1);
--#
-- source: t/ctype_ujis.test:1085
INSERT INTO t1 VALUES(0xF4D2);
--#
-- source: t/ctype_ujis.test:1086
INSERT INTO t1 VALUES(0xF4D3);
--#
-- source: t/ctype_ujis.test:1087
INSERT INTO t1 VALUES(0xF4D4);
--#
-- source: t/ctype_ujis.test:1088
INSERT INTO t1 VALUES(0xF4D5);
--#
-- source: t/ctype_ujis.test:1089
INSERT INTO t1 VALUES(0xF4D6);
--#
-- source: t/ctype_ujis.test:1090
INSERT INTO t1 VALUES(0xF4D7);
--#
-- source: t/ctype_ujis.test:1091
INSERT INTO t1 VALUES(0xF4D8);
--#
-- source: t/ctype_ujis.test:1092
INSERT INTO t1 VALUES(0xF4D9);
--#
-- source: t/ctype_ujis.test:1093
INSERT INTO t1 VALUES(0xF4DA);
--#
-- source: t/ctype_ujis.test:1094
INSERT INTO t1 VALUES(0xF4DB);
--#
-- source: t/ctype_ujis.test:1095
INSERT INTO t1 VALUES(0xF4DC);
--#
-- source: t/ctype_ujis.test:1096
INSERT INTO t1 VALUES(0xF4DD);
--#
-- source: t/ctype_ujis.test:1097
INSERT INTO t1 VALUES(0xF4DE);
--#
-- source: t/ctype_ujis.test:1098
INSERT INTO t1 VALUES(0xF4DF);
--#
-- source: t/ctype_ujis.test:1099
INSERT INTO t1 VALUES(0xF4E0);
--#
-- source: t/ctype_ujis.test:1100
INSERT INTO t1 VALUES(0xF4E1);
--#
-- source: t/ctype_ujis.test:1101
INSERT INTO t1 VALUES(0xF4E2);
--#
-- source: t/ctype_ujis.test:1102
INSERT INTO t1 VALUES(0xF4E3);
--#
-- source: t/ctype_ujis.test:1103
INSERT INTO t1 VALUES(0xF4E4);
--#
-- source: t/ctype_ujis.test:1104
INSERT INTO t1 VALUES(0xF4E5);
--#
-- source: t/ctype_ujis.test:1105
INSERT INTO t1 VALUES(0xF4E6);
--#
-- source: t/ctype_ujis.test:1106
INSERT INTO t1 VALUES(0xF4E7);
--#
-- source: t/ctype_ujis.test:1107
INSERT INTO t1 VALUES(0xF4E8);
--#
-- source: t/ctype_ujis.test:1108
INSERT INTO t1 VALUES(0xF4E9);
--#
-- source: t/ctype_ujis.test:1109
INSERT INTO t1 VALUES(0xF4EA);
--#
-- source: t/ctype_ujis.test:1110
INSERT INTO t1 VALUES(0xF4EB);
--#
-- source: t/ctype_ujis.test:1111
INSERT INTO t1 VALUES(0xF4EC);
--#
-- source: t/ctype_ujis.test:1112
INSERT INTO t1 VALUES(0xF4ED);
--#
-- source: t/ctype_ujis.test:1113
INSERT INTO t1 VALUES(0xF4EE);
--#
-- source: t/ctype_ujis.test:1114
INSERT INTO t1 VALUES(0xF4EF);
--#
-- source: t/ctype_ujis.test:1115
INSERT INTO t1 VALUES(0xF4F0);
--#
-- source: t/ctype_ujis.test:1116
INSERT INTO t1 VALUES(0xF4F1);
--#
-- source: t/ctype_ujis.test:1117
INSERT INTO t1 VALUES(0xF4F2);
--#
-- source: t/ctype_ujis.test:1118
INSERT INTO t1 VALUES(0xF4F3);
--#
-- source: t/ctype_ujis.test:1119
INSERT INTO t1 VALUES(0xF4F4);
--#
-- source: t/ctype_ujis.test:1120
INSERT INTO t1 VALUES(0xF4F5);
--#
-- source: t/ctype_ujis.test:1121
INSERT INTO t1 VALUES(0xF4F6);
--#
-- source: t/ctype_ujis.test:1122
INSERT INTO t1 VALUES(0xF4F7);
--#
-- source: t/ctype_ujis.test:1123
INSERT INTO t1 VALUES(0xF4F8);
--#
-- source: t/ctype_ujis.test:1124
INSERT INTO t1 VALUES(0xF4F9);
--#
-- source: t/ctype_ujis.test:1125
INSERT INTO t1 VALUES(0xF4FA);
--#
-- source: t/ctype_ujis.test:1126
INSERT INTO t1 VALUES(0xF4FB);
--#
-- source: t/ctype_ujis.test:1127
INSERT INTO t1 VALUES(0xF4FC);
--#
-- source: t/ctype_ujis.test:1128
INSERT INTO t1 VALUES(0xF4FD);
--#
-- source: t/ctype_ujis.test:1129
INSERT INTO t1 VALUES(0xF4FE);
--#
-- source: t/ctype_ujis.test:1134
SET collation_connection='ujis_japanese_ci';
--#
-- source: t/ctype_ujis.test:1139
SET collation_connection='ujis_bin';
--#
-- source: t/ctype_ujis.test:1163
DROP PROCEDURE IF EXISTS sp1;
--#
-- source: t/ctype_ujis.test:1167
set character_set_database = ujis;
--#
-- source: t/ctype_ujis.test:1168
set character_set_server = ujis;
--#
-- source: t/ctype_ujis.test:1170
CREATE TABLE t1(c1 char(2)) default charset = ujis;
--#
-- source: t/ctype_ujis.test:1171
CREATE TABLE t2(c2 char(2)) default charset = ujis;
--#
-- source: t/ctype_ujis_ucs2.test:14
create table t2 (code binary(1));
--#
-- source: t/ctype_ujis_ucs2.test:15
insert into t2 values (0xA1),(0xA2),(0xA3),(0xA4),(0xA5),(0xA6),(0xA7);
--#
-- source: t/ctype_ujis_ucs2.test:16
insert into t2 values (0xA8),(0xA9),(0xAA),(0xAB),(0xAC),(0xAD),(0xAE),(0xAF);
--#
-- source: t/ctype_ujis_ucs2.test:17
insert into t2 values (0xB0),(0xB1),(0xB2),(0xB3),(0xB4),(0xB5),(0xB6),(0xB7);
--#
-- source: t/ctype_ujis_ucs2.test:18
insert into t2 values (0xB8),(0xB9),(0xBA),(0xBB),(0xBC),(0xBD),(0xBE),(0xBF);
--#
-- source: t/ctype_ujis_ucs2.test:19
insert into t2 values (0xC0),(0xC1),(0xC2),(0xC3),(0xC4),(0xC5),(0xC6),(0xC7);
--#
-- source: t/ctype_ujis_ucs2.test:20
insert into t2 values (0xC8),(0xC9),(0xCA),(0xCB),(0xCC),(0xCD),(0xCE),(0xCF);
--#
-- source: t/ctype_ujis_ucs2.test:21
insert into t2 values (0xD0),(0xD1),(0xD2),(0xD3),(0xD4),(0xD5),(0xD6),(0xD7);
--#
-- source: t/ctype_ujis_ucs2.test:22
insert into t2 values (0xD8),(0xD9),(0xDA),(0xDB),(0xDC),(0xDD),(0xDE),(0xDF);
--#
-- source: t/ctype_ujis_ucs2.test:23
insert into t2 values (0xE0),(0xE1),(0xE2),(0xE3),(0xE4),(0xE5),(0xE6),(0xE7);
--#
-- source: t/ctype_ujis_ucs2.test:24
insert into t2 values (0xE8),(0xE9),(0xEA),(0xEB),(0xEC),(0xED),(0xEE),(0xEF);
--#
-- source: t/ctype_ujis_ucs2.test:25
insert into t2 values (0xF0),(0xF1),(0xF2),(0xF3),(0xF4),(0xF5),(0xF6),(0xF7);
--#
-- source: t/ctype_ujis_ucs2.test:26
insert into t2 values (0xF8),(0xF9),(0xFA),(0xFB),(0xFC),(0xFD),(0xFE);
--#
-- source: t/ctype_ujis_ucs2.test:28
create table t1
(
  ujis varchar(1) character set ujis collate ujis_bin primary key,
  ucs2 varchar(1) character set ucs2 not null default '',
  ujis2 varchar(1) character set ujis not null default '',
  name varchar(64) character set ujis not null default ''
);
--#
-- source: t/ctype_ujis_ucs2.test:41
insert into t1 set ujis=0x00, name='U+0000 NULL';
--#
-- source: t/ctype_ujis_ucs2.test:42
insert into t1 set ujis=0x01, name='U+0001 START OF HEADING';
--#
-- source: t/ctype_ujis_ucs2.test:43
insert into t1 set ujis=0x02, name='U+0002 START OF TEXT';
--#
-- source: t/ctype_ujis_ucs2.test:44
insert into t1 set ujis=0x03, name='U+0003 END OF TEXT';
--#
-- source: t/ctype_ujis_ucs2.test:45
insert into t1 set ujis=0x04, name='U+0004 END OF TRANSMISSION';
--#
-- source: t/ctype_ujis_ucs2.test:46
insert into t1 set ujis=0x05, name='U+0005 ENQUIRY';
--#
-- source: t/ctype_ujis_ucs2.test:47
insert into t1 set ujis=0x06, name='U+0006 ACKNOWLEDGE';
--#
-- source: t/ctype_ujis_ucs2.test:48
insert into t1 set ujis=0x07, name='U+0007 BELL';
--#
-- source: t/ctype_ujis_ucs2.test:49
insert into t1 set ujis=0x08, name='U+0008 BACKSPACE';
--#
-- source: t/ctype_ujis_ucs2.test:50
insert into t1 set ujis=0x09, name='U+0009 HORIZONTAL TABULATION';
--#
-- source: t/ctype_ujis_ucs2.test:51
insert into t1 set ujis=0x0A, name='U+000A LINE FEED';
--#
-- source: t/ctype_ujis_ucs2.test:52
insert into t1 set ujis=0x0B, name='U+000B VERTICAL TABULATION';
--#
-- source: t/ctype_ujis_ucs2.test:53
insert into t1 set ujis=0x0C, name='U+000C FORM FEED';
--#
-- source: t/ctype_ujis_ucs2.test:54
insert into t1 set ujis=0x0D, name='U+000D CARRIAGE RETURN';
--#
-- source: t/ctype_ujis_ucs2.test:55
insert into t1 set ujis=0x0E, name='U+000E SHIFT OUT';
--#
-- source: t/ctype_ujis_ucs2.test:56
insert into t1 set ujis=0x0F, name='U+000F SHIFT IN';
--#
-- source: t/ctype_ujis_ucs2.test:57
insert into t1 set ujis=0x10, name='U+0010 DATA LINK ESCAPE';
--#
-- source: t/ctype_ujis_ucs2.test:58
insert into t1 set ujis=0x11, name='U+0011 DEVICE CONTROL ONE';
--#
-- source: t/ctype_ujis_ucs2.test:59
insert into t1 set ujis=0x12, name='U+0012 DEVICE CONTROL TWO';
--#
-- source: t/ctype_ujis_ucs2.test:60
insert into t1 set ujis=0x13, name='U+0013 DEVICE CONTROL THREE';
--#
-- source: t/ctype_ujis_ucs2.test:61
insert into t1 set ujis=0x14, name='U+0014 DEVICE CONTROL FOUR';
--#
-- source: t/ctype_ujis_ucs2.test:62
insert into t1 set ujis=0x15, name='U+0015 NEGATIVE ACKNOWLEDGE';
--#
-- source: t/ctype_ujis_ucs2.test:63
insert into t1 set ujis=0x16, name='U+0016 SYNCHRONOUS IDLE';
--#
-- source: t/ctype_ujis_ucs2.test:64
insert into t1 set ujis=0x17, name='U+0017 END OF TRANSMISSION BLOCK';
--#
-- source: t/ctype_ujis_ucs2.test:65
insert into t1 set ujis=0x18, name='U+0018 CANCEL';
--#
-- source: t/ctype_ujis_ucs2.test:66
insert into t1 set ujis=0x19, name='U+0019 END OF MEDIUM';
--#
-- source: t/ctype_ujis_ucs2.test:67
insert into t1 set ujis=0x1A, name='U+001A SUBSTITUTE';
--#
-- source: t/ctype_ujis_ucs2.test:68
insert into t1 set ujis=0x1B, name='U+001B ESCAPE';
--#
-- source: t/ctype_ujis_ucs2.test:69
insert into t1 set ujis=0x1C, name='U+001C FILE SEPARATOR';
--#
-- source: t/ctype_ujis_ucs2.test:70
insert into t1 set ujis=0x1D, name='U+001D GROUP SEPARATOR';
--#
-- source: t/ctype_ujis_ucs2.test:71
insert into t1 set ujis=0x1E, name='U+001E RECORD SEPARATOR';
--#
-- source: t/ctype_ujis_ucs2.test:72
insert into t1 set ujis=0x1F, name='U+001F UNIT SEPARATOR';
--#
-- source: t/ctype_ujis_ucs2.test:73
insert into t1 set ujis=0x20, name='U+0020 SPACE';
--#
-- source: t/ctype_ujis_ucs2.test:74
insert into t1 set ujis=0x21, name='U+0021 EXCLAMATION MARK';
--#
-- source: t/ctype_ujis_ucs2.test:75
insert into t1 set ujis=0x22, name='U+0022 QUOTATION MARK';
--#
-- source: t/ctype_ujis_ucs2.test:76
insert into t1 set ujis=0x23, name='U+0023 NUMBER SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:77
insert into t1 set ujis=0x24, name='U+0024 DOLLAR SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:78
insert into t1 set ujis=0x25, name='U+0025 PERCENT SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:79
insert into t1 set ujis=0x26, name='U+0026 AMPERSAND';
--#
-- source: t/ctype_ujis_ucs2.test:80
insert into t1 set ujis=0x27, name='U+0027 APOSTROPHE';
--#
-- source: t/ctype_ujis_ucs2.test:81
insert into t1 set ujis=0x28, name='U+0028 LEFT PARENTHESIS';
--#
-- source: t/ctype_ujis_ucs2.test:82
insert into t1 set ujis=0x29, name='U+0029 RIGHT PARENTHESIS';
--#
-- source: t/ctype_ujis_ucs2.test:83
insert into t1 set ujis=0x2A, name='U+002A ASTERISK';
--#
-- source: t/ctype_ujis_ucs2.test:84
insert into t1 set ujis=0x2B, name='U+002B PLUS SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:85
insert into t1 set ujis=0x2C, name='U+002C COMMA';
--#
-- source: t/ctype_ujis_ucs2.test:86
insert into t1 set ujis=0x2D, name='U+002D HYPHEN-MINUS';
--#
-- source: t/ctype_ujis_ucs2.test:87
insert into t1 set ujis=0x2E, name='U+002E FULL STOP';
--#
-- source: t/ctype_ujis_ucs2.test:88
insert into t1 set ujis=0x2F, name='U+002F SOLIDUS';
--#
-- source: t/ctype_ujis_ucs2.test:89
insert into t1 set ujis=0x30, name='U+0030 DIGIT ZERO';
--#
-- source: t/ctype_ujis_ucs2.test:90
insert into t1 set ujis=0x31, name='U+0031 DIGIT ONE';
--#
-- source: t/ctype_ujis_ucs2.test:91
insert into t1 set ujis=0x32, name='U+0032 DIGIT TWO';
--#
-- source: t/ctype_ujis_ucs2.test:92
insert into t1 set ujis=0x33, name='U+0033 DIGIT THREE';
--#
-- source: t/ctype_ujis_ucs2.test:93
insert into t1 set ujis=0x34, name='U+0034 DIGIT FOUR';
--#
-- source: t/ctype_ujis_ucs2.test:94
insert into t1 set ujis=0x35, name='U+0035 DIGIT FIVE';
--#
-- source: t/ctype_ujis_ucs2.test:95
insert into t1 set ujis=0x36, name='U+0036 DIGIT SIX';
--#
-- source: t/ctype_ujis_ucs2.test:96
insert into t1 set ujis=0x37, name='U+0037 DIGIT SEVEN';
--#
-- source: t/ctype_ujis_ucs2.test:97
insert into t1 set ujis=0x38, name='U+0038 DIGIT EIGHT';
--#
-- source: t/ctype_ujis_ucs2.test:98
insert into t1 set ujis=0x39, name='U+0039 DIGIT NINE';
--#
-- source: t/ctype_ujis_ucs2.test:99
insert into t1 set ujis=0x3A, name='U+003A COLON';
--#
-- source: t/ctype_ujis_ucs2.test:100
insert into t1 set ujis=0x3B, name='U+003B SEMICOLON';
--#
-- source: t/ctype_ujis_ucs2.test:101
insert into t1 set ujis=0x3C, name='U+003C LESS-THAN SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:102
insert into t1 set ujis=0x3D, name='U+003D EQUALS SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:103
insert into t1 set ujis=0x3E, name='U+003E GREATER-THAN SIGN';
--#
-- source: t/ctype_ujis_ucs2.test:104
insert into t1 set ujis=0x3F, name='U+003F QUESTION MARK';
--#
-- source: t/ctype_ujis_ucs2.test:105
insert into t1 set ujis=0x40, name='U+0040 COMMERCIAL AT';
--#
-- source: t/ctype_ujis_ucs2.test:106
insert into t1 set ujis=0x41, name='U+0041 LATIN CAPITAL LETTER A';
--#
-- source: t/ctype_ujis_ucs2.test:107
insert into t1 set ujis=0x42, name='U+0042 LATIN CAPITAL LETTER B';
--#
-- source: t/ctype_ujis_ucs2.test:108
insert into t1 set ujis=0x43, name='U+0043 LATIN CAPITAL LETTER C';
--#
-- source: t/ctype_ujis_ucs2.test:109
insert into t1 set ujis=0x44, name='U+0044 LATIN CAPITAL LETTER D';
--#
-- source: t/ctype_ujis_ucs2.test:110
insert into t1 set ujis=0x45, name='U+0045 LATIN CAPITAL LETTER E';
--#
-- source: t/ctype_ujis_ucs2.test:111
insert into t1 set ujis=0x46, name='U+0046 LATIN CAPITAL LETTER F';
--#
-- source: t/ctype_ujis_ucs2.test:112
insert into t1 set ujis=0x47, name='U+0047 LATIN CAPITAL LETTER G';
--#
-- source: t/ctype_ujis_ucs2.test:113
insert into t1 set ujis=0x48, name='U+0048 LATIN CAPITAL LETTER H';
--#
-- source: t/ctype_ujis_ucs2.test:114
insert into t1 set ujis=0x49, name='U+0049 LATIN CAPITAL LETTER I';
--#
-- source: t/ctype_ujis_ucs2.test:115
insert into t1 set ujis=0x4A, name='U+004A LATIN CAPITAL LETTER J';
--#
-- source: t/ctype_ujis_ucs2.test:116
insert into t1 set ujis=0x4B, name='U+004B LATIN CAPITAL LETTER K';
--#
-- source: t/ctype_ujis_ucs2.test:117
insert into t1 set ujis=0x4C, name='U+004C LATIN CAPITAL LETTER L';
--#
-- source: t/ctype_ujis_ucs2.test:118
insert into t1 set ujis=0x4D, name='U+004D LATIN CAPITAL LETTER M';
--#
-- source: t/ctype_ujis_ucs2.test:119
insert into t1 set ujis=0x4E, name='U+004E LATIN CAPITAL LETTER N';
--#
-- source: t/ctype_ujis_ucs2.test:120
insert into t1 set ujis=0x4F, name='U+004F LATIN CAPITAL LETTER O';
--#
-- source: t/ctype_ujis_ucs2.test:121
insert into t1 set ujis=0x50, name='U+0050 LATIN CAPITAL LETTER P';
--#
-- source: t/ctype_ujis_ucs2.test:122
insert into t1 set ujis=0x51, name='U+0051 LATIN CAPITAL LETTER Q';
--#
-- source: t/ctype_ujis_ucs2.test:123
insert into t1 set ujis=0x52, name='U+0052 LATIN CAPITAL LETTER R';
--#
-- source: t/ctype_ujis_ucs2.test:124
insert into t1 set ujis=0x53, name='U+0053 LATIN CAPITAL LETTER S';
--#
-- source: t/ctype_ujis_ucs2.test:125
insert into t1 set ujis=0x54, name='U+0054 LATIN CAPITAL LETTER T';
--#
-- source: t/ctype_ujis_ucs2.test:126
insert into t1 set ujis=0x55, name='U+0055 LATIN CAPITAL LETTER U';
--#
-- source: t/ctype_ujis_ucs2.test:127
insert into t1 set ujis=0x56, name='U+0056 LATIN CAPITAL LETTER V';
--#
-- source: t/ctype_ujis_ucs2.test:128
insert into t1 set ujis=0x57, name='U+0057 LATIN CAPITAL LETTER W';
--#
-- source: t/ctype_ujis_ucs2.test:129
insert into t1 set ujis=0x58, name='U+0058 LATIN CAPITAL LETTER X';
--#
-- source: t/ctype_ujis_ucs2.test:130
insert into t1 set ujis=0x59, name='U+0059 LATIN CAPITAL LETTER Y';
--#
-- source: t/ctype_ujis_ucs2.test:131
insert into t1 set ujis=0x5A, name='U+005A LATIN CAPITAL LETTER Z';
--#
-- source: t/ctype_ujis_ucs2.test:132
insert into t1 set ujis=0x5B, name='U+005B LEFT SQUARE BRACKET';
--#
-- source: t/ctype_ujis_ucs2.test:133
insert into t1 set ujis=0x5C, name='U+005C REVERSE SOLIDUS';
--#
-- source: t/ctype_ujis_ucs2.test:134
insert into t1 set ujis=0x5D, name='U+005D RIGHT SQUARE BRACKET';
--#
-- source: t/ctype_ujis_ucs2.test:135
insert into t1 set ujis=0x5E, name='U+005E CIRCUMFLEX ACCENT';
--#
-- source: t/ctype_ujis_ucs2.test:136
insert into t1 set ujis=0x5F, name='U+005F LOW LINE';
--#
-- source: t/ctype_ujis_ucs2.test:137
insert into t1 set ujis=0x60, name='U+0060 GRAVE ACCENT';
--#
-- source: t/ctype_ujis_ucs2.test:138
insert into t1 set ujis=0x61, name='U+0061 LATIN SMALL LETTER A';
--#
-- source: t/ctype_ujis_ucs2.test:139
insert into t1 set ujis=0x62, name='U+0062 LATIN SMALL LETTER B';
--#
-- source: t/ctype_ujis_ucs2.test:140
insert into t1 set ujis=0x63, name='U+0063 LATIN SMALL LETTER C';
--#
-- source: t/ctype_ujis_ucs2.test:141
insert into t1 set ujis=0x64, name='U+0064 LATIN SMALL LETTER D';
--#
-- source: t/ctype_ujis_ucs2.test:142
insert into t1 set ujis=0x65, name='U+0065 LATIN SMALL LETTER E';
--#
-- source: t/ctype_ujis_ucs2.test:143
insert into t1 set ujis=0x66, name='U+0066 LATIN SMALL LETTER F';
--#
-- source: t/ctype_ujis_ucs2.test:144
insert into t1 set ujis=0x67, name='U+0067 LATIN SMALL LETTER G';
--#
-- source: t/ctype_ujis_ucs2.test:145
insert into t1 set ujis=0x68, name='U+0068 LATIN SMALL LETTER H';
--#
-- source: t/ctype_ujis_ucs2.test:146
insert into t1 set ujis=0x69, name='U+0069 LATIN SMALL LETTER I';
--#
-- source: t/ctype_ujis_ucs2.test:147
insert into t1 set ujis=0x6A, name='U+006A LATIN SMALL LETTER J';
--#
-- source: t/ctype_ujis_ucs2.test:148
insert into t1 set ujis=0x6B, name='U+006B LATIN SMALL LETTER K';
--#
-- source: t/ctype_ujis_ucs2.test:149
insert into t1 set ujis=0x6C, name='U+006C LATIN SMALL LETTER L';
--#
-- source: t/ctype_ujis_ucs2.test:150
insert into t1 set ujis=0x6D, name='U+006D LATIN SMALL LETTER M';
--#
-- source: t/ctype_ujis_ucs2.test:151
insert into t1 set ujis=0x6E, name='U+006E LATIN SMALL LETTER N';
--#
-- source: t/ctype_ujis_ucs2.test:152
insert into t1 set ujis=0x6F, name='U+006F LATIN SMALL LETTER O';
--#
-- source: t/ctype_ujis_ucs2.test:153
insert into t1 set ujis=0x70, name='U+0070 LATIN SMALL LETTER P';
--#
-- source: t/ctype_ujis_ucs2.test:154
insert into t1 set ujis=0x71, name='U+0071 LATIN SMALL LETTER Q';
--#
-- source: t/ctype_ujis_ucs2.test:155
insert into t1 set ujis=0x72, name='U+0072 LATIN SMALL LETTER R';
--#
-- source: t/ctype_ujis_ucs2.test:156
insert into t1 set ujis=0x73, name='U+0073 LATIN SMALL LETTER S';
--#
-- source: t/ctype_ujis_ucs2.test:157
insert into t1 set ujis=0x74, name='U+0074 LATIN SMALL LETTER T';
--#
-- source: t/ctype_ujis_ucs2.test:158
insert into t1 set ujis=0x75, name='U+0075 LATIN SMALL LETTER U';
--#
-- source: t/ctype_ujis_ucs2.test:159
insert into t1 set ujis=0x76, name='U+0076 LATIN SMALL LETTER V';
--#
-- source: t/ctype_ujis_ucs2.test:160
insert into t1 set ujis=0x77, name='U+0077 LATIN SMALL LETTER W';
--#
-- source: t/ctype_ujis_ucs2.test:161
insert into t1 set ujis=0x78, name='U+0078 LATIN SMALL LETTER X';
--#
-- source: t/ctype_ujis_ucs2.test:162
insert into t1 set ujis=0x79, name='U+0079 LATIN SMALL LETTER Y';
--#
-- source: t/ctype_ujis_ucs2.test:163
insert into t1 set ujis=0x7A, name='U+007A LATIN SMALL LETTER Z';
--#
-- source: t/ctype_ujis_ucs2.test:164
insert into t1 set ujis=0x7B, name='U+007B LEFT CURLY BRACKET';
--#
-- source: t/ctype_ujis_ucs2.test:165
insert into t1 set ujis=0x7C, name='U+007C VERTICAL LINE';
--#
-- source: t/ctype_ujis_ucs2.test:166
insert into t1 set ujis=0x7D, name='U+007D RIGHT CURLY BRACKET';
--#
-- source: t/ctype_ujis_ucs2.test:167
insert into t1 set ujis=0x7E, name='U+007E TILDE';
--#
-- source: t/ctype_ujis_ucs2.test:168
insert into t1 set ujis=0x7F, name='U+007F DELETE';
--#
-- source: t/ctype_ujis_ucs2.test:181
insert into t1 (ujis) select concat(t21.code,t22.code) from t2 t21, t2 t22 order by 1;
--#
-- source: t/ctype_ujis_ucs2.test:183
update t1 set name='U+3000 IDEOGRAPHIC SPACE' where ujis=0xA1A1;
--#
-- source: t/ctype_ujis_ucs2.test:184
update t1 set name='U+3001 IDEOGRAPHIC COMMA' where ujis=0xA1A2;
--#
-- source: t/ctype_ujis_ucs2.test:185
update t1 set name='U+3002 IDEOGRAPHIC FULL STOP' where ujis=0xA1A3;
--#
-- source: t/ctype_ujis_ucs2.test:186
update t1 set name='U+FF0C FULLWIDTH COMMA' where ujis=0xA1A4;
--#
-- source: t/ctype_ujis_ucs2.test:187
update t1 set name='U+FF0E FULLWIDTH FULL STOP' where ujis=0xA1A5;
--#
-- source: t/ctype_ujis_ucs2.test:188
update t1 set name='U+30FB KATAKANA MIDDLE DOT' where ujis=0xA1A6;
--#
-- source: t/ctype_ujis_ucs2.test:189
update t1 set name='U+FF1A FULLWIDTH COLON' where ujis=0xA1A7;
--#
-- source: t/ctype_ujis_ucs2.test:190
update t1 set name='U+FF1B FULLWIDTH SEMICOLON' where ujis=0xA1A8;
--#
-- source: t/ctype_ujis_ucs2.test:191
update t1 set name='U+FF1F FULLWIDTH QUESTION MARK' where ujis=0xA1A9;
--#
-- source: t/ctype_ujis_ucs2.test:192
update t1 set name='U+FF01 FULLWIDTH EXCLAMATION MARK' where ujis=0xA1AA;
--#
-- source: t/ctype_ujis_ucs2.test:193
update t1 set name='U+309B KATAKANA-HIRAGANA VOICED SOUND MARK' where ujis=0xA1AB;
--#
-- source: t/ctype_ujis_ucs2.test:194
update t1 set name='U+309C KATAKANA-HIRAGANA SEMI-VOICED SOUND MARK' where ujis=0xA1AC;
--#
-- source: t/ctype_ujis_ucs2.test:195
update t1 set name='U+00B4 ACUTE ACCENT' where ujis=0xA1AD;
--#
-- source: t/ctype_ujis_ucs2.test:196
update t1 set name='U+FF40 FULLWIDTH GRAVE ACCENT' where ujis=0xA1AE;
--#
-- source: t/ctype_ujis_ucs2.test:197
update t1 set name='U+00A8 DIAERESIS' where ujis=0xA1AF;
--#
-- source: t/ctype_ujis_ucs2.test:198
update t1 set name='U+FF3E FULLWIDTH CIRCUMFLEX ACCENT' where ujis=0xA1B0;
--#
-- source: t/ctype_ujis_ucs2.test:199
update t1 set name='U+FFE3 FULLWIDTH MACRON' where ujis=0xA1B1;
--#
-- source: t/ctype_ujis_ucs2.test:200
update t1 set name='U+FF3F FULLWIDTH LOW LINE' where ujis=0xA1B2;
--#
-- source: t/ctype_ujis_ucs2.test:201
update t1 set name='U+30FD KATAKANA ITERATION MARK' where ujis=0xA1B3;
--#
-- source: t/ctype_ujis_ucs2.test:202
update t1 set name='U+30FE KATAKANA VOICED ITERATION MARK' where ujis=0xA1B4;
--#
-- source: t/ctype_ujis_ucs2.test:203
update t1 set name='U+309D HIRAGANA ITERATION MARK' where ujis=0xA1B5;
--#
-- source: t/ctype_ujis_ucs2.test:204
update t1 set name='U+309E HIRAGANA VOICED ITERATION MARK' where ujis=0xA1B6;
--#
-- source: t/ctype_ujis_ucs2.test:205
update t1 set name='U+3003 DITTO MARK' where ujis=0xA1B7;
--#
-- source: t/ctype_ujis_ucs2.test:206
update t1 set name='U+4EDD <CJK>' where ujis=0xA1B8;
--#
-- source: t/ctype_ujis_ucs2.test:207
update t1 set name='U+3005 IDEOGRAPHIC ITERATION MARK' where ujis=0xA1B9;
--#
-- source: t/ctype_ujis_ucs2.test:208
update t1 set name='U+3006 IDEOGRAPHIC CLOSING MARK' where ujis=0xA1BA;
