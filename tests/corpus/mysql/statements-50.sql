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
-- source: suite/ndb/t/ndb_restore_conv_more.test:610
create table text2text(id int primary key, val tinytext character set utf8mb3)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:621
select length(val), char_length(val) from text2text where id = 22222;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:623
select length(val), char_length(val) from text2text order by id;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:7
create table nullable_no_nulls (
  id int primary key,
  col1 int unsigned,
  col2 varchar(20),
  col3 text,
  col4 date) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:14
create table nullable_with_nulls (
  id int primary key,
  col1 int unsigned,
  col2 varchar(20),
  col3 text,
  col4 date) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:21
create table not_nullable_no_nulls (
  id int primary key,
  col1 int unsigned not null,
  col2 varchar(20) not null,
  col3 text not null,
  col4 date not null)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:42
drop table nullable_no_nulls;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:43
drop table nullable_with_nulls;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:44
drop table not_nullable_no_nulls;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:47
create table nullable_no_nulls (
  id int primary key,
  col1 int unsigned not null,
  col2 varchar(20) not null,
  col3 text not null,
  col4 date not null)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:55
create table nullable_with_nulls (
  id int primary key not null,
  col1 int unsigned not null,
  col2 varchar(20) not null,
  col3 text not null,
  col4 date not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:63
create table not_nullable_no_nulls (
  id int primary key,
  col1 int unsigned,
  col2 varchar(20),
  col3 text,
  col4 date)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:90
select count(*) from nullable_no_nulls where col2=REPEAT("abcde", 4) and col3=REPEAT("XYZ", 2000) and col4="2021-04-01";
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:91
select count(*) from nullable_with_nulls;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:92
select count(*) from not_nullable_no_nulls where col2=REPEAT("abcde", 4) and col3=REPEAT("XYZ", 2000) and col4="2021-04-01";
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:100
create table nullable (
  id int primary key,
  col1 int unsigned,
  col2 varchar(20),
  col3 text,
  col4 date) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:121
update nullable set col2=NULL;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:126
drop table nullable;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:129
create table nullable (
  id int primary key,
  col1 int unsigned not null,
  col2 varchar(20) not null,
  col3 text not null,
  col4 date not null)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_null.test:140
select * from nullable;
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:19
CREATE TABLE t3(
  c1 char(32),
  b1 binary(32)
) CHARACTER SET latin1 ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:24
INSERT INTO t3 VALUES('aaaaaaaa', 'bbbbbbbb');
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:25
SELECT length(c1), length(b1) FROM t3;
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:44
CREATE TABLE t3_myisam ENGINE=MYISAM AS SELECT * FROM t3;
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:57
SELECT COUNT(*) FROM t3 NATURAL JOIN t3_myisam;
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:58
DROP TABLE t3_myisam;
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:68
ALTER TABLE t3 MODIFY c1 varchar(32), MODIFY b1 varbinary(32);
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:93
ALTER TABLE t3 MODIFY c1 varchar(64), MODIFY b1 varbinary(64);
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:118
ALTER TABLE t3 MODIFY c1 varchar(512), MODIFY b1 varbinary(512);
--#
-- source: suite/ndb/t/ndb_restore_conv_padding.test:143
ALTER TABLE t3 MODIFY c1 varchar(16), MODIFY b1 varbinary(16);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:17
create table test.autokey (
  ak   bigint unsigned not null auto_increment,
  ok   bigint unsigned not null,
  data varchar(200) not null,
  primary key(ak),
  key(ok))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:25
insert into test.autokey (ok,data) values 
  (1, "1-1"),
  (1, "1-2"),
  (1, "1-3"),
  (1, "1-4"),
  (2, "2-1"),
  (2, "2-2"),
  (2, "2-3"),
  (3, "3-1"),
  (3, "3-2"),
  (3, "3-3");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:37
select * from test.autokey order by data;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:45
insert into test.autokey (ok,data) values
  (4, "4-1"),
  (4, "4-2"),
  (4, "4-3"),
  (5, "5-1"),
  (5, "5-2");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:52
update test.autokey set data = concat(data, "-mk2");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:56
update test.autokey set ok=ok, data=concat(data,"-1");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:61
delete from test.autokey where ok=2;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:71
insert into test.autokey (ok,data) values (6, "6-1");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:72
select ak from test.autokey where ok=6;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:76
drop table test.autokey;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:83
create table test.autokey (
  ak   bigint unsigned not null auto_increment,
  ok   bigint unsigned not null,
  data varchar(200) not null,
  primary key(ok,ak))
engine=ndb partition by key(ok);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:111
create table test.autokey (
  ak   bigint unsigned not null auto_increment,
  ok   int unsigned not null,
  data varchar(250) not null,
  primary key(ok,ak))
engine=ndb partition by key(ok);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_auto.test:219
create table test.autokey (
  ak   bigint unsigned not null auto_increment,
  ok   int unsigned not null,
  data varchar(20) not null,
  primary key(ak),
  key(ok))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:7
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:13
insert into test.t1 values 
        ("1a","1b","1c","1d"), 
        ("2a","2b","2c","2d"), 
        ("3a","3b","3c","3d"), 
        ("4a","4b","4c","4d"), 
        ("5a","5b","5c","5d"), 
        ("6a","6b","6c","6d");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:27
insert into test.t1 values 
        ("7a","7b","7c","7d"), 
        ("8a","8b","8c","8d"), 
        ("9a","9b","9c","9d");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:32
update test.t1 set d=concat(d, "-modified");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:34
delete from test.t1 where a in ("5a","8a");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:49
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:56
select count(1) from ndbinfo.dict_obj_info where fq_name like '%RESTORE_PK_MAPPING%';
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:65
select * from test.t1 order by b;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:72
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:90
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:107
create table test.t1 (a varchar(20) not null, 
                      b varchar(40) not null, 
                      c varchar(10) not null, 
                      d varchar(20), 
  primary key(b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:128
create table test.t1 (a varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:144
create table test.t1 (a varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(a,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:160
create table test.t1 (a varchar(40) not null, 
                      c varchar(10) not null, 
                      d varchar(20), 
  primary key(a,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:176
create table test.t1 (d varchar(20),
                      c varchar(20) not null,
                      b varchar(20) not null,
                      a varchar(20) not null,
  primary key (b,a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:219
create table test.t1 (d varchar(20),
                      c varchar(20) not null,
                      b varchar(20) not null,
                      a varchar(20) not null, 
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:225
insert into test.t1 (a,b,c,d) values 
        ("1a","1b","1c","1d"), 
        ("2a","2b","2c","2d"), 
        ("3a","3b","3c","3d"), 
        ("4a","4b","4c","4d"), 
        ("5a","5b","5c","5d"), 
        ("6a","6b","6c","6d");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:239
insert into test.t1 (a,b,c,d) values 
        ("7a","7b","7c","7d"), 
        ("8a","8b","8c","8d"), 
        ("9a","9b","9c","9d");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:271
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20), 
  primary key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:290
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20), 
  primary key(a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:297
insert into test.t1 values 
        ("1a","1b","1c","1d","1e"), 
        ("2a","2b","2c","2d","2e"), 
        ("3a","3b","3c","3d","3e"), 
        ("4a","4b","4c","4d","4e"), 
        ("5a","5b","5c","5d","5e"), 
        ("6a","6b","6c","6d","6e");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:311
insert into test.t1 values 
        ("7a","7b","7c","7d","7e"), 
        ("8a","8b","8c","8d","8e"), 
        ("9a","9b","9c","9d","9e");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:317
update test.t1 set e=concat(e, "-modified");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:325
update test.t1 set c=c, d=d, e=concat(d, "-e");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:342
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20), 
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:360
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20), 
  primary key(b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:379
create table test.t1 (a varchar(200) not null, 
                      b varchar(200) not null, 
                      c varchar(200) not null, 
                      d varchar(200) not null,
                      e varchar(200), 
  primary key(b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:398
create table test.t1 (a varchar(10) not null, 
                      b varchar(10) not null, 
                      c varchar(10) not null, 
                      d varchar(15) not null,
                      e varchar(10), 
  primary key(b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:417
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20), 
  primary key(b,c,d)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:435
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20), 
  primary key(c,d)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:452
create database minitel;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:453
create table minitel.t1 (a varchar(20) not null, 
                         b varchar(20) not null, 
                         c varchar(20) not null, 
                         d varchar(20) not null,
                         e varchar(20), 
  primary key(c,d)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:464
select * from minitel.t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:466
drop table minitel.t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_basic.test:467
drop database minitel;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:11
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d text(3000),
  primary key(a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:17
insert into test.t1 values 
        ("1a","1b","1c",repeat("1d", 1000)), 
        ("2a","2b","2c",repeat("2d", 1000)), 
        ("3a","3b","3c",repeat("3d", 1000)), 
        ("4a","4b","4c",repeat("4d", 1000)), 
        ("5a","5b","5c",repeat("5d", 1000)), 
        ("6a","6b","6c",repeat("6d", 1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:25
create table test.t2 (a varchar(20) not null,
                      b varchar(20) not null,
                      c text not null,
                      d text not null,
  primary key (a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:31
insert into test.t2 values
        ("Ein", "Ein", repeat("Ein", 1000), repeat("Ein", 1000)),
        ("Zwei", "Zwei", repeat("Zwei", 1000), repeat("Zwei", 1000)),
        ("Drei", "Drei", repeat("Drei", 1000), repeat("Drei", 1000)),
        ("Vier", "Vier", repeat("Vier", 1000), repeat("Vier", 1000)),
        ("Funf", "Funf", repeat("Funf", 1000), repeat("Funf", 1000)),
        ("Sechs", "Sechs", repeat("Sechs", 1000), repeat("Sechs", 1000)),
        ("Sieben", "Sieben", repeat("Sieben", 1000), repeat("Sieben", 1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:47
insert into test.t1 values 
        ("7a","7b","7c",repeat("7d",1000)), 
        ("8a","8b","8c",repeat("8d",1000)), 
        ("9a","9b","9c",repeat("9d",1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:55
update test.t1 set c=c, d=concat(d, "-modified");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:60
insert into test.t2 values
        ("Acht", "Acht", repeat("Acht", 10), repeat("Acht", 2000)),
        ("Neun", "Neun", repeat("Neun", 200), repeat("Neun", 5));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:65
update test.t2 set b=concat(b, "-jah") where a like "%ei";
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:67
delete from test.t2 where a like "S%";
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:76
truncate table test.t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:85
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d text(3000),
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:100
create table test.t1 (a varchar(40) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d text(3000),
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:115
create table test.t1 (a varchar(15) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d text(3000),
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:130
create table test.t1 (a varchar(40) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(2500),
  primary key(a,b,c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:145
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d text(3000),
  primary key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:160
create table test.t1 (b varchar(20) not null, 
                      c varchar(20) not null, 
                      d text(3000),
  primary key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:175
create table test.t1 (a varchar(200) not null, 
                      b varchar(15) not null, 
                      c varchar(200) not null, 
                      d text(3000),
  primary key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:192
create table test.t1 (a varchar(200) not null, 
                      b varchar(15) not null, 
                      c varchar(200) not null, 
                      d varchar(2500),
  primary key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:209
create table test.t1 (b varchar(15) not null, 
                      c varchar(200) not null, 
                      d varchar(2500),
  primary key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_blob.test:237
create table test.t2 (a varchar(20) not null,
                      b varchar(20) not null,
                      c varchar(4000) not null,
                      d text(2000) not null,
  primary key (a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_negative.test:40
update test.t1 set c=concat(c, "-modified") where a in ("1a", "2a", "3a");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_negative.test:47
update test.t1 set c=concat(c, "2"), d=concat(d, "2"), e=concat(e,"-modified") where a in ("4a", "5a", "6a");
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_negative.test:105
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20),
                      x varchar(20) not null, 
  primary key(a,b,x)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_negative.test:125
create table test.t1 (a varchar(20) not null, 
                      b varchar(20) not null, 
                      c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20),
                      x int auto_increment not null, 
  primary key(a,b,x)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_negative.test:157
create table test.t1 (c varchar(20) not null, 
                      d varchar(20) not null,
                      e varchar(20),
  primary key(c,d)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:28
create table idx_tbl (entry_key bigint unsigned not null auto_increment,
                      k1 varchar(100), 
                      k2 varchar(100), 
                      data int,
                      primary key (k1, k2),
                      unique(entry_key)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:35
create table type1_1 (entry_key bigint unsigned not null primary key,
                      data int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:38
create table type1_2 (entry_key bigint unsigned not null primary key,
                      data int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:41
create table type2_1 (entry_key bigint unsigned not null,
                      mv_idx bigint unsigned not null auto_increment,
                      data int,
                      primary key (entry_key, mv_idx)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:46
create table type2_2 (entry_key bigint unsigned not null,
                      mv_idx bigint unsigned not null auto_increment,
                      data text,
                      primary key (entry_key, mv_idx)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:54
create table type2_3 (mv_idx bigint unsigned not null auto_increment,
                      entry_key bigint unsigned not null,
                      data text,
                      primary key (mv_idx)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:60
create table type2_4 (mv_idx bigint unsigned not null auto_increment,
                      entry_key bigint unsigned not null,
                      data int,
                      primary key (mv_idx)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:68
insert into idx_tbl (k1,k2,data) values ('Edinburgh', 'UK', 1);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:69
select last_insert_id() into @ek;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:70
insert into type1_1 values (@ek, 11);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:71
insert into type1_2 values (@ek, 12);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:72
insert into type2_1 (entry_key, data) values (@ek, 110);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:73
insert into type2_1 (entry_key, data) values (@ek, 111);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:74
insert into type2_1 (entry_key, data) values (@ek, 112);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:75
insert into type2_1 (entry_key, data) values (@ek, 113);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:76
insert into type2_2 (entry_key, data) values (@ek, repeat("0121", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:77
insert into type2_2 (entry_key, data) values (@ek, repeat("0122", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:78
insert into type2_3 (entry_key, data) values (@ek, repeat("0124", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:79
insert into type2_3 (entry_key, data) values (@ek, repeat("0125", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:80
insert into type2_4 (entry_key, data) values (@ek, 126);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:81
insert into type2_4 (entry_key, data) values (@ek, 127);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:83
insert into idx_tbl (k1,k2,data) values ('Bristol', 'UK', 2);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:85
insert into type1_1 values (@ek, 21);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:86
insert into type1_2 values (@ek, 22);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:87
insert into type2_1 (entry_key, data) values (@ek, 210);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:88
insert into type2_1 (entry_key, data) values (@ek, 211);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:89
insert into type2_1 (entry_key, data) values (@ek, 212);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:90
insert into type2_1 (entry_key, data) values (@ek, 213);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:91
insert into type2_2 (entry_key, data) values (@ek, repeat("0221", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:92
insert into type2_2 (entry_key, data) values (@ek, repeat("0222", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:93
insert into type2_3 (entry_key, data) values (@ek, repeat("0224", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:94
insert into type2_3 (entry_key, data) values (@ek, repeat("0225", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:95
insert into type2_4 (entry_key, data) values (@ek, 226);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:96
insert into type2_4 (entry_key, data) values (@ek, 227);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:98
insert into idx_tbl (k1,k2,data) values ('Glasgow', 'UK', 3);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:100
insert into type1_1 values (@ek, 31);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:101
insert into type1_2 values (@ek, 32);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:102
insert into type2_1 (entry_key, data) values (@ek, 310);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:103
insert into type2_1 (entry_key, data) values (@ek, 311);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:104
insert into type2_1 (entry_key, data) values (@ek, 312);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:105
insert into type2_1 (entry_key, data) values (@ek, 313);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:106
insert into type2_2 (entry_key, data) values (@ek, repeat("0321", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:107
insert into type2_2 (entry_key, data) values (@ek, repeat("0322", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:108
insert into type2_3 (entry_key, data) values (@ek, repeat("0324", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:109
insert into type2_3 (entry_key, data) values (@ek, repeat("0325", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:110
insert into type2_4 (entry_key, data) values (@ek, 326);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:111
insert into type2_4 (entry_key, data) values (@ek, 327);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:113
insert into idx_tbl (k1,k2,data) values ('London', 'UK', 4);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:115
insert into type1_1 values (@ek, 41);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:116
insert into type1_2 values (@ek, 42);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:117
insert into type2_1 (entry_key, data) values (@ek, 410);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:118
insert into type2_1 (entry_key, data) values (@ek, 411);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:119
insert into type2_1 (entry_key, data) values (@ek, 412);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:120
insert into type2_1 (entry_key, data) values (@ek, 413);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:121
insert into type2_2 (entry_key, data) values (@ek, repeat("0421", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:122
insert into type2_2 (entry_key, data) values (@ek, repeat("0422", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:123
insert into type2_3 (entry_key, data) values (@ek, repeat("0424", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:124
insert into type2_3 (entry_key, data) values (@ek, repeat("0425", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:125
insert into type2_4 (entry_key, data) values (@ek, 426);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:126
insert into type2_4 (entry_key, data) values (@ek, 427);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:128
insert into idx_tbl (k1,k2,data) values ('Paris', 'France', 5);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:130
insert into type1_1 values (@ek, 51);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:131
insert into type1_2 values (@ek, 52);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:132
insert into type2_1 (entry_key, data) values (@ek, 510);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:133
insert into type2_1 (entry_key, data) values (@ek, 511);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:134
insert into type2_1 (entry_key, data) values (@ek, 512);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:135
insert into type2_1 (entry_key, data) values (@ek, 513);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:136
insert into type2_2 (entry_key, data) values (@ek, repeat("0521", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:137
insert into type2_2 (entry_key, data) values (@ek, repeat("0522", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:138
insert into type2_3 (entry_key, data) values (@ek, repeat("0524", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:139
insert into type2_3 (entry_key, data) values (@ek, repeat("0525", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:140
insert into type2_4 (entry_key, data) values (@ek, 526);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:141
insert into type2_4 (entry_key, data) values (@ek, 527);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:143
insert into idx_tbl (k1,k2,data) values ('Heidelberg', 'Germany', 6);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:145
insert into type1_1 values (@ek, 61);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:146
insert into type1_2 values (@ek, 62);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:147
insert into type2_1 (entry_key, data) values (@ek, 610);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:148
insert into type2_1 (entry_key, data) values (@ek, 611);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:149
insert into type2_1 (entry_key, data) values (@ek, 612);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:150
insert into type2_1 (entry_key, data) values (@ek, 613);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:151
insert into type2_2 (entry_key, data) values (@ek, repeat("0621", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:152
insert into type2_2 (entry_key, data) values (@ek, repeat("0622", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:153
insert into type2_3 (entry_key, data) values (@ek, repeat("0624", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:154
insert into type2_3 (entry_key, data) values (@ek, repeat("0625", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:155
insert into type2_4 (entry_key, data) values (@ek, 626);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:156
insert into type2_4 (entry_key, data) values (@ek, 627);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:158
insert into idx_tbl (k1,k2,data) values ('Riga', 'Latvia', 7);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:160
insert into type1_1 values (@ek, 71);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:161
insert into type1_2 values (@ek, 72);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:162
insert into type2_1 (entry_key, data) values (@ek, 710);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:163
insert into type2_1 (entry_key, data) values (@ek, 711);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:164
insert into type2_1 (entry_key, data) values (@ek, 712);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:165
insert into type2_1 (entry_key, data) values (@ek, 713);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:166
insert into type2_2 (entry_key, data) values (@ek, repeat("0721", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:167
insert into type2_2 (entry_key, data) values (@ek, repeat("0722", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:168
insert into type2_3 (entry_key, data) values (@ek, repeat("0724", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:169
insert into type2_3 (entry_key, data) values (@ek, repeat("0725", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:170
insert into type2_4 (entry_key, data) values (@ek, 726);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:171
insert into type2_4 (entry_key, data) values (@ek, 727);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:173
insert into idx_tbl (k1,k2,data) values ('Orlando', 'USA', 8);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:175
insert into type1_1 values (@ek, 81);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:176
insert into type1_2 values (@ek, 82);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:177
insert into type2_1 (entry_key, data) values (@ek, 810);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:178
insert into type2_1 (entry_key, data) values (@ek, 811);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:179
insert into type2_1 (entry_key, data) values (@ek, 812);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:180
insert into type2_1 (entry_key, data) values (@ek, 813);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:181
insert into type2_2 (entry_key, data) values (@ek, repeat("0821", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:182
insert into type2_2 (entry_key, data) values (@ek, repeat("0822", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:183
insert into type2_3 (entry_key, data) values (@ek, repeat("0824", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:184
insert into type2_3 (entry_key, data) values (@ek, repeat("0825", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:185
insert into type2_4 (entry_key, data) values (@ek, 826);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:186
insert into type2_4 (entry_key, data) values (@ek, 827);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:194
update idx_tbl set data = data+10;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:195
update type1_1 set data = data+100;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:196
update type1_2 set data = data+100;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:197
update type2_1 set data = data+1000;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:198
update type2_2 set data = repeat(right(data, 4)+1000, 5000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:199
update type2_3 set data = repeat(right(data, 4)+2000, 5000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:200
update type2_4 set data = data + 3000;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:202
update idx_tbl set data = data-10;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:203
update type1_1 set data = data-100;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:204
update type1_2 set data = data-100;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:205
update type2_1 set data = data-1000;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:206
update type2_2 set data = repeat(concat("0", right(data, 4)-1000), 10000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:207
update type2_3 set data = repeat(concat("0", right(data, 4)-2000), 10000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:208
update type2_4 set data = data - 3000;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:217
select * from idx_tbl order by entry_key;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:218
select * from type1_1 order by entry_key;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:219
select * from type1_2 order by entry_key;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:220
select * from type2_1 order by entry_key, mv_idx;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:221
select entry_key, mv_idx, right(data, 4) from type2_2 order by entry_key, mv_idx;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:222
select entry_key, mv_idx, right(data, 4) from type2_3 order by entry_key, mv_idx;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:223
select * from type2_4 order by entry_key, mv_idx;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:227
select idx_tbl.entry_key,
       idx_tbl.k1,
       idx_tbl.k2,
       idx_tbl.data,
       type1_1.data,
       type1_2.data,
       type2_1.mv_idx,
       type2_1.data,
       type2_2.mv_idx,
       right(type2_2.data, 4),
       length(type2_2.data),
       right(type2_3.data, 4),
       length(type2_3.data),
       type2_4.mv_idx,
       type2_4.data
  from
       idx_tbl join type1_1 join type1_2 join type2_1 join type2_2 join type2_3 join type2_4
    on
       idx_tbl.entry_key = type1_1.entry_key
       and
       idx_tbl.entry_key = type1_2.entry_key
       and
       idx_tbl.entry_key = type2_1.entry_key
       and
       idx_tbl.entry_key = type2_2.entry_key
       and
       idx_tbl.entry_key = type2_3.entry_key
       and
       idx_tbl.entry_key = type2_4.entry_key
  order by idx_tbl.entry_key, type2_1.data, right(type2_2.data, 4), right(type2_3.data, 4), type2_4.data;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:259
select count(1), max(entry_key) from test.idx_tbl;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:260
show create table idx_tbl;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:261
select count(1), max(mv_idx) from test.type2_1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:262
show create table type2_1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:263
select count(1), max(mv_idx) from test.type2_2;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:264
show create table type2_2;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:265
select count(1), max(mv_idx) from test.type2_3;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:266
show create table type2_3;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:267
select count(1), max(mv_idx) from test.type2_4;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:268
show create table type2_4;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:271
select mv_idx, count(1) as ct 
  from type2_1 group by mv_idx 
having ct > 1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:274
select mv_idx, count(1) as ct 
  from type2_2 group by mv_idx 
having ct > 1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:277
select mv_idx, count(1) as ct 
  from type2_3 group by mv_idx 
having ct > 1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:280
select mv_idx, count(1) as ct 
  from type2_4 group by mv_idx 
having ct > 1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:286
update idx_tbl set k1="Stockholm", k2="Sweden" where entry_key = 1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:287
update idx_tbl set k1="Trondheim", k2="Norway" where entry_key = 2;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:288
update idx_tbl set k1="Portland", k2="USA" where entry_key=3;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:289
update idx_tbl set k1="Bangalore", k2="India" where entry_key=4;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:290
update idx_tbl set k1="Helsinki", k2="Finland" where entry_key=5;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:291
update idx_tbl set k1="Lisbon", k2="Portugal" where entry_key=6;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:292
update idx_tbl set k1="Norrwaste", k2="Sweden" where entry_key=7;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:293
update idx_tbl set k1="ROW", k2="Earth" where entry_key=8;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:300
update type2_2 set data = repeat(right(data, 4)+1000, 10000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:301
update type2_3 set data = repeat(right(data, 4)+2000, 10000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:302
update type2_4 set data = data+3000;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:322
update type2_2 set data = repeat(right(data, 4)-1000, 10000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:323
update type2_3 set data = repeat(right(data, 4)-2000, 10000);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:399
drop table idx_tbl, type1_1, type1_2, type2_1, type2_2, type2_3, type2_4;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:427
create table type2_3 (entry_key bigint unsigned not null,
                      mv_idx bigint unsigned not null auto_increment,
                      data text,
                      primary key (entry_key, mv_idx)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:432
create table type2_4 (entry_key bigint unsigned not null,
                      mv_idx bigint unsigned not null auto_increment,
                      data int,
                      primary key (entry_key, mv_idx)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:549
insert into idx_tbl (k1,k2,data) values ('Sancerre', 'France', 9);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:551
insert into type1_1 values (@ek, 91);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:552
insert into type1_2 values (@ek, 92);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:553
insert into type2_1 (entry_key, data) values (@ek, 910);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:554
insert into type2_1 (entry_key, data) values (@ek, 911);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:555
insert into type2_1 (entry_key, data) values (@ek, 912);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:556
insert into type2_1 (entry_key, data) values (@ek, 913);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:557
insert into type2_2 (entry_key, data) values (@ek, repeat("0921", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:558
insert into type2_2 (entry_key, data) values (@ek, repeat("0922", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:559
insert into type2_3 (entry_key, data) values (@ek, repeat("0923", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:560
insert into type2_3 (entry_key, data) values (@ek, repeat("0924", 10000));
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:561
insert into type2_4 (entry_key, data) values (@ek, 925);
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:562
insert into type2_4 (entry_key, data) values (@ek, 926);
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:10
create table t1(t1 tinyint, t2 tinyint, ut1 tinyint unsigned, 
  s1 smallint, s2 smallint, us1 smallint unsigned, 
  m1 mediumint, m2 mediumint, um1 mediumint unsigned, 
  i1 int, i2 int, ui1 int unsigned, 
  b1 bigint, b2 bigint, ub1 bigint unsigned
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:17
insert into t1 values(127, -128, 255, 32767, -32768, 65535, 8388607, -8388608, 
16777215, 2147483647, -2147483648, 4294967295, 9223372036854775807,
-9223372036854775808, 18446744073709551615);
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:52
alter table t1 modify column t1 smallint, modify column t2 smallint, 
  modify column ut1 smallint unsigned, modify column s1 mediumint, 
  modify column s2 mediumint, modify column us1 mediumint unsigned, 
  modify column m1 int, modify column m2 int, modify column um1 int unsigned, 
  modify column i1 bigint, modify column i2 bigint, 
  modify column ui1 bigint unsigned;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:60
create table t3 as select * from t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:66
select count(*) from t1 natural join t3;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:78
alter table t1 modify column t1 mediumint, modify column t2 mediumint, 
  modify column ut1 mediumint unsigned, modify column s1 int, 
  modify column s2 int, modify column us1 int unsigned, 
  modify column m1 bigint, modify column m2 bigint, 
  modify column um1 bigint unsigned, modify column i1 bigint, 
  modify column i2 bigint, modify column ui1 bigint unsigned;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:104
alter table t1 modify column t1 int, modify column t2 int, 
  modify column ut1 int unsigned, modify column s1 bigint, 
  modify column s2 bigint, modify column us1 bigint unsigned, 
  modify column m1 bigint, modify column m2 bigint, 
  modify column um1 bigint unsigned, modify column i1 bigint, 
  modify column i2 bigint, modify column ui1 bigint unsigned;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:130
alter table t1 modify column t1 bigint, modify column t2 bigint, 
  modify column ut1 bigint unsigned, modify column s1 bigint, 
  modify column s2 bigint, modify column us1 bigint unsigned, 
  modify column m1 bigint, modify column m2 bigint, 
  modify column um1 bigint unsigned, modify column i1 bigint, 
  modify column i2 bigint, modify column ui1 bigint unsigned;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:150
create table t2(ch1 char(20), ch2 char(200), vch1 varchar(20), 
  vch2 varchar(200), vch3 varchar(2000), b1 binary(20), b2 binary(200), 
  vb1 varbinary(20), vb2 varbinary(200), vb3 varbinary(2000)
) character set latin1 engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:155
insert into t2 values(repeat('a', 20), repeat('b', 200), repeat('c', 20),
  repeat('d', 200), repeat('e', 1000), repeat('f', 20), repeat('g', 200),
  repeat('h', 20), repeat('i', 200), repeat('j', 1500));
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:173
select length(ch1), length(ch2),length(vch1),length(vch2),length(vch3),
  length(b1),length(b2),length(vb1),length(vb2),length(vb3) from t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:180
alter table t2 modify column ch1 char(255), modify column ch2 varchar(200), 
  modify column vch1 varchar(200), modify column vch2 varchar(500), 
  modify column vch3 varchar(2500), modify column b1 binary(255), 
  modify column b2 varbinary(255), modify column vb1 varbinary(100), 
  modify column vb2 varbinary(300), modify column vb3 varbinary(2100);
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:187
create table t4 as select * from t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:191
select length(ch1), length(ch2),length(vch1),length(vch2),length(vch3),
  length(b1),length(b2),length(vb1),length(vb2),length(vb3) from t4;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:207
select count(*) from t2 natural join t4;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:230
create table t1(a int primary key,
                b char(1),
                c char(1),
                d char(1),
                e char(1)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:236
insert into t1 values (1, 'B', 'c', 'd', 'e');
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:237
insert into t1 values (2, 'b', 'C', 'd', 'e');
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:238
insert into t1 values (3, 'b', 'c', 'D', 'e');
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:239
insert into t1 values (4, 'b', 'c', 'd', 'E');
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:243
create table t1(c char(1),
                a int primary key,
                e char(1),
                d char(1)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:251
select a,c,d,e from t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:255
create table subject(pk int primary key, band varchar(50), pos int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:257
insert into subject values (1, 'Elbow', 1), (2, 'Franz Ferdinand', 2), (3, 'Proclaimers', 3);
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:258
insert into subject values (4, 'David Bowie', 4), (5, 'Rufus Wainwright', 1);
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:260
select * from subject order by pk;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:271
delete from subject;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:278
alter table subject add column song varchar(50) default 'Unknown';
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:294
drop table subject;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap.test:135
select idx_tbl.entry_key,
       idx_tbl.k1,
       idx_tbl.k2,
       idx_tbl.data,
       type1_1.data,
       type1_2.data,
       type2_1.mv_idx,
       type2_1.data,
       type2_2.mv_idx,
       right(type2_2.data, 4),
       length(type2_2.data)
  from
       idx_tbl join type1_1 join type1_2 join type2_1 join type2_2
    on
       idx_tbl.entry_key = type1_1.entry_key
       and
       idx_tbl.entry_key = type1_2.entry_key
       and
       idx_tbl.entry_key = type2_1.entry_key
       and
       idx_tbl.entry_key = type2_2.entry_key
  order by idx_tbl.entry_key, type2_1.data, right(type2_2.data, 4);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap.test:201
select idx_tbl.entry_key,
       idx_tbl.k1,
       idx_tbl.k2,
       idx_tbl.data,
       type1_1.data,
       type1_2.data,
       type2_1.mv_idx,
       type2_1.data,
       type2_2.mv_idx,
       right(type2_2.data,4),
       length(type2_2.data)
  from
       idx_tbl join type1_1 join type1_2 join type2_1 join type2_2
    on
       idx_tbl.entry_key = type1_1.entry_key
       and
       idx_tbl.entry_key = type1_2.entry_key
       and
       idx_tbl.entry_key = type2_1.entry_key
       and
       idx_tbl.entry_key = type2_2.entry_key
  order by idx_tbl.entry_key, type2_1.data, right(type2_2.data,4);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap.test:245
drop table idx_tbl, type1_1, type1_2, type2_1, type2_2;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:8
create table t1 (a bigint auto_increment primary key,
                 d int) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:10
create table t2 (a int auto_increment primary key,
                 d int) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:13
insert into t1 values (400,0), (401,1), (402,2), (403,3);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:14
insert into t2 values (100,0), (101,1), (102,2), (103,3);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:17
select * from test.t2 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:19
select table_name, auto_increment 
  from information_schema.tables where table_schema='test';
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:28
truncate test.t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:29
truncate test.t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:36
insert into t1 (d) values (4);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_auto.test:37
insert into t2 (d) values (4);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:14
create table t1 (kbu bigint unsigned,
                 kbs bigint,
                 dbu_low bigint unsigned,
                 dbu_hi bigint unsigned,
                 dbs_low bigint,
                 dbs_hi bigint,
                 d int,
                 t text,
                 primary key(kbu, kbs))
engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:25
insert into t1 values 
  (10, 10, 0, 18446744073709551606, -9223372036854775808, 9223372036854775798, 10, repeat("10", 1000)),
  (11, 11, 1, 18446744073709551607, -9223372036854775807, 9223372036854775799, 11, repeat("11", 1000)),
  (12, 12, 2, 18446744073709551608, -9223372036854775806, 9223372036854775800, 12, repeat("12", 1000)),
  (13, 13, 3, 18446744073709551609, -9223372036854775805, 9223372036854775801, 13, repeat("13", 1000)),
  (14, 14, 4, 18446744073709551610, -9223372036854775804, 9223372036854775802, 14, repeat("14", 1000)),
  (15, 15, 5, 18446744073709551611, -9223372036854775803, 9223372036854775803, 15, repeat("15", 1000)),
  (16, 16, 6, 18446744073709551612, -9223372036854775802, 9223372036854775804, 16, repeat("16", 1000)),
  (17, 17, 7, 18446744073709551613, -9223372036854775801, 9223372036854775805, 17, repeat("17", 1000)),
  (18, 18, 8, 18446744073709551614, -9223372036854775800, 9223372036854775806, 18, repeat("18", 1000)),
  (19, 19, 9, 18446744073709551615, -9223372036854775799, 9223372036854775807, 19, repeat("19", 1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:37
select kbu, kbs, dbu_low, dbu_hi, dbs_low, dbs_hi, d, sha2(t,256) from test.t1 order by kbu;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:40
create table t2(
  col1 int unsigned not null primary key,
  col2 int unsigned DEFAULT NULL)
charset = utf8mb4 engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:45
insert into t2 values(1, 1), (2,2), (3,NULL), (4,4), (5,5);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:64
select * from t2 order by col1;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:156
create table t1 (kiu int unsigned,
                 kis int,
                 diu_low int unsigned,
                 diu_hi int unsigned,
                 dis_low int,
                 dis_hi int,
                 d int,
                 t text,
                 primary key(kiu, kis))
engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:167
insert into t1 values 
  (10, 10, 0, 4294967286, -2147483648, 2147483638, 10, repeat("10", 1000)),
  (11, 11, 1, 4294967287, -2147483647, 2147483639, 11, repeat("11", 1000)),
  (12, 12, 2, 4294967288, -2147483646, 2147483640, 12, repeat("12", 1000)),
  (13, 13, 3, 4294967289, -2147483645, 2147483641, 13, repeat("13", 1000)),
  (14, 14, 4, 4294967290, -2147483644, 2147483642, 14, repeat("14", 1000)),
  (15, 15, 5, 4294967291, -2147483643, 2147483643, 15, repeat("15", 1000)),
  (16, 16, 6, 4294967292, -2147483642, 2147483644, 16, repeat("16", 1000)),
  (17, 17, 7, 4294967293, -2147483641, 2147483645, 17, repeat("17", 1000)),
  (18, 18, 8, 4294967294, -2147483640, 2147483646, 18, repeat("18", 1000)),
  (19, 19, 9, 4294967295, -2147483639, 2147483647, 19, repeat("19", 1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_basic.test:179
select kiu, kis, diu_low, diu_hi, dis_low, dis_hi, d, sha2(t,256) from test.t1 order by kiu;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:13
create table t1 (a int auto_increment primary key, b int, c text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:15
insert into t1 (b,c) values 
    (1, repeat('B', 2000)),
    (2, repeat('J', 3000)),
    (3, repeat('C', 3500)),
    (4, repeat('T', 3300)),
    (5, repeat('S', 1234)),
    (6, repeat('G', 3333));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:23
select a, b, length(c), sha2(c,256) from t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:36
insert into t1 (b,c) values
    (7, repeat('D', 999));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:40
insert into t1 (a,b,c) values (1000, 1000, repeat('MU', 444));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:42
delete from t1 where b=4;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:45
update t1 set a=1010 where a=2;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:52
insert into t1 (a,b,c) values (500, 500, repeat('AR', 1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:53
update t1 set c=repeat('AG', 3000) where a=500;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:56
insert into t1 (a,b,c) values (501, 501, repeat('AR', 1000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:57
update t1 set b=5010 where a=501;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:63
insert into t1 (a,b,c) values (502, 502, repeat('AR', 1500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:64
update t1 set c=repeat('AG', 2000) where a=502;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:65
delete from t1 where a=502;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:68
insert into t1 (a,b,c) values (503, 503, repeat('AR', 1500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:69
update t1 set b=5030 where a=503;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:70
delete from t1 where a=503;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:76
insert into t1 (a,b,c) values (504, 504, repeat('AR', 2000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:77
update t1 set c=repeat('AG', 2500) where a=504;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:78
delete from t1 where a=504;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:79
insert into t1 (a,b,c) values (504, 5040, repeat('ON', 2500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:82
insert into t1 (a,b,c) values (505, 505, repeat('AR', 2000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:83
update t1 set b=5050 where a=505;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:84
delete from t1 where a=505;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:85
insert into t1 (a,b,c) values (505, 50500, repeat('ON', 2000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:90
insert into t1 (a,b,c) values (510, 510, repeat('ON', 1500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:91
insert into t1 (a,b,c) values (511, 511, repeat('AG', 2000));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:92
insert into t1 (a,b,c) values (512, 512, repeat('AR', 2500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:93
insert into t1 (a,b,c) values (513, 513, repeat('TR', 2500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:94
insert into t1 (a,b,c) values (514, 514, repeat('IZ', 2500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:95
insert into t1 (a,b,c) values (515, 515, repeat('EA', 2500));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:101
update t1 set c=repeat('AG', 2700) where a=510;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:102
delete from t1 where a=510;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:105
update t1 set b=5110 where a=511;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:106
delete from t1 where a=511;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:112
update t1 set c=repeat('TR', 1300) where a=512;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:113
delete from t1 where a=512;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:114
insert into t1 (a,b,c) values (512, 5120, repeat('IZ', 2499));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:117
update t1 set b=5130 where a=513;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:118
delete from t1 where a=513;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:119
insert into t1 (a,b,c) values (513, 51300, repeat('ON', 1788));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:125
update t1 set c=repeat('ON', 1234) where a=514;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:126
delete from t1 where a=514;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:127
insert into t1 (a,b,c) values (514, 5140, repeat('EA', 1111));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:128
update t1 set c=repeat('AG', 3000) where a=514;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:131
update t1 set b=5150 where a=515;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:132
delete from t1 where a=515;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:133
insert into t1 (a,b,c) values (515, 51500, repeat('TR', 2222));
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_debug.test:134
update t1 set b=515000 where a=515;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_negative.test:16
create table t1 (ki int primary key,
                 dis int,
                 diu int unsigned,
                 dbs bigint,
                 dbu bigint unsigned,
                 dmi mediumint) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_negative.test:23
insert into t1 values
 (0,
  2147483547,                
  4294967195,                
  9223372036854775707,       
  18446744073709551515,      
  0),
 (1, 
  -2147483548,               
  100,                       
  -9223372036854775708,      
  100,                       
  0);
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_negative.test:38
select ki, dis, diu, dbs, dbu, dmi from test.t1 order by ki;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_negative.test:137
select count(1) from t1 where ki = 0;
--#
-- source: suite/ndb/t/ndb_restore_conv_remap_negative.test:146
select count(1) from t1 where ki = 1;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:26
update t1 set val=12345 where id between 125 and 850;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:38
CREATE TEMPORARY TABLE ndb_restore_output (a varchar(512));
--#
-- source: suite/ndb/t/ndb_restore_debug.test:45
UPDATE ndb_restore_output SET a = TRIM(TRAILING "\r" FROM a);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:48
select count(*) into @msgcount from ndb_restore_output where a like "%Thread % failed, exiting" order by a;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:49
select @msgcount as 'Count of thread exit messages';
--#
-- source: suite/ndb/t/ndb_restore_debug.test:50
select * from ndb_restore_output where @msgcount != 4;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:60
truncate table ndb_restore_output;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:79
create table test.t1 (a int primary key, b int, c int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:91
insert into test.t1 values (1000,1000,999);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:98
alter table test.t1 add unique(c);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:139
select count(*) into @msgcount from ndb_restore_output where a like "%Permanent% duplicate value in unique index%";
--#
-- source: suite/ndb/t/ndb_restore_debug.test:140
select @msgcount as 'Count of error message 1';
--#
-- source: suite/ndb/t/ndb_restore_debug.test:141
select * from ndb_restore_output where @msgcount != 1;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:143
select count(*) into @msgcount from ndb_restore_output where a like "%Failed restoring DATA to table%";
--#
-- source: suite/ndb/t/ndb_restore_debug.test:144
select @msgcount as 'Count of error message 2';
--#
-- source: suite/ndb/t/ndb_restore_debug.test:147
select count(*) into @msgcount from ndb_restore_output where a like "%Failing tuple :%";
--#
-- source: suite/ndb/t/ndb_restore_debug.test:148
select @msgcount as 'Count of error message 3';
--#
-- source: suite/ndb/t/ndb_restore_debug.test:159
create table test.t1 (a int, b int, c int, primary key (a,b)) engine=ndb partition by key(a);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:186
insert into t1 values (999,1000,999), (999,1001,998), (999,1002,997);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:193
update t1 set c=1001 where a=999 and b >= 1000;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:194
update t1 set c=1002 where a=999 and b >= 1000;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:195
update t1 set c=1003 where a=999 and b >= 1000;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:196
delete from t1 where a=999 and b >= 1000;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:244
select * from ndb_restore_output where @msgcount != 3;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:246
select count(*) into @msgcount from ndb_restore_output where a like "%Failed restoring LOG entry type INSERT to table%";
--#
-- source: suite/ndb/t/ndb_restore_debug.test:250
select count(*) into @msgcount from ndb_restore_output where a like "%Failing log entry :%";
--#
-- source: suite/ndb/t/ndb_restore_debug.test:266
create table test.t1 (a int, b int, c int, primary key(a,b)) engine=ndb partition by key(a);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:280
insert into t1 values (1,1,1), (1,2,2), (1,3,3);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:285
update t1 set c=100;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:287
insert into t1 values (1,1,1000), (1,2,2000), (1,3,3000);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:288
update t1 set c=100000;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:296
select * from test.t1 for update;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:340
select count(*) into @msgcount from ndb_restore_output where a like "%Error restoring the data log%" or a like "%Error reading the data log%";
--#
-- source: suite/ndb/t/ndb_restore_debug.test:368
update t1 set val=val+1;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:425
select sum(val) from ndbinfo.counters where counter_name="COMMITS" and node_id=1 into @node1_trans;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:426
select sum(val) from ndbinfo.counters where counter_name="COMMITS" and node_id=2 into @node2_trans;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:433
select FLOOR((sum(val)-@node1_trans)/450) as n1_trans from ndbinfo.counters where counter_name="COMMITS" and node_id=1;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:434
select FLOOR((sum(val)-@node2_trans)/450) as n2_trans from ndbinfo.counters where counter_name="COMMITS" and node_id=2;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:485
create table t3 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:519
insert into t3 values (1, -1);
--#
-- source: suite/ndb/t/ndb_restore_debug.test:532
select count(1) from t1 where b = 2;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:533
select count(1) from t1 where b != 2;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:535
select count(1) from t2 where b = 2;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:536
select count(1) from t2 where b != 2;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:538
select * from t3 order by a;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:590
create table t1 (pk int primary key, data varbinary(20000)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_discover.test:7
SET @save_ndb_metadata_check = @@global.ndb_metadata_check;
--#
-- source: suite/ndb/t/ndb_restore_discover.test:17
CREATE TABLE t1 (id INT) ENGINE=NDBCluster;
--#
-- source: suite/ndb/t/ndb_restore_discover.test:18
CREATE TABLE t2 (id INT) ENGINE=NDBCluster;
--#
-- source: suite/ndb/t/ndb_restore_discover.test:39
SET autocommit = 1;
--#
-- source: suite/ndb/t/ndb_restore_discover.test:65
SELECT count(*) = 1 FROM information_schema.processlist WHERE state
  LIKE "Waiting%" AND info = "ALTER TABLE t1 ADD val INT";
--#
-- source: suite/ndb/t/ndb_restore_encrypted_backups.test:14
select id, sha1(val) from t5 order by id;
--#
-- source: suite/ndb/t/ndb_restore_encrypted_backups.test:17
select id, sha1(val) from t8 order by id;
--#
-- source: suite/ndb/t/ndb_restore_encrypted_backups.test:18
select count(*) from t9;
--#
-- source: suite/ndb/t/ndb_restore_encrypted_backups.test:21
insert into t4 (id) values (-1);
--#
-- source: suite/ndb/t/ndb_restore_encrypted_backups.test:22
select * from t4 where id = -1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:10
create table t1 (a int primary key, b int, c varchar(100), d int,
        key (a,b,c,d),
        key (b,a),
        key (b,c),
        key (b,d),
        key (c,a),
        key (c,d),
        key (d,c,b,a),
        key (c,b,a),
        key (c,b,a,d),
        key (b,a,d,c),
        key (a,d,c,b))
engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:27
insert into test.t1 values (1,1,repeat('sh', 50), 1);
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:28
insert into test.t1 select a+1, b+1, c, d+1 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:29
insert into test.t1 select a+2, b+2, c, d+2 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:30
insert into test.t1 select a+4, b+4, c, d+4 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:31
insert into test.t1 select a+8, b+8, c, d+8 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:32
insert into test.t1 select a+16, b+16, c, d+16 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:33
insert into test.t1 select a+32, b+32, c, d+32 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:34
insert into test.t1 select a+64, b+64, c, d+64 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:35
insert into test.t1 select a+128, b+128, c, d+128 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:36
insert into test.t1 select a+256, b+256, c, d+256 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:37
insert into test.t1 select a+512, b+512, c, d+512 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:38
insert into test.t1 select a+1024, b+1024, c, d+1024 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:39
insert into test.t1 select a+2048, b+2048, c, d+2048 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:40
insert into test.t1 select a+4096, b+4096, c, d+4096 from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:41
insert into test.t1 select a+8192, b+8192, c, d+8192 from test.t1 limit 8000;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:42
insert into test.t1 select a+16384, b+16384, c, d+16384 from test.t1 limit 8000;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:43
insert into test.t1 select a+32768, b+32768, c, d+32768 from test.t1 limit 8000;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:44
insert into test.t1 select a+65536, b+65536, c, d+65536 from test.t1 limit 8000;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:45
insert into test.t1 select a+131072, b+131072, c, d+131072 from test.t1 limit 8000;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:50
select count(1) from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:66
create database dbfrom;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:67
use dbfrom;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:69
insert into t1 values (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:74
drop database dbfrom;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:80
create database dbto;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:81
use dbto;
--#
-- source: suite/ndb/t/ndb_restore_indexbuild.test:84
drop database dbto;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:11
CREATE TABLE `t1_c` (
  `capgoaledatta` mediumint(5) unsigned NOT NULL auto_increment,
  `goaledatta` char(2) NOT NULL default '',
  `maturegarbagefa` varchar(32) NOT NULL default '',
  PRIMARY KEY  (`capgoaledatta`,`goaledatta`,`maturegarbagefa`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:17
INSERT INTO `t1_c` VALUES (2,'3','q3plus.qt'),(400,'4','q3plus.qt'),(1,'3','q3.net'),(3,'4','q3.net'),(3000,'20','threetrees.qt');
--#
-- source: suite/ndb/t/ndb_restore_misc.test:24
CREATE TABLE `t2_c` (
  `capgotod` smallint(5) unsigned NOT NULL auto_increment,
  `gotod` smallint(5) unsigned NOT NULL default '0',
  `goaledatta` char(2) default NULL,
  `maturegarbagefa` varchar(32) default NULL,
  `descrpooppo` varchar(64) default NULL,
  `svcutonsa` varchar(64) NOT NULL default '',
  PRIMARY KEY  (`capgotod`),
  KEY `i quadaddsvr` (`gotod`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:34
INSERT INTO `t2_c` VALUES (500,4,'','q3.net','addavp:MK_CASELECTOR=1','postorod rattoaa'),(2,1,'4','','addavp:MK_BRANDTAD=345','REDS Brandtad'),(3,2,'4','q3.net','execorder','fixedRatediPO REDS'),(1,1,'3','','addavp:MK_BRANDTAD=123','TEST Brandtad'),(6,5,'','told.q3.net','addavp:MK_BRANDTAD=123','Brandtad Toldzone'),(4,3,'3','q3.net','addavp:MK_POOLHINT=2','ratedi PO TEST'),(5,0,'',NULL,NULL,'');
--#
-- source: suite/ndb/t/ndb_restore_misc.test:38
CREATE TABLE `t3_c` (
  `CapGoaledatta` smallint(5) unsigned NOT NULL default '0',
  `capgotod` smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (`capgotod`,`CapGoaledatta`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1 ROW_FORMAT=FIXED;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:43
INSERT INTO `t3_c` VALUES (5,3),(2,4),(5,4),(1,3);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:47
CREATE TABLE `t4_c` (
  `capfa` bigint(20) unsigned NOT NULL auto_increment,
  `realm` varchar(32) NOT NULL default '',
  `authpwchap` varchar(32) default NULL,
  `fa` varchar(32) NOT NULL default '',
  `payyingatta` tinyint(4) NOT NULL default '0',
  `status` char(1) default NULL,
  PRIMARY KEY  (`fa`,`realm`),
  KEY `capfa` (`capfa`),
  KEY `i_quadentity` (`fa`,`realm`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:58
INSERT INTO `t4_c` VALUES (18,'john.smith','q3.net','dessjohn.smith',0,NULL),(21,'quad_katt_with_brandtad','q3.net','acne',0,NULL),(2200,'quad_katt_carattoaa','q3.net','acne',0,NULL),(26,'436462612809','sqasdt.q3.net','N/A',0,'6'),(19,'john','smith.qt','dessjohn',0,NULL),(33,'436643196120','sqasdt.q3.net','N/A',1,'6'),(28,'436642900019','sqasdt.q3.net','N/A',0,'6'),(30,'436462900209','sqasdt.q3.net','N/A',0,'6'),(16,'436640006666','sqasdt.q3.net','',0,NULL),(19,'dette','el-redun.com','dessdette',0,NULL),(12,'quad_kattPP','q3.net','acne',2,NULL),(14,'436640008888','sqasdt.q3.net','',0,NULL),(29,'463624900028','sqasdt.q3.net','N/A',0,'6'),(15,'436640099099','sqasdt.q3.net','',0,NULL),(13,'pap','q3plus.qt','acne',1,NULL),(19,'436642612091','sqasdt.q3.net','N/A',0,'6'),(12,'quad_katt','q3.net','acne',0,NULL),(11,'quad_kattVK','q3.net','acne',1,NULL),(32000,'463641969502','sqasdt.q3.net','N/A',1,'6'),(20,'joe','q3.net','joedesswd',0,NULL),(290000000,'436642900034','sqasdt.q3.net','N/A',0,'6'),(25,'contind','armerde.qt','acne',1,NULL);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:60
CREATE TABLE `t5_c` (
  `capfa` bigint(20) unsigned NOT NULL default '0',
  `gotod` smallint(5) unsigned NOT NULL default '0',
  `orderutonsa` varchar(64) NOT NULL default '',
  PRIMARY KEY  (`capfa`,`gotod`,`orderutonsa`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:66
INSERT INTO `t5_c` VALUES (21,2,''),(21,1,''),(22,4,'');
--#
-- source: suite/ndb/t/ndb_restore_misc.test:68
CREATE TABLE `t6_c` (
  `capfa_parent` bigint(20) unsigned NOT NULL default '0',
  `capfa_child` bigint(20) unsigned NOT NULL default '0',
  `relatta` smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (`capfa_child`,`capfa_parent`,`relatta`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:74
INSERT INTO `t6_c` VALUES (15,16,0),(19,20,0),(18326932092909551615,30,0),(26,29,0),(18326932092909551615,29,0),(19,18,0),(26,28,0),(12,14,0);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:78
CREATE TABLE `t7_c` (
  `dardpo` char(15) NOT NULL default '',
  `dardtestard` tinyint(3) unsigned NOT NULL auto_increment,
  `FastFA` char(5) NOT NULL default '',
  `FastCode` char(6) NOT NULL default '',
  `Fastca` char(1) NOT NULL default '',
  `Fastmag` char(1) NOT NULL default '',
  `Beareratta` char(2) NOT NULL default '',
  PRIMARY KEY  (`dardpo`,`dardtestard`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:88
INSERT INTO `t7_c` VALUES ('2.6.2.4',24,'CECHP','54545','0','0','5'),('2.2.5.4',26,'CANFA','33223','1','1','4'),('4.3.2.4',28,'ITALD','54222','1','0','5'),('129..0.0.eins',28,'G','99999','1','1','5'),('1.1.1.1',24,'AUTPT','32323','0','1','3');
--#
-- source: suite/ndb/t/ndb_restore_misc.test:90
CREATE TABLE `t8_c` (
  `kattjame` varchar(32) NOT NULL default '',
  `realm` varchar(32) NOT NULL default '',
  `realm_entered` varchar(32) NOT NULL default '',
  `maturegarbagefa` varchar(32) NOT NULL default '',
  `hunderaaarbagefa_parent` varchar(32) NOT NULL default '',
  `kattjame_entered` varchar(32) NOT NULL default '',
  `hunderaaarbagefa` varchar(32) NOT NULL default '',
  `gest` varchar(16) default NULL,
  `hassetino` varchar(16) NOT NULL default '',
  `aaaproxysessfa` varchar(255) default NULL,
  `autologonallowed` char(1) default NULL,
  `squardporoot` varchar(15) NOT NULL default '',
  `naspo` varchar(15) default NULL,
  `beareratta` char(2) default NULL,
  `fastCode` varchar(6) default NULL,
  `fastFA` varchar(5) default NULL,
  `fastca` char(1) default NULL,
  `fastmag` char(1) default NULL,
  `lastupdate` datetime default NULL,
  `hassetistart` datetime NOT NULL,
  `accthassetitime` int(10) unsigned default NULL,
  `acctoutputoctets` bigint(20) unsigned default NULL,
  `acctinputoctets` bigint(20) unsigned default NULL,
  PRIMARY KEY  (`kattjame`,`hunderaaarbagefa`,`hassetistart`,`hassetino`),
  KEY `squardporoot` (`squardporoot`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:117
INSERT INTO `t8_c` VALUES ('4tt45345235','pap','q3plus.qt','q3plus.qt','q3.net','436643196120','436643196929','8956234534568968','5524595699','uxasmt21.net.acne.qt/481889229462692422','','1.1.1.1','2.2.4.6','4','86989','34','x','x','2012-03-12 12:55:34','2012-12-05 11:20:04',3223433,3369,9565),('4545435545','john','q3.net','q3.net','acne.li','436643196120','436643196929','45345234568968','995696699','uxasmt21.net.acne.qt/481889229462692423','','1.1.1.1','2.2.9.8','2','86989','34','x','x','2012-03-12 11:35:03','2012-12-05 08:50:04',8821923,169,3565),('versteckter_q3net_katt','joe','q3.net','elredun.com','q3.net','436643196120','436643196939','91341234568968','695595699','uxasmt21.net.acne.qt/481889229462692421','','1.1.1.1','2.5.2.5','3','86989','34','x','x','2012-03-12 18:35:04','2012-12-05 12:35:04',1923123,9569,6565);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:119
CREATE TABLE `t9_c` (
  `kattjame` varchar(32) NOT NULL default '',
  `kattjame_entered` varchar(32) NOT NULL default '',
  `realm` varchar(32) NOT NULL default '',
  `realm_entered` varchar(32) NOT NULL default '',
  `maturegarbagefa` varchar(32) NOT NULL default '',
  `hunderaaarbagefa` varchar(32) NOT NULL default '',
  `hunderaaarbagefa_parent` varchar(32) NOT NULL default '',
  `gest` varchar(16) default NULL,
  `hassetino` varchar(16) NOT NULL default '',
  `squardporoot` varchar(15) NOT NULL default '',
  `naspo` varchar(15) default NULL,
  `beareratta` char(2) default NULL,
  `fastCode` varchar(6) default NULL,
  `fastFA` varchar(5) default NULL,
  `fastca` char(1) default NULL,
  `fastmag` char(1) default NULL,
  `lastupdate` datetime default NULL,
  `hassetistart` datetime NOT NULL,
  `accthassetitime` int(10) unsigned default NULL,
  `actcoutpuocttets` bigint(20) unsigned default NULL,
  `actinputocctets` bigint(20) unsigned default NULL,
  `terminateraste` tinyint(3) unsigned default NULL,
  PRIMARY KEY  (`kattjame`,`hunderaaarbagefa`,`hassetistart`,`hassetino`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:144
INSERT INTO `t9_c` VALUES ('3g4jh8gar2t','joe','q3.net','elredun.com','q3.net','436643316120','436643316939','91341234568968','695595699','1.1.1.1','2.2.6.2','3','86989','34','x','x','2012-03-12 18:35:04','2012-12-05 12:35:04',3123123,9569,6565,1),('4tt45345235','pap','q3plus.qt','q3plus.qt','q3.net','436643316120','436643316939','8956234534568968','5254595969','1.1.1.1','8.6.2.2','4','86989','34','x','x','2012-03-12 12:55:34','2012-12-05 11:20:04',3223433,3369,9565,2),('4545435545','john','q3.net','q3.net','acne.li','436643316120','436643316939','45345234568968','995696699','1.1.1.1','2.9.9.2','2','86998','34','x','x','2012-03-12 11:35:03','2012-12-05 08:50:04',8823123,169,3565,3);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:150
CREATE TABLE t10_c (a INT AUTO_INCREMENT KEY) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:151
INSERT INTO t10_c VALUES (1),(2),(3);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:154
insert into t10_c values (10000),(2000),(3000);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:156
CREATE TABLE t11_c (a int, b00 int null, b01 int null,b02 int null,b03 int null,b04 int null,b05 int null,b06 int null,b07 int null,b08 int null,b90 int null,b10 int null,b11 int null,b12 int null,b13 int null,b14 int null,b15 int null,b16 int null,b17 int null,b18 int null,b19 int null,b20 int null,b21 int null,b22 int null,b23 int null,b24 int null,b25 int null,b26 int null,b27 int null,b28 int null,b29 int null,b30 int null,b31 int null,b32 int null) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:157
insert into t11_c values (1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:159
create table t1 engine=myisam as select * from t1_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:160
create table t2 engine=myisam as select * from t2_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:161
create table t3 engine=myisam as select * from t3_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:162
create table t4 engine=myisam as select * from t4_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:163
create table t5 engine=myisam as select * from t5_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:164
create table t6 engine=myisam as select * from t6_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:165
create table t7 engine=myisam as select * from t7_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:166
create table t8 engine=myisam as select * from t8_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:167
create table t9 engine=myisam as select * from t9_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:168
create table t10 engine=myisam as select * from t10_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:169
create table t11 engine=myisam as select * from t11_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:187
drop table t1_c,t2_c,t3_c,t4_c,t5_c,t6_c,t7_c,t8_c,t9_c,t10_c,t11_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:199
select count(*) from t1_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:200
select count(*)
  from (select * from t1 union 
        select * from t1_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:205
select count(*) from t2_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:206
select count(*)
  from (select * from t2 union 
        select * from t2_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:211
select count(*) from t3_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:212
select count(*)
  from (select * from t3 union 
        select * from t3_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:217
select count(*) from t4_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:218
select count(*)
  from (select * from t4 union 
        select * from t4_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:223
select count(*) from t5_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:224
select count(*)
  from (select * from t5 union 
        select * from t5_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:228
select count(*) from t6;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:229
select count(*) from t6_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:230
select count(*)
  from (select * from t6 union 
        select * from t6_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:235
select count(*) from t7_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:236
select count(*)
  from (select * from t7 union 
        select * from t7_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:240
select count(*) from t8;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:241
select count(*) from t8_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:242
select count(*)
  from (select * from t8 union 
        select * from t8_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:247
select count(*) from t9_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:248
select count(*)
  from (select * from t9 union 
        select * from t9_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:253
select count(*) from t10_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:254
select count(*)
  from (select * from t10 union 
        select * from t10_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:258
select count(*) from t11;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:259
select count(*) from t11_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:260
select count(*)
  from (select * from t11 union 
        select * from t11_c) a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:265
select * from t10_c order by a;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:268
select max(capgoaledatta) from t1_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:269
select auto_increment from information_schema.tables
where table_name = 't1_c';
--#
-- source: suite/ndb/t/ndb_restore_misc.test:271
select max(capgotod) from t2_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:272
select auto_increment from information_schema.tables
where table_name = 't2_c';
--#
-- source: suite/ndb/t/ndb_restore_misc.test:274
select max(capfa) from t4_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:275
select auto_increment from information_schema.tables
where table_name = 't4_c';
--#
-- source: suite/ndb/t/ndb_restore_misc.test:277
select max(dardtestard) from t7_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:278
select auto_increment from information_schema.tables
where table_name = 't7_c';
--#
-- source: suite/ndb/t/ndb_restore_misc.test:280
select max(a) from t10_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:281
select auto_increment from information_schema.tables
where table_name = 't10_c';
--#
-- source: suite/ndb/t/ndb_restore_misc.test:287
ALTER TABLE t7_c
PARTITION BY LINEAR KEY (`dardtestard`);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:436
drop table t1_c,t3_c,t4_c,t5_c,t6_c,t7_c,t8_c,t9_c,t10_c,t11_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:441
CREATE TEMPORARY TABLE ndb_restore_output (output_line VARCHAR(512)) ENGINE = HEAP;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:446
UPDATE ndb_restore_output SET output_line = REPLACE(output_line, '\r', '');
--#
-- source: suite/ndb/t/ndb_restore_misc.test:449
select output_line from ndb_restore_output where output_line like '%t2_c%' order by output_line;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:451
DROP TABLE ndb_restore_output;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:454
CREATE TABLE t11_c (
  c1 int primary key, c2 char(10), c3 varchar(10)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:458
CREATE TABLE t12_c (
  c1 int primary key, c2 char(10), c3 varchar(10)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:462
INSERT INTO t11_c VALUES(1, "aaaaa", "bbbbb"), (2, "ccccc", "ddddd"), (3, "eeeee","fffff");
--#
-- source: suite/ndb/t/ndb_restore_misc.test:463
INSERT INTO t12_c VALUES(4, "ggggg", "hhhhh"), (5, "iiiii", "jjjjj"), (6, "kkkkk","lllll");
--#
-- source: suite/ndb/t/ndb_restore_misc.test:465
drop table t2_c,t11_c,t12_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:471
SELECT * FROM t11_c ORDER BY c1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:477
drop table t1,t2,t3,t4,t5,t6,t7,t8,t9,t10,t11,t11_c;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:493
select epoch from mysql.ndb_apply_status where server_id=0;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:500
select epoch > (1 << 32) from mysql.ndb_apply_status where server_id=0;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:515
create table t1 (a int not null primary key auto_increment, b int) auto_increment=200
engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:548
insert into t1 values (1,1,1), (2,2,2), (3,3,3);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:595
set @v11000 = concat(@v10000, @v1000);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:597
insert into t1 (c1,c500) values (1,@v11000), (2,@v11000), (3,@v11000);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:624
CREATE TABLE t1 (a INT) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:625
CREATE TABLE t2 (b INT) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:626
CREATE TABLE t3 (c INT) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:629
INSERT INTO t3 VALUES (7),(8),(9);
--#
-- source: suite/ndb/t/ndb_restore_misc.test:683
delete from mysql.ndb_apply_status;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:687
select count(1) from mysql.ndb_apply_status where server_id=0;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:699
select output_line from ndb_restore_output where output_line like '%not specified%' order by output_line;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:736
select count(1), sum(a) from t1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:754
CREATE TABLE t1 (a int primary key, b longblob) engine=ndb
  COMMENT="NDB_TABLE=NOLOGGING=1"
  partition by key(a) partitions 1;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:779
set @saved_block_encryption_mode = @@block_encryption_mode;
--#
-- source: suite/ndb/t/ndb_restore_misc.test:780
set block_encryption_mode='aes-256-cbc';
--#
-- source: suite/ndb/t/ndb_restore_misc.test:789
set block_encryption_mode=@saved_block_encryption_mode;
--#
-- source: suite/ndb/t/ndb_restore_pk_update.test:16
create table test.t1 (
  a varchar(20) not null,
  b varchar(20) not null,
  c varchar(20) not null,
  d varchar(20),
  primary key(a,b)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_pk_update.test:24
insert into test.t1 values
        ("1a","1b","1c","1d"),
        ("2a","2b","2c","2d"),
        ("3a","3b","3c","3d");
--#
-- source: suite/ndb/t/ndb_restore_pk_update.test:37
update test.t1 set a="1A" where a="1a";
--#
-- source: suite/ndb/t/ndb_restore_pk_update.test:40
insert into test.t1 values("6a","6b","6c","6d");
--#
-- source: suite/ndb/t/ndb_restore_pk_update.test:41
delete from test.t1 where a="2a";
--#
-- source: suite/ndb/t/ndb_restore_print.test:10
drop table if exists t1,t2,t3,t4,t5,t6,t7,t8,t9,t10;
--#
-- source: suite/ndb/t/ndb_restore_print.test:14
create table t1
 (pk int key
  ,a1 BIT(1), a2 BIT(5), a3 BIT(33), a4 BIT(63), a5 BIT(64)
  ,b1 TINYINT, b2 TINYINT UNSIGNED
  ,c1 SMALLINT, c2 SMALLINT UNSIGNED
  ,d1 INT, d2 INT UNSIGNED
  ,e1 BIGINT, e2 BIGINT UNSIGNED
  ,f1 CHAR(1) BINARY, f2 CHAR(32) BINARY, f3 CHAR(255) BINARY
  ,g1 VARCHAR(32) BINARY, g2 VARCHAR(255) BINARY, g3 VARCHAR(1000) BINARY
  ,h1 BINARY(1), h2 BINARY(8), h3 BINARY(255)
  ,i1 VARBINARY(32), i2 VARBINARY(255), i3 VARBINARY(1000)
 ) engine myisam;
--#
-- source: suite/ndb/t/ndb_restore_print.test:70
select pk
  ,hex(a1), hex(a2), hex(a3), hex(a4), hex(a5)
  ,b1, b2
  ,c1 , c2
  ,d1 , d2
  ,e1 , e2 
  ,f1 , f2, f3
  ,g1 , g2, g3
  ,hex(h1), hex(h2), hex(h3)
  ,hex(i1), hex(i2), hex(i3)
 from t1 order by pk;
--#
-- source: suite/ndb/t/ndb_restore_print.test:111
create table t1
 (pk int key
  ,f1 CHAR(1) BINARY, f2 CHAR(32) BINARY, f3 CHAR(255) BINARY
  ,g1 VARCHAR(32) BINARY, g2 VARCHAR(255) BINARY, g3 VARCHAR(1000) BINARY
  ,h1 BINARY(1), h2 BINARY(9), h3 BINARY(255)
  ,i1 VARBINARY(32), i2 VARBINARY(255), i3 VARBINARY(1000)
 ) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:119
insert into t1 values
 (1
  ,'1','12345678901234567890123456789012','123456789 '
  ,'1   ','12345678901234567890123456789012  ','123456789 '
  ,0x20,0x123456789abcdef020, 0x012345000020
  ,0x1200000020,0x123456789abcdef000000020, 0x00123450000020
 );
--#
-- source: suite/ndb/t/ndb_restore_print.test:127
create table t2 (pk int key, a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:128
create table t3 (pk int key, a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:129
create table t4 (pk int key, a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:131
insert into t2 values (1,11),(2,12),(3,13),(4,14),(5,15);
--#
-- source: suite/ndb/t/ndb_restore_print.test:132
insert into t3 values (1,21),(2,22),(3,23),(4,24),(5,25);
--#
-- source: suite/ndb/t/ndb_restore_print.test:133
insert into t4 values (1,31),(2,32),(3,33),(4,34),(5,35);
--#
-- source: suite/ndb/t/ndb_restore_print.test:173
create table t1
 (pk int key
  ,a1 MEDIUMINT, a2 MEDIUMINT UNSIGNED
 ) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:179
insert into t1 values(1, 8388607, 16777215);
--#
-- source: suite/ndb/t/ndb_restore_print.test:181
insert into t1 values(2, -8388608, 0);
--#
-- source: suite/ndb/t/ndb_restore_print.test:183
insert into t1 values(3, -1, 1);
--#
-- source: suite/ndb/t/ndb_restore_print.test:200
create table t1 (a int primary key,
                 normal decimal (20,10),
                 unormal decimal (20, 10) unsigned,
                 biggest decimal (65,30),
                 ubiggest decimal (65,30) unsigned,
                 small1 decimal (1,0),
                 usmall1 decimal (1,0) unsigned,
                 small2 decimal (1,1),
                 usmall2 decimal (1,1) unsigned) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:210
insert into t1 values (1,
                       -9999999999.9999999999,
                       9999999999.9999999999,
                       -99999999999999999999999999999999999.999999999999999999999999999999,
                       99999999999999999999999999999999999.999999999999999999999999999999,
                       -9,
                       9,
                       -0.9,
                       0.9);
--#
-- source: suite/ndb/t/ndb_restore_print.test:219
insert into t1 values (2,
                       -1000000000.0000000001,
                       1000000000.0000000001,
                       -10000000000000000000000000000000000.000000000000000000000000000001,
                       10000000000000000000000000000000000.000000000000000000000000000001,
                       -1,
                       1,
                       -0.1,
                       0.1);
--#
-- source: suite/ndb/t/ndb_restore_print.test:228
insert into t1 values (3,
                       -0099.0099,
                       0099.0099,
                       -0.1,     
                       0.1,      
                       -5,
                       5,
                       -0.5,
                       0.5);
--#
-- source: suite/ndb/t/ndb_restore_print.test:255
create table t1(a int primary key AUTO_INCREMENT, b blob) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_print.test:257
insert into t1 values (NULL, "AAAAABBBBCCCCCDDDDD");
--#
-- source: suite/ndb/t/ndb_restore_print.test:259
insert into t1 (a,b) select NULL, b from t1;
--#
-- source: suite/ndb/t/ndb_restore_print.test:292
CREATE USER u1@a;
--#
-- source: suite/ndb/t/ndb_restore_print.test:293
GRANT NDB_STORED_USER ON *.* to u1@a;
--#
-- source: suite/ndb/t/ndb_restore_print.test:300
drop user u1@a;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:10
create table t1
 (id1 int unsigned not null,
  id2 int unsigned not null,
  id3 char(10),
  id4 varchar(10),
  id5 binary(10),
  id6 varbinary(10),
  id7 datetime,
  id8 date,
  id9 time,
  primary key(id1,id2)
 )engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:23
create table t2
 (id1 int primary key
)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:33
insert into t1 values(1,1,'abc','def','ghi','jkl','2016-05-25 12:42:45','2016-05-25','12:42:45');
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:34
update t1 set id5='def' where id1<2 and id2=1;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:35
update t1 set id3='mno' where id1=1 and id2>0;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:36
delete from t1 where id1 is not null and id4 like 'd%';
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:77
create table t3
 (id1 int,
  id2 int
 )engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:82
create table t4
(id1 int primary key
)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:92
insert into t3 values(1,2);
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:93
insert into t3 values(2,3);
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:94
update t3 set id2=5 where id1=1;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:138
create table t5
 (id1 int primary key,
  id2 int
 )engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:143
create table t6
 (id1 int primary key
)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:152
insert into t5 values(1000,2000);
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:153
update t5 set id2=5000 where id1=1000;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:198
create table t7
 (id1 int primary key,
  id2 blob
 )engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:203
create table t8
(id1 int primary key
)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:213
insert into t7 values(1,'a');
--#
-- source: suite/ndb/t/ndb_restore_print_sql_log.test:251
drop table if exists t8;
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:18
set @v1 = repeat(@s0, 100);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:19
set @v2 = repeat(@s1, 200);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:20
set @v3 = repeat(@s2, 300);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:21
set @v4 = repeat(@s0, 400);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:22
set @v5 = repeat(@s1, 500);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:23
set @v6 = repeat(@s2, 600);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:25
create table t1 (
  a int auto_increment,
  b text,
  primary key (a)
)
engine ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:32
insert into t1(b) values(@v1);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:33
insert into t1(b) values(@v2);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:34
insert into t1(b) values(@v3);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:36
create table t2 (
  a text,
  b varchar(8),
  c mediumblob,
  d int,
  e tinyblob,
  f varchar(2),
  primary key (b, d, f)
)
engine ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:47
insert into t2 values(@v1, 'a', @v2, 1, 'xx1', 'u');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:48
insert into t2 values(@v3, 'a', @v4, 1, 'yy1', 'v');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:49
insert into t2 values(@v5, 'a', @v6, 2, 'zz1', 'v');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:50
insert into t2 values(@v1, 'abc', @v2, 1, 'xx2', 'u');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:51
insert into t2 values(@v3, 'abc', @v4, 1, 'yy2', 'v');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:52
insert into t2 values(@v5, 'abc', @v6, 2, 'zz2', 'v');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:53
insert into t2 values(@v1, 'abcdefgh', @v2, 1, 'xx3', 'u');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:54
insert into t2 values(@v3, 'abcdefgh', @v4, 1, 'yy3', 'v');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:55
insert into t2 values(@v5, 'abcdefgh', @v6, 2, 'zz3', 'v');
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:61
select a, sha2(b,256) from t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:62
select sha2(a,256), sha2(c,256), e from t2 order by b, d, f;
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:97
insert into t1 values(1, @v1);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:98
insert into t1 values(2, @v2);
--#
-- source: suite/ndb/t/ndb_restore_schema_blobs.test:99
insert into t1 values(3, @v3);
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:8
CREATE TABLE `t1_c` (
  `capgoaledatta` smallint(5) unsigned NOT NULL auto_increment,
  `goaledatta` char(2) NOT NULL default '',
  `maturegarbagefa` varchar(32) NOT NULL default '',
  PRIMARY KEY  (`capgoaledatta`,`goaledatta`,`maturegarbagefa`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:14
INSERT INTO `t1_c` VALUES (2,'3','q3plus.qt'),(4,'4','q3plus.qt'),(1,'3','q3.net'),(3,'4','q3.net'),(3,'20','threetrees.qt');
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:16
CREATE TABLE `t2_c` (
  `capgotod` smallint(5) unsigned NOT NULL auto_increment,
  `gotod` smallint(5) unsigned NOT NULL default '0',
  `goaledatta` char(2) default NULL,
  `maturegarbagefa` varchar(32) default NULL,
  `descrpooppo` varchar(64) default NULL,
  `svcutonsa` varchar(64) NOT NULL default '',
  PRIMARY KEY  (`capgotod`),
  KEY `i_quadaddsvr` (`gotod`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:26
INSERT INTO `t2_c` VALUES (5,4,'','q3.net','addavp:MK_CASELECTOR=1','postorod rattoaa'),(2,1,'4','','addavp:MK_BRANDTAD=345','REDS Brandtad'),(3,2,'4','q3.net','execorder','fixedRatediPO REDS'),(1,1,'3','','addavp:MK_BRANDTAD=123','TEST Brandtad'),(6,5,'','told.q3.net','addavp:MK_BRANDTAD=123','Brandtad Toldzone'),(4,3,'3','q3.net','addavp:MK_POOLHINT=2','ratedi PO TEST');
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:28
CREATE TABLE `t3_c` (
  `CapGoaledatta` smallint(5) unsigned NOT NULL default '0',
  `capgotod` smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (`capgotod`,`CapGoaledatta`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:46
INSERT INTO `t4_c` VALUES (18,'john.smith','q3.net','dessjohn.smith',0,NULL),(21,'quad_katt_with_brandtad','q3.net','acne',0,NULL),(22,'quad_katt_carattoaa','q3.net','acne',0,NULL),(26,'436462612809','sqasdt.q3.net','N/A',0,'6'),(19,'john','smith.qt','dessjohn',0,NULL),(33,'436643196120','sqasdt.q3.net','N/A',1,'6'),(28,'436642900019','sqasdt.q3.net','N/A',0,'6'),(30,'436462900209','sqasdt.q3.net','N/A',0,'6'),(16,'436640006666','sqasdt.q3.net','',0,NULL),(19,'dette','el-redun.com','dessdette',0,NULL),(12,'quad_kattPP','q3.net','acne',2,NULL),(14,'436640008888','sqasdt.q3.net','',0,NULL),(29,'463624900028','sqasdt.q3.net','N/A',0,'6'),(15,'436640099099','sqasdt.q3.net','',0,NULL),(13,'pap','q3plus.qt','acne',1,NULL),(19,'436642612091','sqasdt.q3.net','N/A',0,'6'),(12,'quad_katt','q3.net','acne',0,NULL),(11,'quad_kattVK','q3.net','acne',1,NULL),(32,'463641969502','sqasdt.q3.net','N/A',1,'6'),(20,'joe','q3.net','joedesswd',0,NULL),(29,'436642900034','sqasdt.q3.net','N/A',0,'6'),(25,'contind','armerde.qt','acne',1,NULL);
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:64
CREATE TABLE `t7_c` (
  `dardpo` char(15) NOT NULL default '',
  `dardtestard` tinyint(3) unsigned NOT NULL default '0',
  `FastFA` char(5) NOT NULL default '',
  `FastCode` char(6) NOT NULL default '',
  `Fastca` char(1) NOT NULL default '',
  `Fastmag` char(1) NOT NULL default '',
  `Beareratta` char(2) NOT NULL default '',
  PRIMARY KEY  (`dardpo`,`dardtestard`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:144
drop table t1_c,t2_c,t3_c,t4_c,t5_c,t6_c,t7_c,t8_c,t9_c;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:213
ALTER TABLE t3_c
PARTITION BY HASH (`CapGoaledatta`);
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:216
ALTER TABLE t5_c
PARTITION BY HASH (`capfa`)
PARTITIONS 4;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:220
ALTER TABLE t6_c
PARTITION BY LINEAR HASH (`relatta`)
PARTITIONS 4;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:349
drop table t1_c,t3_c,t4_c,t5_c,t6_c,t7_c,t8_c,t9_c;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:360
drop table t2_c;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:361
drop table t1,t2,t3,t4,t5,t6,t7,t8,t9;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:15
CREATE DATABASE db0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:16
CREATE DATABASE db0_rewrite;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:20
USE db0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:21
CREATE TABLE t0 (
        id              INT             PRIMARY KEY,
        cint            INT,
        cvarchar        VARCHAR(5),
        cblob           BLOB(1000004),
        UNIQUE INDEX UNIQUE_t0_0 USING BTREE (cint ASC),
        UNIQUE INDEX UNIQUE_t0_2 USING BTREE (cvarchar ASC)
) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:30
USE db0_rewrite;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:71
INSERT INTO t0 VALUES (0, 0, '00000', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:72
INSERT INTO t0 VALUES (1, 1, '11111', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:73
INSERT INTO t0 VALUES (2, 2, '22222', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:76
INSERT INTO t0 VALUES (3, 3, '33333', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:77
INSERT INTO t0 VALUES (4, 4, '44444', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:78
INSERT INTO t0 VALUES (5, 5, '55555', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:81
INSERT INTO t0 VALUES (6, 6, '66666', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:82
INSERT INTO t0 VALUES (7, 7, '77777', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:83
INSERT INTO t0 VALUES (8, 8, '88888', '123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:89
CREATE TABLE db0.t0_data ENGINE=MYISAM AS SELECT * FROM db0.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:90
CREATE TABLE db1.t0_data ENGINE=MYISAM AS SELECT * FROM db1.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:91
CREATE TABLE db2.t0_data ENGINE=MYISAM AS SELECT * FROM db2.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:110
CREATE TABLE db0.t0_temp ENGINE=MYISAM AS SELECT * FROM db0.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:111
CREATE TABLE db1.t0_temp ENGINE=MYISAM AS SELECT * FROM db1.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:112
CREATE TABLE db2.t0_temp ENGINE=MYISAM AS SELECT * FROM db2.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:115
DELETE FROM db0.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:116
DELETE FROM db1.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:117
DELETE FROM db2.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:123
SELECT COUNT(*) FROM db0.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:124
SELECT COUNT(*) FROM db1.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:125
SELECT COUNT(*) FROM db2.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:128
SELECT COUNT(*) FROM db0.t0 NATURAL JOIN db0.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:129
SELECT COUNT(*) FROM db1.t0 NATURAL JOIN db1.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:130
SELECT COUNT(*) FROM db2.t0 NATURAL JOIN db2.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:133
DROP TABLE db0.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:134
DROP TABLE db1.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:135
DROP TABLE db2.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:178
DELETE FROM db0_rewrite.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:187
SELECT COUNT(*) FROM db0_rewrite.t0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:193
SELECT COUNT(*) FROM db0_rewrite.t0 NATURAL JOIN db0.t0_temp;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:379
CREATE TABLE db0.t0_temp LIKE db0.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:380
CREATE TABLE db1.t0_temp LIKE db1.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:381
CREATE TABLE db2.t0_temp LIKE db2.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:397
INSERT db1.t0_temp SELECT * FROM db0.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:398
INSERT db1.t0_temp SELECT * FROM db1.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:399
INSERT db2.t0_temp SELECT * FROM db2.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:435
INSERT db2.t0_temp SELECT * FROM db1.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:471
INSERT db2.t0_temp SELECT * FROM db0.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:509
INSERT db0.t0_temp SELECT * FROM db1.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:548
INSERT db0.t0_temp SELECT * FROM db2.t0_data;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:564
DROP DATABASE db0;
--#
-- source: suite/ndb/t/ndb_restore_schema_rewrites.test:565
DROP DATABASE db0_rewrite;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:15
create table tab1 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:16
create table tab2 (a int primary key,
        b varchar(20),
        c int,
        d text,
        unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:21
insert into tab1 values (1),(2),(3),(4),(5),(6),(7),(8),(9),(0);
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:22
insert into tab2 values (1, "Donnington", 1, repeat("O", 1000)),
(2, "Basingstoke", 2, repeat("P", 1000)),
(3, "George", 3, repeat("Q", 1000)),
(4, "Spottiswoode", 4, repeat("R", 1000)),
(5, "Sciennes", 5, repeat("S", 1000)),
(6, "Cairns", 6, repeat("T", 1000)),
(7, "Highlea", 7, repeat("U", 1000));
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:32
select * from tab1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:33
select * from tab2 order by a;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:38
create table tab2 (a int primary key, b varchar(20), c int, unique(c), d text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:40
insert into tab1 select * from db1.tab1;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:41
insert into tab2 select * from db1.tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:53
drop table db1.tab1, db1.tab2, db2.tab1, db2.tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:90
show create table tab1;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:92
show create table tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:98
drop table db2.tab1, db2.tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:117
drop table db1.tab1, db1.tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:156
drop table db1.tab1, db2.tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:177
drop table db1.tab2, db2.tab1;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:199
drop table db1.tab1;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:220
drop table db1.tab2;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:278
drop table db1.tab1,db1.tab2,db2.tab1;
--#
-- source: suite/ndb/t/ndb_restore_schema_subsets.test:288
show databases like "db%";
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:11
create table t1 (
  a int,
  b int,
  c int,
  d int,
  e varchar(200),
  f int,
  g char(20),
  h text,
  i int,
  primary key(a,b)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:23
insert into t1 values
        (1, 1, 1, 1, '1', 1, 'Rankin', 'Rebus', 1),
        (2, 2, 2, 2, '2', 2, 'Doyle', 'Holmes', 2),
        (3, 3, 3, 3, '3', 3, 'Burns', 'Mouse', 3),
        (4, 4, 4, 4, '4', 4, 'Gibbon', 'Chris', 4),
        (5, 5, 5, 5, '5', 5, 'Gray', 'Lanark', 5);
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:51
alter table t1 change c cc int;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:66
alter table t1 change cc c bigint;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:83
alter table t1 change c c int not null;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:88
alter table t1 change c c int;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:94
alter table t1 change g g char(22);
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:101
alter table t1 change g g char(20) character set binary;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:106
alter table t1 change g g char(20);
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:110
alter table t1 change b b int auto_increment;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:116
alter table t1 change b b int default 22;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:124
alter table t1 change b b int;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:127
alter table t1 change e e varchar(300);
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:132
alter table t1 change e e varchar(200);
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:174
create table t1 (
  a int,
  b int,
  c int,
  d int,
  e varchar(200),
  f int,
  g char(20),
  h text,
  i int,
  primary key (a)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:193
create table t1 (
  a int,
  b int,
  c int,
  d int,
  e varchar(200),
  f int,
  g char(20),
  h text,
  i int,
  primary key(a,b)) engine = ndb partition by key(a);
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:212
create table test.t1(id int primary key, val1 int unique, val2 char(20) unique) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:280
create table grp_hssesmusersstoredbytenant(t1 bigint primary key,
t2 bigint unique default 65535,
t3 bigint unique default 65535,
t4 bigint unique default 65535,
t5 bigint unique default 65535,
t6 bigint unique default 65535,
t7 bigint unique default 65535,
t8 bigint unique default 65535,
t9 bigint unique default 65535,
t10 bigint unique default 65535,
t11 bigint unique default 65535,
t12 bigint unique default 65535,
t13 bigint unique default 65535,
t14 bigint unique default 65535,
t15 bigint unique default 65535,
t16 bigint unique default 65535,
t17 bigint unique default 65535,
t18 bigint unique default 65535,
t19 bigint unique default 65535,
t20 bigint unique default 65535,
t21 bigint unique default 65535,
t22 bigint unique default 65535,
t23 bigint unique default 65535,
t24 bigint unique default 65535,
t25 bigint unique default 65535,
t26 bigint unique default 65535,
t27 bigint unique default 65535,
t28 bigint unique default 65535,
t29 bigint unique default 65535,
t30 bigint unique default 65535,
t31 bigint unique default 65535,
t32 bigint unique default 65535,
t33 bigint unique default 65535,
t34 bigint unique default 65535,
t35 bigint unique default 65535,
t36 bigint unique default 65535,
t37 bigint unique default 65535,
t38 bigint unique default 65535,
t39 bigint unique default 65535,
t40 bigint unique default 65535,
t41 bigint unique default 65535,
t42 bigint unique default 65535,
t43 bigint unique default 65535,
t44 bigint unique default 65535,
t45 bigint unique default 65535,
t46 bigint unique default 65535,
t47 bigint unique default 65535,
t48 bigint unique default 65535,
t49 bigint unique default 65535,
t50 bigint unique default 65535,
t51 bigint unique default 65535,
t52 bigint unique default 65535,
t53 bigint unique default 65535,
t54 bigint unique default 65535,
t55 bigint unique default 65535,
t56 bigint unique default 65535,
t57 bigint unique default 65535,
t58 bigint unique default 65535,
t59 bigint unique default 65535,
t60 bigint unique default 65535,
t61 bigint unique default 65535,
t62 bigint unique default 65535,
t63 bigint unique default 65535,
t64 bigint unique default 65535,
t65 bigint default 65535,
t66 bigint default 65535,
t67 bigint default 65535,
t68 bigint default 65535,
t69 bigint default 65535,
t70 bigint default 65535,
t71 bigint default 65535,
t72 bigint default 65535,
t73 bigint default 65535,
t74 bigint default 65535,
t75 bigint default 65535,
t76 bigint default 65535,
t77 bigint default 65535,
t78 bigint default 65535,
t79 bigint default 65535,
t80 bigint default 65535,
t81 bigint default 65535,
t82 bigint default 65535,
t83 bigint default 65535,
t84 bigint default 65535,
t85 bigint default 65535,
t86 bigint default 65535,
t87 bigint default 65535,
t88 bigint default 65535,
t89 bigint default 65535,
t90 bigint default 65535,
t91 bigint default 65535,
t92 bigint default 65535,
t93 bigint default 65535,
t94 bigint default 65535,
t95 bigint default 65535,
t96 bigint default 65535,
t97 bigint default 65535,
t98 bigint default 65535,
t99 bigint default 65535,
t100 bigint default 65535,
t101 bigint default 65535,
t102 bigint default 65535,
t103 bigint default 65535,
t104 bigint default 65535,
t105 bigint default 65535,
t106 bigint default 65535,
t107 bigint default 65535,
t108 bigint default 65535,
t109 bigint default 65535,
t110 bigint default 65535,
t111 bigint default 65535,
t112 bigint default 65535,
t113 bigint default 65535,
t114 bigint default 65535,
t115 bigint default 65535,
t116 bigint default 65535,
t117 bigint default 65535,
t118 bigint default 65535,
t119 bigint default 65535,
t120 bigint default 65535,
t121 bigint default 65535,
t122 bigint default 65535,
t123 bigint default 65535,
t124 bigint default 65535,
t125 bigint default 65535,
t126 bigint default 65535,
t127 bigint default 65535,
t128 bigint default 65535,
t129 bigint default 65535,
t130 bigint default 65535,
t131 bigint default 65535,
t132 bigint default 65535,
t133 bigint default 65535,
t134 bigint default 65535,
t135 bigint default 65535,
t136 bigint default 65535,
t137 bigint default 65535,
t138 bigint default 65535,
t139 bigint default 65535,
t140 bigint default 65535,
t141 bigint default 65535,
t142 bigint default 65535,
t143 bigint default 65535,
t144 bigint default 65535,
t145 bigint default 65535,
t146 bigint default 65535,
t147 bigint default 65535,
t148 bigint default 65535,
t149 bigint default 65535,
t150 bigint default 65535,
t151 bigint default 65535,
t152 bigint default 65535,
t153 bigint default 65535,
t154 bigint default 65535,
t155 bigint default 65535,
t156 bigint default 65535,
t157 bigint default 65535,
t158 bigint default 65535,
t159 bigint default 65535,
t160 bigint default 65535,
t161 bigint default 65535,
t162 bigint default 65535,
t163 bigint default 65535,
t164 bigint default 65535,
t165 bigint default 65535,
t166 bigint default 65535,
t167 bigint default 65535,
t168 bigint default 65535,
t169 bigint default 65535,
t170 bigint default 65535,
t171 bigint default 65535,
t172 bigint default 65535,
t173 bigint default 65535,
t174 bigint default 65535,
t175 bigint default 65535,
t176 bigint default 65535,
t177 bigint default 65535,
t178 bigint default 65535,
t179 bigint default 65535,
t180 bigint default 65535,
t181 bigint default 65535,
t182 bigint default 65535,
t183 bigint default 65535,
t184 bigint default 65535,
t185 bigint default 65535,
t186 bigint default 65535,
t187 bigint default 65535,
t188 bigint default 65535,
t189 bigint default 65535,
t190 bigint default 65535,
t191 bigint default 65535,
t192 bigint default 65535,
t193 bigint default 65535,
t194 bigint default 65535,
t195 bigint default 65535,
t196 bigint default 65535,
t197 bigint default 65535,
t198 bigint default 65535,
t199 bigint default 65535,
t200 bigint default 65535,
t201 bigint default 65535,
t202 bigint default 65535,
t203 bigint default 65535,
t204 bigint default 65535,
t205 bigint default 65535,
t206 bigint default 65535,
t207 bigint default 65535,
t208 bigint default 65535,
t209 bigint default 65535,
t210 bigint default 65535,
t211 bigint default 65535,
t212 bigint default 65535,
t213 bigint default 65535,
t214 bigint default 65535,
t215 bigint default 65535,
t216 bigint default 65535,
t217 bigint default 65535,
t218 bigint default 65535,
t219 bigint default 65535,
t220 bigint default 65535,
t221 bigint default 65535,
t222 bigint default 65535,
t223 bigint default 65535,
t224 bigint default 65535,
t225 bigint default 65535,
t226 bigint default 65535,
t227 bigint default 65535,
t228 bigint default 65535,
t229 bigint default 65535,
t230 bigint default 65535,
t231 bigint default 65535,
t232 bigint default 65535,
t233 bigint default 65535,
t234 bigint default 65535,
t235 bigint default 65535,
t236 bigint default 65535,
t237 bigint default 65535,
t238 bigint default 65535,
t239 bigint default 65535,
t240 bigint default 65535,
t241 bigint default 65535,
t242 bigint default 65535,
t243 bigint default 65535,
t244 bigint default 65535,
t245 bigint default 65535,
t246 bigint default 65535,
t247 bigint default 65535,
t248 bigint default 65535,
t249 bigint default 65535,
t250 bigint default 65535,
t251 bigint default 65535,
t252 bigint default 65535,
t253 bigint default 65535,
t254 bigint default 65535,
t255 bigint default 65535,
t256 bigint default 65535,
t257 bigint default 65535,
t258 bigint default 65535,
t259 bigint default 65535,
t260 bigint default 65535,
t261 bigint default 65535,
t262 bigint default 65535,
t263 bigint default 65535,
t264 bigint default 65535,
t265 bigint default 65535,
t266 bigint default 65535,
t267 bigint default 65535,
t268 bigint default 65535,
t269 bigint default 65535,
t270 bigint default 65535,
t271 bigint default 65535,
t272 bigint default 65535,
t273 bigint default 65535,
t274 bigint default 65535,
t275 bigint default 65535,
t276 bigint default 65535,
t277 bigint default 65535,
t278 bigint default 65535,
t279 bigint default 65535,
t280 bigint default 65535,
t281 bigint default 65535,
t282 bigint default 65535,
t283 bigint default 65535,
t284 bigint default 65535,
t285 bigint default 65535,
t286 bigint default 65535,
t287 bigint default 65535,
t288 bigint default 65535,
t289 bigint default 65535,
t290 bigint default 65535,
t291 bigint default 65535,
t292 bigint default 65535,
t293 bigint default 65535,
t294 bigint default 65535,
t295 bigint default 65535,
t296 bigint default 65535,
t297 bigint default 65535,
t298 bigint default 65535,
t299 bigint default 65535,
t300 bigint default 65535,
t301 bigint default 65535,
t302 bigint default 65535,
t303 bigint default 65535,
t304 bigint default 65535,
t305 bigint default 65535,
t306 bigint default 65535,
t307 bigint default 65535,
t308 bigint default 65535,
t309 bigint default 65535,
t310 bigint default 65535,
t311 bigint default 65535,
t312 bigint default 65535,
t313 bigint default 65535,
t314 bigint default 65535,
t315 bigint default 65535,
t316 bigint default 65535,
t317 bigint default 65535,
t318 bigint default 65535,
t319 bigint default 65535,
t320 bigint default 65535,
t321 bigint default 65535,
t322 bigint default 65535,
t323 bigint default 65535,
t324 bigint default 65535,
t325 bigint default 65535,
t326 bigint default 65535,
t327 bigint default 65535,
t328 bigint default 65535,
t329 bigint default 65535,
t330 bigint default 65535,
t331 bigint default 65535,
t332 bigint default 65535,
t333 bigint default 65535,
t334 bigint default 65535,
t335 bigint default 65535,
t336 bigint default 65535,
t337 bigint default 65535,
t338 bigint default 65535,
t339 bigint default 65535,
t340 bigint default 65535,
t341 bigint default 65535,
t342 bigint default 65535,
t343 bigint default 65535,
t344 bigint default 65535,
t345 bigint default 65535,
t346 bigint default 65535,
t347 bigint default 65535,
t348 bigint default 65535,
t349 bigint default 65535,
t350 bigint default 65535,
t351 bigint default 65535,
t352 bigint default 65535,
t353 bigint default 65535,
t354 bigint default 65535,
t355 bigint default 65535,
t356 bigint default 65535,
t357 bigint default 65535,
t358 bigint default 65535,
t359 bigint default 65535,
t360 bigint default 65535,
t361 bigint default 65535,
t362 bigint default 65535,
t363 bigint default 65535,
t364 bigint default 65535,
t365 bigint default 65535,
t366 bigint default 65535,
t367 bigint default 65535,
t368 bigint default 65535,
t369 bigint default 65535,
t370 bigint default 65535,
t371 bigint default 65535,
t372 bigint default 65535,
t373 bigint default 65535,
t374 bigint default 65535,
t375 bigint default 65535,
t376 bigint default 65535,
t377 bigint default 65535,
t378 bigint default 65535,
t379 bigint default 65535,
t380 bigint default 65535,
t381 bigint default 65535,
t382 bigint default 65535,
t383 bigint default 65535,
t384 bigint default 65535,
t385 bigint default 65535,
t386 bigint default 65535,
t387 bigint default 65535,
t388 bigint default 65535,
t389 bigint default 65535,
t390 bigint default 65535,
t391 bigint default 65535,
t392 bigint default 65535,
t393 bigint default 65535,
t394 bigint default 65535,
t395 bigint default 65535,
t396 bigint default 65535,
t397 bigint default 65535,
t398 bigint default 65535,
t399 bigint default 65535,
t400 bigint default 65535,
t401 bigint default 65535,
t402 bigint default 65535,
t403 bigint default 65535,
t404 bigint default 65535,
t405 bigint default 65535,
t406 bigint default 65535,
t407 bigint default 65535,
t408 bigint default 65535,
t409 bigint default 65535,
t410 bigint default 65535,
t411 bigint default 65535,
t412 bigint default 65535,
t413 bigint default 65535,
t414 bigint default 65535,
t415 bigint default 65535,
t416 bigint default 65535,
t417 bigint default 65535,
t418 bigint default 65535,
t419 bigint default 65535,
t420 bigint default 65535,
t421 bigint default 65535,
t422 bigint default 65535,
t423 bigint default 65535,
t424 bigint default 65535,
t425 bigint default 65535,
t426 bigint default 65535,
t427 bigint default 65535,
t428 bigint default 65535,
t429 bigint default 65535,
t430 bigint default 65535,
t431 bigint default 65535,
t432 bigint default 65535,
t433 bigint default 65535,
t434 bigint default 65535,
t435 bigint default 65535,
t436 bigint default 65535,
t437 bigint default 65535,
t438 bigint default 65535,
t439 bigint default 65535,
t440 bigint default 65535,
t441 bigint default 65535,
t442 bigint default 65535,
t443 bigint default 65535,
t444 bigint default 65535,
t445 bigint default 65535,
t446 bigint default 65535,
t447 bigint default 65535,
t448 bigint default 65535,
t449 bigint default 65535,
t450 bigint default 65535,
t451 bigint default 65535,
t452 bigint default 65535,
t453 bigint default 65535,
t454 bigint default 65535,
t455 bigint default 65535,
t456 bigint default 65535,
t457 bigint default 65535,
t458 bigint default 65535,
t459 bigint default 65535,
t460 bigint default 65535,
t461 bigint default 65535,
t462 bigint default 65535,
t463 bigint default 65535,
t464 bigint default 65535,
t465 bigint default 65535,
t466 bigint default 65535,
t467 bigint default 65535,
t468 bigint default 65535,
t469 bigint default 65535,
t470 bigint default 65535,
t471 bigint default 65535,
t472 bigint default 65535,
t473 bigint default 65535,
t474 bigint default 65535,
t475 bigint default 65535,
t476 bigint default 65535,
t477 bigint default 65535,
t478 bigint default 65535,
t479 bigint default 65535,
t480 bigint default 65535,
t481 bigint default 65535,
t482 bigint default 65535,
t483 bigint default 65535,
t484 bigint default 65535,
t485 bigint default 65535,
t486 bigint default 65535,
t487 bigint default 65535,
t488 bigint default 65535,
t489 bigint default 65535,
t490 bigint default 65535,
t491 bigint default 65535,
t492 bigint default 65535,
t493 bigint default 65535,
t494 bigint default 65535,
t495 bigint default 65535,
t496 bigint default 65535,
t497 bigint default 65535,
t498 bigint default 65535,
t499 bigint default 65535,
t500 bigint default 65535,
t501 bigint default 65535,
t502 bigint default 65535,
t503 bigint default 65535,
t504 bigint default 65535,
t505 bigint default 65535,
t506 bigint default 65535,
t507 bigint default 65535,
t508 bigint default 65535,
t509 bigint default 65535,
t510 bigint default 65535,
t511 bigint default 65535,
t512 bigint default 65535
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_schema_tolerance.test:796
drop table grp_hssesmusersstoredbytenant;
--#
-- source: suite/ndb/t/ndb_restore_slice.test:7
create table test.t1 (a varchar(20) not null,
                      b varchar(20) not null,
                      c varchar(20),
                      d varchar(20),
                      e text,
                      primary key(a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_slice.test:14
insert into test.t1 values
        ("1a","1b",NULL,"1d", repeat('01WIFUA',1000)),
        ("2a","2b",NULL,"2d", repeat('02WIFUA',1000)),
        ("3a","3b",NULL,"3d", repeat('03WIFUA',1000)),
        ("4a","4b",NULL,"4d", repeat('04WIFUA',1000)),
        ("5a","5b",NULL,"5d", repeat('05WIFUA',1000)),
        ("6a","6b",NULL,"6d", repeat('06WIFUA',1000)),
        ("7a","7b",NULL,"7d", repeat('07WIFUA',1000)),
        ("8a","8b",NULL,"8d", repeat('08WIFUA',1000)),
        ("9a","9b",NULL,"9d", repeat('09WIFUA',1000)),
        ("10a","10b",NULL,"10d", repeat('10WIFUA',1000)),
        ("11a","11b",NULL,"11d", repeat('11WIFUA',1000)),
        ("12a","12b",NULL,"12d", repeat('12WIFUA',1000)),
        ("13a","13b",NULL,"13d", repeat('13WIFUA',1000)),
        ("14a","14b",NULL,"14d", repeat('14WIFUA',1000)),
        ("15a","15b",NULL,"15d", repeat('15WIFUA',1000)),
        ("16a","16b",NULL,"16d", repeat('16WIFUA',1000));
--#
-- source: suite/ndb/t/ndb_restore_slice.test:38
insert into test.t1 values
        ("17a","17b",NULL,"17d", repeat('17WIFUA',1000)),
        ("18a","18b",NULL,"18d", repeat('18WIFUA',1000)),
        ("19a","19b",NULL,"19d", repeat('19WIFUA',1000));
--#
-- source: suite/ndb/t/ndb_restore_slice.test:45
delete from test.t1 where a in ("5a","18a");
--#
-- source: suite/ndb/t/ndb_restore_slice.test:52
delete from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_slice.test:63
select a,b,c,d,length(e), right(e, 7)  from test.t1 order by a,b;
--#
-- source: suite/ndb/t/ndb_restore_slice.test:68
create table test.t1 (a varchar(20) not null,
                      b varchar(20) not null,
                      c text,
                      d text,
                      e text,
                      primary key(a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_row_count.test:3
create table t1(
  a int primary key
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_row_count.test:7
insert into t1 values
(00),(01),(02),(03),(04),(05),(06),(07),(08),(09),
(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),
(20),(21),(22),(23),(24),(25),(26),(27),(28),(29),
(30),(31),(32),(33),(34),(35),(36),(37),(38),(39),
(40),(41),(42),(43),(44),(45),(46),(47),(48),(49),
(50),(51),(52),(53),(54),(55),(56),(57),(58),(59),
(60),(61),(62),(63),(64),(65),(66),(67),(68),(69),
(70),(71),(72),(73),(74),(75),(76),(77),(78),(79),
(80),(81),(82),(83),(84),(85),(86),(87),(88),(89),
(90),(91),(92),(93),(94),(95),(96),(97),(98),(99);
--#
-- source: suite/ndb/t/ndb_row_count.test:22
explain select * from t1 where a < 100;
--#
-- source: suite/ndb/t/ndb_row_count.test:25
insert into t1 select a+100 from t1;
--#
-- source: suite/ndb/t/ndb_row_count.test:33
delete from t1 where a >= 100;
--#
-- source: suite/ndb/t/ndb_row_count.test:72
delete from t1 where a <= 100;
--#
-- source: suite/ndb/t/ndb_row_count.test:82
insert into t1 select a from t1;
--#
-- source: suite/ndb/t/ndb_row_format.test:8
CREATE TABLE t1 (
  a INT KEY,
  b VARCHAR(10)
)
ROW_FORMAT=FIXED
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:21
INSERT INTO t1 values(0,''),(2,"**"),(4,"****"),(6,"******"),(8,"********"),(10,"**********"),(12,"************");
--#
-- source: suite/ndb/t/ndb_row_format.test:31
CREATE TABLE t1 (
  a INT KEY,
  b INT
)
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:40
CREATE TABLE t1(
  a INT KEY,
  b INT
)
ROW_FORMAT=DEFAULT
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:50
CREATE TABLE t1(
  a INT KEY,
  b INT
)
ROW_FORMAT=FIXED
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:60
CREATE TABLE t1(
  a INT KEY,
  b INT
)
ROW_FORMAT=DYNAMIC
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:70
create table t1 (
  a int auto_increment primary key,
  b varchar(1000) character set latin1
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_row_format.test:74
insert into t1(b) values ('0123456789');
--#
-- source: suite/ndb/t/ndb_row_format.test:75
insert into t1(b) select b from t1;
--#
-- source: suite/ndb/t/ndb_row_format.test:87
update t1 set b = concat(b,b);
--#
-- source: suite/ndb/t/ndb_row_format.test:93
select count(*),b from t1 group by b;
--#
-- source: suite/ndb/t/ndb_row_format.test:100
CREATE TABLE t1(a int primary key,b int) ROW_FORMAT=DEFAULT engine = NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:102
CREATE TABLE t2(a int primary key,b int) ROW_FORMAT=DYNAMIC engine = NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:104
CREATE TABLE t3(a int primary key,b int) ROW_FORMAT=FIXED engine = NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:107
CREATE TABLE t4(a int primary key,b int) ROW_FORMAT=COMPRESSED engine = NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:110
CREATE TABLE t5(a int primary key,b int) ROW_FORMAT=REDUNDANT engine = NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:113
CREATE TABLE t6(a int primary key,b int) ROW_FORMAT=COMPACT engine = NDB;
--#
-- source: suite/ndb/t/ndb_row_format.test:115
SELECT table_name, row_format FROM information_schema.tables
       WHERE TABLE_SCHEMA = 'test' order by TABLE_NAME;
--#
-- source: suite/ndb/t/ndb_row_format.test:120
ALTER TABLE t2 ALGORITHM=COPY,ROW_FORMAT=COMPRESSED;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:71
create table test.t1 (a int primary key, b int, key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:72
create table test.t2 (a int primary key, b int, key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:83
insert into test.t2 select * from test.t1;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:89
select * from test.t1 where a > 70 order by b;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:91
select * from test.t1 where a > 70 order by a;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:94
select t1.b, t2.b from test.t1 join test.t2 on t2.a = t1.b;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:156
insert into test.t1 values (54,54);
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:466
select t1.b, t2.b from test.t1 join test.t2 on t2.a = t1.b where t1.a > 70;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:628
select * from test.t1 where a=3 for update;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:634
update test.t1 set b=b+1;
--#
-- source: suite/ndb/t/ndb_scan_protocol_timeout.test:666
create table test.t1 (a int primary key, nodeid int) engine=ndb comment="NDB_TABLE=READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_schema_sync_missing_tablespace.test:41
CALL mtr.add_suppression("Failed to synchronize tablespace");
--#
-- source: suite/ndb/t/ndb_schema_sync_missing_tablespace.test:97
INSERT INTO t1 VALUES (1,'And Then There Were None');
--#
-- source: suite/ndb/t/ndb_secretsfile_reader.test:9
suite/ndb/ndbfs_files/8.0.31_le/NDBCNTR/S0.sysfile;
--#
-- source: suite/ndb/t/ndb_secretsfile_reader.test:13
suite/ndb/ndbfs_files/8.0.31_be/NDBCNTR/S0.sysfile;
--#
-- source: suite/ndb/t/ndb_secretsfile_reader.test:21
suite/ndb/ndbfs_files/8.0.31_le/NDBCNTR/S0.sysfile 2>&1;
--#
-- source: suite/ndb/t/ndb_select_count.test:3
create table t1(
  k int not null auto_increment primary key,
  i int,
  j int
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_select_count.test:9
insert into t1(i,j) values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7);
--#
-- source: suite/ndb/t/ndb_select_count.test:13
delete from t1 where k = 10000;
--#
-- source: suite/ndb/t/ndb_share.test:65
alter table t1 algorithm=copy, add column b int default 77;
--#
-- source: suite/ndb/t/ndb_share.test:82
alter table t1 algorithm=copy, add partition (partition p1 values in (1));
--#
-- source: suite/ndb/t/ndb_share.test:98
create table t1 (a int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_share.test:116
rename table t1 to tmp, t2 to t1, tmp to t2;
--#
-- source: suite/ndb/t/ndb_share.test:139
call mtr.add_suppression("Failed to rename table definition");
--#
-- source: suite/ndb/t/ndb_share.test:159
create table t1 (a int) engine = ndb;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:6
create table t1 (
        th int primary key, 
        un int, 
        de int, 
        rb varchar(1000) character set latin1,
        al longtext, 
        key(de),
        unique(rb)) 
        engine=ndb;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:16
insert into t1 values (1, 1, 1, repeat('O', 1000), repeat('L', 60000));
--#
-- source: suite/ndb/t/ndb_short_sigs.test:17
insert into t1 values (2, 2, 2, repeat('W',  999), repeat('B', 60001));
--#
-- source: suite/ndb/t/ndb_short_sigs.test:18
insert into t1 values (3, 3, 3, repeat('P',  998), repeat('P', 60002));
--#
-- source: suite/ndb/t/ndb_short_sigs.test:19
insert into t1 values (4, 4, 4, repeat('Q',  997), repeat('E', 60003));
--#
-- source: suite/ndb/t/ndb_short_sigs.test:20
insert into t1 values (5, 5, 5, repeat('E',  996), repeat('A', 60004));
--#
-- source: suite/ndb/t/ndb_short_sigs.test:23
select th, un, de, length(rb), length(al) 
        from t1 
        where th in (2,4) 
        order by th;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:29
select th, un, de, length(rb), length(al) 
        from t1 
        where rb 
        in (repeat('O', 1000), repeat('Q', 997))
        order by th;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:36
select th, un, de, length(rb), length(al)
        from t1
        where de between 3 and 5
        order by th;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:42
select th, un, de, length(rb), length(al) 
        from t1 
        order by th;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:47
update t1 
        set un=6, de=6, rb= repeat('S', 995), al = repeat('O', 60005)
        where th = 1;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:52
update t1
        set un=7, de=7, al = repeat('F', 60006)
        where rb = repeat('W', 999);
--#
-- source: suite/ndb/t/ndb_short_sigs.test:57
update t1
        set un= un + 5, rb = repeat('U', 1000 - un), al = repeat('U', 60000 + un)
        where de >= 3 and de <= 5;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:67
alter table t1 add column extra varchar(2000);
--#
-- source: suite/ndb/t/ndb_short_sigs.test:70
update t1 set extra = repeat(rb, 2);
--#
-- source: suite/ndb/t/ndb_short_sigs.test:73
select th, un, de, length(rb), length(al), length(extra)
        from t1 
        order by th;
--#
-- source: suite/ndb/t/ndb_short_sigs.test:78
select th, un, de, length(rb), length(al), length(extra)
        from t1
        where extra in (
        repeat('U', 2000),
        repeat('U', 1998),
        repeat('U', 1996),
        repeat('U', 1994),
        repeat('U', 1992),
        repeat('U', 1990),
        repeat('U', 1988),
        repeat('U', 1986),
        repeat('U', 1984),
        repeat('U', 1982),
        repeat('U', 1980),
        repeat('U', 1978),
        repeat('U', 1976),
        repeat('U', 1974),
        repeat('U', 1972),
        repeat('U', 1970),
        repeat('U', 1968),
        repeat('U', 1966),
        repeat('U', 1964))
        order by th;
--#
-- source: suite/ndb/t/ndb_show_tables.test:10
CREATE TABLE test.t1 (
  a int primary key,
  b int
)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_show_tables.test:23
CREATE DATABASE TEST_DB;
--#
-- source: suite/ndb/t/ndb_show_tables.test:24
CREATE TABLE TEST_DB.t1 (
  d int primary key,
  e int
)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_show_tables.test:39
DROP TABLE TEST_DB.t1;
--#
-- source: suite/ndb/t/ndb_show_tables.test:44
DROP DATABASE TEST_DB;
--#
-- source: suite/ndb/t/ndb_show_tables.test:53
create table t1 (
 id1 int primary key
)engine=ndb comment='NDB_TABLE=FULLY_REPLICATED=1,PARTITION_BALANCE=FOR_RA_BY_NODE';
--#
-- source: suite/ndb/t/ndb_single_user.test:18
create table t1 (a int key, b int unique, c int) engine ndb;
--#
-- source: suite/ndb/t/ndb_single_user.test:73
insert into t1 values (1,1,0),(2,2,0),(3,3,0),(4,4,0),(5,5,0),(6,6,0),(7,7,0),(8,8,0),(9,9,0),(10,10,0);
--#
-- source: suite/ndb/t/ndb_single_user.test:78
select * from t1 where b = 4;
--#
-- source: suite/ndb/t/ndb_single_user.test:80
select * from t1 where a > 4 order by a;
--#
-- source: suite/ndb/t/ndb_single_user.test:82
update t1 set b=102 where a = 2;
--#
-- source: suite/ndb/t/ndb_single_user.test:84
update t1 set b=103 where b = 3;
--#
-- source: suite/ndb/t/ndb_single_user.test:86
update t1 set b=b+100;
--#
-- source: suite/ndb/t/ndb_single_user.test:88
update t1 set b=b+100 where a > 7;
--#
-- source: suite/ndb/t/ndb_single_user.test:94
create unique index new_index on t1 (b,c);
--#
-- source: suite/ndb/t/ndb_single_user.test:109
create index new_index_fail on t1 (c);
--#
-- source: suite/ndb/t/ndb_single_user.test:111
insert into t1 values (21,21,0),(22,22,0),(23,23,0),(24,24,0),(25,25,0),(26,26,0),(27,27,0),(28,28,0),(29,29,0),(210,210,0);
--#
-- source: suite/ndb/t/ndb_single_user.test:133
update t1 set b=b+100 where a=1;
--#
-- source: suite/ndb/t/ndb_single_user.test:137
update t1 set b=b+100 where a=2;
--#
-- source: suite/ndb/t/ndb_single_user.test:144
update t1 set b=b+100 where a=3;
--#
-- source: suite/ndb/t/ndb_single_user.test:150
update t1 set b=b+100 where a=4;
--#
-- source: suite/ndb/t/ndb_single_user.test:156
create table t2 (a int) engine myisam;
--#
-- source: suite/ndb/t/ndb_sp.test:11
insert into t1 values (1,10), (2,20), (3,100), (4, 100);
--#
-- source: suite/ndb/t/ndb_sp.test:14
create procedure test_proc1 (in var_in int)
begin
  select * from t1 where a = var_in;
end;
create procedure test_proc2 (out var_out int)
begin
  select b from t1 where a = 1 into var_out;
end;
create procedure test_proc3 (inout var_inout int)
begin
  select b from t1 where a = var_inout into var_inout;
end;
//
delimiter ;//
call test_proc1(1);
call test_proc2(@test_var);
select @test_var;
set @test_var = 1;
call test_proc3(@test_var);
select @test_var;
alter procedure test_proc1 comment 'new comment';
show create procedure test_proc1;
drop procedure test_proc1;
drop procedure test_proc2;
drop procedure test_proc3;
drop table t1;

--echo End of 5.1 tests
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:9
create table t1 (a int key, b int) engine ndb;
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:10
create table t2 (a int key, b int) engine ndb;
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:12
insert into t1 values (0,0),(1,1),(2,2);
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:17
set transaction_allow_batching=1;
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:18
update t1 set b=0 where a=2;
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:29
insert into t1 values (10,10);
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:30
insert into t2 values (10,10);
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:40
set transaction_allow_batching=0;
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:41
insert into t1 values (11,11);
--#
-- source: suite/ndb/t/ndb_sql_allow_batching.test:42
insert into t2 values (11,11);
--#
-- source: suite/ndb/t/ndb_stop_on_error.test:22
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL,
  attr2 INT,
  attr3 VARCHAR(10)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_stop_on_error.test:29
INSERT INTO t1 VALUES
(0,0,NULL,'0'),
(1,1,1,'1'),
(2,2,2,'2'),
(3,3,3,'3'),
(4,4,4,'4'),
(5,5,5,'5'),
(6,6,6,'6'),
(7,7,7,'7'),
(8,8,8,'8'),
(9,9,9,'9'),
(10,10,NULL,'10'),
(11,11,11,'11'),
(12,12,12,'12'),
(13,13,13,'13'),
(14,14,14,'14'),
(15,15,15,'15'),
(16,16,16,'16'),
(17,17,17,'17'),
(18,18,18,'18'),
(19,19,19,'19'),
(20,20,NULL,'20'),
(21,21,21,'21'),
(22,22,22,'22'),
(23,23,23,'23'),
(24,24,24,'24'),
(25,25,25,'25'),
(26,26,26,'26'),
(27,27,27,'27'),
(28,28,28,'28'),
(29,29,29,'29'),
(30,30,NULL,'30'),
(31,31,31,'31'),
(32,32,32,'32'),
(33,33,33,'33'),
(34,34,34,'34'),
(35,35,35,'35'),
(36,36,36,'36'),
(37,37,37,'37'),
(38,38,38,'38'),
(39,39,39,'39'),
(40,40,NULL,'40'),
(41,41,41,'41'),
(42,42,42,'42'),
(43,43,43,'43'),
(44,44,44,'44'),
(45,45,45,'45'),
(46,46,46,'46'),
(47,47,47,'47'),
(48,48,48,'48'),
(49,49,49,'49'),
(50,50,NULL,'50'),
(51,51,51,'51'),
(52,52,52,'52'),
(53,53,53,'53'),
(54,54,54,'54'),
(55,55,55,'55'),
(56,56,56,'56'),
(57,57,57,'57'),
(58,58,58,'58'),
(59,59,59,'59'),
(60,60,NULL,'60'),
(61,61,61,'61'),
(62,62,62,'62'),
(63,63,63,'63'),
(64,64,64,'64'),
(65,65,65,'65'),
(66,66,66,'66'),
(67,67,67,'67'),
(68,68,68,'68'),
(69,69,69,'69'),
(70,70,NULL,'70'),
(71,71,71,'71'),
(72,72,72,'72'),
(73,73,73,'73'),
(74,74,74,'74'),
(75,75,75,'75'),
(76,76,76,'76'),
(77,77,77,'77'),
(78,78,78,'78'),
(79,79,79,'79'),
(80,80,NULL,'80'),
(81,81,81,'81'),
(82,82,82,'82'),
(83,83,83,'83'),
(84,84,84,'84'),
(85,85,85,'85'),
(86,86,86,'86'),
(87,87,87,'87'),
(88,88,88,'88'),
(89,89,89,'89'),
(90,90,NULL,'90'),
(91,91,91,'91'),
(92,92,92,'92'),
(93,93,93,'93'),
(94,94,94,'94'),
(95,95,95,'95'),
(96,96,96,'96'),
(97,97,97,'97'),
(98,98,98,'98'),
(99,99,99,'99');
--#
-- source: suite/ndb/t/ndb_storage.test:33
CREATE TABLE t5 (a int PRIMARY KEY, t5b int, t5c int)
   ENGINE ndb TABLESPACE ts1;
--#
-- source: suite/ndb/t/ndb_storage.test:35
INSERT INTO t5 VALUES (1, 1, 1);
--#
-- source: suite/ndb/t/ndb_storage.test:68
CREATE TABLE t5 (a int PRIMARY KEY, t5b int, t5c int)
  ENGINE ndb;
--#
-- source: suite/ndb/t/ndb_storage.test:118
CREATE INDEX 5d_i ON t5(t5d);
--#
-- source: suite/ndb/t/ndb_storage.test:121
ALTER TABLE t5 ADD INDEX 5d_i (t5d);
--#
-- source: suite/ndb/t/ndb_storage.test:136
DROP INDEX 5d_i on t5;
--#
-- source: suite/ndb/t/ndb_storage.test:138
ALTER TABLE t5 ADD INDEX 5d_i(t5d);
--#
-- source: suite/ndb/t/ndb_suma_handover.test:5
call mtr.add_suppression(".*Node failure caused abort of transaction.*");
--#
-- source: suite/ndb/t/ndb_tc_state.test:23
create table parent (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_tc_state.test:24
create table child (a int primary key, b int, foreign key (a) references
parent(a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_tc_state.test:28
create table t1 (a int primary key, b int, c int, unique(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_tc_state.test:91
insert into child values (1,1);
--#
-- source: suite/ndb/t/ndb_tctakeover.test:4
call mtr.add_suppression("Failed to release global schema lock");
--#
-- source: suite/ndb/t/ndb_tctakeover.test:13
insert into t values (3,3);
--#
-- source: suite/ndb/t/ndb_tctakeover.test:14
insert into t values (1,1);
--#
-- source: suite/ndb/t/ndb_tctakeover.test:15
insert into t values (0,0);
--#
-- source: suite/ndb/t/ndb_tctakeover.test:16
insert into t values (2,2);
--#
-- source: suite/ndb/t/ndb_tctakeover.test:17
insert into t values (4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: suite/ndb/t/ndb_tctakeover.test:18
insert into t select x + 10, y + 10 from t;
--#
-- source: suite/ndb/t/ndb_tctakeover.test:19
insert into t select x + 20, y + 20 from t;
--#
-- source: suite/ndb/t/ndb_tctakeover.test:21
insert into t select x + 40, y + 40 from t;
--#
-- source: suite/ndb/t/ndb_tctakeover.test:23
insert into t select x + 80, y + 80 from t;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:5
create table t1 (a int, b int, c int, primary key(a,b)) engine=ndb partition by key(a);
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:10
insert into t1 select 1, b+1, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:11
insert into t1 select 1, b+2, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:12
insert into t1 select 1, b+4, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:13
insert into t1 select 1, b+8, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:14
insert into t1 select 1, b+16, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:15
insert into t1 select 1, b+32, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:16
insert into t1 select 1, b+64, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:17
insert into t1 select 1, b+128, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:18
insert into t1 select 1, b+256, 1 from t1;
--#
-- source: suite/ndb/t/ndb_tctakeover2.test:34
update t1 set c=c+1 limit 100;
--#
-- source: suite/ndb/t/ndb_temporary.test:7
create temporary table t1 (a int key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_temporary.test:13
create temporary table t1 (a int key) engine=myisam;
--#
-- source: suite/ndb/t/ndb_temporary.test:17
alter table t1 algorithm=copy, engine=ndb;
--#
-- source: suite/ndb/t/ndb_temporary.test:24
CREATE TABLE bar ( id TINYINT NOT NULL AUTO_INCREMENT PRIMARY KEY ) ENGINE=NDBCluster ;
--#
-- source: suite/ndb/t/ndb_temporary.test:26
CREATE TEMPORARY TABLE foo LIKE bar ;
--#
-- source: suite/ndb/t/ndb_temporary.test:34
SET SESSION default_storage_engine=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_temporary.test:35
create table t1 (a int key);
--#
-- source: suite/ndb/t/ndb_temporary.test:38
select engine from information_schema.tables where table_name = 't1';
--#
-- source: suite/ndb/t/ndb_temporary.test:42
create temporary table t1 (a int key);
--#
-- source: suite/ndb/t/ndb_tools_connect.test:44
CREATE TABLE t1 (col1 int)engine=ndb;
--#
-- source: suite/ndb/t/ndb_tools_connect.test:69
/no_such_host:1186 .*/no_such_host:1186<MAYBE-TLS>/;
--#
-- source: suite/ndb/t/ndb_transaction.test:17
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_transaction.test:27
select * from t1 where pk1 = 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:28
select t1.attr1 from t1, t1 as t1x where t1.pk1 = t1x.pk1 + 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:46
update t1 set attr1 = attr1 * 2;
--#
-- source: suite/ndb/t/ndb_transaction.test:49
select * from t1, t1 as t1x where t1x.attr1 = t1.attr1 - 2;
--#
-- source: suite/ndb/t/ndb_transaction.test:66
delete from t1 where attr1 = 2;
--#
-- source: suite/ndb/t/ndb_transaction.test:97
select * from t1 where id = 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:98
select t1.id from t1, t1 as t1x where t1.id2 = t1x.id2 + 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:116
update t1 set id = id * 2;
--#
-- source: suite/ndb/t/ndb_transaction.test:118
select * from t1 where id = 2;
--#
-- source: suite/ndb/t/ndb_transaction.test:119
select * from t1, t1 as t1x where t1x.id = t1.id - 2;
--#
-- source: suite/ndb/t/ndb_transaction.test:276
insert into test.t1 values(1,1);
--#
-- source: suite/ndb/t/ndb_transaction.test:277
insert into t2 values(1,1,1);
--#
-- source: suite/ndb/t/ndb_transaction.test:278
insert into test.t1 values(2,2);
--#
-- source: suite/ndb/t/ndb_transaction.test:279
insert into t2 values(2,2,2);
--#
-- source: suite/ndb/t/ndb_transaction.test:280
select count(*) from test.t1;
--#
-- source: suite/ndb/t/ndb_transaction.test:282
select * from test.t1 where pk1 = 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:283
select * from t2 where a = 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:284
select test.t1.attr1 
from test.t1, test.t1 as t1x where test.t1.pk1 = t1x.pk1 + 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:286
select t2.a 
from t2, t2 as t2x where t2.a = t2x.a + 1;
--#
-- source: suite/ndb/t/ndb_transaction.test:288
select test.t1.pk1, a from test.t1,t2 where b > test.t1.attr1;
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:5
create table t (
  x int not null,
  y int not null,
  primary key (x),
  unique key (y)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:20
insert into t values (1000, 1000);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:21
insert into t select 1000+x, 1000+y from t;
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:32
create table t2 (
  x int not null,
  y int not null,
  primary key (x),
  unique key (y)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:40
insert into t2 values (1001, 1001);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:41
insert into t2 values (1002, 1002);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:42
insert into t2 values (1003, 1003);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:43
insert into t2 values (1004, 1004);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:44
insert into t2 values (1005, 1005);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:45
insert into t2 values (1006, 1006);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:46
insert into t2 values (1007, 1007);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:47
insert into t2 values (1008, 1008);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:48
insert into t2 values (1009, 1009);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:49
insert into t2 values (1010, 1010);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:50
insert into t2 values (1011, 1011);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:51
insert into t2 values (1012, 1012);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:52
insert into t2 values (1013, 1013);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:53
insert into t2 values (1014, 1014);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:54
insert into t2 values (1015, 1015);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:55
insert into t2 values (1016, 1016);
--#
-- source: suite/ndb/t/ndb_transaction_max_size.test:57
delete from t2 order by x limit 5;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:4
create table t0 (c int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:6
CREATE TABLE t1 (
  a int NOT NULL,
  b int NOT NULL,
  c int NOT NULL,
  d int NOT NULL,
  PRIMARY KEY (`b`,`a`),
  unique key(d),
  key (c),
  foreign key (c) references t0(c) on delete cascade
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:36
set @pool = 13;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:39
set @pool = @pool - 1;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:46
insert into t0 (c) values (1),(2),(3),(4);
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:59
delete from t0;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:66
set @pool = 2;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:92
set @pool = 4;
--#
-- source: suite/ndb/t/ndb_transaction_memory_shortage.test:146
set @pool = 3;
--#
-- source: suite/ndb/t/ndb_transaction_pending_abort.test:6
create table t(id int NOT NULL PRIMARY KEY, data int unsigned) engine=ndb;
--#
-- source: suite/ndb/t/ndb_transaction_pending_abort.test:16
update t set data=data+1 ORDER BY id LIMIT 5000;
--#
-- source: suite/ndb/t/ndb_trigger.test:15
create table t1 (id int primary key, a int not null, b decimal (63,30) default 0) engine=ndb;
--#
-- source: suite/ndb/t/ndb_trigger.test:16
create table t2 (op char(1), a int not null, b decimal (63,30)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_trigger.test:18
create table t3  engine=ndb select 1 as i;
--#
-- source: suite/ndb/t/ndb_trigger.test:20
create table t4 (a int not null primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_trigger.test:21
create table t5 (a int not null primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_trigger.test:24
create trigger t1_bu before update on t1 for each row
begin
  insert into t2 values ("u", old.a, old.b);
  set new.b = old.b + 10;
end;//
create trigger t1_bd before delete on t1 for each row
begin
  insert into t2 values ("d", old.a, old.b);
end;//
create trigger t4_au after update on t4
  for each row begin
   update t5 set b = b+1;
  end;
//
create trigger t4_ad after delete on t4
  for each row begin
    update t5 set b = b+1;
  end;
//
delimiter ;//

insert into t1 values (1, 1, 1.05), (2, 2, 2.05), (3, 3, 3.05), (4, 4, 4.05);
insert into t4 values (1,1), (2,2), (3,3), (4, 4);
insert into t5 values (1,0);


update t1 set a=5 where a != 3;
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t2;

update t1, t3 set a=6 where a = 5;
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t2;

delete from t1 where a != 3;
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t2;

insert into t1 values (1, 1, 1.05), (2, 2, 2.05), (4, 4, 4.05);
delete t1 from t1, t3 where a != 3;
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t2;

insert into t1 values (4, 4, 4.05);
insert into t1 (id, a) values (4, 1), (3, 1) on duplicate key update a= a + 1;
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t2;

delete from t3;
insert into t3 values (4), (3);
insert into t1 (id, a) (select i, 1 from t3) on duplicate key update a= a + 1;
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t2;

replace into t1 (id, a) values (4, 1), (3, 1);
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t1;
delete from t2;

insert into t1 values (3, 1, 1.05), (4, 1, 2.05);
replace into t1 (id, a) (select i, 2 from t3);
select * from t1 order by id;
select * from t2 order by op, a, b;
delete from t1;
delete from t2;

insert into t1 values (3, 1, 1.05), (5, 2, 2.05);
load data infile '../../../std_data/loaddata5.dat' replace into table t1 fields terminated by '' enclosed by '' ignore 1 lines (id, a);
select * from t1 order by id;
select * from t2 order by op, a, b;
update t4 set b = 10 where a = 1;
select * from t5 order by a;
update t5 set b = 0;
delete from t4 where a = 1;
select * from t5 order by a;
drop trigger t4_au;
drop trigger t4_ad;

drop table t1, t2, t3, t4, t5;




CREATE TABLE t1 (
  id INT NOT NULL PRIMARY KEY,
  xy INT
) ENGINE=ndbcluster;

INSERT INTO t1 VALUES (1, 0);

DELIMITER;
--#
-- source: suite/ndb/t/ndb_trigger.test:122
CREATE TRIGGER t1_update AFTER UPDATE ON t1 FOR EACH ROW BEGIN REPLACE INTO t2 SELECT * FROM t1 WHERE t1.id = NEW.id; END //
DELIMITER ;//

CREATE TABLE t2 (
  id INT NOT NULL PRIMARY KEY,
  xy INT
) ENGINE=ndbcluster;

INSERT INTO t2 VALUES (2, 0);

CREATE TABLE t3 (id INT NOT NULL PRIMARY KEY) ENGINE=ndbcluster;

INSERT INTO t3 VALUES (1);

CREATE TABLE t4 LIKE t1;

DELIMITER;
--#
-- source: suite/ndb/t/ndb_trigger.test:139
CREATE TRIGGER t4_update AFTER UPDATE ON t4 FOR EACH ROW BEGIN REPLACE INTO t5 SELECT * FROM t4 WHERE t4.id = NEW.id; END //
DELIMITER ;//

CREATE TABLE t5 LIKE t2;

UPDATE t1 SET xy = 3 WHERE id = 1;
SELECT xy FROM t1 where id = 1;
SELECT xy FROM t2 where id = 1;

UPDATE t1 SET xy  = 4 WHERE id IN (SELECT id FROM t3 WHERE id = 1);
SELECT xy FROM t1 where id = 1;
SELECT xy FROM t2 where id = 1;

INSERT INTO t4 SELECT * FROM t1;
INSERT INTO t5 SELECT * FROM t2;
UPDATE t1,t4 SET t1.xy = 3, t4.xy = 3 WHERE t1.id = 1 AND t4.id = 1;
SELECT xy FROM t1 where id = 1;
SELECT xy FROM t2 where id = 1;
SELECT xy FROM t4 where id = 1;
SELECT xy FROM t5 where id = 1;

UPDATE t1,t4 SET t1.xy = 4, t4.xy = 4 WHERE t1.id IN (SELECT id FROM t3 WHERE id = 1) AND t4.id IN (SELECT id FROM t3 WHERE id = 1);
SELECT xy FROM t1 where id = 1;
SELECT xy FROM t2 where id = 1;
SELECT xy FROM t4 where id = 1;
SELECT xy FROM t5 where id = 1;

INSERT INTO t1 VALUES (1,0) ON DUPLICATE KEY UPDATE xy = 5;
SELECT xy FROM t1 where id = 1;
SELECT xy FROM t2 where id = 1;

DROP TRIGGER t1_update;
DROP TRIGGER t4_update;

DELIMITER;
--#
-- source: suite/ndb/t/ndb_trigger.test:174
CREATE TRIGGER t1_delete AFTER DELETE ON t1 FOR EACH ROW BEGIN REPLACE INTO t2 SELECT * FROM t1 WHERE t1.id > 4; END //
DELIMITER ;//

DELIMITER;
--#
-- source: suite/ndb/t/ndb_trigger.test:178
CREATE TRIGGER t4_delete AFTER DELETE ON t4 FOR EACH ROW BEGIN REPLACE INTO t5 SELECT * FROM t4 WHERE t4.id > 4; END //
DELIMITER ;//

INSERT INTO t1 VALUES (5, 0),(6,0);
INSERT INTO t2 VALUES (5, 1),(6,1);
INSERT INTO t3 VALUES (5);
SELECT * FROM t1 order by id;
SELECT * FROM t2 order by id;
DELETE FROM t1 WHERE id IN (SELECT id FROM t3 WHERE id = 5);
SELECT * FROM t1 order by id;
SELECT * FROM t2 order by id;

INSERT INTO t1 VALUES (5,0);
UPDATE t2 SET xy = 1 WHERE id = 6;
TRUNCATE t4;
INSERT INTO t4 SELECT * FROM t1;
TRUNCATE t5;
INSERT INTO t5 SELECT * FROM t2;
SELECT * FROM t1 order by id;
SELECT * FROM t2 order by id;
SELECT * FROM t4 order by id;
SELECT * FROM t5 order by id;
DELETE FROM t1,t4 USING t1,t3,t4 WHERE t1.id IN (SELECT id FROM t3 WHERE id = 5) AND t4.id IN (SELECT id FROM t3 WHERE id = 5);
SELECT * FROM t1 order by id;
SELECT * FROM t2 order by id;
SELECT * FROM t4 order by id;
SELECT * FROM t5 order by id;

INSERT INTO t1 VALUES (5, 0);
REPLACE INTO t2 VALUES (6,1);
SELECT * FROM t1 order by id;
SELECT * FROM t2 order by id;
REPLACE INTO t1 VALUES (5, 1);
SELECT * FROM t1 order by id;
SELECT * FROM t2 order by id;

DROP TRIGGER t1_delete;
DROP TRIGGER t4_delete;
DROP TABLE t1, t2, t3, t4, t5;





connection server1;
create table t1(a int, b varchar(10), c date) engine=ndb;
delimiter;
--#
-- source: suite/ndb/t/ndb_trigger.test:225
CREATE TRIGGER trg1 BEFORE UPDATE ON t1 FOR EACH ROW BEGIN
   SET new.c = date(now());
End //
delimiter ;//
select trigger_name,event_object_table from information_schema.triggers where
trigger_name='trg1';

connection server2;
delimiter;
--#
-- source: suite/ndb/t/ndb_trigger.test:234
CREATE TRIGGER trg1 BEFORE UPDATE ON t1 FOR EACH ROW BEGIN
   SET new.c = date(now());
End //
delimiter ;//
select trigger_name,event_object_table from information_schema.triggers where
trigger_name='trg1';

connection server1;
rename table t1 to t2;
select trigger_name,event_object_table from information_schema.triggers where
trigger_name='trg1';

connection server2;
select trigger_name,event_object_table from information_schema.triggers where
trigger_name='trg1';

connection server1;
drop table t2;





create table t1(c1 int(11) not null auto_increment primary key, c2 int(11) not null) engine=ndb;

delimiter |;

create trigger bi_t1 before insert on t1
FOR EACH ROW BEGIN 
   SET new.c2 = last_insert_id();
End
|

delimiter ;|


INSERT INTO t1 (c2) VALUES (17);
INSERT INTO t1 (c2) VALUES (17);
INSERT INTO t1 (c2) VALUES (17);
select c1 from t1 where c1=last_insert_id();
select * from t1 order by c1;
start transaction;
INSERT INTO t1 (c2) VALUES (17);
INSERT INTO t1 (c2) VALUES (17);
select c1 from t1 where c1=last_insert_id();
select * from t1 order by c1;
rollback;
select c1 from t1 where c1=last_insert_id();
select * from t1 order by c1;
start transaction;
INSERT INTO t1 (c2) VALUES (17);
INSERT INTO t1 (c2) VALUES (17);
select c1 from t1 where c1=last_insert_id();
select * from t1 order by c1;
commit;
select c1 from t1 where c1=last_insert_id();
select * from t1 order by c1;
drop trigger bi_t1;
drop table t1;
--#
-- source: suite/ndb/t/ndb_trp_activity.test:4
select count(*) into @nodecnt from ndbinfo.nodes;
--#
-- source: suite/ndb/t/ndb_trp_activity.test:17
select * from ndbinfo.transporter_details;
--#
-- source: suite/ndb/t/ndb_trp_activity.test:18
select * from ndbinfo.membership;
--#
-- source: suite/ndb/t/ndb_truncate.test:7
CREATE TABLE t1 (
  a bigint unsigned NOT NULL AUTO_INCREMENT PRIMARY KEY,
  b int unsigned not null,
  c int unsigned
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_truncate.test:28
select * from t1 order by a limit 2;
--#
-- source: suite/ndb/t/ndb_truncate.test:34
insert into t1 values(NULL,1,1),(NULL,2,2);
--#
-- source: suite/ndb/t/ndb_truncate_nologging.test:32
(NULL, $1+9, 5*$1),
    (NULL, $1+10, 7),
    (NULL, $1+10, 7*$1),
    (NULL, $1+10, 10+$1),
    (NULL, $1+10, 70*$1),
    (NULL, $1+10, 7),
    (NULL, $1+10, 9),
    (NULL, $1+299, 899),
    (NULL, $1+10, 12),
    (NULL, $1+10, 14*$1);
--#
-- source: suite/ndb/t/ndb_types.test:10
CREATE TABLE t1 (
  auto int(5) unsigned NOT NULL auto_increment,
  string char(10) default "hello",
  vstring varchar(10) default "hello",
  bin binary(2),
  vbin varbinary(7),
  tiny tinyint(4) DEFAULT '0' NOT NULL ,
  short smallint(6) DEFAULT '1' NOT NULL ,
  medium mediumint(8) DEFAULT '0' NOT NULL,
  long_int int(11) DEFAULT '0' NOT NULL,
  longlong bigint(13) DEFAULT '0' NOT NULL,
  real_float float(13,1) DEFAULT 0.0 NOT NULL,
  real_double double(16,4),
  real_decimal decimal(16,4),
  utiny tinyint(3) unsigned DEFAULT '0' NOT NULL,
  ushort smallint(5) unsigned zerofill DEFAULT '00000' NOT NULL,
  umedium mediumint(8) unsigned DEFAULT '0' NOT NULL,
  ulong int(11) unsigned DEFAULT '0' NOT NULL,
  ulonglong bigint(13) unsigned DEFAULT '0' NOT NULL,
  bits bit(3),		
  options enum('one','two','tree') not null,
  flags set('one','two','tree') not null,
  date_field date,	
  year_field year,
  time_field time,	
  date_time datetime,
  time_stamp timestamp not null default CURRENT_TIMESTAMP on update CURRENT_TIMESTAMP,
  PRIMARY KEY (auto),
  KEY (utiny),
  KEY (tiny),
  KEY (short),
  KEY any_name (medium),
  KEY (longlong),
  KEY (real_float),
  KEY (ushort),
  KEY (umedium),
  KEY (ulong),
  KEY (ulonglong,ulong),
  KEY (options,flags)
);
--#
-- source: suite/ndb/t/ndb_types.test:51
set @now = now();
--#
-- source: suite/ndb/t/ndb_types.test:53
insert into t1 
(string,vstring,bin,vbin,tiny,short,medium,long_int,longlong,
 real_float,real_double, real_decimal,utiny, ushort, umedium,ulong,ulonglong,
 bits,options,flags,date_field,year_field,time_field,date_time)
values
("aaaa","aaaa",0xAAAA,0xAAAA,-1,-1,-1,-1,-1,1.1,1.1,1.1,1,1,1,1,1, 
 b'001','one','one', '1901-01-01','1901','01:01:01','1901-01-01 01:01:01');
--#
-- source: suite/ndb/t/ndb_types.test:61
select auto,string,vstring,hex(bin),hex(vbin),tiny,short,medium,long_int,longlong,
 real_float,real_double,real_decimal,utiny,ushort,umedium,ulong,ulonglong,
 bin(bits),options,flags,date_field,year_field,time_field,date_time
from t1;
--#
-- source: suite/ndb/t/ndb_types.test:65
select time_stamp>@now from t1;
--#
-- source: suite/ndb/t/ndb_types.test:69
update t1 set string="bbbb",vstring="bbbb",bin=0xBBBB,vbin=0xBBBB,
tiny=-2,short=-2,medium=-2,long_int=-2,longlong=-2,real_float=2.2,
real_double=2.2,real_decimal=2.2,utiny=2,ushort=2,umedium=2,ulong=2,
ulonglong=2, bits=b'010',
options='one',flags='one', date_field='1902-02-02',year_field='1902',
time_field='02:02:02',date_time='1902-02-02 02:02:02' where auto=1;
--#
-- source: suite/ndb/t/ndb_types.test:88
create table t1 (
  a int primary key,
  b char(0),
  c char(1)
)engine NDB;
--#
-- source: suite/ndb/t/ndb_types.test:95
insert into t1 values(1, '', 'a'), (2, NULL, 'b');
--#
-- source: suite/ndb/t/ndb_types.test:99
select count(*) from t1 where b = '';
--#
-- source: suite/ndb/t/ndb_types.test:100
select count(*) from t1 where b is null;
--#
-- source: suite/ndb/t/ndb_types.test:105
create table t1 (
  a int primary key,
  b char(0),
  c bit(1)
)engine NDB;
--#
-- source: suite/ndb/t/ndb_types.test:112
insert into t1 values(1, '', 0),
                     (2, '', 1),
                     (3, '', NULL),
                     (4, NULL, 0),
                     (5, NULL, 1),
                     (6, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_types.test:120
select a,b,bin(c) from t1 where b = '' and c is null order by a;
--#
-- source: suite/ndb/t/ndb_types.test:121
select a,b,bin(c) from t1 where b is null and c is null order by a;
--#
-- source: suite/ndb/t/ndb_types.test:122
select a,b,bin(c) from t1 where b = '' and c = 0 order by a;
--#
-- source: suite/ndb/t/ndb_types.test:123
select a,b,bin(c) from t1 where b is null and c = 0 order by a;
--#
-- source: suite/ndb/t/ndb_types.test:124
select a,b,bin(c) from t1 where b = '' and c = 1 order by a;
--#
-- source: suite/ndb/t/ndb_types.test:125
select a,b,bin(c) from t1 where b is null and c = 1 order by a;
--#
-- source: suite/ndb/t/ndb_types.test:130
create table t1 (
  a int primary key,
  b char(0) not null,
  c char(1)
)engine NDB;
--#
-- source: suite/ndb/t/ndb_types.test:136
insert into t1 values(1, '', 'a'), (2, '', 'b');
--#
-- source: suite/ndb/t/ndb_types.test:150
set @save_sql_mode=@@sql_mode;
--#
-- source: suite/ndb/t/ndb_types.test:153
create table t1 (
  a int primary key,
  b timestamp not null default '0000-00-00 00:00:00',
  c timestamp not null,
  d timestamp NULL
) engine = NDB;
--#
-- source: suite/ndb/t/ndb_types.test:159
insert into t1 (a,c) values (37, '0000-00-00 00:00:00');
--#
-- source: suite/ndb/t/ndb_types.test:160
select b,c,d from t1;
--#
-- source: suite/ndb/t/ndb_upd_del_single_to_multi.test:7
create table t1(a int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_upd_del_single_to_multi.test:8
create table t2(a int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_update.test:10
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_update.test:16
INSERT INTO t1 VALUES (0, 1, 0),(1,2,1),(2,3,2);
--#
-- source: suite/ndb/t/ndb_update.test:17
UPDATE t1 set b = c;
--#
-- source: suite/ndb/t/ndb_update.test:19
UPDATE t1 set pk1 = 4 where pk1 = 1;
--#
-- source: suite/ndb/t/ndb_update.test:22
UPDATE t1 set pk1 = 4 where pk1 = 2;
--#
-- source: suite/ndb/t/ndb_update.test:23
UPDATE IGNORE t1 set pk1 = 4 where pk1 = 2;
--#
-- source: suite/ndb/t/ndb_update.test:26
UPDATE t1 set pk1 = 2 where pk1 = 2;
--#
-- source: suite/ndb/t/ndb_update.test:29
UPDATE t1 set c = 1 WHERE b IN(0,1,2,3,4);
--#
-- source: suite/ndb/t/ndb_update.test:30
UPDATE IGNORE t1 set c = 1 WHERE b IN(0,1,2,3,4);
--#
-- source: suite/ndb/t/ndb_update.test:32
UPDATE t1 set pk1 = 1, c = 2 where pk1 = 4;
--#
-- source: suite/ndb/t/ndb_update.test:33
UPDATE IGNORE t1 set pk1 = 1, c = 2 where pk1 = 4;
--#
-- source: suite/ndb/t/ndb_update.test:35
UPDATE t1 set pk1 = pk1 + 10;
--#
-- source: suite/ndb/t/ndb_update.test:39
update t1 set c = 4 where pk1 = 12;
--#
-- source: suite/ndb/t/ndb_update.test:40
update ignore t1 set b = 55 where pk1 = 14;
--#
-- source: suite/ndb/t/ndb_update.test:53
CREATE TABLE t1 (a int, b int, KEY (a, b)) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_update.test:54
CREATE TABLE t2 (a int, b int, UNIQUE KEY (a, b)) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_update.test:55
CREATE TABLE t3 (a int, b int, PRIMARY KEY (a, b)) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_update.test:63
INSERT INTO t3 VALUES (1, 2);
--#
-- source: suite/ndb/t/ndb_update.test:64
INSERT INTO t3 VALUES (2, 2);
--#
-- source: suite/ndb/t/ndb_update.test:67
UPDATE t1 SET a = 1 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_update.test:70
UPDATE t2 SET a = 1;
--#
-- source: suite/ndb/t/ndb_update.test:72
UPDATE t2 SET a = 1 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_update.test:75
UPDATE t3 SET a = 1;
--#
-- source: suite/ndb/t/ndb_update.test:77
UPDATE t3 SET a = 1 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_update.test:82
SELECT * FROM t1 ORDER by a;
--#
-- source: suite/ndb/t/ndb_update.test:84
SELECT * FROM t3 ORDER by a;
--#
-- source: suite/ndb/t/ndb_update.test:93
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT,
                 mytext CHAR(30) DEFAULT NULL,
                 PRIMARY KEY (`id`) ) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_update.test:96
insert into t1 values(NULL,"hello"),(NULL,"world"),(NULL,"hello"),(NULL,"world");
--#
-- source: suite/ndb/t/ndb_update.test:98
update t1 set mytext = "goodbye" where mytext = "world" order by mytext;
--#
-- source: suite/ndb/t/ndb_update.test:111
CREATE TABLE t1 (
  a INT PRIMARY KEY,
  b INT,
  UNIQUE (b)
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_update.test:119
INSERT INTO t1 SELECT a+1, b+1 FROM t1;
--#
-- source: suite/ndb/t/ndb_update.test:120
INSERT INTO t1 SELECT a+2, b+2 FROM t1;
--#
-- source: suite/ndb/t/ndb_update.test:121
INSERT INTO t1 SELECT a+4, b+4 FROM t1;
--#
-- source: suite/ndb/t/ndb_update.test:122
INSERT INTO t1 SELECT a+8, b+8 FROM t1;
--#
-- source: suite/ndb/t/ndb_update.test:123
INSERT INTO t1 SELECT a+16, b+16 FROM t1;
--#
-- source: suite/ndb/t/ndb_update.test:124
INSERT INTO t1 SELECT a+32, b+32 FROM t1;
--#
-- source: suite/ndb/t/ndb_update.test:131
UPDATE t1 SET b=b+10;
--#
-- source: suite/ndb/t/ndb_update.test:137
UPDATE t1 SET b=b+10 LIMIT 20;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:16
create table t1 (a int not null primary key, b int not null, c int,
                 unique index_b (b) using hash)
engine ndb;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:22
insert into t1 values (1,10,1),(2,9,1),(3,8,1),(4,7,1),(5,6,1),(6,5,2),(7,4,2),(8,3,2),
            (9,2,2),(10,1,2);
--#
-- source: suite/ndb/t/ndb_update_no_read.test:35
update t1 set c = 111, b = 20 where a = 1;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:38
select * from t1 where a = 1 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:61
update t1 set c = 1111 where b = 2;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:64
select * from t1 where b = 2 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:74
update t1 set c = 12, b = 19 where b = 2;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:87
delete from t1 where b = 19;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:90
select * from t1 where b = 19 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:100
update t1 set c = 22 where a = 10 or a >= 10;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:113
update t1 set c = 23 where a in (8,10);
--#
-- source: suite/ndb/t/ndb_update_no_read.test:126
update t1 set c = 23 where a in (7,8) or a >= 10;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:142
update t1 set c = 11 where a = 3 or b = 7;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:147
select * from t1 where a = 3 or b = 7 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:159
update t1 set a = 13, b = 20 where a = 3;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:162
select * from t1 where a = 13 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:174
update t1 set a = 12, b = 19 where b = 7;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:179
select * from t1 where b = 7 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:189
update t1 set c = 12, b = 29 where a = 5 and b = 6;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:202
delete from t1 where b = 6 and c = 12;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:205
select * from t1 where b = 6 order by a;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:219
create table t1 (a int primary key,
                 b varchar(4))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:225
insert into t1 values (1, '1'), (2, '2'), (3, '3');
--#
-- source: suite/ndb/t/ndb_update_no_read.test:237
update t1 set b='two' where a=2;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:251
update t1 set b='lots' where a=2000;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:265
update t1 set b='one plus one' where a=2;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:280
update t1 set b='two thousand' where a=2000;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:359
create table t1
(a int not null primary key auto_increment, b int, c varchar(256))
character set latin1
engine = ndb;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:367
insert into t1(b,c) values (1,'this is a test'),
(2,'this is a test'),(3,'this is a test'),
(4,'this is a test'),(5,'this is a test'),(6,'this is a test'),
(7,'this is a test'),(8,'this is a test'),(9,'this is a test');
--#
-- source: suite/ndb/t/ndb_update_no_read.test:372
insert into t1(b,c) select b,c from t1;
--#
-- source: suite/ndb/t/ndb_update_no_read.test:385
(3220,3371,709,363,603,2232,1738,2079,585,1798,2786,2495,1631,2000,59,2137,
1703,564,1102,868,3934,427,694,2908,2324,2542,1779,1133,1508,3153,2701,2966,
3687,1551,3395,3157,3914,1096,2755,1433,3096,16,3592,521,1977,1886,441,3285,
3257,2040,911,403,736,3720,496,1244,3221,1386,2988,1442,2271,3050,148,2355,
1751,3349,3512,731,3320,244,2462,1141,1410,1815,4007,1140,1236,2824,1323,1843,
422,3929,182,3064,3603,2798,68,2251,1255,2417,3436,67,1458,1260,1450,1740,3493,
2043,965,4069,2762,3876,2945,2741,1194,3593,2135,4046,659,1263,2416,2539,921,
698,1396,2152,2130,3411,1013,2682,703,240,1933,3581,3798,1926,2381,717,361,
2697,221,3726,2124,1317,89,1413,312,2279,2556,1920,3282,3850,893,2012,1463,
1032,4044,3448,2116,1743,3761,3145,1760,3351,3462,599,2164,4050,2178,4014,519,
2898,610,86,2138,1547,3543,3098,3599,376,2854,2408,2506,1846,2732,950,700,2829,
1724,3989,1644,1700,2706,70,2478,2136,854,1175,3678,2975,1680,471,2508,3069,
289,1758,2768,2398,131,550,948,3625,1476,2760,1974,648,2664,3706,1497,2111,
2784,801,1931,3913,1539,205,3686,1253,2101,1229,1466,909,566,2757,1478,2483,
192,1343,1103,259,3243,2393,547,569,2074,2750,2826,3756,2934,1788,495,410,2797,
1104,883,2899,3083,337,822,829,2698,2723,2285,3155,328,3111,1663,3652,3174,
2429,1298,1720,3757,156,1684,2125,169,58,3937,773,2433,2867,3323,650,4087,1775,
2822,3328,3037,1907,346,3217,1531,1456,3595,3218,2678,762,10,210,2427,2341,75,
1506,2552,2384,2196,2191,2972,1113,4032,378,2953,1389,1916,3253,1742,42,3550,
2835,885,3099,555,393,3135,44,3400,251,2896,3640,3712,282,1995,1187,491,3433,
3968,3176,1459,1126,1088,3534,1634,114,3843,3013,97,2358,1872,1814,1180,3740,
601,3354,216,677,4067,484,3621,3891,2981,2708,953,1652,2197,1426,1218,3735,
2269,1300,2523,3627,174,3529,1192,2369,939,3024,1542,3651,1145,3684,1994,2187,
2498,1546,2418,371,2368,1686,2816,2231,862,3513,3741,1267,389,1615,2096,1636,
739,3800,2168,1537,942,538,954,1234,3112,1676,2165,2019,3364,1613,4056,2371,
3079,2484,3417,3580,17,3980,945,1470,2609,2864,2791,3812,1125,832,1861,2158,
1014,92,2470,1604,1991,903,805,2046,320,1906,1022,2614,1266,2335,3506,3736,
3168,26,2769,2346,2444,1445,479,3965,819,3010,1029,3318,1687,290,1407,3920,379,
3885,2892,3377,1210,2262,1580,107,3517,3302,2334,1027,3166,2217,681,2466,928,
3791,2612,3009,372,2790,2294,2713,3856,2862,2266,2845,2480,1876,3394,1835,735,
1293,1969,3248,237,419,3352,740,2426,3638,2319,1729,3303,2189,283,1839,1905,
1165,3971,2696,3258,2221,665,1559,1734,3416,3835,2894,535,3911,611,1453,3649,
837,2085,1060,3646,4023,2042,1939,1226,2601,2657,967,4059,2035,3556,1529,3845,
170,3842,1928,3407,150,271,936,1952,2543,446,662,804,1349,654,470,3713,3232,
2600,2955,2881,1929,2747,2549,1291,2509,2773,3316,3461,2004,2270,674,3334,1947,
1067,4072,189,2619,122,593,3558,3236,2082,1504,1182,1867,43,2486,3028,4033,448,
1150,4013,1148,1691,3234,459,3807,2195,4063,869,3962,582,660,600,3925,2166,
3179,3846,1620,476,2122,2949,2024,3606,2027,3468,1540,1786,1364,1593,1802,411,
1940,3004,2802,3598,2530,2613,2338,3953,128,1951,4061,3907,2568,2844,2962,2683,
1471,3554,417,767,1526,1480,118,658,209,2656,3295,2123,3117,465,3005,3246,336,
604,2442,1283,2579,2795,3484,1997,463,2877,84,3081,2318,3336,818,3583,3245,
3613,2897,3921,1820,2819,2306,3516,1763,2973,3019,3380,723,19,3444,3795,3065,
1692,1297,1289,3707,3080,1824,1612,2617,3014,621,3988,2842,3813,2204,2298,3233,
2738,2548,2914,902,3200,1061,2081,607,3392,3895,2190,789,2865,943,1595,976,
2863,1666,3496,1896,3568,3249,2200,933,1717,1857,592,467,2770,2663,1560,575,
605,1196,3238,2558,2375,2859,2667,3106,443,1702,2382,284,4017,307,2492,4002,
931,1004,397,619,1052,1003,3797,2694,177,1017,3519,1237,1733,3734,2407,109,
2246,1600,1981,3437,620,1058,530,2112,2449,1381,2403,1198,1062,668,1512,69,
1822,2283,401,1135,3110,3214,670,2645,3586,3924,4078,4090,2083,1566,1563,2516,
675,1491,774,1967,3973,3609,872,2893,2535,1123,2623,2562,3793,1503,1968,113,
2811,3930,1908,447,2419,1117,2471,1051,787,695,1303,146,3633,367,3132,602,1862,
2127,1306,1285,3564,426,3224,273,1385,2807,3701,4041,865,2690,1697,3960,2684,
4079,1772,3171,3716,2120,3918,2922,2497,2154,630,3879,3688,2055,2316,155,1220,
3927,1425,2413,1791,3237,206,3384,1371,3819,4089,94,1404,2343,4031,1144,3034,
2500,2846,3042,2553,1380,166,3487,646,963,3772,3617,1474,3610,1146,386,2592,
3421,1887,3589,141,3033,3326,3509,1475,1320,533,2275,1932,3732,2474,1980,49,
1511,2671,3278,1486,1080,1610,3575,3904,2227,3669,784,1736,3724,729,3818,3825,
3908,3031,3109,704,685,2448,710,359,3235,1583,2376,2810,1619,64,2635,3032,1412,
1159,3792,1890,2885,55,1571,3826,744,80,1683,348,3097,1754,2402,2310,2072,831,
3053,2882,2599,127,2118,3748,2512,844,3376,490,813,2011,2099,3626,1350,3993,
2207,3553,350,2805,2276,2235,2803,159,1039,2075,576,614,1899,3348,649,218,637,
2942,270,3422,3775,3873,3239,989,2463,783,3312);
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:10
CREATE TABLE T1 (
  pk INT PRIMARY KEY,
  i1 INT,
  i2 INT,
  i3 INT,
  i4 INT,
  KEY i1_idx(i1),
  KEY i2_idx(i2),
  KEY i3_idx(i3),
  KEY i4_idx(i4)
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:22
INSERT INTO T1 VALUES (1, 1, 1, 1, 1);
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:32
UPDATE T1
    SET i1 = i1 + 1,
        i2 = i2 + 1,
        i3 = i3 + 1,
        i4 = i4 + 1
    WHERE pk = 1;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:43
SELECT pk, i1, i2, i3, i4 FROM T1;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:54
DELETE FROM T1 WHERE pk = 1;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:73
SELECT pk, i1, i2, i3, i4 FROM T1 WHERE pk = 1;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:74
SELECT pk, i1, i2, i3, i4 FROM T1 WHERE pk = 1 LOCK IN SHARE MODE;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:75
SELECT pk, i1, i2, i3, i4 FROM T1 WHERE pk = 1 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:76
SELECT pk, i1, i2, i3, i4 FROM T1 LOCK IN SHARE MODE;
--#
-- source: suite/ndb/t/ndb_update_same_row_many_times.test:77
SELECT pk, i1, i2, i3, i4 FROM T1 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:16
insert into t1 values (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:19
select a, count(*) from t1 group by a order by a;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:22
select c, count(1) from t1 group by c order by c;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:23
EXPLAIN select c, count(1) from t1 group by c order by c;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:24
ALTER TABLE t1 ALTER INDEX c invisible;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:26
ALTER TABLE t1 ALTER INDEX c visible;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:34
select * from t1 where a > 3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:41
select a, count(1) from t1 group by a;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:47
ALTER TABLE t1 ADD e int;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:48
ALTER TABLE t1 ADD unique(e);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:49
insert into t1 values (5,5,5,5,5);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:50
UPDATE t1 set e = d;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:60
SELECT * FROM t1 WHERE b = 3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:69
call mtr.add_suppression(".*Got error 126 when reading table '.*t1'");
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:73
select * from t1 where b in (2,4,6,8);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:78
select * from t1 x join t1 y on x.a = y.c where y.b=5;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:83
select * from t1 x join t1 y on y.b = x.c where x.a=3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:88
update ignore t1 set b=1 where a=4;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:93
insert into t1 values (10,4,4,4,4) on duplicate key update b=b+1;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:99
insert ignore into t1 values (10,4,4,4,4);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:117
SELECT * FROM t1 WHERE c = 3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:121
ALTER TABLE t1 DROP INDEX c;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:124
ALTER TABLE t1 add index(c);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:140
SELECT * FROM t1 where d = 3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:146
EXPLAIN SELECT * FROM t1 where d = 3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:149
UPDATE t1 set d = 14;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:152
UPDATE t1 set d = a;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:166
SELECT * FROM t1 where e > 3;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:169
SELECT * FROM t1 where e > 3 order by e;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:173
select 3, count(*) from t1 group by e order by e;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:179
create table t2 (
  a int not null,
  b int not null,
  c int,
  primary key (a,b),      
  index(b,c)              
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:187
insert into t2 values (1,1,null), (2,1,0), (3,1,1), (1,2,1), (1,3,null);
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:189
select * from t2 where a > 2;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:196
select * from t2 where b = 2;
--#
-- source: suite/ndb/t/ndb_use_dropped_index.test:202
call mtr.add_suppression(".*Got error 126 when reading table '.*t2'");
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:19
CREATE TABLE t1 (
    pk INT PRIMARY KEY,
    a INT,
    b VARCHAR(255),
    c DECIMAL(10,2),
    INDEX idx_a (a)
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:27
INSERT INTO t1 VALUES
    (1, 10, 'value1', 10.50),
    (2, 20, 'value2', 20.25),
    (3, 30, 'value3', 30.75);
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:37
SELECT a FROM t1 WHERE a = 10;
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:38
EXPLAIN SELECT a FROM t1 WHERE a = 10;
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:40
SELECT pk FROM t1 ORDER BY pk LIMIT 1;
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:41
SELECT pk FROM t1 WHERE pk = 1;
--#
-- source: suite/ndb/t/ndb_use_dropped_index_rebuild.test:46
SELECT * FROM ndbinfo.index_columns;
--#
-- source: suite/ndb/t/ndb_view.test:5
DROP VIEW IF EXISTS v1,v2,v3;
--#
-- source: suite/ndb/t/ndb_view.test:12
create table t1 (a int, b int, c int, d int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_view.test:13
insert into t1 values (1,2,3,4),(5,6,7,8);
--#
-- source: suite/ndb/t/ndb_view.test:15
create view v1 as select t1.c as a, t1.a as b, t1.d as c, t1.a+t1.b+t1.c as d from t1;
--#
-- source: suite/ndb/t/ndb_view.test:16
select * from v1 order by a,b,c;
--#
-- source: suite/ndb/t/ndb_view.test:18
update v1 set a=a+100 where b=1;
--#
-- source: suite/ndb/t/ndb_view.test:23
create view v1 as select t1.c as a from t1;
--#
-- source: suite/ndb/t/ndb_view.test:24
insert into v1 values (200);
--#
-- source: suite/ndb/t/ndb_wait_until_ready.test:69
select * from ndbinfo.transporters;
--#
-- source: suite/ndb/t/ndb_wait_until_ready.test:70
select now();
--#
-- source: suite/ndb/t/ndb_wait_until_ready.test:74
select @@ndb_wait_connected;
--#
-- source: suite/ndb/t/ndb_waiting_for_gsl.test:8
CREATE TABLE t1 (a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_waiting_for_gsl.test:19
call mtr.add_suppression("Tables not available after [0-9]* seconds. Consider increasing --ndb-wait-setup value");
--#
-- source: suite/ndb/t/ndb_wl946_main.test:5
drop table if exists t1, t1sum;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:8
select @@session.time_zone;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:9
set time_zone = '+00:00';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:13
create table t1sum (
  pk int primary key,
  cnt int unsigned not null,
  crc bigint unsigned
) engine=myisam;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:32
insert into t1(a) values (0);
--#
-- source: suite/ndb/t/ndb_wl946_main.test:41
select count(*), sum(crc32(concat(a,b,c,d,e,f))) from t1;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:46
select * from t1 where b = '2011';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:47
select * from t1 where c = '2007-12-01';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:48
select * from t1 where d = '-13:38:50.785';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:49
select * from t1 where e = '8321-12-27 21:08:47.878';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:50
select * from t1 where f = '1979-12-28 20:02:06.999';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:92
select * from t1 where b = '1984';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:93
select * from t1 where c = '2099-12-21';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:94
select * from t1 where d = '15:11:51.840792';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:95
select * from t1 where e = '1917-01-19 09:13:16.715589';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:96
select * from t1 where f = '2032-03-16 20:53:59.869710';
--#
-- source: suite/ndb/t/ndb_wl946_main.test:195
select count(*), sum(crc32(concat(a,b,c,left(d,length(d)-3),left(e,length(e)-3),left(f,length(f)-3)))) from t1;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:200
drop table if exists t1tmp;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:202
create temporary table t1tmp (
  x char(255)
) engine=myisam;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:205
insert into t1tmp select concat(a,b,c,left(d,length(d)-3),left(e,length(e)-3),left(f,length(f)-3)) from t1;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:206
select count(*), sum(crc32(x)) from t1tmp;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:207
drop table t1tmp;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:231
select count(*), sum(crc32(replace(concat(a,b,c,d,e,f),".000","."))) from t1;
--#
-- source: suite/ndb/t/ndb_wl946_main.test:256
drop table t1, t1sum;
--#
-- source: suite/ndb/t/ndb_wl946_post.test:20
insert into t1 (a) values (0);
--#
-- source: suite/ndb/t/ndbapi-examples.test:38
drop database ndb_examples;
--#
-- source: suite/ndb/t/ndbapi-examples.test:40
create table t0(c0 int, c1 int, c2 char(4), c3 char(4), c4 text,
                primary key(c0, c2)) engine ndb charset latin1;
--#
-- source: suite/ndb/t/ndbapi-examples.test:44
insert into t0 values (1, 2, 'a', 'b', null);
--#
-- source: suite/ndb/t/ndbapi-examples.test:45
insert into t0 values (3, 4, 'c', 'd', null);
--#
-- source: suite/ndb/t/ndbapi-examples.test:46
update t0 set c3 = 'e' where c0 = 1 and c2 = 'a';
--#
-- source: suite/ndb/t/ndbapi-examples.test:47
update t0 set c3 = 'f';
--#
-- source: suite/ndb/t/ndbapi-examples.test:48
update t0 set c3 = 'F';
--#
-- source: suite/ndb/t/ndbapi-examples.test:49
update t0 set c2 = 'g' where c0 = 1;
--#
-- source: suite/ndb/t/ndbapi-examples.test:50
update t0 set c2 = 'G' where c0 = 1;
--#
-- source: suite/ndb/t/ndbapi-examples.test:51
update t0 set c0 = 5, c2 = 'H' where c0 = 3;
--#
-- source: suite/ndb/t/ndbapi-examples.test:59
create table api_array_simple(
  ATTR1 INT UNSIGNED NOT NULL PRIMARY KEY,
  ATTR2 CHAR(20) NOT NULL,
  ATTR3 VARCHAR(20) NOT NULL,
  ATTR4 VARCHAR(500) NOT NULL,
  ATTR5 BINARY(20),
  ATTR6 VARBINARY(20),
  ATTR7 VARBINARY(500)
) engine ndb charset latin1;
--#
-- source: suite/ndb/t/ndbapi-examples.test:69
drop table api_array_simple;
--#
-- source: suite/ndb/t/ndbapi-examples.test:72
CREATE TABLE api_array_using_adapter(
  ATTR1 INT UNSIGNED NOT NULL PRIMARY KEY,
  ATTR2 CHAR(20) NOT NULL,
  ATTR3 VARCHAR(20) NOT NULL,
  ATTR4 VARCHAR(500) NOT NULL,
  ATTR5 BINARY(20) NOT NULL,
  ATTR6 VARBINARY(20) NOT NULL,
  ATTR7 VARBINARY(500)
) engine ndb charset latin1;
--#
-- source: suite/ndb/t/ndbapi-examples.test:82
drop table api_array_using_adapter;
--#
-- source: suite/ndb/t/ndbinfo.test:4
SELECT PLUGIN_NAME,PLUGIN_VERSION,PLUGIN_STATUS,PLUGIN_TYPE,
       PLUGIN_LIBRARY,PLUGIN_LIBRARY_VERSION,PLUGIN_AUTHOR,PLUGIN_DESCRIPTION
FROM information_schema.plugins WHERE PLUGIN_NAME = 'ndbinfo';
--#
-- source: suite/ndb/t/ndbinfo.test:10
CREATE TEMPORARY TABLE `t1` (
  `dummy` INT UNSIGNED
) ENGINE=NDBINFO;
--#
-- source: suite/ndb/t/ndbinfo.test:14
USE ndbinfo;
--#
-- source: suite/ndb/t/ndbinfo.test:18
SELECT node_id, memory_type, used>0 AND used < total/20 AS used_ok, 
  used_pages>0 AND used_pages < total_pages/20 AS used_pages_ok, 
  total, total_pages 
  FROM ndbinfo.memoryusage WHERE memory_type="Long message buffer"
  ORDER BY node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:80
SHOW GLOBAL STATUS LIKE 'ndbinfo\_%';
--#
-- source: suite/ndb/t/ndbinfo.test:83
SHOW GLOBAL VARIABLES LIKE 'ndbinfo\_%';
--#
-- source: suite/ndb/t/ndbinfo.test:89
SHOW TABLES LIKE 'ndb$te%';
--#
-- source: suite/ndb/t/ndbinfo.test:90
set @@ndbinfo_show_hidden=TRUE;
--#
-- source: suite/ndb/t/ndbinfo.test:92
set @@ndbinfo_show_hidden=default;
--#
-- source: suite/ndb/t/ndbinfo.test:96
set @@ndbinfo_table_prefix="somethingelse";
--#
-- source: suite/ndb/t/ndbinfo.test:100
set @@ndbinfo_database="somethingelse";
--#
-- source: suite/ndb/t/ndbinfo.test:103
SELECT count(*) >= 20 FROM blocks;
--#
-- source: suite/ndb/t/ndbinfo.test:212
select distinct node_id
from ndbinfo.diskpagebuffer;
--#
-- source: suite/ndb/t/ndbinfo.test:228
set @@ndbinfo_offline=1;
--#
-- source: suite/ndb/t/ndbinfo.test:236
desc threadblocks;
--#
-- source: suite/ndb/t/ndbinfo.test:237
select distinct block_name from threadblocks order by 1;
--#
-- source: suite/ndb/t/ndbinfo.test:238
desc threadstat;
--#
-- source: suite/ndb/t/ndbinfo.test:239
select count(*) > 0 block_name from threadstat;
--#
-- source: suite/ndb/t/ndbinfo.test:241
desc disk_write_speed_aggregate;
--#
-- source: suite/ndb/t/ndbinfo.test:242
select count(*) from disk_write_speed_aggregate;
--#
-- source: suite/ndb/t/ndbinfo.test:244
desc disk_write_speed_base;
--#
-- source: suite/ndb/t/ndbinfo.test:245
select node_id from disk_write_speed_base group by node_id, thr_no;
--#
-- source: suite/ndb/t/ndbinfo.test:247
select count(*) from disk_write_speed_aggregate_node;
--#
-- source: suite/ndb/t/ndbinfo.test:249
desc restart_info;
--#
-- source: suite/ndb/t/ndbinfo.test:250
select * from restart_info where node_restart_status <> 'Restart completed';
--#
-- source: suite/ndb/t/ndbinfo.test:252
desc tc_time_track_stats;
--#
-- source: suite/ndb/t/ndbinfo.test:253
select distinct node_id from tc_time_track_stats;
--#
-- source: suite/ndb/t/ndbinfo.test:255
desc threads;
--#
-- source: suite/ndb/t/ndbinfo.test:257
desc cluster_transactions;
--#
-- source: suite/ndb/t/ndbinfo.test:258
desc server_transactions;
--#
-- source: suite/ndb/t/ndbinfo.test:259
desc cluster_operations;
--#
-- source: suite/ndb/t/ndbinfo.test:260
desc server_operations;
--#
-- source: suite/ndb/t/ndbinfo.test:262
select count(*) > 0 from table_distribution_status;
--#
-- source: suite/ndb/t/ndbinfo.test:264
select count(*) > 0 from table_fragments;
--#
-- source: suite/ndb/t/ndbinfo.test:266
select count(*) > 0 from table_replicas;
--#
-- source: suite/ndb/t/ndbinfo.test:270
desc table_distribution_status;
--#
-- source: suite/ndb/t/ndbinfo.test:271
desc table_fragments;
--#
-- source: suite/ndb/t/ndbinfo.test:272
desc table_replicas;
--#
-- source: suite/ndb/t/ndbinfo.test:286
select state, count_operations, outstanding_operations,
IF(client_node_id <= 255, "<client_node_id>", "<incorrect node id>") 
  client_node_id
from server_transactions;
--#
-- source: suite/ndb/t/ndbinfo.test:290
select node_id, operation_type, state,
IF(tc_node_id <= 48, "<tc_node_id>", "<incorrect nodeid>") tc_node_id,
IF(client_node_id <= 255, "<client_node_id>", "<incorrect node id>") 
  client_node_id
from server_operations
order by 1;
--#
-- source: suite/ndb/t/ndbinfo.test:298
select st.state, st.count_operations, st.outstanding_operations,
       so.node_id, so.state, so.operation_type
from server_transactions st,
     server_operations so
where st.transid = so.transid
  and so.tc_node_id = st.node_id
  and so.tc_block_instance = st.block_instance
  and so.client_node_id = st.client_node_id
  and so.client_block_ref = st.client_block_ref;
--#
-- source: suite/ndb/t/ndbinfo.test:311
select distinct resource_name
from resources
order by 1;
--#
-- source: suite/ndb/t/ndbinfo.test:315
select distinct counter_name
from counters
order by 1;
--#
-- source: suite/ndb/t/ndbinfo.test:321
select @@ndbinfo_offline;
--#
-- source: suite/ndb/t/ndbinfo.test:335
SELECT * FROM view_on_table_which_does_not_exist_in_ndb;
--#
-- source: suite/ndb/t/ndbinfo.test:339
DROP VIEW view_on_table_which_does_not_exist_in_ndb;
--#
-- source: suite/ndb/t/ndbinfo.test:352
select table_schema, table_name, definer from information_schema.views
  where table_schema = 'ndbinfo' and
        definer != 'root@localhost';
--#
-- source: suite/ndb/t/ndbinfo.test:371
select
  @a:=@a+1,
  a.node_id, b.node_id,
  a.block_name, b.block_name,
  a.block_instance, b.block_instance,
  a.counter_id, b.counter_id,
  a.counter_name, b.counter_name,
  a.val, b.val
from
  ndbinfo.counters a join
  ndbinfo.counters b
on
  a.node_id = b.node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:385
select @b:=0;
--#
-- source: suite/ndb/t/ndbinfo.test:387
select
  @b:=@b+1,
  a.node_id, b.node_id,
  a.block_name, b.block_name,
  a.block_instance, b.block_instance,
  a.counter_id, b.counter_id,
  a.counter_name, b.counter_name,
  a.val, b.val
from
  ndbinfo.counters a join
  ndbinfo.counters b
on
  a.node_id = b.node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:405
select @a - @b;
--#
-- source: suite/ndb/t/ndbinfo.test:408
create temporary table old_count
       select counter_name, sum(val) as val
       from ndbinfo.counters
       where block_name='DBSPJ'
       group by counter_name;
--#
-- source: suite/ndb/t/ndbinfo.test:413
drop table old_count;
--#
-- source: suite/ndb/t/ndbinfo.test:414
set @@optimizer_switch=default;
--#
-- source: suite/ndb/t/ndbinfo.test:421
create table numbers(
  i int
);
--#
-- source: suite/ndb/t/ndbinfo.test:425
insert into numbers values (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: suite/ndb/t/ndbinfo.test:427
create table t1(
  a int not null primary key,
  b int not null,
  c1 char(255),
  vc1 varchar(1024),
  tx1 text
)engine=ndbcluster character set latin1;
--#
-- source: suite/ndb/t/ndbinfo.test:436
insert into t1 select x1.i+x2.i*10+x3.i*100, x1.i-x2.i*10-x3.i*100, repeat('x', 1+x1.i), repeat('y', 1000+x1.i), repeat('z', x1.i*100) from numbers as x1, numbers as x2, numbers as x3;
--#
-- source: suite/ndb/t/ndbinfo.test:438
drop table numbers;
--#
-- source: suite/ndb/t/ndbinfo.test:441
create index ix1 on t1(c1);
--#
-- source: suite/ndb/t/ndbinfo.test:442
create unique index ix2 on t1(b) using hash;
--#
-- source: suite/ndb/t/ndbinfo.test:506
create view frag_sum as 
select 
sum(fixed_elem_alloc_bytes) as fixed_elem_alloc_bytes,
sum(var_elem_alloc_bytes) as var_elem_alloc_bytes,
sum(hash_index_alloc_bytes) as hash_index_alloc_bytes
from ndbinfo.memory_per_fragment;
--#
-- source: suite/ndb/t/ndbinfo.test:545
select used_bytes - hash_index_alloc_bytes from pool_sum, frag_sum 
where pool_name='Index memory';
--#
-- source: suite/ndb/t/ndbinfo.test:548
select used_bytes - fixed_elem_alloc_bytes - var_elem_alloc_bytes
  into @diff
  from pool_sum, frag_sum 
  where pool_name='Data memory';
--#
-- source: suite/ndb/t/ndbinfo.test:552
select @diff;
--#
-- source: suite/ndb/t/ndbinfo.test:560
select l2p_sum-used_bytes from l2p_frag_sum, pool_sum 
  where pool_name='L2PMap nodes' and ((block='ACC' and block_number=248) or 
                                      (block='TUP' and block_number=249));
--#
-- source: suite/ndb/t/ndbinfo.test:564
select * from check_l2pmap_pools;
--#
-- source: suite/ndb/t/ndbinfo.test:566
select * from sum_per_tab;
--#
-- source: suite/ndb/t/ndbinfo.test:571
select * from frag_sum;
--#
-- source: suite/ndb/t/ndbinfo.test:572
select * from pool_sum;
--#
-- source: suite/ndb/t/ndbinfo.test:574
select * from l2p_frag_sum;
--#
-- source: suite/ndb/t/ndbinfo.test:576
select * from ndbinfo.resources;
--#
-- source: suite/ndb/t/ndbinfo.test:580
delete from t1 where a%10=0;
--#
-- source: suite/ndb/t/ndbinfo.test:585
select used_bytes - fixed_elem_alloc_bytes - var_elem_alloc_bytes
  from pool_sum, frag_sum 
  where pool_name='Data memory';
--#
-- source: suite/ndb/t/ndbinfo.test:609
update t1 set vc1=repeat('x', a%300), tx1=repeat('y', a*2);
--#
-- source: suite/ndb/t/ndbinfo.test:638
drop view l2p_frag_sum;
--#
-- source: suite/ndb/t/ndbinfo.test:639
drop view check_l2pmap_pools;
--#
-- source: suite/ndb/t/ndbinfo.test:640
drop view sum_per_tab;
--#
-- source: suite/ndb/t/ndbinfo.test:641
drop view pool_sum;
--#
-- source: suite/ndb/t/ndbinfo.test:642
drop view frag_sum;
--#
-- source: suite/ndb/t/ndbinfo.test:653
create view frag_ops as select 
  if(type in ('Ordered index', 'Unique hash index'), 
    substring(fq_name from 1+locate('/', fq_name, 9)), 
    if(fq_name like '%BLOB%', left(fq_name, locate('_', fq_name)), fq_name)) 
    as fq_name,
  parent_fq_name,
  type,
  count(fragment_num) as frag_count,
  sum(tot_key_reads) as tot_key_reads, 
  sum(tot_key_inserts) as tot_key_inserts, 
  sum(tot_key_updates) as tot_key_updates, 
  sum(tot_key_writes) as tot_key_writes, 
  sum(tot_key_deletes) as tot_key_deletes, 
  sum(tot_key_refs) as tot_key_refs,
  round(log2(1+sum(tot_key_attrinfo_bytes))) as log_tot_key_attrinfo_bytes,
  sum(tot_key_keyinfo_bytes) as tot_key_keyinfo_bytes,
  sum(tot_key_prog_bytes) as tot_key_prog_bytes,
  sum(tot_key_inst_exec) as tot_key_inst_exec,
  sum(tot_key_bytes_returned) as tot_key_bytes_returned,
  sum(tot_frag_scans) as tot_frag_scans, 
  sum(tot_scan_rows_examined) as tot_scan_rows_examined, 
  sum(tot_scan_rows_returned) as tot_scan_rows_returned, 
  sum(tot_scan_bytes_returned) as tot_scan_bytes_returned, 
  sum(tot_scan_prog_bytes) as tot_scan_prog_bytes,
  sum(tot_scan_bound_bytes) as tot_scan_bound_bytes,
  sum(tot_scan_inst_exec) as tot_scan_inst_exec,
  
  
  
  
  
  
  
  sum(conc_qd_frag_scans) as conc_qd_frag_scans, 
  sum(tot_commits) as tot_commits
  from ndbinfo.operations_per_fragment opf
  where fq_name like 'ndbinfo%' or parent_fq_name like 'ndbinfo%'
  group by table_id, type, opf.fq_name, parent_fq_name
  order by ifnull(parent_fq_name, opf.fq_name), opf.fq_name;
--#
-- source: suite/ndb/t/ndbinfo.test:695
create table t1 (
  a int not null,
  b int not null,
  c int not null,
  d int not null,
  t text not null,
  primary key (b,a)
) engine=ndbcluster
partition by key(b,a) partitions 8;
--#
-- source: suite/ndb/t/ndbinfo.test:705
create unique index ix1 on t1(d) using hash;
--#
-- source: suite/ndb/t/ndbinfo.test:715
insert into t1 select x1.i+x2.i*10, 1, 1+x1.i+x2.i*10, 1+x1.i+x2.i*10,
  repeat('x', 512)
  from numbers as x1, numbers as x2;
--#
-- source: suite/ndb/t/ndbinfo.test:729
insert into t2 values (2, 3);
--#
-- source: suite/ndb/t/ndbinfo.test:730
insert into t2 values (3, 1);
--#
-- source: suite/ndb/t/ndbinfo.test:737
explain select count(*) from t1 where d<10;
--#
-- source: suite/ndb/t/ndbinfo.test:738
select count(*) from t1 where d<10;
--#
-- source: suite/ndb/t/ndbinfo.test:742
explain select count(*) from t1 where b=1 and a<10;
--#
-- source: suite/ndb/t/ndbinfo.test:743
select count(*) from t1 where b=1 and a<10;
--#
-- source: suite/ndb/t/ndbinfo.test:747
explain select * from t1 where b=1 and a = -5;
--#
-- source: suite/ndb/t/ndbinfo.test:748
select * from t1 where b=1 and a = -5;
--#
-- source: suite/ndb/t/ndbinfo.test:752
insert into t1 values (1,1,1,1,'');
--#
-- source: suite/ndb/t/ndbinfo.test:755
replace t1 values (-1,-1,-1,-1,'');
--#
-- source: suite/ndb/t/ndbinfo.test:756
replace t1 values (1,1,5,500,'');
--#
-- source: suite/ndb/t/ndbinfo.test:759
update t1 set d = -d, t = repeat('a', 300) where b=1 and a > 90;
--#
-- source: suite/ndb/t/ndbinfo.test:761
delete from t1 where a%30=0;
--#
-- source: suite/ndb/t/ndbinfo.test:780
explain select count(*) from t1 as x1 join t1 as x2 on x1.c=x2.b;
--#
-- source: suite/ndb/t/ndbinfo.test:781
select count(*) from t1 as x1 join t1 as x2 on x1.c=x2.b;
--#
-- source: suite/ndb/t/ndbinfo.test:789
sum(tot_qd_frag_scans),
      4) as tot_qd_frag_scans
  from ndbinfo.operations_per_fragment
  where fq_name like 'ndbinfo%' or parent_fq_name like 'ndbinfo%';
--#
-- source: suite/ndb/t/ndbinfo.test:802
explain select count(*)
from t2 as tx, t2 as ty
where tx.a in (1,3,5)
and ty.a = tx.b;
--#
-- source: suite/ndb/t/ndbinfo.test:811
create table save_counters as select * from frag_ops;
--#
-- source: suite/ndb/t/ndbinfo.test:813
select count(*)
from t2 as tx, t2 as ty
where tx.a in (1,3,5)
and ty.a = tx.b;
--#
-- source: suite/ndb/t/ndbinfo.test:818
create view changes as select 
new.fq_name,
new.parent_fq_name,
new.type,
new.frag_count,
new.tot_key_reads - old.tot_key_reads,
new.tot_key_inserts - old.tot_key_inserts,
new.tot_key_updates - old.tot_key_updates,
new.tot_key_writes - old.tot_key_writes,
new.tot_key_deletes - old.tot_key_deletes,
new.tot_key_refs - old.tot_key_refs,
new.log_tot_key_attrinfo_bytes - old.log_tot_key_attrinfo_bytes,
new.tot_key_keyinfo_bytes - old.tot_key_keyinfo_bytes,
new.tot_key_prog_bytes - old.tot_key_prog_bytes,
new.tot_key_inst_exec - old.tot_key_inst_exec,
new.tot_key_bytes_returned - old.tot_key_bytes_returned,
new.tot_frag_scans - old.tot_frag_scans,
new.tot_scan_rows_examined - old.tot_scan_rows_examined,
new.tot_scan_rows_returned - old.tot_scan_rows_returned,
new.tot_scan_bytes_returned - old.tot_scan_bytes_returned,
new.tot_scan_prog_bytes - old.tot_scan_prog_bytes,
new.tot_scan_bound_bytes - old.tot_scan_bound_bytes,
new.tot_scan_inst_exec - old.tot_scan_inst_exec,
new.tot_commits  - old.tot_commits
from frag_ops as new, save_counters as old
where new.fq_name=old.fq_name and new.fq_name like '%t2';
--#
-- source: suite/ndb/t/ndbinfo.test:850
drop view changes;
--#
-- source: suite/ndb/t/ndbinfo.test:851
drop table save_counters;
--#
-- source: suite/ndb/t/ndbinfo.test:852
drop view frag_ops;
--#
-- source: suite/ndb/t/ndbinfo.test:866
select count(*) > 10 from blocks;
--#
-- source: suite/ndb/t/ndbinfo.test:877
select block_number from blocks where block_name = "DBTC";
--#
-- source: suite/ndb/t/ndbinfo.test:878
select param_name from config_params where param_number = 101;
--#
-- source: suite/ndb/t/ndbinfo.test:882
select count(*) from information_schema.tables
  where table_schema = 'ndbinfo' and engine != 'ndbinfo';
--#
-- source: suite/ndb/t/ndbinfo.test:890
select * from ndbinfo.config_params order by param_number;
--#
-- source: suite/ndb/t/ndbinfo.test:903
UPDATE config_params SET param_number=1 WHERE param_name = "NoOfReplicas";
--#
-- source: suite/ndb/t/ndbinfo.test:909
select node_id, param_name, config_param, config_value
  from ndbinfo.config_values cv, ndbinfo.config_params cp
  where cv.config_param = cp.param_number and
        cp.param_name = 'MaxNoOfConcurrentTransactions'
  order by node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:915
select node_id, param_name, config_value
  from ndbinfo.config_values cv, ndbinfo.config_params cp
  where cv.config_param = cp.param_number and
        cp.param_name = 'NodeId'
  order by node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:921
select node_id, concat(config_value / 1024 / 1024, 'M') as DataMemory
  from ndbinfo.config_values
  where config_param = 112  
  order by node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:938
SELECT view_definition from information_schema.views
  WHERE table_schema = 'ndbinfo' and table_name = 'processes';
--#
-- source: suite/ndb/t/ndbinfo.test:970
SELECT node_id,
node_type,
replace(replace(process_name,"-debug",""),".exe","") AS process_name,
if(process_id is null, "null", "not_null") as proc_id,
if(@windows AND node_type = 'API',
   "null",
   if(angel_process_id is null, "null", "not_null")) as angel_proc_id,
if(NOT @windows AND node_type = 'API',
   "not_null",
   if(angel_process_id is null, "null", "not_null")) as monitor_proc_id
FROM processes
ORDER BY node_id;
--#
-- source: suite/ndb/t/ndbinfo.test:992
select view_definition, is_updatable, security_type
  FROM information_schema.views
  WHERE table_schema = 'ndbinfo' AND table_name = 'config_nodes';
--#
-- source: suite/ndb/t/ndbinfo.test:1002
SELECT node_type, count(*),
 GROUP_CONCAT(node_id order by 1 asc separator " ") ids
 FROM config_nodes group by node_type order by node_type;
--#
-- source: suite/ndb/t/ndbinfo.test:1013
select *
  from ndbinfo.error_messages
  where error_code = 920;
--#
-- source: suite/ndb/t/ndbinfo.test:1019
select *
  from ndbinfo.error_messages
  where error_code = 2304;
--#
-- source: suite/ndb/t/ndbinfo.test:1024
select *
  from ndbinfo.error_messages
  where error_code = 5001;
--#
-- source: suite/ndb/t/ndbinfo.test:1030
select count(*) > 700
  from ndbinfo.error_messages;
--#
-- source: suite/ndb/t/ndbinfo.test:1033
desc hwinfo;
--#
-- source: suite/ndb/t/ndbinfo.test:1034
desc cpuinfo;
--#
-- source: suite/ndb/t/ndbinfo.test:1035
desc cpudata;
--#
-- source: suite/ndb/t/ndbinfo.test:1036
desc cpudata_50ms;
--#
-- source: suite/ndb/t/ndbinfo.test:1037
desc cpudata_1sec;
--#
-- source: suite/ndb/t/ndbinfo.test:1038
desc cpudata_20sec;
--#
-- source: suite/ndb/t/ndbinfo.test:1041
select * from hwinfo;
--#
-- source: suite/ndb/t/ndbinfo.test:1042
select * from cpuinfo;
--#
-- source: suite/ndb/t/ndbinfo.test:1043
select * from cpudata;
--#
-- source: suite/ndb/t/ndbinfo.test:1044
select * from cpudata_50ms;
--#
-- source: suite/ndb/t/ndbinfo.test:1045
select * from cpudata_1sec;
--#
-- source: suite/ndb/t/ndbinfo.test:1046
select * from cpudata_20sec;
--#
-- source: suite/ndb/t/ndbinfo.test:1056
select * from backup_id;
--#
-- source: suite/ndb/t/ndbinfo.test:1077
CREATE TABLE test.t2 (
  a int PRIMARY KEY,
  b int,
  UNIQUE(b)
) engine = NDB;
--#
-- source: suite/ndb/t/ndbinfo.test:1086
SELECT name, parent_name, root_name, level, indented_name, path
  FROM ndbinfo.dict_obj_tree
  WHERE root_name IN ('first_lg', 'first_ts', 'test/def/t1', 'test/def/t2');
--#
-- source: suite/ndb/t/ndbinfo.test:1093
SELECT indented_name, root_name FROM ndbinfo.dict_obj_tree
  WHERE root_name = 'test/def/t2';
--#
-- source: suite/ndb/t/ndbinfo_backup.test:5
create table t1(id int primary key, val blob) engine=ndb;
--#
-- source: suite/ndb/t/ndbinfo_backup.test:17
select count(*) from ndbinfo.logbuffers where log_type like "BACKUP%" and used > 0;
--#
-- source: suite/ndb/t/ndbinfo_backup.test:23
select count(*) from ndbinfo.logbuffers where log_type like "BACKUP%";
--#
-- source: suite/ndb/t/ndbinfo_backup.test:42
update t1 set val = REPEAT('x', 1000) where id < 25;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:13
create view ndbinfo.ordered_locks as
  select mode, state, detail, op, 
    if(ifnull(waiting_for, 0xffffff00) = 0xffffff00, 0, 1) as waiting 
   from ndbinfo.cluster_locks
   order by
     node_id, block_instance, tableid, fragmentid, rowid, transid;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:20
create table test.t1 (a int primary key, b int, c int, key(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:22
insert into test.t1 values (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:28
select * from ndbinfo.ordered_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:36
select * from test.t1 where a=1;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:43
select * from test.t1 where b=4;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:50
select * from test.t1 where c > 4;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:61
select * from test.t1 where a=1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:68
select * from test.t1 where b=4 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:75
select * from test.t1 where c > 4 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:84
select * from test.t1 where a=2 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:85
select * from test.t1 where a=3 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:86
select * from test.t1 where a=4 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:87
select * from test.t1 where a=5 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:95
select * from test.t1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:116
select * from test.t1 where a=1 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:123
select * from test.t1 where b=4 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:130
select * from test.t1 where c > 4 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:141
select * from test.t1 where a=4 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:142
select * from test.t1 where a=5 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:171
insert into test.t1 values (6,6,6);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:178
update test.t1 set b=50 where a=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:185
update test.t1 set c=123 where b > 0;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:192
update test.t1 set b=123 where c > 0;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:199
delete from test.t1 where a=3;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:206
delete from test.t1 where b > 0;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:213
delete from test.t1 where c > 0;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:229
select * from ndbinfo.ordered_locks order by detail, op;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:254
select * from test.t1 where a > 4 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:266
select * from test.t1 where a > 4 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:289
update test.t1 set b=20 where a=2;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:310
delete from test.t1 where a=2;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:331
update test.t1 set b=60 where a=6;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:341
delete from test.t1 where a=6;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:350
update test.t1 set b=45 where a=3;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:351
update test.t1 set b=46 where a=3;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:370
delete from test.t1 where a=4;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:371
insert into test.t1 values (4,44,44);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:391
insert into test.t1 values (6,66,66);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:393
insert into test.t1 values (6,7,8);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:419
select count(distinct transid) from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:444
select count(1) = 2 from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:504
insert into test.t1 values (7,7,7);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:511
select count(1) = 3 from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:526
update test.t1 set b=55 where a=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:570
delete from test.t1 where a=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:621
select count(1) = 6 from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:629
select mode, state, detail, waiting from ndbinfo.ordered_locks order by detail, mode, op;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:683
select * from ndbinfo.ordered_locks order by detail, mode, op;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:699
create table test.t1 (a int primary key, b int, c text) engine=ndb;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:701
insert into test.t1 values (1, 1, repeat('SSG',300));
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:705
select a,b,length(c) from test.t1 where a=1;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:711
select a,b,length(c) from test.t1 where a=1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:718
select a,b,length(c) from test.t1 where a=1 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:725
insert into test.t1 values (2,2,repeat('TSG', 300));
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:732
update test.t1 set c=repeat('FSG', 300) where a=1;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:736
select * from ndbinfo.ordered_locks order by detail,op;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:741
delete from test.t1 where a=1;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:780
create table test.t1 (a int primary key, b int, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:781
insert into test.t1 values (5,5,5);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:785
select * from test.t1 where c=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:787
select count(distinct tableid) from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:792
select * from test.t1 where c=5 for update;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:799
update test.t1 set b=55 where c=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:806
update test.t1 set c=55 where c=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:818
delete from test.t1 where c=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:828
update test.t1 set b=400 where a=5;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:835
select count(1) = 4 from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:857
insert into test.t1 values (1,1), (2,2);
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:884
create view transaction_dependencies as
  select a.transid as waiting_transid, b.transid as holding_transid 
    from ndbinfo.cluster_locks a join 
         ndbinfo.cluster_locks b
      on a.node_id = b.node_id and
         a.block_instance = b.block_instance and
         a.waiting_for = b.lock_num;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:892
select * from transaction_dependencies;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:894
create view second_level_dependencies as
  select a.waiting_transid as waiting_transid, 
         b.holding_transid as holding_transid,
         a.holding_transid as other
    from transaction_dependencies a join transaction_dependencies b
      on a.holding_transid = b.waiting_transid;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:901
select * from second_level_dependencies;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:903
create view 2_way_deadlocks_found as
  select * 
    from second_level_dependencies
   where waiting_transid = holding_transid;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:908
select * from 2_way_deadlocks_found;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:910
create view unique_2_way_deadlocks as
  select distinct
    if (waiting_transid < other,
        waiting_transid,
        other),
    if (waiting_transid < other,
        other,
        waiting_transid)
    from 2_way_deadlocks_found;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:920
select * from unique_2_way_deadlocks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:923
select count(1)
  from unique_2_way_deadlocks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:926
drop view unique_2_way_deadlocks;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:927
drop view 2_way_deadlocks_found;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:928
drop view second_level_dependencies;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:929
drop view transaction_dependencies;
--#
-- source: suite/ndb/t/ndbinfo_cluster_locks.test:949
drop view ndbinfo.ordered_locks;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:7
desc cpustat_50ms;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:8
desc cpustat_1sec;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:9
desc cpustat_20sec;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:10
desc cpustat;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:13
create temporary table cpustat_sum (
  tstamp timestamp,
  source char(20),
  cnt int,
  OS_user_time int,
  OS_system_time int,
  OS_idle_time int,
  exec_time int,
  sleep_time int,
  spin_time int,
  send_time int,
  buffer_flule_time int,
  elapsed_time int
);
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:32
select @node_id:=node_id, @thr_no:=thr_no from cpustat_50ms limit 1;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:39
select count(1) as invalid_lines from cpustat_50ms
  where node_id=@node_id and thr_no=@thr_no and
        OS_user_time > (2 * 1 * 1000000);
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:43
select count(1) as invalid_lines from cpustat_1sec
  where node_id=@node_id and thr_no=@thr_no and
        OS_user_time > (2 * 20 * 1 * 1000000);
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:47
select count(1) as invalid_lines from cpustat_20sec
  where node_id=@node_id and thr_no=@thr_no and
        OS_user_time > (2 * 20 * 20 * 1000000);
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:53
select count(1) into @start_lines_50ms from cpustat_50ms
    where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:56
select count(1) into @start_lines_1sec from cpustat_1sec
    where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:59
select count(1) into @start_lines_20sec from cpustat_20sec
    where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:64
insert into cpustat_sum
  select now(), 'cpustat_50ms', count(*),
      sum(OS_user_time), sum(OS_system_time), sum(OS_idle_time),
      sum(exec_time), sum(sleep_time), sum(spin_time),
      sum(send_time), sum(buffer_full_time), sum(elapsed_time)
  from cpustat_50ms where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:71
insert into cpustat_sum
  select now(), 'cpustat_1sec', count(*),
      sum(OS_user_time), sum(OS_system_time), sum(OS_idle_time),
      sum(exec_time), sum(sleep_time), sum(spin_time),
      sum(send_time), sum(buffer_full_time), sum(elapsed_time)
  from cpustat_1sec where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:78
insert into cpustat_sum
  select now(), 'cpustat_20sec', count(*),
      sum(OS_user_time), sum(OS_system_time), sum(OS_idle_time),
      sum(exec_time), sum(sleep_time), sum(spin_time),
      sum(send_time), sum(buffer_full_time), sum(elapsed_time)
  from cpustat_20sec where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:88
select now() into @sleep_start;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:92
select now() into @sleep_end;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:131
select count(1) into @later_lines_50ms from cpustat_50ms
    where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:134
select count(1) into @later_lines_1sec from cpustat_1sec
    where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:137
select count(1) into @later_lines_20sec from cpustat_20sec
    where node_id=@node_id and thr_no=@thr_no;
--#
-- source: suite/ndb/t/ndbinfo_cpustat.test:141
@start_lines_1sec <= @later_lines_1sec AND
             @start_lines_20sec <= @later_lines_20sec AND
             @later_lines_50ms = 20 AND
             @later_lines_1sec = 20 AND
             @later_lines_20sec > 1`)
{
  select @start_invalid_20sec, @later_invalid_20sec,
      TIMEDIFF(@sleep_end, @sleep_start) 'sleep 40s';
  select * from cpustat_sum order by tstamp,source;
}

drop table cpustat_sum;
--#
-- source: suite/ndb/t/ndbinfo_dump.test:13
select count(*) from blocks;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:17
create table test.t1 (a int primary key, b int, c int, unique(b), key(c))
engine=ndb
partition by key(a) partitions 64;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:21
create view frag_locks as 
  select fq_name = 'test/def/t1' as main_tab,
         type, 
         sum(ex_req) as ex_reqs, 
         sum(ex_imm_ok) as ex_imm_oks, 
         sum(ex_wait_ok) as ex_wait_oks, 
         sum(ex_wait_fail) as ex_wait_fails,
         sum(sh_req) as sh_reqs, 
         sum(sh_imm_ok) as sh_imm_oks, 
         sum(sh_wait_ok) as sh_wait_oks, 
         sum(sh_wait_fail) as sh_wait_fails
    from locks_per_fragment
    where 
         fq_name = 'test/def/t1' or
         parent_fq_name = 'test/def/t1'
    group by
         main_tab, type;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:41
select * from frag_locks;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:43
create table baseline as select * from frag_locks;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:44
create table current like baseline;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:46
create view baseline_diff as
  select c.ex_reqs - b.ex_reqs as ex_reqs,
         c.ex_imm_oks - b.ex_imm_oks as ex_imm_oks,
         c.ex_wait_oks - b.ex_wait_oks as ex_wait_oks,
         c.ex_wait_fails - b.ex_wait_fails as ex_wait_fails,
         c.sh_reqs - b.sh_reqs as sh_reqs,
         c.sh_imm_oks - b.sh_imm_oks as sh_imm_oks,
         c.sh_wait_oks - b.sh_wait_oks as sh_wait_oks,
         c.sh_wait_fails - b.sh_wait_fails as sh_wait_fail,
         c.type,
         c.main_tab
         from baseline b join current c on 
           b.type = c.type and
           b.main_tab = c.main_tab
         order by main_tab desc;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:64
insert into test.t1 values (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5), (6,6,6), (7,7,7), (8,8,8);
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:71
select * from test.t1 where a=7;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:78
select * from test.t1 where a=7 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:86
select * from test.t1 where a=7 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:94
update test.t1 set c=50 where a=5;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:119
select * from test.t1 where b=3;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:127
select * from test.t1 where b=3 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:135
select * from test.t1 where b=3 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:143
update test.t1 set c=30 where b=3;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:151
update test.t1 set b=30 where b=3;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:162
delete from test.t1 where b=30;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:176
select * from test.t1 where a%1234 = 1233 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:182
select * from test.t1 where a%1234 = 8 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:189
select * from test.t1 where a%1234 > 0 order by a lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:196
select * from test.t1 where a%1234 = 1233 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:202
select * from test.t1 where a%1234 = 8 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:209
select * from test.t1 where a%1234 > 0 order by a for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:467
select * from test.t1 where b=1 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:481
select * from test.t1 where a % 1234 =1 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:514
select * from test.t1 where b=1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:528
select * from test.t1 where a % 1234 =1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:581
select * from test.t1 where a=1234 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:587
select * from test.t1 where a=1234 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:593
update test.t1 set c=1234 where a=1234;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:599
delete from test.t1 where a=1234;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:606
insert into test.t1 values (1,1,1);
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:750
delete from current;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:750
insert into current select * from frag_locks;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:752
select ex_reqs, 
       (ex_imm_oks + ex_wait_oks),
       ex_wait_fails,
       sh_reqs, sh_imm_oks, sh_wait_oks, sh_wait_fail,
       main_tab, type from baseline_diff order by main_tab desc;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:758
delete from baseline;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:758
insert into baseline select * from current;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:797
insert into test.t1 values (27, 27, 27);
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:957
create table test.t1 (a int primary key, b text, c int) engine=ndb;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:959
insert into baseline select * from frag_locks;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:961
insert into test.t1 values (1,repeat('BJC', 300), 1);
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:972
select a, length(b) from test.t1 where a=1;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:979
select a, length(b) from test.t1 where a=1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:986
select a, length(b) from test.t1 where a=1 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:993
select a, length(b) from test.t1 where c != 1;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1000
select a, length(b) from test.t1 where c % 1234 = 1;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1007
select a, length(b) from test.t1 where c % 1234 = 1 lock in share mode;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1014
select a, length(b) from test.t1 where c % 1234 = 1 for update;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1020
drop view baseline_diff;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1021
drop table current;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1022
drop table baseline;
--#
-- source: suite/ndb/t/ndbinfo_locks_per_fragment.test:1023
drop view frag_locks;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:17
select count(*) from dict_obj_types;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:48
set ndbinfo_show_hidden=1;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:50
SELECT table_name, table_rows, avg_row_length
  FROM information_schema.tables
  WHERE table_schema='ndbinfo' AND table_type = 'BASE TABLE'
  AND table_name not like '%cpu%'
  AND table_name not in ('ndb$config_params', 'ndb$config_values')
  ORDER BY table_name;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:58
CREATE TEMPORARY TABLE rowcounts
  SELECT table_name, table_rows as est_rows, 0 as actual_rows
  FROM information_schema.tables
  WHERE table_schema='ndbinfo' AND table_type = 'BASE TABLE'
  AND table_name not like '%cpu%';
--#
-- source: suite/ndb/t/ndbinfo_plans.test:94
CALL populate_sizes();
--#
-- source: suite/ndb/t/ndbinfo_plans.test:97
SELECT table_name, est_rows, actual_rows from rowcounts
WHERE table_name = "ndb$config_values";
--#
-- source: suite/ndb/t/ndbinfo_plans.test:105
SELECT count(*) from rowcounts WHERE est_rows = actual_rows;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:106
SELECT table_name from rowcounts WHERE est_rows = actual_rows
  ORDER BY table_name;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:110
SELECT table_name from rowcounts WHERE est_rows = 0;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:113
DROP PROCEDURE populate_sizes;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:116
SELECT table_name, constraint_name, column_name, ordinal_position
  FROM information_schema.key_column_usage
  WHERE table_schema = 'ndbinfo'
  ORDER BY table_name;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:121
SELECT * FROM blocks ORDER BY block_number DESC;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:127
select * from blocks where block_number=245;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:132
select * from blocks where block_number in (250,251);
--#
-- source: suite/ndb/t/ndbinfo_plans.test:135
explain format=tree select * from blocks where block_number in (250,251);
--#
-- source: suite/ndb/t/ndbinfo_plans.test:138
explain format=tree select * from blocks order by block_number;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:141
explain format=tree select * from blocks where block_number < 250;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:145
explain format=tree select * from blocks where block_number > 250
  order by block_number desc;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:148
select * from dict_obj_types where type_id = 6;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:151
select * from dict_obj_types where type_id = 7;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:153
select * from dict_obj_types where type_id in (1,2,6);
--#
-- source: suite/ndb/t/ndbinfo_plans.test:172
explain format=tree select * from counters;
--#
-- source: suite/ndb/t/ndbinfo_plans.test:176
explain format=tree select * from memory_per_fragment;
--#
-- source: suite/ndb/t/ndbinfo_server_locks.test:31
select count(1) from ndbinfo.cluster_locks;
--#
-- source: suite/ndb/t/ndbinfo_server_locks.test:32
select count(1) from ndbinfo.server_locks;
--#
-- source: suite/ndb/t/ndbinfo_tables.test:15
set @@ndbinfo_show_hidden = 1;
--#
-- source: suite/ndb/t/ndbinfo_tables.test:18
create temporary table table_names as
  select REPLACE(TABLE_NAME, '$', '\$') as TABLE_NAME, TABLE_TYPE
    from information_schema.tables
      where TABLE_SCHEMA = 'ndbinfo';
--#
-- source: suite/ndb/t/ndbinfo_tables.test:27
select @test_table := TABLE_NAME,
    @test_table_type := TABLE_TYPE
    from table_names order by TABLE_NAME limit 1;
--#
-- source: suite/ndb/t/ndbinfo_upgrade.test:12
SELECT COUNT(*) FROM nodes;
--#
-- source: suite/ndb/t/ndbinfo_virtual.test:7
create table commacomma (
  id int not null primary key,
  `,` int,
  ```` int,
  `name.with.dots` int
) engine=ndb;
--#
-- source: suite/ndb/t/ndbinfo_virtual.test:14
create table allprimitives (
 id int not null primary key,

 int_not_null_hash int not null,
 int_not_null_btree int not null,
 int_not_null_both int not null,
 int_not_null_none int not null,
 int_null_hash int,
 int_null_btree int,
 int_null_both int,
 int_null_none int,

 byte_not_null_hash tinyint not null,
 byte_not_null_btree tinyint not null,
 byte_not_null_both tinyint not null,
 byte_not_null_none tinyint not null,
 byte_null_hash tinyint,
 byte_null_btree tinyint,
 byte_null_both tinyint,
 byte_null_none tinyint,

 short_not_null_hash smallint not null,
 short_not_null_btree smallint not null,
 short_not_null_both smallint not null,
 short_not_null_none smallint not null,
 short_null_hash smallint,
 short_null_btree smallint,
 short_null_both smallint,
 short_null_none smallint,

 long_not_null_hash bigint not null,
 long_not_null_btree bigint not null,
 long_not_null_both bigint not null,
 long_not_null_none bigint not null,
 long_null_hash bigint,
 long_null_btree bigint,
 long_null_both bigint,
 long_null_none bigint
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndbinfo_virtual.test:56
select substring(columns, -20)
 from ndbinfo.events where name = 'REPL$test/allprimitives';
--#
-- source: suite/ndb/t/ndbinfo_virtual.test:59
select columns from ndbinfo.events where name = 'REPL$test/commacomma';
--#
-- source: suite/ndb/t/ndbinfo_virtual.test:61
DROP table allprimitives;
--#
-- source: suite/ndb/t/ndbinfo_virtual.test:62
DROP table commacomma;
--#
-- source: suite/ndb/t/server_lifecycle.test:10
CREATE TABLE t1 (
  a INT PRIMARY KEY,
  b VARCHAR(32)
) engine=ndb;
--#
-- source: suite/ndb/t/server_lifecycle.test:15
INSERT INTO t1 VALUES (1, "row 1");
--#
-- source: suite/ndb/t/server_lifecycle.test:36
call mtr.add_suppression("Tables not available after [0-9]* seconds");
--#
-- source: suite/ndb/t/stored_grants_binlog_setup.test:23
set @save_debug= @@global.debug;
--#
-- source: suite/ndb/t/stored_grants_binlog_setup.test:25
CREATE USER mcm0765@localhost;
--#
-- source: suite/ndb/t/stored_grants_binlog_setup.test:38
GRANT NDB_STORED_USER ON *.* TO mcm0765@localhost;
--#
-- source: suite/ndb/t/stored_grants_binlog_setup.test:51
SHOW GRANTS FOR mcm0765@localhost;
--#
-- source: suite/ndb/t/stored_grants_binlog_setup.test:62
call mtr.add_suppression("Failed to distribute");
--#
-- source: suite/ndb/t/stored_grants_binlog_setup.test:63
DROP USER mcm0765@localhost;
--#
-- source: suite/ndb/t/stored_grants_drop_user.test:5
CREATE USER 'albus'@'%' IDENTIFIED BY 'xrm0Baa';
--#
-- source: suite/ndb/t/stored_grants_drop_user.test:6
GRANT SELECT, INSERT,UPDATE,DELETE,CREATE,REFERENCES,INDEX,ALTER,CREATE VIEW
     ON *.* TO 'albus'@'%';
--#
-- source: suite/ndb/t/stored_grants_drop_user.test:8
GRANT NDB_STORED_USER ON *.* TO 'albus'@'%';
--#
-- source: suite/ndb/t/stored_grants_drop_user.test:16
SELECT user FROM mysql.user WHERE user = "albus";
--#
-- source: suite/ndb/t/stored_grants_drop_user.test:17
DROP USER 'albus'@'%';
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:11
CREATE USER "mcmd"@"localhost";
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:12
GRANT ALL PRIVILEGES ON *.* to "mcmd"@"localhost";
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:20
CALL mtr.add_suppression("Error 626, Tuple did not exist");
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:30
ALTER USER "mcmd"@"localhost" WITH MAX_QUERIES_PER_HOUR 33;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:34
SELECT max_questions from mysql.user where user = 'mcmd';
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:37
ALTER USER "mcmd"@"localhost" WITH MAX_QUERIES_PER_HOUR 0;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:48
ALTER USER "mcmd"@"localhost" WITH MAX_QUERIES_PER_HOUR 44;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:49
ALTER USER "mcmd"@"localhost" IDENTIFIED BY "Garb_farb_earb" WITH MAX_QUERIES_PER_HOUR 0;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:57
CREATE USER "lu1"@"a";
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:58
ALTER USER "lu1"@"a", "mcmd"@"localhost" WITH MAX_QUERIES_PER_HOUR 55;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:65
ALTER USER "lu1"@"a", "mcmd"@"localhost" WITH MAX_QUERIES_PER_HOUR 0;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:77
DROP USER mcmd@localhost;
--#
-- source: suite/ndb/t/stored_grants_error_handling.test:78
DROP USER lu1@a;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:6
CREATE USER t346;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:7
GRANT NDB_STORED_USER ON *.* TO t346;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:8
SELECT password_expired FROM mysql.user WHERE USER = 't346';
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:24
CREATE USER t331@localhost IDENTIFIED BY "i_did_not_change_my_password";
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:25
GRANT NDB_STORED_USER ON *.* to "t331"@"localhost";
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:58
set print_identified_with_as_hex = true;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:60
/AS '.*'/AS 'encrypted_password'/;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:62
set print_identified_with_as_hex = false;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:65
DROP USER t346;
--#
-- source: suite/ndb/t/stored_grants_pass_mod_time.test:66
DROP USER t331@localhost;
--#
-- source: suite/ndb/t/stored_grants_set_pass.test:5
CREATE USER 'nsu1'@'%' IDENTIFIED BY 'xrm0Baa--';
--#
-- source: suite/ndb/t/stored_grants_set_pass.test:6
GRANT SELECT ON test.* to 'nsu1'@'%';
--#
-- source: suite/ndb/t/stored_grants_set_pass.test:7
GRANT NDB_STORED_USER ON *.* TO 'nsu1'@'%';
--#
-- source: suite/ndb/t/stored_grants_set_pass.test:11
select @@ndb_log_bin;
--#
-- source: suite/ndb/t/stored_grants_val_pass.test:14
CREATE USER 'ndb_u1'@'localhost' IDENTIFIED by '123_Strong_Password_321';
--#
-- source: suite/ndb/t/stored_grants_val_pass.test:15
GRANT NDB_STORED_USER ON *.* to 'ndb_u1'@'localhost';
--#
-- source: suite/ndb/t/stored_grants_val_pass.test:23
DROP USER 'ndb_u1'@'localhost';
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:14
call mtr.add_suppression("incident event has been written");
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:15
call mtr.add_suppression("test.check_not_readonly");
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:18
CREATE TABLE t1 (
  a int primary key,
  b blob,
  c text
) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:30
set @save_debug = @@global.debug;
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:34
CREATE TABLE dummy (a int primary key) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:35
DROP TABLE dummy;
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:42
REPEAT("Cluster", 1024));
--#
-- source: suite/ndb_binlog/t/handle_data_event_fail.test:58
DELETE FROM t1 WHERE a = 37;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_off.test:12
select @@global.ndb_log_transaction_dependency;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_off.test:17
CREATE TABLE t1 (
  a INT PRIMARY KEY
) engine=ndb;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_off.test:40
CREATE TABLE t2 (
  a INT PRIMARY KEY
) engine=ndb;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_off.test:70
INSERT INTO t2 VALUES (25);
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:13
select @@ndb_log_transaction_dependency;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:20
set @@ndb_log_transaction_dependency=ON;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:22
CREATE TABLE t1 (
  a INT PRIMARY KEY,
  b CHAR(10)
) engine=ndb;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:46
CREATE TABLE t2 (
  a INT PRIMARY KEY,
  b CHAR(10)
) engine=ndb;
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:52
INSERT INTO t1 VALUES (3, 'c');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:53
INSERT INTO t2 VALUES (23, 'bc');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:62
INSERT INTO t1 VALUES (4, 'd');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:63
INSERT INTO t2 VALUES (24, 'bd');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:76
INSERT INTO t1 VALUES (5, 'e');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:77
INSERT INTO t2 VALUES (25, 'be');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:86
INSERT INTO t1 VALUES (6, 'f');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:87
INSERT INTO t2 VALUES (26, 'bf');
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:98
UPDATE t1 SET b = 'updated' WHERE a in (4,5);
--#
-- source: suite/ndb_binlog/t/log_trans_dependency_on.test:105
UPDATE t2 SET b = 'updated' WHERE a in (24, 26);
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:23
create table t1 (a int key) engine=ndbcluster;
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:53
create table t2 (a int, b int, primary key(a,b)) engine=ndbcluster;
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:54
insert into t2
  values (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1),(10,1);
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:56
select * from t2 order by a limit 3;
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:79
show tables like 't2';
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:81
create table t2 (a int key) engine=ndbcluster;
--#
-- source: suite/ndb_binlog/t/ndb_autodiscover3.test:82
insert into t2 values (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:14
select max(epoch)-1 from mysql.ndb_binlog_index into @max_epoch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:16
select @max_epoch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:19
alter table t1 add (b_x int);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:21
alter table t1 algorithm=inplace, rename column b_x to b;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:24
insert into t1 values (3,3),(4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:30
update t2 set b=1 where a=3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:31
delete from t2 where a=4;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:39
select inserts from mysql.ndb_binlog_index where epoch > @max_epoch and inserts > 5;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:40
select deletes from mysql.ndb_binlog_index where epoch > @max_epoch and deletes > 5;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:41
select inserts,updates,deletes from 
  mysql.ndb_binlog_index where epoch > @max_epoch and updates > 0;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:53
select count(*) from mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:62
create table t1 (c int, d int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:65
insert into mysqltest.t1 values (2,1),(2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:73
select inserts,updates,deletes from 
  mysql.ndb_binlog_index where epoch > @max_epoch and inserts > 0;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:80
create table t1 (c1 int not null primary key, c2 blob default null) engine=ndbcluster default charset=latin1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:81
insert into t1 values (1, null), (2, null), (3, null), (4, null);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:82
insert into t1 select c1+4,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:83
insert into t1 select c1+8,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:84
insert into t1 select c1+16,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:85
insert into t1 select c1+32,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:86
insert into t1 select c1+64,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:87
insert into t1 select c1+128,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:88
insert into t1 select c1+256,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_basic.test:89
insert into t1 select c1+512,c2 from t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_blob_alter.test:7
create table t1 (a int primary key, y int, b text, c text, d text, e int) engine=ndb comment='NDB_TABLE=NOLOGGING=1';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_blob_disconnect.test:24
create table t1 (a int primary key,
                 b0 text,
                 b1 text,
                 b2 text,
                 b3 text,
                 b4 text,
                 b5 text,
                 b6 text,
                 b7 text,
                 b8 text,
                 b9 text)
 engine=ndb comment='NDB_TABLE=NOLOGGING=1';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:10
SET @save_ndb_log_cache_size = @@global.ndb_log_cache_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:11
SELECT @save_ndb_log_cache_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:19
SET SESSION ndb_log_cache_size=32768;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:24
SELECT @@global.ndb_log_cache_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:26
SELECT @@global.binlog_stmt_cache_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:27
SELECT NAME, ENABLED FROM performance_schema.setup_instruments WHERE name LIKE "%file/sql/io_cache%";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:29
CREATE TABLE t1 (a INT PRIMARY KEY, b BLOB, lb LONGBLOB) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:37
INSERT INTO t1 VALUES (1, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:38
INSERT INTO t1 VALUES (2, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:58
SET SESSION AUTOCOMMIT=OFF;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:60
INSERT INTO t1 VALUES (3, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:61
INSERT INTO t1 VALUES (4, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:62
INSERT INTO t1 VALUES (5, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:63
INSERT INTO t1 VALUES (6, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:66
SET SESSION AUTOCOMMIT=ON;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:67
INSERT INTO t1 VALUES (7, repeat(0x41, 4096), repeat(0x42, 4096));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:99
call mtr.add_suppression(".*Binary log cache data overflowed to disk.*");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:108
INSERT INTO t1 VALUES (8, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:109
INSERT INTO t1 VALUES (9, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:110
INSERT INTO t1 VALUES (10, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:111
INSERT INTO t1 VALUES (11, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:112
INSERT INTO t1 VALUES (12, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:113
INSERT INTO t1 VALUES (13, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:114
INSERT INTO t1 VALUES (14, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_cache.test:115
INSERT INTO t1 VALUES (15, repeat(0x41, 1024), repeat(0x42, 1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_compression.test:16
set @@SESSION.ndb_log_transaction_compression = ON;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_compression.test:20
set @@SESSION.ndb_log_transaction_compression_level_zstd = 1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_compression.test:23
show variables like 'ndb_log_transaction_compression_level_zstd';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_compression.test:37
show variables like 'ndb_log_transaction_compression';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_compression.test:61
show global variables like 'ndb_log_transaction_compression';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_compression.test:112
TRUNCATE performance_schema.binary_log_transaction_compression_stats;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ddl_multi.test:134
create table t1 (a int key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ddl_multi.test:135
create table t2 (a int key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ddl_multi.test:136
create table t3 (a int key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ddl_multi.test:213
create table dummy (dummyk int primary key) engine = ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ddl_multi.test:226
drop table dummy;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ddl_multi.test:240
CREATE TABLE progress(
  cnt int, stop_flag int
) ENGINE NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_default_format.test:12
show variables like 'binlog_format';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_default_format.test:18
create table test.t1 (a int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_default_format.test:19
insert into test.t1 values (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:25
create table test.ndbt1 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:28
create table test.ndbt2 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:29
create table test.ndbt3 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:31
insert into ndbt1 values (1,1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:32
insert into ndbt2 values (1,1),(2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:33
insert into ndbt3 values (1,1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:37
insert into ndbt1 values (2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:38
insert into ndbt3 values (2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:43
create table stream_marker(a int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:44
drop table stream_marker;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:56
create table table_map_binlog_rows (table_map varchar(1000));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:64
select * from table_map_binlog_rows order by table_map;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:65
drop table table_map_binlog_rows;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:89
drop table ndbt1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:90
drop table ndbt2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_disable.test:91
drop table ndbt3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:19
create table t1 (a int unsigned auto_increment not null primary key)
engine=ndbcluster;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:44
alter table t1 algorithm=inplace, add column b varchar(16);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:47
create database test_db;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:48
create table test_db.t1(a int) engine ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:61
show tables in test_db;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:63
show create table test_db.t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:67
insert into t1 (b) values('String to find');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:71
insert into test_db.t1 values (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:78
select * from test_db.t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_discover_multi.test:91
drop database test_db;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:14
create table test.synch(x int primary key auto_increment) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:17
show create table test.synch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:33
create table test.t1 (a int primary key, b text, c text, d text) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:35
insert into test.t1 values(0, "b", "c", "d");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:40
insert into test.synch values (null);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:60
select distinct "mysqld1:",txt from raw_binlog_rows where txt like "### % `test`.`t1`" or txt like "### %='b'" or txt like "### %='c'" or txt like "### %='d'" or txt like "### %='e'";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:88
select distinct "mysqld2:",txt from raw_binlog_rows where txt like "### % `test`.`t1`" or txt like "### %='b'" or txt like "### %='c'" or txt like "### %='d'" or txt like "### %='e'";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:328
create table test.t1 (a int primary key, b text, c text, d text, e text) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:331
insert into test.t1 values(0, "b", "c", "d", "e");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:427
create table test.t1 (a int primary key, b text) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:430
insert into test.t1 values(0, "b");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:528
insert into test.t1 values(0, 1, "c");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:786
create table test.filler1(a int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:961
drop table test.filler1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:963
create table test.t1 (a int primary key, spacer int, b text, c text, d text) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:966
insert into test.t1 values(0, 1, "b", "c", "d");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:1062
create table test.t1 (a int primary key, b varchar(2), c varchar(2), d varchar(2), e varchar(2)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_event_clean.test:1258
drop table test.synch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_eventbuffer.test:6
SET @default_max_alloc = @@global.ndb_eventbuffer_max_alloc;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_eventbuffer.test:7
SET @default_free_percent = @@global.ndb_eventbuffer_free_percent;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_eventbuffer.test:12
SELECT @@global.ndb_eventbuffer_free_percent;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_eventbuffer.test:13
SELECT @@global.ndb_eventbuffer_max_alloc;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_eventbuffer.test:18
set @@session.ndb_eventbuffer_free_percent=45;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_log_waits.test:10
SET @default_max_binlog_size = @@global.max_binlog_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_log_waits.test:13
create table test.tn (b varchar(1000)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:36
create table test.myisamt3s1 (a int primary key, b int) engine=myisam;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:39
create table test.myisamt3s2 (a int primary key, b int) engine=myisam;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:58
insert into test.myisamt3s1 values (3,3);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:69
insert into ndbt1 values (4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:75
insert into myisamt3s2 values (5,5);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:94
insert into ndbt1 values (6,6);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:123
create table ndbt2 (a int primary key, b varchar(100)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:136
delete from test.ndbt2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:146
insert into test.ndbt2 values (123, "A most unlikely sequence if I may say so");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:156
create table raw_binlog_rows_server1 (txt varchar(1000));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:157
create table raw_binlog_rows_server2 (txt varchar(1000));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:169
select @proven:= (@s1_has_ins = 0 and @s2_has_ins != 0);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:172
drop table raw_binlog_rows_server1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:173
drop table raw_binlog_rows_server2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:192
drop table myisamt3s1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_flush_tables_with_read_lock.test:195
drop table myisamt3s2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:17
CREATE TABLE t1 (m INT, n INT) ENGINE=MYISAM;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:18
CREATE TABLE t2 (b INT, c INT) ENGINE=BLACKHOLE;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:19
CREATE TABLE t3 (e INT, f INT) ENGINE=NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:22
INSERT INTO t1 VALUES (1,1), (1,2), (2,1), (2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:23
INSERT INTO t2 VALUES (1,1), (1,2), (2,1), (2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:24
UPDATE t1, t2 SET m = 2, b = 3 WHERE n = c;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:27
INSERT INTO t3 VALUES (1,1), (1,2), (2,1), (2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:28
UPDATE t1, t3 SET m = 2, e = 3 WHERE n = f;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_format.test:29
UPDATE t3, t2 SET e = 2, b = 3 WHERE f = c;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:16
insert into mysqltest.t1 values(2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:27
create table invisible(a int primary key) engine=myisam;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:28
insert into invisible values (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:29
insert into invisible values (2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:30
delete from invisible;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:31
drop table invisible;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:37
create table invisible(a int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:48
insert into ndb_binlog_index values (12, 'F', 23, 0, 0, 0, 0, 3, 44, 55, 66, 'H');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:49
insert into ndb_binlog_index values (20, 'G', 23, 0, 0, 0, 0, 5, 44, 55, 77, 'I');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:51
delete from ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_ignore_db.test:81
select count(1) > 0 from raw_binlog_rows where txt like '%ndb_apply_status%';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:12
show create table mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:21
alter table mysql.ndb_binlog_index drop column next_file;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:22
alter table mysql.ndb_binlog_index drop column next_position;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:31
alter table mysql.ndb_binlog_index add column next_position bigint unsigned not null;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:32
alter table mysql.ndb_binlog_index add column next_file varchar(255) not null;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:40
select * from mysql.ndb_binlog_index order by epoch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:43
show variables like 'ndb_log_empty_epochs';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:59
select count(1) > 0 from mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_index.test:62
select bi1.epoch, bi1.Position, bi1.File, bi1.next_position, bi1.next_file,
       bi2.epoch, bi2.Position, bi2.File, bi2.next_position, bi2.next_file
from mysql.ndb_binlog_index as bi1,
     mysql.ndb_binlog_index as bi2
where
     
     bi1.Position != bi1.next_position OR
     bi1.File != bi1.next_file OR
     
     bi1.Position != bi2.Position OR
     bi1.File != bi2.File;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:6
select count(1) from mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:10
create table test.t1 (a int primary key, b varchar(1000), c text) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:14
insert into test.t1 values (1, repeat("B", 1000), repeat("E", 500));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:20
select count(1) from test.t1 where a=1 for update;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:27
select count(1) from test.t1 where a=1 lock in share mode;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:34
select count(1) from test.t1 where a=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_last_commit_epoch.test:40
update test.t1 set b=repeat("E", 1000), c=repeat("A", 5000) where a=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:4
create table test.t1(a int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:7
show variables like '%ndb_log_apply_status%';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:12
select * from mysql.ndb_apply_status;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:16
insert into mysql.ndb_apply_status values (555, 12345, 'binlog.000001', 20, 30);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:17
insert into mysql.ndb_apply_status values (666, 67890, 'binlog.000001', 50, 60);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:18
replace into test.t1 values (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_apply_status.test:43
replace into test.t1 values (2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_bin.test:22
create table t1 (a int key, b int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_bin.test:23
create table t2 (a int key, b int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_bin.test:25
alter table t1 add c int;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_bin.test:40
create table t1 (d int key, e int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_bin.test:41
create table t2 (d int key, e int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:34
create table test.t1 (
  a int primary key,
  b varchar(2000),
  c int not null unique,
  d int,
  key(d)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:41
insert into test.t1 values
 (1, "Initial data 1", 1, 1),
 (2, "Initial data 2", 2, 2),
 (3, "Initial data 3", 3, 3),
 (4, "Initial data 4", 4, 4),
 (5, "Initial data 5", 5, 5),
 (6, "Initial data 6", 6, 6),
 (7, "Initial data 7", 7, 7),
 (8, "Initial data 8", 8, 8),
 (9, "Initial data 9", 9, 9),
 (10, "Initial data 10", 10, 10);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:53
create table test.synch(x int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:76
SET ndb_log_exclusive_reads= 1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:77
select * from test.t1 where a = 7 order by a for update;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:81
insert into test.synch values (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:101
select "mysqld1:",replace(txt, '\r', '') as txt from raw_binlog_rows where replace(txt, '\r', '') like "### % `test`.`t1`" or txt like "### Extra row ndb info: data_format:%";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:108
insert into test.synch values (2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:128
select "mysqld2:",replace(txt, '\r', '') as txt from raw_binlog_rows where replace(txt, '\r', '') like "### % `test`.`t1`" or txt like "### Extra row ndb info: data_format:%";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:136
insert into test.synch values (3);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:156
select "mysqld3:",replace(txt, '\r', '') as txt from raw_binlog_rows where replace(txt, '\r', '') like "### % `test`.`t1`" or txt like "### Extra row ndb info: data_format:%";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:164
insert into test.synch values (4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:184
select "mysqld4:",replace(txt, '\r', '') as txt from raw_binlog_rows where replace(txt, '\r', '') like "### % `test`.`t1`" or txt like "### Extra row ndb info: data_format:%";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:190
SET ndb_log_exclusive_reads= 0;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:198
delete from test.synch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:218
select * from test.t1 where c = 7 order by a for update;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:359
select * from test.t1 where d = 7 order by a for update;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:500
select * from test.t1 where b like "Initial data 7" order by a for update;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_reads.test:614
drop table test.synch, test.t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:8
create table t2 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:28
update t1 set b=20 where a=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:47
insert into t1 values (3,3);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:48
insert into t1 values (4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:49
insert into t1 values (5,5);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:59
insert into t1 values (6,6);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:60
update t1 set b=40 where a=4;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:72
insert into t1 values (7,7);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:73
insert into t2 values (7,7);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:74
insert into t2 values (8,8);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:84
insert into t1 values (8,8);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:85
insert into t1 values (9,9);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:95
update t1 set b=100 where a=10;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_log_transaction_id.test:96
delete from t1 where a=10;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:6
show variables like '%binlog_format%';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:9
create table test.t1 (a int primary key, b int) engine=myisam;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:10
create table test.notes (a varchar(1000)) engine=myisam;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:15
insert into test.notes values ("Scattered single statement transactions");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:16
insert into test.t1 values (1,1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:17
insert into test.t1 values (2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:21
insert into test.notes values ("Some composite transactions, starting with diff ops");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:24
update t1 set b=11 where a=10;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:28
update t1 set b=20 where a=10;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:29
insert into t1 values (21,21);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:34
update t1 set b=22 where a=21;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:37
insert into test.notes values ("Some composite transactions with multiple ops");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:39
insert into t1 values (30,30);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:40
insert into t1 values (31,31);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:41
insert into t1 values (32,32);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:42
insert into t1 values (33,33);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:43
insert into t1 values (34,34);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:44
insert into t1 values (35,35);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:45
insert into t1 values (36,36);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:46
insert into t1 values (37,37);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:47
insert into t1 values (38,38);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:48
insert into t1 values (39,39);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:52
update t1 set b=b+10 where a >= 30;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:56
delete from t1 where a >= 30;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:62
drop table test.notes;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_manual_apply.test:65
create table test.notes (a varchar(1000)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:7
CREATE TABLE t3 (dummy INT PRIMARY KEY) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:24
CREATE TABLE t2 (a INT PRIMARY KEY, b int) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:27
INSERT INTO t2 VALUES (1,1),(2,2);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:31
SELECT epoch FROM
  mysql.ndb_binlog_index ORDER BY epoch DESC LIMIT 1 into @the_epoch;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:34
SELECT @the_epoch,inserts,updates,deletes,schemaops FROM
  mysql.ndb_binlog_index ORDER BY epoch DESC LIMIT 1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:57
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:60
select epoch FROM
  mysql.ndb_binlog_index ORDER BY epoch DESC LIMIT 1 into @the_epoch2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi.test:63
SELECT @the_epoch2,inserts,updates,deletes,schemaops FROM
  mysql.ndb_binlog_index ORDER BY epoch DESC LIMIT 1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi_conn_fail.test:92
select * from t1 LIMIT 1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_multi_conn_fail.test:98
create table test.t2 (a int primary key) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge.test:34
create table test.tm (b varchar(1000)) engine=myisam;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:26
SHOW VARIABLES LIKE 'ndb_log_bin';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:31
CREATE TABLE check_binlog_name (a int primary key) engine = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:32
INSERT INTO check_binlog_name VALUES (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:33
DROP TABLE check_binlog_name;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:42
CREATE TABLE t1 (a int PRIMARY KEY) ENGINE=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:55
CREATE TEMPORARY TABLE save_rows_from_binlog_index AS
  SELECT * FROM mysql.ndb_binlog_index ORDER BY epoch LIMIT 3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:62
INSERT INTO mysql.ndb_binlog_index SELECT * FROM save_rows_from_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:65
insert into mysql.ndb_binlog_index values
  (9, 'Test.000001', 20, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),
  (9, 'Test.000001', 21, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),
  (9, 'Test.000001', 22, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),

  (9, './Test.000002', 23, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),
  (9, './Test.000002', 24, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),

  (9, '/home/a/b/c/d/e/f/Test.000004', 25, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),
  (9, 'c:\\Progra~1\\WinAmp\\Skins\\Test.000005', 26, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file'),

  (9, './Test.000006/', 27, 0, 0, 0, 0, 0, 0, 0, 0, 'Next file');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:80
SELECT DISTINCT(File) FROM mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_orphans.test:89
SELECT COUNT(File) = 5 FROM mysql.ndb_binlog_index;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_startup.test:10
create table stuff (a int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_startup.test:13
insert into stuff values (1);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_purge_startup.test:55
drop table stuff;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_restore.test:28
select * from t1 where 1=0  ;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_restore.test:39
create table binlogmarker (a int) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_restore.test:47
drop table binlogmarker;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_restore.test:68
drop table binlogmarker, t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_restore.test:76
CREATE DATABASE IF NOT EXISTS BANK;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_restore.test:130
select count(*) from TRANSACTION;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_setup_fail.test:33
CREATE TABLE t1 (a int primary key, b blob) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_setup_fail.test:34
CREATE TABLE t2 (a int primary key, b blob) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_setup_fail.test:35
CREATE TABLE t3 (a int primary key, b blob) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_setup_fail.test:36
CREATE TABLE t4 (a int primary key, b blob) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_setup_fail.test:60
ALTER TABLE t1 ADD COLUMN c VARCHAR(8), ALGORITHM=COPY;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_sighup.test:20
CREATE TABLE t1 (a int PRIMARY KEY) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_size_based_rotate.test:4
SET @start_value = @@global.max_binlog_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_size_based_rotate.test:6
SELECT @@global.max_binlog_size;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_size_based_rotate.test:9
create table t1 (
  a varchar(10000) character set latin1
) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_size_based_rotate.test:19
insert into t1 values (repeat('B', 10000));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:14
call mtr.add_suppression("Failed to setup binlogging");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:73
CREATE TABLE t1 (k INT PRIMARY KEY, a VARCHAR(1024), b VARBINARY(2048)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:87
INSERT INTO t1 VALUES (1, 'first', x'6F6464'),
                      (2, 'second', x'6576656E'),
                      (3, 'first', x'6F6464'),
                      (4, 'second', x'6576656E'),
                      (5, 'first', x'6F6464'),
                      (6, 'second', x'6576656E'),
                      (7, 'first', x'6F6464'),
                      (8, 'second', x'6576656E'),
                      (9, 'first', x'6F6464'),
                      (10, 'second', x'6576656E'),
                      (11, 'first', x'6F6464'),
                      (12, 'second', x'6576656E');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:105
SET sql_log_bin = 'OFF';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:133
SELECT IF(COUNT(*)-@data_volume BETWEEN -3 AND +3, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:148
SET sql_log_bin = 'ON';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:188
CREATE TABLE t2 (k INT PRIMARY KEY, a VARCHAR(2048), b VARBINARY(4096)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:206
INSERT INTO t2 VALUES (1, 'odd', repeat(x'6F6464',1024)),
                      (2, 'even', repeat(x'6576656E',1024)),
                      (3, 'odd', repeat(x'6F6464',1024)),
                      (4, 'even', repeat(x'6576656E',1024)),
                      (5, 'odd', repeat(x'6F6464',1024)),
                      (6, 'even', repeat(x'6576656E',1024)),
                      (7, 'odd', repeat(x'6F6464',1024)),
                      (8, 'even', repeat(x'6576656E',1024)),
                      (9, 'odd', repeat(x'6F6464',1024)),
                      (10, 'even', repeat(x'6576656E',1024)),
                      (11, 'odd', repeat(x'6F6464',1024)),
                      (12, 'even', repeat(x'6576656E',1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:255
SELECT IF(COUNT(*)-@data_volume BETWEEN -3 AND +3, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:327
CREATE TABLE t3 (k INT PRIMARY KEY, a VARCHAR(4096), b VARBINARY(8192)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:345
INSERT INTO t3 VALUES (1, 'odd', repeat(x'6F6464',2048)),
                      (2, 'even', repeat(x'6576656E',2048)),
                      (3, 'odd', repeat(x'6F6464',2048)),
                      (4, 'even', repeat(x'6576656E',2048)),
                      (5, 'odd', repeat(x'6F6464',2048)),
                      (6, 'even', repeat(x'6576656E',2048)),
                      (7, 'odd', repeat(x'6F6464',2048)),
                      (8, 'even', repeat(x'6576656E',2048)),
                      (9, 'odd', repeat(x'6F6464',2048)),
                      (10, 'even', repeat(x'6576656E',2048)),
                      (11, 'odd', repeat(x'6F6464',2048)),
                      (12, 'even', repeat(x'6576656E',2048));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:393
SELECT IF(COUNT(*)-@data_volume BETWEEN -2 AND +3, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:406
SELECT IF(COUNT(*)-@data_volume BETWEEN -3 AND +3, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:419
SELECT IF(COUNT(*)-@data_volume BETWEEN -3 AND +2, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:457
CREATE TABLE t4 (k INT PRIMARY KEY, a VARCHAR(1024), b VARBINARY(4096)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:496
INSERT INTO t4 VALUES (1, 'odd', repeat(x'6F6464',1024)),
                      (2, 'even', repeat(x'6576656E',1024)),
                      (3, 'odd', repeat(x'6F6464',1024)),
                      (4, 'even', repeat(x'6576656E',1024)),
                      (5, 'odd', repeat(x'6F6464',1024)),
                      (6, 'even', repeat(x'6576656E',1024)),
                      (7, 'odd', repeat(x'6F6464',1024)),
                      (8, 'even', repeat(x'6576656E',1024)),
                      (9, 'odd', repeat(x'6F6464',1024)),
                      (10, 'even', repeat(x'6576656E',1024)),
                      (11, 'odd', repeat(x'6F6464',1024)),
                      (12, 'even', repeat(x'6576656E',1024));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:545
SELECT IF(COUNT(*)-@data_volume BETWEEN -3 AND +3, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t4;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:611
CREATE TABLE t5 (k INT PRIMARY KEY, b BLOB, t TEXT) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:632
CREATE TABLE t6_p (k INT PRIMARY KEY, v VARCHAR(8)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:633
CREATE TABLE t6_c (j INT PRIMARY KEY,
                   p_id INT NOT NULL,
                   CONSTRAINT p_id_fk FOREIGN KEY(p_id) REFERENCES t6_p(k)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:643
CREATE TABLE t6_p1 (k INT PRIMARY KEY, v VARCHAR(8)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:644
CREATE TABLE t6_c1 (j INT PRIMARY KEY,
                    p_id INT NOT NULL,
                    CONSTRAINT p1_id_fk FOREIGN KEY(p_id) REFERENCES t6_p1(k)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:677
CREATE TABLE t7 (k INT PRIMARY KEY, j INT NOT NULL, UNIQUE KEY(j)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:685
CREATE TABLE t7_1 (k INT PRIMARY KEY, j INT NOT NULL, UNIQUE KEY(j)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:709
DROP TABLE t6_c;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:710
DROP TABLE t6_p;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:711
DROP TABLE t6_c1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:712
DROP TABLE t6_p1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows.test:714
DROP TABLE t7_1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:28
CREATE PROCEDURE do_insert(in tab VARCHAR(16), in count INT, in start_id INT)
  BEGIN
    DECLARE iter INT default start_id;
    DECLARE stop INT default start_id + count;
    
    WHILE iter < stop DO
      SET @pstmt = CONCAT('INSERT INTO ', tab, ' VALUES (?, ?, ?)');
      SET @val1 = repeat('row', 128);
      SET @val2 = repeat('boat', 512);
      SET @iter = iter;
      PREPARE stmt FROM @pstmt;
      EXECUTE stmt USING @iter,@val1, @val2;
      DEALLOCATE PREPARE stmt;
      SET iter = iter + 1;
    END WHILE;
  END;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:99
CALL do_insert('t1', 1024, 0);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:100
CALL do_insert('t1', 1024, 1024);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:137
SELECT IF(COUNT(*)-@data_volume BETWEEN -@ceil AND +@ceil, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:211
CALL do_insert('t2', 1024, 0);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:212
CALL do_insert('t2', 1024, 1024);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:213
CALL do_insert('t2', 1024, 2048);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:253
SELECT IF(COUNT(*)-@data_volume BETWEEN -@ceil AND +@ceil, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:344
CALL do_insert('t3', 2048, 0);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:345
CALL do_insert('t3', 2048, 2048);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:346
CALL do_insert('t3', 2048, 4096);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:387
SELECT IF(COUNT(*)-@data_volume BETWEEN -@ceil AND +@ceil, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t3;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_big.test:459
DROP PROCEDURE do_insert;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:71
ALTER TABLE mysql.ndb_replication ADD COLUMN binlog_row_slice_count INT UNSIGNED AFTER binlog_type;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:72
ALTER TABLE mysql.ndb_replication ADD COLUMN binlog_row_slice_id INT UNSIGNED AFTER binlog_type;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:73
DESCRIBE mysql.ndb_replication;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:76
CREATE TABLE t1 (k INT PRIMARY KEY) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:77
SELECT * FROM mysql.ndb_replication WHERE table_name = "t1";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:91
CREATE TABLE t1 (k INT PRIMARY KEY, b BLOB) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:147
SELECT * FROM mysql.ndb_replication WHERE table_name = 't1';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:149
CREATE TABLE t1 (k INT PRIMARY KEY, a VARCHAR(128), b VARBINARY(128)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:162
INSERT INTO t1 VALUES (1, 'first', x'6F6464'),
                      (2, 'second', x'6576656E'),
                      (3, 'third', x'6F6464'),
                      (4, 'fourth', x'6576656E'),
                      (5, 'fifth', x'6F6464'),
                      (6, 'sixth', x'6576656E'),
                      (7, 'seventh', x'6F6464'),
                      (8, 'eighth', x'6576656E'),
                      (9, 'ninth', x'6F6464'),
                      (10, 'tenth', x'6576656E'),
                      (11, 'eleventh', x'6F6464'),
                      (12, 'twelfth', x'6576656E');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:253
SELECT * FROM mysql.ndb_replication WHERE table_name = 't2';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:255
CREATE TABLE t2 (k INT PRIMARY KEY, a VARCHAR(1024), b VARBINARY(2048)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:277
INSERT INTO t2 VALUES (1, 'first', x'6F6464'),
                      (2, 'second', x'6576656E'),
                      (3, 'first', x'6F6464'),
                      (4, 'second', x'6576656E'),
                      (5, 'first', x'6F6464'),
                      (6, 'second', x'6576656E'),
                      (7, 'first', x'6F6464'),
                      (8, 'second', x'6576656E'),
                      (9, 'first', x'6F6464'),
                      (10, 'second', x'6576656E'),
                      (11, 'first', x'6F6464'),
                      (12, 'second', x'6576656E');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:321
SELECT IF(COUNT(*)-@data_volume BETWEEN -2 AND +3, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:345
SELECT IF(COUNT(*)-@data_volume BETWEEN -3 AND +2, 'YES', CONCAT('NO - ',COUNT(*))) AS BALANCED FROM t2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:412
SELECT * FROM mysql.ndb_replication WHERE table_name = 't3';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:414
CREATE TABLE t3 (k INT PRIMARY KEY, a VARCHAR(1024), b VARBINARY(2048)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:427
INSERT INTO t3 VALUES (1, 'first', x'6F6464'),
                      (2, 'second', x'6576656E'),
                      (3, 'first', x'6F6464'),
                      (4, 'second', x'6576656E'),
                      (5, 'first', x'6F6464'),
                      (6, 'second', x'6576656E'),
                      (7, 'first', x'6F6464'),
                      (8, 'second', x'6576656E'),
                      (9, 'first', x'6F6464'),
                      (10, 'second', x'6576656E'),
                      (11, 'first', x'6F6464'),
                      (12, 'second', x'6576656E');
--#
-- source: suite/ndb_binlog/t/ndb_binlog_split_rows_rpltab.test:501
DROP TABLE mysql.ndb_replication;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_startup_fail.test:12
call mtr.add_suppression("cluster disconnect An incident event");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_startup_fail.test:18
call mtr.add_suppression("Failed to setup binlog");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_startup_fail.test:20
call mtr.add_suppression("Server shutdown in progress");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_startup_fail.test:22
call mtr.add_suppression("mysqld startup an incident event");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_startup_fail.test:24
call mtr.add_suppression("Requesting server shutdown");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:27
CREATE TABLE test_log_table_maps (id INT PRIMARY KEY, what VARCHAR(128)) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:43
SELECT * FROM test_log_table_maps ORDER BY id;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:67
DROP TABLE test_log_table_maps;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:99
CREATE TABLE test_blob_log_table_maps (id INT PRIMARY KEY, b BLOB, lb LONGBLOB, lt LONGTEXT) ENGINE = NDB;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:101
INSERT INTO test_blob_log_table_maps VALUES (1, repeat("!", 512), repeat("@", 512), repeat("#", 512)),
                                            (2, repeat("!", 512), repeat("$", 512), repeat("&", 512)),
                                            (3, repeat("!", 512), repeat("%", 512), repeat("^", 512)),
                                            (4, repeat("!", 512), repeat("*", 512), repeat("~", 512));
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:108
SELECT id FROM test_blob_log_table_maps ORDER by id;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:110
UPDATE test_blob_log_table_maps
SET lb = repeat("+", 256), lt = repeat("-", 128)
WHERE id BETWEEN 1 and 4;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:115
SELECT COUNT(lb), COUNT(lt) FROM test_blob_log_table_maps;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:117
DELETE FROM test_blob_log_table_maps;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:120
SELECT COUNT(*) FROM test_blob_log_table_maps;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_table_map_log.test:125
DROP TABLE test_blob_log_table_maps;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_test_conflict_flags.test:45
select replace(txt, '\r', '') as txt from raw_binlog_rows where txt like '### Extra row ndb info: data_format:%';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_testevent_ord.test:9
call mtr.add_suppression("Detected event buffer full");
--#
-- source: suite/ndb_binlog/t/ndb_binlog_unique_epoch.test:10
alter table mysql.ndb_binlog_index drop primary key;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variant_ddl.test:16
show variables like '%log_update%';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:35
create table ab(a1 int, a2 int, a3 int, a4 int, a5 int, primary key(a2,a5)) engine = ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:36
create table ba(ks int primary key, st int, lp int) engine = ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:37
create table cpk(nonchar int, charone varchar(100), chartwo varchar(100),
                 other int,
                 primary key (nonchar, charone, chartwo)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:80
insert into ab values (1,1,1,1,1), (2,2,2,2,2), (3,3,3,3,3), (4,4,4,4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:81
update ab set a3=111 where a2=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:82
update ab set a1=222, a4=222 where a2=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:84
insert into ba values (1, 1, 1), (2,2,2), (3,3,3), (4,4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:85
update ba set lp=40 where ks=4;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:86
delete from ba where ks=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:88
insert into cpk values(1, "ABCD", "WXYZ", 100);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:89
insert into cpk values(2, "ABCD", "WXYZ", 100);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:90
insert into cpk values(3, "ABCD", "WXYZ", 100);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:91
insert into cpk values(4, "ABCD", "WXYZ", 100);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:92
insert into cpk values(5, "ABCD", "WXYZ", 100);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:93
insert into cpk values(6, "ABCD", "WXYZ", 100);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:96
update cpk set charone="abcd" where charone="ABCD" and nonchar=1 and chartwo="WXYZ";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:98
update cpk set chartwo="wxyz" where charone="ABCD" and nonchar=2 and chartwo="WXYZ";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:100
update cpk set charone="abcd", chartwo="wxyz" where charone="ABCD" and nonchar=3 and chartwo="WXYZ";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:102
update cpk set charone="ABCD", chartwo="WXYZ" where charone="ABCD" and nonchar=4 and chartwo="WXYZ";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:104
update cpk set charone="ABCD", chartwo="WXYZ", other=200 where charone="ABCD" and nonchar=5 and chartwo="WXYZ";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:106
update cpk set charone="abcd", chartwo="wxyz", other=200 where charone="ABCD" and nonchar=6 and chartwo="WXYZ";
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:139
delete from ba;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:150
show variables like 'ndb_log_update%';
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:159
select * from ab order by a2,a4;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:160
delete from ab;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:161
select * from ba order by ks;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:163
select * from cpk order by nonchar;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:164
delete from cpk;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:256
drop table ab;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:257
drop table ba;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:258
drop table cpk;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:273
insert into mysql.ndb_replication values("test", "t1", 0, 6, NULL);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:274
insert into mysql.ndb_replication values("test", "t2", 0, 7, NULL);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:275
insert into mysql.ndb_replication values("test", "t3", 0, 8, NULL);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:276
insert into mysql.ndb_replication values("test", "t4", 0, 9, NULL);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:278
create table t1(a1 int, a2 int, a3 int, a4 int, a5 int, primary key(a2,a5)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:279
create table t2(a1 int, a2 int, a3 int, a4 int, a5 int, primary key(a2,a5)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:280
create table t3(a1 int, a2 int, a3 int, a4 int, a5 int, primary key(a2,a5)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:281
create table t4(a1 int, a2 int, a3 int, a4 int, a5 int, primary key(a2,a5)) engine=ndb;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:288
insert into t1 values (1,1,1,1,1), (2,2,2,2,2), (3,3,3,3,3), (4,4,4,4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:289
insert into t2 values (1,1,1,1,1), (2,2,2,2,2), (3,3,3,3,3), (4,4,4,4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:290
insert into t3 values (1,1,1,1,1), (2,2,2,2,2), (3,3,3,3,3), (4,4,4,4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:291
insert into t4 values (1,1,1,1,1), (2,2,2,2,2), (3,3,3,3,3), (4,4,4,4,4);
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:292
update t1 set a3=111 where a2=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:293
update t1 set a1=222, a4=222 where a2=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:294
update t2 set a3=111 where a2=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:295
update t2 set a1=222, a4=222 where a2=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:296
update t3 set a3=111 where a2=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:297
update t3 set a1=222, a4=222 where a2=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:298
update t4 set a3=111 where a2=1;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:299
update t4 set a1=222, a4=222 where a2=2;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:327
select * from t1 order by a2,a5;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:328
select * from t2 order by a2,a5;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:329
select * from t3 order by a2,a5;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:330
select * from t4 order by a2,a5;
--#
-- source: suite/ndb_binlog/t/ndb_binlog_variants.test:333
drop table mysql.ndb_replication;
