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
-- source: suite/innodb/t/innodb-index.test:1000
insert into t1 values(1, 'abd', 1), (1, 'abc', 2);
--#
-- source: suite/innodb/t/innodb-index.test:1011
create table t1(o1 varchar(10), o2 varchar(10), primary key(o1(3),o2(3))) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:1012
insert into t1 values('abc', 'acd'), ('abd', 'abd');
--#
-- source: suite/innodb/t/innodb-index.test:1017
create table t1(o1 varchar(10), o2 varchar(10), primary key(o1,o2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:1024
insert into t1 values('abd', 'acd'), ('acd', 'abd');
--#
-- source: suite/innodb/t/innodb-index.test:1034
CREATE TABLE t1(a INT NOT NULL, b INT, PRIMARY KEY (a ASC)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-index.test:1036
INSERT INTO t1 VALUES(5,5), (4,4), (3,4), (2,3);
--#
-- source: suite/innodb/t/innodb-large-prefix.test:10
CREATE TABLE t1(a int not null,key(a,a)) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb-large-prefix.test:12
CREATE TABLE t1(a int,b text,key(b(768))) ENGINE=InnoDB DEFAULT CHARSET=latin1
ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/innodb-large-prefix.test:14
CREATE TABLE t1(a int not null,b text) ENGINE=InnoDB DEFAULT CHARSET=latin1
ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/innodb-large-prefix.test:16
INSERT INTO t1 VALUES (1,''),(2,''),(3,''),(4,''),(5,''),(6,''),(7,'');
--#
-- source: suite/innodb/t/innodb-large-prefix.test:18
CREATE INDEX t1aa ON t1(a,a);
--#
-- source: suite/innodb/t/innodb-large-prefix.test:20
CREATE INDEX t1b ON t1(b(768));
--#
-- source: suite/innodb/t/innodb-large-prefix.test:25
CREATE TABLE t2(a int primary key, b text) ENGINE=InnoDB DEFAULT CHARSET=latin1
ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/innodb-large-prefix.test:27
INSERT INTO t2 VALUES (1,''),(2,''),(3,''),(4,''),(5,''),(6,''),(7,'');
--#
-- source: suite/innodb/t/innodb-large-prefix.test:29
CREATE INDEX t2aa ON t2(a,a);
--#
-- source: suite/innodb/t/innodb-large-prefix.test:31
CREATE INDEX t2b ON t2(b(768));
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:13
CREATE TABLE t1 (
       a INT NOT NULL,
       b INT NOT NULL,
       PRIMARY KEY(b),
       UNIQUE KEY(a))
ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:51
REPLACE INTO t1 VALUES (1,2);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:56
INSERT INTO t1 values (1,2) ON DUPLICATE KEY UPDATE a=2;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:75
REPLACE INTO t1 VALUES (1,3);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:132
CREATE TABLE t1(a INT, b INT, primary key(a));
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:133
INSERT INTO t1 VALUES(101, 20);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:176
CREATE TABLE t1 (
       a INT NOT NULL,
       b INT NOT NULL,
       c INT NOT NULL,
       PRIMARY KEY(b),
       UNIQUE KEY(a),
       UNIQUE KEY(c))
ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:200
INSERT INTO t1 VALUES (5,5,5),(7,7,7);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:208
INSERT INTO t1 VALUES (1,4,7) ON DUPLICATE KEY UPDATE b=6;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:211
SELECT MAX(engine_transaction_id) INTO @con1_trx_id FROM performance_schema.data_locks WHERE object_schema='test' AND object_name = 't1';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:213
SELECT IF(engine_transaction_id=@con1_trx_id, "con1", "other") as con,
    index_name,lock_type,lock_mode,lock_status,lock_data
  FROM performance_schema.data_locks
  WHERE object_schema='test' AND object_name = 't1'
  ORDER BY 1,2,3,4,5,6;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:234
SELECT COUNT(*) FROM performance_schema.data_locks
      WHERE object_schema='test'
        AND object_name='t1'
        AND index_name='a'
        AND lock_type='RECORD'
        AND lock_data='5, 5';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:245
SELECT COUNT(*) = 1 FROM performance_schema.data_locks
      WHERE object_schema='test'
        AND object_name='t1'
        AND index_name='a'
        AND lock_type='RECORD'
        AND lock_data='5, 5';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:265
INSERT t1 VALUES (1,10,4);
--#
-- source: suite/innodb/t/innodb-lock.test:8
select @@innodb_table_locks;
--#
-- source: suite/innodb/t/innodb-lock.test:28
create table t1 (id integer, x integer) engine=INNODB;
--#
-- source: suite/innodb/t/innodb-lock.test:29
insert into t1 values(0, 0);
--#
-- source: suite/innodb/t/innodb-lock.test:31
SELECT * from t1 where id = 0 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb-lock.test:42
update t1 set x=1 where id = 0;
--#
-- source: suite/innodb/t/innodb-lock.test:48
update t1 set x=2 where id = 0;
--#
-- source: suite/innodb/t/innodb-lock.test:71
create table t1 (id integer primary key, x integer) engine=INNODB;
--#
-- source: suite/innodb/t/innodb-lock.test:72
insert into t1 values(0, 0),(1,1),(2,2);
--#
-- source: suite/innodb/t/innodb-lock.test:110
select * from t1 where id = 0 for update;
--#
-- source: suite/innodb/t/innodb-lock.test:154
CREATE TABLE t1 (a INT PRIMARY KEY, b INT NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-lock.test:156
INSERT INTO t1 VALUES(3,1);
--#
-- source: suite/innodb/t/innodb-lock.test:160
INSERT IGNORE INTO t1 VALUES(3,14);
--#
-- source: suite/innodb/t/innodb-lock.test:165
INSERT IGNORE INTO t1 VALUES(3,23);
--#
-- source: suite/innodb/t/innodb-lock.test:172
select count(*) = 1 from information_schema.processlist
  where state = 'executing' and
        info = 'SELECT * FROM t1 FOR UPDATE';
--#
-- source: suite/innodb/t/innodb-lock.test:192
CREATE TABLE t1(C TEXT CHARACTER SET UJIS) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-new-fk.test:17
INSERT INTO parent VALUES(1,2),(2,2);
--#
-- source: suite/innodb/t/innodb-new-fk.test:18
CREATE TABLE child (a INT PRIMARY KEY, b INT NOT NULL) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-new-fk.test:19
INSERT INTO child VALUES (10, 2);
--#
-- source: suite/innodb/t/innodb-new-fk.test:31
INSERT INTO parent VALUES(4, 2);
--#
-- source: suite/innodb/t/innodb-new-fk.test:61
CREATE INDEX idx on parent(b);
--#
-- source: suite/innodb/t/innodb-new-fk.test:64
INSERT INTO child VALUES (10, 3);
--#
-- source: suite/innodb/t/innodb-new-fk.test:79
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "DELETE FROM parent %";
--#
-- source: suite/innodb/t/innodb-read-view.test:24
CREATE TABLE t2 (c1 INT , c2 CHAR(10), PRIMARY KEY (c1)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-read-view.test:25
INSERT INTO t2 VALUES(0, "a");
--#
-- source: suite/innodb/t/innodb-read-view.test:26
INSERT INTO t2 VALUES(1, "b");
--#
-- source: suite/innodb/t/innodb-read-view.test:27
INSERT INTO t2 VALUES(2, "c");
--#
-- source: suite/innodb/t/innodb-read-view.test:28
INSERT INTO t2 VALUES(3, "d");
--#
-- source: suite/innodb/t/innodb-read-view.test:55
UPDATE t2 SET c1 = c1 + 100;
--#
-- source: suite/innodb/t/innodb-read-view.test:61
UPDATE t1 SET c1 = c1 + 100;
--#
-- source: suite/innodb/t/innodb-read-view.test:183
CREATE TABLE t1(col1 INT PRIMARY KEY, col2 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-read-view.test:184
INSERT INTO t1 values (1, 0), (2, 0);
--#
-- source: suite/innodb/t/innodb-read-view.test:188
UPDATE t1 SET col2 = 100;
--#
-- source: suite/innodb/t/innodb-read-view.test:195
UPDATE t1 SET col2 = col2 + 10 where col1 = 1;
--#
-- source: suite/innodb/t/innodb-replace-debug.test:7
create table t1 (f1 int primary key, f2 int, f3 int, unique key k1(f2),
  key k2(f3)) engine=innodb;
--#
-- source: suite/innodb/t/innodb-replace-debug.test:9
insert into t1 values (14, 24, 34);
--#
-- source: suite/innodb/t/innodb-replace-debug.test:11
replace into t1 values (14, 25, 34);
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:58
create table t2 as select 1 as col;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:67
update t1 straight_join t2 set a=10 where a=5;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:84
update t1 straight_join t2 set a=11 where a=6;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:86
update t1 straight_join t2 set a=12 where a=2;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:88
update t1 straight_join t2 set a=13 where a=1;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:92
update t1 straight_join t2 set a=14 where a=1;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:122
update t1 straight_join t2 set a=10,t2.col=t2.col+1 where a+1=5+1 and t2.col>0*a;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:139
update t1 straight_join t2 set a=11,t2.col=t2.col+1 where a+1=6+1 and t2.col>0*a;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:141
update t1 straight_join t2 set a=12,t2.col=t2.col+1 where a+1=2+1 and t2.col>0*a;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:143
update t1 straight_join t2 set a=13,t2.col=t2.col+1 where a+1=1+1 and t2.col>0*a;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:147
update t1 straight_join t2 set a=14,t2.col=t2.col+1 where a+1=1+1 and t2.col>0*a;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:166
create table t1(a int not null, b int not null, primary key(a,b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:167
insert into t1 values (1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1);
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:168
insert into t1 select a,2 from t1;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:172
select * from t1 where a=3 and b=1 lock in share mode;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:176
explain update t1 straight_join t2 set a=10 where a=3 and b=1;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:178
update t1 straight_join t2 set a=10 where a=3 and b=1;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:179
update t1 straight_join t2 set a=10 where a=3 and b=3;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:218
create table t1 (a int, b int) engine=myisam;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:219
create table t2 (c int, d int, key (c)) engine=innodb;
--#
-- source: suite/innodb/t/innodb-semi-consistent.test:225
delete from t1 using t1 join t2 on t1.a = t2.c where t2.d in (1);
--#
-- source: suite/innodb/t/innodb-status-output.test:5
CREATE TABLE innodb_monitor(a SERIAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-status-output.test:7
DROP TABLE innodb_monitor;
--#
-- source: suite/innodb/t/innodb-status-output.test:9
CREATE TABLE innodb_lock_monitor(a SERIAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-status-output.test:11
DROP TABLE innodb_lock_monitor;
--#
-- source: suite/innodb/t/innodb-status-output.test:13
CREATE TABLE innodb_tablespace_monitor(a SERIAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-status-output.test:14
DROP TABLE innodb_tablespace_monitor;
--#
-- source: suite/innodb/t/innodb-status-output.test:15
CREATE TABLE innodb_table_monitor(a SERIAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-status-output.test:16
DROP TABLE innodb_table_monitor;
--#
-- source: suite/innodb/t/innodb-status-output.test:18
CREATE TABLE t(a SERIAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-status-output.test:19
INSERT INTO t VALUES(42);
--#
-- source: suite/innodb/t/innodb-table-online.test:8
SELECT name, count FROM INFORMATION_SCHEMA.INNODB_METRICS WHERE
subsystem = 'ddl' and name not in
('ddl_sort_file_alter_table','ddl_log_file_alter_table') and count > 0;
--#
-- source: suite/innodb/t/innodb-table-online.test:19
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT NOT NULL, c3 TEXT NOT NULL)
ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-table-online.test:117
INSERT INTO t1 VALUES(4,7,2);
--#
-- source: suite/innodb/t/innodb-table-online.test:147
DROP INDEX c2_2 ON t1;
--#
-- source: suite/innodb/t/innodb-table-online.test:260
INSERT INTO t1 SELECT 320 + c1, c2, c3 FROM t1 WHERE c1 > 240;
--#
-- source: suite/innodb/t/innodb-table-online.test:293
UPDATE t1 SET c3=CONCAT(c1,REPEAT('foo',c1)) WHERE c3 IS NULL;
--#
-- source: suite/innodb/t/innodb-table-online.test:306
INSERT INTO t1 VALUES(347,33101,'Pikku kakkosen posti','YLETV2');
--#
-- source: suite/innodb/t/innodb-table-online.test:307
INSERT INTO t1 VALUES(33101,347,NULL,'');
--#
-- source: suite/innodb/t/innodb-table-online.test:334
INSERT INTO t1 VALUES(347,33101,NULL,'');
--#
-- source: suite/innodb/t/innodb-table-online.test:336
INSERT INTO t1 VALUES(347,33101,'Pikku kakkosen posti','');
--#
-- source: suite/innodb/t/innodb-table-online.test:367
CREATE TABLE t1 (a SERIAL, c64 VARCHAR(64) UNIQUE) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-table-online.test:368
INSERT INTO t1 VALUES(0, NULL);
--#
-- source: suite/innodb/t/innodb-table-online.test:378
INSERT INTO t1 VALUES(0, NULL), (0, NULL);
--#
-- source: suite/innodb/t/innodb-timeout.test:9
select @@innodb_lock_wait_timeout;
--#
-- source: suite/innodb/t/innodb-timeout.test:32
create table t1(a int primary key)engine=innodb;
--#
-- source: suite/innodb/t/innodb-timeout.test:38
select * from t1 for update;
--#
-- source: suite/innodb/t/innodb-timeout.test:78
insert into t1 values(4);
--#
-- source: suite/innodb/t/innodb-truncate.test:9
CREATE TABLE t1 (pk INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-truncate.test:10
CREATE TABLE t2 (fk INT NOT NULL, FOREIGN KEY (fk) REFERENCES t1 (pk)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-truncate.test:17
CREATE TABLE t1 (pk INT PRIMARY KEY, fk INT,
                 FOREIGN KEY (fk) REFERENCES t1 (pk)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-truncate.test:31
CREATE TABLE t3 (pk INT PRIMARY KEY, fk INT,
                 FOREIGN KEY (fk) REFERENCES t1 (pk)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-truncate.test:56
CREATE TABLE t1 (a INT PRIMARY KEY NOT NULL AUTO_INCREMENT);
--#
-- source: suite/innodb/t/innodb-truncate.test:59
SELECT AUTO_INCREMENT FROM INFORMATION_SCHEMA.TABLES WHERE table_name = 't1';
--#
-- source: suite/innodb/t/innodb-truncate.test:72
CREATE TEMPORARY TABLE t1(c1 DOUBLE(1,0)ZEROFILL,c2 BLOB,c3 YEAR)
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-truncate.test:82
CREATE  TABLE t1(c1 DOUBLE(1,0)ZEROFILL,c2 BLOB,c3 YEAR)
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-ucs2.test:10
create table t1 (
  a int, b char(10), c char(10), filler char(10), primary key(a, b(2)), unique key (a, c(2))
) character set utf8mb3 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:13
create table t2 (
  a int, b char(10), c char(10), filler char(10), primary key(a, b(2)), unique key (a, c(2))
) character set ucs2 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:16
insert into t1 values (1,'abcdefg','abcdefg','one');
--#
-- source: suite/innodb/t/innodb-ucs2.test:17
insert into t1 values (2,'ijkilmn','ijkilmn','two');
--#
-- source: suite/innodb/t/innodb-ucs2.test:18
insert into t1 values (3,'qrstuvw','qrstuvw','three');
--#
-- source: suite/innodb/t/innodb-ucs2.test:24
insert into t2 values (1,'abcdefg','abcdefg','one');
--#
-- source: suite/innodb/t/innodb-ucs2.test:25
insert into t2 values (2,'ijkilmn','ijkilmn','two');
--#
-- source: suite/innodb/t/innodb-ucs2.test:26
insert into t2 values (3,'qrstuvw','qrstuvw','three');
--#
-- source: suite/innodb/t/innodb-ucs2.test:36
update t1 set filler = 'boo' where a = 1;
--#
-- source: suite/innodb/t/innodb-ucs2.test:37
update t2 set filler ='email' where a = 4;
--#
-- source: suite/innodb/t/innodb-ucs2.test:39
select filler,a,hex(b),hex(c) from t1 order by filler;
--#
-- source: suite/innodb/t/innodb-ucs2.test:41
select filler,hex(b),a,hex(c) from t2 order by filler, hex(b) desc;
--#
-- source: suite/innodb/t/innodb-ucs2.test:45
create table t1 (
  a int, b varchar(10), c varchar(10), filler varchar(10), primary key(a, b(2)), unique key (a, c(2))
) character set utf8mb3 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:48
create table t2 (
  a int, b varchar(10), c varchar(10), filler varchar(10), primary key(a, b(2)), unique key (a, c(2))
) character set ucs2 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:80
create table t1 (
  a int, b text(10), c text(10), filler text(10), primary key(a, b(2)), unique key (a, c(2))
) character set utf8mb3 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:83
create table t2 (
  a int, b text(10), c text(10), filler text(10), primary key(a, b(2)), unique key (a, c(2))
) character set ucs2 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:111
select filler,a,hex(b),hex(c) from t2 order by filler;
--#
-- source: suite/innodb/t/innodb-ucs2.test:115
create table t1 (
  a int, b blob(10), c blob(10), filler blob(10), primary key(a, b(2)), unique key (a, c(2))
) character set utf8mb3 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:118
create table t2 (
  a int, b blob(10), c blob(10), filler blob(10), primary key(a, b(2)), unique key (a, c(2))
) character set ucs2 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:150
CREATE TABLE t1 (
  ind enum('0','1','2') NOT NULL default '0',
  string1 varchar(250) NOT NULL,
  PRIMARY KEY  (ind)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb-ucs2.test:155
CREATE TABLE t2 (
  ind enum('0','1','2') NOT NULL default '0',
  string1 varchar(250) NOT NULL,
  PRIMARY KEY  (ind)
) ENGINE=InnoDB DEFAULT CHARSET=ucs2;
--#
-- source: suite/innodb/t/innodb-ucs2.test:161
INSERT INTO t1 VALUES ('1', ''),('2', '');
--#
-- source: suite/innodb/t/innodb-ucs2.test:162
INSERT INTO t2 VALUES ('1', ''),('2', '');
--#
-- source: suite/innodb/t/innodb-ucs2.test:163
SELECT hex(ind),hex(string1) FROM t1 ORDER BY string1;
--#
-- source: suite/innodb/t/innodb-ucs2.test:164
SELECT hex(ind),hex(string1) FROM t2 ORDER BY string1;
--#
-- source: suite/innodb/t/innodb-ucs2.test:167
CREATE TABLE t1 (
  ind set('0','1','2') NOT NULL default '0',
  string1 varchar(250) NOT NULL,
  PRIMARY KEY  (ind)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb-ucs2.test:172
CREATE TABLE t2 (
  ind set('0','1','2') NOT NULL default '0',
  string1 varchar(250) NOT NULL,
  PRIMARY KEY  (ind)
) ENGINE=InnoDB DEFAULT CHARSET=ucs2;
--#
-- source: suite/innodb/t/innodb-ucs2.test:184
CREATE TABLE t1 (
  ind bit not null,
  string1 varchar(250) NOT NULL,
  PRIMARY KEY  (ind)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb-ucs2.test:189
CREATE TABLE t2 (
  ind bit not null,
  string1 varchar(250) NOT NULL,
  PRIMARY KEY  (ind)
) ENGINE=InnoDB DEFAULT CHARSET=ucs2;
--#
-- source: suite/innodb/t/innodb-ucs2.test:194
insert into t1 values(0,''),(1,'');
--#
-- source: suite/innodb/t/innodb-ucs2.test:195
insert into t2 values(0,''),(1,'');
--#
-- source: suite/innodb/t/innodb-ucs2.test:196
select hex(ind),hex(string1) from t1 order by string1;
--#
-- source: suite/innodb/t/innodb-ucs2.test:197
select hex(ind),hex(string1) from t2 order by string1;
--#
-- source: suite/innodb/t/innodb-ucs2.test:202
create table t2 (
  a int, b char(10), filler char(10), primary key(a, b(2)) 
) character set utf8mb3 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:206
insert into t2 values (1,'abcdefg','one');
--#
-- source: suite/innodb/t/innodb-ucs2.test:207
insert into t2 values (2,'ijkilmn','two');
--#
-- source: suite/innodb/t/innodb-ucs2.test:208
insert into t2 values (3, 'qrstuvw','three');
--#
-- source: suite/innodb/t/innodb-ucs2.test:209
update t2 set a=5, filler='booo' where a=1;
--#
-- source: suite/innodb/t/innodb-ucs2.test:211
create table t2 (
  a int, b char(10), filler char(10), primary key(a, b(2)) 
) character set ucs2 engine = innodb;
--#
-- source: suite/innodb/t/innodb-ucs2.test:221
create table t1(a int not null, b char(110),primary key(a,b(100))) engine=innodb default charset=utf8mb3;
--#
-- source: suite/innodb/t/innodb-ucs2.test:222
insert into t1 values(1,'abcdefg'),(2,'defghijk');
--#
-- source: suite/innodb/t/innodb-ucs2.test:225
select a,hex(b) from t1 order by b;
--#
-- source: suite/innodb/t/innodb-ucs2.test:226
update t1 set b = 'three' where a = 6;
--#
-- source: suite/innodb/t/innodb-ucs2.test:228
create table t1(a int not null, b text(110),primary key(a,b(100))) engine=innodb default charset=utf8mb3;
--#
-- source: suite/innodb/t/innodb-update-insert.test:9
create table t1(f1 char(1) primary key, f2 int not null, f3 blob)
engine=innodb;
--#
-- source: suite/innodb/t/innodb-update-insert.test:13
insert into t1 values ('a', 0, repeat('b',8102));
--#
-- source: suite/innodb/t/innodb-update-insert.test:15
update t1 set f1='A';
--#
-- source: suite/innodb/t/innodb-update-insert.test:23
create table t1 (f1 char(1), f2 longblob, f3 blob, primary key(f1))
charset=utf8mb3 engine=innodb;
--#
-- source: suite/innodb/t/innodb-update-insert.test:26
replace into t1 set f1=0xa3;
--#
-- source: suite/innodb/t/innodb-update-insert.test:28
update t1 set f1=0x6a;
--#
-- source: suite/innodb/t/innodb-update-insert.test:29
update t1 set f3=repeat(0xb1,8103);
--#
-- source: suite/innodb/t/innodb-update-insert.test:30
update t1 set f1=0x4a;
--#
-- source: suite/innodb/t/innodb-update-insert.test:31
update t1 set f1=0x5a;
--#
-- source: suite/innodb/t/innodb.test:62
CREATE TABLE bug58912 (a BLOB, b TEXT, PRIMARY KEY(a(1))) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:63
INSERT INTO bug58912 VALUES(REPEAT('a',8000),REPEAT('b',8000));
--#
-- source: suite/innodb/t/innodb.test:64
UPDATE bug58912 SET a=REPEAT('a',7999);
--#
-- source: suite/innodb/t/innodb.test:74
create table t1 (id int unsigned not null auto_increment, code tinyint unsigned not null, name char(20) not null, primary key (id), key (code), unique (name)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:76
insert into t1 (code, name) values (1, 'Tim'), (1, 'Monty'), (2, 'David'), (2, 'Erik'), (3, 'Sasha'), (3, 'Jeremy'), (4, 'Matt');
--#
-- source: suite/innodb/t/innodb.test:77
select id, code, name from t1 order by id;
--#
-- source: suite/innodb/t/innodb.test:79
update ignore t1 set id = 8, name = 'Sinisa' where id < 3;
--#
-- source: suite/innodb/t/innodb.test:81
update ignore t1 set id = id + 10, name = 'Ralph' where id < 4;
--#
-- source: suite/innodb/t/innodb.test:92
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  parent_id int(11) DEFAULT '0' NOT NULL,
  level tinyint(4) DEFAULT '0' NOT NULL,
  PRIMARY KEY (id),
  KEY parent_id (parent_id),
  KEY level (level)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:100
INSERT INTO t1 VALUES (1,0,0),(3,1,1),(4,1,1),(8,2,2),(9,2,2),(17,3,2),(22,4,2),(24,4,2),(28,5,2),(29,5,2),(30,5,2),(31,6,2),(32,6,2),(33,6,2),(203,7,2),(202,7,2),(20,3,2),(157,0,0),(193,5,2),(40,7,2),(2,1,1),(15,2,2),(6,1,1),(34,6,2),(35,6,2),(16,3,2),(7,1,1),(36,7,2),(18,3,2),(26,5,2),(27,5,2),(183,4,2),(38,7,2),(25,5,2),(37,7,2),(21,4,2),(19,3,2),(5,1,1),(179,5,2);
--#
-- source: suite/innodb/t/innodb.test:101
update t1 set parent_id=parent_id+100;
--#
-- source: suite/innodb/t/innodb.test:102
select * from t1 where parent_id=102;
--#
-- source: suite/innodb/t/innodb.test:103
update t1 set id=id+1000;
--#
-- source: suite/innodb/t/innodb.test:105
update t1 set id=1024 where id=1009;
--#
-- source: suite/innodb/t/innodb.test:108
update ignore t1 set id=id+1;
--#
-- source: suite/innodb/t/innodb.test:111
update ignore t1 set id=1023 where id=1010;
--#
-- source: suite/innodb/t/innodb.test:114
explain select level from t1 where level=1;
--#
-- source: suite/innodb/t/innodb.test:116
explain select level,id from t1 where level=1;
--#
-- source: suite/innodb/t/innodb.test:118
explain select level,id,parent_id from t1 where level=1;
--#
-- source: suite/innodb/t/innodb.test:119
select level,id from t1 where level=1;
--#
-- source: suite/innodb/t/innodb.test:120
select level,id,parent_id from t1 where level=1;
--#
-- source: suite/innodb/t/innodb.test:130
CREATE TABLE t1 (
  gesuchnr int(11) DEFAULT '0' NOT NULL,
  benutzer_id int(11) DEFAULT '0' NOT NULL,
  PRIMARY KEY (gesuchnr,benutzer_id)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:150
delete from t1 where a = 1;
--#
-- source: suite/innodb/t/innodb.test:156
create table t1 (a int,b varchar(20)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:157
insert into t1 values (1,""), (2,"testing");
--#
-- source: suite/innodb/t/innodb.test:161
create index skr on t1 (a);
--#
-- source: suite/innodb/t/innodb.test:162
insert into t1 values (3,""), (4,"testing");
--#
-- source: suite/innodb/t/innodb.test:171
create table t1 (a int,b varchar(20),key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:180
create table t1 (n int not null primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:184
select n, "after rollback" from t1;
--#
-- source: suite/innodb/t/innodb.test:187
select n, "after commit" from t1;
--#
-- source: suite/innodb/t/innodb.test:195
insert into t1 values (6);
--#
-- source: suite/innodb/t/innodb.test:204
savepoint `my_savepoint`;
--#
-- source: suite/innodb/t/innodb.test:205
insert into t1 values (7);
--#
-- source: suite/innodb/t/innodb.test:206
savepoint `savept2`;
--#
-- source: suite/innodb/t/innodb.test:209
savepoint savept3;
--#
-- source: suite/innodb/t/innodb.test:210
rollback to savepoint savept2;
--#
-- source: suite/innodb/t/innodb.test:212
rollback to savepoint savept3;
--#
-- source: suite/innodb/t/innodb.test:214
release savepoint `my_savepoint`;
--#
-- source: suite/innodb/t/innodb.test:217
rollback to savepoint `my_savepoint`;
--#
-- source: suite/innodb/t/innodb.test:220
insert into t1 values (8);
--#
-- source: suite/innodb/t/innodb.test:251
create table t1 ( id int NOT NULL PRIMARY KEY, nom varchar(64)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:253
insert into t1 values(1,'hamdouni');
--#
-- source: suite/innodb/t/innodb.test:254
select id as afterbegin_id,nom as afterbegin_nom from t1;
--#
-- source: suite/innodb/t/innodb.test:256
select id as afterrollback_id,nom as afterrollback_nom from t1;
--#
-- source: suite/innodb/t/innodb.test:258
insert into t1 values(2,'mysql');
--#
-- source: suite/innodb/t/innodb.test:259
select id as afterautocommit0_id,nom as afterautocommit0_nom from t1;
--#
-- source: suite/innodb/t/innodb.test:269
CREATE TABLE t1 (id char(8) not null primary key, val int not null) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:270
insert into t1 values ('pippo', 12);
--#
-- source: suite/innodb/t/innodb.test:274
delete from t1 where id = 'pippo';
--#
-- source: suite/innodb/t/innodb.test:294
create table t1 (a integer) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:297
create table t1 (b integer) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:309
CREATE TABLE t1 (ID INTEGER NOT NULL PRIMARY KEY, NAME VARCHAR(64)) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb.test:310
INSERT INTO t1 VALUES (1, 'Jochen');
--#
-- source: suite/innodb/t/innodb.test:315
CREATE TABLE t1 ( _userid VARCHAR(60) NOT NULL PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb.test:317
INSERT INTO t1  SET _userid='marc@anyware.co.uk';
--#
-- source: suite/innodb/t/innodb.test:321
SELECT _userid FROM t1 WHERE _userid='marc@anyware.co.uk';
--#
-- source: suite/innodb/t/innodb.test:328
CREATE TABLE t1 (
  user_id int(10) DEFAULT '0' NOT NULL,
  name varchar(100),
  phone varchar(100),
  ref_email varchar(100) DEFAULT '' NOT NULL,
  detail varchar(200),
  PRIMARY KEY (user_id,ref_email)
)engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:337
INSERT INTO t1 VALUES (10292,'sanjeev','29153373','sansh777@hotmail.com','xxx'),(10292,'shirish','2333604','shirish@yahoo.com','ddsds'),(10292,'sonali','323232','sonali@bolly.com','filmstar');
--#
-- source: suite/innodb/t/innodb.test:338
select * from t1 where user_id=10292;
--#
-- source: suite/innodb/t/innodb.test:339
INSERT INTO t1 VALUES (10291,'sanjeev','29153373','sansh777@hotmail.com','xxx'),(10293,'shirish','2333604','shirish@yahoo.com','ddsds');
--#
-- source: suite/innodb/t/innodb.test:341
select * from t1 where user_id>=10292;
--#
-- source: suite/innodb/t/innodb.test:342
select * from t1 where user_id>10292;
--#
-- source: suite/innodb/t/innodb.test:343
select * from t1 where user_id<10292;
--#
-- source: suite/innodb/t/innodb.test:350
CREATE TABLE t1 (a int not null, b int not null,c int not null,
key(a),primary key(a,b), unique(c),key(a),unique(b));
--#
-- source: suite/innodb/t/innodb.test:360
create table t1 (col1 int not null, col2 char(4) not null, primary key(col1));
--#
-- source: suite/innodb/t/innodb.test:362
insert into t1 values ('1','1'),('5','2'),('2','3'),('3','4'),('4','4');
--#
-- source: suite/innodb/t/innodb.test:365
update t1 set col2='7' where col1='4';
--#
-- source: suite/innodb/t/innodb.test:368
alter table t1 add co3 int not null;
--#
-- source: suite/innodb/t/innodb.test:371
update t1 set col2='9' where col1='2';
--#
-- source: suite/innodb/t/innodb.test:380
create table t1 (a int not null , b int, primary key (a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:381
create table t2 (a int not null , b int, primary key (a)) engine = myisam;
--#
-- source: suite/innodb/t/innodb.test:382
insert into t1 VALUES (1,3) , (2,3), (3,3);
--#
-- source: suite/innodb/t/innodb.test:388
delete from t1 where b = 3;
--#
-- source: suite/innodb/t/innodb.test:402
CREATE TABLE t1 (
  user_name varchar(12),
  password text,
  subscribed char(1),
  user_id int(11) DEFAULT '0' NOT NULL,
  quota bigint(20),
  weight double,
  access_date date,
  access_time time,
  approved datetime,
  dummy_primary_key int(11) NOT NULL auto_increment,
  PRIMARY KEY (dummy_primary_key)
) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb.test:415
INSERT INTO t1 VALUES ('user_0','somepassword','N',0,0,0,'2000-09-07','23:06:59','2000-09-07 23:06:59',1);
--#
-- source: suite/innodb/t/innodb.test:416
INSERT INTO t1 VALUES ('user_1','somepassword','Y',1,1,1,'2000-09-07','23:06:59','2000-09-07 23:06:59',2);
--#
-- source: suite/innodb/t/innodb.test:417
INSERT INTO t1 VALUES ('user_2','somepassword','N',2,2,1.4142135623731,'2000-09-07','23:06:59','2000-09-07 23:06:59',3);
--#
-- source: suite/innodb/t/innodb.test:418
INSERT INTO t1 VALUES ('user_3','somepassword','Y',3,3,1.7320508075689,'2000-09-07','23:06:59','2000-09-07 23:06:59',4);
--#
-- source: suite/innodb/t/innodb.test:419
INSERT INTO t1 VALUES ('user_4','somepassword','N',4,4,2,'2000-09-07','23:06:59','2000-09-07 23:06:59',5);
--#
-- source: suite/innodb/t/innodb.test:420
select  user_name, password , subscribed, user_id, quota, weight, access_date, access_time, approved, dummy_primary_key from t1 order by user_name;
--#
-- source: suite/innodb/t/innodb.test:427
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  parent_id int(11) DEFAULT '0' NOT NULL,
  level tinyint(4) DEFAULT '0' NOT NULL,
  KEY (id),
  KEY parent_id (parent_id),
  KEY level (level)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:435
INSERT INTO t1 VALUES (1,0,0),(3,1,1),(4,1,1),(8,2,2),(9,2,2),(17,3,2),(22,4,2),(24,4,2),(28,5,2),(29,5,2),(30,5,2),(31,6,2),(32,6,2),(33,6,2),(203,7,2),(202,7,2),(20,3,2),(157,0,0),(193,5,2),(40,7,2),(2,1,1),(15,2,2),(6,1,1),(34,6,2),(35,6,2),(16,3,2),(7,1,1),(36,7,2),(18,3,2),(26,5,2),(27,5,2),(183,4,2),(38,7,2),(25,5,2),(37,7,2),(21,4,2),(19,3,2),(5,1,1);
--#
-- source: suite/innodb/t/innodb.test:436
INSERT INTO t1 values (179,5,2);
--#
-- source: suite/innodb/t/innodb.test:455
select level,id from t1 where level=1 order by id;
--#
-- source: suite/innodb/t/innodb.test:456
delete from t1 where level=1;
--#
-- source: suite/innodb/t/innodb.test:464
CREATE TABLE t1 (
   sca_code char(6) NOT NULL,
   cat_code char(6) NOT NULL,
   sca_desc varchar(50),
   lan_code char(2) NOT NULL,
   sca_pic varchar(100),
   sca_sdesc varchar(50),
   sca_sch_desc varchar(16),
   PRIMARY KEY (sca_code, cat_code, lan_code),
   INDEX sca_pic (sca_pic)
) engine = innodb ;
--#
-- source: suite/innodb/t/innodb.test:476
INSERT INTO t1 ( sca_code, cat_code, sca_desc, lan_code, sca_pic, sca_sdesc, sca_sch_desc) VALUES ( 'PD', 'J', 'PENDANT', 'EN', NULL, NULL, 'PENDANT'),( 'RI', 'J', 'RING', 'EN', NULL, NULL, 'RING'),( 'QQ', 'N', 'RING', 'EN', 'not null', NULL, 'RING');
--#
-- source: suite/innodb/t/innodb.test:477
select count(*) from t1 where sca_code = 'PD';
--#
-- source: suite/innodb/t/innodb.test:478
select count(*) from t1 where sca_code <= 'PD';
--#
-- source: suite/innodb/t/innodb.test:479
select count(*) from t1 where sca_pic is null;
--#
-- source: suite/innodb/t/innodb.test:481
select count(*) from t1 where sca_code='PD' and sca_pic is null;
--#
-- source: suite/innodb/t/innodb.test:482
select count(*) from t1 where cat_code='E';
--#
-- source: suite/innodb/t/innodb.test:486
select count(*) from t1 where sca_pic >= 'n';
--#
-- source: suite/innodb/t/innodb.test:487
select sca_pic from t1 where sca_pic is null;
--#
-- source: suite/innodb/t/innodb.test:488
update t1 set sca_pic="test" where sca_pic is null;
--#
-- source: suite/innodb/t/innodb.test:489
delete from t1 where sca_code='pd';
--#
-- source: suite/innodb/t/innodb.test:496
CREATE TABLE t1 (a int not null, b timestamp not null default
current_timestamp on update current_timestamp, primary key (a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:498
insert into t1 (a) values(1),(2),(3);
--#
-- source: suite/innodb/t/innodb.test:499
select t1.a from t1 natural join t1 as t2 where t1.b >= @a order by t1.a;
--#
-- source: suite/innodb/t/innodb.test:500
select a from t1 natural join t1 as t2 where b >= @a order by a;
--#
-- source: suite/innodb/t/innodb.test:501
update t1 set a=5 where a=1;
--#
-- source: suite/innodb/t/innodb.test:508
create table t1 (a varchar(100) not null, primary key(a), b int not null) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:509
insert into t1 values("hello",1),("world",2);
--#
-- source: suite/innodb/t/innodb.test:510
select * from t1 order by b desc;
--#
-- source: suite/innodb/t/innodb.test:519
create table t1 (i int, j int ) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb.test:521
select * from t1 where i=1 and j=2;
--#
-- source: suite/innodb/t/innodb.test:522
create index ax1 on t1 (i,j);
--#
-- source: suite/innodb/t/innodb.test:530
CREATE TABLE t1 (
  a int3 unsigned NOT NULL,
  b int1 unsigned NOT NULL,
  UNIQUE (a, b)
) ENGINE = innodb;
--#
-- source: suite/innodb/t/innodb.test:537
SELECT MIN(B),MAX(b) FROM t1 WHERE t1.a = 1;
--#
-- source: suite/innodb/t/innodb.test:545
create table t1 (a int  primary key,b int, c int, d int, e int, f int, g int, h int, i int, j int, k int, l int, m int, n int, o int, p int, q int, r int, s int, t int, u int, v int, w int, x int, y int, z int, a1 int, a2 int, a3 int, a4 int, a5 int, a6 int, a7 int, a8 int, a9 int, b1 int, b2 int, b3 int, b4 int, b5 int, b6 int) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:546
insert into t1 values (1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1);
--#
-- source: suite/innodb/t/innodb.test:548
explain select * from t1 where a > 0 and a < 50;
--#
-- source: suite/innodb/t/innodb.test:555
create table t1 (id int NOT NULL,id2 int NOT NULL,id3 int NOT NULL,dummy1 char(30),primary key (id,id2),index index_id3 (id3)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:556
insert into t1 values (0,0,0,'ABCDEFGHIJ'),(2,2,2,'BCDEFGHIJK'),(1,1,1,'CDEFGHIJKL');
--#
-- source: suite/innodb/t/innodb.test:559
insert into t1 values (99,1,2,'D'),(1,1,2,'D');
--#
-- source: suite/innodb/t/innodb.test:560
select id from t1;
--#
-- source: suite/innodb/t/innodb.test:572
insert ignore into t1 values (100,1,2,'D'),(1,1,99,'D');
--#
-- source: suite/innodb/t/innodb.test:574
select id,id3 from t1;
--#
-- source: suite/innodb/t/innodb.test:581
create table t1 (a char(20), unique (a(5))) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:583
create table t1 (a char(20), index (a(5))) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:591
create temporary table t1 (a int not null auto_increment, primary key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:592
insert into t1 values (NULL),(NULL),(NULL);
--#
-- source: suite/innodb/t/innodb.test:603
create table t1
 (
  id int auto_increment primary key,
  name varchar(32) not null,
  value text not null,
  uid int not null,
  unique key(name,uid)
 ) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:611
insert into t1 values (1,'one','one value',101),
 (2,'two','two value',102),(3,'three','three value',103);
--#
-- source: suite/innodb/t/innodb.test:614
replace into t1 (value,name,uid) values ('other value','two',102);
--#
-- source: suite/innodb/t/innodb.test:615
delete from t1 where uid=102;
--#
-- source: suite/innodb/t/innodb.test:629
create table mysqltest.t1 (a int not null) engine= innodb;
--#
-- source: suite/innodb/t/innodb.test:631
create table mysqltest.t2 (a int not null) engine= myisam;
--#
-- source: suite/innodb/t/innodb.test:632
insert into mysqltest.t2 values(1);
--#
-- source: suite/innodb/t/innodb.test:633
create table mysqltest.t3 (a int not null) engine= heap;
--#
-- source: suite/innodb/t/innodb.test:634
insert into mysqltest.t3 values(1);
--#
-- source: suite/innodb/t/innodb.test:646
create table t1 (a int not null) engine= innodb;
--#
-- source: suite/innodb/t/innodb.test:679
create table t1 (a int not null, b int not null, c int not null, primary key (a),key(b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:703
create table t1 (t int not null default 1, key (t)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:713
CREATE TABLE t1 (
  number bigint(20) NOT NULL default '0',
  cname char(15) NOT NULL default '',
  carrier_id smallint(6) NOT NULL default '0',
  privacy tinyint(4) NOT NULL default '0',
  last_mod_date timestamp NOT NULL,
  last_mod_id smallint(6) NOT NULL default '0',
  last_app_date timestamp NOT NULL,
  last_app_id smallint(6) default '-1',
  version smallint(6) NOT NULL default '0',
  assigned_scps int(11) default '0',
  status tinyint(4) default '0'
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:728
INSERT INTO t1 VALUES (4077711111,'SeanWheeler',90,2,20020111112846,500,00000000000000,-1,2,3,1);
--#
-- source: suite/innodb/t/innodb.test:729
INSERT INTO t1 VALUES (9197722223,'berry',90,3,20020111112809,500,20020102114532,501,4,10,0);
--#
-- source: suite/innodb/t/innodb.test:730
INSERT INTO t1 VALUES (650,'San Francisco',0,0,20011227111336,342,00000000000000,-1,1,24,1);
--#
-- source: suite/innodb/t/innodb.test:731
INSERT INTO t1 VALUES (302467,'Sue\'s Subshop',90,3,20020109113241,500,20020102115111,501,7,24,0);
--#
-- source: suite/innodb/t/innodb.test:732
INSERT INTO t1 VALUES (6014911113,'SudzCarwash',520,1,20020102115234,500,20020102115259,501,33,32768,0);
--#
-- source: suite/innodb/t/innodb.test:733
INSERT INTO t1 VALUES (333,'tubs',99,2,20020109113440,501,20020109113440,500,3,10,0);
--#
-- source: suite/innodb/t/innodb.test:734
CREATE TABLE t2 (
  number bigint(20) NOT NULL default '0',
  cname char(15) NOT NULL default '',
  carrier_id smallint(6) NOT NULL default '0',
  privacy tinyint(4) NOT NULL default '0',
  last_mod_date timestamp NOT NULL,
  last_mod_id smallint(6) NOT NULL default '0',
  last_app_date timestamp NOT NULL,
  last_app_id smallint(6) default '-1',
  version smallint(6) NOT NULL default '0',
  assigned_scps int(11) default '0',
  status tinyint(4) default '0'
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:747
INSERT INTO t2 VALUES (4077711111,'SeanWheeler',0,2,20020111112853,500,00000000000000,-1,2,3,1);
--#
-- source: suite/innodb/t/innodb.test:748
INSERT INTO t2 VALUES (9197722223,'berry',90,3,20020111112818,500,20020102114532,501,4,10,0);
--#
-- source: suite/innodb/t/innodb.test:749
INSERT INTO t2 VALUES (650,'San Francisco',90,0,20020109113158,342,00000000000000,-1,1,24,1);
--#
-- source: suite/innodb/t/innodb.test:750
INSERT INTO t2 VALUES (333,'tubs',99,2,20020109113453,501,20020109113453,500,3,10,0);
--#
-- source: suite/innodb/t/innodb.test:755
delete t1, t2 from t1 left join t2 on t1.number=t2.number where (t1.carrier_id=90 and t1.number=t2.number) or (t2.carrier_id=90 and t1.number=t2.number) or  (t1.carrier_id=90 and t2.number is null);
--#
-- source: suite/innodb/t/innodb.test:774
SELECT @@transaction_isolation,@@global.transaction_isolation;
--#
-- source: suite/innodb/t/innodb.test:775
insert into t1 (code, name) values (1, 'Tim'), (1, 'Monty'), (2, 'David');
--#
-- source: suite/innodb/t/innodb.test:781
insert into t1 (code, name) values (2, 'Erik'), (3, 'Sasha');
--#
-- source: suite/innodb/t/innodb.test:788
insert into t1 (code, name) values (3, 'Jeremy'), (4, 'Matt');
--#
-- source: suite/innodb/t/innodb.test:796
create table t1 (n int(10), d int(10)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:797
create table t2 (n int(10), d int(10)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:818
CREATE TABLE t2 (a int, PRIMARY KEY (a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:830
delete t2 from t2;
--#
-- source: suite/innodb/t/innodb.test:834
select count(*) from t2  ;
--#
-- source: suite/innodb/t/innodb.test:891
create table t1 (a varchar(10) not null) engine=myisam;
--#
-- source: suite/innodb/t/innodb.test:892
create table t2 (b varchar(10) not null unique) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:893
select t1.a from t1,t2 where t1.a=t2.b;
--#
-- source: suite/innodb/t/innodb.test:895
create table t1 (a int not null, b int, primary key (a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:896
create table t2 (a int not null, b int, primary key (a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:897
insert into t1 values (10, 20);
--#
-- source: suite/innodb/t/innodb.test:898
insert into t2 values (10, 20);
--#
-- source: suite/innodb/t/innodb.test:899
update t1, t2 set t1.b = 150, t2.b = t1.b where t2.a = t1.a and t1.a = 10;
--#
-- source: suite/innodb/t/innodb.test:907
CREATE TABLE t2 (id INT PRIMARY KEY, t1_id INT, INDEX par_ind (t1_id), FOREIGN KEY (t1_id) REFERENCES t1(id)  ON DELETE CASCADE ) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb.test:908
insert into t1 set id=1;
--#
-- source: suite/innodb/t/innodb.test:909
insert into t2 set id=1, t1_id=1;
--#
-- source: suite/innodb/t/innodb.test:910
delete t1,t2 from t1,t2 where t1.id=t2.t1_id;
--#
-- source: suite/innodb/t/innodb.test:916
CREATE TABLE t1(id INT NOT NULL,  PRIMARY KEY (id)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb.test:917
CREATE TABLE t2(id  INT PRIMARY KEY, t1_id INT, INDEX par_ind (t1_id)  ) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb.test:919
INSERT INTO t2 VALUES(1, 1);
--#
-- source: suite/innodb/t/innodb.test:922
UPDATE t1,t2 SET t1.id=t1.id+1, t2.t1_id=t1.id+1;
--#
-- source: suite/innodb/t/innodb.test:925
UPDATE t1,t2 SET t1.id=t1.id+1 where t1.id!=t2.id;
--#
-- source: suite/innodb/t/innodb.test:936
CREATE TABLE t1 (id CHAR(15) NOT NULL, value CHAR(40) NOT NULL, PRIMARY KEY(id)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:938
CREATE TABLE t2 (id CHAR(15) NOT NULL, value CHAR(40) NOT NULL, PRIMARY KEY(id)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:940
CREATE TABLE t3 (id1 CHAR(15) NOT NULL, id2 CHAR(15) NOT NULL, PRIMARY KEY(id1, id2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:942
INSERT INTO t3 VALUES("my-test-1", "my-test-2");
--#
-- source: suite/innodb/t/innodb.test:945
INSERT INTO t1 VALUES("this-key", "will disappear");
--#
-- source: suite/innodb/t/innodb.test:946
INSERT INTO t2 VALUES("this-key", "will also disappear");
--#
-- source: suite/innodb/t/innodb.test:947
DELETE FROM t3 WHERE id1="my-test-1";
--#
-- source: suite/innodb/t/innodb.test:964
SELECT * FROM t3 WHERE id1="my-test-1" LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb.test:973
CREATE TABLE t1 (a int not null primary key, b int not null, unique (b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:976
UPDATE t1 set a=a+100 where b between 2 and 3 and a < 1000;
--#
-- source: suite/innodb/t/innodb.test:981
CREATE TABLE t2 (   NEXT_T         BIGINT NOT NULL PRIMARY KEY) ENGINE=MyISAM;
--#
-- source: suite/innodb/t/innodb.test:982
CREATE TABLE t1 (  B_ID           INTEGER NOT NULL PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:984
INSERT INTO t1 ( B_ID ) VALUES ( 1 );
--#
-- source: suite/innodb/t/innodb.test:985
INSERT INTO t2 ( NEXT_T ) VALUES ( 1 );
--#
-- source: suite/innodb/t/innodb.test:989
create table t1  ( pk         int primary key,    parent     int not null,    child      int not null,       index (parent)  ) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:990
insert into t1 values   (1,0,4),  (2,1,3),  (3,2,1),  (4,1,2);
--#
-- source: suite/innodb/t/innodb.test:991
select distinct  parent,child   from t1   order by parent, child;
--#
-- source: suite/innodb/t/innodb.test:997
create table t1 (a int not null auto_increment primary key, b int, c int, key(c)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:998
create table t2 (a int not null auto_increment primary key, b int);
--#
-- source: suite/innodb/t/innodb.test:999
insert into t1 (b) values (null),(null),(null),(null),(null),(null),(null);
--#
-- source: suite/innodb/t/innodb.test:1000
insert into t2 (a) select b from t1;
--#
-- source: suite/innodb/t/innodb.test:1003
insert into t1 (a) select b from t2;
--#
-- source: suite/innodb/t/innodb.test:1012
explain select * from t1 where c between 1 and 2500;
--#
-- source: suite/innodb/t/innodb.test:1013
update t1 set c=a;
--#
-- source: suite/innodb/t/innodb.test:1022
create table t1 (id int primary key auto_increment, fk int, index index_fk (fk)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1024
insert into t1 (id) values (null),(null),(null),(null),(null);
--#
-- source: suite/innodb/t/innodb.test:1025
update t1 set fk=69 where fk is null order by id limit 1;
--#
-- source: suite/innodb/t/innodb.test:1053
create table t2 (c char(8) not null, b char(8) not null, a char(8) not null, primary key(a,b,c)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1064
create table t1 (a integer auto_increment primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1075
CREATE TABLE t1 (`id 1` INT NOT NULL, PRIMARY KEY (`id 1`)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb.test:1076
CREATE TABLE t2 (id INT PRIMARY KEY, t1_id INT, INDEX par_ind (t1_id), FOREIGN KEY (`t1_id`) REFERENCES `t1`(`id 1`)  ON DELETE CASCADE ) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb.test:1084
create table `t1` (`id` int( 11 ) not null  ,primary key ( `id` )) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1085
insert into `t1`values ( 1 ) ;
--#
-- source: suite/innodb/t/innodb.test:1086
create table `t2` (`id` int( 11 ) not null default '0',unique key `id` ( `id` ) ,constraint `t1_id_fk` foreign key ( `id` ) references `t1` (`id` )) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1087
insert into `t2`values ( 1 ) ;
--#
-- source: suite/innodb/t/innodb.test:1088
create table `t3` (`id` int( 11 ) not null default '0',key `id` ( `id` ) ,constraint `t2_id_fk` foreign key ( `id` ) references `t2` (`id` )) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1089
insert into `t3`values ( 1 ) ;
--#
-- source: suite/innodb/t/innodb.test:1091
delete t3,t2,t1 from t1,t2,t3 where t1.id =1 and t2.id = t1.id and t3.id = t2.id;
--#
-- source: suite/innodb/t/innodb.test:1093
update t1,t2,t3 set t3.id=5, t2.id=6, t1.id=7  where t1.id =1 and t2.id = t1.id and t3.id = t2.id;
--#
-- source: suite/innodb/t/innodb.test:1095
update t3 set  t3.id=7  where t1.id =1 and t2.id = t1.id and t3.id = t2.id;
--#
-- source: suite/innodb/t/innodb.test:1101
CREATE TABLE t1 (
        c1 VARCHAR(8), c2 VARCHAR(8),
	PRIMARY KEY (c1, c2)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1106
CREATE TABLE t2 (
        c0 INT PRIMARY KEY,
        c1 VARCHAR(8) UNIQUE,
        FOREIGN KEY (c1) REFERENCES t1 (c1) ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1112
INSERT INTO t1 VALUES ('old', 'somevalu'), ('other', 'anyvalue');
--#
-- source: suite/innodb/t/innodb.test:1113
INSERT INTO t2 VALUES (10, 'old'), (20, 'other');
--#
-- source: suite/innodb/t/innodb.test:1115
UPDATE t1 SET c1 = 'other' WHERE c1 = 'old';
--#
-- source: suite/innodb/t/innodb.test:1123
create table t1(
	id int primary key,
	pid int,
	index(pid),
	foreign key(pid) references t1(id) on delete cascade) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1128
insert into t1 values(0,0),(1,0),(2,1),(3,2),(4,3),(5,4),(6,5),(7,6),
(8,7),(9,8),(10,9),(11,10),(12,11),(13,12),(14,13),(15,14);
--#
-- source: suite/innodb/t/innodb.test:1132
delete from t1 where id=0;
--#
-- source: suite/innodb/t/innodb.test:1133
delete from t1 where id=15;
--#
-- source: suite/innodb/t/innodb.test:1142
CREATE TABLE t1 (col1 int(1))ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1143
CREATE TABLE t2 (col1 int(1),stamp TIMESTAMP,INDEX stamp_idx
(stamp))ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1147
insert ignore into t2 values (1, 20020204130000),(2, 20020204130000),(4,20020204310000 ),(5,20020204230000);
--#
-- source: suite/innodb/t/innodb.test:1148
SELECT col1 FROM t1 UNION SELECT col1 FROM t2 WHERE stamp <
'20020204120000' GROUP BY col1;
--#
-- source: suite/innodb/t/innodb.test:1156
CREATE TABLE t1 (
  `id` int(10) unsigned NOT NULL auto_increment,
  `id_object` int(10) unsigned default '0',
  `id_version` int(10) unsigned NOT NULL default '1',
  `label` varchar(100) NOT NULL default '',
  `description` text,
  PRIMARY KEY  (`id`),
  KEY `id_object` (`id_object`),
  KEY `id_version` (`id_version`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1167
INSERT INTO t1 VALUES("6", "3382", "9", "Test", NULL), ("7", "102", "5", "Le Pekin (Test)", NULL),("584", "1794", "4", "Test de resto", NULL),("837", "1822", "6", "Test 3", NULL),("1119", "3524", "1", "Societe Test", NULL),("1122", "3525", "1", "Fournisseur Test", NULL);
--#
-- source: suite/innodb/t/innodb.test:1169
CREATE TABLE t2 (
  `id` int(10) unsigned NOT NULL auto_increment,
  `id_version` int(10) unsigned NOT NULL default '1',
  PRIMARY KEY  (`id`),
  KEY `id_version` (`id_version`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1176
INSERT INTO t2 VALUES("3524", "1"),("3525", "1"),("1794", "4"),("102", "5"),("1822", "6"),("3382", "9");
--#
-- source: suite/innodb/t/innodb.test:1178
SELECT t2.id, t1.`label` FROM t2 INNER JOIN
(SELECT t1.id_object as id_object FROM t1 WHERE t1.`label` LIKE '%test%') AS lbl
ON (t2.id = lbl.id_object) INNER JOIN t1 ON (t2.id = t1.id_object) ORDER BY 1;
--#
-- source: suite/innodb/t/innodb.test:1183
create table t1 (a int, b varchar(200), c text not null) checksum=1 engine=myisam;
--#
-- source: suite/innodb/t/innodb.test:1184
create table t2 (a int, b varchar(200), c text not null) checksum=0 engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1185
create table t3 (a int, b varchar(200), c text not null) checksum=1 engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1199
create table t1 (id int,  name char(10) not null,  name2 char(10) not null) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1200
insert into t1 values(1,'first','fff'),(2,'second','sss'),(3,'third','ttt');
--#
-- source: suite/innodb/t/innodb.test:1201
select trim(name2) from t1  union all  select trim(name) from t1 union all select trim(id) from t1;
--#
-- source: suite/innodb/t/innodb.test:1216
create table t1 (id int(11) not null, id2 int(11) not null, unique(id,id2)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1217
create table t2 (id int(11) not null, constraint t1_id_fk foreign key ( id ) references t1 (id)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1220
create index id on t2 (id);
--#
-- source: suite/innodb/t/innodb.test:1222
create index id2 on t2 (id);
--#
-- source: suite/innodb/t/innodb.test:1224
drop index id2 on t2;
--#
-- source: suite/innodb/t/innodb.test:1226
drop index id on t2;
--#
-- source: suite/innodb/t/innodb.test:1230
create table t2 (id int(11) not null, id2 int(11) not null, constraint t1_id_fk foreign key (id,id2) references t1 (id,id2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1232
create unique index id on t2 (id,id2);
--#
-- source: suite/innodb/t/innodb.test:1237
create table t2 (id int(11) not null, id2 int(11) not null, unique (id,id2),constraint t1_id_fk foreign key (id2,id) references t1 (id,id2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1241
create table t2 (id int(11) not null, id2 int(11) not null, unique (id,id2), constraint t1_id_fk foreign key (id) references t1 (id)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1249
create table t2 (id int(11) not null auto_increment, id2 int(11) not null, constraint t1_id_fk foreign key (id) references t1 (id), primary key (id), index (id,id2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1253
create table t2 (id int(11) not null auto_increment, id2 int(11) not null, constraint t1_id_fk foreign key (id) references t1 (id)) engine= innodb;
--#
-- source: suite/innodb/t/innodb.test:1262
create table t2 (id int(11) not null, id2 int(11) not null, constraint t1_id_fk foreign key (id2,id) references t1 (id)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1266
create table t2 (a int auto_increment primary key, b int, index(b), foreign key (b) references t1(id), unique(b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1269
create table t2 (a int auto_increment primary key, b int, foreign key (b) references t1(id), foreign key (b) references t1(id), unique(b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1279
create table t1 (c char(10), index (c,c)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1281
create table t1 (c1 char(10), c2 char(10), index (c1,c2,c1)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1283
create table t1 (c1 char(10), c2 char(10), index (c1,c1,c2)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1285
create table t1 (c1 char(10), c2 char(10), index (c2,c1,c1)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1286
create table t1 (c1 char(10), c2 char(10)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1321
CREATE TABLE t1 (a_id tinyint(4) NOT NULL default '0', PRIMARY KEY  (a_id)) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb.test:1323
CREATE TABLE t2 (b_id tinyint(4) NOT NULL default '0',b_a tinyint(4) NOT NULL default '0', PRIMARY KEY  (b_id), KEY  (b_a),
                CONSTRAINT fk_b_a FOREIGN KEY (b_a) REFERENCES t1 (a_id) ON DELETE CASCADE ON UPDATE NO ACTION) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb.test:1326
INSERT INTO t2 VALUES (1,1),(2,1),(3,1),(4,2),(5,2);
--#
-- source: suite/innodb/t/innodb.test:1328
SELECT * FROM (SELECT t1.*,GROUP_CONCAT(t2.b_id SEPARATOR ',') as b_list FROM (t1 LEFT JOIN (t2) on t1.a_id = t2.b_a) GROUP BY t1.a_id ) AS xyz;
--#
-- source: suite/innodb/t/innodb.test:1336
create temporary table t1 (a int) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1354
create table t1 (a int not null, b int not null, c blob not null, d int not null, e int, primary key (a,b,c(255),d)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1355
insert into t1 values (2,2,"b",2,2),(1,1,"a",1,1),(3,3,"ab",3,3);
--#
-- source: suite/innodb/t/innodb.test:1359
select * from t1 order by a,b,c,d;
--#
-- source: suite/innodb/t/innodb.test:1360
explain select * from t1 order by a,b,c,d;
--#
-- source: suite/innodb/t/innodb.test:1367
create table t1 (a char(1), b char(1), key(a, b)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1368
insert into t1 values ('8', '6'), ('4', '7');
--#
-- source: suite/innodb/t/innodb.test:1370
select min(b) from t1 where a='8';
--#
-- source: suite/innodb/t/innodb.test:1379
create table t1 (x bigint unsigned not null primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1380
insert into t1(x) values (0xfffffffffffffff0),(0xfffffffffffffff1);
--#
-- source: suite/innodb/t/innodb.test:1382
select count(*) from t1 where x>0;
--#
-- source: suite/innodb/t/innodb.test:1383
select count(*) from t1 where x=0;
--#
-- source: suite/innodb/t/innodb.test:1384
select count(*) from t1 where x<0;
--#
-- source: suite/innodb/t/innodb.test:1385
select count(*) from t1 where x < -16;
--#
-- source: suite/innodb/t/innodb.test:1386
select count(*) from t1 where x = -16;
--#
-- source: suite/innodb/t/innodb.test:1387
explain select count(*) from t1 where x > -16;
--#
-- source: suite/innodb/t/innodb.test:1388
select count(*) from t1 where x > -16;
--#
-- source: suite/innodb/t/innodb.test:1389
select * from t1 where x > -16;
--#
-- source: suite/innodb/t/innodb.test:1390
select count(*) from t1 where x = 18446744073709551601;
--#
-- source: suite/innodb/t/innodb.test:1398
SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_buffer_pool_pages_total';
--#
-- source: suite/innodb/t/innodb.test:1400
SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_page_size';
--#
-- source: suite/innodb/t/innodb.test:1401
SELECT sum(variable_value) - @innodb_rows_deleted_orig FROM performance_schema.global_status WHERE LOWER(variable_name) like 'innodb%_rows_deleted';
--#
-- source: suite/innodb/t/innodb.test:1402
SELECT sum(variable_value) - @innodb_rows_inserted_orig FROM performance_schema.global_status WHERE LOWER(variable_name) like 'innodb%_rows_inserted';
--#
-- source: suite/innodb/t/innodb.test:1403
SELECT sum(variable_value) - @innodb_rows_updated_orig FROM performance_schema.global_status WHERE LOWER(variable_name) like 'innodb%_rows_updated';
--#
-- source: suite/innodb/t/innodb.test:1408
SELECT variable_value - @innodb_row_lock_waits_orig FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_waits';
--#
-- source: suite/innodb/t/innodb.test:1409
SELECT variable_value - @innodb_row_lock_current_waits_orig FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_current_waits';
--#
-- source: suite/innodb/t/innodb.test:1410
SELECT variable_value - @innodb_row_lock_time_orig FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_time';
--#
-- source: suite/innodb/t/innodb.test:1411
SELECT variable_value - @innodb_row_lock_time_max_orig FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_time_max';
--#
-- source: suite/innodb/t/innodb.test:1412
SELECT variable_value - @innodb_row_lock_time_avg_orig FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_time_avg';
--#
-- source: suite/innodb/t/innodb.test:1435
create table t1 (v varchar(65530), key(v)) charset latin1 ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/innodb.test:1447
create table t1 (v varchar(16384)) charset latin1 engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1464
CREATE TABLE t1 ( `a` int(11) NOT NULL auto_increment, `b` int(11) default NULL,PRIMARY KEY  (`a`),UNIQUE KEY `b` (`b`)) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb.test:1478
create table t1 (rowid int not null auto_increment, val int not null,primary
key (rowid), unique(val)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1491
create table t1 (a int not null auto_increment primary key, val int) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1495
insert into t1 (val) values (3);
--#
-- source: suite/innodb/t/innodb.test:1499
insert into t1 values (2, 2);
--#
-- source: suite/innodb/t/innodb.test:1507
CREATE TABLE t1 (GRADE DECIMAL(4) NOT NULL, PRIMARY KEY (GRADE)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb.test:1509
INSERT INTO t1 (GRADE) VALUES (151),(252),(343);
--#
-- source: suite/innodb/t/innodb.test:1510
SELECT GRADE  FROM t1 WHERE GRADE > 160 AND GRADE < 300;
--#
-- source: suite/innodb/t/innodb.test:1511
SELECT GRADE  FROM t1 WHERE GRADE= 151;
--#
-- source: suite/innodb/t/innodb.test:1517
create table t1 (f1 varchar(10), f2 varchar(10), primary key (f1,f2)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1518
create table t2 (f3 varchar(10), f4 varchar(10), key (f4)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1519
insert into t2 values ('aa','cc');
--#
-- source: suite/innodb/t/innodb.test:1520
insert into t1 values ('aa','bb'),('aa','cc');
--#
-- source: suite/innodb/t/innodb.test:1521
delete t1 from t1,t2 where f1=f3 and f4='cc';
--#
-- source: suite/innodb/t/innodb.test:1530
CREATE TABLE t1 (
id INTEGER NOT NULL AUTO_INCREMENT, PRIMARY KEY (id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1534
INSERT INTO t1 (id) VALUES (NULL);
--#
-- source: suite/innodb/t/innodb.test:1549
CREATE TABLE t1
(
 id INT PRIMARY KEY
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1555
CREATE TEMPORARY TABLE t2
(
 id INT NOT NULL PRIMARY KEY,
 b INT,
 FOREIGN KEY (b) REFERENCES test.t1(id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1568
create table t1 (col1 varchar(2000), index (col1(767)))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1572
create table t2 (col1 char(255), index (col1))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1574
create table t3 (col1 binary(255), index (col1))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1576
create table t4 (col1 varchar(767), index (col1))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1578
create table t5 (col1 varchar(767) primary key)
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1580
create table t6 (col1 varbinary(767) primary key)
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1582
create table t7 (col1 text, index(col1(767)))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1584
create table t8 (col1 blob, index(col1(767)))
 character set = latin1 engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1589
drop table t1, t2, t3, t4, t5, t6, t7, t8;
--#
-- source: suite/innodb/t/innodb.test:1600
CREATE TABLE t2
(
 v INT,
 CONSTRAINT c1 FOREIGN KEY (v) REFERENCES t1(id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1613
DELETE FROM t1 WHERE id = 1;
--#
-- source: suite/innodb/t/innodb.test:1637
insert into t1 values(3);
--#
-- source: suite/innodb/t/innodb.test:1674
create table t2 (a int primary key, b int, foreign key (b) references t1(a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1676
create table t1(a char(10) primary key, b varchar(20)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1684
create table t1(a varchar(10) primary key) engine = innodb DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb.test:1686
create table t2 (a varchar(10), foreign key (a) references t1(a)) engine = innodb DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb.test:1693
create table t2 (a varchar(10), foreign key (a) references t1(a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1694
create table t1(a varchar(10) primary key) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1703
create table t2 (a varchar(10), foreign key (a) references t1(a)) engine = innodb DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb.test:1713
create table t3(a varchar(10) primary key) engine = innodb DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb.test:1717
drop table t2,t3;
--#
-- source: suite/innodb/t/innodb.test:1721
create table t1(a int primary key) row_format=redundant engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1723
create table t3(a int primary key) row_format=compact engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1729
insert into t2 values(2);
--#
-- source: suite/innodb/t/innodb.test:1731
insert into t4 values(2);
--#
-- source: suite/innodb/t/innodb.test:1733
insert into t4 values(1);
--#
-- source: suite/innodb/t/innodb.test:1735
update t1 set a=2;
--#
-- source: suite/innodb/t/innodb.test:1737
update t2 set a=2;
--#
-- source: suite/innodb/t/innodb.test:1739
update t3 set a=2;
--#
-- source: suite/innodb/t/innodb.test:1741
update t4 set a=2;
--#
-- source: suite/innodb/t/innodb.test:1753
drop table t4,t3,t2,t1;
--#
-- source: suite/innodb/t/innodb.test:1763
create table t1 (s1 varbinary(2),primary key (s1)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1764
create table t2 (s1 binary(2),primary key (s1)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1765
create table t3 (s1 varchar(2) binary,primary key (s1)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1766
create table t4 (s1 char(2) binary,primary key (s1)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1768
insert into t1 values (0x41),(0x4120),(0x4100);
--#
-- source: suite/innodb/t/innodb.test:1770
insert into t2 values (0x41),(0x4120),(0x4100);
--#
-- source: suite/innodb/t/innodb.test:1771
insert into t2 values (0x41),(0x4120);
--#
-- source: suite/innodb/t/innodb.test:1773
insert into t3 values (0x41),(0x4120),(0x4100);
--#
-- source: suite/innodb/t/innodb.test:1774
insert into t3 values (0x41),(0x4100);
--#
-- source: suite/innodb/t/innodb.test:1776
insert into t4 values (0x41),(0x4120),(0x4100);
--#
-- source: suite/innodb/t/innodb.test:1777
insert into t4 values (0x41),(0x4100);
--#
-- source: suite/innodb/t/innodb.test:1779
select hex(s1) from t2;
--#
-- source: suite/innodb/t/innodb.test:1780
select hex(s1) from t3;
--#
-- source: suite/innodb/t/innodb.test:1781
select hex(s1) from t4;
--#
-- source: suite/innodb/t/innodb.test:1784
create table t1 (a int primary key,s1 varbinary(3) not null unique) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1785
create table t2 (s1 binary(2) not null, constraint c foreign key(s1) references t1(s1) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1787
insert into t1 values(1,0x4100),(2,0x41),(3,0x4120),(4,0x42);
--#
-- source: suite/innodb/t/innodb.test:1789
insert into t2 values(0x42);
--#
-- source: suite/innodb/t/innodb.test:1790
insert into t2 values(0x41);
--#
-- source: suite/innodb/t/innodb.test:1792
update t1 set s1=0x123456 where a=2;
--#
-- source: suite/innodb/t/innodb.test:1795
update t1 set s1=0x12 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1797
update t1 set s1=0x12345678 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1799
update t1 set s1=0x123457 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1800
update t1 set s1=0x1220 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1802
update t1 set s1=0x1200 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1804
update t1 set s1=0x4200 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1809
update t2 set s1=0x4120;
--#
-- source: suite/innodb/t/innodb.test:1812
delete from t1 where a!=3;
--#
-- source: suite/innodb/t/innodb.test:1813
select a,hex(s1) from t1;
--#
-- source: suite/innodb/t/innodb.test:1818
create table t1 (a int primary key,s1 varchar(2) binary not null unique) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1819
create table t2 (s1 char(2) binary not null, constraint c foreign key(s1) references t1(s1) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1821
insert into t1 values(1,0x4100),(2,0x41);
--#
-- source: suite/innodb/t/innodb.test:1824
update t1 set s1=0x1234 where a=1;
--#
-- source: suite/innodb/t/innodb.test:1826
update t1 set s1=0x12 where a=2;
--#
-- source: suite/innodb/t/innodb.test:1838
CREATE TABLE t1(a INT, PRIMARY KEY(a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1839
CREATE TABLE t2(a INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1949
CREATE TABLE t1 (
  field1 varchar(8) NOT NULL DEFAULT '',
  field2 varchar(8) NOT NULL DEFAULT '',
  PRIMARY KEY  (field1, field2)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1955
CREATE TABLE t2 (
  field1 varchar(8) NOT NULL DEFAULT '' PRIMARY KEY,
  FOREIGN KEY (field1) REFERENCES t1 (field1)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:1961
INSERT INTO t1 VALUES ('old', 'somevalu');
--#
-- source: suite/innodb/t/innodb.test:1962
INSERT INTO t1 VALUES ('other', 'anyvalue');
--#
-- source: suite/innodb/t/innodb.test:1964
INSERT INTO t2 VALUES ('old');
--#
-- source: suite/innodb/t/innodb.test:1965
INSERT INTO t2 VALUES ('other');
--#
-- source: suite/innodb/t/innodb.test:1968
UPDATE t1 SET field1 = 'other' WHERE field2 = 'somevalu';
--#
-- source: suite/innodb/t/innodb.test:1977
create table t1 (
  c1 bigint not null,
  c2 bigint not null,
  primary key (c1),
  unique  key (c2)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:1984
create table t2 (
  c1 bigint not null,
  primary key (c1)
) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2002
create table t1(a date) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2003
create table t2(a date, key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2004
insert into t1 values('2005-10-01');
--#
-- source: suite/innodb/t/innodb.test:2005
insert into t2 values('2005-10-01');
--#
-- source: suite/innodb/t/innodb.test:2006
select * from t1, t2
  where t2.a between t1.a - interval 2 day and t1.a + interval 2 day;
--#
-- source: suite/innodb/t/innodb.test:2010
create table t1 (id int not null, f_id int not null, f int not null,
primary key(f_id, id)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2012
create table t2 (id int not null,s_id int not null,s varchar(200),
primary key(id)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2014
INSERT INTO t1 VALUES (8, 1, 3);
--#
-- source: suite/innodb/t/innodb.test:2015
INSERT INTO t1 VALUES (1, 2, 1);
--#
-- source: suite/innodb/t/innodb.test:2016
INSERT INTO t2 VALUES (1, 0, '');
--#
-- source: suite/innodb/t/innodb.test:2017
INSERT INTO t2 VALUES (8, 1, '');
--#
-- source: suite/innodb/t/innodb.test:2021
select ml.* from t1 as ml left join t2 as mm on (mm.id=ml.id)
where mm.id is null lock in share mode;
--#
-- source: suite/innodb/t/innodb.test:2033
create table t1(a int not null, b int, primary key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2034
insert into t1 values(1,1),(2,2),(3,1),(4,2),(5,1),(6,2),(7,3);
--#
-- source: suite/innodb/t/innodb.test:2039
update t1 set b = 5 where b = 1;
--#
-- source: suite/innodb/t/innodb.test:2047
select * from t1 where a = 7 and b = 3 for update;
--#
-- source: suite/innodb/t/innodb.test:2066
insert into t1 values(1,1),(2,2),(3,1),(4,2),(5,1),(6,2);
--#
-- source: suite/innodb/t/innodb.test:2069
select * from t1 lock in share mode;
--#
-- source: suite/innodb/t/innodb.test:2077
select * from t1 where a = 2 and b = 2 for update;
--#
-- source: suite/innodb/t/innodb.test:2102
insert into t1 values (1,2),(5,3),(4,2);
--#
-- source: suite/innodb/t/innodb.test:2103
create table t2(d int not null, e int, primary key(d)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2104
insert into t2 values (8,6),(12,1),(3,1);
--#
-- source: suite/innodb/t/innodb.test:2107
select * from t2 for update;
--#
-- source: suite/innodb/t/innodb.test:2113
update t1 set b = (select e from t2 where a = d);
--#
-- source: suite/innodb/t/innodb.test:2150
create table t2(a int not null, b int, primary key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2152
create table t3(d int not null, b int, primary key(d)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2153
insert into t3 values (8,6),(12,1),(3,1);
--#
-- source: suite/innodb/t/innodb.test:2154
create table t5(a int not null, b int, primary key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2155
insert into t5 values (1,2),(5,3),(4,2);
--#
-- source: suite/innodb/t/innodb.test:2156
create table t6(d int not null, e int, primary key(d)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2157
insert into t6 values (8,6),(12,1),(3,1);
--#
-- source: suite/innodb/t/innodb.test:2158
create table t8(a int not null, b int, primary key(a)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2159
insert into t8 values (1,2),(5,3),(4,2);
--#
-- source: suite/innodb/t/innodb.test:2160
create table t9(d int not null, e int, primary key(d)) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2161
insert into t9 values (8,6),(12,1),(3,1);
--#
-- source: suite/innodb/t/innodb.test:2176
update t3 set b = (select b from t2 where a = d);
--#
-- source: suite/innodb/t/innodb.test:2194
update t6 set e = (select b from t2 where a = d lock in share mode);
--#
-- source: suite/innodb/t/innodb.test:2212
update t9 set e = (select b from t2 where a = d for update);
--#
-- source: suite/innodb/t/innodb.test:2270
drop table t1, t2, t3, t5, t6, t8, t9;
--#
-- source: suite/innodb/t/innodb.test:2274
CREATE TABLE t1 (DB_ROW_ID int) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2280
CREATE TABLE t1 (
   a BIGINT(20) NOT NULL,
    PRIMARY KEY  (a)
 ) ENGINE=INNODB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb.test:2285
CREATE TABLE t2 (
  a BIGINT(20) NOT NULL,
  b VARCHAR(128) NOT NULL,
  c TEXT NOT NULL,
  PRIMARY KEY  (a,b),
  KEY idx_t2_b_c (b,c(100)),
  CONSTRAINT t_fk FOREIGN KEY (a) REFERENCES t1 (a)
   ON DELETE CASCADE
 ) ENGINE=INNODB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb.test:2296
INSERT INTO t2 VALUES (1, 'bar', 'vbar');
--#
-- source: suite/innodb/t/innodb.test:2297
INSERT INTO t2 VALUES (1, 'BAR2', 'VBAR');
--#
-- source: suite/innodb/t/innodb.test:2298
INSERT INTO t2 VALUES (1, 'bar_bar', 'bibi');
--#
-- source: suite/innodb/t/innodb.test:2299
INSERT INTO t2 VALUES (1, 'customer_over', '1');
--#
-- source: suite/innodb/t/innodb.test:2301
SELECT * FROM t2 WHERE b = 'customer_over';
--#
-- source: suite/innodb/t/innodb.test:2303
SELECT DISTINCT p0.a FROM t2 p0 WHERE p0.b = 'customer_over';
--#
-- source: suite/innodb/t/innodb.test:2314
CREATE TABLE t1 ( a int ) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb.test:2324
CREATE TABLE t1 (id int PRIMARY KEY, f int NOT NULL, INDEX(f)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2326
CREATE TABLE t2 (id int PRIMARY KEY, f INT NOT NULL,
  CONSTRAINT t2_t1 FOREIGN KEY (id) REFERENCES t1 (id)
  ON DELETE CASCADE ON UPDATE CASCADE) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2341
CREATE TABLE t1 (a INT, INDEX(a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2342
CREATE TABLE t2 (a INT, INDEX(a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2357
CREATE TABLE t1 (a VARCHAR(5) COLLATE utf8mb3_unicode_ci PRIMARY KEY)
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2359
INSERT INTO t1 VALUES (0xEFBCA4EFBCA4EFBCA4);
--#
-- source: suite/innodb/t/innodb.test:2361
INSERT INTO t1 VALUES ('DDD');
--#
-- source: suite/innodb/t/innodb.test:2370
CREATE TABLE t1 (id int PRIMARY KEY AUTO_INCREMENT) ENGINE=InnoDB
AUTO_INCREMENT=42;
--#
-- source: suite/innodb/t/innodb.test:2373
INSERT INTO t1 VALUES (0),(347),(0);
--#
-- source: suite/innodb/t/innodb.test:2378
CREATE TABLE t2 (id int PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2379
INSERT INTO t2 VALUES(42),(347),(348);
--#
-- source: suite/innodb/t/innodb.test:2391
CREATE TABLE t1 (
	c01 CHAR(255), c02 CHAR(255), c03 CHAR(255), c04 CHAR(255),
	c05 CHAR(255), c06 CHAR(255), c07 CHAR(255), c08 CHAR(255),
	c09 CHAR(255), c10 CHAR(255), c11 CHAR(255), c12 CHAR(255),
	c13 CHAR(255), c14 CHAR(255), c15 CHAR(255), c16 CHAR(255),
	c17 CHAR(255), c18 CHAR(255), c19 CHAR(255), c20 CHAR(255),
	c21 CHAR(255), c22 CHAR(255), c23 CHAR(255), c24 CHAR(255),
	c25 CHAR(255), c26 CHAR(255), c27 CHAR(255), c28 CHAR(255),
	c29 CHAR(255), c30 CHAR(255), c31 CHAR(255), c32 CHAR(255)
	) charset latin1 ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2407
CREATE TABLE t1(
	id BIGINT(20) NOT NULL AUTO_INCREMENT PRIMARY KEY
	) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2410
INSERT INTO t1 VALUES(-10);
--#
-- source: suite/innodb/t/innodb.test:2425
create table t1 (i int, j int) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2426
insert into t1 (i, j) values (1, 1), (2, 2);
--#
-- source: suite/innodb/t/innodb.test:2428
update t1 set j = 2;
--#
-- source: suite/innodb/t/innodb.test:2436
create table t1 (id int) comment='this is a comment' engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2438
select table_comment, data_free > 0 as data_free_is_set
  from information_schema.tables
  where table_schema='test' and table_name = 't1';
--#
-- source: suite/innodb/t/innodb.test:2447
CREATE TABLE t1 (
	c1 INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
	c2 VARCHAR(128) NOT NULL,
	PRIMARY KEY(c1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=100;
--#
-- source: suite/innodb/t/innodb.test:2453
CREATE TABLE t2 (
	c1 INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
	c2 INT(10) UNSIGNED DEFAULT NULL,
	PRIMARY KEY(c1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=200;
--#
-- source: suite/innodb/t/innodb.test:2460
SELECT AUTO_INCREMENT FROM INFORMATION_SCHEMA.TABLES WHERE table_name = 't2';
--#
-- source: suite/innodb/t/innodb.test:2471
CREATE TABLE t1 (c1 int default NULL,
		 c2 int default NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb.test:2491
DROP TABLE IF EXISTS bug35537;
--#
-- source: suite/innodb/t/innodb.test:2492
CREATE TABLE bug35537 (
  c1 int
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2496
INSERT INTO bug35537 VALUES (1);
--#
-- source: suite/innodb/t/innodb.test:2503
UPDATE bug35537 SET c1 = 2 WHERE c1 = 1;
--#
-- source: suite/innodb/t/innodb.test:2504
DELETE FROM bug35537 WHERE c1 = 2;
--#
-- source: suite/innodb/t/innodb.test:2509
DROP TABLE bug35537;
--#
-- source: suite/innodb/t/innodb.test:2520
DROP TABLE bug58912;
--#
-- source: suite/innodb/t/innodb.test:2526
create table t1 (f1 integer primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2543
CREATE TEMPORARY TABLE t2 (c1 INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2578
CREATE TEMPORARY TABLE t2 (
	c1 INT AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2586
INSERT INTO t2 VALUES(NULL,1),(NULL,2),(NULL,3);
--#
-- source: suite/innodb/t/innodb.test:2644
create table t1 (col1 integer primary key, col2 integer) engine=innodb;
--#
-- source: suite/innodb/t/innodb.test:2645
insert t1 values (1,100);
--#
-- source: suite/innodb/t/innodb.test:2647
create function f1 () returns integer begin
declare var1 int;
select col2 into var1 from t1 where col1=1 for update;
return var1;
end|
delimiter ;|
start transaction;
select f1();
connection b;
send update t1 set col2=0 where col1=1;
connection a;
select * from t1;
rollback;
connection b;
reap;
rollback;


connection a;
disconnect a;
--source include/wait_until_disconnected.inc
connection b;
disconnect b;
--source include/wait_until_disconnected.inc
connection default;
drop table t1;
drop function f1;
SET @@global.log_bin_trust_function_creators= @old_log_bin_trust_function_creators;

--source include/rpl/set_gtid_mode_on.inc
--#
-- source: suite/innodb/t/innodb_64k.test:15
CREATE TABLE t1 (id int, a TEXT) ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/innodb_64k.test:17
INSERT INTO t1 VALUES (1, REPEAT('a',2000)), (2, REPEAT('a',2000));
--#
-- source: suite/innodb/t/innodb_64k.test:19
UPDATE t1 SET a=REPEAT('a',31000) WHERE id = 1;
--#
-- source: suite/innodb/t/innodb_64k.test:21
INSERT INTO t1 VALUES (1, REPEAT('a',33000));
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:22
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%t1%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:75
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%t2%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:105
CREATE TABLE t3(c1 INT, c2 TEXT);
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:106
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%t3%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:133
SELECT NAME, FILE_SIZE/AUTOEXTEND_SIZE, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%t4%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:137
INSERT INTO t4 VALUES (1, repeat(1, 4 * 1024 * 1024));
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:153
SELECT COUNT(*) FROM t4;
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:168
SELECT NAME, FILE_SIZE/AUTOEXTEND_SIZE, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%t5%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:172
INSERT INTO t5 VALUES (1, repeat(1, 4 * 1024 * 1024));
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:192
SELECT COUNT(*) FROM t5;
--#
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:212
CREATE PROCEDURE update_aes()
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < 1000 DO
    ALTER TABLE t6 AUTOEXTEND_SIZE=4m;
    ALTER TABLE t6 AUTOEXTEND_SIZE=64m;
    ALTER TABLE t6 AUTOEXTEND_SIZE=16m;
    ALTER TABLE t6 AUTOEXTEND_SIZE=8m;
    ALTER TABLE t6 AUTOEXTEND_SIZE=32m;
    SET i = i + 1;
  END WHILE;
END |

CREATE PROCEDURE insert_data()
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < 10000 DO
    INSERT INTO t6 (l) VALUES (repeat(2, 1024 * 16));
    SET i = i + 1;
  END WHILE;
END |
delimiter ;|


connect (conn1, localhost, root,,);
connect (conn2, localhost, root,,);


--connection conn1

--send CALL insert_data();


--connection conn2
CALL update_aes();

--connection conn1
--reap

--connection default
--disconnect conn1
--disconnect conn2

SELECT COUNT(*) FROM t6;

DROP TABLE t6;

DROP PROCEDURE insert_data;
DROP PROCEDURE update_aes;
--#
-- source: suite/innodb/t/innodb_autoextend_dml_2.test:23
CREATE TABLE tsp(c1 INT, c2 TEXT) TABLESPACE myspace;
--#
-- source: suite/innodb/t/innodb_autoextend_dml_2.test:27
SELECT COUNT(*) FROM tsp;
--#
-- source: suite/innodb/t/innodb_autoextend_dml_2.test:28
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%myspace%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_2.test:38
DROP TABLE tsp;
--#
-- source: suite/innodb/t/innodb_autoextend_dml_2.test:90
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tpart%';
--#
-- source: suite/innodb/t/innodb_autoextend_dml_2.test:299
CREATE PROCEDURE update_aes()
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < 1000 DO
    ALTER TABLESPACE myspace AUTOEXTEND_SIZE=4m;
    ALTER TABLESPACE myspace AUTOEXTEND_SIZE=64m;
    ALTER TABLESPACE myspace AUTOEXTEND_SIZE=16m;
    ALTER TABLESPACE myspace AUTOEXTEND_SIZE=8m;
    ALTER TABLESPACE myspace AUTOEXTEND_SIZE=32m;
    SET i = i + 1;
  END WHILE;
END |

CREATE PROCEDURE insert_data()
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < 10000 DO
    INSERT INTO tsp (l) VALUES (repeat(2, 1024*16));
    SET i = i + 1;
  END WHILE;
END |
delimiter ;|


connect (conn1, localhost, root,,);
connect (conn2, localhost, root,,);


--connection conn1
--SEND CALL insert_data();


--connection conn2
CALL update_aes();

--connection conn1
--reap

--connection default
--disconnect conn1
--disconnect conn2

SELECT COUNT(*) FROM tsp;

DROP TABLE tsp;
DROP TABLESPACE myspace;
DROP PROCEDURE update_aes;
DROP PROCEDURE insert_data;
--#
-- source: suite/innodb/t/innodb_autoextend_import_export.test:23
CREATE PROCEDURE bulk_insert_source()
BEGIN
  DECLARE i INT DEFAULT 1;
  WHILE i < 500 DO
    INSERT INTO tsource VALUES(i, repeat('aaaaaa', 10000));
    SET i = i + 1;
  END WHILE;
END
|
DELIMITER ;|

CREATE DATABASE db_destination;
USE db_destination;
DELIMITER;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:22
CREATE TABLE mytable(c1 INT) AUTOEXTEND_SIZE=1.5M;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:26
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%mytable%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:50
CREATE TABLE mytable(c1 INT) AUTOEXTEND_SIZE=0;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:59
CREATE TABLE mytable (c1 INT) AUTOEXTEND_SIZE 4194304;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:75
CREATE TABLE mytable_copy LIKE mytable;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:77
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%mytable_copy%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:80
DROP TABLE mytable_copy;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:109
CREATE TABLE mytable (c1 INT);
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:133
INSERT INTO mytable VALUES (1, 'aaaaaa');
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:237
CREATE TABLE tpart_copy LIKE tpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:238
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tpart_copy%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:243
DROP TABLE tpart_copy;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:279
INSERT INTO tpart VALUES (1669, "Jim", "Smith"), (337, "Mary", "Jones"), (16, "Frank", "White"), (2005, "Linda", "Black");
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:280
SELECT COUNT(*) FROM tpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:284
CREATE TABLE tcopy_part LIKE tpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:290
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tcopy_part%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:294
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 'tpart' ORDER BY PARTITION_NAME;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:299
SELECT COUNT(*) FROM tcopy_part;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:306
DROP TABLE tcopy_part;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:313
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tsubpart%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:330
DROP TABLE tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:371
CREATE TABLE tsubpart_copy LIKE tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:374
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tsubpart_copy%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:377
DROP TABLE tsubpart_copy;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:407
INSERT INTO tsubpart VALUES (1669, "Jim", "Smith"), (337, "Mary", "Jones"), (16, "Frank", "White"), (2005, "Linda", "Black");
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:408
SELECT COUNT(*) FROM tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:412
CREATE TABLE tcopy_subpart LIKE tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:418
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tcopy_subpart%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:422
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 'tsubpart';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:427
SELECT COUNT(*) FROM tcopy_subpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:434
DROP TABLE tcopy_subpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:440
CREATE TEMPORARY TABLE temp1(c1 INT);
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:494
CREATE PROCEDURE alter_table()
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < 20 DO
    ALTER TABLE t1 FORCE;
    SET i = i + 1;
  END WHILE;
END |

CREATE PROCEDURE show_create_table()
BEGIN
  DECLARE i INT DEFAULT 0;
  WHILE i < 20 DO
    SHOW CREATE TABLE t1;
    SET i = i + 1;
  END WHILE;
END |
delimiter ;|


connect (conn1, localhost, root,,);
connect (conn2, localhost, root,,);


--connection conn1
--send CALL show_create_table()


--connection conn2
CALL alter_table();

--connection conn1
--reap

--connection default
--disconnect conn1
--disconnect conn2


DROP TABLE t1;
DROP PROCEDURE show_create_table;
DROP PROCEDURE alter_table;
--#
-- source: suite/innodb/t/innodb_autoextend_tbsp_ddl.test:24
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME = 'myspace';
--#
-- source: suite/innodb/t/innodb_autoextend_tbsp_ddl.test:83
CREATE TABLE mytable(c1 INT);
--#
-- source: suite/innodb/t/innodb_autoextend_tbsp_ddl.test:85
ALTER TABLESPACE test.mytable AUTOEXTEND_SIZE=1M;
--#
-- source: suite/innodb/t/innodb_autoextend_tbsp_ddl.test:95
CREATE TABLE mytable (c1 INT) TABLESPACE myspace;
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:14
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  ggid varchar(32) binary DEFAULT '' NOT NULL,
  email varchar(64) DEFAULT '' NOT NULL,
  passwd varchar(32) binary DEFAULT '' NOT NULL,
  PRIMARY KEY (id),
  UNIQUE ggid (ggid)
) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:23
insert into t1 (ggid,passwd) values ('test1','xxx');
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:24
insert into t1 (ggid,passwd) values ('test2','yyy');
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:26
insert into t1 (ggid,passwd) values ('test2','this will fail');
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:28
insert into t1 (ggid,id) values ('this will fail',1);
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:30
select * from t1 where ggid='test1';
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:31
select * from t1 where passwd='xxx';
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:32
select * from t1 where id=2;
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:34
replace into t1 (ggid,id) values ('this will work',1);
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:35
replace into t1 (ggid,passwd) values ('test2','this will work');
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:37
update t1 set id=100,ggid='test2' where id=1;
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:39
select * from t1 where id=1;
--#
-- source: suite/innodb/t/innodb_autoinc_lock_mode_zero.test:40
select * from t1 where id=999;
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:14
CREATE TABLE tab5 (col1 int auto_increment primary key,
col2 VARCHAR(25), col3 varchar(25)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:18
CREATE INDEX idx1 ON tab5(col2(10));
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:19
CREATE INDEX idx2 ON tab5(col3(10));
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:22
INSERT INTO tab5(col2,col3) VALUES('Test for wl6504','Test for dump pct');
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:54
SELECT variable_value INTO @IBPDS
FROM performance_schema.global_status
WHERE variable_name = 'INNODB_BUFFER_POOL_DUMP_STATUS';
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:85
SELECT @@global.innodb_buffer_pool_dump_pct;
--#
-- source: suite/innodb/t/innodb_buffer_pool_dump_pct.test:147
DROP TABLE tab5;
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:26
CREATE TABLE ib_bp_test
(a INT AUTO_INCREMENT, b VARCHAR(64), c TEXT, PRIMARY KEY (a), KEY (b, c(128)))
ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:31
SELECT COUNT(*) FROM information_schema.innodb_buffer_page_lru
WHERE table_name LIKE '%ib_bp_test%';
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:41
INSERT INTO ib_bp_test (b, c) VALUES (REPEAT('b', 64), REPEAT('c', 256));
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:42
INSERT INTO ib_bp_test (b, c) VALUES (REPEAT('B', 64), REPEAT('C', 256));
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:47
INSERT INTO ib_bp_test (b, c) SELECT b, c FROM ib_bp_test;
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:78
SELECT SUBSTR(variable_value, 1, 33) = 'Buffer pool(s) load completed at '
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_load_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:87
SELECT variable_value
FROM performance_schema.global_status
WHERE LOWER(variable_name) = 'innodb_buffer_pool_load_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:114
SELECT SUBSTR(variable_value, 1, 13) = 'Error parsing'
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_load_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:154
DROP TABLE ib_bp_test;
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:187
CREATE TABLE t1 (a int) ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:195
SELECT SUBSTR(variable_value, 1, 33) = 'Buffer pool(s) dump completed at '
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_dump_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_load.test:203
SELECT variable_value
FROM performance_schema.global_status
WHERE LOWER(variable_name) = 'innodb_buffer_pool_dump_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_load_now.test:103
select count(*) from ib_bp_test where a = 1;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:10
SELECT SUBSTR(variable_value, 1, 34) = 'Completed resizing buffer pool at '
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:21
select @@innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:31
create table t1 (id int not null, val int not null default '0', primary key (id)) ENGINE=InnoDB ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:32
create or replace view view0 as select 1 union all select 1;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:46
select count(val) from t1;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:59
drop view view0;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:33
create table t2 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:34
insert into t2 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:36
create table t3 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:37
insert into t3 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:39
create table t4 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:40
insert into t4 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:42
create table t5 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:43
insert into t5 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:45
create table t6 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:46
insert into t6 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:49
create table test2.t7 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:50
insert into test2.t7 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:51
drop table test2.t7;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:58
SELECT SUBSTR(variable_value, 1, 30) = 'Latching whole of buffer pool.'
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:65
select @@global.innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:68
select @@global.innodb_adaptive_hash_index;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:163
create table t8 (c1 int not null primary key, c2 int not null default 0) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:164
insert into t8 (c1, c2) values (1, 1);
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:165
drop table t8;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:170
drop table t0;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:204
SELECT SUBSTR(variable_value, 1, 19) = 'Size did not change'
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_with_chunks.test:19
select @@innodb_buffer_pool_chunk_size;
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:20
SELECT @@innodb_force_recovery;
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:31
CREATE TABLE t1(c1 INT PRIMARY KEY) ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:38
CREATE TABLE t2(c2 INT PRIMARY KEY) ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:49
SELECT COUNT(*) IN (0,4) yes FROM t1;
--#
-- source: suite/innodb/t/innodb_bug115136.test:5
create table a(a int, b int, primary key(a));
--#
-- source: suite/innodb/t/innodb_bug115136.test:10
CREATE PROCEDURE insert_into_tables(IN num INTEGER)
     BEGIN
     declare x INT;
     set x = 1;
     while x < num do
        INSERT INTO `a` (`a`, `b`) VALUES (x, x);
        set x = x + 1;
     end  while;
end$$
delimiter ;$$

call insert_into_tables(10000);


set innodb_ddl_buffer_size = 65536;

alter table a add column `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, ADD KEY (`id`);


select max(a), max(b), max(id) from a;
select b from a where b not in (select id from a);



set innodb_ddl_buffer_size = 104857600;

alter table a drop column id, drop index id;

alter table a add column `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, ADD KEY (`id`);


select max(a), max(b), max(id) from a;
select b from a where b not in (select id from a);

drop table a;
drop PROCEDURE insert_into_tables;
set innodb_parallel_read_threads = @ori_parallel_read_threads;
set innodb_ddl_threads = @ori_ddl_threads;
set innodb_ddl_buffer_size = @ori_ddl_buffer_size;
--#
-- source: suite/innodb/t/innodb_bug11754376.test:7
CREATE TABLE bug11754376 (c INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug11754376.test:13
DROP TABLE bug11754376;
--#
-- source: suite/innodb/t/innodb_bug11766634.test:20
create table t1 (f1 char(255)) engine innodb;
--#
-- source: suite/innodb/t/innodb_bug11766634.test:34
insert into t1 values ('Hello World');
--#
-- source: suite/innodb/t/innodb_bug11789106.test:5
create table table_11789106(`a` point,`b` int,`c` char(2))
character set latin2 engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug11789106.test:8
insert ignore into table_11789106 values (ST_geomfromtext('point(1 1)'),'','');
--#
-- source: suite/innodb/t/innodb_bug11789106.test:12
select `a` from table_11789106 where `b` < '1' for update;
--#
-- source: suite/innodb/t/innodb_bug11789106.test:14
drop table table_11789106;
--#
-- source: suite/innodb/t/innodb_bug11933790.test:12
CREATE TABLE bug11933790 (c INT) ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_bug11933790.test:20
SELECT * FROM mysql.innodb_table_stats FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug11933790.test:38
DROP TABLE bug11933790;
--#
-- source: suite/innodb/t/innodb_bug12400341.test:33
CREATE TABLE mysqltest.transtable (id int unsigned NOT NULL PRIMARY KEY, val int DEFAULT 0) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug12400341.test:55
select count(*) from information_schema.processlist;
--#
-- source: suite/innodb/t/innodb_bug12400341.test:87
CREATE TABLE mysqltest.testtable (id int unsigned not null primary key) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug12429573.test:7
CREATE TABLE bug12429573 (i INTEGER PRIMARY KEY, j INTEGER, KEY(j))
ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_bug12429573.test:17
SELECT last_update FROM mysql.innodb_index_stats WHERE
table_name = 'bug12429573' AND
last_update NOT IN
(SELECT last_update FROM mysql.innodb_table_stats
 WHERE table_name = 'bug12429573');
--#
-- source: suite/innodb/t/innodb_bug12429573.test:40
DROP TABLE bug12429573;
--#
-- source: suite/innodb/t/innodb_bug12661768.test:28
a INT,
	b VARCHAR(512),
	PRIMARY KEY (a, b)
) ENGINE=INNODB charset latin1;
--#
-- source: suite/innodb/t/innodb_bug12661768.test:34
id INT,
	a INT,
	b VARCHAR(512),
	PRIMARY KEY (id),
	UNIQUE KEY `$fk_name` (a, b),
	FOREIGN KEY (a, b) REFERENCES `$t1_name` (a, b)
	ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=INNODB charset latin1;
--#
-- source: suite/innodb/t/innodb_bug14006907.test:9
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, INDEX(c2)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_bug14006907.test:11
CREATE TABLE t2 (
 c2 INT PRIMARY KEY,
 CONSTRAINT t2c2 FOREIGN KEY (c2) REFERENCES t1 (c2))
ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_bug14006907.test:45
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "CREATE TABLE t2 %";
--#
-- source: suite/innodb/t/innodb_bug14007109.test:9
CREATE TABLE bug14007109 (
	a VARCHAR(512), PRIMARY KEY (a)
) ENGINE=INNODB STATS_PERSISTENT=1 charset latin1;
--#
-- source: suite/innodb/t/innodb_bug14007109.test:38
DROP TABLE bug14007109;
--#
-- source: suite/innodb/t/innodb_bug14007649.test:3
create table t1 (
  rowid int,
  f1    int,
  f2    int,
  key i1 (f1, f2),
  key i2 (f2)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug14007649.test:11
insert into `t1` (rowid, f1, f2) values (1, 1, 10), (2, 1, NULL);
--#
-- source: suite/innodb/t/innodb_bug14007649.test:21
update t1 set f2 = 4  where f1 = 1 and f2 is null;
--#
-- source: suite/innodb/t/innodb_bug14007649.test:26
insert into t1 values (3, 1, null);
--#
-- source: suite/innodb/t/innodb_bug14007649.test:29
select rowid, f1, f2 from t1;
--#
-- source: suite/innodb/t/innodb_bug14007649.test:39
update t1 set f2 = 6 where f1 = 1 and f2 is null;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:20
CREATE TEMPORARY TABLE t14169459_1 (a INT, b TEXT) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:21
CREATE TABLE t14169459_2 (a INT, b TEXT) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:23
INSERT INTO t14169459_1 VALUES (1, 'one'),(2, 'two');
--#
-- source: suite/innodb/t/innodb_bug14169459.test:24
INSERT INTO t14169459_2 VALUES (1, 'one'),(2, 'two');
--#
-- source: suite/innodb/t/innodb_bug14169459.test:25
SELECT * FROM t14169459_1;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:26
SELECT * FROM t14169459_2;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:52
DROP TABLE t14169459_1;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:53
DROP TABLE t14169459_2;
--#
-- source: suite/innodb/t/innodb_bug14676111.test:17
CREATE TABLE t1 (a int not null primary key) engine=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug14676111.test:48
select CLUST_INDEX_SIZE from information_schema.INNODB_TABLESTATS where NAME = 'test/t1';
--#
-- source: suite/innodb/t/innodb_bug14704286.test:11
create table t1 (id int primary key, value int, value2 int,
value3 int, index(value,value2)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug14704286.test:14
insert into t1 values
(10,10,10,10),(11,11,11,11),(12,12,12,12),(13,13,13,13),(14,14,14,14),
(15,15,15,15),(16,16,16,16),(17,17,17,17),(18,18,18,18),(19,19,19,19),
(20,20,20,20);
--#
-- source: suite/innodb/t/innodb_bug19164038.test:14
INSERT INTO t1(c2) VALUES(Point(1,1));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:15
INSERT INTO t1(c2) VALUES(Point(2,2));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:16
INSERT INTO t1(c2) VALUES(Point(3,3));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:17
INSERT INTO t1(c2) VALUES(Point(4,4));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:18
INSERT INTO t1(c2) VALUES(Point(5,5));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:19
INSERT INTO t1(c2) VALUES(Point(6,6));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:20
INSERT INTO t1(c2) VALUES(Point(7,7));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:21
INSERT INTO t1(c2) VALUES(Point(8,8));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:22
INSERT INTO t1(c2) VALUES(Point(9,9));
--#
-- source: suite/innodb/t/innodb_bug19164038.test:24
INSERT INTO t1(c2) SELECT c2 FROM t1;
--#
-- source: suite/innodb/t/innodb_bug21704.test:10
CREATE TABLE t1 (a INT PRIMARY KEY, b INT) ROW_FORMAT=COMPACT ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug21704.test:12
CREATE TABLE t2 (a INT PRIMARY KEY, b INT,
                 CONSTRAINT fk1 FOREIGN KEY (a) REFERENCES t1(a))
ROW_FORMAT=COMPACT ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug21704.test:16
CREATE TABLE t3 (a INT PRIMARY KEY, b INT, KEY(b), C INT,
  CONSTRAINT fk2 FOREIGN KEY (b) REFERENCES t3 (a))
ROW_FORMAT=COMPACT ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug21704.test:22
INSERT INTO t3 VALUES (1,1,1),(2,2,2),(3,3,3);
--#
-- source: suite/innodb/t/innodb_bug21704.test:67
SELECT f.FOR_NAME, f.REF_NAME, f.N_COLS, f.TYPE, c.FOR_COL_NAME, c.REF_COL_NAME, c.POS
FROM INFORMATION_SCHEMA.INNODB_FOREIGN_COLS c
INNER JOIN INFORMATION_SCHEMA.INNODB_FOREIGN f
ON c.ID=f.ID
WHERE FOR_NAME LIKE 'test/t%';
--#
-- source: suite/innodb/t/innodb_bug26818787.test:23
CREATE TABLE t1 (
		id INT UNIQUE NOT NULL,
		a INT,
		b BLOB,
		ag INT GENERATED ALWAYS AS (a) VIRTUAL,
		PRIMARY KEY(id),
		INDEX bugidx (b(100),a)
	) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug26818787.test:32
INSERT INTO t1 (id, a, b) VALUES (1001, 1, REPEAT('a', 50001));
--#
-- source: suite/innodb/t/innodb_bug26818787.test:33
INSERT INTO t1 (id, a, b) VALUES (1002, 2, REPEAT('b', 50002));
--#
-- source: suite/innodb/t/innodb_bug26818787.test:37
DELETE FROM t1 WHERE id = 1001;
--#
-- source: suite/innodb/t/innodb_bug26818787.test:63
CREATE TABLE t1 (
		id INT UNIQUE NOT NULL,
		a INT,
		b BLOB,
		ag INT GENERATED ALWAYS AS (a) VIRTUAL,
		PRIMARY KEY(id),
		INDEX bugidx (b(100),ag)
	) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug30113362.test:26
CREATE TABLE t1 (
  a00 CHAR(255) NOT NULL DEFAULT 'a',
  a01 CHAR(255) NOT NULL DEFAULT 'a',
  a02 CHAR(255) NOT NULL DEFAULT 'a',
  b INT NOT NULL DEFAULT 0,
  CONSTRAINT pkey PRIMARY KEY(a00, a01, a02)
) charset latin1 ENGINE = InnoDB COMMENT='MERGE_THRESHOLD=45';
--#
-- source: suite/innodb/t/innodb_bug30113362.test:42
CREATE PROCEDURE data_load_t1()
BEGIN
  DECLARE c1 INT DEFAULT 97;
  DECLARE c2 INT DEFAULT 97;
  DECLARE c3 INT DEFAULT 97;

  WHILE c1 < 102 DO
    WHILE c2 < 123 DO
      WHILE c3 < 123 DO
        INSERT INTO t1 (a00) VALUES (CHAR(c1,c2,c3));
        SET c3 = c3 + 1;
      END WHILE;
      SET c3 = 97;
      SET c2 = c2 + 1;
    END WHILE;
    SET c2 = 97;
    SET c1 = c1 + 1;
  END WHILE;
END |
delimiter ;|
call data_load_t1();
DROP PROCEDURE data_load_t1;


ANALYZE TABLE t1;
SELECT CLUST_INDEX_SIZE FROM information_schema.INNODB_TABLESTATS WHERE NAME = 'test/t1';


SET GLOBAL innodb_limit_optimistic_insert_debug = 0;
DELETE FROM t1 WHERE a00 = 'cnm';
--source suite/innodb/include/force_purge.inc






--echo 




SET DEBUG_SYNC = 'RESET';

SET GLOBAL innodb_purge_stop_now = ON;
SET GLOBAL DEBUG = "+d,pessimistic_row_purge_clust";
DELETE FROM t1 WHERE a00 = 'bii';
SET GLOBAL innodb_purge_run_now = ON;
SET DEBUG_SYNC = "now WAIT_FOR pessimistic_row_purge_clust_pause";

--connection con1
SET DEBUG_SYNC = 'rw_s_lock_waiting SIGNAL lockwait1';

--send
SELECT a00 FROM t1 WHERE a00 = 'bcc';

--connection default
SET DEBUG_SYNC = 'now WAIT_FOR lockwait1';


SET GLOBAL DEBUG = "-d,pessimistic_row_purge_clust";
SET DEBUG_SYNC = "now SIGNAL pessimistic_row_purge_clust_continue";

--connection con1
--reap

--connection default

--source suite/innodb/include/force_purge.inc
ANALYZE TABLE t1;
SELECT CLUST_INDEX_SIZE FROM information_schema.INNODB_TABLESTATS WHERE NAME = 'test/t1';



SET DEBUG_SYNC = 'RESET';







DELETE FROM t1 WHERE a00 = 'dpn';
--source suite/innodb/include/force_purge.inc











ALTER TABLE t1 COMMENT='MERGE_THRESHOLD=35';
SET GLOBAL innodb_purge_stop_now = ON;
SET GLOBAL DEBUG = "+d,pessimistic_row_purge_clust";
DELETE FROM t1 WHERE a00 = 'cnd';
SET GLOBAL innodb_purge_run_now = ON;
SET DEBUG_SYNC = "now WAIT_FOR pessimistic_row_purge_clust_pause";














SELECT a00 FROM t1 WHERE a00 = 'ass';
SELECT a00 FROM t1 WHERE a00 = 'dyx';

--connection con1
SET DEBUG_SYNC = 'rw_s_lock_waiting SIGNAL lockwait1';

--send
SELECT a00 FROM t1 WHERE a00 = 'ast';

--connection con2
SET DEBUG_SYNC = 'rw_s_lock_waiting SIGNAL lockwait2';

--send
SELECT a00 FROM t1 WHERE a00 = 'dyw';

--connection default
SET DEBUG_SYNC = 'now WAIT_FOR lockwait1';
SET DEBUG_SYNC = 'now WAIT_FOR lockwait2';

SET GLOBAL DEBUG = "-d,pessimistic_row_purge_clust";
SET DEBUG_SYNC = "now SIGNAL pessimistic_row_purge_clust_continue";

--connection con1
--reap

--connection con2
--reap

--connection default
ANALYZE TABLE t1;
SELECT CLUST_INDEX_SIZE FROM information_schema.INNODB_TABLESTATS WHERE NAME = 'test/t1';



SET DEBUG_SYNC = 'RESET';

--connection default
--disconnect con1
--disconnect con2

DROP TABLE t1;

--disable_query_log
SET GLOBAL innodb_limit_optimistic_insert_debug = @old_innodb_limit_optimistic_insert_debug;
SET GLOBAL innodb_adaptive_hash_index = @old_innodb_adaptive_hash_index;
SET GLOBAL innodb_stats_persistent = @old_innodb_stats_persistent;
SET GLOBAL innodb_flush_log_at_trx_commit = @old_innodb_flush_log_at_trx_commit;
--enable_query_log


--source include/wait_until_count_sessions.inc
--#
-- source: suite/innodb/t/innodb_bug30423.test:13
select @@innodb_stats_method;
--#
-- source: suite/innodb/t/innodb_bug30423.test:22
DROP TABLE IF EXISTS bug30243_1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:23
CREATE TABLE bug30243_1 (
  org_id int(11) NOT NULL default '0',
  UNIQUE KEY (org_id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:29
INSERT INTO bug30243_1 VALUES (11),(15),(16),(17),(19),(20),(21),(23),(24),
(25),(26),(27),(28),(29),(30),(31),(32),(33),(34),(35),(37),(38),(40),(41),
(42),(43),(44),(45),(46),(47),(48),(49),(50),(51),(52),(53),(54),(55),(56),
(57),(58),(59),(60),(61),(62),(63),(64),(65),(66),(67),(68),(69),(70),(71),
(72),(73),(74),(75),(76),(77),(78),(79),(80),(81),(82),(83),(84),(85),(86),
(87),(88),(89),(90),(91),(92),(93),(94),(95),(96),(97),(98),(99),(100),(101),
(102),(103),(104),(105),(106),(107),(108),(109),(110),(111),(112),(113),(114),
(115),(116),(117),(118),(119),(120),(121),(122),(123),(124),(125),(126),(127),
(128),(129),(130),(131),(132),(133),(134),(135),(136),(137),(138),(139),(140),
(141),(142),(143),(144),(145);
--#
-- source: suite/innodb/t/innodb_bug30423.test:41
DROP TABLE IF EXISTS bug30243_3;
--#
-- source: suite/innodb/t/innodb_bug30423.test:42
CREATE TABLE bug30243_3 (
  org_id int(11) default NULL,
  KEY (org_id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:47
INSERT INTO bug30243_3 VALUES (NULL);
--#
-- source: suite/innodb/t/innodb_bug30423.test:53
INSERT INTO bug30243_3 SELECT NULL FROM bug30243_3;
--#
-- source: suite/innodb/t/innodb_bug30423.test:57
INSERT INTO bug30243_3 VALUES (34),(34),(35),(56),(58),(62),(62),(64),(65),(66),(80),(135),(137),(138),(139),(140),(142),(143),(144),(145);
--#
-- source: suite/innodb/t/innodb_bug30423.test:60
DROP TABLE IF EXISTS bug30243_2;
--#
-- source: suite/innodb/t/innodb_bug30423.test:61
CREATE TABLE bug30243_2 (
  org_id int(11) default NULL,
  KEY `contacts$org_id` (org_id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:66
INSERT INTO bug30243_2 VALUES (NULL);
--#
-- source: suite/innodb/t/innodb_bug30423.test:72
INSERT INTO bug30243_2 SELECT NULL FROM bug30243_2;
--#
-- source: suite/innodb/t/innodb_bug30423.test:76
INSERT INTO bug30243_2 VALUES (11),(15),(16),(17),(20),(21),(23),(24),(25),
(26),(27),(28),(29),(30),(31),(32),(33),(34),(37),(38),(40),(41),(42),(43),
(44),(45),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),
(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),
(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),
(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),
(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),
(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(46),(48),
(48),(50),(51),(52),(52),(53),(54),(55),(57),(60),(61),(62),(62),(62),(62),
(62),(63),(64),(64),(65),(66),(66),(67),(68),(69),(70),(71),(72),(73),(74),
(75),(76),(77),(78),(79),(80),(80),(81),(82),(83),(84),(85),(86),(87),(88),
(89),(90),(91),(92),(93),(94),(95),(96),(97),(98),(99),(100),(101),(102),
(103),(104),(105),(106),(107),(108),(109),(110),(111),(112),(113),(114),
(115),(116),(117),(118),(119),(120),(121),(122),(123),(124),(125),(126),
(127),(128),(129),(130),(131),(132),(133),(133),(135),(135),(135),(135),
(136),(136),(138),(138),(139),(139),(139),(140),(141),(141),(142),(143),
(143),(145),(145);
--#
-- source: suite/innodb/t/innodb_bug30423.test:100
select count(*) from bug30243_3 where org_id is not NULL;
--#
-- source: suite/innodb/t/innodb_bug30423.test:101
select count(*) from bug30243_3 where org_id is NULL;
--#
-- source: suite/innodb/t/innodb_bug30423.test:103
select count(*) from bug30243_2 where org_id is not NULL;
--#
-- source: suite/innodb/t/innodb_bug30423.test:104
select count(*) from bug30243_2 where org_id is NULL;
--#
-- source: suite/innodb/t/innodb_bug30423.test:117
explain SELECT COUNT(*), 0
	FROM bug30243_1 orgs
	LEFT JOIN bug30243_3 sa_opportunities
		ON orgs.org_id=sa_opportunities.org_id
	LEFT JOIN bug30243_2 contacts
		ON orgs.org_id=contacts.org_id ;
--#
-- source: suite/innodb/t/innodb_bug30423.test:165
explain SELECT COUNT(*), 0
	FROM bug30243_1 orgs
	LEFT JOIN bug30243_3 sa_opportunities
		ON orgs.org_id=sa_opportunities.org_id
	LEFT JOIN bug30243_2 contacts
		ON orgs.org_id=contacts.org_id;
--#
-- source: suite/innodb/t/innodb_bug30423.test:176
CREATE TABLE table_bug30423 (
  org_id int(11) default NULL,
  KEY(org_id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:181
INSERT INTO `table_bug30423` VALUES (NULL);
--#
-- source: suite/innodb/t/innodb_bug30423.test:187
INSERT INTO table_bug30423 SELECT NULL FROM table_bug30423;
--#
-- source: suite/innodb/t/innodb_bug30423.test:194
SELECT COUNT(*) FROM table_bug30423 WHERE org_id IS NULL;
--#
-- source: suite/innodb/t/innodb_bug30423.test:207
drop table bug30243_2;
--#
-- source: suite/innodb/t/innodb_bug30423.test:209
drop table bug30243_1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:211
drop table bug30243_3;
--#
-- source: suite/innodb/t/innodb_bug30423.test:213
drop table table_bug30423;
--#
-- source: suite/innodb/t/innodb_bug30594501.test:10
SELECT @@table_open_cache_instances;
--#
-- source: suite/innodb/t/innodb_bug30899683.test:12
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="zlibX";
--#
-- source: suite/innodb/t/innodb_bug30899683.test:15
SELECT TABLE_NAME, CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't1';
--#
-- source: suite/innodb/t/innodb_bug30899683.test:16
SELECT NAME, ROW_FORMAT, SPACE_TYPE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME = 'test/t1';
--#
-- source: suite/innodb/t/innodb_bug30919.test:26
CREATE PROCEDURE test.proc_part()
BEGIN
   DECLARE ins_count INT DEFAULT 1000;
   DECLARE del_count INT;
   DECLARE cur_user VARCHAR(255);
   DECLARE local_uuid VARCHAR(255);
   DECLARE local_time TIMESTAMP;

   SET local_time= NOW();
   SET cur_user= CURRENT_USER();
   SET local_uuid= UUID();

   WHILE ins_count > 0 DO
     INSERT INTO test.part_tbl VALUES (NULL, NOW(), USER() , UUID(),
                                   ins_count,'Going to test MBR for MySQL');
     SET ins_count = ins_count - 1;
   END WHILE;
   SELECT MAX(id) FROM test.part_tbl INTO del_count;
   WHILE del_count > 0 DO
     DELETE FROM test.part_tbl WHERE id = del_count;
     select count(*) as internal_count, del_count  
     FROM test.part_tbl;                           
     SET del_count = del_count - 2;
   END WHILE;
END|

delimiter ;|




--horizontal_results

CALL test.proc_part();

select count(*) as Part from test.part_tbl;



DROP PROCEDURE test.proc_part;
DROP TABLE test.part_tbl;
--#
-- source: suite/innodb/t/innodb_bug31205266.test:34
select * from t1 where ggid='test2';
--#
-- source: suite/innodb/t/innodb_bug31205266.test:40
update t1 set ggid='test0' where id=2;
--#
-- source: suite/innodb/t/innodb_bug31205266.test:41
insert into t1 (ggid,passwd) values ('test2','www');
--#
-- source: suite/innodb/t/innodb_bug33405696.test:6
CREATE TABLE t1(id INT PRIMARY key, val VARCHAR(16000));
--#
-- source: suite/innodb/t/innodb_bug33405696.test:9
INSERT INTO t1 (id,val) VALUES (0, "x");
--#
-- source: suite/innodb/t/innodb_bug33405696.test:12
INSERT INTO t1 (id,val)
  SELECT (SELECT MAX(id) FROM t1)+1000+id, "x" FROM t1;
--#
-- source: suite/innodb/t/innodb_bug33405696.test:28
SELECT * FROM t1 WHERE id=894000 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug33405696.test:29
SELECT * FROM t1 WHERE id=895000 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug33405696.test:60
DELETE FROM t1 WHERE id = 894000;
--#
-- source: suite/innodb/t/innodb_bug33405696.test:69
SELECT lock_page_name(engine_lock_id),lock_mode,lock_status,lock_data
FROM performance_schema.data_locks WHERE LOCK_TYPE='RECORD';
--#
-- source: suite/innodb/t/innodb_bug33405696.test:103
INSERT INTO t1 (id,val) VALUES (893007, REPEAT("x",2000));
--#
-- source: suite/innodb/t/innodb_bug33405696.test:115
INSERT INTO t1 (id,val) VALUES (894000, "x");
--#
-- source: suite/innodb/t/innodb_bug33405696.test:118
SELECT * FROM t1 WHERE id = 894000 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug33405696.test:123
SELECT * FROM t1 WHERE id = 894000;
--#
-- source: suite/innodb/t/innodb_bug34053.test:25
CREATE TABLE innodb_monitor (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:27
CREATE TABLE innodb_mem_validate (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:28
DROP TABLE innodb_mem_validate;
--#
-- source: suite/innodb/t/innodb_bug34053.test:29
CREATE TABLE innodb_sql (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:30
DROP TABLE innodb_sql;
--#
-- source: suite/innodb/t/innodb_bug34053.test:31
CREATE TABLE innodb_monitorx (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:32
DROP TABLE innodb_monitorx;
--#
-- source: suite/innodb/t/innodb_bug34053.test:33
CREATE TABLE innodb_monito (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:34
DROP TABLE innodb_monito;
--#
-- source: suite/innodb/t/innodb_bug34053.test:35
CREATE TABLE xinnodb_monitor (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:36
DROP TABLE xinnodb_monitor;
--#
-- source: suite/innodb/t/innodb_bug34053.test:37
CREATE TABLE nnodb_monitor (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug34053.test:38
DROP TABLE nnodb_monitor;
--#
-- source: suite/innodb/t/innodb_bug34300.test:17
CREATE TABLE bug34300 (
  f4 TINYTEXT,
  f6 MEDIUMTEXT,
  f8 TINYBLOB
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug34300.test:23
INSERT INTO bug34300 VALUES ('xxx', repeat('a', 8459264), 'zzz');
--#
-- source: suite/innodb/t/innodb_bug34300.test:25
SELECT f4, f8 FROM bug34300;
--#
-- source: suite/innodb/t/innodb_bug34300.test:32
DROP TABLE bug34300;
--#
-- source: suite/innodb/t/innodb_bug34750489.test:14
CREATE TABLE t1(
  id INT,
  name VARCHAR(1000),
  g_col VARCHAR(20) GENERATED ALWAYS AS (concat(id, substr(`name`, 0, 10))) VIRTUAL,
  KEY idx_id_g_col(id, g_col));
--#
-- source: suite/innodb/t/innodb_bug34750489.test:36
UPDATE t1 SET id = id + 1;
--#
-- source: suite/innodb/t/innodb_bug35220.test:13
CREATE TABLE bug35220 (foreign_col INT, dummy_cant_delete_all_columns INT);
--#
-- source: suite/innodb/t/innodb_bug35220.test:14
ALTER TABLE bug35220 DROP foreign_col;
--#
-- source: suite/innodb/t/innodb_bug35220.test:15
DROP TABLE bug35220;
--#
-- source: suite/innodb/t/innodb_bug38231.test:12
DROP TABLE IF EXISTS bug38231_1;
--#
-- source: suite/innodb/t/innodb_bug38231.test:13
CREATE TABLE bug38231_1 (a INT);
--#
-- source: suite/innodb/t/innodb_bug38231.test:65
DROP TABLE bug38231_1;
--#
-- source: suite/innodb/t/innodb_bug39438.test:17
DROP TABLE IF EXISTS bug39438;
--#
-- source: suite/innodb/t/innodb_bug39438.test:19
CREATE TABLE bug39438 (id INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_bug39438.test:50
DROP TABLE bug39438;
--#
-- source: suite/innodb/t/innodb_bug40360.test:10
CREATE TABLE bug40360 (a INT) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug40360.test:12
INSERT INTO bug40360 VALUES (1);
--#
-- source: suite/innodb/t/innodb_bug40360.test:14
DROP TABLE bug40360;
--#
-- source: suite/innodb/t/innodb_bug40565.test:3
create table bug40565(value decimal(4,2)) engine=innodb;
--#
-- source: suite/innodb/t/innodb_bug40565.test:4
insert into bug40565 values (1), (null);
--#
-- source: suite/innodb/t/innodb_bug40565.test:6
update bug40565 set value=NULL;
--#
-- source: suite/innodb/t/innodb_bug40565.test:9
drop table bug40565;
--#
-- source: suite/innodb/t/innodb_bug41904.test:6
CREATE TABLE bug41904 (id INT PRIMARY KEY, uniquecol CHAR(15)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug41904.test:8
INSERT INTO bug41904 VALUES (1,NULL), (2,NULL);
--#
-- source: suite/innodb/t/innodb_bug41904.test:10
CREATE UNIQUE INDEX ui ON bug41904 (uniquecol);
--#
-- source: suite/innodb/t/innodb_bug41904.test:12
DROP TABLE bug41904;
--#
-- source: suite/innodb/t/innodb_bug42101-nonzero.test:9
select @@innodb_commit_concurrency;
--#
-- source: suite/innodb/t/innodb_bug42419.test:23
CREATE TABLE t1 (a INT AUTO_INCREMENT PRIMARY KEY, b INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_bug42419.test:29
CREATE TEMPORARY TABLE t1_tmp ( b INT );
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
-- source: suite/innodb/t/innodb_bug47621.test:13
create index orgs on bug47621(sales_acct_id);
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
-- source: suite/innodb/t/innodb_bug47621.test:50
drop table bug47621_shirt;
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
-- source: suite/innodb/t/innodb_bug47622.test:28
drop index IDX_B on bug47622;
--#
-- source: suite/innodb/t/innodb_bug47622.test:34
create index idx on bug47622(seq, arg_id);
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
-- source: suite/innodb/t/innodb_bug51378.test:32
create unique index idx3 on bug51378(col1, col3);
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
-- source: suite/innodb/t/innodb_bug53046.test:33
UPDATE bug53046_1 SET c1 = c1 - 1;
--#
-- source: suite/innodb/t/innodb_bug53046.test:35
DELETE FROM bug53046_1;
--#
-- source: suite/innodb/t/innodb_bug53046.test:38
INSERT INTO bug53046_2 VALUES (1);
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
-- source: suite/innodb/t/innodb_bug53290.test:22
drop table bug53290;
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
-- source: suite/innodb/t/innodb_bug53592.test:34
drop table bug53592;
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
-- source: suite/innodb/t/innodb_bug53756.test:172
DROP TABLE bug_53756;
--#
-- source: suite/innodb/t/innodb_bug54044.test:7
CREATE TEMPORARY TABLE table_54044 ENGINE = INNODB
 AS SELECT IF(NULL  IS NOT NULL, NULL, NULL);
--#
-- source: suite/innodb/t/innodb_bug54044.test:10
DROP TABLE table_54044;
--#
-- source: suite/innodb/t/innodb_bug54044.test:14
CREATE TABLE tmp ENGINE = INNODB
 AS SELECT COALESCE(NULL, NULL, NULL), GREATEST(NULL, NULL), NULL;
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
-- source: suite/innodb/t/innodb_bug56947.test:15
drop table bug56947;
--#
-- source: suite/innodb/t/innodb_bug57252.test:12
CREATE TABLE bug57252 (a INT, KEY akey (a)) ENGINE=INNODB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb_bug57252.test:32
SELECT cardinality FROM information_schema.statistics
WHERE table_name='bug57252' AND index_name='akey';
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
-- source: suite/innodb/t/innodb_bug59410.test:25
drop table bug59410_2;
--#
-- source: suite/innodb/t/innodb_bug59641.test:4
CREATE TABLE t(a INT PRIMARY KEY, b INT)ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_bug59641.test:5
INSERT INTO t VALUES(2,2),(4,4),(8,8),(16,16),(32,32);
--#
-- source: suite/innodb/t/innodb_bug59641.test:16
INSERT INTO t VALUES(3,47),(5,67);
--#
-- source: suite/innodb/t/innodb_bug59641.test:17
UPDATE t SET b=2*b WHERE a BETWEEN 5 AND 8;
--#
-- source: suite/innodb/t/innodb_bug59641.test:25
UPDATE t SET b=4*a WHERE a=32;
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
-- source: suite/innodb/t/innodb_collation_test.test:21
CREATE TABLE `???]?yt???c??.?t??*?nb???%fk2???1??\?` (c1 int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
--#
-- source: suite/innodb/t/innodb_collation_test.test:25
CREATE TABLE `mytest` (c1 int);
--#
-- source: suite/innodb/t/innodb_collation_test.test:30
SELECT COUNT(*) FROM mytest;
--#
-- source: suite/innodb/t/innodb_collation_test.test:31
SELECT COUNT(*) FROM `???]?yt???c??.?t??*?nb???%fk2???1??\?`;
--#
-- source: suite/innodb/t/innodb_collation_test.test:54
CREATE TABLE `???]?yt???c??.?t??*?nb???%fk2???1??\?` (c1 int)
 ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:4
CREATE TABLE t1 (id INT PRIMARY KEY, c1 VARCHAR(32)) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb3;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:7
SELECT TABLE_ID INTO @old_table_id
  FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME = 'test/t1';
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
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:131
CREATE TABLE t1 (id INT PRIMARY KEY, i1 INT, c1 VARCHAR(32)) ENGINE = InnoDB
  DEFAULT CHARACTER SET utf8mb3;
--#
-- source: suite/innodb/t/innodb_convert_utf8mb4_inplace_debug.test:133
INSERT INTO t1 VALUES (1, 10, 'first'), (2, 20, 'second'),
  (3, 10, 'duplicate');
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
-- source: suite/innodb/t/innodb_corrupt_bit.test:359
SELECT a, b, c1, v, t, st_astext(p) FROM t5 WHERE b > 2;
--#
-- source: suite/innodb/t/innodb_corrupt_bit.test:403
DROP TABLE t3, t4, t5, t6;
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
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:30
INSERT INTO ttext1 VALUES(4, REPEAT('abcdef', 10000));
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:32
SELECT COUNT(*) FROM ttext1;
--#
-- source: suite/innodb/t/innodb_extend_and_initialize_debug.test:34
DROP TABLE ttext1;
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
-- source: suite/innodb/t/innodb_force_recovery.test:76
drop index idx on t2;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:79
update t2 set f1=3 where f2=2;
--#
-- source: suite/innodb/t/innodb_force_recovery.test:82
create table t1(f1 int not null)engine=innodb;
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
-- source: suite/innodb/t/innodb_mysql.test:47
CREATE TABLE t1 ( a INT ) ENGINE=InnoDB;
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
-- source: suite/innodb/t/innodb_open_files_priv.test:21
SELECT * FROM performance_schema.global_status WHERE variable_name like 'SYSTEM_VARIABLES_ADMIN';
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:24
SELECT @@innodb_open_files;
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:44
SELECT @@innodb_open_files ;
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:47
SELECT innodb_set_open_files_limit(10);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:80
SELECT innodb_set_open_files_limit(2147483647);
--#
-- source: suite/innodb/t/innodb_open_files_priv.test:116
SELECT innodb_set_open_files_limit(4000);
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
-- source: suite/innodb/t/innodb_read_only-1.test:45
CREATE TABLE t1 ( i int PRIMARY KEY , j blob) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:47
INSERT INTO t1 VALUES (1,repeat('a',200)),(2,repeat('b',200)),(3,repeat('c',200));
--#
-- source: suite/innodb/t/innodb_read_only-1.test:48
SELECT i,LEFT(j,20) FROM t1 ORDER BY i;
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
-- source: suite/innodb/t/innodb_read_only-1.test:90
CREATE TABLE t2 ( i int ,j blob) ENGINE = Innodb;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:92
UPDATE t1 SET i = i+1;
--#
-- source: suite/innodb/t/innodb_read_only-1.test:106
CREATE TABLE t2 ( i int , j blob) ENGINE = Innodb;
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
-- source: suite/innodb/t/innodb_read_only.test:13
CREATE TABLE WL6445.t1(c1 INT, c2 INT, INDEX sec_idx(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb_read_only.test:14
INSERT INTO WL6445.t1 VALUES(0,0),(1,1),(2,2);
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
-- source: suite/innodb/t/innodb_read_only.test:51
DROP TABLE WL6445.t1;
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
-- source: suite/innodb/t/innodb_rename_index.test:509
CREATE TABLE t (a INT, INDEX iiiii (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_rename_index.test:510
INSERT INTO t SET a=NULL;
--#
-- source: suite/innodb/t/innodb_rename_index_err.test:14
CREATE TABLE t (c1 INT, c2 INT, KEY i2 (c2)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_replace.test:21
INSERT INTO t1 VALUES(3,2);
--#
-- source: suite/innodb/t/innodb_replace.test:26
SELECT * FROM t1 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:44
INSERT INTO t1 VALUES(3,3) ON DUPLICATE KEY UPDATE b=b+10;
--#
-- source: suite/innodb/t/innodb_replace.test:53
REPLACE INTO t1 VALUES(3,4);
--#
-- source: suite/innodb/t/innodb_replace.test:72
INSERT INTO t1 VALUES(3,5) ON DUPLICATE KEY UPDATE b=b+20;
--#
-- source: suite/innodb/t/innodb_replace.test:79
SELECT b FROM t1 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:98
SELECT b FROM t1 WHERE a=3 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:102
SELECT b FROM t1 WHERE a=3 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_replace.test:123
SELECT * FROM t1 WHERE a=3 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/innodb_replace.test:127
SELECT * FROM t1 WHERE a=3 FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_replace.test:150
SELECT a,b FROM t1 LOCK IN SHARE MODE;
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
-- source: suite/innodb/t/innodb_replace.test:207
INSERT INTO t1 VALUES(70, 80);
--#
-- source: suite/innodb/t/innodb_row_log_read.test:15
create table t1(d1 longblob);
--#
-- source: suite/innodb/t/innodb_row_log_read.test:18
insert into t1(d1) values (repeat(UNHEX('000f'), 1022*1022*88));
--#
-- source: suite/innodb/t/innodb_row_log_read.test:29
insert into t1(d1) values (repeat(UNHEX('000f'), 1022*3));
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
-- source: suite/innodb/t/innodb_set_open_files_limit_concurrent.test:31
SELECT innodb_set_open_files_limit(250);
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
-- source: suite/innodb/t/innodb_stats_external_pages.test:83
DROP TABLE bug18384390;
--#
-- source: suite/innodb/t/innodb_stats_fetch.test:12
CREATE TABLE test_ps_fetch
(a INT, b INT, c INT, d INT, PRIMARY KEY (a, b), INDEX idx (c, d))
ENGINE=INNODB STATS_PERSISTENT=1;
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
-- source: suite/innodb/t/innodb_stats_rename_table_if_exists.test:57
DROP TABLE stats_rename2;
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:31
SELECT stat_name, stat_value FROM mysql.innodb_index_stats
WHERE table_name='test_ps_sample_pages_used' AND stat_name='n_leaf_pages';
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:37
SELECT sample_size FROM mysql.innodb_index_stats
WHERE table_name='test_ps_sample_pages_used' AND stat_name='n_diff_pfx01';
--#
-- source: suite/innodb/t/innodb_stats_sample_pages.test:49
DROP TABLE test_ps_sample_pages_used;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:13
CREATE TABLE test_ps_auto_recalc (a INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_auto_recalc.test:16
SELECT create_options FROM information_schema.tables
WHERE table_name='test_ps_auto_recalc';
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
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:7
CREATE TABLE test_ps_sample_pages (a INT, PRIMARY KEY (a)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb_stats_table_flag_sample_pages.test:10
SELECT create_options FROM information_schema.tables
WHERE table_name='test_ps_sample_pages';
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
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:24
drop table user_stopword_1, user_stopword_2;
--#
-- source: suite/innodb/t/innodb_sys_var_valgrind.test:28
select @@innodb_buffer_pool_filename;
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
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:49
CREATE TABLE t1(col1 INT PRIMARY KEY);
--#
-- source: suite/innodb/t/innodb_thread_concurrency_debug.test:54
UPDATE t1 SET col1 = 20 where col1 = 10;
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
-- source: suite/innodb/t/instant_add_column_basic.test:59
CREATE TABLE t1 (col1 INT, col2 INT AS (col1 + col1), INDEX (col2));
--#
-- source: suite/innodb/t/instant_add_column_basic.test:61
INSERT INTO t1(col1) VALUES(10), (20), (30), (40);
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
-- source: suite/innodb/t/instant_add_column_long.test:138
insert into ibstd_02 (a,d,b,c) values ('11145','6', repeat('0.239180696635419urourrooorlaaccocacarlaclolou','1'), repeat('lcoraoorouroucaraoooocaoooaracuuoccacuccuocracrlooorolaoraloluoolaoouacuoocaloaoclcalorololrcrurcauru','1'));
--#
-- source: suite/innodb/t/instant_add_column_long.test:140
select * from ibstd_02;
--#
-- source: suite/innodb/t/instant_add_column_long.test:142
drop table ibstd_02;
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
-- source: suite/innodb/t/instant_ddl_index_log_version.test:16
CREATE TABLE t1 (C1 CHAR(10), C2 CHAR(10));
--#
-- source: suite/innodb/t/instant_ddl_index_log_version.test:17
INSERT INTO t1 VALUES ("r1c1", "r1c2");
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
-- source: suite/innodb/t/instant_ddl_limitations.test:64
CREATE TEMPORARY TABLE tmp1(a INT, b INT);
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:72
DROP TABLE tmp1;
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:92
CREATE TABLE t1(a TEXT, b TEXT, FULLTEXT(a,b));
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:93
INSERT INTO t1 VALUES('test1', 'test2');
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:111
CREATE TABLE t1 (c1 INT KEY, c2 INT);
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:125
CREATE TABLE t1 (c1 INT KEY, c2 INT, INDEX idx(c2));
--#
-- source: suite/innodb/t/instant_ddl_limitations.test:155
ALTER TABLE t1 ADD COLUMN c257 INT;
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
-- source: suite/innodb/t/instant_ddl_upgrade_metadata.test:165
CREATE TABLE t1 (c1 char(10), c2 char(10), c3 char(10));
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:117
DROP TABLE t1_part;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:118
DROP TABLE t2_part;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:180
DROP TABLE t3_part;
--#
-- source: suite/innodb/t/instant_ddl_upgrade_part_metadata.test:186
INSERT INTO t1_part VALUES(10, "r1c2");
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
-- source: suite/innodb/t/instant_rename_column.test:40
SELECT * FROM tpart;
--#
-- source: suite/innodb/t/instant_rename_column.test:66
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, c3 INT,  INDEX(c2));
--#
-- source: suite/innodb/t/instant_rename_column.test:67
CREATE TABLE t1c (c1 INT PRIMARY KEY, c2 INT,
                  CONSTRAINT t1c1 FOREIGN KEY (c2) REFERENCES t1(c2));
--#
-- source: suite/innodb/t/instant_rename_column.test:87
CREATE TABLE t1 (c1 INT, c2 INT, c3 INT NOT NULL, UNIQUE INDEX (c3));
--#
-- source: suite/innodb/t/instant_rename_column.test:88
CREATE TABLE t1c (c1 INT, c2 INT, c3 INT NOT NULL,
                  CONSTRAINT fk1 FOREIGN KEY (c3) REFERENCES t1(c3));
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
-- source: suite/innodb/t/instant_rename_column.test:198
DROP TABLE tenum;
--#
-- source: suite/innodb/t/instant_rename_column.test:200
CREATE TABLE tset (c1 INT, c2 SET('a','b'));
--#
-- source: suite/innodb/t/instant_rename_column.test:201
INSERT INTO tset VALUES (1, 'a');
--#
-- source: suite/innodb/t/instant_rename_column.test:206
DROP TABLE tset;
--#
-- source: suite/innodb/t/instant_rename_column.test:210
CREATE TABLE tchange (c1 INT, c2 INT);
--#
-- source: suite/innodb/t/instant_rename_column.test:219
DROP TABLE tchange;
--#
-- source: suite/innodb/t/instant_rename_column.test:223
Create table t1 (c1 int KEY, c2 int, c3 int, c4 int);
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
-- source: suite/innodb/t/iodku_debug.test:62
CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY, b INT, UNIQUE KEY(b));
--#
-- source: suite/innodb/t/iodku_debug.test:64
INSERT INTO t1 VALUES(2, 300);
--#
-- source: suite/innodb/t/iodku_debug.test:69
INSERT INTO t1 VALUES(3, 300);
--#
-- source: suite/innodb/t/iodku_debug.test:91
INSERT INTO t1 VALUES(1, 300);
--#
-- source: suite/innodb/t/iodku_debug.test:128
CREATE TABLE t1 (a INT PRIMARY KEY, b INT, UNIQUE KEY(b));
--#
-- source: suite/innodb/t/iodku_debug.test:135
INSERT INTO t1 VALUES(2,10);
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
-- source: suite/innodb/t/json-read-uncommitted.test:20
select f2 from t1 where f1 = 1;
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
