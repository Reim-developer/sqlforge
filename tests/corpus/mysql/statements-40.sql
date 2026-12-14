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
-- source: suite/innodb/t/innodb_bug42419.test:31
INSERT INTO t1_tmp (b) SELECT b FROM t1 WHERE a = 3;
--#
-- source: suite/innodb/t/innodb_bug42419.test:32
INSERT INTO t1_tmp (b) SELECT b FROM t1 WHERE a = 2;
--#
-- source: suite/innodb/t/innodb_bug42419.test:39
CREATE TEMPORARY TABLE t2_tmp ( a int, new_a int );
--#
-- source: suite/innodb/t/innodb_bug42419.test:40
INSERT INTO t2_tmp VALUES (1,51),(2,52),(3,53);
--#
-- source: suite/innodb/t/innodb_bug42419.test:42
UPDATE t1 SET a = (SELECT new_a FROM t2_tmp WHERE t2_tmp.a = t1.a) WHERE a = 1;
--#
-- source: suite/innodb/t/innodb_bug42419.test:44
UPDATE t1 SET a = (SELECT new_a FROM t2_tmp WHERE t2_tmp.a = t1.a) WHERE a = 2;
--#
-- source: suite/innodb/t/innodb_bug42419.test:67
INSERT INTO t1_tmp (b) SELECT b FROM t1 WHERE a = 1;
--#
-- source: suite/innodb/t/innodb_bug42419.test:75
UPDATE t1 SET a = (SELECT new_a FROM t2_tmp WHERE t2_tmp.a = t1.a) WHERE a = 3;
--#
-- source: suite/innodb/t/innodb_bug44032.test:6
CREATE TABLE bug44032(c CHAR(3) CHARACTER SET utf8mb3) ROW_FORMAT=REDUNDANT
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug44032.test:8
INSERT INTO bug44032 VALUES('abc'),(0xEFBCA4EFBCA4EFBCA4);
--#
-- source: suite/innodb/t/innodb_bug44032.test:9
UPDATE bug44032 SET c='DDD' WHERE c=0xEFBCA4EFBCA4EFBCA4;
--#
-- source: suite/innodb/t/innodb_bug44032.test:10
UPDATE bug44032 SET c=NULL WHERE c='DDD';
--#
-- source: suite/innodb/t/innodb_bug44032.test:11
UPDATE bug44032 SET c='DDD' WHERE c IS NULL;
--#
-- source: suite/innodb/t/innodb_bug44032.test:12
DROP TABLE bug44032;
--#
-- source: suite/innodb/t/innodb_bug44369.test:9
create table bug44369 (DB_ROW_ID int) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug44369.test:13
create table bug44369 (db_row_id int) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug44369.test:16
create table bug44369 (db_TRX_Id int) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug44571.test:8
CREATE TABLE bug44571 (foo INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug44571.test:9
ALTER TABLE bug44571 CHANGE foo bar INT;
--#
-- source: suite/innodb/t/innodb_bug44571.test:15
ALTER TABLE bug44571 ADD INDEX bug44571b (foo);
--#
-- source: suite/innodb/t/innodb_bug44571.test:18
ALTER TABLE bug44571 ADD INDEX bug44571c (bar);
--#
-- source: suite/innodb/t/innodb_bug44571.test:19
DROP INDEX bug44571c ON bug44571;
--#
-- source: suite/innodb/t/innodb_bug44571.test:20
CREATE INDEX bug44571c ON bug44571 (bar);
--#
-- source: suite/innodb/t/innodb_bug44571.test:21
DROP TABLE bug44571;
--#
-- source: suite/innodb/t/innodb_bug45357.test:4
create table bug45357(a int, b int,key(b))engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug45357.test:5
insert into bug45357 values (25170,6122);
--#
-- source: suite/innodb/t/innodb_bug45357.test:6
update bug45357 set a=1 where b=30131;
--#
-- source: suite/innodb/t/innodb_bug45357.test:7
delete from bug45357 where b < 20996;
--#
-- source: suite/innodb/t/innodb_bug45357.test:8
delete from bug45357 where b < 7001;
--#
-- source: suite/innodb/t/innodb_bug45357.test:9
drop table bug45357;
--#
-- source: suite/innodb/t/innodb_bug46000.test:10
create table bug46000(`id` int,key `GEN_CLUST_INDEX`(`id`))engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug46000.test:14
create table bug46000(`id` int, key `GEN_clust_INDEX`(`id`))engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug46000.test:18
create table bug46000(id int) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug46000.test:22
create index GEN_CLUST_INDEX on bug46000(id);
--#
-- source: suite/innodb/t/innodb_bug46000.test:29
create index idx on bug46000(id);
--#
-- source: suite/innodb/t/innodb_bug46000.test:31
drop table bug46000;
--#
-- source: suite/innodb/t/innodb_bug46676.test:8
CREATE TABLE t1 (id int, foreign key (id) references t2(id)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug46676.test:9
CREATE TABLE t2 (id int, foreign key (id) references t1(id)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug46676.test:14
SELECT COUNT(*) FROM information_schema.key_column_usage WHERE REFERENCED_TABLE_NAME in ('t1', 't2')
AND table_schema != 'PERFORMANCE_SCHEMA';
--#
-- source: suite/innodb/t/innodb_bug47621.test:6
CREATE TABLE bug47621 (salesperson INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug47621.test:9
ALTER TABLE bug47621 CHANGE salesperson sales_acct_id INT;
--#
-- source: suite/innodb/t/innodb_bug47621.test:13
create index orgs on bug47621(sales_acct_id);
--#
-- source: suite/innodb/t/innodb_bug47621.test:16
ALTER TABLE bug47621 CHANGE sales_acct_id salesperson INT;
--#
-- source: suite/innodb/t/innodb_bug47621.test:18
drop table bug47621;
--#
-- source: suite/innodb/t/innodb_bug47621.test:20
CREATE TABLE bug47621_sale (
	salesperson INT,
	PRIMARY KEY(salesperson)) engine = innodb;
--#
-- source: suite/innodb/t/innodb_bug47621.test:24
CREATE TABLE bug47621_shirt(
	id SMALLINT,
	owner INT,
	FOREIGN KEY(owner)
		 references bug47621_sale(salesperson) ON DELETE RESTRICT)
	engine = innodb;
--#
-- source: suite/innodb/t/innodb_bug47621.test:31
insert into bug47621_sale values(9);
--#
-- source: suite/innodb/t/innodb_bug47621.test:33
insert into bug47621_shirt values(1, 9);
--#
-- source: suite/innodb/t/innodb_bug47621.test:46
ALTER TABLE bug47621_shirt CHANGE id new_id INT;
--#
-- source: suite/innodb/t/innodb_bug47621.test:50
drop table bug47621_shirt;
--#
-- source: suite/innodb/t/innodb_bug47621.test:52
ALTER TABLE bug47621_sale CHANGE salesperson sales_acct_id INT;
--#
-- source: suite/innodb/t/innodb_bug47621.test:54
ALTER TABLE bug47621_sale ADD INDEX idx (sales_acct_id);
--#
-- source: suite/innodb/t/innodb_bug47621.test:56
drop table bug47621_sale;
--#
-- source: suite/innodb/t/innodb_bug47622.test:12
CREATE TABLE bug47622(
	`rule_key` int(11) NOT NULL DEFAULT '0',
	`seq` smallint(6) NOT NULL DEFAULT '0',
	`action` smallint(6) NOT NULL DEFAULT '0',
	`arg_id` smallint(6) DEFAULT NULL,
	`else_ind` TINYINT NOT NULL,
	KEY IDX_A (`arg_id`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug47622.test:26
ALTER TABLE bug47622 ADD UNIQUE IDX_B (rule_key,else_ind,seq,action,arg_id);
--#
-- source: suite/innodb/t/innodb_bug47622.test:28
drop index IDX_B on bug47622;
--#
-- source: suite/innodb/t/innodb_bug47622.test:34
create index idx on bug47622(seq, arg_id);
--#
-- source: suite/innodb/t/innodb_bug47622.test:36
ALTER TABLE bug47622 ADD UNIQUE IDX_X (rule_key,else_ind,seq,action);
--#
-- source: suite/innodb/t/innodb_bug47622.test:38
drop table bug47622;
--#
-- source: suite/innodb/t/innodb_bug47622.test:41
CREATE TABLE bug47622 (
  `a` int(11) NOT NULL,
  `b` int(11) DEFAULT NULL,
  `c` char(10) DEFAULT NULL,
  `d` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`a`),
  KEY `b` (`b`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug47622.test:52
alter table bug47622 add unique index (c), add index (d);
--#
-- source: suite/innodb/t/innodb_bug47777.test:8
create table bug47777(c2 linestring not null) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug47777.test:10
insert into bug47777 values (ST_geomfromtext('linestring(1 2,3 4,5 6,7 8,9 10)'));
--#
-- source: suite/innodb/t/innodb_bug47777.test:13
select count(*) from bug47777 where c2 =ST_geomfromtext('linestring(1 2,3 4,5 6,7 8,9 10)');
--#
-- source: suite/innodb/t/innodb_bug47777.test:17
update bug47777 set c2=ST_GeomFromText('POINT(1 1)');
--#
-- source: suite/innodb/t/innodb_bug47777.test:22
select count(*) from bug47777 where c2 = ST_GeomFromText('POINT(1 1)');
--#
-- source: suite/innodb/t/innodb_bug47777.test:24
drop table bug47777;
--#
-- source: suite/innodb/t/innodb_bug48024.test:4
CREATE TABLE bug48024(a int PRIMARY KEY,b int NOT NULL,KEY(b)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug48024.test:5
CREATE TABLE bug48024_b(b int PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug48024.test:10
DROP TABLE bug48024,bug48024_b;
--#
-- source: suite/innodb/t/innodb_bug48024.test:15
CREATE TABLE bug48024(a int PRIMARY KEY,b int NOT NULL,KEY(b)) ENGINE=InnoDB;
CREATE TABLE bug48024_b(b int PRIMARY KEY) ENGINE=InnoDB;
ALTER TABLE bug48024  
ADD CONSTRAINT FOREIGN KEY(b) REFERENCES bug48024_b(b)|
delimiter ;|

DROP TABLE bug48024,bug48024_b;
--#
-- source: suite/innodb/t/innodb_bug49164.test:10
SET transaction_isolation = 'READ-COMMITTED';
--#
-- source: suite/innodb/t/innodb_bug49164.test:12
CREATE TABLE bug49164 (a INT, b BIGINT, c TINYINT, PRIMARY KEY (a, b))
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug49164.test:15
insert into bug49164 values (1,1,1), (2,2,2), (3,3,3);
--#
-- source: suite/innodb/t/innodb_bug49164.test:18
update bug49164 set c=7;
--#
-- source: suite/innodb/t/innodb_bug49164.test:19
select * from bug49164;
--#
-- source: suite/innodb/t/innodb_bug49164.test:33
update bug49164 set c=6 where a=1 and b=1;
--#
-- source: suite/innodb/t/innodb_bug49164.test:46
drop table bug49164;
--#
-- source: suite/innodb/t/innodb_bug51378.test:14
create table bug51378 (
	col1 int not null,
	col2 blob not null,
	col3 time not null) engine = innodb;
--#
-- source: suite/innodb/t/innodb_bug51378.test:26
create unique index idx on bug51378(col1, col2(31));
--#
-- source: suite/innodb/t/innodb_bug51378.test:28
alter table bug51378 add unique index idx2(col1, col2(31));
--#
-- source: suite/innodb/t/innodb_bug51378.test:32
create unique index idx3 on bug51378(col1, col3);
--#
-- source: suite/innodb/t/innodb_bug51378.test:36
SHOW CREATE TABLE bug51378;
--#
-- source: suite/innodb/t/innodb_bug51378.test:40
drop index idx3 on bug51378;
--#
-- source: suite/innodb/t/innodb_bug51378.test:49
drop table bug51378;
--#
-- source: suite/innodb/t/innodb_bug51378.test:52
create table bug51378 (
        col1 int not null,
        col2 blob not null,
        col3 time not null, primary key(col1, col2(31))) engine = innodb;
--#
-- source: suite/innodb/t/innodb_bug51378.test:67
create table bug51378 (
	col1 int not null,
        col2 int ) engine = innodb;
--#
-- source: suite/innodb/t/innodb_bug51378.test:72
create unique index idx on bug51378(col1, col2);
--#
-- source: suite/innodb/t/innodb_bug51920.test:5
CREATE TABLE bug51920 (i INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug51920.test:6
INSERT INTO bug51920 VALUES (1);
--#
-- source: suite/innodb/t/innodb_bug51920.test:9
SELECT * FROM bug51920 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug51920.test:15
UPDATE bug51920 SET i=2;
--#
-- source: suite/innodb/t/innodb_bug51920.test:19
SELECT COUNT(*)=1 FROM information_schema.processlist
  WHERE INFO="UPDATE bug51920 SET i=2";
--#
-- source: suite/innodb/t/innodb_bug51920.test:23
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST
WHERE INFO="UPDATE bug51920 SET i=2"
INTO @thread_id;
--#
-- source: suite/innodb/t/innodb_bug51920.test:29
SELECT COUNT(*)=0 FROM information_schema.processlist WHERE ID=@thread_id;
--#
-- source: suite/innodb/t/innodb_bug51920.test:40
DROP TABLE bug51920;
--#
-- source: suite/innodb/t/innodb_bug52199.test:2
CREATE TABLE bug52199 (a INT NOT NULL,
b CHAR(125) CHARACTER SET utf32 COLLATE utf32_bin NOT NULL
)ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug52199.test:5
CREATE UNIQUE INDEX idx ON bug52199(a);
--#
-- source: suite/innodb/t/innodb_bug52199.test:6
DROP TABLE bug52199;
--#
-- source: suite/innodb/t/innodb_bug52663.test:6
create table innodb_bug52663 (what varchar(5), id integer, count integer, primary key
(what, id)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug52663.test:8
insert into innodb_bug52663 values ('total', 0, 0);
--#
-- source: suite/innodb/t/innodb_bug52663.test:17
update innodb_bug52663 set count = count + 1 where what = 'total' and id = 0;
--#
-- source: suite/innodb/t/innodb_bug52663.test:18
select * from innodb_bug52663;
--#
-- source: suite/innodb/t/innodb_bug52663.test:35
drop table innodb_bug52663;
--#
-- source: suite/innodb/t/innodb_bug53046.test:12
CREATE TABLE bug53046_1 (c1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug53046.test:13
CREATE TABLE bug53046_2 (c2 INT PRIMARY KEY,
		 FOREIGN KEY (c2) REFERENCES bug53046_1(c1)
		 ON UPDATE CASCADE ON DELETE CASCADE) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug53046.test:17
INSERT INTO bug53046_1 VALUES (1);
--#
-- source: suite/innodb/t/innodb_bug53046.test:25
INSERT INTO bug53046_2 VALUES (1), (2);
--#
-- source: suite/innodb/t/innodb_bug53046.test:26
ANALYZE TABLE bug53046_1;
--#
-- source: suite/innodb/t/innodb_bug53046.test:30
SHOW TABLE STATUS LIKE 'bug53046_1';
--#
-- source: suite/innodb/t/innodb_bug53046.test:33
UPDATE bug53046_1 SET c1 = c1 - 1;
--#
-- source: suite/innodb/t/innodb_bug53046.test:35
DELETE FROM bug53046_1;
--#
-- source: suite/innodb/t/innodb_bug53046.test:38
INSERT INTO bug53046_2 VALUES (1);
--#
-- source: suite/innodb/t/innodb_bug53046.test:39
TRUNCATE TABLE bug53046_2;
--#
-- source: suite/innodb/t/innodb_bug53046.test:41
DROP TABLE bug53046_2;
--#
-- source: suite/innodb/t/innodb_bug53046.test:42
DROP TABLE bug53046_1;
--#
-- source: suite/innodb/t/innodb_bug53290.test:3
create table bug53290 (x bigint) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug53290.test:6
insert into bug53290 select * from bug53290;
--#
-- source: suite/innodb/t/innodb_bug53290.test:20
alter table bug53290 add unique index `idx` (x);
--#
-- source: suite/innodb/t/innodb_bug53290.test:22
drop table bug53290;
--#
-- source: suite/innodb/t/innodb_bug53592.test:7
set old_alter_table=0;
--#
-- source: suite/innodb/t/innodb_bug53592.test:9
create table bug53592(a int) engine=innodb row_format=compact;
--#
-- source: suite/innodb/t/innodb_bug53592.test:13
alter table bug53592 add column c blob not null;
--#
-- source: suite/innodb/t/innodb_bug53592.test:16
create index bug53592_b on bug53592(b(81));
--#
-- source: suite/innodb/t/innodb_bug53592.test:21
create unique index bug53592_c on bug53592(c(1));
--#
-- source: suite/innodb/t/innodb_bug53592.test:32
check table bug53592;
--#
-- source: suite/innodb/t/innodb_bug53592.test:34
drop table bug53592;
--#
-- source: suite/innodb/t/innodb_bug53592.test:37
set old_alter_table=1;
--#
-- source: suite/innodb/t/innodb_bug53592.test:66
CREATE TABLE bug53592_1(
  col1 int, col2 int,
  PRIMARY KEY  (col1, col2)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug53592.test:71
CREATE TABLE bug53592_2 (
  col int PRIMARY KEY,
  FOREIGN KEY (col) REFERENCES bug53592_1 (col1)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug53592.test:78
INSERT INTO bug53592_1 VALUES (1, 2);
--#
-- source: suite/innodb/t/innodb_bug53592.test:79
INSERT INTO bug53592_1 VALUES (3, 4);
--#
-- source: suite/innodb/t/innodb_bug53592.test:81
INSERT INTO bug53592_2 VALUES (1);
--#
-- source: suite/innodb/t/innodb_bug53592.test:82
INSERT INTO bug53592_2 VALUES (3);
--#
-- source: suite/innodb/t/innodb_bug53592.test:85
UPDATE bug53592_1 SET col1 = 3 WHERE col2 = 2;
--#
-- source: suite/innodb/t/innodb_bug53592.test:87
drop table bug53592_2;
--#
-- source: suite/innodb/t/innodb_bug53592.test:88
drop table bug53592_1;
--#
-- source: suite/innodb/t/innodb_bug53674.test:3
create table bug53674(a int)engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug53674.test:4
insert into bug53674 values (1),(2);
--#
-- source: suite/innodb/t/innodb_bug53674.test:6
select * from bug53674 for update;
--#
-- source: suite/innodb/t/innodb_bug53674.test:7
select * from bug53674 where a=(select a from bug53674 where a > 1);
--#
-- source: suite/innodb/t/innodb_bug53674.test:8
drop table bug53674;
--#
-- source: suite/innodb/t/innodb_bug53756.test:24
DROP TABLE IF EXISTS bug_53756 ;
--#
-- source: suite/innodb/t/innodb_bug53756.test:30
CREATE TABLE bug_53756 (pk INT, c1 INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug53756.test:31
ALTER TABLE bug_53756 ADD PRIMARY KEY (pk);
--#
-- source: suite/innodb/t/innodb_bug53756.test:32
INSERT INTO bug_53756 VALUES(1, 11), (2, 22), (3, 33), (4, 44);
--#
-- source: suite/innodb/t/innodb_bug53756.test:47
SELECT * FROM bug_53756;
--#
-- source: suite/innodb/t/innodb_bug53756.test:54
DELETE FROM bug_53756 WHERE pk=1;
--#
-- source: suite/innodb/t/innodb_bug53756.test:61
DELETE FROM bug_53756 WHERE pk=2;
--#
-- source: suite/innodb/t/innodb_bug53756.test:68
UPDATE bug_53756 SET c1=77 WHERE pk=3;
--#
-- source: suite/innodb/t/innodb_bug53756.test:75
UPDATE bug_53756 SET c1=88 WHERE pk=4;
--#
-- source: suite/innodb/t/innodb_bug53756.test:82
INSERT INTO bug_53756 VALUES(5, 55);
--#
-- source: suite/innodb/t/innodb_bug53756.test:89
INSERT INTO bug_53756 VALUES(6, 66);
--#
-- source: suite/innodb/t/innodb_bug53756.test:134
INSERT INTO bug_53756 VALUES (666,666);
--#
-- source: suite/innodb/t/innodb_bug53756.test:137
SET SESSION debug="+d,crash_commit_before";
--#
-- source: suite/innodb/t/innodb_bug53756.test:172
DROP TABLE bug_53756;
--#
-- source: suite/innodb/t/innodb_bug54044.test:7
CREATE TEMPORARY TABLE table_54044 ENGINE = INNODB
 AS SELECT IF(NULL  IS NOT NULL, NULL, NULL);
--#
-- source: suite/innodb/t/innodb_bug54044.test:9
SHOW CREATE TABLE table_54044;
--#
-- source: suite/innodb/t/innodb_bug54044.test:10
DROP TABLE table_54044;
--#
-- source: suite/innodb/t/innodb_bug54044.test:14
CREATE TABLE tmp ENGINE = INNODB
 AS SELECT COALESCE(NULL, NULL, NULL), GREATEST(NULL, NULL), NULL;
--#
-- source: suite/innodb/t/innodb_bug56143.test:12
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* A long semaphore wait:");
--#
-- source: suite/innodb/t/innodb_bug56143.test:17
DROP TABLE IF EXISTS bug56143_1;
--#
-- source: suite/innodb/t/innodb_bug56143.test:18
DROP TABLE IF EXISTS bug56143_2;
--#
-- source: suite/innodb/t/innodb_bug56143.test:21
CREATE TABLE bug56143_1 (a INT, KEY(a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug56143.test:581
SHOW CREATE TABLE bug56143_2;
--#
-- source: suite/innodb/t/innodb_bug56143.test:585
DROP TABLE bug56143_1;
--#
-- source: suite/innodb/t/innodb_bug56143.test:586
DROP TABLE bug56143_2;
--#
-- source: suite/innodb/t/innodb_bug56716.test:5
CREATE TABLE bug56716 (a INT PRIMARY KEY,b INT,c INT,INDEX(b)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug56716.test:7
SELECT * FROM bug56716 WHERE b<=42 ORDER BY b DESC FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug56716.test:9
DROP TABLE bug56716;
--#
-- source: suite/innodb/t/innodb_bug56947.test:7
create table bug56947(a int not null) engine = innodb;
--#
-- source: suite/innodb/t/innodb_bug56947.test:9
SET DEBUG='+d,ib_rebuild_cannot_rename';
--#
-- source: suite/innodb/t/innodb_bug56947.test:11
alter table bug56947 add unique index (a);
--#
-- source: suite/innodb/t/innodb_bug56947.test:12
SET DEBUG='-d,ib_rebuild_cannot_rename';
--#
-- source: suite/innodb/t/innodb_bug56947.test:13
check table bug56947;
--#
-- source: suite/innodb/t/innodb_bug56947.test:15
drop table bug56947;
--#
-- source: suite/innodb/t/innodb_bug57252.test:10
SET @innodb_stats_on_metadata_orig = @@innodb_stats_on_metadata;
--#
-- source: suite/innodb/t/innodb_bug57252.test:12
CREATE TABLE bug57252 (a INT, KEY akey (a)) ENGINE=INNODB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb_bug57252.test:32
SELECT cardinality FROM information_schema.statistics
WHERE table_name='bug57252' AND index_name='akey';
--#
-- source: suite/innodb/t/innodb_bug57252.test:41
ANALYZE TABLE bug57252;
--#
-- source: suite/innodb/t/innodb_bug57252.test:46
DROP TABLE bug57252;
--#
-- source: suite/innodb/t/innodb_bug57255.test:5
create table A(id int not null primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug57255.test:7
create table B(id int not null auto_increment primary key, f1 int not null, foreign key(f1) references A(id) on delete cascade) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug57255.test:9
create table C(id int not null auto_increment primary key, f1 int not null, foreign key(f1) references B(id) on delete cascade) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug57255.test:11
insert into A values(1), (2);
--#
-- source: suite/innodb/t/innodb_bug57255.test:18
insert into B(f1) values(1);
--#
-- source: suite/innodb/t/innodb_bug57255.test:24
insert into C(f1) values(2);
--#
-- source: suite/innodb/t/innodb_bug57255.test:31
DELETE FROM A where id = 1;
--#
-- source: suite/innodb/t/innodb_bug57255.test:32
DELETE FROM C where f1 = 2;
--#
-- source: suite/innodb/t/innodb_bug57904.test:5
CREATE TABLE product (category INT NOT NULL, id INT NOT NULL,
	price DECIMAL, PRIMARY KEY(category, id)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug57904.test:7
CREATE TABLE customer (id INT NOT NULL, PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug57904.test:8
CREATE TABLE product_order (no INT NOT NULL AUTO_INCREMENT,
	product_category INT NOT NULL,
	product_id INT NOT NULL,
	customer_id INT NOT NULL,
	PRIMARY KEY(no),
	INDEX (product_category, product_id),
	FOREIGN KEY (product_category, product_id)
		REFERENCES product(category, id) ON UPDATE CASCADE ON DELETE RESTRICT,
	INDEX (customer_id),
	FOREIGN KEY (customer_id)
		REFERENCES customer(id)
	) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug57904.test:25
DROP TABLE product_order;
--#
-- source: suite/innodb/t/innodb_bug57904.test:26
DROP TABLE product;
--#
-- source: suite/innodb/t/innodb_bug57904.test:27
DROP TABLE customer;
--#
-- source: suite/innodb/t/innodb_bug59307.test:4
CREATE TABLE t1 (
  t1_int INT,
  t1_time TIME
) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb_bug59307.test:9
CREATE TABLE t2 (
  t2_int int PRIMARY KEY,
  t2_int2 INT
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug59307.test:17
SELECT *
FROM t1 AS t1a
WHERE NOT EXISTS
  (SELECT *
   FROM t1 AS t1b
   WHERE t1b.t1_int NOT IN
     (SELECT t2.t2_int
      FROM t2
      WHERE t1b.t1_time LIKE t1b.t1_int
      OR t1b.t1_time <> t2.t2_int2
      AND 6=7
 )
)
;
--#
-- source: suite/innodb/t/innodb_bug59410.test:9
create table `bug59410_1`(`a` int)engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug59410.test:10
insert into `bug59410_1` values (1),(2),(3);
--#
-- source: suite/innodb/t/innodb_bug59410.test:14
drop table bug59410_1;
--#
-- source: suite/innodb/t/innodb_bug59410.test:16
create table bug59410_2(`a` char(1),`b` int)engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug59410.test:17
insert into bug59410_2 values('0',0);
--#
-- source: suite/innodb/t/innodb_bug59410.test:19
set transaction isolation level read uncommitted;
--#
-- source: suite/innodb/t/innodb_bug59410.test:21
set @a=(select b from bug59410_2 where
(select 1 from bug59410_2 where a group by @a=b)
group by @a:=b);
--#
-- source: suite/innodb/t/innodb_bug59410.test:25
drop table bug59410_2;
--#
-- source: suite/innodb/t/innodb_bug59641.test:4
CREATE TABLE t(a INT PRIMARY KEY, b INT)ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug59641.test:5
INSERT INTO t VALUES(2,2),(4,4),(8,8),(16,16),(32,32);
--#
-- source: suite/innodb/t/innodb_bug59641.test:7
XA START '123';
--#
-- source: suite/innodb/t/innodb_bug59641.test:9
XA END '123';
--#
-- source: suite/innodb/t/innodb_bug59641.test:10
XA PREPARE '123';
--#
-- source: suite/innodb/t/innodb_bug59641.test:15
XA START '456';
--#
-- source: suite/innodb/t/innodb_bug59641.test:16
INSERT INTO t VALUES(3,47),(5,67);
--#
-- source: suite/innodb/t/innodb_bug59641.test:17
UPDATE t SET b=2*b WHERE a BETWEEN 5 AND 8;
--#
-- source: suite/innodb/t/innodb_bug59641.test:18
XA END '456';
--#
-- source: suite/innodb/t/innodb_bug59641.test:19
XA PREPARE '456';
--#
-- source: suite/innodb/t/innodb_bug59641.test:24
XA START '789';
--#
-- source: suite/innodb/t/innodb_bug59641.test:25
UPDATE t SET b=4*a WHERE a=32;
--#
-- source: suite/innodb/t/innodb_bug59641.test:26
XA END '789';
--#
-- source: suite/innodb/t/innodb_bug59641.test:27
XA PREPARE '789';
--#
-- source: suite/innodb/t/innodb_bug59641.test:32
call mtr.add_suppression("Found 3 prepared XA transactions");
--#
-- source: suite/innodb/t/innodb_bug59641.test:48
XA ROLLBACK '123';
--#
-- source: suite/innodb/t/innodb_bug59641.test:49
XA ROLLBACK '456';
--#
-- source: suite/innodb/t/innodb_bug59641.test:50
XA COMMIT '789';
--#
-- source: suite/innodb/t/innodb_bug59733.test:17
CREATE TABLE bug59733(a INT AUTO_INCREMENT PRIMARY KEY,b CHAR(1)) ENGINE=InnoDB
STATS_PERSISTENT=1 STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_bug59733.test:24
INSERT INTO bug59733 VALUES(0,'x');
--#
-- source: suite/innodb/t/innodb_bug59733.test:25
INSERT INTO bug59733 SELECT 0,b FROM bug59733;
--#
-- source: suite/innodb/t/innodb_bug59733.test:38
CREATE INDEX b ON bug59733 (b);
--#
-- source: suite/innodb/t/innodb_bug59733.test:41
DELETE FROM bug59733 WHERE (a%100)=0;
--#
-- source: suite/innodb/t/innodb_bug59733.test:44
DROP INDEX b ON bug59733;
--#
-- source: suite/innodb/t/innodb_bug59733.test:49
DROP TABLE bug59733;
--#
-- source: suite/innodb/t/innodb_bug60196.test:12
CREATE TABLE Bug_60196_FK1 (Primary_Key INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug60196.test:13
CREATE TABLE Bug_60196_FK2 (Primary_Key INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug60196.test:14
CREATE TABLE Bug_60196 (
  FK1_Key INT NOT NULL,
  FK2_Key INT NOT NULL,
  PRIMARY KEY (FK2_Key, FK1_Key),
  KEY FK1_Key (FK1_Key),
  KEY FK2_Key (FK2_Key),
  CONSTRAINT FK_FK1 FOREIGN KEY (FK1_Key)
    REFERENCES Bug_60196_FK1 (Primary_Key)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT FK_FK2 FOREIGN KEY (FK2_Key)
    REFERENCES Bug_60196_FK2 (Primary_Key)
    ON DELETE CASCADE
    ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug60196.test:29
INSERT INTO Bug_60196_FK1 VALUES (1), (2), (3), (4), (5);
--#
-- source: suite/innodb/t/innodb_bug60196.test:30
INSERT INTO Bug_60196_FK2 VALUES (1), (2), (3), (4), (5);
--#
-- source: suite/innodb/t/innodb_bug60196.test:31
INSERT INTO Bug_60196 VALUES (1, 1);
--#
-- source: suite/innodb/t/innodb_bug60196.test:32
INSERT INTO Bug_60196 VALUES (1, 2);
--#
-- source: suite/innodb/t/innodb_bug60196.test:33
INSERT INTO Bug_60196 VALUES (1, 3);
--#
-- source: suite/innodb/t/innodb_bug60196.test:35
INSERT INTO Bug_60196 VALUES (1, 99);
--#
-- source: suite/innodb/t/innodb_bug60196.test:37
INSERT INTO Bug_60196 VALUES (99, 1);
--#
-- source: suite/innodb/t/innodb_bug60196.test:39
SELECT * FROM bug_60196_FK1;
--#
-- source: suite/innodb/t/innodb_bug60196.test:40
SELECT * FROM bug_60196_FK2;
--#
-- source: suite/innodb/t/innodb_bug60196.test:41
SELECT * FROM bug_60196;
--#
-- source: suite/innodb/t/innodb_bug60196.test:50
SELECT * FROM Bug_60196;
--#
-- source: suite/innodb/t/innodb_bug60196.test:51
INSERT INTO Bug_60196 VALUES (2, 1);
--#
-- source: suite/innodb/t/innodb_bug60196.test:52
INSERT INTO Bug_60196 VALUES (2, 2);
--#
-- source: suite/innodb/t/innodb_bug60196.test:53
INSERT INTO Bug_60196 VALUES (2, 3);
--#
-- source: suite/innodb/t/innodb_bug60196.test:59
DROP TABLE Bug_60196;
--#
-- source: suite/innodb/t/innodb_bug60196.test:60
DROP TABLE Bug_60196_FK1;
--#
-- source: suite/innodb/t/innodb_bug60196.test:61
DROP TABLE Bug_60196_FK2;
--#
-- source: suite/innodb/t/innodb_bug60196.test:74
CREATE TABLE Bug_60309_FK (
  ID INT PRIMARY KEY,
  ID2 INT,
   KEY K2(ID2)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug60196.test:79
CREATE TABLE Bug_60309 (
  ID INT PRIMARY KEY,
  FK_ID INT,
  KEY (FK_ID),
  CONSTRAINT FK FOREIGN KEY (FK_ID) REFERENCES Bug_60309_FK (ID)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug60196.test:86
INSERT INTO Bug_60309_FK (ID, ID2) VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/innodb/t/innodb_bug60196.test:87
INSERT INTO Bug_60309 VALUES (1, 1);
--#
-- source: suite/innodb/t/innodb_bug60196.test:89
INSERT INTO Bug_60309 VALUES (2, 99);
--#
-- source: suite/innodb/t/innodb_bug60196.test:91
SELECT * FROM Bug_60309_FK;
--#
-- source: suite/innodb/t/innodb_bug60196.test:92
SELECT * FROM Bug_60309;
--#
-- source: suite/innodb/t/innodb_bug60196.test:102
INSERT INTO Bug_60309 VALUES (2, 2);
--#
-- source: suite/innodb/t/innodb_bug60196.test:103
INSERT INTO Bug_60309 VALUES (3, 3);
--#
-- source: suite/innodb/t/innodb_bug60196.test:108
DROP TABLE Bug_60309;
--#
-- source: suite/innodb/t/innodb_bug60196.test:109
DROP TABLE Bug_60309_FK;
--#
-- source: suite/innodb/t/innodb_bug60229.test:18
CREATE TABLE PHOTO (
  PERSON_ID VARCHAR(50) NOT NULL,
  DOB VARCHAR(50) NOT NULL,
  PHOTO_DETAILS VARCHAR(50) NULL,
  CONSTRAINT PK_PHOTO PRIMARY KEY (PERSON_ID, DOB),
  CONSTRAINT FK_PHOTO_2_PERSON FOREIGN KEY (PERSON_ID, DOB) REFERENCES PERSON (PERSON_ID, DOB)
)Engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug60229.test:36
INSERT INTO PERSON VALUES("10", "11011999", "John");
--#
-- source: suite/innodb/t/innodb_bug60229.test:37
INSERT INTO PHOTO VALUES("10", "11011999", "new photo");
--#
-- source: suite/innodb/t/innodb_bug60229.test:39
DROP TABLE PHOTO;
--#
-- source: suite/innodb/t/innodb_bug60229.test:40
DROP TABLE ADDRESS;
--#
-- source: suite/innodb/t/innodb_bug60229.test:41
DROP TABLE PERSON;
--#
-- source: suite/innodb/t/innodb_bug84958.test:11
CREATE PROCEDURE insert_n(start int, end int)
BEGIN
    DECLARE i INT DEFAULT start;
    WHILE i <= end do
        INSERT INTO t1 VALUES (1, 2, 3) ON DUPLICATE KEY UPDATE c = i;
        SET i = i + 1;
    END WHILE;
END~~

CREATE FUNCTION num_pages_get()
RETURNS INT
BEGIN
    DECLARE ret INT;
    SELECT number_pages_get FROM information_schema.innodb_buffer_pool_stats INTO ret;
    RETURN ret;
END~~
DELIMITER ;~~


--source ../include/stop_dirty_page_flushing_and_background_redo_producers.inc

--echo 
--echo 
--echo 
CREATE TABLE t1 (a INT, b INT, c INT, PRIMARY KEY(a,b), KEY (b,c));
BEGIN;
SELECT * FROM t1;

--echo 
--echo 
--echo 
connect (con2, localhost, root,,);
connection con2;
INSERT INTO t1 VALUES (1, 2, 3) ON DUPLICATE KEY UPDATE c = NULL;
--send CALL insert_n(1, 50);

connect (con3, localhost, root,,);
connection con3;
--send CALL insert_n(51, 100);

connection con2;
reap;
connection con3;
reap;
INSERT INTO t1 VALUES (1, 2, 1) ON DUPLICATE KEY UPDATE c = NULL;

connection default;

--echo 
--echo 
--echo 
--echo 
SET @num_pages_1 = num_pages_get();
SELECT * FROM t1 force index (b);
SET @num_pages_2= num_pages_get();

SELECT @num_pages_2 - @num_pages_1 < 500;

--echo 
--echo 
--echo 
SELECT * FROM t1;
SELECT * FROM t1 force index (b);
COMMIT;
SELECT * FROM t1 force index (b);
SELECT * FROM t1;
CHECK TABLE t1;

--echo 
--echo 
--echo 
disconnect con2;
disconnect con3;
DROP TABLE t1;
DROP PROCEDURE insert_n;
DROP FUNCTION num_pages_get;

--source ../include/resume_dirty_page_flushing_and_background_redo_producers.inc
--#
-- source: suite/innodb/t/innodb_bulk_create_index_flush.test:13
CREATE PROCEDURE populate_t1()
BEGIN
	DECLARE i int DEFAULT 1;

	START TRANSACTION;
	WHILE (i <= 10000) DO
		INSERT INTO t1 VALUES (i, i, CONCAT('a', i));
		SET i = i + 1;
	END WHILE;
	COMMIT;
END|
DELIMITER ;|

CREATE TABLE t1(
	class	INT,
	id	INT,
	title	VARCHAR(100)
) ENGINE=InnoDB;


CALL populate_t1();


SELECT COUNT(*) FROM t1;

SET SESSION debug="+d,ib_index_build_fail_before_flush";


CREATE INDEX idx_id ON t1(id);

CHECK TABLE t1;


CREATE INDEX idx_title ON t1(title);

CHECK TABLE t1;


CREATE FULLTEXT INDEX fidx_title ON t1(title);

CHECK TABLE t1;


ALTER TABLE t1 ADD COLUMN content TEXT, ALGORITHM=INPLACE;

CHECK TABLE t1;

SET SESSION debug="-d,ib_index_build_fail_before_flush";

INSERT INTO t1 VALUES(10001, 10001, 'a10000');


ALTER TABLE t1 ADD UNIQUE INDEX idx_title(title);

CHECK TABLE t1;


ALTER TABLE t1 ADD UNIQUE INDEX idx_id(id), ADD UNIQUE INDEX idx_title(title);

CHECK TABLE t1;

DROP TABLE t1;

DROP PROCEDURE populate_t1;
--#
-- source: suite/innodb/t/innodb_bulk_create_index_replication.test:21
CREATE PROCEDURE populate_t1(load_even INT)
BEGIN
	DECLARE i int DEFAULT 1;

	START TRANSACTION;
	WHILE (i <= 100) DO
                IF i%2 = 0 AND load_even = 1 THEN
		    INSERT INTO t1 VALUES (i, i, CONCAT('a', i));
                END IF;
                IF i%2 != 0 AND load_even != 1 THEN
		    INSERT INTO t1 VALUES (i, i, CONCAT('a', i));
                END IF;
		SET i = i + 1;
	END WHILE;
	COMMIT;
END|
DELIMITER ;|

CREATE TABLE t1(
	class	INT,
	id	INT,
	title	VARCHAR(100)
) charset latin1 ENGINE=InnoDB ;






CALL populate_t1(1);


SELECT COUNT(*) FROM t1;

 
CREATE INDEX idx_id ON t1(id);

CREATE INDEX idx_title ON t1(title);


 
EXPLAIN SELECT * FROM t1 WHERE id = 10;
EXPLAIN SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 10;
SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 20;
SELECT * FROM t1 WHERE title = 'a20';

SELECT * FROM t1 WHERE id = 30;
SELECT * FROM t1 WHERE title = 'a30';

SELECT * FROM t1 WHERE id = 101;
SELECT * FROM t1 WHERE title = 'a101';

 
DELETE FROM t1 WHERE id < 40 AND id > 30;
INSERT INTO t1 VALUES(38, 38, 'b38');
UPDATE t1 SET title = CONCAT('b', id) WHERE id < 30 AND id > 20;

SELECT * FROM t1 WHERE id = 28;
SELECT * FROM t1 WHERE title = 'a28';
SELECT * FROM t1 WHERE title = 'b28';

SELECT * FROM t1 WHERE id = 38;
SELECT * FROM t1 WHERE title = 'a38';
SELECT * FROM t1 WHERE title = 'b38';

SELECT * FROM t1 WHERE id = 101;
SELECT * FROM t1 WHERE title = 'a101';



CALL populate_t1(0);

SELECT COUNT(*) FROM t1;


SELECT * FROM t1 WHERE id = 10;
SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 20;
SELECT * FROM t1 WHERE title = 'a20';

SELECT * FROM t1 WHERE id = 30;
SELECT * FROM t1 WHERE title = 'a30';

SELECT * FROM t1 WHERE id = 101;
SELECT * FROM t1 WHERE title = 'a101';


CREATE TABLE t_part (
         class INT ,
         id INT ,
         title VARCHAR(30)
     ) charset latin1 ENGINE=InnoDB
     PARTITION BY RANGE(id)
     SUBPARTITION BY KEY(id)
     SUBPARTITIONS 4
     (
         PARTITION p0 VALUES LESS THAN (5000),
         PARTITION p1 VALUES LESS THAN (MAXVALUE)
     );
INSERT INTO t_part SELECT * FROM t1;
ALTER TABLE t_part ADD INDEX `idx` (class,id,title(10));

SELECT * FROM t_part WHERE id = 10;
SELECT * FROM t_part WHERE title = 'a10';

SELECT * FROM t_part WHERE id = 20;
SELECT * FROM t_part WHERE title = 'a20';

SELECT * FROM t_part WHERE id = 30;
SELECT * FROM t_part WHERE title = 'a30';

SELECT * FROM t_part WHERE id = 101;
SELECT * FROM t_part WHERE title = 'a101';


--source include/rpl/sync_to_replica.inc

SHOW CREATE TABLE t1;
SHOW CREATE TABLE t_part;
SELECT COUNT(*) FROM t1;
SELECT COUNT(*) FROM t_part;

SELECT * FROM t1 WHERE id = 10;
SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 20;
SELECT * FROM t1 WHERE title = 'a20';

SELECT * FROM t1 WHERE id = 30;
SELECT * FROM t1 WHERE title = 'a30';

SELECT * FROM t1 WHERE id = 101;
SELECT * FROM t1 WHERE title = 'a101';



SELECT * FROM t_part WHERE id = 10;
SELECT * FROM t_part WHERE title = 'a10';

SELECT * FROM t_part WHERE id = 20;
SELECT * FROM t_part WHERE title = 'a20';

SELECT * FROM t_part WHERE id = 30;
SELECT * FROM t_part WHERE title = 'a30';

SELECT * FROM t_part WHERE id = 101;
SELECT * FROM t_part WHERE title = 'a101';



DROP PROCEDURE populate_t1;
DROP TABLE t1;
DROP TABLE t_part;
--source include/rpl/deinit.inc
--#
-- source: suite/innodb/t/innodb_bulk_create_index_small.test:9
CREATE PROCEDURE populate_t1()
BEGIN
	DECLARE i int DEFAULT 1;

	START TRANSACTION;
	WHILE (i <= 1000) DO
		INSERT INTO t1 VALUES (i, i, CONCAT('a', i));
		SET i = i + 1;
	END WHILE;
	COMMIT;
END|
DELIMITER ;|

SELECT @@innodb_fill_factor;


CREATE TABLE t1(
	class	INT,
	id	INT,
	title	VARCHAR(100)
) ENGINE=InnoDB ROW_FORMAT=COMPACT;


CALL populate_t1();


SELECT COUNT(*) FROM t1;

 
CREATE INDEX idx_id ON t1(id);

CREATE INDEX idx_title ON t1(title);

 
CHECK TABLE t1;

 
EXPLAIN SELECT * FROM t1 WHERE id = 10;
EXPLAIN SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 10;
SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 500;
SELECT * FROM t1 WHERE title = 'a500';

SELECT * FROM t1 WHERE id = 1000;
SELECT * FROM t1 WHERE title = 'a1000';

SELECT * FROM t1 WHERE id = 1010;
SELECT * FROM t1 WHERE title = 'a1010';

DROP TABLE t1;


CREATE TABLE t1(
	a INT PRIMARY KEY,
	b TEXT,
	c TEXT) ENGINE=InnoDB ROW_FORMAT=COMPACT;

INSERT INTO t1 VALUES
        (1, REPEAT('a',10000), 'a'),
        (2, REPEAT('b',20000), 'b'),
        (3, REPEAT('c',40000), 'c'),
        (4, REPEAT('d',60000), 'd');

ALTER TABLE t1 DROP COLUMN c;

CHECK TABLE t1;

SELECT CHAR_LENGTH(b) FROM t1 WHERE a=4975;

DROP TABLE t1;

SET GLOBAL innodb_file_per_table=default;


SET GLOBAL innodb_file_per_table=1;

CREATE TABLE t1(
	class	INT,
	id	INT,
	title	VARCHAR(100)
) ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;


CALL populate_t1();


SELECT COUNT(*) FROM t1;

 
CREATE INDEX idx_id ON t1(id);

CREATE INDEX idx_title ON t1(title);

 
CHECK TABLE t1;

 
EXPLAIN SELECT * FROM t1 WHERE id = 10;
EXPLAIN SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 10;
SELECT * FROM t1 WHERE title = 'a10';

SELECT * FROM t1 WHERE id = 500;
SELECT * FROM t1 WHERE title = 'a500';

SELECT * FROM t1 WHERE id = 1000;
SELECT * FROM t1 WHERE title = 'a1000';

SELECT * FROM t1 WHERE id = 1010;
SELECT * FROM t1 WHERE title = 'a1010';

DROP TABLE t1;


CREATE TABLE t1(
	a INT PRIMARY KEY,
	b TEXT,
	c TEXT) ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4;

INSERT INTO t1 VALUES
        (1, REPEAT('a',10000), 'a'),
        (2, REPEAT('b',20000), 'b'),
        (3, REPEAT('c',40000), 'c'),
        (4, REPEAT('d',60000), 'd');

ALTER TABLE t1 DROP COLUMN c;

CHECK TABLE t1;

SELECT CHAR_LENGTH(b) FROM t1 WHERE a=4975;

DROP TABLE t1;

SET GLOBAL innodb_file_per_table=default;

DROP PROCEDURE populate_t1;
--#
-- source: suite/innodb/t/innodb_cats.test:21
CREATE TABLE t0 (
  id INT PRIMARY KEY,
  trx_mysql_thread_id BIGINT
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_cats.test:44
INSERT INTO t0 VALUES (1, CONNECTION_ID());
--#
-- source: suite/innodb/t/innodb_cats.test:61
SELECT * FROM t2 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_cats.test:67
SELECT * FROM t4 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_cats.test:86
SET DEBUG_SYNC = 'now WAIT_FOR will_wait_c10';
--#
-- source: suite/innodb/t/innodb_cats.test:91
SELECT COUNT(*) = 9
    FROM t0
    JOIN INFORMATION_SCHEMA.INNODB_TRX USING (trx_mysql_thread_id)
    WHERE trx_schedule_weight > 0;
--#
-- source: suite/innodb/t/innodb_cats.test:97
SELECT t0.id, trx_state, trx_schedule_weight
      FROM t0
      JOIN INFORMATION_SCHEMA.INNODB_TRX USING (trx_mysql_thread_id)
      ORDER BY t0.id;
--#
-- source: suite/innodb/t/innodb_cats.test:188
CREATE TABLE t1 (
      id INT PRIMARY KEY,
      val INT NOT NULL
    ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_cats.test:194
INSERT INTO t1 (id, val) VALUES (1,1), (3,3), (5,5);
--#
-- source: suite/innodb/t/innodb_cats.test:208
INSERT INTO t1 (id, val)
        VALUES (100, 100), (200, 200), (300, 300), (400, 400), (500, 500);
--#
-- source: suite/innodb/t/innodb_cats.test:219
SELECT * FROM t1 WHERE id = 4 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_cats.test:221
UPDATE t1 SET val = 200 WHERE id = 3;
--#
-- source: suite/innodb/t/innodb_cats.test:226
SET DEBUG_SYNC =
        'lock_wait_has_finished_waiting WAIT_FOR victim_can_rollback';
--#
-- source: suite/innodb/t/innodb_cats.test:245
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL seer_will_wait';
--#
-- source: suite/innodb/t/innodb_cats.test:270
SET DEBUG_SYNC = 'now WAIT_FOR seer_will_wait';
--#
-- source: suite/innodb/t/innodb_cats.test:280
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL too_big_to_fail_will_wait';
--#
-- source: suite/innodb/t/innodb_cats.test:286
SET DEBUG_SYNC = 'now WAIT_FOR too_big_to_fail_will_wait';
--#
-- source: suite/innodb/t/innodb_collation_test.test:8
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:9
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:10
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:11
SET NAMES utf8mb4 ;
--#
-- source: suite/innodb/t/innodb_collation_test.test:15
DROP DATABASE IF EXISTS `mytest`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:16
CREATE DATABASE `mytest`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:17
USE `mytest`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:19
/*!40101 SET @saved_cs_client     = @@character_set_client */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:20
SET character_set_client = utf8mb4 ;
--#
-- source: suite/innodb/t/innodb_collation_test.test:21
CREATE TABLE `???]?yt???c??.?t??*?nb???%fk2???1??\?` (c1 int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: suite/innodb/t/innodb_collation_test.test:23
/*!40101 SET character_set_client = @saved_cs_client */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:25
CREATE TABLE `mytest` (c1 int);
--#
-- source: suite/innodb/t/innodb_collation_test.test:29
USE mytest;
--#
-- source: suite/innodb/t/innodb_collation_test.test:30
SELECT COUNT(*) FROM mytest;
--#
-- source: suite/innodb/t/innodb_collation_test.test:31
SELECT COUNT(*) FROM `???]?yt???c??.?t??*?nb???%fk2???1??\?`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:41
DROP DATABASE IF EXISTS `???]?yt???c?^S^F?.?t??*?nb???%f^_k2???^^1?^D?\^Y?`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:42
CREATE DATABASE `???]?yt???c?^S^F?.?t??*?nb???%f^_k2???^^1?^D?\^Y?`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:43
USE `???]?yt???c?^S^F?.?t??*?nb???%f^_k2???^^1?^D?\^Y?`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:45
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:46
/*!40103 SET TIME_ZONE='+00:00' */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:47
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:48
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:50
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
--#
-- source: suite/innodb/t/innodb_collation_test.test:54
CREATE TABLE `???]?yt???c??.?t??*?nb???%fk2???1??\?` (c1 int)
 ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_collation_test.test:60
use `???]?yt???c?^S^F?.?t??*?nb???%f^_k2???^^1?^D?\^Y?`;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:4
CREATE TABLE t1 (id INT PRIMARY KEY, c1 VARCHAR(32)) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb3;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:7
SELECT TABLE_ID INTO @old_table_id
  FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME = 'test/t1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:11
SET DEBUG_SYNC =
  'alter_table_inplace_after_lock_downgrade SIGNAL insert1 WAIT_FOR continue1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:16
SET DEBUG_SYNC = 'now WAIT_FOR insert1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:18
SET DEBUG_SYNC = 'now SIGNAL continue1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:28
SELECT id, CHAR_LENGTH(c1), LENGTH(c1) FROM t1 ORDER BY id;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:29
SELECT @old_table_id = TABLE_ID AS table_was_not_rebuilt
  FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME = 'test/t1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:38
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  c1 VARCHAR(32) CHARACTER SET utf8mb3
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb3;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:43
INSERT INTO t1 VALUES
  (1, 'abc'),
  (2, REPEAT('z', 32));
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:51
ALTER TABLE t1
  DEFAULT CHARACTER SET binary,
  MODIFY c1 VARCHAR(96) CHARACTER SET binary,
  ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:58
SELECT @old_table_id <> TABLE_ID AS table_was_rebuilt
  FROM INFORMATION_SCHEMA.INNODB_TABLES
  WHERE NAME = 'test/t1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:66
SELECT
  altered_col.MTYPE = reference_col.MTYPE AS mtype_matches,
  altered_col.PRTYPE = reference_col.PRTYPE AS prtype_matches,
  altered_col.LEN = reference_col.LEN AS length_matches
FROM INFORMATION_SCHEMA.INNODB_TABLES AS altered_table
JOIN INFORMATION_SCHEMA.INNODB_COLUMNS AS altered_col
  ON altered_col.TABLE_ID = altered_table.TABLE_ID
     AND altered_col.NAME = 'c1'
JOIN INFORMATION_SCHEMA.INNODB_TABLES AS reference_table
  ON reference_table.NAME = 'test/t2'
JOIN INFORMATION_SCHEMA.INNODB_COLUMNS AS reference_col
  ON reference_col.TABLE_ID = reference_table.TABLE_ID
     AND reference_col.NAME = 'c1'
WHERE altered_table.NAME = 'test/t1';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:81
SELECT id, LENGTH(c1), LEFT(HEX(c1), 6) FROM t1 ORDER BY id;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:89
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  c1 VARCHAR(32),
  INDEX idx (c1)
) ENGINE = InnoDB DEFAULT CHARACTER SET utf8mb3
  COLLATE utf8mb3_general_ci;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:95
INSERT INTO t1 VALUES (1, 'a'), (2, 'z');
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:100
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci, ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:102
SELECT * FROM t1 FORCE INDEX (idx) ORDER BY c1, id;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:112
CREATE TABLE t1 (
  id INT NOT NULL,
  c1 VARCHAR(32),
  c2 CHAR(3)
) ENGINE = InnoDB ROW_FORMAT = COMPACT
  DEFAULT CHARACTER SET utf8mb3;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:118
INSERT INTO t1 VALUES (1, 'compatible', 'old'), (2, 'delete', 'del');
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:120
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb4, ADD PRIMARY KEY (id),
  ALGORITHM = INPLACE, LOCK = NONE;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:123
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb4, ADD PRIMARY KEY (id),
  ALGORITHM = INPLACE, LOCK = SHARED;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:131
CREATE TABLE t1 (id INT PRIMARY KEY, i1 INT, c1 VARCHAR(32)) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb3;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:133
INSERT INTO t1 VALUES (1, 10, 'first'), (2, 20, 'second'),
  (3, 10, 'duplicate');
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:135
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb4, ADD INDEX idx (i1),
  ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:137
SELECT COUNT(*) AS index_was_created
  FROM INFORMATION_SCHEMA.STATISTICS
  WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 't1' AND INDEX_NAME = 'idx';
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:140
SELECT id, c1 FROM t1 FORCE INDEX (idx) WHERE i1 = 10 ORDER BY id;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:141
SELECT id, c1 FROM t1 FORCE INDEX (idx) WHERE i1 = 20 ORDER BY id;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:10
call mtr.add_suppression("Flagged corruption of.* in table .* in CHECK TABLE");
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:36
SET SESSION debug="+d,dict_set_index_corrupted";
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:38
SET SESSION debug="-d,dict_set_index_corrupted";
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:99
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Load table `corrupted`\\.`t[16]` failed, the table contains a corrupted clustered index");
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:100
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot open table corrupted/t[16]");
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:101
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to find tablespace for table `corrupted`\\.`t[56]` in the cache");
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:104
CREATE DATABASE corrupted;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:105
use corrupted;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:107
CREATE TABLE t1 (
	a INT NOT NULL PRIMARY KEY,
	b INT,
	c CHAR(10),
	v VARCHAR(100),
	t TEXT,
	p POINT NOT NULL);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:116
CREATE TEMPORARY TABLE t3 LIKE t2;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:118
CREATE FULLTEXT INDEX ft ON t2(t);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:119
CREATE INDEX idx_c ON t3(c);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:121
INSERT INTO t1 VALUES (1, 2, 'aaa', 'abcdefghij', 'This is a', st_pointfromtext('POINT(0 0)')),
(2, 4, 'bb', 'qwerty', 'test case', st_pointfromtext('POINT(1 1)')),
(3, 6, 'ccccc', 'poiuy', 'for corrupted index', st_pointfromtext('POINT(2 2)'));
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:130
SELECT count(*) FROM t3;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:133
set debug = "+d, dict_set_clust_index_corrupted";
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:135
set debug = "-d, dict_set_clust_index_corrupted";
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:138
CREATE INDEX b ON t1(b);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:147
SELECT a, b, c FROM t2 WHERE ST_Equals(p, st_pointfromtext('POINT(2 2)'));
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:154
SELECT c FROM t3 WHERE c = 'bb';
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:169
DROP INDEX ft ON t2;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:172
ALTER TABLE t2 ADD FULLTEXT INDEX(t);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:175
ALTER TABLE t2 ADD FULLTEXT INDEX(t), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:187
CREATE TABLE t3 (
        a INT NOT NULL PRIMARY KEY,
        b INT,
        c CHAR(10),
        v VARCHAR(100),
        t TEXT,
        p POINT NOT NULL SRID 0);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:195
CREATE INDEX idx_b ON t3(b);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:197
INSERT INTO t3 VALUES (1, 2, 'aaa', 'abcdefghij', 'This is a', st_pointfromtext('POINT(0 0)')),
(2, 4, 'bb', 'qwerty', 'test case', st_pointfromtext('POINT(1 1)')),
(3, 6, 'ccccc', 'poiuy', 'for corrupted index', st_pointfromtext('POINT(2 2)'));
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:206
SELECT b FROM t3 WHERE b > 2;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:209
CREATE INDEX idx_c ON t4(c);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:210
CREATE INDEX idx_v ON t4(v);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:219
SELECT b FROM t4 WHERE b > 3;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:222
SELECT c FROM t4 WHERE c = 'bb';
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:224
SELECT v FROM t4 WHERE v = 'abcdefg';
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:226
CREATE TABLE t5 LIKE t3;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:227
CREATE SPATIAL INDEX idx_p ON t5(p);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:229
INSERT INTO t5 SELECT * FROM t3;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:236
SELECT b FROM t5 WHERE b > 5;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:261
DROP INDEX idx_b ON t5;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:262
DROP INDEX idx_p ON t5;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:285
CREATE TABLE t6 LIKE t3;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:287
CREATE INDEX idx_c ON t6(c);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:289
INSERT INTO t6 SELECT * FROM t3;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:333
CREATE INDEX idx_v ON t6(v);
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:353
ALTER TABLE t5 CHANGE c c1 CHAR(10), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:357
ALTER TABLE t5 ADD COLUMN d INT NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:359
SELECT a, b, c1, v, t, st_astext(p) FROM t5 WHERE b > 2;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:403
DROP TABLE t3, t4, t5, t6;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:404
DROP DATABASE corrupted;
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:10
call mtr.add_suppression("Skip re-populating collations and*");
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:17
CREATE TABLE t(
       a INT AUTO_INCREMENT PRIMARY KEY,
       b CHAR(100),
       c INT,
       z INT,
       INDEX idx(b))
ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:25
INSERT INTO t VALUES(0,'x',1, 1);
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:27
CREATE UNIQUE INDEX idx1 ON t(c, b);
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:31
INSERT INTO t SELECT 0,b,c+1,z+1 FROM t;
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:41
check table t;
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:45
select c from t force index (idx1);
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:50
select * from t use index(primary) where a = 1;
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:55
DROP INDEX idx ON t;
--#
-- source: suite/innodb/t/innodb_corrupt_readonly.test:56
DROP INDEX idx1 ON t;
--#
-- source: suite/innodb/t/innodb_ctype_ldml.test:9
call mtr.add_suppression("Syntax error at '\\[strength tertiary\\]'");
--#
-- source: suite/innodb/t/innodb_ctype_ldml.test:10
call mtr.add_suppression("Failed to reset before a primary ignorable character U\\+A48C");
--#
-- source: suite/innodb/t/innodb_ctype_ldml.test:38
create table t1 (c1 char(1) character set utf8mb3 collate utf8mb3_test_ci);
--#
-- source: suite/innodb/t/innodb_ctype_ldml.test:174
insert into t1 values (0x0061);
--#
-- source: suite/innodb/t/innodb_ctype_ldml.test:184
CREATE TABLE t1 (s1 char(10) character set utf8mb3 collate utf8mb3_maxuserid_ci);
--#
-- source: suite/innodb/t/innodb_deadlock_with_autoinc.test:9
create table t1(f1 int not null auto_increment primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb_deadlock_with_autoinc.test:13
set debug_sync='ib_after_row_insert SIGNAL others WAIT_FOR continue_others';
--#
-- source: suite/innodb/t/innodb_deadlock_with_autoinc.test:19
set debug_sync='now WAIT_FOR others';
--#
-- source: suite/innodb/t/innodb_deadlock_with_autoinc.test:31
set debug_sync='now SIGNAL continue_others';
--#
-- source: suite/innodb/t/innodb_dirty_pages_at_shutdown.test:14
call mtr.add_suppression("\\[InnoDB\\] \\[FATAL\\] Page still fixed or dirty at shutdown.");
--#
-- source: suite/innodb/t/innodb_dirty_pages_at_shutdown.test:15
call mtr.add_suppression("\\[InnoDB\\] Assertion failure.*ib::fatal triggered");
--#
-- source: suite/innodb/t/innodb_doublewrite_dir_01.test:16
SELECT @@datadir;
--#
-- source: suite/innodb/t/innodb_doublewrite_dir_01.test:31
CREATE TABLE tab(c1 int, c2 TEXT);
--#
-- source: suite/innodb/t/innodb_doublewrite_dir_01.test:33
INSERT INTO tab VALUES(1,'Test wl#5655');
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:16
SELECT @@GLOBAL.innodb_extend_and_initialize;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:21
DROP TABLE IF EXISTS ttext1;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:22
CREATE TABLE ttext1(c1 INT, c2 TEXT);
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:24
INSERT INTO ttext1 VALUES(1, REPEAT('abcdef', 10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:25
INSERT INTO ttext1 VALUES(2, REPEAT('abcdef', 10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:26
INSERT INTO ttext1 VALUES(3, REPEAT('abcdef', 10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:29
SET SESSION debug='+d,ib_posix_fallocate_fail_eintr';
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:30
INSERT INTO ttext1 VALUES(4, REPEAT('abcdef', 10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:32
SELECT COUNT(*) FROM ttext1;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:34
DROP TABLE ttext1;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:36
SET SESSION debug='-d,ib_posix_fallocate_fail_eintr';
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:46
SET SESSION debug='+d,ib_crash_after_writing_redo_extend_1';
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:49
CREATE TABLE t1(a char(1), b char(1), key(a, b)) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:55
INSERT INTO t1 VALUES('a','b');
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:62
INSERT INTO ttext1 VALUES(1, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:63
INSERT INTO ttext1 VALUES(2, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:64
INSERT INTO ttext1 VALUES(3, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:71
INSERT INTO ttext1 VALUES(4, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:79
INSERT INTO ttext1 VALUES(5, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:80
INSERT INTO ttext1 VALUES(6, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:93
DROP TABLE IF EXISTS ttext;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:94
CREATE TABLE ttext(c1 INT, c2 TEXT);
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:97
INSERT INTO ttext VALUES(1, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:98
INSERT INTO ttext VALUES(2, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:99
INSERT INTO ttext VALUES(3, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:100
INSERT INTO ttext VALUES(4, REPEAT('abcdef',10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:101
SELECT COUNT(*) FROM ttext;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:107
SELECT @@GLOBAL.INNODB_CHECKPOINT_DISABLED;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:113
DROP TABLE ttext;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_windows.test:5
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Changing innodb_extend_and_initialize not supported on this platform. Falling back to the default.");
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_windows.test:7
SELECT @@GLOBAL.INNODB_EXTEND_AND_INITIALIZE;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_windows.test:9
select @@global.innodb_extend_and_initialize;
--#
-- source: suite/innodb/t/innodb_file_limit_check.test:5
CREATE TABLE t1 (a INT)ENGINE=INNODB PARTITION BY HASH(a) PARTITIONS
1024;
--#
-- source: suite/innodb/t/innodb_file_limit_check.test:16
SELECT 1 UNION SELECT * FROM t1  UNION SELECT * FROM t1  UNION
SELECT * FROM t1  UNION SELECT * FROM t1  UNION SELECT * FROM
t1;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:12
create table t1(f1 int not null, f2 int not null, index idx(f2))engine=innodb;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:13
create table t2(f1 int not null, f2 int not null, index idx(f2))engine=innodb;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:15
insert into t2 values(1, 2);
--#
-- source: suite/innodb/t/innodb_force_recovery.test:25
insert into t1 values(2, 3);
--#
-- source: suite/innodb/t/innodb_force_recovery.test:28
alter table t1 add f3 int not null, algorithm=copy;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:31
alter table t1 add f3 int not null, algorithm=inplace;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:34
drop index idx on t1;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:37
update t1 set f1=3 where f2=2;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:40
create table t3(f1 int not null)engine=innodb;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:67
insert into t2 values(2, 3);
--#
-- source: suite/innodb/t/innodb_force_recovery.test:70
alter table t2 add f3 int not null, algorithm=copy;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:73
alter table t2 add f3 int not null, algorithm=inplace;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:76
drop index idx on t2;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:79
update t2 set f1=3 where f2=2;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:82
create table t1(f1 int not null)engine=innodb;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:88
rename table t2 to t3;
--#
-- source: suite/innodb/t/innodb_fts_limit_check.test:3
create table t (
    FTS_DOC_ID bigint unsigned not null,
    contents text collate utf8mb4_bin,
    primary key (FTS_DOC_ID),
    fulltext key fx_contents (contents) with parser ngram
) engine=innodb default charset=utf8mb4 collate=utf8mb4_bin;
--#
-- source: suite/innodb/t/innodb_fts_limit_check.test:10
insert into t values (1, 'xyz mnt'), (2, 'xyz mnt'), (3, 'xyz');
--#
-- source: suite/innodb/t/innodb_i_s_cached_indexes.test:7
CREATE TABLE test_cached_indexes (
	a INT,
	b INT,
	c INT,
	PRIMARY KEY (a),
	KEY `index_on_b` (b),
	KEY `index_on_bc` (b, c)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_i_s_cached_indexes.test:16
SELECT
tables.name AS table_name,
indexes.name AS index_name,
cached.n_cached_pages AS n_cached_pages
FROM
information_schema.innodb_cached_indexes AS cached,
information_schema.innodb_indexes AS indexes,
information_schema.innodb_tables AS tables
WHERE
cached.index_id = indexes.index_id
AND cached.space_id = indexes.space
AND indexes.table_id = tables.table_id
AND tables.name LIKE '%test_cached_indexes' 
ORDER BY 1, 2, 3;
--#
-- source: suite/innodb/t/innodb_i_s_cached_indexes.test:31
DROP TABLE test_cached_indexes;
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:6
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, d INT, c INT AS(a+b));
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:13
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, c INT AS(a+b), d INT);
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:20
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, c INT AS(a+b), b INT, d INT);
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:27
CREATE TABLE t1 (c INT AS(a+b), a INT NOT NULL PRIMARY KEY, b INT, d INT);
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:34
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, c INT AS(a+b), d INT, e INT AS(b+d) STORED,f INT AS(a+b+d));
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:42
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, d INT, c INT AS(a+b))
  PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:54
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, c INT AS(a+b), d INT, e INT AS(b+d) STORED,f INT AS(a+b+d))
  PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:68
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, d VARCHAR(100), c INT AS(a+b), FULLTEXT idx (d))
  PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb_i_s_columns.test:71
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, d VARCHAR(100), c INT AS(a+b), FULLTEXT idx (d));
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:11
DESCRIBE INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:17
CREATE TABLE t1 (
  c01 INT,
  c02 INT,
  PRIMARY KEY (c01)
) ENGINE=INNODB STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:23
INSERT INTO t1 VALUES
(1,2),(2,4),(3,6),(4,8);
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:26
CREATE TABLE t2 (
  c01 INT,
  c02 INT,
  PRIMARY KEY (c01),
  CONSTRAINT fk1 FOREIGN KEY (c02) REFERENCES t1 (c01)
) ENGINE=INNODB STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:43
INSERT INTO t1 VALUES (5,10);
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:48
SELECT COUNT(*) = 1 FROM INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:52
SELECT trx_state, trx_weight, trx_tables_in_use, trx_tables_locked,
trx_rows_locked, trx_rows_modified, trx_concurrency_tickets,
trx_isolation_level, trx_unique_checks, trx_foreign_key_checks
FROM INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:60
SET UNIQUE_CHECKS = 0;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:63
INSERT INTO t1 VALUES (6,12);
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:67
SELECT trx_unique_checks = 0 FROM INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:71
SELECT trx_isolation_level, trx_unique_checks, trx_foreign_key_checks
FROM INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:77
SET UNIQUE_CHECKS = 1;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:80
INSERT INTO t2 VALUES (4,10);
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:84
SELECT trx_unique_checks  = 1 FROM INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:88
SELECT trx_state, trx_isolation_level, trx_last_foreign_key_error
FROM INFORMATION_SCHEMA.INNODB_TRX;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:113
INSERT INTO t0 VALUES (2, CONNECTION_ID());
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:119
SELECT trx_schedule_weight > 0
    FROM INFORMATION_SCHEMA.INNODB_TRX
    JOIN t0 USING(trx_mysql_thread_id)
    WHERE t0.id = 2;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:126
INSERT INTO t0 VALUES (3, CONNECTION_ID());
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:132
SELECT trx_schedule_weight > 0
    FROM INFORMATION_SCHEMA.INNODB_TRX
    JOIN t0 USING(trx_mysql_thread_id)
    WHERE t0.id = 3;
--#
-- source: suite/innodb/t/innodb_i_s_innodb_trx.test:138
SELECT t0.id, trx_schedule_weight
  FROM INFORMATION_SCHEMA.INNODB_TRX
  JOIN t0 USING(trx_mysql_thread_id)
  ORDER BY t0.id;
--#
-- source: suite/innodb/t/innodb_i_s_multi_file_tablespace.test:11
SELECT * FROM INFORMATION_SCHEMA.FILES WHERE TABLESPACE_NAME='innodb_system';
--#
-- source: suite/innodb/t/innodb_idle_flush_pct.test:13
SET @innodb_io_capacity_saved = @@global.innodb_io_capacity;
--#
-- source: suite/innodb/t/innodb_idle_flush_pct.test:14
SET @innodb_idle_flush_pct_saved = @@global.innodb_idle_flush_pct;
--#
-- source: suite/innodb/t/innodb_idle_flush_pct.test:18
SHOW VARIABLES LIKE "%innodb_io_capacity%";
--#
-- source: suite/innodb/t/innodb_idle_flush_pct.test:30
SELECT COUNT=0 FROM INFORMATION_SCHEMA.INNODB_METRICS
  WHERE NAME='buffer_flush_batch_total_pages';
--#
-- source: suite/innodb/t/innodb_idle_flush_pct.test:48
SELECT COUNT>0 FROM INFORMATION_SCHEMA.INNODB_METRICS
  WHERE NAME='buffer_pool_pages_dirty';
--#
-- source: suite/innodb/t/innodb_idle_flush_pct.test:68
SELECT COUNT>0 FROM INFORMATION_SCHEMA.INNODB_METRICS
  WHERE NAME='buffer_flush_background_total_pages';
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:4
show variables like '%buffer_pool_size%';
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:5
describe INFORMATION_SCHEMA.INNODB_BUFFER_PAGE;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:8
SELECT * FROM INFORMATION_SCHEMA.INNODB_BUFFER_POOL_STATS;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:11
SELECT count(*) FROM INFORMATION_SCHEMA.INNODB_BUFFER_POOL_STATS;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:13
SELECT * FROM INFORMATION_SCHEMA.INNODB_BUFFER_PAGE;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:16
SELECT COUNT(*) FROM INFORMATION_SCHEMA.INNODB_BUFFER_PAGE;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:21
CREATE TABLE infoschema_buffer_test (col1 INT) ENGINE = INNODB;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:23
INSERT INTO infoschema_buffer_test VALUES(9);
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:27
SELECT TABLE_NAME, INDEX_NAME, NUMBER_RECORDS, DATA_SIZE, PAGE_STATE, PAGE_TYPE
  FROM INFORMATION_SCHEMA.INNODB_BUFFER_PAGE
  WHERE TABLE_NAME like "%infoschema_buffer_test%"
    and PAGE_STATE="file_page" and PAGE_TYPE="index";
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:33
INSERT INTO infoschema_buffer_test VALUES(19);
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:40
CREATE INDEX idx ON infoschema_buffer_test(col1);
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:41
SELECT * FROM infoschema_buffer_test;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:42
SELECT * FROM infoschema_buffer_test WHERE col1 = 19;
--#
-- source: suite/innodb/t/innodb_information_schema_buffer.test:44
SELECT TABLE_NAME, INDEX_NAME, NUMBER_RECORDS, DATA_SIZE, PAGE_STATE, PAGE_TYPE
  FROM INFORMATION_SCHEMA.INNODB_BUFFER_PAGE
  WHERE TABLE_NAME like "%infoschema_buffer_test%"
    and PAGE_STATE="file_page" and INDEX_NAME = "idx" and PAGE_TYPE="index";
--#
-- source: suite/innodb/t/innodb_io_pf.test:7
USE performance_schema;
--#
-- source: suite/innodb/t/innodb_io_pf.test:9
SELECT EVENT_NAME,COUNT_STAR FROM performance_schema.file_summary_by_event_name
               WHERE EVENT_NAME like "%inno%";
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:7
CREATE TABLE t1 (a int, b int, PRIMARY KEY  (a,b)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:9
INSERT INTO t1 (a,b) VALUES (1070109,99);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:11
CREATE TABLE t2 (b int, a int, PRIMARY KEY (b)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:13
INSERT INTO t2 (b,a) VALUES (7,1070109);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:19
SELECT b FROM t2 WHERE b=7 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:30
INSERT INTO t1 (a) VALUES ((SELECT a FROM t2 WHERE b=7));
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:33
UPDATE t1 SET a='7000000' WHERE a=(SELECT a FROM t2 WHERE b=7);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:36
DELETE FROM t1 WHERE a=(SELECT a FROM t2 WHERE b=7);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:54
create table t1 (a int primary key auto_increment,
                 b int, index(b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:56
insert into t1 (b) values (1), (2), (3), (4), (5), (6), (7), (8), (9), (10);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:59
select * from t1 where b=5 for update;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:63
insert ignore into t1 (b) select a as b from t1;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:69
set autocommit=default;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:77
create table t1(id int primary key,v int)engine=innodb;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:78
insert into t1 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:83
update t1 set v=id*2 where id=1;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:87
update t1 set v=id*2 where id=2;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:95
insert ignore into t2 select * from t1 where id=1;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:112
set @@session.transaction_isolation="read-committed";
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:117
create table t1 (a int primary key, b int) engine=innodb stats_persistent=0;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:121
insert into t1 values (1,1), (2,null), (3,1), (4,1),
                      (5,1), (6,1), (7,1), (8,1), (9,1), (10,1),
                      (11,1), (12,1), (13,1), (14,1), (15,1),
                      (16,1), (17,1), (18,1), (19,1), (20,1);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:130
explain
select 1 from t1 natural join (select 2 as a, 1 as b union all
                               select 2 as a, 2 as b) as t2 for update;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:138
select 1 from t1 natural join (select 2 as a, 1 as b union all
                               select 2 as a, 2 as b) as t2 for update;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:164
delete from t1 where a in (1,3,4);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:166
delete from t1 where a in (5,6,7);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:168
delete from t1 where a in (8,9,10);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:170
delete from t1 where a in (11,12,13);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:172
delete from t1 where a in (14,15,16);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:174
delete from t1 where a in (17,18);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:176
delete from t1 where a in (19,20);
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:236
explain
select 1 from t1 natural join (select 3 as a, 2 as b union all
                               select 3 as a, 1 as b) as t2 for update;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:241
select 1 from t1 natural join (select 3 as a, 2 as b union all
                               select 3 as a, 1 as b) as t2 for update;
--#
-- source: suite/innodb/t/innodb_lock_wait_timeout_1.test:256
set @@session.transaction_isolation=default;
--#
-- source: suite/innodb/t/innodb_max_recordsize.test:12
CREATE TABLE t1 (id INT PRIMARY KEY, c1 VARCHAR(4000), c2 VARCHAR(4000), c3 VARCHAR(500)) ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/innodb_max_recordsize.test:15
CREATE TABLE t1 (id INT PRIMARY KEY, c1 VARCHAR(4000), c2 VARCHAR(4000), c3 VARCHAR(500)) ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/innodb_max_recordsize.test:22
INSERT INTO t1 VALUES(2, repeat('e', 4000), repeat('f', 4000), repeat('h', 500));
--#
-- source: suite/innodb/t/innodb_max_recordsize.test:33
CREATE TABLE t1 (id INT PRIMARY KEY, c1 VARCHAR(4000), c2 VARCHAR(4000), c3 VARCHAR(500)) ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/innodb_max_recordsize.test:37
SELECT id, LEFT(c1 , 10), LEFT(c2, 10), LEFT(c3, 10) FROM t1;
--#
-- source: suite/innodb/t/innodb_misc1.test:115
CREATE TABLE t2 (
id INTEGER NOT NULL,
FOREIGN KEY (id) REFERENCES t1 (id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_misc1.test:183
create table t1 (col1 varchar(768) primary key)
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb_misc1.test:186
create table t2 (col1 varbinary(768) primary key)
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb_misc1.test:189
create table t3 (col1 text, primary key(col1(768)))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb_misc1.test:192
create table t4 (col1 blob, primary key(col1(768)))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb_misc1.test:1033
CREATE TABLE t1 (
	c01 CHAR(255), c02 CHAR(255), c03 CHAR(255), c04 CHAR(255),
	c05 CHAR(255), c06 CHAR(255), c07 CHAR(255), c08 CHAR(255),
	c09 CHAR(255), c10 CHAR(255), c11 CHAR(255), c12 CHAR(255),
	c13 CHAR(255), c14 CHAR(255), c15 CHAR(255), c16 CHAR(255),
	c17 CHAR(255), c18 CHAR(255), c19 CHAR(255), c20 CHAR(255),
	c21 CHAR(255), c22 CHAR(255), c23 CHAR(255), c24 CHAR(255),
	c25 CHAR(255), c26 CHAR(255), c27 CHAR(255), c28 CHAR(255),
	c29 CHAR(255), c30 CHAR(255), c31 CHAR(255), c32 CHAR(255)
	) ENGINE = InnoDB charset latin1;
--#
-- source: suite/innodb/t/innodb_misc1.test:1078
set @save_innodb_file_per_table= @@global.innodb_file_per_table;
--#
-- source: suite/innodb/t/innodb_misc1.test:1166
CREATE TABLE t(a INT PRIMARY KEY, b CHAR(0), c CHAR(1));
--#
-- source: suite/innodb/t/innodb_misc1.test:1167
INSERT INTO t VALUES (1, '', 'a'), (2, '', 'b');
--#
-- source: suite/innodb/t/innodb_multi_update.test:6
CREATE TABLE bug38999_1 (a int not null primary key, b int not null, key (b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_multi_update.test:7
CREATE TABLE bug38999_2 (a int not null primary key, b int not null, key (b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_multi_update.test:8
INSERT INTO bug38999_1 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12);
--#
-- source: suite/innodb/t/innodb_multi_update.test:9
INSERT INTO bug38999_2 values (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9);
--#
-- source: suite/innodb/t/innodb_multi_update.test:12
update bug38999_1,bug38999_2 set bug38999_1.a=bug38999_1.a+100;
--#
-- source: suite/innodb/t/innodb_multi_update.test:14
select * from bug38999_1;
--#
-- source: suite/innodb/t/innodb_multi_update.test:17
update bug38999_1,bug38999_2 set bug38999_1.a=bug38999_1.a+100 where bug38999_1.a=101;
--#
-- source: suite/innodb/t/innodb_multi_update.test:22
update bug38999_1,bug38999_2 set bug38999_1.b=bug38999_1.b+10 where bug38999_1.b=2;
--#
-- source: suite/innodb/t/innodb_multi_update.test:33
ANALYZE TABLE bug38999_1,bug38999_2;
--#
-- source: suite/innodb/t/innodb_multi_update.test:42
update bug38999_1 force index (b) straight_join bug38999_2
set bug38999_1.b=bug38999_1.b+2,
    bug38999_2.b=bug38999_1.b+10
where bug38999_1.b between 3 and 5 and bug38999_1.a=bug38999_2.a+100;
--#
-- source: suite/innodb/t/innodb_multi_update.test:55
select * from bug38999_2;
--#
-- source: suite/innodb/t/innodb_multi_update.test:57
drop table bug38999_1,bug38999_2;
--#
-- source: suite/innodb/t/innodb_multi_update.test:62
CREATE TABLE t1(f1 INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_mysql.test:26
create table t2 (a int, b int, pk int, key(a,b), primary key(pk)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_mysql.test:27
insert into t2 select @a:=A.a+10*(B.a + 10*C.a),@a, @a from t1 A, t1 B, t1 C;
--#
-- source: suite/innodb/t/innodb_mysql.test:31
explain select a from t2 where a=b;
--#
-- source: suite/innodb/t/innodb_mysql.test:40
SET @save_log_bin= @@sql_log_bin;
--#
-- source: suite/innodb/t/innodb_mysql.test:41
SET @save_binlog_format=@@binlog_format;
--#
-- source: suite/innodb/t/innodb_mysql.test:44
SET SESSION BINLOG_FORMAT=STATEMENT;
--#
-- source: suite/innodb/t/innodb_mysql.test:47
CREATE TABLE t1 ( a INT ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_mysql.test:51
SET @@sql_log_bin=@save_log_bin;
--#
-- source: suite/innodb/t/innodb_mysql.test:52
SET @@binlog_format=@save_binlog_format;
--#
-- source: suite/innodb/t/innodb_mysql.test:60
CREATE TABLE t1 (a char(50)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_mysql.test:61
CREATE INDEX i1 on t1 (a(3));
--#
-- source: suite/innodb/t/innodb_mysql.test:62
SELECT * FROM t1 WHERE a = 'abcde';
--#
-- source: suite/innodb/t/innodb_mysql.test:70
CREATE TABLE foo (a int, b int, c char(10),
                  PRIMARY KEY (c(3)),
                  KEY b (b)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb_mysql.test:75
CREATE TABLE foo2 (a int, b int, c char(10),
                  PRIMARY KEY (c),
                  KEY b (b)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb_mysql.test:80
CREATE TABLE bar (a int, b int, c char(10),
                  PRIMARY KEY (c(3)),
                  KEY b (b)
) engine=myisam;
--#
-- source: suite/innodb/t/innodb_mysql.test:85
INSERT INTO foo VALUES
   (1,2,'abcdefghij'), (2,3,''), (3,4,'klmnopqrst'),
   (4,5,'uvwxyz'), (5,6,'meotnsyglt'), (4,5,'asfdewe'), (5,6,'trondheim'),
   (6,7,'stockholm'), (7,8,'copenhagen'), (8,9,'helsinki'),
   (9,10,'reykjavik');
--#
-- source: suite/innodb/t/innodb_mysql.test:91
INSERT INTO bar SELECT * FROM foo;
--#
-- source: suite/innodb/t/innodb_mysql.test:92
INSERT INTO foo2 SELECT * FROM foo;
--#
-- source: suite/innodb/t/innodb_mysql.test:95
ANALYZE TABLE bar;
--#
-- source: suite/innodb/t/innodb_mysql.test:96
ANALYZE TABLE foo;
--#
-- source: suite/innodb/t/innodb_mysql.test:97
ANALYZE TABLE foo2;
--#
-- source: suite/innodb/t/innodb_mysql.test:108
DROP TABLE foo, bar, foo2;
--#
-- source: suite/innodb/t/innodb_mysql.test:116
DROP TABLE IF EXISTS t1,t3,t2;
--#
-- source: suite/innodb/t/innodb_mysql.test:121
CREATE FUNCTION f1() RETURNS VARCHAR(250)
 BEGIN
     return 'hhhhhhh' ;
 END|
DELIMITER ;|

CREATE TABLE t1 (a VARCHAR(20), b VARCHAR(20), c VARCHAR(20)) ENGINE=INNODB;

BEGIN WORK;

CREATE TEMPORARY TABLE t2 (a VARCHAR(20), b VARCHAR(20), c varchar(20)) ENGINE=INNODB;
CREATE TEMPORARY TABLE t3 LIKE t2;

INSERT INTO t1 VALUES ('a','b',NULL),('c','d',NULL),('e','f',NULL);

SET @stmt := CONCAT('INSERT INTO t2 SELECT tbl.a, tbl.b, f1()',' FROM t1 tbl');
PREPARE stmt1 FROM @stmt;

SET @stmt := CONCAT('INSERT INTO t3', ' SELECT * FROM t2');
PREPARE stmt3 FROM @stmt;

EXECUTE stmt1;

COMMIT;

DEALLOCATE PREPARE stmt1;
DEALLOCATE PREPARE stmt3;

DROP TABLE t1,t3,t2;
DROP FUNCTION f1;

--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1,t2;
--enable_warnings

CREATE TABLE t1 (id INT NOT NULL, PRIMARY KEY (id)) ENGINE=INNODB;
CREATE TABLE t2 (id INT PRIMARY KEY,
                 t1_id INT, INDEX par_ind (t1_id),
                 FOREIGN KEY (t1_id) REFERENCES t1(id)) ENGINE=INNODB;
INSERT INTO t1 VALUES (1),(2);
INSERT INTO t2 VALUES (3,2);

SET AUTOCOMMIT = 0;

START TRANSACTION;
--error ER_TRUNCATE_ILLEGAL_FK
TRUNCATE TABLE t1;
SELECT * FROM t1;
COMMIT;
SELECT * FROM t1;

START TRANSACTION;
--error ER_TRUNCATE_ILLEGAL_FK
TRUNCATE TABLE t1;
SELECT * FROM t1;
ROLLBACK;
SELECT * FROM t1;

SET AUTOCOMMIT = 1;

START TRANSACTION;
SELECT * FROM t1;
COMMIT;

--error ER_TRUNCATE_ILLEGAL_FK
TRUNCATE TABLE t1;
SELECT * FROM t1;
DELETE FROM t2 WHERE id = 3;

START TRANSACTION;
SELECT * FROM t1;
--error ER_TRUNCATE_ILLEGAL_FK
TRUNCATE TABLE t1;
ROLLBACK;
SELECT * FROM t1;
TRUNCATE TABLE t2;

DROP TABLE t2;
DROP TABLE t1;

--echo 
--echo 
--echo 
CREATE TABLE t1 (
        id INT UNSIGNED NOT NULL AUTO_INCREMENT,
        PRIMARY KEY (id)
) ENGINE=InnoDB;

CREATE TABLE t2 (
        id INT UNSIGNED NOT NULL AUTO_INCREMENT,
        aid INT UNSIGNED NOT NULL,
        PRIMARY KEY (id),
        FOREIGN KEY (aid) REFERENCES t1 (id)
) ENGINE=InnoDB;

CREATE TABLE t3 (
        bid INT UNSIGNED NOT NULL,
        FOREIGN KEY (bid) REFERENCES t2 (id)
) ENGINE=InnoDB;

CREATE TABLE t4 (
  a INT
) ENGINE=InnoDB;

CREATE TABLE t5 (
  a INT
) ENGINE=InnoDB;

INSERT INTO t1 (id) VALUES (1);
INSERT INTO t2 (id, aid) VALUES (1, 1),(2,1),(3,1),(4,1);
INSERT INTO t3 (bid) VALUES (1);

INSERT INTO t4 VALUES (1),(2),(3),(4),(5);
INSERT INTO t5 VALUES (1);

DELETE t5 FROM t4 LEFT JOIN t5 ON t4.a= t5.a;

--error ER_ROW_IS_REFERENCED_2, ER_ROW_IS_REFERENCED_2
DELETE t2, t1 FROM t2 INNER JOIN t1 ON (t2.aid = t1.id) WHERE t2.id = 1;
--error ER_ROW_IS_REFERENCED_2, ER_ROW_IS_REFERENCED_2
DELETE t2, t1 FROM t2 INNER JOIN t1 ON (t2.aid = t1.id) WHERE t2.id = 1;
--disable_warnings ER_ROW_IS_REFERENCED_2 ONCE
DELETE IGNORE t2, t1 FROM t2 INNER JOIN t1 ON (t2.aid = t1.id) WHERE t2.id = 1;

DROP TABLE t3;
DROP TABLE t2;
DROP TABLE t1;
DROP TABLES t4,t5;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (i INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
CREATE TABLE t2 (a VARCHAR(100)) ENGINE=InnoDB;
CREATE TABLE t3 (i INT NOT NULL PRIMARY KEY) ENGINE=InnoDB;
CREATE TABLE t4 (i INT NOT NULL PRIMARY KEY, t1i INT,
  FOREIGN KEY (t1i) REFERENCES t1(i))
  ENGINE=InnoDB;
delimiter |;
--#
-- source: suite/innodb/t/innodb_mysql.test:265
CREATE TRIGGER trg AFTER DELETE ON t1 FOR EACH ROW
BEGIN
  SET @b:='EXECUTED TRIGGER';
  INSERT INTO t2 VALUES (@b);
  SET @a:= error_happens_here;
END||
delimiter ;||

SET @b:="";
SET @a:="";
INSERT INTO t1 VALUES (1),(2),(3),(4);
INSERT INTO t3 SELECT * FROM t1;
--echo ** An error in a trigger causes rollback of the statement.
--error ER_BAD_FIELD_ERROR
DELETE t1 FROM t3 LEFT JOIN t1 ON t1.i=t3.i;
SELECT @a,@b;
SELECT * FROM t2;
SELECT * FROM t1 LEFT JOIN t3 ON t1.i=t3.i;

--echo ** Same happens with the IGNORE option
--error ER_BAD_FIELD_ERROR
DELETE IGNORE t1 FROM t3 LEFT JOIN t1 ON t1.i=t3.i;
SELECT * FROM t2;
SELECT * FROM t1 LEFT JOIN t3 ON t1.i=t3.i;

--echo **
--echo ** The following is an attempt to demonstrate
--echo ** error handling inside a row iteration.
--echo **
DROP TRIGGER trg;
DELETE FROM t1;
DELETE FROM t2;
DELETE FROM t3;

INSERT INTO t1 VALUES (1),(2),(3),(4);
INSERT INTO t3 VALUES (1),(2),(3),(4);
INSERT INTO t4 VALUES (3,3),(4,4);

delimiter |;
--#
-- source: suite/innodb/t/innodb_mysql.test:304
CREATE TRIGGER trg AFTER DELETE ON t1 FOR EACH ROW
BEGIN
  SET @b:= CONCAT('EXECUTED TRIGGER FOR ROW ',CAST(OLD.i AS CHAR));
  INSERT INTO t2 VALUES (@b);
END||
delimiter ;||

--echo ** DELETE is prevented by foreign key constrains but errors are silenced.
--echo ** The AFTER trigger isn't fired.
DELETE IGNORE t1 FROM t3 LEFT JOIN t1 ON t1.i=t3.i;
--echo ** Tables are modified by best effort:
SELECT * FROM t1 LEFT JOIN t3 ON t1.i=t3.i;
--echo ** The AFTER trigger was only executed on successful rows:
SELECT * FROM t2;

DROP TRIGGER trg;

--echo **
--echo ** Induce an error midway through an AFTER-trigger
--echo **
DELETE FROM t4;
DELETE FROM t1;
DELETE FROM t3;
INSERT INTO t1 VALUES (1),(2),(3),(4);
INSERT INTO t3 VALUES (1),(2),(3),(4);
delimiter ||;
CREATE TRIGGER trg AFTER DELETE ON t1 FOR EACH ROW
BEGIN
  SET @a:= @a+1;
  IF @a > 2 THEN
    INSERT INTO t4 VALUES (5,5);
  END IF;
END||
delimiter ;||

SET @a:=0;
--echo ** Errors in the trigger causes the statement to abort.
--error ER_NO_REFERENCED_ROW_2
DELETE IGNORE t1 FROM t3 LEFT JOIN t1 ON t1.i=t3.i;
SELECT * FROM t1 LEFT JOIN t3 ON t1.i=t3.i;
SELECT * FROM t4;

DROP TRIGGER trg;
DROP TABLE t4;
DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t3;

--echo #
--echo # Bug#43580: Issue with Innodb on multi-table update
--echo #
CREATE TABLE t1 (a INT, b INT, KEY (a)) ENGINE = INNODB;
CREATE TABLE t2 (a INT KEY, b INT, KEY (b)) ENGINE = INNODB;

CREATE TABLE t3 (a INT, b INT KEY, KEY (a)) ENGINE = INNODB;
CREATE TABLE t4 (a INT KEY, b INT, KEY (b)) ENGINE = INNODB;

INSERT INTO t1 VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6);
INSERT INTO t2 VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5);

INSERT INTO t3 VALUES (1, 101), (2, 102), (3, 103), (4, 104), (5, 105), (6, 106);
INSERT INTO t4 VALUES (1, 1), (2, 2), (3, 3), (4, 4), (5, 5);

# Because t1.a changes and t2.b changes based on t1.a, the result
# depends on join order, so STRAIGHT_JOIN is used to have it repeatable.
UPDATE t2 straight_join t1 SET t1.a = t1.a + 100, t2.b = t1.a + 10
WHERE t1.a BETWEEN 2 AND 4 AND t2.a = t1.b;
--sorted_result
SELECT * FROM t2;

# Because t1.a changes and t2.b changes based on t1.a, the result
# depends on join order, so STRAIGHT_JOIN is used to have it repeatable.
UPDATE t4 straight_join t3 SET t3.a = t3.a + 100, t4.b = t3.a + 10
WHERE t3.a BETWEEN 2 AND 4 AND t4.a = t3.b - 100;
--sorted_result
SELECT * FROM t4;

DROP TABLE t1, t2, t3, t4;

--echo #
--echo # Bug#44886: SIGSEGV in test_if_skip_sort_order() -
--echo #            uninitialized variable used as subscript
--echo #

CREATE TABLE t1 (a INT, b INT, c INT, d INT, PRIMARY KEY (b), KEY (a,c))
  ENGINE=InnoDB;
INSERT INTO t1 VALUES (1,1,1,0);

CREATE TABLE t2 (a INT, b INT, e INT, KEY (e)) ENGINE=InnoDB;
INSERT INTO t2 VALUES (1,1,2);

CREATE TABLE t3 (a INT, b INT) ENGINE=MyISAM;
INSERT INTO t3 VALUES (1, 1);
# Legacy queries below need to turn off ONLY_FULL_GROUP_BY and STRICT mode.
SET sql_mode='NO_ENGINE_SUBSTITUTION';
SELECT * FROM t1, t2, t3
  WHERE t1.a = t3.a AND (t1.b = t3.b OR t1.d) AND t2.b = t1.b AND t2.e = 2
  GROUP BY t1.b;
SET sql_mode=default;
DROP TABLE t1, t2, t3;

--echo #
--echo # Bug #45828: Optimizer won't use partial primary key if another
--echo 
--echo 


CREATE TABLE `t1` (
  c1 int NOT NULL,
  c2 int NOT NULL,
  c3 int NOT NULL,
  PRIMARY KEY (c1,c2),
  KEY  (c3)
) ENGINE=InnoDB;


INSERT INTO t1 VALUES (5,2,1246276747);
INSERT INTO t1 VALUES (2,1,1246281721);
INSERT INTO t1 VALUES (7,3,1246281756);
INSERT INTO t1 VALUES (4,2,1246282139);
INSERT INTO t1 VALUES (3,1,1246282230);
INSERT INTO t1 VALUES (1,0,1246282712);
INSERT INTO t1 VALUES (8,3,1246282765);
INSERT INTO t1 SELECT c1+10,c2+10,c3+10 FROM t1;
INSERT INTO t1 SELECT c1+100,c2+100,c3+100 from t1;
INSERT INTO t1 SELECT c1+1000,c2+1000,c3+1000 from t1;
INSERT INTO t1 SELECT c1+10000,c2+10000,c3+10000 from t1;
INSERT INTO t1 SELECT c1+100000,c2+100000,c3+100000 from t1;
INSERT INTO t1 SELECT c1+1000000,c2+1000000,c3+1000000 from t1;
ANALYZE TABLE t1;

SELECT * FROM t1 WHERE c1 = 99999999 AND c3 > 1 ORDER BY c3;



EXPLAIN SELECT * FROM t1 WHERE c1 = 99999999 AND c3 > 1 ORDER BY c3;


EXPLAIN SELECT * FROM t1 FORCE INDEX (PRIMARY) WHERE c1 = 99999999 AND c3 > 1 ORDER BY c3;


CREATE TABLE t2 (
  c1 int NOT NULL,
  c2 int NOT NULL,
  c3 int NOT NULL,
  KEY (c1,c2),
  KEY (c3)
) ENGINE=InnoDB;



ANALYZE TABLE t2;
explain SELECT * FROM t2 WHERE c1 = 99999999 AND c3 > 1 ORDER BY c3;

DROP TABLE t1,t2;


--echo 
--echo 
--echo 

CREATE TABLE t1 (
  a INT NOT NULL AUTO_INCREMENT,
  b INT NOT NULL,
  c INT NOT NULL,
  d VARCHAR(5),
  e INT NOT NULL,
  PRIMARY KEY (a), KEY i2 (b,c,d)
) ENGINE=InnoDB;

INSERT INTO t1 (b,c,d,e) VALUES (1,1,'a',1), (2,2,'b',2);
INSERT INTO t1 (b,c,d,e) SELECT RAND()*10000, RAND()*10000, d, e FROM t1;
INSERT INTO t1 (b,c,d,e) SELECT RAND()*10000, RAND()*10000, d, e FROM t1;
INSERT INTO t1 (b,c,d,e) SELECT RAND()*10000, RAND()*10000, d, e FROM t1;
INSERT INTO t1 (b,c,d,e) SELECT RAND()*10000, RAND()*10000, d, e FROM t1;
INSERT INTO t1 (b,c,d,e) SELECT RAND()*10000, RAND()*10000, d, e FROM t1;
INSERT INTO t1 (b,c,d,e) SELECT RAND()*10000, RAND()*10000, d, e FROM t1;

ANALYZE TABLE t1;

EXPLAIN SELECT * FROM t1 WHERE b=1 AND c=1 ORDER BY a;
EXPLAIN SELECT * FROM t1 FORCE INDEX(i2) WHERE b=1 and c=1 ORDER BY a;


--replace_column 10 
EXPLAIN SELECT * FROM t1 FORCE INDEX(PRIMARY) WHERE b=1 AND c=1 ORDER BY a;

DROP TABLE t1;

--echo 
--echo 
--echo 
CREATE TABLE t1(
  a VARCHAR(5) NOT NULL,
  b VARCHAR(5) NOT NULL,
  c DATETIME NOT NULL,
  KEY (c)
) ENGINE=InnoDB;
INSERT INTO t1 VALUES('TEST', 'TEST', '2009-10-09 00:00:00');
ANALYZE TABLE t1;
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00' AND c <= '2009-10-09 00:00:00';
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00.0' AND c <= '2009-10-09 00:00:00.0';
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00.0' AND c <= '2009-10-09 00:00:00';
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00' AND c <= '2009-10-09 00:00:00.0';
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00.000' AND c <= '2009-10-09 00:00:00.000';
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00.00' AND c <= '2009-10-09 00:00:00.001';
SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00.001' AND c <= '2009-10-09 00:00:00.00';
EXPLAIN SELECT * FROM t1 WHERE a = 'TEST' AND
  c >= '2009-10-09 00:00:00.001' AND c <= '2009-10-09 00:00:00.00';
DROP TABLE t1;

--echo 
--echo 
--echo 

CREATE TABLE t1(a CHAR(13),KEY(a)) ENGINE=innodb;
CREATE TABLE t2(b DATETIME,KEY(b)) ENGINE=innodb;
INSERT INTO t1 VALUES (),();
INSERT INTO t2 VALUES (),();
CREATE OR REPLACE VIEW v1 AS SELECT 1 FROM t2
  WHERE b =(SELECT a FROM t1 LIMIT 1);

CONNECT (con1, localhost, root,,);
CONNECTION default;

DELIMITER;
--#
-- source: suite/innodb/t/innodb_mysql.test:537
CREATE PROCEDURE p1(num INT)
BEGIN
  DECLARE i INT DEFAULT 0;
  REPEAT
    SHOW CREATE VIEW v1;
    SET i:=i+1;
  UNTIL i>num END REPEAT;
END|
DELIMITER ;|

--echo 
--disable_query_log
--disable_result_log
--send CALL p1(1000)
CONNECTION con1;
--echo 
CALL p1(1000);

CONNECTION default;
--reap
--enable_query_log
--enable_result_log

DISCONNECT con1;
DROP PROCEDURE p1;
DROP VIEW v1;
DROP TABLE t1,t2;


--echo 
--echo 
--echo 
CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=innodb ;
--echo 
SELECT 1 FROM t1 JOIN t1 a USING(a) GROUP BY t1.a,t1.a;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 
create table t1(f1 int not null primary key, f2 int) engine=innodb;
create table t2(f1 int not null, key (f1)) engine=innodb;
insert into t1 values (1,1),(2,2),(3,3);
insert into t2 values (1),(2),(3);

analyze table t1;
analyze table t2;

explain select t1.* from t1 left join t2 using(f1) group by t1.f1;
drop table t1,t2;
--echo 


--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT PRIMARY KEY, b INT, c INT, d INT, e INT, f INT,
                 KEY (b,c)) ENGINE=INNODB;

INSERT INTO t1 VALUES (1,1,1,1,1,1), (2,2,2,2,2,2), (3,3,3,3,3,3),
                      (4,4,4,4,4,4), (5,5,5,5,5,5), (6,6,6,6,6,6),
      (7,7,7,7,7,7), (8,8,8,8,8,8), (9,9,9,9,9,9),
      (11,11,11,11,11,11);

ANALYZE TABLE t1;

--query_vertical EXPLAIN SELECT COUNT(*) FROM t1

DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT NOT NULL, b INT NOT NULL, KEY k (a,b))
  ENGINE=InnoDB;

ALTER TABLE t1 DROP INDEX k, ADD UNIQUE INDEX k (a,b);

ANALYZE TABLE t1;

--query_vertical SHOW INDEXES FROM t1;

DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (id INT PRIMARY KEY);
CREATE TABLE t2 (id INT);

INSERT INTO t1 VALUES (75);
INSERT INTO t1 VALUES (79);
INSERT INTO t1 VALUES (78);
INSERT INTO t1 VALUES (77);
REPLACE INTO t1 VALUES (76);
REPLACE INTO t1 VALUES (76);
INSERT INTO t1 VALUES (104);
INSERT INTO t1 VALUES (103);
INSERT INTO t1 VALUES (102);
INSERT INTO t1 VALUES (101);
INSERT INTO t1 VALUES (105);
INSERT INTO t1 VALUES (106);
INSERT INTO t1 VALUES (107);

INSERT INTO t2 VALUES (107),(75),(1000);
ANALYZE TABLE t1;
ANALYZE TABLE t2;

SELECT t1.id,t2.id FROM t2 LEFT JOIN t1 ON t1.id>=74 AND t1.id<=0
  WHERE t2.id=75 AND t1.id IS NULL;
EXPLAIN SELECT t1.id,t2.id FROM t2 LEFT JOIN t1 ON t1.id>=74 AND t1.id<=0
  WHERE t2.id=75 AND t1.id IS NULL;

DROP TABLE t1,t2;

--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT PRIMARY KEY) ENGINE=InnoDB;
CREATE TABLE t2 (a INT PRIMARY KEY) ENGINE=InnoDB;
INSERT INTO t1 values (1),(2),(3),(4),(5);
INSERT INTO t2 values (1);

SELECT * FROM t1 WHERE a = 2;
UPDATE t1,t2 SET t1.a = t1.a + 100 WHERE t1.a = 1;

DROP TABLE t1,t2;

--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT, b INT, c INT, d INT,
                 PRIMARY KEY(a,b,c), KEY(b,d))
                 ENGINE=InnoDB;
INSERT INTO t1 VALUES (0, 77, 1, 3);

UPDATE t1 SET d = 0 WHERE b = 77 AND c = 25;

DROP TABLE t1;

--echo 
--echo 
--echo 

CREATE TABLE t1 (
  f1 INT(10) NOT NULL,
  f2 INT(10),
  f3 INT(10),
  f4 TINYINT(4),
  f5 VARCHAR(50),
  PRIMARY KEY (f1),
  KEY idx1 (f2,f5,f4),
  KEY idx2 (f2,f4)
) ENGINE=InnoDB;

LOAD DATA INFILE '../../std_data/intersect-bug50389.tsv' INTO TABLE t1;


ANALYZE TABLE t1;


SELECT * FROM t1 WHERE f1 IN
(3305028,3353871,3772880,3346860,4228206,3336022,
 3470988,3305175,3329875,3817277,3856380,3796193,
 3784744,4180925,4559596,3963734,3856391,4494153)
AND f5 = 'abcdefghijklmnopwrst' AND f2 = 1221457 AND f4 = 0 ;

EXPLAIN SELECT * FROM t1 WHERE f1 IN
(3305028,3353871,3772880,3346860,4228206,3336022,
 3470988,3305175,3329875,3817277,3856380,3796193,
 3784744,4180925,4559596,3963734,3856391,4494153)
AND f5 = 'abcdefghijklmnopwrst' AND f2 = 1221457 AND f4 = 0 ;

DROP TABLE t1;

--echo 
--echo 
--echo 

CREATE TABLE t1 (
  f1 INT(11) NOT NULL,
  f2 int(11) NOT NULL,
  f3 int(11) NOT NULL,
  f4 tinyint(1) NOT NULL,
  PRIMARY KEY (f1),
  UNIQUE KEY (f2, f3),
  KEY (f4)
) ENGINE=InnoDB STATS_PERSISTENT=0;

INSERT INTO t1 VALUES
(1,1,991,1), (2,1,992,1), (3,1,993,1), (4,1,994,1), (5,1,995,1),
(6,1,996,1), (7,1,997,1), (8,1,998,1), (10,1,999,1), (11,1,9910,1),
(16,1,9911,1), (17,1,9912,1), (18,1,9913,1), (19,1,9914,1), (20,1,9915,1),
(21,1,9916,1), (22,1,9917,1), (23,1,9918,1), (24,1,9919,1), (25,1,9920,1),
(26,1,9921,1), (27,1,9922,1);

FLUSH TABLES;
ANALYZE TABLE t1;
SELECT * FROM t1 WHERE f2 = 1 AND f4 = TRUE
ORDER BY f1 DESC LIMIT 5;
EXPLAIN SELECT * FROM t1 WHERE f2 = 1 AND f4 = TRUE
ORDER BY f4 DESC, f1 DESC LIMIT 5;

DROP TABLE t1;


--echo 
--echo 
--echo 

CREATE TEMPORARY TABLE t1(a INT) ENGINE = InnoDB;

LOCK TABLES t1 READ;
ALTER TABLE t1 COMMENT 'test';
UNLOCK TABLES;

DROP TABLE t1;

--echo 
--echo 
--echo 

CREATE TABLE t1 (a INT , b INT, c INT, d INT,
  KEY (b), PRIMARY KEY (a,b)) ENGINE=INNODB STATS_PERSISTENT=0;
INSERT INTO t1 VALUES (1,1,1,1), (2,2,2,2), (3,3,3,3);
ANALYZE TABLE t1;
--query_vertical EXPLAIN SELECT COUNT(*) FROM t1

DROP INDEX b ON t1;
CREATE INDEX b ON t1(a,b);
ANALYZE TABLE t1;
--query_vertical EXPLAIN SELECT COUNT(*) FROM t1

DROP INDEX b ON t1;
CREATE INDEX b ON t1(a,b,c);
ANALYZE TABLE t1;
--query_vertical EXPLAIN SELECT COUNT(*) FROM t1

DROP INDEX b ON t1;
CREATE INDEX b ON t1(a,b,c,d);
ANALYZE TABLE t1;
--query_vertical EXPLAIN SELECT COUNT(*) FROM t1

DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a INT) ENGINE=innodb;
INSERT INTO t1 VALUES (0);
--error ER_TRUNCATED_WRONG_VALUE
CREATE TABLE t2
  SELECT LEAST((SELECT '' FROM t1),NOW()) FROM `t1`;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--disable_warnings
drop tables if exists t1, t2;
--enable_warnings
create table t1 (pk int primary key) engine=InnoDB;







create table t2 (fk int, key x (fk),
                 constraint x foreign key (FK) references t1 (PK)) engine=InnoDB;
show create table t2;
drop table t2, t1;


--echo 
--echo 
--echo 
--echo 
--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings
CREATE TEMPORARY TABLE t1 (c int) ENGINE = InnoDB;
INSERT INTO t1 VALUES (1);
LOCK TABLES t1 READ;
--echo 
--echo 
--echo 
--echo 
--echo 
UPDATE t1 SET c = 5;
UNLOCK TABLES;
DROP TEMPORARY TABLE t1;

--echo 


--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (
  c1 INT NOT NULL,
  c2 INT,
  PRIMARY KEY (c1),
  KEY k1 (c2)
) ENGINE=InnoDB;

INSERT INTO t1 VALUES (12,1);
INSERT INTO t1 VALUES (15,1);
INSERT INTO t1 VALUES (16,1);
INSERT INTO t1 VALUES (22,1);
INSERT INTO t1 VALUES (20,2);

CREATE TABLE t2 (
  c1 INT NOT NULL,
  c2 INT,
  PRIMARY KEY (c1)
) ENGINE=InnoDB;

INSERT INTO t2 VALUES (1,2);
INSERT INTO t2 VALUES (2,9);

--sorted_result
SELECT STRAIGHT_JOIN t2.c2, t1.c2, t2.c1
FROM t1 JOIN t2 ON t1.c2 = t2.c1
WHERE t2.c1 IN (2, 1, 6) OR t2.c1 NOT IN (1);

DROP TABLE t1, t2;


--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

CREATE TABLE t1(x INT PRIMARY KEY, y INT) ENGINE=innodb;
INSERT INTO t1 VALUES (1, 0), (2, 0);

CREATE FUNCTION f1(z INT) RETURNS INT READS SQL DATA
  RETURN (SELECT x FROM t1 WHERE x = z);

--echo 
START TRANSACTION;
SELECT f1(1);

--echo 
--disable_query_log
connect (con2, localhost, root);
--enable_query_log
START TRANSACTION;
SELECT f1(1);

UPDATE t1 SET y = 1 WHERE x = 1;

COMMIT;

disconnect con2;
--source include/wait_until_disconnected.inc
--echo 
connection default;
COMMIT;
DROP TABLE t1;
DROP FUNCTION f1;
--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (a tinyblob) ENGINE=InnoDB;
CREATE TABLE t2 (a int PRIMARY KEY,  b tinyblob) ENGINE=InnoDB;
INSERT INTO t1 VALUES ('1'), (NULL);
INSERT INTO t2 VALUES (1, '1');
ANALYZE TABLE t1;
ANALYZE TABLE t2;

EXPLAIN
SELECT t2.b FROM t1,t2 WHERE t1.a IN (SELECT 1 FROM t2);

SELECT t2.b FROM t1,t2 WHERE t1.a IN (SELECT 1 FROM t2);

DROP TABLE t1,t2;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1 (
  i int(11) DEFAULT NULL,
  v1 varchar(1) DEFAULT NULL,
  v2 varchar(20) DEFAULT NULL,
  KEY i (i),
  KEY v (v1,i)
) ENGINE=innodb;

INSERT INTO t1 VALUES (1,'f','no');
INSERT INTO t1 VALUES (2,'u','yes-u');
INSERT INTO t1 VALUES (2,'h','yes-h');
INSERT INTO t1 VALUES (3,'d','no');
ANALYZE TABLE t1;

--echo
SELECT v2
FROM t1
WHERE v1  IN  ('f', 'd', 'h', 'u' ) AND i  =  2;

--echo
--echo 
EXPLAIN
SELECT v2
FROM t1
WHERE v1  IN  ('f', 'd', 'h', 'u' ) AND i  =  2;

DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (a INT, b CHAR(9), c INT, key(b))
  ENGINE=InnoDB
  PACK_KEYS=0;
CREATE INDEX a ON t1 (a);
CREATE INDEX c on t1 (c);

DROP TABLE t1;


--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings
CREATE TEMPORARY TABLE t1 (a INT) ENGINE=InnoDB;
OPTIMIZE TABLE t1;
DROP TABLE t1;


--echo 
--echo 
--echo 
--echo 

--disable_warnings
DROP TABLE IF EXISTS t1;
--enable_warnings

CREATE TABLE t1 (id int, a  int, b  int, PRIMARY KEY (id),
                 INDEX a (a)) ENGINE=innodb;

ALTER TABLE t1 DROP INDEX a, ADD INDEX a (b, a);

ALTER TABLE t1 DROP INDEX a, ADD INDEX (a, b);

DROP TABLE t1;


--echo 
--echo 
--echo 
CREATE TABLE t1 (a INT NOT NULL, d INT NOT NULL, b TEXT NOT NULL, c TEXT,
UNIQUE KEY (b(8) desc, a asc, d)) ENGINE = InnoDB;
SHOW CREATE TABLE t1;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (col1 INT, col2 INT) ENGINE = InnoDB;
ALTER TABLE t1 ADD UNIQUE KEY uidx ( col2 );
ALTER TABLE t1 ADD UNIQUE KEY uidx ( col1 ), RENAME KEY uidx TO new_uidx;
ALTER TABLE t1 ADD PRIMARY KEY ( col1 );

ALTER TABLE t1 ALTER COLUMN col1 DROP DEFAULT;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 
CREATE TABLE t1 (col1 INT, col4 TEXT) ENGINE = InnoDB ROW_FORMAT = COMPACT;
ALTER TABLE t1 ADD KEY idx ( col1 ), ADD FULLTEXT KEY ftidx ( col4 );
ALTER TABLE t1 DROP KEY ftidx;
TRUNCATE TABLE t1;
DROP TABLE t1;


--source include/rpl/set_gtid_mode_on.inc

--echo End of 6.0 tests
--#
-- source: suite/innodb/t/innodb_mysql_rbk.test:7
CREATE TABLE t1(a INT, b INT NOT NULL, PRIMARY KEY (a)) ENGINE=innodb
DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb_mysql_rbk.test:9
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7);
--#
-- source: suite/innodb/t/innodb_mysql_rbk.test:15
SELECT * FROM t1 WHERE b=3 LIMIT 1 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_mysql_rbk.test:19
UPDATE t1 SET b=b+12 WHERE a > 2 ORDER BY a;
--#
-- source: suite/innodb/t/innodb_mysql_rbk.test:28
UPDATE t1 SET b=10 WHERE a > 1 ORDER BY a;
--#
-- source: suite/innodb/t/innodb_mysql_rbk.test:29
SELECT * FROM t1 WHERE b = 10;
--#
-- source: suite/innodb/t/innodb_open_file_hang.test:7
SELECT @@innodb_thread_concurrency, @@innodb_open_files;
--#
-- source: suite/innodb/t/innodb_open_file_hang.test:33
CREATE TEMPORARY TABLE t1(id INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_open_file_hang.test:63
CREATE TABLE connections_done(id INT PRIMARY KEY);
--#
-- source: suite/innodb/t/innodb_open_file_hang.test:75
DROP TABLE connections_done;
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:15
SET @start_global_value = @@GLOBAL.innodb_open_files;
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:19
SHOW STATUS LIKE 'SYSTEM_VARIABLES_ADMIN';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:21
SELECT * FROM performance_schema.global_status WHERE variable_name like 'SYSTEM_VARIABLES_ADMIN';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:24
SELECT @@innodb_open_files;
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:29
CREATE USER 'user1'@'localhost' IDENTIFIED BY '123';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:32
GRANT SUPER ON *.* to 'user1'@'localhost';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:38
SHOW GRANTS FOR 'user1'@'localhost';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:44
SELECT @@innodb_open_files ;
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:47
SELECT innodb_set_open_files_limit(10);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:65
GRANT SYSTEM_VARIABLES_ADMIN ON *.* to 'user1'@'localhost';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:80
SELECT innodb_set_open_files_limit(2147483647);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:116
SELECT innodb_set_open_files_limit(4000);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:134
GRANT CREATE, SELECT, UPDATE, DELETE ON *.* TO 'user1'@'localhost';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:150
SELECT innodb_set_open_files_limit(6000);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:162
SELECT innodb_set_open_files_limit(@start_global_value);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:163
SELECT @@GLOBAL.innodb_open_files;
--#
-- source: suite/innodb/t/innodb_page_size_func.test:281
call mtr.add_suppression("Ignoring ib_4096_0.dblwr - page size doesn't match");
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:55
SELECT @@innodb_page_size;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:57
SELECT @@Innodb_file_per_table;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:62
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT= COMPACT charset latin1;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:76
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT= DYNAMIC;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:93
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT=COMPRESSED charset latin1;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:108
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:122
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT=FIXED charset latin1;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:140
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT=COMPACT charset latin1;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:157
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ROW_FORMAT=DYNAMIC charset latin1;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:242
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255), col65  CHAR(255))
ENGINE = innodb ;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:256
CREATE TABLE tab5(col1 CHAR (255), col2 CHAR (255), col3 CHAR(255),col4 CHAR(255), col5 CHAR(255),
col6   CHAR(255), col7 CHAR(255),  col8 CHAR(255), col9 CHAR(255),col10 CHAR(255), col11  CHAR(255),
col12 CHAR(255), col13 CHAR(255),col14 CHAR(255),col15 CHAR(255),col16  CHAR(255), col17 CHAR(255),
col18 CHAR(255),col19 CHAR(255),col20 CHAR(255),col21 CHAR(255),col22  CHAR(255), col23 CHAR(255),
col24 CHAR(255),col25 CHAR(255),col26 CHAR(255),col27 CHAR(255),col28  CHAR(255), col29 CHAR(255),
col30 CHAR(255),col31 CHAR(255),col32 CHAR(255),col33 CHAR(255),col34  CHAR(255), col35 CHAR(255),
col36 CHAR(255),col37 CHAR(255),col38 CHAR(255),col39 CHAR(255),col40  CHAR(255), col41 CHAR(255),
col42 CHAR(255),col43 CHAR(255),col44 CHAR(255),col45 CHAR(255),col46  CHAR(255), col47 CHAR(255),
col48 CHAR(255),col49 CHAR(255),col50 CHAR(255),col51 CHAR(255),col52  CHAR(255), col53 CHAR(255),
col54 CHAR(255),col55 CHAR(255),col56 CHAR(255),col57 CHAR(255),col58  CHAR(255), col59 CHAR(255),
col60 CHAR(255),col61 CHAR(255),col62 CHAR(255),col63 CHAR(255),col64  CHAR(255)) ENGINE = innodb ;
--#
-- source: suite/innodb/t/innodb_pagesize_max_recordsize.test:277
call mtr.add_suppression("Ignoring ib_.*_0.dblwr - page size doesn't match");
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:8
CREATE TABLE t1(
f1 INT DEFAULT NULL,
f2 CHAR(2) GENERATED ALWAYS AS ('11') VIRTUAL,
f3 INT,
UNIQUE KEY(f1),
UNIQUE KEY(f3,f1),
KEY(f2,f1),
key(f1,f2(1))
)ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:18
REPLACE INTO t1(f3) VALUES (1),(1);
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:24
CREATE TABLE t1(
f1 VARCHAR(100),
f2 char(2),
KEY(f1,f2),
KEY(f1(5)))ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:30
REPLACE INTO t1(f2) VALUES (1),(1);
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:32
ALTER TABLE t1 ADD INDEX(f2,f1);
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:39
CREATE TABLE t1(
f1 VARCHAR(100),
f2 char(2),
KEY(f1(5),f2),
KEY(f1(10)))ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_prefix_index_check.test:54
CREATE TABLE t1(
f1 VARCHAR(100),
f2 char(2),
KEY(f1(5),f2),
KEY(f1))ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:18
CREATE TABLE worklog5743 (
col_1_text TEXT(4000) , col_2_text TEXT(4000) ,
PRIMARY KEY (col_1_text(3072))
) charset latin1 ROW_FORMAT=DYNAMIC, engine = innodb;
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:22
INSERT INTO worklog5743 VALUES(REPEAT("a", 3500) , REPEAT("o", 3500));
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:23
SELECT col_1_text = REPEAT("a", 3500) , col_2_text  = REPEAT("o", 3500) FROM
worklog5743;
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:36
INSERT INTO worklog5743 VALUES(REPEAT("b", 3500) , REPEAT("o", 3500));
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:65
DELETE FROM worklog5743 WHERE col_1_text = REPEAT("b", 3500);
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:85
UPDATE worklog5743 SET col_1_text = REPEAT("b", 3500) WHERE col_1_text = REPEAT("a", 3500);
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:86
SELECT col_1_text = REPEAT("b", 3500) , col_2_text = REPEAT("o", 3500) FROM
worklog5743;
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:105
create table t1(f1 varchar(3800) binary not null, key(f1))
  character set utf8mb3 COLLATE utf8mb3_general_ci row_format=dynamic;
--#
-- source: suite/innodb/t/innodb_prefix_index_restart_server.test:107
insert into t1 values('aaa');
--#
-- source: suite/innodb/t/innodb_read_only-1.test:19
Failed to compress the gtid_executed table
;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:34
CREATE DATABASE testdb_wl6445;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:44
USE testdb_wl6445;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:45
CREATE TABLE t1 ( i int PRIMARY KEY , j blob) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:47
INSERT INTO t1 VALUES (1,repeat('a',200)),(2,repeat('b',200)),(3,repeat('c',200));
--#
-- source: suite/innodb/t/innodb_read_only-1.test:48
SELECT i,LEFT(j,20) FROM t1 ORDER BY i;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:51
CREATE USER 'test1'@'localhost' IDENTIFIED BY '123';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:52
GRANT ALL ON testdb_wl6445.* TO 'test1'@'localhost';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:54
CREATE USER 'test2'@'localhost' IDENTIFIED BY '123';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:55
GRANT ALL ON *.* TO 'test2'@'localhost';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:61
INSERT INTO otherlocation VALUES (1),(2),(3);
--#
-- source: suite/innodb/t/innodb_read_only-1.test:62
SELECT * FROM otherlocation ORDER BY id;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:75
INSERT INTO t1 VALUES (11,repeat('a',200)),(12,repeat('b',200)),(13,repeat('c',200));
--#
-- source: suite/innodb/t/innodb_read_only-1.test:80
CREATE USER 'test3'@'localhost' IDENTIFIED BY '123';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:90
CREATE TABLE t2 ( i int ,j blob) ENGINE = Innodb;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:92
UPDATE t1 SET i = i+1;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:106
CREATE TABLE t2 ( i int , j blob) ENGINE = Innodb;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:153
DROP USER 'test1'@'localhost';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:154
DROP USER 'test2'@'localhost';
--#
-- source: suite/innodb/t/innodb_read_only-1.test:155
DROP DATABASE testdb_wl6445;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:169
INSERT INTO t1 VALUES (1,repeat('a',4000)),(2,repeat('b',4000)),(3,repeat('c',4000));
--#
-- source: suite/innodb/t/innodb_read_only-1.test:189
SAVEPOINT B;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:190
ROLLBACK TO A;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:195
SELECT COUNT(*) FROM testdb_wl6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:204
INSERT INTO t1 VALUES (211,repeat('a',200)),(212,repeat('b',200)),(213,repeat('c',200));
--#
-- source: suite/innodb/t/innodb_read_only-1.test:205
SELECT i,LEFT(j,20) FROM t1 WHERE i%10=0 ORDER BY i;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:222
UPDATE testdb_wl6445.t1 SET i = i + 1;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:224
DELETE FROM testdb_wl6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:342
CREATE TABLE t2 ( t2_i int PRIMARY KEY , t2_j blob) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:343
CREATE TABLE t3 ( i int PRIMARY KEY , j VARCHAR(20)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:350
INSERT INTO testdb_wl6445.t4 VALUES (1),(2),(3),(4),(5),(6);
--#
-- source: suite/innodb/t/innodb_read_only-1.test:351
SELECT * FROM testdb_wl6445.t4 ORDER BY val;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:38
DROP DATABASE IF EXISTS testdb_wl6445;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:54
CREATE TABLE t1 ( i int PRIMARY KEY , j blob, KEY k1(j(10)), KEY k2(j(20))) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:129
CREATE TABLE t2 ( i int PRIMARY KEY , j blob, KEY k1(j(10)), KEY k2(j(20))) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:130
INSERT INTO t2 VALUES (1,repeat('a',200)),(2,repeat('b',200)),(3,repeat('c',200));
--#
-- source: suite/innodb/t/innodb_read_only-2.test:131
SELECT i,LEFT(j,20) FROM t2 ORDER BY i;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:133
UPDATE t2 SET i = i + 10;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:150
SELECT i FROM t2 ORDER BY i;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:161
CREATE TABLE t3 ( i int , j blob) ENGINE = Innodb;
--#
-- source: suite/innodb/t/innodb_read_only-2.test:169
FLUSH TABLES t1,t2;
--#
-- source: suite/innodb/t/innodb_read_only.test:11
CREATE DATABASE WL6445;
--#
-- source: suite/innodb/t/innodb_read_only.test:13
CREATE TABLE WL6445.t1(c1 INT, c2 INT, INDEX sec_idx(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only.test:14
INSERT INTO WL6445.t1 VALUES(0,0),(1,1),(2,2);
--#
-- source: suite/innodb/t/innodb_read_only.test:16
SHOW CREATE TABLE WL6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only.test:22
SELECT COUNT(*) FROM WL6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only.test:25
INSERT INTO WL6445.t1 VALUES(3,3);
--#
-- source: suite/innodb/t/innodb_read_only.test:28
INSERT INTO WL6445.t1 SELECT * FROM WL6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only.test:31
REPLACE INTO WL6445.t1 VALUES(1,1);
--#
-- source: suite/innodb/t/innodb_read_only.test:34
UPDATE WL6445.t1 SET c1 = c1 + 100;
--#
-- source: suite/innodb/t/innodb_read_only.test:37
DELETE FROM WL6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only.test:41
ALTER TABLE WL6445.t1 ADD COLUMN c2 INT;
--#
-- source: suite/innodb/t/innodb_read_only.test:44
ALTER TABLE WL6445.t1 ADD UNIQUE INDEX(c1);
--#
-- source: suite/innodb/t/innodb_read_only.test:47
ALTER TABLE WL6445.t1 DROP INDEX sec_idx;
--#
-- source: suite/innodb/t/innodb_read_only.test:51
DROP TABLE WL6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only.test:54
TRUNCATE TABLE WL6445.t1;
--#
-- source: suite/innodb/t/innodb_read_only.test:58
RENAME TABLE WL6445.t1 TO WL6444.t2;
--#
-- source: suite/innodb/t/innodb_read_only.test:62
DROP DATABASE WL6445;
--#
-- source: suite/innodb/t/innodb_redo_debug_6.test:61
call mtr.add_suppression("Database page corruption or a failed file read of page");
--#
-- source: suite/innodb/t/innodb_rename_index.test:6
CREATE TABLE t (
	a INT,
	b INT,
	c INT,
	d INT,
	e INT,
	f INT,
	PRIMARY KEY (a),
	INDEX i1 (b),
	INDEX i2 (c),
	INDEX i3 (d),
	INDEX i4 (e)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_rename_index.test:26
SELECT
t.name AS table_name,
i.name AS index_name,
f.name AS column_name
FROM
information_schema.innodb_tables t,
information_schema.innodb_indexes i,
information_schema.innodb_fields f
WHERE
t.name LIKE '%/t' AND
t.table_id = i.table_id AND
i.index_id = f.index_id
ORDER BY 1, 2, 3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:41
SELECT index_name, stat_description
FROM mysql.innodb_index_stats
WHERE table_name = 't' AND stat_name LIKE 'n_diff%'
ORDER BY 1, 2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:55
ALTER TABLE t RENAME INDEX i1 TO GEN_CLUST_INDEX;
--#
-- source: suite/innodb/t/innodb_rename_index.test:71
ALTER TABLE t RENAME INDEX i1 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:73
ALTER TABLE t RENAME INDEX aa TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:78
ALTER TABLE t ADD INDEX i4(f), DROP INDEX i4, RENAME INDEX i4 TO i4;
--#
-- source: suite/innodb/t/innodb_rename_index.test:82
ALTER TABLE t ADD INDEX aa(f), DROP INDEX aa, RENAME INDEX i2 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:84
ALTER TABLE t ADD INDEX aa(f), DROP INDEX aa, RENAME INDEX bb TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:86
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i1, RENAME INDEX bb TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:89
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i1, RENAME INDEX i2 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:101
ALTER TABLE t ADD INDEX aa(f), DROP INDEX bb, RENAME INDEX cc TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:103
ALTER TABLE t ADD INDEX aa(f), DROP INDEX bb, RENAME INDEX i3 TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:105
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX cc TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:109
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX i3 TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:121
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i1, RENAME INDEX aa TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:123
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX i1 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:125
ALTER TABLE t ADD INDEX i1(f), DROP INDEX bb, RENAME INDEX i1 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:127
ALTER TABLE t ADD INDEX aa(f), DROP INDEX bb, RENAME INDEX aa TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:132
ALTER TABLE t ADD INDEX i2(f), DROP INDEX i1, RENAME INDEX i1 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:134
ALTER TABLE t ADD INDEX bb(f), DROP INDEX i1, RENAME INDEX i1 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:136
ALTER TABLE t ADD INDEX i2(f), DROP INDEX aa, RENAME INDEX aa TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:138
ALTER TABLE t ADD INDEX bb(f), DROP INDEX aa, RENAME INDEX aa TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:146
ALTER TABLE t ADD INDEX aa(f), RENAME INDEX aa TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:148
ALTER TABLE t ADD INDEX aa(f), RENAME INDEX bb TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:150
ALTER TABLE t ADD INDEX aa(f), RENAME INDEX i2 TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:154
ALTER TABLE t ADD INDEX i1(f), RENAME INDEX i1 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:166
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX i2 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:168
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX i2 TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:170
ALTER TABLE t ADD INDEX i1(f), DROP INDEX bb, RENAME INDEX bb TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:172
ALTER TABLE t ADD INDEX aa(f), DROP INDEX bb, RENAME INDEX bb TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:177
ALTER TABLE t ADD INDEX i3(f), DROP INDEX i1, RENAME INDEX i2 TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:179
ALTER TABLE t ADD INDEX i3(f), DROP INDEX aa, RENAME INDEX i2 TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:181
ALTER TABLE t ADD INDEX i3(f), DROP INDEX i1, RENAME INDEX bb TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:183
ALTER TABLE t ADD INDEX i3(f), DROP INDEX aa, RENAME INDEX bb TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:186
ALTER TABLE t ADD INDEX cc(f), DROP INDEX i1, RENAME INDEX i2 TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:188
ALTER TABLE t ADD INDEX cc(f), DROP INDEX aa, RENAME INDEX i2 TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:190
ALTER TABLE t ADD INDEX cc(f), DROP INDEX i1, RENAME INDEX bb TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:192
ALTER TABLE t ADD INDEX cc(f), DROP INDEX aa, RENAME INDEX bb TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:200
ALTER TABLE t DROP INDEX i1, RENAME INDEX i1 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:203
ALTER TABLE t DROP INDEX aa, RENAME INDEX i2 TO aa;
--#
-- source: suite/innodb/t/innodb_rename_index.test:205
ALTER TABLE t DROP INDEX aa, RENAME INDEX aa TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:209
ALTER TABLE t DROP INDEX i1, RENAME INDEX i4 TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:221
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i3, RENAME INDEX i3 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:223
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i3, RENAME INDEX i3 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:225
ALTER TABLE t ADD INDEX i1(f), DROP INDEX cc, RENAME INDEX cc TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:227
ALTER TABLE t ADD INDEX i1(f), DROP INDEX cc, RENAME INDEX cc TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:229
ALTER TABLE t ADD INDEX aa(f), DROP INDEX cc, RENAME INDEX cc TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:231
ALTER TABLE t ADD INDEX aa(f), DROP INDEX cc, RENAME INDEX cc TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:236
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i1, RENAME INDEX i1 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:238
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i1, RENAME INDEX i1 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:242
ALTER TABLE t ADD INDEX aa(f), DROP INDEX aa, RENAME INDEX aa TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:249
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX cc TO i4;
--#
-- source: suite/innodb/t/innodb_rename_index.test:251
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX cc TO dd;
--#
-- source: suite/innodb/t/innodb_rename_index.test:253
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX cc TO i4;
--#
-- source: suite/innodb/t/innodb_rename_index.test:255
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX cc TO dd;
--#
-- source: suite/innodb/t/innodb_rename_index.test:259
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX i3 TO i4;
--#
-- source: suite/innodb/t/innodb_rename_index.test:262
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX i3 TO dd;
--#
-- source: suite/innodb/t/innodb_rename_index.test:265
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX i3 TO i4;
--#
-- source: suite/innodb/t/innodb_rename_index.test:268
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX i3 TO dd;
--#
-- source: suite/innodb/t/innodb_rename_index.test:280
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i2, RENAME INDEX i1 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:290
ALTER TABLE t ADD INDEX i1(f), DROP INDEX bb, RENAME INDEX i1 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:292
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i2, RENAME INDEX aa TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:294
ALTER TABLE t ADD INDEX aa(f), DROP INDEX bb, RENAME INDEX aa TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:299
ALTER TABLE t ADD INDEX i1(f), DROP INDEX cc, RENAME INDEX i2 TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:301
ALTER TABLE t ADD INDEX aa(f), DROP INDEX cc, RENAME INDEX i2 TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:303
ALTER TABLE t ADD INDEX i1(f), DROP INDEX cc, RENAME INDEX bb TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:305
ALTER TABLE t ADD INDEX aa(f), DROP INDEX cc, RENAME INDEX bb TO cc;
--#
-- source: suite/innodb/t/innodb_rename_index.test:307
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i3, RENAME INDEX bb TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:309
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i3, RENAME INDEX bb TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:313
ALTER TABLE t ADD INDEX i1(f), DROP INDEX i3, RENAME INDEX i2 TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:316
ALTER TABLE t ADD INDEX aa(f), DROP INDEX i3, RENAME INDEX i2 TO i3;
--#
-- source: suite/innodb/t/innodb_rename_index.test:328
ALTER TABLE t ADD INDEX cc(f), DROP INDEX i1, RENAME INDEX cc TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:330
ALTER TABLE t ADD INDEX cc(f), DROP INDEX aa, RENAME INDEX cc TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:332
ALTER TABLE t ADD INDEX cc(f), DROP INDEX aa, RENAME INDEX cc TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:334
ALTER TABLE t ADD INDEX cc(f), DROP INDEX i1, RENAME INDEX cc TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:337
ALTER TABLE t ADD INDEX i3(f), DROP INDEX i1, RENAME INDEX i3 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:339
ALTER TABLE t ADD INDEX i3(f), DROP INDEX aa, RENAME INDEX i3 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:341
ALTER TABLE t ADD INDEX i3(f), DROP INDEX aa, RENAME INDEX i3 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:344
ALTER TABLE t ADD INDEX i3(f), DROP INDEX i1, RENAME INDEX i3 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:356
ALTER TABLE t ADD INDEX cc(f), DROP INDEX cc, RENAME INDEX i1 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:358
ALTER TABLE t ADD INDEX cc(f), DROP INDEX cc, RENAME INDEX i1 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:360
ALTER TABLE t ADD INDEX cc(f), DROP INDEX cc, RENAME INDEX aa TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:362
ALTER TABLE t ADD INDEX cc(f), DROP INDEX cc, RENAME INDEX aa TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:364
ALTER TABLE t ADD INDEX i3(f), DROP INDEX cc, RENAME INDEX aa TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:366
ALTER TABLE t ADD INDEX i3(f), DROP INDEX cc, RENAME INDEX aa TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:369
ALTER TABLE t ADD INDEX i3(f), DROP INDEX i3, RENAME INDEX i1 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:372
ALTER TABLE t ADD INDEX i3(f), DROP INDEX i3, RENAME INDEX i1 TO bb;
--#
-- source: suite/innodb/t/innodb_rename_index.test:383
ALTER TABLE t RENAME INDEX i1 TO x;
--#
-- source: suite/innodb/t/innodb_rename_index.test:393
ALTER TABLE t RENAME INDEX i1 TO i2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:396
ALTER TABLE t RENAME INDEX foo TO i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:401
ALTER TABLE t ADD INDEX i9 (f), RENAME INDEX i1 TO i8;
--#
-- source: suite/innodb/t/innodb_rename_index.test:411
ALTER TABLE t ADD INDEX i1 (f), RENAME INDEX i1 TO i9;
--#
-- source: suite/innodb/t/innodb_rename_index.test:421
ALTER TABLE t ADD INDEX foo (f), RENAME INDEX i1 TO foo;
--#
-- source: suite/innodb/t/innodb_rename_index.test:426
ALTER TABLE t ADD INDEX i1 (f), RENAME INDEX i1 TO foo, DROP INDEX i1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:429
ALTER TABLE t ADD INDEX i1 (f), RENAME INDEX i1 TO foo, DROP INDEX foo;
--#
-- source: suite/innodb/t/innodb_rename_index.test:434
ALTER TABLE t ADD INDEX foo (f), RENAME INDEX foo TO bar, DROP INDEX foo;
--#
-- source: suite/innodb/t/innodb_rename_index.test:439
ALTER TABLE t RENAME INDEX i1 TO x, RENAME INDEX i2 TO x;
--#
-- source: suite/innodb/t/innodb_rename_index.test:442
ALTER TABLE t RENAME INDEX i1 TO x, RENAME INDEX i1 TO y;
--#
-- source: suite/innodb/t/innodb_rename_index.test:445
ALTER TABLE t RENAME INDEX i1 TO x, RENAME INDEX i1 TO x;
--#
-- source: suite/innodb/t/innodb_rename_index.test:456
CREATE TABLE t (
	c1 INT NOT NULL,
	c2 INT NOT NULL,
	c3 INT,
	c4 INT,
	PRIMARY KEY (c1),
	INDEX i1 (c3),
	INDEX i2 (c4)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_rename_index.test:466
INSERT INTO t SET c1=1, c2=2;
--#
-- source: suite/innodb/t/innodb_rename_index.test:469
ALTER TABLE t DROP PRIMARY KEY, ADD PRIMARY KEY (c2), RENAME INDEX i1 TO x;
--#
-- source: suite/innodb/t/innodb_rename_index.test:477
ALTER TABLE t RENAME INDEX i2 TO y, ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/innodb_rename_index.test:488
CREATE TABLE t (
	c1 INT NOT NULL,
	c2 INT,
	c3 INT,
	INDEX i1 (c2),
	INDEX i2 (c3)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_rename_index.test:496
INSERT INTO t SET c1=1;
--#
-- source: suite/innodb/t/innodb_rename_index.test:499
ALTER TABLE t ADD PRIMARY KEY (c1), RENAME INDEX i1 TO x;
--#
-- source: suite/innodb/t/innodb_rename_index.test:509
CREATE TABLE t (a INT, INDEX iiiii (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_rename_index.test:510
INSERT INTO t SET a=NULL;
--#
-- source: suite/innodb/t/innodb_rename_index.test:512
ALTER TABLE t RENAME INDEX iiiii TO i;
--#
-- source: suite/innodb/t/innodb_rename_index.test:513
ALTER TABLE t RENAME INDEX i TO iiiii;
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:6
call mtr.add_suppression("Cannot calculate statistics for table `test`\.`t` because the \.ibd file is missing");
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:7
call mtr.add_suppression("Cannot find index i1 in InnoDB index dictionary");
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:8
call mtr.add_suppression("Build InnoDB index translation table");
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:9
call mtr.add_suppression("Table test/t contains 0 indexes inside InnoDB, which is different from the number of indexes 1 defined in MySQL");
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:10
call mtr.add_suppression("Innodb could not find key no 0 with name i1 from dict cache for table test/t");
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:11
call mtr.add_suppression("Table test/t contains fewer indexes inside InnoDB than are defined in the MySQL .frm file");
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:14
CREATE TABLE t (c1 INT, c2 INT, KEY i2 (c2)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:16
SET DEBUG='+d,ib_rename_index_fail1';
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:18
ALTER TABLE t RENAME INDEX i2 to x, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:19
SET DEBUG='-d,ib_rename_index_fail1';
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:21
SET DEBUG='+d,ib_rename_index_fail2';
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:22
ALTER TABLE t RENAME INDEX i2 to x, ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:23
SET DEBUG='-d,ib_rename_index_fail2';
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:29
SET DEBUG='+d,ib_rename_index_fail3';
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:30
ALTER TABLE t RENAME INDEX x to y, ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:31
SET DEBUG='-d,ib_rename_index_fail3';
--#
-- source: suite/innodb/t/innodb_replace.test:19
SET DEBUG_SYNC='write_row_noreplace SIGNAL insert1 WAIT_FOR select1';
--#
-- source: suite/innodb/t/innodb_replace.test:21
INSERT INTO t1 VALUES(3,2);
--#
-- source: suite/innodb/t/innodb_replace.test:24
SET DEBUG_SYNC='now WAIT_FOR insert1';
--#
-- source: suite/innodb/t/innodb_replace.test:26
SELECT * FROM t1 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:27
SET DEBUG_SYNC='lock_wait_will_wait SIGNAL default_will_wait';
--#
-- source: suite/innodb/t/innodb_replace.test:34
SET DEBUG_SYNC='now WAIT_FOR default_will_wait';
--#
-- source: suite/innodb/t/innodb_replace.test:35
SET DEBUG_SYNC='now SIGNAL select1';
--#
-- source: suite/innodb/t/innodb_replace.test:44
INSERT INTO t1 VALUES(3,3) ON DUPLICATE KEY UPDATE b=b+10;
--#
-- source: suite/innodb/t/innodb_replace.test:51
SET DEBUG_SYNC='write_row_replace SIGNAL insert2 WAIT_FOR select2';
--#
-- source: suite/innodb/t/innodb_replace.test:53
REPLACE INTO t1 VALUES(3,4);
--#
-- source: suite/innodb/t/innodb_replace.test:56
SET DEBUG_SYNC='now WAIT_FOR insert2';
--#
-- source: suite/innodb/t/innodb_replace.test:65
SET DEBUG_SYNC='now SIGNAL select2';
--#
-- source: suite/innodb/t/innodb_replace.test:70
SET DEBUG_SYNC='write_row_replace SIGNAL insert3 WAIT_FOR select3';
--#
-- source: suite/innodb/t/innodb_replace.test:72
INSERT INTO t1 VALUES(3,5) ON DUPLICATE KEY UPDATE b=b+20;
--#
-- source: suite/innodb/t/innodb_replace.test:76
SET DEBUG_SYNC='now WAIT_FOR insert3';
--#
-- source: suite/innodb/t/innodb_replace.test:79
SELECT b FROM t1 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:84
SET DEBUG_SYNC='now SIGNAL select3';
--#
-- source: suite/innodb/t/innodb_replace.test:91
SET DEBUG_SYNC='write_row_noreplace SIGNAL insert4 WAIT_FOR select4';
--#
-- source: suite/innodb/t/innodb_replace.test:96
SET DEBUG_SYNC='now WAIT_FOR insert4';
--#
-- source: suite/innodb/t/innodb_replace.test:98
SELECT b FROM t1 WHERE a=3 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:102
SELECT b FROM t1 WHERE a=3 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_replace.test:107
SET DEBUG_SYNC='now SIGNAL select4';
--#
-- source: suite/innodb/t/innodb_replace.test:115
SET DEBUG_SYNC='write_row_noreplace SIGNAL insert5 WAIT_FOR select5';
--#
-- source: suite/innodb/t/innodb_replace.test:120
SET DEBUG_SYNC='now WAIT_FOR insert5';
--#
-- source: suite/innodb/t/innodb_replace.test:123
SELECT * FROM t1 WHERE a=3 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:127
SELECT * FROM t1 WHERE a=3 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_replace.test:132
SET DEBUG_SYNC='now SIGNAL select5';
--#
-- source: suite/innodb/t/innodb_replace.test:140
SET DEBUG_SYNC='write_row_replace SIGNAL insert6 WAIT_FOR select6';
--#
-- source: suite/innodb/t/innodb_replace.test:145
SET DEBUG_SYNC='now WAIT_FOR insert6';
--#
-- source: suite/innodb/t/innodb_replace.test:150
SELECT a,b FROM t1 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:155
SET DEBUG_SYNC='now SIGNAL select6';
--#
-- source: suite/innodb/t/innodb_replace.test:172
CREATE TEMPORARY TABLE t1 (a INT, b CHAR(10), d VARCHAR(100), c INT, UNIQUE INDEX(a), UNIQUE INDEX(b), UNIQUE INDEX(d)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_replace.test:174
INSERT INTO t1 VALUES(2, 'abcde', 'qwerty', 200);
--#
-- source: suite/innodb/t/innodb_replace.test:176
REPLACE INTO t1 VALUES(2, 'QWERTY', 'ZXCVBB', 300);
--#
-- source: suite/innodb/t/innodb_replace.test:201
SET DEBUG_SYNC = 'ib_after_row_insert WAIT_FOR go_ahead';
--#
-- source: suite/innodb/t/innodb_replace.test:207
INSERT INTO t1 VALUES(70, 80);
--#
-- source: suite/innodb/t/innodb_replace.test:208
SET DEBUG_SYNC= 'now SIGNAL go_ahead';
--#
-- source: suite/innodb/t/innodb_row_log_read.test:10
SET @old_innodb_online_alter_log_max_size := @@innodb_online_alter_log_max_size;
--#
-- source: suite/innodb/t/innodb_row_log_read.test:11
SET @old_max_allowed_packet := @@max_allowed_packet;
--#
-- source: suite/innodb/t/innodb_row_log_read.test:15
create table t1(d1 longblob);
--#
-- source: suite/innodb/t/innodb_row_log_read.test:18
insert into t1(d1) values (repeat(UNHEX('000f'), 1022*1022*88));
--#
-- source: suite/innodb/t/innodb_row_log_read.test:19
SET DEBUG_SYNC= 'alter_table_inplace_after_lock_downgrade SIGNAL proceed_insert WAIT_FOR proceed_alter';
--#
-- source: suite/innodb/t/innodb_row_log_read.test:23
SET DEBUG_SYNC= 'now WAIT_FOR proceed_insert';
--#
-- source: suite/innodb/t/innodb_row_log_read.test:29
insert into t1(d1) values (repeat(UNHEX('000f'), 1022*3));
--#
-- source: suite/innodb/t/innodb_row_log_read.test:33
SET DEBUG_SYNC= 'now SIGNAL proceed_alter';
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:26
SELECT innodb_set_open_files_limit(1.1);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:28
SELECT innodb_set_open_files_limit(1e1);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:30
SELECT innodb_set_open_files_limit('AUTO');
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:32
SELECT innodb_set_open_files_limit();
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:34
SELECT innodb_set_open_files_limit(1, 2);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:36
SELECT innodb_set_open_files_limit(1, 2, 3, 4);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:38
SELECT innodb_set_open_files_limit(NULL);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:40
select @@global.innodb_open_files;
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:47
SELECT innodb_set_open_files_limit(-3);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:49
SELECT innodb_set_open_files_limit(1);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:51
SELECT innodb_set_open_files_limit(3);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:53
SELECT innodb_set_open_files_limit(9);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:59
SELECT innodb_set_open_files_limit(2147483648);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:61
SELECT innodb_set_open_files_limit(12342147483647);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:70
SELECT innodb_set_open_files_limit(14);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:74
SELECT innodb_set_open_files_limit(15);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit.test:83
SELECT innodb_set_open_files_limit(150);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit_concurrent.test:25
SET DEBUG_SYNC='fil_open_files_desired_limit_set SIGNAL started WAIT_FOR proceed';
--#
-- source: suite/innodb/t/innodb_set_open_files_limit_concurrent.test:29
SET DEBUG_SYNC= 'now WAIT_FOR started';
--#
-- source: suite/innodb/t/innodb_set_open_files_limit_concurrent.test:31
SELECT innodb_set_open_files_limit(250);
--#
-- source: suite/innodb/t/innodb_set_open_files_limit_concurrent.test:32
SET DEBUG_SYNC= 'now SIGNAL proceed';
--#
-- source: suite/innodb/t/innodb_stats.test:9
DROP TABLE IF EXISTS test_innodb_stats;
--#
-- source: suite/innodb/t/innodb_stats.test:11
CREATE TABLE test_innodb_stats (
	a INT,
	KEY a_key (a)
) ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats.test:60
DROP TABLE test_innodb_stats;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc.test:12
CREATE TABLE autorecalc (a INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc.test:18
INSERT INTO autorecalc VALUES (1);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc.test:19
INSERT INTO autorecalc VALUES (2);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc.test:36
DELETE FROM autorecalc;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc.test:46
DROP TABLE autorecalc;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:13
CREATE TABLE arddl (a INT, b INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:15
INSERT INTO arddl VALUES (1, 10);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:16
INSERT INTO arddl VALUES (2, 10);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:18
ALTER TABLE arddl ADD INDEX (b);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:31
DROP TABLE arddl;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:35
CREATE TABLE arddl (a INT, b INT, PRIMARY KEY (a), KEY (b)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:37
INSERT INTO arddl VALUES (3, 10);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:38
INSERT INTO arddl VALUES (4, 10);
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_ddl.test:40
ALTER TABLE arddl DROP INDEX b;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_on_nonexistent.test:13
CREATE TABLE t (a INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_on_nonexistent.test:22
DELETE FROM mysql.innodb_index_stats WHERE table_name = 't';
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_on_nonexistent.test:23
DELETE FROM mysql.innodb_table_stats WHERE table_name = 't';
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_on_nonexistent.test:38
CREATE TABLE t (a INT, PRIMARY KEY (a)) ENGINE=INNODB STATS_AUTO_RECALC=1;
--#
-- source: suite/innodb/t/innodb_stats_auto_recalc_on_nonexistent.test:63
CREATE TABLE t (a INT, PRIMARY KEY (a)) ENGINE=INNODB STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_stats_create_table.test:9
SELECT COUNT(*) FROM mysql.innodb_table_stats WHERE
database_name = 'test' AND
table_name = 'test_ps_create_table';
--#
-- source: suite/innodb/t/innodb_stats_create_table.test:15
CREATE TABLE test_ps_create_table (a INT, PRIMARY KEY (a))
ENGINE=INNODB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb_stats_create_table.test:23
DROP TABLE test_ps_create_table;
--#
-- source: suite/innodb/t/innodb_stats_create_table.test:27
CREATE TABLE test_ps_create_table (a INT, PRIMARY KEY (a))
ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_create_table.test:39
CREATE TABLE test_ps_create_table (a INT, PRIMARY KEY (a))
ENGINE=INNODB STATS_PERSISTENT=default;
--#
-- source: suite/innodb/t/innodb_stats_create_table.test:51
CREATE TABLE test_ps_create_table (a INT, PRIMARY KEY (a))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats_del_mark.test:11
CREATE TABLE t1 (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
		 val INT UNSIGNED NOT NULL,
		 INDEX (val)) ENGINE=INNODB
		 STATS_PERSISTENT=1,STATS_AUTO_RECALC=1;
--#
-- source: suite/innodb/t/innodb_stats_del_mark.test:17
INSERT INTO t1 (val) VALUES (4);
--#
-- source: suite/innodb/t/innodb_stats_del_mark.test:18
INSERT INTO t1 (val) SELECT VAL from t1;
--#
-- source: suite/innodb/t/innodb_stats_del_mark.test:72
CREATE TABLE t2 (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
		 val INT UNSIGNED NOT NULL,
		 INDEX (val)) ENGINE=INNODB
		 STATS_PERSISTENT=1,STATS_AUTO_RECALC=1;
--#
-- source: suite/innodb/t/innodb_stats_del_mark.test:82
INSERT INTO t2 (val) VALUES (4);
--#
-- source: suite/innodb/t/innodb_stats_del_mark.test:83
INSERT INTO t2 (val) SELECT VAL from t2;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:9
DROP TABLE IF EXISTS innodb_stats_drop_locked;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:11
CREATE TABLE innodb_stats_drop_locked (c INT, KEY c_key (c))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:14
ANALYZE TABLE innodb_stats_drop_locked;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:21
SELECT table_name FROM mysql.innodb_table_stats
WHERE table_name='innodb_stats_drop_locked'
FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:25
SELECT table_name FROM mysql.innodb_index_stats
WHERE table_name='innodb_stats_drop_locked'
FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:33
ALTER TABLE innodb_stats_drop_locked DROP INDEX c_key;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:36
SHOW CREATE TABLE innodb_stats_drop_locked;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:38
DROP TABLE innodb_stats_drop_locked;
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:51
SELECT table_name FROM mysql.innodb_table_stats
WHERE table_name='innodb_stats_drop_locked';
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:54
SELECT table_name FROM mysql.innodb_index_stats
WHERE table_name='innodb_stats_drop_locked';
--#
-- source: suite/innodb/t/innodb_stats_drop_locked.test:60
call mtr.add_suppression("Unable to delete statistics for table test.innodb_stats_drop_locked: Lock wait timeout. They can be deleted later using DELETE FROM mysql.innodb_index_stats WHERE database_name");
--#
-- source: suite/innodb/t/innodb_stats_external_pages.test:7
CREATE TABLE bug18384390 (
	id INT AUTO_INCREMENT PRIMARY KEY,
	txt VARCHAR(10000)
) ENGINE=INNODB STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_stats_external_pages.test:12
INSERT INTO bug18384390 (txt) VALUES (REPEAT('0', 10000));
--#
-- source: suite/innodb/t/innodb_stats_external_pages.test:15
INSERT INTO bug18384390 (txt) SELECT txt FROM bug18384390;
--#
-- source: suite/innodb/t/innodb_stats_external_pages.test:23
ANALYZE TABLE bug18384390;
--#
-- source: suite/innodb/t/innodb_stats_external_pages.test:83
DROP TABLE bug18384390;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:12
CREATE TABLE test_ps_fetch
(a INT, b INT, c INT, d INT, PRIMARY KEY (a, b), INDEX idx (c, d))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:16
ANALYZE TABLE test_ps_fetch;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:18
SELECT n_rows, clustered_index_size, sum_of_other_index_sizes
FROM mysql.innodb_table_stats WHERE table_name = 'test_ps_fetch';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:21
SELECT index_name, stat_name, stat_value, sample_size, stat_description
FROM mysql.innodb_index_stats WHERE table_name = 'test_ps_fetch'
ORDER BY index_name, stat_name;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:25
SELECT index_name, seq_in_index, column_name, cardinality
FROM information_schema.statistics WHERE table_name = 'test_ps_fetch'
ORDER BY index_name, seq_in_index;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:29
SELECT
table_rows, avg_row_length, max_data_length, index_length
FROM information_schema.tables WHERE table_name = 'test_ps_fetch';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:33
UPDATE mysql.innodb_table_stats SET
n_rows = 1000,
clustered_index_size = 5
WHERE
table_name = 'test_ps_fetch';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:39
UPDATE mysql.innodb_index_stats SET
stat_value = 20
WHERE
table_name = 'test_ps_fetch' AND
index_name = 'PRIMARY' AND
stat_name = 'n_diff_pfx01';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:46
UPDATE mysql.innodb_index_stats SET
stat_value = 90
WHERE
table_name = 'test_ps_fetch' AND
index_name = 'PRIMARY' AND
stat_name = 'n_diff_pfx02';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:53
UPDATE mysql.innodb_index_stats SET
stat_value = 3
WHERE
table_name = 'test_ps_fetch' AND
index_name = 'idx' AND
stat_name = 'n_diff_pfx01';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:60
UPDATE mysql.innodb_index_stats SET
stat_value = 11
WHERE
table_name = 'test_ps_fetch' AND
index_name = 'idx' AND
stat_name = 'n_diff_pfx02';
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:70
SELECT seq_in_index, column_name, cardinality
FROM information_schema.statistics WHERE table_name = 'test_ps_fetch'
ORDER BY index_name, seq_in_index;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:78
DROP TABLE test_ps_fetch;
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:8
CREATE TABLE test_ps_fetch_nonexistent
(a INT, PRIMARY KEY (a))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:13
ANALYZE TABLE test_ps_fetch_nonexistent;
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:16
SELECT COUNT(*)
FROM mysql.innodb_table_stats WHERE table_name = 'test_ps_fetch_nonexistent';
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:20
DELETE FROM mysql.innodb_index_stats WHERE table_name = 'test_ps_fetch_nonexistent';
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:21
DELETE FROM mysql.innodb_table_stats WHERE table_name = 'test_ps_fetch_nonexistent';
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:28
SELECT seq_in_index, column_name, cardinality
FROM information_schema.statistics WHERE table_name = 'test_ps_fetch_nonexistent'
ORDER BY index_name, seq_in_index;
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:32
SELECT table_rows, avg_row_length, max_data_length, index_length
FROM information_schema.tables WHERE table_name = 'test_ps_fetch_nonexistent';
--#
-- source: suite/innodb/t/innodb_stats_fetch_nonexistent.test:35
DROP TABLE test_ps_fetch_nonexistent;
--#
-- source: suite/innodb/t/innodb_stats_long_names.test:43
DROP TABLE t_cdefgh10abcdefgh20abcdefgh30abcdefgh40abcdefgh50abcdefgh60abcd;
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:8
create table t (i int, j int, primary key(i), key(j));
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:9
create table u (i int, j int, primary key(i), key(j));
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:17
select * from u;
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:23
SET DEBUG_SYNC = 'after_open_tables SIGNAL c0 WAIT_FOR c1';
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:24
SET DEBUG_SYNC = 'innodb.after_init_check SIGNAL c2 WAIT_FOR c3';
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:28
SET DEBUG_SYNC = 'now WAIT_FOR c0';
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:30
SET DEBUG_SYNC = 'innodb.before_stats_deinit SIGNAL c1 WAIT_FOR c2 TIMEOUT 5 ';
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:35
SET DEBUG_SYNC = 'now SIGNAL c3';
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:43
SET DEBUG_SYNC ='RESET';
--#
-- source: suite/innodb/t/innodb_stats_race_condition.test:45
drop table t,u;
--#
-- source: suite/innodb/t/innodb_stats_rename_table.test:10
SELECT table_name, n_rows
FROM mysql.innodb_table_stats
WHERE table_name IN ('stats_rename_old', 'stats_rename_new');
--#
-- source: suite/innodb/t/innodb_stats_rename_table.test:14
SELECT table_name, index_name, stat_name, stat_value
FROM mysql.innodb_index_stats
WHERE table_name IN ('stats_rename_old', 'stats_rename_new');
--#
-- source: suite/innodb/t/innodb_stats_rename_table.test:18
CREATE TABLE stats_rename_old (a INT, PRIMARY KEY (a))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats_rename_table.test:30
RENAME TABLE stats_rename_old TO stats_rename_new;
--#
-- source: suite/innodb/t/innodb_stats_rename_table.test:41
DROP TABLE stats_rename_new;
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:12
CREATE TABLE stats_rename1 (a INT, PRIMARY KEY (a))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:15
INSERT INTO mysql.innodb_table_stats
SELECT
database_name,
'stats_rename2' AS table_name,
last_update,
123 AS n_rows,
clustered_index_size,
sum_of_other_index_sizes
FROM mysql.innodb_table_stats
WHERE table_name = 'stats_rename1';
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:26
INSERT INTO mysql.innodb_index_stats 
SELECT
database_name,
'stats_rename2' AS table_name,
index_name,
last_update,
stat_name,
567 AS stat_value,
sample_size,
stat_description
FROM mysql.innodb_index_stats
WHERE table_name = 'stats_rename1';
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:39
SELECT table_name, n_rows
FROM mysql.innodb_table_stats
WHERE table_name IN ('stats_rename1', 'stats_rename2');
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:43
SELECT table_name, index_name, stat_name, stat_value
FROM mysql.innodb_index_stats
WHERE table_name IN ('stats_rename1', 'stats_rename2');
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:47
RENAME TABLE stats_rename1 TO stats_rename2;
--#
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:57
DROP TABLE stats_rename2;
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:28
ANALYZE TABLE test_ps_sample_pages_used;
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:31
SELECT stat_name, stat_value FROM mysql.innodb_index_stats
WHERE table_name='test_ps_sample_pages_used' AND stat_name='n_leaf_pages';
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:37
SELECT sample_size FROM mysql.innodb_index_stats
WHERE table_name='test_ps_sample_pages_used' AND stat_name='n_diff_pfx01';
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:40
ALTER TABLE test_ps_sample_pages_used STATS_SAMPLE_PAGES=14;
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:49
DROP TABLE test_ps_sample_pages_used;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:8
call mtr.add_suppression("Warning: set address range perms");
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:13
CREATE TABLE test_ps_auto_recalc (a INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:15
SHOW CREATE TABLE test_ps_auto_recalc;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:16
SELECT create_options FROM information_schema.tables
WHERE table_name='test_ps_auto_recalc';
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:19
ALTER TABLE test_ps_auto_recalc STATS_AUTO_RECALC=1;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:28
DROP TABLE test_ps_auto_recalc;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:32
CREATE TABLE test_ps_auto_recalc (a INT, PRIMARY KEY (a)) ENGINE=INNODB
STATS_AUTO_RECALC=default;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:43
CREATE TABLE test_ps_auto_recalc (a INT, PRIMARY KEY (a)) ENGINE=INNODB
STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:66
CREATE TABLE test_ps_auto_recalc (a INT, PRIMARY KEY (a)) ENGINE=INNODB
STATS_AUTO_RECALC=1;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:76
ALTER TABLE test_ps_auto_recalc STATS_AUTO_RECALC=0;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:87
call mtr.add_suppression("ignoring ib_[0-9]+_[0-9]+.dblwr - page size doesn't match");
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:7
CREATE TABLE test_ps_sample_pages (a INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:9
SHOW CREATE TABLE test_ps_sample_pages;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:10
SELECT create_options FROM information_schema.tables
WHERE table_name='test_ps_sample_pages';
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:13
ALTER TABLE test_ps_sample_pages STATS_SAMPLE_PAGES=12345;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:22
DROP TABLE test_ps_sample_pages;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:57
CREATE TABLE test_ps_sample_pages (a INT, PRIMARY KEY (a)) ENGINE=INNODB
STATS_SAMPLE_PAGES=65535;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:66
CREATE TABLE test_ps_sample_pages (a INT, PRIMARY KEY (a)) ENGINE=INNODB
STATS_SAMPLE_PAGES=1;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:80
CREATE TABLE test_ps_sample_pages (a INT, PRIMARY KEY (a)) ENGINE=INNODB
STATS_SAMPLE_PAGES=5678;
--#
-- source: suite/innodb/t/innodb_status_utf8_truncate.test:8
CREATE TABLE t (id int primary key auto_increment, a text);
--#
-- source: suite/innodb/t/innodb_status_utf8_truncate.test:9
INSERT INTO t SET a='test';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:6
select @@innodb_ft_server_stopword_table;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:7
create table user_stopword_1(value varchar(30)) engine = innodb;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:8
create table user_stopword_2(value varchar(30)) engine = innodb;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:10
set @blah = 'test/user_stopword_1';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:14
set @blah = 'test/user_stopword_2';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:24
drop table user_stopword_1, user_stopword_2;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:28
select @@innodb_buffer_pool_filename;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:30
set @blah='hello';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:41
CREATE TABLE t1 ( id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
opening_line TEXT(500), author VARCHAR(200), title VARCHAR(200), FULLTEXT idx
(opening_line)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:45
CREATE TABLE t2 ( id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
opening_line TEXT(500), author VARCHAR(200), title VARCHAR(200), FULLTEXT idx
(opening_line)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:49
select @@innodb_ft_aux_table;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:51
set @blah = 'test/t1';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:55
set @blah = 'test/t2';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:69
set @blah = 'label1:/home/guest/redo_log_archive_1';
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:71
select @@innodb_redo_log_archive_dirs;
--#
-- source: suite/innodb/t/innodb_tablespace.test:80
INSERT INTO t1 VALUES (1, "Create the tablespace");
--#
-- source: suite/innodb/t/innodb_tablespace.test:115
INSERT INTO t1 VALUES (2, "Create the same table a second time in the same place");
--#
-- source: suite/innodb/t/innodb_tablespace.test:130
INSERT INTO t1 VALUES (3, "Truncate the table, then insert");
--#
-- source: suite/innodb/t/innodb_tablespace.test:137
SELECT name, server_version, space_version FROM information_schema.innodb_tablespaces where name="mysql";
--#
-- source: suite/innodb/t/innodb_tablespace.test:148
INSERT INTO t2 VALUES (4, "Rename the table, then insert");
--#
-- source: suite/innodb/t/innodb_tablespace.test:162
INSERT INTO t3 VALUES (5, "CREATE TABLE LIKE");
--#
-- source: suite/innodb/t/innodb_tablespace.test:189
INSERT INTO t1 VALUES (6, "SQL MODE NO_DIR_IN_CREATE prevents DATA DIRECTORY");
--#
-- source: suite/innodb/t/innodb_temporary_file_path.test:12
SELECT @@innodb_temp_data_file_path;
--#
-- source: suite/innodb/t/innodb_temporary_file_path.test:14
SELECT FILE_NAME FROM INFORMATION_SCHEMA.FILES
  WHERE TABLESPACE_NAME='innodb_temporary';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:7
SET @old_innodb_concurrency_tickets := @@innodb_concurrency_tickets;
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:21
SET DEBUG_SYNC= 'ib_after_row_insert
SIGNAL opened WAIT_FOR flushed';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:28
SET DEBUG_SYNC= 'user_thread_waiting
SIGNAL flushed WAIT_FOR opened1';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:49
CREATE TABLE t1(col1 INT PRIMARY KEY);
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:54
UPDATE t1 SET col1 = 20 where col1 = 10;
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:57
SET DEBUG_SYNC= 'ha_innobase_index_read_begin SIGNAL kill_me WAIT_FOR proceed';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:63
SET DEBUG_SYNC='now WAIT_FOR kill_me';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:66
SET DEBUG_SYNC= 'trx_kill_blocking_enter SIGNAL proceed';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:67
UPDATE t1 SET col1 = 100;
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:83
CREATE TABLE t1 (col1 INT AUTO_INCREMENT PRIMARY KEY, col2 int)
PARTITION BY KEY(col1) PARTITIONS 2;
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:86
INSERT INTO t1(col2) VALUES(10);
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:91
SET DEBUG_SYNC='ib_after_row_insert SIGNAL got_innodb_ticket WAIT_FOR proceed';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:97
SET LOCAL binlog_format = 'STATEMENT';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:98
SET DEBUG_SYNC='now WAIT_FOR got_innodb_ticket';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:106
SET DEBUG_SYNC='now SIGNAL proceed';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:127
SHOW VARIABLES LIKE 'innodb_concurrency_tickets';
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:128
INSERT INTO t1(col2) VALUES (10), (20);
--#
-- source: suite/innodb/t/innodb_too_many_columns.test:16
CREATE PROCEDURE add_columns(table_name varchar(50), algorithm varchar(10))
BEGIN
  DECLARE i INT DEFAULT 1;
  SET @sql_text = CONCAT('ALTER TABLE ', table_name, ' ');
  while (i < 1012) do
    SET @sql_text = CONCAT(@sql_text, ' ADD COLUMN ', CONCAT('col_', i), ' INTEGER NULL DEFAULT NULL,');
    set i = i + 1;
  end while;
  SET @sql_text = CONCAT(@sql_text, 'ALGORITHM=', algorithm);
  PREPARE stmt FROM @sql_text;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;
END|

CREATE PROCEDURE create_tables()
BEGIN

  CREATE TABLE `test`.`TEST_TABLE` (
    `TIMESTAMP` datetime NOT NULL,
    `INTERVALL` int NOT NULL,
    `IDENT_KEY` int NOT NULL,
    `FIELD_1` double DEFAULT NULL,
    `FIELD_2` double DEFAULT NULL,
    `FIELD_3` double DEFAULT NULL
  );


  CREATE TABLE `test`.`TEST_TABLE_PARTITIONED` (
    `TIMESTAMP` datetime NOT NULL,
    `INTERVALL` int NOT NULL,
    `IDENT_KEY` int NOT NULL,
    `FIELD_1` double DEFAULT NULL,
    `FIELD_2` double DEFAULT NULL,
    `FIELD_3` double DEFAULT NULL
  )
  PARTITION BY RANGE COLUMNS(`TIMESTAMP`)
  (
    PARTITION p20210321 VALUES LESS THAN ('2021-03-22'),
    PARTITION p20210322 VALUES LESS THAN ('2021-03-23'),
    PARTITION p20210323 VALUES LESS THAN MAXVALUE
  );
END |
DELIMITER ;|







call create_tables();
call add_columns('TEST_TABLE', 'INPLACE');
call add_columns('TEST_TABLE_PARTITIONED', 'INPLACE');

--error ER_ALTER_OPERATION_NOT_SUPPORTED_REASON
ALTER TABLE TEST_TABLE ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=INPLACE;

--error ER_ALTER_OPERATION_NOT_SUPPORTED_REASON
ALTER TABLE TEST_TABLE_PARTITIONED ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=INPLACE;

TRUNCATE TABLE TEST_TABLE;
TRUNCATE TABLE TEST_TABLE_PARTITIONED;
DROP TABLE TEST_TABLE;
DROP TABLE TEST_TABLE_PARTITIONED;


call create_tables();
call add_columns('TEST_TABLE', 'INSTANT');
call add_columns('TEST_TABLE_PARTITIONED', 'INSTANT');

--error ER_ALTER_OPERATION_NOT_SUPPORTED_REASON
ALTER TABLE TEST_TABLE ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=INSTANT;

--error ER_ALTER_OPERATION_NOT_SUPPORTED_REASON
ALTER TABLE TEST_TABLE_PARTITIONED ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=INSTANT;

TRUNCATE TABLE TEST_TABLE;
TRUNCATE TABLE TEST_TABLE_PARTITIONED;
DROP TABLE TEST_TABLE;
DROP TABLE TEST_TABLE_PARTITIONED;


call create_tables();
call add_columns('TEST_TABLE', 'COPY');
call add_columns('TEST_TABLE_PARTITIONED', 'COPY');

--error ER_TOO_MANY_FIELDS
ALTER TABLE TEST_TABLE ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=COPY;

--error ER_TOO_MANY_FIELDS
ALTER TABLE TEST_TABLE_PARTITIONED ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=COPY;

TRUNCATE TABLE TEST_TABLE;
TRUNCATE TABLE TEST_TABLE_PARTITIONED;
DROP TABLE TEST_TABLE;
DROP TABLE TEST_TABLE_PARTITIONED;


call create_tables();
call add_columns('TEST_TABLE', 'DEFAULT');
call add_columns('TEST_TABLE_PARTITIONED', 'DEFAULT');

--error ER_TOO_MANY_FIELDS
ALTER TABLE TEST_TABLE ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=DEFAULT;

--error ER_TOO_MANY_FIELDS
ALTER TABLE TEST_TABLE_PARTITIONED ADD I_VJ278 INTEGER NULL DEFAULT NULL, ALGORITHM=DEFAULT;

TRUNCATE TABLE TEST_TABLE;
TRUNCATE TABLE TEST_TABLE_PARTITIONED;
DROP TABLE TEST_TABLE;
DROP TABLE TEST_TABLE_PARTITIONED;


DROP PROCEDURE create_tables;
DROP PROCEDURE add_columns;
--#
-- source: suite/innodb/t/innodb_trx_weight.test:26
DROP TABLE IF EXISTS t1, t2, t3, t4, t5_nontrans;
--#
-- source: suite/innodb/t/innodb_trx_weight.test:43
CREATE TABLE t5_nontrans (a INT) ENGINE=MyISAM;
--#
-- source: suite/innodb/t/innodb_trx_weight.test:49
INSERT INTO t3 SELECT * FROM t3;
--#
-- source: suite/innodb/t/innodb_trx_weight.test:111
DROP TABLE t1, t2, t3, t4, t5_nontrans;
--#
-- source: suite/innodb/t/innodb_upd_stats_if_needed_not_inited.test:8
CREATE TABLE parent (
	a INT PRIMARY KEY
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_upd_stats_if_needed_not_inited.test:12
CREATE TABLE child (
	a INT PRIMARY KEY,
	FOREIGN KEY (a) REFERENCES parent(a) ON DELETE CASCADE
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_upd_stats_if_needed_not_inited.test:18
INSERT INTO child VALUES (1);
--#
-- source: suite/innodb/t/innodb_upd_stats_if_needed_not_inited.test:22
SET SESSION DEBUG='+d,test_upd_stats_if_needed_not_inited';
--#
-- source: suite/innodb/t/innodb_upd_stats_if_needed_not_inited.test:28
SET SESSION DEBUG='-d,test_upd_stats_if_needed_not_inited';
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:9
CREATE TABLE bug32529561_v (
`longstr` blob NOT NULL,
`gen_1` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
`gen_2` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
`gen_3` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
`gen_4` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
`gen_5` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
KEY `key_5` (`gen_5`)
);
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:19
insert into bug32529561_v (longstr) values ('123');
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:21
select * from bug32529561_v;
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:23
update bug32529561_v set longstr = concat('456', repeat('a', 9000));
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:29
CREATE TABLE bug32529561_s (
`longstr` blob NOT NULL,
`gen_1` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
`gen_2` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
`gen_3` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
`gen_4` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
`gen_5` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
KEY `key_5` (`gen_5`)
);
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:39
insert into bug32529561_s (longstr) values ('123');
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:40
select * from bug32529561_s;
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:42
update bug32529561_s set longstr = concat('456', repeat('a', 9000));
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:48
CREATE TABLE bug32529561_m (
`longstr` blob NOT NULL,
`gen_1` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
`gen_2` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
`gen_3` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
`gen_4` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)),
`gen_5` varchar(3) GENERATED ALWAYS AS (left(`longstr`, 3)) stored,
KEY `key_5` (`gen_5`)
);
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:58
insert into bug32529561_m (longstr) values ('123');
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:59
select * from bug32529561_m;
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:61
update bug32529561_m set longstr = concat('456', repeat('a', 9000));
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:66
DROP TABLE bug32529561_v;
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:67
DROP TABLE bug32529561_s;
--#
-- source: suite/innodb/t/innodb_update_rollback_gen_col.test:68
DROP TABLE bug32529561_m;
--#
-- source: suite/innodb/t/innodb_ut_format_name.test:7
CREATE TABLE t (c INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_ut_format_name.test:11
SET SESSION DEBUG='+d,test_ut_format_name';
--#
-- source: suite/innodb/t/innodb_ut_format_name.test:15
SET SESSION DEBUG='-d,test_ut_format_name';
--#
-- source: suite/innodb/t/insert_debug.test:11
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE=InnoDB
PARTITION BY HASH (c1) PARTITIONS 15;
--#
-- source: suite/innodb/t/insert_debug.test:25
CREATE TABLE t1(col1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/innodb/t/insert_debug.test:27
CREATE TABLE t2(col1 INT PRIMARY KEY, col2 INT NOT NULL,
FOREIGN KEY(col2) REFERENCES t1(col1)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/insert_debug.test:30
INSERT INTO t1 VALUES(1), (3), (4);
--#
-- source: suite/innodb/t/insert_debug.test:36
INSERT INTO t2 VALUES(1, 3);
--#
-- source: suite/innodb/t/insert_debug.test:55
CREATE TABLE t1(c1 INT NOT NULL, primary key(c1));
--#
-- source: suite/innodb/t/insert_debug.test:57
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* No. of B-tree level created for index PRIMARY has crossed the permissible limit. If debug option innodb_limit_optimistic_insert_debug is being used try tweaking it to include more records in a page.");
--#
-- source: suite/innodb/t/insert_debug.test:60
INSERT INTO t1  VALUES
(103),(102),(101),
(100),(99),(98),(97),(96),(95),(94),(93),(92),(91),
(90),(89),(88),(87),(86),(85),(84),(83),(82),(81),
(80),(79),(78),(77),(76),(75),(74),(73),(72),(71),
(70),(69),(68),(67),(66),(65),(64),(63),(62),(61),
(60),(59),(58),(57),(56),(55),(54),(53),(52),(51),
(50),(49),(48),(47),(46),(45),(44),(43),(42),(41),
(40),(39),(38),(37),(36),(35),(34),(33),(32),(31),
(30),(29),(28),(27),(26),(25),(24),(23),(22),(21),
(20),(19),(18),(17),(16),(15),(14),(13),(12),(11),
(10),(9),(8),(7),(6),(5),(4),(3),(2),(1);
--#
-- source: suite/innodb/t/instant_add_column_autoinc.test:5
CREATE PROCEDURE test.sp2 (IN start BIGINT)
BEGIN
SET @idx =start;
WHILE (@idx > 0) DO
ALTER TABLE test.t1 ADD n2 BIGINT;
ALTER TABLE test.t1 DROP COLUMN n2;
SET @idx = @idx - 1;
END WHILE;
END|


CREATE PROCEDURE test.sp1 (IN start BIGINT)
BEGIN
SET @idx =start;
WHILE (@idx > 0) DO
INSERT INTO test.t1 (c2,c3) VALUES(repeat('q',10),@idx);
SET @idx = @idx - 1;
END WHILE;
END|

delimiter ;|


connect (con1,localhost,root,,);

connection default;
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 TEXT(1024), c3 INT);
--send call test.sp2(30);

connection con1;
--send call test.sp1(300);
--reap

connection default;
--reap

CHECK TABLE t1;
DROP TABLE t1;

CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 TEXT(1024), c3 INT) PARTITION BY HASH (c1) PARTITIONS 2;
--send call test.sp2(30);

connection con1;
--send call test.sp1(300);
--reap

connection default;
--reap

CHECK TABLE t1;

disconnect con1;

DROP PROCEDURE IF EXISTS test.sp1;
DROP PROCEDURE IF EXISTS test.sp2;

DROP TABLE t1;

--source include/wait_until_count_sessions.inc
--#
-- source: suite/innodb/t/instant_add_column_basic.test:31
CREATE TABLE t1 (a TEXT GENERATED ALWAYS AS (lpad(1, 1, 1)) VIRTUAL);
--#
-- source: suite/innodb/t/instant_add_column_basic.test:46
ALTER TABLE t1 REORGANIZE PARTITION p1 INTO (PARTITION p1_a VALUES LESS THAN (5), PARTITION p1_b VALUES LESS THAN (10));
--#
-- source: suite/innodb/t/instant_add_column_basic.test:48
ALTER TABLE t1 ADD COLUMN d INT GENERATED ALWAYS AS ((b * 2)) VIRTUAL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_add_column_basic.test:59
CREATE TABLE t1 (col1 INT, col2 INT AS (col1 + col1), INDEX (col2));
--#
-- source: suite/innodb/t/instant_add_column_basic.test:61
INSERT INTO t1(col1) VALUES(10), (20), (30), (40);
--#
-- source: suite/innodb/t/instant_add_column_basic.test:63
ALTER TABLE t1 ADD COLUMN new_col INT AFTER col1, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_add_column_basic.test:68
ALTER TABLE t1 ADD COLUMN new_col_1 INT AFTER new_col, ADD COLUMN new_col_2 INT GENERATED ALWAYS AS (new_col * 3), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_add_column_basic.test:70
INSERT INTO t1(col1, new_col, new_col_1) VALUES(100, 200, 300);
--#
-- source: suite/innodb/t/instant_add_column_basic.test:87
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT PRIMARY KEY, a char(10));
--#
-- source: suite/innodb/t/instant_add_column_basic.test:88
INSERT INTO t1 VALUES(1, 'aa');
--#
-- source: suite/innodb/t/instant_add_column_basic.test:89
INSERT INTO t1 VALUES(2, 'bb');
--#
-- source: suite/innodb/t/instant_add_column_basic.test:91
ALTER TABLE t1 ADD b VARCHAR(20), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_add_column_basic.test:94
ALTER TABLE t1 ADD b VARCHAR(20), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/instant_add_column_basic.test:96
INSERT INTO t1 VALUES(3, 'cc', 'dd');
--#
-- source: suite/innodb/t/instant_add_column_long.test:2
CREATE TABLE `ibstd_02` (
  `a` int(11) NOT NULL,
  `d` int(11) NOT NULL,
  `b` varchar(198) NOT NULL,
  `c` char(94) DEFAULT NULL,
  `nc02614` blob,
  `nc07663` decimal(10,0) NOT NULL,
  `nc02836` int(11) DEFAULT NULL,
  `nc06406` bigint(20) NOT NULL,
  `nc08713` mediumtext,
  `nc00159` char(9) DEFAULT NULL,
  `nc03394` varchar(198) NOT NULL,
  `nc09912` int(11) DEFAULT NULL,
  `nc04074` mediumtext NOT NULL,
  `gc06942` geometry DEFAULT NULL,
  `nc01416` decimal(10,0) DEFAULT '-62775914',
  `nc02900` mediumtext,
  `nc01060` int(11) NOT NULL,
  `nc09703` double DEFAULT NULL,
  `nc02361` char(19) DEFAULT NULL,
  `nc09146` tinytext NOT NULL,
  `nc01349` tinytext,
  `nc05115` varchar(83) DEFAULT NULL,
  `nc01550` blob,
  `nc01963` tinyint(1) DEFAULT NULL,
  `nc03089` tinyint(1) DEFAULT NULL,
  `nc03917` bigint(20) NOT NULL,
  `nc00433` tinytext,
  `nc00080` tinytext,
  `nc03787` decimal(10,0) NOT NULL DEFAULT '-116224180',
  `nc04351` int(11) NOT NULL,
  `nc05428` longblob,
  `nc02756` bigint(20) DEFAULT '-7995081',
  `nc01152` double NOT NULL,
  `nc07297` decimal(10,0) NOT NULL,
  `nc07970` tinytext NOT NULL,
  `nc07670` varchar(239) DEFAULT '5dgword0.7621719722386470.227883050724099',
  `nc06861` tinyint(1) NOT NULL,
  `nc08265` char(23) NOT NULL,
  `nc09700` longblob NOT NULL,
  `nc06366` decimal(10,0) DEFAULT '1744702',
  `nc03517` bigint(20) NOT NULL DEFAULT '-109091878',
  `nc06783` double NOT NULL,
  `nc09164` char(21) DEFAULT NULL,
  `nc00539` blob,
  `nc05630` varchar(111) NOT NULL,
  `nc01824` varchar(411) NOT NULL DEFAULT '0.2748128049709210.5692422509033510.0247909802167818',
  `nc07849` longblob NOT NULL,
  `nc02543` tinyint(1) DEFAULT NULL,
  `nc06790` double DEFAULT NULL,
  `nc08367` varchar(40) DEFAULT '0.678796587967447',
  `nc04269` mediumtext,
  `nc01684` char(21) NOT NULL,
  `nc09725` decimal(10,0) DEFAULT NULL,
  `nc06545` bigint(20) DEFAULT NULL,
  `nc08187` varchar(232) DEFAULT NULL,
  `gc05904` multipoint DEFAULT NULL,
  `nc03479` longblob,
  `nc06046` tinyint(1) DEFAULT NULL,
  `nc01036` decimal(10,0) NOT NULL DEFAULT '-7530867',
  `nc00735` tinyint(1) DEFAULT NULL,
  `nc09430` varchar(117) DEFAULT NULL,
  `nc02844` blob NOT NULL,
  `nc00023` tinytext,
  `nc03094` tinyint(1) DEFAULT NULL,
  `nc03312` tinytext NOT NULL,
  `nc03475` tinytext,
  `nc02475` mediumtext NOT NULL,
  `nc01252` decimal(10,0) NOT NULL DEFAULT '8615274',
  `nc01020` longblob NOT NULL,
  `nc04131` mediumtext NOT NULL,
  `nc05027` mediumtext,
  `nc02184` double NOT NULL,
  `nc07416` double DEFAULT NULL,
  `nc04127` varchar(135) DEFAULT NULL,
  `nc06159` longblob,
  `nc01122` int(11) DEFAULT NULL,
  `nc01409` blob,
  `nc01326` decimal(10,0) NOT NULL,
  `nc03458` decimal(10,0) DEFAULT NULL,
  `nc03327` bigint(20) NOT NULL,
  `nc00834` tinytext,
  `nc07637` bigint(20) DEFAULT '-125873342',
  `nc07289` mediumtext NOT NULL,
  `nc00110` int(11) NOT NULL,
  `nc09363` varchar(389) DEFAULT NULL,
  `nc02046` tinytext,
  `nc04790` bigint(20) NOT NULL DEFAULT '81062191',
  `nc03499` tinyint(4) NOT NULL DEFAULT '-100',
  `nc05566` decimal(10,0) DEFAULT NULL,
  `nc01148` tinyint(4) NOT NULL,
  `nc03784` mediumtext,
  `nc06338` bigint(20) NOT NULL DEFAULT '-92351690',
  `nc01068` tinytext,
  `nc08596` mediumtext NOT NULL,
  `nc02796` tinyint(1) NOT NULL,
  `nc04875` decimal(10,0) DEFAULT NULL,
  `nc02799` int(11) NOT NULL,
  `nc00074` int(11) NOT NULL,
  `nc03703` decimal(10,0) NOT NULL,
  `nc06965` tinyint(1) NOT NULL DEFAULT '0',
  `nc08710` mediumtext NOT NULL,
  `nc01675` varchar(200) DEFAULT NULL,
  `nc09917` decimal(10,0) NOT NULL,
  `nc08148` longblob,
  `nc01298` longblob,
  `nc01613` decimal(10,0) DEFAULT NULL,
  `nc01656` int(11) DEFAULT NULL,
  `nc08402` char(19) DEFAULT NULL,
  `nc04340` tinytext,
  `nc05768` mediumtext,
  `nc03616` int(11) DEFAULT NULL,
  `gc00680` point DEFAULT NULL,
  `nc06802` tinytext,
  `nc01681` tinytext NOT NULL,
  `nc00004` double NOT NULL DEFAULT '-110206412.196301',
  `nc07322` double NOT NULL,
  `nc05772` bigint(20) DEFAULT NULL,
  `nc02010` varchar(338) DEFAULT NULL,
  KEY `d` (`d` DESC),
  KEY `a` (`a`),
  KEY `b` (`b`(10),`a`,`d` DESC),
  KEY `c` (`c`(56),`b`(56) DESC),
  KEY `b_2` (`b`(5),`c`(10),`a` DESC)
) /*!50100 TABLESPACE `innodb_file_per_table` */
  ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
  COLLATE=utf8mb4_0900_ai_ci STATS_PERSISTENT=1 ENCRYPTION='N';
--#
-- source: suite/innodb/t/instant_add_column_long.test:130
alter table ibstd_02 add column nc09053 blob not null, algorithm=instant;
--#
-- source: suite/innodb/t/instant_add_column_long.test:131
alter table ibstd_02 add column nc03118 mediumtext, algorithm=instant;
--#
-- source: suite/innodb/t/instant_add_column_long.test:132
alter table ibstd_02 add column nc08926 tinytext, algorithm=instant, lock=default;
--#
-- source: suite/innodb/t/instant_add_column_long.test:133
alter table ibstd_02 add column nc09010 double default '73563844.85182579', algorithm=instant;
--#
-- source: suite/innodb/t/instant_add_column_long.test:134
alter table ibstd_02 add column nc07017 decimal not null, algorithm=instant, lock=default;
--#
-- source: suite/innodb/t/instant_add_column_long.test:135
alter table ibstd_02 add column nc07007 tinytext not null, algorithm=instant;
--#
-- source: suite/innodb/t/instant_add_column_long.test:136
alter table ibstd_02 add column nc08086 blob, algorithm=instant;
--#
-- source: suite/innodb/t/instant_add_column_long.test:138
insert into ibstd_02 (a,d,b,c) values ('11145','6', repeat('0.239180696635419urourrooorlaaccocacarlaclolou','1'), repeat('lcoraoorouroucaraoooocaoooaracuuoccacuccuocracrlooorolaoraloluoolaoouacuoocaloaoclcalorololrcrurcauru','1'));
--#
-- source: suite/innodb/t/instant_add_column_long.test:140
select * from ibstd_02;
--#
-- source: suite/innodb/t/instant_add_column_long.test:142
drop table ibstd_02;
--#
-- source: suite/innodb/t/instant_ddl_import_max_row_version.test:34
ALTER TABLE t1 ADD COLUMN c128 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_max_row_version.test:38
ALTER TABLE t1 DROP COLUMN c126, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_max_row_version.test:80
CHECK TABLE t2 EXTENDED;
--#
-- source: suite/innodb/t/instant_ddl_import_max_row_version.test:92
ALTER TABLE t3 IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/instant_ddl_import_max_row_version.test:95
CHECK TABLE t3 EXTENDED;
--#
-- source: suite/innodb/t/instant_ddl_import_old.test:51
create table t1 (c1 char(10), c2 char(10), c3 char(10), c4 char(10)) row_format=compact;
--#
-- source: suite/innodb/t/instant_ddl_import_old.test:71
create table t1 (c1 char(10), c2 char(20), c3 char(10), c4 char(10)) row_format=compact;
--#
-- source: suite/innodb/t/instant_ddl_import_old.test:86
create table t1 (c1 char(10), c2 char(10)) row_format=compact;
--#
-- source: suite/innodb/t/instant_ddl_import_old.test:87
ALTER TABLE t1 ADD COLUMN c3 char(10) DEFAULT "c3_def", ADD COLUMN c4 char(10) DEFAULT "c4_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_old.test:106
ALTER TABLE t1 ADD COLUMN c3 char(20) DEFAULT "c3_def", ADD COLUMN c4 char(10) DEFAULT "c4_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_old.test:125
ALTER TABLE t1 ADD COLUMN c3 char(10) DEFAULT "def_c3", ADD COLUMN c4 char(10) DEFAULT "c4_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_old_part.test:106
ALTER TABLE t1 ADD COLUMN c5 char(20) DEFAULT "c5_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_old_part.test:128
ALTER TABLE t1 ADD COLUMN c5 char(10) DEFAULT "c5_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_import_old_part.test:150
ALTER TABLE t1 ADD COLUMN c5 char(20) DEFAULT "def_c5", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_index_log_version.test:16
CREATE TABLE t1 (C1 CHAR(10), C2 CHAR(10));
--#
-- source: suite/innodb/t/instant_ddl_index_log_version.test:17
INSERT INTO t1 VALUES ("r1c1", "r1c2");
--#
-- source: suite/innodb/t/instant_ddl_index_log_version.test:18
ALTER TABLE t1 ADD COLUMN C3 CHAR(10) FIRST, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_index_log_version.test:41
SET SESSION debug="+d,invalid_index_log_version";
--#
-- source: suite/innodb/t/instant_ddl_index_log_version.test:44
UPDATE t1 SET C2 = "r1c22";
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:12
CREATE TABLE t1 (a INT, b INT) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:13
INSERT INTO t1 VALUES(1, 1), (2, 2), (3, 3), (4, 4), (5, 5);
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:17
ALTER TABLE t1 ADD COLUMN c1 INT DEFAULT 5, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:20
ALTER TABLE t1 DROP COLUMN a, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:34
ALTER TABLE t1 ADD COLUMN c1 POINT NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:37
ALTER TABLE t1 ADD COLUMN d1 LINESTRING  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:40
ALTER TABLE t1 ADD COLUMN e1 POLYGON  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:43
ALTER TABLE t1 ADD COLUMN f1 MULTIPOINT  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:46
ALTER TABLE t1 ADD COLUMN g1 MULTILINESTRING  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:49
ALTER TABLE t1 ADD COLUMN h1 MULTIPOLYGON  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:52
ALTER TABLE t1 ADD COLUMN i1 GEOMETRYCOLLECTION  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:55
ALTER TABLE t1 ADD COLUMN j1 GEOMETRY  NOT NULL, ALGORITHM = INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:64
CREATE TEMPORARY TABLE tmp1(a INT, b INT);
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:67
ALTER TABLE tmp1 ADD COLUMN c int, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:70
ALTER TABLE tmp1 DROP COLUMN b, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:72
DROP TABLE tmp1;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:79
ALTER TABLE mysql.plugin ADD COLUMN c1 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:81
ALTER TABLE mysql.plugin DROP COLUMN dl, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:84
ALTER TABLE mysql.user ADD COLUMN c1 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:86
ALTER TABLE mysql.user DROP COLUMN Select_priv, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:92
CREATE TABLE t1(a TEXT, b TEXT, FULLTEXT(a,b));
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:93
INSERT INTO t1 VALUES('test1', 'test2');
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:95
ALTER TABLE t1 ADD COLUMN c INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:98
ALTER TABLE t1 DROP COLUMN b, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:108
ALTER TABLE t1 ADD COLUMN c3 INT KEY, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:111
CREATE TABLE t1 (c1 INT KEY, c2 INT);
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:115
ALTER TABLE t1 DROP COLUMN c1, ADD PRIMARY KEY (c2), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:120
ALTER TABLE t1 ADD COLUMN c3 INT UNIQUE KEY, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:122
ALTER TABLE t1 ADD COLUMN c3 INT, ADD INDEX idx (c3), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:125
CREATE TABLE t1 (c1 INT KEY, c2 INT, INDEX idx(c2));
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:127
ALTER TABLE t1 DROP COLUMN c2, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:152
ALTER TABLE t1 ADD COLUMN c257 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:155
ALTER TABLE t1 ADD COLUMN c257 INT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:182
ALTER TABLE t1 DROP COLUMN c256, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:184
INSERT INTO t1(c1) VALUES(2);
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:188
ALTER TABLE t1 DROP COLUMN c256;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:189
INSERT INTO t1(c1) VALUES(3);
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:97
ALTER TABLE t2 ADD COLUMN c4 CHAR(10) DEFAULT "c4_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:105
ALTER TABLE t2 DROP COLUMN c3, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:129
ALTER TABLE t3 DROP COLUMN c2, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:138
ALTER TABLE t3 DROP COLUMN c3, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:147
ALTER TABLE t3 ADD COLUMN c5 CHAR(10) DEFAULT "c5_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:156
ALTER TABLE t3 DROP COLUMN c5, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:165
CREATE TABLE t1 (c1 char(10), c2 char(10), c3 char(10));
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:189
ALTER TABLE t1 ADD COLUMN c0 CHAR(10) DEFAULT "c0_def" FIRST, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:198
ALTER TABLE t1 DROP COLUMN c0, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:90
ALTER TABLE t1_part DROP COLUMN c2, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:105
ALTER TABLE t2_part ADD COLUMN c3 CHAR(10) DEFAULT "c3_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:113
ALTER TABLE t2_part DROP COLUMN c2, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:117
DROP TABLE t1_part;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:118
DROP TABLE t2_part;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:140
ALTER TABLE t3_part ADD COLUMN c5 CHAR(10) DEFAULT "c5_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:149
ALTER TABLE t3_part ADD PARTITION (PARTITION p3 VALUES LESS THAN (400));
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:158
ALTER TABLE t3_part DROP COLUMN c2, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:167
ALTER TABLE t3_part DROP COLUMN c3, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:176
ALTER TABLE t3_part DROP COLUMN c5, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:180
DROP TABLE t3_part;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:186
INSERT INTO t1_part VALUES(10, "r1c2");
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:210
ALTER TABLE t1_part ADD COLUMN c3 CHAR(10) DEFAULT "c3_def", ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:220
ALTER TABLE t1_part ADD PARTITION (PARTITION p2 VALUES LESS THAN (300));
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:229
ALTER TABLE t1_part DROP COLUMN c3, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_max_column_crash.test:12
CREATE PROCEDURE create_table(table_name varchar(50), n_cols INT)
BEGIN
  DECLARE i INT DEFAULT 1;
  SET @sql_text = CONCAT('CREATE TABLE ', table_name, ' (');
  WHILE (i <= n_cols) DO
    SET @sql_text = CONCAT(@sql_text, CONCAT('col_', i), ' INTEGER DEFAULT NULL');
    set i = i + 1;
    IF (i <= n_cols) THEN
      SET @sql_text = CONCAT(@sql_text, ', ');
    END IF;
  END WHILE;
  SET @sql_text = CONCAT(@sql_text, ")");
  PREPARE stmt FROM @sql_text;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;
END|

DELIMITER ;|
--enable_query_log

--echo 
call create_table("tb1", 1017);

--echo 
INSERT INTO tb1 (col_1017) VALUES (1);

--echo 
CREATE TABLE t1 AS SELECT * FROM tb1;
CREATE TABLE t2 AS SELECT * FROM tb1;
CREATE TABLE t3 AS SELECT * FROM tb1;
CREATE TABLE t4 AS SELECT * FROM tb1;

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
ALTER TABLE tb1 DROP COLUMN col_1017, ALGORITHM=INSTANT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/tb1";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE tb1 ADD COLUMN col_1017 INT, ALGORITHM=INSTANT;

--echo 
ALTER TABLE tb1 DROP COLUMN col_1016, ALGORITHM=INSTANT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/tb1";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE tb1 ADD COLUMN col_1017 INT, ALGORITHM=INSTANT;

--echo 
--echo 
--echo 
--echo 

--echo 
ALTER TABLE tb1 ADD COLUMN col_1017 INT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/tb1";

--echo 
DROP TABLE tb1;

--echo 
--echo 
--echo 

--echo 
--echo 

--echo 
--echo 
--echo 

--echo 
ALTER TABLE t1
 DROP COLUMN col_1017,
 DROP COLUMN col_1016,
 ALGORITHM=INSTANT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t1";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t1
 ADD COLUMN col_1017 INT,
 ADD COLUMN col_1016 INT,
 ALGORITHM=INSTANT;

--echo 
ALTER TABLE t1
 DROP COLUMN col_1015,
 DROP COLUMN col_1014,
 ALGORITHM=INSTANT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t1";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t1
 ADD COLUMN col_1017 INT,
 ADD COLUMN col_1016 INT,
 ALGORITHM=INSTANT;

--echo 
--echo 
--echo 
--echo 

--echo 
ALTER TABLE t1
 ADD COLUMN col_1017 INT,
 ADD COLUMN col_1016 INT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t1";

--echo 
DROP TABLE t1;

--echo 
--echo 
--echo 

--echo 
--echo 

--echo 
--echo 
--echo 

--echo 
ALTER TABLE t2
 DROP COLUMN col_1016,
 DROP COLUMN col_1015,
 DROP COLUMN col_1014,
 DROP COLUMN col_1013,
 DROP COLUMN col_1012,
 DROP COLUMN col_1011,
 ALGORITHM=INSTANT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t2";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t2
 ADD COLUMN col_1011 INT,
 DROP COLUMN col_1010,
 ADD COLUMN col_1012 INT,
 ADD COLUMN col_1013 INT,
 DROP COLUMN col_1009,
 DROP COLUMN col_1008,
 ADD COLUMN col_1014 INT,
 ALGORITHM=INSTANT;

--echo 
--echo 
--echo 
ALTER TABLE t2
 ADD COLUMN col_1011 INT,
 DROP COLUMN col_1010,
 ADD COLUMN col_1012 INT,
 ADD COLUMN col_1013 INT,
 DROP COLUMN col_1009,
 DROP COLUMN col_1008,
 ADD COLUMN col_1014 INT;

--echo 
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t2";

--echo 
DROP TABLE t2;

--echo 
--echo 
--echo 

--echo 
--echo 

--echo 
--echo 
--echo 

--echo 
ALTER TABLE t3
 DROP COLUMN col_1016,
 DROP COLUMN col_1015,
 DROP COLUMN col_1014,
 DROP COLUMN col_1013,
 DROP COLUMN col_1012,
 DROP COLUMN col_1011,
 DROP COLUMN col_1010,
 DROP COLUMN col_1009,
 ALGORITHM=INSTANT;

--echo Current: n_def = 1020 (1009 + 3 + 8)
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t3";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t3
 ADD COLUMN col_1009 INT,
 RENAME COLUMN col_1017 TO col_10177,
 RENAME COLUMN col_1007 TO col_1007_new,
 DROP COLUMN col_1008,
 ALGORITHM=INSTANT;

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t3 ADD COLUMN col_1010 INT, ALGORITHM=INSTANT;

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t3 ADD COLUMN col_1010 INT, DROP COLUMN col_1008, ALGORITHM=INSTANT;

--echo 
--echo 
--echo 

--echo 
ALTER TABLE t3 ADD COLUMN col_1010 INT;

--echo Current: n_def = 1013 (1010 + 3 + 0)
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t3";

--echo 
DROP TABLE t3;

--echo 
--echo 
--echo 

--echo 
--echo 

--echo 
--echo 
--echo 

--echo 
ALTER TABLE t4
 DROP COLUMN col_1016,
 DROP COLUMN col_1015,
 DROP COLUMN col_1014,
 DROP COLUMN col_1013,
 DROP COLUMN col_1012,
 DROP COLUMN col_1011,
 DROP COLUMN col_1010,
 DROP COLUMN col_1009,
 ALGORITHM=INSTANT;

--echo Current: n_def = 1020 (1009 + 3 + 8)
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t4";

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t4
 ADD COLUMN col_1016 INT,
 DROP COLUMN col_1008,
 ALGORITHM=INSTANT;

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t4
 ADD COLUMN col_1015 INT, 
 DROP COLUMN col_1007,
 DROP COLUMN col_1006,
 ALGORITHM=INSTANT;

--echo 
--error ER_INNODB_INSTANT_ADD_NOT_SUPPORTED_MAX_FIELDS
ALTER TABLE t4
 ADD COLUMN col_1014 INT,
 ADD COLUMN col_1013 INT,
 DROP COLUMN col_1005, 
ALGORITHM=INSTANT;

--echo 
--echo 
--echo 

ALTER TABLE t4
 ADD COLUMN col_1014 INT,
 ADD COLUMN col_1013 INT,
 DROP COLUMN col_1005;

--echo Current: n_def = 1013 (1010 + 3 + 0)
SELECT TOTAL_ROW_VERSIONS, N_COLS, CURRENT_COLUMN_COUNTS, INITIAL_COLUMN_COUNTS,
TOTAL_COLUMN_COUNTS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME="test/t4";

--echo 
DROP TABLE t4;

DROP PROCEDURE create_table;
--#
-- source: suite/innodb/t/instant_rename_column.test:6
call mtr.add_suppression("\\[Warning\\].* Tablespace for table `.*`\\.`.*` is set as discarded");
--#
-- source: suite/innodb/t/instant_rename_column.test:12
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT AS (c1 + 10) VIRTUAL);
--#
-- source: suite/innodb/t/instant_rename_column.test:13
INSERT INTO t1(c1, c2) VALUES (1,11);
--#
-- source: suite/innodb/t/instant_rename_column.test:14
INSERT INTO t1(c1, c2) VALUES (2,22);
--#
-- source: suite/innodb/t/instant_rename_column.test:15
INSERT INTO t1(c1, c2) VALUES (3,33);
--#
-- source: suite/innodb/t/instant_rename_column.test:16
INSERT INTO t1(c1, c2) VALUES (4,44);
--#
-- source: suite/innodb/t/instant_rename_column.test:17
INSERT INTO t1(c1, c2) VALUES (5,55);
--#
-- source: suite/innodb/t/instant_rename_column.test:20
ALTER TABLE t1 RENAME COLUMN c2 TO c22, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:29
ALTER TABLE tpart RENAME COLUMN c1 TO c22, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:31
ALTER TABLE tpart RENAME COLUMN c2 TO c22, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:34
ALTER TABLE t1 ADD COLUMN c4 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:35
ALTER TABLE t1 RENAME COLUMN c4 to c44, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:38
ALTER TABLE tpart ADD COLUMN c4 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:39
ALTER TABLE tpart RENAME COLUMN c4 TO c44, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:40
SELECT * FROM tpart;
--#
-- source: suite/innodb/t/instant_rename_column.test:43
ALTER TABLE t1 CHANGE c3 c33 INT GENERATED ALWAYS AS (c1 + 10) VIRTUAL, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:46
ALTER TABLE tpart CHANGE c3 c33 INT GENERATED ALWAYS AS (c1 + 10) VIRTUAL, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:52
ALTER TABLE t1 change c5 c55 INT GENERATED ALWAYS AS (c1 + 10) VIRTUAL, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:57
ALTER TABLE tpart CHANGE c5 c55 INT GENERATED ALWAYS AS (c1 + 10) VIRTUAL, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:66
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, c3 INT,  INDEX(c2));
--#
-- source: suite/innodb/t/instant_rename_column.test:67
CREATE TABLE t1c (c1 INT PRIMARY KEY, c2 INT,
                  CONSTRAINT t1c1 FOREIGN KEY (c2) REFERENCES t1(c2));
--#
-- source: suite/innodb/t/instant_rename_column.test:71
ALTER TABLE t1 CHANGE c2 c22 INT, algorithm=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:76
ALTER TABLE t1 CHANGE c2 c22 INT;
--#
-- source: suite/innodb/t/instant_rename_column.test:87
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT NOT NULL, UNIQUE INDEX (c3));
--#
-- source: suite/innodb/t/instant_rename_column.test:88
CREATE TABLE t1c (c1 INT, c2 INT, c3 INT NOT NULL,
                  CONSTRAINT fk1 FOREIGN KEY (c3) REFERENCES t1(c3));
--#
-- source: suite/innodb/t/instant_rename_column.test:92
ALTER TABLE t1 CHANGE c3 c33 INT NOT NULL, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:97
ALTER TABLE t1 CHANGE c3 c33 INT NOT NULL;
--#
-- source: suite/innodb/t/instant_rename_column.test:107
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT NOT NULL, INDEX(c2, c3));
--#
-- source: suite/innodb/t/instant_rename_column.test:108
CREATE TABLE t1c (c1 INT, c2 INT, c3 INT NOT NULL,
                  CONSTRAINT fk1 FOREIGN KEY (c2, c3) REFERENCES t1(c2, c3));
--#
-- source: suite/innodb/t/instant_rename_column.test:128
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT NOT NULL, UNIQUE INDEX(c2, c3));
--#
-- source: suite/innodb/t/instant_rename_column.test:147
CREATE TABLE t1 (c1 int, c2 INT as (c1+1) VIRTUAL);
--#
-- source: suite/innodb/t/instant_rename_column.test:148
SELECT TABLE_ID INTO @old_tid FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t1%";
--#
-- source: suite/innodb/t/instant_rename_column.test:151
SELECT TABLE_ID INTO @new_tid FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t1%";
--#
-- source: suite/innodb/t/instant_rename_column.test:153
SELECT (@old_tid != @new_tid) as Table_Id_Changed;
--#
-- source: suite/innodb/t/instant_rename_column.test:155
ALTER TABLE t1 RENAME COLUMN c2 to c3, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:156
ALTER TABLE t1 RENAME COLUMN c3 to c2, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:158
Drop TABLE t1;
--#
-- source: suite/innodb/t/instant_rename_column.test:165
SELECT max(TABLE_ID) INTO @old_tpid FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%tpart%";
--#
-- source: suite/innodb/t/instant_rename_column.test:168
SELECT max(TABLE_ID) INTO @new_tpid FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%tpart%";
--#
-- source: suite/innodb/t/instant_rename_column.test:170
SELECT (@old_tpid != @new_tpid) AS Table_Id_Changed;
--#
-- source: suite/innodb/t/instant_rename_column.test:172
ALTER TABLE tpart RENAME COLUMN c2 TO c3, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:173
ALTER TABLE tpart RENAME COLUMN c3 TO c2, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:181
ALTER TABLE t1 RENAME COLUMN c1 TO DB_ROW_ID;
--#
-- source: suite/innodb/t/instant_rename_column.test:184
ALTER TABLE t1 RENAME COLUMN c1 TO DB_TRX_ID;
--#
-- source: suite/innodb/t/instant_rename_column.test:187
ALTER TABLE t1 RENAME COLUMN c1 TO DB_ROLL_PTR;
--#
-- source: suite/innodb/t/instant_rename_column.test:192
CREATE TABLE tenum (c1 INT, c2 ENUM('a','b'));
--#
-- source: suite/innodb/t/instant_rename_column.test:193
INSERT INTO tenum VALUES (1, 'a');
--#
-- source: suite/innodb/t/instant_rename_column.test:194
ALTER TABLE tenum RENAME COLUMN c2 TO c22, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:195
ALTER TABLE tenum CHANGE c22 c2 ENUM ('a','b','c'), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:197
ALTER TABLE tenum CHANGE c2 c22 ENUM ('a','b'), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:198
DROP TABLE tenum;
--#
-- source: suite/innodb/t/instant_rename_column.test:200
CREATE TABLE tset (c1 INT, c2 SET('a','b'));
--#
-- source: suite/innodb/t/instant_rename_column.test:201
INSERT INTO tset VALUES (1, 'a');
--#
-- source: suite/innodb/t/instant_rename_column.test:202
ALTER TABLE tset RENAME COLUMN c2 TO c22, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:203
ALTER TABLE tset CHANGE c22 c2 SET ('a','b','c'), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:205
ALTER TABLE tset CHANGE c2 c22 SET ('a','b'), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:206
DROP TABLE tset;
--#
-- source: suite/innodb/t/instant_rename_column.test:210
CREATE TABLE tchange (c1 INT, c2 INT);
--#
-- source: suite/innodb/t/instant_rename_column.test:212
ALTER TABLE tchange CHANGE c2 c2 DOUBLE, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:214
ALTER TABLE tchange CHANGE c2 c2 DOUBLE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/instant_rename_column.test:215
ALTER TABLE tchange CHANGE c2 c22 DOUBLE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/instant_rename_column.test:216
SHOW CREATE TABLE tchange;
--#
-- source: suite/innodb/t/instant_rename_column.test:217
ALTER TABLE tchange CHANGE c22 c2 DOUBLE, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/instant_rename_column.test:219
DROP TABLE tchange;
--#
-- source: suite/innodb/t/instant_rename_column.test:223
Create table t1 (c1 int KEY, c2 int, c3 int, c4 int);
--#
-- source: suite/innodb/t/instant_rename_column.test:227
alter table t1 add column c5 int , rename column c2 to c22, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:233
alter table t1 add column v1 int as (c1+1), add column v2 int as (c1+2) virtual, rename column c3 to c33, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:237
alter table t1 add column v1 int as (c1+1), add column v2 int as (c1+2) virtual, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:244
alter table t1 drop column v1, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:248
alter table t1 drop column v2, algorithm=instant;
--#
-- source: suite/innodb/t/instant_rename_column.test:254
alter table t1 drop column v1, rename column c22 to c222, algorithm=instant;
--#
-- source: suite/innodb/t/iodku.test:9
CREATE TABLE t1 (a INT UNIQUE KEY, b INT UNIQUE KEY, c INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/iodku.test:18
INSERT INTO t1 VALUES (2, 2, 3) ON DUPLICATE KEY UPDATE c=VALUES(c);
--#
-- source: suite/innodb/t/iodku.test:23
INSERT INTO t1 VALUES (2, 1, 2) ON DUPLICATE KEY UPDATE c=VALUES(c);
--#
-- source: suite/innodb/t/iodku.test:24
INSERT INTO t1 VALUES (2, 3, 4) ON DUPLICATE KEY UPDATE c=VALUES(c);
--#
-- source: suite/innodb/t/iodku.test:73
CREATE TRIGGER t1_bi BEFORE INSERT ON t1
  FOR EACH ROW
    INSERT INTO tt SELECT a as i FROM t1 WHERE a=0;
--#
-- source: suite/innodb/t/iodku.test:78
INSERT INTO t1 VALUES (0,0,0), (1, 1, 1);
--#
-- source: suite/innodb/t/iodku.test:96
SELECT COUNT(*) = 1 FROM information_schema.innodb_trx
  WHERE trx_query =
  'INSERT INTO t1 VALUES (2, 2, 3) ON DUPLICATE KEY UPDATE c=VALUES(c)' AND
  trx_operation_state = 'inserting' AND
  trx_state = 'LOCK WAIT';
--#
-- source: suite/innodb/t/iodku.test:137
INSERT INTO t1 VALUES (1, 2, 2) ON DUPLICATE KEY UPDATE c=VALUES(c);
--#
-- source: suite/innodb/t/iodku.test:138
INSERT INTO t1 VALUES (3, 2, 4) ON DUPLICATE KEY UPDATE c=VALUES(c);
--#
-- source: suite/innodb/t/iodku.test:190
SET innodb_lock_wait_timeout = 1;
--#
-- source: suite/innodb/t/iodku.test:207
CREATE TABLE t1(f1 INT PRIMARY KEY,
                f2 INT, f3 INT, UNIQUE KEY(f2))ENGINE=INNODB;
--#
-- source: suite/innodb/t/iodku.test:212
INSERT INTO t1(f1, f2, f3) VALUES(1, 10, 100);
--#
-- source: suite/innodb/t/iodku.test:218
INSERT INTO t1 VALUES(2, 10, 200) ON DUPLICATE KEY UPDATE f3 = 120;
--#
-- source: suite/innodb/t/iodku.test:225
INSERT INTO t1 VALUES(2, 20, 300) ON DUPLICATE KEY UPDATE f3 = 500;
--#
-- source: suite/innodb/t/iodku.test:244
CREATE TABLE t1(f1 INT AUTO_INCREMENT PRIMARY KEY, f2 INT, f3 INT,
UNIQUE KEY(f2),UNIQUE KEY(f3))ENGINE=INNODB;
--#
-- source: suite/innodb/t/iodku.test:246
INSERT INTO t1(f2,f3) VALUES(10, 100);
--#
-- source: suite/innodb/t/iodku.test:247
INSERT INTO t1(f2,f3) VALUES(20, 200);
--#
-- source: suite/innodb/t/iodku.test:250
UPDATE t1 SET f2=30,f3=100 WHERE f2 = 20;
--#
-- source: suite/innodb/t/iodku_debug.test:10
CREATE TABLE t1(f1 int primary key,
                f2 int, f3 int, unique key(f2))engine=innodb;
--#
-- source: suite/innodb/t/iodku_debug.test:23
SET DEBUG_SYNC = 'ib_after_row_insert_step SIGNAL default_commit';
--#
-- source: suite/innodb/t/iodku_debug.test:28
SET DEBUG_SYNC = 'now WAIT_FOR default_commit';
--#
-- source: suite/innodb/t/iodku_debug.test:62
CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY, b INT, UNIQUE KEY(b));
--#
-- source: suite/innodb/t/iodku_debug.test:64
INSERT INTO t1 VALUES(2, 300);
--#
-- source: suite/innodb/t/iodku_debug.test:69
INSERT INTO t1 VALUES(3, 300);
--#
-- source: suite/innodb/t/iodku_debug.test:76
SET DEBUG_SYNC='ib_after_row_insert_step SIGNAL after_insert WAIT_FOR
rollback';
--#
-- source: suite/innodb/t/iodku_debug.test:87
SET DEBUG_SYNC='now WAIT_FOR after_insert';
--#
-- source: suite/innodb/t/iodku_debug.test:91
INSERT INTO t1 VALUES(1, 300);
--#
-- source: suite/innodb/t/iodku_debug.test:96
SET DEBUG_SYNC='now SIGNAL rollback';
--#
-- source: suite/innodb/t/iodku_debug.test:128
CREATE TABLE t1 (a INT PRIMARY KEY, b INT, UNIQUE KEY(b));
--#
-- source: suite/innodb/t/iodku_debug.test:135
INSERT INTO t1 VALUES(2,10);
--#
-- source: suite/innodb/t/iodku_debug.test:141
SET DEBUG_SYNC='ib_undo_mod_before_remove_clust SIGNAL during_rollback
WAIT_FOR rollback';
--#
-- source: suite/innodb/t/iodku_debug.test:149
SET DEBUG_SYNC='now WAIT_FOR during_rollback';
--#
-- source: suite/innodb/t/iodku_debug.test:161
SELECT * FROM t1 WHERE a = 1 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/iodku_debug.test:182
CREATE TEMPORARY TABLE tmpTest(tmpField INT , UNIQUE KEY uq_tmpField (tmpField));
--#
-- source: suite/innodb/t/iodku_debug.test:183
CREATE TEMPORARY TABLE tmpTest1(tmpField INT , UNIQUE KEY uq_tmpField (tmpField));
--#
-- source: suite/innodb/t/iodku_debug.test:186
CREATE FUNCTION ZZtest() RETURNS int(11)
BEGIN
DECLARE l_total INTEGER;
SET l_total = 0;

INSERT INTO tmpTest SET tmpField = 40;
INSERT IGNORE INTO tmpTest SET tmpField = 40;
INSERT IGNORE INTO tmpTest1 SET tmpField = 40;

DROP TEMPORARY TABLE IF EXISTS tmpTest;
DROP TEMPORARY TABLE IF EXISTS tmpTest1;

RETURN l_total;
END|
DELIMITER ;|
SELECT ZZtest() AS test;
DROP FUNCTION ZZtest;
--#
-- source: suite/innodb/t/json-read-uncommitted.test:4
create table t1 (f1 int primary key, f2 json) row_format=redundant;
--#
-- source: suite/innodb/t/json-read-uncommitted.test:11
INSERT INTO t1 (f1, f2) VALUES (1, @json_doc);
--#
-- source: suite/innodb/t/json-read-uncommitted.test:13
SET DEBUG_SYNC = 'blob_write_middle SIGNAL do_select WAIT_FOR continue_insert';
--#
-- source: suite/innodb/t/json-read-uncommitted.test:17
SET DEBUG_SYNC = 'now WAIT_FOR do_select';
--#
-- source: suite/innodb/t/json-read-uncommitted.test:18
SET SESSION transaction_isolation = 'READ-UNCOMMITTED';
--#
-- source: suite/innodb/t/json-read-uncommitted.test:20
select f2 from t1 where f1 = 1;
--#
-- source: suite/innodb/t/json-read-uncommitted.test:22
SET DEBUG_SYNC = 'now SIGNAL continue_insert';
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:3
CREATE TABLE t1(pkey int not null auto_increment, j json, primary key (pkey)) engine=innodb row_format=dynamic;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:11
select @var_1 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:18
update t1 set j = json_set(j, '$[1]',"F2l5j6oJEQ7311gmHMaN");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:25
update t1 set j = json_set(j, '$[44]',"qUoMXaX13E2IHlOypAF3");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:32
update t1 set j = json_set(j, '$[87]',"bK5aLlMa6uxuOlGvLmuM");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:39
update t1 set j = json_set(j, '$[130]',"yufDg1BVBQXkjcK4LefR");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:47
select @var_2 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:54
update t1 set j = json_set(j, '$[173]',"YaMvMaofKh2JbfWHeglp");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:61
update t1 set j = json_set(j, '$[216]',"4GYnqssBVVb33vwPTl3o");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:68
update t1 set j = json_set(j, '$[259]',"S353gbJKH27MIf98WzH1");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:76
select @var_3 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:83
update t1 set j = json_set(j, '$[302]',"Sq2WjztBkuxAx2DbdUvt");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:90
update t1 set j = json_set(j, '$[345]',"W3DmgKsCI8BkyCEgB8rt");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:97
update t1 set j = json_set(j, '$[388]',"0o3wqEXRjTIFUT08osL4");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:105
select @var_4 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:112
update t1 set j = json_set(j, '$[431]',"0Umxg1dp7Ui7Gj36ybVh");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:119
update t1 set j = json_set(j, '$[474]',"2muUFuc3nv5lQsi4tLu0");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:126
update t1 set j = json_set(j, '$[517]',"na53K77GibviNpCcioeT");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:134
select @var_5 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:141
update t1 set j = json_set(j, '$[560]',"kjE8bxCSG4Q4fW5xdBBJ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:148
update t1 set j = json_set(j, '$[603]',"m6z7vBjbxL4h3JpcE05U");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:155
update t1 set j = json_set(j, '$[646]',"4TWhxceYlprXtoepzLQx");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:163
select @var_6 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:170
update t1 set j = json_set(j, '$[689]',"fVcimQI0QNUUp1CmboLK");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:177
update t1 set j = json_set(j, '$[732]',"cArVzTIwmhtRCW7wwQwK");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:184
update t1 set j = json_set(j, '$[775]',"lOoaNyLwlgGNo5qnY9kJ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:192
select @var_7 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:199
update t1 set j = json_set(j, '$[818]',"qbi05qwzEqJxE6Wc2rWn");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:206
update t1 set j = json_set(j, '$[861]',"Vn8Jsz5P8niwOQwSEqRQ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:213
update t1 set j = json_set(j, '$[904]',"gjOsnuSplzbGmjXcgc1m");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:221
select @var_8 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:228
update t1 set j = json_set(j, '$[947]',"Phim6cEISdj6K7z71Pxk");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:235
update t1 set j = json_set(j, '$[990]',"OWy8FVju6kgTQPFUzRmS");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:242
update t1 set j = json_set(j, '$[1033]',"3VWNcTTbtQLFuJO7n71t");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:250
select @var_9 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:257
update t1 set j = json_set(j, '$[1076]',"piKD5ah4zUU2zzOaSrBL");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:264
update t1 set j = json_set(j, '$[1119]',"FXZ9oxGb2GSpwn31Li3K");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:271
update t1 set j = json_set(j, '$[1162]',"CWLAThkvYtFlOouDj8mj");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:279
select @var_10 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:286
update t1 set j = json_set(j, '$[1205]',"OFYK0ZJLILdSpwcIdKB9");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:293
update t1 set j = json_set(j, '$[1248]',"EQucConvvaeHnBankr62");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:300
update t1 set j = json_set(j, '$[1291]',"ChVze5HHORRarJA48yx1");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:308
select @var_11 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:315
update t1 set j = json_set(j, '$[1334]',"WcIJns4VkAYur1uT49jS");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:322
update t1 set j = json_set(j, '$[1377]',"YA2QTDSZ9Pafzrykj2GR");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:329
update t1 set j = json_set(j, '$[1420]',"AmKznCTrJCIsKKIlViJe");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:337
select @var_12 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:344
update t1 set j = json_set(j, '$[1463]',"7rJ5iHpQH3pPp9PaLqQf");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:351
update t1 set j = json_set(j, '$[1506]',"0iXK0n3WVMAaEUdujTIz");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:358
update t1 set j = json_set(j, '$[1549]',"U8MIHjqbZGEZwlrxWvRz");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:366
select @var_13 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:373
update t1 set j = json_set(j, '$[1592]',"HZXT1BOjcgi4o2M4mDfL");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:380
update t1 set j = json_set(j, '$[1635]',"RttOckJ6fi3vHYOJjk2J");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:387
update t1 set j = json_set(j, '$[1678]',"RiODkiFWvsqNjjjJR0N5");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:395
select @var_14 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:402
update t1 set j = json_set(j, '$[1721]',"iQ0zzMIg7I0W0Mhj4xF0");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:409
update t1 set j = json_set(j, '$[1764]',"p3LZk4qC4EFkeFjbb0Ig");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:416
update t1 set j = json_set(j, '$[1807]',"IICHcu0grDeeHzB112B5");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:424
select @var_15 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:431
update t1 set j = json_set(j, '$[1850]',"GQpsdXUDXktn064cy2In");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:438
update t1 set j = json_set(j, '$[1893]',"GxRXwbWybg1p6phkM9xr");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:445
update t1 set j = json_set(j, '$[1936]',"toctshVqhmdxh3SdcxZD");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:453
select @var_16 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:460
update t1 set j = json_set(j, '$[1979]',"dZ2hOhRipMXg99a1o3sW");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:467
update t1 set j = json_set(j, '$[2022]',"nTTUUu64rdFUCFBYxbEk");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:474
update t1 set j = json_set(j, '$[2065]',"vlQ2vy4j2uDnLfIoZOsO");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:482
select @var_17 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:489
update t1 set j = json_set(j, '$[2108]',"18qCNziIYx2UiTWbRYJR");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:496
update t1 set j = json_set(j, '$[2151]',"SUDo9VcirS4qau0wujES");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:503
update t1 set j = json_set(j, '$[2194]',"gFuMiPw7xFXOjkCtDmZ4");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:511
select @var_18 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:518
update t1 set j = json_set(j, '$[2237]',"CcslWthOctrG8jco8Yu4");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:525
update t1 set j = json_set(j, '$[2280]',"lRSV9cMMMtOYTGJ090Mj");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:532
update t1 set j = json_set(j, '$[2323]',"sBz0vcp18j5u8VNH7jbT");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:540
select @var_19 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:547
update t1 set j = json_set(j, '$[2366]',"az04FJ2NIO4Aa4ATexUm");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:554
update t1 set j = json_set(j, '$[2409]',"eYem3119iccHbaLpuLAA");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:561
update t1 set j = json_set(j, '$[2452]',"jCKHESksOFd2nHnoHoxz");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:569
select @var_20 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:576
update t1 set j = json_set(j, '$[2495]',"PYGy8Zl0svAc6SrKvcDH");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:583
update t1 set j = json_set(j, '$[2538]',"poJa34OItKIGsWE0401w");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:590
update t1 set j = json_set(j, '$[2581]',"t9WzcMIXyTolH5JIAfb1");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:598
select @var_21 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:605
update t1 set j = json_set(j, '$[2624]',"zrHrLTqPRpKJyoGaAY56");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:612
update t1 set j = json_set(j, '$[2667]',"1rrIvAZ3q84nzJdKmTiC");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:619
update t1 set j = json_set(j, '$[2710]',"G2VColnzKq5Lgvcb39er");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:627
select @var_22 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:634
update t1 set j = json_set(j, '$[2753]',"HgfGzIYjjGtzGO95Aw2S");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:641
update t1 set j = json_set(j, '$[2796]',"l7nP0Ny4WcvnGY1DoauX");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:648
update t1 set j = json_set(j, '$[2839]',"ooU5Ce8KYAmHFYgGteIO");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:655
update t1 set j = json_set(j, '$[2882]',"ED9UkBfYja6XMYaYAirh");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:663
select @var_23 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:670
update t1 set j = json_set(j, '$[2925]',"qby67fK1HcNUnWwXhc6Q");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:677
update t1 set j = json_set(j, '$[2968]',"CAwWiW4rDtY3TW7a9RZP");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:684
update t1 set j = json_set(j, '$[3011]',"3wtrRpO8RSXbcT7JxAAA");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:692
select @var_24 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:699
update t1 set j = json_set(j, '$[3054]',"1gEUCL3KlcjoXcdyP04r");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:706
update t1 set j = json_set(j, '$[3097]',"SZQ30WMygU6h8KAIeDcN");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:713
update t1 set j = json_set(j, '$[3140]',"nJ9KtnGJlJ8BsYEt4Ypi");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:721
select @var_25 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:728
update t1 set j = json_set(j, '$[3183]',"0vO8EYRsj3FWLMrE95Vs");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:735
update t1 set j = json_set(j, '$[3226]',"Od4HAI8CrxtrqHy4nPuU");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:742
update t1 set j = json_set(j, '$[3269]',"Q70lUpydvTWH5aYFqePf");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:750
select @var_26 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:757
update t1 set j = json_set(j, '$[3312]',"ZIXQXTUIsPmIWn20aycV");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:764
update t1 set j = json_set(j, '$[3355]',"R6lUgJhUw7AVNfvv8QB0");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:771
update t1 set j = json_set(j, '$[3398]',"pyGJjGKHEwle2W8gpq8j");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:779
select @var_27 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:786
update t1 set j = json_set(j, '$[3441]',"vIFIxAB3YL1NJIf0WzHl");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:793
update t1 set j = json_set(j, '$[3484]',"t2PtYVXMJf3EyIVtRgvz");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:800
update t1 set j = json_set(j, '$[3527]',"1wLIC0GjxWSqWph5KEPe");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:808
select @var_28 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:815
update t1 set j = json_set(j, '$[3570]',"rQsnjNhA2a91WUKjSYQP");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:822
update t1 set j = json_set(j, '$[3613]',"4sDbhuez81d0RUnApSIp");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:829
update t1 set j = json_set(j, '$[3656]',"0QrXs9ELheimUwL9qz8x");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:837
select @var_29 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:844
update t1 set j = json_set(j, '$[3699]',"0kvPCgYz7qp7Eec7lqQS");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:851
update t1 set j = json_set(j, '$[3742]',"S8Cw4X3tUAqUsju2NQ1U");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:858
update t1 set j = json_set(j, '$[3785]',"GoaVQCaB30eV8oQDKR6o");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:866
select @var_30 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:873
update t1 set j = json_set(j, '$[3828]',"buHRdBT0bTTpH3IgFsrG");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:880
update t1 set j = json_set(j, '$[3871]',"sTk1I8CcZGO9Afalo2jN");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:887
update t1 set j = json_set(j, '$[3914]',"VADmDVSRMIhElPD1XPb5");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:895
select @var_31 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:902
update t1 set j = json_set(j, '$[3957]',"f0EnfmWUoErJO24aWU1s");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:909
update t1 set j = json_set(j, '$[4000]',"mg4W6IVdh7gL5u6kfdCT");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:916
update t1 set j = json_set(j, '$[4043]',"r4lF4pnaHoS2TXYZn3AS");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:924
select @var_32 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:931
update t1 set j = json_set(j, '$[4086]',"8rnDjsyOV8qKAbXFOLpd");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:938
update t1 set j = json_set(j, '$[4129]',"7GfalD9YFI0L9mZqcVF5");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:945
update t1 set j = json_set(j, '$[4172]',"d5Poeu12FqfN4JxpU5Lh");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:953
select @var_33 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:960
update t1 set j = json_set(j, '$[4215]',"NK3U4cKg5XlicAUG4VGI");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:967
update t1 set j = json_set(j, '$[4258]',"KudOBaEfdXNyrQQv0lb5");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:974
update t1 set j = json_set(j, '$[4301]',"IMltUG7XjMn3EQQPyc4c");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:982
select @var_34 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:989
update t1 set j = json_set(j, '$[4344]',"9RY1pzwpiWu0qgrLuxqd");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:996
update t1 set j = json_set(j, '$[4387]',"JbfX15uzhyZoO8pB5k1n");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1003
update t1 set j = json_set(j, '$[4430]',"Gtl6ZdPRYD3roiMplEnQ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1011
select @var_35 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1018
update t1 set j = json_set(j, '$[4473]',"AKEWQ4iVmhI2a468fWZD");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1025
update t1 set j = json_set(j, '$[4516]',"hc2WKMJ3a6TkPiFpkxLW");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1032
update t1 set j = json_set(j, '$[4559]',"edWEfcMI6uToWTIppbsN");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1040
select @var_36 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1047
update t1 set j = json_set(j, '$[4602]',"gM652LumIFGurm6UMTlT");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1054
update t1 set j = json_set(j, '$[4645]',"NEFrgXgV8XrmrxrtGkdW");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1061
update t1 set j = json_set(j, '$[4688]',"xrQmdWHzx0QIEfAuCoOJ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1069
select @var_37 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1076
update t1 set j = json_set(j, '$[4731]',"JD5AAv1OfcsaTIN4me2i");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1083
update t1 set j = json_set(j, '$[4774]',"eSyq86jIv5ZEIfNQYOoB");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1090
update t1 set j = json_set(j, '$[4817]',"zglSw8VgkXOMzND5TuMM");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1098
select @var_38 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1105
update t1 set j = json_set(j, '$[4860]',"zvZHYwh6ITFF91g37Bjs");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1112
update t1 set j = json_set(j, '$[4903]',"i6CfRNjsH5FE0mVXgAby");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1119
update t1 set j = json_set(j, '$[4946]',"brCkqslx3VnjZyO0L5sb");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1127
select @var_39 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1134
update t1 set j = json_set(j, '$[4989]',"A5p9rJgXRFU36gluWXsZ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1141
update t1 set j = json_set(j, '$[5032]',"0dIZbeXviNWsTJzKcdq4");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1148
update t1 set j = json_set(j, '$[5075]',"tI7xwssSNi1NLHuvtRob");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1156
select @var_40 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1163
update t1 set j = json_set(j, '$[5118]',"pKSGdPYE3OIueNraDj2b");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1170
update t1 set j = json_set(j, '$[5161]',"R1wlIreAGSj5kBLLbuZc");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1177
update t1 set j = json_set(j, '$[5204]',"GpWvCLVO5WzUXvFokry1");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1185
select @var_41 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1192
update t1 set j = json_set(j, '$[5247]',"Jh43rOPQIw2WmWPyrvKu");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1199
update t1 set j = json_set(j, '$[5290]',"PJPwDckvUiwlO1nFPAff");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1206
update t1 set j = json_set(j, '$[5333]',"6h9qBZn0S7vrRIncsYXM");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1214
select @var_42 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1221
update t1 set j = json_set(j, '$[5376]',"ES6cRrpq1UT59cwKBjLb");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1228
update t1 set j = json_set(j, '$[5419]',"qESFWGrOmNjypnZGeO4f");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1235
update t1 set j = json_set(j, '$[5462]',"tVi07eJHNcsEqJTKXJgJ");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1243
select @var_43 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1250
update t1 set j = json_set(j, '$[5505]',"eNFTAohoDlR4GA4LoNaA");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1257
update t1 set j = json_set(j, '$[5548]',"zRMnkp7H6mYk9nBKas6n");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1264
update t1 set j = json_set(j, '$[5591]',"bWpper9SDjaAAwyuk39q");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1272
select @var_44 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1279
update t1 set j = json_set(j, '$[5634]',"phZzTkH3bNoCtb0XS9yf");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1286
update t1 set j = json_set(j, '$[5677]',"sWq1TmvBp5zfkYcDHtEs");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1293
update t1 set j = json_set(j, '$[5720]',"G228d0d69Zj06Z1XLui9");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1300
update t1 set j = json_set(j, '$[5763]',"zhmiEOvVHANVANbmODqV");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1308
select @var_45 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1315
update t1 set j = json_set(j, '$[5806]',"mZVq7UNQP3ZMlL4zhySy");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1322
update t1 set j = json_set(j, '$[5849]',"6nSGA30WEq21OVpV0BtN");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1329
update t1 set j = json_set(j, '$[5892]',"ERjxkmuSkKOq7q4Gs3k4");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1337
select @var_46 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1344
update t1 set j = json_set(j, '$[5935]',"tk3FGtiE2cbE1IAl42Dm");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1351
update t1 set j = json_set(j, '$[5978]',"NaaUOdiEgTJXDMnRFVfH");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1358
update t1 set j = json_set(j, '$[6021]',"5EU6VesXg3K3bsW0VEE9");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1366
select @var_47 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1373
update t1 set j = json_set(j, '$[6064]',"fVhtsSK5vyL1Ap7fTxB9");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1380
update t1 set j = json_set(j, '$[6107]',"zTDaLhYpvlwbGdS83kEz");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1387
update t1 set j = json_set(j, '$[6150]',"gZ0rM5Up1dy069YQq7Fk");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1395
select @var_48 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1402
update t1 set j = json_set(j, '$[6193]',"sBJ6nlFqTRnAynzKrR9s");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1409
update t1 set j = json_set(j, '$[6236]',"35q9DOZ1TmlJw2QjlfXF");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1416
update t1 set j = json_set(j, '$[6279]',"4LN26KKxjRnmWdwh0TjT");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1424
select @var_49 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1431
update t1 set j = json_set(j, '$[6322]',"GSnCVDtGqQTsjquoAEju");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1438
update t1 set j = json_set(j, '$[6365]',"fXe98ap82WcIyNSRYJgM");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1445
update t1 set j = json_set(j, '$[6408]',"h9ERy8D6KwyxRd4aBtiD");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1453
select @var_50 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1460
update t1 set j = json_set(j, '$[6451]',"PITMdtnBCTXublJZrWd9");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1467
update t1 set j = json_set(j, '$[6494]',"Qc6sFBSO28cSP5o2xZE9");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1474
update t1 set j = json_set(j, '$[6537]',"1j1aTK7KokUFMY7ZjXym");
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1482
select @var_51 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1490
select @var_end_1 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1492
select @var_1 = @var_end_1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1500
select @var_end_2 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1502
select @var_2 = @var_end_2;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1510
select @var_end_3 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1512
select @var_3 = @var_end_3;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1520
select @var_end_4 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1522
select @var_4 = @var_end_4;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1530
select @var_end_5 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1532
select @var_5 = @var_end_5;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1540
select @var_end_6 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1542
select @var_6 = @var_end_6;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1550
select @var_end_7 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1552
select @var_7 = @var_end_7;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1560
select @var_end_8 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1562
select @var_8 = @var_end_8;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1570
select @var_end_9 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1572
select @var_9 = @var_end_9;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1580
select @var_end_10 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1582
select @var_10 = @var_end_10;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1590
select @var_end_11 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1592
select @var_11 = @var_end_11;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1600
select @var_end_12 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1602
select @var_12 = @var_end_12;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1610
select @var_end_13 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1612
select @var_13 = @var_end_13;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1620
select @var_end_14 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1622
select @var_14 = @var_end_14;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1630
select @var_end_15 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1632
select @var_15 = @var_end_15;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1640
select @var_end_16 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1642
select @var_16 = @var_end_16;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1650
select @var_end_17 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1652
select @var_17 = @var_end_17;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1660
select @var_end_18 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1662
select @var_18 = @var_end_18;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1670
select @var_end_19 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1672
select @var_19 = @var_end_19;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1680
select @var_end_20 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1682
select @var_20 = @var_end_20;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1690
select @var_end_21 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1692
select @var_21 = @var_end_21;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1700
select @var_end_22 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1702
select @var_22 = @var_end_22;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1710
select @var_end_23 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1712
select @var_23 = @var_end_23;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1720
select @var_end_24 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1722
select @var_24 = @var_end_24;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1730
select @var_end_25 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1732
select @var_25 = @var_end_25;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1740
select @var_end_26 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1742
select @var_26 = @var_end_26;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1750
select @var_end_27 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1752
select @var_27 = @var_end_27;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1760
select @var_end_28 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1762
select @var_28 = @var_end_28;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1770
select @var_end_29 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1772
select @var_29 = @var_end_29;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1780
select @var_end_30 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1782
select @var_30 = @var_end_30;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1790
select @var_end_31 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1792
select @var_31 = @var_end_31;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1800
select @var_end_32 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1802
select @var_32 = @var_end_32;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1810
select @var_end_33 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1812
select @var_33 = @var_end_33;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1820
select @var_end_34 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1822
select @var_34 = @var_end_34;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1830
select @var_end_35 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1832
select @var_35 = @var_end_35;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1840
select @var_end_36 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1842
select @var_36 = @var_end_36;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1850
select @var_end_37 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1852
select @var_37 = @var_end_37;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1860
select @var_end_38 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1862
select @var_38 = @var_end_38;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1870
select @var_end_39 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1872
select @var_39 = @var_end_39;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1880
select @var_end_40 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1882
select @var_40 = @var_end_40;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1890
select @var_end_41 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1892
select @var_41 = @var_end_41;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1900
select @var_end_42 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1902
select @var_42 = @var_end_42;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1910
select @var_end_43 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1912
select @var_43 = @var_end_43;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1920
select @var_end_44 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1922
select @var_44 = @var_end_44;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1930
select @var_end_45 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1932
select @var_45 = @var_end_45;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1940
select @var_end_46 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1942
select @var_46 = @var_end_46;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1950
select @var_end_47 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1952
select @var_47 = @var_end_47;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1960
select @var_end_48 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1962
select @var_48 = @var_end_48;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1970
select @var_end_49 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1972
select @var_49 = @var_end_49;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1980
select @var_end_50 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1982
select @var_50 = @var_end_50;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1990
select @var_end_51 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_00.test:1992
select @var_51 = @var_end_51;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:18
select @var_0 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:24
select json_extract(j, '$[3276]') from t1 where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:26
update t1 set j = json_set(j, '$[3276]',"cefHaycI7eAgjybD7qH4") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:44
update t1 set j = json_set(j, '$[3276]',"C4olQAjhHUtt8W8gUkzZ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:62
update t1 set j = json_set(j, '$[3276]',"M7G65pJCfaFpc3b0CKiT") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:80
update t1 set j = json_set(j, '$[3276]',"mZKs6SYYAX8WfMciBvto") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:98
update t1 set j = json_set(j, '$[3276]',"U8e4BD5NVnoHM89Qafzi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:116
update t1 set j = json_set(j, '$[3276]',"B7FoTrWclPQDX2HhDM2i") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:134
update t1 set j = json_set(j, '$[3276]',"7rxSz6qYkpGvuTjLLFx4") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:152
update t1 set j = json_set(j, '$[3276]',"dMH8MWparqIwfGMcKDA4") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:170
update t1 set j = json_set(j, '$[3276]',"2PxxqgG9wEDXYSfuxTUo") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:188
update t1 set j = json_set(j, '$[3276]',"Jlky17YJKjMK6JFu0W4u") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:206
update t1 set j = json_set(j, '$[3276]',"iFRGi4AfXdRoO9kNEJgW") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:224
update t1 set j = json_set(j, '$[3276]',"02r4K4yKa2CGIbWyffbD") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:242
update t1 set j = json_set(j, '$[3276]',"I2zg9k3O3hu1ij52o3MM") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:260
update t1 set j = json_set(j, '$[3276]',"6WbM77Kmktx2vxi2hjQi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:278
update t1 set j = json_set(j, '$[3276]',"RJj70m9opT9tzkD6pXsa") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:296
update t1 set j = json_set(j, '$[3276]',"QqaJlHMQ0k6P1nW2ZfoO") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:314
update t1 set j = json_set(j, '$[3276]',"6vG5fTBTz21Nqbhbs1zr") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:332
update t1 set j = json_set(j, '$[3276]',"j5ElsjlRMZnTV1Y8TiZS") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:350
update t1 set j = json_set(j, '$[3276]',"kapYAU72T6rD94w1nhQ9") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:368
update t1 set j = json_set(j, '$[3276]',"GBcjB9serR6Z0t5AOCAr") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:386
update t1 set j = json_set(j, '$[3276]',"G22P6yOrdm0uvbb6kTkZ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:404
update t1 set j = json_set(j, '$[3276]',"to6tiB36LDvZDyyHuK8Y") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:422
update t1 set j = json_set(j, '$[3276]',"67Q1i16QToxMd3DLCGPV") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:440
update t1 set j = json_set(j, '$[3276]',"RK4dG0uBK1jO87Nq8TEZ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:458
update t1 set j = json_set(j, '$[3276]',"IBvtC6CMMbrmttPAtJJD") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:476
update t1 set j = json_set(j, '$[3276]',"K0ZQ7wGDOSnebgXnnj97") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:494
update t1 set j = json_set(j, '$[3276]',"IytBrIJiactuaSLhNZtl") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:512
update t1 set j = json_set(j, '$[3276]',"0gPbKuN5dUDtT62INMzx") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:530
update t1 set j = json_set(j, '$[3276]',"wspXJ8Cgg5RgjoF2ic7L") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:548
update t1 set j = json_set(j, '$[3276]',"7KCYPEqmYphTgWyzdAdJ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:566
update t1 set j = json_set(j, '$[3276]',"E4xvsCxYn5ruP3SoHGYq") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:584
update t1 set j = json_set(j, '$[3276]',"4FJkkFhNPKebMbXClUkY") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:602
update t1 set j = json_set(j, '$[3276]',"ZbQxcsjt7IhBXytHDYcb") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:620
update t1 set j = json_set(j, '$[3276]',"sGCCphMZC65jfWeHMO8T") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:638
update t1 set j = json_set(j, '$[3276]',"gocBkVRw31XtIh35PPeb") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:656
update t1 set j = json_set(j, '$[3276]',"VkI8ExNaLW2zKe828Xy9") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:674
update t1 set j = json_set(j, '$[3276]',"ZV1pD4uaUZ9xHR6VMT3f") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:692
update t1 set j = json_set(j, '$[3276]',"x3cFgjIoGGvnkwavzVVT") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:710
update t1 set j = json_set(j, '$[3276]',"2eOH3UmOwn3rrg7XPNJd") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:728
update t1 set j = json_set(j, '$[3276]',"dEPL9zG8UjZULxlNQVlM") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:746
update t1 set j = json_set(j, '$[3276]',"JoD8SIdpfwRH8qcFprNI") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:764
update t1 set j = json_set(j, '$[3276]',"aukwsWJIz4cGqnOH6z4j") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:782
update t1 set j = json_set(j, '$[3276]',"vV02JdH7UdP2X9yPdFfb") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:800
update t1 set j = json_set(j, '$[3276]',"HHr63EN9DPq7vr9CSOJu") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:818
update t1 set j = json_set(j, '$[3276]',"1gwXotuR6a2OpsUs6pzJ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:836
update t1 set j = json_set(j, '$[3276]',"EqO7fXK7udzvIvQ6mLVt") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:854
update t1 set j = json_set(j, '$[3276]',"tYFiOjbUWYlkOAq3f88Z") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:872
update t1 set j = json_set(j, '$[3276]',"j7T11t7lCde59toXaNz6") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:890
update t1 set j = json_set(j, '$[3276]',"vkpKsdLYlS7UZYWYSbKc") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:908
update t1 set j = json_set(j, '$[3276]',"EwiLoWsOrrTmaG4StOye") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:926
update t1 set j = json_set(j, '$[3276]',"q66Nccw4EEfQANmwrcJi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:944
update t1 set j = json_set(j, '$[3276]',"SmS20VSrtRVjVZ67C0AO") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:954
select @var_52 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:962
update t1 set j = json_set(j, '$[3276]',"CpoLCYH1BahdK9dKe5BV") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:972
select @var_53 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:980
update t1 set j = json_set(j, '$[3276]',"WeEzEJ7OHHkU6WpG54FE") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:990
select @var_54 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:998
update t1 set j = json_set(j, '$[3276]',"fwpz5SIiXRD24Q1Gh6cw") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1008
select @var_55 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1016
update t1 set j = json_set(j, '$[3276]',"NMQRsDfvIu7vqwsuOAau") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1026
select @var_56 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1034
update t1 set j = json_set(j, '$[3276]',"alueBtsq0UlNqBngNSad") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1044
select @var_57 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1052
update t1 set j = json_set(j, '$[3276]',"NhYBeQ50Zfu7RojaibPi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1062
select @var_58 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1070
update t1 set j = json_set(j, '$[3276]',"5A3tJoXgH7HcnpnREtRn") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1080
select @var_59 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1088
update t1 set j = json_set(j, '$[3276]',"WKuv8bWoCtUF3W8MKd1b") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1098
select @var_60 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1106
update t1 set j = json_set(j, '$[3276]',"lIBY6zxKqM5MgxInYmbi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1116
select @var_61 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1124
update t1 set j = json_set(j, '$[3276]',"f6xia32ug1URIfxOesgU") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1134
select @var_62 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1142
update t1 set j = json_set(j, '$[3276]',"Fjpte7gCtIsWMpCusEoW") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1152
select @var_63 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1160
update t1 set j = json_set(j, '$[3276]',"EIyWwtsamW3zFsstxX3o") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1170
select @var_64 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1178
update t1 set j = json_set(j, '$[3276]',"ntK7iW1Yip4w60Q2sIac") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1188
select @var_65 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1196
update t1 set j = json_set(j, '$[3276]',"mbbzTRsQytElmYsS2tyj") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1206
select @var_66 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1214
update t1 set j = json_set(j, '$[3276]',"h3dl14ltKJV7v46OUxnQ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1224
select @var_67 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1232
update t1 set j = json_set(j, '$[3276]',"o1CZY2zYuyHZzvK0x3sH") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1242
select @var_68 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1250
update t1 set j = json_set(j, '$[3276]',"MLMHORgsMRIAQShyVhVN") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1260
select @var_69 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1268
update t1 set j = json_set(j, '$[3276]',"dmwcfEaaHSsdmCvAdZ0x") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1278
select @var_70 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1286
update t1 set j = json_set(j, '$[3276]',"yI8OlnLEUqZ7aThEhIow") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1296
select @var_71 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1304
update t1 set j = json_set(j, '$[3276]',"ieZUrScSzcQxtWKeJfqm") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1314
select @var_72 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1322
update t1 set j = json_set(j, '$[3276]',"VNr3qZHVp6RVkyybPa2M") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1332
select @var_73 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1340
update t1 set j = json_set(j, '$[3276]',"BSI4wcgFHUzkrrnfO5AB") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1350
select @var_74 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1358
update t1 set j = json_set(j, '$[3276]',"BbgtXeTwDVHOvZSrB64Q") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1368
select @var_75 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1376
update t1 set j = json_set(j, '$[3276]',"a4ARvv6H0GS9p81KlUHw") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1386
select @var_76 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1394
update t1 set j = json_set(j, '$[3276]',"zWKs5kjEqncQpmpiftze") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1404
select @var_77 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1412
update t1 set j = json_set(j, '$[3276]',"9RlwYmGHGVDD1V54FmI3") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1422
select @var_78 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1430
update t1 set j = json_set(j, '$[3276]',"asRPeG6I95wGVhA1UOIi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1440
select @var_79 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1448
update t1 set j = json_set(j, '$[3276]',"sTwryzwBmCCK5dhhrnzy") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1458
select @var_end_0 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:1460
select @var_0 = @var_end_0;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2134
select @var_end_52 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2136
select @var_52 = @var_end_52;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2147
select @var_end_53 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2149
select @var_53 = @var_end_53;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2160
select @var_end_54 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2162
select @var_54 = @var_end_54;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2173
select @var_end_55 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2175
select @var_55 = @var_end_55;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2186
select @var_end_56 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2188
select @var_56 = @var_end_56;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2199
select @var_end_57 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2201
select @var_57 = @var_end_57;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2212
select @var_end_58 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2214
select @var_58 = @var_end_58;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2225
select @var_end_59 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2227
select @var_59 = @var_end_59;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2238
select @var_end_60 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2240
select @var_60 = @var_end_60;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2251
select @var_end_61 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2253
select @var_61 = @var_end_61;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2264
select @var_end_62 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2266
select @var_62 = @var_end_62;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2277
select @var_end_63 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2279
select @var_63 = @var_end_63;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2290
select @var_end_64 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2292
select @var_64 = @var_end_64;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2303
select @var_end_65 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2305
select @var_65 = @var_end_65;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2316
select @var_end_66 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2318
select @var_66 = @var_end_66;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2329
select @var_end_67 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2331
select @var_67 = @var_end_67;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2342
select @var_end_68 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2344
select @var_68 = @var_end_68;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2355
select @var_end_69 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2357
select @var_69 = @var_end_69;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2368
select @var_end_70 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2370
select @var_70 = @var_end_70;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2381
select @var_end_71 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2383
select @var_71 = @var_end_71;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2394
select @var_end_72 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2396
select @var_72 = @var_end_72;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2407
select @var_end_73 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2409
select @var_73 = @var_end_73;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2420
select @var_end_74 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2422
select @var_74 = @var_end_74;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2433
select @var_end_75 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2435
select @var_75 = @var_end_75;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2446
select @var_end_76 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2448
select @var_76 = @var_end_76;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2459
select @var_end_77 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2461
select @var_77 = @var_end_77;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2472
select @var_end_78 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2474
select @var_78 = @var_end_78;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2485
select @var_end_79 := j from t1;
--#
-- source: suite/innodb/t/json_small_partial_update_01.test:2487
select @var_79 = @var_end_79;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:18
select json_extract(j, '$[0]') from t1 where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:19
select json_extract(j, '$[1541]') from t1 where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:29
update t1 set j = json_set(j, '$[0]',"bK5aLlMa6uxuOlGvLmuMyufDg1BVBQXkjcK4LefRYaMvMaofKh") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:48
update t1 set j = json_set(j, '$[1541]',"2JbfWHeglp4GYnqssBVVb33vwPTl3oS353gbJKH27MIf98WzH1Sq2WjztBkuxAx2DbdUvtW3DmgKsCI8BkyCEgB8rt0o3wqEXRjTIFUT08osL40Umxg1dp7U") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:67
update t1 set j = json_set(j, '$[0]',"i7Gj36ybVh2muUFuc3nv5lQsi4tLu0na53K77GibviNpCcioeT") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:86
update t1 set j = json_set(j, '$[1541]',"kjE8bxCSG4Q4fW5xdBBJm6z7vBjbxL4h3JpcE05U4TWhxceYlprXtoepzLQxfVcimQI0QNUUp1CmboLKcArVzTIwmhtRCW7wwQwKlOoaNyLwlgGNo5qnY9kJ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:105
update t1 set j = json_set(j, '$[0]',"qbi05qwzEqJxE6Wc2rWnVn8Jsz5P8niwOQwSEqRQgjOsnuSplz") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:124
update t1 set j = json_set(j, '$[1541]',"bGmjXcgc1mPhim6cEISdj6K7z71PxkOWy8FVju6kgTQPFUzRmS3VWNcTTbtQLFuJO7n71tpiKD5ah4zUU2zzOaSrBLFXZ9oxGb2GSpwn31Li3KCWLAThkvYt") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:143
update t1 set j = json_set(j, '$[0]',"FlOouDj8mjOFYK0ZJLILdSpwcIdKB9EQucConvvaeHnBankr62") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:162
update t1 set j = json_set(j, '$[1541]',"ChVze5HHORRarJA48yx1WcIJns4VkAYur1uT49jSYA2QTDSZ9Pafzrykj2GRAmKznCTrJCIsKKIlViJe7rJ5iHpQH3pPp9PaLqQf0iXK0n3WVMAaEUdujTIz") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:181
update t1 set j = json_set(j, '$[0]',"U8MIHjqbZGEZwlrxWvRzHZXT1BOjcgi4o2M4mDfLRttOckJ6fi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:200
update t1 set j = json_set(j, '$[1541]',"3vHYOJjk2JRiODkiFWvsqNjjjJR0N5iQ0zzMIg7I0W0Mhj4xF0p3LZk4qC4EFkeFjbb0IgIICHcu0grDeeHzB112B5GQpsdXUDXktn064cy2InGxRXwbWybg") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:219
update t1 set j = json_set(j, '$[0]',"1p6phkM9xrtoctshVqhmdxh3SdcxZDdZ2hOhRipMXg99a1o3sW") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:238
update t1 set j = json_set(j, '$[1541]',"nTTUUu64rdFUCFBYxbEkvlQ2vy4j2uDnLfIoZOsO18qCNziIYx2UiTWbRYJRSUDo9VcirS4qau0wujESgFuMiPw7xFXOjkCtDmZ4CcslWthOctrG8jco8Yu4") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:257
update t1 set j = json_set(j, '$[0]',"lRSV9cMMMtOYTGJ090MjsBz0vcp18j5u8VNH7jbTaz04FJ2NIO") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:276
update t1 set j = json_set(j, '$[1541]',"4Aa4ATexUmeYem3119iccHbaLpuLAAjCKHESksOFd2nHnoHoxzPYGy8Zl0svAc6SrKvcDHpoJa34OItKIGsWE0401wt9WzcMIXyTolH5JIAfb1zrHrLTqPRp") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:295
update t1 set j = json_set(j, '$[0]',"KJyoGaAY561rrIvAZ3q84nzJdKmTiCG2VColnzKq5Lgvcb39er") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:314
update t1 set j = json_set(j, '$[1541]',"HgfGzIYjjGtzGO95Aw2Sl7nP0Ny4WcvnGY1DoauXooU5Ce8KYAmHFYgGteIOED9UkBfYja6XMYaYAirhqby67fK1HcNUnWwXhc6QCAwWiW4rDtY3TW7a9RZP") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:333
update t1 set j = json_set(j, '$[0]',"3wtrRpO8RSXbcT7JxAAA1gEUCL3KlcjoXcdyP04rSZQ30WMygU") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:352
update t1 set j = json_set(j, '$[1541]',"6h8KAIeDcNnJ9KtnGJlJ8BsYEt4Ypi0vO8EYRsj3FWLMrE95VsOd4HAI8CrxtrqHy4nPuUQ70lUpydvTWH5aYFqePfZIXQXTUIsPmIWn20aycVR6lUgJhUw7") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:371
update t1 set j = json_set(j, '$[0]',"AVNfvv8QB0pyGJjGKHEwle2W8gpq8jvIFIxAB3YL1NJIf0WzHl") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:390
update t1 set j = json_set(j, '$[1541]',"t2PtYVXMJf3EyIVtRgvz1wLIC0GjxWSqWph5KEPerQsnjNhA2a91WUKjSYQP4sDbhuez81d0RUnApSIp0QrXs9ELheimUwL9qz8x0kvPCgYz7qp7Eec7lqQS") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:409
update t1 set j = json_set(j, '$[0]',"S8Cw4X3tUAqUsju2NQ1UGoaVQCaB30eV8oQDKR6obuHRdBT0bT") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:428
update t1 set j = json_set(j, '$[1541]',"TpH3IgFsrGsTk1I8CcZGO9Afalo2jNVADmDVSRMIhElPD1XPb5f0EnfmWUoErJO24aWU1smg4W6IVdh7gL5u6kfdCTr4lF4pnaHoS2TXYZn3AS8rnDjsyOV8") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:447
update t1 set j = json_set(j, '$[0]',"qKAbXFOLpd7GfalD9YFI0L9mZqcVF5d5Poeu12FqfN4JxpU5Lh") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:466
update t1 set j = json_set(j, '$[1541]',"NK3U4cKg5XlicAUG4VGIKudOBaEfdXNyrQQv0lb5IMltUG7XjMn3EQQPyc4c9RY1pzwpiWu0qgrLuxqdJbfX15uzhyZoO8pB5k1nGtl6ZdPRYD3roiMplEnQ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:485
update t1 set j = json_set(j, '$[0]',"AKEWQ4iVmhI2a468fWZDhc2WKMJ3a6TkPiFpkxLWedWEfcMI6u") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:504
update t1 set j = json_set(j, '$[1541]',"ToWTIppbsNgM652LumIFGurm6UMTlTNEFrgXgV8XrmrxrtGkdWxrQmdWHzx0QIEfAuCoOJJD5AAv1OfcsaTIN4me2ieSyq86jIv5ZEIfNQYOoBzglSw8VgkX") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:523
update t1 set j = json_set(j, '$[0]',"OMzND5TuMMzvZHYwh6ITFF91g37Bjsi6CfRNjsH5FE0mVXgAby") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:542
update t1 set j = json_set(j, '$[1541]',"brCkqslx3VnjZyO0L5sbA5p9rJgXRFU36gluWXsZ0dIZbeXviNWsTJzKcdq4tI7xwssSNi1NLHuvtRobpKSGdPYE3OIueNraDj2bR1wlIreAGSj5kBLLbuZc") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:561
update t1 set j = json_set(j, '$[0]',"GpWvCLVO5WzUXvFokry1Jh43rOPQIw2WmWPyrvKuPJPwDckvUi") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:580
update t1 set j = json_set(j, '$[1541]',"wlO1nFPAff6h9qBZn0S7vrRIncsYXMES6cRrpq1UT59cwKBjLbqESFWGrOmNjypnZGeO4ftVi07eJHNcsEqJTKXJgJeNFTAohoDlR4GA4LoNaAzRMnkp7H6m") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:599
update t1 set j = json_set(j, '$[0]',"Yk9nBKas6nbWpper9SDjaAAwyuk39qphZzTkH3bNoCtb0XS9yf") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:618
update t1 set j = json_set(j, '$[1541]',"sWq1TmvBp5zfkYcDHtEsG228d0d69Zj06Z1XLui9zhmiEOvVHANVANbmODqVmZVq7UNQP3ZMlL4zhySy6nSGA30WEq21OVpV0BtNERjxkmuSkKOq7q4Gs3k4") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:637
update t1 set j = json_set(j, '$[0]',"tk3FGtiE2cbE1IAl42DmNaaUOdiEgTJXDMnRFVfH5EU6VesXg3") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:656
update t1 set j = json_set(j, '$[1541]',"K3bsW0VEE9fVhtsSK5vyL1Ap7fTxB9zTDaLhYpvlwbGdS83kEzgZ0rM5Up1dy069YQq7FksBJ6nlFqTRnAynzKrR9s35q9DOZ1TmlJw2QjlfXF4LN26KKxjR") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:675
update t1 set j = json_set(j, '$[0]',"nmWdwh0TjTGSnCVDtGqQTsjquoAEjufXe98ap82WcIyNSRYJgM") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:694
update t1 set j = json_set(j, '$[1541]',"h9ERy8D6KwyxRd4aBtiDPITMdtnBCTXublJZrWd9Qc6sFBSO28cSP5o2xZE91j1aTK7KokUFMY7ZjXymdYC2by3YXHiWyj6R2DmqyE5ImAsUfoEJMQJxOMWt") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:713
update t1 set j = json_set(j, '$[0]',"bCQatW1vklmgzpykyoEdcQuwoEsAaM3CYRkRyjLgV5MSsICq7O") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:732
update t1 set j = json_set(j, '$[1541]',"ShmMeaYUk7qmHOD1n9k6pFB9g4SqsXFKEzfqaDKKKA6bWKaIRLOHYaOEcq3UNGnaFSQpdl8wtCVQU6iwP6Dveb8GQBjlRWLgwmUZVcTOozmJ3UFQZQJD1RSP") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:751
update t1 set j = json_set(j, '$[0]',"aBB1hUgdGAAjke6YbspcN40wUJ7UlZrJk2LPXz2l9DTtpZPORF") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:770
update t1 set j = json_set(j, '$[1541]',"0oH0ikJoE2N5M66fVbeWKlhncWM1uoEsaWsHG95SAQVUUZ9yAlUTWBG8fb7ZPKPxqFC4OFWWgz08Z76hsaAMjPSO0axPsKKiZXkwmESQDRXkYdSPCalvzEKz") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:789
update t1 set j = json_set(j, '$[0]',"mFMeafK9C45wGWLTvsCTVcshCcdCov9YAWCi9UsLWvFmPaDKSP") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:808
update t1 set j = json_set(j, '$[1541]',"mw1cdCEEO27VYIzk08CqRgkhS9HeUi3Ee3qFF5Sb5X6ep4MoCXceDMJeUaIyGJAsK06Z3WA93FlrJ5fTcH7ocQS6zi2DzC6KCAtGg2NjF6aWBDzmT5a5T09Q") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:827
update t1 set j = json_set(j, '$[0]',"gBefLizXqrlWt6D6CocOzZASeiV6gcWMn816o1ceqNAjUOngAN") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:846
update t1 set j = json_set(j, '$[1541]',"27wAYZs3fYe9sPIuW6t8ljVtQxFDcPaeVUp33f4gCiq486yeCpkvYDpyB29nQhPvCCyDs2u4ji6ro5TysBsROfNZhXK7Ci2Ouyak1SmiAtXwwyso9kDXNb55") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:865
update t1 set j = json_set(j, '$[0]',"6NAI5DhyBFgAhTqpMNlGLb4UKI0hr5kxQvFU6uSH98QqZGfvcO") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:884
update t1 set j = json_set(j, '$[1541]',"BxyEQIUQxLTiItbXNhQpwZwKOVb3PBQY8OmYeEwbZPHpJsLgXlUUKOogtNiGY8pfUZB8o8hLXzBopWVNFxpXLbEExwTT4I8WrIedQJxvG8i6cDRr8EOTpcfk") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:903
update t1 set j = json_set(j, '$[0]',"W8EYQK4Gcgr00ouGucKWnjLvviOlI3TpChNa2Soc8gd6SVLN7d") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:922
update t1 set j = json_set(j, '$[1541]',"ruLDpGvBzDET0OAOxAolnwPO1srMFyx4qIHdZAoYM0zMPAkMIY53TVPSNGoaEje22ufZ4T7QU7lrFTBV0GZTjyv4FheRQHUQB9zFb5e3APsPq3uqHRJ1OC5b") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:941
update t1 set j = json_set(j, '$[0]',"ri2GzUgAceNBjzEtM6GD783MaLLyVPZN7Zb44FEetZpcZ1Vv7l") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:960
update t1 set j = json_set(j, '$[1541]',"8CuAYSVuO0JxLQWwUYCgA3Dzgm09g5tmHlwqDRkbQ3WlR0gtZqXhtkhZXfhBlax2LsqWHY7hbdR0b7t8xQqo9XOgA5pvdmwyekUuJZbsA2tl7ku29krIFDwN") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:979
update t1 set j = json_set(j, '$[0]',"GlJtVDr8xJ2Gsb70c0ljidkpLb7Ym1w2kDvGQkML3MctxhtZhc") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:998
update t1 set j = json_set(j, '$[1541]',"HNE1DZaI8MK2M4FHIf1e02yavwHmTwMkIajVAHnGb5IxAXCQAD38D1j6vysPtF7Bppgx6RBiXTdfyq3816HF8yL1wCQnRWyELeAR4L7ZpjClZFuYM9nS57Rz") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1017
update t1 set j = json_set(j, '$[0]',"HsniOluhO26SOEzBvBwSQo0kvmA0tcyASlqoWiVulZK7lJIgSC") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1036
update t1 set j = json_set(j, '$[1541]',"8tz9bsvktmKpumaiY6O1z7aHEMZU21fBseIUUBCLxWApGkXopvno3N3FjckkeNtW1ByTMApHez6skbgZWRLXpOlW1VGfq79rI8KcG7tt7xlrYQO3rjYe7JB6") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1055
update t1 set j = json_set(j, '$[0]',"mPjcXtRpzkQDrJ6yHqnnGBq7uNk0gv6TKo3rhVfeD5r4Mw3bmo") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1074
update t1 set j = json_set(j, '$[1541]',"P20D7uarsFmxg5ljuQCX4PcvUxrVYdJvdH7lAfa2uLzYQiII8SqCsQ6KNxnwZ4pCMwvWcWWUrU3FCJXJlLVbmbt9Xg36jtG5nCZNg5qXZtkmAF5tbYVN8MUd") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1093
update t1 set j = json_set(j, '$[0]',"1YhkPxnA7MYnROK1F2lPIoItKlES8i57GkrdieopyMdPivOxy7") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1112
update t1 set j = json_set(j, '$[1541]',"KEtc7EMLeS1iZGSOtA0fyyzZLhUkcQpwejZjvv2ZN4HuIiI9qIpoGoLbUoJ6E73roaYjTbIqdYivE024IrrWgC580NEDUH2IrazI9H6mnof1oi44XvYB5eJ6") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1131
update t1 set j = json_set(j, '$[0]',"1YHTnJjdtiv3x2njqRkd7mhehGqls9rrf8KRP34GjzHgz5PoU8") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1150
update t1 set j = json_set(j, '$[1541]',"Rbu6DaK3LCBA1oGLFfMJv5HDkEG92kHTJAYWisY33jB4VRQl4k2zoHAYWQfW8x0P5YwnOUoRBzWeOuPScQPQhYyBwei5ZgUcCOPaqB018WgWO3w0RJR7rNIo") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1169
update t1 set j = json_set(j, '$[0]',"zyrWcL8oiVNYgNYmrCIDFCDfWcmNy4Bx12SdMaQ44lai68VvKl") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1188
update t1 set j = json_set(j, '$[1541]',"8YyLDUyzpw11r01JcLs0Pwlyep67kPtsvrB6J958347t37CfS2dqyMobBsivHZlCQwIh4Lo5OtyR094TBhJ835hCxN7FxqPLmg3o1puNiqmjzqA9VTFWWwiT") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1207
update t1 set j = json_set(j, '$[0]',"JniGd6aOmdClS698xvruk11FSGkyASSUE8irEID0tQmJUtSPoH") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1226
update t1 set j = json_set(j, '$[1541]',"IWHJmhaWgiw6CACt0R9DP1b9K62kTp0lLH35ybZcJUgUetLcIUqfTRpoVpWxcWgylj1kKbKc516hsRK8t8nNXa93Ody0AewvMydeXwGcvKHnlbvdjg0HF7Id") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1245
update t1 set j = json_set(j, '$[0]',"kEdsqYmCWPp3J5dEOu17UukBZiSopiPaw0QlYCx4cm5vqi8Eb9") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1264
update t1 set j = json_set(j, '$[1541]',"J524GZmhNaNk8IkY3JlyLLjPEZ7MlgU4lU603rfOR28XIs3L9mIT71sKYxeHc8LLaQLdHy1g19BH0Ed71va6uQQSM3jy92JkSdNhbNNaUYsUlTcmMAqGbFgv") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1283
update t1 set j = json_set(j, '$[0]',"IPrRP89slXZLsvtMRjrCCRwWblkA0O3GnuhB3r1mMY5CTzYtiN") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1302
update t1 set j = json_set(j, '$[1541]',"5to0NOl8WjWazIUgTVVUGp2LzUKYN1tQugOH49NaquApAdUb6x5Ml5ikX0Gs1AHvqfBsnYSdQbTaExBIuEffINQnLegNoxGcaRUNyx1OWSxiP80HLfvb0JOM") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1321
update t1 set j = json_set(j, '$[0]',"x2hmzxMYNrvLmuhIMe0jly14ewfcF3wC6dw3ZHbw8VHsPyAkb8") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1340
update t1 set j = json_set(j, '$[1541]',"TM6UQiO5Jb6FmArgCQxlK5GZxeV5O6BrSIKqyitHIyV48MkIki44lIbhu6mIDy8dEQSC6LSOJxSQHDg1tk3e1cLti6Av2IZGg1QmKsBcnd24og3hP4KQgfHP") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1359
update t1 set j = json_set(j, '$[0]',"lRIljpzPqQA9GLl4wl6jRAQqCkEtOWG7xYtfOs2CGCLVV4ZQnf") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1378
update t1 set j = json_set(j, '$[1541]',"9DnX10GGrek7jffaI3RJEfTZAzcjPPNWc83e8Hsxta4dFkDWlcpzIIXSF9AcWX87dAjmRbhL9mwOU7uDkhB20iSDpcqJ7wQl69VYiCrrwnEQu6eeopemV7zK") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1397
update t1 set j = json_set(j, '$[0]',"hnbpk2Yq91MsDDjAyxYt2CVqz8aSDZkuNMh7ODvXEINST5aS08") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1416
update t1 set j = json_set(j, '$[1541]',"J2JmsGuSj70T0LpfQBtLh7b4Z397TAEmCXW3lRTUWTwWmjCCv3YcA7eiAopby3N8Ys9IJdmn4gIrQS1JVXvffXNnLBPHCkOjcX1tAlfDSx2qN39sb2VGZr1t") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1435
update t1 set j = json_set(j, '$[0]',"2QAC9Yvl4wdEiIP8DRyaV5S45vKemJXmigzrCscGpDTVVsbiKX") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1454
update t1 set j = json_set(j, '$[1541]',"Inairfe9JOSpBAV8zh0awnnPGHHpzZMGKwwBbYKtvlg4tBCtqATmyEBCVR2TyMhJJbUsAnj3WP7NYJGPTh9PuJaPicqgyXzF9S8HFpKjFP6niLA90IXub7KJ") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1473
update t1 set j = json_set(j, '$[0]',"jAxfgxvnP12cqKL3jPrRkzYlH3fqAx7r65Xk0QXNRZzHtILafA") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1492
update t1 set j = json_set(j, '$[1541]',"1Q7X9PbmFjkLboQ6YOW3lxciCTyV3dd21lXAA6xNqfiRT6VzS12Dwct83rc4TF6U0bd8iaUYDAxgFSdhRfvNFmTIe5M7JQZH1CQjksFx2CbHcEx3rqQ6csMG") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1511
update t1 set j = json_set(j, '$[0]',"xiLE8tWA5urom7lmHL2uXzvNpMTREqg9W1OdssnymckWhTIzoK") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_02.test:1530
update t1 set j = json_set(j, '$[1541]',"rKHmh668WIwCSTBo64er0OTku9DA80TzKklzps7LA4XaVgMbi0QiOrQG0cR8cu5ucptRfymn2HMVwi4ehUN3MlIKNjRxbWpBJgdyfNkfd6BZmFBRiWT2IlMf") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_03.test:23
select json_extract(j, '$[1542]') from t1 where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_03.test:33
update t1 set j = json_set(j, '$[0]',"ePv01eAe8FqT0d4zjf2zv76XIbs1G0etNYtMA10IFqjDSnCBTC") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_03.test:50
select json_extract(j, '$[3083]') from t1 where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_03.test:52
update t1 set j = json_set(j, '$[3083]',"9MJDtZojZ5hDy4jpQtpO94CtHegRq7dxTuAKUy311kExmwlCnaaxclorPSIDatA1nIMFHNGG8TEsPz5AXd59OtymKGzs98tuQD8hbMwhpAZC7eNcGQleKjQc") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_03.test:71
update t1 set j = json_set(j, '$[1542]',"xOU4WNwwb4cARYrEgQRl3mNHC6vUnK4kgYmCwg6VlifAEUMssl") where pkey = 1;
--#
-- source: suite/innodb/t/json_small_partial_update_04.test:7
CREATE TABLE t(f1 int, j1 JSON);
--#
-- source: suite/innodb/t/json_small_partial_update_04.test:15
select f1, json_extract(j1, '$[0]') from t;
--#
-- source: suite/innodb/t/json_small_partial_update_04.test:19
UPDATE t SET f1 = 2, j1 = JSON_SET(j1, '$[0]', 'Knut');
--#
-- source: suite/innodb/t/json_small_partial_update_04.test:31
CREATE TABLE t(f1 int, j1 JSON) row_format=compact;
--#
-- source: suite/innodb/t/json_small_partial_update_04.test:55
CREATE TABLE t(f1 int, j1 JSON) row_format=redundant;
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:19
UPDATE t SET f1 = 1, j1 = JSON_SET(j1, '$[0]', 'Init01');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:21
UPDATE t SET f1 = 2, j1 = JSON_SET(j1, '$[0]', 'Init02');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:23
UPDATE t SET f1 = 3, j1 = JSON_SET(j1, '$[0]', 'Init03');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:25
UPDATE t SET f1 = 4, j1 = JSON_SET(j1, '$[0]', 'Init04');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:27
UPDATE t SET f1 = 5, j1 = JSON_SET(j1, '$[0]', 'Init05');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:29
UPDATE t SET f1 = 6, j1 = JSON_SET(j1, '$[0]', 'Init06');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:31
UPDATE t SET f1 = 7, j1 = JSON_SET(j1, '$[0]', 'Init07');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:33
UPDATE t SET f1 = 8, j1 = JSON_SET(j1, '$[0]', 'Init08');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:35
UPDATE t SET f1 = 9, j1 = JSON_SET(j1, '$[0]', 'Init09');
--#
-- source: suite/innodb/t/json_small_partial_update_05.test:37
UPDATE t SET f1 = 10, j1 = JSON_SET(j1, '$[0]', 'Init10');
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:8
CREATE TABLE tt2 (ff1 JSON);
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:15
select ff1 from tt2 order by ff1;
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:16
select length(ff1) from tt2;
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:17
select json_extract(ff1, '$[0]') from tt2;
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:23
UPDATE tt2 SET ff1 = JSON_SET(ff1, '$[0]', 'OpenSource01');
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:26
select json_extract(ff1, '$[1]') from tt2;
--#
-- source: suite/innodb/t/json_small_partial_update_06.test:58
drop table tt2;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:51
CREATE DATABASE data;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:52
USE data;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:59
DROP DATABASE data;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:135
PARTITION BY HASH(c1) (
         PARTITION p1  DATA DIRECTORY='$KNOWN_DIR',
         PARTITION p2  DATA DIRECTORY='$KNOWN_DIR',
         PARTITION p3  DATA DIRECTORY='$KNOWN_DIR');
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:140
SHOW CREATE TABLE tp1;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:148
PARTITION BY HASH(c1) (
         PARTITION p1  DATA DIRECTORY='$KNOWN_DIR',
         PARTITION p2  DATA DIRECTORY='$UNKNOWN_DIR',
         PARTITION p3  DATA DIRECTORY='$KNOWN_DIR');
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:161
PARTITION BY HASH(c1) (
         PARTITION p1  DATA DIRECTORY='$KNOWN_DIR',
         PARTITION p2  DATA DIRECTORY='$UNDO_DIR',
         PARTITION p3  DATA DIRECTORY='$KNOWN_DIR');
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:173
PARTITION BY RANGE(c1) SUBPARTITION BY HASH(c2) (
         PARTITION p1 VALUES LESS THAN (10) (
	   SUBPARTITION s1 DATA DIRECTORY='$KNOWN_DIR',
	   SUBPARTITION s2 DATA DIRECTORY='$KNOWN_DIR'),
	 PARTITION p2 VALUES LESS THAN (20) (
	   SUBPARTITION s3 DATA DIRECTORY='$KNOWN_DIR',
	   SUBPARTITION s4 DATA DIRECTORY='$KNOWN_DIR'));
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:181
SHOW CREATE TABLE tp3;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:189
PARTITION BY RANGE(c1) SUBPARTITION BY HASH(c2) (
         PARTITION p1 VALUES LESS THAN (10) (
	   SUBPARTITION s1 DATA DIRECTORY='$KNOWN_DIR',
	   SUBPARTITION s2 DATA DIRECTORY='$KNOWN_DIR'),
	 PARTITION p2 VALUES LESS THAN (20) (
	   SUBPARTITION s3 DATA DIRECTORY='$UNKNOWN_DIR',
	   SUBPARTITION s4 DATA DIRECTORY='$KNOWN_DIR'));
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:205
PARTITION BY RANGE(c1) SUBPARTITION BY HASH(c2) (
         PARTITION p1 VALUES LESS THAN (10) (
	   SUBPARTITION s1 DATA DIRECTORY='$KNOWN_DIR',
	   SUBPARTITION s2 DATA DIRECTORY='$KNOWN_DIR'),
	 PARTITION p2 VALUES LESS THAN (20) (
	   SUBPARTITION s3 DATA DIRECTORY='$UNDO_DIR',
	   SUBPARTITION s4 DATA DIRECTORY='$KNOWN_DIR'));
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:221
PARTITION p3 VALUES LESS THAN (30) (
         SUBPARTITION s5 DATA DIRECTORY '$KNOWN_DIR',
	 SUBPARTITION s6 DATA DIRECTORY '$UNKNOWN_DIR'));
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:232
PARTITION p3 VALUES LESS THAN (30) (
         SUBPARTITION s5 DATA DIRECTORY '$KNOWN_DIR',
	 SUBPARTITION s6 DATA DIRECTORY '$KNOWN_DIR'));
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:244
PARTITION p3 VALUES LESS THAN(40) (
         SUBPARTITION s5 DATA DIRECTORY '$UNKNOWN_DIR',
	 SUBPARTITION s6 DATA DIRECTORY '$KNOWN_DIR'));
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:305
DROP TABLE tp3;
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:321
call mtr.add_suppression("Cannot create a tablespace for table .* because the directory is not a valid location. The DATA DIRECTORY location cannot be the undo directory");
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:323
call mtr.add_suppression("Cannot create a tablespace for table .* because the directory is not a valid location. The DATA DIRECTORY location cannot be the datadir");
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:324
call mtr.add_suppression("Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location cannot be the undo directory");
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:325
call mtr.add_suppression("Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location cannot be under the datadir");
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:327
call mtr.add_suppression("Cannot create tablespace .* because the directory is not a valid location. The UNDO DATAFILE location must be in a known directory");
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:328
call mtr.add_suppression("MySQL is freeing a thd though trx->n_mysql_tables_in_use is 0 and trx->mysql_n_tables_locked is 1.");
--#
-- source: suite/innodb/t/known_dir_unique_undo.test:329
call mtr.add_suppression("The directory for tablespace .* does not exist or is incorrect");
--#
-- source: suite/innodb/t/known_directory.test:161
SHOW CREATE TABLE tp2;
--#
-- source: suite/innodb/t/known_directory.test:207
SHOW CREATE TABLE tp4;
--#
-- source: suite/innodb/t/known_directory.test:298
DROP TABLE tp2;
--#
-- source: suite/innodb/t/known_directory.test:300
DROP TABLE tp4;
--#
-- source: suite/innodb/t/large_partitions_ddl.test:13
CREATE TABLE t1(a INT NOT NULL, PRIMARY KEY(a)) ENGINE=INNODB
PARTITION BY HASH(a) PARTITIONS 1024;
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:3
create table t1 (f1 longblob) engine=innodb;
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:6
insert into t1 values (repeat('x', 1024*16*4));
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:8
select left(f1, 40) from t1;
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:9
select right(f1, 40) from t1;
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:10
select length(f1) from t1;
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:15
set debug_sync = 'blob_write_middle SIGNAL go_flush WAIT_FOR go_insert';
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:20
set debug_sync = 'now WAIT_FOR go_flush';
--#
-- source: suite/innodb/t/lob-being-modified-bit.test:26
set debug_sync = 'now SIGNAL go_insert';
--#
-- source: suite/innodb/t/lob-format.test:10
create table t1 (f1 int primary key, f2 longblob)
   row_format=compressed, engine=innodb;
--#
-- source: suite/innodb/t/lob-format.test:13
insert into t1 values (1, repeat('+', 40000));
--#
-- source: suite/innodb/t/lob-format.test:15
set debug = '+d,lob_insert_single_zstream';
--#
-- source: suite/innodb/t/lob-format.test:17
insert into t1 values (2, repeat('~', 40000));
--#
-- source: suite/innodb/t/lob-format.test:19
set debug = '-d,lob_insert_single_zstream';
--#
-- source: suite/innodb/t/lob-format.test:21
select f1, right(f2, 40) from t1;
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:15
create table t1 (f1 int, f2 longblob) row_format=dynamic;
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:17
insert into t1 values (1, repeat('x', 40000));
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:26
select f1, f2 from t1;
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:41
create table t1 (f1 int primary key, f2 longblob) row_format=redundant;
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:45
SET DEBUG_SYNC = 'blob_write_middle SIGNAL do_select WAIT_FOR continue_insert EXECUTE 2';
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:54
select length(f2) from t1 where f1 = 1;
--#
-- source: suite/innodb/t/lob-read-uncommitted.test:103
delete from t1 where f1 = 1;
--#
-- source: suite/innodb/t/lob_big_purge.test:3
CREATE TABLE t1 (id INT PRIMARY KEY NOT NULL, val LONGTEXT);
--#
-- source: suite/innodb/t/lob_big_purge.test:4
INSERT INTO t1 VALUES (1, repeat('a',7000000));
--#
-- source: suite/innodb/t/lob_big_purge.test:5
UPDATE t1 SET val = repeat('b',7000000);
--#
-- source: suite/innodb/t/lob_big_rollback.test:14
INSERT INTO t1 VALUES (1, repeat('a',6000000));
--#
-- source: suite/innodb/t/lob_compact.test:5
create table ibstd_29_j (a int not null, d varchar(15) not null, b text not null, c text, vadcol int as (a+length(d)) stored, vbcol char(2) as (substr(b,2,2)) virtual, vbidxcol char(3) as (substr(b,1,3)) virtual, pkey int not null auto_increment, j json, vjh varchar(100) as (json_unquote(j->'$.hash')) virtual, vjha varchar(100) as (json_unquote(j->'$.hash1[0]')) virtual , primary key (pkey  desc), index(d  desc), index(a  desc), index(vbidxcol  desc), index(vbidxcol  desc,d  asc) , fulltext ftsic(c,b,d) , fulltext ftsic2(c,b) ) engine=InnoDB  encryption='N' row_format=compact;
--#
-- source: suite/innodb/t/lob_compact.test:9
show create table ibstd_29_j;
--#
-- source: suite/innodb/t/lob_compact.test:12
update ibstd_29_j set j=json_set(j,'$.hash',"and fffffffffoo") where pkey=2;
--#
-- source: suite/innodb/t/lob_compact.test:13
select * from ibstd_29_j;
--#
-- source: suite/innodb/t/lob_compact.test:14
drop table ibstd_29_j;
--#
-- source: suite/innodb/t/lob_double_purge.test:3
CREATE TABLE t(f1 int primary key, j1 JSON);
--#
-- source: suite/innodb/t/lob_double_purge.test:11
UPDATE t SET j1 = JSON_SET(j1, '$[0]', 'Knut');
--#
-- source: suite/innodb/t/lob_ibd_size.test:3
CREATE TABLE `t`
(`id` INT NOT NULL AUTO_INCREMENT,
 `b` LONGBLOB,
 PRIMARY KEY(`id`)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/lob_ibd_size.test:9
CREATE PROCEDURE p(p_num INT)
BEGIN
  DECLARE v_i INT DEFAULT 0;
  REPEAT
    UPDATE t SET b:=REPEAT('a',FLOOR(1024*1024*4));
    UPDATE t SET b:='';
    SET v_i:=v_i+1;
  UNTIL v_i>p_num END REPEAT;
END $
DELIMITER ;$

SET @b:=repeat('b',4*1024*1024);
INSERT INTO t(id,b) VALUES(1,@b);

START TRANSACTION;
CALL p(20);
COMMIT;

FLUSH TABLES `t` FOR EXPORT;
UNLOCK TABLES;

SET @fs1 = (SELECT file_size FROM information_schema.innodb_tablespaces
                 WHERE name = 'test/t');

START TRANSACTION;
CALL p(20);
COMMIT;

FLUSH TABLES `t` FOR EXPORT;
UNLOCK TABLES;

SET @fs2 = (SELECT file_size FROM information_schema.innodb_tablespaces
               WHERE name = 'test/t');

SET @growing = (SELECT (@fs2 - @fs1));

SELECT @growing;

if (`SELECT @growing > 0`) {
  --echo Error: The ibd file 'test/t.ibd' is growing.

}

START TRANSACTION;
CALL p(20);
ROLLBACK;

FLUSH TABLES `t` FOR EXPORT;
UNLOCK TABLES;

SET @fs3 = (SELECT file_size FROM information_schema.innodb_tablespaces
                 WHERE name = 'test/t');

SET @growing = (SELECT (@fs3 - @fs2));

SELECT @growing;

if (`SELECT @growing > 0`) {
  --echo Error: The ibd file 'test/t.ibd' is growing.

}

DROP PROCEDURE p;
DROP TABLE t;
--#
-- source: suite/innodb/t/lob_ibd_size_replace.test:8
CREATE TABLE `my_sample_table`
(`id` INT NOT NULL AUTO_INCREMENT,
 `name` VARCHAR(128) NOT NULL,
 `some_data` MEDIUMBLOB,
 `update_time` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY (`id`),
 UNIQUE KEY `name` (`name`));
--#
-- source: suite/innodb/t/lob_import_export.test:5
CREATE TABLE d1.t1 (f1 JSON);
--#
-- source: suite/innodb/t/lob_import_export.test:10
select f1 from d1.t1 order by f1;
--#
-- source: suite/innodb/t/lob_import_export.test:11
select length(f1) from d1.t1;
--#
-- source: suite/innodb/t/lob_import_export.test:12
select json_extract(f1, '$[1]') from d1.t1;
--#
-- source: suite/innodb/t/lob_import_export.test:21
FLUSH TABLES d1.t1 FOR EXPORT;
--#
-- source: suite/innodb/t/lob_import_export.test:29
drop table d1.t1;
--#
-- source: suite/innodb/t/lob_import_export.test:32
ALTER TABLE d1.t1 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/lob_import_export.test:40
ALTER TABLE d1.t1 IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/lob_insert.test:7
CREATE TABLE t1 ( f1 longblob ) engine=innodb row_format=compressed;
--#
-- source: suite/innodb/t/lob_insert_noindex.test:7
CREATE TABLE t1 (f1 int, f2 longblob ) engine=innodb;
--#
-- source: suite/innodb/t/lob_insert_noindex.test:8
insert into t1 values (1, repeat('+', 1048576));
--#
-- source: suite/innodb/t/lob_insert_noindex.test:9
set debug = '+d,lob_insert_noindex';
--#
-- source: suite/innodb/t/lob_insert_noindex.test:10
insert into t1 values (2, repeat('~', 1048576));
--#
-- source: suite/innodb/t/lob_insert_noindex.test:11
set debug = '-d,lob_insert_noindex';
--#
-- source: suite/innodb/t/lob_long_partial_update.test:7
set debug = '+d,lob_print_partial_update_hit';
--#
-- source: suite/innodb/t/lob_long_partial_update.test:9
CREATE TABLE zzz111 (q123 JSON);
--#
-- source: suite/innodb/t/lob_long_partial_update.test:15
select q123 from zzz111 order by q123;
--#
-- source: suite/innodb/t/lob_long_partial_update.test:16
select length(q123) from zzz111;
--#
-- source: suite/innodb/t/lob_long_partial_update.test:17
select json_extract(q123, '$[1]') from zzz111;
--#
-- source: suite/innodb/t/lob_long_partial_update.test:30
drop table zzz111;
--#
-- source: suite/innodb/t/lob_long_partial_update.test:31
set debug = '-d,lob_print_partial_update_hit';
--#
-- source: suite/innodb/t/lob_mvcc.test:3
create table ibstd_12_j (a int not null, d int not null, b varchar(198) not null, c char(183), pkey int not null auto_increment, j json, vja varchar(100) as (json_unquote(j->"$[12]")) virtual, vjah varchar(100) as (json_unquote(j->"$[13].hash")) virtual, vjaa varchar(100) as (json_unquote(j->"$[14][12]")) virtual, vjaaa varchar(100) as (json_unquote(j->"$[15][13][12]")) virtual , primary key (pkey  desc), index(vjah  desc), index(vjaa  desc), index(vjaaa  desc), index(d  desc), index(a  desc) ) engine=InnoDB stats_persistent=default tablespace innodb_file_per_table row_format=dynamic;
--#
-- source: suite/innodb/t/lob_mvcc.test:5
select * from ibstd_12_j;
--#
-- source: suite/innodb/t/lob_mvcc.test:10
update ibstd_12_j set j=json_set(j,'$[36]',"fffffffoo");
