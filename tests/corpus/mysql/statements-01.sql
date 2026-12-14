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
-- source: t/auto_increment.test:34
create table t1 (
  skey tinyint unsigned NOT NULL auto_increment PRIMARY KEY,
  sval char(20)
);
--#
-- source: t/auto_increment.test:38
insert into t1 values (NULL, "hello");
--#
-- source: t/auto_increment.test:39
insert into t1 values (NULL, "hey");
--#
-- source: t/auto_increment.test:43
select _rowid,t1._rowid,skey,sval from t1;
--#
-- source: t/auto_increment.test:49
create table t1 (a char(10) not null, b int not null auto_increment, primary key(a,b));
--#
-- source: t/auto_increment.test:50
insert into t1 values ("a",1),("b",2),("a",2),("c",1);
--#
-- source: t/auto_increment.test:51
insert into t1 values ("a",NULL),("b",NULL),("c",NULL),("e",NULL);
--#
-- source: t/auto_increment.test:52
insert into t1 (a) values ("a"),("b"),("c"),("d");
--#
-- source: t/auto_increment.test:53
insert into t1 (a) values ('k'),('d');
--#
-- source: t/auto_increment.test:54
insert into t1 (a) values ("a");
--#
-- source: t/auto_increment.test:55
insert into t1 values ("d",last_insert_id());
--#
-- source: t/auto_increment.test:60
create table t1 (ordid int(8) not null auto_increment, ord  varchar(50) not null, primary key (ordid), index(ord,ordid));
--#
-- source: t/auto_increment.test:61
insert into t1 (ordid,ord) values (NULL,'sdj'),(NULL,'sdj');
--#
-- source: t/auto_increment.test:66
create table t1 (ordid int(8) not null auto_increment, ord  varchar(50) not null, primary key (ord,ordid));
--#
-- source: t/auto_increment.test:67
insert into t1 values (NULL,'sdj'),(NULL,'sdj'),(NULL,"abc"),(NULL,'abc'),(NULL,'zzz'),(NULL,'sdj'),(NULL,'abc');
--#
-- source: t/auto_increment.test:72
create table t1 (sid char(5), id int(2) NOT NULL auto_increment, key(sid,  id));
--#
-- source: t/auto_increment.test:73
create table t2 (sid char(20), id int(2));
--#
-- source: t/auto_increment.test:74
insert into t2 values ('skr',NULL),('skr',NULL),('test',NULL);
--#
-- source: t/auto_increment.test:75
insert into t1 select * from t2;
--#
-- source: t/auto_increment.test:78
drop table t1,t2;
--#
-- source: t/auto_increment.test:84
create table t1 (a int not null primary key auto_increment);
--#
-- source: t/auto_increment.test:85
insert into t1 values (0);
--#
-- source: t/auto_increment.test:86
update t1 set a=0;
--#
-- source: t/auto_increment.test:96
create table t1 (a int not null auto_increment primary key);
--#
-- source: t/auto_increment.test:97
insert into t1 values (NULL);
--#
-- source: t/auto_increment.test:98
insert into t1 values (-1);
--#
-- source: t/auto_increment.test:99
select last_insert_id();
--#
-- source: t/auto_increment.test:105
create table t1 (a int not null auto_increment primary key) /*!40102 engine=heap */;
--#
-- source: t/auto_increment.test:117
create table t1 (i tinyint unsigned not null auto_increment primary key);
--#
-- source: t/auto_increment.test:118
insert into t1 set i = 254;
--#
-- source: t/auto_increment.test:119
insert into t1 set i = null;
--#
-- source: t/auto_increment.test:121
explain select last_insert_id();
--#
-- source: t/auto_increment.test:130
create table t1 (i tinyint unsigned not null auto_increment, key (i));
--#
-- source: t/auto_increment.test:138
create table t1 (i tinyint unsigned not null auto_increment primary key, b int, unique (b));
--#
-- source: t/auto_increment.test:139
insert into t1 values (NULL, 10);
--#
-- source: t/auto_increment.test:141
insert into t1 values (NULL, 15);
--#
-- source: t/auto_increment.test:150
create table t1(a int auto_increment,b int null,primary key(a));
--#
-- source: t/auto_increment.test:152
insert into t1(a,b)values(NULL,1);
--#
-- source: t/auto_increment.test:153
insert into t1(a,b)values(200,2);
--#
-- source: t/auto_increment.test:154
insert into t1(a,b)values(0,3);
--#
-- source: t/auto_increment.test:155
insert into t1(b)values(4);
--#
-- source: t/auto_increment.test:156
insert into t1(b)values(5);
--#
-- source: t/auto_increment.test:157
insert into t1(b)values(6);
--#
-- source: t/auto_increment.test:158
insert into t1(b)values(7);
--#
-- source: t/auto_increment.test:159
select * from t1 order by b;
--#
-- source: t/auto_increment.test:162
create table t2 (a int);
--#
-- source: t/auto_increment.test:163
insert t2 values (1),(2);
--#
-- source: t/auto_increment.test:164
alter table t2 add b int auto_increment primary key;
--#
-- source: t/auto_increment.test:168
delete from t1 where a=0;
--#
-- source: t/auto_increment.test:169
update t1 set a=0 where b=5;
--#
-- source: t/auto_increment.test:172
update t1 set a=NULL where b=6;
--#
-- source: t/auto_increment.test:173
update t1 set a=300 where b=7;
--#
-- source: t/auto_increment.test:175
insert into t1(a,b)values(NULL,8);
--#
-- source: t/auto_increment.test:176
insert into t1(a,b)values(400,9);
--#
-- source: t/auto_increment.test:177
insert into t1(a,b)values(0,10);
--#
-- source: t/auto_increment.test:178
insert into t1(b)values(11);
--#
-- source: t/auto_increment.test:179
insert into t1(b)values(12);
--#
-- source: t/auto_increment.test:180
insert into t1(b)values(13);
--#
-- source: t/auto_increment.test:181
insert into t1(b)values(14);
--#
-- source: t/auto_increment.test:184
update t1 set a=0 where b=12;
--#
-- source: t/auto_increment.test:187
update t1 set a=NULL where b=13;
--#
-- source: t/auto_increment.test:188
update t1 set a=500 where b=14;
--#
-- source: t/auto_increment.test:197
insert into t1 values (1), (2), (3), (NULL), (NULL);
--#
-- source: t/auto_increment.test:203
insert into t1 values (1), (2), (3), (0), (0);
--#
-- source: t/auto_increment.test:210
insert into t1 values (0), (1), (2), (3);
--#
-- source: t/auto_increment.test:220
create table t1 (a int auto_increment primary key , b int null);
--#
-- source: t/auto_increment.test:222
insert into t1 values (0,1),(1,2),(2,3);
--#
-- source: t/auto_increment.test:226
insert into t1 values (0,4);
--#
-- source: t/auto_increment.test:233
CREATE TABLE t1 ( a INT AUTO_INCREMENT, b BLOB, PRIMARY KEY (a,b(10)));
--#
-- source: t/auto_increment.test:234
INSERT INTO t1 (b) VALUES ('aaaa');
--#
-- source: t/auto_increment.test:236
INSERT INTO t1 (b) VALUES ('');
--#
-- source: t/auto_increment.test:238
INSERT INTO t1 (b) VALUES ('bbbb');
--#
-- source: t/auto_increment.test:244
CREATE TABLE `t1` (
    t1_name VARCHAR(255) DEFAULT NULL,
    t1_id INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
    KEY (t1_name),
    PRIMARY KEY (t1_id)
) charset latin1 AUTO_INCREMENT = 1000;
--#
-- source: t/auto_increment.test:251
INSERT INTO t1 (t1_name) VALUES('MySQL');
--#
-- source: t/auto_increment.test:255
SELECT * from t1;
--#
-- source: t/auto_increment.test:259
DROP TABLE `t1`;
--#
-- source: t/auto_increment.test:265
create table t1(a int not null auto_increment primary key);
--#
-- source: t/auto_increment.test:266
create table t2(a int not null auto_increment primary key, t1a int);
--#
-- source: t/auto_increment.test:267
insert into t1 values(NULL);
--#
-- source: t/auto_increment.test:268
insert into t2 values (NULL, LAST_INSERT_ID()), (NULL, LAST_INSERT_ID());
--#
-- source: t/auto_increment.test:270
insert into t2 values (NULL, LAST_INSERT_ID()), (NULL, LAST_INSERT_ID()),
(NULL, LAST_INSERT_ID());
--#
-- source: t/auto_increment.test:273
insert into t2 values (NULL, LAST_INSERT_ID()), (NULL, LAST_INSERT_ID()),
(NULL, LAST_INSERT_ID()), (NULL, LAST_INSERT_ID());
--#
-- source: t/auto_increment.test:284
CREATE TABLE t1 ( `a` int(11) NOT NULL auto_increment, `b` int(11) default NULL,PRIMARY KEY  (`a`),UNIQUE KEY `b` (`b`));
--#
-- source: t/auto_increment.test:285
insert into t1 (b) values (1);
--#
-- source: t/auto_increment.test:286
replace into t1 (b) values (2), (1), (3);
--#
-- source: t/auto_increment.test:290
replace into t1 (b) values (2);
--#
-- source: t/auto_increment.test:291
replace into t1 (b) values (1);
--#
-- source: t/auto_increment.test:292
replace into t1 (b) values (3);
--#
-- source: t/auto_increment.test:296
create table t1 (rowid int not null auto_increment, val int not null,primary
key (rowid), unique(val));
--#
-- source: t/auto_increment.test:298
replace into t1 (val) values ('1'),('2');
--#
-- source: t/auto_increment.test:301
insert into t1 (val) values ('1'),('2');
--#
-- source: t/auto_increment.test:309
create table t1 (a int not null auto_increment primary key, val int);
--#
-- source: t/auto_increment.test:310
insert into t1 (val) values (1);
--#
-- source: t/auto_increment.test:311
update t1 set a=2 where a=1;
--#
-- source: t/auto_increment.test:320
CREATE TABLE t1 (t1 INT(10) PRIMARY KEY, t2 INT(10));
--#
-- source: t/auto_increment.test:321
INSERT INTO t1 VALUES(0, 0);
--#
-- source: t/auto_increment.test:322
INSERT INTO t1 VALUES(1, 1);
--#
-- source: t/auto_increment.test:329
create table t1 (a int primary key auto_increment, b int, c int, d timestamp default current_timestamp, unique(b),unique(c));
--#
-- source: t/auto_increment.test:330
insert into t1 values(null,1,1,now());
--#
-- source: t/auto_increment.test:331
insert into t1 values(null,0,0,null);
--#
-- source: t/auto_increment.test:333
replace into t1 values(null,1,0,null);
--#
-- source: t/auto_increment.test:341
create table t1 (a int primary key auto_increment, b int, c int, e int, d timestamp default current_timestamp, unique(b),unique(c),unique(e));
--#
-- source: t/auto_increment.test:342
insert into t1 values(null,1,1,1,now());
--#
-- source: t/auto_increment.test:343
insert into t1 values(null,0,0,0,null);
--#
-- source: t/auto_increment.test:344
replace into t1 values(null,1,0,2,null);
--#
-- source: t/auto_increment.test:352
CREATE TABLE t1 ( a INT );
--#
-- source: t/auto_increment.test:353
INSERT INTO t1 VALUES (1), (1);
--#
-- source: t/auto_increment.test:355
CREATE TABLE t2 ( a INT AUTO_INCREMENT KEY );
--#
-- source: t/auto_increment.test:357
INSERT INTO t2 SELECT a FROM t1;
--#
-- source: t/auto_increment.test:359
UPDATE t2 SET a = 2;
--#
-- source: t/auto_increment.test:361
SELECT a FROM t2;
--#
-- source: t/auto_increment.test:369
CREATE TABLE t1 (c1 BIGINT UNSIGNED AUTO_INCREMENT, PRIMARY KEY(c1)) engine=MyISAM;
--#
-- source: t/auto_increment.test:371
INSERT INTO t1 VALUES (18446744073709551601);
--#
-- source: t/auto_increment.test:375
SELECT @@SESSION.AUTO_INCREMENT_OFFSET;
--#
-- source: t/auto_increment.test:377
INSERT INTO t1 VALUES (NULL), (NULL), (NULL);
--#
-- source: t/auto_increment.test:391
CREATE TABLE t1 (pk INT AUTO_INCREMENT, PRIMARY KEY (pk));
--#
-- source: t/auto_increment.test:393
INSERT INTO t1 VALUES (NULL), (-1), (NULL);
--#
-- source: t/auto_increment.test:399
CREATE TABLE t1 (pk BIGINT UNSIGNED AUTO_INCREMENT, PRIMARY KEY (pk));
--#
-- source: t/auto_increment.test:401
INSERT INTO t1 VALUES (NULL), (18446744073709551615-1), (NULL);
--#
-- source: t/bench_count_distinct.test:15
create table t1(n int not null, key(n)) delay_key_write = 1;
--#
-- source: t/bench_count_distinct.test:25
select count(distinct n) from t1;
--#
-- source: t/bench_count_distinct.test:26
explain select count(distinct n) from t1;
--#
-- source: t/bigint.test:14
select 0,256,00000000000000065536,2147483647,-2147483648,2147483648,+4294967296;
--#
-- source: t/bigint.test:15
select 9223372036854775807,-009223372036854775808;
--#
-- source: t/bigint.test:16
select +9999999999999999999,-9999999999999999999;
--#
-- source: t/bigint.test:17
select cast(9223372036854775808 as unsigned)+1;
--#
-- source: t/bigint.test:18
select 9223372036854775808+1;
--#
-- source: t/bigint.test:19
select -(0-3),round(-(0-3)), round(9999999999999999999);
--#
-- source: t/bigint.test:20
select 1,11,101,1001,10001,100001,1000001,10000001,100000001,1000000001,10000000001,100000000001,1000000000001,10000000000001,100000000000001,1000000000000001,10000000000000001,100000000000000001,1000000000000000001,10000000000000000001;
--#
-- source: t/bigint.test:21
select -1,-11,-101,-1001,-10001,-100001,-1000001,-10000001,-100000001,-1000000001,-10000000001,-100000000001,-1000000000001,-10000000000001,-100000000000001,-1000000000000001,-10000000000000001,-100000000000000001,-1000000000000000001,-10000000000000000001;
--#
-- source: t/bigint.test:22
select conv(1,10,16),conv((1<<2)-1,10,16),conv((1<<10)-2,10,16),conv((1<<16)-3,10,16),conv((1<<25)-4,10,16),conv((1<<31)-5,10,16),conv((1<<36)-6,10,16),conv((1<<47)-7,10,16),conv((1<<48)-8,10,16),conv((1<<55)-9,10,16),conv((1<<56)-10,10,16),conv((1<<63)-11,10,16);
--#
-- source: t/bigint.test:30
create table t1 (a bigint unsigned not null, primary key(a));
--#
-- source: t/bigint.test:31
insert into t1 values (18446744073709551615), (0xFFFFFFFFFFFFFFFE), (18446744073709551613), (18446744073709551612);
--#
-- source: t/bigint.test:33
select * from t1 where a=18446744073709551615;
--#
-- source: t/bigint.test:35
delete from t1 where a=18446744073709551615;
--#
-- source: t/bigint.test:39
create table t1 ( a int not null default 1, big bigint );
--#
-- source: t/bigint.test:40
insert into t1 (big) values (-1),(12345678901234567),(9223372036854775807),(18446744073709551615);
--#
-- source: t/bigint.test:42
select min(big),max(big),max(big)-1 from t1;
--#
-- source: t/bigint.test:43
select min(big),max(big),max(big)-1 from t1 group by a;
--#
-- source: t/bigint.test:47
insert into t1 (big) values (18446744073709551615);
--#
-- source: t/bigint.test:64
create table t1 (id bigint auto_increment primary key, a int) auto_increment=9999999999;
--#
-- source: t/bigint.test:65
insert into t1 values (null,1);
--#
-- source: t/bigint.test:67
select * from t1 limit 9999999999;
--#
-- source: t/bigint.test:76
CREATE TABLE t1 ( quantity decimal(60,0));
--#
-- source: t/bigint.test:77
insert into t1 values (10000000000000000000);
--#
-- source: t/bigint.test:78
insert into t1 values (10000000000000000000.0);
--#
-- source: t/bigint.test:79
insert into t1 values ('10000000000000000000');
--#
-- source: t/bigint.test:84
SELECT '0x8000000000000001'+0;
--#
-- source: t/bigint.test:87
create table t1 (
 value64  bigint unsigned  not null,
 value32  integer          not null,
 primary key(value64, value32)
);
--#
-- source: t/bigint.test:93
create table t2 (
 value64  bigint unsigned  not null,
 value32  integer          not null,
 primary key(value64, value32)
);
--#
-- source: t/bigint.test:99
insert into t1 values(17156792991891826145, 1);
--#
-- source: t/bigint.test:100
insert into t1 values( 9223372036854775807, 2);
--#
-- source: t/bigint.test:101
insert into t2 values(17156792991891826145, 3);
--#
-- source: t/bigint.test:102
insert into t2 values( 9223372036854775807, 4);
--#
-- source: t/bigint.test:107
select * from t1, t2 where t1.value64=17156792991891826145 and
t2.value64=17156792991891826145;
--#
-- source: t/bigint.test:109
select * from t1, t2 where t1.value64=17156792991891826145 and
t2.value64=t1.value64;
--#
-- source: t/bigint.test:112
select * from t1, t2 where t1.value64= 9223372036854775807 and
t2.value64=9223372036854775807;
--#
-- source: t/bigint.test:114
select * from t1, t2 where t1.value64= 9223372036854775807 and
t2.value64=t1.value64;
--#
-- source: t/bigint.test:122
create table t1 (sint64 bigint not null);
--#
-- source: t/bigint.test:123
insert into t1 values (-9223372036854775808);
--#
-- source: t/bigint.test:134
create table t1 select 1 as 'a';
--#
-- source: t/bigint.test:140
create table t1 select 9223372036854775809 as 'a';
--#
-- source: t/bigint.test:154
create table t1 (a char(100), b varchar(100), c text, d blob);
--#
-- source: t/bigint.test:155
insert into t1 values(
  18446744073709551615,18446744073709551615,
  18446744073709551615, 18446744073709551615
);
--#
-- source: t/bigint.test:160
insert into t1 values (-1 | 0,-1 | 0,-1 | 0 ,-1 | 0);
--#
-- source: t/bigint.test:164
create table t1 ( quantity decimal(2) unsigned);
--#
-- source: t/bigint.test:165
insert into t1 values (500), (-500), (~0), (-1);
--#
-- source: t/bigint.test:174
CREATE TABLE t1 (
  `col1` INT(1) NULL,
  `col2` INT(2) NULL,
  `col3` INT(3) NULL,
  `col4` INT(4) NULL,
  `col5` INT(5) NULL,
  `col6` INT(6) NULL,
  `col7` INT(7) NULL,
  `col8` INT(8) NULL,
  `col9` INT(9) NULL,
  `col10` BIGINT(10) NULL,
  `col11` BIGINT(11) NULL,
  `col12` BIGINT(12) NULL,
  `col13` BIGINT(13) NULL,
  `col14` BIGINT(14) NULL,
  `col15` BIGINT(15) NULL,
  `col16` BIGINT(16) NULL,
  `col17` BIGINT(17) NULL,
  `col18` BIGINT(18) NULL,
  `col19` DECIMAL(19, 0) NULL,
  `col20` DECIMAL(20, 0) NULL,
  `col21` DECIMAL(21, 0) NULL,
  `col22` DECIMAL(22, 0) NULL,
  `col23` DECIMAL(23, 0) NULL,
  `col24` DECIMAL(24, 0) NULL,
  `col25` DECIMAL(25, 0) NULL,
  `col26` DECIMAL(26, 0) NULL,
  `col27` DECIMAL(27, 0) NULL,
  `col28` DECIMAL(28, 0) NULL,
  `col29` DECIMAL(29, 0) NULL,
  `col30` DECIMAL(30, 0) NULL,
  `col31` DECIMAL(31, 0) NULL,
  `col32` DECIMAL(32, 0) NULL,
  `col33` DECIMAL(33, 0) NULL,
  `col34` DECIMAL(34, 0) NULL,
  `col35` DECIMAL(35, 0) NULL,
  `col36` DECIMAL(36, 0) NULL,
  `col37` DECIMAL(37, 0) NULL,
  `col38` DECIMAL(38, 0) NULL,
  `fix1` DECIMAL(38, 1) NULL,
  `fix2` DECIMAL(38, 2) NULL,
  `fix3` DECIMAL(38, 3) NULL,
  `fix4` DECIMAL(38, 4) NULL,
  `fix5` DECIMAL(38, 5) NULL,
  `fix6` DECIMAL(38, 6) NULL,
  `fix7` DECIMAL(38, 7) NULL,
  `fix8` DECIMAL(38, 8) NULL,
  `fix9` DECIMAL(38, 9) NULL,
  `fix10` DECIMAL(38, 10) NULL,
  `fix11` DECIMAL(38, 11) NULL,
  `fix12` DECIMAL(38, 12) NULL,
  `fix13` DECIMAL(38, 13) NULL,
  `fix14` DECIMAL(38, 14) NULL,
  `fix15` DECIMAL(38, 15) NULL,
  `fix16` DECIMAL(38, 16) NULL,
  `fix17` DECIMAL(38, 17) NULL,
  `fix18` DECIMAL(38, 18) NULL,
  `fix19` DECIMAL(38, 19) NULL,
  `fix20` DECIMAL(38, 20) NULL,
  `fix21` DECIMAL(38, 21) NULL,
  `fix22` DECIMAL(38, 22) NULL,
  `fix23` DECIMAL(38, 23) NULL,
  `fix24` DECIMAL(38, 24) NULL,
  `fix25` DECIMAL(38, 25) NULL,
  `fix26` DECIMAL(38, 26) NULL,
  `fix27` DECIMAL(38, 27) NULL,
  `fix28` DECIMAL(38, 28) NULL,
  `fix29` DECIMAL(38, 29) NULL,
  `fix30` DECIMAL(38, 30) NULL
);
--#
-- source: t/bigint.test:245
INSERT INTO t1(`col1`, `col2`, `col3`, `col4`, `col5`, `col6`, `col7`, `col8`, `col9`, `col10`, `col11`, `col12`, `col13`, `col14`, `col15`, `col16`, `col17`, `col18`, `col19`, `col20`, `col21`, `col22`, `col23`, `col24`, `col25`, `col26`, `col27`, `col28`, `col29`, `col30`, `col31`, `col32`, `col33`, `col34`, `col35`, `col36`, `col37`, `col38`, `fix1`, `fix2`, `fix3`, `fix4`, `fix5`, `fix6`, `fix7`, `fix8`, `fix9`, `fix10`, `fix11`, `fix12`, `fix13`, `fix14`, `fix15`, `fix16`, `fix17`, `fix18`, `fix19`, `fix20`, `fix21`, `fix22`, `fix23`, `fix24`, `fix25`, `fix26`, `fix27`, `fix28`, `fix29`, `fix30`)
VALUES (9, 99, 999, 9999, 99999, 999999, 9999999, 99999999, 999999999,
9999999999, 99999999999, 999999999999, 9999999999999, 99999999999999,
999999999999999, 9999999999999999, 99999999999999999, 999999999999999999,
9999999999999999999, 99999999999999999999, 999999999999999999999,
9999999999999999999999, 99999999999999999999999, 999999999999999999999999,
9999999999999999999999999, 99999999999999999999999999,
999999999999999999999999999, 9999999999999999999999999999,
99999999999999999999999999999, 999999999999999999999999999999,
9999999999999999999999999999999, 99999999999999999999999999999999,
999999999999999999999999999999999, 9999999999999999999999999999999999,
99999999999999999999999999999999999, 999999999999999999999999999999999999,
9999999999999999999999999999999999999, 99999999999999999999999999999999999999,
9999999999999999999999999999999999999.9,
999999999999999999999999999999999999.99,
99999999999999999999999999999999999.999,
9999999999999999999999999999999999.9999,
999999999999999999999999999999999.99999,
99999999999999999999999999999999.999999,
9999999999999999999999999999999.9999999,
999999999999999999999999999999.99999999,
99999999999999999999999999999.999999999,
9999999999999999999999999999.9999999999,
999999999999999999999999999.99999999999,
99999999999999999999999999.999999999999,
9999999999999999999999999.9999999999999,
999999999999999999999999.99999999999999,
99999999999999999999999.999999999999999,
9999999999999999999999.9999999999999999,
999999999999999999999.99999999999999999,
99999999999999999999.999999999999999999,
9999999999999999999.9999999999999999999,
999999999999999999.99999999999999999999,
99999999999999999.999999999999999999999,
9999999999999999.9999999999999999999999,
999999999999999.99999999999999999999999,
99999999999999.999999999999999999999999,
9999999999999.9999999999999999999999999,
999999999999.99999999999999999999999999,
99999999999.999999999999999999999999999,
9999999999.9999999999999999999999999999,
999999999.99999999999999999999999999999,
99999999.999999999999999999999999999999);
--#
-- source: t/bigint.test:293
create table t1 (bigint_col bigint unsigned);
--#
-- source: t/bigint.test:294
insert into t1 values (17666000000000000000);
--#
-- source: t/bigint.test:295
select * from t1 where bigint_col=17666000000000000000;
--#
-- source: t/bigint.test:296
select * from t1 where bigint_col='17666000000000000000';
--#
-- source: t/bigint.test:302
select cast(10000002383263201056 as unsigned) mod 50 as result;
--#
-- source: t/bigint.test:304
create table t1 (c1 bigint unsigned);
--#
-- source: t/bigint.test:305
insert into t1 values (10000002383263201056);
--#
-- source: t/bigint.test:306
select c1 mod 50 as result from t1;
--#
-- source: t/bigint.test:313
select cast(19999999999999999999 as signed);
--#
-- source: t/bigint.test:314
select cast(-19999999999999999999 as signed);
--#
-- source: t/bigint.test:323
select -9223372036854775808;
--#
-- source: t/bigint.test:324
select -(9223372036854775808);
--#
-- source: t/bigint.test:325
select -((9223372036854775808));
--#
-- source: t/bigint.test:326
select -(-(9223372036854775808));
--#
-- source: t/bigint.test:329
select --9223372036854775808, ---9223372036854775808, ----9223372036854775808;
--#
-- source: t/bigint.test:330
select -(-9223372036854775808), -(-(-9223372036854775808));
--#
-- source: t/bigint.test:333
create table t1 select -9223372036854775808 bi;
--#
-- source: t/bigint.test:336
create table t1 select -9223372036854775809 bi;
--#
-- source: t/bigint.test:344
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY,
                 a BIGINT(20) UNSIGNED,
                 b VARCHAR(20));
--#
-- source: t/bigint.test:348
INSERT INTO t1 (a) VALUES
  (0),
  (CAST(0x7FFFFFFFFFFFFFFF AS UNSIGNED)),
  (CAST(0x8000000000000000 AS UNSIGNED)),
  (CAST(0xFFFFFFFFFFFFFFFF AS UNSIGNED));
--#
-- source: t/bigint.test:354
UPDATE t1 SET b = a;
--#
-- source: t/bigint.test:378
CREATE TABLE t_bigint(id BIGINT);
--#
-- source: t/bigint.test:379
INSERT INTO t_bigint VALUES (1), (2);
--#
-- source: t/bigint.test:381
SELECT id, id >= 1.1 FROM t_bigint;
--#
-- source: t/bigint.test:382
SELECT id, 1.1 <= id FROM t_bigint;
--#
-- source: t/bigint.test:384
SELECT id, id = 1.1 FROM t_bigint;
--#
-- source: t/bigint.test:385
SELECT id, 1.1 = id FROM t_bigint;
--#
-- source: t/bigint.test:387
SELECT * from t_bigint WHERE id = 1.1;
--#
-- source: t/bigint.test:388
SELECT * from t_bigint WHERE id = 1.1e0;
--#
-- source: t/bigint.test:389
SELECT * from t_bigint WHERE id = '1.1';
--#
-- source: t/bigint.test:390
SELECT * from t_bigint WHERE id = '1.1e0';
--#
-- source: t/bigint.test:392
SELECT * from t_bigint WHERE id IN (1.1, 2.2);
--#
-- source: t/bigint.test:393
SELECT * from t_bigint WHERE id IN (1.1e0, 2.2e0);
--#
-- source: t/bigint.test:394
SELECT * from t_bigint WHERE id IN ('1.1', '2.2');
--#
-- source: t/bigint.test:395
SELECT * from t_bigint WHERE id IN ('1.1e0', '2.2e0');
--#
-- source: t/bigint.test:397
SELECT * from t_bigint WHERE id BETWEEN 1.1 AND 1.9;
--#
-- source: t/bigint.test:398
SELECT * from t_bigint WHERE id BETWEEN 1.1e0 AND 1.9e0;
--#
-- source: t/bigint.test:399
SELECT * from t_bigint WHERE id BETWEEN '1.1' AND '1.9';
--#
-- source: t/bigint.test:400
SELECT * from t_bigint WHERE id BETWEEN '1.1e0' AND '1.9e0';
--#
-- source: t/bigint.test:402
DROP TABLE t_bigint;
--#
-- source: t/bigint.test:408
CREATE TABLE t1 (a BIGINT);
--#
-- source: t/bigint.test:412
SELECT * FROM t1 WHERE coalesce(a) BETWEEN 0 and 0.9;
--#
-- source: t/bigint.test:413
SELECT * FROM t1 WHERE coalesce(a)=0.9;
--#
-- source: t/bigint.test:414
SELECT * FROM t1 WHERE coalesce(a) in (0.8,0.9);
--#
-- source: t/bigint.test:417
SELECT * FROM t1 WHERE a BETWEEN 0 AND 0.9;
--#
-- source: t/bigint.test:418
SELECT * FROM t1 WHERE a=0.9;
--#
-- source: t/bigint.test:419
SELECT * FROM t1 WHERE a IN (0.8,0.9);
--#
-- source: t/bigint.test:429
create table t (id bigint unsigned, b int);
--#
-- source: t/bigint.test:431
insert into t values(8894754949779693574,1);
--#
-- source: t/bigint.test:432
insert into t values(8894754949779693579,2);
--#
-- source: t/bigint.test:433
insert into t values(17790886498483827171,3);
--#
-- source: t/bigint.test:435
select count(*) from t 
where id>=8894754949779693574 and id <=17790886498483827171;
--#
-- source: t/bigint.test:438
select count(*) from t 
where id between 8894754949779693574 and 17790886498483827171;
--#
-- source: t/bigint.test:449
drop table t;
--#
-- source: t/bigint.test:457
SELECT (184467440737095 BETWEEN 0 AND 18446744073709551500);
--#
-- source: t/bigint.test:459
SELECT 184467440737095 >= 0;
--#
-- source: t/bigint.test:460
SELECT 0 <= 18446744073709551500;
--#
-- source: t/bigint.test:467
SELECT CAST(100 AS UNSIGNED) BETWEEN 1 AND -1;
--#
-- source: t/bigint.test:468
SELECT CAST(100 AS UNSIGNED) NOT BETWEEN 1 AND -1;
--#
-- source: t/bigint.test:470
SELECT CAST(0 AS UNSIGNED) BETWEEN 0 AND -1;
--#
-- source: t/bigint.test:471
SELECT CAST(0 AS UNSIGNED) NOT BETWEEN 0 AND -1;
--#
-- source: t/bigint.test:486
select -9223372036854775808 mod 9223372036854775810 as result;
--#
-- source: t/bigint.test:498
SELECT ( 9223372036854775808 BETWEEN 9223372036854775808 AND 9223372036854775808 );
--#
-- source: t/bigint.test:499
SELECT ( 9223372036854775807 BETWEEN 9223372036854775808 AND 1 );
--#
-- source: t/bigint.test:500
SELECT ( -1 BETWEEN 9223372036854775808 AND 1 );
--#
-- source: t/bigint.test:501
SELECT ( 0 BETWEEN 9223372036854775808 AND 1 );
--#
-- source: t/bigint.test:502
SELECT ( 1 BETWEEN 9223372036854775808 AND 1 );
--#
-- source: t/binary.test:9
drop table if exists t1,t2;
--#
-- source: t/binary.test:12
create table t1 (name char(20) not null, primary key (name)) charset latin1;
--#
-- source: t/binary.test:13
create table t2 (name char(20) collate utf8mb4_bin not null, primary key (name));
--#
-- source: t/binary.test:17
insert into t2 select * from t1;
--#
-- source: t/binary.test:19
select * from t1 order by name;
--#
-- source: t/binary.test:20
select concat("*",name,"*") from t1 order by 1;
--#
-- source: t/binary.test:21
select min(name),min(concat("*",name,"*")),max(name),max(concat("*",name,"*")) from t1;
--#
-- source: t/binary.test:22
select * from t2 order by name;
--#
-- source: t/binary.test:23
select concat("*",name,"*") from t2 order by 1;
--#
-- source: t/binary.test:24
select min(name),min(concat("*",name,"*")),max(name),max(concat("*",name,"*")) from t2;
--#
-- source: t/binary.test:35
create table t1 (a char(10) not null, b char(10) collate latin1_bin not null,key (a), key(b)) charset latin1;
--#
-- source: t/binary.test:36
insert into t1 values ("hello ","hello "),("hello2 ","hello2 ");
--#
-- source: t/binary.test:37
select concat("-",a,"-",b,"-") from t1 where a="hello";
--#
-- source: t/binary.test:38
select concat("-",a,"-",b,"-") from t1 where a="hello ";
--#
-- source: t/binary.test:39
select concat("-",a,"-",b,"-") from t1 ignore index (a) where a="hello ";
--#
-- source: t/binary.test:40
select concat("-",a,"-",b,"-") from t1 where b="hello";
--#
-- source: t/binary.test:41
select concat("-",a,"-",b,"-") from t1 where b="hello ";
--#
-- source: t/binary.test:42
select concat("-",a,"-",b,"-") from t1 ignore index (b) where b="hello ";
--#
-- source: t/binary.test:45
select concat("-",a,"-",b,"-") from t1;
--#
-- source: t/binary.test:53
create table t1 (b char(8));
--#
-- source: t/binary.test:55
select b from t1 where cast(b as binary)  like '';
--#
-- source: t/binary.test:57
select b from t1 group by cast(b as binary) like '';
--#
-- source: t/binary.test:59
select b from t1 having cast(b as binary) like '';
--#
-- source: t/binary.test:65
create table t1 (a char(3) binary, b binary(3)) charset latin1;
--#
-- source: t/binary.test:66
insert into t1 values ('aaa','bbb'),('AAA','BBB');
--#
-- source: t/binary.test:67
select upper(a),upper(b) from t1;
--#
-- source: t/binary.test:68
select lower(a),lower(b) from t1;
--#
-- source: t/binary.test:69
select * from t1 where upper(a)='AAA';
--#
-- source: t/binary.test:70
select * from t1 where lower(a)='aaa';
--#
-- source: t/binary.test:71
select * from t1 where upper(b)='BBB';
--#
-- source: t/binary.test:72
select * from t1 where lower(b)='bbb';
--#
-- source: t/binary.test:73
select charset(a), charset(b), charset(cast('ccc' as binary)) from t1 limit 1;
--#
-- source: t/binary.test:74
select collation(a), collation(b), collation(cast('ccc' as binary)) from t1 limit 1;
--#
-- source: t/binary.test:81
create table t1( firstname char(20), lastname char(20));
--#
-- source: t/binary.test:82
insert into t1 values ("john","doe"),("John","Doe");
--#
-- source: t/binary.test:83
select * from t1 where firstname='john' and firstname like cast('john' as binary);
--#
-- source: t/binary.test:84
select * from t1 where firstname='john' and cast('john' as binary) = firstname;
--#
-- source: t/binary.test:85
select * from t1 where firstname='john' and firstname = cast('john' as binary);
--#
-- source: t/binary.test:86
select * from t1 where firstname='John' and firstname like cast('john' as binary);
--#
-- source: t/binary.test:93
create table t1 (a binary) charset utf8mb4;
--#
-- source: t/binary.test:105
create table t1 (col1 binary(4));
--#
-- source: t/binary.test:106
insert into t1 values ('a'),('a ');
--#
-- source: t/binary.test:107
select hex(col1) from t1;
--#
-- source: t/binary.test:110
insert into t1 values ('b'),('b ');
--#
-- source: t/binary.test:119
CREATE TABLE t1 (
  a binary(20) NOT NULL DEFAULT '\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0', 
  index idx(a)
);
--#
-- source: t/binary.test:123
INSERT INTO t1 SET a=unhex('1F9480179366F2BF567E1C4B964C1EF029087575');
--#
-- source: t/binary.test:124
INSERT INTO t1 SET a=unhex('1F9480179366F2BF567E1C4B964C1EF029082020');
--#
-- source: t/binary.test:125
INSERT INTO t1 SET a=unhex('1F9480179366F2BF567E1C4B964C1EF029080707');
--#
-- source: t/binary.test:127
SELECT hex(a) FROM t1 order by a;
--#
-- source: t/binary.test:129
EXPLAIN SELECT hex(a) FROM t1 order by a;
--#
-- source: t/binary.test:131
SELECT hex(a) from t1 WHERE a=unhex('1F9480179366F2BF567E1C4B964C1EF029082020');
--#
-- source: t/binary.test:132
EXPLAIN
SELECT hex(a) from t1 WHERE a=unhex('1F9480179366F2BF567E1C4B964C1EF029082020');
--#
-- source: t/binary.test:135
SELECT hex(a) from t1 WHERE a=unhex('1F9480179366F2BF567E1C4B964C1EF02908');
--#
-- source: t/binary.test:139
CREATE TABLE t1 (
  id numeric(20) NOT NULL,
  lang varchar(8) NOT NULL,
  msg varchar(32) NOT NULL,
  PRIMARY KEY (id,lang)
);
--#
-- source: t/binary.test:145
INSERT INTO t1 VALUES (33, 'en', 'zzzzzzz');
--#
-- source: t/binary.test:146
INSERT INTO t1 VALUES (31, 'en', 'xxxxxxx');
--#
-- source: t/binary.test:147
INSERT INTO t1 VALUES (32, 'en', 'yyyyyyy');
--#
-- source: t/binary.test:148
SELECT * FROM t1 WHERE id=32;
--#
-- source: t/binary_to_hex.test:16
DROP TABLE IF EXISTS t1, t2;
--#
-- source: t/binary_to_hex.test:19
CREATE TABLE t1 (c1  TINYBLOB,
                 c2  BLOB,
                 c3  MEDIUMBLOB,
                 c4  LONGBLOB,
                 c5  TEXT,
                 c6  BIT(1),
                 c7  CHAR,
                 c8  VARCHAR(10),
                 c9  GEOMETRY) CHARACTER SET = binary;
--#
-- source: t/binary_to_hex.test:31
INSERT INTO t1 VALUES ('tinyblob-text readable', 'blob-text readable',
                       'mediumblob-text readable', 'longblob-text readable',
                       'text readable', b'1', 'c', 'variable',
                        POINT(1, 1));
--#
-- source: t/binary_to_hex.test:36
CREATE TABLE t2(id int, `col1` binary(10),`col2` blob);
--#
-- source: t/binary_to_hex.test:40
INSERT INTO t2 VALUES (1, X'AB1234', X'123ABC'), (2, X'DE1234', X'123DEF');
--#
-- source: t/binlog_storage_iterator_skip_binlog.test:11
SELECT * FROM performance_schema.binlog_storage_iterator_entries;
--#
-- source: t/blackhole.test:12
CREATE TABLE t1(a INT NOT NULL);
--#
-- source: t/blackhole.test:13
INSERT INTO t1 VALUES (1), (2), (3);
--#
-- source: t/blackhole.test:14
CREATE TABLE t2 (a INT UNSIGNED, b INT, UNIQUE KEY (a, b)) ENGINE=BLACKHOLE;
--#
-- source: t/blackhole.test:26
CREATE TABLE t1(a INT, b INT, c INT, KEY(c), UNIQUE(a)) ENGINE = BLACKHOLE;
--#
-- source: t/blackhole.test:27
SELECT 0 FROM t1 FORCE INDEX FOR GROUP BY(a) WHERE a = 0 OR b = 0 AND c = 0;
--#
-- source: t/blackhole.test:37
CREATE TABLE t(a VARCHAR(10), FULLTEXT (a)) ENGINE = BLACKHOLE;
--#
-- source: t/blackhole.test:38
INSERT INTO t VALUES ('abc'), ('xyz');
--#
-- source: t/blackhole_plugin.test:9
CREATE TABLE t1(a int) ENGINE=BLACKHOLE;
--#
-- source: t/bool.test:9
SELECT IF(NULL AND 1, 1, 2), IF(1 AND NULL, 1, 2);
--#
-- source: t/bool.test:10
SELECT NULL AND 1, 1 AND NULL, 0 AND NULL, NULL and 0;
--#
-- source: t/bool.test:13
insert into t1 values (0),(1),(NULL);
--#
-- source: t/bool.test:14
SELECT * FROM t1 WHERE IF(a AND 1, 0, 1);
--#
-- source: t/bool.test:15
SELECT * FROM t1 WHERE IF(1 AND a, 0, 1);
--#
-- source: t/bool.test:16
SELECT * FROM t1 where NOT(a AND 1);
--#
-- source: t/bool.test:17
SELECT * FROM t1 where NOT(1 AND a);
--#
-- source: t/bool.test:18
SELECT * FROM t1 where (a AND 1)=0;
--#
-- source: t/bool.test:19
SELECT * FROM t1 where (1 AND a)=0;
--#
-- source: t/bool.test:20
SELECT * FROM t1 where (1 AND a)=1;
--#
-- source: t/bool.test:21
SELECT * FROM t1 where (1 AND a) IS NULL;
--#
-- source: t/bool.test:25
select * from t1 where not a between 2 and 3;
--#
-- source: t/bool.test:30
select a, a is false, a is true, a is unknown from t1;
--#
-- source: t/bool.test:31
select a, a is not false, a is not true, a is not unknown from t1;
--#
-- source: t/bool.test:35
SELECT * FROM t1 WHERE NULL AND (@a:=@a+1);
--#
-- source: t/bool.test:36
SELECT * FROM t1 WHERE NOT(a>=0 AND NULL AND (@b:=@b+1));
--#
-- source: t/bool.test:37
SELECT * FROM t1 WHERE a=2 OR (NULL AND (@a:=@a+1));
--#
-- source: t/bool.test:38
SELECT * FROM t1 WHERE NOT(a=2 OR (NULL AND (@b:=@b+1)));
--#
-- source: t/bool.test:48
insert into t1 values(null, null), (0, null), (1, null), (null, 0), (null, 1), (0, 0), (0, 1), (1, 0), (1, 1);
--#
-- source: t/bool.test:53
select ifnull(A, 'N') as A, ifnull(B, 'N') as B, ifnull(not A, 'N') as nA, ifnull(not B, 'N') as nB, ifnull(A and B, 'N') as AB, ifnull(not (A and B), 'N') as `n(AB)`, ifnull((not A or not B), 'N') as nAonB, ifnull(A or B, 'N') as AoB, ifnull(not(A or B), 'N') as `n(AoB)`, ifnull(not A and not B, 'N') as nAnB from t1;
--#
-- source: t/bool.test:58
select ifnull(A=1, 'N') as A, ifnull(B=1, 'N') as B, ifnull(not (A=1), 'N') as nA, ifnull(not (B=1), 'N') as nB, ifnull((A=1) and (B=1), 'N') as AB, ifnull(not ((A=1) and (B=1)), 'N') as `n(AB)`, ifnull((not (A=1) or not (B=1)), 'N') as nAonB, ifnull((A=1) or (B=1), 'N') as AoB, ifnull(not((A=1) or (B=1)), 'N') as `n(AoB)`, ifnull(not (A=1) and not (B=1), 'N') as nAnB from t1;
--#
-- source: t/bug17666696.test:7
SELECT CONNECTION_ID() INTO @id1;
--#
-- source: t/bug17666696.test:8
SELECT MAX(processlist_id) FROM performance_schema.threads INTO @id2;
--#
-- source: t/bug17666696.test:9
SELECT variable_value FROM performance_schema.global_status WHERE variable_name='connections' INTO @id3;
--#
-- source: t/bug17666696.test:11
SELECT (@id1=@id2);
--#
-- source: t/bug17666696.test:13
SELECT (@id2=@id3);
--#
-- source: t/bug17666696.test:38
SELECT (@id3=@id4);
--#
-- source: t/bug26331795.test:13
SELECT @@global.log_error_services;
--#
-- source: t/bug28940878.test:2
CREATE TABLE t1(d DATE);
--#
-- source: t/bug28940878.test:3
INSERT INTO t1 VALUES('2011-02-20');
--#
-- source: t/bug28940878.test:7
SELECT * FROM t1 WHERE d <= '2013-02-32';
--#
-- source: t/bug28940878.test:9
SELECT * FROM t1 WHERE d <= '2013-02-30';
--#
-- source: t/bug28940878.test:11
SELECT * FROM t1 WHERE d >= '0000-00-00';
--#
-- source: t/bug28940878.test:13
SELECT * FROM t1 WHERE d >= 'wrong-date';
--#
-- source: t/bug29175494.test:11
CREATE TABLE t1 (
  col_int_key integer,
  col_varchar varchar(1),
  col_varchar_key varchar(1),
  KEY k1 (col_int_key),
  KEY k2 (col_varchar_key)
);
--#
-- source: t/bug29175494.test:19
INSERT INTO t1 VALUES (1,'f','5'),(2,'H','f'),(3,'D','u');
--#
-- source: t/bug29175494.test:22
CREATE TABLE t2 (
  col_int_key integer,
  col_varchar varchar(1),
  col_varchar_key varchar(1),
  KEY k3 (col_int_key),
  KEY k4 (col_varchar_key)
);
--#
-- source: t/bug29175494.test:30
INSERT INTO t2 VALUES (4,'w','c');
--#
-- source: t/bug29175494.test:32
CREATE TABLE a (
  f1 varchar(1),
  KEY k5 (f1)
);
--#
-- source: t/bug29175494.test:37
CREATE VIEW v1 AS SELECT f1 from a;
--#
-- source: t/bug29175494.test:53
SELECT col_varchar_key FROM t1
WHERE ( col_varchar_key, col_varchar_key ) NOT IN (
  SELECT alias1.col_varchar_key, alias1.col_varchar_key
  FROM (
    t1 AS alias1
    JOIN ( t1 AS alias2 JOIN t2 ON t2.col_varchar_key = alias2.col_varchar_key )
      ON ( t2.col_int_key = alias2.col_int_key AND alias2.col_varchar_key IN ( SELECT f1 FROM v1 ) ) )
  WHERE alias1.col_varchar >= 'Z' );
--#
-- source: t/bug29175494.test:63
DROP TABLE t1, t2, a;
--#
-- source: t/bug33509.test:8
create table t1 (a int not null);
--#
-- source: t/bug35507223.test:1
CREATE TABLE v0(c1 INT);
--#
-- source: t/bug35507223.test:6
DROP TABLE v0;
--#
-- source: t/bug38657550.test:7
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  col1 INT,
  col2 INT,
  col3 INT,
  KEY index_col2(col2),
  KEY index_col3(col3),
  KEY index_c123(col1, col2, col3)
);
--#
-- source: t/bug39022.test:11
CREATE TABLE t1(a TINYINT NOT NULL,b TINYINT,PRIMARY KEY(b)) ENGINE=innodb;
--#
-- source: t/bug39022.test:12
CREATE TABLE t2(d TINYINT NOT NULL,UNIQUE KEY(d)) ENGINE=innodb;
--#
-- source: t/bug39022.test:13
INSERT INTO t1 VALUES (13,0),(8,1),(9,2),(6,3),
(11,5),(11,6),(7,7),(7,8),(4,9),(6,10),(3,11),(11,12),
(12,13),(7,14);
--#
-- source: t/bug39022.test:16
INSERT INTO t2 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
(11),(12),(13),(14);
--#
-- source: t/bug39022.test:31
REPLACE INTO t2 VALUES (-17);
--#
-- source: t/bug39022.test:32
SELECT d FROM t2,t1 WHERE d=(SELECT MAX(a) FROM t1 WHERE t1.a > t2.d) LOCK IN SHARE MODE;
--#
-- source: t/bug39022.test:36
REPLACE INTO t1(a,b) VALUES (67,20);
--#
-- source: t/bug39022.test:42
REPLACE INTO t1(a,b) VALUES (65,-50);
--#
-- source: t/bug39022.test:43
REPLACE INTO t2 VALUES (-91);
--#
-- source: t/bug46261.test:10
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.plugins
  WHERE plugin_name='example';
--#
-- source: t/bug46760.test:5
CREATE TABLE t1 (a INT) ENGINE=InnoDB;
--#
-- source: t/bug46760_myisam.test:9
CREATE TABLE t1 (a INT) ROW_FORMAT=compressed, ENGINE=MyISAM;
--#
-- source: t/bug58669.test:9
CREATE TABLE db1.t1(a INT);
--#
-- source: t/bug58669.test:13
SELECT CURRENT_USER();
--#
-- source: t/bug58669.test:16
INSERT INTO db1.t1 VALUES (1);
--#
-- source: t/bulk_replace.test:8
CREATE TABLE t1 (a int, unique (a), b int not null, unique(b), c int not null, index(c));
--#
-- source: t/bulk_replace.test:9
replace into t1 values (1,1,1),(2,2,2),(3,1,3);
--#
-- source: t/case.test:10
select CASE "b" when "a" then 1 when "b" then 2 END;
--#
-- source: t/case.test:11
select CASE "c" when "a" then 1 when "b" then 2 END;
--#
-- source: t/case.test:12
select CASE "c" when "a" then 1 when "b" then 2 ELSE 3 END;
--#
-- source: t/case.test:15
select CASE concat("a","b") when concat("ab","") then "a" when "b" then "b" end;
--#
-- source: t/case.test:16
select CASE when 1=0 then "true" else "false" END;
--#
-- source: t/case.test:17
select CASE 1 when 1 then "one" WHEN 2 then "two" ELSE "more" END;
--#
-- source: t/case.test:18
explain select CASE 1 when 1 then "one" WHEN 2 then "two" ELSE "more" END;
--#
-- source: t/case.test:19
select CASE 2.0 when 1 then "one" WHEN 2.0 then "two" ELSE "more" END;
--#
-- source: t/case.test:20
select (CASE "two" when "one" then "1" WHEN "two" then "2" END) | 0;
--#
-- source: t/case.test:21
select (CASE "two" when "one" then 1.00 WHEN "two" then 2.00 END) +0.0;
--#
-- source: t/case.test:22
select case 1/0 when "a" then "true" else "false" END;
--#
-- source: t/case.test:23
select case 1/0 when "a" then "true" END;
--#
-- source: t/case.test:24
select (case 1/0 when "a" then "true" END) | 0;
--#
-- source: t/case.test:25
select (case 1/0 when "a" then "true" END) + 0.0;
--#
-- source: t/case.test:26
select case when 1>0 then "TRUE" else "FALSE" END;
--#
-- source: t/case.test:27
select case when 1<0 then "TRUE" else "FALSE" END;
--#
-- source: t/case.test:33
insert into t1 values(1),(2),(3),(4);
--#
-- source: t/case.test:35
select case a when 1 then 2 when 2 then 3 else 0 end as fcase, count(*) from t1 group by fcase;
--#
-- source: t/case.test:37
explain select case a when 1 then 2 when 2 then 3 else 0 end as fcase, count(*) from t1 group by fcase;
--#
-- source: t/case.test:39
select case a when 1 then "one" when 2 then "two" else "nothing" end as fcase, count(*) from t1 group by fcase;
--#
-- source: t/case.test:46
create table t1 (`row` int not null, col int not null, val varchar(255) not null);
--#
-- source: t/case.test:47
insert into t1 values (1,1,'orange'),(1,2,'large'),(2,1,'yellow'),(2,2,'medium'),(3,1,'green'),(3,2,'small');
--#
-- source: t/case.test:48
select max(case col when 1 then val else null end) as color from t1 group by `row`;
--#
-- source: t/case.test:56
CREATE TABLE t1 SELECT 
 CASE WHEN 1 THEN _latin1'a' COLLATE latin1_danish_ci ELSE _latin1'a' END AS c1,
 CASE WHEN 1 THEN _latin1'a' ELSE _latin1'a' COLLATE latin1_danish_ci END AS c2,
 CASE WHEN 1 THEN 'a' ELSE  1  END AS c3,
 CASE WHEN 1 THEN  1  ELSE 'a' END AS c4,
 CASE WHEN 1 THEN 'a' ELSE 1.0 END AS c5,
 CASE WHEN 1 THEN 1.0 ELSE 'a' END AS c6,
 CASE WHEN 1 THEN  1  ELSE 1.0 END AS c7,
 CASE WHEN 1 THEN 1.0 ELSE  1  END AS c8,
 CASE WHEN 1 THEN 1.0 END AS c9,
 CASE WHEN 1 THEN 0.1e1 else 0.1 END AS c10,
 CASE WHEN 1 THEN 0.1e1 else 1 END AS c11,
 CASE WHEN 1 THEN 0.1e1 else '1' END AS c12
;
--#
-- source: t/case.test:74
SELECT CASE 
  WHEN 1 
  THEN _latin1'a' COLLATE latin1_danish_ci 
  ELSE _latin1'a' COLLATE latin1_swedish_ci
  END;
--#
-- source: t/case.test:81
SELECT CASE _latin1'a' COLLATE latin1_general_ci
  WHEN _latin1'a' COLLATE latin1_danish_ci  THEN 1
  WHEN _latin1'a' COLLATE latin1_swedish_ci THEN 2
  END;
--#
-- source: t/case.test:86
SELECT 
CASE _latin1'a' COLLATE latin1_general_ci  WHEN _latin1'A' THEN '1' ELSE 2 END,
CASE _latin1'a' COLLATE latin1_bin         WHEN _latin1'A' THEN '1' ELSE 2 END,
CASE _latin1'a' WHEN _latin1'A' COLLATE latin1_swedish_ci THEN '1' ELSE 2 END,
CASE _latin1'a' WHEN _latin1'A' COLLATE latin1_bin        THEN '1' ELSE 2 END
;
--#
-- source: t/case.test:104
CREATE TABLE t1 SELECT COALESCE(_latin1'a',_latin2'a');
--#
-- source: t/case.test:106
CREATE TABLE t1 SELECT COALESCE('a' COLLATE latin1_swedish_ci,'b' COLLATE latin1_bin);
--#
-- source: t/case.test:107
CREATE TABLE t1 SELECT 
 COALESCE(1), COALESCE(1.0),COALESCE('a'),
 COALESCE(1,1.0), COALESCE(1,'1'),COALESCE(1.1,'1'),
 COALESCE('a' COLLATE latin1_bin,'b');
--#
-- source: t/case.test:111
explain SELECT 
 COALESCE(1), COALESCE(1.0),COALESCE('a'),
 COALESCE(1,1.0), COALESCE(1,'1'),COALESCE(1.1,'1'),
 COALESCE('a' COLLATE latin1_bin,'b');
--#
-- source: t/case.test:119
CREATE TABLE t1 SELECT IFNULL('a' COLLATE latin1_swedish_ci, 'b' COLLATE latin1_bin);
--#
-- source: t/case.test:122
SELECT 'case+union+test'
UNION 
SELECT CASE LOWER('1') WHEN LOWER('2') THEN 'BUG' ELSE 'nobug' END;
--#
-- source: t/case.test:126
SELECT CASE LOWER('1') WHEN LOWER('2') THEN 'BUG' ELSE 'nobug' END;
--#
-- source: t/case.test:128
SELECT 'case+union+test'
UNION 
SELECT CASE '1' WHEN '2' THEN 'BUG' ELSE 'nobug' END;
--#
-- source: t/case.test:136
create table t1(a float, b int default 3);
--#
-- source: t/case.test:137
insert into t1 (a) values (2), (11), (8);
--#
-- source: t/case.test:138
select min(a), min(case when 1=1 then a else NULL end),
  min(case when 1!=1 then NULL else a end) 
from t1 where b=3 group by b;
--#
-- source: t/case.test:148
CREATE TABLE t1 (EMPNUM INT);
--#
-- source: t/case.test:149
INSERT INTO t1 VALUES (0), (2);
--#
-- source: t/case.test:150
CREATE TABLE t2 (EMPNUM DECIMAL (4, 2));
--#
-- source: t/case.test:151
INSERT INTO t2 VALUES (0.0), (9.0);
--#
-- source: t/case.test:153
SELECT COALESCE(t2.EMPNUM,t1.EMPNUM) AS CEMPNUM,
               t1.EMPNUM AS EMPMUM1, t2.EMPNUM AS EMPNUM2
  FROM t1 LEFT JOIN t2 ON t1.EMPNUM=t2.EMPNUM;
--#
-- source: t/case.test:157
SELECT IFNULL(t2.EMPNUM,t1.EMPNUM) AS CEMPNUM,
               t1.EMPNUM AS EMPMUM1, t2.EMPNUM AS EMPNUM2
  FROM t1 LEFT JOIN t2 ON t1.EMPNUM=t2.EMPNUM;
--#
-- source: t/case.test:168
create table t1 (a int, b bigint unsigned);
--#
-- source: t/case.test:169
create table t2 (c int);
--#
-- source: t/case.test:170
insert into t1 (a, b) values (1,4572794622775114594), (2,18196094287899841997),
  (3,11120436154190595086);
--#
-- source: t/case.test:172
insert into t2 (c) values (1), (2), (3);
--#
-- source: t/case.test:173
select t1.a, (case t1.a when 0 then 0 else t1.b end) d from t1 
  join t2 on t1.a=t2.c order by d;
--#
-- source: t/case.test:175
select t1.a, (case t1.a when 0 then 0 else t1.b end) d from t1 
  join t2 on t1.a=t2.c where b=11120436154190595086 order by d;
--#
-- source: t/case.test:186
CREATE TABLE t1(a YEAR);
--#
-- source: t/case.test:187
SELECT 1 FROM t1 WHERE a=1 AND CASE 1 WHEN a THEN 1 ELSE 1 END;
--#
-- source: t/case.test:198
CREATE TABLE t1(c1 SET('','')CHARACTER SET ucs2) engine=innodb;
--#
-- source: t/case.test:199
INSERT INTO t1 VALUES(990101.102);
--#
-- source: t/case.test:200
SELECT COALESCE(c1)FROM t1 ORDER BY 1;
--#
-- source: t/case.test:206
CREATE TABLE source(bt INTEGER, bf INTEGER, i8u BIGINT UNSIGNED, i8s BIGINT);
--#
-- source: t/case.test:207
INSERT INTO source VALUES
(1,0,0,-9223372036854775808), (1,0,18446744073709551615,9223372036854775807);
--#
-- source: t/case.test:210
CREATE TABLE target
SELECT IF(bt,i8u,i8s) AS u, IF(bf,i8u,i8s) AS s
FROM source;
--#
-- source: t/case.test:216
SELECT IF(bt,i8u,i8s) AS u, IF(bf,i8u,i8s) AS s
FROM source;
--#
-- source: t/case.test:219
SELECT * FROM target;
--#
-- source: t/case.test:221
DROP TABLE target;
--#
-- source: t/case.test:223
CREATE TABLE target
SELECT CASE WHEN bt THEN i8u ELSE i8s END AS u,
       CASE WHEN bf THEN i8u ELSE i8s END AS s
FROM source;
--#
-- source: t/case.test:230
SELECT CASE WHEN bt THEN i8u ELSE i8s END AS u,
       CASE WHEN bf THEN i8u ELSE i8s END AS s
FROM source;
--#
-- source: t/case.test:238
CREATE TABLE target
SELECT CASE bt WHEN TRUE THEN i8u WHEN FALSE THEN i8s END AS u,
       CASE bf WHEN TRUE THEN i8u WHEN FALSE THEN i8s END AS s
FROM source;
--#
-- source: t/case.test:245
SELECT CASE bt WHEN TRUE THEN i8u WHEN FALSE THEN i8s END AS u,
       CASE bf WHEN TRUE THEN i8u WHEN FALSE THEN i8s END AS s
FROM source;
--#
-- source: t/case.test:253
CREATE TABLE target
SELECT COALESCE(i8u, i8s) AS u, COALESCE(i8s, i8u) AS s
FROM source;
--#
-- source: t/case.test:259
SELECT COALESCE(i8u, i8s) AS u, COALESCE(i8s, i8u) AS s
FROM source;
--#
-- source: t/case.test:264
DROP TABLE source, target;
--#
-- source: t/case.test:268
CREATE TABLE t (a bit(5));
--#
-- source: t/case.test:269
INSERT INTO t VALUES
 (0),(1),(2),(3),(4),(5),(6),(7),(8),(9),
 (10),(11),(12),(19),(20),(21),(29),(30),(31);
--#
-- source: t/case.test:274
SELECT HEX(a),
       IFNULL(a,a) AS b,
       IFNULL(a,a)+0 AS c,
       IFNULL(a+0,a+0) AS d,
       IFNULL(a+0,a) AS e,
       IFNULL(a,a+0) AS f
FROM t;
--#
-- source: t/case.test:285
DROP TABLE t, u;
--#
-- source: t/case.test:289
CREATE TABLE t00(a INTEGER);
--#
-- source: t/case.test:290
INSERT INTO t00 VALUES (1),(2);
--#
-- source: t/case.test:291
CREATE TABLE t01(a INTEGER);
--#
-- source: t/case.test:292
INSERT INTO t01 VALUES (1);
--#
-- source: t/case.test:293
CREATE VIEW v0 AS
SELECT t00.a, t01.a AS b, IFNULL(t01.a, 666) AS c
FROM t00 LEFT JOIN t01 USING(a);
--#
-- source: t/case.test:296
SELECT * FROM v0
WHERE c >= 0;
--#
-- source: t/case.test:302
CREATE VIEW v1 AS
SELECT t00.a, t01.a AS b, f(t01.a) AS c
FROM t00 LEFT JOIN t01 USING(a);
--#
-- source: t/case.test:305
SELECT * FROM v1
WHERE c >= 0;
--#
-- source: t/case.test:308
CREATE VIEW v2 AS
SELECT t00.a, t01.a AS b, f(IFNULL(t01.a, NULL)) AS c
FROM t00 LEFT JOIN t01 USING(a);
--#
-- source: t/case.test:311
SELECT * FROM v2
WHERE c >= 0;
--#
-- source: t/case.test:314
SELECT t00.a, t01.a AS b, f(t01.a) AS c
FROM t00 LEFT JOIN t01 USING(a)
WHERE f(t01.a) >= 0;
--#
-- source: t/case.test:319
DROP VIEW v0, v1, v2;
--#
-- source: t/case.test:320
DROP TABLE t00, t01;
--#
-- source: t/case.test:325
CREATE TABLE t (i1 INT,
                d1 DOUBLE,
                e2 DECIMAL(5,2));
--#
-- source: t/case.test:329
INSERT INTO t VALUES ( 6,    6.0,  10.0/3),
                     ( null, 9.0,  10.0/3),
                     ( 1,    null, 10.0/3),
                     ( 2,    2.0,  null  );
--#
-- source: t/case.test:334
SELECT IFNULL(e2,i1) nullif_c,
       IF(e2 IS NULL,i1,e2) if_c,
       SUM(d1) FROM t
       GROUP BY e2,i1 ORDER BY nullif_c, SUM(d1);
--#
-- source: t/case.test:345
CREATE TABLE t1 (dt2 DATETIME(2), t3 TIME(3), d DATE);
--#
-- source: t/case.test:346
INSERT INTO t1 VALUES ('2001-01-01 00:00:00.12', '00:00:00.567', '2002-01-01');
--#
-- source: t/case.test:347
SELECT CONCAT(IFNULL(t3, d)) AS col1 FROM t1;
--#
-- source: t/case.test:348
SELECT CONCAT(IFNULL(t3, d)) AS col1 FROM t1 GROUP BY col1;
--#
-- source: t/case.test:357
CREATE TABLE t1 (a VARCHAR(110));
--#
-- source: t/case.test:358
INSERT INTO t1 VALUES (REPEAT("a",100));
--#
-- source: t/case.test:359
SELECT (t1.a,t1.a) IN (('a','c'),('a','b')) END FROM t1;
--#
-- source: t/case.test:360
SELECT CASE t1.a WHEN 'a' THEN 'c' ELSE 'd' END FROM t1;
--#
-- source: t/case.test:367
CREATE TABLE t1 (col_int int, col_double double, j json);
--#
-- source: t/case.test:368
INSERT INTO t1 VALUES (382218415, -36452.389, '{"key1": 220655528}');
--#
-- source: t/case.test:370
SELECT col_int FROM t1
WHERE CASE WHEN POWER(col_double, col_int) THEN j ELSE j END;
--#
-- source: t/case.test:402
CREATE TABLE t (
  c3 DATETIME(6) NOT NULL,
  c4 DATE NOT NULL
);
--#
-- source: t/case.test:407
INSERT INTO t VALUES ('2024-08-17 22:27:27.000000','2024-11-27');
--#
-- source: t/case.test:410
SELECT
  CASE(c3->'')
  WHEN(FROM_UNIXTIME(36))
  THEN(c4)
  ELSE(c3)
  END
FROM t;
--#
-- source: t/case.test:423
CREATE TABLE t (a INT, b JSON, c VARCHAR(1));
--#
-- source: t/case.test:425
INSERT INTO t VALUES (0, '{}', NULL);
--#
-- source: t/case.test:428
SELECT b
FROM t
WHERE (CASE
       WHEN a THEN NOW(2)
       WHEN b->'w' THEN a < b
       ELSE b <= 1
       END
      ) <=> c;
--#
-- source: t/case.test:451
CREATE TABLE Services
 (Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  Name VARCHAR(150),
  DurationInMinutes INT UNSIGNED,
  BreakInMinutes INT UNSIGNED,
  Unit SMALLINT UNSIGNED,
  Volume DECIMAL(9, 3),
  HasComposition BOOL NOT NULL DEFAULT 0,
  PRIMARY KEY (Id)
);
--#
-- source: t/case.test:461
INSERT INTO Services VALUES
 (2,'Name1',0,0,NULL,NULL,0), (15,'Name2',0,0,NULL,NULL,0),
 (19,'Name3',0,0,NULL,NULL,0), (27,'Name4',0,0,NULL,NULL,0),
 (126,'Name5',0,0,NULL,NULL,1), (127,'Name6',0,0,NULL,NULL,1),
 (162,'Name7',NULL,NULL,1,100.000,0);
--#
-- source: t/case.test:467
CREATE TABLE ServicesComposition
 (ServiceId INT UNSIGNED NOT NULL,
  CompServicePosition SMALLINT UNSIGNED NOT NULL,
  CompServiceId INT UNSIGNED NOT NULL,
  CompServiceCount DECIMAL(9, 3) NOT NULL,
  PRIMARY KEY (ServiceId, CompServiceId),
  INDEX IX_ServicesComposition_CompServiceId (CompServiceId)
);
--#
-- source: t/case.test:475
INSERT INTO ServicesComposition VALUES
 (126,1,19,1.000), (126,2,27,1.000), (126,3,162,1.000), (127,1,15,1.000),
 (127,2,126,1.000);
--#
-- source: t/case.test:479
CREATE TABLE OrderServices
 (Id BINARY(16) NOT NULL,
  OrderId BINARY(16) NOT NULL,
  Position SMALLINT UNSIGNED NOT NULL,
  ServiceId INT UNSIGNED NOT NULL,
  INDEX IX_OrderServices_ServiceId (ServiceId),
  PRIMARY KEY (Id),
  INDEX IX_OrderServices_OrderId (OrderId, Position),
  DurationInMinutesNorm MEDIUMINT UNSIGNED NULL,
  BreakAfterInMinutesNorm MEDIUMINT UNSIGNED NULL,
  DurationInMinutes MEDIUMINT UNSIGNED NULL,
  Unit SMALLINT UNSIGNED,
  Volume DECIMAL(9, 3),
  UnitPriceWithVat DECIMAL(14, 4) NOT NULL
);
--#
-- source: t/case.test:494
INSERT INTO OrderServices VALUES
 (0x019E0EAFFA6A79F984E62B28024912D2,0x019E0EB00A8779C1B2BB2382A6AB05F3,1,126,
  0,    0,  40,NULL,  NULL,    5.1971),
 (0x019E0EAFFA6A7BEE9BB9998299F0ACB2,0x019E0EB00A8779C1B2BB2382A6AB05F3,0, 2,
  0,    0,   0,NULL,  NULL,   -5.0112),
 (0x019E0EAFFA6E76AB9A38509D7E797ECF,0x019E0EB00A8779C1B2BB2382A6AB05F3,3,162,
  NULL,NULL,NULL,   4,50.000,    0.9900),
 (0x019E0EAFFA6E7820AC9967347FDDC632,0x019E0EB00A8779C1B2BB2382A6AB05F3,4,162,
  NULL,NULL,NULL,   4,50.000,    5.1781),
 (0x019E0EAFFA6E78F1AADAC571E0001124,0x019E0EB00A8779C1B2BB2382A6AB05F3,2,126,
  0,   0,  35,NULL,  NULL,    9.9900);
--#
-- source: t/case.test:506
CREATE TABLE OrderServiceComposition
 (OrderServiceId BINARY(16) NOT NULL,
  OrderId BINARY(16) NOT NULL,
  Position SMALLINT UNSIGNED NOT NULL,
  INDEX IX_OrderServiceComposition_OrderId (OrderId),
  ServiceId INT UNSIGNED NOT NULL,
  INDEX IX_OrderServiceComposition_ServiceId (ServiceId),
  PRIMARY KEY (OrderServiceId, ServiceId),
  DurationInMinutesNorm MEDIUMINT UNSIGNED,
  BreakAfterInMinutesNorm MEDIUMINT UNSIGNED,
  DurationInMinutes MEDIUMINT UNSIGNED,
  UnitNorm SMALLINT UNSIGNED,
  VolumeNorm DECIMAL(9, 3),
  Unit SMALLINT UNSIGNED NULL,
  Volume DECIMAL(9, 3),
  QuantityNorm DECIMAL(9, 3) NOT NULL,
  Quantity DECIMAL(9, 3) NOT NULL,
  QuantityTotal DECIMAL(9, 3) NOT NULL
);
--#
-- source: t/case.test:525
INSERT INTO OrderServiceComposition VALUES
 (0x019E0EAFFA6A79F984E62B28024912D2,0x019E0EB00A8779C1B2BB2382A6AB05F3,0,19,5,
  0,5,NULL,NULL,NULL,NULL,0.000,2.000,0.000),
 (0x019E0EAFFA6A79F984E62B28024912D2,0x019E0EB00A8779C1B2BB2382A6AB05F3,0,162,
  NULL,NULL,NULL,5,50.000,5,50.000,0.000,1.500,0.000),
 (0x019E0EAFFA6E78F1AADAC571E0001124,0x019E0EB00A8779C1B2BB2382A6AB05F3,0,19,5,
  0,5,NULL,NULL,NULL,NULL,0.000,2.000,0.000),
 (0x019E0EAFFA6E78F1AADAC571E0001124,0x019E0EB00A8779C1B2BB2382A6AB05F3,0,27,0,
  0,0,NULL,NULL,NULL,NULL,0.000,1.000,0.000);
--#
-- source: t/case.test:535
WITH normComposition AS
 (SELECT os.Id AS OrderServiceId, sc.CompServiceId AS ServiceId,
         s.DurationInMinutes AS DurationInMinutesNorm,
         IFNULL(s.BreakInMinutes, IF(s.Unit IS NULL, 0, NULL))
           AS BreakAfterInMinutesNorm,
         s.Unit AS UnitNorm, s.Volume AS VolumeNorm,
         sc.CompServiceCount AS QuantityNorm,
         sc.CompServicePosition, s.Name AS ServiceName, s.HasComposition
  FROM OrderServices os INNER JOIN ServicesComposition sc
       ON os.ServiceId = sc.ServiceId
       INNER JOIN Services s
       ON sc.CompServiceId = s.Id
  WHERE os.OrderId = uuid_to_bin('019e0eb0-0a87-79c1-b2bb-2382a6ab05f3') AND
        os.UnitPriceWithVat >= 0 AND os.ServiceId >= 10
 ),
     savedComposition AS
 (SELECT osc.OrderServiceId, osc.ServiceId, osc.DurationInMinutes, osc.Unit,
         osc.Volume, osc.Quantity, osc.QuantityTotal, osc.Position,
         s.DurationInMinutes AS DurationInMinutesNorm,
         IFNULL(s.BreakInMinutes, IF(s.Unit IS NULL, 0, NULL))
           AS BreakAfterInMinutesNorm,
         s.Unit AS UnitNorm, s.Volume AS VolumeNorm, s.Name AS ServiceName,
         s.HasComposition
  FROM OrderServiceComposition osc INNER JOIN Services s
       ON osc.ServiceId = s.Id
  WHERE osc.OrderId = uuid_to_bin('019e0eb0-0a87-79c1-b2bb-2382a6ab05f3')
 ),
     fullJoin AS
 (SELECT s.OrderServiceId, s.ServiceId, s.DurationInMinutes, s.Unit, s.Volume,
         s.Quantity, s.QuantityTotal, s.DurationInMinutesNorm,
         s.BreakAfterInMinutesNorm, s.UnitNorm, s.VolumeNorm, n.QuantityNorm,
         s.Position, n.CompServicePosition, s.ServiceName, s.HasComposition
  FROM savedComposition s LEFT JOIN normComposition n
       ON s.OrderServiceId = n.OrderServiceId AND s.ServiceId = n.ServiceId
  UNION ALL
  SELECT n.OrderServiceId, n.ServiceId, s.DurationInMinutes, s.Unit, s.Volume,
         s.Quantity, s.QuantityTotal, n.DurationInMinutesNorm,
         n.BreakAfterInMinutesNorm, n.UnitNorm, n.VolumeNorm, n.QuantityNorm,
         s.Position, n.CompServicePosition, n.ServiceName, n.HasComposition
  FROM savedComposition s RIGHT JOIN normComposition n
       ON s.OrderServiceId = n.OrderServiceId AND s.ServiceId = n.ServiceId
  WHERE s.OrderServiceId IS NULL
 )
SELECT bin_to_uuid(t.OrderServiceId),
       ROW_NUMBER() OVER
        (PARTITION BY t.OrderServiceId
        ORDER BY IFNULL(t.CompServicePosition, 999999), t.Position) AS Position,
       
       IFNULL(t.Volume, t.VolumeNorm) AS Value_IfNull,
       COALESCE(t.Volume, t.VolumeNorm) AS Value_Coalesce,
       IF(t.Volume IS NULL, t.VolumeNorm, t.Volume) AS Value_If
FROM fullJoin t
WHERE t.OrderServiceId = uuid_to_bin('019e0eaf-fa6e-78f1-aada-c571e0001124');
--#
-- source: t/case.test:589
DROP TABLE OrderServiceComposition, OrderServices, ServicesComposition;
--#
-- source: t/case.test:590
DROP TABLE Services;
--#
-- source: t/case.test:597
CREATE TABLE t (a TIMESTAMP, b DATETIME, c DATE, d TIME);
--#
-- source: t/case.test:598
INSERT INTO t VALUES
  (CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, CURRENT_DATE, CURRENT_TIME);
--#
-- source: t/case.test:601
SELECT COUNT(*) FROM t WHERE COALESCE(a, b);
--#
-- source: t/case.test:602
SELECT COUNT(*) FROM t WHERE COALESCE(b, a);
--#
-- source: t/case.test:603
SELECT COUNT(*) FROM t WHERE COALESCE(a, c);
--#
-- source: t/case.test:604
SELECT COUNT(*) FROM t WHERE COALESCE(c, a);
--#
-- source: t/case.test:605
SELECT COUNT(*) FROM t WHERE COALESCE(a, d);
--#
-- source: t/case.test:606
SELECT COUNT(*) FROM t WHERE COALESCE(d, a);
--#
-- source: t/case.test:607
SELECT COUNT(*) FROM t WHERE COALESCE(b, c);
--#
-- source: t/case.test:608
SELECT COUNT(*) FROM t WHERE COALESCE(c, b);
--#
-- source: t/case.test:609
SELECT COUNT(*) FROM t WHERE COALESCE(b, d);
--#
-- source: t/case.test:610
SELECT COUNT(*) FROM t WHERE COALESCE(d, b);
--#
-- source: t/case.test:611
SELECT COUNT(*) FROM t WHERE COALESCE(c, d);
--#
-- source: t/case.test:612
SELECT COUNT(*) FROM t WHERE COALESCE(d, c);
--#
-- source: t/case.test:613
SELECT COUNT(*) FROM t WHERE COALESCE(a, b, c);
--#
-- source: t/case.test:614
SELECT COUNT(*) FROM t WHERE COALESCE(a, b, d);
--#
-- source: t/case.test:615
SELECT COUNT(*) FROM t WHERE COALESCE(a, c, d);
--#
-- source: t/case.test:616
SELECT COUNT(*) FROM t WHERE COALESCE(b, c, d);
--#
-- source: t/case.test:617
SELECT COUNT(*) FROM t WHERE COALESCE(a, b, c, d);
--#
-- source: t/case.test:618
SELECT COUNT(*) FROM t WHERE COALESCE(d, c, b, a);
--#
-- source: t/cast.test:8
select CAST(1-2 AS UNSIGNED);
--#
-- source: t/cast.test:9
select CAST(CAST(1-2 AS UNSIGNED) AS SIGNED INTEGER);
--#
-- source: t/cast.test:10
select CAST('10 ' as unsigned integer);
--#
-- source: t/cast.test:11
select CAST('10x' as unsigned integer);
--#
-- source: t/cast.test:12
select cast(-5 as unsigned) | 1, cast(-5 as unsigned) & -1;
--#
-- source: t/cast.test:13
select cast(-5 as unsigned) -1, cast(-5 as unsigned) + 1;
--#
-- source: t/cast.test:14
select ~5, cast(~5 as signed);
--#
-- source: t/cast.test:15
explain select ~5, cast(~5 as signed);
--#
-- source: t/cast.test:16
select cast(5 as unsigned) -6.0;
--#
-- source: t/cast.test:17
select cast(NULL as signed), cast(1/0 as signed);
--#
-- source: t/cast.test:24
select cast(NULL as unsigned), cast(1/0 as unsigned);
--#
-- source: t/cast.test:26
select cast("2001-1-1" as DATE), cast("2001-1-1" as DATETIME);
--#
-- source: t/cast.test:27
select cast("1:2:3" as TIME);
--#
-- source: t/cast.test:28
select CONVERT("2004-01-22 21:45:33",DATE);
--#
-- source: t/cast.test:29
select 10+'10';
--#
-- source: t/cast.test:30
select 10.0+'10';
--#
-- source: t/cast.test:31
select 10E+0+'10';
--#
-- source: t/cast.test:40
select CAST(0xb3 as signed);
--#
-- source: t/cast.test:41
select CAST(0x8fffffffffffffff as signed);
--#
-- source: t/cast.test:42
select CAST(0xffffffffffffffff as unsigned);
--#
-- source: t/cast.test:43
select CAST(0xfffffffffffffffe as signed);
--#
-- source: t/cast.test:44
select cast('-10a' as signed integer);
--#
-- source: t/cast.test:45
select cast('a10' as unsigned integer);
--#
-- source: t/cast.test:46
select 10+'a';
--#
-- source: t/cast.test:47
select 10.0+cast('a' as decimal);
--#
-- source: t/cast.test:48
select 10E+0+'a';
--#
-- source: t/cast.test:51
select cast('18446744073709551616' as unsigned);
--#
-- source: t/cast.test:52
select cast('18446744073709551616' as signed);
--#
-- source: t/cast.test:53
select cast('9223372036854775809' as signed);
--#
-- source: t/cast.test:54
select cast('-1' as unsigned);
--#
-- source: t/cast.test:55
select cast('abc' as signed);
--#
-- source: t/cast.test:56
select cast('1a' as signed);
--#
-- source: t/cast.test:57
select cast('' as signed);
--#
-- source: t/cast.test:62
select hex(cast(_latin1'test' as char character set latin2));
--#
-- source: t/cast.test:88
select c1,c2,c3,c4,hex(c5) from t1;
--#
-- source: t/cast.test:151
create table t1 (a binary(4), b char(4) character set koi8r);
--#
-- source: t/cast.test:153
select hex(a),hex(b),hex(cast(a as char character set cp1251)),hex(cast(b as binary)) from t1;
--#
-- source: t/cast.test:160
select cast("2001-1-1" as date) = "2001-01-01";
--#
-- source: t/cast.test:161
select cast("2001-1-1" as datetime) = "2001-01-01 00:00:00";
--#
-- source: t/cast.test:162
select cast("1:2:3" as TIME) = "1:02:03";
--#
-- source: t/cast.test:163
select cast(NULL as DATE);
--#
-- source: t/cast.test:164
select cast(NULL as BINARY);
--#
-- source: t/cast.test:169
CREATE TABLE t1 (a enum ('aac','aab','aaa') not null);
--#
-- source: t/cast.test:170
INSERT INTO t1 VALUES ('aaa'),('aab'),('aac');
--#
-- source: t/cast.test:184
select date_add(cast('2004-12-30 12:00:00' as date), interval 0 hour);
--#
-- source: t/cast.test:185
select timediff(cast('2004-12-30 12:00:00' as time), '12:00:00');
--#
-- source: t/cast.test:187
select timediff(cast('1 12:00:00' as time), '12:00:00');
--#
-- source: t/cast.test:193
select cast(18446744073709551615 as unsigned);
--#
-- source: t/cast.test:194
select cast(18446744073709551615 as signed);
--#
-- source: t/cast.test:195
select cast('18446744073709551615' as unsigned);
--#
-- source: t/cast.test:196
select cast('18446744073709551615' as signed);
--#
-- source: t/cast.test:197
select cast('9223372036854775807' as signed);
--#
-- source: t/cast.test:199
select cast(concat('184467440','73709551615') as unsigned);
--#
-- source: t/cast.test:200
select cast(concat('184467440','73709551615') as signed);
--#
-- source: t/cast.test:202
select cast(repeat('1',20) as unsigned);
--#
-- source: t/cast.test:203
select cast(repeat('1',20) as signed);
--#
-- source: t/cast.test:208
select cast(1.0e+300 as signed int);
--#
-- source: t/cast.test:213
CREATE TABLE t1 (f1 double);
--#
-- source: t/cast.test:214
INSERT INTO t1 SET f1 = -1.0e+30 ;
--#
-- source: t/cast.test:215
INSERT INTO t1 SET f1 = +1.0e+30 ;
--#
-- source: t/cast.test:216
SELECT f1 AS double_val, CAST(f1 AS SIGNED INT) AS cast_val FROM t1;
--#
-- source: t/cast.test:223
select isnull(date(NULL)), isnull(cast(NULL as DATE));
--#
-- source: t/cast.test:228
SELECT CAST(cast('01-01-01' as date) AS UNSIGNED);
--#
-- source: t/cast.test:229
SELECT CAST(cast('01-01-01' as date) AS SIGNED);
--#
-- source: t/cast.test:235
select cast('1.2' as decimal(3,2));
--#
-- source: t/cast.test:236
select 1e18 * cast('1.2' as decimal(3,2));
--#
-- source: t/cast.test:237
select cast(cast('1.2' as decimal(3,2)) as signed);
--#
-- source: t/cast.test:239
select cast(@v1 as decimal(22, 2));
--#
-- source: t/cast.test:240
select cast(-1e18 as decimal(22,2));
--#
-- source: t/cast.test:242
create table t1(s1 time);
--#
-- source: t/cast.test:243
insert into t1 values ('11:11:11');
--#
-- source: t/cast.test:244
select cast(s1 as decimal(7,2)) from t1;
--#
-- source: t/cast.test:251
CREATE TABLE t1 (v varchar(10), tt tinytext, t text,
                 mt mediumtext, lt longtext);
--#
-- source: t/cast.test:253
INSERT INTO t1 VALUES ('1.01', '2.02', '3.03', '4.04', '5.05');
--#
-- source: t/cast.test:255
SELECT CAST(v AS DECIMAL), CAST(tt AS DECIMAL), CAST(t AS DECIMAL),
       CAST(mt AS DECIMAL), CAST(lt AS DECIMAL) from t1;
--#
-- source: t/cast.test:263
select cast(NULL as decimal(6)) as t1;
--#
-- source: t/cast.test:270
select hex(cast('a' as char(2) binary));
--#
-- source: t/cast.test:271
select hex(cast('a' as binary(2)));
--#
-- source: t/cast.test:278
CREATE TABLE t1 (d1 datetime);
--#
-- source: t/cast.test:279
INSERT INTO t1(d1) VALUES ('2007-07-19 08:30:00'), (NULL),
  ('2007-07-19 08:34:00'), (NULL), ('2007-07-19 08:36:00');
--#
-- source: t/cast.test:281
SELECT cast(date(d1) as signed) FROM t1;
--#
-- source: t/cast.test:290
CREATE TABLE t1 (f1 DATE);
--#
-- source: t/cast.test:291
INSERT INTO t1 VALUES ('2007-07-19'), (NULL);
--#
-- source: t/cast.test:292
SELECT HOUR(f1),
       MINUTE(f1),
       SECOND(f1) FROM t1;
--#
-- source: t/cast.test:295
SELECT HOUR(CAST('2007-07-19' AS DATE)),
       MINUTE(CAST('2007-07-19' AS DATE)),
       SECOND(CAST('2007-07-19' AS DATE));
--#
-- source: t/cast.test:298
SELECT HOUR(CAST(NULL AS DATE)),
       MINUTE(CAST(NULL AS DATE)),
       SECOND(CAST(NULL AS DATE));
--#
-- source: t/cast.test:301
SELECT HOUR(NULL),
       MINUTE(NULL),
       SECOND(NULL);
--#
-- source: t/cast.test:312
CREATE TABLE t1(a tinyint);
--#
-- source: t/cast.test:313
INSERT INTO t1 VALUES (127);
--#
-- source: t/cast.test:328
SELECT CONVERT('a', BINARY(2049));
--#
-- source: t/cast.test:329
SELECT CONVERT('a', CHAR(2049));
--#
-- source: t/cast.test:339
CREATE TABLE t1 (a VARCHAR(50));
--#
-- source: t/cast.test:341
SELECT a FROM t1 
WHERE CAST(a as BINARY)=x'62736D697468' 
  AND CAST(a AS BINARY)=x'65736D697468';
--#
-- source: t/cast.test:352
SELECT CAST( 'a' AS BINARY(429496729));
--#
-- source: t/cast.test:353
SELECT CAST( 'a' AS BINARY(4294967294));
--#
-- source: t/cast.test:354
SELECT CAST( 'a' AS BINARY(4294967295));
--#
-- source: t/cast.test:356
SELECT CAST( 'a' AS BINARY(4294967296));
--#
-- source: t/cast.test:358
SELECT CAST( 'a' AS BINARY(4294967296784564));
--#
-- source: t/cast.test:365
CREATE TABLE t1 AS SELECT CONCAT(CAST(REPEAT('9', 1000) AS SIGNED)),
                          CONCAT(CAST(REPEAT('9', 1000) AS UNSIGNED));
--#
-- source: t/cast.test:380
CREATE TABLE t (c1 ENUM('a','b','c'));
--#
-- source: t/cast.test:381
INSERT INTO t VALUES ('a'), ('b'), ('c');
--#
-- source: t/cast.test:382
SELECT CAST(c1 AS UNSIGNED) AS c5 FROM t;
--#
-- source: t/cast.test:383
SELECT CAST(c1 AS UNSIGNED) AS c5 FROM (SELECT c1 FROM t) t;
--#
-- source: t/cast.test:389
SELECT CAST(1/3 AS FLOAT) as float_col,
       CAST(1/3 AS DOUBLE) as double_col,
       CAST(1/3 AS DOUBLE PRECISION) as double_prec_col,
       CAST(1/3 AS REAL) as real_col;
--#
-- source: t/cast.test:394
SELECT CAST(1/3 AS FLOAT(10)), CAST(1/3 AS FLOAT(53));
--#
-- source: t/cast.test:398
SELECT CAST(1/3 AS FLOAT(54));
--#
-- source: t/cast.test:411
SELECT ADDDATE(CAST("20010101235959.9" AS DOUBLE), INTERVAL 1 DAY);
--#
-- source: t/cast.test:423
CREATE TABLE t1 as SELECT CAST(1/3 AS FLOAT) as float_col,
                          CAST(1/3 AS DOUBLE) as double_col,
                          CAST(CAST(999.00009 AS DECIMAL(7,4)) AS DOUBLE) as d2;
--#
-- source: t/cast.test:431
SELECT PERIOD_ADD(200905, CAST(3.14e19 AS DOUBLE));
--#
-- source: t/cast.test:432
SELECT -1.0 *  CAST(3.14e19 AS DOUBLE);
--#
-- source: t/cast.test:434
SELECT CAST("3.14e100" AS FLOAT);
--#
-- source: t/cast.test:436
SELECT CAST(-1e308 as FLOAT);
--#
-- source: t/cast.test:437
SELECT CONCAT("value=", CAST("3.4e5" AS FLOAT));
--#
-- source: t/cast.test:439
CREATE VIEW v1 AS SELECT CAST(1/3 AS REAL), CAST(1/3 AS FLOAT(2)), CAST(1/3 AS FLOAT(50));
--#
-- source: t/cast.test:444
SELECT CAST(NULL AS REAL), CAST(NULL AS FLOAT), CAST(NULL AS DOUBLE);
--#
-- source: t/cast.test:447
CREATE TABLE t AS SELECT CAST(34 AS REAL);
--#
-- source: t/cast.test:455
SELECT MAKETIME(1, 2, CAST("1.6" AS FLOAT));
--#
-- source: t/cast.test:462
CREATE TABLE dt_t (dt DATETIME, d DATE, t TIME);
--#
-- source: t/cast.test:463
CREATE TABLE n_t (i INT, d DECIMAL, f FLOAT, dc DECIMAL);
--#
-- source: t/cast.test:468
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.dt = n_t.i;
--#
-- source: t/cast.test:469
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.dt = n_t.d;
--#
-- source: t/cast.test:470
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.dt = n_t.f;
--#
-- source: t/cast.test:475
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.d = n_t.i;
--#
-- source: t/cast.test:476
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.d = n_t.d;
--#
-- source: t/cast.test:477
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.d = n_t.f;
--#
-- source: t/cast.test:478
EXPLAIN SELECT * from dt_t JOIN n_t on dt_t.d = n_t.dc;
--#
-- source: t/cast.test:483
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.t = n_t.i;
--#
-- source: t/cast.test:484
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.t = n_t.d;
--#
-- source: t/cast.test:485
EXPLAIN SELECT * from dt_t JOIN n_t ON dt_t.t = n_t.f;
--#
-- source: t/cast.test:490
EXPLAIN SELECT * from dt_t dt1 JOIN dt_t dt2 ON dt1.dt = dt2.d;
--#
-- source: t/cast.test:495
EXPLAIN SELECT * from dt_t dt1 JOIN dt_t dt2 ON dt1.dt = dt2.t;
--#
-- source: t/cast.test:500
EXPLAIN SELECT * from dt_t dt1 JOIN dt_t dt2 ON dt1.d = dt2.t;
--#
-- source: t/cast.test:503
EXPLAIN SELECT * FROM dt_t dt1 JOIN dt_t dt2 ON dt1.d = dt2.d;
--#
-- source: t/cast.test:506
EXPLAIN SELECT dt_t.dt = n_t.i from dt_t, n_t;
--#
-- source: t/cast.test:508
EXPLAIN SELECT MAX(dt_t.d) AS max_d, MAX(n_t.i) AS max_i
FROM dt_t, n_t HAVING max_d = max_i;
--#
-- source: t/cast.test:511
EXPLAIN SELECT dt=d from dt_t ORDER BY dt = d;
--#
-- source: t/cast.test:512
EXPLAIN SELECT * from dt_t ORDER BY dt = d;
--#
-- source: t/cast.test:514
EXPLAIN SELECT d=t, LEAD(d,1) OVER w FROM dt_t WINDOW w AS (ORDER BY d=t);
--#
-- source: t/cast.test:515
EXPLAIN SELECT LEAD(d,1) OVER w FROM dt_t WINDOW w AS (ORDER BY d=t);
--#
-- source: t/cast.test:517
DROP TABLE dt_t, n_t;
--#
-- source: t/cast.test:520
CREATE TABLE t1 (spID int, userID int, date date);
--#
-- source: t/cast.test:522
INSERT INTO t1 VALUES (1,1,'1998-01-01');
--#
-- source: t/cast.test:523
INSERT INTO t1 VALUES (2,2,'2001-02-03');
--#
-- source: t/cast.test:524
INSERT INTO t1 VALUES (3,1,'1988-12-20');
--#
-- source: t/cast.test:525
INSERT INTO t1 VALUES (4,2,'1972-12-12');
--#
-- source: t/cast.test:527
EXPLAIN SELECT MIN(t1.userID) = MIN(date) FROM t1  GROUP BY userid;
--#
-- source: t/cast.test:528
EXPLAIN SELECT FIRST_VALUE(date) OVER (ORDER BY spID = date) FROM t1;
--#
-- source: t/cast.test:529
EXPLAIN SELECT date, spid = FIRST_VALUE(date) OVER (ORDER BY date ) FROM t1;
--#
-- source: t/cast.test:535
EXPLAIN SELECT * FROM t1 WHERE date = NULL;
--#
-- source: t/cast.test:536
EXPLAIN SELECT * FROM t1 WHERE date = CAST('20:21:22' AS TIME);
--#
-- source: t/cast.test:543
CREATE TABLE t(c CHAR(64), v VARCHAR(256), txt TEXT, b BINARY(64), vb VARBINARY(32),
               e ENUM ("v1", "v2"), set1 SET('101', '102'), bl  BLOB, i INT,
               si SMALLINT, ti TINYINT, mi MEDIUMINT, bi BIGINT, bt BIT,
               d DECIMAL, f FLOAT, dbl DOUBLE, dt DATETIME, dd  DATE, t TIME,
               y YEAR);
--#
-- source: t/cast.test:549
INSERT INTO t
VALUES ("char", "vchar","text", "binary", "varbinary", "v1", '101,102', "blob", 
        2001, 2, 3, 4, 200000002, 0x01, 2001.0, 2001.0, 2001.2,
        "2001-01-02 22:00", "2001-01-02", "20:01", 2010);
--#
-- source: t/cast.test:555
EXPLAIN SELECT v = i FROM t;
--#
-- source: t/cast.test:557
EXPLAIN SELECT v = si FROM t;
--#
-- source: t/cast.test:559
EXPLAIN SELECT v = ti FROM t;
--#
-- source: t/cast.test:561
EXPLAIN SELECT v = mi FROM t;
--#
-- source: t/cast.test:563
EXPLAIN SELECT v = bi FROM t;
--#
-- source: t/cast.test:565
EXPLAIN SELECT v = bt FROM t;
--#
-- source: t/cast.test:567
EXPLAIN SELECT v = y FROM t;
--#
-- source: t/cast.test:569
EXPLAIN SELECT v = d FROM t;
--#
-- source: t/cast.test:571
EXPLAIN SELECT v = f FROM t;
--#
-- source: t/cast.test:573
EXPLAIN SELECT v = dbl FROM t;
--#
-- source: t/cast.test:575
EXPLAIN SELECT v = dt FROM t;
--#
-- source: t/cast.test:577
EXPLAIN SELECT v = dd FROM t;
--#
-- source: t/cast.test:579
EXPLAIN SELECT v = t FROM t;
--#
-- source: t/cast.test:581
EXPLAIN SELECT v = (v = y) FROM t;
--#
-- source: t/cast.test:583
EXPLAIN SELECT v = 1 * i FROM t;
--#
-- source: t/cast.test:585
EXPLAIN SELECT v <=> i FROM t;
--#
-- source: t/cast.test:586
EXPLAIN SELECT v <> i FROM t;
--#
-- source: t/cast.test:587
EXPLAIN SELECT v > i FROM t;
--#
-- source: t/cast.test:588
EXPLAIN SELECT v >= i FROM t;
--#
-- source: t/cast.test:589
EXPLAIN SELECT v <= i FROM t;
--#
-- source: t/cast.test:590
EXPLAIN SELECT v < i FROM t;
--#
-- source: t/cast.test:592
EXPLAIN SELECT c = i FROM t;
--#
-- source: t/cast.test:593
EXPLAIN SELECT c = si FROM t;
--#
-- source: t/cast.test:594
EXPLAIN SELECT c = ti FROM t;
--#
-- source: t/cast.test:595
EXPLAIN SELECT c = mi FROM t;
--#
-- source: t/cast.test:596
EXPLAIN SELECT c = bi FROM t;
--#
-- source: t/cast.test:597
EXPLAIN SELECT c = bt FROM t;
--#
-- source: t/cast.test:598
EXPLAIN SELECT c = y FROM t;
--#
-- source: t/cast.test:599
EXPLAIN SELECT c = d FROM t;
--#
-- source: t/cast.test:600
EXPLAIN SELECT c = f FROM t;
--#
-- source: t/cast.test:601
EXPLAIN SELECT c = dbl FROM t;
--#
-- source: t/cast.test:602
EXPLAIN SELECT c = dt FROM t;
--#
-- source: t/cast.test:603
EXPLAIN SELECT c = dd FROM t;
--#
-- source: t/cast.test:604
EXPLAIN SELECT c = t FROM t;
--#
-- source: t/cast.test:606
EXPLAIN SELECT txt = i FROM t;
--#
-- source: t/cast.test:607
EXPLAIN SELECT txt = si FROM t;
--#
-- source: t/cast.test:608
EXPLAIN SELECT txt = ti FROM t;
--#
-- source: t/cast.test:609
EXPLAIN SELECT txt = mi FROM t;
--#
-- source: t/cast.test:610
EXPLAIN SELECT txt = bi FROM t;
--#
-- source: t/cast.test:611
EXPLAIN SELECT txt = bt FROM t;
--#
-- source: t/cast.test:612
EXPLAIN SELECT txt = y FROM t;
--#
-- source: t/cast.test:613
EXPLAIN SELECT txt = d FROM t;
--#
-- source: t/cast.test:614
EXPLAIN SELECT txt = f FROM t;
--#
-- source: t/cast.test:615
EXPLAIN SELECT txt = dbl FROM t;
--#
-- source: t/cast.test:616
EXPLAIN SELECT txt = dt FROM t;
--#
-- source: t/cast.test:617
EXPLAIN SELECT txt = dd FROM t;
--#
-- source: t/cast.test:618
EXPLAIN SELECT txt = t FROM t;
--#
-- source: t/cast.test:620
EXPLAIN SELECT b = i FROM t;
--#
-- source: t/cast.test:621
EXPLAIN SELECT b = si FROM t;
--#
-- source: t/cast.test:622
EXPLAIN SELECT b = ti FROM t;
--#
-- source: t/cast.test:623
EXPLAIN SELECT b = mi FROM t;
--#
-- source: t/cast.test:624
EXPLAIN SELECT b = bi FROM t;
--#
-- source: t/cast.test:625
EXPLAIN SELECT b = bt FROM t;
--#
-- source: t/cast.test:626
EXPLAIN SELECT b = y FROM t;
--#
-- source: t/cast.test:627
EXPLAIN SELECT b = d FROM t;
--#
-- source: t/cast.test:628
EXPLAIN SELECT b = f FROM t;
--#
-- source: t/cast.test:629
EXPLAIN SELECT b = dbl FROM t;
--#
-- source: t/cast.test:630
EXPLAIN SELECT b = dt FROM t;
--#
-- source: t/cast.test:631
EXPLAIN SELECT b = dd FROM t;
--#
-- source: t/cast.test:632
EXPLAIN SELECT b = t FROM t;
--#
-- source: t/cast.test:634
EXPLAIN SELECT vb = i FROM t;
--#
-- source: t/cast.test:635
EXPLAIN SELECT vb = si FROM t;
--#
-- source: t/cast.test:636
EXPLAIN SELECT vb = ti FROM t;
--#
-- source: t/cast.test:637
EXPLAIN SELECT vb = mi FROM t;
--#
-- source: t/cast.test:638
EXPLAIN SELECT vb = bi FROM t;
--#
-- source: t/cast.test:639
EXPLAIN SELECT vb = bt FROM t;
--#
-- source: t/cast.test:640
EXPLAIN SELECT vb = y FROM t;
--#
-- source: t/cast.test:641
EXPLAIN SELECT vb = d FROM t;
--#
-- source: t/cast.test:642
EXPLAIN SELECT vb = f FROM t;
--#
-- source: t/cast.test:643
EXPLAIN SELECT vb = dbl FROM t;
--#
-- source: t/cast.test:644
EXPLAIN SELECT vb = dt FROM t;
--#
-- source: t/cast.test:645
EXPLAIN SELECT vb = dd FROM t;
--#
-- source: t/cast.test:646
EXPLAIN SELECT vb = t FROM t;
--#
-- source: t/cast.test:648
EXPLAIN SELECT e = i FROM t;
--#
-- source: t/cast.test:649
EXPLAIN SELECT e = si FROM t;
--#
-- source: t/cast.test:650
EXPLAIN SELECT e = ti FROM t;
--#
-- source: t/cast.test:651
EXPLAIN SELECT e = mi FROM t;
--#
-- source: t/cast.test:652
EXPLAIN SELECT e = bi FROM t;
--#
-- source: t/cast.test:653
EXPLAIN SELECT e = bt FROM t;
--#
-- source: t/cast.test:654
EXPLAIN SELECT e = y FROM t;
--#
-- source: t/cast.test:655
EXPLAIN SELECT e = d FROM t;
--#
-- source: t/cast.test:656
EXPLAIN SELECT e = f FROM t;
--#
-- source: t/cast.test:657
EXPLAIN SELECT e = dbl FROM t;
--#
-- source: t/cast.test:658
EXPLAIN SELECT e = dt FROM t;
--#
-- source: t/cast.test:659
EXPLAIN SELECT e = dd FROM t;
--#
-- source: t/cast.test:660
EXPLAIN SELECT e = t FROM t;
--#
-- source: t/cast.test:662
EXPLAIN SELECT set1 = i FROM t;
--#
-- source: t/cast.test:663
EXPLAIN SELECT set1 = si FROM t;
--#
-- source: t/cast.test:664
EXPLAIN SELECT set1 = ti FROM t;
--#
-- source: t/cast.test:665
EXPLAIN SELECT set1 = mi FROM t;
--#
-- source: t/cast.test:666
EXPLAIN SELECT set1 = bi FROM t;
--#
-- source: t/cast.test:667
EXPLAIN SELECT set1 = bt FROM t;
--#
-- source: t/cast.test:668
EXPLAIN SELECT set1 = y FROM t;
--#
-- source: t/cast.test:669
EXPLAIN SELECT set1 = d FROM t;
--#
-- source: t/cast.test:670
EXPLAIN SELECT set1 = f FROM t;
--#
-- source: t/cast.test:671
EXPLAIN SELECT set1 = dbl FROM t;
--#
-- source: t/cast.test:672
EXPLAIN SELECT set1 = dt FROM t;
--#
-- source: t/cast.test:673
EXPLAIN SELECT set1 = dd FROM t;
--#
-- source: t/cast.test:674
EXPLAIN SELECT set1 = t FROM t;
--#
-- source: t/cast.test:676
EXPLAIN SELECT bl = i FROM t;
--#
-- source: t/cast.test:677
EXPLAIN SELECT bl = si FROM t;
--#
-- source: t/cast.test:678
EXPLAIN SELECT bl = ti FROM t;
--#
-- source: t/cast.test:679
EXPLAIN SELECT bl = mi FROM t;
--#
-- source: t/cast.test:680
EXPLAIN SELECT bl = bi FROM t;
--#
-- source: t/cast.test:681
EXPLAIN SELECT bl = bt FROM t;
--#
-- source: t/cast.test:682
EXPLAIN SELECT bl = y FROM t;
--#
-- source: t/cast.test:683
EXPLAIN SELECT bl = d FROM t;
--#
-- source: t/cast.test:684
EXPLAIN SELECT bl = f FROM t;
--#
-- source: t/cast.test:685
EXPLAIN SELECT bl = dbl FROM t;
--#
-- source: t/cast.test:686
EXPLAIN SELECT bl = dt FROM t;
--#
-- source: t/cast.test:687
EXPLAIN SELECT bl = dd FROM t;
--#
-- source: t/cast.test:688
EXPLAIN SELECT bl = t FROM t;
--#
-- source: t/cast.test:691
EXPLAIN SELECT y = i FROM t;
--#
-- source: t/cast.test:692
EXPLAIN SELECT y = si FROM t;
--#
-- source: t/cast.test:693
EXPLAIN SELECT y = ti FROM t;
--#
-- source: t/cast.test:694
EXPLAIN SELECT y = mi FROM t;
--#
-- source: t/cast.test:695
EXPLAIN SELECT y = bi FROM t;
--#
-- source: t/cast.test:696
EXPLAIN SELECT y = bt FROM t;
--#
-- source: t/cast.test:697
EXPLAIN SELECT y = y FROM t;
--#
-- source: t/cast.test:698
EXPLAIN SELECT y = d FROM t;
--#
-- source: t/cast.test:699
EXPLAIN SELECT y = f FROM t;
--#
-- source: t/cast.test:700
EXPLAIN SELECT y = dbl FROM t;
--#
-- source: t/cast.test:701
EXPLAIN SELECT y = dt FROM t;
--#
-- source: t/cast.test:702
EXPLAIN SELECT y = dd FROM t;
--#
-- source: t/cast.test:703
EXPLAIN SELECT y = t FROM t;
--#
-- source: t/cast.test:711
CREATE TABLE t1(a YEAR, b VARCHAR(10));
--#
-- source: t/cast.test:712
INSERT INTO t1 VALUES ('1997','random_str');
--#
-- source: t/cast.test:713
SELECT STRCMP(a, b) FROM t1;
--#
-- source: t/cast.test:719
CREATE TABLE t (col_datetime datetime, col_date date, col_time time, col_char char);
--#
-- source: t/cast.test:720
insert into t values ('2013-03-15 18:35:20', '2013-03-15', '18:35:20','L'),
                     ('2003-01-10 00:00:23', '2003-01-10', '00:00:23', NULL);
--#
-- source: t/cast.test:723
SELECT CAST(col_char AS DATETIME) FROM t;
--#
-- source: t/cast.test:725
SELECT col_char   <> col_datetime FROM t;
--#
-- source: t/cast.test:728
SELECT CAST(col_char AS DATE) FROM t;
--#
-- source: t/cast.test:730
SELECT col_char <> col_date FROM t;
--#
-- source: t/cast.test:732
SELECT CAST(col_char as TIME) FROM t;
--#
-- source: t/cast.test:733
SELECT col_char <> col_time FROM t;
--#
-- source: t/cast.test:740
CREATE TABLE `BB` (`col_char_key` char(1));
--#
-- source: t/cast.test:741
CREATE TABLE `CC` ( `pk` int, `col_datetime_key` datetime,
KEY `idx_CC_col_datetime_key` (`col_datetime_key`));
--#
-- source: t/cast.test:743
INSERT INTO `BB` VALUES ('X');
--#
-- source: t/cast.test:744
INSERT INTO `CC` VALUES (1,'2027-03-17 00:10:00'), (2,'2004-11-14 12:46:43');
--#
-- source: t/cast.test:746
SELECT COUNT(table1.pk) FROM CC table1 JOIN BB table3 JOIN CC table2
WHERE (table3.col_char_key < table2.col_datetime_key);
--#
-- source: t/cast.test:748
DROP TABLE `BB`;
--#
-- source: t/cast.test:749
DROP TABLE `CC`;
--#
-- source: t/cast.test:756
SELECT CAST(CAST(-1 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:757
SELECT CAST(CAST(-99 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:758
SELECT CAST(CAST(0 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:759
SELECT CAST(CAST(69 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:760
SELECT CAST(CAST(70 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:761
SELECT CAST(CAST(99 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:762
SELECT CAST(CAST(100 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:763
SELECT CAST(CAST(2010 AS SIGNED) AS YEAR);
--#
-- source: t/cast.test:766
SELECT CAST(-1.1 AS YEAR);
--#
-- source: t/cast.test:767
SELECT CAST(1.1 AS YEAR);
--#
-- source: t/cast.test:768
SELECT CAST(0.0 AS YEAR);
--#
-- source: t/cast.test:769
SELECT CAST(69.1 AS YEAR);
--#
-- source: t/cast.test:770
SELECT CAST(70.1 AS YEAR);
--#
-- source: t/cast.test:771
SELECT CAST(100.1 AS YEAR);
--#
-- source: t/cast.test:772
SELECT CAST(2010.9 AS YEAR);
--#
-- source: t/cast.test:775
SELECT CAST(CAST(-1.1 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:776
SELECT CAST(CAST(1.1 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:777
SELECT CAST(CAST(0.0 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:778
SELECT CAST(CAST(69.1 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:779
SELECT CAST(CAST(70.1 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:780
SELECT CAST(CAST(100.1 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:781
SELECT CAST(CAST(2010.9 AS DECIMAL) AS YEAR);
--#
-- source: t/cast.test:784
SELECT CAST("-1" AS YEAR);
--#
-- source: t/cast.test:785
SELECT CAST("-99" AS YEAR);
--#
-- source: t/cast.test:786
SELECT CAST("0" AS YEAR);
--#
-- source: t/cast.test:787
SELECT CAST("69" AS YEAR);
--#
-- source: t/cast.test:788
SELECT CAST("70" AS YEAR);
--#
-- source: t/cast.test:789
SELECT CAST("99" AS YEAR);
--#
-- source: t/cast.test:790
SELECT CAST("100" AS YEAR);
--#
-- source: t/cast.test:791
SELECT CAST("2010" AS YEAR);
--#
-- source: t/cast.test:792
SELECT CAST("extra" AS YEAR);
--#
-- source: t/cast.test:793
SELECT CAST("22extra" AS YEAR);
--#
-- source: t/cast.test:794
SELECT CAST("2020extra" AS YEAR);
--#
-- source: t/cast.test:809
SELECT CAST(ST_PointFromText('POINT(10 10)') AS YEAR);
--#
-- source: t/cast.test:812
CREATE TABLE t AS SELECT CAST("2010" AS YEAR);
--#
-- source: t/cast.test:817
SELECT CAST(JSON_EXTRACT('{"key_year":1934}', '$.key_year') AS YEAR);
--#
-- source: t/cast.test:818
SELECT CAST(CAST('{"_id":"192312412512"}' AS JSON) AS YEAR);
--#
-- source: t/cast.test:820
CREATE TABLE t1 (i INT, j JSON) CHARSET utf8mb4;
--#
-- source: t/cast.test:821
INSERT INTO t1 VALUES (0, NULL);
--#
-- source: t/cast.test:822
INSERT INTO t1 VALUES (1, '"1901"');
--#
-- source: t/cast.test:823
INSERT INTO t1 VALUES (2, 'true');
--#
-- source: t/cast.test:824
INSERT INTO t1 VALUES (3, 'false');
--#
-- source: t/cast.test:825
INSERT INTO t1 VALUES (4, 'null');
--#
-- source: t/cast.test:826
INSERT INTO t1 VALUES (5, '-1');
--#
-- source: t/cast.test:827
INSERT INTO t1 VALUES (6, CAST(CAST(1 AS UNSIGNED) AS JSON));
--#
-- source: t/cast.test:828
INSERT INTO t1 VALUES (7, '1901');
--#
-- source: t/cast.test:829
INSERT INTO t1 VALUES (8, '-1901');
--#
-- source: t/cast.test:830
INSERT INTO t1 VALUES (9, '2147483647');
--#
-- source: t/cast.test:831
INSERT INTO t1 VALUES (10, '2147483648');
--#
-- source: t/cast.test:832
INSERT INTO t1 VALUES (11, '-2147483648');
--#
-- source: t/cast.test:833
INSERT INTO t1 VALUES (12, '-2147483649');
--#
-- source: t/cast.test:834
INSERT INTO t1 VALUES (13, '3.14');
--#
-- source: t/cast.test:835
INSERT INTO t1 VALUES (14, '{}');
--#
-- source: t/cast.test:836
INSERT INTO t1 VALUES (15, '[]');
--#
-- source: t/cast.test:837
INSERT INTO t1 VALUES (16, CAST(CAST('2015-01-15 23:24:25' AS DATETIME) AS JSON));
--#
-- source: t/cast.test:838
INSERT INTO t1 VALUES (17, CAST(CAST('23:24:25' AS TIME) AS JSON));
--#
-- source: t/cast.test:839
INSERT INTO t1 VALUES (18, CAST(CAST('2015-01-15' AS DATE) AS JSON));
--#
-- source: t/cast.test:841
INSERT INTO t1 VALUES (20, CAST(ST_GeomFromText('POINT(1 1)') AS JSON));
--#
-- source: t/cast.test:843
INSERT INTO t1 VALUES (22, CAST(x'07C4' AS JSON));
--#
-- source: t/cast.test:844
INSERT INTO t1 VALUES (23, CAST(x'07C407C4' AS JSON));
--#
-- source: t/cast.test:845
SELECT i, CAST(j AS YEAR), CAST(j AS SIGNED) FROM t1 ORDER BY i;
--#
-- source: t/cast.test:849
CREATE TABLE t(numbers ENUM('0','1','2020'), colors ENUM('red', 'green', 'blue'));
--#
-- source: t/cast.test:850
INSERT INTO t values('2020', 'blue');
--#
-- source: t/cast.test:851
SELECT CAST(numbers AS YEAR), CAST(colors AS YEAR) FROM t;
--#
-- source: t/cast.test:855
CREATE TABLE t(y YEAR);
--#
-- source: t/cast.test:857
INSERT INTO t values(CAST("2020extra" AS YEAR));
--#
-- source: t/cast.test:859
INSERT INTO t values(CAST(20201 AS YEAR));
--#
-- source: t/cast.test:869
SELECT CAST(1988 AS YEAR), REPEAT(CAST(1988 AS YEAR), 3) AS c2;
--#
-- source: t/cast.test:872
SELECT CONCAT('x', CAST(1988 AS YEAR));
--#
-- source: t/cast.test:875
SELECT CAST(1988 AS YEAR) + 1.5e0;
--#
-- source: t/cast.test:878
SELECT CAST(CAST(1988 AS YEAR) AS DECIMAL);
--#
-- source: t/cast.test:881
SELECT DATE_ADD(CAST(1988 AS YEAR), INTERVAL 1 DAY);
--#
-- source: t/cast.test:884
SELECT TIME_TO_SEC(CAST('2030' AS YEAR));
--#
-- source: t/cast.test:887
SELECT TIMESTAMPADD(MINUTE, 1, CAST(1988 AS YEAR));
--#
-- source: t/cast.test:890
SELECT CAST(CAST(1988 AS YEAR) AS SIGNED);
--#
-- source: t/cast.test:893
SELECT CAST(CAST(1988 AS YEAR) AS UNSIGNED);
--#
-- source: t/cast.test:896
SELECT CAST(STR_TO_DATE('nope','%d-%m-%Y') AS YEAR);
--#
-- source: t/cast.test:917
SELECT CAST('0000-00-00' AS DATE) AS d1,
       CAST(@zero_date AS DATE) AS d2,
       CAST('0000-00-00 00:00:00.000000' AS DATETIME(6)) AS dt1,
       CAST(@zero_datetime AS DATETIME(6)) AS dt2;
--#
-- source: t/cast.test:922
SELECT CAST('2000-01-00' AS DATE) AS d1,
       CAST(@zero_day AS DATE) AS d2,
       CAST('2000-01-00 00:00:00.000000' AS DATETIME(6)) AS dt1,
       CAST(@zero_day_dt AS DATETIME(6)) AS dt2;
--#
-- source: t/cast.test:927
SELECT CAST('2000-00-01' AS DATE) AS d1,
       CAST(@zero_month AS DATE) AS d2,
       CAST('2000-00-01 00:00:00.000000' AS DATETIME(6)) AS dt1,
       CAST(@zero_month_dt AS DATETIME(6)) AS dt2;
--#
-- source: t/cast.test:932
SELECT CAST('0000-01-01' AS DATE) AS d1,
       CAST(@zero_year AS DATE) AS d2,
       CAST('0000-01-01 00:00:00.000000' AS DATETIME(6)) AS dt1,
       CAST(@zero_year_dt AS DATETIME(6)) AS dt2;
--#
-- source: t/cast.test:937
SELECT CAST('2000-02-31' AS DATE) AS d1,
       CAST(@invalid_date AS DATE) AS d2,
       CAST('2000-02-31 00:00:00.000000' AS DATETIME(6)) AS dt1,
       CAST(@invalid_datetime AS DATETIME(6)) AS dt2;
--#
-- source: t/cast.test:942
SELECT CAST('YYYY-MM-DD' AS DATE) AS d1,
       CAST(@bad_date AS DATE) AS d2,
       CAST('YYYY-MM-DD HH:MM:SS.ffffff' AS DATETIME(6)) AS dt1,
       CAST(@bad_datetime AS DATETIME(6)) AS dt2;
--#
-- source: t/cast.test:1054
CREATE TABLE t AS
  SELECT CONCAT(CAST(-1 AS UNSIGNED)) AS col1,
         1.0 + CAST(-1 AS UNSIGNED) AS col2,
         CONCAT(CAST(9223372036854775808 AS SIGNED)) AS col3;
--#
-- source: t/cast.test:1067
CREATE TABLE t (x VARCHAR(10) NOT NULL);
--#
-- source: t/cast.test:1068
INSERT INTO t VALUES ('');
--#
-- source: t/cast.test:1070
SELECT CAST(x <= 0x4891f642 AS UNSIGNED) FROM t;
--#
-- source: t/cast.test:1072
SELECT CAST(STRCMP(x, 0x4891f642) AS UNSIGNED) FROM t;
--#
-- source: t/cast.test:1078
CREATE TABLE tmp(beer CHAR(1));
--#
-- source: t/cast.test:1080
SELECT HEX(beer), beer FROM tmp;
--#
-- source: t/cast.test:1089
SELECT HEX(beer) FROM t;
--#
-- source: t/cast.test:1090
DROP TABLE t, tmp;
--#
-- source: t/cast.test:1117
SELECT a FROM t;
--#
-- source: t/cast.test:1124
SELECT HEX(beer), CHAR_LENGTH(beer) FROM t;
--#
-- source: t/cast.test:1143
SELECT CAST(1111111111111111 AS FLOAT) = CAST(1111111111111110 AS FLOAT) AS eq;
--#
-- source: t/cast.test:1150
select CAST( 1 AS FLOAT ( 54 ) ) and CAST( 1 AS FLOAT ( 54 ) );
--#
-- source: t/cast.test:1153
SELECT CAST(CAST(1111111111111111 AS FLOAT) AS CHAR) AS v;
--#
-- source: t/cast.test:1154
SELECT CAST(CAST(1111111111111111 AS FLOAT) AS SIGNED) AS v;
--#
-- source: t/cast.test:1155
SELECT CAST(CAST(1111111111111111 AS FLOAT) AS DECIMAL(20,2)) AS v;
--#
-- source: t/cast.test:1162
SELECT * from v0 WHERE v1 LIKE v1 ESCAPE CONVERT ( TRUE, DATETIME (100 ) );
--#
-- source: t/cast.test:1167
CREATE table t (a int not null);
--#
-- source: t/cast.test:1168
SELECT 1 FROM t WHERE CAST(a AS UNSIGNED INTEGER) = 1
                  AND a = (SELECT 1 FROM t);
--#
-- source: t/cast.test:1171
SELECT 1 FROM t WHERE CAST(a AS UNSIGNED INTEGER) = 1 AND a = IF(TRUE, NULL, 1);
--#
-- source: t/cast.test:1180
SELECT CAST(CAST(1.9 AS DOUBLE) AS SIGNED);
--#
-- source: t/cast.test:1183
CREATE TABLE k(a DOUBLE);
--#
-- source: t/cast.test:1184
INSERT INTO k VALUES (1.9);
--#
-- source: t/cast.test:1185
SELECT * FROM k;
--#
-- source: t/cast.test:1186
SELECT CAST(a AS SIGNED) FROM k;
--#
-- source: t/cast.test:1189
SELECT CAST(1.9e0 AS SIGNED) FROM k;
--#
-- source: t/cast.test:1193
DROP TABLE k;
--#
-- source: t/change_user.test:10
select user(), current_user(), database();
--#
-- source: t/change_user.test:11
select concat('<', user(), '>'), concat('<', current_user(), '>'), database();
--#
-- source: t/change_user.test:43
SELECT @@session.sql_big_selects;
--#
-- source: t/change_user.test:46
SELECT @@global.max_join_size;
--#
-- source: t/change_user.test:73
SELECT @@INSERT_ID;
--#
-- source: t/change_user.test:75
SELECT @@TIMESTAMP;
--#
-- source: t/change_user.test:79
SELECT @@TIMESTAMP=200;
--#
-- source: t/change_user.test:86
SELECT IS_FREE_LOCK('bug31418');
--#
-- source: t/change_user.test:87
SELECT IS_USED_LOCK('bug31418');
--#
-- source: t/change_user.test:89
SELECT IS_USED_LOCK('bug31418') = CONNECTION_ID();
--#
-- source: t/character_set_deprecation.test:7
SELECT _utf8mb3'abc';
--#
-- source: t/character_set_deprecation.test:8
SELECT n'abc';
--#
-- source: t/character_set_deprecation.test:12
SELECT CAST( 'abc' AS NATIONAL CHAR );
--#
-- source: t/character_set_deprecation.test:13
SELECT CAST( 'abc' AS NCHAR );
--#
-- source: t/character_set_deprecation.test:16
SELECT CAST('test' AS CHAR CHARACTER SET utf8mb3);
--#
-- source: t/character_set_deprecation.test:19
CREATE TABLE t1 ( a CHAR(1) ) CHARACTER SET utf8mb3;
--#
-- source: t/character_set_deprecation.test:22
CREATE TABLE t4 ( a CHAR(1) ) CHARACTER SET `utf8mb3`;
--#
-- source: t/character_set_deprecation.test:23
CREATE TABLE t5 ( a NATIONAL CHAR(1) );
--#
-- source: t/character_set_deprecation.test:24
CREATE TABLE t6 ( a NCHAR(1) );
--#
-- source: t/character_set_deprecation.test:25
CREATE TABLE t7 ( a NCHAR );
--#
-- source: t/character_set_deprecation.test:28
DROP TABLE t1, t2, t3, t4, t5, t6, t7, t8;
--#
-- source: t/character_set_deprecation.test:68
SELECT HEX(_ucs2'abc');
--#
-- source: t/character_set_deprecation.test:74
SELECT CAST('test' AS CHAR CHARACTER SET ucs2);
--#
-- source: t/character_set_deprecation.test:77
CREATE TABLE t1 ( a CHAR(1) ) CHARACTER SET ucs2 COLLATE ucs2_persian_ci;
--#
-- source: t/character_set_deprecation.test:80
CREATE TABLE t4 ( a CHAR(1) ) CHARACTER SET `ucs2`COLLATE ucs2_persian_ci;
--#
-- source: t/character_set_deprecation.test:107
SELECT HEX(_macroman'abc');
--#
-- source: t/character_set_deprecation.test:113
SELECT CAST('test' AS CHAR CHARACTER SET macroman);
--#
-- source: t/character_set_deprecation.test:116
CREATE TABLE t1 ( a CHAR(1) ) CHARACTER SET macroman COLLATE macroman_general_ci;
--#
-- source: t/character_set_deprecation.test:119
CREATE TABLE t4 ( a CHAR(1) ) CHARACTER SET `macroman`COLLATE macroman_general_ci;
--#
-- source: t/character_set_deprecation.test:143
SELECT HEX(_macce'abc');
--#
-- source: t/character_set_deprecation.test:149
SELECT CAST('test' AS CHAR CHARACTER SET macce);
--#
-- source: t/character_set_deprecation.test:152
CREATE TABLE t1 ( a CHAR(1) ) CHARACTER SET macce COLLATE macce_general_ci;
--#
-- source: t/character_set_deprecation.test:155
CREATE TABLE t4 ( a CHAR(1) ) CHARACTER SET `macce`COLLATE macce_general_ci;
--#
-- source: t/character_set_deprecation.test:168
SELECT @@character_set_results;
--#
-- source: t/character_set_deprecation.test:190
SELECT HEX(_dec8'abc');
--#
-- source: t/character_set_deprecation.test:196
SELECT CAST('test' AS CHAR CHARACTER SET dec8);
--#
-- source: t/character_set_deprecation.test:199
CREATE TABLE t1 ( a CHAR(1) ) CHARACTER SET  dec8  COLLATE dec8_swedish_ci;
--#
-- source: t/character_set_deprecation.test:202
CREATE TABLE t4 ( a CHAR(1) ) CHARACTER SET `dec8` COLLATE dec8_swedish_ci;
--#
-- source: t/character_set_deprecation.test:229
SELECT HEX(_hp8'abc');
--#
-- source: t/character_set_deprecation.test:235
SELECT CAST('test' AS CHAR CHARACTER SET hp8);
--#
-- source: t/character_set_deprecation.test:238
CREATE TABLE t1 ( a CHAR(1) ) CHARACTER SET  hp8  COLLATE hp8_english_ci;
--#
-- source: t/character_set_deprecation.test:241
CREATE TABLE t4 ( a CHAR(1) ) CHARACTER SET `hp8` COLLATE hp8_english_ci;
--#
-- source: t/charset.test:8
SELECT _filename'abcd';
--#
-- source: t/charset.test:12
SELECT CAST(_latin1'abcd' AS CHAR CHARACTER SET filename);
--#
-- source: t/charset.test:36
CREATE TABLE t1(a VARCHAR(10)) CHARACTER SET filename;
--#
-- source: t/charset.test:38
CREATE TABLE t1(a VARCHAR(10)) COLLATE filename;
--#
-- source: t/charset.test:40
CREATE TABLE t1(a VARCHAR(10) CHARACTER SET filename);
--#
-- source: t/charset.test:42
CREATE TABLE t1(a VARCHAR(10) COLLATE filename);
--#
-- source: t/charset.test:43
CREATE TABLE t1(a VARCHAR(10) CHARACTER SET utf8mb3) CHARACTER SET latin1;
--#
-- source: t/charset.test:79
CREATE TABLE t3(a INT);
--#
-- source: t/charset.test:128
SELECT member_role
FROM performance_schema.replication_group_members
WHERE member_host = @@hostname AND member_role='PRIMARY';
--#
-- source: t/charset.test:138
CREATE TABLE t1 ( id INT UNSIGNED PRIMARY KEY NOT NULL,
                    val varchar(32) NOT NULL) collate utf8mb4_sv_0900_ai_ci;
--#
-- source: t/charset.test:141
CREATE VIEW v1 AS SELECT * FROM t1 WHERE val = 'data';
--#
-- source: t/charset.test:142
CREATE VIEW v2 AS SELECT * FROM t1 WHERE val IN ('data') ;
--#
-- source: t/charset.test:143
SELECT * FROM v1 WHERE val = 'something';
--#
-- source: t/charset.test:144
SELECT * FROM v2 WHERE val = 'something';
--#
-- source: t/charset.test:151
DROP VIEW v2;
--#
-- source: t/check.test:12
drop view if exists v1;
--#
-- source: t/check.test:16
create table t1(n int not null, key(n), key(n), key(n), key(n));
--#
-- source: t/check.test:28
insert into t1 values (200000);
--#
-- source: t/check.test:43
Create table t1(f1 int);
--#
-- source: t/check.test:44
Create table t2(f1 int);
--#
-- source: t/check.test:45
Create view v1 as Select * from t1;
--#
-- source: t/check.test:47
drop view v1;
--#
-- source: t/check.test:83
CREATE TABLE t1(i INT);
--#
-- source: t/check.test:123
CREATE TEMPORARY TABLE tt1(i INT);
--#
-- source: t/check.test:125
DROP TABLE tt1;
--#
-- source: t/check.test:130
CREATE VIEW w AS SELECT 1 AS a;
--#
-- source: t/check.test:131
CREATE VIEW v AS SELECT a FROM w;
--#
-- source: t/check.test:133
CREATE VIEW u AS SELECT * FROM v;
--#
-- source: t/check.test:135
DROP VIEW u, v, w;
--#
-- source: t/check_constraints.test:11
CREATE TABLE t1(f1 int CHECK);
--#
-- source: t/check_constraints.test:14
CREATE TABLE t1(f1 int CHECK());
--#
-- source: t/check_constraints.test:17
CREATE TABLE t1(f1 int CONSTRAINT CHECK());
--#
-- source: t/check_constraints.test:20
CREATE TABLE t1(f1 int t1_ck CHECK());
--#
-- source: t/check_constraints.test:23
CREATE TABLE t1(f1 int CONSTRAINT t1_ck CHECK());
--#
-- source: t/check_constraints.test:26
CREATE TABLE t1(f1 int CONSTRAINT t1_ck CHECK( f1 < 10) NOT);
--#
-- source: t/check_constraints.test:29
CREATE TABLE t1(f1 int CHECK(f1));
--#
-- source: t/check_constraints.test:32
CREATE TABLE t1(f1 int CHECK(f1 + 10));
--#
-- source: t/check_constraints.test:35
CREATE TABLE t1(f1 int CHECK(f2 < 10));
--#
-- source: t/check_constraints.test:37
CREATE TABLE t1 (f1 int CHECK(f1 < 10),
                 f2 int CONSTRAINT t1_f2_ck CHECK (f2 < 10));
--#
-- source: t/check_constraints.test:43
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CHECK);
--#
-- source: t/check_constraints.test:46
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CHECK());
--#
-- source: t/check_constraints.test:49
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CONSTRAINT CHECK());
--#
-- source: t/check_constraints.test:55
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CONSTRAINT t1_f2_ck CHECK(f2 < 10) NOT);
--#
-- source: t/check_constraints.test:58
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CHECK(f2 < 10) NOT);
--#
-- source: t/check_constraints.test:61
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CHECK(f2));
--#
-- source: t/check_constraints.test:64
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CHECK(f2 + 10));
--#
-- source: t/check_constraints.test:67
CREATE TABLE t1(f1 int CHECK(f1 < 10), f2 int CHECK(f3 < 10));
--#
-- source: t/check_constraints.test:69
CREATE TABLE t1 (f1 int CHECK(f1 < 10), f2 int CHECK(f2 < 10),
                 f3 int CONSTRAINT t1_f3_ck CHECK (f3  < 10));
--#
-- source: t/check_constraints.test:79
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK);
--#
-- source: t/check_constraints.test:82
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK();
--#
-- source: t/check_constraints.test:85
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK());
--#
-- source: t/check_constraints.test:88
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1));
--#
-- source: t/check_constraints.test:91
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1 + 10));
--#
-- source: t/check_constraints.test:94
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f2 < 10));
--#
-- source: t/check_constraints.test:96
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1 < 10));
--#
-- source: t/check_constraints.test:102
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1<10), CONSTRAINT t2_ck CHECK);
--#
-- source: t/check_constraints.test:105
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1<10), CONSTRAINT t2_ck CHECK();
--#
-- source: t/check_constraints.test:108
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1<10), CONSTRAINT t2_ck CHECK(f2 > 0) NOT);
--#
-- source: t/check_constraints.test:111
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1<10), CONSTRAINT t2_ck CHECK(f1));
--#
-- source: t/check_constraints.test:114
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1<10), CONSTRAINT t2_ck CHECK(f1 + 10));
--#
-- source: t/check_constraints.test:117
CREATE TABLE t1(f1 int, CONSTRAINT t1_ck CHECK(f1<10), CONSTRAINT t2_ck CHECK(f2 > 1));
--#
-- source: t/check_constraints.test:120
CREATE TABLE t1(f1 int, CHECK(f1<10), CONSTRAINT t2_ck CHECK(f1 > 1));
--#
-- source: t/check_constraints.test:128
CREATE TABLE t1(c1 INT, c2 INT, CONSTRAINT `ck_1$` CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:136
CREATE TABLE t1(c1 INT, c2 INT, CONSTRAINT ` ck_2$ ` CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:151
CREATE TABLE t1(c1 INT, c2 INT, CONSTRAINT FLOAT CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:152
CREATE TABLE t1(c1 INT, c2 INT, CONSTRAINT `FLOAT` CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:160
CREATE TABLE t1(c1 INT, c2 INT,
                CONSTRAINT ckkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk
                CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:165
CREATE TABLE t2(c1 INT, c2 INT,
                CONSTRAINT ckkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkkk1
                CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:174
CREATE TABLE t1 (f1 INT CHECK (f1 < 10));
--#
-- source: t/check_constraints.test:180
CREATE TABLE t123456789012345678901234567890123456789012345678901234567890(f1 INT CHECK(f1 < 10));
--#
-- source: t/check_constraints.test:182
CREATE TABLE t123456789012345678901234567890123456789012345678901234567890(f1 INT);
--#
-- source: t/check_constraints.test:185
DROP TABLE t123456789012345678901234567890123456789012345678901234567890;
--#
-- source: t/check_constraints.test:193
CREATE TABLE t(c1 INT CONSTRAINT t2_chk_1 CHECK (c1 > 10));
--#
-- source: t/check_constraints.test:194
CREATE TABLE t1(c1 INT CHECK (c1 > 10), CONSTRAINT ck CHECK(c1 > 10));
--#
-- source: t/check_constraints.test:196
CREATE TABLE t2(c1 INT, CONSTRAINT ck CHECK(c1 > 10));
--#
-- source: t/check_constraints.test:202
ALTER TABLE t1 ADD c2 INT, RENAME TO t2;
--#
-- source: t/check_constraints.test:206
CREATE TABLE db1.t(c1 INT CONSTRAINT t2_chk_1 CHECK (c1 > 10));
--#
-- source: t/check_constraints.test:220
CREATE TABLE t1 (f1 INT,
                 CONSTRAINT cafe CHECK (f1 < 10),
                 CONSTRAINT CAFE CHECK (f1 < 10));
--#
-- source: t/check_constraints.test:234
CREATE TABLE t1(CHECK((f1 + f3) > 10), f1 int CHECK (f1 < 10), f2 int);
--#
-- source: t/check_constraints.test:236
CREATE TABLE t1(CHECK((f1 + f2) > 10), f1 int CHECK (f1 < 10), f2 int);
--#
-- source: t/check_constraints.test:239
SELECT * FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS;
--#
-- source: t/check_constraints.test:246
CREATE TABLE t1(c1 INT, c2 INT, c3 INT, c4 INT);
--#
-- source: t/check_constraints.test:262
CREATE TABLE t1(c1 INT,
  c2 INT,
  c3 INT GENERATED ALWAYS AS (c1 + c2),
  CONSTRAINT ck CHECK (c3 > 10)
);
--#
-- source: t/check_constraints.test:269
INSERT INTO t1(c1,c2) VALUES(1,1);
--#
-- source: t/check_constraints.test:270
INSERT INTO t1(c1,c2) VALUES(10,10);
--#
-- source: t/check_constraints.test:277
CREATE TABLE t1(c1 INT DEFAULT 100 CHECK(c1 > 10));
--#
-- source: t/check_constraints.test:296
INSERT INTO t1(c1) VALUES('b');
--#
-- source: t/check_constraints.test:297
INSERT INTO t1(c1) VALUES('a');
--#
-- source: t/check_constraints.test:305
CREATE TABLE t1 (CHECK (1 < 1), f1 int);
--#
-- source: t/check_constraints.test:310
INSERT INTO t1 VALUES(10);
--#
-- source: t/check_constraints.test:320
CREATE TABLE t1(f1 INT PRIMARY KEY, f2 INT CHECK (f2 < 10),
                CONSTRAINT t2_cc1 CHECK (f1 + SQRT(f2) > 6174));
--#
-- source: t/check_constraints.test:326
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_NAME='t1';
--#
-- source: t/check_constraints.test:333
CREATE TEMPORARY TABLE tmp_t1(CHECK((f1 + f2) > 10), f1 int CHECK (f1 < 12),
                              f2 int);
--#
-- source: t/check_constraints.test:339
DROP TABLE tmp_t1;
--#
-- source: t/check_constraints.test:345
CREATE TABLE t1(f1 INT CHECK (f1 < 10), f2 INT, CHECK (f2 < 10),
                CONSTRAINT min CHECK (f1 + f2 > 10),
                CONSTRAINT max CHECK (f1 + f2 < 929));
--#
-- source: t/check_constraints.test:349
CREATE TABLE t2 LIKE t1;
--#
-- source: t/check_constraints.test:353
CREATE TEMPORARY TABLE tmp_t2 LIKE t2;
--#
-- source: t/check_constraints.test:355
CREATE TABLE t3 LIKE tmp_t2;
--#
-- source: t/check_constraints.test:358
DROP TABLE t1, t2, t3, tmp_t2;
--#
-- source: t/check_constraints.test:364
CREATE TABLE t1(f1 INT PRIMARY KEY, f2 INT CHECK (f2 < 10));
--#
-- source: t/check_constraints.test:366
CREATE TABLE t2(f1 INT, f2 INT);
--#
-- source: t/check_constraints.test:367
INSERT INTO t2 VALUES(101, 1);
--#
-- source: t/check_constraints.test:368
INSERT INTO t2 VALUES(102, NULL);
--#
-- source: t/check_constraints.test:369
INSERT INTO t2 VALUES(103, 1000);
--#
-- source: t/check_constraints.test:373
INSERT INTO t1 VALUES(2, NULL);
--#
-- source: t/check_constraints.test:375
INSERT INTO t1 VALUES(3, 1000);
--#
-- source: t/check_constraints.test:376
INSERT IGNORE INTO t1 VALUES (3, 1000);
--#
-- source: t/check_constraints.test:379
INSERT INTO t1 SELECT * FROM t2;
--#
-- source: t/check_constraints.test:381
INSERT IGNORE INTO t1 SELECT * FROM t2;
--#
-- source: t/check_constraints.test:385
REPLACE INTO t1 VALUES(4, 1);
--#
-- source: t/check_constraints.test:386
REPLACE INTO t1 VALUES(5, NULL);
--#
-- source: t/check_constraints.test:388
REPLACE INTO t1 VALUES(6, 100);
--#
-- source: t/check_constraints.test:390
REPLACE INTO t1 VALUES(2, 10);
--#
-- source: t/check_constraints.test:391
REPLACE INTO t1 VALUES(2, 2);
--#
-- source: t/check_constraints.test:395
UPDATE t1 SET f2 = 2;
--#
-- source: t/check_constraints.test:397
UPDATE t1 SET f2 = NULL;
--#
-- source: t/check_constraints.test:399
UPDATE t1 SET f2 = 1000;
--#
-- source: t/check_constraints.test:400
UPDATE IGNORE t1 SET f2 = 1000;
--#
-- source: t/check_constraints.test:405
CREATE TABLE t2(f1 INT,f2 INT);
--#
-- source: t/check_constraints.test:406
INSERT INTO t2 VALUES(1,1);
--#
-- source: t/check_constraints.test:407
INSERT INTO t2 VALUES(2,NULL);
--#
-- source: t/check_constraints.test:415
INSERT INTO t2 VALUES(3,20);
--#
-- source: t/check_constraints.test:424
CREATE TABLE t1 (a INT CHECK(a < 3), b CHAR(10)) CHARSET latin1;
--#
-- source: t/check_constraints.test:467
INSERT INTO t1 VALUES (1, 1);
--#
-- source: t/check_constraints.test:468
INSERT INTO t1 VALUES (1, 2) ON DUPLICATE KEY UPDATE f2 = 4;
--#
-- source: t/check_constraints.test:470
INSERT IGNORE INTO t1 VALUES (1, 1) ON DUPLICATE KEY UPDATE f2 = 20;
--#
-- source: t/check_constraints.test:472
INSERT INTO t1 VALUES (1, 1) ON DUPLICATE KEY UPDATE f2 = 20;
--#
-- source: t/check_constraints.test:479
CREATE TABLE t1(f1 INT, f2 INT CHECK(f2 < 20));
--#
-- source: t/check_constraints.test:480
INSERT INTO t1 VALUES (4, 4);
--#
-- source: t/check_constraints.test:482
INSERT INTO t2 VALUES (4, 24);
--#
-- source: t/check_constraints.test:484
UPDATE t1,t2  SET t1.f2 = t1.f2 + 20 WHERE t1.f1 = t2.f1;
--#
-- source: t/check_constraints.test:485
UPDATE IGNORE t1,t2  SET t1.f2 = t1.f2 + 20 WHERE t1.f1 = t2.f1;
--#
-- source: t/check_constraints.test:488
CREATE TABLE t1 (
   `f1` int(10) unsigned NOT NULL auto_increment,
   `f2` int(11) NOT NULL default '0',
   PRIMARY KEY  (`f1`)
);
--#
-- source: t/check_constraints.test:493
INSERT INTO t1 VALUES (4433,5424);
--#
-- source: t/check_constraints.test:494
CREATE TABLE t2 (
  `f3` int(10) unsigned NOT NULL default '0',
  `f4` int(10) unsigned NOT NULL default '0' CHECK (f4 <= 500),
  PRIMARY KEY  (`f3`,`f4`)
);
--#
-- source: t/check_constraints.test:499
INSERT INTO t2 VALUES (495,500);
--#
-- source: t/check_constraints.test:500
INSERT INTO t2 VALUES (496,500);
--#
-- source: t/check_constraints.test:502
UPDATE t2,t1 set t2.f4 = t2.f4 + 1;
--#
-- source: t/check_constraints.test:503
UPDATE IGNORE t2,t1 set t2.f4 = t2.f4 + 1;
--#
-- source: t/check_constraints.test:511
CREATE TABLE t1 (f1 INT CHECK(f1 < 10));
--#
-- source: t/check_constraints.test:516
CREATE TABLE t1(f1 INT CHECK (f1>10), f11 INT CHECK (f11 < 1000));
--#
-- source: t/check_constraints.test:541
CREATE TEMPORARY TABLE t3(f1 INT CHECK (f1 < 10));
--#
-- source: t/check_constraints.test:555
ALTER TABLE t6 RENAME TO t1;
--#
-- source: t/check_constraints.test:557
ALTER TABLE t7 RENAME TO t3;
--#
-- source: t/check_constraints.test:569
ALTER TABLE t1 RENAME COLUMN f1 TO f10;
--#
-- source: t/check_constraints.test:586
INSERT INTO t1 VALUES (5, 5, 5);
--#
-- source: t/check_constraints.test:588
INSERT INTO t1 VALUES (8, 8, 8);
--#
-- source: t/check_constraints.test:595
INSERT INTO t1 VALUES (12, 5, 5);
--#
-- source: t/check_constraints.test:601
DROP TABLE t1, t3;
--#
-- source: t/check_constraints.test:607
CREATE TABLE t1(c1 INT);
--#
-- source: t/check_constraints.test:630
CREATE TABLE t1 (c1 INT, CONSTRAINT ck1 CHECK (c1 > 10));
--#
-- source: t/check_constraints.test:635
INSERT INTO t1 VALUES(20,10);
--#
-- source: t/check_constraints.test:659
SELECT * FROM INFORMATION_SCHEMA.CHECK_CONSTRAINTS ORDER BY CONSTRAINT_NAME;
--#
-- source: t/check_constraints.test:687
ALTER TABLE t1 ADD f4 INT CONSTRAINT t1_f4_chk CHECK (f4 < 10) NOT ENFORCED;
--#
-- source: t/check_constraints.test:748
CREATE TABLE t1 (f1 INT check (f1 < 10), f2 INT);
--#
-- source: t/check_constraints.test:751
ALTER TABLE t1 DROP COLUMN f1;
--#
-- source: t/check_constraints.test:760
ALTER TABLE t1 RENAME COLUMN f1 to f3;
--#
-- source: t/check_constraints.test:770
CREATE TABLE t1(c1 CHAR(1), CHECK (c1 > 'A'));
--#
-- source: t/check_constraints.test:773
INSERT INTO t1 VALUES('A');
--#
-- source: t/check_constraints.test:774
INSERT INTO t1 VALUES('B');
--#
-- source: t/check_constraints.test:782
INSERT INTO t1 VALUES (10);
--#
-- source: t/check_constraints.test:803
CREATE TABLE t (a INT, b INT, CHECK(a != b));
--#
-- source: t/check_constraints.test:804
INSERT INTO t VALUES (2000000000, 2000000001);
--#
-- source: t/check_constraints.test:815
CREATE TABLE t1(f1 int CHECK (f1 IN (10, 20, 30)), f2 int, CHECK(f2 IN (100, 120, 450)));
--#
-- source: t/check_constraints.test:817
INSERT INTO t1 VALUES(10, 100);
--#
-- source: t/check_constraints.test:819
INSERT INTO t1 VALUES(15, 100);
--#
-- source: t/check_constraints.test:821
INSERT INTO t1 VALUES(10, 105);
--#
-- source: t/check_constraints.test:828
CREATE TABLE t1(f1 int CHECK(f1 BETWEEN 10 AND 30),
                f2 int, CHECK(f2 BETWEEN 100 AND 450));
--#
-- source: t/check_constraints.test:831
INSERT INTO t1 VALUES(20, 200);
--#
-- source: t/check_constraints.test:833
INSERT INTO t1 VALUES(2, 200);
--#
-- source: t/check_constraints.test:835
INSERT INTO t1 VALUES(20, 2000);
--#
-- source: t/check_constraints.test:842
CREATE TABLE t1 (f1 int CHECK(f1 IS NOT NULL));
--#
-- source: t/check_constraints.test:846
INSERT INTO t1 VALUES(NULL);
--#
-- source: t/check_constraints.test:853
CREATE TABLE t1 (f1 int CHECK(f1 IS NULL));
--#
-- source: t/check_constraints.test:864
CREATE TABLE t1(c1 INT, c2 INT);
--#
-- source: t/check_constraints.test:867
INSERT INTO t1 VALUES(1,1);
--#
-- source: t/check_constraints.test:869
INSERT INTO t1 VALUES(15,1);
--#
-- source: t/check_constraints.test:870
INSERT INTO t1 VALUES(15,20);
--#
-- source: t/check_constraints.test:881
CREATE TABLE t1 (f1 int primary key auto_increment, f2 int, CHECK (f1 != f2));
--#
-- source: t/check_constraints.test:884
CREATE TABLE t1 (f1 int primary key auto_increment CHECK (f1 < 10), f2 int, CHECK (f1 != f2));
--#
-- source: t/check_constraints.test:889
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + NOW() > '2011-11-21'));
--#
-- source: t/check_constraints.test:897
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + CURRENT_TIMESTAMP > '2011-11-21 01:02:03'));
--#
-- source: t/check_constraints.test:901
CREATE TABLE t1 (f1 DATETIME CHECK (f1 + CURDATE() > '2011-11-21'));
--#
-- source: t/check_constraints.test:905
CREATE TABLE t1 (f1 DATETIME CHECK (f1 + CURTIME() > '23:11:21'));
--#
-- source: t/check_constraints.test:909
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + CURRENT_TIME > '01:02:03'));
--#
-- source: t/check_constraints.test:917
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + CURRENT_DATE > '2011-11-21'));
--#
-- source: t/check_constraints.test:929
CREATE TABLE t1 (f1 DATETIME CHECK (f1 + LOCALTIME() > '23:11:21'));
--#
-- source: t/check_constraints.test:937
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + LOCALTIMESTAMP() > '2011-11-21 01:02:03'));
--#
-- source: t/check_constraints.test:945
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + UNIX_TIMESTAMP() > '2011-11-21 01:02:03'));
--#
-- source: t/check_constraints.test:949
CREATE TABLE t1 (f1 DATETIME CHECK (f1 + UTC_DATE() > '2011-11-21'));
--#
-- source: t/check_constraints.test:953
CREATE TABLE t1 (f1 TIMESTAMP CHECK (f1 + UTC_TIMESTAMP() > '2011-11-21 01:02:03'));
--#
-- source: t/check_constraints.test:957
CREATE TABLE t1 (f1 DATETIME CHECK (f1 + UTC_TIME() > '23:11:21'));
--#
-- source: t/check_constraints.test:961
CREATE TABLE t1 (f1 INT CHECK (f1 + CONNECTION_ID() < 929));
--#
-- source: t/check_constraints.test:965
CREATE TABLE t1 (a VARCHAR(32) CHECK (CURRENT_USER() != a));
--#
-- source: t/check_constraints.test:969
CREATE TABLE t1 (a VARCHAR(32) CHECK (CURRENT_USER != a));
--#
-- source: t/check_constraints.test:973
CREATE TABLE t1 (a VARCHAR(32) CHECK (SESSION_USER() != a));
--#
-- source: t/check_constraints.test:977
CREATE TABLE t1 (a VARCHAR(32) CHECK (VERSION() != a));
--#
-- source: t/check_constraints.test:981
CREATE TABLE t1 (a VARCHAR(1024), b INT CHECK (b + FOUND_ROWS() > 2000));
--#
-- source: t/check_constraints.test:985
CREATE TABLE t1 (a INT CHECK ((a + LAST_INSERT_ID()) < 929));
--#
-- source: t/check_constraints.test:989
CREATE TABLE t1 (a VARCHAR(32) CHECK (SYSTEM_USER() != a));
--#
-- source: t/check_constraints.test:993
CREATE TABLE t1 (a VARCHAR(32) CHECK (USER() != a));
--#
-- source: t/check_constraints.test:997
CREATE TABLE t1 (f1 FLOAT CHECK (f1 + RAND() < 929.929));
--#
-- source: t/check_constraints.test:1001
CREATE TABLE t1 (a INT CHECK (a + ROW_COUNT() > 1000));
--#
-- source: t/check_constraints.test:1009
CREATE TABLE t1 (a VARCHAR(1024), b VARCHAR(1024) CHECK (IS_FREE_LOCK(b) != 0));
--#
-- source: t/check_constraints.test:1013
CREATE TABLE t1 (a VARCHAR(1024), b VARCHAR(1024) CHECK (IS_USED_LOCK(b) != 0));
--#
-- source: t/check_constraints.test:1017
CREATE TABLE t1 (a VARCHAR(1024), b VARCHAR(1024) CHECK (RELEASE_LOCK(b) != 0));
--#
-- source: t/check_constraints.test:1021
CREATE TABLE t1 (a VARCHAR(1024), b VARCHAR(1024), CHECK (RELEASE_ALL_LOCKS() != 0));
--#
-- source: t/check_constraints.test:1025
CREATE TABLE t1 (f1 VARCHAR(1024), f2 VARCHAR(1024) CHECK (LOAD_FILE(f2) != NULL));
--#
-- source: t/check_constraints.test:1029
CREATE TABLE t1 (id CHAR(40) CHECK(UUID() != id));
--#
-- source: t/check_constraints.test:1033
CREATE TABLE t1 (id INT CHECK(UUID_SHORT() != id));
--#
-- source: t/check_constraints.test:1042
CREATE TABLE t1 (id INT CHECK(id = func()));
--#
-- source: t/check_constraints.test:1048
CREATE TABLE t1 (id INT CHECK(id = proc()));
--#
-- source: t/check_constraints.test:1054
CREATE TABLE t1 (id INT CHECK (id != @v));
--#
-- source: t/check_constraints.test:1058
CREATE TABLE t1 (id INT CHECK (id != @@global.max_execution_time));
--#
-- source: t/check_constraints.test:1060
CREATE TABLE t1 (id INt CHECK (id != @@session.max_execution_time));
--#
-- source: t/check_constraints.test:1064
CREATE TABLE t1 (id INT CHECK (id != (SELECT 1)));
--#
-- source: t/check_constraints.test:1076
CREATE TABLE t1 (
  c1 BIT(7) CHECK(c1 < B'1111100'),
  c2 BOOLEAN CHECK(c2 > 0),
  c3 TINYINT CHECK(c3 > 10),
  c4 SMALLINT CHECK(c4 > 10),
  c5 MEDIUMINT CHECK(c5 > 10),
  c6 INT CHECK(c6 > 10),
  c7 BIGINT CHECK(c7 > 10),
  c8 DECIMAL(6,2) CHECK(c8 > 10.1),
  c9 FLOAT(6,2) CHECK(c9 > 10.1),
  c10 DOUBLE(6,2) CHECK(c10 > 10.1));
--#
-- source: t/check_constraints.test:1090
INSERT INTO t1(c1) VALUES(B'1111110');
--#
-- source: t/check_constraints.test:1092
INSERT INTO t1(c2) VALUES(0);
--#
-- source: t/check_constraints.test:1094
INSERT INTO t1(c3) VALUES(1);
--#
-- source: t/check_constraints.test:1096
INSERT INTO t1(c4) VALUES(1);
--#
-- source: t/check_constraints.test:1098
INSERT INTO t1(c5) VALUES(1);
--#
-- source: t/check_constraints.test:1100
INSERT INTO t1(c6) VALUES(1);
--#
-- source: t/check_constraints.test:1102
INSERT INTO t1(c7) VALUES(1);
--#
-- source: t/check_constraints.test:1104
INSERT INTO t1(c8) VALUES(10.0);
--#
-- source: t/check_constraints.test:1106
INSERT INTO t1(c9) VALUES(10.0);
--#
-- source: t/check_constraints.test:1108
INSERT INTO t1(c10) VALUES(10.0);
--#
-- source: t/check_constraints.test:1110
INSERT INTO t1(c1,c2,c3,c4,c5,c6,c7,c8,c9,c10)
  VALUES(B'1111000',1,11,11,11,11,11,10.2,10.2,10.2);
--#
-- source: t/check_constraints.test:1119
CREATE TABLE t1(c1 CHAR(1) CHECK(c1 > 'a'),
  c2 VARCHAR(1) CHECK(c2 > 'a'),
  c3 BINARY(1) CHECK(c3 > 'a'),
  c4 VARBINARY(1) CHECK(c4 > 'a'),
  c5 TINYBLOB CHECK(c5 > 'a'),
  c6 TINYTEXT CHECK(c6 > 'a'),
  c7 BLOB CHECK(c7 > 'a'),
  c8 TEXT CHECK(c8 > 'a'),
  c9 MEDIUMBLOB CHECK(c9 > 'a'),
  c10 MEDIUMTEXT CHECK(c10 > 'a'),
  c11 LONGBLOB CHECK(c11 > 'a'),
  c12 LONGTEXT CHECK(c12 > 'a'));
--#
-- source: t/check_constraints.test:1136
INSERT INTO t1(c2) VALUES('a');
--#
-- source: t/check_constraints.test:1138
INSERT INTO t1(c3) VALUES('a');
--#
-- source: t/check_constraints.test:1140
INSERT INTO t1(c4) VALUES('a');
--#
-- source: t/check_constraints.test:1142
INSERT INTO t1(c5) VALUES('a');
--#
-- source: t/check_constraints.test:1144
INSERT INTO t1(c6) VALUES('a');
--#
-- source: t/check_constraints.test:1146
INSERT INTO t1(c7) VALUES('a');
--#
-- source: t/check_constraints.test:1148
INSERT INTO t1(c8) VALUES('a');
--#
-- source: t/check_constraints.test:1150
INSERT INTO t1(c9) VALUES('a');
--#
-- source: t/check_constraints.test:1152
INSERT INTO t1(c10) VALUES('a');
--#
-- source: t/check_constraints.test:1154
INSERT INTO t1(c11) VALUES('a');
--#
-- source: t/check_constraints.test:1156
INSERT INTO t1(c12) VALUES('a');
--#
-- source: t/check_constraints.test:1158
INSERT INTO t1(c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11,c12)
  VALUES('b',"b","b","b","b","b","b","b","b","b","b","b");
--#
-- source: t/check_constraints.test:1167
CREATE TABLE t1 (c1 DATE CHECK(c1 > '2007-01-01'),
  c2 DATETIME CHECK(c2 > '2007-01-01 12:00:01'),
  c3 TIMESTAMP CHECK(c3 > '2007-01-01 00:00:01.000000'),
  c4 TIME CHECK(c4 > '12:00:01.000000'),
  c5 YEAR CHECK(c5 > '2007'));
--#
-- source: t/check_constraints.test:1174
INSERT INTO t1(c1) VALUES('2006-01-01');
--#
-- source: t/check_constraints.test:1176
INSERT INTO t1(c2) VALUES('2007-01-01 11:00:01');
--#
-- source: t/check_constraints.test:1178
INSERT INTO t1(c3) VALUES('2007-01-01 00:00:00.000000');
--#
-- source: t/check_constraints.test:1180
INSERT INTO t1(c4) VALUES('12:00:00.000000');
--#
-- source: t/check_constraints.test:1182
INSERT INTO t1(c5) VALUES('2006');
--#
-- source: t/check_constraints.test:1184
INSERT INTO t1(c1,c2,c3,c4,c5)
  VALUES('2008-01-01','2007-01-01 12:00:02','2007-01-01 00:00:02.000000',
        '12:00:02.000000','2008');
--#
-- source: t/check_constraints.test:1193
CREATE TABLE t1(
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255),
  browser JSON CHECK( browser->'$.name' = "Chrome" ));
--#
-- source: t/check_constraints.test:1199
INSERT INTO t1(name,browser)
  VALUES('pageview','{ "name": "Safari", "os": "Mac" }');
--#
-- source: t/check_constraints.test:1202
INSERT INTO t1(name,browser)
  VALUES('pageview','{ "name": "Chrome", "os": "Mac" }');
--#
-- source: t/check_constraints.test:1212
CREATE TABLE t1 (c1 ENUM ('a','b') CHECK (c1 IN ('c', 'd')) );
--#
-- source: t/check_constraints.test:1217
INSERT INTO t1 VALUES('b');
--#
-- source: t/check_constraints.test:1219
INSERT INTO t1 VALUES('c');
--#
-- source: t/check_constraints.test:1221
INSERT INTO t1 VALUES('d');
--#
-- source: t/check_constraints.test:1228
CREATE TABLE t1 (c1 SET ('a','b') CHECK (c1 IN ('c', 'd')) );
--#
-- source: t/check_constraints.test:1244
CREATE TABLE t1(
  pt POINT CHECK(ST_Equals(pt, ST_GEOMFROMTEXT('POINT(10 20)')) = TRUE),
  lnstr LINESTRING CHECK(ST_Equals(lnstr, ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 6)'))),
  mlnstr MULTILINESTRING CHECK(ST_Equals(mlnstr, ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),
                                                                  (6 6,8 8,9 9,10 10))'))),
  poly POLYGON CHECK(ST_Equals(poly, ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),
                                                     (3 6,4 6,4 7,3 6))'))),
  mpoly MULTIPOLYGON CHECK(ST_Equals(mpoly, ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),
                                                             ((2 2,4 5,6 2,2 2)))'))));
--#
-- source: t/check_constraints.test:1256
INSERT INTO t1(pt) VALUES (ST_GEOMFROMTEXT('POINT(10 21)'));
--#
-- source: t/check_constraints.test:1258
INSERT INTO t1(lnstr) VALUES (ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 7)'));
--#
-- source: t/check_constraints.test:1260
INSERT INTO t1(mlnstr) VALUES (ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),(6 6,8 8,9 9,10 11))'));
--#
-- source: t/check_constraints.test:1262
INSERT INTO t1(poly) VALUES (ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),(3 6,4 6,4 8,3 6))'));
--#
-- source: t/check_constraints.test:1264
INSERT INTO t1(mpoly) VALUES (ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((2 2,4 5,6 3,2 2)))'));
--#
-- source: t/check_constraints.test:1266
INSERT INTO t1(pt) VALUES (ST_GEOMFROMTEXT('POINT(10 20)'));
--#
-- source: t/check_constraints.test:1267
INSERT INTO t1(lnstr) VALUES (ST_GEOMFROMTEXT('LINESTRING(0 0,5 5,6 6)'));
--#
-- source: t/check_constraints.test:1268
INSERT INTO t1(mlnstr) VALUES (ST_GEOMFROMTEXT('MULTILINESTRING((0 0,2 3,4 5),(6 6,8 8,9 9,10 10))'));
--#
-- source: t/check_constraints.test:1269
INSERT INTO t1(poly) VALUES (ST_GEOMFROMTEXT('POLYGON((0 0,6 7,8 8,3 9,0 0),(3 6,4 6,4 7,3 6))'));
--#
-- source: t/check_constraints.test:1270
INSERT INTO t1(mpoly) VALUES (ST_GEOMFROMTEXT('MULTIPOLYGON(((0 0,0 5,5 5,5 0,0 0)),((2 2,4 5,6 2,2 2)))'));
--#
-- source: t/check_constraints.test:1278
CREATE TABLE student
(
   id      	INT,
   stu_code 	VARCHAR(10),
   name    	VARCHAR(14),
   email   	VARCHAR(20),
   scholarship 	INT,
   country 	VARCHAR(20),
   CONSTRAINT ck1 CHECK (id != 0),
   CONSTRAINT ck2 CHECK (stu_code like 'j%'),
   CONSTRAINT ck3 CHECK (lower(name) != "noname"),
   CONSTRAINT ck4 CHECK (REGEXP_LIKE(email,'@')),
   CONSTRAINT ck5 CHECK (scholarship BETWEEN 5000 AND 20000),
   CONSTRAINT ck6 CHECK (country IN ('usa','uk'))
);
--#
-- source: t/check_constraints.test:1296
INSERT INTO student VALUES(0,"j001","name1","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1298
INSERT INTO student VALUES(1,"s001","name1","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1300
INSERT INTO student VALUES(1,"j001","NONAME","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1302
INSERT INTO student VALUES(1,"j001","name1","name1oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1304
INSERT INTO student VALUES(1,"j001","name1","name1@oracle.com",4000,'usa');
--#
-- source: t/check_constraints.test:1306
INSERT INTO student VALUES(1,"j001","name1","name1@oracle.com",6000,'nocountry');
--#
-- source: t/check_constraints.test:1308
INSERT INTO student VALUES(1,"j001","name1","name1@oracle.com",6000,'usa');
--#
-- source: t/check_constraints.test:1309
SELECT * FROM student;
--#
-- source: t/check_constraints.test:1310
DROP TABLE student;
--#
-- source: t/check_constraints.test:1317
CREATE TABLE t1(c1 INT, c2 VARCHAR(20));
--#
-- source: t/check_constraints.test:1328
CREATE TABLE t1(c1 INT, CHECK ( c1 IN ( SELECT COALESCE(NULL, 1, 1))));
--#
-- source: t/check_constraints.test:1330
CREATE TABLE t1(c1 INT, CHECK ( c1 < ( SELECT COALESCE(NULL, 1, 1))));
--#
-- source: t/check_constraints.test:1331
CREATE TABLE t1(c1 INT , CHECK ( c1 <=> NULL ));
--#
-- source: t/check_constraints.test:1339
INSERT INTO t1(c2) VALUES(10);
--#
-- source: t/check_constraints.test:1340
INSERT INTO t1(c2) VALUES(11);
--#
-- source: t/check_constraints.test:1344
INSERT INTO t1(c3) VALUES(9);
--#
-- source: t/check_constraints.test:1345
INSERT INTO t1(c3) VALUES(10);
--#
-- source: t/check_constraints.test:1349
INSERT INTO t1(c4) VALUES(10);
--#
-- source: t/check_constraints.test:1350
INSERT INTO t1(c4) VALUES(9);
--#
-- source: t/check_constraints.test:1354
INSERT INTO t1(c5) VALUES(11);
--#
-- source: t/check_constraints.test:1355
INSERT INTO t1(c5) VALUES(10);
--#
-- source: t/check_constraints.test:1359
INSERT INTO t1(c6) VALUES(10);
--#
-- source: t/check_constraints.test:1360
INSERT INTO t1(c6) VALUES(20);
--#
-- source: t/check_constraints.test:1364
INSERT INTO t1(c7) VALUES(10);
--#
-- source: t/check_constraints.test:1365
INSERT INTO t1(c7) VALUES(20);
--#
-- source: t/check_constraints.test:1369
INSERT INTO t1(c8) VALUES(1);
--#
-- source: t/check_constraints.test:1370
INSERT INTO t1(c8) VALUES(3);
--#
-- source: t/check_constraints.test:1374
INSERT INTO t1(c9) VALUES(3);
--#
-- source: t/check_constraints.test:1375
INSERT INTO t1(c9) VALUES(1);
--#
-- source: t/check_constraints.test:1379
INSERT INTO t1(c10) VALUES(1);
--#
-- source: t/check_constraints.test:1381
INSERT INTO t1(c10) VALUES(3);
--#
-- source: t/check_constraints.test:1382
INSERT INTO t1(c10) VALUES(10);
--#
-- source: t/check_constraints.test:1386
INSERT INTO t1(c11) VALUES(2007);
--#
-- source: t/check_constraints.test:1388
INSERT INTO t1(c11) VALUES(2008);
--#
-- source: t/check_constraints.test:1389
INSERT INTO t1(c11) VALUES(2009);
--#
-- source: t/check_constraints.test:1393
INSERT INTO t1(c12) VALUES(15);
--#
-- source: t/check_constraints.test:1394
INSERT INTO t1(c12) VALUES(25);
--#
-- source: t/check_constraints.test:1398
INSERT INTO t1(c13) VALUES(1);
--#
-- source: t/check_constraints.test:1399
INSERT INTO t1(c13) VALUES(15);
--#
-- source: t/check_constraints.test:1403
INSERT INTO t1(c14) VALUES('Good');
--#
-- source: t/check_constraints.test:1404
INSERT INTO t1(c14) VALUES('All');
--#
-- source: t/check_constraints.test:1408
INSERT INTO t1(c15) VALUES(1);
--#
-- source: t/check_constraints.test:1409
INSERT INTO t1(c15) VALUES(0);
--#
-- source: t/check_constraints.test:1421
INSERT INTO t1 VALUES(1,10);
--#
-- source: t/check_constraints.test:1424
INSERT INTO t1 VALUES(15,25);
--#
-- source: t/check_constraints.test:1431
INSERT INTO t1 VALUES(5,10);
--#
-- source: t/check_constraints.test:1433
INSERT INTO t1 VALUES(5,25);
--#
-- source: t/check_constraints.test:1440
INSERT INTO t1 VALUES(15,10);
--#
-- source: t/check_constraints.test:1450
CREATE TABLE t1(c1 INT DEFAULT 2 PRIMARY KEY CHECK(c1 > 1 OR c1 IS NOT NULL));
--#
-- source: t/check_constraints.test:1457
CREATE TABLE t1(c1 INT DEFAULT 2 PRIMARY KEY CHECK(c1 > 1 OR c1 > 2));
--#
-- source: t/check_constraints.test:1460
INSERT INTO t1 VALUES(2);
--#
-- source: t/check_constraints.test:1463
CREATE TABLE t1(c1 INT DEFAULT 2 PRIMARY KEY CHECK(c1 > 1 AND c1 IS NOT NULL));
--#
-- source: t/check_constraints.test:1475
CREATE TABLE t1(c1 INT, c2 INT CHECK (c2 < 10));
--#
-- source: t/check_constraints.test:1513
SELECT * FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS WHERE TABLE_NAME='t2';
--#
-- source: t/check_constraints.test:1522
CREATE TABLE parent(pid INT NOT NULL PRIMARY KEY CHECK(pid > 1));
--#
-- source: t/check_constraints.test:1523
CREATE TABLE child(cid INT CHECK(cid > 1),
  CONSTRAINT fk FOREIGN KEY (cid) REFERENCES parent(pid));
--#
-- source: t/check_constraints.test:1527
INSERT INTO parent VALUES(2);
--#
-- source: t/check_constraints.test:1529
INSERT INTO child VALUES(1);
--#
-- source: t/check_constraints.test:1531
INSERT INTO child VALUES(3);
--#
-- source: t/check_constraints.test:1532
INSERT INTO child VALUES(2);
--#
-- source: t/check_constraints.test:1533
SELECT * FROM parent;
--#
-- source: t/check_constraints.test:1534
SELECT * FROM child;
--#
-- source: t/check_constraints.test:1535
DROP TABLE child;
--#
-- source: t/check_constraints.test:1536
DROP TABLE parent;
--#
-- source: t/check_constraints.test:1542
CREATE TABLE parent (a INT PRIMARY KEY);
--#
-- source: t/check_constraints.test:1545
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON DELETE SET NULL,
                    CHECK (b IS NOT NULL)
                   );
--#
-- source: t/check_constraints.test:1552
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON DELETE SET NULL
                   );
--#
-- source: t/check_constraints.test:1568
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE SET NULL,
                    CHECK (b IS NOT NULL)
                   );
--#
-- source: t/check_constraints.test:1575
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE SET NULL
                   );
--#
-- source: t/check_constraints.test:1591
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE CASCADE,
                    CHECK (b IS NOT NULL)
                   );
--#
-- source: t/check_constraints.test:1598
CREATE TABLE child (
                    b INT,
                    c INT CHECK (c < 10),
                    INDEX(b),
                    FOREIGN KEY (b) REFERENCES parent(a) ON UPDATE CASCADE
                   );
--#
-- source: t/check_constraints.test:1618
CREATE TABLE t2(c1 INT, c2 INT);
--#
-- source: t/check_constraints.test:1622
CREATE TRIGGER before_t2_insert
  BEFORE INSERT ON t2
  FOR EACH ROW
  BEGIN
    INSERT INTO t1 VALUES(NEW.c1,NEW.c2);
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
INSERT INTO t2 VALUES(1,20);
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER before_t2_insert;


DELIMITER;
--#
-- source: t/check_constraints.test:1639
CREATE TRIGGER after_t2_insert
  AFTER INSERT ON t2
  FOR EACH ROW
  BEGIN
    INSERT INTO t1 VALUES(NEW.c1,NEW.c2);
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
INSERT INTO t2 VALUES(1,30);
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER after_t2_insert;


INSERT INTO t2 VALUES(1,5);
INSERT INTO t1 VALUES(1,5);
DELIMITER;
--#
-- source: t/check_constraints.test:1658
CREATE TRIGGER before_t2_update
  BEFORE UPDATE ON t2
  FOR EACH ROW
  BEGIN
    UPDATE t1 SET c2=NEW.c2 WHERE c1=NEW.c1;
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
UPDATE t2 SET c2=20 WHERE c1=1;
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER before_t2_update;


DELIMITER;
--#
-- source: t/check_constraints.test:1675
CREATE TRIGGER after_t2_update
  AFTER UPDATE ON t2
  FOR EACH ROW
  BEGIN
    UPDATE t1 SET c2=NEW.c2 WHERE c1=NEW.c1;
  END
//
DELIMITER ;//

--error ER_CHECK_CONSTRAINT_VIOLATED
UPDATE t2 SET c2=20 WHERE c1=1;
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER after_t2_update;


DELIMITER;
--#
-- source: t/check_constraints.test:1692
CREATE TRIGGER before_t1_insert
  BEFORE INSERT ON t1
  FOR EACH ROW
  BEGIN
    IF (NEW.c2 >= 10) THEN
      SET NEW.c2 = 0;
    END IF;
  END
//


CREATE TRIGGER before_t1_update
  BEFORE UPDATE ON t1
  FOR EACH ROW
  BEGIN
    IF (NEW.c2 >= 10) THEN
      SET NEW.c2 = 0;
    END IF;
  END
//
DELIMITER ;//



INSERT INTO t1 VALUES(1, 11);
UPDATE t1 SET c2 = 11 WHERE c1 = 1;

DROP TRIGGER before_t1_insert;
DROP TRIGGER before_t1_update;
DROP TABLE t1,t2;


--echo 
--echo 
--echo 
CREATE TABLE t1(c1 int CONSTRAINT ck1 CHECK(c1 < 5));

DELIMITER;
--#
-- source: t/check_constraints_debug.test:25
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for check constraint metadata lock" AND
        info  = "CREATE TABLE t2 (f1 INT, f2 INT, CONSTRAINT t1_ck CHECK(f2 < 10))";
--#
-- source: t/check_constraints_debug.test:55
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for check constraint metadata lock" AND
        info  = "CREATE TABLE t3 (f1 INT, CONSTRAINT t1_chk_1 CHECK (f1 < 10))";
--#
-- source: t/check_constraints_debug.test:119
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
  WHERE state = "Waiting for check constraint metadata lock" AND
        info  = "CREATE TABLE t2 (f1 INT, CONSTRAINT t1_chk_1 CHECK (f1 < 10))";
--#
-- source: t/check_constraints_debug.test:174
CREATE TABLE t2 (f1 INT, f2 INT, f3 INT CONSTRAINT f3_ck CHECK(f3 < 10));
--#
-- source: t/check_constraints_debug.test:176
INSERT INTO t2 VALUES (5, 5, 5);
--#
-- source: t/check_constraints_debug.test:187
SELECT count(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
                      WHERE info = "UPDATE t2 SET f2 = 10 WHERE f1 = 5" AND
                            state LIKE '%skip_check_constraints_on_unaffected_columns%';
--#
-- source: t/check_constraints_debug.test:216
CREATE TABLE t1 (c1 INT, c2 INT CHECK (c2 < 100));
--#
-- source: t/check_constraints_debug.test:217
ALTER TABLE t1 DROP COLUMN c2;
--#
-- source: t/check_constraints_myisam.test:8
CREATE TABLE t1(f1 INT CHECK (f1 < 10)) ENGINE = myisam;
--#
-- source: t/check_myisam.test:17
SELECT @@global.default_tmp_storage_engine;
--#
-- source: t/check_myisam.test:18
SELECT @@session.default_tmp_storage_engine;
--#
-- source: t/check_myisam.test:20
CREATE TEMPORARY TABLE t1(a INT);
--#
-- source: t/check_myisam.test:38
CREATE TABLE t2(i INT) ENGINE=MYISAM;
--#
-- source: t/clear_diag_area.test:3
SELECT @@max_heap_table_size INTO @old_max_heap_table_size;
--#
-- source: t/clear_diag_area.test:10
DROP TABLE no_such_table;
--#
-- source: t/clear_diag_area.test:18
SELECT @n, @err_no, @err_txt;
--#
-- source: t/clear_diag_area.test:39
SELECT @@error_count;
--#
-- source: t/clear_diag_area.test:43
SELECT @@warning_count;
--#
-- source: t/clear_diag_area.test:46
CREATE TABLE IF NOT EXISTS t2 (f1 INT);
--#
-- source: t/clear_diag_area.test:71
GET DIAGNOSTICS;
--#
-- source: t/clear_diag_area.test:95
CREATE PROCEDURE p0_proc_with_warning ()
BEGIN
  SELECT CAST('2001-01-01' AS SIGNED INT);
END|

CREATE PROCEDURE p1_declare_handler_preserves ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    DECLARE red CONDITION FOR 1051;
    DECLARE CONTINUE HANDLER FOR red
    BEGIN
      GET DIAGNOSTICS @n0 = NUMBER;
      GET DIAGNOSTICS CONDITION 1 @e0 = MYSQL_ERRNO, @t0 = MESSAGE_TEXT;
    END;

     

    GET DIAGNOSTICS @n1 = NUMBER;
    GET DIAGNOSTICS CONDITION 1 @e1 = MYSQL_ERRNO, @t1 = MESSAGE_TEXT;
  END;

  SET @n1 = 0, @e1 = 0, @t1 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n1, @e1, @t1;
END|



CREATE PROCEDURE p2_declare_variable_clears ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    DECLARE v1 INT;

    GET DIAGNOSTICS @n2 = NUMBER;
    GET DIAGNOSTICS CONDITION 1 @e2 = MYSQL_ERRNO, @t2 = MESSAGE_TEXT;
  END;

  SET @n2 = 0, @e2 = 0, @t2 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n2, @e2, @t2;
END|



CREATE PROCEDURE p6_bubble_warning ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    GET DIAGNOSTICS CONDITION 99 @e6 = MYSQL_ERRNO, @t6 = MESSAGE_TEXT;
  END;

  SET @n2 = 0, @e2 = 0, @t2 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';
END|



CREATE PROCEDURE p5_declare_variable_clears ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    DECLARE v1 INT DEFAULT 'meow';

    GET DIAGNOSTICS @n5 = NUMBER;
    GET DIAGNOSTICS CONDITION 1 @e5= MYSQL_ERRNO, @t5 = MESSAGE_TEXT;
  END;

  SET @n5 = 0, @e5 = 0, @t5 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n5, @e5, @t5;
  SELECT "still here, we got a warning, not an exception!";
END|



CREATE PROCEDURE p3_non_diagnostics_stmt_clears ()
BEGIN
  DECLARE CONTINUE HANDLER FOR NOT FOUND
  BEGIN

     

    SET @t3 = 'handler was run, but GET DIAGNOSTICS failed';
    SELECT 1 FROM DUAL;

    GET CURRENT DIAGNOSTICS @n3 = NUMBER;
    GET CURRENT DIAGNOSTICS CONDITION 1 @e3 = MYSQL_ERRNO, @t3 = MESSAGE_TEXT;
  END;

  SET @n3 = 0, @e3 = 0, @t3 = 'handler was not run or GET DIAGNOSTICS failed';

  SIGNAL SQLSTATE '02000' SET MESSAGE_TEXT = 'signal message';

   

  SELECT @n3, @e3, @t3;
END|



CREATE PROCEDURE p4_unhandled_exception_returned ()
BEGIN

   

  DROP TABLE no_such_table;
  SELECT "we should never get here";
END|





CREATE PROCEDURE p7_show_warnings ()
BEGIN
  SHOW VARIABLES LIKE 'foo';
  SHOW WARNINGS;
  SELECT "(SHOW WARNINGS does not have to come last)";
END|

CREATE PROCEDURE p8a_empty ()
BEGIN
END|

CREATE PROCEDURE p8b_show_warnings ()
BEGIN
  SHOW WARNINGS;
END|


DELIMITER ;|


--echo
--echo 
--echo 
CALL p0_proc_with_warning;
DROP PROCEDURE p0_proc_with_warning;


--echo
--echo 
--echo 
CALL p1_declare_handler_preserves;
DROP PROCEDURE p1_declare_handler_preserves;


--echo
--echo 
--echo 
CALL p2_declare_variable_clears;
DROP PROCEDURE p2_declare_variable_clears;

--echo
--echo 
--echo 
CALL p5_declare_variable_clears;
DROP PROCEDURE p5_declare_variable_clears;

--echo
--echo 
--echo 
CALL p6_bubble_warning;
DROP PROCEDURE p6_bubble_warning;

--echo
--echo 
--echo 
CALL p3_non_diagnostics_stmt_clears;
DROP PROCEDURE p3_non_diagnostics_stmt_clears;

--echo
--echo 
--echo 
--error ER_BAD_TABLE_ERROR
CALL p4_unhandled_exception_returned;
DROP PROCEDURE p4_unhandled_exception_returned;

--echo
--echo 
--echo 
CALL p7_show_warnings;
DROP PROCEDURE p7_show_warnings;

--echo
--echo 
--echo 
--echo 
--echo 
--error ER_BAD_TABLE_ERROR
DROP TABLE no_such_table;
CALL p8a_empty;
SHOW WARNINGS;
DROP PROCEDURE p8a_empty;

--error ER_BAD_TABLE_ERROR
DROP TABLE no_such_table;
CALL p8b_show_warnings;
DROP PROCEDURE p8b_show_warnings;

--echo
--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: t/clear_diag_area.test:342
CREATE FUNCTION f2_unseen_warnings() RETURNS INT
BEGIN
   
  SET @@max_heap_table_size= 1;
   
  RETURN 1;
END|
DELIMITER ;|


DELIMITER;
--#
-- source: t/clear_diag_area.test:353
CREATE FUNCTION f3_stacking_warnings() RETURNS TEXT
BEGIN
   
  RETURN CAST('2001-01-01' AS SIGNED INT);
END|
DELIMITER ;|



DELIMITER;
--#
-- source: t/clear_diag_area.test:407
CREATE PROCEDURE p10_ps_with_warning ()
BEGIN
  DECLARE CONTINUE HANDLER FOR 1050 SELECT "a warn place";
  EXECUTE stmt1;
END|

DELIMITER ;|

CALL p10_ps_with_warning ();

DROP PROCEDURE p10_ps_with_warning;
DEALLOCATE PREPARE stmt1;
DROP TABLE t1;

--echo 
PREPARE stmt1 FROM 'create table if not exists t1 (f1 year)';
EXECUTE stmt1;
EXECUTE stmt1;
DEALLOCATE PREPARE stmt1;
DROP TABLE t1;



--echo
--echo 
--echo 
--echo 
--echo 
SET @sql1='GET DIAGNOSTICS CONDITION 1 @err_no = MYSQL_ERRNO, @err_txt = MESSAGE_TEXT';
--error ER_UNSUPPORTED_PS
PREPARE stmt1 FROM @sql1;

--echo
--echo 
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW WARNINGS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW ERRORS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW COUNT(*) WARNINGS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SHOW COUNT(*) ERRORS';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SELECT @@warning_count';
--error ER_UNSUPPORTED_PS
PREPARE stmt2 FROM 'SELECT @@error_count';



--echo
--echo 
--echo 


SET @@max_heap_table_size= 1;

SELECT 1;
SHOW WARNINGS;
--echo


SET @@max_heap_table_size= 1;

SELECT 1 FROM (SELECT 1) t1;
SHOW WARNINGS;



--echo
--echo 
--echo 

DELIMITER;
--#
-- source: t/clear_diag_area.test:481
CREATE PROCEDURE peter1 ()
BEGIN
  DECLARE v INTEGER DEFAULT 1234;

  DECLARE CONTINUE HANDLER FOR SQLWARNING
  BEGIN
    SHOW WARNINGS;
    SELECT "handler done: ",v;
  END;

  CREATE TABLE gg (smallint_column SMALLINT);
  CALL peter2(v);
END|

CREATE PROCEDURE peter2 (INOUT v INTEGER)
BEGIN
  INSERT INTO gg (smallint_column) VALUES (32769);
  GET DIAGNOSTICS v = ROW_COUNT;
END|

CREATE PROCEDURE peter3(a DECIMAL(2,2))
BEGIN
   DECLARE b DECIMAL(2,2) DEFAULT @var;
END|

DELIMITER ;|

CALL peter1();

DROP PROCEDURE peter2;
DROP PROCEDURE peter1;
DROP TABLE gg;

SET @var="foo";
CALL peter3("bar");
DROP PROCEDURE peter3;


--echo
--echo 
--echo 

DELIMITER;
--#
-- source: t/clear_diag_area.test:525
CREATE TABLE t3 (id INT NOT NULL)|
  
CREATE PROCEDURE bug15231_1()
BEGIN
  DECLARE xid INTEGER;
  DECLARE xdone INTEGER DEFAULT 0;
  DECLARE CONTINUE HANDLER FOR NOT FOUND SET xdone = 1;

  SET xid=NULL;
  CALL bug15231_2a(xid);
  SELECT "1,0", xid, xdone;

  SET xid=NULL;
  CALL bug15231_2b(xid);
  SELECT "NULL, 1", xid, xdone;
END|





CREATE PROCEDURE bug15231_2a(INOUT ioid INTEGER)
BEGIN
  SELECT "Before NOT FOUND condition is triggered" AS '1';
  SELECT id INTO ioid FROM t3 WHERE id=ioid;
  SELECT "After NOT FOUND condtition is triggered" AS '2';

  IF ioid IS NULL THEN
    SET ioid=1;
  END IF;
END|





CREATE PROCEDURE bug15231_2b(INOUT ioid INTEGER)
BEGIN
  SELECT id INTO ioid FROM t3 WHERE id=ioid;
END|

CALL bug15231_1()|

DROP PROCEDURE bug15231_1|
DROP PROCEDURE bug15231_2a|
DROP PROCEDURE bug15231_2b|

--echo 

CREATE PROCEDURE bug15231_3()
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING
    SELECT 'Caught it (correct)' AS 'Result';

  CALL bug15231_4();
END|

CREATE PROCEDURE bug15231_4()
BEGIN
  DECLARE x DECIMAL(2,1);

  SET x = 'zap';
  SHOW WARNINGS;
END|

CALL bug15231_3()|

--echo 

CREATE PROCEDURE bug15231_5()
BEGIN
  DECLARE EXIT HANDLER FOR SQLWARNING
    SELECT 'Caught it (wrong)' AS 'Result';

  CALL bug15231_6();
END|

CREATE PROCEDURE bug15231_6()
BEGIN
  DECLARE x DECIMAL(2,1);

  SET x = 'zap';
  SELECT id FROM t3;
END|

CALL bug15231_5()|

--echo 

--echo 

CREATE PROCEDURE bug15231_7()
BEGIN
  DECLARE EXIT HANDLER FOR SQLEXCEPTION
    SELECT 'Caught it (right)' AS 'Result';

  CALL bug15231_8();
END|

CREATE PROCEDURE bug15231_8()
BEGIN
  DROP TABLE no_such_table;
  SELECT 'Caught it (wrong)' AS 'Result';
END|

CALL bug15231_7()|

--echo 

DROP TABLE t3|

DROP PROCEDURE bug15231_3|
DROP PROCEDURE bug15231_4|
DROP PROCEDURE bug15231_5|
DROP PROCEDURE bug15231_6|
DROP PROCEDURE bug15231_7|
DROP PROCEDURE bug15231_8|

DELIMITER ;|

SET sql_mode = 'NO_ENGINE_SUBSTITUTION';

--echo

SET @@max_heap_table_size= @old_max_heap_table_size;

--echo
--echo 
--echo 
--echo 

--echo
--echo 
--echo
--#
-- source: t/client_xml.test:13
create table t1 (
  `a&b` int,
  `a<b` int,
  `a>b` text
);
--#
-- source: t/client_xml.test:18
insert into t1 values (1, 2, 'a&b a<b a>b');
--#
-- source: t/comment_column.test:5
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'Abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', c2 INTEGER COMMENT 'aBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd',c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='ABCDEFGHIJabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:7
SELECT table_comment,char_length(table_comment) FROM information_schema.tables WHERE table_name='t1';
--#
-- source: t/comment_column.test:8
SELECT column_comment,char_length(column_comment) FROM information_schema.columns WHERE table_name='t1' ORDER BY column_comment;
--#
-- source: t/comment_column.test:10
SELECT comment,index_comment,char_length(index_comment) FROM information_schema.statistics WHERE table_name='t1';
--#
-- source: t/comment_column.test:15
ALTER TABLE t1 ADD COLUMN c8 INTEGER COMMENT 'ABCdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:25
ALTER TABLE t1 ADD COLUMN c9 INTEGER COMMENT 'ABCDefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:35
ALTER TABLE t1 ADD COLUMN c10 INTEGER COMMENT 'ABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:62
ALTER TABLE t1 DROP COLUMN c1;
--#
-- source: t/comment_column.test:73
ALTER TABLE t1 ADD COLUMN c11 INTEGER COMMENT 'ABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:85
ALTER TABLE t1 ADD COLUMN c12 INTEGER COMMENT 'ABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdABCDEfghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:95
ALTER TABLE t1 ADD COLUMN c12 CHAR(100) COMMENT 'ABCDefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:107
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'Abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', c2 INTEGER COMMENT 'aBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdaBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd',c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='ABCDEFGHIJabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_column.test:130
CREATE TABLE t1_toupg (c1 INT, c2 VARCHAR(10) COMMENT
'01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234')
COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_column.test:136
ALTER TABLE t1_toupg ADD c3 TIMESTAMP COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_column.test:140
CREATE INDEX i2 ON t1_toupg(c2) COMMENT '01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234';
--#
-- source: t/comment_column.test:141
drop table t1_toupg;
--#
-- source: t/comment_column2.test:58
SELECT column_comment,char_length(column_comment) FROM information_schema.columns WHERE table_name='t1';
--#
-- source: t/comment_column2.test:61
ALTER TABLE t1 ADD COLUMN c51 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij',ADD COLUMN c52 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:66
ALTER TABLE t1 ADD COLUMN c53 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:68
ALTER TABLE t1 ADD COLUMN c54 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:70
ALTER TABLE t1 ADD COLUMN c55 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:72
ALTER TABLE t1 ADD COLUMN c56 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:74
ALTER TABLE t1 ADD COLUMN c57 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:76
ALTER TABLE t1 ADD COLUMN c58 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:78
ALTER TABLE t1 ADD COLUMN c59 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:80
ALTER TABLE t1 ADD COLUMN c60 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:82
ALTER TABLE t1 ADD COLUMN c61 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:84
ALTER TABLE t1 ADD COLUMN c62 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:86
ALTER TABLE t1 ADD COLUMN c63 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_column2.test:92
ALTER TABLE t1 ADD COLUMN c64 INTEGER COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghij';
--#
-- source: t/comment_index.test:5
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'Abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd', c2 INTEGER COMMENT 'aBcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd',c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, c8 VARCHAR(100), c9 CHAR(50), c10 DATETIME, c11 DATETIME, c12 DATETIME,c13 DATETIME, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='ABCDEFGHIJabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:9
SELECT comment,index_comment,char_length(index_comment) FROM information_schema.statistics WHERE table_name='t1' ORDER BY index_comment;
--#
-- source: t/comment_index.test:15
CREATE INDEX i4 ON t1(c4) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:51
CREATE INDEX i1_3 ON t1(c1,c2,c3) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:61
CREATE INDEX i11 ON t1(c11) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_index.test:93
CREATE INDEX i12 ON t1(c12) COMMENT 'abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_table.test:5
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_table.test:17
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comment_table.test:38
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcd';
--#
-- source: t/comment_table.test:52
create table t1 (c1 VARCHAR(10) NOT NULL COMMENT 'c1 comment', c2 INTEGER,c3 INTEGER COMMENT '012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789', c4 INTEGER, c5 INTEGER, c6 INTEGER, c7 INTEGER, INDEX i1 (c1) COMMENT 'i1 comment',INDEX i2(c2) 
) COMMENT='abcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcdefghijabcde';
--#
-- source: t/comments.test:6
select 1+2 +3;
--#
-- source: t/comments.test:7
select 1  ;
--#
-- source: t/comments.test:11
select 1 /*!32301 +1 */;
--#
-- source: t/comments.test:12
select 1 /*!999999 +1 */;
--#
-- source: t/comments.test:13
select 1--1;
--#
-- source: t/comments.test:16
select 1 --2
+1;
--#
-- source: t/comments.test:34
select 1/*!999992*/;
--#
-- source: t/comments.test:44
drop table if exists table_28779;
--#
-- source: t/comments.test:47
create table table_28779 (a int);
--#
-- source: t/comments.test:50
prepare bar from "DELETE FROM table_28779 WHERE a = 7 OR 1=1/*' AND b = 'bar';";
--#
-- source: t/comments.test:53
prepare bar from "DELETE FROM table_28779 WHERE a = 7 OR 1=1/*' AND b = 'bar';*";
--#
-- source: t/comments.test:56
prepare bar from "DELETE FROM table_28779 WHERE a = 7 OR 1=1/*! AND 2=2;";
--#
-- source: t/comments.test:59
prepare bar from "DELETE FROM table_28779 WHERE a = 7 OR 1=1/*! AND 2=2;*";
--#
-- source: t/comments.test:62
prepare bar from "DELETE FROM table_28779 WHERE a = 7 OR 1=1/*!98765' AND b = 'bar';";
--#
-- source: t/comments.test:65
prepare bar from "DELETE FROM table_28779 WHERE a = 7 OR 1=1/*!98765' AND b = 'bar';*";
--#
-- source: t/comments.test:67
drop table table_28779;
--#
-- source: t/comments.test:73
SELECT 1 /*!99999 /* */ */;
--#
-- source: t/comments.test:74
SELECT 2 /*!12345 /* */ */;
--#
-- source: t/comments.test:75
SELECT 3 /*! /* */ */;
--#
-- source: t/comments.test:111
SELECT 1 + /*!800001+0 */ + 0 AS should_return_2;
--#
-- source: t/comments.test:114
SELECT 1 /*!080100	+1*/ AS should_return_2;
--#
-- source: t/commit.test:21
CREATE TABLE t1 (s1 INT) ENGINE=InnoDB;
--#
-- source: t/commit.test:22
INSERT INTO t1 VALUES (1),(2);
--#
-- source: t/commit.test:46
SELECT @@transaction_isolation;
--#
-- source: t/commit.test:51
INSERT INTO t1 VALUES (-1);
--#
-- source: t/commit.test:68
INSERT INTO t1 VALUES (1000);
--#
-- source: t/commit.test:109
INSERT INTO t1 VALUES (1001);
--#
-- source: t/commit.test:114
SELECT COUNT(*) FROM t1 WHERE s1 = 1001;
--#
-- source: t/commit.test:120
INSERT INTO t1 VALUES (1002);
--#
-- source: t/commit.test:125
SELECT COUNT(*) FROM t1 WHERE s1 = 1002;
--#
-- source: t/commit.test:129
DELETE FROM t1 WHERE s1 >= 1000;
--#
-- source: t/commit.test:191
SELECT * FROM t1 WHERE s1 >= 1000;
--#
-- source: t/commit.test:208
INSERT INTO t1 VALUES (1003);
--#
-- source: t/commit.test:369
START TRANSACTION READ ONLY, READ WRITE;
--#
-- source: t/commit.test:384
START TRANSACTION READ ONLY, WITH CONSISTENT SNAPSHOT, READ WRITE;
--#
-- source: t/commit.test:393
SET TRANSACTION READ ONLY, READ WRITE;
--#
-- source: t/commit.test:400
SELECT @@transaction_read_only;
--#
-- source: t/commit.test:428
CREATE TEMPORARY TABLE temp_t2(a INT);
--#
-- source: t/commit.test:440
CREATE TEMPORARY TABLE temp_t3(a INT);
--#
-- source: t/commit.test:456
CREATE VIEW v1 AS SELECT 1;
--#
-- source: t/commit.test:484
UPDATE t1 SET a= 3;
--#
-- source: t/commit.test:489
INSERT INTO temp_t2 VALUES (1), (2);
--#
-- source: t/commit.test:490
UPDATE temp_t2 SET a= 3;
--#
-- source: t/commit.test:491
DELETE FROM temp_t2;
--#
-- source: t/commit.test:495
SELECT * FROM temp_t2;
--#
-- source: t/commit.test:517
CREATE FUNCTION f1() RETURNS INT
BEGIN
  DELETE FROM t1;
  RETURN 1;
END|

CREATE FUNCTION f2() RETURNS INT
BEGIN
  DELETE FROM temp_t2;
  RETURN 1;
END|
delimiter ;|

CREATE PROCEDURE p1() DELETE FROM t1;
CREATE PROCEDURE p2() DELETE FROM temp_t2;

START TRANSACTION READ ONLY;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
SELECT f1();
SELECT f2();
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
CALL p1();
CALL p2();
COMMIT;

DROP FUNCTION f1;
DROP FUNCTION f2;
DROP PROCEDURE p1;
DROP PROCEDURE p2;

--echo 
CREATE VIEW v1 AS SELECT a FROM t1;


START TRANSACTION READ ONLY;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
INSERT INTO v1 VALUES (1), (2);
SELECT * FROM v1;
COMMIT;

DROP VIEW v1;

--echo 
SET SESSION TRANSACTION READ ONLY;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
LOCK TABLE t1 WRITE;

LOCK TABLE t1 READ;
UNLOCK TABLES;



SET SESSION TRANSACTION READ WRITE;
DROP TABLE temp_t2, t1;

--echo 
--echo 

CREATE TABLE t1(a INT);

SET SESSION TRANSACTION READ ONLY;
START TRANSACTION;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;
START TRANSACTION READ WRITE;
DELETE FROM t1;
COMMIT;

SET SESSION TRANSACTION READ WRITE;
SET TRANSACTION READ ONLY;
START TRANSACTION;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;
START TRANSACTION READ WRITE;
DELETE FROM t1;
COMMIT;

START TRANSACTION READ ONLY;
SELECT * FROM t1;
COMMIT AND CHAIN;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;

START TRANSACTION READ ONLY;
SELECT * FROM t1;
ROLLBACK AND CHAIN;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
COMMIT;

DROP TABLE t1;

--echo 
--echo 
--echo 

SET @only= 1;

CREATE TABLE t1 (only INT);
INSERT INTO t1 (only) values (1);
SELECT only FROM t1 WHERE only = 1;
DROP TABLE t1;

DELIMITER;
--#
-- source: t/commit.test:624
CREATE PROCEDURE p1()
BEGIN
  DECLARE only INT DEFAULT 1;
END|
DELIMITER ;|

CALL p1();

DROP PROCEDURE p1;

--echo 
--echo 

CREATE TABLE t1(a INT);

SET TRANSACTION READ ONLY;
XA START 'test1';
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
INSERT INTO t1 VALUES (1);
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
UPDATE t1 SET a=2;
--error ER_CANT_EXECUTE_IN_READ_ONLY_TRANSACTION
DELETE FROM t1;
XA END 'test1';
XA PREPARE 'test1';
XA COMMIT 'test1';

DROP TABLE t1;

--echo 
--echo 

CREATE PROCEDURE p1() SET SESSION TRANSACTION READ ONLY;
CALL p1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION READ WRITE;
DROP PROCEDURE p1;

CREATE PROCEDURE p1() SET SESSION TRANSACTION READ ONLY,
                                              ISOLATION LEVEL SERIALIZABLE;
CALL p1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION READ WRITE, ISOLATION LEVEL REPEATABLE READ;
DROP PROCEDURE p1;

delimiter;
--#
-- source: t/commit.test:670
CREATE FUNCTION f1() RETURNS INT
BEGIN
  SET SESSION TRANSACTION READ ONLY;
  RETURN 1;
END|
delimiter ;|

SELECT f1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION READ WRITE;
DROP FUNCTION f1;

delimiter;
--#
-- source: t/commit.test:683
CREATE FUNCTION f1() RETURNS INT
BEGIN
  SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE, READ ONLY;
  RETURN 1;
END|
delimiter ;|

SELECT f1();
SELECT @@transaction_read_only;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ, READ WRITE;
DROP FUNCTION f1;

--echo 
--echo 

SELECT @@autocommit;
CREATE TABLE t1(a INT) engine=InnoDB;

SET TRANSACTION READ ONLY;
SELECT * FROM t1;
--echo 
INSERT INTO t1 VALUES (1);

DROP TABLE t1;
--#
-- source: t/compare.test:9
CREATE TABLE t1 (id CHAR(12) not null, PRIMARY KEY (id));
--#
-- source: t/compare.test:10
insert into t1 values ('000000000001'),('000000000002');
--#
-- source: t/compare.test:12
explain select * from t1 where id=000000000001;
--#
-- source: t/compare.test:13
select * from t1 where id=000000000001;
--#
-- source: t/compare.test:14
delete from t1 where id=000000000002;
--#
-- source: t/compare.test:25
SELECT 'a' = 'a ';
--#
-- source: t/compare.test:26
SELECT 'a\0' < 'a';
--#
-- source: t/compare.test:27
SELECT 'a\0' < 'a ';
--#
-- source: t/compare.test:28
SELECT 'a\t' < 'a';
--#
-- source: t/compare.test:29
SELECT 'a\t' < 'a ';
--#
-- source: t/compare.test:31
CREATE TABLE t1 (a char(10) not null) charset latin1;
--#
-- source: t/compare.test:32
INSERT INTO t1 VALUES ('a'),('a\0'),('a\t'),('a ');
--#
-- source: t/compare.test:33
SELECT hex(a),STRCMP(a,'a'), STRCMP(a,'a ') FROM t1;
--#
-- source: t/compare.test:38
SELECT CHAR(31) = '', '' = CHAR(31);
--#
-- source: t/compare.test:40
SELECT CHAR(30) = '', '' = CHAR(30);
--#
-- source: t/compare.test:47
create table t1 (a tinyint(1),b binary(1));
--#
-- source: t/compare.test:48
insert into t1 values (0x01,0x01);
--#
-- source: t/compare.test:49
select * from t1 where a=b;
--#
-- source: t/compare.test:50
select * from t1 where a=b and b=0x01;
--#
-- source: t/compare.test:58
CREATE TABLE  t1 (b int(2) zerofill, c int(2) zerofill);
--#
-- source: t/compare.test:59
INSERT INTO t1 (b,c) VALUES (1,2), (1,1), (2,2);
--#
-- source: t/compare.test:61
SELECT CONCAT(b,c), CONCAT(b,c) = '0101' FROM t1;
--#
-- source: t/compare.test:65
EXPLAIN SELECT b,c FROM t1 WHERE b = 1 AND CONCAT(b,c) = '0101';
--#
-- source: t/compare.test:66
SELECT b,c FROM t1 WHERE b = 1 AND CONCAT(b,c) = '0101';
--#
-- source: t/compare.test:68
CREATE TABLE t2 (a int);
--#
-- source: t/compare.test:69
INSERT INTO t2 VALUES (1),(2);
--#
-- source: t/compare.test:71
SELECT a, 
  (SELECT COUNT(*) FROM t1 
   WHERE b = t2.a AND CONCAT(b,c) = CONCAT('0',t2.a,'01')) x 
FROM t2 ORDER BY a;
--#
-- source: t/compare.test:79
EXPLAIN 
SELECT a, 
  (SELECT COUNT(*) FROM t1 
   WHERE b = t2.a AND CONCAT(b,c) = CONCAT('0',t2.a,'01')) x 
FROM t2 ORDER BY a;
--#
-- source: t/compare.test:91
CREATE TABLE t1 (a TIMESTAMP);
--#
-- source: t/compare.test:92
INSERT INTO t1 VALUES (NOW()),(NOW()),(NOW());
--#
-- source: t/compare.test:93
SELECT * FROM t1 WHERE a > '2008-01-01' AND a = '0000-00-00';
--#
-- source: t/compare.test:102
CREATE TABLE t1(a INT ZEROFILL);
--#
-- source: t/compare.test:103
SELECT 1 FROM t1 WHERE t1.a IN (1, t1.a) AND t1.a=2;
--#
-- source: t/compare.test:111
CREATE TABLE t1(a CHAR(10) CHARACTER SET utf32 COLLATE utf32_bin);
--#
-- source: t/compare.test:112
INSERT INTO t1 VALUES('a'),('b'),('c');
--#
-- source: t/compare.test:113
SELECT ROW('1', '1') > ROW(a, '1') FROM t1;
--#
-- source: t/compare.test:114
SELECT ROW(a, '1') > ROW('1', '1') FROM t1;
--#
-- source: t/compare.test:122
CREATE TABLE t1(
  firstname CHAR(20),
  lastname CHAR(20)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/compare.test:127
INSERT INTO t1 VALUES("john","doe"), ("John","Doe");
--#
-- source: t/compare.test:130
SELECT * FROM t1 WHERE firstname = 'john';
--#
-- source: t/compare.test:131
SELECT * FROM t1 WHERE firstname = 'john' COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/compare.test:133
SELECT * FROM t1 WHERE firstname = 'john' COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/compare.test:134
SELECT * FROM t1
WHERE firstname = 'john' COLLATE utf8mb4_0900_ai_ci AND
      firstname = 'john' COLLATE utf8mb4_0900_as_cs;
--#
-- source: t/compare.test:137
SELECT * FROM t1
WHERE firstname = 'john' COLLATE utf8mb4_0900_as_cs AND
      firstname = 'john' COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/compare.test:144
CREATE TABLE t(a DECIMAL(30,0));
--#
-- source: t/compare.test:145
INSERT INTO t VALUES(0);
--#
-- source: t/compare.test:148
SELECT @maxint;
--#
-- source: t/compare.test:151
SELECT * FROM t WHERE a < @maxint;
--#
-- source: t/compare.test:152
SELECT * FROM t WHERE a < 18446744073709551615;
--#
-- source: t/compare.test:153
SELECT * FROM t WHERE 0 < 18446744073709551615;
--#
-- source: t/compare.test:154
SELECT * FROM t WHERE 0 < @maxint;
--#
-- source: t/compare.test:162
CREATE TABLE t(i INT, x VARCHAR(1));
--#
-- source: t/compare.test:166
SELECT t1.i, HEX(t1.x), t2.i, HEX(t2.x) FROM t AS t1, t AS t2
WHERE t1.x = t2.x and t1.i < t2.x;
--#
-- source: t/component-upgrade.test:21
DROP TABLE mysql.component;
--#
-- source: t/component-upgrade.test:40
SELECT COUNT(*) FROM mysql.component;
--#
-- source: t/component_backup_lock_service.test:10
SELECT object_type, object_schema, object_name, lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks WHERE object_type = 'BACKUP LOCK';
--#
-- source: t/component_backup_lock_service.test:21
SELECT object_schema, object_name, lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks WHERE object_type = 'BACKUP LOCK';
--#
-- source: t/component_backup_lock_service.test:30
SELECT lock_type, lock_duration, lock_status
FROM performance_schema.metadata_locks
WHERE object_type = 'BACKUP LOCK' AND lock_type = 'SHARED';
--#
-- source: t/component_file_service.test:5
SELECT test_mysql_file_run_test();
--#
-- source: t/component_init_then_register.test:12
SELECT COUNT(component_urn) FROM mysql.component WHERE component_urn = 'file://component_test_component_init_then_register';
--#
-- source: t/component_init_then_register.test:20
SELECT * from mysql.component;
--#
-- source: t/component_set.test:42
SELECT @@global.validate_password.length;
--#
-- source: t/component_set.test:59
SELECT @@global.validate_password.length = @@global.max_connections;
--#
-- source: t/component_set.test:113
SELECT @@global.validate_password.check_user_name;
--#
-- source: t/component_set.test:159
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME='validate_password.length';
--#
-- source: t/component_set.test:167
SELECT VARIABLE_VALUE FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME LIKE 'validate_password.%' ORDER BY 1;
--#
-- source: t/component_set.test:178
SELECT @@global.validate_password.number_count;
--#
-- source: t/compression.test:11
SELECT @@global.protocol_compression_algorithms;
--#
-- source: t/compression.test:77
select * from performance_schema.session_status where variable_name like 'COMPRESSION%' order by 1;
--#
-- source: t/compression.test:312
CREATE TABLE t1(a LONGTEXT);
--#
-- source: t/compression.test:313
INSERT INTO t1 VALUES (REPEAT('1',200));
--#
-- source: t/compression.test:314
INSERT INTO t1 VALUES (REPEAT('2', 1800));
--#
-- source: t/compression.test:320
SELECT COUNT(*) FROM wl12475.t1;
--#
-- source: t/compression.test:365
CREATE TABLE wl13292.t1(a INT);
--#
-- source: t/compression.test:366
INSERT INTO wl13292.t1 VALUES (1);
--#
-- source: t/condition_filter.test:8
CREATE TABLE t0 (
  i0 INTEGER NOT NULL
);
--#
-- source: t/condition_filter.test:12
INSERT INTO t0 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/condition_filter.test:14
CREATE TABLE t1 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  INDEX k1 (i1)
) ENGINE=InnoDB;
--#
-- source: t/condition_filter.test:21
INSERT INTO t1
SELECT a0.i0 + 10*a1.i0 + 100*a2.i0,
       (a0.i0 + 10*a1.i0 + 100*a2.i0) % 50,
       a0.i0 + 10*a1.i0 + 100*a2.i0
FROM t0 AS a0, t0 AS a1, t0 AS a2;
--#
-- source: t/condition_filter.test:27
CREATE TABLE t2 (
  pk INTEGER PRIMARY KEY,
  i1 INTEGER NOT NULL,
  i2 INTEGER NOT NULL,
  INDEX k1 (i1)
) ENGINE=InnoDB;
--#
-- source: t/condition_filter.test:34
INSERT INTO t2
SELECT a0.i0 + 10*a1.i0 + 100*a2.i0,
       (a0.i0 + 10*a1.i0 + 100*a2.i0) % 500,
       a0.i0 + 10*a1.i0 + 100*a2.i0
FROM t0 AS a0, t0 AS a1, t0 AS a2;
--#
-- source: t/condition_filter.test:43
SELECT *
FROM t1 JOIN t2 ON t1.i1=t2.i1
WHERE t2.i2 > 3
ORDER BY t1.i1 LIMIT 20;
--#
-- source: t/condition_filter.test:59
DROP TABLE t0, t1, t2;
--#
-- source: t/condition_filter.test:67
CREATE TABLE t2(a INT);
--#
-- source: t/condition_filter.test:68
INSERT INTO t1 VALUES (1),(2),(3),(4);
--#
-- source: t/condition_filter.test:75
SELECT t1.a, t2.a FROM t1 JOIN t2
  ON t1.a+t2.a = (SELECT COUNT(*) FROM t1);
--#
-- source: t/condition_filter.test:79
SELECT a + (SELECT SUM(a) + (SELECT COUNT(a) FROM t1) FROM t1) AS cnt
  FROM t2;
--#
-- source: t/condition_filter.test:81
SELECT TRACE NOT RLIKE '"final_filtering_effect": 1' AS OK
  FROM INFORMATION_SCHEMA.OPTIMIZER_TRACE;
--#
-- source: t/condition_filter.test:93
CREATE TABLE t1 (a INT);
--#
-- source: t/condition_filter.test:95
CREATE TABLE t2 (b INT);
--#
-- source: t/condition_filter.test:96
INSERT INTO t2 VALUES (1), (2), (3);
--#
-- source: t/condition_filter.test:98
SELECT * FROM t1 WHERE a IN (SELECT * FROM (
    SELECT b FROM t2 ORDER BY b LIMIT 2) x where b > 1);
--#
-- source: t/conflicting_variables_plugin.test:14
SELECT @@sql_mode2;
--#
-- source: t/connect.test:90
create table t1 (id integer not null auto_increment primary key);
--#
-- source: t/connect.test:91
create temporary table t2(id integer not null auto_increment primary key);
--#
-- source: t/connect.test:93
delete from t1 where id like @id;
--#
-- source: t/connect.test:101
SELECT COUNT(*) = 0
  FROM information_schema.processlist
  WHERE  id = '$connection_id';
--#
-- source: t/connect.test:128
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE user = 'event_scheduler' AND command = 'Daemon';
--#
-- source: t/connect.test:184
SELECT user FROM information_schema.processlist ORDER BY id;
--#
-- source: t/connect.test:204
SELECT COUNT(*) = 1
  FROM information_schema.processlist
  WHERE db = 'test';
--#
-- source: t/connect.test:265
SELECT password_expired FROM mysql.user 
  WHERE user='must_change' and host = 'localhost';
--#
-- source: t/connect.test:269
CREATE TABLE t1 (A INT);
--#
-- source: t/connect.test:275
UPDATE mysql.user SET password_expired='Y'
  WHERE user='must_change' and host = 'localhost';
--#
-- source: t/connect.test:284
SELECT last_t1();
--#
-- source: t/connection_compression_zstd.test:19
CREATE TABLE t1 (
 id int,
 c2 int,
 c3 varchar(20),
 c4 varchar(20),
 c5 int,
 c6 int,
 c7 varchar(20),
 c8 varchar(20),
 c9 varchar(20),
 c10 int,
 c11 double,
 c12 varchar(20),
 c13 varchar(20),
 c14 double,
 c15 varchar(20),
 c16 int,
 c17 varchar(20)
) ENGINE = InnoDB;
--#
-- source: t/consistent_snapshot.test:20
CREATE TABLE t1 (a INT) ENGINE=innodb;
--#
-- source: t/const_folding.test:325
CREATE TABLE t(u TINYINT UNSIGNED);
--#
-- source: t/const_folding.test:326
INSERT INTO t VALUES (0), (3), (255), (NULL);
--#
-- source: t/const_folding.test:329
SELECT * FROM t WHERE u=256 IS NOT NULL;
--#
-- source: t/const_folding.test:330
SELECT * FROM t WHERE u=256 IS NULL;
--#
-- source: t/const_folding.test:331
SELECT * FROM t WHERE u=256 IS UNKNOWN;
--#
-- source: t/const_folding.test:332
SELECT * FROM t WHERE ABS(u=256)=0;
--#
-- source: t/const_folding.test:333
SELECT * FROM t WHERE u=256;
--#
-- source: t/const_folding.test:335
EXPLAIN SELECT * FROM t WHERE u=256 IS NOT NULL;
--#
-- source: t/const_folding.test:336
EXPLAIN SELECT * FROM t WHERE u=256 IS NULL;
--#
-- source: t/const_folding.test:337
EXPLAIN SELECT * FROM t WHERE u=256 IS UNKNOWN;
--#
-- source: t/const_folding.test:338
EXPLAIN SELECT * FROM t WHERE ABS(u=256)=0;
--#
-- source: t/const_folding.test:339
EXPLAIN SELECT * FROM t WHERE u=256;
--#
-- source: t/const_folding.test:342
CREATE TABLE t(u TINYINT UNSIGNED NOT NULL);
--#
-- source: t/const_folding.test:343
INSERT INTO t VALUES (0), (3), (255);
--#
-- source: t/const_folding.test:364
CREATE TABLE t1(i TINYINT);
--#
-- source: t/const_folding.test:365
CREATE TABLE t2(i INT);
--#
-- source: t/const_folding.test:366
CREATE TABLE t3(i INT);
--#
-- source: t/const_folding.test:369
INSERT INTO t2 VALUES (128);
--#
-- source: t/const_folding.test:370
INSERT INTO t3 VALUES (128);
--#
-- source: t/const_folding.test:383
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:384
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:385
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:386
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:387
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:388
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:397
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t1.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:398
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t1.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:399
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t1.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:400
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:401
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:402
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:411
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t1.i AND t1.i=128;
--#
-- source: t/const_folding.test:412
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t1.i AND t2.i=128;
--#
-- source: t/const_folding.test:413
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t1.i AND t3.i=128;
--#
-- source: t/const_folding.test:414
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:415
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:416
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:425
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t1.i AND t1.i=128;
--#
-- source: t/const_folding.test:426
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t1.i AND t2.i=128;
--#
-- source: t/const_folding.test:427
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t1.i AND t3.i=128;
--#
-- source: t/const_folding.test:428
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:429
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:430
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t3.i=t1.i;
--#
-- source: t/const_folding.test:439
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:440
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:441
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:442
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t3.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:443
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t3.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:444
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t3.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:453
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:454
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:455
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t3.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:456
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t3.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:457
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t3.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:458
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t3.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:467
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:468
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:469
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:470
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t3.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:471
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t3.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:472
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t3.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:481
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:482
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:483
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=t1.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:484
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t3.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:485
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t3.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:486
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t3.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:495
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:496
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:497
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:498
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:499
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:500
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:509
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t2.i AND t1.i=128;
--#
-- source: t/const_folding.test:510
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t2.i AND t2.i=128;
--#
-- source: t/const_folding.test:511
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t3.i=t2.i AND t3.i=128;
--#
-- source: t/const_folding.test:512
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:513
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:514
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t3.i=t2.i;
--#
-- source: t/const_folding.test:523
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:524
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:525
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:526
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t2.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:527
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t2.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:528
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t2.i=t1.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:537
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t2.i=t3.i AND t1.i=128;
--#
-- source: t/const_folding.test:538
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t2.i=t3.i AND t2.i=128;
--#
-- source: t/const_folding.test:539
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t2.i=t3.i AND t3.i=128;
--#
-- source: t/const_folding.test:540
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=128 AND t1.i=t2.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:541
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=128 AND t1.i=t2.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:542
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t3.i=128 AND t1.i=t2.i AND t2.i=t3.i;
--#
-- source: t/const_folding.test:548
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t1.i=t2.i AND t1.i=t3.i;
--#
-- source: t/const_folding.test:549
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t1.i <> 4294967296;
--#
-- source: t/const_folding.test:550
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t2.i <> 4294967296;
--#
-- source: t/const_folding.test:551
EXPLAIN SELECT * FROM t1,t2,t3 WHERE t2.i=t1.i AND t2.i=t3.i AND t3.i <> 4294967296;
--#
-- source: t/const_folding.test:587
CREATE TABLE t(i INT NOT NULL);
--#
-- source: t/const_folding.test:588
EXPLAIN SELECT * FROM t WHERE i IS NOT NULL;
--#
-- source: t/const_folding.test:589
SELECT * FROM t WHERE i IS NOT NULL;
--#
-- source: t/const_folding.test:591
INSERT INTO t VALUES (3), (4);
--#
-- source: t/const_folding.test:595
EXPLAIN SELECT * FROM t WHERE ABS(i IS NOT NULL);
--#
-- source: t/const_folding.test:603
CREATE TABLE t(i TINYINT NOT NULL);
--#
-- source: t/const_folding.test:605
INSERT INTO t VALUES (10),(100),(1),(0);
--#
-- source: t/const_folding.test:612
CREATE TABLE t(i TINYINT);
--#
-- source: t/const_folding.test:613
INSERT INTO t VALUES (10),(100),(1),(0),(NULL);
--#
-- source: t/const_folding.test:633
CREATE TABLE t(d DECIMAL(65,0));
--#
-- source: t/const_folding.test:634
EXPLAIN SELECT d FROM t WHERE d <  45.34e306;
--#
-- source: t/const_folding.test:635
EXPLAIN SELECT d FROM t WHERE d =  45.34e306;
--#
-- source: t/const_folding.test:636
EXPLAIN SELECT d FROM t WHERE d != 45.34e306;
--#
-- source: t/const_folding.test:637
EXPLAIN SELECT d FROM t WHERE d >  45.34e306;
--#
-- source: t/const_folding.test:638
EXPLAIN SELECT d FROM t WHERE d <  -45.34e306;
--#
-- source: t/const_folding.test:639
EXPLAIN SELECT d FROM t WHERE d =  -45.34e306;
--#
-- source: t/const_folding.test:640
EXPLAIN SELECT d FROM t WHERE d != -45.34e306;
--#
-- source: t/const_folding.test:641
EXPLAIN SELECT d FROM t WHERE d >  -45.34e306;
--#
-- source: t/const_folding.test:642
EXPLAIN SELECT d FROM t WHERE d <  45.34e-306;
--#
-- source: t/const_folding.test:643
EXPLAIN SELECT d FROM t WHERE d =  45.34e-306;
--#
-- source: t/const_folding.test:644
EXPLAIN SELECT d FROM t WHERE d != 45.34e-306;
--#
-- source: t/const_folding.test:645
EXPLAIN SELECT d FROM t WHERE d >  45.34e-306;
--#
-- source: t/const_folding.test:646
EXPLAIN SELECT d FROM t WHERE d <  -45.34e-306;
--#
-- source: t/const_folding.test:647
EXPLAIN SELECT d FROM t WHERE d =  -45.34e-306;
--#
-- source: t/const_folding.test:648
EXPLAIN SELECT d FROM t WHERE d != -45.34e-306;
--#
-- source: t/const_folding.test:649
EXPLAIN SELECT d FROM t WHERE d >  -45.34e-306;
--#
-- source: t/const_folding.test:1039
CREATE TABLE t(t TIME);
--#
-- source: t/const_folding.test:1040
INSERT INTO t VALUES ('18:00:00');
--#
-- source: t/const_folding.test:1042
SELECT * FROM t WHERE t = '18:00:00';
--#
-- source: t/const_folding.test:1043
SELECT * FROM t WHERE t = '18:00:00.001';
--#
-- source: t/const_folding.test:1044
SELECT * FROM t WHERE t = 180000;
--#
-- source: t/const_folding.test:1045
SELECT * FROM t WHERE t = 180000.001;
--#
-- source: t/const_folding.test:1046
SELECT * FROM t WHERE t = 'abra cadabra';
--#
-- source: t/const_folding.test:1050
EXPLAIN SELECT * FROM t WHERE t = '18:00:00';
--#
-- source: t/const_folding.test:1051
EXPLAIN SELECT * FROM t WHERE t = '18:00:00.001';
--#
-- source: t/const_folding.test:1052
EXPLAIN SELECT * FROM t WHERE t = 180000;
--#
-- source: t/const_folding.test:1053
EXPLAIN SELECT * FROM t WHERE t = 180000.001;
--#
-- source: t/const_folding.test:1055
EXPLAIN SELECT * FROM t WHERE t = 'abra cadabra';
--#
-- source: t/const_folding.test:1059
EXPLAIN SELECT * FROM t WHERE t = 3.14E44;
--#
-- source: t/const_folding.test:1060
EXPLAIN SELECT * FROM t WHERE t = 30000000000000000.3567;
--#
-- source: t/const_folding.test:1067
CREATE TABLE t(i TINYINT NOT NULL, j TINYINT NOT NULL);
--#
-- source: t/const_folding.test:1068
INSERT INTO t VALUES (1,1), (1,2), (2,1), (2,2);
--#
-- source: t/const_folding.test:1071
SELECT SUM(i) s, j FROM t WHERE j != 128 GROUP BY j;
--#
-- source: t/const_folding.test:1072
EXPLAIN SELECT SUM(i) s, j FROM t WHERE j != 128 GROUP BY j;
--#
-- source: t/const_folding.test:1073
SELECT SUM(i) s, j FROM t  WHERE j != 128 GROUP BY j WITH ROLLUP;
--#
-- source: t/const_folding.test:1074
EXPLAIN SELECT SUM(i) s, j FROM t  WHERE j != 128 GROUP BY j WITH ROLLUP;
--#
-- source: t/const_folding.test:1075
SELECT SUM(i) s, j FROM t GROUP BY j HAVING j != 128;
--#
-- source: t/const_folding.test:1076
EXPLAIN SELECT SUM(i) s, j FROM t GROUP BY j HAVING j != 128;
--#
-- source: t/const_folding.test:1079
SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j != 128;
--#
-- source: t/const_folding.test:1080
EXPLAIN SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j != 128;
--#
-- source: t/const_folding.test:1081
SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j IS NOT NULL;
--#
-- source: t/const_folding.test:1082
EXPLAIN SELECT SUM(i) s, j FROM t GROUP BY j WITH ROLLUP HAVING j IS NOT NULL;
--#
-- source: t/const_folding.test:1089
CREATE TABLE a(col_int INT, col_date DATE);
--#
-- source: t/const_folding.test:1090
SELECT col_date FROM a WHERE
   (NULL, NULL) IN (SELECT col_date, col_date FROM a) OR
   (col_int <> 'C') ;
--#
-- source: t/const_folding.test:1093
DROP TABLE a;
--#
-- source: t/const_folding.test:1098
CREATE TABLE t11 (col_time TIME);
--#
-- source: t/const_folding.test:1099
INSERT INTO t11 VALUES('11:00:00');
--#
-- source: t/const_folding.test:1115
DROP TABLE t11;
--#
-- source: t/const_folding.test:1120
CREATE TABLE t1(d DOUBLE);
--#
-- source: t/const_folding.test:1121
INSERT INTO t1 VALUES (3.3);
--#
-- source: t/const_folding.test:1122
CREATE TABLE t2 (ts TIMESTAMP);
--#
-- source: t/const_folding.test:1123
INSERT INTO t2 VALUES ('2018-09-15 11:00:25.00');
--#
-- source: t/const_folding.test:1126
WITH RECURSIVE
  cte1 AS ( SELECT ts AS a1 FROM t2 ),
  cte2 AS ( SELECT LAST_DAY(18446744073709551615+1) AS a2 FROM t1 )
SELECT * FROM cte1, cte2 WHERE cte1.a1 <> cte2.a2;
--#
-- source: t/const_folding.test:1136
CREATE TABLE t(c DECIMAL(9,3));
--#
-- source: t/const_folding.test:1137
SELECT * FROM t WHERE c <=> 8106.000000;
--#
-- source: t/const_folding.test:1138
EXPLAIN SELECT * from t WHERE c <=> 8106.000000;
--#
-- source: t/const_folding.test:1144
CREATE TABLE t0(c0 TINYINT);
--#
-- source: t/const_folding.test:1145
INSERT INTO t0(c0) VALUES(NULL);
--#
-- source: t/const_folding.test:1146
SELECT * FROM t0 WHERE NOT(t0.c0 <=> 2035382037);
--#
-- source: t/const_folding.test:1147
SELECT * FROM t0 WHERE t0.c0 <=> 2035382037;
--#
-- source: t/const_folding.test:1153
CREATE TABLE t0(c0 INT);
--#
-- source: t/const_folding.test:1154
INSERT INTO t0(c0) VALUES (0);
--#
-- source: t/const_folding.test:1155
SELECT * FROM t0 WHERE 0.9 > t0.c0;
--#
-- source: t/const_folding.test:1161
CREATE TABLE t0 (c0 BIGINT);
--#
-- source: t/const_folding.test:1182
CREATE TABLE t0(c0 DECIMAL);
--#
-- source: t/const_folding.test:1183
INSERT INTO t0 VALUES (0);
--#
-- source: t/const_folding.test:1186
SELECT t0.c0 FROM t0 WHERE t0.c0 <= -0.8;
--#
-- source: t/const_folding.test:1191
SELECT (t0.c0 <= -0.8) AS flag FROM t0;
--#
-- source: t/const_folding.test:1199
CREATE TABLE decimal_test (id BIGINT AUTO_INCREMENT NOT NULL PRIMARY KEY,
                           decval DECIMAL (12, 2) NOT NULL);
--#
-- source: t/const_folding.test:1201
INSERT INTO decimal_test (decval) VALUES (0), (-0.01), (-0.02), (-0.03);
--#
-- source: t/const_folding.test:1202
SELECT * FROM decimal_test WHERE decval < -0.001;
--#
-- source: t/const_folding.test:1203
DROP TABLE decimal_test;
--#
-- source: t/constraints.test:12
create table t1 (a int check (a>0));
--#
-- source: t/constraints.test:17
create table t1 (a int, b int, check (a>b));
--#
-- source: t/constraints.test:18
insert into t1 values (1,0);
--#
-- source: t/constraints.test:20
insert into t1 values (0,1);
--#
-- source: t/constraints.test:22
create table t1 (a int ,b int, constraint abc check (a>b));
--#
-- source: t/constraints.test:27
create table t1 (a int null);
--#
-- source: t/constraints.test:28
insert into t1 values (1),(NULL);
--#
-- source: t/constraints.test:47
drop table if exists t_illegal;
--#
-- source: t/constraints.test:51
create table t_illegal (a int, b int, check a>b);
--#
-- source: t/constraints.test:54
create table t_illegal (a int, b int, constraint abc check a>b);
--#
-- source: t/constraints.test:64
drop table if exists t_11714;
--#
-- source: t/constraints.test:67
create table t_11714(a int, b int);
--#
-- source: t/constraints.test:70
alter table t_11714 add constraint cons1;
--#
-- source: t/constraints.test:72
drop table t_11714;
--#
-- source: t/constraints.test:78
CREATE TABLE t_illegal (col_1 INT CHECK something (whatever));
--#
-- source: t/constraints.test:81
CREATE TABLE t_illegal (col_1 INT CHECK something);
--#
-- source: t/constraints.test:89
CREATE TABLE t1 (f1 INT, f2 INT);
--#
-- source: t/constraints.test:90
CREATE TABLE t2 (f1 INT PRIMARY KEY);
--#
-- source: t/constraints.test:96
ALTER TABLE t1 DROP CONSTRAINT;
--#
-- source: t/constraints.test:217
CREATE TABLE t3 (col1 INT, col2 INT GENERATED ALWAYS AS (col1) STORED);
--#
-- source: t/constraints.test:237
DROP TABLE tmp;
--#
-- source: t/constraints.test:272
ALTER TABLE t1 ADD COLUMN f3 INT GENERATED ALWAYS AS (f1) STORED;
--#
-- source: t/constraints.test:278
CREATE PROCEDURE test_drop_constraint()
BEGIN
  ALTER TABLE t1 ADD CONSTRAINT constraint_name UNIQUE(f2);
  call drop_constraint_proc();

  ALTER TABLE t1 ADD UNIQUE INDEX constraint_name (((COS(f3))) DESC);
  call drop_constraint_proc();

  ALTER TABLE t1 ADD CONSTRAINT constraint_name CHECK (f2 > 0);
  call drop_constraint_proc();

  ALTER TABLE t1 ADD CONSTRAINT constraint_name FOREIGN KEY (f1) REFERENCES t2(f1);
  call drop_constraint_proc();
END$
DELIMITER ;$

--echo 
--echo 
CALL test_drop_constraint();

DROP PROCEDURE drop_constraint_proc;
DROP PROCEDURE test_drop_constraint;
ALTER TABLE t1 DROP COLUMN f3;

--echo 
--echo 
--echo 
PREPARE drop_constraint_stmt FROM
  'ALTER TABLE t1 DROP CONSTRAINT `primary`,
                  DROP CONSTRAINT f2_unique,
                  DROP CONSTRAINT fk,
                  DROP CONSTRAINT f2_check';

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

EXECUTE drop_constraint_stmt;

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_check UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_unique CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--echo 
--echo 
EXECUTE drop_constraint_stmt;

SHOW CREATE TABLE t1;
DROP PREPARE drop_constraint_stmt;


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--error ER_PARSE_ERROR
ALTER TABLE t1 ALTER CONSTRAINT;
--error ER_PARSE_ERROR
ALTER TABLE t1 ALTER CONSTRAINT unknown NOT;

--echo 
--echo 
--echo 
--echo 
--error ER_CONSTRAINT_NOT_FOUND
ALTER TABLE t1 ALTER CONSTRAINT unknown ENFORCED;
ALTER TABLE t1 ADD CONSTRAINT f2_check CHECK (f2 > 0);
--error ER_CONSTRAINT_NOT_FOUND
ALTER TABLE t1 ALTER CONSTRAINT unknown ENFORCED;
ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED;
ALTER TABLE t1 DROP CONSTRAINT f2_check;

--echo 
--echo 
--echo 
ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT name2 UNIQUE (f1),
               ADD CONSTRAINT `primary` FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT name2 CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--error ER_MULTIPLE_CONSTRAINTS_WITH_SAME_NAME
ALTER TABLE t1 ALTER CONSTRAINT name2 NOT ENFORCED;

ALTER TABLE t1 DROP PRIMARY KEY,
               DROP INDEX name2,
               DROP FOREIGN KEY `primary`,
               DROP CHECK name2;
SHOW CREATE TABLE t1;

--echo 
--echo 
--echo 
ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE (f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
ALTER TABLE t1 ALTER CONSTRAINT `primary` NOT ENFORCED;

--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
ALTER TABLE t1 ALTER CONSTRAINT f2_unique NOT ENFORCED;

--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
ALTER TABLE t1 ALTER CONSTRAINT fk NOT ENFORCED;

--echo 
--echo 
--echo 
ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED;
SHOW CREATE TABLE t1;

ALTER TABLE t1 DROP CONSTRAINT `primary`,
	       DROP CONSTRAINT f2_unique,
	       DROP CONSTRAINT fk,
	       DROP CONSTRAINT f2_check;
SHOW CREATE TABLE t1;

--echo 
--echo 
--echo 
--echo 
ALTER TABLE t1 ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

ALTER TABLE t1 ALTER CHECK f2_check NOT ENFORCED, ALTER CHECK f2_check ENFORCED;
SHOW CREATE TABLE t1;

ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED, ALTER CONSTRAINT f2_check ENFORCED;
SHOW CREATE TABLE t1;

ALTER TABLE t1 ALTER CHECK f2_check NOT ENFORCED, ALTER CONSTRAINT f2_check ENFORCED;
SHOW CREATE TABLE t1;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--error ER_CHECK_CONSTRAINT_NOT_FOUND
ALTER TABLE t1 DROP CONSTRAINT f2_check, ALTER CONSTRAINT f2_check NOT ENFORCED;
ALTER TABLE t1 DROP CONSTRAINT f2_check;

--echo 
--echo 
--echo 
--echo 
CREATE PROCEDURE drop_constraint_proc()
  ALTER TABLE t1 DROP CONSTRAINT `primary`,
                 DROP CONSTRAINT f2_unique,
                 DROP CONSTRAINT fk,
                 DROP CONSTRAINT f2_check;

CREATE PROCEDURE alter_constraint_proc()
  ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED;

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

CALL alter_constraint_proc();
CALL drop_constraint_proc();

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_check UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_unique CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--echo 
--echo 
--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
CALL alter_constraint_proc();
CALL drop_constraint_proc();

SHOW CREATE TABLE t1;
DROP PROCEDURE alter_constraint_proc;
DROP PROCEDURE drop_constraint_proc;

--echo 
--echo 
--echo 
ALTER TABLE t1 ADD COLUMN f3 INT GENERATED ALWAYS AS (f1) STORED;

CREATE PROCEDURE alter_constraint_proc()
  ALTER TABLE t1 ALTER CONSTRAINT constraint_name NOT ENFORCED;

DELIMITER;
--#
-- source: t/constraints.test:479
CREATE PROCEDURE test_alter_constraint()
BEGIN
  DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    SELECT "Error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED is reported."
    AS error_message;

  ALTER TABLE t1 ADD CONSTRAINT constraint_name UNIQUE(f2);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name,
                 ADD UNIQUE INDEX constraint_name (((COS(f3))) DESC);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name,
                 ADD CONSTRAINT constraint_name FOREIGN KEY (f1) REFERENCES t2(f1);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name,
                 ADD CONSTRAINT constraint_name CHECK (f2 > 0);
  call alter_constraint_proc();

  ALTER TABLE t1 DROP CONSTRAINT constraint_name;
END;
$
DELIMITER ;$

--echo 
--echo 
CALL test_alter_constraint();

DROP PROCEDURE alter_constraint_proc;
DROP PROCEDURE test_alter_constraint;
ALTER TABLE t1 DROP COLUMN f3;

--echo 
--echo 
--echo 
--echo 
PREPARE drop_constraint_stmt FROM
  'ALTER TABLE t1 DROP CONSTRAINT `primary`,
                  DROP CONSTRAINT f2_unique,
                  DROP CONSTRAINT fk,
                  DROP CONSTRAINT f2_check';

PREPARE alter_constraint_stmt FROM
  'ALTER TABLE t1 ALTER CONSTRAINT f2_check NOT ENFORCED';

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_unique UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_check CHECK (f2 > 0);
SHOW CREATE TABLE t1;

EXECUTE alter_constraint_stmt;
EXECUTE drop_constraint_stmt;

ALTER TABLE t1 ADD CONSTRAINT PRIMARY KEY (f1),
               ADD CONSTRAINT f2_check UNIQUE(f2),
               ADD CONSTRAINT fk FOREIGN KEY (f1) REFERENCES t2(f1),
               ADD CONSTRAINT f2_unique CHECK (f2 > 0);
SHOW CREATE TABLE t1;

--echo 
--echo 
--error ER_ALTER_CONSTRAINT_ENFORCEMENT_NOT_SUPPORTED
EXECUTE alter_constraint_stmt;
EXECUTE drop_constraint_stmt;

SHOW CREATE TABLE t1;
DROP PREPARE alter_constraint_stmt;
DROP PREPARE drop_constraint_stmt;

--echo 
--echo 
--echo 
CREATE TEMPORARY TABLE tmp (f1 INT, f2 INT,
                            CONSTRAINT PRIMARY KEY (f1),
                            CONSTRAINT f2_unique UNIQUE(f2),
                            CONSTRAINT f2_check CHECK (f2 > 0));
SHOW CREATE TABLE tmp;
ALTER TABLE tmp ALTER CONSTRAINT f2_check NOT ENFORCED;
SHOW CREATE TABLE tmp;
DROP TABLE tmp;


DROP TABLE t1, t2;
--#
-- source: t/count_distinct.test:9
create table t1 (libname varchar(21) not null, city text, primary key (libname));
--#
-- source: t/count_distinct.test:10
create table t2 (isbn varchar(21) not null, author text, title text, primary key (isbn));
--#
-- source: t/count_distinct.test:11
create table t3 (isbn varchar(21) not null, libname varchar(21) not null, quantity int ,primary key (isbn,libname));
--#
-- source: t/count_distinct.test:12
insert into t2 values ('001','Daffy','A duck''s life');
--#
-- source: t/count_distinct.test:13
insert into t2 values ('002','Bugs','A rabbit\'s life');
--#
-- source: t/count_distinct.test:14
insert into t2 values ('003','Cowboy','Life on the range');
--#
-- source: t/count_distinct.test:15
insert into t2 values ('000','Anonymous','Wanna buy this book?');
--#
-- source: t/count_distinct.test:16
insert into t2 values ('004','Best Seller','One Heckuva book');
--#
-- source: t/count_distinct.test:17
insert into t2 values ('005','EveryoneBuys','This very book');
--#
-- source: t/count_distinct.test:18
insert into t2 values ('006','San Fran','It is a san fran lifestyle');
--#
-- source: t/count_distinct.test:19
insert into t2 values ('007','BerkAuthor','Cool.Berkley.the.book');
--#
-- source: t/count_distinct.test:20
insert into t3 values('000','New York Public Libra','1');
--#
-- source: t/count_distinct.test:21
insert into t3 values('001','New York Public Libra','2');
--#
-- source: t/count_distinct.test:22
insert into t3 values('002','New York Public Libra','3');
--#
-- source: t/count_distinct.test:23
insert into t3 values('003','New York Public Libra','4');
--#
-- source: t/count_distinct.test:24
insert into t3 values('004','New York Public Libra','5');
--#
-- source: t/count_distinct.test:25
insert into t3 values('005','New York Public Libra','6');
--#
-- source: t/count_distinct.test:26
insert into t3 values('006','San Fransisco Public','5');
--#
-- source: t/count_distinct.test:27
insert into t3 values('007','Berkeley Public1','3');
--#
-- source: t/count_distinct.test:28
insert into t3 values('007','Berkeley Public2','3');
--#
-- source: t/count_distinct.test:29
insert into t3 values('001','NYC Lib','8');
--#
-- source: t/count_distinct.test:30
insert into t1 values ('New York Public Libra','New York');
--#
-- source: t/count_distinct.test:31
insert into t1 values ('San Fransisco Public','San Fran');
--#
-- source: t/count_distinct.test:32
insert into t1 values ('Berkeley Public1','Berkeley');
--#
-- source: t/count_distinct.test:33
insert into t1 values ('Berkeley Public2','Berkeley');
--#
-- source: t/count_distinct.test:34
insert into t1 values ('NYC Lib','New York');
--#
-- source: t/count_distinct.test:38
select t2.isbn,city,t1.libname,count(t1.libname) as a from t3 left join t1 on t3.libname=t1.libname left join t2 on t3.isbn=t2.isbn group by city,t1.libname;
--#
-- source: t/count_distinct.test:40
select t2.isbn,city,t1.libname,count(distinct t1.libname) as a from t3 left join t1 on t3.libname=t1.libname left join t2 on t3.isbn=t2.isbn group by city having count(distinct t1.libname) > 1;
--#
-- source: t/count_distinct.test:42
select t2.isbn,city,t1.libname,count(distinct t1.libname) as a from t3 left join t1 on t3.libname=t1.libname left join t2 on t3.isbn=t2.isbn group by city having count(distinct concat(t1.libname,'a')) > 1;
--#
-- source: t/count_distinct.test:44
select t2.isbn,city,@bar:=t1.libname,count(distinct t1.libname) as a
       from t3 left join t1 on t3.libname=t1.libname left join t2
       on t3.isbn=t2.isbn group by city having count(distinct
       t1.libname) > 1;
--#
-- source: t/count_distinct.test:53
SELECT @bar;
--#
-- source: t/count_distinct.test:55
select t2.isbn,city,concat(@bar:=t1.libname),count(distinct t1.libname) as a
       from t3 left join t1 on t3.libname=t1.libname left join t2
       on t3.isbn=t2.isbn group by city having count(distinct
       t1.libname) > 1;
--#
-- source: t/count_distinct.test:66
drop table t1, t2, t3;
--#
-- source: t/count_distinct.test:72
create table t1 (f1 int);
--#
-- source: t/count_distinct.test:74
create table t2 (f1 int,f2 int);
--#
-- source: t/count_distinct.test:75
select t1.f1,count(distinct t2.f2),count(distinct 1,NULL) from t1 left join t2 on t1.f1=t2.f1 group by t1.f1;
--#
-- source: t/count_distinct.test:82
create table t1 (f int);
--#
-- source: t/count_distinct.test:83
select count(distinct f) from t1;
--#
-- source: t/count_distinct.test:92
create table t1 (a char(3), b char(20), primary key (a, b));
--#
-- source: t/count_distinct.test:93
insert into t1 values ('ABW', 'Dutch'), ('ABW', 'English');
--#
-- source: t/count_distinct.test:94
select count(distinct a) from t1 group by b;
--#
-- source: t/count_distinct.test:103
create table t1 (f1 int, f2 int);
--#
-- source: t/count_distinct.test:104
insert into t1 values (0,1),(1,2);
--#
-- source: t/count_distinct.test:105
select count(distinct if(f1,3,f2)) from t1;
--#
-- source: t/count_distinct.test:114
insert into t1 values (0), (1);
--#
-- source: t/count_distinct.test:115
create view v1 as select * from t1;
--#
-- source: t/count_distinct.test:116
select count(distinct i) from v1;
--#
-- source: t/count_distinct.test:124
CREATE TABLE t1 (a INT PRIMARY KEY);
--#
-- source: t/count_distinct.test:128
SELECT COUNT(DISTINCT t1.a) FROM t1,t1 t2 WHERE t1.a = 1;
--#
-- source: t/count_distinct.test:133
CREATE TABLE t1 (a BLOB ,PRIMARY KEY(a(10)));
--#
-- source: t/count_distinct.test:137
SELECT COUNT(DISTINCT t1.a) FROM t1,t1 t2 WHERE t1.a = '1';
--#
-- source: t/count_distinct.test:143
CREATE TABLE t1 (a CHAR PRIMARY KEY);
--#
-- source: t/count_distinct.test:159
CREATE TABLE t (a INT)ENGINE=INNODB;
--#
-- source: t/count_distinct.test:160
INSERT t VALUES(1);
--#
-- source: t/count_distinct.test:161
SELECT '' FROM t GROUP BY 1 WITH ROLLUP HAVING GROUP_CONCAT('');
--#
-- source: t/count_distinct.test:169
CREATE TABLE t1 ( i INT );
--#
-- source: t/count_distinct.test:171
SELECT GROUP_CONCAT(i,'foo') AS f1 FROM t1 GROUP BY 'a' WITH ROLLUP;
--#
-- source: t/count_distinct.test:179
CREATE TABLE t (x char(3));
--#
-- source: t/count_distinct.test:180
INSERT INTO t VALUES ('foo'), ('bar');
--#
-- source: t/count_distinct.test:181
CREATE VIEW v AS SELECT 'x' AS x FROM t;
--#
-- source: t/count_distinct.test:183
SELECT DISTINCT x FROM v;
--#
-- source: t/count_distinct.test:193
CREATE TABLE t1 (
a int(11) DEFAULT NULL,
b int(11) DEFAULT NULL,
c int(11) DEFAULT NULL
) ENGINE=InnoDB;
--#
-- source: t/count_distinct.test:199
INSERT INTO t1
VALUES (1,1,1),(1,2,1),(1,3,0),
       (1,4,0),(2,1,1),(2,2,1),(2,3,0),(2,4,0);
--#
-- source: t/count_distinct.test:208
SELECT DISTINCT a, b
FROM (SELECT * FROM t1 ORDER BY a, b) AS f
GROUP BY a,c;
--#
-- source: t/count_distinct.test:212
SELECT DISTINCT a, b, 0
FROM (SELECT * FROM t1 ORDER BY a, b) AS f
GROUP BY a,c;
--#
-- source: t/count_distinct.test:225
CREATE TABLE t1 (
pk INT NOT NULL,
col_varchar_key VARCHAR(1),
col_varchar_nokey VARCHAR(1),
PRIMARY KEY (pk),
KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/count_distinct.test:233
INSERT INTO t1 VALUES (10,'x','x');
--#
-- source: t/count_distinct.test:234
INSERT INTO t1 VALUES (11,'d','d');
--#
-- source: t/count_distinct.test:235
INSERT INTO t1 VALUES (12,'r','r');
--#
-- source: t/count_distinct.test:236
INSERT INTO t1 VALUES (13,'f','f');
--#
-- source: t/count_distinct.test:237
INSERT INTO t1 VALUES (14,'y','y');
--#
-- source: t/count_distinct.test:239
CREATE TABLE t2 (
pk INT NOT NULL,
col_int_nokey INT,
col_varchar_key VARCHAR(1),
PRIMARY KEY (pk),
KEY col_varchar_key (col_varchar_key)
);
--#
-- source: t/count_distinct.test:247
INSERT INTO t2 VALUES (1,7,'x');
--#
-- source: t/count_distinct.test:249
SELECT COUNT( DISTINCT table1.col_varchar_key )
FROM t2 AS table1
JOIN (SELECT * FROM t1) AS table2
ON ( table2.pk = table1.col_int_nokey )
WHERE table1.pk = 1;
--#
-- source: t/count_distinct.test:255
SELECT COUNT( DISTINCT table1.col_varchar_key )
FROM t2 AS table1
JOIN t1 AS table2
ON ( table2.pk = table1.col_int_nokey )
WHERE table1.pk = 1;
--#
-- source: t/count_distinct.test:261
SELECT COUNT( table1.col_varchar_key )
FROM t2 AS table1
JOIN (SELECT * FROM t1) AS table2
ON ( table2.pk = table1.col_int_nokey )
WHERE table1.pk = 1;
--#
-- source: t/count_distinct2.test:8
create table t1(n1 int, n2 int, s char(20), vs varchar(20), t text);
--#
-- source: t/count_distinct2.test:9
insert into t1 values (1,11, 'one','eleven', 'eleven'),
 (1,11, 'one','eleven', 'eleven'),
 (2,11, 'two','eleven', 'eleven'),
 (2,12, 'two','twevle', 'twelve'),
 (2,13, 'two','thirteen', 'foo'),
 (2,13, 'two','thirteen', 'foo'),
 (2,13, 'two','thirteen', 'bar'),
 (NULL,13, 'two','thirteen', 'bar'),
 (2,NULL, 'two','thirteen', 'bar'),
 (2,13, NULL,'thirteen', 'bar'),
 (2,13, 'two',NULL, 'bar'),
 (2,13, 'two','thirteen', NULL);
--#
-- source: t/count_distinct2.test:23
select distinct n1 from t1;
--#
-- source: t/count_distinct2.test:24
select count(distinct n1) from t1;
--#
-- source: t/count_distinct2.test:27
select distinct n2 from t1;
--#
-- source: t/count_distinct2.test:28
select count(distinct n2) from t1;
--#
-- source: t/count_distinct2.test:31
select distinct s from t1;
--#
-- source: t/count_distinct2.test:32
select count(distinct s) from t1;
--#
-- source: t/count_distinct2.test:35
select distinct vs from t1;
--#
-- source: t/count_distinct2.test:36
select count(distinct vs) from t1;
--#
-- source: t/count_distinct2.test:39
select distinct t from t1;
--#
-- source: t/count_distinct2.test:40
select count(distinct t) from t1;
--#
-- source: t/count_distinct2.test:43
select distinct n1,n2 from t1;
--#
-- source: t/count_distinct2.test:44
select count(distinct n1,n2) from t1;
--#
-- source: t/count_distinct2.test:47
select distinct n1,s from t1;
--#
-- source: t/count_distinct2.test:48
select count(distinct n1,s) from t1;
--#
-- source: t/count_distinct2.test:51
select distinct s,n1,vs from t1;
--#
-- source: t/count_distinct2.test:52
select count(distinct s,n1,vs) from t1;
--#
-- source: t/count_distinct2.test:55
select distinct s,t from t1;
--#
-- source: t/count_distinct2.test:56
select count(distinct s,t) from t1;
--#
-- source: t/count_distinct2.test:58
select count(distinct n1), count(distinct n2) from t1;
--#
-- source: t/count_distinct2.test:60
select count(distinct n2), n1 from t1 group by n1;
--#
-- source: t/count_distinct2.test:64
create table t1 (n int default NULL);
--#
-- source: t/count_distinct2.test:81
create table t1 (s text);
--#
-- source: t/count_distinct3.test:16
CREATE TABLE t1 (id INTEGER, grp TINYINT, id_rev INTEGER);
--#
-- source: t/count_distinct3.test:27
INSERT INTO t1 (id, grp, id_rev) VALUES (@id, @grp, @id_rev);
--#
-- source: t/count_distinct3.test:34
INSERT INTO t1
SELECT A.id, A.grp, A.id_rev
FROM 
  t1 A,
  (SELECT * FROM t1 B LIMIT 100) B,
  (SELECT * FROM t1 Z LIMIT 42) Z;
--#
-- source: t/count_distinct3.test:42
SELECT COUNT(*) FROM t1;
--#
-- source: t/count_distinct3.test:48
SELECT COUNT(DISTINCT id) FROM t1 GROUP BY grp;
--#
-- source: t/create-big.test:26
drop table if exists t1,t2,t3,t4,t5;
--#
-- source: t/create-big.test:47
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create table t1 (j char(5))";
--#
-- source: t/create-big.test:70
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create table t1 select 'Test' as j";
--#
-- source: t/create-big.test:85
create table t3 (j char(5));
--#
-- source: t/create-big.test:94
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create table t1 like t3";
--#
-- source: t/create-big.test:117
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "rename table t3 to t1";
--#
-- source: t/create-big.test:140
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "alter table t3 rename to t1";
--#
-- source: t/create-big.test:163
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "alter table t3 rename to t1, add k int";
--#
-- source: t/create-big.test:175
drop table t1,t3;
--#
-- source: t/create-big.test:191
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "drop table t1";
--#
-- source: t/create-big.test:232
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "select * from t1";
--#
-- source: t/create-big.test:253
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "insert into t1 values (2)";
--#
-- source: t/create-big.test:276
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "create trigger t1_bi before insert on t1 for each row set @a:=1";
--#
-- source: t/create-big.test:286
select @a;
--#
-- source: t/create-big.test:487
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "insert into t2 values (1)";
--#
-- source: t/create-big.test:506
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "drop table t2";
--#
-- source: t/create-big.test:560
ALTER TABLE t1 ADD COLUMN too_much int;
--#
-- source: t/create-big.test:586
ALTER TABLE t1 ADD COLUMN too_much ENUM('a9999');
--#
-- source: t/create-big.test:605
ALTER TABLE t1 ADD COLUMN too_much SET('a9999');
--#
-- source: t/create-big.test:624
INSERT INTO t1 values ('a0'), ('a1'), ('a2');
--#
-- source: t/create.test:15
create table t1 (b char(0));
--#
-- source: t/create.test:16
insert into t1 values (""),(null);
--#
-- source: t/create.test:20
create table t1 (b char(0) not null);
--#
-- source: t/create.test:21
create table if not exists t1 (b char(0) not null);
--#
-- source: t/create.test:26
create table t1 (a int not null auto_increment,primary key (a)) engine=heap;
--#
-- source: t/create.test:34
create table t2 engine=heap select * from t1;
--#
-- source: t/create.test:36
create table t2 select auto+1 from t1;
--#
-- source: t/create.test:39
create table t1 (b char(0) not null, index(b));
--#
-- source: t/create.test:41
create table t1 (a int not null,b text) engine=heap;
--#
-- source: t/create.test:45
create table t1 (ordid int(8) not null auto_increment, ord  varchar(50) not null, primary key (ord,ordid)) engine=heap;
--#
-- source: t/create.test:48
create table not_existing_database.test (a int);
--#
-- source: t/create.test:50
create temporary table not_existing_database.test (a int);
--#
-- source: t/create.test:51
create table `a/a` (a int);
--#
-- source: t/create.test:53
create table t1 like `a/a`;
--#
-- source: t/create.test:54
drop table `a/a`;
--#
-- source: t/create.test:55
drop table `t1`;
--#
-- source: t/create.test:57
create table `aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa int);
--#
-- source: t/create.test:59
create table a (`aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` int);
--#
-- source: t/create.test:65
create table t1 (a int default 100 auto_increment);
--#
-- source: t/create.test:67
create table t1 (a tinyint default 1000);
--#
-- source: t/create.test:69
create table t1 (a varchar(5) default 'abcdef');
--#
-- source: t/create.test:71
create table t1 (a varchar(5) default 'abcde');
--#
-- source: t/create.test:82
create table 1ea10 (1a20 int,1e int);
--#
-- source: t/create.test:83
insert into 1ea10 values(1,1);
--#
-- source: t/create.test:85
drop table 1ea10;
--#
-- source: t/create.test:86
create table t1 (`index` int);
--#
-- source: t/create.test:91
create table mysqltest.`$test1` (a$1 int, `$b` int, c$ int);
--#
-- source: t/create.test:92
insert into mysqltest.`$test1` values (1,2,3);
--#
-- source: t/create.test:93
select a$1, `$b`, c$ from mysqltest.`$test1`;
--#
-- source: t/create.test:94
create table mysqltest.test2$ (a int);
--#
-- source: t/create.test:95
drop table mysqltest.test2$;
--#
-- source: t/create.test:99
create table `` (a int);
--#
-- source: t/create.test:101
drop table if exists ``;
--#
-- source: t/create.test:103
create table t1 (`` int);
--#
-- source: t/create.test:105
create table t1 (i int, index `` (i));
--#
-- source: t/create.test:116
create table t2 (j int);
--#
-- source: t/create.test:118
create temporary table t2 (j int);
--#
-- source: t/create.test:127
create table t1 (a int auto_increment not null primary key, B CHAR(20));
--#
-- source: t/create.test:128
insert into t1 (b) values ("hello"),("my"),("world");
--#
-- source: t/create.test:130
explain select * from t2 where b="world";
--#
-- source: t/create.test:131
select * from t2 where b="world";
--#
-- source: t/create.test:138
create table t1(x varchar(50) );
--#
-- source: t/create.test:139
create table t2 select x from t1 where 1=2;
--#
-- source: t/create.test:143
create table t2 select now() as a , curtime() as b, curdate() as c , 1+1 as d , 1.0 + 1 as e , 33333333333333333 + 3 as f;
--#
-- source: t/create.test:146
create table t2 select CAST("2001-12-29" AS DATE) as d, CAST("20:45:11" AS TIME) as t, CAST("2001-12-29  20:45:11" AS DATETIME) as dt;
--#
-- source: t/create.test:154
create table t1 (a tinyint);
--#
-- source: t/create.test:173
CREATE TABLE t1 (a int not null);
--#
-- source: t/create.test:174
INSERT INTO t1 values (1),(2),(1);
--#
-- source: t/create.test:178
SELECT * from t2;
--#
-- source: t/create.test:180
DROP TABLE IF EXISTS t2;
--#
-- source: t/create.test:186
create table t1 (a int not null, b int, primary key(a), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b), key (b));
--#
-- source: t/create.test:189
create table t1 select if(1,'1','0'), month("2002-08-02");
--#
-- source: t/create.test:191
create table t1 select if('2002'='2002','Y','N');
--#
-- source: t/create.test:199
SELECT @@default_storage_engine;
--#
-- source: t/create.test:215
create table t1 ( k1 varchar(2), k2 int, primary key(k1,k2));
--#
-- source: t/create.test:216
insert into t1 values ("a", 1), ("b", 2);
--#
-- source: t/create.test:218
insert into t1 values ("c", NULL);
--#
-- source: t/create.test:220
insert into t1 values (NULL, 3);
--#
-- source: t/create.test:222
insert into t1 values (NULL, NULL);
--#
-- source: t/create.test:229
create table t1 select x'4132';
--#
-- source: t/create.test:236
create table t1 select 1,2,3;
--#
-- source: t/create.test:237
create table if not exists t1 select 1,2;
--#
-- source: t/create.test:238
create table if not exists t1 select 1,2,3,4;
--#
-- source: t/create.test:239
create table if not exists t1 select 1;
--#
-- source: t/create.test:248
create table t1 (a int not null, b int, primary key (a));
--#
-- source: t/create.test:249
insert into t1 values (1,1);
--#
-- source: t/create.test:250
create table if not exists t1 select 2;
--#
-- source: t/create.test:252
create table if not exists t1 select 3 as 'a',4 as 'b';
--#
-- source: t/create.test:264
create table `t1 `(a int);
--#
-- source: t/create.test:268
create table t1(`a ` int);
--#
-- source: t/create.test:276
create table t1 (a int,);
--#
-- source: t/create.test:278
create table t1 (a int,,b int);
--#
-- source: t/create.test:280
create table t1 (,b int);
--#
-- source: t/create.test:286
create table t1 (a int, key(a));
--#
-- source: t/create.test:287
create table t2 (b int, foreign key(b) references t1(a), key(b));
--#
-- source: t/create.test:288
drop table if exists t2,t1;
--#
-- source: t/create.test:295
create table t1(id int not null, name char(20));
--#
-- source: t/create.test:296
insert into t1 values(10,'mysql'),(20,'monty- the creator');
--#
-- source: t/create.test:297
create table t2(id int not null);
--#
-- source: t/create.test:298
insert into t2 values(10),(20);
--#
-- source: t/create.test:299
create table t3 like t1;
--#
-- source: t/create.test:303
create table if not exists t3 like t1;
--#
-- source: t/create.test:308
select @@warning_count;
--#
-- source: t/create.test:310
create temporary table t3 like t2;
--#
-- source: t/create.test:317
drop table t2, t3;
--#
-- source: t/create.test:319
create table mysqltest.t3 like t1;
--#
-- source: t/create.test:320
create temporary table t3 like mysqltest.t3;
--#
-- source: t/create.test:323
create table t2 like t3;
--#
-- source: t/create.test:328
create table t3 like mysqltest.t3;
--#
-- source: t/create.test:330
create table non_existing_database.t1 like t1;
--#
-- source: t/create.test:332
create table t3 like non_existing_table;
--#
-- source: t/create.test:334
create temporary table t3 like t1;
--#
-- source: t/create.test:379
create table t1(a int,b int,c int unsigned,d date,e char,f datetime,g time,h blob);
--#
-- source: t/create.test:380
insert into t1(a)values(1);
--#
-- source: t/create.test:381
insert into t1(a,b,c,d,e,f,g,h)
values(2,-2,2,'1825-12-14','a','2003-1-1 3:2:1','4:3:2','binary data');
--#
-- source: t/create.test:384
select a, 
    ifnull(b,cast(-7 as signed)) as b, 
    ifnull(c,cast(7 as unsigned)) as c, 
    ifnull(d,cast('2000-01-01' as date)) as d, 
    ifnull(e,cast('b' as char)) as e,
    ifnull(f,cast('2000-01-01' as datetime)) as f, 
    ifnull(g,cast('5:4:3' as time)) as g,
    ifnull(h,cast('yet another binary data' as binary)) as h,
    addtime(cast('1:0:0' as time),cast('1:0:0' as time)) as dd 
from t1;
--#
-- source: t/create.test:395
create table t2
select
    a, 
    ifnull(b,cast(-7                        as signed))   as b,
    ifnull(c,cast(7                         as unsigned)) as c,
    ifnull(d,cast('2000-01-01'              as date))     as d,
    ifnull(e,cast('b'                       as char))     as e,
    ifnull(f,cast('2000-01-01'              as datetime)) as f,
    ifnull(g,cast('5:4:3'                   as time))     as g,
    ifnull(h,cast('yet another binary data' as binary))   as h,
    addtime(cast('1:0:0' as time),cast('1:0:0' as time))  as dd
from t1;
--#
-- source: t/create.test:411
create table t1 (a tinyint, b smallint, c mediumint, d int, e bigint, f float(3,2), g double(4,3), h decimal(5,4), i year, j date, k timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, l datetime, m enum('a','b'), n set('a','b'), o char(10));
--#
-- source: t/create.test:412
create table t2 select ifnull(a,a), ifnull(b,b), ifnull(c,c), ifnull(d,d), ifnull(e,e), ifnull(f,f), ifnull(g,g), ifnull(h,h), ifnull(i,i), ifnull(j,j), ifnull(k,k), ifnull(l,l), ifnull(m,m), ifnull(n,n), ifnull(o,o) from t1;
--#
-- source: t/create.test:419
create table t1(str varchar(10) default 'def',strnull varchar(10),intg int default '10',rel double default '3.14');
--#
-- source: t/create.test:420
insert into t1 values ('','',0,0.0);
--#
-- source: t/create.test:430
create table t1(name varchar(10), age smallint default -1);
--#
-- source: t/create.test:432
create table t2(name varchar(10), age smallint default - 1);
--#
-- source: t/create.test:440
create table t1(cenum enum('a'), cset set('b'));
--#
-- source: t/create.test:441
create table t2(cenum enum('a','a'), cset set('b','b'));
--#
-- source: t/create.test:442
create table t3(cenum enum('a','A','a','c','c'), cset set('b','B','b','d','d'));
--#
-- source: t/create.test:451
select database();
--#
-- source: t/create.test:459
select database(), user();
--#
-- source: t/create.test:470
create table t1 (a int, index `primary` (a));
--#
-- source: t/create.test:472
create table t1 (a int, index `PRIMARY` (a));
--#
-- source: t/create.test:474
create table t1 (`primary` int, index(`primary`));
--#
-- source: t/create.test:476
create table t2 (`PRIMARY` int, index(`PRIMARY`));
--#
-- source: t/create.test:479
create table t3 (a int);
--#
-- source: t/create.test:485
create table t4 (`primary` int);
--#
-- source: t/create.test:488
create table t5 (`PRIMARY` int);
--#
-- source: t/create.test:492
drop table t1, t2, t3, t4, t5;
--#
-- source: t/create.test:498
CREATE TABLE t1(id varchar(10) NOT NULL PRIMARY KEY, dsc longtext);
--#
-- source: t/create.test:499
INSERT INTO t1 VALUES ('5000000001', NULL),('5000000003', 'Test'),('5000000004', NULL);
--#
-- source: t/create.test:500
CREATE TABLE t2(id varchar(15) NOT NULL, proc varchar(100) NOT NULL, runID varchar(16) NOT NULL, start datetime NOT NULL, PRIMARY KEY  (id,proc,runID,start));
--#
-- source: t/create.test:502
INSERT INTO t2 VALUES ('5000000001', 'proc01', '20031029090650', '2003-10-29 13:38:40'),('5000000001', 'proc02', '20031029090650', '2003-10-29 13:38:51'),('5000000001', 'proc03', '20031029090650', '2003-10-29 13:38:11'),('5000000002', 'proc09', '20031024013310', '2003-10-24 01:33:11'),('5000000002', 'proc09', '20031024153537', '2003-10-24 15:36:04'),('5000000004', 'proc01', '20031024013641', '2003-10-24 01:37:29'),('5000000004', 'proc02', '20031024013641', '2003-10-24 01:37:39');
--#
-- source: t/create.test:504
CREATE TABLE t3  SELECT t1.dsc,COUNT(DISTINCT t2.id) AS countOfRuns  FROM t1 LEFT JOIN t2 ON (t1.id=t2.id) GROUP BY t1.id;
--#
-- source: t/create.test:511
create table t1 (b bool not null default false);
--#
-- source: t/create.test:512
create table t2 (b bool not null default true);
--#
-- source: t/create.test:527
create table t1 select * from t1;
--#
-- source: t/create.test:538
create table t1(column.name int);
--#
-- source: t/create.test:540
create table t1(test.column.name int);
--#
-- source: t/create.test:542
create table t1(xyz.t1.name int);
--#
-- source: t/create.test:544
create table t1(t1.name int);
--#
-- source: t/create.test:546
create table t2(test.t2.name int);
--#
-- source: t/create.test:551
CREATE TABLE t1 (f1 VARCHAR(255) CHARACTER SET utf8mb3);
--#
-- source: t/create.test:552
CREATE TABLE t2 AS SELECT LEFT(f1,171) AS f2 FROM t1 UNION SELECT LEFT(f1,171) AS f2 FROM t1;
--#
-- source: t/create.test:560
SELECT * FROM t12913;
--#
-- source: t/create.test:561
DROP TABLE t12913;
--#
-- source: t/create.test:570
create table test.t1 like x;
--#
-- source: t/create.test:572
drop table if exists test.t1;
--#
-- source: t/create.test:580
create view v1 as select 'foo' from dual;
--#
-- source: t/create.test:582
create table t1 like v1;
--#
-- source: t/create.test:594
create table if not exists t1 (a int);
--#
-- source: t/create.test:610
CREATE TABLE t2 (
  a int(11) default NULL
);
--#
-- source: t/create.test:613
insert into t2 values(111);
--#
-- source: t/create.test:655
create table t1 ( 
  a1 int not null,
  a2 int, a3 int, a4 int, a5 int, a6 int, a7 int, a8 int, a9 int
);
--#
-- source: t/create.test:659
insert into t1 values (1,1,1, 1,1,1, 1,1,1);
--#
-- source: t/create.test:677
create table t1 ( 
  a1 int, a2 int, a3 int, a4 int, a5 int, a6 int, a7 int, a8 int, a9 int
);
--#
-- source: t/create.test:702
create table t1(a set("a,b","c,d") not null);
--#
-- source: t/create.test:715
create table t1 select * from t2;
--#
-- source: t/create.test:721
create table t1 select coalesce(_latin1 'a' collate latin1_swedish_ci,_latin1 'b' collate latin1_bin);
--#
-- source: t/create.test:727
create table if not exists t1 select 1 as a, 2 as b;
--#
-- source: t/create.test:735
create table t1 select 1 as i;
--#
-- source: t/create.test:736
create table if not exists t1 select 1 as i;
--#
-- source: t/create.test:739
create table if not exists t1 select * from t1;
--#
-- source: t/create.test:754
create temporary table t1 (j int);
--#
-- source: t/create.test:771
insert into t1 values (1), (2);
