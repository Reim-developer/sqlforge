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
-- source: suite/ndb/t/ndb_import_auto_inc.test:374
create table t3ver like t3;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:386
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t3ver";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:387
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t3";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:388
select count(*) from t3ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:391
select count(*) from t3 x, t3ver y
where x.b = y.b;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:406
create table t12 (
  a smallint,
  b mediumint not null auto_increment primary key,
  c int
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:427
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t12ver";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:428
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t12";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:429
select count(*) from t12ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:430
select count(*) from t12;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:432
select count(*) from t12 x, t12ver y
where x.a = y.a;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:449
create table t13 (
  a int,
  b int,
  c smallint unsigned not null auto_increment primary key
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:455
create table t13ver like t13;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:470
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t13ver";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:471
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t13";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:472
select count(*) from t13ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:473
select count(*) from t13;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:475
select count(*) from t13 x, t13ver y
where x.a = y.a;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:492
create table t14 (
  a mediumint unsigned not null auto_increment primary key,
  b int
) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:497
create table t14ver like t14;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:512
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t14ver";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:513
select AUTO_INCREMENT from information_schema.tables where table_schema="test" and table_name="t14";
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:514
select * from t14ver order by a;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:515
select * from t14 order by a;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:516
select count(*) from t14ver;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:517
select count(*) from t14;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:519
select count(*) from t14 x, t14ver y
where x.b = y.b;
--#
-- source: suite/ndb/t/ndb_import_auto_inc.test:522
drop table t10, t10ver, t3, t3ver, t12, t12ver, t13, t13ver, t14, t14ver;
--#
-- source: suite/ndb/t/ndb_import_missing_ai_column.test:64
create table t1 (a int not null primary key, b int, c bigint) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_missing_ai_column.test:82
create table t1 (a int not null auto_increment primary key, b int, c bigint) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_missing_ai_column.test:83
create table t2 (a int not null auto_increment primary key, b int, c bigint) engine ndb;
--#
-- source: suite/ndb/t/ndb_import_resume.test:8
CREATE TABLE mt
  (i int not null primary key, j mediumint unsigned) engine=ndb;
--#
-- source: suite/ndb/t/ndb_import_resume.test:45
DROP TABLE mt;
--#
-- source: suite/ndb/t/ndb_index.test:7
CREATE TABLE t1 (
  PORT varchar(16) NOT NULL,
  ACCESSNODE varchar(16) NOT NULL,
  POP varchar(48) NOT NULL,
  ACCESSTYPE int unsigned NOT NULL,
  CUSTOMER_ID varchar(20) collate latin1_bin NOT NULL,
  PROVIDER varchar(16),
  TEXPIRE int unsigned,
  NUM_IP int unsigned,
  LEASED_NUM_IP int unsigned,
  LOCKED_IP int unsigned,
  STATIC_DNS int unsigned,
  SUSPENDED_SERVICE int unsigned,
  SUSPENDED_REASON int unsigned,
  BGP_COMMUNITY int unsigned,
  INDEX CUSTOMER_ID_INDEX(CUSTOMER_ID),
  INDEX FQPN_INDEX(POP,ACCESSNODE,PORT),
  PRIMARY KEY(POP,ACCESSNODE,PORT,ACCESSTYPE)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index.test:27
INSERT INTO t1 VALUES ('port67', 'node78', 'pop98', 1, 'kllopmn', 'pr_43', 121212, 1, 2, 3, 8, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_index.test:28
INSERT INTO t1 VALUES ('port67', 'node78', 'pop99', 2, 'klkighh', 'pr_44', 121213, 3, 3, 6, 7, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_index.test:29
INSERT INTO t1 VALUES ('port79', 'node79', 'pop79', 2, 'kpongfaa', 'pr_44', 981213, 2, 4, 10, 11, 2, 99, 1278);
--#
-- source: suite/ndb/t/ndb_index.test:33
select port, accessnode, pop, accesstype  from t1 where port='port67' order by accesstype;
--#
-- source: suite/ndb/t/ndb_index.test:34
select port, accessnode, pop, accesstype  from t1 where port='foo';
--#
-- source: suite/ndb/t/ndb_index.test:37
select port, accessnode, pop, accesstype  from t1 where accessnode='node78' order by accesstype;
--#
-- source: suite/ndb/t/ndb_index.test:38
select port, accessnode, pop, accesstype  from t1 where accessnode='foo';
--#
-- source: suite/ndb/t/ndb_index.test:41
select port, accessnode, pop, accesstype  from t1 where pop='pop98';
--#
-- source: suite/ndb/t/ndb_index.test:44
select port, accessnode, pop, accesstype  from t1 where pop='pop98' order by accesstype;
--#
-- source: suite/ndb/t/ndb_index.test:50
select port, accessnode, pop, accesstype  from t1 where pop='foo';
--#
-- source: suite/ndb/t/ndb_index.test:53
select port, accessnode, pop, accesstype  from t1 where accesstype=1;
--#
-- source: suite/ndb/t/ndb_index.test:54
select port, accessnode, pop, accesstype  from t1 where accesstype=2 order by port;
--#
-- source: suite/ndb/t/ndb_index.test:55
select port, accessnode, pop, accesstype  from t1 where accesstype=98 order by port;
--#
-- source: suite/ndb/t/ndb_index.test:59
select port, accessnode, pop, accesstype  from t1 where customer_id='kllopmn';
--#
-- source: suite/ndb/t/ndb_index.test:60
select port, accessnode, pop, accesstype  from t1 where customer_id='KLLOPMN';
--#
-- source: suite/ndb/t/ndb_index.test:61
select port, accessnode, pop, accesstype  from t1 where customer_id='kLLoPMn';
--#
-- source: suite/ndb/t/ndb_index.test:62
select port, accessnode, pop, accesstype  from t1 where customer_id='foo';
--#
-- source: suite/ndb/t/ndb_index.test:65
select port, accessnode, pop, accesstype  from t1 where provider='pr_43';
--#
-- source: suite/ndb/t/ndb_index.test:66
select port, accessnode, pop, accesstype  from t1 where provider='foo';
--#
-- source: suite/ndb/t/ndb_index.test:69
select port, accessnode from t1 where texpire=121212;
--#
-- source: suite/ndb/t/ndb_index.test:70
select port, accessnode from t1 where texpire=2323;
--#
-- source: suite/ndb/t/ndb_index.test:73
select port, accessnode, pop, accesstype  from t1 where num_ip=1;
--#
-- source: suite/ndb/t/ndb_index.test:74
select port, accessnode, pop, accesstype  from t1 where num_ip=89;
--#
-- source: suite/ndb/t/ndb_index.test:77
select port, accessnode, pop, accesstype  from t1 where leased_num_ip=2;
--#
-- source: suite/ndb/t/ndb_index.test:78
select port, accessnode, pop, accesstype  from t1 where leased_num_ip=89;
--#
-- source: suite/ndb/t/ndb_index.test:81
select port, accessnode, pop, accesstype  from t1 where locked_ip=3;
--#
-- source: suite/ndb/t/ndb_index.test:82
select port, accessnode, pop, accesstype  from t1 where locked_ip=89;
--#
-- source: suite/ndb/t/ndb_index.test:85
select port, accessnode, pop, accesstype  from t1 where static_dns=8;
--#
-- source: suite/ndb/t/ndb_index.test:86
select port, accessnode, pop, accesstype  from t1 where static_dns=89;
--#
-- source: suite/ndb/t/ndb_index.test:89
select port, accessnode, pop, accesstype  from t1 where suspended_service=8;
--#
-- source: suite/ndb/t/ndb_index.test:90
select port, accessnode, pop, accesstype  from t1 where suspended_service=89;
--#
-- source: suite/ndb/t/ndb_index.test:93
select port, accessnode, pop, accesstype  from t1 where suspended_reason=NULL;
--#
-- source: suite/ndb/t/ndb_index.test:94
select port, accessnode, pop, accesstype  from t1 where suspended_reason=89;
--#
-- source: suite/ndb/t/ndb_index.test:95
select port, accessnode, pop, accesstype  from t1 where suspended_reason=0;
--#
-- source: suite/ndb/t/ndb_index.test:98
select port, accessnode, pop, accesstype  from t1 where bgp_community=NULL;
--#
-- source: suite/ndb/t/ndb_index.test:99
select port, accessnode, pop, accesstype  from t1 where bgp_community=89;
--#
-- source: suite/ndb/t/ndb_index.test:100
select port, accessnode, pop, accesstype  from t1 where bgp_community=0;
--#
-- source: suite/ndb/t/ndb_index.test:103
select port, accessnode, pop, accesstype from t1 where port='port67' and accessnode='node78' and pop='pop98' and accesstype=1;
--#
-- source: suite/ndb/t/ndb_index.test:104
select port, accessnode, pop, accesstype from t1 where port='port67' and accesstype=1 and accessnode='node78' and pop='pop98';
--#
-- source: suite/ndb/t/ndb_index.test:105
select port, accessnode, pop, accesstype from t1 where pop='pop98' and port='port67' and accesstype=1 and accessnode='node78';
--#
-- source: suite/ndb/t/ndb_index.test:106
select port, accessnode from t1 where port='foo' and accessnode='foo' and pop='foo' and accesstype=99;
--#
-- source: suite/ndb/t/ndb_index.test:109
select port, accessnode, pop, accesstype from t1 where port='port67' and pop='pop98' and accesstype=1;
--#
-- source: suite/ndb/t/ndb_index.test:110
select port, accessnode, pop, accesstype from t1 where accesstype=1 and accessnode='node78' and pop='pop98';
--#
-- source: suite/ndb/t/ndb_index.test:111
select port, accessnode, pop, accesstype from t1 where  port='port67' and accesstype=1 and accessnode='node78';
--#
-- source: suite/ndb/t/ndb_index.test:112
select port, accessnode from t1 where port='foo' and accessnode='foo' and pop='foo';
--#
-- source: suite/ndb/t/ndb_index.test:116
select port, accessnode, pop, accesstype  from t1 where customer_id='kllopmn' and accesstype=1;
--#
-- source: suite/ndb/t/ndb_index.test:117
select port, accessnode, pop, accesstype  from t1 where customer_id='kllopmn' and accesstype=2;
--#
-- source: suite/ndb/t/ndb_index.test:118
select port, accessnode, pop, accesstype  from t1 where accesstype=2 and customer_id='kllopmn';
--#
-- source: suite/ndb/t/ndb_index.test:121
select port, accessnode, pop, accesstype  from t1 where pop='pop98' and accessnode='node78' and port='port67';
--#
-- source: suite/ndb/t/ndb_index.test:125
select port, accessnode, pop, accesstype  from t1 where pop='pop98' and accessnode='node78' and port='port67' and customer_id='kllopmn';
--#
-- source: suite/ndb/t/ndb_index.test:126
select port, accessnode, pop, accesstype  from t1 where pop='pop98' and accessnode='node78' and port='port67' and customer_id='foo';
--#
-- source: suite/ndb/t/ndb_index.test:133
create table t1 (
a int not null primary key,
c00 int not null, c01 int not null, c02 int not null, c03 int not null, c04 int not null, c05 int not null, c06 int not null, c07 int not null,
c10 int not null, c11 int not null, c12 int not null, c13 int not null, c14 int not null, c15 int not null, c16 int not null, c17 int not null,
c20 int not null, c21 int not null, c22 int not null, c23 int not null, c24 int not null, c25 int not null, c26 int not null, c27 int not null,
c30 int not null, c31 int not null, c32 int not null, c33 int not null, c34 int not null, c35 int not null, c36 int not null, c37 int not null,
c40 int not null, c41 int not null, c42 int not null, c43 int not null, c44 int not null, c45 int not null, c46 int not null, c47 int not null,
c50 int not null, c51 int not null, c52 int not null, c53 int not null, c54 int not null, c55 int not null, c56 int not null, c57 int not null,
c60 int not null, c61 int not null, c62 int not null, c63 int not null, c64 int not null, c65 int not null, c66 int not null, c67 int not null,
c70 int not null, c71 int not null, c72 int not null, c73 int not null, c74 int not null, c75 int not null, c76 int not null, c77 int not null,
unique (c00), unique (c01), unique (c02), unique (c03), unique (c04), unique (c05), unique (c06), unique (c07),
unique (c10), unique (c11), unique (c12), unique (c13), unique (c14), unique (c15), unique (c16), unique (c17),
unique (c20), unique (c21), unique (c22), unique (c23), unique (c24), unique (c25), unique (c26), unique (c27),
unique (c30), unique (c31), unique (c32), unique (c33), unique (c34), unique (c35), unique (c36), unique (c37),
unique (c40), unique (c41), unique (c42), unique (c43), unique (c44), unique (c45), unique (c46), unique (c47),
unique (c50), unique (c51), unique (c52), unique (c53), unique (c54), unique (c55), unique (c56), unique (c57),
unique (c60), unique (c61), unique (c62), unique (c63), unique (c64), unique (c65), unique (c66), unique (c67),
unique (c70), unique (c71), unique (c72), unique (c73), unique (c74), unique (c75), unique (c76)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index.test:154
CREATE TABLE t1 (
a INT NOT NULL AUTO_INCREMENT ,
b INT NOT NULL ,
c VARCHAR ( 11 ) NOT NULL ,
PRIMARY KEY ( a ) ,
INDEX ( b )
) ENGINE = NDB
  COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_index.test:163
INSERT INTO t1 (a ,b ,c) VALUES 
(NULL , '1', 'test'), (NULL , '2', 'test'), (NULL , '1', 'test'), 
(NULL , '2', 'test'), (NULL , '3', 'test'), (NULL , '4', 'test'), 
(NULL , '5', 'test'), (NULL , '6', 'test'), (NULL , '1', 'test'),
(NULL , '1', 'test');
--#
-- source: suite/ndb/t/ndb_index.test:169
explain select count(a) from t1 group by a;
--#
-- source: suite/ndb/t/ndb_index.test:170
explain select count(a) from t1 FORCE INDEX FOR GROUP BY (PRIMARY) group by a;
--#
-- source: suite/ndb/t/ndb_index.test:171
explain select count(b) from t1 group by b;
--#
-- source: suite/ndb/t/ndb_index.test:172
explain select count(b) from t1 FORCE INDEX FOR GROUP BY (b) group by b;
--#
-- source: suite/ndb/t/ndb_index.test:174
explain select distinct a from t1 group by a;
--#
-- source: suite/ndb/t/ndb_index.test:175
explain select distinct b from t1;
--#
-- source: suite/ndb/t/ndb_index.test:176
explain select distinct b from t1 group by b;
--#
-- source: suite/ndb/t/ndb_index.test:179
select count(a) from t1 group by a;
--#
-- source: suite/ndb/t/ndb_index.test:181
select count(a) from t1 FORCE INDEX FOR GROUP BY (PRIMARY) group by a;
--#
-- source: suite/ndb/t/ndb_index.test:183
select count(b) from t1 group by b;
--#
-- source: suite/ndb/t/ndb_index.test:185
select count(b) from t1 FORCE INDEX FOR GROUP BY (b) group by b;
--#
-- source: suite/ndb/t/ndb_index.test:189
select distinct a from t1 group by a;
--#
-- source: suite/ndb/t/ndb_index.test:193
select distinct b from t1 group by b;
--#
-- source: suite/ndb/t/ndb_index.test:206
insert into t1 values
('1',1,'1'), ('2',2,'2'), ('3',3,'3'), ('4',1,'4'), ('5',2,'5'),
('6',3,'6'), ('7',1,'7'), ('8',2,'8'), ('9',3,'9'), ('10',1,'10'), 
('11',2,'11'), ('12',3,'12'), ('13',1,'13'), ('14',2,'14'), ('15',3,'15'),
('16',1,'16'), ('17',2,'17'), ('x',3,'x'), ('y',1,'y'), ('z',2,'z'),
('1000',3,'1000'), ('2000',3,'2000'), ('10000',3,'10000');
--#
-- source: suite/ndb/t/ndb_index.test:214
insert into t1 select concat(vc, '-0'), i, concat(vc2,'-0') from t1;
--#
-- source: suite/ndb/t/ndb_index.test:215
insert into t1 select concat(vc, '-1'), i, concat(vc2,'-1') from t1;
--#
-- source: suite/ndb/t/ndb_index.test:218
insert into t1 select concat('#-', vc), 0, concat('2-',vc2) from t1;
--#
-- source: suite/ndb/t/ndb_index.test:219
insert into t1 select concat('$-', vc), 0, concat('3-',vc2) from t1;
--#
-- source: suite/ndb/t/ndb_index.test:220
insert into t1 select concat('%-', vc), 0, concat('4-',vc2) from t1;
--#
-- source: suite/ndb/t/ndb_index.test:226
explain
select i,vc from t1
  where i>=1 or vc > '0';
--#
-- source: suite/ndb/t/ndb_index.test:231
select i,vc from t1
  where i>=1 or vc > '0';
--#
-- source: suite/ndb/t/ndb_index.test:235
create table t2(vc varchar(16), i int, vc2 varchar(1024)
  , KEY i1(i)
  , KEY i2(vc)
 )  ENGINE=ndbcluster
    COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_index.test:246
explain
select i,vc from t2
  where i>=1 or vc > '0';
--#
-- source: suite/ndb/t/ndb_index.test:251
select i,vc from t2
  where i>=1 or vc > '0';
--#
-- source: suite/ndb/t/ndb_index.test:257
CREATE TABLE inleveroverzicht (
  id int(11) NOT NULL auto_increment,
  klantid int(11) NOT NULL default '0',
  productcode varchar(255) NOT NULL default '0',
  aantal int(11) NOT NULL default '0',
  PRIMARY KEY  (id),
  KEY klantid (klantid),
  KEY `klantid/productcode` (klantid,productcode)
) ENGINE=NDBCLUSTER DEFAULT CHARSET=latin1 AUTO_INCREMENT=34 ;
--#
-- source: suite/ndb/t/ndb_index.test:267
INSERT INTO inleveroverzicht (id, klantid, productcode, aantal) VALUES 
(33, 31, '15674', 11),
(32, 31, '0001256', 1);
--#
-- source: suite/ndb/t/ndb_index.test:271
SELECT * from inleveroverzicht ORDER BY id;
--#
-- source: suite/ndb/t/ndb_index.test:277
DROP TABLE inleveroverzicht;
--#
-- source: suite/ndb/t/ndb_index.test:280
CREATE TABLE indexmerge(
  `id` bigint(20) unsigned NOT NULL,
  `similar_id` bigint(20) unsigned NOT NULL,
  `similarity` varchar(512) NOT NULL,
  PRIMARY KEY (`id`,`similar_id`),
  KEY `fk_similar_id` (`similar_id`),
  KEY `ix_id_similarity` (`id`,`similarity`) USING BTREE
) ENGINE=ndb CHARACTER SET utf8mb3;
--#
-- source: suite/ndb/t/ndb_index.test:289
insert into indexmerge values(1, 2, REPEAT("A",512));
--#
-- source: suite/ndb/t/ndb_index.test:290
insert into indexmerge values(2, 1, REPEAT("B",512));
--#
-- source: suite/ndb/t/ndb_index.test:291
insert into indexmerge values(3, 4, REPEAT("C",512));
--#
-- source: suite/ndb/t/ndb_index.test:292
insert into indexmerge values(4, 3, REPEAT("D",512));
--#
-- source: suite/ndb/t/ndb_index.test:293
insert into indexmerge values(5, 6, REPEAT("E",512));
--#
-- source: suite/ndb/t/ndb_index.test:294
insert into indexmerge values(6, 5, REPEAT("F",512));
--#
-- source: suite/ndb/t/ndb_index.test:295
insert into indexmerge values(7, 8, REPEAT("G",512));
--#
-- source: suite/ndb/t/ndb_index.test:296
insert into indexmerge values(8, 7, REPEAT("H",512));
--#
-- source: suite/ndb/t/ndb_index.test:297
insert into indexmerge values(9, 0, REPEAT("I",512));
--#
-- source: suite/ndb/t/ndb_index.test:298
insert into indexmerge values(0, 9, REPEAT("J",512));
--#
-- source: suite/ndb/t/ndb_index.test:300
delete quick from indexmerge where id = 2 or similar_id = 2;
--#
-- source: suite/ndb/t/ndb_index.test:301
drop table indexmerge;
--#
-- source: suite/ndb/t/ndb_index.test:310
CREATE TABLE t1(
  col1 int unsigned not null primary key AUTO_INCREMENT, col2 int unsigned,
  col3 varchar(27), col4 varchar(27), col5 varchar(27), col6 varchar(27),
  col7 char(27), col8 int unsigned, col9 varchar(27), col10 varchar(27),
  col11 varchar(27), col12 varchar(27), col13 varchar(27),
  col14 varchar(27), col15 smallint unsigned, col16 char(27),
  col17 varchar(27), col18 varchar(27), col19 varchar(27),
  col20 varchar(27), col21 char(27), col22 varchar(27),
  col23 mediumint unsigned, col24 varchar(27), col25 varchar(27),
  col26 char(27), col27 varchar(27), col28 varchar(27), col29 varchar(27),
  col30 varchar(27), col31 varchar(27), col32 bigint, col33 varchar(27),
  col34 varchar(27), col35 smallint unsigned, col36 char(27),
  col37 bigint unsigned, col38 varchar(27), col39 varchar(27),
  col40 varchar(27), col41 varchar(27), col42 bigint, col43 varchar(27),
  col44 varchar(27), col45 smallint unsigned, col46 char(27),
  col47 varchar(27), col48 varchar(27), col49 varchar(27),
  col50 varchar(27), col51 varchar(27), col52 bigint unsigned,
  col53 varchar(27), col54 varchar(27), col55 varchar(27),
  col56 tinyint unsigned, col57 varchar(27), col58 varchar(27),
  col59 varchar(27), col60 tinyint unsigned, col61 int unsigned,
  col62 varchar(27), col63 bigint unsigned, col64 int unsigned,
  col65 varchar(27), col66 char(27), col67 varchar(27), col68 varchar(27),
  col69 varchar(27), col70 varchar(27), col71 varchar(27),
  col72 smallint unsigned, col73 varchar(27), col74 varchar(27),
  col75 varchar(27), col76 char(27), col77 bigint unsigned, col78 varchar(27),
  col79 varchar(27), col80 varchar(27), col81 varchar(27), col82 varchar(27),
  col83 varchar(27), col84 varchar(27), col85 varchar(27), col86 char(27),
  col87 varchar(27), col88 int unsigned, col89 varchar(27), col90 int unsigned,
  col91 varchar(27), col92 tinyint unsigned, col93 varchar(27),
  col94 varchar(27), col95 varchar(27), col96 varchar(27), col97 char(27),
  col98 varchar(27), col99 varchar(27)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index.test:378
CREATE TABLE t1 (
  a int, b int, c int, d int, e int, f int, g int, h int,
  PRIMARY KEY(d,b,c),
  UNIQUE KEY(a)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index.test:388
CREATE TABLE t2 (
  a int, b int,
  PRIMARY KEY(a)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index.test:393
INSERT INTO t1 VALUES
  (1,2,3,4,5,6,7,8),
  (2,2,4,4,5,6,7,9),
  (3,2,5,4,5,6,7,10);
--#
-- source: suite/ndb/t/ndb_index.test:397
INSERT INTO t1hash VALUES
  (1,2,3,4,5,6,7,8),
  (2,2,4,4,5,6,7,9),
  (3,2,5,4,5,6,7,10);
--#
-- source: suite/ndb/t/ndb_index.test:401
INSERT INTO t2 VALUES
  (1,2);
--#
-- source: suite/ndb/t/ndb_index.test:405
SELECT t1.a, t1.h FROM t1, t2
  WHERE t2.a = t1.a   AND
    t1.b = 2 AND t1.c = 3 AND t1.d = 4  ;
--#
-- source: suite/ndb/t/ndb_index.test:410
SELECT t1hash.a, t1hash.h FROM t1hash, t2
  WHERE t2.a = t1hash.a   AND
    t1hash.b = 2 AND t1hash.c = 3 AND t1hash.d = 4  ;
--#
-- source: suite/ndb/t/ndb_index.test:414
DROP TABLE t1,t1hash,t2;
--#
-- source: suite/ndb/t/ndb_index_name_format.test:23
CREATE PROCEDURE show_index_names(table_name varchar(255))
BEGIN
  DECLARE ndb_table_id INT DEFAULT -1;
  
  SELECT id FROM ndbinfo.dict_obj_info
    WHERE fq_name = table_name
      INTO ndb_table_id;
  
  SELECT REPLACE(fq_name, ndb_table_id, '<table_id>') as index_name
    FROM ndbinfo.dict_obj_info
      WHERE parent_obj_id = ndb_table_id ORDER BY index_name;
END$
delimiter ;$

--echo 
--echo 
CREATE TABLE t1_new(
  a int PRIMARY KEY,
  b varchar(255) NOT NULL,
  c int,
  index b_index (b),
  unique index c_unique (c)
) ENGINE = NDB;

--echo 
call show_index_names('test/def/t1_new');

DROP TABLE t1_new;

--echo 

set debug='+d,ndb_index_old_name_format';
CREATE TABLE t1_old(
  a int PRIMARY KEY,
  b varchar(255) NOT NULL,
  c int,
  d int DEFAULT NULL,
  index b_index (b),
  unique index c_unique (c)
) ENGINE = NDB;
CREATE TABLE t2_old(
  a int PRIMARY KEY,
  b varchar(255) NOT NULL,
  c int,
  d int DEFAULT NULL,
  index b_index (b),
  unique index c_unique (c)
) ENGINE = NDB;
CREATE TABLE t3_old(
  a int PRIMARY KEY,
  b varchar(255) NOT NULL,
  c int,
  index b_index (b),
  unique index c_unique (c)
) ENGINE = NDB;
--echo 
set debug = '-d,ndb_index_old_name_format';

--echo 
DROP TABLE t3_old;

--echo 
call show_index_names('test/def/t1_old');

--echo 
INSERT INTO t1_old VALUES (1, "MySQL Server with NDB", 2, 89);
INSERT INTO t1_old (a, b, c) VALUES (11, "Barrier effect", 3);
INSERT INTO t1_old (a, b, c) VALUES
  (12, "The third row", 4),
  (37, "And of course number 37", 7);
SELECT * FROM t1_old WHERE a = 1;
UPDATE t1_old SET b = CONCAT(b, " test") WHERE a = 1;
SELECT * FROM t1_old WHERE a = 1;
REPLACE t1_old (a, b, c) VALUES (12, "Another layer", 10);
SELECT * FROM t1_old WHERE a = 12 ORDER BY a;
DELETE FROM t1_old WHERE a = 11;
SELECT COUNT(*) FROM t1_old;
SELECT b FROM t1_old WHERE b LIKE "MySQL%";
DELETE FROM t1_old ORDER BY b DESC;

--echo 
CREATE INDEX another_b_index ON t1_old (b,c);
call show_index_names('test/def/t1_old');

--echo 
--echo 
RENAME TABLE t1_old TO t1_old_renamed;
--echo 
call show_index_names('test/def/t1_old_renamed');

RENAME TABLE t1_old_renamed TO t1_old;

--echo 
--echo 
CREATE DATABASE test2;
RENAME TABLE t1_old TO test2.t1_old_other_db;
--echo 
call show_index_names('test2/def/t1_old_other_db');

DROP TABLE test2.t1_old_other_db;
DROP DATABASE test2;

--echo 
--echo 
ALTER TABLE t2_old ALGORITHM=inplace, ADD COLUMN e INT DEFAULT NULL;
call show_index_names('test/def/t2_old');

--echo 
--echo 
ALTER TABLE t2_old FORCE;
--echo 
call show_index_names('test/def/t2_old');

DROP TABLE t2_old;
DROP PROCEDURE show_index_names;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:4
drop table if exists t1, test1, test2;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:11
CREATE TABLE t1 (
  a int unsigned NOT NULL PRIMARY KEY,
  b int unsigned not null,
  c int unsigned,
  KEY(b)	
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:18
insert t1 values(1, 2, 3), (2,3, 5), (3, 4, 6), (4, 5, 8), (5,6, 2), (6,7, 2);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:20
select * from t1 where b >= 4 order by b;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:21
select * from t1 where b = 4 order by b;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:22
select * from t1 where b > 4 order by b;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:23
select * from t1 where b < 4 order by b;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:24
select * from t1 where b <= 4 order by b;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:27
select tt1.* from t1 as tt1, t1 as tt2 use index(b) where tt1.b = tt2.b order by tt1.b;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:28
select a, b, c from t1 where a!=2 and c=6;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:29
select a, b, c from t1 where a!=2 order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:40
update t1 set c = 3 where b = 3;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:42
update t1 set c = 10 where b >= 6;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:44
update t1 set c = 11 where b < 5;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:46
update t1 set c = 12 where b > 0;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:48
update t1 set c = 13 where b <= 3;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:50
update t1 set b = b + 1 where b > 4 and b < 7;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:53
update t1 set a = a + 10 where b > 1 and b < 7;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:69
insert t1 values(1, 2, 13), (2,3, 13), (3, 4, 12), (4, 5, 12), (5,6, 12), (6,7, 12);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:73
delete from t1 where b >= 6;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:75
delete from t1 where b < 4;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:77
delete from t1 where b > 5;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:79
delete from t1 where b <= 4;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:88
CREATE TABLE t1 (
  a int unsigned NOT NULL PRIMARY KEY,
  b int unsigned not null,
  c int unsigned not null
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:94
create index a1 on t1 (b, c);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:96
insert into t1 values (1, 2, 13);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:97
insert into t1 values (2,3, 13);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:98
insert into t1 values (3, 4, 12);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:99
insert into t1 values (4, 5, 12);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:100
insert into t1 values (5,6, 12);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:101
insert into t1 values (6,7, 12);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:102
insert into t1 values (7, 2, 1);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:103
insert into t1 values (8,3, 6);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:104
insert into t1 values (9, 4, 12);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:105
insert into t1 values (14, 5, 4);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:106
insert into t1 values (15,5,5);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:107
insert into t1 values (16,5, 6);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:108
insert into t1 values (17,4,4);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:109
insert into t1 values (18,1, 7);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:114
select * from t1 where b<=5 order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:115
select * from t1 where b<=5 and c=0;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:116
insert into t1 values (19,4, 0);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:118
select * from t1 where b=4 and c<=5 order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:119
select * from t1 where b<=4 and c<=5 order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:120
select * from t1 where b<=5 and c=0 or b<=5 and c=2;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:122
select count(*) from t1 where b = 0;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:123
select count(*) from t1 where b = 1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:130
CREATE TABLE t1 (
  a int unsigned NOT NULL PRIMARY KEY,
  b int unsigned,
  c int unsigned,
  KEY bc(b,c)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:137
insert into t1 values(1,1,1),(2,NULL,2),(3,NULL,NULL),(4,4,NULL);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:138
select * from t1 use index (bc) where b IS NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:140
select * from t1 use index (bc)order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:141
select * from t1 use index (bc) order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:142
select * from t1 use index (PRIMARY) where b IS NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:144
select * from t1 use index (bc) where b IS NULL and c IS NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:145
select * from t1 use index (bc) where b IS NULL and c = 2 order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:146
select * from t1 use index (bc) where b < 4 order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:147
select * from t1 use index (bc) where b IS NOT NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:154
create table t1 (
  a int unsigned primary key,
  b int unsigned,
  c char(10),
  key bc (b, c)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:161
insert into t1 values(1,1,'a'),(2,2,'b'),(3,3,'c'),(4,4,'d'),(5,5,'e');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:162
insert into t1 select a*7,10*b,'f' from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:163
insert into t1 select a*13,10*b,'g' from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:164
insert into t1 select a*17,10*b,'h' from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:165
insert into t1 select a*19,10*b,'i' from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:166
insert into t1 select a*23,10*b,'j' from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:167
insert into t1 select a*29,10*b,'k' from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:169
select b, c from t1 where b <= 10 and c <'f' order by b, c;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:170
select b, c from t1 where b <= 10 and c <'f' order by b desc, c desc;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:172
select b, c from t1 where b=4000 and c<'k' order by b, c;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:173
select b, c from t1 where b=4000 and c<'k' order by b desc, c desc;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:174
select b, c from t1 where 1000<=b and b<=100000 and c<'j' order by b, c;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:175
select b, c from t1 where 1000<=b and b<=100000 and c<'j' order by b desc, c desc;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:177
select min(b), max(b) from t1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:183
CREATE TABLE test1 (
SubscrID int(11) NOT NULL auto_increment,
UsrID int(11) NOT NULL default '0',
PRIMARY KEY  (SubscrID),
KEY idx_usrid (UsrID)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:190
INSERT INTO test1 VALUES (2,224),(3,224),(1,224);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:192
CREATE TABLE test2 (
SbclID int(11) NOT NULL auto_increment,
SbcrID int(11) NOT NULL default '0',
PRIMARY KEY  (SbclID),
KEY idx_sbcrid (SbcrID)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:199
INSERT INTO test2 VALUES (3,2),(1,1),(2,1),(4,2);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:200
select * from test1 order by 1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:201
select * from test2 order by 1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:202
SELECT s.SubscrID,l.SbclID FROM test1 s left JOIN test2 l ON
l.SbcrID=s.SubscrID WHERE s.UsrID=224 order by 1, 2;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:204
drop table test1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:205
drop table test2;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:209
create table t1 (
  pk int primary key,
  dt datetime not null,
  da date not null,
  ye year not null,
  ti time not null,
  ts timestamp not null,
  index(dt),
  index(da),
  index(ye),
  index(ti),
  index(ts)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:223
insert into t1 (pk,dt,da,ye,ti,ts) values
  (1, '1901-05-05 23:00:59', '1901-05-05', '1901', '23:00:59', '2001-01-01 23:00:59'),
  (2, '1912-09-05 13:00:59', '1912-09-05', '1912', '13:00:59', '2001-01-01 13:00:59'),
  (3, '1945-12-31 00:00:00', '1945-12-31', '1945', '00:00:00', '2001-01-01 00:00:00'),
  (4, '1955-12-31 00:00:00', '1955-12-31', '1955', '00:00:00', '2001-01-01 00:00:00'),
  (5, '1963-06-06 06:06:06', '1963-06-06', '1963', '06:06:06', '2001-01-01 06:06:06'),
  (6, '1993-06-06 06:06:06', '1993-06-06', '1993', '06:06:06', '2001-01-01 06:06:06'),
  (7, '2001-01-01 10:11:10', '2001-01-01', '2001', '10:11:10', '2001-01-01 10:11:10'),
  (8, '2001-01-01 10:11:11', '2001-01-01', '2001', '10:11:11', '2001-01-01 10:11:11'),
  (9, '2005-01-31 23:59:59', '2005-01-31', '2005', '23:59:59', '2001-01-01 23:59:59');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:235
select count(*)-9 from t1 use index (dt) where dt >  '1900-01-01 00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:236
select count(*)-6 from t1 use index (dt) where dt >= '1955-12-31 00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:237
select count(*)-5 from t1 use index (dt) where dt >  '1955-12-31 00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:238
select count(*)-5 from t1 use index (dt) where dt <  '1970-03-03 22:22:22';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:239
select count(*)-7 from t1 use index (dt) where dt <  '2001-01-01 10:11:11';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:240
select count(*)-8 from t1 use index (dt) where dt <= '2001-01-01 10:11:11';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:241
select count(*)-9 from t1 use index (dt) where dt <= '2055-01-01 00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:244
select count(*)-9 from t1 use index (da) where da >  '1900-01-01';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:245
select count(*)-6 from t1 use index (da) where da >= '1955-12-31';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:246
select count(*)-5 from t1 use index (da) where da >  '1955-12-31';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:247
select count(*)-5 from t1 use index (da) where da <  '1970-03-03';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:248
select count(*)-6 from t1 use index (da) where da <  '2001-01-01';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:249
select count(*)-8 from t1 use index (da) where da <= '2001-01-02';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:250
select count(*)-9 from t1 use index (da) where da <= '2055-01-01';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:253
select count(*)-9 from t1 use index (ye) where ye >  '1900';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:254
select count(*)-6 from t1 use index (ye) where ye >= '1955';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:255
select count(*)-5 from t1 use index (ye) where ye >  '1955';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:256
select count(*)-5 from t1 use index (ye) where ye <  '1970';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:257
select count(*)-6 from t1 use index (ye) where ye <  '2001';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:258
select count(*)-8 from t1 use index (ye) where ye <= '2001';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:259
select count(*)-9 from t1 use index (ye) where ye <= '2055';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:262
select count(*)-9 from t1 use index (ti) where ti >= '00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:263
select count(*)-7 from t1 use index (ti) where ti >  '00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:264
select count(*)-7 from t1 use index (ti) where ti >  '05:05:05';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:265
select count(*)-5 from t1 use index (ti) where ti >  '06:06:06';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:266
select count(*)-5 from t1 use index (ti) where ti <  '10:11:11';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:267
select count(*)-6 from t1 use index (ti) where ti <= '10:11:11';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:268
select count(*)-8 from t1 use index (ti) where ti <  '23:59:59';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:269
select count(*)-9 from t1 use index (ti) where ti <= '23:59:59';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:272
select count(*)-9 from t1 use index (ts) where ts >= '2001-01-01 00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:273
select count(*)-7 from t1 use index (ts) where ts >  '2001-01-01 00:00:00';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:274
select count(*)-7 from t1 use index (ts) where ts >  '2001-01-01 05:05:05';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:275
select count(*)-5 from t1 use index (ts) where ts >  '2001-01-01 06:06:06';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:276
select count(*)-5 from t1 use index (ts) where ts <  '2001-01-01 10:11:11';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:277
select count(*)-6 from t1 use index (ts) where ts <= '2001-01-01 10:11:11';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:278
select count(*)-8 from t1 use index (ts) where ts <  '2001-01-01 23:59:59';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:279
select count(*)-9 from t1 use index (ts) where ts <= '2001-01-01 23:59:59';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:285
create table t1 (
  a int primary key,
  s decimal(12),
  t decimal(12, 5),
  u decimal(12) unsigned,
  v decimal(12, 5) unsigned,
  key (s),
  key (t),
  key (u),
  key (v)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:297
insert into t1 values
  ( 0, -000000000007, -0000061.00003,  000000000061,  0000965.00042),
  ( 1, -000000000007, -0000061.00042,  000000000061,  0000965.00003),
  ( 2, -071006035767,  4210253.00024,  000000000001,  0000001.84488),
  ( 3,  000000007115,  0000000.77607,  000077350625,  0000018.00013),
  ( 4, -000000068391, -0346486.00000,  000000005071,  0005334.00002),
  ( 5, -521579890459, -1936874.00001,  000000000154,  0000003.00018),
  ( 6, -521579890459, -1936874.00018,  000000000154,  0000003.00001),
  ( 7,  000000000333,  0000051.39140,  000000907958,  0788643.08374),
  ( 8,  000042731229,  0000009.00000,  000000000009,  6428667.00000),
  ( 9, -000008159769,  0000918.00004,  000096951421,  7607730.00008);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:309
select count(*)- 5 from t1 use index (s) where s  < -000000000007;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:310
select count(*)- 7 from t1 use index (s) where s <= -000000000007;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:311
select count(*)- 2 from t1 use index (s) where s  = -000000000007;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:312
select count(*)- 5 from t1 use index (s) where s >= -000000000007;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:313
select count(*)- 3 from t1 use index (s) where s  > -000000000007;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:315
select count(*)- 4 from t1 use index (t) where t  < -0000061.00003;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:316
select count(*)- 5 from t1 use index (t) where t <= -0000061.00003;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:317
select count(*)- 1 from t1 use index (t) where t  = -0000061.00003;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:318
select count(*)- 6 from t1 use index (t) where t >= -0000061.00003;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:319
select count(*)- 5 from t1 use index (t) where t  > -0000061.00003;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:321
select count(*)- 2 from t1 use index (u) where u  <  000000000061;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:322
select count(*)- 4 from t1 use index (u) where u <=  000000000061;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:323
select count(*)- 2 from t1 use index (u) where u  =  000000000061;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:324
select count(*)- 8 from t1 use index (u) where u >=  000000000061;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:325
select count(*)- 6 from t1 use index (u) where u  >  000000000061;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:327
select count(*)- 5 from t1 use index (v) where v  <  0000965.00042;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:328
select count(*)- 6 from t1 use index (v) where v <=  0000965.00042;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:329
select count(*)- 1 from t1 use index (v) where v  =  0000965.00042;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:330
select count(*)- 5 from t1 use index (v) where v >=  0000965.00042;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:331
select count(*)- 4 from t1 use index (v) where v  >  0000965.00042;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:338
insert into t1 (a, c) values (1,'aaa'),(3,'bbb');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:339
select count(*) from t1 where c<'bbb';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:348
create table t1 (a int primary key) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:351
delete from t1 where a > 1;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:360
delete from t1 where a > 2;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:374
create table nationaldish (DishID int unsigned NOT NULL AUTO_INCREMENT,
                           CountryCode char(3) NOT NULL,
                           DishTitle varchar(64) NOT NULL,
                           calories smallint unsigned DEFAULT NULL,
                           PRIMARY KEY (DishID),
                           INDEX i USING HASH (countrycode,calories)
                           ) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:383
create table nationaldish (DishID int unsigned NOT NULL AUTO_INCREMENT,
                           CountryCode char(3) NOT NULL,
                           DishTitle varchar(64) NOT NULL,
                           calories smallint unsigned DEFAULT NULL,
                           PRIMARY KEY (DishID)
                           ) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:391
create index i on nationaldish(countrycode,calories) using hash;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:393
drop table nationaldish;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:399
create table t1(c1 varchar(20) primary key, c2 char(20)) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:400
insert into t1(c1,c2) values ('ddd','jg');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:401
select * from t1 where  (c2 < 'b' AND c1 <> 'g')  OR  (c2 <> 'a' AND c1 <> 'd');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:417
insert into t1 values (1,'a'),(2,'y'),(3,'z');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:418
select * from t1 where b = 'b';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:419
select * from t1 where b = 'a';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:425
create table t1 (a int not null, b int not null, primary key (b,a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:426
insert into t1(a,b) values(0,0);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:427
select * from t1 where b < 8 or b >= 8;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:434
create table t1 (
  x varchar(16) not null,
  primary key (x)
)
character set latin1
collate latin1_swedish_ci
engine ndb
partition by key (x) partitions 8;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:444
insert into t1 (x) values ('aaa');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:445
insert into t1 (x) values ('bbb');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:446
insert into t1 (x) values ('ccc');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:447
insert into t1 (x) values ('ddd');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:448
select x from t1 where x like 'aa%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:449
select x from t1 where x like 'aa_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:450
select x from t1 where x like 'bb%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:451
select x from t1 where x like 'bb_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:452
select x from t1 where x like 'cc%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:453
select x from t1 where x like 'cc_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:454
select x from t1 where x like 'dd%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:455
select x from t1 where x like 'dd_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:459
create table t1 (
  x varchar(4) not null,
  primary key (x)
)
character set latin1
collate latin1_swedish_ci
engine ndb
partition by key (x) partitions 8;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:468
insert into t1 (x) values ('aaaa');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:469
insert into t1 (x) values ('bbbb');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:470
insert into t1 (x) values ('cccc');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:471
insert into t1 (x) values ('dddd');
--#
-- source: suite/ndb/t/ndb_index_ordered.test:472
select x from t1 where x like 'aaa%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:473
select x from t1 where x like 'aaa_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:474
select x from t1 where x like 'bbb%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:475
select x from t1 where x like 'bbb_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:476
select x from t1 where x like 'ccc%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:477
select x from t1 where x like 'ccc_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:478
select x from t1 where x like 'ddd%';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:479
select x from t1 where x like 'ddd_';
--#
-- source: suite/ndb/t/ndb_index_ordered.test:488
CREATE TABLE t1 (
  col_int_key int(11) DEFAULT NULL,
  col_varchar_256_unique varchar(256) COLLATE latin1_bin DEFAULT NULL,
  col_int int(11) NOT NULL,
  pk int(11) NOT NULL,
  PRIMARY KEY (col_int,pk),
  KEY col_int_key (col_int_key)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:497
INSERT INTO t1 VALUES
  (8, 'Stockholm',12,19),
  (8, 'Trondheim', 5,13);
--#
-- source: suite/ndb/t/ndb_index_ordered.test:504
SELECT col_varchar_256_unique AS field1, col_int_key AS field2
 FROM t1
 WHERE col_int_key = 8
 ORDER BY field1,field2 limit 1000;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:510
SELECT col_varchar_256_unique AS field1, col_int_key AS field2
 FROM t1
 WHERE col_int_key = 8
 ORDER BY field1,field2 limit 100;
--#
-- source: suite/ndb/t/ndb_index_ordered.test:515
SELECT col_varchar_256_unique AS field1, col_int_key AS field2
 FROM t1
 WHERE col_int_key = 8
 ORDER BY field1,field2 limit 10000;
--#
-- source: suite/ndb/t/ndb_index_unique.test:7
CREATE TABLE t1 (
  a int NOT NULL PRIMARY KEY,
  b int not null,
  c int,
  UNIQUE ib(b)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:14
insert t1 values(1, 2, 3), (2, 3, 5), (3, 4, 6), (4, 5, 8), (5,6, 2), (6,7, 2);
--#
-- source: suite/ndb/t/ndb_index_unique.test:17
insert into t1 values(7,8,3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:18
select * from t1 where b = 4 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:21
insert into t1 values(8, 2, 3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:28
insert into t1 values(1, 2, 3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:31
create unique index ib on t1(b);
--#
-- source: suite/ndb/t/ndb_index_unique.test:39
CREATE TABLE t1 (
  a int unsigned NOT NULL PRIMARY KEY,
  b int unsigned,
  c int unsigned,
  UNIQUE bc(b,c)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:58
insert into t1 values(5,1,1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:73
insert t2 values(1, 2, 3), (2, 3, 5), (3, 4, 6), (4, 5, 8), (5,6, 2), (6,7, 2);
--#
-- source: suite/ndb/t/ndb_index_unique.test:74
select * from t2 where a = 3;
--#
-- source: suite/ndb/t/ndb_index_unique.test:75
select * from t2 where b = 4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:76
select * from t2 where c = 6;
--#
-- source: suite/ndb/t/ndb_index_unique.test:77
insert into t2 values(7,8,3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:78
select * from t2 where b = 4 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:81
insert into t2 values(8, 2, 3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:83
delete from t2 where a = 1;
--#
-- source: suite/ndb/t/ndb_index_unique.test:88
create unique index bi using hash on t2(b);
--#
-- source: suite/ndb/t/ndb_index_unique.test:90
insert into t2 values(9, 3, 1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:106
insert t2 values(1,1,NULL),(2,2,2),(3,3,NULL),(4,4,4),(5,5,NULL),(6,6,6),(7,7,NULL),(8,3,NULL),(9,3,NULL);
--#
-- source: suite/ndb/t/ndb_index_unique.test:108
select * from t2 where c IS NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:109
select * from t2 where b = 3 AND c IS NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:110
select * from t2 where (b = 3 OR b = 5) AND c IS NULL order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:114
explain select * from t2 where (b = 3 OR b = 5) AND c IS NULL AND a < 9 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:115
select * from t2 where (b = 3 OR b = 5) AND c IS NULL AND a < 9 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:179
insert t3 values(1, 2, 3), (2, 3, 5), (3, 4, 6), (4, 5, 8), (5,6, 2), (6,7, 2);
--#
-- source: suite/ndb/t/ndb_index_unique.test:180
select * from t3 where a = 3;
--#
-- source: suite/ndb/t/ndb_index_unique.test:181
select * from t3 where b = 4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:182
select * from t3 where c = 6;
--#
-- source: suite/ndb/t/ndb_index_unique.test:183
insert into t3 values(7,8,3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:184
select * from t3 where b = 4 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:192
CREATE TABLE t1 (
  pk int NOT NULL PRIMARY KEY,
  a int unsigned,
  UNIQUE KEY (a)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:198
insert into t1 values (-1,NULL), (0,0), (1,NULL),(2,2),(3,NULL),(4,4);
--#
-- source: suite/ndb/t/ndb_index_unique.test:200
select * from t1 order by pk;
--#
-- source: suite/ndb/t/ndb_index_unique.test:203
insert into t1 values (5,0);
--#
-- source: suite/ndb/t/ndb_index_unique.test:209
CREATE TABLE t2 (
  pk int NOT NULL PRIMARY KEY,
  a int unsigned,
  b tinyint NOT NULL,
  c VARCHAR(10),
  UNIQUE KEY si(a, c)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:217
insert into t2 values (-1,1,17,NULL),(0,NULL,18,NULL),(1,3,19,'abc');
--#
-- source: suite/ndb/t/ndb_index_unique.test:219
select * from t2 order by pk;
--#
-- source: suite/ndb/t/ndb_index_unique.test:222
insert into t2 values(2,3,19,'abc');
--#
-- source: suite/ndb/t/ndb_index_unique.test:224
delete from t2 where c IS NOT NULL;
--#
-- source: suite/ndb/t/ndb_index_unique.test:234
CREATE TABLE t1 (
  cid smallint(5) unsigned NOT NULL default '0',
  cv varchar(250) NOT NULL default '',
  PRIMARY KEY  (cid),
  UNIQUE KEY cv (cv)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:241
CREATE TABLE t2 (
  cid bigint(20) unsigned NOT NULL auto_increment,
  cap varchar(255) NOT NULL default '',
  PRIMARY KEY  (cid),
  UNIQUE KEY (cid, cap)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:247
INSERT INTO t2 VALUES (NULL,'another dummy');
--#
-- source: suite/ndb/t/ndb_index_unique.test:248
CREATE TABLE t3 (
  gid bigint(20) unsigned NOT NULL auto_increment,
  gn varchar(255) NOT NULL default '',
  must tinyint(4) default NULL,
  PRIMARY KEY  (gid)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:255
CREATE TABLE t4 (
  uid bigint(20) unsigned NOT NULL default '0',
  gid bigint(20) unsigned NOT NULL,
  rid bigint(20) unsigned NOT NULL,
  cid bigint(20) unsigned NOT NULL,
  UNIQUE KEY m (uid,gid,rid,cid)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:262
INSERT INTO t4 VALUES (1,1,2,4);
--#
-- source: suite/ndb/t/ndb_index_unique.test:263
INSERT INTO t4 VALUES (1,1,2,3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:264
INSERT INTO t4 VALUES (1,1,5,7);
--#
-- source: suite/ndb/t/ndb_index_unique.test:265
INSERT INTO t4 VALUES (1,1,10,8);
--#
-- source: suite/ndb/t/ndb_index_unique.test:266
CREATE TABLE t5 (
  rid bigint(20) unsigned NOT NULL auto_increment,
  rl varchar(255) NOT NULL default '',
  PRIMARY KEY  (rid)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:271
CREATE TABLE t6 (
  uid bigint(20) unsigned NOT NULL auto_increment,
  un varchar(250) NOT NULL default '',
  uc smallint(5) unsigned NOT NULL default '0',
  PRIMARY KEY  (uid),
  UNIQUE KEY nc (un,uc)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:279
INSERT INTO t6 VALUES (2,'test2',9);
--#
-- source: suite/ndb/t/ndb_index_unique.test:280
INSERT INTO t6 VALUES (3,'tre',3);
--#
-- source: suite/ndb/t/ndb_index_unique.test:281
CREATE TABLE t7 (
  mid bigint(20) unsigned NOT NULL PRIMARY KEY,
  uid bigint(20) unsigned NOT NULL default '0',
  gid bigint(20) unsigned NOT NULL,
  rid bigint(20) unsigned NOT NULL,
  cid bigint(20) unsigned NOT NULL,
  UNIQUE KEY m (uid,gid,rid,cid)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:289
INSERT INTO t7 VALUES(1, 1, 1, 1, 1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:290
INSERT INTO t7 VALUES(2, 2, 1, 1, 1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:291
INSERT INTO t7 VALUES(3, 3, 1, 1, 1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:292
INSERT INTO t7 VALUES(4, 4, 1, 1, 1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:293
INSERT INTO t7 VALUES(5, 5, 1, 1, 1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:294
INSERT INTO t7 VALUES(6, 1, 1, 1, 6);
--#
-- source: suite/ndb/t/ndb_index_unique.test:295
INSERT INTO t7 VALUES(7, 2, 1, 1, 7);
--#
-- source: suite/ndb/t/ndb_index_unique.test:296
INSERT INTO t7 VALUES(8, 3, 1, 1, 8);
--#
-- source: suite/ndb/t/ndb_index_unique.test:297
INSERT INTO t7 VALUES(9, 4, 1, 1, 9);
--#
-- source: suite/ndb/t/ndb_index_unique.test:298
INSERT INTO t7 VALUES(10, 5, 1, 1, 10);
--#
-- source: suite/ndb/t/ndb_index_unique.test:300
select * from t1 where cv = 'dummy';
--#
-- source: suite/ndb/t/ndb_index_unique.test:301
select * from t1 where cv = 'test';
--#
-- source: suite/ndb/t/ndb_index_unique.test:302
select * from t2 where cap = 'another dummy';
--#
-- source: suite/ndb/t/ndb_index_unique.test:303
select * from t4 where uid = 1 and gid=1 and rid=2 and cid=4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:304
select * from t4 where uid = 1 and gid=1 and rid=1 and cid=4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:305
select * from t4 where uid = 1 order by cid;
--#
-- source: suite/ndb/t/ndb_index_unique.test:306
select * from t4 where rid = 2 order by cid;
--#
-- source: suite/ndb/t/ndb_index_unique.test:307
select * from t6 where un='test' and uc=8;
--#
-- source: suite/ndb/t/ndb_index_unique.test:308
select * from t6 where un='test' and uc=7;
--#
-- source: suite/ndb/t/ndb_index_unique.test:309
select * from t6 where un='test';
--#
-- source: suite/ndb/t/ndb_index_unique.test:310
select * from t7 where mid = 8;
--#
-- source: suite/ndb/t/ndb_index_unique.test:311
select * from t7 where uid = 8;
--#
-- source: suite/ndb/t/ndb_index_unique.test:312
select * from t7 where uid = 1 order by mid;
--#
-- source: suite/ndb/t/ndb_index_unique.test:313
select * from t7 where uid = 4 order by mid;
--#
-- source: suite/ndb/t/ndb_index_unique.test:314
select * from t7 where gid = 4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:315
select * from t7 where gid = 1 order by mid;
--#
-- source: suite/ndb/t/ndb_index_unique.test:316
select * from t7 where cid = 4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:317
select * from t7 where cid = 8;
--#
-- source: suite/ndb/t/ndb_index_unique.test:334
select * from t4 where uid = 1 order by gid,cid;
--#
-- source: suite/ndb/t/ndb_index_unique.test:349
select * from t1 where b=1 and c=1;
--#
-- source: suite/ndb/t/ndb_index_unique.test:350
select * from t1 where b is null and c is null;
--#
-- source: suite/ndb/t/ndb_index_unique.test:351
select * from t1 where b is null and c = 2;
--#
-- source: suite/ndb/t/ndb_index_unique.test:352
select * from t1 where b = 4 and c is null;
--#
-- source: suite/ndb/t/ndb_index_unique.test:353
create table t8 as 
select * from t1 where (b = 1 and c = 1)
                    or (b is null and c is null) 
                    or (b is null and c = 2)
                    or (b = 4 and c is null);
--#
-- source: suite/ndb/t/ndb_index_unique.test:358
select * from t8 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:360
drop table t1, t8;
--#
-- source: suite/ndb/t/ndb_index_unique.test:368
create table t1(
        id integer not null auto_increment,
        month integer not null,
        year integer not null,
        code varchar( 2) not null,
        primary key ( id),
	unique idx_t1( month, code, year)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:377
INSERT INTO t1 (month, year, code) VALUES (4,2004,'12');
--#
-- source: suite/ndb/t/ndb_index_unique.test:378
INSERT INTO t1 (month, year, code) VALUES (5,2004,'12');
--#
-- source: suite/ndb/t/ndb_index_unique.test:380
select * from t1 where code = '12' and month = 4 and year = 2004 ;
--#
-- source: suite/ndb/t/ndb_index_unique.test:386
create table t1 (a int primary key, b varchar(1000) not null, unique key (b))
engine=ndb charset=utf8mb3;
--#
-- source: suite/ndb/t/ndb_index_unique.test:392
select a, sha2(b,256) from t1;
--#
-- source: suite/ndb/t/ndb_index_unique.test:400
create table t1(id int not null) engine = NDB;
--#
-- source: suite/ndb/t/ndb_index_unique.test:458
insert into t1 values 
        (1,1,repeat('B', 500)),
        (2,2,repeat('B', 500)),
        (3,3,repeat('B', 500)),
        (4,4,repeat('B', 500)),
        (5,5,repeat('B', 500)),
        (6,6,repeat('B', 500)),
        (7,7,repeat('B', 500)),
        (8,8,repeat('B', 500)),
        (9,9,repeat('B', 500)),
        (10,10,repeat('B', 500)),
        (11,11,repeat('B', 500)),
        (12,12,repeat('B', 500)),
        (13,13,repeat('B', 500)),
        (14,14,repeat('B', 500)),
        (15,15,repeat('B', 500));
--#
-- source: suite/ndb/t/ndb_index_unique.test:494
insert into t1 values
  (0,0),(1,1),(2,2),(3,3),(4,4),
  (5,null),(6,null),(7,null),(8,null),(9,null);
--#
-- source: suite/ndb/t/ndb_index_unique.test:501
select a from t1 where b is not null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:503
select a from t1 where b is null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:524
insert into t1 values
  (0,0,0),(1,1,1),(2,2,1),(3,3,1),(4,4,2),
  (5,null,0),(6,null,1),(7,null,1),(8,null,1),(9,null,2),
  (10,0,null),(11,1,null),(12,1,null),(13,1,null),(14,2,null),
  (15,null,null),(16,null,null),(17,null,null),(18,null,null),(19,null,null);
--#
-- source: suite/ndb/t/ndb_index_unique.test:533
select a from t1 where b is not null and c = 1 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:535
select a from t1 where b is null and c = 1 order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:537
select a from t1 where b = 1 and c is null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:539
select a from t1 where b is null and c is null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:540
select a from t1 where b is not null and c is null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:541
select a from t1 where b is null and c is not null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:542
select a from t1 where b is not null and c is not null order by a;
--#
-- source: suite/ndb/t/ndb_index_unique.test:565
create table t1 (pk int primary key, a int) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_index_unique.test:567
create table t2 (pk int primary key, uq int, a int, 
   unique key ix(uq,a) USING HASH) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_index_unique.test:571
insert into t2 values
   (0,0,0), (1,1,0), (2,2,0), (3,3,0), (4,4,0),
   (5,5,1), (6,6,1), (7,7,1), (8,8,1), (9,9,1);
--#
-- source: suite/ndb/t/ndb_index_unique.test:578
insert into t1
 select
   t1.pk + t2.pk*10 + t3.pk*100 + t4.pk*1000, t1.a
from
  t2 as t1, t2 as t2, t2 as t3, t2 as t4;
--#
-- source: suite/ndb/t/ndb_index_unique.test:603
explain
SELECT STRAIGHT_JOIN count(*) FROM 
   t1 JOIN t2 ON t2.a=t1.a where t2.uq <=> t1.a+NULL;
--#
-- source: suite/ndb/t/ndb_index_unique.test:606
SELECT STRAIGHT_JOIN count(*) FROM 
   t1 JOIN t2 ON t2.a=t1.a where t2.uq <=> t1.a+NULL;
--#
-- source: suite/ndb/t/ndb_index_unique.test:626
SELECT STRAIGHT_JOIN count(*) FROM
   t1 JOIN t2 ON t2.a=t1.a where t2.uq IS NULL;
--#
-- source: suite/ndb/t/ndb_index_unique.test:635
CREATE TABLE t1 (
  i int
) ENGINE=ndbcluster
COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_index_unique.test:642
CREATE TABLE t2 (
  col_int_unique int,
  UNIQUE KEY ix1 (col_int_unique) USING HASH
) ENGINE=ndbcluster
COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_index_unique.test:650
EXPLAIN SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS TRUE;
--#
-- source: suite/ndb/t/ndb_index_unique.test:655
create temporary table row_counts_at_startup 
       select * 
       from performance_schema.session_status
       WHERE variable_name LIKE 'NDB_API_READ_ROW_COUNT';
--#
-- source: suite/ndb/t/ndb_index_unique.test:661
SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS TRUE;
--#
-- source: suite/ndb/t/ndb_index_unique.test:664
SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS FALSE;
--#
-- source: suite/ndb/t/ndb_index_unique.test:667
SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS UNKNOWN;
--#
-- source: suite/ndb/t/ndb_index_unique.test:670
SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS NOT TRUE;
--#
-- source: suite/ndb/t/ndb_index_unique.test:673
SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS NOT FALSE;
--#
-- source: suite/ndb/t/ndb_index_unique.test:676
SELECT * FROM t1 WHERE i IN
 (SELECT t2.col_int_unique FROM t2) IS NOT UNKNOWN;
--#
-- source: suite/ndb/t/ndb_index_unique.test:683
create temporary table row_counts_at_end
       select * 
       from performance_schema.session_status
       WHERE variable_name LIKE 'NDB_API_READ_ROW_COUNT';
--#
-- source: suite/ndb/t/ndb_index_unique.test:689
select row_counts_at_end.VARIABLE_NAME,
       row_counts_at_end.VARIABLE_VALUE - row_counts_at_startup.VARIABLE_VALUE 
       from row_counts_at_end, row_counts_at_startup 
       where row_counts_at_end.VARIABLE_NAME = row_counts_at_startup.VARIABLE_NAME;
--#
-- source: suite/ndb/t/ndb_index_unique.test:694
drop table row_counts_at_end;
--#
-- source: suite/ndb/t/ndb_index_unique.test:695
drop table row_counts_at_startup;
--#
-- source: suite/ndb/t/ndb_index_unique.test:705
create table t1(
  a int,
  b int,
  unique key uk1(a),
  unique key uk2(b) using hash
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:724
drop index uk1 on t1;
--#
-- source: suite/ndb/t/ndb_index_unique.test:731
drop index uk2 on t1;
--#
-- source: suite/ndb/t/ndb_index_unique.test:754
create table t1(
  a int not null,
  b int not null,
  unique key uk1(a),
  unique key uk2(b)
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:762
create table t2(
  a int,
  constraint fk1 foreign key (a) references t1(a)
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:814
CREATE TABLE t1 (
  a int PRIMARY KEY,
  b int, c int, d int, e int, f int, g int, h int, i int,
  UNIQUE INDEX unique_hgfedcb (h,f,d,e,g,c,b)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:819
CREATE TABLE t2 (
  a int PRIMARY KEY,
  b int
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_index_unique.test:823
INSERT INTO t1 VALUES
  (1,2,3,4,5,6,7,8,40),
  (2,2,4,4,5,6,7,9,41),
  (3,2,5,4,5,6,7,10,42);
--#
-- source: suite/ndb/t/ndb_index_unique.test:831
SELECT t1.i FROM t1, t2
  WHERE t2.a = t1.a   AND
    t1.b = 2 AND t1.c = 3 AND t1.d = 4 AND
    t1.e = 5 AND t1.f = 6 AND t1.g = 7 AND
    t1.h = 8  ;
--#
-- source: suite/ndb/t/ndb_index_unique.test:849
CREATE TABLE t (
  delivery_id bigint unsigned NOT NULL AUTO_INCREMENT,
  msg_id int unsigned NOT NULL,
  auth_login_type char(1) DEFAULT NULL,
  auth_login_id varchar(64),
  PRIMARY KEY (delivery_id),
  UNIQUE KEY msg_id(msg_id,auth_login_type,auth_login_id),
  KEY auth_login_id(auth_login_id)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_index_unique.test:861
insert into t (msg_id, auth_login_type, auth_login_id) values
(4866, '5', '91774132'), (4869, '5', '91884132');
--#
-- source: suite/ndb/t/ndb_index_unique.test:863
insert into t (msg_id, auth_login_type, auth_login_id) values
(4866, '5', '91774134'), (4869, '5', '91884134');
--#
-- source: suite/ndb/t/ndb_index_unique.test:866
insert into t (msg_id, auth_login_type, auth_login_id) values
(4866, '4', '91774133'), (4869, '4', '91884133');
--#
-- source: suite/ndb/t/ndb_index_unique.test:868
insert into t (msg_id, auth_login_type, auth_login_id) values
(4866, '6', '91774133'), (4869, '6', '91884133');
--#
-- source: suite/ndb/t/ndb_index_unique.test:871
insert into t (msg_id, auth_login_type, auth_login_id) values
(4865, '5', '91774133'), (4868, '5', '91774133');
--#
-- source: suite/ndb/t/ndb_index_unique.test:873
insert into t (msg_id, auth_login_type, auth_login_id) values
(4867, '5', '91774133'), (4870, '5', '91774133');
--#
-- source: suite/ndb/t/ndb_index_unique.test:878
insert into t (msg_id, auth_login_type, auth_login_id) select
  msg_id - 4800, auth_login_type, auth_login_id+10 from t;
--#
-- source: suite/ndb/t/ndb_index_unique.test:881
insert into t  (msg_id, auth_login_type, auth_login_id) select
  msg_id + 1000, auth_login_type, auth_login_id+20 from t where msg_id < 100;
--#
-- source: suite/ndb/t/ndb_index_unique.test:883
insert into t  (msg_id, auth_login_type, auth_login_id) select
  msg_id + 2000, auth_login_type, auth_login_id+30 from t where msg_id < 100;
--#
-- source: suite/ndb/t/ndb_index_unique.test:885
insert into t  (msg_id, auth_login_type, auth_login_id) select
  msg_id + 3000, auth_login_type, auth_login_id+40 from t where msg_id < 100;
--#
-- source: suite/ndb/t/ndb_index_unique.test:888
insert into t  (msg_id, auth_login_type, auth_login_id) select
  msg_id + 5000, auth_login_type, auth_login_id+50 from t where msg_id < 100;
--#
-- source: suite/ndb/t/ndb_index_unique.test:890
insert into t  (msg_id, auth_login_type, auth_login_id) select
  msg_id + 6000, auth_login_type, auth_login_id+60 from t where msg_id < 100;
--#
-- source: suite/ndb/t/ndb_index_unique.test:892
insert into t  (msg_id, auth_login_type, auth_login_id) select
  msg_id + 7000, auth_login_type, auth_login_id+70 from t where msg_id < 100;
--#
-- source: suite/ndb/t/ndb_index_unique.test:915
insert into t (msg_id, auth_login_type, auth_login_id) values
  (4866, '5', '81774133'),
  (4869, '5', '81774133');
--#
-- source: suite/ndb/t/ndb_insert.test:14
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  b INT NOT NULL,
  c INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_insert.test:27
INSERT INTO t1 VALUES (0, 0, 0),(2,2,2);
--#
-- source: suite/ndb/t/ndb_insert.test:452
INSERT INTO t1 VALUES 
(-1,-1,-1),(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),(9999,9999,9999);
--#
-- source: suite/ndb/t/ndb_insert.test:464
INSERT INTO t1 VALUES 
(2001,2001,2001),(2002,2002,2002),(2003,2003,2003),(2004,2004,2004),(2005,2005,2005);
--#
-- source: suite/ndb/t/ndb_insert.test:476
INSERT INTO t1 VALUES 
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10);
--#
-- source: suite/ndb/t/ndb_insert.test:482
select * from t1 where pk1=1;
--#
-- source: suite/ndb/t/ndb_insert.test:483
select * from t1 where pk1=10;
--#
-- source: suite/ndb/t/ndb_insert.test:484
select count(*) from t1 where pk1 <= 10 order by pk1;
--#
-- source: suite/ndb/t/ndb_insert.test:521
SELECT * FROM t1 WHERE pk1=10;
--#
-- source: suite/ndb/t/ndb_insert.test:570
INSERT INTO t1 values (4000, 40, 44);
--#
-- source: suite/ndb/t/ndb_insert.test:585
insert into t1 select * from t1 where b < 10 order by pk1;
--#
-- source: suite/ndb/t/ndb_insert.test:587
DELETE FROM t1 WHERE pk1=2;
--#
-- source: suite/ndb/t/ndb_insert.test:590
INSERT IGNORE INTO t1 VALUES(1,2,3),(2,3,4);
--#
-- source: suite/ndb/t/ndb_insert.test:591
select * from t1 where pk1 < 3 order by pk1;
--#
-- source: suite/ndb/t/ndb_insert.test:597
REPLACE INTO t1 values(1, 78, 3);
--#
-- source: suite/ndb/t/ndb_insert.test:600
INSERT INTO t1 VALUES(1,1,1),(3,4,5) ON DUPLICATE KEY UPDATE b=79;
--#
-- source: suite/ndb/t/ndb_insert.test:601
select * from t1 where pk1 < 4 order by pk1;
--#
-- source: suite/ndb/t/ndb_insert.test:603
INSERT INTO t1 VALUES(1,1,1),(3,4,5) ON DUPLICATE KEY UPDATE b=pk1+c;
--#
-- source: suite/ndb/t/ndb_insert.test:606
DELETE FROM t1 WHERE pk1 = 2 OR pk1 = 4 OR pk1 = 6;
--#
-- source: suite/ndb/t/ndb_insert.test:607
INSERT INTO t1 VALUES(1,1,1),(2,2,17),(3,4,5) ON DUPLICATE KEY UPDATE pk1=b;
--#
-- source: suite/ndb/t/ndb_insert.test:608
select * from t1 where pk1 = b and b != c order by pk1;
--#
-- source: suite/ndb/t/ndb_insert.test:612
CREATE UNIQUE INDEX bi ON t1(b);
--#
-- source: suite/ndb/t/ndb_insert.test:616
INSERT INTO t1 VALUES(0,1,0),(21,21,21) ON DUPLICATE KEY UPDATE pk1=b+10,b=b+10;
--#
-- source: suite/ndb/t/ndb_insert.test:625
CREATE TABLE t1(a INT) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_insert.test:628
INSERT IGNORE INTO t1 SELECT a FROM t1;
--#
-- source: suite/ndb/t/ndb_insert.test:635
CREATE UNIQUE INDEX ai ON t1(a);
--#
-- source: suite/ndb/t/ndb_insert.test:638
INSERT IGNORE INTO t1 VALUES (NULL),(2);
--#
-- source: suite/ndb/t/ndb_insert.test:643
CREATE TABLE t1(pk INT NOT NULL PRIMARY KEY, a INT, UNIQUE (a)) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_insert.test:644
INSERT IGNORE INTO t1 VALUES (1,1),(2,2),(3,3);
--#
-- source: suite/ndb/t/ndb_insert.test:645
INSERT IGNORE INTO t1 VALUES (4,NULL),(5,NULL),(6,NULL),(7,4);
--#
-- source: suite/ndb/t/ndb_insert.test:653
create table t1(a int primary key, b int, unique key(b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_insert.test:654
insert ignore into t1 values (1,0), (2,0), (2,null), (3,null);
--#
-- source: suite/ndb/t/ndb_insert.test:663
create table t1(code varchar(64) not null, PRIMARY KEY (code)) ENGINE=NDBCluster;
--#
-- source: suite/ndb/t/ndb_insert.test:665
insert into t1 values ('code');
--#
-- source: suite/ndb/t/ndb_insert.test:684
insert into t1 set id=1, val=23;
--#
-- source: suite/ndb/t/ndb_insert.test:687
select * from t1 where id=1 for update;
--#
-- source: suite/ndb/t/ndb_insert.test:692
insert into t1 set id=1, val=42 on duplicate key update val=42;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:43
create table test.t1 (a int primary key, b int, key(b), c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:57
select * from test.t1 where a < 10 order by a for update;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:74
select * from test.t1 where a=0 for update;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:96
select count(1) as ops from ndbinfo.cluster_operations;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:103
insert into test.t1 values (100,100,100);
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:105
select * from test.t1 where a=2 for update;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:135
select * from test.t1 where c=0 for update;
--#
-- source: suite/ndb/t/ndb_key_protocol_timeout.test:166
select * from test.t1 where c=2 for update;
--#
-- source: suite/ndb/t/ndb_large_metadata.test:15
CREATE TABLE t_big_metadata(
  i int primary key not null,
  j int,
  c1 VARCHAR(800) NOT NULL DEFAULT
	"8uA4CsAQmqiX5W3bmYyQY8KREPeBDEiZfMpCmxkD2eYnhVlrs2UEKn3KwPRG"
	"iIOq7otFdFiYlcAkAIQcvg8cxEc0xb86bTUcxhuhbvPFBxNjvEv5lH3Ji7wo"
	"5oiLkrOAXCEODPoMQDwaupT5AJdwthwKREwSNj20C7Eh08RsdoerIxtLswgC"
	"imF7CQzAx7TYzE5rMSYu3Hf7FiYTFxnOruF4lWytFd6pvZamz9cMKUNIO614"
	"pfycA1vCphFtwAY7x0b8M1IAEjD83K0PYfFPLRGyHfE1aS7OPLGNo0VVSOV6"
	"2vKDg8hcjoTgXsYNJoalE9obfdIiWh7fwIka0ZDSFRpNAfr1rahnd1ZBRaYU"
	"imuY5IzvyUqi4nRotdh1XVhluyxxAkMCSgx6iEonWh1pCdm7tkdWtPOoulMZ"
	"mODaCe5JCk7ERHMFlNGwQuSctcOM97s85cVXGhpeB8jvppWklC8zxd7hwmGm"
	"6nqf1DreGyKxVBJR5P7ly3WqWDOCUu9voyoPdxjsZQkqaZQUeCXy46XLj1Te"
	"w2emE6x5IO42SrSYMKwj71mtGwn3YuuQQQVPoW5gxdlCHMnMzlOTyCVTqtz3"
	"KWljegqnZYgwSSNtTCGm45i48pAytkZ6oXHKNzfCczx7Rwz59LWcOJOO8x4z"
	"KKpKtqMVWUX0Ip5Dh37S5fdcC3PJ23qxo6aVdFZXQqEdH0Lh9FsHZw6hKIfw"
	"hMx8BGFQViCsgUQVU6dMVQdlHD7NteKnCNU2Ahj5VE3R24vFm2BltC2wsLuc"
	"biND6a2rjh4wbI3y0ttD",

  c2 VARCHAR(800) NOT NULL DEFAULT
	"00E1HfjKnBe0yUWFw5XdICrnKEL58I4wIpXfKvhcVPduBqpYaKXYiH1fsgMa"
	"f4U8mETOczkt6foNFo1zuf11TO65TBGhba9JOsAwGCBW2f9CFexMcUMgCLPF"
	"nxny0mtnsVggKycyZRAcZE5RMo3XubRGlcBCY4W4OPAcYKeplBr0RPCOVojS"
	"3MZ4RK7qmJjyZ9Av5Psh9p1c6gQav75nduRic0mgkiRXySVC6oKgsexn6kKr"
	"tqAJKYFUKcFbrOlglrF39azbLMW6svGDcPC17FER4NJ6M7nWc214ZFNhwuNX"
	"1YHQQzrSsEl4LL4SBUvMMlcjDnBhZTApNQWXZaIAw2gMhKPFwzTObAeKNURR"
	"3jT3rHVk9bGuj20n0mvo9G1WbjOr0Nq4S3vhsoQtPI7mPFoFBcWBNHKB8zbI"
	"z1JwoqmS4cDM6eEVcM7bGhMxbNq07f5CADlLIwDNixYkwqIvTpNxPCoimNKx"
	"vpGyUVnFsdcbdEmCrwuzk5QwgzkTpAwiylu4eJh1eqUDbDRpGtAVp8SxaMek"
	"Bc0Zo04sTMyXRBilW47OCiOr5Zp4V6VsIUefukYRKHA1st6GeTrfed7AE6tM"
	"sQj2OPsq8yast0XHDmJFpwHqkcBKEm0Ng67hi50z8tcMKGD1IYZWN5Bu4Ury"
	"iOqaexc5Ba21VijFWqjR17oTpFipjJEu1m51cKrZuRjKs1bmbL0hAHF4pwLk"
	"WSJpeVhp3kPyCu0PMpHpfdJGLIxviAYh2Y5tMB6AGr8xTONnngwlMmwgRjTH"
	"JRLEJf63OLjW5rhvCoKA",

  c3 VARCHAR(800) NOT NULL DEFAULT
	"xxOB6sCllhh7NKuu7SS2yE02s0Hj2LpQuaY24tCmjN7vvaAp3tOnBSnEsR9Y"
	"Sr7Pf3C4gVBWNMdnsThgtvcbDt92BlKXlHuyCaDaFgxLB3qaFcLJODTfAKUv"
	"bvSBSRG3raW8PmdJ9yGE3kfyLC9prqq9QAtwZM77FLNCUfLQyDyIHojUyYk9"
	"ayCPXIrnEkcFADU8hYhojYipZ2BAyfe0odZWUNdmAhKMuANEqgzhsCHMl58u"
	"o213woGC8YsifbgEs2tMQjOUgcXDyeMZmyvFJw6QbbQBwJjT5YDkRFGln9Fr"
	"kRn4fOw0o2swNQYqU10h8ucSelMgyJRL7WQHu0872PLfJ3HraBI1YFb9kl6t"
	"OPTI9iZgkEssnwL0SYgj9mYC0kQeFNtaEJaTdnBGmv925IjsysnZ7SsD7q0o"
	"jYHEHryfXAjDrlxxsMQyS1kQG215TGalSueG985ZkpKQi69MNLfrXTRJcrF2"
	"Lwqrs1sJoUoL3m7itYozKWEw0MCBXvP4AuZ82XFwjDNC587vW1gpLiaSDyu0"
	"E1RuOIP9wGqCU6jOJ4W8wxOnpjOLRSjaIhTIOkwxa3KvPKqHnD0i2exQphK7"
	"tVvhQM5F7IFgmjHOOO3WjlIpvTd3WwTjzQKZWaylvjn00eielZGinPcoemG3"
	"2YLnjkweB8gpTar6Lkj8AKPNvAvYjGLSn0baNTyBSErxYIBg3pPkKrhPl1EG"
	"bBkZu4hRK6mgbUqdpsT9fptMqjD2DLOg6JwNQVcMl7NFuqUa3YTuQkGK6wa6"
	"QMtwwDX6BHYC4HhqJpv5",

  c4 VARCHAR(800) NOT NULL DEFAULT
	"YJhn9RjAG9iOKZruiwxy30avbjZ6VZ8VPLKquD15WmmAijO3gwlPT8lOBG2W"
	"cZkZibAsTvz94ARJUjzB4Gxj8SSBxr8thAYTPdNVItdJhcVVs8LUtD9nYC7e"
	"HYbtfwYmb8oRDqFhAD7X6IMDFEVVPxBTg74tLW8tZXLjjMEAf5JnfcTlVIX9"
	"gAAo8R8KDHVIe4GeJmN2VCeDvl1FfS4mdnOTutxzhsB1HuVk6xRDMr3c9c0J"
	"GCYTSbmPXvkjhywu1tqzFhcGCSsyZtDGmkD0BZR88zKGvwOe0RrHg4L2Pw2N"
	"OaXLDvRDI45HredtqKYfmkJjjfOYlhPLfE1mrLVYlnKEB7OFuqjByNPJvkhn"
	"ysEsMLd3G0arFbQ45pNHe00WRVAI015HhzUE4MBaT8k6XNts14Yxznol4YVz"
	"4LGT2wrQsxyaxkzM2n5kMy0kGtQbKjLkHEL8cS5VkraXsQrb44kwJl25seKd"
	"dWpEXKyvvY2l0OGjpHcfXvKuW4TdRNg1H3cvkzT5VgGPqfLkm5Vlr1jnjvmC"
	"BTeNQK5zGzEmQOuJmtnRdaWDWOTcaCnwWEbUiWLVQ31KpaxvHrpcr4545RZy"
	"wavZFVZ3oDQDABBg2v7HuHBxQlDrE8htN53pvc5JYhTAsNt08zYY6ttZFqfz"
	"Gx3oltyG1R3X5zUzyyLx9gyhQ3HDmYdnjEvgm4yjAxbJ6HpIm2JfzlY9TA1o"
	"l8XU8riVI0u6RqEpGGLoaXhWb02NXhuTnmr7Qy5Z4xjaeJjxc4Tqqgn59wZ7"
	"z6z70NtAqYwZcivGmLqo",

  c5 VARCHAR(800) NOT NULL DEFAULT
	"sCLcebb0JGmBGz9H5t1QOwqKFDuGdhFeT8oGW4PSu1OdyGRLFEkVy4hKB74M"
	"coOPubnqkBiGUYhYMHtPcMNUMuHz1KS8VUGoEMZbzrV41fPd60hCYWnw503Q"
	"zoFHSonDAzCYBfqM6I3OnWCFXR0pphNtKvuI3qYTONNKeQWaOLszjNzuoDPL"
	"KawsDhuwMM29trzi3mV5Dgw9vkJGntYhWSjrtOd6nSoZ5ogGYDb3VI35dH8F"
	"TArGUSvknTS3yds1m5x56kHhbXAW653hgJ2FadvRJHlv7WKBUdFxS8qHQQZN"
	"PpzPYsKS4PKgLFK7i6EDcz3gt23nnBUAUixH9sokOAvjM6IihKMIdMZywgzI"
	"NMZUSxvu3ECuMOzJ15RQGQK2dEEzQB84iOu8JzXnhw40rjHz1faFhfDeCLHO"
	"8D3xIUkWvVVruR8OvjzYmNX5S94XeFE3I9t6cb2RXW90mAAqfsYFFN535nLj"
	"lY0K7dUXfvgfPnmXaDx6lM1tp9CP43YAnzGUQjzOkpdT4gkxc25DxJU3nRZj"
	"On5UHf0tUvGYR4ClPU7HTD5Aa79RXKbh7YJ25o1pO7FAIIWhCPrzvvdQ8zMs"
	"RLMhO8HbXaDN5qBHXeqkftjIx7RZQxvbOtfAHOF9mMgtcWitcbvvTZPacpZ5"
	"zOUohma0Z3TOn9cAHVECOktxUZIHfwgBXOOkoBHGk7s9L8BWGN1aaE9dcP6H"
	"OTDaNKooBZdCXK4xGIIf77BAUL9LX2VvvrfNHMs2q5oYgydF1XKQUbuON6BJ"
	"4MuStZPPezNYdZxGPQJ7",

  c6 VARCHAR(800) NOT NULL DEFAULT
	"9fdN6pZRCD9CYgQ4fNsGykyO9RVfbMQ4MyZnd9ZzHHDbclGIf7IefoigJFf6"
	"STy4valMeol6K5uGBFf5UgT2rmtDlWtkUKbmbSDz75V0wgFNXa0KBJh8SsaR"
	"nZAeDYU4Z6DYVKNrEOmxamxL79N1OoSsuqKZW4wPGT8r6ZSjQS7ctSETQ7R9"
	"gCAfIeONsfNqa8nR4ubaE9ifVq7CUtIeesK744IcoT8ElDI4VkTEfQ4KSC0g"
	"SbDWMMBp7ozcSsZ5EMwuIBiOsACF6zJldghV1AFD28XBze7wm5qncliW2xwL"
	"sFdTrkk4BMvNNaC06X47ODg8Cxs8g8pPlGo6dZRi8LipkRanslHvnkew5QBH"
	"4ZIRcbTuoxDi2LlLK5u1ElBk6sWb7qQZJkbk7OHGkcjNRq8AA9ZJq3yr75dr"
	"d7msvmyqrUvjitBDxoBORXVCrqdtwaiJXf0mVPGEwsBRUW66wC4cSGsZAulh"
	"BRVjT4wi68XJ0wreY9i5P9Z9rdlBqiYVSMInv9n50k0vxNEQ7qYKMqkNpf7Y"
	"cyotmgm80cNxHEtAIDdNy0F7eKn9zzPfKt0xmt7XSZ1PQto00dBYmUFokp61"
	"eKkiKfCHflDR4ph7pUWctpwsJMxyYKYxVVDvCA1mTLDGdPtgdKSwB8vHE3sw"
	"A65qBCSHG5XbTaMkHTgEwZ2zGY4SA9l3oFZgJuzbNW3p1x6UoCY7KHBJmIRP"
	"7UFbPzDIdkEjPOuvcVgcN0wjAWChiAKKqtJKVaQLlpvuIUM2M2edpMkav6po"
	"2c7ivfYujEukYDkmBqnV",

  c7 VARCHAR(800) NOT NULL DEFAULT
	"xQnPyIwCmbR0HFA6mZGwE1DEBlxyC6wGMtmh6GMEulbRO3JnpJvdZ4fyFljM"
	"i9JZMzE8IvIbEnV0CyHqO1jFg6Ab1o4i3ld4W1LffRoyWesNo89MBflpn5SN"
	"SVypsDXje71et9LDTrp4QfByW2SRtcUTDRm2bnsCmzVXtnZf7V8ZyZ6CKTgq"
	"kQOysLMOYsxAcEd5MN2ahwnF4VDKx0KTXIXzrLzYwTvSpM2jMC2PvbK4bZtI"
	"zNc2oZdVOu763FnJ2a9d2JVTbGDl2m7Cj86k31vJPM1CnWiNmp3pa1iwReLz"
	"Fr5wYJdB2ApxCy3zzmHHe2YIrKjceZMjVj3ZqWHrhEqmVFld9C26MXoeo91L"
	"9LI2frpktk47gHlBPL5Inv5Tk43ILgRS96ZTWcXcAaCqDOa47cbSnXJNBpL2"
	"PoRh4ZFlmL2BfnAd4g8HpQIHOjIOLm1RrT5si6Zzs6tUKe9A3KLPyb1Y21e2"
	"JQiAwjVFVYhhbt2JYnucCNkIWz6eGobKm7b088GAfqcS5IvX2KK0ksc690xf"
	"8QcAsqr2bLOlBWYs0VoZQDZJ3DYyttsC52KwwE5o0nbPPQJoudc2WhKGLQBb"
	"6EZ0AmZdGAkmnxyDTqMw1p0yugDD7WVItEPvJIMMEKfpyfdxdKogqksAKzv8"
	"OtBzSxAZrJ4GI2xJLZnvvXVwNrmJC18k4ANvvHb6scrock7r2Np7yA2QVhvJ"
	"oz4HnY3QW5d6NWqXKM5816NTT6uMAOK521whF8XeN22W0aKAKviNylqSryXn"
	"0zf6myR7wdBthYzDg6vw",

  c8 VARCHAR(800) NOT NULL DEFAULT
	"ZckjR1tNoJllwUL7xp0pNre7qbqjENkSLcTAn7UX5dQ5ST4BVG7iRSwoAsHX"
	"J29CVs0PlpZq9dVOqGimnGxuc5QUK4U6rqyfqTAPHxIPlgXcF24chNNS5EQ4"
	"USgZJHiEmB4OKjB0fbhcUbscrXK76LjcF58JAeIXZ6KN5scowHy9SrFufI9M"
	"Ulc4WtW9aRpEwqo83CAkAsYWCxwhc4MDF6XV0gErNCsg6f0Jfr39nt6b75rr"
	"u5AFTOXM1zc8altKSrO3DU6JrPCFnqEMmsxfc8mXaNDncMSL5pWaCkZpoOML"
	"HUMgaAzaxEZNxpbOmcPej5t26jjUrR8ATocB3iqmGX4xEnpHhk4ZBwk9Kr6t"
	"XF4wyY0Bsr8fvfDfQSO2R7Z8L0IqsAZalzbJ3ODyD4sOB1twF56n8Q3Ciepk"
	"cj1lSmq9g8BUj6jXgqppRLUllqnk92ji8ja5lGBwrvxJqA8qrdYV6kCkVgop"
	"XN16sCvzSsL2CrHdPFxeCEEUx4vSBfWjzHHV6UgW3abCv7AlcQ04mcq6YrQi"
	"lckkyWpFPN2hWWcQXdxtHGOMzg1Rbe3vWOtRpxw1EGndkn8EV3R5U2ENDIdG"
	"8qxZg75GJr4sPmbGHPznvq3TjdkIeNlzChxWG4rfBRyV3XHjVu14KTsfQNJy"
	"pbiz9gqn6h33D3pYDCnOZavM7B8nKamRgb5L5blbCUFCoLPM421fcLgLBhYz"
	"7a3wmzn8UDE38m8ttJEq2dwlsu401Oftr9gar2vQEjxZpGzPuiPzTQPzElxC"
	"e0Wzc7xhhBMY9tOcTJFJ"
) character set latin1 engine=ndb;
--#
-- source: suite/ndb/t/ndb_large_metadata.test:150
insert into t_big_metadata(i,j) values (1,101) , (2,102) , (3,103) ;
--#
-- source: suite/ndb/t/ndb_large_metadata.test:154
delete from t_big_metadata where i = 2;
--#
-- source: suite/ndb/t/ndb_large_metadata.test:158
select i,j from t_big_metadata where i = 1;
--#
-- source: suite/ndb/t/ndb_large_metadata.test:170
select i,j,k from t_big_metadata where j < 103;
--#
-- source: suite/ndb/t/ndb_large_metadata.test:174
drop table t_big_metadata;
--#
-- source: suite/ndb/t/ndb_limit.test:29
delete from t2 limit 1;
--#
-- source: suite/ndb/t/ndb_limit.test:32
delete from t2 limit 100;
--#
-- source: suite/ndb/t/ndb_limit.test:35
delete from t2 limit 1000;
--#
-- source: suite/ndb/t/ndb_limit.test:38
update t2 set c=12345678 limit 100;
--#
-- source: suite/ndb/t/ndb_limit.test:39
select count(*) from t2 where c=12345678;
--#
-- source: suite/ndb/t/ndb_limit.test:40
select count(*) from t2 where c=12345678 limit 1000;
--#
-- source: suite/ndb/t/ndb_limit.test:42
select * from t2 limit 0;
--#
-- source: suite/ndb/t/ndb_limit.test:46
CREATE TABLE `t2` (
  `views` int(11) NOT NULL default '0',
  `clicks` int(11) NOT NULL default '0',
  `day` date NOT NULL,
  `hour` tinyint(4) NOT NULL default '0',
  `bannerid` smallint(6) NOT NULL default '0',
  `zoneid` smallint(6) NOT NULL default '0',
  `source` varchar(50) NOT NULL default '',
  PRIMARY KEY  (`day`,`hour`,`bannerid`,`zoneid`,`source`),
  KEY `bannerid_day` (`bannerid`,`day`),
  KEY `zoneid` (`zoneid`)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_limit.test:59
INSERT INTO `t2` VALUES
(  1,0,'2004-09-17', 5,100,100,''),
(  1,0,'2004-09-18', 7,100,100,''),
( 17,0,'2004-09-27',20,132,100,''),
(  4,0,'2004-09-16',23,132,100,''),
( 86,0,'2004-09-18', 7,196,196,''),
( 11,0,'2004-09-16',16,132,100,''),
(140,0,'2004-09-18', 0,100,164,''),
(  2,0,'2004-09-17', 7,132,100,''),
(846,0,'2004-09-27',11,132,164,''),
(  1,0,'2004-09-18', 8,132,100,''),
( 22,0,'2004-09-27', 9,164,132,''),
(711,0,'2004-09-27', 9,100,164,''),
( 11,0,'2004-09-18', 0,196,132,''),
( 41,0,'2004-09-27',15,196,132,''),
( 57,0,'2004-09-18', 2,164,196,'');
--#
-- source: suite/ndb/t/ndb_limit.test:76
SELECT DATE_FORMAT(day, '%Y%m%d') as date, DATE_FORMAT(day, '%d-%m-%Y')
as date_formatted FROM t2 GROUP BY day ORDER BY day DESC;
--#
-- source: suite/ndb/t/ndb_limit.test:79
SELECT DATE_FORMAT(day, '%Y%m%d') as date, DATE_FORMAT(day, '%d-%m-%Y')
as date_formatted FROM t2 GROUP BY day ORDER BY day DESC LIMIT 2;
--#
-- source: suite/ndb/t/ndb_limit_deferred_triggers.test:20
drop table if exists parentt1, childt2, childt3;
--#
-- source: suite/ndb/t/ndb_limit_deferred_triggers.test:23
create table parentt1(
  a int not null,
  b int not null,
  c int not null,
  unique key uk13(c)
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_limit_deferred_triggers.test:102
drop table childt2, childt3;
--#
-- source: suite/ndb/t/ndb_limit_deferred_triggers.test:104
drop table parentt1;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:9
create table t1(
  c1 int not null primary key,
  c2 int not null,
  c3 int not null,
  c4 int not null,
  c5 int not null,
  c6 int not null,
  c7 int not null,
  c8 int not null,
  c9 int not null,
  c10 int not null,
  c11 int not null,
  c12 int not null,
  c13 int not null,
  c14 int not null,
  c15 int not null,
  c16 int not null,
  c17 int not null,
  c18 int not null,
  c19 int not null,
  c20 int not null,
  c21 int not null,
  c22 int not null,
  c23 int not null,
  c24 int not null,
  c25 int not null,
  c26 int not null,
  c27 int not null,
  c28 int not null,
  c29 int not null,
  c30 int not null,
  c31 int not null,
  c32 int not null,
  unique key uk2(c2),
  unique key uk3(c3),
  unique key uk4(c4),
  unique key uk5(c5),
  unique key uk6(c6),
  unique key uk7(c7),
  unique key uk8(c8),
  unique key uk9(c9),
  unique key uk10(c10),
  unique key uk11(c11),
  unique key uk12(c12),
  unique key uk13(c13),
  unique key uk14(c14),
  unique key uk15(c15),
  unique key uk16(c16),
  unique key uk17(c17),
  unique key uk18(c18),
  unique key uk19(c19),
  unique key uk20(c20),
  unique key uk21(c21),
  unique key uk22(c22),
  unique key uk23(c23),
  unique key uk24(c24)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:105
delete from t1 where c1 < 100;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:111
create table parent(
  c1 int not null primary key,
  c2 int not null,
  c3 int not null,
  c4 int not null,
  c5 int not null,
  unique key uk2(c2),
  unique key uk3(c3),
  unique key uk4(c4),
  unique key uk5(c5)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:182
select * from parent where c1=1;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:183
select * from child where c1=1;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:192
select count(*) from parent;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:193
select count(*) from child;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:194
select count(*) from grandchild;
--#
-- source: suite/ndb/t/ndb_limit_trigger_ops.test:206
drop table grandchild;
--#
-- source: suite/ndb/t/ndb_load.test:8
CREATE TABLE t1 (word CHAR(20) NOT NULL PRIMARY KEY) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_load.test:14
CREATE TABLE t1 (word CHAR(20) NOT NULL) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_load.test:28
CREATE TABLE t1 (a int) engine=MyIsam;
--#
-- source: suite/ndb/t/ndb_load.test:34
CREATE PROCEDURE bulkinsert (in num int)
BEGIN
  set @total= num;
  repeat
    insert into t1 values (@total);
    set @total= @total -1;
  until @total = 0 end repeat;
end %

DELIMITER ;%


--echo Insert 15000 rows which should exceed default number
--echo of concurrent operations (include/default_ndbd.cnf)
--echo when trying to move over to ndb.
CALL bulkinsert(15000);

show tables;

SELECT COUNT(*) FROM t1;

SET ndb_use_transactions= 1;

CREATE TABLE t2 (a int) engine=Ndb;

--echo Will fail with too many concurrent operations error
--error 1297, 921, 1296, 1217
INSERT INTO t2 SELECT * FROM t1;

SELECT COUNT(*) FROM t2;

SET ndb_use_transactions= 0;

--echo Should pass as insert is split
--echo into multiple transactions
INSERT INTO t2 SELECT * FROM t1;

SELECT COUNT(*) FROM t2;

DROP PROCEDURE bulkinsert;
DROP TABLE t2;

--echo Now check bulk insert using create .. as select.
SHOW VARIABLES LIKE 'default_storage_engine';

SET default_storage_engine="ndb";

--disable_warnings
CREATE TABLE t2 AS SELECT * FROM t1;
--enable_warnings

SELECT COUNT(*) FROM t2;

DROP TABLE t2;


SET default_storage_engine="InnoDB";

--echo Now check Alter table to Ndb
ALTER TABLE t1 ENGINE= Ndb;

SELECT COUNT(*) FROM t1;

--echo Now check Alter table within Ndb
ALTER TABLE t1 ADD COLUMN extra int default 6;

SELECT COUNT(*) FROM t1;

DROP TABLE t1;
--#
-- source: suite/ndb/t/ndb_loaddatalocal.test:7
create table t1(a int) engine=myisam;
--#
-- source: suite/ndb/t/ndb_loaddatalocal.test:24
create table t1(a int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_loaddatalocal.test:32
insert into t1 values (1), (2), (2), (3);
--#
-- source: suite/ndb/t/ndb_loaddatalocal.test:37
create table t1(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_loaddatalocal.test:45
insert into t1 values (1), (1), (2), (3);
--#
-- source: suite/ndb/t/ndb_loaddatalocal.test:58
insert into t1 values (1), (2), (3), (3);
--#
-- source: suite/ndb/t/ndb_lock.test:7
DROP TABLE IF EXISTS t1,t2,t3,t4,t5,t6,t7;
--#
-- source: suite/ndb/t/ndb_lock.test:20
create table t1 (x integer not null primary key, y varchar(32)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_lock.test:21
insert into t1 values (1,'one'), (2,'two');
--#
-- source: suite/ndb/t/ndb_lock.test:22
select * from t1 order by x;
--#
-- source: suite/ndb/t/ndb_lock.test:47
create table t1 (pk integer not null primary key, u int not null, o int not null, 
                 unique(u), key(o)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_lock.test:49
insert into t1 values (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5);
--#
-- source: suite/ndb/t/ndb_lock.test:52
delete from t1 where pk = 1;
--#
-- source: suite/ndb/t/ndb_lock.test:58
delete from t1 where u = 1;
--#
-- source: suite/ndb/t/ndb_lock.test:64
delete from t1 where o = 1;
--#
-- source: suite/ndb/t/ndb_lock.test:73
create table t1 (x integer not null primary key, y varchar(32), z integer, key(z)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_lock.test:75
insert into t1 values (1,'one',1);
--#
-- source: suite/ndb/t/ndb_lock.test:80
select * from t1 where x = 1 for update;
--#
-- source: suite/ndb/t/ndb_lock.test:90
insert into t1 values (2,'two',2),(3,"three",3);
--#
-- source: suite/ndb/t/ndb_lock.test:97
select * from t1 where x = 2 for update;
--#
-- source: suite/ndb/t/ndb_lock.test:114
select * from t1 where y = 'one' or y = 'three' for update;
--#
-- source: suite/ndb/t/ndb_lock.test:130
select * from t1 where y = 'one' or y = 'three' order by x for update;
--#
-- source: suite/ndb/t/ndb_lock.test:144
select * from t1 where z > 1 and z < 3 for update;
--#
-- source: suite/ndb/t/ndb_lock.test:163
select * from t1 where x = 1 lock in share mode;
--#
-- source: suite/ndb/t/ndb_lock.test:181
select * from t1 where y = 'one' or y = 'three' lock in share mode;
--#
-- source: suite/ndb/t/ndb_lock.test:185
select * from t1 where y = 'one' lock in share mode;
--#
-- source: suite/ndb/t/ndb_lock.test:199
select * from t1 where y = 'one' or y = 'three' order by x lock in share mode;
--#
-- source: suite/ndb/t/ndb_lock.test:215
select * from t1 where z > 1 and z < 3 lock in share mode;
--#
-- source: suite/ndb/t/ndb_lock.test:219
select * from t1 where z = 1 lock in share mode;
--#
-- source: suite/ndb/t/ndb_lock.test:243
create table t3 (id2 int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_lock.test:253
create table t2 (id int, j int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_lock.test:254
insert into t2 values (2, 2);
--#
-- source: suite/ndb/t/ndb_lock.test:255
create table t3 (id int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_lock.test:262
delete t2 from t2, t3 where t2.id = t3.id;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:9
create table parent(a int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:10
create table child(a int, b int, primary key(a,b)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:27
select straight_join count(*) from parent
 join child as c1 on c1.a = parent.b
 join child as c2 on c2.a = parent.b
 join child as c3 on c3.a = parent.b
 join child as c4 on c4.a = parent.b
 join child as c5 on c5.a = parent.b
 join child as c6 on c6.a = parent.b
 join child as c7 on c7.a = parent.b
 join child as c8 on c8.a = parent.b
 join child as c9 on c9.a = parent.b
 join child as c10 on c10.a = parent.b
 join child as c11 on c11.a = parent.b
 join child as c12 on c12.a = parent.b
 join child as c13 on c13.a = parent.b
 join child as c14 on c14.a = parent.b
 join child as c15 on c15.a = parent.b
 join child as c16 on c16.a = parent.b
 where parent.b < 2
;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:61
insert into partitioned values (1,0,0,NULL);
--#
-- source: suite/ndb/t/ndb_many_fragments.test:65
select partition_name,table_rows from information_schema.PARTITIONS where  table_name='partitioned' and table_rows>0;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:69
explain select * from partitioned where server_id=1;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:71
insert into partitioned values (2,0,0,NULL);
--#
-- source: suite/ndb/t/ndb_many_fragments.test:75
select partition_name,table_rows from information_schema.PARTITIONS where  table_name='partitioned' and table_rows>0 order by partition_name limit 1;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:79
explain select * from partitioned where server_id=2;
--#
-- source: suite/ndb/t/ndb_many_fragments.test:81
drop table partitioned;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:18
CREATE TABLE t1 (
  c1 INT PRIMARY KEY AUTO_INCREMENT,
  c2 INT UNSIGNED NOT NULL DEFAULT 0,
  c3 FLOAT DEFAULT 1.5,
  c4 VARCHAR(255) NOT NULL DEFAULT '',
  c5 TIME,
  c6 DATE,
  c7 DATETIME,
  c8 BLOB,
  c9 CHAR(30) DEFAULT 'a',
  c10 VARBINARY(255),
  c11 DECIMAL(5,2),
  c12 DATETIME(6),
  c13 TIMESTAMP(2),
  c14 TIMESTAMP,
  c15 YEAR,
  c16 INT NOT NULL,
  UNIQUE KEY xc2(c2),
  UNIQUE KEY uk(c16) USING HASH,
  INDEX idx(c16)
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:42
INSERT INTO t1 VALUES(1,1,2.5,'a','23:59:59','2018-01-30','2018-01-30 13:46:00','b','c','d',78.3,'2020-06-01 16:36:04.297','2020-06-01 16:36:04.297','2020-06-01 16:36:04','1918',35);
--#
-- source: suite/ndb/t/ndb_metadata_check.test:45
CREATE TABLE t2 (
  c1 INT PRIMARY KEY,
  c2 INT GENERATED ALWAYS AS (c1*c1) VIRTUAL
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:50
INSERT INTO t2(c1) VALUES(2);
--#
-- source: suite/ndb/t/ndb_metadata_check.test:72
INSERT INTO t3 VALUES (10000,325,b'1');
--#
-- source: suite/ndb/t/ndb_metadata_check.test:81
INSERT INTO t4 VALUES (10001);
--#
-- source: suite/ndb/t/ndb_metadata_check.test:83
CREATE TABLE t5 (
  a INT PRIMARY KEY
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:88
INSERT INTO t5 VALUES (15980);
--#
-- source: suite/ndb/t/ndb_metadata_check.test:96
CREATE TABLE t7 (
  a INT PRIMARY KEY,
  b BIT(3) DEFAULT b'111'
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:101
CREATE TABLE t8 (
  a INT PRIMARY KEY
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:108
DROP TABLE t1,t2,t3,t4,t5,t6,t7,t8;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:119
CREATE TABLE parent (
  col1 INT PRIMARY KEY,
  col2 INT,
  UNIQUE p_ukc2(col2)
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:125
CREATE TABLE child (
  c1 INT,
  c2 INT,
  INDEX c_xc1 (c1),
  INDEX c_xc2 (c2),
  CONSTRAINT c_fk1
    FOREIGN KEY (c1)
    REFERENCES parent(col1),
  CONSTRAINT c_fk2
    FOREIGN KEY (c2)
    REFERENCES parent(col2)
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:138
INSERT INTO parent VALUES (1,1);
--#
-- source: suite/ndb/t/ndb_metadata_check.test:140
DROP TABLE child,parent;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:143
CREATE TABLE parent (
  pk INT PRIMARY KEY,
  id1 INT UNIQUE,
  id2 INT UNIQUE,
  id3 INT UNIQUE,
  ref1 INT,
  ref2 INT,
  ref3 INT
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:153
CREATE TABLE child (
  pk INT PRIMARY KEY,
  ref1 INT,
  ref2 INT
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_check.test:166
CREATE TABLE t1 (
  c1 INT PRIMARY KEY,
  c2 INT
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor.test:85
INSERT INTO t3(c1) VALUES(14);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:67
INSERT INTO parent VALUES (3, 30);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:69
DELETE FROM parent WHERE c1 = 1;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:72
INSERT INTO child VALUES (3, 30);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:74
INSERT INTO child VALUES (4, 40);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:79
SELECT * FROM self_ref;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:80
INSERT INTO self_ref VALUES (3, 2);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:82
INSERT INTO self_ref VALUES (4, 5);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_80_minor_fk.test:83
DELETE FROM self_ref WHERE c1 = 1;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_advanced.test:66
ALTER TABLE t1 DROP COLUMN c9;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_advanced.test:67
INSERT INTO t1 VALUES (2,2,2.5,'a','23:59:59','2018-01-30','2018-01-30 13:46:00','b','d');
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_advanced.test:78
INSERT INTO t4(c1) VALUES (3);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_advanced.test:89
INSERT INTO t3 VALUES (2,'b','b',2);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_basic.test:38
INSERT INTO t1 values (4),(5);
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_fk.test:76
SELECT * FROM information_schema.referential_constraints
  WHERE constraint_schema='test'
    AND table_name='child'
  ORDER BY constraint_name ASC;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_fk.test:93
SELECT * FROM information_schema.referential_constraints
  WHERE constraint_schema='test'
    AND table_name='self_ref'
  ORDER BY constraint_name ASC;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_large.test:68
SELECT COUNT(*) FROM information_schema.tables
WHERE table_schema LIKE 'db%';
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_large.test:73
ALTER TABLE db1.t50 DROP COLUMN col2;
--#
-- source: suite/ndb/t/ndb_metadata_upgrade_large.test:75
ALTER TABLE db1.t100 DROP COLUMN col20;
--#
-- source: suite/ndb/t/ndb_mgm.test:41
CREATE TEMPORARY TABLE ndb_mgm_show (a varchar(512)) ENGINE = HEAP;
--#
-- source: suite/ndb/t/ndb_mgm.test:44
FIELDS TERMINATED BY '\n';
--#
-- source: suite/ndb/t/ndb_mgm.test:48
UPDATE ndb_mgm_show SET a = TRIM(TRAILING "\r" FROM a);
--#
-- source: suite/ndb/t/ndb_mgm.test:55
SELECT a as 'ndbd(s)' FROM ndb_mgm_show
  WHERE SUBSTR(a, 4, 3) IN (1, 2);
--#
-- source: suite/ndb/t/ndb_mgm.test:60
SELECT a as 'ndb_mgmd(s)' FROM ndb_mgm_show
  WHERE SUBSTR(a, 4, 3) IN (3);
--#
-- source: suite/ndb/t/ndb_mgm.test:68
SELECT a as 'mysqld(s)' FROM ndb_mgm_show
  WHERE SUBSTR(a, 4, 3)
    IN (16,32,48,49,63,127,192,228,229,230,231,232,233,255)
      ORDER BY LOCATE("accepting", a);
--#
-- source: suite/ndb/t/ndb_mgm.test:75
DROP TABLE ndb_mgm_show;
--#
-- source: suite/ndb/t/ndb_mgm.test:126
select   node_id, count(1) as instances 
  from   ndbinfo.threadblocks 
 where   block_name="BACKUP" 
group by node_id 
having   instances=2;
--#
-- source: suite/ndb/t/ndb_minmax.test:7
CREATE TABLE t1 (
  a int PRIMARY KEY
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_minmax.test:18
select MAX(a) from t1;
--#
-- source: suite/ndb/t/ndb_minmax.test:22
select MIN(a) from t1;
--#
-- source: suite/ndb/t/ndb_minmax.test:33
CREATE TABLE t2 (
  a int PRIMARY KEY,
  b int not null,
  c int not null,
  KEY(b),
  UNIQUE(c)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_minmax.test:41
INSERT INTO t2 VALUES (1, 5, 1);
--#
-- source: suite/ndb/t/ndb_minmax.test:42
INSERT INTO t2 VALUES (2, 2, 7);
--#
-- source: suite/ndb/t/ndb_minmax.test:43
INSERT INTO t2 VALUES (3, 3, 3);
--#
-- source: suite/ndb/t/ndb_minmax.test:44
INSERT INTO t2 VALUES (4, 4, 4);
--#
-- source: suite/ndb/t/ndb_minmax.test:46
INSERT INTO t2 VALUES (6, 6, 6);
--#
-- source: suite/ndb/t/ndb_minmax.test:47
INSERT INTO t2 VALUES (7, 2, 10);
--#
-- source: suite/ndb/t/ndb_minmax.test:48
INSERT INTO t2 VALUES (8, 10, 2);
--#
-- source: suite/ndb/t/ndb_minmax.test:51
select MAX(a) from t2;
--#
-- source: suite/ndb/t/ndb_minmax.test:52
select MAX(b) from t2;
--#
-- source: suite/ndb/t/ndb_minmax.test:53
select MAX(c) from t2;
--#
-- source: suite/ndb/t/ndb_minmax.test:54
select MIN(a) from t2;
--#
-- source: suite/ndb/t/ndb_minmax.test:55
select MIN(b) from t2;
--#
-- source: suite/ndb/t/ndb_minmax.test:56
select MIN(c) from t2;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:10
create table t0(id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:11
create table t1(val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:12
create table t2(id int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:13
create table t3(id int primary key auto_increment, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:14
create table t4(id int primary key, val int default 11001) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:15
create table t5(id int primary key, val text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:16
create table t6(id int primary key, val int unique) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:17
create table t7(id int auto_increment, val1 int, val2 int, primary key(id,val1)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:18
create table t8(id int primary key, val varchar(256))engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:19
create table t9(
  auto int(5) unsigned NOT NULL auto_increment,
  string char(10) default "hello",
  vstring varchar(10) default "hello",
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
  options enum('one','two','three') not null,
  flags set('one','two','three') not null,
  date_field date,
  year_field year,
  time_field time,
  date_time datetime,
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
)engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:89
real_float,real_double, real_decimal,utiny,ushort,umedium,ulong,ulonglong,
  bits,options,flags,date_field,year_field,time_field,date_time)
  values
  (NULL,NULL,10,10,10,10,10,10.1,NULL,NULL,10,10,10,10,10,
   NULL,'two','two',NULL,NULL,NULL,NULL);
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:103
update t0 set val = 12345 where val is null;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:104
update t1 set val = 11 where val = 1;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:105
update t2 set id = 22 where id = 2;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:106
update t3 set val = 33 where id = 3;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:107
update t4 set val = 44 where id = 4;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:108
update t5 set val = REPEAT("123  $#",1000) where id = 5;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:109
update t6 set val = 66 where id = 6;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:110
update t7 set val1 = 77 where id = 7;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:111
update t8 set val = 88 where id = 8;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:112
update t9 set string="bbbb",vstring="bbbb",tiny=-22,short=-22,medium=-22,
long_int=-22,longlong=-22,real_float=22.22,real_double=22.22,real_decimal=22.22,
utiny=22,ushort=22,umedium=22,ulong=22,ulonglong=22, bits=b'010',
options='two',flags='two', date_field='1922-02-22',year_field='1922',
time_field='22:22:22',date_time='1922-02-22 22:22:22' where auto=1;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:136
drop table t9;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:166
select count(1) from t0;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:167
select count(1) from t1;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:168
select count(1) from t2;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:169
select count(1) from t3;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:170
select count(1) from t4;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:171
select count(1) from t5;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:172
select count(1) from t6;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:173
select count(1) from t7;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:174
select count(1) from t8;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:175
select count(1) from t9;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:180
select * from t0 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:181
select * from t1 order by val;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:183
select * from t3 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:184
select * from t4 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:185
select id, sha2(val,256) from t5 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:186
select * from t6 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:187
select * from t7 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:188
select id, sha2(val,256) from t8 order by id;
--#
-- source: suite/ndb/t/ndb_mt_backup_ldms.test:189
select * from t9 order by auto;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:5
create table all_data (id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:6
create table part_data (id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:7
create table all_logs (txt varchar(512)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:8
create table part_logs (txt varchar(512)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:9
create table txt (a varchar(512)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:11
insert into part_data values (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8);
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:16
update part_data set val = 0;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:21
delete from part_data;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:32
select count(*) from part_data join all_data where part_data.id = all_data.id;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:41
update txt set a = TRIM(TRAILING "\r" FROM a);
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:42
insert into part_logs select * from txt where (a like 'INSERT %') or (a like 'UPDATE %') or (a like 'DELETE %');
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:46
select count(*) from part_logs join all_logs where part_logs.txt = all_logs.txt;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:49
insert into all_data select * from part_data;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:50
insert into all_logs select * from part_logs;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:52
delete from part_logs;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:60
drop table part_data;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:61
drop table part_logs;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:62
drop table all_data;
--#
-- source: suite/ndb/t/ndb_mt_backup_parts.test:63
drop table all_logs;
--#
-- source: suite/ndb/t/ndb_multi.test:9
create table t1 (a int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_multi.test:10
create table t2 (a int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_multi.test:47
create table t3 (a int not null primary key, b varchar(22),
c int, last_col text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_multi.test:49
insert into t3 values(1, 'Hi!', 89, 'Longtext column');
--#
-- source: suite/ndb/t/ndb_multi.test:50
create table t4 (pk int primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_multi.test:63
create table t1(c1 int key) ENGINE=InnoDB;
--#
-- source: suite/ndb/t/ndb_multi.test:64
insert into t1 values(1),(3),(5);
--#
-- source: suite/ndb/t/ndb_multi.test:65
select * from t1 order by c1;
--#
-- source: suite/ndb/t/ndb_multi.test:70
insert into t1 values(100),(344),(533);
--#
-- source: suite/ndb/t/ndb_multi.test:97
create table t1(x int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_multi.test:119
create table t2(x int) engine=innodb;
--#
-- source: suite/ndb/t/ndb_multi.test:135
create table `test`.`t1$EX`
 (server_id int unsigned,
  master_server_id int unsigned,
  master_epoch bigint unsigned,
  count int unsigned,
  primary key(server_id, master_server_id,
              master_epoch, count))
  engine ndb;
--#
-- source: suite/ndb/t/ndb_multi.test:154
drop table `test`.`t1$EX`;
--#
-- source: suite/ndb/t/ndb_multi.test:165
create table t1(s char(1)) engine = innodb;
--#
-- source: suite/ndb/t/ndb_multi.test:166
insert into t1 values ("a"),("b"),("c");
--#
-- source: suite/ndb/t/ndb_multi.test:178
create table t1(s char(1)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_multi.test:179
insert into t1 values ("d"),("e"),("f");
--#
-- source: suite/ndb/t/ndb_multi.test:186
select * from t1 order by s;
--#
-- source: suite/ndb/t/ndb_multi.test:196
insert into t1 values ("g"),("h"),("i");
--#
-- source: suite/ndb/t/ndb_multi.test:220
create table t1(a int) engine innodb;
--#
-- source: suite/ndb/t/ndb_multi.test:221
insert into t1 values(37);
--#
-- source: suite/ndb/t/ndb_multi.test:241
create table mysql.dummy(a int primary key, b int) engine=innodb;
--#
-- source: suite/ndb/t/ndb_multi.test:245
drop table mysql.dummy;
--#
-- source: suite/ndb/t/ndb_multi.test:273
Select count(*) from tmp_db.t1;
--#
-- source: suite/ndb/t/ndb_multi.test:276
DROP TABLE tmp_db.t1;
--#
-- source: suite/ndb/t/ndb_multi_row.test:71
drop table if exists t1, t3, t4;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:7
CREATE TABLE t1 (
  a int(11) NOT NULL,
  b int(11) DEFAULT NULL,
  c varchar(64) DEFAULT NULL,
  PRIMARY KEY (a),
  UNIQUE KEY c (c),
  KEY b (b)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:16
CREATE TABLE t2 (
  a int(11) NOT NULL,
  b text,
  PRIMARY KEY (a)
) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:22
INSERT INTO t1 VALUES (1,3,'test3'),(2,2,'test2'),(3,1,'test1');
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:23
INSERT INTO t2 VALUES (1,''),(2,''),(3,'');
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:25
delete t1,t2 from t1,t2 where t1.b=t2.a and t1.c='test1';
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:26
delete t1,t2 from t1,t2 where t1.b=t2.a and t1.c='test2';
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:27
delete t1,t2 from t1,t2 where t1.b=t2.a and t1.c='test3';
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:28
select * from t1,t2;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:36
CREATE TABLE t1 (a int(11) NOT NULL, b int(11) DEFAULT NULL, c
varchar(64) DEFAULT NULL, d char(10), j int, PRIMARY KEY (a),
UNIQUE KEY c (c),  KEY b (b)) ENGINE=ndbcluster DEFAULT
CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:40
CREATE TABLE t2 (  e int(11) NOT NULL,  f char(10),  PRIMARY KEY
(e)) ENGINE=ndbcluster DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:42
CREATE TABLE t3 (t3_id int(11) NOT NULL AUTO_INCREMENT,g int(11)
DEFAULT NULL,  h char(10), PRIMARY KEY (t3_id)) ENGINE=ndbcluster
DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:47
INSERT INTO t1 VALUES (11,1,'test1', 'hei1',111),(22,2,'test2',
'hei2',222),(33,3,'test3', 'hei3',333);
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:49
INSERT INTO t2 VALUES (1,'xx'),(2,'yy'),(3,'zz');
--#
-- source: suite/ndb/t/ndb_multi_update_delete.test:56
update t1,t2 set t1.d=t2.f where t1.b=t2.e and t1.c='test1';
--#
-- source: suite/ndb/t/ndb_native_default_support.test:64
INSERT INTO t1 VALUES(
  10, 10, 10.0, 10.0, 10.0,
  "nnnnn", "nnnnn", "nnnnn", "nnnnn", "nnnnn", "nnnnn", 
  "2008-11-16 08:13:32");
--#
-- source: suite/ndb/t/ndb_native_default_support.test:68
INSERT INTO t1(i, ch) VALUES(11, "mmm");
--#
-- source: suite/ndb/t/ndb_native_default_support.test:70
SELECT i, j, f, d, d2, ch, vch, HEX(b), HEX(vb), HEX(blob1), text1, timestamp_c FROM t1 ORDER BY i;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:72
UPDATE t1 SET ch = "xxx" WHERE i = 10;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:76
UPDATE t1 SET blob1 = "yyy" WHERE j = 10;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:80
REPLACE INTO t1(i, j, ch) VALUES(1, 1, "zzz");
--#
-- source: suite/ndb/t/ndb_native_default_support.test:81
REPLACE INTO t1(i, j, ch) VALUES(20, 20, "www");
--#
-- source: suite/ndb/t/ndb_native_default_support.test:85
DELETE FROM t1 WHERE i > 9;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:100
INSERT INTO bit1(b1,b4) VALUES(B'101',B'111');
--#
-- source: suite/ndb/t/ndb_native_default_support.test:101
SELECT pk,BIN(b1),BIN(b2),BIN(b3),BIN(b4),BIN(b5) FROM bit1 ORDER BY pk;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:103
UPDATE bit1 SET b5=B'11111' WHERE pk = 1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:104
REPLACE INTO bit1(pk, b3) VALUES(2, B'1');
--#
-- source: suite/ndb/t/ndb_native_default_support.test:105
REPLACE INTO bit1(pk, b3) VALUES(6, B'101');
--#
-- source: suite/ndb/t/ndb_native_default_support.test:108
DELETE FROM bit1 WHERE pk = 2;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:117
ALTER TABLE t1 ADD COLUMN ch2 CHAR(30) DEFAULT "alter table";
--#
-- source: suite/ndb/t/ndb_native_default_support.test:119
SELECT i, j, f, d, d2, ch, vch, HEX(b), HEX(vb), HEX(blob1), text1, timestamp_c, ch2 FROM t1 ORDER BY i;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:133
ALTER TABLE t1 ADD COLUMN ch3 CHAR(3) DEFAULT "alter table";
--#
-- source: suite/ndb/t/ndb_native_default_support.test:148
DROP TABLE t1, bit1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:177
INSERT INTO t1(i, ch) VALUES(99, "restore");
--#
-- source: suite/ndb/t/ndb_native_default_support.test:179
INSERT INTO bit1(pk, b5) VALUES(99, B'11111111');
--#
-- source: suite/ndb/t/ndb_native_default_support.test:190
SELECT i, j, f, d, d2, ch, vch, HEX(b), HEX(vb), HEX(blob1), text1, timestamp_c, ch2 FROM t1 WHERE i >= (SELECT MAX(i) FROM t1) ORDER BY i;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:244
UPDATE bit1 SET b5=b'1111111' WHERE pk = 1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:245
REPLACE INTO bit1(pk, b3) VALUES(6, B'110011');
--#
-- source: suite/ndb/t/ndb_native_default_support.test:249
DROP TABLE bit1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:263
INSERT INTO t2 VALUES(10, 10, 10.0, 10.0);
--#
-- source: suite/ndb/t/ndb_native_default_support.test:264
SELECT * FROM t2 ORDER BY i;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:354
INSERT INTO variant (a) VALUES (1);
--#
-- source: suite/ndb/t/ndb_native_default_support.test:356
SELECT * from variant;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:357
DROP TABLE variant;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:400
INSERT INTO variant (a,c) VALUES (1,1);
--#
-- source: suite/ndb/t/ndb_native_default_support.test:402
UPDATE variant SET c=2;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:464
UPDATE variant SET b=20100603000001;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:632
SELECT i, j, f, d, d2, ch, HEX(b), HEX(vb), HEX(blob1), text1, timestamp_c, newOne, newTwo from t1 order by i;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:634
drop table bit1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:641
CREATE TABLE t1 (  
  `i` int(11) NOT NULL AUTO_INCREMENT,
  `j` bigint NOT NULL DEFAULT '6', 
  `f` float NOT NULL DEFAULT '6.6',
  `d` double DEFAULT '8.8',
  `d2` double NOT NULL,
  `ch` char(19) DEFAULT 'aaa',
  `b` binary(19) DEFAULT 'ccc\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `vb` varbinary(19) DEFAULT 'ddd',
  `blob1` blob,
  `text1` text,
  `timestamp_c` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `newOne` varchar(256) DEFAULT 'Comment field default',
  PRIMARY KEY (`i`)
) ENGINE=ndbcluster AUTO_INCREMENT=18446744073709551615 DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:660
SELECT i, j, f, d, d2, ch, HEX(b), HEX(vb), HEX(blob1), text1, timestamp_c, newOne from t1 order by i;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:667
CREATE TABLE t1 (  
  `i` int(11) NOT NULL AUTO_INCREMENT,
  `j` bigint NOT NULL DEFAULT '20', 
  `f` float NOT NULL DEFAULT '6.66',
  `d` double DEFAULT '8.88',
  `d2` double NOT NULL DEFAULT '9.99',
  `ch` char(19) DEFAULT 'aaaZZZ',
  `b` binary(19) DEFAULT 'ccccc\0\0\0\0\0\0\0\0\0\0\0\0\0\0',
  `vb` varbinary(19) DEFAULT 'dddDDDddd',
  `blob1` blob,
  `text1` text,
  `timestamp_c` timestamp NOT NULL DEFAULT 20100608133131,
  `newOne` varchar(256),
  PRIMARY KEY (`i`)
) ENGINE=ndbcluster AUTO_INCREMENT=18446744073709551615 DEFAULT CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:696
CREATE TABLE t1 (
  fid smallint(6) unsigned NOT NULL DEFAULT '0',
  f01 text NOT NULL,
  f02 varchar(255) NOT NULL DEFAULT '',
  f03 text NOT NULL DEFAULT '',
  PRIMARY KEY (fid)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_native_default_support.test:719
select fid, isnull(f01), isnull(f02), isnull(f03) from t1;
--#
-- source: suite/ndb/t/ndb_no_rb_fragment_count_desc.test:5
create table t1 (a bigint, primary key (a)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_no_rb_fragment_count_desc.test:6
create table t2 (a bigint, primary key (a)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_no_rb_fragment_count_desc.test:8
create table t3 (a bigint, primary key (a)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM";
--#
-- source: suite/ndb/t/ndb_no_rb_fragment_count_desc.test:10
create table t4 (a bigint, primary key (a)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_NODE";
--#
-- source: suite/ndb/t/ndb_no_rb_fragment_count_desc.test:12
create table t5 (a bigint, primary key (a)) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_NODE";
--#
-- source: suite/ndb/t/ndb_one_fragment.test:11
create table t1 (a int primary key) engine=memory;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:24
create table t2 (a int primary key) engine=memory;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:25
insert into t2 select a from t1;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:29
explain select if(isnull(t1.a),t2.a,NULL) missed, count(*) row_count from t2 left join t1 on t1.a=t2.a group by if(isnull(t1.a),t2.a,NULL);
--#
-- source: suite/ndb/t/ndb_one_fragment.test:32
select if(isnull(t1.a),t2.a,NULL) missed, count(*) row_count from t2 left join t1 on t1.a=t2.a group by if(isnull(t1.a),t2.a,NULL);
--#
-- source: suite/ndb/t/ndb_one_fragment.test:48
insert ignore into t1 select a from t2 limit      0, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:49
insert ignore into t1 select a from t2 limit  10000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:50
insert ignore into t1 select a from t2 limit  20000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:51
insert ignore into t1 select a from t2 limit  30000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:52
insert ignore into t1 select a from t2 limit  40000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:53
insert ignore into t1 select a from t2 limit  50000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:54
insert ignore into t1 select a from t2 limit  60000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:55
insert ignore into t1 select a from t2 limit  70000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:56
insert ignore into t1 select a from t2 limit  80000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:57
insert ignore into t1 select a from t2 limit  90000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:58
insert ignore into t1 select a from t2 limit 100000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:59
insert ignore into t1 select a from t2 limit 110000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:60
insert ignore into t1 select a from t2 limit 120000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:61
insert ignore into t1 select a from t2 limit 130000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:62
insert ignore into t1 select a from t2 limit 140000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:63
insert ignore into t1 select a from t2 limit 150000, 10000;
--#
-- source: suite/ndb/t/ndb_one_fragment.test:86
select max(used_pages) into @data_memory_pages
  from ndbinfo.memoryusage where memory_type = 'Data memory';
--#
-- source: suite/ndb/t/ndb_optimize_table.test:3
CREATE TABLE t1 (
  pk INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
  attr1 VARCHAR(1024),
  attr2 VARBINARY(1024),
  attr3 TEXT
) ROW_FORMAT=DYNAMIC ENGINE=ndbcluster CHARACTER SET latin1;
--#
-- source: suite/ndb/t/ndb_optimize_table.test:10
CREATE UNIQUE INDEX ui on t1(pk,attr1,attr2);
--#
-- source: suite/ndb/t/ndb_optimize_table.test:24
insert into t1(attr1, attr2, attr3)
    values (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val),
           (@val, @val2, @val);
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:5
SELECT @global_start_value;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:31
SELECT @@global.ndb_optimized_node_selection;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:42
create table t1 (a int primary key, b int) engine=ndb comment="NDB_TABLE=READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:47
create table t1 (a int primary key, b int) engine=ndb comment="NDB_TABLE=READ_BACKUP=1";
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:52
create table t1 (a int primary key, b int) engine=ndb comment="NDB_TABLE=FULLY_REPLICATED=1";
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:55
insert into t1 values (0,0), (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8), (9,9);
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:57
create table basecounts (node_id int primary key, transcount int) engine=innodb;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:72
select * from test.t1 where a=0;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:74
delete from basecounts;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:75
insert into basecounts
          select node_id, sum(val)
            from ndbinfo.counters
           where counter_name="TRANSACTIONS"
        group by node_id;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:102
update test.t1 set b=2 where a=0;
--#
-- source: suite/ndb/t/ndb_optimized_node_selection.test:150
drop table basecounts;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:47
INSERT INTO dt_1 VALUES
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
    (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:68
SELECT COUNT(*) AS "Records inserted into dt_1" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:87
DELETE FROM dt_1 WHERE member_id = 2;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:107
SELECT COUNT(*) AS "Records in dt_1 after delete" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:126
UPDATE dt_1 SET member_id = 6 WHERE member_id = 5;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:146
SELECT COUNT(*) AS "Records in dt_1 after update" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:158
DROP TABLE dt_2;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:161
SELECT COUNT(*) AS "Number of rows before node restart" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:200
SELECT COUNT(*) AS "Number of rows after node restart" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:203
INSERT INTO dt_1 VALUES (2),(3),(4),(5);
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:204
SELECT COUNT(*) as "Number of rows after four more rows inserted" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:217
DELETE FROM dt_1 WHERE member_id = 1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:237
SELECT COUNT(*) AS "Records in dt_1 after second delete" FROM dt_1;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:248
SELECT * FROM dt_2;
--#
-- source: suite/ndb/t/ndb_parallel_undo_log.test:251
DROP TABLE dt_1;
--#
-- source: suite/ndb/t/ndb_partition_error.test:47
UPDATE t1 SET id=5 WHERE id=2;
--#
-- source: suite/ndb/t/ndb_partition_error.test:60
insert into t1 values (NULL,1,1);
--#
-- source: suite/ndb/t/ndb_partition_error.test:83
INSERT INTO t1 VALUES(2147483647);
--#
-- source: suite/ndb/t/ndb_partition_error.test:84
INSERT INTO t1 VALUES(-2147483648);
--#
-- source: suite/ndb/t/ndb_partition_error.test:110
INSERT INTO t1 VALUES(256);
--#
-- source: suite/ndb/t/ndb_partition_hash.test:17
CREATE TABLE t1 (
  ol_o_id int NOT NULL,
  ol_d_id int NOT NULL,
  ol_w_id int NOT NULL,
  ol_number int NOT NULL,
  ol_tmp int,
  PRIMARY KEY (ol_w_id, ol_d_id, ol_o_id, ol_number)
) ENGINE=NDB
PARTITION BY HASH (ol_w_id);
--#
-- source: suite/ndb/t/ndb_partition_hash.test:27
insert into t1 values (1,0,0,0,0),(1,0,0,1,0),(1,0,0,2,0),(1,1,0,0,0),(1,1,0,1,0);
--#
-- source: suite/ndb/t/ndb_partition_hash.test:28
insert into t1 values (2,0,0,0,0),(4,0,0,0,0),(4,0,0,1,0);
--#
-- source: suite/ndb/t/ndb_partition_hash.test:29
insert into t1 values (0,1,1,4,0),(0,1,1,5,0);
--#
-- source: suite/ndb/t/ndb_partition_hash.test:32
UPDATE t1 force index (primary) SET ol_tmp = 1
WHERE ol_o_id = 0 AND ol_d_id = 1 AND ol_w_id = 1;
--#
-- source: suite/ndb/t/ndb_partition_hash.test:37
SELECT * FROM t1 WHERE ol_w_id = 1 AND ol_d_id = 1 AND ol_o_id = 0;
--#
-- source: suite/ndb/t/ndb_partition_hash.test:41
SELECT SUM(ol_number) FROM t1 WHERE ol_o_id = 0 AND ol_w_id = 1 AND ol_d_id = 1;
--#
-- source: suite/ndb/t/ndb_partition_key.test:12
CREATE TABLE t1 (a int, b int, c int, d int, PRIMARY KEY(a,b,c))
  ENGINE = NDB
  PARTITION BY KEY (a,b);
--#
-- source: suite/ndb/t/ndb_partition_key.test:18
update t1 set d = 2 where a = 1 and b = 1 and c = 1;
--#
-- source: suite/ndb/t/ndb_partition_key.test:27
CREATE TABLE t1 (a int, b int, c int, d int, PRIMARY KEY(a,b))
  ENGINE = NDB
  PARTITION BY KEY (c);
--#
-- source: suite/ndb/t/ndb_partition_key.test:46
select max(b) from t1 where a = 1;
--#
-- source: suite/ndb/t/ndb_partition_key.test:47
select b from t1 where a = 1 order by b desc;
--#
-- source: suite/ndb/t/ndb_partition_key.test:61
insert into t1 values (1,"a",1,1),(2,"a",1,1),(3,"a",1,1);
--#
-- source: suite/ndb/t/ndb_partition_key.test:86
CREATE TABLE t1 (a int not null primary key);
--#
-- source: suite/ndb/t/ndb_partition_key.test:94
CREATE TABLE t1 (a int not null primary key) ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_partition_key.test:164
CREATE TABLE t1 (
  c1 MEDIUMINT NOT NULL AUTO_INCREMENT,
  c2 TEXT NOT NULL,
  c3 INT NOT NULL,
  c4 BIT NOT NULL,
  c5 FLOAT,
  c6 VARCHAR(255),
  c7 TIMESTAMP,
  PRIMARY KEY(c1,c3))
  ENGINE=NDB
  PARTITION BY KEY(c3) PARTITIONS 5;
--#
-- source: suite/ndb/t/ndb_partition_key.test:193
CREATE TABLE t1 (a int primary key)
ENGINE=NDB
PARTITION BY KEY(a);
--#
-- source: suite/ndb/t/ndb_partition_key.test:211
CREATE TABLE t1 (
  c1 MEDIUMINT NOT NULL AUTO_INCREMENT,
  c2 TEXT NOT NULL,
  c3 INT NOT NULL,
  PRIMARY KEY(c1,c3))
  ENGINE=NDB
  PARTITION BY KEY(c3) PARTITIONS 5;
--#
-- source: suite/ndb/t/ndb_partition_key.test:233
SELECT NODEGROUP,PARTITION_NAME FROM information_schema.partitions WHERE
table_name = "t1";
--#
-- source: suite/ndb/t/ndb_partition_key.test:239
CREATE TABLE t1 (
a tinyint unsigned NOT NULL,
b bigint(20) unsigned NOT NULL,
c char(12),
PRIMARY KEY (a,b)
) ENGINE ndb DEFAULT CHARSET=latin1 PARTITION BY KEY (a);
--#
-- source: suite/ndb/t/ndb_partition_key.test:246
insert into t1 values(1,1,'1'), (2,2,'2'), (3,3,'3'), (4,4,'4'), (5,5,'5');
--#
-- source: suite/ndb/t/ndb_partition_key.test:251
select * from t1 where a = 5;
--#
-- source: suite/ndb/t/ndb_partition_key.test:254
delete from t1 where a = 2;
--#
-- source: suite/ndb/t/ndb_partition_key.test:258
delete from t1 where a = 4;
--#
-- source: suite/ndb/t/ndb_partition_key.test:260
delete from t1 where a = 5;
--#
-- source: suite/ndb/t/ndb_partition_key.test:268
create table nott1 (a int, 
                    b int, 
                    c int, 
                    primary key(a,b)) 
        engine=ndb partition by key(a);
--#
-- source: suite/ndb/t/ndb_partition_key.test:274
insert into nott1 values (0,0,0);
--#
-- source: suite/ndb/t/ndb_partition_key.test:275
insert into nott1 values (0,1,1);
--#
-- source: suite/ndb/t/ndb_partition_key.test:276
insert into nott1 values (0,2,2);
--#
-- source: suite/ndb/t/ndb_partition_key.test:277
insert into nott1 values (0,3,3);
--#
-- source: suite/ndb/t/ndb_partition_key.test:278
insert into nott1 values (1,0,4);
--#
-- source: suite/ndb/t/ndb_partition_key.test:279
insert into nott1 values (1,1,5);
--#
-- source: suite/ndb/t/ndb_partition_key.test:280
insert into nott1 values (1,2,6);
--#
-- source: suite/ndb/t/ndb_partition_key.test:281
insert into nott1 values (2,22,7);
--#
-- source: suite/ndb/t/ndb_partition_key.test:285
select * from nott1 order by c;
--#
-- source: suite/ndb/t/ndb_partition_key.test:290
select * from nott1 where a=0 order by c;
--#
-- source: suite/ndb/t/ndb_partition_key.test:295
select * from nott1 where a=4 order by c;
--#
-- source: suite/ndb/t/ndb_partition_key.test:300
select * from nott1 where a=0 and (( b > 0 and b < 3) or 
                                   ( b > 5 and b < 10) or 
                                   ( b > 22 and b < 50)) order by c;
--#
-- source: suite/ndb/t/ndb_partition_key.test:305
drop table nott1;
--#
-- source: suite/ndb/t/ndb_partition_key.test:310
CREATE TABLE t1 (
a char(10) NOT NULL,
b char(1) NOT NULL,
PRIMARY KEY (a,b)
) ENGINE ndb DEFAULT CHARSET=latin1 COLLATE=latin1_german2_ci
  PARTITION BY KEY (a);
--#
-- source: suite/ndb/t/ndb_partition_key.test:317
insert into t1 values ('a', 'a'), ('b', 'b');
--#
-- source: suite/ndb/t/ndb_partition_key.test:321
CREATE TABLE t1 (
a varchar(3000) NOT NULL,
b char(1) NOT NULL,
PRIMARY KEY (a,b)
) ENGINE ndb DEFAULT CHARSET=latin1 COLLATE=latin1_german2_ci
  PARTITION BY KEY (a);
--#
-- source: suite/ndb/t/ndb_partition_list.test:30
INSERT INTO t1 SET f_int1 = -2, f_int2 = 20, f_char1 = '20', f_char2 = '20', f_charbig = '===20===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:31
INSERT INTO t1 SET f_int1 = 1, f_int2 = 1, f_char1 = '1', f_char2 = '1', f_charbig = '===1===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:32
INSERT INTO t1 SET f_int1 = 2, f_int2 = 1, f_char1 = '1', f_char2 = '1', f_charbig = '===1===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:33
INSERT INTO t1 SET f_int1 = 3, f_int2 = 1, f_char1 = '1', f_char2 = '1', f_charbig = '===1===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:34
INSERT INTO t1 SET f_int1 = 4, f_int2 = 1, f_char1 = '1', f_char2 = '1', f_charbig = '===1===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:35
INSERT INTO t1 SET f_int1 = 5, f_int2 = 1, f_char1 = '1', f_char2 = '1', f_charbig = '===1===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:36
INSERT INTO t1 SET f_int1 = 20, f_int2 = 1, f_char1 = '1', f_char2 = '1', f_charbig = '===1===';
--#
-- source: suite/ndb/t/ndb_partition_list.test:38
SELECT * FROM t1 ORDER BY f_int1;
--#
-- source: suite/ndb/t/ndb_partition_list.test:49
insert into t1 values (0, 0, 0);
--#
-- source: suite/ndb/t/ndb_partition_list.test:50
insert into t1 values (0, 1, 1);
--#
-- source: suite/ndb/t/ndb_partition_list.test:51
insert into t1 values (0, 2, 2);
--#
-- source: suite/ndb/t/ndb_partition_list.test:52
insert into t1 values (1, 0, 3);
--#
-- source: suite/ndb/t/ndb_partition_list.test:53
insert into t1 values (1, 1, 4);
--#
-- source: suite/ndb/t/ndb_partition_list.test:54
insert into t1 values (1, 2, 5);
--#
-- source: suite/ndb/t/ndb_partition_list.test:55
insert into t1 values (4, 0, 6);
--#
-- source: suite/ndb/t/ndb_partition_list.test:56
insert into t1 values (4, 1, 7);
--#
-- source: suite/ndb/t/ndb_partition_list.test:57
insert into t1 values (4, 2, 8);
--#
-- source: suite/ndb/t/ndb_partition_list.test:61
select * from t1 order by c;
--#
-- source: suite/ndb/t/ndb_partition_list.test:66
select * from t1 where a=0 order by c;
--#
-- source: suite/ndb/t/ndb_partition_list.test:71
select * from t1 where a=4 order by c;
--#
-- source: suite/ndb/t/ndb_partition_list.test:76
select * from t1 where a in (0, 2) order by c;
--#
-- source: suite/ndb/t/ndb_partition_range.test:24
INSERT into t1 values (1, 1, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:25
INSERT into t1 values (6, 1, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:26
INSERT into t1 values (10, 1, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:27
INSERT into t1 values (15, 1, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:32
select * from information_schema.partitions where table_name= 't1';
--#
-- source: suite/ndb/t/ndb_partition_range.test:36
select * from t1 where a=1 order by a;
--#
-- source: suite/ndb/t/ndb_partition_range.test:37
select * from t1 where a=15 and b=1 order by a;
--#
-- source: suite/ndb/t/ndb_partition_range.test:38
select * from t1 where a=21 and b=1 order by a;
--#
-- source: suite/ndb/t/ndb_partition_range.test:39
select * from t1 where a=21 order by a;
--#
-- source: suite/ndb/t/ndb_partition_range.test:40
select * from t1 where a in (1,6,10,21) order by a;
--#
-- source: suite/ndb/t/ndb_partition_range.test:41
select * from t1 where b=1 and a in (1,6,10,21) order by a;
--#
-- source: suite/ndb/t/ndb_partition_range.test:44
INSERT into t1 values (1, 2, 2);
--#
-- source: suite/ndb/t/ndb_partition_range.test:68
INSERT into t1 values (2, 6, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:69
INSERT into t1 values (3, 10, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:70
INSERT into t1 values (4, 15, 1);
--#
-- source: suite/ndb/t/ndb_partition_range.test:73
UPDATE t1 set a = 5 WHERE b = 15;
--#
-- source: suite/ndb/t/ndb_partition_range.test:75
UPDATE t1 set a = 6 WHERE a = 5;
--#
-- source: suite/ndb/t/ndb_partition_range.test:78
select * from t1 where b=1 order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:79
select * from t1 where b=15 and a=1 order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:80
select * from t1 where b=21 and a=1 order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:81
select * from t1 where b=21 order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:82
select * from t1 where b in (1,6,10,21) order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:83
select * from t1 where a in (1,2,5,6) order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:84
select * from t1 where a=1 and b in (1,6,10,21) order by b;
--#
-- source: suite/ndb/t/ndb_partition_range.test:87
select * from t1 where b=6;
--#
-- source: suite/ndb/t/ndb_partition_range.test:88
DELETE from t1 WHERE b = 6;
--#
-- source: suite/ndb/t/ndb_partition_range.test:91
UPDATE t1 SET c=1001 WHERE a=6;
--#
-- source: suite/ndb/t/ndb_partition_range.test:93
DELETE from t1 WHERE a = 6;
--#
-- source: suite/ndb/t/ndb_partition_range.test:129
INSERT INTO t1 VALUES (0,NULL,NULL,NULL,NULL,NULL,NULL,NULL, '2009-05-15');
--#
-- source: suite/ndb/t/ndb_partition_range.test:163
ALTER TABLE test.t1 DROP COLUMN a6;
--#
-- source: suite/ndb/t/ndb_partition_range.test:164
ALTER TABLE test.t1 ADD COLUMN a6 VARCHAR(255);
--#
-- source: suite/ndb/t/ndb_partition_range.test:177
ALTER TABLE test.t1 DROP COLUMN a4;
--#
-- source: suite/ndb/t/ndb_partition_range.test:234
INSERT INTO t1 VALUES (2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
--#
-- source: suite/ndb/t/ndb_partition_range.test:263
INSERT INTO t1 VALUES(1, '---1---');
--#
-- source: suite/ndb/t/ndb_partition_range.test:264
INSERT INTO t1 VALUES(2, '---2---');
--#
-- source: suite/ndb/t/ndb_partition_range.test:266
UPDATE t1 SET f1 = f1 + 4 WHERE f1 = 2;
--#
-- source: suite/ndb/t/ndb_partition_range.test:268
UPDATE t1 SET f1 = f1 + 4 WHERE f1 = 1;
--#
-- source: suite/ndb/t/ndb_partition_range.test:307
select * from t1 where a<3 order by c;
--#
-- source: suite/ndb/t/ndb_pfs_tables.test:13
SELECT * FROM performance_schema.ndb_sync_pending_objects;
--#
-- source: suite/ndb/t/ndb_pfs_tables.test:14
SELECT * FROM performance_schema.ndb_sync_excluded_objects;
--#
-- source: suite/ndb/t/ndb_pfs_tables.test:15
SELECT * FROM performance_schema.ndb_replication_applier_status;
--#
-- source: suite/ndb/t/ndb_pfs_tables.test:17
INSERT INTO performance_schema.ndb_sync_pending_objects VALUES('test','t1','TABLE');
--#
-- source: suite/ndb/t/ndb_pfs_tables.test:19
INSERT INTO performance_schema.ndb_sync_excluded_objects VALUES('test','t1','TABLE','Excluded');
--#
-- source: suite/ndb/t/ndb_pfs_tables.test:21
INSERT INTO performance_schema.ndb_replication_applier_status
  (CHANNEL_NAME) VALUES('test');
--#
-- source: suite/ndb/t/ndb_print_file.test:25
INSERT INTO t1 (value) VALUES
('abc'), ('def'), ('ghi'), ('jkl'),
('mno'), ('pqr'), ('stu'), ('vwx'), ('yz');
--#
-- source: suite/ndb/t/ndb_query_thread_mrr.test:3
create table t1 (a int primary key,
                 b int,
                 c int,
                 key(c)) engine = ndb;
--#
-- source: suite/ndb/t/ndb_query_thread_mrr.test:25
(c > 1 and c < 6) or        
    (c > 20 and c < 30) or
    (c > 60 and c < 65) or
    (c > 70 and c < 73) or
    (c > 200 and c < 210) order by a;
--#
-- source: suite/ndb/t/ndb_query_thread_mrr.test:33
select json_extract(@e, "$.query_plan.inputs[0].multi_range_read") as using_MRR;
--#
-- source: suite/ndb/t/ndb_rb_fragment_count_desc.test:12
create table t1 (a bigint, primary key (a)) engine=ndb
  comment="junk";
--#
-- source: suite/ndb/t/ndb_rb_fragment_count_desc.test:21
create table t2 (a bigint, primary key (a)) engine=ndb
  comment="before NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM after";
--#
-- source: suite/ndb/t/ndb_rb_fragment_count_desc.test:64
create table t2 (a bigint, primary key (a)) engine=ndb
  comment="before NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM after";
--#
-- source: suite/ndb/t/ndb_rb_fragment_count_desc.test:72
drop table t1, t2, t5;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:4
DROP TABLE IF EXISTS t1, t2, r1;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:11
create table t1 (
  a int primary key,
  b int not null,
  c int not null,
  index(b), unique index using hash(c)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:18
insert into t1 values
  (1,2,1),(2,3,2),(3,4,3),(4,5,4),
  (5,2,12),(6,3,11),(7,4,10),(8,5,9),
  (9,2,8),(10,3,7),(11,4,6),(12,5,5);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:36
create table r1 as select * from t1 where a in (2,8,12);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:38
select * from r1 order by a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:39
drop table r1;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:43
create table r1 as select * from t1 where b in (1,2,5);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:50
create table r1 as select * from t1 where c in (2,8,12);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:57
create table r1 as select * from t1 where a in (2,8) or (a > 11) or (a <= 1);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:64
create table r1 as select * from t1 where a in (33,8,12);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:69
create table r1 as select * from t1 where a in (2,33,8,12,34);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:76
create table r1 as select * from t1 where b in (1,33,5);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:81
select * from t1 force index(b) where b in (1,33,5) order by a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:84
create table r1 as select * from t1 where b in (45,1,33,5,44);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:89
select * from t1 force index(b) where b in (45,22) order by a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:94
create table r1 as select * from t1 where c in (2,8,33);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:99
create table r1 as select * from t1 where c in (13,2,8,33,12);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:105
select * from t1 where a in (33,8,12) order by a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:108
select * from t1 where a in (33,34,35) order by a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:111
select * from t1 where a in (2,8) or (a > 11) or (a <= 1) order by a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:114
select * from t1 where b in (6,7) or (b <= 5) or (b >= 10) order by b,a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:117
select * from t1 where c in (13,2,8,33,12) order by c,a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:127
create table t1 (
  a int not null,
  b int not null,
  c int not null,
  d int not null,
  e int not null,
  primary key (a,b,c,d), index (d)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:137
insert into t1 values
  (1,2,1,1,1),(2,3,2,3,1),(3,4,3,1,1),(4,5,4,7,1),
  (5,2,12,12,1),(6,3,11,1,1),(7,4,10,3,1),(8,5,9,5,1),
  (9,2,8,6,1),(10,3,7,5,1),(11,4,6,3,1),(12,5,5,2,1),
  (1,2,1,2,1),
  (1,2,1,3,1),
  (1,2,1,4,1),
  (1,2,1,5,1);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:149
create table r1 as select * from t1
  where a=1 and b=2 and c=1 and d in (1,4,3,2);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:152
select * from r1 order by a,b,c,d;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:156
update t1 set e = 100
  where d in (12,6,7);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:158
select * from t1 where d in (12,6,7) order by a,b,c,d;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:159
select * from t1 where d not in (12,6,7) and e = 100;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:162
update t1 
  set e = 101
  where a=1 and 
        b=2 and 
        c=1 and 
        d in (1,4,3,2);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:168
select * 
  from t1
  where a=1 and b=2 and c=1 and d in (1,4,3,2)
  order by a,b,c,d;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:172
select * 
  from t1 
  where not (a=1 and b=2 and c=1 and d in (1,4,3,2))
        and e=101;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:179
update t1 
  set e = 
    (case d
      when 12 then 112
      when 6  then 106
      when 7  then 107
    end)
  where d in (12,6,7);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:190
update t1 
  set e = 
    (case d
      when 1 then 111
      when 4 then 444
      when 3 then 333
      when 2 then 222
    end)
  where a=1 and 
        b=2 and 
        c=1 and 
        d in (1,4,3,2);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:208
delete from t1 where d in (12,6,7);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:209
select * from t1 where d in (12,6,7);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:214
create table t1 (
  a int not null primary key,
  b int,
  c int,
  d int,
  unique index (b),
  index(c)
) engine = ndb;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:223
insert into t1 values
  (1,null,1,1),
  (2,2,2,2),
  (3,null,null,3),
  (4,4,null,4),
  (5,null,5,null),
  (6,6,6,null),
  (7,null,null,null),
  (8,8,null,null),
  (9,null,9,9),
  (10,10,10,10),
  (11,null,null,11),
  (12,12,null,12),
  (13,null,13,null),
  (14,14,14,null),
  (15,null,null,null),
  (16,16,null,null);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:241
create table t2 as select * from t1 where a in (5,6,7,8,9,10);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:245
create table t2 as select * from t1 where b in (5,6,7,8,9,10);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:249
create table t2 as select * from t1 where c in (5,6,7,8,9,10);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:257
CREATE TABLE t1 (
  a int(11) NOT NULL,
  b int(11) NOT NULL,
  c datetime default NULL,
  PRIMARY KEY  (a),
  KEY idx_bc (b,c)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:265
INSERT INTO t1 VALUES 
(406989,67,'2006-02-23 17:08:46'), (150078,67,'2005-10-26 11:17:45'),
(406993,67,'2006-02-27 11:20:57'), (245655,67,'2005-12-08 15:59:08'),
(406994,67,'2006-02-27 11:26:46'), (256,67,NULL),
(398341,67,'2006-02-20 04:48:44'), (254,67,NULL),(1120,67,NULL),
(406988,67,'2006-02-23 17:07:22'), (255,67,NULL),
(398340,67,'2006-02-20 04:38:53'),(406631,67,'2006-02-23 10:49:42'),
(245653,67,'2005-12-08 15:59:07'),(406992,67,'2006-02-24 16:47:18'),
(245654,67,'2005-12-08 15:59:08'),(406995,67,'2006-02-28 11:55:00'),
(127261,67,'2005-10-13 12:17:58'),(406991,67,'2006-02-24 16:42:32'),
(245652,67,'2005-12-08 15:58:27'),(398545,67,'2006-02-20 04:53:13'),
(154504,67,'2005-10-28 11:53:01'),(9199,67,NULL),(1,67,'2006-02-23 15:01:35'),
(223456,67,NULL),(4101,67,NULL),(1133,67,NULL),
(406990,67,'2006-02-23 18:01:45'),(148815,67,'2005-10-25 15:34:17'),
(148812,67,'2005-10-25 15:30:01'),(245651,67,'2005-12-08 15:58:27'),
(154503,67,'2005-10-28 11:52:38');
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:283
create table t11 engine = ndbcluster select * from t1 where b = 67 AND (c IS NULL OR c > NOW()) order by 3 asc;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:284
create table t12 engine = ndbcluster select * from t1 where b = 67 AND (c IS NULL OR c > NOW()) order by 3 desc;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:285
create table t21 select * from t1 where b = 67 AND (c IS NULL OR c > '2005-12-08') order by 3 asc;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:286
create table t22 engine = ndbcluster select * from t1 where b = 67 AND (c IS NULL OR c > '2005-12-08') order by 3 desc;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:289
select * from t11 order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:290
select * from t12 order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:291
select * from t21 order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:292
select * from t22 order by 1,2,3;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:295
select t12.a from t11, t12 where t11.a in(255,256) and t11.a = t12.a and t11.c is null order by t12.a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:297
update t22 set c = '2005-12-08 15:58:27' where a = 255;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:299
select t21.* from t21,t22 where t21.a = t22.a and 
t22.a in (select t12.a from t11, t12 where t11.a in(255,256) and t11.a = t12.a and t11.c is null) and t22.c is null order by t21.a;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:302
delete from t22 where a > 245651;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:303
update t22 set b = a + 1;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:305
select t21.c, count(*)
from t21 
inner join t22 using (a)
where t22.b in (2,256,257,1121,1134,4102,9200,223457,245652)
group by t21.c
order by t21.c;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:312
DROP TABLE t1, t11, t12, t21, t22;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:315
CREATE TABLE t1 (id varchar(255) NOT NULL,
		 tag int(11) NOT NULL,
                 doc text NOT NULL,
                 type varchar(150) NOT NULL,
                 modified timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
                 PRIMARY KEY (id)
                ) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:323
INSERT INTO t1 VALUES ('sakila',1,'Some text goes here','text',CURRENT_TIMESTAMP);
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:324
SELECT id, tag, doc, type FROM t1 WHERE id IN ('flipper','orka');
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:325
SELECT id, tag, doc, type FROM t1 WHERE id IN ('flipper','sakila');
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:330
CREATE TABLE t1 (
       var1 int(2) NOT NULL,
       var2 int(2) NOT NULL,
       PRIMARY KEY  (var1)
     ) ENGINE=ndbcluster DEFAULT CHARSET=ascii CHECKSUM=1;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:337
CREATE TABLE t2 (
       var1 int(2) NOT NULL,
       var2 int(2) NOT NULL,
       PRIMARY KEY  (var1)
     ) ENGINE=ndbcluster DEFAULT CHARSET=ascii CHECKSUM=1;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:345
CREATE TRIGGER testtrigger
     AFTER UPDATE ON t1 FOR EACH ROW BEGIN
     REPLACE INTO t2 SELECT * FROM t1 WHERE t1.var1 = NEW.var1;END|
DELIMITER ;|

INSERT INTO t1 VALUES (1,1),(2,2),(3,3);

UPDATE t1 SET var2 = 9 WHERE var1 IN(1,2,3);

DROP TRIGGER testtrigger;

DROP TABLE t1, t2;


create table t1 (a int, b int, primary key (a), key ab (a,b)) engine=ndbcluster;

insert into t1 values (1,1), (10,10);

select * from t1 use index (ab) where a in(1,10) order by a;

create table t2 (a int, b int, primary key (a,b)) engine=ndbcluster
partition by key(a);

insert into t2 values (1,1), (10,10);

select * from t2 where a in (1,10) order by a;
drop table t1, t2;



create table t1 (id int primary key) engine ndb;
insert into t1 values (1), (2), (3);

create table t2 (id int primary key) engine ndb;
insert into t2 select id from t1;

delimiter;
--#
-- source: suite/ndb/t/ndb_read_multi_range.test:382
create trigger kaboom after delete on t1
for each row begin
  delete from t2 where id=old.id;
end|
delimiter ;|

select * from t1 order by id;
delete from t1 where id in (1,2);
select * from t2 order by id;

drop trigger kaboom;
drop table t1;



create table t1 (
  a int not null primary key,
  b int
) engine = ndb;
insert into t1 values (7,2),(8,3),(10,4);

update t1 set b = 5 where a in (7,8) or a >= 10;
select * from t1 order by a;
delete from t1 where a in (7,8) or a >= 10;
select * from t1 order by a;

drop table t1;



create table t1 (a int primary key, b int, key b_idx (b)) engine ndb;
insert into t1 values(1,1), (2,2), (3,3), (4,4), (5,5);

select one.a 
from t1 one left join t1 two 
on (two.b = one.b) 
where one.a in (3, 4) 
order by a;

drop table t1;

create table t1 (a varchar(1536) not null,
                 b varchar(1532) not null,
                 c int, primary key (a,b)) character set latin1 engine=ndb;
insert into t1 values ('a', 'a', 1), ('b', 'b', 2), ('c', 'c', 3),
                      ('d', 'd', 4), ('e', 'e', 5), ('f', 'f', 6),
                      ('g', 'g', 7), ('h', 'h', 8), ('i', 'i', 9),
                      ('j', 'j', 10), ('k', 'k', 11), ('l', 'l', 12),
                      ('m', 'm', 13), ('n', 'n', 14), ('o', 'o', 15),
                      ('p', 'p', 16), ('q', 'q', 17), ('r', 'r', 18),
                      ('s', 's', 19), ('t', 't', 20), ('u', 'u', 21),
                      ('v', 'v', 22), ('w', 'w', 23), ('x', 'x', 24);
select * from t1
 where (a >= 'aa' and b >= 'x' and a <= 'c' and b <= 'c')
    or (a = 'd')
    or (a = 'e')
    or (a = 'f')
    or (a > 'g' and a < 'ii')
    or (a >= 'j' and b >= 'x' and a <= 'k' and b <= 'k')
    or (a = 'm' and b = 'm')
    or (a = 'v')
    order by a asc, b asc;
drop table t1, t2;














create table t1 (pk int primary key, a int) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
create table t2 (pk int primary key, a int) engine=ndb
  comment="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";

insert into t2 values
   (0,0), (1,1), (2,2), (3,3), (4,4),
   (5,5), (6,6), (7,7), (8,8), (9,9);






insert into t1
 select
   t1.a + t2.a*10 + t3.a*100 + t4.a*1000, 
   (t1.a + t2.a*10 + t3.a*100 + t4.a*1000) / 1000
from
  t2 as t1, t2 as t2, t2 as t3, t2 as t4
where (t1.a + t2.a*10 + t3.a*100 + t4.a*1000) < 3000;







set optimizer_switch='block_nested_loop=off';
explain
SELECT DISTINCT STRAIGHT_JOIN t1.pk FROM 
   t1 LEFT JOIN t2 ON t2.a = t1.a AND t2.pk != 6;

--disable_result_log
SELECT DISTINCT STRAIGHT_JOIN t1.pk FROM 
   t1 LEFT JOIN t2 ON t2.a = t1.a AND t2.pk != 6;
--enable_result_log

set optimizer_switch='block_nested_loop=default';
drop table t1, t2;
--#
-- source: suite/ndb/t/ndb_reconnect.test:9
CREATE TABLE t1(a int primary key, b varchar(255), c int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_reconnect.test:12
insert into t1 values (1, "row 1", 2);
--#
-- source: suite/ndb/t/ndb_reconnect.test:76
select a,b,c from t1;
--#
-- source: suite/ndb/t/ndb_reconnect.test:90
insert into t1 values (2, "row 1", 37);
--#
-- source: suite/ndb/t/ndb_reconnect.test:100
create table t1(a int, b varchar(10), c date) engine=ndb;
--#
-- source: suite/ndb/t/ndb_reconnect.test:102
CREATE TRIGGER trg1 BEFORE UPDATE ON t1 FOR EACH ROW BEGIN
   SET new.c = '1901-01-01 01:01:01';
End //
delimiter ;//

insert into t1 values (1, "row 1", NULL),(2, "row 2", NULL);
select * from t1 order by a;

create table t2(a int, b varchar(10), c date) engine=myisam;
delimiter;
--#
-- source: suite/ndb/t/ndb_reconnect.test:135
CREATE TRIGGER trg1 BEFORE UPDATE ON t1 FOR EACH ROW BEGIN
   SET new.c = '1902-02-02 02:02:02';
End //
delimiter ;//

insert into t1 values (1, "row 1", NULL),(2, "row 2", NULL);
select * from t1 order by a;


--error ER_TABLE_EXISTS_ERROR
create table t2(a int, b varchar(10), c date) engine=myisam;
drop table t2;
create table t2(a int, b varchar(10), c date) engine=myisam;
delimiter;
--#
-- source: suite/ndb/t/ndb_rename.test:15
CREATE TABLE t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL,
  attr2 INT,
  attr3 VARCHAR(10),
  INDEX i1(attr1)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_rename.test:23
INSERT INTO t1 VALUES (0,0,0,"zero"),(1,1,1,"one"),(2,2,2,"two");
--#
-- source: suite/ndb/t/ndb_rename.test:24
SELECT * FROM t1 WHERE attr1 = 1;
--#
-- source: suite/ndb/t/ndb_rename.test:26
SELECT * FROM t2 WHERE attr1 = 1;
--#
-- source: suite/ndb/t/ndb_rename.test:36
SELECT * FROM ndbtest.t2 WHERE attr1 = 1;
--#
-- source: suite/ndb/t/ndb_rename.test:38
drop table ndbtest.t2;
--#
-- source: suite/ndb/t/ndb_rename.test:40
create table t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  b blob
) engine = ndbcluster;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:5
create table t1(id int NOT NULL PRIMARY KEY, data char(8), other int,
  unique(other))  engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:7
create table t2(id int, data char(8), id2 binary(80), primary key (id, id2))
    engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:9
create table t3(id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:10
create table t4(id int NOT NULL PRIMARY KEY, data char(8)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:11
create table t5(id int primary key, data int, other int, unique(other))
    engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:13
create table t6(id int primary key, data int, other int, unique(other))
    engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:17
insert into t1 values (1,"data",1), (2,"data",2), (3,"data",3), (4,"data",4),
  (5,"data",5), (6,"data",6),(7,"data",7), (8,"data",8);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:28
insert into t5 values (1,1,1), (2,2,2), (3,3,3), (4,4,4), (5,5,5),
    (6,6,6),(7,7,7), (8,8,8);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:30
insert into t6 values (1,1,1), (2,2,2), (3,3,3),
    (4,4,4), (5,5,5), (6,6,6),(7,7,7), (8,8,8);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:35
node (2 nodes);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:36
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t1' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:40
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t2' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:44
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t3' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:48
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t4' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:52
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t5' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:56
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t6' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:61
data nodes (2 nodes);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:62
select fragment_num,parent_fq_name,type,node_id from ndbinfo.memory_per_fragment
  where type like 'Unique hash index'  and parent_fq_name like '%t1%'
  order by fragment_num;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:71
create table t7(id int primary key, data int, other int, unique(other))
    engine=ndb;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:73
insert into t7 values (1,1,1), (2,2,2), (3,3,3),
    (4,4,4), (5,5,5), (6,6,6),(7,7,7), (8,8,8);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:88
(2 nodes +2 nodes online);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:113
select preferred_primary, count(*) from ndbinfo.table_fragments as tf join
    ndbinfo.dict_obj_tree as dot where tf.table_id = dot.id
    and root_name like '%t7' and type = 2 group by preferred_primary;
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:118
data nodes  (2 nodes +2 nodes online);
--#
-- source: suite/ndb/t/ndb_reorganize_partition.test:119
select fragment_num,parent_fq_name,type,node_id from ndbinfo.memory_per_fragment
  where type like 'Unique hash index'  and parent_fq_name like '%t1%'
  order by fragment_num, node_id;
--#
-- source: suite/ndb/t/ndb_replace.test:11
CREATE TABLE t1 (
  gesuchnr int(11) DEFAULT '0' NOT NULL,
  benutzer_id int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (gesuchnr,benutzer_id)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_replace.test:24
insert into t1 (gesuchnr,benutzer_id) values (1,1);
--#
-- source: suite/ndb/t/ndb_replace.test:26
select * from t1 order by gesuchnr;
--#
-- source: suite/ndb/t/ndb_replace.test:32
CREATE TABLE t1(i INT PRIMARY KEY AUTO_INCREMENT, 
                j INT, 
                k INT, 
                UNIQUE INDEX(j)
               ) ENGINE = ndb;
--#
-- source: suite/ndb/t/ndb_replace.test:37
INSERT  INTO t1 VALUES (1,1,23),(2,2,24);
--#
-- source: suite/ndb/t/ndb_replace.test:38
REPLACE INTO t1 (j,k) VALUES (1,42);
--#
-- source: suite/ndb/t/ndb_replace.test:39
REPLACE INTO t1 (i,j) VALUES (17,2);
--#
-- source: suite/ndb/t/ndb_replace.test:40
SELECT * from t1 ORDER BY i;
--#
-- source: suite/ndb/t/ndb_replace.test:44
CREATE TABLE t2 (a INT(11) NOT NULL,
	         b INT(11) NOT NULL,
                 c INT(11) NOT NULL,
                 x TEXT,
                 y TEXT,
                 z TEXT,
                 id INT(10) unsigned NOT NULL AUTO_INCREMENT,
                 i INT(11) DEFAULT NULL,
                 PRIMARY KEY (id),
                 UNIQUE KEY a (a,b,c)
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_replace.test:56
REPLACE INTO t2 (a,b,c,x,y,z,i) VALUES (1,1,1,'a','a','a',1),(1,1,1,'b','b','b',2), (1,1,1,'c','c','c',3);
--#
-- source: suite/ndb/t/ndb_replace.test:60
REPLACE INTO t2(a,b,c,x,y,z,i) values (1,1,1,'a','a','a',1);
--#
-- source: suite/ndb/t/ndb_replace.test:61
REPLACE INTO t2(a,b,c,x,y,z,i) values (1,1,1,'b','b','b',2);
--#
-- source: suite/ndb/t/ndb_replace.test:74
create table t1 (pk int primary key, apk int unique, data int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_replace.test:76
insert into t1 values (1, 1, 1), (2, 2, 2), (3, 3, 3);
--#
-- source: suite/ndb/t/ndb_replace.test:77
replace into t1 (pk, apk) values (4, 1), (5, 2);
--#
-- source: suite/ndb/t/ndb_replace.test:82
replace into t1 (pk, apk) values (1, 4), (2, 5);
--#
-- source: suite/ndb/t/ndb_replace.test:86
insert into t1 values (1, 1, 1), (4, 4, 4), (6, 6, 6);
--#
-- source: suite/ndb/t/ndb_replace.test:91
insert into t1 values (1, 1, 1), (3, 3, 3), (5, 5, 5);
--#
-- source: suite/ndb/t/ndb_replace.test:97
replace into t1 (pk, apk) select 4, 1;
--#
-- source: suite/ndb/t/ndb_replace.test:98
replace into t1 (pk, apk) select 2, 4;
--#
-- source: suite/ndb/t/ndb_replace.test:113
CREATE TABLE t1(c1 INT NOT NULL PRIMARY KEY,
                c2 INT NOT NULL DEFAULT 3,
                c3 INT NULL DEFAULT 7,
                c4 INT NOT NULL
) ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_replace.test:118
REPLACE INTO t1 (c1) VALUES (5);
--#
-- source: suite/ndb/t/ndb_replace.test:121
INSERT INTO t1 (c1) VALUES (5);
--#
-- source: suite/ndb/t/ndb_replace.test:125
CREATE TABLE t1(c1 INT NOT NULL,
                c2 INT NOT NULL DEFAULT 3,
                c3 INT NULL DEFAULT 7,
                c4 INT NOT NULL
) ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_restart.test:28
CREATE TABLE t1 (
  a INT PRIMARY KEY,
  b INT
) ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_restart.test:53
SELECT TABLESPACE_NAME, LOGFILE_GROUP_NAME
  FROM INFORMATION_SCHEMA.FILES
  WHERE ENGINE = "NDBCLUSTER";
--#
-- source: suite/ndb/t/ndb_restart.test:79
INSERT INTO t1 VALUES (3, 4);
--#
-- source: suite/ndb/t/ndb_restart.test:82
INSERT INTO t2 VALUES (5, 8);
--#
-- source: suite/ndb/t/ndb_restart.test:120
INSERT INTO t1 VALUES (4, 5);
--#
-- source: suite/ndb/t/ndb_restart.test:123
INSERT INTO t2 VALUES (13, 21);
--#
-- source: suite/ndb/t/ndb_restart2.test:7
CREATE TABLE test.t1 (
  pk1 INT NOT NULL PRIMARY KEY,
  attr1 INT NOT NULL,
  attr2 INT,
  attr3 VARCHAR(10)
) ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_restart2.test:14
INSERT INTO t1 VALUES (9410, 9412, NULL, '9412'), (9411, 9413, 17, '9413');
--#
-- source: suite/ndb/t/ndb_restart_debug.test:34
create table test.t1 (a int primary key, b text, c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restart_debug.test:35
insert into test.t1 values (1, repeat("BJC", 1000), 2);
--#
-- source: suite/ndb/t/ndb_restart_restore.test:18
CREATE TABLE t1 (k INT PRIMARY KEY, str VARCHAR(255), bin VARBINARY(1024)) ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_restart_restore.test:29
INSERT INTO t1 VALUES (@i, CONCAT("insert n=", @i), repeat(x'494E53455254', 128));
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:8
CREATE TABLE t1 (
    id INT,
    col INT
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:13
INSERT INTO test.t1 VALUES
(7,7),(8,8),(6,6),(1,1),(4,4),(5,5),(8,8),(2,2),(9,9),(6,6),(3,3),(7,7),
(1,1),(4,4),(6,6),(8,8),(1,1),(5,5),(3,3),(1,1),(4,4),(9,9),(3,3),(5,5);
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:17
INSERT INTO mysql.ndb_apply_status VALUES
(1,12,_binary 'logname',123,1234), (2,12,_binary 'logname',123,1234),
(3,12,_binary 'logname',123,1234), (4,12,_binary 'logname',123,1234),
(5,12,_binary 'logname',123,1234), (6,12,_binary 'logname',123,1234),
(7,12,_binary 'logname',123,1234), (8,12,_binary 'logname',123,1234),
(9,12,_binary 'logname',123,1234), (10,12,_binary 'logname',123,1234);
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:27
DELETE FROM mysql.ndb_apply_status;
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:37
SELECT COUNT(*) FROM mysql.ndb_apply_status;
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:38
SELECT COUNT(*) FROM mysql.ndb_apply_status WHERE server_id=0;
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:65
SELECT * FROM mysql.ndb_apply_status ORDER BY server_id;
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:81
INSERT INTO mysql.ndb_apply_status VALUES (0,12,_binary 'logname',0,0),
(1,12,_binary 'logname',123,1234), (2,12,_binary 'logname',123,1234),
(3,12,_binary 'logname',123,1234), (4,12,_binary 'logname',123,1234),
(5,12,_binary 'logname',123,1234), (6,12,_binary 'logname',123,1234),
(7,12,_binary 'logname',123,1234), (8,12,_binary 'logname',123,1234),
(9,12,_binary 'logname',123,1234), (10,12,_binary 'logname',123,1234);
--#
-- source: suite/ndb/t/ndb_restore_apply_status.test:97
SELECT COUNT(*) FROM mysql.ndb_apply_status WHERE server_id = 0;
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:9
CREATE TABLE t1 (
    id int,
    name varchar(255),
    age int,
    PRIMARY KEY(id)
) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:16
INSERT INTO test.t1 VALUES
(1, 'p1', 19), (2, 'p0', 11), (3, 'p2', 43),
(4, 'p3', 99), (5, 'p4', 33), (6, 'p5', 45);
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:20
INSERT INTO mysql.ndb_apply_status VALUES
(1,12,_binary 'position',123,1234), (2,12,_binary 'position',123,1234),
(3,12,_binary 'position',123,1234), (4,12,_binary 'position',123,1234),
(5,12,_binary 'position',123,1234), (6,12,_binary 'position',123,1234),
(7,12,_binary 'position',123,1234), (8,12,_binary 'position',123,1234),
(9,12,_binary 'position',123,1234), (10,12,_binary 'position',123,1234);
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:36
INSERT INTO mysql.ndb_apply_status VALUES
(11,12,_binary 'position',123,1234), (12,12,_binary 'position',123,1234),
(13,12,_binary 'position',123,1234), (14,12,_binary 'position',123,1234);
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:47
INSERT INTO mysql.ndb_apply_status VALUES
(15,12,_binary 'position',123,1234), (16,12,_binary 'position',123,1234),
(17,12,_binary 'position',123,1234), (18,12,_binary 'position',123,1234);
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:62
SELECT server_id FROM mysql.ndb_apply_status ORDER BY server_id;
--#
-- source: suite/ndb/t/ndb_restore_apply_status_log.test:91
INSERT INTO test.t1 VALUES
(7, 'p1', 19), (8, 'p0', 11),
(9, 'p2', 43), (10, 'p0', 11);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:20
create table boring (
  a tinyint auto_increment primary key,
  b int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:26
insert into boring (b) values (1), (2), (3), (4), (5), (6);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:28
select table_schema, table_name, auto_increment from information_schema.tables where table_schema="test" and table_name="boring";
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:30
create table boring_keyless (
  a int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:35
insert into boring_keyless values (1), (2), (3), (4);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:38
create table empty_default (
  a mediumint primary key auto_increment,
  b int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:44
select table_schema, table_name, auto_increment from information_schema.tables where table_schema="test" and table_name="empty_default";
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:46
create table empty_specific (
  a mediumint primary key auto_increment,
  b int
) engine=ndb auto_increment=73;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:52
select table_schema, table_name, auto_increment from information_schema.tables where table_schema="test" and table_name="empty_specific";
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:54
create table big_varchars (
  a bigint auto_increment primary key,
  b varchar(2000)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:59
insert into big_varchars (b) values (repeat('ILBJC', 400));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:66
select table_schema, table_name, auto_increment from information_schema.tables where table_schema="test" and table_name="big_varchars";
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:68
create table tinysignedauto (
  a tinyint auto_increment primary key,
  b varchar(2000)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:73
create table smallsignedauto (
  a smallint auto_increment primary key,
  b varchar(2000)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:78
create table medsignedauto (
  a mediumint auto_increment primary key,
  b varchar(2000)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:83
create table intsignedauto (
  a int auto_increment primary key,
  b varchar(2000)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:88
create table bigsignedauto (
  a bigint auto_increment primary key,
  b varchar(2000)
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:93
insert into tinysignedauto(b) values (repeat('ILBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:97
insert into smallsignedauto(b) values (repeat('ILBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:101
insert into medsignedauto(b) values (repeat('ILBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:105
insert into intsignedauto(b) values (repeat('ILBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:109
insert into bigsignedauto(b) values (repeat('ILBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:114
select table_schema, table_name, auto_increment from information_schema.tables where table_schema="test" and table_name like "%signedauto" order by table_name;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:116
insert into tinysignedauto values (-100, repeat('IWBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:117
insert into smallsignedauto values (-100, repeat('IWBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:118
insert into medsignedauto values (-100, repeat('IWBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:119
insert into intsignedauto values (-100, repeat('IWBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:120
insert into bigsignedauto values (-100, repeat('IWBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:138
drop table bigsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:139
drop table intsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:140
drop table medsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:141
drop table smallsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:142
drop table tinysignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:143
drop table big_varchars;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:144
drop table empty_specific;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:145
drop table empty_default;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:146
drop table boring_keyless;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:147
drop table boring;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:154
create table filler1(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:155
create table filler2(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:156
create table filler3(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:157
create table filler4(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:158
create table filler5(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:159
create table filler6(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:160
create table filler7(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:161
create table filler8(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:165
create table big_varchars (
  a bigint auto_increment primary key,
  b text
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:252
insert into boring (b) values (99);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:254
select max(a) from boring;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:256
insert into boring_keyless values (99);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:257
select * from boring_keyless order by a;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:259
insert into empty_default (b) values (99);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:261
select * from empty_default;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:263
insert into empty_specific (b) values (99);
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:265
select * from empty_specific;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:267
insert into big_varchars(b) values (repeat('IMBJC', 400));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:269
select max(a) from big_varchars;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:271
insert into tinysignedauto (b) values (repeat('IMBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:272
insert into smallsignedauto (b) values (repeat('IMBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:273
insert into medsignedauto (b) values (repeat('IMBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:274
insert into intsignedauto (b) values (repeat('IMBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:275
insert into bigsignedauto (b) values (repeat('IMBJC', 40));
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:278
select max(a) from tinysignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:279
select max(a) from smallsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:280
select max(a) from medsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:281
select max(a) from intsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:282
select max(a) from bigsignedauto;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:299
drop table filler1, filler2, filler3, filler4;
--#
-- source: suite/ndb/t/ndb_restore_autoinc.test:300
drop table filler5, filler6, filler7, filler8;
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:15
create table signed (a int auto_increment primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:17
create table test.t2 (a int auto_increment primary key, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:20
insert into signed (b) values (1), (2), (3);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:22
insert into signed (a,b) values (-20, -20);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:24
insert into test.t1 (b) values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:25
insert into test.t2 (b) values (1), (2);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:34
insert into signed (b) values (4), (5), (6), (7);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:35
insert into signed (a,b) values (-30, -30);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:37
insert into test.t1 (b) values (11), (12), (13), (14), (15), (16), (17), (18), (19), (20);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:38
insert into test.t2 (b) values (3), (4);
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:40
select auto_increment from information_schema.tables where table_schema='test' and table_name='signed';
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:41
select auto_increment from information_schema.tables where table_schema='test' and table_name='t1';
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:42
select auto_increment from information_schema.tables where table_schema='test' and table_name='t2';
--#
-- source: suite/ndb/t/ndb_restore_autoinc_debug.test:47
drop table signed;
--#
-- source: suite/ndb/t/ndb_restore_bug17916243.test:7
create table t1 (a1 int primary key, b1 int) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_bug17916243.test:8
create table t2 (a2 int primary key, b2 text) engine ndb;
--#
-- source: suite/ndb/t/ndb_restore_bug17916243.test:9
insert into t1 values (1,11),(2,22);
--#
-- source: suite/ndb/t/ndb_restore_bug17916243.test:10
insert into t2 values (1,repeat('x',10000)),(2,repeat('y',20000));
--#
-- source: suite/ndb/t/ndb_restore_bug17916243.test:11
select a1,crc32(b2) from t1,t2 where a1=a2 order by a1;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:21
SELECT * FROM GL            ORDER BY TIME,ACCOUNT_TYPE;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:22
SELECT * FROM ACCOUNT       ORDER BY ACCOUNT_ID;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:23
SELECT COUNT(*) FROM TRANSACTION;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:24
SELECT * FROM SYSTEM_VALUES ORDER BY SYSTEM_VALUES_ID;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:25
SELECT * FROM mysql.ndb_apply_status WHERE server_id=0;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:90
DROP TABLE GL;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:91
DROP TABLE ACCOUNT;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:92
DROP TABLE TRANSACTION;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:93
DROP TABLE SYSTEM_VALUES;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:94
DROP TABLE ACCOUNT_TYPE;
--#
-- source: suite/ndb/t/ndb_restore_compat_downward.test:108
select a,b,hex(b0),hex(b1),hex(b2),hex(b3),b4,hex(b5),b6,hex(b7) from t1 order by 1,2;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:177
SELECT * FROM t_datetime;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:179
SELECT t_pk,hex(t_bit),t_tinyint,t_bool,t_smallint,t_mediumint,t_int,t_bigint,t_float,t_double,t_decimal FROM t_num;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:180
SELECT t_pk,t_char,t_varchar,hex(t_binary),hex(t_varbinary) FROM t_string_1;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:181
SELECT * FROM t_string_2;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:182
SELECT ST_AsText(t_point), ST_AsText(t_linestring),ST_AsText(t_polygon) FROM t_gis ORDER by t_pk;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:183
SELECT ST_AsText(t_multipoint), ST_AsText(t_multilinestring),ST_AsText(t_multipolygon) FROM t_gis ORDER by t_pk;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:184
SELECT ST_AsText(t_geometrycollection), ST_AsText(t_geometry) FROM t_gis ORDER by t_pk;
--#
-- source: suite/ndb/t/ndb_restore_compat_endianness.test:187
DROP TABLE t_num,t_string_1,t_string_2,t_gis;
--#
-- source: suite/ndb/t/ndb_restore_compat_partitioning.test:70
drop table standard;
--#
-- source: suite/ndb/t/ndb_restore_compat_partitioning.test:71
drop table maxrows_low;
--#
-- source: suite/ndb/t/ndb_restore_compat_partitioning.test:72
drop table maxrows_high;
--#
-- source: suite/ndb/t/ndb_restore_compat_partitioning.test:73
drop table bykeycount;
--#
-- source: suite/ndb/t/ndb_restore_compat_partitioning.test:74
drop table bykeycount_big;
--#
-- source: suite/ndb/t/ndb_restore_compat_partitioning.test:75
drop table another;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:9
create table test.t1 (
  a int unsigned primary key,
  b binary(20),
  c varbinary(200),
  d varbinary(2000),
  e blob,
  f tinyblob,
  g mediumblob,
  h longblob
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:20
insert into test.t1 values (1,
                            '1111111111',                 
                            repeat('Pattern', 20),        
                            repeat('LongPattern', 100),   
                            repeat('Tartan', 4096),       
                            repeat('Tartan', 40),         
                            repeat('Tartan', 4096),       
                            repeat('Tartan', 4096));
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:28
insert into test.t1 select a+1, repeat(a+1, 10), c, d, e, f, g, h from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:29
insert into test.t1 select a+2, repeat(a+2, 10), c, d, e, f, g, h from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:30
insert into test.t1 select a+4, repeat(a+4, 10), c, d, e, f, g, h from test.t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:33
select a,
       hex(b),
       sha2(c,256),
       length(c),
       sha2(d,256),
       length(d),
       sha2(e,256),
       length(e),
       sha2(f,256),
       length(f),
       sha2(g,256),
       length(g),
       sha2(h,256),
       length(h) from test.t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:60
create table test.t1 (
  a int unsigned primary key,
  b varbinary(20),               
  c varbinary(2000),             
  d blob,                        
  e mediumblob,                  
  f blob,                        
  g longblob,                    
  h longblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:76
select o.a, o.b, sha2(o.c,256), length(o.c), sha2(o.d,256), length(o.d), sha2(o.e,256), length(o.e), sha2(o.f,256), length(o.f), sha2(o.g,256), length(o.g), sha2(o.h,256), length(o.h),
       r.a, r.b, sha2(r.c,256), length(r.c), sha2(r.d,256), length(r.d), sha2(r.e,256), length(r.e), sha2(r.f,256), length(r.f), sha2(r.g,256), length(r.g), sha2(r.h,256), length(r.h)
 from  t1_orig o join t1 r
   on  o.a = r.a
where  LEFT(o.b,10) != r.b or  
       length(r.b) != 10 or
       o.c != r.c or
       o.d != r.d or
       o.e != r.e or
       o.f != r.f or
       o.g != r.g or
       o.h != r.h;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:90
create table test.t1 (
  a int unsigned primary key,
  b varbinary(2000),             
  c tinyblob,                    
  d mediumblob,                  
  e longblob,                    
  f mediumblob,                  
  g longblob,                    
  h longblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:121
create table test.t1 (
  a int unsigned primary key,
  b tinyblob,                    
  c blob,                        
  d longblob,                    
  e longblob,                    
  f longblob,                    
  g longblob,                    
  h longblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:151
create table test.t1 (
  a int unsigned primary key,
  b blob,                        
  c mediumblob,                  
  d longblob,                    
  e longblob,                    
  f longblob,                    
  g longblob,                    
  h longblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:181
create table test.t1 (
  a int unsigned primary key,
  b mediumblob,                  
  c longblob,                    
  d longblob,                    
  e longblob,                    
  f longblob,                    
  g longblob,                    
  h longblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:211
create table test.t1 (
  a int unsigned primary key,
  b longblob,                    
  c longblob,                    
  d longblob,                    
  e longblob,                    
  f longblob,                    
  g longblob,                    
  h longblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:249
create table test.t1 (
  a int unsigned primary key,
  b binary(20),                  
  c binary(200),                 
  d tinyblob,                    
  e varbinary(2000),             
  f varbinary(200),              
  g blob,                        
  h mediumblob                   
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:265
select o.a, o.b, sha2(o.c,256), length(o.c), sha2(o.d,256), length(o.d), sha2(o.e,256), length(o.e), sha2(o.f,256), length(o.f), sha2(o.g,256), length(o.g), sha2(o.h,256), length(o.h),
       r.a, r.b, sha2(r.c,256), length(r.c), sha2(r.d,256), length(r.d), sha2(r.e,256), length(r.e), sha2(r.f,256), length(r.f), sha2(r.g,256), length(r.g), sha2(r.h,256), length(r.h)
 from  t1_orig o join t1 r
   on  o.a = r.a
where  o.b != r.b                
       or o.c != left(r.c, 140)
       or length(o.c) != 140     
       or left(o.d, 255) != r.d  
       or left(o.e,2000) != r.e
       or length(r.e) != 2000    
       or left(o.f,200) != r.f
       or length(r.f) != 200     
       or o.g != r.g             
       or o.h != r.h             
;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:282
create table test.t1 (
  a int unsigned primary key,
  b binary(20),                  
  c binary(200),                 
  d varbinary(200),              
  e tinyblob,                    
  f binary(200),                 
  g varbinary(2000),             
  h blob                         
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:298
select o.a, o.b, sha2(o.c,256), length(o.c), sha2(o.d,256), length(o.d), sha2(o.e,256), length(o.e), sha2(o.f,256), length(o.f), sha2(o.g,256), length(o.g), sha2(o.h,256), length(o.h),
       r.a, r.b, sha2(r.c,256), length(r.c), sha2(r.d,256), length(r.d), sha2(r.e,256), length(r.e), sha2(r.f,256), length(r.f), sha2(r.g,256), length(r.g), sha2(r.h,256), length(r.h)
 from  t1_orig o join t1 r
   on  o.a = r.a
where  o.b != r.b                
       or o.c != left(r.c, 140)
       or length(o.c) != 140     
       or left(o.d, 200) != r.d  
       or left(o.e, 255) != r.e
       or length(r.e) != 255     
       or left(o.f, 200) != r.f
       or length(r.f) != 200     
       or left(o.g, 2000) != r.g
       or length(r.g) != 2000    
       or o.h != r.h             
;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:317
create table test.t1 (
  a int unsigned primary key,
  b binary(20),                  
  c binary(200),                 
  d binary(200),                 
  e varbinary(200),              
  f binary(200),                 
  g tinyblob,                    
  h varbinary(2000)              
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:333
select o.a, o.b, sha2(o.c,256), length(o.c), sha2(o.d,256), length(o.d), sha2(o.e,256), length(o.e), sha2(o.f,256), length(o.f), sha2(o.g,256), length(o.g), sha2(o.h,256), length(o.h),
       r.a, r.b, sha2(r.c,256), length(r.c), sha2(r.d,256), length(r.d), sha2(r.e,256), length(r.e), sha2(r.f,256), length(r.f), sha2(r.g,256), length(r.g), sha2(r.h,256), length(r.h)
 from  t1_orig o join t1 r
   on  o.a = r.a
where  o.b != r.b                
       or o.c != left(r.c, 140)
       or length(o.c) != 140     
       or left(o.d, 200) != r.d  
       or left(o.e, 200) != r.e
       or length(r.e) != 200     
       or left(o.f, 200) != r.f
       or length(r.f) != 200     
       or left(o.g, 255) != r.g
       or length(r.g) != 255     
       or left(o.h, 2000) != r.h
       or length(r.h) != 2000    
;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:353
create table test.t1 (
  a int unsigned primary key,
  b binary(20),                  
  c binary(200),                 
  d binary(200),                 
  e binary(200),                 
  f binary(200),                 
  g varbinary(200),              
  h tinyblob                     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:369
select o.a, o.b, sha2(o.c,256), length(o.c), sha2(o.d,256), length(o.d), sha2(o.e,256), length(o.e), sha2(o.f,256), length(o.f), sha2(o.g,256), length(o.g), sha2(o.h,256), length(o.h),
       r.a, r.b, sha2(r.c,256), length(r.c), sha2(r.d,256), length(r.d), sha2(r.e,256), length(r.e), sha2(r.f,256), length(r.f), sha2(r.g,256), length(r.g), sha2(r.h,256), length(r.h)
 from  t1_orig o join t1 r
   on  o.a = r.a
where  o.b != r.b                
       or o.c != left(r.c, 140)
       or length(o.c) != 140     
       or left(o.d, 200) != r.d  
       or left(o.e, 200) != r.e
       or length(r.e) != 200     
       or left(o.f, 200) != r.f
       or length(r.f) != 200     
       or left(o.g, 200) != r.g
       or length(r.g) != 200     
       or left(o.h, 255) != r.h
       or length(r.h) != 255     
;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:389
create table test.t1 (
  a int unsigned primary key,
  b binary(20),                  
  c binary(200),                 
  d binary(200),                 
  e binary(200),                 
  f binary(200),                 
  g binary(200),                 
  h varbinary(200)               
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:405
select o.a, o.b, sha2(o.c,256), length(o.c), sha2(o.d,256), length(o.d), sha2(o.e,256), length(o.e), sha2(o.f,256), length(o.f), sha2(o.g,256), length(o.g), sha2(o.h,256), length(o.h),
       r.a, r.b, sha2(r.c,256), length(r.c), sha2(r.d,256), length(r.d), sha2(r.e,256), length(r.e), sha2(r.f,256), length(r.f), sha2(r.g,256), length(r.g), sha2(r.h,256), length(r.h)
 from  t1_orig o join t1 r
   on  o.a = r.a
where  o.b != r.b                
       or o.c != left(r.c, 140)
       or length(o.c) != 140     
       or left(o.d, 200) != r.d  
       or left(o.e, 200) != r.e
       or length(r.e) != 200     
       or left(o.f, 200) != r.f
       or length(r.f) != 200     
       or left(o.g, 200) != r.g
       or length(r.g) != 200     
       or left(o.h, 200) != r.h
       or length(r.h) != 200     
;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:424
create table test.t1 (
  a int unsigned primary key,
  b binary(20),                  
  c binary(200),                 
  d binary(200),                 
  e binary(200),                 
  f binary(200),                 
  g binary(200),                 
  h binary(200)                  
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:458
drop table test.t1_orig;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:464
create table test.t2 (
  a int unsigned primary key,
  tinytext1 tinytext,
  tinytext2 tinytext,
  tinytext3 tinytext,
  tinytext4 tinytext,
  text1 text,
  text2 text,
  text3 text,
  text4 text,
  mediumtext1 mediumtext,
  mediumtext2 mediumtext,
  mediumtext3 mediumtext,
  mediumtext4 mediumtext,
  longtext1 longtext,
  longtext2 longtext,
  longtext3 longtext,
  longtext4 longtext
) engine=ndb character set UTF8MB4;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:484
insert into test.t2 values (1,
  repeat('Tartan', 40),    
  repeat('Tartan', 40),
  repeat('Tartan', 40),
  repeat('Tartan', 40),
  repeat('Tartan', 4096),  
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),  
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),   
  repeat('Tartan', 4096),
  repeat('Tartan', 4096),
  repeat('Tartan', 4096));
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:502
insert into test.t2 values  (0,
  NULL, NULL, NULL, NULL,
  NULL, NULL, NULL, NULL,
  NULL, NULL, NULL, NULL,
  NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:509
select a,
 sha2(tinytext1,256), sha2(tinytext2,256), sha2(tinytext3,256), sha2(tinytext4,256),
 length(tinytext1), length(tinytext2), length(tinytext3), length(tinytext4),
 sha2(text1,256), sha2(text2,256), sha2(text3,256), sha2(text4,256),
 length(text1), length(text2), length(text3), length(text4),
 sha2(mediumtext1,256), sha2(mediumtext2,256), sha2(mediumtext3,256), sha2(mediumtext4,256),
 length(mediumtext1), length(mediumtext2), length(mediumtext3), length(mediumtext4),
 sha2(longtext1,256), sha2(longtext2,256), sha2(longtext3,256), sha2(longtext4,256),
 length(longtext1), length(longtext2), length(longtext3), length(longtext4) from test.t2 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:524
create table test.t2 (
  a int unsigned primary key,
  tinytext1 tinyblob,    
  tinytext2 blob,        
  tinytext3 mediumblob,  
  tinytext4 longblob,    
  text1 tinyblob,        
  text2 blob,            
  text3 mediumblob,      
  text4 longblob,        
  mediumtext1 tinyblob,  
  mediumtext2 blob,      
  mediumtext3 mediumblob,
  mediumtext4 longblob,  
  longtext1 tinyblob,    
  longtext2 blob,        
  longtext3 mediumblob,  
  longtext4 longblob     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:547
select count(*) from test.t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:560
drop table test.t2_orig;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:566
create table test.t2 (
  a int unsigned primary key,
  tinyblob1 tinyblob,
  tinyblob2 tinyblob,
  tinyblob3 tinyblob,
  tinyblob4 tinyblob,
  blob1 blob,
  blob2 blob,
  blob3 blob,
  blob4 blob,
  mediumblob1 mediumblob,
  mediumblob2 mediumblob,
  mediumblob3 mediumblob,
  mediumblob4 mediumblob,
  longblob1 longblob,
  longblob2 longblob,
  longblob3 longblob,
  longblob4 longblob
) engine=ndb character set UTF8MB4;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:611
select a,
 sha2(tinyblob1,256), sha2(tinyblob2,256), sha2(tinyblob3,256), sha2(tinyblob4,256),
 length(tinyblob1), length(tinyblob2), length(tinyblob3), length(tinyblob4),
 sha2(blob1,256), sha2(blob2,256), sha2(blob3,256), sha2(blob4,256),
 length(blob1), length(blob2), length(blob3), length(blob4),
 sha2(mediumblob1,256), sha2(mediumblob2,256), sha2(mediumblob3,256), sha2(mediumblob4,256),
 length(mediumblob1), length(mediumblob2), length(mediumblob3), length(mediumblob4),
 sha2(longblob1,256), sha2(longblob2,256), sha2(longblob3,256), sha2(longblob4,256),
 length(longblob1), length(longblob2), length(longblob3), length(longblob4) from test.t2 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:626
create table test.t2 (
  a int unsigned primary key,
  tinyblob1 tinytext,    
  tinyblob2 text,        
  tinyblob3 mediumtext,  
  tinyblob4 longtext,    
  blob1 tinytext,        
  blob2 text,            
  blob3 mediumtext,      
  blob4 longtext,        
  mediumblob1 tinytext,  
  mediumblob2 text,      
  mediumblob3 mediumtext,
  mediumblob4 longtext,  
  longblob1 tinytext,    
  longblob2 text,        
  longblob3 mediumtext,  
  longblob4 longtext     
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:670
create table t2(id int primary key, text_val text character set UTF8MB4, blob_val blob)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:671
insert into t2 values(11111, REPEAT(UNHEX("E38182"), 100), REPEAT(UNHEX("E38182"), 100));
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:672
insert into t2 values(22222, CONCAT("AA",REPEAT(UNHEX("E38182"), 100)), CONCAT("AA",REPEAT(UNHEX("E38182"), 100)));
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:673
select length(text_val), char_length(text_val), length(blob_val), char_length(blob_val) from t2 order by id;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:678
create table t2(id int primary key, text_val tinyblob, blob_val tinytext character set UTF8MB4)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:695
select length(blob_val), char_length(blob_val) from t2 where id = 11111;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:696
select length(blob_val), char_length(blob_val) from t2 where id = 22222;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:698
select length(blob_val), char_length(blob_val) from t2 order by id;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:703
select length(text_val), char_length(text_val) from t2 where id = 11111;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:704
select length(text_val), char_length(text_val) from t2 where id = 22222;
--#
-- source: suite/ndb/t/ndb_restore_conv_binary.test:706
select length(text_val), char_length(text_val) from t2 order by id;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_charbinary.test:19
CREATE TABLE t2(
  c1 char(2), c2 char(128), c3 char(255),
  b1 binary(2), b2 binary(128), b3 binary(255),
  vc1 varchar(2), vc2 varchar(255), vc3 varchar(1024),
  vb1 varbinary(2), vb2 varbinary(255), vb3 varbinary(1024)
) CHARACTER SET latin1 ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_charbinary.test:26
INSERT INTO t2 VALUES(
  repeat('a', 2), repeat('b', 128), repeat('c', 255),
  repeat('d', 2), repeat('e', 128), repeat('f', 255),
  repeat('g', 2), repeat('h', 255), repeat('i', 1024),
  repeat('j', 2), repeat('k', 255), repeat('l', 1024)
);
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_charbinary.test:60
CREATE TABLE t2_myisam ENGINE=MYISAM AS SELECT * FROM t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_charbinary.test:69
SELECT
  length(c1), length(c2), length(c3),
  length(b1), length(b2), length(b2),
  length(vc1), length(vc2), length(vc3),
  length(vb1), length(vb2), length(vb3)
FROM t2;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_charbinary.test:77
SELECT COUNT(*) FROM t2 NATURAL JOIN t2_myisam;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_charbinary.test:78
DROP TABLE t2_myisam;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_integral.test:19
CREATE TABLE t1(
  t1 tinyint,  t2 tinyint,  ut1 tinyint unsigned,
  s1 smallint,  s2 smallint,  us1 smallint unsigned,
  m1 mediumint,  m2 mediumint,  um1 mediumint unsigned,
  i1 int,  i2 int,  ui1 int unsigned,
  b1 bigint,  b2 bigint,  ub1 bigint unsigned
) ENGINE=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_integral.test:27
INSERT INTO t1 VALUES(
  -128, 127, 255,
  -32768, 32767, 65535,
  -8388608, 8388607, 16777215,
  -2147483648, 2147483647, 4294967295,
  -9223372036854775808, 9223372036854775807, 18446744073709551615
);
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_integral.test:55
CREATE TABLE t1_myisam ENGINE=MYISAM AS SELECT * FROM t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_integral.test:67
SELECT COUNT(*) FROM t1 NATURAL JOIN t1_myisam;
--#
-- source: suite/ndb/t/ndb_restore_conv_lossy_integral.test:68
DROP TABLE t1_myisam;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:7
create table t1 (
  a int unsigned primary key,
  b char(20) character set latin1,
  c int unsigned
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:16
select sum(1),sum(isnull(b)),min(b),max(b) from t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:22
create table t1 (
  a int primary key,
  b text,
  c int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:28
insert into t1 values (1,repeat('a',1000),10);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:29
insert into t1 values (2,repeat('b',2000),20);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:30
insert into t1 values (3,repeat('c',3000),30);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:37
create table t1 (
  a int primary key,
  c int,
  b text
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:47
select count(*) from t1 x, t1old y
where x.a = y.a and x.b = y.b and x.c = y.c;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:50
drop table t1old;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:57
create table t1 (
  c1 char(10),
  c2 varchar(100),
  c3 varchar(1000),
  b1 binary(10),
  b2 varbinary(100),
  b3 varbinary(1000),
  d varchar(8000),
  a int unsigned primary key
) engine=ndb character set latin1;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:69
insert into t1 values
  ('aaa1','bbb1','ccc1','ddd1','eee1','fff1',repeat('x',2000),1),
  ('aaa2','bbb2','ccc2','ddd2','eee2','fff2',repeat('y',4000),2),
  ('aaa3','bbb3','ccc3','ddd3','eee3','fff3',repeat('z',6000),3);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:76
select a,
trim(trailing char(0) from c1) as c1,c2,c3,
trim(trailing char(0) from b1) as b1,b2,b3
from t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:87
create table t1 (
  b1 char(10),
  b2 varchar(100),
  b3 varchar(1000),
  c1 binary(10),
  c2 varbinary(100),
  c3 varbinary(1000),
  d varchar(8000),
  a int unsigned primary key
) engine=ndb character set latin1;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:127
create table t1 (
  b1 char(10),
  b2 varchar(100),
  b3 varchar(1000),
  c1 binary(10),
  c2 varbinary(100),
  c3 varbinary(1000),
  d text,
  a int unsigned primary key
) engine=ndb character set latin1;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:162
create table t1 (
  b text,
  c varchar(8000) character set latin1,
  d text,
  a int unsigned primary key
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:169
insert into t1 values (repeat('a',3333),repeat('b',5555),repeat('c',7777),1);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:170
insert into t1 values (repeat('d',7777),repeat('e',5555),repeat('f',3333),2);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:171
insert into t1 values (null,repeat('h',5555),repeat('i',3333),3);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:172
insert into t1 values (repeat('j',7777),null,repeat('l',3333),4);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:173
insert into t1 values (repeat('m',7777),repeat('n',5555),null,5);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:183
create table t1 (
  b varchar(8000) character set latin1,
  c text,
  d text,
  a int unsigned primary key
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:200
create table t1 (
  x int,
  a int primary key auto_increment,
  b int,
  c bigint,
  y int,
  d varchar(8000) character set latin1
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:209
insert into t1 (x,b,c,d) values (1,10,100,repeat('d',30));
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:217
select count(*),max(a),max(b),max(c),max(length(d)) from t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:227
create table t1 (
  d text,
  z char(10),
  b int,
  w char(10),
  c bigint,
  a int primary key auto_increment
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:242
select count(*) from t1 x, t1old y
where x.a = y.a and x.b = y.b and x.c = y.c and x.d = y.d;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:250
create table t1 (
  a char(1) primary key,
  b text,
  c varchar(10) character set latin1
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:256
insert into t1 values ('a',concat('x',repeat('a',1000)),'0123456789');
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:257
insert into t1 values ('b',concat('y',repeat('b',2000)),'012345');
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:258
insert into t1 values ('c',concat('z',repeat('c',3000)),'01234');
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:261
select a,length(b),trim(trailing a from b),c
from t1 order by a;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:270
create table t1 (
  a char(1) primary key,
  b varchar(2001) character set latin1,
  c varchar(5) character set latin1
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:286
create table t1old (
  a int unsigned primary key auto_increment,
  b text,
  c varchar(8000) character set latin1,
  d text,
  e varchar(20),
  f int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:295
insert into t1old (b,c,d,e,f)
  values (repeat('b',20),repeat('c',30),repeat('d',40),'e',1);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:301
select concat(b,c),concat(c,d),concat(d,b),concat(e,'e'),2*f
    from t1old;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:305
select count(*),max(length(b)),max(length(c)),max(length(d)),max(length(e)),max(f)
from t1old;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:309
select count(*) from t1 x, t1old y
where x.a = y.a and x.b = y.b and x.c = y.c and x.d = y.d and x.e = y.e and x.f = y.f;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:312
create table t1 (
  a int unsigned primary key auto_increment,
  b text,
  c varchar(8000) character set latin1,
  d text,
  e varchar(20),
  f int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:322
create table t1 (
  e varchar(20),
  f int,
  a int unsigned primary key auto_increment,
  b varchar(8000) character set latin1,
  c text,
  d text
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:334
insert into t1 select * from t1old;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:366
create table t1 (
  a int primary key,
  b varchar(5000),
  c varchar(5000)
) engine=ndb character set latin1;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:372
insert into t1 values (1,null,null);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:380
create table t1 (
  a int primary key,
  b text,
  c varchar(10000) character set latin1
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:398
create table t1(
  a int unsigned primary key,
  b varchar(6144) character set latin1
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:405
alter table t1 add column c int;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:408
insert into t1 values (1,repeat('b',2000), 10);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:409
insert into t1 values (2,repeat('t',2000), 20);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:410
insert into t1 values (3,repeat('g',2000), 30);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:419
create table t1(
  a int unsigned primary key,
  b text,
  c int
) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:439
create table text2text (pk int primary key, 
                        t1 tinytext, t2 text, t3 mediumtext, t4 longtext, 
                        t5 tinytext, t6 text, t7 mediumtext, t8 longtext,
                        t9 tinytext, t10 text, t11 mediumtext, t12 longtext,
                        t13 tinytext, t14 text, t15 mediumtext, t16 longtext)engine=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:444
insert into text2text values(1, 
                        REPEAT("A",255), REPEAT("A",5000), REPEAT("A",65536), REPEAT("A", 30000),
                        REPEAT("A",255), REPEAT("A",5000), REPEAT("A",65537), REPEAT("A", 30000),
                        REPEAT("A",255), REPEAT("A",5000), REPEAT("A",65540), REPEAT("A", 30000),
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:449
insert into text2text values(2, "", "", "", "", "", "", "", "", "", "", "", "", NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:450
insert into text2text values(3, 
                        REPEAT(" -,.;",51), REPEAT(" -,.;",1000), REPEAT(" -,.;",2000), REPEAT(" -,.;", 6000),
                        REPEAT(" -,.;",51), REPEAT(" -,.;",1000), REPEAT(" -,.;",2001), REPEAT(" -,.;", 6000),
                        REPEAT(" -,.;",51), REPEAT(" -,.;",1000), REPEAT(" -,.;",2002), REPEAT(" -,.;", 6000),
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:455
insert into text2text values(4, 
                        REPEAT("12345",51), REPEAT("12345",1000), REPEAT("12345",2000), REPEAT("12345", 6000),
                        REPEAT("12345",51), REPEAT("12345",1000), REPEAT("12345",2001), REPEAT("12345", 6000),
                        REPEAT("12345",51), REPEAT("12345",1000), REPEAT("12345",2002), REPEAT("12345", 6000),
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:460
insert into text2text values(5, 
                        REPEAT("abcde",51), REPEAT("abcde",1000), REPEAT("abcde",2000), REPEAT("abcde", 6000),
                        REPEAT("abcde",51), REPEAT("abcde",1000), REPEAT("abcde",2001), REPEAT("abcde", 6000),
                        REPEAT("abcde",51), REPEAT("abcde",1000), REPEAT("abcde",2002), REPEAT("abcde", 6000),
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:465
insert into text2text values(6, 
                        REPEAT("     ",51), REPEAT("     ",1000), REPEAT("     ",2000), REPEAT("     ", 6000),
                        REPEAT("     ",51), REPEAT("     ",1000), REPEAT("     ",2001), REPEAT("     ", 6000),
                        REPEAT("     ",51), REPEAT("     ",1000), REPEAT("     ",2002), REPEAT("     ", 6000),
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:470
insert into text2text values(7, 
                        REPEAT("a%d4 ",51), REPEAT("a%d4 ",1000), REPEAT("a%d4 ",2000), REPEAT("a%d4 ", 6000),
                        REPEAT("a%d4 ",51), REPEAT("a%d4 ",1000), REPEAT("a%d4 ",2001), REPEAT("a%d4 ", 6000),
                        REPEAT("a%d4 ",51), REPEAT("a%d4 ",1000), REPEAT("a%d4 ",2002), REPEAT("a%d4 ", 6000),
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:475
insert into text2text values(8, 
                        NULL, NULL, NULL, NULL,
                        NULL, NULL, NULL, NULL,
                        NULL, NULL, NULL, NULL,
                        NULL, NULL, NULL, NULL);
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:484
drop table text2text;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:485
create table text2text (pk int primary key, 
                        t1 text, t2 mediumtext, t3 longtext, t4 tinytext,
                        t5 mediumtext, t6 longtext, t7 tinytext, t8 text,
                        t9 longtext, t10 tinytext, t11 text, t12 mediumtext,
                        t13 text, t14 mediumtext, t15 longtext, t16 tinytext)engine=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:498
select LENGTH(t1), LENGTH(t2), LENGTH(t3), LENGTH(t4), LENGTH(t5), LENGTH(t6), LENGTH(t7), LENGTH(t8), LENGTH(t9), LENGTH(t10), LENGTH(t11), LENGTH(t12) from text2text order by pk;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:519
create table text2text (pk int primary key, 
                        t1 text not null, t2 mediumtext not null, t3 longtext not null, t4 tinytext not null,
                        t5 mediumtext not null, t6 longtext not null, t7 tinytext not null, t8 text not null,
                        t9 longtext not null, t10 tinytext not null, t11 text not null, t12 mediumtext not null,
                        t13 text not null, t14 mediumtext not null, t15 longtext not null, t16 tinytext not null)engine=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:550
create table text2text (pk int primary key, 
                        t1 text character set utf8mb3, t2 mediumtext character set utf8mb3, t3 longtext character set utf8mb3, t4 tinytext character set utf8mb3,
                        t5 mediumtext character set utf8mb3, t6 longtext character set utf8mb3, t7 tinytext character set utf8mb3, t8 text character set utf8mb3,
                        t9 longtext character set utf8mb3, t10 tinytext character set utf8mb3, t11 text character set utf8mb3, t12 mediumtext character set utf8mb3,
                        t13 text character set utf8mb3, t14 mediumtext character set utf8mb3, t15 longtext character set utf8mb3, t16 tinytext character set utf8mb3)engine=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:566
create table text2text (pk mediumint primary key, 
                        t1 text, t2 mediumtext, t3 longtext, t4 tinytext,
                        t5 mediumtext, t6 longtext, t7 tinytext, t8 text,
                        t9 longtext, t10 tinytext, t11 text, t12 mediumtext,
                        t13 text, t14 mediumtext, t15 longtext, t16 tinytext)engine=NDB;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:582
create table text2text(id char(10) character set latin1 primary key, val text)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:583
insert into text2text values("1111111111", REPEAT("A", 500));
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:584
insert into text2text values("2222222222", REPEAT("B", 500));
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:590
create table text2text(id varchar(5) character set latin1 primary key, val mediumtext)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:602
create table text2text(id int primary key, val text character set utf8mb3)engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:603
insert into text2text values(11111, REPEAT(UNHEX("E38182"), 100));
--#
-- source: suite/ndb/t/ndb_restore_conv_more.test:604
insert into text2text values(22222, CONCAT("A",REPEAT(UNHEX("E38182"), 100)));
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
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:261
select count(1), max(mv_idx) from test.type2_1;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:263
select count(1), max(mv_idx) from test.type2_2;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:265
select count(1), max(mv_idx) from test.type2_3;
--#
-- source: suite/ndb/t/ndb_restore_conv_pk_slice_remap.test:267
select count(1), max(mv_idx) from test.type2_4;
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
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:60
create table t3 as select * from t1;
--#
-- source: suite/ndb/t/ndb_restore_conv_promotion.test:66
select count(*) from t1 natural join t3;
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
-- source: suite/ndb/t/ndb_restore_debug.test:79
create table test.t1 (a int primary key, b int, c int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_restore_debug.test:91
insert into test.t1 values (1000,1000,999);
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
-- source: suite/ndb/t/ndb_restore_discover.test:17
CREATE TABLE t1 (id INT) ENGINE=NDBCluster;
--#
-- source: suite/ndb/t/ndb_restore_discover.test:18
CREATE TABLE t2 (id INT) ENGINE=NDBCluster;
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
-- source: suite/ndb/t/ndb_restore_indexbuild.test:69
insert into t1 values (1,1), (2,2), (3,3), (4,4), (5,5);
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
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:349
drop table t1_c,t3_c,t4_c,t5_c,t6_c,t7_c,t8_c,t9_c;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:360
drop table t2_c;
--#
-- source: suite/ndb/t/ndb_restore_schema_partitions.test:361
drop table t1,t2,t3,t4,t5,t6,t7,t8,t9;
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
