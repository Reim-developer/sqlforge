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
-- source: suite/innodb/t/alter_multivalue.test:44
SELECT id, CAST(json_value AS CHAR) json_value
FROM test
WHERE id IN (1311, 1312);
--#
-- source: suite/innodb/t/alter_page_size.test:12
create table t1 (f1 int primary key, f3 linestring not null,
  spatial key(f3)) engine=innodb row_format=compressed key_block_size=1;
--#
-- source: suite/innodb/t/alter_page_size.test:33
alter table t1 row_format=dynamic, key_block_size=0, algorithm=inplace;
--#
-- source: suite/innodb/t/alter_rename_existing.test:12
SET @old_innodb_file_per_table = @@innodb_file_per_table;
--#
-- source: suite/innodb/t/alter_rename_existing.test:15
CREATE TABLE t1 (a SERIAL, b CHAR(10)) ENGINE=Memory;
--#
-- source: suite/innodb/t/alter_rename_existing.test:16
INSERT INTO t1(b) VALUES('one'), ('two'), ('three');
--#
-- source: suite/innodb/t/alter_rename_existing.test:28
ALTER TABLE t1 ENGINE = InnoDB;
--#
-- source: suite/innodb/t/alter_rename_existing.test:33
ALTER TABLE t1 RENAME TO t2, ENGINE = INNODB;
--#
-- source: suite/innodb/t/alter_rename_existing.test:48
CREATE TABLE t1 (a SERIAL, b CHAR(20)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_rename_existing.test:51
SELECT name, space_type FROM information_schema.innodb_tables WHERE name = 'test/t1';
--#
-- source: suite/innodb/t/alter_rename_existing.test:56
ALTER TABLE t1 ADD COLUMN c INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_rename_existing.test:57
ALTER TABLE t1 ADD COLUMN d INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_rename_existing.test:71
ALTER TABLE t1 TABLESPACE=innodb_file_per_table, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_rename_existing.test:74
ALTER TABLE t1 TABLESPACE=innodb_file_per_table, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_rename_existing.test:101
ALTER TABLE t1 ADD COLUMN e INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_rename_existing.test:109
ALTER TABLE t1 TABLESPACE=innodb_system, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_rename_existing.test:115
ALTER TABLE t1 TABLESPACE=s1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_rename_existing.test:127
ALTER TABLE t1 TABLESPACE=s1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_rename_existing.test:133
ALTER TABLE t1 TABLESPACE=innodb_system, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_rename_existing.test:155
ALTER TABLE test.t1 RENAME TO test2.t2;
--#
-- source: suite/innodb/t/alter_rename_existing.test:156
SELECT name, space_type FROM information_schema.innodb_tables WHERE name = 'test%';
--#
-- source: suite/innodb/t/alter_rename_existing.test:162
RENAME TABLE test2.t2 TO test3.t3;
--#
-- source: suite/innodb/t/alter_rename_existing.test:168
DROP TABLE test3.t3;
--#
-- source: suite/innodb/t/alter_rename_existing.test:171
DROP DATABASE test3;
--#
-- source: suite/innodb/t/alter_rename_existing.test:174
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot rename '.*' to '.*' for space ID .* because the target file exists. Remove the target file and try again");
--#
-- source: suite/innodb/t/alter_rename_existing_xtra.test:70
SELECT name, space=0 FROM information_schema.innodb_tables WHERE name = 'test/t1';
--#
-- source: suite/innodb/t/alter_rename_existing_xtra.test:84
ALTER TABLE t1 ADD COLUMN e1 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_rename_existing_xtra.test:85
ALTER TABLE t1 ADD COLUMN e2 INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/alter_rename_existing_xtra.test:150
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Operating system error number 13 in a file operation.");
--#
-- source: suite/innodb/t/alter_rename_existing_xtra.test:151
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The error means mysqld does not have the access rights to the directory.");
--#
-- source: suite/innodb/t/alter_rename_existing_xtra.test:152
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot create file '.*'");
--#
-- source: suite/innodb/t/alter_rename_files.test:5
CREATE TABLE t1 (x INT NOT NULL UNIQUE KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_rename_files.test:11
SET DEBUG_SYNC='commit_cache_rebuild SIGNAL ready WAIT_FOR finish';
--#
-- source: suite/innodb/t/alter_rename_files.test:17
SET DEBUG_SYNC='now WAIT_FOR ready';
--#
-- source: suite/innodb/t/alter_rename_files.test:21
SET DEBUG_SYNC='now SIGNAL finish';
--#
-- source: suite/innodb/t/alter_rename_self_referencing_fk.test:5
CREATE TABLE t1 (
  c4 INT NOT NULL,
  UNIQUE KEY c1 (c4),
  UNIQUE KEY c4 (c4),
  CONSTRAINT t1_ibfk_1 FOREIGN KEY (c4) REFERENCES t1 (c4)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_rename_self_referencing_fk.test:12
ALTER TABLE t1 RENAME COLUMN c4 TO c7;
--#
-- source: suite/innodb/t/alter_table_rebuild_duplicate_record.test:15
CREATE TABLE t1 (pk CHAR(5) PRIMARY KEY);
--#
-- source: suite/innodb/t/alter_table_rebuild_duplicate_record.test:16
INSERT INTO t1 VALUES ('aaaaa'), ('bbbbb'), ('ccccc'), ('ddddd'), ('eeeee');
--#
-- source: suite/innodb/t/alter_table_rebuild_duplicate_record.test:19
SET DEBUG='+d,ddl_buf_add_two';
--#
-- source: suite/innodb/t/alter_table_rebuild_duplicate_record.test:20
SET DEBUG_SYNC='ddl_bulk_inserter_latches_released SIGNAL latches_released WAIT_FOR go';
--#
-- source: suite/innodb/t/alter_table_rebuild_duplicate_record.test:25
SET DEBUG_SYNC='now WAIT_FOR latches_released';
--#
-- source: suite/innodb/t/alter_table_rebuild_duplicate_record.test:26
INSERT INTO t1 VALUES ('ccaaa');
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:12
CREATE PROCEDURE test.insert_records (IN record_count INT)
BEGIN
    DECLARE counter INT DEFAULT 1;

    WHILE counter <= record_count DO
        INSERT INTO test.t1 VALUES (0);
        SET counter = counter + 1;
    END WHILE;
END;
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:31
INSERT INTO t1 VALUES ('aaaaa'), ('bbbbb'), ('bbbcc'), ('ccccc'), ('ddddd'), ('eeeee');
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:34
DELETE FROM t1 WHERE pk = 'bbbcc';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:37
SET SESSION DEBUG='+d,ddl_buf_add_two';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:51
SET SESSION DEBUG='-d,ddl_buf_add_two';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:71
DELETE FROM t1 WHERE pk = 'aaaaa';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:107
DELETE FROM t1 WHERE pk = 'bbbbb';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:143
DELETE FROM t1 WHERE pk = 'ccccc';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:178
CREATE TABLE t1 (id int AUTO_INCREMENT NOT NULL, PRIMARY KEY(id)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:183
CALL insert_records(8);
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:188
DELETE FROM t1 WHERE id > 2 AND id < 7;
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:192
SET DEBUG_SYNC='pcursor_move_to_next_block_latches_released SIGNAL latches_released WAIT_FOR go EXECUTE 2';
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:197
SET SESSION debug="+d,pcursor_move_to_next_block_release_latches";
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:222
SET SESSION debug="-d,pcursor_move_to_next_block_release_latches";
--#
-- source: suite/innodb/t/alter_table_rebuild_missing_record.test:241
DROP PROCEDURE test.insert_records;
--#
-- source: suite/innodb/t/alter_table_redundant.test:10
CREATE TABLE t(C INT) ROW_FORMAT=redundant ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_table_redundant.test:15
ALTER TABLE t ROW_FORMAT=REDUNDANT KEY_BLOCK_SIZE=0, ALGORITHM=DEFAULT;
--#
-- source: suite/innodb/t/alter_table_stage_progress.test:6
SET SESSION innodb_ddl_threads=1;
--#
-- source: suite/innodb/t/alter_table_stage_progress.test:7
SET SESSION innodb_parallel_read_threads=1;
--#
-- source: suite/innodb/t/alter_table_stage_progress.test:9
CREATE TABLE wl5889 (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/alter_table_stage_progress.test:11
ALTER TABLE wl5889 ADD COLUMN b INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_table_stage_progress.test:24
SELECT
event_name,
work_completed > 0,
work_estimated > 0,
work_completed <= work_estimated
FROM performance_schema.events_stages_history
WHERE event_name LIKE 'stage/innodb/alter table%'
ORDER BY 1;
--#
-- source: suite/innodb/t/alter_table_stage_progress.test:33
DROP TABLE wl5889;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:16
SET innodb_tmpdir='/var/tmp';
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:18
CREATE DATABASE test_db;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:22
CREATE PROCEDURE test_db.check_read_write_io_threshold(IN threshold DOUBLE)
BEGIN
   SELECT
     SUM_NUMBER_OF_BYTES_READ < threshold AS is_total_read_less_than_threshold,
     SUM_NUMBER_OF_BYTES_WRITE < threshold AS is_total_written_less_than_threshold,
     ABS(SUM_NUMBER_OF_BYTES_READ - SUM_NUMBER_OF_BYTES_WRITE) <=
         (10 * 1024 * 1024) AS is_read_write_within_tolerance
   FROM performance_schema.file_summary_by_instance
   WHERE file_name LIKE '%/var/tmp/Innodb Merge Temp File';
END;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:38
SELECT COUNT(*) FROM test_db.test_table;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:41
SHOW CREATE TABLE test_db.test_table;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:52
TRUNCATE `performance_schema`.`file_summary_by_instance`;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:56
ALTER TABLE test_db.test_table ENGINE INNODB, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:60
CALL test_db.check_read_write_io_threshold(2.15 * 1024 * 1024 * 1024);
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:67
SET innodb_ddl_threads=8;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:83
SET innodb_ddl_threads=1;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:99
SET innodb_ddl_buffer_size=18874368;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:107
CALL test_db.check_read_write_io_threshold(1.15 * 1024 * 1024 * 1024);
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:117
SET innodb_ddl_buffer_size=3145728;
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:125
CALL test_db.check_read_write_io_threshold(1.75 * 1024 * 1024 * 1024);
--#
-- source: suite/innodb/t/alter_table_temp_files_io.test:128
DROP DATABASE test_db;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:15
CREATE TABLE t1 (
    id0 int,
    id1 int,
    PRIMARY KEY (id0, id1)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:21
INSERT INTO t1(id0, id1) VALUES
(1, 1),
(2, 2),
(2, 3);
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:27
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY(id0), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:30
SELECT * FROM t1 ORDER BY id0, id1;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:39
CREATE TABLE t2 (
    id0 int,
    id1 int,
    id2 int,
    PRIMARY KEY (id0, id2)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:46
INSERT INTO t2(id0, id1, id2) VALUES
(1, 2, 3),
(1, 2, 4),
(1, 3, 5);
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:52
ALTER TABLE t2 DROP PRIMARY KEY, ADD PRIMARY KEY(id1), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:54
ALTER TABLE t2 DROP PRIMARY KEY, ADD PRIMARY KEY(id1, id2), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:57
SELECT * FROM t2 ORDER BY id0, id1, id2;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:66
CREATE TABLE t3 (
    id0 int,
    id1 char(2),
    id2 varchar(3),
    id3 date,
    id4 bool,
    PRIMARY KEY (id0)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:75
INSERT INTO t3(id0, id1, id2, id3, id4) VALUES
(1, '22', '3', '2020-01-01', true),
(2, '33', '4', '2020-02-01', false),
(3, '22', '3', '2020-01-01', true);
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:81
ALTER TABLE t3 DROP PRIMARY KEY, ADD PRIMARY KEY(id1, id2), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:88
ALTER TABLE t3 DROP PRIMARY KEY, ADD PRIMARY KEY(id0, id1, id2, id3, id4), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:91
ALTER TABLE t3 DROP PRIMARY KEY, ADD PRIMARY KEY(id1, id2, id3, id4), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/alter_table_update_primary_key.test:94
SELECT * FROM t3 ORDER BY id0, id1, id2, id3, id4;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:9
CREATE TABLE t1 (col1 INT, col2 INT) ENGINE = InnoDB TABLESPACE innodb_file_per_table PARTITION BY KEY(col1) PARTITIONS 3;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:14
ALTER TABLE t1 ENGINE = InnoDB TABLESPACE s1;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:20
ALTER TABLE t1 ENGINE = InnoDB TABLESPACE innodb_file_per_table;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:30
CREATE TABLE t1 (col1 INT, col2 INT) ENGINE = InnoDB TABLESPACE innodb_system PARTITION BY KEY(col1) PARTITIONS 3;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:41
ALTER TABLE t1 ENGINE = InnoDB TABLESPACE innodb_system;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:51
CREATE TABLE t1 (col1 INT, col2 INT) ENGINE = InnoDB TABLESPACE s1 PARTITION BY KEY(col1) PARTITIONS 3;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:100
CREATE TABLE t1 (col1 INT) ENGINE = InnoDB TABLESPACE gt1;
--#
-- source: suite/innodb/t/alter_tablespace_partition.test:115
ALTER TABLE t1 ENGINE = InnoDB TABLESPACE gt1;
--#
-- source: suite/innodb/t/analyze_table.test:10
CREATE PROCEDURE populate_t1()
BEGIN
        DECLARE i int DEFAULT 1;

        START TRANSACTION;
        WHILE (i <= 1000000) DO
                INSERT INTO t1 VALUES (i, i, CONCAT('a', i));
                SET i = i + 1;
        END WHILE;
        COMMIT;
END|
DELIMITER ;|

CREATE TABLE t1(
        class   INT,
        id      INT,
        title   VARCHAR(100)
) ENGINE=InnoDB;


CALL populate_t1();


SELECT COUNT(*) FROM t1;

SET GLOBAL innodb_stats_persistent_sample_pages=2000;

ANALYZE TABLE t1;

DROP TABLE t1;

DROP PROCEDURE populate_t1;

SET GLOBAL innodb_stats_persistent_sample_pages=default;
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:13
CALL mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace .*, name '.*', file '*.*' is missing!");
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:14
CALL mtr.add_suppression("Operating system error number .* in a file operation.");
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:15
CALL mtr.add_suppression("The error means the system cannot find the path specified.");
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:16
call mtr.add_suppression("Cannot open datafile for read-only: .*");
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:20
CREATE DATABASE db_a;
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:21
CREATE DATABASE db_b;
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:27
(a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b VARCHAR(100), c INT NOT NULL, FULLTEXT KEY b_k(b));
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:30
(2, "filler2", 2), (3, "FILLER3", 3), (4, "Filler4", 4), (5, "5", 5),
(6, "filler6", 6);
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:45
DROP DATABASE db_a;
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:46
DROP DATABASE db_b;
--#
-- source: suite/innodb/t/atomic_rename_debug_database.test:49
call mtr.add_suppression("\\[ERROR\\].*Scanned file '.*' for tablespace .* cannot be opened because it is not in a sub-directory named for the schema");
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:13
CALL mtr.add_suppression(".*Could not find a valid tablespace file for");
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:18
INSERT INTO t2 VALUES(10);
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:19
INSERT INTO t2 VALUES(11);
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:21
SET SESSION DEBUG = "+d,ib_truncate_crash_after_rename";
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:30
SET SESSION DEBUG = "+d,ib_truncate_crash_after_drop_old_table";
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:39
SET SESSION DEBUG = "+d,ib_truncate_crash_after_create_new_table";
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:48
SET SESSION DEBUG = "+d,ib_truncate_crash_after_innodb_complete";
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:57
SET SESSION DEBUG = "+d,ib_truncate_rollback_test";
--#
-- source: suite/innodb/t/atomic_truncate_crash.test:85
SET SESSION DEBUG = "-d,ib_truncate_rollback_test";
--#
-- source: suite/innodb/t/attachable_trx.test:6
SET @debug_saved = @@debug;
--#
-- source: suite/innodb/t/attachable_trx.test:12
CREATE TABLE t1(a INT PRIMARY KEY AUTO_INCREMENT, b VARCHAR(255)) engine = innodb;
--#
-- source: suite/innodb/t/attachable_trx.test:15
INSERT INTO t1(b) VALUES ('aaa');
--#
-- source: suite/innodb/t/attachable_trx.test:16
INSERT INTO t1(b) VALUES ('bbb');
--#
-- source: suite/innodb/t/attachable_trx.test:17
INSERT INTO t1(b) VALUES ('ccc');
--#
-- source: suite/innodb/t/attachable_trx.test:34
INSERT INTO t1(b) VALUES ('ddd');
--#
-- source: suite/innodb/t/attachable_trx.test:44
SET @@debug = '+d,use_attachable_trx';
--#
-- source: suite/innodb/t/attachable_trx.test:46
SET @@debug = '-d,use_attachable_trx';
--#
-- source: suite/innodb/t/attachable_trx.test:75
UPDATE t1 SET b = 'zzz' WHERE a = 2;
--#
-- source: suite/innodb/t/attachable_trx.test:119
UPDATE t1 SET b = 'xxx' WHERE a = 2;
--#
-- source: suite/innodb/t/attachable_trx.test:134
ROLLBACK TO SAVEPOINT sp1;
--#
-- source: suite/innodb/t/attachable_trx.test:151
SET @@debug = @debug_saved;
--#
-- source: suite/innodb/t/auto_increment.test:38
SET @default_innodb_autoinc_lock_mode = @@global.innodb_autoinc_lock_mode;
--#
-- source: suite/innodb/t/auto_increment.test:40
SELECT @@global.innodb_autoinc_lock_mode;
--#
-- source: suite/innodb/t/auto_increment.test:42
SET @default_auto_increment_offset = @@global.auto_increment_offset;
--#
-- source: suite/innodb/t/auto_increment.test:43
SET @default_auto_increment_increment = @@global.auto_increment_increment;
--#
-- source: suite/innodb/t/auto_increment.test:46
CREATE TABLE t3(cc INT);
--#
-- source: suite/innodb/t/auto_increment.test:47
INSERT INTO t3 VALUES (10),(20),(30),(40),(50),(60),(70),(80);
--#
-- source: suite/innodb/t/auto_increment.test:48
CREATE TABLE t4(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, cc INT);
--#
-- source: suite/innodb/t/auto_increment.test:49
INSERT INTO t4(cc) SELECT * FROM t3;
--#
-- source: suite/innodb/t/auto_increment.test:69
CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, bb INT);
--#
-- source: suite/innodb/t/auto_increment.test:73
CREATE PROCEDURE POP1()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<= 10) DO
INSERT INTO t1 VALUES(NULL,i);
IF ((i%2) =0 ) THEN
DELETE FROM t1 WHERE bb=i;
END IF;
SET i = i+1;
END WHILE;
END //
DELIMITER ;//


--connection conn1

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

--connection conn2
SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2



SET @@global.auto_increment_offset = 9;
SET @@global.auto_increment_increment = 10;

TRUNCATE TABLE t1;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

--connection conn2
SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP1;
DROP TABLE t1;


--echo 


connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);
CREATE TABLE t2 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t1 (aa INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:153
CREATE PROCEDURE POP()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i <= 10) DO
INSERT INTO t1 VALUES(i);
SET i =  i +1;
END WHILE;
INSERT INTO t2(aa) SELECT * FROM t1;

END //
DELIMITER ;//



--connection conn1

--send CALL POP()



--connection conn2

CALL POP();


--connection conn1
--reap




--connection default
--disconnect conn1
--disconnect conn2



SET @@global.auto_increment_offset = 7;
SET @@global.auto_increment_increment = 15;

TRUNCATE TABLE t1;
TRUNCATE TABLE t2;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP()



--connection conn2

CALL POP();


--connection conn1
--reap



--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_increment = @default_auto_increment_increment;
SET @@global.auto_increment_offset = @default_auto_increment_offset;
DROP TABLE t1;
DROP TABLE t2;
DROP PROCEDURE POP;

--echo 


connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);
CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, cc INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:234
CREATE PROCEDURE POP2(IN j INT)
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<=5) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES(100+j,20);
WHILE(i>=5 && i<=10) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES (200+j,25);
WHILE(i>=10 && i<=15) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;

END //

DELIMITER ;//


--connection conn1

--send CALL POP2(1)


--connection conn2
CALL POP2(120);


--connection conn1
--reap


SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2



SET @@global.auto_increment_offset = 13;
SET @@global.auto_increment_increment = 43;

TRUNCATE TABLE t1;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP2(1)


--connection conn2
CALL POP2(280);


--connection conn1
--reap


SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP2;
DROP TABLE t1;






--echo 


CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL);

SELECT * FROM t1;

DROP TABLE t1;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t2(aa INT);

INSERT INTO t2 VALUES(1),(2),(3),(4),(5),(6),(7);
START TRANSACTION;
INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

ROLLBACK;

INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

DROP TABLE t1;
DROP TABLE t2;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;

DROP TABLE t1;

--echo 

SET @@auto_increment_offset = 17;
SET @@auto_increment_increment = 40;


CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL);


SELECT * FROM t1;

DROP TABLE t1;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t2(aa INT);

INSERT INTO t2 VALUES(1),(2),(3),(4),(5),(6),(7);
START TRANSACTION;
INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

ROLLBACK;

INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

DROP TABLE t1;
DROP TABLE t2;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;

DROP TABLE t1;

SET @@auto_increment_offset = @default_auto_increment_offset;
SET @@auto_increment_increment = @default_auto_increment_increment;

--echo 



connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, bb INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:448
CREATE PROCEDURE POP1()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<= 10) DO
INSERT INTO t1 VALUES(NULL,i);
SET i = i+1;
END WHILE;
END //
DELIMITER ;//


--connection conn1

START TRANSACTION;
--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap


SELECT COUNT(*) FROM t1;

ROLLBACK;

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2

DROP PROCEDURE POP1;
DROP TABLE t1;




connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, cc INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:508
CREATE PROCEDURE POP2(IN j INT)
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<=5) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES(100+j,20);
WHILE(i>=5 && i<=10) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES (200+j,25);
WHILE(i>=10 && i<=15) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;

END //

DELIMITER ;//


--connection conn1

START TRANSACTION;
--send CALL POP2(1)


--connection conn2

CALL POP2(60);


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

ROLLBACK;

--send CALL POP2(1)


--connection conn2

CALL POP2(280);


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2

DROP PROCEDURE POP2;
DROP TABLE t1;




--echo 

CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:852
CREATE PROCEDURE POP1()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<= 10) DO
INSERT INTO t1 VALUES(NULL,i);
IF ( (i%2) = 0 ) THEN
DELETE FROM t1 WHERE bb=i;
END IF;
SET i = i+1;
END WHILE;
END //
DELIMITER ;//


--connection conn1

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

--connection conn2

SELECT COUNT(*) FROM t1;


--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset=10;
SET @@global.auto_increment_increment=25;

TRUNCATE TABLE t1;


connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

--connection conn1

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

--connection conn2
SELECT COUNT(*) FROM t1;


--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP1;
DROP TABLE t1;

--echo 

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);
CREATE TABLE t2 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t1 (aa INT);


DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:931
CREATE PROCEDURE POP()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i <= 10) DO
INSERT INTO t1 VALUES(i);
SET i =  i +1;
END WHILE;
INSERT INTO t2(aa) SELECT * FROM t1;

END //

DELIMITER ;//


--connection conn1

--send CALL POP()



--connection conn2

CALL POP();


--connection conn1
--reap



--connection default
--disconnect conn1
--disconnect conn2


SET @@global.auto_increment_offset = 16;
SET @@global.auto_increment_increment = 32;

TRUNCATE TABLE t1;
TRUNCATE TABLE t2;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP()



--connection conn2

CALL POP();


--connection conn1
--reap



--connection default
--disconnect conn1
--disconnect conn2

SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP;
DROP TABLE t1;
DROP TABLE t2;

--echo 


connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, cc INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:1012
CREATE PROCEDURE POP2(IN j INT)
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<=5) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES(100+j,20);
WHILE(i>=5 && i<=10) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES (200+j,25);
WHILE(i>=10 && i<=15) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;

END //

DELIMITER ;//


--connection conn1

--send CALL POP2(1)


--connection conn2

CALL POP2(70);


--connection conn1
--reap


--connection conn2
SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2


SET @@global.auto_increment_offset = 3;
SET @@global.auto_increment_increment = 4;
TRUNCATE TABLE t1;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP2(1)


--connection conn2

CALL POP2(80);


--connection conn1
--reap


--connection conn2
SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP2;
DROP TABLE t1;






--echo 


CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL);


SELECT * FROM t1;

DROP TABLE t1;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t2(aa INT);

INSERT INTO t2 VALUES(1),(2),(3),(4),(5),(6),(7);
START TRANSACTION;
INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

ROLLBACK;

INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

DROP TABLE t1;
DROP TABLE t2;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;

DROP TABLE t1;

--echo 

SET @@auto_increment_offset = 17;
SET @@auto_increment_increment = 40;


CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL);


SELECT * FROM t1;

DROP TABLE t1;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t2(aa INT);

INSERT INTO t2 VALUES(1),(2),(3),(4),(5),(6),(7);
START TRANSACTION;
INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

ROLLBACK;

INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

DROP TABLE t1;
DROP TABLE t2;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;

DROP TABLE t1;

SET @@auto_increment_offset = @default_auto_increment_offset;
SET @@auto_increment_increment = @default_auto_increment_increment;

--echo 



connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, bb INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:1290
CREATE PROCEDURE POP2(IN j INT)
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<=5) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES(100+j,20);
WHILE(i>=5 && i<=10) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES (200+j,25);
WHILE(i>=10 && i<=15) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;

END //

DELIMITER ;//


--connection conn1

START TRANSACTION;
--send CALL POP2(1)


--connection conn2

CALL POP2(51);


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

ROLLBACK;

--send CALL POP2(1)


--connection conn2

CALL POP2(150);


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2

DROP PROCEDURE POP2;
DROP TABLE t1;





--echo 

CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:1565
CREATE PROCEDURE POP1()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<= 10) DO
INSERT INTO t1 VALUES(NULL,i);
IF ((i%2) = 0) THEN
DELETE FROM t1 WHERE bb=i;
END IF;
SET i = i+1;
END WHILE;
END //
DELIMITER ;//


--connection conn1

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

--connection conn2
SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2

SET @@global.auto_increment_offset = 30;
SET @@global.auto_increment_increment = 48;

TRUNCATE TABLE t1;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP1()


--connection conn2

CALL POP1();


--connection conn1
--reap

--connection conn2

SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2

SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP1;
DROP TABLE t1;


--echo 

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);
CREATE TABLE t2 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t1 (aa INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:1644
CREATE PROCEDURE POP()
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i <= 10) DO
INSERT INTO t1 VALUES(i);
SET i =  i +1;
END WHILE;
INSERT INTO t2(aa) SELECT * FROM t1;

END //

DELIMITER ;//


--connection conn1

--send CALL POP()


--connection conn2

CALL POP();


--connection conn1
--reap



--connection default
--disconnect conn1
--disconnect conn2


SET @@global.auto_increment_offset = 12;
SET @@global.auto_increment_increment = 50;

TRUNCATE TABLE t1;
TRUNCATE TABLE t2;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP()


--connection conn2

CALL POP();


--connection conn1
--reap




--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP;
DROP TABLE t1;
DROP TABLE t2;

--echo 


connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, cc INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:1723
CREATE PROCEDURE POP2(IN j INT)
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<=5) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES(100+j,20);
WHILE(i>=5 && i<=10) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES (200+j,25);
WHILE(i>=10 && i<=15) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;

END //

DELIMITER ;//


--connection conn1

--send CALL POP2(1)


--connection conn2
CALL POP2(50);


--connection conn1
--reap

--connection conn2
SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2


SET @@global.auto_increment_offset = 32;
SET @@global.auto_increment_increment = 100;

TRUNCATE TABLE t1;

connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);


--connection conn1

--send CALL POP2(1)


--connection conn2
CALL POP2(180);


--connection conn1
--reap


SELECT COUNT(*) FROM t1;


--connection default
--disconnect conn1
--disconnect conn2
SET @@global.auto_increment_offset = @default_auto_increment_offset;
SET @@global.auto_increment_increment = @default_auto_increment_increment;
DROP PROCEDURE POP2;
DROP TABLE t1;





--echo 


CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL);


SELECT * FROM t1;

DROP TABLE t1;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t2(aa INT);

INSERT INTO t2 VALUES(1),(2),(3),(4),(5),(6),(7);
START TRANSACTION;
INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

ROLLBACK;

INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

DROP TABLE t1;
DROP TABLE t2;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;

DROP TABLE t1;

--echo 

SET @@auto_increment_offset = 17;
SET @@auto_increment_increment = 40;


CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL);


SELECT * FROM t1;

DROP TABLE t1;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);
CREATE TABLE t2(aa INT);

INSERT INTO t2 VALUES(1),(2),(3),(4),(5),(6),(7);
START TRANSACTION;
INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

ROLLBACK;

INSERT INTO t1(aa) SELECT * FROM t2;

SELECT * FROM t1;

DROP TABLE t1;
DROP TABLE t2;



CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY);

START TRANSACTION;
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;
ROLLBACK;

INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (23),(24);
INSERT INTO t1 VALUES (NULL),(NULL),(NULL);
INSERT INTO t1 VALUES (34);

SELECT * FROM t1;

DROP TABLE t1;

SET @@auto_increment_offset = @default_auto_increment_offset;
SET @@auto_increment_increment = @default_auto_increment_increment;

--echo 



connect (conn1,localhost,root,,);
connect (conn2,localhost,root,,);

CREATE TABLE t1 (pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, bb INT);

DELIMITER;
--#
-- source: suite/innodb/t/auto_increment.test:1996
CREATE PROCEDURE POP2(IN j INT)
BEGIN
DECLARE i INT DEFAULT 1;
WHILE (i<=5) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES(100+j,20);
WHILE(i>=5 && i<=10) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;
INSERT INTO t1 VALUES (200+j,25);
WHILE(i>=10 && i<=15) DO
INSERT INTO t1(cc) VALUES(i);
SET i=i+1;
END WHILE;

END //

DELIMITER ;//


--connection conn1

START TRANSACTION;
--send CALL POP2(1)


--connection conn2

CALL POP2(120);


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

ROLLBACK;

--send CALL POP2(1)


--connection conn2

CALL POP2(280);


--connection conn1
--reap

SELECT COUNT(*) FROM t1;

--connection default
--disconnect conn1
--disconnect conn2

DROP PROCEDURE POP2;
DROP TABLE t1;






--echo 

CREATE TABLE t1(pkey INT NOT NULL AUTO_INCREMENT PRIMARY KEY, aa INT);

DELIMITER;
--#
-- source: suite/innodb/t/autoinc_debug.test:5
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY)ENGINE=INNODB;
--#
-- source: suite/innodb/t/autoinc_debug.test:8
SET AUTO_INCREMENT_INCREMENT = 1;
--#
-- source: suite/innodb/t/autoinc_debug.test:16
SET AUTO_INCREMENT_INCREMENT = 2;
--#
-- source: suite/innodb/t/autoinc_debug.test:18
SET DEBUG_SYNC= 'ib_after_row_insert SIGNAL opened WAIT_FOR flushed1';
--#
-- source: suite/innodb/t/autoinc_debug.test:25
SET DEBUG_SYNC= 'ib_after_row_insert_step SIGNAL flushed1 WAIT_FOR opened1';
--#
-- source: suite/innodb/t/autoinc_debug.test:33
SET DEBUG_SYNC= 'now SIGNAL opened1';
--#
-- source: suite/innodb/t/autoinc_debug.test:47
CREATE TABLE t1(id INT AUTO_INCREMENT PRIMARY KEY)ENGINE=INNODB;
--#
-- source: suite/innodb/t/autoinc_debug.test:54
SET DEBUG_SYNC = 'now SIGNAL flushed';
--#
-- source: suite/innodb/t/autoinc_debug.test:61
SET DEBUG_SYNC= 'now WAIT_FOR flushed';
--#
-- source: suite/innodb/t/autoinc_persist.test:10
CALL mtr.add_suppression("\\[ERROR\\].*MLOG_FILE_RENAME: Invalid to file name");
--#
-- source: suite/innodb/t/autoinc_persist.test:15
CREATE TABLE t1(a TINYINT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:16
INSERT INTO t1 VALUES(0), (0), (0), (0), (-1), (-10), (0),
(20), (30), (31);
--#
-- source: suite/innodb/t/autoinc_persist.test:20
CREATE TABLE t2(a TINYINT UNSIGNED AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:22
INSERT INTO t2 VALUES(-5);
--#
-- source: suite/innodb/t/autoinc_persist.test:23
INSERT INTO t2 VALUES(0), (0), (0), (0), (8), (10), (0),
(20), (30), (31);
--#
-- source: suite/innodb/t/autoinc_persist.test:27
CREATE TABLE t3(a SMALLINT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:28
INSERT INTO t3 VALUES(0), (0), (0), (0), (-1), (-10), (0),
(20), (30), (31), (1024), (4096);
--#
-- source: suite/innodb/t/autoinc_persist.test:32
CREATE TABLE t4(a SMALLINT UNSIGNED AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:34
INSERT INTO t4 VALUES(-5);
--#
-- source: suite/innodb/t/autoinc_persist.test:35
INSERT INTO t4 VALUES(0), (0), (0), (0), (8), (10), (0),
(20), (30), (31), (1024), (4096);
--#
-- source: suite/innodb/t/autoinc_persist.test:39
CREATE TABLE t5(a MEDIUMINT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:40
INSERT INTO t5 VALUES(0), (0), (0), (0), (-1), (-10), (0),
(20), (30), (31), (1000000), (1000005);
--#
-- source: suite/innodb/t/autoinc_persist.test:44
CREATE TABLE t6(a MEDIUMINT UNSIGNED AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:46
INSERT INTO t6 VALUES(-5);
--#
-- source: suite/innodb/t/autoinc_persist.test:47
INSERT INTO t6 VALUES(0), (0), (0), (0), (8), (10), (0),
(20), (30), (31), (1000000), (1000005);
--#
-- source: suite/innodb/t/autoinc_persist.test:51
CREATE TABLE t7(a INT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:52
INSERT INTO t7 VALUES(0), (0), (0), (0), (-1), (-10), (0),
(20), (30), (31), (100000000), (100000008);
--#
-- source: suite/innodb/t/autoinc_persist.test:56
CREATE TABLE t8(a INT UNSIGNED AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:58
INSERT INTO t8 VALUES(-5);
--#
-- source: suite/innodb/t/autoinc_persist.test:59
INSERT INTO t8 VALUES(0), (0), (0), (0), (8), (10), (0),
(20), (30), (31), (100000000), (100000008);
--#
-- source: suite/innodb/t/autoinc_persist.test:63
CREATE TABLE t9(a BIGINT AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:64
INSERT INTO t9 VALUES(0), (0), (0), (0), (-1), (-10), (0),
(20), (30), (31), (100000000000), (100000000006);
--#
-- source: suite/innodb/t/autoinc_persist.test:66
SELECT * FROM t9;
--#
-- source: suite/innodb/t/autoinc_persist.test:68
CREATE TABLE t10(a BIGINT UNSIGNED AUTO_INCREMENT KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:70
INSERT INTO t10 VALUES(-5);
--#
-- source: suite/innodb/t/autoinc_persist.test:71
INSERT INTO t10 VALUES(0), (0), (0), (0), (8), (10), (0),
(20), (30), (31), (100000000000), (100000000006);
--#
-- source: suite/innodb/t/autoinc_persist.test:73
SELECT * FROM t10;
--#
-- source: suite/innodb/t/autoinc_persist.test:79
CREATE TABLE t13(a INT AUTO_INCREMENT PRIMARY KEY) ENGINE = InnoDB,
AUTO_INCREMENT = 1234;
--#
-- source: suite/innodb/t/autoinc_persist.test:97
SELECT * FROM t13;
--#
-- source: suite/innodb/t/autoinc_persist.test:98
SHOW CREATE TABLE t13;
--#
-- source: suite/innodb/t/autoinc_persist.test:99
INSERT INTO t13 VALUES(0);
--#
-- source: suite/innodb/t/autoinc_persist.test:100
SELECT a AS `Expect 1234` FROM t13;
--#
-- source: suite/innodb/t/autoinc_persist.test:107
DELETE FROM t1 WHERE a > 30;
--#
-- source: suite/innodb/t/autoinc_persist.test:108
SELECT MAX(a) AS `Expect 30` FROM t1;
--#
-- source: suite/innodb/t/autoinc_persist.test:109
DELETE FROM t3 WHERE a > 2000;
--#
-- source: suite/innodb/t/autoinc_persist.test:110
SELECT MAX(a) AS `Expect 2000` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:111
DELETE FROM t5 WHERE a > 1000000;
--#
-- source: suite/innodb/t/autoinc_persist.test:112
SELECT MAX(a) AS `Expect 1000000` FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist.test:113
DELETE FROM t7 WHERE a > 100000000;
--#
-- source: suite/innodb/t/autoinc_persist.test:114
SELECT MAX(a) AS `Expect 100000000` FROM t7;
--#
-- source: suite/innodb/t/autoinc_persist.test:115
DELETE FROM t9 WHERE a > 100000000000;
--#
-- source: suite/innodb/t/autoinc_persist.test:116
SELECT MAX(a) AS `Expect 100000000000` FROM t9;
--#
-- source: suite/innodb/t/autoinc_persist.test:120
INSERT INTO t1 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:121
SELECT MAX(a) AS `Expect 33` FROM t1;
--#
-- source: suite/innodb/t/autoinc_persist.test:122
INSERT INTO t3 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:123
SELECT MAX(a) AS `Expect 4098` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:124
INSERT INTO t5 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:125
SELECT MAX(a) AS `Expect 1000007` FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist.test:126
INSERT INTO t7 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:127
SELECT MAX(a) AS `Expect 100000010` FROM t7;
--#
-- source: suite/innodb/t/autoinc_persist.test:128
INSERT INTO t9 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:129
SELECT MAX(a) AS `Expect 100000000008` FROM t9;
--#
-- source: suite/innodb/t/autoinc_persist.test:134
INSERT INTO t1 VALUES(40), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:135
INSERT INTO t1 VALUES(42), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:136
SELECT a AS `Expect 43, 42` FROM t1 ORDER BY a DESC LIMIT 4;
--#
-- source: suite/innodb/t/autoinc_persist.test:137
INSERT INTO t3 VALUES(5000), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:138
INSERT INTO t3 VALUES(5010), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:139
SELECT a AS `Expect 5011, 5010` FROM t3 ORDER BY a DESC LIMIT 4;
--#
-- source: suite/innodb/t/autoinc_persist.test:140
INSERT INTO t5 VALUES(1000010), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:141
INSERT INTO t5 VALUES(1000020), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:142
SELECT a AS `Expect 1000021, 1000020` FROM t5 ORDER BY a DESC LIMIT 4;
--#
-- source: suite/innodb/t/autoinc_persist.test:143
INSERT INTO t7 VALUES(100000020), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:144
INSERT INTO t7 VALUES(100000030), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:145
SELECT a AS `Expect 100000031, 100000030` FROM t7 ORDER BY a DESC LIMIT 4;
--#
-- source: suite/innodb/t/autoinc_persist.test:146
INSERT INTO t9 VALUES(100000000010), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:147
INSERT INTO t9 VALUES(100000000020), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:148
SELECT a AS `Expect 100000000021, 100000000020` FROM t9 ORDER BY a DESC LIMIT 4;
--#
-- source: suite/innodb/t/autoinc_persist.test:153
INSERT INTO t1 VALUES(50), (55);
--#
-- source: suite/innodb/t/autoinc_persist.test:155
UPDATE t1 SET a = 105 WHERE a = 5;
--#
-- source: suite/innodb/t/autoinc_persist.test:157
UPDATE t1 SET a = 100 WHERE a = 55;
--#
-- source: suite/innodb/t/autoinc_persist.test:159
INSERT INTO t1 VALUES(102), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:160
SELECT a AS `Expect 107, 106` FROM t1 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:161
DELETE FROM t1 WHERE a > 105;
--#
-- source: suite/innodb/t/autoinc_persist.test:163
SELECT MAX(a) AS `Expect 109` FROM t1;
--#
-- source: suite/innodb/t/autoinc_persist.test:168
INSERT INTO t3 VALUES(60), (65);
--#
-- source: suite/innodb/t/autoinc_persist.test:170
UPDATE t3 SET a = 6005 WHERE a = 5;
--#
-- source: suite/innodb/t/autoinc_persist.test:172
UPDATE t3 SET a = 6000 WHERE a = 60;
--#
-- source: suite/innodb/t/autoinc_persist.test:174
INSERT INTO t3 VALUES(6002), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:175
SELECT a AS `Expect 6007, 6006` FROM t3 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:176
DELETE FROM t3 WHERE a > 6005;
--#
-- source: suite/innodb/t/autoinc_persist.test:177
INSERT INTO t3 VALUES(0);
--#
-- source: suite/innodb/t/autoinc_persist.test:178
SELECT MAX(a) AS `Expect 6009` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:180
INSERT INTO t5 VALUES(100), (200);
--#
-- source: suite/innodb/t/autoinc_persist.test:182
UPDATE t5 SET a = 1000105 WHERE a = 5;
--#
-- source: suite/innodb/t/autoinc_persist.test:184
UPDATE t5 SET a = 1000100 WHERE a = 100;
--#
-- source: suite/innodb/t/autoinc_persist.test:187
INSERT INTO t5 VALUES(1000102), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:188
SELECT a AS `Expect 1000107, 1000106` FROM t5 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:189
DELETE FROM t5 WHERE a > 1000105;
--#
-- source: suite/innodb/t/autoinc_persist.test:190
INSERT INTO t5 VALUES(0);
--#
-- source: suite/innodb/t/autoinc_persist.test:191
SELECT MAX(a) AS `Expect 1000109` FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist.test:193
INSERT INTO t7 VALUES(100), (200);
--#
-- source: suite/innodb/t/autoinc_persist.test:195
UPDATE t7 SET a = 100000105 WHERE a = 5;
--#
-- source: suite/innodb/t/autoinc_persist.test:197
UPDATE t7 SET a = 100000100 WHERE a = 100;
--#
-- source: suite/innodb/t/autoinc_persist.test:200
INSERT INTO t7 VALUES(100000102), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:201
SELECT a AS `Expect 100000107, 100000106` FROM t7 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:202
DELETE FROM t7 WHERE a > 100000105;
--#
-- source: suite/innodb/t/autoinc_persist.test:203
INSERT INTO t7 VALUES(0);
--#
-- source: suite/innodb/t/autoinc_persist.test:204
SELECT MAX(a) AS `Expect 100000109` FROM t7;
--#
-- source: suite/innodb/t/autoinc_persist.test:208
INSERT INTO t9 VALUES(100), (200);
--#
-- source: suite/innodb/t/autoinc_persist.test:210
UPDATE t9 SET a = 100000000105 WHERE a = 5;
--#
-- source: suite/innodb/t/autoinc_persist.test:212
UPDATE t9 SET a = 100000000100 WHERE a = 100;
--#
-- source: suite/innodb/t/autoinc_persist.test:215
INSERT INTO t9 VALUES(100000000102), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:216
SELECT a AS `Expect 100000000107, 100000000106` FROM t9 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:217
DELETE FROM t9 WHERE a > 100000000105;
--#
-- source: suite/innodb/t/autoinc_persist.test:218
INSERT INTO t9 VALUES(0);
--#
-- source: suite/innodb/t/autoinc_persist.test:219
SELECT MAX(a) AS `Expect 100000000109` FROM t9;
--#
-- source: suite/innodb/t/autoinc_persist.test:224
SELECT a AS `Expect 110, 111` FROM t1 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:227
SELECT a AS `Expect 6010, 6011` FROM t3 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:230
SELECT a AS `Expect 1100111, 1100110` FROM t5 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:233
SELECT a AS `Expect 100000111, 100000110` FROM t7 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:236
SELECT a AS `Expect 100000000111, 100000000110` FROM t9 ORDER BY a DESC LIMIT 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:240
INSERT INTO t1 VALUES(125);
--#
-- source: suite/innodb/t/autoinc_persist.test:241
DELETE FROM t1 WHERE a = 125;
--#
-- source: suite/innodb/t/autoinc_persist.test:243
INSERT INTO t3 VALUES(6100);
--#
-- source: suite/innodb/t/autoinc_persist.test:244
DELETE FROM t3 WHERE a = 6100;
--#
-- source: suite/innodb/t/autoinc_persist.test:246
INSERT INTO t5 VALUES(1100200);
--#
-- source: suite/innodb/t/autoinc_persist.test:247
DELETE FROM t5 WHERE a = 1100200;
--#
-- source: suite/innodb/t/autoinc_persist.test:249
INSERT INTO t7 VALUES(100000200);
--#
-- source: suite/innodb/t/autoinc_persist.test:250
DELETE FROM t7 WHERE a = 100000200;
--#
-- source: suite/innodb/t/autoinc_persist.test:254
INSERT INTO t9 VALUES(100000000200);
--#
-- source: suite/innodb/t/autoinc_persist.test:255
DELETE FROM t9 WHERE a = 100000000200;
--#
-- source: suite/innodb/t/autoinc_persist.test:260
SELECT a AS `Expect 126` FROM t1 ORDER BY a DESC LIMIT 1;
--#
-- source: suite/innodb/t/autoinc_persist.test:263
SELECT a AS `Expect 6101` FROM t3 ORDER BY a DESC LIMIT 1;
--#
-- source: suite/innodb/t/autoinc_persist.test:266
SELECT a AS `Expect 1100201` FROM t5 ORDER BY a DESC LIMIT 1;
--#
-- source: suite/innodb/t/autoinc_persist.test:269
SELECT a AS `Expect 100000201` FROM t7 ORDER BY a DESC LIMIT 1;
--#
-- source: suite/innodb/t/autoinc_persist.test:272
SELECT a AS `Expect 100000000201` FROM t9 ORDER BY a DESC LIMIT 1;
--#
-- source: suite/innodb/t/autoinc_persist.test:278
TRUNCATE TABLE t5;
--#
-- source: suite/innodb/t/autoinc_persist.test:279
TRUNCATE TABLE t7;
--#
-- source: suite/innodb/t/autoinc_persist.test:280
TRUNCATE TABLE t9;
--#
-- source: suite/innodb/t/autoinc_persist.test:326
RENAME TABLE t9 to t19;
--#
-- source: suite/innodb/t/autoinc_persist.test:327
INSERT INTO t19 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:328
SELECT * FROM t19;
--#
-- source: suite/innodb/t/autoinc_persist.test:329
DELETE FROM t19 WHERE a = 4;
--#
-- source: suite/innodb/t/autoinc_persist.test:333
RENAME TABLE t19 to t9;
--#
-- source: suite/innodb/t/autoinc_persist.test:344
INSERT INTO t3 VALUES(0), (0), (100), (200), (1000);
--#
-- source: suite/innodb/t/autoinc_persist.test:346
DELETE FROM t3 WHERE a > 300;
--#
-- source: suite/innodb/t/autoinc_persist.test:347
SELECT MAX(a) AS `Expect 200` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:350
ALTER TABLE t3 AUTO_INCREMENT = 150;
--#
-- source: suite/innodb/t/autoinc_persist.test:353
SELECT MAX(a) AS `Expect 201` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:356
ALTER TABLE t3 AUTO_INCREMENT = 500;
--#
-- source: suite/innodb/t/autoinc_persist.test:359
SELECT MAX(a) AS `Expect 500` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:362
ALTER TABLE t3 AUTO_INCREMENT = 100;
--#
-- source: suite/innodb/t/autoinc_persist.test:367
INSERT INTO t3 VALUES(150), (180);
--#
-- source: suite/innodb/t/autoinc_persist.test:368
UPDATE t3 SET a = 200 WHERE a = 150;
--#
-- source: suite/innodb/t/autoinc_persist.test:369
INSERT INTO t3 VALUES(220);
--#
-- source: suite/innodb/t/autoinc_persist.test:371
ALTER TABLE t3 AUTO_INCREMENT = 120;
--#
-- source: suite/innodb/t/autoinc_persist.test:374
SELECT MAX(a) AS `Expect 221` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:376
DELETE FROM t3 WHERE a > 120;
--#
-- source: suite/innodb/t/autoinc_persist.test:384
SELECT MAX(a) AS `Expect 120` FROM t3;
--#
-- source: suite/innodb/t/autoinc_persist.test:388
INSERT INTO t3 VALUES(0), (0), (200), (210);
--#
-- source: suite/innodb/t/autoinc_persist.test:402
CREATE TABLE t30 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT, key(b)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:404
set SQL_MODE = NO_AUTO_VALUE_ON_ZERO;
--#
-- source: suite/innodb/t/autoinc_persist.test:406
INSERT INTO t30 VALUES(NULL, 1), (200, 2), (0, 3);
--#
-- source: suite/innodb/t/autoinc_persist.test:407
INSERT INTO t30(b) VALUES(4), (5), (6), (7);
--#
-- source: suite/innodb/t/autoinc_persist.test:408
SELECT * FROM t30 ORDER BY b;
--#
-- source: suite/innodb/t/autoinc_persist.test:409
ALTER TABLE t30 MODIFY b MEDIUMINT;
--#
-- source: suite/innodb/t/autoinc_persist.test:414
CREATE TABLE t31 (a INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:415
INSERT INTO t31 VALUES(1), (2);
--#
-- source: suite/innodb/t/autoinc_persist.test:416
ALTER TABLE t31 ADD b INT AUTO_INCREMENT PRIMARY KEY;
--#
-- source: suite/innodb/t/autoinc_persist.test:417
INSERT INTO t31 VALUES(3, 0), (4, NULL), (5, NULL);
--#
-- source: suite/innodb/t/autoinc_persist.test:419
INSERT INTO t31 VALUES(6, 0);
--#
-- source: suite/innodb/t/autoinc_persist.test:420
SELECT * FROM t31;
--#
-- source: suite/innodb/t/autoinc_persist.test:425
INSERT INTO t31(a) VALUES(6), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:427
DROP TABLE t31;
--#
-- source: suite/innodb/t/autoinc_persist.test:431
DELETE FROM t30 WHERE a = 0;
--#
-- source: suite/innodb/t/autoinc_persist.test:432
UPDATE t30 set a = 0 where b = 5;
--#
-- source: suite/innodb/t/autoinc_persist.test:436
UPDATE t30 SET a = NULL WHERE b = 6;
--#
-- source: suite/innodb/t/autoinc_persist.test:437
UPDATE t30 SET a = 300 WHERE b = 7;
--#
-- source: suite/innodb/t/autoinc_persist.test:441
SET SQL_MODE = 0;
--#
-- source: suite/innodb/t/autoinc_persist.test:444
CREATE TABLE t32 (
a BIGINT NOT NULL PRIMARY KEY AUTO_INCREMENT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:447
INSERT INTO t32 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist.test:453
SELECT MAX(a) AS `Expect 4` FROM t32;
--#
-- source: suite/innodb/t/autoinc_persist.test:454
DELETE FROM t32 WHERE a >= 2;
--#
-- source: suite/innodb/t/autoinc_persist.test:459
SELECT MAX(a) AS `Expect 2` FROM t32;
--#
-- source: suite/innodb/t/autoinc_persist.test:461
SELECT MAX(a) AS `Expect 6` FROM t32;
--#
-- source: suite/innodb/t/autoinc_persist.test:466
CREATE TABLE t33 (
a BIGINT NOT NULL PRIMARY KEY,
b BIGINT NOT NULL AUTO_INCREMENT,
KEY(b)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:471
INSERT INTO t33 VALUES(1, NULL);
--#
-- source: suite/innodb/t/autoinc_persist.test:472
INSERT INTO t33 VALUES(2, NULL);
--#
-- source: suite/innodb/t/autoinc_persist.test:476
INSERT INTO t33 VALUES(3, NULL);
--#
-- source: suite/innodb/t/autoinc_persist.test:477
SELECT MAX(b) AS `Expect 4` FROM t33;
--#
-- source: suite/innodb/t/autoinc_persist.test:479
TRUNCATE TABLE t33;
--#
-- source: suite/innodb/t/autoinc_persist.test:492
UPDATE t33 SET a = 10 WHERE a = 1;
--#
-- source: suite/innodb/t/autoinc_persist.test:505
CREATE TABLE v1 (
a INT NOT NULL,
d INT NOT NULL,
b BLOB NOT NULL,
c TEXT,
vadcol INT AS (a + length(d)) STORED,
cbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL,
vbidxcol CHAR(3) AS (substr(b, 1, 3)) VIRTUAL,
pkey INT NOT NULL AUTO_INCREMENT,
leader INT NOT NULL,
leaderpoint POINT NOT NULL,
PRIMARY KEY(pkey)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:518
INSERT INTO v1(a, d, b, c, pkey, leader, leaderpoint) VALUES
(1, 2, 'abcdefg', 'qwertyu', 20, 5, ST_PointFromText('POINT(1 2)'));
--#
-- source: suite/innodb/t/autoinc_persist.test:520
INSERT INTO v1(a, d, b, c, leader, leaderpoint) VALUES
(1, 2, 'abcdefg', 'qwertyu', 5, ST_PointFromText('POINT(1 2)'));
--#
-- source: suite/innodb/t/autoinc_persist.test:522
SELECT pkey, a, d, b, c FROM v1;
--#
-- source: suite/innodb/t/autoinc_persist.test:524
CREATE TABLE v2 (
a INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
c CHAR(5) NOT NULL,
vaccol INT AS (length(c) * 2) VIRTUAL) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:529
INSERT INTO v2(a, c) VALUES(5, 'ABC');
--#
-- source: suite/innodb/t/autoinc_persist.test:532
CREATE TABLE v3 (
a INT NOT NULL,
b INT NOT NULL,
c INT NOT NULL,
d VARCHAR(100) NOT NULL,
vacol INT AS (a + b) VIRTUAL,
vadcol CHAR(3) AS (substr(d, 1, 3)) STORED,
pkey INT NOT NULL AUTO_INCREMENT,
e CHAR(10) NOT NULL,
vbecol CHAR(2) AS (substr(e, 2, 1)) VIRTUAL,
g POINT NOT NULL,
PRIMARY KEY(pkey)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:545
INSERT INTO v3(a, b, c, d, pkey, e, g) VALUES
(1, 2, 3, 'This is a test', 10, 'MySQL', ST_PointFromText('POINT(10 20)'));
--#
-- source: suite/innodb/t/autoinc_persist.test:547
SELECT a, pkey, d FROM v3;
--#
-- source: suite/innodb/t/autoinc_persist.test:549
ALTER TABLE v3 DROP COLUMN c;
--#
-- source: suite/innodb/t/autoinc_persist.test:551
INSERT INTO v3(a, b, d, pkey, e, g) VALUES
(1, 2, 'This is a test', 0, 'MySQL', ST_PointFromText('POINT(10 20)'));
--#
-- source: suite/innodb/t/autoinc_persist.test:555
DROP TABLE v1, v2, v3;
--#
-- source: suite/innodb/t/autoinc_persist.test:557
DROP TABLE t1, t2, t3, t4, t5, t6, t7, t8, t9, t10, t13, t30, t32, t33;
--#
-- source: suite/innodb/t/autoinc_persist.test:559
CREATE TABLE t1 (
  a INT NOT NULL,
  d VARCHAR(15) NOT NULL,
  b VARCHAR(198) NOT NULL,
  c CHAR(187),
  vadcol INT AS (a + length(d)) STORED,
  vbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL,
  vbidxcol CHAR(3) AS (substr(b, 1, 3)) VIRTUAL,
  INDEX(d),
  INDEX(a),
  INDEX(vbidxcol),
  INDEX(a,vbidxcol),
  INDEX(vbidxcol,d)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:573
INSERT INTO t1(a, d, b, c) VALUES (1, 'database', 'storage', 'engine');
--#
-- source: suite/innodb/t/autoinc_persist.test:575
ALTER TABLE t1 DROP COLUMN vbcol, ADD COLUMN nc07226 BIGINT AUTO_INCREMENT NOT NULL, ADD UNIQUE KEY auto_nc07226(nc07226), ADD COLUMN nc05019 BOOL NOT NULL FIRST, LOCK=EXCLUSIVE;
--#
-- source: suite/innodb/t/autoinc_persist.test:577
UPDATE t1 SET b = repeat('dbms', 3);
--#
-- source: suite/innodb/t/autoinc_persist.test:579
INSERT INTO t1(a, d, b, c, nc07226, nc05019) VALUES (2, 'database', 'storage', 'engine', 0, false);
--#
-- source: suite/innodb/t/autoinc_persist.test:581
UPDATE t1 SET c = repeat('engine', 3);
--#
-- source: suite/innodb/t/autoinc_persist.test:588
CREATE TABLE t1 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist.test:589
INSERT INTO t1 VALUES(0, 1), (2, 4), (3, 6);
--#
-- source: suite/innodb/t/autoinc_persist.test:590
ALTER TABLE t1 CHANGE COLUMN b b INTEGER, ALGORITHM DEFAULT;
--#
-- source: suite/innodb/t/autoinc_persist.test:592
ALTER TABLE t1 AUTO_INCREMENT = 20, CHANGE COLUMN b b INT, ALGORITHM DEFAULT;
--#
-- source: suite/innodb/t/autoinc_persist.test:594
INSERT INTO t1 VALUES(NULL, 10);
--#
-- source: suite/innodb/t/autoinc_persist.test:596
ALTER TABLE t1 AUTO_INCREMENT = 10, CHANGE COLUMN b b INTEGER, ALGORITHM DEFAULT;
--#
-- source: suite/innodb/t/autoinc_persist.test:598
INSERT INTO t1 VALUES(NULL, 12);
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:10
CREATE TABLE t1 (
a INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
b varchar(500),
c varchar(500),
d varchar(500),
e varchar(500)) ENGINE = InnoDB TABLESPACE = innodb_system;
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:17
CREATE TABLE t2 (a INT NOT NULL AUTO_INCREMENT PRIMARY KEY) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:21
INSERT INTO t1(b, c, d, e) VALUES(repeat('0a', 250), repeat('1a', 250), repeat('2a', 250), repeat('3a', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:22
INSERT INTO t1(b, c, d, e) VALUES(repeat('0b', 250), repeat('1b', 250), repeat('2b', 250), repeat('3b', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:23
INSERT INTO t1(b, c, d, e) VALUES(repeat('0c', 250), repeat('1c', 250), repeat('2c', 250), repeat('3c', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:24
INSERT INTO t1(b, c, d, e) VALUES(repeat('0d', 250), repeat('1d', 250), repeat('2d', 250), repeat('3d', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:25
INSERT INTO t1(b, c, d, e) VALUES(repeat('0e', 250), repeat('1e', 250), repeat('2e', 250), repeat('3e', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:26
INSERT INTO t1(b, c, d, e) VALUES(repeat('0f', 250), repeat('1f', 250), repeat('2f', 250), repeat('3f', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:27
INSERT INTO t1(b, c, d, e) VALUES(repeat('0g', 250), repeat('1g', 250), repeat('2g', 250), repeat('3g', 250));
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:29
INSERT INTO t2 VALUES(0), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:32
SET @start_global_value = @@global.innodb_log_checkpoint_now;
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:40
SET DEBUG_SYNC='delete_metadata_before SIGNAL delete WAIT_FOR insert';
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:42
ALTER TABLE t2 ADD COLUMN b INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:45
SET DEBUG_SYNC='now WAIT_FOR delete';
--#
-- source: suite/innodb/t/autoinc_persist_deadlock.test:56
SET DEBUG_SYNC='now SIGNAL insert';
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:31
CREATE TABLE t4(a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT, KEY b(b)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:32
CREATE TABLE t5(a INT NOT NULL AUTO_INCREMENT PRIMARY KEY, b INT, KEY b(b)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:41
INSERT INTO t4 VALUES(0, 1), (0, 2), (10, 3), (12, 4), (0, 5);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:44
INSERT INTO t5 VALUES(0, 1), (100, 2), (50, 3);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:45
INSERT INTO t5 VALUES(0, 4), (109, 5), (0, 6);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:53
SELECT @@global.innodb_log_checkpoint_now;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:57
INSERT INTO t4 VALUES(0, 10), (0, 20);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:59
INSERT INTO t5 VALUES(0, 10), (0, 20);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:74
SELECT MAX(a) AS `Expect 15` FROM t4;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:75
SELECT MAX(a) AS `Expect 112` FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:86
set debug = "+d, dict_set_index_corrupted";
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:88
set debug = "-d, dict_set_index_corrupted";
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:91
SELECT b FROM t4 FORCE INDEX (b) WHERE b > 3;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:94
INSERT INTO t4 VALUES(0, 6), (0, 7);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:97
SELECT   MAX(a) AS `Expect 19` FROM t4;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:100
INSERT INTO t2 VALUES(0), (0);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:104
INSERT INTO t5 VALUES(0, 10), (0, 11);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:115
DROP INDEX b ON t4;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:116
CREATE INDEX b ON t4(b);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:119
INSERT INTO t4 VALUES(0, 8), (0, 9), (30, 10);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:125
SELECT MAX(a) AS `Expect 116` FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:126
DELETE FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:144
SELECT b FROM t5 FORCE INDEX (b) WHERE b > 3;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:147
DROP INDEX b ON t5;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:148
CREATE INDEX b ON t5(b);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:152
INSERT INTO t4 VALUES(0, 11), (0, 12);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:153
SELECT MAX(a) AS `Expect 32` FROM t4;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:160
INSERT INTO t5 VALUES(0, 12), (0, 13);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:161
SELECT MAX(a) AS `Expect 120` FROM t5;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:165
CREATE TABLE t6 (
  id    INT AUTO_INCREMENT PRIMARY KEY,
  name  VARCHAR(100)
) ENGINE=InnoDB AUTO_INCREMENT=99;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:178
INSERT INTO t6(name) VALUES('mysql');
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:194
INSERT INTO t1 VALUES(0), (0), (10), (20), (30), (31), (32);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:196
INSERT INTO t1 VALUES(0), (0), (0);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:198
SELECT MAX(a) `Expect 35` FROM t1;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:200
DELETE FROM t1 WHERE a >= 30;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:202
ALTER TABLE t1 AUTO_INCREMENT = 21;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:210
SELECT MAX(a) `Expect 23` FROM t1;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:226
SET SESSION debug="+d, ib_ddl_crash_before_update_stats";
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:241
SELECT MAX(a) `Expect 38` FROM t1;
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:312
CREATE TABLE t1(col1 INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/innodb/t/autoinc_persist_debug.test:330
ALTER TABLE t1 AUTO_INCREMENT = 4;
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:6
CALL register_connection("con1");
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:8
CALL register_connection("con2");
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:10
CALL register_connection("con3");
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:14
INSERT INTO t1 (id) VALUES (1);
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:27
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL con2_will_wait';
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:31
SET DEBUG_SYNC = 'now WAIT_FOR con2_will_wait';
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:46
SELECT * FROM t1 WHERE id=1 FOR UPDATE;
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:55
CALL show_locks();
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:80
SELECT * FROM t1 WHERE id=1 FOR SHARE;
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:86
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL con3_will_wait';
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:90
SET DEBUG_SYNC = 'now WAIT_FOR con3_will_wait';
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:92
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL con1_will_wait';
--#
-- source: suite/innodb/t/avoid_deadlock_with_blocked.test:96
SET DEBUG_SYNC = 'now WAIT_FOR con1_will_wait';
--#
-- source: suite/innodb/t/blob-crash-16k.test:16
create table t2 (f1 bigint primary key, f2 longblob, f3 longblob,
  index(f2(10), f3(10))) engine=innodb;
--#
-- source: suite/innodb/t/blob-crash-16k.test:19
insert into t2 values (1, repeat('%', 7000), repeat('+', 30));
--#
-- source: suite/innodb/t/blob-crash-16k.test:20
select f1, length(f2), length(f3) from t2;
--#
-- source: suite/innodb/t/blob-crash-16k.test:25
set debug_sync='ib_mv_nonupdated_column_offpage SIGNAL s1 WAIT_FOR go_update';
--#
-- source: suite/innodb/t/blob-crash-16k.test:31
update t2 set f3 = repeat('[', 3000);
--#
-- source: suite/innodb/t/blob-crash-16k.test:35
set debug_sync='now WAIT_FOR s1';
--#
-- source: suite/innodb/t/blob-crash-16k.test:36
set debug_sync='now SIGNAL go_update';
--#
-- source: suite/innodb/t/blob-crash-16k.test:49
select f1, right(f2, 40), right(f3, 40) from t2;
--#
-- source: suite/innodb/t/blob-crash-16k.test:61
create table t3 (f1 bigint primary key, f2 longblob, f3 longblob,
  index(f2(10), f3(10))) engine=innodb row_format=compressed;
--#
-- source: suite/innodb/t/blob-crash-16k.test:64
insert into t3 values (1, repeat('%', 7000), repeat('+', 30));
--#
-- source: suite/innodb/t/blob-crash-16k.test:65
select f1, length(f2), length(f3) from t3;
--#
-- source: suite/innodb/t/blob-crash-16k.test:69
set debug_sync='ib_mv_nonupdated_column_offpage SIGNAL s1 WAIT_FOR go_upd';
--#
-- source: suite/innodb/t/blob-crash-16k.test:79
set debug_sync='now SIGNAL go_upd';
--#
-- source: suite/innodb/t/blob-crash-16k.test:92
select f1, right(f2, 30), right(f3, 20) from t3;
--#
-- source: suite/innodb/t/blob-crash-16k.test:93
check table t3;
--#
-- source: suite/innodb/t/blob-crash-4k.test:19
insert into t2 values (1, repeat('%', 1000), repeat('+', 30));
--#
-- source: suite/innodb/t/blob-crash-4k.test:31
update t2 set f3 = repeat('[', 1000);
--#
-- source: suite/innodb/t/blob-crash-4k.test:66
insert into t3 values (1, repeat('%', 1000), repeat('+', 30));
--#
-- source: suite/innodb/t/blob-crash-4k.test:77
update t3 set f3 = repeat(']', 1000) where f1 = 1;
--#
-- source: suite/innodb/t/blob-crash.test:20
CREATE TABLE t1 (a BIGINT PRIMARY KEY, b LONGBLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/blob-crash.test:24
INSERT INTO t1 (a, b) VALUES (1, repeat('^', 40000));
--#
-- source: suite/innodb/t/blob-crash.test:25
INSERT INTO t1 (a, b) VALUES (2, '2');
--#
-- source: suite/innodb/t/blob-crash.test:26
INSERT INTO t1 (a, b) VALUES (3, '3');
--#
-- source: suite/innodb/t/blob-crash.test:27
INSERT INTO t1 (a, b) VALUES (4, '4');
--#
-- source: suite/innodb/t/blob-crash.test:28
INSERT INTO t1 (a, b) VALUES (5, '5');
--#
-- source: suite/innodb/t/blob-crash.test:33
INSERT INTO t1 (a, b) VALUES (6, REPEAT('a', 4*1024*1024));
--#
-- source: suite/innodb/t/blob-crash.test:37
SELECT a, right(b, 50) FROM t1;
--#
-- source: suite/innodb/t/blob-crash.test:49
UPDATE t1 set b = REPEAT('a', 4*1024*1024) where a = 5 ;
--#
-- source: suite/innodb/t/blob-crash.test:65
UPDATE t1 set b = REPEAT('$', 50000) where a = 1 ;
--#
-- source: suite/innodb/t/blob-crash.test:84
insert into t2 values (10, repeat('.', 40000), repeat('?', 40000));
--#
-- source: suite/innodb/t/blob-crash.test:87
update t2 set f2 = '=';
--#
-- source: suite/innodb/t/blob-crash.test:88
select f1, right(f2, 20), right(f3, 20) from t2;
--#
-- source: suite/innodb/t/blob-crash.test:89
update t2 set f3 = '&';
--#
-- source: suite/innodb/t/blob-crash.test:92
set session debug='d,ib_blob_update_rollback';
--#
-- source: suite/innodb/t/blob-crash.test:110
insert into t2 values (20, repeat('.', 40000), repeat('?', 40000));
--#
-- source: suite/innodb/t/blob-crash.test:115
update t2 set f2 = repeat('$', 60000) where f1 = 20;
--#
-- source: suite/innodb/t/blob-crash.test:157
INSERT INTO t3 (f1, f2, f3) VALUES (6, repeat('/', 40000), repeat('<', 40000));
--#
-- source: suite/innodb/t/blob-crash.test:174
insert into t3 values (2, repeat('!', 30), repeat('+', 30));
--#
-- source: suite/innodb/t/blob-crash.test:179
UPDATE t3 set f2 = repeat('>', 40000) where f1 = 2;
--#
-- source: suite/innodb/t/blob-crash.test:195
insert into t3 values (3, repeat('%', 40000), repeat('~', 40000));
--#
-- source: suite/innodb/t/blob-crash.test:200
UPDATE t3 set f2 = concat(f2, repeat(',', 10)) where f1 = 3;
--#
-- source: suite/innodb/t/blob-update-debug.test:10
create table t1 (f1 int primary key, f2 blob) engine = innodb;
--#
-- source: suite/innodb/t/blob-update-debug.test:11
insert into t1 values (1, repeat('*', 50000));
--#
-- source: suite/innodb/t/blob-update-debug.test:12
select f1, substring(f2, 1, 40) from t1;
--#
-- source: suite/innodb/t/blob-update-debug.test:13
set debug = 'd,row_ins_index_entry_timeout';
--#
-- source: suite/innodb/t/blob-update-debug.test:14
update t1 set f1 = 3;
--#
-- source: suite/innodb/t/blob_page_reserve.test:9
create table t1 (f1 int primary key, f2 longblob, f3 longblob) engine = innodb;
--#
-- source: suite/innodb/t/blob_page_reserve.test:11
select name, clust_index_size from information_schema.innodb_tablestats
where name = 'test/t1';
--#
-- source: suite/innodb/t/blob_page_reserve.test:17
insert into t1 values (1, repeat('%', 1045120), repeat('~', 1045120));
--#
-- source: suite/innodb/t/blob_page_reserve.test:25
insert into t1 values (2, repeat('%', 1045121), repeat('~', 1045121));
--#
-- source: suite/innodb/t/blob_page_reserve.test:33
insert into t1 values (3, repeat('%', 1045119), repeat('~', 1045119));
--#
-- source: suite/innodb/t/blob_page_reserve.test:44
create table t2 (f1 int primary key, f2 longblob, f3 longblob) engine=innodb
 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/blob_page_reserve.test:47
select name, clust_index_size from information_schema.innodb_tablestats
where name = 'test/t2';
--#
-- source: suite/innodb/t/blob_page_reserve.test:53
insert into t2 values (1, repeat('%', 1009664), repeat('~', 1009664));
--#
-- source: suite/innodb/t/blob_page_reserve.test:60
insert into t2 values (2, repeat('%', 1009665), repeat('~', 1009665));
--#
-- source: suite/innodb/t/blob_page_reserve.test:67
insert into t2 values (3, repeat('%', 1009663), repeat('~', 1009663));
--#
-- source: suite/innodb/t/blob_page_reserve.test:77
create table t3 (f1 int primary key, f2 longblob, f3 longblob) engine=innodb
 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/blob_page_reserve.test:80
select name, clust_index_size from information_schema.innodb_tablestats
where name = 'test/t3';
--#
-- source: suite/innodb/t/blob_page_reserve.test:86
insert into t3 values (1, repeat('%', 4038656), repeat('~', 4038656));
--#
-- source: suite/innodb/t/blob_page_reserve.test:93
insert into t3 values (2, repeat('%', 4038655), repeat('~', 4038655));
--#
-- source: suite/innodb/t/blob_page_reserve.test:100
insert into t3 values (3, repeat('%', 4038657), repeat('~', 4038657));
--#
-- source: suite/innodb/t/blob_partial_update.test:18
CREATE TABLE tab(j1 JSON);
--#
-- source: suite/innodb/t/blob_partial_update.test:23
ANALYZE TABLE tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:25
select json_extract(j1, '$[0]') from tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:28
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'VISWA');
--#
-- source: suite/innodb/t/blob_partial_update.test:29
UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Viswa');
--#
-- source: suite/innodb/t/blob_partial_update.test:33
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Nath');
--#
-- source: suite/innodb/t/blob_partial_update.test:34
UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Nath');
--#
-- source: suite/innodb/t/blob_partial_update.test:40
ALTER TABLE tab MODIFY j1 LONGTEXT ;
--#
-- source: suite/innodb/t/blob_partial_update.test:43
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setlongtext');
--#
-- source: suite/innodb/t/blob_partial_update.test:45
UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setlongtext');
--#
-- source: suite/innodb/t/blob_partial_update.test:50
SELECT JSON_STORAGE_SIZE(j1) FROM tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:52
SELECT JSON_STORAGE_FREE(j1) FROM tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:55
SELECT json_extract(j1, '$[0]') FROM tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:58
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Replongtext');
--#
-- source: suite/innodb/t/blob_partial_update.test:60
UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Replongtext');
--#
-- source: suite/innodb/t/blob_partial_update.test:70
SELECT json_extract(j1, '$[0]') from tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:73
ALTER TABLE tab MODIFY j1 JSON ;
--#
-- source: suite/innodb/t/blob_partial_update.test:76
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setjson');
--#
-- source: suite/innodb/t/blob_partial_update.test:78
UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setjson');
--#
-- source: suite/innodb/t/blob_partial_update.test:86
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repjson');
--#
-- source: suite/innodb/t/blob_partial_update.test:88
UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repjson');
--#
-- source: suite/innodb/t/blob_partial_update.test:96
ALTER TABLE tab ROW_FORMAT = COMPRESSED ;
--#
-- source: suite/innodb/t/blob_partial_update.test:98
SHOW CREATE TABLE tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:101
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setcomp');
--#
-- source: suite/innodb/t/blob_partial_update.test:103
UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setcomp');
--#
-- source: suite/innodb/t/blob_partial_update.test:111
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repcomp');
--#
-- source: suite/innodb/t/blob_partial_update.test:113
UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repcomp');
--#
-- source: suite/innodb/t/blob_partial_update.test:119
ALTER TABLE tab ROW_FORMAT = DYNAMIC;
--#
-- source: suite/innodb/t/blob_partial_update.test:126
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setdyna');
--#
-- source: suite/innodb/t/blob_partial_update.test:128
UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setdyna');
--#
-- source: suite/innodb/t/blob_partial_update.test:136
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repdyna');
--#
-- source: suite/innodb/t/blob_partial_update.test:138
UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repdyna');
--#
-- source: suite/innodb/t/blob_partial_update.test:146
ALTER TABLE tab ROW_FORMAT = REDUNDANT ;
--#
-- source: suite/innodb/t/blob_partial_update.test:151
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setredu');
--#
-- source: suite/innodb/t/blob_partial_update.test:153
UPDATE tab SET j1 = JSON_SET(j1, '$[0]', 'Setredu');
--#
-- source: suite/innodb/t/blob_partial_update.test:161
EXPLAIN FORMAT=JSON UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repredu');
--#
-- source: suite/innodb/t/blob_partial_update.test:163
UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repredu');
--#
-- source: suite/innodb/t/blob_partial_update.test:169
ALTER TABLE tab ROW_FORMAT = COMPACT ;
--#
-- source: suite/innodb/t/blob_partial_update.test:194
CREATE VIEW view_tab AS SELECT * FROM tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:197
EXPLAIN FORMAT=JSON UPDATE view_tab SET j1 = JSON_SET(j1, '$[0]', 'Setview');
--#
-- source: suite/innodb/t/blob_partial_update.test:199
UPDATE view_tab SET j1 = JSON_SET(j1, '$[0]', 'Setview');
--#
-- source: suite/innodb/t/blob_partial_update.test:204
SELECT JSON_STORAGE_SIZE(j1) FROM view_tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:206
SELECT JSON_STORAGE_FREE(j1) FROM view_tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:209
SELECT  json_extract(j1, '$[0]') FROM view_tab;
--#
-- source: suite/innodb/t/blob_partial_update.test:212
EXPLAIN FORMAT=JSON UPDATE view_tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repview');
--#
-- source: suite/innodb/t/blob_partial_update.test:214
UPDATE view_tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Repview');
--#
-- source: suite/innodb/t/blob_partial_update.test:227
ALTER TABLE tab COMPRESSION = 'ZLIB';
--#
-- source: suite/innodb/t/blob_partial_update.test:234
CREATE PROCEDURE proc_json_update()
begin

UPDATE tab SET j1 = JSON_REPLACE(j1, '$[0]', 'Reppro');

end|

delimiter ;|

CALL proc_json_update();

ANALYZE TABLE tab;

--echo 
SELECT  json_extract(j1, '$[0]') FROM tab;

--echo 
SELECT JSON_STORAGE_SIZE(j1) FROM view_tab;

SELECT JSON_STORAGE_FREE(j1) FROM view_tab;

DROP PROCEDURE proc_json_update;

--echo 
ALTER TABLE tab COMPRESSION = 'LZ4';

SHOW CREATE TABLE tab;

delimiter;
--#
-- source: suite/innodb/t/blob_partial_update_2.test:22
set @chars128 = repeat('x',128);
--#
-- source: suite/innodb/t/blob_partial_update_2.test:23
set @data_1 = repeat('abcdefghijklmnopqrstuvwxyz1234', 6006);
--#
-- source: suite/innodb/t/blob_partial_update_2.test:24
set @json_doc_1 = concat('["', @data_1, '", "Sven', @chars128 ,'", "', @data_1, '"]');
--#
-- source: suite/innodb/t/blob_partial_update_2.test:25
INSERT INTO tab VALUES
(@json_doc_1);
--#
-- source: suite/innodb/t/blob_partial_update_2.test:29
select json_extract(j1, '$[1]') from tab;
--#
-- source: suite/innodb/t/blob_partial_update_2.test:59
SELECT json_extract(j1, '$[1]') FROM tab;
--#
-- source: suite/innodb/t/blob_partial_update_2.test:74
SELECT json_extract(j1, '$[1]') from tab;
--#
-- source: suite/innodb/t/blob_partial_update_2.test:204
SELECT  json_extract(j1, '$[1]') FROM view_tab;
--#
-- source: suite/innodb/t/blob_partial_update_2.test:228
CREATE PROCEDURE proc_json_update()
begin

UPDATE tab SET j1 = JSON_REPLACE(j1, '$[1]', concat('Reppro',@chars128));

end|

delimiter ;|

CALL proc_json_update();

ANALYZE TABLE tab;

--echo 
SELECT  json_extract(j1, '$[1]') FROM tab;

--echo 
SELECT JSON_STORAGE_SIZE(j1) FROM view_tab;

SELECT JSON_STORAGE_FREE(j1) FROM view_tab;

DROP PROCEDURE proc_json_update;

--echo 
ALTER TABLE tab COMPRESSION = 'LZ4';

SHOW CREATE TABLE tab;

delimiter;
--#
-- source: suite/innodb/t/blob_redo.test:18
INSERT INTO t1 (a, b) VALUES (1, '1');
--#
-- source: suite/innodb/t/blob_redo.test:25
INSERT INTO t1 (a, b) VALUES (6, REPEAT('a', 6*1024*1024));
--#
-- source: suite/innodb/t/blob_redo.test:45
UPDATE t1 SET b = REPEAT('a', 6*1024*1024) WHERE a = 1;
--#
-- source: suite/innodb/t/blob_update_rollback.test:10
create table t1 (f1 int primary key, f2 blob) engine=innodb, row_format = compressed;
--#
-- source: suite/innodb/t/blob_update_rollback.test:11
insert into t1 values (1, repeat('-', 32000));
--#
-- source: suite/innodb/t/blob_update_rollback.test:13
update t1 set f2 = repeat('+', 64000) where f1 = 1;
--#
-- source: suite/innodb/t/btree_load_root_split.test:7
CREATE TABLE t1 (
  pk int NOT NULL AUTO_INCREMENT,
  col_int int DEFAULT NULL,
  col_int_key int DEFAULT NULL,
  col_char1 char(1) DEFAULT NULL,
  col_char1_key char(1) DEFAULT NULL,
  col_enumabcdefghijklmnopqrstuvwxyz enum('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') DEFAULT NULL,
  col_enumabcdefghijklmnopqrstuvwxyz_key enum('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') DEFAULT NULL,
  col_setabcdefghijklmnopqrstuvwxyz set('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') DEFAULT NULL,
  col_setabcdefghijklmnopqrstuvwxyz_key set('a','b','c','d','e','f','g','h','i','j','k','l','m','n','o','p','q','r','s','t','u','v','w','x','y','z') DEFAULT NULL,
  col_blob blob,
  col_blob_key blob,
  PRIMARY KEY (pk),
  KEY col_char1_key (col_char1_key),
  KEY col_enumabcdefghijklmnopqrstuvwxyz_key (col_enumabcdefghijklmnopqrstuvwxyz_key),
  KEY idx_blob (col_blob_key(255)),
  KEY G (col_int_key),
  KEY D (col_int_key)
) ENGINE=InnoDB ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/btree_load_root_split.test:28
INSERT INTO t1 VALUES (2,861584537,NULL,'n','a','f','y','a,d','d,f,j,l,m,n,o,p,q,r,s,u,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:34
INSERT INTO t1 VALUES (8,NULL,5,'j','g','i','q','a,b,c,e,f,h,j,l,n,p,q,s,w,x,y,z','e,i,j,n,t,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:40
INSERT INTO t1 VALUES (14,7,1037637624,'W','L','i','d','c,f,g,h,i,k,l,u','a,d,f,h,i,j,k,l,o,p,q,s,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:43
INSERT INTO t1 VALUES (17,274180736,NULL,'k','b','i','t','c,d,i,j,k,q,s,t,u,v,y','b,c,d,e,g,h,k,m,n,t,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:48
INSERT INTO t1 VALUES (22,7,8,'P','N','i','s','b,f,g,h,i,j,m,n,p,t,u','b,d,e,f,g,j,l,m,q,t,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:49
INSERT INTO t1 VALUES (23,1,426116243,'4','3','i','s','c,e,i,j,k,n,p,r,s,u,v,w,y,z','a,b,c,d,e,f,h,j,n,t,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:53
INSERT INTO t1 VALUES (27,6,2147226709,'6','R','i','e','a,b,k,l,m,n,o,p,q,s,v,y,z','b,d,e,h,i,k,l,n,p,r,s,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:55
INSERT INTO t1 VALUES (29,0,-213815783,'Z','w','i','e','b,d,e,f,j,l,m,o,q,t,v,x,y,z','d,f,h,i,k,l,n,o,p,q,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:58
INSERT INTO t1 VALUES (32,1547779426,-437994141,'J','5','i','e','b,c,d,l,q,r,t,u,x,y','c,e,f,g,h,j,m,n,p,r,s,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:59
INSERT INTO t1 VALUES (33,1576405863,1064724038,'H','x','i','r','b,c,d,e,f,g,h,m,n,o,p,r,u,v,w,x','b,c,g,h,i,j,n,q,r,t,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:62
INSERT INTO t1 VALUES (36,909982256,1,'2','T','i','i','a,l,m,q,r,t,u,x','a,b,c,h,i,j,m,n,q,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:66
INSERT INTO t1 VALUES (40,NULL,1,'c','0','i','v','b,f,g,i,j,l,m,n,o,q,r,s,v,x','d,e,f,j,l,n,t,u,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:72
INSERT INTO t1 VALUES (46,-1121025866,3,'F','d','i','e','a,d,f,j,k,l,m,n,o,p,q,u,w,y,z','c,g,j,k,l,o,q,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:76
INSERT INTO t1 VALUES (50,-1478428591,NULL,'u','a','i','y','a,b,d,e,f,h,i,l,m,o,q,r,s,t,w,x,y','b,c,d,f,i,m,o,p,t,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:80
INSERT INTO t1 VALUES (54,NULL,9,'Q','n','i','y','a,c,f,g,h,i,j,k,l,o,r,u,w,y,z','b,c,d,e,h,i,k,p,q,r,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:82
INSERT INTO t1 VALUES (56,0,NULL,'L','m','i','g','a,d,i,j,k,m,o,s,t,w,x','b,c,e,f,g,i,k,o,p,r,s,t,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:84
INSERT INTO t1 VALUES (58,-540683415,7,'o','r','i','t','a,c,d,e,f,h,i,j,k,m,n,o,p,t,u,w,x,z','a,c,d,g,j,k,n,p,q,t,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:89
INSERT INTO t1 VALUES (63,2144745071,NULL,'B','5','i','n','b,c,g,j,k,l,m,n,q,t,u,z','b,c,d,e,g,h,i,j,k,m,n,p,q,t,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:91
INSERT INTO t1 VALUES (65,1093119217,1225583685,'r','g','i','o','c,d,e,f,g,h,j,l,m,n,s,t,v','a,b,c,d,e,f,h,i,k,n,o,q,r,s,u,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:92
INSERT INTO t1 VALUES (66,1998203182,-1494278719,'n','B','i','s','c,f,j,k,m,p,q,s,w,y,z','g,i,j,k,l,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:96
INSERT INTO t1 VALUES (70,6,7,'U','O','i','z','a,b,e,h,j,k,m,p,q,v,w','c,f,i,j,n,o,q,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:99
INSERT INTO t1 VALUES (73,290718875,5,'8','B','i','g','a,b,c,d,e,f,g,h,k,l,o,p,q,r,s,u,w,x,y','a,b,c,d,e,h,i,l,m,r,t,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:104
INSERT INTO t1 VALUES (78,3,1390646946,'R','E','i','e','a,f,g,h,j,l,o,q,v,x,y','a,b,g,h,i,m,r,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:106
INSERT INTO t1 VALUES (80,3,0,'2','R','i','p','a,c,f,i,j,l,m,p,q,r,u,x,y','a,b,e,f,h,j,o,p,q,r,s,t,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:109
INSERT INTO t1 VALUES (83,1913081491,NULL,'d','l','i','f','a,b,c,d,e,g,h,j,k,m,q,r,t,x,y','e,f,h,i,n,q,s,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:111
INSERT INTO t1 VALUES (85,0,474217406,'Z','B','i','n','d,f,g,i,l,n,r,u,v,x,y','c,d,h,j,m,o,s,t,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:116
INSERT INTO t1 VALUES (90,-1701044064,NULL,'i','A','i','h','b,c,e,h,i,j,m,n,q,r,s,t,w,y,z','b,d,e,h,i,j,k,n,p,q,r,t,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:117
INSERT INTO t1 VALUES (91,NULL,-937625754,'U','L','i','w','a,b,c,d,e,f,h,i,j,k,m,n,p,s,u,v,x,y','c,e,f,j,l,p,r,t,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:118
INSERT INTO t1 VALUES (92,NULL,NULL,'t','o','i','x','a,b,c,e,i,j,k,m,o,p,q,t,u,w,y','a,c,d,e,f,h,i,j,l,m,n,p,r,s,u,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:126
INSERT INTO t1 VALUES (100,6,NULL,'U','F','i','v','a,c,g,l,m,p,t,w,y','a,b,g,h,m,p,q,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:129
INSERT INTO t1 VALUES (103,5,8,'W','K','i','o','c,e,f,i,k,l,m,n,o,p,q,r,s,t,v,w,x,y,z','b,c,d,f,g,h,i,j,o,q,r,t,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:130
INSERT INTO t1 VALUES (104,2,NULL,'Y','p','i','c','c,g,i,x,y','a,c,e,i,k,l,m,p,r,s,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:134
INSERT INTO t1 VALUES (108,1947263506,725850941,'D','4','i','f','a,b,c,f,h,j,k,l,p,r,s,t,u,w,x','a,c,h,i,j,l,m,o,p,r,s,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:140
INSERT INTO t1 VALUES (114,6,NULL,'D','h','i','g','a,b,c,f,i,l,m,o,p,q,s,u,y','h,i,m,n,o,p,s,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:143
INSERT INTO t1 VALUES (117,NULL,NULL,'8','Y','i','f','c,f,g,j,k,l,p,r,u,v,w,z','a,c,f,g,h,i,j,k,l,m,n,o,q,r,u,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:144
INSERT INTO t1 VALUES (118,6,0,'v','d','i','k','b,e,g,h,i,j,k,o,p,r,s,t,v','a,d,e,f,g,j,k,o,p,r,s,t,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:147
INSERT INTO t1 VALUES (121,NULL,NULL,'F','D','i','y','d,e,m,o,p,r,u,w,y,z','a,d,f,g,h,i,j,m,n,o,p,q,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:153
INSERT INTO t1 VALUES (127,7,-2141786964,'V','6','i','p','a,c,d,e,g,h,i,j,l,n,o,q,r,s,t,w,z','a,c,e,h,l,m,o,p,q,s,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:154
INSERT INTO t1 VALUES (128,2,1,'s','u','i','n','c,k,l,m,r,u,y','a,b,d,f,h,l,n,r,s,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:158
INSERT INTO t1 VALUES (132,-11539934,-1902308151,'x','w','i','q','b,f,g,h,k,l,o,p,s,t,v,w','e,f,h,i,k,m,p,q,s,t,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:161
INSERT INTO t1 VALUES (135,0,NULL,'a','S','i','h','b,d,h,m,n,p,r,s,t,u,v,y','a,b,d,e,f,g,k,n,r,s,u,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:167
INSERT INTO t1 VALUES (141,NULL,6,'5','A','i','t','a,b,c,g,i,m,o,p,t,x,z','f,l,m,n,q,s,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:168
INSERT INTO t1 VALUES (142,NULL,1183069889,'N','q','i','a','a,b,c,d,f,g,i,j,k,l,m,r,s,u,x','a,d,e,f,g,h,i,j,l,q,r,s,u,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:169
INSERT INTO t1 VALUES (143,-1840056556,-221640632,'j','P','i','g','a,b,e,f,g,k,l,n,r,t,u,w','a,e,f,h,i,j,l,m,n,o,q,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:173
INSERT INTO t1 VALUES (147,NULL,NULL,'M','f','i','i','a,h,i,j,k,l,m,n,o,r,s,v,x,y','a,b,e,f,i,j,m,o,p,q,t,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:175
INSERT INTO t1 VALUES (149,NULL,-390018754,'g','1','i','i','d,f,h,i,j,k,l,o,t,u,x,y','a,d,e,f,h,i,j,k,m,n,p,q,v,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:180
INSERT INTO t1 VALUES (154,1308414655,NULL,'p','r','i','c','a,b,d,e,f,g,h,j,k,n,o,p,q,s,t,u,v,w,y','d,h,j,k,m,n,o,p,q,t,u,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:181
INSERT INTO t1 VALUES (155,NULL,NULL,'k','n','i','e','b,c,d,e,f,l,m,n,o,q,s,w','a,b,f,k,n,o,p,q,s,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:182
INSERT INTO t1 VALUES (156,NULL,NULL,'d','K','i','h','d,f,g,h,k,m,n,o,p,q,s,u,w,y','a,b,d,e,h,k,m,n,o,r,s',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:183
INSERT INTO t1 VALUES (157,6,1572842818,'u','Z','i','j','a,c,d,g,j,k,l,m,n,q,t,u,v,w,y','a,b,c,d,f,j,k,n,r,s,t,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:185
INSERT INTO t1 VALUES (159,-1191434709,1621018730,'n','i','i','o','b,h,i,j,l,o,p,q,u,v,w,y','a,b,c,d,g,j,k,o,s,t,u,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:186
INSERT INTO t1 VALUES (160,NULL,-2053440729,'O','g','i','w','b,e,g,i,j,k,l,n,o,q,s,w,x','b,c,d,f,g,h,j,l,m,n,p,t,u,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:195
INSERT INTO t1 VALUES (169,-270197854,-1753027002,'R','q','i','e','b,c,d,k,l,o,q,r,s,v,w,x,y,z','a,b,d,g,h,i,j,k,l,p,r,t,u,v,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:196
INSERT INTO t1 VALUES (170,NULL,0,'t','5','i','x','b,d,e,h,j,k,l,m,n,o,x','a,d,e,f,h,i,k,l,r,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:199
INSERT INTO t1 VALUES (173,-535770241,1187805845,'J','x','i','l','d,l,q,r,t,u,v,w,x,y','b,c,e,f,h,i,j,k,o,q,r',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:203
INSERT INTO t1 VALUES (177,NULL,7,'P','u','i','b','b,d,e,g,h,i,m,r,s,u,v,y,z','c,e,f,h,i,j,n,o,p,r,s,t,u,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:206
INSERT INTO t1 VALUES (180,NULL,3,'E','s','i','b','b,c,d,e,g,h,i,j,p,q,w,x','b,c,e,f,l,n,o,t,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:217
INSERT INTO t1 VALUES (191,1003124942,0,'P','c','i','a','d,e,g,h,i,l,n,o,p,q,s,u,v,y,z','b,g,j,m,n,o,p,r,s,t,u,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:221
INSERT INTO t1 VALUES (195,-835230507,8,'S','9','i','n','a,c,e,f,h,i,k,n,p,r,s,x,y','a,c,d,e,f,g,h,i,j,n,s,t,u,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:224
INSERT INTO t1 VALUES (198,NULL,-1520478,'m','s','i','m','a,b,d,e,g,i,j,k,m,n,o,p,r,s,u,v,w,x','b,f,g,j,k,l,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:225
INSERT INTO t1 VALUES (199,7,810369205,'6','1','i','q','a,b,c,d,f,g,h,i,j,m,o,p,q,t,w,x,y,z','b,d,e,g,h,m,o,p,r,t,u,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:236
INSERT INTO t1 VALUES (210,1735543070,972936767,'R','z','i','a','d,f,i,k,l,m,n,p,q,r,s,u,v,w,x','a,b,d,g,i,n,p,q,r,s,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:244
INSERT INTO t1 VALUES (218,-1626695044,-1589190319,'m','0','i','o','c,e,f,g,j,k,m,n,r,s,u,v,w,y,z','a,d,g,i,k,n,o,t,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:245
INSERT INTO t1 VALUES (219,-1767796447,-1719244598,'p','J','i','f','a,d,f,g,h,i,m,o,p,q,r,s,t,v,x,z','a,d,g,h,j,k,m,n,p,q,s,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:246
INSERT INTO t1 VALUES (220,-1763222904,4,'G','Y','i','c','b,c,d,e,i,j,k,n,o,q,s,u,w,x,y','b,d,f,g,r,s,t,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:247
INSERT INTO t1 VALUES (221,NULL,NULL,'X','6','i','a','a,b,c,f,h,i,k,l,n,o,q,r,s,w,y,z','a,e,f,g,h,i,k,l,o,q,s,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:253
INSERT INTO t1 VALUES (227,0,NULL,'O','M','i','e','b,c,g,j,k,l,s,t,u,y','a,b,c,d,i,k,m,o,q,u,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:255
INSERT INTO t1 VALUES (229,5,NULL,'Y','g','i','w','b,f,j,k,o,r,s,v,x,y,z','a,b,h,n,o,r,t,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:258
INSERT INTO t1 VALUES (232,NULL,NULL,'Y','k','i','o','a,c,f,g,h,j,k,l,s,t,u,w','f,i,k,l,p,s,u,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:260
INSERT INTO t1 VALUES (234,2,4,'n','6','i','r','a,b,d,g,h,i,m,n,o,p,q,r,u,v,w,x,y,z','a,b,g,h,q,s,t,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:264
INSERT INTO t1 VALUES (238,-510518766,898390711,'K','J','i','p','b,d,e,i,k,l,o,r,s,w','b,e,f,h,i,j,k,l,m,q,r,s,t,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:265
INSERT INTO t1 VALUES (239,2,-307892370,'g','Y','i','i','a,c,d,g,j,l,m,n,p,s,v,y','d,f,h,i,j,k,n,o,q,u,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:267
INSERT INTO t1 VALUES (241,1013703918,1,'0','u','i','l','d,e,g,h,i,k,l,n,o,q,r,s,t,v,x,z','a,c,d,e,f,g,l,m,n,r,s,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:270
INSERT INTO t1 VALUES (244,NULL,NULL,'4','Q','i','w','a,b,d,e,g,k,o,r,w,x,z','d,f,g,h,i,l,p,r,t,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:282
INSERT INTO t1 VALUES (256,NULL,6,'5','q','i','l','b,c,d,h,i,k,m,r,s,u,x,y,z','c,g,h,i,k,m,n,o,q,t,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:285
INSERT INTO t1 VALUES (259,1070336178,-1448088409,'1','O','i','n','c,h,j,m,n,p,r,s,u,v,w','b,e,f,i,j,k,n,p,r,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:294
INSERT INTO t1 VALUES (268,-590074783,-1947959955,'X','X','i','j','a,d,e,j,k,l,m,n,o,t,y,z','a,b,c,e,j,k,l,m,p,s,t,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:296
INSERT INTO t1 VALUES (270,NULL,2122545742,'l','6','i','o','c,d,e,f,g,h,l,m,p,s,w,x','b,i,k,o,s,t,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:308
INSERT INTO t1 VALUES (282,353573408,6,'z','d','i','r','d,g,h,i,j,k,m,o,p,s,u,v,x','a,d,f,g,i,n,o,p,q,s,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:309
INSERT INTO t1 VALUES (283,0,8,'n','d','i','b','a,e,f,h,i,k,l,n,o,p,s,t,u,v,x,y,z','b,c,e,g,h,i,j,l,s,t,u,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:310
INSERT INTO t1 VALUES (284,-564492868,5,'B','x','i','z','a,c,e,f,g,h,i,n,o,q,r,s,v,z','a,c,o,r,s,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:312
INSERT INTO t1 VALUES (286,NULL,4,'u','A','i','b','b,d,e,m,n,o,p,q,w,z','e,f,h,k,l,n,p,r,s,t,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:318
INSERT INTO t1 VALUES (292,-1076357102,NULL,'o','M','i','a','a,c,k,m,n,p,q,r,s,y','d,h,i,k,l,n,o,q,t,u,v,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:319
INSERT INTO t1 VALUES (293,NULL,-66883510,'j','F','i','o','b,e,f,j,p,q,r,t,u,w,x,z','a,b,d,e,g,j,k,n,o,q,u,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:322
INSERT INTO t1 VALUES (296,NULL,-1665811598,'o','s','i','w','b,e,f,g,j,l,n,o,p,t,y','a,d,h,i,k,n,o,p,r,s,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:325
INSERT INTO t1 VALUES (299,-1984033098,-549504066,'J','O','i','r','a,c,d,f,g,i,k,m,n,q,r,s,u,y,z','c,d,e,f,i,j,l,m,n,o,p,q,t,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:329
INSERT INTO t1 VALUES (303,-2055548457,5,'X','P','i','p','b,f,g,h,l,p,q,r,s,v,w,x,z','d,g,i,k,l,m,p,r,s,t,v,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:331
INSERT INTO t1 VALUES (305,7,6,'N','3','i','d','a,c,d,e,o,s,u,v,x,z','b,j,o,p,q,r,t,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:336
INSERT INTO t1 VALUES (310,9,1,'0','7','i','b','b,c,e,h,l,n,o,p,t,u,w,z','c,d,g,j,k,l,m,r,t,u,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:340
INSERT INTO t1 VALUES (314,NULL,0,'y','D','i','u','d,f,g,k,m,n,o,r,s,u,w,z','a,b,c,e,g,i,k,l,m,n,p,r,s,t,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:341
INSERT INTO t1 VALUES (315,4,NULL,'k','9','i','s','b,c,d,i,n,p,q,r,t,w,y','a,d,e,g,h,i,l,o,p,q,r,s,u,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:342
INSERT INTO t1 VALUES (316,1392011820,NULL,'1','h','i','f','a,d,f,h,i,n,o,p,q,t,u,v,w,z','e,f,g,i,j,k,n,o,u,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:343
INSERT INTO t1 VALUES (317,3,156205957,'t','T','i','k','c,d,g,l,m,n,r,s,u,w,x,z','b,c,d,j,m,n,s,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:348
INSERT INTO t1 VALUES (322,5,879479983,'K','4','i','f','e,j,m,n,p,s,v,y,z','e,h,i,k,n,r,s,t,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:351
INSERT INTO t1 VALUES (325,0,NULL,'5','3','i','b','a,e,f,g,i,j,l,m,n,o,p,q,t,u,w,y,z','a,c,d,e,f,j,k,l,n,p,t,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:358
INSERT INTO t1 VALUES (332,-1255383817,3,'l','B','i','i','b,c,e,f,g,l,m,q,x,y,z','d,f,g,i,j,k,n,q,r,s,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:360
INSERT INTO t1 VALUES (334,2,2,'z','C','i','g','f,j,k,n,p,v,x,z','a,d,e,f,g,h,k,n,o,r,s,t,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:362
INSERT INTO t1 VALUES (336,NULL,4,'F','2','i','u','a,g,m,n,o,r,u,v,z','a,b,c,d,f,g,i,j,l,m,n,p,s,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:369
INSERT INTO t1 VALUES (343,NULL,-782786438,'H','0','i','c','b,d,e,h,i,j,l,m,n,p,v,w,x,z','a,c,d,g,h,k,o,r,s,t,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:370
INSERT INTO t1 VALUES (344,3,NULL,'0','p','i','s','b,c,e,g,l,m,n,p,s,t,v,w,y','a,c,e,f,i,j,k,m,o,p,q,r,s,t,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:371
INSERT INTO t1 VALUES (345,67649139,NULL,'0','2','i','x','a,b,f,i,l,n,p,r,u,v,y,z','a,c,d,e,f,g,m,n,p,q,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:373
INSERT INTO t1 VALUES (347,NULL,NULL,'g','n','i','a','b,c,f,g,h,i,n,o,p,q,t,w,x','b,d,e,f,g,h,j,k,l,m,n,r,s,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:374
INSERT INTO t1 VALUES (348,NULL,9,'q','L','i','g','c,d,e,g,j,k,l,m,o,p,r,s,t,v,y','a,b,d,h,i,j,k,m,n,o,q,s,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:376
INSERT INTO t1 VALUES (350,NULL,4,'F','j','i','z','h,o,p,s,v,w','c,d,h,i,j,l,q,r,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:385
INSERT INTO t1 VALUES (359,NULL,NULL,'c','A','i','c','d,e,f,h,j,l,m,o,p,q,s,u,v,x,y','b,e,h,l,o,p,r,s,t,u,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:387
INSERT INTO t1 VALUES (361,0,NULL,'d','Z','i','f','a,c,e,h,i,j,m,n,o,p,q,t,z','b,c,d,f,k,m,n,q,r,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:396
INSERT INTO t1 VALUES (370,NULL,NULL,'j','N','i','t','a,c,f,g,i,p,v,w,y','c,f,i,j,r,t,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:398
INSERT INTO t1 VALUES (372,154927754,-1227384472,'z','P','i','c','c,d,g,h,j,k,p,u,v,z','a,c,g,h,j,k,m,n,q,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:400
INSERT INTO t1 VALUES (374,0,0,'V','z','i','i','b,i,k,l,q,s,t,u,v,x','c,g,j,n,p,r,s,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:404
INSERT INTO t1 VALUES (378,3,-573302021,'8','J','i','w','a,c,d,f,g,h,i,k,m,n,o,q,r,u,v,y','a,c,d,e,g,k,p,q,s',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:407
INSERT INTO t1 VALUES (381,7,NULL,'d','J','i','y','d,h,k,l,m,n,o,p,u,v,w,x,z','b,c,f,h,i,j,k,m,r,s,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:413
INSERT INTO t1 VALUES (387,NULL,5,'B','X','i','s','b,c,f,g,i,j,k,n,o,p,q,r,s,u,y,z','a,b,d,e,k,l,m,n,r,u',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:414
INSERT INTO t1 VALUES (388,NULL,9,'I','Z','i','y','a,f,h,i,j,o,q,r,s,v,w,y,z','b,c,d,f,g,h,k,o,p,s,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:418
INSERT INTO t1 VALUES (392,1,-1744443926,'J','u','i','v','a,e,f,g,h,k,o,r,s,t,v,w,x,y','a,b,f,g,h,i,l,m,q,r,s,u,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:419
INSERT INTO t1 VALUES (393,NULL,948418280,'9','r','i','k','b,e,f,k,l,m,o,p,q,r,w','e,g,i,k,l,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:421
INSERT INTO t1 VALUES (395,0,1,'d','v','i','w','b,f,h,i,k,n,p,q,s,t,v,w,y,z','c,d,e,f,g,h,j,l,o,p,q,t,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:423
INSERT INTO t1 VALUES (397,-638183286,-1830348017,'4','J','i','w','a,b,d,e,f,g,h,k,m,n,o,r,s,v,w','a,b,g,h,k,o,p,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:424
INSERT INTO t1 VALUES (398,NULL,NULL,'5','W','i','y','c,d,e,g,i,j,k,l,m,n,r,s,t,u','b,f,h,j,k,l,q,r,s,t,u,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:428
INSERT INTO t1 VALUES (402,1867950073,-1133621134,'y','e','i','e','b,c,d,e,g,h,i,j,k,n,o,s,t,u,v,w,x,y,z','a,b,d,l,p,s,t,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:431
INSERT INTO t1 VALUES (405,5,-1143573054,'n','C','i','j','e,f,i,l,n,o,q,r,s,t,w','b,c,d,f,h,j,k,m,n,p,t,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:439
INSERT INTO t1 VALUES (413,9,5,'p','3','i','u','b,d,e,i,j,l,m,n,o,r,s,u,v,x','a,d,e,g,k,l,m,o,p,s,u,v,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:441
INSERT INTO t1 VALUES (415,NULL,NULL,'l','x','i','i','c,e,g,j,l,m,o,p,q,r,t,v,w,x','b,e,g,h,i,j,k,l,m,n,o,q,u,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:446
INSERT INTO t1 VALUES (420,NULL,9,'q','3','i','v','c,d,e,f,g,h,i,k,m,n,o,p,q,r,s,t','b,c,d,e,g,h,l,m,o,p,t,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:455
INSERT INTO t1 VALUES (429,NULL,2131679624,'Z','I','i','t','a,e,j,m,n,p,q,r,s,u,v,x,y','f,i,k,l,q,t,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:459
INSERT INTO t1 VALUES (433,NULL,NULL,'S','T','i','h','b,d,e,g,h,i,k,l,o,p,r,s,v,x','a,c,e,g,i,j,m,p,s,t,u,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:467
INSERT INTO t1 VALUES (441,1864540822,NULL,'t','4','i','n','a,g,h,k,m,o,p,q,r,t,u,v,x,y','a,b,c,e,f,g,n,o,p,s,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:470
INSERT INTO t1 VALUES (444,NULL,1854506511,'m','2','i','u','a,d,e,h,k,m,o,r,t,u,x','a,c,d,e,f,g,h,i,j,n,r,u,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:475
INSERT INTO t1 VALUES (449,5,7,'l','c','i','y','f,g,h,j,l,m,n,p,q,t,u,y,z','a,b,c,h,j,k,l,n,o,p,r,t,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:484
INSERT INTO t1 VALUES (458,NULL,-8374956,'8','m','i','m','d,e,g,j,k,l,n,p,q,r,t,u,w','a,b,d,f,g,h,i,j,o,p,u,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:487
INSERT INTO t1 VALUES (461,158572936,-1797832603,'S','K','i','z','a,b,f,h,j,l,p,q,t,u,x,y','a,b,d,e,f,g,h,i,j,k,m,n,o,p,q,r,u,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:488
INSERT INTO t1 VALUES (462,9,5,'G','s','i','r','b,d,f,i,j,l,m,o,p,q,r,s,v,w,x,z','b,d,h,j,k,m,n,s,t,u,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:490
INSERT INTO t1 VALUES (464,NULL,2,'z','s','i','i','a,c,g,h,k,l,m,n,q,s,z','a,b,c,g,j,k,n,r,s,t,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:491
INSERT INTO t1 VALUES (465,1200312254,1049588846,'4','6','i','w','c,e,h,k,l,n,s,t,v,x,y','c,d,e,f,g,h,i,j,n,o,p,q,r,s,t,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:492
INSERT INTO t1 VALUES (466,NULL,0,'y','n','i','c','b,e,f,g,j,k,m,r,s,w,y','b,g,h,i,o,q,s,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:493
INSERT INTO t1 VALUES (467,4,-1343389889,'Z','5','i','x','c,d,e,n,o,p,q,r,u,v,x,y','a,c,d,f,h,m,r,s,t,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:499
INSERT INTO t1 VALUES (473,9,NULL,'c','7','i','b','a,c,h,i,m,q,s,v,y','a,f,g,h,j,l,m,p,q,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:505
INSERT INTO t1 VALUES (479,2,NULL,'7','x','i','r','a,b,d,g,h,j,l,m,o,p,t,u,y','h,j,k,l,q,r,u,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:506
INSERT INTO t1 VALUES (480,NULL,-982380794,'B','x','i','h','b,c,g,k,o,p,s,v,x,z','a,b,c,d,f,h,j,l,m,o,r,s,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:508
INSERT INTO t1 VALUES (482,3,NULL,'j','1','i','m','c,h,i,k,l,s,u,w','b,c,d,i,j,k,l,m,o,p,q,r,s,t,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:522
INSERT INTO t1 VALUES (496,NULL,NULL,'q','F','i','o','b,d,g,i,j,k,l,n,o,q,t,x,y,z','a,b,e,f,g,i,l,m,o,q,r,t,u,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:526
INSERT INTO t1 VALUES (500,-939213173,NULL,'q','J','i','u','a,c,e,f,i,j,l,m,p,q,r,s,w,x,z','b,d,e,h,i,j,u,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:527
INSERT INTO t1 VALUES (501,2,1626999459,'a','b','i','o','a,b,c,d,e,f,g,h,i,l,m,o,p,r,t,u,v,x,y,z','f,g,h,k,m,n,o,p,q,r,u',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:529
INSERT INTO t1 VALUES (503,2,NULL,'d','2','i','f','h,i,m,n,q,s,t,u,w','a,k,l,m,p,s,t,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:543
INSERT INTO t1 VALUES (517,-881855689,7,'e','M','i','x','a,b,d,e,f,g,i,m,p,y','a,b,d,e,g,i,j,k,l,n,p,q,r,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:545
INSERT INTO t1 VALUES (519,NULL,4,'G','u','i','z','b,d,e,f,j,n,s,t,u,v,x,y,z','b,d,f,h,j,l,m,o,p,q,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:547
INSERT INTO t1 VALUES (521,-673983228,-277434145,'A','I','i','l','a,b,c,d,e,h,j,o,q,s,y','a,b,c,f,h,j,m,p,r,s,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:548
INSERT INTO t1 VALUES (522,680945953,3,'a','v','i','u','a,b,d,f,g,i,k,m,r,u,v,y,z','b,e,f,g,i,m,n,q,r,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:551
INSERT INTO t1 VALUES (525,NULL,2057059005,'t','f','i','r','a,e,f,h,n,o,r,u,v,w,x,y,z','b,h,i,k,m,n,q,t,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:557
INSERT INTO t1 VALUES (531,NULL,837826374,'y','2','i','i','c,g,k,m,q,t,u','a,b,e,h,i,j,k,p,r,u,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:559
INSERT INTO t1 VALUES (533,-933315996,2,'g','Z','i','p','a,d,h,j,o,p,r,t,w,y,z','a,c,d,k,l,m,n,o,r,s,t,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:560
INSERT INTO t1 VALUES (534,4,-2058281855,'T','h','i','q','b,c,d,e,f,g,h,j,m,n,p,r,t,v,z','a,d,e,f,h,i,l,m,n,p,u,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:568
INSERT INTO t1 VALUES (542,6,2100983747,'q','H','i','s','a,b,c,f,g,l,n,p,t,u,x','c,d,e,f,g,h,k,l,m,o,r,s,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:569
INSERT INTO t1 VALUES (543,4,3,'1','6','i','f','b,f,h,j,k,l,m,n,p,r,w,x','a,d,e,f,h,i,j,k,l,n,p,t,u,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:573
INSERT INTO t1 VALUES (547,-1199422103,7,'g','7','i','i','a,b,c,d,e,f,j,l,m,n,o,r,u,y','a,b,d,f,h,i,j,k,m,o,p,q,r,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:579
INSERT INTO t1 VALUES (553,1817448320,NULL,'6','Z','i','y','a,b,d,g,i,k,n,o,u,v,z','a,c,d,f,g,h,k,l,o,q,t,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:588
INSERT INTO t1 VALUES (562,NULL,8,'S','Y','i','l','a,b,c,d,g,k,l,n,o,t,v,x,y','b,f,g,i,m,o,p,q,s,t,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:594
INSERT INTO t1 VALUES (568,589271593,NULL,'q','t','i','x','e,f,g,h,i,m,o,p,r,t,u,y,z','b,c,e,f,i,j,m,o,r,t,u,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:595
INSERT INTO t1 VALUES (569,7,NULL,'r','E','i','t','d,e,i,m,p,q,r,u,v,z','a,c,j,l,o,q,r,s,t,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:597
INSERT INTO t1 VALUES (571,964447902,-905889539,'n','P','i','l','c,g,i,j,k,m,n,o,p,s,t,w,y','b,c,d,e,f,g,h,k,m,p,q,r,s,u,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:599
INSERT INTO t1 VALUES (573,1775970564,-116264650,'9','l','i','a','a,b,c,j,l,o,r,s,u,w,y,z','a,b,d,e,f,g,k,l,m,o,t,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:604
INSERT INTO t1 VALUES (578,-134026436,-1312859770,'V','y','i','l','a,e,f,h,m,n,o,q,v,z','a,c,d,e,f,g,i,j,k,m,n,o,q,t,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:608
INSERT INTO t1 VALUES (582,NULL,7,'E','g','i','z','b,c,f,g,i,k,l,o,p,q,s,t,u,v,w,x,z','a,c,d,e,g,h,j,k,l,m,r,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:609
INSERT INTO t1 VALUES (583,-1655581900,NULL,'l','b','i','c','a,c,d,h,i,j,l,n,o,p,r,u,v,y','a,e,f,h,j,k,n,p,r,s,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:615
INSERT INTO t1 VALUES (589,3,-961528925,'P','G','i','v','a,c,d,g,h,k,l,r,w,x,y','a,d,e,g,l,m,n,p,r,t,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:618
INSERT INTO t1 VALUES (592,5,2,'J','V','i','o','a,c,f,g,i,k,l,m,n,p,s,w,x,y,z','c,d,e,j,l,m,n,o,r,t,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:621
INSERT INTO t1 VALUES (595,NULL,NULL,'A','B','i','c','c,d,e,g,j,l,p,r,u,v,w,z','b,c,d,e,g,i,k,l,o,p,r,s,t,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:624
INSERT INTO t1 VALUES (598,3,-51842553,'Y','o','i','d','c,d,f,h,n,p,q,r,s,t,w,y,z','b,c,e,f,g,i,j,l,r,t,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:626
INSERT INTO t1 VALUES (600,NULL,-1731294406,'z','I','i','s','a,b,d,e,f,m,n,o,p,q,t,u,z','e,f,g,i,j,m,p,q,s,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:628
INSERT INTO t1 VALUES (602,NULL,NULL,'f','i','i','q','a,b,h,k,l,m,n,o,p,q,t,u,v,w,y,z','a,c,e,h,k,m,n,o,q,s,t,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:630
INSERT INTO t1 VALUES (604,1,8,'h','a','i','w','b,e,f,g,i,j,k,n,q,s,u,v,w,z','c,d,f,h,j,k,l,n,o,p,q,t,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:631
INSERT INTO t1 VALUES (605,1368155289,NULL,'K','j','i','n','e,f,h,i,k,p,q,r,s,u,z','a,b,d,g,h,i,j,m,o,q,t,u,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:636
INSERT INTO t1 VALUES (610,6,6,'p','j','i','n','c,d,e,f,h,j,k,l,m,n,r,v,w,y,z','a,d,f,i,j,n,o,s,u,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:640
INSERT INTO t1 VALUES (614,NULL,6,'i','v','i','y','a,b,c,h,i,k,m,p,q,r,s,t,u','b,c,d,f,g,h,j,l,o,p,q,r,t,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:643
INSERT INTO t1 VALUES (617,2,NULL,'w','6','i','u','a,c,f,i,k,m,n,o,p,q,r,u,v,w,x,y','c,d,f,j,l,m,n,o,p,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:652
INSERT INTO t1 VALUES (626,-1498203933,NULL,'l','D','i','t','a,d,f,g,h,i,p,q,s,w,z','a,b,c,d,f,i,k,m,p,s,t,u,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:656
INSERT INTO t1 VALUES (630,NULL,5,'F','S','i','h','c,e,g,h,i,j,l,s,t,u,x,y,z','a,c,d,e,f,h,j,q,r,s,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:661
INSERT INTO t1 VALUES (635,NULL,9,'j','5','i','l','d,f,i,k,q,r,s,t,w,y','a,c,e,h,k,m,o,p,q,r,s,t,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:666
INSERT INTO t1 VALUES (640,1807078657,0,'h','J','i','j','f,g,h,j,n,t,u,w,y','a,b,c,h,i,k,l,m,n,o,q,r,t,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:668
INSERT INTO t1 VALUES (642,994093821,1259219882,'6','g','i','k','a,c,g,h,j,k,l,m,q,r,s,u,v,y','a,f,g,l,o,p,q,r,s,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:669
INSERT INTO t1 VALUES (643,NULL,NULL,'y','w','i','n','e,f,i,j,m,o,q,r,t,w,x,y','a,d,f,h,j,k,l,m,n,o,q,t,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:671
INSERT INTO t1 VALUES (645,5,NULL,'M','i','i','p','e,i,j,l,t,x,y,z','a,b,d,f,g,h,k,l,m,q,r,t,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:680
INSERT INTO t1 VALUES (654,8,NULL,'D','V','i','n','g,m,q,s,t,v,w,x,z','a,b,c,d,e,f,g,h,l,m,n,p,t,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:686
INSERT INTO t1 VALUES (660,6,3,'S','M','i','b','a,b,d,f,i,m,o,q,u,w,x','a,b,c,d,e,j,l,n,o,q,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:688
INSERT INTO t1 VALUES (662,1116120978,-1739580743,'T','A','i','l','b,c,d,e,f,m,n,p,r,w,x,y','e,j,k,l,m,o,p,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:691
INSERT INTO t1 VALUES (665,276885858,NULL,'l','x','i','a','a,b,c,e,f,h,i,k,l,n,o,p,r,s,v,w,x','b,c,d,e,i,j,k,l,m,o,q,s,t,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:693
INSERT INTO t1 VALUES (667,NULL,-335844595,'E','O','i','c','a,b,d,g,k,l,o,p,t,u,v,z','f,h,i,j,l,o,p,q,r,s,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:694
INSERT INTO t1 VALUES (668,4778927,-2033129852,'a','C','i','h','e,f,g,i,j,l,m,o,s,u,v,x,z','e,f,g,j,m,o,p,r,s,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:696
INSERT INTO t1 VALUES (670,5,9,'K','G','i','r','b,c,i,j,k,l,n,p,r,t,u,v,w,x','a,d,e,i,j,n,o,q,r,s,u,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:697
INSERT INTO t1 VALUES (671,NULL,NULL,'z','m','i','w','b,c,e,f,g,h,j,l,m,n,p,q,r,s,u,w,x','c,g,h,j,k,l,m,r,s,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:701
INSERT INTO t1 VALUES (675,NULL,5,'W','w','i','h','e,f,g,k,l,m,o,t,u,v,w,x','a,b,d,e,j,k,m,o,s,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:705
INSERT INTO t1 VALUES (679,-1286641096,NULL,'L','w','i','g','b,c,d,g,k,p,q,s,w,x,z','b,c,d,e,g,h,j,n,t,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:707
INSERT INTO t1 VALUES (681,NULL,NULL,'C','X','i','n','a,b,h,m,n,o,q,r,s,v,z','c,g,k,m,n,o,s,u,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:709
INSERT INTO t1 VALUES (683,NULL,367167169,'L','U','i','i','e,h,i,l,n,r,u,v,w,y','a,b,c,d,f,g,i,j,k,m,p,r,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:710
INSERT INTO t1 VALUES (684,8,4,'Q','c','i','k','a,c,d,f,g,j,q,r,t,u,y','b,c,e,i,k,l,m,n,p,q,r,s,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:715
INSERT INTO t1 VALUES (689,NULL,986994744,'t','Y','i','g','a,b,c,d,e,f,h,k,l,o,r,s,t,u,v,w,x','b,d,e,f,i,j,k,m,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:716
INSERT INTO t1 VALUES (690,-1064482448,NULL,'A','R','i','h','a,c,e,f,g,j,k,m,p,q,r,u,z','b,c,e,f,g,i,j,k,l,o,p,s,u,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:718
INSERT INTO t1 VALUES (692,-2065221189,NULL,'z','V','i','a','a,b,c,g,j,n,q,s,t,w,x,y','b,d,e,f,g,h,i,j,k,p,s,t,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:722
INSERT INTO t1 VALUES (696,NULL,NULL,'S','B','i','w','b,e,f,h,j,k,l,o,p,u,z','d,e,f,g,j,k,l,m,o,p,r,s,t,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:724
INSERT INTO t1 VALUES (698,NULL,NULL,'a','K','i','z','e,g,h,j,k,l,n,q,r,s,t,v,w,y,z','a,c,e,h,i,k,l,n,p,q,s,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:727
INSERT INTO t1 VALUES (701,NULL,1632520175,'G','y','i','e','b,c,d,h,l,m,n,o,p,t,v,y,z','a,f,g,i,j,k,l,m,n,q,s,t,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:729
INSERT INTO t1 VALUES (703,5,NULL,'V','a','i','f','c,d,h,i,j,m,n,o,p,r,s,w,y,z','c,e,f,h,i,k,l,n,o,p,r,s,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:731
INSERT INTO t1 VALUES (705,-509722938,0,'U','w','i','f','b,c,d,g,h,i,l,m,s,t,v,w,x,y,z','a,b,g,h,i,k,m,p,s,t,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:732
INSERT INTO t1 VALUES (706,NULL,-88915023,'t','X','i','e','a,c,e,h,i,l,m,n,p,r,s,t,u,v,w,x,z','a,b,c,e,f,g,h,k,m,r,t,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:746
INSERT INTO t1 VALUES (720,8,2,'c','q','i','m','a,c,d,e,j,k,l,m,n,p,q,r,t,v,w,x','a,b,h,k,l,m,r,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:747
INSERT INTO t1 VALUES (721,NULL,NULL,'8','e','i','h','a,d,e,f,h,i,j,k,r,s,t,x,z','a,c,f,i,l,m,p,r,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:748
INSERT INTO t1 VALUES (722,2,1,'U','R','i','j','a,b,c,d,f,i,k,m,o,p,q,s,u,v,w','b,h,i,j,o,p,s,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:754
INSERT INTO t1 VALUES (728,3,5,'0','7','i','v','b,c,d,e,k,l,m,n,o,p,q,s,t,v,w,x','a,c,h,j,l,n,p,s,t,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:755
INSERT INTO t1 VALUES (729,NULL,-452178141,'s','0','i','d','a,b,d,f,g,h,i,j,l,m,n,o,p,y,z','d,f,g,i,j,k,n,p,r,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:758
INSERT INTO t1 VALUES (732,7,NULL,'G','L','i','j','a,b,c,d,e,g,j,k,l,m,n,p,t,x,y,z','a,d,e,f,g,h,i,k,o,p,r,u,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:759
INSERT INTO t1 VALUES (733,4,6,'0','g','i','g','d,e,g,h,q,r,s,u,v,z','a,c,d,f,g,h,j,l,n,o,q,u,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:760
INSERT INTO t1 VALUES (734,-464574291,NULL,'y','G','i','q','a,c,f,g,h,j,k,m,n,p,q,r,s,u,x,y,z','a,b,e,h,i,k,m,n,s,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:763
INSERT INTO t1 VALUES (737,6,1673800117,'5','d','i','y','c,d,e,j,n,p,u,v,w,y,z','a,c,d,e,g,h,j,k,m,q,t,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:765
INSERT INTO t1 VALUES (739,3,8,'H','a','i','e','a,b,c,d,e,f,g,j,m,q,s,t,v,w,x,z','b,c,d,e,g,h,i,k,p,r,u,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:768
INSERT INTO t1 VALUES (742,NULL,NULL,'d','8','i','j','a,b,c,d,h,i,j,l,m,n,o,p,s,t,w,x,y,z','b,c,e,h,l,n,p,s,v,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:775
INSERT INTO t1 VALUES (749,NULL,NULL,'m','y','i','y','b,d,j,k,m,n,r,u,x','e,f,g,i,l,m,n,p,q,s,t',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:776
INSERT INTO t1 VALUES (750,-1547377850,851906921,'K','A','i','f','b,c,d,f,j,m,p,s,t,u,w,x','a,b,e,i,j,k,l,m,o,p,q,u,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:783
INSERT INTO t1 VALUES (757,457603092,-1816785186,'S','r','i','q','b,c,e,f,g,j,l,m,p,s,u,v,z','a,b,e,f,j,l,m,p,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:788
INSERT INTO t1 VALUES (762,8,NULL,'2','h','i','f','e,f,g,i,n,p,s,v,w,x','a,e,n,p,s,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:790
INSERT INTO t1 VALUES (764,-1522390434,7,'h','G','i','a','a,b,d,e,h,k,m,n,p,q,r,s,u,v,w,z','d,h,i,j,k,l,m,q,r,t,u,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:791
INSERT INTO t1 VALUES (765,7,NULL,'d','J','i','j','b,c,d,e,f,h,j,k,m,n,q,t,y,z','d,f,g,k,o,p,u,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:795
INSERT INTO t1 VALUES (769,NULL,NULL,'J','M','i','o','a,c,d,g,i,k,m,o,t,x,z','c,e,f,h,l,o,r,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:796
INSERT INTO t1 VALUES (770,1134874847,182860040,'w','e','i','v','e,f,h,k,m,o,q,r,u,v,w,y,z','b,e,f,g,j,k,m,n,o,r,t,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:798
INSERT INTO t1 VALUES (772,620780846,NULL,'C','a','i','a','a,b,c,e,g,h,i,l,p,q,s,t,u,w,x,z','b,f,i,p,r,s,t,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:806
INSERT INTO t1 VALUES (780,NULL,-134515605,'L','Q','i','q','a,c,d,g,h,m,p,q,s','c,d,h,i,j,l,m,o,p,q,s,t,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:807
INSERT INTO t1 VALUES (781,-510594042,-1446483785,'j','B','i','s','a,b,c,e,f,h,i,k,q,s,t,u,v,w,x','c,d,g,j,l,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:808
INSERT INTO t1 VALUES (782,NULL,9,'c','6','i','u','d,h,i,k,l,o,v,y,z','a,c,e,h,k,n,q,r,s,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:810
INSERT INTO t1 VALUES (784,-1518331058,846371677,'Y','D','i','m','a,b,c,d,f,j,m,q,r,u,x,z','b,c,d,f,h,i,k,l,q,t,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:814
INSERT INTO t1 VALUES (788,NULL,2,'H','g','i','u','a,c,d,e,f,g,i,k,l,m,n,r,s,v,w,y,z','a,g,l,n,r,t,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:820
INSERT INTO t1 VALUES (794,NULL,-2038737593,'3','p','i','m','d,m,o,p,q,r,s,t,w,x,z','c,e,i,k,l,m,q,u,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:821
INSERT INTO t1 VALUES (795,1,-355147846,'g','n','i','n','c,e,g,k,m,n,p,t,u,v,z','a,b,c,d,e,g,i,j,k,l,m,n,o,p,s,u,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:823
INSERT INTO t1 VALUES (797,8,8,'a','M','i','f','a,d,e,f,g,i,j,n,o,p,q,r,u,v,y','b,c,d,e,f,i,j,k,l,m,n,p,r,s,t,u,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:825
INSERT INTO t1 VALUES (799,NULL,1,'R','C','i','w','b,c,e,f,g,h,i,j,m,n,p,q,s,x,y','a,c,d,f,g,l,q,t,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:827
INSERT INTO t1 VALUES (801,-1727681641,2,'r','N','i','e','c,d,f,g,i,j,k,l,o,p,q,r,u,w,x,y,z','c,d,h,k,l,m,q,s,t,u',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:829
INSERT INTO t1 VALUES (803,1,9,'z','A','i','k','f,i,j,l,m,n,p,s,u,w,y,z','a,b,d,e,f,g,h,i,j,k,l,n,o,q,t,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:831
INSERT INTO t1 VALUES (805,NULL,-738969646,'L','S','i','w','a,f,g,i,j,m,o,p,r,t,u,w,x','b,c,d,e,h,k,l,n,s,u,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:834
INSERT INTO t1 VALUES (808,NULL,0,'M','V','i','j','d,f,q,r,s,t,v,w,z','a,b,d,g,k,m,o,p,q,s,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:835
INSERT INTO t1 VALUES (809,2132286007,7,'u','a','i','p','d,e,f,g,k,l,n,q,t,w,x,y,z','e,f,g,h,i,k,m,n,o,r,s,t,v',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:839
INSERT INTO t1 VALUES (813,7,2,'v','r','i','c','b,e,f,g,i,j,l,n,p,r,s,t,u,v,x,z','a,b,c,e,f,k,l,n,o,q,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:845
INSERT INTO t1 VALUES (819,304914818,8,'V','P','i','x','b,c,f,k,n,o,q,r,t,u,v,y','c,d,g,m,o,q,r,t,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:851
INSERT INTO t1 VALUES (825,236557668,0,'D','D','i','r','b,c,e,f,h,j,l,n,p,r,s,t,u,x,y','b,c,d,h,k,n,r,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:853
INSERT INTO t1 VALUES (827,6,329591300,'m','W','i','z','b,d,e,f,h,i,j,l,m,n,o,w,z','a,b,d,f,j,m,o,p,r,s,t,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:856
INSERT INTO t1 VALUES (830,NULL,NULL,'f','G','i','e','a,c,d,f,h,i,j,m,r,s,u,v,x,z','d,f,h,j,k,l,n,p,r,s,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:862
INSERT INTO t1 VALUES (836,1227470317,1685927740,'0','S','i','i','a,b,c,i,j,l,r,s,u,w,x','c,d,f,g,n,p,q,r,t,u,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:868
INSERT INTO t1 VALUES (842,-2033861897,340918992,'P','t','i','f','d,h,i,k,q,r,s','b,c,d,e,n,o,r,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:870
INSERT INTO t1 VALUES (844,1927575170,85769379,'H','V','i','a','b,d,e,g,h,i,k,r,s,v,w,y','b,c,e,g,i,j,k,n,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:876
INSERT INTO t1 VALUES (850,NULL,2332992,'q','J','i','e','b,d,e,h,j,m,o,p,q,t,w,y,z','a,b,d,e,g,l,n,p,s,t,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:881
INSERT INTO t1 VALUES (855,1189405056,2,'i','x','i','x','a,b,c,g,j,k,m,q,r,t,u,w,x,y','a,b,c,d,f,h,i,j,k,l,p,q,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:892
INSERT INTO t1 VALUES (866,6,1,'W','u','i','p','b,d,f,g,j,m,n,p,q,r,t,u,w,x','a,b,c,e,f,h,j,k,l,m,p,q,s,t,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:893
INSERT INTO t1 VALUES (867,7,NULL,'N','M','i','a','d,e,h,i,j,k,m,o,p,q,t,u,v,x,z','b,d,f,g,i,j,l,n,p,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:895
INSERT INTO t1 VALUES (869,NULL,NULL,'X','z','i','d','a,b,d,f,h,i,j,k,m,r,u,v,w,x','a,c,e,i,k,l,q,t,u,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:903
INSERT INTO t1 VALUES (877,8,4,'j','e','i','y','a,e,f,h,i,m,q,z','e,f,g,i,j,l,m,n,o,p,r,t,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:905
INSERT INTO t1 VALUES (879,5,9,'X','Y','i','d','c,d,e,g,h,i,l,m,o,q,r,t,x,z','c,d,e,f,g,h,j,k,l,m,o,r,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:906
INSERT INTO t1 VALUES (880,5,2,'p','w','i','z','a,c,f,g,h,j,l,n,q,t,u,v,w','e,f,g,h,i,j,p,q,r,u,v,w,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:908
INSERT INTO t1 VALUES (882,NULL,185163828,'L','S','i','c','a,b,c,e,f,g,h,i,l,n,o,r,t,u,x,z','g,j,l,o,p,q,s,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:911
INSERT INTO t1 VALUES (885,7,-243500235,'M','l','i','j','a,c,d,e,n,p,q,s,t,u,v,w,x','c,e,f,g,i,j,k,l,m,n,o,q,s,t,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:915
INSERT INTO t1 VALUES (889,-1223739004,-2132479274,'j','1','i','s','a,d,i,j,k,m,n,q,s,t,w,y','a,b,e,f,i,j,k,m,o,q,s,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:919
INSERT INTO t1 VALUES (893,NULL,6,'1','f','i','h','d,g,h,i,j,k,m,n,o,t,u,v,w,x,y','a,c,d,f,i,j,k,l,n,o,p,q,t,u,v,w,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:920
INSERT INTO t1 VALUES (894,NULL,1200658409,'d','T','i','n','c,e,f,h,j,k,l,m,o,r,s,t,u,w,y','a,h,i,m,n,q,r,s,t,u,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:921
INSERT INTO t1 VALUES (895,NULL,738545620,'3','o','i','y','a,b,c,f,g,h,i,l,r,s,v,y,z','b,c,e,f,h,i,k,q,r,s,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:925
INSERT INTO t1 VALUES (899,9,NULL,'R','1','i','v','a,b,e,f,g,j,k,l,m,o,p,q,s,t,u,x','a,d,f,g,k,l,m,t,u,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:926
INSERT INTO t1 VALUES (900,0,110220322,'f','N','i','x','a,b,c,d,e,f,h,j,k,o,r,s,v,w,x','b,c,d,e,i,k,l,m,p,q,t,u,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:928
INSERT INTO t1 VALUES (902,NULL,NULL,'i','E','i','i','c,d,e,f,g,h,i,k,l,o,p,r,s,v','c,d,e,f,g,h,i,k,m,n,q,s,t,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:932
INSERT INTO t1 VALUES (906,-341777243,NULL,'z','w','i','z','a,b,f,h,i,j,k,l,m,o,q,s,t,w,x','a,b,c,h,i,k,l,m,n,o,p,q,t,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:935
INSERT INTO t1 VALUES (909,NULL,NULL,'H','p','i','j','a,c,f,i,j,l,m,o,t,u,v,w,x,y','b,c,d,f,g,k,l,n,o,p,r,t,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:936
INSERT INTO t1 VALUES (910,NULL,NULL,'G','a','i','a','b,c,d,f,h,i,j,k,o,q,r,t,w,y','b,f,g,h,i,k,o,s,v,w,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:938
INSERT INTO t1 VALUES (912,5,NULL,'n','f','i','m','a,b,c,e,f,g,h,j,l,m,n,p,q,v,w','a,b,c,e,h,j,k,l,m,n,s,t,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:939
INSERT INTO t1 VALUES (913,0,-86497511,'S','X','i','v','e,f,g,k,m,n,q,s,t,u,y,z','a,b,e,i,m,o,q,r,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:941
INSERT INTO t1 VALUES (915,5,NULL,'o','9','i','r','d,e,g,j,k,m,o,p,r,s,t,v,w,y,z','b,c,e,g,h,m,n,o,p,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:943
INSERT INTO t1 VALUES (917,1523907493,741739917,'A','s','i','v','a,c,d,g,k,m,n,o,p,v,y','a,b,f,g,i,k,m,n,o,r,s,t,v,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:946
INSERT INTO t1 VALUES (920,4,NULL,'3','n','i','o','c,e,h,n,p,v,y,z','c,f,j,k,l,o,p,r,t,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:948
INSERT INTO t1 VALUES (922,-1192430067,NULL,'p','a','i','e','a,b,e,f,g,i,j,m,n,p,q,s,t,u,x,y','b,c,d,k,p,q,t,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:949
INSERT INTO t1 VALUES (923,1960803277,0,'d','o','i','f','e,f,i,j,k,p,q,r,s,t,u,v,y,z','g,h,i,j,k,l,m,n,s,u,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:950
INSERT INTO t1 VALUES (924,1417186654,6,'b','p','i','l','b,c,h,i,k,o,q,s,t,u,v,x','b,c,e,f,g,h,i,j,k,l,t,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:954
INSERT INTO t1 VALUES (928,0,7,'m','z','i','t','a,e,o,q,r,s,v,w,x','c,d,e,f,l,m,n,p,q,t,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:955
INSERT INTO t1 VALUES (929,5,NULL,'v','s','i','y','b,e,f,h,k,l,o,p,q,r,v,w','b,c,d,g,j,k,l,m,n,q,r,t,u,v,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:956
INSERT INTO t1 VALUES (930,2,4,'H','H','i','n','a,b,d,e,p,s,t,u,v,w,y,z','b,e,f,h,l,m,n,o,q,s,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:957
INSERT INTO t1 VALUES (931,NULL,NULL,'C','s','i','l','b,d,h,i,j,l,m,p,s,u,v,w,x','a,d,h,j,l,m,n,p,s,u,v,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:963
INSERT INTO t1 VALUES (937,NULL,NULL,'6','n','i','m','a,b,c,d,e,f,g,j,k,l,m,p,q,s,t,u,w,x,y','a,c,d,f,g,k,l,m,r,s,t,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:965
INSERT INTO t1 VALUES (939,NULL,1,'w','Q','i','i','c,e,f,h,i,k,n,p,q,s,u,w,x','a,c,d,f,h,j,n,o,p,q,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:967
INSERT INTO t1 VALUES (941,NULL,3,'v','6','i','f','a,c,e,f,i,j,k,l,n,o,q,t,u,v,w,x,y','c,d,e,g,j,l,m,n,p,q,r,s,t,u,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:969
INSERT INTO t1 VALUES (943,-231607134,-1866991624,'5','N','i','c','a,b,h,i,j,l,n,p,s,t,v,y,z','a,c,e,g,l,o,p,q,s,u,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:970
INSERT INTO t1 VALUES (944,NULL,-1401293093,'y','1','i','t','a,c,d,e,g,i,l,m,n,o,p,q,s,v,w,z','a,c,d,e,f,i,k,m,o,r,u,v,w,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:971
INSERT INTO t1 VALUES (945,7,-234220061,'f','R','i','h','a,d,e,g,i,k,n,o,p,s,t,u,v,w,z','a,d,e,h,j,k,n,p,q,r,t',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:975
INSERT INTO t1 VALUES (949,-788962212,3,'4','G','i','w','a,c,d,g,k,s,t,x,y','b,d,e,g,h,k,l,o,r,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:976
INSERT INTO t1 VALUES (950,341926919,-1516580907,'M','v','i','v','a,f,h,i,k,l,m,n,p,v,w,x,y,z','c,f,j,l,o,r,t',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:981
INSERT INTO t1 VALUES (955,NULL,4,'b','r','i','d','a,b,c,d,f,i,j,k,m,n,o,p,r,s,u,v,w,y','a,c,d,e,g,i,j,k,n,o,p,u,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:982
INSERT INTO t1 VALUES (956,777103996,-1558847445,'g','1','i','p','e,f,g,h,i,k,n,o,p,q,r,s,t,v,w,y','a,b,c,d,h,k,l,n,q,r,s,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:987
INSERT INTO t1 VALUES (961,4,3,'3','d','i','s','b,c,d,e,f,h,i,j,k,n,p,s,t,y','a,b,c,e,k,l,m,p,r,s,u,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:989
INSERT INTO t1 VALUES (963,NULL,NULL,'W','c','i','a','c,e,h,j,k,o,p,r,s','a,c,d,g,j,p,s,u,v,x,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:991
INSERT INTO t1 VALUES (965,1291026096,2,'2','g','i','q','a,c,h,j,l,m,n,o,q,v,w,x','e,f,i,k,n,o,p,r,t,u,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:993
INSERT INTO t1 VALUES (967,3,5,'r','k','i','s','a,b,d,e,g,h,j,l,m,o,p,q,s,u,z','a,b,c,d,e,f,g,j,k,l,n,o,r,s,t,v,y',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1000
INSERT INTO t1 VALUES (974,NULL,1285365531,'q','y','i','l','b,g,h,o,p,q,r,t,v,w,x,z','c,e,f,k,l,n,p,q,r,s,u,v,w,x,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1001
INSERT INTO t1 VALUES (975,-1229171696,NULL,'O','P','i','y','b,c,h,i,j,p,r,w,y,z','a,c,e,h,i,j,l,m,o,p,q,r,s,t,v,y,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1002
INSERT INTO t1 VALUES (976,9,NULL,'n','L','i','u','c,e,f,g,j,n,o,q,r,s,u,v,x,z','a,b,f,j,m,n,o,r,s,t,w',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1010
INSERT INTO t1 VALUES (984,980246817,NULL,'F','F','i','h','a,b,e,f,i,j,l,o,r,s,u,w,x,y','b,c,f,g,h,i,l,n,o,r,v,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1013
INSERT INTO t1 VALUES (987,NULL,3,'C','r','i','h','a,c,d,f,i,k,l,m,p,q,r,t,u,v,w,z','a,d,g,h,j,k,m,n,o,q,r,t,v,x,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1015
INSERT INTO t1 VALUES (989,5,-1462063470,'h','n','i','r','a,b,c,d,f,g,k,l,m,n,o,p,r,s,v,w,x,y,z','a,c,e,f,h,i,j,k,l,m,n,o,q,s,u,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1017
INSERT INTO t1 VALUES (991,7,7,'b','h','i','p','a,b,c,e,h,i,j,l,o,u,v,z','c,d,f,k,m,q,s,u,w,x',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1022
INSERT INTO t1 VALUES (996,-714706328,667144074,'3','4','i','q','a,b,c,d,e,f,h,m,n,o,p,s,t,z','a,c,d,e,f,g,h,i,j,k,n,o,q,r,s,v,w,z',_binary 'G',NULL);
--#
-- source: suite/innodb/t/btree_load_root_split.test:1030
ALTER TABLE t1 ADD KEY E ( col_setabcdefghijklmnopqrstuvwxyz_key );
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:10
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot allocate .*");
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:11
call mtr.add_suppression(".* failed to allocate the chunk array");
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:12
call mtr.add_suppression(".* failed to allocate new memory");
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:13
call mtr.add_suppression(".* failed; errno 12");
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:15
set @before_innodb_buffer_pool_size = @@innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:25
SELECT SUBSTR(variable_value, 1, 27) = 'Resizing buffer pool failed'
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/buf_pool_resize_oom.test:39
SELECT SUBSTR(variable_value, 1, 9) = 'Completed'
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:17
SET @prev_size = @@innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:32
SELECT variable_name, variable_value FROM
  performance_schema.global_status WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status%';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:46
SELECT variable_value = 1 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:53
SELECT variable_value = 100 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_progress';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:69
SELECT variable_value = 2 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:92
SELECT variable_value = 3 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:115
SELECT variable_value = 4 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:138
SELECT variable_value = 5 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:161
SELECT variable_value = 6 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:175
SELECT SUBSTR(variable_value, 1, 31) = "Resizing also other hash tables"
  FROM performance_schema.global_status WHERE LOWER(variable_name)
  LIKE 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:191
SELECT variable_value = 0 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:203
SELECT variable_name, variable_value FROM
  performance_schema.global_status WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_%';
--#
-- source: suite/innodb/t/buf_pool_resize_status_codes.test:222
SELECT variable_value = 7 FROM performance_schema.global_status
  WHERE LOWER(variable_name) LIKE
  'innodb_buffer_pool_resize_status_code';
--#
-- source: suite/innodb/t/bug120323_row_size_insert_boundary.test:37
INSERT INTO t1 (c1, c2, c3) VALUES ('a', 'b', 'c');
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:30
SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='test' AND table_name='t_varchar200';
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:31
DROP TABLE t_varchar200;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:50
SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='test' AND table_name='t_varchar255';
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:51
DROP TABLE t_varchar255;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:71
SELECT COUNT(*) FROM information_schema.columns WHERE table_schema='test' AND table_name='t_varchar256';
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:72
DROP TABLE t_varchar256;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:78
CREATE TABLE t_mixed (
  c1 varchar(41), c2 varchar(50), c3 varchar(80), c4 varchar(100),
  c5 varchar(120), c6 varchar(150), c7 varchar(180), c8 varchar(200),
  c9 varchar(220), c10 varchar(255), c11 varchar(41), c12 varchar(50),
  c13 varchar(80), c14 varchar(100), c15 varchar(120), c16 varchar(150),
  c17 varchar(180), c18 varchar(200), c19 varchar(220), c20 varchar(255),
  c21 varchar(41), c22 varchar(50), c23 varchar(80), c24 varchar(100),
  c25 varchar(120), c26 varchar(150), c27 varchar(180), c28 varchar(200),
  c29 varchar(220), c30 varchar(255), c31 varchar(41), c32 varchar(50),
  c33 varchar(80), c34 varchar(100), c35 varchar(120), c36 varchar(150),
  c37 varchar(180), c38 varchar(200), c39 varchar(220), c40 varchar(255),
  c41 varchar(41), c42 varchar(50), c43 varchar(80), c44 varchar(100),
  c45 varchar(120), c46 varchar(150), c47 varchar(180), c48 varchar(200),
  c49 varchar(220), c50 varchar(255), c51 varchar(41), c52 varchar(50),
  c53 varchar(80), c54 varchar(100), c55 varchar(120), c56 varchar(150),
  c57 varchar(180), c58 varchar(200), c59 varchar(220), c60 varchar(255),
  c61 varchar(41), c62 varchar(50), c63 varchar(80), c64 varchar(100),
  c65 varchar(120), c66 varchar(150), c67 varchar(180), c68 varchar(200),
  c69 varchar(220), c70 varchar(255), c71 varchar(41), c72 varchar(50),
  c73 varchar(80), c74 varchar(100), c75 varchar(120), c76 varchar(150),
  c77 varchar(180), c78 varchar(200), c79 varchar(220), c80 varchar(255)
) ENGINE=InnoDB ROW_FORMAT=DYNAMIC DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:102
INSERT INTO t_mixed (c1, c2, c3) VALUES ('a', 'b', 'c');
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:103
SELECT c1, c2, c3 FROM t_mixed;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:106
CREATE TABLE t_mixed_copy LIKE t_mixed;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:107
DROP TABLE t_mixed_copy;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:108
DROP TABLE t_mixed;
--#
-- source: suite/innodb/t/bug120323_row_size_too_large_regression.test:129
DROP TABLE t_varchar40;
--#
-- source: suite/innodb/t/bug32554667.test:1
create table ts(a int primary key, b int, c int, d int, index(b,c));
--#
-- source: suite/innodb/t/bug32554667.test:3
insert into ts
values(1,1,1,1),(2,2,2,2),(3,3,3,3),(4,4,4,4),(5,5,5,5),(6,6,6,6),(7,7,7,7),(8
,8,8,8),(9,9,9,9);
--#
-- source: suite/innodb/t/bug32554667.test:7
ANALYZE TABLE ts;
--#
-- source: suite/innodb/t/bug32554667.test:11
SELECT @@optimizer_switch LIKE '%index_condition_pushdown=on%';
--#
-- source: suite/innodb/t/bug32554667.test:12
explain select b,c,d from ts where b>=5 and b<8 and c=7 for update;
--#
-- source: suite/innodb/t/bug32554667.test:15
select b,c,d from ts where b>=5 and b<8 and c=7 for update;
--#
-- source: suite/innodb/t/bug32554667.test:19
select INDEX_NAME,LOCK_TYPE,LOCK_MODE,LOCK_STATUS,LOCK_DATA from performance_schema.data_locks;
--#
-- source: suite/innodb/t/bug32554667.test:21
SET @@optimizer_switch='index_condition_pushdown=off';
--#
-- source: suite/innodb/t/bug33657235.test:8
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  u CHAR(2) NOT NULL,
  v CHAR(2) NOT NULL,
  UNIQUE INDEX by_u_1 (u(1)),
  INDEX by_v_1 (v(1))
);
--#
-- source: suite/innodb/t/bug33657235.test:15
INSERT INTO t1 VALUES (0,"aa","aa"),(10,"ee","ee"),(20,"oo","oo");
--#
-- source: suite/innodb/t/bug33657235.test:21
SELECT COUNT(*) FROM t1 FORCE INDEX ( by_v_1 ) WHERE v>"b" AND id<>10 FOR SHARE;
--#
-- source: suite/innodb/t/bug33657235.test:33
UPDATE t1 SET u="oo",v="ef" WHERE id=10;
--#
-- source: suite/innodb/t/bug33767814.test:1
CREATE TABLE t_asc (
    pk int, a int, b int, 
    primary key (pk), key (a), key (b)
  ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/bug33767814.test:6
CREATE TABLE t_desc (
    pk int, a int, b int,
    primary key (pk DESC), key (a), key (b)
  ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/bug33767814.test:11
INSERT INTO t_asc VALUES (27,3,0), (28,39,NULL), (29,NULL,255), (30,NULL,0);
--#
-- source: suite/innodb/t/bug33767814.test:13
INSERT INTO t_desc SELECT * FROM t_asc;
--#
-- source: suite/innodb/t/bug33767814.test:15
SELECT   * FROM t_asc
  WHERE b = 255 AND a IS NULL;
--#
-- source: suite/innodb/t/bug33767814.test:17
SELECT   * FROM t_desc
  WHERE b = 255 AND a IS NULL;
--#
-- source: suite/innodb/t/bug33767814.test:20
DROP TABLE t_asc;
--#
-- source: suite/innodb/t/bug33767814.test:21
DROP TABLE t_desc;
--#
-- source: suite/innodb/t/bug33788578.test:8
CREATE TABLE t1_redundant (a TEXT) ENGINE=INNODB, ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/bug33788578.test:9
INSERT INTO t1_redundant (a) VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578.test:17
CREATE TABLE t1_compact (a TEXT) ENGINE=INNODB, ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/bug33788578.test:18
INSERT INTO t1_compact (a) VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578.test:26
CREATE TABLE t1_dynamic (a TEXT) ENGINE=INNODB, ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/bug33788578.test:27
INSERT INTO t1_dynamic (a) VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578.test:37
INSERT INTO t1_redundant VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578.test:38
ALTER TABLE t1_redundant ADD COLUMN col INT DEFAULT 20, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug33788578.test:39
INSERT INTO t1_redundant VALUES ('row2', 22);
--#
-- source: suite/innodb/t/bug33788578.test:51
INSERT INTO t1_compact VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578.test:52
ALTER TABLE t1_compact ADD COLUMN col INT DEFAULT 20, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug33788578.test:53
INSERT INTO t1_compact VALUES ('row2', 22);
--#
-- source: suite/innodb/t/bug33788578.test:65
INSERT INTO t1_dynamic VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578.test:66
ALTER TABLE t1_dynamic ADD COLUMN col INT DEFAULT 20, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug33788578.test:67
INSERT INTO t1_dynamic VALUES ('row2', 22);
--#
-- source: suite/innodb/t/bug33788578.test:223
SELECT * FROM t4_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:224
SHOW CREATE TABLE t4_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:225
CHECK TABLE t4_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:230
SET DEBUG_SYNC='innodb_inplace_alter_table_enter SIGNAL update_now WAIT_FOR update_done';
--#
-- source: suite/innodb/t/bug33788578.test:232
ALTER TABLE t4_redundant ADD PRIMARY KEY (c3);
--#
-- source: suite/innodb/t/bug33788578.test:235
SET DEBUG_SYNC='now WAIT_FOR update_now';
--#
-- source: suite/innodb/t/bug33788578.test:241
UPDATE t4_redundant SET c2 = 2222;
--#
-- source: suite/innodb/t/bug33788578.test:247
SET DEBUG_SYNC='now SIGNAL update_done';
--#
-- source: suite/innodb/t/bug33788578.test:259
DROP TABLE t4_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:263
CREATE TABLE t5_redundant (c1 TEXT, c2 INT DEFAULT 20, c3 INT NOT NULL) ROW_FORMAT=REDUNDANT, ENGINE=INNODB;
--#
-- source: suite/innodb/t/bug33788578.test:265
INSERT INTO t5_redundant VALUES ("row1", 2, 3);
--#
-- source: suite/innodb/t/bug33788578.test:266
INSERT INTO t5_redundant (c1, c3) VALUES ("row2", 33);
--#
-- source: suite/innodb/t/bug33788578.test:268
ALTER TABLE t5_redundant ADD COLUMN c4 INT NOT NULL DEFAULT 40, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug33788578.test:270
SELECT * FROM t5_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:271
SHOW CREATE TABLE t5_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:272
CHECK TABLE t5_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:279
ALTER TABLE t5_redundant ADD PRIMARY KEY (c3);
--#
-- source: suite/innodb/t/bug33788578.test:288
UPDATE t5_redundant SET c2 = 2222;
--#
-- source: suite/innodb/t/bug33788578.test:306
DROP TABLE t5_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:310
CREATE TABLE t6_redundant (c1 TEXT, c2 INT DEFAULT 20, c3 INT NOT NULL) ROW_FORMAT=REDUNDANT, ENGINE=INNODB;
--#
-- source: suite/innodb/t/bug33788578.test:312
ALTER TABLE t6_redundant ADD COLUMN c4 INT NOT NULL DEFAULT 40, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug33788578.test:314
INSERT INTO t6_redundant VALUES ("row1", 2, 3, 4);
--#
-- source: suite/innodb/t/bug33788578.test:315
INSERT INTO t6_redundant (c1, c3) VALUES ("row2", 33);
--#
-- source: suite/innodb/t/bug33788578.test:317
SELECT * FROM t6_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:318
SHOW CREATE TABLE t6_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:319
CHECK TABLE t6_redundant;
--#
-- source: suite/innodb/t/bug33788578.test:326
ALTER TABLE t6_redundant ADD PRIMARY KEY (c3);
--#
-- source: suite/innodb/t/bug33788578.test:335
UPDATE t6_redundant SET c2 = 2222;
--#
-- source: suite/innodb/t/bug33788578.test:353
DROP TABLE t6_redundant;
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:5
call mtr.add_suppression("\\[Error\\] .*MY-\\d+.* Unexpected INSTANTLY Added / Dropped *");
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:6
call mtr.add_suppression("\\[Error\\] .*MY-\\d+.* We detected index corruption in an InnoDB *");
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:9
CREATE TABLE t1 (a TEXT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:10
INSERT INTO t1 (a) VALUES ('foo');
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:12
ALTER TABLE t1 ADD COLUMN b INT DEFAULT 0, algorithm=instant;
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:22
ALTER TABLE t1 ADD PRIMARY KEY (b);
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:34
SET DEBUG = '+d,incorrect_instant_add_drop_field_fetched';
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:36
UPDATE t1 SET b = 1;
--#
-- source: suite/innodb/t/bug33788578_incorrect_instant_field.test:38
SET DEBUG = '-d,incorrect_instant_add_drop_field_fetched';
--#
-- source: suite/innodb/t/bug33788578_rec_IV_set.test:8
call mtr.add_suppression("\\[Error\\] .*MY-\\d+.* Record has both instant and version bit set in Table *");
--#
-- source: suite/innodb/t/bug33788578_rec_IV_set.test:39
SET DEBUG = '+d,innodb_rec_instant_version_bit_set';
--#
-- source: suite/innodb/t/bug33788578_rec_IV_set.test:43
SET DEBUG = '-d,ER_IB_REC_INSTANT_VERSION_BIT_SET';
--#
-- source: suite/innodb/t/bug33788578_release.test:13
SET SESSION cte_max_recursion_depth=10000000;
--#
-- source: suite/innodb/t/bug34307874.test:8
CREATE TABLE t1 (id INT, str1 VARCHAR(20), index(str1));
--#
-- source: suite/innodb/t/bug34307874.test:9
INSERT INTO t1 VALUES (1, 'val1');
--#
-- source: suite/innodb/t/bug34307874.test:10
ALTER TABLE t1 ADD COLUMN str2 VARCHAR(20), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34307874.test:11
INSERT INTO t1 VALUES (2, 'val1', 'val2');
--#
-- source: suite/innodb/t/bug34307874.test:18
ALTER TABLE t2 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/bug34307874.test:21
ALTER TABLE t2 IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/bug34307874.test:54
CREATE TABLE t1 (id INT, c1 VARCHAR(20), c2 VARCHAR(20));
--#
-- source: suite/innodb/t/bug34307874.test:55
INSERT INTO t1 VALUES (1, "1-c1", "1-c2");
--#
-- source: suite/innodb/t/bug34307874.test:57
ALTER TABLE t1 ADD COLUMN c3 VARCHAR(20), ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34307874.test:58
INSERT INTO t1 VALUES (2, "2-c1", "2-c2", "2-c3");
--#
-- source: suite/innodb/t/bug34307874.test:60
ALTER TABLE t1 ADD COLUMN c4 VARCHAR(20) FIRST, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34307874.test:61
INSERT INTO t1 VALUES ("3-c4", 3, "3-c1", "3-c2", "3-c3");
--#
-- source: suite/innodb/t/bug34307874.test:63
ALTER TABLE t1 DROP COLUMN c1, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34307874.test:64
INSERT INTO t1 VALUES ("4-c4", 4, "4-c2", "4-c3");
--#
-- source: suite/innodb/t/bug34307874.test:66
ALTER TABLE t1 RENAME COLUMN c2 TO c22;
--#
-- source: suite/innodb/t/bug34307874.test:67
INSERT INTO t1 VALUES ("5-c4", 5, "5-c22", "5-c3");
--#
-- source: suite/innodb/t/bug34323538.test:4
ALTER TABLE t1 ADD COLUMN c2 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34323538.test:11
CREATE TABLE t1_redundant (c1 INT) ROW_FORMAT=REDUNDANT, ENGINE=INNODB;
--#
-- source: suite/innodb/t/bug34323538.test:12
ALTER TABLE t1_redundant ADD COLUMN c2 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34323538.test:13
INSERT INTO t1_redundant VALUES (1,1);
--#
-- source: suite/innodb/t/bug34323538.test:15
SHOW CREATE TABLE t1_redundant;
--#
-- source: suite/innodb/t/bug34323538.test:16
SELECT * FROM t1_redundant;
--#
-- source: suite/innodb/t/bug34323538.test:17
CHECK TABLE t1_redundant;
--#
-- source: suite/innodb/t/bug34323538.test:18
DROP TABLE t1_redundant;
--#
-- source: suite/innodb/t/bug34323538.test:21
CREATE TABLE t1_compact (c1 INT) ROW_FORMAT=COMPACT, ENGINE=INNODB;
--#
-- source: suite/innodb/t/bug34323538.test:22
ALTER TABLE t1_compact ADD COLUMN c2 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34323538.test:23
INSERT INTO t1_compact VALUES (1,1);
--#
-- source: suite/innodb/t/bug34323538.test:25
SHOW CREATE TABLE t1_compact;
--#
-- source: suite/innodb/t/bug34323538.test:26
SELECT * FROM t1_compact;
--#
-- source: suite/innodb/t/bug34323538.test:27
CHECK TABLE t1_compact;
--#
-- source: suite/innodb/t/bug34323538.test:28
DROP TABLE t1_compact;
--#
-- source: suite/innodb/t/bug34323538.test:31
CREATE TABLE t1_dynamic (c1 INT) ROW_FORMAT=DYNAMIC, ENGINe=INNODB;
--#
-- source: suite/innodb/t/bug34323538.test:32
ALTER TABLE t1_dynamic ADD COLUMN c2 INT, ALGORITHM=INSTANT;
--#
-- source: suite/innodb/t/bug34323538.test:33
INSERT INTO t1_dynamic VALUES (1,1);
--#
-- source: suite/innodb/t/bug34323538.test:35
SHOW CREATE TABLE t1_dynamic;
--#
-- source: suite/innodb/t/bug34323538.test:36
SELECT * FROM t1_dynamic;
--#
-- source: suite/innodb/t/bug34323538.test:37
CHECK TABLE t1_dynamic;
--#
-- source: suite/innodb/t/bug34323538.test:38
DROP TABLE t1_dynamic;
--#
-- source: suite/innodb/t/bug34574604.test:5
CREATE TABLE t1 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:7
SELECT c1, c2, c4 FROM t1;
--#
-- source: suite/innodb/t/bug34574604.test:14
SET DEBUG_SYNC='innodb_inplace_alter_table_enter SIGNAL online WAIT_FOR upd';
--#
-- source: suite/innodb/t/bug34574604.test:16
ALTER TABLE t1 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:19
SET DEBUG_SYNC='now WAIT_FOR online';
--#
-- source: suite/innodb/t/bug34574604.test:22
UPDATE t1 SET c2=2;
--#
-- source: suite/innodb/t/bug34574604.test:25
SET DEBUG_SYNC='now SIGNAL upd';
--#
-- source: suite/innodb/t/bug34574604.test:41
CREATE TABLE t2 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:43
SELECT c1, c2, c4 FROM t2;
--#
-- source: suite/innodb/t/bug34574604.test:52
ALTER TABLE t2 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:58
UPDATE t2 SET c2=2;
--#
-- source: suite/innodb/t/bug34574604.test:77
CREATE TABLE t3 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:79
SELECT c1, c2, c4 FROM t3;
--#
-- source: suite/innodb/t/bug34574604.test:88
ALTER TABLE t3 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:94
UPDATE t3 SET c1=10;
--#
-- source: suite/innodb/t/bug34574604.test:113
CREATE TABLE t4 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:115
SELECT c1, c2, c4 FROM t4;
--#
-- source: suite/innodb/t/bug34574604.test:124
ALTER TABLE t4 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:130
UPDATE t4 SET c1=10;
--#
-- source: suite/innodb/t/bug34574604.test:149
CREATE TABLE t5 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:151
SELECT c1, c2, c4 FROM t5;
--#
-- source: suite/innodb/t/bug34574604.test:160
ALTER TABLE t5 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:166
UPDATE t5 SET c3=REPEAT('abcdefghcrcaurcuccoolrouuocacaooaucauualcucuoucucclolcllloocuarcoorlaccarocouuaoorcolloucraoaaooc', 281);
--#
-- source: suite/innodb/t/bug34574604.test:167
UPDATE t5 SET c2=2;
--#
-- source: suite/innodb/t/bug34574604.test:168
UPDATE t5 SET c1=10;
--#
-- source: suite/innodb/t/bug34574604.test:187
CREATE TABLE t6 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:189
SELECT c1, c2, c4 FROM t6;
--#
-- source: suite/innodb/t/bug34574604.test:198
ALTER TABLE t6 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:204
UPDATE t6 SET c3=REPEAT('B', 256);
--#
-- source: suite/innodb/t/bug34574604.test:205
UPDATE t6 SET c2=2;
--#
-- source: suite/innodb/t/bug34574604.test:206
UPDATE t6 SET c1=10;
--#
-- source: suite/innodb/t/bug34574604.test:225
CREATE TABLE t7 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:227
SELECT c1, c2, c4 FROM t7;
--#
-- source: suite/innodb/t/bug34574604.test:236
ALTER TABLE t7 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:242
UPDATE t7 SET c3=REPEAT('B', 256);
--#
-- source: suite/innodb/t/bug34574604.test:243
UPDATE t7 SET c2=2;
--#
-- source: suite/innodb/t/bug34574604.test:244
UPDATE t7 SET c1=10;
--#
-- source: suite/innodb/t/bug34574604.test:263
CREATE TABLE t8 (c1 INT, c2 INT, c3 BLOB, c4 INT AS (c1 + 1), INDEX id(c4) );
--#
-- source: suite/innodb/t/bug34574604.test:265
SELECT c1, c2, c4 FROM t8;
--#
-- source: suite/innodb/t/bug34574604.test:267
SHOW CREATE TABLE t8;
--#
-- source: suite/innodb/t/bug34574604.test:274
ALTER TABLE t8 ADD PRIMARY KEY (c1);
--#
-- source: suite/innodb/t/bug34574604.test:280
UPDATE t8 SET c3=REPEAT('abcdefghcrcaurcuccoolrouuocacaooaucauualcucuoucucclolcllloocuarcoorlaccarocouuaoorcolloucraoaaooc', 281);
--#
-- source: suite/innodb/t/bug34574604.test:281
UPDATE t8 SET c2=2;
--#
-- source: suite/innodb/t/bug34574604.test:282
UPDATE t8 SET c1=10;
--#
-- source: suite/innodb/t/bug34574604.test:294
CHECK TABLE t8;
--#
-- source: suite/innodb/t/bug34790366.test:10
create table t1 (c1 int, c2 set('ab', 'cd'), c3 enum('pq', 'rs')) charset=ucs2;
--#
-- source: suite/innodb/t/bug34790366.test:11
insert into t1 values (1, 'ab', 'pq');
--#
-- source: suite/innodb/t/bug34790366.test:12
insert into t1 values (NULL, NULL, NULL);
--#
-- source: suite/innodb/t/bug34790366.test:14
alter table t1 drop column c2, drop column c3, algorithm=instant;
--#
-- source: suite/innodb/t/bug34790366.test:21
alter table t2 discard tablespace;
--#
-- source: suite/innodb/t/bug34790366.test:31
alter table t2 import tablespace;
--#
-- source: suite/innodb/t/bug34790366.test:43
create table t1 (c1 int, c2 set('ab', 'cd'), c3 enum('pq', 'rs')) charset=utf16;
--#
-- source: suite/innodb/t/bug34790366.test:76
create table t1 (c1 int, c2 set('ab', 'cd'), c3 enum('pq', 'rs')) charset=utf32;
--#
-- source: suite/innodb/t/bug35006212.test:45
CREATE TABLE `t` (
    `id` INT UNSIGNED NOT NULL PRIMARY KEY,
    `filler` VARCHAR(3000) CHARACTER SET ascii,
    `lob` BLOB
  ) ENGINE= InnoDB;
--#
-- source: suite/innodb/t/bug35006212.test:53
CREATE PROCEDURE `populate`()
BEGIN
    DECLARE `i` INT DEFAULT 1;
    WHILE `i` <= 10 DO
      INSERT INTO `t` (`id`, `filler`) VALUES (`i`, REPEAT('a', 3000));
      SET `i` = `i` + 1;
    END WHILE;
END$$
DELIMITER ;$$

CALL populate();



BEGIN;
SELECT id FROM `t` FOR SHARE;
--disable_result_log
SELECT
    SUBSTRING_INDEX(SUBSTRING_INDEX(ENGINE_LOCK_ID, ':', 4), ':', -1) as page_no,
    MAX(LOCK_DATA) as max_id FROM performance_schema.data_locks
  WHERE LOCK_TYPE='RECORD'
  AND OBJECT_NAME='t'
  AND LOCK_DATA <> 'supremum pseudo-record'
  GROUP BY page_no ORDER BY page_no
  LIMIT 1
  INTO @_, @id_str;
--enable_result_log
ROLLBACK;

SET @my_id = CAST(@id_str AS UNSIGNED INTEGER);

CREATE TABLE `op_id` (
  `id` INT UNSIGNED NOT NULL PRIMARY KEY
);

INSERT INTO `op_id` VALUES (@my_id);

SET GLOBAL innodb_purge_stop_now = ON;
SET GLOBAL innodb_purge_run_now = ON;

DELETE FROM `t` WHERE `id` = @my_id;

--source include/wait_innodb_all_purged.inc

SET DEBUG_SYNC="after_mvcc_assign_read_view SIGNAL have_read_view WAIT_FOR continue_select";
send SELECT `id`, length(`lob`) FROM `t` FORCE INDEX(primary) WHERE `id` <=10 and `id` >=1;

connect(conn1,localhost,root,,);

--disable_result_log
SELECT `id` FROM `op_id` INTO @my_id;
--enable_result_log

SET DEBUG_SYNC="now WAIT_FOR have_read_view";

SET DEBUG_SYNC="blob_write_middle SIGNAL continue_select WAIT_FOR resume_blob";
send INSERT INTO `t` (`id`, `lob`) VALUES (@my_id, REPEAT('x', 17000));

connection default;

reap;

SET DEBUG_SYNC="now SIGNAL resume_blob";

connection conn1;

reap;

connection default;
disconnect conn1;

DROP PROCEDURE `populate`;
DROP TABLE `t`;
DROP TABLE `op_id`;
--#
-- source: suite/innodb/t/bug37645185.test:6
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* InnoDB redo logging is disabled. All data could be lost in case of a server crash. Current lsn is \\d+.");
--#
-- source: suite/innodb/t/bug37645185.test:20
SHOW GLOBAL STATUS LIKE 'Innodb_redo_log_enabled';
--#
-- source: suite/innodb/t/builder_error_case.test:13
CREATE PROCEDURE populate_t1(IN BASE INT, IN SIZE INT)
BEGIN
  DECLARE i INT DEFAULT BASE;
  WHILE (i + 10 <= SIZE) DO
    INSERT INTO t1 values (i), (i+1), (i+2), (i+3), (i+4), (i+5), (i+6), (i+7), (i+8), (i+9);
    SET i = i + 10;
  END WHILE;
END|
DELIMITER ;|







CALL populate_t1(0, 11000);
DROP PROCEDURE populate_t1;
--enable_query_log

SELECT COUNT(*) FROM t1;

--echo 
SET DEBUG="+d,builder_insert_direct_trigger_error";
--error ER_INNODB_ONLINE_LOG_TOO_BIG
ALTER TABLE t1 ADD COLUMN c2 INT DEFAULT 20, ALGORITHM=INPLACE;
SET DEBUG="-d,builder_insert_direct_trigger_error";

--echo 
SET DEBUG="+d,builder_add_row_trigger_error";
--error ER_INNODB_ONLINE_LOG_TOO_BIG
ALTER TABLE t1 ADD COLUMN c2 INT DEFAULT 20, ALGORITHM=INPLACE;
SET DEBUG="-d,builder_add_row_trigger_error";

call mtr.add_suppression("\\[InnoDB\\] DDL failed as Builder is already freed");

--echo 
SET DEBUG="+d,builder_bulk_add_row_trigger_error_1";
OPTIMIZE TABLE t1;
SET DEBUG="-d,builder_bulk_add_row_trigger_error_1";

--echo 
SET DEBUG="+d,builder_bulk_add_row_trigger_error_3";
OPTIMIZE TABLE t1;
SET DEBUG="-d,builder_bulk_add_row_trigger_error_3";

--echo 
SET DEBUG="+d,builder_bulk_add_row_trigger_error_4";
OPTIMIZE TABLE t1;
SET DEBUG="-d,builder_bulk_add_row_trigger_error_4";

--echo 
--source include/shutdown_mysqld.inc
--source include/start_mysqld.inc

--echo 
DROP TABLE t1;
--#
-- source: suite/innodb/t/builder_insert_direct_freed.test:9
call mtr.add_suppression("\\[ERROR\\] .* DDL failed as Builder is already freed");
--#
-- source: suite/innodb/t/builder_insert_direct_freed.test:11
CREATE PROCEDURE populate_t1(IN BASE INT, IN SIZE INT)
BEGIN
  DECLARE i INT DEFAULT BASE;
  WHILE (i <= SIZE) DO
    INSERT INTO t1 values (i);
    SET i = i + 1;
  END WHILE;
END|
DELIMITER ;|

CALL populate_t1(0, 10000);
DROP PROCEDURE populate_t1;
--enable_query_log

SELECT COUNT(*) FROM t1;

SET DEBUG="+d,builder_insert_direct_no_builder";
--error ER_GET_ERRNO
ALTER TABLE t1 ADD COLUMN c2 INT DEFAULT 20, ALGORITHM=INPLACE;

DROP TABLE t1;
--#
-- source: suite/innodb/t/bulk_create_index_online.test:13
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/bulk_create_index_online.test:15
INSERT INTO t1 VALUES (1,1), (2,2), (3,3), (4,4), (5,5);
--#
-- source: suite/innodb/t/bulk_create_index_online.test:20
SET DEBUG_SYNC = 'row_log_apply_after SIGNAL apply_after WAIT_FOR insert_after';
--#
-- source: suite/innodb/t/bulk_create_index_online.test:22
ALTER TABLE t1 ADD UNIQUE INDEX(c2);
--#
-- source: suite/innodb/t/bulk_create_index_online.test:26
SET DEBUG_SYNC = 'now WAIT_FOR apply_after';
--#
-- source: suite/innodb/t/bulk_create_index_online.test:27
INSERT INTO t1 VALUES(6, 6);
--#
-- source: suite/innodb/t/bulk_create_index_online.test:40
SET SESSION debug= "+d,skip_dd_table_access_check";
--#
-- source: suite/innodb/t/bulk_create_index_online.test:41
DELETE FROM mysql.index_column_usage WHERE column_id IN (
  SELECT c.id FROM mysql.columns c, mysql.tables t WHERE
  c.table_id = t.id AND t.name LIKE '#sql%');
--#
-- source: suite/innodb/t/bulk_create_index_online.test:44
DELETE FROM mysql.columns WHERE table_id IN (
  SELECT id FROM mysql.tables WHERE name LIKE '#sql%');
--#
-- source: suite/innodb/t/bulk_create_index_online.test:46
DELETE FROM mysql.indexes WHERE table_id IN (
  SELECT id FROM mysql.tables WHERE name LIKE '#sql%');
--#
-- source: suite/innodb/t/bulk_create_index_online.test:48
DELETE FROM mysql.tables WHERE name LIKE '#sql%';
--#
-- source: suite/innodb/t/bulk_create_index_online.test:49
SET SESSION debug= "-d,skip_dd_table_access_check";
--#
-- source: suite/innodb/t/cascade_lock_wait.test:3
create table t1 (f1 int primary key) engine=innodb;
--#
-- source: suite/innodb/t/cascade_lock_wait.test:4
create table t2 (f1 int primary key,
    constraint c1 foreign key (f1) references t1(f1)
    on update cascade
    on delete cascade) engine=innodb;
--#
-- source: suite/innodb/t/cascade_lock_wait.test:8
create table t3 (f1 int primary key,
    constraint c2 foreign key (f1) references t1(f1)
    on update cascade
    on delete cascade) engine=innodb;
--#
-- source: suite/innodb/t/cascade_lock_wait.test:22
insert into t2 values (3);
--#
-- source: suite/innodb/t/cascade_lock_wait.test:25
insert into t3 values (2);
--#
-- source: suite/innodb/t/cascade_lock_wait.test:26
insert into t3 values (3);
--#
-- source: suite/innodb/t/cascade_lock_wait.test:28
select f1 from t1;
--#
-- source: suite/innodb/t/cascade_lock_wait.test:29
select f1 from t2;
--#
-- source: suite/innodb/t/cascade_lock_wait.test:30
select f1 from t3;
--#
-- source: suite/innodb/t/cascade_lock_wait.test:32
SET DEBUG='+d,dml_cascade_only_once';
--#
-- source: suite/innodb/t/cascade_lock_wait.test:33
SET DEBUG='+d,row_upd_cascade_lock_wait_err';
--#
-- source: suite/innodb/t/cascade_lock_wait.test:34
update t1 set f1 = 100 where f1 = 2;
--#
-- source: suite/innodb/t/case_insensitive_fs.test:30
SHOW VARIABLES LIKE 'lower_case_file_system';
--#
-- source: suite/innodb/t/cats-autoinc.test:47
SHOW VARIABLES LIKE 'innodb_autoinc_lock_mode';
--#
-- source: suite/innodb/t/cats-autoinc.test:51
CREATE TABLE t1 (
    id INT PRIMARY KEY AUTO_INCREMENT,
    val INT
  ) Engine=InnoDB;
--#
-- source: suite/innodb/t/cats-autoinc.test:56
CREATE TABLE t2 (
    id INT PRIMARY KEY
  ) Engine=InnoDB;
--#
-- source: suite/innodb/t/cats-autoinc.test:60
INSERT INTO t1 (id, val) VALUES (1,1);
--#
-- source: suite/innodb/t/cats-autoinc.test:61
INSERT INTO t2 (id) VALUES (1),(2),(3);
--#
-- source: suite/innodb/t/cats-autoinc.test:64
SET @innodb_lock_wait_timeout_saved = @@global.innodb_lock_wait_timeout;
--#
-- source: suite/innodb/t/cats-autoinc.test:77
SELECT * FROM t2 WHERE id=2 FOR UPDATE;
--#
-- source: suite/innodb/t/cats-autoinc.test:81
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL C4_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:87
SET DEBUG_SYNC = 'now WAIT_FOR C4_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:88
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL C1_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:93
SET DEBUG_SYNC = 'now WAIT_FOR C1_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:94
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL C2_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:99
SET DEBUG_SYNC = 'now WAIT_FOR C2_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:165
CREATE TABLE t3 (
    id INT PRIMARY KEY,
    val INT
  ) Engine=InnoDB;
--#
-- source: suite/innodb/t/cats-autoinc.test:172
INSERT INTO t3 (id, val) VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6);
--#
-- source: suite/innodb/t/cats-autoinc.test:191
SELECT * FROM t2 WHERE id=3 FOR UPDATE;
--#
-- source: suite/innodb/t/cats-autoinc.test:195
UPDATE t3 SET val = 13;
--#
-- source: suite/innodb/t/cats-autoinc.test:202
SET DEBUG_SYNC = 'lock_wait_will_wait SIGNAL C3_will_wait';
--#
-- source: suite/innodb/t/cats-autoinc.test:207
SET DEBUG_SYNC = 'now WAIT_FOR C3_will_wait';
--#
-- source: suite/innodb/t/check_ibd_filesize_16k.test:42
CREATE TABLE t2 (a INT PRIMARY KEY, b BLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/check_ibd_filesize_16k.test:71
CREATE TABLE t3 (a INT PRIMARY KEY, b BLOB)
       ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/check_sector_size.test:6
call mtr.add_suppression("\\[Error\\] .*MY-\\d+.* Can't generate new master key for tablespace encryption, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/check_sector_size.test:7
call mtr.add_suppression("\\[Error\\] .*MY-\\d+.* Encryption can't find master key, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/check_sector_size.test:8
CALL mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Failed to set O_DIRECT on file.*");
--#
-- source: suite/innodb/t/check_sector_size.test:11
CALL mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to set DIRECTIO_ON on file.*");
--#
-- source: suite/innodb/t/check_sector_size.test:12
CALL mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to create check sector file*");
--#
-- source: suite/innodb/t/check_sector_size.test:17
SHOW VARIABLES LIKE 'innodb_flush_method';
--#
-- source: suite/innodb/t/check_sector_size.test:22
CREATE TABLE t1(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/check_sector_size.test:29
SELECT * FROM t1 LIMIT 10;
--#
-- source: suite/innodb/t/check_table_debug.test:13
call mtr.add_suppression("Minimum record flag is wrongly set to rec on page .* at level .* for index 'GEN_CLUST_INDEX' of table 'test/t1'.");
--#
-- source: suite/innodb/t/check_table_debug.test:14
call mtr.add_suppression("Minimum record flag is not set to first rec on page .* at level .* for index 'GEN_CLUST_INDEX' of table 'test/t1'.");
--#
-- source: suite/innodb/t/check_table_debug.test:15
call mtr.add_suppression("Apparent corruption in space .* page .* index `GEN_CLUST_INDEX`");
--#
-- source: suite/innodb/t/check_table_debug.test:16
call mtr.add_suppression("In page .* of index `GEN_CLUST_INDEX` of table");
--#
-- source: suite/innodb/t/check_table_debug.test:21
CREATE TABLE t1(c1 CHAR(10), c2 CHAR(10));
--#
-- source: suite/innodb/t/check_table_debug.test:24
SET @old_innodb_limit_optimistic_insert_debug = @@innodb_limit_optimistic_insert_debug;
--#
-- source: suite/innodb/t/check_table_debug.test:29
insert into t1 values ("r1c1", "r1c2");
--#
-- source: suite/innodb/t/check_table_debug.test:30
insert into t1 values ("r2c1", "r2c2");
--#
-- source: suite/innodb/t/check_table_debug.test:31
insert into t1 values ("r3c1", "r3c2");
--#
-- source: suite/innodb/t/check_table_debug.test:32
insert into t1 values ("r4c1", "r4c2");
--#
-- source: suite/innodb/t/check_table_debug.test:33
insert into t1 values ("r5c1", "r5c2");
--#
-- source: suite/innodb/t/check_table_debug.test:34
insert into t1 values ("r6c1", "r6c2");
--#
-- source: suite/innodb/t/check_table_debug.test:41
SET SESSION debug="+d,check_table_set_wrong_min_bit";
--#
-- source: suite/innodb/t/check_table_debug.test:51
SET SESSION debug="-d,check_table_set_wrong_min_bit";
--#
-- source: suite/innodb/t/check_table_debug.test:57
SET SESSION debug="+d,check_table_reset_correct_min_bit";
--#
-- source: suite/innodb/t/check_table_debug.test:67
SET SESSION debug="-d,check_table_reset_correct_min_bit";
--#
-- source: suite/innodb/t/checkpoint_too_soon.test:18
CREATE TABLE t (
  id INT PRIMARY KEY,
  val INT NOT NULL DEFAULT 0,
  pad1 CHAR(250) NOT NULL DEFAULT "a",
  pad2 CHAR(250) NOT NULL DEFAULT "a",
  pad3 CHAR(250) NOT NULL DEFAULT "a",
  pad4 CHAR(250) NOT NULL DEFAULT "a"
);
--#
-- source: suite/innodb/t/checkpoint_too_soon.test:26
INSERT INTO t (id) VALUES (1);
--#
-- source: suite/innodb/t/checkpoint_too_soon.test:34
INSERT INTO t (id) SELECT id + (SELECT MAX(id) FROM t) FROM t;
--#
-- source: suite/innodb/t/checkpoint_too_soon.test:37
SELECT COUNT(*) FROM t;
--#
-- source: suite/innodb/t/checkpoint_too_soon.test:40
SELECT (SUM(IF(type='t',cnt,0))/SUM(cnt)) BETWEEN 0.25 AND 0.75 AS is_ratio_ok
FROM (
  SELECT
    IF(SPACE=(SELECT SPACE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME='test/t'),'t','other') AS type,
    COUNT(*) as cnt
  FROM INFORMATION_SCHEMA.INNODB_BUFFER_PAGE
  GROUP BY 1
  ORDER BY 2 DESC
) AS aux;
--#
-- source: suite/innodb/t/checksum.test:8
CREATE TABLE t1 (a INT PRIMARY KEY, b VARBINARY(512)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/checksum.test:9
INSERT INTO t1 VALUES (1, X'666F72636520637263333220a0be0639');
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:36
CREATE TABLE sys_tables SELECT * FROM INFORMATION_SCHEMA.INNODB_TABLES
WHERE NAME LIKE 'test/t%';
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:38
CREATE TABLE sys_indexes SELECT i.* FROM INFORMATION_SCHEMA.INNODB_INDEXES i
INNER JOIN sys_tables st ON i.TABLE_ID=st.TABLE_ID;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:49
CREATE TABLE sys_foreign SELECT i.*
FROM INFORMATION_SCHEMA.INNODB_FOREIGN i
WHERE FOR_NAME LIKE 'test/t%';
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:54
SELECT i.FOR_COL_NAME, i.REF_COL_NAME, i.POS FROM INFORMATION_SCHEMA.INNODB_FOREIGN_COLS i
INNER JOIN sys_foreign sf ON i.ID = sf.ID;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:61
ALTER TABLE t1 ALTER c2 DROP DEFAULT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:75
ALTER TABLE t1 CHANGE c2 c2 INT AFTER c1;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:76
ALTER TABLE t1 CHANGE c1 c1 INT FIRST;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:87
ALTER TABLE t1 CHANGE C2 c3 INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:98
ALTER TABLE t1 CHANGE c3 C INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:136
SELECT st.NAME, i.NAME
FROM sys_tables st INNER JOIN INFORMATION_SCHEMA.INNODB_TABLES i
ON i.TABLE_ID=st.TABLE_ID;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:143
SHOW CREATE TABLE t1c;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:147
ALTER TABLE t3 CHANGE c3
`12345678901234567890123456789012345678901234567890123456789012345` INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:149
ALTER TABLE t3 CHANGE c3
`1234567890123456789012345678901234567890123456789012345678901234` INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:203
ALTER TABLE t3 RENAME TO t2;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:238
ALTER TABLE t1 DROP INDEX c4;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:241
ALTER TABLE t1c DROP FOREIGN KEY c2;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:244
ALTER TABLE t1c DROP FOREIGN KEY t1c2, DROP FOREIGN KEY c2;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:247
ALTER TABLE t1c DROP FOREIGN KEY t1c2, DROP FOREIGN KEY c2, DROP INDEX c2;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:250
ALTER TABLE t1c DROP INDEX c2;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:279
ALTER TABLE t1c DROP INDEX C2, DROP INDEX C3;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:281
ALTER TABLE t1c DROP INDEX C3;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:301
ALTER TABLE t1c DROP FOREIGN KEY t1C3;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:314
ALTER TABLE t1c DROP INDEX c2, DROP FOREIGN KEY t1C2;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:328
ALTER TABLE t1 DROP INDEX c2, CHANGE c3 c2 INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:339
CREATE TABLE t1o LIKE t1;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:344
ALTER TABLE t1 ADD FULLTEXT INDEX (ct),
CHANGE c1 pk INT, ALTER c2 SET DEFAULT 42, RENAME TO tt,
ALGORITHM=INPLACE, LOCK=NONE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:349
ALTER TABLE t1 ADD FULLTEXT INDEX (ct),
CHANGE c1 pk INT, ALTER c2 SET DEFAULT 42, RENAME TO tt,
ALGORITHM=INPLACE, LOCK=SHARED;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:368
ALTER TABLE t1o CHANGE c1 dB_row_Id INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:370
ALTER TABLE t1o CHANGE c1 dB_row_Id INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:372
ALTER TABLE t1o CHANGE c1 DB_TRX_ID INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:374
ALTER TABLE t1o CHANGE c1 db_roll_ptr INT;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:379
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), CHANGE c1 FTS_DOC_ID INT,
ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:383
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), CHANGE c1 FTS_DOC_ID INT,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:386
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), CHANGE c1 FTS_Doc_ID INT,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:389
ALTER TABLE t1o ADD FULLTEXT INDEX(ct),
CHANGE c1 FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:393
CREATE TABLE t1n LIKE t1o;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:395
ALTER TABLE t1n ADD FULLTEXT INDEX(ct);
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:405
ALTER TABLE t1n CHANGE c1 Fts_DOC_ID INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:407
ALTER TABLE t1n CHANGE c1 Fts_DOC_ID INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:409
ALTER TABLE t1n CHANGE FTS_DOC_ID c11 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:428
ALTER TABLE t1n CHANGE c1 c2 INT, CHANGE c2 ct INT, CHANGE ct c1 TEXT,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:439
SHOW CREATE TABLE t1n;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:440
ALTER TABLE t1n CHANGE c2 c1 INT, CHANGE ct c2 INT, CHANGE c1 ct TEXT,
ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:454
ALTER TABLE t1n ADD INDEX(c2), CHANGE c2 c4 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:456
ALTER TABLE t1n ADD INDEX(c2), CHANGE c2 c4 INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:458
ALTER TABLE t1n ADD INDEX(c4), CHANGE c2 c4 INT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:469
ALTER TABLE t1n DROP INDEX c4;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:479
ALTER TABLE t1n CHANGE c4 c1 INT, ADD INDEX(c1), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:480
ALTER TABLE t1n CHANGE c4 c11 INT, ADD INDEX(c11), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:491
DROP TABLE t1n;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:493
ALTER TABLE t1o MODIFY c1 BIGINT UNSIGNED NOT NULL;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:515
ALTER TABLE t1o CHANGE FTS_DOC_ID foo_id BIGINT UNSIGNED NOT NULL,
LOCK=NONE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:519
SELECT sc.pos FROM information_schema.innodb_columns sc
INNER JOIN information_schema.innodb_tables st
ON sc.TABLE_ID=st.TABLE_ID
WHERE st.NAME='test/t1o' AND sc.NAME='FTS_DOC_ID';
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:525
SHOW CREATE TABLE t1o;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:527
ALTER TABLE t1o CHANGE FTS_DOC_ID foo_id BIGINT UNSIGNED NOT NULL,
DROP INDEX ct, LOCK=NONE;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:540
DROP TABLE t1c, t1p, sys_tables, sys_indexes, sys_foreign;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:544
CREATE TABLE sys_tables SELECT * FROM INFORMATION_SCHEMA.INNODB_TABLES
WHERE NAME='test/t1o';
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:548
CREATE TABLE sys_foreign SELECT i.*
FROM INFORMATION_SCHEMA.INNODB_FOREIGN i WHERE FOR_NAME='test/t1o';
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:555
ALTER TABLE t1o ADD UNIQUE INDEX FTS_DOC_ID_INDEX(foo_id);
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:564
ALTER TABLE t1o CHANGE foo_id FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
ADD FULLTEXT INDEX(ct);
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:575
ALTER TABLE t1o CHANGE FTS_DOC_ID foo_id BIGINT UNSIGNED NOT NULL;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:577
DROP TABLE sys_indexes;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:587
DROP TABLE tt, t1o, sys_tables, sys_indexes, sys_foreign;
--#
-- source: suite/innodb/t/choose_tbsp_location-alter.test:600
call mtr.add_suppression("deleting orphaned .ibd file");
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:15
call mtr.add_suppression("Cannot find space id [0-9]+ in the tablespace memory cache");
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:16
call mtr.add_suppression("Cannot rename table 'test/t1' to 'test/t2' since the dictionary cache already contains 'test/t2'.");
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:31
INSERT INTO t1 VALUES (1, "tablespace");
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:39
SET SESSION debug="+d,fil_rename_tablespace_failure_1";
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:44
SET SESSION debug="-d,fil_rename_tablespace_failure_1";
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:45
INSERT INTO t1 VALUES (2, "tablespace");
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:52
SET SESSION debug="+d,fil_rename_tablespace_failure_2";
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:57
SET SESSION debug="-d,fil_rename_tablespace_failure_2";
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:58
INSERT INTO t1 VALUES (3, "tablespace");
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:65
SET SESSION debug="+d,dict_table_rename_in_cache_failure";
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:70
SET SESSION debug="-d,dict_table_rename_in_cache_failure";
--#
-- source: suite/innodb/t/choose_tbsp_location-debug.test:71
INSERT INTO t1 VALUES (4, "tablespace");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:22
DROP TABLE IF EXISTS t5980;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:35
INSERT INTO t5980 VALUES (1, "Create the tablespace");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:36
SELECT * FROM t5980;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:46
SHOW CREATE TABLE t5980;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:52
FLUSH TABLES t5980 FOR EXPORT;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:65
INSERT INTO t5980 VALUES (2,'Remote table has been FLUSHed and UNLOCKed');
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:67
INSERT INTO t5980 VALUES (12,'Transactional record inserted');
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:70
INSERT INTO t5980 VALUES (13,'Rollback this transactional record');
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:72
SELECT COUNT(*) FROM t5980;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:74
ALTER TABLE t5980 DROP PRIMARY KEY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:75
ALTER TABLE t5980 ADD COLUMN c VARCHAR(50) DEFAULT NULL;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:76
INSERT INTO t5980(a,b,c) VALUES (2,'Duplicate value since primary key has been dropped','third column added');
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:95
DROP TABLE t5980;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:106
INSERT INTO t5980 VALUES (1, "Create the tablespace a second time");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:112
ALTER TABLE t5980 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:133
ALTER TABLE t5980 IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:134
CHECK TABLE t5980;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:159
INSERT INTO t5980 VALUES (2,'Inserted record after IMPORT');
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:196
INSERT INTO t5980 VALUES (1, "Create the tablespace a third time");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:333
INSERT INTO t5980 VALUES (2, "Insert this record after IMPORT");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:357
CREATE TABLE t5980a (a int, b text) engine=InnoDB;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:360
CREATE TABLE t5980c (a int, b text) engine=InnoDB;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:364
INSERT INTO t5980a VALUES (1, "Default location, discarded.");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:365
INSERT INTO t5980b VALUES (1, "Remote location, discarded");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:366
INSERT INTO t5980c VALUES (1, "Default location, missing");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:367
INSERT INTO t5980d VALUES (1, "Remote location, missing");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:369
SELECT * FROM t5980a;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:370
SELECT * FROM t5980b;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:371
SELECT * FROM t5980c;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:372
SELECT * FROM t5980d;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:374
SHOW CREATE TABLE t5980a;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:376
SHOW CREATE TABLE t5980b;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:377
SHOW CREATE TABLE t5980c;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:379
SHOW CREATE TABLE t5980d;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:398
FLUSH TABLES t5980a, t5980b FOR EXPORT;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:401
ALTER TABLE t5980a DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:402
ALTER TABLE t5980b DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:442
TRUNCATE TABLE t5980a;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:443
call mtr.add_suppression("Table .* does not exist .* though MySQL .* rename");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:445
TRUNCATE TABLE t5980b;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:447
TRUNCATE TABLE t5980c;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:449
TRUNCATE TABLE t5980d;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:455
RENAME TABLE t5980a TO t5980aa;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:456
RENAME TABLE t5980b TO t5980bb;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:463
RENAME TABLE t5980c TO t5980cc;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:465
RENAME TABLE t5980d TO t5980dd;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:472
SELECT * FROM t5980aa;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:474
SELECT * FROM t5980bb;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:480
SHOW CREATE TABLE t5980aa;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:482
SHOW CREATE TABLE t5980bb;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:496
ALTER TABLE t5980aa ADD PRIMARY KEY(a), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:498
ALTER TABLE t5980bb ADD PRIMARY KEY(a), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:500
ALTER TABLE t5980aa CHANGE a c INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:502
ALTER TABLE t5980bb CHANGE a c INT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:510
ALTER TABLE t5980aa ADD PRIMARY KEY(a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:512
ALTER TABLE t5980bb ADD PRIMARY KEY(a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:514
ALTER TABLE t5980aa RENAME t5980aaa, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:515
ALTER TABLE t5980aaa RENAME t5980aa, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:516
ALTER TABLE t5980bb RENAME t5980bbb, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:517
ALTER TABLE t5980bbb RENAME t5980bb, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:529
ALTER TABLE t5980c ADD PRIMARY KEY(a);
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:531
ALTER TABLE t5980d ADD PRIMARY KEY(a);
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:562
INSERT INTO t5980aa VALUES (1, "Inserted into Discarded Local tablespace after ALTER ADD PRIMARY KEY, ALGORITHM=INPLACE");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:564
INSERT INTO t5980bb VALUES (1, "Inserted into Discarded Local tablespace after ALTER ADD PRIMARY KEY, ALGORITHM=INPLACE");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:571
RENAME TABLE t5980aa TO t5980a;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:572
RENAME TABLE t5980bb TO t5980b;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:603
ALTER TABLE t5980a ROW_FORMAT=REDUNDANT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:605
ALTER TABLE t5980b ROW_FORMAT=REDUNDANT, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:613
ALTER TABLE t5980a ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE, LOCK=NONE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:615
ALTER TABLE t5980b ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE, LOCK=NONE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:622
INSERT INTO t5980a VALUES (1, "Inserted into discarded local tablespace after ALTER ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:624
INSERT INTO t5980b VALUES (1, "Inserted into discarded local tablespace after ALTER ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:650
ALTER TABLE t5980a ADD COLUMN c CHAR(20), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:652
ALTER TABLE t5980b ADD COLUMN c CHAR(20), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:660
ALTER TABLE t5980a ADD COLUMN c CHAR(20), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:662
ALTER TABLE t5980b ADD COLUMN c CHAR(20), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:669
DELETE FROM t5980a;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:671
UPDATE t5980a SET b="Tablespace is DISCARDED";
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:685
DROP TABLE t5980a;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:686
DROP TABLE t5980b;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:687
DROP TABLE t5980c;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:688
DROP TABLE t5980d;
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:709
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot delete tablespace .+ because it is not found in the tablespace memory cache");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:712
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to find tablespace for table .* in the cache. Attempting to load the tablespace with space id");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:714
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* In file .*, tablespace id and flags are .*, but in the InnoDB data dictionary they are");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:716
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Table .* does not have an \.ibd file in the database directory.");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:717
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Table .* does not exist in the InnoDB internal data dictionary though MySQL is trying to rename the table");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:719
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table .* doesn't have a corresponding tablespace, it was discarded.");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:720
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Trying to import a tablespace, but could not open the tablespace file");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:721
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot calculate statistics for table .* because the \.ibd file is missing");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:722
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot delete tablespace .+ in DISCARD TABLESPACE. Tablespace not found");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:724
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace for table .* is set as discarded");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:725
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Unable to open tablespace .* \\(flags=.*, filename=");
--#
-- source: suite/innodb/t/choose_tbsp_location-discard.test:726
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Trying to access missing tablespace .*");
--#
-- source: suite/innodb/t/cmp_per_index.test:10
SET @saved_innodb_strict_mode=@@SESSION.innodb_strict_mode;
--#
-- source: suite/innodb/t/cmp_per_index.test:11
SET SESSION innodb_strict_mode=OFF;
--#
-- source: suite/innodb/t/cmp_per_index.test:14
CREATE TABLE t1(
c0 INT(1),
c1 INT(1),
c2 INT(4),
c3 DATE,
c4 TIME,
c5 SET('test1','test2','test3'),
c6 TIME,
c7 TEXT,
c8 DECIMAL(0,0),
c9 SET('test1','test2','test3'),
c10 FLOAT,
c11 DOUBLE,
c12 ENUM('test1','test2','test3'),
c13 BLOB,
c14 YEAR,
c15 SET('test1','test2','test3'),
c16 DECIMAL(0,0),
c17 DECIMAL(0,0),
c18 BLOB,
c19 DATE,
c20 DOUBLE,
c21 DECIMAL(0,0),
c22 DATE,
c23 DECIMAL(0,0),
c24 DECIMAL(0,0),
c25 TEXT,
c26 BLOB,
c27 TIME,
c28 BLOB,
c29 ENUM('test1','test2','test3'),
c30 INT(6),
c31 DOUBLE,
c32 FLOAT,
c33 char(175),
c34 TEXT,
c35 TEXT,
c36 BLOB,
c37 BLOB,
c38 TEXT,
c39 BLOB,
c40 TIMESTAMP,
c41 DOUBLE,
c42 INT(6),
c43 BLOB,
c44 VARCHAR(80),
c45 TEXT,
c46 DECIMAL(0,0),
c47 INT(20),
c48 DATE,
c49 BLOB,
c50 DATE,
c51 INT(1),
c52 INT(9),
c53 FLOAT,
c54 BLOB,
c55 TEXT,
c56 INT(6),
c57 ENUM('test1','test2','test3'),
c58 DATE,
c59 TEXT,
c60 VARCHAR(232),
c61 DECIMAL(0,0),
c62 YEAR,
c63 INT(6),
c64 TIMESTAMP DEFAULT '0000-00-00 00:00:00',
c65 BLOB,
c66 BLOB,
c67 INT(11),
c68 TEXT,
c69 ENUM('test1','test2','test3'),
c70 INT(11),
c71 TIME,
c72 TIMESTAMP DEFAULT '0000-00-00 00:00:00',
c73 TIMESTAMP DEFAULT '0000-00-00 00:00:00',
c74 VARCHAR(170),
c75 SET('test1','test2','test3'),
c76 BLOB,
c77 INT(20),
c78 DECIMAL(0,0),
c79 DATE,
c80 YEAR,
c81 DECIMAL(0,0),
c82 BLOB,
c83 TEXT,
c84 char(83),
c85 DECIMAL(0,0),
c86 FLOAT,
c87 INT(11),
c88 VARCHAR(145),
c89 DATE,
c90 DECIMAL(0,0),
c91 DECIMAL(0,0),
c92 BLOB,
c93 TIME,
KEY idx0 (c69,c90,c8),
KEY idx1 (c60),
KEY idx2 (c60,c70,c74),
KEY idx3 (c22,c32,c72,c30),
KEY idx4 (c29),
KEY idx5 (c19,c45(143)),
KEY idx6 (c46,c48,c5,c39(118)),
KEY idx7 (c48,c61),
KEY idx8 (c93),
KEY idx9 (c31),
KEY idx10 (c30,c21),
KEY idx11 (c67),
KEY idx12 (c44,c6,c8,c38(226)),
KEY idx13 (c71,c41,c15,c49(88)),
KEY idx14 (c78),
KEY idx15 (c63,c67,c64),
KEY idx16 (c17,c86),
KEY idx17 (c77,c56,c10,c55(24)),
KEY idx18 (c62),
KEY idx19 (c31,c57,c56,c53),
KEY idx20 (c46),
KEY idx21 (c83(54)),
KEY idx22 (c51,c7(120)),
KEY idx23 (c7(163),c31,c71,c14))
ENGINE=InnoDB DEFAULT CHARSET=latin1
ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb/t/cmp_per_index.test:137
SET @@session.max_heap_table_size=16384;
--#
-- source: suite/innodb/t/cmp_per_index.test:138
SELECT @@session.max_heap_table_size;
--#
-- source: suite/innodb/t/cmp_per_index.test:140
SELECT database_name,table_name,index_name,compress_ops,compress_ops_ok,
uncompress_ops FROM information_schema.innodb_cmp_per_index;
--#
-- source: suite/innodb/t/cmp_per_index.test:145
SET SESSION innodb_strict_mode=@saved_innodb_strict_mode;
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:20
CREATE TABLE `t1` (
    `a` tinyint(4) NOT NULL,
    `b` tinyint(4) NOT NULL,
    PRIMARY KEY (`b`),
    UNIQUE KEY `a` (`a`)
    ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:26
INSERT INTO t1 VALUES
        ( 0, 0 ),
        ( 1, 1 ),
        ( 2, 2 ),
        ( 3, 3 ),
        ( 4, 4 );
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:37
DELETE FROM t1 WHERE a=2 AND b=2;
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:50
INSERT INTO t1 VALUES (0,5);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:64
INSERT INTO t1 VALUES (2,5);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:68
INSERT INTO t1 VALUES (5,2);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:77
INSERT INTO t1 VALUES (2,0);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:82
INSERT INTO t1 VALUES (0,2);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:87
REPLACE INTO t1 VALUES (5,5);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:91
REPLACE INTO t1 VALUES (0,5);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:95
REPLACE INTO t1 VALUES (5,0);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:99
REPLACE INTO t1 VALUES (0,0);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:103
REPLACE INTO t1 VALUES (2,5);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:107
REPLACE INTO t1 VALUES (5,2);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:111
REPLACE INTO t1 VALUES (2,2);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:115
REPLACE INTO t1 VALUES (2,0);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:119
REPLACE INTO t1 VALUES (0,2);
--#
-- source: suite/innodb/t/constraint_check_locks_in_read_committed.test:123
SELECT index_name,lock_type,lock_mode,lock_status,lock_data
    FROM performance_schema.data_locks
    WHERE object_schema='test' AND object_name = 't1';
--#
-- source: suite/innodb/t/crc32_endianness.test:13
CREATE TABLE crc32_big_endian (a VARCHAR(16)) ENGINE=INNODB charset latin1
ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/crc32_endianness.test:15
CREATE TABLE crc32_little_endian (a VARCHAR(16)) ENGINE=INNODB charset latin1
ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/crc32_endianness.test:18
ALTER TABLE crc32_big_endian DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/crc32_endianness.test:19
ALTER TABLE crc32_little_endian DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/crc32_endianness.test:30
ALTER TABLE crc32_big_endian IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/crc32_endianness.test:31
ALTER TABLE crc32_little_endian IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/crc32_endianness.test:33
SELECT * FROM crc32_big_endian;
--#
-- source: suite/innodb/t/crc32_endianness.test:34
SELECT * FROM crc32_little_endian;
--#
-- source: suite/innodb/t/crc32_endianness.test:36
DROP TABLE crc32_big_endian;
--#
-- source: suite/innodb/t/crc32_endianness.test:37
DROP TABLE crc32_little_endian;
--#
-- source: suite/innodb/t/create-index.test:9
create table t1 (f1 binary(5)) engine=innodb;
--#
-- source: suite/innodb/t/create-index.test:10
insert into t1 values ('w'), ('w');
--#
-- source: suite/innodb/t/create-index.test:12
create unique index index_t1 on t1(f1(4));
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_1.test:28
select @@global.innodb_change_buffering;
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_1.test:29
create temporary table t1
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc)) engine = innodb;
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_1.test:32
create index idx on t1(keyc, c1(20));
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:32
call mtr.add_suppression("No space left on device");
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:33
call mtr.add_suppression("table.+ full");
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:34
call mtr.add_suppression("Cannot create file");
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:38
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* table .* does not exist "
			 "in the InnoDB internal");
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:43
set session debug="+d,ib_ddl_crash_during_tablespace_alloc";
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:45
create temporary table t1
	(a int, b int, primary key(a), index(b)) engine = innodb;
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:51
insert into t1 values (10, 11);
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:56
set session debug="+d,ib_create_table_fail_at_create_index";
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:62
set session debug="-d,ib_create_table_fail_at_create_index";
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:75
drop table if exists parent,child;
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:77
create temporary table parent ( i int primary key ) engine = innodb;
--#
-- source: suite/innodb/t/create_drop_temp_table_perf_debug.test:79
create table child ( j int references parent(i)) engine = innodb;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:8
CREATE TABLE t1 (
  auditid VARCHAR(45) NOT NULL,
  ip VARCHAR(39) NOT NULL DEFAULT '',
  PRIMARY KEY (auditid)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:15
INSERT INTO t1 VALUES
('abcdefghi', '1.1.1.1'),
('fghi', '192.168.1.1'),
('jklmnop', '2.2.2.2'),
('qrstu', '255.255.255.255'),
('uvwxyzabcde', '2001:db8::1');
--#
-- source: suite/innodb/t/create_index_excess_memory.test:23
CREATE FUNCTION get_my_std_memory_usage() RETURNS INT READS SQL DATA
RETURN (
  SELECT SUM_NUMBER_OF_BYTES_ALLOC
  FROM performance_schema.memory_summary_global_by_event_name
  WHERE EVENT_NAME = 'memory/innodb/std'
);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:36
SET innodb_ddl_buffer_size = (4*1024*1024);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:39
SET @before_memory = get_my_std_memory_usage();
--#
-- source: suite/innodb/t/create_index_excess_memory.test:42
CREATE INDEX i1 ON t1(ip);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:45
SET @after_memory = get_my_std_memory_usage();
--#
-- source: suite/innodb/t/create_index_excess_memory.test:48
SET @memory_diff = @after_memory - @before_memory;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:59
SET innodb_ddl_buffer_size = (8*1024*1024);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:82
SET innodb_ddl_buffer_size = (16*1024*1024);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:105
SET innodb_ddl_buffer_size = (32*1024*1024);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:128
SET innodb_ddl_buffer_size = (64*1024*1024);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:151
SET innodb_ddl_buffer_size = (128*1024*1024);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:175
SET innodb_ddl_buffer_size = 65536;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:176
SET innodb_parallel_read_threads = 256;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:200
SET innodb_ddl_buffer_size = 4294967295;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:201
SET innodb_parallel_read_threads = 1;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:228
SET innodb_parallel_read_threads = default;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:231
SET DEBUG = '+d, ddl_buf_add_two';
--#
-- source: suite/innodb/t/create_index_excess_memory.test:234
CREATE FULLTEXT INDEX i2 ON t1(ip);
--#
-- source: suite/innodb/t/create_index_excess_memory.test:235
SET DEBUG = '-d, ddl_buf_add_two';
--#
-- source: suite/innodb/t/create_index_excess_memory.test:239
DROP INDEX i2 ON t1;
--#
-- source: suite/innodb/t/create_index_excess_memory.test:244
DROP FUNCTION get_my_std_memory_usage;
--#
-- source: suite/innodb/t/create_index_with_disable_sort_file_cache.test:9
CREATE TABLE test (
  num INTEGER,
  content varchar(255)
) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/create_index_with_disable_sort_file_cache.test:15
INSERT INTO test (num, content) VALUES
 (1, 'What would I do without your snarky comments?');
--#
-- source: suite/innodb/t/create_index_with_disable_sort_file_cache.test:20
ALTER TABLE test ADD INDEX idx_num(num);
--#
-- source: suite/innodb/t/create_index_with_disable_sort_file_cache.test:21
ALTER TABLE test ADD FULLTEXT INDEX idx_content(content);
--#
-- source: suite/innodb/t/create_index_with_disable_sort_file_cache.test:23
SELECT * FROM test WHERE num = 1;
--#
-- source: suite/innodb/t/create_table.test:8
create temporary table t (i int) COMPRESSION = "ZLIB" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/create_table.test:12
create table t1(i INT) COMPRESSION="ZLIB" ENGINE=InnoDB TABLESPACE=innodb_system;
--#
-- source: suite/innodb/t/create_table.test:15
SET DEBUG ='+d, simulate_max_char_col';
--#
-- source: suite/innodb/t/create_table.test:17
create table t1(f1 varchar(1000))engine=innodb;
--#
-- source: suite/innodb/t/create_table.test:18
SET DEBUG ='-d, simulate_max_char_col';
--#
-- source: suite/innodb/t/create_table.test:27
SET innodb_strict_mode = ON;
--#
-- source: suite/innodb/t/create_table.test:29
CREATE TEMPORARY TABLE t1(c1 int) TABLESPACE innodb_file_per_table;
--#
-- source: suite/innodb/t/create_table.test:48
CREATE TABLE fts_0000000000000424_config (id int);
--#
-- source: suite/innodb/t/create_table.test:52
SET innodb_strict_mode = default;
--#
-- source: suite/innodb/t/create_table.test:59
SET @orig_fsync_threshold = @@global.innodb_fsync_threshold;
--#
-- source: suite/innodb/t/create_table.test:61
set debug = '+d,flush_after_reaching_threshold';
--#
-- source: suite/innodb/t/create_table.test:72
set debug = '-d,flush_after_reaching_threshold';
--#
-- source: suite/innodb/t/create_table_select.test:7
CREATE TABLE t0(a INT PRIMARY KEY);
--#
-- source: suite/innodb/t/create_table_select.test:8
CREATE VIEW v0 AS SELECT a FROM t0;
--#
-- source: suite/innodb/t/create_table_select.test:12
DROP VIEW v0;
--#
-- source: suite/innodb/t/create_table_select.test:15
CREATE TABLE t0(a INT, b INT);
--#
-- source: suite/innodb/t/create_table_select.test:16
INSERT INTO t0 VALUES (1,1), (1,2), (2,2);
--#
-- source: suite/innodb/t/create_table_select.test:19
CREATE VIEW v0 AS SELECT b FROM t1;
--#
-- source: suite/innodb/t/create_table_select.test:79
(1,10), (2,20), (3,30), (4,40), (5,50), (6,60), (8,80), (10,100);
--#
-- source: suite/innodb/t/create_table_select.test:83
CREATE TABLE tt (i INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/create_table_select.test:84
CREATE TRIGGER t2_bi BEFORE INSERT ON t2
            FOR EACH ROW
                INSERT INTO tt SELECT a as i FROM t2 WHERE a=10000;
--#
-- source: suite/innodb/t/create_table_select.test:108
DROP TRIGGER t2_bi;
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:9
CREATE TABLE fts_0000000000000424_being_deleted (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:13
CREATE TABLE fts_0000000000000424_being_deleted_cache (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:21
CREATE TABLE fts_0000000000000424_deleted (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:25
CREATE TABLE fts_0000000000000424_deleted_cache (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:30
CREATE TABLE FTS_0000000000000424_BEING_DELETED (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:35
CREATE TABLE FTS_0000000000000424_BEING_DELETED_CACHE (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:40
CREATE TABLE FTS_0000000000000424_CONFIG (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:45
CREATE TABLE FTS_0000000000000424_DELETED_CACHE (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:50
CREATE TABLE FTS_0000000000000424_ADDED (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:55
CREATE TABLE FTS_0000000000000424_STOPWORDS (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:59
CREATE TABLE fts_0000000000000424_0000000000000584_index_1 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:63
CREATE TABLE fts_0000000000000424_0000000000000584_index_2 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:67
CREATE TABLE fts_0000000000000424_0000000000000584_index_3 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:71
CREATE TABLE fts_0000000000000424_0000000000000584_index_4 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:75
CREATE TABLE fts_0000000000000424_0000000000000584_index_5 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:79
CREATE TABLE fts_0000000000000424_0000000000000584_index_6 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:83
CREATE TABLE fts_0000000000000424_0000000000000584_doc_id (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:88
CREATE TABLE FTS_0000000000000424_0000000000000584_INDEX_1 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:93
CREATE TABLE FTS_0000000000000424_0000000000000584_INDEX_2 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:98
CREATE TABLE FTS_0000000000000424_0000000000000584_INDEX_3 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:103
CREATE TABLE FTS_0000000000000424_0000000000000584_INDEX_4 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:108
CREATE TABLE FTS_0000000000000424_0000000000000584_INDEX_5 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:113
CREATE TABLE FTS_0000000000000424_0000000000000584_INDEX_6 (id int);
--#
-- source: suite/innodb/t/create_table_similar_to_fts.test:118
CREATE TABLE FTS_0000000000000424_0000000000000584_DOC_ID (id int);
--#
-- source: suite/innodb/t/create_table_sys_tablespace_extend.test:26
SELECT @@GLOBAL.innodb_redo_log_capacity;
--#
-- source: suite/innodb/t/create_table_sys_tablespace_extend.test:27
SELECT @@GLOBAL.innodb_data_file_path;
--#
-- source: suite/innodb/t/create_table_sys_tablespace_extend.test:36
CREATE TABLE t1 (id INT NOT NULL AUTO_INCREMENT, name VARCHAR(50),
  PRIMARY KEY (`id`)) TABLESPACE=innodb_system;
--#
-- source: suite/innodb/t/create_table_sys_tablespace_extend.test:38
INSERT INTO t1 VALUES(0, REPEAT('a', 50));
--#
-- source: suite/innodb/t/create_table_sys_tablespace_extend.test:47
INSERT INTO t1(name) SELECT name FROM t1;
--#
-- source: suite/innodb/t/create_table_sys_tablespace_extend.test:63
SELECT * FROM t1 ORDER BY id LIMIT 1;
--#
-- source: suite/innodb/t/create_tablespace.test:11
SET DEFAULT_STORAGE_ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:17
SHOW VARIABLES LIKE 'innodb_directories';
--#
-- source: suite/innodb/t/create_tablespace.test:21
SHOW VARIABLES LIKE 'innodb_strict_mode';
--#
-- source: suite/innodb/t/create_tablespace.test:26
SHOW VARIABLES LIKE 'innodb_file_per_table';
--#
-- source: suite/innodb/t/create_tablespace.test:32
CREATE TABLESPACE;
--#
-- source: suite/innodb/t/create_tablespace.test:51
CREATE TABLESPACE 's_bad' ADD DATAFILE 's_bad.ibd';
--#
-- source: suite/innodb/t/create_tablespace.test:53
CREATE TABLESPACE "s_bad" ADD DATAFILE 's_bad.ibd';
--#
-- source: suite/innodb/t/create_tablespace.test:57
CREATE TABLESPACE s@bad ADD DATAFILE 's_bad.ibd';
--#
-- source: suite/innodb/t/create_tablespace.test:59
CREATE TABLESPACE s-bad ADD DATAFILE 's_bad.ibd';
--#
-- source: suite/innodb/t/create_tablespace.test:61
CREATE TABLESPACE test/s_bad ADD DATAFILE 's_bad.ibd';
--#
-- source: suite/innodb/t/create_tablespace.test:88
DROP TABLESPACE 's_bad';
--#
-- source: suite/innodb/t/create_tablespace.test:90
DROP TABLESPACE "s_bad";
--#
-- source: suite/innodb/t/create_tablespace.test:98
DROP TABLESPACE s
--error ER_PARSE_ERROR
DROP TABLESPACE s@bad;
--#
-- source: suite/innodb/t/create_tablespace.test:102
DROP TABLESPACE s-bad;
--#
-- source: suite/innodb/t/create_tablespace.test:119
CREATE TABLE `t !@#$%^&*()_+-={}[]|\?<>,.` (a int, b text) TABLESPACE `s_ !@#$%^&*()_+-={}[]|\?<>,. `;
--#
-- source: suite/innodb/t/create_tablespace.test:120
INSERT INTO `t !@#$%^&*()_+-={}[]|\?<>,.` VALUES(1,'one');
--#
-- source: suite/innodb/t/create_tablespace.test:121
SHOW CREATE TABLE `t !@#$%^&*()_+-={}[]|\?<>,.`;
--#
-- source: suite/innodb/t/create_tablespace.test:122
CREATE TABLE `t !@#$%^&*()_+-={}[]|\?<>,.2` (
  `a` int(11) DEFAULT NULL,
  `b` text
) /*!50100 TABLESPACE `s_ !@#$%^&*()_+-={}[]|\?<>,. ` */ ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/create_tablespace.test:127
DROP TABLE `t !@#$%^&*()_+-={}[]|\?<>,.2`;
--#
-- source: suite/innodb/t/create_tablespace.test:130
CREATE TABLE `#sql_1` (a int, b text) TABLESPACE `#sql_1`;
--#
-- source: suite/innodb/t/create_tablespace.test:131
INSERT INTO `#sql_1` VALUES(1,'one');
--#
-- source: suite/innodb/t/create_tablespace.test:132
SHOW CREATE TABLE `#sql_1`;
--#
-- source: suite/innodb/t/create_tablespace.test:136
SHOW CREATE TABLE `t_utf8_1`;
--#
-- source: suite/innodb/t/create_tablespace.test:140
SHOW CREATE TABLE `t_utf8_2`;
--#
-- source: suite/innodb/t/create_tablespace.test:149
SHOW CREATE TABLE `t_utf8_3`;
--#
-- source: suite/innodb/t/create_tablespace.test:156
CHECK TABLE `t !@#$%^&*()_+-={}[]|\?<>,.`;
--#
-- source: suite/innodb/t/create_tablespace.test:157
DROP TABLE `t !@#$%^&*()_+-={}[]|\?<>,.`;
--#
-- source: suite/innodb/t/create_tablespace.test:159
CHECK TABLE `#sql_1`;
--#
-- source: suite/innodb/t/create_tablespace.test:160
DROP TABLE `#sql_1`;
--#
-- source: suite/innodb/t/create_tablespace.test:162
DROP TABLE `t_utf8_1`;
--#
-- source: suite/innodb/t/create_tablespace.test:164
DROP TABLE `t_utf8_2` ;
--#
-- source: suite/innodb/t/create_tablespace.test:166
DROP TABLE `t_utf8_3`;
--#
-- source: suite/innodb/t/create_tablespace.test:323
CREATE TABLE t_single (a int, b text);
--#
-- source: suite/innodb/t/create_tablespace.test:328
CREATE TABLE t_general (a int, b text) TABLESPACE test/t_single engine=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:330
CREATE TABLE t_general (a int, b text) TABLESPACE `test/t_single` engine=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:333
CREATE TABLE t_general (a int, b text) TABLESPACE `S_Def` engine=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:336
CREATE TABLE t_general (a int, b text) TABLESPACE `S_DEF` engine=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:349
DROP TABLE t_single;
--#
-- source: suite/innodb/t/create_tablespace.test:357
CREATE TABLESPACE s_red ADD DATAFILE 's_red.ibd' ROW_FORMAT=redundant;
--#
-- source: suite/innodb/t/create_tablespace.test:362
CREATE TABLE t_def_in_def (a int, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:363
CREATE TABLE t_red_in_def (a int, b text) ROW_FORMAT=Redundant TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:367
CREATE TABLE t_dyn_in_def (a int, b text) ROW_FORMAT=Dynamic TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:370
INSERT INTO t_def_in_def VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace.test:371
INSERT INTO t_red_in_def VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace.test:372
INSERT INTO t_dyn_in_def VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace.test:391
CHECK TABLE t_dyn_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:392
CHECK TABLE t_red_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:394
DROP TABLE t_dyn_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:395
DROP TABLE t_red_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:401
CREATE TABLE test/t_def_in_def (a int, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:403
CREATE TABLE `test/t_def_in_def` (a int, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:416
CREATE TEMPORARY TABLESPACE s_temp ADD DATAFILE 's_temp.ibd';
--#
-- source: suite/innodb/t/create_tablespace.test:423
CREATE TEMPORARY TABLE t_temp_red (a int, b text) ROW_FORMAT=redundant TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:430
CREATE TEMPORARY TABLE t_temp_zip (a int, b text) ROW_FORMAT=compressed TABLESPACE=`innodb_temporary`;
--#
-- source: suite/innodb/t/create_tablespace.test:437
CREATE TABLE s_single (a int, b text) ROW_FORMAT=dynamic;
--#
-- source: suite/innodb/t/create_tablespace.test:439
CREATE TABLE t_second (a int, b text) TABLESPACE s_single;
--#
-- source: suite/innodb/t/create_tablespace.test:442
CREATE TABLE t_second (a int, b text) TABLESPACE=`test/s_single`;
--#
-- source: suite/innodb/t/create_tablespace.test:445
DROP TABLE s_single;
--#
-- source: suite/innodb/t/create_tablespace.test:475
ALTER TABLE t4 ROW_FORMAT=dynamic, algorithm=copy;
--#
-- source: suite/innodb/t/create_tablespace.test:483
CREATE TABLE t4 (a int, b text) TABLESPACE=innodb_file_per_table DATA DIRECTORY='';
--#
-- source: suite/innodb/t/create_tablespace.test:493
CREATE TABLE t4 (a int, b text) TABLESPACE=innodb_file_per_table DATA DIRECTORY='.';
--#
-- source: suite/innodb/t/create_tablespace.test:496
CREATE TABLE t4 (a int, b text) TABLESPACE=innodb_file_per_table DATA DIRECTORY='test';
--#
-- source: suite/innodb/t/create_tablespace.test:501
DROP TABLE t_def_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:502
DROP TABLE `test/t_def_in_def`;
--#
-- source: suite/innodb/t/create_tablespace.test:507
CREATE TABLE t_red_in_system (a int, b text) TABLESPACE=`innodb_system` ROW_FORMAT=redundant;
--#
-- source: suite/innodb/t/create_tablespace.test:508
CREATE TABLE t_com_in_system (a int, b text) TABLESPACE=`innodb_system` ROW_FORMAT=compact;
--#
-- source: suite/innodb/t/create_tablespace.test:509
CREATE TABLE t_dyn_in_system (a int, b text) TABLESPACE=`innodb_system` ROW_FORMAT=dynamic;
--#
-- source: suite/innodb/t/create_tablespace.test:511
CREATE TABLE t_zip_in_system (a int, b text) TABLESPACE=`innodb_system` ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/create_tablespace.test:516
CHECK TABLE t_red_in_system;
--#
-- source: suite/innodb/t/create_tablespace.test:517
CHECK TABLE t_com_in_system;
--#
-- source: suite/innodb/t/create_tablespace.test:518
CHECK TABLE t_dyn_in_system;
--#
-- source: suite/innodb/t/create_tablespace.test:519
DROP TABLE t_red_in_system;
--#
-- source: suite/innodb/t/create_tablespace.test:520
DROP TABLE t_com_in_system;
--#
-- source: suite/innodb/t/create_tablespace.test:521
DROP TABLE t_dyn_in_system;
--#
-- source: suite/innodb/t/create_tablespace.test:526
CREATE TABLE t_red_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=redundant;
--#
-- source: suite/innodb/t/create_tablespace.test:527
CREATE TABLE t_com_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=compact;
--#
-- source: suite/innodb/t/create_tablespace.test:528
CREATE TABLE t_dyn_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=dynamic;
--#
-- source: suite/innodb/t/create_tablespace.test:537
SHOW CREATE TABLE t_red_as_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:538
SHOW CREATE TABLE t_com_as_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:539
SHOW CREATE TABLE t_dyn_as_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:541
SHOW CREATE TABLE t_def_as_remote;
--#
-- source: suite/innodb/t/create_tablespace.test:547
ALTER TABLE `t_red_as_file_per_table` TABLESPACE=`s_multiple`, RENAME TO `t_red_was_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:548
ALTER TABLE `t_com_as_file_per_table` TABLESPACE=`s_multiple`, RENAME TO `t_com_was_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:549
ALTER TABLE `t_dyn_as_file_per_table` TABLESPACE=`s_multiple`, RENAME TO `t_dyn_was_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:550
ALTER TABLE `t_def_as_remote` TABLESPACE=`s_multiple`, RENAME TO `t_def_was_remote`;
--#
-- source: suite/innodb/t/create_tablespace.test:562
ALTER TABLE `t_red_was_file_per_table` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_red_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:563
ALTER TABLE `t_com_was_file_per_table` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_com_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:564
ALTER TABLE `t_dyn_was_file_per_table` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_dyn_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:576
DROP TABLE t_red_to_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:577
DROP TABLE t_com_to_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:578
DROP TABLE t_dyn_to_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:579
DROP TABLE t_def_to_file_per_table;
--#
-- source: suite/innodb/t/create_tablespace.test:602
CREATE LOGFILE GROUP s_bad;
--#
-- source: suite/innodb/t/create_tablespace.test:606
ALTER LOGFILE GROUP s_bad;
--#
-- source: suite/innodb/t/create_tablespace.test:619
ALTER TABLESPACE s_bad;
--#
-- source: suite/innodb/t/create_tablespace.test:649
ALTER TABLESPACE s_bad CHANGE 's_bad.ibd'
      INITIAL_SIZE = 1G, AUTOEXTEND_SIZE = 100M, MAX_SIZE = 2G;
--#
-- source: suite/innodb/t/create_tablespace.test:652
ALTER TABLESPACE s_bad READ_ONLY;
--#
-- source: suite/innodb/t/create_tablespace.test:654
ALTER TABLESPACE s_bad READ_WRITE;
--#
-- source: suite/innodb/t/create_tablespace.test:656
ALTER TABLESPACE s_bad NOT ACCESSIBLE;
--#
-- source: suite/innodb/t/create_tablespace.test:676
CREATE TABLE t_in_def (a serial key, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:677
INSERT INTO t_in_def(b) VALUES(repeat("a short string - ",5));
--#
-- source: suite/innodb/t/create_tablespace.test:678
INSERT INTO t_in_def(b) VALUES(repeat("a long string - ",50));
--#
-- source: suite/innodb/t/create_tablespace.test:679
INSERT INTO t_in_def(b) SELECT b FROM t_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:680
SELECT a, left(b,50) FROM t_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:681
SHOW CREATE TABLE t_in_def;
--#
-- source: suite/innodb/t/create_tablespace.test:684
ALTER TABLE t_in_def ROW_FORMAT=redundant;
--#
-- source: suite/innodb/t/create_tablespace.test:687
ALTER TABLE t_in_def ROW_FORMAT=dynamic;
--#
-- source: suite/innodb/t/create_tablespace.test:693
ALTER TABLE t_in_def ADD INDEX c (c);
--#
-- source: suite/innodb/t/create_tablespace.test:696
ALTER TABLE t_in_def DROP INDEX c;
--#
-- source: suite/innodb/t/create_tablespace.test:699
ALTER TABLE t_in_def DROP COLUMN c;
--#
-- source: suite/innodb/t/create_tablespace.test:702
ALTER TABLE t_in_def AUTO_INCREMENT=100;
--#
-- source: suite/innodb/t/create_tablespace.test:704
INSERT INTO t_in_def(b) VALUES("after ALTER TABLE AUTO_INCREMENT");
--#
-- source: suite/innodb/t/create_tablespace.test:708
ALTER TABLE t_in_def CHANGE a aa int;
--#
-- source: suite/innodb/t/create_tablespace.test:711
ALTER TABLE t_in_def CHANGE b bb varchar(1000);
--#
-- source: suite/innodb/t/create_tablespace.test:714
ALTER TABLE t_in_def DROP PRIMARY KEY;
--#
-- source: suite/innodb/t/create_tablespace.test:720
ALTER TABLE t_in_def ADD INDEX ab(aa,bb(25)), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/create_tablespace.test:723
ALTER TABLE t_in_def ADD INDEX bb(bb(50));
--#
-- source: suite/innodb/t/create_tablespace.test:726
RENAME TABLE t_in_def TO t;
--#
-- source: suite/innodb/t/create_tablespace.test:729
INSERT INTO t VALUES(200, "after RENAME TABLE t_in_def TO t");
--#
-- source: suite/innodb/t/create_tablespace.test:730
SELECT aa, left(bb,50) FROM t;
--#
-- source: suite/innodb/t/create_tablespace.test:738
ALTER TABLE t RENAME TO t_nomad, TABLESPACE s_alt1;
--#
-- source: suite/innodb/t/create_tablespace.test:739
SHOW CREATE TABLE t_nomad;
--#
-- source: suite/innodb/t/create_tablespace.test:741
ALTER TABLE t_nomad TABLESPACE s_alt2;
--#
-- source: suite/innodb/t/create_tablespace.test:744
ALTER TABLE t_nomad TABLESPACE s_def, DROP COLUMN bb;
--#
-- source: suite/innodb/t/create_tablespace.test:748
DROP TABLE t_nomad;
--#
-- source: suite/innodb/t/create_tablespace.test:757
CREATE TABLE t_system (a serial key, b text);
--#
-- source: suite/innodb/t/create_tablespace.test:758
INSERT INTO t_system(b) VALUES(repeat("a short string - ",5));
--#
-- source: suite/innodb/t/create_tablespace.test:759
INSERT INTO t_system(b) VALUES(repeat("a long string - ",50));
--#
-- source: suite/innodb/t/create_tablespace.test:760
SHOW CREATE TABLE t_system;
--#
-- source: suite/innodb/t/create_tablespace.test:763
ALTER TABLE t_system TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:767
ALTER TABLE t_system TABLESPACE=`innodb_system`;
--#
-- source: suite/innodb/t/create_tablespace.test:774
ALTER TABLE t_system ROW_FORMAT=redundant;
--#
-- source: suite/innodb/t/create_tablespace.test:776
ALTER TABLE t_system ROW_FORMAT=dynamic;
--#
-- source: suite/innodb/t/create_tablespace.test:780
ALTER TABLE t_system ADD INDEX c (c);
--#
-- source: suite/innodb/t/create_tablespace.test:782
ALTER TABLE t_system DROP INDEX c;
--#
-- source: suite/innodb/t/create_tablespace.test:784
ALTER TABLE t_system DROP COLUMN c;
--#
-- source: suite/innodb/t/create_tablespace.test:792
ALTER TABLE t_system RENAME TO t_still_system;
--#
-- source: suite/innodb/t/create_tablespace.test:793
SHOW CREATE TABLE t_still_system;
--#
-- source: suite/innodb/t/create_tablespace.test:795
DROP TABLE t_still_system;
--#
-- source: suite/innodb/t/create_tablespace.test:801
CREATE TABLE t_not_temp (a int, b text) TABLESPACE=`innodb_temporary`;
--#
-- source: suite/innodb/t/create_tablespace.test:804
CREATE TABLE t_not_temp (a int, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:806
ALTER TABLE t_not_temp TABLESPACE=`innodb_temporary`;
--#
-- source: suite/innodb/t/create_tablespace.test:808
DROP TABLE t_not_temp;
--#
-- source: suite/innodb/t/create_tablespace.test:811
CREATE TEMPORARY TABLE t_my_temp (a int, b text) TABLESPACE=`innodb_temporary`;
--#
-- source: suite/innodb/t/create_tablespace.test:812
SHOW CREATE TABLE t_my_temp;
--#
-- source: suite/innodb/t/create_tablespace.test:813
DROP TABLE t_my_temp;
--#
-- source: suite/innodb/t/create_tablespace.test:814
SET SESSION innodb_strict_mode=ON;
--#
-- source: suite/innodb/t/create_tablespace.test:821
CREATE TABLE t_data (a int, b text) TABLESPACE=`innodb_redo_log`;
--#
-- source: suite/innodb/t/create_tablespace.test:824
CREATE TABLE t_data (a int, b text) TABLESPACE=`innodb_anything`;
--#
-- source: suite/innodb/t/create_tablespace.test:827
CREATE TABLE t_data (a int, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:829
ALTER TABLE t_data TABLESPACE=`innodb_redo_log`;
--#
-- source: suite/innodb/t/create_tablespace.test:832
ALTER TABLE t_data TABLESPACE=`innodb_anything`;
--#
-- source: suite/innodb/t/create_tablespace.test:834
DROP TABLE t_data;
--#
-- source: suite/innodb/t/create_tablespace.test:839
CREATE TABLE t_single (a serial key, b text);
--#
-- source: suite/innodb/t/create_tablespace.test:840
INSERT INTO t_single(b) VALUES(repeat("a short string - ",5));
--#
-- source: suite/innodb/t/create_tablespace.test:841
INSERT INTO t_single(b) VALUES(repeat("a long string - ",50));
--#
-- source: suite/innodb/t/create_tablespace.test:842
SHOW CREATE TABLE t_single;
--#
-- source: suite/innodb/t/create_tablespace.test:844
ALTER TABLE t_single TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:852
CREATE TABLE t_myisam (a serial key, b int) ENGINE=MyISAM;
--#
-- source: suite/innodb/t/create_tablespace.test:853
INSERT INTO t_myisam(b) VALUES(11);
--#
-- source: suite/innodb/t/create_tablespace.test:854
SHOW CREATE TABLE t_myisam;
--#
-- source: suite/innodb/t/create_tablespace.test:855
ALTER TABLE t_myisam RENAME TO t_innodb, TABLESPACE s_def, ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:856
INSERT INTO t_innodb(b) VALUES(22);
--#
-- source: suite/innodb/t/create_tablespace.test:857
SHOW CREATE TABLE t_innodb;
--#
-- source: suite/innodb/t/create_tablespace.test:859
ALTER TABLE t_innodb RENAME TO t_myisam, ENGINE=MyISAM;
--#
-- source: suite/innodb/t/create_tablespace.test:860
INSERT INTO t_myisam(b) VALUES(33);
--#
-- source: suite/innodb/t/create_tablespace.test:861
SELECT * FROM t_myisam;
--#
-- source: suite/innodb/t/create_tablespace.test:863
ALTER TABLE t_myisam RENAME TO t_innodb, ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:864
INSERT INTO t_innodb(b) VALUES(44);
--#
-- source: suite/innodb/t/create_tablespace.test:874
CREATE TABLE t_dyn_in_s_def (a serial key, b int) ROW_FORMAT=Dynamic TABLESPACE=s_def ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:875
INSERT INTO t_dyn_in_s_def(b) VALUES(11);
--#
-- source: suite/innodb/t/create_tablespace.test:876
SHOW CREATE TABLE t_dyn_in_s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:878
ALTER TABLE t_dyn_in_s_def ENGINE=MyISAM;
--#
-- source: suite/innodb/t/create_tablespace.test:879
INSERT INTO t_dyn_in_s_def(b) VALUES(22);
--#
-- source: suite/innodb/t/create_tablespace.test:882
ALTER TABLE t_dyn_in_s_def ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:883
INSERT INTO t_dyn_in_s_def(b) VALUES(33);
--#
-- source: suite/innodb/t/create_tablespace.test:886
ALTER TABLE t_dyn_in_s_def ENGINE=Memory;
--#
-- source: suite/innodb/t/create_tablespace.test:887
INSERT INTO t_dyn_in_s_def(b) VALUES(44);
--#
-- source: suite/innodb/t/create_tablespace.test:891
INSERT INTO t_dyn_in_s_def(b) VALUES(55);
--#
-- source: suite/innodb/t/create_tablespace.test:892
SELECT * FROM t_dyn_in_s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:895
CHECK TABLE t_dyn_in_s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:896
DROP TABLE t_dyn_in_s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:903
CREATE TABLE t_nomad (a serial key, b int) TABLESPACE=s_short_life ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:904
INSERT INTO t_nomad(b) VALUES(11);
--#
-- source: suite/innodb/t/create_tablespace.test:907
ALTER TABLE t_nomad ENGINE=MyISAM;
--#
-- source: suite/innodb/t/create_tablespace.test:908
INSERT INTO t_nomad(b) VALUES(22);
--#
-- source: suite/innodb/t/create_tablespace.test:913
ALTER TABLE t_nomad ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:915
ALTER TABLE t_nomad ENGINE=InnoDB TABLESPACE=s_shorter_life;
--#
-- source: suite/innodb/t/create_tablespace.test:930
CREATE TABLE t_general (a serial key, b text) TABLESPACE s_def;
--#
-- source: suite/innodb/t/create_tablespace.test:931
CREATE TABLE t_single (a serial key, b text) TABLESPACE=`innodb_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace.test:949
DROP TABLE t_system;
--#
-- source: suite/innodb/t/create_tablespace.test:950
DROP TABLE t_general;
--#
-- source: suite/innodb/t/create_tablespace.test:958
CREATE TABLE t1 (a int primary key) ENGINE=innodb TABLESPACE=s1;
--#
-- source: suite/innodb/t/create_tablespace.test:959
CREATE TABLE t2 (b int , foreign key (b) references t1(a)) ENGINE=innodb ;
--#
-- source: suite/innodb/t/create_tablespace.test:961
INSERT INTO t1 VALUES (200);
--#
-- source: suite/innodb/t/create_tablespace.test:966
SELECT * FROM t1,t2 WHERE t1.a=t2.b;
--#
-- source: suite/innodb/t/create_tablespace.test:975
CREATE TABLE t1 (a geometry NOT NULL SRID 0, SPATIAL (a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/create_tablespace.test:976
INSERT INTO t1 VALUES (st_GeomFromText("LINESTRING(100 100, 200 200, 300 300)")) ;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:40
CREATE TEMPORARY TABLE t_temp_zip (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:46
CREATE TABLE t_zip1k_in_1k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:48
CREATE TABLE t_zip2k_in_1k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:51
CREATE TABLE t_zip4k_in_1k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:54
CREATE TABLE t_zip8k_in_1k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:57
CREATE TABLE t_zip16k_in_1k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:60
CREATE TABLE t_zip32k_in_1k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:63
CREATE TABLE t_red_in_1k (a int, b text) ROW_FORMAT=Redundant TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:66
CREATE TABLE t_cmp_in_1k (a int, b text) ROW_FORMAT=Compact TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:69
CREATE TABLE t_dyn_in_1k (a int, b text) ROW_FORMAT=Dynamic TABLESPACE s_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:76
CREATE TABLE t_zip1k_in_2k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:78
CREATE TABLE t_zip2k_in_2k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:80
CREATE TABLE t_zip4k_in_2k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:83
CREATE TABLE t_zip8k_in_2k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:86
CREATE TABLE t_zip16k_in_2k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:89
CREATE TABLE t_zip32k_in_2k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:92
CREATE TABLE t_red_in_2k (a int, b text) ROW_FORMAT=Redundant TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:95
CREATE TABLE t_cmp_in_2k (a int, b text) ROW_FORMAT=Compact TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:98
CREATE TABLE t_dyn_in_2k (a int, b text) ROW_FORMAT=Dynamic TABLESPACE s_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:105
CREATE TABLE t_zip1k_in_4k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:108
CREATE TABLE t_zip2k_in_4k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:110
CREATE TABLE t_zip4k_in_4k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:112
CREATE TABLE t_zip8k_in_4k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:115
CREATE TABLE t_zip16k_in_4k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:118
CREATE TABLE t_zip32k_in_4k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:121
CREATE TABLE t_red_in_4k (a int, b text) ROW_FORMAT=Redundant TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:124
CREATE TABLE t_cmp_in_4k (a int, b text) ROW_FORMAT=Compact TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:127
CREATE TABLE t_dyn_in_4k (a int, b text) ROW_FORMAT=Dynamic TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:134
CREATE TABLE t_zip1k_in_8k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:137
CREATE TABLE t_zip2k_in_8k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:140
CREATE TABLE t_zip4k_in_8k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:142
CREATE TABLE t_zip8k_in_8k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:144
CREATE TABLE t_zip16k_in_8k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:147
CREATE TABLE t_zip32k_in_8k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:150
CREATE TABLE t_red_in_8k (a int, b text) ROW_FORMAT=redundant TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:153
CREATE TABLE t_com_in_8k (a int, b text) ROW_FORMAT=compact TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:156
CREATE TABLE t_dyn_in_8k (a int, b text) ROW_FORMAT=dynamic TABLESPACE s_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:163
CREATE TABLE t_zip1k_in_16k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:166
CREATE TABLE t_zip2k_in_16k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:169
CREATE TABLE t_zip4k_in_16k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:172
CREATE TABLE t_zip8k_in_16k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:175
CREATE TABLE t_zip16k_in_16k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:178
CREATE TABLE t_zip32k_in_16k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:180
CREATE TABLE t_red_in_16k (a int, b text) ROW_FORMAT=redundant TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:181
CREATE TABLE t_com_in_16k (a int, b text) ROW_FORMAT=compact TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:182
CREATE TABLE t_dyn_in_16k (a int, b text) ROW_FORMAT=dynamic TABLESPACE s_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:185
INSERT INTO t_zip1k_in_1k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:186
INSERT INTO t_zip2k_in_2k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:187
INSERT INTO t_zip4k_in_4k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:188
INSERT INTO t_zip8k_in_8k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:189
INSERT INTO t_red_in_16k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:190
INSERT INTO t_com_in_16k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:191
INSERT INTO t_dyn_in_16k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:213
INSERT INTO t_zip1k_in_1k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:214
INSERT INTO t_zip2k_in_2k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:215
INSERT INTO t_zip4k_in_4k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:216
INSERT INTO t_zip8k_in_8k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:217
INSERT INTO t_red_in_16k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:218
INSERT INTO t_com_in_16k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:219
INSERT INTO t_dyn_in_16k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_16k.test:224
CREATE TABLE t_zip1k_in_1k_like LIKE t_zip1k_in_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:225
CREATE TABLE t_zip2k_in_2k_like LIKE t_zip2k_in_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:226
CREATE TABLE t_zip4k_in_4k_like LIKE t_zip4k_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:227
CREATE TABLE t_zip8k_in_8k_like LIKE t_zip8k_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:228
CREATE TABLE t_red_in_16k_like LIKE t_red_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:229
CREATE TABLE t_com_in_16k_like LIKE t_com_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:230
CREATE TABLE t_dyn_in_16k_like LIKE t_dyn_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:235
CREATE TABLE t_zip1k_in_1k_as TABLESPACE=s_1k KEY_BLOCK_SIZE=1 AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:236
CREATE TABLE t_zip2k_in_2k_as TABLESPACE=s_2k KEY_BLOCK_SIZE=2 AS (SELECT * FROM t_zip2k_in_2k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:237
CREATE TABLE t_zip4k_in_4k_as TABLESPACE=s_4k KEY_BLOCK_SIZE=4 AS (SELECT * FROM t_zip4k_in_4k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:238
CREATE TABLE t_zip8k_in_8k_as TABLESPACE=s_8k KEY_BLOCK_SIZE=8 AS (SELECT * FROM t_zip8k_in_8k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:239
CREATE TABLE t_red_in_16k_as TABLESPACE=s_16k ROW_FORMAT=redundant AS (SELECT * FROM t_red_in_16k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:240
CREATE TABLE t_com_in_16k_as TABLESPACE=s_16k ROW_FORMAT=compact AS (SELECT * FROM t_com_in_16k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:241
CREATE TABLE t_dyn_in_16k_as TABLESPACE=s_16k ROW_FORMAT=dynamic AS (SELECT * FROM t_dyn_in_16k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:247
CREATE TABLE t_zip2k_in_2k_from_1k TABLESPACE s_2k KEY_BLOCK_SIZE=2 AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:248
CREATE TABLE t_zip4k_in_4k_from_1k TABLESPACE s_4k KEY_BLOCK_SIZE=4 AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:249
CREATE TABLE t_zip8k_in_8k_from_1k TABLESPACE s_8k KEY_BLOCK_SIZE=8 AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:250
CREATE TABLE t_red_in_16k_from_1k TABLESPACE s_16k ROW_FORMAT=redundant AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:251
CREATE TABLE t_com_in_16k_from_1k TABLESPACE s_16k ROW_FORMAT=compact AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:252
CREATE TABLE t_dyn_in_16k_from_1k TABLESPACE s_16k ROW_FORMAT=dynamic AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_16k.test:259
CREATE TABLE t_missing (a int) TABLESPACE=s_missing;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:293
DROP TABLE t_missing;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:296
DROP TABLE t_zip1k_in_1k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:297
DROP TABLE t_zip2k_in_2k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:298
DROP TABLE t_zip4k_in_4k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:299
DROP TABLE t_zip8k_in_8k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:300
DROP TABLE t_red_in_16k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:301
DROP TABLE t_com_in_16k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:302
DROP TABLE t_dyn_in_16k_like;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:303
DROP TABLE t_zip1k_in_1k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:304
DROP TABLE t_zip2k_in_2k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:305
DROP TABLE t_zip4k_in_4k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:306
DROP TABLE t_zip8k_in_8k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:307
DROP TABLE t_red_in_16k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:308
DROP TABLE t_com_in_16k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:309
DROP TABLE t_dyn_in_16k_as;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:310
DROP TABLE t_zip2k_in_2k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:311
DROP TABLE t_zip4k_in_4k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:312
DROP TABLE t_zip8k_in_8k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:313
DROP TABLE t_red_in_16k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:314
DROP TABLE t_com_in_16k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:315
DROP TABLE t_dyn_in_16k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:317
CHECK TABLE t_zip1k_in_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:318
CHECK TABLE t_zip2k_in_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:319
CHECK TABLE t_zip4k_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:320
CHECK TABLE t_zip8k_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:321
CHECK TABLE t_red_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:322
CHECK TABLE t_com_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:323
CHECK TABLE t_dyn_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:325
DROP TABLE t_zip1k_in_1k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:326
DROP TABLE t_zip2k_in_2k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:327
DROP TABLE t_zip4k_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:328
DROP TABLE t_zip8k_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:329
DROP TABLE t_red_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:330
DROP TABLE t_com_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:331
DROP TABLE t_dyn_in_16k;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:336
CREATE TABLE t_zip1k_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=compressed KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:337
CREATE TABLE t_zip2k_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=compressed KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:338
CREATE TABLE t_zip4k_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=compressed KEY_BLOCK_SIZE=4;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:339
CREATE TABLE t_zip8k_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=compressed KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:340
CREATE TABLE t_zip16k_as_file_per_table (a int, b text) TABLESPACE=innodb_file_per_table ROW_FORMAT=compressed KEY_BLOCK_SIZE=16;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:369
ALTER TABLE `t_zip2k_as_file_per_table` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:372
ALTER TABLE `t_zip4k_as_file_per_table` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:375
ALTER TABLE `t_zip8k_as_file_per_table` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:378
ALTER TABLE `t_zip16k_as_file_per_table` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:381
ALTER TABLE `t_zip2k_as_remote` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:384
ALTER TABLE `t_zip4k_as_remote` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:387
ALTER TABLE `t_zip8k_as_remote` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:390
ALTER TABLE `t_zip16k_as_remote` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:394
ALTER TABLE `t_zip1k_as_file_per_table` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:397
ALTER TABLE `t_zip4k_as_file_per_table` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:400
ALTER TABLE `t_zip8k_as_file_per_table` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:403
ALTER TABLE `t_zip16k_as_file_per_table` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:406
ALTER TABLE `t_zip1k_as_remote` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:409
ALTER TABLE `t_zip4k_as_remote` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:412
ALTER TABLE `t_zip8k_as_remote` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:415
ALTER TABLE `t_zip16k_as_remote` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:419
ALTER TABLE `t_zip1k_as_file_per_table` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:422
ALTER TABLE `t_zip2k_as_file_per_table` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:425
ALTER TABLE `t_zip8k_as_file_per_table` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:428
ALTER TABLE `t_zip16k_as_file_per_table` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:431
ALTER TABLE `t_zip1k_as_remote` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:434
ALTER TABLE `t_zip2k_as_remote` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:437
ALTER TABLE `t_zip8k_as_remote` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:440
ALTER TABLE `t_zip16k_as_remote` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:444
ALTER TABLE `t_zip1k_as_file_per_table` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:447
ALTER TABLE `t_zip2k_as_file_per_table` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:450
ALTER TABLE `t_zip4k_as_file_per_table` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:453
ALTER TABLE `t_zip16k_as_file_per_table` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:456
ALTER TABLE `t_zip1k_as_remote` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:459
ALTER TABLE `t_zip2k_as_remote` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:462
ALTER TABLE `t_zip4k_as_remote` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:465
ALTER TABLE `t_zip16k_as_remote` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:469
ALTER TABLE `t_zip1k_as_file_per_table` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:472
ALTER TABLE `t_zip2k_as_file_per_table` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:475
ALTER TABLE `t_zip4k_as_file_per_table` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:478
ALTER TABLE `t_zip8k_as_file_per_table` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:481
ALTER TABLE `t_zip16k_as_file_per_table` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:484
ALTER TABLE `t_zip1k_as_remote` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:487
ALTER TABLE `t_zip2k_as_remote` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:490
ALTER TABLE `t_zip4k_as_remote` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:493
ALTER TABLE `t_zip8k_as_remote` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:496
ALTER TABLE `t_zip16k_as_remote` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:499
DROP TABLE `t_zip16k_as_remote`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:505
ALTER TABLE `t_zip1k_as_file_per_table` TABLESPACE=`s_1k`, RENAME TO `t_zip1k_in_s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:506
ALTER TABLE `t_zip2k_as_file_per_table` TABLESPACE=`s_2k`, RENAME TO `t_zip2k_in_s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:507
ALTER TABLE `t_zip4k_as_file_per_table` TABLESPACE=`s_4k`, RENAME TO `t_zip4k_in_s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:508
ALTER TABLE `t_zip8k_as_file_per_table` TABLESPACE=`s_8k`, RENAME TO `t_zip8k_in_s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:509
ALTER TABLE `t_zip1k_as_remote` TABLESPACE=`s_1k`, RENAME TO `t_zip1k_remote_in_s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:510
ALTER TABLE `t_zip2k_as_remote` TABLESPACE=`s_2k`, RENAME TO `t_zip2k_remote_in_s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:511
ALTER TABLE `t_zip4k_as_remote` TABLESPACE=`s_4k`, RENAME TO `t_zip4k_remote_in_s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:512
ALTER TABLE `t_zip8k_as_remote` TABLESPACE=`s_8k`, RENAME TO `t_zip8k_remote_in_s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:521
CHECK TABLE `t_zip1k_in_s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:522
CHECK TABLE `t_zip2k_in_s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:523
CHECK TABLE `t_zip4k_in_s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:524
CHECK TABLE `t_zip8k_in_s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:525
CHECK TABLE `t_zip1k_remote_in_s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:526
CHECK TABLE `t_zip2k_remote_in_s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:527
CHECK TABLE `t_zip4k_remote_in_s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:528
CHECK TABLE `t_zip8k_remote_in_s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:536
ALTER TABLE `t_zip2k_in_s_2k` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:539
ALTER TABLE `t_zip4k_in_s_4k` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:542
ALTER TABLE `t_zip8k_in_s_8k` TABLESPACE=`s_1k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:546
ALTER TABLE `t_zip1k_in_s_1k` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:549
ALTER TABLE `t_zip4k_in_s_4k` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:552
ALTER TABLE `t_zip8k_in_s_8k` TABLESPACE=`s_2k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:556
ALTER TABLE `t_zip1k_in_s_1k` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:559
ALTER TABLE `t_zip2k_in_s_2k` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:562
ALTER TABLE `t_zip8k_in_s_8k` TABLESPACE=`s_4k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:566
ALTER TABLE `t_zip1k_in_s_1k` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:569
ALTER TABLE `t_zip2k_in_s_2k` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:572
ALTER TABLE `t_zip4k_in_s_4k` TABLESPACE=`s_8k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:576
ALTER TABLE `t_zip1k_in_s_1k` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:579
ALTER TABLE `t_zip2k_in_s_2k` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:582
ALTER TABLE `t_zip4k_in_s_4k` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:585
ALTER TABLE `t_zip8k_in_s_8k` TABLESPACE=`s_16k`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:591
ALTER TABLE `t_zip1k_in_s_1k` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_zip1k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:592
ALTER TABLE `t_zip2k_in_s_2k` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_zip2k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:593
ALTER TABLE `t_zip4k_in_s_4k` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_zip4k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:594
ALTER TABLE `t_zip8k_in_s_8k` TABLESPACE=`innodb_file_per_table`, RENAME TO `t_zip8k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:598
CHECK TABLE `t_zip1k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:599
CHECK TABLE `t_zip2k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:600
CHECK TABLE `t_zip4k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:601
CHECK TABLE `t_zip8k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:602
CHECK TABLE `t_zip16k_as_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:604
DROP TABLE `t_zip1k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:605
DROP TABLE `t_zip2k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:606
DROP TABLE `t_zip4k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:607
DROP TABLE `t_zip8k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:608
DROP TABLE `t_zip16k_as_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:614
ALTER TABLE `t_zip1k_remote_in_s_1k` TABLESPACE=`innodb_file_per_table`, DATA DIRECTORY='$MYSQL_TMP_DIR', RENAME TO `t_zip1k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:615
ALTER TABLE `t_zip2k_remote_in_s_2k` TABLESPACE=`innodb_file_per_table`, DATA DIRECTORY='$MYSQL_TMP_DIR', RENAME TO `t_zip2k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:616
ALTER TABLE `t_zip4k_remote_in_s_4k` TABLESPACE=`innodb_file_per_table`, DATA DIRECTORY='$MYSQL_TMP_DIR', RENAME TO `t_zip4k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:617
ALTER TABLE `t_zip8k_remote_in_s_8k` TABLESPACE=`innodb_file_per_table`, DATA DIRECTORY='$MYSQL_TMP_DIR', RENAME TO `t_zip8k_to_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_16k.test:642
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Failed to find tablespace for table `test`.`t_missing` in the cache. Attempting to load the tablespace with space id .*");
--#
-- source: suite/innodb/t/create_tablespace_16k.test:643
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Tablespace .*, name 's_missing', file 'delete_me.ibd' is missing!");
--#
-- source: suite/innodb/t/create_tablespace_16k.test:644
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Ignoring tablespace `s_missing` because it could not be opened");
--#
-- source: suite/innodb/t/create_tablespace_16k.test:645
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Unable to open tablespace .* \\(flags=.*, filename=delete_me.ibd\\);");
--#
-- source: suite/innodb/t/create_tablespace_16k.test:647
call mtr.add_suppression("\\[ERROR\\].* '.*s_.k.ibd' read failed! - attempted to read 4 bytes, read only 0 bytes at offset 16418");
--#
-- source: suite/innodb/t/create_tablespace_16k.test:648
call mtr.add_suppression("\\[Warning\\].* Ignoring '.*s_.k.ibd' invalid tablespace ID in the header");
--#
-- source: suite/innodb/t/create_tablespace_32k.test:48
CREATE TABLE t_zip1k_in_321k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:51
CREATE TABLE t_zip2k_in_32k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:54
CREATE TABLE t_zip4k_in_32k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:57
CREATE TABLE t_zip8k_in_32k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:60
CREATE TABLE t_zip16k_in_32k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:63
CREATE TABLE t_zip32k_in_32k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:66
CREATE TABLE t_red_in_32k (a int, b text) ROW_FORMAT=redundant TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:67
CREATE TABLE t_com_in_32k (a int, b text) ROW_FORMAT=compact TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:68
CREATE TABLE t_dyn_in_32k (a int, b text) ROW_FORMAT=dynamic TABLESPACE s_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:71
INSERT INTO t_red_in_32k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_32k.test:72
INSERT INTO t_com_in_32k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_32k.test:73
INSERT INTO t_dyn_in_32k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_32k.test:88
INSERT INTO t_red_in_32k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_32k.test:89
INSERT INTO t_com_in_32k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_32k.test:90
INSERT INTO t_dyn_in_32k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_32k.test:109
CHECK TABLE t_red_in_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:110
CHECK TABLE t_com_in_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:111
CHECK TABLE t_dyn_in_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:113
DROP TABLE t_red_in_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:114
DROP TABLE t_com_in_32k;
--#
-- source: suite/innodb/t/create_tablespace_32k.test:115
DROP TABLE t_dyn_in_32k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:127
CREATE TABLE t_red_in_4k (a int, b text) ROW_FORMAT=redundant TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:128
CREATE TABLE t_com_in_4k (a int, b text) ROW_FORMAT=compact TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:129
CREATE TABLE t_dyn_in_4k (a int, b text) ROW_FORMAT=dynamic TABLESPACE s_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:134
INSERT INTO t_red_in_4k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_4k.test:135
INSERT INTO t_com_in_4k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_4k.test:136
INSERT INTO t_dyn_in_4k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_4k.test:152
INSERT INTO t_red_in_4k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_4k.test:153
INSERT INTO t_com_in_4k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_4k.test:154
INSERT INTO t_dyn_in_4k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_4k.test:161
CREATE TABLE t_red_in_4k_like LIKE t_red_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:162
CREATE TABLE t_com_in_4k_like LIKE t_com_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:163
CREATE TABLE t_dyn_in_4k_like LIKE t_dyn_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:170
CREATE TABLE t_red_in_4k_as TABLESPACE=s_4k ROW_FORMAT=redundant AS (SELECT * FROM t_red_in_4k);
--#
-- source: suite/innodb/t/create_tablespace_4k.test:171
CREATE TABLE t_com_in_4k_as TABLESPACE=s_4k ROW_FORMAT=compact AS (SELECT * FROM t_com_in_4k);
--#
-- source: suite/innodb/t/create_tablespace_4k.test:172
CREATE TABLE t_dyn_in_4k_as TABLESPACE=s_4k ROW_FORMAT=dynamic AS (SELECT * FROM t_dyn_in_4k);
--#
-- source: suite/innodb/t/create_tablespace_4k.test:179
CREATE TABLE t_red_in_4k_from_1k TABLESPACE s_4k ROW_FORMAT=redundant AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_4k.test:180
CREATE TABLE t_com_in_4k_from_1k TABLESPACE s_4k ROW_FORMAT=compact AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_4k.test:181
CREATE TABLE t_dyn_in_4k_from_1k TABLESPACE s_4k ROW_FORMAT=dynamic AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_4k.test:208
DROP TABLE t_red_in_4k_like;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:209
DROP TABLE t_com_in_4k_like;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:210
DROP TABLE t_dyn_in_4k_like;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:213
DROP TABLE t_red_in_4k_as;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:214
DROP TABLE t_com_in_4k_as;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:215
DROP TABLE t_dyn_in_4k_as;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:217
DROP TABLE t_red_in_4k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:218
DROP TABLE t_com_in_4k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:219
DROP TABLE t_dyn_in_4k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:223
CHECK TABLE t_red_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:224
CHECK TABLE t_com_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:225
CHECK TABLE t_dyn_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:229
DROP TABLE t_red_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:230
DROP TABLE t_com_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:231
DROP TABLE t_dyn_in_4k;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:301
DROP TABLE `t_zip4k_as_remote`;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:355
CHECK TABLE `t_zip4k_as_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_4k.test:359
DROP TABLE `t_zip4k_as_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:48
CREATE TABLE t_zip1k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=1 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:51
CREATE TABLE t_zip2k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=2 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:54
CREATE TABLE t_zip4k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=4 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:57
CREATE TABLE t_zip8k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=8 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:60
CREATE TABLE t_zip16k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=16 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:63
CREATE TABLE t_zip32k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:66
CREATE TABLE t_zip64k_in_64k (a int, b text) ROW_FORMAT=Compressed KEY_BLOCK_SIZE=32 TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:69
CREATE TABLE t_red_in_64k (a int, b text) ROW_FORMAT=redundant TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:70
CREATE TABLE t_com_in_64k (a int, b text) ROW_FORMAT=compact TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:71
CREATE TABLE t_dyn_in_64k (a int, b text) ROW_FORMAT=dynamic TABLESPACE s_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:74
INSERT INTO t_red_in_64k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_64k.test:75
INSERT INTO t_com_in_64k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_64k.test:76
INSERT INTO t_dyn_in_64k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_64k.test:90
INSERT INTO t_red_in_64k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_64k.test:91
INSERT INTO t_com_in_64k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_64k.test:92
INSERT INTO t_dyn_in_64k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_64k.test:111
CHECK TABLE t_red_in_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:112
CHECK TABLE t_com_in_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:113
CHECK TABLE t_dyn_in_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:115
DROP TABLE t_red_in_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:116
DROP TABLE t_com_in_64k;
--#
-- source: suite/innodb/t/create_tablespace_64k.test:117
DROP TABLE t_dyn_in_64k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:162
INSERT INTO t_red_in_8k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_8k.test:163
INSERT INTO t_com_in_8k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_8k.test:164
INSERT INTO t_dyn_in_8k VALUES (1,'a'),(2,'b'),(3,'c');
--#
-- source: suite/innodb/t/create_tablespace_8k.test:181
INSERT INTO t_red_in_8k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_8k.test:182
INSERT INTO t_com_in_8k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_8k.test:183
INSERT INTO t_dyn_in_8k VALUES (4,'d');
--#
-- source: suite/innodb/t/create_tablespace_8k.test:191
CREATE TABLE t_red_in_8k_like LIKE t_red_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:192
CREATE TABLE t_com_in_8k_like LIKE t_com_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:193
CREATE TABLE t_dyn_in_8k_like LIKE t_dyn_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:201
CREATE TABLE t_red_in_8k_as TABLESPACE=s_8k ROW_FORMAT=redundant AS (SELECT * FROM t_red_in_8k);
--#
-- source: suite/innodb/t/create_tablespace_8k.test:202
CREATE TABLE t_com_in_8k_as TABLESPACE=s_8k ROW_FORMAT=compact AS (SELECT * FROM t_com_in_8k);
--#
-- source: suite/innodb/t/create_tablespace_8k.test:203
CREATE TABLE t_dyn_in_8k_as TABLESPACE=s_8k ROW_FORMAT=dynamic AS (SELECT * FROM t_dyn_in_8k);
--#
-- source: suite/innodb/t/create_tablespace_8k.test:211
CREATE TABLE t_red_in_8k_from_1k TABLESPACE s_8k ROW_FORMAT=redundant AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_8k.test:212
CREATE TABLE t_com_in_8k_from_1k TABLESPACE s_8k ROW_FORMAT=compact AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_8k.test:213
CREATE TABLE t_dyn_in_8k_from_1k TABLESPACE s_8k ROW_FORMAT=dynamic AS (SELECT * FROM t_zip1k_in_1k);
--#
-- source: suite/innodb/t/create_tablespace_8k.test:241
DROP TABLE t_red_in_8k_like;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:242
DROP TABLE t_com_in_8k_like;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:243
DROP TABLE t_dyn_in_8k_like;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:247
DROP TABLE t_red_in_8k_as;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:248
DROP TABLE t_com_in_8k_as;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:249
DROP TABLE t_dyn_in_8k_as;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:252
DROP TABLE t_red_in_8k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:253
DROP TABLE t_com_in_8k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:254
DROP TABLE t_dyn_in_8k_from_1k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:259
CHECK TABLE t_red_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:260
CHECK TABLE t_com_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:261
CHECK TABLE t_dyn_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:266
DROP TABLE t_red_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:267
DROP TABLE t_com_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:268
DROP TABLE t_dyn_in_8k;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:381
DROP TABLE `t_zip8k_as_remote`;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:457
CHECK TABLE `t_zip8k_as_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:462
DROP TABLE `t_zip8k_as_file_per_table`;
--#
-- source: suite/innodb/t/create_tablespace_8k.test:478
call mtr.add_suppression("\\[ERROR\\].* '.*s_.k.ibd' read failed! - attempted to read 4 bytes, read only 0 bytes at offset 8226");
--#
-- source: suite/innodb/t/create_tablespace_debug.test:17
SET SESSION DEBUG='+d,innodb_fail_to_update_tablespace_dict';
--#
-- source: suite/innodb/t/create_tablespace_debug.test:20
SET SESSION DEBUG='-d,innodb_fail_to_update_tablespace_dict';
--#
-- source: suite/innodb/t/create_tablespace_debug.test:32
CREATE TABLE t1 (a int) ENGINE=innodb TABLESPACE=s1;
--#
-- source: suite/innodb/t/create_tablespace_debug.test:33
CREATE TABLE t2 (a int) ENGINE=memory TABLESPACE=s1;
--#
-- source: suite/innodb/t/create_tablespace_debug.test:34
CREATE TABLE t3 (a int) ENGINE=myisam TABLESPACE=s1;
--#
-- source: suite/innodb/t/create_tablespace_debug.test:35
INSERT INTO t1 VALUES ( 11);
--#
-- source: suite/innodb/t/create_tablespace_debug.test:36
INSERT INTO t2 VALUES ( 21);
--#
-- source: suite/innodb/t/create_tablespace_debug.test:37
INSERT INTO t3 VALUES ( 31);
--#
-- source: suite/innodb/t/create_tablespace_debug.test:40
ALTER TABLE t2 TABLESPACE=s1;
