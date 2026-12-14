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
-- source: t/1st.test:2
select schema_name from information_schema.schemata order by schema_name;
--#
-- source: t/1st.test:3
show tables in mysql where Tables_in_mysql != 'ndb_binlog_index';
--#
-- source: t/alias.test:2
DROP TABLE IF EXISTS t1;
--#
-- source: t/alias.test:4
SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
--#
-- source: t/alias.test:5
CREATE TABLE t1 (
  cont_nr int(11) NOT NULL auto_increment,
  ver_nr int(11) NOT NULL default '0',
  aufnr int(11) NOT NULL default '0',
  username varchar(50) NOT NULL default '',
  hdl_nr int(11) NOT NULL default '0',
  eintrag date NOT NULL default '0000-00-00',
  st_klasse varchar(40) NOT NULL default '',
  st_wert varchar(40) NOT NULL default '',
  st_zusatz varchar(40) NOT NULL default '',
  st_bemerkung varchar(255) NOT NULL default '',
  kunden_art varchar(40) NOT NULL default '',
  mcbs_knr int(11) default NULL,
  mcbs_aufnr int(11) NOT NULL default '0',
  schufa_status char(1) default '?',
  bemerkung text,
  wirknetz text,
  wf_igz int(11) NOT NULL default '0',
  tarifcode varchar(80) default NULL,
  recycle char(1) default NULL,
  sim varchar(30) default NULL,
  mcbs_tpl varchar(30) default NULL,
  emp_nr int(11) NOT NULL default '0',
  laufzeit int(11) default NULL,
  hdl_name varchar(30) default NULL,
  prov_hdl_nr int(11) NOT NULL default '0',
  auto_wirknetz varchar(50) default NULL,
  auto_billing varchar(50) default NULL,
  touch timestamp NOT NULL,
  kategorie varchar(50) default NULL,
  kundentyp varchar(20) NOT NULL default '',
  sammel_rech_msisdn varchar(30) NOT NULL default '',
  p_nr varchar(9) NOT NULL default '',
  suffix char(3) NOT NULL default '',
  PRIMARY KEY (cont_nr),
  KEY idx_aufnr(aufnr),
  KEY idx_hdl_nr(hdl_nr),
  KEY idx_st_klasse(st_klasse),
  KEY ver_nr(ver_nr),
  KEY eintrag_idx(eintrag),
  KEY emp_nr_idx(emp_nr),
  KEY wf_igz(wf_igz),
  KEY touch(touch),
  KEY hdl_tag(eintrag,hdl_nr),
  KEY prov_hdl_nr(prov_hdl_nr),
  KEY mcbs_aufnr(mcbs_aufnr),
  KEY kundentyp(kundentyp),
  KEY p_nr(p_nr,suffix)
);
--#
-- source: t/alias.test:66
SELECT ELT(FIELD(kundentyp,'PP','PPA','PG','PGA','FK','FKA','FP','FPA','K','KA','V','VA',''), 'Privat (Private Nutzung)','Privat (Private Nutzung) Sitz im Ausland','Privat (geschaeftliche Nutzung)','Privat (geschaeftliche Nutzung) Sitz im Ausland','Firma (Kapitalgesellschaft)','Firma (Kapitalgesellschaft) Sitz im Ausland','Firma (Personengesellschaft)','Firma (Personengesellschaft) Sitz im Ausland','oeff. rechtl. Koerperschaft','oeff. rechtl. Koerperschaft Sitz im Ausland','Eingetragener Verein','Eingetragener Verein Sitz im Ausland','Typ unbekannt') AS Kundentyp ,kategorie FROM t1 WHERE hdl_nr < 2000000 AND kategorie IN ('Prepaid','Mobilfunk') AND st_klasse = 'Workflow' GROUP BY kundentyp ORDER BY kategorie;
--#
-- source: t/alias.test:69
drop table t1;
--#
-- source: t/alias.test:75
CREATE TABLE t1 (
  AUFNR varchar(12) NOT NULL default '',
  PLNFL varchar(6) NOT NULL default '',
  VORNR varchar(4) NOT NULL default '',
  xstatus_vor smallint(5) unsigned NOT NULL default '0'
);
--#
-- source: t/alias.test:82
INSERT INTO t1 VALUES ('40004712','000001','0010',9);
--#
-- source: t/alias.test:83
INSERT INTO t1 VALUES ('40004712','000001','0020',0);
--#
-- source: t/alias.test:85
UPDATE t1 SET t1.xstatus_vor = Greatest(t1.xstatus_vor,1) WHERE t1.aufnr =
"40004712" AND t1.plnfl = "000001" AND t1.vornr > "0010" ORDER BY t1.vornr
ASC LIMIT 1;
--#
-- source: t/alias.test:98
drop table if exists t1,t2,t3;
--#
-- source: t/alias.test:101
create table t1 (a int, b int, c int);
--#
-- source: t/alias.test:102
create table t2 (d int);
--#
-- source: t/alias.test:103
create table t3 (a1 int, b1 int, c1 int);
--#
-- source: t/alias.test:104
insert into t1 values(1,2,3);
--#
-- source: t/alias.test:105
insert into t1 values(11,22,33);
--#
-- source: t/alias.test:106
insert into t2 values(99);
--#
-- source: t/alias.test:110
select t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:112
select t2.* as 'with_alias' from t2;
--#
-- source: t/alias.test:114
select t1.*, t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:116
select t1.* as 'with_alias', t1.* from t1;
--#
-- source: t/alias.test:118
select t1.* as 'with_alias', t1.* as 'alias2' from t1;
--#
-- source: t/alias.test:120
select t1.* as 'with_alias', a, t1.* as 'alias2' from t1;
--#
-- source: t/alias.test:124
select a, t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:126
select t1.* as 'with_alias', a from t1;
--#
-- source: t/alias.test:128
select a, t1.* as 'with_alias', b from t1;
--#
-- source: t/alias.test:130
select (select d from t2 where d > a), t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:132
select t1.* as 'with_alias', (select a from t2 where d > a) from t1;
--#
-- source: t/alias.test:136
select a as 'x', t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:138
select t1.* as 'with_alias', a as 'x' from t1;
--#
-- source: t/alias.test:140
select a as 'x', t1.* as 'with_alias', b as 'x' from t1;
--#
-- source: t/alias.test:142
select (select d from t2 where d > a) as 'x', t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:144
select t1.* as 'with_alias', (select a from t2 where d > a) as 'x' from t1;
--#
-- source: t/alias.test:148
select (select t2.* as 'x' from t2) from t1;
--#
-- source: t/alias.test:150
select a, (select t2.* as 'x' from t2) from t1;
--#
-- source: t/alias.test:152
select t1.*, (select t2.* as 'x' from t2) from t1;
--#
-- source: t/alias.test:156
insert into t3 select t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:158
insert into t3 select t2.* as 'with_alias', 1, 2 from t2;
--#
-- source: t/alias.test:160
insert into t3 select t2.* as 'with_alias', d as 'x', d as 'z' from t2;
--#
-- source: t/alias.test:162
insert into t3 select t2.*, t2.* as 'with_alias', 3 from t2;
--#
-- source: t/alias.test:166
create table t3 select t1.* as 'with_alias' from t1;
--#
-- source: t/alias.test:168
create table t3 select t2.* as 'with_alias', 1, 2 from t2;
--#
-- source: t/alias.test:170
create table t3 select t2.* as 'with_alias', d as 'x', d as 'z' from t2;
--#
-- source: t/alias.test:172
create table t3 select t2.*, t2.* as 'with_alias', 3 from t2;
--#
-- source: t/alias.test:179
select t1.* from t1;
--#
-- source: t/alias.test:180
select t2.* from t2;
--#
-- source: t/alias.test:181
select t1.*, t1.* from t1;
--#
-- source: t/alias.test:182
select t1.*, a, t1.* from t1;
--#
-- source: t/alias.test:185
select a, t1.* from t1;
--#
-- source: t/alias.test:186
select t1.*, a from t1;
--#
-- source: t/alias.test:187
select a, t1.*, b from t1;
--#
-- source: t/alias.test:188
select (select d from t2 where d > a), t1.* from t1;
--#
-- source: t/alias.test:189
select t1.*, (select a from t2 where d > a) from t1;
--#
-- source: t/alias.test:192
select a as 'x', t1.* from t1;
--#
-- source: t/alias.test:193
select t1.*, a as 'x' from t1;
--#
-- source: t/alias.test:194
select a as 'x', t1.*, b as 'x' from t1;
--#
-- source: t/alias.test:195
select (select d from t2 where d > a) as 'x', t1.* from t1;
--#
-- source: t/alias.test:196
select t1.*, (select a from t2 where d > a) as 'x' from t1;
--#
-- source: t/alias.test:199
select (select t2.* from t2) from t1;
--#
-- source: t/alias.test:200
select a, (select t2.* from t2) from t1;
--#
-- source: t/alias.test:201
select t1.*, (select t2.* from t2) from t1;
--#
-- source: t/alias.test:204
insert into t3 select t1.* from t1;
--#
-- source: t/alias.test:205
insert into t3 select t2.*, 1, 2 from t2;
--#
-- source: t/alias.test:206
insert into t3 select t2.*, d as 'x', d as 'z' from t2;
--#
-- source: t/alias.test:207
insert into t3 select t2.*, t2.*, 3 from t2;
--#
-- source: t/alias.test:210
create table t4 select t1.* from t1;
--#
-- source: t/alias.test:211
drop table t4;
--#
-- source: t/alias.test:212
create table t4 select t2.*, 1, 2 from t2;
--#
-- source: t/alias.test:214
create table t4 select t2.*, d as 'x', d as 'z' from t2;
--#
-- source: t/alias.test:218
drop table t1,t2,t3;
--#
-- source: t/alias.test:219
SET sql_mode = default;
--#
-- source: t/all_persisted_variables.test:44
call mtr.add_suppression("Failed to set up SSL because of the following SSL library error");
--#
-- source: t/all_persisted_variables.test:45
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Changing innodb_extend_and_initialize not supported on this platform.");
--#
-- source: t/all_persisted_variables.test:46
call mtr.add_suppression("Failed to initialize TLS for channel: mysql_main");
--#
-- source: t/all_persisted_variables.test:47
call mtr.add_suppression("CA certificate/certficates is invalid. Please check logs for more details.");
--#
-- source: t/all_persisted_variables.test:48
call mtr.add_suppression("Failed to validate certificate .*");
--#
-- source: t/all_persisted_variables.test:49
call mtr.add_suppression("Server certificate .* verification has failed. Check logs for more details");
--#
-- source: t/all_persisted_variables.test:50
call mtr.add_suppression("Failed to set up TLS. Check logs for details");
--#
-- source: t/all_persisted_variables.test:51
call mtr.add_suppression("Internal TLS error error.*");
--#
-- source: t/almost_full.test:10
call mtr.add_suppression("The table 't1' is full");
--#
-- source: t/almost_full.test:13
drop table if exists t1;
--#
-- source: t/almost_full.test:17
CREATE TABLE t1 (a int auto_increment primary key not null, b longtext) ENGINE=MyISAM;
--#
-- source: t/almost_full.test:23
INSERT INTO t1 SET b=repeat('a',200);
--#
-- source: t/almost_full.test:28
DELETE FROM t1 WHERE a=1 or a=5;
--#
-- source: t/almost_full.test:31
INSERT INTO t1 SET b=repeat('a',600);
--#
-- source: t/almost_full.test:32
CHECK TABLE t1 EXTENDED;
--#
-- source: t/almost_full.test:35
UPDATE t1 SET b=repeat('a', 800) where a=10;
--#
-- source: t/almost_full.test:38
INSERT INTO t1 SET b=repeat('a',400);
--#
-- source: t/almost_full.test:41
DELETE FROM t1 WHERE a=2 or a=6;
--#
-- source: t/almost_full.test:42
UPDATE t1 SET b=repeat('a', 600) where a=11;
--#
-- source: t/alter_debug.test:8
CREATE TABLE test.t1(col INT);
--#
-- source: t/alter_debug.test:9
SET SESSION debug= "+d, enable_stack_overrun_post_alter_commit";
--#
-- source: t/alter_debug.test:13
ALTER TABLE test.t1 ADD COLUMN col1 CHAR;
--#
-- source: t/alter_debug.test:14
SET SESSION debug= "-d, enable_stack_overrun_post_alter_commit";
--#
-- source: t/alter_debug.test:15
DROP TABLE test.t1;
--#
-- source: t/alter_debug.test:21
CREATE TABLE t(x INT);
--#
-- source: t/alter_debug.test:22
SET debug = '+d,bug38625494';
--#
-- source: t/alter_debug.test:24
ALTER TABLE t ADD COLUMN y INT;
--#
-- source: t/alter_debug.test:25
SET debug = '-d,bug38625494';
--#
-- source: t/alter_debug.test:26
DROP TABLE t;
--#
-- source: t/alter_debug.test:35
SET SESSION debug= '+d,skip_dd_table_access_check';
--#
-- source: t/alter_debug.test:36
CREATE TABLE t1 (
a datetime
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_as_ci;
--#
-- source: t/alter_debug.test:41
SELECT CHARACTER_SET_NAME,COLLATION_NAME from information_schema.columns where
TABLE_NAME = 't1';
--#
-- source: t/alter_debug.test:44
SELECT t.name, c.name, c.collation_id, co.name FROM mysql.tables t,
mysql.columns c, mysql.collations co
WHERE c.table_id = t.id AND t.name = 't1' AND c.name = 'a' AND c.collation_id
= co.id;
--#
-- source: t/alter_debug.test:48
SELECT co.name = 'latin1_swedish_ci' AS EXPECTED_RESULT
FROM mysql.tables t, mysql.columns c, mysql.collations co
WHERE c.table_id = t.id AND t.name = 't1' AND
c.name = 'a' AND c.collation_id = co.id;
--#
-- source: t/alter_debug.test:54
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb4 collate utf8mb4_unicode_ci;
--#
-- source: t/alter_debug.test:71
ALTER TABLE t1 ENGINE = INNODB;
--#
-- source: t/alter_debug.test:74
SELECT CHARACTER_SET_NAME,COLLATION_NAME from information_schema.columns where TABLE_NAME = 'a';
--#
-- source: t/alter_debug.test:86
SET SESSION debug= '-d,skip_dd_table_access_check';
--#
-- source: t/alter_debug.test:87
DROP TABLE t1;
--#
-- source: t/alter_sync.test:24
CREATE TABLE t1 (pk INTEGER PRIMARY KEY);
--#
-- source: t/alter_sync.test:25
SET DEBUG_SYNC= 'before_storing_dd_object SIGNAL before_store WAIT_FOR cont';
--#
-- source: t/alter_sync.test:31
SET DEBUG_SYNC= 'now WAIT_FOR before_store';
--#
-- source: t/alter_sync.test:32
SELECT ID FROM INFORMATION_SCHEMA.PROCESSLIST WHERE INFO LIKE "ALTER TABLE%" INTO @thread_id;
--#
-- source: t/alter_sync.test:34
SET DEBUG_SYNC= 'now SIGNAL cont';
--#
-- source: t/alter_sync.test:47
SET DEBUG_SYNC= 'RESET';
--#
-- source: t/alter_sync_myisam.test:17
DROP SCHEMA IF EXISTS test_i_s;
--#
-- source: t/alter_sync_myisam.test:20
CREATE SCHEMA test_i_s;
--#
-- source: t/alter_sync_myisam.test:21
USE test_i_s;
--#
-- source: t/alter_sync_myisam.test:22
CREATE TABLE t1(a INT) ENGINE=MyISAM;
--#
-- source: t/alter_sync_myisam.test:25
SET DEBUG_SYNC='alter_table_before_rename_result_table SIGNAL blocked WAIT_FOR i_s_select';
--#
-- source: t/alter_sync_myisam.test:33
SET DEBUG_SYNC= 'now WAIT_FOR blocked';
--#
-- source: t/alter_sync_myisam.test:36
SELECT COUNT(TABLE_NAME) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='test_i_s' AND TABLE_NAME like '#sql%';
--#
-- source: t/alter_sync_myisam.test:37
SHOW TABLES FROM test_i_s;
--#
-- source: t/alter_sync_myisam.test:52
SET DEBUG_SYNC= 'now SIGNAL i_s_select';
--#
-- source: t/alter_sync_myisam.test:62
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='test_i_s';
--#
-- source: t/alter_sync_myisam.test:71
DROP SCHEMA test_i_s;
--#
-- source: t/alter_table-big.test:24
drop table if exists t1, t2, t3;
--#
-- source: t/alter_table-big.test:29
create table t1 (i int);
--#
-- source: t/alter_table-big.test:32
set debug_sync='alter_table_before_main_binlog SIGNAL parked WAIT_FOR go';
--#
-- source: t/alter_table-big.test:36
set debug_sync='now WAIT_FOR parked';
--#
-- source: t/alter_table-big.test:41
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "insert into t1 values ()";
--#
-- source: t/alter_table-big.test:46
set debug_sync='now SIGNAL go';
--#
-- source: t/alter_table-big.test:52
select * from t1;
--#
-- source: t/alter_table-big.test:62
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "rename table t1 to t2";
--#
-- source: t/alter_table-big.test:73
drop table t2;
--#
-- source: t/alter_table-big.test:86
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
           info = "insert into t2 values()";
--#
-- source: t/alter_table-big.test:97
select * from t2;
--#
-- source: t/alter_table-big.test:102
rename table t1 to t3;
--#
-- source: t/alter_table-big.test:106
drop table t3;
--#
-- source: t/alter_table-big.test:108
set debug_sync='RESET';
--#
-- source: t/alter_table-big.test:126
create temporary table t1 (i int) engine=innodb;
--#
-- source: t/alter_table-big.test:127
set debug= "+d,mysql_lock_tables_kill_query";
--#
-- source: t/alter_table-big.test:129
alter table t1 add index (i);
--#
-- source: t/alter_table-big.test:130
set debug= "-d,mysql_lock_tables_kill_query";
--#
-- source: t/alter_table-big.test:145
SET @old_lock_wait_timeout= @@lock_wait_timeout;
--#
-- source: t/alter_table-big.test:153
CREATE TABLE t1 (i INT);
--#
-- source: t/alter_table-big.test:154
LOCK TABLES t1 WRITE;
--#
-- source: t/alter_table-big.test:155
ALTER TABLE t1 RENAME TO t2;
--#
-- source: t/alter_table-big.test:157
SELECT * FROM t2;
--#
-- source: t/alter_table-big.test:161
SET @@lock_wait_timeout= 1;
--#
-- source: t/alter_table-big.test:164
SET @@lock_wait_timeout= @old_lock_wait_timeout;
--#
-- source: t/alter_table-big.test:167
SELECT * FROM t1;
--#
-- source: t/alter_table-big.test:170
UNLOCK TABLES;
--#
-- source: t/alter_table-big.test:176
LOCK TABLES t1 READ, t2 WRITE;
--#
-- source: t/alter_table-big.test:177
ALTER TABLE t2 RENAME TO t3;
--#
-- source: t/alter_table-big.test:181
INSERT INTO t3 values (1);
--#
-- source: t/alter_table-big.test:187
LOCK TABLES t1 READ, t3 WRITE, t3 AS a WRITE, t3 AS b READ;
--#
-- source: t/alter_table-big.test:188
ALTER TABLE t3 RENAME TO t4;
--#
-- source: t/alter_table-big.test:190
SELECT * FROM t4 AS a, t4 AS b;
--#
-- source: t/alter_table-big.test:191
INSERT INTO t4 VALUES (2);
--#
-- source: t/alter_table-big.test:192
DELETE a FROM t4 AS a, t4 AS b;
--#
-- source: t/alter_table-big.test:194
DELETE b FROM t4 AS a, t4 AS b;
--#
-- source: t/alter_table-big.test:201
CREATE DATABASE mysqltest;
--#
-- source: t/alter_table-big.test:203
ALTER TABLE t1 RENAME TO mysqltest.t1;
--#
-- source: t/alter_table-big.test:205
SELECT * FROM mysqltest.t1;
--#
-- source: t/alter_table-big.test:219
ALTER DATABASE mysqltest CHARACTER SET latin1;
--#
-- source: t/alter_table-big.test:224
DROP DATABASE mysqltest;
--#
-- source: t/alter_table-big.test:233
ALTER TABLE t1 ADD COLUMN j INT, RENAME TO t2, ALGORITHM=INPLACE;
--#
-- source: t/alter_table-big.test:256
ALTER TABLE t2 ADD COLUMN k INT, RENAME TO t3, ALGORITHM=INPLACE;
--#
-- source: t/alter_table-big.test:260
INSERT INTO t3 values (1, 2, 3);
--#
-- source: t/alter_table-big.test:268
ALTER TABLE t3 ADD COLUMN l INT, RENAME TO t4, ALGORITHM=INPLACE;
--#
-- source: t/alter_table-big.test:271
INSERT INTO t4 VALUES (2, 3, 4, 5);
--#
-- source: t/alter_table-big.test:283
ALTER TABLE t1 ADD COLUMN k INT, RENAME TO mysqltest.t1, ALGORITHM=INPLACE;
--#
-- source: t/alter_table-big.test:313
ALTER TABLE t1 ADD COLUMN j INT, RENAME TO t2, ALGORITHM=COPY;
--#
-- source: t/alter_table-big.test:336
ALTER TABLE t2 ADD COLUMN k INT, RENAME TO t3, ALGORITHM=COPY;
--#
-- source: t/alter_table-big.test:348
ALTER TABLE t3 ADD COLUMN l INT, RENAME TO t4, ALGORITHM=COPY;
--#
-- source: t/alter_table-big.test:363
ALTER TABLE t1 ADD COLUMN k INT, RENAME TO mysqltest.t1, ALGORITHM=COPY;
--#
-- source: t/alter_table-big_myisam.test:25
CREATE TABLE t1 (i INT) ENGINE=InnoDB;
--#
-- source: t/alter_table-big_myisam.test:26
CREATE TABLE t2 (i INT) ENGINE=MyISAM;
--#
-- source: t/alter_table-big_myisam.test:27
LOCK TABLES t1 WRITE, t2 WRITE;
--#
-- source: t/alter_table-big_myisam.test:28
SET @@debug='+d,injecting_fault_writing';
--#
-- source: t/alter_table-big_myisam.test:31
ALTER TABLE t1 RENAME TO t3;
--#
-- source: t/alter_table-big_myisam.test:32
SET @@debug='-d,injecting_fault_writing';
--#
-- source: t/alter_table-big_myisam.test:42
SELECT * FROM t3;
--#
-- source: t/alter_table-big_myisam.test:48
ALTER TABLE t2 RENAME TO t4;
--#
-- source: t/alter_table-big_myisam.test:56
SELECT * FROM t4;
--#
-- source: t/alter_table-big_myisam.test:89
ALTER TABLE t1 ADD COLUMN j INT, RENAME TO t3, ALGORITHM=INPLACE;
--#
-- source: t/alter_table-big_myisam.test:104
ALTER TABLE t2 RENAME COLUMN i TO j, RENAME TO t4, ALGORITHM=INPLACE;
--#
-- source: t/alter_table-big_myisam.test:145
ALTER TABLE t1 ADD COLUMN j INT, RENAME TO t3, ALGORITHM=COPY;
--#
-- source: t/alter_table-big_myisam.test:162
ALTER TABLE t2 RENAME COLUMN i TO j, RENAME TO t4, ALGORITHM=COPY;
--#
-- source: t/alter_table-big_myisam.test:198
ALTER TABLE t4 RENAME COLUMN j TO i, RENAME TO mysqltest.t4, ALGORITHM=COPY;
--#
-- source: t/alter_table-big_myisam.test:206
SELECT * FROM mysqltest.t4;
--#
-- source: t/alter_table-big_myisam.test:235
CREATE TABLE t1 (pk INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: t/alter_table-big_myisam.test:236
CREATE TABLE t2 (fk INT) ENGINE=MyISAM;
--#
-- source: t/alter_table-big_myisam.test:237
LOCK TABLES t2 WRITE, t1 WRITE;
--#
-- source: t/alter_table-big_myisam.test:241
ALTER TABLE t2 ADD FOREIGN KEY (fk) REFERENCES t1(pk), ENGINE=InnoDB, RENAME TO t3, ALGORITHM=COPY;
--#
-- source: t/alter_table-big_myisam.test:270
DELETE FROM t1;
--#
-- source: t/alter_table-big_myisam.test:290
SET debug="+d,exit_after_alter_table_before_rename";
--#
-- source: t/alter_table-big_myisam.test:292
ALTER TABLE t1 modify column a varchar(30);
--#
-- source: t/alter_table-big_myisam.test:293
SET debug="-d,exit_after_alter_table_before_rename";
--#
-- source: t/alter_table-big_myisam.test:296
SELECT COUNT(TABLE_NAME) FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_SCHEMA='test' AND TABLE_NAME like '#sql%';
--#
-- source: t/alter_table-big_myisam.test:298
SHOW TABLES FROM test;
--#
-- source: t/alter_table-big_myisam.test:331
drop table if exists t1, t2;
--#
-- source: t/alter_table-big_myisam.test:338
create table t1 (n1 int, n2 int, n3 int,
                key (n1, n2, n3),
                key (n2, n3, n1),
                key (n3, n1, n2));
--#
-- source: t/alter_table-big_myisam.test:342
create table t2 (i int) engine=innodb;
--#
-- source: t/alter_table-big_myisam.test:345
insert into t1 values (1, 2, 3);
--#
-- source: t/alter_table-big_myisam.test:350
set debug_sync='alter_table_enable_indexes SIGNAL parked WAIT_FOR go';
--#
-- source: t/alter_table-big_myisam.test:358
insert into t2 values (1);
--#
-- source: t/alter_table-big_myisam.test:364
select count(*) = 1 from information_schema.processlist
    where state = "Waiting for table metadata lock" and
          info = "insert into t1 values (1, 1, 1)";
--#
-- source: t/alter_table.test:9
SET SESSION information_schema_stats_expiry=0;
--#
-- source: t/alter_table.test:11
create table t1 (
col1 int not null auto_increment primary key,
col2 varchar(30) not null,
col3 varchar (20) not null,
col4 varchar(4) not null,
col5 enum('PENDING', 'ACTIVE', 'DISABLED') not null,
col6 int not null, to_be_deleted int);
--#
-- source: t/alter_table.test:18
insert into t1 values (2,4,3,5,"PENDING",1,7);
--#
-- source: t/alter_table.test:19
alter table t1
add column col4_5 varchar(20) not null after col4,
add column col7 varchar(30) not null after col5,
add column col8 datetime not null, drop column to_be_deleted,
change column col2 fourth varchar(30) not null after col3,
modify column col6 int not null first;
--#
-- source: t/alter_table.test:28
create table t1 (bandID MEDIUMINT UNSIGNED NOT NULL PRIMARY KEY, payoutID SMALLINT UNSIGNED NOT NULL) engine=myisam;
--#
-- source: t/alter_table.test:29
insert into t1 (bandID,payoutID) VALUES (1,6),(2,6),(3,4),(4,9),(5,10),(6,1),(7,12),(8,12);
--#
-- source: t/alter_table.test:30
alter table t1 add column new_col int, order by payoutid,bandid;
--#
-- source: t/alter_table.test:32
alter table t1 order by bandid,payoutid;
--#
-- source: t/alter_table.test:37
create table t1 (bandID MEDIUMINT UNSIGNED NOT NULL PRIMARY KEY, payoutID SMALLINT UNSIGNED NOT NULL) engine=InnoDB;
--#
-- source: t/alter_table.test:47
CREATE TABLE t1 (
GROUP_ID int(10) unsigned DEFAULT '0' NOT NULL,
LANG_ID smallint(5) unsigned DEFAULT '0' NOT NULL,
NAME varchar(80) DEFAULT '' NOT NULL,
PRIMARY KEY (GROUP_ID,LANG_ID),
KEY NAME (NAME));
--#
-- source: t/alter_table.test:54
ALTER TABLE t1 CHANGE NAME NAME CHAR(80) not null;
--#
-- source: t/alter_table.test:56
SHOW FULL COLUMNS FROM t1;
--#
-- source: t/alter_table.test:63
create table t1 (n int);
--#
-- source: t/alter_table.test:64
insert into t1 values(9),(3),(12),(10);
--#
-- source: t/alter_table.test:65
alter table t1 order by n;
--#
-- source: t/alter_table.test:69
CREATE TABLE t1 (
  id int(11) unsigned NOT NULL default '0',
  category_id tinyint(4) unsigned NOT NULL default '0',
  type_id tinyint(4) unsigned NOT NULL default '0',
  body text NOT NULL,
  user_id int(11) unsigned NOT NULL default '0',
  status enum('new','old') NOT NULL default 'new',
  PRIMARY KEY (id)
) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:86
CREATE TABLE t1 (AnamneseId int(10) unsigned NOT NULL auto_increment,B BLOB,PRIMARY KEY (AnamneseId)) engine=myisam;
--#
-- source: t/alter_table.test:87
insert into t1 values (null,"hello");
--#
-- source: t/alter_table.test:89
ALTER TABLE t1 ADD Column new_col int not null;
--#
-- source: t/alter_table.test:91
OPTIMIZE TABLE t1;
--#
-- source: t/alter_table.test:98
create table t1 (i int unsigned not null auto_increment primary key);
--#
-- source: t/alter_table.test:99
insert into t1 values (null),(null),(null),(null);
--#
-- source: t/alter_table.test:100
alter table t1 drop i,add i int unsigned not null auto_increment, drop primary key, add primary key (i);
--#
-- source: t/alter_table.test:108
create table t1 (name char(15));
--#
-- source: t/alter_table.test:109
insert into t1 (name) values ("current");
--#
-- source: t/alter_table.test:110
create database mysqltest;
--#
-- source: t/alter_table.test:111
create table mysqltest.t1 (name char(15));
--#
-- source: t/alter_table.test:112
insert into mysqltest.t1 (name) values ("mysqltest");
--#
-- source: t/alter_table.test:114
select * from mysqltest.t1;
--#
-- source: t/alter_table.test:116
alter table t1 rename mysqltest.t1;
--#
-- source: t/alter_table.test:120
drop database mysqltest;
--#
-- source: t/alter_table.test:125
create table t1 (n1 int not null, n2 int, n3 int, n4 float,
                unique(n1),
                key (n1, n2, n3, n4),
                key (n2, n3, n4, n1),
                key (n3, n4, n1, n2),
                key (n4, n1, n2, n3) ) engine=Myisam;
--#
-- source: t/alter_table.test:132
show keys from t1;
--#
-- source: t/alter_table.test:149
alter table t1 rename t2;
--#
-- source: t/alter_table.test:150
alter table t2 rename t1, add c char(10) comment "no comment";
--#
-- source: t/alter_table.test:151
show columns from t1;
--#
-- source: t/alter_table.test:156
create table t1 (a int, b int);
--#
-- source: t/alter_table.test:163
alter table t1 add unique (a,b), add key (b);
--#
-- source: t/alter_table.test:165
analyze table t1;
--#
-- source: t/alter_table.test:173
CREATE TABLE t1 (
  Host varchar(16) binary NOT NULL default '',
  User varchar(16) binary NOT NULL default '',
  PRIMARY KEY  (Host,User)
) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:181
INSERT INTO t1 VALUES ('localhost','root'),('localhost',''),('games','monty');
--#
-- source: t/alter_table.test:182
SHOW INDEX FROM t1;
--#
-- source: t/alter_table.test:192
CREATE TABLE t1 (
  Host varchar(16) binary NOT NULL default '',
  User varchar(16) binary NOT NULL default '',
  PRIMARY KEY  (Host,User),
  KEY  (Host)
) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:202
INSERT INTO t1 VALUES ('localhost','root'),('localhost','');
--#
-- source: t/alter_table.test:211
ALTER TABLE t1 RENAME t2;
--#
-- source: t/alter_table.test:215
DROP TABLE t2;
--#
-- source: t/alter_table.test:235
create table t1 (a int);
--#
-- source: t/alter_table.test:237
alter table t1 rename to ``;
--#
-- source: t/alter_table.test:239
rename table t1 to ``;
--#
-- source: t/alter_table.test:246
create table t1 ( a varchar(10) not null primary key ) engine=myisam;
--#
-- source: t/alter_table.test:248
flush tables;
--#
-- source: t/alter_table.test:249
alter table t1 modify a varchar(10);
--#
-- source: t/alter_table.test:250
show create table t2;
--#
-- source: t/alter_table.test:252
alter table t1 modify a varchar(10) not null;
--#
-- source: t/alter_table.test:259
create table t1 (a int, b int, c int, d int, e int, f int, g int, h int,i int, primary key (a,b,c,d,e,f,g,i,h)) engine=MyISAM;
--#
-- source: t/alter_table.test:260
insert into t1 (a) values(1);
--#
-- source: t/alter_table.test:262
show table status like 't1';
--#
-- source: t/alter_table.test:263
alter table t1 modify a int;
--#
-- source: t/alter_table.test:267
create table t1 (a int not null, b int not null, c int not null, d int not null, e int not null, f int not null, g int not null, h int not null,i int not null, primary key (a,b,c,d,e,f,g,i,h)) engine=MyISAM;
--#
-- source: t/alter_table.test:277
create table t1 (a char(10) character set koi8r);
--#
-- source: t/alter_table.test:279
select a,hex(a) from t1;
--#
-- source: t/alter_table.test:280
alter table t1 change a a char(10) character set cp1251;
--#
-- source: t/alter_table.test:282
alter table t1 change a a binary(4);
--#
-- source: t/alter_table.test:283
select hex(a) from t1;
--#
-- source: t/alter_table.test:286
alter table t1 change a a char(10) character set koi8r;
--#
-- source: t/alter_table.test:288
alter table t1 change a a varchar(10) character set cp1251;
--#
-- source: t/alter_table.test:292
alter table t1 change a a text character set cp1251;
--#
-- source: t/alter_table.test:296
delete from t1;
--#
-- source: t/alter_table.test:301
show create table t1;
--#
-- source: t/alter_table.test:302
alter table t1 DEFAULT CHARACTER SET latin1;
--#
-- source: t/alter_table.test:304
alter table t1 CONVERT TO CHARACTER SET latin1;
--#
-- source: t/alter_table.test:306
alter table t1 DEFAULT CHARACTER SET cp1251;
--#
-- source: t/alter_table.test:315
create table t1 (myblob longblob,mytext longtext)
default charset latin1 collate latin1_general_cs;
--#
-- source: t/alter_table.test:318
alter table t1 character set latin2;
--#
-- source: t/alter_table.test:326
CREATE TABLE t1 (a int PRIMARY KEY, b INT UNIQUE);
--#
-- source: t/alter_table.test:327
ALTER TABLE t1 DROP PRIMARY KEY;
--#
-- source: t/alter_table.test:328
SHOW CREATE TABLE t1;
--#
-- source: t/alter_table.test:334
create table t1 (a int, b int, key(a));
--#
-- source: t/alter_table.test:335
insert into t1 values (1,1), (2,2);
--#
-- source: t/alter_table.test:337
alter table t1 drop key no_such_key;
--#
-- source: t/alter_table.test:338
alter table t1 drop key a;
--#
-- source: t/alter_table.test:345
CREATE TABLE T12207(a int) ENGINE=MYISAM;
--#
-- source: t/alter_table.test:348
ALTER TABLE T12207 DISCARD TABLESPACE;
--#
-- source: t/alter_table.test:349
DROP TABLE T12207;
--#
-- source: t/alter_table.test:357
create table t1 (a text) character set koi8r;
--#
-- source: t/alter_table.test:360
alter table t1 convert to character set cp1251;
--#
-- source: t/alter_table.test:370
create table t1 ( a timestamp );
--#
-- source: t/alter_table.test:372
alter table t1 add unique ( a(1) );
--#
-- source: t/alter_table.test:382
create table t1 (a int, key(a)) engine=myisam;
--#
-- source: t/alter_table.test:383
show indexes from t1;
--#
-- source: t/alter_table.test:407
desc t1;
--#
-- source: t/alter_table.test:409
alter table t1 add d decimal(15,5);
--#
-- source: t/alter_table.test:416
create table t1(a int, b char(10), unique(a)) engine=myisam;
--#
-- source: t/alter_table.test:432
alter table t1 modify a bigint;
--#
-- source: t/alter_table.test:441
create table t1(a int, b char(10), unique(a), key(b)) engine=myisam;
--#
-- source: t/alter_table.test:475
create table t1 (c1 int);
--#
-- source: t/alter_table.test:482
alter table mysqltest.t1 rename t1;
--#
-- source: t/alter_table.test:489
use mysqltest;
--#
-- source: t/alter_table.test:494
alter table test.t1 rename t1;
--#
-- source: t/alter_table.test:496
alter table test.t1 rename test.t1;
--#
-- source: t/alter_table.test:498
use test;
--#
-- source: t/alter_table.test:506
CREATE TABLE t1(a INT) ENGINE=MyISAM ROW_FORMAT=FIXED;
--#
-- source: t/alter_table.test:507
CREATE INDEX i1 ON t1(a);
--#
-- source: t/alter_table.test:509
DROP INDEX i1 ON t1;
--#
-- source: t/alter_table.test:518
CREATE TABLE bug24219 (a INT, INDEX(a)) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:520
SHOW INDEX FROM bug24219;
--#
-- source: t/alter_table.test:524
SHOW INDEX FROM bug24219_2;
--#
-- source: t/alter_table.test:526
DROP TABLE bug24219_2;
--#
-- source: t/alter_table.test:532
create table table_24562(
  section int,
  subsection int,
  title varchar(50));
--#
-- source: t/alter_table.test:537
insert into table_24562 values
(1, 0, "Introduction"),
(1, 1, "Authors"),
(1, 2, "Acknowledgements"),
(2, 0, "Basics"),
(2, 1, "Syntax"),
(2, 2, "Client"),
(2, 3, "Server"),
(3, 0, "Intermediate"),
(3, 1, "Complex queries"),
(3, 2, "Stored Procedures"),
(3, 3, "Stored Functions"),
(4, 0, "Advanced"),
(4, 1, "Replication"),
(4, 2, "Load balancing"),
(4, 3, "High availability"),
(5, 0, "Conclusion");
--#
-- source: t/alter_table.test:555
select * from table_24562;
--#
-- source: t/alter_table.test:557
alter table table_24562 add column reviewer varchar(20),
order by title;
--#
-- source: t/alter_table.test:562
update table_24562 set reviewer="Me" where section=2;
--#
-- source: t/alter_table.test:563
update table_24562 set reviewer="You" where section=3;
--#
-- source: t/alter_table.test:576
alter table table_24562 order by 12;
--#
-- source: t/alter_table.test:578
alter table table_24562 order by (section + 12);
--#
-- source: t/alter_table.test:580
alter table table_24562 order by length(title);
--#
-- source: t/alter_table.test:582
alter table table_24562 order by (select 12 from dual);
--#
-- source: t/alter_table.test:585
alter table table_24562 order by no_such_col;
--#
-- source: t/alter_table.test:587
drop table table_24562;
--#
-- source: t/alter_table.test:595
create table t1 (mycol int(10) not null);
--#
-- source: t/alter_table.test:596
alter table t1 alter column mycol set default 0;
--#
-- source: t/alter_table.test:604
create table t1(id int(8) primary key auto_increment) engine=heap;
--#
-- source: t/alter_table.test:606
insert into t1 values (null);
--#
-- source: t/alter_table.test:612
alter table t1 auto_increment = 50;
--#
-- source: t/alter_table.test:615
alter table t1 engine = myisam;
--#
-- source: t/alter_table.test:622
alter table t1 engine = heap;
--#
-- source: t/alter_table.test:632
set sql_mode= default;
--#
-- source: t/alter_table.test:633
create table t1(f1 int) engine=myisam;
--#
-- source: t/alter_table.test:634
alter table t1 add column f2 datetime not null, add column f21 date not null;
--#
-- source: t/alter_table.test:635
insert into t1 values(1,'2000-01-01','2000-01-01');
--#
-- source: t/alter_table.test:637
alter table t1 add column f3 datetime not null;
--#
-- source: t/alter_table.test:639
alter table t1 add column f3 date not null;
--#
-- source: t/alter_table.test:641
alter table t1 add column f4 datetime not null default '2002-02-02',
  add column f41 date not null;
--#
-- source: t/alter_table.test:643
alter table t1 add column f4 datetime not null default '2002-02-02',
  add column f41 date not null default '2002-02-02';
--#
-- source: t/alter_table.test:653
create table t1 (v varchar(32));
--#
-- source: t/alter_table.test:654
insert into t1 values ('def'),('abc'),('hij'),('3r4f');
--#
-- source: t/alter_table.test:657
alter table t1 change v v2 varchar(32);
--#
-- source: t/alter_table.test:660
alter table t1 change v2 v varchar(64);
--#
-- source: t/alter_table.test:662
update t1 set v = 'lmn' where v = 'hij';
--#
-- source: t/alter_table.test:665
alter table t1 add i int auto_increment not null primary key first;
--#
-- source: t/alter_table.test:667
update t1 set i=5 where i=3;
--#
-- source: t/alter_table.test:669
alter table t1 change i i bigint;
--#
-- source: t/alter_table.test:671
alter table t1 add unique key (i, v);
--#
-- source: t/alter_table.test:672
select * from t1 where i between 2 and 4 and v in ('def','3r4f','lmn');
--#
-- source: t/alter_table.test:678
create table t1 (t varchar(3073));
--#
-- source: t/alter_table.test:680
alter table t1 add primary key (t(3073));
--#
-- source: t/alter_table.test:688
create table t1 (t varchar(255) default null, key t (t(80)))
engine=myisam default charset=latin1;
--#
-- source: t/alter_table.test:690
alter table t1 change t t text;
--#
-- source: t/alter_table.test:697
CREATE TABLE t1 (a varchar(500));
--#
-- source: t/alter_table.test:699
ALTER TABLE t1 ADD b GEOMETRY NOT NULL SRID 0, ADD SPATIAL INDEX(b);
--#
-- source: t/alter_table.test:702
ALTER TABLE t1 ADD KEY(b(50));
--#
-- source: t/alter_table.test:705
ALTER TABLE t1 ADD c POINT;
--#
-- source: t/alter_table.test:709
CREATE TABLE t2 (a INT, KEY (a(20)));
--#
-- source: t/alter_table.test:711
ALTER TABLE t1 ADD d INT;
--#
-- source: t/alter_table.test:713
ALTER TABLE t1 ADD KEY (d(20));
--#
-- source: t/alter_table.test:717
ALTER TABLE t1 ADD e GEOMETRY NOT NULL, ADD SPATIAL KEY (e(30));
--#
-- source: t/alter_table.test:725
CREATE TABLE t1 (s CHAR(8) BINARY);
--#
-- source: t/alter_table.test:726
INSERT INTO t1 VALUES ('test');
--#
-- source: t/alter_table.test:727
SELECT LENGTH(s) FROM t1;
--#
-- source: t/alter_table.test:728
ALTER TABLE t1 MODIFY s CHAR(10) BINARY;
--#
-- source: t/alter_table.test:732
CREATE TABLE t1 (s BINARY(8));
--#
-- source: t/alter_table.test:735
SELECT HEX(s) FROM t1;
--#
-- source: t/alter_table.test:736
ALTER TABLE t1 MODIFY s BINARY(10);
--#
-- source: t/alter_table.test:747
CREATE TABLE t1 (v VARCHAR(3), b INT);
--#
-- source: t/alter_table.test:748
INSERT INTO t1 VALUES ('abc', 5);
--#
-- source: t/alter_table.test:750
ALTER TABLE t1 MODIFY COLUMN v VARCHAR(4);
--#
-- source: t/alter_table.test:758
create table t1 (a tinytext character set latin1);
--#
-- source: t/alter_table.test:759
alter table t1 convert to character set utf8mb3;
--#
-- source: t/alter_table.test:762
create table t1 (a mediumtext character set latin1);
--#
-- source: t/alter_table.test:778
create table t3 (j int);
--#
-- source: t/alter_table.test:786
alter table t1 modify i int default 1;
--#
-- source: t/alter_table.test:790
alter table t1 change i c char(10) default "Two";
--#
-- source: t/alter_table.test:796
alter table t1 modify c char(10) default "Three", rename to t2;
--#
-- source: t/alter_table.test:800
select * from t3;
--#
-- source: t/alter_table.test:801
unlock tables;
--#
-- source: t/alter_table.test:806
alter table t2 change c vc varchar(100) default "Four", rename to t1;
--#
-- source: t/alter_table.test:821
CREATE TABLE `t+1` (c1 INT);
--#
-- source: t/alter_table.test:822
ALTER TABLE  `t+1` RENAME `t+2`;
--#
-- source: t/alter_table.test:826
DROP TABLE   `t+1`, `t+2`;
--#
-- source: t/alter_table.test:829
CREATE TEMPORARY TABLE `tt+1` (c1 INT);
--#
-- source: t/alter_table.test:830
ALTER TABLE  `tt+1` RENAME `tt+2`;
--#
-- source: t/alter_table.test:834
SHOW CREATE TABLE `tt+1`;
--#
-- source: t/alter_table.test:835
SHOW CREATE TABLE `tt+2`;
--#
-- source: t/alter_table.test:836
DROP TABLE   `tt+1`, `tt+2`;
--#
-- source: t/alter_table.test:839
CREATE TABLE `#sql1` (c1 INT);
--#
-- source: t/alter_table.test:840
CREATE TABLE `@0023sql2` (c1 INT);
--#
-- source: t/alter_table.test:841
SHOW TABLES;
--#
-- source: t/alter_table.test:842
RENAME TABLE `#sql1`     TO `@0023sql1`;
--#
-- source: t/alter_table.test:843
RENAME TABLE `@0023sql2` TO `#sql2`;
--#
-- source: t/alter_table.test:845
ALTER TABLE `@0023sql1`  RENAME `#sql-1`;
--#
-- source: t/alter_table.test:846
ALTER TABLE `#sql2`      RENAME `@0023sql-2`;
--#
-- source: t/alter_table.test:848
INSERT INTO `#sql-1`     VALUES (1);
--#
-- source: t/alter_table.test:849
INSERT INTO `@0023sql-2` VALUES (2);
--#
-- source: t/alter_table.test:850
DROP TABLE `#sql-1`, `@0023sql-2`;
--#
-- source: t/alter_table.test:853
CREATE TEMPORARY TABLE `#sql1` (c1 INT);
--#
-- source: t/alter_table.test:854
CREATE TEMPORARY TABLE `@0023sql2` (c1 INT);
--#
-- source: t/alter_table.test:856
ALTER TABLE `#sql1`      RENAME `@0023sql1`;
--#
-- source: t/alter_table.test:857
ALTER TABLE `@0023sql2`  RENAME `#sql2`;
--#
-- source: t/alter_table.test:859
INSERT INTO `#sql2`      VALUES (1);
--#
-- source: t/alter_table.test:860
INSERT INTO `@0023sql1`  VALUES (2);
--#
-- source: t/alter_table.test:861
SHOW CREATE TABLE `#sql2`;
--#
-- source: t/alter_table.test:862
SHOW CREATE TABLE `@0023sql1`;
--#
-- source: t/alter_table.test:863
DROP TABLE `#sql2`, `@0023sql1`;
--#
-- source: t/alter_table.test:872
CREATE TABLE t1 (
  int_field INTEGER UNSIGNED NOT NULL,
  char_field CHAR(10),
  INDEX(`int_field`)
);
--#
-- source: t/alter_table.test:878
DESCRIBE t1;
--#
-- source: t/alter_table.test:880
SHOW INDEXES FROM t1;
--#
-- source: t/alter_table.test:882
INSERT INTO t1 VALUES (1, "edno"), (1, "edno"), (2, "dve"), (3, "tri"), (5, "pet");
--#
-- source: t/alter_table.test:884
ALTER TABLE t1
  CHANGE int_field unsigned_int_field INTEGER UNSIGNED NOT NULL,
  RENAME t2;
--#
-- source: t/alter_table.test:889
SELECT * FROM t1 ORDER BY int_field;
--#
-- source: t/alter_table.test:890
SELECT * FROM t2 ORDER BY unsigned_int_field;
--#
-- source: t/alter_table.test:891
DESCRIBE t2;
--#
-- source: t/alter_table.test:893
ALTER TABLE t2 MODIFY unsigned_int_field BIGINT UNSIGNED NOT NULL;
--#
-- source: t/alter_table.test:901
CREATE TABLE t1 (f1 INT, f2 INT, f3 INT);
--#
-- source: t/alter_table.test:902
INSERT INTO t1 VALUES (1, 2, NULL);
--#
-- source: t/alter_table.test:904
ALTER TABLE t1 MODIFY COLUMN f3 INT AFTER f1;
--#
-- source: t/alter_table.test:906
ALTER TABLE t1 MODIFY COLUMN f3 INT AFTER f2;
--#
-- source: t/alter_table.test:913
create table t1 (c char(10) default "Two");
--#
-- source: t/alter_table.test:916
alter table t1 modify c char(10) default "Three";
--#
-- source: t/alter_table.test:919
check table t1;
--#
-- source: t/alter_table.test:926
CREATE TABLE t1 (id int, c int) character set latin1;
--#
-- source: t/alter_table.test:927
INSERT INTO t1 VALUES (1,1);
--#
-- source: t/alter_table.test:929
ALTER TABLE t1 CHANGE c d int;
--#
-- source: t/alter_table.test:930
ALTER TABLE t1 CHANGE d c int;
--#
-- source: t/alter_table.test:931
ALTER TABLE t1 MODIFY c VARCHAR(10);
--#
-- source: t/alter_table.test:932
ALTER TABLE t1 CHANGE c d varchar(10);
--#
-- source: t/alter_table.test:933
ALTER TABLE t1 CHANGE d c varchar(10);
--#
-- source: t/alter_table.test:937
CREATE TABLE t1 (id int, c int) character set utf8mb3;
--#
-- source: t/alter_table.test:952
create table t1(f1 int not null, f2 int not null, key  (f1), key (f2)) engine=myisam;
--#
-- source: t/alter_table.test:963
select index_length into @unpaked_keys_size from
information_schema.tables where table_name='t1';
--#
-- source: t/alter_table.test:965
alter table t1 pack_keys=1;
--#
-- source: t/alter_table.test:966
select index_length into @paked_keys_size from
information_schema.tables where table_name='t1';
--#
-- source: t/alter_table.test:968
select (@unpaked_keys_size > @paked_keys_size);
--#
-- source: t/alter_table.test:970
select max_data_length into @orig_max_data_length from
information_schema.tables where table_name='t1';
--#
-- source: t/alter_table.test:972
alter table t1 max_rows=100;
--#
-- source: t/alter_table.test:973
select max_data_length into @changed_max_data_length from
information_schema.tables where table_name='t1';
--#
-- source: t/alter_table.test:975
select (@orig_max_data_length > @changed_max_data_length);
--#
-- source: t/alter_table.test:982
CREATE TABLE t1(a INT AUTO_INCREMENT PRIMARY KEY,
  b ENUM('a', 'b', 'c') NOT NULL);
--#
-- source: t/alter_table.test:984
INSERT INTO t1 (b) VALUES ('a'), ('c'), ('b'), ('b'), ('a');
--#
-- source: t/alter_table.test:985
ALTER TABLE t1 MODIFY b ENUM('a', 'z', 'b', 'c') NOT NULL;
--#
-- source: t/alter_table.test:993
CREATE TABLE t1 (a ENUM('a1','a2'));
--#
-- source: t/alter_table.test:994
INSERT INTO t1 VALUES ('a1'),('a2');
--#
-- source: t/alter_table.test:997
ALTER TABLE t1 MODIFY COLUMN a ENUM('a1','a2');
--#
-- source: t/alter_table.test:999
ALTER TABLE t1 MODIFY COLUMN a ENUM('a1','a2','a3');
--#
-- source: t/alter_table.test:1001
ALTER TABLE t1 MODIFY COLUMN a ENUM('a1','a2','xx','a5');
--#
-- source: t/alter_table.test:1003
ALTER TABLE t1 MODIFY COLUMN a ENUM('a1','a2','xx');
--#
-- source: t/alter_table.test:1005
ALTER TABLE t1 MODIFY COLUMN a ENUM('a1','a2','a0','xx');
--#
-- source: t/alter_table.test:1007
ALTER TABLE t1 MODIFY COLUMN a ENUM('a1','a2','a0','xx','a5','a6');
--#
-- source: t/alter_table.test:1011
CREATE TABLE t1 (a SET('a1','a2'));
--#
-- source: t/alter_table.test:1015
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2');
--#
-- source: t/alter_table.test:1017
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a3');
--#
-- source: t/alter_table.test:1019
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','xx','a5');
--#
-- source: t/alter_table.test:1021
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','xx');
--#
-- source: t/alter_table.test:1023
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a0','xx');
--#
-- source: t/alter_table.test:1025
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a0','xx','a5','a6');
--#
-- source: t/alter_table.test:1027
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a0','xx','a5','a6','a7','a8','a9','a10');
--#
-- source: t/alter_table.test:1035
CREATE TABLE t1 (f1 TIMESTAMP NULL DEFAULT NULL,
                 f2 INT(11) DEFAULT NULL) ENGINE=MYISAM DEFAULT CHARSET=utf8mb3;
--#
-- source: t/alter_table.test:1038
INSERT INTO t1 VALUES (NULL, NULL), ("2009-10-09 11:46:19", 2);
--#
-- source: t/alter_table.test:1042
ALTER TABLE t1 CHANGE COLUMN f1 f1_no_real_change TIMESTAMP NULL DEFAULT NULL;
--#
-- source: t/alter_table.test:1052
CREATE TABLE t1 (a TEXT, id INT, b INT);
--#
-- source: t/alter_table.test:1053
ALTER TABLE t1 DROP COLUMN a, ADD COLUMN c TEXT FIRST;
--#
-- source: t/alter_table.test:1065
create table t1 (i int, j int) engine=myisam;
--#
-- source: t/alter_table.test:1071
alter table t1 modify column j int first;
--#
-- source: t/alter_table.test:1076
alter table t1 drop column i, add column k int default 0;
--#
-- source: t/alter_table.test:1090
CREATE TABLE t1(c CHAR(10),
  i INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY);
--#
-- source: t/alter_table.test:1092
INSERT INTO t1 VALUES('a',2),('b',4),('c',6);
--#
-- source: t/alter_table.test:1093
ALTER TABLE t1
  DROP i,
  ADD i INT UNSIGNED NOT NULL AUTO_INCREMENT,
  AUTO_INCREMENT = 1;
--#
-- source: t/alter_table.test:1109
CREATE TABLE t1 (a CHAR(1), PRIMARY KEY (a(255)));
--#
-- source: t/alter_table.test:1112
CREATE TABLE t1 (a CHAR(1));
--#
-- source: t/alter_table.test:1115
ALTER TABLE t1 ADD PRIMARY KEY (a(20));
--#
-- source: t/alter_table.test:1117
ALTER TABLE t1 ADD KEY (a(20));
--#
-- source: t/alter_table.test:1120
CREATE UNIQUE INDEX i1 ON t1 (a(20));
--#
-- source: t/alter_table.test:1122
CREATE INDEX i2 ON t1 (a(20));
--#
-- source: t/alter_table.test:1132
CREATE TABLE t1 (id int);
--#
-- source: t/alter_table.test:1133
INSERT INTO t1 VALUES (1), (2);
--#
-- source: t/alter_table.test:1142
CREATE TABLE t1 (a INT, b MEDIUMINT);
--#
-- source: t/alter_table.test:1143
INSERT INTO t1 VALUES (1, 1), (2, 2);
--#
-- source: t/alter_table.test:1147
ALTER TABLE t1 CHANGE a id INT;
--#
-- source: t/alter_table.test:1156
CREATE DATABASE db1 CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:1158
CREATE TABLE db1.t1 (bar TINYTEXT, KEY (bar(100)));
--#
-- source: t/alter_table.test:1159
CREATE TABLE db1.t1 (bar TINYTEXT, KEY (bar(85)));
--#
-- source: t/alter_table.test:1160
ALTER TABLE db1.t1 ADD baz INT;
--#
-- source: t/alter_table.test:1162
DROP DATABASE db1;
--#
-- source: t/alter_table.test:1171
CREATE TEMPORARY TABLE t1 (i int) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:1174
ALTER TABLE t1 DISCARD TABLESPACE;
--#
-- source: t/alter_table.test:1184
prepare stmt1 from 'alter table t1 alter column a set default 1, rename to t2';
--#
-- source: t/alter_table.test:1185
execute stmt1;
--#
-- source: t/alter_table.test:1186
rename table t2 to t1;
--#
-- source: t/alter_table.test:1189
deallocate prepare stmt1;
--#
-- source: t/alter_table.test:1197
CREATE TABLE t1 (c1 int unsigned , c2 char(100) not null default '');
--#
-- source: t/alter_table.test:1198
ALTER TABLE t1 ADD c3 char(16) NOT NULL DEFAULT '' AFTER c2,
               MODIFY c2 char(100) NOT NULL DEFAULT '' AFTER c1;
--#
-- source: t/alter_table.test:1211
CREATE TABLE t1(a INT PRIMARY KEY, b INT) engine=InnoDB;
--#
-- source: t/alter_table.test:1212
CREATE TABLE m1(a INT PRIMARY KEY, b INT) engine=MyISAM;
--#
-- source: t/alter_table.test:1213
INSERT INTO t1 VALUES (1,1), (2,2);
--#
-- source: t/alter_table.test:1214
INSERT INTO m1 VALUES (1,1), (2,2);
--#
-- source: t/alter_table.test:1224
ALTER TABLE t1 ADD INDEX i1(b);
--#
-- source: t/alter_table.test:1225
ALTER TABLE t1 ADD INDEX i2(b), ALGORITHM= DEFAULT;
--#
-- source: t/alter_table.test:1226
ALTER TABLE t1 ADD INDEX i3(b), ALGORITHM= COPY;
--#
-- source: t/alter_table.test:1227
ALTER TABLE t1 ADD INDEX i4(b), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:1229
ALTER TABLE t1 ADD INDEX i5(b), ALGORITHM= INVALID;
--#
-- source: t/alter_table.test:1237
ALTER TABLE t1 DROP INDEX i1, DROP INDEX i2, DROP INDEX i3, DROP INDEX i4;
--#
-- source: t/alter_table.test:1244
SET SESSION old_alter_table= 1;
--#
-- source: t/alter_table.test:1249
SET SESSION old_alter_table= 0;
--#
-- source: t/alter_table.test:1263
ALTER TABLE t1 DROP COLUMN c1, DROP COLUMN c2, DROP COLUMN c3, DROP COLUMN c4;
--#
-- source: t/alter_table.test:1270
ALTER TABLE t1 ADD INDEX i1(b), LOCK= DEFAULT;
--#
-- source: t/alter_table.test:1271
ALTER TABLE t1 ADD INDEX i2(b), LOCK= NONE;
--#
-- source: t/alter_table.test:1272
ALTER TABLE t1 ADD INDEX i3(b), LOCK= SHARED;
--#
-- source: t/alter_table.test:1273
ALTER TABLE t1 ADD INDEX i4(b), LOCK= EXCLUSIVE;
--#
-- source: t/alter_table.test:1275
ALTER TABLE t1 ADD INDEX i5(b), LOCK= INVALID;
--#
-- source: t/alter_table.test:1292
ALTER TABLE t1 ADD INDEX i1(b), ALGORITHM= INPLACE, LOCK= NONE;
--#
-- source: t/alter_table.test:1293
ALTER TABLE t1 ADD INDEX i2(b), ALGORITHM= INPLACE, LOCK= SHARED;
--#
-- source: t/alter_table.test:1294
ALTER TABLE t1 ADD INDEX i3(b), ALGORITHM= INPLACE, LOCK= EXCLUSIVE;
--#
-- source: t/alter_table.test:1296
ALTER TABLE t1 ADD INDEX i4(b), ALGORITHM= COPY, LOCK= NONE;
--#
-- source: t/alter_table.test:1297
ALTER TABLE t1 ADD INDEX i5(b), ALGORITHM= COPY, LOCK= SHARED;
--#
-- source: t/alter_table.test:1298
ALTER TABLE t1 ADD INDEX i6(b), ALGORITHM= COPY, LOCK= EXCLUSIVE;
--#
-- source: t/alter_table.test:1313
DROP TABLE t1, m1;
--#
-- source: t/alter_table.test:1320
CREATE TABLE t1(a INT PRIMARY KEY, b INT) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:1323
START TRANSACTION;
--#
-- source: t/alter_table.test:1324
INSERT INTO t1 VALUES (3,3);
--#
-- source: t/alter_table.test:1335
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info = "ALTER TABLE t1 DISABLE KEYS";
--#
-- source: t/alter_table.test:1339
UPDATE t1 SET b = 4;
--#
-- source: t/alter_table.test:1340
COMMIT;
--#
-- source: t/alter_table.test:1365
CREATE TABLE ti1(a INT NOT NULL, b INT, c INT) engine=InnoDB;
--#
-- source: t/alter_table.test:1366
CREATE TABLE tm1(a INT NOT NULL, b INT, c INT) engine=MyISAM;
--#
-- source: t/alter_table.test:1367
CREATE TABLE ti2(a INT PRIMARY KEY AUTO_INCREMENT, b INT, c INT) engine=InnoDB;
--#
-- source: t/alter_table.test:1368
CREATE TABLE tm2(a INT PRIMARY KEY AUTO_INCREMENT, b INT, c INT) engine=MyISAM;
--#
-- source: t/alter_table.test:1369
INSERT INTO ti1 VALUES (1,1,1), (2,2,2);
--#
-- source: t/alter_table.test:1370
INSERT INTO ti2 VALUES (1,1,1), (2,2,2);
--#
-- source: t/alter_table.test:1371
INSERT INTO tm1 VALUES (1,1,1), (2,2,2);
--#
-- source: t/alter_table.test:1372
INSERT INTO tm2 VALUES (1,1,1), (2,2,2);
--#
-- source: t/alter_table.test:1378
ALTER TABLE ti1 ADD COLUMN d VARCHAR(200);
--#
-- source: t/alter_table.test:1379
ALTER TABLE tm1 ADD COLUMN d VARCHAR(200);
--#
-- source: t/alter_table.test:1380
ALTER TABLE ti1 ADD COLUMN d2 VARCHAR(200);
--#
-- source: t/alter_table.test:1381
ALTER TABLE tm1 ADD COLUMN d2 VARCHAR(200);
--#
-- source: t/alter_table.test:1382
ALTER TABLE ti1 ADD COLUMN e ENUM('a', 'b') FIRST;
--#
-- source: t/alter_table.test:1383
ALTER TABLE tm1 ADD COLUMN e ENUM('a', 'b') FIRST;
--#
-- source: t/alter_table.test:1384
ALTER TABLE ti1 ADD COLUMN f INT AFTER a;
--#
-- source: t/alter_table.test:1385
ALTER TABLE tm1 ADD COLUMN f INT AFTER a;
--#
-- source: t/alter_table.test:1387
ALTER TABLE ti1 ADD INDEX ii1(b);
--#
-- source: t/alter_table.test:1388
ALTER TABLE tm1 ADD INDEX im1(b);
--#
-- source: t/alter_table.test:1389
ALTER TABLE ti1 ADD UNIQUE INDEX ii2 (c);
--#
-- source: t/alter_table.test:1390
ALTER TABLE tm1 ADD UNIQUE INDEX im2 (c);
--#
-- source: t/alter_table.test:1391
ALTER TABLE ti1 ADD FULLTEXT INDEX ii3 (d);
--#
-- source: t/alter_table.test:1392
ALTER TABLE tm1 ADD FULLTEXT INDEX im3 (d);
--#
-- source: t/alter_table.test:1393
ALTER TABLE ti1 ADD FULLTEXT INDEX ii4 (d2);
--#
-- source: t/alter_table.test:1394
ALTER TABLE tm1 ADD FULLTEXT INDEX im4 (d2);
--#
-- source: t/alter_table.test:1398
ALTER TABLE ti1 ADD PRIMARY KEY(a), ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:1399
ALTER TABLE ti1 ADD PRIMARY KEY(a);
--#
-- source: t/alter_table.test:1400
ALTER TABLE tm1 ADD PRIMARY KEY(a);
--#
-- source: t/alter_table.test:1402
ALTER TABLE ti1 DROP INDEX ii3;
--#
-- source: t/alter_table.test:1403
ALTER TABLE tm1 DROP INDEX im3;
--#
-- source: t/alter_table.test:1405
ALTER TABLE ti1 DROP COLUMN d2;
--#
-- source: t/alter_table.test:1406
ALTER TABLE tm1 DROP COLUMN d2;
--#
-- source: t/alter_table.test:1408
ALTER TABLE ti1 ADD CONSTRAINT fi1 FOREIGN KEY (b) REFERENCES ti2(a);
--#
-- source: t/alter_table.test:1409
ALTER TABLE tm1 ADD CONSTRAINT fm1 FOREIGN KEY (b) REFERENCES tm2(a);
--#
-- source: t/alter_table.test:1411
ALTER TABLE ti1 ALTER COLUMN b SET DEFAULT 1;
--#
-- source: t/alter_table.test:1412
ALTER TABLE tm1 ALTER COLUMN b SET DEFAULT 1;
--#
-- source: t/alter_table.test:1413
ALTER TABLE ti1 ALTER COLUMN b DROP DEFAULT;
--#
-- source: t/alter_table.test:1414
ALTER TABLE tm1 ALTER COLUMN b DROP DEFAULT;
--#
-- source: t/alter_table.test:1417
ALTER TABLE ti1 CHANGE COLUMN f g INT;
--#
-- source: t/alter_table.test:1418
ALTER TABLE tm1 CHANGE COLUMN f g INT;
--#
-- source: t/alter_table.test:1419
ALTER TABLE ti1 CHANGE COLUMN g h VARCHAR(20);
--#
-- source: t/alter_table.test:1420
ALTER TABLE tm1 CHANGE COLUMN g h VARCHAR(20);
--#
-- source: t/alter_table.test:1421
ALTER TABLE ti1 MODIFY COLUMN e ENUM('a', 'b', 'c');
--#
-- source: t/alter_table.test:1422
ALTER TABLE tm1 MODIFY COLUMN e ENUM('a', 'b', 'c');
--#
-- source: t/alter_table.test:1423
ALTER TABLE ti1 MODIFY COLUMN e INT;
--#
-- source: t/alter_table.test:1424
ALTER TABLE tm1 MODIFY COLUMN e INT;
--#
-- source: t/alter_table.test:1426
ALTER TABLE ti1 MODIFY COLUMN e INT AFTER h;
--#
-- source: t/alter_table.test:1427
ALTER TABLE tm1 MODIFY COLUMN e INT AFTER h;
--#
-- source: t/alter_table.test:1428
ALTER TABLE ti1 MODIFY COLUMN e INT FIRST;
--#
-- source: t/alter_table.test:1429
ALTER TABLE tm1 MODIFY COLUMN e INT FIRST;
--#
-- source: t/alter_table.test:1431
ALTER TABLE ti1 MODIFY COLUMN c INT NOT NULL;
--#
-- source: t/alter_table.test:1432
ALTER TABLE tm1 MODIFY COLUMN c INT NOT NULL;
--#
-- source: t/alter_table.test:1434
ALTER TABLE ti1 MODIFY COLUMN c INT NULL;
--#
-- source: t/alter_table.test:1435
ALTER TABLE tm1 MODIFY COLUMN c INT NULL;
--#
-- source: t/alter_table.test:1437
ALTER TABLE ti1 MODIFY COLUMN h VARCHAR(30);
--#
-- source: t/alter_table.test:1438
ALTER TABLE tm1 MODIFY COLUMN h VARCHAR(30);
--#
-- source: t/alter_table.test:1439
ALTER TABLE ti1 MODIFY COLUMN h VARCHAR(30) AFTER d;
--#
-- source: t/alter_table.test:1440
ALTER TABLE tm1 MODIFY COLUMN h VARCHAR(30) AFTER d;
--#
-- source: t/alter_table.test:1442
ALTER TABLE ti1 DROP COLUMN h;
--#
-- source: t/alter_table.test:1443
ALTER TABLE tm1 DROP COLUMN h;
--#
-- source: t/alter_table.test:1445
ALTER TABLE ti1 DROP INDEX ii2;
--#
-- source: t/alter_table.test:1446
ALTER TABLE tm1 DROP INDEX im2;
--#
-- source: t/alter_table.test:1447
ALTER TABLE ti1 DROP PRIMARY KEY;
--#
-- source: t/alter_table.test:1448
ALTER TABLE tm1 DROP PRIMARY KEY;
--#
-- source: t/alter_table.test:1450
ALTER TABLE ti1 DROP FOREIGN KEY fi1;
--#
-- source: t/alter_table.test:1451
ALTER TABLE tm1 DROP FOREIGN KEY fm1;
--#
-- source: t/alter_table.test:1453
ALTER TABLE ti1 RENAME TO ti3;
--#
-- source: t/alter_table.test:1454
ALTER TABLE tm1 RENAME TO tm3;
--#
-- source: t/alter_table.test:1455
ALTER TABLE ti3 RENAME TO ti1;
--#
-- source: t/alter_table.test:1456
ALTER TABLE tm3 RENAME TO tm1;
--#
-- source: t/alter_table.test:1458
ALTER TABLE ti1 ORDER BY b;
--#
-- source: t/alter_table.test:1459
ALTER TABLE tm1 ORDER BY b;
--#
-- source: t/alter_table.test:1461
ALTER TABLE ti1 CONVERT TO CHARACTER SET utf16;
--#
-- source: t/alter_table.test:1462
ALTER TABLE tm1 CONVERT TO CHARACTER SET utf16;
--#
-- source: t/alter_table.test:1463
ALTER TABLE ti1 DEFAULT CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:1464
ALTER TABLE tm1 DEFAULT CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:1466
ALTER TABLE ti1 FORCE;
--#
-- source: t/alter_table.test:1467
ALTER TABLE tm1 FORCE;
--#
-- source: t/alter_table.test:1469
ALTER TABLE ti1 AUTO_INCREMENT 3;
--#
-- source: t/alter_table.test:1470
ALTER TABLE tm1 AUTO_INCREMENT 3;
--#
-- source: t/alter_table.test:1471
ALTER TABLE ti1 AVG_ROW_LENGTH 10;
--#
-- source: t/alter_table.test:1472
ALTER TABLE tm1 AVG_ROW_LENGTH 10;
--#
-- source: t/alter_table.test:1473
ALTER TABLE ti1 CHECKSUM 1;
--#
-- source: t/alter_table.test:1474
ALTER TABLE tm1 CHECKSUM 1;
--#
-- source: t/alter_table.test:1475
ALTER TABLE ti1 COMMENT 'test';
--#
-- source: t/alter_table.test:1476
ALTER TABLE tm1 COMMENT 'test';
--#
-- source: t/alter_table.test:1477
ALTER TABLE ti1 MAX_ROWS 100;
--#
-- source: t/alter_table.test:1478
ALTER TABLE tm1 MAX_ROWS 100;
--#
-- source: t/alter_table.test:1479
ALTER TABLE ti1 MIN_ROWS 1;
--#
-- source: t/alter_table.test:1480
ALTER TABLE tm1 MIN_ROWS 1;
--#
-- source: t/alter_table.test:1481
ALTER TABLE ti1 PACK_KEYS 1;
--#
-- source: t/alter_table.test:1482
ALTER TABLE tm1 PACK_KEYS 1;
--#
-- source: t/alter_table.test:1485
DROP TABLE ti1, ti2, tm1, tm2;
--#
-- source: t/alter_table.test:1489
CREATE TABLE ti1(a INT PRIMARY KEY AUTO_INCREMENT, b INT) engine=InnoDB;
--#
-- source: t/alter_table.test:1490
INSERT INTO ti1(b) VALUES (1), (2);
--#
-- source: t/alter_table.test:1493
ALTER TABLE ti1 RENAME TO ti3, ADD INDEX ii1(b);
--#
-- source: t/alter_table.test:1495
ALTER TABLE ti3 DROP INDEX ii1, AUTO_INCREMENT 5;
--#
-- source: t/alter_table.test:1497
INSERT INTO ti3(b) VALUES (5);
--#
-- source: t/alter_table.test:1499
ALTER TABLE ti3 ADD INDEX ii1(b), AUTO_INCREMENT 7;
--#
-- source: t/alter_table.test:1501
INSERT INTO ti3(b) VALUES (7);
--#
-- source: t/alter_table.test:1502
SELECT * FROM ti3;
--#
-- source: t/alter_table.test:1504
DROP TABLE ti3;
--#
-- source: t/alter_table.test:1511
CREATE TABLE tm1(i INT DEFAULT 1) engine=MyISAM;
--#
-- source: t/alter_table.test:1512
ALTER TABLE tm1 ADD INDEX ii1(i), ALTER COLUMN i DROP DEFAULT;
--#
-- source: t/alter_table.test:1513
DROP TABLE tm1;
--#
-- source: t/alter_table.test:1524
use mysql;
--#
-- source: t/alter_table.test:1526
ALTER TABLE db ENGINE=memory;
--#
-- source: t/alter_table.test:1528
ALTER TABLE user ENGINE=memory;
--#
-- source: t/alter_table.test:1530
ALTER TABLE func ENGINE=csv;
--#
-- source: t/alter_table.test:1532
ALTER TABLE servers ENGINE=merge;
--#
-- source: t/alter_table.test:1534
ALTER TABLE procs_priv ENGINE=memory;
--#
-- source: t/alter_table.test:1536
ALTER TABLE tables_priv ENGINE=heap;
--#
-- source: t/alter_table.test:1538
ALTER TABLE columns_priv ENGINE=csv;
--#
-- source: t/alter_table.test:1540
ALTER TABLE time_zone ENGINE=merge;
--#
-- source: t/alter_table.test:1542
ALTER TABLE help_topic ENGINE=merge;
--#
-- source: t/alter_table.test:1544
CREATE TABLE db (dummy int) ENGINE=memory;
--#
-- source: t/alter_table.test:1546
CREATE TABLE user (dummy int) ENGINE=memory;
--#
-- source: t/alter_table.test:1548
CREATE TABLE func (dummy int) ENGINE=memory;
--#
-- source: t/alter_table.test:1550
CREATE TABLE servers (dummy int) ENGINE=merge;
--#
-- source: t/alter_table.test:1552
CREATE TABLE procs_priv (dummy int) ENGINE=memory;
--#
-- source: t/alter_table.test:1554
CREATE TABLE tables_priv (dummy int) ENGINE=heap;
--#
-- source: t/alter_table.test:1556
CREATE TABLE columns_priv (dummy int) ENGINE=memory;
--#
-- source: t/alter_table.test:1558
CREATE TABLE time_zone (dummy int) ENGINE=merge;
--#
-- source: t/alter_table.test:1560
CREATE TABLE help_topic (dummy int) ENGINE=merge;
--#
-- source: t/alter_table.test:1575
create table t1 (pk int primary key, i int, j int, key a(i));
--#
-- source: t/alter_table.test:1576
alter table t1 rename key a to b;
--#
-- source: t/alter_table.test:1578
alter table t1 rename index b to c;
--#
-- source: t/alter_table.test:1584
alter table t1 rename key d to e;
--#
-- source: t/alter_table.test:1587
alter table t1 drop key c, rename key c to d;
--#
-- source: t/alter_table.test:1590
alter table t1 add key d(j), rename key d to e;
--#
-- source: t/alter_table.test:1596
alter table t1 add key d(j);
--#
-- source: t/alter_table.test:1598
alter table t1 rename key c to d;
--#
-- source: t/alter_table.test:1600
alter table t1 drop key d;
--#
-- source: t/alter_table.test:1602
alter table t1 add key d(j), rename key c to d;
--#
-- source: t/alter_table.test:1609
alter table t1 drop key c, rename key d to c;
--#
-- source: t/alter_table.test:1621
alter table t1 rename key `primary` to d;
--#
-- source: t/alter_table.test:1627
alter table t1 rename key c to `primary`;
--#
-- source: t/alter_table.test:1637
create table t1 (a int, unique u(a), b int, key k(b));
--#
-- source: t/alter_table.test:1638
alter table t1 rename key u to uu;
--#
-- source: t/alter_table.test:1640
alter table t1 rename key k to kk;
--#
-- source: t/alter_table.test:1645
alter table t1 rename key kk to kkk, add column c int;
--#
-- source: t/alter_table.test:1647
alter table t1 rename key uu to uuu, add key c(c);
--#
-- source: t/alter_table.test:1649
alter table t1 rename key kkk to k, drop key uuu;
--#
-- source: t/alter_table.test:1651
alter table t1 rename key k to kk, rename to t2;
--#
-- source: t/alter_table.test:1657
alter table t2 rename key c to cc, modify column c bigint not null first;
--#
-- source: t/alter_table.test:1660
alter table t2 add unique u (a, b, c);
--#
-- source: t/alter_table.test:1662
alter table t2 rename key u to uu, drop column b;
--#
-- source: t/alter_table.test:1673
create table t1 (i int, key k(i)) engine=myisam;
--#
-- source: t/alter_table.test:1674
insert into t1 values (1);
--#
-- source: t/alter_table.test:1675
create table t2 (i int, key k(i)) engine=memory;
--#
-- source: t/alter_table.test:1678
alter table t1 algorithm=inplace, rename key k to kk;
--#
-- source: t/alter_table.test:1679
alter table t2 algorithm=inplace, rename key k to kk;
--#
-- source: t/alter_table.test:1685
alter table t1 rename key kk to kkk;
--#
-- source: t/alter_table.test:1686
alter table t2 rename key kk to kkk;
--#
-- source: t/alter_table.test:1691
alter table t1 algorithm=copy, rename key kkk to kkkk;
--#
-- source: t/alter_table.test:1692
alter table t2 algorithm=copy, rename key kkk to kkkk;
--#
-- source: t/alter_table.test:1697
alter table t1 algorithm=inplace, rename key kkkk to k, alter column i set default 100;
--#
-- source: t/alter_table.test:1698
alter table t2 algorithm=inplace, rename key kkkk to k, alter column i set default 100;
--#
-- source: t/alter_table.test:1704
alter table t1 algorithm=inplace, rename key k to kk, add column j int;
--#
-- source: t/alter_table.test:1706
alter table t2 algorithm=inplace, rename key k to kk, add column j int;
--#
-- source: t/alter_table.test:1707
drop table t1, t2;
--#
-- source: t/alter_table.test:1711
create table t1 (i int, key k(i)) engine=innodb;
--#
-- source: t/alter_table.test:1720
alter table t1 algorithm=copy, rename key kk to kkk;
--#
-- source: t/alter_table.test:1735
create table t1 ( a int, b int, c int, d int,
                  primary key (a), index i1 (b), index i2 (c) ) engine=innodb;
--#
-- source: t/alter_table.test:1737
alter table t1 add index i1 (d), rename index i1 to x;
--#
-- source: t/alter_table.test:1739
select i.name as k, f.name as c from information_schema.innodb_tables as t,
                                     information_schema.innodb_indexes as i,
                                     information_schema.innodb_fields as f
where t.name='test/t1' and t.table_id = i.table_id and i.index_id = f.index_id
order by k, c;
--#
-- source: t/alter_table.test:1745
create table t1 (a int, b int, c int, d int,
                 primary key (a), index i1 (b), index i2 (c)) engine=innodb;
--#
-- source: t/alter_table.test:1747
alter table t1 add index i1 (d), rename index i1 to i2, drop index i2;
--#
-- source: t/alter_table.test:1760
create table t1 (i int, key x(i)) engine=InnoDB;
--#
-- source: t/alter_table.test:1761
alter table t1 drop key x, add key X(i), alter column i set default 10;
--#
-- source: t/alter_table.test:1776
call mtr.add_suppression("Trying to import a tablespace, but could not open the tablespace file");
--#
-- source: t/alter_table.test:1777
call mtr.add_suppression("Operating system error number 2 in a file operation.");
--#
-- source: t/alter_table.test:1778
call mtr.add_suppression("The error means the system cannot find the path specified.");
--#
-- source: t/alter_table.test:1789
HANDLER t1 OPEN;
--#
-- source: t/alter_table.test:1798
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info = "ALTER TABLE t1 DISCARD TABLESPACE";
--#
-- source: t/alter_table.test:1805
HANDLER t1 CLOSE;
--#
-- source: t/alter_table.test:1822
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info = "ALTER TABLE t1 IMPORT TABLESPACE";
--#
-- source: t/alter_table.test:1852
CREATE TEMPORARY TABLE t1 (j INT) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:1859
ALTER TABLE t1 IMPORT TABLESPACE;
--#
-- source: t/alter_table.test:1968
CREATE TABLE t1(fld1 int, key key1(fld1));
--#
-- source: t/alter_table.test:1970
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT 'test';
--#
-- source: t/alter_table.test:1974
CREATE TABLE t1(fld1 int, key key1(fld1) COMMENT 'test');
--#
-- source: t/alter_table.test:1976
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1);
--#
-- source: t/alter_table.test:1982
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT 'success';
--#
-- source: t/alter_table.test:1987
CREATE TABLE t1(fld1 int, key key1(fld1) COMMENT 'old comment');
--#
-- source: t/alter_table.test:1989
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT 'new comment';
--#
-- source: t/alter_table.test:2000
CREATE TABLE t1(a INT NOT NULL, b POINT NOT NULL) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2003
ALTER TABLE t1 ADD UNIQUE INDEX (b);
--#
-- source: t/alter_table.test:2010
ALTER TABLE t1 ADD UNIQUE INDEX (a);
--#
-- source: t/alter_table.test:2014
SELECT T.NAME AS TABLE_NAME, I.NAME AS INDEX_NAME,
       CASE I.TYPE 
            WHEN 0 THEN 'Secondary'
            WHEN 1 THEN 'Clustered'
            WHEN 2 THEN 'Unique'
            WHEN 3 THEN 'Primary'
            WHEN 32 THEN 'Full text'
            WHEN 64 THEN 'Spatial'
            ELSE 'Unknown'
       END AS INDEX_TYPE,
       F.NAME AS FIELD_NAME, F.POS AS FIELD_POS FROM
              INFORMATION_SCHEMA.INNODB_TABLES AS T JOIN
              INFORMATION_SCHEMA.INNODB_INDEXES AS I JOIN
              INFORMATION_SCHEMA.INNODB_FIELDS AS F
              ON I.INDEX_ID = F.INDEX_ID AND I.TABLE_ID = T.TABLE_ID
       WHERE T.NAME = 'test/t1' ORDER BY I.NAME, F.NAME;
--#
-- source: t/alter_table.test:2039
SET @orig_sql_mode = @@sql_mode;
--#
-- source: t/alter_table.test:2040
SET sql_mode= '';
--#
-- source: t/alter_table.test:2043
CREATE TABLE t1(fld1 VARCHAR(767), KEY a(fld1)) charset latin1 ENGINE= INNODB
ROW_FORMAT=COMPACT;
--#
-- source: t/alter_table.test:2046
ALTER TABLE t1 CHANGE fld1 fld1 VARCHAR(768), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:2049
CREATE TABLE t1(fld1 VARCHAR(3072), KEY a(fld1)) charset latin1 ENGINE= INNODB,
ROW_FORMAT=DYNAMIC;
--#
-- source: t/alter_table.test:2051
INSERT INTO t1 VALUES('a');
--#
-- source: t/alter_table.test:2052
ALTER TABLE t1 CHANGE fld1 fld1 VARCHAR(3073), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:2055
SELECT COUNT(*) FROM t1 WHERE fld1= 'a';
--#
-- source: t/alter_table.test:2062
CREATE TABLE t1(fld1 VARCHAR(3072), KEY a(fld1)) charset latin1 ENGINE= INNODB
ROW_FORMAT= DYNAMIC;
--#
-- source: t/alter_table.test:2072
SET sql_mode= @orig_sql_mode;
--#
-- source: t/alter_table.test:2082
CREATE TABLE t1(fld1 int, key key1(fld1)) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2084
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT 'test',
ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:2089
CREATE TABLE t1(fld1 int, key key1(fld1) COMMENT 'test') ENGINE= MyISAM;
--#
-- source: t/alter_table.test:2091
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1), ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2095
CREATE TABLE t1(fld1 int, key key1(fld1) COMMENT 'test') ENGINE= INNODB;
--#
-- source: t/alter_table.test:2097
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT 'success',
ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:2103
CREATE TABLE t1(fld1 int, key key1(fld1) COMMENT 'old comment') ENGINE=MyISAM;
--#
-- source: t/alter_table.test:2105
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT 'new comment',
ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:2112
CREATE TABLE t1(fld1 int, key key1(fld1)) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2114
SELECT MERGE_THRESHOLD from INFORMATION_SCHEMA.INNODB_INDEXES WHERE NAME='key1';
--#
-- source: t/alter_table.test:2115
ALTER TABLE t1 DROP INDEX key1, ADD INDEX key1(fld1) COMMENT
'MERGE_THRESHOLD=45';
--#
-- source: t/alter_table.test:2121
CREATE TABLE t1(fld1 int, key key1(fld1) COMMENT 'MERGE_THRESHOLD=40')
ENGINE=INNODB;
--#
-- source: t/alter_table.test:2148
CREATE TABLE t (i int) TABLESPACE s ENGINE InnoDB;
--#
-- source: t/alter_table.test:2158
ALTER TABLE t TABLESPACE s;
--#
-- source: t/alter_table.test:2169
CREATE TABLE t1 (f1 INT);
--#
-- source: t/alter_table.test:2173
ALTER TABLE t1 CHARACTER SET utf8mb3, CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:2177
ALTER TABLE t1 CHARACTER SET utf8mb3, CONVERT TO CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:2181
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3, CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:2185
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3, CONVERT TO CHARACTER SET utf8mb3;
--#
-- source: t/alter_table.test:2190
ALTER TABLE t1 CHARACTER SET utf8mb3, CONVERT TO CHARACTER SET latin1;
--#
-- source: t/alter_table.test:2195
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3, CHARACTER SET latin1;
--#
-- source: t/alter_table.test:2200
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3, CONVERT TO CHARACTER SET latin1;
--#
-- source: t/alter_table.test:2205
ALTER TABLE t1 CHARACTER SET utf8mb3 COLLATE latin1_danish_ci;
--#
-- source: t/alter_table.test:2210
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3 COLLATE latin1_danish_ci;
--#
-- source: t/alter_table.test:2215
ALTER TABLE t1 CHARACTER SET latin1, CONVERT TO CHARACTER SET utf8mb3 COLLATE latin1_danish_ci;
--#
-- source: t/alter_table.test:2224
CREATE TABLE t1(fld1 varchar(200), FULLTEXT(fld1)) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:2225
INSERT INTO t1 VALUES('ABCD');
--#
-- source: t/alter_table.test:2229
ALTER TABLE t1 DROP INDEX fld1, ADD FULLTEXT INDEX fld1(fld1);
--#
-- source: t/alter_table.test:2233
ALTER TABLE t1 ALGORITHM=INPLACE, DROP INDEX fld1,
ADD FULLTEXT INDEX fld1(fld1);
--#
-- source: t/alter_table.test:2238
CREATE TABLE t1(fld1 varchar(200), FULLTEXT(fld1)) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2257
CREATE TABLE t1 (a INT PRIMARY KEY, b INT,
                 FOREIGN KEY (b) REFERENCES t1(a)) ENGINE= MyISAM;
--#
-- source: t/alter_table.test:2259
ALTER TABLE t1 RENAME INDEX b TO w, ADD FOREIGN KEY (b) REFERENCES t1(a);
--#
-- source: t/alter_table.test:2263
CREATE TABLE t1 (a INT PRIMARY KEY, b INT,
                 FOREIGN KEY (b) REFERENCES t1(a)) ENGINE= InnoDB;
--#
-- source: t/alter_table.test:2278
CREATE TABLE t0(a INT NOT NULL) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2279
ALTER TABLE t0 ADD UNIQUE INDEX (a);
--#
-- source: t/alter_table.test:2283
CREATE TABLE t1(a POINT GENERATED ALWAYS AS (POINT(1,1)) VIRTUAL UNIQUE NOT NULL) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2287
CREATE TABLE t2(a POINT GENERATED ALWAYS AS (POINT(1,1)) VIRTUAL NOT NULL, UNIQUE INDEX no_pk(a(1))) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2290
CREATE TABLE t3(a POINT GENERATED ALWAYS AS (POINT(1,1)) VIRTUAL NOT NULL)
ENGINE=INNODB;
--#
-- source: t/alter_table.test:2294
ALTER TABLE t3 ADD UNIQUE INDEX (a(1));
--#
-- source: t/alter_table.test:2298
CREATE TABLE t4 (a BLOB, b BLOB GENERATED ALWAYS AS (a) VIRTUAL NOT NULL) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2299
ALTER TABLE t4 ADD UNIQUE INDEX (b(1));
--#
-- source: t/alter_table.test:2304
SELECT T.NAME AS TABLE_NAME, I.NAME AS INDEX_NAME,
       CASE (I.TYPE & 3)
            WHEN 3 THEN "yes"
            ELSE "no" END AS IS_PRIMARY_KEY,
       F.NAME AS FIELD_NAME, F.POS AS FIELD_POS FROM
              INFORMATION_SCHEMA.INNODB_TABLES AS T JOIN
              INFORMATION_SCHEMA.INNODB_INDEXES AS I JOIN
              INFORMATION_SCHEMA.INNODB_FIELDS AS F
              ON I.INDEX_ID = F.INDEX_ID AND I.TABLE_ID = T.TABLE_ID
       WHERE T.NAME LIKE 'test/%' ORDER BY T.NAME, I.NAME, F.POS;
--#
-- source: t/alter_table.test:2316
DROP TABLE t0;
--#
-- source: t/alter_table.test:2317
DROP TABLE t3;
--#
-- source: t/alter_table.test:2318
DROP TABLE t4;
--#
-- source: t/alter_table.test:2326
CREATE TABLE t (a TIMESTAMP(1) GENERATED ALWAYS AS (1) VIRTUAL,
                b INT GENERATED ALWAYS AS (1) VIRTUAL
               ) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2331
ALTER TABLE t ADD  INDEX (b);
--#
-- source: t/alter_table.test:2339
CREATE TABLE t1 (fld1 INT PRIMARY KEY) ENGINE = INNODB CHARACTER SET gbk;
--#
-- source: t/alter_table.test:2340
ALTER TABLE t1 CONVERT TO CHARACTER SET utf8mb3, ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:2357
CREATE TABLE t1 (fld1 CHAR(10) PRIMARY KEY) ENGINE = INNODB CHARACTER SET gbk;
--#
-- source: t/alter_table.test:2366
CREATE TABLE t1 (fld1 INT PRIMARY KEY, fld2 CHAR(10)) ENGINE = INNODB
CHARACTER SET gbk;
--#
-- source: t/alter_table.test:2368
ALTER TABLE t1 CHARACTER SET utf8mb3, ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:2386
CREATE TABLE t1(i INT) ENGINE=INNODB PACK_KEYS=0 PACK_KEYS=1
STATS_PERSISTENT=0 STATS_PERSISTENT=1 CHECKSUM=0 CHECKSUM=1
DELAY_KEY_WRITE=0 DELAY_KEY_WRITE=1;
--#
-- source: t/alter_table.test:2395
ALTER TABLE t1 PACK_KEYS=1 PACK_KEYS=0 STATS_PERSISTENT=1 STATS_PERSISTENT=0 CHECKSUM=1 CHECKSUM=0 DELAY_KEY_WRITE=1 DELAY_KEY_WRITE=0;
--#
-- source: t/alter_table.test:2412
CREATE TABLE t1(id INT PRIMARY KEY,
                name TINYTEXT,
                KEY nameloc (name(64))
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/alter_table.test:2418
CREATE TABLE t1(id INT PRIMARY KEY,
                name TINYTEXT,
                KEY nameloc (name(63))
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/alter_table.test:2424
ALTER TABLE t1 FORCE;
--#
-- source: t/alter_table.test:2428
ALTER TABLE t1 ADD INDEX idx (name(64), id);
--#
-- source: t/alter_table.test:2429
ALTER TABLE t1 ADD INDEX idx (name(63), id);
--#
-- source: t/alter_table.test:2436
CREATE TABLE t1(id INT PRIMARY KEY,
                name TEXT,
                KEY nameloc (name(64))
) DEFAULT CHARSET=utf8mb4;
--#
-- source: t/alter_table.test:2445
ALTER TABLE t1 MODIFY COLUMN name TINYTEXT;
--#
-- source: t/alter_table.test:2453
SET @saved_sql_mode = @@session.sql_mode;
--#
-- source: t/alter_table.test:2456
SET SESSION sql_mode= '';
--#
-- source: t/alter_table.test:2457
CREATE TABLE t1(fld1 DATE NOT NULL) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2458
INSERT INTO t1 VALUES('2000-01-01');
--#
-- source: t/alter_table.test:2461
ALTER TABLE t1 ADD COLUMN fld2 DATETIME NOT NULL, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2462
ALTER TABLE t1 ADD COLUMN fld3 DATETIME NOT NULL, ALGORITHM=COPY;
--#
-- source: t/alter_table.test:2468
SET SESSION sql_mode= 'STRICT_ALL_TABLES';
--#
-- source: t/alter_table.test:2480
SET SESSION sql_mode= 'NO_ZERO_DATE';
--#
-- source: t/alter_table.test:2492
SET SESSION sql_mode= @saved_sql_mode;
--#
-- source: t/alter_table.test:2501
ALTER TABLE t1 ADD COLUMN fld2 DATETIME NOT NULL, ALGORITHM=COPY;
--#
-- source: t/alter_table.test:2503
TRUNCATE TABLE t1;
--#
-- source: t/alter_table.test:2505
ALTER TABLE t1 ADD COLUMN fld4 DATETIME NOT NULL, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2515
CREATE TABLE t2 (fk INT, FOREIGN KEY (fk) REFERENCES t1 (pk)) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:2516
ALTER TABLE t2 ADD COLUMN j INT, RENAME TO t3, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2517
SHOW CREATE TABLE t3;
--#
-- source: t/alter_table.test:2519
CREATE TRIGGER t1_bi BEFORE INSERT ON t1 FOR EACH ROW SET @a:=0;
--#
-- source: t/alter_table.test:2520
ALTER TABLE t1 ADD COLUMN j INT, RENAME TO t4, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2521
SELECT trigger_name, event_object_schema, event_object_table, action_statement
  FROM information_schema.triggers WHERE event_object_schema = 'test';
--#
-- source: t/alter_table.test:2530
CREATE TABLE t1(
  i INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY) charset latin1;
--#
-- source: t/alter_table.test:2538
CREATE TABLE t1(
  i INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY) charset utf8mb4;
--#
-- source: t/alter_table.test:2553
CREATE TABLE t1 (fld1 INT, fld2 DATETIME NOT NULL) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2554
CREATE TABLE t2 (fld1 INT, fld2 POINT NOT NULL) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2556
INSERT INTO t1 VALUES(1, '2000-01-01');
--#
-- source: t/alter_table.test:2557
INSERT INTO t2 values(1,  ST_PointFromText('POINT(10 10)'));
--#
-- source: t/alter_table.test:2560
ALTER TABLE t1 MODIFY fld2 DATETIME NOT NULL AFTER fld1;
--#
-- source: t/alter_table.test:2561
ALTER TABLE t2 MODIFY fld2 POINT NOT NULL AFTER fld1;
--#
-- source: t/alter_table.test:2564
ALTER TABLE t1 MODIFY fld2 DATETIME NOT NULL FIRST, ALGORITHM= COPY;
--#
-- source: t/alter_table.test:2565
ALTER TABLE t2 MODIFY fld2 POINT NOT NULL FIRST, ALGORITHM= COPY;
--#
-- source: t/alter_table.test:2569
ALTER TABLE t1 MODIFY fld2 DATETIME NOT NULL AFTER fld1,
               ADD COLUMN fld3 DATETIME NOT NULL;
--#
-- source: t/alter_table.test:2572
ALTER TABLE t2 MODIFY fld2 POINT NOT NULL AFTER fld1,
               ADD COLUMN fld3 MULTIPOINT NOT NULL;
--#
-- source: t/alter_table.test:2576
ALTER TABLE t1 MODIFY fld2 DATETIME NOT NULL AFTER fld1,
               ADD COLUMN fld3 DATETIME NOT NULL, ALGORITHM= COPY;
--#
-- source: t/alter_table.test:2579
ALTER TABLE t2 MODIFY fld2 POINT NOT NULL AFTER fld1,
               ADD COLUMN fld3 MULTIPOINT NOT NULL, ALGORITHM= COPY;
--#
-- source: t/alter_table.test:2583
TRUNCATE TABLE t2;
--#
-- source: t/alter_table.test:2599
ALTER TABLE t1 MODIFY fld2 DATETIME NOT NULL AFTER fld1,
               ADD COLUMN fld4 DATETIME NOT NULL, ALGORITHM= COPY;
--#
-- source: t/alter_table.test:2601
ALTER TABLE t2 MODIFY fld2 POINT NOT NULL AFTER fld1,
               ADD COLUMN fld4 MULTIPOINT NOT NULL, ALGORITHM= COPY;
--#
-- source: t/alter_table.test:2604
DROP TABLE t1, t2;
--#
-- source: t/alter_table.test:2610
CREATE TABLE t1 (fld1 char(25)) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2611
INSERT INTO t1 VALUES('0000-00-00');
--#
-- source: t/alter_table.test:2614
ALTER TABLE t1 MODIFY fld1 DATETIME NOT NULL;
--#
-- source: t/alter_table.test:2649
CREATE TABLE t1 (fld0 DATETIME, fld1 INT, fld2 DATETIME NOT NULL) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2650
CREATE TABLE t2 (fld0 POINT, fld1 INT, fld2 POINT NOT NULL) ENGINE= INNODB;
--#
-- source: t/alter_table.test:2651
INSERT INTO t1 VALUES('2000-01-01', 1, '2000-01-01');
--#
-- source: t/alter_table.test:2652
INSERT INTO t2 values(ST_PointFromText('POINT(10 10)'), 1,
                      ST_PointFromText('POINT(10 10)'));
--#
-- source: t/alter_table.test:2656
ALTER TABLE t1 MODIFY fld0 DATETIME NOT NULL AFTER fld2;
--#
-- source: t/alter_table.test:2659
ALTER TABLE t2 MODIFY fld0 POINT NOT NULL AFTER fld2;
--#
-- source: t/alter_table.test:2667
INSERT INTO t1 VALUES(NULL, 1, '2000-01-01');
--#
-- source: t/alter_table.test:2668
INSERT INTO t2 values(NULL, 1, ST_PointFromText('POINT(10 10)'));
--#
-- source: t/alter_table.test:2671
ALTER TABLE t1 MODIFY fld0 DATETIME NOT NULL;
--#
-- source: t/alter_table.test:2674
ALTER TABLE t2 MODIFY fld0 POINT NOT NULL;
--#
-- source: t/alter_table.test:2682
SET restrict_fk_on_non_standard_key=OFF;
--#
-- source: t/alter_table.test:2683
CREATE TABLE t1(a INT, b VARCHAR(30), c FLOAT);
--#
-- source: t/alter_table.test:2685
INSERT INTO t1 VALUES(1,'abcd',1.234);
--#
-- source: t/alter_table.test:2686
CREATE TABLE t2(a INT, b VARCHAR(30), c FLOAT) ENGINE=MyIsam;
--#
-- source: t/alter_table.test:2687
SHOW CREATE TABLE t2;
--#
-- source: t/alter_table.test:2688
INSERT INTO t2 VALUES(1,'abcd',1.234);
--#
-- source: t/alter_table.test:2691
ALTER TABLE t1 RENAME COLUMN a TO a;
--#
-- source: t/alter_table.test:2692
ALTER TABLE t1 RENAME COLUMN a TO m;
--#
-- source: t/alter_table.test:2697
ALTER TABLE t1 RENAME COLUMN m TO x,
               RENAME COLUMN b TO y,
               RENAME COLUMN c TO z;
--#
-- source: t/alter_table.test:2704
ALTER TABLE t2 RENAME COLUMN a TO d, RENAME COLUMN b TO e, RENAME COLUMN c to f;
--#
-- source: t/alter_table.test:2709
ALTER TABLE t1 CHANGE COLUMN x a INT, RENAME COLUMN y TO b;
--#
-- source: t/alter_table.test:2711
ALTER TABLE t1 CHANGE COLUMN z c DOUBLE, RENAME COLUMN b to b;
--#
-- source: t/alter_table.test:2713
ALTER TABLE t1 CHANGE COLUMN a b int, RENAME COLUMN b TO c, CHANGE COLUMN c d FLOAT;
--#
-- source: t/alter_table.test:2715
ALTER TABLE t1 ADD COLUMN zz INT, RENAME COLUMN d TO f;
--#
-- source: t/alter_table.test:2717
ALTER TABLE t1 DROP COLUMN zz, RENAME COLUMN c TO zz;
--#
-- source: t/alter_table.test:2719
ALTER TABLE t1 RENAME COLUMN zz to c, DROP COLUMN f;
--#
-- source: t/alter_table.test:2721
ALTER TABLE t1 ADD COLUMN d INT DEFAULT 5, RENAME COLUMN c TO b, DROP COLUMN b;
--#
-- source: t/alter_table.test:2725
ALTER TABLE t1 RENAME COLUMN b TO d, RENAME COLUMN d TO b;
--#
-- source: t/alter_table.test:2729
ALTER TABLE t1 ADD KEY(b);
--#
-- source: t/alter_table.test:2731
ALTER TABLE t1 RENAME COLUMN b TO bb;
--#
-- source: t/alter_table.test:2736
CREATE TABLE t3(a int, b int, KEY(b)) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:2739
ALTER TABLE t1 RENAME COLUMN bb TO b;
--#
-- source: t/alter_table.test:2741
ALTER TABLE t3 RENAME COLUMN b TO c;
--#
-- source: t/alter_table.test:2745
CREATE TABLE t4(a int);
--#
-- source: t/alter_table.test:2746
ALTER TABLE t4 RENAME COLUMN a TO aa, ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:2747
SHOW CREATE TABLE t4;
--#
-- source: t/alter_table.test:2748
ALTER TABLE t4 RENAME COLUMN aa TO a, ALGORITHM = COPY;
--#
-- source: t/alter_table.test:2753
CREATE VIEW v1 AS SELECT d,e,f FROM t2;
--#
-- source: t/alter_table.test:2754
CREATE TRIGGER trg1 BEFORE UPDATE on t2 FOR EACH ROW SET NEW.d=OLD.d + 10;
--#
-- source: t/alter_table.test:2755
CREATE PROCEDURE sp1() INSERT INTO t2(d) VALUES(10);
--#
-- source: t/alter_table.test:2756
ALTER TABLE t2 RENAME COLUMN d TO g;
--#
-- source: t/alter_table.test:2758
SHOW CREATE VIEW v1;
--#
-- source: t/alter_table.test:2760
SELECT * FROM v1;
--#
-- source: t/alter_table.test:2762
UPDATE t2 SET f = f + 10;
--#
-- source: t/alter_table.test:2764
CALL sp1();
--#
-- source: t/alter_table.test:2765
DROP TRIGGER trg1;
--#
-- source: t/alter_table.test:2766
DROP PROCEDURE sp1;
--#
-- source: t/alter_table.test:2769
CREATE TABLE t_gen(a INT, b DOUBLE GENERATED ALWAYS AS (SQRT(a)));
--#
-- source: t/alter_table.test:2770
INSERT INTO t_gen(a) VALUES(4);
--#
-- source: t/alter_table.test:2771
SELECT * FROM t_gen;
--#
-- source: t/alter_table.test:2772
SHOW CREATE TABLE t_gen;
--#
-- source: t/alter_table.test:2773
ALTER TABLE t_gen RENAME COLUMN a TO c, CHANGE COLUMN b b DOUBLE GENERATED ALWAYS AS (SQRT(c));
--#
-- source: t/alter_table.test:2777
ALTER TABLE t_gen CHANGE COLUMN c a INT;
--#
-- source: t/alter_table.test:2779
ALTER TABLE t_gen RENAME COLUMN c TO a;
--#
-- source: t/alter_table.test:2780
DROP TABLE t_gen;
--#
-- source: t/alter_table.test:2783
CREATE TABLE foo (col1 INT);
--#
-- source: t/alter_table.test:2784
INSERT INTO foo VALUES (1), (2);
--#
-- source: t/alter_table.test:2785
ANALYZE TABLE foo UPDATE HISTOGRAM ON col1 WITH 10 BUCKETS;
--#
-- source: t/alter_table.test:2788
SELECT schema_name, table_name, column_name,
       JSON_REMOVE(histogram, '$."last-updated"')
FROM information_schema.COLUMN_STATISTICS;
--#
-- source: t/alter_table.test:2791
ALTER TABLE foo RENAME COLUMN col1 TO col2;
--#
-- source: t/alter_table.test:2796
DROP TABLE foo;
--#
-- source: t/alter_table.test:2805
ALTER TABLE t1 RENAME COLUMN b z;
--#
-- source: t/alter_table.test:2807
ALTER TABLE t1 RENAME COLUMN FROM b TO z;
--#
-- source: t/alter_table.test:2809
ALTER TABLE t1 RENAME COLUMN b TO 1;
--#
-- source: t/alter_table.test:2813
ALTER TABLE t1 RENAME COLUMN b TO e, RENAME COLUMN c TO e;
--#
-- source: t/alter_table.test:2815
ALTER TABLE t1 ADD COLUMN z INT, RENAME COLUMN b TO z;
--#
-- source: t/alter_table.test:2819
ALTER TABLE t1 DROP COLUMN b, RENAME COLUMN b TO z;
--#
-- source: t/alter_table.test:2821
ALTER TABLE t1 RENAME COLUMN b TO b, RENAME COLUMN b TO b;
--#
-- source: t/alter_table.test:2823
ALTER TABLE t1 RENAME COLUMN b TO c3, DROP COLUMN c3;
--#
-- source: t/alter_table.test:2825
ALTER TABLE t1 ADD COLUMN z INT, CHANGE COLUMN z y INT, DROP COLUMN y;
--#
-- source: t/alter_table.test:2827
ALTER TABLE t1 ADD COLUMN z INT, RENAME COLUMN z TO y, DROP COLUMN y;
--#
-- source: t/alter_table.test:2831
ALTER TABLE t1 RENAME COLUMN b TO `nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn`;
--#
-- source: t/alter_table.test:2834
ALTER TABLE t1 CHANGE b `nnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnnn` int;
--#
-- source: t/alter_table.test:2839
SET restrict_fk_on_non_standard_key=ON;
--#
-- source: t/alter_table.test:2841
DROP VIEW v1;
--#
-- source: t/alter_table.test:2842
DROP TABLE t3,t1,t2;
--#
-- source: t/alter_table.test:2843
SET SESSION information_schema_stats_expiry=default;
--#
-- source: t/alter_table.test:2850
CREATE TABLE t(a INT);
--#
-- source: t/alter_table.test:2853
ALTER TABLE t
ADD COLUMN b DATE GENERATED ALWAYS AS ('1999-09-09') VIRTUAL NOT NULL;
--#
-- source: t/alter_table.test:2855
ALTER TABLE t
ADD COLUMN c DATE GENERATED ALWAYS AS ('1999-09-09') STORED NOT NULL;
--#
-- source: t/alter_table.test:2858
ALTER TABLE t
ADD COLUMN d DATE GENERATED ALWAYS AS (NULL) VIRTUAL NOT NULL;
--#
-- source: t/alter_table.test:2862
CREATE INDEX idx ON t(d);
--#
-- source: t/alter_table.test:2865
ALTER TABLE t
ADD COLUMN e DATE GENERATED ALWAYS AS (NULL) STORED NOT NULL;
--#
-- source: t/alter_table.test:2867
SELECT * FROM t;
--#
-- source: t/alter_table.test:2878
ALTER TABLE t1 ALTER COLUMN i SET DEFAULT 10, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2888
ALTER TABLE t1 ALTER COLUMN i SET DEFAULT 13, ALGORITHM=INSTANT, LOCK=DEFAULT;
--#
-- source: t/alter_table.test:2895
ALTER TABLE t1 ALTER COLUMN i SET DEFAULT 14, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2897
ALTER TABLE t1 ALTER COLUMN i DROP DEFAULT, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2899
ALTER TABLE t1 ADD COLUMN j ENUM('a', 'b', 'c');
--#
-- source: t/alter_table.test:2900
ALTER TABLE t1 MODIFY COLUMN j ENUM('a', 'b', 'c', 'd', 'e'), ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2902
ALTER TABLE t1 RENAME TO t2, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2909
ALTER TABLE t2 RENAME TO t1, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2911
ALTER TABLE t1 ALTER COLUMN i SET DEFAULT 15, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2913
ALTER TABLE t1 ALTER COLUMN i DROP DEFAULT, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2915
ALTER TABLE t1 MODIFY COLUMN j ENUM('a', 'b', 'c', 'd', 'e', 'f', 'g'), ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2922
ALTER TABLE t1 ADD KEY(j), ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2929
CREATE TABLE t1 (i INT, j ENUM('a', 'b'), KEY(i)) ENGINE=MyISAM;
--#
-- source: t/alter_table.test:2936
ALTER TABLE t1 CHANGE COLUMN i k INT, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2938
ALTER TABLE t1 RENAME INDEX i TO k, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2949
ALTER TABLE t1 ALTER COLUMN k SET DEFAULT 11, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2951
ALTER TABLE t1 ALTER COLUMN k DROP DEFAULT, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2955
ALTER TABLE t1 CHANGE COLUMN k i INT, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2957
ALTER TABLE t1 RENAME INDEX k TO i, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:2964
ALTER TABLE t1 ADD COLUMN l INT, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2966
ALTER TABLE t1 ALTER COLUMN i SET DEFAULT 12, DROP COLUMN j, ALGORITHM=INSTANT;
--#
-- source: t/alter_table.test:2973
CREATE TABLE t1 (a INT) ENGINE=INNODB;
--#
-- source: t/alter_table.test:2977
ALTER TABLE t1 CONVERT TO CHARACTER SET utf16 COLLATE utf16_turkish_ci,
DEFAULT CHARACTER SET utf16 COLLATE utf16_slovak_ci;
--#
-- source: t/alter_table.test:2988
SET SQL_MODE='';
--#
-- source: t/alter_table.test:2989
CREATE TABLE t1 SELECT 100000000000000000000000000000000000000000000000000000000000000001 AS c1;
--#
-- source: t/alter_table.test:2990
ALTER TABLE t1 ADD INDEX (c1);
--#
-- source: t/alter_table.test:2992
SET SQL_MODE=default;
--#
-- source: t/alter_table.test:3004
CREATE TABLE t1 (fld1 VARCHAR(768), KEY(fld1)) CHARSET latin1 ENGINE =InnoDB
ROW_FORMAT= COMPACT;
--#
-- source: t/alter_table.test:3008
CREATE TABLE t2 (fld1 VARCHAR(3073), KEY(fld1)) CHARSET latin1 ENGINE= InnoDB;
--#
-- source: t/alter_table.test:3011
CREATE TABLE t1 (fld1 VARCHAR(767), KEY(fld1)) CHARSET latin1 ENGINE=INNODB
ROW_FORMAT=COMPACT;
--#
-- source: t/alter_table.test:3015
ALTER TABLE t1 MODIFY fld1 VARCHAR(768), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:3018
ALTER TABLE t1 MODIFY fld1 VARCHAR(768), ALGORITHM= COPY;
--#
-- source: t/alter_table.test:3021
CREATE TABLE t2 (fld1 VARCHAR(3072), KEY(fld1)) CHARSET latin1 ENGINE=INNODB
ROW_FORMAT=DYNAMIC;
--#
-- source: t/alter_table.test:3025
ALTER TABLE t2 MODIFY fld1 VARCHAR(3073), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:3028
ALTER TABLE t2 MODIFY fld1 VARCHAR(3073), ALGORITHM= COPY;
--#
-- source: t/alter_table.test:3039
CREATE TABLE t1 (fld1 VARCHAR(768), KEY(fld1)) ENGINE= InnoDB
ROW_FORMAT=COMPACT;
--#
-- source: t/alter_table.test:3041
CREATE TABLE t2 (fld1 VARCHAR(3073), KEY(fld1)) ENGINE= InnoDB;
--#
-- source: t/alter_table.test:3044
CREATE TABLE t3 (fld1 VARCHAR(767), KEY(fld1))ENGINE=INNODB ROW_FORMAT=COMPACT;
--#
-- source: t/alter_table.test:3046
ALTER TABLE t3 MODIFY fld1 VARCHAR(768), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:3048
ALTER TABLE t3 MODIFY fld1 VARCHAR(800), ALGORITHM= COPY;
--#
-- source: t/alter_table.test:3051
CREATE TABLE t4 (fld1 VARCHAR(3072), KEY(fld1))ENGINE=INNODB
ROW_FORMAT=DYNAMIC;
--#
-- source: t/alter_table.test:3054
ALTER TABLE t4 MODIFY fld1 VARCHAR(3073), ALGORITHM= INPLACE;
--#
-- source: t/alter_table.test:3056
ALTER TABLE t4 MODIFY fld1 VARCHAR(3074), ALGORITHM= COPY;
--#
-- source: t/alter_table.test:3062
CREATE TABLE t5(fld1 VARCHAR(768) PRIMARY KEY) ENGINE= InnoDB
ROW_FORMAT=COMPACT;
--#
-- source: t/alter_table.test:3066
CREATE TABLE t5(fld1 VARCHAR(3073), UNIQUE KEY(fld1)) ENGINE= InnoDB;
--#
-- source: t/alter_table.test:3068
DROP TABLE t1, t2, t3, t4;
--#
-- source: t/alter_table.test:3073
CREATE TABLE t1(fld1 VARCHAR(3), KEY(fld1)) ENGINE=MYISAM;
--#
-- source: t/alter_table.test:3078
ALTER TABLE t1 MODIFY fld1 VARCHAR(10), ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3081
ALTER TABLE t1 MODIFY fld1 VARCHAR(10), ALGORITHM=COPY;
--#
-- source: t/alter_table.test:3084
CREATE TABLE t2(fld1 VARCHAR(768), KEY(fld1)) ENGINE= InnoDB ROW_FORMAT= DYNAMIC;
--#
-- source: t/alter_table.test:3089
ALTER TABLE t2 ADD INDEX idx1(fld1(769));
--#
-- source: t/alter_table.test:3106
CREATE TABLE t1(fld1 INT, fld2 INT GENERATED ALWAYS AS (-fld1) VIRTUAL,
                fld3 INT GENERATED ALWAYS AS (-fld1) STORED);
--#
-- source: t/alter_table.test:3111
ALTER TABLE t1 ALTER COLUMN fld2 SET DEFAULT -1;
--#
-- source: t/alter_table.test:3114
ALTER TABLE t1 ALTER COLUMN fld3 SET DEFAULT -1;
--#
-- source: t/alter_table.test:3134
CREATE TABLE t1 (t1_fld1 TEXT) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3135
CREATE TABLE t2 (t2_fld1 MEDIUMTEXT) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3136
CREATE TABLE t3 (t3_fld1 LONGTEXT) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3138
INSERT INTO t1 VALUES (REPEAT('a',300));
--#
-- source: t/alter_table.test:3139
INSERT INTO t2 VALUES (REPEAT('b',65680));
--#
-- source: t/alter_table.test:3140
INSERT INTO t3 VALUES (REPEAT('c',16777300));
--#
-- source: t/alter_table.test:3142
SELECT LENGTH(t1_fld1) FROM t1;
--#
-- source: t/alter_table.test:3143
SELECT LENGTH(t2_fld1) FROM t2;
--#
-- source: t/alter_table.test:3144
SELECT LENGTH(t3_fld1) FROM t3;
--#
-- source: t/alter_table.test:3147
SET SQL_MODE='STRICT_ALL_TABLES';
--#
-- source: t/alter_table.test:3150
ALTER TABLE t1 CHANGE `t1_fld1` `my_t1_fld1` TINYTEXT;
--#
-- source: t/alter_table.test:3152
ALTER TABLE t2 CHANGE `t2_fld1` `my_t2_fld1` TEXT;
--#
-- source: t/alter_table.test:3154
ALTER TABLE t3 CHANGE `t3_fld1` `my_t3_fld1` MEDIUMTEXT;
--#
-- source: t/alter_table.test:3163
SELECT LENGTH(my_t1_fld1) FROM t1;
--#
-- source: t/alter_table.test:3164
SELECT LENGTH(my_t2_fld1) FROM t2;
--#
-- source: t/alter_table.test:3165
SELECT LENGTH(my_t3_fld1) FROM t3;
--#
-- source: t/alter_table.test:3172
DROP TABLE t1, t2, t3;
--#
-- source: t/alter_table.test:3199
INSERT INTO t1 VALUES (CONCAT(0xc3a6, 0xc3b8, 0xc3a5));
--#
-- source: t/alter_table.test:3208
INSERT INTO t1 VALUES (0xf0909080);
--#
-- source: t/alter_table.test:3214
INSERT INTO t1 VALUES ('a string');
--#
-- source: t/alter_table.test:3232
INSERT INTO t1 VALUES (CONCAT(0xc3a6, 0xc3b8, 0xc3a5, "text"));
--#
-- source: t/alter_table.test:3242
INSERT INTO t1 VALUES (0xc3a6), (0xc3b8);
--#
-- source: t/alter_table.test:3327
INSERT INTO t1 VALUES ('a');
--#
-- source: t/alter_table.test:3370
INSERT INTO t1 VALUES (CONCAT('b,', 0xc3a6));
--#
-- source: t/alter_table.test:3374
INSERT INTO t1 VALUES (CONCAT('b,', 0xf0909080, ',', 0xc3b8));
--#
-- source: t/alter_table.test:3414
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a3'), ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3415
INSERT INTO t1 VALUES ('a2,a3');
--#
-- source: t/alter_table.test:3416
SELECT a FROM t1;
--#
-- source: t/alter_table.test:3420
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','xx','a5'), ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3424
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2'), ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3428
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a0','a3'), ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3431
ALTER TABLE t1 MODIFY COLUMN a SET('a1','a2','a3','a4'), ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3432
INSERT INTO t1 VALUES ('a3,a4');
--#
-- source: t/alter_table.test:3439
ALTER TABLE t1 MODIFY COLUMN a
SET('a1','a2','a3','a4','a5','a6','a7','a8','a9','a10'), ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3447
INSERT INTO t1 VALUES(1,'a');
--#
-- source: t/alter_table.test:3463
INSERT INTO t1(c1,c2,c3) VALUES(1,'a','b');
--#
-- source: t/alter_table.test:3537
CREATE TABLE t1(c VARCHAR(1)) CHARSET ASCII;
--#
-- source: t/alter_table.test:3540
ALTER TABLE t1 CONVERT TO CHARSET BINARY, ALGORITHM = INPLACE;
--#
-- source: t/alter_table.test:3548
CREATE TABLE t1 (a INT,b VARCHAR(255),KEY(a))ENGINE=INNODB;
--#
-- source: t/alter_table.test:3550
INSERT INTO t1 VALUES (100,'1A204A9228E5201A36122351DA1744AF');
--#
-- source: t/alter_table.test:3551
INSERT INTO t1 VALUES (100,'1a204a9228e5201a36122351da1744af');
--#
-- source: t/alter_table.test:3552
ALTER TABLE t1 MODIFY b VARCHAR(255) COLLATE UTF8MB4_BIN;
--#
-- source: t/alter_table.test:3555
SELECT b FROM t1 USE INDEX (b) WHERE  b='1A204A9228E5201A36122351DA1744AF';
--#
-- source: t/alter_table.test:3558
CREATE TABLE t1 (a INT,b TEXT(255),KEY(a))ENGINE=INNODB;
--#
-- source: t/alter_table.test:3562
ALTER TABLE t1 MODIFY b TEXT(255) COLLATE UTF8MB4_BIN;
--#
-- source: t/alter_table.test:3564
ALTER TABLE t1 ADD KEY(b(255));
--#
-- source: t/alter_table.test:3572
CREATE TABLE t1 (b INT);
--#
-- source: t/alter_table.test:3574
ALTER TABLE t1 ADD gcol INT AS (b + 1) VIRTUAL FIRST, ADD COLUMN a INT;
--#
-- source: t/alter_table.test:3583
CREATE TABLE t1 (c1
SET('1234567890123456789a','1234567890123456789b','12345678901234567890c'));
--#
-- source: t/alter_table.test:3585
ALTER TABLE t1 ADD c2 INT NULL AFTER c1, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3588
CREATE TABLE t1 (c1
SET('1234567890123456789a','1234567890123456789b','12345678901234567890cd')
DEFAULT NULL);
--#
-- source: t/alter_table.test:3601
CREATE TABLE t1 (c1 ENUM ('000', '001',
'0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef'));
--#
-- source: t/alter_table.test:3604
CREATE TABLE t1 (c1 SET ('00', '01', '02', '03', '04', '05', '06'));
--#
-- source: t/alter_table.test:3609
ALTER TABLE t1 MODIFY COLUMN c1 SET ('00', '01', '02', '03', '04', '05', '06', '07', '08', '09', '10', '11', '12', '13', '14', '15'), ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3612
CREATE TABLE t1 (c1 ENUM ('000', '001', '002', '003'));
--#
-- source: t/alter_table.test:3617
ALTER TABLE t1 MODIFY COLUMN c1 ENUM (
'000', '001', '002', '003', '004', '005', '006', '007', '008', '009', '010', '011', '012', '013', '014', '015', '016', '017', '018', '019', '020', '021', '022', '023', '024', '025', '026', '027', '028', '029', '030', '031', '032', '033', '034', '035', '036', '037', '038', '039', '040', '041', '042', '043', '044', '045', '046', '047', '048', '049', '050', '051', '052', '053', '054', '055', '056', '057', '058', '059', '060', '061', '062', '063', '064', '065', '066', '067', '068', '069', '070', '071', '072', '073', '074', '075', '076', '077', '078', '079', '080', '081', '082', '083', '084', '085', '086', '087', '088', '089', '090', '091', '092', '093', '094', '095', '096', '097', '098', '099', '100', '101', '102', '103', '104', '105', '106', '107', '108', '109', '110', '111', '112', '113', '114', '115', '116', '117', '118', '119', '120', '121', '122', '123', '124', '125', '126', '127', '128', '129', '130', '131', '132', '133', '134', '135', '136', '137', '138', '139', '140', '141', '142', '143', '144', '145', '146', '147', '148', '149', '150', '151', '152', '153', '154', '155', '156', '157', '158', '159', '160', '161', '162', '163', '164', '165', '166', '167', '168', '169', '170', '171', '172', '173', '174', '175', '176', '177', '178', '179', '180', '181', '182', '183', '184', '185', '186', '187', '188', '189', '190', '191', '192', '193', '194', '195', '196', '197', '198', '199', '200', '201', '202', '203', '204', '205', '206', '207', '208', '209', '210', '211', '212', '213', '214', '215', '216', '217', '218', '219', '220', '221', '222', '223', '224', '225', '226', '227', '228', '229', '230', '231', '232', '233', '234', '235', '236', '237', '238', '239', '240', '241', '242', '243', '244', '245', '246', '247', '248', '249', '250', '251', '252', '253', '254', '255', '256'), ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3626
ALTER TABLE z ADD b INT AS (EXISTS((SELECT 1 UNION DISTINCT SELECT 2) LIMIT 3));
--#
-- source: t/alter_table.test:3635
SET TIMESTAMP=1558818549;
--#
-- source: t/alter_table.test:3638
CREATE TABLE t1 (i INT PRIMARY KEY, no_default DATETIME);
--#
-- source: t/alter_table.test:3639
ALTER TABLE t1 ADD alter_default DATETIME DEFAULT (now());
--#
-- source: t/alter_table.test:3640
CREATE TABLE t2(i INT, alter_date DATETIME);
--#
-- source: t/alter_table.test:3641
INSERT INTO t2 VALUES (0, now()), (1, now()), (2, now());
--#
-- source: t/alter_table.test:3644
SET TIMESTAMP=1558818554;
--#
-- source: t/alter_table.test:3647
INSERT INTO t1 (i, no_default) VALUES (0, now()), (1, now()), (2, now());
--#
-- source: t/alter_table.test:3650
SELECT (t1.no_default > t2.alter_date) AS no_default_newer_than_alter,
(t1.alter_default > t2.alter_date) AS alter_default_newer_than_alter FROM t1
NATURAL JOIN t2;
--#
-- source: t/alter_table.test:3662
CREATE TABLE t1 (i INT, no_default DATETIME, create_default DATETIME DEFAULT (now()) );
--#
-- source: t/alter_table.test:3672
SELECT (no_default > alter_date) AS no_default_newer_than_alter,
(create_default > alter_date) AS create_default_newer_than_alter,
(alter_default > alter_date) AS alter_default_newer_than_alter FROM t1 NATURAL
JOIN t2;
--#
-- source: t/alter_table.test:3676
DROP TABLE t2, t1;
--#
-- source: t/alter_table.test:3677
SET TIMESTAMP=default;
--#
-- source: t/alter_table.test:3699
CREATE TABLE t1(a INT);
--#
-- source: t/alter_table.test:3700
ALTER TABLE t1 ALTER COLUMN a SET DEFAULT TRUE;
--#
-- source: t/alter_table.test:3708
CREATE TABLE t1(a SET('a') CHARACTER SET BINARY);
--#
-- source: t/alter_table.test:3719
ALTER TABLE t1 MODIFY COLUMN a DECIMAL DEFAULT '4648-04-10';
--#
-- source: t/alter_table.test:3727
CREATE TABLE t1 (
  c1 VARCHAR(10) COLLATE utf8mb4_bin DEFAULT NULL
) COLLATE=utf8mb4_bin PARTITION BY KEY (c1) PARTITIONS 3;
--#
-- source: t/alter_table.test:3736
SELECT partition_name, table_rows FROM
information_schema.partitions WHERE table_name = 't1';
--#
-- source: t/alter_table.test:3748
ANALYZE TABLE t1;
--#
-- source: t/alter_table.test:3754
SELECT * FROM t1 PARTITION(p2);
--#
-- source: t/alter_table.test:3755
SELECT * FROM t1 PARTITION(p1);
--#
-- source: t/alter_table.test:3759
CREATE TABLE t2(c1 VARCHAR(10)) COLLATE=utf8mb4_bin;
--#
-- source: t/alter_table.test:3764
CREATE TABLE t3(c1 VARCHAR(10), c2 VARCHAR(10) COLLATE utf8mb4_bin) PARTITION BY KEY(c1) PARTITIONS 3;
--#
-- source: t/alter_table.test:3795
CREATE TABLE t1 (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  c INT
) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3801
ALTER TABLE t1 ADD COLUMN x INT FIRST, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3802
ALTER TABLE t1 ADD COLUMN y INT AFTER a, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3804
ALTER TABLE t1 ADD COLUMN x2 INT FIRST,LOCK=NONE;
--#
-- source: t/alter_table.test:3805
ALTER TABLE t1 ADD COLUMN y2 INT AFTER a,LOCK=NONE;
--#
-- source: t/alter_table.test:3817
CREATE TABLE t2 (
  a INT,
  b INT,
  c INT GENERATED ALWAYS AS (b + 1) VIRTUAL,
  d INT
) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3823
ALTER TABLE t2 DROP COLUMN a, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3833
ALTER TABLE t2 DROP COLUMN a,LOCK=NONE;
--#
-- source: t/alter_table.test:3844
CREATE TABLE t3 (a INT, v INT GENERATED ALWAYS AS (a+1) VIRTUAL, b INT, v2 INT GENERATED ALWAYS AS (b+1) VIRTUAL) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3845
ALTER TABLE t3 DROP COLUMN v, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3850
ALTER TABLE t3 DROP COLUMN v, LOCK=NONE;
--#
-- source: t/alter_table.test:3861
CREATE TABLE t5 (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  c INT,
  d INT GENERATED ALWAYS AS (c + 1) VIRTUAL,
  e INT
) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3868
ALTER TABLE t5 MODIFY COLUMN e INT AFTER a, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3869
DROP TABLE t5;
--#
-- source: t/alter_table.test:3879
ALTER TABLE t5 MODIFY COLUMN e INT AFTER a, LOCK=NONE;
--#
-- source: t/alter_table.test:3890
CREATE TABLE t6 (
  a INT,
  b INT GENERATED ALWAYS AS (a + 1) VIRTUAL,
  c INT,
  d INT GENERATED ALWAYS AS (a + 2) VIRTUAL,
  e INT
) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3897
ALTER TABLE t6 CHANGE COLUMN c c_new INT AFTER a, ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3898
DROP TABLE t6;
--#
-- source: t/alter_table.test:3908
ALTER TABLE t6 CHANGE COLUMN c c_new INT AFTER a, LOCK=NONE;
--#
-- source: t/alter_table.test:3919
CREATE TABLE t7 (a INT, b INT, v1 INT GENERATED ALWAYS AS (a + b) VIRTUAL, v2 INT GENERATED ALWAYS AS (a + b + 2) VIRTUAL) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3920
ALTER TABLE t7
  MODIFY COLUMN v1 INT GENERATED ALWAYS AS (a + b) VIRTUAL AFTER a,
  ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3928
ALTER TABLE t7
  MODIFY COLUMN v2 INT GENERATED ALWAYS AS (a + b + 2) VIRTUAL AFTER a,
  LOCK=NONE;
--#
-- source: t/alter_table.test:3932
ALTER TABLE t7
  MODIFY COLUMN v2 INT GENERATED ALWAYS AS (a + b + 2) VIRTUAL FIRST,
  LOCK=NONE;
--#
-- source: t/alter_table.test:3936
DROP TABLE t7;
--#
-- source: t/alter_table.test:3946
CREATE TABLE t8 (a INT, b INT, v1 INT GENERATED ALWAYS AS (a + b) VIRTUAL, v2 INT GENERATED ALWAYS AS (a + b + 2) VIRTUAL) ENGINE=InnoDB;
--#
-- source: t/alter_table.test:3947
ALTER TABLE t8
  CHANGE COLUMN v1 v1_new INT GENERATED ALWAYS AS (a + b) VIRTUAL AFTER a,
  ALGORITHM=INPLACE;
--#
-- source: t/alter_table.test:3954
ALTER TABLE t8
  CHANGE COLUMN v2 v2_new INT GENERATED ALWAYS AS (a + b + 2) VIRTUAL AFTER a,
  LOCK=NONE;
--#
-- source: t/alter_table.test:3958
ALTER TABLE t8
  MODIFY COLUMN v2 INT GENERATED ALWAYS AS (a + b + 2) VIRTUAL FIRST,
  LOCK=NONE;
--#
-- source: t/alter_table.test:3961
DROP TABLE t8;
--#
-- source: t/alter_table_myisam.test:159
CREATE TABLE T12207(a int) engine=MyISAM;
--#
-- source: t/alter_table_myisam.test:280
DROP TABLE IF EXISTS bug24219;
--#
-- source: t/alter_table_myisam.test:281
DROP TABLE IF EXISTS bug24219_2;
--#
-- source: t/alter_table_myisam.test:532
DROP TABLE m1;
--#
-- source: t/alter_table_myisam.test:647
DROP TABLE tm1,tm2;
--#
-- source: t/alter_table_partition.test:16
INSERT INTO t1 VALUES (1, 'desk organiser', '2003-10-15'), (2, 'CD player', '1993-11-05');
--#
-- source: t/alter_table_partition.test:18
CREATE TABLE t (
  id INT NOT NULL AUTO_INCREMENT,
  name VARCHAR(50),
  purchased DATE, KEY(id));
--#
-- source: t/alter_table_partition.test:23
CREATE TABLE t2 ( id INT NOT NULL AUTO_INCREMENT, name VARCHAR(50), purchased DATE, KEY(id)) PARTITION BY HASH( YEAR(purchased) ) PARTITIONS 4;
--#
-- source: t/alter_table_partition.test:26
INSERT INTO t2 SELECT * FROM t1;
--#
-- source: t/alter_table_partition.test:32
ALTER TABLE t1 ALGORITHM = COPY, LOCK = NONE ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010));
--#
-- source: t/alter_table_partition.test:34
ALTER TABLE t1 ALGORITHM = COPY, LOCK = NONE DROP PARTITION p0;
--#
-- source: t/alter_table_partition.test:36
ALTER TABLE t1 ALGORITHM = COPY, LOCK = SHARED, ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010));
--#
-- source: t/alter_table_partition.test:37
ALTER TABLE t1 ALGORITHM = COPY, LOCK = SHARED, DROP PARTITION p4;
--#
-- source: t/alter_table_partition.test:39
ALTER TABLE t1 ALGORITHM = COPY, LOCK = EXCLUSIVE, ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010));
--#
-- source: t/alter_table_partition.test:40
ALTER TABLE t1 ALGORITHM = COPY, LOCK = EXCLUSIVE, DROP PARTITION p4;
--#
-- source: t/alter_table_partition.test:43
SELECT * FROM t1 ORDER BY id;
--#
-- source: t/alter_table_partition.test:46
ALTER TABLE t1 ALGORITHM = COPY, LOCK = NONE, REORGANIZE PARTITION p3 INTO
(PARTITION p31 VALUES LESS THAN (2003), PARTITION p32 VALUES LESS THAN (2005));
--#
-- source: t/alter_table_partition.test:49
ALTER TABLE t1 ALGORITHM = COPY, LOCK = SHARED, REORGANIZE PARTITION p3 INTO
(PARTITION p31 VALUES LESS THAN (2003), PARTITION p32 VALUES LESS THAN (2005));
--#
-- source: t/alter_table_partition.test:51
ALTER TABLE t1 ALGORITHM = COPY, LOCK = EXCLUSIVE, REORGANIZE PARTITION p31, p32 INTO (PARTITION p3 VALUES LESS THAN (2005));
--#
-- source: t/alter_table_partition.test:54
ALTER TABLE t1 ALGORITHM = COPY, LOCK = NONE, REBUILD PARTITION p0;
--#
-- source: t/alter_table_partition.test:56
ALTER TABLE t1 ALGORITHM = COPY, LOCK = SHARED, REBUILD PARTITION p1;
--#
-- source: t/alter_table_partition.test:57
ALTER TABLE t2 ALGORITHM = COPY, LOCK = EXCLUSIVE, REBUILD PARTITION p2;
--#
-- source: t/alter_table_partition.test:65
ALTER TABLE t2 ALGORITHM = COPY, LOCK = NONE, COALESCE PARTITION 1;
--#
-- source: t/alter_table_partition.test:68
ALTER TABLE t2 ALGORITHM = COPY, LOCK = SHARED, COALESCE PARTITION 1;
--#
-- source: t/alter_table_partition.test:71
ALTER TABLE t2 ALGORITHM = COPY, LOCK = EXCLUSIVE, COALESCE PARTITION 1;
--#
-- source: t/alter_table_partition.test:78
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = NONE, ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010));
--#
-- source: t/alter_table_partition.test:79
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = NONE, DROP PARTITION p4;
--#
-- source: t/alter_table_partition.test:81
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = SHARED, ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010));
--#
-- source: t/alter_table_partition.test:82
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = SHARED, DROP PARTITION p4;
--#
-- source: t/alter_table_partition.test:84
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = EXCLUSIVE, ADD PARTITION (PARTITION p4 VALUES LESS THAN (2010));
--#
-- source: t/alter_table_partition.test:85
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = EXCLUSIVE, DROP PARTITION p4;
--#
-- source: t/alter_table_partition.test:91
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = NONE, REORGANIZE PARTITION p3 INTO
(PARTITION p31 VALUES LESS THAN (2003), PARTITION p32 VALUES LESS THAN (2005));
--#
-- source: t/alter_table_partition.test:94
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = SHARED, REORGANIZE PARTITION p3 INTO
(PARTITION p31 VALUES LESS THAN (2003), PARTITION p32 VALUES LESS THAN (2005));
--#
-- source: t/alter_table_partition.test:96
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = EXCLUSIVE, REORGANIZE PARTITION p31, p32 INTO (PARTITION p3 VALUES LESS THAN (2005));
--#
-- source: t/alter_table_partition.test:99
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = NONE, REBUILD PARTITION p0;
--#
-- source: t/alter_table_partition.test:101
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = SHARED, REBUILD PARTITION p1;
--#
-- source: t/alter_table_partition.test:102
ALTER TABLE t2 ALGORITHM = INPLACE, LOCK = EXCLUSIVE, REBUILD PARTITION p2;
--#
-- source: t/alter_table_partition.test:110
ALTER TABLE t2 ALGORITHM = INPLACE, LOCK = NONE, COALESCE PARTITION 1;
--#
-- source: t/alter_table_partition.test:113
ALTER TABLE t2 ALGORITHM = INPLACE, LOCK = SHARED, COALESCE PARTITION 1;
--#
-- source: t/alter_table_partition.test:116
ALTER TABLE t2 ALGORITHM = INPLACE, LOCK = EXCLUSIVE, COALESCE PARTITION 1;
--#
-- source: t/alter_table_partition.test:121
ALTER TABLE t1 ALGORITHM = COPY, LOCK = NONE, EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/alter_table_partition.test:122
ALTER TABLE t1 ALGORITHM = COPY, LOCK = SHARED, EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/alter_table_partition.test:123
ALTER TABLE t1 ALGORITHM = COPY, LOCK = EXCLUSIVE, EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/alter_table_partition.test:124
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = NONE, EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/alter_table_partition.test:125
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = SHARED, EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/alter_table_partition.test:126
ALTER TABLE t1 ALGORITHM = INPLACE, LOCK = EXCLUSIVE, EXCHANGE PARTITION p0 WITH TABLE t;
--#
-- source: t/alter_table_partition.test:131
DROP TABLE t1, t2, t;
--#
-- source: t/alter_table_partition_id_int_max.test:39
ALTER TABLE mysql.table_partitions AUTO_INCREMENT=2147483646;
--#
-- source: t/alter_table_partition_id_int_max.test:65
ALTER TABLE t1 TRUNCATE PARTITION P_20240101;
--#
-- source: t/analyze.test:16
create table t1 (a bigint);
--#
-- source: t/analyze.test:17
lock tables t1 write;
--#
-- source: t/analyze.test:18
insert into t1 values(0);
--#
-- source: t/analyze.test:48
create table t1 (a mediumtext, fulltext key key1(a)) charset utf8mb3 COLLATE utf8mb3_general_ci;
--#
-- source: t/analyze.test:49
insert into t1 values ('hello');
--#
-- source: t/analyze.test:59
create temporary table t1(a int, index(a));
--#
-- source: t/analyze.test:60
insert into t1 values('1'),('2'),('3'),('4'),('5');
--#
-- source: t/analyze.test:62
show index from t1;
--#
-- source: t/analyze.test:70
create table t1(a int);
--#
-- source: t/analyze.test:85
CREATE PROCEDURE p() ANALYZE TABLE v UPDATE HISTOGRAM ON w;
--#
-- source: t/analyze.test:88
CALL p();
--#
-- source: t/analyze.test:89
DROP PROCEDURE p;
--#
-- source: t/analyze_debug.test:9
CREATE TABLE t1 (c1 INT PRIMARY KEY) ENGINE=INNODB;
--#
-- source: t/analyze_debug.test:10
INSERT INTO t1 VALUES (1);
--#
-- source: t/analyze_debug.test:12
CREATE TABLE t2 (c2 INT PRIMARY KEY) ENGINE=INNODB
PARTITION BY HASH (c2)
PARTITIONS 4;
--#
-- source: t/analyze_debug.test:15
INSERT INTO t2 VALUES (2);
--#
-- source: t/analyze_debug.test:19
SET DEBUG_SYNC="before_reset_query_plan SIGNAL first_select_ongoing WAIT_FOR second_select_finished";
--#
-- source: t/analyze_debug.test:23
SET DEBUG_SYNC="now WAIT_FOR first_select_ongoing";
--#
-- source: t/analyze_debug.test:26
SELECT c1 FROM t1;
--#
-- source: t/analyze_debug.test:28
SET DEBUG_SYNC="now SIGNAL second_select_finished";
--#
-- source: t/analyze_debug.test:38
ANALYZE TABLE t2;
--#
-- source: t/analyze_debug.test:40
SELECT c2 FROM t2;
--#
-- source: t/analyze_histogram.test:12
CREATE TABLE t1 (c1 INT) ENGINE=INNODB;
--#
-- source: t/analyze_histogram.test:25
ANALYZE TABLE t1 UPDATE HISTOGRAM ON c1;
--#
-- source: t/analyze_histogram.test:43
ANALYZE TABLE t1 DROP HISTOGRAM ON c1;
--#
-- source: t/analyze_histogram.test:59
SET DEBUG_SYNC="after_table_open SIGNAL first_histogram_acquired WAIT_FOR second_histogram_acquired";
--#
-- source: t/analyze_histogram.test:63
SET DEBUG_SYNC="now WAIT_FOR first_histogram_acquired";
--#
-- source: t/analyze_histogram.test:64
UPDATE t1 SET c1 = 3 WHERE c1 = 2;
--#
-- source: t/analyze_histogram.test:67
SET DEBUG_SYNC="after_table_open SIGNAL second_histogram_acquired";
--#
-- source: t/analyze_histogram.test:68
EXPLAIN SELECT c1 FROM t1 WHERE c1 < 3;
--#
-- source: t/analyze_myisam.test:10
CREATE TABLE t1 (
  id INT NOT NULL AUTO_INCREMENT,
  a VARCHAR(10) NOT NULL,
  b VARCHAR(5) NOT NULL,
  c GEOMETRY NOT NULL SRID 0,
  PRIMARY KEY (id),
  SPATIAL INDEX c (c),
  INDEX a (a),
  INDEX b (b) 
) ENGINE=MyISAM;
--#
-- source: t/analyze_myisam.test:22
CREATE TABLE t2 (
  id INT NOT NULL AUTO_INCREMENT,
  a VARCHAR(10) NOT NULL,
  b VARCHAR(5) NOT NULL,
  c GEOMETRY NOT NULL,
  PRIMARY KEY (id),
  INDEX a (a),
  INDEX b (b) 
) ENGINE=MyISAM;
--#
-- source: t/analyze_myisam.test:32
INSERT INTO t1(a, b, c) VALUES
  ('a1', 'b1', POINT(0, 0)),
  ('a2', 'b2', POINT(0, 0)),
  ('a3', 'b3', POINT(0, 0)),
  ('a4', 'b4', POINT(0, 0)),
  ('a5', 'b5', POINT(0, 0)),
  ('a6', 'b6', POINT(0, 0)),
  ('a7', 'b7', POINT(0, 0));
--#
-- source: t/analyze_myisam.test:47
SHOW INDEXES FROM t2;
--#
-- source: t/ansi.test:12
set @@sql_mode="ANSI";
--#
-- source: t/ansi.test:13
select @@sql_mode;
--#
-- source: t/ansi.test:17
SELECT 'A' || 'B';
--#
-- source: t/ansi.test:21
CREATE TABLE t1 (id INT, id2 int);
--#
-- source: t/ansi.test:22
SELECT id,NULL,1,1.1,'a' FROM t1 GROUP BY id;
--#
-- source: t/ansi.test:25
SELECT id FROM t1 GROUP BY id2;
--#
-- source: t/ansi.test:28
SET @@SQL_MODE="";
--#
-- source: t/archive.test:10
CALL mtr.add_suppression("Unsafe statement written to the binary log using statement format since BINLOG_FORMAT = STATEMENT");
--#
-- source: t/archive.test:13
DROP TABLE if exists t1,t2,t3,t4,t5,t6;
--#
-- source: t/archive.test:16
SET default_storage_engine=ARCHIVE;
--#
-- source: t/archive.test:19
CREATE TABLE t1 (
  Period smallint(4) unsigned zerofill DEFAULT '0000' NOT NULL,
  Varor_period smallint(4) unsigned DEFAULT '0' NOT NULL
) ENGINE=archive;
--#
-- source: t/archive.test:24
INSERT INTO t1 VALUES (9410,9412);
--#
-- source: t/archive.test:26
select period FROM t1;
--#
-- source: t/archive.test:27
select * FROM t1;
--#
-- source: t/archive.test:28
select t1.* FROM t1;
--#
-- source: t/archive.test:34
CREATE TABLE t2 (
  auto int,
  fld1 int(6) unsigned zerofill DEFAULT '000000' NOT NULL,
  companynr tinyint(2) unsigned zerofill DEFAULT '00' NOT NULL,
  fld3 char(30) DEFAULT '' NOT NULL,
  fld4 char(35) DEFAULT '' NOT NULL,
  fld5 char(35) DEFAULT '' NOT NULL,
  fld6 char(4) DEFAULT '' NOT NULL
) ENGINE=archive;
--#
-- source: t/archive.test:49
INSERT INTO t2 VALUES (1,000001,00,'Omaha','teethe','neat','');
--#
-- source: t/archive.test:50
INSERT INTO t2 VALUES (2,011401,37,'breaking','dreaded','Steinberg','W');
--#
-- source: t/archive.test:51
INSERT INTO t2 VALUES (3,011402,37,'Romans','scholastics','jarring','');
--#
-- source: t/archive.test:52
INSERT INTO t2 VALUES (4,011403,37,'intercepted','audiology','tinily','');
--#
-- source: t/archive.test:53
INSERT INTO t2 VALUES (5,011501,37,'bewilderingly','wallet','balled','');
--#
-- source: t/archive.test:54
INSERT INTO t2 VALUES (6,011701,37,'astound','parters','persist','W');
--#
-- source: t/archive.test:55
INSERT INTO t2 VALUES (7,011702,37,'admonishing','eschew','attainments','');
--#
-- source: t/archive.test:56
INSERT INTO t2 VALUES (8,011703,37,'sumac','quitter','fanatic','');
--#
-- source: t/archive.test:57
INSERT INTO t2 VALUES (9,012001,37,'flanking','neat','measures','FAS');
--#
-- source: t/archive.test:58
INSERT INTO t2 VALUES (10,012003,37,'combed','Steinberg','rightfulness','');
--#
-- source: t/archive.test:59
INSERT INTO t2 VALUES (11,012004,37,'subjective','jarring','capably','');
--#
-- source: t/archive.test:60
INSERT INTO t2 VALUES (12,012005,37,'scatterbrain','tinily','impulsive','');
--#
-- source: t/archive.test:61
INSERT INTO t2 VALUES (13,012301,37,'Eulerian','balled','starlet','');
--#
-- source: t/archive.test:62
INSERT INTO t2 VALUES (14,012302,36,'dubbed','persist','terminators','');
--#
-- source: t/archive.test:63
INSERT INTO t2 VALUES (15,012303,37,'Kane','attainments','untying','');
--#
-- source: t/archive.test:64
INSERT INTO t2 VALUES (16,012304,37,'overlay','fanatic','announces','FAS');
--#
-- source: t/archive.test:65
INSERT INTO t2 VALUES (17,012305,37,'perturb','measures','featherweight','FAS');
--#
-- source: t/archive.test:66
INSERT INTO t2 VALUES (18,012306,37,'goblins','rightfulness','pessimist','FAS');
--#
-- source: t/archive.test:67
INSERT INTO t2 VALUES (19,012501,37,'annihilates','capably','daughter','');
--#
-- source: t/archive.test:68
INSERT INTO t2 VALUES (20,012602,37,'Wotan','impulsive','decliner','FAS');
--#
-- source: t/archive.test:69
INSERT INTO t2 VALUES (21,012603,37,'snatching','starlet','lawgiver','');
--#
-- source: t/archive.test:70
INSERT INTO t2 VALUES (22,012604,37,'concludes','terminators','stated','');
--#
-- source: t/archive.test:71
INSERT INTO t2 VALUES (23,012605,37,'laterally','untying','readable','');
--#
-- source: t/archive.test:72
INSERT INTO t2 VALUES (24,012606,37,'yelped','announces','attrition','');
--#
-- source: t/archive.test:73
INSERT INTO t2 VALUES (25,012701,37,'grazing','featherweight','cascade','FAS');
--#
-- source: t/archive.test:74
INSERT INTO t2 VALUES (26,012702,37,'Baird','pessimist','motors','FAS');
--#
-- source: t/archive.test:75
INSERT INTO t2 VALUES (27,012703,37,'celery','daughter','interrogate','');
--#
-- source: t/archive.test:76
INSERT INTO t2 VALUES (28,012704,37,'misunderstander','decliner','pests','W');
--#
-- source: t/archive.test:77
INSERT INTO t2 VALUES (29,013601,37,'handgun','lawgiver','stairway','');
--#
-- source: t/archive.test:78
INSERT INTO t2 VALUES (30,013602,37,'foldout','stated','dopers','FAS');
--#
-- source: t/archive.test:79
INSERT INTO t2 VALUES (31,013603,37,'mystic','readable','testicle','W');
--#
-- source: t/archive.test:80
INSERT INTO t2 VALUES (32,013604,37,'succumbed','attrition','Parsifal','W');
--#
-- source: t/archive.test:81
INSERT INTO t2 VALUES (33,013605,37,'Nabisco','cascade','leavings','');
--#
-- source: t/archive.test:82
INSERT INTO t2 VALUES (34,013606,37,'fingerings','motors','postulation','W');
--#
-- source: t/archive.test:83
INSERT INTO t2 VALUES (35,013607,37,'aging','interrogate','squeaking','');
--#
-- source: t/archive.test:84
INSERT INTO t2 VALUES (36,013608,37,'afield','pests','contrasted','');
--#
-- source: t/archive.test:85
INSERT INTO t2 VALUES (37,013609,37,'ammonium','stairway','leftover','');
--#
-- source: t/archive.test:86
INSERT INTO t2 VALUES (38,013610,37,'boat','dopers','whiteners','');
--#
-- source: t/archive.test:87
INSERT INTO t2 VALUES (39,013801,37,'intelligibility','testicle','erases','W');
--#
-- source: t/archive.test:88
INSERT INTO t2 VALUES (40,013802,37,'Augustine','Parsifal','Punjab','W');
--#
-- source: t/archive.test:89
INSERT INTO t2 VALUES (41,013803,37,'teethe','leavings','Merritt','');
--#
-- source: t/archive.test:90
INSERT INTO t2 VALUES (42,013804,37,'dreaded','postulation','Quixotism','');
--#
-- source: t/archive.test:91
INSERT INTO t2 VALUES (43,013901,37,'scholastics','squeaking','sweetish','FAS');
--#
-- source: t/archive.test:92
INSERT INTO t2 VALUES (44,016001,37,'audiology','contrasted','dogging','FAS');
--#
-- source: t/archive.test:93
INSERT INTO t2 VALUES (45,016201,37,'wallet','leftover','scornfully','FAS');
--#
-- source: t/archive.test:94
INSERT INTO t2 VALUES (46,016202,37,'parters','whiteners','bellow','');
--#
-- source: t/archive.test:95
INSERT INTO t2 VALUES (47,016301,37,'eschew','erases','bills','');
--#
-- source: t/archive.test:96
INSERT INTO t2 VALUES (48,016302,37,'quitter','Punjab','cupboard','FAS');
--#
-- source: t/archive.test:97
INSERT INTO t2 VALUES (49,016303,37,'neat','Merritt','sureties','FAS');
--#
-- source: t/archive.test:98
INSERT INTO t2 VALUES (50,016304,37,'Steinberg','Quixotism','puddings','');
--#
-- source: t/archive.test:99
INSERT INTO t2 VALUES (51,018001,37,'jarring','sweetish','tapestry','');
--#
-- source: t/archive.test:100
INSERT INTO t2 VALUES (52,018002,37,'tinily','dogging','fetters','');
--#
-- source: t/archive.test:101
INSERT INTO t2 VALUES (53,018003,37,'balled','scornfully','bivalves','');
--#
-- source: t/archive.test:102
INSERT INTO t2 VALUES (54,018004,37,'persist','bellow','incurring','');
--#
-- source: t/archive.test:103
INSERT INTO t2 VALUES (55,018005,37,'attainments','bills','Adolph','');
--#
-- source: t/archive.test:104
INSERT INTO t2 VALUES (56,018007,37,'fanatic','cupboard','pithed','');
--#
-- source: t/archive.test:105
INSERT INTO t2 VALUES (57,018008,37,'measures','sureties','emergency','');
--#
-- source: t/archive.test:106
INSERT INTO t2 VALUES (58,018009,37,'rightfulness','puddings','Miles','');
--#
-- source: t/archive.test:107
INSERT INTO t2 VALUES (59,018010,37,'capably','tapestry','trimmings','');
--#
-- source: t/archive.test:108
INSERT INTO t2 VALUES (60,018012,37,'impulsive','fetters','tragedies','W');
--#
-- source: t/archive.test:109
INSERT INTO t2 VALUES (61,018013,37,'starlet','bivalves','skulking','W');
--#
-- source: t/archive.test:110
INSERT INTO t2 VALUES (62,018014,37,'terminators','incurring','flint','');
--#
-- source: t/archive.test:111
INSERT INTO t2 VALUES (63,018015,37,'untying','Adolph','flopping','W');
--#
-- source: t/archive.test:112
INSERT INTO t2 VALUES (64,018016,37,'announces','pithed','relaxing','FAS');
--#
-- source: t/archive.test:113
INSERT INTO t2 VALUES (65,018017,37,'featherweight','emergency','offload','FAS');
--#
-- source: t/archive.test:114
INSERT INTO t2 VALUES (66,018018,37,'pessimist','Miles','suites','W');
--#
-- source: t/archive.test:115
INSERT INTO t2 VALUES (67,018019,37,'daughter','trimmings','lists','FAS');
--#
-- source: t/archive.test:116
INSERT INTO t2 VALUES (68,018020,37,'decliner','tragedies','animized','FAS');
--#
-- source: t/archive.test:117
INSERT INTO t2 VALUES (69,018021,37,'lawgiver','skulking','multilayer','W');
--#
-- source: t/archive.test:118
INSERT INTO t2 VALUES (70,018022,37,'stated','flint','standardizes','FAS');
--#
-- source: t/archive.test:119
INSERT INTO t2 VALUES (71,018023,37,'readable','flopping','Judas','');
--#
-- source: t/archive.test:120
INSERT INTO t2 VALUES (72,018024,37,'attrition','relaxing','vacuuming','W');
--#
-- source: t/archive.test:121
INSERT INTO t2 VALUES (73,018025,37,'cascade','offload','dentally','W');
--#
-- source: t/archive.test:122
INSERT INTO t2 VALUES (74,018026,37,'motors','suites','humanness','W');
--#
-- source: t/archive.test:123
INSERT INTO t2 VALUES (75,018027,37,'interrogate','lists','inch','W');
--#
-- source: t/archive.test:124
INSERT INTO t2 VALUES (76,018028,37,'pests','animized','Weissmuller','W');
--#
-- source: t/archive.test:125
INSERT INTO t2 VALUES (77,018029,37,'stairway','multilayer','irresponsibly','W');
--#
-- source: t/archive.test:126
INSERT INTO t2 VALUES (78,018030,37,'dopers','standardizes','luckily','FAS');
--#
-- source: t/archive.test:127
INSERT INTO t2 VALUES (79,018032,37,'testicle','Judas','culled','W');
--#
-- source: t/archive.test:128
INSERT INTO t2 VALUES (80,018033,37,'Parsifal','vacuuming','medical','FAS');
--#
-- source: t/archive.test:129
INSERT INTO t2 VALUES (81,018034,37,'leavings','dentally','bloodbath','FAS');
--#
-- source: t/archive.test:130
INSERT INTO t2 VALUES (82,018035,37,'postulation','humanness','subschema','W');
--#
-- source: t/archive.test:131
INSERT INTO t2 VALUES (83,018036,37,'squeaking','inch','animals','W');
--#
-- source: t/archive.test:132
INSERT INTO t2 VALUES (84,018037,37,'contrasted','Weissmuller','Micronesia','');
--#
-- source: t/archive.test:133
INSERT INTO t2 VALUES (85,018038,37,'leftover','irresponsibly','repetitions','');
--#
-- source: t/archive.test:134
INSERT INTO t2 VALUES (86,018039,37,'whiteners','luckily','Antares','');
--#
-- source: t/archive.test:135
INSERT INTO t2 VALUES (87,018040,37,'erases','culled','ventilate','W');
--#
-- source: t/archive.test:136
INSERT INTO t2 VALUES (88,018041,37,'Punjab','medical','pityingly','');
--#
-- source: t/archive.test:137
INSERT INTO t2 VALUES (89,018042,37,'Merritt','bloodbath','interdependent','');
--#
-- source: t/archive.test:138
INSERT INTO t2 VALUES (90,018043,37,'Quixotism','subschema','Graves','FAS');
--#
-- source: t/archive.test:139
INSERT INTO t2 VALUES (91,018044,37,'sweetish','animals','neonatal','');
--#
-- source: t/archive.test:140
INSERT INTO t2 VALUES (92,018045,37,'dogging','Micronesia','scribbled','FAS');
--#
-- source: t/archive.test:141
INSERT INTO t2 VALUES (93,018046,37,'scornfully','repetitions','chafe','W');
--#
-- source: t/archive.test:142
INSERT INTO t2 VALUES (94,018048,37,'bellow','Antares','honoring','');
--#
-- source: t/archive.test:143
INSERT INTO t2 VALUES (95,018049,37,'bills','ventilate','realtor','');
--#
-- source: t/archive.test:144
INSERT INTO t2 VALUES (96,018050,37,'cupboard','pityingly','elite','');
--#
-- source: t/archive.test:145
INSERT INTO t2 VALUES (97,018051,37,'sureties','interdependent','funereal','');
--#
-- source: t/archive.test:146
INSERT INTO t2 VALUES (98,018052,37,'puddings','Graves','abrogating','');
--#
-- source: t/archive.test:147
INSERT INTO t2 VALUES (99,018053,50,'tapestry','neonatal','sorters','');
--#
-- source: t/archive.test:148
INSERT INTO t2 VALUES (100,018054,37,'fetters','scribbled','Conley','');
--#
-- source: t/archive.test:149
INSERT INTO t2 VALUES (101,018055,37,'bivalves','chafe','lectured','');
--#
-- source: t/archive.test:150
INSERT INTO t2 VALUES (102,018056,37,'incurring','honoring','Abraham','');
--#
-- source: t/archive.test:151
INSERT INTO t2 VALUES (103,018057,37,'Adolph','realtor','Hawaii','W');
--#
-- source: t/archive.test:152
INSERT INTO t2 VALUES (104,018058,37,'pithed','elite','cage','');
--#
-- source: t/archive.test:153
INSERT INTO t2 VALUES (105,018059,36,'emergency','funereal','hushes','');
--#
-- source: t/archive.test:154
INSERT INTO t2 VALUES (106,018060,37,'Miles','abrogating','Simla','');
--#
-- source: t/archive.test:155
INSERT INTO t2 VALUES (107,018061,37,'trimmings','sorters','reporters','');
--#
-- source: t/archive.test:156
INSERT INTO t2 VALUES (108,018101,37,'tragedies','Conley','Dutchman','FAS');
--#
-- source: t/archive.test:157
INSERT INTO t2 VALUES (109,018102,37,'skulking','lectured','descendants','FAS');
--#
-- source: t/archive.test:158
INSERT INTO t2 VALUES (110,018103,37,'flint','Abraham','groupings','FAS');
--#
-- source: t/archive.test:159
INSERT INTO t2 VALUES (111,018104,37,'flopping','Hawaii','dissociate','');
--#
-- source: t/archive.test:160
INSERT INTO t2 VALUES (112,018201,37,'relaxing','cage','coexist','W');
--#
-- source: t/archive.test:161
INSERT INTO t2 VALUES (113,018202,37,'offload','hushes','Beebe','');
--#
-- source: t/archive.test:162
INSERT INTO t2 VALUES (114,018402,37,'suites','Simla','Taoism','');
--#
-- source: t/archive.test:163
INSERT INTO t2 VALUES (115,018403,37,'lists','reporters','Connally','');
--#
-- source: t/archive.test:164
INSERT INTO t2 VALUES (116,018404,37,'animized','Dutchman','fetched','FAS');
--#
-- source: t/archive.test:165
INSERT INTO t2 VALUES (117,018405,37,'multilayer','descendants','checkpoints','FAS');
--#
-- source: t/archive.test:166
INSERT INTO t2 VALUES (118,018406,37,'standardizes','groupings','rusting','');
--#
-- source: t/archive.test:167
INSERT INTO t2 VALUES (119,018409,37,'Judas','dissociate','galling','');
--#
-- source: t/archive.test:168
INSERT INTO t2 VALUES (120,018601,37,'vacuuming','coexist','obliterates','');
--#
-- source: t/archive.test:169
INSERT INTO t2 VALUES (121,018602,37,'dentally','Beebe','traitor','');
--#
-- source: t/archive.test:170
INSERT INTO t2 VALUES (122,018603,37,'humanness','Taoism','resumes','FAS');
--#
-- source: t/archive.test:171
INSERT INTO t2 VALUES (123,018801,37,'inch','Connally','analyzable','FAS');
--#
-- source: t/archive.test:172
INSERT INTO t2 VALUES (124,018802,37,'Weissmuller','fetched','terminator','FAS');
--#
-- source: t/archive.test:173
INSERT INTO t2 VALUES (125,018803,37,'irresponsibly','checkpoints','gritty','FAS');
--#
-- source: t/archive.test:174
INSERT INTO t2 VALUES (126,018804,37,'luckily','rusting','firearm','W');
--#
-- source: t/archive.test:175
INSERT INTO t2 VALUES (127,018805,37,'culled','galling','minima','');
--#
-- source: t/archive.test:176
INSERT INTO t2 VALUES (128,018806,37,'medical','obliterates','Selfridge','');
--#
-- source: t/archive.test:177
INSERT INTO t2 VALUES (129,018807,37,'bloodbath','traitor','disable','');
--#
-- source: t/archive.test:178
INSERT INTO t2 VALUES (130,018808,37,'subschema','resumes','witchcraft','W');
--#
-- source: t/archive.test:179
INSERT INTO t2 VALUES (131,018809,37,'animals','analyzable','betroth','W');
--#
-- source: t/archive.test:180
INSERT INTO t2 VALUES (132,018810,37,'Micronesia','terminator','Manhattanize','');
--#
-- source: t/archive.test:181
INSERT INTO t2 VALUES (133,018811,37,'repetitions','gritty','imprint','');
--#
-- source: t/archive.test:182
INSERT INTO t2 VALUES (134,018812,37,'Antares','firearm','peeked','');
--#
-- source: t/archive.test:183
INSERT INTO t2 VALUES (135,019101,37,'ventilate','minima','swelling','');
--#
-- source: t/archive.test:184
INSERT INTO t2 VALUES (136,019102,37,'pityingly','Selfridge','interrelationships','W');
--#
-- source: t/archive.test:185
INSERT INTO t2 VALUES (137,019103,37,'interdependent','disable','riser','');
--#
-- source: t/archive.test:186
INSERT INTO t2 VALUES (138,019201,37,'Graves','witchcraft','Gandhian','W');
--#
-- source: t/archive.test:187
INSERT INTO t2 VALUES (139,030501,37,'neonatal','betroth','peacock','A');
--#
-- source: t/archive.test:188
INSERT INTO t2 VALUES (140,030502,50,'scribbled','Manhattanize','bee','A');
--#
-- source: t/archive.test:189
INSERT INTO t2 VALUES (141,030503,37,'chafe','imprint','kanji','');
--#
-- source: t/archive.test:190
INSERT INTO t2 VALUES (142,030504,37,'honoring','peeked','dental','');
--#
-- source: t/archive.test:191
INSERT INTO t2 VALUES (143,031901,37,'realtor','swelling','scarf','FAS');
--#
-- source: t/archive.test:192
INSERT INTO t2 VALUES (144,036001,37,'elite','interrelationships','chasm','A');
--#
-- source: t/archive.test:193
INSERT INTO t2 VALUES (145,036002,37,'funereal','riser','insolence','A');
--#
-- source: t/archive.test:194
INSERT INTO t2 VALUES (146,036004,37,'abrogating','Gandhian','syndicate','');
--#
-- source: t/archive.test:195
INSERT INTO t2 VALUES (147,036005,37,'sorters','peacock','alike','');
--#
-- source: t/archive.test:196
INSERT INTO t2 VALUES (148,038001,37,'Conley','bee','imperial','A');
--#
-- source: t/archive.test:197
INSERT INTO t2 VALUES (149,038002,37,'lectured','kanji','convulsion','A');
--#
-- source: t/archive.test:198
INSERT INTO t2 VALUES (150,038003,37,'Abraham','dental','railway','A');
--#
-- source: t/archive.test:199
INSERT INTO t2 VALUES (151,038004,37,'Hawaii','scarf','validate','A');
--#
-- source: t/archive.test:200
INSERT INTO t2 VALUES (152,038005,37,'cage','chasm','normalizes','A');
--#
-- source: t/archive.test:201
INSERT INTO t2 VALUES (153,038006,37,'hushes','insolence','comprehensive','');
--#
-- source: t/archive.test:202
INSERT INTO t2 VALUES (154,038007,37,'Simla','syndicate','chewing','');
--#
-- source: t/archive.test:203
INSERT INTO t2 VALUES (155,038008,37,'reporters','alike','denizen','');
--#
-- source: t/archive.test:204
INSERT INTO t2 VALUES (156,038009,37,'Dutchman','imperial','schemer','');
--#
-- source: t/archive.test:205
INSERT INTO t2 VALUES (157,038010,37,'descendants','convulsion','chronicle','');
--#
-- source: t/archive.test:206
INSERT INTO t2 VALUES (158,038011,37,'groupings','railway','Kline','');
--#
-- source: t/archive.test:207
INSERT INTO t2 VALUES (159,038012,37,'dissociate','validate','Anatole','');
--#
-- source: t/archive.test:208
INSERT INTO t2 VALUES (160,038013,37,'coexist','normalizes','partridges','');
--#
-- source: t/archive.test:209
INSERT INTO t2 VALUES (161,038014,37,'Beebe','comprehensive','brunch','');
--#
-- source: t/archive.test:210
INSERT INTO t2 VALUES (162,038015,37,'Taoism','chewing','recruited','');
--#
-- source: t/archive.test:211
INSERT INTO t2 VALUES (163,038016,37,'Connally','denizen','dimensions','W');
--#
-- source: t/archive.test:212
INSERT INTO t2 VALUES (164,038017,37,'fetched','schemer','Chicana','W');
--#
-- source: t/archive.test:213
INSERT INTO t2 VALUES (165,038018,37,'checkpoints','chronicle','announced','');
--#
-- source: t/archive.test:214
INSERT INTO t2 VALUES (166,038101,37,'rusting','Kline','praised','FAS');
--#
-- source: t/archive.test:215
INSERT INTO t2 VALUES (167,038102,37,'galling','Anatole','employing','');
--#
-- source: t/archive.test:216
INSERT INTO t2 VALUES (168,038103,37,'obliterates','partridges','linear','');
--#
-- source: t/archive.test:217
INSERT INTO t2 VALUES (169,038104,37,'traitor','brunch','quagmire','');
--#
-- source: t/archive.test:218
INSERT INTO t2 VALUES (170,038201,37,'resumes','recruited','western','A');
--#
-- source: t/archive.test:219
INSERT INTO t2 VALUES (171,038202,37,'analyzable','dimensions','relishing','');
--#
-- source: t/archive.test:220
INSERT INTO t2 VALUES (172,038203,37,'terminator','Chicana','serving','A');
--#
-- source: t/archive.test:221
INSERT INTO t2 VALUES (173,038204,37,'gritty','announced','scheduling','');
--#
-- source: t/archive.test:222
INSERT INTO t2 VALUES (174,038205,37,'firearm','praised','lore','');
--#
-- source: t/archive.test:223
INSERT INTO t2 VALUES (175,038206,37,'minima','employing','eventful','');
--#
-- source: t/archive.test:224
INSERT INTO t2 VALUES (176,038208,37,'Selfridge','linear','arteriole','A');
--#
-- source: t/archive.test:225
INSERT INTO t2 VALUES (177,042801,37,'disable','quagmire','disentangle','');
--#
-- source: t/archive.test:226
INSERT INTO t2 VALUES (178,042802,37,'witchcraft','western','cured','A');
--#
-- source: t/archive.test:227
INSERT INTO t2 VALUES (179,046101,37,'betroth','relishing','Fenton','W');
--#
-- source: t/archive.test:228
INSERT INTO t2 VALUES (180,048001,37,'Manhattanize','serving','avoidable','A');
--#
-- source: t/archive.test:229
INSERT INTO t2 VALUES (181,048002,37,'imprint','scheduling','drains','A');
--#
-- source: t/archive.test:230
INSERT INTO t2 VALUES (182,048003,37,'peeked','lore','detectably','FAS');
--#
-- source: t/archive.test:231
INSERT INTO t2 VALUES (183,048004,37,'swelling','eventful','husky','');
--#
-- source: t/archive.test:232
INSERT INTO t2 VALUES (184,048005,37,'interrelationships','arteriole','impelling','');
--#
-- source: t/archive.test:233
INSERT INTO t2 VALUES (185,048006,37,'riser','disentangle','undoes','');
--#
-- source: t/archive.test:234
INSERT INTO t2 VALUES (186,048007,37,'Gandhian','cured','evened','');
--#
-- source: t/archive.test:235
INSERT INTO t2 VALUES (187,048008,37,'peacock','Fenton','squeezes','');
--#
-- source: t/archive.test:236
INSERT INTO t2 VALUES (188,048101,37,'bee','avoidable','destroyer','FAS');
--#
-- source: t/archive.test:237
INSERT INTO t2 VALUES (189,048102,37,'kanji','drains','rudeness','');
--#
-- source: t/archive.test:238
INSERT INTO t2 VALUES (190,048201,37,'dental','detectably','beaner','FAS');
--#
-- source: t/archive.test:239
INSERT INTO t2 VALUES (191,048202,37,'scarf','husky','boorish','');
--#
-- source: t/archive.test:240
INSERT INTO t2 VALUES (192,048203,37,'chasm','impelling','Everhart','');
--#
-- source: t/archive.test:241
INSERT INTO t2 VALUES (193,048204,37,'insolence','undoes','encompass','A');
--#
-- source: t/archive.test:242
INSERT INTO t2 VALUES (194,048205,37,'syndicate','evened','mushrooms','');
--#
-- source: t/archive.test:243
INSERT INTO t2 VALUES (195,048301,37,'alike','squeezes','Alison','A');
--#
-- source: t/archive.test:244
INSERT INTO t2 VALUES (196,048302,37,'imperial','destroyer','externally','FAS');
--#
-- source: t/archive.test:245
INSERT INTO t2 VALUES (197,048303,37,'convulsion','rudeness','pellagra','');
--#
-- source: t/archive.test:246
INSERT INTO t2 VALUES (198,048304,37,'railway','beaner','cult','');
--#
-- source: t/archive.test:247
INSERT INTO t2 VALUES (199,048305,37,'validate','boorish','creek','A');
--#
-- source: t/archive.test:248
INSERT INTO t2 VALUES (200,048401,37,'normalizes','Everhart','Huffman','');
--#
-- source: t/archive.test:249
INSERT INTO t2 VALUES (201,048402,37,'comprehensive','encompass','Majorca','FAS');
--#
-- source: t/archive.test:250
INSERT INTO t2 VALUES (202,048403,37,'chewing','mushrooms','governing','A');
--#
-- source: t/archive.test:251
INSERT INTO t2 VALUES (203,048404,37,'denizen','Alison','gadfly','FAS');
--#
-- source: t/archive.test:252
INSERT INTO t2 VALUES (204,048405,37,'schemer','externally','reassigned','FAS');
--#
-- source: t/archive.test:253
INSERT INTO t2 VALUES (205,048406,37,'chronicle','pellagra','intentness','W');
--#
-- source: t/archive.test:254
INSERT INTO t2 VALUES (206,048407,37,'Kline','cult','craziness','');
--#
-- source: t/archive.test:255
INSERT INTO t2 VALUES (207,048408,37,'Anatole','creek','psychic','');
--#
-- source: t/archive.test:256
INSERT INTO t2 VALUES (208,048409,37,'partridges','Huffman','squabbled','');
--#
-- source: t/archive.test:257
INSERT INTO t2 VALUES (209,048410,37,'brunch','Majorca','burlesque','');
--#
-- source: t/archive.test:258
INSERT INTO t2 VALUES (210,048411,37,'recruited','governing','capped','');
--#
-- source: t/archive.test:259
INSERT INTO t2 VALUES (211,048412,37,'dimensions','gadfly','extracted','A');
--#
-- source: t/archive.test:260
INSERT INTO t2 VALUES (212,048413,37,'Chicana','reassigned','DiMaggio','');
--#
-- source: t/archive.test:261
INSERT INTO t2 VALUES (213,048601,37,'announced','intentness','exclamation','FAS');
--#
-- source: t/archive.test:262
INSERT INTO t2 VALUES (214,048602,37,'praised','craziness','subdirectory','');
--#
-- source: t/archive.test:263
INSERT INTO t2 VALUES (215,048603,37,'employing','psychic','fangs','');
--#
-- source: t/archive.test:264
INSERT INTO t2 VALUES (216,048604,37,'linear','squabbled','buyer','A');
--#
-- source: t/archive.test:265
INSERT INTO t2 VALUES (217,048801,37,'quagmire','burlesque','pithing','A');
--#
-- source: t/archive.test:266
INSERT INTO t2 VALUES (218,050901,37,'western','capped','transistorizing','A');
--#
-- source: t/archive.test:267
INSERT INTO t2 VALUES (219,051201,37,'relishing','extracted','nonbiodegradable','');
--#
-- source: t/archive.test:268
INSERT INTO t2 VALUES (220,056002,37,'serving','DiMaggio','dislocate','');
--#
-- source: t/archive.test:269
INSERT INTO t2 VALUES (221,056003,37,'scheduling','exclamation','monochromatic','FAS');
--#
-- source: t/archive.test:270
INSERT INTO t2 VALUES (222,056004,37,'lore','subdirectory','batting','');
--#
-- source: t/archive.test:271
INSERT INTO t2 VALUES (223,056102,37,'eventful','fangs','postcondition','A');
--#
-- source: t/archive.test:272
INSERT INTO t2 VALUES (224,056203,37,'arteriole','buyer','catalog','FAS');
--#
-- source: t/archive.test:273
INSERT INTO t2 VALUES (225,056204,37,'disentangle','pithing','Remus','');
--#
-- source: t/archive.test:274
INSERT INTO t2 VALUES (226,058003,37,'cured','transistorizing','devices','A');
--#
-- source: t/archive.test:275
INSERT INTO t2 VALUES (227,058004,37,'Fenton','nonbiodegradable','bike','A');
--#
-- source: t/archive.test:276
INSERT INTO t2 VALUES (228,058005,37,'avoidable','dislocate','qualify','');
--#
-- source: t/archive.test:277
INSERT INTO t2 VALUES (229,058006,37,'drains','monochromatic','detained','');
--#
-- source: t/archive.test:278
INSERT INTO t2 VALUES (230,058007,37,'detectably','batting','commended','');
--#
-- source: t/archive.test:279
INSERT INTO t2 VALUES (231,058101,37,'husky','postcondition','civilize','');
--#
-- source: t/archive.test:280
INSERT INTO t2 VALUES (232,058102,37,'impelling','catalog','Elmhurst','');
--#
-- source: t/archive.test:281
INSERT INTO t2 VALUES (233,058103,37,'undoes','Remus','anesthetizing','');
--#
-- source: t/archive.test:282
INSERT INTO t2 VALUES (234,058105,37,'evened','devices','deaf','');
--#
-- source: t/archive.test:283
INSERT INTO t2 VALUES (235,058111,37,'squeezes','bike','Brigham','');
--#
-- source: t/archive.test:284
INSERT INTO t2 VALUES (236,058112,37,'destroyer','qualify','title','');
--#
-- source: t/archive.test:285
INSERT INTO t2 VALUES (237,058113,37,'rudeness','detained','coarse','');
--#
-- source: t/archive.test:286
INSERT INTO t2 VALUES (238,058114,37,'beaner','commended','combinations','');
--#
-- source: t/archive.test:287
INSERT INTO t2 VALUES (239,058115,37,'boorish','civilize','grayness','');
--#
-- source: t/archive.test:288
INSERT INTO t2 VALUES (240,058116,37,'Everhart','Elmhurst','innumerable','FAS');
--#
-- source: t/archive.test:289
INSERT INTO t2 VALUES (241,058117,37,'encompass','anesthetizing','Caroline','A');
--#
-- source: t/archive.test:290
INSERT INTO t2 VALUES (242,058118,37,'mushrooms','deaf','fatty','FAS');
--#
-- source: t/archive.test:291
INSERT INTO t2 VALUES (243,058119,37,'Alison','Brigham','eastbound','');
--#
-- source: t/archive.test:292
INSERT INTO t2 VALUES (244,058120,37,'externally','title','inexperienced','');
--#
-- source: t/archive.test:293
INSERT INTO t2 VALUES (245,058121,37,'pellagra','coarse','hoarder','A');
--#
-- source: t/archive.test:294
INSERT INTO t2 VALUES (246,058122,37,'cult','combinations','scotch','W');
--#
-- source: t/archive.test:295
INSERT INTO t2 VALUES (247,058123,37,'creek','grayness','passport','A');
--#
-- source: t/archive.test:296
INSERT INTO t2 VALUES (248,058124,37,'Huffman','innumerable','strategic','FAS');
--#
-- source: t/archive.test:297
INSERT INTO t2 VALUES (249,058125,37,'Majorca','Caroline','gated','');
--#
-- source: t/archive.test:298
INSERT INTO t2 VALUES (250,058126,37,'governing','fatty','flog','');
--#
-- source: t/archive.test:299
INSERT INTO t2 VALUES (251,058127,37,'gadfly','eastbound','Pipestone','');
--#
-- source: t/archive.test:300
INSERT INTO t2 VALUES (252,058128,37,'reassigned','inexperienced','Dar','');
--#
-- source: t/archive.test:301
INSERT INTO t2 VALUES (253,058201,37,'intentness','hoarder','Corcoran','');
--#
-- source: t/archive.test:302
INSERT INTO t2 VALUES (254,058202,37,'craziness','scotch','flyers','A');
--#
-- source: t/archive.test:303
INSERT INTO t2 VALUES (255,058303,37,'psychic','passport','competitions','W');
--#
-- source: t/archive.test:304
INSERT INTO t2 VALUES (256,058304,37,'squabbled','strategic','suppliers','FAS');
--#
-- source: t/archive.test:305
INSERT INTO t2 VALUES (257,058602,37,'burlesque','gated','skips','');
--#
-- source: t/archive.test:306
INSERT INTO t2 VALUES (258,058603,37,'capped','flog','institutes','');
--#
-- source: t/archive.test:307
INSERT INTO t2 VALUES (259,058604,37,'extracted','Pipestone','troop','A');
--#
-- source: t/archive.test:308
INSERT INTO t2 VALUES (260,058605,37,'DiMaggio','Dar','connective','W');
--#
-- source: t/archive.test:309
INSERT INTO t2 VALUES (261,058606,37,'exclamation','Corcoran','denies','');
--#
-- source: t/archive.test:310
INSERT INTO t2 VALUES (262,058607,37,'subdirectory','flyers','polka','');
--#
-- source: t/archive.test:311
INSERT INTO t2 VALUES (263,060401,36,'fangs','competitions','observations','FAS');
--#
-- source: t/archive.test:312
INSERT INTO t2 VALUES (264,061701,36,'buyer','suppliers','askers','');
--#
-- source: t/archive.test:313
INSERT INTO t2 VALUES (265,066201,36,'pithing','skips','homeless','FAS');
--#
-- source: t/archive.test:314
INSERT INTO t2 VALUES (266,066501,36,'transistorizing','institutes','Anna','');
--#
-- source: t/archive.test:315
INSERT INTO t2 VALUES (267,068001,36,'nonbiodegradable','troop','subdirectories','W');
--#
-- source: t/archive.test:316
INSERT INTO t2 VALUES (268,068002,36,'dislocate','connective','decaying','FAS');
--#
-- source: t/archive.test:317
INSERT INTO t2 VALUES (269,068005,36,'monochromatic','denies','outwitting','W');
--#
-- source: t/archive.test:318
INSERT INTO t2 VALUES (270,068006,36,'batting','polka','Harpy','W');
--#
-- source: t/archive.test:319
INSERT INTO t2 VALUES (271,068007,36,'postcondition','observations','crazed','');
--#
-- source: t/archive.test:320
INSERT INTO t2 VALUES (272,068008,36,'catalog','askers','suffocate','');
--#
-- source: t/archive.test:321
INSERT INTO t2 VALUES (273,068009,36,'Remus','homeless','provers','FAS');
--#
-- source: t/archive.test:322
INSERT INTO t2 VALUES (274,068010,36,'devices','Anna','technically','');
--#
-- source: t/archive.test:323
INSERT INTO t2 VALUES (275,068011,36,'bike','subdirectories','Franklinizations','');
--#
-- source: t/archive.test:324
INSERT INTO t2 VALUES (276,068202,36,'qualify','decaying','considered','');
--#
-- source: t/archive.test:325
INSERT INTO t2 VALUES (277,068302,36,'detained','outwitting','tinnily','');
--#
-- source: t/archive.test:326
INSERT INTO t2 VALUES (278,068303,36,'commended','Harpy','uninterruptedly','');
--#
-- source: t/archive.test:327
INSERT INTO t2 VALUES (279,068401,36,'civilize','crazed','whistled','A');
--#
-- source: t/archive.test:328
INSERT INTO t2 VALUES (280,068501,36,'Elmhurst','suffocate','automate','');
--#
-- source: t/archive.test:329
INSERT INTO t2 VALUES (281,068502,36,'anesthetizing','provers','gutting','W');
--#
-- source: t/archive.test:330
INSERT INTO t2 VALUES (282,068503,36,'deaf','technically','surreptitious','');
--#
-- source: t/archive.test:331
INSERT INTO t2 VALUES (283,068602,36,'Brigham','Franklinizations','Choctaw','');
--#
-- source: t/archive.test:332
INSERT INTO t2 VALUES (284,068603,36,'title','considered','cooks','');
--#
-- source: t/archive.test:333
INSERT INTO t2 VALUES (285,068701,36,'coarse','tinnily','millivolt','FAS');
--#
-- source: t/archive.test:334
INSERT INTO t2 VALUES (286,068702,36,'combinations','uninterruptedly','counterpoise','');
--#
-- source: t/archive.test:335
INSERT INTO t2 VALUES (287,068703,36,'grayness','whistled','Gothicism','');
--#
-- source: t/archive.test:336
INSERT INTO t2 VALUES (288,076001,36,'innumerable','automate','feminine','');
--#
-- source: t/archive.test:337
INSERT INTO t2 VALUES (289,076002,36,'Caroline','gutting','metaphysically','W');
--#
-- source: t/archive.test:338
INSERT INTO t2 VALUES (290,076101,36,'fatty','surreptitious','sanding','A');
--#
-- source: t/archive.test:339
INSERT INTO t2 VALUES (291,076102,36,'eastbound','Choctaw','contributorily','');
--#
-- source: t/archive.test:340
INSERT INTO t2 VALUES (292,076103,36,'inexperienced','cooks','receivers','FAS');
--#
-- source: t/archive.test:341
INSERT INTO t2 VALUES (293,076302,36,'hoarder','millivolt','adjourn','');
--#
-- source: t/archive.test:342
INSERT INTO t2 VALUES (294,076303,36,'scotch','counterpoise','straggled','A');
--#
-- source: t/archive.test:343
INSERT INTO t2 VALUES (295,076304,36,'passport','Gothicism','druggists','');
--#
-- source: t/archive.test:344
INSERT INTO t2 VALUES (296,076305,36,'strategic','feminine','thanking','FAS');
--#
-- source: t/archive.test:345
INSERT INTO t2 VALUES (297,076306,36,'gated','metaphysically','ostrich','');
--#
-- source: t/archive.test:346
INSERT INTO t2 VALUES (298,076307,36,'flog','sanding','hopelessness','FAS');
--#
-- source: t/archive.test:347
INSERT INTO t2 VALUES (299,076402,36,'Pipestone','contributorily','Eurydice','');
--#
-- source: t/archive.test:348
INSERT INTO t2 VALUES (300,076501,36,'Dar','receivers','excitation','W');
--#
-- source: t/archive.test:349
INSERT INTO t2 VALUES (301,076502,36,'Corcoran','adjourn','presumes','FAS');
--#
-- source: t/archive.test:350
INSERT INTO t2 VALUES (302,076701,36,'flyers','straggled','imaginable','FAS');
--#
-- source: t/archive.test:351
INSERT INTO t2 VALUES (303,078001,36,'competitions','druggists','concoct','W');
--#
-- source: t/archive.test:352
INSERT INTO t2 VALUES (304,078002,36,'suppliers','thanking','peering','W');
--#
-- source: t/archive.test:353
INSERT INTO t2 VALUES (305,078003,36,'skips','ostrich','Phelps','FAS');
--#
-- source: t/archive.test:354
INSERT INTO t2 VALUES (306,078004,36,'institutes','hopelessness','ferociousness','FAS');
--#
-- source: t/archive.test:355
INSERT INTO t2 VALUES (307,078005,36,'troop','Eurydice','sentences','');
--#
-- source: t/archive.test:356
INSERT INTO t2 VALUES (308,078006,36,'connective','excitation','unlocks','');
--#
-- source: t/archive.test:357
INSERT INTO t2 VALUES (309,078007,36,'denies','presumes','engrossing','W');
--#
-- source: t/archive.test:358
INSERT INTO t2 VALUES (310,078008,36,'polka','imaginable','Ruth','');
--#
-- source: t/archive.test:359
INSERT INTO t2 VALUES (311,078101,36,'observations','concoct','tying','');
--#
-- source: t/archive.test:360
INSERT INTO t2 VALUES (312,078103,36,'askers','peering','exclaimers','');
--#
-- source: t/archive.test:361
INSERT INTO t2 VALUES (313,078104,36,'homeless','Phelps','synergy','');
--#
-- source: t/archive.test:362
INSERT INTO t2 VALUES (314,078105,36,'Anna','ferociousness','Huey','W');
--#
-- source: t/archive.test:363
INSERT INTO t2 VALUES (315,082101,36,'subdirectories','sentences','merging','');
--#
-- source: t/archive.test:364
INSERT INTO t2 VALUES (316,083401,36,'decaying','unlocks','judges','A');
--#
-- source: t/archive.test:365
INSERT INTO t2 VALUES (317,084001,36,'outwitting','engrossing','Shylock','W');
--#
-- source: t/archive.test:366
INSERT INTO t2 VALUES (318,084002,36,'Harpy','Ruth','Miltonism','');
--#
-- source: t/archive.test:367
INSERT INTO t2 VALUES (319,086001,36,'crazed','tying','hen','W');
--#
-- source: t/archive.test:368
INSERT INTO t2 VALUES (320,086102,36,'suffocate','exclaimers','honeybee','FAS');
--#
-- source: t/archive.test:369
INSERT INTO t2 VALUES (321,086201,36,'provers','synergy','towers','');
--#
-- source: t/archive.test:370
INSERT INTO t2 VALUES (322,088001,36,'technically','Huey','dilutes','W');
--#
-- source: t/archive.test:371
INSERT INTO t2 VALUES (323,088002,36,'Franklinizations','merging','numerals','FAS');
--#
-- source: t/archive.test:372
INSERT INTO t2 VALUES (324,088003,36,'considered','judges','democracy','FAS');
--#
-- source: t/archive.test:373
INSERT INTO t2 VALUES (325,088004,36,'tinnily','Shylock','Ibero-','');
--#
-- source: t/archive.test:374
INSERT INTO t2 VALUES (326,088101,36,'uninterruptedly','Miltonism','invalids','');
--#
-- source: t/archive.test:375
INSERT INTO t2 VALUES (327,088102,36,'whistled','hen','behavior','');
--#
-- source: t/archive.test:376
INSERT INTO t2 VALUES (328,088103,36,'automate','honeybee','accruing','');
--#
-- source: t/archive.test:377
INSERT INTO t2 VALUES (329,088104,36,'gutting','towers','relics','A');
--#
-- source: t/archive.test:378
INSERT INTO t2 VALUES (330,088105,36,'surreptitious','dilutes','rackets','');
--#
-- source: t/archive.test:379
INSERT INTO t2 VALUES (331,088106,36,'Choctaw','numerals','Fischbein','W');
--#
-- source: t/archive.test:380
INSERT INTO t2 VALUES (332,088201,36,'cooks','democracy','phony','W');
--#
-- source: t/archive.test:381
INSERT INTO t2 VALUES (333,088203,36,'millivolt','Ibero-','cross','FAS');
--#
-- source: t/archive.test:382
INSERT INTO t2 VALUES (334,088204,36,'counterpoise','invalids','cleanup','');
--#
-- source: t/archive.test:383
INSERT INTO t2 VALUES (335,088302,37,'Gothicism','behavior','conspirator','');
--#
-- source: t/archive.test:384
INSERT INTO t2 VALUES (336,088303,37,'feminine','accruing','label','FAS');
--#
-- source: t/archive.test:385
INSERT INTO t2 VALUES (337,088305,37,'metaphysically','relics','university','');
--#
-- source: t/archive.test:386
INSERT INTO t2 VALUES (338,088402,37,'sanding','rackets','cleansed','FAS');
--#
-- source: t/archive.test:387
INSERT INTO t2 VALUES (339,088501,36,'contributorily','Fischbein','ballgown','');
--#
-- source: t/archive.test:388
INSERT INTO t2 VALUES (340,088502,36,'receivers','phony','starlet','');
--#
-- source: t/archive.test:389
INSERT INTO t2 VALUES (341,088503,36,'adjourn','cross','aqueous','');
--#
-- source: t/archive.test:390
INSERT INTO t2 VALUES (342,098001,58,'straggled','cleanup','portrayal','A');
--#
-- source: t/archive.test:391
INSERT INTO t2 VALUES (343,098002,58,'druggists','conspirator','despising','W');
--#
-- source: t/archive.test:392
INSERT INTO t2 VALUES (344,098003,58,'thanking','label','distort','W');
--#
-- source: t/archive.test:393
INSERT INTO t2 VALUES (345,098004,58,'ostrich','university','palmed','');
--#
-- source: t/archive.test:394
INSERT INTO t2 VALUES (346,098005,58,'hopelessness','cleansed','faced','');
--#
-- source: t/archive.test:395
INSERT INTO t2 VALUES (347,098006,58,'Eurydice','ballgown','silverware','');
--#
-- source: t/archive.test:396
INSERT INTO t2 VALUES (348,141903,29,'excitation','starlet','assessor','');
--#
-- source: t/archive.test:397
INSERT INTO t2 VALUES (349,098008,58,'presumes','aqueous','spiders','');
--#
-- source: t/archive.test:398
INSERT INTO t2 VALUES (350,098009,58,'imaginable','portrayal','artificially','');
--#
-- source: t/archive.test:399
INSERT INTO t2 VALUES (351,098010,58,'concoct','despising','reminiscence','');
--#
-- source: t/archive.test:400
INSERT INTO t2 VALUES (352,098011,58,'peering','distort','Mexican','');
--#
-- source: t/archive.test:401
INSERT INTO t2 VALUES (353,098012,58,'Phelps','palmed','obnoxious','');
--#
-- source: t/archive.test:402
INSERT INTO t2 VALUES (354,098013,58,'ferociousness','faced','fragile','');
--#
-- source: t/archive.test:403
INSERT INTO t2 VALUES (355,098014,58,'sentences','silverware','apprehensible','');
--#
-- source: t/archive.test:404
INSERT INTO t2 VALUES (356,098015,58,'unlocks','assessor','births','');
--#
-- source: t/archive.test:405
INSERT INTO t2 VALUES (357,098016,58,'engrossing','spiders','garages','');
--#
-- source: t/archive.test:406
INSERT INTO t2 VALUES (358,098017,58,'Ruth','artificially','panty','');
--#
-- source: t/archive.test:407
INSERT INTO t2 VALUES (359,098018,58,'tying','reminiscence','anteater','');
--#
-- source: t/archive.test:408
INSERT INTO t2 VALUES (360,098019,58,'exclaimers','Mexican','displacement','A');
--#
-- source: t/archive.test:409
INSERT INTO t2 VALUES (361,098020,58,'synergy','obnoxious','drovers','A');
--#
-- source: t/archive.test:410
INSERT INTO t2 VALUES (362,098021,58,'Huey','fragile','patenting','A');
--#
-- source: t/archive.test:411
INSERT INTO t2 VALUES (363,098022,58,'merging','apprehensible','far','A');
--#
-- source: t/archive.test:412
INSERT INTO t2 VALUES (364,098023,58,'judges','births','shrieks','');
--#
-- source: t/archive.test:413
INSERT INTO t2 VALUES (365,098024,58,'Shylock','garages','aligning','W');
--#
-- source: t/archive.test:414
INSERT INTO t2 VALUES (366,098025,37,'Miltonism','panty','pragmatism','');
--#
-- source: t/archive.test:415
INSERT INTO t2 VALUES (367,106001,36,'hen','anteater','fevers','W');
--#
-- source: t/archive.test:416
INSERT INTO t2 VALUES (368,108001,36,'honeybee','displacement','reexamines','A');
--#
-- source: t/archive.test:417
INSERT INTO t2 VALUES (369,108002,36,'towers','drovers','occupancies','');
--#
-- source: t/archive.test:418
INSERT INTO t2 VALUES (370,108003,36,'dilutes','patenting','sweats','FAS');
--#
-- source: t/archive.test:419
INSERT INTO t2 VALUES (371,108004,36,'numerals','far','modulators','');
--#
-- source: t/archive.test:420
INSERT INTO t2 VALUES (372,108005,36,'democracy','shrieks','demand','W');
--#
-- source: t/archive.test:421
INSERT INTO t2 VALUES (373,108007,36,'Ibero-','aligning','Madeira','');
--#
-- source: t/archive.test:422
INSERT INTO t2 VALUES (374,108008,36,'invalids','pragmatism','Viennese','W');
--#
-- source: t/archive.test:423
INSERT INTO t2 VALUES (375,108009,36,'behavior','fevers','chillier','W');
--#
-- source: t/archive.test:424
INSERT INTO t2 VALUES (376,108010,36,'accruing','reexamines','wildcats','FAS');
--#
-- source: t/archive.test:425
INSERT INTO t2 VALUES (377,108011,36,'relics','occupancies','gentle','');
--#
-- source: t/archive.test:426
INSERT INTO t2 VALUES (378,108012,36,'rackets','sweats','Angles','W');
--#
-- source: t/archive.test:427
INSERT INTO t2 VALUES (379,108101,36,'Fischbein','modulators','accuracies','');
--#
-- source: t/archive.test:428
INSERT INTO t2 VALUES (380,108102,36,'phony','demand','toggle','');
--#
-- source: t/archive.test:429
INSERT INTO t2 VALUES (381,108103,36,'cross','Madeira','Mendelssohn','W');
--#
-- source: t/archive.test:430
INSERT INTO t2 VALUES (382,108111,50,'cleanup','Viennese','behaviorally','');
--#
-- source: t/archive.test:431
INSERT INTO t2 VALUES (383,108105,36,'conspirator','chillier','Rochford','');
--#
-- source: t/archive.test:432
INSERT INTO t2 VALUES (384,108106,36,'label','wildcats','mirror','W');
--#
-- source: t/archive.test:433
INSERT INTO t2 VALUES (385,108107,36,'university','gentle','Modula','');
--#
-- source: t/archive.test:434
INSERT INTO t2 VALUES (386,108108,50,'cleansed','Angles','clobbering','');
--#
-- source: t/archive.test:435
INSERT INTO t2 VALUES (387,108109,36,'ballgown','accuracies','chronography','');
--#
-- source: t/archive.test:436
INSERT INTO t2 VALUES (388,108110,36,'starlet','toggle','Eskimoizeds','');
--#
-- source: t/archive.test:437
INSERT INTO t2 VALUES (389,108201,36,'aqueous','Mendelssohn','British','W');
--#
-- source: t/archive.test:438
INSERT INTO t2 VALUES (390,108202,36,'portrayal','behaviorally','pitfalls','');
--#
-- source: t/archive.test:439
INSERT INTO t2 VALUES (391,108203,36,'despising','Rochford','verify','W');
--#
-- source: t/archive.test:440
INSERT INTO t2 VALUES (392,108204,36,'distort','mirror','scatter','FAS');
--#
-- source: t/archive.test:441
INSERT INTO t2 VALUES (393,108205,36,'palmed','Modula','Aztecan','');
--#
-- source: t/archive.test:442
INSERT INTO t2 VALUES (394,108301,36,'faced','clobbering','acuity','W');
--#
-- source: t/archive.test:443
INSERT INTO t2 VALUES (395,108302,36,'silverware','chronography','sinking','W');
--#
-- source: t/archive.test:444
INSERT INTO t2 VALUES (396,112101,36,'assessor','Eskimoizeds','beasts','FAS');
--#
-- source: t/archive.test:445
INSERT INTO t2 VALUES (397,112102,36,'spiders','British','Witt','W');
--#
-- source: t/archive.test:446
INSERT INTO t2 VALUES (398,113701,36,'artificially','pitfalls','physicists','FAS');
--#
-- source: t/archive.test:447
INSERT INTO t2 VALUES (399,116001,36,'reminiscence','verify','folksong','A');
--#
-- source: t/archive.test:448
INSERT INTO t2 VALUES (400,116201,36,'Mexican','scatter','strokes','FAS');
--#
-- source: t/archive.test:449
INSERT INTO t2 VALUES (401,116301,36,'obnoxious','Aztecan','crowder','');
--#
-- source: t/archive.test:450
INSERT INTO t2 VALUES (402,116302,36,'fragile','acuity','merry','');
--#
-- source: t/archive.test:451
INSERT INTO t2 VALUES (403,116601,36,'apprehensible','sinking','cadenced','');
--#
-- source: t/archive.test:452
INSERT INTO t2 VALUES (404,116602,36,'births','beasts','alimony','A');
--#
-- source: t/archive.test:453
INSERT INTO t2 VALUES (405,116603,36,'garages','Witt','principled','A');
--#
-- source: t/archive.test:454
INSERT INTO t2 VALUES (406,116701,36,'panty','physicists','golfing','');
--#
-- source: t/archive.test:455
INSERT INTO t2 VALUES (407,116702,36,'anteater','folksong','undiscovered','');
--#
-- source: t/archive.test:456
INSERT INTO t2 VALUES (408,118001,36,'displacement','strokes','irritates','');
--#
-- source: t/archive.test:457
INSERT INTO t2 VALUES (409,118002,36,'drovers','crowder','patriots','A');
--#
-- source: t/archive.test:458
INSERT INTO t2 VALUES (410,118003,36,'patenting','merry','rooms','FAS');
--#
-- source: t/archive.test:459
INSERT INTO t2 VALUES (411,118004,36,'far','cadenced','towering','W');
--#
-- source: t/archive.test:460
INSERT INTO t2 VALUES (412,118005,36,'shrieks','alimony','displease','');
--#
-- source: t/archive.test:461
INSERT INTO t2 VALUES (413,118006,36,'aligning','principled','photosensitive','');
--#
-- source: t/archive.test:462
INSERT INTO t2 VALUES (414,118007,36,'pragmatism','golfing','inking','');
--#
-- source: t/archive.test:463
INSERT INTO t2 VALUES (415,118008,36,'fevers','undiscovered','gainers','');
--#
-- source: t/archive.test:464
INSERT INTO t2 VALUES (416,118101,36,'reexamines','irritates','leaning','A');
--#
-- source: t/archive.test:465
INSERT INTO t2 VALUES (417,118102,36,'occupancies','patriots','hydrant','A');
--#
-- source: t/archive.test:466
INSERT INTO t2 VALUES (418,118103,36,'sweats','rooms','preserve','');
--#
-- source: t/archive.test:467
INSERT INTO t2 VALUES (419,118202,36,'modulators','towering','blinded','A');
--#
-- source: t/archive.test:468
INSERT INTO t2 VALUES (420,118203,36,'demand','displease','interactions','A');
--#
-- source: t/archive.test:469
INSERT INTO t2 VALUES (421,118204,36,'Madeira','photosensitive','Barry','');
--#
-- source: t/archive.test:470
INSERT INTO t2 VALUES (422,118302,36,'Viennese','inking','whiteness','A');
--#
-- source: t/archive.test:471
INSERT INTO t2 VALUES (423,118304,36,'chillier','gainers','pastimes','W');
--#
-- source: t/archive.test:472
INSERT INTO t2 VALUES (424,118305,36,'wildcats','leaning','Edenization','');
--#
-- source: t/archive.test:473
INSERT INTO t2 VALUES (425,118306,36,'gentle','hydrant','Muscat','');
--#
-- source: t/archive.test:474
INSERT INTO t2 VALUES (426,118307,36,'Angles','preserve','assassinated','');
--#
-- source: t/archive.test:475
INSERT INTO t2 VALUES (427,123101,36,'accuracies','blinded','labeled','');
--#
-- source: t/archive.test:476
INSERT INTO t2 VALUES (428,123102,36,'toggle','interactions','glacial','A');
--#
-- source: t/archive.test:477
INSERT INTO t2 VALUES (429,123301,36,'Mendelssohn','Barry','implied','W');
--#
-- source: t/archive.test:478
INSERT INTO t2 VALUES (430,126001,36,'behaviorally','whiteness','bibliographies','W');
--#
-- source: t/archive.test:479
INSERT INTO t2 VALUES (431,126002,36,'Rochford','pastimes','Buchanan','');
--#
-- source: t/archive.test:480
INSERT INTO t2 VALUES (432,126003,36,'mirror','Edenization','forgivably','FAS');
--#
-- source: t/archive.test:481
INSERT INTO t2 VALUES (433,126101,36,'Modula','Muscat','innuendo','A');
--#
-- source: t/archive.test:482
INSERT INTO t2 VALUES (434,126301,36,'clobbering','assassinated','den','FAS');
--#
-- source: t/archive.test:483
INSERT INTO t2 VALUES (435,126302,36,'chronography','labeled','submarines','W');
--#
-- source: t/archive.test:484
INSERT INTO t2 VALUES (436,126402,36,'Eskimoizeds','glacial','mouthful','A');
--#
-- source: t/archive.test:485
INSERT INTO t2 VALUES (437,126601,36,'British','implied','expiring','');
--#
-- source: t/archive.test:486
INSERT INTO t2 VALUES (438,126602,36,'pitfalls','bibliographies','unfulfilled','FAS');
--#
-- source: t/archive.test:487
INSERT INTO t2 VALUES (439,126702,36,'verify','Buchanan','precession','');
--#
-- source: t/archive.test:488
INSERT INTO t2 VALUES (440,128001,36,'scatter','forgivably','nullified','');
--#
-- source: t/archive.test:489
INSERT INTO t2 VALUES (441,128002,36,'Aztecan','innuendo','affects','');
--#
-- source: t/archive.test:490
INSERT INTO t2 VALUES (442,128003,36,'acuity','den','Cynthia','');
--#
-- source: t/archive.test:491
INSERT INTO t2 VALUES (443,128004,36,'sinking','submarines','Chablis','A');
--#
-- source: t/archive.test:492
INSERT INTO t2 VALUES (444,128005,36,'beasts','mouthful','betterments','FAS');
--#
-- source: t/archive.test:493
INSERT INTO t2 VALUES (445,128007,36,'Witt','expiring','advertising','');
--#
-- source: t/archive.test:494
INSERT INTO t2 VALUES (446,128008,36,'physicists','unfulfilled','rubies','A');
--#
-- source: t/archive.test:495
INSERT INTO t2 VALUES (447,128009,36,'folksong','precession','southwest','FAS');
--#
-- source: t/archive.test:496
INSERT INTO t2 VALUES (448,128010,36,'strokes','nullified','superstitious','A');
--#
-- source: t/archive.test:497
INSERT INTO t2 VALUES (449,128011,36,'crowder','affects','tabernacle','W');
--#
-- source: t/archive.test:498
INSERT INTO t2 VALUES (450,128012,36,'merry','Cynthia','silk','A');
--#
-- source: t/archive.test:499
INSERT INTO t2 VALUES (451,128013,36,'cadenced','Chablis','handsomest','A');
--#
-- source: t/archive.test:500
INSERT INTO t2 VALUES (452,128014,36,'alimony','betterments','Persian','A');
--#
-- source: t/archive.test:501
INSERT INTO t2 VALUES (453,128015,36,'principled','advertising','analog','W');
--#
-- source: t/archive.test:502
INSERT INTO t2 VALUES (454,128016,36,'golfing','rubies','complex','W');
--#
-- source: t/archive.test:503
INSERT INTO t2 VALUES (455,128017,36,'undiscovered','southwest','Taoist','');
--#
-- source: t/archive.test:504
INSERT INTO t2 VALUES (456,128018,36,'irritates','superstitious','suspend','');
--#
-- source: t/archive.test:505
INSERT INTO t2 VALUES (457,128019,36,'patriots','tabernacle','relegated','');
--#
-- source: t/archive.test:506
INSERT INTO t2 VALUES (458,128020,36,'rooms','silk','awesome','W');
--#
-- source: t/archive.test:507
INSERT INTO t2 VALUES (459,128021,36,'towering','handsomest','Bruxelles','');
--#
-- source: t/archive.test:508
INSERT INTO t2 VALUES (460,128022,36,'displease','Persian','imprecisely','A');
--#
-- source: t/archive.test:509
INSERT INTO t2 VALUES (461,128023,36,'photosensitive','analog','televise','');
--#
-- source: t/archive.test:510
INSERT INTO t2 VALUES (462,128101,36,'inking','complex','braking','');
--#
-- source: t/archive.test:511
INSERT INTO t2 VALUES (463,128102,36,'gainers','Taoist','true','FAS');
--#
-- source: t/archive.test:512
INSERT INTO t2 VALUES (464,128103,36,'leaning','suspend','disappointing','FAS');
--#
-- source: t/archive.test:513
INSERT INTO t2 VALUES (465,128104,36,'hydrant','relegated','navally','W');
--#
-- source: t/archive.test:514
INSERT INTO t2 VALUES (466,128106,36,'preserve','awesome','circus','');
--#
-- source: t/archive.test:515
INSERT INTO t2 VALUES (467,128107,36,'blinded','Bruxelles','beetles','');
--#
-- source: t/archive.test:516
INSERT INTO t2 VALUES (468,128108,36,'interactions','imprecisely','trumps','');
--#
-- source: t/archive.test:517
INSERT INTO t2 VALUES (469,128202,36,'Barry','televise','fourscore','W');
--#
-- source: t/archive.test:518
INSERT INTO t2 VALUES (470,128203,36,'whiteness','braking','Blackfoots','');
--#
-- source: t/archive.test:519
INSERT INTO t2 VALUES (471,128301,36,'pastimes','true','Grady','');
--#
-- source: t/archive.test:520
INSERT INTO t2 VALUES (472,128302,36,'Edenization','disappointing','quiets','FAS');
--#
-- source: t/archive.test:521
INSERT INTO t2 VALUES (473,128303,36,'Muscat','navally','floundered','FAS');
--#
-- source: t/archive.test:522
INSERT INTO t2 VALUES (474,128304,36,'assassinated','circus','profundity','W');
--#
-- source: t/archive.test:523
INSERT INTO t2 VALUES (475,128305,36,'labeled','beetles','Garrisonian','W');
--#
-- source: t/archive.test:524
INSERT INTO t2 VALUES (476,128307,36,'glacial','trumps','Strauss','');
--#
-- source: t/archive.test:525
INSERT INTO t2 VALUES (477,128401,36,'implied','fourscore','cemented','FAS');
--#
-- source: t/archive.test:526
INSERT INTO t2 VALUES (478,128502,36,'bibliographies','Blackfoots','contrition','A');
--#
-- source: t/archive.test:527
INSERT INTO t2 VALUES (479,128503,36,'Buchanan','Grady','mutations','');
--#
-- source: t/archive.test:528
INSERT INTO t2 VALUES (480,128504,36,'forgivably','quiets','exhibits','W');
--#
-- source: t/archive.test:529
INSERT INTO t2 VALUES (481,128505,36,'innuendo','floundered','tits','');
--#
-- source: t/archive.test:530
INSERT INTO t2 VALUES (482,128601,36,'den','profundity','mate','A');
--#
-- source: t/archive.test:531
INSERT INTO t2 VALUES (483,128603,36,'submarines','Garrisonian','arches','');
--#
-- source: t/archive.test:532
INSERT INTO t2 VALUES (484,128604,36,'mouthful','Strauss','Moll','');
--#
-- source: t/archive.test:533
INSERT INTO t2 VALUES (485,128702,36,'expiring','cemented','ropers','');
--#
-- source: t/archive.test:534
INSERT INTO t2 VALUES (486,128703,36,'unfulfilled','contrition','bombast','');
--#
-- source: t/archive.test:535
INSERT INTO t2 VALUES (487,128704,36,'precession','mutations','difficultly','A');
--#
-- source: t/archive.test:536
INSERT INTO t2 VALUES (488,138001,36,'nullified','exhibits','adsorption','');
--#
-- source: t/archive.test:537
INSERT INTO t2 VALUES (489,138002,36,'affects','tits','definiteness','FAS');
--#
-- source: t/archive.test:538
INSERT INTO t2 VALUES (490,138003,36,'Cynthia','mate','cultivation','A');
--#
-- source: t/archive.test:539
INSERT INTO t2 VALUES (491,138004,36,'Chablis','arches','heals','A');
--#
-- source: t/archive.test:540
INSERT INTO t2 VALUES (492,138005,36,'betterments','Moll','Heusen','W');
--#
-- source: t/archive.test:541
INSERT INTO t2 VALUES (493,138006,36,'advertising','ropers','target','FAS');
--#
-- source: t/archive.test:542
INSERT INTO t2 VALUES (494,138007,36,'rubies','bombast','cited','A');
--#
-- source: t/archive.test:543
INSERT INTO t2 VALUES (495,138008,36,'southwest','difficultly','congresswoman','W');
--#
-- source: t/archive.test:544
INSERT INTO t2 VALUES (496,138009,36,'superstitious','adsorption','Katherine','');
--#
-- source: t/archive.test:545
INSERT INTO t2 VALUES (497,138102,36,'tabernacle','definiteness','titter','A');
--#
-- source: t/archive.test:546
INSERT INTO t2 VALUES (498,138103,36,'silk','cultivation','aspire','A');
--#
-- source: t/archive.test:547
INSERT INTO t2 VALUES (499,138104,36,'handsomest','heals','Mardis','');
--#
-- source: t/archive.test:548
INSERT INTO t2 VALUES (500,138105,36,'Persian','Heusen','Nadia','W');
--#
-- source: t/archive.test:549
INSERT INTO t2 VALUES (501,138201,36,'analog','target','estimating','FAS');
--#
-- source: t/archive.test:550
INSERT INTO t2 VALUES (502,138302,36,'complex','cited','stuck','A');
--#
-- source: t/archive.test:551
INSERT INTO t2 VALUES (503,138303,36,'Taoist','congresswoman','fifteenth','A');
--#
-- source: t/archive.test:552
INSERT INTO t2 VALUES (504,138304,36,'suspend','Katherine','Colombo','');
--#
-- source: t/archive.test:553
INSERT INTO t2 VALUES (505,138401,29,'relegated','titter','survey','A');
--#
-- source: t/archive.test:554
INSERT INTO t2 VALUES (506,140102,29,'awesome','aspire','staffing','');
--#
-- source: t/archive.test:555
INSERT INTO t2 VALUES (507,140103,29,'Bruxelles','Mardis','obtain','');
--#
-- source: t/archive.test:556
INSERT INTO t2 VALUES (508,140104,29,'imprecisely','Nadia','loaded','');
--#
-- source: t/archive.test:557
INSERT INTO t2 VALUES (509,140105,29,'televise','estimating','slaughtered','');
--#
-- source: t/archive.test:558
INSERT INTO t2 VALUES (510,140201,29,'braking','stuck','lights','A');
--#
-- source: t/archive.test:559
INSERT INTO t2 VALUES (511,140701,29,'true','fifteenth','circumference','');
--#
-- source: t/archive.test:560
INSERT INTO t2 VALUES (512,141501,29,'disappointing','Colombo','dull','A');
--#
-- source: t/archive.test:561
INSERT INTO t2 VALUES (513,141502,29,'navally','survey','weekly','A');
--#
-- source: t/archive.test:562
INSERT INTO t2 VALUES (514,141901,29,'circus','staffing','wetness','');
--#
-- source: t/archive.test:563
INSERT INTO t2 VALUES (515,141902,29,'beetles','obtain','visualized','');
--#
-- source: t/archive.test:564
INSERT INTO t2 VALUES (516,142101,29,'trumps','loaded','Tannenbaum','');
--#
-- source: t/archive.test:565
INSERT INTO t2 VALUES (517,142102,29,'fourscore','slaughtered','moribund','');
--#
-- source: t/archive.test:566
INSERT INTO t2 VALUES (518,142103,29,'Blackfoots','lights','demultiplex','');
--#
-- source: t/archive.test:567
INSERT INTO t2 VALUES (519,142701,29,'Grady','circumference','lockings','');
--#
-- source: t/archive.test:568
INSERT INTO t2 VALUES (520,143001,29,'quiets','dull','thugs','FAS');
--#
-- source: t/archive.test:569
INSERT INTO t2 VALUES (521,143501,29,'floundered','weekly','unnerves','');
--#
-- source: t/archive.test:570
INSERT INTO t2 VALUES (522,143502,29,'profundity','wetness','abut','');
--#
-- source: t/archive.test:571
INSERT INTO t2 VALUES (523,148001,29,'Garrisonian','visualized','Chippewa','A');
--#
-- source: t/archive.test:572
INSERT INTO t2 VALUES (524,148002,29,'Strauss','Tannenbaum','stratifications','A');
--#
-- source: t/archive.test:573
INSERT INTO t2 VALUES (525,148003,29,'cemented','moribund','signaled','');
--#
-- source: t/archive.test:574
INSERT INTO t2 VALUES (526,148004,29,'contrition','demultiplex','Italianizes','A');
--#
-- source: t/archive.test:575
INSERT INTO t2 VALUES (527,148005,29,'mutations','lockings','algorithmic','A');
--#
-- source: t/archive.test:576
INSERT INTO t2 VALUES (528,148006,29,'exhibits','thugs','paranoid','FAS');
--#
-- source: t/archive.test:577
INSERT INTO t2 VALUES (529,148007,29,'tits','unnerves','camping','A');
--#
-- source: t/archive.test:578
INSERT INTO t2 VALUES (530,148009,29,'mate','abut','signifying','A');
--#
-- source: t/archive.test:579
INSERT INTO t2 VALUES (531,148010,29,'arches','Chippewa','Patrice','W');
--#
-- source: t/archive.test:580
INSERT INTO t2 VALUES (532,148011,29,'Moll','stratifications','search','A');
--#
-- source: t/archive.test:581
INSERT INTO t2 VALUES (533,148012,29,'ropers','signaled','Angeles','A');
--#
-- source: t/archive.test:582
INSERT INTO t2 VALUES (534,148013,29,'bombast','Italianizes','semblance','');
--#
-- source: t/archive.test:583
INSERT INTO t2 VALUES (535,148023,36,'difficultly','algorithmic','taxed','');
--#
-- source: t/archive.test:584
INSERT INTO t2 VALUES (536,148015,29,'adsorption','paranoid','Beatrice','');
--#
-- source: t/archive.test:585
INSERT INTO t2 VALUES (537,148016,29,'definiteness','camping','retrace','');
--#
-- source: t/archive.test:586
INSERT INTO t2 VALUES (538,148017,29,'cultivation','signifying','lockout','');
--#
-- source: t/archive.test:587
INSERT INTO t2 VALUES (539,148018,29,'heals','Patrice','grammatic','');
--#
-- source: t/archive.test:588
INSERT INTO t2 VALUES (540,148019,29,'Heusen','search','helmsman','');
--#
-- source: t/archive.test:589
INSERT INTO t2 VALUES (541,148020,29,'target','Angeles','uniform','W');
--#
-- source: t/archive.test:590
INSERT INTO t2 VALUES (542,148021,29,'cited','semblance','hamming','');
--#
-- source: t/archive.test:591
INSERT INTO t2 VALUES (543,148022,29,'congresswoman','taxed','disobedience','');
--#
-- source: t/archive.test:592
INSERT INTO t2 VALUES (544,148101,29,'Katherine','Beatrice','captivated','A');
--#
-- source: t/archive.test:593
INSERT INTO t2 VALUES (545,148102,29,'titter','retrace','transferals','A');
--#
-- source: t/archive.test:594
INSERT INTO t2 VALUES (546,148201,29,'aspire','lockout','cartographer','A');
--#
-- source: t/archive.test:595
INSERT INTO t2 VALUES (547,148401,29,'Mardis','grammatic','aims','FAS');
--#
-- source: t/archive.test:596
INSERT INTO t2 VALUES (548,148402,29,'Nadia','helmsman','Pakistani','');
--#
-- source: t/archive.test:597
INSERT INTO t2 VALUES (549,148501,29,'estimating','uniform','burglarized','FAS');
--#
-- source: t/archive.test:598
INSERT INTO t2 VALUES (550,148502,29,'stuck','hamming','saucepans','A');
--#
-- source: t/archive.test:599
INSERT INTO t2 VALUES (551,148503,29,'fifteenth','disobedience','lacerating','A');
--#
-- source: t/archive.test:600
INSERT INTO t2 VALUES (552,148504,29,'Colombo','captivated','corny','');
--#
-- source: t/archive.test:601
INSERT INTO t2 VALUES (553,148601,29,'survey','transferals','megabytes','FAS');
--#
-- source: t/archive.test:602
INSERT INTO t2 VALUES (554,148602,29,'staffing','cartographer','chancellor','');
--#
-- source: t/archive.test:603
INSERT INTO t2 VALUES (555,150701,29,'obtain','aims','bulk','A');
--#
-- source: t/archive.test:604
INSERT INTO t2 VALUES (556,152101,29,'loaded','Pakistani','commits','A');
--#
-- source: t/archive.test:605
INSERT INTO t2 VALUES (557,152102,29,'slaughtered','burglarized','meson','W');
--#
-- source: t/archive.test:606
INSERT INTO t2 VALUES (558,155202,36,'lights','saucepans','deputies','');
--#
-- source: t/archive.test:607
INSERT INTO t2 VALUES (559,155203,29,'circumference','lacerating','northeaster','A');
--#
-- source: t/archive.test:608
INSERT INTO t2 VALUES (560,155204,29,'dull','corny','dipole','');
--#
-- source: t/archive.test:609
INSERT INTO t2 VALUES (561,155205,29,'weekly','megabytes','machining','0');
--#
-- source: t/archive.test:610
INSERT INTO t2 VALUES (562,156001,29,'wetness','chancellor','therefore','');
--#
-- source: t/archive.test:611
INSERT INTO t2 VALUES (563,156002,29,'visualized','bulk','Telefunken','');
--#
-- source: t/archive.test:612
INSERT INTO t2 VALUES (564,156102,29,'Tannenbaum','commits','salvaging','');
--#
-- source: t/archive.test:613
INSERT INTO t2 VALUES (565,156301,29,'moribund','meson','Corinthianizes','A');
--#
-- source: t/archive.test:614
INSERT INTO t2 VALUES (566,156302,29,'demultiplex','deputies','restlessly','A');
--#
-- source: t/archive.test:615
INSERT INTO t2 VALUES (567,156303,29,'lockings','northeaster','bromides','');
--#
-- source: t/archive.test:616
INSERT INTO t2 VALUES (568,156304,29,'thugs','dipole','generalized','A');
--#
-- source: t/archive.test:617
INSERT INTO t2 VALUES (569,156305,29,'unnerves','machining','mishaps','');
--#
-- source: t/archive.test:618
INSERT INTO t2 VALUES (570,156306,29,'abut','therefore','quelling','');
--#
-- source: t/archive.test:619
INSERT INTO t2 VALUES (571,156501,29,'Chippewa','Telefunken','spiritual','A');
--#
-- source: t/archive.test:620
INSERT INTO t2 VALUES (572,158001,29,'stratifications','salvaging','beguiles','FAS');
--#
-- source: t/archive.test:621
INSERT INTO t2 VALUES (573,158002,29,'signaled','Corinthianizes','Trobriand','FAS');
--#
-- source: t/archive.test:622
INSERT INTO t2 VALUES (574,158101,29,'Italianizes','restlessly','fleeing','A');
--#
-- source: t/archive.test:623
INSERT INTO t2 VALUES (575,158102,29,'algorithmic','bromides','Armour','A');
--#
-- source: t/archive.test:624
INSERT INTO t2 VALUES (576,158103,29,'paranoid','generalized','chin','A');
--#
-- source: t/archive.test:625
INSERT INTO t2 VALUES (577,158201,29,'camping','mishaps','provers','A');
--#
-- source: t/archive.test:626
INSERT INTO t2 VALUES (578,158202,29,'signifying','quelling','aeronautic','A');
--#
-- source: t/archive.test:627
INSERT INTO t2 VALUES (579,158203,29,'Patrice','spiritual','voltage','W');
--#
-- source: t/archive.test:628
INSERT INTO t2 VALUES (580,158204,29,'search','beguiles','sash','');
--#
-- source: t/archive.test:629
INSERT INTO t2 VALUES (581,158301,29,'Angeles','Trobriand','anaerobic','A');
--#
-- source: t/archive.test:630
INSERT INTO t2 VALUES (582,158302,29,'semblance','fleeing','simultaneous','A');
--#
-- source: t/archive.test:631
INSERT INTO t2 VALUES (583,158303,29,'taxed','Armour','accumulating','A');
--#
-- source: t/archive.test:632
INSERT INTO t2 VALUES (584,158304,29,'Beatrice','chin','Medusan','A');
--#
-- source: t/archive.test:633
INSERT INTO t2 VALUES (585,158305,29,'retrace','provers','shouted','A');
--#
-- source: t/archive.test:634
INSERT INTO t2 VALUES (586,158306,29,'lockout','aeronautic','freakish','');
--#
-- source: t/archive.test:635
INSERT INTO t2 VALUES (587,158501,29,'grammatic','voltage','index','FAS');
--#
-- source: t/archive.test:636
INSERT INTO t2 VALUES (588,160301,29,'helmsman','sash','commercially','');
--#
-- source: t/archive.test:637
INSERT INTO t2 VALUES (589,166101,50,'uniform','anaerobic','mistiness','A');
--#
-- source: t/archive.test:638
INSERT INTO t2 VALUES (590,166102,50,'hamming','simultaneous','endpoint','');
--#
-- source: t/archive.test:639
INSERT INTO t2 VALUES (591,168001,29,'disobedience','accumulating','straight','A');
--#
-- source: t/archive.test:640
INSERT INTO t2 VALUES (592,168002,29,'captivated','Medusan','flurried','');
--#
-- source: t/archive.test:641
INSERT INTO t2 VALUES (593,168003,29,'transferals','shouted','denotative','A');
--#
-- source: t/archive.test:642
INSERT INTO t2 VALUES (594,168101,29,'cartographer','freakish','coming','FAS');
--#
-- source: t/archive.test:643
INSERT INTO t2 VALUES (595,168102,29,'aims','index','commencements','FAS');
--#
-- source: t/archive.test:644
INSERT INTO t2 VALUES (596,168103,29,'Pakistani','commercially','gentleman','');
--#
-- source: t/archive.test:645
INSERT INTO t2 VALUES (597,168104,29,'burglarized','mistiness','gifted','');
--#
-- source: t/archive.test:646
INSERT INTO t2 VALUES (598,168202,29,'saucepans','endpoint','Shanghais','');
--#
-- source: t/archive.test:647
INSERT INTO t2 VALUES (599,168301,29,'lacerating','straight','sportswriting','A');
--#
-- source: t/archive.test:648
INSERT INTO t2 VALUES (600,168502,29,'corny','flurried','sloping','A');
--#
-- source: t/archive.test:649
INSERT INTO t2 VALUES (601,168503,29,'megabytes','denotative','navies','');
--#
-- source: t/archive.test:650
INSERT INTO t2 VALUES (602,168601,29,'chancellor','coming','leaflet','A');
--#
-- source: t/archive.test:651
INSERT INTO t2 VALUES (603,173001,40,'bulk','commencements','shooter','');
--#
-- source: t/archive.test:652
INSERT INTO t2 VALUES (604,173701,40,'commits','gentleman','Joplin','FAS');
--#
-- source: t/archive.test:653
INSERT INTO t2 VALUES (605,173702,40,'meson','gifted','babies','');
--#
-- source: t/archive.test:654
INSERT INTO t2 VALUES (606,176001,40,'deputies','Shanghais','subdivision','FAS');
--#
-- source: t/archive.test:655
INSERT INTO t2 VALUES (607,176101,40,'northeaster','sportswriting','burstiness','W');
--#
-- source: t/archive.test:656
INSERT INTO t2 VALUES (608,176201,40,'dipole','sloping','belted','FAS');
--#
-- source: t/archive.test:657
INSERT INTO t2 VALUES (609,176401,40,'machining','navies','assails','FAS');
--#
-- source: t/archive.test:658
INSERT INTO t2 VALUES (610,176501,40,'therefore','leaflet','admiring','W');
--#
-- source: t/archive.test:659
INSERT INTO t2 VALUES (611,176601,40,'Telefunken','shooter','swaying','0');
--#
-- source: t/archive.test:660
INSERT INTO t2 VALUES (612,176602,40,'salvaging','Joplin','Goldstine','FAS');
--#
-- source: t/archive.test:661
INSERT INTO t2 VALUES (613,176603,40,'Corinthianizes','babies','fitting','');
--#
-- source: t/archive.test:662
INSERT INTO t2 VALUES (614,178001,40,'restlessly','subdivision','Norwalk','W');
--#
-- source: t/archive.test:663
INSERT INTO t2 VALUES (615,178002,40,'bromides','burstiness','weakening','W');
--#
-- source: t/archive.test:664
INSERT INTO t2 VALUES (616,178003,40,'generalized','belted','analogy','FAS');
--#
-- source: t/archive.test:665
INSERT INTO t2 VALUES (617,178004,40,'mishaps','assails','deludes','');
--#
-- source: t/archive.test:666
INSERT INTO t2 VALUES (618,178005,40,'quelling','admiring','cokes','');
--#
-- source: t/archive.test:667
INSERT INTO t2 VALUES (619,178006,40,'spiritual','swaying','Clayton','');
--#
-- source: t/archive.test:668
INSERT INTO t2 VALUES (620,178007,40,'beguiles','Goldstine','exhausts','');
--#
-- source: t/archive.test:669
INSERT INTO t2 VALUES (621,178008,40,'Trobriand','fitting','causality','');
--#
-- source: t/archive.test:670
INSERT INTO t2 VALUES (622,178101,40,'fleeing','Norwalk','sating','FAS');
--#
-- source: t/archive.test:671
INSERT INTO t2 VALUES (623,178102,40,'Armour','weakening','icon','');
--#
-- source: t/archive.test:672
INSERT INTO t2 VALUES (624,178103,40,'chin','analogy','throttles','');
--#
-- source: t/archive.test:673
INSERT INTO t2 VALUES (625,178201,40,'provers','deludes','communicants','FAS');
--#
-- source: t/archive.test:674
INSERT INTO t2 VALUES (626,178202,40,'aeronautic','cokes','dehydrate','FAS');
--#
-- source: t/archive.test:675
INSERT INTO t2 VALUES (627,178301,40,'voltage','Clayton','priceless','FAS');
--#
-- source: t/archive.test:676
INSERT INTO t2 VALUES (628,178302,40,'sash','exhausts','publicly','');
--#
-- source: t/archive.test:677
INSERT INTO t2 VALUES (629,178401,40,'anaerobic','causality','incidentals','FAS');
--#
-- source: t/archive.test:678
INSERT INTO t2 VALUES (630,178402,40,'simultaneous','sating','commonplace','');
--#
-- source: t/archive.test:679
INSERT INTO t2 VALUES (631,178403,40,'accumulating','icon','mumbles','');
--#
-- source: t/archive.test:680
INSERT INTO t2 VALUES (632,178404,40,'Medusan','throttles','furthermore','W');
--#
-- source: t/archive.test:681
INSERT INTO t2 VALUES (633,178501,40,'shouted','communicants','cautioned','W');
--#
-- source: t/archive.test:682
INSERT INTO t2 VALUES (634,186002,37,'freakish','dehydrate','parametrized','A');
--#
-- source: t/archive.test:683
INSERT INTO t2 VALUES (635,186102,37,'index','priceless','registration','A');
--#
-- source: t/archive.test:684
INSERT INTO t2 VALUES (636,186201,40,'commercially','publicly','sadly','FAS');
--#
-- source: t/archive.test:685
INSERT INTO t2 VALUES (637,186202,40,'mistiness','incidentals','positioning','');
--#
-- source: t/archive.test:686
INSERT INTO t2 VALUES (638,186203,40,'endpoint','commonplace','babysitting','');
--#
-- source: t/archive.test:687
INSERT INTO t2 VALUES (639,186302,37,'straight','mumbles','eternal','A');
--#
-- source: t/archive.test:688
INSERT INTO t2 VALUES (640,188007,37,'flurried','furthermore','hoarder','');
--#
-- source: t/archive.test:689
INSERT INTO t2 VALUES (641,188008,37,'denotative','cautioned','congregates','');
--#
-- source: t/archive.test:690
INSERT INTO t2 VALUES (642,188009,37,'coming','parametrized','rains','');
--#
-- source: t/archive.test:691
INSERT INTO t2 VALUES (643,188010,37,'commencements','registration','workers','W');
--#
-- source: t/archive.test:692
INSERT INTO t2 VALUES (644,188011,37,'gentleman','sadly','sags','A');
--#
-- source: t/archive.test:693
INSERT INTO t2 VALUES (645,188012,37,'gifted','positioning','unplug','W');
--#
-- source: t/archive.test:694
INSERT INTO t2 VALUES (646,188013,37,'Shanghais','babysitting','garage','A');
--#
-- source: t/archive.test:695
INSERT INTO t2 VALUES (647,188014,37,'sportswriting','eternal','boulder','A');
--#
-- source: t/archive.test:696
INSERT INTO t2 VALUES (648,188015,37,'sloping','hoarder','hollowly','A');
--#
-- source: t/archive.test:697
INSERT INTO t2 VALUES (649,188016,37,'navies','congregates','specifics','');
--#
-- source: t/archive.test:698
INSERT INTO t2 VALUES (650,188017,37,'leaflet','rains','Teresa','');
--#
-- source: t/archive.test:699
INSERT INTO t2 VALUES (651,188102,37,'shooter','workers','Winsett','');
--#
-- source: t/archive.test:700
INSERT INTO t2 VALUES (652,188103,37,'Joplin','sags','convenient','A');
--#
-- source: t/archive.test:701
INSERT INTO t2 VALUES (653,188202,37,'babies','unplug','buckboards','FAS');
--#
-- source: t/archive.test:702
INSERT INTO t2 VALUES (654,188301,40,'subdivision','garage','amenities','');
--#
-- source: t/archive.test:703
INSERT INTO t2 VALUES (655,188302,40,'burstiness','boulder','resplendent','FAS');
--#
-- source: t/archive.test:704
INSERT INTO t2 VALUES (656,188303,40,'belted','hollowly','priding','FAS');
--#
-- source: t/archive.test:705
INSERT INTO t2 VALUES (657,188401,37,'assails','specifics','configurations','');
--#
-- source: t/archive.test:706
INSERT INTO t2 VALUES (658,188402,37,'admiring','Teresa','untidiness','A');
--#
-- source: t/archive.test:707
INSERT INTO t2 VALUES (659,188503,37,'swaying','Winsett','Brice','W');
--#
-- source: t/archive.test:708
INSERT INTO t2 VALUES (660,188504,37,'Goldstine','convenient','sews','FAS');
--#
-- source: t/archive.test:709
INSERT INTO t2 VALUES (661,188505,37,'fitting','buckboards','participated','');
--#
-- source: t/archive.test:710
INSERT INTO t2 VALUES (662,190701,37,'Norwalk','amenities','Simon','FAS');
--#
-- source: t/archive.test:711
INSERT INTO t2 VALUES (663,190703,50,'weakening','resplendent','certificates','');
--#
-- source: t/archive.test:712
INSERT INTO t2 VALUES (664,191701,37,'analogy','priding','Fitzpatrick','');
--#
-- source: t/archive.test:713
INSERT INTO t2 VALUES (665,191702,37,'deludes','configurations','Evanston','A');
--#
-- source: t/archive.test:714
INSERT INTO t2 VALUES (666,191703,37,'cokes','untidiness','misted','');
--#
-- source: t/archive.test:715
INSERT INTO t2 VALUES (667,196001,37,'Clayton','Brice','textures','A');
--#
-- source: t/archive.test:716
INSERT INTO t2 VALUES (668,196002,37,'exhausts','sews','save','');
--#
-- source: t/archive.test:717
INSERT INTO t2 VALUES (669,196003,37,'causality','participated','count','');
--#
-- source: t/archive.test:718
INSERT INTO t2 VALUES (670,196101,37,'sating','Simon','rightful','A');
--#
-- source: t/archive.test:719
INSERT INTO t2 VALUES (671,196103,37,'icon','certificates','chaperone','');
--#
-- source: t/archive.test:720
INSERT INTO t2 VALUES (672,196104,37,'throttles','Fitzpatrick','Lizzy','A');
--#
-- source: t/archive.test:721
INSERT INTO t2 VALUES (673,196201,37,'communicants','Evanston','clenched','A');
--#
-- source: t/archive.test:722
INSERT INTO t2 VALUES (674,196202,37,'dehydrate','misted','effortlessly','');
--#
-- source: t/archive.test:723
INSERT INTO t2 VALUES (675,196203,37,'priceless','textures','accessed','');
--#
-- source: t/archive.test:724
INSERT INTO t2 VALUES (676,198001,37,'publicly','save','beaters','A');
--#
-- source: t/archive.test:725
INSERT INTO t2 VALUES (677,198003,37,'incidentals','count','Hornblower','FAS');
--#
-- source: t/archive.test:726
INSERT INTO t2 VALUES (678,198004,37,'commonplace','rightful','vests','A');
--#
-- source: t/archive.test:727
INSERT INTO t2 VALUES (679,198005,37,'mumbles','chaperone','indulgences','FAS');
--#
-- source: t/archive.test:728
INSERT INTO t2 VALUES (680,198006,37,'furthermore','Lizzy','infallibly','A');
--#
-- source: t/archive.test:729
INSERT INTO t2 VALUES (681,198007,37,'cautioned','clenched','unwilling','FAS');
--#
-- source: t/archive.test:730
INSERT INTO t2 VALUES (682,198008,37,'parametrized','effortlessly','excrete','FAS');
--#
-- source: t/archive.test:731
INSERT INTO t2 VALUES (683,198009,37,'registration','accessed','spools','A');
--#
-- source: t/archive.test:732
INSERT INTO t2 VALUES (684,198010,37,'sadly','beaters','crunches','FAS');
--#
-- source: t/archive.test:733
INSERT INTO t2 VALUES (685,198011,37,'positioning','Hornblower','overestimating','FAS');
--#
-- source: t/archive.test:734
INSERT INTO t2 VALUES (686,198012,37,'babysitting','vests','ineffective','');
--#
-- source: t/archive.test:735
INSERT INTO t2 VALUES (687,198013,37,'eternal','indulgences','humiliation','A');
--#
-- source: t/archive.test:736
INSERT INTO t2 VALUES (688,198014,37,'hoarder','infallibly','sophomore','');
--#
-- source: t/archive.test:737
INSERT INTO t2 VALUES (689,198015,37,'congregates','unwilling','star','');
--#
-- source: t/archive.test:738
INSERT INTO t2 VALUES (690,198017,37,'rains','excrete','rifles','');
--#
-- source: t/archive.test:739
INSERT INTO t2 VALUES (691,198018,37,'workers','spools','dialysis','');
--#
-- source: t/archive.test:740
INSERT INTO t2 VALUES (692,198019,37,'sags','crunches','arriving','');
--#
-- source: t/archive.test:741
INSERT INTO t2 VALUES (693,198020,37,'unplug','overestimating','indulge','');
--#
-- source: t/archive.test:742
INSERT INTO t2 VALUES (694,198021,37,'garage','ineffective','clockers','');
--#
-- source: t/archive.test:743
INSERT INTO t2 VALUES (695,198022,37,'boulder','humiliation','languages','');
--#
-- source: t/archive.test:744
INSERT INTO t2 VALUES (696,198023,50,'hollowly','sophomore','Antarctica','A');
--#
-- source: t/archive.test:745
INSERT INTO t2 VALUES (697,198024,37,'specifics','star','percentage','');
--#
-- source: t/archive.test:746
INSERT INTO t2 VALUES (698,198101,37,'Teresa','rifles','ceiling','A');
--#
-- source: t/archive.test:747
INSERT INTO t2 VALUES (699,198103,37,'Winsett','dialysis','specification','');
--#
-- source: t/archive.test:748
INSERT INTO t2 VALUES (700,198105,37,'convenient','arriving','regimented','A');
--#
-- source: t/archive.test:749
INSERT INTO t2 VALUES (701,198106,37,'buckboards','indulge','ciphers','');
--#
-- source: t/archive.test:750
INSERT INTO t2 VALUES (702,198201,37,'amenities','clockers','pictures','A');
--#
-- source: t/archive.test:751
INSERT INTO t2 VALUES (703,198204,37,'resplendent','languages','serpents','A');
--#
-- source: t/archive.test:752
INSERT INTO t2 VALUES (704,198301,53,'priding','Antarctica','allot','A');
--#
-- source: t/archive.test:753
INSERT INTO t2 VALUES (705,198302,53,'configurations','percentage','realized','A');
--#
-- source: t/archive.test:754
INSERT INTO t2 VALUES (706,198303,53,'untidiness','ceiling','mayoral','A');
--#
-- source: t/archive.test:755
INSERT INTO t2 VALUES (707,198304,53,'Brice','specification','opaquely','A');
--#
-- source: t/archive.test:756
INSERT INTO t2 VALUES (708,198401,37,'sews','regimented','hostess','FAS');
--#
-- source: t/archive.test:757
INSERT INTO t2 VALUES (709,198402,37,'participated','ciphers','fiftieth','');
--#
-- source: t/archive.test:758
INSERT INTO t2 VALUES (710,198403,37,'Simon','pictures','incorrectly','');
--#
-- source: t/archive.test:759
INSERT INTO t2 VALUES (711,202101,37,'certificates','serpents','decomposition','FAS');
--#
-- source: t/archive.test:760
INSERT INTO t2 VALUES (712,202301,37,'Fitzpatrick','allot','stranglings','');
--#
-- source: t/archive.test:761
INSERT INTO t2 VALUES (713,202302,37,'Evanston','realized','mixture','FAS');
--#
-- source: t/archive.test:762
INSERT INTO t2 VALUES (714,202303,37,'misted','mayoral','electroencephalography','FAS');
--#
-- source: t/archive.test:763
INSERT INTO t2 VALUES (715,202304,37,'textures','opaquely','similarities','FAS');
--#
-- source: t/archive.test:764
INSERT INTO t2 VALUES (716,202305,37,'save','hostess','charges','W');
--#
-- source: t/archive.test:765
INSERT INTO t2 VALUES (717,202601,37,'count','fiftieth','freest','FAS');
--#
-- source: t/archive.test:766
INSERT INTO t2 VALUES (718,202602,37,'rightful','incorrectly','Greenberg','FAS');
--#
-- source: t/archive.test:767
INSERT INTO t2 VALUES (719,202605,37,'chaperone','decomposition','tinting','');
--#
-- source: t/archive.test:768
INSERT INTO t2 VALUES (720,202606,37,'Lizzy','stranglings','expelled','W');
--#
-- source: t/archive.test:769
INSERT INTO t2 VALUES (721,202607,37,'clenched','mixture','warm','');
--#
-- source: t/archive.test:770
INSERT INTO t2 VALUES (722,202901,37,'effortlessly','electroencephalography','smoothed','');
--#
-- source: t/archive.test:771
INSERT INTO t2 VALUES (723,202902,37,'accessed','similarities','deductions','FAS');
--#
-- source: t/archive.test:772
INSERT INTO t2 VALUES (724,202903,37,'beaters','charges','Romano','W');
--#
-- source: t/archive.test:773
INSERT INTO t2 VALUES (725,202904,37,'Hornblower','freest','bitterroot','');
--#
-- source: t/archive.test:774
INSERT INTO t2 VALUES (726,202907,37,'vests','Greenberg','corset','');
--#
-- source: t/archive.test:775
INSERT INTO t2 VALUES (727,202908,37,'indulgences','tinting','securing','');
--#
-- source: t/archive.test:776
INSERT INTO t2 VALUES (728,203101,37,'infallibly','expelled','environing','FAS');
--#
-- source: t/archive.test:777
INSERT INTO t2 VALUES (729,203103,37,'unwilling','warm','cute','');
--#
-- source: t/archive.test:778
INSERT INTO t2 VALUES (730,203104,37,'excrete','smoothed','Crays','');
--#
-- source: t/archive.test:779
INSERT INTO t2 VALUES (731,203105,37,'spools','deductions','heiress','FAS');
--#
-- source: t/archive.test:780
INSERT INTO t2 VALUES (732,203401,37,'crunches','Romano','inform','FAS');
--#
-- source: t/archive.test:781
INSERT INTO t2 VALUES (733,203402,37,'overestimating','bitterroot','avenge','');
--#
-- source: t/archive.test:782
INSERT INTO t2 VALUES (734,203404,37,'ineffective','corset','universals','');
--#
-- source: t/archive.test:783
INSERT INTO t2 VALUES (735,203901,37,'humiliation','securing','Kinsey','W');
--#
-- source: t/archive.test:784
INSERT INTO t2 VALUES (736,203902,37,'sophomore','environing','ravines','FAS');
--#
-- source: t/archive.test:785
INSERT INTO t2 VALUES (737,203903,37,'star','cute','bestseller','');
--#
-- source: t/archive.test:786
INSERT INTO t2 VALUES (738,203906,37,'rifles','Crays','equilibrium','');
--#
-- source: t/archive.test:787
INSERT INTO t2 VALUES (739,203907,37,'dialysis','heiress','extents','0');
--#
-- source: t/archive.test:788
INSERT INTO t2 VALUES (740,203908,37,'arriving','inform','relatively','');
--#
-- source: t/archive.test:789
INSERT INTO t2 VALUES (741,203909,37,'indulge','avenge','pressure','FAS');
--#
-- source: t/archive.test:790
INSERT INTO t2 VALUES (742,206101,37,'clockers','universals','critiques','FAS');
--#
-- source: t/archive.test:791
INSERT INTO t2 VALUES (743,206201,37,'languages','Kinsey','befouled','');
--#
-- source: t/archive.test:792
INSERT INTO t2 VALUES (744,206202,37,'Antarctica','ravines','rightfully','FAS');
--#
-- source: t/archive.test:793
INSERT INTO t2 VALUES (745,206203,37,'percentage','bestseller','mechanizing','FAS');
--#
-- source: t/archive.test:794
INSERT INTO t2 VALUES (746,206206,37,'ceiling','equilibrium','Latinizes','');
--#
-- source: t/archive.test:795
INSERT INTO t2 VALUES (747,206207,37,'specification','extents','timesharing','');
--#
-- source: t/archive.test:796
INSERT INTO t2 VALUES (748,206208,37,'regimented','relatively','Aden','');
--#
-- source: t/archive.test:797
INSERT INTO t2 VALUES (749,208001,37,'ciphers','pressure','embassies','');
--#
-- source: t/archive.test:798
INSERT INTO t2 VALUES (750,208002,37,'pictures','critiques','males','FAS');
--#
-- source: t/archive.test:799
INSERT INTO t2 VALUES (751,208003,37,'serpents','befouled','shapelessly','FAS');
--#
-- source: t/archive.test:800
INSERT INTO t2 VALUES (752,208004,37,'allot','rightfully','genres','FAS');
--#
-- source: t/archive.test:801
INSERT INTO t2 VALUES (753,208008,37,'realized','mechanizing','mastering','');
--#
-- source: t/archive.test:802
INSERT INTO t2 VALUES (754,208009,37,'mayoral','Latinizes','Newtonian','');
--#
-- source: t/archive.test:803
INSERT INTO t2 VALUES (755,208010,37,'opaquely','timesharing','finishers','FAS');
--#
-- source: t/archive.test:804
INSERT INTO t2 VALUES (756,208011,37,'hostess','Aden','abates','');
--#
-- source: t/archive.test:805
INSERT INTO t2 VALUES (757,208101,37,'fiftieth','embassies','teem','');
--#
-- source: t/archive.test:806
INSERT INTO t2 VALUES (758,208102,37,'incorrectly','males','kiting','FAS');
--#
-- source: t/archive.test:807
INSERT INTO t2 VALUES (759,208103,37,'decomposition','shapelessly','stodgy','FAS');
--#
-- source: t/archive.test:808
INSERT INTO t2 VALUES (760,208104,37,'stranglings','genres','scalps','FAS');
--#
-- source: t/archive.test:809
INSERT INTO t2 VALUES (761,208105,37,'mixture','mastering','feed','FAS');
--#
-- source: t/archive.test:810
INSERT INTO t2 VALUES (762,208110,37,'electroencephalography','Newtonian','guitars','');
--#
-- source: t/archive.test:811
INSERT INTO t2 VALUES (763,208111,37,'similarities','finishers','airships','');
--#
-- source: t/archive.test:812
INSERT INTO t2 VALUES (764,208112,37,'charges','abates','store','');
--#
-- source: t/archive.test:813
INSERT INTO t2 VALUES (765,208113,37,'freest','teem','denounces','');
--#
-- source: t/archive.test:814
INSERT INTO t2 VALUES (766,208201,37,'Greenberg','kiting','Pyle','FAS');
--#
-- source: t/archive.test:815
INSERT INTO t2 VALUES (767,208203,37,'tinting','stodgy','Saxony','');
--#
-- source: t/archive.test:816
INSERT INTO t2 VALUES (768,208301,37,'expelled','scalps','serializations','FAS');
--#
-- source: t/archive.test:817
INSERT INTO t2 VALUES (769,208302,37,'warm','feed','Peruvian','FAS');
--#
-- source: t/archive.test:818
INSERT INTO t2 VALUES (770,208305,37,'smoothed','guitars','taxonomically','FAS');
--#
-- source: t/archive.test:819
INSERT INTO t2 VALUES (771,208401,37,'deductions','airships','kingdom','A');
--#
-- source: t/archive.test:820
INSERT INTO t2 VALUES (772,208402,37,'Romano','store','stint','A');
--#
-- source: t/archive.test:821
INSERT INTO t2 VALUES (773,208403,37,'bitterroot','denounces','Sault','A');
--#
-- source: t/archive.test:822
INSERT INTO t2 VALUES (774,208404,37,'corset','Pyle','faithful','');
--#
-- source: t/archive.test:823
INSERT INTO t2 VALUES (775,208501,37,'securing','Saxony','Ganymede','FAS');
--#
-- source: t/archive.test:824
INSERT INTO t2 VALUES (776,208502,37,'environing','serializations','tidiness','FAS');
--#
-- source: t/archive.test:825
INSERT INTO t2 VALUES (777,208503,37,'cute','Peruvian','gainful','FAS');
--#
-- source: t/archive.test:826
INSERT INTO t2 VALUES (778,208504,37,'Crays','taxonomically','contrary','FAS');
--#
-- source: t/archive.test:827
INSERT INTO t2 VALUES (779,208505,37,'heiress','kingdom','Tipperary','FAS');
--#
-- source: t/archive.test:828
INSERT INTO t2 VALUES (780,210101,37,'inform','stint','tropics','W');
--#
-- source: t/archive.test:829
INSERT INTO t2 VALUES (781,210102,37,'avenge','Sault','theorizers','');
--#
-- source: t/archive.test:830
INSERT INTO t2 VALUES (782,210103,37,'universals','faithful','renew','0');
--#
-- source: t/archive.test:831
INSERT INTO t2 VALUES (783,210104,37,'Kinsey','Ganymede','already','');
--#
-- source: t/archive.test:832
INSERT INTO t2 VALUES (784,210105,37,'ravines','tidiness','terminal','');
--#
-- source: t/archive.test:833
INSERT INTO t2 VALUES (785,210106,37,'bestseller','gainful','Hegelian','');
--#
-- source: t/archive.test:834
INSERT INTO t2 VALUES (786,210107,37,'equilibrium','contrary','hypothesizer','');
--#
-- source: t/archive.test:835
INSERT INTO t2 VALUES (787,210401,37,'extents','Tipperary','warningly','FAS');
--#
-- source: t/archive.test:836
INSERT INTO t2 VALUES (788,213201,37,'relatively','tropics','journalizing','FAS');
--#
-- source: t/archive.test:837
INSERT INTO t2 VALUES (789,213203,37,'pressure','theorizers','nested','');
--#
-- source: t/archive.test:838
INSERT INTO t2 VALUES (790,213204,37,'critiques','renew','Lars','');
--#
-- source: t/archive.test:839
INSERT INTO t2 VALUES (791,213205,37,'befouled','already','saplings','');
--#
-- source: t/archive.test:840
INSERT INTO t2 VALUES (792,213206,37,'rightfully','terminal','foothill','');
--#
-- source: t/archive.test:841
INSERT INTO t2 VALUES (793,213207,37,'mechanizing','Hegelian','labeled','');
--#
-- source: t/archive.test:842
INSERT INTO t2 VALUES (794,216101,37,'Latinizes','hypothesizer','imperiously','FAS');
--#
-- source: t/archive.test:843
INSERT INTO t2 VALUES (795,216103,37,'timesharing','warningly','reporters','FAS');
--#
-- source: t/archive.test:844
INSERT INTO t2 VALUES (796,218001,37,'Aden','journalizing','furnishings','FAS');
--#
-- source: t/archive.test:845
INSERT INTO t2 VALUES (797,218002,37,'embassies','nested','precipitable','FAS');
--#
-- source: t/archive.test:846
INSERT INTO t2 VALUES (798,218003,37,'males','Lars','discounts','FAS');
--#
-- source: t/archive.test:847
INSERT INTO t2 VALUES (799,218004,37,'shapelessly','saplings','excises','FAS');
--#
-- source: t/archive.test:848
INSERT INTO t2 VALUES (800,143503,50,'genres','foothill','Stalin','');
--#
-- source: t/archive.test:849
INSERT INTO t2 VALUES (801,218006,37,'mastering','labeled','despot','FAS');
--#
-- source: t/archive.test:850
INSERT INTO t2 VALUES (802,218007,37,'Newtonian','imperiously','ripeness','FAS');
--#
-- source: t/archive.test:851
INSERT INTO t2 VALUES (803,218008,37,'finishers','reporters','Arabia','');
--#
-- source: t/archive.test:852
INSERT INTO t2 VALUES (804,218009,37,'abates','furnishings','unruly','');
--#
-- source: t/archive.test:853
INSERT INTO t2 VALUES (805,218010,37,'teem','precipitable','mournfulness','');
--#
-- source: t/archive.test:854
INSERT INTO t2 VALUES (806,218011,37,'kiting','discounts','boom','FAS');
--#
-- source: t/archive.test:855
INSERT INTO t2 VALUES (807,218020,37,'stodgy','excises','slaughter','A');
--#
-- source: t/archive.test:856
INSERT INTO t2 VALUES (808,218021,50,'scalps','Stalin','Sabine','');
--#
-- source: t/archive.test:857
INSERT INTO t2 VALUES (809,218022,37,'feed','despot','handy','FAS');
--#
-- source: t/archive.test:858
INSERT INTO t2 VALUES (810,218023,37,'guitars','ripeness','rural','');
--#
-- source: t/archive.test:859
INSERT INTO t2 VALUES (811,218024,37,'airships','Arabia','organizer','');
--#
-- source: t/archive.test:860
INSERT INTO t2 VALUES (812,218101,37,'store','unruly','shipyard','FAS');
--#
-- source: t/archive.test:861
INSERT INTO t2 VALUES (813,218102,37,'denounces','mournfulness','civics','FAS');
--#
-- source: t/archive.test:862
INSERT INTO t2 VALUES (814,218103,37,'Pyle','boom','inaccuracy','FAS');
--#
-- source: t/archive.test:863
INSERT INTO t2 VALUES (815,218201,37,'Saxony','slaughter','rules','FAS');
--#
-- source: t/archive.test:864
INSERT INTO t2 VALUES (816,218202,37,'serializations','Sabine','juveniles','FAS');
--#
-- source: t/archive.test:865
INSERT INTO t2 VALUES (817,218203,37,'Peruvian','handy','comprised','W');
--#
-- source: t/archive.test:866
INSERT INTO t2 VALUES (818,218204,37,'taxonomically','rural','investigations','');
--#
-- source: t/archive.test:867
INSERT INTO t2 VALUES (819,218205,37,'kingdom','organizer','stabilizes','A');
--#
-- source: t/archive.test:868
INSERT INTO t2 VALUES (820,218301,37,'stint','shipyard','seminaries','FAS');
--#
-- source: t/archive.test:869
INSERT INTO t2 VALUES (821,218302,37,'Sault','civics','Hunter','A');
--#
-- source: t/archive.test:870
INSERT INTO t2 VALUES (822,218401,37,'faithful','inaccuracy','sporty','FAS');
