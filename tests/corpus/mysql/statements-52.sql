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
-- source: suite/parts/t/partition_remove.test:82
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:93
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:104
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:115
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_remove.test:126
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY HASH(c1);
--#
-- source: suite/parts/t/partition_reorg_divide.test:9
ALTER TABLE t1 REORGANIZE PARTITION p0 INTO (
    PARTITION s0 VALUES LESS THAN (3),
    PARTITION s1 VALUES LESS THAN (7));
--#
-- source: suite/parts/t/partition_reorg_divide.test:13
ALTER TABLE t1 REORGANIZE PARTITION p0 INTO (
    PARTITION s0 VALUES LESS THAN (3),
    PARTITION s1 VALUES LESS THAN (11));
--#
-- source: suite/parts/t/partition_reorg_divide.test:16
ALTER TABLE t1 REORGANIZE PARTITION p0 INTO (
    PARTITION s0 VALUES LESS THAN (3),
    PARTITION s1 VALUES LESS THAN (10));
--#
-- source: suite/parts/t/partition_reorg_divide.test:23
ALTER TABLE t1 DROP PARTITION s2;
--#
-- source: suite/parts/t/partition_reorg_divide.test:24
ALTER TABLE t1 DROP PARTITION s1;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:16
ALTER TABLE t1 COALESCE PARTITION 18;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:129
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:150
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:171
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:192
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:213
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:234
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:253
CREATE TABLE t1 (c1 TINYINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:274
CREATE TABLE t1 (c1 SMALLINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:295
CREATE TABLE t1 (c1 MEDIUMINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:316
CREATE TABLE t1 (c1 INT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:337
CREATE TABLE t1 (c1 INTEGER NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_hash_key.test:358
CREATE TABLE t1 (c1 BIGINT NOT NULL, c2 CHAR(5)) PARTITION BY LINEAR KEY(c1) PARTITIONS 10;
--#
-- source: suite/parts/t/partition_reorg_merge.test:9
ALTER TABLE t1 REORGANIZE PARTITION p1,p2 INTO (
    PARTITION m0 VALUES LESS THAN (29));
--#
-- source: suite/parts/t/partition_reorg_merge.test:12
ALTER TABLE t1 REORGANIZE PARTITION p1,p2 INTO (
    PARTITION m0 VALUES LESS THAN (31));
--#
-- source: suite/parts/t/partition_reorg_merge.test:14
ALTER TABLE t1 REORGANIZE PARTITION p1,p2 INTO (
    PARTITION m0 VALUES LESS THAN (30));
--#
-- source: suite/parts/t/partition_reorg_merge.test:20
ALTER TABLE t1 DROP PARTITION m1;
--#
-- source: suite/parts/t/partition_reorg_merge.test:21
ALTER TABLE t1 DROP PARTITION m0;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:27
id INT NOT NULL,
    store_name VARCHAR(30),
    parts VARCHAR(30),
    store_id INT
) engine InnoDB
PARTITION BY RANGE(store_id) SUBPARTITION BY HASH(store_id)
(
  PARTITION northeast VALUES LESS THAN (50)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_northeast'
    (SUBPARTITION ne0, SUBPARTITION ne1),
  PARTITION southwest VALUES LESS THAN (100)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_southwest'
    (SUBPARTITION sw2, SUBPARTITION sw3)
);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:41
INSERT INTO emp values(1,'Oracle','NUT',10);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:42
INSERT INTO emp values(2,'SAP','BOLT',40);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:43
INSERT INTO emp values(3,'IBM','NAIL',60);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:44
INSERT INTO emp values(4,'SUN','SCREW',90);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:45
SELECT * FROM emp;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:48
SHOW CREATE TABLE emp;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:67
(
  PARTITION east VALUES LESS THAN (25)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_east'
    (SUBPARTITION e0, SUBPARTITION e1),
  PARTITION north VALUES LESS THAN (50)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_north'
    (SUBPARTITION n0, SUBPARTITION n1)
);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:78
(
  PARTITION west VALUES LESS THAN (75)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_west'
    (SUBPARTITION w0, SUBPARTITION w1),
  PARTITION south VALUES LESS THAN (100)
    DATA DIRECTORY = '$MYSQL_TMP_DIR/alt_dir_south'
    (SUBPARTITION s0, SUBPARTITION s1)
);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:113
DROP TABLE emp;
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:150
ALTER TABLE t1 REORGANIZE PARTITION p0 INTO
(PARTITION p0 VALUES LESS THAN (10),
 PARTITION p10 VALUES LESS THAN MAXVALUE);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:191
INSERT INTO tsp VALUES(1, 'one'), (5, 'five'), (15, 'fifteen'), (30, 'thirty'), (40, 'forty'), (61, 'sixty one'), (75, 'seventy five'), (79, 'seventy nine'), (81, 'eighty one'), (83, 'eighty three'), (99, 'ninety nine');
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:193
SELECT * FROM tsp PARTITION(p2);
--#
-- source: suite/parts/t/partition_reorganize_innodb.test:210
SELECT * FROM tsp PARTITION(p20);
--#
-- source: suite/parts/t/partition_repair.test:17
ALTER TABLE t1 REPAIR PARTITION p1,p2;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:21
insert into t1 select date_add('2014-01-01', interval (A.a+10*B.a) day),123456, repeat('raw-data', 5)
	       from t2 A, t2 B, t2 C;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:24
insert into t1 select date_add('2015-01-01', interval (A.a+10*B.a) day), 123456,repeat('raw-data', 5)
		from t2 A, t2 B, t2 C;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:27
set @cnt=1;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:28
select * from t1 force index(date_col) where
   col1 + 10000000 > (@cnt:=@cnt+1) and date_col >= date('2014-04-01') AND date_col < date('2014-04-01' + interval 1 day)
   ORDER BY date_col DESC;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:32
select @cnt;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:37
delete from t1 where date_col>='2015-01-01' and date_col<='2016-01-06' limit 500;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:42
select * from t1 force index(date_col) where
   col1 + 10000000 > (@cnt:=@cnt+1) and date_col >= date('2014-04-06') AND date_col < date('2015-02-10' + interval 1 day)
ORDER BY date_col DESC;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:65
insert into t1 values (123456,@cnt);
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:67
set @cnt = @cnt + 1;
--#
-- source: suite/parts/t/partition_reverse_scan_icp.test:70
select * from t1 where (f2>1000 and f2 <1002) or ( f2> 3000 and f2 < 3003) or (f2> 10001 and f2 < 10004) order by f2 desc;
--#
-- source: suite/parts/t/partition_special_innodb.test:49
CREATE TABLE t1 (
  a INT AUTO_INCREMENT,
  b VARCHAR(255),
  PRIMARY KEY (a))
ENGINE = InnoDB
PARTITION BY HASH (a)
PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:61
SET autocommit=OFF;
--#
-- source: suite/parts/t/partition_special_innodb.test:63
INSERT INTO t1 VALUES (NULL, 'first row t2');
--#
-- source: suite/parts/t/partition_special_innodb.test:69
ALTER TABLE t1 AUTO_INCREMENT = 10;
--#
-- source: suite/parts/t/partition_special_innodb.test:80
CREATE TABLE t1 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:82
INSERT INTO t1 VALUES (2, 2), (3, 3), (4, 4), (5, 5);
--#
-- source: suite/parts/t/partition_special_innodb.test:85
SET lock_wait_timeout = 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:101
INSERT INTO t1 VALUES (NULL, 6), (NULL, 7), (10, 10), (11, 11);
--#
-- source: suite/parts/t/partition_special_innodb.test:103
UPDATE t1 SET i = 5 WHERE f = 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:105
DELETE FROM t1 WHERE i = 10;
--#
-- source: suite/parts/t/partition_special_innodb.test:135
CREATE TABLE t2 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:165
CREATE TABLE t3 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 2;
--#
-- source: suite/parts/t/partition_special_innodb.test:219
INSERT INTO t1 VALUES (3, 3), (4, 4);
--#
-- source: suite/parts/t/partition_special_innodb.test:232
INSERT INTO t1 VALUES (NULL, 1), (NULL, 2), (10, 10), (11, 11);
--#
-- source: suite/parts/t/partition_special_innodb.test:258
CREATE TABLE t1 ( i INT NOT NULL AUTO_INCREMENT PRIMARY KEY, f INT )
        ENGINE = InnoDB PARTITION BY HASH(i) PARTITIONS 3;
--#
-- source: suite/parts/t/rpl_partition.test:10
set @old_global_binlog_format=  @@global.binlog_format;
--#
-- source: suite/parts/t/rpl_partition.test:11
set @old_session_binlog_format=  @@session.binlog_format;
--#
-- source: suite/parts/t/rpl_partition.test:13
SET SESSION binlog_format = 'ROW';
--#
-- source: suite/parts/t/rpl_partition.test:14
select @@global.binlog_format, @@session.binlog_format;
--#
-- source: suite/perfschema/t/all_tests.test:31
create table t1 (test_name text);
--#
-- source: suite/perfschema/t/all_tests.test:32
create table t2 (test_name text);
--#
-- source: suite/perfschema/t/all_tests.test:36
insert into t2 select concat('ddl_', table_name, '.test') from information_schema.tables
  where table_schema='performance_schema';
--#
-- source: suite/perfschema/t/all_tests.test:38
insert into t2 select concat('dml_', table_name, '.test') from information_schema.tables
  where table_schema='performance_schema';
--#
-- source: suite/perfschema/t/all_tests.test:40
insert into t2 select concat('idx_', table_name, '.test') from information_schema.tables
  where table_schema='performance_schema';
--#
-- source: suite/perfschema/t/all_tests.test:44
update t2 set test_name= replace(test_name, "events_waits_summary_", "ews_");
--#
-- source: suite/perfschema/t/all_tests.test:45
update t2 set test_name= replace(test_name, "events_stages_summary_", "esgs_");
--#
-- source: suite/perfschema/t/all_tests.test:46
update t2 set test_name= replace(test_name, "events_statements_histogram_", "esmh_");
--#
-- source: suite/perfschema/t/all_tests.test:47
update t2 set test_name= replace(test_name, "events_statements_summary_", "esms_");
--#
-- source: suite/perfschema/t/all_tests.test:48
update t2 set test_name= replace(test_name, "events_transactions_summary_", "ets_");
--#
-- source: suite/perfschema/t/all_tests.test:49
update t2 set test_name= replace(test_name, "events_errors_summary_", "ees_");
--#
-- source: suite/perfschema/t/all_tests.test:50
update t2 set test_name= replace(test_name, "file_summary_", "fs_");
--#
-- source: suite/perfschema/t/all_tests.test:51
update t2 set test_name= replace(test_name, "objects_summary_", "os_");
--#
-- source: suite/perfschema/t/all_tests.test:52
update t2 set test_name= replace(test_name, "table_io_waits_summary_", "tiws_");
--#
-- source: suite/perfschema/t/all_tests.test:53
update t2 set test_name= replace(test_name, "table_lock_waits_summary_", "tlws_");
--#
-- source: suite/perfschema/t/all_tests.test:54
update t2 set test_name= replace(test_name, "memory_summary_", "mems_");
--#
-- source: suite/perfschema/t/all_tests.test:55
update t2 set test_name= replace(test_name, "user_variables_", "uvar_");
--#
-- source: suite/perfschema/t/all_tests.test:61
delete from t2 where t2.test_name in (select t1.test_name from t1);
--#
-- source: suite/perfschema/t/all_tests.test:66
select test_name as `MISSING DDL/DML TESTS` from t2;
--#
-- source: suite/perfschema/t/bad_option.test:8
call mtr.add_suppression("Plugin \'MEMORY\'");
--#
-- source: suite/perfschema/t/batch_table_io_func.test:8
UPDATE performance_schema.setup_instruments SET enabled = 'YES'
WHERE name in ('wait/io/table/sql/handler',
               'wait/lock/table/sql/handler');
--#
-- source: suite/perfschema/t/batch_table_io_func.test:13
drop procedure if exists before_payload;
--#
-- source: suite/perfschema/t/batch_table_io_func.test:14
drop procedure if exists after_payload;
--#
-- source: suite/perfschema/t/batch_table_io_func.test:19
create procedure before_payload()
begin
  TRUNCATE TABLE performance_schema.table_io_waits_summary_by_index_usage;
  TRUNCATE TABLE performance_schema.table_io_waits_summary_by_table;
  TRUNCATE TABLE performance_schema.events_waits_history_long;
  TRUNCATE TABLE performance_schema.events_waits_history;
  TRUNCATE TABLE performance_schema.events_waits_current;
end
$$

create procedure after_payload()
begin
  select count(1) as number_seen,
    OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME,
    OPERATION, NUMBER_OF_BYTES
    from performance_schema.events_waits_history_long
    where OBJECT_SCHEMA = "test"
    group by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME, OPERATION, NUMBER_OF_BYTES;

  select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME,
    COUNT_STAR, COUNT_READ, COUNT_WRITE
    from performance_schema.table_io_waits_summary_by_index_usage
    where OBJECT_SCHEMA = "test"
    order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME, INDEX_NAME;

  select OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME,
    COUNT_STAR, COUNT_READ, COUNT_WRITE
    from performance_schema.table_io_waits_summary_by_table
    where OBJECT_SCHEMA = "test"
    order by OBJECT_TYPE, OBJECT_SCHEMA, OBJECT_NAME;
end
$$

delimiter ;$$


--disable_warnings
drop table if exists t1;
drop table if exists t2;
drop table if exists t3;
--enable_warnings

create table t0(v int);
create table t1(id1 int, a int);
create table t2(id1 int, id2 int, b int);
create table t3(id2 int, id3 int, c int);

insert into t0 values
  (0), (1), (2), (3), (4),
  (5), (6), (7), (8), (9);

insert into t1(id1, a)
  select v, 100*v from t0;

insert into t2(id1, id2, b)
  select X.v, 10*X.v + Y.v, 100*X.v + 10*Y.v
  from t0 X, t0 Y;

insert into t3(id2, id3, c)
  select 10*X.v + Y.v, 100*X.v + 10*Y.v + Z.v, 100*X.v + 10*Y.v + Z.v
  from t0 X, t0 Y, t0 Z;

analyze table t1;
analyze table t2;
analyze table t3;

select * from t1 order by a;


select * from t2
  where (b >= 180) and (b <= 220)
  order by b;


select * from t3
  where (c >= 587) and (c <= 612)
  order by c;





explain select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);

call before_payload();



--disable_result_log
select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);
--enable_result_log

call after_payload();





alter table t1 add unique index(id1);
alter table t2 add unique index(id2);
alter table t2 add index(id1);
alter table t3 add unique index(id3);
alter table t3 add index(id2);

explain select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);

call before_payload();



--disable_result_log
select t1.*, t2.*, t3.*
  from t1 join t2 using (id1) join t3 using (id2);
--enable_result_log

call after_payload();



drop table t0;
drop table t1;
drop table t2;
drop table t3;

drop procedure before_payload;
drop procedure after_payload;

UPDATE performance_schema.setup_instruments SET enabled = 'YES', timed = 'YES';
--#
-- source: suite/perfschema/t/binary_prepared_statements.test:15
SELECT
  EVENT_NAME, SQL_TEXT, DIGEST, DIGEST_TEXT,
    CURRENT_SCHEMA, RETURNED_SQLSTATE, MESSAGE_TEXT, ERRORS, WARNINGS
  FROM performance_schema.events_statements_history_long
  WHERE EVENT_NAME LIKE 'statement/com/%'
  ORDER BY THREAD_ID, EVENT_ID;
--#
-- source: suite/perfschema/t/checksum.test:9
checksum table performance_schema.accounts;
--#
-- source: suite/perfschema/t/checksum.test:10
checksum table performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/checksum.test:11
checksum table performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/checksum.test:12
checksum table performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/checksum.test:13
checksum table performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/checksum.test:14
checksum table performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:15
checksum table performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:16
checksum table performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:17
checksum table performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:18
checksum table performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:19
checksum table performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/checksum.test:20
checksum table performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/checksum.test:21
checksum table performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/checksum.test:22
checksum table performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:23
checksum table performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:24
checksum table performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:25
checksum table performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:26
checksum table performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:27
checksum table performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/checksum.test:28
checksum table performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/checksum.test:29
checksum table performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/checksum.test:30
checksum table performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:31
checksum table performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:32
checksum table performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:33
checksum table performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:34
checksum table performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:35
checksum table performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/checksum.test:36
checksum table performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/checksum.test:37
checksum table performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/checksum.test:38
checksum table performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:39
checksum table performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:40
checksum table performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/checksum.test:41
checksum table performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:42
checksum table performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:43
checksum table performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:44
checksum table performance_schema.file_instances;
--#
-- source: suite/perfschema/t/checksum.test:45
checksum table performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/checksum.test:46
checksum table performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/checksum.test:47
checksum table performance_schema.hosts;
--#
-- source: suite/perfschema/t/checksum.test:48
checksum table performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/checksum.test:49
checksum table performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/checksum.test:50
checksum table performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/checksum.test:51
checksum table performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/checksum.test:52
checksum table performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/checksum.test:53
checksum table performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/checksum.test:54
checksum table performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/checksum.test:55
checksum table performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/checksum.test:56
checksum table performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/checksum.test:57
checksum table performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/checksum.test:58
checksum table performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/checksum.test:59
checksum table performance_schema.threads;
--#
-- source: suite/perfschema/t/checksum.test:60
checksum table performance_schema.users;
--#
-- source: suite/perfschema/t/checksum.test:62
checksum table performance_schema.accounts extended;
--#
-- source: suite/perfschema/t/checksum.test:63
checksum table performance_schema.cond_instances extended;
--#
-- source: suite/perfschema/t/checksum.test:64
checksum table performance_schema.events_stages_current extended;
--#
-- source: suite/perfschema/t/checksum.test:65
checksum table performance_schema.events_stages_history extended;
--#
-- source: suite/perfschema/t/checksum.test:66
checksum table performance_schema.events_stages_history_long extended;
--#
-- source: suite/perfschema/t/checksum.test:67
checksum table performance_schema.events_stages_summary_by_account_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:68
checksum table performance_schema.events_stages_summary_by_host_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:69
checksum table performance_schema.events_stages_summary_by_thread_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:70
checksum table performance_schema.events_stages_summary_by_user_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:71
checksum table performance_schema.events_stages_summary_global_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:72
checksum table performance_schema.events_statements_current extended;
--#
-- source: suite/perfschema/t/checksum.test:73
checksum table performance_schema.events_statements_history extended;
--#
-- source: suite/perfschema/t/checksum.test:74
checksum table performance_schema.events_statements_history_long extended;
--#
-- source: suite/perfschema/t/checksum.test:75
checksum table performance_schema.events_statements_summary_by_account_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:76
checksum table performance_schema.events_statements_summary_by_host_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:77
checksum table performance_schema.events_statements_summary_by_thread_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:78
checksum table performance_schema.events_statements_summary_by_user_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:79
checksum table performance_schema.events_statements_summary_global_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:80
checksum table performance_schema.events_transactions_current extended;
--#
-- source: suite/perfschema/t/checksum.test:81
checksum table performance_schema.events_transactions_history extended;
--#
-- source: suite/perfschema/t/checksum.test:82
checksum table performance_schema.events_transactions_history_long extended;
--#
-- source: suite/perfschema/t/checksum.test:83
checksum table performance_schema.events_transactions_summary_by_account_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:84
checksum table performance_schema.events_transactions_summary_by_host_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:85
checksum table performance_schema.events_transactions_summary_by_thread_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:86
checksum table performance_schema.events_transactions_summary_by_user_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:87
checksum table performance_schema.events_transactions_summary_global_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:88
checksum table performance_schema.events_waits_current extended;
--#
-- source: suite/perfschema/t/checksum.test:89
checksum table performance_schema.events_waits_history extended;
--#
-- source: suite/perfschema/t/checksum.test:90
checksum table performance_schema.events_waits_history_long extended;
--#
-- source: suite/perfschema/t/checksum.test:91
checksum table performance_schema.events_waits_summary_by_account_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:92
checksum table performance_schema.events_waits_summary_by_host_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:93
checksum table performance_schema.events_waits_summary_by_instance extended;
--#
-- source: suite/perfschema/t/checksum.test:94
checksum table performance_schema.events_waits_summary_by_thread_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:95
checksum table performance_schema.events_waits_summary_by_user_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:96
checksum table performance_schema.events_waits_summary_global_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:97
checksum table performance_schema.file_instances extended;
--#
-- source: suite/perfschema/t/checksum.test:98
checksum table performance_schema.file_summary_by_event_name extended;
--#
-- source: suite/perfschema/t/checksum.test:99
checksum table performance_schema.file_summary_by_instance extended;
--#
-- source: suite/perfschema/t/checksum.test:100
checksum table performance_schema.hosts extended;
--#
-- source: suite/perfschema/t/checksum.test:101
checksum table performance_schema.mutex_instances extended;
--#
-- source: suite/perfschema/t/checksum.test:102
checksum table performance_schema.objects_summary_global_by_type extended;
--#
-- source: suite/perfschema/t/checksum.test:103
checksum table performance_schema.performance_timers extended;
--#
-- source: suite/perfschema/t/checksum.test:104
checksum table performance_schema.rwlock_instances extended;
--#
-- source: suite/perfschema/t/checksum.test:105
checksum table performance_schema.setup_actors extended;
--#
-- source: suite/perfschema/t/checksum.test:106
checksum table performance_schema.setup_consumers extended;
--#
-- source: suite/perfschema/t/checksum.test:107
checksum table performance_schema.setup_instruments extended;
--#
-- source: suite/perfschema/t/checksum.test:108
checksum table performance_schema.setup_objects extended;
--#
-- source: suite/perfschema/t/checksum.test:109
checksum table performance_schema.table_io_waits_summary_by_index_usage extended;
--#
-- source: suite/perfschema/t/checksum.test:110
checksum table performance_schema.table_io_waits_summary_by_table extended;
--#
-- source: suite/perfschema/t/checksum.test:111
checksum table performance_schema.table_lock_waits_summary_by_table extended;
--#
-- source: suite/perfschema/t/checksum.test:112
checksum table performance_schema.threads extended;
--#
-- source: suite/perfschema/t/checksum.test:113
checksum table performance_schema.users extended;
--#
-- source: suite/perfschema/t/cnf_option.test:4
show global variables like 'performance_schema_max_thread_classes';
--#
-- source: suite/perfschema/t/cnf_option.test:5
show global variables like 'performance_schema_max_thread_instances';
--#
-- source: suite/perfschema/t/column_privilege.test:7
create user 'pfs_user_5'@localhost;
--#
-- source: suite/perfschema/t/column_privilege.test:8
grant usage on *.* to 'pfs_user_5'@localhost with GRANT OPTION;
--#
-- source: suite/perfschema/t/column_privilege.test:12
grant SELECT(thread_id, event_id) on performance_schema.events_waits_current
  to 'pfs_user_5'@localhost;
--#
-- source: suite/perfschema/t/column_privilege.test:15
grant UPDATE(enabled) on performance_schema.setup_instruments
  to 'pfs_user_5'@localhost;
--#
-- source: suite/perfschema/t/column_privilege.test:28
select thread_id from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:30
select thread_id, event_id from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:39
select event_name from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:42
select thread_id, event_id, event_name
  from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/column_privilege.test:46
update performance_schema.setup_instruments set name='illegal';
--#
-- source: suite/perfschema/t/column_privilege.test:49
update performance_schema.setup_instruments set timed='NO';
--#
-- source: suite/perfschema/t/column_privilege.test:55
REVOKE ALL PRIVILEGES, GRANT OPTION FROM 'pfs_user_5'@localhost;
--#
-- source: suite/perfschema/t/column_privilege.test:56
DROP USER 'pfs_user_5'@localhost;
--#
-- source: suite/perfschema/t/column_privilege.test:58
UPDATE performance_schema.setup_instruments SET enabled = 'YES', timed = 'YES';
--#
-- source: suite/perfschema/t/connect_attrs.test:11
SELECT SUM(ISNULL(ATTR_VALUE)), COUNT(*)
  FROM performance_schema.session_connect_attrs
  WHERE ATTR_NAME IN ('_os', '_client_name', '_pid',
                      '_client_version', '_platform', 'program_name')
    AND PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/connect_attrs.test:19
SELECT COUNT(DISTINCT PROCESSLIST_ID)
  FROM performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/connect_attrs.test:27
SELECT SUM(ISNULL(ATTR_VALUE)), COUNT(*)
  FROM performance_schema.session_account_connect_attrs
  WHERE ATTR_NAME IN ('_os', '_client_name', '_pid',
                      '_client_version', '_platform', 'program_name')
    AND PROCESSLIST_ID = CONNECTION_ID();
--#
-- source: suite/perfschema/t/connect_attrs.test:35
SELECT COUNT(DISTINCT PROCESSLIST_ID)
  FROM performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/connect_attrs.test:40
CREATE USER wl5924@localhost;
--#
-- source: suite/perfschema/t/connect_attrs.test:65
DROP USER wl5924@localhost;
--#
-- source: suite/perfschema/t/connection_type_notwin.test:8
select NAME, PROCESSLIST_USER, PROCESSLIST_HOST, CONNECTION_TYPE
  from performance_schema.threads
  where PROCESSLIST_ID = connection_id();
--#
-- source: suite/perfschema/t/connection_type_notwin.test:12
create user 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/connection_type_notwin.test:13
grant select on *.* to 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/connection_type_notwin.test:14
create user 'rootssl'@'santa.claus.ipv4.example.com'
  require SSL;
--#
-- source: suite/perfschema/t/connection_type_notwin.test:16
grant select on *.* to 'rootssl'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/connection_type_notwin.test:73
select user_host, command_type, argument from mysql.general_log
  where command_type = "Connect";
--#
-- source: suite/perfschema/t/connection_type_notwin.test:76
select substring(argument, locate("Connect", argument)) from test_log
  where argument like "%Connect%on test%";
--#
-- source: suite/perfschema/t/connection_type_notwin.test:92
revoke select on *.* from 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/connection_type_notwin.test:93
drop user 'root'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/connection_type_notwin.test:94
revoke select on *.* from 'rootssl'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/connection_type_notwin.test:95
drop user 'rootssl'@'santa.claus.ipv4.example.com';
--#
-- source: suite/perfschema/t/csv_table_io.test:14
insert into marker set a = 1;
--#
-- source: suite/perfschema/t/ctrl_mem_all.test:2
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled', ENABLED='YES'
  WHERE NAME LIKE 'memory/%';
--#
-- source: suite/perfschema/t/ctrl_mem_all.test:10
SELECT "This is CON1.";
--#
-- source: suite/perfschema/t/ctrl_mem_all.test:14
SELECT "This is CON2.";
--#
-- source: suite/perfschema/t/ctrl_mem_default.test:2
SELECT NAME FROM performance_schema.setup_instruments
  WHERE find_in_set('controlled_by_default', PROPERTIES)
  ORDER BY NAME;
--#
-- source: suite/perfschema/t/ctrl_mem_default.test:6
SELECT NAME, PROPERTIES, FLAGS FROM performance_schema.setup_instruments
  WHERE find_in_set('controlled_by_default', PROPERTIES)
  ORDER BY NAME;
--#
-- source: suite/perfschema/t/ctrl_mem_none.test:2
UPDATE performance_schema.setup_instruments
  SET FLAGS = '';
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:2
UPDATE performance_schema.setup_instruments
  SET FLAGS = '', ENABLED='NO'
  WHERE NAME LIKE 'memory/%';
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:6
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled', ENABLED='YES'
  WHERE NAME IN ('memory/sql/Prepared_statement::infrastructure',
  'memory/sql/Prepared_statement::main_mem_root');
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:15
PREPARE stmt1 FROM "SELECT 1 FROM DUAL;";
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:19
PREPARE stmt2a FROM "SELECT 2 FROM DUAL;";
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:20
PREPARE stmt2b FROM "SELECT 2+2 FROM DUAL;";
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:30
EXECUTE stmt2a;
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:31
EXECUTE stmt2b;
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:52
DEALLOCATE PREPARE stmt2a;
--#
-- source: suite/perfschema/t/ctrl_mem_ps.test:53
DEALLOCATE PREPARE stmt2b;
--#
-- source: suite/perfschema/t/ctrl_mem_ps_mix.test:6
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled', ENABLED='YES'
  WHERE NAME IN ('memory/sql/Prepared_statement::infrastructure');
--#
-- source: suite/perfschema/t/ctrl_mem_ps_mix.test:10
UPDATE performance_schema.setup_instruments
  SET ENABLED='YES'
  WHERE NAME IN ('memory/sql/Prepared_statement::main_mem_root');
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:5
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled'
  WHERE NAME IN ('memory/sql/sp_head::call_mem_root', 'memory/sql/sp_head::execute_mem_root');
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:9
SELECT * FROM performance_schema.setup_instruments
  WHERE FLAGS = 'controlled';
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:17
CREATE PROCEDURE test.proc_1() BEGIN
  SELECT "P1";
END
$$
delimiter ;$$

--connection con2

delimiter;
--#
-- source: suite/perfschema/t/ctrl_mem_sp.test:26
CREATE PROCEDURE test.proc_2a()
BEGIN
  SELECT "P2A";
END
$$

CREATE PROCEDURE test.proc_2b()
BEGIN
  SELECT "P2B";
END
$$
delimiter ;$$

--source ../include/controlled_memory_dump.inc

--connection con1

CALL test.proc_1();

--connection con2

CALL test.proc_2a();
CALL test.proc_2b();

--source ../include/controlled_memory_dump.inc

--source ../include/controlled_memory_cleanup.inc

DROP PROCEDURE test.proc_1;
DROP PROCEDURE test.proc_2a;
DROP PROCEDURE test.proc_2b;
--#
-- source: suite/perfschema/t/ctrl_mem_sp_cache.test:5
UPDATE performance_schema.setup_instruments
  SET FLAGS = 'controlled'
  WHERE NAME IN ('memory/sql/THD::sp_cache');
--#
-- source: suite/perfschema/t/ctrl_mem_sp_cache.test:26
CREATE PROCEDURE test.proc_2a()
BEGIN
  SELECT "P2A";
END
$$

CREATE PROCEDURE test.proc_2b()
BEGIN
  SELECT "P2B";
END
$$
delimiter ;$$

--source ../include/controlled_memory_dump.inc

--connection con1

CALL test.proc_1();

--connection con2

CALL test.proc_2a();
CALL test.proc_2b();

--source ../include/controlled_memory_dump.inc

--connection con1

CALL test.proc_1();

--connection con2

CALL test.proc_2a();
CALL test.proc_2b();

--source ../include/controlled_memory_dump.inc

--source ../include/controlled_memory_cleanup.inc

DROP PROCEDURE test.proc_1;
DROP PROCEDURE test.proc_2a;
DROP PROCEDURE test.proc_2b;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:6
CREATE TABLE t1(
  id INT PRIMARY KEY
) Engine=InnoDB;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:28
CREATE TABLE t2 (
        id INT PRIMARY KEY AUTO_INCREMENT,
        lock_id VARCHAR(200) NOT NULL
    ) Engine=InnoDB;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:33
INSERT INTO t2 (lock_id)
        SELECT blocking_engine_lock_id
        FROM performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:45
SELECT COUNT(t2.id)
    FROM t2
    JOIN performance_schema.data_lock_waits dlw
    ON(dlw.blocking_engine_lock_id = t2.lock_id)
    ORDER BY t2.id;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:53
CREATE TABLE t3 (
        id INT PRIMARY KEY AUTO_INCREMENT,
        lock_id VARCHAR(200) NOT NULL
    ) Engine=InnoDB;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:58
INSERT INTO t3 (lock_id)
        SELECT requesting_engine_lock_id
        FROM performance_schema.data_lock_waits
        LIMIT 1;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:71
SELECT COUNT(DISTINCT t3.id)
    FROM t3
    JOIN performance_schema.data_lock_waits dlw
    ON(dlw.requesting_engine_lock_id = t3.lock_id)
    ORDER BY t3.id;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:81
SELECT COUNT(*) FROM performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/data_lock_waits_join.test:82
SELECT COUNT(*)
    FROM performance_schema.data_lock_waits
    JOIN performance_schema.data_locks r
    ON(r.engine_lock_id = requesting_engine_lock_id)
    JOIN performance_schema.data_locks b
    ON(b.engine_lock_id = blocking_engine_lock_id);
--#
-- source: suite/perfschema/t/data_locks_join.test:22
INSERT INTO t2 (lock_id)
        SELECT engine_lock_id
        FROM performance_schema.data_locks
        WHERE object_name='t1';
--#
-- source: suite/perfschema/t/data_locks_join.test:33
SELECT COUNT(t2.id)
    FROM t2
    JOIN performance_schema.data_locks dl
    ON(dl.engine_lock_id = t2.lock_id)
    ORDER BY t2.id;
--#
-- source: suite/perfschema/t/dd_version_check.test:7
drop table if exists test.pfs_published_schema;
--#
-- source: suite/perfschema/t/dd_version_check.test:8
drop table if exists test.pfs_check_table;
--#
-- source: suite/perfschema/t/dd_version_check.test:9
drop procedure if exists test.pfs_check_proc;
--#
-- source: suite/perfschema/t/dd_version_check.test:15
SELECT SUBSTRING_INDEX(SUBSTRING(properties, LOCATE('PS_VERSION', properties), 30), ';', 1)
  into @actual_dd_version_tag
  FROM mysql.dd_properties;
--#
-- source: suite/perfschema/t/dd_version_check.test:20
SELECT @actual_dd_version_tag as "DATA DICTIONARY TAG";
--#
-- source: suite/perfschema/t/dd_version_check.test:22
SELECT SUBSTRING(@actual_dd_version_tag, 12) into @actual_dd_version;
--#
-- source: suite/perfschema/t/dd_version_check.test:23
SELECT @actual_dd_version as "DATA DICTIONARY VERSION";
--#
-- source: suite/perfschema/t/dd_version_check.test:28
SET group_concat_max_len = 200000;
--#
-- source: suite/perfschema/t/dd_version_check.test:30
create table test.pfs_published_schema
  (version varchar(20) not null,
   pfs_dd_version integer not null,
   signature varchar(64) not null,
   primary key (version),
   unique key(pfs_dd_version));
--#
-- source: suite/perfschema/t/dd_version_check.test:75
insert into test.pfs_published_schema
 values("MySQL 8.0.17", 80017,
        "b77ece4deaa3c4676d817ed98c3cc33f5b1a08a001bf610a7d02fb52a42b613d");
--#
-- source: suite/perfschema/t/dd_version_check.test:79
insert into test.pfs_published_schema
 values("MySQL 8.0.172", 800172,
        "4b2535cee3a558d09b93caaa1fe9021da9e758ffcacd0922bea81ae9799175dc");
--#
-- source: suite/perfschema/t/dd_version_check.test:83
insert into test.pfs_published_schema
 values("MySQL 8.0.18", 80018,
        "1d6747d842bb2483c860cd7b28e886bdc6111ff61fd6b4d07e367aa7b3e9d9bf");
--#
-- source: suite/perfschema/t/dd_version_check.test:87
insert into test.pfs_published_schema
 values("MySQL 8.0.19", 80019,
        "f58dba20c4234c34cedfcacd3b9a295dcac77a09b79d5f41d5f740878f272d4d");
--#
-- source: suite/perfschema/t/dd_version_check.test:91
insert into test.pfs_published_schema
 values("MySQL 8.0.20", 80020,
        "a9aa0ab4a94ca91622145d735e60bbb03577616970351032d3194d8bfd7a69c7");
--#
-- source: suite/perfschema/t/dd_version_check.test:95
insert into test.pfs_published_schema
 values("MySQL 8.0.21", 80021,
        "112972e1f7d2b3a351a14979ecc3b419efc81e79dc029078a3a94955be218e5a");
--#
-- source: suite/perfschema/t/dd_version_check.test:99
insert into test.pfs_published_schema
 values("MySQL 8.0.22", 80022,
        "b9000c4a106a8351d2274028965f19d7902c3ccb9faa9407603c9258812f77fe");
--#
-- source: suite/perfschema/t/dd_version_check.test:103
insert into test.pfs_published_schema
 values("MySQL 8.0.23", 80023,
        "903e1e93e60651094708033160338ba66b6e59a733111e773cac126adc932488");
--#
-- source: suite/perfschema/t/dd_version_check.test:107
insert into test.pfs_published_schema
 values("MySQL 8.0.24", 80024,
        "2db5b001fae56232df1c5fab4be6bbf10d47873a6ad55f36ad9d9be20632e973");
--#
-- source: suite/perfschema/t/dd_version_check.test:111
insert into test.pfs_published_schema
 values("MySQL 8.0.27", 80027,
        "b229e37b78fcb1a522fb01991615e092888071981515ceca629030d7c9ae66c4");
--#
-- source: suite/perfschema/t/dd_version_check.test:115
insert into test.pfs_published_schema
 values("MySQL 8.0.28", 80028,
        "9984eaa4462410f61339028551966d92815f4287dac45358ca326b5c55333ddf");
--#
-- source: suite/perfschema/t/dd_version_check.test:119
insert into test.pfs_published_schema
 values("MySQL 8.0.29", 80029,
        "94c77e0c2a4f4e6616648a8ec30aebc10eee06889338a06473434fd39dc80b3a");
--#
-- source: suite/perfschema/t/dd_version_check.test:123
insert into test.pfs_published_schema
 values("MySQL 8.0.30", 80030,
        "977641d414b2df02e404d2ca3b9fbdf6d0af30f196f7de729a67d5b6183c17a8");
--#
-- source: suite/perfschema/t/dd_version_check.test:127
insert into test.pfs_published_schema
 values("MySQL 8.0.31", 80031,
        "572cf94b0e4b955d16ae57de514a8d93ef746f7c97e74c16b6666687bff51c6d");
--#
-- source: suite/perfschema/t/dd_version_check.test:131
insert into test.pfs_published_schema
 values("MySQL 8.0.32", 80032,
        "f1f4333cbce3fb0e8840ecacd6d0d417abfdf7dcbf61b01180c73a837ec0753b");
--#
-- source: suite/perfschema/t/dd_version_check.test:135
insert into test.pfs_published_schema
 values("MySQL 8.0.33", 80033,
        "00421db55e31bdc58161e2051c78e6b2040250db74f63afe3e473441d43769b4");
--#
-- source: suite/perfschema/t/dd_version_check.test:139
insert into test.pfs_published_schema
 values("MySQL 8.0.40", 80040,
        "b56610322b2a64779b7cfe96976cd0b5c6542a098bec88dacb0bb8a1fe7be458");
--#
-- source: suite/perfschema/t/dd_version_check.test:143
insert into test.pfs_published_schema
 values("MySQL 8.2.0", 80200,
        "283b7ecc142b0463234dab5ec178f3562dd3fa3c7daa5e3abc67e2a2609226c3");
--#
-- source: suite/perfschema/t/dd_version_check.test:157
insert into test.pfs_published_schema
 values("MySQL 8.3.0", 80300,
        "afbf2a0d7acbbfb83e77e4e3fcf78af9d5d83131c5f275c19017b5d1be6e0d88");
--#
-- source: suite/perfschema/t/dd_version_check.test:161
insert into test.pfs_published_schema
 values("MySQL 8.4.3", 80403,
        "d80d586539a4f2292716e8620fe48360b9a9a2bf34bf06f45e25a0a5616cb0a5");
--#
-- source: suite/perfschema/t/dd_version_check.test:165
insert into test.pfs_published_schema
 values("MySQL 9.0.0", 90000,
        "fefb8c85575ab81e8c5a9517b11d21180bf8ae90213740e8636ef0ebf59cfe94");
--#
-- source: suite/perfschema/t/dd_version_check.test:169
insert into test.pfs_published_schema
 values("MySQL 9.1.0", 90100,
        "b4d93fec13a721f3070b8e87b8025b1e224b35325b3e00085926bbfa1b792b60");
--#
-- source: suite/perfschema/t/dd_version_check.test:173
insert into test.pfs_published_schema
 values("MySQL 9.6.0", 90600,
        "35db2eec06572b58ec3936dae10701cc4beeca120059d5ee7d174181a7b444eb");
--#
-- source: suite/perfschema/t/dd_version_check.test:177
create table test.pfs_check_table
  (id int NOT NULL AUTO_INCREMENT,
   t text NOT NULL,
   row_hash varchar(64) default null,
   PRIMARY KEY (id));
--#
-- source: suite/perfschema/t/dd_version_check.test:185
create procedure test.pfs_check_proc(actual_dd_version integer)
begin
  declare whole_schema longtext;
  declare max_length int;
  declare found_signature varchar(64);
  declare found_version varchar(20);
  declare found_dd_version int;

  insert into test.pfs_check_table(t)
    select concat(CATALOG_NAME, "-",
                  SCHEMA_NAME, "-",
                  DEFAULT_CHARACTER_SET_NAME, "-",
                  DEFAULT_COLLATION_NAME, "-",
                  ifnull(SQL_PATH, "NULL"))
    from INFORMATION_SCHEMA.SCHEMATA
    where SCHEMA_NAME = "performance_schema";

  insert into test.pfs_check_table(t)
    select concat(TABLE_CATALOG, "-",
                  TABLE_SCHEMA, "-",
                  TABLE_NAME, "-",
                  TABLE_TYPE, "-",
                  ENGINE, "-",
                  VERSION, "-",
                  ROW_FORMAT, "-",
                  ifnull(AUTO_INCREMENT, "no_auto_increment"), "-",
                  ifnull(TABLE_COLLATION, "no_collation"), "-",
                  ifnull(CREATE_OPTIONS, "no_create_options"), "-",
                  ifnull(TABLE_COMMENT, "no_table_comments"))
    from INFORMATION_SCHEMA.TABLES
    where TABLE_SCHEMA = "performance_schema"
    order by TABLE_NAME;

  insert into test.pfs_check_table(t)
    select concat(TABLE_CATALOG, "-",
                  TABLE_SCHEMA, "-",
                  TABLE_NAME, "-",
                  COLUMN_NAME, "-",
                  ORDINAL_POSITION, "-",
                  ifnull(COLUMN_DEFAULT, "no_default"), "-",
                  IS_NULLABLE, "-",
                  COLUMN_TYPE, "-",
                  ifnull(CHARACTER_SET_NAME, "no_charset"), "-",
                  ifnull(COLLATION_NAME, "no_collation"), "-",
                  ifnull(COLUMN_COMMENT, "no_comment"))
    from INFORMATION_SCHEMA.COLUMNS
    where TABLE_SCHEMA = "performance_schema"
    order by TABLE_NAME, ORDINAL_POSITION;

  insert into test.pfs_check_table(t)
    select concat(TABLE_CATALOG, "-",
                  TABLE_SCHEMA, "-",
                  TABLE_NAME, "-",
                  NON_UNIQUE, "-",
                  INDEX_SCHEMA, "-",
                  INDEX_NAME, "-",
                  SEQ_IN_INDEX, "-",
                  COLUMN_NAME, "-",
                  NULLABLE, "-",
                  INDEX_TYPE, "-",
                  COMMENT)
    from INFORMATION_SCHEMA.STATISTICS
    where TABLE_SCHEMA = "performance_schema"
    order by TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;

 

  update test.pfs_check_table
    set row_hash = sha2(t, 256);

 

  select group_concat(row_hash order by id)
    from test.pfs_check_table
    into whole_schema;

  select length(whole_schema) into max_length;

  if (max_length = @@group_concat_max_len)
  then
    signal sqlstate "50000" set message_text = "Failed to check, whole_schema string truncated";
  end if;

  select SHA2(whole_schema, 256) into found_signature;

  select version, pfs_dd_version
         into found_version, found_dd_version
    from test.pfs_published_schema
    where signature = found_signature;

  if found_version is null
  then
    begin
       
      declare full_msg text;

       

      select "YOU MUST READ THE MAINTAINER NOTES IN THIS TEST."
        as MAINTAINER_ACTION_NEEDED, NOW() as "NOW";

      select concat("Unknown signature ",
                    found_signature,
                    ", fix PFS_DD_VERSION now (",
                    now(),
                    ")") into full_msg;

      signal sqlstate "50000" set message_text = full_msg;
    end;
  end if;

  if (actual_dd_version != found_dd_version)
  then
    begin
      declare full_msg text;

       

      select "YOU MUST READ THE MAINTAINER NOTES IN THIS TEST."
        as MAINTAINER_ACTION_NEEDED, NOW() as "NOW";

      select concat("Incoherent PFS_DD_VERSION ",
                    found_dd_version,
                    ", fix PFS_DD_VERSION now (",
                    now(),
                    ")") into full_msg;

      signal sqlstate "50000" set message_text = full_msg;
    end;
  end if;

  select concat("The tables in the performance_schema were last changed in ",
                found_version, ", with a PFS_DD_VERSION = ",
                found_dd_version) as "CHECK STATUS";

end
$$

delimiter ;$$

--echo "Checking the performance schema database structure ..."

call test.pfs_check_proc(@actual_dd_version);




SET group_concat_max_len = @old_group_concat_max_len;

drop table test.pfs_published_schema;
drop table test.pfs_check_table;
drop procedure test.pfs_check_proc;

--enable_query_log
--#
-- source: suite/perfschema/t/ddl_accounts.test:4
alter table performance_schema.accounts
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_accounts.test:7
truncate table performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:10
ALTER TABLE performance_schema.accounts ADD INDEX test_index(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_accounts.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.accounts(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_accounts.test:16
DROP INDEX `PRIMARY` ON performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:19
DROP INDEX `ACCOUNT`
  ON performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.accounts;
--#
-- source: suite/perfschema/t/ddl_accounts.test:25
DROP TABLE test.create_select;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:4
alter table performance_schema.cond_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:7
truncate table performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:10
ALTER TABLE performance_schema.cond_instances ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.cond_instances(NAME);
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/ddl_cond_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:4
alter table performance_schema.data_lock_waits add column foo integer;
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:7
truncate table performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:10
ALTER TABLE performance_schema.data_lock_waits ADD INDEX test_index(BLOCKING_THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.data_lock_waits(BLOCKING_THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_data_lock_waits.test:15
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/ddl_data_locks.test:4
alter table performance_schema.data_locks add column foo integer;
--#
-- source: suite/perfschema/t/ddl_data_locks.test:7
truncate table performance_schema.data_locks;
--#
-- source: suite/perfschema/t/ddl_data_locks.test:10
ALTER TABLE performance_schema.data_locks ADD INDEX test_index(LOCK_DATA);
--#
-- source: suite/perfschema/t/ddl_data_locks.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.data_locks(LOCK_DATA);
--#
-- source: suite/perfschema/t/ddl_data_locks.test:15
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:4
alter table performance_schema.events_errors_summary_by_account_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:7
truncate table performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:10
ALTER TABLE performance_schema.events_errors_summary_by_account_by_error
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_account_by_error(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_account_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:4
alter table performance_schema.events_errors_summary_by_host_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:7
truncate table performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:10
ALTER TABLE performance_schema.events_errors_summary_by_host_by_error
  ADD INDEX test_index(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_host_by_error(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:18
DROP INDEX `HOST`
  ON performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_host_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:4
alter table performance_schema.events_errors_summary_by_thread_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:7
truncate table performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:10
ALTER TABLE performance_schema.events_errors_summary_by_thread_by_error ADD INDEX test_index(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_thread_by_error(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:17
DROP INDEX `THREAD_ID`
  ON performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_thread_by_error.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:4
alter table performance_schema.events_errors_summary_by_user_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:7
truncate table performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:10
ALTER TABLE performance_schema.events_errors_summary_by_user_by_error
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_by_user_by_error(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:18
DROP INDEX `USER`
  ON performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_by_user_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:4
alter table performance_schema.events_errors_summary_global_by_error
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:7
truncate table performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:10
ALTER TABLE performance_schema.events_errors_summary_global_by_error
  ADD INDEX test_index(ERROR_NAME);
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_errors_summary_global_by_error(ERROR_NAME);
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:18
DROP INDEX `ERROR_NUMBER`
  ON performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/ddl_ees_global_by_error.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/ddl_error_log.test:2
ALTER TABLE performance_schema.error_log
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_error_log.test:6
TRUNCATE TABLE performance_schema.error_log;
--#
-- source: suite/perfschema/t/ddl_error_log.test:9
ALTER TABLE performance_schema.error_log ADD INDEX test_index(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_error_log.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.error_log(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_error_log.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.error_log;
--#
-- source: suite/perfschema/t/ddl_error_log.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.error_log;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:7
truncate table performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:10
ALTER TABLE performance_schema.events_stages_summary_by_account_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:7
truncate table performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:10
ALTER TABLE performance_schema.events_stages_summary_by_host_by_event_name
  ADD INDEX test_index(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:7
truncate table performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:10
ALTER TABLE performance_schema.events_stages_summary_by_thread_by_event_name ADD INDEX test_index(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:4
alter table performance_schema.events_stages_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:7
truncate table performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:10
ALTER TABLE performance_schema.events_stages_summary_by_user_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:4
alter table performance_schema.events_stages_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:7
truncate table performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:10
ALTER TABLE performance_schema.events_stages_summary_global_by_event_name
  ADD INDEX test_index(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_stages_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esgs_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:4
alter table performance_schema.events_statements_histogram_by_digest
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:7
truncate table performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:10
ALTER TABLE performance_schema.events_statements_histogram_by_digest ADD INDEX test_index(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_histogram_by_digest(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:17
DROP INDEX `SCHEMA_NAME`
  ON performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/ddl_esmh_by_digest.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:4
alter table performance_schema.events_statements_histogram_global
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:7
truncate table performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:10
ALTER TABLE performance_schema.events_statements_histogram_global ADD INDEX test_index(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_histogram_global(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:17
DROP INDEX `SCHEMA_NAME`
  ON performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/ddl_esmh_global.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:7
truncate table performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:10
ALTER TABLE performance_schema.events_statements_summary_by_account_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:4
alter table performance_schema.events_statements_summary_by_digest
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:7
truncate table performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:10
ALTER TABLE performance_schema.events_statements_summary_by_digest ADD INDEX test_index(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_digest(DIGEST);
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:17
DROP INDEX `SCHEMA_NAME`
  ON performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/ddl_esms_by_digest.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:7
truncate table performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:10
ALTER TABLE performance_schema.events_statements_summary_by_host_by_event_name
  ADD INDEX test_index(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:7
alter table performance_schema.events_statements_summary_by_program
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:10
truncate table performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:13
ALTER TABLE performance_schema.events_statements_summary_by_program ADD INDEX test_index(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:16
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_program(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:20
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/ddl_esms_by_program.test:23
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:7
truncate table performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:10
ALTER TABLE performance_schema.events_statements_summary_by_thread_by_event_name ADD INDEX test_index(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:4
alter table performance_schema.events_statements_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:7
truncate table performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:10
ALTER TABLE performance_schema.events_statements_summary_by_user_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:4
alter table performance_schema.events_statements_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:7
truncate table performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:10
ALTER TABLE performance_schema.events_statements_summary_global_by_event_name
  ADD INDEX test_index(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_statements_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_esms_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:7
truncate table performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:10
ALTER TABLE performance_schema.events_transactions_summary_by_account_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:7
truncate table performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:10
ALTER TABLE performance_schema.events_transactions_summary_by_host_by_event_name
  ADD INDEX test_index(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:7
truncate table performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:10
ALTER TABLE performance_schema.events_transactions_summary_by_thread_by_event_name ADD INDEX test_index(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:4
alter table performance_schema.events_transactions_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:7
truncate table performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:10
ALTER TABLE performance_schema.events_transactions_summary_by_user_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:4
alter table performance_schema.events_transactions_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:7
truncate table performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:10
ALTER TABLE performance_schema.events_transactions_summary_global_by_event_name
  ADD INDEX test_index(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_transactions_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ets_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:4
alter table performance_schema.events_stages_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:6
truncate table performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:9
ALTER TABLE performance_schema.events_stages_current ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_stages_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:17
select * from information_schema.columns where TABLE_NAME = 'events_stages_current' and column_name in ('WORK_COMPLETED','WORK_ESTIMATED')
and table_schema='performance_schema';
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:21
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/ddl_events_stages_current.test:24
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:4
alter table performance_schema.events_stages_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:6
truncate table performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:9
ALTER TABLE performance_schema.events_stages_history ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_stages_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:17
select * from information_schema.columns where TABLE_NAME ='events_stages_history' and column_name in ('WORK_COMPLETED','WORK_ESTIMATED')
and table_schema='performance_schema';
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:21
DROP INDEX `PRIMARY`
  ON performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/ddl_events_stages_history.test:24
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:4
alter table performance_schema.events_stages_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:9
ALTER TABLE performance_schema.events_stages_history_long ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_stages_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:17
select * from information_schema.columns where TABLE_NAME ='events_stages_history_long' and column_name in ('WORK_COMPLETED','WORK_ESTIMATED')
and table_schema='performance_schema';
--#
-- source: suite/perfschema/t/ddl_events_stages_history_long.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:4
alter table performance_schema.events_statements_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:6
truncate table performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:9
ALTER TABLE performance_schema.events_statements_current ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_statements_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/ddl_events_statements_current.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:4
alter table performance_schema.events_statements_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:6
truncate table performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:9
ALTER TABLE performance_schema.events_statements_history ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_statements_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/ddl_events_statements_history.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:4
alter table performance_schema.events_statements_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:6
truncate table performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:9
ALTER TABLE performance_schema.events_statements_history_long ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_statements_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_statements_history_long.test:14
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:4
alter table performance_schema.events_transactions_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:6
truncate table performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:9
ALTER TABLE performance_schema.events_transactions_current ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_transactions_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/ddl_events_transactions_current.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:4
alter table performance_schema.events_transactions_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:6
truncate table performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:9
ALTER TABLE performance_schema.events_transactions_history ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_transactions_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:4
alter table performance_schema.events_transactions_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:6
truncate table performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:9
ALTER TABLE performance_schema.events_transactions_history_long ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_transactions_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_transactions_history_long.test:14
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:4
alter table performance_schema.events_waits_current add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:6
truncate table performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:9
ALTER TABLE performance_schema.events_waits_current ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_current(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/ddl_events_waits_current.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:4
alter table performance_schema.events_waits_history add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:6
truncate table performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:9
ALTER TABLE performance_schema.events_waits_history ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_history(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/ddl_events_waits_history.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:4
alter table performance_schema.events_waits_history_long add column foo integer;
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:6
truncate table performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:9
ALTER TABLE performance_schema.events_waits_history_long ADD INDEX test_index(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_history_long(EVENT_ID);
--#
-- source: suite/perfschema/t/ddl_events_waits_history_long.test:14
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:7
truncate table performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:10
ALTER TABLE performance_schema.events_waits_summary_by_account_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:7
truncate table performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:10
ALTER TABLE performance_schema.events_waits_summary_by_host_by_event_name
  ADD INDEX test_index(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_host_by_event_name(HOSTNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:4
alter table performance_schema.events_waits_summary_by_instance add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:6
truncate table performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:9
ALTER TABLE performance_schema.events_waits_summary_by_instance ADD INDEX test_index(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.events_waits_summary_by_instance(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_ews_by_instance.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:7
truncate table performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:10
ALTER TABLE performance_schema.events_waits_summary_by_thread_by_event_name ADD INDEX test_index(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:13
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_thread_by_event_name(THREAD_ID);
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:17
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_thread_by_event_name.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:4
alter table performance_schema.events_waits_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:7
truncate table performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:10
ALTER TABLE performance_schema.events_waits_summary_by_user_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:4
alter table performance_schema.events_waits_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:7
truncate table performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:10
ALTER TABLE performance_schema.events_waits_summary_global_by_event_name
  ADD INDEX test_index(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.events_waits_summary_global_by_event_name(EVENT_NAME);
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_ews_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:4
alter table performance_schema.file_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:7
truncate table performance_schema.file_instances;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:10
ALTER TABLE performance_schema.file_instances ADD INDEX test_index(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_file_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.file_instances(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_file_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.file_instances;
--#
-- source: suite/perfschema/t/ddl_file_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.file_instances;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:4
alter table performance_schema.file_summary_by_event_name add column foo integer;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:6
truncate table performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:9
ALTER TABLE performance_schema.file_summary_by_event_name ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.file_summary_by_event_name(NAME);
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_fs_by_event_name.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:4
alter table performance_schema.file_summary_by_instance add column foo integer;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:6
truncate table performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:9
ALTER TABLE performance_schema.file_summary_by_instance ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.file_summary_by_instance(NAME);
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_fs_by_instance.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_global_status.test:4
alter table performance_schema.global_status
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_global_status.test:7
truncate table performance_schema.global_status;
--#
-- source: suite/perfschema/t/ddl_global_status.test:10
ALTER TABLE performance_schema.global_status
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_status.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.global_status(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_status.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.global_status;
--#
-- source: suite/perfschema/t/ddl_global_status.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.global_status;
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:4
alter table performance_schema.global_variable_attributes
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:8
truncate table performance_schema.global_variable_attributes;
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:11
ALTER TABLE performance_schema.global_variable_attributes
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.global_variable_attributes(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_variable_attributes.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.global_variable_attributes;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:4
alter table performance_schema.global_variables
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:8
truncate table performance_schema.global_variables;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:11
ALTER TABLE performance_schema.global_variables
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_variables.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.global_variables(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_global_variables.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.global_variables;
--#
-- source: suite/perfschema/t/ddl_global_variables.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.global_variables;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:4
alter table performance_schema.host_cache add column foo integer;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:6
truncate table performance_schema.host_cache;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:9
ALTER TABLE performance_schema.host_cache ADD INDEX test_index(IP);
--#
-- source: suite/perfschema/t/ddl_host_cache.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.host_cache(IP);
--#
-- source: suite/perfschema/t/ddl_host_cache.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.host_cache;
--#
-- source: suite/perfschema/t/ddl_host_cache.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.host_cache;
--#
-- source: suite/perfschema/t/ddl_hosts.test:4
alter table performance_schema.hosts
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_hosts.test:7
truncate table performance_schema.hosts;
--#
-- source: suite/perfschema/t/ddl_hosts.test:10
ALTER TABLE performance_schema.hosts ADD INDEX test_index(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_hosts.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.hosts(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_hosts.test:16
DROP INDEX `HOST`
  ON performance_schema.hosts;
--#
-- source: suite/perfschema/t/ddl_hosts.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.hosts;
--#
-- source: suite/perfschema/t/ddl_innodb_redo_log_files.test:4
alter table performance_schema.innodb_redo_log_files add column foo integer;
--#
-- source: suite/perfschema/t/ddl_innodb_redo_log_files.test:7
truncate table performance_schema.innodb_redo_log_files;
--#
-- source: suite/perfschema/t/ddl_innodb_redo_log_files.test:10
ALTER TABLE performance_schema.innodb_redo_log_files ADD INDEX test_index(IS_FULL);
--#
-- source: suite/perfschema/t/ddl_innodb_redo_log_files.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.innodb_redo_log_files(FILE_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:2
ALTER TABLE performance_schema.keyring_component_status
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:6
TRUNCATE TABLE performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:9
ALTER TABLE performance_schema.keyring_component_status ADD INDEX test_index(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.keyring_component_status(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:18
call mtr.add_suppression("No suitable 'keyring_component_metadata_query' service implementation found to fulfill the request");
--#
-- source: suite/perfschema/t/ddl_keyring_component_status.test:20
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:2
ALTER TABLE performance_schema.keyring_keys
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:6
TRUNCATE TABLE performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:9
ALTER TABLE performance_schema.keyring_keys ADD INDEX test_index(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.keyring_keys(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/ddl_keyring_keys.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/ddl_log_status.test:14
ALTER TABLE performance_schema.log_status
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_log_status.test:18
TRUNCATE TABLE performance_schema.log_status;
--#
-- source: suite/perfschema/t/ddl_log_status.test:21
ALTER TABLE performance_schema.log_status
   ADD INDEX test_index(server_uuid);
--#
-- source: suite/perfschema/t/ddl_log_status.test:25
CREATE UNIQUE INDEX test_index ON
  performance_schema.log_status(server_uuid);
--#
-- source: suite/perfschema/t/ddl_log_status.test:28
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.log_status;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:4
alter table performance_schema.memory_summary_by_account_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:7
truncate table performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:10
ALTER TABLE performance_schema.memory_summary_by_account_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_account_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_account_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:4
alter table performance_schema.memory_summary_by_host_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:7
truncate table performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:10
ALTER TABLE performance_schema.memory_summary_by_host_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_host_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:18
DROP INDEX `HOST`
  ON performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_host_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:4
alter table performance_schema.memory_summary_by_thread_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:7
truncate table performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:10
ALTER TABLE performance_schema.memory_summary_by_thread_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_thread_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_thread_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:4
alter table performance_schema.memory_summary_by_user_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:7
truncate table performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:10
ALTER TABLE performance_schema.memory_summary_by_user_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_by_user_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:18
DROP INDEX `USER`
  ON performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_by_user_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:4
alter table performance_schema.memory_summary_global_by_event_name
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:7
truncate table performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:10
ALTER TABLE performance_schema.memory_summary_global_by_event_name
  ADD INDEX test_index(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.memory_summary_global_by_event_name(USERNAME);
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_mems_global_by_event_name.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:4
alter table performance_schema.metadata_locks add column foo integer;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:7
truncate table performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:10
ALTER TABLE performance_schema.metadata_locks ADD INDEX test_index(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.metadata_locks(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/ddl_metadata_locks.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:4
alter table performance_schema.mutex_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:7
truncate table performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:10
ALTER TABLE performance_schema.mutex_instances ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.mutex_instances(NAME);
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/ddl_mutex_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:4
alter table performance_schema.objects_summary_global_by_type
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:7
truncate table performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:10
ALTER TABLE performance_schema.objects_summary_global_by_type
  ADD INDEX test_index(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.objects_summary_global_by_type(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:18
DROP INDEX `OBJECT`
  ON performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/ddl_os_global_by_type.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:4
alter table performance_schema.performance_timers add column foo integer;
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:7
truncate table performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:10
ALTER TABLE performance_schema.performance_timers ADD INDEX test_index(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.performance_timers(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_performance_timers.test:15
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:4
alter table performance_schema.persisted_variables
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:8
truncate table performance_schema.persisted_variables;
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:11
ALTER TABLE performance_schema.persisted_variables
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.persisted_variables(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_persisted_variables.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.persisted_variables;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:7
alter table performance_schema.prepared_statements_instances
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:10
truncate table performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:13
ALTER TABLE performance_schema.prepared_statements_instances ADD INDEX test_index(OWNER_OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:16
CREATE UNIQUE INDEX test_index
  ON performance_schema.prepared_statements_instances(OWNER_OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:20
DROP INDEX `PRIMARY`
  ON performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/ddl_prepared_statements_instances.test:23
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/ddl_processlist.test:3
select @@global.performance_schema_show_processlist into @save_processlist;
--#
-- source: suite/perfschema/t/ddl_processlist.test:7
alter table performance_schema.processlist
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_processlist.test:11
truncate table performance_schema.processlist;
--#
-- source: suite/perfschema/t/ddl_processlist.test:14
alter table performance_schema.processlist
  add index test_index(info);
--#
-- source: suite/perfschema/t/ddl_processlist.test:18
create unique index test_index
  on performance_schema.processlist(host);
--#
-- source: suite/perfschema/t/ddl_processlist.test:22
drop index `PRIMARY`
  on performance_schema.processlist;
--#
-- source: suite/perfschema/t/ddl_processlist.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.processlist;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:7
ALTER TABLE performance_schema.replication_applier_configuration
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:11
TRUNCATE TABLE performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:14
ALTER TABLE performance_schema.replication_applier_configuration
   ADD INDEX test_index(desired_delay);
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_configuration(desired_delay);
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_applier_configuration.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:14
ALTER TABLE performance_schema.replication_applier_filters
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:18
TRUNCATE TABLE performance_schema.replication_applier_filters;
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:21
ALTER TABLE performance_schema.replication_applier_filters
   ADD INDEX test_index(filter_name);
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:25
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_filters(filter_name);
--#
-- source: suite/perfschema/t/ddl_replication_applier_filters.test:28
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_filters;
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:14
ALTER TABLE performance_schema.replication_applier_global_filters
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:18
TRUNCATE TABLE performance_schema.replication_applier_global_filters;
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:21
ALTER TABLE performance_schema.replication_applier_global_filters
   ADD INDEX test_index(filter_name);
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:25
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_global_filters(filter_name);
--#
-- source: suite/perfschema/t/ddl_replication_applier_global_filters.test:28
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_global_filters;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:7
ALTER TABLE performance_schema.replication_applier_status
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:11
TRUNCATE TABLE performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:14
ALTER TABLE performance_schema.replication_applier_status
  ADD INDEX test_index(remaining_delay);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_status(remaining_delay);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:7
ALTER TABLE performance_schema.replication_applier_status_by_coordinator
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:11
TRUNCATE TABLE performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:14
ALTER TABLE performance_schema.replication_applier_status_by_coordinator
  ADD INDEX test_index(thread_id);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_status_by_coordinator(thread_id);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_coordinator.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:7
ALTER TABLE performance_schema.replication_applier_status_by_worker
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:11
TRUNCATE TABLE performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:14
ALTER TABLE performance_schema.replication_applier_status_by_worker
  ADD INDEX test_index(worker_id);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:18
CREATE UNIQUE INDEX test_index ON
  performance_schema.replication_applier_status_by_worker(worker_id);
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/perfschema/t/ddl_replication_applier_status_by_worker.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:7
ALTER TABLE performance_schema.replication_connection_configuration
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:11
TRUNCATE TABLE performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:14
ALTER TABLE performance_schema.replication_connection_configuration
  ADD INDEX test_index(HOST);
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:18
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_connection_configuration(HOST);
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_connection_configuration.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:7
ALTER TABLE performance_schema.replication_connection_status
  ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:11
TRUNCATE TABLE performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:14
ALTER TABLE performance_schema.replication_connection_status
  ADD INDEX test_index(Thread_Id);
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:18
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_connection_status(Thread_Id);
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/ddl_replication_connection_status.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:6
ALTER TABLE performance_schema.replication_group_member_stats
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:10
TRUNCATE TABLE performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:13
ALTER TABLE performance_schema.replication_group_member_stats
  ADD INDEX test_index(Member_Id);
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:17
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_group_member_stats(Member_Id);
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:21
DROP INDEX `PRIMARY`
  ON performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/ddl_replication_group_member_stats.test:24
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:7
ALTER TABLE performance_schema.replication_group_members
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:11
TRUNCATE TABLE performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:14
ALTER TABLE performance_schema.replication_group_members
  ADD INDEX test_index(Member_Id);
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:18
CREATE UNIQUE INDEX test_index
  ON performance_schema.replication_group_members(Member_Id);
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:22
DROP INDEX `PRIMARY`
  ON performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/ddl_replication_group_members.test:25
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:4
alter table performance_schema.rwlock_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:7
truncate table performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:10
ALTER TABLE performance_schema.rwlock_instances ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.rwlock_instances(NAME);
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/ddl_rwlock_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:2
ALTER TABLE performance_schema.session_account_connect_attrs
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:6
TRUNCATE TABLE performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:9
ALTER TABLE performance_schema.session_account_connect_attrs ADD INDEX test_index(ATTR_NAME);
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.session_account_connect_attrs(ATTR_NAME);
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_account_connect_attrs.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:2
ALTER TABLE performance_schema.session_connect_attrs
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:6
TRUNCATE TABLE performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:9
ALTER TABLE performance_schema.session_connect_attrs ADD INDEX test_index(ATTR_NAME);
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.session_connect_attrs(ATTR_NAME);
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_connect_attrs.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/ddl_session_status.test:4
alter table performance_schema.session_status
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_session_status.test:8
truncate table performance_schema.session_status;
--#
-- source: suite/perfschema/t/ddl_session_status.test:11
ALTER TABLE performance_schema.session_status
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_session_status.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.session_status(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_session_status.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.session_status;
--#
-- source: suite/perfschema/t/ddl_session_status.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_status;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:4
alter table performance_schema.session_variables
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:8
truncate table performance_schema.session_variables;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:11
ALTER TABLE performance_schema.session_variables
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_session_variables.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.session_variables(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_session_variables.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.session_variables;
--#
-- source: suite/perfschema/t/ddl_session_variables.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.session_variables;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:4
alter table performance_schema.setup_actors add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:7
drop table if exists test.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:10
create table test.setup_actors as
  select * from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:13
truncate table performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:15
select count(*) from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:17
insert into performance_schema.setup_actors
  select * from test.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:19
drop table test.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:22
ALTER TABLE performance_schema.setup_actors ADD INDEX test_index(HOST);
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:25
CREATE UNIQUE INDEX test_index ON performance_schema.setup_actors(HOST);
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:28
ALTER TABLE performance_schema.setup_actors ADD KEY ENA(ENABLED);
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:31
DROP INDEX `PRIMARY`
  ON performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_actors.test:34
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:4
alter table performance_schema.setup_consumers add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:7
truncate table performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:10
ALTER TABLE performance_schema.setup_consumers ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_consumers(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/ddl_setup_consumers.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:4
alter table performance_schema.setup_instruments add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:7
truncate table performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:10
ALTER TABLE performance_schema.setup_instruments ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_instruments(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/ddl_setup_instruments.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:4
alter table performance_schema.setup_loggers
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:8
truncate table performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:11
ALTER TABLE performance_schema.setup_loggers
  ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.setup_loggers(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_loggers.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:4
ALTER TABLE performance_schema.setup_meters ADD COLUMN foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:7
TRUNCATE TABLE performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:10
ALTER TABLE performance_schema.setup_meters ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_meters(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:16
DROP INDEX `PRIMARY` ON performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/ddl_setup_meters.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:4
alter table performance_schema.setup_metrics add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:7
truncate table performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:10
ALTER TABLE performance_schema.setup_metrics ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_metrics(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:16
DROP INDEX `PRIMARY` ON performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/ddl_setup_metrics.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:4
alter table performance_schema.setup_objects add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:7
drop table if exists test.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:10
create table test.setup_objects as
  select * from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:13
truncate table performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:15
select count(*) from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:17
insert into performance_schema.setup_objects
  select * from test.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:19
drop table test.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:22
ALTER TABLE performance_schema.setup_objects ADD INDEX test_index(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:25
CREATE UNIQUE INDEX test_index ON performance_schema.setup_objects(OBJECT_NAME);
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:28
DROP INDEX `OBJECT`
  ON performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_objects.test:31
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:4
alter table performance_schema.setup_threads add column foo integer;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:7
truncate table performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:10
ALTER TABLE performance_schema.setup_threads ADD INDEX test_index(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.setup_threads(NAME);
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:16
DROP INDEX `PRIMARY` ON performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/ddl_setup_threads.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:4
alter table performance_schema.socket_instances add column foo integer;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:7
truncate table performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:10
ALTER TABLE performance_schema.socket_instances ADD INDEX test_index(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.socket_instances(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/ddl_socket_instances.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:4
alter table performance_schema.socket_summary_by_instance add column foo integer;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:6
truncate table performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:9
ALTER TABLE performance_schema.socket_summary_by_instance ADD INDEX test_index(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.socket_summary_by_instance(FILE_NAME);
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_event_name.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_instance.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_socket_summary_by_instance.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:4
alter table performance_schema.status_by_account
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:7
truncate table performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:10
ALTER TABLE performance_schema.status_by_account
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_account(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:18
DROP INDEX `ACCOUNT`
  ON performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/ddl_status_by_account.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_account;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:4
alter table performance_schema.status_by_host
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:7
truncate table performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:10
ALTER TABLE performance_schema.status_by_host
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_host(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:18
DROP INDEX `HOST`
  ON performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/ddl_status_by_host.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_host;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:4
alter table performance_schema.status_by_thread
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:7
truncate table performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:10
ALTER TABLE performance_schema.status_by_thread
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_thread(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:18
DROP INDEX `PRIMARY`
  ON performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/ddl_status_by_thread.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_thread;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:4
alter table performance_schema.status_by_user
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:7
truncate table performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:10
ALTER TABLE performance_schema.status_by_user
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:14
CREATE UNIQUE INDEX test_index
  ON performance_schema.status_by_user(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:18
DROP INDEX `USER`
  ON performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/ddl_status_by_user.test:21
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.status_by_user;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:4
alter table performance_schema.table_handles add column foo integer;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:7
truncate table performance_schema.table_handles;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:10
ALTER TABLE performance_schema.table_handles ADD INDEX test_index(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_table_handles.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_handles(TIMER_NAME);
--#
-- source: suite/perfschema/t/ddl_table_handles.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.table_handles;
--#
-- source: suite/perfschema/t/ddl_table_handles.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_handles;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:4
alter table performance_schema.temporary_account_locks add column foo integer;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:7
truncate table performance_schema.temporary_account_locks;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:10
ALTER TABLE performance_schema.temporary_account_locks ADD INDEX test_index(LOCKED_SINCE);
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.temporary_account_locks(LOCKED_SINCE);
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:16
DROP INDEX `ACCOUNT`
  ON performance_schema.temporary_account_locks;
--#
-- source: suite/perfschema/t/ddl_temporary_account_locks.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.temporary_account_locks;
--#
-- source: suite/perfschema/t/ddl_threads.test:4
alter table performance_schema.threads add column foo integer;
--#
-- source: suite/perfschema/t/ddl_threads.test:7
truncate table performance_schema.threads;
--#
-- source: suite/perfschema/t/ddl_threads.test:10
ALTER TABLE performance_schema.threads ADD INDEX test_index(PROCESSLIST_ID);
--#
-- source: suite/perfschema/t/ddl_threads.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.threads(PROCESSLIST_ID);
--#
-- source: suite/perfschema/t/ddl_threads.test:16
DROP INDEX `PRIMARY`
  ON performance_schema.threads;
--#
-- source: suite/perfschema/t/ddl_threads.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.threads;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:4
alter table performance_schema.table_io_waits_summary_by_index_usage
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:7
truncate table performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:10
ALTER TABLE performance_schema.table_io_waits_summary_by_index_usage ADD INDEX test_index(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_io_waits_summary_by_index_usage(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:16
DROP INDEX `OBJECT`
  ON performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/ddl_tiws_by_index_usage.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_io_waits_summary_by_index_usage;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:4
alter table performance_schema.table_io_waits_summary_by_table
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:7
truncate table performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:10
ALTER TABLE performance_schema.table_io_waits_summary_by_table ADD INDEX test_index(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_io_waits_summary_by_table(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:16
DROP INDEX `OBJECT`
  ON performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tiws_by_table.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_io_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:2
ALTER TABLE performance_schema.tls_channel_status
  ADD COLUMN foo INTEGER;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:6
TRUNCATE TABLE performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:9
ALTER TABLE performance_schema.tls_channel_status ADD INDEX test_index(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:12
CREATE UNIQUE INDEX test_index ON performance_schema.tls_channel_status(KEY_ID);
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:15
DROP INDEX `PRIMARY`
  ON performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/ddl_tls_channel_status.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.tls_channel_status;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:4
alter table performance_schema.table_lock_waits_summary_by_table
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:7
truncate table performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:10
ALTER TABLE performance_schema.table_lock_waits_summary_by_table ADD INDEX test_index(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.table_lock_waits_summary_by_table(TABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:16
DROP INDEX `OBJECT`
  ON performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_tlws_by_table.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.table_lock_waits_summary_by_table;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:4
alter table performance_schema.user_defined_functions
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:8
truncate table performance_schema.user_defined_functions;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:11
ALTER TABLE performance_schema.user_defined_functions
  ADD INDEX test_index(IP);
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.user_defined_functions(UDF_TYPE);
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.user_defined_functions;
--#
-- source: suite/perfschema/t/ddl_user_defined_functions.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.user_defined_functions;
--#
-- source: suite/perfschema/t/ddl_users.test:4
alter table performance_schema.users
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_users.test:7
truncate table performance_schema.users;
--#
-- source: suite/perfschema/t/ddl_users.test:10
ALTER TABLE performance_schema.users ADD INDEX test_index(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_users.test:13
CREATE UNIQUE INDEX test_index ON performance_schema.users(CURRENT_CONNECTIONS);
--#
-- source: suite/perfschema/t/ddl_users.test:16
DROP INDEX `USER`
  ON performance_schema.users;
--#
-- source: suite/perfschema/t/ddl_users.test:19
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.users;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:4
alter table performance_schema.user_variables_by_thread
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:8
truncate table performance_schema.user_variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:11
ALTER TABLE performance_schema.user_variables_by_thread
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.user_variables_by_thread(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.user_variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_uvar_by_thread.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.user_variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:4
alter table performance_schema.variables_by_thread
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:8
truncate table performance_schema.variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:11
ALTER TABLE performance_schema.variables_by_thread
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.variables_by_thread(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:19
DROP INDEX `PRIMARY`
  ON performance_schema.variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_by_thread.test:22
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.variables_by_thread;
--#
-- source: suite/perfschema/t/ddl_variables_info.test:4
alter table performance_schema.variables_info
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_variables_info.test:8
truncate table performance_schema.variables_info;
--#
-- source: suite/perfschema/t/ddl_variables_info.test:11
ALTER TABLE performance_schema.variables_info
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_info.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.variables_info(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_info.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.variables_info;
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:4
alter table performance_schema.variables_metadata
  add column foo integer;
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:8
truncate table performance_schema.variables_metadata;
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:11
ALTER TABLE performance_schema.variables_metadata
  ADD INDEX test_index(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:15
CREATE UNIQUE INDEX test_index
  ON performance_schema.variables_metadata(VARIABLE_NAME);
--#
-- source: suite/perfschema/t/ddl_variables_metadata.test:18
CREATE TABLE test.create_select
  AS SELECT * from performance_schema.variables_metadata;
--#
-- source: suite/perfschema/t/digest_insert_race.test:27
SET DEBUG_SYNC='now WAIT_FOR not_found';
--#
-- source: suite/perfschema/t/digest_insert_race.test:31
select "Con2";
--#
-- source: suite/perfschema/t/digest_insert_race.test:45
SELECT schema_name, digest, digest_text, count_star
  FROM performance_schema.events_statements_summary_by_digest USE INDEX()
  where schema_name = 'test';
--#
-- source: suite/perfschema/t/digest_insert_race.test:52
SELECT schema_name, digest, digest_text, count_star
  FROM performance_schema.events_statements_summary_by_digest
  WHERE schema_name = 'test';
--#
-- source: suite/perfschema/t/digest_null_literal.test:15
select NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:16
select NULL FROM DUAL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:17
select NULL, NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:18
select NULL, NULL, NULL, 1, 2, 3, NULL, NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:20
select 1 IS NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:21
select 2 IS NOT NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:22
select 1 IS NULL, 2 IS NULL, 3 IS NOT NULL, 4 IS NOT NULL;
--#
-- source: suite/perfschema/t/digest_null_literal.test:24
create table foo (a int DEFAULT NULL, b int NOT NULL DEFAULT 1, c int NOT NULL);
--#
-- source: suite/perfschema/t/digest_null_literal.test:25
drop table foo;
--#
-- source: suite/perfschema/t/digest_null_literal.test:29
SELECT SCHEMA_NAME, DIGEST_TEXT, COUNT_STAR
  FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:20
SELECT SCHEMA_NAME, DIGEST, DIGEST_TEXT, COUNT_STAR, SUM_ROWS_AFFECTED, SUM_WARNINGS,
       SUM_ERRORS FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:24
SHOW GLOBAL VARIABLES LIKE "performance_schema_digests_size";
--#
-- source: suite/perfschema/t/digest_table_full.test:25
SELECT COUNT(*) FROM performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:27
select count(*)
  from performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/digest_table_full.test:30
select SCHEMA_NAME, DIGEST IS NULL, BUCKET_NUMBER
  from performance_schema.events_statements_histogram_by_digest
  where BUCKET_NUMBER= 1;
--#
-- source: suite/perfschema/t/digest_view.test:11
CREATE TABLE test.v1 (a int, b int);
--#
-- source: suite/perfschema/t/digest_view.test:12
INSERT INTO test.v1 VALUES (1, 100), (2, 200), (3, 300);
--#
-- source: suite/perfschema/t/digest_view.test:14
CREATE TABLE test.t1 (a int, b int);
--#
-- source: suite/perfschema/t/digest_view.test:15
INSERT INTO test.t1 VALUES (1, 100), (2, 200), (3, 300);
--#
-- source: suite/perfschema/t/digest_view.test:17
ANALYZE TABLE v1, t1;
--#
-- source: suite/perfschema/t/digest_view.test:31
EXPLAIN SELECT * from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:32
EXPLAIN SELECT * from test.v1 where a = 1;
--#
-- source: suite/perfschema/t/digest_view.test:33
EXPLAIN SELECT * from test.v1 where b > 100;
--#
-- source: suite/perfschema/t/digest_view.test:34
EXPLAIN SELECT a, b from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:35
EXPLAIN SELECT b, a from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:38
SELECT * from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:39
SELECT * from test.v1 where a = 1;
--#
-- source: suite/perfschema/t/digest_view.test:40
SELECT * from test.v1 where b > 100;
--#
-- source: suite/perfschema/t/digest_view.test:41
SELECT a, b from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:42
SELECT b, a from test.v1;
--#
-- source: suite/perfschema/t/digest_view.test:48
SELECT SCHEMA_NAME, DIGEST, DIGEST_TEXT, COUNT_STAR, QUERY_SAMPLE_TEXT
  FROM performance_schema.events_statements_summary_by_digest
  ORDER BY DIGEST_TEXT;
--#
-- source: suite/perfschema/t/digest_view.test:52
DROP TABLE test.v1;
--#
-- source: suite/perfschema/t/dml_accounts.test:4
select * from performance_schema.accounts
  limit 1;
--#
-- source: suite/perfschema/t/dml_accounts.test:7
select * from performance_schema.accounts
  where user='FOO' or host='BAR';
--#
-- source: suite/perfschema/t/dml_accounts.test:12
insert into performance_schema.accounts
  set user='FOO', host='BAR',
  current_connections=1, total_connections=2;
--#
-- source: suite/perfschema/t/dml_accounts.test:17
update performance_schema.accounts
  set current_connections=12;
--#
-- source: suite/perfschema/t/dml_accounts.test:21
update performance_schema.accounts
  set current_connections=12 where host like "FOO";
--#
-- source: suite/perfschema/t/dml_accounts.test:25
delete from performance_schema.accounts
  where total_connections=1;
--#
-- source: suite/perfschema/t/dml_accounts.test:29
delete from performance_schema.accounts;
--#
-- source: suite/perfschema/t/dml_accounts.test:32
LOCK TABLES performance_schema.accounts READ;
--#
-- source: suite/perfschema/t/dml_accounts.test:36
LOCK TABLES performance_schema.accounts WRITE;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:4
select * from performance_schema.cond_instances limit 1;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:6
select * from performance_schema.cond_instances
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_cond_instances.test:11
insert into performance_schema.cond_instances
  set name='FOO', object_instance_begin=12;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:15
update performance_schema.cond_instances
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_cond_instances.test:19
delete from performance_schema.cond_instances
  where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_cond_instances.test:23
delete from performance_schema.cond_instances;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:26
LOCK TABLES performance_schema.cond_instances READ;
--#
-- source: suite/perfschema/t/dml_cond_instances.test:30
LOCK TABLES performance_schema.cond_instances WRITE;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:4
select * from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:7
select * from performance_schema.data_lock_waits
  where blocking_thread_id='foo';
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:11
insert into performance_schema.data_lock_waits
  set blocking_engine='FOO', blocking_thread_id=1;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:15
update performance_schema.data_lock_waits
  set blocking_thread_id=12 where blocking_engine='foo';
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:19
delete from performance_schema.data_lock_waits;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:22
delete from performance_schema.data_lock_waits
  where blocking_engine='CYCLE';
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:26
LOCK TABLES performance_schema.data_lock_waits READ;
--#
-- source: suite/perfschema/t/dml_data_lock_waits.test:30
LOCK TABLES performance_schema.data_lock_waits WRITE;
--#
-- source: suite/perfschema/t/dml_data_locks.test:4
select * from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/dml_data_locks.test:7
select * from performance_schema.data_locks
  where object_name='foo';
--#
-- source: suite/perfschema/t/dml_data_locks.test:11
insert into performance_schema.data_locks
  set object_name='FOO', thread_id=1;
--#
-- source: suite/perfschema/t/dml_data_locks.test:15
update performance_schema.data_locks
  set thread_id=12 where object_name='foo';
--#
-- source: suite/perfschema/t/dml_data_locks.test:19
delete from performance_schema.data_locks;
--#
-- source: suite/perfschema/t/dml_data_locks.test:22
delete from performance_schema.data_locks
  where lock_mode='CYCLE';
--#
-- source: suite/perfschema/t/dml_data_locks.test:26
LOCK TABLES performance_schema.data_locks READ;
--#
-- source: suite/perfschema/t/dml_data_locks.test:30
LOCK TABLES performance_schema.data_locks WRITE;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:4
select * from performance_schema.events_errors_summary_by_account_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:6
select * from performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:10
insert into performance_schema.events_errors_summary_by_account_by_error
  set error_name='FOO', user='BAR', host='BAZ',
  sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:15
update performance_schema.events_errors_summary_by_account_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:19
update performance_schema.events_errors_summary_by_account_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:23
delete from performance_schema.events_errors_summary_by_account_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:27
delete from performance_schema.events_errors_summary_by_account_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:30
LOCK TABLES performance_schema.events_errors_summary_by_account_by_error READ;
--#
-- source: suite/perfschema/t/dml_ees_by_account_by_error.test:34
LOCK TABLES performance_schema.events_errors_summary_by_account_by_error WRITE;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:4
select * from performance_schema.events_errors_summary_by_host_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:6
select * from performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:10
insert into performance_schema.events_errors_summary_by_host_by_error
  set error_name='FOO', sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:14
update performance_schema.events_errors_summary_by_host_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:18
update performance_schema.events_errors_summary_by_host_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:22
delete from performance_schema.events_errors_summary_by_host_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:26
delete from performance_schema.events_errors_summary_by_host_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:29
LOCK TABLES performance_schema.events_errors_summary_by_host_by_error READ;
--#
-- source: suite/perfschema/t/dml_ees_by_host_by_error.test:33
LOCK TABLES performance_schema.events_errors_summary_by_host_by_error WRITE;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:4
select * from performance_schema.events_errors_summary_by_thread_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:6
select * from performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:10
insert into performance_schema.events_errors_summary_by_thread_by_error
  set error_name='FOO', thread_id=1,
  sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:15
update performance_schema.events_errors_summary_by_thread_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:19
update performance_schema.events_errors_summary_by_thread_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:23
delete from performance_schema.events_errors_summary_by_thread_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:27
delete from performance_schema.events_errors_summary_by_thread_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:30
LOCK TABLES performance_schema.events_errors_summary_by_thread_by_error READ;
--#
-- source: suite/perfschema/t/dml_ees_by_thread_by_error.test:34
LOCK TABLES performance_schema.events_errors_summary_by_thread_by_error WRITE;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:4
select * from performance_schema.events_errors_summary_by_user_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:6
select * from performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:10
insert into performance_schema.events_errors_summary_by_user_by_error
  set user='BAR', sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:14
update performance_schema.events_errors_summary_by_user_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:18
update performance_schema.events_errors_summary_by_user_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:22
delete from performance_schema.events_errors_summary_by_user_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:26
delete from performance_schema.events_errors_summary_by_user_by_error;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:29
LOCK TABLES performance_schema.events_errors_summary_by_user_by_error READ;
--#
-- source: suite/perfschema/t/dml_ees_by_user_by_error.test:33
LOCK TABLES performance_schema.events_errors_summary_by_user_by_error WRITE;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:4
select * from performance_schema.events_errors_summary_global_by_error limit 1;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:6
select * from performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:10
insert into performance_schema.events_errors_summary_global_by_error
  set error_name='FOO', sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:14
update performance_schema.events_errors_summary_global_by_error
  set sum_error_raised=12;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:18
update performance_schema.events_errors_summary_global_by_error
  set sum_error_raised=12 where error_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:22
delete from performance_schema.events_errors_summary_global_by_error
  where sum_error_raised=1;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:26
delete from performance_schema.events_errors_summary_global_by_error;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:29
LOCK TABLES performance_schema.events_errors_summary_global_by_error READ;
--#
-- source: suite/perfschema/t/dml_ees_global_by_error.test:33
LOCK TABLES performance_schema.events_errors_summary_global_by_error WRITE;
--#
-- source: suite/perfschema/t/dml_error_log.test:3
SELECT * FROM performance_schema.error_log
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_error_log.test:6
SELECT * FROM performance_schema.error_log
 WHERE error_code="MY-014069"
    OR data LIKE "% MySQL Server - start. %"
 LIMIT 1;
--#
-- source: suite/perfschema/t/dml_error_log.test:14
INSERT INTO performance_schema.error_log
   SET logged=0,thread_id=0,prio="System",error_code="MY-123456",
       subsystem="Server",data="This is a test. One that should fail.";
--#
-- source: suite/perfschema/t/dml_error_log.test:23
UPDATE performance_schema.error_log
   SET subsystem='Server';
--#
-- source: suite/perfschema/t/dml_error_log.test:27
UPDATE performance_schema.error_log
   SET subsystem='Server' WHERE prio!='System';
--#
-- source: suite/perfschema/t/dml_error_log.test:32
DELETE FROM performance_schema.error_log
  WHERE subsystem='Server';
--#
-- source: suite/perfschema/t/dml_error_log.test:36
DELETE FROM performance_schema.error_log;
--#
-- source: suite/perfschema/t/dml_error_log.test:41
LOCK TABLES performance_schema.error_log READ;
--#
-- source: suite/perfschema/t/dml_error_log.test:45
LOCK TABLES performance_schema.error_log WRITE;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_account_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:18
update performance_schema.events_stages_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:22
update performance_schema.events_stages_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:33
LOCK TABLES performance_schema.events_stages_summary_by_account_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esgs_by_account_by_event_name.test:37
LOCK TABLES performance_schema.events_stages_summary_by_account_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_host_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:18
update performance_schema.events_stages_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:22
update performance_schema.events_stages_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:33
LOCK TABLES performance_schema.events_stages_summary_by_host_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esgs_by_host_by_event_name.test:37
LOCK TABLES performance_schema.events_stages_summary_by_host_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_thread_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:18
update performance_schema.events_stages_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:22
update performance_schema.events_stages_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:33
LOCK TABLES performance_schema.events_stages_summary_by_thread_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esgs_by_thread_by_event_name.test:37
LOCK TABLES performance_schema.events_stages_summary_by_thread_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:4
select * from performance_schema.events_stages_summary_by_user_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:7
select * from performance_schema.events_stages_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:12
insert into performance_schema.events_stages_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:18
update performance_schema.events_stages_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:22
update performance_schema.events_stages_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:26
delete from performance_schema.events_stages_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:30
delete from performance_schema.events_stages_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:33
LOCK TABLES performance_schema.events_stages_summary_by_user_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esgs_by_user_by_event_name.test:37
LOCK TABLES performance_schema.events_stages_summary_by_user_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:4
select * from performance_schema.events_stages_summary_global_by_event_name
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:7
select * from performance_schema.events_stages_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:12
insert into performance_schema.events_stages_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:17
update performance_schema.events_stages_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:21
update performance_schema.events_stages_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:25
delete from performance_schema.events_stages_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:29
delete from performance_schema.events_stages_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:32
LOCK TABLES performance_schema.events_stages_summary_global_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esgs_global_by_event_name.test:36
LOCK TABLES performance_schema.events_stages_summary_global_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:4
select * from performance_schema.events_statements_histogram_by_digest
  where digest like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:7
select * from performance_schema.events_statements_histogram_by_digest
  where digest='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:12
insert into performance_schema.events_statements_histogram_by_digest
  set digest='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:17
update performance_schema.events_statements_histogram_by_digest
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:21
update performance_schema.events_statements_histogram_by_digest
  set count_star=12 where digest like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:25
delete from performance_schema.events_statements_histogram_by_digest
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:29
delete from performance_schema.events_statements_histogram_by_digest;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:32
LOCK TABLES performance_schema.events_statements_histogram_by_digest READ;
--#
-- source: suite/perfschema/t/dml_esmh_by_digest.test:36
LOCK TABLES performance_schema.events_statements_histogram_by_digest WRITE;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:4
select * from performance_schema.events_statements_histogram_global
  where bucket_number = 1000 limit 1;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:7
select * from performance_schema.events_statements_histogram_global
  where count_bucket=0;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:12
insert into performance_schema.events_statements_histogram_global
  set digest='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:17
update performance_schema.events_statements_histogram_global
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:21
update performance_schema.events_statements_histogram_global
  set count_star=12 where digest like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esmh_global.test:25
delete from performance_schema.events_statements_histogram_global
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:29
delete from performance_schema.events_statements_histogram_global;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:32
LOCK TABLES performance_schema.events_statements_histogram_global READ;
--#
-- source: suite/perfschema/t/dml_esmh_global.test:36
LOCK TABLES performance_schema.events_statements_histogram_global WRITE;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_account_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:18
update performance_schema.events_statements_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:22
update performance_schema.events_statements_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:33
LOCK TABLES performance_schema.events_statements_summary_by_account_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esms_by_account_by_event_name.test:37
LOCK TABLES performance_schema.events_statements_summary_by_account_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:4
select * from performance_schema.events_statements_summary_by_digest
  where digest like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:7
select * from performance_schema.events_statements_summary_by_digest
  where digest='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:12
insert into performance_schema.events_statements_summary_by_digest
  set digest='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:17
update performance_schema.events_statements_summary_by_digest
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:21
update performance_schema.events_statements_summary_by_digest
  set count_star=12 where digest like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:25
delete from performance_schema.events_statements_summary_by_digest
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:29
delete from performance_schema.events_statements_summary_by_digest;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:32
LOCK TABLES performance_schema.events_statements_summary_by_digest READ;
--#
-- source: suite/perfschema/t/dml_esms_by_digest.test:36
LOCK TABLES performance_schema.events_statements_summary_by_digest WRITE;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_host_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:18
update performance_schema.events_statements_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:22
update performance_schema.events_statements_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:33
LOCK TABLES performance_schema.events_statements_summary_by_host_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esms_by_host_by_event_name.test:37
LOCK TABLES performance_schema.events_statements_summary_by_host_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:7
select * from performance_schema.events_statements_summary_by_program
  where object_name like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:10
select * from performance_schema.events_statements_summary_by_program
  where object_name='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:15
insert into performance_schema.events_statements_summary_by_program
  set object_name='XXYYZZ', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:20
update performance_schema.events_statements_summary_by_program
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:24
update performance_schema.events_statements_summary_by_program
  set count_star=12 where object_name like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:28
delete from performance_schema.events_statements_summary_by_program
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:32
delete from performance_schema.events_statements_summary_by_program;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:35
LOCK TABLES performance_schema.events_statements_summary_by_program READ;
--#
-- source: suite/perfschema/t/dml_esms_by_program.test:39
LOCK TABLES performance_schema.events_statements_summary_by_program WRITE;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_thread_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:18
update performance_schema.events_statements_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:22
update performance_schema.events_statements_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:33
LOCK TABLES performance_schema.events_statements_summary_by_thread_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esms_by_thread_by_event_name.test:37
LOCK TABLES performance_schema.events_statements_summary_by_thread_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:4
select * from performance_schema.events_statements_summary_by_user_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:7
select * from performance_schema.events_statements_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:12
insert into performance_schema.events_statements_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:18
update performance_schema.events_statements_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:22
update performance_schema.events_statements_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:26
delete from performance_schema.events_statements_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:30
delete from performance_schema.events_statements_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:33
LOCK TABLES performance_schema.events_statements_summary_by_user_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esms_by_user_by_event_name.test:37
LOCK TABLES performance_schema.events_statements_summary_by_user_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:4
select * from performance_schema.events_statements_summary_global_by_event_name
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:7
select * from performance_schema.events_statements_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:12
insert into performance_schema.events_statements_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:17
update performance_schema.events_statements_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:21
update performance_schema.events_statements_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:25
delete from performance_schema.events_statements_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:29
delete from performance_schema.events_statements_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:32
LOCK TABLES performance_schema.events_statements_summary_global_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_esms_global_by_event_name.test:36
LOCK TABLES performance_schema.events_statements_summary_global_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_account_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:18
update performance_schema.events_transactions_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:22
update performance_schema.events_transactions_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:33
LOCK TABLES performance_schema.events_transactions_summary_by_account_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ets_by_account_by_event_name.test:37
LOCK TABLES performance_schema.events_transactions_summary_by_account_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_host_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:18
update performance_schema.events_transactions_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:22
update performance_schema.events_transactions_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:33
LOCK TABLES performance_schema.events_transactions_summary_by_host_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ets_by_host_by_event_name.test:37
LOCK TABLES performance_schema.events_transactions_summary_by_host_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_thread_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:18
update performance_schema.events_transactions_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:22
update performance_schema.events_transactions_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:33
LOCK TABLES performance_schema.events_transactions_summary_by_thread_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ets_by_thread_by_event_name.test:37
LOCK TABLES performance_schema.events_transactions_summary_by_thread_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:4
select * from performance_schema.events_transactions_summary_by_user_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:7
select * from performance_schema.events_transactions_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:12
insert into performance_schema.events_transactions_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:18
update performance_schema.events_transactions_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:22
update performance_schema.events_transactions_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:26
delete from performance_schema.events_transactions_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:30
delete from performance_schema.events_transactions_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:33
LOCK TABLES performance_schema.events_transactions_summary_by_user_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ets_by_user_by_event_name.test:37
LOCK TABLES performance_schema.events_transactions_summary_by_user_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:4
select * from performance_schema.events_transactions_summary_global_by_event_name
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:7
select * from performance_schema.events_transactions_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:12
insert into performance_schema.events_transactions_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:17
update performance_schema.events_transactions_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:21
update performance_schema.events_transactions_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:25
delete from performance_schema.events_transactions_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:29
delete from performance_schema.events_transactions_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:32
LOCK TABLES performance_schema.events_transactions_summary_global_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ets_global_by_event_name.test:36
LOCK TABLES performance_schema.events_transactions_summary_global_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:4
select * from performance_schema.events_stages_current
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:7
select * from performance_schema.events_stages_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:12
insert into performance_schema.events_stages_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:17
update performance_schema.events_stages_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:21
update performance_schema.events_stages_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:25
delete from performance_schema.events_stages_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:29
delete from performance_schema.events_stages_current;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:32
LOCK TABLES performance_schema.events_stages_current READ;
--#
-- source: suite/perfschema/t/dml_events_stages_current.test:36
LOCK TABLES performance_schema.events_stages_current WRITE;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:4
select * from performance_schema.events_stages_history
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:7
select * from performance_schema.events_stages_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:10
select * from performance_schema.events_stages_history
  where event_name like 'stage/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:13
select * from performance_schema.events_stages_history
  where event_name like 'stage/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:18
insert into performance_schema.events_stages_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:23
update performance_schema.events_stages_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:27
update performance_schema.events_stages_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:31
delete from performance_schema.events_stages_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:35
delete from performance_schema.events_stages_history;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:38
LOCK TABLES performance_schema.events_stages_history READ;
--#
-- source: suite/perfschema/t/dml_events_stages_history.test:42
LOCK TABLES performance_schema.events_stages_history WRITE;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:4
select * from performance_schema.events_stages_history_long
  where event_name like 'stage/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:7
select * from performance_schema.events_stages_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:10
select * from performance_schema.events_stages_history_long
  where event_name like 'stage/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:13
select * from performance_schema.events_stages_history_long
  where event_name like 'stage/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:18
insert into performance_schema.events_stages_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:23
update performance_schema.events_stages_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:27
update performance_schema.events_stages_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:31
delete from performance_schema.events_stages_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:35
delete from performance_schema.events_stages_history_long;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:38
LOCK TABLES performance_schema.events_stages_history_long READ;
--#
-- source: suite/perfschema/t/dml_events_stages_history_long.test:42
LOCK TABLES performance_schema.events_stages_history_long WRITE;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:4
select * from performance_schema.events_statements_current
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:7
select * from performance_schema.events_statements_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:12
insert into performance_schema.events_statements_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:17
update performance_schema.events_statements_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:21
update performance_schema.events_statements_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:25
delete from performance_schema.events_statements_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:29
delete from performance_schema.events_statements_current;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:32
LOCK TABLES performance_schema.events_statements_current READ;
--#
-- source: suite/perfschema/t/dml_events_statements_current.test:36
LOCK TABLES performance_schema.events_statements_current WRITE;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:4
select * from performance_schema.events_statements_history
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:7
select * from performance_schema.events_statements_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:10
select * from performance_schema.events_statements_history
  where event_name like 'statement/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:13
select * from performance_schema.events_statements_history
  where event_name like 'statement/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:18
insert into performance_schema.events_statements_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:23
update performance_schema.events_statements_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:27
update performance_schema.events_statements_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:31
delete from performance_schema.events_statements_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:35
delete from performance_schema.events_statements_history;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:38
LOCK TABLES performance_schema.events_statements_history READ;
--#
-- source: suite/perfschema/t/dml_events_statements_history.test:42
LOCK TABLES performance_schema.events_statements_history WRITE;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:4
select * from performance_schema.events_statements_history_long
  where event_name like 'statement/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:7
select * from performance_schema.events_statements_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:10
select * from performance_schema.events_statements_history_long
  where event_name like 'statement/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:13
select * from performance_schema.events_statements_history_long
  where event_name like 'statement/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:18
insert into performance_schema.events_statements_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:23
update performance_schema.events_statements_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:27
update performance_schema.events_statements_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:31
delete from performance_schema.events_statements_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:35
delete from performance_schema.events_statements_history_long;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:38
LOCK TABLES performance_schema.events_statements_history_long READ;
--#
-- source: suite/perfschema/t/dml_events_statements_history_long.test:42
LOCK TABLES performance_schema.events_statements_history_long WRITE;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:4
select * from performance_schema.events_transactions_current
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:7
select * from performance_schema.events_transactions_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:12
insert into performance_schema.events_transactions_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:17
update performance_schema.events_transactions_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:21
update performance_schema.events_transactions_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:25
delete from performance_schema.events_transactions_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:29
delete from performance_schema.events_transactions_current;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:32
LOCK TABLES performance_schema.events_transactions_current READ;
--#
-- source: suite/perfschema/t/dml_events_transactions_current.test:36
LOCK TABLES performance_schema.events_transactions_current WRITE;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:4
select * from performance_schema.events_transactions_history
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:7
select * from performance_schema.events_transactions_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:10
select * from performance_schema.events_transactions_history
  where event_name in ('transaction') order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:13
select * from performance_schema.events_transactions_history
  where event_name in ('transaction') order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:18
insert into performance_schema.events_transactions_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:23
update performance_schema.events_transactions_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:27
update performance_schema.events_transactions_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:31
delete from performance_schema.events_transactions_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:35
delete from performance_schema.events_transactions_history;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:38
LOCK TABLES performance_schema.events_transactions_history READ;
--#
-- source: suite/perfschema/t/dml_events_transactions_history.test:42
LOCK TABLES performance_schema.events_transactions_history WRITE;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:4
select * from performance_schema.events_transactions_history_long
  where event_name in ('transaction') limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:7
select * from performance_schema.events_transactions_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:10
select * from performance_schema.events_transactions_history_long
  where event_name in ('transaction') order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:13
select * from performance_schema.events_transactions_history_long
  where event_name in ('transaction') order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:18
insert into performance_schema.events_transactions_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:23
update performance_schema.events_transactions_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:27
update performance_schema.events_transactions_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:31
delete from performance_schema.events_transactions_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:35
delete from performance_schema.events_transactions_history_long;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:38
LOCK TABLES performance_schema.events_transactions_history_long READ;
--#
-- source: suite/perfschema/t/dml_events_transactions_history_long.test:42
LOCK TABLES performance_schema.events_transactions_history_long WRITE;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:4
select * from performance_schema.events_waits_current
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:7
select * from performance_schema.events_waits_current
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:12
insert into performance_schema.events_waits_current
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:17
update performance_schema.events_waits_current
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:21
update performance_schema.events_waits_current
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:25
delete from performance_schema.events_waits_current
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:29
delete from performance_schema.events_waits_current;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:32
LOCK TABLES performance_schema.events_waits_current READ;
--#
-- source: suite/perfschema/t/dml_events_waits_current.test:36
LOCK TABLES performance_schema.events_waits_current WRITE;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:4
select * from performance_schema.events_waits_history
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:7
select * from performance_schema.events_waits_history
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:10
select * from performance_schema.events_waits_history
  where event_name like 'Wait/Synch/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:13
select * from performance_schema.events_waits_history
  where event_name like 'Wait/Synch/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:18
insert into performance_schema.events_waits_history
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:23
update performance_schema.events_waits_history
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:27
update performance_schema.events_waits_history
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:31
delete from performance_schema.events_waits_history
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:35
delete from performance_schema.events_waits_history;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:38
LOCK TABLES performance_schema.events_waits_history READ;
--#
-- source: suite/perfschema/t/dml_events_waits_history.test:42
LOCK TABLES performance_schema.events_waits_history WRITE;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:4
select * from performance_schema.events_waits_history_long
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:7
select * from performance_schema.events_waits_history_long
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:10
select * from performance_schema.events_waits_history_long
  where event_name like 'Wait/Synch/%' order by timer_wait limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:13
select * from performance_schema.events_waits_history_long
  where event_name like 'Wait/Synch/%' order by timer_wait desc limit 1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:18
insert into performance_schema.events_waits_history_long
  set thread_id='1', event_id=1,
  event_name='FOO', timer_start=1, timer_end=2, timer_wait=3;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:23
update performance_schema.events_waits_history_long
  set timer_start=12;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:27
update performance_schema.events_waits_history_long
  set timer_start=12 where thread_id=0;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:31
delete from performance_schema.events_waits_history_long
  where thread_id=1;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:35
delete from performance_schema.events_waits_history_long;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:38
LOCK TABLES performance_schema.events_waits_history_long READ;
--#
-- source: suite/perfschema/t/dml_events_waits_history_long.test:42
LOCK TABLES performance_schema.events_waits_history_long WRITE;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_account_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:11
insert into performance_schema.events_waits_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:17
update performance_schema.events_waits_summary_by_account_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:21
update performance_schema.events_waits_summary_by_account_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:25
delete from performance_schema.events_waits_summary_by_account_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:29
delete from performance_schema.events_waits_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:32
LOCK TABLES performance_schema.events_waits_summary_by_account_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ews_by_account_by_event_name.test:36
LOCK TABLES performance_schema.events_waits_summary_by_account_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_host_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:11
insert into performance_schema.events_waits_summary_by_host_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:17
update performance_schema.events_waits_summary_by_host_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:21
update performance_schema.events_waits_summary_by_host_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:25
delete from performance_schema.events_waits_summary_by_host_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:29
delete from performance_schema.events_waits_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:32
LOCK TABLES performance_schema.events_waits_summary_by_host_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ews_by_host_by_event_name.test:36
LOCK TABLES performance_schema.events_waits_summary_by_host_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:4
select * from performance_schema.events_waits_summary_by_instance
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:7
select * from performance_schema.events_waits_summary_by_instance
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:10
select * from performance_schema.events_waits_summary_by_instance
  order by count_star limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:13
select * from performance_schema.events_waits_summary_by_instance
  order by count_star desc limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:16
select * from performance_schema.events_waits_summary_by_instance
  where min_timer_wait > 0 order by count_star limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:19
select * from performance_schema.events_waits_summary_by_instance
  where min_timer_wait > 0 order by count_star desc limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:24
insert into performance_schema.events_waits_summary_by_instance
  set event_name='FOO', object_instance_begin=0,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:30
update performance_schema.events_waits_summary_by_instance
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:34
update performance_schema.events_waits_summary_by_instance
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:38
delete from performance_schema.events_waits_summary_by_instance
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:42
delete from performance_schema.events_waits_summary_by_instance;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:45
LOCK TABLES performance_schema.events_waits_summary_by_instance READ;
--#
-- source: suite/perfschema/t/dml_ews_by_instance.test:49
LOCK TABLES performance_schema.events_waits_summary_by_instance WRITE;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_thread_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:12
insert into performance_schema.events_waits_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:18
update performance_schema.events_waits_summary_by_thread_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:22
update performance_schema.events_waits_summary_by_thread_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:26
delete from performance_schema.events_waits_summary_by_thread_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:30
delete from performance_schema.events_waits_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:33
LOCK TABLES performance_schema.events_waits_summary_by_thread_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ews_by_thread_by_event_name.test:37
LOCK TABLES performance_schema.events_waits_summary_by_thread_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:4
select * from performance_schema.events_waits_summary_by_user_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:7
select * from performance_schema.events_waits_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:11
insert into performance_schema.events_waits_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:17
update performance_schema.events_waits_summary_by_user_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:21
update performance_schema.events_waits_summary_by_user_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:25
delete from performance_schema.events_waits_summary_by_user_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:29
delete from performance_schema.events_waits_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:32
LOCK TABLES performance_schema.events_waits_summary_by_user_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ews_by_user_by_event_name.test:36
LOCK TABLES performance_schema.events_waits_summary_by_user_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:4
select * from performance_schema.events_waits_summary_global_by_event_name
  where event_name like 'Wait/Synch/%' limit 1;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:7
select * from performance_schema.events_waits_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:12
insert into performance_schema.events_waits_summary_global_by_event_name
  set event_name='FOO', count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:17
update performance_schema.events_waits_summary_global_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:21
update performance_schema.events_waits_summary_global_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:25
delete from performance_schema.events_waits_summary_global_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:29
delete from performance_schema.events_waits_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:32
LOCK TABLES performance_schema.events_waits_summary_global_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_ews_global_by_event_name.test:36
LOCK TABLES performance_schema.events_waits_summary_global_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_file_instances.test:4
select * from performance_schema.file_instances limit 1;
--#
-- source: suite/perfschema/t/dml_file_instances.test:6
select * from performance_schema.file_instances
  where file_name='FOO';
--#
-- source: suite/perfschema/t/dml_file_instances.test:11
insert into performance_schema.file_instances
  set file_name='FOO', event_name='BAR', open_count=12;
--#
-- source: suite/perfschema/t/dml_file_instances.test:15
update performance_schema.file_instances
  set file_name='FOO';
--#
-- source: suite/perfschema/t/dml_file_instances.test:19
delete from performance_schema.file_instances
  where event_name like "wait/%";
--#
-- source: suite/perfschema/t/dml_file_instances.test:23
delete from performance_schema.file_instances;
--#
-- source: suite/perfschema/t/dml_file_instances.test:26
LOCK TABLES performance_schema.file_instances READ;
--#
-- source: suite/perfschema/t/dml_file_instances.test:30
LOCK TABLES performance_schema.file_instances WRITE;
--#
-- source: suite/perfschema/t/dml_file_instances.test:38
CREATE DATABASE db_26152751;
--#
-- source: suite/perfschema/t/dml_file_instances.test:39
USE db_26152751;
--#
-- source: suite/perfschema/t/dml_file_instances.test:41
SELECT FILE_NAME FROM performance_schema.file_instances WHERE FILE_NAME LIKE "%t_db_26152751%";
--#
-- source: suite/perfschema/t/dml_file_instances.test:43
CREATE TABLE t_db_26152751 (a INT) ENGINE=INNODB;
--#
-- source: suite/perfschema/t/dml_file_instances.test:48
RENAME TABLE t_db_26152751 to t_db_26152751_new;
--#
-- source: suite/perfschema/t/dml_file_instances.test:53
RENAME TABLE t_db_26152751_new to t_db_26152751;
--#
-- source: suite/perfschema/t/dml_file_instances.test:58
ALTER TABLE t_db_26152751 ADD COLUMN b INT;
--#
-- source: suite/perfschema/t/dml_file_instances.test:63
DROP TABLE t_db_26152751;
--#
-- source: suite/perfschema/t/dml_file_instances.test:67
DROP DATABASE db_26152751;
--#
-- source: suite/perfschema/t/dml_file_instances_myisam.test:45
CREATE TABLE t_db_26152751 (a INT) ENGINE=MYISAM;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:4
select * from performance_schema.file_summary_by_event_name
  where event_name like 'Wait/io/%' limit 1;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:7
select * from performance_schema.file_summary_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:12
insert into performance_schema.file_summary_by_event_name
  set event_name='FOO', count_read=1, count_write=2,
  sum_number_of_bytes_read=4, sum_number_of_bytes_write=5;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:17
update performance_schema.file_summary_by_event_name
  set count_read=12;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:21
update performance_schema.file_summary_by_event_name
  set count_write=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:25
delete from performance_schema.file_summary_by_event_name
  where count_read=1;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:29
delete from performance_schema.file_summary_by_event_name;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:32
LOCK TABLES performance_schema.file_summary_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_fs_by_event_name.test:36
LOCK TABLES performance_schema.file_summary_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:4
select * from performance_schema.file_summary_by_instance
  where event_name like 'Wait/io/%' limit 1;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:7
select * from performance_schema.file_summary_by_instance
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:12
insert into performance_schema.file_summary_by_instance
  set event_name='FOO', count_read=1, count_write=2,
  sum_number_of_bytes_read=4, sum_number_of_bytes_write=5;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:17
update performance_schema.file_summary_by_instance
  set count_read=12;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:21
update performance_schema.file_summary_by_instance
  set count_write=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:25
delete from performance_schema.file_summary_by_instance
  where count_read=1;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:29
delete from performance_schema.file_summary_by_instance;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:32
LOCK TABLES performance_schema.file_summary_by_instance READ;
--#
-- source: suite/perfschema/t/dml_fs_by_instance.test:36
LOCK TABLES performance_schema.file_summary_by_instance WRITE;
--#
-- source: suite/perfschema/t/dml_global_status.test:4
select * from performance_schema.global_status
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_global_status.test:7
select * from performance_schema.global_status
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_global_status.test:12
insert into performance_schema.global_status
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_status.test:16
update performance_schema.global_status
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_status.test:20
delete from performance_schema.global_status
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_global_status.test:24
delete from performance_schema.global_status;
--#
-- source: suite/perfschema/t/dml_global_status.test:27
LOCK TABLES performance_schema.global_status READ;
--#
-- source: suite/perfschema/t/dml_global_status.test:31
LOCK TABLES performance_schema.global_status WRITE;
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:4
select * from performance_schema.global_variable_attributes
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:7
select * from performance_schema.global_variable_attributes
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:12
insert into performance_schema.global_variable_attributes
  set variable_name='FOO', attr_name='BAR';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:16
insert into performance_schema.global_variable_attributes
  set variable_name='FOO', attr_name='BAR', attr_value='BAZ';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:20
update performance_schema.global_variable_attributes
  set variable_name='FOO', attr_value='BAZ';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:24
delete from performance_schema.global_variable_attributes
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:28
delete from performance_schema.global_variable_attributes;
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:31
LOCK TABLES performance_schema.global_variable_attributes READ;
--#
-- source: suite/perfschema/t/dml_global_variable_attributes.test:35
LOCK TABLES performance_schema.global_variable_attributes WRITE;
--#
-- source: suite/perfschema/t/dml_global_variables.test:4
select * from performance_schema.global_variables
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_global_variables.test:7
select * from performance_schema.global_variables
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_global_variables.test:12
insert into performance_schema.global_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_variables.test:16
update performance_schema.global_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_global_variables.test:20
delete from performance_schema.global_variables
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_global_variables.test:24
delete from performance_schema.global_variables;
--#
-- source: suite/perfschema/t/dml_global_variables.test:27
LOCK TABLES performance_schema.global_variables READ;
--#
-- source: suite/perfschema/t/dml_global_variables.test:31
LOCK TABLES performance_schema.global_variables WRITE;
--#
-- source: suite/perfschema/t/dml_handler.test:20
SELECT COUNT(*) FROM table_list INTO @table_count;
--#
-- source: suite/perfschema/t/dml_host_cache.test:4
select * from performance_schema.host_cache
  where IP like '%' limit 1;
--#
-- source: suite/perfschema/t/dml_host_cache.test:7
select * from performance_schema.host_cache
  where IP='localhost';
--#
-- source: suite/perfschema/t/dml_host_cache.test:12
insert into performance_schema.host_cache
  set IP='FOO', SUM_BLOCKING_ERRORS=1, COUNT_FCRDNS_ERRORS=2;
--#
-- source: suite/perfschema/t/dml_host_cache.test:16
update performance_schema.host_cache
  set COUNT_UNKNOWN_ERRORS=12;
--#
-- source: suite/perfschema/t/dml_host_cache.test:20
update performance_schema.host_cache
  set SUM_BLOCKING_ERRORS=12 where IP='127.0.0.1';
--#
-- source: suite/perfschema/t/dml_host_cache.test:23
select HOST from performance_schema.host_cache
  where IP='::1';
--#
-- source: suite/perfschema/t/dml_host_cache.test:27
delete from performance_schema.host_cache
  where IP='::1';
--#
-- source: suite/perfschema/t/dml_host_cache.test:31
delete from performance_schema.host_cache;
--#
-- source: suite/perfschema/t/dml_host_cache.test:34
LOCK TABLES performance_schema.host_cache READ;
--#
-- source: suite/perfschema/t/dml_host_cache.test:38
LOCK TABLES performance_schema.host_cache WRITE;
--#
-- source: suite/perfschema/t/dml_hosts.test:4
select * from performance_schema.hosts
  limit 1;
--#
-- source: suite/perfschema/t/dml_hosts.test:7
select * from performance_schema.hosts
  where host='FOO';
--#
-- source: suite/perfschema/t/dml_hosts.test:12
insert into performance_schema.hosts
  set host='FOO',
  current_connections=1, total_connections=2;
--#
-- source: suite/perfschema/t/dml_hosts.test:17
update performance_schema.hosts
  set current_connections=12;
--#
-- source: suite/perfschema/t/dml_hosts.test:21
update performance_schema.hosts
  set current_connections=12 where host like "FOO";
--#
-- source: suite/perfschema/t/dml_hosts.test:25
delete from performance_schema.hosts
  where total_connections=1;
--#
-- source: suite/perfschema/t/dml_hosts.test:29
delete from performance_schema.hosts;
--#
-- source: suite/perfschema/t/dml_hosts.test:32
LOCK TABLES performance_schema.hosts READ;
--#
-- source: suite/perfschema/t/dml_hosts.test:36
LOCK TABLES performance_schema.hosts WRITE;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:4
select * from performance_schema.innodb_redo_log_files;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:7
select * from performance_schema.innodb_redo_log_files
  where file_name='foo';
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:11
insert into performance_schema.innodb_redo_log_files
  set file_name='#ib_redo1', file_id=1, start_lsn=8192, end_lsn=10240, size_in_bytes=4096,
      is_full='YES', consumer_level=0;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:16
update performance_schema.innodb_redo_log_files
  set file_name='#ib_redo2' where file_id=1;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:20
delete from performance_schema.innodb_redo_log_files;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:23
delete from performance_schema.innodb_redo_log_files
  where file_name='#ib_redo1';
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:27
LOCK TABLES performance_schema.innodb_redo_log_files READ;
--#
-- source: suite/perfschema/t/dml_innodb_redo_log_files.test:31
LOCK TABLES performance_schema.innodb_redo_log_files WRITE;
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:2
call mtr.add_suppression("No suitable 'keyring_component_metadata_query' service implementation found to fulfill the request.");
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:6
SELECT * FROM performance_schema.keyring_component_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:9
SELECT * FROM performance_schema.keyring_component_status
  where STATUS_KEY ='FOO' OR STATUS_VALUE ='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:14
INSERT INTO performance_schema.keyring_component_status
  SET CHANNEL='FOO', PROPERTY='BAR', VALUE='BAZ';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:18
UPDATE performance_schema.keyring_component_status
  SET STATUS_KEY='FOO';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:22
UPDATE performance_schema.keyring_component_status
  SET STATUS_KEY ='FOO' OR STATUS_VALUE ='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:26
DELETE FROM performance_schema.keyring_component_status
  WHERE STATUS_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:30
DELETE FROM performance_schema.keyring_component_status;
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:33
LOCK TABLES performance_schema.keyring_component_status READ;
--#
-- source: suite/perfschema/t/dml_keyring_component_status.test:37
LOCK TABLES performance_schema.keyring_component_status WRITE;
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:2
SELECT * FROM performance_schema.keyring_keys
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:5
SELECT * FROM performance_schema.keyring_keys
  where KEY_ID='FOO' OR KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:10
INSERT INTO performance_schema.keyring_keys
  SET KEY_ID='FOO', KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:14
UPDATE performance_schema.keyring_keys
  SET KEY_ID='FOO';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:18
UPDATE performance_schema.keyring_keys
  SET KEY_ID='FOO' WHERE KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:22
DELETE FROM performance_schema.keyring_keys
  WHERE KEY_OWNER='BAR';
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:26
DELETE FROM performance_schema.keyring_keys;
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:29
LOCK TABLES performance_schema.keyring_keys READ;
--#
-- source: suite/perfschema/t/dml_keyring_keys.test:33
LOCK TABLES performance_schema.keyring_keys WRITE;
--#
-- source: suite/perfschema/t/dml_log_status.test:14
SELECT * FROM performance_schema.log_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_log_status.test:19
INSERT INTO performance_schema.log_status
  SET server_uuid='ABC123';
--#
-- source: suite/perfschema/t/dml_log_status.test:23
UPDATE performance_schema.log_status
  SET server_uuid='ABC123' WHERE server_uuid=@@server_uuid;
--#
-- source: suite/perfschema/t/dml_log_status.test:27
DELETE FROM performance_schema.log_status
  WHERE server_uuid=@@server_uuid;
--#
-- source: suite/perfschema/t/dml_log_status.test:31
DELETE FROM performance_schema.log_status;
--#
-- source: suite/perfschema/t/dml_log_status.test:34
LOCK TABLES performance_schema.log_status READ;
--#
-- source: suite/perfschema/t/dml_log_status.test:38
LOCK TABLES performance_schema.log_status WRITE;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:4
select * from performance_schema.memory_summary_by_account_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:7
select * from performance_schema.memory_summary_by_account_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:12
insert into performance_schema.memory_summary_by_account_by_event_name
  set event_name='FOO', user='BAR', host='BAZ',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:18
update performance_schema.memory_summary_by_account_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:22
update performance_schema.memory_summary_by_account_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:26
delete from performance_schema.memory_summary_by_account_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:30
delete from performance_schema.memory_summary_by_account_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:33
LOCK TABLES performance_schema.memory_summary_by_account_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_mems_by_account_by_event_name.test:37
LOCK TABLES performance_schema.memory_summary_by_account_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:4
select * from performance_schema.memory_summary_by_host_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:7
select * from performance_schema.memory_summary_by_host_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:12
insert into performance_schema.memory_summary_by_host_by_event_name
  set event_name='FOO', host='BAZ',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:18
update performance_schema.memory_summary_by_host_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:22
update performance_schema.memory_summary_by_host_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:26
delete from performance_schema.memory_summary_by_host_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:30
delete from performance_schema.memory_summary_by_host_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:33
LOCK TABLES performance_schema.memory_summary_by_host_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_mems_by_host_by_event_name.test:37
LOCK TABLES performance_schema.memory_summary_by_host_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:4
select * from performance_schema.memory_summary_by_thread_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:7
select * from performance_schema.memory_summary_by_thread_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:12
insert into performance_schema.memory_summary_by_thread_by_event_name
  set event_name='FOO', thread_id=12,
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:18
update performance_schema.memory_summary_by_thread_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:22
update performance_schema.memory_summary_by_thread_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:26
delete from performance_schema.memory_summary_by_thread_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:30
delete from performance_schema.memory_summary_by_thread_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:33
LOCK TABLES performance_schema.memory_summary_by_thread_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_mems_by_thread_by_event_name.test:37
LOCK TABLES performance_schema.memory_summary_by_thread_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:4
select * from performance_schema.memory_summary_by_user_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:7
select * from performance_schema.memory_summary_by_user_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:12
insert into performance_schema.memory_summary_by_user_by_event_name
  set event_name='FOO', user='BAR',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:18
update performance_schema.memory_summary_by_user_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:22
update performance_schema.memory_summary_by_user_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:26
delete from performance_schema.memory_summary_by_user_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:30
delete from performance_schema.memory_summary_by_user_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:33
LOCK TABLES performance_schema.memory_summary_by_user_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_mems_by_user_by_event_name.test:37
LOCK TABLES performance_schema.memory_summary_by_user_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:4
select * from performance_schema.memory_summary_global_by_event_name
  where event_name like 'memory/%' limit 1;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:7
select * from performance_schema.memory_summary_global_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:12
insert into performance_schema.memory_summary_global_by_event_name
  set event_name='FOO',
  count_alloc=1, count_free=2, sum_number_of_bytes_alloc=3,
  sum_number_of_bytes_free=4, low_count_used=5;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:18
update performance_schema.memory_summary_global_by_event_name
  set count_alloc=12;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:22
update performance_schema.memory_summary_global_by_event_name
  set count_alloc=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:26
delete from performance_schema.memory_summary_global_by_event_name
  where count_alloc=1;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:30
delete from performance_schema.memory_summary_global_by_event_name;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:33
LOCK TABLES performance_schema.memory_summary_global_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_mems_global_by_event_name.test:37
LOCK TABLES performance_schema.memory_summary_global_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:4
select * from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:7
select * from performance_schema.metadata_locks
  where object_name='foo';
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:11
insert into performance_schema.metadata_locks
  set object_name='FOO', owner_thread_id=1;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:15
update performance_schema.metadata_locks
  set owner_thread_id=12 where object_name='foo';
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:19
delete from performance_schema.metadata_locks;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:22
delete from performance_schema.metadata_locks
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:26
LOCK TABLES performance_schema.metadata_locks READ;
--#
-- source: suite/perfschema/t/dml_metadata_locks.test:30
LOCK TABLES performance_schema.metadata_locks WRITE;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:4
select * from performance_schema.mutex_instances limit 1;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:6
select * from performance_schema.mutex_instances
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:11
insert into performance_schema.mutex_instances
  set name='FOO', object_instance_begin=12;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:15
update performance_schema.mutex_instances
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:19
delete from performance_schema.mutex_instances
  where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:23
delete from performance_schema.mutex_instances;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:26
LOCK TABLES performance_schema.mutex_instances READ;
--#
-- source: suite/perfschema/t/dml_mutex_instances.test:30
LOCK TABLES performance_schema.mutex_instances WRITE;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:4
select * from performance_schema.objects_summary_global_by_type
  where object_schema = 'performance_schema' limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:7
select * from performance_schema.objects_summary_global_by_type
  where object_schema='FOO';
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:11
select * from performance_schema.objects_summary_global_by_type
  order by count_star limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:15
select * from performance_schema.objects_summary_global_by_type
  order by count_star desc limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:19
select * from performance_schema.objects_summary_global_by_type
  where object_type = 'TABLE' order by object_schema, object_name limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:23
select * from performance_schema.objects_summary_global_by_type
  where object_type = 'TABLE' order by object_schema desc, object_name desc limit 1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:27
insert into performance_schema.objects_summary_global_by_type
  set object_type='TABLE', schema_name='FOO', object_name='BAR',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:33
update performance_schema.objects_summary_global_by_type
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:37
update performance_schema.objects_summary_global_by_type
  set count_star=12 where object_name like "FOO";
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:41
delete from performance_schema.objects_summary_global_by_type
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:45
delete from performance_schema.objects_summary_global_by_type;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:48
LOCK TABLES performance_schema.objects_summary_global_by_type READ;
--#
-- source: suite/perfschema/t/dml_os_global_by_type.test:52
LOCK TABLES performance_schema.objects_summary_global_by_type WRITE;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:4
select * from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:7
select * from performance_schema.performance_timers
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_performance_timers.test:11
insert into performance_schema.performance_timers
  set timer_name='FOO', timer_frequency=1,
  timer_resolution=2, timer_overhead=3;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:16
update performance_schema.performance_timers
  set timer_frequency=12 where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_performance_timers.test:20
delete from performance_schema.performance_timers;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:23
delete from performance_schema.performance_timers
  where timer_name='CYCLE';
--#
-- source: suite/perfschema/t/dml_performance_timers.test:27
LOCK TABLES performance_schema.performance_timers READ;
--#
-- source: suite/perfschema/t/dml_performance_timers.test:31
LOCK TABLES performance_schema.performance_timers WRITE;
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:4
select * from performance_schema.persisted_variables
  where variable_name like 'autocommit%' limit 1;
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:7
select * from performance_schema.persisted_variables
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:12
insert into performance_schema.persisted_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:16
update performance_schema.persisted_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:20
delete from performance_schema.persisted_variables
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:24
delete from performance_schema.persisted_variables;
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:27
LOCK TABLES performance_schema.persisted_variables READ;
--#
-- source: suite/perfschema/t/dml_persisted_variables.test:31
LOCK TABLES performance_schema.persisted_variables WRITE;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:7
select * from performance_schema.prepared_statements_instances
  where owner_object_name like 'XXYYZZ%' limit 1;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:10
select * from performance_schema.prepared_statements_instances
  where owner_object_name='XXYYZZ';
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:15
insert into performance_schema.prepared_statements_instances
  set owner_object_name='XXYYZZ', count_execute=1, sum_timer_execute=2,
  min_timer_execute=3, avg_timer_execute=4, max_timer_execute=5;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:20
update performance_schema.prepared_statements_instances set count_execute=12;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:23
update performance_schema.prepared_statements_instances
  set count_execute=12 where owner_object_name like "XXYYZZ";
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:27
delete from performance_schema.prepared_statements_instances
  where count_execute=1;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:31
delete from performance_schema.prepared_statements_instances;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:34
LOCK TABLES performance_schema.prepared_statements_instances READ;
--#
-- source: suite/perfschema/t/dml_prepared_statements_instances.test:38
LOCK TABLES performance_schema.prepared_statements_instances WRITE;
--#
-- source: suite/perfschema/t/dml_processlist.test:7
select * from performance_schema.processlist
  where user like 'event_scheduler';
--#
-- source: suite/perfschema/t/dml_processlist.test:10
select * from performance_schema.processlist
  where user = 'FOO';
--#
-- source: suite/perfschema/t/dml_processlist.test:15
insert into performance_schema.processlist
  values (12, 'foo', 'bar', 'test', null, 1000, 'state', 'info');
--#
-- source: suite/perfschema/t/dml_processlist.test:19
update performance_schema.processlist
  set id=12, user='foo';
--#
-- source: suite/perfschema/t/dml_processlist.test:23
delete from performance_schema.processlist
  where id <> 99;
--#
-- source: suite/perfschema/t/dml_processlist.test:27
delete from performance_schema.processlist;
--#
-- source: suite/perfschema/t/dml_processlist.test:30
LOCK TABLES performance_schema.processlist READ;
--#
-- source: suite/perfschema/t/dml_processlist.test:34
LOCK TABLES performance_schema.processlist WRITE;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:7
SELECT * FROM performance_schema.replication_applier_configuration
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:10
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE desired_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:13
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE privilege_checks_user=NULL;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:16
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE require_row_format="NO";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:19
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE require_table_primary_key_check="STREAM";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:22
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_type="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:25
SELECT * FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_value=NULL;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:30
INSERT INTO performance_schema.replication_applier_configuration
  SET desired_delay=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:34
INSERT INTO performance_schema.replication_applier_configuration
  SET privilege_checks_user="'user'@'%'";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:38
INSERT INTO performance_schema.replication_applier_configuration
  SET require_row_format="YES";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:42
INSERT INTO performance_schema.replication_applier_configuration
  SET require_table_primary_key_check="ON";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:46
INSERT INTO performance_schema.replication_applier_configuration
  SET assign_gtids_to_anonymous_transactions="LOCAL";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:50
UPDATE performance_schema.replication_applier_configuration
  SET desired_delay=12 WHERE desired_delay=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:54
UPDATE performance_schema.replication_applier_configuration
  SET privilege_checks_user="'user'@'%'" WHERE privilege_checks_user=NULL;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:58
UPDATE performance_schema.replication_applier_configuration
  SET require_row_format="YES" WHERE require_row_format="NO";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:62
UPDATE performance_schema.replication_applier_configuration
  SET require_table_primary_key_check="OFF" WHERE require_table_primary_key_check="STREAM";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:66
UPDATE performance_schema.replication_applier_configuration
  SET assign_gtids_to_anonymous_transactions="LOCAL" WHERE assign_gtids_to_anonymous_transactions="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:70
DELETE FROM performance_schema.replication_applier_configuration
  WHERE desired_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:74
DELETE FROM performance_schema.replication_applier_configuration
  WHERE privilege_checks_user="'user'@'%'";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:78
DELETE FROM performance_schema.replication_applier_configuration
  WHERE require_row_format="NO";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:82
DELETE FROM performance_schema.replication_applier_configuration
  WHERE require_table_primary_key_check="STREAM";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:86
DELETE FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_type="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:90
DELETE FROM performance_schema.replication_applier_configuration
  WHERE assign_gtids_to_anonymous_transactions_value="OFF";
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:94
DELETE FROM performance_schema.replication_applier_configuration;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:97
LOCK TABLES performance_schema.replication_applier_configuration READ;
--#
-- source: suite/perfschema/t/dml_replication_applier_configuration.test:101
LOCK TABLES performance_schema.replication_applier_configuration WRITE;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:14
SELECT * FROM performance_schema.replication_applier_filters
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:19
INSERT INTO performance_schema.replication_applier_filters
  SET COUNTER=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:23
UPDATE performance_schema.replication_applier_filters
  SET COUNTER=12 WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:27
DELETE FROM performance_schema.replication_applier_filters
  WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:31
DELETE FROM performance_schema.replication_applier_filters;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:34
LOCK TABLES performance_schema.replication_applier_filters READ;
--#
-- source: suite/perfschema/t/dml_replication_applier_filters.test:38
LOCK TABLES performance_schema.replication_applier_filters WRITE;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:14
SELECT * FROM performance_schema.replication_applier_global_filters
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:19
INSERT INTO performance_schema.replication_applier_global_filters
  SET COUNTER=2;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:23
UPDATE performance_schema.replication_applier_global_filters
  SET COUNTER=12 WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:27
DELETE FROM performance_schema.replication_applier_global_filters
  WHERE COUNTER=0;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:31
DELETE FROM performance_schema.replication_applier_global_filters;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:34
LOCK TABLES performance_schema.replication_applier_global_filters READ;
--#
-- source: suite/perfschema/t/dml_replication_applier_global_filters.test:38
LOCK TABLES performance_schema.replication_applier_global_filters WRITE;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:7
SELECT * FROM performance_schema.replication_applier_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:10
SELECT * FROM performance_schema.replication_applier_status
  WHERE service_state='YES' OR remaining_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:15
INSERT INTO performance_schema.replication_applier_status
  SET service_state='YES', remaining_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:19
UPDATE performance_schema.replication_applier_status
  SET remaining_delay=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:23
UPDATE performance_schema.replication_applier_status
  SET remaining_delay=12 WHERE service_state='YES';
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:27
DELETE FROM performance_schema.replication_applier_status
  WHERE service_state='YES';
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:31
DELETE FROM performance_schema.replication_applier_status;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:34
LOCK TABLES performance_schema.replication_applier_status READ;
--#
-- source: suite/perfschema/t/dml_replication_applier_status.test:38
LOCK TABLES performance_schema.replication_applier_status WRITE;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:7
SELECT * FROM performance_schema.replication_applier_status_by_coordinator
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:10
SELECT * FROM performance_schema.replication_applier_status_by_coordinator
  WHERE service_state='YES' or last_error_message='ERROR';
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:15
INSERT INTO performance_schema.replication_applier_status_by_coordinator
  SET service_state='YES', last_error_message='ERROR', thread_id=2,
  last_error_number=1234;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:20
UPDATE performance_schema.replication_applier_status_by_coordinator
  SET last_error_number=1234;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:24
UPDATE performance_schema.replication_applier_status_by_coordinator
  SET last_error_number=1234 where service_state like "YES";
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:28
DELETE FROM performance_schema.replication_applier_status_by_coordinator
  WHERE thread_id=1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:32
DELETE FROM performance_schema.replication_applier_status_by_coordinator;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:35
LOCK TABLES performance_schema.replication_applier_status_by_coordinator READ;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_coordinator.test:39
LOCK TABLES performance_schema.replication_applier_status_by_coordinator WRITE;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:7
SELECT * FROM performance_schema.replication_applier_status_by_worker
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:10
SELECT * FROM performance_schema.replication_applier_status_by_worker
  WHERE service_state='YES' OR last_error_message='ERROR';
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:15
INSERT INTO performance_schema.replication_applier_status_by_worker
  SET service_state='YES', last_error_message='ERROR',
  worker_id=1, thread_id=2, last_error_number=1234;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:20
UPDATE performance_schema.replication_applier_status_by_worker
  SET worker_id=12;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:24
UPDATE performance_schema.replication_applier_status_by_worker
  SET worker_d=12 where service_state like "YES";
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:28
DELETE FROM performance_schema.replication_applier_status_by_worker
  WHERE worker_id=1;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:32
DELETE FROM performance_schema.replication_applier_status_by_worker;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:35
LOCK TABLES performance_schema.replication_applier_status_by_worker READ;
--#
-- source: suite/perfschema/t/dml_replication_applier_status_by_worker.test:39
LOCK TABLES performance_schema.replication_applier_status_by_worker WRITE;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:6
SELECT * FROM performance_schema.replication_connection_configuration
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:9
SELECT * FROM performance_schema.replication_connection_configuration
  WHERE user='FOO' or host='BAR';
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:14
INSERT INTO performance_schema.replication_connection_configuration
  SET user='FOO', host='BAR',
  port=1, connection_retry_count=2;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:19
UPDATE performance_schema.replication_connection_configuration
  SET connection_retry_interval=12;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:23
UPDATE performance_schema.replication_connection_configuration
  SET connection_retry_interval=12 WHERE host LIKE "FOO";
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:27
DELETE FROM performance_schema.replication_connection_configuration
  WHERE connection_retry_count=1;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:31
DELETE FROM performance_schema.replication_connection_configuration;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:34
LOCK TABLES performance_schema.replication_connection_configuration READ;
--#
-- source: suite/perfschema/t/dml_replication_connection_configuration.test:38
LOCK TABLES performance_schema.replication_connection_configuration WRITE;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:7
SELECT * FROM performance_schema.replication_connection_status
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:10
SELECT * FROM performance_schema.replication_connection_status
  WHERE received_transaction_set='FOO' OR last_error_message='BAR';
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:15
INSERT INTO performance_schema.replication_connection_status
  SET received_transaction_set='FOO', last_error_message='BAR',
  thread_id=1, last_error_number=2;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:20
UPDATE performance_schema.replication_connection_status
  SET last_error_number=12;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:24
UPDATE performance_schema.replication_connection_status
  SET thread_id=12 WHERE received_transaction_set like "FOO";
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:28
DELETE FROM performance_schema.replication_connection_status
  WHERE last_error_number=1;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:32
DELETE FROM performance_schema.replication_connection_status;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:35
LOCK TABLES performance_schema.replication_connection_status READ;
--#
-- source: suite/perfschema/t/dml_replication_connection_status.test:39
LOCK TABLES performance_schema.replication_connection_status WRITE;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:3
SELECT * FROM performance_schema.replication_group_member_stats
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:6
SELECT * FROM performance_schema.replication_group_member_stats
  WHERE channel_name='FOO';
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:10
INSERT INTO performance_schema.replication_group_member_stats
  SET channel_name='FOO', node_id=1;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:14
UPDATE performance_schema.replication_group_member_stats
  SET member_id=12;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:18
UPDATE performance_schema.replication_group_member_stats
  SET member_id=12 WHERE group_name LIKE "FOO";
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:22
DELETE FROM performance_schema.replication_group_member_stats
  WHERE member_id=1;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:26
DELETE FROM performance_schema.replication_group_member_stats;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:29
LOCK TABLES performance_schema.replication_group_member_stats READ;
--#
-- source: suite/perfschema/t/dml_replication_group_member_stats.test:33
LOCK TABLES performance_schema.replication_group_member_stats WRITE;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:4
SELECT * FROM performance_schema.replication_group_members
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:7
SELECT * FROM performance_schema.replication_group_members
  WHERE channel_name='FOO';
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:12
INSERT INTO performance_schema.replication_group_members
  SET channel_name='FOO', member_id=1;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:16
UPDATE performance_schema.replication_group_members
  SET member_id=12;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:20
UPDATE performance_schema.replication_group_members
  SET member_id=12 WHERE channel_name LIKE "FOO";
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:24
DELETE FROM performance_schema.replication_group_members
  WHERE member_id=1;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:28
DELETE FROM performance_schema.replication_group_members;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:31
LOCK TABLES performance_schema.replication_group_members READ;
--#
-- source: suite/perfschema/t/dml_replication_group_members.test:35
LOCK TABLES performance_schema.replication_group_members WRITE;
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:4
select * from performance_schema.rwlock_instances limit 1;
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:6
select * from performance_schema.rwlock_instances
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:11
insert into performance_schema.rwlock_instances
  set name='FOO', object_instance_begin=12;
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:15
update performance_schema.rwlock_instances
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:19
delete from performance_schema.rwlock_instances
  where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:23
delete from performance_schema.rwlock_instances;
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:26
LOCK TABLES performance_schema.rwlock_instances READ;
--#
-- source: suite/perfschema/t/dml_rwlock_instances.test:30
LOCK TABLES performance_schema.rwlock_instances WRITE;
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:2
SELECT * FROM performance_schema.session_account_connect_attrs
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:5
SELECT * FROM performance_schema.session_account_connect_attrs
  where ATTR_NAME='FOO' OR ATTR_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:10
INSERT INTO performance_schema.session_account_connect_attrs
  SET ATTR_NAME='FOO', ATTR_VALUE='BAR',
  ORDINAL_POSITION=100, PROCESS_ID=102;
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:15
UPDATE performance_schema.session_account_connect_attrs
  SET ATTR_NAME='FOO';
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:19
UPDATE performance_schema.session_account_connect_attrs
  SET ATTR_NAME='FOO' WHERE ATTR_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:23
DELETE FROM performance_schema.session_account_connect_attrs
  WHERE ATTR_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:27
DELETE FROM performance_schema.session_account_connect_attrs;
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:30
LOCK TABLES performance_schema.session_account_connect_attrs READ;
--#
-- source: suite/perfschema/t/dml_session_account_connect_attrs.test:34
LOCK TABLES performance_schema.session_account_connect_attrs WRITE;
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:2
SELECT * FROM performance_schema.session_connect_attrs
  LIMIT 1;
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:5
SELECT * FROM performance_schema.session_connect_attrs
  where ATTR_NAME='FOO' OR ATTR_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:10
INSERT INTO performance_schema.session_connect_attrs
  SET ATTR_NAME='FOO', ATTR_VALUE='BAR',
  ORDINAL_POSITION=100, PROCESS_ID=102;
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:15
UPDATE performance_schema.session_connect_attrs
  SET ATTR_NAME='FOO';
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:19
UPDATE performance_schema.session_connect_attrs
  SET ATTR_NAME='FOO' WHERE ATTR_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:23
DELETE FROM performance_schema.session_connect_attrs
  WHERE ATTR_VALUE='BAR';
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:27
DELETE FROM performance_schema.session_connect_attrs;
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:30
LOCK TABLES performance_schema.session_connect_attrs READ;
--#
-- source: suite/perfschema/t/dml_session_connect_attrs.test:34
LOCK TABLES performance_schema.session_connect_attrs WRITE;
--#
-- source: suite/perfschema/t/dml_session_status.test:4
select * from performance_schema.session_status
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_session_status.test:7
select * from performance_schema.session_status
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_session_status.test:12
insert into performance_schema.session_status
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_session_status.test:16
update performance_schema.session_status
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_session_status.test:20
delete from performance_schema.session_status
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_session_status.test:24
delete from performance_schema.session_status;
--#
-- source: suite/perfschema/t/dml_session_status.test:27
LOCK TABLES performance_schema.session_status READ;
--#
-- source: suite/perfschema/t/dml_session_status.test:31
LOCK TABLES performance_schema.session_status WRITE;
--#
-- source: suite/perfschema/t/dml_session_variables.test:4
select * from performance_schema.session_variables
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_session_variables.test:7
select * from performance_schema.session_variables
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_session_variables.test:12
insert into performance_schema.session_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_session_variables.test:16
update performance_schema.session_variables
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_session_variables.test:20
delete from performance_schema.session_variables
  where variable_name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_session_variables.test:24
delete from performance_schema.session_variables;
--#
-- source: suite/perfschema/t/dml_session_variables.test:27
LOCK TABLES performance_schema.session_variables READ;
--#
-- source: suite/perfschema/t/dml_session_variables.test:31
LOCK TABLES performance_schema.session_variables WRITE;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:14
insert into performance_schema.setup_actors
  values ('%','%','%','YES', 'YES');
--#
-- source: suite/perfschema/t/dml_setup_actors.test:17
insert into performance_schema.setup_actors
  values ('%','%','%','NO', 'NO');
--#
-- source: suite/perfschema/t/dml_setup_actors.test:22
select * from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:24
select * from performance_schema.setup_actors
  where user = '%';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:27
insert into performance_schema.setup_actors
  set user='Joe', host='localhost';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:30
insert into performance_schema.setup_actors
  set user='Joe', host='%';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:33
insert into performance_schema.setup_actors
  set user='%', host='server1';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:36
insert into performance_schema.setup_actors
  set user='%', host='%';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:41
insert into performance_schema.setup_actors
  values ('localhost', 'user1', '%', 'NO%', 'NO');
--#
-- source: suite/perfschema/t/dml_setup_actors.test:46
insert into performance_schema.setup_actors
  values ('localhost', 'user1', '%', 'NO', 'KO');
--#
-- source: suite/perfschema/t/dml_setup_actors.test:49
select * from performance_schema.setup_actors
  order by USER, HOST;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:53
update performance_schema.setup_actors
  set user='ILLEGAL';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:57
update performance_schema.setup_actors
  set host='ILLEGAL';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:61
update performance_schema.setup_actors
  set `role`='ILLEGAL';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:65
update performance_schema.setup_actors
  set ENABLED='YES';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:69
update performance_schema.setup_actors
  set HISTORY='YES';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:75
update performance_schema.setup_actors
  set ENABLED='';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:79
update performance_schema.setup_actors
  set ENABLED='YESS';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:83
update performance_schema.setup_actors
  set ENABLED='NO%';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:87
update performance_schema.setup_actors
  set ENABLED=NULL;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:91
update performance_schema.setup_actors
  set HISTORY='YESS';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:95
update performance_schema.setup_actors
  set HISTORY='NO%';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:99
update performance_schema.setup_actors
  set HISTORY=NULL;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:105
delete from performance_schema.setup_actors
  where user = 'Joe' and host = 'localhost';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:111
delete from performance_schema.setup_actors;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:116
LOCK TABLES performance_schema.setup_actors READ;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:119
LOCK TABLES performance_schema.setup_actors WRITE;
--#
-- source: suite/perfschema/t/dml_setup_actors.test:126
insert into performance_schema.setup_actors
  set user='user_name_len_22_01234', host='localhost';
--#
-- source: suite/perfschema/t/dml_setup_actors.test:129
delete from performance_schema.setup_actors
  where user = 'user_name_len_22_01234' and host = 'localhost';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:3
select * from performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:5
select * from performance_schema.setup_consumers
  where name='events_waits_current';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:8
select * from performance_schema.setup_consumers
  where enabled='YES';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:11
select * from performance_schema.setup_consumers
  where enabled='NO';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:15
insert into performance_schema.setup_consumers
  set name='FOO', enabled='YES';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:19
update performance_schema.setup_consumers
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:26
delete from performance_schema.setup_consumers;
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:29
delete from performance_schema.setup_consumers
  where name='events_waits_current';
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:32
LOCK TABLES performance_schema.setup_consumers READ;
--#
-- source: suite/perfschema/t/dml_setup_consumers.test:35
LOCK TABLES performance_schema.setup_consumers WRITE;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:11
select * from performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:16
select * from performance_schema.setup_instruments
  where name like 'Wait/Synch/Mutex/sql/%'
  and name not in ('wait/synch/mutex/sql/DEBUG_SYNC::mutex')
  order by name limit 10;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:24
select * from performance_schema.setup_instruments
  where name like 'Wait/Synch/Rwlock/sql/%'
  and name not in (
  'wait/synch/rwlock/sql/CRYPTO_dynlock_value::lock',
  'wait/synch/rwlock/sql/LOCK_named_pipe_full_access_group')
  order by name limit 10;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:36
select * from performance_schema.setup_instruments
  where name like 'Wait/Synch/Cond/sql/%'
  and name not in (
    'wait/synch/cond/sql/COND_open',
    'wait/synch/cond/sql/COND_handler_count',
    'wait/synch/cond/sql/DEBUG_SYNC::cond',
    'wait/synch/cond/sql/COND_socket_listener_active',
    'wait/synch/cond/sql/COND_start_signal_handler')
  order by name limit 10;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:47
select * from performance_schema.setup_instruments
  where name='Wait';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:52
select * from performance_schema.setup_instruments
  where enabled='YES';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:57
insert into performance_schema.setup_instruments
  set name='FOO', enabled='YES', timed='YES';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:61
update performance_schema.setup_instruments
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:64
update performance_schema.setup_instruments
  set enabled='NO';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:74
update performance_schema.setup_instruments
  set enabled='YES', timed='YES';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:78
delete from performance_schema.setup_instruments;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:81
delete from performance_schema.setup_instruments
  where name like 'Wait/Synch/%';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:84
LOCK TABLES performance_schema.setup_instruments READ;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:87
LOCK TABLES performance_schema.setup_instruments WRITE;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:94
UPDATE performance_schema.setup_instruments SET timed='NO'
ORDER BY RAND();
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:100
update performance_schema.setup_instruments
  set PROPERTIES='singleton';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:105
select NOW() as fixme, NAME, PROPERTIES, FLAGS
  from performance_schema.setup_instruments
  where NAME like 'memory/%'
  AND (find_in_set('global_statistics', PROPERTIES) != 0)
  AND (find_in_set('controlled_by_default', PROPERTIES) != 0);
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:113
select distinct FLAGS from performance_schema.setup_instruments
  ORDER BY FLAGS;
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:117
select distinct FLAGS from performance_schema.setup_instruments
  WHERE (find_in_set('controlled_by_default', PROPERTIES) != 0);
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:121
select distinct FLAGS from performance_schema.setup_instruments
  WHERE (find_in_set('controlled_by_default', PROPERTIES) = 0);
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:124
select * from performance_schema.setup_instruments
  WHERE (FLAGS IS NULL) AND (NAME LIKE "memory/%");
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:127
select * from performance_schema.setup_instruments
  WHERE (FLAGS IS NOT NULL) AND (NAME NOT LIKE "memory/%");
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:133
update performance_schema.setup_instruments
  set FLAGS='garbage' where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:137
select distinct FLAGS from performance_schema.setup_instruments
  where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:140
update performance_schema.setup_instruments
  set FLAGS = NULL where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:146
update performance_schema.setup_instruments
  set FLAGS = '' where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:152
update performance_schema.setup_instruments
  set FLAGS = 'controlled' where name like "wait/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:161
update performance_schema.setup_instruments
  set FLAGS = 'garbage' where name like "memory/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:165
select distinct FLAGS from performance_schema.setup_instruments
  where name like "memory/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:168
update performance_schema.setup_instruments
  set FLAGS = NULL where name like "memory/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:174
update performance_schema.setup_instruments
  set FLAGS = '' where name like "memory/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:182
update performance_schema.setup_instruments
  set FLAGS = 'controlled' where name like "memory/%";
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:186
select count(*) from performance_schema.setup_instruments
  where name like "memory/%"
  and (find_in_set('global_statistics', PROPERTIES) != 0)
  and (FLAGS = 'controlled');
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:192
select count(*) from performance_schema.setup_instruments
  where name like "memory/%"
  and (find_in_set('global_statistics', PROPERTIES) = 0)
  and (find_in_set('controlled', FLAGS) = 0);
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:199
update performance_schema.setup_instruments
  set enabled='YES', TIMED='YES';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:202
update performance_schema.setup_instruments
  set FLAGS = '';
--#
-- source: suite/perfschema/t/dml_setup_instruments.test:205
update performance_schema.setup_instruments
  set FLAGS = 'controlled'
  where (find_in_set('controlled_by_default', PROPERTIES));
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:12
SELECT * FROM performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:14
SELECT * FROM performance_schema.setup_loggers
  where name like 'component%' limit 1;
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:17
select * from performance_schema.setup_loggers
  where name='FOO';
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:22
insert into performance_schema.setup_loggers
  set name='FOO', description='BAR';
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:26
insert into performance_schema.setup_loggers
  set name='FOO', description='BAR', level='none';
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:29
UPDATE performance_schema.setup_loggers
  SET level='error';
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:36
UPDATE performance_schema.setup_loggers
  SET level='info';
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:40
delete from performance_schema.setup_loggers
  where name <> 'FOO';
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:44
delete from performance_schema.setup_loggers;
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:46
LOCK TABLES performance_schema.setup_loggers READ;
--#
-- source: suite/perfschema/t/dml_setup_loggers.test:49
LOCK TABLES performance_schema.setup_loggers WRITE;
--#
-- source: suite/perfschema/t/dml_setup_meters.test:12
SELECT * FROM performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/dml_setup_meters.test:16
SELECT * FROM performance_schema.setup_meters
  WHERE NAME='mysql.stats';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:21
SELECT * FROM performance_schema.setup_meters
  WHERE ENABLED='YES';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:26
INSERT INTO performance_schema.setup_meters
  SET NAME='FOO', ENABLED='YES';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:30
INSERT INTO performance_schema.setup_meters
  SET NAME='FOO';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:33
UPDATE performance_schema.setup_meters
  SET ENABLED='NO';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:40
UPDATE performance_schema.setup_meters
  SET ENABLED='YES';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:44
DELETE FROM performance_schema.setup_meters;
--#
-- source: suite/perfschema/t/dml_setup_meters.test:47
DELETE FROM performance_schema.setup_meters
  WHERE NAME LIKE 'mysql.stats';
--#
-- source: suite/perfschema/t/dml_setup_meters.test:50
LOCK TABLES performance_schema.setup_meters READ;
--#
-- source: suite/perfschema/t/dml_setup_meters.test:53
LOCK TABLES performance_schema.setup_meters WRITE;
--#
-- source: suite/perfschema/t/dml_setup_meters.test:58
UPDATE performance_schema.setup_meters
  SET FREQUENCY=100;
--#
-- source: suite/perfschema/t/dml_setup_meters.test:64
UPDATE performance_schema.setup_meters
  SET DESCRIPTION='Something';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:12
SELECT * FROM performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:16
SELECT * FROM performance_schema.setup_metrics
  WHERE NAME='uptime';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:21
INSERT INTO performance_schema.setup_metrics
  SET NAME='FOO';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:29
DELETE FROM performance_schema.setup_metrics;
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:32
DELETE FROM performance_schema.setup_metrics
  WHERE NAME LIKE 'uptime';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:36
LOCK TABLES performance_schema.setup_metrics WRITE;
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:44
UPDATE performance_schema.setup_metrics
  SET METER='mysql.test';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:50
UPDATE performance_schema.setup_metrics
  SET METRIC_TYPE='ASYNC COUNTER';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:56
UPDATE performance_schema.setup_metrics
  SET NUM_TYPE='DOUBLE';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:62
UPDATE performance_schema.setup_metrics
  SET UNIT='By';
--#
-- source: suite/perfschema/t/dml_setup_metrics.test:68
UPDATE performance_schema.setup_metrics
  SET DESCRIPTION='Something';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:14
select * from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/dml_setup_objects.test:16
select * from performance_schema.setup_objects
  order by object_type, object_schema, object_name;
--#
-- source: suite/perfschema/t/dml_setup_objects.test:19
select * from performance_schema.setup_objects
  where object_type = 'TABLE'
  order by object_type, object_schema, object_name;
--#
-- source: suite/perfschema/t/dml_setup_objects.test:27
insert into performance_schema.setup_objects
  set object_type='ILLEGAL', object_schema='foo', object_name='bar',
  enabled='YES', timed='YES';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:31
insert into performance_schema.setup_objects
  set object_type='TABLE', object_schema='foo', object_name='bar',
  enabled='YES', timed='YES';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:36
insert into performance_schema.setup_objects
  set object_type='TABLE', object_schema='foo', object_name='bar',
  enabled='YES', timed='NO';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:40
delete from performance_schema.setup_objects
  where object_type='TABLE' and object_schema='foo';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:46
insert into performance_schema.setup_objects
  set object_type='TABLE', object_schema='foo', object_name='bar',
  enabled='NO', timed='YES';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:54
update performance_schema.setup_objects
  set object_type='ILLEGAL';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:58
update performance_schema.setup_objects
  set object_schema='ILLEGAL';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:62
update performance_schema.setup_objects
  set object_name='ILLEGAL';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:65
update performance_schema.setup_objects
  set enabled='NO', timed='NO';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:71
update performance_schema.setup_objects
  set enabled='YES', timed='YES';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:74
delete from performance_schema.setup_objects
  where object_type = 'TABLE';
--#
-- source: suite/perfschema/t/dml_setup_objects.test:77
delete from performance_schema.setup_objects;
--#
-- source: suite/perfschema/t/dml_setup_objects.test:79
LOCK TABLES performance_schema.setup_objects READ;
--#
-- source: suite/perfschema/t/dml_setup_objects.test:82
LOCK TABLES performance_schema.setup_objects WRITE;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:11
select * from performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:14
select * from performance_schema.setup_threads
  order by name limit 12;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:18
select * from performance_schema.setup_threads
  where enabled='YES';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:23
insert into performance_schema.setup_threads
  set name='FOO', enabled='YES', history='YES';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:27
update performance_schema.setup_threads
  set name='FOO';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:31
update performance_schema.setup_threads
  set properties='user';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:35
update performance_schema.setup_threads
  set volatility=666;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:39
update performance_schema.setup_threads
  set documentation='Bar';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:42
update performance_schema.setup_threads
  set enabled='NO';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:45
update performance_schema.setup_threads
  set history='NO';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:48
update performance_schema.setup_threads
  set enabled='YES', history='YES';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:52
delete from performance_schema.setup_threads;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:55
delete from performance_schema.setup_threads
  where name like 'thread/%';
--#
-- source: suite/perfschema/t/dml_setup_threads.test:58
LOCK TABLES performance_schema.setup_threads READ;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:61
LOCK TABLES performance_schema.setup_threads WRITE;
--#
-- source: suite/perfschema/t/dml_setup_threads.test:64
UPDATE performance_schema.setup_threads SET history='NO'
ORDER BY RAND();
--#
-- source: suite/perfschema/t/dml_socket_instances.test:4
select * from performance_schema.socket_instances limit 1;
--#
-- source: suite/perfschema/t/dml_socket_instances.test:6
select * from performance_schema.socket_instances
  where ip='FOO';
--#
-- source: suite/perfschema/t/dml_socket_instances.test:11
insert into performance_schema.socket_instances
  set ip='FOO', event_name='BAR', port=12;
--#
-- source: suite/perfschema/t/dml_socket_instances.test:15
update performance_schema.socket_instances
  set ip='FOO';
--#
-- source: suite/perfschema/t/dml_socket_instances.test:19
delete from performance_schema.socket_instances
  where event_name like "wait/%";
--#
-- source: suite/perfschema/t/dml_socket_instances.test:23
delete from performance_schema.socket_instances;
--#
-- source: suite/perfschema/t/dml_socket_instances.test:26
LOCK TABLES performance_schema.socket_instances READ;
--#
-- source: suite/perfschema/t/dml_socket_instances.test:30
LOCK TABLES performance_schema.socket_instances WRITE;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:4
select * from performance_schema.socket_summary_by_event_name
  limit 1;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:7
select * from performance_schema.socket_summary_by_event_name
  where event_name='FOO';
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:12
insert into performance_schema.socket_summary_by_event_name
  set event_name='FOO',
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:18
update performance_schema.socket_summary_by_event_name
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:22
update performance_schema.socket_summary_by_event_name
  set count_star=12 where event_name like "FOO";
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:26
delete from performance_schema.socket_summary_by_event_name
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:30
delete from performance_schema.socket_summary_by_event_name;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:33
LOCK TABLES performance_schema.socket_summary_by_event_name READ;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_event_name.test:37
LOCK TABLES performance_schema.socket_summary_by_event_name WRITE;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:4
select * from performance_schema.socket_summary_by_instance
  limit 1;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:7
select * from performance_schema.socket_summary_by_instance
  where object_instance_begin='FOO';
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:12
insert into performance_schema.socket_summary_by_instance
  set object_instance_begin=1,
  count_star=1, sum_timer_wait=2, min_timer_wait=3,
  avg_timer_wait=4, max_timer_wait=5;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:18
update performance_schema.socket_summary_by_instance
  set count_star=12;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:22
update performance_schema.socket_summary_by_instance
  set count_star=12 where object_instance_begin like "FOO";
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:26
delete from performance_schema.socket_summary_by_instance
  where count_star=1;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:30
delete from performance_schema.socket_summary_by_instance;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:33
LOCK TABLES performance_schema.socket_summary_by_instance READ;
--#
-- source: suite/perfschema/t/dml_socket_summary_by_instance.test:37
LOCK TABLES performance_schema.socket_summary_by_instance WRITE;
--#
-- source: suite/perfschema/t/dml_status_by_account.test:4
select * from performance_schema.status_by_account
  where variable_name like 'bytes_%' limit 1;
--#
-- source: suite/perfschema/t/dml_status_by_account.test:7
select * from performance_schema.status_by_account
  where variable_name='FOO';
--#
-- source: suite/perfschema/t/dml_status_by_account.test:12
insert into performance_schema.status_by_account
  set user='USER', host='HOST', variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_account.test:16
update performance_schema.status_by_account
  set variable_name='FOO', variable_value='BAR';
--#
-- source: suite/perfschema/t/dml_status_by_account.test:20
update performance_schema.status_by_account
  set variable_name='FOO' where user <> 'USER';
