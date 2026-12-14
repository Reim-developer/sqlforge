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
-- source: t/subselect_innodb.test:285
INSERT INTO t4 VALUES("91d4d595478211d497b40010a4ef934d", "__PmcSystemDefaultType", "The type for all the default available fields", NULL, "2003-06-05 16:30:00", "System", "1");
--#
-- source: t/subselect_innodb.test:286
INSERT INTO t4 VALUES("c373e9f59cf15a59b08a444553544200", "NoFieldDocType", "plain doc type", NULL, "2003-06-06 07:48:40", "admin", NULL);
--#
-- source: t/subselect_innodb.test:287
INSERT INTO t4 VALUES("c373e9f59cf15a5c6a99444553544200", "Movie Review", "This doc type is for movie reviews", "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\r\n<props autocheckin=\"false\" autopublish=\"false\" binary=\"choice\" categories=\"none\" cleanup=\"false\" folder=\"none\"><![CDATA[Doc type for cm tests]]></props>\r\n", "2003-06-06 07:48:40", "admin", NULL);
--#
-- source: t/subselect_innodb.test:289
INSERT INTO t4 VALUES("c373e9f59cf15a695d47444553544200", "Movie", NULL, NULL, "2003-06-06 07:48:41", "admin", NULL);
--#
-- source: t/subselect_innodb.test:290
INSERT INTO t4 VALUES("c373e9f5ad079174ff17444553544200", "Discussion", NULL, NULL, "2003-06-09 10:51:25", "admin", NULL);
--#
-- source: t/subselect_innodb.test:291
INSERT INTO t4 VALUES("c373e9f5ad0791da7e2b444553544200", "Books", "list of recommended books", "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\r\n<props autocheckin=\"false\" autopublish=\"false\" binary=\"choice\" categories=\"none\" cleanup=\"false\" folder=\"none\"><![CDATA[Doc type for cm tests]]><![CDATA[Doc type for book tests]]></props>\r\n", "2003-06-09 10:51:40", "admin", NULL);
--#
-- source: t/subselect_innodb.test:306
SELECT t2.*, t4.DOCTYPENAME, t1.CONTENTSIZE,t1.MIMETYPE FROM t2 INNER JOIN t4 ON t2.DOCTYPEID = t4.DOCTYPEID LEFT OUTER JOIN t1 ON t2.DOCID = t1.DOCID WHERE t2.FOLDERID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID='2f6161e879db43c1a5b82c21ddc49089' AND t3.FOLDERNAME = 'Level1') AND t3.FOLDERNAME = 'Level2') AND t3.FOLDERNAME = 'Level3') AND t3.FOLDERNAME = 'CopiedFolder') AND t3.FOLDERNAME = 'Movie Reviews') AND t2.DOCNAME = 'Last Discussion';
--#
-- source: t/subselect_innodb.test:308
EXPLAIN SELECT t2.*, t4.DOCTYPENAME, t1.CONTENTSIZE,t1.MIMETYPE FROM t2 INNER JOIN t4 ON t2.DOCTYPEID = t4.DOCTYPEID LEFT OUTER JOIN t1 ON t2.DOCID = t1.DOCID WHERE t2.FOLDERID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID IN(SELECT t3.FOLDERID FROM t3 WHERE t3.PARENTID='2f6161e879db43c1a5b82c21ddc49089' AND t3.FOLDERNAME = 'Level1') AND t3.FOLDERNAME = 'Level2') AND t3.FOLDERNAME = 'Level3') AND t3.FOLDERNAME = 'CopiedFolder') AND t3.FOLDERNAME = 'Movie Reviews') AND t2.DOCNAME = 'Last Discussion';
--#
-- source: t/subselect_innodb.test:313
CREATE TABLE t1 (
  school_name varchar(45) NOT NULL,
  country varchar(45) NOT NULL,    
  funds_requested float NOT NULL,
  schooltype varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: t/subselect_innodb.test:320
insert into t1 values ("the school", "USA", 1200, "Human");
--#
-- source: t/subselect_innodb.test:322
select count(country) as countrycount, sum(funds_requested) as smcnt,
       country, (select sum(funds_requested) from t1) as total_funds
from t1
group by country;
--#
-- source: t/subselect_innodb.test:337
CREATE TABLE `t1` (
  `t3_id` int NOT NULL,
  `t1_id` int NOT NULL,
  PRIMARY KEY  (`t1_id`)
);
--#
-- source: t/subselect_innodb.test:342
CREATE TABLE `t2` (
  `t2_id` int NOT NULL,
  `t1_id` int NOT NULL,
  `b` int NOT NULL,
  PRIMARY KEY  (`t2_id`),
  UNIQUE KEY `idx_t2_t1_b` (`t1_id`,`b`)
) ENGINE=InnoDB;
--#
-- source: t/subselect_innodb.test:349
CREATE TABLE `t3` (
  `t3_id` int NOT NULL
);
--#
-- source: t/subselect_innodb.test:352
INSERT INTO `t3` VALUES (3);
--#
-- source: t/subselect_innodb.test:353
select
  (SELECT rs.t2_id
   FROM t2 rs
   WHERE rs.t1_id=
     (SELECT lt.t1_id
      FROM t1 lt
      WHERE lt.t3_id=a.t3_id)
   ORDER BY b DESC LIMIT 1)
from t3 AS a;
--#
-- source: t/subselect_innodb.test:367
create procedure p1()
begin
  declare done int default 3;
  repeat
    select
      (SELECT rs.t2_id
       FROM t2 rs
       WHERE rs.t1_id=
         (SELECT lt.t1_id
          FROM t1 lt
          WHERE lt.t3_id=a.t3_id)
       ORDER BY b DESC LIMIT 1) as x
    from t3 AS a;
    set done= done-1;
  until done <= 0 end repeat;
end//
delimiter ;//
call p1();
call p1();
call p1();
drop procedure p1;
drop tables t1,t2,t3;





CREATE TABLE t1 (a int(10) , PRIMARY KEY (a)) Engine=InnoDB;
INSERT INTO t1 VALUES (1),(2);

CREATE TABLE t2 (a int(10), PRIMARY KEY (a)) Engine=InnoDB;
INSERT INTO t2 VALUES (1);

CREATE TABLE t3 (a int(10), b int(10), c int(10),
                PRIMARY KEY (a)) Engine=InnoDB;
INSERT INTO t3 VALUES (1,2,1);

SELECT t1.* FROM t1 WHERE (SELECT COUNT(*) FROM t3,t2 WHERE t3.c=t2.a 
                           and t2.a='1' AND t1.a=t3.b) > 0;

DROP TABLE t1,t2,t3;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (
  col_time_key time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO t1 VALUES ('17:53:30','2005-11-10 12:40:29','h');
INSERT INTO t1 VALUES ('11:35:49','2009-04-25 00:00:00','b');
INSERT INTO t1 VALUES (NULL,'2002-11-27 00:00:00','s');
INSERT INTO t1 VALUES ('06:01:40','2004-01-26 20:32:32','e');
INSERT INTO t1 VALUES ('05:45:11','2007-10-26 11:41:40','j');
INSERT INTO t1 VALUES ('00:00:00','2005-10-07 00:00:00','e');
INSERT INTO t1 VALUES ('00:00:00','2000-07-15 05:00:34','f');
INSERT INTO t1 VALUES ('06:11:01','2000-04-03 16:33:32','v');
INSERT INTO t1 VALUES ('13:02:46',NULL,'x');
INSERT INTO t1 VALUES ('21:44:25','2001-04-25 01:26:12','m');
INSERT INTO t1 VALUES ('22:43:58','2000-12-27 00:00:00','c');

CREATE TABLE t2 (
  col_time_key time DEFAULT NULL,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar_nokey varchar(1) DEFAULT NULL,
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

INSERT INTO t2 VALUES ('11:28:45','2004-10-11 18:13:16','w');

SELECT col_time_key, col_datetime_key
FROM 
( SELECT * FROM t1 ) AS table1 
HAVING ( 'r' , 'e' ) IN 
  ( SELECT col_varchar_nokey , col_varchar_nokey FROM t2 )
ORDER BY col_datetime_key 
LIMIT 10;

DROP TABLE t1;
DROP TABLE t2;

--echo 

--echo 
--echo 
--echo 

CREATE TABLE t1(a date, b int, unique(b), unique(a), key(b)) engine=innodb;
INSERT INTO t1 VALUES ('2011-05-13', 0);
SELECT * FROM t1 WHERE b < (SELECT CAST(a as date) FROM t1 GROUP BY a); 
DROP TABLE t1;


--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT) ENGINE=INNODB;
INSERT INTO t1 VALUES (0);
CREATE TABLE t2 (d BINARY(2), PRIMARY KEY (d(1)), UNIQUE KEY (d)) ENGINE=INNODB;

SELECT 1 FROM t1 WHERE NOT EXISTS
(SELECT 1 FROM t2 WHERE d = (SELECT d FROM t2 WHERE a >= 1) ORDER BY d);

EXPLAIN SELECT 1 FROM t1 WHERE NOT EXISTS
(SELECT 1 FROM t2 WHERE d = (SELECT d FROM t2 WHERE a >= 1) ORDER BY d);

DROP TABLE t2;

CREATE TABLE t2 (b INT, c INT, UNIQUE KEY (b), UNIQUE KEY (b, c )) ENGINE=INNODB;
INSERT INTO t2 VALUES (1, 1);

SELECT 1 FROM t1
WHERE a != (SELECT 1 FROM t2 WHERE a <=> b OR a > '' AND 6 = 7 ORDER BY b, c);

DROP TABLE t1, t2;
SET sql_mode = default;
--#
-- source: t/sum_distinct-big.test:38
SELECT AVG(DISTINCT id) FROM t1 GROUP BY id % 13;
--#
-- source: t/sum_distinct-big.test:39
SELECT SUM(DISTINCT id)/COUNT(DISTINCT id) FROM t1 GROUP BY id % 13;
--#
-- source: t/sum_distinct-big.test:42
INSERT INTO t1 SELECT id+2048 FROM t1;
--#
-- source: t/sum_distinct-big.test:43
INSERT INTO t1 SELECT id+4096 FROM t1;
--#
-- source: t/sum_distinct-big.test:44
INSERT INTO t1 SELECT id+8192 FROM t1;
--#
-- source: t/sum_distinct-big.test:45
INSERT INTO t2 SELECT id FROM t1 ORDER BY id*rand();
--#
-- source: t/sum_distinct-big.test:49
SELECT SUM(DISTINCT id) sm FROM t1;
--#
-- source: t/sum_distinct-big.test:50
SELECT SUM(DISTINCT id) sm FROM t2;
--#
-- source: t/sum_distinct-big.test:51
SELECT SUM(DISTINCT id) sm FROM t1 group by id % 13;
--#
-- source: t/sum_distinct-big.test:57
SET max_heap_table_size=16384;
--#
-- source: t/sum_distinct-big.test:62
SHOW variables LIKE 'max_heap_table_size';
--#
-- source: t/sum_distinct-big.test:66
SELECT SUM(DISTINCT id) sm FROM t1 GROUP BY id % 13;
--#
-- source: t/sum_distinct.test:9
CREATE TABLE t1 (
  id INTEGER NOT NULL PRIMARY KEY AUTO_INCREMENT,
  gender CHAR(1),
  name VARCHAR(20)
);
--#
-- source: t/sum_distinct.test:18
SELECT SUM(DISTINCT LENGTH(name)) s1 FROM t1;
--#
-- source: t/sum_distinct.test:23
INSERT INTO t1 (gender, name) VALUES (NULL, NULL);
--#
-- source: t/sum_distinct.test:32
INSERT INTO t1 (gender, name) VALUES ('F', 'Helen'), ('F', 'Anastasia'),
('F', 'Katherine'), ('F', 'Margo'), ('F', 'Magdalene'), ('F', 'Mary');
--#
-- source: t/sum_distinct.test:35
CREATE TABLE t2 SELECT name FROM t1;
--#
-- source: t/sum_distinct.test:37
SELECT (SELECT SUM(DISTINCT LENGTH(name)) FROM t1) FROM t2;
--#
-- source: t/sum_distinct.test:41
INSERT INTO t1 (gender, name) VALUES ('F', 'Eva'), ('F', 'Sofia'),
('F', 'Sara'), ('F', 'Golda'), ('F', 'Toba'), ('F', 'Victory'),
('F', 'Faina'), ('F', 'Miriam'), ('F', 'Beki'), ('F', 'America'),
('F', 'Susan'), ('F', 'Glory'), ('F', 'Priscilla'), ('F', 'Rosmary'),
('F', 'Rose'), ('F', 'Margareth'), ('F', 'Elizabeth'), ('F', 'Meredith'),
('F', 'Julie'), ('F', 'Xenia'), ('F', 'Zena'), ('F', 'Olga'),
('F', 'Brunhilda'), ('F', 'Nataly'), ('F', 'Lara'), ('F', 'Svetlana'),
('F', 'Grethem'), ('F', 'Irene');
--#
-- source: t/sum_distinct.test:50
SELECT
  SUM(DISTINCT LENGTH(name)) s1,
  SUM(DISTINCT LENGTH(SUBSTRING(name, 1, 4))) s3
FROM t1;
--#
-- source: t/sum_distinct.test:55
SELECT
  SUM(DISTINCT LENGTH(g1.name)) s1,
  SUM(DISTINCT LENGTH(SUBSTRING(g3.name, 1, 4))) s3
FROM t1 g1, t1 g2, t1 g3;
--#
-- source: t/sum_distinct.test:61
SELECT
  SUM(DISTINCT LENGTH(g1.name)) s1,
  SUM(DISTINCT LENGTH(SUBSTRING(g3.name, 1, 4))) s3
FROM t1 g1, t1 g2, t1 g3 GROUP BY LENGTH(SUBSTRING(g3.name, 5, 10));
--#
-- source: t/sum_distinct.test:70
SELECT SQL_BUFFER_RESULT
  SUM(DISTINCT LENGTH(name)) s1,
  SUM(DISTINCT LENGTH(SUBSTRING(name, 1, 4))) s3
FROM t1;
--#
-- source: t/sum_distinct.test:75
SELECT SQL_BUFFER_RESULT
  SUM(DISTINCT LENGTH(g1.name)) s1,
  SUM(DISTINCT LENGTH(SUBSTRING(g3.name, 1, 4))) s3
FROM t1 g1, t1 g2, t1 g3 GROUP BY LENGTH(SUBSTRING(g3.name, 5, 10));
--#
-- source: t/sum_distinct.test:83
CREATE TABLE t2 AS SELECT id, gender,name FROM t1
ORDER BY LENGTH(name) DESC LIMIT 1;
--#
-- source: t/sum_distinct.test:86
SELECT SUM(DISTINCT SUBSTRING(NAME, 1, 3)) s2
FROM t2;
--#
-- source: t/sum_distinct.test:89
SELECT
  SUM(DISTINCT SUBSTRING(g2.name, 1, 3)) s2
FROM t2 g1, t2 g2, t2 g3;
--#
-- source: t/sum_distinct.test:93
SELECT
  SUM(DISTINCT SUBSTRING(g2.name, 1, 3)) s2
FROM t2 g1, t2 g2, t2 g3 GROUP BY LENGTH(SUBSTRING(g3.name, 5, 10));
--#
-- source: t/sum_distinct.test:97
SELECT SQL_BUFFER_RESULT
  SUM(DISTINCT SUBSTRING(g2.name, 1, 3)) s2
FROM t2 g1, t2 g2, t2 g3 GROUP BY LENGTH(SUBSTRING(g3.name, 5, 10));
--#
-- source: t/sum_distinct.test:101
SELECT SQL_BUFFER_RESULT
  SUM(DISTINCT SUBSTRING(NAME, 1, 3)) s2
FROM t2;
--#
-- source: t/sum_distinct.test:110
SET @l=1;
--#
-- source: t/sum_distinct.test:111
UPDATE t1 SET name=CONCAT(name, @l:=@l+1);
--#
-- source: t/sum_distinct.test:113
SELECT SUM(DISTINCT RIGHT(name, 1)) FROM t1;
--#
-- source: t/sum_distinct.test:117
SELECT SUM(DISTINCT id) FROM t1;
--#
-- source: t/sum_distinct.test:118
SELECT SUM(DISTINCT id % 11) FROM t1;
--#
-- source: t/sum_distinct.test:125
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  int_key int(11) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY int_key (int_key)
);
--#
-- source: t/sum_distinct.test:131
INSERT INTO t1 VALUES (1,10);
--#
-- source: t/sum_distinct.test:133
CREATE TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  time_nokey time DEFAULT NULL,
  datetime_key time DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY datetime_key (datetime_key)
);
--#
-- source: t/sum_distinct.test:140
INSERT INTO t2 VALUES (1,'18:19:29',NOW());
--#
-- source: t/sum_distinct.test:142
SELECT * FROM t1 WHERE int_key IN ( SELECT SUM(DISTINCT pk) FROM t2 WHERE time_nokey = datetime_key );
--#
-- source: t/sum_distinct.test:143
SELECT * FROM t1 WHERE int_key IN ( SELECT AVG(DISTINCT pk) FROM t2 WHERE time_nokey = datetime_key );
--#
-- source: t/sum_distinct.test:149
SELECT SUM(         SUBSTRING("text", 1, 3)) FROM dual;
--#
-- source: t/sum_distinct.test:151
SELECT SUM(DISTINCT SUBSTRING("text", 1, 3)) FROM dual;
--#
-- source: t/sum_distinct.test:156
SELECT SUM(b'1100'), SUM(DISTINCT b'1100');
--#
-- source: t/symlink.test:9
drop table if exists t1,t2,t7,t8,t9;
--#
-- source: t/symlink.test:17
create table t1 (a int not null auto_increment, b char(16) not null, primary key (a)) engine=myisam;
--#
-- source: t/symlink.test:18
create table t2 (a int not null auto_increment, b char(16) not null, primary key (a)) engine=myisam;
--#
-- source: t/symlink.test:19
insert into t1 (b) values ("test"),("test1"),("test2"),("test3");
--#
-- source: t/symlink.test:20
insert into t2 (b) select b from t1;
--#
-- source: t/symlink.test:21
insert into t1 (b) select b from t2;
--#
-- source: t/symlink.test:47
engine=myisam data directory="$MYSQLTEST_VARDIR/tmp" index directory="$MYSQLTEST_VARDIR/run";
--#
-- source: t/symlink.test:49
insert into t9 select * from t1;
--#
-- source: t/symlink.test:50
check table t9;
--#
-- source: t/symlink.test:51
optimize table t9;
--#
-- source: t/symlink.test:52
repair table t9;
--#
-- source: t/symlink.test:53
alter table t9 add column c int not null;
--#
-- source: t/symlink.test:56
show create table t9;
--#
-- source: t/symlink.test:59
alter table t9 rename t8, add column d int not null;
--#
-- source: t/symlink.test:60
alter table t8 rename t7;
--#
-- source: t/symlink.test:61
rename table t7 to t9;
--#
-- source: t/symlink.test:71
SHOW CREATE TABLE t9;
--#
-- source: t/symlink.test:79
create table mysqltest.t9 (a int not null auto_increment, b char(16) not null, primary key (a)) 
engine=myisam index directory="/this-dir-does-not-exist";
--#
-- source: t/symlink.test:83
create table mysqltest.t9 (a int not null auto_increment, b char(16) not null, primary key (a)) 
engine=myisam index directory="not-hard-path";
--#
-- source: t/symlink.test:90
engine=myisam index directory="$MYSQLTEST_VARDIR/run";
--#
-- source: t/symlink.test:96
engine=myisam data directory="$MYSQLTEST_VARDIR/tmp";
--#
-- source: t/symlink.test:101
alter table t9 rename mysqltest.t9;
--#
-- source: t/symlink.test:102
select count(*) from mysqltest.t9;
--#
-- source: t/symlink.test:104
show create table mysqltest.t9;
--#
-- source: t/symlink.test:111
create table t1 (a int not null) engine=myisam;
--#
-- source: t/symlink.test:188
SET SESSION keep_files_on_create = TRUE;
--#
-- source: t/symlink.test:193
CREATE TABLE t1 (a INT) ENGINE MYISAM;
--#
-- source: t/symlink.test:197
SET SESSION keep_files_on_create = FALSE;
--#
-- source: t/symlink.test:215
INDEX DIRECTORY='$MYSQLD_DATADIR/mysql';
--#
-- source: t/symlink.test:223
DATA DIRECTORY='$MYSQLD_DATADIR/test';
--#
-- source: t/symlink.test:231
DATA DIRECTORY='$MYSQLD_DATADIR/';
--#
-- source: t/symlink.test:239
INDEX DIRECTORY='$MYSQLD_DATADIR';
--#
-- source: t/symlink.test:247
INDEX DIRECTORY='$MYSQLTEST_VARDIR/master-data_var';
--#
-- source: t/symlink.test:254
SET @OLD_SQL_MODE=@@SQL_MODE, @@SQL_MODE='NO_DIR_IN_CREATE';
--#
-- source: t/symlink.test:265
CREATE TABLE schema1.t1 (a INT, b INT) ENGINE=MYISAM;
--#
-- source: t/symlink.test:266
INSERT INTO schema1.t1 VALUES(1,1);
--#
-- source: t/symlink.test:267
INSERT INTO schema1.t1 VALUES(2,2);
--#
-- source: t/symlink.test:271
INDEX DIRECTORY='$MYSQL_TMP_DIR/mysql';
--#
-- source: t/symlink.test:281
SELECT * FROM schema1.t1;
--#
-- source: t/symlink.test:283
DROP SCHEMA schema1;
--#
-- source: t/symlink.test:297
data directory="$MYSQLTEST_VARDIR/tmp"
      index directory="$MYSQLTEST_VARDIR/run";
--#
-- source: t/symlink.test:314
CREATE DATABASE x;
--#
-- source: t/symlink.test:315
USE x;
--#
-- source: t/symlink.test:316
DROP DATABASE x;
--#
-- source: t/symlink.test:320
DATA DIRECTORY "$MYSQLTEST_VARDIR/tmp";
--#
-- source: t/synchronization.test:21
CREATE TABLE t1 (x1 INT);
--#
-- source: t/sys_accounts_auth_upgrade.test:12
UPDATE mysql.user SET plugin='mysql_native_password', authentication_string='*THISISNOTAVALIDPASSWORDTHATCANBEUSEDHERE' WHERE user='mysql.sys';
--#
-- source: t/sys_accounts_auth_upgrade.test:13
UPDATE mysql.user SET plugin='mysql_native_password', authentication_string='*THISISNOTAVALIDPASSWORDTHATCANBEUSEDHERE' WHERE user='mysql.session';
--#
-- source: t/sys_accounts_auth_upgrade.test:19
SELECT user,plugin,authentication_string,account_locked FROM mysql.user WHERE USER='mysql.sys';
--#
-- source: t/sys_accounts_auth_upgrade.test:20
SELECT user,plugin,authentication_string,account_locked FROM mysql.user WHERE USER='mysql.session';
--#
-- source: t/sysdate_is_now.test:10
set timestamp=1;
--#
-- source: t/system_mysql_db_refs.test:6
set @name="This is a very long string, that mustn't find room in a system field like Table_name. Thus it should be cut by the actual size of the field. So we can use this string to find out the actual length of the field and to use it in any compare queries";
--#
-- source: t/system_mysql_db_refs.test:12
create table test_db select * from mysql.db;
--#
-- source: t/system_mysql_db_refs.test:13
delete from test_db;
--#
-- source: t/system_mysql_db_refs.test:15
insert into test_db (Host,Db,User) values (@name,@name,@name);
--#
-- source: t/system_mysql_db_refs.test:18
create table test_user select * from mysql.user;
--#
-- source: t/system_mysql_db_refs.test:19
delete from test_user;
--#
-- source: t/system_mysql_db_refs.test:21
insert into test_user (Host,User) values (@name,@name);
--#
-- source: t/system_mysql_db_refs.test:24
create table test_func select * from mysql.func;
--#
-- source: t/system_mysql_db_refs.test:25
delete from test_func;
--#
-- source: t/system_mysql_db_refs.test:27
insert into test_func (name) values (@name);
--#
-- source: t/system_mysql_db_refs.test:30
create table test_tables_priv select * from mysql.tables_priv;
--#
-- source: t/system_mysql_db_refs.test:31
delete from test_tables_priv;
--#
-- source: t/system_mysql_db_refs.test:33
insert into test_tables_priv (Host,Db,User,Table_name) values (@name,@name,@name,@name);
--#
-- source: t/system_mysql_db_refs.test:36
create table test_columns_priv select * from mysql.columns_priv;
--#
-- source: t/system_mysql_db_refs.test:37
delete from test_columns_priv;
--#
-- source: t/system_mysql_db_refs.test:39
insert into test_columns_priv (Host,Db,User,Table_name,Column_name) values (@name,@name,@name,@name,@name);
--#
-- source: t/system_mysql_db_refs.test:44
select
 if(isnull(test_db.Host),'WRONG!!!','ok') as test_db_Host,
 if(isnull(test_user.Host),'WRONG!!!','ok') as test_user_Host,
 if(isnull(test_tables_priv.Host),'WRONG!!!','ok') as test_tables_priv_Host,
 if(isnull(test_columns_priv.Host),'WRONG!!!','ok') as test_columns_priv_Host

from      test_db
left join test_user         on test_db.Host=test_user.Host
left join test_tables_priv  on test_db.Host=test_tables_priv.Host
left join test_columns_priv on test_db.Host=test_columns_priv.Host;
--#
-- source: t/system_mysql_db_refs.test:57
select
 if(isnull(test_db.Db),'WRONG!!!','ok') as test_db_Db,
 if(isnull(test_tables_priv.Db),'WRONG!!!','ok') as test_tables_priv_Db,
 if(isnull(test_columns_priv.Db),'WRONG!!!','ok') as est_columns_priv_Db

from      test_db
left join test_tables_priv  on test_db.Db=test_tables_priv.Db
left join test_columns_priv on test_db.Db=test_columns_priv.Db;
--#
-- source: t/system_mysql_db_refs.test:68
select
 if(isnull(test_db.User),'WRONG!!!','ok') as test_db_User,
 if(isnull(test_user.User),'WRONG!!!','ok') as test_user_User,
 if(isnull(test_tables_priv.User),'WRONG!!!','ok') as test_tables_priv_User,
 if(isnull(test_columns_priv.User),'WRONG!!!','ok') as test_columns_priv_User

from      test_db
left join test_user         on test_db.User=test_user.User
left join test_tables_priv  on test_db.User=test_tables_priv.User
left join test_columns_priv on test_db.User=test_columns_priv.User;
--#
-- source: t/system_mysql_db_refs.test:81
select
 if(isnull(test_tables_priv.User),'WRONG!!!','ok') as test_tables_priv_User,
 if(isnull(test_columns_priv.User),'WRONG!!!','ok') as test_columns_priv_User
from      test_tables_priv
left join test_columns_priv on test_tables_priv.Table_name=test_columns_priv.Table_name;
--#
-- source: t/system_mysql_db_refs.test:87
drop table test_columns_priv;
--#
-- source: t/system_mysql_db_refs.test:88
drop table test_tables_priv;
--#
-- source: t/system_mysql_db_refs.test:89
drop table test_func;
--#
-- source: t/system_mysql_db_refs.test:90
drop table test_user;
--#
-- source: t/system_mysql_db_refs.test:91
drop table test_db;
--#
-- source: t/system_tables_myisam.test:14
CALL mtr.add_suppression("Column count of");
--#
-- source: t/system_tables_myisam.test:15
CALL mtr.add_suppression("Incorrect definition of table");
--#
-- source: t/system_tables_myisam.test:16
CALL mtr.add_suppression("Cannot load from");
--#
-- source: t/system_tables_myisam.test:17
CALL mtr.add_suppression("Storage engine 'MyISAM' does not");
--#
-- source: t/system_tables_myisam.test:38
RENAME TABLE mysql.func TO mysql.func_bkp;
--#
-- source: t/system_tables_myisam.test:39
CREATE TABLE mysql.func ENGINE='MyISAM' AS SELECT * FROM mysql.func_bkp;
--#
-- source: t/system_tables_myisam.test:43
CREATE FUNCTION udf_func RETURNS STRING SONAME 'udf_func.so';
--#
-- source: t/system_tables_myisam.test:45
DROP FUNCTION sequence;
--#
-- source: t/system_tables_myisam.test:47
ALTER TABLE mysql.func ENGINE='InnoDB',
                       DROP COLUMN ret;
--#
-- source: t/system_tables_myisam.test:53
DROP TABLE mysql.func;
--#
-- source: t/system_tables_myisam.test:54
RENAME TABLE mysql.func_bkp TO mysql.func;
--#
-- source: t/system_tables_myisam.test:58
RENAME TABLE mysql.plugin TO mysql.plugin_bkp;
--#
-- source: t/system_tables_myisam.test:59
CREATE TABLE mysql.plugin ENGINE='MyISAM' AS SELECT * FROM mysql.plugin_bkp;
--#
-- source: t/system_tables_myisam.test:65
ALTER TABLE mysql.plugin ENGINE=InnoDB,
                         MODIFY dl CHAR(64);
--#
-- source: t/system_tables_myisam.test:71
DROP TABLE mysql.plugin;
--#
-- source: t/system_tables_myisam.test:72
RENAME TABLE mysql.plugin_bkp TO mysql.plugin;
--#
-- source: t/system_tables_myisam.test:75
RENAME TABLE mysql.servers TO mysql.servers_bkp;
--#
-- source: t/system_tables_myisam.test:76
CREATE TABLE mysql.servers ENGINE='MyISAM' AS SELECT * FROM mysql.servers_bkp;
--#
-- source: t/system_tables_myisam.test:85
ALTER TABLE mysql.servers ENGINE='InnoDB',
                          MODIFY WRAPPER varchar(128);
--#
-- source: t/system_tables_myisam.test:94
DROP TABLE mysql.servers;
--#
-- source: t/system_tables_myisam.test:95
RENAME TABLE mysql.servers_bkp TO mysql.servers;
--#
-- source: t/system_tables_myisam.test:98
RENAME TABLE mysql.user TO mysql.user_bkp;
--#
-- source: t/system_tables_myisam.test:99
CREATE TABLE mysql.user ENGINE='MyISAM' AS SELECT * FROM mysql.user_bkp;
--#
-- source: t/system_tables_myisam.test:101
CREATE USER 'user2'@'%';
--#
-- source: t/system_tables_myisam.test:103
DROP USER 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:105
ALTER USER 'user1'@'%' PASSWORD EXPIRE;
--#
-- source: t/system_tables_myisam.test:107
GRANT SELECT ON t1 TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:109
REVOKE SELECT ON t1 FROM 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:111
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:115
RENAME USER 'user1'@'%' TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:117
ALTER TABLE mysql.user ENGINE='InnoDB',
                       DROP COLUMN max_updates;
--#
-- source: t/system_tables_myisam.test:136
RENAME TABLE mysql.user_bkp TO mysql.user;
--#
-- source: t/system_tables_myisam.test:139
RENAME TABLE mysql.columns_priv TO mysql.columns_priv_bkp;
--#
-- source: t/system_tables_myisam.test:140
CREATE TABLE mysql.columns_priv ENGINE='MyISAM' AS SELECT * FROM mysql.columns_priv_bkp;
--#
-- source: t/system_tables_myisam.test:142
GRANT SELECT(f1) ON t1 TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:144
REVOKE SELECT ON t1.f1 FROM 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:146
ALTER TABLE mysql.columns_priv ENGINE='InnoDB',
                               DROP COLUMN Timestamp;
--#
-- source: t/system_tables_myisam.test:152
DROP TABLE mysql.columns_priv;
--#
-- source: t/system_tables_myisam.test:153
RENAME TABLE mysql.columns_priv_bkp TO mysql.columns_priv;
--#
-- source: t/system_tables_myisam.test:156
RENAME TABLE mysql.tables_priv TO mysql.tables_priv_bkp;
--#
-- source: t/system_tables_myisam.test:157
CREATE TABLE mysql.tables_priv ENGINE='MyISAM' AS SELECT * FROM mysql.tables_priv_bkp;
--#
-- source: t/system_tables_myisam.test:163
ALTER TABLE mysql.tables_priv ENGINE='InnoDB',
                              DROP COLUMN Timestamp;
--#
-- source: t/system_tables_myisam.test:169
DROP TABLE mysql.tables_priv;
--#
-- source: t/system_tables_myisam.test:170
RENAME TABLE mysql.tables_priv_bkp TO mysql.tables_priv;
--#
-- source: t/system_tables_myisam.test:174
RENAME TABLE mysql.procs_priv TO mysql.procs_priv_bkp;
--#
-- source: t/system_tables_myisam.test:175
CREATE TABLE mysql.procs_priv ENGINE='MyISAM' AS SELECT * FROM mysql.procs_priv_bkp;
--#
-- source: t/system_tables_myisam.test:177
GRANT EXECUTE ON FUNCTION f1 TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:179
REVOKE EXECUTE ON FUNCTION f1 FROM 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:181
ALTER TABLE mysql.procs_priv ENGINE='InnoDB',
                             DROP COLUMN timestamp;
--#
-- source: t/system_tables_myisam.test:187
DROP TABLE mysql.procs_priv;
--#
-- source: t/system_tables_myisam.test:188
RENAME TABLE mysql.procs_priv_bkp TO mysql.procs_priv;
--#
-- source: t/system_tables_myisam.test:191
RENAME TABLE mysql.proxies_priv TO mysql.proxies_priv_bkp;
--#
-- source: t/system_tables_myisam.test:192
CREATE TABLE mysql.proxies_priv ENGINE='MyISAM' AS SELECT * FROM mysql.proxies_priv_bkp;
--#
-- source: t/system_tables_myisam.test:194
GRANT PROXY ON 'user1'@'%' TO 'user2'@'%';
--#
-- source: t/system_tables_myisam.test:196
REVOKE PROXY ON 'user1'@'%' FROM 'user2'@'%';
--#
-- source: t/system_tables_myisam.test:198
ALTER TABLE mysql.proxies_priv ENGINE='InnoDB',
                               DROP COLUMN timestamp;
--#
-- source: t/system_tables_myisam.test:204
DROP TABLE mysql.proxies_priv;
--#
-- source: t/system_tables_myisam.test:205
RENAME TABLE mysql.proxies_priv_bkp TO mysql.proxies_priv;
--#
-- source: t/system_tables_myisam.test:208
RENAME TABLE mysql.component TO mysql.component_bkp;
--#
-- source: t/system_tables_myisam.test:209
CREATE TABLE mysql.component ENGINE='MyISAM' AS SELECT * FROM mysql.component_bkp;
--#
-- source: t/system_tables_myisam.test:215
ALTER TABLE mysql.component ENGINE='InnoDB',
                            DROP COLUMN component_urn;
--#
-- source: t/system_tables_myisam.test:222
RENAME TABLE mysql.component_bkp TO mysql.component;
--#
-- source: t/system_tables_myisam.test:225
RENAME TABLE mysql.db TO mysql.db_bkp;
--#
-- source: t/system_tables_myisam.test:226
CREATE TABLE mysql.db ENGINE='MyISAM' AS SELECT * FROM mysql.db_bkp;
--#
-- source: t/system_tables_myisam.test:228
GRANT ALL ON db.* TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:230
ALTER TABLE mysql.db ENGINE='InnoDB',
                     DROP COLUMN Select_priv;
--#
-- source: t/system_tables_myisam.test:234
DROP TABLE mysql.db;
--#
-- source: t/system_tables_myisam.test:235
RENAME TABLE mysql.db_bkp TO mysql.db;
--#
-- source: t/system_tables_myisam.test:238
RENAME TABLE mysql.default_roles TO mysql.default_roles_bkp;
--#
-- source: t/system_tables_myisam.test:239
CREATE TABLE mysql.default_roles ENGINE='MyISAM' AS SELECT * FROM mysql.default_roles_bkp;
--#
-- source: t/system_tables_myisam.test:241
SET DEFAULT ROLE ALL TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:243
ALTER TABLE mysql.default_roles ENGINE='InnoDB',
                                DROP COLUMN DEFAULT_ROLE_USER;
--#
-- source: t/system_tables_myisam.test:248
RENAME TABLE mysql.default_roles_bkp TO mysql.default_roles;
--#
-- source: t/system_tables_myisam.test:251
RENAME TABLE mysql.global_grants TO mysql.global_grants_bkp;
--#
-- source: t/system_tables_myisam.test:252
CREATE TABLE mysql.global_grants ENGINE='MyISAM' AS SELECT * FROM mysql.global_grants_bkp;
--#
-- source: t/system_tables_myisam.test:254
GRANT PROCESS ON *.* TO 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:256
REVOKE PROCESS ON *.* FROM 'user1'@'%';
--#
-- source: t/system_tables_myisam.test:258
ALTER TABLE mysql.global_grants ENGINE='InnoDB',
                                DROP COLUMN WITH_GRANT_OPTION;
--#
-- source: t/system_tables_myisam.test:265
RENAME TABLE mysql.global_grants_bkp TO mysql.global_grants;
--#
-- source: t/system_tables_myisam.test:268
RENAME TABLE mysql.role_edges TO mysql.role_edges_bkp;
--#
-- source: t/system_tables_myisam.test:269
CREATE TABLE mysql.role_edges ENGINE='MyISAM' AS SELECT * FROM mysql.role_edges_bkp;
--#
-- source: t/system_tables_myisam.test:273
ALTER TABLE mysql.role_edges ENGINE='InnoDB',
                             DROP COLUMN TO_USER;
--#
-- source: t/system_tables_myisam.test:278
RENAME TABLE mysql.role_edges_bkp TO mysql.role_edges;
--#
-- source: t/system_tables_myisam.test:282
RENAME TABLE mysql.password_history TO mysql.password_history_bkp;
--#
-- source: t/system_tables_myisam.test:283
CREATE TABLE mysql.password_history ENGINE='MyISAM' AS SELECT * FROM mysql.password_history_bkp;
--#
-- source: t/system_tables_myisam.test:285
ALTER USER 'user1'@'%' IDENTIFIED BY 'password';
--#
-- source: t/system_tables_myisam.test:287
ALTER TABLE mysql.password_history ENGINE='InnoDB',
                                   DROP COLUMN Password_timestamp;
--#
-- source: t/system_tables_myisam.test:291
DROP TABLE mysql.password_history;
--#
-- source: t/system_tables_myisam.test:292
RENAME TABLE mysql.password_history_bkp TO mysql.password_history;
--#
-- source: t/table_definition_cache_functionality.test:32
SELECT COUNT(@@GLOBAL.table_definition_cache);
--#
-- source: t/table_definition_cache_functionality.test:36
SELECT IF (@@open_files_limit < 5000, 2000, @@GLOBAL.table_definition_cache);
--#
-- source: t/table_definition_cache_functionality.test:53
SELECT @@GLOBAL.table_definition_cache;
--#
-- source: t/table_definition_cache_functionality.test:67
SET @@local.table_definition_cache=1;
--#
-- source: t/table_definition_cache_functionality.test:71
SET @@session.table_definition_cache=1;
--#
-- source: t/table_definition_cache_functionality.test:89
SELECT @@GLOBAL.table_definition_cache = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='table_definition_cache';
--#
-- source: t/table_definition_cache_functionality.test:99
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='table_definition_cache';
--#
-- source: t/table_definition_cache_functionality.test:111
SELECT @@table_definition_cache = @@GLOBAL.table_definition_cache;
--#
-- source: t/table_definition_cache_functionality.test:115
SELECT COUNT(@@local.table_definition_cache);
--#
-- source: t/table_definition_cache_functionality.test:119
SELECT COUNT(@@SESSION.table_definition_cache);
--#
-- source: t/table_definition_cache_functionality.test:126
SELECT table_definition_cache;
--#
-- source: t/table_definition_cache_functionality.test:147
set @dd_definitions = 14;
--#
-- source: t/table_definition_cache_functionality.test:150
set @Open_table_definitions = (select variable_value from performance_schema.session_status where variable_name ='Open_table_definitions') + @dd_definitions;
--#
-- source: t/table_definition_cache_functionality.test:151
set @Opened_table_definitions = (select variable_value from performance_schema.session_status where variable_name ='Opened_table_definitions') + @dd_definitions;
--#
-- source: t/table_definition_cache_functionality.test:158
DROP TABLE IF EXISTS tab2;
--#
-- source: t/table_definition_cache_functionality.test:168
select (select variable_value from performance_schema.session_status where variable_name ='Open_table_definitions') = @Open_table_definitions;
--#
-- source: t/table_definition_cache_functionality.test:171
select (select variable_value from performance_schema.session_status where variable_name ='Opened_table_definitions') = @Opened_table_definitions + 2;
--#
-- source: t/table_definition_cache_functionality.test:177
select 1 from tab1;
--#
-- source: t/table_definition_cache_functionality.test:181
select (select variable_value from performance_schema.session_status where variable_name ='Open_table_definitions') = @Open_table_definitions + 1;
--#
-- source: t/table_definition_cache_functionality.test:184
select (select variable_value from performance_schema.session_status where variable_name ='Opened_table_definitions') = @Opened_table_definitions + 3;
--#
-- source: t/table_definition_cache_functionality.test:188
select 1 from tab2;
--#
-- source: t/table_definition_cache_functionality.test:192
select (select variable_value from performance_schema.session_status where variable_name ='Open_table_definitions') = @Open_table_definitions + 2;
--#
-- source: t/table_definition_cache_functionality.test:195
select (select variable_value from performance_schema.session_status where variable_name ='Opened_table_definitions') = @Opened_table_definitions + 4;
--#
-- source: t/table_definition_cache_functionality.test:204
select (select variable_value from performance_schema.session_status where variable_name ='Open_table_definitions') = @Open_table_definitions + 1 + 2;
--#
-- source: t/table_definition_cache_functionality.test:207
select (select variable_value from performance_schema.session_status where variable_name ='Opened_table_definitions') = @Opened_table_definitions + 4 + 2;
--#
-- source: t/table_open_cache_functionality.test:25
CALL mtr.add_suppression("innodb_open_files should not be greater than the open_files_limit.");
--#
-- source: t/table_open_cache_functionality.test:26
CALL mtr.add_suppression("You must raise the value of innodb_open_files in my.cnf! Remember that InnoDB keeps all");
--#
-- source: t/table_open_cache_functionality.test:27
CALL mtr.add_suppression("redo log files and all system tablespace files open for the whole time mysqld is running, and");
--#
-- source: t/table_open_cache_functionality.test:27
CALL mtr.add_suppression("needs to open also some .ibd files if the file-per-table storage model is used. Current open files .*, max allowed open files 1.");
--#
-- source: t/table_open_cache_functionality.test:28
CALL mtr.add_suppression("Too many (.*) files stay open while the maximum allowed value would be 1. You may need to raise the value of innodb_open_files in my.cnf.");
--#
-- source: t/table_open_cache_functionality.test:29
CALL mtr.add_suppression("Open files 7 exceeds the limit 1");
--#
-- source: t/table_open_cache_functionality.test:41
SELECT COUNT(@@GLOBAL.table_open_cache);
--#
-- source: t/table_open_cache_functionality.test:44
SELECT IF(@@open_files_limit < 5000, 4000, @@GLOBAL.table_open_cache);
--#
-- source: t/table_open_cache_functionality.test:61
SELECT @@GLOBAL.table_open_cache;
--#
-- source: t/table_open_cache_functionality.test:75
SET @@local.table_open_cache=1;
--#
-- source: t/table_open_cache_functionality.test:79
SET @@session.table_open_cache=1;
--#
-- source: t/table_open_cache_functionality.test:94
SELECT @@GLOBAL.table_open_cache = VARIABLE_VALUE
FROM performance_schema.global_variables
WHERE VARIABLE_NAME='table_open_cache';
--#
-- source: t/table_open_cache_functionality.test:102
SELECT COUNT(VARIABLE_VALUE)
FROM performance_schema.global_variables 
WHERE VARIABLE_NAME='table_open_cache';
--#
-- source: t/table_open_cache_functionality.test:114
SELECT @@table_open_cache = @@GLOBAL.table_open_cache;
--#
-- source: t/table_open_cache_functionality.test:118
SELECT COUNT(@@local.table_open_cache);
--#
-- source: t/table_open_cache_functionality.test:122
SELECT COUNT(@@SESSION.table_open_cache);
--#
-- source: t/table_open_cache_functionality.test:129
SELECT table_open_cache;
--#
-- source: t/table_open_cache_functionality.test:149
DROP TABLE IF EXISTS tab3;
--#
-- source: t/table_open_cache_functionality.test:177
set @opened_tables = (select variable_value from performance_schema.session_status where variable_name ='Opened_tables');
--#
-- source: t/table_open_cache_functionality.test:178
set @open_cache_hits = (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_hits');
--#
-- source: t/table_open_cache_functionality.test:179
set @open_cache_miss = (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_misses');
--#
-- source: t/table_open_cache_functionality.test:180
set @open_cache_overflow = (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_overflows');
--#
-- source: t/table_open_cache_functionality.test:192
select (select variable_value from performance_schema.session_status where variable_name ='Opened_tables') = @opened_tables;
--#
-- source: t/table_open_cache_functionality.test:194
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_hits') = @open_cache_hits + 2;
--#
-- source: t/table_open_cache_functionality.test:196
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_misses') = @open_cache_miss;
--#
-- source: t/table_open_cache_functionality.test:198
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_overflows') = @open_cache_overflow;
--#
-- source: t/table_open_cache_functionality.test:203
select 1 from tab3;
--#
-- source: t/table_open_cache_functionality.test:207
select (select variable_value from performance_schema.session_status where variable_name ='Opened_tables') = @opened_tables + 1;
--#
-- source: t/table_open_cache_functionality.test:211
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_misses') = @open_cache_miss + 1;
--#
-- source: t/table_open_cache_functionality.test:213
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_overflows') = @open_cache_overflow + 1;
--#
-- source: t/table_open_cache_functionality.test:220
set @global_opened_tables = (select variable_value from performance_schema.global_status where variable_name ='Opened_tables');
--#
-- source: t/table_open_cache_functionality.test:221
set @global_open_cache_hits = (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_hits');
--#
-- source: t/table_open_cache_functionality.test:222
set @global_open_cache_miss = (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_misses');
--#
-- source: t/table_open_cache_functionality.test:223
set @global_open_cache_overflow = (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_overflows');
--#
-- source: t/table_open_cache_functionality.test:245
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_hits') = @open_cache_hits + 1;
--#
-- source: t/table_open_cache_functionality.test:261
select (select variable_value from performance_schema.global_status where variable_name ='Opened_tables') = @global_opened_tables;
--#
-- source: t/table_open_cache_functionality.test:264
select (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_hits') = @global_open_cache_hits + 1;
--#
-- source: t/table_open_cache_functionality.test:267
select (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_misses') = @global_open_cache_miss;
--#
-- source: t/table_open_cache_functionality.test:270
select (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_overflows') = @global_open_cache_overflow;
--#
-- source: t/table_open_cache_functionality.test:284
select (select variable_value from performance_schema.session_status where variable_name ='Table_open_cache_hits') = @open_cache_hits;
--#
-- source: t/table_open_cache_functionality.test:298
select (select variable_value from performance_schema.global_status where variable_name ='Opened_tables') = @global_opened_tables + 1;
--#
-- source: t/table_open_cache_functionality.test:304
select (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_misses') = @global_open_cache_miss + 1;
--#
-- source: t/table_open_cache_functionality.test:307
select (select variable_value from performance_schema.global_status where variable_name ='Table_open_cache_overflows') = @global_open_cache_overflow + 1;
--#
-- source: t/table_open_cache_triggers_functionality.test:12
CREATE TRIGGER bi_t1 BEFORE INSERT ON t1 FOR EACH ROW SET @a = @a + 1;
--#
-- source: t/table_open_cache_triggers_functionality.test:15
CREATE TRIGGER ai_t2 AFTER INSERT ON t2 FOR EACH ROW SET @b = @b + 1;
--#
-- source: t/table_open_cache_triggers_functionality.test:18
CREATE TRIGGER bi_t3 BEFORE INSERT ON t3 FOR EACH ROW SET @c = @c + 1;
--#
-- source: t/table_open_cache_triggers_functionality.test:19
CREATE TABLE t4 (l INT);
--#
-- source: t/table_open_cache_triggers_functionality.test:25
SET @save_table_open_cache_triggers = @@global.table_open_cache_triggers;
--#
-- source: t/table_open_cache_triggers_functionality.test:33
CREATE TABLE t0 (h INT);
--#
-- source: t/table_open_cache_triggers_functionality.test:35
CREATE TRIGGER bi_t0 BEFORE UPDATE ON t0 FOR EACH ROW SET @h = @h + 1;
--#
-- source: t/table_open_cache_triggers_functionality.test:36
SELECT COUNT(*) FROM t0;
--#
-- source: t/table_open_cache_triggers_functionality.test:38
SELECT variable_value FROM performance_schema.session_status;
--#
-- source: t/table_open_cache_triggers_functionality.test:55
SELECT count(*) FROM t1 AS a, t1 AS b;
--#
-- source: t/table_open_cache_triggers_functionality.test:60
SELECT count(*) FROM t4;
--#
-- source: t/table_open_cache_triggers_functionality.test:95
LOCK TABLES t1 AS a WRITE, t1 AS b WRITE;
--#
-- source: t/table_open_cache_triggers_functionality.test:109
SELECT count(*) FROM t4 AS a, t4 AS b;
--#
-- source: t/table_open_cache_triggers_functionality.test:118
LOCK TABLES t1 AS a WRITE, t1 AS b WRITE, t1 AS c WRITE;
--#
-- source: t/table_open_cache_triggers_functionality.test:136
SELECT count(*) FROM t1, t2;
--#
-- source: t/table_open_cache_triggers_functionality.test:172
INSERT INTO t1 VALUES (6);
--#
-- source: t/tablelock.test:10
create table t1 ( n int auto_increment primary key);
--#
-- source: t/tablelock.test:15
lock tables t1 write, t1 as t0 read;
--#
-- source: t/tablelock.test:19
lock tables t1 write, t1 as t0 read, t1 as t2 read;
--#
-- source: t/tablelock.test:23
lock tables t1 write, t1 as t0 write, t1 as t2 read;
--#
-- source: t/tablelock.test:27
lock tables t1 write, t1 as t0 write, t1 as t2 read, t1 as t3 read;
--#
-- source: t/tablelock.test:31
lock tables t1 write, t1 as t0 write, t1 as t2 write;
--#
-- source: t/tablelock.test:43
lock tables t1 write,t1 as b write, t2 write, t2 as c read;
--#
-- source: t/tablelock.test:57
create temporary table t1(f1 int);
--#
-- source: t/tablelock.test:73
CREATE PROCEDURE p1() CREATE VIEW v1 AS SELECT * FROM t1;
--#
-- source: t/tablelock.test:77
CREATE TRIGGER trg_p1_t1 AFTER INSERT ON t1 FOR EACH ROW CALL p1();
--#
-- source: t/tablelock.test:88
CREATE VIEW v1 AS SELECT a+1 FROM t1;
--#
-- source: t/tablelock.test:99
DROP TRIGGER trg_p1_t1;
--#
-- source: t/tablelock.test:113
CREATE PROCEDURE p1() RENAME TABLE t2 TO t3;
--#
-- source: t/tablelock.test:117
CREATE FUNCTION f1() RETURNS INT BEGIN CALL p1(); RETURN 1; END $
DELIMITER ;$

--echo 
--error ER_COMMIT_NOT_ALLOWED_IN_SF_OR_TRG
SELECT f1();

--echo 
DROP PROCEDURE p1;
DROP FUNCTION f1;
DROP TABLE t2;
--#
-- source: t/tablesample.test:5
CREATE TABLE t3 (i INT) ENGINE = MYISAM;
--#
-- source: t/tablesample.test:13
PREPARE stmt from 'SELECT 1 from t3 TABLESAMPLE SYSTEM(?)';
--#
-- source: t/tablesample.test:14
SET @a=0.00001;
--#
-- source: t/tablespace.test:75
SET SESSION debug="+d,out_of_tablespace_disk";
--#
-- source: t/tablespace.test:79
SET SESSION debug="-d,out_of_tablespace_disk";
--#
-- source: t/tablespace.test:154
CREATE TABLE t1 (i INTEGER) TABLESPACE innodb_file_per_table ENGINE InnoDB;
--#
-- source: t/tablespace.test:155
CREATE TABLE t2 (i INTEGER) TABLESPACE innodb_system ENGINE InnoDB;
--#
-- source: t/tablespace.test:161
CREATE TABLE t_bad (i INTEGER) TABLESPACE `innodb_file_per_table.2` ENGINE InnoDB;
--#
-- source: t/tablespace.test:164
ALTER TABLE t1 ENGINE InnoDB;
--#
-- source: t/tablespace.test:168
ALTER TABLE t1 TABLESPACE innodb_system ENGINE InnoDB;
--#
-- source: t/tablespace.test:170
ALTER TABLE t2 TABLESPACE innodb_file_per_table ENGINE InnoDB;
--#
-- source: t/tablespace.test:176
ALTER TABLE t1 TABLESPACE ts;
--#
-- source: t/tablespace.test:199
SHOW CREATE TABLE t_part;
--#
-- source: t/tablespace.test:209
SHOW CREATE TABLE t_subpart;
--#
-- source: t/tablespace.test:218
ALTER TABLE t_subpart TABLESPACE innodb_file_per_table;
--#
-- source: t/tablespace.test:222
ALTER TABLE t_part TABLESPACE `innodb_file_per_table.2`;
--#
-- source: t/tablespace.test:225
ALTER TABLE t_subpart TABLESPACE `innodb_file_per_table.2`;
--#
-- source: t/tablespace.test:239
DROP TABLE t_part;
--#
-- source: t/tablespace.test:240
DROP TABLE t_subpart;
--#
-- source: t/tablespace.test:248
CREATE TABLE t1(i INT) TABLESPACE ts;
--#
-- source: t/tablespace.test:289
CREATE TABLE altering_table (id int) TABLESPACE altering;
--#
-- source: t/tablespace.test:295
ALTER TABLE mysql.user ENGINE InnoDB TABLESPACE mysql;
--#
-- source: t/tablespace.test:299
ALTER TABLE altering_table TABLESPACE mysql;
--#
-- source: t/tablespace.test:303
CREATE TABLE foos (id int) TABLESPACE mysql;
--#
-- source: t/tablespace.test:355
DROP TABLE altering_table;
--#
-- source: t/tablespace.test:360
SELECT (COUNT(*)=1) FROM INFORMATION_SCHEMA.FILES WHERE TABLESPACE_NAME = 'ts';
--#
-- source: t/tablespace.test:364
SELECT (COUNT(*)=1) FROM INFORMATION_SCHEMA.FILES WHERE TABLESPACE_NAME = 'ts2';
--#
-- source: t/tablespace.test:365
SELECT (COUNT(*)=0) FROM INFORMATION_SCHEMA.FILES WHERE TABLESPACE_NAME = 'ts';
--#
-- source: t/tablespace.test:372
ALTER TABLE t1 ADD COLUMN j VARCHAR(32);
--#
-- source: t/tablespace.test:377
INSERT INTO t1 VALUES (0,'0'),(1,'1'),(2,'2'),(3,'3');
--#
-- source: t/tablespace.test:380
CREATE TABLE t2(j int) TABLESPACE ts2;
--#
-- source: t/tablespace.test:383
INSERT INTO t2 VALUES (0),(1),(2),(3);
--#
-- source: t/tablespace.test:392
CREATE USER noprivs@localhost;
--#
-- source: t/tablespace.test:393
REVOKE ALL ON *.* FROM noprivs@localhost;
--#
-- source: t/tablespace.test:427
DROP USER noprivs@localhost;
--#
-- source: t/tablespace.test:430
SET AUTOCOMMIT=OFF;
--#
-- source: t/tablespace.test:433
ROLLBACK WORK;
--#
-- source: t/tablespace.test:443
SET AUTOCOMMIT=ON;
--#
-- source: t/tablespace.test:603
CREATE TABLE t1 (a INT, b INT) ENGINE = InnoDB TABLESPACE=ts1;
--#
-- source: t/tablespace.test:616
SELECT NAME FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME LIKE 'ts%';
--#
-- source: t/tablespace.test:617
CREATE TABLE t1(c INT) ENGINE=InnoDB TABLESPACE=ts;
--#
-- source: t/tablespace.test:619
ALTER TABLE t1 TABLESPACE ts1;
--#
-- source: t/tablespace_myisam.test:13
CREATE TABLE t1(a int) TABLESPACE ts ENGINE=MyISAM;
--#
-- source: t/tablespace_myisam.test:44
ALTER TABLE t1 ADD COLUMN b int;
--#
-- source: t/tablespace_myisam.test:60
CREATE TABLE t1(a int) ENGINE=MyISAM;
--#
-- source: t/tablespace_myisam.test:65
ALTER TABLE t1 TABLESPACE ts2;
--#
-- source: t/tablespace_myisam.test:100
ALTER TABLE t2 TABLESPACE `innodb_file_per_table.2`;
--#
-- source: t/tablespace_myisam.test:102
ALTER TABLE t2 TABLESPACE `innodb_file_per_table.2` ENGINE MyISAM;
--#
-- source: t/tablespace_myisam.test:106
ALTER TABLE t1 ENGINE MyISAM;
--#
-- source: t/tablespace_myisam.test:111
ALTER TABLE t2 ENGINE InnoDB;
--#
-- source: t/temp_table.test:10
CREATE TABLE t1 (c int not null, d char (10) not null);
--#
-- source: t/temp_table.test:11
insert into t1 values(1,""),(2,"a"),(3,"b");
--#
-- source: t/temp_table.test:12
CREATE TEMPORARY TABLE t1 (a int not null, b char (10) not null);
--#
-- source: t/temp_table.test:13
insert into t1 values(4,"e"),(5,"f"),(6,"g");
--#
-- source: t/temp_table.test:17
CREATE TABLE t2 (x int not null, y int not null);
--#
-- source: t/temp_table.test:18
alter table t2 rename t1;
--#
-- source: t/temp_table.test:20
create TEMPORARY TABLE t2 engine=heap select * from t1;
--#
-- source: t/temp_table.test:21
create TEMPORARY TABLE IF NOT EXISTS t2 (a int) engine=heap;
--#
-- source: t/temp_table.test:30
alter table t2 add primary key (a,b);
--#
-- source: t/temp_table.test:34
create temporary table t1 select *,2 as "e" from t1;
--#
-- source: t/temp_table.test:43
CREATE TABLE t1 (pkCrash INTEGER PRIMARY KEY,strCrash VARCHAR(255));
--#
-- source: t/temp_table.test:44
INSERT INTO t1 ( pkCrash, strCrash ) VALUES ( 1, '1');
--#
-- source: t/temp_table.test:45
SELECT CONCAT_WS(pkCrash, strCrash) FROM t1;
--#
-- source: t/temp_table.test:47
create temporary table t1 select 1 as 'x';
--#
-- source: t/temp_table.test:51
CREATE TEMPORARY TABLE tmp SELECT *, NULL FROM t1;
--#
-- source: t/temp_table.test:57
create temporary table t1 (id int(10) not null unique);
--#
-- source: t/temp_table.test:58
create temporary table t2 (id int(10) not null primary key,
val int(10) not null);
--#
-- source: t/temp_table.test:66
select one.id, two.val, elt(two.val,'one','two') from t1 one, t2 two where two.id=one.id order by one.id;
--#
-- source: t/temp_table.test:73
insert into t1 values (1),(1);
--#
-- source: t/temp_table.test:75
alter table t1 add primary key (a);
--#
-- source: t/temp_table.test:79
create temporary table v1 as select 'This is temp. table' A;
--#
-- source: t/temp_table.test:80
create view v1 as select 'This is view' A;
--#
-- source: t/temp_table.test:82
show create table v1;
--#
-- source: t/temp_table.test:86
create view v1 as select 'This is view again' A;
--#
-- source: t/temp_table.test:88
drop table v1;
--#
-- source: t/temp_table.test:94
create table t1 (a int, b int, index(a), index(b));
--#
-- source: t/temp_table.test:95
create table t2 (c int auto_increment, d varchar(255), primary key (c));
--#
-- source: t/temp_table.test:96
insert into t1 values (3,1),(3,2);
--#
-- source: t/temp_table.test:97
insert into t2 values (NULL, 'foo'), (NULL, 'bar');
--#
-- source: t/temp_table.test:98
select d, c from t1 left join t2 on b = c where a = 3 order by d;
--#
-- source: t/temp_table.test:133
CREATE TEMPORARY TABLE t2 (i INT);
--#
-- source: t/temp_table.test:151
CREATE TABLE t1 ( c FLOAT( 20, 14 ) );
--#
-- source: t/temp_table.test:152
INSERT INTO t1 VALUES( 12139 );
--#
-- source: t/temp_table.test:154
CREATE TABLE t2 ( c FLOAT(30,18) );
--#
-- source: t/temp_table.test:155
INSERT INTO t2 VALUES( 123456 );
--#
-- source: t/temp_table.test:157
SELECT AVG( c ) FROM t1 UNION SELECT 1;
--#
-- source: t/temp_table.test:158
SELECT 1 UNION SELECT AVG( c ) FROM t1;
--#
-- source: t/temp_table.test:159
SELECT 1 UNION SELECT * FROM t2 UNION SELECT 1;
--#
-- source: t/temp_table.test:160
SELECT c/1 FROM t1 UNION SELECT 1;
--#
-- source: t/temp_table.test:169
insert into t1 values (4711);
--#
-- source: t/temp_table.test:172
insert into t1 values (42);
--#
-- source: t/temp_table.test:180
CREATE TEMPORARY TABLE t1(a INT, b VARCHAR(20));
--#
-- source: t/temp_table.test:181
INSERT INTO t1 VALUES(1, 'val1'), (2, 'val2'), (3, 'val3');
--#
-- source: t/temp_table.test:201
CREATE FUNCTION f1() RETURNS INT
 BEGIN
     return 1;
 END|
DELIMITER ;|

INSERT INTO t2 SELECT * FROM t1;
INSERT INTO t1 SELECT f1();

CREATE TABLE t3 SELECT * FROM t1;
INSERT INTO t1 SELECT f1();

UPDATE t1,t2 SET t1.a = t2.a;
INSERT INTO t2 SELECT f1();

DROP TABLE t1,t2,t3;
DROP FUNCTION f1;

--echo 
--echo 
--echo 
--echo 
--disable_warnings
DROP TEMPORARY TABLE IF EXISTS bug48067.t1;
DROP DATABASE IF EXISTS bug48067;
--enable_warnings
CREATE DATABASE bug48067;
CREATE TABLE bug48067.t1 (c1 int);
INSERT INTO bug48067.t1 values (1);
CREATE TEMPORARY TABLE bug48067.t1 (c1 int);
DROP DATABASE bug48067;
DROP TEMPORARY table bug48067.t1;

--echo End of 5.1 tests

--echo 
--echo 
--echo 
--disable_warnings
DROP TABLE IF EXISTS t1,t2;
--enable_warnings
CREATE TEMPORARY TABLE t1(a INT);
CREATE TEMPORARY TABLE t2(b INT);
CREATE TEMPORARY TABLE t3(c INT);

INSERT INTO t1 VALUES (1), (2), (3);
INSERT INTO t2 VALUES (11), (12), (13);
INSERT INTO t3 VALUES (101), (102), (103);

ANALYZE TABLE t1, t2, t3;

INSERT INTO t1 VALUES (1), (2), (3);
INSERT INTO t2 VALUES (11), (12), (13);
INSERT INTO t3 VALUES (101), (102), (103);

CHECK TABLE t1, t2, t3;

INSERT INTO t1 VALUES (1), (2), (3);
INSERT INTO t2 VALUES (11), (12), (13);
INSERT INTO t3 VALUES (101), (102), (103);

--replace_column 2 xxx
CHECKSUM TABLE t1, t2, t3;

INSERT INTO t1 VALUES (1), (2), (3);
INSERT INTO t2 VALUES (11), (12), (13);
INSERT INTO t3 VALUES (101), (102), (103);

OPTIMIZE TABLE t1, t2, t3;

INSERT INTO t1 VALUES (1), (2), (3);
INSERT INTO t2 VALUES (11), (12), (13);
INSERT INTO t3 VALUES (101), (102), (103);

REPAIR TABLE t1, t2, t3;

DROP TABLES t1, t2, t3;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (
   a VARCHAR(255) NOT NULL,
   b VARCHAR(255) NOT NULL,
   c1 VARCHAR(255) DEFAULT NULL,
   d VARCHAR(255) NOT NULL,
    PRIMARY KEY (a,b,d)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
INSERT INTO t1 (a,b,d) VALUES(1,4,3),(2,5,4);
UPDATE t1 AS t2 STRAIGHT_JOIN t1 SET t1.c1=t1.c1+1;
DROP TABLE t1;

--echo 
--echo 
--echo 
CREATE TABLE t1(a INT, b INT);
INSERT INTO t1 VALUES(1,2),(3,4);
CREATE TABLE t2(a INT, b INT);
INSERT INTO t2 VALUES(1,2);
INSERT INTO t2 VALUES(4,5);
SELECT * FROM (SELECT COUNT(DISTINCT t1.a), t1.b FROM t1 RIGHT JOIN t2 ON
t1.a=t2.a GROUP BY t1.b) as tt;

DROP TABLE t1,t2;

--echo 
--echo 
--echo 
--echo 

CREATE DATABASE db1;
CREATE TABLE t1(a INT);
CREATE TEMPORARY TABLE t1(c1 INT);
ALTER TABLE t1 RENAME TO db1.t1;
DROP DATABASE db1;
DROP TABLE t1;


--echo 
--echo 
--echo 
--echo 

--echo 
--error ER_BAD_DB_ERROR
CREATE TEMPORARY TABLE bogus.t1(a INT);

CREATE SCHEMA bogus;
CREATE TEMPORARY TABLE bogus.t1(a INT);
CREATE TEMPORARY TABLE bogus.t2(a INT);
DROP SCHEMA bogus;

--echo 
--echo 
SELECT * FROM bogus.t1;

--echo 
--error ER_BAD_DB_ERROR
ALTER TABLE bogus.t1 ADD COLUMN (b INT);

--echo 
DROP TEMPORARY TABLE bogus.t1;

--echo 
DROP TABLE bogus.t2;

--error ER_BAD_DB_ERROR
SELECT * FROM bogus.t1;

--error ER_BAD_DB_ERROR
SELECT * FROM bogus.t2;

--echo 
--echo 
--echo 

CREATE TABLE t1(a LONGTEXT);

SELECT (EXISTS (SELECT 1 FROM t1
GROUP BY (NOT EXISTS (SELECT 1 FROM (SELECT 1 FROM t1 GROUP BY a)r))))
FROM t1;

DROP TABLE t1;

--echo 


--echo 
--echo 
--echo 

--echo 
--echo 
--error ER_NO_DEFAULT_FOR_FIELD
CREATE TEMPORARY TABLE t1 (a TEXT NOT NULL) REPLACE AS SELECT total_allocated FROM sys.memory_by_thread_by_current_bytes;

--echo 
CREATE TABLE IF NOT EXISTS t2 (a INT);
DROP TABLE t2;


--echo 
--echo 
--echo 


CREATE TEMPORARY TABLE v0 ( v1 INT UNIQUE ) ;
--error ER_CTE_MAX_RECURSION_DEPTH

WITH RECURSIVE v0 ( v1 ) AS ( SELECT -128 UNION SELECT v1 + 33 FROM v0 )
SELECT 'x' , -1 , 54703121.000000 FROM v0 AS v3 , v0 AS v2 , v0 NATURAL JOIN
v0 AS v5 NATURAL JOIN v0 AS v4 ;

DROP TABLE v0;





--error ER_CTE_MAX_RECURSION_DEPTH
WITH RECURSIVE v0 ( c1 ) AS (
	SELECT 0
	UNION
	SELECT c1 + 1 FROM v0
)
SELECT *
FROM
	v0,
	v0 AS v1
	NATURAL JOIN v0 AS v2;




--sorted_result
WITH RECURSIVE v0 ( c1 ) AS (
	SELECT 0
	UNION
	SELECT 1 FROM v0
)
SELECT *
FROM
	v0,
	v0 AS v1
	NATURAL JOIN v0 AS v2;

--echo 
--echo 
--echo 
--echo 

--echo 
--echo 
--echo 
CREATE TEMPORARY TABLE tt1(c1 INT);
SHOW CREATE TABLE tt1;
DROP TABLE tt1;

CREATE TEMPORARY TABLE tt1 LIKE performance_schema.setup_consumers;
SHOW CREATE TABLE tt1;
DROP TABLE tt1;

SET default_tmp_storage_engine=MYISAM;
CREATE TEMPORARY TABLE tt1(c1 INT);
SHOW CREATE TABLE tt1;
DROP TABLE tt1;

CREATE TEMPORARY TABLE tt1 LIKE performance_schema.setup_consumers;
SHOW CREATE TABLE tt1;
DROP TABLE tt1;
--#
-- source: t/temp_table_debug.test:19
create temporary table ta (i int not null) engine=archive;
--#
-- source: t/temp_table_debug.test:20
create temporary table tb (i int not null) engine=blackhole;
--#
-- source: t/temp_table_debug.test:21
create temporary table tc (i int not null) engine=csv;
--#
-- source: t/temp_table_debug.test:22
create temporary table th (i int not null) engine=heap;
--#
-- source: t/temp_table_debug.test:23
create temporary table ti (i int not null) engine=innodb;
--#
-- source: t/temp_table_debug.test:24
create temporary table tm (i int not null) engine=myisam;
--#
-- source: t/temp_table_debug.test:31
create table mysqltest.t1 (i int not null) engine=myisam;
--#
-- source: t/temp_table_debug.test:41
select * from ti;
--#
-- source: t/temp_table_debug.test:43
set session debug="+d,crash_commit_before";
--#
-- source: t/temp_table_myisam.test:8
CREATE TABLE t1 (
  d datetime default NULL
) ENGINE=MyISAM;
--#
-- source: t/temp_table_myisam.test:13
INSERT INTO t1 VALUES ('2002-10-24 14:50:32'),('2002-10-24 14:50:33'),('2002-10-24 14:50:34'),('2002-10-24 14:50:34'),('2002-10-24 14:50:34'),('2002-10-24 14:50:35'),('2002-10-24 14:50:35'),('2002-10-24 14:50:35'),('2002-10-24 14:50:35'),('2002-10-24 14:50:36'),('2002-10-24 14:50:36'),('2002-10-24 14:50:36'),('2002-10-24 14:50:36'),('2002-10-24 14:50:37'),('2002-10-24 14:50:37'),('2002-10-24 14:50:37'),('2002-10-24 14:50:37'),('2002-10-24 14:50:38'),('2002-10-24 14:50:38'),('2002-10-24 14:50:38'),('2002-10-24 14:50:39'),('2002-10-24 14:50:39'),('2002-10-24 14:50:39'),('2002-10-24 14:50:39'),('2002-10-24 14:50:40'),('2002-10-24 14:50:40'),('2002-10-24 14:50:40');
--#
-- source: t/temp_table_myisam.test:16
select * from t1 group by d;
--#
-- source: t/temp_table_myisam.test:18
show status like "created_tmp%tables";
--#
-- source: t/temp_table_myisam.test:26
CREATE TEMPORARY TABLE t1(a INT) ENGINE=MyISAM;
--#
-- source: t/temporal_literal.test:15
SELECT DATE'xxxx';
--#
-- source: t/temporal_literal.test:17
SELECT DATE'01';
--#
-- source: t/temporal_literal.test:19
SELECT DATE'01-01';
--#
-- source: t/temporal_literal.test:21
SELECT DATE'2001';
--#
-- source: t/temporal_literal.test:23
SELECT DATE'2001-01';
--#
-- source: t/temporal_literal.test:24
SELECT DATE'2001-00-00';
--#
-- source: t/temporal_literal.test:25
SELECT DATE'2001-01-00';
--#
-- source: t/temporal_literal.test:26
SELECT DATE'0000-00-00';
--#
-- source: t/temporal_literal.test:28
SELECT DATE'2001-01-01 00:00:00';
--#
-- source: t/temporal_literal.test:29
SELECT DATE'01:01:01';
--#
-- source: t/temporal_literal.test:30
SELECT DATE'01-01-01';
--#
-- source: t/temporal_literal.test:31
SELECT DATE'2010-01-01';
--#
-- source: t/temporal_literal.test:32
SELECT DATE '2010-01-01';
--#
-- source: t/temporal_literal.test:33
CREATE TABLE t1 AS SELECT DATE'2010-01-01';
--#
-- source: t/temporal_literal.test:48
EXPLAIN SELECT DATE'2010-01-01';
--#
-- source: t/temporal_literal.test:53
SET sql_mode='NO_ZERO_IN_DATE';
--#
-- source: t/temporal_literal.test:67
SELECT TIME'xxxx';
--#
-- source: t/temporal_literal.test:69
SELECT TIME'900:00:00';
--#
-- source: t/temporal_literal.test:71
SELECT TIME'-900:00:00';
--#
-- source: t/temporal_literal.test:72
SELECT TIME'1 24:00:00';
--#
-- source: t/temporal_literal.test:73
SELECT TIME'30 24:00:00';
--#
-- source: t/temporal_literal.test:75
SELECT TIME'0000-00-00 00:00:00';
--#
-- source: t/temporal_literal.test:77
SELECT TIME'40 24:00:00';
--#
-- source: t/temporal_literal.test:78
SELECT TIME'10';
--#
-- source: t/temporal_literal.test:79
SELECT TIME'10:10';
--#
-- source: t/temporal_literal.test:80
SELECT TIME'10:11.12';
--#
-- source: t/temporal_literal.test:81
SELECT TIME'10:10:10';
--#
-- source: t/temporal_literal.test:82
SELECT TIME'10:10:10.';
--#
-- source: t/temporal_literal.test:83
SELECT TIME'10:10:10.1';
--#
-- source: t/temporal_literal.test:84
SELECT TIME'10:10:10.12';
--#
-- source: t/temporal_literal.test:85
SELECT TIME'10:10:10.123';
--#
-- source: t/temporal_literal.test:86
SELECT TIME'10:10:10.1234';
--#
-- source: t/temporal_literal.test:87
SELECT TIME'10:10:10.12345';
--#
-- source: t/temporal_literal.test:88
SELECT TIME'10:10:10.123456';
--#
-- source: t/temporal_literal.test:89
SELECT TIME'-10:00:00';
--#
-- source: t/temporal_literal.test:90
SELECT TIME '10:11:12';
--#
-- source: t/temporal_literal.test:91
CREATE TABLE t1 AS SELECT
  TIME'10:10:10',
  TIME'10:10:10.',
  TIME'10:10:10.1',
  TIME'10:10:10.12',
  TIME'10:10:10.123',
  TIME'10:10:10.1234',
  TIME'10:10:10.12345',
  TIME'10:10:10.123456';
--#
-- source: t/temporal_literal.test:116
EXPLAIN SELECT TIME'10:01:01';
--#
-- source: t/temporal_literal.test:123
SELECT TIMESTAMP'xxxx';
--#
-- source: t/temporal_literal.test:125
SELECT TIMESTAMP'2010';
--#
-- source: t/temporal_literal.test:127
SELECT TIMESTAMP'2010-01';
--#
-- source: t/temporal_literal.test:129
SELECT TIMESTAMP'2010-01-01';
--#
-- source: t/temporal_literal.test:130
SELECT TIMESTAMP'2010-01-01 00';
--#
-- source: t/temporal_literal.test:131
SELECT TIMESTAMP'2010-01-01 00:01';
--#
-- source: t/temporal_literal.test:132
SELECT TIMESTAMP'2010-01-01 10:10:10';
--#
-- source: t/temporal_literal.test:133
SELECT TIMESTAMP'2010-01-01 10:10:10.';
--#
-- source: t/temporal_literal.test:134
SELECT TIMESTAMP'2010-01-01 10:10:10.1';
--#
-- source: t/temporal_literal.test:135
SELECT TIMESTAMP'2010-01-01 10:10:10.12';
--#
-- source: t/temporal_literal.test:136
SELECT TIMESTAMP'2010-01-01 10:10:10.123';
--#
-- source: t/temporal_literal.test:137
SELECT TIMESTAMP'2010-01-01 10:10:10.1234';
--#
-- source: t/temporal_literal.test:138
SELECT TIMESTAMP'2010-01-01 10:10:10.12345';
--#
-- source: t/temporal_literal.test:139
SELECT TIMESTAMP'2010-01-01 10:10:10.123456';
--#
-- source: t/temporal_literal.test:140
SELECT TIMESTAMP '2010-01-01 10:20:30';
--#
-- source: t/temporal_literal.test:141
CREATE TABLE t1 AS SELECT
  TIMESTAMP'2010-01-01 10:10:10',
  TIMESTAMP'2010-01-01 10:10:10.',
  TIMESTAMP'2010-01-01 10:10:10.1',
  TIMESTAMP'2010-01-01 10:10:10.12',
  TIMESTAMP'2010-01-01 10:10:10.123',
  TIMESTAMP'2010-01-01 10:10:10.1234',
  TIMESTAMP'2010-01-01 10:10:10.12345',
  TIMESTAMP'2010-01-01 10:10:10.123456';
--#
-- source: t/temporal_literal.test:166
EXPLAIN SELECT TIMESTAMP'2010-01-01 10:10:10';
--#
-- source: t/temporal_literal.test:172
SELECT TIMESTAMP'2001-00-00 00:00:00.999999';
--#
-- source: t/temporal_literal.test:173
SELECT TIMESTAMP'2001-00-01 00:00:00.999999';
--#
-- source: t/temporal_literal.test:174
SELECT TIMESTAMP'2001-01-00 00:00:00.999999';
--#
-- source: t/temporal_literal.test:176
SELECT TIMESTAMP'2001-00-00 00:00:00.9999999';
--#
-- source: t/temporal_literal.test:178
SELECT TIMESTAMP'2001-00-01 00:00:00.9999999';
--#
-- source: t/temporal_literal.test:180
SELECT TIMESTAMP'2001-01-00 00:00:00.9999999';
--#
-- source: t/temporal_literal.test:185
CREATE TABLE t1 (a DATETIME(6));
--#
-- source: t/temporal_literal.test:186
INSERT INTO t1 VALUES ('2001-00-00 00:00:00.9999999');
--#
-- source: t/temporal_literal.test:187
INSERT INTO t1 VALUES ('2001-00-01 00:00:00.9999999');
--#
-- source: t/temporal_literal.test:188
INSERT INTO t1 VALUES ('2001-01-00 00:00:00.9999999');
--#
-- source: t/temporal_literal.test:191
CREATE TABLE t1 (a DATETIME(5));
--#
-- source: t/temporal_literal.test:208
INSERT INTO t1 VALUES ('2001-01-01'),('2003-01-01');
--#
-- source: t/temporal_literal.test:217
CREATE TABLE t1(c1 INT, c2 DATE, c3 TIME, c4 TIMESTAMP);
--#
-- source: t/temporal_literal.test:218
CREATE TABLE t2(c11 INT, C12 INT);
--#
-- source: t/temporal_literal.test:219
INSERT INTO t1 VALUES (1, '2014-01-02', '01:01:01', '2014-01-02 01:01:01'),
                      (2, '2014-01-04', '01:01:01', '2014-01-02 01:01:01');
--#
-- source: t/temporal_literal.test:221
INSERT INTO t2 VALUES (3, 4), (5, 6);
--#
-- source: t/temporal_literal.test:251
SELECT TIMESTAMP '  2021-07-15 23:01:02';
--#
-- source: t/temporal_literal.test:252
SELECT TIMESTAMP '2021-07-15 23:01:02  ';
--#
-- source: t/temporal_literal.test:253
SELECT TIMESTAMP '2021-07-15   23:01:02';
--#
-- source: t/temporal_literal.test:256
SELECT TIMESTAMP '2021/07-15 23:01:02';
--#
-- source: t/temporal_literal.test:257
SELECT TIMESTAMP '2021-07/15 23:01:02';
--#
-- source: t/temporal_literal.test:258
SELECT TIMESTAMP '2021-07-15 23.01:02';
--#
-- source: t/temporal_literal.test:259
SELECT TIMESTAMP '2021-07-15 23:01.02';
--#
-- source: t/temporal_literal.test:262
SELECT TIMESTAMP '2021//07/15 23:01:02';
--#
-- source: t/temporal_literal.test:263
SELECT TIMESTAMP '2021/07//15 23:01:02';
--#
-- source: t/temporal_literal.test:264
SELECT TIMESTAMP '2021-07-15 23..01:02';
--#
-- source: t/temporal_literal.test:265
SELECT TIMESTAMP '2021-07-15 23:01..02';
--#
-- source: t/temporal_literal.test:268
SELECT TIMESTAMP '2021--07-15 23:01:02';
--#
-- source: t/temporal_literal.test:269
SELECT TIMESTAMP '2021-07--15 23:01:02';
--#
-- source: t/temporal_literal.test:270
SELECT TIMESTAMP '2021-07-15 23::01:02';
--#
-- source: t/temporal_literal.test:271
SELECT TIMESTAMP '2021-07-15 23:01::02';
--#
-- source: t/temporal_literal.test:274
SELECT TIMESTAMP '  2021??07//15  23:+*&01.,"02   ';
--#
-- source: t/temporal_literal.test:277
SELECT CAST('2015-01-15 23-24:25' AS DATETIME);
--#
-- source: t/temporal_literal.test:282
SELECT LEAST(CAST('01-01-01' AS DATETIME), '01-01:02');
--#
-- source: t/temporal_literal.test:285
CREATE TABLE t1(f1 DATE);
--#
-- source: t/temporal_literal.test:286
INSERT INTO t1 VALUES ('2001-01-01');
--#
-- source: t/temporal_literal.test:287
SELECT f1 FROM t1 WHERE f1 < "01-4:15";
--#
-- source: t/temporal_literal.test:290
CREATE TABLE t1(f1 DATETIME, c VARCHAR(20));
--#
-- source: t/temporal_literal.test:291
INSERT INTO t1 VALUES (NULL, '2001-01-01 19.55.00');
--#
-- source: t/temporal_literal.test:292
UPDATE t1 SET f1=c;
--#
-- source: t/temporal_literal.test:297
SELECT DATE'2021/09-20';
--#
-- source: t/temporal_literal.test:298
SELECT DATE' 2021-09-20';
--#
-- source: t/temporal_literal.test:299
SELECT DATE'2021-09-20 ';
--#
-- source: t/temporal_literal.test:302
SELECT CAST('2015-01-15 23-24:25' AS DATE);
--#
-- source: t/temporal_literal.test:307
SELECT LEAST(CAST('2001-12-10' AS DATE), '2001-12/11');
--#
-- source: t/temporal_literal.test:311
SELECT f1 FROM t1 WHERE f1 < "2001-01/01";
--#
-- source: t/temporal_literal.test:314
CREATE TABLE t1(f1 DATE, c VARCHAR(20));
--#
-- source: t/temporal_literal.test:315
INSERT INTO t1 VALUES (NULL, '2001-01/01');
--#
-- source: t/temporal_literal.test:323
SELECT TIME' 10:11:12.098700';
--#
-- source: t/temporal_literal.test:324
SELECT TIME'10:11:12.098700  ';
--#
-- source: t/temporal_literal.test:326
SELECT TIME'10-11:12.098700  ';
--#
-- source: t/temporal_literal.test:329
SELECT TIME'1  01:01:01',
       TIME'1  01:01',
       TIME'1  01',
       TIME'1 ',
       TIME'1', 
       TIME' 1';
--#
-- source: t/temporal_literal.test:337
select CAST('10:11:12.098700    ' AS TIME);
--#
-- source: t/temporal_literal.test:346
SELECT LEAST(CAST('10:11:12' AS TIME), '10:11:13 ');
--#
-- source: t/temporal_literal.test:348
CREATE TABLE t1(f1 TIME, c VARCHAR(20));
--#
-- source: t/temporal_literal.test:349
INSERT INTO t1 VALUES (NULL, ' 19:55:00');
--#
-- source: t/temporal_literal.test:357
SELECT TIMESTAMP'2021-07-17.18:45:00';
--#
-- source: t/temporal_literal.test:358
SELECT TIMESTAMP'2021-07-17-18:45:00';
--#
-- source: t/temporal_literal.test:360
SELECT TIMESTAMP'20211018.121000';
--#
-- source: t/temporal_type_collation.test:11
CREATE TABLE test (
   dt datetime primary key,
   datetxt varchar(10) GENERATED ALWAYS AS (DATE(dt)) STORED,
   timetxt varchar(10) GENERATED ALWAYS AS (TIME(dt)) STORED
) ENGINE=InnoDB;
--#
-- source: t/temporal_type_collation.test:17
SHOW CREATE TABLE test;
--#
-- source: t/temporal_type_collation.test:42
ALTER TABLE test ENGINE=InnoDB;
--#
-- source: t/temporal_type_collation.test:56
ALTER TABLE test CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
--#
-- source: t/temporal_type_collation.test:72
INSERT INTO test(dt) VALUES("1997-11-30 12:30:45"),("1999-12-13 10:11:53");
--#
-- source: t/temporal_type_collation.test:78
SELECT COUNT(*)=2 AS EXPECTED_RESULT FROM test WHERE DATE(dt) = datetxt;
--#
-- source: t/temporal_type_collation.test:79
SELECT COUNT(*)=2 AS EXPECTED_RESULT FROM test WHERE TIME(dt) = timetxt;
--#
-- source: t/temporal_type_collation.test:81
SELECT * FROM test WHERE DATE(dt) = datetxt;
--#
-- source: t/temporal_type_collation.test:82
SELECT * FROM test WHERE TIME(dt) = timetxt;
--#
-- source: t/temporal_type_collation.test:87
ALTER TABLE test CONVERT TO CHARACTER SET utf8mb4 collate utf8mb4_unicode_ci;
--#
-- source: t/temporal_type_collation.test:98
ALTER TABLE test MODIFY dt TIMESTAMP(6);
--#
-- source: t/temporal_type_collation.test:99
INSERT INTO test(dt) VALUES("1999-08-15 11:38:25.123456"),("2007-07-29 11:15:34.245147");
--#
-- source: t/temporal_type_collation.test:105
ALTER TABLE test CONVERT TO CHARACTER SET utf32 COLLATE utf32_unicode_ci;
--#
-- source: t/temporal_type_collation.test:112
SELECT COUNT(*)=4 AS EXPECTED_RESULT FROM test WHERE DATE(dt) = datetxt;
--#
-- source: t/temporal_type_collation.test:113
SELECT COUNT(*)=4 AS EXPECTED_RESULT FROM test WHERE SUBSTRING_INDEX(TIME(dt),'.',1) = timetxt;
--#
-- source: t/temporal_type_collation.test:119
SELECT * FROM test WHERE SUBSTRING_INDEX(TIME(dt),'.',1) = timetxt;
--#
-- source: t/temptable.test:10
CREATE DATABASE temptable_test;
--#
-- source: t/temptable.test:11
USE temptable_test;
--#
-- source: t/temptable.test:17
ANALYZE TABLE A;
--#
-- source: t/temptable.test:18
ANALYZE TABLE AA;
--#
-- source: t/temptable.test:19
ANALYZE TABLE B;
--#
-- source: t/temptable.test:20
ANALYZE TABLE BB;
--#
-- source: t/temptable.test:21
ANALYZE TABLE C;
--#
-- source: t/temptable.test:22
ANALYZE TABLE CC;
--#
-- source: t/temptable.test:23
ANALYZE TABLE D;
--#
-- source: t/temptable.test:24
ANALYZE TABLE DD;
--#
-- source: t/temptable.test:25
ANALYZE TABLE DUMMY;
--#
-- source: t/temptable.test:26
ANALYZE TABLE E;
--#
-- source: t/temptable.test:27
ANALYZE TABLE HH;
--#
-- source: t/temptable.test:28
ANALYZE TABLE K;
--#
-- source: t/temptable.test:29
ANALYZE TABLE MM;
--#
-- source: t/temptable.test:30
ANALYZE TABLE PP;
--#
-- source: t/temptable.test:31
ANALYZE TABLE table10000_innodb_int_autoinc;
--#
-- source: t/temptable.test:33
SET SESSION internal_tmp_mem_storage_engine = 'TempTable';
--#
-- source: t/temptable.test:49
SELECT * FROM information_schema.table_constraints
WHERE table_schema = 'mysql' AND table_name != 'ndb_binlog_index'
ORDER BY table_schema,table_name,constraint_name COLLATE utf8mb3_general_ci;
--#
-- source: t/temptable.test:54
SET optimizer_switch = 'derived_merge=off';
--#
-- source: t/temptable.test:56
SELECT DISTINCT
  alias1.`col_int` AS field1,
  alias1.`pk` AS field2,
  alias1.`col_int` AS field3,
  alias1.`col_int_key` AS field4,
  alias1.`col_int_key` AS field5
FROM
  view_K AS alias1
  LEFT JOIN
  view_HH AS alias2
  ON
  alias1.`col_varchar_255_latin1` = alias2.`col_varchar_255_utf8_key`
WHERE alias1.`col_int` IS NULL
ORDER BY field1;
--#
-- source: t/temptable.test:74
SELECT
  GRANDPARENT1.`pk` AS g1,
  GRANDPARENT1.`col_datetime_key`
FROM
  CC AS GRANDPARENT1
  LEFT JOIN
  CC AS GRANDPARENT2
  USING (`col_int_key`)
WHERE
  GRANDPARENT1.`col_int_key` IN (
    SELECT PARENT1.`col_int_key` AS p1 FROM CC AS PARENT1
  ) AND GRANDPARENT1.`pk` <> 2
HAVING g1 <> 'p'
ORDER BY GRANDPARENT1.`col_datetime_key`;
--#
-- source: t/temptable.test:91
SELECT
  GRANDPARENT1.`col_int_key` AS g1,
  GRANDPARENT1.`col_datetime_key` AS dt
FROM
  C AS GRANDPARENT1
  LEFT JOIN
  C AS GRANDPARENT2
  ON (GRANDPARENT2.`pk` <> GRANDPARENT1.`pk`)
WHERE
  (GRANDPARENT1.`pk`, GRANDPARENT1.`pk`) IN (
    SELECT DISTINCT
      PARENT1.`col_int_key` AS p1,
      PARENT1.`col_int_key` AS p2
    FROM
      C AS PARENT1
      LEFT JOIN
      C AS PARENT2
      USING (`col_varchar_key`)
    WHERE
      ((PARENT1.`pk` > GRANDPARENT1.`col_int_key`)
        OR ((PARENT1.`col_time_key` <= GRANDPARENT1.`col_time_key`)
             AND (PARENT1.`col_datetime_key` > '2005-02-01')
           )
      )
    ORDER BY PARENT1.`col_int_key`
  )
  AND GRANDPARENT1.`col_varchar_key` <> 'r'
HAVING g1 <> '13:16:53.053569'
ORDER BY GRANDPARENT1.`col_datetime_key`;
--#
-- source: t/temptable.test:123
(SELECT DISTINCT
    *
FROM
    `view_table10000_innodb_int_autoinc`
WHERE
    (`col_varchar_10_key` LIKE CONCAT('Michigan', '%')
        OR `col_varchar_64_key` LIKE CONCAT('why', '%'))
        AND (`col_varchar_64_key` IS NOT NULL
        OR NOT (`col_varchar_64_key` = 'can\'t'))
        OR (`col_smallint_key` IN (1 , 244, 1, 1)
        OR `col_bigint_key` IS NOT NULL)
        AND (`col_bigint_key` IN (1 , - 89)
        OR (`col_bigint_key` != 1))
        AND (`col_varchar_10_key` IS NOT NULL
        AND `col_varchar_10_key` NOT IN ('Maine' , 'x'))
        AND (NOT (`col_bigint_key` = 1)
        AND `col_smallint_key` BETWEEN 1 AND 1 + 125)) UNION DISTINCT (SELECT
DISTINCT
    *
FROM
    `view_table10000_innodb_int_autoinc`
WHERE
    (`col_varchar_10_key` LIKE CONCAT('Michigan', '%')
        OR `col_varchar_64_key` LIKE CONCAT('why', '%'))
        AND (`col_varchar_64_key` IS NOT NULL
        OR NOT (`col_varchar_64_key` = 'can\'t'))
        OR (`col_smallint_key` IN (1 , 244, 1, 1)
        OR `col_bigint_key` IS NOT NULL)
        AND (`col_bigint_key` IN (1 , - 89)
        OR (`col_bigint_key` != 1))
        AND (`col_varchar_10_key` IS NOT NULL
        AND `col_varchar_10_key` NOT IN ('Maine' , 'x'))
        AND (NOT (`col_bigint_key` = 1)
        AND `col_smallint_key` BETWEEN 1 AND 1 + 125));
--#
-- source: t/temptable.test:161
SELECT
  alias2.`col_int_key`, alias2.pk, alias2.`col_varchar_10_latin1_key`
FROM
  MM AS alias1
  LEFT OUTER JOIN
  view_PP AS alias2
  ON alias1.`col_varchar_10_latin1` = alias2.`col_varchar_10_latin1_key`
WHERE alias2.`col_int` NOT IN (1);
--#
-- source: t/temptable.test:172
SET optimizer_switch = 'derived_merge=on';
--#
-- source: t/temptable.test:174
SELECT
  alias2.`col_int_key`
FROM
  MM AS alias1
  LEFT OUTER JOIN
  view_PP AS alias2
  ON alias1.`col_varchar_10_latin1` = alias2.`col_varchar_10_latin1_key`
WHERE alias2.`col_int` NOT IN (1);
--#
-- source: t/temptable.test:187
SELECT table1.pk
FROM view_D AS table1
LEFT JOIN D AS table2 ON table1.col_int_key = table2.col_int_key
WHERE table1.col_int_key IS NULL;
--#
-- source: t/temptable.test:201
CREATE TABLE t1 (
  pk int(11) NOT NULL DEFAULT '0',
  col_int_key int(11) DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: t/temptable.test:206
INSERT INTO t1 VALUES
(22,0,NULL),
(17,9,NULL),
(29,8,'c'),
(23,4,'d'),
(11,7,'d'),
(26,NULL,'f'),
(13,7,'f'),
(24,8,'g'),
(28,NULL,'j'),
(16,1,'m'),
(20,2,'m'),
(18,2,'o'),
(27,0,'p'),
(21,4,'q'),
(12,1,'r'),
(15,NULL,'u'),
(19,9,'w'),
(25,NULL,'x'),
(10,8,'x'),
(14,9,'y');
--#
-- source: t/temptable.test:229
SELECT *
FROM (
  SELECT DISTINCT SUBQUERY1_t1.*
  FROM (
    t1 AS SUBQUERY1_t1
    LEFT OUTER JOIN
    t1 AS SUBQUERY1_t2
    ON (SUBQUERY1_t2.`pk` = SUBQUERY1_t1.`col_int_key`)
  )
) AS table1
WHERE table1.`col_varchar_key` IS NULL;
--#
-- source: t/temptable.test:254
SELECT DISTINCT c1, c2 FROM t1 WHERE id BETWEEN 1 And 2 ORDER BY 1;
--#
-- source: t/temptable.test:267
CREATE TABLE t1 (c1 VARCHAR(10) COLLATE utf8mb4_bin) ENGINE = InnoDB;
--#
-- source: t/temptable.test:268
INSERT INTO t1 VALUES (''), (' ');
--#
-- source: t/temptable.test:269
SELECT DISTINCT(c1) FROM t1;
--#
-- source: t/temptable.test:272
SET SESSION internal_tmp_mem_storage_engine = default;
--#
-- source: t/temptable.test:275
DROP DATABASE temptable_test;
--#
-- source: t/temptable_256_fields.test:1
CREATE TABLE t1(id INT PRIMARY KEY, id1 INT);
--#
-- source: t/temptable_256_fields.test:2
INSERT INTO t1 VALUES(1,1),(2,1),(3,2),(4,2);
--#
-- source: t/temptable_256_fields.test:3
SELECT MAX(id) AS m1, MAX(id) AS m2, MAX(id) AS m3, MAX(id) AS m4,
MAX(id) AS m5, MAX(id) AS m6, MAX(id) AS m7, MAX(id) AS m8, MAX(id) AS m9,
MAX(id) AS m10,MAX(id) AS m11, MAX(id) AS m12, MAX(id) AS m13, MAX(id) AS
m14, MAX(id) AS m15, MAX(id) AS m16, MAX(id) AS m17, MAX(id) AS m18, MAX(id)
AS m19, MAX(id) AS m20,MAX(id) AS m21, MAX(id) AS m22, MAX(id) AS m23,
MAX(id) AS m24, MAX(id) AS m25, MAX(id) AS m26, MAX(id) AS m27, MAX(id) AS
m28, MAX(id) AS m29, MAX(id) AS m30,MAX(id) AS m31, MAX(id) AS m32, MAX(id)
AS m33, MAX(id) AS m34, MAX(id) AS m35, MAX(id) AS m36, MAX(id) AS m37,
MAX(id) AS m38, MAX(id) AS m39, MAX(id) AS m40,MAX(id) AS m41, MAX(id) AS
m42, MAX(id) AS m43, MAX(id) AS m44, MAX(id) AS m45, MAX(id) AS m46, MAX(id)
AS m47, MAX(id) AS m48, MAX(id) AS m49, MAX(id) AS m50,MAX(id) AS m51,
MAX(id) AS m52, MAX(id) AS m53, MAX(id) AS m54, MAX(id) AS m55, MAX(id) AS
m56, MAX(id) AS m57, MAX(id) AS m58, MAX(id) AS m59, MAX(id) AS m60,MAX(id)
AS m61, MAX(id) AS m62, MAX(id) AS m63, MAX(id) AS m64, MAX(id) AS m65,
MAX(id) AS m66, MAX(id) AS m67, MAX(id) AS m68, MAX(id) AS m69, MAX(id) AS
m70,MAX(id) AS m71, MAX(id) AS m72, MAX(id) AS m73, MAX(id) AS m74, MAX(id)
AS m75, MAX(id) AS m76, MAX(id) AS m77, MAX(id) AS m78, MAX(id) AS m79,
MAX(id) AS m80,MAX(id) AS m81, MAX(id) AS m82, MAX(id) AS m83, MAX(id) AS
m84, MAX(id) AS m85, MAX(id) AS m86, MAX(id) AS m87, MAX(id) AS m88, MAX(id)
AS m89, MAX(id) AS m90,MAX(id) AS m91, MAX(id) AS m92, MAX(id) AS m93,
MAX(id) AS m94, MAX(id) AS m95, MAX(id) AS m96, MAX(id) AS m97, MAX(id) AS
m98, MAX(id) AS m99, MAX(id) AS m100,MAX(id) AS m101, MAX(id) AS m102,
MAX(id) AS m103, MAX(id) AS m104, MAX(id) AS m105, MAX(id) AS m106, MAX(id)
AS m107, MAX(id) AS m108, MAX(id) AS m109, MAX(id) AS m110,MAX(id) AS m111,
MAX(id) AS m112, MAX(id) AS m113, MAX(id) AS m114, MAX(id) AS m115, MAX(id)
AS m116, MAX(id) AS m117, MAX(id) AS m118, MAX(id) AS m119, MAX(id) AS
m120,MAX(id) AS m121, MAX(id) AS m122, MAX(id) AS m123, MAX(id) AS m124,
MAX(id) AS m125, MAX(id) AS m126, MAX(id) AS m127, MAX(id) AS m128, MAX(id)
AS m129, MAX(id) AS m130,MAX(id) AS m131, MAX(id) AS m132, MAX(id) AS m133,
MAX(id) AS m134, MAX(id) AS m135, MAX(id) AS m136, MAX(id) AS m137, MAX(id)
AS m138, MAX(id) AS m139, MAX(id) AS m140,MAX(id) AS m141, MAX(id) AS m142,
MAX(id) AS m143, MAX(id) AS m144, MAX(id) AS m145, MAX(id) AS m146, MAX(id)
AS m147, MAX(id) AS m148, MAX(id) AS m149, MAX(id) AS m150,MAX(id) AS m151,
MAX(id) AS m152, MAX(id) AS m153, MAX(id) AS m154, MAX(id) AS m155, MAX(id)
AS m156, MAX(id) AS m157, MAX(id) AS m158, MAX(id) AS m159, MAX(id) AS
m160,MAX(id) AS m161, MAX(id) AS m162, MAX(id) AS m163, MAX(id) AS m164,
MAX(id) AS m165, MAX(id) AS m166, MAX(id) AS m167, MAX(id) AS m168, MAX(id)
AS m169, MAX(id) AS m170,MAX(id) AS m171, MAX(id) AS m172, MAX(id) AS m173,
MAX(id) AS m174, MAX(id) AS m175, MAX(id) AS m176, MAX(id) AS m177, MAX(id)
AS m178, MAX(id) AS m179, MAX(id) AS m180,MAX(id) AS m181, MAX(id) AS m182,
MAX(id) AS m183, MAX(id) AS m184, MAX(id) AS m185, MAX(id) AS m186, MAX(id)
AS m187, MAX(id) AS m188, MAX(id) AS m189, MAX(id) AS m190, MAX(id) AS m191,
MAX(id) AS m192, MAX(id) AS m193, MAX(id) AS m194, MAX(id) AS m195, MAX(id)
AS m196, MAX(id) AS m197, MAX(id) AS m198, MAX(id) AS m199, MAX(id) AS
m200,MAX(id) AS m201, MAX(id) AS m202, MAX(id) AS m203, MAX(id) AS m204,
MAX(id) AS m205, MAX(id) AS m206, MAX(id) AS m207, MAX(id) AS m208, MAX(id)
AS m209, MAX(id) AS m210,MAX(id) AS m211, MAX(id) AS m212, MAX(id) AS m213,
MAX(id) AS m214, MAX(id) AS m215, MAX(id) AS m216, MAX(id) AS m217, MAX(id)
AS m218, MAX(id) AS m219, MAX(id) AS m220,MAX(id) AS m221, MAX(id) AS m222,
MAX(id) AS m223, MAX(id) AS m224, MAX(id) AS m225, MAX(id) AS m226, MAX(id)
AS m227, MAX(id) AS m228, MAX(id) AS m229, MAX(id) AS m230,MAX(id) AS m231,
MAX(id) AS m232, MAX(id) AS m233, MAX(id) AS m234, MAX(id) AS m235, MAX(id)
AS m236, MAX(id) AS m237, MAX(id) AS m238, MAX(id) AS m239, MAX(id) AS
m240,MAX(id) AS m241, MAX(id) AS m242, MAX(id) AS m243, MAX(id) AS m244,
MAX(id) AS m245, MAX(id) AS m246, MAX(id) AS m247, MAX(id) AS m248, MAX(id)
AS m249, MAX(id) AS m250,MAX(id) AS m251, MAX(id) AS m252, MAX(id) AS m253,
MAX(id) AS m254, MAX(id) AS m255, MAX(id) AS m256,id1  FROM t1 GROUP BY id1;
--#
-- source: t/temptable_basic.test:16
CREATE TABLE t_int (c INT);
--#
-- source: t/temptable_basic.test:17
CREATE TABLE t_char (c CHAR(20));
--#
-- source: t/temptable_basic.test:18
CREATE TABLE t_varchar (c VARCHAR(20));
--#
-- source: t/temptable_basic.test:19
CREATE TABLE t_text (c TEXT);
--#
-- source: t/temptable_basic.test:20
CREATE TABLE t_blob (c BLOB);
--#
-- source: t/temptable_basic.test:21
CREATE TABLE t_json (c JSON);
--#
-- source: t/temptable_basic.test:22
CREATE TABLE t_point (c POINT);
--#
-- source: t/temptable_basic.test:23
CREATE TABLE t_geom (c GEOMETRY);
--#
-- source: t/temptable_basic.test:25
INSERT INTO t_int VALUES
	(1),
	(2),
	(2),
	(3),
	(4),
	(NULL);
--#
-- source: t/temptable_basic.test:33
INSERT INTO t_char VALUES
	('abcde'),
	('fghij'),
	('fghij'),
	('klmno  '),
	('stxyz'),
	(''),
	(NULL);
--#
-- source: t/temptable_basic.test:42
INSERT INTO t_varchar VALUES
	('abcde'),
	('fghij'),
	('fghij'),
	('klmno  '),
	('stxyz'),
	(''),
	(NULL);
--#
-- source: t/temptable_basic.test:51
INSERT INTO t_text VALUES
	('abcde'),
	('fghij'),
	('fghij'),
	('klmno  '),
	('stxyz'),
	(''),
	(NULL);
--#
-- source: t/temptable_basic.test:60
INSERT INTO t_blob VALUES
	('abcde'),
	('fghij'),
	('fghij'),
	('klmno  '),
	('stxyz'),
	(''),
	(NULL);
--#
-- source: t/temptable_basic.test:69
INSERT INTO t_json VALUES
	('{"k1": "value", "k2": [10, 20]}'),
	('["hot", "cold"]'),
	('["hot", "cold"]'),
	('["a", "b", 1]'),
	('{"key": "value"}'),
	(NULL);
--#
-- source: t/temptable_basic.test:77
INSERT INTO t_point VALUES
	(ST_PointFromText('POINT(10 10)')),
	(ST_PointFromText('POINT(50 10)')),
	(ST_PointFromText('POINT(50 10)')),
	(ST_PointFromText('POINT(-1 -2)')),
	(ST_PointFromText('POINT(10 50)')),
	(NULL);
--#
-- source: t/temptable_basic.test:85
INSERT INTO t_geom VALUES
	(ST_PointFromText('POINT(10 10)')),
	(ST_MultiPointFromText('MULTIPOINT(0 0,10 10,10 20,20 20)')),
	(ST_MultiPointFromText('MULTIPOINT(0 0,10 10,10 20,20 20)')),
	(ST_PolygonFromText('POLYGON((10 10,20 10,20 20,10 20,10 10))')),
	(ST_LineFromText('LINESTRING(0 0,0 10,10 0)')),
	(NULL);
--#
-- source: t/temptable_basic.test:95
SHOW STATUS LIKE 'Created_tmp_disk_tables';
--#
-- source: t/temptable_basic.test:102
SELECT DISTINCT * FROM
    t_int AS t1,
    t_int AS t2;
--#
-- source: t/temptable_basic.test:107
SELECT DISTINCT * FROM
    t_char AS t1,
    t_char AS t2;
--#
-- source: t/temptable_basic.test:112
SELECT DISTINCT * FROM
    t_varchar AS t1,
    t_varchar AS t2;
--#
-- source: t/temptable_basic.test:117
SELECT DISTINCT * FROM
    t_text AS t1,
    t_text AS t2;
--#
-- source: t/temptable_basic.test:122
SELECT DISTINCT * FROM
    t_blob AS t1,
    t_blob AS t2;
--#
-- source: t/temptable_basic.test:128
SELECT DISTINCT * FROM
    t_json AS t1,
    t_json AS t2;
--#
-- source: t/temptable_basic.test:133
SELECT DISTINCT ST_AsText(t1.c),ST_AsText(t2.c) FROM
    t_point AS t1,
    t_point AS t2;
--#
-- source: t/temptable_basic.test:138
SELECT DISTINCT ST_AsText(t1.c),ST_AsText(t2.c) FROM
    t_geom AS t1,
    t_geom AS t2;
--#
-- source: t/temptable_basic.test:147
SELECT c,COUNT(*) FROM t_int GROUP BY c;
--#
-- source: t/temptable_basic.test:150
SELECT c,COUNT(*) FROM t_char GROUP BY c;
--#
-- source: t/temptable_basic.test:153
SELECT c,COUNT(*) FROM t_varchar GROUP BY c;
--#
-- source: t/temptable_basic.test:156
SELECT c,COUNT(*) FROM t_text GROUP BY c;
--#
-- source: t/temptable_basic.test:159
SELECT c,COUNT(*) FROM t_blob GROUP BY c;
--#
-- source: t/temptable_basic.test:163
SELECT c,COUNT(*) FROM t_json GROUP BY c;
--#
-- source: t/temptable_basic.test:166
SELECT ST_AsText(c),COUNT(*) FROM t_point GROUP BY c;
--#
-- source: t/temptable_basic.test:169
SELECT ST_AsText(c),COUNT(*) FROM t_geom GROUP BY c;
--#
-- source: t/temptable_basic.test:179
DROP TABLE t_int;
--#
-- source: t/temptable_basic.test:180
DROP TABLE t_char;
--#
-- source: t/temptable_basic.test:181
DROP TABLE t_varchar;
--#
-- source: t/temptable_basic.test:182
DROP TABLE t_text;
--#
-- source: t/temptable_basic.test:183
DROP TABLE t_blob;
--#
-- source: t/temptable_basic.test:184
DROP TABLE t_json;
--#
-- source: t/temptable_basic.test:185
DROP TABLE t_point;
--#
-- source: t/temptable_basic.test:186
DROP TABLE t_geom;
--#
-- source: t/temptable_basic.test:192
CREATE TABLE t_pk (
  pk INT NOT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/temptable_basic.test:197
INSERT INTO t_pk VALUES
        (1),
	(2),
	(3);
--#
-- source: t/temptable_basic.test:202
SELECT COUNT(t_pk.pk) FROM t_pk
    WHERE 1 IN (SELECT 1 FROM t_pk AS SQ2_alias1
        WHERE 1 IN (SELECT 1 FROM t_pk AS C_SQ1_alias1)
    );
--#
-- source: t/temptable_basic.test:207
DROP TABLE t_pk;
--#
-- source: t/temptable_basic.test:213
CREATE TABLE t_json(json_col JSON);
--#
-- source: t/temptable_basic.test:215
INSERT INTO t_json VALUES (
    '[
        { "name":"John Johnson", "nickname": {"stringValue": "Johnny"}},
        { "name":"John Smith"}
     ]'),
     ('[
        { "name":"John Smith"},
        { "name":"John Johnson", "nickname": {"stringValue": "Johnny"}}
     ]');
--#
-- source: t/temptable_basic.test:232
CREATE TABLE t1 (
  pk INTEGER NOT NULL,
  f1 varchar(255)
);
--#
-- source: t/temptable_basic.test:236
INSERT INTO t1 VALUES (5,'N');
--#
-- source: t/temptable_basic.test:238
CREATE TABLE t2 (
  pk int,
  f2 varchar(10)
);
--#
-- source: t/temptable_basic.test:242
INSERT INTO t2 VALUES (5,'he');
--#
-- source: t/temptable_basic.test:243
INSERT INTO t2 VALUES (5,'l');
--#
-- source: t/temptable_basic.test:245
CREATE TABLE t3 (
  f2 varchar(10),
  f3 varchar(255)
);
--#
-- source: t/temptable_basic.test:249
INSERT INTO t3 VALUES ('L','2.0');
--#
-- source: t/temptable_basic.test:253
SELECT SUM(t3.f3)
FROM t1
  LEFT JOIN t2 ON t1.pk = t2.pk
  LEFT JOIN t3 ON t2.f2 = t3.f2
GROUP BY t1.f1;
--#
-- source: t/temptable_basic.test:268
truncate performance_schema.memory_summary_global_by_event_name;
--#
-- source: t/temptable_basic.test:269
select * from performance_schema.memory_summary_global_by_event_name where event_name like 'memory/temptable%';
--#
-- source: t/temptable_basic.test:274
show variables like '%tmp_mem_storage%';
--#
-- source: t/temptable_basic.test:296
CREATE TABLE t1 (
  f1 CHAR(0) NOT NULL,
  f2 INT NOT NULL
);
--#
-- source: t/temptable_basic.test:300
INSERT INTO t1(f1, f2) VALUES('', 1);
--#
-- source: t/temptable_basic.test:301
SELECT AVG(f1) from t1 GROUP BY f2, f1;
--#
-- source: t/temptable_disk.test:9
SELECT @@global.temptable_max_mmap;
--#
-- source: t/temptable_disk.test:12
SET @@session.temptable_max_mmap=1073741824;
--#
-- source: t/temptable_disk.test:25
SELECT count_alloc > 0
FROM performance_schema.memory_summary_global_by_event_name
WHERE event_name = 'memory/temptable/physical_disk';
--#
-- source: t/temptable_disk.test:29
CREATE TABLE t (c VARCHAR(128));
--#
-- source: t/temptable_disk.test:42
SELECT * FROM
t AS t1,
t AS t2,
t AS t3,
t AS t4,
t AS t5,
t AS t6
ORDER BY 1
LIMIT 2;
--#
-- source: t/temptable_disk.test:143
SELECT sum_number_of_bytes_alloc >= 2*1024*1024
FROM performance_schema.memory_summary_global_by_event_name
WHERE event_name = 'memory/temptable/physical_ram';
--#
-- source: t/temptable_disk.test:149
SELECT sum_number_of_bytes_alloc = 4*1024*1024 + 64
FROM performance_schema.memory_summary_global_by_event_name
WHERE event_name = 'memory/temptable/physical_disk';
--#
-- source: t/temptable_error_injection.test:4
CREATE TABLE t (c INT);
--#
-- source: t/temptable_error_injection.test:17
SET debug = '+d,temptable_create_return_full';
--#
-- source: t/temptable_error_injection.test:19
SELECT * FROM (SELECT COUNT(*) FROM t GROUP BY c) as dt;
--#
-- source: t/temptable_error_injection.test:21
SET debug = '-d,temptable_create_return_full';
--#
-- source: t/temptable_fallback.test:18
SET debug = '+d,filesort_force_sort_row_ids';
--#
-- source: t/temptable_fallback.test:37
SET @@internal_tmp_mem_storage_engine = MEMORY;
--#
-- source: t/temptable_fallback.test:51
SELECT @@internal_tmp_mem_storage_engine;
--#
-- source: t/temptable_fallback.test:55
SET @@internal_tmp_mem_storage_engine = default;
--#
-- source: t/temptable_fallback.test:81
SET @@max_heap_table_size = default;
--#
-- source: t/temptable_fallback.test:87
SET @@internal_tmp_mem_storage_engine = TempTable;
--#
-- source: t/temptable_fallback.test:90
SELECT count_alloc
    FROM performance_schema.memory_summary_global_by_event_name
    WHERE event_name = 'memory/temptable/physical_disk'
    INTO @id1;
--#
-- source: t/temptable_fallback.test:105
SELECT count_alloc
    FROM performance_schema.memory_summary_global_by_event_name
    WHERE event_name = 'memory/temptable/physical_disk'
    INTO @id2;
--#
-- source: t/temptable_fallback.test:148
SELECT (@id1<@id2);
--#
-- source: t/temptable_fallback.test:159
SET debug = '+d,temptable_fetch_from_disk_return_null';
--#
-- source: t/temptable_fallback.test:180
SET debug = '-d,temptable_fetch_from_disk_return_null';
--#
-- source: t/temptable_fallback.test:187
SET optimizer_switch="hash_join=on";
--#
-- source: t/temptable_myisam.test:51
SET optimizer_switch = "derived_merge=off";
--#
-- source: t/temptable_myisam.test:52
CREATE TABLE t1 (
  col1 BIGINT NOT NULL,
  col2 BIGINT NOT NULL
) ENGINE=MyISAM;
--#
-- source: t/temptable_myisam.test:56
INSERT INTO t1 VALUES (8, 109), (4, 98), (4, 120), (7, 103), (4, 112);
--#
-- source: t/temptable_myisam.test:59
SELECT col1
FROM t1
WHERE ( NOT EXISTS (
  SELECT col2
  FROM t1
  WHERE ( 7 ) IN (
    SELECT v1.col1
    FROM ( v1 JOIN ( SELECT * FROM t1 ) AS d1
      ON ( d1.col2 = v1.col2 )
    )
  )
));
--#
-- source: t/temptable_no_pad_collation.test:19
SET @big_tables_saved = @@big_tables;
--#
-- source: t/temptable_no_pad_collation.test:20
SET @optimizer_switch_saved = @@optimizer_switch;
--#
-- source: t/temptable_no_pad_collation.test:26
SELECT pad_attribute FROM information_schema.collations
    WHERE collation_name = 'utf8mb4_0900_ai_ci';
--#
-- source: t/temptable_no_pad_collation.test:28
SELECT pad_attribute FROM information_schema.collations
    WHERE collation_name = 'utf8mb4_general_ci';
--#
-- source: t/temptable_no_pad_collation.test:35
CREATE TABLE table_char_no_pad (
    f1 CHAR(20) COLLATE utf8mb4_0900_ai_ci
);
--#
-- source: t/temptable_no_pad_collation.test:38
INSERT INTO table_char_no_pad VALUES ('ABC  ');
--#
-- source: t/temptable_no_pad_collation.test:39
INSERT INTO table_char_no_pad VALUES ('XYZ');
--#
-- source: t/temptable_no_pad_collation.test:40
INSERT INTO table_char_no_pad VALUES ('XYZ ');
--#
-- source: t/temptable_no_pad_collation.test:43
CREATE TABLE table_varchar_no_pad (
    f1 VARCHAR(20) COLLATE utf8mb4_0900_ai_ci
);
--#
-- source: t/temptable_no_pad_collation.test:46
INSERT INTO table_varchar_no_pad VALUES ('ABC  ');
--#
-- source: t/temptable_no_pad_collation.test:47
INSERT INTO table_varchar_no_pad VALUES ('XYZ');
--#
-- source: t/temptable_no_pad_collation.test:48
INSERT INTO table_varchar_no_pad VALUES ('XYZ ');
--#
-- source: t/temptable_no_pad_collation.test:51
CREATE TABLE table_char_pad_space (
    f1 CHAR(20) COLLATE utf8mb4_general_ci
);
--#
-- source: t/temptable_no_pad_collation.test:54
INSERT INTO table_char_pad_space VALUES ('ABC  ');
--#
-- source: t/temptable_no_pad_collation.test:55
INSERT INTO table_char_pad_space VALUES ('XYZ');
--#
-- source: t/temptable_no_pad_collation.test:56
INSERT INTO table_char_pad_space VALUES ('XYZ ');
--#
-- source: t/temptable_no_pad_collation.test:59
CREATE TABLE table_varchar_pad_space (
    f1 VARCHAR(20) COLLATE utf8mb4_general_ci
);
--#
-- source: t/temptable_no_pad_collation.test:62
INSERT INTO table_varchar_pad_space VALUES ('ABC  ');
--#
-- source: t/temptable_no_pad_collation.test:63
INSERT INTO table_varchar_pad_space VALUES ('XYZ');
--#
-- source: t/temptable_no_pad_collation.test:64
INSERT INTO table_varchar_pad_space VALUES ('XYZ ');
--#
-- source: t/temptable_no_pad_collation.test:75
SET @@optimizer_switch = "derived_merge=off";
--#
-- source: t/temptable_no_pad_collation.test:81
SET SESSION big_tables = 0;
--#
-- source: t/temptable_no_pad_collation.test:85
SELECT f1, COUNT(*) FROM table_varchar_no_pad GROUP BY f1;
--#
-- source: t/temptable_no_pad_collation.test:87
SELECT f1, COUNT(*) FROM table_char_no_pad GROUP BY f1;
--#
-- source: t/temptable_no_pad_collation.test:89
SELECT TRIM(f1), COUNT(*) FROM table_varchar_pad_space GROUP BY f1;
--#
-- source: t/temptable_no_pad_collation.test:91
SELECT f1, COUNT(*) FROM table_char_pad_space GROUP BY f1;
--#
-- source: t/temptable_no_pad_collation.test:93
SELECT f1 FROM (SELECT * FROM table_varchar_no_pad) AS dt WHERE f1 = 'ABC';
--#
-- source: t/temptable_no_pad_collation.test:95
SELECT f1 FROM (SELECT * FROM table_char_no_pad) AS dt WHERE f1 = 'ABC';
--#
-- source: t/temptable_no_pad_collation.test:97
SELECT f1 FROM (SELECT * FROM table_varchar_pad_space) AS dt WHERE f1 = 'ABC';
--#
-- source: t/temptable_no_pad_collation.test:99
SELECT f1 FROM (SELECT * FROM table_char_pad_space) AS dt WHERE f1 = 'ABC';
--#
-- source: t/temptable_no_pad_collation.test:145
SET SESSION big_tables = 1;
--#
-- source: t/temptable_no_pad_collation.test:173
SET SESSION big_tables = @big_tables_saved;
--#
-- source: t/temptable_no_pad_collation.test:174
SET @@optimizer_switch = @optimizer_switch_saved;
--#
-- source: t/temptable_no_pad_collation.test:176
DROP TABLE table_varchar_no_pad;
--#
-- source: t/temptable_no_pad_collation.test:177
DROP TABLE table_char_no_pad;
--#
-- source: t/temptable_no_pad_collation.test:178
DROP TABLE table_varchar_pad_space;
--#
-- source: t/temptable_no_pad_collation.test:179
DROP TABLE table_char_pad_space;
--#
-- source: t/temptable_status_vars.test:15
CREATE PROCEDURE print_status_variables(IN status_type VARCHAR(10))
BEGIN
    IF status_type = 'session' THEN
        SHOW SESSION STATUS LIKE 'Created_tmp_tables';
        SHOW SESSION STATUS LIKE 'Created_tmp_disk_tables';
        SHOW SESSION STATUS LIKE 'Count_hit_tmp_table_size';
    ELSEIF status_type = 'global' THEN
        SHOW GLOBAL STATUS LIKE 'Count_hit_tmp_table_size';
        SHOW GLOBAL STATUS LIKE 'TempTable_count_hit_max_ram';
    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid argument. Please use "session" or "global"';
    END IF;
END;
--#
-- source: t/temptable_status_vars.test:33
CREATE TABLE lob_table(c1 INT, c2 LONGBLOB);
--#
-- source: t/temptable_status_vars.test:35
INSERT INTO lob_table VALUES (1, REPEAT(1, 2*1024*1024)),
                             (2, REPEAT(2, 2*1024*1024)),
                             (3, REPEAT(3, 2*1024*1024));
--#
-- source: t/temptable_status_vars.test:38
ANALYZE TABLE lob_table;
--#
-- source: t/temptable_status_vars.test:55
SELECT @@SESSION.internal_tmp_mem_storage_engine;
--#
-- source: t/temptable_status_vars.test:56
SELECT @@SESSION.tmp_table_size;
--#
-- source: t/temptable_status_vars.test:57
SELECT @@GLOBAL.temptable_max_mmap;
--#
-- source: t/temptable_status_vars.test:65
CALL print_status_variables('global');
--#
-- source: t/temptable_status_vars.test:76
SELECT c1, COUNT(DISTINCT(c2)) FROM lob_table GROUP BY c1;
--#
-- source: t/temptable_status_vars.test:82
CALL print_status_variables('session');
--#
-- source: t/temptable_status_vars.test:95
SELECT VARIABLE_NAME, VARIABLE_VALUE
  FROM performance_schema.global_status WHERE
  VARIABLE_NAME = 'Count_hit_tmp_table_size' OR
  VARIABLE_NAME = 'TempTable_count_hit_max_ram' ORDER BY VARIABLE_NAME;
--#
-- source: t/temptable_status_vars.test:174
SET @@SESSION.tmp_table_size=2*1024;
--#
-- source: t/temptable_status_vars.test:197
SET @@SESSION.tmp_table_size=default;
--#
-- source: t/temptable_status_vars.test:226
SELECT VARIABLE_NAME, VARIABLE_VALUE
    FROM performance_schema.session_status WHERE
    VARIABLE_NAME LIKE 'Created_tmp%tables' OR
    VARIABLE_NAME = 'Count_hit_tmp_table_size' ORDER BY VARIABLE_NAME;
--#
-- source: t/temptable_status_vars.test:241
SET @@SESSION.big_tables=ON;
--#
-- source: t/temptable_status_vars.test:257
SET @@SESSION.big_tables=default;
--#
-- source: t/temptable_status_vars.test:273
SET @@SESSION.max_heap_table_size=2*1024*1024;
--#
-- source: t/temptable_status_vars.test:274
SELECT @@max_heap_table_size;
--#
-- source: t/temptable_status_vars.test:288
SET @@SESSION.max_heap_table_size=16384;
--#
-- source: t/temptable_status_vars.test:289
SET cte_max_recursion_depth=5000;
--#
-- source: t/temptable_status_vars.test:294
WITH RECURSIVE cte (c) as
  (SELECT 1 UNION ALL SELECT 1+c FROM cte WHERE c < 2000)
SELECT MIN(c), MAX(c), AVG(c) FROM cte;
--#
-- source: t/temptable_status_vars.test:304
SET @@SESSION.max_heap_table_size=default;
--#
-- source: t/temptable_status_vars.test:343
SELECT @@tmp_table_size;
--#
-- source: t/temptable_status_vars.test:358
SET @@SESSION.internal_tmp_mem_storage_engine=default;
--#
-- source: t/temptable_status_vars.test:359
DROP TABLE lob_table;
--#
-- source: t/temptable_status_vars.test:360
DROP PROCEDURE print_status_variables;
--#
-- source: t/temptable_tests_injection.test:3
CREATE TABLE t (c VARCHAR(8));
--#
-- source: t/temptable_tests_injection.test:5
INSERT INTO t VALUES ('aabbccdd');
--#
-- source: t/temptable_tests_injection.test:9
SET debug = '+d,temptable_use_char_length';
--#
-- source: t/temptable_tests_injection.test:11
SELECT DISTINCT * FROM t;
--#
-- source: t/temptable_tests_injection.test:13
SET debug = '-d,temptable_use_char_length';
--#
-- source: t/test_mysql_thd_store_service.test:16
SELECT test_thd_store_service_function();
--#
-- source: t/test_security_context.test:6
SELECT PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS
  WHERE PLUGIN_NAME='test_security_context';
--#
-- source: t/test_security_context.test:9
SET @@test_security_context_get_field = "user", @@test_security_context_get_value = "root";
--#
-- source: t/test_security_context.test:10
SELECT "OK";
--#
-- source: t/test_security_context.test:12
SET @@test_security_context_get_field = "user", @@test_security_context_get_value = "root-err";
--#
-- source: t/test_security_context.test:15
SELECT "FAIL";
--#
-- source: t/test_security_context.test:17
SET @@test_security_context_get_field = "host", @@test_security_context_get_value = "localhost";
--#
-- source: t/test_security_context.test:20
SET @@test_security_context_get_field = "ip";
--#
-- source: t/test_security_context.test:23
SET @@test_security_context_get_field = "priv_user", @@test_security_context_get_value = "root";
--#
-- source: t/test_security_context.test:26
SET @@test_security_context_get_field = "priv_host", @@test_security_context_get_value = "localhost";
--#
-- source: t/test_security_context.test:29
SET @@test_security_context_get_field = "sec_ctx_test";
--#
-- source: t/thread_cache_size.test:7
SET @saved_thread_cache_size=@@thread_cache_size;
--#
-- source: t/thread_cache_size.test:29
SHOW STATUS LIKE 'Threads_cached';
--#
-- source: t/time_truncate_fractional.test:2
SET sql_mode=time_truncate_fractional;
--#
-- source: t/time_truncate_fractional.test:7
CREATE TABLE t1 (a VARCHAR(32),
  t6 TIME(6), t5 TIME(5), t4 TIME(4),
  t3 TIME(3), t2 TIME(2), t1 TIME(1),
  t0 TIME);
--#
-- source: t/time_truncate_fractional.test:11
INSERT INTO t1 (a) VALUES ('10:10:10.9999999');
--#
-- source: t/time_truncate_fractional.test:12
INSERT INTO t1 (a) VALUES ('10:10:10.9999994');
--#
-- source: t/time_truncate_fractional.test:14
ALTER TABLE t1 MODIFY a TIME(6);
--#
-- source: t/time_truncate_fractional.test:15
UPDATE t1 SET t0=a, t1=a, t2=a, t3=a, t4=a, t5=a, t6=a;
--#
-- source: t/time_truncate_fractional.test:22
CREATE TABLE t1 (a TIME(6));
--#
-- source: t/time_truncate_fractional.test:23
INSERT INTO t1 VALUES ('10:10:10.999999');
--#
-- source: t/time_truncate_fractional.test:24
ALTER TABLE t1 MODIFY a TIME(5);
--#
-- source: t/time_truncate_fractional.test:29
ALTER TABLE t1 MODIFY a TIME;
--#
-- source: t/time_truncate_fractional.test:36
CREATE TABLE t1 (a DATETIME(6),
  t6 TIME(6), t5 TIME(5), t4 TIME(4),
  t3 TIME(3), t2 TIME(2), t1 TIME(1),
  t0 TIME);
--#
-- source: t/time_truncate_fractional.test:40
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.999999');
--#
-- source: t/time_truncate_fractional.test:41
INSERT INTO t1 (a) VALUES ('2001-01-01 23:59:59.9999994');
--#
-- source: t/time_truncate_fractional.test:49
CREATE TABLE t1 (a DECIMAL(30,7),
  t6 TIME(6), t5 TIME(5), t4 TIME(4),
  t3 TIME(3), t2 TIME(2), t1 TIME(1),
  t0 TIME);
--#
-- source: t/time_truncate_fractional.test:53
INSERT INTO t1 (a) VALUES (101010.9999999);
--#
-- source: t/time_truncate_fractional.test:55
ALTER TABLE t1 MODIFY a DOUBLE;
--#
-- source: t/time_truncate_fractional.test:65
INSERT INTO t1 VALUES ('838:59:59.9999999');
--#
-- source: t/time_truncate_fractional.test:66
INSERT INTO t1 VALUES ('-838:59:59.9999999');
--#
-- source: t/time_truncate_fractional.test:69
CREATE TABLE t1 (a TIME);
--#
-- source: t/time_truncate_fractional.test:80
INSERT INTO t1 VALUES ('11:22:33');
--#
-- source: t/time_truncate_fractional.test:81
INSERT INTO t1 VALUES ('11:22:33.123');
--#
-- source: t/time_truncate_fractional.test:82
INSERT INTO t1 VALUES ('-11:22:33');
--#
-- source: t/time_truncate_fractional.test:83
INSERT INTO t1 VALUES ('-11:22:33.1234567');
--#
-- source: t/time_truncate_fractional.test:84
CREATE TABLE t2 (b DECIMAL(20,6));
--#
-- source: t/time_truncate_fractional.test:85
INSERT INTO t2 VALUES (112233.123);
--#
-- source: t/time_truncate_fractional.test:86
INSERT INTO t2 VALUES (-112233.1234567);
--#
-- source: t/time_truncate_fractional.test:87
SELECT * FROM t1, t2 WHERE a=b;
--#
-- source: t/time_truncate_fractional.test:93
CREATE TABLE t1 (a BIGINT, b TIME(6));
--#
-- source: t/time_truncate_fractional.test:94
INSERT INTO t1 (b) VALUES ('10:10:59.500000');
--#
-- source: t/time_truncate_fractional.test:95
INSERT INTO t1 (b) VALUES ('10:10:10.500000');
--#
-- source: t/time_truncate_fractional.test:96
INSERT INTO t1 (b) VALUES ('10:10:10.499999');
--#
-- source: t/time_truncate_fractional.test:110
CREATE TABLE t2 (b VARCHAR(20));
--#
-- source: t/time_truncate_fractional.test:111
INSERT INTO t2 VALUES ('11:22:33.123');
--#
-- source: t/time_truncate_fractional.test:112
INSERT INTO t2 VALUES ('-11:22:33.123456');
--#
-- source: t/time_truncate_fractional.test:113
SELECT * FROM t1, t2 WHERE b=a;
--#
-- source: t/time_truncate_fractional.test:120
CREATE TABLE t1 AS SELECT SEC_TO_TIME(3661), CAST(SEC_TO_TIME(3661) AS CHAR);
--#
-- source: t/time_truncate_fractional.test:124
CREATE TABLE t1 AS SELECT
  SEC_TO_TIME(3661.9) AS c1,
  SEC_TO_TIME(3661.99) AS c2,
  SEC_TO_TIME(3661.999) AS c3,
  SEC_TO_TIME(3661.9999) AS c4,
  SEC_TO_TIME(3661.99999) AS c5,
  SEC_TO_TIME(3661.999999) AS c6,
  SEC_TO_TIME(3661.9999999) AS c7;
--#
-- source: t/time_truncate_fractional.test:140
CREATE TABLE t1 (hour INT, minute INT, second DECIMAL(23,7));
--#
-- source: t/time_truncate_fractional.test:141
INSERT INTO t1 VALUES
  (836, 59, 59.999999),
  (836, 59, 59.9999990),
  (836, 59, 59.9999991),
  (836, 59, 59.9999992),
  (836, 59, 59.9999993),
  (836, 59, 59.9999995),
  (836, 59, 59.9999996),
  (836, 59, 59.9999997),
  (836, 59, 59.9999998),
  (836, 59, 59.9999999);
--#
-- source: t/time_truncate_fractional.test:152
SELECT hour, minute, second, MAKETIME(hour, minute, second) AS MAKETIME
FROM t1;
--#
-- source: t/time_truncate_fractional.test:154
SELECT hour + 1, minute, second, MAKETIME(hour + 1, minute, second) AS MAKETIME
FROM t1;
--#
-- source: t/time_truncate_fractional.test:156
SELECT -hour, minute, second, MAKETIME(-hour, minute, second) AS MAKETIME
FROM t1;
--#
-- source: t/time_truncate_fractional.test:158
SELECT -hour - 1, minute, second, MAKETIME(-hour - 1, minute, second) AS MAKETIME
FROM t1;
--#
-- source: t/time_truncate_fractional.test:162
SELECT MAKETIME(838, 59, 59.0000005) AS MAKETIME;
--#
-- source: t/time_truncate_fractional.test:163
SELECT MAKETIME(838, 59, 59.00000056) AS MAKETIME;
--#
-- source: t/time_truncate_fractional.test:164
SELECT MAKETIME(838, 59, 59.000000567) AS MAKETIME;
--#
-- source: t/time_truncate_fractional.test:165
SELECT MAKETIME(838, 59, 59.0000005678) AS MAKETIME;
--#
-- source: t/time_truncate_fractional.test:166
SELECT MAKETIME(838, 59, 59.00000056789) AS MAKETIME;
--#
-- source: t/time_truncate_fractional.test:173
INSERT INTO t1 VALUES (20010101100000.1234567);
--#
-- source: t/time_truncate_fractional.test:174
INSERT INTO t1 VALUES (20010228235959.9999997);
--#
-- source: t/time_truncate_fractional.test:175
INSERT INTO t1 VALUES ('2001-01-01 10:00:00.1234567');
--#
-- source: t/time_truncate_fractional.test:176
INSERT INTO t1 VALUES ('2001-02-28 23:59:59.9999997');
--#
-- source: t/time_truncate_fractional.test:184
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999999');
--#
-- source: t/time_truncate_fractional.test:185
ALTER TABLE t1 MODIFY a DATETIME(5);
--#
-- source: t/time_truncate_fractional.test:197
CREATE TABLE t1 (a VARCHAR(32),
  t6 DATETIME(6), t5 DATETIME(5), t4 DATETIME(4),
  t3 DATETIME(3), t2 DATETIME(2), t1 DATETIME(1),
  t0 DATETIME);
--#
-- source: t/time_truncate_fractional.test:201
INSERT INTO t1 (a) VALUES ('2001-01-01 10:10:10.9999999');
--#
-- source: t/time_truncate_fractional.test:203
ALTER TABLE t1 MODIFY a DATETIME(6);
--#
-- source: t/time_truncate_fractional.test:211
CREATE TABLE t1 (a BIGINT, b DATETIME(6));
--#
-- source: t/time_truncate_fractional.test:212
INSERT INTO t1 (b) VALUES ('2001-01-01 10:10:59.500000');
--#
-- source: t/time_truncate_fractional.test:213
INSERT INTO t1 (b) VALUES ('2001-01-01 10:10:10.500000');
--#
-- source: t/time_truncate_fractional.test:214
INSERT INTO t1 (b) VALUES ('2001-01-01 10:10:10.499999');
--#
-- source: t/time_truncate_fractional.test:222
CREATE TABLE t1 (a DECIMAL(30,6),
  t6 DATETIME(6), t5 DATETIME(5), t4 DATETIME(4),
  t3 DATETIME(3), t2 DATETIME(2), t1 DATETIME(1),
  t0 DATETIME);
--#
-- source: t/time_truncate_fractional.test:226
INSERT INTO t1 (a) VALUES (20010101101010.999999);
--#
-- source: t/time_truncate_fractional.test:235
INSERT INTO t1 VALUES ('2001-01-01 11:12:13.0000019');
--#
-- source: t/time_truncate_fractional.test:236
INSERT INTO t1 VALUES ('2001-01-01 11:12:13.1000019');
--#
-- source: t/time_truncate_fractional.test:237
INSERT INTO t1 VALUES ('2001-01-01 11:12:13.9999999');
--#
-- source: t/time_truncate_fractional.test:238
SELECT a, MICROSECOND(a) FROM t1;
--#
-- source: t/time_truncate_fractional.test:239
SELECT a, EXTRACT(MICROSECOND FROM a) AS b FROM t1;
--#
-- source: t/time_truncate_fractional.test:242
SELECT MICROSECOND(CAST(20010101235959.456 AS DATETIME(6))) AS a;
--#
-- source: t/time_truncate_fractional.test:243
SELECT EXTRACT(MICROSECOND FROM CAST(20010101235959.456 AS DATETIME(6))) AS a;
--#
-- source: t/time_truncate_fractional.test:250
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999998');
--#
-- source: t/time_truncate_fractional.test:251
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999997');
--#
-- source: t/time_truncate_fractional.test:252
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999996');
--#
-- source: t/time_truncate_fractional.test:253
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999995');
--#
-- source: t/time_truncate_fractional.test:254
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999994');
--#
-- source: t/time_truncate_fractional.test:255
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999993');
--#
-- source: t/time_truncate_fractional.test:256
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999992');
--#
-- source: t/time_truncate_fractional.test:257
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999991');
--#
-- source: t/time_truncate_fractional.test:258
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999990');
--#
-- source: t/time_truncate_fractional.test:259
SELECT a, CAST(a AS DATETIME(5)) FROM t1;
--#
-- source: t/time_truncate_fractional.test:263
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99999');
--#
-- source: t/time_truncate_fractional.test:264
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99998');
--#
-- source: t/time_truncate_fractional.test:265
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99997');
--#
-- source: t/time_truncate_fractional.test:266
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99996');
--#
-- source: t/time_truncate_fractional.test:267
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99995');
--#
-- source: t/time_truncate_fractional.test:268
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99994');
--#
-- source: t/time_truncate_fractional.test:269
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99993');
--#
-- source: t/time_truncate_fractional.test:270
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99992');
--#
-- source: t/time_truncate_fractional.test:271
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99991');
--#
-- source: t/time_truncate_fractional.test:272
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99990');
--#
-- source: t/time_truncate_fractional.test:273
SELECT a, CAST(a AS DATETIME(4)) FROM t1;
--#
-- source: t/time_truncate_fractional.test:276
CREATE TABLE t1 (a DATETIME(4));
--#
-- source: t/time_truncate_fractional.test:277
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9999');
--#
-- source: t/time_truncate_fractional.test:278
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9998');
--#
-- source: t/time_truncate_fractional.test:279
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9997');
--#
-- source: t/time_truncate_fractional.test:280
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9996');
--#
-- source: t/time_truncate_fractional.test:281
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9995');
--#
-- source: t/time_truncate_fractional.test:282
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9994');
--#
-- source: t/time_truncate_fractional.test:283
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9993');
--#
-- source: t/time_truncate_fractional.test:284
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9992');
--#
-- source: t/time_truncate_fractional.test:285
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9991');
--#
-- source: t/time_truncate_fractional.test:286
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9990');
--#
-- source: t/time_truncate_fractional.test:287
SELECT a, CAST(a AS DATETIME(3)) FROM t1;
--#
-- source: t/time_truncate_fractional.test:290
CREATE TABLE t1 (a DATETIME(3));
--#
-- source: t/time_truncate_fractional.test:291
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.999');
--#
-- source: t/time_truncate_fractional.test:292
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.998');
--#
-- source: t/time_truncate_fractional.test:293
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.997');
--#
-- source: t/time_truncate_fractional.test:294
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.996');
--#
-- source: t/time_truncate_fractional.test:295
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.995');
--#
-- source: t/time_truncate_fractional.test:296
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.994');
--#
-- source: t/time_truncate_fractional.test:297
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.993');
--#
-- source: t/time_truncate_fractional.test:298
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.992');
--#
-- source: t/time_truncate_fractional.test:299
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.991');
--#
-- source: t/time_truncate_fractional.test:300
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.990');
--#
-- source: t/time_truncate_fractional.test:301
SELECT a, CAST(a AS DATETIME(2)) FROM t1;
--#
-- source: t/time_truncate_fractional.test:304
CREATE TABLE t1 (a DATETIME(2));
--#
-- source: t/time_truncate_fractional.test:305
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.99');
--#
-- source: t/time_truncate_fractional.test:306
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.98');
--#
-- source: t/time_truncate_fractional.test:307
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.97');
--#
-- source: t/time_truncate_fractional.test:308
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.96');
--#
-- source: t/time_truncate_fractional.test:309
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.95');
--#
-- source: t/time_truncate_fractional.test:310
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.94');
--#
-- source: t/time_truncate_fractional.test:311
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.93');
--#
-- source: t/time_truncate_fractional.test:312
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.92');
--#
-- source: t/time_truncate_fractional.test:313
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.91');
--#
-- source: t/time_truncate_fractional.test:314
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.90');
--#
-- source: t/time_truncate_fractional.test:315
SELECT a, CAST(a AS DATETIME(1)) FROM t1;
--#
-- source: t/time_truncate_fractional.test:318
CREATE TABLE t1 (a DATETIME(1));
--#
-- source: t/time_truncate_fractional.test:319
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.9');
--#
-- source: t/time_truncate_fractional.test:320
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.8');
--#
-- source: t/time_truncate_fractional.test:321
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.7');
--#
-- source: t/time_truncate_fractional.test:322
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.6');
--#
-- source: t/time_truncate_fractional.test:323
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.5');
--#
-- source: t/time_truncate_fractional.test:324
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.4');
--#
-- source: t/time_truncate_fractional.test:325
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.3');
--#
-- source: t/time_truncate_fractional.test:326
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.2');
--#
-- source: t/time_truncate_fractional.test:327
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.1');
--#
-- source: t/time_truncate_fractional.test:328
INSERT INTO t1 VALUES ('2001-01-01 10:10:10.0');
--#
-- source: t/time_truncate_fractional.test:329
SELECT a, CAST(a AS DATETIME) FROM t1;
--#
-- source: t/time_truncate_fractional.test:337
CAST('2001-01-01 10:10:10.9999994' AS DATETIME) AS c1,
  CAST('2001-01-01 10:10:10.9999995' AS DATETIME) AS c2,
  CAST('2001-01-01 10:10:10.9999994' AS DATETIME(6)) AS c3,
  CAST('2001-01-01 10:10:10.9999995' AS DATETIME(6)) AS c4,
  CAST(20010101101010.9999994 AS DATETIME) AS c5,
  CAST(20010101101010.9999995 AS DATETIME) AS c6,
  CAST(20010101101010.9999994 AS DATETIME(6)) AS c7,
  CAST(20010101101010.9999995 AS DATETIME(6)) AS c8;
--#
-- source: t/time_truncate_fractional.test:349
CREATE TABLE t1 (t0 DATETIME, t6 DATETIME(6));
--#
-- source: t/time_truncate_fractional.test:350
INSERT INTO t1 VALUES ('2001-01-01 00:00:00', '2001-01-01 00:00:00.999999');
--#
-- source: t/time_truncate_fractional.test:351
INSERT INTO t1 VALUES ('2001-01-01 00:00:01', '2001-01-01 00:00:01.000000');
--#
-- source: t/time_truncate_fractional.test:352
SELECT t0 FROM t1 WHERE t6='2001-01-01 00:00:00.9999998';
--#
-- source: t/time_truncate_fractional.test:353
SELECT t6 FROM t1 WHERE t6='2001-01-01 00:00:00.9999998';
--#
-- source: t/time_truncate_fractional.test:360
EXTRACT(MICROSECOND FROM '2001-01-01 00:00:00.9999994') AS c1,
  EXTRACT(MICROSECOND FROM '2001-01-01 00:00:00.9999995') AS c2,
  EXTRACT(MICROSECOND FROM 20010101000000.9999994) AS c3,
  EXTRACT(MICROSECOND FROM 20010101000000.9999995) AS c4;
--#
-- source: t/time_truncate_fractional.test:370
CREATE TABLE t1 (a TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6) ON UPDATE CURRENT_TIMESTAMP(6));
--#
-- source: t/time_truncate_fractional.test:372
ALTER TABLE t1 MODIFY a TIMESTAMP(5);
--#
-- source: t/time_truncate_fractional.test:384
CREATE TABLE t1 (a VARCHAR(32),
  t6 TIMESTAMP(6) NULL DEFAULT NULL,
  t5 TIMESTAMP(5) NULL DEFAULT NULL,
  t4 TIMESTAMP(4) NULL DEFAULT NULL,
  t3 TIMESTAMP(3) NULL DEFAULT NULL,
  t2 TIMESTAMP(2) NULL DEFAULT NULL,
  t1 TIMESTAMP(1) NULL DEFAULT NULL,
  t0 TIMESTAMP    NULL DEFAULT NULL);
--#
-- source: t/time_truncate_fractional.test:401
CREATE TABLE t1 (a BIGINT, b TIMESTAMP(6) NULL DEFAULT NULL);
--#
-- source: t/time_truncate_fractional.test:413
CREATE TABLE t1 (a TIME(6),
  t6 TIMESTAMP(6), t5 TIMESTAMP(5), t4 TIMESTAMP(4),
  t3 TIMESTAMP(3), t2 TIMESTAMP(2), t1 TIMESTAMP(1),
  t0 TIMESTAMP);
--#
-- source: t/time_truncate_fractional.test:417
INSERT INTO t1 (a) VALUES ('10:10:10.999999');
--#
-- source: t/time_truncate_fractional.test:426
CREATE TABLE t1 (a DECIMAL(30,6),
  t6 TIMESTAMP(6), t5 TIMESTAMP(5), t4 TIMESTAMP(4),
  t3 TIMESTAMP(3), t2 TIMESTAMP(2), t1 TIMESTAMP(1),
  t0 TIMESTAMP);
--#
-- source: t/time_truncate_fractional.test:440
INSERT INTO t1 VALUES ('2001-01-01 11:22:33');
--#
-- source: t/time_truncate_fractional.test:441
INSERT INTO t1 VALUES ('2001-01-01 11:22:33.123');
--#
-- source: t/time_truncate_fractional.test:442
INSERT INTO t1 VALUES ('2001-01-01 11:22:33.1234567');
--#
-- source: t/time_truncate_fractional.test:444
INSERT INTO t2 VALUES (20010101112233);
--#
-- source: t/time_truncate_fractional.test:445
INSERT INTO t2 VALUES (20010101112233.123);
--#
-- source: t/time_truncate_fractional.test:446
INSERT INTO t2 VALUES (20010101112233.1234567);
--#
-- source: t/time_truncate_fractional.test:455
CREATE TABLE t1 (a TIMESTAMP(6));
--#
-- source: t/time_truncate_fractional.test:456
INSERT INTO t1 VALUES ('1970-01-01 00:00:01.000000');
--#
-- source: t/time_truncate_fractional.test:457
INSERT INTO t1 VALUES ('2038-01-19 03:14:07.9999999');
--#
-- source: t/time_truncate_fractional.test:462
INSERT INTO t1 VALUES ('2038-01-19 03:14:07.999999');
--#
-- source: t/time_truncate_fractional.test:471
INSERT INTO t1 VALUES ('9999-12-31 23:59:59.9999999');
--#
-- source: t/time_truncate_fractional.test:472
INSERT INTO t1 VALUES ('1000-01-01 00:00:00.000000');
--#
-- source: t/time_truncate_fractional.test:476
INSERT INTO t1 VALUES ('9999-12-31 23:59:59.999999');
--#
-- source: t/time_truncate_fractional_strict.test:2
SET sql_mode='time_truncate_fractional,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
--#
-- source: t/time_truncate_fractional_strict.test:416
CREATE TABLE t1 (a TIME(6), t6 TIMESTAMP(6));
--#
-- source: t/time_truncate_fractional_strict.test:420
UPDATE t1 SET t6=a;
--#
-- source: t/time_truncate_fractional_strict.test:428
CREATE TABLE t1 (a DECIMAL(30,6), t6 TIMESTAMP(6));
--#
-- source: t/time_zone.test:14
show variables like "system_time_zone";
--#
-- source: t/time_zone.test:26
CREATE TABLE t1 (ts int);
--#
-- source: t/time_zone.test:27
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2002-10-27 01:00'));
--#
-- source: t/time_zone.test:28
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2002-10-27 02:00'));
--#
-- source: t/time_zone.test:29
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2002-10-27 03:00'));
--#
-- source: t/time_zone.test:33
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2003-03-30 02:59:59'));
--#
-- source: t/time_zone.test:34
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2003-03-30 03:00:00'));
--#
-- source: t/time_zone.test:35
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2003-03-30 03:59:59'));
--#
-- source: t/time_zone.test:36
INSERT INTO t1 (ts) VALUES (Unix_timestamp('2003-03-30 04:00:01'));
--#
-- source: t/time_zone.test:38
SELECT ts,from_unixtime(ts) FROM t1;
--#
-- source: t/time_zone.test:45
CREATE TABLE t1 (ts timestamp);
--#
-- source: t/time_zone.test:46
INSERT IGNORE INTO t1 (ts) VALUES ('2003-03-30 01:59:59'),
                                  ('2003-03-30 02:59:59'),
                           ('2003-03-30 03:00:00');
--#
-- source: t/time_zone.test:57
CREATE TABLE t1 (c1 TIMESTAMP);
--#
-- source: t/time_zone.test:58
SET TIME_ZONE = '+00:00';
--#
-- source: t/time_zone.test:59
SET explicit_defaults_for_timestamp=OFF;
--#
-- source: t/time_zone.test:61
INSERT INTO t1 VALUES('2019-10-27 00:47:42'), ('2019-10-27 00:47:42');
--#
-- source: t/time_zone.test:62
INSERT INTO t1 VALUES('2019-10-27 01:47:42'), ('2019-10-27 01:47:42');
--#
-- source: t/time_zone.test:64
SET TIME_ZONE = 'SYSTEM';
--#
-- source: t/time_zone.test:66
SELECT DISTINCT c1 FROM t1;
--#
-- source: t/time_zone.test:69
SELECT COUNT(*) FROM t1 GROUP BY c1;
--#
-- source: t/time_zone.test:77
SET explicit_defaults_for_timestamp=ON;
--#
-- source: t/time_zone.test:88
SELECT TIMESTAMP'2015-01-01 10:10:10+05:30';
--#
-- source: t/time_zone.test:89
SELECT TIMESTAMP'2015-01-01 10:10:10.1+05:30';
--#
-- source: t/time_zone.test:90
SELECT TIMESTAMP'2015-01-01 10:10:10.01+05:30';
--#
-- source: t/time_zone.test:91
SELECT TIMESTAMP'2015-01-01 10:10:10.001+05:30';
--#
-- source: t/time_zone.test:92
SELECT TIMESTAMP'2015-01-01 10:10:10.0001+05:30';
--#
-- source: t/time_zone.test:93
SELECT TIMESTAMP'2015-01-01 10:10:10.00001+05:30';
--#
-- source: t/time_zone.test:94
SELECT TIMESTAMP'2015-01-01 10:10:10.000001+05:30';
--#
-- source: t/time_zone.test:95
SELECT TIMESTAMP'2015-01-01 10:10:10.0000001+05:30';
--#
-- source: t/time_zone.test:97
SELECT TIMESTAMP'2015-01-01 10:10:10-05:30';
--#
-- source: t/time_zone.test:98
SELECT TIMESTAMP'2015-01-01 10:10:10.1-05:30';
--#
-- source: t/time_zone.test:99
SELECT TIMESTAMP'2015-01-01 10:10:10.01-05:30';
--#
-- source: t/time_zone.test:100
SELECT TIMESTAMP'2015-01-01 10:10:10.001-05:30';
--#
-- source: t/time_zone.test:101
SELECT TIMESTAMP'2015-01-01 10:10:10.0001-05:30';
--#
-- source: t/time_zone.test:102
SELECT TIMESTAMP'2015-01-01 10:10:10.00001-05:30';
--#
-- source: t/time_zone.test:103
SELECT TIMESTAMP'2015-01-01 10:10:10.000001-05:30';
--#
-- source: t/time_zone.test:104
SELECT TIMESTAMP'2015-01-01 10:10:10.0000001-05:30';
--#
-- source: t/time_zone.test:107
SELECT TIMESTAMP'2015-01-01 10:10:10+5:30';
--#
-- source: t/time_zone.test:109
SELECT TIMESTAMP'2015-01-01 10:10:10+5:030';
--#
-- source: t/time_zone.test:111
SELECT TIMESTAMP'2015-01-01 10:10:10+005:30';
--#
-- source: t/time_zone.test:113
SELECT TIMESTAMP'2001-01-01 00:00:00+02:00';
--#
-- source: t/time_zone.test:114
SELECT TIMESTAMP( '2001-01-01 00:00:00+02:00' );
--#
-- source: t/time_zone.test:117
SELECT TIMESTAMP'2015-01-01 10:10:10+05:300';
--#
-- source: t/time_zone.test:119
SELECT TIMESTAMP'2015-01-01 10:10:10.0+05:300';
--#
-- source: t/time_zone.test:121
SELECT TIMESTAMP'2015-01-01 10:10:10.0+05:30xxx';
--#
-- source: t/time_zone.test:123
SELECT TIMESTAMP'2015-01-01 10:10:10.0+25:30';
--#
-- source: t/time_zone.test:125
SELECT TIMESTAMP'2015-01-01 10:10:10+05';
--#
-- source: t/time_zone.test:127
SELECT TIMESTAMP'2015-01-01 10:10:10+05:';
--#
-- source: t/time_zone.test:129
SELECT TIMESTAMP'2015-01-01 10:10:10+0';
--#
-- source: t/time_zone.test:131
SELECT TIMESTAMP'2015-01-01 10:10:10+1';
--#
-- source: t/time_zone.test:134
SELECT TIMESTAMP'2015-01-01 10:10:10 +05:30';
--#
-- source: t/time_zone.test:136
SELECT TIMESTAMP'2015-01-01 10:10:10+14:01';
--#
-- source: t/time_zone.test:138
SELECT TIMESTAMP'2015-01-01 10:10:10-14:01';
--#
-- source: t/time_zone.test:140
SELECT TIMESTAMP'2015-01-01 10:10:10+zx:00';
--#
-- source: t/time_zone.test:142
SELECT TIMESTAMP'2015-01-01 10:10:10+00:00zx';
--#
-- source: t/time_zone.test:148
SET time_zone = '+02:00';
--#
-- source: t/time_zone.test:150
CREATE TABLE t1 ( a TIMESTAMP DEFAULT '1995-05-05 00:00:00+05:30' );
--#
-- source: t/time_zone.test:156
CREATE TABLE t1 (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  a TIMESTAMP NOT NULL
) AUTO_INCREMENT = 1;
--#
-- source: t/time_zone.test:161
INSERT INTO t1( a ) VALUES ( '2015-01-01 10:10:10' );
--#
-- source: t/time_zone.test:162
INSERT INTO t1( a ) VALUES ( '2015-01-01 10:10:10+05:30' );
--#
-- source: t/time_zone.test:166
INSERT INTO t1( a ) VALUES ( '2015-01-01 10:10:10+14:00' );
--#
-- source: t/time_zone.test:167
INSERT INTO t1( a ) VALUES ( '2015-01-01 10:10:10-14:00' );
--#
-- source: t/time_zone.test:170
SET @a = '2015-01-01 10:10:10+02:00';
--#
-- source: t/time_zone.test:171
PREPARE stmt1 FROM "INSERT INTO t1( a ) VALUES ( ? )";
--#
-- source: t/time_zone.test:172
EXECUTE stmt1 USING @a;
--#
-- source: t/time_zone.test:181
SET time_zone = '+03:00';
--#
-- source: t/time_zone.test:182
INSERT INTO t1( a ) VALUES ( '2015-01-01 10:10:10+02:00' );
--#
-- source: t/time_zone.test:186
SET time_zone = '+05:30';
--#
-- source: t/time_zone.test:188
SELECT * FROM t1 WHERE a = '2015-01-01 10:10:10+03:30';
--#
-- source: t/time_zone.test:189
SELECT * FROM t1 WHERE a = '2015-01-01 10:10:10+02:00';
--#
-- source: t/time_zone.test:190
SELECT * FROM t1 WHERE a = '2015-01-01 10:10:10+05:30';
--#
-- source: t/time_zone.test:204
CREATE TABLE t1 ( a TIMESTAMP(1) );
--#
-- source: t/time_zone.test:206
SELECT * FROM t1 WHERE a = '2015-01-01 05:40:10.1';
--#
-- source: t/time_zone.test:209
CREATE TABLE t1 ( a TIMESTAMP(2) );
--#
-- source: t/time_zone.test:211
SELECT * FROM t1 WHERE a = '2015-01-01 05:40:10.01';
--#
-- source: t/time_zone.test:214
CREATE TABLE t1 ( a TIMESTAMP(3) );
--#
-- source: t/time_zone.test:216
SELECT * FROM t1 WHERE a = '2015-01-01 05:40:10.001';
--#
-- source: t/time_zone.test:219
CREATE TABLE t1 ( a TIMESTAMP(4) );
--#
-- source: t/time_zone.test:221
SELECT * FROM t1 WHERE a = '2015-01-01 05:40:10.0001';
--#
-- source: t/time_zone.test:224
CREATE TABLE t1 ( a TIMESTAMP(5) );
--#
-- source: t/time_zone.test:226
SELECT * FROM t1 WHERE a = '2015-01-01 05:40:10.00001';
--#
-- source: t/time_zone.test:229
CREATE TABLE t1 ( a TIMESTAMP(6) );
--#
-- source: t/time_zone.test:231
SELECT * FROM t1 WHERE a = '2015-01-01 05:40:10.000001';
--#
-- source: t/time_zone.test:241
CREATE TABLE t2 ( a DATETIME DEFAULT '1995-05-05 00:00:00+05:30' );
--#
-- source: t/time_zone.test:246
CREATE TABLE t2 (
  id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  a DATETIME NOT NULL
) AUTO_INCREMENT = 1;
--#
-- source: t/time_zone.test:251
INSERT INTO t2 ( a ) VALUES ( '2015-01-01 10:10:10' );
--#
-- source: t/time_zone.test:256
INSERT INTO t2 ( a ) VALUES ( '2015-01-01 10:10:10+05:30' );
--#
-- source: t/time_zone.test:257
INSERT INTO t2 ( a ) VALUES ( '2015-01-01 10:10:10+00:00' );
--#
-- source: t/time_zone.test:261
INSERT INTO t2 ( a ) VALUES ( '2015-01-01 10:10:10+03:00' );
--#
-- source: t/time_zone.test:267
SELECT * FROM t2 WHERE a = '2015-01-01 10:10:10+03:30';
--#
-- source: t/time_zone.test:268
SELECT * FROM t2 WHERE a = '2015-01-01 10:10:10+02:00';
--#
-- source: t/time_zone.test:269
SELECT * FROM t2 WHERE a = '2015-01-01 10:10:10+05:30';
--#
-- source: t/time_zone.test:282
SELECT ADDTIME( '2001-01-01 00:00:00+02:00', '2001-01-01 00:00:00+02:00' );
--#
-- source: t/time_zone.test:286
SELECT CAST( '2001-01-01 00:00:00+02:00' AS DATETIME );
--#
-- source: t/time_zone.test:289
SELECT CONVERT_TZ( '2015-01-01 10:10:10','+00:00','+05:00' );
--#
-- source: t/time_zone.test:290
SELECT CONVERT_TZ( '2015-01-01 10:10:10+02:00','+00:00','+05:00' );
--#
-- source: t/time_zone.test:292
SELECT TO_DAYS( '2001-01-01 00:00:00+07:00' );
--#
-- source: t/time_zone.test:293
SELECT TO_DAYS( '2001-01-01 00:00:00-07:00' );
--#
-- source: t/time_zone.test:294
SELECT DATEDIFF( '2007-12-31 23:59:59+02:00', '2007-12-30  00:00:00' );
--#
-- source: t/time_zone.test:295
SELECT TIMEDIFF( '2000:01:01 00:00:00+02:00',
                 '2000:01:01 00:00:00.000001+01:00' );
--#
-- source: t/time_zone.test:297
SELECT DATE_ADD( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND );
--#
-- source: t/time_zone.test:298
SELECT DATE_SUB( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND );
--#
-- source: t/time_zone.test:299
SELECT DATE_FORMAT( '2009-10-10 23:59:59+02:00', '%W %M %Y' );
--#
-- source: t/time_zone.test:300
SELECT TIME( '2003-12-31 23:59:59+02:00' );
--#
-- source: t/time_zone.test:301
SELECT TIMESTAMP( '2003-12-31 23:59:59+02:00', '12:00:00' );
--#
-- source: t/time_zone.test:302
SELECT TIMESTAMPADD(MINUTE, 1, '2003-01-02 23:59:59+02:00' );
--#
-- source: t/time_zone.test:303
SELECT TIMESTAMPDIFF(MONTH, '2003-02-01 23:59:59+02:00', '2003-05-01' );
--#
-- source: t/time_zone.test:304
SELECT TO_SECONDS( '2009-11-29 23:59:59+02:00' );
--#
-- source: t/time_zone.test:305
SELECT UNIX_TIMESTAMP( '2015-11-13 23:59:59+02:00' );
--#
-- source: t/time_zone.test:311
SELECT CAST( '2001-01-01 00:00:00+02:00' AS DATETIME);
--#
-- source: t/time_zone.test:315
SELECT CONVERT_TZ( '2015-01-01 10:10:10', '+00:00', '+05:00' );
--#
-- source: t/time_zone.test:316
SELECT CONVERT_TZ( '2015-01-01 10:10:10+02:00', '+00:00', '+05:00' );
--#
-- source: t/time_zone.test:323
SELECT DATE_ADD( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND);
--#
-- source: t/time_zone.test:324
SELECT DATE_SUB( '2000-12-31 23:59:59+02:00', INTERVAL 1 SECOND);
--#
-- source: t/time_zone.test:335
CREATE TABLE t2 ( a DATETIME(1) );
--#
-- source: t/time_zone.test:336
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.1+05:30' );
--#
-- source: t/time_zone.test:337
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.1';
--#
-- source: t/time_zone.test:340
CREATE TABLE t2 ( a DATETIME(2) );
--#
-- source: t/time_zone.test:341
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.01+05:30' );
--#
-- source: t/time_zone.test:342
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.01';
--#
-- source: t/time_zone.test:345
CREATE TABLE t2 ( a DATETIME(3) );
--#
-- source: t/time_zone.test:346
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.001+05:30' );
--#
-- source: t/time_zone.test:347
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.001';
--#
-- source: t/time_zone.test:350
CREATE TABLE t2 ( a DATETIME(4) );
--#
-- source: t/time_zone.test:351
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.0001+05:30' );
--#
-- source: t/time_zone.test:352
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.0001';
--#
-- source: t/time_zone.test:355
CREATE TABLE t2 ( a DATETIME(5) );
--#
-- source: t/time_zone.test:356
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.00001+05:30' );
--#
-- source: t/time_zone.test:357
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.00001';
--#
-- source: t/time_zone.test:360
CREATE TABLE t2 ( a DATETIME(6) );
--#
-- source: t/time_zone.test:361
INSERT INTO t2 VALUES ( '2015-01-01 10:10:10.000001+05:30' );
--#
-- source: t/time_zone.test:362
SELECT * FROM t2 WHERE a = '2015-01-01 04:40:10.000001';
--#
-- source: t/time_zone.test:374
SET time_zone = CET;
--#
-- source: t/time_zone.test:377
CREATE TABLE t2 ( a TIMESTAMP(6) );
--#
-- source: t/time_zone.test:395
INSERT INTO t1 VALUES ( '2038-01-19 03:14:08+00:00' );
--#
-- source: t/time_zone.test:401
INSERT INTO t1 VALUES ( '9999-12-31 23:59:59.999999+00:00' );
--#
-- source: t/time_zone.test:420
INSERT INTO t2 VALUES ( '2038-01-19 03:14:08+00:00' );
--#
-- source: t/time_zone.test:426
INSERT INTO t2 VALUES ( '9999-12-31 23:59:59.999999+00:00' );
--#
-- source: t/time_zone.test:434
INSERT INTO t1 VALUES ( '2038-01-19 03:14:08' );
--#
-- source: t/time_zone.test:439
INSERT INTO t1 VALUES ( '1969-12-31 23:59:59' );
--#
-- source: t/time_zone.test:455
SET sql_mode = regexp_replace(@@sql_mode, 'NO_ZERO_IN_DATE', '');
--#
-- source: t/time_zone.test:458
SELECT TIMESTAMP '2020-00-01 08:00:00.123456+00:00';
--#
-- source: t/time_zone.test:460
SELECT TIMESTAMP '2020-01-00 08:00:00.123456+00:00';
--#
-- source: t/time_zone.test:462
CREATE TABLE t1 ( a DATETIME(6) );
--#
-- source: t/time_zone.test:465
INSERT INTO t1 VALUES ( '2020-00-01 00:00:00.123456+00:00' );
--#
-- source: t/time_zone.test:467
INSERT INTO t1 VALUES ( '2020-01-00 00:00:00.123456+00:00' );
--#
-- source: t/time_zone.test:470
SELECT * FROM t1 WHERE a = '2020-00-01 00:00:00.123456+00:00';
--#
-- source: t/time_zone.test:472
SELECT * FROM t1 WHERE a = '2020-01-00 00:00:00.123456+00:00';
--#
-- source: t/time_zone2.test:14
create table t1 (ts timestamp);
--#
-- source: t/time_zone2.test:16
set time_zone='+00:00';
--#
-- source: t/time_zone2.test:18
insert into t1 (ts) values ('2003-03-30 02:30:00');
--#
-- source: t/time_zone2.test:20
set time_zone='+10:30';
--#
-- source: t/time_zone2.test:24
set time_zone='-10:00';
--#
-- source: t/time_zone2.test:37
select Name from mysql.time_zone_name where Name in
  ('UTC','Universal','MET','Europe/Moscow','leap/Europe/Moscow','Japan','CET','US/Pacific');
--#
-- source: t/time_zone2.test:40
create table t1 (i int, ts timestamp);
--#
-- source: t/time_zone2.test:42
set time_zone='MET';
--#
-- source: t/time_zone2.test:46
insert into t1 (i, ts) values
  (unix_timestamp('2003-03-01 00:00:00'),'2003-03-01 00:00:00');
--#
-- source: t/time_zone2.test:49
insert into t1 (i, ts) values
  (unix_timestamp('2003-03-30 01:59:59'),'2003-03-30 01:59:59'),
  (unix_timestamp('2003-03-30 02:30:00'),'2003-03-30 02:30:00'),
  (unix_timestamp('2003-03-30 03:00:00'),'2003-03-30 03:00:00');
--#
-- source: t/time_zone2.test:54
insert into t1 (i, ts) values
  (unix_timestamp(20030330015959),20030330015959),
  (unix_timestamp(20030330023000),20030330023000),
  (unix_timestamp(20030330030000),20030330030000);
--#
-- source: t/time_zone2.test:59
insert into t1 (i, ts) values
  (unix_timestamp('2003-05-01 00:00:00'),'2003-05-01 00:00:00');
--#
-- source: t/time_zone2.test:62
insert into t1 (i, ts) values
  (unix_timestamp('2003-10-26 01:00:00'),'2003-10-26 01:00:00'),
  (unix_timestamp('2003-10-26 02:00:00'),'2003-10-26 02:00:00'),
  (unix_timestamp('2003-10-26 02:59:59'),'2003-10-26 02:59:59'),
  (unix_timestamp('2003-10-26 04:00:00'),'2003-10-26 04:00:00'),
  (unix_timestamp('2003-10-26 02:59:59'),'2003-10-26 02:59:59');
--#
-- source: t/time_zone2.test:69
set time_zone='UTC';
--#
-- source: t/time_zone2.test:76
set time_zone='Europe/Moscow';
--#
-- source: t/time_zone2.test:77
insert into t1 (i, ts) values
  (unix_timestamp('2004-01-01 00:00:00'),'2004-01-01 00:00:00'),
  (unix_timestamp('2004-03-28 02:30:00'),'2004-03-28 02:30:00'),
  (unix_timestamp('2004-08-01 00:00:00'),'2003-08-01 00:00:00'),
  (unix_timestamp('2004-10-31 02:30:00'),'2004-10-31 02:30:00');
--#
-- source: t/time_zone2.test:91
set time_zone='leap/Europe/Moscow';
--#
-- source: t/time_zone2.test:100
insert into t1 (i, ts) values
  (unix_timestamp('1981-07-01 03:59:59'),'1981-07-01 03:59:59'),
  (unix_timestamp('1981-07-01 04:00:00'),'1981-07-01 04:00:00');
--#
-- source: t/time_zone2.test:105
select from_unixtime(362793609);
--#
-- source: t/time_zone2.test:115
insert into t1 values ('0000-00-00 00:00:00'),('1969-12-31 23:59:59'),
                      ('1970-01-01 00:00:00'),('1970-01-01 00:00:01'),
                      ('2038-01-19 03:14:07'),('2038-01-19 03:14:08');
--#
-- source: t/time_zone2.test:122
insert into t1 values ('0000-00-00 00:00:00'),('1970-01-01 00:30:00'),
                      ('1970-01-01 01:00:00'),('1970-01-01 01:00:01'),
                      ('2038-01-19 04:14:07'),('2038-01-19 04:14:08');
--#
-- source: t/time_zone2.test:128
set time_zone='+01:30';
--#
-- source: t/time_zone2.test:129
insert into t1 values ('0000-00-00 00:00:00'),('1970-01-01 01:00:00'),
                      ('1970-01-01 01:30:00'),('1970-01-01 01:30:01'),
                      ('2038-01-19 04:44:07'),('2038-01-19 04:44:08');
--#
-- source: t/time_zone2.test:140
show variables like 'time_zone';
--#
-- source: t/time_zone2.test:141
set time_zone = default;
--#
-- source: t/time_zone2.test:149
set time_zone= '0';
--#
-- source: t/time_zone2.test:151
set time_zone= '0:0';
--#
-- source: t/time_zone2.test:153
set time_zone= '-20:00';
--#
-- source: t/time_zone2.test:155
set time_zone= '+20:00';
--#
-- source: t/time_zone2.test:157
set time_zone= 'Some/Unknown/Time/Zone';
--#
-- source: t/time_zone2.test:162
select convert_tz(now(),'UTC', 'Universal') = now();
--#
-- source: t/time_zone2.test:163
select convert_tz(now(),'utc', 'UTC') = now();
--#
-- source: t/time_zone2.test:169
select convert_tz('1917-11-07 12:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:170
select convert_tz('1970-01-01 01:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:171
select convert_tz('1970-01-01 01:00:01', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:172
select convert_tz('2003-03-01 00:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:173
select convert_tz('2003-03-30 01:59:59', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:174
select convert_tz('2003-03-30 02:30:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:175
select convert_tz('2003-03-30 03:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:176
select convert_tz('2003-05-01 00:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:177
select convert_tz('2003-10-26 01:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:178
select convert_tz('2003-10-26 02:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:179
select convert_tz('2003-10-26 02:59:59', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:180
select convert_tz('2003-10-26 04:00:00', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:181
select convert_tz('2038-01-19 04:14:07', 'MET', 'UTC');
--#
-- source: t/time_zone2.test:187
create table t1 (tz varchar(3));
--#
-- source: t/time_zone2.test:188
insert into t1 (tz) values ('MET'), ('UTC');
--#
-- source: t/time_zone2.test:189
select tz, convert_tz('2003-12-31 00:00:00',tz,'UTC'), convert_tz('2003-12-31 00:00:00','UTC',tz) from t1 order by tz;
--#
-- source: t/time_zone2.test:193
select convert_tz('2003-12-31 04:00:00', NULL, 'UTC');
--#
-- source: t/time_zone2.test:194
select convert_tz('2003-12-31 04:00:00', 'SomeNotExistingTimeZone', 'UTC');
--#
-- source: t/time_zone2.test:195
select convert_tz('2003-12-31 04:00:00', 'MET', 'SomeNotExistingTimeZone');
--#
-- source: t/time_zone2.test:196
select convert_tz('2003-12-31 04:00:00', 'MET', NULL);
--#
-- source: t/time_zone2.test:197
select convert_tz( NULL, 'MET', 'UTC');
--#
-- source: t/time_zone2.test:206
insert into t1 (ts) values (now());
--#
-- source: t/time_zone2.test:207
select convert_tz(ts, @@time_zone, 'Japan') from t1;
--#
-- source: t/time_zone2.test:216
select convert_tz('2005-01-14 17:00:00', 'UTC', custTimeZone) from (select 'UTC' as custTimeZone) as tmp;
--#
-- source: t/time_zone2.test:223
create table t1 select convert_tz(NULL, NULL, NULL);
--#
-- source: t/time_zone2.test:233
SET @old_log_bin_trust_function_creators = @@global.log_bin_trust_function_creators;
--#
-- source: t/time_zone2.test:236
create table t1 (ldt datetime, udt datetime);
--#
-- source: t/time_zone2.test:237
create function f1(i datetime) returns datetime
  return convert_tz(i, 'UTC', 'Europe/Moscow');
--#
-- source: t/time_zone2.test:239
create trigger t1_bi before insert on t1 for each row
  set new.udt:= convert_tz(new.ldt, 'Europe/Moscow', 'UTC');
--#
-- source: t/time_zone2.test:242
insert into t1 (ldt) values ('2006-04-19 16:30:00');
--#
-- source: t/time_zone2.test:245
select ldt, f1(udt) as ldt2 from t1;
--#
-- source: t/time_zone2.test:263
CREATE TABLE t1 (t TIMESTAMP);
--#
-- source: t/time_zone2.test:271
SELECT CONVERT_TZ(NOW(), 'UTC', 'Europe/Moscow') IS NULL;
--#
-- source: t/time_zone2.test:272
UPDATE t1 SET t = CONVERT_TZ(t, 'UTC', 'Europe/Moscow');
--#
-- source: t/time_zone2.test:282
CREATE TABLE t1 (a SET('x') NOT NULL);
--#
-- source: t/time_zone2.test:284
SELECT CONVERT_TZ(1, a, 1) FROM t1;
--#
-- source: t/time_zone2.test:285
SELECT CONVERT_TZ(1, 1, a) FROM t1;
--#
-- source: t/time_zone2.test:293
SET time_zone='Europe/Moscow';
--#
-- source: t/time_zone2.test:294
CREATE TABLE t1 (a TIMESTAMP, b VARCHAR(30));
--#
-- source: t/time_zone2.test:297
INSERT INTO t1 VALUES
('2003-03-30 01:59:59', 'Before the gap'),
('2003-03-30 02:30:00', 'Inside the gap'),
('2003-03-30 03:00:00',  'After the gap');
--#
-- source: t/time_zone2.test:301
SELECT a, UNIX_TIMESTAMP(a), b FROM t1;
--#
-- source: t/time_zone2.test:303
SELECT UNIX_TIMESTAMP('2003-03-30 01:59:59'), 'Before the gap' AS b;
--#
-- source: t/time_zone2.test:304
SELECT UNIX_TIMESTAMP('2003-03-30 02:30:00'), 'Inside the gap' AS b;
--#
-- source: t/time_zone2.test:305
SELECT UNIX_TIMESTAMP('2003-03-30 03:00:00'), 'After the gap' AS b;
--#
-- source: t/time_zone2.test:306
SET time_zone=DEFAULT;
--#
-- source: t/time_zone2.test:316
CREATE FUNCTION f1() RETURNS DATETIME RETURN CONVERT_TZ('2015-01-01 00:00:00', 'UTC', 'No-such-time-zone');
--#
-- source: t/time_zone2.test:332
SET time_zone = "US/Pacific";
--#
-- source: t/time_zone2.test:333
SELECT FROM_UNIXTIME(0);
--#
-- source: t/time_zone2.test:334
SELECT UNIX_TIMESTAMP("1969-12-31 15:59:59");
--#
-- source: t/time_zone2.test:335
SELECT UNIX_TIMESTAMP("1969-12-31 16:00:00");
--#
-- source: t/time_zone2.test:336
SELECT UNIX_TIMESTAMP("1969-12-31 16:00:01");
--#
-- source: t/time_zone2.test:337
SELECT UNIX_TIMESTAMP("1970-01-01 00:00:01");
--#
-- source: t/time_zone2.test:338
SELECT UNIX_TIMESTAMP("2022-01-01 16:00:01");
--#
-- source: t/time_zone2_myisam.test:7
CREATE TABLE t1 (i INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/time_zone2_myisam.test:8
CREATE TABLE t2 (i INT PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: t/time_zone2_myisam.test:10
SET @save_table_open_cache= @@global.table_open_cache;
--#
-- source: t/time_zone2_myisam.test:19
SELECT CONVERT_TZ('2015-01-01 00:00:00', 'UTC', 'No-such-time-zone');
--#
-- source: t/time_zone3.test:27
create table t1 (i int, c varchar(20));
--#
-- source: t/time_zone3.test:29
insert into t1 values
  (unix_timestamp("2004-01-01 00:00:00"), "2004-01-01 00:00:00");
--#
-- source: t/time_zone3.test:32
insert into t1 values
  (unix_timestamp("2004-03-28 01:59:59"), "2004-03-28 01:59:59"),
  (unix_timestamp("2004-03-28 02:30:00"), "2004-03-28 02:30:00"),
  (unix_timestamp("2004-03-28 03:00:00"), "2004-03-28 03:00:00");
--#
-- source: t/time_zone3.test:37
insert into t1 values
  (unix_timestamp('2004-05-01 00:00:00'),'2004-05-01 00:00:00');
--#
-- source: t/time_zone3.test:40
insert into t1 values
  (unix_timestamp('2004-10-31 01:00:00'),'2004-10-31 01:00:00'),
  (unix_timestamp('2004-10-31 02:00:00'),'2004-10-31 02:00:00'),
  (unix_timestamp('2004-10-31 02:59:59'),'2004-10-31 02:59:59'),
  (unix_timestamp('2004-10-31 04:00:00'),'2004-10-31 04:00:00'),
  (unix_timestamp('2004-10-31 02:59:59'),'2004-10-31 02:59:59');
--#
-- source: t/time_zone3.test:47
insert into t1 values
  (unix_timestamp('1981-07-01 03:59:59'),'1981-07-01 03:59:59'),
  (unix_timestamp('1981-07-01 04:00:00'),'1981-07-01 04:00:00');
--#
-- source: t/time_zone3.test:51
insert into t1 values
  (unix_timestamp('2009-01-01 02:59:59'),'2009-01-01 02:59:59'),
  (unix_timestamp('2009-01-01 03:00:00'),'2009-01-01 03:00:00');
--#
-- source: t/time_zone3.test:55
select i, from_unixtime(i), c from t1;
--#
-- source: t/time_zone3.test:64
insert into t1 values (19730101235900), (20040101235900);
--#
-- source: t/time_zone3.test:74
SELECT FROM_UNIXTIME(1230768022), FROM_UNIXTIME(1230768023), FROM_UNIXTIME(1230768024);
--#
-- source: t/time_zone4.test:13
select unix_timestamp('1969-12-31 14:00:01');
--#
-- source: t/time_zone_debug.test:16
SET SESSION debug="+d,kill_query_on_open_table_from_tz_find";
--#
-- source: t/time_zone_debug.test:18
SELECT CONVERT_TZ(a, a, a) FROM t1;
--#
-- source: t/time_zone_debug.test:19
SET SESSION debug="-d,kill_query_on_open_table_from_tz_find";
--#
-- source: t/time_zone_debug.test:31
SET DEBUG='+d,mysql_lock_tables_kill_query';
--#
-- source: t/time_zone_debug.test:33
SELECT CONVERT_TZ('2003-10-26 01:00:00', 'There-is-no-such-time-zone-1', 'UTC');
--#
-- source: t/time_zone_debug.test:34
SET DEBUG='-d,mysql_lock_tables_kill_query';
--#
-- source: t/time_zone_debug.test:47
SET DEBUG="+d,set_cet_before_dst";
--#
-- source: t/time_zone_debug.test:48
SELECT @@SYSTEM_TIME_ZONE;
--#
-- source: t/time_zone_debug.test:49
SET DEBUG="-d,set_cet_before_dst";
--#
-- source: t/time_zone_debug.test:50
SET DEBUG="+d,set_cet_after_dst";
--#
-- source: t/time_zone_debug.test:52
SET DEBUG="-d,set_cet_after_dst";
--#
-- source: t/time_zone_dst.test:7
CREATE TABLE ts (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
                 ts TIMESTAMP);
--#
-- source: t/time_zone_dst.test:10
SELECT @@GLOBAL.TIME_ZONE;
--#
-- source: t/time_zone_dst.test:14
INSERT INTO ts(ts) VALUES
('2020-03-28 23:40:00+00:00'),
('2020-03-29 00:00:00+00:00'),
('2020-03-29 00:20:00+00:00'),
('2020-03-29 00:40:00+00:00'),
('2020-03-29 01:00:00+00:00'),
('2020-03-29 01:20:00+00:00'),
('2020-03-29 01:40:00+00:00'),
('2020-03-29 02:00:00+00:00'),
('2020-03-29 02:20:00+00:00');
--#
-- source: t/time_zone_dst.test:27
SELECT id, ts, UNIX_TIMESTAMP(ts) FROM ts;
--#
-- source: t/time_zone_dst.test:29
TRUNCATE TABLE ts;
--#
-- source: t/time_zone_dst.test:33
INSERT INTO ts(ts) VALUES
('2020-10-24 23:40:00+00:00'),
('2020-10-25 00:00:00+00:00'),
('2020-10-25 00:20:00+00:00'),
('2020-10-25 00:40:00+00:00'),
('2020-10-25 01:00:00+00:00'),
('2020-10-25 01:20:00+00:00'),
('2020-10-25 01:40:00+00:00'),
('2020-10-25 02:00:00+00:00'),
('2020-10-25 02:20:00+00:00');
--#
-- source: t/time_zone_dst.test:48
SELECT COUNT(*) FROM diffs;
--#
-- source: t/time_zone_dst.test:55
DROP TABLE ts;
--#
-- source: t/time_zone_grant.test:23
create table t1 (a int, b datetime);
--#
-- source: t/time_zone_grant.test:24
create table t2 (c int, d datetime);
--#
-- source: t/time_zone_grant.test:26
grant all privileges on test.* to mysqltest_1@localhost;
--#
-- source: t/time_zone_grant.test:30
set time_zone= '+00:00';
--#
-- source: t/time_zone_grant.test:31
set time_zone= 'Europe/Moscow';
--#
-- source: t/time_zone_grant.test:32
select convert_tz('2004-10-21 19:00:00', 'Europe/Moscow', 'UTC');
--#
-- source: t/time_zone_grant.test:33
select convert_tz(b, 'Europe/Moscow', 'UTC') from t1;
--#
-- source: t/time_zone_grant.test:35
update t1, t2 set t1.b = convert_tz('2004-10-21 19:00:00', 'Europe/Moscow', 'UTC')
              where t1.a = t2.c and t2.d = (select max(d) from t2);
--#
-- source: t/time_zone_grant.test:39
select * from mysql.time_zone_name;
--#
-- source: t/time_zone_grant.test:41
select Name, convert_tz('2004-10-21 19:00:00', Name, 'UTC') from mysql.time_zone_name;
--#
-- source: t/time_zone_grant.test:55
grant all privileges on test.t1 to mysqltest_1@localhost;
--#
-- source: t/time_zone_grant.test:56
grant all privileges on test.t2 to mysqltest_1@localhost;
--#
-- source: t/time_zone_grant.test:63
select convert_tz('2004-11-31 12:00:00', 'Europe/Moscow', 'UTC');
--#
-- source: t/time_zone_grant.test:65
update t1, t2 set t1.b = convert_tz('2004-11-30 12:00:00', 'Europe/Moscow', 'UTC')
              where t1.a = t2.c and t2.d = (select max(d) from t2);
--#
-- source: t/time_zone_grant.test:71
select Name, convert_tz('2004-11-30 12:00:00', Name, 'UTC') from mysql.time_zone_name;
--#
-- source: t/time_zone_grant.test:79
create table t2 (a int, b varchar(40));
--#
-- source: t/time_zone_grant.test:80
update t1 set b = '2005-01-01 10:00';
--#
-- source: t/time_zone_grant.test:81
update t1 set b = convert_tz(b, 'UTC', 'UTC');
--#
-- source: t/time_zone_grant.test:82
update t1 join t2 on (t1.a = t2.a) set t1.b = '2005-01-01 10:00' where t2.b = 'foo';
--#
-- source: t/time_zone_grant.test:83
update t1 join t2 on (t1.a = t2.a) set t1.b = convert_tz('2005-01-01 10:00','UTC','UTC') where t2.b = 'foo';
--#
-- source: t/time_zone_grant.test:104
insert into t1 values (1, 20010101000000), (2, 20020101000000);
--#
-- source: t/time_zone_grant.test:108
create view v1 as select a, convert_tz(b, 'UTC', 'Europe/Moscow') as lb from t1;
--#
-- source: t/time_zone_grant.test:112
select * from v1, mysql.time_zone;
--#
-- source: t/time_zone_grant.test:115
create view v1 as select a, convert_tz(b, 'UTC', 'Europe/Moscow') as lb from t1, mysql.time_zone;
--#
-- source: t/time_zone_with_dst.test:14
SET time_zone = 'CET';
--#
-- source: t/time_zone_with_dst.test:16
CREATE TABLE ts1 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:17
CREATE TABLE dt1 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:19
CREATE TABLE ts2 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:20
CREATE TABLE dt2 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:22
CREATE TABLE ts3 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:23
CREATE TABLE dt3 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:25
CREATE TABLE ts4 ( a TIMESTAMP );
--#
-- source: t/time_zone_with_dst.test:26
CREATE TABLE dt4 ( a DATETIME );
--#
-- source: t/time_zone_with_dst.test:38
INSERT INTO ts1 VALUES ('2018-10-28 00:30:00+00:00'),
                       ('2018-10-28 00:59:00+00:00'),
                       ('2018-10-28 01:00:00+00:00'),
                       ('2018-10-28 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:43
SELECT * FROM ts1;
--#
-- source: t/time_zone_with_dst.test:47
INSERT INTO dt1 VALUES ('2018-10-28 00:30:00+00:00'),
                       ('2018-10-28 00:59:00+00:00'),
                       ('2018-10-28 01:00:00+00:00'),
                       ('2018-10-28 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:52
SELECT * FROM dt1;
--#
-- source: t/time_zone_with_dst.test:59
INSERT INTO ts2 VALUES ('2018-10-28 00:30:00+12:34'),
                       ('2018-10-28 00:59:00+12:34'),
                       ('2018-10-28 01:00:00+12:34'),
                       ('2018-10-28 01:30:00+12:34');
--#
-- source: t/time_zone_with_dst.test:64
SELECT * FROM ts2;
--#
-- source: t/time_zone_with_dst.test:68
INSERT INTO dt2 VALUES ('2018-10-28 00:30:00+12:34'),
                       ('2018-10-28 00:59:00+12:34'),
                       ('2018-10-28 01:00:00+12:34'),
                       ('2018-10-28 01:30:00+12:34');
--#
-- source: t/time_zone_with_dst.test:73
SELECT * FROM dt2;
--#
-- source: t/time_zone_with_dst.test:78
INSERT INTO ts3 VALUES ('2018-10-27 23:06:00-01:24'),
                       ('2018-10-27 23:06:00-01:53'),
                       ('2018-10-27 23:06:00-01:54'),
                       ('2018-10-27 23:06:00-02:24');
--#
-- source: t/time_zone_with_dst.test:83
SELECT * FROM ts3;
--#
-- source: t/time_zone_with_dst.test:87
INSERT INTO dt3 VALUES ('2018-10-27 23:06:00-01:24'),
                       ('2018-10-27 23:06:00-01:53'),
                       ('2018-10-27 23:06:00-01:54'),
                       ('2018-10-27 23:06:00-02:24');
--#
-- source: t/time_zone_with_dst.test:92
SELECT * FROM dt3;
--#
-- source: t/time_zone_with_dst.test:99
INSERT INTO ts4 VALUES ('2019-03-31 00:30:00+00:00'),
                       ('2019-03-31 00:59:00+00:00'),
                       ('2019-03-31 01:00:00+00:00'),
                       ('2019-03-31 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:104
SELECT * FROM ts4;
--#
-- source: t/time_zone_with_dst.test:108
INSERT INTO dt4 VALUES ('2019-03-31 00:30:00+00:00'),
                       ('2019-03-31 00:59:00+00:00'),
                       ('2019-03-31 01:00:00+00:00'),
                       ('2019-03-31 01:30:00+00:00');
--#
-- source: t/time_zone_with_dst.test:113
SELECT * FROM dt4;
--#
-- source: t/time_zone_with_dst.test:115
DROP TABLE ts1, dt1, ts2, dt2, ts3, dt3, ts4, dt4;
--#
-- source: t/timestamps_in_priv_tables.test:12
CREATE TABLE t1(i int, j int);
--#
-- source: t/timestamps_in_priv_tables.test:13
CREATE USER test_user;
--#
-- source: t/timestamps_in_priv_tables.test:14
CREATE PROCEDURE timestamp_test() SELECT 1;
--#
-- source: t/timestamps_in_priv_tables.test:24
GRANT SELECT(i, j) ON t1 TO test_user;
--#
-- source: t/timestamps_in_priv_tables.test:27
GRANT EXECUTE ON PROCEDURE timestamp_test TO test_user;
--#
-- source: t/timestamps_in_priv_tables.test:30
GRANT PROXY ON root TO test_user;
--#
-- source: t/timestamps_in_priv_tables.test:61
CREATE TABLE tables_bkp AS SELECT USER,TIMESTAMP FROM mysql.tables_priv;
--#
-- source: t/timestamps_in_priv_tables.test:62
CREATE TABLE columns_bkp AS SELECT USER,TIMESTAMP FROM mysql.columns_priv;
--#
-- source: t/timestamps_in_priv_tables.test:63
CREATE TABLE procs_bkp AS SELECT USER,TIMESTAMP FROM mysql.procs_priv;
--#
-- source: t/timestamps_in_priv_tables.test:64
CREATE TABLE proxies_bkp AS SELECT USER,TIMESTAMP FROM mysql.proxies_priv;
--#
-- source: t/timestamps_in_priv_tables.test:73
REVOKE SELECT(i) ON t1 FROM test_user;
--#
-- source: t/timestamps_in_priv_tables.test:76
REVOKE EXECUTE ON PROCEDURE timestamp_test FROM test_user;
--#
-- source: t/timestamps_in_priv_tables.test:79
REVOKE PROXY ON root FROM test_user;
--#
-- source: t/timestamps_in_priv_tables.test:103
CREATE DATABASE dump;
--#
-- source: t/timestamps_in_priv_tables.test:104
CREATE TABLE dump.tables_priv AS SELECT * FROM mysql.tables_priv;
--#
-- source: t/timestamps_in_priv_tables.test:105
TRUNCATE TABLE dump.tables_priv;
--#
-- source: t/timestamps_in_priv_tables.test:114
DROP DATABASE dump;
--#
-- source: t/timestamps_in_priv_tables.test:115
DROP TABLE procs_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:116
DROP TABLE columns_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:117
DROP TABLE tables_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:118
DROP TABLE proxies_bkp;
--#
-- source: t/timestamps_in_priv_tables.test:120
DROP PROCEDURE timestamp_test;
--#
-- source: t/timestamps_in_priv_tables.test:121
DROP USER test_user;
--#
-- source: t/tls_certificate_validation_ca_path.test:7
call mtr.add_suppression("Unable to get certificate");
--#
-- source: t/tls_certificate_validation_ca_path.test:8
call mtr.add_suppression('Failed to initialize TLS for channel: mysql_main');
--#
-- source: t/tmpdir.test:6
SET @@tmpdir= 'no/such/directory';
--#
-- source: t/tmpdir.test:35
CALL mtr.add_suppression("Cannot create temporary merge file");
--#
-- source: t/tmpdir.test:36
SET @@innodb_tmpdir= NULL;
--#
-- source: t/tmpdir.test:37
CREATE TABLE test.t(a text);
--#
-- source: t/tmpdir.test:40
ALTER TABLE test.t ADD fulltext(a);
--#
-- source: t/tmpdir.test:41
DROP TABLE test.t;
--#
-- source: t/trans_read_only.test:9
SET @transaction_read_only_save = @@transaction_read_only;
--#
-- source: t/transactional_acl_tables.test:7
CALL mtr.add_suppression("Storage engine '.*' does not support system tables. \\[mysql.*\\]");
--#
-- source: t/transactional_acl_tables.test:8
CALL mtr.add_suppression("Column count of mysql.* is wrong. "
                         "Expected .*, found .*. "
                         "The table is probably corrupted");
--#
-- source: t/transactional_acl_tables.test:11
CALL mtr.add_suppression("Cannot load from mysql.*. The table is probably corrupted");
--#
-- source: t/transactional_acl_tables.test:18
SET innodb_lock_wait_timeout= 1;
--#
-- source: t/transactional_acl_tables.test:21
SELECT user, host FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:58
INSERT INTO mysql.user(user, host, ssl_cipher, x509_issuer, x509_subject)
VALUES ('u2', 'h', '', '', '');
--#
-- source: t/transactional_acl_tables.test:96
DROP USER u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:103
CREATE USER u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:106
SELECT user, host, password_lifetime FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:111
SELECT user, host FROM mysql.user WHERE user = 'u2' AND host = 'h' FOR UPDATE;
--#
-- source: t/transactional_acl_tables.test:198
DROP USER u1a@h, u2a@h, u3a@h;
--#
-- source: t/transactional_acl_tables.test:213
SELECT user, host FROM mysql.user WHERE user = 'u1' AND host = 'h' FOR UPDATE;
--#
-- source: t/transactional_acl_tables.test:246
SELECT user, host, LENGTH(authentication_string)>0 FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:344
SELECT user, select_priv FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:395
SELECT * FROM mysql.db WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:447
SELECT user, table_name, table_priv FROM mysql.tables_priv WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:500
SELECT user, column_name, column_priv FROM mysql.columns_priv WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:553
SELECT user, routine_name, proc_priv FROM mysql.procs_priv WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:565
GRANT SELECT ON *.* TO u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:617
GRANT SELECT ON test.* TO u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:658
SELECT user FROM mysql.user WHERE host = 'h';
--#
-- source: t/transactional_acl_tables.test:671
GRANT SELECT ON t1 TO u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:726
GRANT SELECT(a) ON t1 TO u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:781
GRANT EXECUTE ON PROCEDURE p1 TO u1@h, u2@h, u3@h;
--#
-- source: t/transactional_acl_tables.test:1145
DROP USER u2@h;
--#
-- source: t/transactional_acl_tables.test:1191
CREATE PROCEDURE p1() SET PASSWORD FOR u1@h = '12345';
--#
-- source: t/trigger-compat-debug.test:29
DELETE FROM mysql.user WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:30
DELETE FROM mysql.db WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:31
DELETE FROM mysql.tables_priv WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:32
DELETE FROM mysql.columns_priv WHERE User LIKE 'mysqltest_%';
--#
-- source: t/trigger-compat-debug.test:41
CREATE USER mysqltest_dfn@localhost;
--#
-- source: t/trigger-compat-debug.test:42
CREATE USER mysqltest_inv@localhost;
--#
-- source: t/trigger-compat-debug.test:44
GRANT CREATE, TRIGGER ON mysqltest_db1.* TO mysqltest_dfn@localhost;
--#
-- source: t/trigger-compat-debug.test:55
CREATE TABLE t1(num_value INT);
--#
-- source: t/trigger-compat-debug.test:56
CREATE TABLE t2(user_str TEXT);
--#
-- source: t/trigger-compat-debug.test:58
CREATE TRIGGER wl2818_trg1 BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 VALUES(CURRENT_USER());
--#
-- source: t/trigger-compat-debug.test:74
CREATE TABLE patch (a blob);
--#
-- source: t/trigger-compat-debug.test:80
'$MYSQLD_DATADIR/mysqltest_db1/t1.TRG' 
FROM patch;
--#
-- source: t/trigger-compat-debug.test:82
DROP TABLE patch;
--#
-- source: t/trigger-compat-debug.test:92
CREATE TRIGGER wl2818_trg2 AFTER INSERT ON t1
  FOR EACH ROW
    INSERT INTO t2 VALUES(CURRENT_USER());
--#
-- source: t/trigger-compat-debug.test:98
SELECT trigger_name, definer FROM INFORMATION_SCHEMA.TRIGGERS ORDER BY trigger_name;
--#
-- source: t/trigger-compat-debug.test:103
SELECT * FROM INFORMATION_SCHEMA.TRIGGERS ORDER BY trigger_name;
--#
-- source: t/trigger-compat-debug.test:106
DROP TRIGGER wl2818_trg1;
--#
-- source: t/trigger-compat-debug.test:107
DROP TRIGGER wl2818_trg2;
--#
-- source: t/trigger-compat-debug.test:113
DROP USER mysqltest_dfn@localhost;
--#
-- source: t/trigger-compat-debug.test:114
DROP USER mysqltest_inv@localhost;
--#
-- source: t/trigger-compat-debug.test:115
DROP DATABASE mysqltest_db1;
--#
-- source: t/trigger-compat-debug.test:135
INSERT INTO t3 VALUES (1), (2), (3);
--#
-- source: t/trigger-compat-debug.test:203
CREATE DEFINER=`root`@`localhost` TRIGGER tr11 BEFORE INSERT ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/trigger-compat-debug.test:204
CREATE DEFINER=`root`@`localhost` TRIGGER tr12 AFTER INSERT ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/trigger-compat-debug.test:205
CREATE DEFINER=`root`@`localhost` TRIGGER tr13 BEFORE DELETE ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/trigger-compat-debug.test:206
CREATE DEFINER=`root`@`localhost` TRIGGER tr14 AFTER DELETE ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/trigger-compat-debug.test:207
CREATE DEFINER=`root`@`localhost` TRIGGER tr15 BEFORE UPDATE ON t1 FOR EACH ROW SET @a=1;
--#
-- source: t/trigger-compat-debug.test:210
UPDATE mysql.triggers SET action_statement = 'DELETE FROM t1 a USING t1 a',
  action_statement_utf8 = 'DELETE FROM t1 a USING t1 a'
  WHERE name = 'tr13';
--#
-- source: t/trigger-compat-debug.test:213
UPDATE mysql.triggers SET action_statement = 'DELETE FROM non_existing_table',
  action_statement_utf8 = 'DELETE FROM non_existing_table'
  WHERE name = 'tr14';
--#
-- source: t/trigger-compat-debug.test:216
UPDATE mysql.triggers SET action_statement = 'DELETE FROM non_existing_table a USING non_existing_table a',
  action_statement_utf8= 'DELETE FROM non_existing_table a USING non_existing_table a'
  WHERE name = 'tr15';
--#
-- source: t/trigger-compat-debug.test:230
CREATE TRIGGER tr16 AFTER UPDATE ON t1 FOR EACH ROW INSERT INTO t1 VALUES (1);
--#
-- source: t/trigger-compat-debug.test:238
UPDATE t1 SET a = 1 WHERE a = 1;
--#
-- source: t/trigger-compat-debug.test:243
DROP TRIGGER tr13;
--#
-- source: t/trigger-compat-debug.test:252
DROP TRIGGER tr11;
--#
-- source: t/trigger-compat-debug.test:253
DROP TRIGGER tr12;
--#
-- source: t/trigger-compat-debug.test:254
DROP TRIGGER tr14;
--#
-- source: t/trigger-compat-debug.test:255
DROP TRIGGER tr15;
--#
-- source: t/trigger-single-table.test:15
SELECT @@GLOBAL.table_open_cache_instances;
--#
-- source: t/trigger-single-table.test:18
CREATE FUNCTION transaction_id()
RETURNS BIGINT
BEGIN
  RETURN connection_id();
END;
//
DELIMITER ;//

CREATE TABLE t1
(
  id  BIGINT NOT NULL PRIMARY KEY,
  tr1 BIGINT NOT NULL,
  tr2 BIGINT NOT NULL
);

DELIMITER;
--#
-- source: t/trigger-single-table.test:34
CREATE TRIGGER t1_insert_trigger
BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
    SET NEW.tr1 = connection_id();
    SET NEW.tr2 = transaction_id();
END;
//
DELIMITER ;//

INSERT INTO t1(id) VALUES (1);
SELECT id,
       tr1 = connection_id() AS "tr1 valid",
       tr2 = connection_id() AS "tr2 valid"
FROM t1
WHERE id=1;

--enable_connect_log
connect (conn1, localhost, root, , test);
connection conn1;

INSERT INTO t1(id) VALUES (2);
SELECT id,
       tr1 = connection_id() AS "tr1 valid", 
       tr2 = connection_id() AS "tr2 valid"
FROM t1
WHERE id=2;


SELECT COUNT(DISTINCT tr1), COUNT(DISTINCT tr2) FROM t1;

disconnect conn1;
connection default;

DROP TABLE t1;
DROP FUNCTION transaction_id;


--source include/wait_until_count_sessions.inc
--#
-- source: t/trigger-trans.test:11
create table t1 (a varchar(16), b int) engine=innodb;
--#
-- source: t/trigger-trans.test:13
create trigger t1_bi before insert on t1 for each row
begin
 set new.a := upper(new.a);
 set new.b := new.b + 3;
end|
delimiter ;|
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Lion', 10);
select * from t1;
optimize table t1;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Unicorn', 20);
select * from t1;
alter table t1 add column c int default 0;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('Alice', 30, 1);
select * from t1;

alter table t1 rename to t1;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Crown', 40, 1);
select * from t1;
alter table t1 rename to t1, add column d int default 0;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Pie', 50, 1, 1);
select * from t1;
alter table t1 add primary key(b), algorithm=copy;
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' and event_object_table = 't1';
insert into t1 values ('The Mirror', 60, 1, 1);
select * from t1;
drop table t1;





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1(a INT PRIMARY KEY) ENGINE=innodb;
CREATE TABLE t2(b INT, FOREIGN KEY(b) REFERENCES t1(a)) ENGINE=innodb;

INSERT INTO t1 VALUES (1);

CREATE TRIGGER t1_bd BEFORE DELETE ON t1 FOR EACH ROW SET @a = 1;
CREATE TRIGGER t1_ad AFTER DELETE ON t1 FOR EACH ROW SET @b = 1;

SET @a = 0;
SET @b = 0;

--error ER_TRUNCATE_ILLEGAL_FK
TRUNCATE t1;

SELECT @a, @b;

DELETE FROM t1;

SELECT @a, @b;

INSERT INTO t1 VALUES (1);

DELETE FROM t1;

SELECT @a, @b;

DROP TABLE t2, t1;


--echo End of 5.0 tests

--echo BUG
--echo Trigger fired multiple times leads to gaps in auto_increment sequence
create table t1 (a int, val char(1)) engine=InnoDB;
create table t2 (b int auto_increment primary key,
 val char(1)) engine=InnoDB;
create trigger t1_after_insert after
 insert on t1 for each row insert into t2 set val=NEW.val;
insert into t1 values ( 123, 'a'), ( 123, 'b'), ( 123, 'c'),
 (123, 'd'), (123, 'e'), (123, 'f'), (123, 'g');
insert into t1 values ( 654, 'a'), ( 654, 'b'), ( 654, 'c'),
 (654, 'd'), (654, 'e'), (654, 'f'), (654, 'g');
select * from t2 order by b;
drop trigger t1_after_insert;
drop table t1,t2;


--echo Bug
--echo Code fixed in Bug

--enable_connect_log

CREATE TABLE t1 (id int unsigned PRIMARY KEY, val int DEFAULT 0)
ENGINE=InnoDB;
INSERT INTO t1 (id) VALUES (1), (2);

CREATE TABLE t2 (id int PRIMARY KEY);
CREATE TABLE t3 LIKE t2;


DELIMITER //;
CREATE TRIGGER bef_insert BEFORE INSERT ON t2 FOR EACH ROW
BEGIN
   DECLARE CONTINUE HANDLER FOR 1062 BEGIN END;
   INSERT INTO t3 (id) VALUES (NEW.id);
   INSERT INTO t3 (id) VALUES (NEW.id);
END//
DELIMITER ;//


START TRANSACTION;
UPDATE t1 SET val = val + 1;


--connect (con2,localhost,root,,test,,)
SET SESSION innodb_lock_wait_timeout = 2;

--error ER_LOCK_WAIT_TIMEOUT
UPDATE t1 SET val = val + 1;



INSERT INTO t2 (id) VALUES (1);


disconnect con2;
--source include/wait_until_disconnected.inc
connection default; 

DROP TABLE t3, t2, t1;

--disable_connect_log
--#
-- source: t/trigger-trans_myisam.test:16
create table t1 (c int primary key) engine=innodb;
--#
-- source: t/trigger-trans_myisam.test:17
create table t2 (c int) engine=myisam;
--#
-- source: t/trigger-trans_myisam.test:18
create table t3 (c int) engine=myisam;
--#
-- source: t/trigger-trans_myisam.test:19
insert into t1 (c) values (1);
--#
-- source: t/trigger.test:19
create trigger trg before insert on t1 for each row set @a:=1;
--#
-- source: t/trigger.test:24
drop trigger trg;
--#
-- source: t/trigger.test:27
create trigger trg before insert on t1 for each row set @a:=new.i;
--#
-- source: t/trigger.test:28
insert into t1 values (123);
--#
-- source: t/trigger.test:36
create table t1 (i int not null, j int);
--#
-- source: t/trigger.test:38
create trigger trg before insert on t1 for each row 
begin 
  if isnull(new.j) then
    set new.j:= new.i * 10;
  end if;
end|
insert into t1 (i) values (1)|
insert into t1 (i,j) values (2, 3)|
select * from t1|
drop trigger trg|
drop table t1|
delimiter ;|



create table t1 (i int not null primary key);
create trigger trg after insert on t1 for each row 
  set @a:= if(@a,concat(@a, ":", new.i), new.i);
set @a:="";
insert into t1 values (2),(3),(4),(5);
select @a;
drop trigger trg;
drop table t1;



create table t1 (aid int not null primary key, balance int not null default 0);
insert into t1 values (1, 1000), (2,3000);
delimiter;
--#
-- source: t/trigger.test:67
create trigger trg before update on t1 for each row 
begin
  declare loc_err varchar(255);
  if abs(new.balance - old.balance) > 1000 then
    set new.balance:= old.balance;
    set loc_err := concat("Too big change for aid = ", new.aid);
    set @update_failed:= if(@update_failed, concat(@a, ":", loc_err), loc_err);
  end if;
end|
set @update_failed:=""|
update t1 set balance=1500|
select @update_failed;
select * from t1|
drop trigger trg|
drop table t1|
delimiter ;|


create table t1 (i int);
insert into t1 values (1),(2),(3),(4);
create trigger trg after update on t1 for each row 
  set @total_change:=@total_change + new.i - old.i;
set @total_change:=0;
update t1 set i=3;
select @total_change;
drop trigger trg;
drop table t1;



create table t1 (i int);
insert into t1 values (1),(2),(3),(4);
create trigger trg before delete on t1 for each row 
  set @del_sum:= @del_sum + old.i;
set @del_sum:= 0;
delete from t1 where i <= 3;
select @del_sum;
drop trigger trg;
drop table t1;



create table t1 (i int);
insert into t1 values (1),(2),(3),(4);
create trigger trg after delete on t1 for each row set @del:= 1;
set @del:= 0;
delete from t1 where i <> 0;
select @del;
drop trigger trg;
drop table t1;


create table t1 (i int, j int);

delimiter;
--#
-- source: t/trigger.test:122
create trigger trg1 before insert on t1 for each row 
begin
  if new.j > 10 then
    set new.j := 10;
  end if;
end|
create trigger trg2 before update on t1 for each row 
begin
  if old.i % 2 = 0 then
    set new.j := -1;
  end if;
end|
create trigger trg3 after update on t1 for each row 
begin
  if new.j = -1 then
    set @fired:= "Yes";
  end if;
end|
delimiter ;|
set @fired:="";
insert into t1 values (1,2),(2,3),(3,14);
select @fired;
select * from t1;
update t1 set j= 20;
select @fired;
select * from t1;

drop trigger trg1;
drop trigger trg2;
drop trigger trg3;
drop table t1;




create table t1 (id int not null primary key, data int);
create trigger t1_bi before insert on t1 for each row
  set @log:= concat(@log, "(BEFORE_INSERT: new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_ai after insert on t1 for each row
  set @log:= concat(@log, "(AFTER_INSERT: new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_bu before update on t1 for each row
  set @log:= concat(@log, "(BEFORE_UPDATE: old=(id=", old.id, ", data=", old.data,
                                        ") new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_au after update on t1 for each row
  set @log:= concat(@log, "(AFTER_UPDATE: old=(id=", old.id, ", data=", old.data,
                                       ") new=(id=", new.id, ", data=", new.data,"))");
create trigger t1_bd before delete on t1 for each row
  set @log:= concat(@log, "(BEFORE_DELETE: old=(id=", old.id, ", data=", old.data,"))");
create trigger t1_ad after delete on t1 for each row
  set @log:= concat(@log, "(AFTER_DELETE: old=(id=", old.id, ", data=", old.data,"))");

set @log:= "";
insert into t1 values (1, 1);
select @log;

set @log:= "";
insert ignore t1 values (1, 2);
select @log;

set @log:= "";
insert into t1 (id, data) values (1, 3), (2, 2) on duplicate key update data= data + 1;
select @log;







set @log:= "";
replace t1 values (1, 4), (3, 3);
select @log;


drop trigger t1_bd;
drop trigger t1_ad;
set @log:= "";
replace t1 values (1, 5);
select @log;


drop table t1;






create table t1 (id int primary key, data varchar(10), fk int);
create table t2 (event varchar(100));
create table t3 (id int primary key);
create trigger t1_ai after insert on t1 for each row 
  insert into t2 values (concat("INSERT INTO t1 id=", new.id, " data='", new.data, "'"));
insert into t1 (id, data) values (1, "one"), (2, "two");
select * from t1;
select * from t2;
drop trigger t1_ai;

delimiter;
--#
-- source: t/trigger.test:221
create trigger t1_bi before insert on t1 for each row
begin
  if exists (select id from t3 where id=new.fk) then
    insert into t2 values (concat("INSERT INTO t1 id=", new.id, " data='", new.data, "' fk=", new.fk));
  else
    insert into t2 values (concat("INSERT INTO t1 FAILED id=", new.id, " data='", new.data, "' fk=", new.fk));
    set new.id= NULL;
  end if;
end|
delimiter ;|
insert into t3 values (1);
--error ER_BAD_NULL_ERROR
insert into t1 values (4, "four", 1), (5, "five", 2);
select * from t1;
select * from t2;
drop table t1, t2, t3;

create table t1 (id int primary key, data varchar(10));
create table t2 (seq int);
insert into t2 values (10);
create function f1 () returns int return (select max(seq) from t2);
delimiter;
--#
-- source: t/trigger.test:243
create trigger t1_bi before insert on t1 for each row
begin
  if new.id > f1() then
    set new.id:= f1();
  end if;
end|
delimiter ;|
insert into t1 values (1, "first");
insert into t1 values (f1(), "max");
select * from t1;
drop table t1, t2;
drop function f1;


create table t1 (id int primary key, fk_t2 int);
create table t2 (id int primary key, fk_t3 int);
create table t3 (id int primary key);
insert into t1 values (1,1), (2,1), (3,2);
insert into t2 values (1,1), (2,2);
insert into t3 values (1), (2);
create trigger t3_ad after delete on t3 for each row
  delete from t2 where fk_t3=old.id;
create trigger t2_ad after delete on t2 for each row
  delete from t1 where fk_t2=old.id;
delete from t3 where id = 1;
select * from t1 left join (t2 left join t3 on t2.fk_t3 = t3.id) on t1.fk_t2 = t2.id;
drop table t1, t2, t3;


create table t1 (id int primary key, copy int);
create table t2 (id int primary key, data int);
insert into t2 values (1,1), (2,2);
create trigger t1_bi before insert on t1 for each row
  set new.copy= (select data from t2 where id = new.id);
create trigger t1_bu before update on t1 for each row
  set new.copy= (select data from t2 where id = new.id);
insert into t1 values (1,3), (2,4), (3,3);
update t1 set copy= 1 where id = 2;
select * from t1;
drop table t1, t2;




create table t1 (i int);
create table t3 (i int);

--error ER_TRG_NO_SUCH_ROW_IN_TRG
create trigger trg before insert on t1 for each row set @a:= old.i;
--error ER_TRG_NO_SUCH_ROW_IN_TRG
create trigger trg before delete on t1 for each row set @a:= new.i;
--error ER_TRG_CANT_CHANGE_ROW
create trigger trg before update on t1 for each row set old.i:=1;
--error ER_TRG_NO_SUCH_ROW_IN_TRG
create trigger trg before delete on t1 for each row set new.i:=1;
--error ER_TRG_CANT_CHANGE_ROW
create trigger trg after update on t1 for each row set new.i:=1;
--error ER_BAD_FIELD_ERROR
create trigger trg before update on t1 for each row set new.j:=1;
--error ER_BAD_FIELD_ERROR
create trigger trg before update on t1 for each row set @a:=old.j;






--error ER_NO_SUCH_TABLE
create trigger trg before insert on t2 for each row set @a:=1;

create trigger trg before insert on t1 for each row set @a:=1;
--error ER_TRG_ALREADY_EXISTS
create trigger trg after insert on t1 for each row set @a:=1;
--error ER_TRG_ALREADY_EXISTS
create trigger trg before insert on t3 for each row set @a:=1;
create trigger trg2 before insert on t3 for each row set @a:=1;
drop trigger trg2;
drop trigger trg;

--error ER_TRG_DOES_NOT_EXIST
drop trigger trg;

create view v1 as select * from t1;
--error ER_WRONG_OBJECT
create trigger trg before insert on v1 for each row set @a:=1;
drop view v1;

drop table t1;
drop table t3;

create temporary table t1 (i int);
--error ER_TRG_ON_VIEW_OR_TEMP_TABLE
create trigger trg before insert on t1 for each row set @a:=1;
drop table t1;









create table t1 (x1col char);  
create trigger tx1 before insert on t1 for each row set new.x1col = 'x';
insert into t1 values ('y');
drop trigger tx1;
drop table t1;







create table t1 (i int);
insert into t1 values (1), (2);
create trigger trg1 before delete on t1 for each row set @del_before:= @del_before + old.i;
create trigger trg2 after delete on t1 for each row set @del_after:= @del_after + old.i;
set @del_before:=0, @del_after:= 0;
delete from t1;
select @del_before, @del_after;
drop trigger trg1;
drop trigger trg2;
drop table t1;



create table t1 (a int);
create trigger trg1 before insert on t1 for each row set new.a= 10;
drop table t1;
create table t1 (a int);
insert into t1 values ();
select * from t1;
drop table t1;


create database mysqltest;
use mysqltest;
create table t1 (i int);
create trigger trg1 before insert on t1 for each row set @a:= 1;

drop database mysqltest;
use test;



create database mysqltest;
create table mysqltest.t1 (i int);
--error ER_TRG_IN_WRONG_SCHEMA
create trigger trg1 before insert on mysqltest.t1 for each row set @a:= 1;
use mysqltest;
--error ER_NO_SUCH_TABLE
create trigger test.trg1 before insert on t1 for each row set @a:= 1;
drop database mysqltest;
use test;




create table t1 (i int, j int default 10, k int not null, key (k));
create table t2 (i int);
insert into t1 (i, k) values (1, 1);
insert into t2 values (1);
create trigger trg1 before update on t1 for each row set @a:= @a + new.j - old.j;
create trigger trg2 after update on t1 for each row set @b:= "Fired";
set @a:= 0, @b:= "";

update t1, t2 set j = j + 10 where t1.i = t2.i;
select @a, @b;
insert into t1 values (2, 13, 2);
insert into t2 values (2);
set @a:= 0, @b:= "";


update t1, t2 set j = j + 15 where t1.i = t2.i and t1.k >= 2;
select @a, @b;



create trigger trg3 before delete on t1 for each row set @c:= @c + old.j;
create trigger trg4 before delete on t2 for each row set @d:= @d + old.i;
create trigger trg5 after delete on t1 for each row set @e:= "After delete t1 fired";
create trigger trg6 after delete on t2 for each row set @f:= "After delete t2 fired";
set @c:= 0, @d:= 0, @e:= "", @f:= "";
delete t1, t2 from t1, t2 where t1.i = t2.i;
select @c, @d, @e, @f;

drop table t1, t2;




delimiter;
--#
-- source: t/trigger.test:437
create table t1 (i int, j int default 10)|
create table t2 (i int)|
insert into t2 values (1), (2)|
create trigger trg1 before insert on t1 for each row 
begin
  if new.i = 1 then
    set new.j := 1;
  end if;
end|
create trigger trg2 after insert on t1 for each row set @a:= 1|
set @a:= 0|
insert into t1 (i) select * from t2|
select * from t1|
select @a|

drop table t1, t2|
delimiter ;|


create table t1 (i int, j int, k int);
create trigger trg1 before insert on t1 for each row set new.k = new.i;
create trigger trg2 after insert on t1 for each row set @b:= "Fired"; 
set @b:="";

load data infile '../../std_data/rpl_loaddata.dat' into table t1 (@a, i);
select *, @b from t1;
set @b:="";

load data infile '../../std_data/loaddata5.dat' into table t1 fields terminated by '' enclosed by '' (i, j);
select *, @b from t1;

drop table t1;

create table t1 (i int, bt int, k int, key(k));
create table t2 (i int);
insert into t1 values (1, 1, 1), (2, 2, 2);
insert into t2 values (1), (2), (3);

create trigger bi before insert on t1 for each row set @a:= new.bt;
create trigger bu before update on t1 for each row set @a:= new.bt;
create trigger bd before delete on t1 for each row set @a:= old.bt;
alter table t1 drop column bt;



--error ER_BAD_FIELD_ERROR
insert into t1 values (3, 3);
select * from t1;
--error ER_BAD_FIELD_ERROR
update t1 set i = 2;
select * from t1;
--error ER_BAD_FIELD_ERROR
delete from t1;
select * from t1;
--error ER_BAD_FIELD_ERROR
load data infile '../../std_data/loaddata5.dat' into table t1 fields terminated by '' enclosed by '' (i, k);
select * from t1;
--error ER_BAD_FIELD_ERROR
insert into t1 select 3, 3;
select * from t1;

--error ER_BAD_FIELD_ERROR
update t1, t2 set k = k + 10 where t1.i = t2.i;
select * from t1;
--error ER_BAD_FIELD_ERROR
update t1, t2 set k = k + 10 where t1.i = t2.i and k < 2;
select * from t1;

--error ER_BAD_FIELD_ERROR
delete t1, t2 from t1 straight_join t2 where t1.i = t2.i;
select * from t1;
--error ER_BAD_FIELD_ERROR
delete t2, t1 from t2 straight_join t1 where t1.i = t2.i;
select * from t1;



alter table t1 add primary key (i);
drop trigger bi;
--error ER_BAD_FIELD_ERROR
insert into t1 values (2, 4) on duplicate key update k= k + 10;
select * from t1;
--error ER_BAD_FIELD_ERROR
replace into t1 values (2, 4);
select * from t1;

drop table t1, t2;





create table t1 (col1 int, col2 int); 
insert into t1 values (1, 2);
create function bug5893 () returns int return 5;
create trigger t1_bu before update on t1 for each row set new.col1= bug5893();
drop function bug5893; 
--error ER_SP_DOES_NOT_EXIST
update t1 set col2 = 4;

drop trigger t1_bu;
drop table t1;




set sql_mode='ansi';
create table t1 ("t1 column" int);
create trigger t1_bi before insert on t1 for each row set new."t1 column" = 5;
set sql_mode="";
insert into t1 values (0);

create trigger t1_af after insert on t1 for each row set @a=10;
insert into t1 values (0);
select * from t1;
select @a;
--replace_column 6 
show triggers;
drop table t1;

set sql_mode="traditional";
create table t1 (a date);

insert into t1 values ('2004-01-00');
set sql_mode="";
create trigger t1_bi before insert on t1 for each row set new.a = '2004-01-00';
set sql_mode="traditional";
insert into t1 values ('2004-01-01');
select * from t1;
set sql_mode=default;
show create table t1;
--replace_column 6 
show triggers;
drop table t1;




create table t1 (id int);
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row reset binary logs and gtids;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row RESET REPLICA;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush tables with read lock;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush logs;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush status;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush user_resources;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush tables;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
create trigger t1_ai after insert on t1 for each row flush privileges;

create trigger t1_ai after insert on t1 for each row call p1();
create procedure p1() flush tables;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() reset binary logs and gtids;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() RESET REPLICA;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush privileges;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush tables with read lock;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush tables;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush logs;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush status;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
create procedure p1() flush user_resources;
--error ER_STMT_NOT_ALLOWED_IN_SF_OR_TRG
insert into t1 values (0);

drop procedure p1;
drop table t1;




create table t1 (id int, data int, username varchar(16));
insert into t1 (id, data) values (1, 0);
delimiter;
--#
-- source: t/trigger.test:647
create trigger t1_whoupdated before update on t1 for each row
begin
  declare user varchar(32);
  declare i int;
  select user() into user;
  set NEW.username = user;
  select count(*) from ((select 1) union (select 2)) as d1 into i;
end|
delimiter ;|
update t1 set data = 1;

connection addconroot1;
update t1 set data = 2;

connection default;
drop table t1;





create table t1 (c1 int, c2 datetime);
delimiter;
--#
-- source: t/trigger.test:682
create procedure bug11587(x char(16))
begin
  select "hello";
  select "hello again";
end|

create trigger tr1 before insert on t1 for each row 
begin 
  call bug11587(new.c2);
  set new.c2= '2004-04-02';
end|
delimiter ;|

--error ER_SP_NO_RETSET
insert into t1 (c1) values (4),(5),(6);
select * from t1;

drop procedure bug11587;
drop table t1;





create table t1 (f1 integer);
create table t2 (f2 integer);
create trigger t1_ai after insert on t1
  for each row insert into t2 values (new.f1+1);
create trigger t2_ai after insert on t2
  for each row insert into t1 values (new.f2+1);

set @SAVE_SP_RECURSION_LEVELS=@@max_sp_recursion_depth;
set @@max_sp_recursion_depth=100;
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
insert into t1 values (1);
set @@max_sp_recursion_depth=@SAVE_SP_RECURSION_LEVELS;
select * from t1;
select * from t2;
drop trigger t1_ai;
drop trigger t2_ai;
create trigger t1_bu before update on t1
  for each row insert into t1 values (2);
insert into t1 values (1);
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
update t1 set f1= 10;
select * from t1;
drop trigger t1_bu;
create trigger t1_bu before update on t1
  for each row delete from t1 where f1=new.f1;
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
update t1 set f1= 10;
select * from t1;
drop trigger t1_bu;

create trigger t1_bi before insert on t1
  for each row set new.f1=(select sum(f1) from t1);
insert into t1 values (3);
select * from t1;
drop trigger t1_bi;
drop tables t1, t2;








--disable_testcase BUG
create table t1 (id int);
create table t2 (id int);
create table t3 (id int);
create function f1() returns int return (select max(id)+2 from t2);
create view v1 as select f1() as f;


connection addconroot1;
lock tables t2 write;
connection default;
send insert into t1 values ((select max(id) from t2)), (2);
--sleep 1
connection addconroot2;
create trigger t1_trg before insert on t1 for each row set NEW.id:= 1;
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;


insert into t2 values (3);
connection addconroot1;
lock tables t2 write;
connection default;
send insert into t1 values ((select max(id) from t2)), (4);
--sleep 1
connection addconroot2;
drop trigger t1_trg;
create trigger t1_trg before insert on t1 for each row
  insert into t3 values (new.id);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;


connection addconroot1;
lock tables t2 write;
connection default;
send insert into t1 values ((select max(f) from v1)), (6);
--sleep 1
connection addconroot2;
drop trigger t1_trg;
create trigger t1_trg before insert on t1 for each row
  insert into t3 values (new.id + 100);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;




drop trigger t1_trg;
connection addconroot1;
lock tables t2 write;
connection default;
send update t1, t2 set t1.id=10 where t1.id=t2.id;
--sleep 1
connection addconroot2;
create trigger t1_trg before update on t1 for each row
  insert into t3 values (new.id);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;


drop view v1;
drop trigger t1_trg;
create view v1 as select t1.id as id1 from t1, t2 where t1.id= t2.id;
insert into t2 values (10);
connection addconroot1;
lock tables t2 write;
connection default;
send update v1 set id1= 11;
--sleep 1
connection addconroot2;
create trigger t1_trg before update on t1 for each row
  insert into t3 values (new.id + 100);
connection addconroot1;
unlock tables;
connection default;
reap;
select * from t1;
select * from t3;

drop function f1;
drop view v1;
drop table t1, t2, t3;
--enable_testcase





create table t1 (id int);
create table t2 (id int);
create trigger t1_bi before insert on t1 for each row insert into t2 values (new.id);
prepare stmt1 from "insert into t1 values (10)";
create procedure p1() insert into t1 values (10); 
call p1();

drop trigger t1_bi;

execute stmt1;
call p1();
deallocate prepare stmt1;
drop procedure p1;



create table t3 (id int);
create trigger t1_bi after insert on t1 for each row insert into t2 values (new.id);
prepare stmt1 from "insert into t1 values (10)";
create procedure p1() insert into t1 values (10); 
call p1();

drop trigger t1_bi;
create trigger t1_bi after insert on t1 for each row insert into t3 values (new.id);
execute stmt1;
call p1();
deallocate prepare stmt1;
drop procedure p1;
drop table t1, t2, t3;









create table t1 (a int);
DELIMITER //;
CREATE PROCEDURE `p1`()
begin
  insert into t1 values (1);
end//
create trigger trg before insert on t1 for each row 
begin 
  declare done int default 0;
  set done= not done;
end//
DELIMITER ;//
CALL p1();
drop procedure p1;
drop table t1;






connection addconwithoutdb;
--error ER_NO_DB_ERROR
create trigger t1_bi before insert on test.t1 for each row set @a:=0;
--error ER_NO_SUCH_TABLE
create trigger test.t1_bi before insert on t1 for each row set @a:=0;
--error ER_NO_DB_ERROR
drop trigger t1_bi;
connection default;






create table t1 (id int);
create trigger t1_bi before insert on t1 for each row set @a:=new.id;
create trigger t1_ai after insert on test.t1 for each row set @b:=new.id;
insert into t1 values (101);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';
rename table t1 to t2;

insert into t2 values (102);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';

alter table t2 rename to t3;
insert into t3 values (103);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';

alter table t3 rename to t4, add column val int default 0;
insert into t4 values (104, 1);
select @a, @b;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test';

drop trigger t1_bi;
drop trigger t1_ai;
drop table t4;

create database mysqltest;
use mysqltest;
create table t1 (id int);
create trigger t1_bi before insert on t1 for each row set @a:=new.id;
insert into t1 values (101);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';
--error ER_TRG_IN_WRONG_SCHEMA
rename table t1 to test.t2;
insert into t1 values (102);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';

--error ER_TRG_DOES_NOT_EXIST
drop trigger test.t1_bi;

--error ER_TRG_IN_WRONG_SCHEMA
alter table t1 rename to test.t1;
insert into t1 values (103);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';

--error ER_TRG_DOES_NOT_EXIST
drop trigger test.t1_bi;
--error ER_TRG_IN_WRONG_SCHEMA
alter table t1 rename to test.t1, add column val int default 0;
insert into t1 values (104);
select @a;
--sorted_result
select trigger_schema, trigger_name, event_object_schema,
       event_object_table, action_statement from information_schema.triggers
       where event_object_schema = 'test' or event_object_schema = 'mysqltest';

show create table t1;

--error ER_TRG_DOES_NOT_EXIST
drop trigger test.t1_bi;
drop trigger t1_bi;
drop table t1;
drop database mysqltest;
use test;




create table t1 (i int);
--error ER_SP_BADRETURN
create trigger t1_bi before insert on t1 for each row return 0;
insert into t1 values (1);
drop table t1;









create table t1 (a varchar(64), b int);
create table t2 like t1;
create trigger t1_ai after insert on t1 for each row
  set @a:= (select max(a) from t1);
insert into t1 (a) values
  ("Twas"),("brillig"),("and"),("the"),("slithy"),("toves"),
  ("Did"),("gyre"),("and"),("gimble"),("in"),("the"),("wabe");
create trigger t2_ai after insert on t2 for each row
  set @a:= (select max(a) from t2);
insert into t2 select * from t1;
load data infile '../../std_data/words.dat' into table t1 (a);
drop trigger t1_ai;
drop trigger t2_ai;

create function f1() returns int return (select max(b) from t1);
insert into t1 values
  ("All",f1()),("mimsy",f1()),("were",f1()),("the",f1()),("borogoves",f1()),
  ("And",f1()),("the",f1()),("mome", f1()),("raths",f1()),("outgrabe",f1());
create function f2() returns int return (select max(b) from t2);
insert into t2 select a, f2() from t1;
load data infile '../../std_data/words.dat' into table t1 (a) set b:= f1();
drop function f1;
drop function f2;
drop table t1, t2;







create table t1(i int not null, j int not null, n numeric(15,2), primary key(i,j));
create table t2(i int not null, n numeric(15,2), primary key(i));
delimiter;
--#
-- source: t/trigger.test:1067
create trigger t1_ai after insert on t1 for each row
begin
  declare sn numeric(15,2);
  select sum(n) into sn from t1 where i=new.i;
  replace into t2 values(new.i, sn);
end|
delimiter ;|
insert into t1 values
  (1,1,10.00),(1,2,10.00),(1,3,10.00),(1,4,10.00),(1,5,10.00),
  (1,6,10.00),(1,7,10.00),(1,8,10.00),(1,9,10.00),(1,10,10.00),
  (1,11,10.00),(1,12,10.00),(1,13,10.00),(1,14,10.00),(1,15,10.00);
select * from t1;
select * from t2;
drop tables t1, t2;




CREATE TABLE t1 (
    conn_id INT,
    trigger_conn_id INT
);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  SET NEW.trigger_conn_id = CONNECTION_ID();

INSERT INTO t1 (conn_id, trigger_conn_id) VALUES (CONNECTION_ID(), -1);

connect (con1,localhost,root,,);
INSERT INTO t1 (conn_id, trigger_conn_id) VALUES (CONNECTION_ID(), -1);
connection default;
disconnect con1;

SELECT * FROM t1 WHERE conn_id != trigger_conn_id;

DROP TRIGGER t1_bi;
DROP TABLE t1;






CREATE TABLE t1 (i1 INT);

SET @save_sql_mode=@@sql_mode;

SET SQL_MODE='';

CREATE TRIGGER t1_ai AFTER INSERT ON t1 FOR EACH ROW
  SET @x = 5/0;

SET SQL_MODE='traditional';

CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW
  SET @x = 5/0;

SET @x=1;
INSERT INTO t1 VALUES (@x);
SELECT @x;

SET @x=2;
UPDATE t1 SET i1 = @x;
SELECT @x;

SET SQL_MODE='';

SET @x=3;
INSERT INTO t1 VALUES (@x);
SELECT @x;

SET @x=4;
UPDATE t1 SET i1 = @x;
SELECT @x;

SET @@sql_mode=@save_sql_mode;

DROP TRIGGER t1_ai;
DROP TRIGGER t1_au;
DROP TABLE t1;






--disable_warnings
DROP TABLE IF EXISTS t1;
DROP PROCEDURE IF EXISTS p1;
DROP PROCEDURE IF EXISTS p2;
--enable_warnings

CREATE TABLE t1 (i1 INT);



INSERT INTO t1 VALUES (3);
CREATE PROCEDURE p1(OUT i1 INT) DETERMINISTIC NO SQL SET i1 = 5;
CREATE PROCEDURE p2(INOUT i1 INT) DETERMINISTIC NO SQL SET i1 = i1 * 7;
delimiter //;
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  CALL p1(NEW.i1);
  CALL p2(NEW.i1);
END//
delimiter ;//
UPDATE t1 SET i1 = 11 WHERE i1 = 3;
DROP TRIGGER t1_bu;
DROP PROCEDURE p2;
DROP PROCEDURE p1;



INSERT INTO t1 VALUES (13);
CREATE PROCEDURE p1(OUT i1 INT) DETERMINISTIC NO SQL SET @a = 17;
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  CALL p1(OLD.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 19 WHERE i1 = 13;
DROP TRIGGER t1_bu;
DROP PROCEDURE p1;

INSERT INTO t1 VALUES (23);
CREATE PROCEDURE p1(INOUT i1 INT) DETERMINISTIC NO SQL SET @a = i1 * 29;
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  CALL p1(OLD.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 31 WHERE i1 = 23;
DROP TRIGGER t1_bu;
DROP PROCEDURE p1;


INSERT INTO t1 VALUES (37);
CREATE PROCEDURE p1(OUT i1 INT) DETERMINISTIC NO SQL SET @a = 41;
CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW
  CALL p1(NEW.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 43 WHERE i1 = 37;
DROP TRIGGER t1_au;
DROP PROCEDURE p1;

INSERT INTO t1 VALUES (47);
CREATE PROCEDURE p1(INOUT i1 INT) DETERMINISTIC NO SQL SET @a = i1 * 49;
CREATE TRIGGER t1_au AFTER UPDATE ON t1 FOR EACH ROW
  CALL p1(NEW.i1);
--error ER_SP_NOT_VAR_ARG
UPDATE t1 SET i1 = 51 WHERE i1 = 47;
DROP TRIGGER t1_au;
DROP PROCEDURE p1;


SELECT * FROM t1;

DROP TABLE t1;








delimiter;
--#
-- source: t/trigger.test:1230
create trigger wont_work after update on mysql.user for each row
begin
 set @a:= 1;
end|

use mysql|
--error ER_NO_TRIGGERS_ON_SYSTEM_SCHEMA
create trigger wont_work after update on event for each row
begin
 set @a:= 1;
end|
use test|
delimiter ;|








--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1(c INT);
CREATE TABLE t2(c INT);

--error ER_WRONG_STRING_LENGTH
CREATE DEFINER=1234567890abcdefGHIKL1234567890abcdefGHIKL@localhost
  TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a = 1;

--error ER_WRONG_STRING_LENGTH
CREATE DEFINER=some_user_name@host_1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890abcdefghij1234567890X
  TRIGGER t2_bi BEFORE INSERT ON t2 FOR EACH ROW SET @a = 2;



DROP TABLE t1;
DROP TABLE t2;





--disable_warnings
drop table if exists t1;
drop table if exists t2;
drop table if exists t3;
drop table if exists t4;
--enable_warnings

SET @save_sql_mode=@@sql_mode;

delimiter;
--#
-- source: t/trigger.test:1286
SET sql_mode='TRADITIONAL'|
create table t1 (id int(10) not null primary key, v int(10) )|
create table t2 (id int(10) not null primary key, v int(10) )|
create table t3 (id int(10) not null primary key, v int(10) )|
create table t4 (c int)|

create trigger t4_bi before insert on t4 for each row set @t4_bi_called:=1|
create trigger t4_bu before update on t4 for each row set @t4_bu_called:=1|

insert into t1 values(10, 10)|
set @a:=1/0|
select 1/0 from t1|

create trigger t1_bi before insert on t1 for each row set @a:=1/0|

insert into t1 values(20, 20)|

drop trigger t1_bi|
create trigger t1_bi before insert on t1 for each row
begin
  insert into t2 values (new.id, new.v);
  update t2 set v=v+1 where id= new.id;
  replace t3 values (new.id, 0);
  update t2, t3 set t2.v=new.v, t3.v=new.v where t2.id=t3.id;
  create temporary table t5 select * from t1;
  delete from t5;
  insert into t5 select * from t1;
  insert into t4 values (0);
  set @check= (select count(*) from t5);
  update t4 set c= @check;
  drop temporary table t5;

  set @a:=1/0;
end|

set @check=0, @t4_bi_called=0, @t4_bu_called=0|
insert into t1 values(30, 30)|
select @check, @t4_bi_called, @t4_bu_called|

delimiter ;|

SET @@sql_mode=@save_sql_mode;

drop table t1;
drop table t2;
drop table t3;
drop table t4;






create table t1 (i int, j int key);
insert into t1 values (1,1), (2,2), (3,3);
create trigger t1_bu before update on t1 for each row
  set new.j = new.j + 10;


update t1 set i= i+ 10 where j > 2;
select * from t1;
drop table t1;




CREATE TABLE t1 (a INT PRIMARY KEY);
CREATE TABLE t2 (a INT PRIMARY KEY);
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8);

CREATE TRIGGER trg_t1 BEFORE DELETE on t1 FOR EACH ROW 
  INSERT INTO t2 VALUES (OLD.a);

FLUSH STATUS;
TRUNCATE t1;
SHOW STATUS LIKE 'handler_delete';
SELECT COUNT(*) FROM t2;

INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6),(7),(8);
DELETE FROM t2;

FLUSH STATUS;
DELETE FROM t1;
SHOW STATUS LIKE 'handler_delete';
SELECT COUNT(*) FROM t2;

DROP TRIGGER trg_t1;
DROP TABLE t1,t2;





--disable_warnings
drop table if exists t1;
drop function if exists f1;
--enable_warnings
create table t1 (i int);
create function f1() returns int return 10;
create trigger t1_bi before insert on t1 for each row set @a:= f1() + 10;
insert into t1 values ();
select @a;
connection addconroot1;
insert into t1 values ();
select @a;
connection default;
drop table t1;
drop function f1;





create table t1(a int, b varchar(50));


drop trigger not_a_trigger;

drop trigger if exists not_a_trigger;

create trigger t1_bi before insert on t1
for each row set NEW.b := "In trigger t1_bi";

insert into t1 values (1, "a");
drop trigger if exists t1_bi;
insert into t1 values (2, "b");
drop trigger if exists t1_bi;
insert into t1 values (3, "c");

select * from t1;

drop table t1;





SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
CREATE TABLE t1 (
  id int NOT NULL DEFAULT '0',
  a  varchar(10) NOT NULL,
  b  varchar(10),
  c  varchar(10),
  d  timestamp NOT NULL,
  PRIMARY KEY (id, a)
);

CREATE TABLE t2 (
  fubar_id         int unsigned NOT NULL DEFAULT '0',
  last_change_time datetime NOT NULL DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY  (fubar_id)
);

DELIMITER;
--#
-- source: t/trigger.test:1441
CREATE TRIGGER fubar_change
  AFTER UPDATE ON t1
    FOR EACH ROW
      BEGIN
        INSERT INTO t2 (fubar_id, last_change_time)
          SELECT DISTINCT NEW.id AS fubar_id, NOW() AS last_change_time
            FROM t1 WHERE (id = NEW.id) AND (OLD.c != NEW.c)
        ON DUPLICATE KEY UPDATE
          last_change_time =
            IF((fubar_id = NEW.id)AND(OLD.c != NEW.c),NOW(),last_change_time);
      END
|

DELIMITER ;|

INSERT INTO t1 (id,a, b,c,d) VALUES
 (1,'a','b','c',now()),(2,'a','b','c',now());

UPDATE t1 SET c='Bang!' WHERE id=1;

SELECT fubar_id FROM t2;

DROP TABLE t1,t2;
SET sql_mode = default;





--disable_warnings
DROP TABLE IF EXISTS bug21825_A;
DROP TABLE IF EXISTS bug21825_B;
--enable_warnings

CREATE TABLE bug21825_A (id int(10));
CREATE TABLE bug21825_B (id int(10));

delimiter //;

CREATE TRIGGER trgA AFTER INSERT ON bug21825_A
FOR EACH ROW
BEGIN
  INSERT INTO bug21825_B (id) values (1);
END//
delimiter ;//

INSERT INTO bug21825_A (id) VALUES (10);
INSERT INTO bug21825_A (id) VALUES (20);

DROP TABLE bug21825_B;


DELETE FROM bug21825_A WHERE id = 20;

DROP TABLE bug21825_A;






--disable_warnings
DROP TABLE IF EXISTS bug22580_t1;
DROP PROCEDURE IF EXISTS bug22580_proc_1;
DROP PROCEDURE IF EXISTS bug22580_proc_2;
--enable_warnings

CREATE TABLE bug22580_t1 (a INT, b INT);

DELIMITER |;
--#
-- source: t/trigger.test:1512
CREATE PROCEDURE bug22580_proc_2()
BEGIN
  DROP TABLE IF EXISTS bug22580_tmp;
  CREATE TEMPORARY TABLE bug22580_tmp (a INT);
  DROP TABLE bug22580_tmp;
END||

CREATE PROCEDURE bug22580_proc_1()
BEGIN
  CALL bug22580_proc_2();
END||

CREATE TRIGGER t1bu BEFORE UPDATE ON bug22580_t1
FOR EACH ROW 
BEGIN
  CALL bug22580_proc_1();
END||

DELIMITER ;||


INSERT INTO bug22580_t1 VALUES (1,1);

DROP TABLE bug22580_t1;
DROP PROCEDURE bug22580_proc_1;
DROP PROCEDURE bug22580_proc_2;




--disable_warnings
DROP TRIGGER IF EXISTS trg27006_a_update;
DROP TRIGGER IF EXISTS trg27006_a_insert;
--enable_warnings

CREATE TABLE t1 (
  `id` int(10) unsigned NOT NULL auto_increment,
  `val` varchar(10) NOT NULL,
  PRIMARY KEY  (`id`)
);
CREATE TABLE t2 like t1;
DELIMITER;
--#
-- source: t/trigger.test:1555
CREATE TRIGGER trg27006_a_insert AFTER INSERT ON t1 FOR EACH ROW
BEGIN
    insert into t2 values (NULL,new.val);
END |
CREATE TRIGGER trg27006_a_update AFTER UPDATE ON t1 FOR EACH ROW
BEGIN
    insert into t2 values (NULL,new.val);
END |
DELIMITER ;|

INSERT INTO t1(val) VALUES ('test1'),('test2');
SELECT * FROM t1;
SELECT * FROM t2;
INSERT INTO t1 VALUES (2,'test2') ON DUPLICATE KEY UPDATE val=VALUES(val);
INSERT INTO t1 VALUES (2,'test3') ON DUPLICATE KEY UPDATE val=VALUES(val);
INSERT INTO t1 VALUES (3,'test4') ON DUPLICATE KEY UPDATE val=VALUES(val);
SELECT * FROM t1;
SELECT * FROM t2;
DROP TRIGGER trg27006_a_insert;
DROP TRIGGER trg27006_a_update;
drop table t1,t2;





create table t1 (i int);
create trigger t1_bi before insert on t1 for each row set new.i = 7;
create trigger t1_ai after insert on t1 for each row set @a := 7;
create table t2 (j int);
insert into t2 values (1), (2);
set @a:="";
insert into t1 select * from t2;
select * from t1;
select @a;

drop trigger t1_bi;
drop trigger t1_ai;
create table t3 (isave int);
create trigger t1_bi before insert on t1 for each row insert into t3 values (new.i);
insert into t1 select * from t2;
select * from t1;
select * from t3;
drop table t1, t2, t3;

disconnect addconroot1;
disconnect addconroot2;
disconnect addconwithoutdb;

--echo
--echo Bug
--echo on X lock unnecessarily
--echo
--echo Ensure we do not open and lock tables for triggers we do not fire.
--echo
--disable_warnings
drop table if exists t1, t2;
drop trigger if exists trg_bug28502_au;
--enable_warnings

create table t1 (id int, count int);
create table t2 (id int);
delimiter;
--#
-- source: t/trigger.test:1619
create trigger trg_bug28502_au before update on t2
for each row
begin
  if (new.id is not null) then
    update t1 set count= count + 1 where id = old.id;
  end if;
end|

delimiter ;|
insert into t1 (id, count) values (1, 0);

lock table t1 write;

--connect (connection_insert, localhost, root, , test, , )
connection connection_insert;

insert into t2 set id=1;
connection default;
unlock tables;
update t2 set id=1 where id=1;
select * from t1;
select * from t2;

drop table t1, t2;
disconnect connection_insert;
--echo
--echo Additionally, provide test coverage for triggers and 
--echo all MySQL data changing commands.
--echo
--disable_warnings
drop table if exists t1, t2, t1_op_log;
drop view if exists v1;
drop trigger if exists trg_bug28502_bi;
drop trigger if exists trg_bug28502_ai;
drop trigger if exists trg_bug28502_bu;
drop trigger if exists trg_bug28502_au;
drop trigger if exists trg_bug28502_bd;
drop trigger if exists trg_bug28502_ad;
--enable_warnings
create table t1 (id int primary key auto_increment, operation varchar(255));
create table t2 (id int primary key);
create table t1_op_log(operation varchar(255));
create view v1 as select * from t1;
create trigger trg_bug28502_bi before insert on t1
for each row
  insert into t1_op_log (operation)
  values (concat("Before INSERT, new=", new.operation));

create trigger trg_bug28502_ai after insert on t1
for each row
  insert into t1_op_log (operation)
  values (concat("After INSERT, new=", new.operation));

create trigger trg_bug28502_bu before update on t1
for each row
  insert into t1_op_log (operation)
  values (concat("Before UPDATE, new=", new.operation,
                 ", old=", old.operation));

create trigger trg_bug28502_au after update on t1
for each row
  insert into t1_op_log (operation)
  values (concat("After UPDATE, new=", new.operation,
                 ", old=", old.operation));

create trigger trg_bug28502_bd before delete on t1
for each row
  insert into t1_op_log (operation)
  values (concat("Before DELETE, old=", old.operation));

create trigger trg_bug28502_ad after delete on t1
for each row
  insert into t1_op_log (operation)
  values (concat("After DELETE, old=", old.operation));

insert into t1 (operation) values ("INSERT");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

update t1 set operation="UPDATE" where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

delete from t1 where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1 (id, operation) values
(NULL, "INSERT ON DUPLICATE KEY UPDATE, inserting a new key")
on duplicate key update id=NULL, operation="Should never happen";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into t1 (id, operation) values
(@id, "INSERT ON DUPLICATE KEY UPDATE, the key value is the same")
on duplicate key update id=NULL,
operation="INSERT ON DUPLICATE KEY UPDATE, updating the duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into t1 values (NULL, "REPLACE, inserting a new key");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into t1 values (@id, "REPLACE, deleting the duplicate");

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1
select NULL, "CREATE TABLE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into t1
select @id, "CREATE TABLE ... REPLACE SELECT, deleting a duplicate key";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1 (id, operation)
select NULL, "INSERT ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into t1 (id, operation)
select @id,
"INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate"
on duplicate key update id=NULL,
operation="INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into t1 (id, operation)
select NULL, "REPLACE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into t1 (id, operation)
select @id, "REPLACE ... SELECT, deleting a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into t1 (id, operation) values (1, "INSERT for multi-DELETE");
insert into t2 (id) values (1);

delete t1.*, t2.* from t1, t2 where t1.id=1;

select * from t1;
select * from t2;
select * from t1_op_log;
truncate t1;
truncate t2;
truncate t1_op_log;

insert into t1 (id, operation) values (1, "INSERT for multi-UPDATE");
insert into t2 (id) values (1);
update t1, t2 set t1.id=2, operation="multi-UPDATE" where t1.id=1;
update t1, t2
set t2.id=3, operation="multi-UPDATE, SET for t2, but the trigger is fired" where t1.id=2;

select * from t1;
select * from t2;
select * from t1_op_log;
truncate table t1;
truncate table t2;
truncate table t1_op_log;

--echo
--echo Now do the same but use a view instead of the base table.
--echo

insert into v1 (operation) values ("INSERT");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

update v1 set operation="UPDATE" where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

delete from v1 where id=@id;

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1 (id, operation) values
(NULL, "INSERT ON DUPLICATE KEY UPDATE, inserting a new key")
on duplicate key update id=NULL, operation="Should never happen";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into v1 (id, operation) values
(@id, "INSERT ON DUPLICATE KEY UPDATE, the key value is the same")
on duplicate key update id=NULL,
operation="INSERT ON DUPLICATE KEY UPDATE, updating the duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into v1 values (NULL, "REPLACE, inserting a new key");

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into v1 values (@id, "REPLACE, deleting the duplicate");

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1
select NULL, "CREATE TABLE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into v1
select @id, "CREATE TABLE ... REPLACE SELECT, deleting a duplicate key";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1 (id, operation)
select NULL, "INSERT ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

insert into v1 (id, operation)
select @id,
"INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate"
on duplicate key update id=NULL,
operation="INSERT ... SELECT ... ON DUPLICATE KEY UPDATE, updating a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

replace into v1 (id, operation)
select NULL, "REPLACE ... SELECT, inserting a new key";

set @id=last_insert_id();

select * from t1;
select * from t1_op_log;
truncate t1_op_log;

replace into v1 (id, operation)
select @id, "REPLACE ... SELECT, deleting a duplicate";

select * from t1;
select * from t1_op_log;
truncate t1;
truncate t1_op_log;

insert into v1 (id, operation) values (1, "INSERT for multi-DELETE");
insert into t2 (id) values (1);

delete v1.*, t2.* from v1, t2 where v1.id=1;

select * from t1;
select * from t2;
select * from t1_op_log;
truncate t1;
truncate t2;
truncate t1_op_log;

insert into v1 (id, operation) values (1, "INSERT for multi-UPDATE");
insert into t2 (id) values (1);
update v1, t2 set v1.id=2, operation="multi-UPDATE" where v1.id=1;
update v1, t2
set t2.id=3, operation="multi-UPDATE, SET for t2, but the trigger is fired" where v1.id=2;

select * from t1;
select * from t2;
select * from t1_op_log;

drop view v1;
drop table t1, t2, t1_op_log;




--echo
--echo Bug
--echo
--echo The bug was fixed by the fix for Bug
--echo
--disable_warnings
drop table if exists t1;
drop temporary table if exists t2;
--enable_warnings
create table t1 (s1 int);
create temporary table t2 (s1 int);
create trigger t1_bi before insert on t1 for each row insert into t2 values (0);
create trigger t1_bd before delete on t1 for each row delete from t2;
insert into t1 values (0);
insert into t1 values (0);
select * from t1;
select * from t2;
delete from t1;
select * from t1;
select * from t2;
drop table t1;
drop temporary table t2;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP TRIGGER IF EXISTS t_insert;
DROP TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1 (a int, date_insert timestamp, PRIMARY KEY (a));
INSERT INTO t1 (a) VALUES (2),(5);
CREATE TABLE t2 (a int, b int, PRIMARY KEY (a));
DELIMITER;
--#
-- source: t/trigger.test:2008
CREATE TRIGGER t_insert AFTER INSERT ON t2 FOR EACH ROW BEGIN UPDATE t1,t2 SET
date_insert=NOW() WHERE t1.a=t2.b AND t2.a=NEW.a; END |
DELIMITER ;|
INSERT INTO t2 (a,b) VALUES (1,2);

DROP TRIGGER t_insert;

DELIMITER;
--#
-- source: t/trigger.test:2016
CREATE TRIGGER t_insert AFTER INSERT ON t2 FOR EACH ROW BEGIN UPDATE t1,t2 SET
date_insert=NOW(),b=b+1 WHERE t1.a=t2.b AND t2.a=NEW.a; END |
DELIMITER ;|
--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t2 (a,b) VALUES (3,5);

DROP TABLE t1;
DROP TRIGGER t_insert;
DROP TABLE t2;

--echo End of 5.0 tests





--disable_warnings
drop table if exists table_25411_a;
drop table if exists table_25411_b;
--enable_warnings

create table table_25411_a(a int);
create table table_25411_b(b int);

create trigger trg_25411a_ai after insert on table_25411_a
for each row
  insert into table_25411_b select new.*;

select * from table_25411_a;

--error ER_BAD_TABLE_ERROR
insert into table_25411_a values (1);

select * from table_25411_a;

drop table table_25411_a;
drop table table_25411_b;





--error ER_TRG_DOES_NOT_EXIST
SHOW CREATE TRIGGER trg;







create table t1 (i int, j int);

create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TRG_ALREADY_EXISTS
create trigger t1_bi before insert on t1 for each row begin end;
drop trigger t1_bi;
--error ER_TRG_DOES_NOT_EXIST
drop trigger t1_bi;

lock tables t1 read;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TRG_DOES_NOT_EXIST
drop trigger t1_bi;
unlock tables;

create trigger t1_bi before insert on t1 for each row begin end;
lock tables t1 read;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
create trigger t1_bi before insert on t1 for each row begin end;
--error ER_TABLE_NOT_LOCKED_FOR_WRITE
drop trigger t1_bi;
unlock tables;
drop trigger t1_bi;

lock tables t1 write;
create trigger b1_bi before insert on t1 for each row set new.i = new.i + 10;
insert into t1 values (10, 10);
drop trigger b1_bi;
insert into t1 values (10, 10);
select * from t1;
unlock tables;

drop table t1;





--disable_warnings
drop table if exists t1, t2;
drop trigger if exists trg1;
drop trigger if exists trg2;
--enable_warnings
create table t1 (a int);
create table t2 (b int);
create trigger trg1 after update on t1 for each row set @a= @a+1;
create trigger trg2 after update on t2 for each row set @b= @b+1;
insert into t1 values (1), (2), (3);
insert into t2 values (1), (2), (3);
set @a= 0;
set @b= 0;
update t1, t2 set t1.a= t1.a, t2.b= t2.b;
select @a, @b;
update t1, t2 set t1.a= t2.b, t2.b= t1.a;
select @a, @b;
update t1 set a= a;
select @a, @b;
update t2 set b= b;
select @a, @b;
update t1 set a= 1;
select @a, @b;
update t2 set b= 1;
select @a, @b;
drop trigger trg1;
drop trigger trg2;
drop table t1, t2;




CREATE TABLE t1 ( a INT, b INT );
CREATE TABLE t2 ( a INT AUTO_INCREMENT KEY, b INT );

INSERT INTO t1 (a) VALUES (1);

delimiter //;
CREATE TRIGGER tr1
BEFORE INSERT ON t2
FOR EACH ROW 
BEGIN 
  UPDATE a_nonextisting_table SET a = 1;
END//
delimiter ;//

--disable_abort_on_error ONCE
CREATE TABLE IF NOT EXISTS t2 ( a INT, b INT ) SELECT a, b FROM t1;


SELECT * FROM t2;

DROP TABLE t1, t2;

--echo 
--echo 
--echo 

--disable_warnings
DROP TRIGGER IF EXISTS trg1;
DROP TABLE IF EXISTS t1, t2;
--enable_warnings

CREATE TABLE t1 (b VARCHAR(50) NOT NULL);
CREATE TABLE t2 (a VARCHAR(10) NOT NULL DEFAULT '');

delimiter //;
CREATE TRIGGER trg1 AFTER INSERT ON t2
FOR EACH ROW BEGIN
  SELECT 1 FROM t1 c WHERE
    (@bug51650 IS NULL OR @bug51650 != c.b) AND c.b = NEW.a LIMIT 1 INTO @foo;
END//
delimiter ;//

SET @bug51650 = 1;
INSERT IGNORE INTO t2 VALUES();
INSERT IGNORE INTO t1 SET b = '777';
INSERT IGNORE INTO t2 SET a = '111';
SET @bug51650 = 1;
INSERT IGNORE INTO t2 SET a = '777';

DROP TRIGGER trg1;
DROP TABLE t1, t2;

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
DROP DATABASE IF EXISTS db1;
DROP TRIGGER IF EXISTS trg1;
DROP TABLE IF EXISTS t1, t2;
--enable_warnings

CREATE DATABASE db1;
USE db1;

CREATE TABLE t1 (b INT);
CREATE TABLE t2 (a INT);

CREATE TRIGGER trg1 BEFORE INSERT ON t2 FOR EACH ROW INSERT/*!INTO*/t1 VALUES (1);
--replace_column 6 
SHOW TRIGGERS IN db1;
--error ER_PARSE_ERROR
INSERT INTO t2 VALUES (1);
SELECT * FROM t1;

DROP DATABASE db1;
USE test;

--echo End of 5.1 tests.


--echo 
--echo 
--echo 

--disable_warnings
DROP TRIGGER IF EXISTS t1_bi;
DROP TRIGGER IF EXISTS t1_bd;
DROP TABLE IF EXISTS t1;
DROP TEMPORARY TABLE IF EXISTS t2;
--enable_warnings

CREATE TABLE t1 (s1 INT);
CREATE TEMPORARY TABLE t2 (s1 INT);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 VALUES (0);
CREATE TRIGGER t1_bd BEFORE DELETE ON t1 FOR EACH ROW DELETE FROM t2;
INSERT INTO t1 VALUES (0);
INSERT INTO t1 VALUES (0);
SELECT * FROM t1;
SELECT * FROM t2;



DELETE FROM t1;

DROP TABLE t1;
DROP TEMPORARY TABLE t2;




SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--disable_warnings
DROP TRIGGER IF EXISTS trg1;
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a INT);

delimiter;
--#
-- source: t/trigger.test:2266
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE a CHAR;
  SELECT 'ab' INTO a;
  SELECT 'ab' INTO a;
  SELECT 'a' INTO a;
END|
delimiter ;|

INSERT INTO t1 VALUES (1);

DROP TRIGGER trg1;
DROP TABLE t1;





--disable_warnings
DROP TRIGGER IF EXISTS trg1;
DROP TRIGGER IF EXISTS trg2;
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a INT);

delimiter;
--#
-- source: t/trigger.test:2294
CREATE TRIGGER trg1 BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE trg1 CHAR;
  SELECT 'ab' INTO trg1;
END|

CREATE TRIGGER trg2 AFTER INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE trg2 CHAR;
  SELECT 'ab' INTO trg2;
END|

delimiter ;|

INSERT INTO t1 VALUES (0);
SELECT * FROM t1;
SHOW WARNINGS;
INSERT INTO t1 VALUES (1),(2);

DROP TRIGGER trg1;
DROP TRIGGER trg2;
DROP TABLE t1;
SET sql_mode = default;

--echo 
--echo 
--echo 
--echo 

--disable_warnings
drop trigger if exists t1_bi;
drop temporary table if exists t1;
drop table if exists t1;
--enable_warnings

create table t1 (i int);
create trigger t1_bi before insert on t1 for each row set @a:=1;
--echo 
create temporary table t1 (j int);
--echo 
drop trigger t1_bi;
select trigger_name from information_schema.triggers
  where event_object_schema = 'test' and event_object_table = 't1';
--echo 
drop temporary table t1;
drop table t1;


--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(c TEXT);

delimiter;
--#
-- source: t/trigger.test:2350
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  DECLARE v TEXT;
  SET v = 'aaa';
  SET NEW.c = v;
END|
delimiter ;|

INSERT INTO t1 VALUES('qazwsxedc');

SELECT c FROM t1;

DROP TABLE t1;

--echo
--echo End of 5.5 tests.
--echo


--echo 
--echo 
--echo 
--echo 
--disable_warnings
DROP TABLE IF EXISTS t1, t2, t3;
DROP TRIGGER IF EXISTS t2_ai;
--enable_warnings
CREATE TABLE t2 
       (
         value CHAR(30),
         domain_id INT,
         mailaccount_id INT, 
         program CHAR(30),
         keey CHAR(30),
         PRIMARY KEY(domain_id)
       );
CREATE TABLE t3 
       (
         value CHAR(30),
         domain_id INT,
         mailaccount_id INT,
         program CHAR(30),
         keey CHAR(30),
         PRIMARY KEY(domain_id)
       );
CREATE TABLE t1 (id INT,domain CHAR(30),PRIMARY KEY(id));

delimiter;
--#
-- source: t/trigger.test:2398
CREATE TRIGGER t2_ai AFTER INSERT ON t2 FOR EACH ROW 
  UPDATE t3 ms, t1 d SET ms.value='No'
  WHERE ms.domain_id = 
    (SELECT max(id) FROM t1 WHERE domain='example.com') 
  AND ms.mailaccount_id IS NULL 
  AND ms.program='spamfilter' 
  AND ms.keey='scan_incoming';
|
delimiter ;|

INSERT INTO t1 VALUES (1, 'example.com'),
                      (2, 'mysql.com'),
                      (3, 'earthmotherwear.com'),
                      (4, 'yahoo.com'),
                      (5, 'example.com');
INSERT INTO t2 VALUES ('Yes', 1, NULL, 'spamfilter','scan_incoming');
DROP TRIGGER t2_ai;
DROP TABLE t1, t2, t3;

--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT, b INT DEFAULT 150);

delimiter;
--#
-- source: t/trigger.test:4139
CREATE TRIGGER trg_s1 BEFORE INSERT ON s1 FOR EACH ROW
  IF 1 THEN SET @sum = @sum + 1; END IF;|
DELIMITER ;|

--echo 
--echo 
--echo 
SET sql_mode = '';

--echo 
--enable_warnings
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, NULL, p_id) WHERE t.i = 1;
SHOW WARNINGS;

--echo 
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, 3, p_id) WHERE t.i = 1;
SHOW WARNINGS;
SELECT id, s_id, p_id FROM s1 ORDER BY id;

--echo 
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, 4, p_id) WHERE t.i = 1;
SHOW WARNINGS;
SELECT id, s_id, p_id FROM s1 ORDER BY id;

--echo 
--echo 
--echo 
SET sql_mode = 'STRICT_TRANS_TABLES';

--echo 
--error ER_BAD_NULL_ERROR
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, NULL, p_id) WHERE t.i = 1;

--echo 
UPDATE t1 t JOIN s1 s ON s.s_id = t.i SET p_id = IF(1=1, 5, p_id) WHERE t.i = 1;
SHOW WARNINGS;
SELECT id, s_id, p_id FROM s1 ORDER BY id;

--echo 
DROP TABLE s1, t1;
SET sql_mode = default;
--#
-- source: t/trigger_before_not_null.test:13
CREATE TABLE t1(a INT NOT NULL, b INT, c INT);
--#
-- source: t/trigger_before_not_null.test:14
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET NEW.a = 1;
--#
-- source: t/trigger_before_not_null.test:16
INSERT INTO t2 VALUES (1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:20
INSERT INTO t1 VALUES (NULL, 2, 3);
--#
-- source: t/trigger_before_not_null.test:21
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
--#
-- source: t/trigger_before_not_null.test:22
INSERT INTO t1(b, c) VALUES (200, 300);
--#
-- source: t/trigger_before_not_null.test:23
INSERT INTO t1(a) VALUES (NULL);
--#
-- source: t/trigger_before_not_null.test:32
REPLACE INTO t1 VALUES (NULL, 2, 3);
--#
-- source: t/trigger_before_not_null.test:33
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
--#
-- source: t/trigger_before_not_null.test:34
REPLACE INTO t1(b, c) VALUES (200, 300);
--#
-- source: t/trigger_before_not_null.test:35
REPLACE INTO t1(a) VALUES (NULL);
--#
-- source: t/trigger_before_not_null.test:45
INSERT INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:46
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:47
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
--#
-- source: t/trigger_before_not_null.test:48
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);
--#
-- source: t/trigger_before_not_null.test:58
REPLACE INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:59
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
--#
-- source: t/trigger_before_not_null.test:60
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
--#
-- source: t/trigger_before_not_null.test:61
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);
--#
-- source: t/trigger_before_not_null.test:72
INSERT INTO t1(a, b, c) SELECT * FROM t2;
--#
-- source: t/trigger_before_not_null.test:73
INSERT INTO t1(b, c) SELECT b, c FROM t2;
--#
-- source: t/trigger_before_not_null.test:74
INSERT INTO t1(a) SELECT a FROM t2;
--#
-- source: t/trigger_before_not_null.test:85
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
--#
-- source: t/trigger_before_not_null.test:86
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
--#
-- source: t/trigger_before_not_null.test:87
REPLACE INTO t1(a) SELECT a FROM t2;
--#
-- source: t/trigger_before_not_null.test:103
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET NEW.a = NULL;
--#
-- source: t/trigger_before_not_null.test:107
INSERT INTO t2 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:112
INSERT INTO t1 VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:114
INSERT INTO t1(a, b, c) VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:116
INSERT INTO t1(b, c) VALUES (2, 3);
--#
-- source: t/trigger_before_not_null.test:128
REPLACE INTO t1 VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:130
REPLACE INTO t1(a, b, c) VALUES (1, 2, 3);
--#
-- source: t/trigger_before_not_null.test:132
REPLACE INTO t1(b, c) VALUES (2, 3);
--#
-- source: t/trigger_before_not_null.test:134
REPLACE INTO t1(a) VALUES (1);
--#
-- source: t/trigger_before_not_null.test:144
INSERT INTO t1 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:146
INSERT INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:150
INSERT INTO t1(a) VALUES (1), (10), (100);
--#
-- source: t/trigger_before_not_null.test:160
REPLACE INTO t1 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:162
REPLACE INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--#
-- source: t/trigger_before_not_null.test:166
REPLACE INTO t1(a) VALUES (1), (10), (100);
--#
-- source: t/trigger_before_not_null.test:213
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW SET NEW.a = 999;
--#
-- source: t/trigger_before_not_null.test:218
UPDATE t1 SET a = NULL WHERE a = 1;
--#
-- source: t/trigger_before_not_null.test:219
UPDATE t1 SET a = NULL, c = NULL WHERE a = 100;
--#
-- source: t/trigger_before_not_null.test:232
INSERT INTO t3 VALUES (10, -10);
--#
-- source: t/trigger_before_not_null.test:234
UPDATE t1, t3 SET t1.a = NULL, t3.a = -20 WHERE t1.a = t3.a AND t3.a = 10;
--#
-- source: t/trigger_before_not_null.test:243
DROP TRIGGER t1_bu;
--#
-- source: t/trigger_before_not_null.test:247
CREATE TABLE t3(a INT NOT NULL, b INT);
--#
-- source: t/trigger_before_not_null.test:248
CREATE TRIGGER t3_bu BEFORE UPDATE ON t3 FOR EACH ROW SET NEW.a = 999;
--#
-- source: t/trigger_before_not_null.test:252
UPDATE t1, t3 SET t1.a = -20, t3.a = NULL WHERE t1.a = t3.a AND t3.a = 10;
--#
-- source: t/trigger_before_not_null.test:257
DROP TRIGGER t3_bu;
--#
-- source: t/trigger_before_not_null.test:263
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW SET NEW.a = NULL;
--#
-- source: t/trigger_before_not_null.test:270
UPDATE t1 SET a = 99 WHERE a = 1;
--#
-- source: t/trigger_before_not_null.test:272
UPDATE t1 SET a = 99, b = 99 WHERE a = 1;
--#
-- source: t/trigger_before_not_null.test:284
UPDATE t1, t3 SET t1.a = 99, t3.a = -10 WHERE t1.a = t3.a AND t3.a = 10;
--#
-- source: t/trigger_before_not_null.test:306
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.b = NEW.a;
  SET NEW.a = 1;
END|
delimiter ;|

INSERT INTO t2 VALUES (1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);

--echo
--echo 
INSERT INTO t1 VALUES (NULL, 2, 3);
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
INSERT INTO t1(b, c) VALUES (200, 300);
INSERT INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (NULL, 2, 3);
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
REPLACE INTO t1(b, c) VALUES (200, 300);
REPLACE INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 SELECT * FROM t2;
INSERT INTO t1(a, b, c) SELECT * FROM t2;
INSERT INTO t1(b, c) SELECT b, c FROM t2;
INSERT INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 SELECT * FROM t2;
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
REPLACE INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/trigger_before_not_null.test:401
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = 99;
  SET NEW.b = NEW.a;
END|
delimiter ;|

--echo
--echo 
INSERT INTO t1 VALUES (NULL, 2, 3);
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
INSERT INTO t1(b, c) VALUES (200, 300);
INSERT INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (NULL, 2, 3);
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
REPLACE INTO t1(b, c) VALUES (200, 300);
REPLACE INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (-1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 SELECT * FROM t2;
INSERT INTO t1(a, b, c) SELECT * FROM t2;
INSERT INTO t1(b, c) SELECT b, c FROM t2;
INSERT INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 SELECT * FROM t2;
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
REPLACE INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;
DELETE FROM t2;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 

delimiter;
--#
-- source: t/trigger_before_not_null.test:497
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = NULL;
  SET NEW.b = NEW.a;
  SET NEW.a = 99;
END|

CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET NEW.a = NULL;
  SET NEW.b = NEW.a;
  SET NEW.a = 199;
END|
delimiter ;|

--echo
--echo 
INSERT INTO t1 VALUES (1, 2, 3);
INSERT INTO t1 VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);
--sorted_result
SELECT * FROM t1;

--echo
--echo 
UPDATE t1 SET b = 999 WHERE c = 300;
--sorted_result
SELECT * FROM t1;

--echo
DROP TRIGGER t1_bi;
DROP TRIGGER t1_bu;
DELETE FROM t1;

--echo
--echo 
--echo 
--echo 
--echo 

ALTER TABLE t1 ADD COLUMN a_new_is_null BOOLEAN DEFAULT NULL;

delimiter;
--#
-- source: t/trigger_before_not_null.test:539
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.a_new_is_null = NEW.a IS NULL;
  SET NEW.a = 99;
END|
delimiter ;|

INSERT INTO t2 VALUES (1, 2, 3), (NULL, 20, 30), (NULL, 200, 300);

--echo
--echo 
INSERT INTO t1 VALUES (NULL, 2, 3, NULL);
INSERT INTO t1(a, b, c) VALUES (NULL, 20, 30);
INSERT INTO t1(b, c) VALUES (200, 300);
INSERT INTO t1(a) VALUES (NULL);

--echo
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES (NULL, 2, 3, NULL);
REPLACE INTO t1(a, b, c) VALUES (NULL, 20, 30);
REPLACE INTO t1(b, c) VALUES (200, 300);
REPLACE INTO t1(a) VALUES (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 VALUES
  (-1, 2, 3, NULL), (NULL, 20, 30, NULL), (NULL, 200, 300, NULL);
INSERT INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
INSERT INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
INSERT INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 VALUES
  (-1, 2, 3, NULL), (NULL, 20, 30, NULL), (NULL, 200, 300, NULL);
REPLACE INTO t1(a, b, c) VALUES (-2, 2, 3), (NULL, 20, 30), (NULL, 200, 300);
REPLACE INTO t1(b, c) VALUES (2, 3), (20, 30), (200, 300);
REPLACE INTO t1(a) VALUES (-3), (NULL), (NULL);

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
INSERT INTO t1 SELECT t2.*, NULL FROM t2;
INSERT INTO t1(a, b, c) SELECT * FROM t2;
INSERT INTO t1(b, c) SELECT b, c FROM t2;
INSERT INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

--echo
--echo 
REPLACE INTO t1 SELECT t2.*, NULL FROM t2;
REPLACE INTO t1(a, b, c) SELECT * FROM t2;
REPLACE INTO t1(b, c) SELECT b, c FROM t2;
REPLACE INTO t1(a) SELECT a FROM t2;

--echo
--sorted_result
SELECT * FROM t1;
--echo
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo 
--echo 

ALTER TABLE t1 ADD COLUMN a_old_is_null BOOLEAN DEFAULT NULL;
ALTER TABLE t1 ADD COLUMN b_new_is_null BOOLEAN DEFAULT NULL;
ALTER TABLE t1 ADD COLUMN b_old_is_null BOOLEAN DEFAULT NULL;

delimiter;
--#
-- source: t/trigger_before_not_null.test:639
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
BEGIN
  SET NEW.a_new_is_null = NEW.a IS NULL;
  SET NEW.a_old_is_null = OLD.a IS NULL;

  SET NEW.b_new_is_null = NEW.b IS NULL;
  SET NEW.b_old_is_null = OLD.b IS NULL;

  SET NEW.a = 99;
END|
delimiter ;|

INSERT INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);

--echo
--echo 
UPDATE t1 SET a = NULL WHERE a = 1;
UPDATE t1 SET a = NULL, c = NULL WHERE a = 10;
UPDATE t1 SET b = NULL WHERE a = 100;

--echo
SELECT * FROM t1;
--echo

DELETE FROM t1;
INSERT INTO t1(a, b, c) VALUES (1, 2, 3), (10, 20, 30), (100, 200, 300);

--echo
--echo 
CREATE TABLE t3(a INT, b INT);
INSERT INTO t3 VALUES (10, -10);

UPDATE t1, t3 SET t1.a = NULL, t3.a = -20 WHERE t1.a = t3.a AND t3.a = 10;

--echo
--sorted_result
SELECT * FROM t1;
--echo
SELECT * FROM t3;
--echo

DROP TABLE t3;

DROP TRIGGER t1_bu;

DROP TABLE t1;
DROP TABLE t2;

--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT, b INT NOT NULL);

--echo
--echo 
--echo

CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  SET NEW.b = NULL;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a) VALUES (1);

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a) VALUES (1);

--echo
SELECT * FROM t1;
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo

delimiter;
--#
-- source: t/trigger_before_not_null.test:720
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  SET NEW.b = NEW.a;
  IF NEW.b IS NULL THEN
    SET NEW.b = 1;
  END IF;
END|
delimiter ;|

--echo
INSERT INTO t1(a) VALUES (NULL);

--echo
REPLACE INTO t1(a) VALUES (NULL);

--echo
SELECT * FROM t1;
DELETE FROM t1;

DROP TRIGGER t1_bi;

--echo
--echo 
--echo
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
delimiter;
--#
-- source: t/trigger_before_not_null.test:746
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  IF (MOD(NEW.a, 2) = 0) THEN
    SET NEW.b = NEW.a - 1;
  END IF;
END|
delimiter ;|

--echo
INSERT INTO t1(a) VALUES (1), (2), (3), (4), (5), (6);

--echo
REPLACE INTO t1(a) VALUES (1), (2), (3), (4), (5), (6);

--echo
--sorted_result
SELECT * FROM t1;

DROP TABLE t1;
SET sql_mode = default;
--echo
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT NOT NULL);

CREATE TABLE t2(a INT);
INSERT INTO t2 VALUES (NULL);

CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
  SET NEW.a = 1;

--echo
INSERT INTO t1 SELECT * FROM t2;
REPLACE INTO t1 SELECT * FROM t2;

--echo
SELECT * FROM t1;
--echo

DROP TRIGGER t1_bi;
DROP TABLE t1,t2;

CREATE TABLE t1(a INT NOT NULL);
INSERT INTO t1 VALUES (1);

CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  SET NEW.a = 2;

CREATE TABLE t2(a INT);
INSERT INTO t2 VALUES (NULL);

--echo
UPDATE t1, t2 SET t1.a = t2.a;

--echo
SELECT * FROM t1;
--echo

DROP TRIGGER t1_bu;
DROP TABLE t1,t2;

--echo
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT NOT NULL, b VARCHAR(10) NOT NULL);

delimiter;
--#
-- source: t/trigger_before_not_null.test:818
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW
BEGIN
  IF NEW.b IS NULL THEN
    SET NEW.b = '123';
  END IF;
END |
delimiter ;|

LOAD DATA INFILE '../../std_data/wl6030.dat' INTO TABLE t1 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

SELECT * FROM t1;
DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo
--echo 
--echo 
--echo 
--echo


CREATE TABLE t1(a INT, b INT NOT NULL);
CREATE VIEW v1 AS SELECT * FROM t1;


CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT NOT NULL);
CREATE VIEW v2 AS SELECT * FROM t2;


CREATE TABLE t1_data(a INT, b INT);
INSERT INTO t1_data VALUES
  (11, 12),
  (NULL, 22),
  (31, NULL),
  (NULL, NULL);


CREATE TABLE t2_data(a INT, b INT, c INT, d INT);
INSERT INTO t2_data VALUES
  (11, 12, 13, 14),
  (NULL, 22, 23, 24),
  (31, NULL, 33, 34),
  (41, 42, NULL, 44),
  (51, 52, 53, NULL),
  (NULL, NULL, NULL, NULL);


SET @sql_mode_saved = @@sql_mode;

--echo
--echo 
--echo 
--echo 
--echo

SET sql_mode = '';

--echo
--echo 
--echo 
--echo 

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;


--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 
--echo 

--echo
INSERT INTO t1(a) VALUES (1);
INSERT INTO t1(a) VALUES (2), (3), (4);
INSERT INTO v1(a) VALUES (5);
INSERT INTO v1(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t1;
DELETE FROM t1;

--echo
REPLACE INTO t1(a) VALUES (1);
REPLACE INTO t1(a) VALUES (2), (3), (4);
REPLACE INTO v1(a) VALUES (5);
REPLACE INTO v1(a) VALUES (6), (7), (8);

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
INSERT INTO t2(a) VALUES (1);
INSERT INTO t2(a) VALUES (2), (3), (4);
INSERT INTO v2(a) VALUES (5);
INSERT INTO v2(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2(a) VALUES (1);
REPLACE INTO t2(a) VALUES (2), (3), (4);
REPLACE INTO v2(a) VALUES (5);
REPLACE INTO v2(a) VALUES (6), (7), (8);

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 

--echo
--echo 
--echo 

--echo
INSERT INTO t1 SELECT * FROM t1_data;
INSERT INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
REPLACE INTO t1 SELECT * FROM t1_data;
REPLACE INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
--echo 
--echo 

--echo
INSERT INTO t2 SELECT * FROM t2_data;
INSERT INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2 SELECT * FROM t2_data;
REPLACE INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 

--echo
INSERT INTO t1(a, b) SELECT * FROM t1_data;
INSERT INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
--sorted_result
REPLACE INTO t1(a, b) SELECT * FROM t1_data;
REPLACE INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
INSERT INTO t2(a, b, c, d) SELECT * FROM t2_data;
INSERT INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2(a, b, c, d) SELECT * FROM t2_data;
REPLACE INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 

--echo
INSERT INTO t1(a) SELECT a FROM t1_data;
INSERT INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
REPLACE INTO t1(a) SELECT a FROM t1_data;
REPLACE INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--sorted_result
SELECT * FROM t1;
DELETE FROM t1;

--echo
INSERT INTO t2(a) SELECT a FROM t2_data;
INSERT INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
REPLACE INTO t2(a) SELECT a FROM t2_data;
REPLACE INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--sorted_result
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 

--echo
LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE t2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
DELETE FROM t2;

LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE v2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 
--echo

SET sql_mode = 'traditional';

--echo
--echo 
--echo 
--echo 

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1 VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO v1 VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2 VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2 VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO v1(a, b) VALUES (1, NULL);
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a, b) VALUES (1, NULL);

--echo
SELECT * FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
INSERT INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2(a, b, c, d) VALUES (1, 2, NULL, 4);
--error ER_BAD_NULL_ERROR
REPLACE INTO v2(a, b, c, d) VALUES (1, 2, NULL, 4);

--echo
SELECT * FROM t2;

--echo
--echo 

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t1(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t1(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v1(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v1(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t1(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t1(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v1(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v1(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t2(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t2(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v2(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v2(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t2;
DELETE FROM t2;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t2(a) VALUES (1);
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t2(a) VALUES (2), (3), (4);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v2(a) VALUES (5);
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v2(a) VALUES (6), (7), (8);

--echo
SELECT * FROM t2;
DELETE FROM t2;


DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t1_data;
DROP TABLE t2_data;
DROP VIEW v1;
DROP VIEW v2;


CREATE TABLE t1(a INT, b INT NOT NULL) ;
CREATE VIEW v1 AS SELECT * FROM t1;


CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT NOT NULL) ;
CREATE VIEW v2 AS SELECT * FROM t2;


CREATE TABLE t1_data(a INT, b INT) ;
INSERT INTO t1_data VALUES
  (11, 12),
  (NULL, 22),
  (31, NULL),
  (NULL, NULL);


CREATE TABLE t2_data(a INT, b INT, c INT, d INT) ;
INSERT INTO t2_data VALUES
  (11, 12, 13, 14),
  (NULL, 22, 23, 24),
  (31, NULL, 33, 34),
  (41, 42, NULL, 44),
  (51, 52, 53, NULL),
  (NULL, NULL, NULL, NULL);

--echo
--echo 

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t1(a) SELECT a FROM t1_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t1(a) SELECT a FROM t1_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v1(a) SELECT a * 100 FROM t1_data;

--echo
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
INSERT INTO t2(a) SELECT a FROM t2_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
INSERT INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--error ER_NO_DEFAULT_FOR_FIELD
REPLACE INTO t2(a) SELECT a FROM t2_data;
--error ER_NO_DEFAULT_FOR_VIEW_FIELD
REPLACE INTO v2(a) SELECT a * 100 FROM t2_data;

--echo
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--echo 
--echo 

--error ER_WARN_NULL_TO_NOTNULL
LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE t2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
DELETE FROM t2;

--error ER_WARN_NULL_TO_NOTNULL
LOAD DATA INFILE '../../std_data/wl6030_2.dat' INTO TABLE v2 FIELDS
TERMINATED BY ',' ENCLOSED BY '"';

--echo
--sorted_result
SELECT * FROM t2;

--echo
SET sql_mode = @sql_mode_saved;

--echo
--sorted_result
SELECT * FROM t2;

--echo
SET sql_mode = @sql_mode_saved;

--echo
--echo 
--echo 
--echo 



--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1 SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1 SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v1 SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--echo 
--error ER_BAD_NULL_ERROR
INSERT INTO t2 SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 
--error ER_BAD_NULL_ERROR
REPLACE INTO t2 SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--echo 

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t1(a, b) SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t1(a, b) SELECT * FROM t1_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;

--echo
--echo 
--echo 
SELECT * FROM t1;
DELETE FROM t1;

--echo
--error ER_BAD_NULL_ERROR
INSERT INTO t2(a, b, c, d) SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
INSERT INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

--echo
--error ER_BAD_NULL_ERROR
REPLACE INTO t2(a, b, c, d) SELECT * FROM t2_data;
--error ER_BAD_NULL_ERROR
REPLACE INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;

--echo
--echo 
--echo 
SELECT * FROM t2;
DELETE FROM t2;

DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t1_data;
DROP TABLE t2_data;
DROP VIEW v1;
DROP VIEW v2;

--echo
--echo 
--echo 
--echo 
--echo

--echo "Test UPDATE SET inside trigger body"
CREATE TABLE t1(a1 INT NOT NULL);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
FOR EACH ROW
UPDATE t1 SET a1 = 1 WHERE a1 IS NULL;

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t1 VALUES (NULL);

DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo "Test for recursive trigger"
CREATE TABLE t1(a1 INT NOT NULL);
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
FOR EACH ROW
UPDATE t1 SET a1 = 1;

--error ER_CANT_UPDATE_USED_TABLE_IN_SF_OR_TRG
INSERT INTO t1 VALUES (NULL);

DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo "Test for IFNULL inside trigger body"
CREATE TABLE t1(a1 INT NOT NULL, a2 INT);
INSERT INTO t1 VALUES (1, 2);
delimiter;
--#
-- source: t/trigger_before_not_null.test:1579
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
FOR EACH ROW
BEGIN
  SET NEW.a1 = IFNULL(NEW.a1, 10);
  SET NEW.a2 = IFNULL(NEW.a2, 20);
END;
|
delimiter ;|
INSERT INTO t1 VALUES (NULL, 1);

SELECT * FROM t1;

DROP TRIGGER t1_bi;
DROP TABLE t1;

--echo "Test for COALESCE Inside trigger body"
CREATE TABLE t1(a1 INT NOT NULL, a2 INT);
INSERT INTO t1 VALUES (1, 1);
DELIMITER;
--#
-- source: t/trigger_before_not_null_myisam.test:6
SET sql_mode = 'traditional';
--#
-- source: t/trigger_before_not_null_myisam.test:19
CREATE TABLE t1(a INT, b INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:23
CREATE TABLE t2(a INT, b INT NOT NULL, c INT NOT NULL, d INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:27
CREATE TABLE t1_data(a INT, b INT) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:28
INSERT INTO t1_data VALUES
  (11, 12),
  (NULL, 22),
  (31, NULL),
  (NULL, NULL);
--#
-- source: t/trigger_before_not_null_myisam.test:35
CREATE TABLE t2_data(a INT, b INT, c INT, d INT) ENGINE=MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:36
INSERT INTO t2_data VALUES
  (11, 12, 13, 14),
  (NULL, 22, 23, 24),
  (31, NULL, 33, 34),
  (41, 42, NULL, 44),
  (51, 52, 53, NULL),
  (NULL, NULL, NULL, NULL);
--#
-- source: t/trigger_before_not_null_myisam.test:46
INSERT INTO t1 SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:48
INSERT INTO v1 SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:59
REPLACE INTO t1 SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:61
REPLACE INTO v1 SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:73
INSERT INTO t2 SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:75
INSERT INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:87
REPLACE INTO t2 SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:89
REPLACE INTO v2 SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:103
INSERT INTO t1(a, b) SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:105
INSERT INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:116
REPLACE INTO t1(a, b) SELECT * FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:118
REPLACE INTO v1(a, b) SELECT a * 10, b * 10 FROM t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:129
INSERT INTO t2(a, b, c, d) SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:131
INSERT INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:142
REPLACE INTO t2(a, b, c, d) SELECT * FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:144
REPLACE INTO v2(a, b, c, d) SELECT a * 10, b * 10, c * 10, d * 10 FROM t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:156
DROP TABLE t1_data;
--#
-- source: t/trigger_before_not_null_myisam.test:157
DROP TABLE t2_data;
--#
-- source: t/trigger_before_not_null_myisam.test:162
CREATE TABLE t1(a1 INT NOT NULL, a2 INT) ENGINE = INNODB;
--#
-- source: t/trigger_before_not_null_myisam.test:163
CREATE TABLE t2(a1 INT NOT NULL, a2 INT) ENGINE = MyISAM;
--#
-- source: t/trigger_before_not_null_myisam.test:164
INSERT INTO t1 VALUES (1, NULL),(2, 2);
--#
-- source: t/trigger_before_not_null_myisam.test:165
INSERT INTO t2 VALUES (1, NULL),(2876543, 2098);
--#
-- source: t/trigger_before_not_null_myisam.test:167
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1
FOR EACH ROW
SET NEW.a1 = 10;
--#
-- source: t/trigger_before_not_null_myisam.test:171
CREATE TRIGGER t2_bu BEFORE UPDATE ON t2
FOR EACH ROW
SET NEW.a1 = 20;
--#
-- source: t/trigger_before_not_null_myisam.test:175
UPDATE t1, t2 SET t1.a1 = NULL , t2.a1 = NULL;
--#
-- source: t/trigger_before_not_null_myisam.test:180
DROP TRIGGER t2_bu;
--#
-- source: t/trigger_before_not_null_myisam.test:187
INSERT INTO t2 VALUES (1, NULL),(2876543, 20111098);
--#
-- source: t/trigger_before_not_null_myisam.test:189
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1
FOR EACH ROW
SET NEW.a1 = NULL;
--#
-- source: t/trigger_before_not_null_myisam.test:193
UPDATE t1, t2 SET t1.a1 = 1 , t2.a1 = 2;
--#
-- source: t/trigger_debug.test:5
CREATE TABLE th1(a TEXT,FULLTEXT INDEX(a)) ENGINE=MyISAM;
--#
-- source: t/trigger_debug.test:6
CREATE TABLE th2(a TEXT,FULLTEXT INDEX(a)) ENGINE=MyISAM;
--#
-- source: t/trigger_debug.test:8
CREATE TRIGGER trg_bi BEFORE INSERT ON th1
FOR EACH ROW
BEGIN
  INSERT IGNORE INTO th2 SELECT 1 FROM th1
  WHERE MATCH(a) AGAINST ( 'test'   IN BOOLEAN MODE);
END $
DELIMITER ;$
SET @@debug='+d,simulate_bug18831513';
--error 1064
INSERT INTO th1 VALUES(1);
SET @@debug='-d,simulate_bug18831513';
INSERT INTO th1 VALUES(1);
DROP TRIGGER trg_bi;
DROP TABLE th1;
DROP TABLE th2;


--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT);
LOCK TABLES t1 WRITE;
SET @@debug= "+d,create_trigger_fail";
--error ER_LOCK_DEADLOCK
CREATE TRIGGER trig1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN END;
INSERT INTO t1 VALUES(0);

SET @@debug= "-d,create_trigger_fail";
UNLOCK TABLES;
DROP TABLE t1;
--#
-- source: t/trigger_mdl.test:17
CREATE TRIGGER trigger_1 BEFORE INSERT ON t1 FOR EACH ROW BEGIN END;
--#
-- source: t/trigger_mdl.test:19
SET DEBUG_SYNC='trigger_ddl_stmt_before_write_to_binlog SIGNAL drop_trigger_ready_to_write_to_binlog WAIT_FOR second_create_trigger_end';
--#
-- source: t/trigger_mdl.test:25
SET DEBUG_SYNC='now WAIT_FOR drop_trigger_ready_to_write_to_binlog';
--#
-- source: t/trigger_mdl.test:32
CREATE TRIGGER trigger_1 BEFORE INSERT ON t2 FOR EACH ROW BEGIN END;
--#
-- source: t/trigger_mdl.test:33
SET DEBUG_SYNC='now SIGNAL second_create_trigger_end';
--#
-- source: t/trigger_mdl.test:63
SET DEBUG_SYNC='create_trigger_has_acquired_mdl SIGNAL trigger_creation_cont WAIT_FOR second_create_trigger_wait_on_lock';
--#
-- source: t/trigger_mdl.test:70
SET DEBUG_SYNC='now WAIT_FOR trigger_creation_cont';
--#
-- source: t/trigger_mdl.test:82
SET DEBUG_SYNC='now SIGNAL second_create_trigger_wait_on_lock';
--#
-- source: t/trigger_mdl.test:113
SET DEBUG_SYNC='drop_trigger_has_acquired_mdl SIGNAL drop_trigger_took_mdl WAIT_FOR drop_trigger_cont';
--#
-- source: t/trigger_mdl.test:119
SET DEBUG_SYNC='now WAIT_FOR drop_trigger_took_mdl';
--#
-- source: t/trigger_mdl.test:124
SET DEBUG_SYNC='now SIGNAL drop_trigger_cont';
--#
-- source: t/trigger_mdl.test:155
SHOW CREATE TRIGGER sys.sys_config_insert_set_user;
--#
-- source: t/trigger_mdl.test:175
CREATE TRIGGER cafe BEFORE INSERT ON t1 FOR EACH ROW SET @sum= @sum + NEW.f1;
--#
-- source: t/trigger_mdl.test:176
SET DEBUG_SYNC='after_acquiring_mdl_lock_on_trigger SIGNAL locked WAIT_FOR continue';
--#
-- source: t/trigger_multiple.test:6
SET binlog_format='ROW';
--#
-- source: t/trigger_multiple.test:18
CREATE TABLE t2 (a INT, b INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: t/trigger_multiple.test:20
CREATE TRIGGER tr1_bi BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a);
--#
-- source: t/trigger_multiple.test:21
CREATE TRIGGER tr2_bi BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a + 100);
--#
-- source: t/trigger_multiple.test:25
SELECT * FROM t2 ORDER BY b;
--#
-- source: t/trigger_multiple.test:42
CREATE TRIGGER tr1_bi AFTER INSERT ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a);
--#
-- source: t/trigger_multiple.test:43
CREATE TRIGGER tr2_bi AFTER INSERT ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a + 100);
--#
-- source: t/trigger_multiple.test:65
CREATE TRIGGER tr1_bu BEFORE UPDATE ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a);
--#
-- source: t/trigger_multiple.test:66
CREATE TRIGGER tr2_bu BEFORE UPDATE ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a + 300);
--#
-- source: t/trigger_multiple.test:72
UPDATE t1 SET a = 5;
--#
-- source: t/trigger_multiple.test:87
SET TIMESTAMP=UNIX_TIMESTAMP('2013-01-31 09:00:00');
--#
-- source: t/trigger_multiple.test:88
CREATE TRIGGER tr1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a:=1;
--#
-- source: t/trigger_multiple.test:89
SET TIMESTAMP=UNIX_TIMESTAMP('2013-01-31 09:00:01');
--#
-- source: t/trigger_multiple.test:90
CREATE TRIGGER tr2_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a:=2;
--#
-- source: t/trigger_multiple.test:92
SELECT trigger_name, created, action_order FROM information_schema.triggers
  WHERE trigger_schema='test'
  ORDER BY trigger_name, action_order;
--#
-- source: t/trigger_multiple.test:112
SELECT * FROM INFORMATION_SCHEMA.TRIGGERS
  WHERE trigger_schema='test'
  ORDER BY trigger_name, action_order;
--#
-- source: t/trigger_multiple.test:117
SHOW CREATE TRIGGER tr1_bi;
--#
-- source: t/trigger_multiple.test:130
SELECT trigger_name, action_order FROM information_schema.triggers
  WHERE trigger_schema='test'
  ORDER BY trigger_name, action_order;
--#
-- source: t/trigger_multiple.test:134
DROP TRIGGER tr1_bi;
--#
-- source: t/trigger_multiple.test:136
CREATE TRIGGER tr1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a:=2;
--#
-- source: t/trigger_multiple.test:208
CREATE TRIGGER tr1_bi BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a + 100);
--#
-- source: t/trigger_multiple.test:209
CREATE TRIGGER tr3_bi BEFORE INSERT ON t1 FOR EACH ROW INSERT INTO t2 (a) VALUES (NEW.a + 300);
--#
-- source: t/trigger_multiple.test:210
CREATE TRIGGER tr2_bi BEFORE INSERT ON t1 FOR EACH ROW FOLLOWS tr1_bi INSERT INTO t2 (a) VALUES (NEW.a + 200);
--#
-- source: t/trigger_multiple.test:232
CREATE TRIGGER tr2_bi BEFORE INSERT ON t1 FOR EACH ROW PRECEDES tr3_bi INSERT INTO t2 (a) VALUES (NEW.a + 200);
--#
-- source: t/trigger_multiple.test:253
CREATE TRIGGER tr0_bi BEFORE INSERT ON t1 FOR EACH ROW PRECEDES tr1_bi INSERT INTO t2 (a) VALUES (NEW.a);
--#
-- source: t/trigger_multiple.test:274
CREATE TRIGGER tr3_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a:=3;
--#
-- source: t/trigger_multiple.test:277
CREATE TRIGGER tr2_bi BEFORE INSERT ON t1 FOR EACH ROW FOLLOWS tr0_bi SET @a:=2;
--#
-- source: t/trigger_multiple.test:297
CREATE TRIGGER tr2_bi BEFORE INSERT ON t1 FOR EACH ROW PRECEDES tr0_bi SET @a:=2;
--#
-- source: t/trigger_multiple.test:315
CREATE TRIGGER tr1_bu BEFORE UPDATE ON t1 FOR EACH ROW SET @a:=3;
--#
-- source: t/trigger_multiple.test:318
SELECT trigger_name, action_order FROM information_schema.triggers WHERE trigger_schema='test';
--#
-- source: t/trigger_multiple.test:320
CREATE TRIGGER tr3_bi BEFORE INSERT ON t1 FOR EACH ROW FOLLOWS tr2_bi SET @a:=3;
--#
-- source: t/trigger_multiple.test:321
CREATE TRIGGER tr2_bu BEFORE UPDATE ON t1 FOR EACH ROW FOLLOWS tr1_bu SET @a:=3;
--#
-- source: t/trigger_multiple.test:340
CREATE TRIGGER tr2_bu BEFORE UPDATE ON t1 FOR EACH ROW FOLLOWS tr1_bi SET @a:=3;
--#
-- source: t/trigger_multiple.test:343
CREATE TRIGGER tr2_au AFTER UPDATE ON t1 FOR EACH ROW FOLLOWS tr1_bi SET @a:=3;
--#
-- source: t/trigger_multiple.test:346
CREATE TRIGGER tr1_au AFTER UPDATE ON t1 FOR EACH ROW FOLLOWS tr1_bu SET @a:=3;
--#
-- source: t/trigger_multiple.test:349
CREATE TRIGGER tr1_ai AFTER INSERT ON t1 FOR EACH ROW FOLLOWS tr1_bi SET @a:=3;
--#
-- source: t/trigger_multiple.test:387
CREATE TRIGGER tr0_bi BEFORE INSERT ON t1 FOR EACH ROW PRECEDES tr1_bi SET @a:=0;
--#
-- source: t/trigger_multiple.test:388
CREATE TRIGGER tr1_1_bi BEFORE INSERT ON t1 FOR EACH ROW FOLLOWS tr1_bi SET @a:=0;
--#
-- source: t/trigger_myisam.test:6
create table t1 (i int, at int, k int, key(k)) engine=myisam;
--#
-- source: t/trigger_myisam.test:8
insert into t1 values (1, 1, 1);
--#
-- source: t/trigger_myisam.test:12
create trigger ai after insert on t1 for each row set @a:= new.at;
--#
-- source: t/trigger_myisam.test:13
create trigger au after update on t1 for each row set @a:= new.at;
--#
-- source: t/trigger_myisam.test:14
create trigger ad after delete on t1 for each row set @a:= old.at;
--#
-- source: t/trigger_myisam.test:15
alter table t1 drop column at;
--#
-- source: t/trigger_myisam.test:23
insert into t1 values (2, 1);
--#
-- source: t/trigger_myisam.test:26
update t1 set k = 2 where i = 2;
--#
-- source: t/trigger_myisam.test:29
delete from t1 where i = 2;
--#
-- source: t/trigger_myisam.test:36
insert into t1 select 3, 3;
--#
-- source: t/trigger_myisam.test:41
update   t1, t2 set k = k + 10 where t1.i = t2.i;
--#
-- source: t/trigger_myisam.test:45
update t1, t2 set k = k + 10 where t1.i = t2.i and k < 3;
--#
-- source: t/trigger_myisam.test:49
delete t1, t2 from t1 straight_join t2 where t1.i = t2.i;
--#
-- source: t/trigger_myisam.test:53
delete t2, t1 from t2 straight_join t1 where t1.i = t2.i;
--#
-- source: t/trigger_myisam.test:56
alter table t1 add primary key (i);
--#
-- source: t/trigger_myisam.test:58
insert into t1 values (3, 4) on duplicate key update k= k + 10;
--#
-- source: t/trigger_myisam.test:63
replace into t1 values (3, 3);
--#
-- source: t/trigger_myisam.test:73
CREATE TABLE t1 (id INTEGER) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:74
CREATE TABLE t2 (id INTEGER) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:80
CREATE TRIGGER t1_test AFTER INSERT ON t1 FOR EACH ROW
  INSERT INTO t2 VALUES (new.id);
--#
-- source: t/trigger_myisam.test:96
SET SESSION LOW_PRIORITY_UPDATES=1;
--#
-- source: t/trigger_myisam.test:107
SELECT 'rl_contender', id FROM t2 WHERE id > 1;
--#
-- source: t/trigger_myisam.test:112
SELECT RELEASE_LOCK('B26162');
--#
-- source: t/trigger_myisam.test:128
DROP TRIGGER t1_test;
--#
-- source: t/trigger_myisam.test:130
SET SESSION LOW_PRIORITY_UPDATES=DEFAULT;
--#
-- source: t/trigger_myisam.test:136
CREATE TABLE t1 (id INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:137
CREATE TABLE t2 (id INT NOT NULL) ENGINE=MyISAM;
--#
-- source: t/trigger_myisam.test:138
INSERT t1 VALUES (1),(2),(3);
--#
-- source: t/trigger_myisam.test:139
UPDATE IGNORE t1 SET id=NULL;
--#
-- source: t/trigger_myisam.test:140
CREATE TRIGGER t1_bu BEFORE UPDATE ON t1 FOR EACH ROW
  INSERT INTO t2 VALUES (3);
--#
-- source: t/trigger_myisam.test:142
UPDATE t1 SET id=NULL;
--#
-- source: t/truncate.test:8
create table t1 (a integer, b integer,c1 CHAR(10));
--#
-- source: t/truncate.test:9
insert into t1 (a) values (1),(2);
--#
-- source: t/truncate.test:12
insert into t1 values(1,2,"test");
--#
-- source: t/truncate.test:20
create temporary table t1 (n int);
--#
-- source: t/truncate.test:26
truncate non_existing_table;
--#
-- source: t/truncate.test:32
create table t1 (a integer auto_increment primary key);
--#
-- source: t/truncate.test:33
insert into t1 (a) values (NULL),(NULL);
--#
-- source: t/truncate.test:44
create temporary table t1 (a integer auto_increment primary key);
--#
-- source: t/truncate.test:63
insert into t1 (s1) values (1), (2), (3), (4), (5);
--#
-- source: t/truncate.test:66
truncate table v1;
--#
-- source: t/truncate.test:94
CREATE VIEW v1 AS SELECT t1.c1 FROM t1,t2 WHERE t1.c1 = t2.c1;
--#
-- source: t/truncate.test:96
INSERT INTO t2 VALUES (1), (3), (4);
--#
-- source: t/truncate.test:99
TRUNCATE v1;
--#
-- source: t/truncate.test:137
CREATE PROCEDURE p1() SET @a = 5;
--#
-- source: t/truncate.test:139
TRUNCATE p1;
--#
-- source: t/truncate.test:173
CREATE VIEW s1.v1 AS SELECT * FROM t1;
--#
-- source: t/truncate.test:178
DROP VIEW s1.v1;
--#
-- source: t/truncate_coverage.test:43
SET DEBUG_SYNC='mdl_upgrade_lock SIGNAL waiting';
--#
-- source: t/truncate_coverage.test:53
SET DEBUG_SYNC='now WAIT_FOR waiting';
--#
-- source: t/truncate_coverage.test:97
SET DEBUG_SYNC='mdl_acquire_lock_wait SIGNAL waiting';
--#
-- source: t/truth_value_transform.test:4
create table t1(id int, a int);
--#
-- source: t/truth_value_transform.test:5
insert into t1 values(1,1),(2,2),(3,null);
--#
-- source: t/truth_value_transform.test:10
explain select id, a=1 is false from t1 ;
--#
-- source: t/truth_value_transform.test:11
select id, a=1 is false from t1 ;
--#
-- source: t/truth_value_transform.test:13
explain select id, not (a=1 is true) from t1 ;
--#
-- source: t/truth_value_transform.test:14
select id, not (a=1 is true) from t1 ;
--#
-- source: t/truth_value_transform.test:16
explain select id, (not a=1) is true from t1 ;
--#
-- source: t/truth_value_transform.test:17
select id, (not a=1) is true from t1 ;
--#
-- source: t/truth_value_transform.test:19
explain select id, not (a=1 is false) from t1 ;
--#
-- source: t/truth_value_transform.test:20
select id, not (a=1 is false) from t1 ;
--#
-- source: t/truth_value_transform.test:22
explain select id, not (a=1 is unknown) from t1 ;
--#
-- source: t/truth_value_transform.test:23
select id, not (a=1 is unknown) from t1 ;
--#
-- source: t/truth_value_transform.test:25
explain select id, ((not a=1) is true) is false from t1 ;
--#
-- source: t/truth_value_transform.test:26
select id, ((not a=1) is true) is false from t1 ;
--#
-- source: t/truth_value_transform.test:29
explain select id, 3 + (not (a=1 is false)) from t1 ;
--#
-- source: t/truth_value_transform.test:30
select id, 3 + (not (a=1 is false)) from t1 ;
--#
-- source: t/type_binary.test:5
create table t1 (s1 binary(3));
--#
-- source: t/type_binary.test:6
insert into t1 values (0x61), (0x6120), (0x612020);
--#
-- source: t/type_binary.test:11
create table t1 (s1 binary(2), s2 varbinary(2));
--#
-- source: t/type_binary.test:12
insert into t1 values (0x4100,0x4100);
--#
-- source: t/type_binary.test:13
select length(concat('*',s1,'*',s2,'*')) from t1;
--#
-- source: t/type_binary.test:15
insert into t1 values (0x4120,0x4120);
--#
-- source: t/type_binary.test:20
create table t1 (s1 varbinary(20), s2 varbinary(20));
--#
-- source: t/type_binary.test:25
insert into t1 values (0x41,0x4100),(0x41,0x4120),(0x4100,0x4120);
--#
-- source: t/type_binary.test:27
select count(*) from t1 where s1 < s2;
--#
-- source: t/type_binary.test:31
create table t1 (s1 varbinary(2), s2 varchar(1));
--#
-- source: t/type_binary.test:32
insert into t1 values (0x41,'a'), (0x4100,'b'), (0x41,'c'), (0x4100,'d');
--#
-- source: t/type_binary.test:33
select hex(s1),s2 from t1 order by s1,s2;
--#
-- source: t/type_binary.test:37
create table t1 (s1 binary(2) primary key);
--#
-- source: t/type_binary.test:38
insert into t1 values (0x01);
--#
-- source: t/type_binary.test:39
insert into t1 values (0x0120);
--#
-- source: t/type_binary.test:41
insert into t1 values (0x0100);
--#
-- source: t/type_binary.test:42
select hex(s1) from t1 order by s1;
--#
-- source: t/type_binary.test:44
select hex(s1) from t1 where s1=0x01;
--#
-- source: t/type_binary.test:45
select hex(s1) from t1 where s1=0x0120;
--#
-- source: t/type_binary.test:46
select hex(s1) from t1 where s1=0x0100;
--#
-- source: t/type_binary.test:47
select count(distinct s1) from t1;
--#
-- source: t/type_binary.test:57
create table t1 (s1 varbinary(2) primary key);
--#
-- source: t/type_binary.test:76
select hex(cast(0x10 as binary(2)));
--#
-- source: t/type_binary.test:81
create table t1 (b binary(2), vb varbinary(2));
--#
-- source: t/type_binary.test:82
insert into t1 values(0x4120, 0x4120);
--#
-- source: t/type_binary.test:83
insert ignore into t1 values(0x412020, 0x412020);
--#
-- source: t/type_binary.test:85
create table t1 (c char(2), vc varchar(2));
--#
-- source: t/type_binary.test:87
insert into t1 values(0x412020, 0x412020);
--#
-- source: t/type_binary.test:90
set @old_sql_mode= @@sql_mode, sql_mode= 'traditional';
--#
-- source: t/type_binary.test:94
insert into t1 values(0x412020, NULL);
--#
-- source: t/type_binary.test:96
insert into t1 values(NULL, 0x412020);
--#
-- source: t/type_binary.test:98
set @@sql_mode= @old_sql_mode;
--#
-- source: t/type_binary.test:103
create table t1(f1 int, f2 binary(2) not null, f3 char(2) not null);
--#
-- source: t/type_binary.test:104
insert ignore into t1 set f1=1;
--#
-- source: t/type_binary.test:105
select hex(f2), hex(f3) from t1;
--#
-- source: t/type_binary.test:115
select convert(9999999999999999999999999999999999999999999,unsigned);
--#
-- source: t/type_binary.test:116
select convert('9999999999999999999999999999999999999999999',unsigned);
--#
-- source: t/type_binary.test:117
select convert(0x9999999999999999999999999999999999999999999,unsigned);
--#
-- source: t/type_binary.test:121
create table t1
select convert(0x9999999999999999999999999999999999999999999,unsigned);
--#
-- source: t/type_binary.test:125
select 9999999999999999999999999999999999999999999 | 0;
--#
-- source: t/type_binary.test:126
select '9999999999999999999999999999999999999999999' | 0;
--#
-- source: t/type_binary.test:127
select 0x9999999999999999999999999999999999999999999 | 0;
--#
-- source: t/type_binary.test:130
select 9999999999999999999999999999999999999999999 + 0;
--#
-- source: t/type_binary.test:132
select '9999999999999999999999999999999999999999999' + 0;
--#
-- source: t/type_binary.test:134
select 0x9999999999999999999999999999999999999999999 + 0;
--#
-- source: t/type_binary.test:137
select 0x9999999999999999999999999999999999999999999888888888888888888888888888888888888888888888888888888888888888888888888877777777777777777777777777777777777777777777777777777777777776666666666666666666666666666666666666666 + 0;
--#
-- source: t/type_binary.test:140
create table t1 select 0x9999 + 0;
--#
-- source: t/type_binary.test:149
SELECT HEX(0xfffffffffffff+1);
--#
-- source: t/type_binary.test:150
SELECT HEX(0xfffffffffffff+2);
--#
-- source: t/type_binary.test:151
SELECT 0x20000000000000+0;
--#
-- source: t/type_binary.test:152
SELECT 0x20000000000000+1;
--#
-- source: t/type_binary.test:153
SELECT 0x20000000000000+2;
--#
-- source: t/type_binary.test:154
SELECT 0x20000000000000+3;
--#
-- source: t/type_binary.test:155
SELECT 0xfffffffffffff+2;
--#
-- source: t/type_binary.test:156
SELECT 0xfffffffffffff+1;
--#
-- source: t/type_binary.test:165
SELECT
x'7f9d04ae61b34468ac798ffcc984ab68'=x'7f9d04ae61b34468ac798ffcc984ab68'
AS a,
x'7f9d04ae61b34468ac798ffcc984ab68'=x'7f9d04ae61b34468ac798ffcc984ab60'
AS b,
x'7f9d04ae61b34468ac798ffcc984ab68'=x'0f9d04ae61b34468ac798ffcc984ab68'
AS c,
b'111111111111111111111111111111111111111111111111111111111111111111'=
b'111111111111111111111111111111111111111111111111111111111111111111'
AS d,
b'111111111111111111111111111111111111111111111111111111111111111111'=
b'111111111111111111111111111111111111111111111111111111111111111110'
AS e,
b'111111111111111111111111111111111111111111111111111111111111111111'=
b'011111111111111111111111111111111111111111111111111111111111111111'
AS f;
--#
-- source: t/type_binary.test:196
CREATE TABLE parents (
  id binary(16) NOT NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/type_binary.test:201
CREATE TABLE foos (
  id bigint NOT NULL AUTO_INCREMENT,
  parent_id varbinary(16) NOT NULL,
  text varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  PRIMARY KEY (id),
  KEY index_foos_on_parent_id (parent_id)
);
--#
-- source: t/type_binary.test:209
CREATE TABLE bars (
  id binary(16) NOT NULL,
  parent_id varbinary(16) NOT NULL,
  PRIMARY KEY (id),
  KEY index_bars_on_parent_id (parent_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
--#
-- source: t/type_binary.test:216
INSERT INTO parents VALUES (X'93222796caba43ca979f5c96eb6898b7');
--#
-- source: t/type_binary.test:217
INSERT INTO foos (parent_id, text) SELECT parents.id, 'correct output' FROM
parents;
--#
-- source: t/type_binary.test:219
INSERT INTO bars (id, parent_id) SELECT X'79cea9ab6fe14a8ebdfed711a7727763',
parents.id FROM parents;
--#
-- source: t/type_binary.test:222
SELECT foos.text
FROM foos
JOIN parents ON parents.id = foos.parent_id
JOIN bars ON bars.parent_id = parents.id
WHERE bars.parent_id = X'93222796caba43ca979f5c96eb6898b7';
--#
-- source: t/type_binary.test:228
DROP TABLE parents, foos, bars;
--#
-- source: t/type_binary.test:234
CREATE TABLE t (x BINARY(0), y BINARY(0));
--#
-- source: t/type_binary.test:235
INSERT INTO t VALUES ('', x);
--#
-- source: t/type_bit_innodb.test:9
select 0 + b'1';
--#
-- source: t/type_bit_innodb.test:10
select 0 + b'0';
--#
-- source: t/type_bit_innodb.test:11
select 0 + b'000001';
--#
-- source: t/type_bit_innodb.test:12
select 0 + b'000011';
--#
-- source: t/type_bit_innodb.test:13
select 0 + b'000101';
--#
-- source: t/type_bit_innodb.test:14
select 0 + b'000000';
--#
-- source: t/type_bit_innodb.test:15
select 0 + b'10000000';
--#
-- source: t/type_bit_innodb.test:16
select 0 + b'11111111';
--#
-- source: t/type_bit_innodb.test:17
select 0 + b'10000001';
--#
-- source: t/type_bit_innodb.test:18
select 0 + b'1000000000000000';
--#
-- source: t/type_bit_innodb.test:19
select 0 + b'1111111111111111';
--#
-- source: t/type_bit_innodb.test:20
select 0 + b'1000000000000001';
--#
-- source: t/type_bit_innodb.test:27
create table t1 (a bit(65)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:30
create table t1 (a bit(0)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:32
create table t1 (a bit(64)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:33
insert into t1 values 
(b'1111111111111111111111111111111111111111111111111111111111111111'),
(b'1000000000000000000000000000000000000000000000000000000000000000'),
(b'0000000000000000000000000000000000000000000000000000000000000001'),
(b'1010101010101010101010101010101010101010101010101010101010101010'),
(b'0101010101010101010101010101010101010101010101010101010101010101');
--#
-- source: t/type_bit_innodb.test:42
create table t1 (a bit) engine=innodb;
--#
-- source: t/type_bit_innodb.test:43
insert ignore into t1 values (b'0'), (b'1'), (b'000'), (b'100'), (b'001');
--#
-- source: t/type_bit_innodb.test:47
alter table t1 add unique (a);
--#
-- source: t/type_bit_innodb.test:50
create table t1 (a bit(2)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:51
insert ignore into t1 values (b'00'), (b'01'), (b'10'), (b'100');
--#
-- source: t/type_bit_innodb.test:53
select a+0 from t1;
--#
-- source: t/type_bit_innodb.test:54
alter table t1 add key (a);
--#
-- source: t/type_bit_innodb.test:58
explain select a+0 from t1;
--#
-- source: t/type_bit_innodb.test:63
create table t1 (a bit(7), b bit(9), key(a, b)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:78
explain select b+0 from t1;
--#
-- source: t/type_bit_innodb.test:80
select b+0 from t1;
--#
-- source: t/type_bit_innodb.test:81
explain select a+0, b+0 from t1;
--#
-- source: t/type_bit_innodb.test:83
select a+0, b+0 from t1;
--#
-- source: t/type_bit_innodb.test:84
explain select a+0, b+0 from t1 where a > 40 and b > 200 order by 1;
--#
-- source: t/type_bit_innodb.test:86
select a+0, b+0 from t1 where a > 40 and b > 200 order by 1;
--#
-- source: t/type_bit_innodb.test:87
explain select a+0, b+0 from t1 where a > 40 and a < 70 order by 2;
--#
-- source: t/type_bit_innodb.test:88
select a+0, b+0 from t1 where a > 40 and a < 70 order by 2;
--#
-- source: t/type_bit_innodb.test:89
select hex(min(a)) from t1;
--#
-- source: t/type_bit_innodb.test:90
select hex(min(b)) from t1;
--#
-- source: t/type_bit_innodb.test:91
select hex(min(a)), hex(max(a)), hex(min(b)), hex(max(b)) from t1;
--#
-- source: t/type_bit_innodb.test:94
create table t1 (a int not null, b bit, c bit(9), key(a, b, c)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:95
insert into t1 values
(4, NULL, 1), (4, 0, 3), (2, 1, 4), (1, 1, 100), (4, 0, 23), (4, 0, 54),
(56, 0, 22), (4, 1, 100), (23, 0, 1), (4, 0, 34);
--#
-- source: t/type_bit_innodb.test:99
select a+0, b+0, c+0 from t1;
--#
-- source: t/type_bit_innodb.test:100
select hex(min(b)) from t1 where a = 4;
--#
-- source: t/type_bit_innodb.test:101
select hex(min(c)) from t1 where a = 4 and b = 0;
--#
-- source: t/type_bit_innodb.test:102
select hex(max(b)) from t1;
--#
-- source: t/type_bit_innodb.test:103
select a+0, b+0, c+0 from t1 where a = 4 and b = 0 limit 2;
--#
-- source: t/type_bit_innodb.test:104
select a+0, b+0, c+0 from t1 where a = 4 and b = 1;
--#
-- source: t/type_bit_innodb.test:105
select a+0, b+0, c+0 from t1 where a = 4 and b = 1 and c=100;
--#
-- source: t/type_bit_innodb.test:107
select b+0, a+0, c+0 from t1 order by b desc;
--#
-- source: t/type_bit_innodb.test:109
select c+0, a+0, b+0 from t1 order by c;
--#
-- source: t/type_bit_innodb.test:112
create table t1(a bit(2), b bit(2)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:113
insert into t1 (a) values (0x01), (0x03), (0x02);
--#
-- source: t/type_bit_innodb.test:114
update t1 set b= concat(a);
--#
-- source: t/type_bit_innodb.test:120
create table t1 (a bit(7), key(a)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:121
insert into t1 values (44), (57);
--#
-- source: t/type_bit_innodb.test:128
create table t1 (a bit(3), b bit(12)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:129
insert into t1 values (7,(1<<12)-2), (0x01,0x01ff);
--#
-- source: t/type_bit_innodb.test:130
select hex(a),hex(b) from t1;
--#
-- source: t/type_bit_innodb.test:131
select hex(concat(a)),hex(concat(b)) from t1;
--#
-- source: t/type_bit_innodb.test:138
create table t1(a int, b bit not null) engine=innodb;
--#
-- source: t/type_bit_innodb.test:146
create table t1 (a bit, b bit(10)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:157
create table t1 (a bit(7)) engine=innodb;
--#
-- source: t/type_bit_innodb.test:158
insert into t1 values (0x60);
--#
-- source: t/type_bit_innodb.test:171
CREATE TABLE t1 (a BIT(64));
--#
-- source: t/type_bit_innodb.test:172
INSERT INTO t1 VALUES
(b'1111111111111111111111111111111111111111111111111111111111111111');
--#
-- source: t/type_bit_innodb.test:175
SELECT HEX(a) FROM t1 WHERE a =
 b'1111111111111111111111111111111111111111111111111111111111111111';
--#
-- source: t/type_bit_innodb.test:185
CREATE TABLE t_double (a double not null);
--#
-- source: t/type_bit_innodb.test:186
INSERT INTO t_double (a) VALUES
(-20000000000000000000000000000.0001), (20000000000000000000000000000.0001);
--#
-- source: t/type_bit_innodb.test:189
CREATE TABLE t_bit (
  b bit(3)
);
--#
-- source: t/type_bit_innodb.test:192
INSERT IGNORE INTO t_bit (b) SELECT a from t_double;
--#
-- source: t/type_bit_innodb.test:193
SELECT HEX(b) FROM t_bit;
--#
-- source: t/type_bit_innodb.test:195
DROP TABLE t_double, t_bit;
--#
-- source: t/type_bit_myisam.test:29
create table t1 (a bit(65));
--#
-- source: t/type_bit_myisam.test:32
create table t1 (a bit(0));
--#
-- source: t/type_bit_myisam.test:34
create table t1 (a bit(64));
--#
-- source: t/type_bit_myisam.test:44
create table t1 (a bit);
--#
-- source: t/type_bit_myisam.test:45
insert into t1 values (b'0'), (b'1'), (b'000'), (b'100'), (b'001');
--#
-- source: t/type_bit_myisam.test:51
create table t1 (a bit(2));
--#
-- source: t/type_bit_myisam.test:52
insert into t1 values (b'00'), (b'01'), (b'10'), (b'100');
--#
-- source: t/type_bit_myisam.test:61
create table t1 (a bit(7), b bit(9), key(a, b));
--#
-- source: t/type_bit_myisam.test:88
create table t1 (a int not null, b bit, c bit(9), key(a, b, c));
--#
-- source: t/type_bit_myisam.test:106
create table t1(a bit(2), b bit(2));
--#
-- source: t/type_bit_myisam.test:115
create table t1 (a bit(7), key(a));
--#
-- source: t/type_bit_myisam.test:123
create table t1 (a bit(3), b bit(12));
--#
-- source: t/type_bit_myisam.test:133
create table t1(a int, b bit not null);
--#
-- source: t/type_bit_myisam.test:141
create table t1 (a bit(19), b bit(5));
--#
-- source: t/type_bit_myisam.test:142
insert into t1 values (1000, 10), (3, 8), (200, 6), (2303, 2), (12345, 4), (1, 0);
--#
-- source: t/type_bit_myisam.test:148
alter table t1 add key(a, b);
--#
-- source: t/type_bit_myisam.test:156
select a+0, b+0 from t2;
--#
-- source: t/type_bit_myisam.test:167
create table t1 (a int, b time, c tinyint, d bool, e char(10), f bit(1),
  g bit(1) NOT NULL default 1, h char(1) default 'a');
--#
-- source: t/type_bit_myisam.test:169
insert into t1 set a=1;
--#
-- source: t/type_bit_myisam.test:170
select hex(g), h from t1;
--#
-- source: t/type_bit_myisam.test:173
create table t1 (a int, b time, c tinyint, d bool, e char(10), f bit(1),
  g bit(1) NOT NULL default 1);
--#
-- source: t/type_bit_myisam.test:176
select hex(g) from t1;
--#
-- source: t/type_bit_myisam.test:179
create table t1 (a int, b time, c tinyint, d bool, e char(10), f bit(1),
  h char(1) default 'a') engine=myisam;
--#
-- source: t/type_bit_myisam.test:182
select h from t1;
--#
-- source: t/type_bit_myisam.test:189
create table t1 (a bit(8)) engine=heap;
--#
-- source: t/type_bit_myisam.test:190
insert ignore into t1 values ('1111100000');
--#
-- source: t/type_bit_myisam.test:198
create table t1 (a bit(7));
--#
-- source: t/type_bit_myisam.test:199
insert into t1 values (120), (0), (111);
--#
-- source: t/type_bit_myisam.test:200
select a+0 from t1 union select a+0 from t1;
--#
-- source: t/type_bit_myisam.test:201
select a+0 from t1 union select NULL;
--#
-- source: t/type_bit_myisam.test:202
select NULL union select a+0 from t1;
--#
-- source: t/type_bit_myisam.test:203
create table t2 select a from t1 union select a from t1;
--#
-- source: t/type_bit_myisam.test:204
select a+0 from t2;
--#
-- source: t/type_bit_myisam.test:212
create table t1 (id1 int(11), b1 bit(1));
--#
-- source: t/type_bit_myisam.test:213
create table t2 (id2 int(11), b2 bit(1));
--#
-- source: t/type_bit_myisam.test:214
insert into t1 values (1, 1), (2, 0), (3, 1);
--#
-- source: t/type_bit_myisam.test:215
insert into t2 values (2, 1), (3, 0), (4, 0);
--#
-- source: t/type_bit_myisam.test:216
create algorithm=undefined view v1 as
  select b1+0, b2+0 from t1, t2 where id1 = id2 and b1 = 0
  union
  select b1+0, b2+0 from t1, t2 where id1 = id2 and b2 = 1;
--#
-- source: t/type_bit_myisam.test:228
create table t1(a bit(4));
--#
-- source: t/type_bit_myisam.test:229
insert into t1(a) values (1), (2), (5), (4), (3);
--#
-- source: t/type_bit_myisam.test:238
create table t1 (a1 int(11), b1 bit(2));
--#
-- source: t/type_bit_myisam.test:239
create table t2 (a2 int(11), b2 bit(2));
--#
-- source: t/type_bit_myisam.test:240
insert into t1 values (1, 1), (2, 0), (3, 1), (4, 2);
--#
-- source: t/type_bit_myisam.test:241
insert into t2 values (2, 1), (3, 0), (4, 1), (5, 2);
--#
-- source: t/type_bit_myisam.test:242
select a1, a2, b1+0, b2+0 from t1 join t2 on a1 = a2;
--#
-- source: t/type_bit_myisam.test:243
select a1, a2, b1+0, b2+0 from t1 join t2 on a1 = a2 order by a1;
--#
-- source: t/type_bit_myisam.test:245
select a1, a2, b1+0, b2+0 from t1 join t2 on b1 = b2;
--#
-- source: t/type_bit_myisam.test:248
select sum(a1), b1+0, b2+0 from t1 join t2 on b1 = b2 group by b1 order by 1;
--#
-- source: t/type_bit_myisam.test:249
select 1 from t1 join t2 on b1 = b2 group by b1 order by 1;
--#
-- source: t/type_bit_myisam.test:250
select b1+0,sum(b1), sum(b2) from t1 join t2 on b1 = b2 group by b1 order by 1;
--#
-- source: t/type_bit_myisam.test:266
create table bug15583(b BIT(8), n INT);
--#
-- source: t/type_bit_myisam.test:267
insert into bug15583 values(128, 128);
--#
-- source: t/type_bit_myisam.test:268
insert into bug15583 values(null, null);
--#
-- source: t/type_bit_myisam.test:269
insert into bug15583 values(0, 0);
--#
-- source: t/type_bit_myisam.test:270
insert into bug15583 values(255, 255);
--#
-- source: t/type_bit_myisam.test:271
select hex(b), bin(b), oct(b), hex(n), bin(n), oct(n) from bug15583;
--#
-- source: t/type_bit_myisam.test:272
select hex(b)=hex(n) as should_be_onetrue, bin(b)=bin(n) as should_be_onetrue, oct(b)=oct(n) as should_be_onetrue from bug15583;
--#
-- source: t/type_bit_myisam.test:273
select hex(b + 0), bin(b + 0), oct(b + 0), hex(n), bin(n), oct(n) from bug15583;
--#
-- source: t/type_bit_myisam.test:274
select conv(b, 10, 2), conv(b + 0, 10, 2) from bug15583;
--#
-- source: t/type_bit_myisam.test:275
drop table bug15583;
--#
-- source: t/type_bit_myisam.test:281
create table t1(a bit(1), b smallint unsigned);
--#
-- source: t/type_bit_myisam.test:282
insert ignore into t1 (b, a) values ('2', '1');
--#
-- source: t/type_bit_myisam.test:283
select hex(a), b from t1;
--#
-- source: t/type_bit_myisam.test:290
create table t1(bit_field bit(8), int_field int, key a(bit_field));
--#
-- source: t/type_bit_myisam.test:291
insert into t1 values (49,2);
--#
-- source: t/type_bit_myisam.test:292
handler t1 open as t1;
--#
-- source: t/type_bit_myisam.test:293
handler t1 read a=(49);
--#
-- source: t/type_bit_myisam.test:301
CREATE TABLE t1 (b BIT(2), a VARCHAR(5));
--#
-- source: t/type_bit_myisam.test:302
INSERT INTO t1 (b, a) VALUES (1, "x"), (3, "zz"), (0, "y"), (3, "z");
--#
-- source: t/type_bit_myisam.test:303
SELECT b+0, COUNT(DISTINCT a) FROM t1 GROUP BY b;
--#
-- source: t/type_bit_myisam.test:306
CREATE TABLE t1 (a CHAR(5), b BIT(2));
--#
-- source: t/type_bit_myisam.test:311
CREATE TABLE t1 (a INT, b BIT(2));
--#
-- source: t/type_bit_myisam.test:312
INSERT INTO t1 (b, a) VALUES (1, 1), (3, 2), (0, 3), (3, 4);
--#
-- source: t/type_bit_myisam.test:319
CREATE TABLE t1 (b BIT);
--#
-- source: t/type_bit_myisam.test:320
INSERT INTO t1 (b) VALUES (1), (0);
--#
-- source: t/type_bit_myisam.test:323
SELECT DISTINCT b FROM t1;
--#
-- source: t/type_bit_myisam.test:325
SELECT b FROM t1 GROUP BY b;
--#
-- source: t/type_bit_myisam.test:332
CREATE TABLE t1 (a int, b bit(2));
--#
-- source: t/type_bit_myisam.test:333
INSERT INTO t1 VALUES (3, 2), (2, 3), (2, 0), (3, 2), (3, 1);
--#
-- source: t/type_bit_myisam.test:334
SELECT COUNT(DISTINCT b) FROM t1 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:337
create table t2 (a int, b bit(2), c char(10));
--#
-- source: t/type_bit_myisam.test:338
INSERT INTO t2 VALUES (3, 2, 'two'), (2, 3, 'three'), (2, 0, 'zero'),
                      (3, 2, 'two'), (3, 1, 'one');
--#
-- source: t/type_bit_myisam.test:340
SELECT COUNT(DISTINCT b,c) FROM t2 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:347
CREATE TABLE t1(a BIT(13), KEY(a));
--#
-- source: t/type_bit_myisam.test:349
INSERT IGNORE INTO t1(a) VALUES (65535),(65525),(65535),(65535),(65535),
                                (65535),(65535),(65535),(65535),(65535),
                                (65535),(65525),(65535),(65535),(65535),
                                (65535),(65535),(65535),(65535),(65535);
--#
-- source: t/type_bit_myisam.test:355
EXPLAIN SELECT 1 FROM t1 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:356
SELECT 1 FROM t1 GROUP BY a;
--#
-- source: t/type_bit_myisam.test:364
CREATE TABLE t1 (b BIT NOT NULL, i2 INTEGER NOT NULL, s VARCHAR(255) NOT NULL);
--#
-- source: t/type_bit_myisam.test:365
INSERT INTO t1 VALUES(0x01,100,''), (0x00,300,''), (0x01,200,''), (0x00,100,'');
--#
-- source: t/type_bit_myisam.test:366
SELECT HEX(b), i2 FROM t1 WHERE (i2>=100 AND i2<201) AND b=TRUE;
--#
-- source: t/type_bit_myisam.test:368
CREATE TABLE t2 (b1 BIT NOT NULL, b2 BIT NOT NULL, i2 INTEGER NOT NULL,
                 s VARCHAR(255) NOT NULL);
--#
-- source: t/type_bit_myisam.test:370
INSERT INTO t2 VALUES (0x01,0x00,100,''), (0x00,0x01,300,''),
                      (0x01,0x00,200,''), (0x00,0x01,100,'');
--#
-- source: t/type_bit_myisam.test:372
SELECT HEX(b1), i2 FROM t2 WHERE (i2>=100 AND i2<201) AND b1=TRUE;
--#
-- source: t/type_bit_myisam.test:373
SELECT HEX(b2), i2 FROM t2 WHERE (i2>=100 AND i2<201) AND b2=FALSE;
--#
-- source: t/type_bit_myisam.test:374
SELECT HEX(b1), HEX(b2), i2 FROM t2
       WHERE (i2>=100 AND i2<201) AND b1=TRUE AND b2=FALSE;
--#
-- source: t/type_bit_myisam.test:382
CREATE TABLE IF NOT EXISTS t1 (
f1 bit(2) NOT NULL default b'10',
f2 bit(14) NOT NULL default b'11110000111100'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/type_bit_myisam.test:391
INSERT INTO t1 VALUES (b'', b'');
--#
-- source: t/type_bit_myisam.test:393
SELECT HEX(f1), HEX(f2) FROM t1;
--#
-- source: t/type_bit_myisam.test:398
CREATE TABLE IF NOT EXISTS t1 (
f1 bit(2) NOT NULL default b''
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/type_bit_myisam.test:406
create table t1bit7 (a1 bit(7) not null) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:407
create table t2bit7 (b1 bit(7)) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:409
insert into t1bit7 values (b'1100000');
--#
-- source: t/type_bit_myisam.test:410
insert into t1bit7 values (b'1100001');
--#
-- source: t/type_bit_myisam.test:411
insert into t1bit7 values (b'1100010');
--#
-- source: t/type_bit_myisam.test:412
insert into t2bit7 values (b'1100001');
--#
-- source: t/type_bit_myisam.test:413
insert into t2bit7 values (b'1100010');
--#
-- source: t/type_bit_myisam.test:414
insert into t2bit7 values (b'1100110');
--#
-- source: t/type_bit_myisam.test:416
select bin(a1) from t1bit7, t2bit7 where t1bit7.a1=t2bit7.b1;
--#
-- source: t/type_bit_myisam.test:417
drop table t1bit7, t2bit7;
--#
-- source: t/type_bit_myisam.test:419
create table t1bit7 (a1 bit(15) not null) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:420
create table t2bit7 (b1 bit(15)) engine=MyISAM;
--#
-- source: t/type_bit_myisam.test:422
insert into t1bit7 values (b'110000011111111');
--#
-- source: t/type_bit_myisam.test:423
insert into t1bit7 values (b'110000111111111');
--#
-- source: t/type_bit_myisam.test:424
insert into t1bit7 values (b'110001011111111');
--#
-- source: t/type_bit_myisam.test:425
insert into t2bit7 values (b'110000111111111');
--#
-- source: t/type_bit_myisam.test:426
insert into t2bit7 values (b'110001011111111');
--#
-- source: t/type_bit_myisam.test:427
insert into t2bit7 values (b'110011011111111');
--#
-- source: t/type_bit_myisam.test:437
CREATE TABLE t1 (a BIT(7), b BIT(9), KEY(a, b));
--#
-- source: t/type_bit_myisam.test:438
INSERT INTO t1 VALUES(0, 0), (5, 3), (5, 6), (6, 4), (7, 0);
--#
-- source: t/type_bit_myisam.test:439
EXPLAIN SELECT a+0, b+0 FROM t1 WHERE a > 4 and b < 7 ORDER BY 2;
--#
-- source: t/type_bit_myisam.test:448
create table t1(a bit(7));
--#
-- source: t/type_bit_myisam.test:449
insert into t1 values(0x40);
--#
-- source: t/type_bit_myisam.test:450
alter table t1 modify column a bit(8);
--#
-- source: t/type_bit_myisam.test:452
insert into t1 values(0x80);
--#
-- source: t/type_bit_myisam.test:454
create index a on t1(a);
--#
-- source: t/type_bit_myisam.test:455
insert into t1 values(0x81);
--#
-- source: t/type_bit_myisam.test:463
CREATE TABLE t1(a INT, b BIT(7) NOT NULL);
--#
-- source: t/type_bit_myisam.test:464
INSERT INTO t1 VALUES (NULL, 0),(NULL, 0);
--#
-- source: t/type_bit_myisam.test:465
SELECT SUM(a) FROM t1 GROUP BY b, a;
--#
-- source: t/type_bit_myisam.test:468
CREATE TABLE t1(a INT, b BIT(7) NOT NULL, c BIT(8) NOT NULL);
--#
-- source: t/type_bit_myisam.test:469
INSERT INTO t1 VALUES (NULL, 0, 0),(NULL, 0, 0);
--#
-- source: t/type_bit_myisam.test:470
SELECT SUM(a) FROM t1 GROUP BY c, b, a;
--#
-- source: t/type_bit_myisam.test:479
CREATE TABLE IF NOT EXISTS t1 (
f1 bit(2) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
--#
-- source: t/type_bit_myisam.test:482
INSERT INTO t1 VALUES (b'');
--#
-- source: t/type_bit_myisam.test:483
SELECT bin(f1) FROM t1;
--#
-- source: t/type_bit_myisam.test:492
CREATE TABLE t1(a POINT) ENGINE=InnoDB;
--#
-- source: t/type_bit_myisam.test:506
select bin(0b11111111), oct(0b11111111), hex(0b11111111),
       bin(0xFF), oct(0xFF), hex(0xFF);
--#
-- source: t/type_bit_myisam.test:516
CREATE TABLE t1(a INT, b BIT(19));
--#
-- source: t/type_bit_myisam.test:519
INSERT INTO t1 values
  (10, 0x40002), (10, 0x50002), (11, 0x40002), (11, 0x50002),
  (10, NULL), (11, NULL),
  (10, 0), (11, 0), (10, 1), (11, 1);
--#
-- source: t/type_bit_myisam.test:524
INSERT INTO t1 VALUES
  (10, 0x4fff2), (10, 0x4fef2),
  (10, 0x7fff2), (10, 0x6fef2),
  (11, 0x4fff2), (11, 0x4fef2),
  (11, 0x7fff2), (11, 0x6fef2);
--#
-- source: t/type_bit_myisam.test:534
SELECT SQL_SMALL_RESULT DISTINCT b FROM t1 WHERE b <= 1 AND b > 0;
--#
-- source: t/type_bit_myisam.test:536
SELECT SQL_SMALL_RESULT b FROM t1 WHERE b <= 1 AND b > 0 GROUP BY b ORDER BY b;
--#
-- source: t/type_bit_myisam.test:539
INSERT INTO t2(b) SELECT SQL_SMALL_RESULT DISTINCT b FROM t1;
--#
-- source: t/type_bit_myisam.test:540
INSERT INTO t3(b) SELECT SQL_SMALL_RESULT b FROM t1 GROUP BY b ORDER BY b;
--#
-- source: t/type_bit_myisam.test:541
SELECT hex(b) FROM t2 ORDER BY 1;
--#
-- source: t/type_bit_myisam.test:543
SELECT * FROM t2 EXCEPT SELECT * FROM t3;
--#
-- source: t/type_bit_myisam.test:544
SELECT * FROM t3 EXCEPT SELECT * FROM t2;
--#
-- source: t/type_bit_myisam.test:547
INSERT INTO t2 SELECT SQL_SMALL_RESULT DISTINCT * FROM t1;
--#
-- source: t/type_bit_myisam.test:548
SELECT a, hex(b) FROM t2 ORDER BY 1,2;
--#
-- source: t/type_blob.test:15
CREATE TABLE t1 (a blob, b text, c blob(250), d text(70000), e text(70000000));
--#
-- source: t/type_blob.test:18
CREATE TABLE t2 (a char(255), b varbinary(70000), c varchar(70000000));
--#
-- source: t/type_blob.test:19
CREATE TABLE t4 (c varchar(65530) character set utf8mb3 not null);
--#
-- source: t/type_blob.test:22
show create TABLE t3;
--#
-- source: t/type_blob.test:23
show create TABLE t4;
--#
-- source: t/type_blob.test:31
CREATE TABLE t1 (a char(257) default "hello");
--#
-- source: t/type_blob.test:33
CREATE TABLE t2 (a char(256));
--#
-- source: t/type_blob.test:35
CREATE TABLE t1 (a varchar(70000) default "hello");
--#
-- source: t/type_blob.test:37
CREATE TABLE t2 (a blob default "hello");
--#
-- source: t/type_blob.test:49
insert into t1 values (null,"a","A");
--#
-- source: t/type_blob.test:50
insert into t1 values (null,"bbb","BBB");
--#
-- source: t/type_blob.test:51
insert into t1 values (null,"ccc","CCC");
--#
-- source: t/type_blob.test:62
create table t1 (a text);
--#
-- source: t/type_blob.test:63
insert into t1 values ('where');
--#
-- source: t/type_blob.test:64
update t1 set a='Where';
--#
-- source: t/type_blob.test:71
create table t1 (t text,c char(10),b blob, d varbinary(10));
--#
-- source: t/type_blob.test:72
insert into t1 values (NULL,NULL,NULL,NULL);
--#
-- source: t/type_blob.test:73
insert into t1 values ("","","","");
--#
-- source: t/type_blob.test:74
insert into t1 values ("hello","hello","hello","hello");
--#
-- source: t/type_blob.test:75
insert into t1 values ("HELLO","HELLO","HELLO","HELLO");
--#
-- source: t/type_blob.test:76
insert into t1 values ("HELLO MY","HELLO MY","HELLO MY","HELLO MY");
--#
-- source: t/type_blob.test:77
insert into t1 values ("a","a","a","a");
--#
-- source: t/type_blob.test:78
insert into t1 values (1,1,1,1);
--#
-- source: t/type_blob.test:80
update t1 set c="",b=null where c="1";
--#
-- source: t/type_blob.test:82
lock tables t1 READ;
--#
-- source: t/type_blob.test:83
show full fields from t1;
--#
-- source: t/type_blob.test:84
lock tables t1 WRITE;
--#
-- source: t/type_blob.test:88
select t from t1 where t like "hello";
--#
-- source: t/type_blob.test:89
select c from t1 where c like "hello";
--#
-- source: t/type_blob.test:90
select b from t1 where b like "hello";
--#
-- source: t/type_blob.test:91
select d from t1 where d like "hello";
--#
-- source: t/type_blob.test:92
select c from t1 having c like "hello";
--#
-- source: t/type_blob.test:93
select d from t1 having d like "hello";
--#
-- source: t/type_blob.test:94
select t from t1 where t like "%HELLO%";
--#
-- source: t/type_blob.test:95
select c from t1 where c like "%HELLO%";
--#
-- source: t/type_blob.test:96
select b from t1 where b like "%HELLO%";
--#
-- source: t/type_blob.test:97
select d from t1 where d like "%HELLO%";
--#
-- source: t/type_blob.test:98
select c from t1 having c like "%HELLO%";
--#
-- source: t/type_blob.test:99
select d from t1 having d like "%HELLO%";
--#
-- source: t/type_blob.test:100
select d from t1 having d like "%HE%LLO%";
--#
-- source: t/type_blob.test:101
select t from t1 order by t;
--#
-- source: t/type_blob.test:102
select c from t1 order by c;
--#
-- source: t/type_blob.test:103
select b from t1 order by b;
--#
-- source: t/type_blob.test:104
select d from t1 order by d;
--#
-- source: t/type_blob.test:108
select distinct b from t1;
--#
-- source: t/type_blob.test:109
select distinct t from t1 order by t;
--#
-- source: t/type_blob.test:110
select distinct b from t1 order by b;
--#
-- source: t/type_blob.test:112
select t from t1 group by t;
--#
-- source: t/type_blob.test:114
select b from t1 group by b;
--#
-- source: t/type_blob.test:123
select distinct c from t1;
--#
-- source: t/type_blob.test:125
select distinct d from t1;
--#
-- source: t/type_blob.test:126
select distinct c from t1 order by c;
--#
-- source: t/type_blob.test:127
select distinct d from t1 order by d;
--#
-- source: t/type_blob.test:128
select c from t1 group by c;
--#
-- source: t/type_blob.test:129
select d from t1 group by d;
--#
-- source: t/type_blob.test:132
select distinct * from t1;
--#
-- source: t/type_blob.test:134
select t,count(*) from t1 group by t;
--#
-- source: t/type_blob.test:136
select b,count(*) from t1 group by b;
--#
-- source: t/type_blob.test:138
select c,count(*) from t1 group by c;
--#
-- source: t/type_blob.test:140
select d,count(*) from t1 group by d;
--#
-- source: t/type_blob.test:147
CREATE TABLE t1 (
  t1_id bigint(21) NOT NULL auto_increment,
  _field_72 varchar(128) DEFAULT '' NOT NULL,
  _field_95 varchar(32),
  _field_115 tinyint(4) DEFAULT '0' NOT NULL,
  _field_122 tinyint(4) DEFAULT '0' NOT NULL,
  _field_126 tinyint(4),
  _field_134 tinyint(4),
  PRIMARY KEY (t1_id),
  UNIQUE _field_72 (_field_72),
  KEY _field_115 (_field_115),
  KEY _field_122 (_field_122)
);
--#
-- source: t/type_blob.test:162
INSERT INTO t1 VALUES (1,'admin','21232f297a57a5a743894a0e4a801fc3',0,1,NULL,NULL);
--#
-- source: t/type_blob.test:163
INSERT INTO t1 VALUES (2,'hroberts','7415275a8c95952901e42b13a6b78566',0,1,NULL,NULL);
--#
-- source: t/type_blob.test:164
INSERT INTO t1 VALUES (3,'guest','d41d8cd98f00b204e9800998ecf8427e',1,0,NULL,NULL);
--#
-- source: t/type_blob.test:167
CREATE TABLE t2 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  PRIMARY KEY (seq_0_id,seq_1_id)
);
--#
-- source: t/type_blob.test:175
INSERT INTO t2 VALUES (2,1);
--#
-- source: t/type_blob.test:176
INSERT INTO t2 VALUES (2,2);
--#
-- source: t/type_blob.test:178
CREATE TABLE t3 (
  t3_id bigint(21) NOT NULL auto_increment,
  _field_131 varchar(128),
  _field_133 tinyint(4) DEFAULT '0' NOT NULL,
  _field_135 datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  _field_137 tinyint(4),
  _field_139 datetime DEFAULT '0000-00-00 00:00:00' NOT NULL,
  _field_140 blob,
  _field_142 tinyint(4) DEFAULT '0' NOT NULL,
  _field_145 tinyint(4) DEFAULT '0' NOT NULL,
  _field_148 tinyint(4) DEFAULT '0' NOT NULL,
  PRIMARY KEY (t3_id),
  KEY _field_133 (_field_133),
  KEY _field_135 (_field_135),
  KEY _field_139 (_field_139),
  KEY _field_142 (_field_142),
  KEY _field_145 (_field_145),
  KEY _field_148 (_field_148)
);
--#
-- source: t/type_blob.test:199
INSERT INTO t3 VALUES (1,'test job 1',0,'0000-00-00 00:00:00',0,'1999-02-25 22:43:32','test\r\njob\r\n1',0,0,0);
--#
-- source: t/type_blob.test:200
INSERT INTO t3 VALUES (2,'test job 2',0,'0000-00-00 00:00:00',0,'1999-02-26 21:08:04','',0,0,0);
--#
-- source: t/type_blob.test:203
CREATE TABLE t4 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  PRIMARY KEY (seq_0_id,seq_1_id)
);
--#
-- source: t/type_blob.test:210
INSERT INTO t4 VALUES (1,1);
--#
-- source: t/type_blob.test:211
INSERT INTO t4 VALUES (2,1);
--#
-- source: t/type_blob.test:213
CREATE TABLE t5 (
  t5_id bigint(21) NOT NULL auto_increment,
  _field_149 tinyint(4),
  _field_156 varchar(128) DEFAULT '' NOT NULL,
  _field_157 varchar(128) DEFAULT '' NOT NULL,
  _field_158 varchar(128) DEFAULT '' NOT NULL,
  _field_159 varchar(128) DEFAULT '' NOT NULL,
  _field_160 varchar(128) DEFAULT '' NOT NULL,
  _field_161 varchar(128) DEFAULT '' NOT NULL,
  PRIMARY KEY (t5_id),
  KEY _field_156 (_field_156),
  KEY _field_157 (_field_157),
  KEY _field_158 (_field_158),
  KEY _field_159 (_field_159),
  KEY _field_160 (_field_160),
  KEY _field_161 (_field_161)
);
--#
-- source: t/type_blob.test:232
INSERT INTO t5 VALUES (1,0,'tomato','','','','','');
--#
-- source: t/type_blob.test:233
INSERT INTO t5 VALUES (2,0,'cilantro','','','','','');
--#
-- source: t/type_blob.test:235
CREATE TABLE t6 (
  seq_0_id bigint(21) DEFAULT '0' NOT NULL,
  seq_1_id bigint(21) DEFAULT '0' NOT NULL,
  PRIMARY KEY (seq_0_id,seq_1_id)
);
--#
-- source: t/type_blob.test:241
INSERT INTO t6 VALUES (1,1);
--#
-- source: t/type_blob.test:242
INSERT INTO t6 VALUES (1,2);
--#
-- source: t/type_blob.test:243
INSERT INTO t6 VALUES (2,2);
--#
-- source: t/type_blob.test:245
CREATE TABLE t7 (
  t7_id bigint(21) NOT NULL auto_increment,
  _field_143 tinyint(4),
  _field_165 varchar(32),
  _field_166 smallint(6) DEFAULT '0' NOT NULL,
  PRIMARY KEY (t7_id),
  KEY _field_166 (_field_166)
);
--#
-- source: t/type_blob.test:255
INSERT INTO t7 VALUES (1,0,'High',1);
--#
-- source: t/type_blob.test:256
INSERT INTO t7 VALUES (2,0,'Medium',2);
--#
-- source: t/type_blob.test:257
INSERT INTO t7 VALUES (3,0,'Low',3);
--#
-- source: t/type_blob.test:260
select replace(t3._field_140, "\r","^M"),t3_id,min(t3._field_131), min(t3._field_135), min(t3._field_139), min(t3._field_137), min(link_alias_142._field_165), min(link_alias_133._field_72), min(t3._field_145), min(link_alias_148._field_156), replace(min(t3._field_140), "\r","^M"),t3.t3_id from t3 left join t4 on t4.seq_0_id = t3.t3_id left join t7 link_alias_142 on t4.seq_1_id = link_alias_142.t7_id left join t6 on t6.seq_0_id = t3.t3_id left join t1 link_alias_133 on t6.seq_1_id = link_alias_133.t1_id left join t2 on t2.seq_0_id = t3.t3_id left join t5 link_alias_148 on t2.seq_1_id = link_alias_148.t5_id where t3.t3_id in (1) group by t3.t3_id order by link_alias_142._field_166, _field_139, link_alias_133._field_72, _field_135, link_alias_148._field_156;
--#
-- source: t/type_blob.test:270
insert into t1 values ("empty"),("");
--#
-- source: t/type_blob.test:271
select a,reverse(a) from t1;
--#
-- source: t/type_blob.test:278
create table t1 (a blob, key (a(10)));
--#
-- source: t/type_blob.test:279
insert into t1 values ("bye"),("hello"),("hello"),("hello word");
--#
-- source: t/type_blob.test:280
select * from t1 where a like "hello%";
--#
-- source: t/type_blob.test:287
CREATE TABLE t1 (
       f1 int(11) DEFAULT '0' NOT NULL,
       f2 varchar(16) DEFAULT '' NOT NULL,
       f5 text,
       KEY index_name (f1,f2,f5(16))
    );
--#
-- source: t/type_blob.test:293
INSERT INTO t1 VALUES (0,'traktor','1111111111111');
--#
-- source: t/type_blob.test:294
INSERT INTO t1 VALUES (1,'traktor','1111111111111111111111111');
--#
-- source: t/type_blob.test:295
select count(*) from t1 where f2='traktor';
--#
-- source: t/type_blob.test:302
create table t1 (foobar tinyblob not null, boggle smallint not null, key (foobar(32), boggle));
--#
-- source: t/type_blob.test:303
insert into t1 values ('fish', 10),('bear', 20);
--#
-- source: t/type_blob.test:304
select foobar, boggle from t1 where foobar = 'fish';
--#
-- source: t/type_blob.test:305
select foobar, boggle from t1 where foobar = 'fish' and boggle = 10;
--#
-- source: t/type_blob.test:312
create table t1 (id integer auto_increment unique,imagem LONGBLOB not null default '');
--#
-- source: t/type_blob.test:313
insert into t1 (id) values (1);
--#
-- source: t/type_blob.test:316
charset(load_file('../../std_data/words.dat')),
  collation(load_file('../../std_data/words.dat')),
  coercibility(load_file('../../std_data/words.dat'));
--#
-- source: t/type_blob.test:321
charset(load_file('$MYSQLTEST_VARDIR/std_data/words.dat')),
  collation(load_file('$MYSQLTEST_VARDIR/std_data/words.dat')),
  coercibility(load_file('$MYSQLTEST_VARDIR/std_data/words.dat'));
--#
-- source: t/type_blob.test:326
select if(imagem is null, "ERROR", "OK"),length(imagem) from t1 where id = 1;
--#
-- source: t/type_blob.test:338
create table t1 (id integer primary key auto_increment, txt text not null, unique index txt_index (txt (20))) charset latin1;
--#
-- source: t/type_blob.test:340
insert into t1 (txt) values ('Chevy'), ('Chevy ');
--#
-- source: t/type_blob.test:342
insert into t1 (txt) values ('Chevy'), ('CHEVY');
