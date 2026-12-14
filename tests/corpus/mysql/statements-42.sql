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
-- source: suite/innodb/t/select_count_perf.test:244
UPDATE t1 SET c4 = c2 * 10;
--#
-- source: suite/innodb/t/select_count_perf.test:245
UPDATE t3 SET c4 = c2 * 10;
--#
-- source: suite/innodb/t/select_count_perf.test:285
CREATE TABLE t5 (a INT AUTO_INCREMENT PRIMARY KEY, b TEXT, aa INT, bb TEXT) Engine=InnoDB;
--#
-- source: suite/innodb/t/select_count_perf.test:286
INSERT INTO t5(b) VALUES ("inserted by client 1");
--#
-- source: suite/innodb/t/select_count_perf.test:290
UPDATE t5 SET aa=a, bb=b;
--#
-- source: suite/innodb/t/select_count_perf.test:291
CREATE TABLE t6 (a INT AUTO_INCREMENT PRIMARY KEY, b TEXT, aa INT, bb TEXT) Engine=InnoDB;
--#
-- source: suite/innodb/t/select_count_perf.test:292
INSERT INTO t6(b) VALUES ("inserted by client 1");
--#
-- source: suite/innodb/t/select_count_perf.test:296
UPDATE t6 SET aa=a, bb=b;
--#
-- source: suite/innodb/t/select_count_perf.test:297
CREATE TABLE t7 (a INT AUTO_INCREMENT PRIMARY KEY, b TEXT, aa INT, bb TEXT) Engine=InnoDB;
--#
-- source: suite/innodb/t/select_count_perf.test:298
INSERT INTO t7(b) VALUES ("inserted by client 1");
--#
-- source: suite/innodb/t/select_count_perf.test:302
UPDATE t7 SET aa=a, bb=b;
--#
-- source: suite/innodb/t/select_count_perf.test:307
SELECT COUNT(*) FROM t6;
--#
-- source: suite/innodb/t/select_count_perf.test:309
SELECT COUNT(*) FROM t7;
--#
-- source: suite/innodb/t/select_count_perf.test:315
INSERT INTO t5(b) VALUES ("inserted by client 2");
--#
-- source: suite/innodb/t/select_count_perf.test:316
UPDATE t5 SET a = 10 where a = 1;
--#
-- source: suite/innodb/t/select_count_perf.test:317
UPDATE t5 SET b = "updated by client 2" where a = 2;
--#
-- source: suite/innodb/t/select_count_perf.test:318
DELETE FROM t5 WHERE a = 3;
--#
-- source: suite/innodb/t/select_count_perf.test:321
INSERT INTO t6(b) VALUES ("inserted by client 2");
--#
-- source: suite/innodb/t/select_count_perf.test:322
UPDATE t6 SET a = 10 where a = 1;
--#
-- source: suite/innodb/t/select_count_perf.test:323
UPDATE t6 SET b = "updated by client 2" where a = 2;
--#
-- source: suite/innodb/t/select_count_perf.test:324
DELETE FROM t6 WHERE a = 3;
--#
-- source: suite/innodb/t/select_count_perf.test:327
INSERT INTO t7(b) VALUES ("inserted by client 2");
--#
-- source: suite/innodb/t/select_count_perf.test:328
UPDATE t7 SET a = 10 where a = 1;
--#
-- source: suite/innodb/t/select_count_perf.test:329
UPDATE t7 SET b = "updated by client 2" where a = 2;
--#
-- source: suite/innodb/t/select_count_perf.test:330
DELETE FROM t7 WHERE a = 3;
--#
-- source: suite/innodb/t/select_count_perf.test:341
UPDATE t5 SET a = a + 100;
--#
-- source: suite/innodb/t/select_count_perf.test:345
UPDATE t6 SET b = "updated by client 2";
--#
-- source: suite/innodb/t/select_count_perf.test:349
DELETE FROM t7;
--#
-- source: suite/innodb/t/select_count_perf.test:376
CREATE TABLE t1(c1 INT NOT NULL PRIMARY KEY,
                c2 INT NOT NULL DEFAULT 1,
                c3 char(20) DEFAULT '',
                KEY c2_idx (c2));
--#
-- source: suite/innodb/t/select_count_perf.test:381
INSERT INTO t1(c1) VALUES (1), (2), (3);
--#
-- source: suite/innodb/t/select_count_perf.test:382
INSERT INTO t1(c1) SELECT c1 + 10 FROM t1;
--#
-- source: suite/innodb/t/select_count_perf.test:383
INSERT INTO t1(c1) SELECT c1 + 100 FROM t1;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:27
SELECT @@innodb_temp_tablespaces_dir;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:31
SELECT PATH, SIZE, STATE, PURPOSE FROM INFORMATION_SCHEMA.INNODB_SESSION_TEMP_TABLESPACES ORDER BY SPACE;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:36
SELECT PATH, SIZE, STATE, PURPOSE FROM INFORMATION_SCHEMA.INNODB_SESSION_TEMP_TABLESPACES  WHERE ID = connection_id();
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:57
CREATE TEMPORARY TABLE test.t1(a INT, b BLOB);
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:58
CREATE TEMPORARY TABLE test.t2(a INT, b BLOB);
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:59
INSERT INTO t1 values (1, 'hello'), (2, 'hi'), (3, 'wl11613'), (4, 'temp'), (5, 'tablespace');
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:60
INSERT INTO t2 values (1, 'hello'), (2, 'hi'), (3, 'wl11613'), (4, 'temp'), (5, 'tablespace');
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:126
SELECT USER, b.STATE, INFO, SIZE, a.STATE, PURPOSE FROM
  INFORMATION_SCHEMA.PROCESSLIST a, INFORMATION_SCHEMA.INNODB_SESSION_TEMP_TABLESPACES b
  WHERE a.ID=b.ID ORDER BY SPACE;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:176
SET SESSION DEBUG = "+d,fil_create_temp_tablespace_fail_fallocate";
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:178
SET SESSION DEBUG = "-d,fil_create_temp_tablespace_fail_fallocate";
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:273
SET SESSION DEBUG='+d,ibt_pool_exhausted';
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:276
SET SESSION DEBUG='-d,ibt_pool_exhausted';
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:278
CREATE TABLE t3(a INT, b BLOB);
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:279
INSERT INTO t3 VALUES (1, 'hi'), (2, 'hello');
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:318
set @@innodb_strict_mode=0;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:319
CREATE TEMPORARY table t1(a INT) TABLESPACE=innodb_temporary;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:320
set @@innodb_strict_mode=1;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:321
CREATE TEMPORARY table t2(a INT) TABLESPACE=innodb_temporary;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:324
CREATE TEMPORARY TABLE t3 (a INT);
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:325
ALTER TABLE t3 TABLESPACE innodb_temporary;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:329
CREATE TEMPORARY TABLE t4 (a INT) TABLESPACE=innodb_system;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:332
CREATE TEMPORARY TABLE t4 (a INT) TABLESPACE=mysql;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:336
CREATE TEMPORARY TABLE t4 (a INT) TABLESPACE=tbs;
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:348
call mtr.add_suppression("Unable to allocate temporary tablespace for this session");
--#
-- source: suite/innodb/t/session_temp_tablespaces.test:349
call mtr.add_suppression("Failed to preallocate data for file");
--#
-- source: suite/innodb/t/show_engine_status.test:10
CREATE TABLE t (col1 INT);
--#
-- source: suite/innodb/t/show_engine_status.test:13
UPDATE t SET col1 = 42 WHERE col1 = 2;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:15
CREATE TABLE t1(
        seat_id    INT,
        state      INT,
        PRIMARY KEY(seat_id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:21
INSERT INTO t1 VALUES(1,0), (2,0), (3,0), (4,0);
--#
-- source: suite/innodb/t/skip_locked_nowait.test:24
SELECT * FROM t1 WHERE state = 0 LIMIT 2 FOR SHARE;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:29
SELECT * FROM t1 WHERE state = 0 LIMIT 2 LOCK IN SHARE MODE;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:32
SELECT * FROM t1 WHERE state = 0 LIMIT 2 FOR SHARE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:33
SELECT * FROM t1 WHERE state = 0 LIMIT 2 FOR SHARE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:36
SELECT * FROM t1 WHERE state = 0 LIMIT 2 FOR UPDATE;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:39
SELECT * FROM t1 WHERE state = 0 LIMIT 2 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:40
SELECT * FROM t1 WHERE state = 0 LIMIT 2 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:43
SELECT * FROM t1 WHERE seat_id > 0 LIMIT 2 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:44
SELECT * FROM t1 WHERE seat_id > 0 LIMIT 2 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:81
CREATE TABLE t1(
        seat_id    INT,
        row_id     INT,
        state      INT,
        PRIMARY KEY(seat_id),
        KEY(row_id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:89
INSERT INTO t1 VALUES(1,1,0), (2,1,0), (3,2,0), (4,2,0);
--#
-- source: suite/innodb/t/skip_locked_nowait.test:94
SELECT * FROM t1 WHERE state = 0 AND row_id = 1 LIMIT 1 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:100
SELECT * FROM t1 WHERE state = 0 AND row_id = 1 LIMIT 1 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:103
SELECT * FROM t1 WHERE state = 0 AND row_id > 0 LIMIT 1 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:104
SELECT * FROM t1 WHERE state = 0 AND row_id > 0 LIMIT 1 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:107
SELECT * FROM t1 WHERE state = 0 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:108
SELECT * FROM t1 WHERE state = 0 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:117
SELECT * FROM t1 WHERE seat_id = 1 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:137
CREATE TABLE t1(
        seat_id    INT,
        pos        POINT NOT NULL SRID 0,
        state      INT,
        PRIMARY KEY(seat_id),
        SPATIAL KEY(pos)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:145
INSERT INTO t1 VALUES
(1,ST_PointFromText('POINT(1 0)'),0),
(2,ST_PointFromText('POINT(1 1)'),0),
(3,ST_PointFromText('POINT(2 0)'),0),
(4,ST_PointFromText('POINT(2 1)'),0),
(5,ST_PointFromText('POINT(3 0)'),0),
(6,ST_PointFromText('POINT(3 1)'),0);
--#
-- source: suite/innodb/t/skip_locked_nowait.test:155
SET @g = ST_GeomFromText('POLYGON((0 0,0 2,2 2,0 2,0 0))');
--#
-- source: suite/innodb/t/skip_locked_nowait.test:157
SELECT seat_id, state, ST_AsText(pos) FROM t1 FORCE INDEX (pos)
WHERE state = 0 AND MBRWithin(pos, @g) FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:162
SET @g = ST_GeomFromText('POLYGON((0 0,0 4,4 4,0 4,0 0))');
--#
-- source: suite/innodb/t/skip_locked_nowait.test:167
SELECT seat_id, state, ST_AsText(pos) FROM t1 FORCE INDEX (pos)
WHERE state = 0 AND MBRWithin(pos, @g)  FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:171
SELECT seat_id, state, ST_AsText(pos) FROM t1
WHERE state = 0 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:174
SELECT seat_id, state, ST_AsText(pos) FROM t1
WHERE state = 0 FOR UPDATE SKIP LOCKED;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:184
SET @g = ST_GeomFromText('POLYGON((0 0,0 3,3 3,0 3,0 0))');
--#
-- source: suite/innodb/t/skip_locked_nowait.test:185
SELECT seat_id, state, ST_AsText(pos) FROM t1 FORCE INDEX (pos)
WHERE state = 0 AND MBRWithin(pos, @g) FOR UPDATE;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:190
SELECT seat_id, state, ST_AsText(pos) FROM t1
WHERE seat_id = 4 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_locked_nowait.test:229
SELECT * FROM t1 WHERE seat_id = 1 AND state = 0 FOR UPDATE NOWAIT;
--#
-- source: suite/innodb/t/skip_tablespace_path_validation.test:6
CALL mtr.add_suppression("Tablespace .*, name 'test/t1', file '.*test.*t1.ibd' is missing!");
--#
-- source: suite/innodb/t/skip_tablespace_path_validation.test:12
CREATE TABLE t1 (id INT, PRIMARY KEY (id));
--#
-- source: suite/innodb/t/skip_tablespace_path_validation.test:14
INSERT INTO t1(id) values(1);
--#
-- source: suite/innodb/t/sp_temp_table.test:13
call mtr.add_suppression("MySQL is trying to drop table");
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:5
CREATE TABLE t1 (
    c1 INT PRIMARY KEY,
    c2 VARCHAR(50),
    c3 VARCHAR(50),
    c4 VARCHAR(50)
);
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:12
INSERT INTO t1 (c1, c2, c3, c4)
VALUES
    (1, 'AAA_2', 'AAA_3', 'AAA_4'),
    (2, 'BBB_2', 'BBB_3', 'BBB_4'),
    (3, 'CCC_2', 'CCC_3', 'CCC_4'),
    (4, 'DDD_2', 'DDD_3', 'DDD_4'),
    (5, 'EEE_2', 'EEE_3', 'EEE_4');
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:23
SELECT n_rows, database_name, table_name FROM mysql.innodb_table_stats WHERE table_name IN ('t1') ;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:25
ALTER TABLE t1 ADD COLUMN c5 VARCHAR(15), ALGORITHM = COPY;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:28
ALTER TABLE t1 DROP COLUMN c5, ALGORITHM = COPY;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:37
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY (c4), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:40
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY (c1), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:43
ALTER TABLE t1 ADD COLUMN c5 VARCHAR(15), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:46
ALTER TABLE t1 DROP COLUMN c5, ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:60
INSERT INTO t2 (c1, c2, c3, c4)
VALUES
    (1, 'AAA_2', 'AAA_3', 'AAA_4'),
    (2, 'BBB_2', 'BBB_3', 'BBB_4'),
    (3, 'CCC_2', 'CCC_3', 'CCC_4'),
    (4, 'DDD_2', 'DDD_3', 'DDD_4'),
    (5, 'EEE_2', 'EEE_3', 'EEE_4'),
    (6, 'FFF_2', 'DDD_3', 'DDD_4'),
    (7, 'GGG_2', 'DDD_3', 'DDD_4'),
    (8, 'HHH_2', 'DDD_3', 'DDD_4'),
    (9, 'III_2', 'DDD_3', 'DDD_4'),
    (10, 'JJJ_2', 'DDD_3', 'DDD_4'),
    (13, 'KKK_2', 'DDD_3', 'DDD_4'),
    (20, 'LLL_2', 'DDD_3', 'DDD_4');
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:76
SELECT n_rows, database_name, table_name FROM mysql.innodb_table_stats WHERE table_name LIKE '%t2%';
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:78
ALTER TABLE t2 ADD COLUMN c5 VARCHAR(15), ALGORITHM = COPY;
--#
-- source: suite/innodb/t/stats_post_alter_copy.test:81
ALTER TABLE t2 DROP COLUMN c5, ALGORITHM = COPY;
--#
-- source: suite/innodb/t/stored_fk.test:5
create table t2(f1 int, f2 int as(f1) stored,
		foreign key(f1) references t1(f1) on delete cascade)engine=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:9
create table t2(f1 int not null, f2 int as (f1) virtual,
		foreign key(f1) references t1(f1) on update cascade)engine=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:14
alter table t2 add column f3 int as (f1) stored, add column f4 int as (f1) virtual;
--#
-- source: suite/innodb/t/stored_fk.test:19
create table t2(f1 int not null, f2 int as (f1) stored);
--#
-- source: suite/innodb/t/stored_fk.test:21
alter table t2 add foreign key(f1) references t1(f1) on update cascade, algorithm=copy;
--#
-- source: suite/innodb/t/stored_fk.test:29
alter table t2 add foreign key(f1) references t1(f1) on update cascade, algorithm=inplace;
--#
-- source: suite/innodb/t/stored_fk.test:34
create table t2(f1 int not null,
		foreign key(f1) references t1(f1) on update cascade)engine=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:37
alter table t2 add column f2 int as (f1) stored, algorithm=inplace;
--#
-- source: suite/innodb/t/stored_fk.test:49
DROP TABLE IF EXISTS s,t;
--#
-- source: suite/innodb/t/stored_fk.test:53
CREATE TABLE s (a INT, b INT GENERATED ALWAYS AS (0) STORED,  c INT,
		d INT GENERATED ALWAYS AS (0) VIRTUAL, e INT) ENGINE=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:56
CREATE TABLE t (a INT) ENGINE=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:60
ALTER TABLE s ADD CONSTRAINT c FOREIGN KEY (e) REFERENCES t(a) ON UPDATE SET null;
--#
-- source: suite/innodb/t/stored_fk.test:62
ALTER  TABLE t ADD PRIMARY KEY(a);
--#
-- source: suite/innodb/t/stored_fk.test:66
DROP TABLE s,t;
--#
-- source: suite/innodb/t/stored_fk.test:68
CREATE TABLE s (a INT GENERATED ALWAYS AS (0) VIRTUAL,
		b INT GENERATED ALWAYS AS (0) STORED,  c INT) ENGINE=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:75
ALTER TABLE s ADD CONSTRAINT c FOREIGN KEY (c) REFERENCES t(a) ON UPDATE SET null;
--#
-- source: suite/innodb/t/stored_fk.test:83
CREATE TABLE s (a INT,  b INT GENERATED ALWAYS AS (0) STORED) ENGINE=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:85
CREATE TABLE t (a INT PRIMARY KEY) ENGINE=innodb;
--#
-- source: suite/innodb/t/stored_fk.test:87
ALTER TABLE s ADD CONSTRAINT c FOREIGN KEY (a) REFERENCES t(a) ON UPDATE SET null;
--#
-- source: suite/innodb/t/stored_fk.test:91
CREATE TABLE s (a INT, b INT) ENGINE=innodb;
--#
-- source: suite/innodb/t/strict_checksum.test:15
create table t1(f1 int not null primary key)engine=innodb;
--#
-- source: suite/innodb/t/strict_checksum.test:34
insert into t1 values(4),(5),(6);
--#
-- source: suite/innodb/t/strict_checksum.test:48
insert into t1 values(7),(8),(9);
--#
-- source: suite/innodb/t/strict_mode.test:10
set innodb_strict_mode = 0;
--#
-- source: suite/innodb/t/strict_mode.test:13
create table t1 (id int auto_increment primary key,
v varchar(32),
col1 text,
col2 text,
col3 text,
col4 text,
col5 text,
col6 text,
col7 text,
col8 text,
col9 text,
col10 text,
col11 text,
col12 text,
col13 text,
col14 text,
col15 text,
col16 text,
col17 text,
col18 text,
col19 text,
col20 text,
col21 text,
col22 text,
col23 text,
col24 text,
col25 text,
col26 text,
col27 text,
col28 text,
col29 text,
col30 text,
col31 text,
col32 text,
col33 text,
col34 text,
col35 text,
col36 text,
col37 text,
col38 text,
col39 text,
col40 text,
col41 text,
col42 text,
col43 text,
col44 text,
col45 text,
col46 text,
col47 text,
col48 text,
col49 text,
col50 text,
col51 text,
col52 text,
col53 text,
col54 text,
col55 text,
col56 text,
col57 text,
col58 text,
col59 text,
col60 text,
col61 text,
col62 text,
col63 text,
col64 text,
col65 text,
col66 text,
col67 text,
col68 text,
col69 text,
col70 text,
col71 text,
col72 text,
col73 text,
col74 text,
col75 text,
col76 text,
col77 text,
col78 text,
col79 text,
col80 text,
col81 text,
col82 text,
col83 text,
col84 text,
col85 text,
col86 text,
col87 text,
col88 text,
col89 text,
col90 text,
col91 text,
col92 text,
col93 text,
col94 text,
col95 text,
col96 text,
col97 text,
col98 text,
col99 text,
col100 text,
col101 text,
col102 text,
col103 text,
col104 text,
col105 text,
col106 text,
col107 text,
col108 text,
col109 text,
col110 text,
col111 text,
col112 text,
col113 text,
col114 text,
col115 text,
col116 text,
col117 text,
col118 text,
col119 text,
col120 text,
col121 text,
col122 text,
col123 text,
col124 text,
col125 text,
col126 text,
col127 text,
col128 text,
col129 text,
col130 text,
col131 text,
col132 text,
col133 text,
col134 text,
col135 text,
col136 text,
col137 text,
col138 text,
col139 text,
col140 text,
col141 text,
col142 text,
col143 text,
col144 text,
col145 text,
col146 text,
col147 text,
col148 text,
col149 text,
col150 text,
col151 text,
col152 text,
col153 text,
col154 text,
col155 text,
col156 text,
col157 text,
col158 text,
col159 text,
col160 text,
col161 text,
col162 text,
col163 text,
col164 text,
col165 text,
col166 text,
col167 text,
col168 text,
col169 text,
col170 text,
col171 text,
col172 text,
col173 text,
col174 text,
col175 text,
col176 text,
col177 text,
col178 text,
col179 text,
col180 text,
col181 text,
col182 text,
col183 text,
col184 text,
col185 text,
col186 text,
col187 text,
col188 text,
col189 text,
col190 text,
col191 text,
col192 text,
col193 text,
col194 text,
col195 text,
col196 text,
col197 text,
col198 text,
col199 text,
col200 text,
col201 text,
col202 text,
col203 text,
col204 text,
col205 text,
col206 text,
col207 text,
col208 text,
col209 text,
col210 text,
col211 text,
col212 text,
col213 text,
col214 text,
col215 text,
col216 text,
col217 text,
col218 text,
col219 text,
col220 text,
col221 text,
col222 text,
col223 text,
col224 text,
col225 text,
col226 text,
col227 text,
col228 text
) ENGINE=InnoDB ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/strict_mode.test:245
set innodb_strict_mode = 1;
--#
-- source: suite/innodb/t/strict_mode.test:249
alter table t1 engine=InnoDB;
--#
-- source: suite/innodb/t/subpartition.test:1
SET @file_per_table=@@global.innodb_file_per_table;
--#
-- source: suite/innodb/t/subpartition.test:27
SHOW CREATE TABLE subpartitioned;
--#
-- source: suite/innodb/t/subpartition.test:39
ALTER TABLE subpartitioned DROP PARTITION p3;
--#
-- source: suite/innodb/t/subpartition.test:43
DROP TABLE subpartitioned;
--#
-- source: suite/innodb/t/subpartition.test:53
SHOW CREATE TABLE partitioned;
--#
-- source: suite/innodb/t/subpartition.test:55
DROP TABLE partitioned;
--#
-- source: suite/innodb/t/subpartition.test:60
DATA DIRECTORY '$MYSQL_TMP_DIR/table'
PARTITION BY RANGE (a)
SUBPARTITION BY HASH (a) SUBPARTITIONS 2
(PARTITION p0 VALUES LESS THAN (0) DATA DIRECTORY '$MYSQL_TMP_DIR/partition'
 (SUBPARTITION sp0 DATA DIRECTORY '$MYSQL_TMP_DIR/subpartition',
  SUBPARTITION sp1),
 PARTITION p1 VALUES LESS THAN (16)
 TABLESPACE innodb_file_per_table DATA DIRECTORY '$MYSQL_TMP_DIR/partition'
 (SUBPARTITION sp2,
  SUBPARTITION sp3 DATA DIRECTORY '$MYSQL_TMP_DIR/subpartition'),
 PARTITION p2 VALUES LESS THAN (256)
 (SUBPARTITION sp4 DATA DIRECTORY '$MYSQL_TMP_DIR/subpartition',
  SUBPARTITION sp5));
--#
-- source: suite/innodb/t/subpartition.test:130
DATA DIRECTORY '$MYSQL_TMP_DIR/table'
PARTITION BY RANGE (a)
(PARTITION p0 VALUES LESS THAN (0) TABLESPACE innodb_file_per_table,
 PARTITION p1 VALUES LESS THAN (16)
 TABLESPACE innodb_file_per_table DATA DIRECTORY '$MYSQL_TMP_DIR/partition',
 PARTITION p2 VALUES LESS THAN (256));
--#
-- source: suite/innodb/t/table_compress.test:33
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB";
--#
-- source: suite/innodb/t/table_compress.test:56
SET DEBUG='+d,ignore_punch_hole';
--#
-- source: suite/innodb/t/table_compress.test:69
INSERT INTO t1 VALUES(1),(2),(3),(4);
--#
-- source: suite/innodb/t/table_compress.test:74
CREATE TABLE t2(c1 INT PRIMARY KEY) COMPRESSION="LZ4";
--#
-- source: suite/innodb/t/table_compress.test:76
INSERT INTO t2 VALUES(1),(2),(3),(4);
--#
-- source: suite/innodb/t/table_compress.test:77
FLUSH TABLES t2 WITH READ LOCK;
--#
-- source: suite/innodb/t/table_compress.test:81
SELECT TABLE_NAME, CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 't1' OR TABLE_NAME = 't2' ORDER BY TABLE_NAME;
--#
-- source: suite/innodb/t/table_compress.test:82
SELECT NAME,ROW_FORMAT,SPACE_TYPE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME LIKE 'test/t%' ORDER BY NAME;
--#
-- source: suite/innodb/t/table_compress.test:129
CREATE TABLE test2.t2 LIKE t1;
--#
-- source: suite/innodb/t/table_compress.test:130
INSERT INTO test2.t2 SELECT * FROM t1;
--#
-- source: suite/innodb/t/table_compress.test:131
CREATE TABLE test2.t3 AS SELECT * FROM t1;
--#
-- source: suite/innodb/t/table_compress.test:133
SELECT TABLE_SCHEMA, TABLE_NAME, CREATE_OPTIONS FROM INFORMATION_SCHEMA.TABLES
       WHERE TABLE_NAME = 't2' OR TABLE_NAME = 't3' ORDER BY TABLE_SCHEMA, TABLE_NAME;
--#
-- source: suite/innodb/t/table_compress.test:135
SELECT NAME,ROW_FORMAT,SPACE_TYPE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
       WHERE NAME LIKE 'test%/t%' ORDER BY NAME;
--#
-- source: suite/innodb/t/table_compress.test:139
SHOW CREATE TABLE test2.t2;
--#
-- source: suite/innodb/t/table_compress.test:140
SHOW CREATE TABLE test2.t3;
--#
-- source: suite/innodb/t/table_compress.test:144
DROP TABLE test2.t2;
--#
-- source: suite/innodb/t/table_compress.test:145
DROP TABLE test2.t3;
--#
-- source: suite/innodb/t/table_compress.test:151
ALTER TABLE t1 COMPRESSION='';
--#
-- source: suite/innodb/t/table_compress.test:157
SELECT NAME,ROW_FORMAT,SPACE_TYPE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME = 'test/t1';
--#
-- source: suite/innodb/t/table_compress.test:159
ALTER TABLE t1 COMPRESSION='LZ4';
--#
-- source: suite/innodb/t/table_compress.test:167
ALTER TABLE t1 COMPRESSION='NONE';
--#
-- source: suite/innodb/t/table_compress.test:195
SET @long_str = REPEAT('ZLIB', 32768);
--#
-- source: suite/innodb/t/table_compress.test:196
SET @s = CONCAT('CREATE TABLE t1(c1 INT) ENGINE=InnoDB, COMPRESSION="', @long_str, '"');
--#
-- source: suite/innodb/t/table_compress.test:197
PREPARE stmt from @s;
--#
-- source: suite/innodb/t/table_compress.test:212
CREATE TEMPORARY TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB";
--#
-- source: suite/innodb/t/table_compress.test:217
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB" TABLESPACE=s1;
--#
-- source: suite/innodb/t/table_compress.test:222
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB" TABLESPACE=innodb_system;
--#
-- source: suite/innodb/t/table_compress.test:227
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB" TABLESPACE=innodb_temporary;
--#
-- source: suite/innodb/t/table_compress.test:232
CREATE TEMPORARY TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB" TABLESPACE=innodb_temporary;
--#
-- source: suite/innodb/t/table_compress.test:238
CREATE TABLE t1(C1 INT) ENGINE=InnoDB COMPRESSION="zlib";
--#
-- source: suite/innodb/t/table_compress.test:241
CREATE TABLE t1(C1 INT) ENGINE=InnoDB COMPRESSION="blah";
--#
-- source: suite/innodb/t/table_compress.test:247
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB" ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/table_compress.test:252
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION="ZLIB" KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb/t/table_compress.test:258
ALTER TABLE t1 TABLESPACE=s1;
--#
-- source: suite/innodb/t/table_compress.test:263
ALTER TABLE t1 COMPRESSION="LZ4" TABLESPACE=s1;
--#
-- source: suite/innodb/t/table_compress.test:273
ALTER TABLE t1 COMPRESSION="ZLIB" ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/table_compress.test:278
ALTER TABLE t1 COMPRESSION="ZLIB" KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb/t/table_compress.test:283
ALTER TABLE t1 COMPRESSION='abcdefghijklmnopqrstuvwxyz';
--#
-- source: suite/innodb/t/table_compress.test:421
CREATE TABLE t1 (a INT) ENGINE=INNODB ROW_FORMAT=DYNAMIC COMPRESSION='ZLIB';
--#
-- source: suite/innodb/t/table_compress.test:434
SET DEBUG='-d,ignore_punch_hole';
--#
-- source: suite/innodb/t/table_compress.test:435
SET DEBUG='-d,ignore_punch_hole_size';
--#
-- source: suite/innodb/t/table_encrypt_1.test:15
call mtr.add_suppression("\\[ERROR\\] .* Encryption can't find master key, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_1.test:21
call mtr.add_suppression("\\[ERROR\\] .* Tablespace [0-9]+, name 'test.*t1', unable to open file '.*test.*t1.ibd' - Data structure corruption");
--#
-- source: suite/innodb/t/table_encrypt_1.test:22
call mtr.add_suppression("\\[ERROR\\] .* Encryption information in datafile: .* can't be decrypted, please confirm the keyfile is match and keyring plugin is loaded");
--#
-- source: suite/innodb/t/table_encrypt_1.test:23
call mtr.add_suppression("\\[ERROR\\] .* ibd can't be decrypted, please confirm the keyfile is match and keyring plugin is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_1.test:43
CREATE TABLE t1(c int) ENCRYPTION="Y" tablespace innodb_system;
--#
-- source: suite/innodb/t/table_encrypt_1.test:45
CREATE TABLE t1(c int) ENCRYPTION="N" tablespace innodb_system;
--#
-- source: suite/innodb/t/table_encrypt_1.test:51
CREATE TEMPORARY TABLE t1(c int) ENCRYPTION="Y";
--#
-- source: suite/innodb/t/table_encrypt_1.test:54
CREATE TEMPORARY TABLE t1(c int) ENCRYPTION="N";
--#
-- source: suite/innodb/t/table_encrypt_1.test:59
CREATE TABLE t1(c int) ENCRYPTION="R" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_1.test:86
ALTER TABLE t1 ENCRYPTION="N", algorithm=inplace;
--#
-- source: suite/innodb/t/table_encrypt_1.test:90
ALTER TABLE t1 TABLESPACE=`innodb_system`;
--#
-- source: suite/innodb/t/table_encrypt_1.test:93
ALTER TABLE t1 ENCRYPTION="N", algorithm=copy;
--#
-- source: suite/innodb/t/table_encrypt_1.test:99
CREATE TABLE t1 (c1 int) ENCRYPTION='N';
--#
-- source: suite/innodb/t/table_encrypt_1.test:102
ALTER TABLE t1 ENCRYPTION='P',algorithm=copy;
--#
-- source: suite/innodb/t/table_encrypt_1.test:104
ALTER TABLE t1 ADD KEY k1 (c1) ,algorithm=inplace;
--#
-- source: suite/innodb/t/table_encrypt_1.test:108
ALTER TABLE t1 ENCRYPTION='Y',algorithm=inplace;
--#
-- source: suite/innodb/t/table_encrypt_1.test:114
CREATE TABLE t1(c1 INT PRIMARY KEY) COMPRESSION = "ZLIB" ENCRYPTION = "Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_1.test:118
INSERT INTO t1 VALUES(0), (1), (2), (3), (4), (5), (6), (7), (8), (9);
--#
-- source: suite/innodb/t/table_encrypt_1.test:136
CREATE TABLE t1(c1 int null)  ENCRYPTION='Y' ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/table_encrypt_1.test:157
CREATE TABLE t1(c1 INT PRIMARY KEY, g geometry not null, spatial index(g)) ENCRYPTION = "Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_1.test:160
INSERT INTO t1 VALUES(0, POINT(0, 0));
--#
-- source: suite/innodb/t/table_encrypt_1.test:161
INSERT INTO t1 VALUES(1, POINT(1, 1));
--#
-- source: suite/innodb/t/table_encrypt_1.test:162
INSERT INTO t1 VALUES(2, POINT(2, 2));
--#
-- source: suite/innodb/t/table_encrypt_1.test:163
INSERT INTO t1 VALUES(3, POINT(3, 3));
--#
-- source: suite/innodb/t/table_encrypt_1.test:164
INSERT INTO t1 VALUES(4, POINT(4, 4));
--#
-- source: suite/innodb/t/table_encrypt_1.test:165
INSERT INTO t1 VALUES(5, POINT(5, 5));
--#
-- source: suite/innodb/t/table_encrypt_1.test:166
INSERT INTO t1 VALUES(6, POINT(6, 6));
--#
-- source: suite/innodb/t/table_encrypt_1.test:167
INSERT INTO t1 VALUES(7, POINT(7, 7));
--#
-- source: suite/innodb/t/table_encrypt_1.test:168
INSERT INTO t1 VALUES(8, POINT(8, 8));
--#
-- source: suite/innodb/t/table_encrypt_1.test:169
INSERT INTO t1 VALUES(9, POINT(9, 9));
--#
-- source: suite/innodb/t/table_encrypt_1.test:176
SELECT c1, ST_AsText(g) FROM t1 ORDER BY c1 LIMIT 10;
--#
-- source: suite/innodb/t/table_encrypt_1.test:193
ALTER TABLE t1 COMPRESSION='zlib';
--#
-- source: suite/innodb/t/table_encrypt_1.test:197
ALTER TABLE t1 ENCRYPTION='Y',ALGORITHM=COPY;
--#
-- source: suite/innodb/t/table_encrypt_2.test:135
SELECT TABLE_SCHEMA, TABLE_NAME, CREATE_OPTIONS
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME like '%encrypted%'
  ORDER BY TABLE_NAME;
--#
-- source: suite/innodb/t/table_encrypt_3.test:9
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Encryption can't find master key, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_3.test:10
call mtr.add_suppression("Can't generate new master key for tablespace encryption, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_3.test:11
call mtr.add_suppression("The error means that another program is using InnoDB's files");
--#
-- source: suite/innodb/t/table_encrypt_3.test:12
call mtr.add_suppression("Operating system error number .* in a file operation");
--#
-- source: suite/innodb/t/table_encrypt_3.test:13
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] Check keyring fail, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_3.test:27
DROP TABLE IF EXISTS t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:31
CREATE TABLE t_encrypt(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:49
DROP TABLE IF EXISTS tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:56
CREATE TABLE tde_db.t_encrypt(c4 JSON ,
                       c5 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_a')) STORED,
                       c6 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_b')) VIRTUAL,
                       c7 POINT NOT NULL SRID 0,
                       spatial INDEX idx2 (c7)
                       )  ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:63
SHOW CREATE TABLE tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:64
INSERT INTO tde_db.t_encrypt(c4,c7) VALUES('{ "key_a": 1, "key_b": 2, "key_c": 3 }',ST_GeomFromText('POINT(383293632 1754448)'));
--#
-- source: suite/innodb/t/table_encrypt_3.test:65
INSERT INTO tde_db.t_encrypt(c4,c7) select c4,c7 from tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:67
SELECT c4,c5,ST_AsText(c7) FROM tde_db.t_encrypt LIMIT 10;
--#
-- source: suite/innodb/t/table_encrypt_3.test:68
SELECT c4,c5,c6,ST_AsText(c7) FROM tde_db.t_encrypt LIMIT 10;
--#
-- source: suite/innodb/t/table_encrypt_3.test:76
LOCK TABLES tde_db.t_encrypt WRITE;
--#
-- source: suite/innodb/t/table_encrypt_3.test:80
SHOW OPEN TABLES LIKE 't_encrypt';
--#
-- source: suite/innodb/t/table_encrypt_3.test:118
DROP TABLE IF EXISTS tde_db.t_encrypt_1;
--#
-- source: suite/innodb/t/table_encrypt_3.test:127
CREATE TABLE tde_db.t_encrypt(c1 INT, c2 char(20), c3 BLOB) ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:129
CREATE TABLE tde_db.t_encrypt_1(c1 INT, c2 char(20)) ENCRYPTION="Yes" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:130
CREATE TABLE tde_db.t_encrypt_1(c1 INT, c2 char(20)) ENCRYPTION="y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:131
DROP TABLE tde_db.t_encrypt_1;
--#
-- source: suite/innodb/t/table_encrypt_3.test:132
CREATE TABLE tde_db.t_encrypt_1(c1 INT, c2 char(20),c3 BLOB) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:135
INSERT INTO tde_db.t_encrypt VALUES(0, "aaaaa",repeat('A', 20000));
--#
-- source: suite/innodb/t/table_encrypt_3.test:136
INSERT INTO tde_db.t_encrypt select * from tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:143
SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt LIMIT 10;
--#
-- source: suite/innodb/t/table_encrypt_3.test:145
INSERT INTO tde_db.t_encrypt_1 SELECT * FROM tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:146
SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt_1 LIMIT 10;
--#
-- source: suite/innodb/t/table_encrypt_3.test:147
SELECT COUNT(*) FROM tde_db.t_encrypt_1;
--#
-- source: suite/innodb/t/table_encrypt_3.test:154
SELECT COUNT(*) FROM tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:159
DROP TABLE tde_db.t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_3.test:201
CREATE TABLE tde_db.t_encrypt (a int, b text) ENCRYPTION="Y" TABLESPACE=`s_alt1` ENGINE=InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:206
CREATE TEMPORARY TABLE tde_db.t_encrypt (a int, b text) ENCRYPTION="Y" ENGINE=InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_3.test:211
CREATE TABLE tde_db.t_encrypt_myisam (a int, b text) ENCRYPTION="Y" ENGINE=MyISAM;
--#
-- source: suite/innodb/t/table_encrypt_4.test:12
call mtr.add_suppression("Trying to import a encrypted tablespace, but could not get encryption information from .cfp file");
--#
-- source: suite/innodb/t/table_encrypt_4.test:15
call mtr.add_suppression("'delete' returned OS error 7");
--#
-- source: suite/innodb/t/table_encrypt_4.test:17
call mtr.add_suppression("Table is not in an encrypted tablespace, but the data file intended for import is an encrypted tablespace");
--#
-- source: suite/innodb/t/table_encrypt_4.test:171
SET SESSION DEBUG="+d, fsp_header_rotate_encryption_failure";
--#
-- source: suite/innodb/t/table_encrypt_6.test:10
call mtr.add_suppression(".*Encryption can't find master key.*");
--#
-- source: suite/innodb/t/table_encrypt_6.test:11
call mtr.add_suppression(".*Encryption information in datafile.*");
--#
-- source: suite/innodb/t/table_encrypt_6.test:50
SET DEBUG='+d,os_block_cache_busy';
--#
-- source: suite/innodb/t/table_encrypt_6.test:70
SET DEBUG='-d,os_block_cache_busy';
--#
-- source: suite/innodb/t/table_encrypt_debug.test:39
SELECT NAME,OPTIONS FROM mysql.tablespaces WHERE OPTIONS LIKE '%encryption=Y%';
--#
-- source: suite/innodb/t/table_encrypt_debug.test:40
SET debug='-d,skip_dd_table_access_check';
--#
-- source: suite/innodb/t/table_encrypt_debug.test:45
SET SESSION DEBUG="+d,ib_encryption_rotate_crash";
--#
-- source: suite/innodb/t/table_encrypt_debug.test:47
CREATE TABLE tde_db.t1(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:51
SHOW CREATE TABLE tde_db.t1;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:52
INSERT INTO tde_db.t1 VALUES(0, "aaaaa");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:53
INSERT INTO tde_db.t1 VALUES(1, "bbbbb");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:54
INSERT INTO tde_db.t1 VALUES(2, "ccccc");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:55
INSERT INTO tde_db.t1 VALUES(3, "ddddd");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:63
SET SESSION DEBUG="-d,ib_encryption_rotate_crash";
--#
-- source: suite/innodb/t/table_encrypt_debug.test:71
INSERT INTO tde_db.t1 VALUES(4, "eeeee");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:72
SELECT * FROM tde_db.t1 ORDER BY c1;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:75
CREATE TABLE tde_db.t2(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:76
SHOW CREATE TABLE tde_db.t2;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:80
INSERT INTO tde_db.t2 VALUES(0, "aaaaa");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:81
INSERT INTO tde_db.t2 VALUES(1, "bbbbb");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:102
INSERT INTO tde_db.t1 VALUES(5, "fffff");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:104
SELECT * FROM tde_db.t2 ORDER BY c1;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:108
SELECT * FROM tde_db.t1 ORDER BY c1 ;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:115
SELECT * FROM tde_db.t2 ORDER BY c1 ;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:117
DROP TABLE tde_db.t2;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:128
SET SESSION DEBUG="+d,ib_crash_during_create_for_encryption";
--#
-- source: suite/innodb/t/table_encrypt_debug.test:134
SET SESSION DEBUG="-d,ib_crash_during_create_for_encryption";
--#
-- source: suite/innodb/t/table_encrypt_debug.test:140
SELECT * FROM tde_db.t1 ORDER BY c1 LIMIT 5;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:141
INSERT INTO tde_db.t1 VALUES(6, "ggggg");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:144
SELECT * FROM tde_db.t2;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:157
ALTER TABLE tde_db.t1 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:162
SET SESSION DEBUG="+d,ib_crash_during_decrypt_page";
--#
-- source: suite/innodb/t/table_encrypt_debug.test:168
SET SESSION DEBUG="-d,ib_crash_during_decrypt_page";
--#
-- source: suite/innodb/t/table_encrypt_debug.test:171
INSERT INTO tde_db.t1 VALUES(7, "hhhhh");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:174
DROP TABLE tde_db.t1;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:195
CREATE TABLE tde_db.test_tbl(c1 int) ENCRYPTION="Y" ENGINE=InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:207
SELECT COUNT(*) FROM tde_db.test_tbl;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:209
DROP TABLE tde_db.test_tbl;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:227
CREATE TABLE test.t1(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:231
call mtr.add_suppression("\\[Warning\\].* Can't generate new master key for tablespace encryption, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:232
call mtr.add_suppression("\\[Warning\\].* Cannot calculate statistics for table .* because the \.ibd file is missing");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:233
call mtr.add_suppression("\\[Warning\\].* Database page corruption or a failed file read of page");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:234
call mtr.add_suppression("\\[Warning\\].* does not exist in the InnoDB internal data dictionary though MySQL is trying to drop it");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:236
call mtr.add_suppression("\\[Warning\\].* Tablespace for table `tde_db`.`t1` is set as discarded");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:237
call mtr.add_suppression("\\[ERROR\\].* Encryption algorithm support missing:");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:238
call mtr.add_suppression("\\[ERROR\\].* Encryption can't find master key, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:239
call mtr.add_suppression("\\[ERROR\\].* The table .* doesn't have a corresponding tablespace, it was discarded.");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:240
call mtr.add_suppression("\\[Warning\\].* Encryption key missing: space_id=");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:241
call mtr.add_suppression("\\[Warning\\].* Decrypting a page in doublewrite file failed: space_id=");
--#
-- source: suite/innodb/t/table_encrypt_fts.test:32
CREATE TABLE t1 (id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
                 C1 TEXT(500),
                 C2 VARCHAR(200),
                 C3 VARCHAR(200)) ENCRYPTION='N' ENGINE=InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_fts.test:47
CREATE FULLTEXT INDEX idx ON t1(C1);
--#
-- source: suite/innodb/t/table_encrypt_fts.test:61
ALTER TABLE t1 ENCRYPTION='Y';
--#
-- source: suite/innodb/t/table_encrypt_kill.test:18
call mtr.add_suppression("does not exist in the InnoDB internal data dictionary though MySQL is trying to drop it");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:19
call mtr.add_suppression("Can't generate new master key for tablespace encryption, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:20
call mtr.add_suppression("Operating system error number");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:21
call mtr.add_suppression("The error means the system cannot find the path specified");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:22
call mtr.add_suppression("If you are installing InnoDB, remember that you must create directories yourself, InnoDB does not create them");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:23
call mtr.add_suppression("Could not find a valid tablespace file");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:24
call mtr.add_suppression("Ignoring tablespace");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:25
call mtr.add_suppression("Failed to find tablespace for table");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:26
call mtr.add_suppression("Cannot create keyring directory");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:27
call mtr.add_suppression("\\[Warning\\] .* Please refer to .* for how to resolve the issue");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:28
call mtr.add_suppression("\\[Warning\\] .* Database page corruption or a failed file read of page");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:29
call mtr.add_suppression("\\[Warning\\] .* Cannot calculate statistics for table");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:31
call mtr.add_suppression("\\[ERROR\\] .* Table tde_db/t_encrypt.* in the InnoDB data dictionary has tablespace id .*, but tablespace with that id or name does not exist");
--#
-- source: suite/innodb/t/table_encrypt_kill.test:44
DROP TABLE IF EXISTS tde_db. t_encrypt;
--#
-- source: suite/innodb/t/table_encrypt_kill.test:53
CREATE TABLE tde_db.t_encrypt(c2 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       c3 CHAR(255) Default 'No text',
                       c4 JSON,
                       c5 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_a')) STORED,
                       c6 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_b')) VIRTUAL,
                       c7 POINT NOT NULL SRID 0,
                       spatial INDEX idx2 (c7)
                       ) ENCRYPTION="Y"  ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_kill.test:62
CREATE TABLE tde_db.t_non_encrypt(c2 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
                       c3 CHAR(255) Default 'No text',
                       c4 JSON,
                       c5 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_a')) STORED,
                       c6 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_b')) VIRTUAL,
                       c7 POINT NOT NULL SRID 0,
                       spatial INDEX idx2 (c7)
                       )  ENGINE = InnoDB;
--#
-- source: suite/innodb/t/table_options.test:14
SELECT options FROM mysql.tables WHERE name LIKE "%t1%";
--#
-- source: suite/innodb/t/table_options.test:22
ALTER TABLE t1 ADD b VARCHAR(20), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:50
call mtr.add_suppression("\\[Error\\] \\[[^]]*\\] \\[[^]]*\\] Encryption can't find master key, please check the keyring is loaded.");
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:87
CREATE TABLE t1(c int) ENCRYPTION="Y" tablespace innodb_system ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:100
CREATE TABLE t1(c1 INT, c2 char(20)) ENCRYPTION="N" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:107
CREATE TABLE t1(c int) ENCRYPTION="N" tablespace innodb_system ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:137
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=y;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:139
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=Y;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:141
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=n;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:143
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=N;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:145
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=1;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:147
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=0;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:149
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=null;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:153
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=TRUE;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:155
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=True;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:161
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=true;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:163
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=FALSE;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:167
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=False;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:171
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=false;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:175
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' engine=INNODB encryption=-1;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:220
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME='encrypt_ts';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:262
ALTER TABLESPACE encrypt_ts ENCRYPTION=1;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:264
ALTER TABLESPACE encrypt_ts ENCRYPTION=0;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:266
ALTER TABLESPACE encrypt_ts ENCRYPTION=TRUE;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:270
ALTER TABLESPACE encrypt_ts ENCRYPTION=True;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:274
ALTER TABLESPACE encrypt_ts ENCRYPTION=true;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:278
ALTER TABLESPACE encrypt_ts ENCRYPTION=FALSE;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:282
ALTER TABLESPACE encrypt_ts ENCRYPTION=False;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:286
ALTER TABLESPACE encrypt_ts ENCRYPTION=false;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:290
ALTER TABLESPACE encrypt_ts ENCRYPTION=null;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:292
ALTER TABLESPACE encrypt_ts ENCRYPTION=n;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:294
ALTER TABLESPACE encrypt_ts ENCRYPTION=N;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:296
ALTER TABLESPACE encrypt_ts ENCRYPTION=y;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:300
ALTER TABLESPACE encrypt_ts ENCRYPTION=-1;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:397
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME='test/t1';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:398
SELECT TABLE_SCHEMA,TABLE_NAME,ENGINE,CREATE_OPTIONS FROM information_schema.tables WHERE TABLE_NAME="t1";
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:400
ALTER TABLE t1 encryption="N";
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:410
ALTER TABLE t1 encryption="Y";
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:417
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE=innodb_file_per_table ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:428
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE=innodb_file_per_table ENCRYPTION="N" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:438
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE=encrypt_ts ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:445
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE=encrypt_ts ENCRYPTION='Y' ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:454
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE encrypt_ts ENCRYPTION="Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:457
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE encrypt_ts ENCRYPTION="N" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:460
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE encrypt_ts ENCRYPTION="R" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:464
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE encrypt_ts ENCRYPTION='Y' ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:465
ALTER TABLE t1 encryption='Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:467
ALTER TABLE t1 encryption='N';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:469
ALTER TABLE t1 encryption='R';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:486
CREATE TABLE t1(c1 INT, c2 char(20)) TABLESPACE encrypt_ts ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:499
CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:545
CREATE TABLE t1(c2 char(100) , FULLTEXT INDEX `idx1` (c2)) ENGINE=InnoDB
  tablespace=encrypt_ts ENCRYPTION='Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:548
ALTER TABLE t1 ADD COLUMN c4 CHAR(20);
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:557
ALTER TABLESPACE encrypt_ts ENCRYPTION="N", algorithm=copy;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:559
ALTER TABLESPACE encrypt_ts ENCRYPTION="N", algorithm=inplace;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:562
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' ENCRYPTION="N", algorithm=copy;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:564
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' ENCRYPTION="N", algorithm=inplace;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:572
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' COMPRESSION = "ZLIB" ENCRYPTION = "Y" ENGINE = InnoDB;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:575
ALTER TABLESPACE encrypt_ts COMPRESSION = "ZLIB";
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:596
CREATE TABLESPACE encrypt_ts  ENCRYPTION='Y' ADD DATAFILE 'encrypt_ts.ibd' ENGINE = InnoDB AUTOEXTEND_SIZE = 10M
MAX_SIZE = 100M NODEGROUP = 5 WAIT  COMMENT = 'TABLESPACE ENCRYPTION' INITIAL_SIZE = 100M EXTENT_SIZE = 100M;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:645
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES where NAME='encrypt_ts_renamed';
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:658
CREATE PROCEDURE populate_t1()
BEGIN
        DECLARE i int DEFAULT 1;
        START TRANSACTION;
        WHILE (i <= 10) DO
                INSERT INTO t1 VALUES (i,CONCAT('a', i));
                SET i = i + 1;
        END WHILE;
        COMMIT;
END|
DELIMITER ;|
--error ER_ILLEGAL_HA_CREATE_OPTION
CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y' ROW_FORMAT=COMPRESSED;
SHOW WARNINGS;

--error ER_ILLEGAL_HA
CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y' ROW_FORMAT=FIXED;

CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y' ROW_FORMAT=DYNAMIC;

CALL populate_t1();

DROP TABLE t1;

CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y' ROW_FORMAT=REDUNDANT;

CALL populate_t1();

DROP TABLE t1;

CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y' ROW_FORMAT=COMPACT;

CALL populate_t1();

DROP TABLE t1;
DROP PROCEDURE populate_t1;


--error ER_ILLEGAL_HA_CREATE_OPTION
CREATE TABLE t1(c1 INT, c2 char(20)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y' KEY_BLOCK_SIZE=1;
SHOW WARNINGS;
DROP TABLESPACE encrypt_ts;


SET block_encryption_mode = 'aes-256-cbc';
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' ENGINE = InnoDB ENCRYPTION='Y';

--disable_warnings
DROP DATABASE IF EXISTS tde_db;
CREATE DATABASE tde_db;
CREATE TABLE tde_db.t1(c1 INT PRIMARY KEY, c2 char(50)) ENGINE = InnoDB TABLESPACE encrypt_ts ENCRYPTION='Y';
--enable_warnings

INSERT INTO tde_db.t1 VALUES(0, 'abc');
INSERT INTO tde_db.t1 VALUES(1, 'xyz');
INSERT INTO tde_db.t1 VALUES(2, null);
INSERT INTO tde_db.t1 VALUES(3, null);
SELECT * FROM tde_db.t1 LIMIT 10;
ALTER INSTANCE ROTATE INNODB MASTER KEY;
SELECT * FROM tde_db.t1 LIMIT 10;
DROP DATABASE tde_db;
DROP TABLESPACE encrypt_ts;





--disable_warnings
DROP DATABASE IF EXISTS tde_db;
CREATE DATABASE tde_db;
--enable_warnings
CREATE TABLESPACE encrypt_ts ADD DATAFILE 'encrypt_ts.ibd' ENCRYPTION ='Y' ENGINE=InnoDB;
CREATE TABLE tde_db.t_encrypt(c4 JSON ,
                       c5 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_a')) STORED,
                       c6 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_b')) VIRTUAL,
                       c7 POINT NOT NULL SRID 0,
                       spatial INDEX idx2 (c7)
                       ) ENGINE=InnoDB TABLESPACE=encrypt_ts ENCRYPTION='Y';

SHOW CREATE TABLE tde_db.t_encrypt;
INSERT INTO tde_db.t_encrypt(c4,c7) VALUES('{ "key_a": 1, "key_b": 2, "key_c": 3 }',ST_GeomFromText('POINT(383293632 1754448)'));
INSERT INTO tde_db.t_encrypt(c4,c7) select c4,c7 from tde_db.t_encrypt;

SELECT c4,c5,ST_AsText(c7) FROM tde_db.t_encrypt LIMIT 10;
SELECT c4,c5,c6,ST_AsText(c7) FROM tde_db.t_encrypt LIMIT 10;
SHOW CREATE TABLE tde_db.t_encrypt;








--disable_warnings

DROP TABLE IF EXISTS tde_db.t_encrypt;
--enable_warnings

CREATE TABLE tde_db.t_encrypt(c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY, c2 char(100), c3 BLOB , FULLTEXT INDEX `idx1` (c2)) ENGINE=InnoDB TABLESPACE=encrypt_ts ENCRYPTION='Y';
CREATE TABLE tde_db.t_encrypt1(c11 INT , c22 char(100), c33 BLOB , FULLTEXT INDEX `idx1` (c22)) ENGINE=InnoDB TABLESPACE=encrypt_ts ENCRYPTION='Y';
SHOW CREATE TABLE tde_db.t_encrypt;
SHOW CREATE TABLE tde_db.t_encrypt1;

CREATE TABLE tde_db.t_encrypt2 (f1 INT PRIMARY KEY, f2 CHAR(100),
   FOREIGN KEY (f1) REFERENCES tde_db.t_encrypt(c1) ON UPDATE CASCADE) ENGINE=InnoDB TABLESPACE=encrypt_ts ENCRYPTION='Y';


DELIMITER;
--#
-- source: suite/innodb/t/tablespace_encrypt_1.test:767
CREATE TRIGGER tde_db.trigger_encrypt_table AFTER INSERT ON tde_db.t_encrypt
FOR EACH ROW
begin
        INSERT INTO tde_db.t_encrypt1 SET c11 = NEW.c1*-1,  c22 = NEW.c2 , c33 = NEW.c3;
end|
DELIMITER ;|

INSERT INTO tde_db.t_encrypt(c2,c3) VALUES("transparent tablespace encryption",repeat('A', 200));
INSERT INTO tde_db.t_encrypt(c2,c3) VALUES("general tablespace option",repeat('A', 200));
INSERT INTO tde_db.t_encrypt(c2,c3) VALUES("page level encryption",repeat('A', 200));


INSERT INTO tde_db.t_encrypt2(f1,f2) VALUES(1,"transparent tablespace encryption");
INSERT INTO tde_db.t_encrypt2(f1,f2) VALUES(2,"general tablespace option");

SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt LIMIT 10;


SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt WHERE MATCH c2 AGAINST ('tablespace');
SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt WHERE MATCH c2 AGAINST ('tablespace' IN BOOLEAN MODE);
SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt WHERE MATCH c2 AGAINST ('+tablespace -encryption' IN BOOLEAN MODE);
ALTER TABLE tde_db.t_encrypt DROP INDEX idx1;
SELECT c1,c2,right(c3, 20) FROM tde_db.t_encrypt LIMIT 10;
ALTER TABLE tde_db.t_encrypt ADD COLUMN c4 CHAR(20) DEFAULT 'text';
SELECT c1,c2,right(c3, 20),c4 FROM tde_db.t_encrypt LIMIT 10;


CREATE VIEW tde_db.t_encrypt_view AS SELECT c1,c2 FROM tde_db.t_encrypt;
SELECT c2 FROM tde_db.t_encrypt_view LIMIT 10;
SELECT A.c2,B.c2,right(B.c3,20) FROM tde_db.t_encrypt_view A , tde_db.t_encrypt B WHERE A.c2 = B.c2;
DROP VIEW tde_db.t_encrypt_view;


SELECT c11,c22,right(c33, 20) FROM tde_db.t_encrypt1 LIMIT 10;



--ERROR ER_DUP_ENTRY
INSERT INTO tde_db.t_encrypt2(f1,f2) VALUES(2,"general tablespace option");

--ERROR 1452
INSERT INTO tde_db.t_encrypt2(f1,f2) VALUES(8,"general tablespace option");
SELECT f1,f2 FROM tde_db.t_encrypt2;
UPDATE tde_db.t_encrypt SET c1=10 WHERE c1=1;
SELECT f1,f2 FROM tde_db.t_encrypt2;
DROP DATABASE tde_db;




--disable_warnings
DROP DATABASE IF EXISTS tde_db;
CREATE DATABASE tde_db;
USE tde_db;
DROP TABLE IF EXISTS tde_db.t_encrypt;

--enable_warnings
CREATE TABLE tde_db.t_encrypt  (c2 INT NOT NULL AUTO_INCREMENT ,c3 VARCHAR(255), c4 JSON ,c5 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_a')) STORED,c6 INT GENERATED ALWAYS AS (JSON_EXTRACT(c4,'$.key_b')) VIRTUAL,c7 POINT NOT NULL SRID 0,spatial INDEX idx2 (c7) , PRIMARY KEY (c2,c3(100))) ENGINE=InnoDB TABLESPACE=encrypt_ts ENCRYPTION='Y';

DELIMITER;
--#
-- source: suite/innodb/t/tablespace_encrypt_10.test:23
call mtr.add_suppression("ibd can't be decrypted, please confirm the keyring is loaded.");
--#
-- source: suite/innodb/t/tablespace_encrypt_11.test:16
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Failed to decrypt encryption information, found unexpected version of it!");
--#
-- source: suite/innodb/t/tablespace_encrypt_11.test:17
call mtr.add_suppression("\\[Warning\\] \\[MY-013674\\] \\[Innodb\\] Decrypting a page in doublewrite file failed");
--#
-- source: suite/innodb/t/tablespace_encrypt_11.test:18
call mtr.add_suppression("\\[Warning\\] \\[MY-013675\\] \\[Innodb\\] Encryption key missing");
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:29
call mtr.add_suppression("\\[Error\\] \\[[^]]*\\] \\[[^]]*\\] Encryption can't find master key, please check the keyring Is loaded.");
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:33
call mtr.add_suppression("\\[ERROR\\] \\[[^]]*\\] \\[[^]]*\\] Encryption information in datafile: .* can't be decrypted, please confirm that keyring is loaded.");
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:47
CREATE TABLE t1(c1 char(100)) ENGINE=InnoDB TABLESPACE encrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:50
INSERT INTO t1 VALUES ("SOME VALUES");
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:54
INSERT INTO test.t1 SELECT * FROM test.t1;
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:62
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME='encrypt_ts';
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:171
CREATE TABLE t2(c1 char(100)) ENGINE=InnoDB TABLESPACE compress_ts
	ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:175
INSERT INTO t2 VALUES ("SOME VALUES");
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:179
INSERT INTO test.t2 SELECT * FROM test.t1;
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:187
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
	WHERE NAME='compress_ts';
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:189
SELECT * FROM t2 LIMIT 10;
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:383
SET SESSION debug="+d,ib_crash_during_create_tablespace_for_encryption";
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:392
SET SESSION debug="-d,ib_crash_during_create_tablespace_for_encryption";
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:394
SELECT NAME, ENCRYPTION FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
	WHERE NAME LIKE "%encrypt_ts%";
--#
-- source: suite/innodb/t/tablespace_encrypt_2.test:402
SELECT ENABLED FROM performance_schema.setup_instruments
	WHERE NAME='wait/lock/metadata/sql/mdl';
--#
-- source: suite/innodb/t/tablespace_encrypt_3.test:67
UPDATE performance_schema.setup_consumers SET ENABLED='YES';
--#
-- source: suite/innodb/t/tablespace_encrypt_3.test:70
SELECT * FROM performance_schema.setup_consumers
	WHERE NAME LIKE "%stages%";
--#
-- source: suite/innodb/t/tablespace_encrypt_3.test:72
SELECT * FROM performance_schema.setup_instruments
	WHERE NAME LIKE "%encryption%";
--#
-- source: suite/innodb/t/tablespace_encrypt_3.test:75
select count(*) from performance_schema.events_stages_current
	WHERE EVENT_NAME='stage/innodb/alter tablespace (encryption)';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:15
call mtr.add_suppression("ibd can't be decrypted, please confirm the keyfile is match and keyring plugin is loaded.");
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:16
call mtr.add_suppression("\\[Error\\] \\[[^]]*\\] Encryption can't find master key, please check the keyring plugin is loaded.");
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:47
CREATE TABLE t1 (c int) TABLESPACE=encrypt_ts ENCRYPTION='y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:51
CREATE TABLE t1 (c int) TABLESPACE=encrypt_ts ENCRYPTION='n';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:54
CREATE TABLE t1 (c int) TABLESPACE=innodb_system ENCRYPTION='y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:56
CREATE TABLE t1 (c int) TABLESPACE=innodb_system ENCRYPTION='n';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:63
CREATE TABLE t1 (c int) TABLESPACE=encrypt_ts ENCRYPTION='Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:65
ALTER TABLE t1 TABLESPACE=unencrypt_ts ENCRYPTION='N', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:68
ALTER TABLE t1 TABLESPACE=unencrypt_ts ENCRYPTION='N', ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:72
CREATE TABLE t1 (c int) TABLESPACE=unencrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:74
ALTER TABLE t1 TABLESPACE=encrypt_ts ENCRYPTION='Y', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:78
ALTER TABLE t1 TABLESPACE=encrypt_ts, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:81
ALTER TABLE t1 TABLESPACE=encrypt_ts, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:85
ALTER TABLE t1 TABLESPACE=encrypt_ts ENCRYPTION='Y', ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:99
ALTER TABLE t1 TABLESPACE=innodb_file_per_table ENCRYPTION='n', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:101
ALTER TABLE t1 TABLESPACE=innodb_file_per_table ENCRYPTION='n', ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:106
CREATE TABLE t1 (c int) TABLESPACE=encrypt_ts ENCRYPTION= 'Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:107
ALTER TABLE t1 TABLESPACE=innodb_file_per_table ENCRYPTION='y', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:109
ALTER TABLE t1 TABLESPACE=innodb_file_per_table ENCRYPTION='y', ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:154
CREATE TABLE t1 (c int) ENCRYPTION='n';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:168
CREATE TABLE t1 (c int) ENCRYPTION='y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:192
ALTER TABLE t1 TABLESPACE=unencrypt_ts, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:198
ALTER TABLE t1 TABLESPACE=unencrypt_ts, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:211
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=unencrypt_ts ENCRYPTION='N';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:212
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=encrypt_ts1;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:214
ALTER TABLE t1 ADD INDEX (c), TABLESPACE=encrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:219
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=unencrypt_ts1;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:221
ALTER TABLE t1 ADD INDEX (c), TABLESPACE=unencrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:223
ALTER TABLE t1 ADD INDEX (c2), TABLESPACE=encrypt_ts ENCRYPTION='Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:230
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=unencrypt_ts ENCRYPTION='N', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:231
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=encrypt_ts1 ENCRYPTION='Y', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:233
ALTER TABLE t1 ADD INDEX (c), TABLESPACE=encrypt_ts, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:238
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=unencrypt_ts1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:240
ALTER TABLE t1 ADD INDEX (c), TABLESPACE=unencrypt_ts, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:243
ALTER TABLE t1 ADD INDEX (c2), TABLESPACE=encrypt_ts ENCRYPTION='Y', ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:250
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=unencrypt_ts ENCRYPTION='N', ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:251
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=encrypt_ts1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:253
ALTER TABLE t1 ADD INDEX (c), TABLESPACE=encrypt_ts, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:258
ALTER TABLE t1 ADD c2 char(10), TABLESPACE=unencrypt_ts1, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:260
ALTER TABLE t1 ADD INDEX (c), TABLESPACE=unencrypt_ts, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:262
ALTER TABLE t1 ADD INDEX (c2), TABLESPACE=encrypt_ts ENCRYPTION='Y', ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:281
ALTER TABLE t1 TABLESPACE=unencrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:349
INSERT INTO t1 VALUES (5,'test');
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:350
INSERT INTO t1 VALUES (12,'test1');
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:351
INSERT INTO t1 VALUES (22,'test2');
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:357
ALTER TABLE t1 ENCRYPTION='N';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:415
ALTER TABLE t1 ADD PARTITION (
	PARTITION p4 VALUES LESS THAN (50));
--#
-- source: suite/innodb/t/tablespace_encrypt_5.test:38
SELECT NAME, FLAG, SPACE_TYPE FROM information_schema.INNODB_TABLESPACES
	 where NAME="encrypt_ts";
--#
-- source: suite/innodb/t/tablespace_encrypt_5.test:46
create table test.t1 (c char(20)) tablespace encrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_5.test:47
insert into test.t1 values ("samplerecord");
--#
-- source: suite/innodb/t/tablespace_encrypt_5.test:100
SELECT COUNT(*) FROM test.t1;
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:83
SET SESSION debug= '+d,alter_encrypt_tablespace_crash_after_ddl_entry';
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:189
SET SESSION debug= '+d,alter_encrypt_tablespace_crash_before_flushing_page_0';
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:294
SET SESSION debug= '+d,alter_encrypt_tablespace_crash_after_flushing_page_0';
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:405
SET SESSION debug= '+d,alter_encrypt_tablespace_crash_before_updating_flags';
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:459
SET SESSION debug= '+d,alter_encrypt_tablespace_crash_before_resetting_progress';
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:510
CREATE TABLE t1 (C CHAR(10)) TABLESPACE=encrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:512
INSERT INTO t1 VALUES("SOMEVALUE");
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:534
SET SESSION debug= '+d,alter_encrypt_tablespace_page_6';
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:536
SET SESSION debug= '+d,flush_each_dirtied_page';
--#
-- source: suite/innodb/t/tablespace_encrypt_8.test:20
SET SESSION debug= '+d,ddl_btree_build_insert_return_interrupt';
--#
-- source: suite/innodb/t/tablespace_encrypt_9.test:23
call mtr.add_suppression(" Encryption information in datafile:");
--#
-- source: suite/innodb/t/tablespace_encrypt_9.test:95
SELECT * from test.t1 limit 10;
--#
-- source: suite/innodb/t/tablespace_encrypt_9.test:152
SELECT connection_id();
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:4
call mtr.add_suppression("Corrupted page .* of datafile .*  could not be found in the doublewrite buffer");
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:11
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 TEXT)
      CHARACTER SET latin1 ENGINE=INNODB;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:18
SET @records = 1;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:19
INSERT INTO t1 VALUES(@records, REPEAT(@records, 1600));
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:20
SET @records = @records + 1;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:22
INSERT INTO t1 SELECT c1 + @records, REPEAT(@records, 1600) from t1;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:23
SET @records = @records*2;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:37
CREATE TABLE t2 (c1 INT PRIMARY KEY, c2 CHAR(255), c3 CHAR(255),
      c4 CHAR(255), c5 CHAR(255)) CHARACTER SET latin1 ENGINE=INNODB;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:47
INSERT INTO t2 VALUES(1, repeat(1, 255), repeat(1, 255),
    repeat(1, 255), repeat(1, 255));
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:51
INSERT INTO t2 SELECT c1 + @records, c2, c3, c4, c5 from t2;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:74
SET @counter = 1;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:75
SELECT count(*) INTO @records FROM t2;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:77
UPDATE t2 SET c2 = REPEAT(2, 255), c3 = REPEAT(3, 255),
    c4 = REPEAT(4, 255), c5 = REPEAT(5, 255) WHERE c1 = @counter;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:79
SET @counter = @counter + 1;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:83
SELECT count(*) INTO @records FROM t1;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:85
UPDATE t1 SET c2 = REPEAT(@counter+1, 1600) where c1 = @counter;
--#
-- source: suite/innodb/t/tablespace_per_table.test:74
INSERT INTO t1 VALUES (1, 'Create the tablespace');
--#
-- source: suite/innodb/t/tablespace_per_table.test:109
INSERT INTO t1 VALUES
	(2, 'Create the same table a second time in the same place');
--#
-- source: suite/innodb/t/tablespace_per_table.test:125
INSERT INTO t1 VALUES (3, 'Truncate the table, then insert');
--#
-- source: suite/innodb/t/tablespace_per_table.test:138
INSERT INTO t2 VALUES (4, 'Rename the table, then insert');
--#
-- source: suite/innodb/t/tablespace_per_table.test:151
INSERT INTO t3 VALUES (5, 'CREATE TABLE LIKE');
--#
-- source: suite/innodb/t/tablespace_per_table.test:178
INSERT INTO t1 VALUES (6, 'SQL MODE NO_DIR_IN_CREATE prevents DATA DIRECTORY');
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:15
call mtr.add_suppression("\\[Warning\\] .* '.*' name too long, can't delete!");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:16
call mtr.add_suppression("\\[ERROR\\] .* Operating system error number .* in a file operation.");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:17
call mtr.add_suppression("\\[ERROR\\] .* Error number .* means '.*'");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:18
call mtr.add_suppression("\\[ERROR\\] .* Cannot create file .*");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:19
call mtr.add_suppression("\\[ERROR\\] .* File .* 'create' returned OS error .*");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:20
call mtr.add_suppression("\\[ERROR\\] .* File .* 'delete' returned OS error .*");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:21
call mtr.add_suppression("\\[ERROR\\] .* File .* 'stat' returned OS error .*");
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:68
CREATE DATABASE `##################################################_long_`;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:78
CREATE DATABASE `###########################################################_long`;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:87
CREATE DATABASE `###########################################################_long_`;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:108
CREATE DATABASE twenty_byte_db_name_;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:109
USE `twenty_byte_db_name_`;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:150
SELECT name FROM information_schema.innodb_tables WHERE name LIKE '%long%';
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:152
SELECT name FROM information_schema.innodb_tablespaces WHERE name LIKE '%long%';
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:154
SELECT path FROM information_schema.innodb_datafiles WHERE path LIKE '%long%' order by path;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:157
SELECT file_name, tablespace_name FROM information_schema.files
  WHERE file_name LIKE '%long%' ORDER BY file_name;
--#
-- source: suite/innodb/t/tablespace_per_table_not_windows.test:171
DROP DATABASE `twenty_byte_db_name_`;
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:64
SELECT path FROM information_schema.innodb_datafiles WHERE path LIKE '%long%';
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:68
SELECT file_name, tablespace_name FROM information_schema.files WHERE file_name LIKE '%long%';
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:100
call mtr.add_suppression("\\[ERROR\\] .* Operating system error number 3 in a file operation");
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:101
call mtr.add_suppression("\\[ERROR\\] .* The error means the system cannot find the path specified. It might be too long or it might not exist");
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:102
call mtr.add_suppression("\\[ERROR\\] .* Cannot create file '.*ibd'");
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:103
call mtr.add_suppression("\\[ERROR\\] .* Cannot create tablespace '.*ibd'. The filepath is too long for this OS");
--#
-- source: suite/innodb/t/tablespace_portability.test:43
call mtr.add_suppression("\\[Warning\\] .* Converting backslash to forward slash in ADD DATAFILE");
--#
-- source: suite/innodb/t/tablespace_portability.test:44
call mtr.add_suppression("\\[Warning\\] .* '.*' permission error, can't delete!");
--#
-- source: suite/innodb/t/tablespace_portability.test:45
call mtr.add_suppression("\\[ERROR\\] .* The error means mysqld does not have the access rights to the directory.");
--#
-- source: suite/innodb/t/tablespace_portability.test:46
call mtr.add_suppression("\\[ERROR\\] .* Cannot create file");
--#
-- source: suite/innodb/t/tablespace_portability.test:47
call mtr.add_suppression("\\[ERROR\\] .* The directory for tablespace .* does not exist or is incorrect");
--#
-- source: suite/innodb/t/tablespace_portability.test:48
call mtr.add_suppression("\\[ERROR\\] .* Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location must be in a known directory");
--#
-- source: suite/innodb/t/tablespace_portability.test:49
call mtr.add_suppression("\\[ERROR\\] .* Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location cannot be under the datadir");
--#
-- source: suite/innodb/t/tablespace_portability_windows.test:25
call mtr.add_suppression("\\[ERROR\\].* The directory for tablespace .* does not exist or is incorrect");
--#
-- source: suite/innodb/t/tablespace_portability_windows.test:27
call mtr.add_suppression("\\[ERROR\\].* Cannot create tablespace .* because the directory is not a valid location. The DATAFILE location cannot be under the datadir");
--#
-- source: suite/innodb/t/tablespace_recovery_state.test:34
CREATE TABLE foo (c1 INT PRIMARY KEY, c2 MEDIUMBLOB) ENGINE=INNODB;
--#
-- source: suite/innodb/t/tablespace_remove.test:53
CALL log_spam(13);
--#
-- source: suite/innodb/t/tablespace_remove.test:63
SET DEBUG='+d, space_delete_crash';
--#
-- source: suite/innodb/t/tablespace_rename.test:35
CREATE TABLE t1 (c1 int KEY) ENGINE=Innodb;
--#
-- source: suite/innodb/t/tablespace_rename.test:47
SET SESSION debug="+d,ib_crash_rename_log_1";
--#
-- source: suite/innodb/t/tablespace_rename.test:54
SET SESSION debug="-d,ib_crash_rename_log_1";
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:8
call mtr.add_suppression("Please add another temp-data file or use 'autoextend' for the last data file");
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:54
SELECT @@global.innodb_file_per_table;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:56
SELECT @mycount_SYS_DATAFILES:=COUNT(*)  FROM information_schema.INNODB_DATAFILES;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:57
CREATE TEMPORARY TABLE t1 (a INT AUTO_INCREMENT PRIMARY KEY, b FLOAT(5,3),
c BLOB(100),d VARCHAR(100),e TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:64
SELECT @mycount_SYS_DATAFILES=COUNT(*)  FROM information_schema.INNODB_DATAFILES;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:66
INSERT INTO t1(b,c,d,e) VALUES (11.111,REPEAT('a1',50),REPEAT('a1',50),
REPEAT('a1',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:71
INSERT INTO t1(b,c,d,e) VALUES (12.111,REPEAT('a2',50),REPEAT('a2',50),
REPEAT('a2',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:73
INSERT INTO t1(b,c,d,e) VALUES (13.111,REPEAT('a3',50),REPEAT('a3',50),
REPEAT('a3',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:75
UPDATE t1 SET e = REPEAT('ta',50);
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:76
DELETE FROM t1 WHERE a = 3;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:78
INSERT INTO t1(b,c,d,e) VALUES (14.111,REPEAT('a4',50),REPEAT('a4',50),
REPEAT('a4',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:80
UPDATE t1 SET e = REPEAT('yb',50);
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:83
SELECT a,RIGHT(b,10),RIGHT(c,10),RIGHT(d,10),RIGHT(e,10) FROM t1;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:84
ROLLBACK TO SAVEPOINT A;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:89
ALTER TABLE t1 ADD COLUMN f BLOB(100), ADD INDEX `idx1` (d);
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:90
SELECT a,RIGHT(b,10),RIGHT(c,10),RIGHT(d,10),RIGHT(e,10),RIGHT(f,10) FROM t1;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:92
ALTER TABLE t1 DROP COLUMN f, DROP INDEX `idx1` , ADD INDEX `idx2` (d), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:93
ALTER TABLE t1 DROP COLUMN f, DROP INDEX `idx1` , ADD INDEX `idx2` (d), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:109
DROP DATABASE IF EXISTS test_db;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:125
USE test_db;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:127
c BLOB(100),d VARCHAR(100),e TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:129
REPEAT('a1',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:132
REPEAT('a2',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:134
REPEAT('a3',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:139
REPEAT('a4',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:227
CREATE TEMPORARY TABLE t2 (a INT AUTO_INCREMENT PRIMARY KEY, b FLOAT, c BLOB(100),
d VARCHAR(100),e TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:239
INSERT INTO t2(b,c,d,e) VALUES (11.111,REPEAT('t1',50),REPEAT('t1',50),
REPEAT('a2',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:241
INSERT INTO t2(b,c,d,e) VALUES (11.111,REPEAT('t2',50),REPEAT('t2',50),
REPEAT('a2',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:245
SELECT t1.a,t2.a,RIGHT(t1.c,10),RIGHT(t2.c,10) FROM t1,t2 WHERE t1.c LIKE t2.c;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:246
SELECT t1.a,t2.a,RIGHT(t1.c,10),RIGHT(t2.c,10) FROM t1,t2 WHERE t1.c NOT LIKE t2.c AND t1.a=t2.a;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:250
CREATE OR REPLACE VIEW vw1 AS SELECT * FROM t1;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:253
CREATE TEMPORARY TABLE t3 AS
SELECT t1.a,RIGHT(t1.c,10),RIGHT(t2.c,10) FROM t1,t2
WHERE t1.c NOT LIKE t2.c AND t1.a=t2.a;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:257
CREATE TABLE t4 AS
SELECT t1.a,RIGHT(t1.c,10),RIGHT(t2.c,10) FROM t1,t2
WHERE t1.c NOT LIKE t2.c AND t1.a=t2.a;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:262
SELECT * FROM t3,t4 WHERE t3.a=t4.a;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:263
SELECT * FROM t3,t4 WHERE t3.a!=t4.a;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:273
LOCK TABLES t2 WRITE,t3 WRITE,t4 WRITE;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:274
DELETE FROM t2 WHERE t2.c LIKE REPEAT('t2',50);
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:275
SELECT t2.a,RIGHT(t2.c,10) FROM t2;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:278
SELECT * FROM t3,t4;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:296
CREATE TABLE t2 (a INT AUTO_INCREMENT PRIMARY KEY, b FLOAT(5,3),
c BLOB(100),d VARCHAR(100),e TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:303
SELECT a,b,RIGHT(c,10),RIGHT(d,10),RIGHT(e,10) FROM t1;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:304
UPDATE t1 SET a = a + 5;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:305
DELETE FROM t1 WHERE a > 6;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:308
INSERT INTO t2(b,c,d,e) VALUES (11.111,REPEAT('a1',50),REPEAT('a1',50),
REPEAT('a1',50));
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:310
SELECT a,b,RIGHT(c,10),RIGHT(d,10),RIGHT(e,10) FROM t2;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:311
UPDATE t2 SET a = a + 5;
--#
-- source: suite/innodb/t/tablespace_temp_table_1.test:312
DELETE FROM t2 WHERE a > 6;
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:65
create temporary table t1 (keyc int, c1 char(100), c2 char(100)) engine=innodb;
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:66
insert into t1 values (1, 'c', 'b');
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:78
set session debug="+d,ib_ddl_crash_during_create2";
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:87
insert into t1 values (1, 2);
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:95
set session debug="-d,ib_ddl_crash_during_create";
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:97
create temporary table t1
	(a int, b char(100), c char(100)) engine = innodb;
--#
-- source: suite/innodb/t/tablespace_temp_table_debug.test:99
create table t2
	(a int, b char(100), c char(100)) engine = innodb;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:5
create table evict (
  d mediumtext not null);
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:7
create table t_temp (
  d mediumtext not null);
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:10
insert into evict values (repeat('abcdefghij', 103));
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:15
insert into t_temp select * from t_temp;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:18
insert into evict select * from t_temp;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:24
insert into evict select * from evict;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:33
create table t (d mediumtext not null);
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:34
insert into t select * from t_temp;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:35
create temporary table t_t (d mediumtext not null);
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:36
insert into t_t select * from t_temp;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:37
DROP TABLE t, t_t;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:44
select sum(length(d)) from evict;
--#
-- source: suite/innodb/t/tablespace_truncate_stress.test:75
DROP TABLE t_temp, evict;
--#
-- source: suite/innodb/t/temp_table.test:14
create temporary table t1
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc), index sec_index(c1)
	) engine = innodb;
--#
-- source: suite/innodb/t/temp_table.test:18
create temporary table t2
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc), index sec_index(c1)
	) engine = innodb;
--#
-- source: suite/innodb/t/temp_table.test:26
create temporary table t1
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc), index sec_index(c1)
	) engine = innodb key_block_size = 4;
--#
-- source: suite/innodb/t/temp_table.test:34
set innodb_strict_mode=off;
--#
-- source: suite/innodb/t/temp_table.test:36
create temporary table t2
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc), index sec_index(c1)
	) engine = innodb key_block_size = 8;
--#
-- source: suite/innodb/t/temp_table.test:40
set innodb_strict_mode=on;
--#
-- source: suite/innodb/t/temporary_table.test:10
call mtr.add_suppression("Tablespace innodb_temporary ran out of space. Please add another file or use 'autoextend' for the last file in setting innodb_temp_data_file_path.");
--#
-- source: suite/innodb/t/temporary_table.test:70
create temporary table t1 (i int, f float, c char(100)) engine=innodb;
--#
-- source: suite/innodb/t/temporary_table.test:76
alter table t1 discard tablespace;
--#
-- source: suite/innodb/t/temporary_table.test:78
alter table t1 import tablespace;
--#
-- source: suite/innodb/t/temporary_table.test:88
create temporary table t1
	(i int, f float, c char(100)) engine = innodb row_format=dynamic;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:23
create temporary table t1 (i int) engine = innodb;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:24
show create table information_schema.innodb_temp_table_info;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:25
select count(*) from information_schema.innodb_temp_table_info;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:28
select * from t1 where i = 4;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:39
create temporary table t2 (i int) engine = innodb;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:42
select * from t2 where i = 4;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:51
insert into t3 values (1), (2), (3), (4);
--#
-- source: suite/innodb/t/temporary_table_optimization.test:69
create procedure populate_t1()
begin
	declare i int default 1;
	while (i <= 200) DO
		insert into t1 values (i, 'a', 'b');
		set i = i + 1;
	end while;
end|
delimiter ;|
set autocommit=0;
select * from t1;
call populate_t1();
select count(*) from t1;
select * from t1 limit 10;
set autocommit=1;
truncate table t1;
select * from t1;
drop table t1;


create temporary table t1 (i int) engine = innodb;
insert into t1 values (1), (2), (3), (4);
select * from t1;
select * from t1 where i = 4;
drop table t1;

create temporary table t1
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc))
	engine = innodb;
begin;
select * from t1;
call populate_t1();
select count(*) from t1;
rollback;
select * from t1;
begin;
call populate_t1();
commit;
select count(*) from t1;
truncate table t1;
select * from t1;
drop table t1;

drop procedure populate_t1;






create temporary table t1 (t1_i int, t1_f float) engine = innodb;
insert into t1 values (1, 1.1), (2, 2.2), (3, 2.2), (4, 4.4);

explain select * from t1 where t1_i = 1;
alter table t1 add unique index pri_index(t1_i);
explain select * from t1 where t1_i = 1;
select * from t1 where t1_i = 1;

--error ER_DUP_ENTRY
alter table t1 add unique index sec_index(t1_f);
alter table t1 add index sec_index(t1_f);
explain select * from t1 where t1_f > 2.2;
select * from t1 where t1_f > 2.2;

alter table t1 add column (t1_c char(10));
select * from t1;
insert into t1 values (5, 5.5, 'krunal');

alter table t1 drop column t1_f;
show create table t1;
--error ER_BAD_FIELD_ERROR
select * from t1 where t1_f > 2.2;

--error ER_ALTER_OPERATION_NOT_SUPPORTED
alter table t1 add index sec_index2(t1_c), algorithm=inplace;
select count(*) from information_schema.innodb_temp_table_info;

drop table t1;





create temporary table t1 (i int, f float) engine = innodb;
insert into t1 values (10, 1.1), (20, 2.2);
select * from t1;

--error ER_CANNOT_DISCARD_TEMPORARY_TABLE
alter table t1 discard tablespace;
--error ER_CANNOT_DISCARD_TEMPORARY_TABLE
alter table t1 import tablespace;
drop table t1;





create temporary table t1 (i int) engine=innodb;
insert into t1 values (1), (2), (3);
select * from t1;

alter table t1 rename t2;
--error ER_NO_SUCH_TABLE
select * from t1;
select * from t2;
insert into t2 values (1), (2), (6), (7);
select * from t2;
drop table t2;







SET sql_mode = 'NO_ENGINE_SUBSTITUTION';



--disable_warnings

create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = dynamic engine=innodb;
drop table t;

create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = dynamic engine=innodb;
drop table t;

create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = dynamic engine=innodb;
drop table t;




SET sql_mode = 'NO_ENGINE_SUBSTITUTION,STRICT_TRANS_TABLES';
SET innodb_strict_mode=OFF;
--error ER_TOO_LONG_KEY
create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = compact engine=innodb;

SET sql_mode = 'NO_ENGINE_SUBSTITUTION';

create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = dynamic engine=innodb;
drop table t;

create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = compressed engine=innodb;
drop table t;





SET sql_mode = 'NO_ENGINE_SUBSTITUTION,STRICT_TRANS_TABLES';
--error ER_TOO_LONG_KEY
create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = compact engine=innodb;

SET sql_mode = 'NO_ENGINE_SUBSTITUTION';
create temporary table t (
	a int not null,
	b blob not null,
	index sk (b(3021))
	) row_format = dynamic engine=innodb;
drop table t;
--enable_warnings






--disable_warnings
DROP TABLE IF EXISTS t1,t2,t3;
--enable_warnings

CREATE TABLE t6469_1 ( i INT ) ENGINE = Innodb;
CREATE TEMPORARY TABLE t6469_2 ( i INT ) ENGINE = Innodb;
CREATE TEMPORARY table t6469_3 ( i INT ) ENGINE = Innodb ROW_FORMAT=compressed;
SELECT count(*) FROM information_schema.files WHERE file_name LIKE '%t6469%';
SELECT count(*) FROM information_schema.INNODB_DATAFILES WHERE PATH LIKE '%t6469%';
SELECT count(*) FROM information_schema.INNODB_TABLES WHERE NAME LIKE '%t6469%';

DROP TABLE t6469_1,t6469_2,t6469_3;
SELECT * FROM information_schema.files WHERE file_name LIKE '%t6469%';
SELECT * FROM information_schema.INNODB_DATAFILES WHERE PATH LIKE '%t6469%';
SELECT TABLE_ID, NAME, FLAG, N_COLS, SPACE, ROW_FORMAT, ZIP_PAGE_SIZE, SPACE_TYPE,
INSTANT_COLS, TOTAL_ROW_VERSIONS FROM information_schema.INNODB_TABLES WHERE NAME LIKE '%t6469%';





SET sql_mode=default;
--#
-- source: suite/innodb/t/temptable_write_row.test:9
SET DEBUG='d';
--#
-- source: suite/innodb/t/temptable_write_row.test:10
CREATE TABLE t1 (a INT(10) UNSIGNED NOT NULL PRIMARY KEY,b INT(10) UNSIGNED);
--#
-- source: suite/innodb/t/temptable_write_row.test:12
CREATE TABLE t2 (a INT(10) UNSIGNED, KEY(A), b text);
--#
-- source: suite/innodb/t/temptable_write_row.test:13
INSERT INTO t2 VALUES (1,'1'),(2,'2');
--#
-- source: suite/innodb/t/temptable_write_row.test:14
INSERT INTO t2 VALUES (1,'1'),(2,'2'),(1,'1'),(2,'2');
--#
-- source: suite/innodb/t/temptable_write_row.test:16
SELECT DISTINCT 1 FROM t1,t2 WHERE t1.a=t2.a;
--#
-- source: suite/innodb/t/timestamp.test:6
CREATE TABLE t1 (d INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/timestamp.test:7
CREATE TABLE t2 (a INT, b INT,
  c TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
  ON UPDATE CURRENT_TIMESTAMP(6)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/timestamp.test:12
INSERT INTO t1 (d) VALUES (1);
--#
-- source: suite/innodb/t/timestamp.test:13
INSERT INTO t2 (a,b) VALUES (1,1);
--#
-- source: suite/innodb/t/timestamp.test:14
SELECT c INTO @bug47453 FROM t2;
--#
-- source: suite/innodb/t/timestamp.test:16
SELECT c!=@bug47453 FROM t1 JOIN t2 ON d=a;
--#
-- source: suite/innodb/t/timestamp.test:17
UPDATE t1 JOIN t2 ON d=a SET b=1 WHERE a=1;
--#
-- source: suite/innodb/t/timestamp.test:19
UPDATE t1 JOIN t2 ON d=a SET b=1;
--#
-- source: suite/innodb/t/timestamp.test:22
UPDATE t1 JOIN t2 ON d=a SET b=2;
--#
-- source: suite/innodb/t/tinytext-groupby.test:8
create table t1 (id serial primary key auto_increment,a varchar(100),b varchar(100));
--#
-- source: suite/innodb/t/tinytext-groupby.test:9
create table t2 (id serial primary key auto_increment,a varchar(100),b tinytext);
--#
-- source: suite/innodb/t/tinytext-groupby.test:11
insert into t1 (a, b) values('a', '746d847beb7e'),('a','746d847beb7e'),('a', '746d847beb7e'),('a','746d847beb7e'),('a','746d847beb7e');
--#
-- source: suite/innodb/t/tinytext-groupby.test:12
insert into t1 (a, b) select 'a', '746d847beb7e' from t1 t1,t1 t2,t1 t3,t1 t4;
--#
-- source: suite/innodb/t/tinytext-groupby.test:13
insert into t1 (a, b) select 'a', '746d847beb7e' from t1 t1,t1 t2;
--#
-- source: suite/innodb/t/tinytext-groupby.test:14
insert into t1 (a, b) select 'a', '746d847beb7e' from t1;
--#
-- source: suite/innodb/t/tinytext-groupby.test:15
insert into t2 (a, b) values('a', '746d847beb7e'),('a','746d847beb7e'),('a', '746d847beb7e'),('a','746d847beb7e'),('a','746d847beb7e');
--#
-- source: suite/innodb/t/tinytext-groupby.test:16
insert into t2 (a, b) select 'a', '746d847beb7e' from t2 t1,t2 t2,t2 t3,t2 t4;
--#
-- source: suite/innodb/t/tinytext-groupby.test:17
insert into t2 (a, b) select 'a', '746d847beb7e' from t2 t1,t2 t2;
--#
-- source: suite/innodb/t/tinytext-groupby.test:18
insert into t2 (a, b) select 'a', '746d847beb7e' from t2;
--#
-- source: suite/innodb/t/tinytext-groupby.test:22
set big_tables = 1;
--#
-- source: suite/innodb/t/tinytext-groupby.test:23
select b, count(*) from t1 group by b;
--#
-- source: suite/innodb/t/tinytext-groupby.test:24
select b, count(*) from t2 group by b;
--#
-- source: suite/innodb/t/tinytext-groupby.test:25
set big_tables = 0;
--#
-- source: suite/innodb/t/tmpdir.test:12
show session variables like 'innodb_tmpdir';
--#
-- source: suite/innodb/t/tmpdir.test:13
alter table t1 add column b int not null;
--#
-- source: suite/innodb/t/tmpdir.test:18
alter table t1 add key(b);
--#
-- source: suite/innodb/t/tmpdir.test:35
create table t1(a text, b text, fulltext(a,b))engine=innodb;
--#
-- source: suite/innodb/t/tmpdir.test:36
insert into t1 values('test1', 'test2');
--#
-- source: suite/innodb/t/tmpdir.test:37
insert into t1 values('text1', 'text2');
--#
-- source: suite/innodb/t/tmpdir.test:50
set @tmpdir = @@global.tmpdir;
--#
-- source: suite/innodb/t/tmpdir.test:56
alter table t1 add fulltext(b);
--#
-- source: suite/innodb/t/too_many_concurrent_trxs.test:12
CREATE TABLE t1 (f1 INT, f2 CHAR(6), KEY(f2));
--#
-- source: suite/innodb/t/too_many_concurrent_trxs.test:16
CREATE TABLE t9 (f1 INT, f2 CHAR(6), KEY(f2));
--#
-- source: suite/innodb/t/too_many_concurrent_trxs.test:17
DROP TABLE t9;
--#
-- source: suite/innodb/t/too_many_concurrent_trxs.test:83
call mtr.add_suppression("\\[ERROR\\] .* Too many concurrent transactions while clearing the DDL Log. Please increase the number of Rollback Segments");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:21
DROP DATABASE IF EXISTS test_wl5522;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:22
CREATE DATABASE test_wl5522;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:25
SET SESSION debug="+d,ib_discard_before_commit_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:27
CREATE TABLE test_wl5522.t1 (c1 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:28
INSERT INTO test_wl5522.t1 VALUES(1),(2),(3);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:35
ALTER TABLE test_wl5522.t1 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:39
SET SESSION debug="-d,ib_discard_before_commit_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:40
DROP TABLE test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:47
SET SESSION debug="+d,ib_discard_after_commit_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:61
SET SESSION debug="-d,ib_discard_after_commit_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:69
CREATE TABLE test_wl5522.t1 (c1 INT) ENGINE = Innodb;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:70
INSERT INTO test_wl5522.t1 VALUES (1), (2), (3), (4);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:74
FLUSH TABLES test_wl5522.t1 FOR EXPORT;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:85
INSERT INTO test_wl5522.t1 VALUES (1);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:90
SELECT COUNT(*) FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:99
SET SESSION debug="+d,ib_import_before_commit_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:102
SELECT * FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:109
ALTER TABLE test_wl5522.t1 IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:118
SET SESSION debug="-d,ib_import_before_commit_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:124
SET SESSION debug="+d,ib_import_before_checkpoint_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:150
SET SESSION debug="-d,ib_import_before_checkpoint_crash";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:171
CHECK TABLE test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:175
INSERT INTO test_wl5522.t1 VALUES(400), (500), (600);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:186
SET SESSION debug="+d,ib_export_io_write_failure_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:194
SET SESSION debug="-d,ib_export_io_write_failure_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:202
SET SESSION debug="+d,ib_export_io_write_failure_2";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:210
SET SESSION debug="-d,ib_export_io_write_failure_2";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:217
SET SESSION debug="+d,ib_export_io_write_failure_3";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:225
SET SESSION debug="-d,ib_export_io_write_failure_3";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:232
SET SESSION debug="+d,ib_export_io_write_failure_4";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:240
SET SESSION debug="-d,ib_export_io_write_failure_4";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:247
SET SESSION debug="+d,ib_export_io_write_failure_5";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:255
SET SESSION debug="-d,ib_export_io_write_failure_5";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:263
SET SESSION debug="+d,ib_export_io_write_failure_6";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:271
SET SESSION debug="-d,ib_export_io_write_failure_6";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:279
SET SESSION debug="+d,ib_export_io_write_failure_7";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:287
SET SESSION debug="-d,ib_export_io_write_failure_7";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:295
SET SESSION debug="+d,ib_export_io_write_failure_8";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:303
SET SESSION debug="-d,ib_export_io_write_failure_8";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:310
SET SESSION debug="+d,ib_export_io_write_failure_9";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:318
SET SESSION debug="-d,ib_export_io_write_failure_9";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:326
SET SESSION debug="+d,ib_export_io_write_failure_10";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:334
SET SESSION debug="-d,ib_export_io_write_failure_10";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:342
SET SESSION debug="+d,ib_export_io_write_failure_11";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:350
SET SESSION debug="-d,ib_export_io_write_failure_11";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:358
SET SESSION debug="+d,ib_export_io_write_failure_12";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:366
SET SESSION debug="-d,ib_export_io_write_failure_12";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:372
INSERT INTO test_wl5522.t1 VALUES (100), (200), (300);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:394
SET SESSION debug="+d,ib_import_io_read_error_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:406
SET SESSION debug="-d,ib_import_io_read_error_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:418
SET SESSION debug="+d,ib_import_io_read_error_2";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:430
SET SESSION debug="-d,ib_import_io_read_error_2";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:442
SET SESSION debug="+d,ib_import_io_read_error_3";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:454
SET SESSION debug="-d,ib_import_io_read_error_3";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:466
SET SESSION debug="+d,ib_import_io_read_error_4";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:478
SET SESSION debug="-d,ib_import_io_read_error_4";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:490
SET SESSION debug="+d,ib_import_io_read_error_5";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:502
SET SESSION debug="-d,ib_import_io_read_error_5";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:514
SET SESSION debug="+d,ib_import_io_read_error_6";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:526
SET SESSION debug="-d,ib_import_io_read_error_6";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:538
SET SESSION debug="+d,ib_import_io_read_error_7";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:550
SET SESSION debug="-d,ib_import_io_read_error_7";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:562
SET SESSION debug="+d,ib_import_io_read_error_8";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:574
SET SESSION debug="-d,ib_import_io_read_error_8";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:586
SET SESSION debug="+d,ib_import_io_read_error_9";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:598
SET SESSION debug="-d,ib_import_io_read_error_9";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:611
SET SESSION debug="+d,ib_import_string_read_error";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:623
SET SESSION debug="-d,ib_import_string_read_error";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:699
SET SESSION debug="+d,ib_import_internal_error";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:706
SET SESSION debug="-d,ib_import_internal_error";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:734
SET SESSION debug="+d,ib_import_reset_space_and_lsn_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:747
SET SESSION debug="-d,ib_import_reset_space_and_lsn_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:750
SET SESSION debug="+d,ib_import_open_tablespace_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:757
SET SESSION debug="-d,ib_import_open_tablespace_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:766
SET SESSION debug="+d,ib_import_check_bitmap_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:772
SET SESSION debug="-d,ib_import_check_bitmap_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:781
SET SESSION debug="+d,ib_import_cluster_root_adjust_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:786
SET SESSION debug="-d,ib_import_cluster_root_adjust_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:795
SET SESSION debug="+d,ib_import_cluster_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:800
SET SESSION debug="-d,ib_import_cluster_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:809
SET SESSION debug="+d,ib_import_sec_root_adjust_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:814
SET SESSION debug="-d,ib_import_sec_root_adjust_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:823
SET SESSION debug="+d,ib_import_set_max_rowid_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:828
SET SESSION debug="-d,ib_import_set_max_rowid_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:850
CREATE TABLE test_wl5522.t1 (
	c1 BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 BIGINT,
	c3 VARCHAR(2048),
	c4 VARCHAR(2048),
	INDEX idx1(c2),
	INDEX idx2(c3(512)),
	INDEX idx3(c4(512))) Engine=InnoDB Charset=latin1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:868
INSERT INTO test_wl5522.t1(c2, c3, c4) VALUES
	(1, REPEAT('a', 2048), REPEAT('a', 2048)),
	(2, REPEAT('b', 2048), REPEAT('b', 2048)),
	(3, REPEAT('c', 2048), REPEAT('c', 2048)),
	(4, REPEAT('d', 2048), REPEAT('d', 2048));
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:874
INSERT INTO test_wl5522.t1(c2, c3, c4) SELECT c2, c3, c4 FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:880
DELETE FROM test_wl5522.t1 WHERE c2 = 1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:882
UPDATE test_wl5522.t1 SET c2 = c2 + c1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:897
UPDATE test_wl5522.t1 SET c3 = REPEAT("c2", 1024);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:898
UPDATE test_wl5522.t1 SET c4 = REPEAT("c4", 1024);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:900
SHOW CREATE TABLE test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:902
SELECT c1, c2 FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:904
SELECT SUM(c2) FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:906
SELECT name
  FROM information_schema.innodb_metrics
  WHERE name = 'ibuf_merges_insert' AND count = 0;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:919
SELECT name
  FROM information_schema.innodb_metrics
  WHERE name = 'ibuf_merges' AND count > 0;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:923
SELECT name
  FROM information_schema.innodb_metrics
  WHERE name = 'ibuf_merges_inserts' AND count > 0;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:955
SELECT c1,c2 FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:966
CREATE TABLE test_wl5522.t1 (c1 INT, c2 VARCHAR(1024), c3 BLOB) ENGINE = Innodb;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:968
INSERT IGNORE INTO test_wl5522.t1 VALUES
	(100, REPEAT('Karanbir', 899), REPEAT('Ajeeth', 4800));
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:971
INSERT INTO test_wl5522.t1 SELECT * FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1004
SET SESSION debug="+d,ib_import_trigger_corruption_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1011
SET SESSION debug="-d,ib_import_trigger_corruption_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1035
SET SESSION debug="+d,buf_page_import_corrupt_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1042
SET SESSION debug="-d,buf_page_import_corrupt_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1065
SET SESSION debug="+d,ib_import_trigger_corruption_2";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1070
SET SESSION debug="-d,ib_import_trigger_corruption_2";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1093
SET SESSION debug="+d,ib_import_trigger_corruption_3";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1098
SET SESSION debug="-d,ib_import_trigger_corruption_3";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1114
SET SESSION debug="+d,ib_import_create_index_failure_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1116
ALTER TABLE test_wl5522.t1 ADD INDEX idx(c1);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1118
SET SESSION debug="-d,ib_import_create_index_failure_1";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1142
SET SESSION debug="+d,fil_space_create_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1147
SET SESSION debug="-d,fil_space_create_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1171
SET SESSION debug="+d,dict_tf_to_fsp_flags_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1176
SET SESSION debug="-d,dict_tf_to_fsp_flags_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1200
SET SESSION debug="+d,fsp_flags_is_valid_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1207
SET SESSION debug="-d,fsp_flags_is_valid_failure";
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1217
DROP DATABASE test_wl5522;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1223
call mtr.add_suppression("\\[Warning\\] .* Please refer to .*innodb-troubleshooting-datadict.html for how to resolve the issue.");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1224
call mtr.add_suppression("\\[Warning\\] .* Ignoring tablespace `test_wl5522/t1` because it could not be opened");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1225
call mtr.add_suppression("\\[Warning\\] .* Tablespace for table `test_wl5522`\.`t1` is set as discarded");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1226
call mtr.add_suppression("\\[Warning\\] .* t1.ibd: Page .* at offset .* looks corrupted");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1227
call mtr.add_suppression("\\[Warning\\] .* Cannot calculate statistics for table `test_wl5522`\.`t1` because the \.ibd file is missing");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1228
call mtr.add_suppression("\\[Warning\\] .* Monitor ibuf_merges is already enabled");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1229
call mtr.add_suppression("\\[Warning\\] .* Monitor ibuf_merges_insert is already enabled");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1230
call mtr.add_suppression("\\[Warning\\] .* Page 0 at offset 0 looks corrupted in file");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1231
call mtr.add_suppression("\\[Warning\\] .* Tablespace.*, name 'test_wl5522.t1', file '.*test_wl5522.t1.ibd' is missing!");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1232
call mtr.add_suppression("\\[ERROR\\] .* Cannot open datafile for read-only:");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1233
call mtr.add_suppression("\\[ERROR\\] .* Could not find a valid tablespace file for `test_wl5522/t1`");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1234
call mtr.add_suppression("\\[ERROR\\] .* Failed to find tablespace for table `test_wl5522`.`t1` in the cache");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1235
call mtr.add_suppression("\\[ERROR\\] .* If you are installing InnoDB, remember that you must create directories yourself");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1236
call mtr.add_suppression("\\[ERROR\\] .* IO Error: while reading index meta-data, expected to read 44 bytes but read only 0 bytes");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1239
call mtr.add_suppression("\\[ERROR\\] .* Trying to import a tablespace, but could not open the tablespace file");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1240
call mtr.add_suppression("\\[ERROR\\] .* Unsupported tablespace format");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1241
call mtr.add_suppression("\\[ERROR\\] .* Operating system error number 32 in a file operation.");
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:1242
call mtr.add_suppression("\\[ERROR\\] .* The error means that another program is using InnoDB's files.");
--#
-- source: suite/innodb/t/transportable_tbsp.test:5
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Cannot calculate statistics for table `test`\.`t1` because the \.ibd file is missing");
--#
-- source: suite/innodb/t/transportable_tbsp.test:9
call mtr.add_suppression("Unable to import tablespace `test`\.`t1` because it already exists.  Please DISCARD the tablespace before IMPORT.");
--#
-- source: suite/innodb/t/transportable_tbsp.test:24
CREATE TABLE t1
(a INT AUTO_INCREMENT PRIMARY KEY,
 b char(22),
 c varchar(255),
 KEY (b))
ENGINE = InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:31
insert into t1 (b, c) values ('Apa', 'Filler........'),
('Banan', 'Filler........'), ('Cavalry', '..asdasdfaeraf'),
('Devotion', 'asdfuihknaskdf'), ('Evolution', 'lsjndofiabsoibeg');
--#
-- source: suite/innodb/t/transportable_tbsp.test:35
INSERT INTO t1 (b, c) SELECT b,c FROM t1 ORDER BY a;
--#
-- source: suite/innodb/t/transportable_tbsp.test:43
SELECT * FROM t1 ORDER BY b,a DESC LIMIT 3;
--#
-- source: suite/innodb/t/transportable_tbsp.test:44
SELECT * FROM t1 ORDER BY a DESC LIMIT 3;
--#
-- source: suite/innodb/t/transportable_tbsp.test:46
CREATE TABLE t2(a INT PRIMARY KEY) ENGINE=InnoDB ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/transportable_tbsp.test:85
ALTER TABLE t2 ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/transportable_tbsp.test:105
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:109
INSERT INTO t1(c2) VALUES(1);
--#
-- source: suite/innodb/t/transportable_tbsp.test:221
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:232
SELECT COUNT(*) FROM t1 WHERE c2 = 1;
--#
-- source: suite/innodb/t/transportable_tbsp.test:272
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:296
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX x(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:314
ALTER TABLE t1 DROP INDEX x;
--#
-- source: suite/innodb/t/transportable_tbsp.test:315
ALTER TABLE t1 ADD INDEX idx(c2);
--#
-- source: suite/innodb/t/transportable_tbsp.test:418
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT,
	c3 INT, INDEX idx(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:445
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 BIGINT, INDEX idx(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp.test:501
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/transportable_tbsp.test:553
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/transportable_tbsp.test:577
CREATE TABLE t1(
	c1 INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
	c2 INT, INDEX idx(c2)) ENGINE=InnoDB ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/transportable_tbsp.test:894
CREATE TABLE t1(a INT PRIMARY KEY) ENGINE=InnoDB, TABLESPACE=s_def;
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:10
SET @saved_binlog_format= @@GLOBAL.binlog_format;
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:11
CREATE TABLE cases (
  id INT PRIMARY KEY AUTO_INCREMENT,
  statements TEXT NOT NULL
);
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:15
INSERT INTO cases (statements) VALUES
("SELECT id FROM t1 WHERE val = 'a' INTO @v1"),
("SELECT id FROM t1 WHERE val = 'a' FOR SHARE INTO @v1"),
("SELECT id FROM t1 WHERE val = 'a' FOR UPDATE INTO @v1"),
("UPDATE t1 SET val='A' WHERE val = 'a'"),
("INSERT INTO t1 SELECT id+100,val FROM t2"),
("INSERT INTO t1 ( id, val ) SELECT 2, id FROM t1 WHERE val = 'a'"),
("REPLACE INTO t1 ( id, val ) SELECT 2, id FROM t1 WHERE val = 'a'"),
("INSERT INTO t1 VALUES (30, 'b');
  UPDATE t2 SET val='c' WHERE val IN (SELECT val FROM t1 where id = 30)"),
("INSERT INTO t1 VALUES (2, 'A');
  SELECT val FROM t1 WHERE id = 10 INTO @v1");
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:52
TRUNCATE TABLE cases;
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:53
INSERT INTO cases (statements) VALUES
("INSERT INTO t2 SELECT id+100,val FROM t1"),
("CREATE TEMPORARY TABLE t3 SELECT id FROM t1;
  DROP TEMPORARY TABLE t3");
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:79
DROP TABLE cases;
--#
-- source: suite/innodb/t/truncate.test:22
TRUNCATE TABLE t1p;
--#
-- source: suite/innodb/t/truncate.test:24
ALTER TABLE t1p TRUNCATE PARTITION P2;
--#
-- source: suite/innodb/t/truncate.test:27
SELECT t.NAME, ts.NAME
FROM information_schema.innodb_tables t
LEFT JOIN information_schema.innodb_tablespaces ts
ON t.SPACE = ts.SPACE
WHERE t.NAME LIKE '%t1%' ORDER BY t.NAME;
--#
-- source: suite/innodb/t/truncate.test:33
DROP TABLE t1, t1p;
--#
-- source: suite/innodb/t/truncate.test:50
INSERT INTO t1 VALUES(0, 1), (0, 2), (0, 3), (0, 4), (0, 5), (0, 6), (0, 7);
--#
-- source: suite/innodb/t/truncate.test:52
SELECT max(a) AS `Expect 7` FROM t1;
--#
-- source: suite/innodb/t/truncate.test:56
SELECT max(a) AS `Expect 4` FROM t1;
--#
-- source: suite/innodb/t/truncate.test:58
INSERT INTO t1 VALUES(0, 8);
--#
-- source: suite/innodb/t/truncate.test:60
SELECT max(a) AS `Expect 8` FROM t1;
--#
-- source: suite/innodb/t/truncate.test:62
DELETE FROM t1 WHERE a = 8;
--#
-- source: suite/innodb/t/truncate.test:66
INSERT INTO t1 VALUES(0, 9);
--#
-- source: suite/innodb/t/truncate.test:68
SELECT max(a) AS `Expect 9` FROM t1;
--#
-- source: suite/innodb/t/truncate.test:70
ALTER TABLE t1 TRUNCATE PARTITION ALL;
--#
-- source: suite/innodb/t/truncate.test:74
SELECT max(a) AS `Expect 1` FROM t1;
--#
-- source: suite/innodb/t/truncate_debug.test:5
INSERT INTO t1 VALUES(0, 1), (1, 2);
--#
-- source: suite/innodb/t/truncate_debug.test:8
SET SESSION DEBUG="+d,ib_truncate_fail_after_rename";
--#
-- source: suite/innodb/t/truncate_debug.test:18
SET SESSION DEBUG="-d,ib_truncate_fail_after_rename";
--#
-- source: suite/innodb/t/truncate_debug.test:19
SET SESSION DEBUG="+d,ib_truncate_fail_after_delete";
--#
-- source: suite/innodb/t/truncate_debug.test:29
SET SESSION DEBUG="-d,ib_truncate_fail_after_delete";
--#
-- source: suite/innodb/t/truncate_debug.test:30
SET SESSION DEBUG="+d,ib_truncate_fail_after_create_new_table";
--#
-- source: suite/innodb/t/truncate_debug.test:37
SET SESSION DEBUG="-d,ib_truncate_fail_after_create_new_table";
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:11
create table t2 (id int auto_increment, txt1 char(150), txt2 char(150), txt3 char(150), txt4 char(150), primary key(id, txt1, txt2, txt3, txt4));
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:12
insert t2(txt1, txt2, txt3, txt4) values('a', 'a', 'a', 'a');
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:26
insert t2(txt1, txt2, txt3, txt4) values ('a', 'b', 'c', 'd');
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:35
SET SESSION debug='+d,ib_crash_during_trx_commit_in_mem';
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:50
update t2 set id = id + 1000;
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:51
select * from t2 order by id, txt1, txt2, txt3, txt4 limit 10;
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:55
SET SESSION debug='-d,ib_crash_during_trx_commit_in_mem';
--#
-- source: suite/innodb/t/trx_id_future.test:10
CREATE TABLE t1(a INT) row_format=redundant engine=innoDB;
--#
-- source: suite/innodb/t/trx_id_future.test:59
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* A transaction id in a record of table `\.\.*`\.`\.\.*` is newer than the system-wide maximum.");
--#
-- source: suite/innodb/t/undetected_deadlock.test:56
CREATE TABLE t1 (id INT NOT NULL PRIMARY KEY, val VARCHAR(200));
--#
-- source: suite/innodb/t/undetected_deadlock.test:57
INSERT INTO t1 (id,val) VALUES (1, "a"),     (3, "c"), (4, "d");
--#
-- source: suite/innodb/t/undetected_deadlock.test:82
SELECT * FROM t1 WHERE id=4 FOR UPDATE;
--#
-- source: suite/innodb/t/undetected_deadlock.test:116
UPDATE t1 SET val="cccccccccccccccc" WHERE id=3;
--#
-- source: suite/innodb/t/undo-order.test:8
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 JSON);
--#
-- source: suite/innodb/t/undo-order.test:9
SET @data_1 = REPEAT('Ax', 16384);
--#
-- source: suite/innodb/t/undo-order.test:10
SET @data_2 = REPEAT('By', 16384);
--#
-- source: suite/innodb/t/undo-order.test:11
SET @data_3 = REPEAT('Cz', 16384);
--#
-- source: suite/innodb/t/undo-order.test:12
SET @data_4 = REPEAT('Pn', 16384);
--#
-- source: suite/innodb/t/undo-order.test:13
SET @json_doc_1 = CONCAT('["', @data_1, '", "', @data_2, '", "', @data_3, '", "', @data_4, '"]');
--#
-- source: suite/innodb/t/undo-order.test:14
INSERT INTO t1 (f1, f2) VALUES (1, @json_doc_1);
--#
-- source: suite/innodb/t/undo-order.test:22
SET @e1 = REPEAT('Do', 16384);
--#
-- source: suite/innodb/t/undo-order.test:23
SET @e2 = REPEAT('Em', 16384);
--#
-- source: suite/innodb/t/undo-order.test:24
SET @e3 = REPEAT('Fi', 16384);
--#
-- source: suite/innodb/t/undo-order.test:25
SET @e4 = REPEAT('Gj', 16384);
--#
-- source: suite/innodb/t/undo-order.test:26
SET @json_doc_2 = CONCAT('["', @e1, '", "', @e2, '", "', @e3, '", "', @e4, '"]');
--#
-- source: suite/innodb/t/undo-order.test:27
UPDATE t1 SET f2 = @json_doc2;
--#
-- source: suite/innodb/t/undo-order.test:29
SET @e4 = REPEAT('Hu', 16384);
--#
-- source: suite/innodb/t/undo-order.test:30
SET @elem4 = CONCAT('"', @e4, '"');
--#
-- source: suite/innodb/t/undo-order.test:31
UPDATE t1 SET f2 = JSON_SET(f2, '$[3]', @elem4) WHERE f1 = 1;
--#
-- source: suite/innodb/t/undo.test:14
INSERT INTO t0 VALUES(
 repeat('a',10000),repeat('b',10000),repeat('c',10000),
 repeat('d',10000),repeat('e',10000),repeat('f',10000));
--#
-- source: suite/innodb/t/undo.test:18
UPDATE t0 SET a=substr(a,9999),b=substr(b,9999),c=substr(c,9999),
d=substr(d,9999),e=substr(e,9999),f=substr(f,9999);
--#
-- source: suite/innodb/t/undo.test:20
UPDATE t0 SET a=substr(a,9999);
--#
-- source: suite/innodb/t/undo.test:21
SELECT LENGTH(a) FROM t0;
--#
-- source: suite/innodb/t/undo_log_temp_table.test:35
create table t1
	(a int, b char(100), c char(100)) engine = innodb;
--#
-- source: suite/innodb/t/undo_log_temp_table.test:50
create procedure populate_t1_t2()
begin
	declare i int default 1;
	while (i <= 2000) DO
		insert into t1 values (i, 'a', 'b');
		insert into t2 values (i, 'a', 'b');
		set i = i + 1;
	end while;
end|
create procedure populate_t1_t2_small()
begin
	declare i int default 1;
	while (i <= 200) DO
		insert into t1 values (i, 'a', 'b');
		insert into t2 values (i, 'a', 'b');
		set i = i + 1;
	end while;
end|
delimiter ;|
begin;
call populate_t1_t2();
commit;
select count(*) from t1;
select count(*) from t2;

begin;
delete from t1 where a <= 100;
delete from t2 where a > 1900;
select count(*) from t1;
select count(*) from t2;
commit;

begin;
update t1 set b = 'innodb' where b = 'a' and a <= 1000;
update t2 set b = 'myisam' where c = 'b' and a > 1000;
commit;

delete from t1 where b = 'a';
delete from t2 where c = 'myisam';
select count(*) from t1;
select count(*) from t2;

insert into t1 values (1000000, 'mysql', 'db');
begin;
call populate_t1_t2_small();
select count(*) from t1;
select count(*) from t2;
rollback;
select count(*) from t1;
select count(*) from t2;

drop table t2;
drop table t1;
drop procedure populate_t1_t2;
drop procedure populate_t1_t2_small;






--echo 
--echo 
SET @saved_xa_detach_on_prepare = @@SESSION.xa_detach_on_prepare;
SET SESSION xa_detach_on_prepare = OFF;
create temporary table t1 (i int) engine=innodb;
create table t2 (i int) engine=innodb;
insert into t1 values (1);
insert into t2 values (101);
select * from t1;
select * from t2;

xa start 'tx1';
insert into t1 values (2), (3);
insert into t2 values (202), (303);
select * from t1;
select * from t2;
xa end 'tx1';
xa prepare 'tx1';
xa commit 'tx1';
select * from t1;
select * from t2;

xa start 'tx1';
insert into t1 values (2), (3);
insert into t2 values (202), (303);
select * from t1;
select * from t2;
xa end 'tx1';
xa prepare 'tx1';
xa rollback 'tx1';
select * from t1;
select * from t2;


xa start 'tx1';
insert into t1 values (2), (3);
select * from t1;
xa end 'tx1';
xa prepare 'tx1';
xa commit 'tx1';
select * from t1;

drop table t1;
drop table t2;

SET SESSION xa_detach_on_prepare = @saved_xa_detach_on_prepare;





set global innodb_file_per_table=default;
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:16
call mtr.add_suppression("Found .* prepared XA transactions");
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:51
insert into t2 values (301);
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:52
xa start 'tx2';
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:54
insert into t2 values (202), (303);
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:57
xa end 'tx2';
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:59
set session debug="+d,ib_trx_crash_during_xa_prepare_step";
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:61
xa prepare 'tx2';
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:23
CREATE TABLE t1 (
  id INT DEFAULT NULL,
  b TEXT,
  c VARCHAR(15) GENERATED ALWAYS AS (substr(b,1,1)) VIRTUAL,
  KEY key_a (id)
) ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:30
CREATE TABLE t2 (
  id INT,
  b VARCHAR(1000),
  c VARCHAR(20) GENERATED ALWAYS AS (concat(id, substr(b, 0, 10))) VIRTUAL,
  d VARCHAR(15) GENERATED ALWAYS AS (substr(b,1,1)) VIRTUAL,
  KEY key_a_c(id, c)
);
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:38
CREATE TABLE t3 (
  id INT,
  b VARCHAR(1000),
  c VARCHAR(20) GENERATED ALWAYS AS (concat(id, substr(b, 0, 10))) VIRTUAL,
  d VARCHAR(15) GENERATED ALWAYS AS (substr(b,1,1)) VIRTUAL,
  e INT GENERATED ALWAYS AS (id+123) VIRTUAL,
  f INT GENERATED ALWAYS AS (e+123) VIRTUAL,
  KEY idx_a_c_e(id, c, e)
);
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:69
SELECT id, c FROM t1 ORDER BY id LIMIT 100;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:79
UPDATE t2 SET id = id + 1;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:83
SELECT id, c, d FROM t2 ORDER BY id LIMIT 100;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:94
UPDATE t3 SET id = id + 1;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:96
UPDATE t3 SET id = id + 2;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:100
SELECT id, c, d, e, f FROM t3 ORDER BY id LIMIT 100;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:110
UPDATE t1 SET id = id + 10000;
--#
-- source: suite/innodb/t/undo_with_virtual_no_idx.test:114
SELECT id FROM t1 ORDER BY id LIMIT 50;
--#
-- source: suite/innodb/t/unknown_directory.test:43
PARTITION BY HASH(c1) (
         PARTITION p1 DATA DIRECTORY='$REMOTE_DIR',
         PARTITION p2 DATA DIRECTORY='$REMOTE_DIR');
--#
-- source: suite/innodb/t/unknown_directory.test:54
PARTITION BY RANGE(c1) SUBPARTITION BY HASH(c2) (
         PARTITION p1 VALUES LESS THAN (10) (
	   SUBPARTITION s1 DATA DIRECTORY='$REMOTE_DIR',
	   SUBPARTITION s2 DATA DIRECTORY='$REMOTE_DIR'),
	 PARTITION p2 VALUES LESS THAN (20) (
	   SUBPARTITION s3 DATA DIRECTORY='$REMOTE_DIR',
	   SUBPARTITION s4 DATA DIRECTORY='$REMOTE_DIR'));
--#
-- source: suite/innodb/t/unknown_directory.test:62
SHOW CREATE TABLE tsp1;
--#
-- source: suite/innodb/t/unknown_directory.test:73
SELECT NAME, SPACE_TYPE, STATE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
WHERE NAME LIKE 'undo_0%' ORDER BY NAME;
--#
-- source: suite/innodb/t/unknown_directory.test:160
ALTER TABLE tp1 EXCHANGE PARTITION p1 WITH TABLE t1;
--#
-- source: suite/innodb/t/unknown_directory.test:167
ALTER TABLE tsp1 EXCHANGE PARTITION s2 WITH TABLE t2;
--#
-- source: suite/innodb/t/unknown_directory.test:181
ALTER TABLE tsp1 EXCHANGE PARTITION s4 WITH TABLE t2;
--#
-- source: suite/innodb/t/unknown_directory.test:193
RENAME TABLE t1 to temp1;
--#
-- source: suite/innodb/t/unknown_directory.test:195
SHOW CREATE TABLE temp1;
--#
-- source: suite/innodb/t/unknown_directory.test:196
RENAME TABLE temp1 to t1;
--#
-- source: suite/innodb/t/unknown_directory.test:214
TRUNCATE TABLE tp1;
--#
-- source: suite/innodb/t/unknown_directory.test:219
TRUNCATE TABLE tsp1;
--#
-- source: suite/innodb/t/unknown_directory.test:251
DROP TABLE tsp1;
--#
-- source: suite/innodb/t/unknown_directory.test:272
call mtr.add_suppression("\\[Warning\\] .* Tablespace .*, name 'undo_004', file '.*undo_004.ibu' is missing");
--#
-- source: suite/innodb/t/unknown_directory.test:273
call mtr.add_suppression("\\[ERROR\\] .* Cannot find undo tablespace undo_004 with filename '.*' as indicated by the Data Dictionary. Did you move or delete this tablespace. Any undo logs in it cannot be used");
--#
-- source: suite/innodb/t/unknown_directory.test:274
call mtr.add_suppression("\\[Warning\\] .* The datafile '.*' for tablespace .* is in an unprotected location. This file cannot be recovered after a crash until this location is added to innodb_directories");
--#
-- source: suite/innodb/t/unknown_directory.test:275
call mtr.add_suppression("\\[Warning\\] .* Trying to access missing tablespace");
--#
-- source: suite/innodb/t/unknown_directory.test:276
call mtr.add_suppression("\\[Warning\\] .* Cannot create a tablespace for table .* because the directory is not a valid location. The DATA DIRECTORY location must be in a known directory");
--#
-- source: suite/innodb/t/update-cascade-innodb-fk.test:5
show variables like 'innodb_native_foreign_keys';
--#
-- source: suite/innodb/t/update-cascade.test:11
create table t2 (f1 int primary key, f2 int,
   foreign key (f2) references t1(f1) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/update-cascade.test:16
insert into t1 values (1, repeat('+', 20000));
--#
-- source: suite/innodb/t/update-cascade.test:17
insert into t1 values (2, repeat('-', 20000));
--#
-- source: suite/innodb/t/update-cascade.test:18
insert into t1 values (3, repeat('=', 20000));
--#
-- source: suite/innodb/t/update-cascade.test:19
insert into t2 values (1, 2);
--#
-- source: suite/innodb/t/update-cascade.test:21
select f1, right(f2, 20) as p2 from t1;
--#
-- source: suite/innodb/t/update-cascade.test:22
select f1, f2 from t2;
--#
-- source: suite/innodb/t/update-cascade.test:27
select f1, f2 from t2 for update;
--#
-- source: suite/innodb/t/update-cascade.test:31
set debug_sync='lock_wait_suspend_thread_enter SIGNAL upd_waiting WAIT_FOR go_upd';
--#
-- source: suite/innodb/t/update-cascade.test:34
update t1 set f1 = 10 where f1 = 2;
--#
-- source: suite/innodb/t/update-cascade.test:38
set debug_sync='now WAIT_FOR upd_waiting';
--#
-- source: suite/innodb/t/update-cascade.test:52
set debug_sync = reset;
--#
-- source: suite/innodb/t/update-cascade.test:62
create table t1 (f1 int primary key, f2 int, key k1(f2)) engine=innodb;
--#
-- source: suite/innodb/t/update-cascade.test:63
create table t2 (f1 int primary key, f2 int,
   foreign key (f2) references t1(f2) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/update-cascade.test:69
insert into t1 values (1, 91);
--#
-- source: suite/innodb/t/update-cascade.test:70
insert into t2 values (1, 91);
--#
-- source: suite/innodb/t/update-cascade.test:85
update t1 set f2 = 28 where f2 = 91;
--#
-- source: suite/innodb/t/update-cascade.test:112
create table t2 (f1 int primary key, f2 blob,
   foreign key (f1) references t1(f1) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/update-cascade.test:114
create table t3 (f1 int primary key, f2 blob,
   foreign key (f1) references t2(f1) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/update-cascade.test:122
insert into t2 values (2, repeat('%', 20000));
--#
-- source: suite/innodb/t/update-cascade.test:123
insert into t3 values (2, repeat('+', 20000));
--#
-- source: suite/innodb/t/update-cascade.test:126
select f1, right(f2, 20) as p2 from t2;
--#
-- source: suite/innodb/t/update-cascade.test:127
select f1, right(f2, 20) as p2 from t3;
--#
-- source: suite/innodb/t/update-cascade.test:132
select f1 from t3 for update;
--#
-- source: suite/innodb/t/update-cascade.test:149
set session transaction isolation level read uncommitted;
--#
-- source: suite/innodb/t/update-cascade.test:184
create table t3 (f1 int primary key, f2 int,
   foreign key (f2) references t2(f2) on update cascade) engine=innodb;
--#
-- source: suite/innodb/t/update-cascade.test:191
insert into t1 values (2, 91);
--#
-- source: suite/innodb/t/update-cascade.test:192
insert into t2 values (2, 91);
--#
-- source: suite/innodb/t/update-cascade.test:193
insert into t3 values (2, 91);
--#
-- source: suite/innodb/t/update-cascade.test:197
select f1, f2 from t3;
--#
-- source: suite/innodb/t/update-ext.test:6
CREATE TABLE t1
( a INT PRIMARY KEY,
  d INT NOT NULL,
  b VARCHAR(5000) NOT NULL,
  c VARCHAR(5000),
  vcol1 INT AS (a + 3) VIRTUAL,
  vcol2 INT AS (a + 5) VIRTUAL,
  vcol3 INT AS (a + 7) VIRTUAL,
  vcol4 INT AS (a + 7) VIRTUAL,
  vadcol INT AS (a + LENGTH(d)) STORED,
  vbcol CHAR(2) AS (SUBSTR(b,2,2)) VIRTUAL,
  vbidxcol CHAR(3) AS (SUBSTR(b,1,3)) VIRTUAL,
  INDEX(vcol1),
  INDEX(vcol2),
  INDEX(vcol3),
  INDEX(vcol4),
  INDEX(vbidxcol));
--#
-- source: suite/innodb/t/update-ext.test:24
INSERT INTO t1 (a, d, b, c)
  VALUES (1, 1, REPEAT('x', 4000), REPEAT('y', 4000));
--#
-- source: suite/innodb/t/update-ext.test:26
INSERT INTO t1 (a, d, b, c)
  VALUES (2, 1, REPEAT('i', 100), REPEAT('z', 5000));
--#
-- source: suite/innodb/t/update-ext.test:29
SELECT a, d, LEFT(b, 10), LEFT(c, 10), vcol1, vcol2, vcol3, vcol4,
       vadcol, vbcol, vbidxcol FROM t1;
--#
-- source: suite/innodb/t/update-ext.test:32
UPDATE t1
 SET b = REPEAT('a', 4000),
     vbidxcol = DEFAULT
 WHERE a = 2;
--#
-- source: suite/innodb/t/update_time.test:9
CREATE TABLE t (a INT) ENGINE=INNODB;
--#
-- source: suite/innodb/t/update_time.test:12
SELECT update_time FROM information_schema.tables WHERE table_name = 't';
--#
-- source: suite/innodb/t/update_time.test:19
SELECT COUNT(*) FROM information_schema.tables WHERE table_name = 't'
AND update_time IS NOT NULL OR FALSE;
--#
-- source: suite/innodb/t/update_time.test:28
SELECT COUNT(*) FROM information_schema.tables WHERE table_name = 't'
AND TIMESTAMPDIFF(SECOND, update_time, NOW()) < 120 OR FALSE;
--#
-- source: suite/innodb/t/update_time.test:31
SELECT COUNT(*) FROM information_schema.innodb_buffer_page
WHERE table_name = '`test`.`t`';
--#
-- source: suite/innodb/t/update_time.test:50
XA START 'xatrx';
--#
-- source: suite/innodb/t/update_time.test:51
INSERT INTO t VALUES (5);
--#
-- source: suite/innodb/t/update_time.test:52
XA END 'xatrx';
--#
-- source: suite/innodb/t/update_time.test:53
XA PREPARE 'xatrx';
--#
-- source: suite/innodb/t/update_time.test:65
XA COMMIT 'xatrx';
--#
-- source: suite/innodb/t/update_time_is.test:14
CREATE TABLE tab1(c1 int,c2 varchar(30), c3 BLOB) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/update_time_is.test:15
CREATE TABLE tab3(c1 int,c2 varchar(30)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/update_time_is.test:16
CREATE TABLE tab4(c1 int,c2 varchar(30)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/update_time_is.test:17
CREATE TABLE tab5(c1 int,c2 varchar(30)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/update_time_is.test:20
INSERT INTO tab4 VALUES(1,'Test for Update');
--#
-- source: suite/innodb/t/update_time_is.test:21
INSERT INTO tab5 VALUES(1,'Test for Delete');
--#
-- source: suite/innodb/t/update_time_is.test:26
CREATE TRIGGER test_trig BEFORE INSERT ON tab1
FOR EACH ROW BEGIN
    INSERT INTO tab3 VALUES(1,'Inserted From Trigger');
    UPDATE tab4 SET c2='Updated from Trigger' WHERE c1=1;
    DELETE FROM tab5;
END |

delimiter ;|

--echo 
--source include/restart_mysqld.inc

--echo check the update_time Before DML, whether it is NULL
--sorted_result
SELECT table_name,update_time
FROM information_schema.tables
WHERE table_name IN ('tab1','tab3','tab4','tab5');

SET AUTOCOMMIT=OFF;

--echo 

BEGIN WORK;

INSERT INTO tab1
VALUES(1,'Testing the wl6658', 'Testing the wl6658');

--echo check the update_time Before commit, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

COMMIT;

--echo 
SELECT * FROM tab1;

--echo 
SELECT * FROM tab3;

--echo 
SELECT * FROM tab4;

--echo 
SELECT * FROM tab5;

--echo check the update_time After Commit, whether it is not NULL
--sorted_result
SET information_schema_stats_expiry=0;
--sorted_result
SELECT table_name,COUNT(update_time)
FROM information_schema.tables
WHERE table_name IN ('tab1','tab3','tab4','tab5')
GROUP BY table_schema, table_name;

--echo 
--source include/restart_mysqld.inc

SET information_schema_stats_expiry=0;
--echo Testcase with UPDATE stmt and transaction

--echo 
SELECT * FROM tab1;

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

SET AUTOCOMMIT=OFF;

--echo 
START TRANSACTION;

UPDATE tab1 SET c2='Updated',c3='Updated' WHERE c1=1;

--echo check the update_time Before commit, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

COMMIT;

--echo 
SELECT * FROM tab1;

--echo check the update_time After Commit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab1';

--echo 
--source include/restart_mysqld.inc

SET information_schema_stats_expiry=0;
--echo 
SELECT * FROM tab1;

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

SET AUTOCOMMIT=OFF;

--echo 
START TRANSACTION;

DELETE FROM tab1;

--echo check the update_time Before commit, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

COMMIT;

--echo 
SELECT * FROM tab1;

--echo check the update_time After Commit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab1';

--echo 
--source include/restart_mysqld.inc
SET information_schema_stats_expiry=0;

--echo 
SELECT * FROM tab1;

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

SET AUTOCOMMIT=OFF;

--echo 
START TRANSACTION;

INSERT INTO tab1
VALUES(1,'Testing the wl6658', 'Testing the wl6658');

--echo check the update_time Before Rollback, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

ROLLBACK;

--echo 
SELECT * FROM tab1;

--echo check the update_time After Rollback, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab1';

CREATE TABLE tab2(
    id INT NOT NULL,
    store_name VARCHAR(30),
    parts VARCHAR(30),
    store_id INT
) ENGINE=InnoDB
PARTITION BY LIST(store_id) (
    PARTITION pNorth VALUES IN (10,20,30),
    PARTITION pEast VALUES IN (40,50,60),
    PARTITION pWest VALUES IN (70,80,100)
);

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab2';

--echo 

delimiter;
--#
-- source: suite/innodb/t/update_time_is.test:197
CREATE PROCEDURE proc_wl6658()
BEGIN
INSERT INTO tab2 VALUES(1,'ORACLE','NUTT',10);
INSERT INTO tab2 VALUES(2,'HUAWEI','BOLT',40);
COMMIT;
END |

delimiter ;|

CALL proc_wl6658;

--echo 
SELECT * FROM tab2 ORDER BY id,store_id;

--echo check the update_time After Commit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab2';

--echo 
TRUNCATE TABLE tab2;

--echo 
--source include/restart_mysqld.inc
SET information_schema_stats_expiry=0;
--echo 

SET AUTOCOMMIT=off;

BEGIN WORK;
INSERT INTO tab2 VALUES(1,'Oracle','NUTT',10);
SAVEPOINT A;
INSERT INTO tab2 VALUES(2,'HUAWEI','BOLT',40);
SAVEPOINT B;
INSERT INTO tab2 VALUES(3,'IBM','NAIL',70);
SAVEPOINT C;
ROLLBACK to A;

--echo 
SELECT * FROM tab2;

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab2';

--echo 
create table tab6(c1 int);

--echo check the update_time After Commit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab2';

--echo 
--echo 

--echo set the flag to default
SET AUTOCOMMIT=Default;

CREATE TABLE tab7(c1 INT NOT NULL, PRIMARY KEY (c1)) ENGINE=INNODB;

CREATE TABLE tab8(c1 INT PRIMARY KEY,c2 INT,
FOREIGN KEY (c2) REFERENCES tab7(c1)  ON DELETE CASCADE )
ENGINE=INNODB;

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab7';

--echo check the update_time Before DML, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab8';

INSERT INTO tab7 VALUES(1);

INSERT INTO tab8 VALUES(1,1);

--echo 
SELECT * FROM tab7;

--echo 
SELECT * FROM tab8;

--echo check the update_time After Autocommit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab7';

--echo check the update_time After Autocommit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab8';

--echo 
--source include/restart_mysqld.inc
SET information_schema_stats_expiry=0;

SET AUTOCOMMIT=off;

START TRANSACTION;

DELETE FROM tab7;

ROLLBACK;

--echo 
SELECT * FROM tab7;

--echo 
SELECT * FROM tab8;

--echo check the update_time After Rollback, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab7';

--echo check the update_time After Rollback, whether it is NULL
SELECT table_name,update_time
FROM information_schema.tables WHERE table_name='tab8';

START TRANSACTION;

DELETE FROM tab7;

COMMIT;

--echo 
SELECT * FROM tab7;

--echo 
SELECT * FROM tab8;

--echo check the update_time After Commit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab7';

--echo check the update_time After Commit, whether it is not NULL
SELECT table_name,COUNT(update_time)
FROM information_schema.tables WHERE table_name='tab8';

--echo 
DROP TRIGGER test_trig;
DROP TABLE tab1,tab2,tab3,tab4,tab5,tab6,tab8,tab7;
DROP PROCEDURE proc_wl6658;
--#
-- source: suite/innodb/t/use_latest_stats.test:5
SET @optimizer_switch_global = @@global.optimizer_switch,
    @optimizer_switch_local = @@session.optimizer_switch;
--#
-- source: suite/innodb/t/use_latest_stats.test:12
CREATE TABLE t1 (a INT, b INT, KEY(a), KEY(b));
--#
-- source: suite/innodb/t/use_latest_stats.test:14
SET information_schema_stats_expiry = 0;
--#
-- source: suite/innodb/t/use_latest_stats.test:16
INSERT t1 VALUES (1, 1), (1, 2);
--#
-- source: suite/innodb/t/use_latest_stats.test:17
SET DEBUG_SYNC='now WAIT_FOR reached_completed_stats_update';
--#
-- source: suite/innodb/t/use_latest_stats.test:18
SET DEBUG_SYNC='now SIGNAL continue_completed_stats_update';
--#
-- source: suite/innodb/t/use_latest_stats.test:20
SELECT database_name, table_name, index_name, stat_name, stat_value FROM mysql.innodb_index_stats WHERE table_name = 't1' AND index_name IN ('a', 'b') AND stat_name = 'n_diff_pfx01';
--#
-- source: suite/innodb/t/use_latest_stats.test:21
SET DEBUG='+d,print_records_per_key';
--#
-- source: suite/innodb/t/use_latest_stats.test:23
SET DEBUG='-d,print_records_per_key';
--#
-- source: suite/innodb/t/use_latest_stats.test:29
SELECT * FROM information_schema.statistics WHERE table_name = 't1';
--#
-- source: suite/innodb/t/use_latest_stats.test:52
CREATE TABLE t1 (a INT PRIMARY KEY AUTO_INCREMENT, b INT, c INT, KEY(b));
--#
-- source: suite/innodb/t/use_latest_stats.test:56
INSERT t1 VALUES (1, 1, 1), (2, 1, 1), (3, 1, 1), (4, 1, 1), (5, 1, 1), (6, 1, 1), (7, 1, 1), (8, 1, 1), (9, 1, 1), (10, 1, 1), (11, 1, 1), (12, 1, 1), (13, 1, 1), (14, 1, 1), (15, 1, 1), (16, 1, 1);
--#
-- source: suite/innodb/t/use_latest_stats.test:61
INSERT t1 VALUES (1, 1, 1), (2, 1, 1), (3, 3, 3), (4, 3, 3), (5, 5, 5), (6, 5, 5), (7, 7, 7), (8, 7, 7);
--#
-- source: suite/innodb/t/use_latest_stats.test:63
ALTER TABLE t1 STATS_AUTO_RECALC = 1;
--#
-- source: suite/innodb/t/use_latest_stats.test:65
INSERT t1 VALUES (9, 9, 9), (10, 10, 10);
--#
-- source: suite/innodb/t/use_latest_stats.test:88
INSERT t2 VALUES (1, 1), (1, 2);
--#
-- source: suite/innodb/t/use_latest_stats.test:116
SET information_schema_stats_expiry = DEFAULT;
--#
-- source: suite/innodb/t/use_latest_stats.test:121
SET @@session.optimizer_switch = @optimizer_switch_local,
    @@global.optimizer_switch = @optimizer_switch_global;
--#
-- source: suite/innodb/t/virtual_basic.test:7
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* Compute virtual");
--#
-- source: suite/innodb/t/virtual_basic.test:11
CREATE TABLE t (a INT, b INT GENERATED ALWAYS AS (a), c CHAR(10), d CHAR(20), e CHAR(10) GENERATED ALWAYS AS (c), g INT);
--#
-- source: suite/innodb/t/virtual_basic.test:15
CREATE INDEX idx ON t(e) algorithm=inplace;
--#
-- source: suite/innodb/t/virtual_basic.test:18
SELECT e FROM t;
--#
-- source: suite/innodb/t/virtual_basic.test:22
CREATE TABLE t (a INT, b INT, c INT GENERATED ALWAYS AS(a+b), h VARCHAR(10));
--#
-- source: suite/innodb/t/virtual_basic.test:29
CREATE INDEX idx ON t(c);
--#
-- source: suite/innodb/t/virtual_basic.test:33
UPDATE t SET a = 10 WHERE a = 11;
--#
-- source: suite/innodb/t/virtual_basic.test:40
DELETE FROM t WHERE a = 18;
--#
-- source: suite/innodb/t/virtual_basic.test:58
CREATE TABLE t (a INT, b INT, c INT GENERATED ALWAYS AS(a+b), h VARCHAR(10), j INT, m INT  GENERATED ALWAYS AS(b + j), n VARCHAR(10), p VARCHAR(20) GENERATED ALWAYS AS(CONCAT(n, h)), INDEX idx1(c), INDEX idx2 (m), INDEX idx3(p));
--#
-- source: suite/innodb/t/virtual_basic.test:67
SELECT m FROM t;
--#
-- source: suite/innodb/t/virtual_basic.test:69
SELECT p FROM t;
--#
-- source: suite/innodb/t/virtual_basic.test:73
update t set a = 13 where a =11;
--#
-- source: suite/innodb/t/virtual_basic.test:75
delete from t where a =13;
--#
-- source: suite/innodb/t/virtual_basic.test:78
DROP INDEX idx2 ON t;
--#
-- source: suite/innodb/t/virtual_basic.test:82
CREATE TABLE `t` (
  `a` BLOB,
  `b` BLOB,
  `c` BLOB GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
  `h` VARCHAR(10) DEFAULT NULL
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_basic.test:91
CREATE INDEX idx ON t(c(100));
--#
-- source: suite/innodb/t/virtual_basic.test:94
SELECT length(c) FROM t;
--#
-- source: suite/innodb/t/virtual_basic.test:106
UPDATE t SET a = REPEAT('m', 16000) WHERE a like "aaa%";
--#
-- source: suite/innodb/t/virtual_basic.test:112
SELECT COUNT(*) FROM t WHERE c like "aaa%";
--#
-- source: suite/innodb/t/virtual_basic.test:125
UPDATE t SET a = 100 WHERE a = 11;
--#
-- source: suite/innodb/t/virtual_basic.test:127
UPDATE t SET a =22 WHERE a = 18;
--#
-- source: suite/innodb/t/virtual_basic.test:129
UPDATE t SET a = 33 WHERE a = 22;
--#
-- source: suite/innodb/t/virtual_basic.test:155
UPDATE t SET a = 19 WHERE a = 11;
--#
-- source: suite/innodb/t/virtual_basic.test:173
CREATE TABLE t (a INT, b INT, c INT GENERATED ALWAYS AS(a+b), h VARCHAR(10), j INT, m INT  GENERATED ALWAYS AS(b + x), n VARCHAR(10), p VARCHAR(20) GENERATED ALWAYS AS(CONCAT(n, y)), x INT, y CHAR(20), z INT, INDEX idx1(c), INDEX idx2 (m), INDEX idx3(p));
--#
-- source: suite/innodb/t/virtual_basic.test:184
CREATE INDEX idx6 ON t(p, c);
--#
-- source: suite/innodb/t/virtual_basic.test:187
SELECT p, c FROM t;
--#
-- source: suite/innodb/t/virtual_basic.test:193
UPDATE t SET a = 100 WHERE a = 1;
--#
-- source: suite/innodb/t/virtual_basic.test:196
UPDATE t SET a = 1 WHERE a = 100;
--#
-- source: suite/innodb/t/virtual_basic.test:200
Drop TABLE t;
--#
-- source: suite/innodb/t/virtual_basic.test:206
SELECT pos, base_pos FROM informatiON_schema.innodb_virtual order by pos;
--#
-- source: suite/innodb/t/virtual_basic.test:228
ALTER TABLE t1 DROP COLUMN h1, DROP INDEX idx;
--#
-- source: suite/innodb/t/virtual_basic.test:235
CREATE INDEX idx ON t1(a);
--#
-- source: suite/innodb/t/virtual_basic.test:236
CREATE TABLE t3(a INT, b INT , INDEX(b), CONSTRAINT x FOREIGN KEY(b) REFERENCES t1(a));
--#
-- source: suite/innodb/t/virtual_basic.test:239
CREATE TABLE t2(a INT, b INT generated always as (a+1) virtual, INDEX(b), CONSTRAINT y FOREIGN KEY(b) REFERENCES t1(a));
--#
-- source: suite/innodb/t/virtual_basic.test:240
CREATE TABLE t2(a INT, b INT generated always as (a+1) virtual, INDEX(b));
--#
-- source: suite/innodb/t/virtual_basic.test:250
ALTER TABLE t1 change b x INT generated always as (a+1) virtual;
--#
-- source: suite/innodb/t/virtual_basic.test:258
CREATE TABLE t (a TEXT, b TEXT GENERATED ALWAYS AS (a), fulltext INDEX idx (b));
--#
-- source: suite/innodb/t/virtual_basic.test:259
CREATE TABLE t (a TEXT, b TEXT GENERATED ALWAYS AS (a));
--#
-- source: suite/innodb/t/virtual_basic.test:261
ALTER TABLE t ADD FULLTEXT INDEX (b);
--#
-- source: suite/innodb/t/virtual_basic.test:265
CREATE TABLE t (a geometry not null, b geometry GENERATED ALWAYS AS (a) not null, spatial INDEX idx (b));
--#
-- source: suite/innodb/t/virtual_basic.test:266
CREATE TABLE t (a geometry not null, b geometry GENERATED ALWAYS AS (a) not null);
--#
-- source: suite/innodb/t/virtual_basic.test:268
ALTER TABLE t ADD SPATIAL INDEX (b);
--#
-- source: suite/innodb/t/virtual_basic.test:272
CREATE TABLE t (a INT DEFAULT 1, b INT DEFAULT 2, c INT GENERATED ALWAYS AS(a+b), h VARCHAR(10));
--#
-- source: suite/innodb/t/virtual_basic.test:274
INSERT INTO t(h)VALUES ('mm');
--#
-- source: suite/innodb/t/virtual_basic.test:278
CREATE unique INDEX idx1 ON t(c);
--#
-- source: suite/innodb/t/virtual_basic.test:286
CREATE TABLE `t1` ( `a` INT(11) DEFAULT NULL,   `b` INT(11) DEFAULT NULL,   `c` INT(11) GENERATED ALWAYS AS (a+b) VIRTUAL,   `x` INT(11) NOT NULL,   `h` VARCHAR(10) DEFAULT NULL,   PRIMARY KEY (`x`),   KEY `idx` (`c`) ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_basic.test:292
UPDATE t1 SET x = 4 WHERE x =3;
--#
-- source: suite/innodb/t/virtual_basic.test:295
CREATE TABLE `t1` ( `a` INT(11) DEFAULT NULL,   `b` INT(11) DEFAULT NULL,   `c` INT(11) GENERATED ALWAYS AS (a+b) VIRTUAL,   `x` INT(11) NOT NULL,   `h` VARCHAR(10) DEFAULT NULL,   KEY `idx` (`c`) ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_basic.test:306
UPDATE t1 SET x = 15 WHERE x = 3;
--#
-- source: suite/innodb/t/virtual_basic.test:308
UPDATE t1 SET b = 10 WHERE b=2;
--#
-- source: suite/innodb/t/virtual_basic.test:319
CREATE TABLE `t` (
  `a` INT(11) DEFAULT NULL,
  `b` INT(11) DEFAULT NULL,
  `c` INT(11) GENERATED ALWAYS AS (a+b) VIRTUAL,
  `d` INT(11) GENERATED ALWAYS AS (a) VIRTUAL,
  `h` INT(11) NOT NULL,
  PRIMARY KEY (`h`),
  KEY `idx` (`c`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_blob.test:8
CREATE TABLE t1
( f1 int primary key, f2 blob,
  f3 blob generated always as (f2))
  row_format=compressed, engine=innodb;
--#
-- source: suite/innodb/t/virtual_blob.test:12
insert into t1 (f1, f2) values (1, repeat('&', 50000));
--#
-- source: suite/innodb/t/virtual_blob.test:13
alter table t1 add index i1 (f3(200)) ;
--#
-- source: suite/innodb/t/virtual_debug.test:13
CREATE TABLE `t` (
  `a` VARCHAR(100),
  `b` VARCHAR(100),
  `c` VARCHAR(200) GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
  `h` VARCHAR(10) DEFAULT NULL,
  `i` int
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug.test:26
SET session debug="+d,ib_alter_add_virtual_fail";
--#
-- source: suite/innodb/t/virtual_debug.test:28
ALTER TABLE t ADD COLUMN x VARCHAR(200) GENERATED ALWAYS AS (a) VIRTUAL, ADD INDEX(h),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/virtual_debug.test:31
ALTER TABLE t DROP COLUMN c, ADD INDEX(h), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/virtual_debug.test:32
SET session debug="-d,ib_alter_add_virtual_fail";
--#
-- source: suite/innodb/t/virtual_debug.test:50
update t set a=0 where a = 11;
--#
-- source: suite/innodb/t/virtual_debug.test:68
update t set a=1 where a = 0;
--#
-- source: suite/innodb/t/virtual_debug.test:85
DELETE FROM t WHERE a = 0;
--#
-- source: suite/innodb/t/virtual_debug.test:115
CREATE INDEX idx_1 on t(c);
--#
-- source: suite/innodb/t/virtual_debug.test:117
SET SESSION debug="+d,create_index_fail";
--#
-- source: suite/innodb/t/virtual_debug.test:121
ALTER TABLE t ADD COLUMN x INT GENERATED ALWAYS AS(a+b), ADD INDEX idx (x);
--#
-- source: suite/innodb/t/virtual_debug.test:122
SET SESSION debug="-d,create_index_fail";
--#
-- source: suite/innodb/t/virtual_debug.test:138
create table t (
  a int as (1) virtual,
  b int,
  c int as (1) virtual,
  unique(b),
  unique(c),
  key(a)
) engine=innodb;
--#
-- source: suite/innodb/t/virtual_debug.test:178
SET DEBUG_SYNC = 'innodb_inplace_alter_table_enter SIGNAL start_rebuild WAIT_FOR go_ahead';
--#
-- source: suite/innodb/t/virtual_debug.test:182
SET DEBUG_SYNC = 'now WAIT_FOR start_rebuild';
--#
-- source: suite/innodb/t/virtual_debug.test:202
CREATE TABLE t1 ( id INT ,a VARCHAR(20), b VARCHAR(20) ,c VARCHAR(40)
GENERATED ALWAYS AS (CONCAT(a,b)),key(c));
--#
-- source: suite/innodb/t/virtual_debug.test:204
INSERT INTO t1 (id,a,b) VALUES (10,'aditya','hello');
--#
-- source: suite/innodb/t/virtual_debug.test:209
SET DEBUG_SYNC= 'ddl_after_scan SIGNAL opened WAIT_FOR go_ddl';
--#
-- source: suite/innodb/t/virtual_debug.test:214
UPDATE t1 SET a = 'fg', id = 20 WHERE id = 10;
--#
-- source: suite/innodb/t/virtual_debug.test:215
SET DEBUG_SYNC= 'now SIGNAL go_ddl';
--#
-- source: suite/innodb/t/virtual_debug.test:231
create table ibstd_14 (a int not null, d int not null, b varchar(198) not null, c char(181), vadcol int as (a+length(d)) stored, vbcol char(2) as (substr(b,2,2)) virtual, vbidxcol char(3) as (substr(b,1,3)) virtual , index(d), index(a), index(vbidxcol), index(a,vbidxcol), index(vbidxcol,d), unique key (b(10), a, d), index(c(99), b(31)), index(b(5), c(10), a) , index(a,d)) engine=InnoDB stats_persistent=1 row_format=dynamic charset latin1;
--#
-- source: suite/innodb/t/virtual_debug.test:248
update ibstd_14 set b='11111' where b='aaaa';
--#
-- source: suite/innodb/t/virtual_debug.test:255
select * from ibstd_14;
--#
-- source: suite/innodb/t/virtual_debug.test:260
select d,c,vbcol,b from  ibstd_14;
--#
-- source: suite/innodb/t/virtual_debug.test:264
select vbcol from ibstd_14;
--#
-- source: suite/innodb/t/virtual_debug.test:266
drop table ibstd_14;
--#
-- source: suite/innodb/t/virtual_debug.test:271
create table ibstd_07 (a int not null, d int not null, b blob not null, c text, vadcol int as (a+length(d)) stored, vbcol char(2) as (substr(b,2,2)) virtual, vbidxcol char(3) as (substr(b,1,3)) virtual , index(d  desc), index(a  desc), index(vbidxcol  desc), index(vbidxcol  desc,d  asc), unique key (b(101)  desc, a  asc, d ), index(c(255)  desc, b(255)  asc), index(b(5)  desc, c(10)  asc, a ) ) engine=InnoDB default charset=latin1 row_format=redundant;
--#
-- source: suite/innodb/t/virtual_debug.test:282
update ibstd_07 set c=repeat('0.366710324443464crllooolarlollorlulololucrluacoorrrluroluroocouauacacruloulcurlraorcrclrolcocrrcoccolourrooclrcocruruauallo','70');
--#
-- source: suite/innodb/t/virtual_debug.test:290
SELECT * FROM ibstd_07;
--#
-- source: suite/innodb/t/virtual_debug.test:292
DROP TABLE ibstd_07;
--#
-- source: suite/innodb/t/virtual_debug.test:299
CREATE TABLE t (
  b char(5) PRIMARY KEY,
  v char(3) GENERATED ALWAYS AS (substr(b,1,3)) VIRTUAL, KEY(v)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/virtual_debug.test:305
SET DEBUG_SYNC='row_log_table_apply1_before SIGNAL prepared WAIT_FOR apply';
--#
-- source: suite/innodb/t/virtual_debug.test:309
SET DEBUG_SYNC='now WAIT_FOR prepared';
--#
-- source: suite/innodb/t/virtual_debug.test:310
INSERT INTO t SET b='fubar';
--#
-- source: suite/innodb/t/virtual_debug.test:336
CREATE TABLE t1 (
     col1 int(11) NOT NULL,
     col2 int(11) DEFAULT NULL
   ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_debug.test:342
SET DEBUG_SYNC='purge_wait_for_btr_search_latch WAIT_FOR go';
--#
-- source: suite/innodb/t/virtual_debug.test:348
SET DEBUG_SYNC = 'now signal go';
--#
-- source: suite/innodb/t/virtual_debug.test:366
CREATE TABLE t1 (col1 INT,
                 col2 VARCHAR(100),
                 col3 VARCHAR(80) GENERATED ALWAYS AS (SUBSTR(col2,1,70)),
                 PRIMARY KEY (col1), UNIQUE KEY uidx(col3(10))) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/virtual_debug.test:371
INSERT INTO t1(col1, col2) VALUES(1, CONCAT(1, REPEAT('z',90)));
--#
-- source: suite/innodb/t/virtual_debug.test:373
REPLACE INTO t1(col1, col2) SELECT col1, col2 FROM t1;
--#
-- source: suite/innodb/t/virtual_debug.test:385
CREATE TABLE t1(a INT NOT NULL, d INT NOT NULL, b VARCHAR(198) NOT NULL, c CHAR(84), vbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL, vbidxcol CHAR(3) AS (substr(b, 1, 3)) VIRTUAL, INDEX(vbidxcol ASC)) ROW_FORMAT = DYNAMIC;
--#
-- source: suite/innodb/t/virtual_debug.test:387
INSERT INTO t1(a, d, b, c) VALUES(200, 300, '1.3.1415926535', 'hello world');
--#
-- source: suite/innodb/t/virtual_debug.test:393
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL altered WAIT_FOR dmls_done';
--#
-- source: suite/innodb/t/virtual_debug.test:399
SET DEBUG_SYNC = 'now WAIT_FOR altered';
--#
-- source: suite/innodb/t/virtual_debug.test:401
INSERT INTO t1(a, d, b, c) VALUES(201, 300, '3.1415926535', 'hello world');
--#
-- source: suite/innodb/t/virtual_debug.test:403
UPDATE t1 SET b = '6.1516179' WHERE a = 200;
--#
-- source: suite/innodb/t/virtual_debug.test:405
SET DEBUG_SYNC = 'now SIGNAL dmls_done';
--#
-- source: suite/innodb/t/virtual_debug.test:413
SET DEBUG_SYNC = 'reset';
--#
-- source: suite/innodb/t/virtual_debug.test:422
CREATE TABLE t1(a INT NOT NULL, d INT NOT NULL, b VARCHAR(198) NOT NULL, c CHAR(84), vbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL, vbidxcol CHAR(3) AS (substr(b, 1, 3)) VIRTUAL, INDEX(vbidxcol ASC)) ROW_FORMAT = REDUNDANT;
--#
-- source: suite/innodb/t/virtual_debug.test:463
CREATE TABLE t1(a INT NOT NULL, d INT NOT NULL, b VARCHAR(198) NOT NULL, c CHAR(84), vbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_debug.test:473
SET DEBUG_SYNC = 'inplace_after_index_build SIGNAL altered WAIT_FOR dmls_done';
--#
-- source: suite/innodb/t/virtual_debug.test:509
CREATE TABLE t1(a INT PRIMARY KEY, b INT, c INT GENERATED ALWAYS AS(b+1) VIRTUAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug.test:511
INSERT INTO t1(a, b) VALUES(1, 1);
--#
-- source: suite/innodb/t/virtual_debug.test:515
SET DEBUG_SYNC = 'row_log_apply_after SIGNAL s1 WAIT_FOR s2';
--#
-- source: suite/innodb/t/virtual_debug.test:522
SET DEBUG_SYNC = 'row_ins_sec_index_enter SIGNAL s2 WAIT_FOR s3';
--#
-- source: suite/innodb/t/virtual_debug.test:530
SET DEBUG_SYNC ='now SIGNAL s3';
--#
-- source: suite/innodb/t/virtual_debug.test:539
INSERT INTO t1(a, b) VALUES(3, 3);
--#
-- source: suite/innodb/t/virtual_debug.test:551
CREATE TABLE t1 (
   pkey INT(11) PRIMARY KEY,
   a VARCHAR(100),
   v VARCHAR(100) GENERATED ALWAYS AS (SUBSTRING(a,2,2)) VIRTUAL,
   c varchar(100),
  UNIQUE KEY k (v)
);
--#
-- source: suite/innodb/t/virtual_debug.test:558
INSERT INTO t1 ( pkey,a,c) VALUES (149,'bata','test');
--#
-- source: suite/innodb/t/virtual_debug.test:559
SELECT pkey,a,v FROM t1;
--#
-- source: suite/innodb/t/virtual_debug.test:560
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL index_built WAIT_FOR S2';
--#
-- source: suite/innodb/t/virtual_debug.test:565
SET DEBUG_SYNC = 'now WAIT_FOR index_built';
--#
-- source: suite/innodb/t/virtual_debug.test:566
UPDATE t1 SET a='tata' WHERE pkey=149;
--#
-- source: suite/innodb/t/virtual_debug.test:567
SET DEBUG_SYNC ='now signal S2';
--#
-- source: suite/innodb/t/virtual_debug.test:576
CREATE TABLE t1 (
   pkey INT(11) PRIMARY KEY,
   a VARCHAR(100),
   v VARCHAR(100) GENERATED ALWAYS AS (SUBSTRING(a,2,2)) VIRTUAL,
   c varchar(100),
   v1 VARCHAR(100) GENERATED ALWAYS AS (SUBSTRING(c,2,2)) VIRTUAL,
   KEY k (v),
   KEY v (v1)
);
--#
-- source: suite/innodb/t/virtual_debug.test:585
INSERT INTO t1 (pkey, a, c) VALUES (149, 'bata', 'test');
--#
-- source: suite/innodb/t/virtual_debug.test:586
INSERT INTO t1 (pkey, a, c) VALUES (150, 'bata', 'test');
--#
-- source: suite/innodb/t/virtual_debug.test:587
INSERT INTO t1 (pkey, a, c) VALUES (160, 'bata', 'test');
--#
-- source: suite/innodb/t/virtual_debug.test:588
SELECT pkey, a, v, c, v1 FROM t1;
--#
-- source: suite/innodb/t/virtual_debug.test:595
UPDATE t1 SET c = 'best' WHERE pkey = 149;
--#
-- source: suite/innodb/t/virtual_debug.test:596
UPDATE t1 SET a = 'tata' WHERE pkey = 150;
--#
-- source: suite/innodb/t/virtual_debug.test:597
UPDATE t1 SET a = 'tata', c = 'best' WHERE pkey = 160;
--#
-- source: suite/innodb/t/virtual_debug.test:607
CREATE TABLE t1(
   j SERIAL PRIMARY KEY,
   a VARCHAR(36),
   isa BOOLEAN,
   ab VARCHAR(36) AS (IF(`isa`,`a`,NULL )),
   KEY k(ab)
);
--#
-- source: suite/innodb/t/virtual_debug.test:614
INSERT INTO t1 (a, isa) VALUES ('test', 1);
--#
-- source: suite/innodb/t/virtual_debug.test:621
UPDATE t1 SET isa=0 ;
--#
-- source: suite/innodb/t/virtual_debug.test:623
SELECT j,a,isa,ab FROM t1;
--#
-- source: suite/innodb/t/virtual_debug.test:629
UPDATE t1 SET isa = 1 WHERE a = 'test' AND isa = 0;
--#
-- source: suite/innodb/t/virtual_debug.test:641
INSERT INTO t1 VALUES(1), (1);
--#
-- source: suite/innodb/t/virtual_debug.test:643
set session debug = '+d, force_virtual_col_build_fail';
--#
-- source: suite/innodb/t/virtual_debug.test:678
set session debug = '-d, force_virtual_col_build_fail';
--#
-- source: suite/innodb/t/virtual_debug.test:692
CREATE INDEX idx ON t1 ( ( c1 = 127 ) , ( c1 + c1 ) , c1 , ( c1 + - -1 ) , (c1 > 26 ) ) ;
--#
-- source: suite/innodb/t/virtual_debug.test:699
SELECT ID INTO @tid FROM mysql.tables WHERE NAME='t1';
--#
-- source: suite/innodb/t/virtual_debug.test:700
SELECT NAME, ORDINAL_POSITION, TYPE, HIDDEN, GENERATION_EXPRESSION_UTF8 FROM mysql.columns WHERE TABLE_ID=@tid ORDER BY ORDINAL_POSITION;
--#
-- source: suite/innodb/t/virtual_debug.test:711
SET @old_binlog_row_image = @@binlog_row_image;
--#
-- source: suite/innodb/t/virtual_debug.test:712
SET @@session.binlog_row_image = 'MINIMAL';
--#
-- source: suite/innodb/t/virtual_debug.test:715
CREATE TABLE t (pid int PRIMARY KEY,
                uid int,
                vid int AS (uid) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_debug.test:720
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL start_dml WAIT_FOR resume_ddl';
--#
-- source: suite/innodb/t/virtual_debug.test:723
SET DEBUG_SYNC= 'now WAIT_FOR start_dml';
--#
-- source: suite/innodb/t/virtual_debug.test:726
INSERT INTO t(pid, uid) VALUES (1,10);
--#
-- source: suite/innodb/t/virtual_debug.test:730
UPDATE t SET pid = 2 WHERE pid = 1;
--#
-- source: suite/innodb/t/virtual_debug.test:732
SET DEBUG_SYNC= 'now SIGNAL resume_ddl';
--#
-- source: suite/innodb/t/virtual_debug.test:772
INSERT INTO t(pid) VALUES (1);
--#
-- source: suite/innodb/t/virtual_debug.test:799
select * from t where VID=10;
--#
-- source: suite/innodb/t/virtual_debug.test:824
delete from t limit 1;
--#
-- source: suite/innodb/t/virtual_debug.test:827
SET @@session.binlog_row_image = @old_binlog_row_image;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:6
CREATE TABLE `t` (
  `a` BLOB,
  `b` BLOB,
  `c` BLOB GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
  `h` VARCHAR(10) DEFAULT NULL,
  `i` int
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:26
CREATE TABLE t (
  a TINYBLOB,
  b TINYBLOB,
  c TINYBLOB GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
  h VARCHAR(10) DEFAULT NULL,
  i INT
) ROW_FORMAT=COMPACT ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:40
UPDATE t SET a = REPEAT('m', 100) WHERE a like "aaa%";
--#
-- source: suite/innodb/t/virtual_debug_purge.test:64
CREATE INDEX idx ON t1(x);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:67
UPDATE t1 SET id = 10 WHERE id = 1;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:83
INSERT INTO t1(a, b) VALUES (1, 1), (2, 2), (3, 3);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:93
UPDATE t1 SET a = 4, b = 4 WHERE a = 3;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:95
INSERT INTO t1(a, b) VALUES (5, 5);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:97
SET DEBUG_SYNC= 'inplace_after_index_build SIGNAL uncommitted WAIT_FOR purged';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:99
ALTER TABLE t1 ADD COLUMN c INT GENERATED ALWAYS AS(a+b), ADD INDEX idx (c), ALGORITHM=INPLACE, LOCK=NONE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:103
SET DEBUG_SYNC= 'now WAIT_FOR uncommitted';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:113
SET DEBUG_SYNC= 'now SIGNAL purged';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:125
CREATE TABLE t1 (a INT, b INT, c INT GENERATED ALWAYS AS(a+b));
--#
-- source: suite/innodb/t/virtual_debug_purge.test:127
INSERT INTO t1(a, b) VALUES (1, 1), (2, 2), (3, 3), (4, 4);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:136
UPDATE t1 SET a = 2, b = 2 WHERE a = 5;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:138
INSERT INTO t1(a, b) VALUES (6, 6);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:148
UPDATE t1 SET a = 7, b = 7 WHERE a = 4;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:150
INSERT INTO t1(a, b) VALUES (8, 8);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:179
CREATE TABLE t1 (a INT, b INT,
 a1 INT GENERATED ALWAYS AS (a) VIRTUAL, INDEX(a1)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:183
INSERT INTO t1 (a,b) VALUES(1,1);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:192
UPDATE t1 SET a=0;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:194
ALTER TABLE t1 DROP COLUMN a1, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:195
ALTER TABLE t1 ADD COLUMN b1 INT GENERATED ALWAYS AS (b) VIRTUAL, ADD
INDEX(b1),
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:211
SELECT b1 FROM t1;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:215
ALTER TABLE t1
ADD COLUMN a1 INT GENERATED ALWAYS AS (a) VIRTUAL,
ADD COLUMN a2 INT GENERATED ALWAYS AS (a + b) VIRTUAL,
ADD COLUMN a3 INT GENERATED ALWAYS AS (a - b) VIRTUAL,
ADD COLUMN a4 INT GENERATED ALWAYS AS (a - b) VIRTUAL,
ADD INDEX(a1), ADD INDEX(a2), ADD INDEX(a3), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:222
CREATE TABLE t2 (
  a BLOB,
  b BLOB,
  c BLOB GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
  h VARCHAR(10) DEFAULT NULL
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:233
CREATE INDEX idx ON t2(c(100));
--#
-- source: suite/innodb/t/virtual_debug_purge.test:235
INSERT INTO t1 (a, b) VALUES(1,1);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:246
UPDATE t1 SET b=0;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:248
ALTER TABLE t1 DROP COLUMN a3, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:251
ALTER TABLE t1 DROP COLUMN a2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:252
UPDATE t1 SET b=3;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:254
ALTER TABLE t1 ADD COLUMN b2 INT GENERATED ALWAYS AS (b) VIRTUAL,
ADD INDEX(b2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:256
UPDATE t1 SET b=9;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:258
ALTER TABLE t1 ADD COLUMN b3 INT GENERATED ALWAYS AS (a) VIRTUAL,
ADD INDEX(b3), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:261
UPDATE t1 SET b=10;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:263
ALTER TABLE t2 DROP COLUMN c;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:265
UPDATE t2 SET a = REPEAT('s', 6000) WHERE a like 'aaa%';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:267
ALTER TABLE t2 ADD COLUMN x1 BLOB GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
ADD COLUMN x2 BLOB GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
ADD INDEX(x1(100), x2(120)), ADD INDEX (x1(20));
--#
-- source: suite/innodb/t/virtual_debug_purge.test:271
UPDATE t1 SET a=5;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:273
UPDATE t2 SET a = REPEAT('m', 16000) WHERE a like 'sss%';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:275
ALTER TABLE t1 DROP COLUMN b2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:277
UPDATE t1 SET a=6;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:279
ALTER TABLE t2 DROP COLUMN x1, DROP COLUMN x2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:281
UPDATE t2 SET a = REPEAT('x', 1000) WHERE a like 'mmm%';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:283
ALTER TABLE t1 DROP INDEX b3;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:284
UPDATE t1 SET a=100;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:302
DROP TABLE t2, t1, t0;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:304
CREATE TABLE t1 (a VARCHAR(30), b INT, a2 VARCHAR(30) GENERATED ALWAYS AS (a) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_debug_purge.test:307
CREATE INDEX idx ON t1(a2(10), b, a2(20));
--#
-- source: suite/innodb/t/virtual_fk.test:17
EXPLAIN SELECT fld2 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:20
SELECT fld2 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:27
CREATE TABLE t1(fld1 INT NOT NULL, fld2 INT NOT NULL PRIMARY KEY,
                KEY(fld1));
--#
-- source: suite/innodb/t/virtual_fk.test:29
CREATE TABLE t2(fld1 INT, fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
                FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE SET NULL);
--#
-- source: suite/innodb/t/virtual_fk.test:45
CREATE TABLE t2(fld1 INT, fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON DELETE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:51
DELETE FROM t1 WHERE fld1= 1;
--#
-- source: suite/innodb/t/virtual_fk.test:62
CREATE TABLE t2(fld1 INT, fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON DELETE SET NULL);
--#
-- source: suite/innodb/t/virtual_fk.test:82
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT, fld3 INT AS (fld2) VIRTUAL,
		KEY(fld3, fld1),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:85
INSERT INTO t1(fld1) VALUES(1);
--#
-- source: suite/innodb/t/virtual_fk.test:86
INSERT INTO t2(fld1, fld2) VALUES(1, 3);
--#
-- source: suite/innodb/t/virtual_fk.test:88
SELECT fld3, fld1 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:91
EXPLAIN SELECT fld3, fld1 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:99
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
		fld3 INT AS (fld2) VIRTUAL, KEY(fld3), KEY(fld2),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:103
INSERT INTO t2(fld1) VALUES(1);
--#
-- source: suite/innodb/t/virtual_fk.test:112
EXPLAIN SELECT fld3 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:119
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL, KEY vk(fld2),
                KEY(fld1), FOREIGN KEY(fld1) REFERENCES t1(fld1)
                ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:126
SELECT fld2, fld1 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:129
EXPLAIN SELECT fld2, fld1 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:131
ALTER TABLE t2 DROP INDEX vk, ALGORITHM= COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:167
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
		KEY(fld1), FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:175
ALTER TABLE t2 ADD INDEX vk(fld2), ALGORITHM= COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:187
CREATE TABLE t2(fld1 INT NOT NULL,fld2 INT AS (fld1) VIRTUAL,
		KEY(fld1), FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:195
ALTER TABLE t2 ADD INDEX vk(fld2), ALGORITHM= INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:208
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL, KEY vk(fld3, fld1),
		KEY(fld1), FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:213
INSERT INTO t2(fld1, fld2) VALUES(1, 2);
--#
-- source: suite/innodb/t/virtual_fk.test:244
alter TABLE t2 DROP INDEX vk, ALGORITHM= INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:256
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL, KEY(fld1),
                FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:263
alter TABLE t2 ADD INDEX vk(fld3, fld1), ALGORITHM= COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:276
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
                KEY(fld1), KEY(fld2, fld1),
                FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:279
CREATE TABLE t3(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
                KEY(fld2, fld1),
                FOREIGN KEY(fld1) REFERENCES t2(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:283
INSERT INTO t2(fld1) VALUES(1), (2);
--#
-- source: suite/innodb/t/virtual_fk.test:284
INSERT INTO t3(fld1) VALUES(1), (2);
--#
-- source: suite/innodb/t/virtual_fk.test:285
UPDATE t1 SET fld1= 4 WHERE fld1= 1;
--#
-- source: suite/innodb/t/virtual_fk.test:292
EXPLAIN SELECT fld2, fld1 FROM t3;
--#
-- source: suite/innodb/t/virtual_fk.test:295
SELECT fld2, fld1 FROM t3;
--#
-- source: suite/innodb/t/virtual_fk.test:299
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL, KEY(fld3, fld1), KEY(fld1),
		FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:302
CREATE TABLE t3(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL, KEY(fld3, fld1),
		FOREIGN KEY(fld1) REFERENCES t2(fld1) ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:314
EXPLAIN SELECT fld3, fld1 FROM t3;
--#
-- source: suite/innodb/t/virtual_fk.test:316
SELECT fld3, fld1 FROM t3;
--#
-- source: suite/innodb/t/virtual_fk.test:320
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
                KEY(fld1), KEY(fld2, fld1),
                FOREIGN KEY(fld1) REFERENCES t1(fld1) ON DELETE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:323
CREATE TABLE t3(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
                KEY(fld2, fld1), FOREIGN KEY(fld1) REFERENCES t2(fld1)
                ON DELETE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:343
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL,
		KEY(fld3, fld1), KEY(fld1),
		FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON DELETE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:348
CREATE TABLE t3(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL, KEY(fld3, fld1),
		FOREIGN KEY(fld1) REFERENCES t2(fld1)
		ON DELETE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:369
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		KEY(fld2, fld1),
		FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON DELETE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:376
RENAME TABLE t2 to t3;
--#
-- source: suite/innodb/t/virtual_fk.test:384
DROP TABLE t3, t1;
--#
-- source: suite/innodb/t/virtual_fk.test:388
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:395
ALTER TABLE t2 ADD INDEX vk(fld2), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:397
UPDATE t1 SET fld1= 3 WHERE fld1= 2;
--#
-- source: suite/innodb/t/virtual_fk.test:409
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (100/fld1) VIRTUAL,
		KEY(fld2),
		FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:417
UPDATE t1 SET fld1= 0 WHERE fld1= 2;
--#
-- source: suite/innodb/t/virtual_fk.test:427
SET sql_mode = STRICT_ALL_TABLES;
--#
-- source: suite/innodb/t/virtual_fk.test:449
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL, KEY(fld2));
--#
-- source: suite/innodb/t/virtual_fk.test:451
ALTER TABLE t2 ADD FOREIGN KEY (fld1)
		REFERENCES t1(fld1) ON UPDATE CASCADE,
		ALGORITHM=copy;
--#
-- source: suite/innodb/t/virtual_fk.test:471
ALTER TABLE t2 ADD FOREIGN KEY (fld1)
		REFERENCES t1(fld1) ON UPDATE CASCADE,
		ALGORITHM=inplace;
--#
-- source: suite/innodb/t/virtual_fk.test:489
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
		CONSTRAINT fidx FOREIGN KEY (fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:495
ALTER TABLE t2 DROP FOREIGN KEY fidx, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:513
ALTER TABLE t2 DROP FOREIGN KEY fidx, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:529
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_fk.test:533
ALTER TABLE t2 ADD INDEX(fld2), ADD FOREIGN KEY (fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE, ALGORITHM=copy;
--#
-- source: suite/innodb/t/virtual_fk.test:552
ALTER TABLE t2 ADD INDEX(fld2), ADD FOREIGN KEY (fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE, ALGORITHM=inplace;
--#
-- source: suite/innodb/t/virtual_fk.test:567
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		CONSTRAINT fidx FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:573
ALTER TABLE t2 ADD INDEX(fld2), DROP FOREIGN KEY fidx, ALGORITHM=copy;
--#
-- source: suite/innodb/t/virtual_fk.test:593
ALTER TABLE t2 ADD INDEX(fld2), DROP FOREIGN KEY fidx, ALGORITHM=inplace;
--#
-- source: suite/innodb/t/virtual_fk.test:607
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		KEY idx(fld2));
--#
-- source: suite/innodb/t/virtual_fk.test:612
ALTER TABLE t2 DROP INDEX idx, ADD FOREIGN KEY (fld1) REFERENCES t1(fld1)
	       ON UPDATE CASCADE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:632
ALTER TABLE t2 DROP INDEX idx, ADD FOREIGN KEY (fld1) REFERENCES t1(fld1)
	       ON UPDATE CASCADE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:647
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		KEY idx(fld2),
		CONSTRAINT fidx FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:654
ALTER TABLE t2 DROP KEY idx, DROP FOREIGN KEY fidx, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:675
ALTER TABLE t2 DROP KEY idx, DROP FOREIGN KEY fidx, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:688
CREATE TABLE t1 (f1 INT NOT NULL PRIMARY KEY)ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_fk.test:689
CREATE TABLE t2 (f1 INT NOT NULL, f2 INT AS (f1) VIRTUAL,
		 KEY (f1, f2), FOREIGN KEY(f1) REFERENCES t1(f1))ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_fk.test:692
INSERT INTO t2(f1) VALUES(1);
--#
-- source: suite/innodb/t/virtual_fk.test:693
EXPLAIN SELECT f1, f2 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:694
SELECT f1, f2 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:696
INSERT INTO t2(f1) VALUES(2);
--#
-- source: suite/innodb/t/virtual_fk.test:701
CREATE TABLE t2 (f1 INT NOT NULL, f2 INT AS (f1) VIRTUAL,
		 KEY (f1, f2), FOREIGN KEY(f1) REFERENCES t1(f1)
		 ON UPDATE CASCADE)ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_fk.test:708
UPDATE t1 SET f1 = 2 WHERE f1 = 1;
--#
-- source: suite/innodb/t/virtual_fk.test:716
CREATE TABLE t2 (f1 INT NOT NULL, f2 INT AS (f1) VIRTUAL,
		 KEY (f1, f2))ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_fk.test:721
ALTER TABLE t2 ADD FOREIGN KEY (f1) REFERENCES t1(f1)
		   ON UPDATE CASCADE, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:724
UPDATE t1 SET f1 = 3;
--#
-- source: suite/innodb/t/virtual_fk.test:736
ALTER TABLE t2 ADD FOREIGN KEY (f1) REFERENCES t1(f1)
		   ON UPDATE CASCADE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:752
ALTER TABLE t2 DROP COLUMN f2, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk.test:754
EXPLAIN SELECT f1, f3 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:755
SELECT f1, f3 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:767
ALTER TABLE t2 DROP COLUMN f2, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/virtual_fk.test:777
CREATE TABLE `emails` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/virtual_fk.test:783
CREATE TABLE `email_stats` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `email_id` int(10) unsigned DEFAULT NULL,
  `date_sent` datetime NOT NULL,
  `generated_sent_date` date GENERATED ALWAYS AS
(concat(year(`date_sent`),'-',lpad(month(`date_sent`),2,'0'),
'-',lpad(dayofmonth(`date_sent`),2,'0'))) VIRTUAL,
  PRIMARY KEY (`id`),
  KEY `IDX_ES1` (`email_id`),
  KEY `mautic_generated_sent_date_email_id`
(`generated_sent_date`,`email_id`),
  CONSTRAINT `FK_ES1` FOREIGN KEY (`email_id`) REFERENCES
  `emails` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/virtual_fk.test:799
CREATE TABLE `emails_metadata` (
  `email_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`email_id`),
  CONSTRAINT `FK_EM1` FOREIGN KEY (`email_id`) REFERENCES
`emails` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
ROW_FORMAT=DYNAMIC;
--#
-- source: suite/innodb/t/virtual_fk.test:810
INSERT INTO `emails_metadata` VALUES (1);
--#
-- source: suite/innodb/t/virtual_fk.test:815
DROP TABLE `emails_metadata`;
--#
-- source: suite/innodb/t/virtual_fk_restart.test:17
alter TABLE t2 ADD INDEX vk(fld3, fld1), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_fk_restart.test:18
UPDATE t1 SET fld1=3;
--#
-- source: suite/innodb/t/virtual_fk_restart.test:36
CREATE TEMPORARY TABLE t2 (fld1 INT NOT NULL)ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_index.test:7
CREATE TABLE t1 (a INT, a1 INT GENERATED ALWAYS AS (a) VIRTUAL, a2 INT
GENERATED ALWAYS AS (a) VIRTUAL, a3 INT GENERATED ALWAYS AS (a) VIRTUAL, a4
INT GENERATED ALWAYS AS (a) VIRTUAL, a5 INT GENERATED ALWAYS AS (a) VIRTUAL,
a6 INT GENERATED ALWAYS AS (a) VIRTUAL, a7 INT GENERATED ALWAYS AS (a)
VIRTUAL, a8 INT GENERATED ALWAYS AS (a) VIRTUAL, a9 INT GENERATED ALWAYS AS
(a) VIRTUAL, INDEX(a1, a2, a3, a4, a5, a6, a7, a8, a9)) ;
--#
-- source: suite/innodb/t/virtual_index.test:14
INSERT INTO t1(a) VALUES(10);
--#
-- source: suite/innodb/t/virtual_index.test:16
SELECT * FROM t1 WHERE a1=10 AND a2 = 10 AND a3 =10 AND a4 = 10 AND a5=10 AND
a6=10 AND a7=10 AND a8=10 AND a9=10;
--#
-- source: suite/innodb/t/virtual_index.test:25
SET @@SESSION.sql_mode=0;
--#
-- source: suite/innodb/t/virtual_index.test:27
CREATE TABLE t1(
c1 int(1)AUTO_INCREMENT,
	c2 int(1),
	c3 int(1)GENERATED ALWAYS AS ((c2 + c2)) VIRTUAL,
	c4 int(1)GENERATED ALWAYS AS ((c3 + c2)) VIRTUAL,
	c5 date,
	c6 date GENERATED ALWAYS AS((c5 + interval 30 day)) VIRTUAL,
	c7 DATE,
	c8 time,
	c9 DATE GENERATED ALWAYS AS(addtime(c7,c8)) VIRTUAL,
	c10 time GENERATED ALWAYS AS(addtime(c7,c8)) VIRTUAL,
	c11 DATE GENERATED ALWAYS AS(addtime(c9,c8)) VIRTUAL,
	c12 CHAR(1),
	c13 CHAR(1)GENERATED ALWAYS AS (concat(c12,c12)) VIRTUAL,
	c14 CHAR(2)GENERATED ALWAYS AS (concat(c13,'x')) VIRTUAL,
	PRIMARY KEY(c1),
	KEY c4_6(c4,c11)
)ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_index.test:46
CREATE TABLE t2(
	c1 int(1)AUTO_INCREMENT,
	c2 int(1),
	c3 int(1)GENERATED ALWAYS AS ((c2 + c2)) VIRTUAL,
	c4 int(1)GENERATED ALWAYS AS ((c3 + c2)) VIRTUAL,
	c5 date,
	c6 date GENERATED ALWAYS AS((c5 + interval 30 day)) VIRTUAL,
	c6a date GENERATED ALWAYS AS((c6 + interval 30 day)) VIRTUAL,
	c7 DATE,
	c8 time,
	c9 DATE GENERATED ALWAYS AS(addtime(c7,c8)) VIRTUAL,
	c10 time GENERATED ALWAYS AS(addtime(c7,c8)) VIRTUAL,
	c11 DATE GENERATED ALWAYS AS(addtime(c9,c8)) VIRTUAL,
	c11a time GENERATED ALWAYS AS(addtime(c7,c10)) VIRTUAL,
	c12 CHAR(1),
	c13 CHAR(2)GENERATED ALWAYS AS (concat(c12,c12)) VIRTUAL,
	c14 CHAR(4)GENERATED ALWAYS AS (concat(c13,'x')) VIRTUAL,
	PRIMARY KEY(c1),
	KEY c13(c13),
	KEY c4_6(c4,c11)
)ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_index.test:67
INSERT INTO t2(c1,c2,c5,c7,c8,c12)VALUES (0,0,0,0,0,'v');
--#
-- source: suite/innodb/t/virtual_index.test:69
CREATE TABLE t3(
	c1 int(1)AUTO_INCREMENT,
	c2 int(1),
	c3 int(1)GENERATED ALWAYS AS ((c2 + c2)) VIRTUAL,
	c4 int(1)GENERATED ALWAYS AS ((c3 + c2)) VIRTUAL,
	c5 date,
	c7 DATE,
	c8 time,
	c9 DATE GENERATED ALWAYS AS(addtime(c7,c8)) VIRTUAL,
	c11 DATE GENERATED ALWAYS AS(addtime(c9,c8)) VIRTUAL,
	c12 CHAR(1),
	PRIMARY KEY(c1),
	KEY c4_6(c4,c11)
)ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_index.test:83
INSERT INTO t3(c1,c2,c5,c7,c8,c12)VALUES
(0,0,0,0,0,'q'),(0,0,0,0,0,'g'),(0,0,0,0,0,'l'),(0,0,0,0,0,1),(0,0,0,0,0,'v'),
(0,1,0,0,0,'c'),(0,0,0,0,0,'x');
--#
-- source: suite/innodb/t/virtual_index.test:87
UPDATE
t2 AS O1,t3 AS O2
SET O1.c12=1
WHERE O1.c14 NOT IN
(
SELECT
DISTINCT I1.c14 AS y
FROM t1 AS I1
ORDER BY I1.c14);
--#
-- source: suite/innodb/t/virtual_index.test:97
SET @@SESSION.sql_mode=default;
--#
-- source: suite/innodb/t/virtual_index.test:104
CREATE TABLE `ibstd_08` (
 `nc00577` tinyint(4) DEFAULT NULL,
  `nc07844` varchar(41) DEFAULT NULL,
  `gc01908` point NOT NULL,
  `nc04156` char(17) DEFAULT NULL,
  `nc09536` longblob NOT NULL,
  `nc09231` decimal(10,0) NOT NULL,
  `a` int(11) NOT NULL,
  `b` varchar(198) NOT NULL,
  `nc04560` mediumtext,
  `c` char(187) DEFAULT NULL,
  `vbidxcol` char(3) GENERATED ALWAYS AS (substr(`b`,1,3)) VIRTUAL,
  `gc00881` polygon NOT NULL,
  `nc05121` int(11) NOT NULL DEFAULT '85941481',
  KEY `a` (`a`),
  KEY `b` (`b`(3),`a`),
  KEY `c` (`c`(99),`b`(25)),
  KEY `b_2` (`b`(5),`c`(10),`a`),
  KEY `vbidxcol` (`vbidxcol`),
  KEY `a_2` (`a`,`vbidxcol`),
  KEY `vbidxcol_2` (`vbidxcol`),
  FULLTEXT KEY `ftsic` (`c`,`b`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_index.test:129
ALTER TABLE ibstd_08  ADD COLUMN nc07006 BIGINT  AUTO_INCREMENT NOT NULL  , ADD KEY auto_nc07006(nc07006);
--#
-- source: suite/innodb/t/virtual_index.test:131
DROP TABLE ibstd_08;
--#
-- source: suite/innodb/t/virtual_index.test:138
create table t (a int) engine=innodb;
--#
-- source: suite/innodb/t/virtual_index.test:139
create table s (
b int generated always as (1) virtual,
c int,
d int generated always as (1) virtual not null,
key (d)
) engine=innodb;
--#
-- source: suite/innodb/t/virtual_index.test:146
insert into t(a) values ((select d from s for update));
--#
-- source: suite/innodb/t/virtual_index.test:147
insert into s(c) values ('');
--#
-- source: suite/innodb/t/virtual_index.test:150
drop table if exists t,s;
--#
-- source: suite/innodb/t/virtual_index.test:155
CREATE TABLE t1 (
     col1 int(11) NOT NULL,
     col2 int(11) DEFAULT NULL,
     col3 int(11) NOT NULL,
     col4 int(11) DEFAULT NULL,
     col5 int(11) GENERATED ALWAYS AS ((col1 % col4)) VIRTUAL,
     col6 int(11) GENERATED ALWAYS AS ((col2 - col4)) VIRTUAL,
     col5x int(11) GENERATED ALWAYS AS ((col3 / col2)) VIRTUAL,
     col6b varchar(20) GENERATED ALWAYS AS (col2) VIRTUAL,
     col6x int(11) GENERATED ALWAYS AS ((col2 % col1)) VIRTUAL,
     col7 int(11) GENERATED ALWAYS AS ((col6x + col5x)) VIRTUAL,
     col8 int(11) GENERATED ALWAYS AS ((col5x / col5)) VIRTUAL,
     col7x int(11) GENERATED ALWAYS AS ((col5x + col5)) VIRTUAL,
     col8x int(11) GENERATED ALWAYS AS ((col5 / col5x)) VIRTUAL,
     col9 text,
     col2b varchar(20) GENERATED ALWAYS AS (col4) VIRTUAL,
     col8a int(11) GENERATED ALWAYS AS (col2) VIRTUAL,
     col4b varchar(20) GENERATED ALWAYS AS (col4) VIRTUAL,
     col1c int(11) GENERATED ALWAYS AS ((col2 * col1)) VIRTUAL,
     extra int(11) DEFAULT NULL,
     col5c int(11) GENERATED ALWAYS AS ((col1 / col1)) VIRTUAL,
     col6a bigint(20) GENERATED ALWAYS AS ((col3 / col1)) VIRTUAL,
     col1a varchar(20) GENERATED ALWAYS AS (col6) VIRTUAL,
     col6c int(11) GENERATED ALWAYS AS ((col2 % col2)) VIRTUAL,
     col7c bigint(20) GENERATED ALWAYS AS ((col2 / col1)) VIRTUAL,
     col2c int(11) GENERATED ALWAYS AS ((col5 % col5)) VIRTUAL,
     col1b int(11) GENERATED ALWAYS AS ((col1 / col2)) VIRTUAL,
     col3b bigint(20) GENERATED ALWAYS AS ((col6x % col6)) VIRTUAL,
     UNIQUE KEY idx7 (col1,col3,col2),
     UNIQUE KEY uidx (col9(10)),
     KEY idx15 (col9(10) DESC,col2 DESC),
     KEY idx10 (col9(10) DESC,col1 DESC),
     KEY idx11 (col6x DESC),
     KEY idx6 (col9(10) DESC,col7 DESC),
     KEY idx14 (col6 DESC)
   ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_index.test:195
ALTER TABLE t1 ADD COLUMN col7a INT GENERATED ALWAYS AS (col5x % col6x)
VIRTUAL, ADD FULLTEXT KEY ftidx ( col9 ), algorithm=inplace;
--#
-- source: suite/innodb/t/virtual_index.test:199
CREATE FULLTEXT INDEX idx ON t1(col9);
--#
-- source: suite/innodb/t/virtual_index.test:207
CREATE TABLE t1 (
	col1 int(11) NOT NULL,
	col2 int(11) DEFAULT NULL,
	col3 int(11) NOT NULL,
	col4 int(11) DEFAULT NULL);
--#
-- source: suite/innodb/t/virtual_index.test:216
ALTER TABLE t1 ADD COLUMN col7a INT GENERATED ALWAYS AS (col1 % col2)
VIRTUAL, ADD UNIQUE index idx (col1), algorithm=inplace;
--#
-- source: suite/innodb/t/virtual_index.test:221
CREATE TABLE t1 (
     col1 int(11) NOT NULL,
     col2 int(11) DEFAULT NULL,
     col3 int(11) NOT NULL,
     col4 int(11) DEFAULT NULL,
     col5 int(11) GENERATED ALWAYS AS ((col2 - col4)) VIRTUAL,
     col6 int(11) GENERATED ALWAYS AS ((col5 + col1)) VIRTUAL,
     col7 bigint(20) GENERATED ALWAYS AS ((col2 / col1)) VIRTUAL,
     col8 int(11) GENERATED ALWAYS AS ((col5 % col5)) VIRTUAL,
     col9 text,
     KEY idx1 (col5 DESC),
     KEY idx2 (col6)
   ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/virtual_index.test:237
INSERT INTO t1(col1, col2, col3, col4, col9) VALUES (10, 50, 40, 300, "lope");
--#
-- source: suite/innodb/t/virtual_index.test:238
INSERT INTO t1(col1, col2, col3, col4, col9) VALUES (100, 3240, 4000, 11, "dskf");
--#
-- source: suite/innodb/t/virtual_index.test:239
INSERT INTO t1(col1, col2, col3, col4, col9) VALUES (5, 400, 20, 900, "hqal");
--#
-- source: suite/innodb/t/virtual_index.test:243
SELECT col5 FROM t1;
--#
-- source: suite/innodb/t/virtual_index.test:245
SELECT col6 FROM t1;
--#
-- source: suite/innodb/t/virtual_index.test:248
SELECT col7 FROM t1;
--#
-- source: suite/innodb/t/virtual_index.test:249
ALTER TABLE t1 ADD INDEX idx3 (col7 DESC);
--#
-- source: suite/innodb/t/virtual_index.test:256
ALTER TABLE t1 DROP INDEX idx3, ADD INDEX idx3 (col7 ASC);
--#
-- source: suite/innodb/t/virtual_index.test:267
CREATE TABLE t1 (doc json DEFAULT NULL);
--#
-- source: suite/innodb/t/virtual_index.test:268
ALTER TABLE t1 ADD Name char(52) AS (doc->>"$.Name"), ADD INDEX n (Name);
--#
-- source: suite/innodb/t/virtual_index.test:277
CREATE TABLE t1(
        a INT not null,
        b CHAR(4) not null,
        c TEXT GENERATED ALWAYS AS ((a <> b)) VIRTUAL,
        UNIQUE KEY i1 (a),
        UNIQUE KEY i2 (c(1))
        ) ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_index.test:285
insert into t1 set a=0;
--#
-- source: suite/innodb/t/virtual_index.test:286
replace into t1 set b ='1';
--#
-- source: suite/innodb/t/virtual_index.test:290
CREATE TABLE t1 (
        a VARCHAR(1000) GENERATED ALWAYS AS ('1') VIRTUAL,
        b VARCHAR(1000) NOT NULL,
        c VARCHAR(1000) GENERATED ALWAYS AS (b) STORED NOT NULL,
        KEY (b(1)),
        KEY (a(1))
        ) ENGINE=INNODB
        ROW_FORMAT=COMPRESSED
        KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/virtual_index.test:299
INSERT INTO t1(b) VALUES(REPEAT('a',947));
--#
-- source: suite/innodb/t/virtual_index.test:311
CREATE TABLE t1 (
  col1 blob,
  col3 blob,
  col4 blob,
  col5 blob GENERATED ALWAYS AS ((col1 - col4)) VIRTUAL,
  col5x blob GENERATED ALWAYS AS ((col1 / col3)) VIRTUAL,
  col9 text,
  col2b blob GENERATED ALWAYS AS ((col5x / col5)) VIRTUAL,
  KEY idx7 (col9(10), col5(5)),
  KEY idx10 (col9(10), col2b(5))
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_index.test:322
INSERT INTO t1 (col1,col3,col4,col9) VALUES (REPEAT('a',20),REPEAT('a',20),REPEAT('a',20),REPEAT('a',20));
--#
-- source: suite/innodb/t/virtual_index.test:323
UPDATE t1 SET col1 = 50;
--#
-- source: suite/innodb/t/virtual_index.test:328
SET @@sql_mode=@org_mode;
--#
-- source: suite/innodb/t/virtual_index.test:350
CREATE TABLE t1 (
  c0 INT,
  v1 BIGINT GENERATED ALWAYS AS (c0 + 1) VIRTUAL,
  v2 BIGINT GENERATED ALWAYS AS (c0 + 2) VIRTUAL,
  v3 BIGINT GENERATED ALWAYS AS (c0 + 3) VIRTUAL,
  v4 BIGINT GENERATED ALWAYS AS (c0 + 4) VIRTUAL,
  v5 BIGINT GENERATED ALWAYS AS (c0 + 5) VIRTUAL,
  v6 BIGINT GENERATED ALWAYS AS (c0 + 6) VIRTUAL,
  v7 BIGINT GENERATED ALWAYS AS (c0 + 7) VIRTUAL,
  v8 BIGINT GENERATED ALWAYS AS (c0 + 8) VIRTUAL,
  KEY k1 (v1),
  KEY k2 (v2),
  KEY k3 (v3),
  KEY k4 (v4),
  KEY k5 (v5),
  KEY k6 (v6),
  KEY k7 (v7),
  KEY k8 (v8)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_index.test:370
INSERT INTO t1 (c0) VALUES (2758);
--#
-- source: suite/innodb/t/virtual_index.test:372
UPDATE t1 SET c0 = 2096364476 WHERE c0 = 2758;
--#
-- source: suite/innodb/t/virtual_index.test:374
SELECT COUNT(*) AS updated_row_count_using_k8
FROM t1 FORCE INDEX(k8)
WHERE v8 = 2096364484;
--#
-- source: suite/innodb/t/virtual_no_storage.test:2
CREATE TABLE t_8114 (a int) ENGINE = INNODB;
--#
-- source: suite/innodb/t/virtual_no_storage.test:4
ALTER TABLE t_8114 ADD b INT GENERATED  ALWAYS AS (a) VIRTUAL;
--#
-- source: suite/innodb/t/virtual_no_storage.test:6
SELECT NAME FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t_8114";
--#
-- source: suite/innodb/t/virtual_no_storage.test:8
SELECT NAME, POS, MTYPE, PRTYPE, LEN FROM INFORMATION_SCHEMA.INNODB_COLUMNS WHERE TABLE_ID IN (SELECT TABLE_ID FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t_8114") ORDER BY NAME;
--#
-- source: suite/innodb/t/virtual_no_storage.test:15
SELECT * FROM t_8114;
--#
-- source: suite/innodb/t/virtual_no_storage.test:17
DROP TABLE t_8114;
--#
-- source: suite/innodb/t/virtual_no_storage.test:19
CREATE TABLE t_8114 (Column_1 CHAR(5) GENERATED ALWAYS AS (PI()+5), Column_2  CHAR(5));
--#
-- source: suite/innodb/t/virtual_no_storage.test:21
SELECT NAME, FLAG, N_COLS FROM INFORMATION_SCHEMA.INNODB_TABLES WHERE NAME LIKE "%t_8114";
--#
-- source: suite/innodb/t/virtual_no_storage.test:32
ALTER TABLE t_8114 DROP Column_1;
--#
-- source: suite/innodb/t/virtual_stats.test:6
CREATE TABLE t (
  a INT,
  b INT,
  c INT GENERATED ALWAYS AS(a+b),
  d INT GENERATED ALWAYS AS(a+b+b),
  KEY idxa (a),
  KEY vidxcd (c, d)
) ENGINE=INNODB;
--#
-- source: suite/innodb/t/virtual_stats.test:15
INSERT INTO t (a,b) VALUES (1, 2);
--#
-- source: suite/innodb/t/virtual_stats.test:17
SELECT index_name, stat_name, stat_description
FROM mysql.innodb_index_stats
WHERE database_name = 'test' AND table_name = 't';
--#
-- source: suite/innodb/t/virtual_stats.test:21
ALTER TABLE t ADD COLUMN e INT GENERATED ALWAYS AS(a+a+b), ADD INDEX idxb (b), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_stats.test:27
ALTER TABLE t DROP COLUMN c, DROP INDEX idxa, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_stats.test:33
ALTER TABLE t ADD INDEX vidxe (e), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_stats.test:39
ALTER TABLE t ADD COLUMN f INT GENERATED ALWAYS AS(a + a), ADD INDEX vidxf (f), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/virtual_stats.test:45
ALTER TABLE t DROP INDEX vidxcd;
--#
-- source: suite/innodb/t/virtual_uncommitted.test:14
SET @page_size = @@innodb_page_size;
--#
-- source: suite/innodb/t/virtual_uncommitted.test:16
SET @page_count = 4;
--#
-- source: suite/innodb/t/virtual_uncommitted.test:17
SET @initial_isolation = @@SESSION.transaction_isolation;
--#
-- source: suite/innodb/t/virtual_uncommitted.test:24
SELECT @@SESSION.transaction_isolation;
--#
-- source: suite/innodb/t/virtual_uncommitted.test:31
CREATE TABLE t (
        a INT,
        c VARCHAR(100),
        j JSON,
        vj varchar(100) as (json_unquote(j->'$.hash')) virtual,
        INDEX idx_a(a),
        INDEX idx_c(c),
        INDEX idx_vj(vj)
        ) ROW_FORMAT=COMPACT;
--#
-- source: suite/innodb/t/virtual_uncommitted.test:41
set @json_data_a = repeat('a', @page_size * @page_count);
--#
-- source: suite/innodb/t/virtual_uncommitted.test:42
set @json_data_b = repeat('b', @page_size * @page_count);
--#
-- source: suite/innodb/t/virtual_uncommitted.test:43
set @json_data_c = repeat('c', @page_size * @page_count);
--#
-- source: suite/innodb/t/virtual_uncommitted.test:58
SET DEBUG_SYNC='blob_write_middle_after_check SIGNAL s1 WAIT_FOR s2 EXECUTE 2';
--#
-- source: suite/innodb/t/virtual_uncommitted.test:67
SELECT json_extract(j, "$.data")  = @json_data_a FROM t WHERE vj LIKE 'the_hash_a';
--#
-- source: suite/innodb/t/virtual_uncommitted.test:68
SELECT json_extract(j, "$.data")  = @json_data_b FROM t WHERE vj LIKE 'the_hash_b';
--#
-- source: suite/innodb/t/virtual_uncommitted.test:69
SELECT json_extract(j, "$.data")  = @json_data_c FROM t WHERE vj LIKE 'the_hash_c';
--#
-- source: suite/innodb/t/virtual_uncommitted.test:96
SELECT vj FROM t WHERE c LIKE 'aaaa1234%';
--#
-- source: suite/innodb/t/virtual_uncommitted.test:115
SET SESSION transaction_isolation = @initial_isolation;
--#
-- source: suite/innodb/t/xa_another.test:4
SET @saved_xa_detach_on_prepare = @@GLOBAL.xa_detach_on_prepare;
--#
-- source: suite/innodb/t/xa_another.test:9
XA START "xa1";
--#
-- source: suite/innodb/t/xa_another.test:11
XA END "xa1";
--#
-- source: suite/innodb/t/xa_another.test:12
XA PREPARE "xa1";
--#
-- source: suite/innodb/t/xa_another.test:18
XA COMMIT "xa1";
--#
-- source: suite/innodb/t/xa_another.test:21
XA ROLLBACK "xa1";
--#
-- source: suite/innodb/t/xa_another.test:32
SELECT COUNT(1)=0
	FROM information_schema.innodb_trx
	WHERE trx_mysql_thread_id>0;
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:10
CREATE TABLE t1 (col1 INT PRIMARY KEY, col2 int);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:13
SET DEBUG='+d,ib_force_release_gap_lock_prepare';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:16
XA START 'lock_trx';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:20
UPDATE t1 SET col2 = 100 where col1 = 10;
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:30
XA END 'lock_trx';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:31
XA PREPARE 'lock_trx';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:36
INSERT INTO t1 values(20, 200);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:41
XA COMMIT 'lock_trx';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:44
XA START 'lock_trx_1';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:47
UPDATE t1 SET col2 = col2 + 1;
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:55
XA END 'lock_trx_1';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:56
XA PREPARE 'lock_trx_1';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:61
INSERT INTO t1 values(15, 150);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:62
INSERT INTO t1 values(25, 150);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:70
XA COMMIT 'lock_trx_1';
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:73
SET DEBUG='-d,ib_force_release_gap_lock_prepare';
--#
-- source: suite/innodb/t/xa_recovery.test:5
UPDATE t1 set a=2;
--#
-- source: suite/innodb/t/xa_recovery.test:18
select count(*) = 1 from information_schema.processlist
  where state = 'executing' and
        info = 'SELECT * FROM t1 LOCK IN SHARE MODE';
--#
-- source: suite/innodb/t/xa_recovery.test:40
CREATE TABLE t1(a INT PRIMARY KEY, b INT) PARTITION BY HASH(a) PARTITIONS 4;
--#
-- source: suite/innodb/t/xa_recovery.test:44
XA BEGIN '123';
--#
-- source: suite/innodb/t/xa_recovery.test:57
XA COMMIT '123';
--#
-- source: suite/innodb/t/xa_recovery_debug.test:11
CREATE TABLE t(a INT PRIMARY KEY, b INT UNIQUE) ENGINE=INNODB;
--#
-- source: suite/innodb/t/xa_recovery_debug.test:13
XA START 'zombie';
--#
-- source: suite/innodb/t/xa_recovery_debug.test:14
insert into t(a) values (0);
--#
-- source: suite/innodb/t/xa_recovery_debug.test:15
update t set b=a;
--#
-- source: suite/innodb/t/xa_recovery_debug.test:17
XA END 'zombie';
--#
-- source: suite/innodb/t/xa_recovery_debug.test:18
XA PREPARE 'zombie';
--#
-- source: suite/innodb/t/xa_recovery_debug.test:19
SET DEBUG_SYNC='trx_xa_rollback SIGNAL s1 WAIT_FOR s2';
--#
-- source: suite/innodb/t/xa_recovery_debug.test:30
XA COMMIT 'zombie';
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:8
CREATE TABLE t1 (f1 SERIAL, f2 char(200), f3 char(200));
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:10
set debug='+d,fil_space_print_xdes_pages';
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:14
insert into t1(f2, f3) values (repeat('~', 200), repeat('/', 200));
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:20
insert into t1(f2, f3) values (repeat('=', 200), repeat('%', 200));
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:27
set debug='-d,fil_space_print_xdes_pages';
--#
-- source: suite/innodb/t/zlob.test:4
create table t1(`d` int(11) NOT NULL, `b` longblob NOT NULL, `c` longtext)
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb/t/zlob.test:7
insert into t1 values(1,repeat('0.416750067002489lracacurlraollrooccruuoollolalcraloarauorcurouuaccraccooolluaaucclooalruloaouoacrcullularoacouooccocooooooauluoooclrlulloalaularuouulracccarruclouooolcououururuoraarulruaolooloaaracarouoclarlouroouullr','47008'),repeat('0.871079606078116aarcouroroauulorulorcaorrooclacoaacoococroauuoooauolrclrlcraoauaccloouuuoooourlaucouarorolocaouoaaalrlouuoucrlllrorrlulclcoroocolururuaolccrrclrcuoccrccoacaoauccaalaououuorcoouaaouuoocorooaoloocraoaroocr','4211'));
--#
-- source: suite/innodb/t/zlob.test:11
CREATE TABLE ibstd_02 (   a int(11) NOT NULL,   d int(11) NOT NULL,   b longblob NOT NULL,   c longtext,   vadcol int(11) GENERATED ALWAYS AS ((a + length(d))) STORED,   vbcol char(2) GENERATED ALWAYS AS (substr(b,2,2)) VIRTUAL,   vbidxcol char(3) GENERATED ALWAYS AS (substr(b,1,3)) VIRTUAL,   KEY d (d),   KEY a (a),   KEY b (b(10),a,d),   KEY c (c(58),b(58)),   KEY b_2 (b(5),c(10),a),   KEY vbidxcol (vbidxcol),   KEY vbidxcol_2 (vbidxcol,d) ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 STATS_PERSISTENT=1 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=4 ENCRYPTION='N';
--#
-- source: suite/innodb/t/zlob_big_purge.test:5
SET debug = '+d,zlob_reduce_chunk_size';
--#
-- source: suite/innodb/t/zlob_big_purge.test:7
CREATE TABLE t1 (id INT PRIMARY KEY NOT NULL, val LONGTEXT)
 ENGINE=InnoDB ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/zlob_big_purge.test:17
SET debug = '-d,zlob_reduce_chunk_size';
--#
-- source: suite/innodb/t/zlob_big_rollback.test:15
CREATE TABLE t1 (id INT PRIMARY KEY NOT NULL, val LONGTEXT)
ENGINE=InnoDB ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_ddl.test:5
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGTEXT) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/zlob_ddl.test:7
INSERT INTO t1 VALUES (1, repeat('a',2*1024*1024));
--#
-- source: suite/innodb/t/zlob_ddl.test:8
INSERT INTO t1 VALUES (2, repeat('b',3*1024*1024-1));
--#
-- source: suite/innodb/t/zlob_ddl.test:9
INSERT INTO t1 VALUES (3, repeat('c',4*1024*1024-11));
--#
-- source: suite/innodb/t/zlob_ddl.test:10
INSERT INTO t1 VALUES (4, repeat('d',4*1024*1024-111));
--#
-- source: suite/innodb/t/zlob_ddl.test:11
INSERT INTO t1 VALUES (5, repeat('e',4*1024*1024-1111));
--#
-- source: suite/innodb/t/zlob_ddl.test:12
SELECT f1, length(f2), left(f2, 40) FROM t1 ORDER BY f1;
--#
-- source: suite/innodb/t/zlob_ddl.test:13
SELECT f1, length(f2), right(f2, 40) FROM t1 ORDER BY f1;
--#
-- source: suite/innodb/t/zlob_ddl.test:27
ALTER TABLE t1 ROW_FORMAT=compact;
--#
-- source: suite/innodb/t/zlob_ddl.test:33
ALTER TABLE t1 ROW_FORMAT=dynamic;
--#
-- source: suite/innodb/t/zlob_ddl_big.test:6
CREATE TABLE t1
(f1 BIGINT AUTO_INCREMENT PRIMARY KEY,
 f2 CHAR(100),
 f3 LONGTEXT);
--#
-- source: suite/innodb/t/zlob_ddl_big.test:28
SELECT MAX(LENGTH(F3)) FROM t1;
--#
-- source: suite/innodb/t/zlob_ddl_big.test:39
ALTER TABLE t1 ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_ddl_big.test:45
ALTER TABLE t1 ROW_FORMAT=redundant;
--#
-- source: suite/innodb/t/zlob_ddl_big_slow_io.test:6
set innodb_interpreter = 'bulk_load_enable_slow_io';
--#
-- source: suite/innodb/t/zlob_ddl_big_slow_io.test:59
set innodb_interpreter = 'bulk_load_disable_slow_io';
--#
-- source: suite/innodb/t/zlob_fragments.test:8
CREATE TABLE t1 (j1 JSON) ENGINE=InnoDB ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_fragments.test:20
SET @long_str = REPEAT('abcdefghijklmnopqrstuvwxyz1234', 59921);
--#
-- source: suite/innodb/t/zlob_fragments.test:37
UPDATE t1 SET j1 = JSON_REPLACE(j1, '$[1]', @medium_str_1);
--#
-- source: suite/innodb/t/zlob_geom.test:7
CREATE TABLE `ibstd_10_g` (
  `a` int(11) NOT NULL,
  `d` int(11) NOT NULL,
  `b` varchar(198) NOT NULL,
  `c` char(88) DEFAULT NULL,
  `vadcol` int(11) GENERATED ALWAYS AS ((`a` + length(`d`))) STORED,
  `vbcol` char(2) GENERATED ALWAYS AS (substr(`b`,2,2)) VIRTUAL,
  `vbidxcol` char(3) GENERATED ALWAYS AS (substr(`b`,1,3)) VIRTUAL,
  `pkey` int(11) NOT NULL AUTO_INCREMENT,
  `leader` int(11) NOT NULL,
  `leaderpoint` point NOT NULL,
  `invariant` int(11) NOT NULL,
  `offset1` int(11) NOT NULL,
  `offset2` int(11) NOT NULL,
  `linestr` linestring NOT NULL,
  `pkeypoint` point NOT NULL,
  `geom` geometry NOT NULL,
  `poly` polygon NOT NULL,
  `mpoint` multipoint DEFAULT NULL,
  `mls` multilinestring DEFAULT NULL,
  `mpoly` multipolygon DEFAULT NULL,
  `mgeom` geometrycollection DEFAULT NULL,
  `fpoint` point DEFAULT NULL,
  `fipoint` point NOT NULL,
  `fls` linestring DEFAULT NULL,
  `fils` linestring NOT NULL,
  `fpoly` polygon DEFAULT NULL,
  `fipoly` polygon NOT NULL,
  PRIMARY KEY (`pkey`),
  KEY `leader` (`leader`),
  SPATIAL KEY `leaderpoint` (`leaderpoint`),
  SPATIAL KEY `linestr` (`linestr`),
  KEY `pkeypoint` (`pkeypoint`),
  SPATIAL KEY `fils` (`fils`),
  SPATIAL KEY `fipoint` (`fipoint`),
  SPATIAL KEY `fipoly` (`fipoly`),
  SPATIAL KEY `geom` (`geom`),
  SPATIAL KEY `poly` (`poly`),
  KEY `d` (`d`),
  KEY `a` (`a`),
  KEY `vbidxcol` (`vbidxcol`),
  KEY `vbidxcol_2` (`vbidxcol`,`d`)
) /*!50100 TABLESPACE `innodb_file_per_table` */ ENGINE=InnoDB AUTO_INCREMENT=156 DEFAULT CHARSET=utf8mb4 STATS_PERSISTENT=0 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=1;
--#
-- source: suite/innodb/t/zlob_geom.test:51
INSERT INTO `ibstd_10_g` (`a`, `d`, `b`, `c`, `pkey`, `leader`, `leaderpoint`, `invariant`, `offset1`, `offset2`, `linestr`, `pkeypoint`, `geom`, `poly`, `mpoint`, `mls`, `mpoly`, `mgeom`, `fpoint`, `fipoint`, `fls`, `fils`, `fpoly`, `fipoly`) VALUES (622,1,'bbb0.863907150322024','c0.333510577976678',1,1,0x000000000101000000000000000000F03F000000000000F03F,1,0,0,0x0000000001020000000A00000000000000002069C000000000008887C000000000006068C000000000008087C000000000002068C000000000006887C00000000000A067C000000000004087C000000000008067C000000000003087C00000000000CCB24000000000003087C00000000000CFB24000000000001887C00000000000D0B24000000000000887C00000000000D5B2400000000000E086C00000000000D5B2400000000000E886C0,0x000000000101000000000000000000F03F000000000000F03F,0x0000000001020000000600000000000000002069C000000000008887C000000000006068C000000000008087C000000000002068C000000000006887C00000000000A067C000000000004087C000000000008067C000000000003087C00000000000CCB24000000000003087C0,0x000000000103000000010000000500000000000000002069C000000000008887C00000000000D5B24000000000008887C00000000000D5B2400000000000E086C000000000002069C00000000000E086C000000000002069C000000000008887C0,0x00000000010400000003000000010100000000000000002069C000000000008887C001010000000000000000000000000000000000000001010000000000000000D5B2400000000000E886C0,0x0000000001050000000200000001020000000500000000000000002069C000000000008887C00000000000D5B24000000000008887C00000000000D5B2400000000000E086C000000000002069C00000000000E086C000000000002069C000000000008887C001020000000A00000000000000002069C000000000008887C000000000006068C000000000008087C000000000002068C000000000006887C00000000000A067C000000000004087C000000000008067C000000000003087C00000000000CCB24000000000003087C00000000000CFB24000000000001887C00000000000D0B24000000000000887C00000000000D5B2400000000000E086C00000000000D5B2400000000000E886C0,0x000000000106000000020000000103000000010000000500000000000000002069C000000000008887C00000000000D5B24000000000008887C00000000000D5B2400000000000E086C000000000002069C00000000000E086C000000000002069C000000000008887C00103000000010000000500000000000000002069C000000000008887C00000000000CCB24000000000008887C00000000000CCB24000000000003087C000000000002069C000000000003087C000000000002069C000000000008887C0,0x000000000107000000040000000101000000000000000000F03F000000000000F03F010400000003000000010100000000000000002069C000000000008887C001010000000000000000000000000000000000000001010000000000000000D5B2400000000000E886C00103000000010000000500000000000000002069C000000000008887C00000000000D5B24000000000008887C00000000000D5B2400000000000E086C000000000002069C00000000000E086C000000000002069C000000000008887C0010400000003000000010100000000000000002069C000000000008887C001010000000000000000000000000000000000000001010000000000000000D5B2400000000000E886C0,0x0000000001010000000000000000A886C00000000000006240,0x0000000001010000000000000000E077400000000000D88740,0x0000000001020000000600000000000000000063C000000000000036400000000000C062C00000000000003A400000000000A062C00000000000003C4000000000008062C00000000000003C4000000000000062C0000000000078AF4000000000000062C0000000000080AF40,0x0000000001020000000400000000000000007087C00000000000B08BC000000000006087C00000000000D08BC000000000007887C00000000000C08BC000000000005087C00000000000B08BC0,0x000000000103000000010000000500000000000000004887C00000000000E0804000000000000887C00000000000E0804000000000000887C0000000000040814000000000004887C0000000000040814000000000004887C00000000000E08040,0x00000000010300000001000000050000000000000000C07AC00000000000C069400000000000F079C00000000000C069400000000000F079C00000000000006B400000000000C07AC00000000000006B400000000000C07AC00000000000C06940);
--#
-- source: suite/innodb/t/zlob_geom.test:53
update ibstd_10_g set  fpoint = st_pointfromtext('point(-186 -55)'), fipoint = st_pointfromtext('point(-418 334)'), fls = st_linefromtext(concat('linestring','(-310 -121,-306 -119,-301 -114)')), fils = st_linefromtext(concat('linestring','(-198 137,-193 2138,-194 2139)')), fpoly = st_envelope(st_linefromtext(concat('linestring','(-616 -892,-612 -891,-613 -1891,-610 -1891,-614 -1890,-614 -1890,-619 -1890)'))), fipoly = st_envelope(st_linefromtext(concat('linestring','(101 -364,102 -367,103 -363,105 -359,101 -358,103 -356,99 -351,95 -351,96 -346,93 -349)'))) where pkey = 1;
--#
-- source: suite/innodb/t/zlob_geom.test:55
drop table ibstd_10_g;
--#
-- source: suite/innodb/t/zlob_ibd_size.test:15
CREATE TABLE `t`
(`id` INT NOT NULL AUTO_INCREMENT,
 `b` LONGBLOB,
 PRIMARY KEY(`id`)) ENGINE=InnoDB ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/zlob_ibd_size_replace.test:12
CREATE TABLE `my_sample_table`
(`id` INT NOT NULL AUTO_INCREMENT,
 `name` VARCHAR(128) NOT NULL,
 `some_data` MEDIUMBLOB,
 `update_time` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
 PRIMARY KEY (`id`),
 UNIQUE KEY `name` (`name`)) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/zlob_import_10mb.test:7
CREATE TABLE d1.t1 (f1 longblob) row_format=compressed;
--#
-- source: suite/innodb/t/zlob_import_10mb.test:9
INSERT INTO d1.t1 VALUES (repeat('x', 11000000));
--#
-- source: suite/innodb/t/zlob_import_export.test:7
CREATE TABLE d1.t1 (f1 JSON) row_format=compressed;
--#
-- source: suite/innodb/t/zlob_insert_by_update.test:9
create table t1 (f1 int primary key, f2 longblob) engine=innodb row_format=compressed;
--#
-- source: suite/innodb/t/zlob_insert_by_update.test:10
insert into t1 values (1, repeat('x', 64*1024));
--#
-- source: suite/innodb/t/zlob_insert_by_update.test:16
SET DEBUG_SYNC = 'blob_write_middle SIGNAL do_purge WAIT_FOR continue_insert';
--#
-- source: suite/innodb/t/zlob_insert_by_update.test:18
insert into t1 values (1, repeat('y', 128*1024));
--#
-- source: suite/innodb/t/zlob_insert_by_update.test:22
set DEBUG_SYNC = 'now WAIT_FOR do_purge';
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:10
CREATE TABLE z2 (q123 JSON) engine=innodb row_format=compressed;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:12
set @json_doc_1 = concat('["OpenSource", "', repeat('Linux+Ubuntu+', 16000), '"]');
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:13
set @json_doc_2 = concat('["OpenSource", "', repeat('MySQL+Oracle+', 16000), '"]');
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:14
set @data_1 = repeat('Linux+Ubuntu+', 16000);
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:15
set @data_2 = repeat('MySQL+Oracle+', 16000);
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:18
INSERT INTO z2 VALUES ( @json_doc_1 );
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:21
select strcmp(q123, @json_doc_1) = 0 as f1 from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:22
select cast(q123 as char) = @json_doc_1 as f1 from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:23
select length(q123) from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:24
select json_extract(q123, '$[1]') = @data_1 from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:27
UPDATE z2 SET q123 = JSON_SET(q123, '$[1]', repeat('MySQL+Oracle+', 16000));
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:30
select strcmp(q123, @json_doc_2) = 0 as f1 from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:31
select cast(q123 as char) = @json_doc_2 from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:33
select json_extract(q123, '$[1]') = @data_2 from z2;
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:39
drop table z2;
--#
-- source: suite/innodb/t/zlob_no_space.test:13
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table 't4' is full");
--#
-- source: suite/innodb/t/zlob_no_space.test:14
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table 't5' is full");
--#
-- source: suite/innodb/t/zlob_no_space.test:19
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:22
INSERT INTO t1 VALUES (1, REPEAT('x', 128*1024+1));
--#
-- source: suite/innodb/t/zlob_no_space.test:25
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:26
SET DEBUG = '+d,innodb_lob_alloc_z_data_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:28
INSERT INTO t2 VALUES (1, REPEAT('x', 128*1024+1));
--#
-- source: suite/innodb/t/zlob_no_space.test:29
SET DEBUG = '-d,innodb_lob_alloc_z_data_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:31
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:32
SET DEBUG = '+d,innodb_lob_alloc_z_frag_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:34
INSERT INTO t3 VALUES (1, repeat('x', 128*1024+1));
--#
-- source: suite/innodb/t/zlob_no_space.test:35
SET DEBUG = '-d,innodb_lob_alloc_z_frag_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:37
CREATE TABLE t4 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:38
SET DEBUG = '+d,innodb_lob_alloc_z_index_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:40
INSERT INTO t4 VALUES (1, REPEAT('x', 14417920));
--#
-- source: suite/innodb/t/zlob_no_space.test:41
SET DEBUG = '-d,innodb_lob_alloc_z_index_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:43
CREATE TABLE t5 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:44
SET DEBUG = '+d,innodb_zlob_first_use_only_1_frag_entries';
--#
-- source: suite/innodb/t/zlob_no_space.test:45
SET DEBUG = '+d,innodb_lob_alloc_z_frag_node_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:47
INSERT INTO t5 VALUES (1, REPEAT('x', 28000000));
--#
-- source: suite/innodb/t/zlob_no_space.test:48
SET DEBUG = '-d,innodb_lob_alloc_z_frag_node_page_failed';
--#
-- source: suite/innodb/t/zlob_no_space.test:49
SET DEBUG = '-d,innodb_zlob_first_use_only_1_frag_entries';
--#
-- source: suite/innodb/t/zlob_no_space.test:51
FLUSH TABLES t1, t2, t3, t4, t5 FOR EXPORT;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:8
CREATE TABLE tab82 (col28 JSON) row_format=compressed;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:15
INSERT INTO tab82 VALUES (@json_doc_1);
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:20
select strcmp(col28, @json_doc_1) = 0 from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:21
select cast(col28 as char) = @json_doc_1 from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:22
select length(col28) from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:23
select json_extract(col28, '$[1]') = @data_1 from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:34
UPDATE tab82 SET col28 = JSON_SET(col28, '$[1]', @data_2);
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:37
select strcmp(col28, @json_doc_2) = 0 from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:38
select cast(col28 as char) = @json_doc_2 from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:40
select json_extract(col28, '$[1]') = @data_2 from tab82;
--#
-- source: suite/innodb/t/zlob_partial_update_concurrent.test:83
drop table tab82;
--#
-- source: suite/innodb/t/zlob_print.test:7
set debug='+d,innodb_zlob_print';
--#
-- source: suite/innodb/t/zlob_print.test:9
set debug='-d,innodb_zlob_print';
--#
-- source: suite/innodb/t/zlob_purge.test:8
CREATE TABLE t(j1 JSON) row_format = compressed;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:3
create table ibstd_02_j (a int not null, d int not null, b varchar(198) not null, c char(193), pkey int not null auto_increment, j json, vja varchar(100) as (json_unquote(j->"$[02]")) virtual, vjah varchar(100) as (json_unquote(j->"$[3].hash")) virtual , primary key (pkey  desc), index(vja  desc), index(d  desc), index(a  desc) ) engine=InnoDB stats_persistent=1  encryption='N'  row_format=compressed key_block_size=4;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:6
start transaction read write;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:7
update ibstd_02_j set j=json_set(j,'$[84]',"yuiopasdfghjklzxcvbnm and fffffffffoo") where pkey=2;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:8
update ibstd_02_j set j=json_set(j,'$[10]',"ffffffoo") where pkey=2;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:10
update ibstd_02_j set j=json_set(j,'$[36]',"ffffoo") where pkey=2;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:11
delete from ibstd_02_j  where pkey=2;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:12
drop table ibstd_02_j;
--#
-- source: suite/innodb/t/zlob_redundant_partial_update.test:5
create table ibstd_39_j (a int not null, d varchar(15) not null, b varchar(198) not null, c char(156), pkey int not null auto_increment, j json, vjh varchar(100) as (json_unquote(j->"$.hash")) virtual, vjha varchar(100) as (json_unquote(j->"$.hash1[0]")) virtual, vjhh varchar(100) as (json_unquote(j->"$.hash2.hash3")) virtual , primary key (pkey  desc), index(vjhh  desc), index(d  desc), index(a  desc) , fulltext ftsic(c) , fulltext ftsic2(c,b,d) , fulltext ftsic3(c,b) ) engine=InnoDB row_format=redundant  ;
--#
-- source: suite/innodb/t/zlob_redundant_partial_update.test:7
show create table ibstd_39_j;
--#
-- source: suite/innodb/t/zlob_redundant_partial_update.test:16
select * from ibstd_39_j where pkey=7;
--#
-- source: suite/innodb/t/zlob_redundant_partial_update.test:17
update ibstd_39_j set j=json_set(j,'$.hash',"uiopasdfghjklzxcvbnm and fffffffffoo") where pkey=7 ;
--#
-- source: suite/innodb/t/zlob_redundant_partial_update.test:18
select j from ibstd_39_j where pkey=7;
--#
-- source: suite/innodb/t/zlob_redundant_partial_update.test:19
drop table ibstd_39_j ;
--#
-- source: suite/innodb/t/zlob_rollback_crash.test:9
CREATE TABLE t(j1 JSON) row_format=compressed;
--#
-- source: suite/innodb/t/zlob_rollback_crash.test:13
set @json_doc_2 = concat('["Glen", "', @data_1, '"]');
--#
-- source: suite/innodb/t/zlob_rollback_crash.test:40
INSERT INTO t VALUES (@json_doc_2);
--#
-- source: suite/innodb/t/zlob_rollback_crash_2.test:13
create table t1 (f1 int primary key, f2 longblob, key(f2(50)))
engine=innodb row_format=compressed;
--#
-- source: suite/innodb/t/zlob_rollback_crash_2.test:19
insert into t1 values (1, repeat('x', 50000));
--#
-- source: suite/innodb/t/zlob_rollback_crash_3.test:12
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB, KEY(f2(50)))
ENGINE=InnoDB ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_rollback_crash_3.test:21
INSERT INTO t1 VALUES (1, REPEAT('abcdefghijklmnopqrstuvwxyz1234', 4373));
--#
-- source: suite/innodb/t/zlob_rollback_crash_4.test:18
INSERT INTO t1 VALUES (1, REPEAT('abcdefghijklmnopqrstuvwxyz1234', 60006));
--#
-- source: suite/innodb/t/zlob_rollback_crash_5.test:15
SET @long_str = REPEAT('abcdefghijklmnopqrstuvwxyz1234', 60006);
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:14
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:18
INSERT INTO t1 VALUES (1, REPEAT('+', 40000));
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:20
SET DEBUG = '+d,lob_insert_single_zstream';
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:23
INSERT INTO t1 VALUES (2, REPEAT('~', 40000));
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:27
SET DEBUG = '+d,ib_zlob_deleter_middle_crash';
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:33
SELECT f1, LENGTH(f2) FROM t1 FOR UPDATE;
--#
-- source: suite/innodb/t/zlob_rollback_deadlock.test:27
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  make_big CHAR(200),
  val LONGBLOB
) ROW_FORMAT=compressed TABLESPACE ts1;
--#
-- source: suite/innodb/t/zlob_rollback_deadlock.test:32
CREATE TABLE t2 (
  id INT PRIMARY KEY,
  make_big CHAR(200),
  val LONGBLOB
) ROW_FORMAT=compressed TABLESPACE ts1;
--#
-- source: suite/innodb/t/zlob_rollback_deadlock.test:48
INSERT INTO t2 (id,val) VALUES (3,REPEAT('a',312000));
--#
-- source: suite/innodb/t/zlob_rollback_deadlock.test:49
INSERT INTO t2 (id,val) VALUES (4,REPEAT('a',13));
--#
-- source: suite/innodb/t/zlob_rollback_deadlock.test:56
UPDATE t2 SET val = REPEAT('b',1000000) WHERE id=4;
--#
-- source: suite/innodb/t/zlob_rollback_problem_mini.test:14
CREATE TABLE t1 (
  id INT PRIMARY KEY,
  val LONGBLOB
) ENGINE=InnoDB ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_rollback_problem_mini.test:21
UPDATE t1 SET val = REPEAT('b',1000000) WHERE id=1;
--#
-- source: suite/innodb/t/zlob_rollback_update.test:7
CREATE TABLE `t1` (
  `a` int NOT NULL,
  `b` longblob,
  `c` longblob,
  PRIMARY KEY (`a`)
) ENGINE=InnoDB row_format=compressed;
--#
-- source: suite/innodb/t/zlob_rollback_update.test:41
INSERT INTO `t1` VALUES(24, repeat("c",89152),repeat("d",89152));
--#
-- source: suite/innodb/t/zlob_update_purge.test:11
SET @long_str = REPEAT('abcdefghijklmnopqrstuvwxyz1234', 60000);
--#
-- source: suite/innodb_fts/t/alter.test:5
CREATE TABLE t1 (
       id INT,
       title VARCHAR(200),
       FULLTEXT fidx(title)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/alter.test:11
INSERT INTO t1 (id, title) VALUES (1, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:15
ALTER TABLE t1 ALTER COLUMN id DROP DEFAULT;
--#
-- source: suite/innodb_fts/t/alter.test:17
INSERT INTO t1 (id, title) VALUES (2, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:23
ALTER TABLE t1 DROP KEY fidx;
--#
-- source: suite/innodb_fts/t/alter.test:27
DELETE FROM t1 WHERE id < 2;
--#
-- source: suite/innodb_fts/t/alter.test:29
INSERT INTO t1 (id, title) VALUES (3, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:36
INSERT INTO t1 (id, title) VALUES (4, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:41
ALTER TABLE t1 ADD FULLTEXT KEY fidx (title);
--#
-- source: suite/innodb_fts/t/alter.test:43
INSERT INTO t1 (id, title) VALUES (5, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:51
DELETE FROM t1 WHERE id < 5;
--#
-- source: suite/innodb_fts/t/alter.test:53
INSERT INTO t1 (id, title) VALUES (6, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:58
ALTER TABLE t1 ADD FULLTEXT KEY fidx(title);
--#
-- source: suite/innodb_fts/t/alter.test:60
INSERT INTO t1 (id, title) VALUES (7, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:67
CREATE TABLE t1 (
       FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL,
       id INT,
       title VARCHAR(200),
       PRIMARY KEY(FTS_DOC_ID),
       FULLTEXT fidx(title)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/alter.test:131
CREATE TABLE t1 (
       FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL,
       id INT,
       title VARCHAR(200),
       UNIQUE KEY FTS_DOC_ID_INDEX(FTS_DOC_ID),
       FULLTEXT fidx(title)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/articles_fts_words.test:2
CREATE TABLE articles (
  id INT UNSIGNED NOT NULL PRIMARY KEY,
  title TEXT
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/articles_fts_words.test:8
INSERT INTO articles(id, title) VALUES (1, 'akuku');
--#
-- source: suite/innodb_fts/t/articles_fts_words.test:15
INSERT INTO articles(id, title) SELECT id + (SELECT MAX(id) FROM articles), title FROM articles;
--#
-- source: suite/innodb_fts/t/articles_fts_words.test:22
ALTER TABLE articles ADD FULLTEXT KEY ft_title(title);
--#
-- source: suite/innodb_fts/t/basic.test:5
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT,
	FULLTEXT (title,body)
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/basic.test:13
INSERT INTO articles (title,body) VALUES
	('MySQL Tutorial','DBMS stands for DataBase ...')  ,
	('How To Use MySQL Well','After you went through a ...'),
	('Optimizing MySQL','In this tutorial we will show ...'),
	('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
	('MySQL vs. YourSQL','In the following database comparison ...'),
	('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/basic.test:22
ANALYZE TABLE articles;
--#
-- source: suite/innodb_fts/t/basic.test:139
INSERT INTO articles (title,body) VALUES
	('test query expansion','for database ...');
--#
-- source: suite/innodb_fts/t/basic.test:170
INSERT INTO articles (title,body) VALUES
	('test proximity search, test, proximity and phrase',
	 'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/basic.test:174
INSERT INTO articles (title,body) VALUES
	('test my proximity fts new search, test, proximity and phrase',
	 'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/basic.test:178
INSERT INTO articles (title,body) VALUES
	('test more of proximity fts search, test, more proximity and phrase',
	 'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/basic.test:232
drop table articles;
--#
-- source: suite/innodb_fts/t/basic.test:238
create table t1 (f1 int not null primary key, f2 varchar(100),
		 FTS_DOC_ID bigint(20) unsigned not null,
		 unique key `FTS_DOC_ID_INDEX` (`FTS_DOC_ID`),
		 fulltext key (f2))engine=innodb;
--#
-- source: suite/innodb_fts/t/basic.test:243
insert into t1 values(1, "This is the first record", 20000);
--#
-- source: suite/innodb_fts/t/basic.test:244
insert into t1 values(2, "This is the second record", 40000);
--#
-- source: suite/innodb_fts/t/basic.test:245
select FTS_DOC_ID from t1;
--#
-- source: suite/innodb_fts/t/basic.test:249
create table t1 (f1 int not null primary key, f2 varchar(100),
		 FTS_DOC_ID bigint(20) unsigned not null auto_increment,
		 unique key `FTS_DOC_ID_INDEX` (`FTS_DOC_ID`),
		 fulltext key (f2))engine=innodb;
--#
-- source: suite/innodb_fts/t/basic.test:254
set auto_increment_increment = 65535;
--#
-- source: suite/innodb_fts/t/basic.test:255
insert into t1(f1, f2) values(1, "This is the first record");
--#
-- source: suite/innodb_fts/t/basic.test:256
insert into t1(f1, f2) values(2, "This is the second record");
--#
-- source: suite/innodb_fts/t/basic.test:257
insert into t1(f1, f2) values(3, "This is the third record");
--#
-- source: suite/innodb_fts/t/basic.test:261
create table t1( a text character set utf8mb4 collate utf8mb4_czech_ci not null, fulltext key(a))engine=innodb;
--#
-- source: suite/innodb_fts/t/basic.test:266
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Doc ID 20030101000000 is too big. Its difference with largest used Doc ID 0 cannot exceed or equal to 65535");
--#
-- source: suite/innodb_fts/t/basic.test:267
CREATE TABLE t1 (FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
		 title VARCHAR(200), FULLTEXT(title)) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/basic.test:270
INSERT INTO t1 VALUES (NULL, NULL), (20030101000000, 20030102000000);
--#
-- source: suite/innodb_fts/t/bug_32831765.test:9
create table t1 ( `id` int unsigned NOT NULL AUTO_INCREMENT, `col01` text,
`col02` text, `col03` text, `col04` text, `col05` text, `col06` text, `col07`
text, `col08` text, `col09` text, `col10` text, `col11` text, `col12` text,
`col13` text, `col14` text, `col15` text, `col16` text, `col17` text, `col18`
text, `col19` text, `col20` text, `col21` text, `col22` text, `col23` text,
`col24` text, `col25` text, `col26` text, `col27` text, `col28` text, `col29`
text, `col30` text, PRIMARY KEY (`id`), FULLTEXT KEY (`col01`), FULLTEXT KEY
(`col02`), FULLTEXT KEY (`col03`), FULLTEXT KEY (`col04`), FULLTEXT KEY
(`col05`), FULLTEXT KEY (`col06`), FULLTEXT KEY (`col07`), FULLTEXT KEY
(`col08`), FULLTEXT KEY (`col09`), FULLTEXT KEY (`col10`), FULLTEXT KEY
(`col11`), FULLTEXT KEY (`col12`), FULLTEXT KEY (`col13`), FULLTEXT KEY
(`col14`), FULLTEXT KEY (`col15`), FULLTEXT KEY (`col16`), FULLTEXT KEY
(`col17`), FULLTEXT KEY (`col18`), FULLTEXT KEY (`col19`), FULLTEXT KEY
(`col20`), FULLTEXT KEY (`col21`), FULLTEXT KEY (`col22`), FULLTEXT KEY
(`col23`), FULLTEXT KEY (`col24`), FULLTEXT KEY (`col25`), FULLTEXT KEY
(`col26`), FULLTEXT KEY (`col27`), FULLTEXT KEY (`col28`), FULLTEXT KEY
(`col29`), FULLTEXT KEY (`col30`)) engine=innodb;
--#
-- source: suite/innodb_fts/t/bug_32831765.test:27
create table t2 ( `id` int unsigned NOT NULL AUTO_INCREMENT, `col01` text,
`col02` text, `col03` text, `col04` text, `col05` text, `col06` text, `col07`
text, `col08` text, `col09` text, `col10` text, `col11` text, `col12` text,
`col13` text, `col14` text, `col15` text, `col16` text, `col17` text, `col18`
text, `col19` text, `col20` text, `col21` text, `col22` text, `col23` text,
`col24` text, `col25` text, `col26` text, `col27` text, `col28` text, `col29`
text, `col30` text, PRIMARY KEY (`id`), FULLTEXT KEY (`col01`), FULLTEXT KEY
(`col02`), FULLTEXT KEY (`col03`), FULLTEXT KEY (`col04`), FULLTEXT KEY
(`col05`), FULLTEXT KEY (`col06`), FULLTEXT KEY (`col07`), FULLTEXT KEY
(`col08`), FULLTEXT KEY (`col09`), FULLTEXT KEY (`col10`), FULLTEXT KEY
(`col11`), FULLTEXT KEY (`col12`), FULLTEXT KEY (`col13`), FULLTEXT KEY
(`col14`), FULLTEXT KEY (`col15`), FULLTEXT KEY (`col16`), FULLTEXT KEY
(`col17`), FULLTEXT KEY (`col18`), FULLTEXT KEY (`col19`), FULLTEXT KEY
(`col20`), FULLTEXT KEY (`col21`), FULLTEXT KEY (`col22`), FULLTEXT KEY
(`col23`), FULLTEXT KEY (`col24`), FULLTEXT KEY (`col25`), FULLTEXT KEY
(`col26`), FULLTEXT KEY (`col27`), FULLTEXT KEY (`col28`), FULLTEXT KEY
(`col29`), FULLTEXT KEY (`col30`)) engine=innodb;
--#
-- source: suite/innodb_fts/t/bug_32831765.test:46
create table t3 ( `id` int unsigned NOT NULL AUTO_INCREMENT, `col01` text,
`col02` text, `col03` text, `col04` text, `col05` text, `col06` text, `col07`
text, `col08` text, `col09` text, `col10` text, `col11` text, `col12` text,
`col13` text, `col14` text, `col15` text, `col16` text, `col17` text, `col18`
text, `col19` text, `col20` text, `col21` text, `col22` text, `col23` text,
`col24` text, `col25` text, `col26` text, `col27` text, `col28` text, `col29`
text, `col30` text, PRIMARY KEY (`id`), FULLTEXT KEY (`col01`), FULLTEXT KEY
(`col02`), FULLTEXT KEY (`col03`), FULLTEXT KEY (`col04`), FULLTEXT KEY
(`col05`), FULLTEXT KEY (`col06`), FULLTEXT KEY (`col07`), FULLTEXT KEY
(`col08`), FULLTEXT KEY (`col09`), FULLTEXT KEY (`col10`), FULLTEXT KEY
(`col11`), FULLTEXT KEY (`col12`), FULLTEXT KEY (`col13`), FULLTEXT KEY
(`col14`), FULLTEXT KEY (`col15`), FULLTEXT KEY (`col16`), FULLTEXT KEY
(`col17`), FULLTEXT KEY (`col18`), FULLTEXT KEY (`col19`), FULLTEXT KEY
(`col20`), FULLTEXT KEY (`col21`), FULLTEXT KEY (`col22`), FULLTEXT KEY
(`col23`), FULLTEXT KEY (`col24`), FULLTEXT KEY (`col25`), FULLTEXT KEY
(`col26`), FULLTEXT KEY (`col27`), FULLTEXT KEY (`col28`), FULLTEXT KEY
(`col29`), FULLTEXT KEY (`col30`)) engine=innodb;
--#
-- source: suite/innodb_fts/t/bug_32831765.test:64
create table t4 ( `id` int unsigned NOT NULL AUTO_INCREMENT, `col01` text,
`col02` text, `col03` text, `col04` text, `col05` text, `col06` text, `col07`
text, `col08` text, `col09` text, `col10` text, `col11` text, `col12` text,
`col13` text, `col14` text, `col15` text, `col16` text, `col17` text, `col18`
text, `col19` text, `col20` text, `col21` text, `col22` text, `col23` text,
`col24` text, `col25` text, `col26` text, `col27` text, `col28` text, `col29`
text, `col30` text, PRIMARY KEY (`id`), FULLTEXT KEY (`col01`), FULLTEXT KEY
(`col02`), FULLTEXT KEY (`col03`), FULLTEXT KEY (`col04`), FULLTEXT KEY
(`col05`), FULLTEXT KEY (`col06`), FULLTEXT KEY (`col07`), FULLTEXT KEY
(`col08`), FULLTEXT KEY (`col09`), FULLTEXT KEY (`col10`), FULLTEXT KEY
(`col11`), FULLTEXT KEY (`col12`), FULLTEXT KEY (`col13`), FULLTEXT KEY
(`col14`), FULLTEXT KEY (`col15`), FULLTEXT KEY (`col16`), FULLTEXT KEY
(`col17`), FULLTEXT KEY (`col18`), FULLTEXT KEY (`col19`), FULLTEXT KEY
(`col20`), FULLTEXT KEY (`col21`), FULLTEXT KEY (`col22`), FULLTEXT KEY
(`col23`), FULLTEXT KEY (`col24`), FULLTEXT KEY (`col25`), FULLTEXT KEY
(`col26`), FULLTEXT KEY (`col27`), FULLTEXT KEY (`col28`), FULLTEXT KEY
(`col29`), FULLTEXT KEY (`col30`)) engine=innodb;
--#
-- source: suite/innodb_fts/t/bug_34846823.test:10
CREATE TABLE tt (
  `col1` varchar(255) DEFAULT NULL,
  `col2` varchar(255) DEFAULT NULL
)  ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
--#
-- source: suite/innodb_fts/t/bug_34846823.test:19
CREATE PROCEDURE populate()
BEGIN
  SET @rows = 30000;
  REPEAT
    INSERT INTO tt (col1, col2) VALUES (
      'tokens which repeat in the the first and second columns at the same positions',
      'tokens which repeat in the the first and second columns at the same positions'
    );
    SET @rows = @rows-1;
  UNTIL @rows=0 END REPEAT;
END%

DELIMITER ;%

CALL POPULATE;

CREATE FULLTEXT INDEX search ON tt (col1, col2);

DROP PROCEDURE populate;
DROP TABLE tt;
--#
-- source: suite/innodb_fts/t/ddl.test:3
call mtr.add_suppression("Trying to free a missing index of table 'test/fts_test'");
--#
-- source: suite/innodb_fts/t/ddl.test:4
call mtr.add_suppression("Failed to create index with index id .* of table 'test/fts_test'");
--#
-- source: suite/innodb_fts/t/ddl.test:7
CREATE TABLE fts_test (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/ddl.test:14
INSERT INTO fts_test (title,body) VALUES
	('MySQL Tutorial','DBMS stands for DataBase ...')  ,
	('How To Use MySQL Well','After you went through a ...'),
	('Optimizing MySQL','In this tutorial we will show ...'),
	('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
	('MySQL vs. YourSQL','In the following database comparison ...'),
	('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/ddl.test:23
CREATE FULLTEXT INDEX idx on fts_test (title, body);
--#
-- source: suite/innodb_fts/t/ddl.test:31
DROP INDEX idx ON fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:57
TRUNCATE TABLE fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:77
DROP TABLE fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:80
CREATE TABLE fts_test (
	FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/ddl.test:86
create unique index FTS_DOC_ID_INDEX on fts_test(FTS_DOC_ID DESC);
--#
-- source: suite/innodb_fts/t/ddl.test:101
CREATE FULLTEXT INDEX idx on fts_test (title, body) LOCK=NONE;
--#
-- source: suite/innodb_fts/t/ddl.test:105
ALTER TABLE fts_test DROP INDEX FTS_DOC_ID_INDEX,
ADD UNIQUE INDEX FTS_DOC_ID_INDEX(FTS_DOC_ID), ALGORITHM=INPLACE;
--#
-- source: suite/innodb_fts/t/ddl.test:111
ALTER TABLE fts_test ROW_FORMAT=REDUNDANT, LOCK=NONE;
--#
-- source: suite/innodb_fts/t/ddl.test:112
ALTER TABLE fts_test ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb_fts/t/ddl.test:118
drop index idx on fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:128
drop index FTS_DOC_ID_INDEX on fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:135
drop table fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:138
CREATE TABLE fts_test (
   FTS_DOC_ID bigint(20) unsigned NOT NULL AUTO_INCREMENT,
   title varchar(255) NOT NULL DEFAULT '',
   text mediumtext NOT NULL,
   PRIMARY KEY (FTS_DOC_ID),
   UNIQUE KEY FTS_DOC_ID_INDEX (FTS_DOC_ID),
   FULLTEXT KEY idx (title,text)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_fts/t/ddl.test:147
set @@auto_increment_increment=10;
--#
-- source: suite/innodb_fts/t/ddl.test:149
INSERT INTO fts_test (title, text) VALUES
        ('MySQL Tutorial','DBMS stands for DataBase ...'),
        ('How To Use MySQL Well','After you went through a ...'),
        ('Optimizing MySQL','In this tutorial we will show ...'),
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/ddl.test:157
ANALYZE TABLE fts_test;
--#
-- source: suite/innodb_fts/t/ddl.test:159
set @@auto_increment_increment=1;
--#
-- source: suite/innodb_fts/t/ddl.test:171
CREATE TABLE fts_test (
   FTS_DOC_ID int(20) unsigned NOT NULL AUTO_INCREMENT,
   title varchar(255) NOT NULL DEFAULT '',
   text mediumtext NOT NULL,
   PRIMARY KEY (FTS_DOC_ID),
   UNIQUE KEY FTS_DOC_ID_INDEX (FTS_DOC_ID),
   FULLTEXT KEY idx (title,text)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_fts/t/ddl.test:183
CREATE TABLE fts_test (
   FTS_DOC_ID bigint(20) unsigned NOT NULL AUTO_INCREMENT,
   title varchar(255) NOT NULL DEFAULT '',
   text mediumtext NOT NULL,
   PRIMARY KEY (FTS_DOC_ID),
   KEY FTS_DOC_ID_INDEX (FTS_DOC_ID),
   FULLTEXT KEY idx (title,text)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_fts/t/ddl.test:192
CREATE TABLE articles (
	FTS_DOC_ID BIGINT UNSIGNED NOT NULL ,
	title VARCHAR(200),
	body TEXT
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/ddl.test:198
INSERT INTO articles (FTS_DOC_ID, title, body) VALUES
        (9, 'MySQL Tutorial','DBMS stands for DataBase ...'),
        (10, 'How To Use MySQL Well','After you went through a ...'),
        (12, 'Optimizing MySQL','In this tutorial we will show ...'),
        (14,'1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        (19, 'MySQL vs. YourSQL','In the following database comparison ...'),
        (20, 'MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/ddl.test:207
ALTER TABLE articles ADD FULLTEXT INDEX idx3 (title),
		     ADD FULLTEXT INDEX idx5 (title);
--#
-- source: suite/innodb_fts/t/ddl.test:210
CREATE FULLTEXT INDEX idx on articles (title);
--#
-- source: suite/innodb_fts/t/ddl.test:211
ALTER TABLE articles ADD FULLTEXT INDEX idx3 (title);
--#
-- source: suite/innodb_fts/t/ddl.test:213
ALTER TABLE articles ADD INDEX t20 (title(20)), LOCK=NONE;
--#
-- source: suite/innodb_fts/t/ddl.test:214
ALTER TABLE articles DROP INDEX t20;
--#
-- source: suite/innodb_fts/t/ddl.test:216
INSERT INTO articles (FTS_DOC_ID, title, body) VALUES
        (29, 'MySQL Tutorial','DBMS stands for DataBase ...'),
        (30, 'How To Use MySQL Well','After you went through a ...'),
        (32, 'Optimizing MySQL','In this tutorial we will show ...'),
        (34,'1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        (39, 'MySQL vs. YourSQL','In the following database comparison ...'),
        (40, 'MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/ddl.test:227
DROP INDEX idx ON articles;
--#
-- source: suite/innodb_fts/t/ddl.test:232
CREATE FULLTEXT INDEX idx on articles (title, body);
--#
-- source: suite/innodb_fts/t/ddl.test:239
create table articles(`FTS_DOC_ID` serial,
`col32` timestamp not null,`col115` text) engine=innodb;
--#
-- source: suite/innodb_fts/t/ddl.test:242
create fulltext index `idx5` on articles(`col115`)  ;
--#
-- source: suite/innodb_fts/t/ddl.test:244
alter table articles add primary key  (`col32`)  ;
--#
-- source: suite/innodb_fts/t/ddl.test:249
CREATE TABLE articles (
	id INT UNSIGNED NOT NULL,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/ddl.test:255
INSERT INTO articles VALUES
	(1, 'MySQL Tutorial','DBMS stands for DataBase ...')  ,
	(2, 'How To Use MySQL Well','After you went through a ...'),
	(3, 'Optimizing MySQL','In this tutorial we will show ...'),
	(4, '1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
	(5, 'MySQL vs. YourSQL','In the following database comparison ...'),
	(6, 'MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/ddl.test:271
CREATE UNIQUE INDEX idx2 ON articles(id);
--#
-- source: suite/innodb_fts/t/ddl.test:285
CREATE TABLE t(t TEXT, FTS_DOC_ID BIGINT UNSIGNED NOT NULL, b INT);
--#
-- source: suite/innodb_fts/t/ddl.test:286
CREATE UNIQUE INDEX FTS_DOC_Id_INDEX ON t(FTS_DOC_ID DESC);
--#
-- source: suite/innodb_fts/t/ddl.test:288
CREATE FULLTEXT INDEX f ON t(t);
--#
-- source: suite/innodb_fts/t/ddl.test:289
DROP INDEX FTS_DOC_Id_INDEX on t;
--#
-- source: suite/innodb_fts/t/ddl.test:294
CREATE UNIQUE INDEX FTS_DOC_ID_INDEX ON t(FTS_DOC_ID DESC, b DESC);
--#
-- source: suite/innodb_fts/t/ddl.test:303
CREATE TABLE t(t TEXT, FTS_DOC_iD BIGINT UNSIGNED NOT NULL, b INT);
--#
-- source: suite/innodb_fts/t/fic.test:4
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* A new Doc ID must be supplied while updating FTS indexed columns.");
--#
-- source: suite/innodb_fts/t/fic.test:5
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* FTS Doc ID must be larger than [0-9]+ for table `test`.`articles`");
--#
-- source: suite/innodb_fts/t/fic.test:7
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/fic.test:62
CREATE FULLTEXT INDEX idx1 on articles (title);
--#
-- source: suite/innodb_fts/t/fic.test:69
DROP INDEX idx1 ON articles;
--#
-- source: suite/innodb_fts/t/fic.test:79
CREATE TABLE articles (
	FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/fic.test:85
create unique index FTS_DOC_ID_INDEX on articles(FTS_DOC_ID);
--#
-- source: suite/innodb_fts/t/fic.test:122
CREATE FULLTEXT INDEX idx2 on articles (body);
--#
-- source: suite/innodb_fts/t/fic.test:135
drop index idx2 on articles;
--#
-- source: suite/innodb_fts/t/fic.test:165
INSERT INTO articles  VALUES (9, 'MySQL Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/fic.test:183
CREATE FULLTEXT INDEX idx2 ON articles (body);
--#
-- source: suite/innodb_fts/t/fic.test:191
create table `articles`(`a` varchar(2) not null)engine=innodb;
--#
-- source: suite/innodb_fts/t/fic.test:196
create fulltext index `FTS_DOC_ID_INDEX` on `articles`(`a`);
--#
-- source: suite/innodb_fts/t/fic.test:198
create unique index `a` on `articles`(`a`);
--#
-- source: suite/innodb_fts/t/fic.test:204
CREATE TABLE wp(
   FTS_DOC_ID bigint PRIMARY KEY,
   title VARCHAR(255) NOT NULL DEFAULT '',
   text MEDIUMTEXT NOT NULL ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/fic.test:209
INSERT INTO wp (FTS_DOC_ID, title, text) VALUES
   (1, 'MySQL Tutorial','DBMS stands for DataBase ...'),
   (2, 'How To Use MySQL Well','After you went through a ...');
--#
-- source: suite/innodb_fts/t/fic.test:214
CREATE FULLTEXT INDEX idx ON wp(title, text);
--#
-- source: suite/innodb_fts/t/fic.test:216
DROP TABLE wp;
--#
-- source: suite/innodb_fts/t/fic.test:217
CREATE TABLE wp(
   FTS_DOC_ID bigint unsigned PRIMARY KEY,
   title VARCHAR(255) NOT NULL DEFAULT '',
   text MEDIUMTEXT NOT NULL ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/foreign_key_check.test:7
CREATE TABLE t1 (
  id       INT NOT NULL,
  title    TEXT,
  PRIMARY  KEY (id),
  FULLTEXT KEY (title),
  FOREIGN  KEY (id) REFERENCES t2 (id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/foreign_key_check.test:15
CREATE TABLE t1 (
  id       INT NOT NULL,
  title    TEXT,
  PRIMARY  KEY (id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/foreign_key_check.test:22
ALTER TABLE t1 ADD FULLTEXT KEY (title), ADD FOREIGN KEY (id) REFERENCES t2 (id);
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:5
CREATE TABLE t1 (
	a	varchar(40),
	KEY	a(a)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:10
CREATE TABLE t1_fk (
	a	varchar(40),
        KEY	a(a),
	FULLTEXT KEY (a),
	CONSTRAINT fk FOREIGN KEY (a) REFERENCES t1 (a) ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:18
INSERT INTO t1 VALUES('mysql');
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:20
INSERT INTO t1_fk VALUES('mysql');
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:23
SELECT * FROM t1_fk;
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:26
UPDATE t1 SET a = 'database' WHERE a = 'mysql';
--#
-- source: suite/innodb_fts/t/foreign_key_update.test:32
DROP TABLE t1_fk;
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:7
CREATE TABLE opening_lines (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       opening_line TEXT(500),
       author VARCHAR(200),
       title VARCHAR(200)
       ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:14
CREATE FULLTEXT INDEX idx ON opening_lines(opening_line);
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:15
CREATE FULLTEXT INDEX ft_idx1 ON opening_lines(title);
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:17
INSERT INTO opening_lines(opening_line,author,title) VALUES
       ('Call me Ishmael.','Herman Melville','Moby Dick'),
       ('A screaming comes across the sky.','Thomas Pynchon','Gravity\'s Rainbow'),
       ('I am an invisible man.','Ralph Ellison','Invisible Man'),
       ('Where now? Who now? When now?','Samuel Beckett','The Unnamable'),
       ('It was love at first sight.','Joseph Heller','Catch-22'),
       ('All this happened, more or less.','Kurt Vonnegut','Slaughterhouse-Five'),
       ('Mrs. Dalloway said she would buy the flowers herself.','Virginia Woolf','Mrs. Dalloway'),
       ('It was a pleasure to burn.','Ray Bradbury','Fahrenheit 451');
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:28
SELECT * FROM information_schema.innodb_ft_config;
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:32
SELECT * FROM opening_lines;
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:38
OPTIMIZE TABLE opening_lines;
--#
-- source: suite/innodb_fts/t/fts_sync_commit_resiliency.test:46
DROP TABLE opening_lines;
--#
-- source: suite/innodb_fts/t/fulltext.test:11
CREATE TABLE t1 (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) ENGINE = InnoDB charset utf8mb4;
--#
-- source: suite/innodb_fts/t/fulltext.test:116
create table t1 (a varchar(200) not null, fulltext (a)) engine = innodb;
--#
-- source: suite/innodb_fts/t/fulltext.test:132
CREATE TABLE t1 (
  id int(11),
  ticket int(11),
  KEY ti (id),
  KEY tit (ticket)
) charset utf8mb4 ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:140
CREATE TABLE t2 (
  ticket int(11),
  inhalt text,
  KEY tig (ticket),
  fulltext index tix (inhalt)
) charset utf8mb4 ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:195
CREATE TABLE t3 (
  ticket int(11),
  inhalt text,
  KEY tig (ticket),
  fulltext index tix (inhalt)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:215
CREATE TABLE t1 (
  id int(11)  auto_increment,
  title varchar(100)  default '',
  PRIMARY KEY  (id),
  KEY ind5 (title)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:236
CREATE TABLE t1 (a int(11), b text, FULLTEXT KEY (b)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:245
CREATE TABLE t1 ( id int(11) NOT NULL auto_increment primary key, mytext text NOT NULL, FULLTEXT KEY mytext (mytext)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:255
create table t1 (a text, fulltext key (a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:268
create table t1 ( ref_mag text not null, fulltext (ref_mag)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:279
create table t1 (t1_id int(11) primary key, name varchar(32)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:283
create table t2 (t2_id int(11) primary key, t1_id int(11), name varchar(32)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:314
CREATE TABLE t1 (t text character set utf8mb4 not null, fulltext(t)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:338
CREATE TABLE t1 (s varchar(255), FULLTEXT (s)) ENGINE = InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb_fts/t/fulltext.test:350
CREATE TABLE t1 (h text, FULLTEXT (h)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:362
CREATE TABLE t1 ( a TEXT, FULLTEXT (a) ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:372
create table t1 (a int primary key, b text, fulltext(b)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:373
create table t2 (a int, b text) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:383
CREATE TABLE t1 (t VARCHAR(200) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci, FULLTEXT (t)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:393
CREATE TABLE t1 (a VARCHAR(30), FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:420
CREATE TABLE t1 (a VARCHAR(10000), FULLTEXT(a)) charset utf8mb4 ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:428
CREATE TABLE t1 (a TEXT, FULLTEXT KEY(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:445
CREATE TABLE t1 (a VARCHAR(255), FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:456
CREATE TABLE t1(a TEXT, fulltext(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:464
CREATE TABLE t1(a VARCHAR(20), FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:477
create table t1(a text,b date,fulltext index(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:486
CREATE TABLE t1 (a VARCHAR(255), b INT, FULLTEXT(a), KEY(b)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:519
CREATE TABLE t1(a CHAR(10), fulltext(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:529
CREATE TABLE t1(a TEXT) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:538
CREATE TABLE t1(a VARCHAR(64), FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:546
CREATE TABLE t1 (col text, FULLTEXT KEY full_text (col)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:565
CREATE TABLE t2(col1 TEXT) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:582
CREATE TABLE t1 (a int) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:585
CREATE TABLE t2 (a int, b2 char(10), FULLTEXT KEY b2 (b2)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:588
CREATE TABLE t3 (a int, b int) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:620
CREATE TABLE t1 (a VARCHAR(4), FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:644
CREATE TABLE t1(a CHAR(1),FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:651
CREATE TABLE t1(a CHAR(4), FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:663
CREATE TABLE t1(f1 VARCHAR(6) NOT NULL, FULLTEXT KEY(f1), UNIQUE(f1)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext.test:706
CREATE TABLE t2 (id INTEGER, x VARCHAR(10), FULLTEXT(x));
--#
-- source: suite/innodb_fts/t/fulltext.test:708
INSERT INTO t2 VALUES (1, 'abc'), (2, 'xyz'), (3, 'abc def'), (4, NULL);
--#
-- source: suite/innodb_fts/t/fulltext2.test:9
call mtr.add_suppression("Trying to free a missing index of table 'test/t1'");
--#
-- source: suite/innodb_fts/t/fulltext2.test:10
call mtr.add_suppression("Failed to create index with index id .* of table 'test/t1'");
--#
-- source: suite/innodb_fts/t/fulltext2.test:15
CREATE TABLE t1 (
  i int(10) unsigned not null auto_increment primary key,
  a varchar(255) not null,
  FULLTEXT KEY (a)
) ENGINE = INNODB;
--#
-- source: suite/innodb_fts/t/fulltext2.test:233
CREATE TABLE t1(a VARCHAR(255), FULLTEXT(a)) ENGINE = INNODB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb_fts/t/fulltext2.test:242
CREATE TABLE t1 (
  FTS_DOC_ID BIGINT(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  id int(10) not null ,
  first_name varchar(50) NOT NULL,
  last_name varchar(50) NOT NULL,
  PRIMARY KEY (FTS_DOC_ID),
  UNIQUE KEY idx_1 (first_name, last_name),
  FULLTEXT KEY `idx_2` (first_name)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext2.test:252
INSERT INTO t1 (id, first_name, last_name) VALUES
(10, 'Bart', 'Simpson'),
(11, 'Homer', 'Simpson'),
(12, 'Marge', 'Simpson'),
(13, 'Lisa', 'Simpson'),
(14, 'Maggie', 'Simpson'),
(15, 'Ned', 'Flanders'),
(16, 'Nelson', 'Muntz');
--#
-- source: suite/innodb_fts/t/fulltext3.test:15
CREATE TABLE t1(a VARCHAR(255) CHARACTER SET gbk, FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext3.test:41
CREATE TABLE t1(a VARCHAR(255) CHARACTER SET gb18030, FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext3.test:56
CREATE TABLE t1 (a TEXT, FULLTEXT(a)) ENGINE=InnoDB DEFAULT CHARSET=gb18030 COLLATE=gb18030_bin;
--#
-- source: suite/innodb_fts/t/fulltext3.test:57
CREATE TABLE t2 (a TEXT, FULLTEXT(a)) ENGINE=InnoDB DEFAULT CHARSET=gb18030 COLLATE=gb18030_chinese_ci;
--#
-- source: suite/innodb_fts/t/fulltext3.test:58
CREATE TABLE t3 (a TEXT, FULLTEXT(a)) ENGINE=InnoDB DEFAULT CHARSET=gb18030 COLLATE=gb18030_unicode_520_ci;
--#
-- source: suite/innodb_fts/t/fulltext3.test:71
CREATE TABLE t1(a VARCHAR(255) CHARACTER SET utf8mb4, FULLTEXT(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext3.test:73
INSERT INTO t1 VALUES(0xC4B4616161),(0xE1B48C616161E292A92061616161);
--#
-- source: suite/innodb_fts/t/fulltext3.test:74
SELECT HEX(a), a FROM t1;
--#
-- source: suite/innodb_fts/t/fulltext3.test:79
INSERT INTO t1 VALUES("abcd");
--#
-- source: suite/innodb_fts/t/fulltext_cache.test:10
CREATE TABLE t1 (
  id int(10) unsigned NOT NULL auto_increment,
  q varchar(255) default NULL,
  PRIMARY KEY (id)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_cache.test:19
CREATE TABLE t2 (
  id int(10) unsigned NOT NULL auto_increment,
  id2 int(10) unsigned default NULL,
  item varchar(255) default NULL,
  PRIMARY KEY (id),
  FULLTEXT KEY item(item)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_distinct.test:11
CREATE TABLE t1 (
 id mediumint unsigned NOT NULL auto_increment,
 tag char(6) NOT NULL default '',
 value text NOT NULL default '',
 PRIMARY KEY (id),
 KEY kt(tag),
 KEY kv(value(15)),
 FULLTEXT KEY kvf(value)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_distinct.test:21
CREATE TABLE t2 (
 id_t2 mediumint unsigned NOT NULL default '0',
 id_t1 mediumint unsigned NOT NULL default '0',
 field_number tinyint unsigned NOT NULL default '0',
 PRIMARY KEY (id_t2,id_t1,field_number),
 KEY id_t1(id_t1)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:10
CREATE TABLE t1 (
       id           VARCHAR(255) NOT NULL PRIMARY KEY,
       sujet        VARCHAR(255),
       motsclefs    TEXT,
       texte        MEDIUMTEXT,
       FULLTEXT(sujet, motsclefs, texte)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:22
CREATE TABLE t2 (
       id         VARCHAR(255) NOT NULL,
       author     VARCHAR(255) NOT NULL
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:47
create table t1 (venue_id int(11) default null, venue_text varchar(255) default null, dt datetime default null) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:67
create table t1 (id int not null primary key, d char(200) not null, e char(200), fulltext (d, e)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:75
create table t2 (m_id int not null, f char(200), key (m_id), fulltext (f)) engine = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:89
CREATE TABLE t1 (
  id int(10) NOT NULL auto_increment,
  link int(10) default NULL,
  name mediumtext default NULL,
  PRIMARY KEY (id),
  FULLTEXT (name)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:98
CREATE TABLE t2 (
    id int(10) NOT NULL auto_increment,
    name mediumtext default NULL,
    PRIMARY KEY (id),
    FULLTEXT (name)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_left_join.test:125
CREATE TABLE t2 (b INT, c TEXT, KEY(b), FULLTEXT(c)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:12
CREATE TABLE t1(f1 VARCHAR(6) NOT NULL,FULLTEXT KEY(f1),UNIQUE(f1)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:47
CREATE TABLE t1 (
  kodoboru varchar(10) default NULL,
  obor tinytext,
  aobor tinytext,
  UNIQUE INDEX kodoboru (kodoboru),
  FULLTEXT KEY obor (obor),
  FULLTEXT KEY aobor (aobor)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:58
CREATE TABLE t1 (
  kodoboru varchar(10) default NULL,
  obor tinytext,
  aobor tinytext,
  UNIQUE INDEX kodoboru (kodoboru),
  FULLTEXT KEY obor (obor)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:80
create table t1 (c1 varchar(1), c2 int, c3 int, c4 int, c5 int, c6 int,
c7 int, c8 int, c9 int, fulltext key (`c1`)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:90
CREATE TABLE t1 (c1 int not null auto_increment primary key, c2 varchar(20), fulltext(c2)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:100
create table t1 (mytext text, FULLTEXT (mytext)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:125
create table t1 (a varchar(10), fulltext key(a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:148
create table t1 (a varchar(10), key(a), fulltext (a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:166
CREATE TABLE t1 (a VARCHAR(10), FULLTEXT KEY a (a)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:168
CREATE TABLE t2 (b INT) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:220
CREATE TABLE t (x VARCHAR(10), FULLTEXT (x));
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:236
CREATE TABLE t (a VARCHAR(10), FULLTEXT (a));
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:240
PREPARE prep_stmt FROM '

 SELECT DISTINCT
   MATCH (t1.a) AGAINST(''x''),
   MIN(t2.a),
   t1.a
 FROM t AS t1 JOIN t AS t2 ON t1.a = t2.a
 GROUP BY MATCH (t1.a) AGAINST(''x''), t1.a

';
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:257
DEALLOCATE PREPARE prep_stmt;
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:264
CREATE TABLE t (i INTEGER, x VARCHAR(10), FULLTEXT (x));
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:265
INSERT INTO t VALUES (0, 'a'), (1, 'b'), (0, 'c');
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:274
CREATE TABLE t (a INTEGER, b VARCHAR(10), FULLTEXT(b));
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:275
INSERT INTO t VALUES (1, 'a'), (2, 'b');
--#
-- source: suite/innodb_fts/t/fulltext_misc.test:285
CREATE TABLE t (a VARCHAR(10), FULLTEXT(a));
--#
-- source: suite/innodb_fts/t/fulltext_multi.test:7
CREATE TABLE t1 (
  a int(11) NOT NULL auto_increment,
  b text,
  c varchar(254) default NULL,
  PRIMARY KEY (a),
  FULLTEXT KEY bb(b),
  FULLTEXT KEY cc(c),
  FULLTEXT KEY a(b,c)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_multi.test:19
CREATE TABLE t1 (
  a int(11) NOT NULL auto_increment,
  b text,
  c varchar(254) default NULL,
  PRIMARY KEY (a),
  FULLTEXT KEY a(b,c)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:6
CREATE TABLE t1 (
  a INT AUTO_INCREMENT PRIMARY KEY,
  message CHAR(20),
  FULLTEXT(message)
) ENGINE = InnoDB comment = 'original testcase by sroussey@network54.com';
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:55
CREATE TABLE t1 (
  a INT AUTO_INCREMENT PRIMARY KEY,
  message CHAR(20),
  FULLTEXT(message)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:69
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  thread int(11) NOT NULL default '0',
  beitrag longtext NOT NULL,
  PRIMARY KEY  (id),
  KEY thread (thread),
  FULLTEXT KEY beitrag (beitrag)
) ENGINE =InnoDB DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=7923 ;
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:78
CREATE TABLE t2 (
  id int(11) NOT NULL auto_increment,
  text varchar(100) NOT NULL default '',
  PRIMARY KEY  (id),
  KEY text (text)
) ENGINE = InnoDB DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=63 ;
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:85
CREATE TABLE t3 (
  id int(11) NOT NULL auto_increment,
  forum int(11) NOT NULL default '0',
  betreff varchar(70) NOT NULL default '',
  PRIMARY KEY  (id),
  KEY forum (forum),
  FULLTEXT KEY betreff (betreff)
) ENGINE = InnoDB DEFAULT CHARSET=utf8mb3 AUTO_INCREMENT=996 ;
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:181
CREATE TABLE t_fts (
   FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
   c0000 longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
   FULLTEXT KEY i0000 (c0000)
);
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:188
INSERT INTO t_fts(c0000) VALUES
  ('1537001596'), ('1537001596'), ('1537000966'), ('1537000966'), ('1537001075'),
  ('1537001075'), ('1537000596'), ('1537000596'), ('1537000633'), ('1537000633'),
  ('1537001651'), ('1537001651'), ('1537000604'), ('1537000604'), ('1537000064'),
  ('1537000064'), ('1536999311'), ('1536999311'), ('1537001654'), ('1537001654'),
  ('1537000338'), ('1537000338'), ('1537000463'), ('1537000463'), ('1537001269'),
  ('1537001269'), ('1537001271'), ('1537001271'), ('1537001129'), ('1537001129'),
  ('1537001706'), ('1537001706'), ('1537001455'), ('1537001455'), ('1536999158'),
  ('1536999158'), ('1536999904'), ('1536999904'), ('1537001553'), ('1537001553'),
  ('1537002066'), ('1537002066'), ('1537001451'), ('1537001451'), ('1537000484'),
  ('1537000484'), ('1537001365'), ('1537001365'), ('1536999200'), ('1536999200'),
  ('1537001994'), ('1537001994'), ('1536999319'), ('1536999319'), ('1537001730'),
  ('1537001730'), ('1537001144'), ('1537001144'), ('1537001152'), ('1537001152'),
  ('1537001376'), ('1537001376'), ('1537001692'), ('1537001692'), ('1537002082'),
  ('1537002082'), ('1537000926'), ('1537000926'), ('1537000606'), ('1537000606');
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:209
DROP TABLE t_fts;
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:213
CREATE TABLE t_nofts (
   c0000 longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
   FULLTEXT KEY i0000 (c0000)
);
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:219
INSERT INTO t_nofts(c0000) VALUES
  ('1537001596'), ('1537001596'), ('1537000966'), ('1537000966'), ('1537001075'),
  ('1537001075'), ('1537000596'), ('1537000596'), ('1537000633'), ('1537000633'),
  ('1537001651'), ('1537001651'), ('1537000604'), ('1537000604'), ('1537000064'),
  ('1537000064'), ('1536999311'), ('1536999311'), ('1537001654'), ('1537001654'),
  ('1537000338'), ('1537000338'), ('1537000463'), ('1537000463'), ('1537001269'),
  ('1537001269'), ('1537001271'), ('1537001271'), ('1537001129'), ('1537001129'),
  ('1537001706'), ('1537001706'), ('1537001455'), ('1537001455'), ('1536999158'),
  ('1536999158'), ('1536999904'), ('1536999904'), ('1537001553'), ('1537001553'),
  ('1537002066'), ('1537002066'), ('1537001451'), ('1537001451'), ('1537000484'),
  ('1537000484'), ('1537001365'), ('1537001365'), ('1536999200'), ('1536999200'),
  ('1537001994'), ('1537001994'), ('1536999319'), ('1536999319'), ('1537001730'),
  ('1537001730'), ('1537001144'), ('1537001144'), ('1537001152'), ('1537001152'),
  ('1537001376'), ('1537001376'), ('1537001692'), ('1537001692'), ('1537002082'),
  ('1537002082'), ('1537000926'), ('1537000926'), ('1537000606'), ('1537000606');
--#
-- source: suite/innodb_fts/t/fulltext_order_by.test:240
DROP TABLE t_nofts;
--#
-- source: suite/innodb_fts/t/fulltext_rollup.test:6
INSERT INTO t VALUES ('abc'), ('abc abc');
--#
-- source: suite/innodb_fts/t/fulltext_rollup.test:17
CREATE TABLE t (a varchar(10), FULLTEXT (a));
--#
-- source: suite/innodb_fts/t/fulltext_rollup.test:30
CREATE TABLE t (id INTEGER PRIMARY KEY, a VARCHAR(10), FULLTEXT (a));
--#
-- source: suite/innodb_fts/t/fulltext_table_evict.test:8
CREATE TABLE t1 (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       f1 TEXT(500),
       FULLTEXT idx (f1)
       ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_table_evict.test:13
insert into t1 (f1) values ('aditya'),('sachin'),('aakansha');
--#
-- source: suite/innodb_fts/t/fulltext_update.test:14
CREATE TABLE test (
  gnr INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  url VARCHAR(80) DEFAULT '' NOT NULL,
  shortdesc VARCHAR(200) DEFAULT '' NOT NULL,
  longdesc text DEFAULT '' NOT NULL,
  description VARCHAR(80) DEFAULT '' NOT NULL,
  name VARCHAR(80) DEFAULT '' NOT NULL,
  FULLTEXT(url,description,shortdesc,longdesc),
  PRIMARY KEY(gnr)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/fulltext_var.test:18
create table t1 (b text not null, fulltext(b)) engine = innodb;
--#
-- source: suite/innodb_fts/t/hypergraph_optimizer.test:12
CREATE TABLE t(x VARCHAR(100), FULLTEXT KEY (x));
--#
-- source: suite/innodb_fts/t/hypergraph_optimizer.test:13
INSERT INTO t VALUES ('abc'), ('xyz'), (NULL), ('abc abc'), ('abc xyz');
--#
-- source: suite/innodb_fts/t/i_s_index_cache_convert_to_disc.test:2
CREATE TABLE t1 (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title TEXT,
  body TEXT,
  FULLTEXT KEY (title),
  FULLTEXT KEY (body)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/i_s_index_cache_convert_to_disc.test:10
INSERT INTO t1(title, body) VALUES ('alpha beta', 'gamma delta epsilon');
--#
-- source: suite/innodb_fts/t/i_s_index_cache_convert_to_disc.test:13
SELECT WORD,POSITION FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_CACHE ORDER BY WORD;
--#
-- source: suite/innodb_fts/t/i_s_index_cache_convert_to_disc.test:15
SET SESSION DEBUG = '+d,i_s_fts_index_cache_fill_out_of_memory';
--#
-- source: suite/innodb_fts/t/i_s_index_cache_convert_to_disc.test:18
SET SESSION DEBUG = '+d,i_s_fts_index_cache_fill_out_of_memory,raise_error';
--#
-- source: suite/innodb_fts/t/i_s_index_cache_convert_to_disc.test:22
SET SESSION DEBUG = '-d,raise_error';
--#
-- source: suite/innodb_fts/t/index_table.test:11
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	content TEXT
	) ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/index_table.test:17
CREATE FULLTEXT INDEX idx ON articles (title, content);
--#
-- source: suite/innodb_fts/t/index_table.test:19
INSERT INTO articles (title, content) VALUES
	('MySQL Tutorial','DBMS stands for MySQL DataBase ...'),
	('How To Use MySQL Well','After you went through a ...'),
	('Optimizing MySQL','In this tutorial we will show ...'),
	('1001 MySQL Tricks','How to use full-text search engine'),
	('Go MySQL Tricks','How to use full text search engine');
--#
-- source: suite/innodb_fts/t/index_table.test:28
SELECT * FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_CACHE;
--#
-- source: suite/innodb_fts/t/index_table.test:30
OPTIMIZE TABLE articles;
--#
-- source: suite/innodb_fts/t/index_table.test:32
SELECT * FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_TABLE;
--#
-- source: suite/innodb_fts/t/index_table.test:34
SET SESSION debug="+d,fts_instrument_result_cache_limit";
--#
-- source: suite/innodb_fts/t/index_table.test:38
SET SESSION debug="-d,fts_instrument_result_cache_limit";
--#
-- source: suite/innodb_fts/t/index_table.test:51
CREATE FULLTEXT INDEX idx_t ON articles (title);
--#
-- source: suite/innodb_fts/t/index_table.test:53
CREATE FULLTEXT INDEX idx_c ON articles (content);
--#
-- source: suite/innodb_fts/t/index_table.test:75
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200)
	) ENGINE=InnoDB DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci;
--#
-- source: suite/innodb_fts/t/index_table.test:80
CREATE FULLTEXT INDEX idx ON articles (title);
--#
-- source: suite/innodb_fts/t/index_table.test:96
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200)
	) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/innobase_drop_fts_index_table.test:8
CREATE TABLE t (a INT, b TEXT);
--#
-- source: suite/innodb_fts/t/innobase_drop_fts_index_table.test:10
SET DEBUG='+d,alter_table_rollback_new_index';
--#
-- source: suite/innodb_fts/t/innobase_drop_fts_index_table.test:13
ALTER TABLE t ADD FULLTEXT INDEX (b(64));
--#
-- source: suite/innodb_fts/t/innobase_drop_fts_index_table.test:15
SET DEBUG='-d,alter_table_rollback_new_index';
--#
-- source: suite/innodb_fts/t/large_records.test:13
FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY, 
        a TEXT,
        b TEXT
        ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/large_records.test:18
CREATE UNIQUE INDEX FTS_DOC_ID_INDEX on t1(FTS_DOC_ID);
--#
-- source: suite/innodb_fts/t/large_records.test:44
TABLE t1 FIELDS TERMINATED BY ',' (a,b);
--#
-- source: suite/innodb_fts/t/large_records.test:49
CREATE FULLTEXT INDEX idx on t1 (a,b);
--#
-- source: suite/innodb_fts/t/large_records.test:134
INTO TABLE t1 FIELDS TERMINATED BY ',' (a,b);
--#
-- source: suite/innodb_fts/t/large_records.test:143
SELECT FTS_DOC_ID from t1 WHERE b like '%row300col2word30%';
--#
-- source: suite/innodb_fts/t/large_records.test:193
UPDATE t1 SET a = NULL , b = NULL, FTS_DOC_ID= 6000 + FTS_DOC_ID;
--#
-- source: suite/innodb_fts/t/large_records.test:195
SELECT COUNT(*) FROM t1 WHERE a IS NULL AND b IS NULL;
--#
-- source: suite/innodb_fts/t/large_records.test:245
SELECT COUNT(*) from t1 WHERE b like '%samerowword%';
--#
-- source: suite/innodb_fts/t/large_records.test:285
UPDATE t1 SET a = NULL , b = NULL ;
--#
-- source: suite/innodb_fts/t/large_records.test:338
SELECT COUNT(*) from t1 WHERE a like '%samerowword%';
--#
-- source: suite/innodb_fts/t/limit_union.test:5
CREATE TABLE articles (
id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
title VARCHAR(200),
body TEXT,
FULLTEXT (title,body),
FULLTEXT (body))ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/limit_union.test:12
INSERT INTO articles (title,body) VALUES
	('MySQL Tutorial','DBMS stands for DataBase ...'),
	('How To Use MySQL Well','After you went through a ...'),
	('Optimizing MySQL','In this tutorial we will show ...'),
	('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
	('MySQL vs. YourSQL','In the following database comparison ...'),
	('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/limit_union.test:36
SET DEBUG = '+d,fts_union_limit_off';
--#
-- source: suite/innodb_fts/t/limit_union.test:40
SET DEBUG = '-d,fts_union_limit_off';
--#
-- source: suite/innodb_fts/t/limit_union.test:86
INSERT INTO articles (title,body) VALUES
	('MySQL Tutorial','request doc@oraclehelp.com ...'),
	('MySQL Tutorial','request support@oraclehelp.com ...'),
	('Trial version','query performace @1255 minute on 2.1Hz
	  Memory 2GB...'),
	('when To Use MySQL Well','for free faq  mail@xyz.com ...');
--#
-- source: suite/innodb_fts/t/limit_union.test:161
select @@ngram_token_size;
--#
-- source: suite/innodb_fts/t/limit_union.test:170
INSERT INTO t1(name) VALUES('x'), ('mx'), ('mx'), ('mx'), ('mx');
--#
-- source: suite/innodb_fts/t/misc.test:11
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:18
INSERT INTO t1 (a,b) VALUES
        ('MySQL Tutorial','DBMS stands for DataBase ...')  ,
        ('How To Use MySQL Well','After you went through a ...'),
        ('Optimizing MySQL','In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/misc.test:24
ALTER TABLE t1 ADD FULLTEXT INDEX idx (a,b);
--#
-- source: suite/innodb_fts/t/misc.test:28
INSERT INTO t1 (a,b) VALUES
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc.test:80
INSERT INTO t1 (a,b) VALUES ('test query expansion','for database ...');
--#
-- source: suite/innodb_fts/t/misc.test:82
INSERT INTO t1 (a,b) VALUES
        ('test proximity search, test, proximity and phrase',
         'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/misc.test:86
INSERT INTO t1 (a,b) VALUES
        ('test proximity fts search, test, proximity and phrase',
         'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/misc.test:90
INSERT INTO t1 (a,b) VALUES
        ('test more proximity fts search, test, more proximity and phrase',
         'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/misc.test:213
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT ,
        FULLTEXT (a,b)
        ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:220
INSERT INTO t1(a,b) VALUES('MySQL has now support', 'for full-text search'),
('Full-text indexes', 'are called collections'),
('Only MyISAM tables','support collections'),
('Function MATCH ... AGAINST()','is used to do a search'),
('Full-text search in MySQL', 'implements vector space model');
--#
-- source: suite/innodb_fts/t/misc.test:316
id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:326
INSERT INTO t1 (a,b) VALUES
('MySQL from Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/misc.test:332
INSERT INTO t1 (a,b) VALUES (NULL,NULL);
--#
-- source: suite/innodb_fts/t/misc.test:336
INSERT INTO t1 (a,b) VALUES
('when To Use MySQL Well','After that you went through a ...');
--#
-- source: suite/innodb_fts/t/misc.test:346
INSERT INTO t1 (a,b) VALUES
('where will Optimizing MySQL','what In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/misc.test:349
INSERT INTO t1 (a,b) VALUES
('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
('MySQL vs. YourSQL','In the following database comparison ...'),
('MySQL Security','When configured properly, MySQL null...');
--#
-- source: suite/innodb_fts/t/misc.test:355
SELECT COUNT(*) FROM t1 WHERE a IS NULL;
--#
-- source: suite/innodb_fts/t/misc.test:356
SELECT COUNT(*) FROM t1 WHERE b IS NOT NULL;
--#
-- source: suite/innodb_fts/t/misc.test:405
drop table if exists t50;
--#
-- source: suite/innodb_fts/t/misc.test:413
create table t50 (s1 varchar(60) character set utf8mb4 collate utf8mb4_bin) engine = innodb;
--#
-- source: suite/innodb_fts/t/misc.test:414
create fulltext index i on t50 (s1);
--#
-- source: suite/innodb_fts/t/misc.test:420
drop table t50;
--#
-- source: suite/innodb_fts/t/misc.test:424
create table t50 (s1 int unsigned primary key auto_increment, s2
varchar(60) character set utf8mb4) engine = innodb;
--#
-- source: suite/innodb_fts/t/misc.test:426
create fulltext index i on t50 (s2);
--#
-- source: suite/innodb_fts/t/misc.test:433
select * from t50 order by s2;
--#
-- source: suite/innodb_fts/t/misc.test:438
create table t50 (id int unsigned primary key auto_increment, s2
varchar(60) character set utf8mb4) engine = innodb;
--#
-- source: suite/innodb_fts/t/misc.test:443
update t50 set s2 = lower(s2);
--#
-- source: suite/innodb_fts/t/misc.test:444
update t50 set s2 = upper(s2);
--#
-- source: suite/innodb_fts/t/misc.test:447
select * from t50;
--#
-- source: suite/innodb_fts/t/misc.test:465
create table t50 (s1 int, s2 varchar(200), fulltext key(s2)) engine = innodb;
--#
-- source: suite/innodb_fts/t/misc.test:467
insert into t50 values (1,'Sunshine'),(2,'Lollipops');
--#
-- source: suite/innodb_fts/t/misc.test:482
INSERT INTO t1 (a,b) VALUES
        ('aab` MySQL Tutorial','DBMS stands for DataBase ...')  ,
        ('aas How To Use MySQL Well','After you went through a ...'),
        ('aac Optimizing MySQL','In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/misc.test:487
INSERT INTO t1 (a,b) VALUES
        ('aac 1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('aab MySQL vs. YourSQL','In the following database comparison ...'),
        ('aaa MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc.test:523
INSERT INTO t1 (a,b) VALUES
        ('MySQL Tutorial','DBMS stands for DataBase ... abcd')  ,
        ('How To Use MySQL Well','After you went through a q ...abdd'),
        ('Optimizing MySQL','In this tutorial we will show ...abed');
--#
-- source: suite/innodb_fts/t/misc.test:533
INSERT INTO t1 (a,b) VALUES
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. q ...'),
        ('MySQL vs. YourSQL use','In the following database comparison ...'),
        ('MySQL Security','When run configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc.test:548
ALTER TABLE t2 ENGINE=MYISAM;
--#
-- source: suite/innodb_fts/t/misc.test:549
CREATE FULLTEXT INDEX i ON t2 (a,b);
--#
-- source: suite/innodb_fts/t/misc.test:559
SELECT @x, @x2;
--#
-- source: suite/innodb_fts/t/misc.test:576
ALTER TABLE t2 ENGINE = MYISAM;
--#
-- source: suite/innodb_fts/t/misc.test:587
CREATE TABLE t1 (s1 INT, s2 VARCHAR(200) CHARACTER SET UTF8MB4 COLLATE UTF8MB4_SPANISH_CI) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:588
CREATE FULLTEXT INDEX i ON t1 (s2);
--#
-- source: suite/innodb_fts/t/misc.test:595
CREATE TABLE t1(s1 INT , s2 VARCHAR(100) CHARACTER SET sjis) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:604
CREATE TABLE t1 (s1 VARCHAR (60) CHARACTER SET UTF8MB4 COLLATE UTF8MB4_UNICODE_520_CI) ENGINE = MyISAM;
--#
-- source: suite/innodb_fts/t/misc.test:605
CREATE FULLTEXT INDEX i ON t1 (s1);
--#
-- source: suite/innodb_fts/t/misc.test:609
DROP TABLE if EXISTS t2;
--#
-- source: suite/innodb_fts/t/misc.test:610
CREATE TABLE t2 (s1 VARCHAR(60) CHARACTER SET UTF8MB4 COLLATE UTF8MB4_POLISH_CI) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:611
CREATE FULLTEXT INDEX i ON t2 ( s1);
--#
-- source: suite/innodb_fts/t/misc.test:620
CREATE TABLE t1 (s1 INT, s2 VARCHAR(50) CHARACTER SET UTF8MB4) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:621
CREATE FULLTEXT INDEX i ON t1(s2);
--#
-- source: suite/innodb_fts/t/misc.test:629
CREATE TABLE t1 ( id INT , char_column VARCHAR(60) CHARACTER SET UTF8MB4) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:631
CREATE FULLTEXT INDEX i ON t1 (char_column);
--#
-- source: suite/innodb_fts/t/misc.test:637
CREATE TABLE t1 ( id INT , char_column VARCHAR(60) CHARACTER SET UTF32, char_column2 VARCHAR(60) character set utf8mb4) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:638
INSERT INTO t1 (char_column) VALUES ('abcde'),('fghij'),('klmno'),('qrstu');
--#
-- source: suite/innodb_fts/t/misc.test:639
UPDATE t1 SET char_column2 = char_column;
--#
-- source: suite/innodb_fts/t/misc.test:640
CREATE FULLTEXT INDEX i ON t1 (char_column2);
--#
-- source: suite/innodb_fts/t/misc.test:648
INSERT INTO t1 VALUES (1,'aaa'),(2,'bbb'),(3,'ccc');
--#
-- source: suite/innodb_fts/t/misc.test:651
HANDLER t1 READ i = ('aaa');
--#
-- source: suite/innodb_fts/t/misc.test:658
CREATE TABLE t1 ( id INT , char_column VARCHAR(60) CHARACTER SET UTF8MB4 COLLATE UTF8MB4_CROATIAN_CI) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:669
CREATE TABLE t1 (id INT,char_column VARCHAR(60)) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:672
INSERT INTO t1 values (1,'aaa');
--#
-- source: suite/innodb_fts/t/misc.test:681
drop table if exists `fts_test`;
--#
-- source: suite/innodb_fts/t/misc.test:682
create table `fts_test`(`a` text,fulltext key(`a`))engine=innodb;
--#
-- source: suite/innodb_fts/t/misc.test:683
set session autocommit=0;
--#
-- source: suite/innodb_fts/t/misc.test:684
insert into `fts_test` values ('');
--#
-- source: suite/innodb_fts/t/misc.test:685
savepoint `b`;
--#
-- source: suite/innodb_fts/t/misc.test:687
set session autocommit=1;
--#
-- source: suite/innodb_fts/t/misc.test:700
INSERT INTO articles (title,body) VALUES
        ('MySQL Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/misc.test:706
INSERT INTO articles (title,body) VALUES 
('How To Use MySQL Well','After you went through a ...');
--#
-- source: suite/innodb_fts/t/misc.test:709
savepoint `a1`;
--#
-- source: suite/innodb_fts/t/misc.test:711
INSERT INTO articles (title,body) VALUES
('Optimizing MySQL','In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/misc.test:714
savepoint `a2`;
--#
-- source: suite/innodb_fts/t/misc.test:716
INSERT INTO articles (title,body) VALUES
('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...');
--#
-- source: suite/innodb_fts/t/misc.test:719
savepoint `a3`;
--#
-- source: suite/innodb_fts/t/misc.test:721
INSERT INTO articles (title,body) VALUES
('MySQL vs. YourSQL','In the following database comparison ...');
--#
-- source: suite/innodb_fts/t/misc.test:724
savepoint `a4`;
--#
-- source: suite/innodb_fts/t/misc.test:731
rollback to savepoint a3;
--#
-- source: suite/innodb_fts/t/misc.test:734
select title, body from articles;
--#
-- source: suite/innodb_fts/t/misc.test:736
INSERT INTO articles (title,body) VALUES
('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc.test:739
savepoint `a5`;
--#
-- source: suite/innodb_fts/t/misc.test:743
rollback to savepoint a2;
--#
-- source: suite/innodb_fts/t/misc.test:876
create table t1 (FTS_DOC_ID bigint unsigned auto_increment not null primary key,
title varchar(200),body text,fulltext(title,body)) engine=innodb;
--#
-- source: suite/innodb_fts/t/misc.test:879
insert into t1 set body='test';
--#
-- source: suite/innodb_fts/t/misc.test:891
CREATE DATABASE `benu database`;
--#
-- source: suite/innodb_fts/t/misc.test:893
USE `benu database`;
--#
-- source: suite/innodb_fts/t/misc.test:933
DROP DATABASE `benu database`;
--#
-- source: suite/innodb_fts/t/misc.test:940
CREATE TABLE `t21` (`a` text, `b` int not null,
fulltext key (`a`), fulltext key (`a`)
) ENGINE=INNODB DEFAULT CHARSET=LATIN1;
--#
-- source: suite/innodb_fts/t/misc.test:945
ALTER  TABLE `t21` ADD UNIQUE INDEX (`b`), ALGORITHM=INPLACE;
--#
-- source: suite/innodb_fts/t/misc.test:946
ALTER  TABLE `t21` ADD UNIQUE INDEX (`b`);
--#
-- source: suite/innodb_fts/t/misc.test:948
DROP TABLE t21;
--#
-- source: suite/innodb_fts/t/misc.test:950
CREATE TABLE `t21` (`a` text, `b` int not null,
fulltext key (`a`)) ENGINE=INNODB DEFAULT CHARSET=LATIN1;
--#
-- source: suite/innodb_fts/t/misc.test:958
CREATE TABLE t1 (
        id INT NOT NULL,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:965
INSERT INTO t1 VALUES
        (1, 'MySQL Tutorial','DBMS stands for DataBase ...')  ,
        (2, 'How To Use MySQL Well','After you went through a ...'),
        (3, 'Optimizing MySQL','In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/misc.test:972
ALTER  TABLE t1 ADD UNIQUE INDEX (`id`);
--#
-- source: suite/innodb_fts/t/misc.test:1000
ALTER  TABLE t1 ADD UNIQUE INDEX (`id`), ADD FULLTEXT INDEX idx (a,b);
--#
-- source: suite/innodb_fts/t/misc.test:1015
CREATE TABLE t1 (
        FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:1029
ALTER  TABLE t1 ADD UNIQUE INDEX (`FTS_DOC_ID`);
--#
-- source: suite/innodb_fts/t/misc.test:1057
ALTER TABLE t1 ADD FULLTEXT INDEX idx (a,b), ADD UNIQUE INDEX FTS_DOC_ID_INDEX (FTS_DOC_ID);
--#
-- source: suite/innodb_fts/t/misc.test:1074
CREATE TABLE t2 (`b` char(2),fulltext(`b`)) ENGINE=INNODB
DEFAULT CHARSET=LATIN1;
--#
-- source: suite/innodb_fts/t/misc.test:1084
UPDATE  `t2` SET `b` = 'a';
--#
-- source: suite/innodb_fts/t/misc.test:1086
SAVEPOINT BATCH1;
--#
-- source: suite/innodb_fts/t/misc.test:1119
INSERT INTO t1 (a,b) VALUES
        ('1002 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc.test:1125
ROLLBACK TO SAVEPOINT BATCH1;
--#
-- source: suite/innodb_fts/t/misc.test:1136
CREATE TABLE `t` (`a` char(20) character set utf8mb4 default null,
fulltext key (`a`)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1138
INSERT INTO `t` VALUES ('a');
--#
-- source: suite/innodb_fts/t/misc.test:1139
INSERT INTO `t` VALUES ('aaa');
--#
-- source: suite/innodb_fts/t/misc.test:1157
CREATE TABLE t(a CHAR(1),FULLTEXT KEY(a)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1159
HANDLER t READ a NEXT;
--#
-- source: suite/innodb_fts/t/misc.test:1160
HANDLER t READ a PREV;
--#
-- source: suite/innodb_fts/t/misc.test:1163
CREATE TABLE `%`(a TEXT, FULLTEXT INDEX(a)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1164
CREATE TABLE `A B`(a TEXT, FULLTEXT INDEX(a)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1165
DROP TABLE `%`;
--#
-- source: suite/innodb_fts/t/misc.test:1166
DROP TABLE `A B`;
--#
-- source: suite/innodb_fts/t/misc.test:1168
CREATE TABLE `t-26`(a VARCHAR(10),FULLTEXT KEY(a)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1169
INSERT INTO `t-26` VALUES('117');
--#
-- source: suite/innodb_fts/t/misc.test:1170
DROP TABLE `t-26`;
--#
-- source: suite/innodb_fts/t/misc.test:1173
CREATE TABLE `t1` (
  `id` INTEGER UNSIGNED NOT NULL AUTO_INCREMENT,
  `content` TEXT NOT NULL,
  PRIMARY KEY (`id`),
  FULLTEXT INDEX `IDX_CONTEXT_FULLTEXT`(`content`)
)
ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:1181
insert into t1 (content)
values
('This is a story which has has a complicated phrase structure here in the
middle'),
('This is a story which doesn''t have that text'),
('This is a story that has complicated the phrase structure');
--#
-- source: suite/innodb_fts/t/misc.test:1215
CREATE TABLE my (id INT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY,
c VARCHAR(32), FULLTEXT(c)) ENGINE = INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1218
INSERT INTO my (c) VALUES ('green-iguana');
--#
-- source: suite/innodb_fts/t/misc.test:1222
DROP TABLE my;
--#
-- source: suite/innodb_fts/t/misc.test:1224
CREATE TABLE ift (
  `a` int(11) NOT NULL,
  `b` text,
  PRIMARY KEY (`a`),
  FULLTEXT KEY `b` (`b`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_fts/t/misc.test:1231
INSERT INTO ift values (1, "skip");
--#
-- source: suite/innodb_fts/t/misc.test:1232
INSERT INTO ift values (2, "skip and networking");
--#
-- source: suite/innodb_fts/t/misc.test:1233
INSERT INTO ift values (3, "--skip-networking");
--#
-- source: suite/innodb_fts/t/misc.test:1234
INSERT INTO ift values (4, "-donot--skip-networking");
--#
-- source: suite/innodb_fts/t/misc.test:1244
DROP TABLE ift;
--#
-- source: suite/innodb_fts/t/misc.test:1256
INSERT INTO articles (title,body) VALUES
        ('MySQL Tutorial','DBMS stands for DataBase ...')  ,
        ('How To Use MySQL Well','After you went through a ...'),
        ('Optimizing MySQL','In this tutorial we will show ...'),
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('( that''s me )','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc.test:1276
CREATE TABLE t1(a TEXT CHARACTER SET LATIN1, FULLTEXT INDEX(a)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc.test:1285
CREATE TABLE t1 (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	a VARCHAR(200),
	FULLTEXT (a)
	) ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/misc.test:1292
INSERT INTO t1 (a) VALUES
	('Do you know MySQL is a good database'),
	('How to build a good database'),
	('Do you know'),
	('Do you know MySQL'),
	('How to use MySQL'),
	('Do you feel good'),
	('MySQL is good'),
	('MySQL is good to know'),
	('What is database');
--#
-- source: suite/innodb_fts/t/misc.test:1338
INSERT INTO t1 (a) VALUES
        ('know mysql good database');
--#
-- source: suite/innodb_fts/t/misc.test:1356
INSERT INTO articles (title,body) VALUES ('Test Article','blah blah
blah'),('Matt''s Noise','this is noisy'),('February Weather','It was terrible
this year.'),('Peter Pan','Tis a kids story.'),('Test1','nada'),('Database
database database','foo database database database'),('Database article
title','body with lots of words.'),('myfulltext database', 'my test fulltext
database');
--#
-- source: suite/innodb_fts/t/misc.test:1364
DELETE from articles WHERE title like "myfulltext database";
--#
-- source: suite/innodb_fts/t/misc.test:1366
INSERT INTO articles (title,body) VALUES ('myfulltext database', 'my test fulltext database');
--#
-- source: suite/innodb_fts/t/misc.test:1390
INSERT INTO t1 VALUES
	('myisam', 'myisam', 'myisam', 'myisam'),
	('innodb', 'innodb', 'innodb', 'innodb'),
	('innodb myisam', 'innodb myisam', 'innodb myisam', 'innodb myisam'),
	('memory', 'memory', 'memory', 'memory'),
	('archive', 'archive', 'archive', 'archive'),
	('federated', 'federated', 'federated', 'federated'),
	('storage engine innodb', 'storage engine innodb', 'storage engine innodb', 'storage engine innodb'),
	('storage engine myisam', 'storage engine myisam', 'storage engine myisam', 'storage engine myisam'),
	('innobase', 'innobase', 'innobase', 'innobase'),
	('myisam innodb', 'myisam innodb', 'myisam innodb', 'myisam innodb'),
	('innodb myisam engines', 'innodb myisam engines', 'innodb myisam engines', 'innodb myisam engines');
--#
-- source: suite/innodb_fts/t/misc.test:1523
INSERT INTO t1 (a) VALUES
        ('know database'),('good database'), ('gmail email'), ('ghome windows');
--#
-- source: suite/innodb_fts/t/misc_1.test:11
call mtr.add_suppression("\\[Warning\\] .*MY-\\d+.* FTS Doc ID must be larger than [0-9]+ for table `test`.`t1`");
--#
-- source: suite/innodb_fts/t/misc_1.test:15
CREATE TABLE t1 (
        id1 INT ,
        a1 VARCHAR(200) ,
        b1 TEXT ,
        FULLTEXT KEY (a1,b1), PRIMARY KEY (a1, id1)
        ) CHARACTER SET = utf8mb3 , ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:22
CREATE TABLE t2 (
        id2 INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a2 VARCHAR(200),
        b2 TEXT ,
        FOREIGN KEY (a2) REFERENCES t1(a1) ON UPDATE CASCADE,
        FULLTEXT KEY (b2,a2)
        ) CHARACTER SET = utf8mb3 ,ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:38
INSERT INTO t1 (id1,a1,b1) VALUES
        (4,'1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        (5,'MySQL vs. YourSQL','In the following database comparison ...'),
        (6,'MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc_1.test:50
INSERT INTO t2 (a2,b2) VALUES
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc_1.test:57
INSERT INTO t2 (a2,b2) VALUES
        ('MySQL Tricks','1. Never run mysqld as root. 2. ...');
--#
-- source: suite/innodb_fts/t/misc_1.test:96
SELECT id2 FROM t2 WHERE a2 LIKE '%UPDATE CASCADE%' ORDER BY id2;
--#
-- source: suite/innodb_fts/t/misc_1.test:98
DROP TABLE t2 , t1;
--#
-- source: suite/innodb_fts/t/misc_1.test:101
create table t1 (s1 int, s2 varchar(200), primary key (s1,s2)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:102
create table t2 (s1 int, s2 varchar(200),
  fulltext key(s2),
  foreign key (s1,s2) references t1 (s1,s2) on update cascade) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:105
insert into t1 values (1,'Sunshine'),(2,'Lollipops');
--#
-- source: suite/innodb_fts/t/misc_1.test:106
insert into t2 values (1,'Sunshine'),(2,'Lollipops');
--#
-- source: suite/innodb_fts/t/misc_1.test:107
update t1 set s2 = 'Rainbows' where s2 <> 'Sunshine';
--#
-- source: suite/innodb_fts/t/misc_1.test:114
create table t2 (s1 int, s2 varchar(200),
  fulltext key(s2),
  foreign key (s1,s2) references t1 (s1,s2) on delete cascade) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:119
delete from t1  where s2 <> 'Sunshine';
--#
-- source: suite/innodb_fts/t/misc_1.test:125
create table t2 (s1 int, s2 varchar(200),
  fulltext key(s2),
  foreign key (s1,s2) references t1 (s1,s2) on delete set null) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:137
create table t2 (s1 int, s2 varchar(200),
  fulltext key(s2),
  foreign key (s1,s2) references t1 (s1,s2) on update set null) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:149
create table t1 (s1 bigint unsigned not null, s2 varchar(200),
		 primary key (s1,s2)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:151
create table t2 (FTS_DOC_ID BIGINT UNSIGNED NOT NULL, s2 varchar(200),
		 foreign key (FTS_DOC_ID) references t1 (s1)
		 on update cascade) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:156
create fulltext index idx on t2(s2);
--#
-- source: suite/innodb_fts/t/misc_1.test:163
update t1 set s1 = 3 where s1=1;
--#
-- source: suite/innodb_fts/t/misc_1.test:169
call mtr.add_suppression("FTS Doc ID must be larger than 3 for table `test`\.`t2`");
--#
-- source: suite/innodb_fts/t/misc_1.test:172
update t1 set s1 = 1 where s1=3;
--#
-- source: suite/innodb_fts/t/misc_1.test:181
CREATE TABLE t1 (
        id1 INT ,
        a1 VARCHAR(200) PRIMARY KEY,
        b1 TEXT character set utf8mb3 ,
        FULLTEXT KEY (a1,b1)
        ) CHARACTER SET = utf8mb3 ,ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:188
CREATE TABLE t2 (
        id2 INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a2 VARCHAR(200),
        b2 TEXT character set utf8mb3 ,
        FOREIGN KEY (a2) REFERENCES t1(a1) ON DELETE CASCADE,
        FULLTEXT KEY (b2,a2)
        ) CHARACTER SET = utf8mb3 ,ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:221
SELECT * FROM t1 WHERE a1 LIKE '%tutorial%';
--#
-- source: suite/innodb_fts/t/misc_1.test:222
SELECT * FROM t2 WHERE a2 LIKE '%tutorial%';
--#
-- source: suite/innodb_fts/t/misc_1.test:230
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* FTS Doc ID must be larger than 3 for table `test`.`t2`");
--#
-- source: suite/innodb_fts/t/misc_1.test:234
CREATE TABLE t1 (
        id1 INT ,
        a1 VARCHAR(200) ,
        b1 TEXT ,
        FULLTEXT KEY (a1,b1), PRIMARY KEY(a1, id1)
        ) CHARACTER SET = utf8mb3 , ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:304
SELECT * FROM t1 ORDER BY id1;
--#
-- source: suite/innodb_fts/t/misc_1.test:305
SELECT * FROM t2 ORDER BY id2;
--#
-- source: suite/innodb_fts/t/misc_1.test:322
SELECT * FROM t2 WHERE a2 LIKE '%UPDATE CASCADE%' ORDER BY id2;
--#
-- source: suite/innodb_fts/t/misc_1.test:328
CREATE TABLE t1 (s1 INT, s2 VARCHAR(200), PRIMARY KEY (s1,s2)) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:329
CREATE TABLE t2 (s1 INT, s2 VARCHAR(200),
  FULLTEXT KEY(s2),
  FOREIGN KEY (s1,s2) REFERENCES t1 (s1,s2) on UPDATE cascade) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:333
INSERT INTO t1 VALUES (1,'Sunshine'),(2,'Lollipops');
--#
-- source: suite/innodb_fts/t/misc_1.test:334
INSERT INTO t2 VALUES (1,'Sunshine'),(2,'Lollipops');
--#
-- source: suite/innodb_fts/t/misc_1.test:335
UPDATE t1 set s2 = 'Rainbows' WHERE s2 <> 'Sunshine';
--#
-- source: suite/innodb_fts/t/misc_1.test:342
CREATE TABLE t2 (s1 INT, s2 VARCHAR(200),
  FULLTEXT KEY(s2),
  FOREIGN KEY (s1,s2) REFERENCES t1 (s1,s2) on DELETE cascade) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:348
DELETE FROM t1  WHERE s2 <> 'Sunshine';
--#
-- source: suite/innodb_fts/t/misc_1.test:355
CREATE TABLE t2 (s1 INT, s2 VARCHAR(200),
  FULLTEXT KEY(s2),
  FOREIGN KEY (s1,s2) REFERENCES t1 (s1,s2) on DELETE SET NULL) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:369
CREATE TABLE t2 (s1 INT, s2 VARCHAR(200),
  FULLTEXT KEY(s2),
  FOREIGN KEY (s1,s2) REFERENCES t1 (s1,s2) on UPDATE SET NULL) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:447
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) CHARACTER SET = utf8mb3, ROW_FORMAT=COMPRESSED, ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:464
SELECT count(*) FROM information_schema.innodb_tables WHERE name LIKE "%FTS_%" AND space !=0;
--#
-- source: suite/innodb_fts/t/misc_1.test:574
UPDATE t1 SET a = UPPER(a) , b = UPPER(b) ;
--#
-- source: suite/innodb_fts/t/misc_1.test:575
UPDATE t1 SET a = UPPER(a) , b = LOWER(b) ;
--#
-- source: suite/innodb_fts/t/misc_1.test:601
id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) CHARACTER SET = utf8mb3, ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:618
INSERT INTO t1 (a,b) VALUES
        ('MySQL Tutorial','request docteam@oraclehelp.com ...')  ,
        ('Trial version','query performace @1255 minute on 2.1Hz Memory 2GB...')  ,
        ('when To Use MySQL Well','for free faq  mail@xyz.com ...');
--#
-- source: suite/innodb_fts/t/misc_1.test:690
CREATE TABLE t1(ID INT PRIMARY KEY,
		no_fts_field VARCHAR(10),
		fts_field VARCHAR(10),
		FULLTEXT INDEX f(fts_field)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc_1.test:695
INSERT INTO t1 VALUES (1, 'AAA', 'BBB');
--#
-- source: suite/innodb_fts/t/misc_1.test:700
UPDATE t1 SET fts_field='anychange' where id = 1;
--#
-- source: suite/innodb_fts/t/misc_1.test:705
UPDATE t1 SET no_fts_field='anychange' where id = 1;
