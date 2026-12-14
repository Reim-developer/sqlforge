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
-- source: t/distinct.test:630
SET @old_max_heap_table_size = @@max_heap_table_size;
--#
-- source: t/distinct.test:631
SET @@max_heap_table_size = 16384;
--#
-- source: t/distinct.test:635
SET @old_sort_buffer_size = @@sort_buffer_size;
--#
-- source: t/distinct.test:636
SET @@sort_buffer_size = 32804;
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
-- source: t/distinct.test:659
EXPLAIN FORMAT=tree SELECT DISTINCT c2 FROM t1 GROUP BY c1 HAVING COUNT(*) > 1;
--#
-- source: t/distinct.test:660
SELECT DISTINCT c2 FROM t1 GROUP BY c1 HAVING COUNT(*) > 1;
--#
-- source: t/distinct.test:666
SET @@sort_buffer_size = @old_sort_buffer_size;
--#
-- source: t/distinct.test:667
SET @@max_heap_table_size = @old_max_heap_table_size;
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
-- source: t/distinct.test:686
SET @tmp_table_size_save= @@tmp_table_size;
--#
-- source: t/distinct.test:687
SET @@tmp_table_size= 1024;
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
-- source: t/distinct.test:717
SET @@tmp_table_size= @tmp_table_size_save;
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
-- source: t/distinct.test:733
SET @@SESSION.optimizer_switch="derived_merge=off";
--#
-- source: t/distinct.test:736
SELECT DISTINCT subselect.b
FROM t1 LEFT JOIN 
     (SELECT it_b.* FROM t1 as it_a LEFT JOIN t1 as it_b ON true) AS subselect 
     ON t1.a = subselect.b
;
--#
-- source: t/distinct.test:756
INSERT INTO t1 VALUES (2),(3);
--#
-- source: t/distinct.test:760
CREATE TABLE t3 (
  a INT,
  b INT,
  PRIMARY KEY (b)
);
--#
-- source: t/distinct.test:765
INSERT INTO t3 VALUES (2001,1), (2007,2);
--#
-- source: t/distinct.test:768
SELECT DISTINCT t3.a AS t3_date
FROM t1
     LEFT JOIN t2 ON false
     LEFT JOIN t3 ON t2.b = t3.b
LIMIT 1;
--#
-- source: t/distinct.test:785
INSERT INTO t1 VALUES (1,3), (2,4), (1,5),
(1,3), (2,1), (1,5), (1,7), (3,1),
(3,2), (3,1), (2,4);
--#
-- source: t/distinct.test:790
SELECT DISTINCT (COUNT(DISTINCT b) + 1) AS c FROM t1 GROUP BY a;
--#
-- source: t/distinct.test:805
CREATE TABLE t1(c1 int, c2 VARCHAR(1) COLLATE utf8mb4_0900_as_cs);
--#
-- source: t/distinct.test:806
INSERT INTO t1 VALUES (1, 'a');
--#
-- source: t/distinct.test:807
INSERT INTO t1 VALUES (2, 'A');
--#
-- source: t/distinct.test:808
SELECT DISTINCT c2 FROM t1 GROUP BY c1;
--#
-- source: t/distinct.test:817
CREATE TABLE t(a INT, b INT);
--#
-- source: t/distinct.test:818
INSERT INTO t VALUES(1,2);
--#
-- source: t/distinct.test:819
INSERT INTO t VALUES(2,4);
--#
-- source: t/distinct.test:820
SELECT  LEAST(1,COUNT(DISTINCT a)) FROM t GROUP BY a;
--#
-- source: t/distinct.test:821
SELECT DISTINCT LEAST(1,COUNT(DISTINCT a)) FROM t GROUP BY a;
--#
-- source: t/distinct.test:828
SET @old_optimizer_switch=@@optimizer_switch;
--#
-- source: t/distinct.test:829
SET optimizer_switch='block_nested_loop=off';
--#
-- source: t/distinct.test:831
CREATE TABLE t1 (
  pk integer NOT NULL,
  f1 integer,
  f2 varchar(10),
  f3 varchar(255)
);
--#
-- source: t/distinct.test:838
INSERT INTO t1 VALUES (14,7,'G','W');
--#
-- source: t/distinct.test:839
INSERT INTO t1 VALUES (16,8,'W','p');
--#
-- source: t/distinct.test:840
INSERT INTO t1 VALUES (23,NULL,'q','w');
--#
-- source: t/distinct.test:845
SELECT DISTINCT table1.pk FROM t1 AS table1 LEFT JOIN t1 AS table2 ON table1.f2=table2.f3 WHERE table2.f1 IS NULL;
--#
-- source: t/distinct.test:848
EXPLAIN FORMAT=tree SELECT DISTINCT table1.pk FROM t1 AS table1 LEFT JOIN t1 AS table2 ON table1.f2=table2.f3 WHERE table2.f1 IS NULL;
--#
-- source: t/distinct.test:857
CREATE TABLE t1 (
  pk integer
);
--#
-- source: t/distinct.test:861
INSERT INTO t1 VALUES (3);
--#
-- source: t/distinct.test:863
CREATE TABLE t2 (
  pk integer,
  f1 integer
);
--#
-- source: t/distinct.test:868
INSERT INTO t2 VALUES (12,4);
--#
-- source: t/distinct.test:870
CREATE TABLE t3 (
  pk integer,
  f2 integer,
  f3 integer
);
--#
-- source: t/distinct.test:876
INSERT INTO t3 VALUES (56,0,4);
--#
-- source: t/distinct.test:877
INSERT INTO t3 VALUES (97,3,4);
--#
-- source: t/distinct.test:888
SET optimizer_switch=@old_optimizer_switch;
--#
-- source: t/distinct.test:895
SET @@sort_buffer_size = 32768;
--#
-- source: t/distinct.test:896
CREATE TABLE t1 ( f FLOAT );
--#
-- source: t/distinct.test:897
INSERT INTO t1 VALUES (0.0);
--#
-- source: t/distinct.test:898
INSERT INTO t1 SELECT RAND() FROM t1 AS t1, t1 AS t2;
--#
-- source: t/distinct.test:902
INSERT INTO t1 SELECT RAND() FROM t1;
--#
-- source: t/distinct.test:908
EXPLAIN FORMAT=tree SELECT DISTINCT COUNT(*) AS num FROM t1 GROUP BY f HAVING num=1;
--#
-- source: t/distinct.test:909
SELECT DISTINCT COUNT(*) AS num FROM t1 GROUP BY f HAVING num=1;
--#
-- source: t/distinct.test:918
CREATE TABLE t1 (
  a INTEGER NOT NULL,
  b BIT(62) NOT NULL
);
--#
-- source: t/distinct.test:922
SELECT DISTINCT b FROM t1 GROUP BY a, b;
--#
-- source: t/distinct.test:930
INSERT INTO t1 VALUES(1, 1), (2, 2), (3, 3);
--#
-- source: t/distinct.test:943
CREATE TABLE t1 (f1 INTEGER, f2 VARCHAR(10));
--#
-- source: t/distinct.test:944
INSERT INTO t1 VALUES (1,"aaa"), (1,"bbb"),(1,"aaaa"),(1,"bbbb");
--#
-- source: t/distinct.test:946
SELECT DISTINCT f1, LENGTH(F2) FROM t1 GROUP BY f1,LENGTH(F2) ORDER BY 1,2;
--#
-- source: t/distinct.test:955
CREATE TABLE t2 ( a INTEGER );
--#
-- source: t/distinct.test:956
CREATE TABLE t3 ( a INTEGER );
--#
-- source: t/distinct.test:958
SELECT DISTINCT t1.a
  FROM t1, t2, t3
  WHERE t1.a = t2.a AND t2.a IS NULL
  HAVING t1.a = 8
  ORDER BY t1.a;
--#
-- source: t/distinct.test:970
CREATE TABLE t1(f1 INTEGER);
--#
-- source: t/distinct.test:971
INSERT INTO t1 VALUES (1),(NULL);
--#
-- source: t/distinct.test:972
SELECT DISTINCT f1 FROM t1 GROUP BY f1 WITH ROLLUP ORDER BY f1, ANY_VALUE(GROUPING(f1));
--#
-- source: t/distinct.test:977
CREATE TABLE t1(f1 integer,f2 integer);
--#
-- source: t/distinct.test:978
INSERT INTO t1 VALUES (1,100000), (2,100000);
--#
-- source: t/distinct.test:980
SELECT SQL_SMALL_RESULT DISTINCT t1.f1/t1.f2 FROM t1;
--#
-- source: t/distinct.test:982
SELECT SQL_BIG_RESULT DISTINCT t1.f1/t1.f2 FROM t1;
--#
-- source: t/distinct.test:988
CREATE TABLE t1(v INTEGER);
--#
-- source: t/distinct.test:990
INSERT INTO t1 VALUES
 (-2007568257), (-2007568260), (-2007570000), (-2007567234), (-2007567230),
 (2007568257), (2007568260), (2007570000), (2007567234), (2007567230);
--#
-- source: t/distinct.test:994
SELECT SQL_SMALL_RESULT DISTINCT CAST(v AS FLOAT) FROM t1;
--#
-- source: t/distinct.test:995
SELECT SQL_BIG_RESULT DISTINCT CAST(v AS FLOAT) FROM t1;
--#
-- source: t/distinct.test:1002
CREATE TABLE tt (
  id BIGINT UNSIGNED NOT NULL,
  name VARCHAR(20),
  time VARCHAR(20),
  PRIMARY KEY (id)
);
--#
-- source: t/distinct.test:1009
INSERT INTO tt VALUES (0, 'kk', '20230312'),
                      (1, 'kk', '20230309'),
                      (2, 'kk', '20230314'),
                      (3, 'kk', '20230320'),
                      (4, 'ss', '20230305'),
                      (5, 'ss', '20230304'),
                      (6, 'ss', '20230320');
--#
-- source: t/distinct.test:1017
SELECT DISTINCT t0.name, STR_TO_DATE(t0.time,'%Y%m%d')
FROM (SELECT * FROM tt) AS t0
ORDER BY t0.name, STR_TO_DATE(t0.time,'%Y%m%d');
--#
-- source: t/distinct_group_by_hypergraph.test:11
SELECT SQL_SMALL_RESULT;
--#
-- source: t/distinct_group_by_hypergraph.test:13
CREATE TABLE tb1(id int , id2 int, v varchar(200));
--#
-- source: t/distinct_group_by_hypergraph.test:14
INSERT INTO tb1(id, id2) VALUES (7, 10), (8, 11), (9, 12), (10, 10), (11, 11),
  (12, 12), (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12),
  (7, 100), (8, 101), (9, 102), (10, 150), (11, 150), (12, 102), (1, 10),
  (3, 11), (7, 12), (9, 10), (5, 101), (1, 12);
--#
-- source: t/distinct_group_by_hypergraph.test:18
UPDATE tb1 SET v = concat('abcd', id2%21);
--#
-- source: t/distinct_group_by_hypergraph.test:19
ANALYZE TABLE tb1;
--#
-- source: t/distinct_group_by_hypergraph.test:34
CREATE TABLE tb2(id int , id2 int, PRIMARY KEY (id));
--#
-- source: t/distinct_group_by_hypergraph.test:35
INSERT INTO tb2 VALUES (1, 10), (2, 11), (3, 12), (4, 10), (5, 11), (6, 12), (7, 10), (8, 11), (9, 12), (10, 10), (11, 11), (12, 12);
--#
-- source: t/distinct_group_by_hypergraph.test:36
ANALYZE TABLE tb2;
--#
-- source: t/distinct_group_by_hypergraph.test:52
DISTINCT 2 - sum(id*2) s, id2 DIV (2 - sum(id*2)) DIV 2
    FROM tb1 GROUP BY id2  HAVING s < -17 ORDER BY (-sum(id-2));
--#
-- source: t/distinct_group_by_hypergraph.test:57
DISTINCT sum(id*2) OVER(),  id FROM tb1 GROUP BY id2 ORDER BY (-sum(id-2));
--#
-- source: t/distinct_group_by_hypergraph.test:62
DISTINCT any_value(v) , id2 FROM tb1 GROUP BY id, id2 ORDER BY (select -id2);
--#
-- source: t/distinct_group_by_hypergraph.test:66
DISTINCT sum(id*2) OVER(PARTITION BY id2), id FROM tb1 GROUP BY id2 ORDER BY (-(id-2));
--#
-- source: t/distinct_group_by_hypergraph.test:75
(select t.id2 FROM tb1 t2 WHERE t.id2 = t2.id2 limit 1) > 50 ORDER BY id2;
--#
-- source: t/distinct_group_by_hypergraph.test:83
t1.id2 i9 , (t2.id) i FROM tb1 t1 INNER JOIN tb1 t2 ON t1.id2 = t2.id2
  GROUP BY t1.id2, i HAVING (select avg(id) FROM tb1 t3 WHERE i9 < t3.id)
  ORDER BY i9, i;
--#
-- source: t/distinct_group_by_hypergraph.test:89
DISTINCT t1.id2, t1.id2 + 1 i,  (select abs(50-i))
    FROM tb1 t1 INNER JOIN tb1 t2 ON t1.id = t2.id GROUP BY t2.id, t1.id2
    ORDER BY (select DISTINCT abs(50-t_inner.id2) FROM tb1 t_inner
              WHERE t_inner.id2 = t1.id2);
--#
-- source: t/distinct_group_by_hypergraph.test:96
t1.id2, t1.id2 + 1 i,  (select abs(50-i))
    FROM tb1 t1 INNER JOIN tb1 t2 ON t1.id = t2.id GROUP BY t2.id, t1.id2
    HAVING EXISTS (SELECT * FROM tb1 t_h WHERE i =  t_h.id2 + 1
                   AND v IN ('abcd16', 'abcd17', 'abcd18', 'abcd10'))
    ORDER BY (SELECT DISTINCT abs(50-t_inner.id2) FROM tb1 t_inner
              WHERE t_inner.id2 = t1.id2);
--#
-- source: t/distinct_group_by_hypergraph.test:111
DISTINCT COUNT(DISTINCT id) FROM tb1 GROUP BY id2;
--#
-- source: t/distinct_group_by_hypergraph.test:113
DISTINCT COUNT(DISTINCT id) FROM tb1 GROUP BY id2 WITH ROLLUP;
--#
-- source: t/distinct_group_by_hypergraph.test:115
DISTINCT SUM(id), COUNT(DISTINCT id) FROM tb1 GROUP BY id2 ;
--#
-- source: t/distinct_group_by_hypergraph.test:117
DISTINCT SUM(id), COUNT(DISTINCT id) FROM tb1 GROUP BY id2 WITH ROLLUP;
--#
-- source: t/distinct_group_by_hypergraph.test:121
DISTINCT id  FROM tb1 GROUP BY id2, id INTERSECT SELECT id2 FROM tb1;
--#
-- source: t/distinct_group_by_hypergraph.test:136
DISTINCT avg(id), JSON_ARRAYAGG(id) FROM tb1 t1
    GROUP BY id2, id WITH ROLLUP ORDER BY 1, 2;
--#
-- source: t/distinct_group_by_hypergraph.test:150
CREATE TABLE t1(b BIT(5));
--#
-- source: t/distinct_group_by_hypergraph.test:151
INSERT INTO t1 values (3), (1), (1), (3);
--#
-- source: t/distinct_group_by_hypergraph.test:166
DROP TABLE tb1, tb2;
--#
-- source: t/distinct_innodb.test:11
CREATE TABLE t1 (
  col_int_key int(11) NOT NULL,
  col_time_key time NOT NULL,
  col_datetime_key datetime NOT NULL,
  KEY col_int_key (col_int_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB;
--#
-- source: t/distinct_innodb.test:20
INSERT INTO t1 VALUES (7,'06:17:39','2003-08-21 00:00:00');
--#
-- source: t/distinct_innodb.test:23
SELECT DISTINCT col_int_key
FROM t1
WHERE col_int_key IN  ( 18, 6, 84, 4, 0, 2, 8, 3, 7, 9, 1 )
  AND col_datetime_key BETWEEN '2001-08-04' AND '2003-06-13'
ORDER BY col_time_key
LIMIT 3;
--#
-- source: t/distinct_innodb.test:38
create table t1(a int, b int, c int) engine=InnoDB;
--#
-- source: t/distinct_innodb.test:39
create table t2(a int, b int, c int) engine=InnoDB;
--#
-- source: t/distinct_innodb.test:49
create view v1 as select t1.* from t1 left join t2 on 1;
--#
-- source: t/distinct_innodb.test:56
create view v1 as select t1.a*2 as a, t1.b*2 as b, t1.c*2 as c from t1;
--#
-- source: t/distinct_innodb.test:68
select distinct t1_outer.a from t1 t1_outer
order by t1_outer.b;
--#
-- source: t/distinct_innodb.test:71
select distinct t1_outer.a from t1 t1_outer
order by (select max(t1_outer.b+t1_inner.b) from t1 t1_inner);
--#
-- source: t/distinct_innodb.test:73
select
 (select distinct 1 from t1 t1_inner
  group by t1_inner.a order by max(t1_outer.b))
 from t1 t1_outer;
--#
-- source: t/dollar_identifier.test:12
select `$1`, `$$$`,`$$id`, '$someli$teral' from t where t.`$id` = 0;
--#
-- source: t/dollar_identifier.test:14
select "$id2", "$$$" from t where t."$id" = 0;
--#
-- source: t/dollar_identifier.test:28
drop view `$view`;
--#
-- source: t/dollar_identifier.test:33
create table tpart (
    firstname varchar(25) NOT NULL,
    lastname varchar(25) NOT NULL,
    username varchar(16) NOT NULL,
    email varchar(35),
    `$joined` date not null
)
partition by key(`$joined`) partitions 6;
--#
-- source: t/dollar_identifier.test:41
drop table tpart;
--#
-- source: t/dollar_identifier.test:47
set @table_name:='t';
--#
-- source: t/dollar_identifier.test:48
set @sql:=concat('select `$$id`, $id, `$$` from ', @table_name);
--#
-- source: t/dollar_identifier.test:50
execute dynamic_stmt;
--#
-- source: t/dollar_identifier.test:57
drop table `$s`.`$t`;
--#
-- source: t/dollar_identifier.test:58
drop schema `$s`;
--#
-- source: t/drop.test:7
drop database if exists client_test_db;
--#
-- source: t/drop.test:12
create table t1(n int);
--#
-- source: t/drop.test:13
insert into t1 values(1);
--#
-- source: t/drop.test:14
create temporary table t1( n int);
--#
-- source: t/drop.test:15
insert into t1 values(2);
--#
-- source: t/drop.test:27
create table mysqltest.mysqltest (n int);
--#
-- source: t/drop.test:28
insert into mysqltest.mysqltest values (4);
--#
-- source: t/drop.test:29
select * from mysqltest.mysqltest;
--#
-- source: t/drop.test:42
drop table table1, table2, table3, table4, table5, table6,
table7, table8, table9, table10, table11, table12, table13,
table14, table15, table16, table17, table18, table19, table20,
table21, table22, table23, table24, table25, table26, table27,
table28;
--#
-- source: t/drop.test:49
drop table table1, table2, table3, table4, table5, table6,
table7, table8, table9, table10, table11, table12, table13,
table14, table15, table16, table17, table18, table19, table20,
table21, table22, table23, table24, table25, table26, table27,
table28, table29, table30;
--#
-- source: t/drop.test:111
show open tables;
--#
-- source: t/drop.test:115
select 1;
--#
-- source: t/drop.test:147
create table t2 (i int);
--#
-- source: t/drop.test:150
lock tables t2 read;
--#
-- source: t/drop.test:170
create database mysqltestbug26703;
--#
-- source: t/drop.test:171
use mysqltestbug26703;
--#
-- source: t/drop.test:172
create table `#mysql50#abc``def` ( id int );
--#
-- source: t/drop.test:174
create table `aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:175
create table `aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:176
create table `#mysql50#aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:178
create table `#mysql50#aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa` (a int);
--#
-- source: t/drop.test:180
drop database mysqltestbug26703;
--#
-- source: t/drop.test:217
DROP TABLE t1, t1;
--#
-- source: t/drop.test:230
DROP TABLE table1;
--#
-- source: t/drop.test:232
DROP TABLE table1,table2;
--#
-- source: t/drop.test:234
DROP VIEW view1,view2,view3,view4;
--#
-- source: t/drop.test:236
DROP TABLE IF EXISTS table1;
--#
-- source: t/drop.test:237
DROP TABLE IF EXISTS table1,table2;
--#
-- source: t/drop.test:238
DROP VIEW IF EXISTS view1,view2,view3,view4;
--#
-- source: t/drop.test:243
CREATE TABLE table1(a int);
--#
-- source: t/drop.test:244
CREATE TABLE table2(b int);
--#
-- source: t/drop.test:253
INSERT INTO table1 VALUES (1);
--#
-- source: t/drop.test:262
CREATE DATABASE bug19573998;
--#
-- source: t/drop.test:263
USE bug19573998;
--#
-- source: t/drop.test:268
FLUSH TABLES t1 FOR EXPORT;
--#
-- source: t/drop.test:277
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for schema metadata lock" AND
        info = "DROP DATABASE bug19573998";
--#
-- source: t/drop.test:301
DROP DATABASE bug19573998;
--#
-- source: t/drop_debug.test:24
CREATE TABLE t1 (i INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:27
SET SESSION DEBUG='+d,fail_while_dropping_dd_object';
--#
-- source: t/drop_debug.test:30
SET SESSION DEBUG='-d,fail_while_dropping_dd_object';
--#
-- source: t/drop_debug.test:58
CREATE TABLE t_m (t_m INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:59
CREATE TABLE t_i (t_i INT) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:60
CREATE TEMPORARY TABLE tt_m (tt_m INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:61
CREATE TEMPORARY TABLE tt_i (tt_i INT) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:66
SELECT * FROM t_m, t_i, tt_m, tt_i;
--#
-- source: t/drop_debug.test:71
SELECT * FROM tt_m, tt_i;
--#
-- source: t/drop_debug.test:81
SELECT * FROM t_m;
--#
-- source: t/drop_debug.test:83
SELECT * FROM t_i;
--#
-- source: t/drop_debug.test:90
SELECT * FROM tt_m;
--#
-- source: t/drop_debug.test:92
SELECT * FROM tt_i;
--#
-- source: t/drop_debug.test:98
CREATE TABLE t_i_1 (t_i_1 INT) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:99
CREATE TABLE t_i_2 (t_i_2 INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:100
CREATE TABLE t_i_3 (t_i_3 INT, FOREIGN KEY(t_i_3) REFERENCES t_i_2(t_i_2)) ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:105
SELECT * FROM t_i_1;
--#
-- source: t/drop_debug.test:106
SELECT * FROM t_i_2;
--#
-- source: t/drop_debug.test:113
SET SESSION DEBUG='+d,rm_table_no_locks_abort_after_atomic_tables';
--#
-- source: t/drop_debug.test:116
SET SESSION DEBUG='-d,rm_table_no_locks_abort_after_atomic_tables';
--#
-- source: t/drop_debug.test:130
SELECT * FROM t_i_3;
--#
-- source: t/drop_debug.test:179
CREATE TABLE mysqltest.t_m (t_m INT) ENGINE=MyISAM;
--#
-- source: t/drop_debug.test:180
CREATE TABLE mysqltest.t_i_1 (t_i_1 INT) ENGINE= InnoDB;
--#
-- source: t/drop_debug.test:181
CREATE TABLE mysqltest.t_i_2 (t_i_2 INT PRIMARY KEY) ENGINE= InnoDB;
--#
-- source: t/drop_debug.test:183
CREATE TABLE t1 (fk INT,
                 FOREIGN KEY (fk) REFERENCES mysqltest.t_i_2(t_i_2))
                 ENGINE=InnoDB;
--#
-- source: t/drop_debug.test:189
SELECT * FROM mysqltest.t_m;
--#
-- source: t/drop_debug.test:190
SELECT * FROM mysqltest.t_i_1;
--#
-- source: t/drop_debug.test:191
SELECT * FROM mysqltest.t_i_2;
--#
-- source: t/drop_debug.test:201
SET SESSION DEBUG='+d,rm_db_fail_after_dropping_tables';
--#
-- source: t/drop_debug.test:204
SET SESSION DEBUG='-d,rm_db_fail_after_dropping_tables';
--#
-- source: t/drop_debug.test:233
SET SESSION DEBUG='+d,fail_drop_db_routines';
--#
-- source: t/drop_debug.test:236
SET SESSION DEBUG='-d,fail_drop_db_routines';
--#
-- source: t/drop_debug.test:265
CREATE TABLE mysqltest.t1 (i INT) ENGINE=MYISAM;
--#
-- source: t/drop_debug.test:267
SET DEBUG='+d,crash_copy_before_commit';
--#
-- source: t/drop_debug.test:269
ALTER TABLE mysqltest.t1 ADD COLUMN j INT;
--#
-- source: t/drop_debug.test:289
SET debug = '+d,simulate_failure_in_before_commit_hook';
--#
-- source: t/drop_debug.test:308
SET debug = '-d,simulate_failure_in_before_commit_hook';
--#
-- source: t/ds_mrr-big.test:22
CREATE TABLE ten (a INTEGER);
--#
-- source: t/ds_mrr-big.test:23
INSERT INTO ten VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/ds_mrr-big.test:25
CREATE TABLE hundred (a INTEGER);
--#
-- source: t/ds_mrr-big.test:26
INSERT INTO hundred
SELECT a1.a + 10 * a2.a FROM ten a1, ten a2;
--#
-- source: t/ds_mrr-big.test:29
CREATE TABLE thousand (a INTEGER);
--#
-- source: t/ds_mrr-big.test:30
INSERT INTO thousand
SELECT a1.a + 10 * a2.a + 100 * a3.a FROM ten a1, ten a2, ten a3;
--#
-- source: t/ds_mrr-big.test:33
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  i1 INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:40
INSERT INTO t1
  SELECT a, 1, 'MySQL' FROM thousand;
--#
-- source: t/ds_mrr-big.test:43
CREATE TABLE t2 (
  pk INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  c2 varchar(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:50
INSERT INTO t2
  SELECT a, 'MySQL', 'MySQL' FROM ten;
--#
-- source: t/ds_mrr-big.test:53
CREATE TABLE t3 (
  pk INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:59
INSERT INTO t3
  SELECT a, 'MySQL' FROM hundred;
--#
-- source: t/ds_mrr-big.test:62
CREATE TABLE t4 (
  pk int(11) NOT NULL,
  c1_key varchar(10) CHARACTER SET utf8mb3 NOT NULL,
  c2 varchar(10) NOT NULL,
  c3 varchar(10) NOT NULL,
  PRIMARY KEY (pk),
  KEY k1 (c1_key)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:73
CREATE TABLE t5 (
  pk INTEGER NOT NULL,
  c1 VARCHAR(10) NOT NULL,
  PRIMARY KEY (pk)
) charset latin1;
--#
-- source: t/ds_mrr-big.test:79
INSERT INTO t5
  SELECT a, 'MySQL' FROM ten;
--#
-- source: t/ds_mrr-big.test:82
set optimizer_switch=`mrr=on,mrr_cost_based=off`;
--#
-- source: t/ds_mrr-big.test:86
SELECT STRAIGHT_JOIN *
FROM 
  (t1 LEFT JOIN 
     (t2 LEFT JOIN
       (t3 LEFT OUTER JOIN t4 ON t3.c1 <= t4.c1_key)
      ON t2.c1 = t4.c3) 
   ON t1.c1 = t4.c2)
  RIGHT OUTER JOIN t5 ON t2.c2 <= t5.c1
WHERE t1.i1 = 1;
--#
-- source: t/ds_mrr-big.test:99
DROP TABLE ten, hundred, thousand;
--#
-- source: t/ds_mrr-big.test:100
DROP TABLE t1, t2, t3, t4, t5;
--#
-- source: t/dynamic_loader_guard.test:15
SELECT COUNT(component_urn) FROM mysql.component WHERE component_urn='file://component_test_component_init_fail';
--#
-- source: t/empty_table.test:10
create table t1 (nr int(5) not null auto_increment,b blob,str char(10), primary key (nr));
--#
-- source: t/empty_table.test:13
select * from t1 limit 0;
--#
-- source: t/enable_cleartext_plugin.test:10
CREATE DATABASE db21235226;
--#
-- source: t/enable_cleartext_plugin.test:11
USE db21235226;
--#
-- source: t/enable_cleartext_plugin.test:20
GRANT ALL PRIVILEGES ON *.* TO uplain@localhost;
--#
-- source: t/enable_cleartext_plugin.test:65
DROP DATABASE db21235226;
--#
-- source: t/enable_cleartext_plugin.test:66
DROP USER uplain@localhost;
--#
-- source: t/endspace.test:9
set names utf8mb4 collate utf8mb4_unicode_ci;
--#
-- source: t/endspace.test:18
create table t1 (text1 varchar(32) not NULL, KEY key1 (text1)) charset latin1;
--#
-- source: t/endspace.test:19
insert into t1 values ('teststring'), ('nothing'), ('teststring\t');
--#
-- source: t/endspace.test:24
select * from t1 ignore key (key1) where text1='teststring' or 
  text1 like 'teststring_%' ORDER BY text1;
--#
-- source: t/endspace.test:27
select * from t1 where text1='teststring' or text1 like 'teststring_%';
--#
-- source: t/endspace.test:29
select * from t1 where text1='teststring' or text1 > 'teststring\t';
--#
-- source: t/endspace.test:30
select * from t1 order by text1;
--#
-- source: t/endspace.test:31
explain select * from t1 order by text1;
--#
-- source: t/endspace.test:33
alter table t1 modify text1 char(32) binary not null;
--#
-- source: t/endspace.test:37
select concat('|', text1, '|') as c from t1 where text1='teststring' or text1 like 'teststring_%' order by c;
--#
-- source: t/endspace.test:39
select concat('|', text1, '|') from t1 where text1='teststring' or text1 > 'teststring\t';
--#
-- source: t/endspace.test:40
select text1, length(text1) from t1 order by text1;
--#
-- source: t/endspace.test:43
alter table t1 modify text1 blob not null, drop key key1, add key key1 (text1(20));
--#
-- source: t/endspace.test:44
insert into t1 values ('teststring ');
--#
-- source: t/endspace.test:45
select concat('|', text1, '|') from t1 order by text1;
--#
-- source: t/endspace.test:49
select concat('|', text1, '|') from t1 where text1='teststring';
--#
-- source: t/endspace.test:51
select concat('|', text1, '|') from t1 where text1='teststring ';
--#
-- source: t/endspace.test:53
alter table t1 modify text1 text not null, pack_keys=1;
--#
-- source: t/endspace.test:61
explain select concat('|', text1, '|') from t1 where text1='teststring ';
--#
-- source: t/endspace.test:63
select concat('|', text1, '|') from t1 where text1 like 'teststring_%';
--#
-- source: t/endspace.test:70
create table t1 (text1 varchar(32) not NULL, KEY key1 (text1)) charset latin1 pack_keys=0;
--#
-- source: t/endspace.test:74
select concat('|', text1, '|') from t1 where text1='teststring' or text1 >= 'teststring\t';
--#
-- source: t/endspace.test:79
create table t1 (text1 varchar(32) not NULL, KEY key1 using BTREE (text1))
charset latin1 engine=heap;
--#
-- source: t/endspace.test:87
select * from t1 where text1='teststring' or text1 >= 'teststring\t';
--#
-- source: t/endspace.test:99
create table t1 (text1 varchar(32) not NULL, KEY key1 (text1))
charset latin1 engine=innodb;
--#
-- source: t/endspace.test:122
select * from t1 where text1 like 'teststring_%';
--#
-- source: t/endspace.test:126
select text1, length(text1) from t1 where text1='teststring' or text1 like 'teststring_%';
--#
-- source: t/endspace.test:128
select text1, length(text1) from t1 where text1='teststring' or text1 >= 'teststring\t';
--#
-- source: t/engine_attribute_debug.test:4
SET SESSION debug= "+d,simulate_engine_attribute_support";
--#
-- source: t/eq_range_idx_stat.test:13
SET eq_range_index_dive_limit=default;
--#
-- source: t/eq_range_idx_stat.test:14
SELECT @@eq_range_index_dive_limit;
--#
-- source: t/eq_range_idx_stat.test:16
CREATE TABLE t1
(
   
  st_a int,
  swt1a int,
  swt2a int,

  st_b int,
  swt1b int,
  swt2b int,

  key sta_swt12a(st_a,swt1a,swt2a),
  key sta_swt1a(st_a,swt1a),
  key sta_swt2a(st_a,swt2a),
  key sta_swt21a(st_a,swt2a,swt1a),

  key st_a(st_a),
  key stb_swt1a_2b(st_b,swt1b,swt2a),
  key stb_swt1b(st_b,swt1b),
  key st_b(st_b)
) ;
--#
-- source: t/eq_range_idx_stat.test:79
explain 
  select * from t1 
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 and swt2b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:83
select * from t1 
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 and swt2b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:87
explain 
  select * from t1
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:91
select * from t1
  where st_a=1 and swt1a=1 and swt2a=1 and st_b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:95
explain 
  select * from t1
  where st_a=1 and swt1a=1 and st_b=1 and swt1b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:99
select st_a, swt1a, st_b, swt1b from t1
  where st_a=1 and swt1a=1 and st_b=1 and swt1b=1 and swt1b=1 limit 5;
--#
-- source: t/eq_range_idx_stat.test:103
SET eq_range_index_dive_limit=1;
--#
-- source: t/eq_range_idx_stat.test:104
SET SESSION DEBUG="+d,crash_records_in_range";
--#
-- source: t/error_logging_verbosity.test:8
CALL mtr.add_suppression("option 'log_error_verbosity'");
--#
-- source: t/error_logging_verbosity.test:9
CALL mtr.add_suppression("--verbose is for use with");
--#
-- source: t/error_logging_verbosity.test:11
SET @old_log_error_verbosity= @@global.log_error_verbosity;
--#
-- source: t/error_logging_verbosity.test:12
SET @old_log_timestamps     = @@global.log_timestamps;
--#
-- source: t/error_logging_verbosity.test:34
SELECT @@global.log_error_verbosity;
--#
-- source: t/error_logging_verbosity.test:61
SET SESSION log_error_verbosity=DEFAULT;
--#
-- source: t/error_logging_verbosity.test:68
CREATE USER mysqltest_1;
--#
-- source: t/error_logging_verbosity.test:82
DROP USER mysqltest_1;
--#
-- source: t/error_logging_verbosity.test:95
CREATE USER mysqltest_yeslog;
--#
-- source: t/error_logging_verbosity.test:96
CREATE USER mysqltest_nolog;
--#
-- source: t/error_logging_verbosity.test:118
DROP USER mysqltest_yeslog;
--#
-- source: t/error_logging_verbosity.test:119
DROP USER mysqltest_nolog;
--#
-- source: t/error_logging_verbosity.test:169
SELECT      @@global.log_timestamps;
--#
-- source: t/error_simulation.test:9
CREATE TABLE t1 (
  a varchar(32) character set utf8mb3 COLLATE utf8mb3_bin NOT NULL,
  b varchar(32) character set utf8mb3 COLLATE utf8mb3_bin NOT NULL )
DEFAULT CHARSET=utf8mb3;
--#
-- source: t/error_simulation.test:14
INSERT INTO t1 VALUES
  ('AAAAAAAAAA','AAAAAAAAAA'), ('AAAAAAAAAB','AAAAAAAAAB '),
  ('AAAAAAAAAB','AAAAAAAAAB'), ('AAAAAAAAAC','AAAAAAAAAC'),
  ('AAAAAAAAAD','AAAAAAAAAD'), ('AAAAAAAAAE','AAAAAAAAAE'),
  ('AAAAAAAAAF','AAAAAAAAAF'), ('AAAAAAAAAG','AAAAAAAAAG'),
  ('AAAAAAAAAH','AAAAAAAAAH'), ('AAAAAAAAAI','AAAAAAAAAI'),
  ('AAAAAAAAAJ','AAAAAAAAAJ'), ('AAAAAAAAAK','AAAAAAAAAK');
--#
-- source: t/error_simulation.test:23
set tmp_table_size=1024;
--#
-- source: t/error_simulation.test:27
set session debug="d,raise_error";
--#
-- source: t/error_simulation.test:32
SELECT MAX(a) FROM t1 GROUP BY a,b;
--#
-- source: t/error_simulation.test:39
WITH qn (z) AS
(
  SELECT 1 FROM t1, t1 t2, t1 t3, t1 t4 LIMIT 100000000
)
SELECT * FROM qn qn0 WHERE z = (SELECT z FROM qn qn1 LIMIT 1);
--#
-- source: t/error_simulation.test:45
set tmp_table_size=default;
--#
-- source: t/error_simulation.test:46
set session internal_tmp_mem_storage_engine=default;
--#
-- source: t/error_simulation.test:53
CREATE TABLE t1 (a INT(100) NOT NULL);
--#
-- source: t/error_simulation.test:54
INSERT INTO t1 VALUES (1), (0), (2);
--#
-- source: t/error_simulation.test:55
SET SESSION debug='+d,alter_table_only_index_change';
--#
-- source: t/error_simulation.test:56
ALTER TABLE t1 ADD INDEX a(a);
--#
-- source: t/error_simulation.test:67
CREATE TABLE t1(a BLOB);
--#
-- source: t/error_simulation.test:69
call mtr.add_suppression(".*Out of memory *");
--#
-- source: t/error_simulation.test:70
SET SESSION debug="+d,bug42064_simulate_oom";
--#
-- source: t/error_simulation.test:73
INSERT INTO t1 VALUES("");
--#
-- source: t/error_simulation.test:84
INSERT INTO t1 VALUES (0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/error_simulation.test:86
CREATE TABLE t2 (a INT, b INT, filler CHAR(100), KEY(a), KEY(b));
--#
-- source: t/error_simulation.test:87
INSERT INTO t2 SELECT 1000, 1000, 'filler' FROM t1 A, t1 B, t1 C;
--#
-- source: t/error_simulation.test:88
INSERT INTO t2 VALUES (1, 1, 'data');
--#
-- source: t/error_simulation.test:97
SET SESSION debug = '+d,only_one_Unique_may_be_created';
--#
-- source: t/error_simulation.test:100
EXPLAIN
SELECT * FROM t1 LEFT JOIN t2 ON ( t2.a < 10 OR t2.b < 10 );
--#
-- source: t/error_simulation.test:102
SELECT * FROM t1 LEFT JOIN t2 ON ( t2.a < 10 OR t2.b < 10 );
--#
-- source: t/error_simulation.test:104
SET SESSION debug = DEFAULT;
--#
-- source: t/error_simulation.test:119
create table t1(a int) ;
--#
-- source: t/error_simulation.test:120
insert into t1 values(1),(2),(3);
--#
-- source: t/error_simulation.test:123
set debug='d,bug19656296';
--#
-- source: t/error_simulation.test:127
SET debug= DEFAULT;
--#
-- source: t/errors.test:13
update t1 set a=1;
--#
-- source: t/errors.test:16
select count(test.t1.b) from t1;
--#
-- source: t/errors.test:18
select count(not_existing_database.t1) from t1;
--#
-- source: t/errors.test:20
select count(not_existing_database.t1.a) from t1;
--#
-- source: t/errors.test:22
select count(not_existing_database.t1.a) from not_existing_database.t1;
--#
-- source: t/errors.test:24
select 1 from t1 order by 2;
--#
-- source: t/errors.test:26
select 1 from t1 group by 2;
--#
-- source: t/errors.test:28
select 1 from t1 order by t1.b;
--#
-- source: t/errors.test:30
select count(*),b from t1;
--#
-- source: t/errors.test:39
create table t1 (a int(256));
--#
-- source: t/errors.test:40
set sql_mode='traditional';
--#
-- source: t/errors.test:42
create table t1 (a varchar(66000));
--#
-- source: t/errors.test:50
SELECT a FROM t1 WHERE a IN(1, (SELECT IF(1=0,1,2/0)));
--#
-- source: t/errors.test:53
INSERT INTO t1 VALUES(2),(3);
--#
-- source: t/errors.test:60
CREATE TABLE t1( a INT );
--#
-- source: t/errors.test:62
SELECT b FROM t1;
--#
-- source: t/errors.test:65
CREATE TABLE t2 SELECT b FROM t1;
--#
-- source: t/errors.test:68
INSERT INTO t1 SELECT b FROM t1;
--#
-- source: t/errors.test:79
drop function if exists f2;
--#
-- source: t/etag.test:29
INSERT INTO t1 (name, age, height, weight, gender, birthday, email, phone, address, bio, image, secret, password, verified, login_time, graduation_year, info, rand)
VALUES
('Alice', 18446744073709551615, 999.99, 1.7976931348623157E+308, 'female', '1998-01-01', 'alice@example.com', '1234567890', '123 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '{"x": 17, "x": "red", "x": [3, 5, 7]}', 99999999999999999999999999999.9999999999999999999999999999),
('Bob', 2, 180.3, 75.4, 'male', '1993-02-02', 'bob@example.com', '0987654321', '456 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '{"oracle": "oracle is a database company"}', 1000.3000),
('Charlie', 3, 175.6, 70.3, 'male', '1988-03-03', 'charlie@example.com', '1357924680', '789 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '{"key": "value", "key2": "value2"}', 1000.3000),
('Diana', 4 ,170.4 ,65.1 ,'female' ,'1983-04-04' ,'diana@example.com' ,'2468013579' ,'101 Fourth Lane' ,NULL ,NULL, 0x6469616E70 , b'00001000' ,FALSE ,'12:00:00' ,2017, '{"key2": "value2", "key": "value"}', 1000.3000),
('Evan', 5 ,185.7 ,80.5 ,'male' ,'1978-05-05' ,'evan@example.com' ,'9753186420' ,'202 Fifth Street' , NULL ,NULL, 0x6576616E70 , b'00010000' ,TRUE ,'13:00:00' ,2016, '{"id": 14, "name": "Aztalan"}', 1000.3000),

('Alice', 25, 165.5, 55.2, 'female', '1998-01-01', 'alice1@example.com', '1234567890', '123 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '{"a": 1, "b": 2, "c": [3, 4, 5]}', 1000.3000),
('Bob', 30, 180.3, 75.4, 'male', '1993-02-02', 'bob2@example.com', '0987654321', '456 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '{"a": {"b": 1}, "c": {"b": 2}}', 1000.3000),
('Charlie', 35, 175.6, 70.3, 'male', '1988-03-03', 'charlie2@example.com', '1357924680', '789 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '[1, 2, 3, 4, 5]', 1000.3000),
('Diana', 40 ,170.4 ,65.1 ,'female' ,'1983-04-04' ,'diana2@example.com' ,'2468013579' ,'101 Fourth Lane' ,NULL ,NULL, 0x6469616E70 , b'00001000' ,FALSE ,'12:00:00' ,2017, '[1, 2, 3, 4, 5]', 1000.3000),
('Evan', 45 ,185.7 ,80.5 ,'male' ,'1978-05-05' ,'evan2@example.com' ,'9753186420' ,'202 Fifth Street' , NULL ,NULL, 0x6576616E70 , b'00010000' ,TRUE ,'13:00:00' ,2016, '["a", {"b": [true, false]}, [10, 20]]', 1000.3000),
('Alice1', 18446744073709551614, 165.5, 155.2, 'female', '1998-01-02', 'ald2ice@example.com', '1234567891', '122 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '18446744073709551614', 1000.3000),
('Bob1', 18446744073709551614, 180.3, 175.4, 'male', '1993-02-01', 'bo2db@example.com', '0987654322', '451 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '18446744073709551615', 1000.3000),
('Charlie1', 18446744073709551614, 175.6, 70.3, 'male', '1988-03-02', 'chad2rlie@example.com', '1357924683', '781 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '18446744073709551613', 1000.3000),
('Diana1', 18446744073709551614, 110.4 ,65.1 ,'female' ,'1983-04-01' ,'ddid2ana@example.com' ,'2468013574' ,'111 Fourth Lane' ,NULL ,NULL, 0x6469616E70 , b'00001000' ,FALSE ,'12:00:00' ,2017, 'null', 1000.3000),
('Evan1', 145 ,115.7 ,80.5 ,'male' ,'1978-05-23' ,'evda2n@example.com' ,'9753186422' ,'212 Fifth Street' , NULL ,NULL, 0x6576616E70 , b'00010000' ,TRUE ,'13:00:00' ,2016, '{"x": 17, "x": "red", "x": [3, 5, 7]}', 1000.3000),
('Alice2', 225, 165.5, 155.2, 'female', '1998-01-02', 'al2dice@example.com', '1234567891', '122 Main Street', NULL, NULL, 0x616C69636570, b'00000001', TRUE, '09:00:00', 2020, '[3,10,5,17,[22,44,66]]', 1000.3000),
('Bob2', 230, 180.3, 175.4, 'male', '1993-02-01', 'bod2b@example.com', '0987654322', '451 Second Avenue', NULL, NULL,  0x626F6270, b'00000010', FALSE, '10:00:00', 2019, '{"MySQL":"DB"}', 1000.3000),
('Charlie2', 235, 175.6, 70.3, 'male', '1988-03-02', 'chad2drlie@example.com', '1357924683', '781 Third Boulevard',  NULL, NULL, 0x636861726C70 , b'00000100', TRUE,'11:00:00', 2018, '{"x": 17, "x": "red", "x": [3, 5, 7]}', 1000.3000);
--#
-- source: t/etag.test:51
SELECT ETAG(id), ETAG(name), ETAG(age), ETAG(height), ETAG(rand), ETAG(weight), ETAG(gender), ETAG(birthday), ETAG(email) from t1;
--#
-- source: t/etag.test:52
SELECT ETAG(phone), ETAG(address), ETAG(bio), ETAG(image), ETAG(created_at), ETAG(updated_at), HEX(ETAG(password)) from t1;
--#
-- source: t/etag.test:53
SELECT ETAG(verified), ETAG(login_time), ETAG(graduation_year), ETAG(info), ETAG(jsontext) from t1;
--#
-- source: t/etag.test:55
SELECT ETAG() from t1;
--#
-- source: t/etag.test:56
SELECT ETAG(1) from t1;
--#
-- source: t/etag.test:57
SELECT ETAG("constant") from t1;
--#
-- source: t/etag.test:58
SELECT id, name, age, height from t1 where ETAG(id,age) >'13647057490375175604';
--#
-- source: t/etag.test:59
SELECT ETAG(concat(id, name)) from t1;
--#
-- source: t/etag.test:60
SELECT ETAG(id, name) from t1;
--#
-- source: t/etag.test:61
SELECT ETAG(info, jsontext) from t1;
--#
-- source: t/etag.test:62
SELECT ETAG(id, name, info, jsontext) from t1;
--#
-- source: t/etag.test:63
SELECT ETAG(id, name, info) from t1;
--#
-- source: t/etag.test:70
CREATE TABLE Z (f1 INTEGER DEFAULT NULL, f2 integer DEFAULT NULL, f3 varchar(100) DEFAULT NULL);
--#
-- source: t/etag.test:71
INSERT INTO Z(f1) VALUES (1);
--#
-- source: t/etag.test:72
INSERT INTO Z(f2) VALUES (100);
--#
-- source: t/etag.test:73
INSERT INTO Z(f3) VALUES ('database');
--#
-- source: t/etag.test:74
SELECT * from Z;
--#
-- source: t/etag.test:75
SELECT ETAG(f2), ETAG(f2,f3), ETAG(f3,f2), ETAG(f2,f2) from Z;
--#
-- source: t/etag.test:76
DROP TABLE Z;
--#
-- source: t/etag.test:78
CREATE TABLE example_table (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    data JSON
);
--#
-- source: t/etag.test:84
INSERT INTO example_table (data) VALUES ('{"name": "John", "email":
"john.doe@example.com", "age": 30}');
--#
-- source: t/etag.test:85
INSERT INTO example_table (data) VALUES
('{"_metadata": "example", "name": "Jane", "email": "jane.doe@example.com",
"age": 25}');
--#
-- source: t/etag.test:87
INSERT INTO example_table (data) VALUES ('{"name": "Jane",
"email": "jane.doe@example.com", "age": 25}');
--#
-- source: t/etag.test:89
SELECT data, ETAG(data) FROM example_table;
--#
-- source: t/etag.test:90
DROP TABLE example_table;
--#
-- source: t/etag.test:92
CREATE TABLE t1 (
    
    tinyint_col TINYINT,
    smallint_col SMALLINT,
    mediumint_col MEDIUMINT,
    int_col INT,
    bigint_col BIGINT,
    decimal_col DECIMAL(10, 2),
    float_col FLOAT,
    double_col DOUBLE,
    bit_col BIT(1),

    
    char_col CHAR(10),
    varchar_col VARCHAR(255),
    binary_col BINARY(16),
    tinyblob_col TINYBLOB,
    blob_col BLOB,
    mediumblob_col MEDIUMBLOB,
    longblob_col LONGBLOB,
    tinytext_col TINYTEXT,
    text_col TEXT,
    mediumtext_col MEDIUMTEXT,
    longtext_col LONGTEXT,
    enum_col ENUM('value1', 'value2', 'value3'),
    set_col SET('value1', 'value2', 'value3'),

    
    date_col DATE,
    datetime_col DATETIME,
    timestamp_col TIMESTAMP,
    time_col TIME,
    year_col YEAR,

    
    json_col JSON,

    
    geometry_col GEOMETRY,
    point_col POINT,
    linestring_col LINESTRING,
    polygon_col POLYGON,
    multipoint_col MULTIPOINT,
    multilinestring_col MULTILINESTRING,
    multipolygon_col MULTIPOLYGON,
    geometrycollection_col GEOMETRYCOLLECTION
);
--#
-- source: t/etag.test:140
INSERT INTO t1 (
    tinyint_col, smallint_col, mediumint_col, int_col, bigint_col,
    decimal_col, float_col, double_col, bit_col, char_col, varchar_col,
    binary_col, tinyblob_col, blob_col, mediumblob_col,
    longblob_col, tinytext_col, text_col, mediumtext_col, longtext_col,
    enum_col, set_col, date_col, datetime_col, timestamp_col, time_col, year_col,
    json_col, geometry_col, point_col, linestring_col, polygon_col,
    multipoint_col, multilinestring_col, multipolygon_col, geometrycollection_col
) VALUES (
    1, 123, 12345, 123456, 1234567890123,
    1234.56, 12.34, 12345.6789, b'1', 'A', 'Hello, world!',
    BINARY('binary_data'), 'tiny_blob', 'blob_data', 'medium_blob_data',
    'long_blob_data', 'tiny_text', 'text_data', 'medium_text_data', 'long_text_data',
    'value1', 'value1,value2', '2024-01-01', '2024-01-01 12:34:56', CURRENT_TIMESTAMP, '12:34:56', 2024,
    '{"key": "value"}',
    ST_GeomFromText('POINT(1 1)'),
    ST_GeomFromText('POINT(1 1)'),
    ST_GeomFromText('LINESTRING(0 0, 1 1, 2 2)'),
    ST_GeomFromText('POLYGON((0 0, 1 1, 1 0, 0 0))'),
    ST_GeomFromText('MULTIPOINT((0 0), (1 1))'),
    ST_GeomFromText('MULTILINESTRING((0 0, 1 1), (2 2, 3 3))'),
    ST_GeomFromText('MULTIPOLYGON(((0 0, 1 1, 1 0, 0 0)), ((2 2, 3 3, 3 2, 2 2)))'),
    ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(0 0, 1 1))')
);
--#
-- source: t/etag.test:165
INSERT INTO t1 (
    tinyint_col, smallint_col, mediumint_col, int_col, bigint_col,
    decimal_col, float_col, double_col, bit_col, char_col, varchar_col,
    binary_col, tinyblob_col, blob_col, mediumblob_col,
    longblob_col, tinytext_col, text_col, mediumtext_col, longtext_col,
    enum_col, set_col, date_col, datetime_col, timestamp_col, time_col, year_col,
    json_col, geometry_col, point_col, linestring_col, polygon_col,
    multipoint_col, multilinestring_col, multipolygon_col, geometrycollection_col
) VALUES (
    2, 123, 12345, 123456, 1234567890123,
    1234.56, 1234.567777777777777777, 1234.567777777777777777, b'1', 'A', 'Hello, world!',
    BINARY('binary_data'), 'tiny_blob', 'blob_data', 'medium_blob_data',
    'long_blob_data', 'tiny_text', 'text_data', 'medium_text_data', 'long_text_data',
    'value1', 'value1,value2', '2024-01-01', '2024-01-01 12:34:56', CURRENT_TIMESTAMP, '12:34:56', 2024,
    '{"key": "value"}', ST_GeomFromText('POINT(1 1)'), ST_GeomFromText('POINT(1 1)'), ST_GeomFromText('LINESTRING(0 0, 1 1, 2 2)'),
    ST_GeomFromText('POLYGON((0 0, 1 1, 1 0, 0 0))'), ST_GeomFromText('MULTIPOINT((0 0), (1 1))'),
    ST_GeomFromText('MULTILINESTRING((0 0, 1 1), (2 2, 3 3))'),
    ST_GeomFromText('MULTIPOLYGON(((0 0, 1 1, 1 0, 0 0)), ((2 2, 3 3, 3 2, 2 2)))'),
    ST_GeomFromText('GEOMETRYCOLLECTION(POINT(1 1), LINESTRING(0 0, 1 1))')
);
--#
-- source: t/etag.test:186
SELECT 
    ETAG(tinyint_col),
    ETAG(smallint_col),
    ETAG(mediumint_col),
    ETAG(int_col),
    ETAG(bigint_col),
    ETAG(decimal_col),
    ETAG(float_col),
    ETAG(double_col),
    ETAG(bit_col),
    ETAG(char_col),
    ETAG(varchar_col),
    ETAG(binary_col),
    ETAG(tinyblob_col),
    ETAG(blob_col),
    ETAG(mediumblob_col),
    ETAG(longblob_col),
    ETAG(tinytext_col),
    ETAG(text_col),
    ETAG(mediumtext_col),
    ETAG(longtext_col),
    ETAG(enum_col),
    ETAG(set_col),
    ETAG(date_col),
    ETAG(datetime_col),
    ETAG(time_col),
    ETAG(year_col),
    ETAG(json_col)
FROM t1;
--#
-- source: t/etag.test:216
SELECT float_col, ETAG(float_col), double_col, ETAG(double_col) FROM t1;
--#
-- source: t/etag.test:217
SELECT ETAG(CONCAT(float_col, double_col, multipolygon_col)) FROM t1;
--#
-- source: t/etag.test:218
SELECT ETAG(CONCAT(float_col, double_col,longtext_col)) FROM t1;
--#
-- source: t/etag.test:219
SELECT ETAG(float_col) FROM t1 GROUP BY ETAG(float_col) order by 1 limit 5;
--#
-- source: t/etag.test:220
SELECT ETAG(character_length(tinytext_col)) FROM t1 GROUP BY ETAG(character_length(tinytext_col)) order by 1 limit 5;
--#
-- source: t/etag.test:221
SELECT ETAG(float_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > 1 order by 1 limit 5;
--#
-- source: t/etag.test:222
SELECT ETAG(float_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > ETAG(longtext_col);
--#
-- source: t/etag.test:223
SELECT ETAG(float_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > json_col;
--#
-- source: t/etag.test:224
SELECT ETAG(tinytext_col) FROM t1 WHERE ETAG(character_length(tinytext_col)) > date_col order by 1 limit 5;
--#
-- source: t/etag.test:226
SELECT ETAG(multipolygon_col) FROM t1;
--#
-- source: t/etag.test:228
CREATE TABLE CTAS_t1 as SELECT ETAG(tinyint_col),
    ETAG(smallint_col),
    ETAG(mediumint_col),
    ETAG(int_col),
    ETAG(bigint_col),
    ETAG(decimal_col),
    ETAG(float_col),
    ETAG(double_col),
    ETAG(bit_col),
    ETAG(char_col),
    ETAG(varchar_col),
    ETAG(binary_col),
    ETAG(tinyblob_col),
    ETAG(blob_col),
    ETAG(mediumblob_col),
    ETAG(longblob_col),
    ETAG(tinytext_col),
    ETAG(text_col),
    ETAG(mediumtext_col),
    ETAG(longtext_col),
    ETAG(enum_col),
    ETAG(set_col),
    ETAG(date_col),
    ETAG(datetime_col),
    ETAG(time_col),
    ETAG(year_col),
    ETAG(json_col) from t1;
--#
-- source: t/etag.test:256
SELECT * from CTAS_t1;
--#
-- source: t/etag.test:257
DROP TABLE CTAS_t1;
--#
-- source: t/etag.test:261
CREATE TABLE tn1 (a datetime, b varchar(33) DEFAULT (ETAG(a)));
--#
-- source: t/etag.test:262
INSERT INTO tn1(a) VALUES ('2014-10-10 01:01:01');
--#
-- source: t/etag.test:263
SELECT ETAG(b) FROM tn1;
--#
-- source: t/etag.test:264
DROP TABLE tn1;
--#
-- source: t/etag.test:266
CREATE TABLE spatial_data (id INT AUTO_INCREMENT PRIMARY KEY, location GEOMETRY NOT NULL);
--#
-- source: t/etag.test:267
INSERT INTO spatial_data (location)  VALUES (ST_GeomFromText('LINESTRING(10 10, 30 40, 20 20)'));
--#
-- source: t/etag.test:268
INSERT INTO spatial_data (location)  VALUES (ST_GeomFromText('LINESTRING(10 10, 20 20, 30 40)'));
--#
-- source: t/etag.test:272
SELECT ETAG(location) FROM spatial_data;
--#
-- source: t/etag.test:275
SELECT ETAG(CAST(location as JSON)) FROM spatial_data;
--#
-- source: t/etag.test:277
DROP TABLE spatial_data;
--#
-- source: t/etag.test:279
CREATE TABLE departments (
  department_code VARCHAR(30),
  department_name VARCHAR(50),
  region          VARCHAR(50)
);
--#
-- source: t/etag.test:285
CREATE TABLE employees (
  emp_id      INT PRIMARY KEY,
  first_name  VARCHAR(50),
  last_name   VARCHAR(50),
  salary      DECIMAL(10,2),
  department  VARCHAR(30),
  hire_date   DATE
);
--#
-- source: t/etag.test:294
INSERT INTO departments (department_code, department_name, region) VALUES
('SALES', 'Sales Department', 'North America'),
('ENG', 'Engineering', 'North America'),
('HR', 'Human Resources', 'Europe'),
('MKT', 'Marketing', 'Asia'),
('FIN', 'Finance', 'Europe');
--#
-- source: t/etag.test:301
INSERT INTO employees (emp_id, first_name, last_name, salary, department, hire_date) VALUES
(1001, 'Alice', 'Johnson', 95000, 'SALES', '2021-03-15'),
(1002, 'Bob', 'Smith', 120000, 'ENG', '2022-07-10'),
(1003, 'Carol', 'Taylor', 75000, 'HR', '2019-11-25'),
(1004, 'David', 'Brown', 68000, 'MKT', '2023-01-20'),
(1005, 'Eva', 'Green', 105000, 'ENG', '2020-09-01'),
(1006, 'Frank', 'White', 45000, 'SALES', '2024-02-14'),
(1007, 'Grace', 'Lee', 56000, 'HR', '2023-10-05'),
(1008, 'Henry', 'Kim', 66000, 'MKT', '2022-04-30'),
(1009, 'Isla', 'Nguyen', 89000, 'FIN', '2021-12-17'),
(1010, 'Jack', 'Patel', 51000, 'ENG', '2023-08-25'),
(1011, 'Tom', 'Exact', 50000.000, 'FIN', '2022-01-01'),
(1012, 'grace', 'lee', 56000, 'HR', '2023-10-05'),
(1013, 'GRACE', 'LEE', 56000, 'HR', '2023-10-05'),
(1014, ' Alice ', 'Johnson', 95000, 'SALES', '2021-03-15'),
(1015, 'Alice', '  Johnson  ', 95000, 'SALES', '2021-03-15'),
(1016, 'Zane', 'DateEdge', 70000, 'ENG', '2023-08-25 14:32:55'),
(1017, 'Floaty', 'Numbers', 51000.0001, 'ENG', '2023-08-25');
--#
-- source: t/etag.test:320
SELECT
  emp_id, first_name, last_name, salary,
  ETAG(CONCAT(first_name, last_name, salary)) AS etag,
  ETAG(LOWER(first_name)) AS etag_lower,
  ETAG(UPPER(first_name)) AS etag_upper,
  ETAG(CONCAT(first_name, ' ', last_name)) AS e1
FROM employees
WHERE department = 'SALES';
--#
-- source: t/etag.test:329
SELECT
  emp_id, COALESCE(first_name, 'Unknown') AS fname,
  CASE
    WHEN salary >= 100000 THEN 'High'
    WHEN salary BETWEEN 50000 AND 99999 THEN 'Medium'
    ELSE 'Low'
  END AS salary_grade,
  ETAG(COALESCE(first_name, 'Unknown'), salary) AS etag
FROM employees
WHERE department IN (
  SELECT DISTINCT department
  FROM employees
  WHERE hire_date >= STR_TO_DATE('2022-01-01', '%Y-%m-%d')
);
--#
-- source: t/etag.test:344
SELECT
  department, COUNT(*) AS total_employees, AVG(salary) AS avg_salary,
  ETAG(department, FORMAT(AVG(salary), 2)) AS dept_etag
FROM employees
GROUP BY department
HAVING AVG(salary) > 50000 ORDER BY department;
--#
-- source: t/etag.test:351
SELECT
  emp_id,
  CONCAT(UCASE(LEFT(first_name, 1)), LCASE(SUBSTRING(first_name, 2)), ' ',
         UCASE(LEFT(last_name, 1)), LCASE(SUBSTRING(last_name, 2))) AS full_name,
  salary,
  DATE_FORMAT(hire_date, '%Y-%m') AS hire_month,
  ETAG(
    UPPER(department),
    ROUND(salary, -3),
    DATE_FORMAT(hire_date, '%Y-%m')
  ) AS custom_etag
FROM employees
WHERE salary > (
  SELECT AVG(salary)
  FROM employees
  WHERE department = 'Engineering'
);
--#
-- source: t/etag.test:369
SELECT
  e.emp_id, e.first_name, e.last_name, d.department_name,
  ETAG(e.first_name, e.last_name, d.department_name) AS row_etag
FROM employees e
JOIN departments d ON e.department = d.department_code
WHERE d.region = 'North America';
--#
-- source: t/etag.test:376
SELECT
  emp_id, salary,
  ETAG(FORMAT(salary, 2)) AS etag1,
  ETAG(ROUND(salary, 2)) AS etag2,
  ETAG(DATE_FORMAT(hire_date, '%Y-%m-%d')) AS etag3,
  ETAG(salary * 1.0) AS etag_float,
  ETAG(salary) AS etag_int
FROM employees;
--#
-- source: t/etag.test:385
DROP TABLE employees, departments;
--#
-- source: t/etag.test:388
SELECT ETAG(json_array()), ETAG(json_array('')), ETAG(json_array('', '', '', ''));
--#
-- source: t/etag.test:389
SELECT ETAG(json_array('a', 'b')), ETAG(json_array('a', '', 'b', ''));
--#
-- source: t/etag.test:390
SELeCT ETAG(cast('null' as json)), ETAG(null);
--#
-- source: t/etag.test:393
SELECT ETAG(null), ETAG('\0');
--#
-- source: t/etag.test:396
CREATE TABLE t1(x JSON);
--#
-- source: t/etag.test:397
INSERT INTO t1 VALUES (NULL);
--#
-- source: t/etag.test:398
SELECT ETAG(NULL), ETAG(x) FROM t1;
--#
-- source: t/etag.test:402
CREATE TABLE t1(x varchar(100));
--#
-- source: t/etag.test:403
INSERT INTO t1 VALUES ("x");
--#
-- source: t/etag.test:404
SELECT ETAG("x"), ETAG(x) FROM t1;
--#
-- source: t/events_1.test:7
drop database if exists events_test;
--#
-- source: t/events_1.test:8
drop database if exists db_x;
--#
-- source: t/events_1.test:9
drop database if exists mysqltest_db2;
--#
-- source: t/events_1.test:10
drop database if exists mysqltest_no_such_database;
--#
-- source: t/events_1.test:12
create database events_test;
--#
-- source: t/events_1.test:13
use events_test;
--#
-- source: t/events_1.test:18
CREATE USER pauline@localhost;
--#
-- source: t/events_1.test:19
CREATE DATABASE db_x;
--#
-- source: t/events_1.test:20
GRANT EVENT ON db_x.* TO pauline@localhost;
--#
-- source: t/events_1.test:21
USE db_x;
--#
-- source: t/events_1.test:22
CREATE TABLE x_table(a int);
--#
-- source: t/events_1.test:24
CREATE EVENT e_x1 ON SCHEDULE EVERY 1 SECOND DO DROP DATABASE db_x;
--#
-- source: t/events_1.test:25
CREATE EVENT e_x2 ON SCHEDULE EVERY 1 SECOND DO DROP TABLE x_table;
--#
-- source: t/events_1.test:27
SHOW DATABASES LIKE 'db_x';
--#
-- source: t/events_1.test:34
SHOW TABLES FROM db_x;
--#
-- source: t/events_1.test:36
DROP EVENT e_x1;
--#
-- source: t/events_1.test:37
DROP EVENT e_x2;
--#
-- source: t/events_1.test:40
DROP DATABASE db_x;
--#
-- source: t/events_1.test:41
DROP USER pauline@localhost;
--#
-- source: t/events_1.test:42
USE events_test;
--#
-- source: t/events_1.test:49
drop event if exists event1;
--#
-- source: t/events_1.test:50
create event event1 on schedule every 15 minute starts now() ends date_add(now(), interval 5 hour) DO begin end;
--#
-- source: t/events_1.test:51
alter event event1 rename to event2 enable;
--#
-- source: t/events_1.test:52
alter event event2 disable;
--#
-- source: t/events_1.test:53
alter event event2 enable;
--#
-- source: t/events_1.test:54
alter event event2 on completion not preserve;
--#
-- source: t/events_2.test:15
create event e_26 on schedule at '2037-01-01 00:00:00' disable do set @a = 5;
--#
-- source: t/events_2.test:16
select  event_definition, definer, convert_tz(execute_at, 'UTC', 'SYSTEM'), on_completion from information_schema.events;
--#
-- source: t/events_2.test:17
drop event e_26;
--#
-- source: t/events_2.test:19
create event e_26 on schedule at NULL disable do set @a = 5;
--#
-- source: t/events_2.test:21
create event e_26 on schedule at 'definitely not a datetime' disable do set @a = 5;
--#
-- source: t/events_2.test:31
select definer, event_name from information_schema.events;
--#
-- source: t/events_2.test:38
select   user, host, db, command, state, info
  from information_schema.processlist
  where (user='event_scheduler')
  order by info;
--#
-- source: t/events_2.test:42
select release_lock("test_lock1");
--#
-- source: t/events_2.test:45
select count(*) from information_schema.events;
--#
-- source: t/events_2.test:64
select   user, host, db, command, state, info
  from information_schema.processlist
  where (info like "select get_lock%" OR user='event_scheduler')
  order by info;
--#
-- source: t/events_2.test:69
select release_lock("test_lock2");
--#
-- source: t/events_2.test:114
select release_lock("test_lock2_1");
--#
-- source: t/events_2.test:117
select count(*) = 0 from information_schema.processlist
  where db='events_test' and command = 'Connect' and user=current_user();
--#
-- source: t/events_2.test:127
create table t_16 (s1 int);
--#
-- source: t/events_2.test:129
create trigger t_16_bi before insert on t_16 for each row create event  e_16 on schedule every 1 second do set @a=5;
--#
-- source: t/events_2.test:130
drop table t_16;
--#
-- source: t/events_2.test:138
create event white_space
on schedule every 10 hour
disable
do
select 1;
--#
-- source: t/events_2.test:143
select event_schema, event_name, definer, event_definition from information_schema.events where event_name='white_space';
--#
-- source: t/events_2.test:144
drop event white_space;
--#
-- source: t/events_2.test:145
create event white_space on schedule every 10 hour disable do

select 2;
--#
-- source: t/events_2.test:150
create event white_space on schedule every 10 hour disable do	select 3;
--#
-- source: t/events_2.test:160
create event e1 on schedule every 1 year do set @a = 5;
--#
-- source: t/events_2.test:161
create table t1 (s1 int);
--#
-- source: t/events_2.test:163
create trigger t1_ai after insert on t1 for each row show create event e1;
--#
-- source: t/events_2.test:165
drop event e1;
--#
-- source: t/events_2.test:196
SHOW EVENTS FROM aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa;
--#
-- source: t/events_2.test:198
SHOW EVENTS FROM ``;
--#
-- source: t/events_2.test:200
SHOW EVENTS FROM `events\\test`;
--#
-- source: t/events_2.test:213
create event e1 on schedule every 10 hour do select 1;
--#
-- source: t/events_2.test:218
show create event e1;
--#
-- source: t/events_2.test:219
select event_name from information_schema.events;
--#
-- source: t/events_2.test:221
create event e2 on schedule every 10 hour do select 1;
--#
-- source: t/events_2.test:223
alter event e2 disable;
--#
-- source: t/events_2.test:225
alter event e2 rename to e3;
--#
-- source: t/events_2.test:227
drop event e2;
--#
-- source: t/events_and_binlog.test:11
CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND
 ENDS NOW() + INTERVAL 1 SECOND DO SELECT 1;
--#
-- source: t/events_and_binlog.test:19
DROP EVENT IF EXISTS e1;
--#
-- source: t/events_and_binlog_format_row.test:14
CREATE EVENT IF NOT EXISTS ev1 ON SCHEDULE EVERY 1 SECOND STARTS NOW() ENDS
NOW() + INTERVAL 1 SECOND ON COMPLETION NOT PRESERVE DO SELECT 1;
--#
-- source: t/events_bugs.test:135
drop database if exists mysqltest_db1;
--#
-- source: t/events_bugs.test:140
set @concurrent_insert= @@global.concurrent_insert;
--#
-- source: t/events_bugs.test:151
select * from performance_schema.global_variables where variable_name like 'event_scheduler';
--#
-- source: t/events_bugs.test:166
CREATE EVENT lower_case ON SCHEDULE EVERY 1 MINUTE DO SELECT 1;
--#
-- source: t/events_bugs.test:168
CREATE EVENT Lower_case ON SCHEDULE EVERY 2 MINUTE DO SELECT 2;
--#
-- source: t/events_bugs.test:169
DROP EVENT Lower_case;
--#
-- source: t/events_bugs.test:191
set @a=3;
--#
-- source: t/events_bugs.test:193
CREATE PROCEDURE p_16 () CREATE EVENT e_16 ON SCHEDULE EVERY @a SECOND DO SET @a=5;
--#
-- source: t/events_bugs.test:202
create event e_55 on schedule at 99990101000000 do drop table t;
--#
-- source: t/events_bugs.test:204
create event e_55 on schedule every 10 hour starts 99990101000000 do drop table t;
--#
-- source: t/events_bugs.test:206
create event e_55 on schedule every 10 minute ends 99990101000000 do drop table t;
--#
-- source: t/events_bugs.test:208
create event e_55 on schedule at 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:215
create event e_55 on schedule at 20000101000000 do drop table t;
--#
-- source: t/events_bugs.test:216
show events;
--#
-- source: t/events_bugs.test:219
create event e_55 on schedule at 20380101000000 starts 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:221
create event e_55 on schedule at 20380101000000 ends 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:223
create event e_55 on schedule at 20380101000000 starts 10000101000000 ends 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:225
create event e_55 on schedule every 10 hour starts 10000101000000 do drop table t;
--#
-- source: t/events_bugs.test:238
set @old_sql_mode:=@@sql_mode;
--#
-- source: t/events_bugs.test:239
set sql_mode=ansi;
--#
-- source: t/events_bugs_debug.test:11
SET SESSION DEBUG='+d,thd_killed_injection';
--#
-- source: t/events_bugs_debug.test:13
CREATE EVENT event1 ON SCHEDULE EVERY 1 YEAR DO SELECT 1;
--#
-- source: t/events_bugs_debug.test:14
SET SESSION DEBUG='-d,thd_killed_injection';
--#
-- source: t/events_bugs_debug.test:27
SET DEBUG_SYNC='after_acquiring_shared_lock_on_the_event SIGNAL locked WAIT_FOR continue';
--#
-- source: t/events_bugs_debug.test:32
SET DEBUG_SYNC='now WAIT_FOR locked';
--#
-- source: t/events_bugs_debug.test:42
SET DEBUG_SYNC='now SIGNAL continue';
--#
-- source: t/events_bugs_debug.test:55
SET DEBUG_SYNC='after_acquiring_exclusive_lock_on_the_event SIGNAL locked WAIT_FOR continue';
--#
-- source: t/events_bugs_debug.test:102
SELECT @@event_scheduler='DISABLED';
--#
-- source: t/events_grant.test:2
CREATE DATABASE IF NOT EXISTS events_test;
--#
-- source: t/events_grant.test:7
CREATE EVENT one_event ON SCHEDULE EVERY 10 SECOND DO SELECT 123;
--#
-- source: t/events_grant.test:9
SHOW EVENTS;
--#
-- source: t/events_grant.test:10
SELECT EVENT_CATALOG, EVENT_SCHEMA, EVENT_NAME, DEFINER, EVENT_BODY, EVENT_DEFINITION, EVENT_TYPE, EXECUTE_AT, INTERVAL_VALUE, INTERVAL_FIELD, STATUS,ON_COMPLETION, EVENT_COMMENT FROM INFORMATION_SCHEMA.EVENTS ORDER BY EVENT_SCHEMA, EVENT_NAME;
--#
-- source: t/events_grant.test:11
CREATE DATABASE events_test2;
--#
-- source: t/events_grant.test:12
CREATE USER ev_test@localhost;
--#
-- source: t/events_grant.test:13
GRANT ALL ON events_test.* to ev_test@localhost;
--#
-- source: t/events_grant.test:14
GRANT ALL ON events_test2.* to ev_test@localhost;
--#
-- source: t/events_grant.test:15
GRANT SYSTEM_USER ON *.* TO ev_test@localhost;
--#
-- source: t/events_grant.test:16
REVOKE EVENT ON events_test2.* FROM ev_test@localhost;
--#
-- source: t/events_grant.test:19
select "NEW CONNECTION";
--#
-- source: t/events_grant.test:21
SHOW GRANTS;
--#
-- source: t/events_grant.test:31
SELECT CONCAT("Let's create some new events from the name of ", USER());
--#
-- source: t/events_grant.test:33
CREATE EVENT one_event ON SCHEDULE EVERY 20 SECOND DO SELECT 123;
--#
-- source: t/events_grant.test:34
CREATE EVENT two_event ON SCHEDULE EVERY 20 SECOND ON COMPLETION NOT PRESERVE COMMENT "two event" DO SELECT 123;
--#
-- source: t/events_grant.test:35
CREATE EVENT three_event ON SCHEDULE EVERY 20 SECOND ON COMPLETION PRESERVE COMMENT "three event" DO SELECT 123;
--#
-- source: t/events_grant.test:43
SHOW EVENTS LIKE 't%event';
--#
-- source: t/events_grant.test:47
SHOW EVENTS FROM test LIKE '%';
--#
-- source: t/events_grant.test:50
GRANT EVENT ON events_test2.* TO ev_test@localhost;
--#
-- source: t/events_grant.test:52
USE events_test2;
--#
-- source: t/events_grant.test:53
CREATE EVENT four_event ON SCHEDULE EVERY 20 SECOND DO SELECT 42;
--#
-- source: t/events_grant.test:58
DROP DATABASE events_test2;
--#
-- source: t/events_grant.test:65
CREATE EVENT five_event ON SCHEDULE EVERY 20 SECOND DO SELECT 42;
--#
-- source: t/events_grant.test:78
ALTER EVENT one_event ON SCHEDULE EVERY 10 SECOND;
--#
-- source: t/events_grant.test:80
SELECT EVENT_CATALOG, EVENT_SCHEMA, EVENT_NAME, DEFINER, EVENT_BODY, EVENT_DEFINITION, EVENT_TYPE, EXECUTE_AT, INTERVAL_VALUE, INTERVAL_FIELD, STATUS,ON_COMPLETION, EVENT_COMMENT FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_NAME='one_event';
--#
-- source: t/events_grant.test:83
ALTER EVENT one_event COMMENT "comment";
--#
-- source: t/events_grant.test:87
ALTER EVENT one_event DO SELECT 12;
--#
-- source: t/events_grant.test:92
ALTER EVENT one_event COMMENT "new comment";
--#
-- source: t/events_grant.test:95
DROP EVENT one_event;
--#
-- source: t/events_grant.test:103
DROP USER ev_test@localhost;
--#
-- source: t/events_grant.test:110
DROP DATABASE events_test;
--#
-- source: t/events_logs_tests.test:1
SET @old_log_output = @@global.log_output;
--#
-- source: t/events_logs_tests.test:6
create database if not exists events_test;
--#
-- source: t/events_microsec.test:9
CREATE EVENT micro_test ON SCHEDULE EVERY 100 MICROSECOND DO SELECT 1;
--#
-- source: t/events_microsec.test:11
CREATE EVENT micro_test ON SCHEDULE EVERY 100 DAY_MICROSECOND DO SELECT 1;
--#
-- source: t/events_microsec.test:13
CREATE EVENT micro_test ON SCHEDULE EVERY 100 HOUR_MICROSECOND DO SELECT 1;
--#
-- source: t/events_microsec.test:15
CREATE EVENT micro_test ON SCHEDULE EVERY 100 MINUTE_MICROSECOND DO SELECT 1;
--#
-- source: t/events_microsec.test:17
CREATE EVENT micro_test ON SCHEDULE EVERY 100 SECOND_MICROSECOND DO SELECT 1;
--#
-- source: t/events_microsec.test:19
drop database events_test;
--#
-- source: t/events_read_only.test:14
SET @@session.time_zone=@@global.log_timestamps;
--#
-- source: t/events_read_only.test:17
SELECT FROM_UNIXTIME(VARIABLE_VALUE/1000000)
  INTO @pfs_errlog_latest
  FROM performance_schema.global_status
 WHERE VARIABLE_NAME LIKE "Error_log_latest_write";
--#
-- source: t/events_read_only.test:23
CREATE USER 'user31633859'@'127.0.0.1';
--#
-- source: t/events_read_only.test:24
GRANT SELECT, EVENT, RELOAD ON *.* TO 'user31633859'@'127.0.0.1';
--#
-- source: t/events_read_only.test:27
SELECT COUNT(thread_id)
  FROM performance_schema.threads
 WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:32
CREATE DEFINER='user31633859'@'127.0.0.1' EVENT
  IF NOT EXISTS
  mysql.event31633859
  ON SCHEDULE EVERY 1 SECOND
  DO SET @dummy=1;
--#
-- source: t/events_read_only.test:43
SELECT definer,event_name
  FROM information_schema.events
 WHERE event_schema='mysql'
   AND event_name='event31633859';
--#
-- source: t/events_read_only.test:50
SELECT COUNT(thread_id)=0 FROM performance_schema.threads WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:54
SELECT @@global.offline_mode;
--#
-- source: t/events_read_only.test:55
SELECT @@global.super_read_only;
--#
-- source: t/events_read_only.test:58
SELECT error_code,data
  FROM performance_schema.error_log
 WHERE error_code='MY-010045' AND logged>@pfs_errlog_latest;
--#
-- source: t/events_read_only.test:69
SELECT @@global.event_scheduler;
--#
-- source: t/events_read_only.test:79
SELECT COUNT(thread_id)>0 FROM performance_schema.threads WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:112
SELECT @@global.read_only;
--#
-- source: t/events_read_only.test:155
DROP EVENT mysql.event31633859;
--#
-- source: t/events_read_only.test:156
DROP USER 'user31633859'@'127.0.0.1';
--#
-- source: t/events_read_only.test:175
CREATE USER 'user33711304'@'127.0.0.1';
--#
-- source: t/events_read_only.test:176
GRANT SELECT, EVENT, INSERT, RELOAD ON *.* TO 'user33711304'@'127.0.0.1';
--#
-- source: t/events_read_only.test:180
CREATE table t1 (f1 INTEGER NOT NULL AUTO_INCREMENT PRIMARY KEY, f2 TIMESTAMP);
--#
-- source: t/events_read_only.test:184
CREATE DEFINER='user33711304'@'127.0.0.1' EVENT
  IF NOT EXISTS
  mysql.event33711304
  ON SCHEDULE EVERY 1 SECOND
  DO INSERT INTO test.t1 VALUES (NULL, CURRENT_TIMESTAMP);
--#
-- source: t/events_read_only.test:204
SELECT PROCESSLIST_STATE
  FROM performance_schema.threads
 WHERE name='thread/sql/event_scheduler';
--#
-- source: t/events_read_only.test:211
FLUSH TABLES WITH READ LOCK;
--#
-- source: t/events_read_only.test:215
SELECT COUNT(*) FROM t1 INTO @rows_before;
--#
-- source: t/events_read_only.test:217
SELECT @rows_before > 0;
--#
-- source: t/events_read_only.test:226
SELECT COUNT(*) FROM t1 INTO @rows_after;
--#
-- source: t/events_read_only.test:230
SELECT @rows_after - @rows_before;
--#
-- source: t/events_read_only.test:234
SELECT error_code,data
  FROM performance_schema.error_log
 WHERE error_code='MY-010045' AND logged>@pfs_errlog_latest LIMIT 1;
--#
-- source: t/events_read_only.test:282
DROP EVENT mysql.event33711304;
--#
-- source: t/events_read_only.test:284
DROP USER 'user33711304'@'127.0.0.1';
--#
-- source: t/events_restart.test:9
create table execution_log(name char(10));
--#
-- source: t/events_restart.test:23
select @@event_scheduler;
--#
-- source: t/events_restart.test:26
drop table execution_log;
--#
-- source: t/events_restart.test:39
SELECT @@event_scheduler;
--#
-- source: t/events_restart.test:44
CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DISABLE DO SELECT 1;
--#
-- source: t/events_restart.test:54
DROP EVENT e1;
--#
-- source: t/events_scheduling.test:5
SET @event_scheduler=@@global.event_scheduler;
--#
-- source: t/events_scheduling.test:9
SHOW VARIABLES LIKE 'event_scheduler';
--#
-- source: t/events_scheduling.test:31
CREATE TABLE table_1(a int);
--#
-- source: t/events_scheduling.test:32
CREATE TABLE table_2(a int);
--#
-- source: t/events_scheduling.test:33
CREATE TABLE table_3(a int);
--#
-- source: t/events_scheduling.test:34
CREATE TABLE table_4(a int);
--#
-- source: t/events_scheduling.test:39
CREATE EVENT event_1 ON SCHEDULE EVERY 2 SECOND
DO
  INSERT INTO table_1 VALUES (1);
--#
-- source: t/events_scheduling.test:43
CREATE EVENT event_2 ON SCHEDULE EVERY 1 SECOND
ENDS NOW() + INTERVAL 6 SECOND
ON COMPLETION PRESERVE
DO
  INSERT INTO table_2 VALUES (1);
--#
-- source: t/events_scheduling.test:49
CREATE EVENT event_3 ON SCHEDULE EVERY 2 SECOND ENDS NOW() + INTERVAL 1 SECOND
ON COMPLETION NOT PRESERVE
DO
  INSERT INTO table_3 VALUES (1);
--#
-- source: t/events_scheduling.test:54
CREATE EVENT event_4 ON SCHEDULE EVERY 1 SECOND ENDS NOW() + INTERVAL 1 SECOND
ON COMPLETION PRESERVE
DO
  INSERT INTO table_4 VALUES (1);
--#
-- source: t/events_scheduling.test:92
SELECT IF(TIME_TO_SEC(TIMEDIFF(ENDS,STARTS))=6, 'OK', 'ERROR')
FROM INFORMATION_SCHEMA.EVENTS
WHERE EVENT_SCHEMA=DATABASE() AND EVENT_NAME='event_2';
--#
-- source: t/events_scheduling.test:98
DROP EVENT event_3;
--#
-- source: t/events_scheduling.test:100
DROP EVENT event_1;
--#
-- source: t/events_scheduling.test:102
SELECT EVENT_NAME, STATUS FROM INFORMATION_SCHEMA.EVENTS ORDER BY EVENT_NAME;
--#
-- source: t/events_scheduling.test:103
DROP EVENT event_2;
--#
-- source: t/events_scheduling.test:104
DROP EVENT event_4;
--#
-- source: t/events_scheduling.test:105
DROP TABLE table_1;
--#
-- source: t/events_scheduling.test:106
DROP TABLE table_2;
--#
-- source: t/events_scheduling.test:107
DROP TABLE table_3;
--#
-- source: t/events_scheduling.test:108
DROP TABLE table_4;
--#
-- source: t/events_scheduling.test:116
CREATE EVENT e1 ON SCHEDULE EVERY 1 MONTH
STARTS NOW() - INTERVAL 1 MONTH
ENDS NOW() + INTERVAL 2 MONTH
ON COMPLETION PRESERVE
DO
  INSERT INTO t1 VALUES (1);
--#
-- source: t/events_scheduling.test:123
CREATE EVENT e2 ON SCHEDULE EVERY 1 MONTH
STARTS NOW()
ENDS NOW() + INTERVAL 11 MONTH
ON COMPLETION PRESERVE
DO
  INSERT INTO t1 VALUES (1);
--#
-- source: t/events_scheduling.test:132
DROP EVENT e2;
--#
-- source: t/events_sql_mode.test:81
SET @@SESSION.sql_mode = '';
--#
-- source: t/events_sql_mode.test:86
CREATE TABLE s.modes (time TIMESTAMP, sess VARCHAR(256), glob VARCHAR (256));
--#
-- source: t/events_sql_mode.test:89
CREATE EVENT s.ev
  ON SCHEDULE EVERY 1 SECOND
  ON COMPLETION PRESERVE
  ENABLE
  DO
    INSERT INTO s.modes VALUES (now(), @@SESSION.sql_mode, @@GLOBAL.sql_mode);
--#
-- source: t/events_sql_mode.test:98
SELECT COUNT(*)>0 FROM s.modes;
--#
-- source: t/events_sql_mode.test:106
SELECT data
  FROM performance_schema.error_log
 WHERE error_code=@err_code
   AND logged>@pfs_errlog_latest
 ORDER BY logged ASC LIMIT 1;
--#
-- source: t/events_sql_mode.test:114
SELECT prio,error_code,data
  FROM performance_schema.error_log
 WHERE data LIKE "Event Scheduler: %"
   AND logged>@pfs_errlog_latest
 LIMIT 3;
--#
-- source: t/events_sql_mode.test:131
TRUNCATE s.modes;
--#
-- source: t/events_sql_mode.test:165
DROP EVENT s.ev;
--#
-- source: t/events_sql_mode.test:167
SET @@SESSION.sql_mode = 'ANSI_QUOTES';
--#
-- source: t/events_sql_mode.test:188
SELECT data
  FROM performance_schema.error_log
 WHERE error_code=@err_code
 ORDER BY logged DESC LIMIT 1;
--#
-- source: t/events_stress.test:7
CREATE DATABASE events_conn1_test2;
--#
-- source: t/events_stress.test:10
CREATE TABLE events_test.fill_it1(test_name varchar(20), occur datetime);
--#
-- source: t/events_stress.test:11
CREATE TABLE events_test.fill_it2(test_name varchar(20), occur datetime);
--#
-- source: t/events_stress.test:12
CREATE TABLE events_test.fill_it3(test_name varchar(20), occur datetime);
--#
-- source: t/events_stress.test:13
CREATE USER event_user2@localhost;
--#
-- source: t/events_stress.test:14
CREATE DATABASE events_conn2_db;
--#
-- source: t/events_stress.test:15
GRANT ALL ON *.* TO event_user2@localhost;
--#
-- source: t/events_stress.test:16
CREATE USER event_user3@localhost;
--#
-- source: t/events_stress.test:17
CREATE DATABASE events_conn3_db;
--#
-- source: t/events_stress.test:18
GRANT ALL ON *.* TO event_user3@localhost;
--#
-- source: t/events_stress.test:40
USE events_conn1_test2;
--#
-- source: t/events_stress.test:41
CREATE EVENT ev_drop1 ON SCHEDULE EVERY 10 MINUTE DISABLE DO SELECT 1;
--#
-- source: t/events_stress.test:42
CREATE EVENT ev_drop2 ON SCHEDULE EVERY 10 MINUTE DISABLE DO SELECT 1;
--#
-- source: t/events_stress.test:43
CREATE EVENT ev_drop3 ON SCHEDULE EVERY 10 MINUTE DISABLE DO SELECT 1;
--#
-- source: t/events_stress.test:45
SELECT COUNT(*) FROM INFORMATION_SCHEMA.EVENTS;
--#
-- source: t/events_stress.test:46
SELECT COUNT(*) FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_SCHEMA='events_conn1_test2';
--#
-- source: t/events_stress.test:47
DROP DATABASE events_conn1_test2;
--#
-- source: t/events_stress.test:70
CREATE DATABASE events_conn1_test3;
--#
-- source: t/events_stress.test:71
USE events_conn1_test3;
--#
-- source: t/events_stress.test:83
SELECT COUNT(*) FROM INFORMATION_SCHEMA.EVENTS WHERE EVENT_SCHEMA='events_conn1_test3';
--#
-- source: t/events_stress.test:84
CREATE DATABASE events_conn1_test4;
--#
-- source: t/events_stress.test:85
USE events_conn1_test4;
--#
-- source: t/events_stress.test:109
DROP DATABASE events_conn2_db;
--#
-- source: t/events_stress.test:112
DROP DATABASE events_conn3_db;
--#
-- source: t/events_stress.test:116
DROP DATABASE events_conn1_test3;
--#
-- source: t/events_stress.test:119
DROP DATABASE events_conn1_test4;
--#
-- source: t/events_stress.test:130
DROP TABLE fill_it1;
--#
-- source: t/events_stress.test:131
DROP TABLE fill_it2;
--#
-- source: t/events_stress.test:132
DROP TABLE fill_it3;
--#
-- source: t/events_stress.test:134
DROP USER event_user2@localhost;
--#
-- source: t/events_stress.test:135
DROP USER event_user3@localhost;
--#
-- source: t/events_time_zone.test:43
DROP DATABASE IF EXISTS mysqltest_db1;
--#
-- source: t/events_time_zone.test:46
CREATE DATABASE mysqltest_db1;
--#
-- source: t/events_time_zone.test:49
USE mysqltest_db1;
--#
-- source: t/events_time_zone.test:52
SET @save_time_zone= @@TIME_ZONE;
--#
-- source: t/events_time_zone.test:75
CREATE TABLE t_step (step INT);
--#
-- source: t/events_time_zone.test:76
INSERT INTO t_step VALUES (@step);
--#
-- source: t/events_trans.test:16
set autocommit=off;
--#
-- source: t/events_trans.test:18
select @@autocommit;
--#
-- source: t/events_trans.test:19
create table t1 (a varchar(255)) engine=innodb;
--#
-- source: t/events_trans.test:21
begin work;
--#
-- source: t/events_trans.test:22
insert into t1 (a) values ("OK: create event");
--#
-- source: t/events_trans.test:23
create event e1 on schedule every 1 day do select 1;
--#
-- source: t/events_trans.test:24
rollback work;
--#
-- source: t/events_trans.test:27
commit work;
--#
-- source: t/events_trans.test:30
insert into t1 (a) values ("OK: alter event");
--#
-- source: t/events_trans.test:31
alter event e1 on schedule every 2 day do select 2;
--#
-- source: t/events_trans.test:38
insert into t1 (a) values ("OK: alter event rename");
--#
-- source: t/events_trans.test:39
alter event e1 rename to e2;
--#
-- source: t/events_trans.test:46
insert into t1 (a) values ("OK: drop event");
--#
-- source: t/events_trans.test:54
insert into t1 (a) values ("OK: drop event if exists");
--#
-- source: t/events_trans.test:55
drop event if exists e2;
--#
-- source: t/events_trans.test:63
insert into t1 (a) values ("OK: create event if not exists");
--#
-- source: t/events_trans.test:64
create event if not exists e1 on schedule every 2 day do select 2;
--#
-- source: t/events_trans.test:75
insert into t1 (a) values ("OK: create event: event already exists");
--#
-- source: t/events_trans.test:77
create event e1 on schedule every 2 day do select 2;
--#
-- source: t/events_trans.test:84
insert into t1 (a) values ("OK: alter event rename: rename to same name");
--#
-- source: t/events_trans.test:86
alter event e1 rename to e1;
--#
-- source: t/events_trans.test:92
create event e2 on schedule every 3 day do select 3;
--#
-- source: t/events_trans.test:94
insert into t1 (a) values ("OK: alter event rename: destination exists");
--#
-- source: t/events_trans.test:96
alter event e2 rename to e1;
--#
-- source: t/events_trans.test:103
insert into t1 (a) values ("OK: create event: database does not exist");
--#
-- source: t/events_trans.test:105
create event mysqltest_no_such_database.e1 on schedule every 1 day do select 1;
--#
-- source: t/events_trans.test:135
CREATE EVENT e1 ON SCHEDULE EVERY 1 DAY DO SELECT 1;
--#
-- source: t/events_trans.test:139
SAVEPOINT A;
--#
-- source: t/events_trans.test:141
SHOW CREATE EVENT e1;
--#
-- source: t/events_trans.test:143
ROLLBACK WORK TO SAVEPOINT A;
--#
-- source: t/events_trans.test:157
create user mysqltest_user1@localhost;
--#
-- source: t/events_trans.test:158
grant create, insert, select, delete on mysqltest_db2.*
  to mysqltest_user1@localhost;
--#
-- source: t/events_trans.test:160
create database mysqltest_db2;
--#
-- source: t/events_trans.test:168
insert into t1 (a) values ("OK: create event: insufficient privileges");
--#
-- source: t/events_trans.test:177
insert into t1 (a) values ("OK: alter event: insufficient privileges");
--#
-- source: t/events_trans.test:179
alter event e1 on schedule every 1 day do select 1;
--#
-- source: t/events_trans.test:186
insert into t1 (a) values ("OK: drop event: insufficient privileges");
--#
-- source: t/events_trans.test:197
drop user mysqltest_user1@localhost;
--#
-- source: t/events_trans.test:198
drop database mysqltest_db2;
--#
-- source: t/examined_rows.test:6
SET @old_slow_query_log= @@global.slow_query_log;
--#
-- source: t/examined_rows.test:7
SET @old_log_output= @@global.log_output;
--#
-- source: t/examined_rows.test:8
SET @old_long_query_time= @@long_query_time;
--#
-- source: t/examined_rows.test:11
SET SESSION long_query_time= 0;
--#
-- source: t/examined_rows.test:13
CREATE TABLE t17059925 (a INT, KEY a(a));
--#
-- source: t/examined_rows.test:16
INSERT INTO t17059925 VALUES (1);
--#
-- source: t/examined_rows.test:17
INSERT INTO t2 VALUES (4), (5), (6);
--#
-- source: t/examined_rows.test:18
INSERT INTO t3 VALUES (7), (8), (9);
--#
-- source: t/examined_rows.test:20
TRUNCATE table mysql.slow_log;
--#
-- source: t/examined_rows.test:26
CREATE FUNCTION t17059925_func1 (a INT)
  RETURNS INT DETERMINISTIC
  RETURN a;
--#
-- source: t/examined_rows.test:38
EXPLAIN SELECT t17059925_func1(1);
--#
-- source: t/examined_rows.test:40
EXPLAIN SELECT * FROM t17059925 UNION SELECT t17059925_func1(1);
--#
-- source: t/examined_rows.test:51
EXPLAIN SELECT * FROM t17059925 WHERE a= 10 AND a= 20;
--#
-- source: t/examined_rows.test:53
EXPLAIN SELECT * FROM t17059925 UNION SELECT * FROM t17059925 WHERE a= 10 AND a= 20;
--#
-- source: t/examined_rows.test:57
SELECT sql_text, rows_examined FROM mysql.slow_log WHERE (sql_text LIKE '%SELECT%t17059925%'
       AND sql_text NOT LIKE '%EXPLAIN%') OR sql_text LIKE '%dual%';
--#
-- source: t/examined_rows.test:60
DROP FUNCTION t17059925_func1;
--#
-- source: t/examined_rows.test:61
DROP TABLE t17059925, t2, t3;
--#
-- source: t/examined_rows.test:64
SET @@long_query_time= @old_long_query_time;
--#
-- source: t/examined_rows.test:73
CREATE TABLE tbl_18335504(a INT, b INT, KEY i1(a));
--#
-- source: t/examined_rows.test:74
INSERT INTO tbl_18335504 VALUES( 30, 1);
--#
-- source: t/examined_rows.test:75
INSERT INTO tbl_18335504 VALUES( 20, 2);
--#
-- source: t/examined_rows.test:76
INSERT INTO tbl_18335504 VALUES( 10, 3);
--#
-- source: t/examined_rows.test:78
SET @old_slow_query_log=@@global.slow_query_log;
--#
-- source: t/examined_rows.test:79
SET @old_log_output=@@global.log_output;
--#
-- source: t/examined_rows.test:80
SET @old_long_query_time=@@session.long_query_time;
--#
-- source: t/examined_rows.test:84
SET SESSION long_query_time=1;
--#
-- source: t/examined_rows.test:87
HANDLER tbl_18335504 OPEN;
--#
-- source: t/examined_rows.test:95
SELECT sql_text, rows_sent, rows_examined FROM mysql.slow_log WHERE sql_text LIKE '%tbl_18335504%';
--#
-- source: t/examined_rows.test:97
HANDLER tbl_18335504 CLOSE;
--#
-- source: t/examined_rows.test:100
DROP TABLE tbl_18335504;
--#
-- source: t/examined_rows.test:104
SET @@session.long_query_time=@old_long_query_time;
--#
-- source: t/examined_rows.test:105
truncate table mysql.general_log;
--#
-- source: t/examined_rows.test:106
truncate table mysql.slow_log;
--#
-- source: t/execution_constants.test:12
CREATE TABLE `t_bug21476` (
  `ID_BOARD` smallint(5) unsigned NOT NULL default '0',
  `ID_MEMBER` mediumint(8) unsigned NOT NULL default '0',
  `logTime` int(10) unsigned NOT NULL default '0',
  `ID_MSG` mediumint(8) unsigned NOT NULL default '0',
  PRIMARY KEY  (`ID_MEMBER`,`ID_BOARD`),
  KEY `logTime` (`logTime`)
) DEFAULT CHARSET=cp1251 COLLATE=cp1251_bulgarian_ci;
--#
-- source: t/execution_constants.test:21
INSERT INTO `t_bug21476` VALUES (2,2,1154870939,0),(1,2,1154870957,0),(2,183,1154941362,0),(2,84,1154904301,0),(1,84,1154905867,0),(2,13,1154947484,10271),(3,84,1154880549,0),(1,6,1154892183,0),(2,25,1154947581,10271),(3,25,1154904760,0),(1,25,1154947373,10271),(1,179,1154899992,0),(2,179,1154899410,0),(5,25,1154901666,0),(2,329,1154902026,0),(3,329,1154902040,0),(1,329,1154902058,0),(1,13,1154930841,0),(3,85,1154904987,0),(1,183,1154929665,0),(3,13,1154931268,0),(1,85,1154936888,0),(1,169,1154937959,0),(2,169,1154941717,0),(3,183,1154939810,0),(3,169,1154941734,0);
--#
-- source: t/explain.test:6
CALL mtr.add_suppression("==[0-9]*== Warning: set address range perms: large range");
--#
-- source: t/explain.test:13
create table t1 (id int not null, str char(10), unique(str)) charset utf8mb4;
--#
-- source: t/explain.test:14
explain select * from t1;
--#
-- source: t/explain.test:15
insert into t1 values (1, null),(2, null),(3, "foo"),(4, "bar");
--#
-- source: t/explain.test:16
select * from t1 where str is null;
--#
-- source: t/explain.test:17
select * from t1 where str="foo";
--#
-- source: t/explain.test:18
explain select * from t1 where str is null;
--#
-- source: t/explain.test:21
explain format=json select * from t1 where str is null;
--#
-- source: t/explain.test:22
explain select * from t1 where str="foo";
--#
-- source: t/explain.test:23
explain select * from t1 ignore key (str) where str="foo";
--#
-- source: t/explain.test:24
explain select * from t1 use key (str,str) where str="foo";
--#
-- source: t/explain.test:28
explain select * from t1 use key (str,str,foo) where str="foo";
--#
-- source: t/explain.test:30
explain select * from t1 ignore key (str,str,foo) where str="foo";
--#
-- source: t/explain.test:33
explain select 1;
--#
-- source: t/explain.test:36
explain select count(*) from t1;
--#
-- source: t/explain.test:62
select 3 into @v1;
--#
-- source: t/explain.test:63
explain select 3 into @v1;
--#
-- source: t/explain.test:69
create table t1(f1 int, f2 int);
--#
-- source: t/explain.test:71
create view v1 as select * from t1 where f1=1;
--#
-- source: t/explain.test:72
explain select * from v1 where f2=1;
--#
-- source: t/explain.test:73
explain select * from t1 where 0;
--#
-- source: t/explain.test:74
explain select * from t1 where 1;
--#
-- source: t/explain.test:75
explain select * from t1 having 0;
--#
-- source: t/explain.test:76
explain select * from t1 having 1;
--#
-- source: t/explain.test:85
CREATE TABLE t1(c INT);
--#
-- source: t/explain.test:88
CREATE TABLE t2 (b INT,
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b),
KEY(b),KEY(b),KEY(b),KEY(b),KEY(b));
--#
-- source: t/explain.test:103
EXPLAIN SELECT 1 FROM
  (SELECT 1 FROM t2,t1 WHERE b < c GROUP BY 1 LIMIT 1) AS d2;
--#
-- source: t/explain.test:118
EXPLAIN SELECT 1
 FROM (SELECT COUNT(DISTINCT t1.a) FROM t1,t2 GROUP BY t1.a) AS s1;
--#
-- source: t/explain.test:124
prepare s1 from 
'EXPLAIN SELECT 1  
 FROM (SELECT COUNT(DISTINCT t1.a) FROM t1,t2 GROUP BY t1.a) AS s1';
--#
-- source: t/explain.test:130
prepare s1 from 
'EXPLAIN FORMAT=JSON SELECT 1  
 FROM (SELECT COUNT(DISTINCT t1.a) FROM t1,t2 GROUP BY t1.a) AS s1';
--#
-- source: t/explain.test:151
EXPLAIN SELECT COUNT(a) FROM t1 USE KEY(a);
--#
-- source: t/explain.test:159
INSERT INTO t1 VALUES (repeat('a',@@global.max_allowed_packet));
--#
-- source: t/explain.test:160
INSERT INTO t1 VALUES (repeat('b',@@global.max_allowed_packet));
--#
-- source: t/explain.test:162
EXPLAIN SELECT DISTINCT 1 FROM t1,
        (SELECT a AS away FROM t1 GROUP BY a WITH ROLLUP) as d1
         WHERE t1.a = d1.a;
--#
-- source: t/explain.test:166
EXPLAIN SELECT DISTINCT 1 FROM t1,
        (SELECT DISTINCTROW a AS away FROM t1 GROUP BY a WITH ROLLUP) as d1
         WHERE t1.a = d1.a;
--#
-- source: t/explain.test:178
SELECT @@session.sql_mode INTO @old_sql_mode;
--#
-- source: t/explain.test:179
SET SESSION sql_mode='ONLY_FULL_GROUP_BY';
--#
-- source: t/explain.test:188
SET SESSION sql_mode=@old_sql_mode;
--#
-- source: t/explain.test:197
set @opt_sw_save=  @@optimizer_switch;
--#
-- source: t/explain.test:202
set optimizer_switch='semijoin=off';
--#
-- source: t/explain.test:205
create table t1 (dt datetime not null, t time not null);
--#
-- source: t/explain.test:206
create table t2 (dt datetime not null);
--#
-- source: t/explain.test:207
insert into t1 values ('2001-01-01 1:1:1', '1:1:1'),
('2001-01-01 1:1:1', '1:1:1');
--#
-- source: t/explain.test:209
insert into t2 values ('2001-01-01 1:1:1'), ('2001-01-01 1:1:1');
--#
-- source: t/explain.test:211
EXPLAIN SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN (SELECT innr.dt FROM t2 AS innr WHERE outr.dt IS NULL );
--#
-- source: t/explain.test:213
SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN (SELECT innr.dt FROM t2 AS innr WHERE outr.dt IS NULL );
--#
-- source: t/explain.test:215
EXPLAIN SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN ( SELECT innr.dt FROM t2 AS innr WHERE outr.t < '2005-11-13 7:41:31' );
--#
-- source: t/explain.test:217
SELECT outr.dt FROM t1 AS outr WHERE outr.dt IN ( SELECT innr.dt FROM t2 AS innr WHERE outr.t < '2005-11-13 7:41:31' );
--#
-- source: t/explain.test:219
set optimizer_switch= @opt_sw_save;
--#
-- source: t/explain.test:225
CREATE TABLE t1 (c int);
--#
-- source: t/explain.test:227
CREATE TABLE t2 (d int);
--#
-- source: t/explain.test:228
INSERT INTO t2 VALUES (NULL), (0);
--#
-- source: t/explain.test:229
EXPLAIN SELECT (SELECT 1 FROM t2 WHERE d = c) FROM t1;
--#
-- source: t/explain.test:236
create table t1(f1 int);
--#
-- source: t/explain.test:237
create table t2(f2 int);
--#
-- source: t/explain.test:239
insert into t2 values(1),(2);
--#
-- source: t/explain.test:240
explain select * from t1 where f1=1;
--#
-- source: t/explain.test:241
explain select * from t1 join t2 on f1=f2 where f1=1;
--#
-- source: t/explain.test:248
CREATE TABLE t2 (b BLOB, KEY b(b(100)));
--#
-- source: t/explain.test:249
INSERT INTO t2 VALUES ('1'), ('2'), ('3');
--#
-- source: t/explain.test:253
EXPLAIN SELECT 1 FROM t1 WHERE a = (SELECT 1 FROM t1 t JOIN t2 WHERE b <= 1 AND t.a);
--#
-- source: t/explain.test:262
CREATE TABLE t1(c1 INT, c2 INT, c4 INT, c5 INT, KEY(c2, c5), KEY(c2, c4, c5));
--#
-- source: t/explain.test:263
INSERT INTO t1 VALUES(4, 1, 1, 1);
--#
-- source: t/explain.test:264
INSERT INTO t1 VALUES(3, 1, 1, 1);
--#
-- source: t/explain.test:265
INSERT INTO t1 VALUES(2, 1, 1, 1);
--#
-- source: t/explain.test:266
INSERT INTO t1 VALUES(1, 1, 1, 1);
--#
-- source: t/explain.test:268
EXPLAIN SELECT c1 FROM t1 WHERE c2 = 1 AND c4 = 1 AND c5 = 1;
--#
-- source: t/explain.test:276
CREATE TABLE t1(f1 VARCHAR(6) NOT NULL,
FULLTEXT KEY(f1),UNIQUE(f1));
--#
-- source: t/explain.test:284
PREPARE stmt FROM
'EXPLAIN SELECT 1 FROM t1
 WHERE 1 > ALL((SELECT 1 FROM t1 RIGHT OUTER JOIN t1 a
 ON (MATCH(t1.f1) AGAINST (""))
 WHERE t1.f1 GROUP BY t1.f1))';
--#
-- source: t/explain.test:295
PREPARE stmt FROM
'EXPLAIN SELECT 1 FROM t1
 WHERE 1 > ALL((SELECT 1 FROM t1 JOIN t1 a
 ON (MATCH(t1.f1) AGAINST (""))
 WHERE t1.f1 GROUP BY t1.f1))';
--#
-- source: t/explain.test:317
create table `t1` (`a` int);
--#
-- source: t/explain.test:328
EXPLAIN
 SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1 UNION ALL SELECT 1
 ;
--#
-- source: t/explain.test:345
CREATE TABLE t1 (url char(1) PRIMARY KEY) charset latin1;
--#
-- source: t/explain.test:346
INSERT INTO t1 VALUES ('1'),('2'),('3'),('4'),('5');
--#
-- source: t/explain.test:350
EXPLAIN SELECT * FROM t1 WHERE url='1';
--#
-- source: t/explain.test:354
SELECT * FROM t1 WHERE url=1;
--#
-- source: t/explain.test:355
EXPLAIN SELECT * FROM t1 WHERE url=1;
--#
-- source: t/explain.test:358
SELECT * FROM t1 WHERE url='1' collate latin1_german2_ci;
--#
-- source: t/explain.test:359
EXPLAIN SELECT * FROM t1 WHERE url='1' collate latin1_german2_ci;
--#
-- source: t/explain.test:363
EXPLAIN SELECT * FROM t1 WHERE url>'3';
--#
-- source: t/explain.test:367
SELECT * FROM t1 WHERE url>3;
--#
-- source: t/explain.test:368
EXPLAIN SELECT * FROM t1 WHERE url>3;
--#
-- source: t/explain.test:371
SELECT * FROM t1 WHERE url>'3' collate latin1_german2_ci;
--#
-- source: t/explain.test:372
EXPLAIN SELECT * FROM t1 WHERE url>'3' collate latin1_german2_ci;
--#
-- source: t/explain.test:385
INSERT INTO t1 VALUES (0), (0);
--#
-- source: t/explain.test:387
PREPARE s FROM 
'EXPLAIN
SELECT SUBSTRING(1, (SELECT 1 FROM t1 a1 RIGHT OUTER JOIN t1 ON 0)) AS d
FROM t1 WHERE 0 > ANY (SELECT @a FROM t1)';
--#
-- source: t/explain.test:394
EXECUTE s;
--#
-- source: t/explain.test:408
INSERT INTO t2 VALUES (3),(4),(5);
--#
-- source: t/explain.test:412
EXPLAIN SELECT SQL_CALC_FOUND_ROWS * FROM t1 UNION SELECT * FROM t2 LIMIT 2,2;
--#
-- source: t/explain.test:414
EXPLAIN REPLACE INTO t1 VALUES (10);
--#
-- source: t/explain.test:415
EXPLAIN REPLACE INTO t1 SELECT * FROM t2;
--#
-- source: t/explain.test:427
PREPARE s FROM "EXPLAIN DELETE FROM t1 WHERE a || 'a' LIMIT 1";
--#
-- source: t/explain.test:437
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: t/explain.test:443
EXPLAIN SELECT * FROM t1 WHERE c1 = 1 FOR UPDATE;
--#
-- source: t/explain.test:459
CREATE TABLE t1 (a INT, b INT) ENGINE=INNODB PARTITION BY KEY (b) PARTITIONS 2;
--#
-- source: t/explain.test:460
CREATE TABLE t2 (c INT) ENGINE=INNODB;
--#
-- source: t/explain.test:463
UPDATE t1 SET a=(SELECT c from t2) WHERE 0;
--#
-- source: t/explain.test:464
EXPLAIN UPDATE t1 SET a=(SELECT c from t2) WHERE 0;
--#
-- source: t/explain.test:467
DELETE FROM t1 WHERE 0 AND a IN (SELECT c from t2);
--#
-- source: t/explain.test:468
EXPLAIN DELETE FROM t1 WHERE 0 AND a IN (SELECT c from t2);
--#
-- source: t/explain.test:485
EXPLAIN SELECT * FROM t1 WHERE a<>a;
--#
-- source: t/explain.test:486
SELECT COUNT(*) FROM t1 WHERE a<>a;
--#
-- source: t/explain.test:487
SELECT a<>a FROM t1;
--#
-- source: t/explain.test:488
EXPLAIN SELECT * FROM t1 WHERE a>a;
--#
-- source: t/explain.test:489
SELECT COUNT(*) FROM t1 WHERE a>a;
--#
-- source: t/explain.test:490
SELECT a>a FROM t1;
--#
-- source: t/explain.test:491
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<a;
--#
-- source: t/explain.test:492
SELECT COUNT(*) FROM t1 WHERE a<a;
--#
-- source: t/explain.test:493
SELECT a<a FROM t1;
--#
-- source: t/explain.test:495
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<=>a;
--#
-- source: t/explain.test:496
SELECT COUNT(*) FROM t1 WHERE a<=>a;
--#
-- source: t/explain.test:497
SELECT a<=>a FROM t1;
--#
-- source: t/explain.test:500
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<=a;
--#
-- source: t/explain.test:501
SELECT COUNT(*) FROM t1 WHERE a<=a;
--#
-- source: t/explain.test:502
SELECT a<=a FROM t1;
--#
-- source: t/explain.test:503
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a>=a;
--#
-- source: t/explain.test:504
SELECT COUNT(*) FROM t1 WHERE a>=a;
--#
-- source: t/explain.test:505
SELECT a>=a FROM t1;
--#
-- source: t/explain.test:506
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a=a;
--#
-- source: t/explain.test:507
SELECT COUNT(*) FROM t1 WHERE a=a;
--#
-- source: t/explain.test:508
SELECT a=a FROM t1;
--#
-- source: t/explain.test:511
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a<>a IS NOT FALSE;
--#
-- source: t/explain.test:512
SELECT COUNT(*) FROM t1 WHERE a<>a IS NOT FALSE;
--#
-- source: t/explain.test:515
EXPLAIN SELECT COUNT(*) FROM t1 WHERE (a=1 and a<>a IS NOT FALSE);
--#
-- source: t/explain.test:516
SELECT COUNT(*) FROM t1 WHERE (a=1 AND a<>a IS NOT FALSE);
--#
-- source: t/explain.test:518
EXPLAIN SELECT * FROM t1 WHERE (a=1 OR a<>a);
--#
-- source: t/explain.test:519
SELECT * FROM t1 WHERE (a= 1 OR a<>a);
--#
-- source: t/explain.test:521
EXPLAIN SELECT * FROM t1 WHERE (a=1 AND a<>a);
--#
-- source: t/explain.test:522
SELECT * FROM t1 WHERE (a=1 AND a<>a);
--#
-- source: t/explain.test:524
UPDATE t1 SET a = 2 WHERE a IS NULL;
--#
-- source: t/explain.test:525
ALTER TABLE t1 MODIFY a INT NOT NULL;
--#
-- source: t/explain.test:530
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a!=a;
--#
-- source: t/explain.test:532
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a>a;
--#
-- source: t/explain.test:550
EXPLAIN SELECT COUNT(*) FROM t1 WHERE (a =1 and a<>a IS NOT FALSE);
--#
-- source: t/explain.test:554
SELECT * FROM t1 WHERE (a=1 OR a<>a);
--#
-- source: t/explain.test:567
CREATE TABLE r(a INT);
--#
-- source: t/explain.test:568
INSERT INTO r VALUES (1), (2), (-1), (-2);
--#
-- source: t/explain.test:569
CREATE TABLE s(a INT);
--#
-- source: t/explain.test:570
INSERT INTO s VALUES (1), (10), (20), (-10), (-20);
--#
-- source: t/explain.test:572
INSERT INTO t VALUES (10), (100), (200), (-100), (-200);
--#
-- source: t/explain.test:573
ANALYZE TABLE r,s,t;
--#
-- source: t/explain.test:577
( ( SELECT * FROM r UNION
             (SELECT * FROM s ORDER BY a LIMIT 1)) UNION
           ( SELECT * FROM s UNION SELECT 2 LIMIT 3)
            ORDER BY 1 LIMIT 3)
         ORDER BY 1;
--#
-- source: t/explain.test:590
EXPLAIN SELECT 1 UNION ALL SELECT 2;
--#
-- source: t/explain.test:593
EXPLAIN (SELECT a FROM r LIMIT 2) ORDER BY 1;
--#
-- source: t/explain.test:595
EXPLAIN ((SELECT a FROM t ORDER BY 1 LIMIT 3) ORDER BY -a LIMIT 2) ORDER BY a;
--#
-- source: t/explain.test:599
(SELECT * FROM r
      UNION SELECT * FROM s);
--#
-- source: t/explain.test:649
DROP TABLE r, s, t;
--#
-- source: t/explain_dml.test:19
CREATE TABLE t2 (c1 int);
--#
-- source: t/explain_dml.test:20
CREATE TABLE t3 LIKE t2;
--#
-- source: t/explain_dml.test:21
INSERT INTO t1 VALUES (1, 'a'), (2, 'b'), (3, 'c');
--#
-- source: t/explain_dml.test:22
INSERT INTO t2 SELECT c1 FROM t1;
--#
-- source: t/explain_dml.test:23
INSERT INTO t3 SELECT c1 FROM t2;
--#
-- source: t/explain_dml.test:26
CREATE VIEW v1 AS SELECT * FROM t1 WHERE c1 > 20;
--#
-- source: t/explain_dml.test:27
CREATE VIEW v2 AS SELECT t1.* FROM t1 JOIN t2 ON t1.c2=t2.c1;
--#
-- source: t/explain_dml.test:30
EXPLAIN
DELETE LOW_PRIORITY QUICK IGNORE
FROM t1 PARTITION (p1)
WHERE c1 > 0
ORDER BY c2
LIMIT 10;
--#
-- source: t/explain_dml.test:38
EXPLAIN
DELETE LOW_PRIORITY QUICK IGNORE t1 , t2
FROM t1, t2, t3
WHERE t1.c1 > 0;
--#
-- source: t/explain_dml.test:44
EXPLAIN
UPDATE LOW_PRIORITY IGNORE t1
SET c1 = 20
WHERE c1 > 100;
--#
-- source: t/explain_dml.test:50
EXPLAIN
UPDATE LOW_PRIORITY IGNORE t1 LEFT JOIN t2 ON t1.c1 = t2.c1
SET t1.c1 = 20
WHERE t1.c1 > 0;
--#
-- source: t/explain_dml.test:56
EXPLAIN UPDATE v1 SET c2=c1;
--#
-- source: t/explain_dml.test:61
EXPLAIN UPDATE v2 SET c2=c1;
--#
-- source: t/explain_dml.test:120
UPDATE LOW_PRIORITY IGNORE t1 LEFT JOIN t2 ON t1.c1 = t2.c1
SET t1.c1 = 20
WHERE t1.c1 > 0;
--#
-- source: t/explain_for_connection_crash.test:32
SET SESSION explain_json_format_version = 1;
--#
-- source: t/explain_for_connection_crash.test:43
create table t1 (a int, c int) ;
--#
-- source: t/explain_for_connection_crash.test:44
insert into t1 values (1, 2), (2, 3), (2, 4), (3, 5) ;
--#
-- source: t/explain_for_connection_crash.test:45
create table t2 (a int, c int) ;
--#
-- source: t/explain_for_connection_crash.test:46
insert into t2 values (1, 5), (2, 4), (3, 3), (3,3) ;
--#
-- source: t/explain_for_connection_crash.test:52
CREATE TABLE t1 (a VARCHAR(10), FULLTEXT KEY a (a)) ;
--#
-- source: t/explain_for_connection_crash.test:53
INSERT INTO t1 VALUES (1),(2) ;
--#
-- source: t/explain_for_connection_crash.test:54
CREATE TABLE t2 (b INT) ;
--#
-- source: t/explain_for_connection_crash.test:55
INSERT INTO t2 VALUES (1),(2) ;
--#
-- source: t/explain_for_connection_crash.test:58
DROP TABLE t1,t2 ;
--#
-- source: t/explain_json_all.test:6
set optimizer_switch='semijoin=on,materialization=on,firstmatch=on,loosescan=on,index_condition_pushdown=on,mrr=on';
--#
-- source: t/explain_json_all.test:10
set optimizer_switch=default;
--#
-- source: t/explain_json_hypergraph.test:11
CREATE TABLE t1 ( f1 INT PRIMARY KEY );
--#
-- source: t/explain_json_hypergraph.test:12
INSERT INTO t1 VALUES ( 1 );
--#
-- source: t/explain_json_hypergraph.test:13
INSERT INTO t1 VALUES ( 2 );
--#
-- source: t/explain_json_hypergraph.test:14
INSERT INTO t1 VALUES ( 3 );
--#
-- source: t/explain_json_hypergraph.test:18
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE f1 = ( SELECT MIN(f1) FROM t1 AS i WHERE i.f1 > t1.f1 );
--#
-- source: t/explain_json_hypergraph.test:20
EXPLAIN FORMAT=JSON SELECT * FROM t1 WHERE f1 = ( SELECT MIN(f1) FROM t1 AS i WHERE i.f1 > t1.f1 );
--#
-- source: t/explain_json_hypergraph.test:22
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE f1 > ( SELECT f1 FROM t1 LIMIT 1 );
--#
-- source: t/explain_json_hypergraph.test:24
EXPLAIN FORMAT=JSON SELECT * FROM t1 WHERE f1 > ( SELECT f1 FROM t1 LIMIT 1 );
--#
-- source: t/explain_json_hypergraph.test:30
create table t1 ( a int, b int, c int, d int, primary key(a,b));
--#
-- source: t/explain_json_hypergraph.test:31
insert into t1 values
(1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4),
(1,2,5,1), (1,3,1,2), (1,4,2,3),
(2,1,3,4), (2,3,4,5), (2,4,5,1),
(3,1,1,2), (3,2,2,3), (3,4,3,4),
(4,1,4,5), (4,2,5,1), (4,3,1,2);
--#
-- source: t/explain_json_hypergraph.test:38
explain format=TREE select * from t1 where a > 2;
--#
-- source: t/explain_json_hypergraph.test:40
explain format=JSON select * from t1 where a > 2;
--#
-- source: t/explain_json_hypergraph.test:46
set optimizer_switch='firstmatch=off,materialization=off,duplicateweedout=off,loosescan=on';
--#
-- source: t/explain_json_hypergraph.test:47
CREATE TABLE t1 ( i INTEGER, PRIMARY KEY (i) );
--#
-- source: t/explain_json_hypergraph.test:48
CREATE TABLE t2 ( i INTEGER, INDEX i1 (i) );
--#
-- source: t/explain_json_hypergraph.test:49
INSERT INTO t1 VALUES (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: t/explain_json_hypergraph.test:50
INSERT INTO t2 VALUES (1), (2), (3), (4), (5), (6), (7), (8);
--#
-- source: t/explain_json_hypergraph.test:53
EXPLAIN format=TREE SELECT * FROM t1 WHERE t1.i IN (SELECT t2.i FROM t2);
--#
-- source: t/explain_json_hypergraph.test:55
EXPLAIN format=JSON SELECT * FROM t1 WHERE t1.i IN (SELECT t2.i FROM t2);
--#
-- source: t/explain_json_hypergraph.test:57
set optimizer_switch=@old_opt_switch;
--#
-- source: t/explain_json_hypergraph.test:61
CREATE TABLE t1 (col_int INT, pk INT) ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: t/explain_json_hypergraph.test:62
INSERT INTO t1 VALUES (-100,1),(1,6);
--#
-- source: t/explain_json_hypergraph.test:64
CREATE TABLE t2 (
col_int_key INT,
col_varchar VARCHAR(100) NOT NULL DEFAULT "DEFAULT",
pk INT NOT NULL,
PRIMARY KEY (pk),
KEY (col_int_key)
) ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: t/explain_json_hypergraph.test:72
INSERT INTO t2
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<99)
SELECT n, "XXX", n FROM qn;
--#
-- source: t/explain_json_hypergraph.test:78
EXPLAIN FORMAT=TREE SELECT t1.*,t2.* FROM t1 straight_join t2
ON t2.col_int_key = t1.col_int WHERE t2.pk < t1.pk;
--#
-- source: t/explain_json_hypergraph.test:81
EXPLAIN FORMAT=JSON SELECT t1.*,t2.* FROM t1 straight_join t2
ON t2.col_int_key = t1.col_int WHERE t2.pk < t1.pk;
--#
-- source: t/explain_json_hypergraph.test:88
CREATE TABLE t1 (
pk int NOT NULL AUTO_INCREMENT,
col_varchar varchar(1),
col_varchar_key varchar(1),
PRIMARY KEY (pk),
KEY idx_CC_col_varchar_key (col_varchar_key)
);
--#
-- source: t/explain_json_hypergraph.test:95
INSERT INTO t1 VALUES (1,'n','X'),(2,'Y','8'),(3,'R','l');
--#
-- source: t/explain_json_hypergraph.test:98
EXPLAIN FORMAT=TREE SELECT SQL_BIG_RESULT
t1.col_varchar_key AS field1 FROM (t1, t1 as alias1)
WHERE NOT EXISTS( SELECT alias2.col_varchar_key FROM t1 AS alias2
                  WHERE alias2.col_varchar_key >= t1.col_varchar)
GROUP BY field1;
--#
-- source: t/explain_json_hypergraph.test:104
EXPLAIN FORMAT=JSON SELECT SQL_BIG_RESULT
t1.col_varchar_key AS field1 FROM (t1, t1 as alias1)
WHERE NOT EXISTS( SELECT alias2.col_varchar_key FROM t1 AS alias2
                  WHERE alias2.col_varchar_key >= t1.col_varchar)
GROUP BY field1;
--#
-- source: t/explain_json_hypergraph.test:113
explain format=TREE select * from information_schema.engines e WHERE e.ENGINE="MyISAM";
--#
-- source: t/explain_json_hypergraph.test:115
explain format=JSON select * from information_schema.engines e WHERE e.ENGINE="MyISAM";
--#
-- source: t/explain_json_hypergraph.test:119
CREATE TABLE t0 (i0 INTEGER);
--#
-- source: t/explain_json_hypergraph.test:120
INSERT INTO t0 VALUES (0),(1),(2),(3),(4);
--#
-- source: t/explain_json_hypergraph.test:121
CREATE TABLE t1 (f1 INTEGER, f2 INTEGER, f3 INTEGER,
KEY(f1), KEY(f1,f2), KEY(f3));
--#
-- source: t/explain_json_hypergraph.test:123
INSERT INTO t1
SELECT i0, i0 + 10*i0,
i0 + 10*i0 + 100*i0
FROM t0 AS a0;
--#
-- source: t/explain_json_hypergraph.test:131
INSERT INTO t1 VALUES (NULL, 1, 2);
--#
-- source: t/explain_json_hypergraph.test:132
INSERT INTO t1 VALUES (NULL, 1, 3);
--#
-- source: t/explain_json_hypergraph.test:133
ANALYZE TABLE t0, t1;
--#
-- source: t/explain_json_hypergraph.test:135
set sql_mode="";
--#
-- source: t/explain_json_hypergraph.test:137
EXPLAIN FORMAT=TREE SELECT * FROM
    (SELECT SQL_BIG_RESULT f1, SUM(f2) OVER() FROM t1 GROUP BY f1) as dt
    WHERE f1 > 2;
--#
-- source: t/explain_json_hypergraph.test:141
EXPLAIN FORMAT=JSON SELECT * FROM
    (SELECT SQL_BIG_RESULT f1, SUM(f2) OVER() FROM t1 GROUP BY f1) as dt
    WHERE f1 > 2;
--#
-- source: t/explain_json_hypergraph.test:156
drop table t0, t1;
--#
-- source: t/explain_json_hypergraph.test:159
CREATE TABLE t1 (a INT NOT NULL, b CHAR(3) NOT NULL, PRIMARY KEY (a));
--#
-- source: t/explain_json_hypergraph.test:160
INSERT INTO t1 VALUES (1,'ABC'), (2,'EFG'), (3,'HIJ');
--#
-- source: t/explain_json_hypergraph.test:161
CREATE TABLE t2 (a INT NOT NULL,b CHAR(3) NOT NULL,PRIMARY KEY (a, b));
--#
-- source: t/explain_json_hypergraph.test:162
INSERT INTO t2 VALUES (1,'a'),(1,'b'),(3,'F');
--#
-- source: t/explain_json_hypergraph.test:168
EXPLAIN FORMAT=JSON SELECT t1.a, GROUP_CONCAT(t2.b) AS b FROM t1 LEFT JOIN t2 ON t1.a=t2.a GROUP BY t1.a ORDER BY t1.b;
--#
-- source: t/explain_json_hypergraph.test:174
CREATE TABLE t1 (a INTEGER NOT NULL);
--#
-- source: t/explain_json_hypergraph.test:178
EXPLAIN FORMAT=TREE SELECT * FROM t1 AS a LEFT JOIN t1 AS b ON FALSE
  LEFT JOIN t1 AS c ON b.a=c.a;
--#
-- source: t/explain_json_hypergraph.test:181
EXPLAIN FORMAT=JSON SELECT * FROM t1 AS a LEFT JOIN t1 AS b ON FALSE
  LEFT JOIN t1 AS c ON b.a=c.a;
--#
-- source: t/explain_json_hypergraph.test:190
CREATE TABLE t (a INT);
--#
-- source: t/explain_json_hypergraph.test:196
SELECT JSON_UNQUOTE(JSON_EXTRACT(@var, '$.query')) AS query;
--#
-- source: t/explain_json_hypergraph.test:207
SELECT * FROM t1 x1 JOIN t1 x2 ON x2.a=
  (SELECT MIN(x3.a) FROM t1 x3 WHERE x1.a=x3.a);
--#
-- source: t/explain_json_hypergraph.test:217
SELECT * FROM t1 x1 JOIN t1 x2 ON x2.a<
  (SELECT MIN(x3.a) FROM t1 x3 WHERE x1.a=x3.a);
--#
-- source: t/explain_json_hypergraph.test:232
CREATE TABLE t1 (a INT PRIMARY KEY, b INT);
--#
-- source: t/explain_json_hypergraph.test:237
SELECT LAST_VALUE((SELECT x1.a FROM t1))
OVER (PARTITION BY b) FROM t1 x1;
--#
-- source: t/explain_json_hypergraph.test:253
CREATE TABLE t (i INT);
--#
-- source: t/explain_json_hypergraph.test:254
INSERT INTO t VALUES (1), (2), (3);
--#
-- source: t/explain_json_hypergraph.test:259
EXPLAIN FORMAT=JSON INSERT INTO t VALUES (4), (5), (6);
--#
-- source: t/explain_json_hypergraph.test:261
EXPLAIN FORMAT=JSON REPLACE INTO t VALUES (7), (8), (9);
--#
-- source: t/explain_json_hypergraph.test:269
CREATE TABLE t1 (i1 INT PRIMARY KEY, i2 INT);
--#
-- source: t/explain_json_hypergraph.test:270
CREATE TABLE t2 (i3 INT, i4 INT);
--#
-- source: t/explain_json_hypergraph.test:271
INSERT INTO t1 VALUES (1,2), (2,3), (3,4);
--#
-- source: t/explain_json_hypergraph.test:272
INSERT INTO t2 SELECT i2, i1 FROM t1;
--#
-- source: t/explain_json_hypergraph.test:276
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'select';
--#
-- source: t/explain_json_hypergraph.test:278
SET @v1 = NULL;
--#
-- source: t/explain_json_hypergraph.test:286
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'insert';
--#
-- source: t/explain_json_hypergraph.test:296
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'update';
--#
-- source: t/explain_json_hypergraph.test:301
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'replace';
--#
-- source: t/explain_json_hypergraph.test:306
SELECT JSON_EXTRACT(@v1, '$.query_type') = 'delete';
--#
-- source: t/explain_json_hypergraph.test:319
SET @v1=NULL;
--#
-- source: t/explain_json_hypergraph.test:325
SET @saved_optimizer_switch = @@optimizer_switch;
--#
-- source: t/explain_json_hypergraph.test:328
SET optimizer_switch="hypergraph_optimizer=OFF";
--#
-- source: t/explain_json_hypergraph.test:332
SELECT JSON_CONTAINS_PATH(@v1, 'one', '$.query_type') AS using_hypergraph;
--#
-- source: t/explain_json_hypergraph.test:337
SET optimizer_switch="hypergraph_optimizer=ON";
--#
-- source: t/explain_json_hypergraph.test:347
SET optimizer_switch = @saved_optimizer_switch;
--#
-- source: t/explain_json_hypergraph.test:355
CREATE TABLE t(pk1 INT NOT NULL,
               pk2 INT NOT NULL,
               f1 INT,
               f2 INT,
               PRIMARY KEY (pk1, pk2),
               KEY k(f1));
--#
-- source: t/explain_json_hypergraph.test:362
INSERT INTO t(pk1, pk2, f1) VALUES (1, 1, 1), (1, 2, 2), (1, 3, 3), (1, 4, 4),
  (1, 5, 5), (1, 6, 6), (1, 7, 7), (1, 8, 8), (1, 9, 9), (1, 10, 10);
--#
-- source: t/explain_json_hypergraph.test:364
INSERT INTO t(pk1, pk2, f1) SELECT 2, pk2, f1 FROM t;
--#
-- source: t/explain_json_hypergraph.test:383
CREATE TABLE t (pk INT PRIMARY KEY AUTO_INCREMENT, i INT DEFAULT NULL, INDEX idx(i));
--#
-- source: t/explain_json_hypergraph.test:384
INSERT INTO t(i)
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<19)
SELECT 19 - n FROM qn;
--#
-- source: t/explain_json_hypergraph.test:388
INSERT INTO t(i) VALUES (NULL);
--#
-- source: t/explain_json_hypergraph.test:407
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  = "const"
  AS index_lookup_references_const
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'index_lookup')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_hypergraph.test:423
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  = "func"
  AS index_lookup_references_func
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'index_lookup')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_hypergraph.test:441
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  IN ("test.t1.pk", "test.t2.pk")
  AS index_lookup_references_column
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'index_lookup')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_hypergraph.test:457
CREATE TABLE t (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) ENGINE = InnoDB charset utf8mb4;
--#
-- source: t/explain_json_hypergraph.test:458
INSERT INTO t VALUES  ('This is a sample text', 'I made up for this test.'),
                      ('We want to show that fulltext', 'search references a constant in the "lookup_condition".'),
                      ('In this test the EXPLAIN output', 'should contain a field called "lookup_references".'),
                      ('"lookup_references" should be an array.', 'That array should contain an element that is "const".'),
                      ('Function MATCH ... AGAINST()','is used to do a fulltext search.'),
                      ('Fulltext search in MySQL', 'are confusing.');
--#
-- source: t/explain_json_hypergraph.test:468
SELECT JSON_EXTRACT(@v1,
  CONCAT(
    SUBSTRING_INDEX(index_access_type_path, '.',
      CHAR_LENGTH(index_access_type_path)
        -
      CHAR_LENGTH(REPLACE(index_access_type_path, '.', ''))),
    '.lookup_references[0]'))
  = "const"
  AS fulltext_search_references_const
FROM (SELECT JSON_UNQUOTE(JSON_SEARCH(@v1, 'one', 'full_text_search')) AS index_access_type_path) AS t;
--#
-- source: t/explain_json_none.test:13
set optimizer_switch='materialization=off';
--#
-- source: t/explain_json_none.test:17
set optimizer_switch='index_condition_pushdown=off';
--#
-- source: t/explain_json_none.test:21
set optimizer_switch='mrr=off';
--#
-- source: t/explain_other.test:18
CREATE DATABASE mysqltest1;
--#
-- source: t/explain_other.test:108
PREPARE stmt FROM 'EXPLAIN FOR CONNECTION 1';
--#
-- source: t/explain_other.test:112
PREPARE stmt FROM 'SELECT * FROM t1';
--#
-- source: t/explain_other.test:119
CREATE PROCEDURE proc6369()
  EXPLAIN FOR CONNECTION 1;
--#
-- source: t/explain_other.test:123
CREATE PROCEDURE proc6369()
  SELECT * FROM t1;
--#
-- source: t/explain_other.test:129
DROP PROCEDURE proc6369;
--#
-- source: t/explain_other.test:141
EXPLAIN FOR CONNECTION 11111111;
--#
-- source: t/explain_other.test:205
CREATE TABLE t2 (f2 int);
--#
-- source: t/explain_other.test:213
CREATE VIEW v1 AS SELECT t1.f1 FROM t1 JOIN t1 tt on t1.f1=tt.f1;
--#
-- source: t/explain_other.test:253
(SELECT * FROM t1 LIMIT 1);
--#
-- source: t/explain_other.test:265
set @optimizer_switch_saved= @@optimizer_switch;
--#
-- source: t/explain_other.test:274
set optimizer_switch= @optimizer_switch_saved;
--#
-- source: t/explain_other.test:300
ROW(f1,f1) >= ROW('1', (SELECT 1 FROM t1 WHERE f1 > 1234));
--#
-- source: t/explain_other.test:304
CREATE TABLE t3 (pk INT PRIMARY KEY);
--#
-- source: t/explain_other.test:305
INSERT INTO t3 SELECT DISTINCT * FROM t1;
--#
-- source: t/explain_other.test:314
CREATE USER 'privtest'@'localhost';
--#
-- source: t/explain_other.test:315
GRANT SUPER ON *.* TO 'privtest'@'localhost';
--#
-- source: t/explain_other.test:316
GRANT SELECT ON mysqltest1.t2 TO 'privtest'@'localhost';
--#
-- source: t/explain_other.test:318
GRANT SELECT,INSERT,UPDATE ON mysqltest1.v2 TO 'privtest'@'localhost';
--#
-- source: t/explain_other.test:330
SELECT f2 FROM v2;
--#
-- source: t/explain_other.test:341
UPDATE v2 SET f2=1;
--#
-- source: t/explain_other.test:347
INSERT INTO v2 VALUES(1);
--#
-- source: t/explain_other.test:353
INSERT INTO v2 SELECT 3 FROM t2;
--#
-- source: t/explain_other.test:361
EXPLAIN SELECT f2 FROM v2;
--#
-- source: t/explain_other.test:365
DROP USER 'privtest'@localhost;
--#
-- source: t/explain_other.test:379
CREATE TABLE h2 (
pk int(11) NOT NULL AUTO_INCREMENT,
PRIMARY KEY (pk)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
--#
-- source: t/explain_other.test:384
insert into h2 values (1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_other.test:386
ANALYZE TABLE h2;
--#
-- source: t/explain_other.test:388
CREATE TABLE aa3 (
  col_int_key int(11) DEFAULT NULL,
  KEY col_int_key (col_int_key)
 ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/explain_other.test:400
DROP TABLE h2, aa3;
--#
-- source: t/explain_other.test:406
CREATE TABLE t1 (
  pk int(11),
  col_int_key int(11) DEFAULT NULL,
  KEY col_int_key (col_int_key)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/explain_other.test:413
INSERT INTO t1 VALUES (6,NULL);
--#
-- source: t/explain_other.test:414
INSERT INTO t1 VALUES (8,-1131610112);
--#
-- source: t/explain_other.test:415
INSERT INTO t1 VALUES (2,-1009057792);
--#
-- source: t/explain_other.test:416
INSERT INTO t1 VALUES (-1220345856,1);
--#
-- source: t/explain_other.test:417
INSERT INTO t1 VALUES (NULL,-185204736);
--#
-- source: t/explain_other.test:427
CREATE TABLE tbl1 (
  login int(11) NOT NULL,
  numb decimal(15,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (login),
  KEY numb (numb)
)  ;
--#
-- source: t/explain_other.test:434
CREATE TABLE tbl2 (
  login int(11) NOT NULL,
  cmd tinyint(4) NOT NULL,
  nump decimal(15,2) NOT NULL DEFAULT '0.00',
  KEY cmd (cmd),
  KEY login (login)
) ;
--#
-- source: t/explain_other.test:442
insert into tbl1 (login) values(1),(2);
--#
-- source: t/explain_other.test:443
insert ignore into tbl2 (login) values(1),(2);
--#
-- source: t/explain_other.test:447
ANALYZE TABLE tbl1, tbl2;
--#
-- source: t/explain_other.test:453
SELECT 
  t1.login AS tlogin, 
  numb - 
  IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0) -
  IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0) as sp
FROM tbl1 t1, tbl2 t2 
WHERE t1.login=t2.login 
GROUP BY t1.login 
ORDER BY numb - IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0)
              - IFNULL((SELECT sum(nump) FROM tbl2 WHERE login=t1.login), 0)
;
--#
-- source: t/explain_other.test:483
create table t2(a binary(10), key(a)) engine=innodb;
--#
-- source: t/explain_other.test:485
insert into t1 values('1'),('2'),('3'),('4');
--#
-- source: t/explain_other.test:486
insert into t2 values('1'),('2'),('s');
--#
-- source: t/explain_other.test:497
SET DEBUG_SYNC= 'quick_not_created SIGNAL ready_for_explain WAIT_FOR explained';
--#
-- source: t/explain_other.test:502
SET DEBUG_SYNC= 'now WAIT_FOR ready_for_explain';
--#
-- source: t/explain_other.test:503
SET DEBUG_SYNC= 'after_explain_other SIGNAL explained';
--#
-- source: t/explain_other.test:518
SET DEBUG_SYNC= 'quick_created_before_mutex SIGNAL ready_for_explain WAIT_FOR explained';
--#
-- source: t/explain_other.test:539
SET DEBUG_SYNC= 'quick_droped_after_mutex SIGNAL ready_for_explain WAIT_FOR explained';
--#
-- source: t/explain_other.test:565
insert into t1 values(1),(2);
--#
-- source: t/explain_tree.test:8
set optimizer_switch='batched_key_access=off,block_nested_loop=off,mrr_cost_based=off';
--#
-- source: t/explain_tree.test:15
CREATE TABLE t1 ( f1 INT );
--#
-- source: t/explain_tree.test:21
EXPLAIN FORMAT=tree SELECT * FROM t1;
--#
-- source: t/explain_tree.test:26
CREATE TABLE t2 ( f1 INT );
--#
-- source: t/explain_tree.test:28
EXPLAIN FORMAT=tree INSERT INTO t2 SELECT * FROM t1;
--#
-- source: t/explain_tree.test:33
CREATE TABLE t2 ( f2 INT );
--#
-- source: t/explain_tree.test:35
EXPLAIN FORMAT=tree UPDATE t1, t2 SET f1=f1+2, f2=f2+1 WHERE f1 = f2;
--#
-- source: t/explain_tree.test:42
EXPLAIN FORMAT=tree DELETE t1, t2 FROM t1, t2;
--#
-- source: t/explain_tree.test:52
EXPLAIN FORMAT=tree SELECT f1, (SELECT MIN(f1) FROM t1 i WHERE i.f1 > t1.f1) < 3 FROM t1;
--#
-- source: t/explain_tree.test:62
EXPLAIN FORMAT=tree SELECT * FROM t1 ORDER BY f1 DESC;
--#
-- source: t/explain_tree.test:66
CREATE TABLE t1 ( f1 INT, INDEX ( f1 ) );
--#
-- source: t/explain_tree.test:72
EXPLAIN FORMAT=tree SELECT SUM(f1) FROM t1;
--#
-- source: t/explain_tree.test:74
EXPLAIN FORMAT=tree SELECT f1 FROM t1 GROUP BY f1;
--#
-- source: t/explain_tree.test:76
EXPLAIN FORMAT=tree SELECT f1,COUNT(*) FROM t1 GROUP BY f1;
--#
-- source: t/explain_tree.test:78
EXPLAIN FORMAT=tree SELECT f1,COUNT(*) FROM t1 GROUP BY f1 WITH ROLLUP;
--#
-- source: t/explain_tree.test:88
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE f1=2;
--#
-- source: t/explain_tree.test:96
CREATE TABLE t2 ( f1 INT PRIMARY KEY );
--#
-- source: t/explain_tree.test:100
EXPLAIN FORMAT=tree SELECT * FROM t1 LEFT JOIN t2 ON t1.f1 = t2.f1 + 2 AND t2.f1 = 3;
--#
-- source: t/explain_tree.test:111
EXPLAIN FORMAT=tree SELECT * FROM t1 LEFT JOIN t2 USING (f1) WHERE t1.f1=2;
--#
-- source: t/explain_tree.test:118
CREATE TABLE t3 ( a INT, b INT );
--#
-- source: t/explain_tree.test:120
INSERT INTO t2 VALUES ( 3 );
--#
-- source: t/explain_tree.test:121
INSERT INTO t3 VALUES ( 2, 0 );
--#
-- source: t/explain_tree.test:124
EXPLAIN FORMAT=tree SELECT * FROM t1 LEFT JOIN ( t2 LEFT JOIN t3 USING (a) ) ON t3.b IS NULL;
--#
-- source: t/explain_tree.test:135
EXPLAIN FORMAT=tree SELECT * FROM t1 LEFT JOIN t2 USING (f1) WHERE t2.f1 IS NULL;
--#
-- source: t/explain_tree.test:140
CREATE TABLE t2 (a INT, c INT, KEY(a));
--#
-- source: t/explain_tree.test:142
INSERT INTO t2 VALUES (1, 1), (1, 2), (1, 3), (1, 4), (1, 5),
(2, 1), (2, 2), (2, 3), (2, 4), (2, 5),
(3, 1), (3, 2), (3, 3), (3, 4), (3, 5),
(4, 1), (4, 2), (4, 3), (4, 4), (4, 5);
--#
-- source: t/explain_tree.test:149
EXPLAIN FORMAT=tree SELECT DISTINCT b FROM t1 LEFT JOIN t2 USING(a) WHERE c <= 3;
--#
-- source: t/explain_tree.test:164
CREATE TABLE t1 ( a LONGBLOB, b INT );
--#
-- source: t/explain_tree.test:165
INSERT INTO t1 VALUES ('a', 0);
--#
-- source: t/explain_tree.test:168
EXPLAIN FORMAT=tree SELECT 0 AS foo FROM t1 WHERE 0 = (SELECT group_concat(b) FROM t1 t GROUP BY t1.a) ;
--#
-- source: t/explain_tree.test:173
CREATE TABLE t1 (a text, b varchar(10));
--#
-- source: t/explain_tree.test:174
INSERT INTO t1 VALUES (repeat('1', 1300),'one'), (repeat('1', 1300),'two');
--#
-- source: t/explain_tree.test:177
EXPLAIN FORMAT=tree SELECT SUBSTRING(a,1,10), LENGTH(a) FROM t1 GROUP BY a;
--#
-- source: t/explain_tree.test:181
CREATE TABLE t1 ( f1 VARCHAR(100) );
--#
-- source: t/explain_tree.test:182
INSERT INTO t1 VALUES ('abc');
--#
-- source: t/explain_tree.test:184
INSERT INTO t1 VALUES ('def');
--#
-- source: t/explain_tree.test:186
INSERT INTO t1 VALUES ('ghi');
--#
-- source: t/explain_tree.test:189
EXPLAIN FORMAT=tree SELECT DISTINCT f1 FROM t1 LIMIT 2;
--#
-- source: t/explain_tree.test:193
CREATE TABLE t1 (a int PRIMARY KEY);
--#
-- source: t/explain_tree.test:194
INSERT INTO t1 values (1), (2);
--#
-- source: t/explain_tree.test:197
EXPLAIN FORMAT=tree INSERT INTO t1 SELECT a + 2 FROM t1 LIMIT 1;
--#
-- source: t/explain_tree.test:208
EXPLAIN FORMAT=tree SELECT DISTINCT (COUNT(DISTINCT b) + 1) AS c FROM t1 GROUP BY a;
--#
-- source: t/explain_tree.test:218
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE f1 = ( SELECT MIN(f1) FROM t1 AS i WHERE i.f1 > t1.f1 );
--#
-- source: t/explain_tree.test:220
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE f1 > ( SELECT f1 FROM t1 LIMIT 1 );
--#
-- source: t/explain_tree.test:230
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE f1 = ( SELECT ( SELECT MIN(f1) FROM t1 AS ii WHERE ii.f1 > t1.f1 ) > i.f1 FROM t1 AS i ) ;
--#
-- source: t/explain_tree.test:241
EXPLAIN FORMAT=tree SELECT ( SELECT ( SELECT ( SELECT MIN(f1) FROM t1 i WHERE i.f1 > t1.f1 ) + 1 ) + 1 ) FROM t1;
--#
-- source: t/explain_tree.test:251
EXPLAIN FORMAT=tree SELECT ( SELECT f1 FROM t1 AS inner_t1 WHERE inner_t1.f1 > t1.f1 LIMIT 1 ) AS tmp1 FROM t1 ORDER BY tmp1;
--#
-- source: t/explain_tree.test:261
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE a > 3 ORDER BY b;
--#
-- source: t/explain_tree.test:266
EXPLAIN INSERT INTO t1 VALUES (10);
--#
-- source: t/explain_tree.test:268
EXPLAIN FORMAT=tree INSERT INTO t1 VALUES (10);
--#
-- source: t/explain_tree.test:271
EXPLAIN FORMAT=tree REPLACE INTO t1 VALUES (10);
--#
-- source: t/explain_tree.test:281
EXPLAIN FORMAT=tree SELECT * FROM t1 ORDER BY b LIMIT 3;
--#
-- source: t/explain_tree.test:300
CREATE TABLE t4 ( a INTEGER );
--#
-- source: t/explain_tree.test:320
EXPLAIN format=tree WITH my_cte AS ( SELECT * FROM t1 LIMIT 3 ) SELECT * FROM my_cte, t2;
--#
-- source: t/explain_tree.test:325
CREATE TABLE t1 (i INTEGER);
--#
-- source: t/explain_tree.test:326
CREATE TABLE t2 (i INTEGER);
--#
-- source: t/explain_tree.test:328
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE (t1.i) IN (SELECT t2.i FROM t2);
--#
-- source: t/explain_tree.test:332
CREATE TABLE t1 (pk INTEGER PRIMARY KEY, i INTEGER);
--#
-- source: t/explain_tree.test:333
CREATE TABLE t2 (pk INTEGER PRIMARY KEY, i INTEGER);
--#
-- source: t/explain_tree.test:334
CREATE TABLE t3 (i INTEGER);
--#
-- source: t/explain_tree.test:335
CREATE TABLE t4 (i INTEGER);
--#
-- source: t/explain_tree.test:336
INSERT INTO t1 VALUES (2, 3);
--#
-- source: t/explain_tree.test:337
INSERT INTO t2 VALUES (4, 5);
--#
-- source: t/explain_tree.test:340
EXPLAIN FORMAT=tree SELECT * FROM t1,t2 WHERE (t1.i) IN (SELECT t3.i FROM t3,t4) AND t1.pk = 2 AND t2.pk = 4;
--#
-- source: t/explain_tree.test:346
CREATE TABLE t3 (i INTEGER, j INTEGER);
--#
-- source: t/explain_tree.test:348
EXPLAIN FORMAT=tree SELECT * FROM t1 WHERE t1.i IN ( SELECT i FROM t2 LEFT JOIN t3 USING (i) WHERE t3.j = 1234 OR t3.j IS NULL );
--#
-- source: t/explain_tree.test:354
set optimizer_switch='firstmatch=off';
--#
-- source: t/explain_tree.test:355
CREATE TABLE t1 ( a INTEGER, b INTEGER );
--#
-- source: t/explain_tree.test:356
INSERT INTO t1 VALUES (1,1), (2,2), (3,3);
--#
-- source: t/explain_tree.test:366
CREATE TABLE t1 ( a INTEGER NOT NULL, b INTEGER NOT NULL );
--#
-- source: t/explain_tree.test:370
EXPLAIN FORMAT=tree SELECT a FROM t1 WHERE a NOT IN ( SELECT b FROM t1 WHERE b > 2 );
--#
-- source: t/explain_tree.test:389
set optimizer_switch='firstmatch=off,materialization=off,loosescan=off';
--#
-- source: t/explain_tree.test:390
CREATE TABLE t1 ( i INTEGER );
--#
-- source: t/explain_tree.test:391
CREATE TABLE t2 ( i INTEGER );
--#
-- source: t/explain_tree.test:412
INSERT INTO t2 VALUES (1), (2), (3), (4);
--#
-- source: t/explain_tree.test:425
INSERT INTO t1 VALUES (2), (3), (4), (5);
--#
-- source: t/explain_tree.test:429
EXPLAIN format=tree SELECT * FROM t1 WHERE t1.i IN (SELECT t2.i FROM t2);
--#
-- source: t/explain_tree.test:444
CREATE TABLE t2 (col_int INTEGER);
--#
-- source: t/explain_tree.test:455
CREATE TABLE t1 (a INTEGER, b INTEGER, PRIMARY KEY ( a ));
--#
-- source: t/explain_tree.test:456
INSERT INTO t1 VALUES (1,3), (2,4), (3,5);
--#
-- source: t/explain_tree.test:459
EXPLAIN ANALYZE SELECT * FROM t1 AS a JOIN t1 AS b ON a.a=b.b ORDER BY a.b+b.a LIMIT 3;
--#
-- source: t/explain_tree.test:463
EXPLAIN ANALYZE SELECT * FROM t1 AS a, t1 AS b WHERE a.b=500;
--#
-- source: t/explain_tree.test:485
EXPLAIN FORMAT=tree SELECT * FROM INFORMATION_SCHEMA.ENGINES;
--#
-- source: t/explain_tree.test:492
EXPLAIN FORMAT=tree SELECT * FROM t1, ( SELECT f1 FROM t1 UNION SELECT f1 + 10 FROM t1 ) d1;
--#
-- source: t/explain_tree.test:494
EXPLAIN FORMAT=tree SELECT * FROM t1, ( SELECT f1 FROM t1 UNION ALL SELECT f1 + 10 FROM t1 ) d1;
--#
-- source: t/explain_tree.test:502
INSERT INTO t1 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_tree.test:505
EXPLAIN ANALYZE SELECT f1, ( SELECT COUNT(*) FROM t1 AS inner_t1 WHERE inner_t1.f1 < t1.f1 ) FROM t1;
--#
-- source: t/explain_tree.test:512
CREATE TABLE t1(a INT, b INT);
--#
-- source: t/explain_tree.test:513
CREATE TABLE t2(a INT, b INT);
--#
-- source: t/explain_tree.test:517
EXPLAIN FORMAT=TREE UPDATE t1,t2 SET t1.a=1,t2.b=1;
--#
-- source: t/explain_tree.test:519
EXPLAIN FORMAT=TREE UPDATE t1,t2 SET t1.a=1,t2.b=1 WHERE t2.a=t1.a;
--#
-- source: t/explain_tree.test:532
EXPLAIN ANALYZE SELECT COUNT(*) FROM t1;
--#
-- source: t/explain_tree.test:541
EXPLAIN FORMAT=tree SELECT (1 IN (SELECT 1 FROM t1)) WHERE FALSE;
--#
-- source: t/explain_tree.test:552
INSERT INTO t1 VALUES (1), (2), (3), (4), (5);
--#
-- source: t/explain_tree.test:555
EXPLAIN ANALYZE SELECT * FROM t1 LEFT JOIN ( SELECT * FROM t1 ORDER BY t1.a LIMIT 3 ) d1 ON TRUE;
--#
-- source: t/explain_tree.test:577
EXPLAIN FORMAT=tree
  (SELECT 1 FROM t1)
  UNION ALL
  SELECT 1 IN (SELECT 1 FROM t1) FROM t1 WHERE 1=2;
--#
-- source: t/explain_tree.test:589
CREATE TABLE t1 (pk INTEGER NOT NULL, a INTEGER, b INTEGER, KEY (a), KEY (b), PRIMARY KEY (pk));
--#
-- source: t/explain_tree.test:593
EXPLAIN FORMAT=tree
  SELECT * FROM t1 WHERE a IN (2,4,6,8,10);
--#
-- source: t/explain_tree.test:598
EXPLAIN FORMAT=tree
  SELECT * FROM t1 WHERE a IN (2,4,6,8,10) ORDER BY a DESC;
--#
-- source: t/explain_tree.test:607
EXPLAIN ANALYZE
  SELECT   * FROM t1 WHERE pk > 1 OR a > 2 OR b > 3;
--#
-- source: t/explain_tree.test:616
CREATE TABLE t1 (a INTEGER, b INTEGER, c INTEGER, d INTEGER, e INTEGER, KEY idx1 (a,b,c,d,e));
--#
-- source: t/explain_tree.test:620
EXPLAIN FORMAT=tree
  SELECT   * FROM t1 WHERE a IN (2,4,6,8,10) AND b=5 AND e BETWEEN 100 AND 200;
--#
-- source: t/explain_tree.test:633
CREATE TABLE t(a VARCHAR(10) COLLATE utf8mb4_0900_bin, KEY (a));
--#
-- source: t/explain_tree.test:634
INSERT INTO t VALUES ('abc'), ('def'), ('ghi');
--#
-- source: t/explain_tree.test:637
EXPLAIN FORMAT=tree SELECT * FROM t WHERE a > 'abc' AND a < 'ghi';
--#
-- source: t/explain_tree.test:640
EXPLAIN FORMAT=tree
SELECT * FROM t WHERE a > 'abc''def' AND a < CONCAT('z', UNHEX('090A1A5C0D'));
--#
-- source: t/explain_tree.test:650
CREATE TABLE t(x INTEGER);
--#
-- source: t/explain_tree.test:654
EXPLAIN FORMAT=TREE DELETE t FROM t WHERE 0=1;
--#
-- source: t/explain_tree.test:658
EXPLAIN ANALYZE DELETE t1 FROM t t1, t t2 WHERE t1.x = t2.x + 1;
--#
-- source: t/explain_tree.test:671
CREATE TABLE t(x INTEGER, y INTEGER);
--#
-- source: t/explain_tree.test:672
INSERT INTO t VALUES (1, 2), (2, 3), (3, 4);
--#
-- source: t/explain_tree.test:677
EXPLAIN ANALYZE UPDATE t t1, t t2 SET t1.x = t2.y WHERE t1.x = t2.x;
--#
-- source: t/explain_tree.test:696
EXPLAIN ANALYZE
WITH tx AS (SELECT FLOOR(5*RAND(0)) i1 FROM t1 j1 JOIN t1 j2 ON j1.b=j2.a)
(SELECT 1 FROM t1 d1 JOIN t1 d2 ON d1.a=10*d2.a JOIN tx ON d2.b=i1) UNION
SELECT 2 FROM tx;
--#
-- source: t/explain_tree.test:703
EXPLAIN FORMAT=TREE
WITH tx AS (SELECT FLOOR(5*RAND(0)) i1 FROM t1 j1 JOIN t1 j2 ON j1.b=j2.a)
(SELECT 1 FROM t1 d1 JOIN t1 d2 ON d1.a=-d2.a JOIN tx ON d2.b=i1) UNION
SELECT 2 FROM tx;
--#
-- source: t/explain_tree.test:710
EXPLAIN ANALYZE
WITH tx AS (SELECT FLOOR(5*RAND(0)) i1 FROM t1 j1 JOIN t1 j2 ON j1.b=j2.a)
SELECT 2 FROM tx UNION
(SELECT 1 FROM t1 d1 JOIN t1 d2 ON d1.a=-d2.a JOIN tx ON d2.b=i1);
--#
-- source: t/explain_tree.test:717
EXPLAIN ANALYZE
WITH tx AS (SELECT FLOOR(5*RAND(0)) i1 FROM t1 j1 JOIN t1 j2 ON j1.b=j2.a)
SELECT 2 FROM tx UNION
(SELECT 1 FROM t1 d1 JOIN t1 d2 ON d1.a=d2.a JOIN tx ON d2.b=i1);
--#
-- source: t/explain_tree.test:724
EXPLAIN ANALYZE
WITH tx AS (SELECT FLOOR(5*RAND(0)) i1 FROM t1 j1 JOIN t1 j2 ON j1.b=j2.a)
(SELECT 1 FROM t1 d1 JOIN t1 d2 ON d1.a=10*d2.a JOIN tx ON d2.b=i1) UNION
(SELECT 1 FROM t1 d1 JOIN t1 d2 ON d1.a=-d2.a JOIN tx ON d2.b=i1);
--#
-- source: t/explain_tree.test:731
EXPLAIN ANALYZE
WITH x1 AS (SELECT MAX(a) AS m1 FROM t1 GROUP BY b)
SELECT * FROM x1 y1 WHERE
  y1.m1 = (SELECT MAX(m1) FROM x1) AND ABS(y1.m1) = (SELECT MIN(m1) FROM x1);
--#
-- source: t/explain_tree.test:741
EXPLAIN ANALYZE
WITH x1 AS (SELECT MAX(a) AS m1 FROM t1 GROUP BY b)
SELECT * FROM t1 y1 LEFT JOIN t1 y2 ON y1.a=-y2.a
WHERE y1.b+y2.b = (SELECT MAX(m1) FROM x1);
--#
-- source: t/explain_tree.test:754
CREATE TABLE t1(i INT, j INT);
--#
-- source: t/explain_tree.test:755
INSERT INTO t1 VALUES (0,0),(0,1),(0,2),(1,0),(1,1),(1,2),(2,0),(2,1),(2,2);
--#
-- source: t/explain_tree.test:761
EXPLAIN ANALYZE INSERT INTO t1 SELECT 4, SUM(i) k1 FROM t1 GROUP BY j LIMIT 2;
--#
-- source: t/explain_tree.test:766
EXPLAIN ANALYZE WITH cte AS (SELECT SUM(i) k1 FROM t1 GROUP BY j)
SELECT * FROM cte LIMIT 2;
--#
-- source: t/explain_tree.test:776
CREATE TABLE t(
  x INT,
  y INT DEFAULT (x),
  z VARCHAR(128) DEFAULT (REPEAT('z', 128)), KEY (x));
--#
-- source: t/explain_tree.test:780
INSERT INTO t(x) VALUES (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: t/explain_tree.test:781
INSERT INTO t SELECT * FROM t;
--#
-- source: t/explain_tree.test:788
EXPLAIN FORMAT=TREE SELECT 1 FROM t;
--#
-- source: t/explain_tree.test:790
EXPLAIN ANALYZE SELECT 1 FROM t;
--#
-- source: t/explain_tree.test:793
EXPLAIN FORMAT=TREE SELECT 1 FROM t WHERE x = 4;
--#
-- source: t/explain_tree.test:795
EXPLAIN ANALYZE SELECT 1 FROM t WHERE x = 4;
--#
-- source: t/explain_tree.test:798
EXPLAIN FORMAT=TREE SELECT 1 FROM t WHERE x > 4;
--#
-- source: t/explain_tree.test:800
EXPLAIN ANALYZE SELECT 1 FROM t WHERE x > 4;
--#
-- source: t/explain_tree.test:803
EXPLAIN FORMAT=TREE SELECT x FROM t ORDER BY MOD(x, 2);
--#
-- source: t/explain_tree.test:805
EXPLAIN ANALYZE SELECT x FROM t ORDER BY MOD(x, 2);
--#
-- source: t/explain_tree.test:808
EXPLAIN FORMAT=TREE SELECT t1.x FROM t t1, t t2 WHERE t1.x < t2.y;
--#
-- source: t/explain_tree.test:810
EXPLAIN ANALYZE SELECT t1.x FROM t t1, t t2 WHERE t1.x < t2.y;
--#
-- source: t/explain_tree.test:824
EXPLAIN FORMAT=TREE
SELECT * FROM t1 x1 JOIN t1 x2 ON x2.a=
(SELECT MIN(x3.a) FROM t1 x3 WHERE x1.a=x3.a);
--#
-- source: t/explain_tree.test:829
EXPLAIN FORMAT=TREE
SELECT * FROM t1 x1 LEFT JOIN t1 x2 ON x2.a<
(SELECT MIN(x3.a) FROM t1 x3 WHERE x1.a=x3.a);
--#
-- source: t/explain_tree.test:844
EXPLAIN FORMAT=TREE SELECT LAST_VALUE((SELECT x1.a FROM t1))
OVER (PARTITION BY b) FROM t1 x1;
--#
-- source: t/explain_tree.test:854
CREATE TABLE t(a INTEGER,b INTEGER);
--#
-- source: t/explain_tree.test:855
INSERT INTO t VALUES(1,2),(2,3);
--#
-- source: t/explain_tree.test:864
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS first_match,
JSON_SEARCH(@var, 'one', '%FirstMatch%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_firstmatch;
--#
-- source: t/explain_tree.test:889
ALTER TABLE t ADD KEY(a,b);
--#
-- source: t/explain_tree.test:890
ALTER TABLE t ADD KEY(b);
--#
-- source: t/explain_tree.test:891
set optimizer_switch="firstmatch=off,duplicateweedout=off,materialization=off";
--#
-- source: t/explain_tree.test:898
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS loosescan,
JSON_SEARCH(@var, 'one', '%LooseScan%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_loosescan;
--#
-- source: t/explain_tree.test:910
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS first_match_with_loosescan,
JSON_SEARCH(@var, 'one', '%LooseScan%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_loosescan;
--#
-- source: t/explain_tree.test:915
set optimizer_switch="loosescan=off,duplicateweedout=on";
--#
-- source: t/explain_tree.test:922
SELECT
JSON_EXTRACT(@var, '$**.semijoin_strategy') AS weedout,
JSON_SEARCH(@var, 'one', '%weedout%', NULL, '$**.operation') IS NOT NULL
AS operation_contains_weedout;
--#
-- source: t/explain_tree.test:927
set optimizer_switch="materialization=on,duplicateweedout=off";
--#
-- source: t/explain_tree.test:934
SELECT
JSON_CONTAINS_PATH(@var, 'one', '$**.deduplication') AS materialization,
JSON_SEARCH(@var, 'one', '%Materialize with deduplication%', NULL,
            '$**.operation') IS NOT NULL AS operation_contains_materialzation;
--#
-- source: t/explain_tree_hypergraph.test:11
CREATE TABLE num (n INT);
--#
-- source: t/explain_tree_hypergraph.test:12
INSERT INTO num VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_tree_hypergraph.test:15
INSERT INTO t1 SELECT n,n FROM num;
--#
-- source: t/explain_tree_hypergraph.test:21
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1
WHERE x1.b = (SELECT MAX(b) FROM t1 x2 WHERE x2.a>x1.a);
--#
-- source: t/explain_tree_hypergraph.test:25
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1
WHERE x1.b IN (SELECT MAX(b) FROM t1 x2 WHERE x2.a>x1.a);
--#
-- source: t/explain_tree_hypergraph.test:30
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1
WHERE x1.b = (SELECT MAX(b) FROM t1 x2 WHERE x2.a>5);
--#
-- source: t/explain_tree_hypergraph.test:34
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1
WHERE x1.b IN (SELECT MAX(b) FROM t1 x2 WHERE x2.a>5);
--#
-- source: t/explain_tree_hypergraph.test:40
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1
WHERE x1.b = (SELECT MAX(b) FROM t1 x2 WHERE x2.a>10*rand(0));
--#
-- source: t/explain_tree_hypergraph.test:44
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1
WHERE x1.b IN (SELECT MAX(b) FROM t1 x2 WHERE x2.a>10*rand(0));
--#
-- source: t/explain_tree_hypergraph.test:49
EXPLAIN FORMAT=TREE SELECT SUM(x1.a) s FROM t1 x1
GROUP BY x1.b HAVING s>(SELECT MAX(x2.a) FROM t1 x2);
--#
-- source: t/explain_tree_hypergraph.test:55
EXPLAIN FORMAT=TREE SELECT SUM(x1.a) s FROM t1 x1
GROUP BY x1.b HAVING s>(SELECT MAX(x2.a+RAND(0)) FROM t1 x2);
--#
-- source: t/explain_tree_hypergraph.test:58
DROP TABLE num,t1;
--#
-- source: t/explain_tree_hypergraph.test:65
CREATE TABLE num10 (n INT);
--#
-- source: t/explain_tree_hypergraph.test:66
INSERT INTO num10 VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9);
--#
-- source: t/explain_tree_hypergraph.test:68
CREATE TABLE t1(
  a INT,
  b INT,
  c INT,
  d INT,
  e INT,
  f INT,
  g INT,
  h INT,
  KEY(d)
);
--#
-- source: t/explain_tree_hypergraph.test:80
INSERT INTO t1
  SELECT n%17, n% 19, n, n, n, n, n, n
  FROM (SELECT d1.n+d2.n*10+d3.n*100 n FROM num10 d1, num10 d2, num10 d3) num1000;
--#
-- source: t/explain_tree_hypergraph.test:84
ANALYZE TABLE t1 UPDATE HISTOGRAM ON a,b,c,d,e,f,g,h;
--#
-- source: t/explain_tree_hypergraph.test:88
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE c<720;
--#
-- source: t/explain_tree_hypergraph.test:91
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2, t1 x3 WHERE x1.c<721 AND x2.c<900;
--#
-- source: t/explain_tree_hypergraph.test:97
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2, t1 x3 WHERE x1.c<921 AND x2.c<900;
--#
-- source: t/explain_tree_hypergraph.test:102
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE e=0 AND c=0;
--#
-- source: t/explain_tree_hypergraph.test:107
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE e=0 AND c=0 AND f<999;
--#
-- source: t/explain_tree_hypergraph.test:112
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2 LIMIT 999999;
--#
-- source: t/explain_tree_hypergraph.test:118
EXPLAIN FORMAT=TREE SELECT * FROM t1 WHERE d=0 AND c=0 AND e=0 AND f=0 AND g=0;
--#
-- source: t/explain_tree_hypergraph.test:122
EXPLAIN FORMAT=TREE
SELECT * FROM t1 WHERE a=0 AND b=0 AND c=0 AND e=0 AND f=0 AND g=0 AND h=0;
--#
-- source: t/explain_tree_hypergraph.test:127
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2, t1 x3 LIMIT 999500000;
--#
-- source: t/explain_tree_hypergraph.test:131
EXPLAIN FORMAT=TREE SELECT * FROM t1 x1, t1 x2, t1 x3 LIMIT 999499999;
--#
-- source: t/explain_tree_hypergraph.test:133
DROP TABLE num10,t1;
--#
-- source: t/explain_tree_hypergraph.test:186
EXPLAIN FORMAT=TREE INSERT INTO t VALUES (4), (5), (6);
--#
-- source: t/explain_tree_hypergraph.test:187
EXPLAIN FORMAT=TREE REPLACE INTO t VALUES (7), (8), (9);
--#
-- source: t/explain_tree_hypergraph.test:194
CREATE TABLE t(x INT, y INT);
--#
-- source: t/explain_tree_hypergraph.test:198
EXPLAIN FORMAT=TREE
SELECT x IN (SELECT x FROM t) FROM t GROUP BY x ORDER BY MAX(y);
--#
-- source: t/explain_tree_hypergraph.test:206
SET @save_optimizer_switch = @@optimizer_switch;
--#
-- source: t/explain_tree_hypergraph.test:207
SET optimizer_switch='mrr_cost_based=off,mrr=on';
--#
-- source: t/explain_tree_hypergraph.test:209
CREATE TABLE t(x INT, y INT, z INT, KEY(x));
--#
-- source: t/explain_tree_hypergraph.test:210
INSERT INTO t WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<99)
SELECT n, NULL, NULL FROM qn;
--#
-- source: t/explain_tree_hypergraph.test:217
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE x IN (3, 4, 6);
--#
-- source: t/explain_tree_hypergraph.test:221
SET @@optimizer_switch = @save_optimizer_switch;
--#
-- source: t/explain_tree_hypergraph.test:229
INSERT INTO t
WITH RECURSIVE qn(n) AS
(SELECT 0 UNION ALL SELECT n+1 FROM qn WHERE n<19)
SELECT n,n+1 FROM qn;
--#
-- source: t/explain_tree_hypergraph.test:259
(SELECT  t1.b FROM t AS t1) LIMIT 1;
--#
-- source: t/explain_tree_hypergraph.test:269
(SELECT   t1.a FROM t AS t1 JOIN t AS t2 ON t1.a=t2.b);
--#
-- source: t/external_table.test:40
CREATE TEMPORARY EXTERNAL TABLE t1 (id INT);
--#
-- source: t/external_table.test:43
CREATE TABLE t_src (id INT, name VARCHAR(50));
--#
-- source: t/external_table.test:46
DROP TABLE t_src;
--#
-- source: t/external_table.test:62
SET SESSION external_table_storage_engine = 'InnoDB';
--#
-- source: t/external_table.test:63
SET SESSION external_table_secondary_storage_engine = NULL;
--#
-- source: t/external_table.test:68
SET SESSION external_table_storage_engine = DEFAULT;
--#
-- source: t/external_table.test:69
SET SESSION external_table_secondary_storage_engine = DEFAULT;
--#
-- source: t/external_table.test:76
SET SESSION external_table_storage_engine = 'MyISAM';
--#
-- source: t/external_table.test:77
SET SESSION external_table_secondary_storage_engine = 'MEMORY';
--#
-- source: t/external_table.test:78
SELECT @@session.external_table_storage_engine, @@session.external_table_secondary_storage_engine;
--#
-- source: t/external_table.test:82
SET SESSION external_table_storage_engine = 'NONEXISTENT_ENGINE';
--#
-- source: t/external_table.test:86
SELECT @@session.external_table_secondary_storage_engine;
--#
-- source: t/external_table.test:97
SELECT @@global.external_table_storage_engine, @@global.external_table_secondary_storage_engine;
--#
-- source: t/external_table.test:100
SELECT @@global.external_table_storage_engine, @@session.external_table_storage_engine, 
       @@global.external_table_secondary_storage_engine, @@session.external_table_secondary_storage_engine;
--#
-- source: t/filesort.test:7
CREATE TABLE t1(
  c VARCHAR(10) CHARACTER SET utf8mb3 DEFAULT NULL
);
--#
-- source: t/filesort.test:10
CREATE TABLE t2(
  c1 VARCHAR(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  c2 VARCHAR(10) CHARACTER SET utf8mb3 DEFAULT NULL
);
--#
-- source: t/filesort.test:15
INSERT INTO t1 VALUES('x');
--#
-- source: t/filesort.test:16
INSERT INTO t2 VALUES('g','if'), ('not','ojgygqcgqi');
--#
-- source: t/filesort.test:18
SELECT * FROM t2 WHERE (c2) <> (SELECT MAX(c) FROM t1 GROUP BY c1);
--#
-- source: t/filesort.test:28
CREATE TABLE t1 (
  f1 varchar(255),
  f2 varchar(255)
);
--#
-- source: t/filesort.test:33
INSERT INTO t1 VALUES (NULL,'A');
--#
-- source: t/filesort.test:34
INSERT INTO t1 VALUES ('A',NULL);
--#
-- source: t/filesort.test:36
SELECT * FROM t1 AS alias1 JOIN t1 AS alias2 ON alias1.f1=alias2.f2 ORDER BY alias2.f1 LIMIT 50;
--#
-- source: t/filesort.test:40
SET optimizer_switch=DEFAULT;
--#
-- source: t/filesort.test:44
SET sort_buffer_size=32768;
--#
-- source: t/filesort.test:46
CREATE TABLE t1 (
  f1 INTEGER,
  f2 LONGBLOB
);
--#
-- source: t/filesort.test:51
INSERT INTO t1 VALUES ( 2, REPEAT('-', 1048576) );
--#
-- source: t/filesort.test:52
INSERT INTO t1 VALUES ( 1, REPEAT('x', 1048576) );
--#
-- source: t/filesort.test:55
SELECT * FROM t1 ORDER BY f1;
--#
-- source: t/filesort.test:65
INSERT INTO t1 VALUES (''), (NULL), (''), (NULL);
--#
-- source: t/filesort.test:66
SELECT CONCAT(f1, '') AS dummy FROM t1 ORDER BY dummy;
--#
-- source: t/filesort.test:74
INSERT INTO t1 VALUES (0), (1), (101);
--#
-- source: t/filesort.test:75
SELECT * FROM t1 ORDER BY UNIX_TIMESTAMP(f1);
--#
-- source: t/filesort.test:83
CREATE TABLE t1
  (
     id            INT PRIMARY KEY,
     char_field    CHAR(10)
  );
--#
-- source: t/filesort.test:88
INSERT INTO t1 VALUES (580801, '580801');
--#
-- source: t/filesort.test:89
INSERT INTO t1 VALUES (580901, '580901');
--#
-- source: t/filesort.test:90
INSERT INTO t1 VALUES (581001, '581001');
--#
-- source: t/filesort.test:91
INSERT INTO t1 VALUES (581101, '581101');
--#
-- source: t/filesort.test:108
CREATE TABLE t1 (pk INTEGER, f2 INTEGER, PRIMARY KEY (pk));
--#
-- source: t/filesort.test:109
CREATE TABLE t2 (pk INTEGER, f2 INTEGER, PRIMARY KEY (pk));
--#
-- source: t/filesort.test:118
EXPLAIN FORMAT=tree SELECT * FROM
  t1
  LEFT JOIN t1 AS table2 ON 119 IN (
    SELECT SUBQUERY1_t2.pk
    FROM t1 AS SUBQUERY1_t1, (t2 AS SUBQUERY1_t2 STRAIGHT_JOIN t1 ON TRUE)
  )
  ORDER BY t1.f2;
--#
-- source: t/filesort.test:140
SELECT 1 AS a FROM t1 LEFT JOIN t2 ON FALSE GROUP BY a;
--#
-- source: t/filesort.test:147
CREATE TABLE t1 (
  a LONGBLOB,
  b INTEGER,
  c INTEGER
);
--#
-- source: t/filesort.test:153
INSERT INTO t1 VALUES (NULL,1,3);
--#
-- source: t/filesort.test:154
INSERT INTO t1 VALUES (NULL,1,NULL);
--#
-- source: t/filesort.test:160
SELECT *
FROM t1
LEFT JOIN (
  t1 AS t2 JOIN t1 AS t3 ON t2.c = t3.b
  JOIN ( SELECT DISTINCT b FROM t1 ) AS d1
) ON TRUE
ORDER BY t1.c;
--#
-- source: t/filesort.test:175
INSERT INTO t1 VALUES ('8');
--#
-- source: t/filesort.test:176
SELECT 'a' AS f1 FROM t1 WHERE a='8' GROUP BY f1 ORDER BY CONCAT(f1);
--#
-- source: t/filesort.test:183
CREATE TABLE t(a DECIMAL(55,19) NOT NULL);
--#
-- source: t/filesort.test:184
INSERT INTO t VALUES(0),(1),(2),(3),(4),(5);
--#
-- source: t/filesort.test:186
SELECT
(
  SELECT 1 FROM t
  ORDER BY ST_HAUSDORFFDISTANCE(a, ST_ASTEXT(1,'axis-order=lat-long')), a
  LIMIT 1
);
--#
-- source: t/filesort.test:198
CREATE TABLE t1 ( a INTEGER, b TEXT );
--#
-- source: t/filesort.test:199
INSERT INTO t1 VALUES (1, REPEAT('x', 40001));
--#
-- source: t/filesort.test:200
INSERT INTO t1 VALUES (2, REPEAT('x', 40002));
--#
-- source: t/filesort.test:201
INSERT INTO t1 VALUES (3, REPEAT('x', 40003));
--#
-- source: t/filesort.test:202
INSERT INTO t1 VALUES (4, REPEAT('x', 40005));
--#
-- source: t/filesort.test:203
INSERT INTO t1 VALUES (5, REPEAT('x', 40008));
--#
-- source: t/filesort.test:204
INSERT INTO t1 VALUES (6, REPEAT('x', 40013));
--#
-- source: t/filesort.test:209
SET sort_buffer_size=65536;
--#
-- source: t/filesort.test:210
SELECT a, LENGTH(b) FROM t1 ORDER BY a DESC;
--#
-- source: t/filesort.test:224
CREATE TABLE t2 (
  pk INT PRIMARY KEY,
  vc VARCHAR(1) NOT NULL,
  gc INT GENERATED ALWAYS AS (1));
--#
-- source: t/filesort.test:235
SELECT gc FROM t2;
--#
-- source: t/filesort.test:238
SELECT 1
FROM t1,
     t2 RIGHT OUTER JOIN t1 AS t3 ON t2.pk = t3.i
WHERE (SELECT 1 FROM t1 WHERE t2.vc = 'x')
ORDER BY t2.vc;
--#
-- source: t/filesort_debug.test:7
SET @old_debug= @@session.debug;
--#
-- source: t/filesort_debug.test:13
CREATE TABLE t1(f0 int auto_increment primary key, f1 int, f2 varchar(200));
--#
-- source: t/filesort_debug.test:14
INSERT INTO t1(f1, f2) VALUES 
(0,"0"),(1,"1"),(2,"2"),(3,"3"),(4,"4"),(5,"5"),
(6,"6"),(7,"7"),(8,"8"),(9,"9"),(10,"10");
--#
-- source: t/filesort_debug.test:18
set debug= '+d,bounded_queue_init_fail';
--#
-- source: t/filesort_debug.test:21
SELECT * FROM t1 ORDER BY f1 ASC, f0 LIMIT 1;
--#
-- source: t/filesort_debug.test:22
SET session debug= @old_debug;
--#
-- source: t/filesort_debug.test:30
CREATE TABLE t1(f0 int auto_increment primary key, f1 int);
--#
-- source: t/filesort_debug.test:31
INSERT INTO t1(f1) VALUES (0),(1),(2),(3),(4),(5);
--#
-- source: t/filesort_debug.test:33
SET session debug= '+d,alloc_sort_buffer_fail';
--#
-- source: t/filesort_debug.test:34
CALL mtr.add_suppression("Out of sort memory");
--#
-- source: t/filesort_debug.test:36
SELECT * FROM t1 ORDER BY f1 ASC, f0;
--#
-- source: t/filesort_debug.test:61
SET DEBUG_SYNC='filesort_start SIGNAL filesort_started WAIT_FOR filesort_killed';
--#
-- source: t/filesort_debug.test:68
SET DEBUG_SYNC='now WAIT_FOR filesort_started';
--#
-- source: t/filesort_debug.test:70
SET DEBUG_SYNC='now SIGNAL filesort_killed';
--#
-- source: t/filesort_debug.test:85
CREATE TABLE t1 (
  c1 BLOB,
  c2 TEXT,
  c3 TEXT,
  c4 TEXT,
  c5 TEXT,
  c6 TEXT,
  c7 TEXT,
  c8 BLOB,
  c9 TEXT,
  c19 TEXT,
  pk INT,
  c20 TEXT,
  c21 BLOB,
  c22 TEXT,
  c23 TEXT,
  c24 TEXT,
  c25 TEXT,
  c26 BLOB,
  c27 TEXT,
  c28 TEXT,
  primary key (pk)
) ENGINE=InnoDB
;
--#
-- source: t/filesort_debug.test:110
INSERT INTO t1 VALUES (REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), 1, REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096));
--#
-- source: t/filesort_debug.test:115
INSERT INTO t1 VALUES (REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), 2, REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096));
--#
-- source: t/filesort_debug.test:120
INSERT INTO t1 VALUES (REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), 3, REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096),
REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096), REPEAT('x', 4096));
--#
-- source: t/filesort_debug.test:128
SET SESSION sort_buffer_size=32768;
--#
-- source: t/filesort_debug.test:131
DELETE IGNORE FROM t1 ORDER BY c26,c7,c23,c4,c25,c5,c20,
c19,c21,c8,c1,c27,c28,c3,c9,c22,c24,c6,c2,pk LIMIT 2;
--#
-- source: t/filesort_debug.test:136
DELETE FROM t1 ORDER BY c26,c7,c23,c4,c25,c5,c20,
c19,c21,c8,c1,c27,c28,c3,c9,c22,c24,c6,c2,pk LIMIT 2;
--#
-- source: t/filesort_debug.test:140
SET SESSION sort_buffer_size=DEFAULT;
--#
-- source: t/filesort_debug.test:148
CREATE TABLE g(b INT NOT NULL, UNIQUE(b)) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:149
CREATE TABLE t(a int, c int) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:150
INSERT INTO t VALUES(1,1);
--#
-- source: t/filesort_debug.test:152
SELECT 1
FROM t
GROUP BY a
HAVING (SELECT a
      FROM g
      GROUP BY b, a);
--#
-- source: t/filesort_debug.test:159
DROP TABLE t, g;
--#
-- source: t/filesort_debug.test:168
CREATE TABLE t1(a_t1 INT, c INT, d INT) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:169
CREATE TABLE t2(a_t2 INT NOT NULL, UNIQUE KEY (a_t2)) ENGINE=INNODB;
--#
-- source: t/filesort_debug.test:171
SELECT (SELECT 1 FROM t2 GROUP BY d, a_t2 HAVING c) FROM t1 GROUP BY (1=2);
--#
-- source: t/filesort_debug.test:179
CREATE TABLE t1(a DATE);
--#
-- source: t/filesort_debug.test:180
INSERT INTO t1 VALUES('1000-01-01'), ('2017-10-31');
--#
-- source: t/filesort_debug.test:182
SELECT HEX(WEIGHT_STRING(a)) FROM t1;
--#
-- source: t/filesort_debug.test:185
SELECT HEX(WEIGHT_STRING(a COLLATE utf8mb4_0900_ai_ci, 3, 3, 0xC0)) FROM t1;
--#
-- source: t/filesort_debug.test:188
SELECT HEX(WEIGHT_STRING(a COLLATE utf8mb4_0900_ai_ci, 4, 3, 0xC0)) FROM t1;
--#
-- source: t/filesort_debug.test:193
SET NAMES utf8mb3,@@character_set_results=NULL;
--#
-- source: t/filesort_debug.test:196
SELECT 1 FROM t1 ORDER BY @x:=makedate(a,a);
--#
-- source: t/filesort_debug.test:199
CREATE TABLE t1 AS SELECT 1 AS a WHERE false;
--#
-- source: t/filesort_debug.test:200
CREATE TABLE t2 AS SELECT @x:=makedate(a,a) FROM t1;
--#
-- source: t/filesort_debug.test:203
CREATE TABLE t2 AS SELECT @a:=@b:=@x:=makedate(a,a) FROM t1;
--#
-- source: t/filesort_json.test:4
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
--#
-- source: t/filesort_json.test:6
CREATE TABLE `F` (
  `col_int_key` int(11) DEFAULT NULL,
  `col_date_key` date DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_int` int(11) DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_varchar_255_latin1_key` varchar(255) DEFAULT NULL,
  `col_datetime` datetime DEFAULT NULL,
  `col_varchar_255_utf8_key` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_date_key` (`col_date_key`),
  KEY `col_varchar_255_latin1_key` (`col_varchar_255_latin1_key`),
  KEY `col_varchar_255_utf8_key` (`col_varchar_255_utf8_key`)
);
--#
-- source: t/filesort_json.test:24
INSERT INTO `F` (`col_int_key`, `col_date_key`, `pk`, `col_varchar_10_utf8`, `col_int`, `col_varchar_255_latin1`, `col_varchar_255_latin1_key`, `col_datetime`, `col_varchar_255_utf8_key`)
VALUES (-249954304,'2004-03-26',1,'y',-26214400,'s','s','2007-01-07 07:51:07','jyzcdrxgpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlm'),
(-1537146880,'0000-00-00',2,'yzcdrxgpqc',985006080,'got','zcdrxgpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlr','0000-00-00 00:00:00','rxgpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralr'),
(1037959168,'2000-01-01',3,'xgpqcserav',1894580224,'gpqcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgo','UHHMT','2007-06-17 00:00:00','UGRDE'),
(8,'2000-07-08',4,'pqcseravoc',5,'she','qcseravocjjhqvpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogn','2009-04-02 00:00:00','now'),
(7,'2002-07-05',5,'CDFDD',404684800,'o','TOSPB','0000-00-00 00:00:00','to'),
(3,'2001-01-16',6,'q',7,'all','q','0000-00-00 00:00:00','get'),
(-92864512,'2006-07-13',7,'i',-2058813440,'in','not','0000-00-00 00:00:00','going'),
(1,'0000-00-00',8,'KDKWB',-1295253504,'in','AOVOK','0000-00-00 00:00:00','v'),
(9,'2005-06-04',9,'jhqvpxnvxq',-72286208,'and','tell','2000-09-28 02:36:56','are'),
(7,'2004-08-28',10,'u',265486336,'EQGOJ','j','2005-06-03 14:30:51','i'),
(-1898643456,'0000-00-00',11,'do',1971322880,'vpxnvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejl','CCACG','2002-11-01 01:04:05','on'),
(-1296105472,'2009-01-26',12,'xnvxqvapil',-1863647232,'NTIIH','EUHAD','0000-00-00 00:00:00','BLJRH'),
(1447362560,'2000-05-09',13,'a',160235520,'nvxqvapilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluaz','see','2000-06-08 05:49:25','right'),
(2,'0000-00-00',14,'up',8,'XJJSQ','ETQLI','2002-12-20 00:00:00','LDSDF'),
(-1044905984,'2003-02-24',15,'apilzrfmaa',3,'not','w','2009-06-19 07:08:18','ilzrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmh'),
(1186594816,'2004-03-17',16,'VICVZ',4,'zrfmaafmpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxr','back','0000-00-00 00:00:00','NARLK'),
(-1870397440,'2004-03-16',17,'w',3,'RBXRV','go','2009-11-11 00:00:00','it'),
(-956760064,'2001-09-20',18,'HERHT',1135017984,'like','KIEKD','2008-09-19 10:38:16','mpuqxyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokus'),
(629080064,'2003-01-02',19,'h',9,'OEPHU','RVQGK','2008-05-22 00:38:28','some'),
(-2127626240,'0000-00-00',20,'qxyqlwlcsj',7,'y','j','0000-00-00 00:00:00','xyqlwlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvny'),
(2068381696,'0000-00-00',21,'qlwlcsjqsl',1678180352,'you''re','can','2000-06-23 00:00:00','something'),
(7,'2002-04-11',22,'UJWYO',4,'wlcsjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmw','YNLBL','0000-00-00 00:00:00','csjqslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcp'),
(982319104,'0000-00-00',23,'VABLP',7,'s','QTSDS','0000-00-00 00:00:00','is'),
(-1500381184,'0000-00-00',24,'I''m',0,'qslcqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxht','m','2004-08-20 00:00:00','z'),
(-1040908288,'2001-12-09',25,'slcqeitway',6,'n','what','0000-00-00 00:00:00','MQQCN'),
(1,'0000-00-00',26,'SKDGV',58785792,'cqeitwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovz','JPGWD','2004-01-03 14:04:39','right'),
(4,'2003-04-14',27,'qeitwaymbl',770703360,'eitwaymblfvnmnzxjwesqgczkydqadbimgufj','itwaymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslv','2003-02-17 00:00:00','b'),
(9,'2009-02-14',28,'NVRWC',5,'waymblfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzw','t','2005-11-10 00:00:00','on'),
(1,'2009-02-12',29,'at',-795213824,'y','HFSIZ','2006-10-05 00:00:00','at'),
(99090432,'2006-10-04',30,'KFUSS',86376448,'u','QCPRY','0000-00-00 00:00:00','XCWYN'),
(747044864,'2001-12-09',31,'TYCGQ',1314783232,'blfvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaurs','d','2005-07-21 00:00:00','at'),
(278396928,'2003-04-22',32,'r',-533200896,'h','fvnmnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursra','2009-02-25 00:00:00','it'),
(6,'2009-10-13',33,'nmnzxjwesq',1870397440,'x','mnzxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwq','0000-00-00 00:00:00','up'),
(2,'0000-00-00',34,'nzxjwesqgc',-166920192,'zxjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyr','xjwesqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqt','2001-11-27 06:07:47','FMILB'),
(-1851588608,'2002-07-16',35,'wesqgczkyd',-1594556416,'ok','j','2006-04-15 14:15:55','p'),
(7,'2007-05-16',36,'p',0,'OMDMD','sqgczkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjaw','2007-08-28 05:26:38','go'),
(9,'2006-09-25',37,'you''re',-538116096,'don''t','ZPLLG','0000-00-00 00:00:00','no'),
(7,'0000-00-00',38,'gczkydqadb',4,'czkydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmh','YNDJJ','0000-00-00 00:00:00','ydqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqae'),
(2,'0000-00-00',39,'his',4,'on','g','2009-09-13 10:47:14','can'),
(3,'0000-00-00',40,'l',-1166999552,'KKHLO','dqadbimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaia','2001-02-14 00:00:00','when'),
(7,'2009-03-28',41,'back',1,'SJECM','CXIJP','0000-00-00 00:00:00','s'),
(-1837760512,'2009-05-14',42,'IVYEU',1126105088,'VFSQX','out','0000-00-00 00:00:00','WVXHO'),
(9,'2000-10-02',43,'CGMKV',-966197248,'LGKUP','bimgufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetp','2005-01-25 00:00:00','SYFWG'),
(993918976,'2008-11-05',44,'not',4,'we','DDDJN','0000-00-00 00:00:00','ABSRU'),
(-1699545088,'2008-12-01',45,'his',0,'ufjtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunck','was','2006-06-16 06:50:41','her'),
(-1450442752,'2009-12-13',46,'DAUGN',3,'j','p','2009-08-13 00:00:00','c'),
(-460259328,'0000-00-00',47,'LQPHD',6,'jtuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunckia','was','0000-00-00 00:00:00','LFEJT'),
(6,'2002-12-07',48,'LCMWA',0,'tuxjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunckiav','RFKCT','0000-00-00 00:00:00','GRVPY'),
(1884160000,'0000-00-00',49,'JUTUT',-1671495680,'g','xjjtfuxnlmiynpmhqnkevltfwztnkbqtmvhifivfltalamuhzjxxhthcdglaqqqolnjlyuhtozfikxzqaenhiwbcorbhpmottsptnsdhvkapsiloqplymbhtjecmundrxotbojyomojnzjxgkwgqjcribqzlmlralrgogncaaktefqgrejluazkmbvctkxrehdokusnvnyznmwcpfrhovzslvzwaursraiwqyrydjawfmhsaiaoetpunckiavne','0000-00-00 00:00:00','x'),
(1,'0000-00-00',50,'q',1,'BEFTQ','but','2007-08-19 00:00:00','what');
--#
-- source: t/filesort_json.test:77
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
--#
-- source: t/filesort_json.test:83
CREATE TABLE `H` (
  `col_date_key` date DEFAULT NULL,
  `col_int` int(11) DEFAULT NULL,
  `col_int_key` int(11) DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_varchar_255_utf8_key` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_datetime` datetime DEFAULT NULL,
  `col_varchar_255_latin1_key` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`pk`),
  KEY `col_date_key` (`col_date_key`),
  KEY `col_int_key` (`col_int_key`),
  KEY `col_varchar_255_utf8_key` (`col_varchar_255_utf8_key`),
  KEY `col_varchar_255_latin1_key` (`col_varchar_255_latin1_key`)
);
--#
-- source: t/filesort_json.test:209
SET @@SESSION.sort_buffer_size=32768;
--#
-- source: t/filesort_json.test:226
SET @@SESSION.sort_buffer_size=default;
--#
-- source: t/filesort_json.test:228
DROP TABLE F, H;
--#
-- source: t/filesort_json.test:232
CREATE TABLE t1 (
  pk INTEGER,
  j JSON
);
--#
-- source: t/filesort_json.test:238
EXPLAIN FORMAT=tree SELECT j FROM t1 ORDER BY pk;
--#
-- source: t/filesort_merge.test:4
CREATE TABLE t1 (
  id int NOT NULL auto_increment PRIMARY KEY,
  b int NOT NULL,
  c datetime NOT NULL,
  INDEX idx_b(b),
  INDEX idx_c(c)
) ENGINE=InnoDB;
--#
-- source: t/filesort_merge.test:12
CREATE TABLE t2 (
  b int NOT NULL auto_increment PRIMARY KEY,
  c datetime NOT NULL
) ENGINE= InnoDB;
--#
-- source: t/filesort_merge.test:17
INSERT INTO t2(c) VALUES ('2007-01-01');
--#
-- source: t/filesort_merge.test:18
INSERT INTO t2(c) SELECT c FROM t2;
--#
-- source: t/filesort_merge.test:29
INSERT INTO t1(b,c) SELECT b,c FROM t2;
--#
-- source: t/filesort_merge.test:30
UPDATE t2 SET c='2007-01-02';
--#
-- source: t/filesort_merge.test:32
UPDATE t2 SET c='2007-01-03';
--#
-- source: t/filesort_merge.test:42
set @@sort_buffer_size=8192;
--#
-- source: t/filesort_merge.test:47
EXPLAIN
SELECT COUNT(*) FROM t1 FORCE INDEX(idx_b, idx_c)
  WHERE (c >= '2007-01-02' AND c <= '2007-01-03') OR b >= 1;
--#
-- source: t/filesort_merge.test:50
SELECT COUNT(*) FROM t1 FORCE INDEX(idx_b, idx_c)
  WHERE (c >= '2007-01-02' AND c <= '2007-01-03') OR b >= 1;
--#
-- source: t/filesort_merge.test:53
set @@sort_buffer_size=default;
--#
-- source: t/filesort_merge.test:63
CREATE TABLE t1 (topic BIGINT NOT NULL DEFAULT 0);
--#
-- source: t/filesort_merge.test:74
SET @@session.sort_buffer_size=32768;
--#
-- source: t/filesort_merge.test:76
SELECT * from t1 WHERE topic IN
(SELECT topic FROM t1 GROUP BY topic HAVING topic < 2000)
LIMIT 2
;
--#
-- source: t/filesort_merge.test:81
SET @@session.sort_buffer_size=DEFAULT;
--#
-- source: t/filesort_pack.test:1
CREATE TABLE t1 (
 id int(10) unsigned NOT NULL auto_increment,
 k int(10) unsigned NOT NULL default '0',
 c char(120) NOT NULL default '',
 pad char(60) NOT NULL default '',
 PRIMARY KEY (id),
 KEY k (k)
) charset latin1 engine=innodb;
--#
-- source: t/filesort_pack.test:24
SHOW SESSION STATUS LIKE 'Sort%';
--#
-- source: t/filesort_pack.test:29
SELECT c FROM t1 WHERE id between 2 and 1002 ORDER BY c;
--#
-- source: t/filter_single_col_idx_big.test:8
create table t10 (pk int primary key, i int);
--#
-- source: t/filter_single_col_idx_big.test:9
insert into t10 values (1,1);
--#
-- source: t/filter_single_col_idx_big.test:10
insert into t10 select pk+1, i from t10;
--#
-- source: t/filter_single_col_idx_big.test:11
insert into t10 select pk+2, i from t10;
--#
-- source: t/filter_single_col_idx_big.test:12
insert into t10 select pk+4, i from t10;
--#
-- source: t/filter_single_col_idx_big.test:13
insert into t10 select pk+8, i from t10 limit 2;
--#
-- source: t/filter_single_col_idx_big.test:16
create table t19 (pk int primary key, i int);
--#
-- source: t/filter_single_col_idx_big.test:17
insert into t19 values (1,1);
--#
-- source: t/filter_single_col_idx_big.test:18
insert into t19 select pk+1, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:19
insert into t19 select pk+2, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:20
insert into t19 select pk+4, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:21
insert into t19 select pk+8, i from t19;
--#
-- source: t/filter_single_col_idx_big.test:22
insert into t19 select pk+16, i from t19 limit 3;
--#
-- source: t/filter_single_col_idx_big.test:25
create table t25 (pk int primary key, i int);
--#
-- source: t/filter_single_col_idx_big.test:26
insert into t25 values (1,1);
--#
-- source: t/filter_single_col_idx_big.test:27
insert into t25 select pk+1, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:28
insert into t25 select pk+2, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:29
insert into t25 select pk+4, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:30
insert into t25 select pk+8, i from t25;
--#
-- source: t/filter_single_col_idx_big.test:31
insert into t25 select pk+16, i from t25 limit 9;
--#
-- source: t/filter_single_col_idx_big.test:37
ANALYZE TABLE t10, t19, t25;
--#
-- source: t/filter_single_col_idx_big.test:41
EXPLAIN SELECT * FROM (
SELECT t10_1.*
FROM t10 AS t10_1,
     t10 AS t10_2,
     t10 AS t10_3,
     t10 AS t10_4,
     t10 AS t10_5,
     t10 AS t10_6,
     t25 AS t25_1, 
     t25 AS t25_2,
     t19
) AS d;
--#
-- source: t/filter_single_col_idx_big.test:54
set optimizer_switch=@optimizer_switch_saved;
--#
-- source: t/filter_single_col_idx_big.test:56
DROP TABLE t10;
--#
-- source: t/filter_single_col_idx_big.test:57
DROP TABLE t19;
--#
-- source: t/filter_single_col_idx_big.test:58
DROP TABLE t25;
--#
-- source: t/filter_single_col_idx_big_myisam.test:4
CREATE TABLE t1(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  col4 INT NOT NULL,
  vc VARCHAR(20),
  vc_ft VARCHAR(20),
  KEY(col1_idx),
  KEY(col2_idx),
  FULLTEXT(vc_ft)
);
--#
-- source: t/filter_single_col_idx_big_myisam.test:16
CREATE TABLE t2(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  KEY(col1_idx),
  KEY(col2_idx)
);
--#
-- source: t/filter_single_col_idx_big_myisam.test:24
insert into t1 values (1,1,1,1,'america', 'america'),(2,2,2,2,'england','england');
--#
-- source: t/filter_single_col_idx_big_myisam.test:35
insert into t1 select col1_idx, col2_idx, col3, col4, 'america', 'america' from t1;
--#
-- source: t/filter_single_col_idx_big_myisam.test:36
insert into t1 select col1_idx, col2_idx, col3, col4, 'england america', 'england america' from t1;
--#
-- source: t/filter_single_col_idx_big_myisam.test:37
insert ignore into t1 select col1_idx, col2_idx, col3, col4, 'germany england america', 'germany england america' from t1;
--#
-- source: t/filter_single_col_idx_big_myisam.test:39
insert into t1 select col1_idx, col2_idx, col3, col4, 'norway sweden', 'norway sweden' from t1 limit 5;
--#
-- source: t/filter_single_col_idx_big_myisam.test:41
insert into t2 select col1_idx,col2_idx,col3 from t1;
--#
-- source: t/filter_single_col_idx_small.test:6
CREATE TABLE t1(
  col1_pk INTEGER PRIMARY KEY,
  col2 INTEGER
);
--#
-- source: t/filter_single_col_idx_small.test:11
INSERT INTO t1 VALUES (0,0),(1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7);
--#
-- source: t/filter_single_col_idx_small.test:21
EXPLAIN SELECT * FROM t1 WHERE col2 = 2;
--#
-- source: t/filter_single_col_idx_small.test:25
EXPLAIN SELECT * FROM t1 WHERE col2 <> 2;
--#
-- source: t/filter_single_col_idx_small.test:29
EXPLAIN SELECT * FROM t1 WHERE col2 BETWEEN 2 AND 4;
--#
-- source: t/filter_single_col_idx_small.test:33
EXPLAIN SELECT * FROM t1 WHERE col2 NOT BETWEEN 2 AND 4;
--#
-- source: t/filter_single_col_idx_small.test:37
INSERT INTO t1 VALUES (0,0),(1,1);
--#
-- source: t/filter_single_col_idx_small.test:47
EXPLAIN SELECT * FROM t1 WHERE col2 > 1;
--#
-- source: t/filter_single_col_idx_small.test:56
CREATE TABLE t1(
  day_of_week enum('0','1','2','3','4','5','6'),
  bit1 bit(1),
  bit3 bit(3)
);
--#
-- source: t/filter_single_col_idx_small.test:62
INSERT INTO t1 VALUES (1+RAND()*7, RAND()*2, RAND()*8),
                      (1+RAND()*7, RAND()*2, RAND()*8);
--#
-- source: t/filter_single_col_idx_small.test:74
EXPLAIN SELECT * FROM t1 WHERE bit1 =  b'1';
--#
-- source: t/filter_single_col_idx_small.test:75
EXPLAIN SELECT * FROM t1 WHERE bit1 <=>b'1';
--#
-- source: t/filter_single_col_idx_small.test:76
EXPLAIN SELECT * FROM t1 WHERE bit1 >  b'0';
--#
-- source: t/filter_single_col_idx_small.test:77
EXPLAIN SELECT * FROM t1 WHERE bit1 >= b'0';
--#
-- source: t/filter_single_col_idx_small.test:78
EXPLAIN SELECT * FROM t1 WHERE bit1 <  b'0';
--#
-- source: t/filter_single_col_idx_small.test:79
EXPLAIN SELECT * FROM t1 WHERE bit1 <= b'0';
--#
-- source: t/filter_single_col_idx_small.test:80
EXPLAIN SELECT * FROM t1 WHERE bit3 =  b'1';
--#
-- source: t/filter_single_col_idx_small.test:81
EXPLAIN SELECT * FROM t1 WHERE day_of_week;
--#
-- source: t/filter_single_col_idx_small.test:82
EXPLAIN SELECT * FROM t1 WHERE day_of_week =  1;
--#
-- source: t/filter_single_col_idx_small.test:83
EXPLAIN SELECT * FROM t1 WHERE day_of_week IN (1);
--#
-- source: t/filter_single_col_idx_small.test:84
EXPLAIN SELECT * FROM t1 WHERE day_of_week IN (1,2);
--#
-- source: t/filter_single_col_idx_small.test:85
EXPLAIN SELECT * FROM t1 WHERE day_of_week LIKE 'foo';
--#
-- source: t/filter_single_col_idx_small.test:86
EXPLAIN SELECT * FROM t1 WHERE NOT day_of_week = 1;
--#
-- source: t/filter_single_col_idx_small_myisam.test:6
CREATE TABLE t1(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  col4 INT NOT NULL,
  vc VARCHAR(20),
  vc_ft VARCHAR(20),
  KEY(col1_idx),
  KEY(col2_idx),
  FULLTEXT(vc_ft)
) ENGINE=myisam;
--#
-- source: t/filter_single_col_idx_small_myisam.test:18
CREATE TABLE t2(
  col1_idx INT DEFAULT NULL,
  col2_idx INT DEFAULT NULL,
  col3 INT DEFAULT NULL,
  KEY(col1_idx),
  KEY(col2_idx)
) ENGINE=myisam;
--#
-- source: t/fix_priv_tables.test:20
drop table if exists t1,t1aa,t2aa;
--#
-- source: t/fix_priv_tables.test:29
DROP DATABASE IF EXISTS testdb;
--#
-- source: t/fix_priv_tables.test:31
CREATE DATABASE testdb;
--#
-- source: t/fix_priv_tables.test:32
CREATE TABLE testdb.t1 (
  c1 INT,
  c3 INT NOT NULL AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/fix_priv_tables.test:36
CREATE VIEW testdb.v1 AS
        SELECT * FROM testdb.t1;
--#
-- source: t/fix_priv_tables.test:39
CREATE USER 'show_view_tbl'@'localhost', 'select_only_c1'@localhost;
--#
-- source: t/fix_priv_tables.test:40
GRANT CREATE VIEW, SHOW VIEW ON testdb.v1 TO 'show_view_tbl'@'localhost';
--#
-- source: t/fix_priv_tables.test:44
GRANT SELECT(c1) on testdb.v1 to 'select_only_c1'@localhost;
--#
-- source: t/fix_priv_tables.test:45
SHOW GRANTS FOR 'select_only_c1'@'localhost';
--#
-- source: t/fix_priv_tables.test:65
SHOW GRANTS FOR 'show_view_tbl'@'localhost';
--#
-- source: t/fix_priv_tables.test:70
DROP USER 'show_view_tbl'@'localhost';
--#
-- source: t/fix_priv_tables.test:71
DROP USER 'select_only_c1'@'localhost';
--#
-- source: t/fix_priv_tables.test:73
DROP VIEW testdb.v1;
--#
-- source: t/fix_priv_tables.test:74
DROP TABLE testdb.t1;
--#
-- source: t/fix_priv_tables.test:75
DROP DATABASE testdb;
--#
-- source: t/fk_datatypes.test:10
CREATE TABLE pt_bigint (
  id INT PRIMARY KEY,
  p BIGINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:15
CREATE TABLE ct_bigint (
  id INT PRIMARY KEY,
  c BIGINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_bigint(p)
);
--#
-- source: t/fk_datatypes.test:21
CREATE TABLE ct_bigint_uc (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:27
CREATE TABLE ct_bigint_un (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:33
CREATE TABLE ct_bigint_dc (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:39
CREATE TABLE ct_bigint_dn (
  id INT PRIMARY KEY,
  c BIGINT,
  FOREIGN KEY (c) REFERENCES pt_bigint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:45
INSERT INTO pt_bigint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:49
INSERT INTO ct_bigint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:53
DELETE FROM ct_bigint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:55
INSERT INTO ct_bigint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:56
INSERT INTO ct_bigint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:57
INSERT INTO ct_bigint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:58
INSERT INTO ct_bigint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:60
UPDATE pt_bigint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:61
SELECT * FROM ct_bigint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:63
DELETE FROM pt_bigint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:64
SELECT * FROM ct_bigint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:66
UPDATE pt_bigint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:67
SELECT * FROM ct_bigint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:69
DELETE FROM pt_bigint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:70
SELECT * FROM ct_bigint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:73
UPDATE pt_bigint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:76
DELETE FROM pt_bigint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:78
DROP TABLE ct_bigint;
--#
-- source: t/fk_datatypes.test:79
DROP TABLE ct_bigint_uc;
--#
-- source: t/fk_datatypes.test:80
DROP TABLE ct_bigint_dc;
--#
-- source: t/fk_datatypes.test:81
DROP TABLE ct_bigint_un;
--#
-- source: t/fk_datatypes.test:82
DROP TABLE ct_bigint_dn;
--#
-- source: t/fk_datatypes.test:83
DROP TABLE pt_bigint;
--#
-- source: t/fk_datatypes.test:87
CREATE TABLE pt_binary (
  id INT PRIMARY KEY,
  p BINARY(3) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:92
CREATE TABLE ct_binary (
  id INT PRIMARY KEY,
  c BINARY(3) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_binary(p)
);
--#
-- source: t/fk_datatypes.test:98
CREATE TABLE ct_binary_uc (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:104
CREATE TABLE ct_binary_un (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:110
CREATE TABLE ct_binary_dc (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:116
CREATE TABLE ct_binary_dn (
  id INT PRIMARY KEY,
  c BINARY(3),
  FOREIGN KEY (c) REFERENCES pt_binary(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:122
INSERT INTO pt_binary (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:126
INSERT INTO ct_binary (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:130
DELETE FROM ct_binary WHERE id < 9;
--#
-- source: t/fk_datatypes.test:132
INSERT INTO ct_binary_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:133
INSERT INTO ct_binary_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:134
INSERT INTO ct_binary_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:135
INSERT INTO ct_binary_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:137
UPDATE pt_binary SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:138
SELECT id, HEX(c) FROM ct_binary_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:140
DELETE FROM pt_binary WHERE id = 3;
--#
-- source: t/fk_datatypes.test:141
SELECT id, HEX(c) FROM ct_binary_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:143
UPDATE pt_binary SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:144
SELECT id, HEX(c) FROM ct_binary_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:146
DELETE FROM pt_binary WHERE id = 7;
--#
-- source: t/fk_datatypes.test:147
SELECT id, HEX(c) FROM ct_binary_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:150
UPDATE pt_binary SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:153
DELETE FROM pt_binary WHERE id = 10;
--#
-- source: t/fk_datatypes.test:155
DROP TABLE ct_binary;
--#
-- source: t/fk_datatypes.test:156
DROP TABLE ct_binary_uc;
--#
-- source: t/fk_datatypes.test:157
DROP TABLE ct_binary_dc;
--#
-- source: t/fk_datatypes.test:158
DROP TABLE ct_binary_un;
--#
-- source: t/fk_datatypes.test:159
DROP TABLE ct_binary_dn;
--#
-- source: t/fk_datatypes.test:160
DROP TABLE pt_binary;
--#
-- source: t/fk_datatypes.test:164
CREATE TABLE pt_bit (
  id INT PRIMARY KEY,
  p BIT(6) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:169
CREATE TABLE ct_bit (
  id INT PRIMARY KEY,
  c BIT(6) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_bit(p)
);
--#
-- source: t/fk_datatypes.test:175
CREATE TABLE ct_bit_uc (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:181
CREATE TABLE ct_bit_un (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:187
CREATE TABLE ct_bit_dc (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:193
CREATE TABLE ct_bit_dn (
  id INT PRIMARY KEY,
  c BIT(6),
  FOREIGN KEY (c) REFERENCES pt_bit(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:199
INSERT INTO pt_bit (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:203
INSERT INTO ct_bit (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:207
DELETE FROM ct_bit WHERE id < 9;
--#
-- source: t/fk_datatypes.test:209
INSERT INTO ct_bit_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:210
INSERT INTO ct_bit_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:211
INSERT INTO ct_bit_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:212
INSERT INTO ct_bit_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:214
UPDATE pt_bit SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:215
SELECT * FROM ct_bit_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:217
DELETE FROM pt_bit WHERE id = 3;
--#
-- source: t/fk_datatypes.test:218
SELECT * FROM ct_bit_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:220
UPDATE pt_bit SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:221
SELECT * FROM ct_bit_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:223
DELETE FROM pt_bit WHERE id = 7;
--#
-- source: t/fk_datatypes.test:224
SELECT * FROM ct_bit_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:227
UPDATE pt_bit SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:230
DELETE FROM pt_bit WHERE id = 10;
--#
-- source: t/fk_datatypes.test:232
DROP TABLE ct_bit;
--#
-- source: t/fk_datatypes.test:233
DROP TABLE ct_bit_uc;
--#
-- source: t/fk_datatypes.test:234
DROP TABLE ct_bit_dc;
--#
-- source: t/fk_datatypes.test:235
DROP TABLE ct_bit_un;
--#
-- source: t/fk_datatypes.test:236
DROP TABLE ct_bit_dn;
--#
-- source: t/fk_datatypes.test:237
DROP TABLE pt_bit;
--#
-- source: t/fk_datatypes.test:241
CREATE TABLE pt_char (
  id INT PRIMARY KEY,
  p CHAR(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:246
CREATE TABLE ct_char (
  id INT PRIMARY KEY,
  c CHAR(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_char(p)
);
--#
-- source: t/fk_datatypes.test:252
CREATE TABLE ct_char_uc (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:258
CREATE TABLE ct_char_un (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:264
CREATE TABLE ct_char_dc (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:270
CREATE TABLE ct_char_dn (
  id INT PRIMARY KEY,
  c CHAR(20),
  FOREIGN KEY (c) REFERENCES pt_char(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:276
INSERT INTO pt_char (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:288
INSERT INTO ct_char (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:292
INSERT INTO ct_char_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:293
INSERT INTO ct_char_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:294
INSERT INTO ct_char_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:295
INSERT INTO ct_char_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:297
UPDATE pt_char SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:298
SELECT * FROM ct_char_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:300
DELETE FROM pt_char WHERE id = 3;
--#
-- source: t/fk_datatypes.test:301
SELECT * FROM ct_char_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:303
UPDATE pt_char SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:304
SELECT * FROM ct_char_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:306
DELETE FROM pt_char WHERE id = 7;
--#
-- source: t/fk_datatypes.test:307
SELECT * FROM ct_char_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:311
UPDATE pt_char SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:314
DELETE FROM pt_char WHERE id = 10;
--#
-- source: t/fk_datatypes.test:316
SELECT id, p, HEX(p) FROM pt_char ORDER BY id;
--#
-- source: t/fk_datatypes.test:318
DROP TABLE ct_char;
--#
-- source: t/fk_datatypes.test:319
DROP TABLE ct_char_uc;
--#
-- source: t/fk_datatypes.test:320
DROP TABLE ct_char_dc;
--#
-- source: t/fk_datatypes.test:321
DROP TABLE ct_char_un;
--#
-- source: t/fk_datatypes.test:322
DROP TABLE ct_char_dn;
--#
-- source: t/fk_datatypes.test:323
DROP TABLE pt_char;
--#
-- source: t/fk_datatypes.test:327
CREATE TABLE pt_date (
  id INT PRIMARY KEY,
  p DATE NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:332
CREATE TABLE ct_date (
  id INT PRIMARY KEY,
  c DATE NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_date(p)
);
--#
-- source: t/fk_datatypes.test:338
CREATE TABLE ct_date_uc (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:344
CREATE TABLE ct_date_un (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:350
CREATE TABLE ct_date_dc (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:356
CREATE TABLE ct_date_dn (
  id INT PRIMARY KEY,
  c DATE,
  FOREIGN KEY (c) REFERENCES pt_date(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:362
INSERT INTO pt_date (id, p) VALUES
  (1, '1972-01-01'), (2, '1972-01-02'), (3, '1972-01-03'), (4, '1972-01-04'), (5, '1972-01-05'),
  (6, '1972-01-06'), (7, '1972-01-07'), (8, '1972-01-08'), (9, '1972-01-09'), (10, '1972-01-10');
--#
-- source: t/fk_datatypes.test:366
INSERT INTO ct_date (id, c) VALUES (1, '1972-01-09'), (2, '1972-01-10');
--#
-- source: t/fk_datatypes.test:367
INSERT INTO ct_date_uc (id, c) VALUES (1, '1972-01-01'), (2, '1972-01-02');
--#
-- source: t/fk_datatypes.test:368
INSERT INTO ct_date_dc (id, c) VALUES (3, '1972-01-03'), (4, '1972-01-04');
--#
-- source: t/fk_datatypes.test:369
INSERT INTO ct_date_un (id, c) VALUES (5, '1972-01-05'), (6, '1972-01-06');
--#
-- source: t/fk_datatypes.test:370
INSERT INTO ct_date_dn (id, c) VALUES (7, '1972-01-07'), (8, '1972-01-08');
--#
-- source: t/fk_datatypes.test:372
UPDATE pt_date SET p = '1972-01-20' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:373
SELECT * FROM ct_date_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:375
DELETE FROM pt_date WHERE id = 3;
--#
-- source: t/fk_datatypes.test:376
SELECT * FROM ct_date_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:378
UPDATE pt_date SET p = '1972-01-21' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:379
SELECT * FROM ct_date_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:381
DELETE FROM pt_date WHERE id = 7;
--#
-- source: t/fk_datatypes.test:382
SELECT * FROM ct_date_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:385
UPDATE pt_date SET p = '1972-01-22' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:388
DELETE FROM pt_date WHERE id = 10;
--#
-- source: t/fk_datatypes.test:390
DROP TABLE ct_date;
--#
-- source: t/fk_datatypes.test:391
DROP TABLE ct_date_uc;
--#
-- source: t/fk_datatypes.test:392
DROP TABLE ct_date_dc;
--#
-- source: t/fk_datatypes.test:393
DROP TABLE ct_date_un;
--#
-- source: t/fk_datatypes.test:394
DROP TABLE ct_date_dn;
--#
-- source: t/fk_datatypes.test:395
DROP TABLE pt_date;
--#
-- source: t/fk_datatypes.test:399
CREATE TABLE pt_datetime (
  id INT PRIMARY KEY,
  p DATETIME NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:404
CREATE TABLE ct_datetime (
  id INT PRIMARY KEY,
  c DATETIME NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_datetime(p)
);
--#
-- source: t/fk_datatypes.test:410
CREATE TABLE ct_datetime_uc (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:416
CREATE TABLE ct_datetime_un (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:422
CREATE TABLE ct_datetime_dc (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:428
CREATE TABLE ct_datetime_dn (
  id INT PRIMARY KEY,
  c DATETIME,
  FOREIGN KEY (c) REFERENCES pt_datetime(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:434
INSERT INTO pt_datetime (id, p) VALUES
  (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15'), (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15'), (5, '2025-04-05 13:14:15'),
  (6, '2025-04-06 13:14:15'), (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15'), (9, '2025-04-09 13:14:15'), (10, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:438
INSERT INTO ct_datetime (id, c) VALUES (1, '2025-04-09 13:14:15'), (2, '2025-04-10 13:14:15');
--#
-- source: t/fk_datatypes.test:439
INSERT INTO ct_datetime_uc (id, c) VALUES (1, '2025-04-01 13:14:15'), (2, '2025-04-02 13:14:15');
--#
-- source: t/fk_datatypes.test:440
INSERT INTO ct_datetime_dc (id, c) VALUES (3, '2025-04-03 13:14:15'), (4, '2025-04-04 13:14:15');
--#
-- source: t/fk_datatypes.test:441
INSERT INTO ct_datetime_un (id, c) VALUES (5, '2025-04-05 13:14:15'), (6, '2025-04-06 13:14:15');
--#
-- source: t/fk_datatypes.test:442
INSERT INTO ct_datetime_dn (id, c) VALUES (7, '2025-04-07 13:14:15'), (8, '2025-04-08 13:14:15');
--#
-- source: t/fk_datatypes.test:444
UPDATE pt_datetime SET p = '1972-01-20 16:17:18' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:445
SELECT * FROM ct_datetime_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:447
DELETE FROM pt_datetime WHERE id = 3;
--#
-- source: t/fk_datatypes.test:448
SELECT * FROM ct_datetime_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:450
UPDATE pt_datetime SET p = '1972-01-21 18:19:20' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:451
SELECT * FROM ct_datetime_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:453
DELETE FROM pt_datetime WHERE id = 7;
--#
-- source: t/fk_datatypes.test:454
SELECT * FROM ct_datetime_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:457
UPDATE pt_datetime SET p = '1972-01-22 19:20:21' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:460
DELETE FROM pt_datetime WHERE id = 10;
--#
-- source: t/fk_datatypes.test:462
DROP TABLE ct_datetime;
--#
-- source: t/fk_datatypes.test:463
DROP TABLE ct_datetime_uc;
--#
-- source: t/fk_datatypes.test:464
DROP TABLE ct_datetime_dc;
--#
-- source: t/fk_datatypes.test:465
DROP TABLE ct_datetime_un;
--#
-- source: t/fk_datatypes.test:466
DROP TABLE ct_datetime_dn;
--#
-- source: t/fk_datatypes.test:467
DROP TABLE pt_datetime;
--#
-- source: t/fk_datatypes.test:471
CREATE TABLE pt_decimal (
  id INT PRIMARY KEY,
  p DECIMAL(12, 4) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:476
CREATE TABLE ct_decimal (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_decimal(p)
);
--#
-- source: t/fk_datatypes.test:482
CREATE TABLE ct_decimal_uc (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:488
CREATE TABLE ct_decimal_un (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:494
CREATE TABLE ct_decimal_dc (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:500
CREATE TABLE ct_decimal_dn (
  id INT PRIMARY KEY,
  c DECIMAL(12, 4),
  FOREIGN KEY (c) REFERENCES pt_decimal(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:506
INSERT INTO pt_decimal (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:510
INSERT INTO ct_decimal (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:514
DELETE FROM ct_decimal WHERE id < 9;
--#
-- source: t/fk_datatypes.test:516
INSERT INTO ct_decimal_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:517
INSERT INTO ct_decimal_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:518
INSERT INTO ct_decimal_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:519
INSERT INTO ct_decimal_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:521
UPDATE pt_decimal SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:522
SELECT * FROM ct_decimal_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:524
DELETE FROM pt_decimal WHERE id = 3;
--#
-- source: t/fk_datatypes.test:525
SELECT * FROM ct_decimal_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:527
UPDATE pt_decimal SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:528
SELECT * FROM ct_decimal_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:530
DELETE FROM pt_decimal WHERE id = 7;
--#
-- source: t/fk_datatypes.test:531
SELECT * FROM ct_decimal_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:534
UPDATE pt_decimal SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:537
DELETE FROM pt_decimal WHERE id = 10;
--#
-- source: t/fk_datatypes.test:539
DROP TABLE ct_decimal;
--#
-- source: t/fk_datatypes.test:540
DROP TABLE ct_decimal_uc;
--#
-- source: t/fk_datatypes.test:541
DROP TABLE ct_decimal_dc;
--#
-- source: t/fk_datatypes.test:542
DROP TABLE ct_decimal_un;
--#
-- source: t/fk_datatypes.test:543
DROP TABLE ct_decimal_dn;
--#
-- source: t/fk_datatypes.test:544
DROP TABLE pt_decimal;
--#
-- source: t/fk_datatypes.test:548
CREATE TABLE pt_double (
  id INT PRIMARY KEY,
  p DOUBLE(12, 4) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:553
CREATE TABLE ct_double (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_double(p)
);
--#
-- source: t/fk_datatypes.test:559
CREATE TABLE ct_double_uc (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:565
CREATE TABLE ct_double_un (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:571
CREATE TABLE ct_double_dc (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:577
CREATE TABLE ct_double_dn (
  id INT PRIMARY KEY,
  c DOUBLE(12, 4),
  FOREIGN KEY (c) REFERENCES pt_double(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:583
INSERT INTO pt_double (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:587
INSERT INTO ct_double (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:591
DELETE FROM ct_double WHERE id < 9;
--#
-- source: t/fk_datatypes.test:593
INSERT INTO ct_double_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:594
INSERT INTO ct_double_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:595
INSERT INTO ct_double_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:596
INSERT INTO ct_double_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:598
UPDATE pt_double SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:599
SELECT * FROM ct_double_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:601
DELETE FROM pt_double WHERE id = 3;
--#
-- source: t/fk_datatypes.test:602
SELECT * FROM ct_double_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:604
UPDATE pt_double SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:605
SELECT * FROM ct_double_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:607
DELETE FROM pt_double WHERE id = 7;
--#
-- source: t/fk_datatypes.test:608
SELECT * FROM ct_double_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:611
UPDATE pt_double SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:614
DELETE FROM pt_double WHERE id = 10;
--#
-- source: t/fk_datatypes.test:616
DROP TABLE ct_double;
--#
-- source: t/fk_datatypes.test:617
DROP TABLE ct_double_uc;
--#
-- source: t/fk_datatypes.test:618
DROP TABLE ct_double_dc;
--#
-- source: t/fk_datatypes.test:619
DROP TABLE ct_double_un;
--#
-- source: t/fk_datatypes.test:620
DROP TABLE ct_double_dn;
--#
-- source: t/fk_datatypes.test:621
DROP TABLE pt_double;
--#
-- source: t/fk_datatypes.test:625
CREATE TABLE pt_enum (
  id INT PRIMARY KEY,
  p ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:630
CREATE TABLE ct_enum (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m') NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_enum(p)
);
--#
-- source: t/fk_datatypes.test:636
CREATE TABLE ct_enum_uc (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:642
CREATE TABLE ct_enum_un (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:648
CREATE TABLE ct_enum_dc (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:654
CREATE TABLE ct_enum_dn (
  id INT PRIMARY KEY,
  c ENUM('a','b','c','d','e','f','g','h','i','j','k','l','m'),
  FOREIGN KEY (c) REFERENCES pt_enum(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:660
INSERT INTO pt_enum (id, p) VALUES
  (1,'a'), (2,'b'), (3,'c'), (4,'d'), (5,'e'),
  (6,'f'), (7,'g'), (8,'h'), (9,'i'), (10,'j');
--#
-- source: t/fk_datatypes.test:664
INSERT INTO ct_enum (id, c) VALUES (1,'i'), (2,'j');
--#
-- source: t/fk_datatypes.test:665
INSERT INTO ct_enum_uc (id, c) VALUES (1,'a'), (2,'b');
--#
-- source: t/fk_datatypes.test:666
INSERT INTO ct_enum_dc (id, c) VALUES (1,'c'), (2,'d');
--#
-- source: t/fk_datatypes.test:667
INSERT INTO ct_enum_un (id, c) VALUES (1,'e'), (2,'f');
--#
-- source: t/fk_datatypes.test:668
INSERT INTO ct_enum_dn (id, c) VALUES (1,'g'), (2,'h');
--#
-- source: t/fk_datatypes.test:670
UPDATE pt_enum SET p = 'k' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:671
SELECT * FROM ct_enum_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:673
DELETE FROM pt_enum WHERE id = 3;
--#
-- source: t/fk_datatypes.test:674
SELECT * FROM ct_enum_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:676
UPDATE pt_enum SET p = 'l' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:677
SELECT * FROM ct_enum_un;
--#
-- source: t/fk_datatypes.test:679
DELETE FROM pt_enum WHERE id = 7;
--#
-- source: t/fk_datatypes.test:680
SELECT * FROM ct_enum_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:683
UPDATE pt_enum SET p = 'm' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:686
DELETE FROM pt_enum WHERE id = 10;
--#
-- source: t/fk_datatypes.test:688
DROP TABLE ct_enum;
--#
-- source: t/fk_datatypes.test:689
DROP TABLE ct_enum_uc;
--#
-- source: t/fk_datatypes.test:690
DROP TABLE ct_enum_dc;
--#
-- source: t/fk_datatypes.test:691
DROP TABLE ct_enum_un;
--#
-- source: t/fk_datatypes.test:692
DROP TABLE ct_enum_dn;
--#
-- source: t/fk_datatypes.test:693
DROP TABLE pt_enum;
--#
-- source: t/fk_datatypes.test:732
INSERT INTO pt_fixed (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:736
INSERT INTO ct_fixed (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:740
DELETE FROM ct_fixed WHERE id < 9;
--#
-- source: t/fk_datatypes.test:742
INSERT INTO ct_fixed_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:743
INSERT INTO ct_fixed_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:744
INSERT INTO ct_fixed_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:745
INSERT INTO ct_fixed_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:747
UPDATE pt_fixed SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:748
SELECT * FROM ct_fixed_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:750
DELETE FROM pt_fixed WHERE id = 3;
--#
-- source: t/fk_datatypes.test:751
SELECT * FROM ct_fixed_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:753
UPDATE pt_fixed SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:754
SELECT * FROM ct_fixed_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:756
DELETE FROM pt_fixed WHERE id = 7;
--#
-- source: t/fk_datatypes.test:757
SELECT * FROM ct_fixed_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:760
UPDATE pt_fixed SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:763
DELETE FROM pt_fixed WHERE id = 10;
--#
-- source: t/fk_datatypes.test:765
DROP TABLE ct_fixed;
--#
-- source: t/fk_datatypes.test:766
DROP TABLE ct_fixed_uc;
--#
-- source: t/fk_datatypes.test:767
DROP TABLE ct_fixed_dc;
--#
-- source: t/fk_datatypes.test:768
DROP TABLE ct_fixed_un;
--#
-- source: t/fk_datatypes.test:769
DROP TABLE ct_fixed_dn;
--#
-- source: t/fk_datatypes.test:770
DROP TABLE pt_fixed;
--#
-- source: t/fk_datatypes.test:774
CREATE TABLE pt_float (
  id INT PRIMARY KEY,
  p FLOAT(8, 6) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:779
CREATE TABLE ct_float (
  id INT PRIMARY KEY,
  c FLOAT(8, 6) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_float(p)
);
--#
-- source: t/fk_datatypes.test:785
CREATE TABLE ct_float_uc (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:791
CREATE TABLE ct_float_un (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:797
CREATE TABLE ct_float_dc (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:803
CREATE TABLE ct_float_dn (
  id INT PRIMARY KEY,
  c FLOAT(8, 6),
  FOREIGN KEY (c) REFERENCES pt_float(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:809
INSERT INTO pt_float (id, p) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:813
INSERT INTO ct_float (id, c) VALUES
  (1, 1.0), (2, 2.0), (3, 3.0), (4, 4.0), (5, 5.0),
  (6, 6.0), (7, 7.0), (8, 8.0), (9, 9.0), (10, 10.0);
--#
-- source: t/fk_datatypes.test:817
DELETE FROM ct_float WHERE id < 9;
--#
-- source: t/fk_datatypes.test:819
INSERT INTO ct_float_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:820
INSERT INTO ct_float_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:821
INSERT INTO ct_float_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:822
INSERT INTO ct_float_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:824
UPDATE pt_float SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:825
SELECT * FROM ct_float_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:827
DELETE FROM pt_float WHERE id = 3;
--#
-- source: t/fk_datatypes.test:828
SELECT * FROM ct_float_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:830
UPDATE pt_float SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:831
SELECT * FROM ct_float_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:833
DELETE FROM pt_float WHERE id = 7;
--#
-- source: t/fk_datatypes.test:834
SELECT * FROM ct_float_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:837
UPDATE pt_float SET p = 99 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:840
DELETE FROM pt_float WHERE id = 10;
--#
-- source: t/fk_datatypes.test:842
DROP TABLE ct_float;
--#
-- source: t/fk_datatypes.test:843
DROP TABLE ct_float_uc;
--#
-- source: t/fk_datatypes.test:844
DROP TABLE ct_float_dc;
--#
-- source: t/fk_datatypes.test:845
DROP TABLE ct_float_un;
--#
-- source: t/fk_datatypes.test:846
DROP TABLE ct_float_dn;
--#
-- source: t/fk_datatypes.test:847
DROP TABLE pt_float;
--#
-- source: t/fk_datatypes.test:851
CREATE TABLE pt_int (
  id INT PRIMARY KEY,
  p INT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:856
CREATE TABLE ct_int (
  id INT PRIMARY KEY,
  c INT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_int(p)
);
--#
-- source: t/fk_datatypes.test:862
CREATE TABLE ct_int_uc (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:868
CREATE TABLE ct_int_un (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:874
CREATE TABLE ct_int_dc (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:880
CREATE TABLE ct_int_dn (
  id INT PRIMARY KEY,
  c INT,
  FOREIGN KEY (c) REFERENCES pt_int(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:886
INSERT INTO pt_int (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:890
INSERT INTO ct_int (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:894
DELETE FROM ct_int WHERE id < 9;
--#
-- source: t/fk_datatypes.test:896
INSERT INTO ct_int_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:897
INSERT INTO ct_int_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:898
INSERT INTO ct_int_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:899
INSERT INTO ct_int_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:901
UPDATE pt_int SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:902
SELECT * FROM ct_int_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:904
DELETE FROM pt_int WHERE id = 3;
--#
-- source: t/fk_datatypes.test:905
SELECT * FROM ct_int_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:907
UPDATE pt_int SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:908
SELECT * FROM ct_int_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:910
DELETE FROM pt_int WHERE id = 7;
--#
-- source: t/fk_datatypes.test:911
SELECT * FROM ct_int_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:914
UPDATE pt_int SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:917
DELETE FROM pt_int WHERE id = 10;
--#
-- source: t/fk_datatypes.test:919
DROP TABLE ct_int;
--#
-- source: t/fk_datatypes.test:920
DROP TABLE ct_int_uc;
--#
-- source: t/fk_datatypes.test:921
DROP TABLE ct_int_dc;
--#
-- source: t/fk_datatypes.test:922
DROP TABLE ct_int_un;
--#
-- source: t/fk_datatypes.test:923
DROP TABLE ct_int_dn;
--#
-- source: t/fk_datatypes.test:924
DROP TABLE pt_int;
--#
-- source: t/fk_datatypes.test:928
CREATE TABLE pt_mediumint (
  id INT PRIMARY KEY,
  p MEDIUMINT NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:933
CREATE TABLE ct_mediumint (
  id INT PRIMARY KEY,
  c MEDIUMINT NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p)
);
--#
-- source: t/fk_datatypes.test:939
CREATE TABLE ct_mediumint_uc (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:945
CREATE TABLE ct_mediumint_un (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:951
CREATE TABLE ct_mediumint_dc (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:957
CREATE TABLE ct_mediumint_dn (
  id INT PRIMARY KEY,
  c MEDIUMINT,
  FOREIGN KEY (c) REFERENCES pt_mediumint(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:963
INSERT INTO pt_mediumint (id, p) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:967
INSERT INTO ct_mediumint (id, c) VALUES
  (1, 1), (2, 2), (3, 3), (4, 4), (5, 5),
  (6, 6), (7, 7), (8, 8), (9, 9), (10, 10);
--#
-- source: t/fk_datatypes.test:971
DELETE FROM ct_mediumint WHERE id < 9;
--#
-- source: t/fk_datatypes.test:973
INSERT INTO ct_mediumint_uc (id, c) VALUES (1, 1), (2, 2);
--#
-- source: t/fk_datatypes.test:974
INSERT INTO ct_mediumint_dc (id, c) VALUES (3, 3), (4, 4);
--#
-- source: t/fk_datatypes.test:975
INSERT INTO ct_mediumint_un (id, c) VALUES (5, 5), (6, 6);
--#
-- source: t/fk_datatypes.test:976
INSERT INTO ct_mediumint_dn (id, c) VALUES (7, 7), (8, 8);
--#
-- source: t/fk_datatypes.test:978
UPDATE pt_mediumint SET p = 42 WHERE id = 1;
--#
-- source: t/fk_datatypes.test:979
SELECT * FROM ct_mediumint_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:981
DELETE FROM pt_mediumint WHERE id = 3;
--#
-- source: t/fk_datatypes.test:982
SELECT * FROM ct_mediumint_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:984
UPDATE pt_mediumint SET p = 55 WHERE id = 5;
--#
-- source: t/fk_datatypes.test:985
SELECT * FROM ct_mediumint_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:987
DELETE FROM pt_mediumint WHERE id = 7;
--#
-- source: t/fk_datatypes.test:988
SELECT * FROM ct_mediumint_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:991
UPDATE pt_mediumint SET p = 56 WHERE id = 9;
--#
-- source: t/fk_datatypes.test:994
DELETE FROM pt_mediumint WHERE id = 10;
--#
-- source: t/fk_datatypes.test:996
DROP TABLE ct_mediumint;
--#
-- source: t/fk_datatypes.test:997
DROP TABLE ct_mediumint_uc;
--#
-- source: t/fk_datatypes.test:998
DROP TABLE ct_mediumint_dc;
--#
-- source: t/fk_datatypes.test:999
DROP TABLE ct_mediumint_un;
--#
-- source: t/fk_datatypes.test:1000
DROP TABLE ct_mediumint_dn;
--#
-- source: t/fk_datatypes.test:1001
DROP TABLE pt_mediumint;
--#
-- source: t/fk_datatypes.test:1005
CREATE TABLE pt_nchar (
  id INT PRIMARY KEY,
  p NCHAR(20) NOT NULL UNIQUE
);
--#
-- source: t/fk_datatypes.test:1010
CREATE TABLE ct_nchar (
  id INT PRIMARY KEY,
  c NCHAR(20) NOT NULL,
  FOREIGN KEY (c) REFERENCES pt_nchar(p)
);
--#
-- source: t/fk_datatypes.test:1016
CREATE TABLE ct_nchar_uc (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON UPDATE CASCADE
);
--#
-- source: t/fk_datatypes.test:1022
CREATE TABLE ct_nchar_un (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON UPDATE SET NULL
);
--#
-- source: t/fk_datatypes.test:1028
CREATE TABLE ct_nchar_dc (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON DELETE CASCADE
);
--#
-- source: t/fk_datatypes.test:1034
CREATE TABLE ct_nchar_dn (
  id INT PRIMARY KEY,
  c NCHAR(20),
  FOREIGN KEY (c) REFERENCES pt_nchar(p) ON DELETE SET NULL
);
--#
-- source: t/fk_datatypes.test:1040
INSERT INTO pt_nchar (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1052
INSERT INTO ct_nchar (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1056
INSERT INTO ct_nchar_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:1057
INSERT INTO ct_nchar_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:1058
INSERT INTO ct_nchar_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:1059
INSERT INTO ct_nchar_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:1062
UPDATE pt_nchar SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1063
SELECT * FROM ct_nchar_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1065
DELETE FROM pt_nchar WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1066
SELECT * FROM ct_nchar_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1068
UPDATE pt_nchar SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1069
SELECT * FROM ct_nchar_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1071
DELETE FROM pt_nchar WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1072
SELECT * FROM ct_nchar_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1076
UPDATE pt_nchar SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1079
DELETE FROM pt_nchar WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1081
SELECT id, p, HEX(p) FROM pt_nchar ORDER BY id;
--#
-- source: t/fk_datatypes.test:1083
DROP TABLE ct_nchar;
--#
-- source: t/fk_datatypes.test:1084
DROP TABLE ct_nchar_uc;
--#
-- source: t/fk_datatypes.test:1085
DROP TABLE ct_nchar_dc;
--#
-- source: t/fk_datatypes.test:1086
DROP TABLE ct_nchar_un;
--#
-- source: t/fk_datatypes.test:1087
DROP TABLE ct_nchar_dn;
--#
-- source: t/fk_datatypes.test:1088
DROP TABLE pt_nchar;
--#
-- source: t/fk_datatypes.test:1127
INSERT INTO pt_nvarchar (id, p) VALUES
  (1, X'61'),
  (2, X'61C3A1'),
  (3, X'61C3A162'),
  (4, X'61C3A16263'),
  (5, X'61C3A16263C3A7'),
  (6, X'61C3A16263C3A765'),
  (7, X'61C3A16263C3A765C3AA'),
  (8, X'61C3A16263C3A765C3AAC3AB'),
  (9, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (10, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1139
INSERT INTO ct_nvarchar (id, c) VALUES
  (7, X'61C3A16263C3A765C3AAC3ABE282AC'),
  (8, X'61C3A16263C3A765C3AAC3ABE282ACC4B0');
--#
-- source: t/fk_datatypes.test:1143
INSERT INTO ct_nvarchar_uc (id, c) VALUES (1, 'a'), (2, X'61C3A1');
--#
-- source: t/fk_datatypes.test:1144
INSERT INTO ct_nvarchar_dc (id, c) VALUES (3, X'61C3A162'), (4, X'61C3A16263');
--#
-- source: t/fk_datatypes.test:1145
INSERT INTO ct_nvarchar_un (id, c) VALUES (5, X'61C3A16263C3A7'), (6, X'61C3A16263C3A765');
--#
-- source: t/fk_datatypes.test:1146
INSERT INTO ct_nvarchar_dn (id, c) VALUES (7, X'61C3A16263C3A765C3AA'), (8, X'61C3A16263C3A765C3AAC3AB');
--#
-- source: t/fk_datatypes.test:1149
UPDATE pt_nvarchar SET p = 'updated' WHERE id = 1;
--#
-- source: t/fk_datatypes.test:1150
SELECT * FROM ct_nvarchar_uc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1152
DELETE FROM pt_nvarchar WHERE id = 3;
--#
-- source: t/fk_datatypes.test:1153
SELECT * FROM ct_nvarchar_dc ORDER BY id;
--#
-- source: t/fk_datatypes.test:1155
UPDATE pt_nvarchar SET p = 'upd to null' WHERE id = 5;
--#
-- source: t/fk_datatypes.test:1156
SELECT * FROM ct_nvarchar_un ORDER BY id;
--#
-- source: t/fk_datatypes.test:1158
DELETE FROM pt_nvarchar WHERE id = 7;
--#
-- source: t/fk_datatypes.test:1159
SELECT * FROM ct_nvarchar_dn ORDER BY id;
--#
-- source: t/fk_datatypes.test:1163
UPDATE pt_nvarchar SET p = 'can''t' WHERE id = 9;
--#
-- source: t/fk_datatypes.test:1166
DELETE FROM pt_nvarchar WHERE id = 10;
--#
-- source: t/fk_datatypes.test:1168
SELECT id, p, HEX(p) FROM pt_nvarchar ORDER BY id;
--#
-- source: t/fk_datatypes.test:1170
DROP TABLE ct_nvarchar;
