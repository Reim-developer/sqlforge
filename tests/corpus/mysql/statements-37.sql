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
-- source: suite/ndb/t/ndb_addnode.test:39
create table t6(id int not null primary key, dat blob, txt text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:40
create table t10 (id int primary key, data int, other int, unique(other)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:9
create table t_offset(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:10
create table t_orig(id int PRIMARY KEY, d1 bigint, d2 int, key(d1), key(d2)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:15
insert into t_orig values (1,1,1), (2,1,1);
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:45
create table t_new(id int PRIMARY KEY, d1 bigint, d2 int, key(d1), key(d2)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:48
insert into t_new select * from t_orig;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:95
drop table t_offset,t_orig,t_new;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:13
create table t1 (a int primary key, b varchar(100), c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:17
insert into t1 values (1, repeat('C', 90),2);
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:18
insert into t1 select a+1, b, c+1 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:19
insert into t1 select a+2, b, c+2 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:20
insert into t1 select a+4, b, c+4 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:21
insert into t1 select a+8, b, c+8 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:22
insert into t1 select a+16, b, c+16 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:23
insert into t1 select a+32, b, c+32 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:24
insert into t1 select a+64, b, c+64 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:25
insert into t1 select a+128, b, c+128 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:26
insert into t1 select a+256, b, c+256 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:27
insert into t1 select a+512, b, c+512 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:28
insert into t1 select a+1024, b, c+1024 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:29
insert into t1 select a+2048, b, c+2048 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:30
insert into t1 select a+4096, b, c+4096 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:49
select count(1), sum(inserts), sum(updates), sum(deletes) from mysql.ndb_binlog_index;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:78
create table test.t1 (a int auto_increment primary key,
                      b text,
                      c text,
                      d int, unique(d)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:167
select count(epoch) > 100,  
       sum(inserts) > 1000, 
       sum(updates) > 1000, 
       sum(deletes) > 1000 
  from mysql.ndb_binlog_index;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:174
drop table test.t1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:12
CREATE TABLE t1 (
  a INT NOT NULL,
  b INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table.test:19
ALTER TABLE t1 ADD COLUMN c int not null;
--#
-- source: suite/ndb/t/ndb_alter_table.test:43
create table t1 (
col1 int not null auto_increment primary key,
col2 varchar(30) not null,
col3 varchar (20) not null,
col4 varchar(4) not null,
col5 enum('PENDING', 'ACTIVE', 'DISABLED') not null,
col6 int not null, to_be_deleted int)  ENGINE=ndbcluster charset=latin1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:53
insert into t1 values
(0,4,3,5,"PENDING",1,7),(NULL,4,3,5,"PENDING",1,7),(31,4,3,5,"PENDING",1,7), (7,4,3,5,"PENDING",1,7), (NULL,4,3,5,"PENDING",1,7), (100,4,3,5,"PENDING",1,7), (99,4,3,5,"PENDING",1,7), (8,4,3,5,"PENDING",1,7), (NULL,4,3,5,"PENDING",1,7);
--#
-- source: suite/ndb/t/ndb_alter_table.test:67
insert into t1 values (2, NULL,4,3,5,99,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:72
insert into t1 values (0,0,4,3,5,99,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:74
insert into t1 values (1,0,4,3,5,99,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:76
alter table t1 drop column col4_5;
--#
-- source: suite/ndb/t/ndb_alter_table.test:77
insert into t1 values (2,0,4,3,5,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:98
alter table t1 drop c;
--#
-- source: suite/ndb/t/ndb_alter_table.test:108
CREATE TABLE t1 (
  a INT NOT NULL PRIMARY KEY,
  b INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table.test:113
INSERT INTO t1 VALUES (0,1),(17,18);
--#
-- source: suite/ndb/t/ndb_alter_table.test:119
INSERT INTO t1 VALUES (0,19),(20,21);
--#
-- source: suite/ndb/t/ndb_alter_table.test:130
alter table  t1 add c int not null unique auto_increment;
--#
-- source: suite/ndb/t/ndb_alter_table.test:132
INSERT INTO t1 VALUES (1,2,0),(18,19,4),(20,21,0);
--#
-- source: suite/ndb/t/ndb_alter_table.test:200
create table t1 (
ai bigint auto_increment,
c001 int(11) not null,
c002 int(11) not null,
c003 int(11) not null,
c004 int(11) not null,
c005 int(11) not null,
c006 int(11) not null,
c007 int(11) not null,
c008 int(11) not null,
c009 int(11) not null,
c010 int(11) not null,
c011 int(11) not null,
c012 int(11) not null,
c013 int(11) not null,
c014 int(11) not null,
c015 int(11) not null,
c016 int(11) not null,
c017 int(11) not null,
c018 int(11) not null,
c019 int(11) not null,
c020 int(11) not null,
c021 int(11) not null,
c022 int(11) not null,
c023 int(11) not null,
c024 int(11) not null,
c025 int(11) not null,
c026 int(11) not null,
c027 int(11) not null,
c028 int(11) not null,
c029 int(11) not null,
c030 int(11) not null,
c031 int(11) not null,
c032 int(11) not null,
c033 int(11) not null,
c034 int(11) not null,
c035 int(11) not null,
c036 int(11) not null,
c037 int(11) not null,
c038 int(11) not null,
c039 int(11) not null,
c040 int(11) not null,
c041 int(11) not null,
c042 int(11) not null,
c043 int(11) not null,
c044 int(11) not null,
c045 int(11) not null,
c046 int(11) not null,
c047 int(11) not null,
c048 int(11) not null,
c049 int(11) not null,
c050 int(11) not null,
c051 int(11) not null,
c052 int(11) not null,
c053 int(11) not null,
c054 int(11) not null,
c055 int(11) not null,
c056 int(11) not null,
c057 int(11) not null,
c058 int(11) not null,
c059 int(11) not null,
c060 int(11) not null,
c061 int(11) not null,
c062 int(11) not null,
c063 int(11) not null,
c064 int(11) not null,
c065 int(11) not null,
c066 int(11) not null,
c067 int(11) not null,
c068 int(11) not null,
c069 int(11) not null,
c070 int(11) not null,
c071 int(11) not null,
c072 int(11) not null,
c073 int(11) not null,
c074 int(11) not null,
c075 int(11) not null,
c076 int(11) not null,
c077 int(11) not null,
c078 int(11) not null,
c079 int(11) not null,
c080 int(11) not null,
c081 int(11) not null,
c082 int(11) not null,
c083 int(11) not null,
c084 int(11) not null,
c085 int(11) not null,
c086 int(11) not null,
c087 int(11) not null,
c088 int(11) not null,
c089 int(11) not null,
c090 int(11) not null,
c091 int(11) not null,
c092 int(11) not null,
c093 int(11) not null,
c094 int(11) not null,
c095 int(11) not null,
c096 int(11) not null,
c097 int(11) not null,
c098 int(11) not null,
c099 int(11) not null,
c100 int(11) not null,
c101 int(11) not null,
c102 int(11) not null,
c103 int(11) not null,
c104 int(11) not null,
c105 int(11) not null,
c106 int(11) not null,
c107 int(11) not null,
c108 int(11) not null,
c109 int(11) not null,
primary key (ai),
unique key tx1 (c002, c003, c004, c005)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:314
create index tx2
on t1 (c010, c011, c012, c013);
--#
-- source: suite/ndb/t/ndb_alter_table.test:320
create table t1 (a int primary key auto_increment, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:321
insert into t1 (b) values (101),(102),(103);
--#
-- source: suite/ndb/t/ndb_alter_table.test:322
select * from t1 where a = 3;
--#
-- source: suite/ndb/t/ndb_alter_table.test:324
insert into t2 (b) values (201),(202),(203);
--#
-- source: suite/ndb/t/ndb_alter_table.test:325
select * from t2 where a = 6;
--#
-- source: suite/ndb/t/ndb_alter_table.test:326
alter table t2 add c int;
--#
-- source: suite/ndb/t/ndb_alter_table.test:327
insert into t2 (b) values (301),(302),(303);
--#
-- source: suite/ndb/t/ndb_alter_table.test:328
select * from t2 where a = 9;
--#
-- source: suite/ndb/t/ndb_alter_table.test:330
insert into t1 (b) values (401),(402),(403);
--#
-- source: suite/ndb/t/ndb_alter_table.test:331
select * from t1 where a = 12;
--#
-- source: suite/ndb/t/ndb_alter_table.test:336
create table t1(a int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:341
update t1 set a = 17 where a = 1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:345
update t1 set a = 1 where a = 17;
--#
-- source: suite/ndb/t/ndb_alter_table.test:353
create unique index pk on t1(a);
--#
-- source: suite/ndb/t/ndb_alter_table.test:364
create table t1 (a int not null primary key, b int not null default 0, c varchar(254)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:375
create table t1 (a int not null, b int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:376
insert into t1 values (1, 300), (2, 200), (3, 100);
--#
-- source: suite/ndb/t/ndb_alter_table.test:395
CREATE TABLE t1
(a INT NOT NULL PRIMARY KEY, b VARCHAR(20), c VARCHAR(20))
ENGINE = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:415
CREATE TABLE t1(id INT, PRIMARY KEY(id)) ENGINE=NDB CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:438
create table tbasic(
  id int not null,
  name varchar(20), age int
) engine=ndb charset=latin1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:443
SELECT read_backup, fully_replicated from ndbinfo.dictionary_tables
  WHERE table_name = 'tbasic';
--#
-- source: suite/ndb/t/ndb_alter_table.test:451
drop table tbasic;
--#
-- source: suite/ndb/t/ndb_alter_table2.test:25
INSERT INTO t1 VALUES (9411,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:29
INSERT INTO t1 VALUES (9412,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:33
INSERT INTO t1 VALUES (9413,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:37
INSERT INTO t1 VALUES (9414,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:41
INSERT INTO t1 VALUES (9415,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:65
CREATE TABLE t1 (
  a INT NOT NULL PRIMARY KEY,
  b INT NOT NULL,
  c INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:8
create table t1 ( a int primary key, b varchar(10), c varchar(10), index (b) )
engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:10
insert into t1 values (1,'one','one'), (2,'two','two'), (3,'three','three');
--#
-- source: suite/ndb/t/ndb_alter_table3.test:11
create index c on t1(c);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:14
select * from t1 where c = 'two';
--#
-- source: suite/ndb/t/ndb_alter_table3.test:24
create table t3 (a int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:48
drop table if exists t6;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:50
create table t6 (a int primary key ,b int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:51
insert into t6 values(1,12), (2,12);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:54
delete from t6;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:68
create table t1(
  a int primary key,
  b int unique key
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:74
create table t2(
  a int,
  b int,
  c int unique key,
  constraint fk1 foreign key (a) references t1(a),
  constraint fk2 foreign key (b) references t1(b)
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:88
create index id1 on t2(a);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:94
insert into t1 values (1,10), (2,20), (3,30), (4,40);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:95
insert into t2 values (1,10,100), (2,20,200);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:101
insert into t2 values (5,50,500);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:104
create table t3(
  a int,
  constraint fk3 foreign key (a) references t2(c)
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:110
create unique index id2 on t2(b);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:118
insert into t2 values (3,30,300), (4,40,400);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:125
insert into t3 values (100), (200);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:127
insert into t3 values (500);
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:14
CREATE VIEW ndb_show_tables_results AS
  SELECT
    id,
     
    'UserTable' AS type,
     
    CONCAT("'", CONCAT(SUBSTRING_INDEX(fq_name, "/", -1), "'")) AS name
  FROM ndbinfo.dict_obj_info WHERE type = 2  ;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:30
CREATE TABLE t1 (a INT UNSIGNED KEY, b INT UNSIGNED, e INT UNIQUE, f TEXT) ROW_FORMAT=DYNAMIC ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:31
INSERT INTO t1 values (1,1,1,"One");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:41
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%' and type like '%UserTable%';
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:45
INSERT INTO t1 values (2,2,2,"Two");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:50
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%'

--source show_attributes.inc

INSERT INTO t1 values (3,3,3,"Three");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:59
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%'

--source show_attributes.inc

INSERT INTO t1 values (4,4,4,"Four");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:68
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%'

--source show_attributes.inc

INSERT INTO t1 values (5,5,5,"Five");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:77
UPDATE t1 set extra1="XXXX", extra2="YYYY";
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:148
DROP VIEW ndb_show_tables_results;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:23
CREATE TABLE t (x int primary key)
  ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:35
CREATE TABLE t (x int primary key)
  ENGINE=ndbcluster comment="A comment";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:67
CREATE TABLE t30 (col1 int PRIMARY KEY, col2 int)
  ENGINE=ndb COMMENT="NDB_TABLE=NOLOGGING=1,READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:83
drop table t30;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:90
CREATE TABLE t30 (col1 int PRIMARY KEY, col2 int) ENGINE=ndb
COMMENT="NDB_TABLE=NOLOGGING=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:108
CREATE TABLE t30 (col1 int PRIMARY KEY, col2 int)
  ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:148
CREATE TABLE t (a int primary key)
 COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM" engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:173
CREATE TABLE t1 (a int PRIMARY KEY) engine=ndbcluster
  COMMENT="NDB_TABLE=NOLOGGING=1,READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:185
CREATE TABLE t1 (a int PRIMARY KEY) engine=ndbcluster
  COMMENT="NDB_TABLE=PARTITION_BALANCE=unknown_part_bal";
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:18
create table cambridge (a int primary key, b int, c int, d int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:19
insert into cambridge values (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:21
create table oxford(a int primary key, b int, c text, d int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:22
insert into oxford values 
  (1,1,repeat('B', 1000), 1),
  (2,2,repeat('B', 1000), 2),
  (3,3,repeat('B', 1000), 3),
  (4,4,repeat('B', 1000), 4),
  (5,5,repeat('B', 1000), 5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:79
update cambridge set b=a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:83
create table bristol
  (a int primary key, b int, c int, 
   foreign key (b) references cambridge (b) on update cascade on delete cascade)
  engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:88
insert into bristol values (2,2,2), (3,3,3), (4,4,4), (5,5,5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:107
drop table bristol;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:141
alter table test.cambridge add column d int;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:162
alter table test.oxford add column d int;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:292
select a from cambridge order by a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:294
insert into bristol select a,a,a from cambridge;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:326
update cambridge set c=a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:327
select a,c from cambridge order by a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:338
insert into test.cambridge values 
  (20,20,20,20),
  (21,21,21,21),
  (22,22,22,22),
  (23,23,23,23);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:344
update test.cambridge set c=1000;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:345
delete from test.cambridge where a=6;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:348
select a,c from test.cambridge order by a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:365
drop table oxford;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:366
drop table cambridge;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:373
create table mab_rp (a int primary key, b int, c int, d int) engine=ndb COMMENT='NDB_TABLE=READ_BACKUP=0';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:374
create table mab_rb (a int primary key, b int, c int, d int) engine=ndb COMMENT='NDB_TABLE=READ_BACKUP=1';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:375
create table mab_fr (a int primary key, b int, c int, d int) engine=ndb COMMENT='NDB_TABLE=FULLY_REPLICATED=1';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:378
insert into mab_rp values (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:379
insert into mab_rp select a+5, b+5, c+5, d+5 from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:380
insert into mab_rp select a+10, b+10, c+10, d+10 from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:381
insert into mab_rp select a+20, b+20, c+20, d+20 from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:383
insert into mab_rb select * from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:384
insert into mab_fr select * from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:387
update mab_rp set b=b+1;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:388
update mab_rb set b=b+1;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:389
update mab_fr set b=b+1;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:397
select sum(tot_commits) into @rp_commits_a from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rp' and (node_id=1 or node_id=3);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:398
select sum(tot_commits) = @rp_commits_a as rp_commit_counts_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rp' and (node_id=2 or node_id=4);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:400
select sum(tot_commits) into @rb_commits_a from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rb' and (node_id=1 or node_id=3);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:401
select sum(tot_commits) = @rb_commits_a as rb_commits_counts_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rb' and (node_id=2 or node_id=4);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:403
select sum(tot_commits) into @fr_commits_a from ndbinfo.operations_per_fragment where fq_name='test/def/mab_fr' and (node_id=1 or node_id=3);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:404
select sum(tot_commits) = @fr_commits_a as fr_commit_counts_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_fr' and (node_id=2 or node_id=4);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:417
select sum(tot_commits) = @rp_commits_a as rp_commits_a_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rp' and (node_id=1 or node_id=3);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:418
select sum(tot_commits) = @rb_commits_a as rb_commits_a_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rb' and (node_id=1 or node_id=3);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:419
select sum(tot_commits) = @fr_commits_a as fr_commits_a_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_fr' and (node_id=1 or node_id=3);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:426
select sum(tot_commits) = @rb_commits_a as rb_commit_counts_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_rb' and (node_id=2 or node_id=4);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:429
select sum(tot_commits) = @fr_commits_a as fr_commits_counts_same from ndbinfo.operations_per_fragment where fq_name='test/def/mab_fr' and (node_id=2 or node_id=4);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:433
ALTER TABLE mab_rp DROP COLUMN d;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:434
ALTER TABLE mab_rb DROP COLUMN d;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:435
ALTER TABLE mab_fr DROP COLUMN d;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:438
select count(1) from ndbinfo.cluster_transactions;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:439
select count(1) from ndbinfo.cluster_operations;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:441
drop table mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:442
drop table mab_rb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:443
drop table mab_fr;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:16
create table parent(a int primary key, b int, key(b)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:18
create table child(a int primary key, b int) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:21
insert into parent values (1,1), (2,2), (3,3), (4,4);
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:22
insert into parent select a+4, b+4 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:23
insert into parent select a+8, b+8 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:24
insert into parent select a+16, b+16 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:25
insert into parent select a+32, b+32 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:26
insert into parent select a+64, b+64 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:27
insert into parent select a+128, b+128 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:28
insert into parent select a+256, b+256 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:29
insert into parent select a+512, b+512 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:30
insert into parent select a+1024, b+1024 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:31
insert into parent select a+2048, b+2048 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:32
insert into parent select a+4096, b+4096 from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:34
insert into child select * from parent;
--#
-- source: suite/ndb/t/ndb_alter_table_dml.test:39
explain
  select count(*)
  from parent join child
  on (parent.b = child.a)
  where parent.b > 5;
--#
-- source: suite/ndb/t/ndb_alter_table_error.test:11
CREATE TABLE t1 (a INT UNSIGNED, 
                 b INT UNSIGNED not null, 
                 primary key(a)) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_error.test:26
update t1 set b = b + 1 where a = 1;
--#
-- source: suite/ndb/t/ndb_alter_table_error.test:41
create unique index b_unq on t1(b) using hash;
--#
-- source: suite/ndb/t/ndb_alter_table_error.test:43
update t1 set b = b - 1 where a = 1;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:34
CREATE TABLE t1 (a INT UNSIGNED KEY, b INT UNSIGNED) ROW_FORMAT=DYNAMIC ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:35
INSERT INTO t1 values (1,1);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:45
ALTER TABLE t1 ADD c CHAR(19);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:49
INSERT INTO t1 values (2,1,"a");
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:51
UPDATE t1 SET c='b' where a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:61
CREATE TABLE t1 (a INT UNSIGNED KEY, b VARCHAR(19)) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:62
INSERT INTO t1 values (1,"a");
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:70
INSERT INTO t1 values (2,"a",1);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:72
UPDATE t1 SET c = 2 where a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:91
INSERT INTO t1 values (2,1,1);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:100
CREATE INDEX ci on t1(c) algorithm=inplace;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:108
CREATE INDEX ci2 on t1(c) algorithm=copy;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:143
INSERT INTO t1 values (2,2,'2007-09-19 18:46:02');
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:145
UPDATE t1 SET c = '2007-10-22 16:35:06' where a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:155
CREATE TABLE t1 (a INT UNSIGNED KEY, b INT UNSIGNED) ROW_FORMAT=FIXED ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:168
UPDATE t1 SET c = 'b' where a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:185
ALTER TABLE t1 ADD c CHAR(19) DEFAULT 17;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:204
INSERT INTO t1 VALUES(3,1,1,'b');
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:206
UPDATE t1 SET d = 2 where a = 3;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:234
ALTER TABLE t1 ADD c CHAR(19) NOT NULL;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:259
UPDATE t1 SET c = 'b' WHERE a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:268
CREATE TABLE t1 (
  auto int(5) unsigned NOT NULL auto_increment,
  string char(10),
  vstring varchar(10),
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
  options enum('zero','one','two','three','four') not null,
  flags set('zero','one','two','three','four') not null,
  date_field date,
  year_field year,
  time_field time,
  date_time datetime,
  time_stamp timestamp,
  PRIMARY KEY (auto)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:314
create index i1 on t1(medium);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:316
drop index i1 on t1;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:326
CREATE TABLE t1 (
  pk int AUTO_INCREMENT PRIMARY KEY,
  col1 int NOT NULL,
  col2 int NOT NULL DEFAULT 0
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:347
CREATE TABLE t1 (
  pk int PRIMARY KEY,
  
  int_nullable_with_value int DEFAULT 20,
  int_nullable_without_value int,
  int_nonnullable_with_value int NOT NULL DEFAULT 20,
  int_nonnullable_without_value int NOT NULL DEFAULT 20,
  
  varchar_nullable_with_value varchar(32) DEFAULT "20",
  varchar_nullable_without_value varchar(32),
  varchar_nonnullable_with_value varchar(32) NOT NULL DEFAULT "20",
  varchar_nonnullable_without_value varchar(32) NOT NULL DEFAULT "20",
  
  bit_nullable_with_value bit(32) DEFAULT "20",
  bit_nullable_without_value bit(32),
  bit_nonnullable_with_value bit(32) NOT NULL DEFAULT "20",
  bit_nonnullable_without_value bit(32) NOT NULL DEFAULT "20"
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:514
CREATE TABLE t1 (a INT UNSIGNED NOT NULL) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:525
CREATE UNIQUE INDEX pk ON t1(a) algorithm=inplace;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:526
CREATE UNIQUE INDEX pk ON t1(a) algorithm=copy;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:534
CREATE TABLE t1 (a INT UNSIGNED) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:650
ALTER TABLE t1 ADD g BINARY(4);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:664
SELECT COUNT(*) FROM t1 WHERE c IS NULL;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:665
SELECT COUNT(*) FROM t1 WHERE d IS NULL;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:666
SELECT COUNT(*) FROM t1 WHERE e IS NULL;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:667
SELECT COUNT(*) FROM t1 WHERE f IS NULL;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:668
SELECT COUNT(*) FROM t1 WHERE g IS NULL;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:670
UPDATE t1 SET c = 3.402823466E+38, d = 1.2686868689898E+308, e = 666.66, f = '2007-10-23 23:23:23', g = '1111' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:671
SELECT * FROM t1 WHERE a = 1 or a = 10 or a = 20 or a = 30 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:800
CREATE TABLE t1(k INT NOT NULL PRIMARY KEY AUTO_INCREMENT) ROW_FORMAT=DYNAMIC ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:803
INSERT INTO t1 SELECT NULL FROM t1;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:845
insert into t1 (c1) values (1), (2), (3);
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:864
create table t1(a int(10) unsigned not null auto_increment,
                b varchar(20) default 'x',
                c varchar(20) default null,
                primary key (a) ) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:878
CREATE TABLE categorylinks (
  cl_from int(10) unsigned NOT NULL DEFAULT '0',
  cl_to varbinary(255) NOT NULL DEFAULT '',
  cl_sortkey varbinary(70) NOT NULL DEFAULT '',
  cl_timestamp timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE
CURRENT_TIMESTAMP,
  UNIQUE KEY cl_from (cl_from,cl_to),
  KEY cl_sortkey (cl_to,cl_sortkey,cl_from),
  KEY cl_timestamp (cl_to,cl_timestamp)
) ENGINE=ndb DEFAULT CHARSET=binary;
--#
-- source: suite/ndb/t/ndb_alter_table_online.test:904
DROP TABLE categorylinks;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:47
create table t1 (pk int key, a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:69
select @val:=a from t1 where pk=1;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:98
update t1 set b = 0 where pk = 1;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:109
select @val:=b from t1 where pk=1;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:138
update t1 set c = 0 where pk = 1;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:151
select @val1:=a,@val2:=b,@val3:=c from t1 where pk=1;
--#
-- source: suite/ndb/t/ndb_alter_table_online2.test:178
ALTER TABLE t1 algorithm=inplace, PARTITION BY HASH(pk);
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:11
CREATE TABLE t1 (a INT UNSIGNED KEY, b INT UNSIGNED) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:29
update t1 set b = 0 where a = 1;
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:30
update t1 set b = 1 where a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:31
delete from t1      where a = 3;
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:33
insert into t1 values (5,5),(6,6);
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:34
update t1 set b = 0 where a = 6;
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:38
ALTER TABLE t1 ADD c CHAR(19), ADD d VARCHAR(255), ADD e char(255);
--#
-- source: suite/ndb/t/ndb_alter_table_online_multi.test:44
update t1 set b = 0 where a = 2;
--#
-- source: suite/ndb/t/ndb_alter_table_temp_files_cleanup.test:19
CREATE TABLE t1(
  a INT PRIMARY KEY,
  b INT UNIQUE KEY
)ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_temp_files_cleanup.test:25
CREATE TABLE t2(
  a INT,
  b INT,
  c INT UNIQUE KEY,
  CONSTRAINT fk1 FOREIGN KEY (a) REFERENCES t1(a),
  CONSTRAINT fk2 FOREIGN KEY (b) REFERENCES t1(b)
)ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_temp_files_cleanup.test:33
INSERT INTO t1 VALUES (1,10), (2,20), (3,30), (4,40);
--#
-- source: suite/ndb/t/ndb_alter_table_temp_files_cleanup.test:34
INSERT INTO t2 VALUES (1,10,100), (2,20,200);
--#
-- source: suite/ndb/t/ndb_alter_table_temp_files_cleanup.test:52
SELECT count(*) FROM ndbinfo.dict_obj_info WHERE REGEXP_LIKE(fq_name, '#sql');
--#
-- source: suite/ndb/t/ndb_alter_table_temp_files_cleanup.test:56
SELECT a, b, c FROM t2 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_api_buffer.test:13
CREATE TABLE t1 (
  a varchar(23) DEFAULT NULL,
  b date DEFAULT NULL,
  c varchar(45) DEFAULT NULL,
  d varchar(1) DEFAULT NULL,
  e varchar(4) DEFAULT NULL,
  f varchar(2) DEFAULT NULL,
  g varchar(6) DEFAULT NULL,
  h varchar(1) DEFAULT NULL,
  i varchar(5) DEFAULT NULL,
  j varchar(5) DEFAULT NULL,
  k varchar(5) DEFAULT NULL,
  l datetime DEFAULT NULL,
  m decimal(14,2) DEFAULT NULL,
  n varchar(3) DEFAULT NULL,
  o varchar(2) DEFAULT NULL,
  p varchar(2) DEFAULT NULL,
  q varchar(45) DEFAULT NULL,
  r double DEFAULT NULL,
  s varchar(3) DEFAULT NULL,
  t varchar(2) DEFAULT NULL,
  u varchar(1) DEFAULT NULL,
  v varchar(1) DEFAULT NULL,
  w varchar(1) DEFAULT NULL,
  x varchar(45) DEFAULT NULL,
  y varchar(1) DEFAULT 'n',
  z varchar(1) DEFAULT 'n',
  aa text DEFAULT NULL
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_api_buffer.test:43
INSERT INTO t1 VALUES ('1576682624',NULL,'1605487520','1','1552','16','158982','1','15387','15886','16188','2018-09-26 18:51:39',999999999999.99,'162','15','16','1634444551',999999999999.99,'163','15','1','1','1','1634408207','1','1','1609381753');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:44
INSERT INTO t1 VALUES ('1588012034',NULL,'1631681072','1','1592','15','161613','1','15712','15925','15876','2020-06-04 09:59:53',999999999999.99,'159','16','16','1613000167',999999999999.99,'157','15','1','1','1','1578495351','1','1','1632299098');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:45
INSERT INTO t1 VALUES ('1545050436',NULL,'1555775455','1','1636','15','157774','1','15629','15637','15761','2019-05-17 06:40:54',999999999999.99,'155','16','16','1624240510',999999999999.99,'159','16','1','1','1','1634504635','1','1','1620621098');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:46
INSERT INTO t1 VALUES ('1623391295',NULL,'1605809461','1','1551','15','160075','1','15712','16122','16077','2019-07-12 16:56:23',999999999999.99,'158','16','15','1549448828',999999999999.99,'162','16','1','1','1','1547226527','1','1','1570671920');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:47
INSERT INTO t1 VALUES ('1572358159',NULL,'1624820345','1','1591','15','160227','1','15629','16287','16211','2021-01-14 05:37:15',999999999999.99,'160','15','16','1566580028',999999999999.99,'154','15','1','1','1','1561251913','1','1','1607139174');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:48
INSERT INTO t1 VALUES ('1626748560',NULL,'1591348995','1','1545','16','157676','1','15512','16023','16240','2019-02-12 17:00:49',999999999999.99,'159','16','15','1546032718',999999999999.99,'157','16','1','1','1','1595606221','1','1','1580319284');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:49
INSERT INTO t1 VALUES ('1541916013',NULL,'1551562744','1','1583','15','158162','1','15771','16250','16359','2019-10-01 02:29:25',999999999999.99,'162','15','15','1633290825',999999999999.99,'157','15','1','1','1','1544366994','1','1','1602585185');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:50
INSERT INTO t1 VALUES ('1608664255',NULL,'1629728295','1','1579','16','159590','1','16033','16060','15553','2019-05-04 05:24:28',999999999999.99,'155','16','15','1630993560',999999999999.99,'153','15','1','1','1','1597099327','1','1','1562961424');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:51
INSERT INTO t1 VALUES ('1627753795',NULL,'1568465944','1','1626','15','161294','1','16271','16056','16214','2019-09-11 08:32:47',999999999999.99,'162','16','15','1545705098',999999999999.99,'155','15','1','1','1','1616701391','1','1','1616121442');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:52
INSERT INTO t1 VALUES ('1591858288',NULL,'1600675688','1','1553','15','157144','1','15583','16068','15374','2020-08-11 21:28:03',999999999999.99,'157','16','16','1543201335',999999999999.99,'159','15','1','1','1','1589080452','1','1','1551860650');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:53
INSERT INTO t1 VALUES ('1552164153',NULL,'1587168936','1','1560','16','157789','1','15527','15888','15921','2020-02-10 19:13:04',999999999999.99,'159','15','15','1636976369',999999999999.99,'158','15','1','1','1','1605677653','1','1','1604766328');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:54
INSERT INTO t1 VALUES ('1591853616',NULL,'1556868887','1','1567','15','155055','1','15524','15529','15689','2020-07-25 14:21:13',999999999999.99,'163','16','16','1546080344',999999999999.99,'154','15','1','1','1','1560717904','1','1','1545381424');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:55
INSERT INTO t1 VALUES ('1572490568',NULL,'1579492363','1','1616','15','158941','1','15675','15931','15835','2020-04-01 05:17:20',999999999999.99,'156','15','16','1571718239',999999999999.99,'161','15','1','1','1','1611355319','1','1','1619853886');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:56
INSERT INTO t1 VALUES ('1549477484',NULL,'1576023563','1','1583','15','155636','1','15881','15783','15475','2020-10-25 13:06:17',999999999999.99,'157','15','16','1615556384',999999999999.99,'162','16','1','1','1','1573332458','1','1','1604352720');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:57
INSERT INTO t1 VALUES ('1595085244',NULL,'1609431821','1','1573','16','160661','1','15969','16322','16101','2021-06-11 01:52:17',999999999999.99,'161','15','15','1552042114',999999999999.99,'163','15','1','1','1','1617207540','1','1','1619360186');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:58
INSERT INTO t1 VALUES ('1604261310',NULL,'1583169318','1','1575','15','163669','1','16106','15571','15855','2020-01-21 23:21:25',999999999999.99,'163','16','15','1588320762',999999999999.99,'160','16','1','1','1','1597178009','1','1','1571268082');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:59
INSERT INTO t1 VALUES ('1597960364',NULL,'1583334202','1','1550','15','162010','1','15692','16233','16332','2021-06-07 14:43:45',999999999999.99,'161','15','15','1550352495',999999999999.99,'159','15','1','1','1','1604285562','1','1','1555230368');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:60
INSERT INTO t1 VALUES ('1558773294',NULL,'1614709883','1','1618','16','160929','1','15601','16099','16240','2019-07-15 05:00:30',999999999999.99,'154','16','15','1537264477',999999999999.99,'157','15','1','1','1','1626591137','1','1','1633834789');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:61
INSERT INTO t1 VALUES ('1572661330',NULL,'1586569823','1','1615','15','161263','1','15960','15599','15511','2019-04-30 11:10:24',999999999999.99,'158','15','15','1611959856',999999999999.99,'159','15','1','1','1','1539710903','1','1','1620553626');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:62
INSERT INTO t1 VALUES ('1546435566',NULL,'1573679027','1','1543','15','158902','1','16319','16127','16197','2018-10-18 04:25:08',999999999999.99,'156','16','16','1603877285',999999999999.99,'161','16','1','1','1','1598859595','1','1','1603584514');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:63
INSERT INTO t1 VALUES ('1540713372',NULL,'1588309694','1','1546','15','155283','1','15918','15556','15869','2021-08-29 06:16:01',999999999999.99,'159','15','15','1561483774',999999999999.99,'162','15','1','1','1','1596180641','1','1','1596408561');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:64
INSERT INTO t1 VALUES ('1573877545',NULL,'1587934623','1','1541','15','162172','1','15387','16021','15432','2019-01-03 12:15:24',999999999999.99,'155','15','15','1571522789',999999999999.99,'153','15','1','1','1','1620494484','1','1','1634413006');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:65
INSERT INTO t1 VALUES ('1597153106',NULL,'1630690660','1','1611','16','159254','1','16167','16170','15858','2020-07-16 09:26:36',999999999999.99,'155','16','16','1613613803',999999999999.99,'157','15','1','1','1','1577390762','1','1','1555115269');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:66
INSERT INTO t1 VALUES ('1628340742',NULL,'1614893277','1','1595','16','156242','1','15842','16147','15708','2020-05-11 04:28:23',999999999999.99,'160','15','16','1621142854',999999999999.99,'161','15','1','1','1','1615281274','1','1','1607840229');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:67
INSERT INTO t1 VALUES ('1556140176',NULL,'1630081457','1','1611','15','158566','1','15951','16172','15928','2019-04-01 14:06:58',999999999999.99,'158','15','15','1619392668',999999999999.99,'161','15','1','1','1','1606374836','1','1','1613351423');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:68
INSERT INTO t1 VALUES ('1590237501',NULL,'1546813874','1','1543','15','157180','1','15404','16291','15528','2020-02-13 19:10:17',999999999999.99,'160','15','15','1621077446',999999999999.99,'160','15','1','1','1','1602884630','1','1','1617235512');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:69
INSERT INTO t1 VALUES ('1607766930',NULL,'1590988272','1','1542','15','154103','1','16245','16238','16198','2019-08-01 07:46:05',999999999999.99,'163','15','15','1599527504',999999999999.99,'161','16','1','1','1','1606293708','1','1','1601264461');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:70
INSERT INTO t1 VALUES ('1598165454',NULL,'1627779458','1','1580','15','155911','1','16289','16006','16028','2020-11-16 14:14:21',999999999999.99,'156','15','16','1627994462',999999999999.99,'153','16','1','1','1','1597165928','1','1','1557398062');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:71
INSERT INTO t1 VALUES ('1635496169',NULL,'1592716572','1','1569','15','153752','1','16073','16248','15589','2020-08-15 03:35:46',999999999999.99,'157','16','16','1546570219',999999999999.99,'156','15','1','1','1','1565016108','1','1','1549190519');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:72
INSERT INTO t1 VALUES ('1567919142',NULL,'1599996110','1','1576','15','155621','1','15528','15382','16052','2021-05-30 14:23:28',999999999999.99,'160','15','15','1546922458',999999999999.99,'163','15','1','1','1','1543188940','1','1','1556527832');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:73
INSERT INTO t1 VALUES ('1633302311',NULL,'1622840287','1','1545','15','155307','1','15889','15620','16360','2021-04-25 06:00:28',999999999999.99,'159','15','16','1611035057',999999999999.99,'155','16','1','1','1','1612914215','1','1','1584028179');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:74
INSERT INTO t1 VALUES ('1623732159',NULL,'1581493955','1','1621','16','161581','1','16248','16030','16064','2019-07-04 07:01:37',999999999999.99,'163','15','15','1596719195',999999999999.99,'155','15','1','1','1','1617233025','1','1','1580509356');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:77
INSERT INTO t1 VALUES ('1623732159','2019-08-12 00:00:00','1581493955','1','1621','16','161581','1',NULL,'16030','16064','2019-07-04 07:01:37',999999999999.99,'163','15','cr','1596719195',999999999999.99,'155','15','1','1','1','1617233025','1','1','158050935600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000');
--#
-- source: suite/ndb/t/ndb_api_buffer.test:87
select i,r,s,b,p from t1 order by a,p;
--#
-- source: suite/ndb/t/ndb_api_buffer.test:89
select  trxitems0_.i  as  col_0_0_,  sum(trxitems0_.r)  as  col_1_0_,  trxitems0_.s  as  col_2_0_  
 from  t1  trxitems0_  
 where  (trxitems0_.b  between  '2019-08-12  00:00:00'  and  '2019-08-12  00:00:00'  
 or  '2019-08-12  00:00:00'  is  null  
 or  '2019-08-12  00:00:00'  is  null
 )  and  trim(upper(trxitems0_.p))='cr'  
 and  (trim(upper(trxitems0_.i))=null  or  null  is  null)  
 group  by  trxitems0_.i  ,  trxitems0_.s  
 limit  1000;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:20
create table t1 (a int not null auto_increment primary key) engine ndb;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:28
update t1 set a = 5 where a = 1;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:46
update t1 set a = 4 where a = 2;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:52
delete from t1 where a = 10;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:57
replace t1 values (NULL);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:59
replace t1 values (15);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:61
replace into t1 values (NULL);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:69
insert ignore into t1 values (NULL);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:71
insert ignore into t1 values (15), (NULL);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:76
insert into t1 values (15)
on duplicate key update a = 20;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:82
insert into t1 values (NULL) on duplicate key update a = 30;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:84
insert into t1 values (30) on duplicate key update a = 40;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:88
insert ignore into t1 values(600),(NULL),(NULL),(610),(NULL);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:93
create table t1 (a int not null primary key, 
                 b int not null unique auto_increment) engine ndb;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:97
update t1 set b = 3 where a = 3;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:98
insert into t1 values (4, NULL);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:105
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:111
CREATE TABLE t2 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=MYISAM;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:118
INSERT INTO t1 (b,c) VALUES (1,0),(2,1),(3,2);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:119
INSERT INTO t2 (b,c) VALUES (1,0),(2,1),(3,2);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:120
SELECT * FROM t1 ORDER BY pk;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:121
SELECT COUNT(t1.pk) FROM t1, t2 WHERE t1.pk = t2.pk AND t1.b = t2.b AND t1.c = t1.c;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:126
INSERT INTO t1 (pk,b,c) VALUES (27,4,3),(NULL,5,4),(99,6,5),(NULL,7,6);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:128
INSERT INTO t2 (pk,b,c) VALUES (27,4,3),(NULL,5,4),(99,6,5),(NULL,7,6);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:140
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=NDBCLUSTER AUTO_INCREMENT = 7;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:146
CREATE TABLE t2 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=MYISAM AUTO_INCREMENT = 7;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:160
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=NDBCLUSTER AUTO_INCREMENT = 3;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:166
CREATE TABLE t2 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=MYISAM AUTO_INCREMENT = 3;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:200
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=NDBCLUSTER AUTO_INCREMENT = 5;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:206
CREATE TABLE t2 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=MYISAM AUTO_INCREMENT = 5;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:220
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=NDBCLUSTER AUTO_INCREMENT = 100;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:226
CREATE TABLE t2 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL UNIQUE
) ENGINE=MYISAM AUTO_INCREMENT = 100;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:267
insert into t1 values (20);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:278
insert into t1 values (35);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:285
insert into t1 values (100);
--#
-- source: suite/ndb/t/ndb_auto_increment.test:309
CREATE TABLE `t1` (
 `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
 `k` int(10) unsigned NOT NULL DEFAULT '0',
 `c` char(120) NOT NULL DEFAULT '',
 `pad` char(60) NOT NULL DEFAULT '',
 PRIMARY KEY (`id`),
 KEY `k` (`k`)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:318
CREATE TABLE `t2` (
  `evend_id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `timestamp` int(11) NOT NULL,
  `server_id` int(11) NOT NULL,
   PRIMARY KEY (`evend_id`)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:326
insert into t1 values (null,1,'',''),(null,2,'','');
--#
-- source: suite/ndb/t/ndb_auto_increment.test:330
CREATE TRIGGER tr1
  AFTER UPDATE ON t1
  FOR EACH ROW
  BEGIN
    insert into t2(timestamp, server_id) values(UNIX_TIMESTAMP(),@@global.server_id);
  end;
|

DELIMITER ;|

connection server2;

DELIMITER;
--#
-- source: suite/ndb/t/ndb_auto_increment.test:344
CREATE TRIGGER tr1
  AFTER UPDATE ON t1
  FOR EACH ROW
  BEGIN
    insert into t2(timestamp, server_id) values(UNIX_TIMESTAMP(),@@global.server_id);
  end;
|

DELIMITER ;|

connection server1;
update t1 set c='foobar' where id=1;
connection server2;
update t1 set c='foobar' where id=1;
connection server1;
update t1 set c='foobar' where id=1;
connection server2;
update t1 set c='foobar' where id=1;
connection server1;
update t1 set c='foobar' where id=1;
connection server2;
update t1 set c='foobar' where id=1;
connection server1;
update t1 set c='foobar' where id=1;
connection server2;
update t1 set c='foobar' where id=1;
connection server1;
select evend_id,server_id from t2 order by evend_id;

drop trigger tr1;
drop table t1, t2;

connection server2;
--disable_warnings
drop trigger if exists tr1;
--enable_warnings

connection server1;





create table t1 (a int primary key auto_increment, b int) engine=ndb;

insert into t1 values (null,1),(null,2),(null,3);

--disable_warnings
show create table t1;
--enable_warnings

drop table t1;




create table t1 (a int primary key auto_increment, b int) auto_increment=5
engine=ndb;

alter table t1 auto_increment=32000000;

--disable_warnings
show create table t1;
--enable_warnings

drop table t1;







CREATE TABLE t1 (
  id bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  data binary(16) NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uk_t1_data (data)
) ENGINE = NDB;

INSERT IGNORE INTO t1 (data) VALUES (6),(6),(6),(6),(6),(6),(6);

SELECT id FROM t1;

DELETE from t1;

INSERT IGNORE INTO t1 (data) VALUES (6),(6),(6),(6),(6),(6),(6);

SELECT id from t1;

DROP TABLE t1;





create table t1 (a serial) engine ndb;

set @@insert_id=1;
insert into t1 values(null);

connection server2;

insert into t1 values(null);
insert into t1 values(null);
insert into t1 values(null);
set @@insert_id=17;
insert into t1 values(null);
insert into t1 values(null);
insert into t1 values(null);
select * from t1 order by a;

set @@insert_id=1;
--error ER_DUP_ENTRY
insert into t1 values(null);

set ndb_autoincrement_prefetch_sz = @old_ndb_autoincrement_prefetch_sz;
connection server1;
set ndb_autoincrement_prefetch_sz = @old_ndb_autoincrement_prefetch_sz;
drop table t1;




create table t1 (a tinyint not null auto_increment primary key) engine ndb;
drop table t1;
--#
-- source: suite/ndb/t/ndb_autoinc.test:3
CREATE TABLE t1 (
  id INT AUTO_INCREMENT,
  PRIMARY KEY(id)
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_autoinc.test:10
CREATE TABLE t2 (
  id INT AUTO_INCREMENT,
  KEY(id)
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_autoinc.test:18
CREATE TABLE t3 (
  id INT AUTO_INCREMENT,
  KEY(id)
) ENGINE=MYISAM;
--#
-- source: suite/ndb/t/ndb_autoinc.test:44
create table t1 (a int unsigned not null primary key auto_increment)
engine ndb;
--#
-- source: suite/ndb/t/ndb_autoinc.test:61
create table t1 (a int unsigned not null primary key auto_increment);
--#
-- source: suite/ndb/t/ndb_autoinc.test:65
insert into t1 values(18);
--#
-- source: suite/ndb/t/ndb_autoinc.test:73
insert into t1 values(22);
--#
-- source: suite/ndb/t/ndb_autoinc.test:77
insert into t1 values(28);
--#
-- source: suite/ndb/t/ndb_backup_alter.test:5
CREATE TABLE t1(k int not null primary key auto_increment) engine=ndb;
--#
-- source: suite/ndb/t/ndb_backup_alter.test:37
create table t1(
  id int unsigned primary key,
  val varchar(100) unique,
  val2 varchar(100) unique,
  val3 varchar(100) unique,
  val4 varchar(100) unique,
  val5 varchar(100) unique,
  updates int unsigned
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_backup_log.test:16
create table t1 (
  a int,
  av varbinary(3064) not null,
  b int,
  bv varbinary(26920) not null,
  primary key(a,av)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_backup_log.test:42
insert into t1 values
  (101, repeat('B', 3064), 101, repeat('M', 26920)),
  (102, repeat('C', 3064), 102, repeat('N', 26920)),
  (103, repeat('D', 3064), 103, repeat('O', 26920)),
  (104, repeat('E', 3064), 104, repeat('P', 26920)),
  (105, repeat('F', 3064), 105, repeat('Q', 26920));
--#
-- source: suite/ndb/t/ndb_backup_log.test:50
update t1 set b=b+1, bv=repeat('R', 10920) where a >= 50 and a < 60;
--#
-- source: suite/ndb/t/ndb_backup_log.test:53
delete from t1 order by a limit 5;
--#
-- source: suite/ndb/t/ndb_backup_log.test:56
update t1 set b=b*2, bv=repeat('S', 10920) where a>100 and av <> repeat('_', 3064);
--#
-- source: suite/ndb/t/ndb_backup_log.test:59
delete from t1 where a > 100;
--#
-- source: suite/ndb/t/ndb_backup_log.test:76
create table txt (a varbinary(36000));
--#
-- source: suite/ndb/t/ndb_backup_log.test:84
create table logentries as 
  select * from txt where 
    (a like 'INSERT %') or
    (a like 'UPDATE %') or
    (a like 'DELETE %');
--#
-- source: suite/ndb/t/ndb_backup_log.test:91
select count(1) from logentries;
--#
-- source: suite/ndb/t/ndb_backup_log.test:95
select * from logentries order by a;
--#
-- source: suite/ndb/t/ndb_backup_log.test:98
select a, count(1) from logentries group by a having (count(1) > 1);
--#
-- source: suite/ndb/t/ndb_backup_log.test:100
drop table logentries;
--#
-- source: suite/ndb/t/ndb_backup_log.test:101
drop table txt;
--#
-- source: suite/ndb/t/ndb_backup_print.test:8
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
 ) engine ndb;
--#
-- source: suite/ndb/t/ndb_backup_print.test:21
insert into t1 values
 (1
  ,0x1, 0x17, 0x789a, 0x789abcde, 0xfedc0001
  ,127, 255
  ,32767, 65535
  ,2147483647, 4294967295
  ,9223372036854775807, 18446744073709551615
  ,'1','12345678901234567890123456789012','123456789'
  ,'1','12345678901234567890123456789012','123456789'
  ,0x12,0x123456789abcdef0, 0x012345
  ,0x12,0x123456789abcdef0, 0x00123450
 );
--#
-- source: suite/ndb/t/ndb_backup_print.test:34
insert into t1 values
 (2
  ,0, 0, 0, 0, 0
  ,-128, 0
  ,-32768, 0
  ,-2147483648, 0
  ,-9223372036854775808, 0
  ,'','',''
  ,'','',''
  ,0x0,0x0,0x0
  ,0x0,0x0,0x0
 );
--#
-- source: suite/ndb/t/ndb_backup_print.test:47
insert into t1 values
 (3
  ,NULL,NULL,NULL,NULL,NULL
  ,NULL,NULL
  ,NULL,NULL
  ,NULL,NULL
  ,NULL,NULL
  ,NULL,NULL,NULL
  ,NULL,NULL,NULL
  ,NULL,NULL,NULL
  ,NULL,NULL,NULL
 );
--#
-- source: suite/ndb/t/ndb_backup_rate.test:9
create table t1 (a varchar(1024)) engine=ndb max_rows=100000000;
--#
-- source: suite/ndb/t/ndb_backup_rate.test:10
insert into t1 values (repeat('I', 1024));
--#
-- source: suite/ndb/t/ndb_backup_rate.test:35
create temporary table t1_8192(a varchar(1024));
--#
-- source: suite/ndb/t/ndb_backup_rate.test:36
insert into t1_8192 select * from t1 limit 8192;
--#
-- source: suite/ndb/t/ndb_backup_rate.test:40
insert into t1 select * from t1_8192;
--#
-- source: suite/ndb/t/ndb_backup_rate.test:68
delete from t1 limit 8192;
--#
-- source: suite/ndb/t/ndb_backup_rate.test:102
drop table t1_8192;
--#
-- source: suite/ndb/t/ndb_basic.test:10
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL,
  attr2 INT,
  attr3 VARCHAR(10)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:18
INSERT INTO t1 VALUES (9410,9412, NULL, '9412'), (9411,9413, 17, '9413');
--#
-- source: suite/ndb/t/ndb_basic.test:20
SELECT pk1 FROM t1 ORDER BY pk1;
--#
-- source: suite/ndb/t/ndb_basic.test:21
SELECT * FROM t1 ORDER BY pk1;
--#
-- source: suite/ndb/t/ndb_basic.test:22
SELECT t1.* FROM t1 ORDER BY pk1;
--#
-- source: suite/ndb/t/ndb_basic.test:25
UPDATE t1 SET attr1=1 WHERE pk1=9410;
--#
-- source: suite/ndb/t/ndb_basic.test:29
UPDATE t1 SET pk1=2 WHERE attr1=1;
--#
-- source: suite/ndb/t/ndb_basic.test:31
UPDATE t1 SET pk1=pk1 + 1;
--#
-- source: suite/ndb/t/ndb_basic.test:33
UPDATE t1 SET pk1=4 WHERE pk1 = 3;
--#
-- source: suite/ndb/t/ndb_basic.test:41
INSERT INTO t1 VALUES (9410,9412, NULL, '9412'), (9408, 8765, NULL, '8765'),
(7,8, NULL, NULL), (8,9, NULL, NULL), (9,10, NULL, NULL), (10,11, NULL, NULL), (11,12, NULL, NULL), (12,13, NULL, NULL), (13,14, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_basic.test:43
UPDATE t1 SET attr1 = 9999;
--#
-- source: suite/ndb/t/ndb_basic.test:46
UPDATE t1 SET attr1 = 9998 WHERE pk1 < 1000;
--#
-- source: suite/ndb/t/ndb_basic.test:49
UPDATE t1 SET attr1 = 9997 WHERE attr1 = 9999;
--#
-- source: suite/ndb/t/ndb_basic.test:53
DELETE FROM t1 WHERE pk1 = 9410;
--#
-- source: suite/ndb/t/ndb_basic.test:62
INSERT INTO t1 values (1, 4, NULL, NULL), (2, 4, NULL, NULL), (3, 5, NULL, NULL), (4, 4, NULL, NULL), (5, 5, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_basic.test:63
DELETE FROM t1 WHERE attr1=4;
--#
-- source: suite/ndb/t/ndb_basic.test:64
SELECT * FROM t1 order by pk1;
--#
-- source: suite/ndb/t/ndb_basic.test:68
INSERT INTO t1 VALUES (9410,9412, NULL, NULL), (9411, 9413, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_basic.test:77
CREATE TABLE t1 (id INT, id2 int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:78
INSERT INTO t1 values(3456, 7890);
--#
-- source: suite/ndb/t/ndb_basic.test:80
UPDATE t1 SET id=2 WHERE id2=12;
--#
-- source: suite/ndb/t/ndb_basic.test:82
UPDATE t1 SET id=1234 WHERE id2=7890;
--#
-- source: suite/ndb/t/ndb_basic.test:86
INSERT INTO t1 values(3456, 7890), (3456, 7890), (3456, 7890), (3454, 7890);
--#
-- source: suite/ndb/t/ndb_basic.test:88
DELETE FROM t1 WHERE id = 3456;
--#
-- source: suite/ndb/t/ndb_basic.test:94
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_basic.test:99
INSERT INTO t1 values(1, 9999);
--#
-- source: suite/ndb/t/ndb_basic.test:104
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL
) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_basic.test:118
CREATE TABLE t2 (
  a bigint unsigned NOT NULL PRIMARY KEY,
  b int unsigned not null,
  c int unsigned
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:124
CREATE TABLE t3 (
  a bigint unsigned NOT NULL,
  b bigint unsigned not null,
  c bigint unsigned,
  PRIMARY KEY(a)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:131
CREATE TABLE t4 (
  a bigint unsigned NOT NULL,
  b bigint unsigned not null,
  c bigint unsigned NOT NULL,
  d int unsigned,
  PRIMARY KEY(a, b, c)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:171
select * from t2 where a = 7 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:172
select * from t2 where a = 7 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:173
select * from t2 where a = 7 order by 2;
--#
-- source: suite/ndb/t/ndb_basic.test:174
select * from t2 where a = 7 order by c;
--#
-- source: suite/ndb/t/ndb_basic.test:176
select * from t2 where a = 7 and b = 16 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:177
select * from t2 where a = 7 and b = 16 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:178
select * from t2 where a = 7 and b = 17 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:179
select * from t2 where a = 7 and b != 16 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:181
select * from t2 where a = 7 and b = 16 and c = 5 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:182
select * from t2 where a = 7 and b = 16 and c = 5 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:183
select * from t2 where a = 7 and b = 16 and c = 6 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:184
select * from t2 where a = 7 and b != 16 and c = 5 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:186
select * from t3 where a = 7 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:187
select * from t3 where a = 7 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:188
select * from t3 where a = 7 order by 2;
--#
-- source: suite/ndb/t/ndb_basic.test:189
select * from t3 where a = 7 order by c;
--#
-- source: suite/ndb/t/ndb_basic.test:191
select * from t3 where a = 7 and b = 16 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:192
select * from t3 where a = 7 and b = 16 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:193
select * from t3 where a = 7 and b = 17 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:194
select * from t3 where a = 7 and b != 16 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:196
select * from t4 where a = 7 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:197
select * from t4 where a = 7 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:198
select * from t4 where a = 7 order by 2;
--#
-- source: suite/ndb/t/ndb_basic.test:199
select * from t4 where a = 7 order by c;
--#
-- source: suite/ndb/t/ndb_basic.test:201
select * from t4 where a = 7 and b = 16 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:202
select * from t4 where a = 7 and b = 16 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:203
select * from t4 where a = 7 and b = 17 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:204
select * from t4 where a = 7 and b != 16 order by b;
--#
-- source: suite/ndb/t/ndb_basic.test:221
delete from t2 where a > 5;
--#
-- source: suite/ndb/t/ndb_basic.test:222
select x1.a, x1.b from t2 x1, t2 x2 where x1.b = x2.b order by x1.a;
--#
-- source: suite/ndb/t/ndb_basic.test:223
select a, b FROM t2 outer_table where
a = (select a from t2 where b = outer_table.b ) order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:229
delete from t4;
--#
-- source: suite/ndb/t/ndb_basic.test:239
CREATE TABLE t5 (
  a bigint unsigned NOT NULL,
  b bigint unsigned not null,
  c bigint unsigned NOT NULL,
  d int unsigned,
  PRIMARY KEY(a, b, c)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:247
insert into t5 values(10, 19, 5, 26010);
--#
-- source: suite/ndb/t/ndb_basic.test:249
delete from t5 where a=10 and b=19 and c=5;
--#
-- source: suite/ndb/t/ndb_basic.test:255
update t5 set d=21997 where a=10 and b=19 and c=5;
--#
-- source: suite/ndb/t/ndb_basic.test:259
delete from t5;
--#
-- source: suite/ndb/t/ndb_basic.test:267
CREATE TABLE t6 (
  adress char(255),
  a int NOT NULL PRIMARY KEY,
  b int
) engine = NDB;
--#
-- source: suite/ndb/t/ndb_basic.test:273
insert into t6 values
 ("Nice road 3456", 1, 23),
 ("Street Road 78", 3, 92),
 ("Road street 89C", 5, 71),
 (NULL, 7, NULL);
--#
-- source: suite/ndb/t/ndb_basic.test:278
select * from t6 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:279
select a, b from t6 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:281
update t6 set adress="End of road 09" where a=3;
--#
-- source: suite/ndb/t/ndb_basic.test:282
update t6 set b=181, adress="Street 76" where a=7;
--#
-- source: suite/ndb/t/ndb_basic.test:284
select * from t6 where a=1;
--#
-- source: suite/ndb/t/ndb_basic.test:285
delete from t6 where a=1;
--#
-- source: suite/ndb/t/ndb_basic.test:287
delete from t6 where b=71;
--#
-- source: suite/ndb/t/ndb_basic.test:297
CREATE TABLE t7 (
  adress char(255),
  a int NOT NULL,
  b int,
  c int NOT NULL,
  PRIMARY KEY(a, c)	
) engine = NDB;
--#
-- source: suite/ndb/t/ndb_basic.test:305
insert into t7 values
 ("Highway 3456", 1, 23, 2),
 ("Street Road 78", 3, 92, 3),
 ("Main street 89C", 5, 71, 4),
 (NULL, 8, NULL, 12);
--#
-- source: suite/ndb/t/ndb_basic.test:310
select * from t7 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:311
select a, b from t7 order by a;
--#
-- source: suite/ndb/t/ndb_basic.test:313
update t7 set adress="End of road 09" where a=3;
--#
-- source: suite/ndb/t/ndb_basic.test:315
update t7 set adress="No adress" where adress is NULL;
--#
-- source: suite/ndb/t/ndb_basic.test:317
select * from t7 where a=1 and c=2;
--#
-- source: suite/ndb/t/ndb_basic.test:318
delete from t7 where a=1;
--#
-- source: suite/ndb/t/ndb_basic.test:319
delete from t7 where a=3 and c=3;
--#
-- source: suite/ndb/t/ndb_basic.test:320
delete from t7 where a=5 and c=4;
--#
-- source: suite/ndb/t/ndb_basic.test:322
delete from t7 where b=23;
--#
-- source: suite/ndb/t/ndb_basic.test:349
insert into t2 select pk1,attr1,attr2 from test.t1;
--#
-- source: suite/ndb/t/ndb_basic.test:351
select b from test.t1, t2 where c = test.t1.attr2;
--#
-- source: suite/ndb/t/ndb_basic.test:352
select b,test.t1.attr1 from test.t1, t2 where test.t1.pk1 < a;
--#
-- source: suite/ndb/t/ndb_basic.test:354
drop table test.t1, t2;
--#
-- source: suite/ndb/t/ndb_basic.test:367
create table t1(id int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:377
create table t1 (a int primary key, b char(0));
--#
-- source: suite/ndb/t/ndb_basic.test:378
insert into t1 values (1,"");
--#
-- source: suite/ndb/t/ndb_basic.test:379
insert into t1 values (2,NULL);
--#
-- source: suite/ndb/t/ndb_basic.test:382
select * from t1 where b IS NULL;
--#
-- source: suite/ndb/t/ndb_basic.test:383
select * from t1 where b IS NOT NULL;
--#
-- source: suite/ndb/t/ndb_basic.test:415
insert into t1 (c1,c512) values (1,@v10000), (2,@v10000), (3,@v10000);
--#
-- source: suite/ndb/t/ndb_basic.test:416
select c1, length(c512) from t1 order by 1;
--#
-- source: suite/ndb/t/ndb_basic.test:448
create table t1 (
  a int primary key,
  b varchar(13000)
) engine = ndb charset=latin1;
--#
-- source: suite/ndb/t/ndb_basic.test:452
insert into t1 values (1,@v13000), (2,@v13000);
--#
-- source: suite/ndb/t/ndb_basic.test:453
select length(b) from t1 order by 1;
--#
-- source: suite/ndb/t/ndb_basic.test:477
create table `t1` (`a` int, b int, primary key (a,b)) engine=ndb partition by key(`a`,`b`,`a`);
--#
-- source: suite/ndb/t/ndb_basic.test:483
create table t1 (
a1234567890123456789012345678901234567890 int primary key,
a12345678901234567890123456789a1234567890 int,
index(a12345678901234567890123456789a1234567890)
) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_basic.test:490
insert into t1 values (1,1),(2,1),(3,1),(4,1),(5,2),(6,1),(7,1);
--#
-- source: suite/ndb/t/ndb_basic.test:492
explain select * from t1 where a12345678901234567890123456789a1234567890=2;
--#
-- source: suite/ndb/t/ndb_basic.test:493
select * from t1 where a12345678901234567890123456789a1234567890=2;
--#
-- source: suite/ndb/t/ndb_basic.test:502
create table t1
  (a bigint, b bigint, c bigint, d bigint, 
   primary key (a,b,c,d)) 
  engine=ndb
  max_rows=800000000;
--#
-- source: suite/ndb/t/ndb_basic.test:507
insert into t1 values
  (1,2,3,4),(2,3,4,5),(3,4,5,6),
  (3,2,3,4),(1,3,4,5),(2,4,5,6),
  (1,2,3,5),(2,3,4,8),(3,4,5,9),
  (3,2,3,5),(1,3,4,8),(2,4,5,9),
  (1,2,3,6),(2,3,4,6),(3,4,5,7),
  (3,2,3,6),(1,3,4,6),(2,4,5,7),
  (1,2,3,7),(2,3,4,7),(3,4,5,8),
  (3,2,3,7),(1,3,4,7),(2,4,5,8),
  (1,3,3,4),(2,4,4,5),(3,5,5,6),
  (3,3,3,4),(1,4,4,5),(2,5,5,6),
  (1,3,3,5),(2,4,4,8),(3,5,5,9),
  (3,3,3,5),(1,4,4,8),(2,5,5,9),
  (1,3,3,6),(2,4,4,6),(3,5,5,7),
  (3,3,3,6),(1,4,4,6),(2,5,5,7),
  (1,3,3,7),(2,4,4,7),(3,5,5,8),
  (3,3,3,7),(1,4,4,7),(2,5,5,8);
--#
-- source: suite/ndb/t/ndb_basic.test:525
select count(*) into @cnt_big
from information_schema.partitions
where table_schema = 'test' and table_name = 't1';
--#
-- source: suite/ndb/t/ndb_basic.test:530
create table t1
  (a bigint, b bigint, c bigint, d bigint, 
   primary key (a,b,c,d))
  engine=ndb
  max_rows=1;
--#
-- source: suite/ndb/t/ndb_basic.test:552
select count(*) into @cnt_small
from information_schema.partitions
where table_schema = 'test' and table_name = 't1';
--#
-- source: suite/ndb/t/ndb_basic.test:558
select @cnt_big > @cnt_small;
--#
-- source: suite/ndb/t/ndb_basic.test:567
create table t1
	(counter int(64) NOT NULL auto_increment,
	 datavalue char(40) default 'XXXX',
	 primary key (counter)
	) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:574
insert into t1 (datavalue) values ('newval');
--#
-- source: suite/ndb/t/ndb_basic.test:576
select * from t1 order by counter;
--#
-- source: suite/ndb/t/ndb_basic.test:577
insert into t1 (datavalue) select datavalue from t1 where counter < 100;
--#
-- source: suite/ndb/t/ndb_basic.test:590
create table t1 (a int primary key auto_increment) engine = ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:593
insert into t1(a) values (20),(28);
--#
-- source: suite/ndb/t/ndb_basic.test:606
CREATE TABLE t1 ( b INT ) PACK_KEYS = 0 ENGINE = ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:615
create table t1 (a int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:616
create table t2 (a int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:630
CREATE TABLE t1 (
  i   INT,
  j   INT,
  x   INT,
  y   INT,
  z   INT
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:638
CREATE TABLE t2 (
  i   INT,
  k   INT,
  x   INT,
  y   INT,
  z   INT
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:646
CREATE TABLE t3 (
  j   INT,
  k   INT,
  x   INT,
  y   INT,
  z   INT
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:654
INSERT INTO t1 VALUES ( 1, 2,13,14,15);
--#
-- source: suite/ndb/t/ndb_basic.test:655
INSERT INTO t2 VALUES ( 1, 3,23,24,25);
--#
-- source: suite/ndb/t/ndb_basic.test:656
INSERT INTO t3 VALUES ( 2, 3, 1,34,35), ( 2, 3, 1,34,36);
--#
-- source: suite/ndb/t/ndb_basic.test:658
UPDATE      t1 AS a
INNER JOIN  t2 AS b
              ON a.i = b.i
INNER JOIN  t3 AS c
              ON a.j = c.j  AND  b.k = c.k
SET         a.x = b.x,
            a.y = b.y,
            a.z = (
              SELECT  sum(z)
              FROM    t3
              WHERE   y = 34
            )
WHERE       b.x = 23;
--#
-- source: suite/ndb/t/ndb_basic.test:679
create table atablewithareallylongandirritatingname (a int);
--#
-- source: suite/ndb/t/ndb_basic.test:680
insert into atablewithareallylongandirritatingname values (2);
--#
-- source: suite/ndb/t/ndb_basic.test:681
select * from atablewithareallylongandirritatingname;
--#
-- source: suite/ndb/t/ndb_basic.test:682
drop table atablewithareallylongandirritatingname;
--#
-- source: suite/ndb/t/ndb_basic.test:687
create table t1 (f1 varchar(50), f2 text,f3 int, primary key(f1)) engine=NDB;
--#
-- source: suite/ndb/t/ndb_basic.test:688
insert into t1 (f1,f2,f3)VALUES("111111","aaaaaa",1);
--#
-- source: suite/ndb/t/ndb_basic.test:689
insert into t1 (f1,f2,f3)VALUES("222222","bbbbbb",2);
--#
-- source: suite/ndb/t/ndb_basic.test:690
select * from t1 order by f1;
--#
-- source: suite/ndb/t/ndb_basic.test:691
select * from t1 order by f2;
--#
-- source: suite/ndb/t/ndb_basic.test:692
select * from t1 order by f3;
--#
-- source: suite/ndb/t/ndb_basic.test:700
CREATE TABLE t1 (
a VARBINARY(40) NOT NULL,
b VARCHAR (256) CHARACTER SET utf8mb3 NOT NULL,
c VARCHAR(256) CHARACTER SET utf8mb3 NOT NULL,
PRIMARY KEY (b,c))  ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_basic.test:705
INSERT INTO t1 VALUES
("a","ab","abc"),("b","abc","abcd"),("c","abc","ab"),("d","ab","ab"),("e","abc","abc");
--#
-- source: suite/ndb/t/ndb_basic.test:711
create table t1 (a int not null primary key, b int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:712
create table t2 (a int not null primary key, b int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:713
insert into t1 values (1,10), (2,20), (3,30);
--#
-- source: suite/ndb/t/ndb_basic.test:714
insert into t2 values (1,10), (2,20), (3,30);
--#
-- source: suite/ndb/t/ndb_basic.test:716
delete from t1 where a > 0 order by a desc limit 1;
--#
-- source: suite/ndb/t/ndb_basic.test:718
delete from t1,t2 using t1,t2 where t1.a = t2.a;
--#
-- source: suite/ndb/t/ndb_basic.test:726
insert into t1 set a=1, b=100;
--#
-- source: suite/ndb/t/ndb_basic.test:727
insert ignore into t1 set a=1, b=100;
--#
-- source: suite/ndb/t/ndb_basic.test:729
insert into t1 set a=1, b=1000 on duplicate key update b=b+1;
--#
-- source: suite/ndb/t/ndb_basic.test:735
create table t2 (c int not null primary key, d int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:736
insert into t1 values (1,10), (2,10), (3,30), (4, 30);
--#
-- source: suite/ndb/t/ndb_basic.test:737
insert into t2 values (1,10), (2,10), (3,30), (4, 30);
--#
-- source: suite/ndb/t/ndb_basic.test:739
update t1 set a = 1 where a = 3;
--#
-- source: suite/ndb/t/ndb_basic.test:741
update t1 set b = 1 where a > 1 order by a desc limit 1;
--#
-- source: suite/ndb/t/ndb_basic.test:744
update t1,t2 set a = 1, c = 1 where a = 3 and c = 3;
--#
-- source: suite/ndb/t/ndb_basic.test:746
update ignore t1,t2 set a = 1, c = 1 where a = 3 and c = 3;
--#
-- source: suite/ndb/t/ndb_basic.test:753
create table t1 (a varchar(100) primary key, b varchar(100)) engine = NDB;
--#
-- source: suite/ndb/t/ndb_basic.test:754
insert into t1 values
  ('a', 'a'),('b','b'),('c', 'c'),('aa', 'aa'),('bb', 'bb'),('cc', 'cc');
--#
-- source: suite/ndb/t/ndb_basic.test:756
replace into t1 values ('a', '-a');
--#
-- source: suite/ndb/t/ndb_basic.test:757
replace into t1 values ('b', '-b');
--#
-- source: suite/ndb/t/ndb_basic.test:758
replace into t1 values ('c', '-c');
--#
-- source: suite/ndb/t/ndb_basic.test:760
replace into t1 values ('aa', '-aa');
--#
-- source: suite/ndb/t/ndb_basic.test:761
replace into t1 values ('bb', '-bb');
--#
-- source: suite/ndb/t/ndb_basic.test:762
replace into t1 values ('cc', '-cc');
--#
-- source: suite/ndb/t/ndb_basic.test:764
replace into t1 values ('aaa', '-aaa');
--#
-- source: suite/ndb/t/ndb_basic.test:765
replace into t1 values ('bbb', '-bbb');
--#
-- source: suite/ndb/t/ndb_basic.test:766
replace into t1 values ('ccc', '-ccc');
--#
-- source: suite/ndb/t/ndb_basic.test:767
select * from t1 order by 1,2;
--#
-- source: suite/ndb/t/ndb_basic.test:775
CREATE TABLE t1 (a VARCHAR(255) NOT NULL,
                 CONSTRAINT pk_a PRIMARY KEY (a))engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:777
CREATE TABLE t2(a VARCHAR(255) NOT NULL,
                b VARCHAR(255) NOT NULL,
                c VARCHAR(255) NOT NULL,
                CONSTRAINT pk_b_c_id PRIMARY KEY (b,c),
                CONSTRAINT fk_a FOREIGN KEY(a) REFERENCES t1(a))engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:786
create table t1 (a int not null primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:787
insert into t1 values(1,1),(2,2),(3,3);
--#
-- source: suite/ndb/t/ndb_basic.test:797
create table if not exists t1 (a int not null primary key, b int not null default 0, c varchar(254)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:805
drop table t10,t20;
--#
-- source: suite/ndb/t/ndb_basic.test:813
CREATE TABLE `t1` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=ndbcluster DEFAULT CHARSET=utf8mb3
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_basic.test:818
CREATE TABLE `t2` (
  `id` int(11) NOT NULL,
  `obj_id` int(11) DEFAULT NULL,
  UNIQUE KEY `id` (`id`),
  KEY `obj_id` (`obj_id`)
) ENGINE=ndbcluster DEFAULT CHARSET=utf8mb3
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_basic.test:827
explain SELECT t1.id FROM t1 INNER JOIN t2 ON t1.id = t2.id WHERE t2.obj_id=1;
--#
-- source: suite/ndb/t/ndb_basic.test:834
CREATE TABLE child
( id INT AUTO_INCREMENT PRIMARY KEY
, parent_id INT
) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:839
CREATE TABLE parent 
( id INT AUTO_INCREMENT PRIMARY KEY
) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:843
INSERT INTO parent VALUES (NULL),(NULL),(NULL);
--#
-- source: suite/ndb/t/ndb_basic.test:845
INSERT INTO child VALUES (NULL, 1),(NULL,2),(NULL,3),(NULL,4),(NULL,5);
--#
-- source: suite/ndb/t/ndb_basic.test:849
SELECT * 
FROM child AS c 
  LEFT JOIN parent AS p ON c.parent_id = p.id 
WHERE p.id IS NULL AND c.id < 100  ORDER BY c.id;
--#
-- source: suite/ndb/t/ndb_basic.test:867
CREATE TABLE t1 (a INT PRIMARY KEY, b TEXT)
ENGINE=ndb PARTITION BY KEY(a) PARTITIONS 144;
--#
-- source: suite/ndb/t/ndb_basic.test:870
CREATE TABLE t1 (a INT PRIMARY KEY, b TEXT)
ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_basic.test:878
select node_id, remote_node_id, type
    from ndbinfo.transporter_details
order by node_id, remote_node_id;
--#
-- source: suite/ndb/t/ndb_big_row.test:89
insert into t1 (pk) values (0x12345678);
--#
-- source: suite/ndb/t/ndb_big_row.test:90
insert into t1 (pk) values (0x87654321);
--#
-- source: suite/ndb/t/ndb_big_signals.test:9
select utc_timestamp() into @now;
--#
-- source: suite/ndb/t/ndb_big_signals.test:22
"1 DUMP 103005 1 1 1234567890 0 3 $section_size $section_size $section_size";
--#
-- source: suite/ndb/t/ndb_big_signals.test:42
-e "1 DUMP 103003 3 103005 1 3 1234567890 0 1 $section_size";
--#
-- source: suite/ndb/t/ndb_big_signals.test:47
-e "1 DUMP 103003 16 103005 1 16 1234567890 0 1 $section_size";
--#
-- source: suite/ndb/t/ndb_big_signals.test:68
-e "1 DUMP 103003 3 103005 1 1 1234567890 0 1 $section_size";
--#
-- source: suite/ndb/t/ndb_big_signals.test:73
-e "1 DUMP 103003 16 103005 1 1 1234567890 0 1 $section_size";
--#
-- source: suite/ndb/t/ndb_big_signals.test:171
create temporary table ndb_output (
  idx int auto_increment primary key,
  output_line blob
);
--#
-- source: suite/ndb/t/ndb_big_signals.test:185
select locate(' ',substring(output_line, 20))+20 into @tslen
from ndb_output where output_line like '____-__-_____:__:__% %' limit 1;
--#
-- source: suite/ndb/t/ndb_big_signals.test:187
select @tslen as 'timestamp length';
--#
-- source: suite/ndb/t/ndb_big_signals.test:189
select
  substr(output_line, @tslen)
from ndb_output
where
  output_line like '%Dummy%'
  and replace(substr(output_line, 1, 19),'T',' ') >= @now
group by output_line
order by
  substr(output_line, instr(output_line, 'size')),
  substr(output_line, @tslen) desc;
--#
-- source: suite/ndb/t/ndb_big_signals.test:200
drop table ndb_output;
--#
-- source: suite/ndb/t/ndb_big_signals_atc.test:27
select * from t where ( b between REPEAT('@',5458) and REPEAT('B',5458) or c between REPEAT('K',5458) and REPEAT('M',5458));
--#
-- source: suite/ndb/t/ndb_big_signals_atc.test:31
select * from t where ( b between REPEAT('@',7367) and REPEAT('B',7367) or c between REPEAT('K',7367) and REPEAT('M',7367));
--#
-- source: suite/ndb/t/ndb_big_signals_atc.test:37
select * from t where ( b between REPEAT('@',5459) and REPEAT('B',5459) or c between REPEAT('K',5459) and REPEAT('M',5459));
--#
-- source: suite/ndb/t/ndb_big_signals_atc.test:38
select * from t where ( b between REPEAT('@',7366) and REPEAT('B',7366) or c between REPEAT('K',7366) and REPEAT('M',7366));
--#
-- source: suite/ndb/t/ndb_big_table.test:8
create table t1 (
  ci001 int, ci002 int, ci003 int, ci004 int, ci005 int, ci006 int, ci007 int, ci008 int,
  ci009 int, ci010 int, ci011 int, ci012 int, ci013 int, ci014 int, ci015 int, ci016 int,
  ci017 int, ci018 int, ci019 int, ci020 int, ci021 int, ci022 int, ci023 int, ci024 int,
  ci025 int, ci026 int, ci027 int, ci028 int, ci029 int, ci030 int, ci031 int, ci032 int,
  ci033 int, ci034 int, ci035 int, ci036 int, ci037 int, ci038 int, ci039 int, ci040 int,
  ci041 int, ci042 int, ci043 int, ci044 int, ci045 int, ci046 int, ci047 int, ci048 int,
  ci049 int, ci050 int, ci051 int, ci052 int, ci053 int, ci054 int, ci055 int, ci056 int,
  ci057 int, ci058 int, ci059 int, ci060 int, ci061 int, ci062 int, ci063 int, ci064 int,
  ci065 int, ci066 int, ci067 int, ci068 int, ci069 int, ci070 int, ci071 int, ci072 int,
  ci073 int, ci074 int, ci075 int, ci076 int, ci077 int, ci078 int, ci079 int, ci080 int,
  ci081 int, ci082 int, ci083 int, ci084 int, ci085 int, ci086 int, ci087 int, ci088 int,
  ci089 int, ci090 int, ci091 int, ci092 int, ci093 int, ci094 int, ci095 int, ci096 int,
  ci097 int, ci098 int, ci099 int, ci100 int, ci101 int, ci102 int, ci103 int, ci104 int,
  ci105 int, ci106 int, ci107 int, ci108 int, ci109 int, ci110 int, ci111 int, ci112 int,
  ci113 int, ci114 int, ci115 int, ci116 int, ci117 int, ci118 int, ci119 int, ci120 int,
  ci121 int, ci122 int, ci123 int, ci124 int, ci125 int, ci126 int, ci127 int, ci128 int,
  ci129 int, ci130 int, ci131 int, ci132 int, ci133 int, ci134 int, ci135 int, ci136 int,
  ci137 int, ci138 int, ci139 int, ci140 int, ci141 int, ci142 int, ci143 int, ci144 int,
  ci145 int, ci146 int, ci147 int, ci148 int, ci149 int, ci150 int, ci151 int, ci152 int,
  ci153 int, ci154 int, ci155 int, ci156 int, ci157 int, ci158 int, ci159 int, ci160 int,
  ci161 int, ci162 int, ci163 int, ci164 int, ci165 int, ci166 int, ci167 int, ci168 int,
  ci169 int, ci170 int, ci171 int, ci172 int, ci173 int, ci174 int, ci175 int, ci176 int,
  ci177 int, ci178 int, ci179 int, ci180 int, ci181 int, ci182 int, ci183 int, ci184 int,
  ci185 int, ci186 int, ci187 int, ci188 int, ci189 int, ci190 int, ci191 int, ci192 int,
  ci193 int, ci194 int, ci195 int, ci196 int, ci197 int, ci198 int, ci199 int, ci200 int,
  ci201 int, ci202 int, ci203 int, ci204 int, ci205 int, ci206 int, ci207 int, ci208 int,
  ci209 int, ci210 int, ci211 int, ci212 int, ci213 int, ci214 int, ci215 int, ci216 int,
  ci217 int, ci218 int, ci219 int, ci220 int, ci221 int, ci222 int, ci223 int, ci224 int,
  ci225 int, ci226 int, ci227 int, ci228 int, ci229 int, ci230 int, ci231 int, ci232 int,
  ci233 int, ci234 int, ci235 int, ci236 int, ci237 int, ci238 int, ci239 int, ci240 int,
  ci241 int, ci242 int, ci243 int, ci244 int, ci245 int, ci246 int, ci247 int, ci248 int,
  ci249 int, ci250 int, ci251 int, ci252 int, ci253 int, ci254 int, ci255 int, ci256 int,
  ci257 int, ci258 int, ci259 int, ci260 int, ci261 int, ci262 int, ci263 int, ci264 int,
  ci265 int, ci266 int, ci267 int, ci268 int, ci269 int, ci270 int, ci271 int, ci272 int,
  ci273 int, ci274 int, ci275 int, ci276 int, ci277 int, ci278 int, ci279 int, ci280 int,
  ci281 int, ci282 int, ci283 int, ci284 int, ci285 int, ci286 int, ci287 int, ci288 int,
  ci289 int, ci290 int, ci291 int, ci292 int, ci293 int, ci294 int, ci295 int, ci296 int,
  ci297 int, ci298 int, ci299 int, ci300 int, ci301 int, ci302 int, ci303 int, ci304 int,
  ci305 int, ci306 int, ci307 int, ci308 int, ci309 int, ci310 int, ci311 int, ci312 int,
  ci313 int, ci314 int, ci315 int, ci316 int, ci317 int, ci318 int, ci319 int, ci320 int,
  ci321 int, ci322 int, ci323 int, ci324 int, ci325 int, ci326 int, ci327 int, ci328 int,
  ci329 int, ci330 int, ci331 int, ci332 int, ci333 int, ci334 int, ci335 int, ci336 int,
  ci337 int, ci338 int, ci339 int, ci340 int, ci341 int, ci342 int, ci343 int, ci344 int,
  ci345 int, ci346 int, ci347 int, ci348 int, ci349 int, ci350 int, ci351 int, ci352 int,
  ci353 int, ci354 int, ci355 int, ci356 int, ci357 int, ci358 int, ci359 int, ci360 int,
  ci361 int, ci362 int, ci363 int, ci364 int, ci365 int, ci366 int, ci367 int, ci368 int,
  ci369 int, ci370 int, ci371 int, ci372 int, ci373 int, ci374 int, ci375 int, ci376 int,
  ci377 int, ci378 int, ci379 int, ci380 int, ci381 int, ci382 int, ci383 int, ci384 int,
  ci385 int, ci386 int, ci387 int, ci388 int, ci389 int, ci390 int, ci391 int, ci392 int,
  ci393 int, ci394 int, ci395 int, ci396 int, ci397 int, ci398 int, ci399 int, ci400 int,
  ci401 int, ci402 int, ci403 int, ci404 int, ci405 int, ci406 int, ci407 int, ci408 int,
  ci409 int, ci410 int, ci411 int, ci412 int, ci413 int, ci414 int, ci415 int, ci416 int,
  ci417 int, ci418 int, ci419 int, ci420 int, ci421 int, ci422 int, ci423 int, ci424 int,
  ci425 int, ci426 int, ci427 int, ci428 int, ci429 int, ci430 int, ci431 int, ci432 int,
  ci433 int, ci434 int, ci435 int, ci436 int, ci437 int, ci438 int, ci439 int, ci440 int,
  ci441 int, ci442 int, ci443 int, ci444 int, ci445 int, ci446 int, ci447 int, ci448 int,
  ci449 int, ci450 int, ci451 int, ci452 int, ci453 int, ci454 int, ci455 int, ci456 int,
  ci457 int, ci458 int, ci459 int, ci460 int, ci461 int, ci462 int, ci463 int, ci464 int,
  ci465 int, ci466 int, ci467 int, ci468 int, ci469 int, ci470 int,
  cb471 blob, cb472 blob, cb473 blob, cb474 blob, cb475 blob, cb476 blob, cb477 blob, cb478 blob,
  cb479 blob, cb480 blob, cb481 blob, cb482 blob, cb483 blob, cb484 blob, cb485 blob, cb486 blob,
  cb487 blob, cb488 blob, cb489 blob, cb490 blob, cb491 blob, cb492 blob, cb493 blob, cb494 blob,
  cb495 blob, cb496 blob, cb497 blob, cb498 blob, cb499 blob, cb500 blob, cb501 blob, cb502 blob,
  cb503 blob, cb504 blob, cb505 blob, cb506 blob, cb507 blob, cb508 blob, cb509 blob, cb510 blob,
  cb511 blob, cb512 blob,
  primary key (ci001),
  unique i1 (ci002),
  unique i2 (ci003),
  unique i3 (ci004),
  unique i4 (ci005),
  unique i5 (ci006),
  unique i6 (ci007),
  unique i7 (ci008),
  unique i8 (ci009),
  unique i9 (ci010),
  unique i10 (ci011),
  unique i11 (ci012),
  unique i12 (ci013),
  unique i13 (ci014),
  unique i14 (ci015),
  unique i15 (ci016),
  unique i16 (ci017),
  unique i17 (ci018),
  unique i18 (ci019),
  unique i19 (ci020),
  unique i20 (ci021),
  unique i21 (ci022),
  unique i22 (ci023),
  unique i23 (ci024),
  unique i24 (ci025),
  unique i25 (ci026),
  unique i26 (ci027),
  unique i27 (ci028),
  unique i28 (ci029),
  unique i29 (ci030),
  unique i30 (ci031),
  unique i31 (ci032),
  unique i32 (ci033),
  unique i33 (ci034),
  unique i34 (ci035),
  unique i35 (ci036),
  unique i36 (ci037),
  unique i37 (ci038),
  unique i38 (ci039),
  unique i39 (ci040),
  unique i40 (ci041),
  unique i41 (ci042),
  unique i42 (ci043),
  unique i43 (ci044),
  unique i44 (ci045),
  unique i45 (ci046),
  unique i46 (ci047),
  unique i47 (ci048),
  unique i48 (ci049),
  unique i49 (ci050),
  unique i50 (ci051),
  unique i51 (ci052),
  unique i52 (ci053),
  unique i53 (ci054),
  unique i54 (ci055),
  unique i55 (ci056),
  unique i56 (ci057),
  unique i57 (ci058),
  unique i58 (ci059),
  unique i59 (ci060),
  unique i60 (ci061),
  unique i61 (ci062),
  unique i62 (ci063),
  unique i63 (ci064)
) engine=ndb charset=latin1;
--#
-- source: suite/ndb/t/ndb_bitfield.test:3
create table t1 (
  pk1 int not null primary key,
  b bit(64)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bitfield.test:10
insert into t1 values 
(0,b'1111111111111111111111111111111111111111111111111111111111111111'),
(1,b'1000000000000000000000000000000000000000000000000000000000000000'),
(2,b'0000000000000000000000000000000000000000000000000000000000000001'),
(3,b'1010101010101010101010101010101010101010101010101010101010101010'),
(4,b'0101010101010101010101010101010101010101010101010101010101010101');
--#
-- source: suite/ndb/t/ndb_bitfield.test:19
create table t1 (
  pk1 int not null primary key,
  b bit(9)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bitfield.test:23
insert into t1 values 
(0,b'000000000'),
(1,b'000000001'),
(2,b'000000010'),
(3,b'000000011'),
(4,b'000000100');
--#
-- source: suite/ndb/t/ndb_bitfield.test:30
update t1 set b = b + b'101010101';
--#
-- source: suite/ndb/t/ndb_bitfield.test:34
create table t1 (a bit(7), b bit(9)) engine = ndbcluster;
--#
-- source: suite/ndb/t/ndb_bitfield.test:86
INSERT INTO `t1` VALUES
(1,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'000001',b'111111',b'111110',4,5,5,5,5,5,5,5,5,5,3,2,1),
(2,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'000010',b'000000',b'111101',4,5,5,5,5,5,5,5,5,5,3,2,1),
(3,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'000100',b'001111',b'111011',4,5,5,5,5,5,5,5,5,5,3,2,1),
(4,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'001000',b'110000',b'110111',4,5,5,5,5,5,5,5,5,5,3,2,1),
(5,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'010000',b'100001',b'101111',4,5,5,5,5,5,5,5,5,5,3,2,1),
(6,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'100000',b'010010',b'011111',4,5,5,5,5,5,5,5,5,5,3,2,1),
(7,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'000000',b'001100',b'111111',4,5,5,5,5,5,5,5,5,5,3,2,1),
(8,1,1,1,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,b'111111',b'000000',b'000000',4,5,5,5,5,5,5,5,5,5,3,2,1);
--#
-- source: suite/ndb/t/ndb_bitfield.test:97
select a001, a010, a012, a015, a016, a017, a019, a029
       a030, a031, a032, a042, a043, a044, a3001, a3002,
       a3003, a3004, a3005, a3021, a3022, hex(a), hex(b), hex(c),
       d, e, f, g, h, i, j, k, l, m, n, o, a034
from t1
order by dummyKey;
--#
-- source: suite/ndb/t/ndb_bitfield.test:104
select a001, a010, a012, a015, a016, a017, a019, a029
       a030, a031, a032, a042, a043, a044, a3001, a3002,
       a3003, a3004, a3005, a3021, a3022, hex(a), hex(b), hex(c),
       d, e, f, g, h, i, j, k, l, m, n, o, a034
from t1 where dummyKey = 1;
--#
-- source: suite/ndb/t/ndb_bitfield.test:113
create table t1 (
  pk1 bit(9) not null primary key,
  b int
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bitfield.test:120
create table t1 (
  pk1 int not null primary key,
  b bit(9),
  key(b)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bitfield.test:128
create table t1 (
  pk1 int primary key,
  b bit(32) not null
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bitfield.test:139
create table bigbits ( k int unsigned primary key, c1 bit(64), c2 bit(64), c3 bit(64), c4 bit(64), c5 bit(64), c6 bit(64), c7 bit(64), c8 bit(64), c9 bit(64), c10 bit(64), c11 bit(64), c12 bit(64), c13 bit(64), c14 bit(64), c15 bit(64), c16 bit(64), c17 bit(64), c18 bit(64), c19 bit(64), c20 bit(64), c21 bit(64), c22 bit(64), c23 bit(64), c24 bit(64), c25 bit(64), c26 bit(64), c27 bit(64), c28 bit(64), c29 bit(64), c30 bit(64), c31 bit(64), c32 bit(64), c33 bit(64), c34 bit(64), c35 bit(64), c36 bit(64), c37 bit(64), c38 bit(64), c39 bit(64), c40 bit(64), c41 bit(64), c42 bit(64), c43 bit(64), c44 bit(64), c45 bit(64), c46 bit(64), c47 bit(64), c48 bit(64), c49 bit(64), c50 bit(64), c51 bit(64), c52 bit(64), c53 bit(64), c54 bit(64), c55 bit(64), c56 bit(64), c57 bit(64), c58 bit(64), c59 bit(64), c60 bit(64), c61 bit(64), c62 bit(64), c63 bit(64), c64 bit(64), c65 bit(64), c66 bit(64), c67 bit(64), c68 bit(64), c69 bit(64), c70 bit(64), c71 bit(64), c72 bit(64), c73 bit(64), c74 bit(64), c75 bit(64), c76 bit(64), c77 bit(64), c78 bit(64), c79 bit(64), c80 bit(64), c81 bit(64), c82 bit(64), c83 bit(64), c84 bit(64), c85 bit(64), c86 bit(64), c87 bit(64), c88 bit(64), c89 bit(64), c90 bit(64), c91 bit(64), c92 bit(64), c93 bit(64), c94 bit(64), c95 bit(64), c96 bit(64), c97 bit(64), c98 bit(64), c99 bit(64), c100 bit(64), c101 bit(64), c102 bit(64), c103 bit(64), c104 bit(64), c105 bit(64), c106 bit(64), c107 bit(64), c108 bit(64), c109 bit(64), c110 bit(64), c111 bit(64), c112 bit(64), c113 bit(64), c114 bit(64), c115 bit(64), c116 bit(64), c117 bit(64), c118 bit(64), c119 bit(64), c120 bit(64), c121 bit(64), c122 bit(64), c123 bit(64), c124 bit(64), c125 bit(64), c126 bit(64)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob.test:15
create table t1 (
  a int not null primary key,
  b text not null,
  c int not null,
  d longblob,
  key (c)
) engine=ndbcluster
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_blob.test:55
select length(@x0),length(@b1),length(@d1) from dual;
--#
-- source: suite/ndb/t/ndb_blob.test:56
select length(@x0),length(@b2),length(@d2) from dual;
--#
-- source: suite/ndb/t/ndb_blob.test:60
insert into t1 values(1,@b1,111,@d1);
--#
-- source: suite/ndb/t/ndb_blob.test:61
insert into t1 values(2,@b2,222,@d2);
--#
-- source: suite/ndb/t/ndb_blob.test:64
explain select * from t1 where a = 1;
--#
-- source: suite/ndb/t/ndb_blob.test:67
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:69
select a,length(b),substr(b,1+2*9000,2),length(d),substr(d,1+3*9000,3)
from t1 where a=2;
--#
-- source: suite/ndb/t/ndb_blob.test:73
update t1 set b=@b2,d=@d2 where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:74
update t1 set b=@b1,d=@d1 where a=2;
--#
-- source: suite/ndb/t/ndb_blob.test:76
select a,length(b),substr(b,1+2*9000,2),length(d),substr(d,1+3*9000,3)
from t1 where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:78
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where a=2;
--#
-- source: suite/ndb/t/ndb_blob.test:82
update t1 set b=concat(b,b),d=concat(d,d) where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:83
update t1 set b=concat(b,b),d=concat(d,d) where a=2;
--#
-- source: suite/ndb/t/ndb_blob.test:85
select a,length(b),substr(b,1+4*9000,2),length(d),substr(d,1+6*9000,3)
from t1 where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:87
select a,length(b),substr(b,1+4*900,2),length(d),substr(d,1+6*900,3)
from t1 where a=2;
--#
-- source: suite/ndb/t/ndb_blob.test:91
update t1 set d=null where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:93
select a from t1 where d is null;
--#
-- source: suite/ndb/t/ndb_blob.test:97
delete from t1 where a=45567;
--#
-- source: suite/ndb/t/ndb_blob.test:109
replace t1 set a=1,b=@b1,c=111,d=@d1;
--#
-- source: suite/ndb/t/ndb_blob.test:110
replace t1 set a=2,b=@b2,c=222,d=@d2;
--#
-- source: suite/ndb/t/ndb_blob.test:122
replace t1 set a=1,b=@b2,c=111,d=@d2;
--#
-- source: suite/ndb/t/ndb_blob.test:123
replace t1 set a=2,b=@b1,c=222,d=@d1;
--#
-- source: suite/ndb/t/ndb_blob.test:131
replace t1 set a=1,b=concat(@b2,@b2),c=111,d=concat(@d2,@d2);
--#
-- source: suite/ndb/t/ndb_blob.test:132
replace t1 set a=2,b=concat(@b1,@b1),c=222,d=concat(@d1,@d1);
--#
-- source: suite/ndb/t/ndb_blob.test:140
replace t1 set a=1,b='xyz',c=111,d=null;
--#
-- source: suite/ndb/t/ndb_blob.test:142
select a,b from t1 where d is null;
--#
-- source: suite/ndb/t/ndb_blob.test:156
explain select * from t1 where c = 111;
--#
-- source: suite/ndb/t/ndb_blob.test:159
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where c=111;
--#
-- source: suite/ndb/t/ndb_blob.test:161
select a,length(b),substr(b,1+2*9000,2),length(d),substr(d,1+3*9000,3)
from t1 where c=222;
--#
-- source: suite/ndb/t/ndb_blob.test:165
update t1 set b=@b2,d=@d2 where c=111;
--#
-- source: suite/ndb/t/ndb_blob.test:166
update t1 set b=@b1,d=@d1 where c=222;
--#
-- source: suite/ndb/t/ndb_blob.test:168
select a,length(b),substr(b,1+2*9000,2),length(d),substr(d,1+3*9000,3)
from t1 where c=111;
--#
-- source: suite/ndb/t/ndb_blob.test:170
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where c=222;
--#
-- source: suite/ndb/t/ndb_blob.test:174
update t1 set d=null where c=111;
--#
-- source: suite/ndb/t/ndb_blob.test:179
delete from t1 where c=111;
--#
-- source: suite/ndb/t/ndb_blob.test:180
delete from t1 where c=222;
--#
-- source: suite/ndb/t/ndb_blob.test:186
insert into t1 values(1,'b1',111,'dd1');
--#
-- source: suite/ndb/t/ndb_blob.test:187
insert into t1 values(2,'b2',222,'dd2');
--#
-- source: suite/ndb/t/ndb_blob.test:188
insert into t1 values(3,'b3',333,'dd3');
--#
-- source: suite/ndb/t/ndb_blob.test:189
insert into t1 values(4,'b4',444,'dd4');
--#
-- source: suite/ndb/t/ndb_blob.test:190
insert into t1 values(5,'b5',555,'dd5');
--#
-- source: suite/ndb/t/ndb_blob.test:191
insert into t1 values(6,'b6',666,'dd6');
--#
-- source: suite/ndb/t/ndb_blob.test:192
insert into t1 values(7,'b7',777,'dd7');
--#
-- source: suite/ndb/t/ndb_blob.test:193
insert into t1 values(8,'b8',888,'dd8');
--#
-- source: suite/ndb/t/ndb_blob.test:194
insert into t1 values(9,'b9',999,'dd9');
--#
-- source: suite/ndb/t/ndb_blob.test:203
update t1 set b=concat(a,'x',b),d=concat(a,'x',d);
--#
-- source: suite/ndb/t/ndb_blob.test:221
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:225
update t1 set b=concat(b,b),d=concat(d,d);
--#
-- source: suite/ndb/t/ndb_blob.test:227
select a,length(b),substr(b,1+4*9000,2),length(d),substr(d,1+6*9000,3)
from t1 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:248
explain select * from t1 where c >= 100 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:251
select * from t1 where c >= 100 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:254
update t1 set b=concat(a,'x',b),d=concat(a,'x',d)
where c >= 100;
--#
-- source: suite/ndb/t/ndb_blob.test:260
delete from t1 where c >= 100;
--#
-- source: suite/ndb/t/ndb_blob.test:273
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where c >= 100 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:279
select a,length(b),substr(b,1+4*9000,2),length(d),substr(d,1+6*9000,3)
from t1 where c >= 100 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:292
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where a = 0;
--#
-- source: suite/ndb/t/ndb_blob.test:294
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where a = 1;
--#
-- source: suite/ndb/t/ndb_blob.test:296
select a,length(b),substr(b,1+2*900,2),length(d),substr(d,1+3*900,3)
from t1 where a = 2;
--#
-- source: suite/ndb/t/ndb_blob.test:318
alter table t1 add x int;
--#
-- source: suite/ndb/t/ndb_blob.test:321
alter table t1 drop x;
--#
-- source: suite/ndb/t/ndb_blob.test:333
insert into t2 values (1,1,1),(2,2,2);
--#
-- source: suite/ndb/t/ndb_blob.test:334
select * from test.t1,t2 where test.t1.a = t2.a order by test.t1.a;
--#
-- source: suite/ndb/t/ndb_blob.test:355
create table t1 (
  a int not null primary key,
  b tinytext
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_blob.test:360
insert into t1 values(1, 'x');
--#
-- source: suite/ndb/t/ndb_blob.test:361
update t1 set b = 'y';
--#
-- source: suite/ndb/t/ndb_blob.test:366
replace t1 set a=2, b='y';
--#
-- source: suite/ndb/t/ndb_blob.test:375
create table t1 (
  a int not null primary key,
  b text not null
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_blob.test:380
insert into t1 values(1, '');
--#
-- source: suite/ndb/t/ndb_blob.test:392
insert into t1 values (3, repeat("w", 8000));
--#
-- source: suite/ndb/t/ndb_blob.test:396
insert into t1 values (2, repeat("x", 10000)),
                      (3, repeat("y", 5000)),
                      (4, repeat("z", 15000));
--#
-- source: suite/ndb/t/ndb_blob.test:409
CREATE TABLE t1 (
  a int,
  b text,
  PRIMARY KEY  (a)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_blob.test:415
INSERT INTO t1 VALUES 
(1,'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA');
--#
-- source: suite/ndb/t/ndb_blob.test:417
INSERT INTO t1 VALUES 
(2,'BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB');
--#
-- source: suite/ndb/t/ndb_blob.test:431
create table t1 (
  id int(11) unsigned primary key NOT NULL auto_increment,
  msg text NOT NULL
) engine=ndbcluster default charset=utf8mb3;
--#
-- source: suite/ndb/t/ndb_blob.test:435
insert into t1 (msg) values(
'Tries to validate (8 byte length + inline bytes) as utf8mb3 :(
Fast fix: removed validation for Text.  It is not yet indexable
so bad data will not crash kernel.');
--#
-- source: suite/ndb/t/ndb_blob.test:443
create table t1 (
  a int primary key not null auto_increment,
  b text
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_blob.test:454
insert into t1 (b) values (repeat('x',4000));
--#
-- source: suite/ndb/t/ndb_blob.test:465
create table t1 (
  a varchar(40) not null,
  b mediumint not null,
  t text,
  c varchar(2) not null,
  d bigint not null,
  primary key (a,b,c),
  key (c,a),
  unique key (d)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob.test:486
insert into t1 (a,b,c,d,t) values ('a',1110,'a',1,@v1);
--#
-- source: suite/ndb/t/ndb_blob.test:487
insert into t1 (a,b,c,d,t) values ('b',1110,'a',2,@v2);
--#
-- source: suite/ndb/t/ndb_blob.test:488
insert into t1 (a,b,c,d,t) values ('a',1110,'b',3,@v3);
--#
-- source: suite/ndb/t/ndb_blob.test:489
insert into t1 (a,b,c,d,t) values ('b',1110,'b',4,@v4);
--#
-- source: suite/ndb/t/ndb_blob.test:490
select a,b,c,d,sha2(t,256) from t1 order by c,a;
--#
-- source: suite/ndb/t/ndb_blob.test:492
select a,b,c,d,sha2(t,256) from t1 where a='a' and b=1110 and c='a';
--#
-- source: suite/ndb/t/ndb_blob.test:493
select a,b,c,d,sha2(t,256) from t1 where a='a' and b=1110 and c='b';
--#
-- source: suite/ndb/t/ndb_blob.test:495
update t1 set t=@v4 where a='b' and b=1110 and c='a';
--#
-- source: suite/ndb/t/ndb_blob.test:496
update t1 set t=@v2 where a='b' and b=1110 and c='b';
--#
-- source: suite/ndb/t/ndb_blob.test:499
update t1 set t=@v2 where d=2;
--#
-- source: suite/ndb/t/ndb_blob.test:500
update t1 set t=@v4 where d=4;
--#
-- source: suite/ndb/t/ndb_blob.test:503
update t1 set t=@v4 where a='b' and c='a';
--#
-- source: suite/ndb/t/ndb_blob.test:504
update t1 set t=@v2 where a='b' and c='b';
--#
-- source: suite/ndb/t/ndb_blob.test:507
update t1 set t=@v2 where b+d=1112;
--#
-- source: suite/ndb/t/ndb_blob.test:508
update t1 set t=@v4 where b+d=1114;
--#
-- source: suite/ndb/t/ndb_blob.test:511
delete from t1 where a='a' and b=1110 and c='a';
--#
-- source: suite/ndb/t/ndb_blob.test:512
delete from t1 where a='b' and c='a';
--#
-- source: suite/ndb/t/ndb_blob.test:513
delete from t1 where d=3;
--#
-- source: suite/ndb/t/ndb_blob.test:514
delete from t1 where b+d=1114;
--#
-- source: suite/ndb/t/ndb_blob.test:525
create table t1(
  a int,
  blob_nn blob not null,
  text_nn text not null,
  blob_nl blob,
  text_nl text,
  primary key(a)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob.test:535
insert ignore into t1(a) values (1);
--#
-- source: suite/ndb/t/ndb_blob.test:536
insert ignore into t1(a, text_nl) values (2, 'MySQL Cluster NDB');
--#
-- source: suite/ndb/t/ndb_blob.test:538
select a, length(blob_nn), length(text_nn), blob_nl, text_nl from t1 order by a;
--#
-- source: suite/ndb/t/ndb_blob.test:546
create table `t1` (
  `f1` int(11) not null default -1,
  `f11` text,
  unique key `i1` (`f1`)
) engine=ndbcluster default charset=utf8mb3;
--#
-- source: suite/ndb/t/ndb_blob.test:552
insert into `t1` values (123,null);
--#
-- source: suite/ndb/t/ndb_blob.test:554
create table `t2` (
  `f1` int(11) not null default -1,
  unique key `i2` (`f1`)
) engine=ndbcluster default charset=utf8mb3;
--#
-- source: suite/ndb/t/ndb_blob.test:560
delete from t2 where f1=5;
--#
-- source: suite/ndb/t/ndb_blob.test:561
delete from t1 where f1=123;
--#
-- source: suite/ndb/t/ndb_blob.test:575
create table t1 (
  a    int primary key,
  giga longblob) 
engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob.test:584
insert into t1 values (0, repeat(@stuff, 2000));
--#
-- source: suite/ndb/t/ndb_blob.test:587
select sha2(repeat(@stuff, 2000),256);
--#
-- source: suite/ndb/t/ndb_blob.test:588
select sha2(giga,256) from t1;
--#
-- source: suite/ndb/t/ndb_blob.test:589
select (giga = repeat(@stuff, 2000)) from t1 where a=0;
--#
-- source: suite/ndb/t/ndb_blob.test:597
create table t1 (a int primary key, b longblob, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob.test:599
insert into t1 values (1, repeat('1', 256), 1);
--#
-- source: suite/ndb/t/ndb_blob.test:600
insert into t1 values (2, repeat('2', 2256), 2);
--#
-- source: suite/ndb/t/ndb_blob.test:601
insert into t1 values (3, repeat('3', 4256), 3);
--#
-- source: suite/ndb/t/ndb_blob.test:602
insert into t1 values (4, repeat('4', 8256), 4);
--#
-- source: suite/ndb/t/ndb_blob.test:603
insert into t1 values (5, repeat('5', 20000), 5);
--#
-- source: suite/ndb/t/ndb_blob.test:608
select a, length(b) from t1 where a=2;
--#
-- source: suite/ndb/t/ndb_blob.test:611
select a, length(b) from t1 where a=2 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_blob.test:614
select a, length(b) from t1 ORDER BY a FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_blob.test:621
select a, length(b) from t1 where a=3 LOCK IN SHARE MODE;
--#
-- source: suite/ndb/t/ndb_blob.test:624
select a, length(b) from t1 where a=3;
--#
-- source: suite/ndb/t/ndb_blob.test:627
select a, length(b) from t1 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_blob.test:634
select a, length(b) from t1 where a=4 LOCK IN SHARE MODE;
--#
-- source: suite/ndb/t/ndb_blob.test:640
select a, length(b) from t1 ORDER BY a LOCK IN SHARE MODE;
--#
-- source: suite/ndb/t/ndb_blob.test:649
select a, length(b) from t1 where a=5 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_blob.test:653
select a, length(b) from t1 where a=5;
--#
-- source: suite/ndb/t/ndb_blob.test:661
select a, length(b) from t1 where a=1 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_blob.test:665
select a, length(b) from t1 where a=1 LOCK IN SHARE MODE;
--#
-- source: suite/ndb/t/ndb_blob.test:673
select a, length(b) from t1 where c=2;
--#
-- source: suite/ndb/t/ndb_blob.test:677
select a, length(b) from t1 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_blob.test:685
insert into t1 values (1, repeat('P', 20000), 1);
--#
-- source: suite/ndb/t/ndb_blob.test:690
select @start_count:=variable_value from performance_schema.global_status where variable_name="ndb_api_wait_exec_complete_count";
--#
-- source: suite/ndb/t/ndb_blob.test:693
select a, length(b) from t1 where a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:695
select @end_count:=variable_value from performance_schema.global_status where variable_name="ndb_api_wait_exec_complete_count";
--#
-- source: suite/ndb/t/ndb_blob.test:703
select @end_count-@start_count as round_trips;
--#
-- source: suite/ndb/t/ndb_blob.test:712
create table t1 (a int primary key, b text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob.test:716
insert into t1 values (1, repeat('Blah', 1000));
--#
-- source: suite/ndb/t/ndb_blob.test:721
select t1.a, length(t1.b), length(t2.b), length(t3.b) from  t1 inner join t2 on t1.a = t2.a  inner join t3 on t1.a = t3.a where t1.a=1;
--#
-- source: suite/ndb/t/ndb_blob.test:737
update t1 set b=left(b,100);
--#
-- source: suite/ndb/t/ndb_blob.test:738
update t2 set b=left(b,100);
--#
-- source: suite/ndb/t/ndb_blob.test:739
update t3 set b=left(b,100);
--#
-- source: suite/ndb/t/ndb_blob.test:765
create table `t1` (`a` int,`b` blob,primary key (`a`))
  engine=ndbcluster
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_blob.test:768
insert into t1 values (2, 'Hei og hopp! ');
--#
-- source: suite/ndb/t/ndb_blob.test:770
update t1 set b=concat(b,b,b,b,b);
--#
-- source: suite/ndb/t/ndb_blob.test:776
explain update `t1` set `a`=1 where `a`!= 1;
--#
-- source: suite/ndb/t/ndb_blob.test:777
update `t1` set `a`=1 where `a`!= 1;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:20
create table t1 (a varchar(10) character set utf8mb4 primary key,
                 b text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:24
create table t2 (a varchar(10) character set utf8mb4 primary key, 
                 b text,
                 c text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:29
create table tv (a varchar(10) character set utf8mb4 primary key,
                 b varbinary(5000)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:431
drop table tv;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:439
create table ta (a int primary key, b blob, c blob) engine=innodb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:459
create table ti (a int primary key, b varbinary(5000), c varbinary(5000)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:465
drop table ti;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:468
create table ti (a int primary key, b blob, c blob) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:489
drop table tn;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:514
drop table ta;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:525
select repeat('JS', 20000) into @content;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:533
create table js1 (a int primary key, b json) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:567
delete from js1 where a=1;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:571
delete from js1 where a in (2,3,4);
--#
-- source: suite/ndb/t/ndb_blob_batching.test:573
drop table js1;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:578
create table js2 (a int primary key, b json, c json) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:612
delete from js2 where a=1;
--#
-- source: suite/ndb/t/ndb_blob_batching.test:616
delete from js2 where a in (2,3,4);
--#
-- source: suite/ndb/t/ndb_blob_batching.test:619
drop table js2;
--#
-- source: suite/ndb/t/ndb_blob_big.test:10
create table t1 (a int primary key, b longtext) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_big.test:14
create procedure heavy_insert(times int, bytes int)
begin
  set @x = 0;
  repeat
    insert into t1 values (1, repeat('B', bytes));
    delete from t1 where a=1;
    set @x = @x + 1;
  until @x = times
  end repeat;
  insert into t1 values (1, repeat('B', bytes));
end %

create procedure heavy_read(times int)
begin
  set @x = 0;
  repeat
    select a, length(b) from t1 where a=1;
    set @x = @x + 1;
  until @x = times
  end repeat;
end %

delimiter ;%

--echo Set unlimited batch size for reads+writes

set ndb_blob_read_batch_bytes = 0;
set ndb_blob_write_batch_bytes = 0;

--echo Now try a heavy insert - idea is to show SendBufferMemory overload on insert

--error 0,1205,1297
call heavy_insert(20, 5*1024*1024);


delete from t1;

set ndb_blob_write_batch_bytes=100 * 1024;

--echo Now heavy insert should succeed
call heavy_insert(10, 5*1024*1024);

--echo Now heavy read should fail

--disable_result_log
--error 0,1205,1297
call heavy_read(100);
--enable_result_log


set ndb_blob_read_batch_bytes=100 * 1024;

--echo Now heavy read should succeed
--disable_result_log
call heavy_read(100);
--enable_result_log

set ndb_blob_write_batch_bytes=0;
set ndb_blob_read_batch_bytes=0;
drop procedure heavy_insert;
drop procedure heavy_read;
drop table t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:7
create table t1 (a int primary key,
                 utf_t text character set utf8mb4,
                 tb tinyblob, b blob, mb mediumblob, lb longblob,
                 tt tinytext, t text, mt mediumtext, lt longtext) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:12
insert into t1 values (1, REPEAT("A",5000),
    REPEAT("A",255), REPEAT("A",5000), REPEAT("A",65536), REPEAT("A", 30000),
    REPEAT("A",255), REPEAT("A",5000), REPEAT("A",65536), REPEAT("A", 30000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:15
insert into t1 values (2, NULL,
    NULL, NULL, NULL, NULL,
    NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:18
insert into t1 values (3, "",
    "", "", "", "",
    "", "", "", "");
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:21
insert into t1 values (4, REPEAT("a%d4 ",51),
    REPEAT("a%d4 ",51), REPEAT("a%d4 ",1000), REPEAT("a%d4 ",2000), REPEAT("a%d4 ", 6000),
    REPEAT("a%d4 ",51), REPEAT("a%d4 ",1000), REPEAT("a%d4 ",2000), REPEAT("a%d4 ", 6000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:24
insert into t1 values (5, "less_than_inline_len",
    "less_than_inline_len", "less_than_inline_len", "less_than_inline_len", "less_than_inline_len",
    "less_than_inline_len", "less_than_inline_len", "less_than_inline_len", "less_than_inline_len");
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:27
insert into t1 values (6, REPEAT("     ",1000),
    REPEAT("     ",51), REPEAT("     ",1000), REPEAT("     ",2000), REPEAT("     ", 6000),
    REPEAT("     ",51), REPEAT("     ",1000), REPEAT("     ",2000), REPEAT("     ", 6000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:30
insert into t1 values (7, REPEAT(" -,.;",1000),
    REPEAT(" -,.;",51), REPEAT(" -,.;",1000), REPEAT(" -,.;",2000), REPEAT(" -,.;", 6000),
    REPEAT(" -,.;",51), REPEAT(" -,.;",1000), REPEAT(" -,.;",2001), REPEAT(" -,.;", 6000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:33
insert into t1 values (8, REPEAT("12345",1000),
    REPEAT("12345",51), REPEAT("12345",1000), REPEAT("12345",2000), REPEAT("12345", 6000),
    REPEAT("12345",51), REPEAT("12345",1000), REPEAT("12345",2001), REPEAT("12345", 6000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:36
insert into t1 values (9, REPEAT("abcde",1000),
    REPEAT("abcde",51), REPEAT("abcde",1000), REPEAT("abcde",2000), REPEAT("abcde", 6000),
    REPEAT("abcde",51), REPEAT("abcde",1000), REPEAT("abcde",2001), REPEAT("abcde", 6000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:39
insert into t1 values (10, REPEAT("ABCDE",1000),
    REPEAT("ABCDE",51), REPEAT("ABCDE",1000), REPEAT("ABCDE",2000), REPEAT("ABCDE", 6000),
    REPEAT("ABCDE",51), REPEAT("ABCDE",1000), REPEAT("ABCDE",2001), REPEAT("ABCDE", 6000));
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:43
insert into t1 select a+10, utf_t, tb, b, mb, lb, tt, t, mt, lt from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:44
insert into t1 select a+20, utf_t, tb, b, mb, lb, tt, t, mt, lt from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:56
select count(1) into @count_parent_rows_before from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:62
select * from test.t1 order by a;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:67
select * from test.t1 order by a desc;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:72
select * from test.t1 where a > 0;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:77
select * from test.t1 where a < 6;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:82
select * from test.t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:98
select count(1) into @count_parent_rows_after from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:99
select sum(a) > 0, sum(utf_t) > 0,
       sum(tb) > 0, sum(b) > 0, sum(mb) > 0, sum(lb) > 0,
       sum(tt) > 0, sum(t) > 0, sum(mt) > 0, sum(lt) > 0 from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:103
select @count_parent_rows_before >= @count_parent_rows_after;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:104
select @count_parent_rows_after > 0;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:109
create table t1 (pk bigint unsigned auto_increment primary key , blob_col TEXT)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:110
create table t2 (pk bigint unsigned auto_increment primary key , varchar_col varchar(100), virtual_blob_col TEXT as (REPEAT(varchar_col,40)) VIRTUAL)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:112
insert into t1 (pk, blob_col) values(NULL,NULL);
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:113
insert into t1 select NULL, NULL from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:118
insert into t2 (pk, varchar_col) select pk, blob_col from t1;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:120
update t1 set blob_col = repeat('mysql', 2000) limit 8;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:121
update t2 set varchar_col = repeat('mysql', 20) limit 8;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:126
create table ndb_blob_corrupt_temp_table(pk varchar(10) primary key, exec_count_serialised int, exec_count_batched int)engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:128
insert into ndb_blob_corrupt_temp_table values
 ("DELETE", 0, 0), ("UPDATE", 0, 0);
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:137
update t1 set blob_col = repeat('mysql', 400) where blob_col like '%mysql%';
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:146
update t2 set varchar_col = repeat('mysql', 10) where virtual_blob_col like '%mysql%';
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:155
delete from t1 where blob_col is NOT NULL;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:164
delete from t2 where virtual_blob_col is NOT NULL;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:169
select exec_count_serialised > exec_count_batched from ndb_blob_corrupt_temp_table;
--#
-- source: suite/ndb/t/ndb_blob_corrupt.test:171
drop table ndb_blob_corrupt_temp_table;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:42
insert into t1 values (1, @x1, 1, @x2, 1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:43
insert into t1 values (1, @y1, 2, @y2, 1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:44
insert into t1 values (1, @z1, 3, @z2, 1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:45
insert into t1 values (2, @x1, 1, @x2, 2);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:46
insert into t1 values (2, @y1, 2, @y2, 2);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:47
insert into t1 values (2, @z1, 3, @z2, 2);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:48
insert into t1 values (3, @x1, 1, @x2, 3);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:49
insert into t1 values (3, @y1, 2, @y2, 3);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:50
insert into t1 values (3, @z1, 3, @z2, 3);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:51
select a, c, sha2(b,256), sha2(d,256) from t1 order by a, c;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:54
select a, c, sha2(b,256), sha2(d,256) from t1 where a = 1 and c = 1;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:55
select a, c, sha2(b,256), sha2(d,256) from t1 where a = 1 and c = 2;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:56
select a, c, sha2(b,256), sha2(d,256) from t1 where a = 1 and c = 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:59
update t1 set b = @y1, d = @y2 where a = 2 and c = 1;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:60
update t1 set b = @z1, d = @z2 where a = 2 and c = 2;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:61
update t1 set b = @x1, d = @x2 where a = 2 and c = 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:65
update t1 set b = @y1, d = @y2 where c = 1 and e = 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:66
update t1 set b = @z1, d = @z2 where c = 2 and e = 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:67
update t1 set b = @x1, d = @x2 where c = 3 and e = 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:71
update t1 set b = @x1, d = @x2;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:75
update t1 set b = @x1, d = @x2 where c = 1;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:76
update t1 set b = @y1, d = @y2 where c = 2;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:77
update t1 set b = @z1, d = @z2 where c = 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:81
delete from t1 where a = 1 and c = 1;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:83
delete from t1 where c = 2 and e = 2;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:85
delete from t1 where c < 3;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:95
create table t1 (
  a char(4),
  b int,
  primary key (a, b)
)
engine=ndb
character set latin1
partition by key (a)
partitions 4;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:105
insert into t1 values ('aaa',1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:106
insert into t1 values ('bbb',1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:107
insert into t1 values ('bbb',2);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:110
select count(*) from t1 where a = 'aaa';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:111
select count(*) from t1 where a = 'Aaa';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:112
select count(*) from t1 where a = 'aAa';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:113
select count(*) from t1 where a = 'aaA';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:114
select count(*) from t1 where a = 'AAa';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:115
select count(*) from t1 where a = 'AaA';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:116
select count(*) from t1 where a = 'aAA';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:117
select count(*) from t1 where a = 'AAA';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:121
create table t1 (
  a varbinary(10),
  b int,
  primary key (a, b)
)
engine=ndb
character set latin1
partition by key (a)
partitions 4;
--#
-- source: suite/ndb/t/ndb_blob_partition.test:132
insert into t1 values ('aaabbb',1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:133
insert into t1 values ('aaabbb',2);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:134
insert into t1 values ('aaabbbccc',1);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:135
insert into t1 values ('aaabbbccc',2);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:136
insert into t1 values ('aaabbbccc',3);
--#
-- source: suite/ndb/t/ndb_blob_partition.test:141
select count(*) from t1 where a = 'aaabbb';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:142
select count(*) from t1 where a = 'aaaBbb';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:143
select count(*) from t1 where a = 'aaabbbccc';
--#
-- source: suite/ndb/t/ndb_blob_partition.test:144
select count(*) from t1 where a = 'aaabbbCcc';
--#
-- source: suite/ndb/t/ndb_blob_size.test:7
CREATE TABLE test.defs(
                       a int primary key,
                       b blob,
                       bm mediumblob,
                       bl longblob,
                       t text,
                       tm mediumtext,
                       tl longtext,
                       j json) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:18
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'defs';
--#
-- source: suite/ndb/t/ndb_blob_size.test:20
DROP TABLE test.defs;
--#
-- source: suite/ndb/t/ndb_blob_size.test:23
CREATE TABLE test.zeroinline(
       a int primary key,
       b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=0",
       bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=0",
       bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=0",
       t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=0",
       tm mediumtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=0",
       tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=0",
       j json comment "NDB_COLUMN=BLOB_INLINE_SIZE=0") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:34
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'zeroinline';
--#
-- source: suite/ndb/t/ndb_blob_size.test:36
DROP TABLE test.zeroinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:39
CREATE TABLE test.shortinline(
                       a int primary key,
                       b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                       bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                       bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                       t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                       tm mediumtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                       tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                       j json comment "NDB_COLUMN=BLOB_INLINE_SIZE=10") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:50
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'shortinline';
--#
-- source: suite/ndb/t/ndb_blob_size.test:63
SELECT a, sha2(b,256), sha2(bm,256), sha2(bl,256), sha2(t,256), sha2(tm,256), sha2(tl,256), sha2(j,256) FROM test.shortinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:64
DROP TABLE test.shortinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:67
CREATE TABLE test.longinline(
                       a int primary key,
                       b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       tm mediumtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       j json comment "NDB_COLUMN=BLOB_INLINE_SIZE=6000") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:78
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'longinline';
--#
-- source: suite/ndb/t/ndb_blob_size.test:91
SELECT a, sha2(b,256), sha2(bm,256), sha2(bl,256), sha2(t,256), sha2(tm,256), sha2(tl,256), sha2(j,256) FROM test.longinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:92
DROP TABLE test.longinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:95
CREATE TABLE test.mixedinline(
                       a int primary key,
                       b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=20000",
                       bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=25",
                       bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=288",
                       t text,
                       tm mediumtext comment "Random other comment",
                       tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=233",
                       j json) engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:106
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'mixedinline';
--#
-- source: suite/ndb/t/ndb_blob_size.test:119
SELECT a, sha2(b,256), sha2(bm,256), sha2(bl,256), sha2(t,256), sha2(tm,256), sha2(tl,256), sha2(j,256) FROM test.mixedinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:121
DROP TABLE test.mixedinline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:124
CREATE TABLE test.withmaxparts(
                       a int primary key,
                       b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=20000,MAX_BLOB_PART_SIZE=1",
                       bm mediumblob comment "NDB_COLUMN=MAX_BLOB_PART_SIZE=1,BLOB_INLINE_SIZE=320",
                       bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=320",
                       t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=320,MAX_BLOB_PART_SIZE",
                       tm mediumtext comment "NDB_COLUMN=MAX_BLOB_PART_SIZE=0",
                       tl longtext comment "NDB_COLUMN=MAX_BLOB_PART_SIZE=1",
                       j json comment "NDB_COLUMN=BLOB_INLINE_SIZE=8192") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:135
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'withmaxparts';
--#
-- source: suite/ndb/t/ndb_blob_size.test:148
SELECT a, sha2(b,256), sha2(bm,256), sha2(bl,256), sha2(t,256), sha2(tm,256), sha2(tl,256), sha2(j,256) FROM test.withmaxparts;
--#
-- source: suite/ndb/t/ndb_blob_size.test:150
DROP TABLE test.withmaxparts;
--#
-- source: suite/ndb/t/ndb_blob_size.test:154
CREATE TABLE test.neglen(
                      a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=-20") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:157
CREATE TABLE test.badchar(
                      a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=ten") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:162
SELECT inline_size FROM ndbinfo.blobs WHERE table_name = 'neglen';
--#
-- source: suite/ndb/t/ndb_blob_size.test:163
SELECT inline_size FROM ndbinfo.blobs WHERE table_name = 'badchar';
--#
-- source: suite/ndb/t/ndb_blob_size.test:165
DROP TABLE test.neglen;
--#
-- source: suite/ndb/t/ndb_blob_size.test:166
DROP TABLE test.badchar;
--#
-- source: suite/ndb/t/ndb_blob_size.test:169
CREATE TABLE test.badlen(
                      a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=40000") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:175
CREATE TABLE test.maxlen(
                      a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=29981") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:181
CREATE TABLE test.maxlen(
                      a int primary key,
                      b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=29980") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:185
SELECT inline_size FROM ndbinfo.blobs WHERE table_name = 'maxlen';
--#
-- source: suite/ndb/t/ndb_blob_size.test:187
DROP TABLE test.maxlen;
--#
-- source: suite/ndb/t/ndb_blob_size.test:190
CREATE TABLE test.bigtiny(
                      a int primary key,
                      tb tinyblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=512") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:193
CREATE TABLE test.smalltiny(
                      a int primary key,
                      tb tinyblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=128") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:197
DROP TABLE test.bigtiny;
--#
-- source: suite/ndb/t/ndb_blob_size.test:198
DROP TABLE test.smalltiny;
--#
-- source: suite/ndb/t/ndb_blob_size.test:204
CREATE TABLE test.inline(
                        a int primary key,
                        b longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                        t longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=10",
                        j json comment "NDB_COLUMN=BLOB_INLINE_SIZE=10") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:211
SELECT inline_size, part_size FROM ndbinfo.blobs WHERE table_name = 'inline';
--#
-- source: suite/ndb/t/ndb_blob_size.test:214
ALTER TABLE test.inline
                        drop column b,
                        drop column t,
                        drop column j,
                        add column bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=512",
                        add column tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=512",
                        add column js json comment "NDB_COLUMN=BLOB_INLINE_SIZE=8192";
--#
-- source: suite/ndb/t/ndb_blob_size.test:223
SELECT inline_size FROM ndbinfo.blobs WHERE table_name = 'inline';
--#
-- source: suite/ndb/t/ndb_blob_size.test:262
INSERT INTO test.inline (a, b, t, j) VALUES (1,
                                            repeat(0x424C4F, 512),
                                            repeat(0x424C4F, 512),
                                            "{\"a\": \"42\"}");
--#
-- source: suite/ndb/t/ndb_blob_size.test:266
SELECT sha2(b,256), sha2(t,256), sha2(j,256) FROM test.inline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:329
UPDATE test.inline SET b = repeat(0x424C4F, 64) WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_blob_size.test:331
SELECT a, length(tb) FROM test.inline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:333
CREATE TABLE test.tiny (
                      a int primary key,
                      tb tinyblob) engine = ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:339
DROP TABLE test.tiny;
--#
-- source: suite/ndb/t/ndb_blob_size.test:340
DROP TABLE test.inline;
--#
-- source: suite/ndb/t/ndb_blob_size.test:346
CREATE TABLE test.withmaxparts(
                       a int primary key,
                       b blob comment "NDB_COLUMN=BLOB_INLINE_SIZE=20000,MAX_BLOB_PART_SIZE=1",
                       bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=320",
                       bl longblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=320",
                       t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=320",
                       tm mediumtext comment "irrelevant",
                       tl longtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=320",
                       j json comment "NDB_COLUMN=BLOB_INLINE_SIZE=8192") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:374
CREATE TABLE test.withmaxparts(
                       a int primary key,
                       b blob,
                       bm mediumblob comment "NDB_COLUMN=BLOB_INLINE_SIZE=6000,MAX_BLOB_PART_SIZE=1",
                       bl longblob,
                       t text comment "NDB_COLUMN=BLOB_INLINE_SIZE=10000,MAX_BLOB_PART_SIZE",
                       tm mediumtext comment "NDB_COLUMN=BLOB_INLINE_SIZE=3000",
                       tl longtext,
                       j json comment "irrelevant") engine=ndb;
--#
-- source: suite/ndb/t/ndb_blob_size.test:391
SELECT inline_size FROM ndbinfo.blobs WHERE table_name = 'withmaxparts';
--#
-- source: suite/ndb/t/ndb_block_ddl_during_upgrade.test:8
create table t1 (a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_block_ddl_during_upgrade.test:29
create table t2 (a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_block_ddl_during_upgrade.test:87
create table t1_innodb(a int) engine innodb;
--#
-- source: suite/ndb/t/ndb_block_ddl_during_upgrade.test:88
drop table t1_innodb;
--#
-- source: suite/ndb/t/ndb_bug13563280.test:10
create table t1 (a int, b text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_bug13563280.test:13
insert into t1 values (1,'xxx'),(2,'yyy'),(3,'zzz');
--#
-- source: suite/ndb/t/ndb_bug17624736.test:35
CREATE VIEW ndb_objects AS
  SELECT
    t.type_name as type,
     
    SUBSTRING_INDEX(i.fq_name, "/", -1) AS name
  FROM ndbinfo.dict_obj_info AS i
  JOIN ndbinfo.dict_obj_types AS t ON i.type = t.type_id;
--#
-- source: suite/ndb/t/ndb_bug17624736.test:44
select type,name from ndb_objects
where (type like '%Index%' or type like '%Foreign key def%')
and (name like '%t1%' or name like '%t2%')
order by name;
--#
-- source: suite/ndb/t/ndb_bug17624736.test:73
insert into t1 values (1,10),(2,20),(3,30),(4,40),(5,50);
--#
-- source: suite/ndb/t/ndb_bug17624736.test:74
insert into t2 values (1,10),(2,10),(3,30),(4,50),(5,50);
--#
-- source: suite/ndb/t/ndb_bug17624736.test:76
select * from t1 where b = 10 order by a;
--#
-- source: suite/ndb/t/ndb_bug17624736.test:77
select * from t2 where b = 10 order by a;
--#
-- source: suite/ndb/t/ndb_bug17624736.test:120
DROP VIEW ndb_objects;
--#
-- source: suite/ndb/t/ndb_bug17719439.test:21
create table t1(  pk1 INT NOT NULL PRIMARY KEY,
                  attr1 INT NOT NULL,
                  attr2 INT,
                  attr3 VARCHAR(1024)
) ENGINE = ndb;
--#
-- source: suite/ndb/t/ndb_bug17719439.test:38
select * from t1 order by pk1;
--#
-- source: suite/ndb/t/ndb_bug17812505.test:35
create procedure query_select_repeat (seconds int)
begin
  set @x=time_to_sec(current_time()) + seconds;
  repeat
    select counter1,counter2,counter3 from t1;
  until @x <= time_to_sec(current_time())
  end repeat;
end%

delimiter ;%
--enable_query_log




send call query_select_repeat(5);





connection default;
INSERT INTO t1 (counter1, counter2, counter3, counter4)
  VALUES (1,1,1,1);
INSERT INTO t1 (counter1, counter2, counter3, counter4)
  VALUES (2,2,2,2);
ALTER TABLE t1 DROP COLUMN counter4;
INSERT INTO t1 (counter1, counter2, counter3)
  VALUES (3,3,3);
ALTER TABLE t1 ADD COLUMN counter4 integer;
INSERT INTO t1 (counter1, counter2, counter3, counter4)
  VALUES (4,4,4,4);




connection j1;
--disable_query_log
--disable_result_log
reap;
--enable_result_log
--enable_query_log

drop procedure query_select_repeat;




connection default;
DROP TABLE t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:18
insert into t1(a,b,c1,c2) values
(0, 0, 0, 0),
(1, 1, 1, 1),
(2, 2, 2, 1),
(3, 3, 3, 3),
(4, 4, 4, 4),
(5, 5, 5, 5),
(6, 6, 6, 6),
(7, 7, 7, 7),
(8, 8, 8, 8),
(9, 9, 9, 9);
--#
-- source: suite/ndb/t/ndb_bug19390895.test:30
insert into t1 select a + 10,  b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:31
insert into t1 select a + 20,  b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:32
insert into t1 select a + 40,  b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:33
insert into t1 select a + 80,  b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:34
insert into t1 select a + 160, b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:35
insert into t1 select a + 320, b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:36
insert into t1 select a + 640, b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:37
insert into t1 select a + 1280, b, c1, c2 from t1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:39
explain
select * from t1 as x, t1 as y
 where y.b = x.a and y.c1 = x.c1 and y.c2 = x.c1;
--#
-- source: suite/ndb/t/ndb_bug19390895.test:43
select count(*) from t1 as x, t1 as y
 where y.b = x.a and y.c1 = x.c1 and y.c2 = x.c1;
--#
-- source: suite/ndb/t/ndb_bug22904640.test:4
CREATE TABLE t1 (a int, b int, c int, PRIMARY KEY(a,b))
  ENGINE = NDB
  PARTITION BY KEY (a);
--#
-- source: suite/ndb/t/ndb_bug22904640.test:8
insert into t1 values 
       (1,1,3),(1,2,3),(1,3,3),(1,4,3),(1,5,3),(1,6,3),
       (1,7,3),(1,8,3),(1,9,3),(1,10,3),(1,11,3),(1,12,3);
--#
-- source: suite/ndb/t/ndb_bug24444878.test:10
create table t1(
  a int primary key,
  b int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_bug26793.test:7
CREATE TABLE `test` (
`id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY ,
`t` VARCHAR( 10 ) NOT NULL
) ENGINE = ndbcluster;
--#
-- source: suite/ndb/t/ndb_bug26793.test:24
select count(*) from information_schema.tables union all select count(*) from information_schema.tables union all select count(*) from information_schema.tables;
--#
-- source: suite/ndb/t/ndb_bug26793.test:34
DROP TABLE `test`.`test`;
--#
-- source: suite/ndb/t/ndb_bug30573733.test:13
CREATE TABLE t (
  pk int NOT NULL,
  col_int int NOT NULL,
  PRIMARY KEY (`pk`)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bug30573733.test:19
INSERT INTO t VALUES
 (19, 4),                             
 (12, 36),                            
 (5, 47),                             
 (7, 23),                            
 (3, 7),                              
 (9, 16),                             
 (21, 48),                            
 (22, 10),                            
 (10, 27),                            
 (14, 17),                            
 (11, 4),                             
 (18, 6),                             
 (20, 39),                            
 (1, 32),                             
 (15, 49),                            
 (13, 18),                            
 (25, 21),                            
 (6, 6),                              
 (23, 3),                             
 (2, 16),                             
 (17, 13),                            
 (16, 0),                             
 (4, 2),                              
 (24, 23),                            
 (8, 7);
--#
-- source: suite/ndb/t/ndb_bug30573733.test:58
SELECT
STRAIGHT_JOIN count(*)
FROM 
  t AS t1, t AS t2, t as t3, t as t4
  JOIN t as t5 ON t5.pk = t4.col_int
;
--#
-- source: suite/ndb/t/ndb_bug30708263.test:3
CREATE TABLE e (
  pk int NOT NULL,
  col_int_unique int DEFAULT NULL,
  UNIQUE KEY ix1 (col_int_unique)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_bug30708263.test:9
INSERT INTO e values (1, 12), (5, 20), (11, 8), (16, 10);
--#
-- source: suite/ndb/t/ndb_bug30708263.test:12
table1.pk, table2.pk, table3.pk
FROM e AS table1
  LEFT JOIN e AS table2 ON table1.pk = table2.pk
  LEFT JOIN e AS table3 ON table2.col_int_unique = table3.col_int_unique;
--#
-- source: suite/ndb/t/ndb_bug30708263.test:31
DROP TABLE e;
--#
-- source: suite/ndb/t/ndb_bug31477.test:14
create table t1(a int primary key, b int, c int, unique(b)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_bug31477.test:15
insert into t1 values (2,2,2);
--#
-- source: suite/ndb/t/ndb_bug31477.test:16
insert into t1 values (3,3,3);
--#
-- source: suite/ndb/t/ndb_bug31477.test:17
insert into t1 values (4,4,4);
--#
-- source: suite/ndb/t/ndb_bug31477.test:25
update t1 set c = 2 where b = 1;
--#
-- source: suite/ndb/t/ndb_bug31477.test:34
create table t1(a int primary key, b int, c int, key(b)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_bug31477.test:63
update t1 set c = 10 where a = 1;
--#
-- source: suite/ndb/t/ndb_bug31477.test:64
update t1 set c = 20 where a = 1;
--#
-- source: suite/ndb/t/ndb_bug31477.test:65
update t1 set c = 30 where a = 1;
--#
-- source: suite/ndb/t/ndb_bug31477.test:68
select * from t1 where b >= 1 order by b;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:7
create table t1 (a int key) engine ndb;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:9
insert into t1 select a+1 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:10
insert into t1 select a+2 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:11
insert into t1 select a+4 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:12
insert into t1 select a+8 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:13
insert into t1 select a+16 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:14
insert into t1 select a+32 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:15
insert into t1 select a+64 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:16
insert into t1 select a+128 from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:30
delete from t1 where a in (1,7, 90, 100, 130);
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:43
delete from t1 where a=1000;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:54
delete from t1 where a in (1000, 1001, 1002, 1003, 1004);
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:60
select count(*) as "0(was deleted)" from t1 where a in (1,7, 90, 100, 130);
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:61
select count(*) as "0(never existed)" from t1 where a=1000;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:62
select count(*) as "0(never existed)" from t1
  where a in (1000, 1001, 1002, 1003, 1004);
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:64
select count(*) as "251(remaining)" from t1;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:65
select count(*) as "5(not deleted)" from t1 where a in (2, 3, 4, 5, 6);
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:72
create table t2 (
  a int primary key,
  b varchar(256) character set latin1)
engine ndb;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:91
select count(*) as "Has loaded 2000 rows" from t2;
--#
-- source: suite/ndb/t/ndb_bulk_delete.test:105
replace into t3 select * from t2;
--#
-- source: suite/ndb/t/ndb_column_properties.test:38
insert into t1 (b, b1, d,d1,f,f1) values
(1,1,"1","1","1","1"),
(2,2,"2","2","2","2"),
(3,3,"3","3","3","3");
--#
-- source: suite/ndb/t/ndb_column_properties.test:130
insert into t1 values(null,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21);
--#
-- source: suite/ndb/t/ndb_column_properties_compat.test:24
ALTER TABLE ACCOUNT_TYPE DROP `DESCRIPTION`;
--#
-- source: suite/ndb/t/ndb_config.test:77
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'Ndb_config_generation';
--#
-- source: suite/ndb/t/ndb_create_table.test:3
create table t1 (a int primary key)
engine NDB
comment='NDB_TABLE=NOLOGGING=1';
--#
-- source: suite/ndb/t/ndb_create_table.test:8
create table t1 (a int primary key)
engine NDB
comment='NDB_TABLE=NOLOGGING';
--#
-- source: suite/ndb/t/ndb_create_table.test:15
create table t1 (a int primary key)
engine NDB
comment='NDB_TABLE=NOLOGGING=1,NOLOGGING';
--#
-- source: suite/ndb/t/ndb_create_table.test:21
create table t1 (a int primary key)
engine NDB
comment='NDB_TABLE=NOLOGGING=a,NOLOGGING';
--#
-- source: suite/ndb/t/ndb_create_table.test:27
create table t1 (a int primary key)
engine NDB
comment='NDB_TABLE=NOLOGGING,NOLOGGINGa';
--#
-- source: suite/ndb/t/ndb_create_table.test:32
create table t1 (a int primary key,
                 b blob comment 'NDB_COLUMN=MAX_BLOB_PART_SIZE',
                 c blob)
engine NDB;
--#
-- source: suite/ndb/t/ndb_create_table.test:44
create table t1 (a int primary key) engine ndb;
--#
-- source: suite/ndb/t/ndb_cursor.test:8
create table t1 (
  a int not null primary key,
  b int not null
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_cursor.test:13
create table t2 (
  a int not null primary key,
  b int not null
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_cursor.test:18
insert into t1 values (1,10), (2,20), (3,30), (4, 40);
--#
-- source: suite/ndb/t/ndb_cursor.test:21
create procedure test_cursor ()
begin
  declare done int default 0;
  declare temp_a int;
  declare temp_b int;
  declare cur1 cursor for select a,b from t1;
  declare continue handler for sqlstate '02000' set done = 1;
  open cur1;
  repeat
    fetch cur1 into temp_a, temp_b;
    if not done then
      insert into t2 values (temp_a, temp_b);
    end if;
  until done end repeat;
  close cur1;
end;
//
delimiter ;//

select * from t2 order by a;
call test_cursor();
select * from t2 order by a;
drop procedure test_cursor;
drop table t1,t2;

--echo end of 5.1 tests
--#
-- source: suite/ndb/t/ndb_database.test:8
create table mysqltest.t1 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_database.test:25
create table `mysqltest.db`.t1 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_database.test:28
drop table `mysqltest.db`.t1;
--#
-- source: suite/ndb/t/ndb_database.test:41
create table newdb.t1 (a int primary key) engine=innodb;
--#
-- source: suite/ndb/t/ndb_database.test:56
create table newdb.t1 (a int primary key,
                       b1  blob,
                       b2  blob,
                       b3  blob,
                       b4  blob,
                       b5  blob,
                       b6  blob,
                       b7  blob,
                       b8  blob,
                       b9  blob,
                       b10 blob,
                       b11 blob,
                       b12 blob,
                       b13 blob,
                       b14 blob,
                       b15 blob,
                       b16 blob,
                       b17 blob,
                       b18 blob,
                       b19 blob,
                       b20 blob,
                       b21 blob,
                       b22 blob,
                       b23 blob,
                       b24 blob,
                       b25 blob,
                       b26 blob,
                       b27 blob,
                       b28 blob,
                       b29 blob) engine = ndb;
--#
-- source: suite/ndb/t/ndb_database.test:97
create table newdb.t1(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_database_lctn.test:17
CREATE TABLE t1(
  id INT PRIMARY KEY
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_dbug_tc_select.test:16
create table t1 (
  a int key,
  b int
) charset latin1 engine ndb;
--#
-- source: suite/ndb/t/ndb_dbug_tc_select.test:20
create table t2 (
  a int,
  b int,
  c int,
  d int,
  primary key(a,b),
  unique(d)
) charset latin1 engine ndb partition by key(a);
--#
-- source: suite/ndb/t/ndb_dbug_tc_select.test:47
explain select t2.c from t1,t2 where t1.a=50 and t2.a=t1.a and t2.b=t1.b;
--#
-- source: suite/ndb/t/ndb_dbug_tc_select.test:64
explain select t1.b from t1,t2 where t2.d=50 and t1.a=t2.a;
--#
-- source: suite/ndb/t/ndb_dbug_tc_select.test:85
create table t1 (
  a int,
  b int,
  primary key(a,b)
) charset latin1 engine ndb partition by key (a);
--#
-- source: suite/ndb/t/ndb_dbug_tc_select.test:90
create table t2 (
  a int,
  b int,
  c int,
  primary key(a,b)
) charset latin1 engine ndb partition by key (a);
--#
-- source: suite/ndb/t/ndb_dd_alter.test:62
CREATE TABLE test.t1 (
  a1 smallint NOT NULL,
  a2 int NOT NULL,
  a3 bigint NOT NULL,
  a4 char(10),
  a5 decimal(5,1),
  a6 time,
  a7 date,
  a8 datetime,
  a9 VARCHAR(255),
  a10 blob,
  PRIMARY KEY(a1)
) ENGINE=InnoDB;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:88
SELECT * FROM test.t1 ORDER BY a1;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:102
CREATE TABLE test.t1 (
  a1 smallint NOT NULL,
  a2 int NOT NULL,
  a3 bigint NOT NULL,
  a4 char(10),
  a5 decimal(5,1),
  a6 time,
  a7 date,
  a8 datetime,
  a9 VARCHAR(255),
  a10 blob,
  PRIMARY KEY(a1)
) ENGINE=MyISAM;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:184
SELECT TABLE_CATALOG, TABLE_SCHEMA, TABLE_NAME,
       PARTITION_NAME, PARTITION_ORDINAL_POSITION, TABLESPACE_NAME
FROM information_schema.partitions
WHERE table_name= 't1' AND partition_name = 'p0';
--#
-- source: suite/ndb/t/ndb_dd_alter.test:216
a8 = '07:04:00' where a1 = $1;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:221
SELECT a1,a2,a3,hex(a4), a5,a6,a7,a8 FROM test.t1 ORDER BY a1;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:223
ALTER TABLE test.t1 ADD a9 DATETIME, ADD a10 TINYTEXT, ADD a11 MEDIUMTEXT, ADD a12 LONGTEXT, ADD a13 TEXT, ADD a14 BLOB;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:243
a12 = 'LLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLLL', a13 = 'Text Field', 
      a14 = @d2 where a1 = $1;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:249
SELECT a1, a2,a3,hex(a4),a5,a6,a7,a8,a9,a10,a11,a12,a13 FROM test.t1 ORDER BY a1;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:312
ALTER TABLE test.t1 DROP a13;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:313
ALTER TABLE test.t1 DROP a12;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:314
ALTER TABLE test.t1 DROP a11;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:315
ALTER TABLE test.t1 DROP a10;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:316
ALTER TABLE test.t1 DROP a9;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:317
ALTER TABLE test.t1 DROP a8;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:318
ALTER TABLE test.t1 DROP a7;
--#
-- source: suite/ndb/t/ndb_dd_alter.test:319
ALTER TABLE test.t1 DROP a6;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:38
SELECT pk1, c2, c3,  hex(c4) FROM test.t1 ORDER BY pk1 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:75
CREATE TABLE test.t2
(pk1 MEDIUMINT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 VARCHAR(200) NOT NULL, c3 INT NOT NULL, c4 BIT NOT NULL)ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:89
CREATE TABLE test.t4 (c1 int not null auto_increment, data LONGBLOB, PRIMARY KEY(c1))ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:95
INSERT INTO test.t3 VALUES (NULL, repeat('a',1*1024));
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:96
INSERT INTO test.t3 VALUES (NULL, repeat('b',16*1024));
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:97
INSERT INTO test.t4 VALUES (NULL, repeat('a',1*1024));
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:98
INSERT INTO test.t4 VALUES (NULL, repeat('b',16*1024));
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:107
SELECT COUNT(*) FROM test.t2;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:109
SELECT pk1, c2, c3,  hex(c4) FROM test.t2 ORDER BY pk1 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:111
SELECT COUNT(*) FROM test.t3;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:113
SELECT LENGTH(data) FROM test.t3 WHERE c1 = 1;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:115
SELECT LENGTH(data) FROM test.t3 WHERE c1 = 2;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:117
SELECT COUNT(*) FROM test.t4;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:119
SELECT LENGTH(data) FROM test.t4 WHERE c1 = 1;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:121
SELECT LENGTH(data) FROM test.t4 WHERE c1 = 2;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:192
CREATE TABLE test.t4 (pk1 MEDIUMINT NOT NULL AUTO_INCREMENT, c2 VARCHAR(180) NOT NULL, c3 INT NOT NULL, c4 BIT NOT NULL, PRIMARY KEY(pk1,c3))ENGINE=NDB PARTITION BY HASH(c3) PARTITIONS 2;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:215
SELECT table_name, partition_name, partition_ordinal_position, partition_method, partition_expression FROM information_schema.partitions WHERE table_name= 't1';
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:218
SELECT table_name, partition_name, partition_ordinal_position, partition_method, partition_expression FROM information_schema.partitions WHERE table_name= 't2';
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:221
SELECT table_name, partition_name, partition_ordinal_position, partition_method, partition_expression, partition_description FROM information_schema.partitions WHERE table_name= 't3';
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:224
SELECT table_name, partition_name, partition_ordinal_position, partition_method, partition_expression FROM information_schema.partitions WHERE table_name= 't4';
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:227
SELECT table_name, partition_name, partition_ordinal_position, partition_method, partition_expression FROM information_schema.partitions WHERE table_name= 't5';
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:230
SELECT table_name, partition_name, partition_ordinal_position, partition_method, partition_expression, partition_description FROM information_schema.partitions WHERE table_name= 't6';
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:248
SELECT pk1, c2, c3,  hex(c4) FROM test.t1 ORDER BY c3 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:252
SELECT pk1, c2, c3,  hex(c4) FROM test.t2 ORDER BY c3 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:256
SELECT pk1, c2, c3,  hex(c4) FROM test.t3 ORDER BY c3 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:260
SELECT pk1, c2, c3,  hex(c4) FROM test.t4 ORDER BY c3 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:262
SELECT COUNT(*) FROM test.t5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:264
SELECT pk1, c2, c3,  hex(c4) FROM test.t5 ORDER BY c3 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:266
SELECT COUNT(*) FROM test.t6;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:268
SELECT pk1, c2, c3,  hex(c4) FROM test.t6 ORDER BY c3 LIMIT 5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:276
DROP TABLE test.t5;
--#
-- source: suite/ndb/t/ndb_dd_backuprestore.test:277
DROP TABLE test.t6;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:7
select count(*) from information_schema.columns;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:97
INSERT INTO t1 VALUES 
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),
(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),
(16,16,16),(17,17,17),(18,18,18),(19,19,19),(20,20,20),
(21,21,21),(22,22,22),(23,23,23),(24,24,24),(25,25,25),
(26,26,26),(27,27,27),(28,28,28),(29,29,29),(30,30,30),
(31,31,31),(32,32,32),(33,33,33),(34,34,34),(35,35,35),
(36,36,36),(37,37,37),(38,38,38),(39,39,39),(40,40,40),
(41,41,41),(42,42,42),(43,43,43),(44,44,44),(45,45,45),
(46,46,46),(47,47,47),(48,48,48),(49,49,49),(50,50,50),
(51,51,51),(52,52,52),(53,53,53),(54,54,54),(55,55,55),
(56,56,56),(57,57,57),(58,58,58),(59,59,59),(60,60,60),
(61,61,61),(62,62,62),(63,63,63),(64,64,64),(65,65,65),
(66,66,66),(67,67,67),(68,68,68),(69,69,69),(70,70,70),
(71,71,71),(72,72,72),(73,73,73),(74,74,74),(75,75,75),
(76,76,76),(77,77,77),(78,78,78),(79,79,79),(80,80,80),
(81,81,81),(82,82,82),(83,83,83),(84,84,84),(85,85,85),
(86,86,86),(87,87,87),(88,88,88),(89,89,89),(90,90,90),
(91,91,91),(92,92,92),(93,93,93),(94,94,94),(95,95,95),
(96,96,96),(97,97,97),(98,98,98),(99,99,99),(100,100,100),
(101,101,101),(102,102,102),(103,103,103),(104,104,104),(105,105,105),
(106,106,106),(107,107,107),(108,108,108),(109,109,109),(110,110,110),
(111,111,111),(112,112,112),(113,113,113),(114,114,114),(115,115,115),
(116,116,116),(117,117,117),(118,118,118),(119,119,119),(120,120,120),
(121,121,121),(122,122,122),(123,123,123),(124,124,124),(125,125,125),
(126,126,126),(127,127,127),(128,128,128),(129,129,129),(130,130,130),
(131,131,131),(132,132,132),(133,133,133),(134,134,134),(135,135,135),
(136,136,136),(137,137,137),(138,138,138),(139,139,139),(140,140,140),
(141,141,141),(142,142,142),(143,143,143),(144,144,144),(145,145,145),
(146,146,146),(147,147,147),(148,148,148),(149,149,149),(150,150,150),
(151,151,151),(152,152,152),(153,153,153),(154,154,154),(155,155,155),
(156,156,156),(157,157,157),(158,158,158),(159,159,159),(160,160,160),
(161,161,161),(162,162,162),(163,163,163),(164,164,164),(165,165,165),
(166,166,166),(167,167,167),(168,168,168),(169,169,169),(170,170,170),
(171,171,171),(172,172,172),(173,173,173),(174,174,174),(175,175,175),
(176,176,176),(177,177,177),(178,178,178),(179,179,179),(180,180,180),
(181,181,181),(182,182,182),(183,183,183),(184,184,184),(185,185,185),
(186,186,186),(187,187,187),(188,188,188),(189,189,189),(190,190,190),
(191,191,191),(192,192,192),(193,193,193),(194,194,194),(195,195,195),
(196,196,196),(197,197,197),(198,198,198),(199,199,199),(200,200,200),
(201,201,201),(202,202,202),(203,203,203),(204,204,204),(205,205,205),
(206,206,206),(207,207,207),(208,208,208),(209,209,209),(210,210,210),
(211,211,211),(212,212,212),(213,213,213),(214,214,214),(215,215,215),
(216,216,216),(217,217,217),(218,218,218),(219,219,219),(220,220,220),
(221,221,221),(222,222,222),(223,223,223),(224,224,224),(225,225,225),
(226,226,226),(227,227,227),(228,228,228),(229,229,229),(230,230,230),
(231,231,231),(232,232,232),(233,233,233),(234,234,234),(235,235,235),
(236,236,236),(237,237,237),(238,238,238),(239,239,239),(240,240,240),
(241,241,241),(242,242,242),(243,243,243),(244,244,244),(245,245,245),
(246,246,246),(247,247,247),(248,248,248),(249,249,249),(250,250,250),
(251,251,251),(252,252,252),(253,253,253),(254,254,254),(255,255,255),
(256,256,256),(257,257,257),(258,258,258),(259,259,259),(260,260,260),
(261,261,261),(262,262,262),(263,263,263),(264,264,264),(265,265,265),
(266,266,266),(267,267,267),(268,268,268),(269,269,269),(270,270,270),
(271,271,271),(272,272,272),(273,273,273),(274,274,274),(275,275,275),
(276,276,276),(277,277,277),(278,278,278),(279,279,279),(280,280,280),
(281,281,281),(282,282,282),(283,283,283),(284,284,284),(285,285,285),
(286,286,286),(287,287,287),(288,288,288),(289,289,289),(290,290,290),
(291,291,291),(292,292,292),(293,293,293),(294,294,294),(295,295,295),
(296,296,296),(297,297,297),(298,298,298),(299,299,299),(300,300,300),
(301,301,301),(302,302,302),(303,303,303),(304,304,304),(305,305,305),
(306,306,306),(307,307,307),(308,308,308),(309,309,309),(310,310,310),
(311,311,311),(312,312,312),(313,313,313),(314,314,314),(315,315,315),
(316,316,316),(317,317,317),(318,318,318),(319,319,319),(320,320,320),
(321,321,321),(322,322,322),(323,323,323),(324,324,324),(325,325,325),
(326,326,326),(327,327,327),(328,328,328),(329,329,329),(330,330,330),
(331,331,331),(332,332,332),(333,333,333),(334,334,334),(335,335,335),
(336,336,336),(337,337,337),(338,338,338),(339,339,339),(340,340,340),
(341,341,341),(342,342,342),(343,343,343),(344,344,344),(345,345,345),
(346,346,346),(347,347,347),(348,348,348),(349,349,349),(350,350,350),
(351,351,351),(352,352,352),(353,353,353),(354,354,354),(355,355,355),
(356,356,356),(357,357,357),(358,358,358),(359,359,359),(360,360,360),
(361,361,361),(362,362,362),(363,363,363),(364,364,364),(365,365,365),
(366,366,366),(367,367,367),(368,368,368),(369,369,369),(370,370,370),
(371,371,371),(372,372,372),(373,373,373),(374,374,374),(375,375,375),
(376,376,376),(377,377,377),(378,378,378),(379,379,379),(380,380,380),
(381,381,381),(382,382,382),(383,383,383),(384,384,384),(385,385,385),
(386,386,386),(387,387,387),(388,388,388),(389,389,389),(390,390,390),
(391,391,391),(392,392,392),(393,393,393),(394,394,394),(395,395,395),
(396,396,396),(397,397,397),(398,398,398),(399,399,399),(400,400,400),
(401,401,401),(402,402,402),(403,403,403),(404,404,404),(405,405,405),
(406,406,406),(407,407,407),(408,408,408),(409,409,409),(410,410,410),
(411,411,411),(412,412,412),(413,413,413),(414,414,414),(415,415,415),
(416,416,416),(417,417,417),(418,418,418),(419,419,419),(420,420,420),
(421,421,421),(422,422,422),(423,423,423),(424,424,424),(425,425,425),
(426,426,426),(427,427,427),(428,428,428),(429,429,429),(430,430,430),
(431,431,431),(432,432,432),(433,433,433),(434,434,434),(435,435,435),
(436,436,436),(437,437,437),(438,438,438),(439,439,439),(440,440,440),
(441,441,441),(442,442,442),(443,443,443),(444,444,444),(445,445,445),
(446,446,446),(447,447,447),(448,448,448),(449,449,449),(450,450,450),
(451,451,451),(452,452,452),(453,453,453),(454,454,454),(455,455,455),
(456,456,456),(457,457,457),(458,458,458),(459,459,459),(460,460,460),
(461,461,461),(462,462,462),(463,463,463),(464,464,464),(465,465,465),
(466,466,466),(467,467,467),(468,468,468),(469,469,469),(470,470,470),
(471,471,471),(472,472,472),(473,473,473),(474,474,474),(475,475,475),
(476,476,476),(477,477,477),(478,478,478),(479,479,479),(480,480,480),
(481,481,481),(482,482,482),(483,483,483),(484,484,484),(485,485,485),
(486,486,486),(487,487,487),(488,488,488),(489,489,489),(490,490,490),
(491,491,491),(492,492,492),(493,493,493),(494,494,494),(495,495,495),
(496,496,496),(497,497,497),(498,498,498),(499,499,499),(500, 500, 500);
--#
-- source: suite/ndb/t/ndb_dd_basic.test:209
SELECT table_name,
       SUM(table_rows),
       SUM(data_length),
       MAX(max_data_length),
       SUM(data_free)
FROM INFORMATION_SCHEMA.partitions
WHERE table_name='t1'
GROUP BY table_name;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:218
SELECT table_name, table_rows, data_length, max_data_length, data_free
FROM information_schema.tables
WHERE table_name='t1';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:238
CREATE LOGFILE GROUP lg2
ADD UNDOFILE 'x.dat'
INITIAL_SIZE 10 MB
ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:244
CREATE LOGFILE GROUP lg2
ADD UNDOFILE 'x.dat'
INITIAL_SIZE 10 M
ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:327
insert
into City (Name,CountryCode,District,Population)
values ('BeiJing','CN','Beijing',2000);
--#
-- source: suite/ndb/t/ndb_dd_basic.test:336
drop table City;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:353
INSERT INTO t1 VALUES (1,'1','1'), (2,'2','2'), (3,'3','3');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:355
UPDATE t1 SET b = '2' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:356
SELECT b FROM t1 WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:358
UPDATE t1 SET c = '2' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:361
UPDATE t1 SET b = '3' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:367
UPDATE t1 SET c = '3' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:370
UPDATE t1 SET b = '4' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:373
UPDATE t1 SET c = '4' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:378
UPDATE t1 SET b = '5' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:380
UPDATE t1 SET b = '6' WHERE b = '5';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:382
UPDATE t1 SET b = '7'WHERE c = '4';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:384
UPDATE t1 SET c = '5' WHERE a = 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:386
UPDATE t1 SET c = '6' WHERE b = '7';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:388
UPDATE t1 SET c = '7' WHERE c = '6';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:424
UPDATE t1 SET b = '7' WHERE c = '4';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:434
INSERT INTO t1 VALUES (3,'1','1');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:436
UPDATE t1 SET b = b + 2 WHERE A = 3;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:437
DELETE FROM t1 WHERE A = 3;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:438
INSERT INTO t1 VALUES (3,'0','0');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:440
SELECT * from t1 ORDER BY 1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:485
INSERT INTO t1 VALUES(1,@b1);
--#
-- source: suite/ndb/t/ndb_dd_basic.test:486
INSERT INTO t1 VALUES(2,@b2);
--#
-- source: suite/ndb/t/ndb_dd_basic.test:487
SELECT a,length(b),substr(b,1+2*900,2) FROM t1 WHERE a=1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:488
SELECT a,length(b),substr(b,1+2*9000,2) FROM t1 WHERE a=2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:489
UPDATE t1 SET b=@b2 WHERE a=1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:490
UPDATE t1 SET b=@b1 WHERE a=2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:491
SELECT a,length(b),substr(b,1+2*9000,2) FROM t1 WHERE a=1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:492
SELECT a,length(b),substr(b,1+2*900,2) FROM t1 WHERE a=2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:493
UPDATE t1 SET b=concat(b,b) WHERE a=1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:494
UPDATE t1 SET b=concat(b,b) WHERE a=2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:495
SELECT a,length(b),substr(b,1+4*9000,2) FROM t1 WHERE a=1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:496
SELECT a,length(b),substr(b,1+4*900,2) FROM t1 WHERE a=2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:528
insert into t1 values(0,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:529
insert into t1 values(1,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:530
insert into t1 values(2,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:531
insert into t1 values(3,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:532
insert into t1 values(4,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:533
insert into t1 values(5,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:534
insert into t1 values(6,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:535
insert into t1 values(7,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:536
insert into t1 values(8,'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:537
delete from t1 where a = 0;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:542
insert into t1 values (1, 'x');
--#
-- source: suite/ndb/t/ndb_dd_basic.test:571
select f1,f2 from t1 order by f2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:572
select f2 from t1 order by f2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:573
select f1,f2 from t1 order by f1;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:597
insert into t1 values(1, 1, 3);
--#
-- source: suite/ndb/t/ndb_dd_basic.test:598
insert into t1 values(2, 2, 3);
--#
-- source: suite/ndb/t/ndb_dd_basic.test:602
update t1 set c1 = 1 where id = 2;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:670
select tablespace_name, file_type, file_name
from information_schema.files
where engine = 'ndbcluster' and file_type = 'DATAFILE';
--#
-- source: suite/ndb/t/ndb_dd_basic.test:724
select file_name, initial_size
from information_schema.files
where file_type = 'UNDO LOG' and file_name like '%dat'
order by file_name;
--#
-- source: suite/ndb/t/ndb_dd_basic.test:730
select file_name, initial_size, extent_size, total_extents, free_extents
from information_schema.files
where file_type = 'DATAFILE'
order by file_name;
--#
-- source: suite/ndb/t/ndb_dd_ddl.test:105
CREATE TABLE mysqltest.t1
(pk1 INT NOT NULL PRIMARY KEY, b INT NOT NULL, c INT NOT NULL)
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_ddl.test:290
CREATE INDEX b_i on t1(b);
--#
-- source: suite/ndb/t/ndb_dd_ddl.test:291
CREATE INDEX bc_i on t1(b, c);
--#
-- source: suite/ndb/t/ndb_dd_debug.test:38
TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_debug.test:40
INSERT INTO t1 (pk) VALUES (1),(2),(3),(4),(5),(6),(7);
--#
-- source: suite/ndb/t/ndb_dd_debug.test:41
SELECT col17 FROM t1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:32
CREATE TABLE test.t2
(pk2 INT NOT NULL PRIMARY KEY, b2 INT NOT NULL, c2 INT NOT NULL)
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:40
INSERT INTO test.t1 VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),
(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),
(16,16,16),(17,17,17),(18,18,18),(19,19,19),(20,20,20),
(21,21,21),(22,22,22),(23,23,23),(24,24,24),(25,25,25),
(26,26,26),(27,27,27),(28,28,28),(29,29,29),(30,30,30),
(31,31,31),(32,32,32),(33,33,33),(34,34,34),(35,35,35),
(36,36,36),(37,37,37),(38,38,38),(39,39,39),(40,40,40),
(41,41,41),(42,42,42),(43,43,43),(44,44,44),(45,45,45),
(46,46,46),(47,47,47),(48,48,48),(49,49,49),(50,50,50),
(51,51,51),(52,52,52),(53,53,53),(54,54,54),(55,55,55),
(56,56,56),(57,57,57),(58,58,58),(59,59,59),(60,60,60),
(61,61,61),(62,62,62),(63,63,63),(64,64,64),(65,65,65),
(66,66,66),(67,67,67),(68,68,68),(69,69,69),(70,70,70),
(71,71,71),(72,72,72),(73,73,73),(74,74,74),(75,75,75);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:58
INSERT INTO test.t2 VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),
(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),
(16,16,16),(17,17,17),(18,18,18),(19,19,19),(20,20,20),
(21,21,21),(22,22,22),(23,23,23),(24,24,24),(25,25,25),
(26,26,26),(27,27,27),(28,28,28),(29,29,29),(30,30,30),
(31,31,31),(32,32,32),(33,33,33),(34,34,34),(35,35,35),
(36,36,36),(37,37,37),(38,38,38),(39,39,39),(40,40,40),
(41,41,41),(42,42,42),(43,43,43),(44,44,44),(45,45,45),
(46,46,46),(47,47,47),(48,48,48),(49,49,49),(50,50,50),
(51,51,51),(52,52,52),(53,53,53),(54,54,54),(55,55,55),
(56,56,56),(57,57,57),(58,58,58),(59,59,59),(60,60,60),
(61,61,61),(62,62,62),(63,63,63),(64,64,64),(65,65,65),
(66,66,66),(67,67,67),(68,68,68),(69,69,69),(70,70,70),
(71,71,71),(72,72,72),(73,73,73),(74,74,74),(75,75,75);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:78
SELECT COUNT(*) FROM test.t2 LEFT JOIN test.t1 ON pk2=pk1 WHERE b2 IN (4);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:79
SELECT * FROM test.t2 LEFT JOIN test.t1 ON pk2=pk1 WHERE b2 IN (4);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:80
SELECT COUNT(*) FROM test.t1 LEFT JOIN test.t2 ON pk1=pk2 WHERE b IN (4);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:81
SELECT COUNT(*) FROM test.t1 LEFT JOIN test.t2 ON b=b2 WHERE pk1 IN (75);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:82
SELECT b, c FROM test.t1 LEFT JOIN test.t2 ON pk1=pk2 ORDER BY b;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:88
DELETE FROM test.t1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:89
INSERT INTO test.t1 VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),
(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),
(16,16,16),(17,17,17),(18,18,18),(19,19,19),(20,20,20),
(21,21,21),(22,22,22),(23,23,23),(24,24,24),(25,25,25),
(26,26,26),(27,27,27),(28,28,28),(29,29,29),(30,30,30),
(31,31,31),(32,32,32),(33,33,33),(34,34,34),(35,35,35),
(36,36,36),(37,37,37),(38,38,38),(39,39,39),(40,40,40),
(41,41,41),(42,42,42),(43,43,43),(44,44,44),(45,45,45);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:103
SELECT COUNT(*) FROM test.t1 LEFT JOIN test.t2 ON b=b2;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:104
SELECT COUNT(*) FROM test.t1 RIGHT JOIN test.t2 ON b=b2;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:136
CREATE TABLE test.t2 (
 id INT unsigned NOT NULL DEFAULT 0,
 usr2_id INT unsigned NOT NULL DEFAULT 0,
 max INT unsigned NOT NULL DEFAULT 0,
 c_amount INT unsigned NOT NULL DEFAULT 0,
 d_max INT unsigned NOT NULL DEFAULT 0,
 d_num INT unsigned NOT NULL DEFAULT 0,
 orig_time INT unsigned NOT NULL DEFAULT 0,
 c_time INT unsigned NOT NULL DEFAULT 0,
 active ENUM ("no","yes") NOT NULL,
 PRIMARY KEY (id,usr2_id),
 INDEX id_idx (id),
 INDEX usr2_idx (usr2_id))
ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:151
INSERT INTO test.t1 VALUES (3,NULL,0,50),(3,NULL,0,200),(3,NULL,0,25),(3,NULL,0,84676),(3,NULL,0,235),(3,NULL,0,10),(3,NULL,0,3098),(3,NULL,0,2947),(3,NULL,0,8987),(3,NULL,0,8347654),(3,NULL,0,20398),(3,NULL,0,8976),(3,NULL,0,500),(3,NULL,0,198);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:156
SELECT test.t1.usr_id,test.t1.uniq_id,test.t1.increment,
test.t2.usr2_id,test.t2.c_amount,test.t2.max
FROM test.t1
LEFT JOIN test.t2 ON test.t2.id = test.t1.uniq_id
WHERE test.t1.uniq_id = 4
ORDER BY test.t2.c_amount;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:163
INSERT INTO test.t2 VALUES (2,3,3000,6000,0,0,746584,837484,'yes');
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:164
INSERT INTO test.t2 VALUES (4,3,3000,6000,0,0,746584,837484,'yes');
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:165
INSERT INTO test.t2 VALUES (7,3,1000,2000,0,0,746294,937484,'yes');
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:196
CREATE TABLE test.t2 (
  b1 smallint NOT NULL,
  b2 int NOT NULL,
  b3 bigint NOT NULL,
  b4 char(10),
  b5 decimal(5,1),
  b6 time,
  b7 date,
  b8 datetime,
  b9 VARCHAR(255),
  b10 blob,
  PRIMARY KEY(b1)
) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:229
SELECT * FROM test.t1 order by a1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:230
SELECT * FROM test.t2 order by b1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:231
SELECT COUNT(a1), a1, COUNT(a1)*a1 FROM test.t1 GROUP BY a1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:232
SELECT COUNT(a2), (a2+1), COUNT(a2)*(a2+0) FROM test.t1 GROUP BY a2;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:241
insert into test.t1 (a,b,c,d) values (1,'a','Jonas',1),(2,'b','Tomas',2),
(3,'c','Pekka',3),(4,'d','Martin',4),(5,'e','Stewart',5),(6,'f','Jeb',6),
(7,'g','Serge',7),(8,'h','Clavin',8);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:244
select distinct a from test.t1 group by b,a having a > 4 order by a desc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:245
select distinct a,c from test.t1 group by b,c,a having a > 2 order by a desc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:246
select distinct a from test.t1 group by b,a having a > 1 order by a asc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:247
select distinct a,c from test.t1 group by b,c,a having a > 3 order by a asc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:252
insert into test.t1 values('1'),('1'),('1'),('2'),('2'),('3'),('3');
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:253
select * from test.t1 where a >= '1' order by a;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:254
select distinct a from test.t1 order by a desc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:255
select distinct a from test.t1 where a >= '1' order by a desc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:256
select distinct a from test.t1 where a >= '1' order by a asc;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:261
CREATE TABLE test.t2 (infoID BIGINT, shipcode varchar(10)) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:263
INSERT INTO test.t1 (email, infoID, dateentered) VALUES
      ('test1@testdomain.com', 1, '2002-07-30 22:56:38'),
      ('test1@testdomain.com', 1, '2002-07-27 22:58:16'),
      ('test2@testdomain.com', 1, '2002-06-19 15:22:19'),
      ('test2@testdomain.com', 2, '2002-06-18 14:23:47'),
      ('test3@testdomain.com', 1, '2002-05-19 22:17:32');
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:270
INSERT INTO test.t2(infoID, shipcode) VALUES
      (1, 'Z001'),
      (2, 'R002');
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:274
SELECT DISTINCTROW email, shipcode FROM test.t1, test.t2 
WHERE t1.infoID=t2.infoID order by email, shipcode;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:281
SELECT DISTINCTROW email FROM test.t1 ORDER BY dateentered DESC;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:282
SELECT DISTINCTROW email, shipcode FROM test.t1, test.t2 
WHERE test.t1.infoID=test.t2.infoID ORDER BY dateentered DESC;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:286
DROP TABLE test.t1,test.t2;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:308
insert into t1 (b) values (10);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:311
insert into t1 (c) values (20);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:312
insert into t1 (b, c) values (10, 20);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:314
insert into t1 (d) values (repeat('0123456789', 3));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:315
insert into t1 (d) values (repeat('0123456789', 10));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:316
insert into t1 (b, d) values (10, repeat('0123456789',3));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:317
insert into t1 (b, d) values (10, repeat('0123456789',10));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:320
insert into t1 (c, d) values (20, repeat('0123456789',3));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:321
insert into t1 (c, d) values (20, repeat('0123456789',10));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:322
insert into t1 (b, c, d) values (10, 20, repeat('0123456789',3));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:323
insert into t1 (b, c, d) values (10, 20, repeat('0123456789',10));
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:330
update t1 set c = 10 where a in (1,2);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:331
select * from t1 where a in (1,2) order by a;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:334
update t1 set c = null where a in (1,2);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:338
update t1 set d = repeat('0123456789', 5) where a in (1,2);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:342
update t1 set c = null, d = repeat('0123456789', 10) where a in (3,4);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:343
select * from t1 where a in (3,4) order by a;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:346
update t1 set c = 20, d = null where a in (5,6,7,8);
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:347
select * from t1 where a in (5,6,7,8) order by a;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:350
update t1 set c = null, d = null where a > 8;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:351
select * from t1 where a > 8 order by a;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:354
update t1 set c = 20, d = '0123456789' where a > 8;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:369
update t1 set d = repeat('0123456789', 10) where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:370
update t1 set b = 20 where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:371
update t1 set d = NULL where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:379
select if (@old_var_used_bytes > @var_used_bytes, 'Yes', 'No')
       as 'Has var part memory usage decreased?';
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:384
update t1 set c = NULL where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:394
update t1 set b = 30 where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:396
update t1 set b = 45 where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:397
update t1 set d = repeat('0123456789', 5) where a = 1;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:406
select if (@old_var_used_bytes = @var_used_bytes, 'Yes', 'No')
       as 'Is var part memory usage unchanged?';
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:415
update t1 set c = 42 where a = 12;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:416
update t1 set d = repeat('0123456789', 5) where a = 12;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:417
update t1 set c = NULL where a = 12;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:418
update t1 set d = repeat('0123456789', 10) where a = 12;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:419
update t1 set c = 30 where a = 12;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:420
update t1 set d = repeat('0123456789', 2) where a = 12;
--#
-- source: suite/ndb/t/ndb_dd_disk2memory.test:427
select if (@old_var_used_bytes < @var_used_bytes, 'Yes', 'No')
       as 'Has var part memory usage increased?';
--#
-- source: suite/ndb/t/ndb_dd_dump.test:158
INSERT INTO t2 VALUES 
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5);
--#
-- source: suite/ndb/t/ndb_dd_dump.test:161
INSERT INTO t3 VALUES 
(1,1,1);
--#
-- source: suite/ndb/t/ndb_dd_dump.test:190
SELECT DISTINCT
  LOGFILE_GROUP_NAME,
  FILE_NAME,
  TOTAL_EXTENTS,
  INITIAL_SIZE,
  ENGINE
FROM INFORMATION_SCHEMA.FILES WHERE FILE_TYPE="UNDO LOG" AND ENGINE="NDBCLUSTER"
ORDER BY FILE_NAME;
--#
-- source: suite/ndb/t/ndb_dd_dump.test:199
SELECT DISTINCT
  TABLESPACE_NAME,
  LOGFILE_GROUP_NAME, 
  FILE_NAME,
  EXTENT_SIZE,
  INITIAL_SIZE,
  ENGINE
FROM INFORMATION_SCHEMA.FILES WHERE FILE_TYPE="DATAFILE" ORDER BY FILE_NAME;
--#
-- source: suite/ndb/t/ndb_dd_dump.test:245
SELECT * FROM test.t order by a;
--#
-- source: suite/ndb/t/ndb_dd_dump.test:253
SELECT count(*) FROM test.t;
--#
-- source: suite/ndb/t/ndb_dd_initial_lg.test:9
select (reserved > @undo_buffer_pages), (used>reserved) from ndbinfo.resources
  where resource_name = 'TRANSACTION_MEMORY'
    order by node_id;
--#
-- source: suite/ndb/t/ndb_dd_initial_lg.test:25
insert into t1 values
 (1, "initial log file test");
--#
-- source: suite/ndb/t/ndb_dd_schema_distribution.test:172
INSERT INTO t1 VALUES(1,'Omar Comin');
--#
-- source: suite/ndb/t/ndb_dd_schema_distribution.test:179
INSERT INTO t2 VALUES(2,'Harry - yer a wizard');
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:66
INSERT INTO test.t1 VALUES (1,'111111','aaaaaaaa');
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:67
INSERT INTO test.t1 VALUES (2,'222222','bbbbbbbb');
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:69
INSERT INTO test.t2(a1,a2,a3) SELECT * FROM test.t1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:70
SELECT * FROM test.t2 ORDER BY a1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:72
DROP TABLE test.t1, test.t2;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:123
INSERT INTO test.t1 VALUES (1,@vc1,@d1);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:124
INSERT INTO test.t1 VALUES (2,@vc2,@b1);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:125
INSERT INTO test.t1 VALUES (3,@vc3,@d2);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:126
INSERT INTO test.t1 VALUES (4,@vc4,@b2);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:128
SELECT a1,length(a2),substr(a2,180,2),length(a3),substr(a3,1+3*900,3)
 FROM test.t1 WHERE a1=1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:130
SELECT a1,length(a2),substr(a2,480,2),length(a3),substr(a3,1+2*900,3)
 FROM test.t1 where a1=2;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:134
SELECT a1,length(a2),substr(a2,180,2),length(a3),substr(a3,1+3*900,3)
 FROM test.t2 WHERE a1=1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:136
SELECT a1,length(a2),substr(a2,480,2),length(a3),substr(a3,1+2*900,3)
 FROM test.t2 where a1=2;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:159
select length(@vc1),length(@vc2),length(@vc3),length(@vc4),length(@vc5) 
from dual;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:161
select length(@bb1),length(@bb2),length(@bb3),length(@bb4),length(@bb5) 
from dual;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:169
INSERT INTO test.t1 VALUES (1,@vc1,@bb1);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:170
INSERT INTO test.t1 VALUES (2,@vc2,@bb2);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:171
INSERT INTO test.t1 VALUES (3,@vc3,@bb3);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:172
INSERT INTO test.t1 VALUES (4,@vc4,@bb4);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:173
INSERT INTO test.t1 VALUES (5,@vc5,@bb5);
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:175
UPDATE test.t1 SET a2=@vc5, a3=@bb5 WHERE a1=1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:176
SELECT a1,length(a2),substr(a2,4998,2),length(a3),substr(a3,49997,3)
 FROM test.t1 WHERE a1=1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:179
UPDATE test.t1 SET a2=@vc4, a3=@bb4 WHERE a1=2;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:180
SELECT a1,length(a2),substr(a2,3998,2),length(a3),substr(a3,39997,3)
 FROM test.t1 WHERE a1=2;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:183
UPDATE test.t1 SET a2=@vc2, a3=@bb2 WHERE a1=3;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:184
SELECT a1,length(a2),substr(a2,498,2),length(a3),substr(a3,3997,3)
 FROM test.t1 WHERE a1=3;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:187
UPDATE test.t1 SET a2=@vc3, a3=@bb3 WHERE a1=4;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:188
SELECT a1,length(a2),substr(a2,998,2),length(a3),substr(a3,9997,3)
 FROM test.t1 WHERE a1=4;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:191
UPDATE test.t1 SET a2=@vc1, a3=@bb1 WHERE a1=5;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:192
SELECT a1,length(a2),substr(a2,198,2),length(a3),substr(a3,1997,3)
 FROM test.t1 WHERE a1=5;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:195
DELETE FROM test.t1 where a1=5;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:196
SELECT count(*) from test.t1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:197
DELETE FROM test.t1 where a1=4;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:199
DELETE FROM test.t1 where a1=3;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:201
DELETE FROM test.t1 where a1=2;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:203
DELETE FROM test.t1 where a1=1;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:214
CREATE TABLE test.t1 (a1 int NOT NULL PRIMARY KEY, a2 VARCHAR(256), a3 BLOB)
 TABLESPACE ts1 STORAGE DISK  ENGINE=NDB//
 CREATE PROCEDURE test.sp1()
 BEGIN
 INSERT INTO test.t1 values (1,'111111','aaaaaaaa');
 END//
delimiter ;//

 CALL test.sp1();
 SELECT * FROM test.t1;

delimiter;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:226
CREATE PROCEDURE test.sp2(n INT, vc VARCHAR(256), blb BLOB)
 BEGIN
 UPDATE test.t1 SET a2=vc, a3=blb where a1=n;
 END//
delimiter ;//

 CALL test.sp2(1,'222222','bbbbbbbb');
 SELECT * FROM test.t1;

 DELETE FROM test.t1;
 DROP PROCEDURE test.sp1;
 DROP PROCEDURE test.sp2;
 DROP TABLE test.t1;



--echo *****
--echo ***** Create function that operate on disk based tables
--echo *****

 CREATE TABLE test.t1 (a1 int NOT NULL PRIMARY KEY, a2 VARCHAR(256), a3 BLOB)
 TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
 let $1=100;
 disable_query_log;
 while ($1)
 {
  eval insert into test.t1 values($1, "aaaaa$1", "bbbbb$1");
  dec $1;
 }
 enable_query_log;

 delimiter;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:258
CREATE FUNCTION test.fn1(n INT) RETURNS INT
 BEGIN
 DECLARE v INT;
 SELECT a1 INTO v FROM test.t1 WHERE a1=n;
 RETURN v;
 END//
 delimiter ;//

delimiter;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:267
CREATE FUNCTION test.fn2(n INT, blb BLOB) RETURNS BLOB
 BEGIN
 DECLARE vv BLOB;
 UPDATE test.t1 SET a3=blb where a1=n;
 SELECT a3 INTO vv FROM test.t1 WHERE a1=n;
 RETURN vv;
 END//
 delimiter ;//

 SELECT test.fn1(10) FROM DUAL;
 SELECT test.fn2(50, 'new BLOB content') FROM DUAL;

 DELETE FROM test.t1;
 DROP FUNCTION test.fn1;
 DROP FUNCTION test.fn2;
 DROP TABLE test.t1;


--echo *****
--echo ***** Create triggers that operate on disk based tables
--echo *****

 CREATE TABLE test.t1 (a1 int NOT NULL PRIMARY KEY, a2 VARCHAR(256), a3 BLOB)
 TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
 
 delimiter;
--#
-- source: suite/ndb/t/ndb_dd_sql_features.test:293
CREATE TRIGGER test.trg1 BEFORE INSERT ON test.t1 FOR EACH ROW 
 BEGIN 
  if isnull(new.a2) then
    set new.a2:= 'trg1 works on a2 field';
  end if;
  if isnull(new.a3) then
    set new.a3:= 'trg1 works on a3 field';
  end if;
 end//
 insert into test.t1 (a1) values (1)//
 insert into test.t1 (a1,a2) values (2, 'ccccccc')//
 select * from test.t1 order by a1//
 delimiter ;//
 
 DELETE FROM test.t1;
 DROP TRIGGER test.trg1;
 DROP TABLE test.t1;


--echo *****
--echo ***** Create, update views that operate on disk based tables
--echo *****


 CREATE TABLE test.t1 (a1 int NOT NULL PRIMARY KEY, a2 VARCHAR(256), a3 BLOB)
 TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
 let $1=10;
 disable_query_log;
 while ($1)
 {
  eval insert into test.t1 values($1, "aaaaa$1", "bbbbb$1");
  dec $1;
 }
 enable_query_log; 
 CREATE VIEW test.v1 AS SELECT * FROM test.t1;
 SELECT * FROM test.v1 order by a1;
 CHECK TABLE test.v1, test.t1;

 UPDATE test.v1 SET a2='zzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz' WHERE a1=5;
 SELECT * FROM test.v1 order by a1;

 DROP VIEW test.v1;
 DELETE FROM test.t1;
 DROP TABLE test.t1;


--echo *****
--echo ***** Create and use disk based table that use auto inc
--echo *****

 CREATE TABLE test.t1 (a1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
                       a2 VARCHAR(256), a3 BLOB) 
                       TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
 let $1=10;
 disable_query_log;
 while ($1)
 {
  eval insert into test.t1 values(NULL, "aaaaa$1", "bbbbb$1");
  dec $1;
 }
 enable_query_log; 
 SELECT * FROM test.t1 ORDER BY a1;
 DELETE FROM test.t1;
 DROP TABLE test.t1;



--echo *****
--echo ***** Create test that use transaction (commit, rollback)
--echo *****

 SET AUTOCOMMIT=0;
 CREATE TABLE test.t1 (a1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
                       a2 VARCHAR(256), a3 BLOB) 
                       TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;

 INSERT INTO test.t1 VALUES(NULL, "aaaaa1", "bbbbb1");
 COMMIT; 
 SELECT * FROM test.t1 ORDER BY a1;
 INSERT INTO test.t1 VALUES(NULL, "aaaaa2", "bbbbb2");
 ROLLBACK; 
 SELECT * FROM test.t1 ORDER BY a1;

 DELETE FROM test.t1;
 DROP TABLE test.t1;
 SET AUTOCOMMIT=1;



 CREATE TABLE test.t1 (a1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
                       a2 VARCHAR(256), a3 BLOB) 
                       TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;

 START TRANSACTION;
 INSERT INTO test.t1 VALUES(NULL, "aaaaa1", "bbbbb1");
 COMMIT;
 SELECT * FROM test.t1 ORDER BY a1;

 START TRANSACTION;
 INSERT INTO test.t1 VALUES(NULL, "aaaaa2", "bbbbb2");
 ROLLBACK; 
 SELECT * FROM test.t1 ORDER BY a1;

 DELETE FROM test.t1;
 DROP TABLE test.t1;


--echo *****
--echo ***** Create test that uses locks
--echo *****

 connect (con1,localhost,root,,);
 connect (con2,localhost,root,,);


--disable_warnings
 drop table if exists test.t1;
 CREATE TABLE test.t1 (a1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, 
                       a2 VARCHAR(256), a3 BLOB) 
                       TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
--enable_warnings

 LOCK TABLES test.t1 write;
 INSERT INTO test.t1 VALUES(NULL, "aaaaa1", "bbbbb1");
 INSERT INTO test.t1 VALUES(NULL, "aaaaa2", "bbbbb2");
 SELECT * FROM test.t1 ORDER BY a1;
 
 connection con2;
 SELECT * FROM test.t1 ORDER BY a1;
 INSERT INTO test.t1 VALUES(NULL, "aaaaa3", "bbbbb3");  
 
 connection con1;
 UNLOCK TABLES;

 connection con2;
 INSERT INTO test.t1 VALUES(NULL, "aaaaa3", "bbbbb3"); 
 SELECT * FROM test.t1 ORDER BY a1;
 DELETE FROM test.t1;
 DROP TABLE test.t1;

 


--echo *****
--echo ***** Create large disk base table, do random queries, check cache hits
--echo *****

set @vc1 = repeat('a', 200);
SELECT @vc1 FROM DUAL; 
set @vc2 = repeat('b', 500);
set @vc3 = repeat('b', 998);


set @x0 = '01234567012345670123456701234567';
set @x0 = concat(@x0,@x0,@x0,@x0,@x0,@x0,@x0,@x0);


set @b1 = 'b1';
set @b1 = concat(@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1);
set @b1 = concat(@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1);
set @b1 = concat(@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1,@b1);
set @b1 = concat(@b1,@x0);

set @d1 = 'dd1';
set @d1 = concat(@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1);
set @d1 = concat(@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1);
set @d1 = concat(@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1,@d1);


set @b2 = 'b2';
set @b2 = concat(@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2);
set @b2 = concat(@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2);
set @b2 = concat(@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2);
set @b2 = concat(@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2,@b2);

set @d2 = 'dd2';
set @d2 = concat(@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2);
set @d2 = concat(@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2);
set @d2 = concat(@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2);
set @d2 = concat(@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2,@d2);

select length(@x0),length(@b1),length(@d1) from dual;
select length(@x0),length(@b2),length(@d2) from dual;

 CREATE TABLE test.t1 (a1 int NOT NULL PRIMARY KEY, a2 VARCHAR(1000), a3 BLOB)
 TABLESPACE ts1 STORAGE DISK  ENGINE=NDB
 COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
 
 INSERT INTO test.t1 values(1,@vc1,@d1);
 INSERT INTO test.t1 values(2,@vc2,@d2);
 --replace_column 10 
 explain SELECT * from test.t1 WHERE a1 = 1;

 SELECT a1,length(a2),substr(a2,1+2*900,2),length(a3),substr(a3,1+3*900,3)
 FROM test.t1 WHERE a1=1 ORDER BY a1;
 SELECT a1,length(a2),substr(a2,1+2*9000,2),length(a3),substr(a3,1+3*9000,3)
 FROM test.t1 where a1=2 ORDER BY a1;

 UPDATE test.t1 set a2=@vc2,a3=@d2 where a1=1;
 UPDATE test.t1 set a2=@vc1,a3=@d1 where a1=2;

 SELECT a1,length(a2),substr(a2,1+2*9000,2),length(a3),substr(a3,1+3*9000,3)
 FROM test.t1 where a1=1;
 SELECT a1,length(a2),substr(a2,1+2*900,2),length(a3),substr(a3,1+3*900,3)
 FROM test.t1 where a1=2;

 DELETE FROM test.t1;
 DROP TABLE test.t1;



--echo *****
--echo ***** Create test that uses COUNT(), SUM(), MAX(), MIN(), NOW(), 
--echo ***** USER(), TRUNCATE
--echo *****

 CREATE TABLE test.t1 (a1 int NOT NULL PRIMARY KEY, a2 VARCHAR(256),
                       a3 BLOB, a4 DATE, a5 CHAR(250))
 TABLESPACE ts1 STORAGE DISK  ENGINE=NDB;
 let $1=100;
 disable_query_log;
 while ($1)
 {
  eval insert into test.t1 values($1, "aaaaaaaaaaaaaaaa$1", 
            "bbbbbbbbbbbbbbbbbb$1", '2006-06-20' , USER());
  dec $1;
 }
 enable_query_log;

 SELECT COUNT(*) from test.t1;
 SELECT SUM(a1) from test.t1;
 SELECT MIN(a1) from test.t1;
 SELECT MAX(a1) from test.t1;
 SELECT a5 from test.t1 where a1=50;


 SELECT * from test.t1 order by a1;

 DROP TABLE test.t1;

 ALTER TABLESPACE ts1
 DROP DATAFILE './table_space1/datafile.dat';
 DROP TABLESPACE ts1;

 ALTER TABLESPACE ts2
 DROP DATAFILE './table_space2/datafile.dat';
 DROP TABLESPACE ts2;

 DROP LOGFILE GROUP lg
 ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_ddl_dml.test:22
create table child(a int, b int, primary key(a,b), key(b)) engine=ndb
comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_ddl_dml.test:46
explain
  select straight_join count(*)
  from parent join child
  on child.a = parent.a and child.b = parent.b
  where parent.b > 5;
--#
-- source: suite/ndb/t/ndb_ddl_dml.test:53
explain
  select straight_join count(*)
  from parent join child
  on child.a = parent.a 
  where parent.b > 5;
--#
-- source: suite/ndb/t/ndb_ddl_dml.test:60
explain
  select straight_join count(*)
  from parent join child
  on child.b = parent.b 
  where parent.b > 5;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:26
create table t1 ( a int ) engine = ndb;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:54
create table t1 ( a int primary key) engine = ndb;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:111
create table t1 ( a int primary key, b int) engine = ndb;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:115
insert into t1 values(1, 1);
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:119
create index ind_b on t1(b) algorithm=inplace;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:139
create table t1 ( a int primary key, b int, index ind_b (b)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:147
drop index ind_b on t1;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:172
create table testdb.t1 (a int) engine = ndb;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:176
insert into testdb.t1 values(1);
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:207
create table t1 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_ddl_open_trans.test:248
select column_name from information_schema.columns where table_name='t1';
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:3
CREATE TABLE t1 (i INT, j DOUBLE DEFAULT (i*i)) ENGINE = ndbcluster ;
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:6
CREATE TABLE t1 (i INT) ENGINE = ndbcluster ;
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:10
alter table t1 add column k double DEFAULT (SQRT(z));
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:13
CREATE TABLE t1(
  pk INT PRIMARY KEY,
  lit INT DEFAULT 7,
  expr INT DEFAULT (pk),
  lit_expr INT DEFAULT (7)
  ) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:20
SELECT COLUMN_NAME, COLUMN_DEFAULT, DATA_TYPE, EXTRA, GENERATION_EXPRESSION
  FROM information_schema.COLUMNS WHERE TABLE_NAME= "t1"
  ORDER BY ORDINAL_POSITION;
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:26
SELECT
  fq_name, column_id, name, column_type, default_value, nullable
  FROM ndbinfo.dictionary_columns dc
  JOIN ndbinfo.dict_obj_info doi
  ON dc.table_id = doi.id
  WHERE doi.fq_name = 'test/def/t1'
  ORDER BY column_id;
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:39
CREATE TABLE t1(pk INT PRIMARY KEY, x INT DEFAULT 7 DEFAULT (pk))
  ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_default_as_expr.test:43
CREATE TABLE t1(pk INT PRIMARY KEY, x INT DEFAULT (pk) DEFAULT 7)
  ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_delete_disconnect.test:13
insert into t1 values
        (1,1),
        (2,2),
        (3,3),
        (4,4),
        (5,5),
        (6,6),
        (7,7),
        (8,8);
--#
-- source: suite/ndb/t/ndb_delete_disconnect.test:32
delete from t1 where a > 5;
--#
-- source: suite/ndb/t/ndb_desc_blob.test:15
CREATE TABLE test.t1 (a int primary key, b tinyblob)engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_desc_blob.test:23
CREATE TABLE test.t2 (a int primary key, b tinyblob, c mediumblob,
d blob, e longblob,f tinytext, g text, h mediumtext, i longtext)
engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:17
create table test.t1 (a int auto_increment primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:18
create table test.t2 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:24
insert into test.t1 (b) values (888);
--#
-- source: suite/ndb/t/ndb_desc_extra.test:31
insert into test.t1 (a,b) values (12345, 888);
--#
-- source: suite/ndb/t/ndb_desc_extra.test:53
create table test.t1 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:64
drop table test.t2;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:69
create table test.t3 (a int auto_increment primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:75
insert into test.t3 (b) values (1);
--#
-- source: suite/ndb/t/ndb_desc_extra.test:76
select * from test.t3 order by a;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:82
insert into test.t3 (b) values (1), (1), (1), (1), (1), (1), (1);
--#
-- source: suite/ndb/t/ndb_desc_extra.test:96
drop table test.t3;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:124
create table test.user_tab(a int primary key, b varchar(50) default 'Hello', c blob, d json) engine=ndb;
--#
-- source: suite/ndb/t/ndb_desc_extra.test:136
drop table test.user_tab;
--#
-- source: suite/ndb/t/ndb_disconnect.test:21
create table test.t1(i int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_discover_db.test:19
create table alter_db1.t1 (a int);
--#
-- source: suite/ndb/t/ndb_discover_db.test:23
create table drop_db2.t1(a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_discover_db.test:25
create table drop_db3.t1(a int);
--#
-- source: suite/ndb/t/ndb_discover_db.test:28
create table restore_db1.t1(a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_discover_db.test:30
create table restore_db2.t1(a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_discover_db.test:32
create table restore_db3.t1(a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_discover_db.test:61
create table create_db.t1(a int) engine ndb;
--#
-- source: suite/ndb/t/ndb_discover_db.test:62
create table create_db.t2(a int);
--#
-- source: suite/ndb/t/ndb_discover_db.test:143
drop table create_db.t2;
--#
-- source: suite/ndb/t/ndb_discover_db.test:145
drop table drop_db3.t1;
--#
-- source: suite/ndb/t/ndb_encrypted_backup.test:144
/ndb_mgm: .Warning. Using a password on the command line interface can be insecure.*\n//;
--#
-- source: suite/ndb/t/ndb_endian.test:34
create table t1_innodb (
  t1 tinyint,
  t1u tinyint unsigned,
  s1 smallint,
  s1u smallint unsigned,
  m1 mediumint,
  m1u mediumint unsigned,
  i1 int,
  i1u int unsigned,
  b1 bigint,
  b1u bigint unsigned,
  f1 float,
  d1 double,
  dec1 decimal(10,4),
  dec2 decimal(10,2)
) engine=innodb;
--#
-- source: suite/ndb/t/ndb_endian.test:51
insert into t1_innodb values (1,1,1,1,1,1,1,1,1,1,
                              1234.5678, 9876.21,
			      1234.5678, 9876.21);
--#
-- source: suite/ndb/t/ndb_endian.test:55
create table t1 (
  t1 tinyint,
  t1u tinyint unsigned,
  s1 smallint,
  s1u smallint unsigned,
  m1 mediumint,
  m1u mediumint unsigned,
  i1 int,
  i1u int unsigned,
  b1 bigint,
  b1u bigint unsigned,
  f1 float,
  d1 double,
  dec1 decimal(10,4),
  dec2 decimal(10,2)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_endian.test:72
insert into t1 values (1,1,1,1,1,1,1,1,1,1,
                       1234.5678, 9876.21,
                       1234.5678, 9876.21);
--#
-- source: suite/ndb/t/ndb_endian.test:81
create index ix on t1(t1,t1u);
--#
-- source: suite/ndb/t/ndb_endian.test:83
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.t1 = t2.t1 and t3.t1u = t1.t1u;
--#
-- source: suite/ndb/t/ndb_endian.test:92
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.t1u = t2.t1u and t3.t1 = t1.t1;
--#
-- source: suite/ndb/t/ndb_endian.test:104
create index ix on t1(s1,s1u);
--#
-- source: suite/ndb/t/ndb_endian.test:106
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.s1 = t2.s1 and t3.s1u = t1.s1u;
--#
-- source: suite/ndb/t/ndb_endian.test:115
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.s1u = t2.s1u and t3.s1 = t1.s1;
--#
-- source: suite/ndb/t/ndb_endian.test:127
create index ix on t1(m1,m1u);
--#
-- source: suite/ndb/t/ndb_endian.test:129
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.m1 = t2.m1 and t3.m1u = t1.m1u;
--#
-- source: suite/ndb/t/ndb_endian.test:138
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.m1u = t2.m1u and t3.m1 = t1.m1;
--#
-- source: suite/ndb/t/ndb_endian.test:150
create index ix on t1(i1,i1u);
--#
-- source: suite/ndb/t/ndb_endian.test:152
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.i1 = t2.i1 and t3.i1u = t1.i1u;
--#
-- source: suite/ndb/t/ndb_endian.test:161
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.i1u = t2.i1u and t3.i1 = t1.i1;
--#
-- source: suite/ndb/t/ndb_endian.test:173
create index ix on t1(b1,b1u);
--#
-- source: suite/ndb/t/ndb_endian.test:175
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.b1 = t2.b1 and t3.b1u = t1.b1u;
--#
-- source: suite/ndb/t/ndb_endian.test:184
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.b1u = t2.b1u and t3.b1 = t1.b1;
--#
-- source: suite/ndb/t/ndb_endian.test:196
create index ix on t1(f1,d1);
--#
-- source: suite/ndb/t/ndb_endian.test:198
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.f1 = t2.f1 and t3.d1 = t1.d1;
--#
-- source: suite/ndb/t/ndb_endian.test:207
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.d1 = t2.d1 and t3.f1 = t1.f1;
--#
-- source: suite/ndb/t/ndb_endian.test:219
create index ix on t1(dec1,dec2);
--#
-- source: suite/ndb/t/ndb_endian.test:221
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.dec1 = t2.dec1 and t3.dec2 = t1.dec2;
--#
-- source: suite/ndb/t/ndb_endian.test:230
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.dec2 = t2.dec2 and t3.dec1 = t1.dec1;
--#
-- source: suite/ndb/t/ndb_endian.test:249
create table t1_innodb (
  c1 char,
  c2 char(16),
  vc1 varchar(32),
  vc2 varchar(512)
) engine=innodb;
--#
-- source: suite/ndb/t/ndb_endian.test:256
insert into t1_innodb values ('a', 'abc....xyz', 'abcdefgd12434545...xyc',
  'A long varchar, not that long really...');
--#
-- source: suite/ndb/t/ndb_endian.test:260
create table t1 (
  c1 char,
  c2 char(16),
  vc1 varchar(32),
  vc2 varchar(512)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_endian.test:267
insert into t1 values ('a', 'abc....xyz', 'abcdefgd12434545...xyc',
  'A long varchar, not that long really...');
--#
-- source: suite/ndb/t/ndb_endian.test:271
create index ix on t1(c1,c2);
--#
-- source: suite/ndb/t/ndb_endian.test:273
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.c1 = t2.c1 and t3.c2 = t1.c2;
--#
-- source: suite/ndb/t/ndb_endian.test:282
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.c2 = t2.c2 and t3.c1 = t1.c1;
--#
-- source: suite/ndb/t/ndb_endian.test:294
create index ix on t1(vc1,vc2);
--#
-- source: suite/ndb/t/ndb_endian.test:296
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.vc1 = t2.vc1 and t3.vc2 = t1.vc2;
--#
-- source: suite/ndb/t/ndb_endian.test:305
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.vc2 = t2.vc2 and t3.vc1 = t1.vc1;
--#
-- source: suite/ndb/t/ndb_endian.test:324
create table t1_innodb (
  y1 year,
  y2 year(4),
  d1 date,
  d2 date,
  t1 time,
  t2 time(0),
  t3 time(6),
  dt1 datetime,
  dt2 datetime(0),
  dt3 datetime(6),
  ts1 timestamp,
  ts2 timestamp(0),
  ts3 timestamp(6)
) engine=innodb;
--#
-- source: suite/ndb/t/ndb_endian.test:340
insert into t1_innodb values (99, 2018, '2018-12-04', '2005-01-26',
  '12:00:00', '11:59:59', '11:59:59.999',
  '2018-03-04 10:11:12', '2018-03-04 10:11:12', '2018-03-04 10:11:12.555123',
  '2018-03-04 10:11:12', '2018-03-04 10:11:12', '2018-03-04 10:11:12.555123'
);
--#
-- source: suite/ndb/t/ndb_endian.test:346
create table t1 (
  y1 year,
  y2 year(4),
  d1 date,
  d2 date,
  t1 time,
  t2 time(0),
  t3 time(6),
  dt1 datetime,
  dt2 datetime(0),
  dt3 datetime(6),
  ts1 timestamp,
  ts2 timestamp(0),
  ts3 timestamp(6)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_endian.test:362
insert into t1 values (99, 2018, '2018-12-04', '2005-01-26',
  '12:00:00', '11:59:59', '11:59:59.999',
  '2018-03-04 10:11:12', '2018-03-04 10:11:12', '2018-03-04 10:11:12.555123',
  '2018-03-04 10:11:12', '2018-03-04 10:11:12', '2018-03-04 10:11:12.555123'
);
--#
-- source: suite/ndb/t/ndb_endian.test:371
create index ix on t1(y1,y2);
--#
-- source: suite/ndb/t/ndb_endian.test:373
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.y1 = t2.y1 and t3.y2 = t1.y2;
--#
-- source: suite/ndb/t/ndb_endian.test:382
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.y2 = t2.y2 and t3.y1 = t1.y1;
--#
-- source: suite/ndb/t/ndb_endian.test:394
create index ix on t1(d1,d2);
--#
-- source: suite/ndb/t/ndb_endian.test:396
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.d1 = t2.d1 and t3.d2 = t1.d2;
--#
-- source: suite/ndb/t/ndb_endian.test:408
create index ix on t1(t1,t2,t3);
--#
-- source: suite/ndb/t/ndb_endian.test:410
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.t1 = t2.t1 and t3.t2 = t1.t2;
--#
-- source: suite/ndb/t/ndb_endian.test:419
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.t2 = t2.t2 and t3.t1 = t1.t1;
--#
-- source: suite/ndb/t/ndb_endian.test:428
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.t1 = t2.t1 and t3.t2 = t2.t2 and t3.t3 = t1.t3;
--#
-- source: suite/ndb/t/ndb_endian.test:440
create index ix on t1(dt1,dt2,dt3);
--#
-- source: suite/ndb/t/ndb_endian.test:442
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.dt1 = t2.dt1 and t3.dt2 = t1.dt2;
--#
-- source: suite/ndb/t/ndb_endian.test:451
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.dt2 = t2.dt2 and t3.dt1 = t1.dt1;
--#
-- source: suite/ndb/t/ndb_endian.test:460
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.dt1 = t2.dt1 and t3.dt2 = t2.dt2 and t3.dt3 = t1.dt3;
--#
-- source: suite/ndb/t/ndb_endian.test:472
create index ix on t1(ts1,ts2,ts3);
--#
-- source: suite/ndb/t/ndb_endian.test:474
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.ts1 = t2.ts1 and t3.ts2 = t1.ts2;
--#
-- source: suite/ndb/t/ndb_endian.test:483
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.ts2 = t2.ts2 and t3.ts1 = t1.ts1;
--#
-- source: suite/ndb/t/ndb_endian.test:492
select count(*)
from t1_innodb as t1
straight_join t1 as t2
straight_join t1 as t3 on t3.ts1 = t2.ts1 and t3.ts2 = t2.ts2 and t3.ts3 = t1.ts3;
--#
-- source: suite/ndb/t/ndb_err4012.test:21
create table t4(id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:22
insert into t4 values (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb/t/ndb_err4012.test:28
delete from t4 where id > 0;
--#
-- source: suite/ndb/t/ndb_err4012.test:43
delete ignore from t4 where id > 0;
--#
-- source: suite/ndb/t/ndb_err4012.test:56
update t4 set val = 0 where id > 0;
--#
-- source: suite/ndb/t/ndb_err4012.test:69
create table t1(id int primary key, val int)engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:75
create table t2(id int primary key, val int)engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:87
create table t3(id int primary key, val int)engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:92
create unique index val_unq on t3(val);
--#
-- source: suite/ndb/t/ndb_err4012.test:99
create table t4(id int primary key, val int, unique key val_unq(val))engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:104
drop index val_unq on t4;
--#
-- source: suite/ndb/t/ndb_err4012.test:123
create table t2(id int primary key, id2 int, constraint t2_fk foreign key(id2) references t1(id))engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:197
create unique index val_unq on t1(val);
--#
-- source: suite/ndb/t/ndb_err4012.test:204
create table t1(id int primary key, val int, unique key val_unq(val))engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:209
drop index val_unq on t1;
--#
-- source: suite/ndb/t/ndb_err4012.test:239
create table t2(id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:317
create table t1(id int primary key, val int unique) engine=ndb;
--#
-- source: suite/ndb/t/ndb_err4012.test:328
insert into t1 values(1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb/t/ndb_err4012.test:332
update t1 set val = 11111 where id > 0;
--#
-- source: suite/ndb/t/ndb_err899.test:12
CREATE TABLE test.t1 (a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_err899.test:13
INSERT INTO test.t1 values (101,101), (202,202);
--#
-- source: suite/ndb/t/ndb_err899.test:30
SELECT * FROM test.t1 where a=101 FOR UPDATE;
--#
-- source: suite/ndb/t/ndb_err899.test:31
UPDATE test.t1 SET b=101 where a=101;
--#
-- source: suite/ndb/t/ndb_err899.test:32
DELETE FROM test.t1 where a=101;
--#
-- source: suite/ndb/t/ndb_err899.test:80
INSERT INTO test.t1 values (101,102);
--#
-- source: suite/ndb/t/ndb_errinsert.test:5
create table t1 (id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_errinsert.test:8
create unique index val_unique on t1(val);
--#
-- source: suite/ndb/t/ndb_error_print.test:6
insert into test.t1 values (1,1), (2,2), (3,3), (4,4);
--#
-- source: suite/ndb/t/ndb_error_print.test:15
insert ignore into test.t1 values (5,5), (3,6), (7,7);
--#
-- source: suite/ndb/t/ndb_fired_trigger_shortage.test:11
create table num (n int);
--#
-- source: suite/ndb/t/ndb_fired_trigger_shortage.test:16
CREATE TABLE t1 (
  a int NOT NULL,
  b int NOT NULL,
  c int NOT NULL,
  d int NOT NULL,
  PRIMARY KEY (`b`,`a`),
  unique key(d)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fired_trigger_shortage.test:33
insert into t1 select x1.n+x2.n*10+x3.n*100, 1, 1, 1+x1.n+x2.n*10+x3.n*100 from num as x1, num as x2, num as x3;
--#
-- source: suite/ndb/t/ndb_fired_trigger_shortage.test:39
drop table num;
--#
-- source: suite/ndb/t/ndb_fk_abort.test:29
delete from t2 where b = 1;
--#
-- source: suite/ndb/t/ndb_fk_abort.test:31
insert into t2 values (2,1);
--#
-- source: suite/ndb/t/ndb_fk_addnode.test:3
create table t1(id1 int NOT NULL PRIMARY KEY, data char(8), id3 int not null, unique(id3)) engine=ndb
comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_fk_addnode.test:5
create table t2(id2 int NOT NULL PRIMARY KEY, id1 int, data char(8), id3 int) engine=ndb
comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_fk_addnode.test:14
SELECT partitions, fragments, hash_map from ndbinfo.dictionary_tables
  WHERE table_name in ("t1", "t2");
--#
-- source: suite/ndb/t/ndb_fk_alter.test:48
drop table parent, child;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:53
CREATE TABLE bug46599a (
	b VARCHAR(2), PRIMARY KEY(b)) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:56
CREATE TABLE bug46599b (b VARCHAR(2),
       CONSTRAINT fk1 FOREIGN KEY (b) REFERENCES bug46599a (b)) ENGINE=Ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:59
INSERT INTO bug46599a VALUES ('b');
--#
-- source: suite/ndb/t/ndb_fk_alter.test:60
INSERT INTO bug46599b VALUES ('b'), (NULL);
--#
-- source: suite/ndb/t/ndb_fk_alter.test:62
INSERT INTO bug46599b VALUES ('');
--#
-- source: suite/ndb/t/ndb_fk_alter.test:65
SELECT * FROM bug46599a;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:67
SELECT * FROM bug46599b;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:75
DROP TABLE bug46599b,bug46599a;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:84
create table t1(
  col1 int not null primary key,
  col2 int not null,
  col3 varchar(35) not null,
  unique name0 (col2),
  unique name1 (col3)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:92
create table t2(
  col1 int not null unique,
  col2 int not null,
  col3 varchar(35),
  constraint fk1 foreign key (col3) references t1(col3)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:129
insert into t1(col1,col2,col3) values (2, 3, 'abcdefghijkl');
--#
-- source: suite/ndb/t/ndb_fk_alter.test:130
insert into t2(col1,col2,col3) values (1, 2, 'abcdefghijkl');
--#
-- source: suite/ndb/t/ndb_fk_alter.test:134
ALTER TABLE t1 DROP COLUMN col1;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:141
ALTER TABLE t1 DROP COLUMN col3;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:145
ALTER TABLE t2 DROP COLUMN col2;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:154
CREATE TABLE t1
(col1 int NOT NULL PRIMARY KEY,
 col2 int NOT NULL,
 col3 varchar(35) NOT NULL,
 UNIQUE KEY name0 (col2),
 UNIQUE KEY name1 (col3)
)
ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:163
CREATE TABLE t2
(col1 int NOT NULL UNIQUE,
 col2 int NOT NULL,
 col3 varchar(35),
 CONSTRAINT fk1 FOREIGN KEY (col3) REFERENCES t1 (col3)
)
ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:202
ALTER TABLE t1 RENAME COLUMN col3 TO col3_new;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:207
ALTER TABLE t2 RENAME COLUMN col3 TO col3_new;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:230
INSERT INTO self_ref VALUES(1, 1, NULL);
--#
-- source: suite/ndb/t/ndb_fk_alter.test:231
INSERT INTO self_ref VALUES(2, 2, 1);
--#
-- source: suite/ndb/t/ndb_fk_alter.test:233
INSERT INTO self_ref VALUES(3, 3, 6);
--#
-- source: suite/ndb/t/ndb_fk_alter.test:235
DELETE FROM self_ref WHERE parent_col = 1;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:248
INSERT INTO self_ref VALUES(3, 3, 1, 0);
--#
-- source: suite/ndb/t/ndb_fk_alter.test:250
INSERT INTO self_ref VALUES(4, 4, 8, 0);
--#
-- source: suite/ndb/t/ndb_fk_alter.test:255
DROP TABLE self_ref;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:262
create table parent(col1 int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:263
create table child(col int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:279
drop table child, parent;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:284
create table b35_parent (parent_pk int,
                         b int,
                         primary key(parent_pk)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:288
create table b35_child (child_pk int,
                        child_ord int,
                        primary key(child_pk),
                        constraint pk_ord
                         foreign key (child_ord) references b35_parent (parent_pk)
                        ) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:295
alter table b35_parent rename column b to bee;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:297
create table b35_self_ref(parent int primary key,
                          child int,
                          foreign key (child) references b35_self_ref(parent)
                         ) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:303
alter table b35_self_ref rename column child to adult;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:310
drop table b35_child, b35_parent, b35_self_ref;
--#
-- source: suite/ndb/t/ndb_fk_alter.test:313
CREATE TABLE t1(a INT, UNIQUE KEY a(a), KEY b(a)) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:5
drop table if exists t2, t1;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:9
select SUM(used) INTO @used_dr from ndbinfo.resources
  where resource_name='DISK_RECORDS';
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:37
alter table t2
  drop foreign key;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:72
CREATE TABLE customer (id INT NOT NULL, PRIMARY KEY (id)) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:74
CREATE TABLE product (category INT NOT NULL, id INT NOT NULL,
                      price DECIMAL, PRIMARY KEY(category, id)) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:78
CREATE TABLE product_order (no INT NOT NULL AUTO_INCREMENT, product_category INT NOT NULL, product_id INT NOT NULL, customer_id INT NOT NULL, PRIMARY KEY(no), INDEX (product_category, product_id), FOREIGN KEY (product_category, product_id) REFERENCES product(category, id) ON UPDATE CASCADE ON DELETE RESTRICT, INDEX (customer_id), FOREIGN KEY (customer_id) REFERENCES customer(id)) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:85
DROP TABLE customer, product;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:90
CREATE TABLE counties (county VARCHAR(30) NOT NULL PRIMARY KEY,
country VARCHAR(30), INDEX county_country_index(country)) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:93
INSERT INTO counties VALUES
('Berkshire','England'),('Shropshire','England'),('Oxfordshire','England'),('Buckinghamshire','England');
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:96
CREATE TABLE towns (town VARCHAR(30) NOT NULL PRIMARY KEY, county
VARCHAR(30), INDEX county_county_index (county), CONSTRAINT county_town
FOREIGN KEY (county) REFERENCES counties(county) ON DELETE RESTRICT ON UPDATE
RESTRICT) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:101
INSERT INTO towns VALUES
('Maidenhead','Berkshire'),('Reading','Berkshire'),('Shrewsbury','Shropshire')
,('Oxford','Oxfordshire');
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:106
CREATE TABLE languages (language VARCHAR(30) NOT NULL PRIMARY KEY,
country VARCHAR(30), INDEX lang_country_index(country), CONSTRAINT
country_language FOREIGN KEY (country) REFERENCES counties(country) ON DELETE
RESTRICT ON UPDATE RESTRICT) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:117
CREATE TABLE languages (id INT NOT NULL PRIMARY KEY) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:119
drop table languages, towns, counties;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:363
create table t1 (
  id int primary key
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:367
create table t2 (
  id int,
  foreign key(id) references t1(id)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:374
select * from information_schema.key_column_usage;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:378
select REFERENCED_TABLE_SCHEMA, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
  from information_schema.key_column_usage
    where TABLE_SCHEMA = 'test' and TABLE_NAME = 't2';
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:424
create table t1 (
  a int primary key
) engine=ndb
  partition by hash (a) partitions 5;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:436
create table t1 (
  a int primary key
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:481
create table t1 (
  a int primary key,
  b enum('a','b','c') not null,
  unique key (b)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:487
create table t2 (
  a int primary key,
  b enum('a','b','c') not null,
  key (b),
  constraint fk1 foreign key (b) references t1 (b)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:495
insert into t2 values (1,'a'),(2,'a'),(3,'b');
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:601
insert into t2 (a,b,c) values (1,1,11),(2,2,21),(3,2,22);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:603
insert into t2 (a,b,c) values (4,3,33);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:623
insert into t2 (a,c,b) values (1,1,11),(2,2,21),(3,2,22);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:625
insert into t2 (a,c,b) values (4,3,33);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:668
create table t1_parent (pk1 char(255) primary key) charset=latin1, engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:688
create table t1(a int primary key) engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:689
drop table t1, t1_parent;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:716
insert into t1 values (1,10),(2,20),(3,30);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:717
insert into t2 values (1,10,100),(2,20,200),(3,30,300);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:719
insert into t2 values (4,40,400);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:735
create table t2 (
  a int primary key,
  b int,
  c int,
  key xb (b),
  key xc (c),
  constraint fkb foreign key (b) references t1 (a),
  constraint fkc foreign key (c) references t1 (a)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:858
create table t3 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:859
create table t4 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:875
drop table t4, t3;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:902
insert into t1 (c1) values (1);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:903
insert into t2 (c0) values (1);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:909
create table t1 (
  c0 int,
  c1 int,
  c2 int,
  c3 int,
  c4 int,
  c5 int,
  primary key (c2,c5)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:919
create table t2 (
  c0 int,
  c1 int,
  c2 int,
  c3 int,
  c4 int,
  c5 int,
  primary key (c1,c4)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:929
insert into t1 (c2,c5) values (1,10),(2,20),(3,30);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:930
insert into t2 (c1,c4) values (1,10),(2,20),(3,30);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:935
insert into t2 (c1,c4) values (4,40);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:939
create table t1 (
  c0 int,
  c1 int,
  c2 int not null,
  c3 int,
  c4 int,
  c5 int not null,
  primary key (c0),
  unique key using hash (c2,c5)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:960
insert into t1 (c0,c2,c5) values (1,1,10),(2,2,20),(3,3,30);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:975
create table t1 (
  a int not null primary key
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:979
create table t2 (
  a int primary key,
  b int not null,
  c int,
  constraint fk1 foreign key (a) references t1(a),
  constraint fk2 foreign key (b) references t1(a),
  constraint fk3 foreign key (c) references t1(a)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1022
insert into t1 values (1,1,1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1023
delete from t1 where kol1=1;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1059
insert into t1 values (2,1,1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1060
delete from t1 where kol1=2;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1062
insert into t1 values (3,1,1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1063
delete from t1 where kol1=3;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1065
insert into t1 values (4,1,1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1066
delete from t1 where kol1=4;
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1069
insert into t1 values (1,0,0,0,0);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1071
insert into t1 values (3,2,2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1072
insert into t1 values (4,3,3,3,3);
--#
-- source: suite/ndb/t/ndb_fk_bugs.test:1078
select SUM(used) - @used_dr <= 8 from ndbinfo.resources where resource_name='DISK_RECORDS';
--#
-- source: suite/ndb/t/ndb_fk_build.test:24
insert into parent values (1,2,3);
--#
-- source: suite/ndb/t/ndb_fk_build.test:25
insert into child values (3,4,5);
--#
-- source: suite/ndb/t/ndb_fk_build.test:54
insert into parent values (2,3,4);
--#
-- source: suite/ndb/t/ndb_fk_build.test:55
insert into parent values (3,4,5);
--#
-- source: suite/ndb/t/ndb_fk_build.test:56
insert into parent values (4,5,6);
--#
-- source: suite/ndb/t/ndb_fk_build.test:57
insert into parent values (5,6,7);
--#
-- source: suite/ndb/t/ndb_fk_build.test:79
b1 int as (b) stored not null,
  c1 int as (c) stored not null,
  a1 int as (a) stored not null,
  b2 int as (b) stored not null,
  c2 int as (c) stored not null,
  a2 int as (a) stored not null,
  a int default 0,
  b int default 0,
  c int default 0,
  primary key pk1 (a1,b1,c1) using hash,
  unique key uk2 (a2,b2,c2) using hash
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_build.test:93
a int default 0,
  b int default 0,
  c int default 0,
  d int default 0,
  e int default 0,
  f int default 0,
  b1 int as (b) stored not null,
  c1 int as (c) stored not null,
  a1 int as (a) stored not null,
  b2 int as (b) stored not null,
  c2 int as (c) stored not null,
  a2 int as (a) stored not null,
  b3 int as (b) stored not null,
  c3 int as (c) stored not null,
  a3 int as (a) stored not null,
  primary key pk1 (a1,b1,c1) using hash,
  unique key uk2 (a2,b2,c2) using hash,
  key ok3 (a3,b3,c3),
  key ok3def (c3,b3,a3,d,e,f)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_build.test:115
insert into parent (a, b, c) values (11, 12, 13);
--#
-- source: suite/ndb/t/ndb_fk_build.test:117
insert into child (a, b, c) values (11, 12, 13);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:34
insert into parent values (1,1,1),(2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:35
insert into child values (1,1,1),(2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:38
insert into child values (3,3,3);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:41
delete from parent where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:42
select * from child order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:45
delete from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:46
delete from parent;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:66
update child set b = 3 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:94
update parent set b = 3 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:150
update child set c = 3 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:194
insert into parent values (1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:195
insert into child values (1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:196
insert into child select a+2,a+2,1+(a % 2) from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:197
insert into child select a+4,a+4,1+(a % 2) from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:198
insert into child select a+8,a+8,1+(a % 2) from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:199
insert into child select a+16,a+16,1+(a % 2) from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:200
insert into child select a+32,a+32,1+(a % 2) from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:201
insert into child select a+64,a+64,1+(a % 2) from child;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:202
select c, count(*) from child
group by c
order by 1,2;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:209
delete from parent where a = 2;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete.test:216
drop table parent, child, blobchild;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:3
create table emp (
  id int primary key auto_increment,
  name varchar(256) not null,
  manager int,
  index(manager)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:11
insert into emp values
(1, 'larry', null)
,(2, 'eddie', 1)
,(3, 'tomas', 2)
,(4, 'ricky', 2)
,(5, 'edwin', 2)
,(6, 'bockie', 3)
,(7, 'jonas', 6)
,(8, 'magnus', 6)
,(9, 'frasse', 6)
,(10, 'samuel', 7)
,(11, 'jonatan', 7)
,(12, 'wille', 8);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:25
select * from emp order by 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:28
delete from emp where id=6;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:35
drop table emp;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:37
create table tree (
  id int primary key,
  value varchar(256) not null,
  parent int null,
  left_child int null,
  right_child int null,
  index (parent),
  unique (left_child),
  unique (right_child)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:52
insert into tree values (0, '3-root',  null, 1,2);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:53
insert into tree values (1, '1-inner',    0, 3,4);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:54
insert into tree values (2, '5-inner',    0, 5,6);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:55
insert into tree values (3, '0-leaf',     1, null, null);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:56
insert into tree values (4, '2-leaf',     1, null, null);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:57
insert into tree values (5, '4-leaf',     2, null, null);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:58
insert into tree values (6, '6-leaf',     2, null, null);
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:60
select * from tree order by 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:66
delete from tree where value = '5-inner';
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:71
delete from tree where value = '4-leaf';
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:76
delete from tree where value = '3-root';
--#
-- source: suite/ndb/t/ndb_fk_cascade_delete_multi.test:80
drop table tree;
--#
-- source: suite/ndb/t/ndb_fk_cascade_update.test:22
insert into parent values (1,1,1), (2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_cascade_update.test:26
update parent set b = 1 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_update.test:31
update parent set b = null where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_cascade_update.test:51
insert into child values (1,1,1),(2,2,2),(3,3,1),(4,4,2);
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:70
create table child (
  a int not null,
  b int not null,
  c int not null,
  primary key (a),
  unique key (b) using hash,
  key (c),
  constraint fk1 foreign key(a) references parent (a),
  constraint fk2 foreign key(b) references parent (a),
  constraint fk3 foreign key(c) references parent (a),
  constraint fk4 foreign key(a) references parent (b),
  constraint fk5 foreign key(b) references parent (b),
  constraint fk6 foreign key(c) references parent (b)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:98
create table parent(
  id int unique key
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:102
create table child(
  ref int
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:106
insert into parent values(1), (2), (3);
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:107
insert into child  values(1), (2), (3);
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:144
create table parent (
  a int unique,
  b int,
  c int,
  key b_key(b),
  key c_key(c),
  constraint fk_p1 foreign key (b) references parent(a)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:153
create table child (
  a int,
  b int,
  key a_key(a),
  key b_key(b),
  constraint fk_c1 foreign key (a) references parent(a)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:172
create table test_fail (
  a int,
  b int,
  key a_key(a),
  key b_key(b),
  constraint fk_t1 foreign key (a) references parent(a),
  constraint fk_t1 foreign key (b) references parent(a)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:219
create table parent (
  a int primary key,
  b int
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_create_drop.test:224
create table child (
  a int primary key,
  b int,
  c int
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:36
insert into grandchild values (1,1,1),(2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:43
select * from grandchild order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:60
drop table grandchild, child, parent;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:74
insert into t1 values (0,null);
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:77
select max(a) into @maxa
from t1;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:80
select min(a) into @mina
from t1;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:85
select * from t1 p
where not exists (select 1 from t1 c where c.a = p.b);
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:96
update t1 set b = a + 1;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:108
update t1 set b = null where a = @maxa;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:119
delete from t1 where a = @maxa - 1;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:127
delete from t1 where a = @maxa - 5;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:136
select * from t1 where b = @maxa;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:137
select * from t1 where b = @maxa - 1;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:138
select * from t1 where b = @maxa - 2;
--#
-- source: suite/ndb/t/ndb_fk_deferred_cascade.test:139
select * from t1 where b = @maxa - 3;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:31
insert into child values (2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:131
select * from parent order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:147
insert into parent values (2,1,1);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:184
insert into child values (4,4,4);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:186
insert into parent values (3,3,3);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:219
insert into parent values (2,2,2);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:222
update parent set a = a + 2;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:235
update parent set a = a + 3;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:287
delete from grandchild;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:439
drop table parent, child, grandchild;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:448
create table t1 (
  a int not null,
  b int not null,
  c int,
  d int not null,
  primary key (a),
  unique (b),
  unique (c),
  unique (d)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:470
create table t2 (
  a int not null,
  b int not null,
  c int,
  d int,
  primary key (a)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:486
insert into t1 values
(1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5), (6,6,6,6);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:489
insert into t2 values
(1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5), (6,6,6,6);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:493
update t1 set b = 17 where c > 5;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:496
update t1 set c = null where c = 2;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:499
select *
from t1,t2
where t2.a = t1.b and t2.b = t1.c;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:503
delete from t1 where d = 3;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:507
select *
from t1,t2
where t2.a = t1.b + 1;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:511
insert into t1 values (3,3,3,3);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:513
insert into t2 values (3,3,3,3);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:547
create table parent(
  id int primary key auto_increment,
  val1 int unique,
  val2 int
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:563
insert into parent(val1, val2) values(10, 100), (20, 400), (30, 900);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:564
insert into child(ref) values(10), (20), (30);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:565
insert into grandchild(ref) values(10), (20), (30);
--#
-- source: suite/ndb/t/ndb_fk_disable.test:574
delete from parent where val1 = 100;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:581
update parent set val1 = 40 where val2 = 100;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:584
select * from parent order by id;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:585
select * from child order by ref;
--#
-- source: suite/ndb/t/ndb_fk_disable.test:586
select * from grandchild order by ref;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:9
CREATE TABLE parent (
 id INT NOT NULL AUTO_INCREMENT,
 bogus_column char(32),
 PRIMARY KEY (id)
) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:15
CREATE TABLE child (
 id INT NOT NULL AUTO_INCREMENT,
 parent_id INT NOT NULL,
 bogus_column char(32),
 PRIMARY KEY (id),
 KEY (parent_id)
) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:25
INSERT INTO parent (bogus_column)
VALUES ('aaa'), ('bbb'), ('ccc'), ('ddd'), ('eee');
--#
-- source: suite/ndb/t/ndb_fk_locking.test:28
INSERT INTO child (parent_id,bogus_column) VALUES
(1, 'aaa'), (2,'bbb'), (3, 'ccc'),
(4, 'ddd'), (5, 'eee');
--#
-- source: suite/ndb/t/ndb_fk_locking.test:40
UPDATE child SET parent_id = 5 WHERE parent_id = 4;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:44
UPDATE parent SET bogus_column = 'new!' WHERE id = 4;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:49
UPDATE parent SET bogus_column = 'new!' WHERE id = 5;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:97
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  ref_id int(11) default NULL,
  PRIMARY KEY  (id),
  KEY ref_id (ref_id),
  CONSTRAINT ref_id FOREIGN KEY (ref_id) REFERENCES t1 (id)
) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:115
create table parent(
  id int primary key
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:127
insert into parent values (1);
--#
-- source: suite/ndb/t/ndb_fk_locking.test:134
insert into child(ref_oi) values(1);
--#
-- source: suite/ndb/t/ndb_fk_locking.test:141
delete from parent where id = 1;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:146
select * from parent;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:147
select * from child;
--#
-- source: suite/ndb/t/ndb_fk_locking.test:155
insert into child(ref_uk) values(1);
--#
-- source: suite/ndb/t/ndb_fk_multi_column.test:30
insert into child values (2,1,2);
--#
-- source: suite/ndb/t/ndb_fk_multi_column.test:34
insert into child values (2,1,1);
--#
-- source: suite/ndb/t/ndb_fk_multi_column.test:44
insert into child values (1,2,2);
--#
-- source: suite/ndb/t/ndb_fk_multi_column.test:46
insert into child values (2,3,1);
--#
-- source: suite/ndb/t/ndb_fk_multi_column.test:62
insert into child values (2,2,1);
--#
-- source: suite/ndb/t/ndb_fk_multi_column.test:81
create table t2 (
  a int not null,
  b int not null,
  c int not null,
  unique key uniquet2a(a),
  constraint fkt2ab foreign key (a,b) references t1(a,b)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump.test:4
create table product (
  category int not null,
  id int not null,
  price decimal,
  primary key(category, id))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump.test:11
create table customer (
  id int not null,
  primary key (id))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump.test:16
create table product_order (
  no int not null auto_increment,
  product_category int not null,
  product_id int not null,
  customer_id int not null,
  primary key(no),
  index (product_category, product_id),
  constraint fk1
  foreign key (product_category, product_id) references product(category, id)
    on update restrict on delete cascade,
  index (customer_id),
  constraint fk2
  foreign key (customer_id) references customer(id))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump.test:37
insert into product values (1,1,5);
--#
-- source: suite/ndb/t/ndb_fk_mysqldump.test:47
drop table product_order, customer, product;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump2.test:19
create table address (
  no int not null auto_increment,
  type int not null default 37,
  customer_id int not null,
  street varchar(255),
  country int,
  primary key (no),
  constraint ca_fk1
    foreign key (customer_id) references customer(id)
      on update restrict on delete cascade)
engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump2.test:31
create table product_order (
  no int not null auto_increment,
  product_category int not null,
  product_id int not null,
  customer_id int not null,
  primary key(no),
  index (product_category, product_id),
  constraint po_fk1
    foreign key (product_category, product_id) references product(category, id)
      on update restrict on delete cascade,
  index (customer_id),
  constraint po_fk2
    foreign key (customer_id) references customer(id))
engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_mysqldump2.test:48
insert into address (customer_id, street, country)
  values (1, "Main st. 1215", 48);
--#
-- source: suite/ndb/t/ndb_fk_mysqldump2.test:57
drop table product_order, address, customer, product;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:8
CREATE VIEW ndb_show_tables_results AS
  SELECT
    id,
     
    'UserTable' AS type,
     
    CONCAT("'", CONCAT(SUBSTRING_INDEX(fq_name, "/", 1), "'")) AS _database,
     
    CONCAT("'", CONCAT(SUBSTRING_INDEX(fq_name, "/", -1), "'")) AS name
  FROM ndbinfo.dict_obj_info WHERE type = 2  ;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:23
select @@foreign_key_checks;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:26
create table t1 (
  pk int not null primary key,
  b int,
  foreign key (b) references t2(pk1)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:32
create table t3 (
  pk int not null primary key,
  b int, c int,
  d int, e int, f int,
  g int, h int, i int, j int,
  foreign key (b, c) references t4(pk1, pk2),
  foreign key (d, e, f) references t5(uk1, uk2, uk3),
  foreign key (g, h, i, j) references t6(oi1, oi2, oi3, oi4)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:43
select count(*) from ndb_show_tables_results where name like "'NDB\$FKM%'";
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:83
create table t2 (
  pk1 int not null primary key,
  c int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:137
create table t1 (
  a int not null,
  b int not null,
  c int not null,
  primary key (a),
  unique key (b) using hash,
  key (c),
  constraint fk1 foreign key(a) references t2 (a),
  constraint fk2 foreign key(b) references t3 (a),
  constraint fk3 foreign key(c) references t4 (a),
  constraint fk4 foreign key(a) references t2 (b),
  constraint fk5 foreign key(b) references t3 (b),
  constraint fk6 foreign key(c) references t4 (b)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:193
create table t2 (
  pk2 int not null primary key,
  c int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:212
create table t1 (
  pk int not null primary key,
  b int,
  foreign key (b) references t2(c)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:237
create table t1 (
  pk11 int not null primary key,
  b int,
  foreign key (b) references t2(pk21)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:245
create table t2 (
  pk21 int not null primary key,
  b int, c int,
  foreign key (b, c) references t3(pk31, pk32)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:253
create table t3 (
  pk31 int not null,
  pk32 int not null,
  primary key(pk31, pk32),
  d int, e int,f int,
  foreign key (d,e,f) references t4(pk41, pk42, pk43)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:262
create table t4 (
  pk41 int not null,
  pk42 int not null,
  pk43 int not null,
  primary key(pk41, pk42, pk43),
  m varchar(55)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:281
create table t1 (
  pk11 int not null primary key,
  b int,
  foreign key (b) references t2(c),
  d int, e int,
  foreign key (d, e) references t3(f, g),
  h varchar(55), i int, j datetime,
  foreign key (h, i, j) references t4(m, l, k)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:292
create table t2 (
  pk21 int not null primary key,
  c int,
  unique(c)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:299
create table t3 (
  pk31 int not null,
  pk32 int not null,
  primary key(pk31, pk32),
  g int, f int,
  unique(f, g)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:308
create table t4 (
  pk41 int not null,
  pk42 int not null,
  pk43 int not null,
  primary key(pk41, pk42, pk43),
  m varchar(55), l int, k datetime,
  unique(k, l, m)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:327
create table t1 (
  pk11 int not null primary key,
  foreign key (pk11) references t2(pk21),
  b int,
  foreign key (b) references t2(c),
  d int, e int,
  foreign key (d, e) references t2(f, g),
  h varchar(55), i int, j datetime,
  foreign key (h, i, j) references t2(m, l, k)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:340
create table t2 (
  pk21 int not null primary key,
  c int,
  unique(c),
  g int, f int,
  unique(f, g),
  m varchar(55), l int, k datetime,
  unique(k, l, m)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:361
create table t1 (
  pk1 int not null primary key,
  foreign key (pk1) references t2(pk2),
  a varchar(255)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:368
create table t2 (
  pk2 int not null primary key,
  b datetime
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_no_fk.test:407
create table mydb1.t1 (
  a int primary key,
  constraint fk1 foreign key(a) references mydb0.t2(a)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_noaction.test:79
update child set b = 2 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_noaction.test:129
update parent set b = 2 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_noaction.test:229
update child set c = 2 where a = 1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:19
create table `rows`(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:29
select count(a) from `rows`;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:31
create table p1 (name varchar(255),
                 id int(11) auto_increment,
                 parent_id int,
                 parent_c1 int,
                 parent_c2 int,
                 primary key(id),
                 unique(name),
                 key k2(parent_id),
                 unique(parent_c1, parent_c2)
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:42
create table c1(c1 int AUTO_INCREMENT,
                id int(11),
                primary key(c1),
                unique key abc (id),
                key (c1),
                constraint fk1 foreign key (id) references p1 (id)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:50
create table c2(c2 varchar(100),
                id int(11),
                parent_temp int,
                parent_rc1 int,
                parent_rc2 int,
                parent_rc3 int,
                primary key(c2),
                unique key abc(c2),
                unique key abd(parent_temp),
                constraint c2_fk1 foreign key (id) references p1 (id),
                constraint c2_fk2 foreign key (parent_rc1, parent_rc2) references p1(parent_c1, parent_c2),
                constraint c2_fk3 foreign key (parent_rc3) references c1(id)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:65
insert into p1(parent_id) select a from `rows`;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:67
select count(1) from test.p1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:70
insert into test.c1(id) select id from p1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:71
delete from test.c1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:74
delete from test.p1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:82
create table parent (parent_pk int,
                     parent_uk int,
                     b int,
                     primary key (parent_pk),
                     unique(parent_uk)
                    ) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:89
create table child (child_pk int,
                    child_uk int,
                    child_ord int,
                    data int,
                    primary key(child_pk),
                    unique(child_uk),
                    key(child_ord),
                    constraint pkpk foreign key (child_pk) references parent (parent_pk), 
                    constraint pkuk foreign key (child_pk) references parent (parent_uk), 
                    constraint ukpk foreign key (child_uk) references parent (parent_pk), 
                    constraint ukuk foreign key (child_uk) references parent (parent_uk), 
                    constraint ordpk foreign key (child_ord) references parent (parent_pk), 
                    constraint orduk foreign key (child_ord) references parent (parent_uk) 
                    ) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:104
insert into parent values
  (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5), (6,6,6), (7,7,7), (8,8,8), (9,9,9), (10,10,10),
  (11,100,11),
  (200,12,200);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:110
insert into child values
  (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5), (6,6,6,6), (7,7,7,7), (8,8,8,8), (9,9,9,9);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:115
insert into child values (20, 10, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:117
insert into child values (11, 11, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:119
insert into child values (10, 12, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:121
insert into child values (10, 200, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:123
insert into child values (10, 10, 12, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:125
insert into child values (10, 10, 200, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:133
select version & 0xffffff,
       version >> 24
  into @vpmaj, @vpmin
  from ndbinfo.dict_obj_info
 where fq_name like 'test/def/parent';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:140
select version & 0xffffff,
       version >> 24
  into @vpumaj, @vpumin
  from ndbinfo.dict_obj_info
 where fq_name like 'sys/def/%parent_uk$unique';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:147
select version & 0xffffff,
       version >> 24
  into @vcmaj, @vcmin
  from ndbinfo.dict_obj_info
 where fq_name like 'test/def/child';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:154
select version & 0xffffff,
       version >> 24
  into @vcumaj, @vcumin
  from ndbinfo.dict_obj_info
 where fq_name like 'sys/def/%child_uk$unique';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:161
select version & 0xffffff,
       version >> 24
  into @vcomaj, @vcomin
  from ndbinfo.dict_obj_info
 where fq_name like 'sys/def/%child_ord';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:180
select (version & 0xffffff) - @vpmaj as major_diff,
       (version >> 24) - @vpmin as minor_diff
  from ndbinfo.dict_obj_info
 where fq_name like 'test/def/parent';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:186
select (version & 0xffffff) - @vpumaj as major_diff,
       (version >> 24) - @vpumin as minor_diff
  from ndbinfo.dict_obj_info
 where fq_name like 'sys/def/%parent_uk$unique';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:212
alter table parent add column extra int;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:265
select (version & 0xffffff) - @vcmaj as major_diff,
       (version >> 24) - @vcmin as minor_diff
  from ndbinfo.dict_obj_info
 where fq_name like 'test/def/child';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:271
select (version & 0xffffff) - @vcumaj as major_diff,
       (version >> 24) - @vcumin as minor_diff
  from ndbinfo.dict_obj_info
 where fq_name like 'sys/def/%child_uk$unique';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:277
select (version & 0xffffff) - @vcomaj as major_diff,
       (version >> 24) - @vcomin as minor_diff
  from ndbinfo.dict_obj_info
 where fq_name like 'sys/def/%child_ord';
--#
-- source: suite/ndb/t/ndb_fk_restart.test:285
alter table child rename column data to datum;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:310
alter table child add column extra int;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:380
insert into child values (20, 10, 10, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:382
insert into child values (11, 11, 10, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:384
insert into child values (10, 12, 10, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:386
insert into child values (10, 200, 10, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:388
insert into child values (10, 10, 12, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:390
insert into child values (10, 10, 200, 10, 10);
--#
-- source: suite/ndb/t/ndb_fk_restart.test:530
drop table test.c2;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:531
drop table test.c1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:532
drop table test.p1;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:533
drop table test.`rows`;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:535
drop table test.child;
--#
-- source: suite/ndb/t/ndb_fk_restart.test:536
drop table test.parent;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:7
create table t1 (
  a1 int primary key
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:11
insert into t1 (a1) values
  (1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:14
create table t2 (
  a2 int primary key auto_increment,
  b2 int not null,
  key xb2 (b2),
  constraint fkb2a1 foreign key (b2) references t1 (a1)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:27
insert into t2 (b2) select x.a1 from t1 x,t1 y;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:29
insert into t2 (b2) values (10);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:31
delete from t1 where a1 = 1;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:47
create table t2 (
  a2 int primary key auto_increment,
  b2 int not null,
  c2 int not null,
  key xb2c2 (b2,c2),
  constraint fkb2a1 foreign key (b2) references t1 (a1)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:55
insert into t2 (b2,c2) select x.a1,99 from t1 x,t1 y;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:57
insert into t2 (b2,c2) values (10,99);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:72
create table t1 (
  a1 int primary key,
  b1 int not null,
  c1 int not null,
  unique key (b1,c1) using hash
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:79
insert into t1 (a1,b1,c1) values
  (1,11,12),(2,21,22),(3,31,32),(4,41,42),(5,51,52),(6,61,62);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:82
create table t2 (
  a2 int primary key auto_increment,
  b2 int not null,
  c2 int not null,
  key xb2c2 (b2,c2),
  constraint fkb2c2c1b1 foreign key (b2,c2) references t1 (c1,b1)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:90
insert into t2 (b2,c2) select x.c1,x.b1 from t1 x,t1 y;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:92
insert into t2 (b2,c2) values (61,62);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:94
delete from t1 where b1=61 and c1=62;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:143
insert into t2 (b2,c2) select x.b1,x.c1 from t1 x,t1 y;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:145
insert into t2 (b2,c2) values (62,61);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:166
create table db1.t1 (
  a1 int primary key
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:179
create table db2.t1 (
  a1 int primary key
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:185
drop table db1.t2, db1.t1, db2.t1;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:194
drop table db2.t1;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:204
drop table db1.t1, db2.t1;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:217
create table t4 (
  id int primary key auto_increment
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:220
create table t5 (
  id int primary key auto_increment,
  val int,
  constraint fkt3t2 foreign key (val) references t4 (id)
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:225
insert into t4 values (1), (2), (3), (4), (5);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:226
insert into t5 values (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:230
drop table db3.t5, db3.t4;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:236
create table db3.t6 (
  id int primary key auto_increment
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:239
create table db3.t7 (
  id int primary key auto_increment
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:242
create table db3.t8 (
  id int primary key auto_increment
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:245
create table db3.t9 (
  id int primary key auto_increment
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:290
drop table db3.t6, db3.t7, db3.t8, db3.t9;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:357
insert into t1 (a, b, c) values (11, 12, 13);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:359
insert into t2 (a, b, c) values (11, 12, 13);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:362
insert into t2 (a,b,c) values (101, 102, 103);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:374
create table parent (
  a int primary key,
  b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:378
create table child (
  x int primary key,
  b int,
  c int,
foreign key(b) references parent(a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:385
insert into child values (1,1,1), (2,2,2), (3,3,3), (4,4,4);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:389
insert into child values (5,5,5);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:390
delete from parent where a=4;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:393
select * from parent order by a;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:394
select * from child order by x;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:434
insert into child values (10,10,10);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:436
delete from parent where a=1;
--#
-- source: suite/ndb/t/ndb_fk_restore.test:444
insert into parent values (4,4), (5,5);
--#
-- source: suite/ndb/t/ndb_fk_restore.test:462
insert into parent values (1,1);
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:6
create table parent(
 a int unique,
 b int unique
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:10
insert into parent values (1, 2), (2, 1);
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:17
constraint fk1 foreign key(ref) references parent(a),
                  algorithm = copy;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:37
ref int,
                  constraint fk1 foreign key (ref) references parent(a)
                ) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:45
drop foreign key fk1,
                  add constraint fk2 foreign key (ref) references parent(b);
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:51
create table parent2(
  a int unique
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:63
select * from parent2;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:65
drop foreign key fk1,
                  add constraint fk2 foreign key (ref) references parent2(a);
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:98
drop table parent, parent2;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:109
create table parent (
  a int unique
) engine ndb;
--#
-- source: suite/ndb/t/ndb_fk_schema_dist.test:112
insert into parent values (1), (2);
--#
-- source: suite/ndb/t/ndb_fk_self_ref.test:20
insert into t1 values (1,1,1,1,1,1);
--#
-- source: suite/ndb/t/ndb_fk_self_ref.test:34
insert into t1 values (2,2,3,3,2,2);
--#
-- source: suite/ndb/t/ndb_fk_self_ref.test:48
insert into t1 values (2,2,2,2,3,3);
--#
-- source: suite/ndb/t/ndb_fk_self_ref.test:200
create table t2 (
  pk2 int not null primary key,
  c int,
  foreign key (c) references t2(pk2)
) engine=NDB;
--#
-- source: suite/ndb/t/ndb_fk_setdefault.test:7
create table counties (
  county varchar(30) not null primary key,
  country varchar(30)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_setdefault.test:12
insert into counties values ('Berkshire','England'),('Shropshire','England'),
  ('Oxfordshire','England'),('Buckinghamshire','England'),('Somewhere','Earth');
--#
-- source: suite/ndb/t/ndb_fk_setdefault.test:15
create table towns (
  town varchar(30) not null primary key,
  county varchar(30) default "Somewhere",
  index county_county_index (county),
  constraint county_town foreign key (county)
  references counties(county) on delete set default on update restrict
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fk_setdefault.test:23
insert into towns values ('Maidenhead','Berkshire'),('Reading','Berkshire'),
  ('Shrewsbury','Shropshire'),('Oxford','Oxfordshire');
--#
-- source: suite/ndb/t/ndb_fk_setdefault.test:27
delete from counties where county='Shropshire';
--#
-- source: suite/ndb/t/ndb_fk_setdefault.test:30
drop table towns, counties;
--#
-- source: suite/ndb/t/ndb_fk_setnull.test:47
insert into child values (1,1,1),(2,2,2),(3,3,1);
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:5
create table t1 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:6
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t1' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:9
create table t2 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:11
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t2' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:14
create table t3 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:16
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t3' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:19
create table t4 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_NODE";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:21
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t4' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:24
create table t5 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_NODE";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:26
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t5' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:29
create table t6 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM_X_2";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:31
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t6' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:34
create table t7 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM_X_3";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:36
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t7' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:39
create table t8 (id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM_X_4";
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:41
select node_id, fragment_num, block_instance from ndbinfo.memory_per_fragment
where fq_name = 'test/def/t8' order by node_id, fragment_num, block_instance;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:44
select count(*) into @cnt_t1_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't1';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:48
select count(*) into @cnt_t2_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't2';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:52
select count(*) into @cnt_t3_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't3';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:56
select count(*) into @cnt_t4_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't4';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:60
select count(*) into @cnt_t5_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't5';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:64
select count(*) into @cnt_t6_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't6';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:68
select count(*) into @cnt_t7_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't7';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:72
select count(*) into @cnt_t8_0
from information_schema.partitions
where table_schema = 'test' and table_name = 't8';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:79
select @cnt_t1_0 = @cnt_t2_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:80
select @cnt_t2_0 > @cnt_t3_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:81
select @cnt_t3_0 > @cnt_t4_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:82
select @cnt_t4_0 > @cnt_t5_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:83
select @cnt_t6_0 = 2 * @cnt_t3_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:84
select @cnt_t7_0 = 3 * @cnt_t3_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:85
select @cnt_t8_0 = 4 * @cnt_t3_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:123
select count(*) into @cnt_t1_1
from information_schema.partitions
where table_schema = 'test' and table_name = 't1';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:127
select count(*) into @cnt_t2_1
from information_schema.partitions
where table_schema = 'test' and table_name = 't2';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:131
select count(*) into @cnt_t3_1
from information_schema.partitions
where table_schema = 'test' and table_name = 't3';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:135
select count(*) into @cnt_t4_1
from information_schema.partitions
where table_schema = 'test' and table_name = 't4';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:139
select count(*) into @cnt_t5_1
from information_schema.partitions
where table_schema = 'test' and table_name = 't5';
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:158
select @cnt_t1_1 = @cnt_t2_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:159
select @cnt_t2_1 > @cnt_t3_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:160
select @cnt_t3_1 > @cnt_t4_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:161
select @cnt_t4_1 > @cnt_t5_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:162
select @cnt_t6_1 = 2 * @cnt_t3_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:163
select @cnt_t7_1 = 3 * @cnt_t3_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:164
select @cnt_t8_1 = 4 * @cnt_t3_1;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:166
select @cnt_t1_1 > @cnt_t1_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:167
select @cnt_t2_1 > @cnt_t2_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:168
select @cnt_t3_1 > @cnt_t3_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:169
select @cnt_t4_1 > @cnt_t4_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:170
select @cnt_t5_1 > @cnt_t5_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:171
select @cnt_t6_1 > @cnt_t6_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:172
select @cnt_t7_1 > @cnt_t7_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:173
select @cnt_t8_1 > @cnt_t8_0;
--#
-- source: suite/ndb/t/ndb_fragment_count_addnode.test:185
drop table t1,t2,t3,t4,t5,t6,t7,t8;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:50
CREATE TABLE t03 (x int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:65
CREATE TABLE t04 (x int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:70
CREATE TABLE t05 (x int primary key, y blob) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:82
CREATE TABLE t06 (x int primary key, y int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:87
CREATE TABLE t07 (x int primary key, y int, unique key (y)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:99
CREATE TABLE t10 (x int primary key, y blob, z int, unique key (z)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:104
CREATE TABLE t12 (x int primary key, y blob, z int, unique key (z)) engine=ndb partition by key(x) partitions 4;
--#
-- source: suite/ndb/t/ndb_fragmentation.test:109
CREATE TABLE t11 (x int primary key, y blob, z int, unique key (z)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_full_data_memory.test:4
create table t1(x int primary key, y int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_full_data_memory.test:5
insert into t1 values (0, 0);
--#
-- source: suite/ndb/t/ndb_full_data_memory_restart.test:5
create table t1(x int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_full_data_memory_restart.test:30
insert into t1 select @n + x from t1;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:6
CREATE TABLE t1 (
  a char(10) NOT NULL primary key,
  b int not null,
  unique (a,b),
  key(b, a)
) comment='NDB_TABLE=FULLY_REPLICATED=1,PARTITION_BALANCE=FOR_RP_BY_NODE' ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:14
CREATE TABLE t1 (
  a char(10) NOT NULL primary key,
  b int not null,
  unique (a,b),
  key(b, a)
) comment='NDB_TABLE=FULLY_REPLICATED=1,PARTITION_BALANCE=FOR_RP_BY_LDM' ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:26
CREATE TABLE t1 (
  a char(10) NOT NULL primary key,
  b int not null,
  unique (a,b),
  key(b, a)
) comment='NDB_TABLE=FULLY_REPLICATED=1' ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:36
insert into t1 values
 ('1',1), ('2',2), ('3',3), ('4',4),
 ('5',5), ('6',6), ('7',7), ('8',8);
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:46
create temporary table counters_at_startup
select counter_name, sum(val) as val
from ndbinfo.counters
group by counter_name;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:51
select * from t1 where a = '1';
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:52
select * from t1 where a = '2';
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:53
select * from t1 where a = '3';
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:58
select s1.counter_name, s2.val - s1.val as diff
from counters_at_startup s1,
     (select counter_name, sum(val) as val
      from ndbinfo.counters
      group by counter_name) s2
where s1.counter_name = s2.counter_name
  and ( s1.counter_name = 'LOCAL_READS' or s1.counter_name = 'READS' )
order by 1;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:66
drop table counters_at_startup;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:105
create table t1 (
  x int primary key,
  y blob,
  z int,
  unique key (z)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:141
CREATE TABLE t2 (
  a char(10) NOT NULL primary key,
  b int not null,
  unique (a,b),
  key(b, a)
) comment='NDB_TABLE=FULLY_REPLICATED=1,READ_BACKUP=0' ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:149
create table t2 (
  a char(10) NOT NULL,
  b int not null primary key,
  unique (a,b),
  key(b, a)
)
ENGINE=ndbcluster
comment='NDB_TABLE=FULLY_REPLICATED=1'
PARTITION BY HASH(b);
--#
-- source: suite/ndb/t/ndb_fully_replicated.test:159
create table t1 (
  a char(10) NOT NULL primary key,
  b int not null)
  ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:20
select tab_partitions, tab_fragments from table_distribution_status as tds join dict_obj_info as doi where tds.table_id = doi.id and doi.fq_name = 'test/def/t1';
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:21
select partition_id, fragment_id, partition_order, log_part_id, preferred_primary from table_fragments as tf join dict_obj_info as doi where tf.table_id = doi.id and doi.fq_name = 'test/def/t1' order by fragment_id;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:22
select fragment_id, replica_node_id from table_replicas as tr join dict_obj_info as doi where tr.table_id = doi.id and doi.fq_name = 'test/def/t1' order by fragment_id, replica_node_id;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:23
select read_backup, fully_replicated from table_info as ti join dict_obj_info as doi where ti.table_id = doi.id and doi.fq_name = 'test/def/t1';
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:34
create temporary table t1_frag_size (
  fragment_num int primary key,
  fixed_elem_count int
);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:39
insert into t1_frag_size select fragment_num, fixed_elem_count from `ndbinfo`.`memory_per_fragment`
  where fq_name = 'test/def/t1' and node_id = 1;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:46
select mpf.node_id, mpf.fragment_num, mpf.fixed_elem_count, tfs.fragment_num, tfs.fixed_elem_count
from `ndbinfo`.`memory_per_fragment` mpf
join t1_frag_size tfs
on tfs.fragment_num = mpf.fragment_num mod @numpart
where mpf.fq_name = 'test/def/t1'
and mpf.fixed_elem_count <> tfs.fixed_elem_count
order by tfs.fragment_num, mpf.node_id, mpf.fragment_num;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:59
select a,b,LENGTH(c) from t1 where a = '1' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:60
select a,b,LENGTH(c) from t1 where a = '2' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:61
select a,b,LENGTH(c) from t1 where a = '3' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:62
select a,b,LENGTH(c) from t1 where a = '4' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:63
select a,b,LENGTH(c) from t1 where a = '5' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:64
select a,b,LENGTH(c) from t1 where a = '6' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:65
select a,b,LENGTH(c) from t1 where a = '7' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:66
select a,b,LENGTH(c) from t1 where a = '8' and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:69
select a,b,LENGTH(c) from t1 where a in ('1', '2', '3', '4', '5', '6', '7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:71
select a,b,LENGTH(c) from t1 where a in ('2', '3', '4', '5', '6', '7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:73
select a,b,LENGTH(c) from t1 where a in ('3', '4', '5', '6', '7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:75
select a,b,LENGTH(c) from t1 where a in ('4', '5', '6', '7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:77
select a,b,LENGTH(c) from t1 where a in ('5', '6', '7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:79
select a,b,LENGTH(c) from t1 where a in ('6', '7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:81
select a,b,LENGTH(c) from t1 where a in ('7', '8') and e = REPEAT('1', 3000);
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:117
select partition_id, fragment_id, log_part_id, partition_order, preferred_primary from table_fragments as tf join dict_obj_info as doi where tf.table_id = doi.id and doi.fq_name = 'test/def/t1' order by fragment_id;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:122
create table c as select node_id, fragment_num, tot_frag_scans
  from `ndbinfo`.`operations_per_fragment`
  where fq_name = 'test/def/t1';
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:126
select distinct o.node_id
  from `ndbinfo`.`operations_per_fragment` o join c
  on o.node_id = c.node_id and o.fragment_num = c.fragment_num
  where fq_name = 'test/def/t1' and o.tot_frag_scans > c.tot_frag_scans;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:130
drop table c;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:148
select a,b,LENGTH(c) from t1 where a = 1;
--#
-- source: suite/ndb/t/ndb_fully_replicated_addnode.test:160
select a,b,LENGTH(c) from t1;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:17
CREATE TABLE t1 (
  a int,
  b varchar(255),
  c int,
  d blob,
  primary key(a,b),
  key(b),
  unique (c)) engine=ndb character set latin1 comment='NDB_TABLE=FULLY_REPLICATED=1,PARTITION_BALANCE=FOR_RA_BY_NODE' partition by key(a) ;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:30
CREATE TABLE t2 (
  a int,
  b varchar(255),
  c int,
  d blob,
  primary key(a,b),
  key(b),
  unique (c)) engine=ndb comment='NDB_TABLE=JUNK' partition by key(a) ;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:39
CREATE TABLE t2 (
  a int,
  b varchar(255),
  c int,
  primary key(a,b),
  key(b),
  unique (c)) engine=ndb comment='NDB_TABLE=FULLY_REPLICATED=1,PARTITION_BALANCE=FOR_RA_BY_LDM' partition by key(a) ;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:50
CREATE TABLE t2 (
  a int,
  b varchar(255),
  c int not null,
  primary key (a,b),
  unique key (b,a)
) engine=ndb
  comment='NDB_TABLE=FULLY_REPLICATED=1'
  partition by key(a);
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:67
insert into t1 values
(0, "row 0", 0, REPEAT("qubit#0",500)),
(1, "row 1", 1, REPEAT("qubit#1",500)),
(2, "row 2", 2, REPEAT("qubit#2",500)),
(3, "row 3", 3, REPEAT("qubit#3",500)),
(4, "row 4", 4, REPEAT("qubit#4",500)),
(5, "row 5", 5, REPEAT("qubit#5",500)),
(6, "row 6", 6, REPEAT("qubit#6",500)),
(7, "row 7", 7, REPEAT("qubit#7",500)),
(8, "row 8", 8, REPEAT("qubit#8",500)),
(9, "row 9", 9, REPEAT("qubit#9",500));
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:79
select a,b,c,LENGTH(d) from t1 order by 1;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:83
select a,b,c,LENGTH(d) from t1 where a = 7;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:85
select a,b,c,LENGTH(d) from t1 where c = 9;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:89
select a,b,c,LENGTH(d) from t1 where a < 5 order by a;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:91
update t1 set b = 'pk update' where a = 3;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:93
update t1 set c = c + 10;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:95
update t1 set b = 'uk update' where c = 16;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:97
delete from t1 where a = 7;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:99
delete from t1 where c = 17;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:101
delete from t1 where a < 5;
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:103
insert into t1 values (0, "row 0", 0, REPEAT("qubit#0",500)),(1, "row 1", 1, REPEAT("qubit#1",500));
--#
-- source: suite/ndb/t/ndb_fully_replicated_restart.test:175
CREATE TABLE t1 (
  a int,
  b varchar(255),
  c int,
  d blob,
  primary key(a,b),
  key(b),
  unique (c)) engine=ndb comment='NDB_TABLE=FULLY_REPLICATED=1' partition by key(a) ;
--#
-- source: suite/ndb/t/ndb_fully_replicated_triggers.test:8
CREATE TABLE t1 (
  a char(10) NOT NULL primary key,
  b int not null,
  unique (b)
) comment='NDB_TABLE=FULLY_REPLICATED=1' ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:20
CREATE TABLE t1(a int not null primary key) ENGINE ndb;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:32
ALTER TABLE t3 ADD COLUMN b int default NULL;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:44
CREATE TABLE t4 ENGINE=NDB AS SELECT * FROM t2;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:64
CREATE TABLE t10(a int primary key) ENGINE ndb;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:96
CREATE TABLE t1(a int not null primary key);
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:101
CREATE TABLE t3 LIKE t10;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:103
ALTER TABLE t10 ADD COLUMN b int default NULL;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:108
CREATE TABLE t4 AS SELECT * FROM t10;
--#
-- source: suite/ndb/t/ndb_global_schema_lock.test:134
DROP TABLE t110;
--#
-- source: suite/ndb/t/ndb_global_schema_lock_error.test:31
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE state = "Waiting for ndbcluster to start";
--#
-- source: suite/ndb/t/ndb_global_schema_lock_error.test:55
CREATE TABLE t4 AS SELECT * FROM t2;
--#
-- source: suite/ndb/t/ndb_global_schema_lock_error.test:63
CREATE TABLE t5 (a INT PRIMARY KEY) TABLESPACE ts1;
--#
-- source: suite/ndb/t/ndb_gsl_ddl_kill.test:13
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  value INT,
  value2 VARCHAR(50),
  INDEX(value, value2)
) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_gsl_ddl_kill.test:20
INSERT INTO t1 VALUES(1, 1, "val1");
--#
-- source: suite/ndb/t/ndb_gsl_ddl_kill.test:60
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.PROCESSLIST
    WHERE STATE LIKE "Waiting for ndbcluster global schema lock";
--#
-- source: suite/ndb/t/ndb_hashmap.test:4
create table t1 (x int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_hashmap.test:7
select fq_name from ndbinfo.dict_obj_info
  where type = 24   and fq_name like '%HASHMAP%-7%';
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:13
CREATE TABLE t1 (
  attr1 INT
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:17
insert into t1 values (0), (1), (2), (3), (4), (1), (1), (1), (2), (2), (2), (3), (3), (3), (NULL), (NULL), (NULL);
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:20
select * from t1 order by attr1;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:23
select * from t1 where attr1 = 1;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:26
select * from t1 where attr1 IS NULL;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:29
select * from t1 where attr1 = 4;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:32
select * from t1 where attr1 = 1000;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:35
update t1 set attr1=7 where attr1=4;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:40
update t1 set attr1=10 where attr1=1;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:44
update t1 set attr1=20 where attr1 IS NULL;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:48
update t1 set attr1=NULL where attr1=20;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:52
delete from t1 where attr1=0;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:57
delete from t1 where attr1 IS NULL;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:65
CREATE TABLE t1 (
  b blob
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:69
insert into t1 values (NULL), (NULL), ('Something'), (''), (REPEAT('Lots', 2000));
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:78
select * from t1 where b='Something';
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:81
select count(*) from t1 where b=REPEAT('Lots', 2000);
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:84
select * from t1 where b='Imaginary';
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:91
CREATE TABLE t1 (
  a int,
  b int, 
  UNIQUE(a)
) ENGINE=NDBCLUSTER;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:98
insert into t1 values (NULL, NULL), (NULL, NULL), (NULL, 1), (1, 1), (2, 2), (3, 3);
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:101
select * from t1 order by a, b;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:104
select * from t1 where a IS NULL order by b;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:110
select * from t1 where a=10;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:113
update t1 set b=12 where a=12;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:117
update t1 set b=4 where a=3;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:121
update t1 set b=2 where a=1;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:125
update t1 set b=14 where a IS NULL;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:131
delete from t1 where a = 999;
--#
-- source: suite/ndb/t/ndb_hidden_pk.test:139
delete from t1 where a IS NULL;
--#
-- source: suite/ndb/t/ndb_import0.test:33
create table t1 (
  a int primary key,
  b int not null
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:92
create table t1ver like t1;
--#
-- source: suite/ndb/t/ndb_import0.test:105
select count(*) from t1 x, t1ver y
where x.a = y.a and x.b = y.b;
--#
-- source: suite/ndb/t/ndb_import0.test:132
create table t2 (
  a int primary key,
  b char(3)
) charset utf8mb4
  engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:138
create table t2ver (
  a int primary key,
  b char(3)
) charset utf8mb4
  engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:154
select count(*) from t2 x, t2ver y
where x.a = y.a
and (x.b = y.b or (x.b is null and y.b is null));
--#
-- source: suite/ndb/t/ndb_import0.test:186
create table t4 (
  a int primary key,
  b int not null
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:225
create table t5a (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:226
create table t5c like t5a;
--#
-- source: suite/ndb/t/ndb_import0.test:252
select count(*) from t5a;
--#
-- source: suite/ndb/t/ndb_import0.test:253
select count(*) from t5c;
--#
-- source: suite/ndb/t/ndb_import0.test:257
delete from t5a;
--#
-- source: suite/ndb/t/ndb_import0.test:258
delete from t5c;
--#
-- source: suite/ndb/t/ndb_import0.test:259
create table t5b like t5a;
--#
-- source: suite/ndb/t/ndb_import0.test:269
select count(*) from t5b;
--#
-- source: suite/ndb/t/ndb_import0.test:274
create table t6 (
  a int primary key,
  b char(5) not null
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:279
create table t6ver like t6;
--#
-- source: suite/ndb/t/ndb_import0.test:303
select count(*) from t6 x, t6ver y
where x.a = y.a and x.b = y.b;
--#
-- source: suite/ndb/t/ndb_import0.test:306
select a from t6
where b like '%"%'
order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:360
create table t7 (
  a int primary key,
  b varbinary(20)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:365
create table t7ver like t7;
--#
-- source: suite/ndb/t/ndb_import0.test:378
select count(*) from t7 x, t7ver y
where x.a = y.a
and (x.b = y.b or (x.b is null and y.b is null));
--#
-- source: suite/ndb/t/ndb_import0.test:390
delete from t7;
--#
-- source: suite/ndb/t/ndb_import0.test:406
select count(*) from t7;
--#
-- source: suite/ndb/t/ndb_import0.test:455
create table t8 (
  a int primary key,
  b varbinary(20)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:460
create table t8ver like t8;
--#
-- source: suite/ndb/t/ndb_import0.test:473
select count(*) from t8 x, t8ver y
where x.a = y.a
and (x.b = y.b or (x.b is null and y.b is null));
--#
-- source: suite/ndb/t/ndb_import0.test:500
create table t9 (
  a int primary key,
  b char(10),
  c char(10)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:506
create table t9ver like t9;
--#
-- source: suite/ndb/t/ndb_import0.test:510
into table t9ver
fields terminated by '::' optionally enclosed by '-'
lines terminated by '===_';
--#
-- source: suite/ndb/t/ndb_import0.test:514
select * from t9ver order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:536
select count(*) from t9 x, t9ver y
where x.a = y.a
and (x.b = y.b or (x.b is null and y.b is null))
and (x.c = y.c or (x.c is null and y.c is null));
--#
-- source: suite/ndb/t/ndb_import0.test:605
SELECT * FROM t6 WHERE a > 30 order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:667
create table t10 (
  a int primary key,
  b int not null,
  c varchar(16) not null
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:697
delete from t10;
--#
-- source: suite/ndb/t/ndb_import0.test:703
create table t10ver like t10;
--#
-- source: suite/ndb/t/ndb_import0.test:712
select count(*) from t10 x, t10ver y
where x.a = y.a and x.b = y.b and x.c = y.c;
--#
-- source: suite/ndb/t/ndb_import0.test:747
create table t11 (
  a varchar(16) null
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:765
SELECT COUNT(*), SUM(a IS NULL), SUM(a = '') FROM t11 ORDER BY a;
--#
-- source: suite/ndb/t/ndb_import0.test:767
delete from t11;
--#
-- source: suite/ndb/t/ndb_import0.test:773
create table t11ver like t11;
--#
-- source: suite/ndb/t/ndb_import0.test:783
SELECT COUNT(*), SUM(a IS NULL), SUM(a = '') FROM t11ver ORDER BY a;
--#
-- source: suite/ndb/t/ndb_import0.test:786
select count(*) from t11 x, t11ver y
where ifnull(x.a,'NULL') = ifnull(y.a,'NULL');
--#
-- source: suite/ndb/t/ndb_import0.test:795
create table t12 (
  a int auto_increment primary key,
  b varchar(16) null
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:805
SELECT COUNT(*), SUM(b IS NULL), SUM(b = '') FROM t12 ORDER BY b;
--#
-- source: suite/ndb/t/ndb_import0.test:807
delete from t12;
--#
-- source: suite/ndb/t/ndb_import0.test:813
create table t12ver like t12;
--#
-- source: suite/ndb/t/ndb_import0.test:823
SELECT COUNT(*), SUM(b IS NULL), SUM(b = '') FROM t12ver ORDER BY b;
--#
-- source: suite/ndb/t/ndb_import0.test:826
select count(*) from t12 x, t12ver y
where ifnull(x.b,'NULL') = ifnull(y.b,'NULL');
--#
-- source: suite/ndb/t/ndb_import0.test:832
select count(*) from t11ver x, t12ver y
where ifnull(x.a,'NULL') = ifnull(y.b,'NULL');
--#
-- source: suite/ndb/t/ndb_import0.test:835
create table t13 (
  a varchar(127) collate utf8mb4_unicode_ci,
  b binary(255),
  primary key(a,b)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:847
create table t14 (
  a varchar(767) collate utf8mb4_unicode_ci primary key,
  b int not null
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import0.test:877
create table t15a (
  a int primary key,
  b tinyint unsigned
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:882
create table t15b (
  a int primary key,
  b smallint unsigned
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:887
create table t15c (
  a int primary key,
  b mediumint unsigned
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:892
create table t15d (
  a int primary key,
  b int unsigned
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:897
create table t15e (
  a int primary key,
  b bigint unsigned
) engine=ndb CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_import0.test:916
select * from t15a order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:932
select * from t15b order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:948
select * from t15c order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:964
select * from t15d order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:980
select * from t15e order by a;
--#
-- source: suite/ndb/t/ndb_import0.test:982
drop table tpersons;
--#
-- source: suite/ndb/t/ndb_import0.test:984
drop table t1, t1ver, t2, t2ver, t4, t5a, t5b, t5c,
           t6, t6ver, t7, t7ver, t8, t8ver, t9, t9ver, t10, t10ver,
           t11, t11ver, t12, t12ver, t13, t14, t15a, t15b, t15c, t15d, t15e;
--#
-- source: suite/ndb/t/ndb_import2.test:50
create table t2 (
  b int not null,
  
  key (b)
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import2.test:56
create table t2ver like t2;
--#
-- source: suite/ndb/t/ndb_import2.test:64
into table t1ver
lines terminated by '\n';
--#
-- source: suite/ndb/t/ndb_import2.test:70
into table t2ver
lines terminated by '\n';
--#
-- source: suite/ndb/t/ndb_import2.test:97
select count(*) from t1ver;
--#
-- source: suite/ndb/t/ndb_import2.test:102
select count(*) from t2ver;
--#
-- source: suite/ndb/t/ndb_import2.test:103
select count(*) from t2 x, t2ver y
where x.b = y.b;
--#
-- source: suite/ndb/t/ndb_import2.test:106
drop table t1, t1ver, t2, t2ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:30
create table t10 (
  a tinyint not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:51
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t10ver";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:52
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t10";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:53
select count(*) from t10ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:54
select count(*) from t10;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:56
select count(*) from t10 x, t10ver y
where x.b = y.b;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:59
drop table t10, t10ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:62
create table t10 (
  a tinyint unsigned not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:94
create table t10 (
  a smallint not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:126
create table t10 (
  a smallint unsigned not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:158
create table t10 (
  a mediumint not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:190
create table t10 (
  a mediumint unsigned not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:222
create table t10 (
  a int not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:254
create table t10 (
  a int unsigned not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:286
create table t10 (
  a bigint not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:318
create table t10 (
  a bigint unsigned not null auto_increment primary key,
  b int,
  c bigint
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:368
create table t3 (
  b int not null,
  
  key bx (b)
) engine=ndb;
