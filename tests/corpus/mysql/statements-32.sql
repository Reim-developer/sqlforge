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
-- source: suite/innodb/t/strict_checksum.test:34
insert into t1 values(4),(5),(6);
--#
-- source: suite/innodb/t/strict_checksum.test:48
insert into t1 values(7),(8),(9);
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
-- source: suite/innodb/t/subpartition.test:43
DROP TABLE subpartitioned;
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
-- source: suite/innodb/t/table_compress.test:69
INSERT INTO t1 VALUES(1),(2),(3),(4);
--#
-- source: suite/innodb/t/table_compress.test:74
CREATE TABLE t2(c1 INT PRIMARY KEY) COMPRESSION="LZ4";
--#
-- source: suite/innodb/t/table_compress.test:76
INSERT INTO t2 VALUES(1),(2),(3),(4);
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
-- source: suite/innodb/t/table_compress.test:144
DROP TABLE test2.t2;
--#
-- source: suite/innodb/t/table_compress.test:145
DROP TABLE test2.t3;
--#
-- source: suite/innodb/t/table_compress.test:157
SELECT NAME,ROW_FORMAT,SPACE_TYPE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES WHERE NAME = 'test/t1';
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
-- source: suite/innodb/t/table_compress.test:421
CREATE TABLE t1 (a INT) ENGINE=INNODB ROW_FORMAT=DYNAMIC COMPRESSION='ZLIB';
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
-- source: suite/innodb/t/table_encrypt_1.test:99
CREATE TABLE t1 (c1 int) ENCRYPTION='N';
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
-- source: suite/innodb/t/table_encrypt_2.test:135
SELECT TABLE_SCHEMA, TABLE_NAME, CREATE_OPTIONS
  FROM INFORMATION_SCHEMA.TABLES
  WHERE TABLE_NAME like '%encrypted%'
  ORDER BY TABLE_NAME;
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
-- source: suite/innodb/t/table_encrypt_debug.test:39
SELECT NAME,OPTIONS FROM mysql.tablespaces WHERE OPTIONS LIKE '%encryption=Y%';
--#
-- source: suite/innodb/t/table_encrypt_debug.test:47
CREATE TABLE tde_db.t1(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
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
-- source: suite/innodb/t/table_encrypt_debug.test:71
INSERT INTO tde_db.t1 VALUES(4, "eeeee");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:72
SELECT * FROM tde_db.t1 ORDER BY c1;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:75
CREATE TABLE tde_db.t2(c1 INT, c2 char(20)) ENCRYPTION="Y" ENGINE = InnoDB;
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
-- source: suite/innodb/t/table_encrypt_debug.test:140
SELECT * FROM tde_db.t1 ORDER BY c1 LIMIT 5;
--#
-- source: suite/innodb/t/table_encrypt_debug.test:141
INSERT INTO tde_db.t1 VALUES(6, "ggggg");
--#
-- source: suite/innodb/t/table_encrypt_debug.test:144
SELECT * FROM tde_db.t2;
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
-- source: suite/innodb/t/table_encrypt_fts.test:32
CREATE TABLE t1 (id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
                 C1 TEXT(500),
                 C2 VARCHAR(200),
                 C3 VARCHAR(200)) ENCRYPTION='N' ENGINE=InnoDB;
--#
-- source: suite/innodb/t/table_encrypt_fts.test:47
CREATE FULLTEXT INDEX idx ON t1(C1);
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
-- source: suite/innodb/t/tablespace_encrypt_4.test:72
CREATE TABLE t1 (c int) TABLESPACE=unencrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:106
CREATE TABLE t1 (c int) TABLESPACE=encrypt_ts ENCRYPTION= 'Y';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:154
CREATE TABLE t1 (c int) ENCRYPTION='n';
--#
-- source: suite/innodb/t/tablespace_encrypt_4.test:168
CREATE TABLE t1 (c int) ENCRYPTION='y';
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
-- source: suite/innodb/t/tablespace_encrypt_4.test:423
ALTER TABLE t1 ADD PARTITION (
	PARTITION p5 VALUES LESS THAN (60) encryption='Y');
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
-- source: suite/innodb/t/tablespace_encrypt_7.test:510
CREATE TABLE t1 (C CHAR(10)) TABLESPACE=encrypt_ts;
--#
-- source: suite/innodb/t/tablespace_encrypt_7.test:512
INSERT INTO t1 VALUES("SOMEVALUE");
--#
-- source: suite/innodb/t/tablespace_encrypt_9.test:95
SELECT * from test.t1 limit 10;
--#
-- source: suite/innodb/t/tablespace_encrypt_9.test:152
SELECT connection_id();
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:11
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 TEXT)
      CHARACTER SET latin1 ENGINE=INNODB;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:19
INSERT INTO t1 VALUES(@records, REPEAT(@records, 1600));
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:22
INSERT INTO t1 SELECT c1 + @records, REPEAT(@records, 1600) from t1;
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
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:75
SELECT count(*) INTO @records FROM t2;
--#
-- source: suite/innodb/t/tablespace_first_page_unrecoverable.test:77
UPDATE t2 SET c2 = REPEAT(2, 255), c3 = REPEAT(3, 255),
    c4 = REPEAT(4, 255), c5 = REPEAT(5, 255) WHERE c1 = @counter;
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
-- source: suite/innodb/t/tablespace_per_table_windows.test:64
SELECT path FROM information_schema.innodb_datafiles WHERE path LIKE '%long%';
--#
-- source: suite/innodb/t/tablespace_per_table_windows.test:68
SELECT file_name, tablespace_name FROM information_schema.files WHERE file_name LIKE '%long%';
--#
-- source: suite/innodb/t/tablespace_recovery_state.test:34
CREATE TABLE foo (c1 INT PRIMARY KEY, c2 MEDIUMBLOB) ENGINE=INNODB;
--#
-- source: suite/innodb/t/tablespace_rename.test:35
CREATE TABLE t1 (c1 int KEY) ENGINE=Innodb;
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
-- source: suite/innodb/t/tablespace_temp_table_1.test:90
SELECT a,RIGHT(b,10),RIGHT(c,10),RIGHT(d,10),RIGHT(e,10),RIGHT(f,10) FROM t1;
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
-- source: suite/innodb/t/tablespace_temp_table_debug.test:87
insert into t1 values (1, 2);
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
-- source: suite/innodb/t/temp_table.test:36
create temporary table t2
	(keyc int, c1 char(100), c2 char(100),
	 primary key(keyc), index sec_index(c1)
	) engine = innodb key_block_size = 8;
--#
-- source: suite/innodb/t/temporary_table.test:70
create temporary table t1 (i int, f float, c char(100)) engine=innodb;
--#
-- source: suite/innodb/t/temporary_table.test:88
create temporary table t1
	(i int, f float, c char(100)) engine = innodb row_format=dynamic;
--#
-- source: suite/innodb/t/temporary_table_optimization.test:23
create temporary table t1 (i int) engine = innodb;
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
-- source: suite/innodb/t/tinytext-groupby.test:23
select b, count(*) from t1 group by b;
--#
-- source: suite/innodb/t/tinytext-groupby.test:24
select b, count(*) from t2 group by b;
--#
-- source: suite/innodb/t/tmpdir.test:13
alter table t1 add column b int not null;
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
-- source: suite/innodb/t/too_many_concurrent_trxs.test:12
CREATE TABLE t1 (f1 INT, f2 CHAR(6), KEY(f2));
--#
-- source: suite/innodb/t/too_many_concurrent_trxs.test:16
CREATE TABLE t9 (f1 INT, f2 CHAR(6), KEY(f2));
--#
-- source: suite/innodb/t/too_many_concurrent_trxs.test:17
DROP TABLE t9;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:27
CREATE TABLE test_wl5522.t1 (c1 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:28
INSERT INTO test_wl5522.t1 VALUES(1),(2),(3);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:40
DROP TABLE test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:69
CREATE TABLE test_wl5522.t1 (c1 INT) ENGINE = Innodb;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:70
INSERT INTO test_wl5522.t1 VALUES (1), (2), (3), (4);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:85
INSERT INTO test_wl5522.t1 VALUES (1);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:90
SELECT COUNT(*) FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:102
SELECT * FROM test_wl5522.t1;
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:175
INSERT INTO test_wl5522.t1 VALUES(400), (500), (600);
--#
-- source: suite/innodb/t/transportable_tbsp-debug.test:372
INSERT INTO test_wl5522.t1 VALUES (100), (200), (300);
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
-- source: suite/innodb/t/trigger_function_lock_compare.test:53
INSERT INTO cases (statements) VALUES
("INSERT INTO t2 SELECT id+100,val FROM t1"),
("CREATE TEMPORARY TABLE t3 SELECT id FROM t1;
  DROP TEMPORARY TABLE t3");
--#
-- source: suite/innodb/t/trigger_function_lock_compare.test:79
DROP TABLE cases;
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
-- source: suite/innodb/t/truncate.test:74
SELECT max(a) AS `Expect 1` FROM t1;
--#
-- source: suite/innodb/t/truncate_debug.test:5
INSERT INTO t1 VALUES(0, 1), (1, 2);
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
-- source: suite/innodb/t/trx_cleanup_at_startup.test:50
update t2 set id = id + 1000;
--#
-- source: suite/innodb/t/trx_cleanup_at_startup.test:51
select * from t2 order by id, txt1, txt2, txt3, txt4 limit 10;
--#
-- source: suite/innodb/t/trx_id_future.test:10
CREATE TABLE t1(a INT) row_format=redundant engine=innoDB;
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
-- source: suite/innodb/t/undo-order.test:14
INSERT INTO t1 (f1, f2) VALUES (1, @json_doc_1);
--#
-- source: suite/innodb/t/undo-order.test:27
UPDATE t1 SET f2 = @json_doc2;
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
-- source: suite/innodb/t/undo_log_temp_table_debug.test:51
insert into t2 values (301);
--#
-- source: suite/innodb/t/undo_log_temp_table_debug.test:54
insert into t2 values (202), (303);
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
-- source: suite/innodb/t/unknown_directory.test:73
SELECT NAME, SPACE_TYPE, STATE FROM INFORMATION_SCHEMA.INNODB_TABLESPACES
WHERE NAME LIKE 'undo_0%' ORDER BY NAME;
--#
-- source: suite/innodb/t/unknown_directory.test:251
DROP TABLE tsp1;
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
-- source: suite/innodb/t/update-cascade.test:34
update t1 set f1 = 10 where f1 = 2;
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
-- source: suite/innodb/t/update_time.test:51
INSERT INTO t VALUES (5);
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
-- source: suite/innodb/t/use_latest_stats.test:12
CREATE TABLE t1 (a INT, b INT, KEY(a), KEY(b));
--#
-- source: suite/innodb/t/use_latest_stats.test:16
INSERT t1 VALUES (1, 1), (1, 2);
--#
-- source: suite/innodb/t/use_latest_stats.test:20
SELECT database_name, table_name, index_name, stat_name, stat_value FROM mysql.innodb_index_stats WHERE table_name = 't1' AND index_name IN ('a', 'b') AND stat_name = 'n_diff_pfx01';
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
-- source: suite/innodb/t/use_latest_stats.test:65
INSERT t1 VALUES (9, 9, 9), (10, 10, 10);
--#
-- source: suite/innodb/t/use_latest_stats.test:88
INSERT t2 VALUES (1, 1), (1, 2);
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
-- source: suite/innodb/t/virtual_basic.test:258
CREATE TABLE t (a TEXT, b TEXT GENERATED ALWAYS AS (a), fulltext INDEX idx (b));
--#
-- source: suite/innodb/t/virtual_basic.test:259
CREATE TABLE t (a TEXT, b TEXT GENERATED ALWAYS AS (a));
--#
-- source: suite/innodb/t/virtual_basic.test:265
CREATE TABLE t (a geometry not null, b geometry GENERATED ALWAYS AS (a) not null, spatial INDEX idx (b));
--#
-- source: suite/innodb/t/virtual_basic.test:266
CREATE TABLE t (a geometry not null, b geometry GENERATED ALWAYS AS (a) not null);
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
-- source: suite/innodb/t/virtual_debug.test:13
CREATE TABLE `t` (
  `a` VARCHAR(100),
  `b` VARCHAR(100),
  `c` VARCHAR(200) GENERATED ALWAYS AS (CONCAT(a,b)) VIRTUAL,
  `h` VARCHAR(10) DEFAULT NULL,
  `i` int
) ENGINE=InnoDB;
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
-- source: suite/innodb/t/virtual_debug.test:202
CREATE TABLE t1 ( id INT ,a VARCHAR(20), b VARCHAR(20) ,c VARCHAR(40)
GENERATED ALWAYS AS (CONCAT(a,b)),key(c));
--#
-- source: suite/innodb/t/virtual_debug.test:204
INSERT INTO t1 (id,a,b) VALUES (10,'aditya','hello');
--#
-- source: suite/innodb/t/virtual_debug.test:214
UPDATE t1 SET a = 'fg', id = 20 WHERE id = 10;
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
-- source: suite/innodb/t/virtual_debug.test:310
INSERT INTO t SET b='fubar';
--#
-- source: suite/innodb/t/virtual_debug.test:336
CREATE TABLE t1 (
     col1 int(11) NOT NULL,
     col2 int(11) DEFAULT NULL
   ) ENGINE=InnoDB DEFAULT CHARSET=latin1;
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
-- source: suite/innodb/t/virtual_debug.test:401
INSERT INTO t1(a, d, b, c) VALUES(201, 300, '3.1415926535', 'hello world');
--#
-- source: suite/innodb/t/virtual_debug.test:403
UPDATE t1 SET b = '6.1516179' WHERE a = 200;
--#
-- source: suite/innodb/t/virtual_debug.test:422
CREATE TABLE t1(a INT NOT NULL, d INT NOT NULL, b VARCHAR(198) NOT NULL, c CHAR(84), vbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL, vbidxcol CHAR(3) AS (substr(b, 1, 3)) VIRTUAL, INDEX(vbidxcol ASC)) ROW_FORMAT = REDUNDANT;
--#
-- source: suite/innodb/t/virtual_debug.test:463
CREATE TABLE t1(a INT NOT NULL, d INT NOT NULL, b VARCHAR(198) NOT NULL, c CHAR(84), vbcol CHAR(2) AS (substr(b, 2, 2)) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_debug.test:509
CREATE TABLE t1(a INT PRIMARY KEY, b INT, c INT GENERATED ALWAYS AS(b+1) VIRTUAL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/virtual_debug.test:511
INSERT INTO t1(a, b) VALUES(1, 1);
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
-- source: suite/innodb/t/virtual_debug.test:566
UPDATE t1 SET a='tata' WHERE pkey=149;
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
-- source: suite/innodb/t/virtual_debug.test:692
CREATE INDEX idx ON t1 ( ( c1 = 127 ) , ( c1 + c1 ) , c1 , ( c1 + - -1 ) , (c1 > 26 ) ) ;
--#
-- source: suite/innodb/t/virtual_debug.test:699
SELECT ID INTO @tid FROM mysql.tables WHERE NAME='t1';
--#
-- source: suite/innodb/t/virtual_debug.test:700
SELECT NAME, ORDINAL_POSITION, TYPE, HIDDEN, GENERATION_EXPRESSION_UTF8 FROM mysql.columns WHERE TABLE_ID=@tid ORDER BY ORDINAL_POSITION;
--#
-- source: suite/innodb/t/virtual_debug.test:715
CREATE TABLE t (pid int PRIMARY KEY,
                uid int,
                vid int AS (uid) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_debug.test:726
INSERT INTO t(pid, uid) VALUES (1,10);
--#
-- source: suite/innodb/t/virtual_debug.test:730
UPDATE t SET pid = 2 WHERE pid = 1;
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
-- source: suite/innodb/t/virtual_debug_purge.test:211
SELECT b1 FROM t1;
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
-- source: suite/innodb/t/virtual_debug_purge.test:252
UPDATE t1 SET b=3;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:256
UPDATE t1 SET b=9;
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
-- source: suite/innodb/t/virtual_debug_purge.test:271
UPDATE t1 SET a=5;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:273
UPDATE t2 SET a = REPEAT('m', 16000) WHERE a like 'sss%';
--#
-- source: suite/innodb/t/virtual_debug_purge.test:277
UPDATE t1 SET a=6;
--#
-- source: suite/innodb/t/virtual_debug_purge.test:281
UPDATE t2 SET a = REPEAT('x', 1000) WHERE a like 'mmm%';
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
-- source: suite/innodb/t/virtual_fk.test:167
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT AS (fld1) VIRTUAL,
		KEY(fld1), FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:187
CREATE TABLE t2(fld1 INT NOT NULL,fld2 INT AS (fld1) VIRTUAL,
		KEY(fld1), FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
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
-- source: suite/innodb/t/virtual_fk.test:256
CREATE TABLE t2(fld1 INT NOT NULL, fld2 INT NOT NULL,
		fld3 INT AS (fld2) VIRTUAL, KEY(fld1),
                FOREIGN KEY(fld1) REFERENCES t1(fld1) ON UPDATE CASCADE);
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
-- source: suite/innodb/t/virtual_fk.test:384
DROP TABLE t3, t1;
--#
-- source: suite/innodb/t/virtual_fk.test:388
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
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
-- source: suite/innodb/t/virtual_fk.test:449
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL, KEY(fld2));
--#
-- source: suite/innodb/t/virtual_fk.test:489
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL, KEY(fld2),
		CONSTRAINT fidx FOREIGN KEY (fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:529
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL);
--#
-- source: suite/innodb/t/virtual_fk.test:567
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		CONSTRAINT fidx FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
--#
-- source: suite/innodb/t/virtual_fk.test:607
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		KEY idx(fld2));
--#
-- source: suite/innodb/t/virtual_fk.test:647
CREATE TABLE t2(fld1 INT NOT NULL,
		fld2 INT AS (fld1) VIRTUAL,
		KEY idx(fld2),
		CONSTRAINT fidx FOREIGN KEY(fld1) REFERENCES t1(fld1)
		ON UPDATE CASCADE);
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
-- source: suite/innodb/t/virtual_fk.test:724
UPDATE t1 SET f1 = 3;
--#
-- source: suite/innodb/t/virtual_fk.test:754
EXPLAIN SELECT f1, f3 FROM t2;
--#
-- source: suite/innodb/t/virtual_fk.test:755
SELECT f1, f3 FROM t2;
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
-- source: suite/innodb/t/virtual_index.test:267
CREATE TABLE t1 (doc json DEFAULT NULL);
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
-- source: suite/innodb/t/xa_another.test:32
SELECT COUNT(1)=0
	FROM information_schema.innodb_trx
	WHERE trx_mysql_thread_id>0;
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:10
CREATE TABLE t1 (col1 INT PRIMARY KEY, col2 int);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:20
UPDATE t1 SET col2 = 100 where col1 = 10;
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:36
INSERT INTO t1 values(20, 200);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:47
UPDATE t1 SET col2 = col2 + 1;
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:61
INSERT INTO t1 values(15, 150);
--#
-- source: suite/innodb/t/xa_prepare_lock_release.test:62
INSERT INTO t1 values(25, 150);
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
-- source: suite/innodb/t/xa_recovery_debug.test:11
CREATE TABLE t(a INT PRIMARY KEY, b INT UNIQUE) ENGINE=INNODB;
--#
-- source: suite/innodb/t/xa_recovery_debug.test:14
insert into t(a) values (0);
--#
-- source: suite/innodb/t/xa_recovery_debug.test:15
update t set b=a;
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:8
CREATE TABLE t1 (f1 SERIAL, f2 char(200), f3 char(200));
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:14
insert into t1(f2, f3) values (repeat('~', 200), repeat('/', 200));
--#
-- source: suite/innodb/t/xdes_fseg_frag.test:20
insert into t1(f2, f3) values (repeat('=', 200), repeat('%', 200));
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
-- source: suite/innodb/t/zlob_big_purge.test:7
CREATE TABLE t1 (id INT PRIMARY KEY NOT NULL, val LONGTEXT)
 ENGINE=InnoDB ROW_FORMAT=COMPRESSED;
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
-- source: suite/innodb/t/zlob_ddl_big.test:6
CREATE TABLE t1
(f1 BIGINT AUTO_INCREMENT PRIMARY KEY,
 f2 CHAR(100),
 f3 LONGTEXT);
--#
-- source: suite/innodb/t/zlob_ddl_big.test:28
SELECT MAX(LENGTH(F3)) FROM t1;
--#
-- source: suite/innodb/t/zlob_fragments.test:8
CREATE TABLE t1 (j1 JSON) ENGINE=InnoDB ROW_FORMAT=compressed;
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
-- source: suite/innodb/t/zlob_insert_by_update.test:18
insert into t1 values (1, repeat('y', 128*1024));
--#
-- source: suite/innodb/t/zlob_long_partial_update.test:10
CREATE TABLE z2 (q123 JSON) engine=innodb row_format=compressed;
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
-- source: suite/innodb/t/zlob_no_space.test:19
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:22
INSERT INTO t1 VALUES (1, REPEAT('x', 128*1024+1));
--#
-- source: suite/innodb/t/zlob_no_space.test:25
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:28
INSERT INTO t2 VALUES (1, REPEAT('x', 128*1024+1));
--#
-- source: suite/innodb/t/zlob_no_space.test:31
CREATE TABLE t3 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:34
INSERT INTO t3 VALUES (1, repeat('x', 128*1024+1));
--#
-- source: suite/innodb/t/zlob_no_space.test:37
CREATE TABLE t4 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:40
INSERT INTO t4 VALUES (1, REPEAT('x', 14417920));
--#
-- source: suite/innodb/t/zlob_no_space.test:43
CREATE TABLE t5 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=compressed;
--#
-- source: suite/innodb/t/zlob_no_space.test:47
INSERT INTO t5 VALUES (1, REPEAT('x', 28000000));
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
-- source: suite/innodb/t/zlob_purge.test:8
CREATE TABLE t(j1 JSON) row_format = compressed;
--#
-- source: suite/innodb/t/zlob_purge_undo_no.test:3
create table ibstd_02_j (a int not null, d int not null, b varchar(198) not null, c char(193), pkey int not null auto_increment, j json, vja varchar(100) as (json_unquote(j->"$[02]")) virtual, vjah varchar(100) as (json_unquote(j->"$[3].hash")) virtual , primary key (pkey  desc), index(vja  desc), index(d  desc), index(a  desc) ) engine=InnoDB stats_persistent=1  encryption='N'  row_format=compressed key_block_size=4;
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
-- source: suite/innodb/t/zlob_rollback_crash_6.test:14
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 LONGBLOB) ROW_FORMAT=COMPRESSED;
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:18
INSERT INTO t1 VALUES (1, REPEAT('+', 40000));
--#
-- source: suite/innodb/t/zlob_rollback_crash_6.test:23
INSERT INTO t1 VALUES (2, REPEAT('~', 40000));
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
-- source: suite/innodb_fts/t/alter.test:17
INSERT INTO t1 (id, title) VALUES (2, 'MySQL Tutorial');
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
-- source: suite/innodb_fts/t/alter.test:43
INSERT INTO t1 (id, title) VALUES (5, 'MySQL Tutorial');
--#
-- source: suite/innodb_fts/t/alter.test:51
DELETE FROM t1 WHERE id < 5;
--#
-- source: suite/innodb_fts/t/alter.test:53
INSERT INTO t1 (id, title) VALUES (6, 'MySQL Tutorial');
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
-- source: suite/innodb_fts/t/ddl.test:149
INSERT INTO fts_test (title, text) VALUES
        ('MySQL Tutorial','DBMS stands for DataBase ...'),
        ('How To Use MySQL Well','After you went through a ...'),
        ('Optimizing MySQL','In this tutorial we will show ...'),
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('MySQL Security','When configured properly, MySQL ...');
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
-- source: suite/innodb_fts/t/ddl.test:210
CREATE FULLTEXT INDEX idx on articles (title);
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
-- source: suite/innodb_fts/t/index_table.test:32
SELECT * FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_TABLE;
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
-- source: suite/innodb_fts/t/misc.test:549
CREATE FULLTEXT INDEX i ON t2 (a,b);
--#
-- source: suite/innodb_fts/t/misc.test:559
SELECT @x, @x2;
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
-- source: suite/innodb_fts/t/misc.test:684
insert into `fts_test` values ('');
--#
-- source: suite/innodb_fts/t/misc.test:685
savepoint `b`;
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
-- source: suite/innodb_fts/t/misc.test:940
CREATE TABLE `t21` (`a` text, `b` int not null,
fulltext key (`a`), fulltext key (`a`)
) ENGINE=INNODB DEFAULT CHARSET=LATIN1;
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
-- source: suite/innodb_fts/t/misc.test:1015
CREATE TABLE t1 (
        FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB;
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
--#
-- source: suite/innodb_fts/t/misc_1.test:710
UPDATE t1 SET no_fts_field='anychange', fts_field='other' where id = 1;
--#
-- source: suite/innodb_fts/t/misc_1.test:718
DROP INDEX f on t1;
--#
-- source: suite/innodb_fts/t/misc_1.test:726
CREATE FULLTEXT INDEX f ON t1(FTS_FIELD);
--#
-- source: suite/innodb_fts/t/misc_1.test:733
CREATE TABLE t1(`FTS_DOC_ID` serial,
		no_fts_field VARCHAR(10),
		fts_field VARCHAR(10),
		FULLTEXT INDEX f(fts_field)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc_1.test:742
UPDATE t1 SET fts_field='anychange' where FTS_DOC_ID = 1;
--#
-- source: suite/innodb_fts/t/misc_1.test:744
UPDATE t1 SET fts_field='anychange', FTS_DOC_ID = 2 where FTS_DOC_ID = 1;
--#
-- source: suite/innodb_fts/t/misc_1.test:751
UPDATE t1 SET no_fts_field='anychange' where FTS_DOC_ID = 2;
--#
-- source: suite/innodb_fts/t/misc_1.test:757
UPDATE t1 SET no_fts_field='anychange', fts_field='other' where FTS_DOC_ID = 2;
--#
-- source: suite/innodb_fts/t/misc_1.test:763
UPDATE t1 SET  FTS_DOC_ID = 1 where FTS_DOC_ID = 2;
--#
-- source: suite/innodb_fts/t/misc_1.test:765
DROP INDEX f ON t1;
--#
-- source: suite/innodb_fts/t/misc_1.test:768
UPDATE t1 SET fts_field='newchange' where FTS_DOC_ID = 2;
--#
-- source: suite/innodb_fts/t/misc_1.test:776
CREATE TABLE t1(ID INT PRIMARY KEY,
		no_fts_field VARCHAR(10),
		fts_field VARCHAR(10),
		FULLTEXT INDEX f(fts_field), index k(fts_field)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc_1.test:781
CREATE TABLE t2(ID INT PRIMARY KEY,
		no_fts_field VARCHAR(10),
		fts_field VARCHAR(10),
		FULLTEXT INDEX f(fts_field),
		INDEX k2(fts_field),
		FOREIGN KEY(fts_field) REFERENCES
		t1(fts_field) ON UPDATE CASCADE) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc_1.test:792
INSERT INTO t2 VALUES (1, 'AAA', 'BBB');
--#
-- source: suite/innodb_fts/t/misc_1.test:794
update t1 set fts_field='newchange' where id =1;
--#
-- source: suite/innodb_fts/t/misc_1.test:807
CREATE TABLE t1(id INT PRIMARY KEY,
		fts_field VARCHAR(10),
		FULLTEXT INDEX f(fts_field)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc_1.test:812
CREATE TABLE t2(id INT PRIMARY KEY,
		fts_field VARCHAR(10),
		FULLTEXT INDEX f(fts_field)) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/misc_1.test:816
INSERT INTO t1 values (1,'100'),(2,'200'),(3,'300'),(4,'400'),(5,'500'),(6,'600'), (7,'700'),(8,'800'),(9,'900'),(10,'1000'),(11,'1100'),(12,'1200');
--#
-- source: suite/innodb_fts/t/misc_1.test:817
INSERT INTO t2 values (1,'100'),(2,'200'),(3,'300'),(4,'400'),(5,'500'),(6,'600'), (7,'700'),(8,'800');
--#
-- source: suite/innodb_fts/t/misc_1.test:819
UPDATE t1, t2 set t1.fts_field = CONCAT(t1.fts_field, 'foo');
--#
-- source: suite/innodb_fts/t/misc_1.test:821
UPDATE t1, t2 set t1.fts_field = CONCAT(t1.fts_field, 'foo') WHERE t1.fts_field = "100foo";
--#
-- source: suite/innodb_fts/t/misc_1.test:824
UPDATE t1, t2 set t1.fts_field = CONCAT(t1.fts_field, 'xoo'), t2.fts_field = CONCAT(t1.fts_field, 'xoo') where t1.fts_field=CONCAT(t2.fts_field, 'foo');
--#
-- source: suite/innodb_fts/t/misc_1.test:857
CREATE TABLE t1 (
  t1_id INT(10) UNSIGNED NOT NULL,
  t2_id INT(10) UNSIGNED DEFAULT NULL,
  PRIMARY KEY (t1_id),
  FOREIGN KEY (t2_id) REFERENCES t2 (t2_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:865
CREATE TABLE t2 (
  t1_id INT(10) UNSIGNED NOT NULL,
  t2_id INT(10) UNSIGNED NOT NULL,
  t3_id INT(10) UNSIGNED NOT NULL,
  t4_id INT(10) UNSIGNED NOT NULL,
  PRIMARY KEY (t2_id),
  FOREIGN KEY (t1_id) REFERENCES t1 (t1_id),
  FOREIGN KEY (t3_id) REFERENCES t3 (t3_id)
    ON DELETE CASCADE ON UPDATE CASCADE,
  FOREIGN KEY (t4_id) REFERENCES t4 (t4_id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:877
CREATE TABLE t3 (
  t3_id INT(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  payload char(3),
  PRIMARY KEY (t3_id)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:883
INSERT INTO t3 VALUES (1, '100');
--#
-- source: suite/innodb_fts/t/misc_1.test:885
CREATE TABLE t4 (
  t2_id INT(10) UNSIGNED DEFAULT NULL,
  t4_id INT(10) UNSIGNED NOT NULL,
  PRIMARY KEY (t4_id),
  FOREIGN KEY (t2_id) REFERENCES t2 (t2_id)
    ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc_1.test:895
UPDATE t3 SET payload='101' WHERE t3_id=1;
--#
-- source: suite/innodb_fts/t/misc_debug.test:28
DROP INDEX title ON articles;
--#
-- source: suite/innodb_fts/t/misc_debug.test:47
INSERT INTO articles VALUES
        (8, 'MySQL Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/misc_debug.test:51
CREATE FULLTEXT INDEX idx ON articles (title,body);
--#
-- source: suite/innodb_fts/t/misc_debug.test:76
INSERT INTO articles VALUES
        (16, 'MySQL Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/misc_debug.test:89
CREATE TABLE articles (
	id int PRIMARY KEY,
        FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
        title VARCHAR(200),
        body TEXT
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/misc_debug.test:96
CREATE FULLTEXT INDEX idx1 on articles (title, body);
--#
-- source: suite/innodb_fts/t/misc_debug.test:99
INSERT INTO articles VALUES
        (1, 10, 'MySQL Tutorial','DBMS stands for DataBase ...')  ,
        (2, 1, 'How To Use MySQL Well','After you went through a ...'),
        (3, 2, 'Optimizing MySQL','In this tutorial we will show ...'),
        (4, 11, '1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        (5, 6, 'MySQL vs. YourSQL','In the following database comparison ...'),
        (7, 4, 'MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/misc_debug.test:109
INSERT INTO articles VALUES
        (100, 200, 'MySQL Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/misc_debug.test:116
INSERT INTO articles VALUES         (8, 12, 'MySQL Tutorial','DBMS stands for DataBase ...');
--#
-- source: suite/innodb_fts/t/misc_debug.test:137
CREATE FULLTEXT INDEX idx ON articles(body);
--#
-- source: suite/innodb_fts/t/multiple_index.test:9
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb_fts/t/multiple_index.test:92
INSERT INTO t1 (a,b) VALUES
        ('test more of proximity for fts search, test, more proximity and phrase',
         'search, with proximity innodb');
--#
-- source: suite/innodb_fts/t/ngram.test:11
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram.test:56
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB DEFAULT CHARACTER SET gbk COLLATE gbk_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram.test:101
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
--#
-- source: suite/innodb_fts/t/ngram.test:146
CREATE TABLE articles (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT
        ) ENGINE=InnoDB DEFAULT CHARSET=gb18030 COLLATE=gb18030_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram.test:194
SELECT * FROM articles;
--#
-- source: suite/innodb_fts/t/ngram.test:199
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB DEFAULT CHARACTER SET ujis COLLATE ujis_japanese_ci;
--#
-- source: suite/innodb_fts/t/ngram.test:244
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT
	) ENGINE=InnoDB DEFAULT CHARACTER SET euckr COLLATE euckr_korean_ci;
--#
-- source: suite/innodb_fts/t/ngram.test:302
CREATE FULLTEXT INDEX ft_index ON articles(title, body) WITH PARSER ngram;
--#
-- source: suite/innodb_fts/t/ngram.test:346
DELETE FROM articles WHERE id = 1;
--#
-- source: suite/innodb_fts/t/ngram.test:373
CREATE FULLTEXT INDEX ft_1 ON articles(title) WITH PARSER ngram;
--#
-- source: suite/innodb_fts/t/ngram.test:407
CREATE TABLE articles (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT
        ) ENGINE=InnoDB DEFAULT CHARACTER SET ucs2;
--#
-- source: suite/innodb_fts/t/ngram.test:417
CREATE FULLTEXT INDEX ft_idx ON articles(title) WITH PARSER ngram;
--#
-- source: suite/innodb_fts/t/ngram.test:420
CREATE FULLTEXT INDEX ft_idx ON articles(title);
--#
-- source: suite/innodb_fts/t/ngram_1.test:48
CREATE TABLE ft_test3(
       id INT NOT NULL,
       contents TEXT,
       PRIMARY KEY(id),
       FULLTEXT INDEX fx_contents(contents) WITH PARSER NGRAM
     ) ENGINE=INNODB;
--#
-- source: suite/innodb_fts/t/ngram_1.test:56
INSERT INTO ft_test3 VALUES (1, 'xy,yz');
--#
-- source: suite/innodb_fts/t/ngram_1.test:58
SELECT * FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_CACHE ORDER BY position;
--#
-- source: suite/innodb_fts/t/ngram_1.test:64
DROP TABLE ft_test3;
--#
-- source: suite/innodb_fts/t/ngram_2.test:16
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
	content TEXT,
	FULLTEXT INDEX ft_content (content)
) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram_2.test:38
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
	content TEXT,
	FULLTEXT INDEX ft_content (content) WITH PARSER ngram
) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram_2.test:58
CREATE TABLE t2 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
	content TEXT,
	FULLTEXT INDEX ft_content (content) WITH PARSER ngram
) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram_2.test:93
DROP INDEX ft_title ON t1;
--#
-- source: suite/innodb_fts/t/ngram_2.test:96
DROP INDEX ft_content ON t1;
--#
-- source: suite/innodb_fts/t/ngram_2.test:110
CREATE TABLE t2 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
	FULLTEXT INDEX ft_title (title) WITH PARSER ngram
) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram_2.test:116
CREATE TABLE t2 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200)
) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram_debug.test:17
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200)
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/ngram_debug.test:24
INSERT INTO articles (title) VALUES
  ('what is M'),
  ('Myname is wonder'),
  ('My SQL is good'),
  ('MySQL database'),
  ('Mind a good thing'),
  ('Mind good idea');
--#
-- source: suite/innodb_fts/t/ngram_debug.test:108
CREATE TABLE user_stopword(value varchar(30)) ENGINE = InnoDB
	DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/ngram_debug.test:139
SELECT * FROM user_stopword WHERE value like 'ab' ;
--#
-- source: suite/innodb_fts/t/ngram_debug.test:148
DROP TABLE user_stopword;
--#
-- source: suite/innodb_fts/t/ngram_debug.test:153
CREATE TABLE articles (
        seq INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
        c1 VARCHAR(200) CHARACTER SET big5 COLLATE big5_chinese_ci,
        c2 CHAR(200) CHARACTER SET gbk COLLATE gbk_chinese_ci,
        c3 CHAR(200) CHARACTER SET utf8mb3,
        j1 TEXT CHARACTER SET ujis COLLATE ujis_japanese_ci,
        j2 VARCHAR(200) CHARACTER SET sjis COLLATE sjis_japanese_ci,
        j3 VARCHAR(200) CHARACTER SET ujis,
        k1 CHAR(200) CHARACTER SET euckr COLLATE euckr_korean_ci,
        k2 CHAR(200) CHARACTER SET utf8mb3,
        e1 CHAR(200) CHARACTER SET latin1,
        FULLTEXT KEY `con1` (c1),
        FULLTEXT KEY `con2` (j1,j3),
        FULLTEXT KEY `con3` (k2) WITH PARSER ngram
        ) ENGINE=InnoDB ;
--#
-- source: suite/innodb_fts/t/opt.test:5
CREATE TABLE wp(
  FTS_DOC_ID BIGINT(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(255) NOT NULL DEFAULT '',
  text MEDIUMTEXT NOT NULL,
  dummy INTEGER,
  PRIMARY KEY (FTS_DOC_ID),
  UNIQUE KEY FTS_DOC_ID_INDEX (FTS_DOC_ID),
  FULLTEXT KEY idx (title,text) 
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_fts/t/opt.test:15
INSERT INTO wp (title, text) VALUES
  ('MySQL Tutorial','DBMS stands for MySQL DataBase ...'),
  ('How To Use MySQL Well','After you went through a ...'),
  ('Optimizing MySQL','In this tutorial we will show ...'),
  ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
  ('MySQL vs. YourSQL','In the following database to database comparison ...'),
  ('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/opt.test:24
INSERT INTO t1 SELECT FTS_DOC_ID FROM wp;
--#
-- source: suite/innodb_fts/t/opt.test:565
DROP TABLE wp, t1;
--#
-- source: suite/innodb_fts/t/opt.test:569
CREATE TABLE t1
(
  FTS_DOC_ID BIGINT(20) UNSIGNED NOT NULL AUTO_INCREMENT,
  title VARCHAR(255) DEFAULT '',
  text MEDIUMTEXT ,
  PRIMARY KEY (FTS_DOC_ID),
  UNIQUE KEY FTS_DOC_ID_INDEX (FTS_DOC_ID),
  FULLTEXT KEY ft_idx (title,text)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb_fts/t/opt.test:580
INSERT INTO t1 (title, text) VALUES
  ('MySQL Tutorial','DBMS stands for MySQL DataBase ...'),
  ('How To Use MySQL Well','After you went through a ...'),
  ('Optimizing MySQL','In this tutorial we will show ...'),
  ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
  ('MySQL vs. YourSQL database','In the following database to database comparison ...'),
  ('MySQL Security','When configured properly, MySQL ...'),
  ('InnoDB', 'InnoDB is a transaction-safe (ACID compliant) storage engine'),
  ('MySQL is a database management system', 'A database is a structured collection of data...'),
  ('MySQL databases are relational', 'A relational database stores data in separate tables rather than putting all the data in one big storeroom...'),
  ('MySQL software is Open Source', 'Open Source means that it is possible for anyone to use and modify the software...'),
  ('The MySQL Database Server is very fast, reliable, scalable, and easy to use', 'MySQL Server can run comfortably on a desktop or laptop...'),
  ('MySQL Server works in client/server enviornment ......', 'The MySQL Database Software is a client/server system...'),
  ('MyISAM', 'MyISAM is based on the older (and no longer available) ISAM storage engine but has many useful extensions'),
  ('A large amount of contributed MySQL software is available', 'MySQL Server has a practical set of features developed in close cooperation with our users'),
  (NULL,NULL);
--#
-- source: suite/innodb_fts/t/opt.test:924
SELECT * FROM t1 WHERE title IS NULL AND text IS NULL;
--#
-- source: suite/innodb_fts/t/opt.test:928
CREATE TABLE t2 SELECT FTS_DOC_ID as doc_id, title, text FROM t1;
--#
-- source: suite/innodb_fts/t/opt.test:948
FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        text TEXT
        ) CHARACTER SET = utf8mb3, ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/opt.test:961
CREATE FULLTEXT INDEX idx on t1 (title, text);
--#
-- source: suite/innodb_fts/t/opt.test:984
CREATE TABLE t1 (f1 CHAR(1), FULLTEXT KEY (f1));
--#
-- source: suite/innodb_fts/t/opt.test:998
SELECT 1, a IN (SELECT a FROM t1) FROM t1;
--#
-- source: suite/innodb_fts/t/opt.test:1006
CREATE TABLE t1(a INT,b POINT NOT NULL,KEY(a));
--#
-- source: suite/innodb_fts/t/opt.test:1012
SELECT a IN(SELECT a FROM t1)FROM t1;
--#
-- source: suite/innodb_fts/t/opt.test:1047
INSERT INTO t2 VALUES ('a'),('b');
--#
-- source: suite/innodb_fts/t/opt.test:1083
CREATE TABLE t2 (ft TEXT, FULLTEXT KEY ft(ft));
--#
-- source: suite/innodb_fts/t/opt.test:1084
INSERT INTO t2 VALUES ('abc');
--#
-- source: suite/innodb_fts/t/opt.test:1085
INSERT INTO t2 VALUES ('def');
--#
-- source: suite/innodb_fts/t/opt.test:1099
CREATE TABLE t1 (
f1 INTEGER,
title varchar(255),
body mediumtext,
KEY f1 (f1),
FULLTEXT KEY title (title),
FULLTEXT KEY body (body)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/opt.test:1108
INSERT INTO t1 VALUES
(1, 'Insert into table', 'insert into table select from'),
(1, 'Delete from table', 'insert into table select from'),
(1, 'Update',            'perform update'),
(2, 'Insert into table', 'insert into table select from'),
( 2, 'Delete from table', 'some body text here'),
( 2, 'Update',            'perform update'),
( 3, 'Insert into table', 'insert into table select from'),
( 3, 'Delete from table', 'some body text here');
--#
-- source: suite/innodb_fts/t/opt.test:1130
CREATE TABLE t(FTS_DOC_ID BIGINT UNSIGNED PRIMARY KEY,
               x VARCHAR(10),
               FULLTEXT KEY (x));
--#
-- source: suite/innodb_fts/t/opt.test:1133
INSERT INTO t VALUES (1, 'abc'), (2, 'abc xyz'), (3, 'xyz abc'), (4, 'xyz');
--#
-- source: suite/innodb_fts/t/optimize_big.test:8
CREATE TABLE book (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	heading VARCHAR(20),
	content TEXT,
	FULLTEXT idx (content)
	) ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/optimize_big.test:39
SELECT count(*) FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_TABLE;
--#
-- source: suite/innodb_fts/t/optimize_big.test:40
SELECT count(*) FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_CACHE;
--#
-- source: suite/innodb_fts/t/optimize_big.test:42
SELECT count(*) FROM INFORMATION_SCHEMA.INNODB_FT_DELETED;
--#
-- source: suite/innodb_fts/t/optimize_big.test:44
DELETE FROM book;
--#
-- source: suite/innodb_fts/t/optimize_big.test:70
DROP TABLE book;
--#
-- source: suite/innodb_fts/t/phrase.test:13
INSERT INTO articles (title,body) VALUES
	(NULL, 'mysql good database'),
	(NULL, ' mysql good database'),
	('', 'mysql good database'),
	('', ' mysql good database'),
	(' ', 'mysql good database'),
	('mysql', 'good database'),
	('mysql ', 'good database'),
	('mysql', ' good database'),
	('mysql good database', ''),
	('mysql good database', NULL);
--#
-- source: suite/innodb_fts/t/phrase_clear_no_match.test:11
select @@innodb_ft_enable_stopword;
--#
-- source: suite/innodb_fts/t/phrase_clear_no_match.test:13
create table t1(
        FTS_DOC_ID bigint unsigned auto_increment not null primary key,
        content varchar(100) COLLATE utf8mb4_danish_ci
)DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_danish_ci;
--#
-- source: suite/innodb_fts/t/phrase_clear_no_match.test:18
create fulltext index fts_index on t1(content) with parser ngram;
--#
-- source: suite/innodb_fts/t/phrase_clear_no_match.test:38
create table t1(
        FTS_DOC_ID bigint unsigned auto_increment not null primary key,
        content varchar(100) COLLATE utf8mb4_danish_ci
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_danish_ci;
--#
-- source: suite/innodb_fts/t/phrase_clear_no_match.test:60
create fulltext index fts_index on t1(content);
--#
-- source: suite/innodb_fts/t/phrase_search_perf.test:11
CREATE TABLE `t` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `a` VARCHAR(90),
  `b` INT DEFAULT 1,
  PRIMARY KEY (`id`),
  FULLTEXT KEY (`a`)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/phrase_search_perf.test:21
CREATE PROCEDURE expand_data(repeat_count INT)
BEGIN
    DECLARE i INT DEFAULT 0;

    WHILE i < repeat_count DO
        INSERT INTO t (a)
        SELECT a FROM t;
        SET i = i + 1;
    END WHILE;
END |

DELIMITER ;|

INSERT INTO t (a) VALUES
('amet consectetur adipiscing lorem ipsum'),
('amet consectetur adipiscing ipsum lorem'),
('amet consectetur lorem adipiscing ipsum'),
('amet consectetur lorem ipsum adipiscing'),
('amet consectetur ipsum adipiscing lorem'),
('amet consectetur ipsum lorem adipiscing'),
('amet adipiscing consectetur lorem ipsum'),
('amet adipiscing consectetur ipsum lorem'),
('amet adipiscing lorem consectetur ipsum'),
('amet adipiscing lorem ipsum consectetur'),
('amet adipiscing ipsum consectetur lorem'),
('amet adipiscing ipsum lorem consectetur'),
('amet lorem consectetur adipiscing ipsum'),
('amet lorem consectetur ipsum adipiscing'),
('amet lorem adipiscing consectetur ipsum'),
('amet lorem adipiscing ipsum consectetur'),
('amet lorem ipsum consectetur adipiscing'),
('amet lorem ipsum adipiscing consectetur'),
('amet ipsum consectetur adipiscing lorem'),
('amet ipsum consectetur lorem adipiscing'),
('amet ipsum adipiscing consectetur lorem'),
('amet ipsum adipiscing lorem consectetur'),
('amet ipsum lorem consectetur adipiscing'),
('amet ipsum lorem adipiscing consectetur'),
('consectetur amet adipiscing lorem ipsum'),
('consectetur amet adipiscing ipsum lorem'),
('consectetur amet lorem adipiscing ipsum'),
('consectetur amet lorem ipsum adipiscing'),
('consectetur amet ipsum adipiscing lorem'),
('consectetur amet ipsum lorem adipiscing'),
('consectetur adipiscing amet lorem ipsum'),
('consectetur adipiscing amet ipsum lorem'),
('consectetur adipiscing lorem amet ipsum'),
('consectetur adipiscing lorem ipsum amet'),
('consectetur adipiscing ipsum amet lorem'),
('consectetur adipiscing ipsum lorem amet'),
('consectetur lorem amet adipiscing ipsum'),
('consectetur lorem amet ipsum adipiscing'),
('consectetur lorem adipiscing amet ipsum'),
('consectetur lorem adipiscing ipsum amet'),
('consectetur lorem ipsum amet adipiscing'),
('consectetur lorem ipsum adipiscing amet'),
('consectetur ipsum amet adipiscing lorem'),
('consectetur ipsum amet lorem adipiscing'),
('consectetur ipsum adipiscing amet lorem'),
('consectetur ipsum adipiscing lorem amet'),
('consectetur ipsum lorem amet adipiscing'),
('consectetur ipsum lorem adipiscing amet'),
('adipiscing amet consectetur lorem ipsum'),
('adipiscing amet consectetur ipsum lorem'),
('adipiscing amet lorem consectetur ipsum'),
('adipiscing amet lorem ipsum consectetur'),
('adipiscing amet ipsum consectetur lorem'),
('adipiscing amet ipsum lorem consectetur'),
('adipiscing consectetur amet lorem ipsum'),
('adipiscing consectetur amet ipsum lorem'),
('adipiscing consectetur lorem amet ipsum'),
('adipiscing consectetur lorem ipsum amet'),
('adipiscing consectetur ipsum amet lorem'),
('adipiscing consectetur ipsum lorem amet'),
('adipiscing lorem amet consectetur ipsum'),
('adipiscing lorem amet ipsum consectetur'),
('adipiscing lorem consectetur amet ipsum'),
('adipiscing lorem consectetur ipsum amet'),
('adipiscing lorem ipsum amet consectetur'),
('adipiscing lorem ipsum consectetur amet'),
('adipiscing ipsum amet consectetur lorem'),
('adipiscing ipsum amet lorem consectetur'),
('adipiscing ipsum consectetur amet lorem'),
('adipiscing ipsum consectetur lorem amet'),
('adipiscing ipsum lorem amet consectetur'),
('adipiscing ipsum lorem consectetur amet'),
('lorem amet consectetur adipiscing ipsum'),
('lorem amet consectetur ipsum adipiscing'),
('lorem amet adipiscing consectetur ipsum'),
('lorem amet adipiscing ipsum consectetur'),
('lorem amet ipsum consectetur adipiscing'),
('lorem amet ipsum adipiscing consectetur'),
('lorem consectetur amet adipiscing ipsum'),
('lorem consectetur amet ipsum adipiscing'),
('lorem consectetur adipiscing amet ipsum'),
('lorem consectetur adipiscing ipsum amet'),
('lorem consectetur ipsum amet adipiscing'),
('lorem consectetur ipsum adipiscing amet'),
('lorem adipiscing amet consectetur ipsum'),
('lorem adipiscing amet ipsum consectetur'),
('lorem adipiscing consectetur amet ipsum'),
('lorem adipiscing consectetur ipsum amet'),
('lorem adipiscing ipsum amet consectetur'),
('lorem adipiscing ipsum consectetur amet'),
('lorem ipsum amet consectetur adipiscing'),
('lorem ipsum amet adipiscing consectetur'),
('lorem ipsum consectetur amet adipiscing'),
('lorem ipsum consectetur adipiscing amet'),
('lorem ipsum adipiscing amet consectetur'),
('lorem ipsum adipiscing consectetur amet'),
('ipsum amet consectetur adipiscing lorem'),
('ipsum amet consectetur lorem adipiscing'),
('ipsum amet adipiscing consectetur lorem'),
('ipsum amet adipiscing lorem consectetur'),
('ipsum amet lorem consectetur adipiscing'),
('ipsum amet lorem adipiscing consectetur'),
('ipsum consectetur amet adipiscing lorem'),
('ipsum consectetur amet lorem adipiscing'),
('ipsum consectetur adipiscing amet lorem'),
('ipsum consectetur adipiscing lorem amet'),
('ipsum consectetur lorem amet adipiscing'),
('ipsum consectetur lorem adipiscing amet'),
('ipsum adipiscing amet consectetur lorem'),
('ipsum adipiscing amet lorem consectetur'),
('ipsum adipiscing consectetur amet lorem'),
('ipsum adipiscing consectetur lorem amet'),
('ipsum adipiscing lorem amet consectetur'),
('ipsum adipiscing lorem consectetur amet'),
('ipsum lorem amet consectetur adipiscing'),
('ipsum lorem amet adipiscing consectetur'),
('ipsum lorem consectetur amet adipiscing'),
('ipsum lorem consectetur adipiscing amet'),
('ipsum lorem adipiscing amet consectetur'),
('ipsum lorem adipiscing consectetur amet');

INSERT INTO t (a) VALUES
('amet consectetur adipiscing lorem'),
('amet consectetur adipiscing ipsum'),
('amet consectetur lorem adipiscing'),
('amet consectetur lorem ipsum'),
('amet consectetur ipsum adipiscing'),
('amet consectetur ipsum lorem'),
('amet adipiscing consectetur lorem'),
('amet adipiscing consectetur ipsum'),
('amet adipiscing lorem consectetur'),
('amet adipiscing lorem ipsum'),
('amet adipiscing ipsum consectetur'),
('amet adipiscing ipsum lorem'),
('amet lorem consectetur adipiscing'),
('amet lorem consectetur ipsum'),
('amet lorem adipiscing consectetur'),
('amet lorem adipiscing ipsum'),
('amet lorem ipsum consectetur'),
('amet lorem ipsum adipiscing'),
('amet ipsum consectetur adipiscing'),
('amet ipsum consectetur lorem'),
('amet ipsum adipiscing consectetur'),
('amet ipsum adipiscing lorem'),
('amet ipsum lorem consectetur'),
('amet ipsum lorem adipiscing'),
('consectetur amet adipiscing lorem'),
('consectetur amet adipiscing ipsum'),
('consectetur amet lorem adipiscing'),
('consectetur amet lorem ipsum'),
('consectetur amet ipsum adipiscing'),
('consectetur amet ipsum lorem'),
('consectetur adipiscing amet lorem'),
('consectetur adipiscing amet ipsum'),
('consectetur adipiscing lorem amet'),
('consectetur adipiscing lorem ipsum'),
('consectetur adipiscing ipsum amet'),
('consectetur adipiscing ipsum lorem'),
('consectetur lorem amet adipiscing'),
('consectetur lorem amet ipsum'),
('consectetur lorem adipiscing amet'),
('consectetur lorem adipiscing ipsum'),
('consectetur lorem ipsum amet'),
('consectetur lorem ipsum adipiscing'),
('consectetur ipsum amet adipiscing'),
('consectetur ipsum amet lorem'),
('consectetur ipsum adipiscing amet'),
('consectetur ipsum adipiscing lorem'),
('consectetur ipsum lorem amet'),
('consectetur ipsum lorem adipiscing'),
('adipiscing amet consectetur lorem'),
('adipiscing amet consectetur ipsum'),
('adipiscing amet lorem consectetur'),
('adipiscing amet lorem ipsum'),
('adipiscing amet ipsum consectetur'),
('adipiscing amet ipsum lorem'),
('adipiscing consectetur amet lorem'),
('adipiscing consectetur amet ipsum'),
('adipiscing consectetur lorem amet'),
('adipiscing consectetur lorem ipsum'),
('adipiscing consectetur ipsum amet'),
('adipiscing consectetur ipsum lorem'),
('adipiscing lorem amet consectetur'),
('adipiscing lorem amet ipsum'),
('adipiscing lorem consectetur amet'),
('adipiscing lorem consectetur ipsum'),
('adipiscing lorem ipsum amet'),
('adipiscing lorem ipsum consectetur'),
('adipiscing ipsum amet consectetur'),
('adipiscing ipsum amet lorem'),
('adipiscing ipsum consectetur amet'),
('adipiscing ipsum consectetur lorem'),
('adipiscing ipsum lorem amet'),
('adipiscing ipsum lorem consectetur'),
('lorem amet consectetur adipiscing'),
('lorem amet consectetur ipsum'),
('lorem amet adipiscing consectetur'),
('lorem amet adipiscing ipsum'),
('lorem amet ipsum consectetur'),
('lorem amet ipsum adipiscing'),
('lorem consectetur amet adipiscing'),
('lorem consectetur amet ipsum'),
('lorem consectetur adipiscing amet'),
('lorem consectetur adipiscing ipsum'),
('lorem consectetur ipsum amet'),
('lorem consectetur ipsum adipiscing'),
('lorem adipiscing amet consectetur'),
('lorem adipiscing amet ipsum'),
('lorem adipiscing consectetur amet'),
('lorem adipiscing consectetur ipsum'),
('lorem adipiscing ipsum amet'),
('lorem adipiscing ipsum consectetur'),
('lorem ipsum amet consectetur'),
('lorem ipsum amet adipiscing'),
('lorem ipsum consectetur amet'),
('lorem ipsum consectetur adipiscing'),
('lorem ipsum adipiscing amet'),
('lorem ipsum adipiscing consectetur'),
('ipsum amet consectetur adipiscing'),
('ipsum amet consectetur lorem'),
('ipsum amet adipiscing consectetur'),
('ipsum amet adipiscing lorem'),
('ipsum amet lorem consectetur'),
('ipsum amet lorem adipiscing'),
('ipsum consectetur amet adipiscing'),
('ipsum consectetur amet lorem'),
('ipsum consectetur adipiscing amet'),
('ipsum consectetur adipiscing lorem'),
('ipsum consectetur lorem amet'),
('ipsum consectetur lorem adipiscing'),
('ipsum adipiscing amet consectetur'),
('ipsum adipiscing amet lorem'),
('ipsum adipiscing consectetur amet'),
('ipsum adipiscing consectetur lorem'),
('ipsum adipiscing lorem amet'),
('ipsum adipiscing lorem consectetur');

INSERT INTO t (a) VALUES
('amet consectetur adipiscing'),
('amet consectetur lorem'),
('amet consectetur ipsum'),
('amet adipiscing consectetur'),
('amet adipiscing lorem'),
('amet adipiscing ipsum'),
('amet lorem consectetur'),
('amet lorem adipiscing'),
('amet lorem ipsum'),
('amet ipsum consectetur'),
('amet ipsum adipiscing'),
('amet ipsum lorem'),
('consectetur amet adipiscing'),
('consectetur amet lorem'),
('consectetur amet ipsum'),
('consectetur adipiscing amet'),
('consectetur adipiscing lorem'),
('consectetur adipiscing ipsum'),
('consectetur lorem amet'),
('consectetur lorem adipiscing'),
('consectetur lorem ipsum'),
('consectetur ipsum amet'),
('consectetur ipsum adipiscing'),
('consectetur ipsum lorem'),
('adipiscing amet consectetur'),
('adipiscing amet lorem'),
('adipiscing amet ipsum'),
('adipiscing consectetur amet'),
('adipiscing consectetur lorem'),
('adipiscing consectetur ipsum'),
('adipiscing lorem amet'),
('adipiscing lorem consectetur'),
('adipiscing lorem ipsum'),
('adipiscing ipsum amet'),
('adipiscing ipsum consectetur'),
('adipiscing ipsum lorem'),
('lorem amet consectetur'),
('lorem amet adipiscing'),
('lorem amet ipsum'),
('lorem consectetur amet'),
('lorem consectetur adipiscing'),
('lorem consectetur ipsum'),
('lorem adipiscing amet'),
('lorem adipiscing consectetur'),
('lorem adipiscing ipsum'),
('lorem ipsum amet'),
('lorem ipsum consectetur'),
('lorem ipsum adipiscing'),
('ipsum amet consectetur'),
('ipsum amet adipiscing'),
('ipsum amet lorem'),
('ipsum consectetur amet'),
('ipsum consectetur adipiscing'),
('ipsum consectetur lorem'),
('ipsum adipiscing amet'),
('ipsum adipiscing consectetur'),
('ipsum adipiscing lorem'),
('ipsum lorem amet'),
('ipsum lorem consectetur'),
('ipsum lorem adipiscing');

INSERT INTO t (a) VALUES
('amet consectetur'),
('amet adipiscing'),
('amet lorem'),
('amet ipsum'),
('consectetur amet'),
('consectetur adipiscing'),
('consectetur lorem'),
('consectetur ipsum'),
('adipiscing amet'),
('adipiscing consectetur'),
('adipiscing lorem'),
('adipiscing ipsum'),
('lorem amet'),
('lorem consectetur'),
('lorem adipiscing'),
('lorem ipsum'),
('ipsum amet'),
('ipsum consectetur'),
('ipsum adipiscing'),
('ipsum lorem');

INSERT INTO t (a) VALUES
('amet'),
('consectetur'),
('adipiscing'),
('lorem'),
('ipsum');

CALL expand_data(11);

SELECT COUNT(*) FROM t;

SET SESSION max_execution_time=30000;


SELECT * FROM t WHERE MATCH(a) AGAINST (+'"amet consectetur"' IN BOOLEAN MODE) ORDER BY id LIMIT 1;
SELECT COUNT(*) FROM t WHERE MATCH(a) AGAINST (+'"amet consectetur"' IN BOOLEAN MODE);
SELECT * FROM t WHERE MATCH(a) AGAINST ('"amet consectetur"' IN NATURAL LANGUAGE MODE) ORDER BY id LIMIT 1;
SELECT COUNT(*) FROM t WHERE MATCH(a) AGAINST ('"amet consectetur"' IN NATURAL LANGUAGE MODE);


DROP PROCEDURE expand_data;
DROP TABLE t;
--#
-- source: suite/innodb_fts/t/plugin.test:9
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	FULLTEXT (title) WITH PARSER simple_parser
	) ENGINE=MyISAM;
--#
-- source: suite/innodb_fts/t/plugin.test:20
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT,
	comment TEXT,
	FULLTEXT (title) WITH PARSER simple_parser
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/plugin.test:32
CREATE FULLTEXT INDEX ft_index ON articles(comment) WITH PARSER simple_parser;
--#
-- source: suite/innodb_fts/t/plugin.test:37
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT,
	FULLTEXT (title, body) WITH PARSER simple_parser
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/plugin.test:44
INSERT INTO articles (title, body) VALUES
  ('MySQL Tutorial','DBMS stands for MySQL DataBase ...'),
  ('How To Use MySQL Well','After you went through a ...'),
  ('Optimizing MySQL','In this tutorial we will show ...'),
  ('1001 MySQL Tricks','How to use full-text search engine'),
  ('Go MySQL Tricks','How to use full text search engine');
--#
-- source: suite/innodb_fts/t/plugin.test:138
SELECT COUNT(*) FROM articles;
--#
-- source: suite/innodb_fts/t/plugin.test:171
INSERT INTO articles (title, body) VALUES
  ('MySQL Tutorial','DBMS stands for MySQL DataBase ...');
--#
-- source: suite/innodb_fts/t/plugin.test:204
CREATE TABLE articles2 (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT,
	FULLTEXT (title, body) WITH PARSER simple_parser
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/plugin_1.test:24
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT,
	body1 TEXT,
	body2 TEXT,
	body3 TEXT,
	FULLTEXT (title, body) WITH PARSER simple_parser,
	FULLTEXT (title, body1) WITH PARSER simple_parser,
	FULLTEXT (body3)
	) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/plugin_1.test:36
INSERT INTO articles (title, body,body1,body2,body3) VALUES
  ('MySQL Tutorial','DBMS stands for MySQL DataBase ...','row1col4','row1col5','row1col5'),
  ('How To Use MySQL Well','After you went through a ...','row2col4','row2col5','row2col5'),
  ('Optimizing MySQL','In this tutorial we will show ...','row3col4','row3col5','row3col5 for'),
  ('1001 MySQL Tricks','How to use full-text search engine','row4col4','row4col5','row4col5'),
  ('Go MySQL Tricks','How to use full text search engine','row5col4 this','row5col5','row5col5');
--#
-- source: suite/innodb_fts/t/plugin_1.test:50
SELECT
  PLUGIN_NAME, PLUGIN_STATUS, PLUGIN_TYPE,
  PLUGIN_LIBRARY
FROM INFORMATION_SCHEMA.PLUGINS WHERE PLUGIN_NAME LIKE '%simple_parser%';
--#
-- source: suite/innodb_fts/t/plugin_1.test:56
INSERT INTO articles (title, body,body1,body2,body3) VALUES (NULL,NULL,NULL,NULL,NULL);
--#
-- source: suite/innodb_fts/t/plugin_1.test:106
INSERT INTO articles (title, body,body1,body2,body3) VALUES
  ('latest Tutorial','transactional properties tests ...','row6col4','row6col5','row6col5'),
  ('certification guide','all mysql exams tests ...','row7col4','row7col5','row7col5');
--#
-- source: suite/innodb_fts/t/plugin_1.test:124
SELECT * FROM articles WHERE id > 5;
--#
-- source: suite/innodb_fts/t/plugin_1.test:142
INSERT INTO articles (title, body,body1,body2,body3) VALUES
  ('latest Tutorial','transactional properties tests ...','row6col4','row6col5','row6col5');
--#
-- source: suite/innodb_fts/t/plugin_1.test:164
ALTER TABLE articles ADD COLUMN col_test VARCHAR(100) DEFAULT 'check add drop column';
--#
-- source: suite/innodb_fts/t/plugin_1.test:165
SELECT COUNT(*) FROM articles WHERE col_test = 'check add drop column';
--#
-- source: suite/innodb_fts/t/plugin_1.test:167
INSERT INTO articles (title, body,body1,body2,body3,col_test) VALUES
  ('value','value','value','value','value','value');
--#
-- source: suite/innodb_fts/t/plugin_1.test:174
ALTER TABLE articles DROP COLUMN col_test;
--#
-- source: suite/innodb_fts/t/plugin_1.test:195
id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT,
        FULLTEXT (b) WITH PARSER simple_parser
        ) CHARACTER SET = utf8mb3,ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/plugin_1.test:211
CREATE FULLTEXT INDEX idx on t1 (a,b) WITH PARSER simple_parser;
--#
-- source: suite/innodb_fts/t/plugin_1.test:236
SELECT @@innodb_ft_min_token_size,@@innodb_ft_max_token_size;
--#
-- source: suite/innodb_fts/t/plugin_1.test:291
SELECT * FROM t1 WHERE b IS NULL or a IS NULL;
--#
-- source: suite/innodb_fts/t/plugin_1.test:295
CREATE TABLE t1_join AS SELECT * FROM t1;
--#
-- source: suite/innodb_fts/t/plugin_1.test:296
CREATE FULLTEXT INDEX idx on t1_join (a,b) WITH PARSER simple_parser;
--#
-- source: suite/innodb_fts/t/plugin_1.test:303
DROP TABLE t1_join;
--#
-- source: suite/innodb_fts/t/plugin_1.test:310
a VARCHAR(200),
        FULLTEXT (a) WITH PARSER ngram
        )ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/plugin_debug.test:182
INSERT INTO articles (title, body) VALUES
  ('MySQL Tutorial','DBMS stands for MySQL DataBase ...'),
  ('MySQL Tutorial','DBMS stands for MySQL good one DataBase ...'),
  ('How To Use MySQL Well','After you went through a ...'),
  ('Optimizing MySQL','In this tutorial we will show ...'),
  ('1001 MySQL Tricks','How to use full-text search engine');
--#
-- source: suite/innodb_fts/t/plugin_debug.test:244
CREATE TABLE articles (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	body TEXT,
	FULLTEXT (title, body) WITH PARSER simple_parser
	) ENGINE=InnoDB DEFAULT CHARACTER SET gb2312 COLLATE gb2312_chinese_ci;
--#
-- source: suite/innodb_fts/t/proximity.test:15
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/proximity.test:25
INSERT INTO t1 (a,b) VALUES
        ('MySQL from Tutorial','DBMS stands for DataBase ...')  ,
        ('when To Use MySQL Well','After that you went through a ...'),
        ('where will Optimizing MySQL','what In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/proximity.test:123
CREATE TABLE t1 (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	a VARCHAR(200),
	b TEXT
	) CHARACTER SET = utf8mb3, ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/proximity.test:136
INSERT INTO t1 (a,b) VALUES
	('MySQL Tutorial','request docteam@oraclehelp.com ...')  ,
	('Trial version','query performace @1255 minute on 2.1Hz Memory 2GB...'),
	('when To Use MySQL Well','for free faq  mail@xyz.com ...');
--#
-- source: suite/innodb_fts/t/proximity.test:151
INSERT INTO t1 (a,b) VALUES   ('XYZ, long blob', repeat("a", 9000));
--#
-- source: suite/innodb_fts/t/proximity.test:153
INSERT IGNORE INTO t1 (a,b) VALUES   (repeat("b", 9000), 'XYZ, long blob');
--#
-- source: suite/innodb_fts/t/proximity.test:165
CREATE TABLE t1 (
	id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
	a TEXT,
	b TEXT,
	c TEXT
	) CHARACTER SET = utf8mb3, ROW_FORMAT=DYNAMIC, ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/proximity.test:172
INSERT INTO t1 (a,b,c) VALUES   (repeat("b", 19000), 'XYZ, long text', 'very long blob');
--#
-- source: suite/innodb_fts/t/proximity.test:173
INSERT INTO t1 (a,b,c) VALUES   (repeat("b", 19000), 'XYZ, very little long blob very much blob', 'very long blob');
--#
-- source: suite/innodb_fts/t/proximity.test:177
CREATE FULLTEXT INDEX idx on t1 (a,b,c);
--#
-- source: suite/innodb_fts/t/proximity.test:179
INSERT INTO t1 (a,b,c) VALUES   (repeat("x", 19000), 'new, long text', 'very new blob');
--#
-- source: suite/innodb_fts/t/proximity.test:180
INSERT INTO t1 (a,b,c) VALUES   ('interesting, long text', repeat("x", 19000), 'very very good new blob');
--#
-- source: suite/innodb_fts/t/proximity.test:220
INSERT INTO t1 (a,b) VALUES
	('MySQL from Tutorial','DBMS stands for    + DataBase ...');
--#
-- source: suite/innodb_fts/t/result_cache_limit.test:18
INSERT INTO t1 (a,b) VALUES
        ('MySQL from Tutorial','DBMS stands for DataBase ...')  ,
        ('when To Use MySQL Well','After that you went through a ...'),
        ('where will Optimizing MySQL','what In this tutorial we will show ...'),
        ('MySQL from Tutorial','DBMS stands for DataBase ...')  ,
        ('when To Use MySQL Well','After that you went through a ...'),
        ('where will Optimizing MySQL','what In this tutorial we will show ...'),
        ('MySQL from Tutorial','DBMS stands for DataBase ...')  ,
        ('when To Use MySQL Well','After that you went through a ...'),
        ('where will Optimizing MySQL','what In this tutorial we will show ...');
--#
-- source: suite/innodb_fts/t/savepoint.test:5
CREATE TABLE articles (
	id INT UNSIGNED NOT NULL PRIMARY KEY,
	title VARCHAR(200),
	FULLTEXT (title)
	) ENGINE= InnoDB;
--#
-- source: suite/innodb_fts/t/savepoint.test:15
INSERT INTO articles(id, title) VALUES(1, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:19
INSERT INTO articles(id, title) VALUES(2, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:23
INSERT INTO articles(id, title) VALUES(3, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:27
INSERT INTO articles(id, title) VALUES(4, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:31
INSERT INTO articles(id, title) VALUES(5, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:52
SAVEPOINT sp2;
--#
-- source: suite/innodb_fts/t/savepoint.test:56
ROLLBACK TO SAVEPOINT sp2;
--#
-- source: suite/innodb_fts/t/savepoint.test:58
INSERT INTO articles(id, title) VALUES(6, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:62
INSERT INTO articles(id, title) VALUES(7, 'mysql');
--#
-- source: suite/innodb_fts/t/savepoint.test:138
RELEASE SAVEPOINT sp1;
--#
-- source: suite/innodb_fts/t/savepoint.test:169
RELEASE SAVEPOINT sp2;
--#
-- source: suite/innodb_fts/t/search_after_crash_no_binlog.test:3
create table opening_lines (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       opening_line TEXT(500),
       author VARCHAR(200),
       title VARCHAR(200),
       FULLTEXT idx (opening_line)
       ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/search_after_crash_no_binlog.test:11
insert into opening_lines(opening_line,author,title) VALUES
       ('A screaming comes across the sky.','Thomas Pynchon','Gravity\'s Rainbow');
--#
-- source: suite/innodb_fts/t/search_after_crash_no_binlog.test:18
delete from opening_lines;
--#
-- source: suite/innodb_fts/t/search_after_crash_no_binlog.test:24
select * from opening_lines;
--#
-- source: suite/innodb_fts/t/search_after_crash_no_binlog.test:28
drop table opening_lines;
--#
-- source: suite/innodb_fts/t/stopword.test:7
select * from information_schema.innodb_ft_default_stopword;
--#
-- source: suite/innodb_fts/t/stopword.test:36
select @@innodb_ft_user_stopword_table;
--#
-- source: suite/innodb_fts/t/stopword.test:44
create table user_stopword(value varchar(30)) engine = innodb;
--#
-- source: suite/innodb_fts/t/stopword.test:49
drop index title on articles;
--#
-- source: suite/innodb_fts/t/stopword.test:51
create fulltext index idx on articles(title, body);
--#
-- source: suite/innodb_fts/t/stopword.test:60
CREATE TABLE articles_2 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT,
        FULLTEXT (title,body)
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/stopword.test:67
INSERT INTO articles_2 (title, body)
        VALUES ('test for stopwords','this is it...');
--#
-- source: suite/innodb_fts/t/stopword.test:76
insert into user_stopword values("this");
--#
-- source: suite/innodb_fts/t/stopword.test:79
CREATE TABLE articles_3 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT,
        FULLTEXT (title,body)
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/stopword.test:86
INSERT INTO articles_3 (title, body)
        VALUES ('test for stopwords','this is it...');
--#
-- source: suite/innodb_fts/t/stopword.test:94
create table user_stopword_session(value varchar(30)) engine = innodb;
--#
-- source: suite/innodb_fts/t/stopword.test:96
insert into user_stopword_session values("session");
--#
-- source: suite/innodb_fts/t/stopword.test:100
CREATE TABLE articles_4 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT,
        FULLTEXT (title,body)
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/stopword.test:107
INSERT INTO articles_4 (title, body)
        VALUES ('test for session stopwords','this should also be excluded...');
--#
-- source: suite/innodb_fts/t/stopword.test:119
CREATE TABLE articles_5 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT,
        FULLTEXT (title,body)
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/stopword.test:126
INSERT INTO articles_5 (title, body)
        VALUES ('test for session stopwords','this should also be excluded...');
--#
-- source: suite/innodb_fts/t/stopword.test:135
drop table articles_2;
--#
-- source: suite/innodb_fts/t/stopword.test:136
drop table articles_3;
--#
-- source: suite/innodb_fts/t/stopword.test:137
drop table articles_4;
--#
-- source: suite/innodb_fts/t/stopword.test:138
drop table articles_5;
--#
-- source: suite/innodb_fts/t/stopword.test:139
drop table user_stopword;
--#
-- source: suite/innodb_fts/t/stopword.test:140
drop table user_stopword_session;
--#
-- source: suite/innodb_fts/t/stopword.test:158
CREATE TABLE articles (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        body TEXT,
        FULLTEXT `idx` (title,body)
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/stopword.test:168
INSERT INTO articles (title,body) VALUES
        ('MySQL from Tutorial','DBMS stands for DataBase ...')  ,
        ('when To Use MySQL Well','After that you went through a ...'),
        ('where will Optimizing MySQL','In what tutorial we will show ...'),
        ('1001 MySQL Tricks','1. Never run mysqld as root. 2. ...'),
        ('MySQL vs. YourSQL','In the following database comparison ...'),
        ('MySQL Security','When configured properly, MySQL ...');
--#
-- source: suite/innodb_fts/t/stopword.test:192
INSERT INTO articles(title,body) values ('the record will' , 'not index the , will words');
--#
-- source: suite/innodb_fts/t/stopword.test:199
UPDATE articles SET title = "update the record" , body = 'to see will is indexed or not'
WHERE id = 7;
--#
-- source: suite/innodb_fts/t/stopword.test:205
SELECT * FROM articles WHERE id = 7;
--#
-- source: suite/innodb_fts/t/stopword.test:206
DELETE FROM articles WHERE id = 7;
--#
-- source: suite/innodb_fts/t/stopword.test:237
UPDATE articles SET title = "update the record" , body = 'to see will is indexed or not' 
WHERE id = 8;
--#
-- source: suite/innodb_fts/t/stopword.test:241
SELECT * FROM articles WHERE id = 8;
--#
-- source: suite/innodb_fts/t/stopword.test:245
DELETE FROM articles WHERE id = 8;
--#
-- source: suite/innodb_fts/t/stopword.test:279
SELECT COUNT(*),max(id) FROM articles;
--#
-- source: suite/innodb_fts/t/stopword.test:287
SELECT * FROM articles WHERE id = 9;
--#
-- source: suite/innodb_fts/t/stopword.test:329
create table server_stopword(value varchar(30)) engine = innodb;
--#
-- source: suite/innodb_fts/t/stopword.test:333
insert into user_stopword values("this"),("will"),("the");
--#
-- source: suite/innodb_fts/t/stopword.test:342
insert into server_stopword values("what"),("where");
--#
-- source: suite/innodb_fts/t/stopword.test:348
DELETE FROM user_stopword;
--#
-- source: suite/innodb_fts/t/stopword.test:394
DROP TABLE articles,user_stopword,server_stopword;
--#
-- source: suite/innodb_fts/t/stopword.test:431
insert into user_stopword values("mysqld"),("DBMS");
--#
-- source: suite/innodb_fts/t/stopword.test:453
insert into server_stopword values("root"),("properly");
--#
-- source: suite/innodb_fts/t/stopword.test:480
DELETE FROM server_stopword;
--#
-- source: suite/innodb_fts/t/stopword.test:612
insert into user_stopword_1 values("when");
--#
-- source: suite/innodb_fts/t/stopword.test:635
insert into server_stopword values("when"),("the");
--#
-- source: suite/innodb_fts/t/stopword.test:654
insert into server_stopword values("where"),("will");
--#
-- source: suite/innodb_fts/t/stopword.test:666
DROP TABLE articles,user_stopword,user_stopword_1,server_stopword;
--#
-- source: suite/innodb_fts/t/subexpr.test:7
CREATE TABLE t1 (
    f1 INT NOT NULL AUTO_INCREMENT,
    f2 TEXT NOT NULL,
    PRIMARY KEY (f1),
    FULLTEXT (f2)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
--#
-- source: suite/innodb_fts/t/subexpr.test:14
INSERT INTO t1 (f2) VALUES
('Pumpkin soup with cheese bread'),
('Yellow chicken curry'),
('Fresh green vegetables with garlic');
--#
-- source: suite/innodb_fts/t/subexpr.test:31
INSERT INTO t1 (f2) VALUES
('This row contains only souffle'),
('This row contains only tart'),
('This row contains only pumpkin'),
('This row contains only cheese'),
('This row contains pumpkin and souffle'),
('This row contains pumpkin and tart'),
('This row contains pumpkin and cheese'),
('This row contains both souffle and tart'),
('This row contains both souffle and cheese'),
('This row contains both tart and cheese'),
('This row contains all three souffle, pumpkin and  tart'),
('This row contains all four cheese, souffle, pumpkin and  tart');
--#
-- source: suite/innodb_fts/t/sync.test:14
CREATE TABLE t1 (
        FTS_DOC_ID BIGINT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200),
        FULLTEXT(title)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/sync.test:20
INSERT INTO t1(title) VALUES('mysql');
--#
-- source: suite/innodb_fts/t/sync.test:21
INSERT INTO t1(title) VALUES('database');
--#
-- source: suite/innodb_fts/t/sync.test:83
INSERT INTO t1(title) VALUES('mysql database');
--#
-- source: suite/innodb_fts/t/sync.test:107
CREATE TABLE t1 (
	id    INT,
        title VARCHAR(200),
        FULLTEXT(title)
) ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/sync.test:113
INSERT INTO t1(id, title) VALUES(1, 'database');
--#
-- source: suite/innodb_fts/t/sync.test:120
INSERT INTO t1(id, title) VALUES(2, 'mysql');
--#
-- source: suite/innodb_fts/t/sync.test:129
INSERT INTO t1(id, title) VALUES(3, 'mysql');
--#
-- source: suite/innodb_fts/t/sync.test:138
CREATE TABLE t1(
        id INT AUTO_INCREMENT,
        title VARCHAR(100),
        FULLTEXT(title),
        PRIMARY KEY(id)) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/sync.test:155
INSERT INTO t1(title) VALUES('good');
--#
-- source: suite/innodb_fts/t/sync.test:191
CREATE TEMPORARY TABLE observed_fts_index AS
SELECT * FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_CACHE;
--#
-- source: suite/innodb_fts/t/sync.test:193
INSERT INTO observed_fts_index
SELECT * FROM INFORMATION_SCHEMA.INNODB_FT_INDEX_TABLE;
--#
-- source: suite/innodb_fts/t/sync.test:195
SELECT DISTINCT * FROM observed_fts_index
ORDER BY WORD, FIRST_DOC_ID, LAST_DOC_ID, DOC_COUNT, DOC_ID, POSITION;
--#
-- source: suite/innodb_fts/t/sync_block.test:65
SELECT sql_text FROM mysql.slow_log WHERE query_time >= '00:00:02' AND sql_text LIKE 'INSERT%';
--#
-- source: suite/innodb_fts/t/sync_block.test:110
SELECT sql_text FROM mysql.slow_log WHERE query_time >= '00:00:02';
--#
-- source: suite/innodb_fts/t/tablespace.test:2
CREATE TABLE articles (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       title VARCHAR(200),
       body TEXT,
       FULLTEXT (title, body)
) ENGINE=InnoDB tablespace innodb_system;
--#
-- source: suite/innodb_fts/t/tablespace.test:28
CREATE TABLE articles (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       title VARCHAR(200),
       body TEXT,
       FULLTEXT (title, body)
) ENGINE=InnoDB tablespace s_def;
--#
-- source: suite/innodb_fts/t/tablespace.test:54
CREATE TABLE articles (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       title VARCHAR(200),
       body TEXT,
       FULLTEXT (title, body)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/tablespace_location.test:115
CREATE TEMPORARY TABLE t1 (a VARCHAR(200), b TEXT, FULLTEXT(a,b))
TABLESPACE=innodb_temporary ROW_FORMAT=compact;
--#
-- source: suite/innodb_fts/t/tablespace_location.test:151
CREATE TABLE t1 (a VARCHAR(200), b TEXT, FULLTEXT (a,b)) TABLESPACE=s_def;
--#
-- source: suite/innodb_fts/t/tablespace_location.test:159
CREATE TABLE t1 (
        id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        title VARCHAR(200)
        ) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/transaction.test:19
id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) ENGINE = InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb_fts/t/transaction.test:37
INSERT INTO t1 (a,b) VALUES
        ('MySQL Tutorial','request docteam for oraclehelp.');
--#
-- source: suite/innodb_fts/t/transaction.test:136
INSERT INTO t1 (a,b) VALUES
        ('Trial version','query performace 1255 minute on 2.1Hz Memory 2GB...')  ,
        ('when To Use MySQL Well','for free faq  mail@xyz.com ...');
--#
-- source: suite/innodb_fts/t/transaction.test:312
UPDATE t1 SET a = 'when To Use MySQL Well' , b = 'for free faq mail xyz.com ...' WHERE b like '%query performace%';
--#
-- source: suite/innodb_fts/t/transaction.test:348
id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
        a VARCHAR(200),
        b TEXT
        ) CHARACTER SET = utf8mb3,ENGINE = InnoDB;
--#
-- source: suite/innodb_fts/t/transaction.test:489
SELECT * FROM t1 WHERE a IS NULL AND b IS NULL;
--#
-- source: suite/innodb_fts/t/transaction.test:542
SELECT * FROM t1 WHERE b LIKE '%query performace%';
--#
-- source: suite/innodb_fts/t/truncate.test:5
CREATE TABLE articles (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       title VARCHAR(200),
       body TEXT,
       FULLTEXT fidx(title, body)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/truncate.test:100
CREATE TABLE articles (
       title VARCHAR(200),
       body TEXT,
       FULLTEXT fidx(title, body)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/truncate.test:145
CREATE TABLE articles (
       title VARCHAR(200),
       body TEXT
) ENGINE=InnoDB;
--#
-- source: suite/innodb_fts/t/zip.test:4
CREATE TABLE articles (
       id INT UNSIGNED AUTO_INCREMENT NOT NULL PRIMARY KEY,
       title VARCHAR(200),
       body TEXT,
       FULLTEXT (title, body)
) ENGINE=InnoDB ROW_FORMAT=compressed KEY_BLOCK_SIZE=2;
--#
-- source: suite/innodb_gis/t/0.test:9
create table t1 (g geometry not null SRID 0, spatial gk(g)) engine=innodb;
--#
-- source: suite/innodb_gis/t/0.test:14
create table t1 (c1 int, c2 geometry not null SRID 0, spatial index (c2))engine=innodb;
--#
-- source: suite/innodb_gis/t/0.test:20
insert into t1 values(1, Point(1,1));
--#
-- source: suite/innodb_gis/t/0.test:27
select count(*) from t1 where ST_Within(t1.c2, @g1);
--#
-- source: suite/innodb_gis/t/1.test:172
SELECT ST_SRID(ST_GeomFromText('LineString(1 1,2 2)',0));
--#
-- source: suite/innodb_gis/t/1.test:173
explain SELECT ST_SRID(ST_GeomFromText('LineString(1 1,2 2)',0));
--#
-- source: suite/innodb_gis/t/1.test:193
create table t1(a geometry not null);
--#
-- source: suite/innodb_gis/t/1.test:207
CREATE TABLE t1 (Coordinates POINT NOT NULL);
--#
-- source: suite/innodb_gis/t/1.test:297
create table t1 select ST_GeomFromWKB(ST_AsWKB(POINT(1,3)));
--#
-- source: suite/innodb_gis/t/1.test:303
CREATE TABLE `t1` (`object_id` bigint(20) unsigned NOT NULL default '0', `geo`
geometry NOT NULL) ENGINE=InnoDB ;
--#
-- source: suite/innodb_gis/t/1.test:402
create table t1 (a TEXT, b GEOMETRY NOT NULL);
--#
-- source: suite/innodb_gis/t/1.test:418
select
  ST_geometryfromtext(b) IS NULL, ST_geometryfromwkb(ST_AsWKB(b)) IS NULL, ST_astext(b) IS NULL, 
  ST_aswkb(b) IS NULL, ST_geometrytype(b) IS NULL, ST_centroid(b) IS NULL,
  ST_envelope(b) IS NULL, ST_startpoint(b) IS NULL, ST_endpoint(b) IS NULL,
  ST_exteriorring(b) IS NULL, ST_pointn(b, 1) IS NULL, ST_geometryn(b, 1) IS NULL,
  ST_interiorringn(b, 1) IS NULL, multipoint(b) IS NULL, ST_isempty(b) IS NULL,
  ST_issimple(b) IS NULL, ST_isclosed(b) IS NULL, ST_dimension(b) IS NULL,
  ST_numgeometries(b) IS NULL, ST_numinteriorrings(b) IS NULL, ST_numpoints(b) IS NULL,
  ST_area(b) IS NULL, ST_length(b) IS NULL, ST_srid(b) IS NULL, ST_x(b) IS NULL, 
  ST_y(b) IS NULL
from t1;
--#
-- source: suite/innodb_gis/t/1.test:458
INSERT IGNORE INTO `t1` VALUES ('','0000-00-00');
--#
-- source: suite/innodb_gis/t/1.test:467
CREATE TABLE t1 (
  geomdata polygon NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin2 DELAY_KEY_WRITE=1 ROW_FORMAT=FIXED;
--#
-- source: suite/innodb_gis/t/1.test:471
CREATE TABLE t2 (
  geomdata polygon NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin2 DELAY_KEY_WRITE=1 ROW_FORMAT=FIXED;
--#
-- source: suite/innodb_gis/t/1.test:496
create table t1(col1 geometry default null,col15 geometrycollection not
null)engine=InnoDB;
--#
-- source: suite/innodb_gis/t/1.test:642
create table t1(f1 geometry, f2 polygon, f3 linestring);
--#
-- source: suite/innodb_gis/t/1.test:644
insert into t1 (f2,f3) values (ST_GeomFromText('POLYGON((10 10,20 10,20 20,10 20,10 10))'), ST_GeomFromText('LINESTRING(0 0,1 1,2 2)'));
--#
-- source: suite/innodb_gis/t/1.test:677
create table `t1` (`col002` point)engine=InnoDB;
--#
-- source: suite/innodb_gis/t/1.test:688
INSERT INTO t1 VALUES 
  (0,
   ST_GEOMFROMTEXT(
    'multipolygon(((1 2,3 4,5 6,7 8,9 8,1 2,1 2),(7 6,5 4,3 2,1 2,3 4,7 6)))'));
--#
-- source: suite/innodb_gis/t/1.test:694
SELECT 1 FROM t1 WHERE a <> (SELECT ST_GEOMETRYCOLLECTIONFROMWKB(ST_AsWKB(b)) FROM t1);
--#
-- source: suite/innodb_gis/t/1.test:776
create table t1(a polygon NOT NULL)engine=InnoDB;
--#
-- source: suite/innodb_gis/t/1.test:789
create table t1(a char(32) not null) engine=InnoDB;
--#
-- source: suite/innodb_gis/t/1.test:791
create index i on t1 (a(5));
--#
-- source: suite/innodb_gis/t/1.test:805
CREATE UNIQUE INDEX i on t0 (a(10));
--#
-- source: suite/innodb_gis/t/1.test:809
CREATE TABLE t1(
  col0 BINARY NOT NULL,
  col2 TIMESTAMP,
  INDEX i1 (col0)
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/1.test:816
CREATE TABLE t2 (
  col0 BINARY NOT NULL,
  col2 TIMESTAMP
) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/1.test:822
CREATE INDEX idx0 ON t1(col0);
--#
-- source: suite/innodb_gis/t/1.test:827
CREATE TABLE t3 (
  col0 INTEGER NOT NULL,
  col1 POINT,
  col2 POINT
);
--#
-- source: suite/innodb_gis/t/1.test:838
CREATE TABLE t4 (
  col0 INTEGER NOT NULL,
  col1 POINT,
  col2 LINESTRING,
  INDEX i1 (col1(5), col2(5))
);
--#
-- source: suite/innodb_gis/t/1.test:846
DROP TABLE IF EXISTS t0, t1, t2, t3,t4;
--#
-- source: suite/innodb_gis/t/1.test:871
CREATE TABLE g1
(a geometry NOT NULL) engine=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:24
CREATE TABLE tab(c1 int NOT NULL PRIMARY KEY,c2 POINT NOT NULL SRID 0,
c3 LINESTRING NOT NULL SRID 0,c4 POLYGON NOT NULL SRID 0,c5 GEOMETRY NOT NULL SRID 0)
ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:28
CREATE TABLE tab1(c1 int NOT NULL PRIMARY KEY,c2 MULTIPOINT NOT NULL SRID 0,
c3 MULTILINESTRING NOT NULL SRID 0,c4 MULTIPOLYGON NOT NULL SRID 0,c5 GEOMETRY NOT NULL SRID 0)
ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:32
INSERT INTO tab1 SELECT * FROM tab;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:34
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(1,ST_GeomFromText('POINT(10 10)'),ST_GeomFromText('LINESTRING(5 5,20 20,30 30)'),
ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'),
ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:40
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(2,ST_GeomFromText('POINT(20 20)'),ST_GeomFromText('LINESTRING(20 20,30 30,40 40)'),
ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'),
ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:45
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(3,ST_GeomFromText('POINT(4 4)'),ST_GeomFromText('LINESTRING(130 130,140 140,150 150)'),
ST_GeomFromText('POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))'),
ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:50
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(4,ST_GeomFromText('POINT(50 50)'),ST_GeomFromText('LINESTRING(200 200,300 300,400 400)'),
ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))'),
ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:55
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(5,ST_GeomFromText('POINT(3 3)'),ST_GeomFromText('LINESTRING(400 400,500 500,600 700)'),
ST_GeomFromText('POLYGON((1010 1010,1020 1020,1030 1030,1040 1030,1020 1010,1010 1010))'),
ST_GeomFromText('POLYGON((1010 1010,1020 1020,1030 1030,1040 1030,1020 1010,1010 1010))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:60
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(6,ST_GeomFromText('POINT(3 3)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((2010 2010,2020 2020,2030 2030,2040 2030,2020 2010,2010 2010))'),
ST_GeomFromText('POLYGON((2010 2010,2020 2020,2030 2030,2040 2030,2020 2010,2010 2010))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:65
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(7,ST_GeomFromText('POINT(60 70)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:70
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(8,ST_GeomFromText('POINT(0 0)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:76
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(9,ST_GeomFromText('POINT(120 120)'),ST_GeomFromText('LINESTRING(100 100,110 110,120 120)'),
ST_GeomFromText('POLYGON((4010 4010,4020 4020,4030 4030,4040 4030,4020 4010,4010 4010))'),
ST_GeomFromText('POLYGON((4010 4010,4020 4020,4030 4030,4040 4030,4020 4010,4010 4010))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:82
INSERT INTO tab(c1,c2,c3,c4,c5)
VALUES(10,ST_GeomFromText('POINT(160 160)'),ST_GeomFromText('LINESTRING(140 140,150 150,160 160)'),
ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))'),
ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))'));
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:91
ALTER TABLE tab ADD SPATIAL KEY idx3(c3 DESC);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:94
ALTER TABLE tab ADD SPATIAL KEY idx3(c3 ASC);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:109
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:111
UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)')
WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:116
DELETE FROM tab WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:125
UPDATE tab SET C2 = ST_GeomFromText('POINT(100 100)')
WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:133
SELECT c1,ST_AsText(c2),ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:135
UPDATE tab SET C2 = ST_GeomFromText('POINT(200 200)')
WHERE MBRWithin(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:138
SELECT c1,ST_AsText(c2),ST_AsText(c4) FROM tab WHERE MBRWithin(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:140
DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:173
ALTER TABLE tab ADD SPATIAL INDEX idx6(c2) USING BTREE;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:176
ALTER TABLE tab ADD SPATIAL INDEX idx6(c2) USING HASH;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:196
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:199
UPDATE tab SET C2 = ST_GeomFromText('POINT(1000 1000)')
WHERE ST_Crosses(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:206
DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:236
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:238
UPDATE tab SET C2 = ST_GeomFromText('POINT(2000 2000)')
WHERE MBREquals(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:243
DELETE FROM tab WHERE MBREquals(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:254
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:256
UPDATE tab SET C2 = ST_GeomFromText('POINT(3000 3000)') 
WHERE ST_Touches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:261
DELETE FROM tab WHERE ST_Touches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:276
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:290
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab ORDER BY c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:294
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) order by c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:296
UPDATE tab SET c2 = ST_GeomFromText('POINT(4000 4000)')
WHERE MBRIntersects(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:300
UPDATE tab SET c4 = ST_GeomFromText('POINT(4000 4000)')
WHERE MBRIntersects(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:303
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:305
DELETE FROM tab WHERE MBRIntersects(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:307
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:309
INSERT INTO tab SELECT * FROM tab1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:315
CREATE TEMPORARY TABLE temp_tab AS SELECT * FROM tab where c1 = c2;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:317
INSERT INTO temp_tab SELECT * FROM tab;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:319
CREATE SPATIAL INDEX idx2 ON temp_tab(c2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:321
CREATE SPATIAL INDEX idx3 ON temp_tab(c3);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:323
CREATE SPATIAL INDEX idx4 ON temp_tab(c4);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:325
CREATE SPATIAL INDEX idx5 ON temp_tab(c5);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:331
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM temp_tab WHERE MBRContains(temp_tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:334
UPDATE temp_tab SET C2 = ST_GeomFromText('POINT(1000 1000)')
WHERE MBRContains(temp_tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:337
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM temp_tab WHERE MBRContains(temp_tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:340
DELETE FROM temp_tab WHERE MBRContains(temp_tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:351
DELETE FROM tab;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:356
CREATE SPATIAL INDEX idx2 ON tab(c2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:392
DROP TABLE tab,tab1,temp_tab;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:474
ALTER TABLE tab add COLUMN c7 POINT NOT NULL;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:492
UPDATE tab SET C2 = ST_GeomFromText('POINT(1000 1000)') 
WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:495
SELECT c1,ST_Astext(c2),ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:517
SELECT c1,ST_Astext(c2),ST_AsText(c3),ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) 
AND MBREquals(tab.c3,@g2) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:520
UPDATE tab SET C2 = ST_GeomFromText('POINT(2000 2000)')
WHERE MBREquals(tab.c4, @g1) AND MBREquals(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:526
DELETE FROM tab WHERE MBREquals(tab.c4, @g1) AND MBREquals(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:556
SELECT c1,ST_Astext(c2),ST_AsText(c3),ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) 
AND ST_Touches(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:560
UPDATE tab SET C2 = ST_GeomFromText('POINT(2000 2000)')
WHERE ST_Touches(tab.c4, @g1) AND ST_Touches(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:564
DELETE FROM tab WHERE ST_Touches(tab.c4, @g1) AND ST_Touches(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:571
SELECT c1,ST_Astext(c2),ST_AsText(c3),ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1)
OR ST_Touches(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:575
UPDATE tab SET C2 = ST_GeomFromText('POINT(2000 2000)')
WHERE ST_Touches(tab.c4, @g1) OR ST_Touches(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:583
DELETE FROM tab WHERE ST_Touches(tab.c4, @g1) OR ST_Touches(tab.c3,@g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:606
SELECT c1,ST_AsText(c2),ST_AsText(c3),ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) AND MBRWithin(tab.c3, @g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:609
UPDATE tab SET c2 = ST_GeomFromText('POINT(2000 2000)'),
           c3=ST_GeomFromText('POINT(2000 2000)')
WHERE MBRWithin(tab.c4, @g1) AND MBRWithin(tab.c3, @g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:617
SELECT c1,ST_AsText(c2),ST_AsText(c3),ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c2, @g1) AND MBRWithin(tab.c3, @g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:619
DELETE FROM tab WHERE MBRWithin(tab.c2, @g1) AND MBRWithin(tab.c3, @g2);
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:627
CREATE TABLE parent (id POINT SRID 0 NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:629
CREATE TABLE child (id GEOMETRY NOT NULL, parent_id POINT NOT NULL SRID 0) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:654
DROP table child,parent;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:657
CREATE TABLE parent (id GEOMETRY SRID 0 NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:659
CREATE TABLE child (id GEOMETRY NOT NULL, parent_id GEOMETRY NOT NULL SRID 0) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:683
create table t1 (c1 int) engine=innodb;
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:706
update t1 set b = st_geomfromtext('point(0 0)');
--#
-- source: suite/innodb_gis/t/alter_spatial_index.test:758
CREATE TABLE t1(p point NOT NULL SRID 0) ENGINE=innodb;
--#
-- source: suite/innodb_gis/t/alter_table_rebuild_missing_record.test:33
CREATE TABLE t1 (id int AUTO_INCREMENT NOT NULL, srid POINT NOT NULL SRID 0,
  PRIMARY KEY(id), SPATIAL INDEX spi(srid)) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/alter_table_rebuild_missing_record.test:176
DELETE FROM t1 WHERE id > 1;
--#
-- source: suite/innodb_gis/t/big_records.test:4
CREATE TABLE t1 (
  a VARCHAR(255) NOT NULL,
  b VARCHAR(255) NOT NULL,
  c VARCHAR(255) NOT NULL,
  d VARCHAR(175) NOT NULL,
  g GEOMETRY NOT NULL SRID 4326,
  PRIMARY KEY (a, b, c, d),
  SPATIAL KEY idx_g (g)
) ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=2 CHARSET=latin1;
--#
-- source: suite/innodb_gis/t/big_records.test:15
INSERT INTO t1 (a,b,c,d,g)
  VALUES ('a', 'b', 'c', 'd', ST_GeomFromText('POINT(0 0)', 4326));
--#
-- source: suite/innodb_gis/t/big_records.test:20
INSERT INTO t1 (a,b,c,d,g) VALUES (
  REPEAT('a',255),
  REPEAT('b',255),
  REPEAT('c',255),
  REPEAT('d',175),
  ST_GeomFromText('POINT(1 1)', 4326)
);
--#
-- source: suite/innodb_gis/t/big_records.test:29
CREATE TABLE nums(id INT PRIMARY KEY);
--#
-- source: suite/innodb_gis/t/big_records.test:30
INSERT INTO nums VALUES (1);
--#
-- source: suite/innodb_gis/t/big_records.test:34
INSERT INTO nums SELECT id + (SELECT MAX(id) FROM nums) FROM nums;
--#
-- source: suite/innodb_gis/t/big_records.test:38
INSERT INTO t1 (a,b,c,d,g)
  SELECT REPEAT(id,50), REPEAT('b',255), REPEAT('c',255), 'd2', ST_GeomFromText(
    CONCAT('POINT(', MOD(id,90), ' -122.4194)'),
    4326
  ) FROM nums;
--#
-- source: suite/innodb_gis/t/big_records.test:44
DROP TABLE nums;
--#
-- source: suite/innodb_gis/t/big_records.test:47
SELECT a,b,c,d,ST_AsText(g) FROM t1 WHERE g=ST_GeomFromText('POINT(40 -122.4194)', 4326);
--#
-- source: suite/innodb_gis/t/big_records.test:51
DELETE FROM t1 WHERE g=ST_GeomFromText('POINT(40 -122.4194)', 4326);
--#
-- source: suite/innodb_gis/t/bug16236208.test:8
DROP TABLE IF EXISTS linestring;
--#
-- source: suite/innodb_gis/t/bug16236208.test:11
CREATE TABLE linestring (pk INTEGER NOT NULL PRIMARY KEY, linestring_key
GEOMETRY NOT NULL, linestring_nokey GEOMETRY NOT NULL) ENGINE=InnoDB ;
--#
-- source: suite/innodb_gis/t/bug16236208.test:14
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (1,
ST_GeomFromText('POINT(10 10) '), ST_GeomFromText('POINT(10 10) '));
--#
-- source: suite/innodb_gis/t/bug16236208.test:17
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (2,
ST_GeomFromText('LINESTRING(10 10,20 20,30 30)'), ST_GeomFromText('LINESTRING(10
10,20 20,30 30)'));
--#
-- source: suite/innodb_gis/t/bug16236208.test:21
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (3,
ST_GeomFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10
10))'), ST_GeomFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40
40,10 10))'));
--#
-- source: suite/innodb_gis/t/bug16236208.test:26
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (4,
ST_GeomFromText('MULTIPOINT(0 0,5 5,10 10,20 20) '), ST_GeomFromText('MULTIPOINT(0
0,5 5,10 10,20 20) '));
--#
-- source: suite/innodb_gis/t/bug16236208.test:30
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (5,
ST_GeomFromText('MULTILINESTRING((1 1,2 2,3 3),(10 10,20 20,30 30))'),
ST_GeomFromText('MULTILINESTRING((1 1,2 2,3 3),(10 10,20 20,30 30))'));
--#
-- source: suite/innodb_gis/t/bug16236208.test:34
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (6,
ST_GeomFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73
9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))'),
ST_GeomFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73
9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))'));
--#
-- source: suite/innodb_gis/t/bug16236208.test:40
INSERT INTO linestring (pk, linestring_key, linestring_nokey) VALUES (7,
ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))'),
ST_GeomFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))'));
--#
-- source: suite/innodb_gis/t/bug16236208.test:45
CREATE INDEX linestring_index ON linestring(linestring_nokey(5));
--#
-- source: suite/innodb_gis/t/bug16236208.test:51
SELECT ST_AsText(linestring_nokey) FROM linestring FORCE KEY (
linestring_key ) WHERE ST_CONTAINS( ST_GeomFromText('POLYGON( ( 3923 2815 , 4246
2122 , 4028 2971 , 4017 3019 , 3923 2815 ) )') , linestring_key ) AND
ST_WITHIN( ST_GeomFromText('POLYGON( ( 4135 3009 , 4914 3087 , 4236 3194 , 4091
3036 , 4022 3004 , 4087 3004 , 3853 2825 , 3490 3118 , 3784 3141 , 4052 3072
, 4205 2787 , 4024 2951 , 4076 3036 , 4041 3053 , 3789 3401 , 4080 3100 ,
4169 2867 , 4056 3029 , 4715 3943 , 4052 3098 , 4035 3080 , 4013 3077 , 4218
2915 , 3789 2980 , 4058 3046 , 4042 3043 , 4135 3009 ) )') , linestring_nokey
) AND ST_CONTAINS( ST_GeomFromText('POLYGON( ( 4082 2842 , 3678 3647 , 3420 3068
, 4018 3030 , 4082 2842 ) )') , linestring_key ) OR ST_INTERSECTS(
ST_GeomFromText('MULTILINESTRING( ( 4147 2871 , 4072 3042 , 4081 3099 , 3796
3021 , 4007 3463 ) , ( 4042 2808 , 4109 2816 , 3730 3673 ) )') ,
linestring_key ) AND ST_Length( linestring_nokey ) > 1;
--#
-- source: suite/innodb_gis/t/bug16236208.test:65
DROP TABLE linestring;
--#
-- source: suite/innodb_gis/t/bug16266012.test:8
SELECT ST_WITHIN( ST_LINESTRINGFROMTEXT('  LINESTRING( 5 9 , 3 4 , 4 1 , 4
4 , 4 9 ) ') , ST_SYMDIFFERENCE( ST_UNION( ST_ENVELOPE( ST_POLYGONFROMTEXT('
POLYGON( ( 3 2 , 0 6 , 2 3 , 8 0 , 4 6 , 7 2 , 3 2 ) ) ') ) ,
ST_MULTIPOLYGONFROMTEXT('
MULTIPOLYGON( ( ( 0 0 , 7 1 , 6 8 , 0 0 ) ) , ( ( 9 9 , 4 0 , 4 7 , 9 9) ) )
') ) , ST_SYMDIFFERENCE( ST_POLYGONFROMTEXT('  POLYGON( ( 9 9 , 6 5 , 2 3 , 9 9
) ) ') , ST_MULTIPOLYGONFROMTEXT('  MULTIPOLYGON( ( ( 2 2 , 5 2 , 5 2 , 2 6 , 2
2 ) ) , ( ( 7 7 , 3 7 , 2 9 , 7 1 , 7 7 ) ) ) ') ) ) );
--#
-- source: suite/innodb_gis/t/check_rtree.test:6
create table t1 (i int, g geometry not null SRID 0, spatial index (g))engine=innodb;
--#
-- source: suite/innodb_gis/t/check_rtree.test:12
insert into t1 values (1, POINT(1,1));
--#
-- source: suite/innodb_gis/t/check_rtree.test:13
insert into t1 values (1, POINT(1.5,1.5));
--#
-- source: suite/innodb_gis/t/check_rtree.test:14
insert into t1 values (1, POINT(3,3));
--#
-- source: suite/innodb_gis/t/check_rtree.test:15
insert into t1 values (1, POINT(3.1,3.1));
--#
-- source: suite/innodb_gis/t/check_rtree.test:16
insert into t1 values (1, POINT(5,5));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:3
CREATE TABLE gis_geometry (
   id INT PRIMARY KEY,
   geo GEOMETRY NOT NULL SRID 0,
   SPATIAL KEY  `index_geo` (geo)
   )ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:10
INSERT INTO gis_geometry VALUES (1, ST_GeomFromText("linestring(-1.7976931348623157E+308 -1.7976931348623157E+308, 1.7976931348623157E+308 1.7976931348623157E+308)", 0));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:13
INSERT INTO gis_geometry VALUES (2, ST_GeomFromText("GEOMETRYCOLLECTION EMPTY"));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:16
INSERT INTO gis_geometry VALUES (3, ST_GeomFromText("linestring(1.7976931348623157E+308 1.7976931348623157E+308, 1.7976931348623157E+308 1.7976931348623157E+308)", 0));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:19
INSERT INTO gis_geometry VALUES (4, ST_GeomFromText("linestring(-1.7976931348623157E+308 -1.7976931348623157E+308, -1.7976931348623157E+308 -1.7976931348623157E+308)", 0));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:22
INSERT INTO gis_geometry VALUES (5, ST_GeomFromText("linestring(0 0, 10 10)", 0));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:28
DROP TABLE gis_geometry;
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:30
CREATE TABLE gis_geometry (
   id INT PRIMARY KEY,
   geo GEOMETRY NOT NULL SRID 4326,
   SPATIAL KEY  `index_geo` (geo)
   )ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:36
INSERT INTO gis_geometry VALUES (1, ST_GeomFromText("linestring(-90 -179.9999999999999999, 90 180)", 4326));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:39
INSERT INTO gis_geometry VALUES (2, ST_GeomFromText("GEOMETRYCOLLECTION EMPTY", 4326));
--#
-- source: suite/innodb_gis/t/check_spatial_index.test:42
INSERT INTO gis_geometry VALUES (5, ST_GeomFromText("linestring(0 0, 10 10)", 4326));
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:16
CREATE TABLE tab(c1 int NOT NULL PRIMARY KEY,c2 POINT NOT NULL SRID 0,
c3 LINESTRING NOT NULL SRID 0,c4 POLYGON NOT NULL SRID 0,c5 GEOMETRY NOT NULL SRID 0) 
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:26
CREATE SPATIAL INDEX idx3 on tab(c4) KEY_BLOCK_SIZE=8 ;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:97
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:99
SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:101
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:104
EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:120
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:122
SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:124
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRWithin(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:127
EXPLAIN DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:132
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:134
SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:136
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Crosses(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:139
EXPLAIN DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:143
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_CRosses(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:155
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:157
SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:159
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRDisjoint(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:162
EXPLAIN DELETE FROM tab WHERE MBRDisjoint(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:167
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:169
SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:171
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBREquals(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:174
EXPLAIN DELETE FROM tab WHERE MBREquals(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:179
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:181
SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:183
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:186
EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:202
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:204
SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:206
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:209
EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:225
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:227
SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:229
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Touches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:232
EXPLAIN DELETE FROM tab WHERE ST_Touches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:330
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRTouches(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:332
SELECT c1,ST_Astext(c4) FROM tab WHERE MBRTouches(tab.c4, @g1) ORDER BY c1;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:334
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRTouches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:337
EXPLAIN DELETE FROM tab WHERE MBRTouches(tab.c4, @g1);
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:342
CREATE PROCEDURE proc_wl6968()
BEGIN

SET @g1 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);
EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

END |

delimiter ;|

CALL proc_wl6968();


SET @g1 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;

SET @g1 = ST_GeomFromText('LINESTRING( 300 300,400 400)');

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRContains(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRContains(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;

SET @g1 = ST_GeomFromText('POLYGON((100 200,1010 1010,1020 1020,500 300,300 200,100 300,100 200))');

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;

SET @g1 = ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))');

SET @g2 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');

UPDATE tab SET C4 = @g2  WHERE ST_Crosses(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE  ST_Crosses(tab.c4, @g2) ORDER BY c1;

CHECK TABLE tab;


DROP TABLE tab; 
DROP PROCEDURE proc_wl6968;




CREATE TABLE tab(c1 int ,c2 POINT NOT NULL SRID 0,
c3 LINESTRING NOT NULL SRID 0,c4 POLYGON NOT NULL SRID 0,c5 GEOMETRY NOT NULL SRID 0) 
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;


CREATE SPATIAL INDEX idx1 on tab(c2);
CREATE SPATIAL INDEX idx2 on tab(c3) COMMENT 'wl6968';
CREATE SPATIAL INDEX idx3 on tab(c4) KEY_BLOCK_SIZE=2 ;
CREATE SPATIAL INDEX idx4 on tab(c5) KEY_BLOCK_SIZE=8 
COMMENT 'Spatial index on Geometry type column';


ANALYZE TABLE tab;
SHOW INDEXES FROM tab;


INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(1,ST_GeomFromText('POINT(10 10)'),ST_GeomFromText('LINESTRING(5 5,20 20,30 30)'),
ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'),
ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'));


INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(2,ST_GeomFromText('POINT(20 20)'),ST_GeomFromText('LINESTRING(20 20,30 30,40 40)'),
ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'),
ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'));


INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(3,ST_GeomFromText('POINT(4 4)'),ST_GeomFromText('LINESTRING(130 130,140 140,150 150)'),
ST_GeomFromText('POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))'),
ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))'));

INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(4,ST_GeomFromText('POINT(50 50)'),ST_GeomFromText('LINESTRING(200 200,300 300,400 400)'),
ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))'),
ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))'));

INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(5,ST_GeomFromText('POINT(3 3)'),ST_GeomFromText('LINESTRING(400 400,500 500,600 700)'),
ST_GeomFromText('POLYGON((1010 1010,1020 1020,1030 1030,1040 1030,1020 1010,1010 1010))'),
ST_GeomFromText('POLYGON((1010 1010,1020 1020,1030 1030,1040 1030,1020 1010,1010 1010))'));

INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(6,ST_GeomFromText('POINT(3 3)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((2010 2010,2020 2020,2030 2030,2040 2030,2020 2010,2010 2010))'),
ST_GeomFromText('POLYGON((2010 2010,2020 2020,2030 2030,2040 2030,2020 2010,2010 2010))'));

INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(7,ST_GeomFromText('POINT(60 70)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'));

INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(8,ST_GeomFromText('POINT(0 0)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'));


INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(9,ST_GeomFromText('POINT(120 120)'),ST_GeomFromText('LINESTRING(100 100,110 110,120 120)'),
ST_GeomFromText('POLYGON((4010 4010,4020 4020,4030 4030,4040 4030,4020 4010,4010 4010))'),
ST_GeomFromText('POLYGON((4010 4010,4020 4020,4030 4030,4040 4030,4020 4010,4010 4010))'));


INSERT INTO tab(c1,c2,c3,c4,c5) 
VALUES(10,ST_GeomFromText('POINT(160 160)'),ST_GeomFromText('LINESTRING(140 140,150 150,160 160)'),
ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))'),
ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))'));

ANALYZE TABLE tab;




SET @g1 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 300 300,400 400)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRContains(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((30 30,40 40,50 50,30 50,30 40,30 30)) ');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRWithin(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((100 200,200 300,400 500,500 300,300 200,100 300,100 200))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Crosses(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 10 10,30 30,40 40)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_CRosses(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  ST_Crosses(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Crosses(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRDisjoint(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRDisjoint(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBREquals(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBREquals(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 30 30,40 40,50 50)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 2,4 5,5 5,7 1,0 0 ))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING(7 1,30 30,1010 3010,1010 2010,3010 3010,4010 4010,5010 5010 )');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBROverlaps(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Touches(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Touches(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 100 100,200 200,300 300)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  ST_Touches(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Touches(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Touches(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

SET @g1 = ST_GeomFromText( 'POLYGON((30 30,40 40,50 50,30 50,30 40,30 30)) ');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRWithin(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRDisjoint(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRDisjoint(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBREquals(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBREquals(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 30 30,40 40,50 50)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 2,4 5,5 5,7 1,0 0 ))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRTouches(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRTouches(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRTouches(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRTouches(tab.c4, @g1);


delimiter;
--#
-- source: suite/innodb_gis/t/create_spatial_index.test:727
CREATE PROCEDURE proc_wl6968()
BEGIN

SET @g1 = ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))');
EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;
EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBREquals(tab.c4, @g1);
EXPLAIN DELETE FROM tab WHERE MBREquals(tab.c4, @g1);

END |

delimiter ;|

CALL proc_wl6968();


SET @g1 = ST_GeomFromText( 'POLYGON((30 30,40 40,50 50,30 50,30 40,30 30)) ');

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;

SET @g1 = ST_GeomFromText('POLYGON((100 200,200 300,400 500,500 300,300 200,100 300,100 200))');

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 2,4 5,5 5,7 1,0 0 ))');

SET @g2 = ST_GeomFromText( 'POLYGON((1 1,2 2,3 3,10 3,5 1,1 1))');

UPDATE tab SET C4 = @g2  WHERE MBROverlaps(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBROverlaps(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;


DROP TABLE tab; 
DROP PROCEDURE proc_wl6968;




CREATE TABLE tab(c1 int AUTO_INCREMENT PRIMARY KEY,c2 POINT NOT NULL SRID 0,
c3 LINESTRING NOT NULL SRID 0,c4 POLYGON NOT NULL SRID 0,c5 GEOMETRY NOT NULL SRID 0) 
ENGINE=InnoDB ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=16;


CREATE SPATIAL INDEX idx1 on tab(c2);
CREATE SPATIAL INDEX idx2 on tab(c3) COMMENT 'wl6968';
CREATE SPATIAL INDEX idx3 on tab(c4) KEY_BLOCK_SIZE=16 ;
CREATE SPATIAL INDEX idx4 on tab(c5) KEY_BLOCK_SIZE=16 
COMMENT 'Spatial index on Geometry type column';


ANALYZE TABLE tab;
SHOW INDEXES FROM tab;


INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(10 10)'),ST_GeomFromText('LINESTRING(5 5,20 20,30 30)'),
ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'),
ST_GeomFromText('POLYGON((30 30,40 40,50 50,30 50,30 40,30 30))'));


INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(20 20)'),ST_GeomFromText('LINESTRING(20 20,30 30,40 40)'),
ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'),
ST_GeomFromText('POLYGON((40 50,40 70,50 100,70 100,80 80,70 50,40 50))'));


INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(4 4)'),ST_GeomFromText('LINESTRING(130 130,140 140,150 150)'),
ST_GeomFromText('POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))'),
ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))'));

INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(50 50)'),ST_GeomFromText('LINESTRING(200 200,300 300,400 400)'),
ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))'),
ST_GeomFromText('POLYGON((300 300,400 400,500 500,300 500,300 400,300 300))'));

INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(3 3)'),ST_GeomFromText('LINESTRING(400 400,500 500,600 700)'),
ST_GeomFromText('POLYGON((1010 1010,1020 1020,1030 1030,1040 1030,1020 1010,1010 1010))'),
ST_GeomFromText('POLYGON((1010 1010,1020 1020,1030 1030,1040 1030,1020 1010,1010 1010))'));

INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(3 3)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((2010 2010,2020 2020,2030 2030,2040 2030,2020 2010,2010 2010))'),
ST_GeomFromText('POLYGON((2010 2010,2020 2020,2030 2030,2040 2030,2020 2010,2010 2010))'));

INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(60 70)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'));

INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(0 0)'),ST_GeomFromText('LINESTRING(40 40,50 50,60 70)'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'),
ST_GeomFromText('POLYGON((3010 3010,3020 3020,3030 3030,3040 3030,3020 3010,3010 3010))'));


INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(120 120)'),ST_GeomFromText('LINESTRING(100 100,110 110,120 120)'),
ST_GeomFromText('POLYGON((4010 4010,4020 4020,4030 4030,4040 4030,4020 4010,4010 4010))'),
ST_GeomFromText('POLYGON((4010 4010,4020 4020,4030 4030,4040 4030,4020 4010,4010 4010))'));


INSERT INTO tab(c2,c3,c4,c5) 
VALUES(ST_GeomFromText('POINT(160 160)'),ST_GeomFromText('LINESTRING(140 140,150 150,160 160)'),
ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))'),
ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))'));

ANALYZE TABLE tab;




SET @g1 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 300 300,400 400)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRContains(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((30 30,40 40,50 50,30 50,30 40,30 30)) ');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRWithin(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((100 200,200 300,400 500,500 300,300 200,100 300,100 200))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Crosses(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Crosses(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 10 10,30 30,40 40)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_CRosses(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  ST_Crosses(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Crosses(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Crosses(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRDisjoint(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRDisjoint(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBREquals(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBREquals(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 30 30,40 40,50 50)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 2,4 5,5 5,7 1,0 0 ))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING(7 1,30 30,1010 3010,1010 2010,3010 3010,4010 4010,5010 5010 )');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBROverlaps(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Touches(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Touches(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 100 100,200 200,300 300)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE ST_Touches(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  ST_Touches(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE ST_Touches(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE ST_Touches(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((7 1,6 2,6 3,10 3,10 1,7 1))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRContains(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRContains(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRContains(tab.c4, @g1);

SET @g1 = ST_GeomFromText( 'POLYGON((30 30,40 40,50 50,30 50,30 40,30 30)) ');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRWithin(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRWithin(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRWithin(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((4 -2,5 -4,6 -5,7 -4,7 2,4 -2))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRDisjoint(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRDisjoint(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRDisjoint(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBREquals(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBREquals(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);

SET @g1 = ST_GeomFromText('LINESTRING( 30 30,40 40,50 50)');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE  MBRIntersects(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRintersects(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRintersects(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 2,4 5,5 5,7 1,0 0 ))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBROverlaps(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBROverlaps(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBROverlaps(tab.c4, @g1);


SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

EXPLAIN SELECT c1,ST_Astext(c4) FROM tab WHERE MBRTouches(tab.c4, @g1) ORDER BY c1;

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRTouches(tab.c4, @g1) ORDER BY c1;

EXPLAIN UPDATE tab SET C2 = ST_GeomFromText('POINT(0 0)') 
WHERE MBRTouches(tab.c4, @g1);

EXPLAIN DELETE FROM tab WHERE MBRTouches(tab.c4, @g1);


SET @g1 = ST_GeomFromText('POLYGON((5010 5010,5020 5020,5030 5030,5040 5030,5020 5010,5010 5010))');

SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE MBREquals(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE MBREquals(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;

SET @g1 = ST_GeomFromText( 'POLYGON((0 0,0 30,30 40,40 50,50 30,0 0))');

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

DELETE FROM tab WHERE MBRIntersects(tab.c4, @g1);

SELECT c1,ST_Astext(c4) FROM tab WHERE MBRIntersects(tab.c4, @g1) ORDER BY c1;

CHECK TABLE tab;


DROP TABLE tab; 




CREATE TABLE tab(c1 POINT NOT NULL SRID 0,
                 CONSTRAINT tab_const
                 CHECK(ST_Equals(c1, ST_GeomFromText("POINT(0 0)") = FALSE))
                ) ENGINE=InnoDB;

CREATE SPATIAL INDEX idx1 ON tab(c1) ;

SHOW CREATE TABLE tab;

ANALYZE TABLE tab;
SHOW INDEX FROM tab;

set @g1 = ST_GeomFromText('POINT(-1 -2)');

SELECT ST_AsText(c1) FROM tab;

DROP table tab;



create table `t1`(`a` geometry not null SRID 0,`b` linestring not null SRID 0,
spatial key (`b`)) engine=innodb;
insert into `t1` values(
 point(1,1),
 linestring(point(1,1),point(1,1))
);

--error ER_GIS_INVALID_DATA
insert into `t1` values
(
 polygon(
  linestring(point(1,1),point(1,1)),
  linestring(point(1,1),point(11,1))
 ),
 linestring(point(1,1),point(1,1))
);
select 1 from t1 where st_intersects(
  geometrycollection(point(1,-1)),b
);
drop table t1;
--#
-- source: suite/innodb_gis/t/geometry.test:30
DROP TABLE IF EXISTS t1, gis_point, gis_line, gis_polygon;
--#
-- source: suite/innodb_gis/t/geometry.test:31
DROP TABLE IF EXISTS gis_multi_point, gis_multi_line, gis_multi_polygon;
--#
-- source: suite/innodb_gis/t/geometry.test:32
DROP TABLE IF EXISTS gis_geometrycollection, gis_geometry;
--#
-- source: suite/innodb_gis/t/geometry.test:33
DROP TABLE IF EXISTS tab,tab2,tab3,parent,emp2;
--#
-- source: suite/innodb_gis/t/geometry.test:36
DROP TRIGGER IF EXISTS geom_trigger;
--#
-- source: suite/innodb_gis/t/geometry.test:42
CREATE TABLE gis_point  (fid INTEGER NOT NULL PRIMARY KEY, g POINT) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:43
CREATE TABLE gis_line  (fid INTEGER NOT NULL PRIMARY KEY, g LINESTRING) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:44
CREATE TABLE gis_polygon   (fid INTEGER NOT NULL PRIMARY KEY, g POLYGON) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:45
CREATE TABLE gis_multi_point (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOINT) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:46
CREATE TABLE gis_multi_line (fid INTEGER NOT NULL PRIMARY KEY, g MULTILINESTRING) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:47
CREATE TABLE gis_multi_polygon  (fid INTEGER NOT NULL PRIMARY KEY, g MULTIPOLYGON) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:48
CREATE TABLE gis_geometrycollection  (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRYCOLLECTION) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:49
CREATE TABLE gis_geometry (fid INTEGER NOT NULL PRIMARY KEY, g GEOMETRY) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:92
INSERT INTO gis_multi_polygon VALUES
(117, ST_MultiPolygonFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),
((59 18,67 18,67 13,59 13,59 18)))')),
(118, ST_MPolyFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),
(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))')),
(119, ST_MPolyFromWKB(ST_AsWKB(MultiPolygon(Polygon(LineString(Point(0, 3), Point(3, 3), Point(3, 0), Point(0, 3)))))));
--#
-- source: suite/innodb_gis/t/geometry.test:100
INSERT INTO gis_geometrycollection VALUES
(120, ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))')),
(121, ST_GeometryCollectionFromText('GEOMETRYCOLLECTION(POINT(10 10), LINESTRING(10 10,20 20))')),
(122, ST_GeometryFromWKB(ST_AsWKB(GeometryCollection(Point(44, 6), LineString(Point(3, 6), Point(7, 9))))));
--#
-- source: suite/innodb_gis/t/geometry.test:125
CREATE TABLE tab(c1 POINT,c2 LINESTRING,c3 POLYGON,C4 MULTIPOINT,c5 MULTILINESTRING ,
c6 MULTIPOLYGON,c7 GEOMETRYCOLLECTION ,c8 GEOMETRY) ENGINE=InnoDB;
--#
-- source: suite/innodb_gis/t/geometry.test:129
SELECT sc.name, sc.pos, sc.mtype
FROM information_schema.innodb_columns sc
INNER JOIN information_schema.innodb_tables st
ON sc.TABLE_ID=st.TABLE_ID
WHERE st.NAME='test/tab'
ORDER BY sc.name;
--#
-- source: suite/innodb_gis/t/geometry.test:147
INSERT INTO tab VALUES(@c1,@c2,@c3,@c4,@c5,@c6,@c7,@c8);
--#
-- source: suite/innodb_gis/t/geometry.test:151
CREATE INDEX idx1 on tab(c2(5) DESC) USING BTREE;
--#
-- source: suite/innodb_gis/t/geometry.test:153
CREATE INDEX idx3 on tab(c3(5) ASC) USING BTREE;
--#
-- source: suite/innodb_gis/t/geometry.test:155
CREATE UNIQUE INDEX idx2 on tab(c8(5) ASC) ;
--#
-- source: suite/innodb_gis/t/geometry.test:159
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab
WHERE c2=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');
--#
-- source: suite/innodb_gis/t/geometry.test:164
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab WHERE c2=ST_LineStringFromWKB(ST_AsWKB(ST_LineFromText('LINESTRING(10 10,20 20,30 30)')));
--#
-- source: suite/innodb_gis/t/geometry.test:169
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab
WHERE c3=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');
--#
-- source: suite/innodb_gis/t/geometry.test:174
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab
WHERE c3=ST_PolyFromWKB(ST_AsWkB(ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))')));
--#
-- source: suite/innodb_gis/t/geometry.test:180
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab
WHERE c8=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');
--#
-- source: suite/innodb_gis/t/geometry.test:185
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab
WHERE c8=ST_GeometryFromWKB(ST_AsWKB(ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))')));
--#
-- source: suite/innodb_gis/t/geometry.test:192
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab
WHERE c2>=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');
--#
-- source: suite/innodb_gis/t/geometry.test:197
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab
WHERE c3>=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');
--#
-- source: suite/innodb_gis/t/geometry.test:202
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab
WHERE c8>=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');
--#
-- source: suite/innodb_gis/t/geometry.test:207
EXPLAIN DELETE FROM tab
WHERE c8=ST_GeometryFromWKB(ST_AsWKB(ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))')));
--#
-- source: suite/innodb_gis/t/geometry.test:212
SELECT ST_AsText(c1) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:213
SELECT ST_AsText(c2) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:214
SELECT ST_AsText(c3) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:215
SELECT ST_AsText(c4) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:216
SELECT ST_AsText(c5) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:217
SELECT ST_AsText(c6) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:218
SELECT ST_AsText(c7) FROM tab;
--#
-- source: suite/innodb_gis/t/geometry.test:219
SELECT ST_AsText(c8) From tab;
--#
-- source: suite/innodb_gis/t/geometry.test:299
CREATE PROCEDURE geom_insert(IN c1 POINT,IN c2 LINESTRING,IN c3 POLYGON,
IN c4 MULTIPOINT,IN c5 MULTILINESTRING, IN c6 MULTIPOLYGON,IN c7 GEOMETRYCOLLECTION,
IN c8 GEOMETRY)
BEGIN
INSERT INTO tab VALUES(@c1,@c2,@c3,@c4,@c5,@c6,@c7,@c8);
END |

delimiter ;|

--echo 
SET @c1=ST_PointFromText('POINT(10 10)');
SET @c2=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');
SET @c3=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');
SET @c4=ST_MPointFromText('MULTIPOINT(0 0,5 5,10 10,20 20)');
SET @c5=ST_MLineFromText('MULTILINESTRING((1 1,2 2,3 3),(10 10,20 20,30 30))');
SET @c6=ST_MPolyFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))');
SET @c7=ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))');
SET @c8=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');

--echo 
CALL geom_insert(@c1,@c2,@c3,@c4,@c5,@c6,@c7,@c8);

--echo 
SELECT ST_AsText(c0) FROM tab;
SELECT ST_AsText(c2) FROM tab;
SELECT ST_AsText(c3) FROM tab;
SELECT ST_AsText(c4) FROM tab;
SELECT ST_AsText(c5) FROM tab;
SELECT ST_AsText(c6) FROM tab;
SELECT ST_AsText(c7) FROM tab;
SELECT ST_AsText(c8) From tab;


--echo 
SET @c9=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');

delimiter;
--#
-- source: suite/innodb_gis/t/geometry.test:338
CREATE PROCEDURE geominout(INOUT c9 GEOMETRY)
BEGIN

SELECT ST_AsText(@c9);
SET c9=ST_GeomCollFromText('GeometryCollection(Point(10 10),LineString(20 20, 30 30))');

END|

delimiter ;|

--echo 
CALL geominout(@c9);

--echo 
SELECT ST_AsText(@c9);



--echo 
TRUNCATE TABLE tab;

--echo 
CREATE TABLE tab2 AS SELECT * FROM tab;

--echo 
SHOW CREATE TABLE tab2;


delimiter;
--#
-- source: suite/innodb_gis/t/geometry.test:369
CREATE TRIGGER geom_trigger AFTER INSERT ON tab
FOR EACH ROW
BEGIN
  INSERT INTO tab2 VALUES (@c1,@c2,@c3,@c4,@c5,@c6,@c7,@c8);
END|

delimiter ;|

--echo 
SET @c1=ST_PointFromText('POINT(10 10)');
SET @c2=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');
SET @c3=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');
SET @c4=ST_MPointFromText('MULTIPOINT(0 0,5 5,10 10,20 20)');
SET @c5=ST_MLineFromText('MULTILINESTRING((1 1,2 2,3 3),(10 10,20 20,30 30))');
SET @c6=ST_MPolyFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))');
SET @c7=ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))');
SET @c8=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');

--echo 
INSERT INTO tab VALUES(@c1,@c2,@c3,@c4,@c5,@c6,@c7,@c8);

--echo 
SELECT ST_AsText(c0) FROM tab2;
SELECT ST_AsText(c2) FROM tab2;
SELECT ST_AsText(c3) FROM tab2;
SELECT ST_AsText(c4) FROM tab2;
SELECT ST_AsText(c5) FROM tab2;
SELECT ST_AsText(c6) FROM tab2;
SELECT ST_AsText(c7) FROM tab2;
SELECT ST_AsText(c8) From tab2;

--echo 

delimiter;
--#
-- source: suite/innodb_gis/t/geometry.test:404
CREATE PROCEDURE geom_cursor()
BEGIN
  DECLARE v GEOMETRY;
  DECLARE c CURSOR FOR SELECT c8 FROM tab2;

  OPEN c;
  FETCH c INTO v;
  CLOSE c;

  SELECT ST_AsText(v);
END|

delimiter ;|

--echo 
--echo 
--echo 


--echo check self join
SELECT ST_AsText(a.c0),ST_AsText(a.c2),ST_AsText(a.c3)
FROM tab a,tab2 b WHERE a.c0=b.c0 AND a.c2=b.c2
AND a.c3=b.c3 AND a.c4=b.c4 AND a.c5=b.c5 AND a.c6=b.c6
AND a.c7=b.c7 AND a.c8=b.c8;

--echo 
SELECT ST_AsText(a.c2),ST_AsText(b.c2) FROM tab a,tab2 b WHERE a.c2=b.c2;

--echo 
--error ER_TRUNCATED_WRONG_VALUE
DELETE FROM tab
Where c8=c8=ST_GeometryFromWKB(ST_AsWKB(ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))')));

--echo 
SELECT COUNT(*) FROM tab;

--echo 
SET @c8=ST_GeomCollFromText('GeometryCollection(Point(10 10),LineString(20 20, 30 30))');
UPDATE tab2 SET c8=@c8
WHERE c2=ST_LineStringFromWKB(ST_AsWKB(ST_LineFromText('LINESTRING(10 10,20 20,30 30)')));

--echo 
SELECT ST_AsText(c8) From tab2;

--echo 
SELECT COUNT(ST_AsText(g)) FROM gis_point;
SELECT COUNT(ST_AsText(g)) FROM gis_line;
SELECT COUNT(ST_AsText(g)) FROM gis_polygon;
SELECT COUNT(ST_AsText(g)) FROM gis_multi_point;
SELECT COUNT(ST_AsText(g)) FROM gis_multi_line;
SELECT COUNT(ST_AsText(g)) FROM gis_multi_polygon;
SELECT COUNT(ST_AsText(g)) FROM gis_geometrycollection;
SELECT COUNT(ST_AsText(g)) FROM gis_geometry;

SELECT SUM(ST_AsText(g)) FROM gis_point;
SELECT SUM(ST_AsText(g)) FROM gis_line;
SELECT AVG(ST_AsText(g)) FROM gis_polygon;
--echo 
SELECT MAX(ST_AsText(g)) FROM gis_multi_point;
--echo 
SELECT MIN(ST_AsText(g)) FROM gis_multi_line;
SELECT STD(ST_AsText(g)) FROM gis_multi_polygon;
SELECT COUNT(ST_AsText(g)) FROM gis_geometrycollection;
SELECT AVG(ST_AsText(g)) FROM gis_geometry;

--disable_warnings
--echo 

CREATE TABLE tab3(c1 POINT,c2 LINESTRING,c3 POLYGON,C4 MULTIPOINT,c5 MULTILINESTRING ,
c6 MULTIPOLYGON,c7 GEOMETRYCOLLECTION ,c8 GEOMETRY) ENGINE=InnoDB
KEY_BLOCK_SIZE=8 ROW_FORMAT=COMPRESSED;

--echo 
--replace_regex /KEY_BLOCK_SIZE=[2,8]/KEY_BLOCK_SIZE=key_block_size/
SHOW CREATE TABLE tab3;

ALTER TABLE tab3 KEY_BLOCK_SIZE=16 ROW_FORMAT=Dynamic;

--echo 
SHOW CREATE TABLE tab3;

--echo 
SELECT sc.name, sc.pos, sc.mtype
FROM information_schema.innodb_columns sc
INNER JOIN information_schema.innodb_tables st
ON sc.TABLE_ID=st.TABLE_ID
WHERE st.NAME='test/tab3'
ORDER BY sc.name;

--echo 
SET @c1=ST_PointFromText('POINT(10 10)');
SET @c2=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');
SET @c3=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');
SET @c4=ST_MPointFromText('MULTIPOINT(0 0,5 5,10 10,20 20)');
SET @c5=ST_MLineFromText('MULTILINESTRING((1 1,2 2,3 3),(10 10,20 20,30 30))');
SET @c6=ST_MPolyFromText('MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))');
SET @c7=ST_GeomCollFromText('GEOMETRYCOLLECTION(POINT(0 0), LINESTRING(0 0,10 10))');
SET @c8=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');

--echo 
INSERT INTO tab3 VALUES(@c1,@c2,@c3,@c4,@c5,@c6,@c7,@c8);

--echo 
--error ER_INDEX_TYPE_NOT_SUPPORTED_FOR_SPATIAL_INDEX
CREATE INDEX idx1 on tab3(c2(5) DESC) USING BTREE;
--error ER_INDEX_TYPE_NOT_SUPPORTED_FOR_SPATIAL_INDEX
CREATE INDEX idx3 on tab3(c3(5) ASC) USING BTREE;
--error ER_WRONG_SUB_KEY
CREATE UNIQUE INDEX idx2 on tab3(c8(5) ASC) ;

--enable_warnings

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c2=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab3 WHERE c2=ST_LineStringFromWKB(ST_AsWKB(ST_LineFromText('LINESTRING(10 10,20 20,30 30)')));

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c3=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab3
WHERE c3=ST_PolyFromWKB(ST_AsWkB(ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))')));

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c8=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab3
WHERE c8=ST_GeometryFromWKB(ST_AsWKB(ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))')));

--echo 
--replace_column 10 
--error ER_WRONG_ARGUMENTS
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c2>=ST_LineFromText('LINESTRING(10 10,20 20,30 30)');

--replace_column 10 
--error ER_WRONG_ARGUMENTS
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c3>=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');

--replace_column 10 
--error ER_WRONG_ARGUMENTS
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c8>=ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))');

--echo 
--replace_column 10 
EXPLAIN DELETE FROM tab3
WHERE c8=ST_GeometryFromWKB(ST_AsWKB(ST_GeomCollFromText('GeometryCollection(Point(1 1),LineString(2 2, 3 3))')));


--echo 
SELECT ST_AsText(c1) FROM tab3;
SELECT ST_AsText(c2) FROM tab3;
SELECT ST_AsText(c3) FROM tab3;
SELECT ST_AsText(c4) FROM tab3;
SELECT ST_AsText(c5) FROM tab3;
SELECT ST_AsText(c6) FROM tab3;
SELECT ST_AsText(c7) FROM tab3;
SELECT ST_AsText(c8) From tab3;

--echo 
--disable_warnings
ALTER TABLE tab3 ROW_FORMAT=Dynamic;
--enable_warnings

--echo 
SHOW CREATE TABLE tab3;

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8)
FROM tab3 WHERE c2=ST_LineStringFromWKB(ST_AsWKB(ST_LineFromText('LINESTRING(10 10,20 20,30 30)')));

--echo 
--replace_column 10 
EXPLAIN SELECT ST_ASText(c1),ST_AsText(c2),ST_AsText(c8) FROM tab3
WHERE c3=ST_PolyFromText('POLYGON((0 0,5 5,10 10,15 15,0 0),(10 10,20 20,30 30,40 40,10 10))');



--echo 
SELECT fid, ST_Dimension(g) FROM gis_geometry;
SELECT fid, ST_GeometryType(g) FROM gis_geometry;
SELECT fid, ST_IsEmpty(g) FROM gis_geometry;
SELECT fid, ST_AsText(ST_Envelope(g)) FROM gis_geometry;
--replace_column 10 
explain select ST_Dimension(g), ST_GeometryType(g), ST_IsEmpty(g), ST_AsText(ST_Envelope(g)) from gis_geometry;

--echo 
SELECT fid, ST_X(g) FROM gis_point;
SELECT fid, ST_Y(g) FROM gis_point;
--replace_column 10 
explain select ST_X(g),ST_Y(g) FROM gis_point;

SELECT fid, ST_AsText(ST_StartPoint(g)) FROM gis_line;
SELECT fid, ST_AsText(ST_EndPoint(g)) FROM gis_line;
SELECT fid, ST_Length(g) FROM gis_line;
SELECT fid, ST_NumPoints(g) FROM gis_line;
SELECT fid, ST_AsText(ST_PointN(g, 2)) FROM gis_line;
SELECT fid, ST_IsClosed(g) FROM gis_line;
--replace_column 10 
explain select ST_AsText(ST_StartPoint(g)),ST_AsText(ST_EndPoint(g)),
ST_Length(g),ST_NumPoints(g),ST_AsText(ST_PointN(g, 2)),ST_IsClosed(g) FROM gis_line;

SELECT fid, ST_AsText(ST_Centroid(g)) FROM gis_polygon;
SELECT fid, ST_Area(g) FROM gis_polygon;
SELECT fid, ST_AsText(ST_ExteriorRing(g)) FROM gis_polygon;
SELECT fid, ST_NumInteriorRings(g) FROM gis_polygon;
SELECT fid, ST_AsText(ST_InteriorRingN(g, 1)) FROM gis_polygon;
--replace_column 10 
explain select ST_AsText(ST_Centroid(g)),ST_Area(g),ST_AsText(ST_ExteriorRing(g)),
ST_NumInteriorRings(g),ST_AsText(ST_InteriorRingN(g, 1)) FROM gis_polygon;

SELECT fid, ST_IsClosed(g) FROM gis_multi_line;

SELECT fid, ST_AsText(ST_Centroid(g)) FROM gis_multi_polygon;
SELECT fid, ST_Area(g) FROM gis_multi_polygon;

SELECT fid, ST_NumGeometries(g) from gis_multi_point;
SELECT fid, ST_NumGeometries(g) from gis_multi_line;
SELECT fid, ST_NumGeometries(g) from gis_multi_polygon;
SELECT fid, ST_NumGeometries(g) from gis_geometrycollection;
--replace_column 10 
explain SELECT fid, ST_NumGeometries(g) from gis_multi_point;

SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_point;
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_line;
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_polygon;
SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_geometrycollection;
SELECT fid, ST_AsText(ST_GeometryN(g, 1)) from gis_geometrycollection;
--replace_column 10 
explain SELECT fid, ST_AsText(ST_GeometryN(g, 2)) from gis_multi_point;

SELECT g1.fid as first, g2.fid as second,
MBRWithin(g1.g, g2.g) as w, MBRContains(g1.g, g2.g) as c, MBROverlaps(g1.g, g2.g) as o,
MBREquals(g1.g, g2.g) as e, MBRDisjoint(g1.g, g2.g) as d, ST_Touches(g1.g, g2.g) as t,
MBRIntersects(g1.g, g2.g) as i, ST_Crosses(g1.g, g2.g) as r
FROM gis_geometrycollection g1, gis_geometrycollection g2 ORDER BY first, second;
--replace_column 10 
explain SELECT g1.fid as first, g2.fid as second,
MBRWithin(g1.g, g2.g) as w, MBRContains(g1.g, g2.g) as c, MBROverlaps(g1.g, g2.g) as o,
MBREquals(g1.g, g2.g) as e, MBRDisjoint(g1.g, g2.g) as d, ST_Touches(g1.g, g2.g) as t,
MBRIntersects(g1.g, g2.g) as i, ST_Crosses(g1.g, g2.g) as r
FROM gis_geometrycollection g1, gis_geometrycollection g2 ORDER BY first, second;

--echo 
--error ER_WRONG_SUB_KEY
CREATE TABLE parent (id GEOMETRY NOT NULL,PRIMARY KEY (id(10))) ENGINE=INNODB;

--error ER_WRONG_SUB_KEY
CREATE TABLE child (id GEOMETRY, parent_id GEOMETRY,
                    INDEX par_ind (parent_id(10)),
                    FOREIGN KEY (parent_id(10)) REFERENCES parent(id)
                      ON DELETE CASCADE
) ENGINE=INNODB;

--echo 
--error 1178
CREATE TABLE emp2(
    id GEOMETRY NOT NULL,
    store_name VARCHAR(30),
    parts VARCHAR(30),
    store_id GEOMETRY
)
PARTITION BY LIST(store_id) (
    PARTITION pNorth VALUES IN (10,20,30) ,
    PARTITION pEast VALUES IN (40,50,60) ,
    PARTITION pWest VALUES IN (70,80,100)
);

--echo 
START TRANSACTION;
DELETE FROM tab3;
ROLLBACK;

SELECT COUNT(*) FROM tab3;

START TRANSACTION;
DELETE FROM tab3;
COMMIT;

SELECT COUNT(*) FROM tab3;

DROP TABLE IF EXISTS gis_point, gis_line, gis_polygon, gis_multi_point;
DROP TABLE IF EXISTS gis_multi_line, gis_multi_polygon;
DROP TABLE IF EXISTS gis_geometrycollection, gis_geometry;
DROP TABLE IF EXISTS tab,tab2,tab3,parent,emp2;
DROP PROCEDURE IF EXISTS  geominout;
DROP PROCEDURE IF EXISTS geom_insert;
DROP TRIGGER IF EXISTS geom_trigger;
DROP PROCEDURE IF EXISTS geom_cursor;
--#
-- source: suite/innodb_gis/t/gis.test:300
CREATE TABLE `t1` (`object_id` bigint(20) unsigned NOT NULL default '0', `geo`
geometry NOT NULL);
--#
-- source: suite/innodb_gis/t/gis.test:495
create table t1(col1 geometry default null,col15 geometrycollection not
null SRID 0,spatial index(col15))engine=innodb;
--#
-- source: suite/innodb_gis/t/gis.test:676
create table `t1` (`col002` point)engine=innodb;
--#
-- source: suite/innodb_gis/t/gis.test:775
create table t1(a polygon NOT NULL)engine=innodb;
--#
-- source: suite/innodb_gis/t/gis.test:788
create table t1(a char(32) not null) engine=innodb;
--#
-- source: suite/innodb_gis/t/gis.test:869
CREATE TABLE g1
(a geometry NOT NULL) engine=innodb;
--#
-- source: suite/innodb_gis/t/gis.test:885
CREATE TABLE g1(a TEXT NOT NULL, KEY(a(255)));
--#
-- source: suite/innodb_gis/t/gis.test:997
INSERT INTO lakes VALUES (
101, 'BLUE LAKE',
ST_PolyFromText(
'POLYGON(
(52 18,66 23,73 9,48 6,52 18),
(59 18,67 18,67 13,59 13,59 18)
)'));
--#
-- source: suite/innodb_gis/t/gis.test:1008
INSERT INTO road_segments VALUES(102, 'Route 5', NULL, 2,
ST_LineFromText(
'LINESTRING( 0 18, 10 21, 16 23, 28 26, 44 31 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1012
INSERT INTO road_segments VALUES(103, 'Route 5', 'Main Street', 4,
ST_LineFromText(
'LINESTRING( 44 31, 56 34, 70 38 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1016
INSERT INTO road_segments VALUES(104, 'Route 5', NULL, 2,
ST_LineFromText(
'LINESTRING( 70 38, 72 48 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1020
INSERT INTO road_segments VALUES(105, 'Main Street', NULL, 4,
ST_LineFromText(
'LINESTRING( 70 38, 84 42 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1024
INSERT INTO road_segments VALUES(106, 'Dirt Road by Green Forest', NULL,
1,
ST_LineFromText(
'LINESTRING( 28 26, 28 0 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1031
INSERT INTO divided_routes VALUES(119, 'Route 75', 4,
ST_MLineFromText(
'MULTILINESTRING((10 48,10 21,10 0),
(16 0,16 23,16 48))'));
--#
-- source: suite/innodb_gis/t/gis.test:1038
INSERT INTO forests VALUES(109, 'Green Forest',
ST_MPolyFromText(
'MULTIPOLYGON(((28 26,28 0,84 0,84 42,28 26),
(52 18,66 23,73 9,48 6,52 18)),((59 18,67 18,67 13,59 13,59 18)))'));
--#
-- source: suite/innodb_gis/t/gis.test:1045
INSERT INTO bridges VALUES(110, 'Cam Bridge', ST_PointFromText(
'POINT( 44 31 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1050
INSERT INTO streams VALUES(111, 'Cam Stream',
ST_LineFromText(
'LINESTRING( 38 48, 44 41, 41 36, 44 31, 52 18 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1054
INSERT INTO streams VALUES(112, NULL,
ST_LineFromText(
'LINESTRING( 76 0, 78 4, 73 9 )'));
--#
-- source: suite/innodb_gis/t/gis.test:1060
INSERT INTO buildings VALUES(113, '123 Main Street',
ST_PointFromText(
'POINT( 52 30 )'),
ST_PolyFromText(
'POLYGON( ( 50 31, 54 31, 54 29, 50 29, 50 31) )'));
--#
-- source: suite/innodb_gis/t/gis.test:1066
INSERT INTO buildings VALUES(114, '215 Main Street',
ST_PointFromText(
'POINT( 64 33 )'),
ST_PolyFromText(
'POLYGON( ( 66 34, 62 34, 62 32, 66 32, 66 34) )'));
--#
-- source: suite/innodb_gis/t/gis.test:1075
INSERT INTO ponds VALUES(120, NULL, 'Stock Pond',
ST_MPolyFromText(
'MULTIPOLYGON( ( ( 24 44, 22 42, 24 40, 24 44) ),
( ( 26 44, 26 40, 28 42, 26 44) ) )'));
--#
-- source: suite/innodb_gis/t/gis.test:1082
INSERT INTO named_places VALUES(117, 'Ashton',
ST_PolyFromText(
'POLYGON( ( 62 48, 84 48, 84 30, 56 30, 56 34, 62 48) )'));
--#
-- source: suite/innodb_gis/t/gis.test:1086
INSERT INTO named_places VALUES(118, 'Goose Island',
ST_PolyFromText(
'POLYGON( ( 67 13, 67 18, 59 18, 59 13, 67 13) )'));
--#
-- source: suite/innodb_gis/t/gis.test:1092
INSERT INTO map_neatlines VALUES(115,
ST_PolyFromText(
'POLYGON( ( 0 0, 0 48, 84 48, 84 0, 0 0 ) )'));
--#
-- source: suite/innodb_gis/t/gis.test:1149
SELECT ST_AsText(ST_PolyFromWKB(ST_AsBinary(boundary)))
FROM named_places
WHERE name = 'Goose Island';
--#
-- source: suite/innodb_gis/t/gis.test:1322
SELECT ST_Equals(boundary,
ST_PolyFromText('POLYGON( ( 67 13, 67 18, 59 18, 59 13, 67 13) )',101))
FROM named_places
WHERE name = 'Goose Island';
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:6
create table t1(a geometrycollection not null srid 0,spatial key(a))engine=innodb;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:9
insert into  t1(a)  values( geometrycollection(multipolygon(polygon(linestring(point(-14,98), point(-14,98)), linestring(point(-97,64), point(-70,99), point(-97,64)), linestring(point(143851215403059150000000000000000000000.000000,13040009882500140000000000000000000000.000000), point(-73,85), point(-88,-29)))), multipolygon(polygon(linestring(point(41,95), point(4294967298,2050)), linestring(point(-61,85), point(-75,93), point(14,-2), point(1,84), point(-61,85)), linestring(point(-62,52), point(39,5), point(-18,12), point(-62,52))), polygon(linestring(point(-77,1), point(66,61), point(-77,1)), linestring(point(18446744073709551615,1125899906842622), point(-72,49), point(24,-66), point(82,73), point(68,22))), polygon(linestring(point(1048576,17179869181), point(-18,95), point(-90,-3), point(-33,82), point(20,-85)), linestring(point(-43,-97), point(-7,-3), point(39,-82), point(-65,-58), point(-43,-97)), linestring(point(44,-34), point(-69,58), point(44,-34)), linestring(point(57,-13), point(-17,74), point(57,-13)), linestring(point(3,71), point(-58,81), point(3,71)), linestring(point(9,25), point(77,-71), point(8388607,67108864), point(46,46), point(9,25)), linestring(point(98,-82), point(98,-82))))) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:11
insert into  t1(a)  values( geometrycollection(multilinestring(linestring(point(39,-60), point(-62,-11), point(-24,35), point(54,1)), linestring(point(-4,69), point(-22,-64), point(1.694824e+308,5.688896e+307), point(-33,-58), point(-64,-80), point(-15,-44), point(40,54)), linestring(point(-86,-54), point(11,41), point(-46,-38), point(-21,-8), point(10,70), point(-81,22), point(-46,-100)), linestring(point(-30,-48), point(50,58), point(-53,92), point(10,41), point(-46,-8)), linestring(point(-65,34), point(-92,93), point(-33,-74), point(75,-28)), linestring(point(25,-55), point(22,-10), point(-42,0), point(-86,-59), point(2,-37), point(63,-44), point(-55,-22)), linestring(point(28,0), point(-94,99), point(-32,-86)), linestring(point(9,-12), point(16,9), point(80,-73)), linestring(point(6,-55), point(83,-4)), linestring(point(-15,21), point(144115188075855876,16777212), point(-85,-31), point(-90,-50)), linestring(point(-33,33), point(21,90), point(-89,32)), linestring(point(16,24), point(73,-13), point(25,-48), point(71,52), point(-54,-78), point(-84,59), point(53,29)), linestring(point(-15,-81), point(83,43), point(-71,33), point(-8,0), point(84,-54), point(-35,38), point(-10,-50)), linestring(point(38,-50), point(20,-2), point(-57,-92)), linestring(point(5,-93), point(231601833467477080000000000000000000000.000000,51914987457169239000000000000000000000.000000), point(-94,62))), point(2,0)) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:12
insert  into  t1(a)  values( geometrycollection(multilinestring(linestring(point(80,-15), point(65,-57), point(-59,16), point(22,-67)), linestring(point(20,-55), point(-38,-64), point(19,-53), point(-63,-36), point(56,-37)), linestring(point(27,-8), point(-85,-75), point(4398046511106,2251799813685245)), linestring(point(45,32), point(-79,46))), multilinestring(linestring(point(8,-4), point(40,-38), point(100,95), point(5,-80), point(82,88)), linestring(point(-14,30), point(-94,51), point(-16,-29), point(37,-97), point(-26,92)), linestring(point(32,34), point(83,-23), point(-55,57), point(-15,90), point(32,-50), point(-20,-73), point(77,28)), linestring(point(4,88), point(87,74), point(-67,-58)), linestring(point(5.660747e+307,6.385657e+307), point(-58,-15), point(1.172095e+308,1.448533e+308)), linestring(point(-21,-37), point(-52,79), point(-16,-76), point(-65,-94), point(36,7), point(37,74), point(100,-57)), linestring(point(-23,-82), point(-73,23), point(18,-34)), linestring(point(20,-51), point(93,62), point(-65,84)), linestring(point(-48,31), point(-69,-96)), linestring(point(-5,78), point(10,-99), point(36,-33)), linestring(point(-84,55), point(96,1), point(-98,-29), point(-15,81), point(-27,-6), point(58,-32), point(54,-16)), linestring(point(2,5), point(2199023255553,8192)), linestring(point(12,-78), point(-97,-83)), linestring(point(-74,79), point(35,-56), point(50,95)), linestring(point(28,16), point(-39,-40), point(48,-3)), linestring(point(2199023255550,-65539), point(62,-25), point(94,-62)), linestring(point(-74,83), point(-18,75), point(91,17), point(-11,-48), point(30,100)), linestring(point(57,-13), point(88,-45)), linestring(point(20,-64), point(-37,13), point(20,35))), point(-3,-4)) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:14
insert  into  t1(a)  values( geometrycollection(multipolygon(polygon(linestring(point(-34,19), point(-25,92), point(61921390294166805000000000000000000000.000000,319674749161701840000000000000000000000.000000), point(56,50), point(-34,19)), linestring(point(-26,-58), point(99,-50), point(34,-20), point(-26,-58)), linestring(point(-42,45), point(-63,-7), point(5,-89), point(-97,36), point(-42,45)), linestring(point(94,11), point(-71,4), point(94,11)), linestring(point(16,25), point(4,-33), point(-45,-33), point(-64,-77), point(16,25)), linestring(point(19,45), point(36,45), point(-83,-96), point(19,45)), linestring(point(85,-31), point(-87,52), point(85,-31))), polygon(linestring(point(55,-88), point(63,-12), point(55,-88)), linestring(point(-49,10), point(-49,10)), linestring(point(-51,-32), point(-51,-32)))), multipolygon(polygon(linestring(point(-21,-8), point(66,-58), point(100,-27), point(-21,-8)), linestring(point(-29,-13), point(-29,-13))), polygon(linestring(point(91307574660224730000000000000000000000.000000,101214152547755520000000000000000000000.000000), point(89,64), point(77,87), point(66,29), point(-71,-53)), linestring(point(38,-78), point(-43,-90), point(37,20), point(81,65), point(38,-78))), polygon(linestring(point(51,0), point(-62,8), point(-11,22), point(51,0)), linestring(point(-4,-44), point(6,82), point(-19,-90), point(131,32)))), point(-4,-7)) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:15
insert  into  t1(a)  values( geometrycollection(point(10,9), linestring(point(2305843009213693955,-1125899906842621), point(78,15)), multipoint(point(-1,3), point(4,-6))) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:17
insert  into  t1(a)  values( geometrycollection(polygon(linestring(point(0,13), point(-12,5), point(0,13)), linestring(point(11,-2), point(6,6), point(20,-14), point(-3,-10), point(1.330588e+308,2.666476e+307)), linestring(point(16382,67), point(7,4)), linestring(point(2,7), point(-14,15), point(2,7)), linestring(point(-14,12), point(-8,-8), point(-17,-2), point(-14,12)), linestring(point(-20,-10), point(-8,-13), point(-19,-17), point(13,-3), point(-20,-10)), linestring(point(-5,13), point(7,-9), point(6,8), point(-5,13))), linestring(point(-87,19), point(-64,51), point(-16,12)), multipoint(point(-1,-10), point(2,-10), point(3.670354e+307,2.501459e+307))) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:19
insert  into  t1(a)  values( geometrycollection(multipoint(point(-3,7), point(4,-3), point(-6,-2), point(-9,1)), polygon(linestring(point(-17,-5), point(2,-8), point(-6,9), point(-9,19), point(-17,-5)), linestring(point(10,-1), point(15,-7), point(-13,6), point(10,-1))), multipolygon(polygon(linestring(point(69,-69), point(-90,-64), point(-17,4), point(47,-73), point(69,-69)), linestring(point(-35,-77), point(-35,-77)), linestring(point(95,-76), point(1.636688e+308,1.828723e+307), point(68719476740,536870916), point(95,-76)), linestring(point(-26,-85), point(-26,-85)), linestring(point(-53,57), point(-53,57)), linestring(point(-98,-64), point(79,-57), point(-98,-64)), linestring(point(-91,59), point(16,0), point(73,97), point(-35,-70), point(-91,59))))) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:20
insert  into  t1(a)  values( geometrycollection(linestring(point(85,-29), point(15,84), point(39,-92), point(-99,19)), multilinestring(linestring(point(63,10), point(-47,95), point(10,-49), point(16,-65), point(-98,40), point(25,44), point(-55,-92)), linestring(point(5.266810e+307,6.648813e+307), point(47,33), point(-15,-13), point(-92,-58), point(36,73)), linestring(point(77,-56), point(-53,-10), point(-28,76), point(-51,6), point(51,-31), point(-95,81), point(92,26)), linestring(point(-91,7), point(58,53)), linestring(point(18,5), point(18,40), point(71,89), point(7.898707e+307,1.202585e+308), point(53,100)), linestring(point(-60,-18), point(-10,-31), point(-6,-25), point(-57,-95), point(16,77)))) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:22
insert  into  t1(a)  values( geometrycollection(polygon(linestring(point(-9,0), point(-17,-15), point(-9,0)), linestring(point(-11,1), point(18,12), point(15,3), point(7,0), point(-11,1)), linestring(point(19,5), point(19,5)), linestring(point(17,-11), point(8,4), point(17,-11)), linestring(point(14914539334033432000000000000000000000.000000,127247994336690690000000000000000000000.000000), point(-14,-7), point(13,-2))), point(-4,-7), polygon(linestring(point(-18,9), point(11,-1), point(-18,9)), linestring(point(9,-3), point(9,-3)), linestring(point(-7,-9), point(9,-11), point(11,14), point(1.663324e+308,1.572127e+308)), linestring(point(-15,4), point(18,12), point(7,2), point(-15,4)), linestring(point(-15,-18), point(-20,-15), point(1152921504606846972,34359738370))), polygon(linestring(point(-5,-19), point(-11,11), point(10,5), point(-7,13), point(-5,-19)), linestring(point(-8,-6), point(-4,16), point(-8,-6)), linestring(point(-6,-10), point(3,-12), point(-6,-10)), linestring(point(-16,1), point(20,-12), point(-16,1)), linestring(point(-8,5), point(-20,-4), point(4,1), point(-6,-6), point(-8,5)), linestring(point(-8,-11), point(-5,-14), point(-8,-11)), linestring(point(3,-16), point(-15,-13), point(1.166708e+308,1.901147e+307), point(-8,6), point(3,-16))), point(0,-5)) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:23
insert  into  t1(a)  values( geometrycollection(linestring(point(-33,99), point(99,-87), point(38,-79), point(33,-39), point(-91,-8), point(46,-87))) )  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:39
create table t(a geometry not null,spatial index(a))engine=innodb;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:47
delete from t limit 2  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:48
select a from t where a ='255'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:50
insert into `test`.`t`(`a`) values (geometrycollection( point(9.437857e+307,-25600),multipolygon( polygon( linestring( point(-17108,-20649), point(8255,-7551), point(19105,-21862)), linestring( point(7829,3.248181e+307), point(0,-29419), point(-2324.2266,-17085), point(-42,7.041665e+306)), linestring( point(10214,-6462), point(20520,-11764), point(562949953421313,26211))), polygon( linestring( point(31522,21597), point(18013,4.947636e+307), point(27960,14204), point(-31439,192)), linestring( point(4322,18891), point(17917,3844), point(1600,-26346), point(1.705071e+307,-1519.6602)), linestring( point(9866,22417), point(-16945,19174), point(5,13933), point(16777215,-7340)), linestring( point(2452,-21353), point(-20186,288230376151711745), point(-15309,-7924.9795), point(-4470,12253))), polygon( linestring( point(32603,-4733), point(-15087,7463), point(18748,413)), linestring( point(12337,28685), point(62,1.203171e+308), point(8.236115e+307,18485), point(272,7657)), linestring( point(18688,27609), point(-10981,3166), point(6670,-23861), point(-19130,18765))), polygon( linestring( point(-19835,2.937577e+307), point(-27710,-280), point(-30914,-12160)), linestring( point(14149,15156), point(-20055,-736), point(-13749,25825)), linestring( point(-31069,-29066), point(10634,-15128), point(-6882.1084,-11549), point(-2775.1558,1.198252e+308)), linestring( point(31873,-8065), point(16327,-13689), point(7833,23708), point(15125,-8705)))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:51
select a from t where a ='2015-01-01'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:52
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(29958,6993), point(-10226,-3824), point(7950,-7333)), linestring( point(-4594,-3855), point(-21715,27768)), linestring( point(-6852.8384,9.567121e+307), point(-21150,13498), point(1.517110e+308,20538), point(32760,5208), point(24237,-11781)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:54
insert into `test`.`t`(`a`) values (multipoint( point(-30656,-10165), point(-14939,3.639169e+307), point(-4846.4658,6.701735e+307))),(multipolygon( polygon( linestring( point(14802,-1066), point(27374,-144115188075855875), point(66,4.769690e+307)), linestring( point(-3349,24708), point(-24449,6.652962e+306), point(1.610780e+308,6572), point(2097151,2305843009213693953)), linestring( point(24353,5909), point(22175,1019), point(-3778, 4157.0586))), polygon( linestring( point(1747,79), point(18021,-29578), point(21870,19622), point(-32293,26328)), linestring( point(-23724,-22561), point(26364,-31354), point(-1909,1403), point( 1950.9531,9.581511e+307)), linestring( point(8796093022205,19066), point(-14160,29848), point(-18941,2388), point(-7856.6133,1.639539e+308))), polygon( linestring( point(8.737031e+307,18292), point(1.438214e+308,-24945), point(-21022,34359738365)), linestring( point(-11425,68719476734), point(-24912,-7169), point(-16441,1257), point(-9161,1673)), linestring( point(-12401,17921), point(8670,8796093022208), point(-2915,17662), point(-4666,1685)), linestring( point(-8589934588,5.165070e+306), point(-21895,12679), point(-28363,4483), point(23455,1189))), polygon( linestring( point(22236,-20569), point(30580,-7731.5669), point(268435452,-9644.1504), point(3347,18861)), linestring( point(-16296,24318), point(22999,14242), point(-27556,-9529), point(-6672,-24804)), linestring( point(-28122,11425), point(13096,-7867), point(562949953421315,32592))))),(multilinestring( linestring( point(-18718,16208), point(15366,-8895), point(3.054684e+307,4294967293), point(-7323,11484), point(8.790437e+307,-22141), point(-67108864,-8708), point(11149,-12916), point(16388,-8796093022207)), linestring( point(11706,-14501), point(14612,1.206565e+308), point(19217,5623), point(28084,14501), point(4.613547e+307,19925), point(29584,-19454)), linestring( point(7415,6.203996e+307), point(-16929,6940), point(-514,6.623889e+307)))),(multipoint( point(9.094773e+307,-30921), point(-6739,-10719), point(13782,-30874), point(12402,4101), point( 5606.6680,4611686018427387902), point(8589934595,-16048))),(geometrycollection( linestring( point( 290.5283,-25650), point(26651,12474)),linestring( point(7187,-30472), point(25279,3.679405e+307), point(19801,29972)))),(multilinestring( linestring( point(14810,-18400), point(-1917,-32032), point(5441, 7946.0879), point(-68719476735,-13858), point(-137438953475,-17300)), linestring( point(-321,23930), point(19603,-9769)))),(linestring( point(11075,24395), point(-26576,16645), point(14663,-9960), point(566,19721), point(1025,-22967), point(-9914,-4756), point(1.377023e+308,7135), point(-1073741822,15549), point(-25042,7778), point(-2058,-12850))),(point(17288,8650)),(point(7.750666e+307,-23709)),(linestring( point(7.560917e+307,14), point(-30753,9.965356e+307), point(-22187,-588), point(8.409679e+307,-32614), point(1.055265e+308,14465))),(multipoint( point(-25412,15534), point(3806,16934), point(29894,-14006), point(-31304,-13078), point(-24839,25680))),(geometrycollection( multipoint( point(12345,8589934595), point(-2682,-15219), point(8194,33554432), point(24345,20934), point(22230,13667), point(8997,-24916), point(17363,1.069096e+308), point(27791,20944), point(9699,2405)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:56
insert into `test`.`t`(`a`) values (polygon( linestring( point(-17899,-28072), point(19250,-3538.7729), point(9.147194e+307,1.578400e+308)), linestring( point(30919,-26003), point(8790,-16160), point(-10384, -385.5859), point(-23848,562949953421308)), linestring( point(-10494,9.209473e+307), point(12908,70368744177663), point(-1048572,7.926403e+307)), linestring( point(-30118,-31420), point(9.865017e+306,29481), point(-12767,5080), point(-7085,9831)))),(multilinestring( linestring( point(2404,-2932.8892), point(-14713,-7107), point(7.065866e+306,16534), point(-23350,25036), point(1.040868e+308,30550), point(-17539,16489)), linestring( point(65538,21295), point(4.247122e+307,11295), point(229,1.590439e+308), point(-19937,20882), point(-8111,-13920), point(140,-32768), point(3.089134e+307,4194301), point(6393,7424), point(-29391,20763), point(26384,-11983)))),(point(11545,-2256)),(multipolygon( polygon( linestring( point(19641,16054), point(28297, 9766.0801), point(4862,-265)), linestring( point(11859,8276), point( 6447.7578,-7383), point(27778, 1806.3594), point(-23771,29193)), linestring( point(-22480,-27938), point(-29405,-26599), point(-9061,6.523667e+307))), polygon( linestring( point(9.631512e+307,7.314931e+307), point(8388604,-1048575), point(4.259309e+307,-12349)), linestring( point(-13033,-21486), point(-16162,-9087), point(8.897704e+307,9223372036854775805), point(-24540,-31471)), linestring( point(-4653,27875), point(3694,-3934), point( 8185.5586,10435)), linestring( point(-5240,18157), point(1125899906842623,34359738370), point(7197,1.023596e+308), point(-22843,1.648801e+308))), polygon( linestring( point(20628,11462), point(-18110,22663), point(7.776631e+307,-31336)), linestring( point( 4944.7207,-5493), point(-17670,29550), point(4.055080e+307,-19194), point(11451,-22570)), linestring( point(-19544,32350), point(-13606,1.336661e+308), point( 7544.0020,-21977), point(17649,1.684214e+308))), polygon( linestring( point(1.557686e+308,-2002), point(3608,-4470), point(-4120,1.466592e+308), point(7.406110e+307,288230376151711747)), linestring( point(14665,2.250122e+307), point(-20870,-26257), point(-10353,8155)), linestring( point(-30444,-5463), point(15150,3), point(9.404169e+307,11166)), linestring( point(29065,22976), point(2.978768e+307,-11843), point(-4394,16126), point(2305843009213693952,35184372088831))))),(polygon( linestring( point(6.991326e+307,-29662), point(19979,5719), point(10634,32004)), linestring( point(-24126,-6023), point(-16083,-14083), point(23673,21516)), linestring( point(-28694,131072), point(-12117,-7927), point(-1359,-3232), point(21015,1.666886e+308)))),(multilinestring( linestring( point(20158,2222), point(18014398509481986,10741), point(26234,9601), point(-29500,27327), point(-1417,-30437), point(-15878,-5037.6621), point(30180,24249), point(16382,-2267), point(7.185251e+307,-9341.6982)), linestring( point(-31047,9.386645e+307), point( 458.5205,-27279), point(14292,-1760), point(7.188541e+307,20450), point(10143,268435457)), linestring( point(29422,25699), point(-29326,-2358.6265), point(35,23507), point(15926,24401), point(8783,8070)), linestring( point(17870,5.378089e+306), point(9.557368e+307,-29458), point(144115188075855870,307), point(-6134.5015,-21549), point(-10004,14672), point(-16827,11764), point(-7284,30189), point(23233,4639), point(-22499,7.829209e+307)))),(polygon( linestring( point(29088,21179), point(24401,19424), point(9007199254740995,20069)), linestring( point(2534,-31370), point(2,11701), point(-27070,-32068)), linestring( point(-31993,-26946), point(-25326,-6786), point(21961,5298)))),(geometrycollection( linestring( point(-13061,17373), point(24789,316)))),(point(24391,8589934592)),(geometrycollection( polygon( linestring( point(-11782,-18344), point(15054,8.114563e+306), point(-21293,-22084)), linestring( point(10170,10), point(-14521,26772), point(-24471,-4194303)), linestring( point(26300,19153), point(25544,1.425496e+308), point(28605,-6304), point(-28754,26809))),polygon( linestring( point(21212,-8570), point(4154,27448), point( 7278.8770,28130)), linestring( point(32168,32771), point(-28843,-30047), point(25617,-3442.8848)), linestring( point(-27280,-5292), point(8.467288e+307,31631), point(14691,27239), point(-25132,26336)), linestring( point(30600,11894), point(11759,1.385803e+308), point(2097156,-32710), point(3936,-15633))),multipolygon( polygon( linestring( point(-19521,-34359738371), point(1.331640e+308,22512), point(-1765,-30242), point(-8787,22102)), linestring( point(19933,27455), point(2097152,-2518.5474), point(-465,8796093022210), point(7.361768e+307,-27434)), linestring( point(-19452,2645), point(1.386740e+307,2.911260e+307), point(1.289306e+308,-12392)), linestring( point(-3054,-25477), point(-9174,21858), point(-18310,6.291218e+307), point(5341,17739))), polygon( linestring( point(-17564,6869), point(-3817,-31359), point(-8497,1.251073e+308)), linestring( point(-8444,-21268), point(-8191,-4987), point(12599,13533)), linestring( point(17828,-3585), point(18455,15124), point(68719476738,-10934))), polygon( linestring( point( 9294.9277,5751), point(19,-18333), point(-9010.6250,29804)), linestring( point(492,-30371), point(2305843009213693951,32416), point(-11967,1.015783e+308)), linestring( point(-31702,-10730), point(-6701.8203,10066), point(-5305,1.435380e+308), point(-12291,-6264)))))),(polygon( linestring( point(9.272569e+307,1099511627779), point(28184,3), point(-18661,-18324)), linestring( point( 1304.1699,21701), point(-33554432,21309), point(-20581,4947)), linestring( point(-19030,8933), point(3186,-18895), point(25332,4842), point(29458,222)))),(multipoint( point( 7960.7617,-6301), point(8.531030e+307,5518), point(-7147,30030), point(-15956,3831), point( 8478.7793,14896), point(62,-27457), point(-6926,-17907), point(-21341,6.825859e+307), point( 1735.2988,-9036), point(1.041552e+308,12839))),(multipoint( point(70368744177662,28217), point(-20132,-11500), point(-31641,-11691), point(15764,-22770), point(16008,-10814), point(9.348733e+307,-27428), point(-7214.4028, 4095.5713), point(-5180,-20992), point(-10333,29624))),(geometrycollection( linestring( point(-22474,-878), point(5963,-10247), point(22564,-1755.0166)),polygon( linestring( point(19416,27261), point(-9483,5.150795e+306), point(1.735705e+306,-12305), point(-6093,-1500)), linestring( point(29581,-17445), point(20690,5.834273e+307), point(16217,-4294967298)), linestring( point(-13177,-2019), point(7246,-22851), point(1.202188e+307,18440))),geometrycollection( multipolygon( polygon( linestring( point(26527,-17429), point(-4693,-20125), point(-26272,1791)), linestring( point(10128,-20363), point(42,1.589191e+308), point(177,134217724), point(11902,-23621)), linestring( point(26589,131071), point(-4095,-32335), point(3068, 7612.6309), point(1.317898e+308,-20780)), linestring( point(18930,28759), point(17945,5887), point(13828,9594))), polygon( linestring( point(1.751116e+308,415), point(24700,7393), point(-1980,-4566), point(-8889.8027,-16858)), linestring( point(-2197,1012), point(3603,-1), point(1048576,1.450361e+308)), linestring( point(-58,31952), point(31336,2129), point(-12271,19982), point(-28108,13506)), linestring( point(-1222,268435453), point(9223372036854775804,6030), point(665,2097151), point(6674,2.912187e+307)))),geometrycollection( multilinestring( linestring( point(17842,7579), point(21375,1.009381e+308), point(-17286,-30625), point(7.992598e+307,5789), point(12403,-30177)), linestring( point(8420,-262), point(6596,27961), point(17469,2082), point(-4442,-24997), point(16447,-28409), point(281474976710652,1.389853e+307), point(22229,-9477), point(-19028,1.621281e+308), point(1527,-21043)), linestring( point(20865,-4529), point(27428,-28530), point(-28919,20663)), linestring( point(9966,2327), point(16338,22946), point(2199023255554,9707), point(-31413,9687), point(33554432,4503599627370500), point(5,12767), point(-881,16328), point(8566,-28516), point(-9705,-4450))),point(28867,8636)),point(19248,12116)))),(linestring( point(137438953475,5903), point(-18869,32755), point(19769,-20922), point(6.964191e+307,-2664), point(6861,6666), point(27343,-10308), point(10239,-23889), point(-9636,-1073741825), point(2199023255555,-28421))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:58
insert into `test`.`t`(`a`) values (linestring( point(-4375,-23266))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:61
insert into `test`.`t`(`a`) values (multipoint( point(20099,25825), point( 1312.1543, 6721.0781))),(multipolygon( polygon( linestring( point(-18631,-26243), point(31187,-21012), point(-18837,576460752303423492), point(11087,-9797)), linestring( point(5659,-3706), point(2147483652,15484), point( 3118.2969,-12457), point(-17484,14382)), linestring( point(-568,-26160), point(12231,-26203), point(2.454006e+307,16293), point(10736,22669)), linestring( point(9.175211e+307,-24336), point(-6743,11312), point(-25907,10258))), polygon( linestring( point(24442,4193), point(-12474,-2545), point(-20322,1.189456e+308)), linestring( point(32375,-25084), point(12742,5.725112e+307), point(10615,1.397007e+308), point(-32535,11663)), linestring( point(1602,-6570), point(2019,27086), point(1.466707e+307,-3775)), linestring( point(-5612,20312), point(15164,-6263), point(-12048,30294), point(11701,-14698))), polygon( linestring( point(9568,6828), point(19895,1.174883e+307), point(4052,19999)), linestring( point(20702,-3952), point(1608,30), point(7.218531e+307,-6931), point(31270,562949953421308)), linestring( point(-24150,-7095), point(4398046511105,-28672), point(-9863.0322,-20517), point(-6588,-2319))))),(multipoint( point(-16711,9.774136e+307), point(22739,28112), point(811,1.093045e+308), point(29736,-9945), point(22051,19779))),(multipoint( point( 9607.2266,-25162), point(4572,-3437))),(multilinestring( linestring( point(-29417,10957), point(24910,4.289957e+307), point(-23060,-2510), point(20994,-22295), point(-17145,-7806), point(-31059,-2251799813685250), point(18982,-25257), point(-17763,-8442.3809), point(1697,7.206929e+307), point(20115,27415)), linestring( point(-2493,21666), point(20461,-17186), point(-7286,24212), point(4.699201e+307,-6146.6289), point(8.321008e+307,-2983), point(68719476732,6.166113e+307), point(1.707290e+307,-9367)), linestring( point(3157,10074), point(4611686018427387908,21774), point(2097154,-15616), point(22628,-27353), point(30106,-2426)))),(point(1.550383e+308,-12771)),(multipoint( point(-8677,32099), point(4421,22218))),(geometrycollection( linestring( point(-8982,2.107591e+307), point(-15305,19119), point(7632,23323), point(137438953474,-19683), point(-1011,9447), point(23770,-19293), point(-30490,1.761261e+308), point(288230376151711745,3)))),(point(-19815,1.762828e+308)),(multipoint( point( 9883.0098,-5333.0884), point(-7532,4194302))),(point(-30496,10957)),(multipolygon( polygon( linestring( point(10134,-20958), point(-31382,-27762), point(-18532,1.411912e+308)), linestring( point(-14726,13472), point(-16961,25192), point(19637,24696)), linestring( point(-9107,19913), point(12519,29082), point(-3048,1345), point(13674,27964))), polygon( linestring( point(19895, 2765.0254), point(13980,4359), point(1.035745e+308,-25517)), linestring( point(2147483644,31955), point(-5,8697), point(-11614,-18703), point(30038,-30169)), linestring( point(31597,22684), point(2754,-21575), point(3110,1.470977e+308)), linestring( point(-4210.2842,10194), point(-14699,9221), point(1.295948e+308,1152921504606846978), point(-5866,-30595))), polygon( linestring( point(-19,24627), point(29851,510), point(-27380,-4541)), linestring( point(-10991,-961), point(14055,21224), point(1.741254e+308,7810), point(1595,31629)), linestring( point(-7043,-31941), point(-18118,3356), point(16777219,19977), point(7192,-35184372088836))), polygon( linestring( point( 7825.0020,2.449411e+307), point(9097,-27320), point(-7371,447), point(-4435,5950)), linestring( point(21190,30199), point(-2199023255554,-32195), point(274877906943,-10791)), linestring( point(-16575,12826), point(22097,-4629), point(-9381,-23481))))),(linestring( point(-25910,-18968), point(3569,288230376151711742), point(7257,17471), point(4154,-9082), point(-11934,21995))),(geometrycollection( point(7843,10465),linestring( point(18907,-9398), point(1.090924e+307,7600), point(-17604,31295), point(19976,-22247), point(-16219,-3899), point(-10974,20365), point(-22186,-27884), point(-6085,-978), point(1048576,-1492.8330), point(30221,1.765929e+308)))),(multilinestring( linestring( point(4433,6.667219e+307), point(32262,26020), point(9.496312e+307,15536), point(-25936,9599)), linestring( point(1395,-1277), point(-6374,16744), point(-9691,-5984), point(-4590.1890,-68719476734), point(25708,11170)), linestring( point(6477,1.064001e+308), point(-12946,24388), point(-248,-22265), point(23460, 4563.5947), point(-11208,-18280), point(5800,10569), point(131071,20886), point(16388,12091)))),(linestring( point(9297,4781), point(5,-7444), point(-268435452,-19062), point(7183,-2369), point(-562949953421315,9223372036854775812), point(-16460,-8455), point(22670,6), point(7.721259e+307,35184372088834), point(27774,2294), point(24334,1.711725e+308))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:63
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-23337,-12272), point(-27447,6778), point(-12609,-16380)), linestring( point(3,-7964), point(7.165316e+307,-6837), point(20283,6574), point(25966,-21213)), linestring( point(9009,23630), point(1.247680e+308,-14568), point(-4093,-8839))), polygon( linestring( point(32279,21561), point(-9513.9512,-21614), point(3685,-29781)), linestring( point(-15145,-8658), point( 6476.2578,9.963508e+307), point(-8796093022212,7.591043e+307)), linestring( point(-23625,16863), point(3165,23024), point(32669,19377)), linestring( point(-2442,1.489021e+308), point(19969,-144115188075855873), point(28480,-16442), point(-27857,11429))), polygon( linestring( point(-27546,-11886), point(14806,-29068), point(4093,5204), point(4211,-709)), linestring( point(26685,-6732), point(-9839,-17941), point(29223,10373), point(14124,-1364.1709)), linestring( point(6.775880e+307, 4375.4766), point(6465,-5402), point(1,13267), point(3930,1.032548e+308))), polygon( linestring( point(-214,-15018), point(-28156,-6422), point(-15067,-12738)), linestring( point(-30349,-3054), point(10098,26897), point(-29831,-14646), point( 2899.1914,13057)), linestring( point(25386,2977), point(-31125,-8550), point(12363,-21951), point(14025,28337))))),(point(-3170,17314)),(linestring( point(31499,-524288), point(-9202,6747), point(-27171,-1054), point(-12180,36028797018963964), point(14129,20607), point(17824,6593), point(19266,1.929827e+307), point(6191,-27315))),(multipoint( point(-19947,-2050), point(-23442,18549))),(point(6258,21564)),(multipolygon( polygon( linestring( point(4436,31019), point(1508,-12439), point(1714,-7688)), linestring( point(25713,30787), point(-268435459,-23030), point(17430,18798), point(7210,-13257)), linestring( point(23484,-7794.3140), point(-29783,-4025), point(15603,-21557)), linestring( point(-9472,6516), point(-14590,-2794), point(-28411,22380), point(-679,-21147))), polygon( linestring( point(5771,-24508), point(17904,2876), point(4.971926e+307,8), point(12510,1536)), linestring( point(3259,23254), point(-31933,7922), point(17324,9348)), linestring( point(32388,29847), point(-13363,-31649), point(2.113341e+307,15327))), polygon( linestring( point(8388608,-18740), point(27168,-14452), point(-18976,-19192), point(-18226,252)), linestring( point(7361,11693), point(-21789,21296), point(-226,-19245), point(-12,3968)), linestring( point(22002,27489), point(9801,4060), point( 6725.4883,-22936), point(-22658,1966))), polygon( linestring( point(1.648314e+308,-72057594037927932), point(-26144,30254), point(-778,-2570), point(-18043,-6232.3320)), linestring( point(27207,-16166), point(-3529, 8846.7363), point(25108,-16088), point(21594,-19049)), linestring( point(23404,65537), point(8998,7580), point(6149,19298))))),(linestring( point(3476,-5382), point(13497,-4174))),(multipolygon( polygon( linestring( point(18646,14562), point(-32043,288230376151711742), point( 3252.6270,-4906)), linestring( point(22659,-11848), point(31246,13103), point(-24232,21030), point(1676,826)), linestring( point(-20780,-1474), point(31559,32765), point(-9033,8976), point(1.379899e+308,-7515))), polygon( linestring( point(-4670,14860), point(-10413,24842), point(-25345,11872)), linestring( point(549755813890,9.524672e+307), point(-19043,-18018), point(13742,26869)), linestring( point(2,24992), point(10773,1024), point(-4098,1.771634e+308)), linestring( point(-868,-23113), point(721,-25561), point(22637,-4509))))),(multipolygon( polygon( linestring( point(3441,1731), point(-28978,-6606), point(23753,17459), point(9722,27357)), linestring( point(-22623,-22097), point(29092,16777215), point(16737,26538)), linestring( point(7915,-25613), point(-23186,2768), point(4398046511107,-24818))), polygon( linestring( point(-901,23064), point(-4094,-21805), point(-30601,4483)), linestring( point(-10680,-26935), point(-19790,25324), point(2.059568e+307,2251799813685246)), linestring( point(35184372088834,-15039), point(-20340,-17178), point(1.942402e+307,-13143), point(-22790,3463)), linestring( point(-12925,24750), point(27376,-6225), point(-1309,-12109))), polygon( linestring( point(8388611,22127), point(-32018,4206), point(19455,-425), point(28566,28059)), linestring( point(-31034, 142.0469), point(2326,1125899906842620), point(4907,26533), point(-30074,-3057)), linestring( point(7582,15969), point( 1878.4395,32769), point(14022,-26893))), polygon( linestring( point(-5878,-17824), point(20414,1.673634e+308), point(5213, 8708.6602)), linestring( point(7062,28109), point(5404,-3204.1289), point(-14246,11657), point(-5198.0747,15977)), linestring( point(-12311,29944), point(14417,9460), point(30431,-994), point(-2919,30101))))),(linestring( point(32766,32019), point(-3541,137438953468), point(-441,-26689), point(23856,14402), point(-26218,-1140), point(1.280365e+308,23407))),(multilinestring( linestring( point(-15353,-14176), point(14085,-11578), point(4503599627370498,21291), point(4211,9887), point(-19511,16209)), linestring( point(-3192,13882), point(-12809,29402), point(1.214422e+308,-15872), point(18509,29875), point(-23169,12150), point(4777,-2), point(-21663,8445), point(-22994,-13546), point(2814,-18219), point(-32741,8388612)), linestring( point(-23535,-6593.2656), point(-29572,-12491), point(19919,-32464)), linestring( point(-8337,1.510495e+308), point(-7037,28239), point(30470,28318), point(1.115215e+308,15546), point(9223372036854775807,14515), point(5.589157e+307,-5418), point(-9961,1.081860e+308)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:65
delete from t where a ='32767'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:69
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(144115188075855871,-16181)), linestring( point(-16945,-14094), point(13054,1.175868e+308), point(7052,-29471), point(18347,68719476734), point(29340,-30315), point(-24109,1.186745e+308), point(5.396248e+307, 7053.8965), point(14377,-18055)))),(multipoint( point(26698,3.350490e+307), point(-24696,-5717.2358), point(4562,-14381), point(18167,4015), point(-24592,-29152), point(8796093022206,-734), point(12942,-6563))),(multipolygon( polygon( linestring( point(-13278,-27502), point(23196,-5018), point(-4687,-24829)), linestring( point(-6751.6348,14686), point(1799,1048579), point(-24113,21271)), linestring( point(23527,-1959), point(-20122,26238), point(27831,15749), point(7303,-18429))), polygon( linestring( point(-11688,-32289), point(-29641,-20255), point(-421,-21413)), linestring( point(1.097825e+307,-5263), point(-32681,5518), point( 1896.5166,4503599627370494)), linestring( point(31575,32375), point(28782,-2277), point(14238,-20354)), linestring( point(8388605,-6881), point(-22842,21448), point(-19560,-6316))), polygon( linestring( point(-27897,16383), point(21026,8734), point(-9489,-20123)), linestring( point(4352,22842), point(27088,-29235), point(-14719,14324), point(16467,-21636)), linestring( point(-32315,1.150011e+308), point(-7888,8589934594), point(-5605,18970)), linestring( point(-21949,18554), point(3965,1.220912e+308), point(18446744073709551614,-18554))), polygon( linestring( point(28400,-25075), point(144115188075855869,-31964), point(25911,2771)), linestring( point(-28579,28682), point(27249,-8035), point(22237,-6656)), linestring( point(18446744073709551613,-3870), point(-8306.7031,32133), point(-13288,4398046511102), point(-24046,-30709))))),(linestring( point(-31336,-20324), point(12280,23301), point(27252,18567))),(point(-7122,-699)),(multilinestring( linestring( point(5.868960e+306,-5744), point(-15479, 999.1475), point( 39.5342,-20451), point(9.933584e+307,27111), point(16777218,16183), point(24415,26953)), linestring( point(9.318961e+307,-17741), point(562949953421314,-5006), point(-28145,28225)), linestring( point(-10864,27650), point(-11119,-25513)))),(point(11126,-19182)),(polygon( linestring( point(70368744177663,21727), point(7.472969e+307,7658), point(-9899,8615)), linestring( point(-4818,31768), point(9266,28268), point(23681, 9316.7285), point(6676,-26858)), linestring( point(-22115,17592186044413), point(288230376151711746,3834), point( 6635.3750, 8987.4883), point(-18186,-32219)), linestring( point(-12248,18319), point(1.344126e+308,-7902), point(27346,32462), point(23536,-3333)))),(point(-22216,-11342)),(multilinestring( linestring( point(-6026,0), point(-3518,20907)), linestring( point(-4202,1.620483e+308), point(11169,-31350), point(5, 3146.8994)), linestring( point(-5841.8516,-32764), point(16520,-29202), point(547,-6103), point(1.747344e+308,7624)), linestring( point(9.316665e+307,-8854), point(6971,-24026), point(-5102,29957), point(1.116617e+308, 5047.5342), point(3.974591e+307,5090), point(-10162,1152921504606846980), point(131069,-4611.6509)))),(point(1265,-27855)),(point(1.578594e+308,14143)),(linestring( point( 8160.6152,-31905), point(21029,25552), point(19741,1.151306e+308), point(1.738835e+308,5498), point(1.328995e+308,-23240), point(-9398.6992,4294967297), point(-25922,-2968))),(multipoint( point(-11200,6.639596e+307), point(-32747,5080))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:70
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(11357,-31532), point(9914,-26999), point(8546,28384), point(-36028797018963965,16777213), point(-31138,35184372088831), point(4294967295,34359738369), point(-29421,-4503599627370495), point(24722,576460752303423491)), linestring( point(-1252, 3304.6836), point(11851,-32379), point(-7602,6.139910e+307), point(-4502,2056), point(14836,524286), point(4518,32250), point(1,12965), point(15539,-18761), point(-789,7871), point(24563,1076)), linestring( point(-15759,-22368), point(-463,1.296903e+308), point(8.775686e+307,8.995493e+307), point(8435,-27674)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:71
insert ignore into `test`.`t`(`a`) values (linestring( point(-213,23655), point(3.235976e+307,-31838), point(4611686018427387902,7458), point(-1783,18403))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:72
delete from t limit 1  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:74
insert ignore into `test`.`t`(`a`) values (geometrycollection( polygon( linestring( point(-20127,25167), point(21748,5344), point(-30321,1.185976e+308), point(25096,-19355)), linestring( point(-14480,-21201), point(23015,576460752303423489), point(20322, 8194.2324), point(-14300,1.035917e+308)), linestring( point(17592186044414,6.456911e+307), point(1.544769e+308,-10490), point(721,-31745), point(23521,1130)), linestring( point(-10363,22901), point(-29405,1.717920e+308), point(-11879,-17968))),point(-13227,25061))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:76
insert into `test`.`t`(`a`) values (linestring( point(-23582,8411), point(24303,-24526), point(3.835621e+307,21861), point(1.243593e+308,19906), point(16384,346))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:77
insert ignore into `test`.`t`(`a`) values (multipoint( point(11556,1.124900e+307), point(-14409,14514), point(1.420397e+307,-16109), point(1.896489e+307,24466), point(26212,20919), point(-25838,-26667))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:78
select   a from t where a =32767  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:79
insert ignore into `test`.`t`(`a`) values (multipoint( point(-9606.7031,2251799813685247), point(25457,-8763), point(18701,-15904), point(134217726,-15388), point(-28887, 7384.7969), point(-11388,1.592723e+307), point(32270,-28021), point(549755813888,8.128385e+307))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:80
insert ignore into `test`.`t`(`a`) values (multipoint( point(6311,-2051), point(130,13219), point(20180,8388607), point(1152921504606846980,-9363.6152), point(20997,14658))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:82
insert into `test`.`t`(`a`) values (linestring( point(-27838,13526), point(10917,-317), point(20667,-3726), point(-18237,1.483889e+307), point(-25536,2651), point(1.409658e+308,10935), point(26838,131073), point(-11059,17592186044419), point(-10890,7888), point( 6126.0605,-30327))),(multipolygon( polygon( linestring( point(15814,-2074), point(28183,20090), point(5.714494e+307,24185)), linestring( point(27099,-19181), point(8881,6449), point(25914,18382), point(-144115188075855872,-22919)), linestring( point(1.651989e+308,-732), point(3.728406e+306,-4503599627370494), point(28397,25104)), linestring( point(3663,26424), point(32514,1.943901e+307), point(-18796,-16564), point(-12558,3.009789e+307))), polygon( linestring( point(-15285,-5111), point(4894,-27432), point(23809,-6186), point(31526,18534)), linestring( point(28903,-4091), point(-27087,-27624), point(-16740,16716), point(-18521,-28144)), linestring( point(23760,-18183), point(8664,1.598985e+308), point(25053,1.087349e+308), point(-5273,1.854584e+307)), linestring( point(16744,31641), point(-4092,28685), point(-4625,27405))), polygon( linestring( point(-20187,10757), point(22577,28871), point(1.324033e+308,-24570), point(-28716,2379)), linestring( point(8215,-26067), point(-151,-25848), point(26645,2097153)), linestring( point(7389,-28481), point(5.073933e+307,22808), point(8616,-21578))), polygon( linestring( point(31488,18887), point(-30851,13048), point(6592,-28755), point(1867,20051)), linestring( point(1125899906842624,-16890), point(1.025253e+308,-4141), point(17935, 3577.9482)), linestring( point(63,1.638374e+306), point(-26100,32166), point(-19002,2879), point(-373,18074)), linestring( point(7416,-10295), point(4579,-6345), point(1783,13627))))),(multilinestring( linestring( point(-2044,-19538)), linestring( point(24412,-5243), point(-21591,4706), point(-25282,29505), point(8532,18911), point(17295,20242)), linestring( point(-1787,-14782), point(-28808,22632), point(17624,-6027.3818), point(19691,-26231), point(-5858,-17120), point(32645,9.615822e+307)))),(multipolygon( polygon( linestring( point(-26398,-16900), point(12825,-31789), point(-13876,-21206), point(19785,18306)), linestring( point(-11177,25912), point(20415,3060), point(-13220,28228), point(-3678,7.252590e+307)), linestring( point(4603,8682), point(25255,-28186), point(13759,-700), point(-18007,9294)), linestring( point(8406,12316), point(-29685,1.614452e+308), point(26370,-1293), point(18567,-21336))), polygon( linestring( point(-20957,-29011), point(-5297.7144,20816), point(-12721,16533), point(8509,9963)), linestring( point(-8380,7649), point(13303,1.286712e+308), point(13195,29629), point(-27189,21890)), linestring( point(-23627,-5709), point(-20712,-1839), point(2.188517e+307,-31011)), linestring( point( 1240.5654,-2595), point(-6281.4902,-17806), point(17804,-17124))), polygon( linestring( point(-20463,7390), point(17390,-21241), point(-14637,3924)), linestring( point(-867,-16925), point(4731,1.284174e+307), point(11137,5.853828e+306), point(-2454,-6753.8506)), linestring( point(28825,-19916), point(-26870,-1395), point(1568,2199023255548))), polygon( linestring( point(-5898.3955,-639), point(1.167799e+308,-15641), point(-8608,2.915601e+307)), linestring( point(-11452,26370), point(9223372036854775807,12168), point(16125,-11531), point(-24002, 8760.1113)), linestring( point(-3138,1.355034e+308), point(34359738364,7721), point(-525,-8589934588), point(3.746438e+307,-5569)), linestring( point(-19604,-26973), point(27870,-4540.4985), point(4194300,-17148))))),(polygon( linestring( point(-19242,-10891), point(-600,-8253), point(1.065875e+308,2423), point(-3926,4010)), linestring( point(4022,1.780660e+308), point(22472,20722), point(24236,12741), point(70368744177665,-3635)), linestring( point(-12630,1.666302e+308), point(5531,23341), point(25980,-10333), point(-16993,-19441)), linestring( point(8382,-18667), point(1.141652e+307,18949), point(17413,10445)))),(multipoint( point(22460,20935), point(16312,68), point(268435454,9.681907e+307), point(-15974,10055), point(-12096,-24980), point(17171,1.020322e+308), point(15919,-16014), point(-3665,-25884))),(linestring( point(-5764,18770), point(-30567,-22910), point(-3059,16104), point(-13463,1.512598e+308), point(-14262,23221), point(-21769,-18939), point(29196,28348), point(-23438,-22075), point(14318,-11214))),(multipolygon( polygon( linestring( point(-22806,15816), point(140737488355327,-28969), point(-2706,4360), point(31619,1869)), linestring( point(7.720256e+307,30287), point(137438953476,30219), point(15170, 8726.8438), point(1021,-24172)), linestring( point(-23872,0), point(-706,-20854), point( 3406.7598,8388606)), linestring( point(536870916,1.502769e+308), point(-14916,9245), point(-8701,16806), point(-22675,137438953473))), polygon( linestring( point(32749,-2305843009213693955), point(-15780,9415), point(1.610512e+307,4309)), linestring( point(11529,15288), point(-9079,-15721), point(-26840,-15752), point( 8502.4238,-1357)), linestring( point(3345,-7484), point(20765,3031), point(1125899906842628,-7562), point(3000,-14548)), linestring( point(18346,-5875), point( 1773.9531,14748), point( 2887.7666,-9007199254740991), point(-14536,1.319345e+308))), polygon( linestring( point(9860,-11088), point(-27472,1140), point(-18536,20099), point(14412,-22854)), linestring( point(-11664,2.988521e+305), point(-6527,1.725673e+308), point(1073741827,1.498001e+308)), linestring( point(2305843009213693949,31234), point(1.450793e+308,6.271780e+307), point(11968,16575)), linestring( point(7560,11223), point(2534,1.243299e+307), point(5726,21946), point(24242,162))), polygon( linestring( point(576460752303423485,-516), point(2097155,19004), point(-24259, 2646.2852)), linestring( point(1073741823,5914), point(17592186044413,-13497), point(-5842,1.435480e+308), point(26227,25349)), linestring( point(10294,24927), point(6679,-21335), point(14391,-1235), point(-31993,23008))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:84
select sql_small_result a from t where a ='1' and a ='2015-01-01'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:86
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(1.027688e+308,67), point(30046,12590), point(1073741825,-28836), point(566,-25913)), linestring( point(9557,7625), point(15915,9.640865e+307), point(-19,12670)), linestring( point(-27490,1.742287e+308), point(9.835748e+307,23957), point(30214,3.236990e+307))), polygon( linestring( point(-9341,6816), point(2754,2251799813685249), point(8226,-24079), point(-20367,-4374)), linestring( point(6385,14504), point(10370,-25301), point(64,14640), point(-25246,6815)), linestring( point(18942,31088), point(-10189,29754), point(-8890.0137,27961))), polygon( linestring( point(-2357,-24464), point(5.567626e+307,-8342), point(-3534,8640)), linestring( point(-13748,-29209), point(16053,-5916), point(-24975,29501)), linestring( point(-23217,32400), point(12914,-10185), point(20762,7.323668e+307), point(-18914,-26143)), linestring( point(7051,22891), point(1.461444e+308,1.467244e+307), point(-8936,-11525), point(32161,-11881))), polygon( linestring( point(21447,18405), point(1.207121e+308,30523), point(1.035015e+307,-31878)), linestring( point(5755,1.725000e+308), point(1608,-12802), point(-12215,16924)), linestring( point(747,10901), point(14025,-7230), point(16480,-16053), point(-7873,27757)), linestring( point(-29115,21665), point(20450,-32306), point(14406,23296))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:87
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(30857,-27704), point(65534,15313), point(1048577,16866), point(-29506,21492), point(1.289073e+308,20124), point(-17998,-16608)), linestring( point(8445,-9865), point(22519,-7587), point(128,-19647), point(7.965349e+307,10197), point(70368744177663,6935), point(23010,5736), point(14532,22717)), linestring( point(26150,-23789), point(14409,-23025), point(5961,67108864), point(-576460752303423489,-26680), point(14076,27233)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:89
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(1.169079e+308,-3112.7305), point(-32249,9007199254740992), point(1073741821,21070), point(134217732,-25693), point(16071,-29166), point(-6930,17095), point(5.077071e+307,19317)), linestring( point(339,-10601), point(-17288,1206), point(153,9.509475e+307)), linestring( point(-2360,-9302), point(8,-13905), point(30054,1495), point(20577,-25674), point(-30957,7.345575e+307), point(2190,19104), point(-5835.0898,1529)), linestring( point(-5654.2329,13608), point(22339, 348.5693), point(-24573,25142), point(23979,538), point(-23247,-18133), point(-22993,-24633), point(1099511627778,-2980)))),(multilinestring( linestring( point(20450,-32349), point(6145,1073741824), point(31599,-28595)), linestring( point(16387,8796093022205), point(-7285,5414)), linestring( point(2623,17768), point(-14363,2.967706e+307), point(9007199254740995,-1762), point(-9517,19032), point(20097,10436), point(-10816,-19995), point(-10027,-7373), point(1153, 3611.1641)))),(linestring( point(-6834,27998), point(-8992,30428), point(-27069,4.546200e+307), point(-15827,-6737), point(2045,14108))),(linestring( point(19929,2305843009213693955), point(2297,-7744.9346), point(-1099511627772,1.603560e+308), point(-13266,1048573), point(-26038,-22149), point(28874,-23305), point(-22669,-24444), point(-32477,7.855385e+307))),(geometrycollection( multilinestring( linestring( point(17661,-26718), point(10611,-14143), point(10055,6.623929e+307), point(-21833,24), point(-274877906945,-29016)), linestring( point(-18165,-29470), point(-1113,20678), point(27010,-13056), point(-13854,20389), point(-36028797018963968,13312), point(-262147,20), point(11105,4398046511103)), linestring( point(-26240,9.883262e+307), point(-22504,3963), point(-9365, 2040.7568), point(-20920,35184372088828), point(21047,-19152), point(-14829,19205))),point(30134,1073741823))),(multilinestring( linestring( point(-6192.5952,31858), point(-13999,7460), point(2634,-27346)), linestring( point(-29492,1.668106e+307), point(26152,15973), point(-6655,25626), point(-14255,12528)))),(point(30394,25844)),(multilinestring( linestring( point(21913,5107), point(-16729,-9130), point(-6075.2134,-9112.0020), point(15314,32255), point(137438953469,-12229), point(-13862,-12713), point(-22607,34359738364), point(4557,32185), point( 6004.1670,6039)), linestring( point(12018,1.010492e+308), point(9191,4.978183e+307), point(1152921504606846978,33554431), point(7202,-11847), point(1.474276e+308,-29808), point(3.849747e+307,-11312), point(17757,-31855)), linestring( point(8193,4970), point(-70368744177662,12284), point(19901,9226), point(18558,8.124925e+307), point(-803,65), point(13772,-6000), point(5.519694e+307,4140), point(4398046511108,3019)))),(multipolygon( polygon( linestring( point(-10684,31875), point(7.070106e+307,-2061), point(-31503,-21984), point(18214,15124)), linestring( point(1713,-19529), point(15207,11067), point(2.119990e+307,-5898.8745)), linestring( point(-12979,2305843009213693952), point(-16384,-11707), point(8535,-19871), point(-7999,7427))), polygon( linestring( point(-15482,-27277), point(-1048575,-2147483644), point(21548,268435452), point(28900,-27521)), linestring( point(-17197,18130), point(15827,-15485), point(-1711,-3604.6035)), linestring( point(-25042,17647), point(-21974,7.440484e+307), point(17102,-32120), point(4503599627370492,-28964))), polygon( linestring( point(21956,22304), point(-21724,-9775), point(19321,23297)), linestring( point(3704,23018), point(14961,14336), point(30840,3834), point(8.609247e+307,-32264)), linestring( point(-31774,22358), point(10342,28645), point(-11610,-14725), point(31243,-1364)), linestring( point(26708,31063), point(22083,30110), point( 1735.9414,10))), polygon( linestring( point(-29434,30852), point(-6429,12824), point(-2649,2251799813685251), point(-1634,-16327)), linestring( point(-9007199254740996,31720), point(25385,-29155), point(-684,-2955)), linestring( point(29942,30094), point(-15170,4.118098e+307), point(30144,14765)), linestring( point(1099511627776,28393), point(-26517,-2766), point(4.587882e+307,7.324901e+307))))),(multipoint( point(10741,17685), point( 2452.5674,19364), point(-20428,-8698), point(18203,-13632), point(11645,65536), point(26074,22058), point(4891,262148))),(linestring( point(27708,-10668), point( 5042.4883,11714), point(20130,-10901), point(5223,-1651), point( 4352.5313,-9702.3125), point(-26253,29318))),(multipoint( point(2097148,24671), point(15983,36028797018963972))),(point(20783,-281474976710659)),(point(-29969,3691)),(polygon( linestring( point(7936,-18166), point( 3233.6074,576460752303423484), point(-17855,12456)), linestring( point(281474976710654,15247), point(-30774,28204), point(-25775,-12929), point(27743,30173)), linestring( point(-4,1.182376e+308), point(14362,-28478), point(1.557885e+308,17063)), linestring( point(-4718.4966,2318), point(7.259340e+307,4747), point( 1122.5605,3481), point(9110,2708)))),(linestring( point(9.582742e+307,-8212.7256))),(point(-24657,-17542)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:90
insert ignore into `test`.`t`(`a`) values (linestring( point(-4133,20661), point(32513,-1880), point(28103, 2524.9980), point(32264,508), point(-8121,9017), point(28611,8121))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:91
insert ignore into `test`.`t`(`a`) values (multipoint( point(22800,-6537.8008), point(-4910,13820))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:94
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(-24549,11758), point(-1640.0645,-22787), point(5.455494e+306,-20705)), linestring( point(18191,-13284), point(18702,1.655242e+308), point(65533,17494), point(31994,13488)), linestring( point(1.353942e+308,1.259937e+308), point(-28278,-26133), point(129,11706))))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:96
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-5455,-7549), point(-32211,16611), point(8800,19847), point(-17592186044413,23460)), linestring( point(2822,1.249732e+307), point(31290,-4908), point(18836,-25445)), linestring( point(8195,-23845), point(-28709,22938), point(-16988,-6672)), linestring( point(-7131,-4194300), point(13494,-13798), point(-19413,-2677))), polygon( linestring( point(23055,16541), point(-30872,1011), point(-32037,1.314784e+308)), linestring( point(16387,1125899906842622), point(1.332223e+308,14135), point(1.217171e+308,5966)), linestring( point(-17716,1.079995e+308), point(2853,1.107437e+308), point(13685,8567))), polygon( linestring( point(-32622,-6224), point(-29893,93), point(10526, 5936.0479), point(17850,31385)), linestring( point(5209,8201), point( 2458.3672,9.663462e+307), point(-3546.8975,19323)), linestring( point(7.060268e+307,-6289), point(1.465085e+308,-4217), point(6414,-24613), point(23249,-12506))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:100
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(-5987,-32537), point(-4923,562949953421314), point(26274,-22082), point(21952,-4109), point(562949953421310,2951)), linestring( point(28031,-24455), point(-28159,-16144), point(438,12347), point(21924,17839), point(23498,-19324)), linestring( point(2305843009213693951,-31370)), linestring( point(-19135,7.791900e+307), point(536870911, 9948.7168), point(-13295,31219), point(4850,-30878), point(18166,-9399), point(-13346,-12104), point(-27360,1.343588e+308), point(-31978,-18561), point(-1508.4531,-3638), point(-18735,-25880)))),(polygon( linestring( point(7593,20426), point(-4846,-8759), point(-25354,1.085709e+308), point(-116,-3642)), linestring( point(67108860,972), point(-32138,-7322), point(27369,11156), point(-299,29749)), linestring( point(2961,-22004), point(3155,-12644), point(30986,-26754), point(-7861.0532,14402)), linestring( point(-25164,25307), point(562949953421310,-21023), point(-782,1.772962e+308), point(-12583,-9375)))),(multipoint( point(32771,-18480), point(23005,28159), point(11069,1.386408e+308), point(-4680,12260))),(geometrycollection( geometrycollection( linestring( point(-23953,-23414), point(25940,4.706773e+307), point(16777216,23402), point(4.139357e+307,-20561), point(2879,3051), point(27338,13020), point(1.157474e+308,-11478), point(-664,-12474)),polygon( linestring( point(1.282253e+308,18053), point(7.816342e+306,-26190), point(-15233,-26298)), linestring( point(16980,-15391), point(949, 7093.7070), point(12135,1592), point(-8658.3164,-31328)), linestring( point(19475,17280), point(-22287,-26767), point( 2430.0518,1.451766e+308), point(-22009,15433)), linestring( point(1426,-6498), point(12365,20258), point(-30487,-14897))),polygon( linestring( point(5.996312e+307,9894), point(4920,-31939), point(576460752303423487,15949), point(1021,1.467496e+308)), linestring( point(6640,15822), point(-8180.6558,-2570), point(22709,-2408), point(-10444,23216)), linestring( point(-4866.6714,-13821), point(-25523,72), point(11811,-6563)))))),(multilinestring( linestring( point(32660,9526), point(-18797,-9399.9463), point(-22141,32344), point(31014,-5937), point(-12185,-29157), point( 2637.2842,-21657), point(-7038,28669)), linestring( point(34,23438)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:102
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(13229,13022), point(-13614,-22961), point(-21161,-8367), point(-2385.3594,-17367), point(-25087,36028797018963970)), linestring( point(-17,-23892), point( 5230.8115,25919), point(6171,-24701)), linestring( point(8581,-28), point(30235,4992), point(-10131,30065), point(19845,-33554430), point(-21395,-23487), point(-24275,-18811), point(1413,24773)))),(geometrycollection( multipoint( point(19830,-16966), point(-14229,9.728117e+307), point(68719476738,70368744177666), point(-7454.9824,-12002)),multilinestring( linestring( point(-12535,15722), point(-20375,9007199254740988), point(-12768,2045), point(15866,-15526), point(-5,-131069), point(7.840950e+307,5678)), linestring( point(10013,-13241), point(1.690099e+308,-4171), point(549755813889,-8160.2852), point(-8873,-30), point(-24815,5670), point(-4549,23068), point(3781,3590), point(28883,-24982), point(31428,-8732), point(-22766,15595)), linestring( point(-17989,16890), point(1.165187e+308,-15620), point(8192,1.081512e+308), point(-32759,28574), point(-8964,1.446862e+308), point(-123, 2431.3965), point(-16921,19690), point(17023,-5882))),polygon( linestring( point(-19307,25078), point(1800,-27123), point(-6701,13937)), linestring( point(18014398509481984,-20912), point(1.068096e+308,11656), point(-17733,29648)), linestring( point( 2076.0352,-726), point(6951,27267), point(-1151,-16783), point(-3106,20140)), linestring( point(3491,-19283), point(23037,12321), point(23784,11332), point(-20536,-1429.3545))))),(point(2147483650,-21227)),(multipoint( point(2199023255556,26928), point(-23989,-14998), point(-25049,-1050), point(3756,29423), point(-27964,-24064), point(-25389,-2776), point(8.917216e+307, 2854.3555), point(-31582,-31955), point(21130,-25046), point(-5209,3.823574e+307))),(multipolygon( polygon( linestring( point(-7324,32743), point(-22328,30250), point(-15281,127)), linestring( point(-9653,67108861), point(-21189,6291), point(2683,1.530868e+308)), linestring( point(-21184,23552), point(-2923,-20720), point(-9797,-27669))), polygon( linestring( point(9007199254740990,-8154), point(8570,-8796093022212), point(3434,21068)), linestring( point(18014398509481980,-2123), point(-13487,32350), point(19420,11099), point( 2079.2861,-19737)), linestring( point(17435,1.774927e+308), point( 8314.9609,-22817), point(-28896,-7851), point(1.289488e+308,-3668)), linestring( point(-22580, 1240.5430), point(12385,-16387), point(32009,13699))), polygon( linestring( point(31835,26588), point(21756,-28155), point(8196,20286), point(30467,31858)), linestring( point(16995,30030), point(-21037,-21433), point(-8822,1.469117e+308)), linestring( point(-16997,1152921504606846980), point(-17402,31143), point(1.225703e+308,14565), point(29732,20403)), linestring( point(-4891.2861,-24895), point(30712,2305843009213693950), point(9.968122e+307,26148), point(-4175.1050,-26988))), polygon( linestring( point(16076,274877906947), point(6376,11871), point(-3133,32768), point(16274,11057)), linestring( point(-24677,-8526), point(1.129784e+308,-21204), point(-18658,281474976710654)), linestring( point(1.718807e+308,8.927911e+307), point(-11633,9.867194e+307), point(1099511627777,16060)), linestring( point(10118,5363), point(28603,-23001), point(-21741,4.904785e+307), point(-11705,-18620))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:105
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(23486,24297), point(1129,-22660), point(25733,2104), point(15072,8589934596)), linestring( point(2305843009213693949,-25196), point(-8943.5859,-14079), point(-2505,4529)), linestring( point(-22236,3610), point(-6527,23356), point( 7362.6855,18030)), linestring( point(6185,19685), point(7041,11349), point(-21716,5.340255e+307), point(28660,-1317))), polygon( linestring( point(-4478,20757), point(-9198,32573), point(-8447.3340,31)), linestring( point(-3084,65533), point(-4239,3.227191e+307), point(27398,5.763677e+307), point(31808,-10589)), linestring( point(-6432,5.818039e+307), point(15885,-626), point(-27606,19598)), linestring( point(1.647018e+308,1.067926e+308), point(-22469,137438953472), point(-17756,32766), point(-3000.0391,8298))), polygon( linestring( point(-1531,1.060705e+308), point(5328,13912), point(31783,-29417), point(26425,134217731)), linestring( point(-7979,3783), point(-23249,7.789943e+307), point(-31679,19585)), linestring( point(-3233, 4859.2471), point( 9356.9336,-20813), point(-5967,30186)), linestring( point(-1908,4.342409e+307), point(10448,18868), point(11206,-3767))), polygon( linestring( point(68719476734,6628), point(-4637,-16654), point(-1121,32413), point(11031,16777214)), linestring( point(460,-13370), point(1.793269e+308,11358), point(36028797018963966,28005), point(23960,7732)), linestring( point(1.622722e+308,-28897), point(7.228248e+307,-5833), point(-18658,-6872), point(-17581, 3075.8457))))),(multilinestring( linestring( point(24447,14665), point(-32034,-28730), point(23446,-27927), point(1.450672e+308,1.363893e+308), point(-16743,2481), point(-19240,-2652), point(22826,-28811), point(-4165.6123,28108), point(3893,1.480791e+308), point(8388607,5969)), linestring( point(6152,-28528), point(24800,-8234), point(2.221066e+307,-10704)))),(multipoint( point(-22155,1116), point(15424,-30397), point(-1519,-6231), point(10083,-3258), point(6396,-675), point(17523,9.542759e+307), point(1418,-5377.4209))),(geometrycollection( multipolygon( polygon( linestring( point(11649,-24443), point(19015,31187), point(6.621224e+307,-13331), point(-22911,-2798)), linestring( point(-9229,-21923), point(29248,19532), point(25895,-31030), point(738,1623)), linestring( point(18696,-7715), point(19282, 8598.0918), point(-12336,-25399), point(-14116,21303))), polygon( linestring( point(28422,-9668), point(-9929,18057), point(31610,5.828656e+307), point(140737488355332,-15592)), linestring( point(7967,-25221), point(-20573,7098), point(1.050913e+308,4252)), linestring( point( 6239.3330,6491), point(-22577,4.360141e+307), point(-7373,34359738368), point(-7977,1.754932e+308)))),point(-19724,4294967293))),(polygon( linestring( point(11130,7335), point(-4412,-696), point(-7299.4546,-18765)), linestring( point(8.390665e+307,1027), point(-4986, 9144.8906), point(-24334, 3879.2891)), linestring( point(8570,18946), point(-31563,4.272983e+307), point(-13052,-14420), point(3156,-3614)))),(polygon( linestring( point(-27878,-18008), point(9563,-10839), point(-20123,25581)), linestring( point(8.394967e+307,-5537), point(281474976710657,27547), point(9110,4642)), linestring( point(26319,35184372088831), point(8.862667e+306,-31819), point(-28544,26713)))),(point(20, 9752.1895)),(linestring( point(23313,576460752303423486), point(-36028797018963969,27224), point(-188,-5087), point(3942,1.656017e+308), point(1025,-18825), point(-5433,20520), point(-5336,1), point(11466,1561), point(-23071,1.508456e+308), point(-32308,20092))),(multipoint( point(-780,-24977), point(5.251862e+307,4244), point(-24654,6619), point(-32290,12503), point(-5664,-1453), point(22177,-72057594037927934), point(-24437,-6518))),(polygon( linestring( point(-15784,-68719476736), point(-14990,3.990170e+307), point(-24029,-16382)), linestring( point(29590,7587), point(-5863,-22242), point(-9031,-22105)), linestring( point(19577,23808), point(-15388,-16681), point(-23306,12493)), linestring( point(9318,-30712), point(-19810,1.639271e+308), point(-27098,4014), point(268435454,17179869181)))),(point(20589,17045)),(point(-2619.6025,2598)),(multilinestring( linestring( point(-27298,-10052), point(1.527713e+308,32274), point(4894,-29911), point(-24094,-29407), point(1099511627778,-536870908), point(-11882,124), point(30005,13557), point(-15327,-131070), point(-9340,-30464), point(11003,-20949)), linestring( point(12717,2011), point(-255,20689), point(22921,-8589934590), point(16380,13310)), linestring( point(-26373,26740), point(4881,-5015), point(288230376151711742,138), point(4047,23436)), linestring( point(-1125899906842622,-28879), point(-9485,19934), point( 6242.3203,-29375), point(-27011,23004)))),(multipolygon( polygon( linestring( point( 6789.1641,-17616), point(2305843009213693951,9770), point(-29227,8860)), linestring( point(23277,-11589), point(8973,19197), point(26267,18446744073709551614)), linestring( point(536870915,-14719), point(1916,2883), point(26002, 8650.2969))), polygon( linestring( point(10217,12924), point(-28993,9332), point(-3762.3521,-4044)), linestring( point(4.738949e+307,-7383), point(-19363,1.365003e+306), point(3255,21236)), linestring( point(28438,-2929), point(9310,-3853), point(-18933,21479), point(-1068,-374))))),(multipoint( point(-16549,-599), point(-3094,-21670), point(22502,30444), point(-19964,-32747), point(-17118,19738), point(1.413819e+308,1.351504e+308), point(-3752,26572), point(-10786,539), point(-8609,-19883), point(-30789,-24429))),(multilinestring( linestring( point(36028797018963969,9362), point(-28277,-2022), point(2.341920e+307,1.467488e+308), point(-27420, 2305.2578)), linestring( point(-5986,14292), point(3.024911e+307,-22770), point(15199,15151), point(-26772,1.227899e+308), point(27487,21262)), linestring( point(23635,6.730049e+307)), linestring( point(30053,17693), point(-27448,9345), point(9885,-2305843009213693953), point(-15422,140737488355330), point(23148,2.366759e+307)))),(point(2841,-5306)),(linestring( point(32376,-6243), point(-852, 863.3984), point(1.507613e+308, 4854.1973), point(16421,20519), point(22905,-2199023255556), point(15323,8.728493e+307), point(132,28917))),(multipolygon( polygon( linestring( point(-26353,23908), point(1.026259e+308,17192), point(-677,31463), point(-17344,21470)), linestring( point(13777,-860), point(22348,32031), point(-18181,7121)), linestring( point(1027,32387), point(28655, 1611.8848), point(-10607,28592), point(-26277,-27660))), polygon( linestring( point(-10871,-24005), point(1972,18995), point(-729,-5250), point(-22833,8051)), linestring( point(536870911,15186), point(4398046511102,28184), point(3683,18943), point(-11217,3010)), linestring( point(2656,-1048580), point(-7222, 3887.7314), point(10934,13655), point(562949953421312,-6644))), polygon( linestring( point(-5369, 5028.9844), point(11092,14301), point(-9724,762)), linestring( point(-28068,-21227), point(-726,1.716997e+308), point(943,19924), point(576460752303423488,8909)), linestring( point(-23623,5.051158e+307), point(16140,6344), point(-26019,8364))), polygon( linestring( point(21749,6182), point(30019,576460752303423492), point(-19490,-23441), point(-2130,-27928)), linestring( point(1.430136e+308,22491), point(1.165695e+308,30322), point(-16771,-24947), point(19785,-15000)), linestring( point(33554434,-18849), point(-281474976710659,-6858), point(-28313,1.562559e+308))))),(multipolygon( polygon( linestring( point(65,-12524), point(5.164531e+307,16424), point(-21221,22642)), linestring( point(1.086004e+306,-6734), point(12241,-7803), point(22221,23468), point(17969,10252)), linestring( point(7611,4.413730e+307), point(-454,5832), point(-17017,28875)), linestring( point(2076,14211), point( 5414.2646,10911), point(-9683,-14630), point(-26791,3739))), polygon( linestring( point(9968,-1565), point(1.504883e+307,-29477), point(-2147483645,-20762), point(-1988,23870)), linestring( point(6.994709e+307,70368744177666), point(-4610.3042,12688), point(-28331,-8599)), linestring( point(-20249,32634), point(-524292,29491), point(16295,28971), point( 5185.4873,10635))), polygon( linestring( point(-21113,-1805), point(4590,5351), point(-3294,29150), point(9.383938e+307,8575)), linestring( point(1.054557e+308,-26474), point(-30811,15736), point(-8135,12415)), linestring( point(-5242,-20995), point(23197,30632), point(19456,-31089)), linestring( point(1.557616e+308,9.655816e+306), point(-32332,17179869188), point(1.112030e+307,-32728), point(1.173059e+307,-15282))), polygon( linestring( point(-31193, 814.8447), point(-9649,30107), point(-5954,7220), point(-7575,-5243)), linestring( point(-12625,-21049), point(1.575720e+308,134217725), point(1.439030e+308,-11548)), linestring( point(21474,32333), point(2156,11050), point(2623,-9707.1016))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:106
insert into `test`.`t`(`a`) values (geometrycollection( linestring( point(7165,27169), point(-6794,21275)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:108
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(1.131980e+308,6154), point(28448,-3442), point(15,1.209576e+308)), linestring( point(21223,8.214039e+307), point(-4036.7754,30351), point(-23212,15804), point(-17718,-20401)), linestring( point(32330,-23275), point(-20679,255), point(-31396,-12907))), polygon( linestring( point(15912,8796093022211), point(-11330,-27888), point(-32219,-10793), point(17277,-21128)), linestring( point(14550,-27191), point(27882,-20391), point(2836,1373), point(-23607,31242)), linestring( point(-2372.6519,17502), point(24621,-4257), point(2067,-25651), point(3.370321e+307,1.689664e+308)), linestring( point(18830,-2490), point(1000,2809), point(15545,-6937), point(-20290,134217730))), polygon( linestring( point(4.920665e+307,8155), point(-2479,268435454), point(3.752154e+307,-25488), point(1.041707e+308,-6842)), linestring( point(13983,27604), point(21478,-32114), point(-13821,1.411205e+308), point(-2337,20994)), linestring( point(-31737,-2428), point(-1622.4658,-12845), point(4.845184e+307,11337)), linestring( point(-2210,-20491), point(-28307,2375), point(131068,7.020847e+307), point(5371,32337))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:110
insert ignore into `test`.`t`(`a`) values (geometrycollection( linestring( point(-23209,-14496)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:112
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(7.403588e+307,8.793764e+305), point(4216,14353), point(2.272211e+307,-31592), point(-13339,26750), point(24246,-30483), point(-17826,-22093), point(-288230376151711740,-7513.8916)), linestring( point(14296,8.011892e+307), point(-27680,-11512)))),(point(13847,1338)),(geometrycollection( multipoint( point(-1917,9355), point(-14172,-24119), point(11876,19951), point(8434,14), point(14347,-5574.8608), point(1.409035e+308,16780), point(-12922,-9765)))),(multipoint( point(-7312,-3196), point(8950,14505), point(-15577,-22723), point(-20269,2995), point(17485,-7564), point(26099,9.984991e+307), point(-2284.9370,-29539))),(point(-19001,25434)),(linestring( point(10812,3.907089e+307), point(-19785,-3018), point(-19299,-1073741820), point(23754, 4224.3906), point(-9023.6641, 9153.7734), point(5.706092e+306,26762), point(262146,-15408))),(polygon( linestring( point(16691,13810), point(-25584,542), point(-22622,2929)), linestring( point(25825,-8219), point(1073741826,-1497), point(-6260,3671), point(4.438395e+307,5071)), linestring( point(25457,-29937), point(-22517,-27877), point(-10428,-8388607), point(-4307,20691)), linestring( point( 810.2793,6549), point(-9127,31316), point(-7469,-7403), point(-24706,-19700)))),(polygon( linestring( point(-22322,4.683878e+307), point(-9750,-16791), point(8603,-24042), point(-21368,11787)), linestring( point(5816,1.590781e+308), point(-26066,15824), point(8880,-1219), point(32012,-10866)), linestring( point(1.272381e+308,-24193), point(-18612,-524292), point(13763,8003)), linestring( point(2.686961e+307,-22011), point(13858,9.525775e+307), point(31019,-7602)))),(multilinestring( linestring( point(-24452,32768), point(-5580,24853), point(1.403727e+308,-131073), point(4.168194e+307,-519)), linestring( point(-7028,21442), point(-22849,-28829), point(-24786,13159), point(-7027,140737488355325), point(-28912,-16175), point(13596,-26913), point(-29555,-21088)), linestring( point(14403,-5258), point(-24405,127), point(-18653,4.435124e+307)))),(linestring( point(-14782,-26269), point(4136,5.692576e+307), point(-7060,23136))),(multilinestring( linestring( point(11699,21837), point(29315,9579), point(-1965.4668,-3168), point(-1825.7842,7)), linestring( point(31196,16152), point(27939,27149), point(-14613,-1048579)), linestring( point(32765,-3818), point(1789,-5967), point(-4745,3725)))),(multilinestring( linestring( point(21251,16481), point(-16330,12674), point(4294967298,-28061), point(-22385,-14831)), linestring( point(4398046511105,22009), point(3.211012e+307,-19), point(-23158,13340), point(-23396,8819)), linestring( point(33,1.570984e+308), point(34359738364,1.634421e+308), point(-26057,19981)), linestring( point(22750,-23380), point(32141,4.344759e+307), point(-10516,576460752303423488), point(27686,-2254.6514), point(18706,7.827985e+306), point(-28249,3.410242e+307), point(-1028,-344)))),(geometrycollection( geometrycollection( polygon( linestring( point(-13057,20734), point(27950,-17316), point(-3011,24219)), linestring( point(28385,-24491), point(1581,11194), point(8195,10919), point(1.589979e+308,4294967292)), linestring( point(-27951,14764), point(-11976,-32496), point(6.752849e+307,-17834), point(-11891,16939)), linestring( point(31503,-7724), point(1.661309e+308,25416), point(-11582,32765)))))),(multilinestring( linestring( point(32080,-29389), point(-10108,30172), point(-27677,-19395), point(24059,-32472), point(-262146,-21260), point(1.908140e+307,25848), point(8589934591,32509), point(-29521,4635), point(9007199254740996,-21811), point(17873,-23839)), linestring( point(20528,5235), point(31494,18590), point(-13997,17592186044420), point( 6946.9355,-72057594037927937), point(-9335,10359), point(-22932,2.345247e+307), point(-16826,25254), point(-2324.9556,12264), point(10862,-19473), point(30718,4503599627370497)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:114
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-837,-16383), point(-17844,21825), point(-12348,72057594037927932)), linestring( point(-25694,-8675), point(22210,-1212.4766), point(22569,-3904), point(-15676,-20532)), linestring( point(-23269,1098), point(15957,8.039844e+307), point(5.676437e+307, 4799.4600))), polygon( linestring( point(-31263,-23761), point(-4534,-704), point(-17726,19673)), linestring( point(19241,-7792.6929), point(3654,-11486), point(1.399594e+308,-7627.4541), point(-5858,14160)), linestring( point(-29401,5.431186e+307), point(-19242,-5774), point(14779,24249), point(-30536,-576460752303423489))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:116
insert into `test`.`t`(`a`) values (point(-23,22485)),(geometrycollection( polygon( linestring( point(1.044267e+306,24963), point(-19071,25802), point(-549755813887,-10734), point(17279,-10622)), linestring( point( 9328.4824,4294967296), point(-23561,4.078467e+307), point(12602,-4093.8726)), linestring( point(-15311,19433), point(25248,-26738), point(7365,-22683)), linestring( point(-1073741824,5816), point(10449, 7701.1680), point(32656,6150), point(2737,25366))),point(-256,-15972))),(multipoint( point(9156,8.212732e+307), point(-5182,-30845), point(7023,-35184372088836), point(16880,17592186044418), point(-19911,9414))),(multipoint( point(268435456,11121), point(4132,-268435454), point(562949953421316,-19557), point(12277,20043), point(536870910,-9216))),(multipolygon( polygon( linestring( point( 2395.3535,-3627), point(1.572462e+308,-3511), point(-20727,-72057594037927938)), linestring( point(-11026,68719476738), point( 1914.4043,-16), point(-861,22011)), linestring( point(-5412.6421,-249), point(-14384,-128), point(1.696097e+308,-9376.3203)), linestring( point(-30416,1.257969e+308), point(-17344,-10608), point(-30405,-28943), point(28618,-1937.0508))), polygon( linestring( point(-17675,-27891), point( 9162.2012,1045), point(6791,4.979016e+307)), linestring( point(29228,1.084782e+308), point(33554428,-21844), point(2199023255549,14967)), linestring( point(-32363,-25448), point(-3277.3916,-21047), point(16349,-11380), point(17413,16298))))),(point(-13134,-9184)),(multipoint( point(1.034689e+308,1.285572e+308), point(-16466,29037), point(21072,23259), point(3.855524e+307,-24534))),(multipolygon( polygon( linestring( point(-33554432,4564), point(1.193443e+307,-31729), point(67108865,-4237), point(-32771,-20572)), linestring( point(4194303,-12539), point(14429,-15404), point(8166,20825), point(14646,-15397)), linestring( point(7772,-782), point(-1202,28461), point(24784,-17856), point(-6915,-24466))), polygon( linestring( point(22775,-16078), point(1025,-22632), point(19997,23130), point(-16693,-22742)), linestring( point(562949953421309,-23541), point(19077,26695), point(10142,29840)), linestring( point(2.657732e+306,-31692), point(-14332,-31503), point(26764,31819)), linestring( point(7313,-140), point(-1504,23871), point(-27869,-6671))), polygon( linestring( point(-7605,17570), point(-3994,-18197), point(16777217,-16823)), linestring( point(1.628932e+308,-9489), point(-33554430,1.773757e+308), point(4194305,4611686018427387901), point(-4194305,-14614)), linestring( point(2054,2.782340e+307), point(-18,-549755813890), point(1.131238e+308,-20195)), linestring( point(-23779,1.641168e+308), point(7103,13462), point(7.961691e+307,-4256), point(0,13718))))),(linestring( point(131,8112), point(-4907,16826), point(-19191,1.379833e+308), point(7293,124), point(-5648,-28764), point(23817,30667))),(point(-15990,-29669)),(multipolygon( polygon( linestring( point(32499,-16753), point(-513,-8063), point(-29780,2793), point(-11690,-429)), linestring( point(15625,19536), point(-16051,-29124), point(-14164,-4579), point(14903,-20751)), linestring( point(1152921504606846972,13846), point(-1363.6172,-21807), point(31388,7533)), linestring( point(13989,1.634958e+308), point(30724,-29770), point(-5335,-9859))), polygon( linestring( point(7.746102e+307,19199), point(8388609,13864), point(17273,-4209), point(21846,-15186)), linestring( point(2251799813685250,-3872), point(27860,-13642), point(67108863,-2966.8110)), linestring( point(1099511627775,20444), point(884,11523), point(-29997,20722), point(7822,32096))), polygon( linestring( point(11637,-31078), point(-24881,-9419), point(-18542,-21507)), linestring( point(-15695,765), point(-17196,21747), point(-17519,13075), point(-11476,4208)), linestring( point(19290,5214), point(1020,9181), point(-24993,15811)), linestring( point(-25436,-17990), point( 2295.5977,-24123), point(-9901,-2623), point(21464,13385))), polygon( linestring( point(-14787,10837), point(-2125.9775,-8396), point(-23991,-8347), point(-20226,-10348)), linestring( point(-4740,27321), point(11042,-29608), point(-18565,31262), point(4751,-25404)), linestring( point(-4415,15251), point(70368744177662,6897), point(-7834,-3429))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:118
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(1003,-6735), point(16160,14991), point(6832,8.034788e+307), point(-24816,24461), point(129,22395), point(18131,8.576730e+307), point(-13510,7017), point(-22542,-11828)), linestring( point(-25092,-7544), point(16199,-14164), point(-24017,11188), point(-7412,12145), point(1.124281e+308,17306), point(6411,-15225), point(-3651,4479)))),(geometrycollection( multilinestring( linestring( point(-29100,1319), point(-16467,-11162), point(26327,4.092068e+307), point(-7063,9.120590e+307), point(-14913,-5947), point(-27801,18348), point(2305843009213693954,-13703), point(27637,-26361), point(15770,21962)), linestring( point(-4267,1.777186e+307), point(12054,5148), point(29220,6019), point(-12012,1152921504606846978), point(-1152921504606846979,-13317), point(33,6241)), linestring( point(-28956,-14086), point(31528,-725), point(-2633,17179869182), point(-19738,-16436), point(-14188,-6762), point(-5569,30634), point(8386,-4611686018427387908), point(23252,28115)), linestring( point(-18520,8144), point( 6562.2852,-18476), point(7436,4672))))),(point(-12546,27140)),(multipoint( point(17510,14895), point(1.026503e+308,22652), point(24391,27973), point(-12924,6536), point(-15214,-4288), point(-3349,-19759), point(11754,-15985), point(-12082,-13582), point(1.406746e+308,9.490000e+307), point(23899,281474976710657))),(geometrycollection( point(1.183225e+308,-6762),geometrycollection( multipoint( point(-7793,-21137), point(-6943,20367), point(20383,3547), point(1.389387e+308,-24489), point(28565,5982), point(7776,-5759))),linestring( point(26513,12066), point(14307,-23649), point(-2385,-30081), point(17991,-19781), point(22728,31928), point(-16248,18106), point(22516,30813), point(18119,2097151), point(-12068,11184), point(-14,6257)))),(point(1099511627773,12670)),(geometrycollection( linestring( point(6519,14720)))),(polygon( linestring( point(2.522971e+307,8388610), point(15478, 4104.1201), point(7824,-7538), point(1.678734e+308,-16354)), linestring( point(2097155,16777219), point(20208,22194), point(6624,-28451), point(2050,628)), linestring( point(5.902327e+307,14493), point(-15101,1.233202e+308), point(21583,-2911), point(-23059,-25813)), linestring( point(1.091665e+308,-1675), point(-8733,-15521), point(1.350009e+307,3119), point(-16740,26100)))),(geometrycollection( geometrycollection( geometrycollection( polygon( linestring( point(12586,-9233.2529), point(-30739,16141), point(32560,11699), point(-18182,1955)), linestring( point(-8954,-15949), point(7689,22677), point(576460752303423488, 1481.6797)), linestring( point(-24250,16262), point(-2042,17987), point(5.128159e+307,-929), point(7187,-32694)), linestring( point(-20714,-5489), point(9744,32766), point(8422,27037)))),multilinestring( linestring( point(-18004,19315), point(-30997,11353), point( 5585.2256,12934), point(-677,14851), point(-8009,72057594037927937), point(3181,19400)), linestring( point(-29541,-18109), point(23164,17179869186)), linestring( point(-4646,9.120482e+307), point(4.517309e+307,6727), point(-30880,1.414813e+308)), linestring( point( 9720.1426,70368744177665), point(-378,13944), point(-281474976710660,13303), point(29388,17130), point(12154,-10885), point(14696,27565), point(-22426,-18457), point(13675,23606))),geometrycollection( multipoint( point(6992,-15862), point(26054,131068), point(1.468973e+307,4.823025e+307), point(-1097.5010,-5543), point(-8767,1.556097e+308), point(-13318,-4125.8535), point( 4963.6943,-3582), point(14876,-7649), point(28384, 6772.2109)))),multipoint( point(-1028,10197), point(-21112,-19727), point(14670,-6323), point(72057594037927938,-23925), point(-30995,-8659), point(67108860,524289), point(-20041,-23556)),point(31010,24444))),(polygon( linestring( point(-7897,-10867), point(5014,3785), point(549755813892,20122), point(4619,-21691)), linestring( point(17977,-29523), point(32019,16180), point(28901,20166)), linestring( point(7149,557), point(13925,-5406.9458), point(-1585,1065)), linestring( point(17975,2660), point(-26687,-25134), point(4410,-18646), point(2,21330)))),(multipolygon( polygon( linestring( point(-9614.7568,30302), point(24153,-5694), point(2808,-5888)), linestring( point(-13208,29531), point(-26761,-24125), point(25061,1.480248e+308)), linestring( point(-28922,-3693), point(1.149304e+308,-4149), point(31589,-20716))), polygon( linestring( point(-1025,-28284), point(536870915,-27224), point(28608,-29713)), linestring( point(-31640,1.633552e+308), point(2498,15830), point(5537,5.503963e+307), point(-26288,-1372)), linestring( point(-18571,-9481.1152), point(-7399,-515), point(-27439,-31022), point(-6713,274877906942))), polygon( linestring( point(14935,3235), point(23310,-293), point(-21847,-24376)), linestring( point(26466,30652), point(8.179094e+306,16656), point(11775,-2147483650)), linestring( point(4.246100e+307,-1348.1143), point(5054,-32387), point(-19720,10432), point(32211,-22585)), linestring( point(13847,24822), point(-18305,23204), point(1.632240e+308,7986), point(-20965,-26608))), polygon( linestring( point(7632,-3954.6221), point(-8725,21287), point(-11747,4611686018427387903)), linestring( point(23643,26627), point(9.731411e+307,-30054), point(32769,-10293), point(20654,18593)), linestring( point(-2597,9724), point(-10544,-9610), point(-8482.9678,20814), point(2045,866))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:119
select a from t where a ='0'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:120
select sql_small_result a from t where a =32767 and a ='127'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:122
insert into `test`.`t`(`a`) values (geometrycollection( geometrycollection( multipolygon( polygon( linestring( point( 2192.8662,1.025339e+307), point(-27994,27578), point(-24999,-15776), point(22700,29153)), linestring( point(28006,-5566), point(-21907,2877), point(9747,11137)), linestring( point(-29925,25427), point(1.044961e+308,14831), point(-26211,-20927), point(3.968050e+307,-14943)), linestring( point(-19058,-31967), point(0,14198), point(12069,18332))), polygon( linestring( point(-30917,-13243), point(-31625,1909), point(-12143,-13697), point(-690,-10974)), linestring( point(18336,13384), point(-8290,-25310), point(22775,1.342919e+308)), linestring( point(-22291,26961), point(-4085,-3816), point(-18987,-7684)), linestring( point(68719476737,31605), point(1.328895e+308, 9372.4785), point(-14620,13248))), polygon( linestring( point(32640,-16736), point(-2793,-29015), point(2097153,9.095462e+306)), linestring( point(28213,8359), point(17811,1.605133e+308), point(32233,-1099511627777)), linestring( point(20495,288230376151711743), point(-9042,11881), point(22055,7.611738e+307), point(-18438,22259)), linestring( point(-17813,-31256), point(-2069.8730,-30166), point(-32119,1.683613e+308), point(-7176,1048579))), polygon( linestring( point(7.194877e+307,-19940), point(742,1431), point(1.007721e+308,60)), linestring( point(-15574, 2306.7002), point(-1441, 4673.2031), point(27572,-32413), point(-20003,22661)), linestring( point(-6133,-8245), point(-4978,-179), point(15062,14519)), linestring( point(-1092,1.119219e+308), point(17854,20993), point(23394,1.127799e+308), point(-9609,3934)))),multilinestring( linestring( point(1.794496e+307,14512), point(-16758,31824), point(-32583,18011)), linestring( point(-30835,-30071), point(-24594,-7683), point(-18191,30621), point(-9007199254740990,17046), point(1.357101e+307,-8239), point(-5515,-13221), point(21985,-5946), point(20903,-3319), point(4.547129e+307,-15040), point(-9729, 3101.9551)))),polygon( linestring( point(24213,1.146477e+308), point(-28856,-20529), point(17390,-5929)), linestring( point(9207,30154), point(1.340771e+308,4030), point(-32767,-22949), point(-13320, 533.0693)), linestring( point(15225,27946), point(22602,-3957), point(1.118604e+308, 9772.2246), point(16783,7.784304e+307)), linestring( point(5654,-3977), point(-11918,30480), point(-9096.8262,9.457275e+307))),linestring( point(4330,28943), point(33554435,-27445), point(17758,17592186044420), point(-3438.8867,-13947), point(1.470037e+308,-10909), point(13585,-21633), point(-9008.7490,8055), point(9007199254740995,-16559), point(-2122,-5409), point(-31021,6130)))),(multipolygon( polygon( linestring( point(2.619101e+307,13151), point(-16,-16777215), point(-14278,-23339)), linestring( point(-20081,-30078), point(-7366,-3037), point(4826,-5800), point(14771,9007199254740990)), linestring( point(9053,1160), point(524292,1341), point(28625,3991), point(-13147,-158)), linestring( point(1.681553e+308,-9473), point(1356,-9070), point(27480,-19969))), polygon( linestring( point(-25704,-13895), point(7929,9027), point(1812,14908)), linestring( point(1.694873e+306,1.487089e+308), point(-2147483648,1.521870e+308), point(-134217725,28336), point(5445,1.554936e+308)), linestring( point(15880,-2862), point(410,-9024), point(-8707,1.856904e+307)), linestring( point(1021,14557), point(-31315,28313), point(31160,12653), point(-26284,-5284))), polygon( linestring( point( 1243.3125,1284), point(6971,-18042), point(-17322,-29894), point(-2273,26571)), linestring( point(-3776.6899,-31718), point(16774,-2089), point(1.600253e+308,6767), point(26116,11960)), linestring( point(6062,-23094), point(36028797018963969,4398046511108), point(-25147,1.647856e+308)), linestring( point(18734,-10204), point(-8764,-4036.1167), point(-30282,-25345), point(-13894,28563))))),(multipoint( point(-21660,-14556), point(-30267,1.923243e+307), point(22004,-10534), point(30880,-26776), point(6635,8388608), point(15960,-3967), point(17262,14355), point(1.509582e+308,-11081))),(multipoint( point(26784,-1038), point(8.785656e+307,1.055811e+308), point(-131070,31060), point(-24031,-23255), point(-8625,18613), point(8980,27357), point(4611686018427387900,3369))),(multilinestring( linestring( point(-5241,-15991), point(-30883,19976), point(1,-22351), point(-16523,-2983), point(4614,1.637472e+308), point(-6907,-20985)), linestring( point(7.017885e+307,12368), point(-31667,-5660), point(2305843009213693955,-29503), point(16227,22648), point(23054,-2483), point(-31254,31065), point(-32289,-29525), point(20807,1.361329e+307), point(1.150106e+308,1648)), linestring( point(-18706,23609), point(1.505160e+307,-7664), point(-295,1.504549e+308)))),(geometrycollection( geometrycollection( linestring( point(4560, 9231.8926))),multilinestring( linestring( point(9256,9580), point(21944,-10310), point(11684,-30343), point(28989,-15010), point(-13916,-29589), point(-2026.0884,1.569992e+307), point(17970,31541)), linestring( point(9.093854e+307,26188), point(-15099,-1472), point(-1679,19403), point(29897,26249), point(1.557659e+307,16158), point(-23031,7.501520e+307), point(7,-2265), point(22478,6.740315e+307)), linestring( point(14290,-6053), point(3.992512e+307,16777212), point( 5149.0137,19860), point(2147483651,27227), point(11993,-26837), point(-9484,10131), point(4873,15838)), linestring( point(-26710,30205), point(13801,18150))))),(polygon( linestring( point(13607,-3470), point(-18286,197), point(15796,-13571), point(15689,-7002)), linestring( point(4.593217e+307,18432), point(17483,-29491), point(1375,28734), point(-661,9442)), linestring( point(2755,6056), point(1099511627775,-17026), point(-8140,5781), point(-18575,-16314)))),(multilinestring( linestring( point(-11643,23863), point(-28190,17754), point(5.559649e+306,4482), point(1.579658e+308,-18134), point(70368744177662,1.034617e+308), point(35184372088828,-1799), point(16178,-31538), point(-18467,-5836.5654)), linestring( point(27254,16718), point(-21670,-11880), point(4859,27573), point(8388608,-4812), point(-1125899906842625,9.820613e+307), point(30832,-5998), point(31316,17060), point(-21849,65534), point(67108863,-1023)), linestring( point(27480,1.096172e+308), point(-28200,13840), point(22699,-28583), point(-4856.3794,-17741), point(4308,-16354), point(8188,-25557), point(-9054,27316), point(6.810828e+307,9777)))),(multilinestring( linestring( point(3523,-1393.2227), point(29182,-14371), point(-13763, 7449.0742), point(2943,23248), point(14327,-10674), point(-8757,27679)), linestring( point(-18836,14087), point(-18813,18405)))),(geometrycollection( multipoint( point(-25537,945), point(26568,260), point(24196,11445), point(-15174,-8019), point(-2546,-2924), point(-26719,10597), point(-23174,5.594497e+307), point(21769,3808), point(-25098,3073), point(-26619,21537)))),(polygon( linestring( point(-16721,-23695), point(-19690,-18151), point(28277,-28882), point(6319,5645)), linestring( point(-25556,18616), point(-29883,26347), point(23875,2305843009213693952), point(-9382,-944)), linestring( point(-510,29372), point(-9091.9697,17765), point(9187,24636)))),(multipolygon( polygon( linestring( point(-20627, 7116.3789), point(-18448,-2502), point(-4911,-7406)), linestring( point(-814,-7278.5518), point(24944,14770), point(-13906,21874)), linestring( point(-24843,-20594), point(-68719476738,-26229), point(-25982,-25968), point(-13111,-7323)), linestring( point(3.139075e+307,6949), point(21014,-21984), point(3.305540e+307,-25121), point(-25086,21403))), polygon( linestring( point(-18723,2708), point(24251,-8352.0898), point(-21106,15515), point(27192,-8948)), linestring( point(5.553716e+307,3496), point(4.003745e+307,17894), point(-9425,16563)), linestring( point(-14704,6098), point(576460752303423488,-79), point(9295,-7281.3613))), polygon( linestring( point(1.252083e+308,2483), point( 4152.2461,-11144), point(-2758,9.786336e+306), point(13917,1.592080e+308)), linestring( point(-28607,-7282), point(7628,6.839578e+307), point(21937,-8163.9063)), linestring( point(-27254,1.415735e+308), point(-12862,-16545), point(-27715,-25005))))),(multilinestring( linestring( point(-3071,31163), point(-23862,1945), point(1.540053e+308,-17203), point(-5355,-13722), point(14966,-21693), point(-9689.1172,-11467), point(-8589934595,1.720136e+308), point(-35184372088831,-12075), point( 814.5566,-21971)), linestring( point(1.548305e+308,-65534), point(-20228,1.210288e+308), point(2275,18014398509481986), point(24726,-16196), point(-21086,22978), point(-30885,21359), point(28902,-184), point(-8741, 833.6758)))),(multipoint( point(-22927,14636), point(-25137,-13528))),(point(-23356,14942)),(point(-12842,1.296988e+308)),(multipolygon( polygon( linestring( point(27209,30811), point(-2080,6.796122e+305), point(257,70368744177663)), linestring( point(-3646,29687), point(-29640,1173), point(9223372036854775805,31140)), linestring( point(27827,-24594), point(-25137, 6281.7822), point(-13433,22104)), linestring( point(-7103,-3563), point(21644,2.764392e+307), point(28283,-25546), point(24350,5090))), polygon( linestring( point(7.979468e+307,23687), point(1629,10866), point(18645,-11217), point(-7264,-12738)), linestring( point(10767,-8650), point(24170,30835), point(4706,29473), point(30407,30732)), linestring( point(31124,2.410940e+306), point(508,21676), point(2.328056e+307,12975), point(3630,6.560352e+307))), polygon( linestring( point(-2662,5.083604e+307), point(-4562,-3658.2886), point(19171,-608), point(-11353,-2327)), linestring( point(-1502,-19484), point(1.087846e+308,1.279366e+308), point(2097155,20042), point(9056,22929)), linestring( point(18444,-11018), point(-16076,1028), point(22554,18884), point(9296,-21971)), linestring( point(3.170692e+307, 6538.6094), point(-15176,-28076), point(29313,22444), point(-6889.9277,1292))), polygon( linestring( point(-10407,-2368), point(1.485819e+308,-25950), point(30084,8139), point(-9600,9430)), linestring( point(-26986,-8317), point(-21383,-1021), point(1621,-24032), point(20436,1.114857e+308)), linestring( point(-1754.8672,-32057), point(-10565,27185), point(-31124,16376), point(268435458,6.135647e+307))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:124
insert into `test`.`t`(`a`) values (geometrycollection( polygon( linestring( point(29017,-23763), point(-14510,-12198), point(1.719577e+308,-19971)), linestring( point(1329,11330), point(29123,6.656135e+307), point(-25218,-29182)), linestring( point(-11778,-17179869185), point(17952,-29991), point(-21949,-5295)), linestring( point(-18175,17585), point(9551,-10498), point( 1316.5498,-23403))),multilinestring( linestring( point(-18046,10236), point(-10208,4601), point(-15654,-18635)), linestring( point(22152,17488), point(-7689,-7056), point(4007,31006))),geometrycollection( linestring( point(30816,-28350), point(25170,-6409.8096), point(-2052,-22443), point(1345,14691), point(-22319,-576460752303423488), point(1.332964e+307,4679), point(-9745.2041,-25493), point(20412,-31274)),multilinestring( linestring( point(26948,-21279), point(536870908,-21666), point(1.791042e+308,-24692), point(-22697,30004), point(-22801,19850)), linestring( point(-20024,-29400), point(-16587, 239.5225), point(17592186044413,-25372), point(-7691,29287), point(1597,-8589934591), point(1.291104e+308,67108861)), linestring( point(30627,-9857))),polygon( linestring( point(26509,-12282), point(14956,-4301), point(23538,5062)), linestring( point(301,7476), point(7.985118e+307,-3733), point(-68719476739,-30945), point(32312,-29131)), linestring( point(-27745,-8371), point(29082, 4415.9629), point(4251,19123), point(31794,-12495)), linestring( point(-14901,8.887441e+307), point(-30003,-6665), point( 8822.3008,-7378)))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:126
insert ignore into `test`.`t`(`a`) values (point(-9744.3174,13926)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:128
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(8304,1.198081e+308), point(-16916,17558), point(18549,-14410), point(-29544,10699)), linestring( point(4954,5), point(-25569,-29589), point(-20548,-8292)), linestring( point(6274,-9412), point(4376,30504), point(7.386946e+307,-15356), point( 7447.0352,2.358017e+307)), linestring( point(5235,-8777), point(-31850,-21728), point(1.796215e+308,1.325016e+307))), polygon( linestring( point(1.317955e+308,26561), point(32243,-804), point(-21408,20)), linestring( point(-13251,1.464110e+308), point(-17859,1.205700e+308), point( 7538.7852,-27832)), linestring( point(11127,14661), point(-27606,28897), point(14633,1.208376e+308), point(24460,-22306))), polygon( linestring( point(20395,20725), point(20283,4.857947e+307), point(70368744177661,-674)), linestring( point(-17245,-7689), point(-16154,-4773.7988), point(137,9223372036854775804)), linestring( point(-4688,-12377), point(31765,1.061480e+308), point(34359738365,-4259), point(-3947,23736)), linestring( point(-25642,-20981), point(9623,29531), point(11559,-30787), point(-15099,-28758))), polygon( linestring( point(-5834,549755813886), point(-21988,-15732), point(22035,-31547), point(23814,15176)), linestring( point(-24625,12702), point(24560,1.671321e+308), point(-801,-7104)), linestring( point(31122,903), point(19738,28771), point(-16844,-30992), point(23612,17881)), linestring( point(15583,-9230), point(23995,24995), point(-24247,-10769), point(-33,-9602))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:130
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(6841,-18427), point(11106,1.573296e+308), point(-15758,13276), point(30309,-27900), point(25917,26154), point(27151,5.671985e+306)), linestring( point(1515,18902), point(20412,-22703), point(-20912,5353), point(20360,4294967299), point(9161,-4701), point(26611,-19964), point(-8552,35), point(6.316449e+307,8033), point(140737488355326,-12417), point(-2413, 5947.3848)), linestring( point(1.112229e+307,-9039.7031), point(35184372088833,11769), point(-24248,8796093022212), point( 1980.4063, 1032.1455), point(-7518,-5654), point(-7394,31514), point( 2719.3633,26013), point(-27772,15170), point(7375,30162)))),(point(29736,10187)),(multipolygon( polygon( linestring( point(-22094,4194304), point(-11580,32485), point(27737,-6103)), linestring( point(-13666,12), point(-10658,4.865745e+307), point(25149,14120), point(-16991,20597)), linestring( point(23497,353), point(-12145,-16962), point(-16673,-8933.6201)), linestring( point(-25233,9275), point(18014398509481985,1.693804e+308), point(21532,7247))), polygon( linestring( point(-1972,1.609303e+308), point(26567,-6280), point(4.945820e+307,30996), point(10549,-22882)), linestring( point(12780,11181), point(9.140460e+307,-5728), point(6.750931e+307,23456)), linestring( point(-17665,13687), point(-63,-19420), point(-2332,17228))))),(geometrycollection( linestring( point(4524,-4919), point(-19610,26405)),multipolygon( polygon( linestring( point(-760,-21246), point(144115188075855872,20891), point(13745,32049), point(8468,1.211168e+308)), linestring( point(1.426443e+308,-20528), point( 7375.6211,17085), point(-3867,6992), point(-8093,-21470)), linestring( point(-12402,29950), point(-2488,30928), point(-20788,-11437)), linestring( point(22925,-8557), point(7855,19607), point(253,70368744177662))), polygon( linestring( point(19004,18231), point(1.388401e+308,-25766), point(-13090, 6069.4805), point(9223372036854775809,6121)), linestring( point(-4762,7871), point(7648,5904), point(-18759,-68), point(-9401,4398046511101)), linestring( point(2.512566e+306,-28015), point(1725,-12746), point(10905,-20532)), linestring( point(7064,-3492), point(27413,1.715354e+308), point(-30740,-21165)))),linestring( point(-22748,-5108), point(1.181526e+308,-1374.4170), point(-29714,-4295), point(4807,1430)))),(point( 2272.1445,8033)),(multipolygon( polygon( linestring( point(-23394,-3213), point(1.476315e+308,-3336), point(-25078,9476), point( 2896.0449,21077)), linestring( point(-21995,137438953470), point(2640,-8214), point(24129,6.207852e+307), point(8820,4620)), linestring( point(2027,8.310343e+307), point(-6439,-7410.1650), point(29606,-6321.9390), point(-13628,-24373)), linestring( point( 709.3301,-19669), point(31114,-15459), point(482,68719476734))), polygon( linestring( point(4966,-15997), point(-28180,19844), point(-8366.8369,8531)), linestring( point(-684,-18507), point(20113,8388606), point(20881,-4303), point(-24502,-28446)), linestring( point(1048578,3508), point(12514,-9570.0361), point(-17688,14320), point(2869,1)), linestring( point(-23498,9.960516e+307), point(-31048,35184372088834), point(-4294967298,2051), point(-18014398509481984,-4611686018427387907))), polygon( linestring( point(-327,1.032140e+308), point(32531,1.772822e+308), point(1854,-8277)), linestring( point(-72057594037927940,-20674), point(1048574,-28293), point(24908,-11776)), linestring( point(25050,-31081), point(-7112,131074), point(7.460921e+307,-3982.9707)), linestring( point(24265,-24895), point(-13634,7342), point(11338,18322))))),(polygon( linestring( point(7214,-24315), point(8191,2896), point(-5974,-15517), point(-28088,16133)), linestring( point(3945,17910), point(-28616,288230376151711744), point(8.453535e+307,30952), point(25274,24714)), linestring( point(-18878,-1021), point(-29450,1.448119e+308), point(-3929.1309,-6737), point(7263,-3295)), linestring( point(21057,27582), point(1.675038e+308,-2660), point(24992,-13351)))),(multipoint( point(-1057,-31521), point(10452,1.521958e+308))),(geometrycollection( geometrycollection( polygon( linestring( point(-6432.7866,-21415), point(1026,29236), point(-9580,-19545)), linestring( point(4892,-14427), point(-27552,-5644), point(-4410,-7803), point(-2052,14888)), linestring( point(-7324,-1608), point(67108865,1.389082e+308), point(-25682,30655), point(30, 4264.2344))),multipoint( point(-17709,-28194), point(14512,18549), point(30002,-2161.8359), point(-5919,268435456), point(13238,2097150), point(-3302.7627,288230376151711741)),multipolygon( polygon( linestring( point(-6068,-13357), point(33,-24200), point(-28874,5)), linestring( point(5,26117), point(-20867,-19105), point(3.537746e+307,23954), point(2613,-23499)), linestring( point(3093,-18293), point(4767,16382), point(-4651,27593), point( 2283.3174,29491)), linestring( point(907,1.115073e+308), point(18703,26376), point(8.346965e+307,26115), point(1.506195e+308,-29607))), polygon( linestring( point(-25805,-11722), point(4182,15059), point(-18484,11963)), linestring( point(-28071,-17634), point(2199023255556,28554), point(29752,-1142), point(4955,8)), linestring( point(-4824,-1982), point(29818,-995), point(29780, 7863.2773))), polygon( linestring( point(-20302,-1088), point(-65534,8), point(29222,873)), linestring( point(10396,-28488), point(-935,1228), point(5246,29662), point(8341,-24383)), linestring( point(-25817, 4953.2754), point(-3411.9341,-13236), point(5514,-19338))), polygon( linestring( point(-19297,2424), point(22345,17071), point(16381,-14747)), linestring( point(-23827,-26389), point(28331,2097152), point(5319,-4665.4048), point(10846,-190)), linestring( point(34359738367,-7595), point(21107,-20223), point(32380,20131)), linestring( point(-10025,-22631), point(-32516,2147483644), point(2199023255550,21882), point(-8374,1.004371e+308))))))),(point(1789,2025)),(multipoint( point(6822,20073), point(-1364.6133,2305843009213693954), point(-27377,3967), point(4970,-5093))),(point(1125899906842624,-11676)),(geometrycollection( geometrycollection( multilinestring( linestring( point(260,8783), point(9288,28250), point(2.535062e+307,262144), point( 8896.6133,17179869184), point(26203,-20090), point(23245,-28310)), linestring( point(-6459,-8520), point(-27269,-6667.1572), point(-12776,68719476739), point(-18900,-2839), point(-18283,2.528750e+307), point(5020,-2123), point(-16312,-11924), point(-4,10404), point(-11099,-18824), point(-10989,-8148.4199)), linestring( point(-24884, 2137.0830), point(-18576,4398046511107), point(-24375, 2559.1748), point(15059,23446), point(22798,4867), point(27935,1.754328e+308), point(25866,17475)), linestring( point(25143,-11711), point(-13901,-5834), point(-12918,509), point(-25951,31323)))))),(geometrycollection( multipolygon( polygon( linestring( point(10809,1.267601e+308), point(19035,13125), point( -570.4580,-28720), point(-7967,134217729)), linestring( point( 7504.1484,26403), point(262144,15299), point(-28745,3761), point(-15759,-15026)), linestring( point(1.318193e+308,-7058), point(1206,28402), point(3638,29146), point(29012,-8016))), polygon( linestring( point(9128,-32325), point(26504,4503), point(9862,17388)), linestring( point(-11188,-16948), point(17147,-28259), point(-25013,-3502)), linestring( point(94,-16200), point(-30108,-22560), point(-18367,-1753.3477), point(-16056,31315)), linestring( point(1.413130e+308,-25336), point(17948,-12869), point(-24510,-19595))), polygon( linestring( point(-13013,29899), point(3503,-21327), point(10704, 2213.7314), point(1.070195e+307,648)), linestring( point(-5043.6099,-24619), point(33554431,9115), point(-14274,-20121), point(-29578,23958)), linestring( point(1.655596e+308, 6048.0254), point(552,1.118639e+307), point(-5548,7527), point(10288,-3326))), polygon( linestring( point(27869,20178), point(32111,-17072), point(-15463,-26422), point(3.174222e+307,-4701)), linestring( point(-4781,-34359738371), point(-13675,-31796), point(-12733,20232)), linestring( point(-3654.9497,-20089), point(23082,-19376), point(576460752303423490,4557), point(-10473,6341)))),geometrycollection( geometrycollection( polygon( linestring( point(4.069554e+307,32720), point(-6359,25542), point(5984,-22733), point(-32666,7135)), linestring( point(-2335,25426), point(9078,29654), point(-29397,11351)), linestring( point(20160,21023), point( 830.0957,17542), point(14538,1.409749e+308)))),linestring( point(14566,10927), point(1.001825e+308,18304), point(9007199254740993,25983), point(-1335,31828), point(1414,7.189930e+306), point(-5436,-13470), point(-14070,-13507), point(6292,8388611)),point(3510,6.586036e+307)))),(polygon( linestring( point(-13998,2.929251e+307), point(6.972478e+307,-21491), point(2410,24824)), linestring( point(-6173.0176,-17281), point(5.477750e+307,26973), point(-21381,-7256)), linestring( point(-10789,13806), point(549755813888,-27603), point(12593,13808)), linestring( point(1.279522e+308,-25999), point( 2388.8818,-262147), point(-21100,124)))),(point(5484,-14435)),(polygon( linestring( point(30820,1.713674e+308), point(-6,-16918), point(-9705,2297), point(1.617016e+308,32075)), linestring( point(12234,-34), point(-21913,-27085), point(28111,-26576)), linestring( point(3110,28586), point(-32703,-17461), point(15054,-29137), point(29227,18736)), linestring( point(9668,5.382407e+307), point(-6231,-28741), point(12839,1020)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:132
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-16933,-14905), point(16424,2.884629e+306), point(32410,15509)), linestring( point(-21124,3.528472e+307), point(7891,-14903), point(22736,1.205077e+308), point(6010,1.565992e+308)), linestring( point(-29200,4.318675e+306), point(-30695,2696), point(-14455,-10937), point(1032,1.831391e+307)), linestring( point(-9200,-18918), point(17914,-15133), point(29074,-11580), point(16885,4667))), polygon( linestring( point(9915,-7325), point(7.854837e+307,-32402), point(32196,-18866), point(-31572,22514)), linestring( point(1895,-19469), point(4.061954e+307,4.381220e+307), point(23341,31152)), linestring( point(-381,31472), point(-12298,-17095), point(14570,8190)), linestring( point(-31221,8227), point(15414,27414), point(3878,4503599627370492), point(6824,-5881))), polygon( linestring( point(-5877,22085), point(-31930,27905), point(32267,2995)), linestring( point(4496,-14145), point(6988,25353), point(-15947,1.588592e+308), point(26212,22542)), linestring( point( 2175.8564,18862), point(7723,25164), point(-31714,-17962), point(28665,-28149))))),(multipoint( point(14352,7), point(-2059,3971), point( 9265.7461,-8527))),(polygon( linestring( point(-19367,28364), point(-26670,-4068), point(45,-30459), point(28206,5.048130e+307)), linestring( point(-13765,11264), point(-20568,-12951), point(-13778,-5913), point(12585,-5913)), linestring( point(32635,-18777), point(-17328,-16147), point(-8042,9243)), linestring( point(1.285519e+308,-8324), point(32233,-18573), point(13250,26950)))),(multipoint( point(-20001,-18158), point(-16644,-24136), point(1.107634e+308,-8981), point(-20179,6209), point(134217726,15808), point(-29574,-8033), point(-12675,24955), point(-10047,-21102), point(-25618,-8306))),(point(20331,4769)),(multipolygon( polygon( linestring( point(32173,-3891), point(-3454, 2686.4531), point(-30257,-11146)), linestring( point(24854,-19001), point(10997,6681), point(1125899906842624,19536), point(11818,9443)), linestring( point(-20914,19788), point(-19033,8767), point(1.629180e+308, 7920.3867), point( 1703.2578,15822))), polygon( linestring( point(32765,22289), point(-29670,-16384), point(19803,-6069), point(20768,-14686)), linestring( point(-481,8597), point(-9753,-7615), point(134217725,-22091)), linestring( point(-18430,-22631), point(-31098,-2147483647), point(4779,-8018)), linestring( point(23708,-17476), point(1.780912e+308,140737488355329), point(18014398509481983,-30181), point(1.445090e+307,-29063))), polygon( linestring( point(28094,-24124), point(-4870,8796093022207), point(-5432.8052,-1546.7002)), linestring( point(-10246,-15756), point( 2407.2236,-22469), point(27209,22324), point(23892,-19828)), linestring( point(131073,6.854317e+307), point(26438,8589934595), point(27159,22625)), linestring( point(-8193,-1890), point(-15399,28691), point(-28149,4646))))),(multipolygon( polygon( linestring( point(-23054,6776), point(23514,29516), point(1583,-17323)), linestring( point(-27057,6065), point(12578,-327), point(-6504.4033, 9300.1777)), linestring( point(-12828,33554435), point(9863,25160), point(-1716,-4096)), linestring( point(-23508,7381), point(20446,-20905), point(9.392455e+307,-2631))), polygon( linestring( point(-1073741821,-19700), point(-5176,-12590), point(-30038,25548), point(-1440,20880)), linestring( point(9481,-11667), point(1756,30194), point(-14797,27017)), linestring( point(-6950,-10680), point( 1042.5791,16491), point(1.038906e+308,-15871)), linestring( point(28813,32368), point(-13656,-21293), point(2.639991e+306,-27003))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:134
insert into `test`.`t`(`a`) values (linestring( point(-16782,-21305))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:136
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(10727,1.172775e+308), point(-6939,15312), point(-30129,-15382), point(2608,6900)), linestring( point(-2461,6356), point(-2147483644,-8550.6260), point(-11853,4.828865e+307)), linestring( point(562949953421310,21406), point(-3517,1.591485e+308), point(-22708,-3181.5967)), linestring( point(29720,-32554), point(-11319,144115188075855875), point(23721,4145))), polygon( linestring( point(28113,-2842), point(-31341,3.576664e+307), point(-3062,9092)), linestring( point(5373,1530), point(-14350,26504), point(32349,2199023255548), point(28504,-27903)), linestring( point(7.534100e+306,9223372036854775804), point( 3211.4346,15399), point(32436,-24025), point(9739,29904))))),(linestring( point(31826,-29410), point(31610,-24113))),(polygon( linestring( point(26962,-10242), point(-20007,24792), point(-6713,-27804)), linestring( point(-2120,-12582), point(281474976710659,-20726), point(-13273,13638), point(-20055,11840)), linestring( point(-34359738367,1.148653e+308), point(12823,-26731), point(-2363,-32197)), linestring( point(-14579,-32607), point(8388604,-20109), point(3.869945e+307,-23452), point(-13606,3)))),(point(7891,26746)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:137
insert into `test`.`t`(`a`) values (linestring( point(9223372036854775810,68719476734), point(-17697,2106), point(-536870910,15424), point(255,1.192849e+308), point(-32171,-18307), point(1693,-28408), point(-22900,-536870915), point(-16934,29860), point(3963,576460752303423488), point(-17684,4503599627370495))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:142
insert into `test`.`t`(`a`) values (geometrycollection( point(23545,1.512241e+308),multipolygon( polygon( linestring( point(3.566574e+307,13223), point(-4490,-12774), point(7931,5591)), linestring( point(4194305,21998), point(25342,29019), point(25578,-32580), point(-10860,8673)), linestring( point(13332,-17208), point(1021,67108868), point(1.381667e+308,9897)), linestring( point(-21447,-6933), point(-5201,18012), point(253,2569), point(1.604933e+307,-24626))), polygon( linestring( point(13046,15931), point(15101,65), point(4447,-18664), point(-4568,-22117)), linestring( point(1152921504606846979,9.636023e+307), point(34359738368,-7895), point(-9299,-7808)), linestring( point(-10178,7.175701e+307), point(-65536,26464), point(-24049,19060)), linestring( point(-24781,2199023255556), point(5.703650e+306,3750), point(-26588,-12335), point(19783,18745)))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:143
insert into `test`.`t`(`a`) values (geometrycollection( geometrycollection( point(-4503599627370495,1846),point(23460,-30486)))),(point(23235,19536)),(point(13808,1.506639e+308)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:144
insert ignore into `test`.`t`(`a`) values (multipoint( point(-134217727,32628), point(-1376,2301), point(9098,8.915365e+307), point(15195,-20090), point(-20,-22282), point(-19363,11490), point(1.550327e+308,-31349))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:146
insert ignore into `test`.`t`(`a`) values (geometrycollection( multipolygon( polygon( linestring( point(2305843009213693951,-18274), point(-12914,29357), point(7.174455e+307,2020)), linestring( point(-10747,-12090), point(-1125899906842624,28377), point(-5045,1353)), linestring( point(1.466870e+308,-10872), point(-28242,1861), point(-13794, 4358.3789)), linestring( point(-18032,288230376151711748), point(24118,1330), point(-9840.0723,32767), point( 6982.3086,-14894))), polygon( linestring( point(-19787,-16400), point(23037,5.015983e+307), point(24398,8270)), linestring( point(9538,-6190), point(8.243932e+307,-632), point(13306,33554433)), linestring( point(13893,10614), point(21241,1638), point(1.751809e+308,-11142), point(-2759,6594)), linestring( point(1.390378e+308,-9713), point(-10735,-12298), point(-15125,-28865), point(13547,8.437349e+307))), polygon( linestring( point(-3552,-19470), point(9206,576460752303423485), point(16618,16187)), linestring( point(15464,4), point(-25226,-32082), point(61,22903), point(32214,1845)), linestring( point(-5324,-9696), point(21204,-5196), point(18256,-11404), point(10527,1099511627772)))),geometrycollection( multilinestring( linestring( point(-4804, 4112.6787), point(-7798,-26743), point(-17403,-6019), point( 6047.4531,1.759657e+308), point(4791,-27274), point(-2555,-1774), point(-15160,-10607), point(548,10125), point(-6157.5010, 6103.4346)), linestring( point(-6228,883), point(-7518,-1440), point(-8419.5977,-10033), point(3.664373e+307,-17013), point( 9059.8887,-29864), point(2.452519e+307,1.731765e+308), point(33554435,-14713), point(9.962552e+307,14160), point(65532,-20814)), linestring( point(22537,-17568), point(2.444451e+307,29265), point(-26236,-31142), point(-19562,-30330), point(12633,7.615828e+306), point(-5841,1.084578e+308), point(21224,137438953475), point(-24969,9.123131e+307), point(22500,32118))),linestring( point(25630,-29720), point(2199023255550,21775), point(-10020, 9910.1953))),multilinestring( linestring( point( 6422.2754,15915), point(-508,-34), point(10994,-10802), point(-1099511627777,-15689), point(16460,-10239), point(8589934593,-2557), point(-11367,4611686018427387900), point(137438953468,32546), point(7.122526e+307,8388604), point(8.774525e+307,-27571)), linestring( point(-9256,-6475.8521), point(-6786,7053), point(24890,29210), point(14924,-17919), point(995,24830), point(-16852,1.681165e+308), point(15725,4398046511102), point(-23665,-13836))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:148
select   a from t where a =255  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:149
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(-8114,-13178), point(137438953469,15818), point(-14780,-27723), point(4293,-21319), point(-29020,8417), point(-31842,16888)), linestring( point(6,5442), point(22235,-17231), point(-6321,-16009), point(3394,-47), point(21342,17788), point(19045,10422), point(-5341,11133), point(-72057594037927940,-10279), point(-25093,5423)), linestring( point(13717,1523), point(7583,-5412.7900), point(6372,12343), point(9007199254740990,30879), point(576460752303423484,-3365), point(-26716,-825), point(26865,-29956)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:151
insert into `test`.`t`(`a`) values (polygon( linestring( point(1.487636e+308,8510), point(1.302151e+308,-137438953468), point(30,2045)), linestring( point(-13571,29499), point(21430,2238), point(-6823,-8190)), linestring( point(-21667,-13307), point(-27210,1.657150e+308), point(13258,2107), point(-23806,-13536)), linestring( point(11798,-21365), point(-2653.4639,-19231), point(22813,19201)))),(multilinestring( linestring( point(1125899906842622,-26667)), linestring( point(9223372036854775804,-20326), point(14477,19217), point(8.456123e+307,274877906948), point(6.677117e+307,4939), point(-1250,7442), point(-5001,5)), linestring( point(-1721.9971,18179), point(16602,-16177), point(22514,2097151), point(9763,-7133), point(8046,-9929.9902), point(-20792,10823)), linestring( point(27377,-26650), point(-3446,-30891), point(31082,-4325), point(19768,-29652), point(-22422,-31629), point(7960,-11457)))),(polygon( linestring( point(18287,-11895), point(-6593,576460752303423488), point(12212, 7755.1582), point(-31338,-2545.8037)), linestring( point(-26204,10843), point(23873,-10994), point(1.122565e+308,29615)), linestring( point(16100,20670), point(253,70368744177661), point(17495,1.508739e+308), point(1.661501e+308,-3773.0405)), linestring( point(1184,25063), point(29288,-31880), point( 6629.9551,4968), point(-23074,-28448)))),(point(-11313,-29909)),(multipolygon( polygon( linestring( point(-31318,-30325), point(22487,-25117), point(-32024,1.624730e+308), point(-65539,23740)), linestring( point(3334,-17861), point(9.172579e+307,22268), point(2199023255548,-20129), point(-9956,24657)), linestring( point(-435,-25260), point(21981,-16860), point(5038,6.409042e+307))), polygon( linestring( point(-7284,13246), point(10271,19326), point(2305843009213693955,5852)), linestring( point(-31547,29709), point(610,-10017), point(-26918,15)), linestring( point(19492,-10351), point(31968,26057), point(5712,-25354), point(30590,1.027263e+308))), polygon( linestring( point(-268435453,6.088752e+307), point(-1028,30385), point(-1290,12784), point(1.564911e+308,2689)), linestring( point(-18340,30389), point(-8796093022206,1.014369e+307), point(1.749999e+308,2.650068e+307)), linestring( point(13819,562949953421309), point(11795,-126), point(-288230376151711741,4294967298)), linestring( point(-4767,-12355), point(21085,-5731.7202), point(8589934596,4.869570e+305), point(-343,13887))), polygon( linestring( point(23371,11546), point(8264,-3040), point(1071,-18729)), linestring( point(-9876,31319), point(-22199,25282), point(-10077,8283), point(-30111,1.691929e+308)), linestring( point(18360,-30671), point(10306,-12591), point(-7086.1357,7647)), linestring( point(2251799813685244,-22629), point(-15084,9801), point(-4502,-11877))))),(geometrycollection( polygon( linestring( point(-25614,2481), point(13628,1.251317e+308), point(-7508,35184372088831), point(20855,-4083)), linestring( point(-3719,1.656403e+308), point(-10020,-8388604), point(25821,24088)), linestring( point(-13336,5310), point(28831,-26338), point(24215,10806)), linestring( point(-13880,-24188), point(-513,-15154), point(18586,28522))),linestring( point(-2432,29484), point(19235,31594), point(-29898,-32047), point(-23026,-22914), point(-9557,1.710249e+308), point(-21156,-17968)),linestring( point(1255,-2324), point(15171,6325)))),(multipoint( point(-13448,1557), point(-20609,1.394429e+308))),(multipoint( point(16696,12125), point(-17646,6176), point(5144,21045))),(linestring( point(1.532468e+308,20587), point(5.557687e+307,-20654), point(31180,-20733))),(linestring( point(-1009,20602), point(-752,3627), point(1,17384), point(5.894054e+307,-32313))),(multipolygon( polygon( linestring( point(32691, 1248.3262), point(-5781,20870), point(896,1.361471e+308)), linestring( point(1.460036e+308,3649), point(-10711,23470), point(28544,11120)), linestring( point(12526,26110), point(1.371666e+308,7.270055e+307), point(-20847,11328)), linestring( point(-16844,-17132), point(-10903,24737), point(-7478,-289))), polygon( linestring( point(1.600011e+308,-7454), point(1.262512e+308,-27782), point(24554,1.549744e+308)), linestring( point(1.609630e+308,30443), point(68719476738,5378), point(17592186044416,1073741822)), linestring( point(-1966,17965), point(-31858,5.711672e+307), point(7.428229e+307,21435), point(-7343,-1990)), linestring( point(-29708,-6353.0298), point(15294,2050), point(-8573.1846,67108860))), polygon( linestring( point(30197,-5129), point(-2060,7.073091e+307), point(26905,5727)), linestring( point(3.999877e+307,-6037), point(1.702945e+308,-29694), point(-31435,20022), point(140737488355331,22463)), linestring( point(-27366,25253), point(1027,14452), point(-10926, 1395.0469)), linestring( point(19233,31967), point(1.033503e+308,-18292), point(-31539,-27256))))),(multipoint( point(2.986760e+307,36028797018963964), point(1.100378e+305,-18957))),(multipoint( point(30145,-4865), point(576460752303423488,1.709265e+308), point(15480,1152921504606846980), point(-314,-3394), point(-27341,4097), point(18014398509481983,32482), point(13597,9392))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:152
insert into `test`.`t`(`a`) values (linestring( point(14311,-23777), point(-23376,8980), point(-1729,-31997), point(30227,-253), point(6803,268435453), point(14002,5760), point(22617,-1018), point(-30581,27212), point(2508,-13966))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:154
insert into `test`.`t`(`a`) values (polygon( linestring( point(1.403654e+308,969), point(18014398509481985,-7243), point(3590,19027)), linestring( point(-7008,28549), point(1.279415e+308,68719476736), point(-3,-18583), point(-12075,32625)), linestring( point(4503599627370496,131074), point(3733,17263), point(-14696,9.491589e+307)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:156
insert into `test`.`t`(`a`) values (polygon( linestring( point(23022,-8332.3633), point(-21379,-23233), point(-19195,24084)), linestring( point( 5282.0791,-31778), point(1.605479e+308,-17179869183), point(-9101,32657), point(20006,-18009)), linestring( point(27816,9.602664e+307), point(2.276298e+307,4822), point(1.057225e+308,27277)))),(linestring( point(-21853,10629), point(269,1.217759e+307), point(-7571,10660), point(11530,30281), point(7395,3.176544e+307), point(-30350,-570))),(multipolygon( polygon( linestring( point(30741,-17503), point(-18708,-21514), point(-2,-70368744177668), point(29336,-19935)), linestring( point(26304,-11842), point(-7191,14661), point(1.472620e+308,16524)), linestring( point(-28226,2097154), point(-25403,1.216720e+308), point(20043,17879), point(-2732,-4750))), polygon( linestring( point(16823,-277), point(2000,27737), point(-562949953421308,2.510437e+307)), linestring( point(6583,-13855), point(-28472,8218), point(9986,8098)), linestring( point(28824,-27711), point(-26897,1935), point(4611686018427387906,7946)), linestring( point(27392,-4332), point(12191,3916), point(20,-9659.5869))), polygon( linestring( point(-22347,21121), point(3879,7451), point(22546,-23811)), linestring( point(9052,-18072), point(-24258,12935), point(-15620,8.917757e+307)), linestring( point(25205,28817), point(-13809,8.923168e+307), point(1.407684e+306,1.513775e+308))), polygon( linestring( point(-15795,11688), point(8.861562e+307,-6886), point(-16812,-15305)), linestring( point(-17383,-31615), point(-4503599627370494,576460752303423490), point(24249,-576460752303423488), point(1741,-5940)), linestring( point(3252,1125899906842622), point(-31073,21777), point(20405,6.546918e+307)), linestring( point(11550,-6857), point(-24462,19135), point(549755813892,-26624), point(22989,-6057))))),(polygon( linestring( point(1099511627780,562949953421314), point(-11926,67108861), point(28496,-481)), linestring( point(-18771,-658), point(28578,-25928), point(2147483647,-8)), linestring( point(-5253,-7776), point(-8889.8799,22797), point(7124,-22360)))),(geometrycollection( polygon( linestring( point(-26899,-6690.8794), point(-15275, 2460.6816), point(19458,13661), point(5,-14190)), linestring( point(5.039447e+307,4861), point(-578,2.630071e+307), point( 9082.4570,23004), point(-27959,-29730)), linestring( point(-5633,4799), point(-1153.5020,3294), point(2.951985e+307,1.643431e+308), point(1.794536e+308,-16121))),multipolygon( polygon( linestring( point(536,31716), point(-28668,24543), point(536870915,-25898), point(32445,1.446020e+308)), linestring( point(11378,-8427), point(32407,-11429), point(11326,-29281), point(31808,7570)), linestring( point(17469,9.654232e+307), point(2097156,-10735), point(-19192,4819), point(9.907418e+307,30251)), linestring( point(-31402,26894), point(12302,-22924), point(-29909,6029))), polygon( linestring( point(-7504,2.926798e+307), point(20127,1.880402e+307), point(-23858,30645), point(101,19336)), linestring( point(-23779,1.728180e+308), point(11170,2147483647), point(-13067,17563)), linestring( point(523,-17792), point(-28523,19899), point(7.556688e+307,17592186044416))), polygon( linestring( point(-17312,-22829), point(-14364,30106), point(22449,-28035), point(-5086,-13394)), linestring( point(15537,4.706210e+307), point(24007,29075), point(1973,-14539), point(-14460,-26961)), linestring( point(-704,-34359738366), point(-17961,0), point(22690,14273), point( 6204.4219,7095)), linestring( point(32641,31360), point(29,-30300), point(-8791, 8326.1719), point(-9343,-18519))), polygon( linestring( point(-14559,10486), point(-25638,-5199), point(-12215,14968), point(30630,68719476734)), linestring( point(6.211973e+307,6.041268e+306), point(-2740,11670), point(21934,-12213), point(31890,32248)), linestring( point(10290,-3935), point(11458,17322), point(9480,-19858)), linestring( point(-22954,-16314), point(-6171,-29815), point(30656,-31485), point(-15855,23741)))),polygon( linestring( point(24611,-9466), point(2251799813685250,-29731), point(2050,13319)), linestring( point(10691,2305843009213693953), point(-9451,-6516), point(4611686018427387903,24398), point(1795,5544)), linestring( point(-15996,4456), point(17751,9530), point(-15944,-5759))))),(linestring( point(12329,-13409), point(1.662095e+308,11211), point(-26566,1.434846e+308), point(-1244,-24271), point( 2956.1123, -459.3779), point(7.229607e+307,-8843), point(13108,4060), point(19304,-27842), point(6.106350e+307,-7730), point(-11244,1.281828e+308))),(multipolygon( polygon( linestring( point(-8353.0117,17332), point(-28429,18388), point(-16422,-25773), point(-1212,-3007)), linestring( point(-13339,17228), point(-8248,-3246), point(9496,137438953475), point(27215,-24788)), linestring( point(29653,6630), point(-14842,-19967), point(31587,-7892.1284), point(32002,-1096)), linestring( point(-12716,-8463), point(-950,2392), point(30932,13563), point(-19656,4235))), polygon( linestring( point(-17225,10292), point(30885,-23587), point(-16025,-17328), point(18333,-31199)), linestring( point(-1654,-32240), point(-8832.8867,-13843), point(4105,19113), point(-16181,-17371)), linestring( point(536870916,-15490), point(-27711,-16784), point(17592186044417,-7351.3682))), polygon( linestring( point(-11886,-72057594037927940), point(-22010,31655), point(-4090,1099511627778), point(-32521,-14188)), linestring( point(29007,10254), point(4592,268435455), point(-20396,28237)), linestring( point(-13011,-9223372036854775805), point(-7294.0806,-576460752303423491), point(2109,-8664)), linestring( point(32445,11237), point(-25037,17474), point(-16214,7991))), polygon( linestring( point(31040,-14853), point(-18814,31344), point(-1896,576460752303423492)), linestring( point(9152,27265), point(9.956112e+307,4.062484e+307), point(24937,8.883974e+305)), linestring( point(1.572360e+307,1.691321e+308), point(132,-7402), point(1073741827,-14317), point(-9110,28632))))),(multipolygon( polygon( linestring( point(4611686018427387907,-29671), point(1.554306e+308, 1808.8223), point(1.096147e+308,2045)), linestring( point(7957,17081), point(70368744177661,-1125899906842625), point(-14576,-17176), point(31511,2199023255551)), linestring( point(-14013,1023), point(288230376151711744,-1375), point(31166,1.932683e+307), point(21375,-880)), linestring( point(23446,27009), point(9.132961e+307,-3751), point(-9007199254740990,-3328))), polygon( linestring( point(30931,30732), point(-27867,-7246), point(-1191,-4514.4106), point(6479,1.020129e+308)), linestring( point(131075,4.327099e+307), point(1.382324e+308,20534), point(9747,-27859), point(27564,-3053)), linestring( point(-27418,1.367507e+308), point(1.238198e+308,-23528), point(5355,281474976710655)), linestring( point(14296,28883), point(3.951015e+307,-7057), point(-12361,-6202.5957))), polygon( linestring( point(1.756965e+308, 3012.8145), point(-17355,12958), point(68719476740,30099), point(29994,-28120)), linestring( point(-13259,21679), point(15080,-15562), point(-28387,28052), point(2416,9583)), linestring( point(6.225991e+307,4.940583e+305), point(-4097,268435458), point(-20531,-7882), point(1403,-4718)), linestring( point(-13528,27096), point(-3,131074), point(15107,-29743))))),(multilinestring( linestring( point(-9545,-8091), point(-5631,-29447), point(-5586,-11605), point(-26767,-6047), point(-10296,5252), point(22279,-7128), point(14532,1.366134e+308), point(2251799813685251,-592)), linestring( point(-21473,30462), point(-15624, 4844.6113), point(-14732,-25652), point(-65539,27910), point(7.089647e+307,-32270), point(19166,-3212.1255)), linestring( point(12635,-19741), point(24343,-13), point(5548,-17245), point(-23921,-22193)))),(point(-29896,22282)),(multilinestring( linestring( point(19914,1999), point(9825,1.643944e+308), point( 2451.5664,32771), point(-7987.9375,28692), point(515,-29432), point(2031,549755813891), point(-19305,24098), point(-13352,31978)), linestring( point(-4521,9.294304e+307), point(23564,-25174), point(-26446,20674)), linestring( point(6371,-27251), point(262143,20201), point(-2276,7139), point(-20675,-2326), point(-31574,-10963), point(-27120,8.296280e+307), point(-464,29775), point(2442,-16386), point(6167,-13227), point(-23185,12033)))),(geometrycollection( linestring( point(12001,-7567), point(17852,-16388), point(-30641,-10710), point(-29024,27200), point(8880,23412)),multipoint( point(18258,137438953474), point(-11829,-14893), point(5856, 9639.2715)),multipolygon( polygon( linestring( point(-31709,4.284269e+307), point(21980,27331), point(-30002,-25921), point(-1774,-23679)), linestring( point(-9044,1.486420e+308), point(-20108,2.113405e+307), point(-10472,-14074), point(-27268,-12640)), linestring( point(-8160,2685), point(-17111,26894), point(-3443,-21782))), polygon( linestring( point(13004,-13246), point(-3678,-13503), point(27284,-11164)), linestring( point(6981,-3988), point(-31421,13404), point(1.121483e+308,18330), point(4.357776e+306,4611686018427387904)), linestring( point(144115188075855870,3.649447e+307), point(-18445,23023), point(22182,20181), point(-9944,1048576)), linestring( point(-32666,-516), point(25818,-9445.0254), point(6118,26710), point(-13398, 3817.8770)))))),(point(4786,562949953421314)),(point(-27751,18248)),(linestring( point(4493,19682))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:158
insert into `test`.`t`(`a`) values (point(23401,4791)),(multipolygon( polygon( linestring( point(15886,-18598), point(-7615,17122), point(20572,-29299), point(3095,-29428)), linestring( point(-7871,31401), point(-21325,-8729), point(-32214,-21217)), linestring( point(-8677,-23235), point(25387,1.330081e+308), point(-8118.3755,-19537), point(-28802,7.881173e+307)), linestring( point(2305843009213693956,67108865), point(9.002813e+307,9036), point(-23331,274877906947))), polygon( linestring( point(1.133255e+308,1.477362e+307), point(22755,1.711371e+307), point(7264,-7015)), linestring( point(-26854,-23913), point(-28561,12755), point(27524,-10785)), linestring( point(14444,1.136259e+308), point(28507,419), point(-31576,1.080334e+308), point(-17196,1.751391e+308))))),(polygon( linestring( point(24666,11670), point(-32208,4503599627370499), point(20221,-124)), linestring( point(-32242,18725), point(27419,370), point(2199023255555,15933), point(-29453,-3574)), linestring( point(22452,21737), point(29500,-25072), point(4.593610e+307,-2052)), linestring( point(5,31924), point(24930,13291), point(4.655166e+307,-9552), point(7204,1409)))),(linestring( point(259,-31703), point(-11570,1165), point(-26364,-252), point(-14925,-2108), point(26264,10985), point(20831,15052))),(multipoint( point(4194304,-29601), point(5933,-3112), point(-10710,11388))),(point(-20085,17756)),(polygon( linestring( point(-6659,20569), point(-13844,12347), point(-15259,-24636), point(-12968,-23645)), linestring( point(2.485325e+307,-17722), point(10701,1.524342e+308), point(1.317031e+308,-28059)), linestring( point(8.219461e+307,32276), point(8.320624e+307,-21554), point(29521,-3015), point(-971,-2493)))),(multipolygon( polygon( linestring( point(12308,-31743), point(-32475,26742), point(3375,27525)), linestring( point(-9952,15570), point(21008,5.231732e+307), point(1.224157e+308,-838), point(-17592186044417,-28234)), linestring( point(15254,-28337), point(-17012,-23530), point(30485,-17931), point(6274,-19836))), polygon( linestring( point(6,-23897), point(-11725,23770), point(-21488,-5026), point(4142,-26668)), linestring( point(-19974,2.686592e+307), point(-30771,11870), point(-29960,-9188)), linestring( point(8649,-31529), point(2280,31661), point(14264,-14329))), polygon( linestring( point(23422,-7717), point(-32355,-6576), point(-18976,-30752)), linestring( point(26858,-30357), point(30201,6514), point(17910,1.651043e+308), point(252,-24826)), linestring( point(-7522.8682,1.776427e+308), point(18491,1.679406e+308), point(11020,6920), point(-12338,-75)), linestring( point(1048579,22439), point(1780,-6978), point(-7217,22627), point(25208,8785))))),(linestring( point(25965,-2810), point(-11716,26581), point(-9761,20667), point(-12411,1.354027e+308), point(-18843,-2305843009213693953), point(1.074284e+307,-5885), point(21987,1.796043e+308), point(10676,935), point(32461,4.699148e+307), point(9223372036854775809,-15192))),(multipolygon( polygon( linestring( point(10899,7), point(-6346,25074), point(3850,131069), point(-5880,20026)), linestring( point(-27364,16388), point(-22706, 6993.2500), point(-31186,-3704), point(-30847,562949953421314)), linestring( point(21908,-11296), point(29,8430), point(10707,-29396), point(-16429,-1125899906842627))), polygon( linestring( point(1.653360e+307,7.602559e+307), point(516,19365), point(-5576,31490)), linestring( point(-3695.5273,144115188075855872), point(-8811,743), point(-28835,-16542), point(3.756555e+307,10218)), linestring( point(31520,-13533), point(16090,28425), point(-3703.1763,28027), point(4.452016e+307,-28881)), linestring( point(-30924,25384), point(-25111,-31371), point(3.493940e+307,-12862), point(-274877906944,2.638318e+307))))),(geometrycollection( polygon( linestring( point(-10970,26949), point(9696,1.638180e+308), point(19028,-6499)), linestring( point(-3113,1028), point(-27218,12002), point(-12646,1152921504606846973), point(32668,-3294)), linestring( point(-22701,10), point(-16740,-1384), point(-576460752303423489,-32601))),linestring( point(-21918,-28605), point(-29772,29151), point(28566,17314), point(-30587,1.069356e+308), point(-12564,21651), point(6278,25969), point(26568,-28583), point(29024,-8586), point(-4098,-8462)))),(linestring( point(-24256,-2464), point(-3718,4951), point(6.186687e+307,-5065), point(-15837,-18653))),(point(9,7730)),(multilinestring( linestring( point(-2136.0806, 8208.4805), point(424,2938)), linestring( point(5019,4259), point(-3159,10016), point(17503,31638), point(137438953476,12069), point(1115,23769)), linestring( point(14276,28639), point(-6262,20677), point(-28172,-1621), point(13563,15720), point(29010,9.970654e+307), point(1073741825,-19415), point(17329,31506), point(30307,7.064123e+307), point(4.109082e+307,-3608), point(4084,8740)))),(point(10746,27811)),(polygon( linestring( point(-8890,1871), point(6.560764e+307,-23475), point(1785,11975)), linestring( point(-14111,33554436), point(32614,19396), point(28943,-27265)), linestring( point(19022,27268), point(67108861,-9364), point(17426,1073741821)))),(linestring( point(19196,8.681133e+307), point(-31036,-23569), point(18552,-11622), point(-27482,-9274), point(-12800,28450), point(-9021,-16311), point(1073741828,21771), point(4337,10496))),(multipoint( point(-32521,12571), point(-21404, 8386.7695), point(-5630.3042,297), point(-10565,-11967), point(131073,11217), point(-6718, -332.8125), point(-23607,70368744177666), point(-19890,1.517304e+308), point(4123,-20421), point(287,2469))),(point(-24100,20669)),(multipolygon( polygon( linestring( point(7.075561e+307,-12568), point(30215,-12072), point(26133,1.502518e+308), point(584,144115188075855869)), linestring( point(140737488355327,-19417), point(29993,-21418), point(1.248898e+308,-8977), point(-25596,-15757)), linestring( point(1.291090e+308,-21330), point(4.411525e+307,1.667346e+308), point(1874,-13044), point(-10224,27864))), polygon( linestring( point(8.044985e+306,-11159), point(-24392,-7654), point(13378,2842)), linestring( point(3.325605e+307,18414), point(7.314108e+306,7397), point(8829,7073)), linestring( point(29271,-33554429), point(10499,-12410), point(5448,13432), point(-22302,-2626)), linestring( point(17273, 6653.8047), point(-3907,4294967299), point(-21368,-9784))), polygon( linestring( point(1.174419e+308,-12358), point(-32084,-20047), point(11611,-11402)), linestring( point(25296,18107), point(31645,7756), point(-29468,31353), point(-17990,-24861)), linestring( point(30484,-26140), point(-20610,22731), point(2251799813685248,-12589)), linestring( point(30458,3.757050e+307), point(-22192,5.419426e+307), point(-2130,955), point(20556,20287))), polygon( linestring( point(-1255,-7640), point(12325,22100), point(2251799813685249,19957)), linestring( point(3.604796e+307,19750), point(2461,1.011376e+308), point(36028797018963970,-14693), point(-31296,-11839)), linestring( point(30821,-9718), point( 300.7031,28933), point(22456,-91)), linestring( point(26669,-25676), point(19779,8833), point(14288,-1638))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:160
delete from t where a =127  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:161
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(10097,6.919390e+307), point(13926,15877), point(13190,4398046511101), point(-20366,1.489281e+308), point(16324, 1681.4609), point(3645,6062)), linestring( point(-15284,3), point(16381,-32594), point(-12833,-19682), point(9.714661e+307,-4134), point(4282,-19816), point(-27545,-8037), point(29054,5.491971e+307), point(-9871.4277,2.981737e+307), point(-26051, 7948.2578), point(21481,9007199254740991)), linestring( point(-25193,2047), point(9.730212e+307,-29789), point(-11292,-9700)), linestring( point(-26850,1.575248e+308), point(21494,20632)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:162
replace into `test`.`t`(`a`) values (point(14381,-3153))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:164
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(7667,15959), point(-6786, 3276.7432), point(-31611,-10604), point(-7251,524292)), linestring( point(24834,-30944), point(9168,22030), point(15439,-18869)), linestring( point(-35,841), point(-22490,-7781), point(27498,19696), point(-25655,-8515)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:166
insert into `test`.`t`(`a`) values (geometrycollection( polygon( linestring( point(-14377,24488), point(-2788,1.689721e+308), point(27768,5316)), linestring( point(-5821.1997,1.133339e+308), point(-14790,70368744177666), point(3.040851e+307,-19778)), linestring( point(24987,806), point(1.289092e+308,768), point(9.018622e+307,28924)), linestring( point(-23068,26645), point(16912,-18415), point(-3880,2774))))),(multilinestring( linestring( point(7982,-32591), point(-30081,-31198), point(6.296510e+307,-20124), point(32317,7461)), linestring( point(738,-29046), point(36028797018963966,4332), point(-27702,2892), point(22585,-18049), point(-31916,-929), point(-13082,5572), point(-9830,1438), point(-23502,18461), point(-4280.2476,5.789856e+307)), linestring( point(1099511627775,-11069), point(1.427622e+308,-1750), point(-12200,-6424), point(-251,-868), point(2.783880e+307,28967), point(-2824,1.658594e+308), point(12872,-30296), point(-2556.0151,-21209)))),(multilinestring( linestring( point(18446744073709551613,10755), point(-27085,30409), point(12389,-25945), point(11248,-1697), point(863,22954), point(-26155,14), point(22958,1236)), linestring( point(-12846,-24892), point(30178,10508), point(65534,1.747462e+308), point(-25781,-25290), point(11724,-29594), point(19400,-14972), point(-3461.0977,-5487.4331), point(26395,134217726), point(2296,1099511627772)), linestring( point(11968, 6410.1875), point(-19822,25878), point(-1045,3087), point(-14366,1506), point(32646,26893), point(26854,14105)))),(multilinestring( linestring( point(1.147445e+308,24578), point(-16208,8832), point(3412,-8769), point(2798,23780)), linestring( point(-31168,15536), point(28722,-11350), point(-20879,29787)), linestring( point(-549755813889,-15883)))),(geometrycollection( geometrycollection( multipolygon( polygon( linestring( point(-28089,16331), point(-15846,14134), point(17179869181,6167), point(26690,-31379)), linestring( point(26908,-14430), point(4396,7.141750e+307), point(-29844,22380), point(16425,10131)), linestring( point(-22796,4505), point(19276,8.949814e+307), point(-18906,-22774), point(576460752303423487,-29433))), polygon( linestring( point(-12027,12351), point(1.506045e+308,24627), point(0,-15142), point(10870,2097150)), linestring( point(2147483646,15316), point(1048580,-7764), point(956,-11239)), linestring( point(9436,13912), point(21497,3440), point(7585,-2396))), polygon( linestring( point(-1546,-10041), point(-12193,67108864), point(-14743,-28357)), linestring( point(2608,-3031), point(18459,15854), point(-17183,23111)), linestring( point(11558,-3327), point( 3371.4033,-29743), point(-29243,-1567), point(15208,15177))), polygon( linestring( point(13756,-20131), point(-23299,-6072), point(1.094941e+308,-1984), point(4.088556e+307,9471)), linestring( point(-313,-15431), point(-26464,-20013), point(19684,26940), point(27558,4055)), linestring( point(6165,14701), point(12335,-32339), point(28061,-15319))))))),(geometrycollection( linestring( point(-32091,288230376151711746), point(-13248,1.156837e+308), point(14491,7.448580e+306), point(140737488355327,14818), point(11602,-5377), point( 6269.0771,37), point(-67108865,16369), point(2049,2450), point(22587,9007199254740994)))),(multipoint( point(-34359738372,5.648681e+307), point(10497,11562), point(-10617,1.260850e+308), point(13120,2147483646), point(29029,-18014398509481986), point(14633,-19466), point(-405,-19131), point(32767,-21964))),(multipoint( point(19955,1.328955e+308), point(-21930,31523), point(1.586314e+307,-5657))),(multipoint( point(1.357773e+308,13227), point(-31915,17351), point(26840,21100), point(19331,1.621143e+308), point(12127,-4081.9194), point(4.821636e+307,-11264), point(2797,11102), point(-7355, 7990.4297), point(-15868,-26489))),(multilinestring( linestring( point(4.228033e+307,65533), point(24595,-14774), point(14863,-19984), point(-5536,-21229), point(268435454,16539), point(2658,32193)), linestring( point(-20813,-14812), point(-23363,-7415), point(12171,-8992), point(137438953476,23718), point(51,-24298), point(18279,1.271310e+308), point(3092,3282), point(1.204117e+308,26562), point(-26676,1.631752e+308), point(-30395,27932)), linestring( point(-24289,-31183), point(-29434,67108861), point(-9023,22511), point(14013,22463)))),(multipolygon( polygon( linestring( point(-14334,-15187), point(-24905,-15033), point(-18906,-18549), point(-4156,-30847)), linestring( point(18014398509481983,7), point(-24981,-32151), point(23392,9.437216e+307)), linestring( point(-8192,15066), point(16294,1223), point(8.710082e+307,28064), point(-32646,1.692828e+308)), linestring( point(-3329,-19341), point(1048580,-30977), point(24505,6.873110e+307), point(1.772949e+308,-7883))), polygon( linestring( point(-23629,-21212), point(29951,-17272), point(1.760844e+308,26365)), linestring( point(10091,30165), point(3913,21706), point(1.497995e+308,509), point(12982,28173)), linestring( point(-25966,4.742599e+307), point(-30315,2.282473e+307), point(-21960,-11854)), linestring( point(6935,1028), point(-17858,24544), point(-28276,-3209))), polygon( linestring( point(576460752303423484,10118), point(-8242,1285), point(-19414,3351)), linestring( point(26386,18446744073709551614), point(4023,-12824), point(22326,23364)), linestring( point(26008,7011), point(-6027,1.719869e+308), point(-3434,3.147183e+307), point(-11771,-22114)), linestring( point(-5798,1.458378e+307), point(1125899906842625,3646), point(-19205,8.914668e+307), point(13229,2468))))),(polygon( linestring( point(13727,-1470), point(-26817,-14658), point(-32184,9.573719e+307)), linestring( point(-6841,8.609158e+307), point(4294967298,-10212), point(30829,-15914), point(-2147483652,-24829)), linestring( point(7465,-19909), point(-25348,14650), point(-8859,9964), point(-30342,-4082)), linestring( point(-14364,10599), point(-18629,17283), point(-8423,21986)))),(multipoint( point(-18208,4887), point(-2646,6))),(polygon( linestring( point(-19796,1125899906842620), point(4294967299,4145), point(-25709,-20878)), linestring( point(27688,-17138), point(22249,-28872), point(-32049,-21922), point(-19772,-10948)), linestring( point(70368744177663, 8119.6641), point(1125899906842628,-1098.3447), point(11858,-18765)), linestring( point(3622, 5292.5703), point(1.746491e+308,-23143), point(-17836,-17944), point(-41,-3499)))),(linestring( point(3.143965e+307,-11353), point(18643,27195), point(-8818, 8524.4043), point(16386,31397), point(-8144,-32500), point(-6036,-710), point(-6933,-16), point(-8409,3.886994e+307), point(6657,8.345358e+307))),(multipoint( point(29635,24000), point(1.337434e+308,8868), point(2077,-3905), point(31288,10408))),(polygon( linestring( point(-21401,28978), point(1.089554e+308,562949953421315), point(-8388611, 3594.0000), point(-28011,576460752303423488)), linestring( point(5.489568e+307,1.503969e+308), point(14038,-36), point(5.977874e+307,1.646182e+308)), linestring( point(-147,-28133), point(34359738367,-19034), point(22815,5442)))),(linestring( point(-21419, 701.6152), point(12,25994), point(-22650,12376), point(21069,12800), point(-11057,22141), point(19785,1393), point(-6571,1.352796e+308), point(-4078.4263,27827), point(5736,12780))),(geometrycollection( polygon( linestring( point(2809,30195), point(-3702,-9744), point(1,-17546)), linestring( point(5,137438953475), point(26383,-8747), point( 3774.5781,1.707307e+308)), linestring( point(2.098884e+307,1.433103e+308), point(-24318,-4885.3433), point(14657,19315), point(1.211476e+306,-11165)), linestring( point(6414,20463), point(-5965.4966,7488), point(8898,-3356), point(-3540,4.992587e+307))))),(point(30934,32423)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:169
insert into `test`.`t`(`a`) values (geometrycollection( multipolygon( polygon( linestring( point(3136,1073741828), point(-22599,28219), point(16777217,29639), point(6.957578e+307,-17049)), linestring( point(22004,1.741179e+308), point(16361,23414), point(9.250104e+307,4427), point(-29879, 5575.2295)), linestring( point(-23408,-22996), point(33554434,-32365), point(-18000,31710), point(2423,-22096))), polygon( linestring( point( 5842.9258,-31349), point(67108865,-3209), point(-20748,19908)), linestring( point(-3303,-17866), point(-23874,8796093022211), point(-1532,26688), point(1.527436e+307,31542)), linestring( point(-9221,18227), point(126,24079), point(-137438953470,-27334), point(3460,-10693)), linestring( point(-24710,8451), point(-1595,16546), point(-509,1.074132e+308), point(14280,2574))), polygon( linestring( point(24295,11100), point(15144,10369), point(-31222,-25325)), linestring( point(13117,-620), point(-6449,-423), point(-1260,-2410), point(-2699,-8311)), linestring( point( 4861.8359,2006), point(-14396,67108868), point(1854,-9991.2188), point(4,-13858))), polygon( linestring( point(9.658228e+307,140737488355331), point(-18684, 3505.4414), point(3288,24778), point(-27156,-3001)), linestring( point(-1083,21944), point(-536870915,-10971), point(1.221521e+308,-14810)), linestring( point(-9850,-30198), point(16435,-7496), point(30777,-2023), point(3.417013e+307,27484)))),polygon( linestring( point(-72057594037927936,281474976710653), point(1367,-400), point(26765,268435453), point( -4.4883,6255)), linestring( point(-4550,-27178), point(-10033,-8606), point(-29994,-8644), point(21535,-7180)), linestring( point(1.263447e+308,-28788), point(-14458,11949), point(-26294,5368))),linestring( point(-4503599627370500,-20148), point(18718,-8283), point( 2737.3740,28169), point(-19375,-8212), point(-20411,-17636), point(28379,12703)))),(multilinestring( linestring( point(-5847,-3616), point(-13866,12304), point(-22095,27470), point(-13022,-7512), point(536870911,65), point(14381,67108860), point(13555,-24680), point(1166,5.142766e+307), point(20217,2051)), linestring( point(-30040,-10836), point(1.475100e+308,-12351), point(330,-24711)), linestring( point(-29668,-8875), point(1074,19887), point(2057,24959), point(10435,-9551), point(1.280788e+308,3992), point(8966,3708), point(2590,28689), point(1.634162e+308,-32032), point(5923,-13342)))),(multipolygon( polygon( linestring( point(1021,-2305843009213693948), point(-30199,-21758), point(-23959,-8956), point(-26643,-27072)), linestring( point(3.620719e+307,-793), point(-16940,-15454), point(6.578467e+307,-8986), point(-28750,-24573)), linestring( point( 6366.7568,-18409), point(1125899906842620,28738), point(-11682,-9269), point(24033,1656))), polygon( linestring( point(21220,-506), point(27037,28334), point(-32021,18716), point(-2759.9595,1.486423e+308)), linestring( point(5117,18922), point(-27415,-5773), point(-5286,3768), point(25370,-27988)), linestring( point(24315,9.266133e+307), point(-23838,2097151), point(-1642,2.510667e+307), point(1079,25665)), linestring( point(24758,124), point(9.405335e+306,27559), point(32632,-19860), point(2770,19821))), polygon( linestring( point(577,-8351), point(-15798,60), point(-14954,23955), point(12121,31720)), linestring( point(1.116213e+308,1.623960e+308), point(27479,17158), point(15302,26119), point(1.525248e+308,-7893)), linestring( point(9007199254740995,25575), point(6009,-14569), point(5399,1.461329e+308), point(-9959.8701,-24456))), polygon( linestring( point(6382,2668), point(-7854,16777216), point(6993,-7965.4150)), linestring( point(16175,-5394.3408), point(-24668,15899), point(1713,23105), point(-26387,-28641)), linestring( point(-2614,17837), point(-8465,2147483652), point(-3701.2202,7289))))),(multipolygon( polygon( linestring( point(-9223372036854775806,19281), point(-23386,27049), point(3781,-1411.8223), point(-3064,-23432)), linestring( point(32103,19727), point(-3600,8893), point(1210,30423)), linestring( point(-16121,-3185.2021), point(-5624,13694), point(1,-15488)), linestring( point(17420,11195), point(-13393,9857), point(-30660,-19230))), polygon( linestring( point(-18655, 5847.8047), point(-24421,30814), point(-30426,1152921504606846973), point(-7284,17)), linestring( point(19122,-28004), point(-12219,2292), point(-14324,-5460)), linestring( point(-14310,1.148115e+308), point(-21462,4241), point(-11124,8.778306e+307), point(22795,-12722))))),(multipoint( point(-26488,-17657), point(-23501,4636), point(9858,6376), point(28845,1947), point(25426,-274877906947), point(-8589934594,-18190), point(-8589934595,-4304))),(point(13193,-8603.8311)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:172
insert into `test`.`t`(`a`) values (multipoint( point(2097149,8.620441e+307), point(-20050,-12338), point(-510,30093), point(-3917,14291))),(point(14732, 3296.7617)),(geometrycollection( point(-17468,5.828290e+307),multipolygon( polygon( linestring( point( 6538.6699,24903), point(-20273,576460752303423489), point(14128,131072), point(1784, 9300.4629)), linestring( point(-28041,-29503), point(-1191,7.138356e+307), point(3.817201e+307,32772), point(-18685,-27772)), linestring( point(27404,8.566560e+307), point(22013,22598), point(27216,15387), point(32205,1.317987e+306))), polygon( linestring( point(12418,-16384), point(-5987,15571), point(-17014,129)), linestring( point(12247,-27944), point(-32036,1.229218e+308), point(-9224,-5106), point(4096,-29688)), linestring( point(-12288,30976), point(17592186044415,262147), point(24942,-25056), point(-5488.7739,256)), linestring( point(1404,274877906944), point(12342,20396), point(-6391,-18602))), polygon( linestring( point(-803,-1793), point(-9979,9106), point(-18612,11167)), linestring( point(6.025872e+307,-28407), point(-9348,-28532), point(22313,-2782)), linestring( point(-29780,2.872367e+307), point(-4950,7185), point(12235,1.628336e+308)), linestring( point(-4988,25309), point(27389,-17161), point(8.061525e+306,14171)))))),(polygon( linestring( point(-9623,-31119), point(-5905,3045), point(2.041198e+307,-4044.4517)), linestring( point(25469,-32724), point(892,-30705), point(-9565.6543,-11855)), linestring( point(-5350,24509), point(-28622,-11923), point(2.202621e+307,23133), point(31326,16568)))),(geometrycollection( geometrycollection( polygon( linestring( point(0,12067), point(11642,-8103), point(23197,3.306003e+307), point(13811,17704)), linestring( point(68,-20188), point(28657,31528), point(-8929,-13310), point(31557, 2723.6748)), linestring( point(-11705,5336), point(882,21123), point( 9174.4883,-3836), point(3.457023e+307,-1825))),geometrycollection( multilinestring( linestring( point(9.925661e+307,16710), point(6.858012e+307,22414), point(32738,20611), point(2.490662e+307,-19252), point(3315,23195), point(23396,-31720), point(6268,17904), point(65,19608), point(-1318,1.006380e+308)), linestring( point(-1073741828,-30634), point(29494,-1437), point(-26429,7526), point(7734,27411), point(1.334288e+308,20336), point(9994,-27681), point(24310,25717), point(18301,4585), point(-8186.0303,-5523)), linestring( point(-5243.4634,16980), point(-7313,32739), point(-29597,68), point(14903,4.901505e+307), point(20847,-20794), point(9.940226e+307,6186), point(28779,17522)), linestring( point(514,23119), point(18014398509481987,67108861), point(-8367,19690), point(16470,13622))),point(-8543,3.562180e+307)),multipolygon( polygon( linestring( point(-3142,39), point(-14510,3308), point(-15665,23504)), linestring( point(24862,-10805), point(8539,24774), point(-11847,1.410638e+308)), linestring( point(8194,-30488), point(22978,29137), point(4432,1.010565e+308), point(-3049,29923))), polygon( linestring( point( 1180.9229, 7884.9766), point(3131,-2227), point(-20473,3794)), linestring( point(-8811,3977), point(-13745,7517), point(-15678,140737488355328)), linestring( point(17592186044417,6240), point(-4929, 211.4873), point(12564,17309))), polygon( linestring( point(-6082,5055), point(19586, 8370.0273), point(19474,1278)), linestring( point(9223372036854775807,274877906944), point(6.380570e+307,-3230.2495), point(5.275134e+306,-6759), point(-1291,-21973)), linestring( point(16834,18627), point(-13230,-30653), point(4713,4084)), linestring( point(10417,-14512), point(3966,-14718), point(-22136,-14734), point(-23557,-11294))))),multipolygon( polygon( linestring( point(4187,-1305), point(19582,-11522), point(22221,31447), point( 3745.9111,22828)), linestring( point(-29250,23660), point(28793,30736), point(-6588,-19410)), linestring( point(-20846,2.709057e+307), point(9.957625e+307,-18143), point(-18319,-6057), point(18733,-11752))), polygon( linestring( point(18326,-5211.9668), point(4398046511108,-32618), point(-13734,1.209898e+307)), linestring( point(-22424,25032), point(-20341,-17469), point(1.412532e+308,25430), point(-7474.0029,-20871)), linestring( point(-6278,26452), point(-7225,6.874571e+307), point(-26398,4.324661e+306)), linestring( point( 950.2959,1.249183e+308), point(-29525,-32486), point(-26112,26628)))),point(28491,-114))),(point(24144,19339)),(polygon( linestring( point(-1163,675), point(-20127,32554), point(27076,5029), point(1.452251e+308,-7704)), linestring( point(-28368,29172), point(-25784,524286), point(15166,26769), point(-17862,1.726782e+308)), linestring( point(12067, 6582.3340), point( 894.4932,16777218), point(-5691,1.319962e+308), point(3949,7567)), linestring( point(-14518,-21684), point(5167,12479), point( 3752.0283,-27298), point(27278,25077)))),(multipoint( point(-13575,-23451), point(-8795,-19299), point(6072,17356), point(11946,-2190), point( 1175.9873, 2988.1250))),(point(10593,25286)),(multilinestring( linestring( point(13905,5.233653e+307), point(-28366,6.013509e+307), point(-4054,2946), point(11297,18014398509481985), point(-21448,20757), point(770,-9899)), linestring( point(-6309,15771)), linestring( point(8797,5), point(24139,-15720), point(2.569360e+307,-19161), point(1084,8519), point(10305,-17987), point( 6077.9746, 6570.6777), point(28680,-2809)))),(multipolygon( polygon( linestring( point(-18816,32767), point(-1643,-8572), point(-3842,9068)), linestring( point(3, 9166.1523), point(-19769,26992), point(-1135,13932)), linestring( point(9428,31041), point(7701,-28714), point(-6733,-4721), point( 9836.4180,8.253934e+307)), linestring( point(21215,-158), point(33554433,266), point(-6220,-812), point(-12035,30268))), polygon( linestring( point(1048575,-5179), point(-12931,-17039), point(7872,22771), point(-8026, -992.7832)), linestring( point(-9525,20033), point(-16536,18954), point(11545,-820)), linestring( point(6.640574e+306,29326), point(-16528,9935), point(-32518,16066), point(5774,-6286.2578))), polygon( linestring( point(19654,-4428.9033), point(1.351124e+308,-14873), point(268435455,27713), point(-29450,-8671)), linestring( point(-1156,100), point(-11958,1585), point(17144,17236)), linestring( point(31798,-21906), point(-17748,3.991181e+307), point(5301, 3298.8545))))),(linestring( point(2891,-25007), point(19022,32425), point(-29452,-7580), point(13120,68719476735), point(-27115,-16734))),(multipoint( point(4600,-32113), point(-16098,25347), point(-2152,-5695), point( 5286.3613,23784))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:174
insert into `test`.`t`(`a`) values (multipoint( point(-24320,29681), point(22605,1.033247e+308), point(-23930,-3948), point(-17179869180,-7355), point(-32404,-2929.5298), point(13587,5994), point(15283,8.408903e+307), point(16049, 8473.3086), point(11923,28961))),(linestring( point(-7324,-19008), point(1597,-20920), point(-13413,30739), point(-9770.6641,-6115))),(multipolygon( polygon( linestring( point(2.788514e+307,-18437), point(-20546,23732), point(1.207094e+308,-2579), point(1.542738e+308,22292)), linestring( point(1.004723e+308,-5712.8945), point(27330,-5070), point(-25641,31581)), linestring( point(6.914459e+307,-25004), point(-18963,680), point(1.461353e+308,1.518027e+308)), linestring( point(-19208,18809), point(2642,27376), point(13190,-25754), point(-10764,-29508))), polygon( linestring( point(26309,5906), point(-3994,9383), point(29838,8796093022204)), linestring( point(5271,1.204318e+308), point(24176,25308), point(-15658, 784.1104)), linestring( point(-32072,-14493), point(524285,28347), point(-2143,21717), point(1.643502e+308,11119))))),(multipoint( point(4611686018427387901,-16129), point(13235,20581))),(polygon( linestring( point(-14746,72057594037927939), point(-5498,-31558), point(-17608,3919), point( 8947.2344,2893)), linestring( point(17289,4.476668e+306), point(1.052685e+308,3.790123e+307), point(-21600,29604), point(27450,7504)), linestring( point(274877906943,-11837), point(4296,5181), point(25219,-17755)), linestring( point(9610,-9642), point(-2016,68719476735), point(3021,-30401)))),(polygon( linestring( point(28355,-16536), point(-27243,21535), point(-25463,238)), linestring( point(-12794,1.304161e+308), point(1029,-9264), point(-7787,-20059), point(-562949953421315,-28120)), linestring( point(-8713,3141), point(17568,2026), point(2586,-4503599627370493)), linestring( point(32772,-15974), point(26547,-10165), point(-32470,24983), point(21373,-26269)))),(linestring( point(1.096789e+308,-26493), point(-26502,-20369), point(10595,-17935), point(-12560,-28976), point(-8718,1.042037e+308))),(multipoint( point(1.500868e+308,-21389), point(-20065,30111), point(562949953421316,29442), point(1.385664e+308,2604), point(31767,-24414), point(-8636,35184372088836), point(-9545,-23027), point(-7719,8483), point(3.831599e+307,1.149223e+307))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:175
insert into `test`.`t`(`a`) values (point(-13709,549755813888)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:178
insert into `test`.`t`(`a`) values (linestring( point(-25477,-29359))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:183
insert into `test`.`t`(`a`) values (polygon( linestring( point(4731,-31030), point(20517,763), point(-30431,2.940828e+307)), linestring( point(27187,4357), point(-33554434,1.418682e+308), point(13260,-262140)), linestring( point(16559,-262148), point(23522,1.583252e+308), point(18268,32087)))),(multipoint( point(1048580,-25782), point(-32340,2147483647))),(multipoint( point(-19467,-13883), point(-14385,24895), point(933,4194305), point(17720,-8041), point(-29720,30004), point(1.753281e+308,7825))),(point(22377,6325)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:185
insert into `test`.`t`(`a`) values (polygon( linestring( point(8.628849e+307,3.625640e+307), point(9.346589e+307,-10816), point(-8122,-18900), point(-4133,21935)), linestring( point(-9247,252), point(1099511627774,29463), point(2134,1.548961e+308)), linestring( point(27000,20722), point(-576460752303423485,19627), point(10089,28712), point(4.346914e+307,-15934)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:187
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(10944,1.289573e+307), point( -429.4453,562949953421309), point(15889,-23480)), linestring( point(2.384493e+307,14209), point(23800,-65535), point(29754,23209), point(25199,-28746)), linestring( point(2147483646,-30554), point(1.668551e+308,-20651), point(2355,-19478), point(-5988.1084,3762))), polygon( linestring( point(-22171,-9789), point(2147483648,20436), point(-4064,-27176), point(16848,-21358)), linestring( point(-9025,-13129), point(4.202009e+306,18897), point( 4544.2578,-11066), point(1.643473e+308,35184372088828)), linestring( point(1.116856e+308,13513), point(27116,-16387), point(3361,-1738), point(-20592,5096))))),(linestring( point(5.783823e+307,7.527757e+306), point( 579.7559,24843), point(-16896,-2262), point(30331,13849), point(5.080814e+307,3203))),(point(6658,15539)),(linestring( point(2.490103e+307,-8912), point(-28534,10286), point(14295,1.596633e+308))),(geometrycollection( polygon( linestring( point(2251799813685245,18592), point(-3826,-20230), point(70368744177662,1.379782e+308), point(-29861,-21958)), linestring( point(-16750,21070), point(1026,32546), point(8470,22404), point(20662,15112)), linestring( point(-3991.4238,-1957), point(3715,8130), point(-318,18019), point(24416,261)), linestring( point(-17456,-6243), point(17260,-962), point(7684,18014398509481985), point(28731,8977))),linestring( point(27467,-10700), point(-22496,16128), point(3505,8830), point(-13798,25444)),point(-28057,68719476735))),(geometrycollection( point(-29752,22211))),(geometrycollection( geometrycollection( point(-7845,24288),geometrycollection( point(144115188075855875,6.887069e+307),linestring( point(2427,-20283), point(31333,-4503599627370495), point(-10682,36028797018963965), point(-736,12487), point(16083,-10994), point(12244,9031), point(25253,5.109673e+307), point(-17981,8183), point(9258,8.112833e+307), point(-7740,28607)),multipolygon( polygon( linestring( point(-4565,-16864), point(28838,21047), point(24611,28035), point(9.411780e+307,-20977)), linestring( point(5704,-24949), point(29276,-2572.8325), point(1099511627772,-16261)), linestring( point(7506,-19960), point(-9663,-6738), point(25205,1.020351e+308))), polygon( linestring( point(-17869,-18817), point(1849,4194307), point(30080,-4912)), linestring( point(-152,26494), point(6773,32354), point(-3656,27030), point(31895,-18147)), linestring( point(-28995,14218), point(29626,-8), point(5968,1329), point(633,1.522710e+308))))),multipoint( point(-7325,-2215), point(16185,8386), point( 6651.0430,-32137), point(-29869,5.877146e+306), point(7049,536870916), point(-17552,-12799), point(-14746,-21477), point(-7818,-23524), point(-30037,1.483358e+308), point(30177,27226))),point(27210,17077),point(23301,-24210))),(geometrycollection( multipolygon( polygon( linestring( point(14318,25462), point(-22693,-20933), point(14277, 4361.6738)), linestring( point(-19571,-12470), point(7785,30783), point( 5540.6348,-23132), point(-6170,20502)), linestring( point(65536,-2251799813685248), point(14656,99), point(-24187,-21205), point(-268435453,7205))), polygon( linestring( point(13882,-5561), point(3.750017e+307,-12629), point(12469,-25273)), linestring( point(5.678967e+307,8.860315e+307), point(13560,3295), point(1.025196e+308,25523)), linestring( point(-27272,-14439), point(12148,10428), point(8429,11699), point(4294967294,-5526)), linestring( point(-26352,4611686018427387900), point(-16062,32765), point(-7551,-27983))), polygon( linestring( point(4030,9864), point(3.941728e+307,9.868231e+307), point(11902,16889), point(3.265524e+307,-27800)), linestring( point(30061,-22702), point(4611686018427387904,-27808), point(5.805609e+307,4242)), linestring( point(-2899,5101), point(5073,15151), point(67,1.636576e+308)), linestring( point(134217724,27451), point(68719476732,32626), point(-16448,22280))), polygon( linestring( point(-2803,5263), point(1.216971e+308,167), point(18398, 3998.3838)), linestring( point(-17179869184,9.185095e+307), point(-1568.9902,-18424), point(1.193520e+308,4)), linestring( point(-25879,-174), point(6.870922e+307,1675), point(-4829,6351)), linestring( point(-31074,-16077), point(15542,18894), point(-6548.5181,5975)))),point(7959,-1619),multipolygon( polygon( linestring( point(3386,21776), point(5939,20964), point(-297,-15705), point(13380,11925)), linestring( point(21001,-25125), point(21895,576460752303423486), point(16961,-22413)), linestring( point(131070,-6559), point(-23658,-21093), point(-10222,1.521972e+308))), polygon( linestring( point(9.078255e+307,30553), point(2.763755e+307,15595), point(-27920,29712)), linestring( point(5388,-6646), point(-1370,15604), point(10826,-11084)), linestring( point(-6611.5317,8611), point(3.023774e+307,1.350935e+308), point(-22536,956), point(-13856,68719476736))), polygon( linestring( point(34359738364,-18781), point(-29920,-10215), point(-23359,-27980), point(-14493,8882)), linestring( point(-29284,8269), point(-23630,-5489), point(-19826,425), point(1.065086e+308,-2030.6069)), linestring( point(12945,21607), point(258,-8354), point(1.680432e+308,-27329), point(1873,13681)), linestring( point(30731,18893), point(30040,-4051.5005), point(-2327,28206), point(11443,-29117))), polygon( linestring( point(399,34359738371), point(-1944,8193), point(-13602,12101), point(31341,-10230)), linestring( point(-19794,1.551855e+307), point(10823,-2147483644), point(5331,31923)), linestring( point(24315,-31780), point(-32139,4667), point(-9170,16962)))))),(point(362,1340)),(multilinestring( linestring( point(24939,-5627), point(-32051,10289)), linestring( point(13987,-23264), point( 1804.5225,27999), point(-16966,-9816)), linestring( point(1.006089e+308,4244), point(8192,30227), point(11439,2333), point(-2872.3643,1.510006e+308), point(31074,19573), point(-12175,2440), point(-24816,-6490), point(144115188075855869,-22737), point(4663,15542), point(-29545,72057594037927933)), linestring( point(3.890899e+307,7263)))),(geometrycollection( multilinestring( linestring( point(-22164,-3769), point(6728,27028), point( 4778.4756,813), point(9.752841e+307,-7182), point(-31830,-713), point(62,-5507)), linestring( point(24388,8629), point(-8589934591,25139), point(23976,11682), point(2301,2), point(-2927,10947), point(-14877,6.682533e+307), point(9591,-29909), point( 2651.0820,-24118), point(-5291,-30111)), linestring( point(22477,-17265), point(-26064,1.665079e+307), point(-26280,24860))),geometrycollection( geometrycollection( multipoint( point(1.403255e+308,-2422.1875), point(1.063790e+308,1.684808e+308), point(3283,-34359738365), point(-3341,27008), point(14719,-18730)),geometrycollection( multipolygon( polygon( linestring( point(21819,10498), point(29137,1.290072e+308), point(-30175,27826)), linestring( point(29908,12254), point(-6626.7109, 449.1074), point(-12796,-5383)), linestring( point(28702,19951), point(1.199897e+307,1.605032e+308), point(20639,10780), point(-14035,6383))), polygon( linestring( point(-18342,484), point(5176,-6203.1919), point(13683,1.366901e+308), point(1.544490e+308,13986)), linestring( point(14251,23026), point(-13626,31654), point(27124,17179869186)), linestring( point(-134217728,65535), point(11686,-4047.8643), point(-8805,-24059)), linestring( point(6663,4), point(25280,13004), point(274877906947,28503))), polygon( linestring( point(-8169,-28152), point(6.870011e+307,274877906946), point(-4390,-31237)), linestring( point(-20806,19625), point(8111,2.563524e+307), point(-32415,-25200)), linestring( point(-1129,1.318950e+308), point(15106,28), point(-27469,6.617128e+307)), linestring( point(-30444,-7936), point(-19629,-17445), point(-1667, 6058.6904), point(-3814,-18894)))),multipolygon( polygon( linestring( point(-7863,-17793), point(4620,-17762), point(1.643860e+308,13330)), linestring( point(3,-24739), point(-18409,8531), point(20859,-20857), point(-8229.9844,-4468)), linestring( point(16964,-19982), point(31071,-26405), point(-20630,-17254), point(-25165,-11919))), polygon( linestring( point(1.989417e+307,-28048), point(9038,70368744177667), point(8796093022204,30789)), linestring( point(13014,20), point(14181,3761), point(1092,-30796)), linestring( point(11509,3.225154e+307), point(-2199023255551,-11665), point(5057,-8202), point(-18208,28238))), polygon( linestring( point(11668,14424), point(21219,-15853), point(144,-6401.7095)), linestring( point(-31485,1843), point(22795,14229), point(1152921504606846977,-10560)), linestring( point(-14569,-27682), point(14445,-1319), point(-8192,-904))), polygon( linestring( point(22137,-18444), point(1.158747e+308,-3478.1328), point(8388612,7.663518e+307), point(1774,-8811)), linestring( point(23377,274877906940), point(26745,21918), point(21279,1.688008e+308)), linestring( point( 2953.3457,16887), point(8.360267e+307,-6318), point(11730,-12718), point(19998,-27588)))))),polygon( linestring( point(-29061,-20951), point(-15961,1195), point(-16262,25480)), linestring( point(9177,26160), point(-1392,29800), point(2094,-7425.0332), point(-25524,25264)), linestring( point( 7885.3848,-25666), point(1269,10474), point(23501,-35184372088830)))))),(polygon( linestring( point(9.382600e+307,-15619), point(9685,-4831), point(22722,-18276)), linestring( point(12311,15), point( 7734.9395,2326), point(-21404,16777215), point(12121,-21919)), linestring( point(18308,-1099511627774), point(10375,-508), point(6235,-8372)), linestring( point(15312,555), point(-24819,17243), point(18688,24018)))),(multipolygon( polygon( linestring( point(2672,67108865), point(16208,-1756), point(9907,16014)), linestring( point( 7247.3652,18976), point(30639,-21296), point(-257,3.479518e+307)), linestring( point(27191,23769), point(-18184,-19048), point(14679,-12717), point(1.314631e+308,-68719476736))), polygon( linestring( point(1.269784e+307,21441), point(-32206,-26835), point(1025,12324), point(-26090,4.279950e+307)), linestring( point(5.927412e+307,-12527), point(2147483648,-9307), point(-18624,-13014)), linestring( point(24601,2.275499e+307), point(19133,23191), point(-24677,24030))))),(geometrycollection( geometrycollection( point(1.577430e+308,-4105)))),(linestring( point(-6502.8779, -729.1816), point(32634,-12385), point(-27145,7872), point(1.121553e+308,5961))),(polygon( linestring( point(22037,-31892), point(1.012821e+308,21689), point(-24986,4880), point(-24377,29659)), linestring( point(12343,-25330), point(11773,13402), point(8025,30446)), linestring( point(1998,-21498), point(9.040757e+307,-13205), point(-19764,17493)), linestring( point(27940,-31965), point(-24509,26108), point(-1265,-10515), point(-1898,10975)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:188
insert into `test`.`t`(`a`) values (point(-2305843009213693955,-6310.8643)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:189
select a from t where a ='16383'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:190
select a from t where a ='2016-11-11'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:192
insert ignore into `test`.`t`(`a`) values (multipoint( point(1125899906842628,5285), point(12540,4294967297), point(9.608823e+307,30610), point(19124,-1862), point(-23753,-9670), point(993,-18317), point(-27884,685), point(-2308,-12105), point(25185,27217), point(7242,6764))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:193
select sql_buffer_result distinct distinct a from t where a =1  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:196
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(-20626,31609), point(25114, 1536.7490), point(-1215,-16203), point(-6943,16933), point(-21937,-403), point(29855,8189)), linestring( point(9481,9223372036854775806), point(-10393,30386), point(18560,22090), point(-8762,-12070), point(-30353,1020), point(-23822,28509), point(31989,31324), point(26358,4722)), linestring( point( 5243.9102,1591)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:200
insert into `test`.`t`(`a`) values (multipoint( point( 2236.0391,24278), point(-22773,-12472), point(1.696306e+308,2147483646), point(-14413,-216), point(-12647,15877), point(9122,-16326), point(-16906,19939), point(231,27242), point(29635,-21431))),(geometrycollection( geometrycollection( polygon( linestring( point(-30822,9350), point(30018,-17818), point(70368744177663,-21196), point(-11952,4294967295)), linestring( point(-7637,12393), point(-14966,-10756), point(-16121,23163)), linestring( point(6830,1.704591e+308), point(20942,-5062), point(1.217112e+308,-16381)), linestring( point(1.043120e+308,11460), point(6724,-11925), point(17197,-26749))),point(11050,9.805110e+307)),multipoint( point(274877906942,-10872), point(-3447.8813,-14473), point(4.592899e+307,-19162), point(-30437,70368744177661), point(-8611,-31342)),polygon( linestring( point(28592,27500), point(7525,2251799813685249), point(-26370,-18349), point(17398,13415)), linestring( point(14528,3.284962e+307), point(-24677,-26796), point(-8663,-16177), point(-9773.7549,-25371)), linestring( point(-9146,68), point(6.997623e+307,5362), point(-4233,-21106), point(-17369,-30608))))),(multipolygon( polygon( linestring( point(9783,-679), point(5.324928e+307,4503599627370496), point(18233,13421), point(21577,24360)), linestring( point(-29075,-13509), point(-24592,1.630199e+308), point(5463,4309)), linestring( point(-29120,2708), point(5.726890e+307,16345), point(-24441,-17366))), polygon( linestring( point(17592186044415,-18555), point(-22422,7225), point(-6818,-2436)), linestring( point(26872,8555), point(19492,11359), point(-30399,1048578), point(-24237,-17089)), linestring( point(-5340,20838), point(5.006499e+307,-18074), point(-26423,-1135), point(-31175,-18502))), polygon( linestring( point(13730,31050), point(2300,32457), point(2913,-1288)), linestring( point(-11946,1.133749e+308), point(24361,-14646), point(-10945,-7765), point(5335,-5665)), linestring( point(-16183,16280), point(-28531,7989), point(18718,1270)), linestring( point(16777217,32273), point(28251,-18452), point(-2734,20919))), polygon( linestring( point(-3905,11162), point(-3515,26431), point(4.693831e+307,-23227)), linestring( point(14821,13136), point(1.396972e+308,-32301), point( 8538.7402,6459), point(26014,-30941)), linestring( point(-18567,3120), point(-22071,144115188075855871), point(-10423,-17696), point(5878,27693))))),(multipolygon( polygon( linestring( point(-22277,14032), point(22201,17160), point(-21516,5817), point(10350,-11582)), linestring( point(32645,-26508), point(1.758114e+308,-693), point(10434,3535)), linestring( point(12640,-13897), point(25544,18700), point(9.047199e+307,5982))), polygon( linestring( point(-24964,-19632), point(-32542,21756), point(27452,-1527), point(25808,-7076)), linestring( point(-6533,-32070), point(512,9.748183e+307), point(7531,-16247), point(-15894,10025)), linestring( point(-9630,27389), point(15298,-29975), point(1.796053e+308,-18880), point(-16936,4398046511106)), linestring( point(-6609,-17483), point(16388,7.614587e+307), point(20428,4038))), polygon( linestring( point(-32505,1.755583e+308), point(274877906948,-14188), point(-30884,-10304)), linestring( point(5391,-1403.8955), point(20153,24475), point(9936,1818)), linestring( point(1.507206e+308,2723), point(36, 4637.1602), point(-2850.3706,26713)), linestring( point(7992,12416), point(4569,18014398509481982), point(2251799813685252,-6450))), polygon( linestring( point(28573,-20135), point(-17340,-19090), point(18839,12559)), linestring( point(-17167,19464), point(9.043106e+307,-4798), point(28423,-29175), point(-5292,-9932)), linestring( point(5.702576e+307,1.089388e+308), point(-19876,-7380), point(-18781,-27082)), linestring( point(5013,-28949), point( 7351.2363,-23474), point(-268435457,-17239), point(22572,12784))))),(polygon( linestring( point( 4826.0820,8707), point(28355,31277), point(-9015,-3870.4629), point(1.573047e+308,-28878)), linestring( point(-25180,-8466), point(-31559,21275), point(4073,-26525)), linestring( point(10503,21905), point(7.212788e+307,-12830), point(-29289,536870908)))),(polygon( linestring( point(28442,17536), point(4.801076e+307,-13419), point(4503599627370497,10086)), linestring( point(-22055,-4029), point(-7888.8828,27181), point(-16704,-19549)), linestring( point(844,3669), point(-13099,1.674438e+308), point(-30391,-15730), point(-16448,-23909)), linestring( point(-27887,28603), point(-24859,1.059775e+308), point(2.299395e+307,-21559), point(4.761284e+307,19413)))),(multipolygon( polygon( linestring( point(28753,22279), point(-31799, 4185.3730), point(1048573,33554428)), linestring( point(-5497,12183), point(-19980,4.252880e+307), point(6.381755e+307,-16836)), linestring( point(-2601,4702), point(-9429,-22515), point(28262,-9434))), polygon( linestring( point(22270,8193), point(3.478684e+307,13295), point(6.216237e+307,26442)), linestring( point(-9007,17179869180), point(30767,6), point(-32169,13484)), linestring( point(716,1070), point(5.442775e+306,66), point(6178,24445)), linestring( point(10799,-17927), point(8619,-15042), point(1.255582e+308,2199023255552), point(17179869183,1740))), polygon( linestring( point(26270,21131), point(14438,2049), point(-8133,26706)), linestring( point(1.433028e+308,1713), point(-27190,16651), point(-8947,20786)), linestring( point(1.787957e+308,5.686636e+307), point(3481,1.678563e+308), point(14686,-21029), point( 4236.4072,-10814)), linestring( point(3.532218e+307,-26857), point(8537,24208), point(4398046511105,8.721726e+307), point(1.225319e+307,15227))))),(multilinestring( linestring( point(274877906944,8.900477e+307), point(-25773,2199023255552), point(2199023255552,-806), point(-4693,-4908), point(268435457,-10574), point(-26300,-27099), point(-5131.0845,28631), point(-23499,8358), point(7241,9758)), linestring( point(32122,15848), point(-24450,274877906941), point(661,-13679), point( -379.2188,5.403375e+307), point(31835,26750), point(4097,4.965505e+307), point(-21417,132), point(17592186044419,8810), point(-22259,-17691), point(-31715,2204)), linestring( point(-4170,6611), point(3.019255e+307,65), point(-2963.6855,7739), point(7,16777215), point(-22295,6174), point(1.102032e+308,-217), point(-1992,-11969)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:202
insert into `test`.`t`(`a`) values (multipoint( point(31383,1.596861e+308), point(25402,-28502), point(18697,-7421.4473), point(36028797018963970,10455), point(1.579933e+308,-12043))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:204
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(4427,28940)), linestring( point(12370,-1967.1123), point(-3362.2310,268435457), point(-13104,8746), point(-9879,-27596), point(-31562,1.169189e+308), point(-17546,35184372088828), point(-16775,20828), point(-11410,4035)), linestring( point(8.116336e+307,34359738366), point(4.932957e+307,9.760215e+307), point(-24740,28698), point(28087,1.645730e+308), point(2720,-3584.2505)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:207
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(-4465.7920,17584), point(22581,16700), point( 1571.1250,-10045), point(1.650476e+308,-28400)), linestring( point(28122,1.105615e+308), point(4672,27995), point(-6516,18471), point(-10373,-12793)), linestring( point(18498,-23540), point(-21414,5.262206e+306), point(2.171897e+307,17573)), linestring( point(-67108861,-32500), point(16388,1.306885e+308), point(18185,14), point(17592186044416,-7034)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:209
select a from t where a =0  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:210
select   a from t where a ='65525' and a =1  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:212
insert into `test`.`t`(`a`) values (point(30944,27432)),(polygon( linestring( point(-17345,32764), point(3.165604e+307,22419), point(-11016,12384)), linestring( point(-13830,4052), point(1.518830e+308,-2395), point(-12683,22723), point(-28148,1.729415e+308)), linestring( point(-9345,-22337), point(-32367,4094), point(-3461,-4), point(3602,1978)), linestring( point(2.101275e+306,30079), point(2097151,-3511), point(-4202.1543,24471)))),(multipoint( point(30279,3.287015e+307), point(12346,-16983), point(1.161452e+308,1.663794e+308), point(18812,10924), point(-11315,-4022), point(7855,9237), point(18343,25977), point(-12450,-9245.0039), point(-22221,1099511627773), point(7004,-23329))),(multipoint( point(-13884,14192), point(29701, 7558.9844), point(9370,184))),(linestring( point(-8153,-9125), point(-19649,1.182239e+308), point(-31136,-5002), point(-8179,-19989))),(multilinestring( linestring( point(-28129,-27058), point(-10747,13708), point(-23205,27739), point(9810,-29267)), linestring( point(8.066232e+307,132), point(13903,-19673), point(7187,20612), point(21954,24171), point(-14166,-68719476737)), linestring( point(3.793051e+307,-4186.3281)), linestring( point(5.507596e+307,26102), point(-3423,576460752303423491), point(20839,4695), point(16384,24766), point(22115,1.359064e+308), point( 6520.5586,-27010)))),(geometrycollection( geometrycollection( linestring( point(1374,-14676), point(13868,13928))),geometrycollection( polygon( linestring( point(-1048574,32589), point(-7953,11002), point(23881,-25836), point(6.263495e+307,1.084797e+307)), linestring( point(-32280,-29710), point(-4579.4414,8383), point(5.614991e+307,-21154), point(-20804,-23738)), linestring( point(-27070,-1811), point(21677,-6742), point(2324,23959)))))),(multipolygon( polygon( linestring( point(4093,10769), point(-11700,-30346), point(-17562,4.886885e+307), point(24133,2826)), linestring( point(512,17159), point(-17838,35184372088835), point(536870912,28643)), linestring( point(12186,-22083), point(-20527,-30659), point(28911,-365), point(-14346,21426)), linestring( point(31475,1.560414e+308), point(4398046511105,15729), point(4611686018427387903,16308), point(17179869183,28647))), polygon( linestring( point(-11897,9.977528e+306), point(6998,2.142428e+307), point(65532,-4194300)), linestring( point(-7641,1530), point(6012,28959), point(-31359,16138), point(-8166,-21758)), linestring( point(24465,31508), point(6359,1518), point(-3708,-7300))), polygon( linestring( point(-25953,14412), point(1586,1.313977e+308), point(17626,-11505)), linestring( point(4592,-29621), point(-4457.1382,9957), point(-2068.1704,-29494)), linestring( point(6936,15635), point(-24911,5396), point(9,6224))), polygon( linestring( point(-10899,33554428), point(-28808,-23576), point(18022,14883)), linestring( point(-24828,-140737488355329), point(-10122,35184372088830), point(-19256,2199023255556)), linestring( point(-2097153,28157), point(-4373,1125899906842628), point(-31620,7444), point(-3961,-19360))))),(geometrycollection( geometrycollection( multilinestring( linestring( point(25122,-6), point(4.221778e+307,1.408700e+308), point(5251,-25569), point(31651,19770), point(28139,25080), point(-6327,30906)), linestring( point(132,31902), point(131070,-8736), point(-1894,22590), point(17789,-70), point(-27003,1046), point(-2251799813685248,-30298), point(-18377,27164), point(-4780,7193))),point(1.434448e+308,-22759)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:214
insert into `test`.`t`(`a`) values (polygon( linestring( point(26125,-17232), point(9974,65537), point(-23057,-17465), point(-29746,4.582252e+307)), linestring( point(12,-8653), point(10786,-11826), point(-23814,1048572), point(-9007199254740996,-13231)), linestring( point(28040,13706), point(31672,14127), point(4.078570e+307,-68719476735)), linestring( point( 6025.4541,22893), point(-1263,-25933), point(-4349,288230376151711740), point(14788,-2800)))),(linestring( point(1.624351e+308,30670))),(geometrycollection( geometrycollection( polygon( linestring( point(-6630,-20633), point(-1679.1836,3961), point(-24183,-21955)), linestring( point(11032,16102), point(3.243322e+307,8617), point(9.439661e+307,-2084)), linestring( point(-18669,65532), point(14831,2260), point(31717,7.096892e+307)), linestring( point(20854,2138), point(15489,13491), point(-24848,-2017), point(-4630,-27896))),linestring( point(29387,-29007))),geometrycollection( multilinestring( linestring( point(-30447,-4420), point(-32392,-1932), point(32564,-20607), point(1.736186e+308,-6124), point(5326,3567), point(-8807,-22099), point(-7302.0244,-6048), point(27494,-33554428)), linestring( point(1.762240e+308, 9246.1934), point(18928,-20339), point(-10162,-6919))),polygon( linestring( point(29071, 590.4238), point(30454,-10215), point(17096,8388608), point(27936,-22061)), linestring( point(11036,-24693), point(-7260,13542), point(15893,9952), point(137438953472,29469)), linestring( point(-15531,21098), point(-25349,137438953476), point(-21848,-14160), point(-27607,-19577)), linestring( point(24067,20703), point(22025,-5382), point(-28462,-21493), point(5518,8566))),geometrycollection( point(13490,-27869))),geometrycollection( linestring( point(-22447,1552), point(1.278071e+308,-5678), point(20481,2.687274e+307), point(24115,6209), point(-29672,1.686964e+308)),polygon( linestring( point(1.943473e+307,15885), point(-17760,16384), point(-13508,15097), point(1.292065e+308,-26592)), linestring( point(-262142,262147), point(-2529.6187,-30666), point( 6574.2070,28646), point(-13160,20010)), linestring( point(24105,-1153), point( 8745.0137,1022), point(-3138,268435452))),geometrycollection( multilinestring( linestring( point(-1959,18245), point(21312,14672), point(-5267.7856,-4150), point(7016,-17954), point(7014,27606), point(3805,28468), point(1.297135e+307,-23114), point(5.307253e+307,6649), point(-20483,-25834)), linestring( point(-7650,17169), point(-7871,4794), point(21403,4954), point(2.622948e+307,8311), point(9157,14355), point(1337,10036)), linestring( point(15134,18298), point(23989,-8796093022209), point(23612,10688))),geometrycollection( geometrycollection( point(8387,2.122068e+307),geometrycollection( linestring( point(-27878,-20848), point(2336,-10265), point(-27741,1.340947e+308), point(14301,-4656.1855)),multipoint( point(-28844,1.757219e+308), point(1.764732e+307,7126), point(-2374,2168), point(-15185,7718), point(536870913,21944), point(-5440,29638)))),multipolygon( polygon( linestring( point(-27147,24428), point(4503599627370500,576460752303423486), point(13909,-4201)), linestring( point(-31153,1.070311e+308), point(-32552,70368744177668), point(-26571,1.344186e+308)), linestring( point(-32063,31940), point(-31939,-4098), point( 2622.9932,20850)), linestring( point(-3190,-8862.3730), point(-20466,31035), point(-28579,131071), point(-32582,21100))), polygon( linestring( point(15726,-17972), point(1152921504606846979,-30956), point(29130,21092)), linestring( point( 9298.9043,-19811), point(10179,2677), point(-31340,-10542), point(-21286,1.636390e+308)), linestring( point(5964,22189), point(-13841,-12233), point(-21951,4339), point(-32684,32772))), polygon( linestring( point(-28279,-13582), point(-12759,-8), point(9659,21741), point(28433,140737488355329)), linestring( point(-5,18485), point( 8957.0195,3008), point(2792,7148), point(-6262,-21530)), linestring( point(1.139989e+307,-18899), point(16777219,473), point(27727,1.404242e+308)))),multipoint( point(28579,-22359), point(13867,9591), point(24797,30697), point(10875,-9440), point(2.740968e+307,13375))),geometrycollection( point(21838,6203),linestring( point(1.577363e+308,-3324), point(-16335,18097), point(-29139,-2709.7505), point(-25747,-2152), point(4.109573e+307,-21261), point(-20905,-24140), point( 4901.6895,1.761134e+308), point(-25566,-7003), point(-13186,67108861))))))),(linestring( point(-7984,-9908), point(-18136,-1), point(13040,65538), point(29196,1.635857e+308), point(-29440,-14818))),(point(8189,32295)),(point(24934,-4700)),(geometrycollection( multipolygon( polygon( linestring( point(2147483648,-8192), point(1.067034e+308,-13537), point(1.093748e+308,-8145), point(-9296.5010,21490)), linestring( point(-889,1.633641e+308), point(6668,2.114807e+307), point(-856,-7071)), linestring( point(-26396,-7226), point(-11187,-27734), point(-11596,-26596))), polygon( linestring( point(-20604,22342), point(-9224.0850,-8136), point(13077,-21737), point(19963,12972)), linestring( point(-8874.2383,-20168), point(-20462,-5665), point(6857,-18538), point(-3449,-23070)), linestring( point(-4686,15775), point(19501,3806), point(-15766,19310)), linestring( point(-24207,30124), point(28808,-8585), point(-31116,8957))), polygon( linestring( point(1.105387e+308,-25503), point(1.743946e+308,-31820), point(-1179,-6861)), linestring( point(13730, 4935.1631), point(1152921504606846977,23416), point(-24991,27307), point(-5615,-11339)), linestring( point(-8348,68719476733), point(-8351.5508,3517), point(24894,28866))), polygon( linestring( point(-12498,-19201), point(-20516,9.567967e+307), point(-29922,-29663), point(741,24658)), linestring( point(33,851), point(10176,-13609), point(-22213,-2532), point(16114,-15603)), linestring( point(-4738,-30415), point(-15646,-833), point(12503,-2550)))),multipolygon( polygon( linestring( point(1.647579e+308,4.206120e+306), point(20467,1955), point(-6368,14776)), linestring( point(1145,-18527), point(4194307,9.964685e+306), point(-6348,8589934594)), linestring( point(3.383859e+307,2333), point(2.430383e+307,1.136623e+308), point(6481,-14539)), linestring( point(1.372267e+308,-961), point( 1767.7070,7.147801e+307), point(2,-8729))), polygon( linestring( point(-23357,22303), point(23735,11072), point(14485,-730), point(6,-21898)), linestring( point(19953,27266), point(-29504,6008), point(5057,-508), point(-11677,-16908)), linestring( point(15383,-9473), point(-9958,4502), point(-22668,-29216)), linestring( point(-137438953469,28405), point(1.337591e+308,25856), point(-3082,2199023255550))), polygon( linestring( point(9007199254740991,-13327), point(16761,10471), point(-24689,562949953421314), point(18787,-5483)), linestring( point(-318,10313), point(14295,-6409.3862), point(28692,-15931)), linestring( point(218,16280), point(1.727812e+308,-11747), point(18223,268435455), point(-11415,1.616838e+308)), linestring( point(6285,8.659546e+307), point(24430,-30429), point(-12857,-1152921504606846976), point(25932,-16472))), polygon( linestring( point(-549755813891,14509), point(4178,-1242), point(-19931,-23294), point(-17805,1.482576e+308)), linestring( point(500,-5414.5005), point(6,-18282), point(-8042,8496), point(28829,24336)), linestring( point(19469,-2679), point(-6010,1.581448e+308), point(-12205,1.600094e+307)), linestring( point(17211,-17337), point(-31368,21923), point(-14172,27360), point(29173,30597)))))),(linestring( point(25217,-13302), point(-16576,1.723453e+308), point(5.191684e+307,-31539), point(-8149,18014398509481981), point(30736,-29092), point(30169,2565), point(9.301395e+307,-14644), point(-7123,29473), point(-5072.7676,28206), point(-14584,28768))),(linestring( point(11652,7110), point(-21153,28078), point(24408,1.286791e+308), point(-140737488355330,6873), point(9.288761e+307,16387), point(-10178,-10783), point(4.345818e+307,1.235372e+308), point(18439,-34359738371), point(202, 524.9150))),(polygon( linestring( point(14378,-12918), point(-25607,-32726), point(-11753,30562)), linestring( point(-2147483649,3.156404e+307), point(23634,1.701091e+308), point(-72057594037927939,-12770)), linestring( point(144115188075855874, 716.2832), point(6422,23734), point(-31976,-28071)), linestring( point(-11849,9.657378e+307), point(14319,8180), point(1.257681e+308,16245), point(-24648,26485)))),(geometrycollection( point(18654,11549),linestring( point(-10359,2.911714e+307), point(5.531075e+307,-14196)))),(multipolygon( polygon( linestring( point(32267,-13361), point(8.237496e+307,4536), point(-15403,-22881), point(22685,16171)), linestring( point(-6384,-10199), point(28679,17200), point(131074,7320)), linestring( point(-9590,-26691), point(1.256333e+308,28268), point(26688,-19173)), linestring( point(4262,22438), point(1.022892e+308,-24729), point(-21391,2.336083e+305), point(-5900,-1797))), polygon( linestring( point(4145,140737488355332), point(137438953476,-36028797018963970), point(-3887,-22234), point(9.279134e+307,-31159)), linestring( point(16923,25498), point(2251799813685244,524290), point(22184,24441)), linestring( point(549755813884,8796093022204), point(-4629.8906,8193), point(4294967295, 8217.9668), point( 8830.3945,9298)), linestring( point(-68719476735,-13033), point(31342,-21673), point(14624, 3602.6699), point(-1179,30944))), polygon( linestring( point(4503599627370499,1.373388e+308), point(-24323,-15234), point(16238,15566)), linestring( point(2650,30130), point(-14078,2199023255556), point(-15891,17592186044412), point(-30746,4503599627370498)), linestring( point(-30453,-13644), point(-18215,-29244), point(-30534,-19436), point(-1762.6895,16015)), linestring( point(134217724,24853), point(-28775,20668), point(8.854934e+306,10761), point( 8307.2656,1.469255e+307))), polygon( linestring( point( 8516.7031,-7376), point(4841,-27890), point(11970,-18825)), linestring( point(549755813890, 3702.9365), point(10433,-17148), point(27270,-32392)), linestring( point(13823,9180), point(6985,1.533150e+308), point(-6224,-22715)), linestring( point(-14916,2.190907e+307), point(-19604,9221), point(8,7193), point(1073741827,1.157085e+308))))),(multilinestring( linestring( point(27960, 9588.7637), point(12053,3048), point(-9748,8193)), linestring( point(1125899906842620,10505), point(-3966,-6169), point(23988,14698), point(-14465,4282), point(28569,-1489), point(269,-30928), point(-12567,-32533)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:217
insert into `test`.`t`(`a`) values (point(3670,-3458)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:219
insert into `test`.`t`(`a`) values (geometrycollection( multipoint( point(30987,-5293), point(12,15905), point(-16456,18446744073709551615), point(-21151,-27180), point(22553,576460752303423486)),point(-28155, 3490.9854))),(multipoint( point(-8044,-32039), point(-15676,-24769), point(30390,-26158))),(linestring( point(27603,261), point(15964,-21765), point(17356,-8441), point(13803,-14166), point(15317,12680), point(-9552,-23182), point(-29847,1.447653e+307), point(-29186,21589), point(-22778,-25420), point(26383,-26758))),(multipolygon( polygon( linestring( point(12647,1913), point(-2199023255549,-25026), point(26798,17071)), linestring( point(12883,11384), point(-13506,8.504943e+307), point(-23620,9300)), linestring( point(14806,-7653), point(1.682330e+308,-11045), point(-27791,25976)), linestring( point(-23384,16149), point( 4786.8154,29727), point(13606,-8160.1299))), polygon( linestring( point(3935,-31135), point(4.330911e+307,1135), point(-6498,-15136)), linestring( point(-3239,3987), point(-27436,10048), point(1099511627777,-24563)), linestring( point(-12098,-20769), point(12010,20949), point(-10444,-7617), point(1.564476e+308,-31179))), polygon( linestring( point(25283,4398046511108), point(7.519786e+307,16388), point(-4611686018427387901,-29447), point(-19807,1.620250e+308)), linestring( point(-16524,20289), point(25119,14), point(6.685726e+307,-9212), point(-20678,-18106)), linestring( point(2.684831e+307,2.685026e+307), point(-24044,-31331), point(21742,2320), point(-3265,1.366140e+308)), linestring( point(32310,8949), point(-20186,-14896), point(26179,-5511.7505))), polygon( linestring( point(9.805756e+306,-6676), point(23134,-9089.3506), point(24633,-18316)), linestring( point( 9426.7715,-19220), point(-29713,-4611686018427387904), point(26679,8660)), linestring( point(-70368744177661,-8438), point(2.465403e+307,28829), point(-26038,-24047), point(29379,32152))))),(multipoint( point(-32559,4572), point(18974,-25024), point(1.531558e+308,-23398), point(-31828,8317))),(linestring( point(-25460,2685), point(28597,14273), point( 5931.0117,8.161512e+306), point(-16958,23492), point(-18063,22745), point(-17008,1.015558e+307), point(-15224,-28528), point(9223372036854775806,-2654), point(-2921,1.650617e+308))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:222
insert ignore into `test`.`t`(`a`) values (multipoint( point(72057594037927936,-24507), point(12813,-13599), point(1.169824e+308,1.193308e+308), point(-7744,-22261), point(-24014,683), point(-15121,27948))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:223
select a from t where a ='127'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:225
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-2124,-13535), point(24880,1.370244e+308), point(-7896,-350)), linestring( point(11139,1.026610e+308), point(-1419,-11960), point(17526,274877906941)), linestring( point(32,4607), point(-29581,-26328), point(25924,13257), point(10412,16890)), linestring( point(-8424,8026), point(21660,1.776803e+308), point(-23300,18809), point(2.498359e+307, 4852.1533))), polygon( linestring( point(28986,8.960909e+307), point(20772,10098), point(15512,-17903)), linestring( point(-29938,29889), point(-6225,21704), point(-13656,-17241), point(1720,6.817724e+307)), linestring( point(-13984,-15543), point(-30683,-14977), point(1.159057e+308,262146), point(19368,25399))), polygon( linestring( point( 4834.8818,-9334.1563), point(-4314,-16335), point(25750,12702), point(25761,-23035)), linestring( point(10285,-5938), point(-25440,-9007199254740990), point(-1237,-18242), point(19717,-3313)), linestring( point(7309,1.095482e+308), point( 2805.1152,-15271), point(-14181,-2214), point(2.237286e+307,-4503599627370496))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:228
insert into `test`.`t`(`a`) values (linestring( point(-16770,21445), point(144115188075855874,1.653494e+308), point(24527,-9001), point(28940,-32670), point(453,2829), point(-15013,31626), point(-11756,4467), point(-4887,24321), point(26460,1.139537e+308), point(6454,3409))),(polygon( linestring( point(27324,16382), point(-29557,-20681), point(-3622,-1783)), linestring( point(-2577,11420), point(1777,8589934591), point(-4698,28982), point(406,-7182)), linestring( point(6644,-29838), point(20595,-24625), point(18446744073709551614,-27400), point(-28326,-8)), linestring( point(-3497,-16528), point(6822,-20476), point(516,-4328)))),(point(14906,-545)),(polygon( linestring( point(-12722,-7097.7275), point(27222,24180), point(13537,-23634)), linestring( point(-1027,21901), point(-575,15149), point(-31019,-12543), point(10918,2049)), linestring( point(23931,-20436), point(7697,-2371), point(-31822,32307), point(-8874,-1276)), linestring( point(18004,-12892), point(-13906,7.991994e+307), point(-24292,9556)))),(multilinestring( linestring( point(-30513,8737), point(-17601,-10209), point(1.102877e+307,-27750), point(-4905.2021,1073741825), point(60,22994), point(12221,-12070), point(-29680,4201), point(26240,-31224)), linestring( point(22489,32766), point(-7421,23458), point(1.164484e+308,2.995847e+307), point(-8,4531), point(-779,-13913)), linestring( point(-30929,-18186)), linestring( point(1.061938e+308,1.229084e+308), point(-24593,-18819), point(15708,31614), point(-31022,1.053328e+308), point(2075,-5966), point(17196,1308), point(-11012,-6073)))),(point(-26798,27702)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:229
insert into `test`.`t`(`a`) values (linestring( point(18520,6638), point(-6769.2676,4909), point(-13998,-7007), point(-12178, 1613.6904))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:230
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(5.667472e+307,-26823), point(10007,20927), point(1.308600e+308,-2347.8384), point(8938,24777)), linestring( point(-17079,-7103), point(3580,18446744073709551615), point(12533,24664), point(-6379,6997), point(-9182,-12814), point(4398046511103,281474976710653), point(-27048,30368), point(-28337,-18014398509481987), point(-5550,5.729870e+307), point(-16300,6404)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:232
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(4.405797e+307,-1708.2188), point( 9931.8047,-16286), point(-9381,1.566196e+307), point(144115188075855869,-12235)), linestring( point(-20185,-28234), point(-13305,5626), point(-26239,24922), point(562949953421313,13976)), linestring( point(21823,-17495), point(1073741821,-8973), point(1.125408e+308, 8316.6289)), linestring( point(11490,3735), point(-17793,-11496), point(2099,-10088), point( 158.3066,-26008))))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:233
select a from t where a =127  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:234
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(1.295493e+308,25125), point(30161,20135), point(27973,-30511), point(1048574,27561), point(1.317823e+308,-253), point(7501,-11215), point(14613,30202), point(3.481449e+307,11150)), linestring( point(31430,16882), point( 6148.4902,4.437873e+307), point(-22263,21209), point(-22685,-8796093022208), point(-9784,31354), point(18932,-9420), point(10300,7091)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:237
insert ignore into `test`.`t`(`a`) values (geometrycollection( polygon( linestring( point(15416,-16018), point(22458,-9916.3643), point(-13269,-32233), point(9.986297e+307,-7293)), linestring( point(27203,-16182), point(-5193,-15957), point(1,-23794)), linestring( point(21059,21516), point(9936,14758), point(-21478,848), point(5677,-20678)), linestring( point(-2196,9838), point(9.482153e+307,-15107), point(1.124447e+308,-11898))),multipolygon( polygon( linestring( point(-28098,-17708), point(562949953421313,-21127), point(26456,262146)), linestring( point(-25226,15624), point(2.070709e+307,1.500571e+308), point( 940.1982,-4581)), linestring( point(-22626,22494), point(-24581,1.228478e+308), point(23300,-12560), point(-25313,-12172)), linestring( point(4381,-30880), point(1.067546e+308,-8132), point(10920,10068))), polygon( linestring( point(-10092,22359), point(-12903,332), point(-23630,-11682)), linestring( point(-14559,23589), point(-7997,65540), point(2049,-7106.3452), point(-8830.8418,6593)), linestring( point(25699,18177), point(-10694,26427), point(-1121,-18218), point(35184372088829,23709)), linestring( point(8325,19865), point(63,-13280), point(8303,-26042), point(134217724,27589))), polygon( linestring( point(2709,27115), point(-27352,-23258), point(10029,-536870910)), linestring( point(29348,5.903478e+307), point(32641,27588), point(4532,-28076), point(3322,-2046)), linestring( point(1775,20383), point(-23239,-3953), point(-7227,-14081)), linestring( point(-28536,-16797), point(-16223,142), point(-11099,9.320607e+307), point(1.663799e+308,30955))), polygon( linestring( point(-29987,3324), point(-27808,-11356), point(-24265,-11216), point(-9606,19847)), linestring( point(-4820,-24412), point(26733,868), point(-27179,12317), point(-21751,9.768134e+307)), linestring( point(15870,1.224791e+308), point(131069,28749), point(-14692,1.317798e+308), point(1099511627775,13835)))),multipolygon( polygon( linestring( point(-6146.7886,31860), point(21107,3472), point(-10872,25520), point(13900,6152)), linestring( point(27069,-24129), point(8181,26293), point(-12334,20779), point(-21151,1.537152e+308)), linestring( point(30263,-28549), point(-16572,214), point(9079,21398), point(-9007199254740994,14484)), linestring( point(6274,16025), point(-27964,-15997), point(26513,-21495))), polygon( linestring( point(14767,-27444), point(4024, -936.3789), point(26720,17841)), linestring( point(-26928,-3346), point(28463,24287), point(4093,30825)), linestring( point(8388611,-12390), point(-576460752303423487,-26960), point(10735,25139)))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:238
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(-8628,-30095), point(-24306,7374), point(5.594788e+307,-11803), point(17232,21173), point(1442,-16352), point(29004,1.259829e+308), point(5267,-556)), linestring( point(36028797018963965,-27401), point(-21460,-32366), point(-4406,1895), point(-4346,28003)), linestring( point(-6229.9307,-32623), point(-4556,24469), point(-17938,-2305843009213693956), point(13542,15029), point(-15715,321), point(-17526,-26066), point(-8865,29095), point(27231,-6075)), linestring( point(32663,-6974), point(-5877.6362,23499), point(26976,-17020), point(-15780,20735), point(-4890.2598,25264), point(7458,-15065), point(20974,1796), point(524291,-25166), point(33554435,8.925067e+307), point(5.211105e+307,16376)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:240
insert into `test`.`t`(`a`) values (point(-1167,4143)),(multipolygon( polygon( linestring( point(2880,25187), point(-23797,-26001), point( 949.7129,26814)), linestring( point(-28978,30417), point(-8814,1.661603e+308), point(3878,-26967)), linestring( point(8765,15125), point(-2305843009213693951,-4119), point(281474976710652,17348), point(6547,833))), polygon( linestring( point(5160,15807), point(-22462,-7832), point(27873,6.781920e+307)), linestring( point(-33,1.002492e+308), point(11629, 6841.7617), point(-13951,536870908)), linestring( point(549755813888,5.842286e+307), point(12695,4902), point(-28856,-5770))), polygon( linestring( point(4194303,28444), point(1.523135e+308,-20586), point(-7854,-18891), point(-8374,24454)), linestring( point(-30068,15581), point(1.750466e+308,-17418), point(1216,14244), point(4763,-32143)), linestring( point(8187,-24974), point(20206,1.373015e+308), point(1.773043e+308,13450), point(-16763,-26606))), polygon( linestring( point( 925.8516, 2528.6699), point(-24081,11509), point(268435458,-22024), point(-16625,-3805)), linestring( point(1.330260e+308,-21132), point(1.593574e+308,20231), point(9.890126e+307,-2424), point( 687.4639,-5535)), linestring( point(-10139,-25111), point(5.212025e+307,2097153), point(5.031449e+307,15240)), linestring( point(1.757768e+307,14998), point(22245,11798), point(-27233,-1546))))),(multilinestring( linestring( point(19024,-11342), point(5.301504e+307,2.318926e+307), point(-23476,-31979), point(-12183,-26908), point(-21644,18014398509481983)), linestring( point(-16909,19996), point(-4266,-288230376151711748), point(32016,9400)), linestring( point(-5341,35184372088829), point(1.364316e+307,1.671885e+308), point(-3594,27107), point(20635,4387), point(-10123,8796093022211), point(21819,-24948), point(15234,13942), point(23438,7435), point( 5350.2373,7245), point(26217,-23373)), linestring( point(24629, 8738.1563), point(-13624,1.255035e+308)))),(multipoint( point(26611,7.868909e+307), point(68719476737,-27220), point(-3343,-7048), point(30320, 3879.8643), point(9007199254740995,4503599627370494))),(geometrycollection( geometrycollection( linestring( point(6370,1216), point(1.029850e+308,274877906942), point(-1152921504606846978,-16364))))),(linestring( point(1.256323e+308,-17498), point(17962,27633), point(5.486202e+305,2551), point(-30631,-25007), point(-28135,6.600985e+307), point(-11153,32435), point(26589,5.479899e+307))),(geometrycollection( polygon( linestring( point(24995,13884), point(-775,31678), point(-5769.2856,-5739), point(1.586198e+308,14443)), linestring( point(-6024,3485), point(7340,-26348), point(18398,-14742)), linestring( point(21944,1.429864e+308), point( 4833.8809,-21421), point(-24637,140737488355331), point(24470,-8554)), linestring( point(3.557776e+307,-18593), point(11085,-14972), point(-18425,802), point(26987,4282))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:241
insert ignore into `test`.`t`(`a`) values (point(1.587356e+308,-21884)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:243
insert into `test`.`t`(`a`) values (geometrycollection( multipolygon( polygon( linestring( point(1.486917e+307,-1579.4463), point(-17768,-2550), point(-131072,-2938.6914), point(-25001,-13051)), linestring( point(-11621,4.239157e+307), point(-28515,-687), point(1554,15519), point(1048573,-15502)), linestring( point(-20851,1.666146e+308), point(-24207,9789), point(-32691,1.660533e+308)), linestring( point(2199023255555,-20675), point(15720,-17870), point(-9750,-17173))), polygon( linestring( point(-10980,5186), point(-113,-18812), point(2046,30980)), linestring( point(1.159497e+308,25888), point(-2223,-20266), point(-30416,12607), point(-29761,-415)), linestring( point(2.533330e+307,-2346.9258), point(-1730.1484,1.081294e+308), point(-1274,-7314), point(2594,13458)), linestring( point(-32508,20408), point(-29486,-9430), point(14893,2305843009213693950))), polygon( linestring( point(-4398046511107,-7674.4346), point(-7586.3691,1.670898e+308), point(-10509,2305843009213693954), point(-20612,2097151)), linestring( point(21208,8.390155e+307), point(-23167,1.361587e+307), point(-21614,6968), point(31745,-9444)), linestring( point(-5013,1.663509e+308), point(-17220,9607), point(-3835,-9326)))),multipoint( point(72057594037927935,-1620), point(-16162,12240)),polygon( linestring( point(-8931,8796093022207), point(549755813887,10828), point(34359738371,-16596), point(-19491,-568)), linestring( point(-8194,24425), point(9995,-21040), point(-15005,-4194301), point(-27626,32131)), linestring( point(-24941,2251799813685244), point(-2985,1.400045e+306), point(8846,-21079)), linestring( point(3036,30024), point(-21744,8778), point(26959,-23373), point(18027,-13646))))),(multilinestring( linestring( point(-17533,9909), point(-24162,-7991), point(-16608,-31634), point(-10282,25143), point(536870911,27326), point(-14115,-15017), point(-30218,-5033)), linestring( point(-4636,-5398), point(-1051,-30626), point(-4374,7493), point(3372,20860), point(9.772602e+307,-12036), point( 3827.0732,13956)))),(multipolygon( polygon( linestring( point(-17172,-27406), point(4611686018427387900,-1300), point(25514,-19894), point(19709,3)), linestring( point(1099511627775,1.470773e+308), point(22352,3630), point( 1493.7451,4.900965e+307)), linestring( point(-137438953470,-30816), point(32626,3574), point(-8589934591,-6892), point(19692,8.515482e+307))), polygon( linestring( point(-8481.3457,23544), point(-19221,-27460), point(17571,-3149.0093)), linestring( point(2.014922e+306,-536870912), point(2330,-20984), point(-7183,-13602), point(-20035,-30779)), linestring( point(-3124,26787), point(-13207,1.526448e+308), point(27589,12832), point(-70368744177666,3172))), polygon( linestring( point(-23551,3097), point(32422,-4217), point(258,27212), point(2926,12186)), linestring( point(-21537,12347), point(20695,-3375), point(1.258329e+308,9.428342e+307), point(21529,6887)), linestring( point(5196,-9595), point(1.574945e+308,19815), point(1048578, 7634.7402)), linestring( point(-7524,-18298), point(1.213888e+308,2723), point(17998,-21853))))),(polygon( linestring( point(-31915,-124), point(-2497,-10292), point(20023,-9234), point(11637,6.623148e+307)), linestring( point(1.414562e+308,32189), point(9340,7636), point(2591,18181)), linestring( point(8567,1.674321e+308), point(-29100,-7826), point(-15886,2264)))),(geometrycollection( polygon( linestring( point(3161,11787), point(-9223372036854775804,1.683761e+308), point(1432,17261)), linestring( point(-20242,25693), point(14483,-8183), point(-31165,-27215)), linestring( point(-19514,-18014398509481986), point(-22326,532), point(23719,22509)), linestring( point(12000,510), point(19914,1.017158e+308), point(13879,32623))))),(multipolygon( polygon( linestring( point(830,-4024), point(1157,-8032), point(1.085939e+307,-16777220)), linestring( point(15906,7233), point(-6410.6152,-13748), point(6102,-31914)), linestring( point(2305843009213693948,2097154), point(1.696034e+308,1.614757e+308), point(-7954.2793,25892)), linestring( point(18981,-18390), point( 5162.4580,-23454), point(-16039,-252))), polygon( linestring( point(-28809,18270), point(16331,2097149), point(-655,-6122), point(18547,18573)), linestring( point(1.633350e+308,26767), point(3.109751e+307,10169), point(16387,-4791), point(-4065,-30083)), linestring( point(-32346,-28125), point(-7958,11371), point(10914,-2155), point(22189,-18604))), polygon( linestring( point(14416,-30977), point(32754,-36028797018963971), point(-24450,-28583)), linestring( point(15291,20563), point(15993,-4706), point(18562,6553), point(-19515,20609)), linestring( point(1.782467e+307,9303), point(-562949953421309,-6051.0488), point(15466,31945), point(24890,-9969)), linestring( point(72057594037927938,-23878), point(12819,20851), point(18739,17556), point(-8462.6641,-130))))),(multilinestring( linestring( point(24621,16858), point(27425,1.226217e+308), point(1.003171e+308,8589934596), point(-7549.4863,29338), point(-1071,-32725)), linestring( point(19476,1.628144e+308), point(-11374,1.295140e+308), point(2.875787e+305,1.668518e+308), point(7117,-6352), point(-28545,-20910), point(274877906945,18379), point(18263,-11254), point(27982,23160)), linestring( point(-23343,-20125), point(1.190823e+308,1025), point(29313, 3924.2930), point(-18481,21479), point(-6678,-8969), point(-8691,-6806.6045), point(-28337,7.882350e+306), point(-9105,1.775713e+306), point(5.073557e+307,1637), point(-32713,-23649)), linestring( point(-24238,20458), point(24730,7903), point(1,-23751), point(19264,-21975), point(-7920,-4521), point(1.430587e+308,34359738368), point(1.310672e+308,33554434), point(8535,3177)))),(point(3115,6.626807e+307)),(point(-2634,-1162)),(multipolygon( polygon( linestring( point(-18109,-19065), point(-48,-28758), point(-15898,-11055)), linestring( point(26741,5507), point(14408,-12337), point( 9955.9219,2048)), linestring( point(-20295,-9007199254740989), point(13028,2454), point(-2191,8750), point(-701,15793)), linestring( point(68719476732,-22972), point(13759,1.639531e+308), point(-4067,20687))), polygon( linestring( point(-6524,1.643200e+308), point(-549755813887,-23361), point(8651,-4067.1030)), linestring( point(12842,-19950), point(4.185593e+307,-25328), point(-5352.9663,10718)), linestring( point(-5839,-18718), point(-21419,11911), point(8589934589,12256), point(-3824,2305843009213693948))), polygon( linestring( point( 2841.5869,-18033), point(22617,-19633), point(18235,-4658)), linestring( point(10392,7801), point(-20309,-24595), point(-3751.9927,-2047)), linestring( point(-14475,2199023255552), point(28719,-27640), point( 940.9355,18302)), linestring( point(-11509,5.905015e+307), point(-3984,-26562), point(29347, 5524.3652), point(-13915,10557))))),(multipolygon( polygon( linestring( point(-29963,20162), point(-29826,-23813), point(8447,18678), point(258,-2056)), linestring( point(1.611621e+308,-3518), point(62,-6162), point(-28937,2.666011e+307)), linestring( point(3536,-5884), point(-9499,-32067), point(10802,-6355), point(-25421,1152921504606846977)), linestring( point(-29364,-25927), point(-22389,16715), point(-22518,6298), point(281474976710657, 1986.7002))), polygon( linestring( point(12786,-21931), point(4784,-8565), point(-8044,14554)), linestring( point(1.129646e+308,30072), point(-32547,266), point( 9087.5137,30780), point(-11401,4.130555e+307)), linestring( point(-8115,6.929636e+307), point(15728,18014398509481985), point(-4769,-8268)), linestring( point(-1757,-17174), point(27502,32038), point(-13424,27702))))),(geometrycollection( multipolygon( polygon( linestring( point(7679,-12881), point(23598,-15192), point(-24307,-21174), point(10035,-21637)), linestring( point(2305843009213693953,-16002), point(-4538,-8270), point(60,30795), point(8796093022204,5397)), linestring( point(675,-9755), point(-13718,-14842), point(-1446.7363,29415), point(29774,29029))), polygon( linestring( point(18727,17744), point(-9528,10865), point(21428,871)), linestring( point(3.149241e+307,1.423714e+307), point(24221,-1565), point(-13147,-11749), point(-28503,1.234289e+308)), linestring( point(-17973,18803), point(-3606,16382), point(144115188075855869,19125), point(-4001,15007)), linestring( point(-2194,-9581.2988), point(5.229318e+307,3217), point( 1824.1074,-3403), point(-13349,-29738)))),geometrycollection( polygon( linestring( point(21926,-7884), point(-3196,-3975), point(-3736.9453,28263), point(21948,-29257)), linestring( point(9966,21987), point(22273,36028797018963972), point(1.143725e+308,1.099581e+308)), linestring( point(131,4.830365e+307), point(-32215,15007), point(5522,-18563))),point(-8589934593,6748)))),(linestring( point(25517,18532), point(-252,2.895439e+307), point( 2205.1006,-5407), point(-15753,12803), point(23182,14196), point(-22486,-11369), point(-26091,-30486), point(11645,12755), point(-10754,30659))),(geometrycollection( polygon( linestring( point(-31091,-5), point(17803,68719476736), point(17022,-19901), point(7607,-16065)), linestring( point(1025,8188), point(17456,-28082), point( 8481.4707,7.569396e+307), point(13,-65)), linestring( point(10935,-21003), point(-558,-23075), point(23337,1.087108e+308)), linestring( point(1269,1.671332e+308), point(68,31397), point(1.365797e+308,-18494), point(-20554,27742))),multipolygon( polygon( linestring( point(27271,70368744177662), point(-12297,-19286), point(-23940,27846), point(-18944,-30810)), linestring( point(-32,1.009253e+308), point(-22624,10563), point(-30866,1353)), linestring( point(14860,22904), point(68719476732,-15992), point(134217731,-13100))), polygon( linestring( point(2199023255555,-27843), point(-7922.6836,21292), point(17378,-18342), point(-11412,-11484)), linestring( point(22760,-29443), point(4080, 4328.7852), point(-30638,-15206), point(12155,-2017.5220)), linestring( point( 2618.5547, 7168.5020), point(-134217732,-14016), point(54,9.792179e+307), point(13833,25024))), polygon( linestring( point(1027,-7099), point(-28182,-4650.4546), point(-2070,-9317), point(2104,-16918)), linestring( point(-1400,31142), point(-12156,11414), point(11247,4767)), linestring( point( 6522.2305,-21646), point(-29635,-22197), point(-17799,-29244), point(9749,24085)))))),(multilinestring( linestring( point(-21431,25835), point(-7470,9625), point(4398046511106,-5681), point(-10703,-4396)), linestring( point(4,30584), point(562949953421314,-18620), point(31320,-8716), point(-2154,9949)), linestring( point(-26331,-15053), point(32446,10201), point(8606,-25708), point(32740,-3447.8882), point(25043,1.345943e+308), point(-11808,-9126), point(4586,6.847613e+307), point(24218,18970)))),(multipoint( point(-8449,-23974), point(-12209,31581), point(-2881,7.487878e+306), point(-9833,-10451), point(-12111,-23184), point(-2777,-22608), point(-5805,-18169), point(4620,-19941), point(3829,26463))),(point(-15369,-5679)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:245
insert into `test`.`t`(`a`) values (polygon( linestring( point(-16674,20412), point(-2044,-5109), point(5683,-27536)), linestring( point(3.147734e+307,25162), point(-32650,-20157), point(21801,-16488), point(-29274,3049)), linestring( point(26274,29705), point( 2190.1523,31866), point(-4271,-4639), point(21013,-28470)))),(multilinestring( linestring( point(-18713,13939), point(20453,3.260330e+307), point(1.685519e+308,16777213), point(1316,4.377750e+307), point( -605.0234,27927)), linestring( point(-818,27443), point(4445,2946), point(-6256,2833), point(-8796093022204,-20997), point(-18782,-26895), point(1.411566e+308,5333)))),(point(1.383924e+308,-7662)),(multilinestring( linestring( point(-5755,-32327), point(-28491,4398046511103), point(5.905521e+307,3.574667e+306), point(281474976710660,-254), point(11856,2.900850e+306), point(-8340,18153), point(4.452521e+307,-32729)), linestring( point(144115188075855868,-1172), point(-1376.8887,2147483646), point(-11222,-5396), point(19448,-4665), point( 4650.2451,6475), point(15267,-24936)), linestring( point(1.741987e+308,31358), point(29668,-28581), point(137438953472,22203), point(9920,-24968), point(-25073,-14506), point(-12569,-25741), point(3407,-5952.2095)))),(point(863, -766.9316)),(polygon( linestring( point(-191,2147483651), point(16863,-20720), point(7725,29945), point(15973,4340)), linestring( point(32379,-28602), point(18378,-30977), point(-31384,-26999)), linestring( point(19540,-13665), point( 8044.2676,16578), point(-22114,7.290786e+307)))),(geometrycollection( linestring( point(562949953421315,-11241), point(-15225,-31449), point(-20352,28101), point(-18140,-23828)),multilinestring( linestring( point(311, 3074.8506)), linestring( point(10307,1.016513e+308), point(14664,8.461439e+307), point(-515,12622), point(-1228,-8557.2236), point(1024,-3201), point(4294967296,23012), point(-8660.6387,15798), point(27744,6.218163e+307), point(8426,1.032294e+308), point(-11150,21860)), linestring( point(-26194,-277), point(-5497,820), point(12936,-31273), point(131073,-20891)), linestring( point(21855,1073741827), point(-31015,1114), point(-18823,-27769), point(6.559248e+307,-6207.2578), point(-24580,9), point(1021,15725), point(-1466,951), point(3.852331e+307,-28625), point(4648,-16381), point(12246,28536))),multilinestring( linestring( point(4294967292,29653), point(-13350,-11715), point(29580,-32623), point(18457,29182), point(32,15447), point(23986,7148), point(-12123,-600), point(19830,-6710)), linestring( point(-10866,9385), point(-13004,-31674), point(-14308,32433), point( 5220.4248,-24038), point(-2464,-10224)), linestring( point(10939, 2922.3086)), linestring( point(25068,-19774), point(22863,30615), point(-8665,7.322238e+307), point(17130,1.720692e+308), point(6886,1.622944e+308), point(2052,5264), point(3623,10708), point(-2180.5796,5871), point(1.207804e+308,1.446728e+308))))),(point(-29912,-1757)),(linestring( point(9007199254740988,28), point(-28954,-4611686018427387901), point(8796093022207,-262147), point(1.342955e+308, 7902.9355), point( 4600.7305,21454), point(-21617,60), point(6115,1.790680e+308), point(16374,-28722), point(-16753,-19935), point(8651,-20942))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:246
select sql_small_result a from t where a ='2012-01-01 00:11:11'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:247
update t set a =@f , a =0xc71dd971388c9716497eb2 , a ='8387-01-06' , a =concat('{',concat('','"','key1','":"',22250 ,'"','') ,'}') , a =repeat('1',32) , a ='{ }' where a =''  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:252
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(28322,1.088664e+308), point(-4572.1831,26424), point(-23235,-27404), point(10687,18950), point(9354,1.707845e+308)), linestring( point(28554,11397)))),(multipolygon( polygon( linestring( point(-11135,-20990), point(1.250946e+308,13989), point(27178,8.634182e+307)), linestring( point(-3874,24679), point(-509,-14687), point(31129,1.563708e+308)), linestring( point(-8635.4150,17760), point(-5586,-5119), point(32494,-194))), polygon( linestring( point(1.080965e+308,4.691984e+307), point(2097150, 3159.5596), point(-21572,-14252)), linestring( point(19251,5405), point(-19321,-13905), point(5.262406e+306,7.074202e+307), point(10117,23705)), linestring( point(-12965,2589), point( 3477.8643,-25224), point(4609,-27855)), linestring( point(-17387,19493), point(24841,26506), point(16793,5375), point(-10444,-13752))), polygon( linestring( point(32770,-30741), point(16921,-33554432), point(1.164691e+308,-65537)), linestring( point(140737488355330,6.211299e+307), point(-15898,36028797018963971), point(-9223372036854775804,-131071)), linestring( point(-8809,18545), point(32633,6.228647e+307), point(-24874,15072)), linestring( point(22448,-2716), point(1.736704e+307,-9936), point(-4599.8799,-26343), point(1.430375e+308,9.508058e+307))), polygon( linestring( point(691,1.351103e+307), point(30001,2.962864e+307), point(25530,32521)), linestring( point(-6370.1812,32769), point(3510,-9133), point(-11329,20003), point(12087,7899)), linestring( point(8.119217e+306,-25855), point(11037,-12515), point(1861,25624), point(-6147,-32076)), linestring( point(15451,-16895), point(1.320570e+308,-22426), point(-23107,20945), point(30358,-31525))))),(polygon( linestring( point(9328,10781), point(562949953421315,-24625), point(4601,-12907)), linestring( point(-8015.4941,-2199023255555), point(30148,-11325), point(1.787152e+308, 429.1777), point(-30366,7174)), linestring( point(12315,-8057), point(11710,-3994), point(16938,-1099511627773)), linestring( point(-20020, 1054.3164), point(4611686018427387901,-29969), point(-9490,-8112), point(-28502,1.001540e+308)))),(point(32505,1291)),(point(26974,3689)),(multipolygon( polygon( linestring( point(-15630,12530), point(1.788895e+308,7.871061e+307), point(-27634,30537)), linestring( point(-28660,2046), point(-3443,12600), point(1125899906842624,-19542), point(1073741824,16777218)), linestring( point(5855,15393), point(-1972,-1597), point(12282,-1122), point(-2,10549)), linestring( point(-28605,13900), point(6578,-4503599627370493), point(5.274735e+307,27123), point(24786,30060))), polygon( linestring( point(-4049,-2100), point(-31059,11293), point(9.982970e+307,26597), point(-28198,23621)), linestring( point(288230376151711746, 6831.6992), point(-30200,19662), point(17052,26307), point(-5977,-29076)), linestring( point(3270,4152), point( 2151.4219,-29677), point(-6684,562949953421314))), polygon( linestring( point(-6196,17960), point(21696,-15695), point(-30175,11927)), linestring( point(11330,1.049836e+308), point(-24914,-2528), point(-25012,-10866), point(1.052507e+308,25559)), linestring( point(4398046511106,10120), point(8.943041e+307,3), point(22534,-27178))))),(multipolygon( polygon( linestring( point(-27703,26000), point(-7380,20145), point(-23063,-937)), linestring( point(-4398,-6201), point(-20820,-21294), point(-3465,9121)), linestring( point(1048576,5.615057e+307), point(34359738371,7415), point(23225,-29899))), polygon( linestring( point(1.758060e+308,32556), point(-31381,19561), point(21377,1125899906842628), point(8.894183e+306,28528)), linestring( point(27069,14383), point(140737488355328,-13968), point(1026,5937)), linestring( point(-32446,4503599627370496), point(6533,-26950), point(72057594037927933,14777), point(4161,-15197)), linestring( point(-2242,-4013), point(17035,-20593), point(27792,-21883), point(-10833,2488))), polygon( linestring( point(261,14103), point(25416,-8034), point(1.144872e+308,-9914.9766), point(-13206,7.955339e+307)), linestring( point(-11649,-4311), point(23431,19405), point(11672,-17592186044412)), linestring( point(67108868,-5086), point(-29988,-3708), point(-30809,-3622), point(13679,-23526))), polygon( linestring( point(1.600796e+306,-31387), point(-11223,28811), point(-32206,7325)), linestring( point(-29190,-27025), point(10145,6747), point(17772,-6948)), linestring( point(-14412,9214), point(65534, 9477.4434), point(1.667635e+308,30691))))),(point(-29026,-9503.9072)),(multipoint( point(-25060,-10500), point(6007,-29826))),(point(1073741822,-7049)),(multipolygon( polygon( linestring( point(17246,-8201), point(-9626.5078,7.980809e+307), point(9535,-9627.2305), point(140737488355325,20949)), linestring( point(27210,-11269), point(-16027,7550), point(1070,-24882), point(5786,-28238)), linestring( point(20614,-23908), point(5642,9827), point(31614,1.466830e+308), point(15753,137438953472)), linestring( point(-24922,21010), point( 9604.4844,-29508), point(14730,8925), point(17529,1.041474e+308))), polygon( linestring( point(1340,1.076274e+308), point(-9241.2080,-25215), point(-9043, 7427.7227)), linestring( point(1.022995e+308,1.817643e+307), point(5139,1.231473e+308), point(-3746,-25188)), linestring( point(5505,27690), point(21989,7.898963e+307), point(-68,-29891), point(9.762046e+307,5123)), linestring( point(268435456,-11974), point(5.343155e+307,6092), point(-3388.4570,13004), point(31497,12755))))),(multipolygon( polygon( linestring( point(29084,29733), point(4.943820e+307,-21073), point(1028,-13431)), linestring( point(-16751,24453), point(1.786274e+308,1.087898e+308), point(16315,68719476734), point( 7619.9277,-29204)), linestring( point(-14585, 4019.9150), point(-6219,29349), point(-26799,5.992894e+307), point(-30191,-2269))), polygon( linestring( point(5.872678e+307,2505), point(-9179,-4583), point(9041,-9861)), linestring( point(-32261,-3844), point(-17419,-26702), point(-14115,-28875), point(-16852,-12807)), linestring( point(-25399,17667), point(-1876,-18003), point(-11279,288230376151711740)), linestring( point(11361,-30733), point(-21807,5174), point(144115188075855874,10669))), polygon( linestring( point(125,28705), point(17482,3406), point(4798,-23385)), linestring( point(16777218,851), point(-3466,-12670), point(2672,-11590), point(10033,-28652)), linestring( point(8478,2112), point(30477,-22023), point(-8246,27993)), linestring( point(-22113,-5843), point(20260,-18313), point(-8884,-2251799813685247), point(8.213276e+307,14764))))),(linestring( point(26529,8897), point(9430,-21981))),(multilinestring( linestring( point(-31895,-22890), point(-8919,1.002510e+308), point(11234,-32351), point(-10181,-18015), point(1.473476e+308,1152921504606846977), point(-25387,-6089), point(-30231,1099511627775), point(7246,1.365832e+307)), linestring( point(-12748,18959), point(1372,-23180), point(-25779,1.525193e+308), point(-10678,7479), point(31599,2562), point(-1,-3681), point(-30834,9.232787e+307), point(7.838919e+307,-1587.8955), point(-3535,-18600)), linestring( point(-8744,25863), point(17480,32324), point(-19047,-12835), point(1.470622e+307,-19593), point(1.430132e+308,6373), point(5742,-30669)), linestring( point(23345,1.800201e+307), point(20439,4020), point(20242,28816), point(19029,1.241060e+308)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:254
insert ignore into `test`.`t`(`a`) values (geometrycollection( multipolygon( polygon( linestring( point(2.778839e+307,144), point(-21670,-19794), point(16048,-29873), point(-13170,21390)), linestring( point(32358,17179869186), point(-5339,5), point(5571,1.178572e+308), point(-30116,26150)), linestring( point(-20485,1.480104e+308), point(-9730,25227), point(-28375,8589934595)), linestring( point(1.738711e+308,22050), point(6.159646e+306,11638), point(-3565.7383,-21348), point(2609,18280))), polygon( linestring( point(-28554,-19147), point(-19929,3.611796e+307), point(25304,-19849), point(26424,-28185)), linestring( point(13426,-1766), point(-28030,-5137), point(-9376.3711,1.057940e+308)), linestring( point(-3985,29494), point(32063,-3716), point(9416,24483))), polygon( linestring( point(29730,11636), point(-562949953421312,25062), point(21854,1.581331e+308)), linestring( point(1.411830e+307,6.658774e+307), point(13713,19378), point(1.496779e+308,1125899906842621)), linestring( point(-17190,11839), point(12300,-8383.6484), point(25187,-13453), point(-23197,-7722)))),multilinestring( linestring( point(-4294967292,-7152), point(4684,-9395), point(28913,-1986.3701), point( 4934.7969,25043), point(22656,-3089)), linestring( point(17684,-5986), point(28502,13988), point(28061,131069), point(-27348,7627)), linestring( point(-26651,-8561), point(14684,-1016), point(22441,-23945), point(1.332980e+307,11869), point(4671,5536), point(7.952148e+307,19775), point(-2130,20), point(913,15266), point(25138,-21701))),multipolygon( polygon( linestring( point(-20628,9287), point(-28946,-31069), point(23673,20821), point(-6274,-11119)), linestring( point(-68719476736,30144), point(-28359,15517), point(30589,-20258), point(1.161345e+308,-17914)), linestring( point(-483,-16599), point(-101,21416), point(1.280074e+307,11897), point(27388,1.021216e+307))), polygon( linestring( point(536870913,7.873381e+307), point(-140737488355332,-2211), point(20125,4503599627370499)), linestring( point(-15682,16477), point( 780.5088,-30660), point(-30731,30533), point(6.899117e+307,-24261)), linestring( point( 1732.7168,12517), point(-26907,-3163), point(5543,-50), point(-7079.4648,-29759)), linestring( point(-31664,10319), point(16777215,31412), point(-6,-10179))), polygon( linestring( point(4294967298,2510), point(4718,3891), point(4015,20000), point(-4061,22874)), linestring( point(-16384,-13173), point(-29529,-15329), point(-21755,-8570), point(19851,-1303)), linestring( point(4194304,-25145), point(-24687,-259), point(17842,1.361519e+308), point(-22260,-366))), polygon( linestring( point(27815,1.349418e+308), point(-18898,7.580185e+307), point(-11992,-23381), point(2.784053e+307,-22111)), linestring( point(2.888173e+307,-3855), point(15102,-28144), point(5330,20427), point(-63,-8907)), linestring( point(19328,27096), point(-4408,-28094), point(27243,1.095572e+308)), linestring( point(6717,17288), point(30685,-18769), point(56,6483), point(1423,-27511)))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:256
insert into `test`.`t`(`a`) values (point(1.615534e+308,-10748)),(linestring( point(-11110,8711), point(21151,-10871), point(8388609,-29381), point(-9632,26169), point(23113,-17205), point(4611686018427387900,-12459), point(-1969,-17338), point(-12922,-6391.6826))),(multipoint( point(20114,-6422), point(-27883,-22347), point(4194302,1242), point(-3478,5004), point(-6743,-16135), point(10376,34359738372), point(-3914.8345,27655), point(30730,8127), point(8.597002e+307,131073))),(linestring( point(-281474976710655,-29170), point(-22039,13597), point(-5017,72057594037927937), point(-8491,17592186044419), point(-21764,18547), point(-30471,-23964), point(-17620,20766))),(polygon( linestring( point(10614,-16092), point(15892,-9617), point(-24636,-18285), point(28724,28102)), linestring( point(-29622,5558), point(16740,6390), point(1.366557e+307,-15085)), linestring( point(3604,-4653), point(9307,-4), point(9223372036854775805,19853)))),(multipoint( point(-14384,8192), point(22792,-15483), point(19477,8262), point(-30090,5.454337e+307), point(14563,25794), point(30241,18308), point(7399,-31655), point(-1440.9375,1.193764e+308), point(-7209,26158), point(6177,-9789))),(linestring( point(25253,-4348), point(-10764,-14000), point(19981,12158), point(2182,14703), point(-16997,1.208626e+308), point(67108862,21872), point(27740,-20622), point(29,17001), point(29715,-11586), point(2.473501e+307,-23647))),(linestring( point(1.006829e+308,1976), point(11344,13417), point(2147483644,-2882), point( -11.7930,1.284810e+308), point(-14920,25496), point(13035,21164), point(13854,19608), point(16617, -467.8096), point(-5765,-2001), point( 9144.2168,31285))),(polygon( linestring( point(1.199994e+308,-11003), point(163,-6672), point(10137,-125)), linestring( point(-17243,31298), point(8.355827e+307,-22976), point(-24195,-8974)), linestring( point(2.087249e+307,10426), point(23685,22256), point(16777213,1.094110e+308)))),(point(20716,24210)),(polygon( linestring( point(-1644,17135), point(-5731,-20728), point(20139,12581)), linestring( point(-29941,16034), point(1.160275e+308, 8670.3652), point(-15571,-3662), point(18969,-9232)), linestring( point(-8854,13027), point(-29780,-4461), point(-2183,-25999), point(-30121,-17046)), linestring( point(6899,29496), point(15639,4378), point(28086,27287)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:258
insert into `test`.`t`(`a`) values (point(-16893,-131074)),(polygon( linestring( point(-12694,-1237), point(30039,-11), point(5621,8.931339e+307), point(1.496903e+306,-9564)), linestring( point(20902,8485), point(11463,-32535), point(19213,32281)), linestring( point(-2685,-20990), point(-2418,8720), point(-6101,-26133)), linestring( point(21790,8188), point(1.567594e+308,-17727), point(-12470,-13704)))),(polygon( linestring( point(140737488355325,17935), point(-11969,-14532), point(19178,-31637)), linestring( point(-31836,-5241), point(-13741,7.392907e+307), point(536870909,-30085)), linestring( point(-6824,-14487), point(1.319976e+308,-19314), point(-29750,26997), point(-31470,-7243)), linestring( point(10991,-1160), point(23808,516), point(144115188075855872,2199023255553)))),(multipolygon( polygon( linestring( point( 8490.7266,31824), point(-13688,-29016), point(-32116,-24373)), linestring( point(29328,32300), point( 4352.4785, 14.3252), point(-12728,26985)), linestring( point(-11172,-4488), point(5873,8796093022204), point(-14173,9007199254740992), point(-14541,-10970)), linestring( point(24770,6.733278e+307), point(-21211,1.256377e+308), point( -596.6123,16992))), polygon( linestring( point(1.487533e+308,18241), point(24503,-9500), point(2.881963e+307,5960), point(20705,13489)), linestring( point(3,-9469), point(18290,-30869), point(5308,1.133308e+308)), linestring( point(4.531157e+307,-4213), point(-6503,-19990), point(1.242553e+308,-27954)), linestring( point(-21180,-28266), point(25535,-2279), point(-12728,13624))), polygon( linestring( point(-27331,28153), point(32032,-2811), point(10562, 7947.7930), point(-28971,-11518)), linestring( point( 1757.5137,-15570), point(17076,-4436), point(-10839,-6191), point(24705,4.947526e+307)), linestring( point(-8415,-4377), point(9205,1.699142e+308), point(-19682,-4791), point(-16224,-1317))))),(multipolygon( polygon( linestring( point(3,12839), point(3186,24843), point(-26098,710)), linestring( point(-23311,13752), point(10945,-6720), point(17862,25200)), linestring( point(-29789,-32415), point(-17440,-11857), point(-10572,-2125)), linestring( point(-12761,29628), point(30979,-5502), point(13259, 654.7334), point(-30157,15984))), polygon( linestring( point(-7045,-27979), point(32765,262143), point(1.321895e+308,11119), point( 6371.3994,-5037)), linestring( point(30562,28134), point(12793,-8393), point(-2192,-24290), point(13416,22987)), linestring( point(514,30372), point(17592186044415,-4463), point(16561,-9990), point(24303,274877906943))))),(geometrycollection( linestring( point(23220,-20365), point(10509,1.671979e+307), point(3365,30126)),multipoint( point(-268435460,23956), point(20,25055), point(-18926, 6487.2930), point(-18637,-31158), point(-4294967298,22264), point(10833, 5082.1738), point(7761,27341), point(-9735,-3138.4219)),linestring( point(8329,5.494142e+307), point(-3120,2280), point(144115188075855869,-13369), point(-5984.2578,-17880), point( 8452.4980,-29284), point(20121,9.963538e+306), point(22996,17656), point(4398046511101,8852), point(1.053410e+307,-19125)))),(linestring( point(-6301, 7175.2031), point(16638,5.437793e+307), point(19603,68719476737), point(-23656,29550), point(19562,-32382))),(geometrycollection( polygon( linestring( point(8.359087e+307,-20418), point(4.853630e+307, 3053.1436), point(6009,36), point(3.423418e+307,4194301)), linestring( point(-27462,31424), point(-11878,4700), point(29443,-2677.8765)), linestring( point(-562949953421312,-14518), point(-31672,-8679), point(5847,2147483650)), linestring( point(6695, 8385.0410), point(-8110,-19290), point(-23033,10471), point(-31552,1020))),polygon( linestring( point(-4194301,-21526), point(-29930,1.311996e+308), point(-11844, 7665.7715)), linestring( point(19528,-4930), point(255,0), point(32520,-15603)), linestring( point(-5,-6352), point(-9579.2393,3.824402e+307), point(12162,8388610)), linestring( point(18007,-29661), point(17179869183,1.126455e+308), point(16852,26080))),polygon( linestring( point(-447,7.099570e+306), point(-20957,-2130), point(-10725,23052), point(-26725,10602)), linestring( point(-2371,18446744073709551613), point(-18815,-9559), point(-31505, 4388.5527), point(8.118619e+307,1.532591e+308)), linestring( point(-20327,-16160), point(-773,-9373.7227), point(-22494,-20877), point(-31972,29784))))),(multilinestring( linestring( point(1689,25292), point(23776,-28550), point(-31533,-28732), point(-29271,1.149086e+308), point(-29172,23018), point(-28978,1.791984e+308), point(8274,-29148), point(144115188075855873,140737488355331)), linestring( point(13399,27380), point(15291,471), point(-11964,-4228), point(13572,30950), point(26041,-8710), point(10124,2097153), point(14832,2504), point(21661,19371)), linestring( point(1.674622e+308,20915), point(5.577448e+306,30673), point(2.532547e+307,23719), point(4.317395e+307,8838), point(8388611,28883), point(-486,144115188075855876)))),(point(-21945,29488)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:261
insert into `test`.`t`(`a`) values (multipoint( point(11027,3726), point(8796093022205,-362), point(23889,1.704354e+308), point(12823,-27528), point(-25367,-23535), point( 8970.1406,-2896))),(polygon( linestring( point(-5689.2520,28686), point(-6064,-28957), point(4051,1073741821)), linestring( point(13435,20521), point(7584,25121), point(26578,29462)), linestring( point(-8237,-5306.7041), point(-27418,-26358), point(-4208,-2551)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:263
insert into `test`.`t`(`a`) values (linestring( point(-19328,792), point(27706,6.771055e+307), point(24390,1.410226e+308), point(20169,10146), point(-26023,-3298), point(549755813889,-24073), point(-6467,5180), point(25907,3289), point(-31518,-262146), point(524284,-4994))),(multipolygon( polygon( linestring( point(-12312,-7390), point(-25982,4120), point( 9984.9316,21859)), linestring( point(4.241067e+307,11526), point(1.554313e+308,-30791), point( 2731.3125,25286)), linestring( point(-29136,-31031), point(16882,-19169), point(8737,1.395036e+308), point(-23047,21057))), polygon( linestring( point(5.760297e+307,26387), point(-23354,10983), point(-20199,12696)), linestring( point(-28578,-12088), point(26998,-7484), point(-7706,-9223372036854775806), point(-32463,-21497)), linestring( point(-134217726,-4366), point(2051,-71), point(26863,-24984))), polygon( linestring( point(-15107,7267), point( 5277.1670,5.758722e+307), point(31230,17207), point(-31760,10644)), linestring( point(18196,-22179), point(1.083327e+308, 270.2432), point(-14467,13029), point(12031,3.749084e+307)), linestring( point(-31365,2318), point(27304,-8292), point(29835,19694)), linestring( point(28853,-349), point(-21134,26754), point(-16391,5685))))),(geometrycollection( polygon( linestring( point(-8638,-8498), point(-16495,-1711), point(6210,-28536), point(16503,1.506482e+308)), linestring( point(-15985,2232), point(30351,17592186044420), point(9.238875e+307,-7017), point(357,-2)), linestring( point(24213,4294967300), point(5.286046e+307,1.666613e+308), point(11175,-23453), point(-184,25130)), linestring( point(-6118,18172), point(-8961,-19964), point(1.395979e+308, 7694.2598), point(19516,26096))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:264
insert into `test`.`t`(`a`) values (multipoint( point(30649,-6002), point(-5812,-6395), point( 4184.1953,1.229353e+308), point(-27922,-5601), point(30784,4441), point(5262,-3952), point(8742,131069), point(1128,29725), point(4398046511103,9977), point(-31567,1.263614e+308))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:267
insert ignore into `test`.`t`(`a`) values (geometrycollection( geometrycollection( polygon( linestring( point(-17949,26641), point(775,-27939), point(-5872,4398046511105)), linestring( point(-28911,-27259), point(31674,-24009), point(-16702,-28044)), linestring( point(-229,17179869183), point(1.595370e+308,6255), point(-23227,19798), point(-2019,18053)), linestring( point(-22905,274877906940), point(30060,6672), point(-21192,-6093))),point(274877906948,11295),multipolygon( polygon( linestring( point(-30108,-19352), point(7334,-5878), point(-1942,-25446), point(23933,-4716)), linestring( point(-10487,8884), point(6447,6538), point(-5300,20740)), linestring( point(-9065,-24332), point(11715,4.900760e+307), point(-22194,-576460752303423485)), linestring( point(-27781,27516), point(-2596,-17286), point( 7270.6719,4093))), polygon( linestring( point(14482,24695), point(29918, 6151.8330), point(1.562116e+308,65535), point(4.769816e+307,5770)), linestring( point(-30802,16381), point(-8908,-21139), point(-397,-29208)), linestring( point(9372,21074), point(8.532293e+307,12658), point(20942,-11122), point(19466,-9397))), polygon( linestring( point(-4766,-4183), point(29469,4563), point(-7066,10525)), linestring( point(11418,-28540), point(-3023,21878), point(6449,18791), point(-15655,-1990)), linestring( point(-17538,13304), point(10611,-31271), point(1.719191e+308,23976), point(-4124,6171))), polygon( linestring( point(-1421,-6009), point(21766,-131068), point(7322,-10998)), linestring( point(-5258,10447), point(5140,-2685.1895), point(-31126,-2171)), linestring( point(31954,5.008470e+307), point(29956,1.744180e+308), point(842,-15571)), linestring( point(-17053,-10111), point(-20164,13510), point(26143,68719476738), point(-14940,10820))))),multipoint( point(31455,-12833), point(-14930,33554435), point(-2514,1.574342e+308)),multipolygon( polygon( linestring( point(-3979,-6956), point(2682,29366), point(3,1.557467e+308)), linestring( point(5087,-9229), point(23825,-24122), point(-4076,5948), point(-31045,7766)), linestring( point(72057594037927939,30444), point(906,4335), point(12892,-22694))), polygon( linestring( point(-6287,10395), point(-17406,1.609565e+308), point(25147,4993), point(22672,-4908)), linestring( point(-131076,16664), point(-7645,17746), point(11490,207)), linestring( point(576460752303423490,-13166), point(9007199254740993,-18946), point(-1303.4932,15146), point(28943,2147483647)), linestring( point( 5610.3125,7479), point(30334,3312), point(30913,2179))), polygon( linestring( point(18052,26642), point(13113,-13722), point(373,1.514461e+308), point(-27122,12596)), linestring( point(-2199023255549,-8388606), point(9575,-23742), point(27412,32251), point(35184372088836,3058)), linestring( point( 53.4043,19673), point(16373,22873), point(-12884,12523), point(1040,-9444)))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:268
select a from t where a ='32767'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:269
insert into `test`.`t`(`a`) values (linestring( point(-31674,1.736371e+308), point(31392,3.740646e+307), point(21833,31406), point(-9567, 5027.4121), point(-12600,13433), point(20044,-32460), point(-30899,-126), point(-2058.4033,28740), point(-7232,21132), point(-21803,-1709))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:272
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(-7175,-12075), point(-14555,-15323), point(-6144,-30705), point(-1073741820,1.179267e+308), point(29305,24350), point(1099511627777,2251799813685251), point(1022,30321), point(20869,262144), point(6323,24247), point(22031,13278)), linestring( point(27992,274877906944), point(13599,17179869187), point(-4768,10555), point(-17271,18897), point(-17463, 633.1670)), linestring( point(4.572260e+306, 652.7832), point(-18008,1.609114e+308), point(18756,15264), point(-5654,-14404), point(6164,1125899906842623), point(-1634,-27374), point(-23753,19895), point(32155,-22653)))),(polygon( linestring( point(-11947,4516), point(33554433,16228), point(-4595,-18014398509481985)), linestring( point(-8647, 4826.2754), point(5626,2064), point(5.392393e+307,129), point(-31915,22732)), linestring( point(-377,-13622), point(-4194304,-10184), point(8.307692e+307,10636)))),(multipoint( point(-19984,-28814), point(-17223,-27530), point(-20559,5133), point(-12623,10876), point(32252,6401), point(-14085,-3671), point(25704,4398046511104), point(-27415,-12602), point(-2148,26513))),(multipoint( point(-6463,14877), point(31279,-24743), point(7872,16484), point(302,16253), point(-4722,7.657892e+307))),(multipolygon( polygon( linestring( point(17661,24744), point(6364,-14327), point(24018,-224), point(14514,2000)), linestring( point(5749,7.544790e+307), point(-15083,19498), point(8350,12838)), linestring( point(2764,-17807), point(5354,88), point(-14809,184), point(7053,-29967)), linestring( point(9983,-17741), point(27168,5.298402e+307), point(30233,16870), point(-643,-137438953471))), polygon( linestring( point(4533,3.202417e+307), point(13477,-524285), point(-7882,1.347200e+308)), linestring( point(-29985,14746), point(1.630534e+308,10747), point(-20207,14432), point(-31282,288230376151711741)), linestring( point(3188,-8643), point(12977,-11765), point(-14435,-16663), point(6514,-9189.5820)), linestring( point(-31521,-288230376151711744), point(-7324,3.153951e+307), point(1.228671e+308, 546.9414), point(131075,23294))), polygon( linestring( point(-31601,-19803), point(-5,-26474), point(17960,-20672), point(-26189, 7995.4570)), linestring( point(-23775,9.723708e+307), point(4224,-19253), point(-19766,-32764)), linestring( point(-10258,29884), point(-10691,-24401), point(-5425,7628), point(5728,2251799813685244))))),(multipoint( point(-627,-14926), point(2199023255549,-7283), point(-29971,19158), point(1048574,-21231), point(5.698962e+307,7174), point(-30915,-22588), point(-26927,-51), point(-7554,1.073861e+308))),(polygon( linestring( point(-30976,-26362), point(1296,12066), point(1158,23221), point(-16641,32265)), linestring( point(-9957,-8884), point(1434,4493), point(-24830,268435457)), linestring( point(-20059,-5999), point(26520,1.704412e+308), point(30431,29359)), linestring( point(9007199254740990,1.630466e+308), point(22266,-27027), point(-17833,-284)))),(geometrycollection( multilinestring( linestring( point(7928,-4428), point(-12782,-16068)), linestring( point(28531,3.489191e+307), point(-11543,3871), point(27890,-23834), point(14490,19302))),polygon( linestring( point(-1968,29352), point(21150,-10406), point(-5568,-9641)), linestring( point(15655,31048), point(1, 5976.3320), point(-1949,384)), linestring( point(-70368744177661,-19560), point(26245,7730), point(13907,1.500719e+308)), linestring( point(4.764624e+307,-874), point(-32659,-910), point(22719,-28146), point(6759,131072))))),(linestring( point(26360,-11421), point(-2752,1.341173e+308), point(32421,18414), point(-1659.6592,256), point(68719476734,33554434), point(20992,7656))),(linestring( point(28410,25812), point(1.470633e+308,-14651), point(9483,-29766), point(11492,-18555))),(multilinestring( linestring( point(29010,23557), point(25332,4186), point(-16187,4307), point(-23399,23243), point(15387,5.555252e+307), point(-13477,1.355175e+308), point(28400,12403), point(562949953421310,-8970), point(-16655,27083), point(12235,288230376151711742)), linestring( point(1618,-3352), point(1.717298e+308,-27079), point(27053,8939), point(1.779296e+308,-5332), point(24234,-27588), point(-21697,-1988), point(8386,9290)))),(linestring( point( 7418.8730,17500), point(1.614684e+308,-2198), point(9.701838e+307,-3169), point(-14093,-19524), point(-3676,34359738367), point(26311,4.295413e+307), point(-9386.3496,10538), point(2206,-4194302), point(1073741827,-2474), point(1.341929e+308,-32487))),(point(10033,-28773)),(point(424,-12683)),(polygon( linestring( point(-28874,29895), point(2199023255552,-32288), point(5.594395e+307,-20855), point(28984,-21007)), linestring( point(23446,995), point(-15784,-24356), point(-3371, 6361.2061)), linestring( point(34359738367,-28735), point(1.385858e+306,1.055552e+308), point(10471,-24628)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:274
insert into `test`.`t`(`a`) values (geometrycollection( geometrycollection( polygon( linestring( point(19216,30294), point(3865,16970), point(-10093,-31803), point(25712,6.871535e+307)), linestring( point(-1139.8135,-65534), point(-8284,2985), point(2.271180e+307,2.269271e+307)), linestring( point(29992,3041), point(-31953,12018), point(19717,-7073.0874))),multilinestring( linestring( point(-14181,-31747), point(-23324,5833), point(68719476734,7.214121e+307), point(27722,-4858), point(15238,3813), point(-6755,-11562), point(-4518,12661), point(21069,131069)), linestring( point(-70368744177662,30838), point(29389,1.094029e+308), point(-4759,-7424), point(-14950,-21016)))),multipoint( point(27623,5913), point(15715,6.923425e+307), point(13440,-17903), point(-26162,20342), point(-29108,1.595705e+308), point(-14485,1.083321e+308), point(-22958,4067), point(8753,23440), point(5311,-11251)),geometrycollection( point(23789, 7579.5508)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:276
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(30270,-27894)), linestring( point(-23490,10160), point(8.769733e+306,-1298.0352), point(567,-24741), point(8796093022211,-21078), point(13427,-27044), point(-24612,25773), point(-19493,20422), point(-2199023255549,24606), point(-13033,5.130867e+307)), linestring( point(1.391285e+308,-16406), point(-4257,1.617934e+308), point(274877906940,-576460752303423487), point(16473,30833), point(-27191,-30844), point(31342,20805), point(2119, 8104.2676), point(4.595390e+307,19807), point(2,3.500441e+307)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:279
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(16755,-5120), point(1.527287e+308, 861.6465), point(1.674507e+308,11019), point(-21822,-8155.6030), point(17895,7105), point(-16306,4682), point(1.779040e+308,28379), point(2546,24547), point(5098,1632), point(-2722.4019,9.302519e+307)), linestring( point(5105,19890), point(22318,2199023255549), point(12506,21538), point(-34359738371,-31374), point(20582,-4857), point( 3522.1895,-25885), point(24791,17023)), linestring( point(-14131,-18153)))),(point(-3553,-6263.0830)),(linestring( point(-331,-12279), point(-24795,20006), point(29410,-26981), point(-16268,24453))),(multipoint( point(26807,16019), point(-29046,616), point(27083,-1095), point(6389,-4987), point(26890,32327), point(9.263402e+307,-23065), point(-9997, 5127.4668), point(-28557,-255))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:280
insert ignore into `test`.`t`(`a`) values (multipoint( point(35,512), point( 5815.3418,-14914), point(24628,-14706), point(-12140,-22210), point(-14248,11356))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:282
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(1.514963e+308,-24522), point(576460752303423490,-11410), point(-22153,21532)), linestring( point(17634,-24026), point(-22435,-5023), point(26433,14999)), linestring( point(11834,24318), point( 9966.0215,-3812), point(35184372088830,9.314389e+307), point(1.555115e+308,-14087))), polygon( linestring( point(-15935,3897), point(15701,-9754), point(18232,6971), point(27205,10790)), linestring( point(11185,-17020), point(8108,-14795), point(15180,1.309832e+308)), linestring( point(-2876,-2251799813685246), point(29229,6910), point( 3507.8525,-35184372088831), point( 4007.0020,12877)), linestring( point(-11594,14137), point(-4294967300,14291), point(-31992,-350))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:283
insert into `test`.`t`(`a`) values (multilinestring( linestring( point( -360.8008,-16285), point(-22402,32172), point(1.641346e+308,6681), point(20128,65)), linestring( point(5396,2796), point(-1041,32440), point(-13932,2868), point(-28324,-15338), point(-29948,30624), point(13661,-23579), point(-993,-16944)), linestring( point(536870915,-22352), point(8388605,-19751)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:284
insert into `test`.`t`(`a`) values (linestring( point(10460,-1480), point(-11821,29244), point(14381,9965), point(-10616,-17288), point(22102,15125), point(-6674,-32421), point(1.447949e+308, -420.9912), point(29272,-853), point(-5189,10743))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:286
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(23126,125), point(17592186044419,-14577), point(-17160,32319), point(-27608,4763), point(-8061.5107,-951), point(-524287,5263), point(8796093022211,-3198.7461), point(28946,25856)), linestring( point(2538,-29475), point(-22548,13693), point(24973,-19884), point(33554436,-9691), point(11535,9740), point(-2973.0381,4.267181e+307), point(-19822,19725), point(16405,-31372)), linestring( point(-32313,6428), point(-9817,-26963), point( 3909.8037,-6151), point(-15262,21400), point(-3495,18650)), linestring( point(19812,28454), point(24868,-8283), point(-16979,-31427), point(14736,10594), point(4,32217), point(18278,10224)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:288
insert into `test`.`t`(`a`) values (multipoint( point(-9008,-32271), point(144115188075855870,-11142))),(point(-44,-30302)),(multipoint( point(26967,23467), point(1234,1.166834e+308), point(-11291,-16503), point(-8291.7832,19334), point(18278,11862), point(16542,-21611), point(3932,5080), point(30167,5171), point(3.528563e+307, 7020.3242))),(linestring( point(15393,-20294), point(-2197,27754), point(-29012,23912), point(-9013.4014,13954), point(-4692,-6685), point(23076,-32468))),(polygon( linestring( point(23122,526), point(7450,17369), point(32772,-28071)), linestring( point(-25153,-12598), point(1048573,-2), point(-23998,8912), point(1.439576e+308,-576460752303423490)), linestring( point(6.573704e+307,15197), point(5694,18524), point(18866,-4832)), linestring( point(-10411,2574), point(3820,-2459), point(24425,-8190)))),(linestring( point(25700,25603), point(7499,5.070837e+307), point(524284,-27706), point( 700.3730,9.784374e+307), point(-5513,4), point(8.155997e+307,-23296), point(-6461,-8844), point(17170,549755813886), point(-13306,-6917), point( 3418.2197,-16939))),(multipoint( point(-1244,-28039), point(15634,-317), point(28976,17034), point(-29026,25341), point(11364,32085), point(12758,-2526), point(-19128,-23245))),(multilinestring( linestring( point(11807,-5380), point(131076,27319), point(18014398509481986,16377), point(-16323,1653), point(8589934589,8527), point(3055,15393), point(-21158,-20092), point(4504,-4207), point(-19917,19659), point( 36.5742,-1143)), linestring( point(-18155,29998)), linestring( point(1778,-32055)), linestring( point(5.157082e+306,23007), point(25745,6.198894e+307)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:292
insert into `test`.`t`(`a`) values (polygon( linestring( point(-25894,-30244), point(1944,7254), point(1.444123e+308,-30251), point(32160,-19078)), linestring( point(15075,262140), point(-30448,62), point(-1164,-4849.2788), point(2364,-23953)), linestring( point(-23687,6.469959e+307), point(9993,8.573219e+307), point(-30683,-11799), point(9196,-28072))))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:294
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(4.593334e+307,22507), point(64,24749), point(19730,8.400925e+307), point(31442,-25268)), linestring( point(1034,-27124), point(-18664,28963), point(226,24801)), linestring( point(31266,26717), point(-11038,28559), point(-25422,1073741825), point(-999,23148))), polygon( linestring( point(-18643,-5958), point(8813,1048580), point(5.763360e+307,-30637)), linestring( point(8734,-14372), point(8112,32456), point(-4125,-1789)), linestring( point(10564,-2113), point(1024,32185), point(-24053,-2216)), linestring( point(1.243250e+308,-27221), point(-13427,-12715), point(-22735,22759))), polygon( linestring( point(-5611.1294,30129), point(-12876,-873), point( 5448.4736,-10033)), linestring( point(30782,-6009), point(30906,7727), point(16691,21738), point(-17952,-19628)), linestring( point(-2101,30337), point(-24363,-551), point(2199023255552,-1813.8765)), linestring( point(-13711,30973), point(5611,19397), point(-30847,-25778))), polygon( linestring( point(-29155,-23841), point(-26,-26476), point(36028797018963965,1004)), linestring( point(-20721,-10351), point(-11828,26505), point(12226,-14743), point(2768,24668)), linestring( point(-22588,-10813), point(28391,-23190), point(1.565375e+308,9.188271e+307)), linestring( point(1.580191e+308,-14985), point(1073741824,17924), point(-27019,-11225))))),(linestring( point(36,288230376151711747), point(3613,29582), point(176,17179869185), point(15350,67108864), point(9237,32674), point(29164,-23236), point(1.211427e+308,1.394405e+308), point(-10641,23759), point(4093,15040), point(6551,-6013))),(multilinestring( linestring( point(-21149,5479), point(9004,-27172), point(68719476737,-27860), point(19640,22016)), linestring( point(12626,8178), point(-6876,14145), point(2407,31731), point(-9655,-24162), point(3.243680e+307,-26232), point(-11951,-31683), point(13590,-12137), point(-25629,-11834), point(13796,-12071)), linestring( point(19065,7447), point(104,15418), point(6.380127e+307,31823)))),(multipolygon( polygon( linestring( point(-21503,-22034), point(1.605443e+308,15596), point(3.850336e+307,18660)), linestring( point(-10472,25858), point(17829,20871), point(764,12186), point(-17592186044418,-3697)), linestring( point(5395,-30444), point(26924,-8668), point(-4417,-7230))), polygon( linestring( point(-22277,34359738370), point(-17287, 5351.4365), point(2.857337e+307,-30055)), linestring( point(-9477,7559), point(-2752,26777), point(-375,28523), point(30005,3931)), linestring( point(-4700,-14339), point(-2573,9142), point(11888,-13719), point(8771,236)), linestring( point(8796093022208,-21607), point(-14139,30116), point(16118,-16921), point(268435456,-27444))), polygon( linestring( point(562949953421309,1.611996e+308), point(10010,28044), point(7619,-7428)), linestring( point(1,-6749), point(21690,-16382), point(-30344,281474976710656)), linestring( point(26434,7673), point(1.556383e+308,28801), point(5138,12142)), linestring( point(1580,-1391), point(4357,-21437), point(12447,5.710086e+307), point(13807,8694))), polygon( linestring( point(13853,-32234), point(-9918,-7836), point(30975,987)), linestring( point(19597,30359), point(18000,16948), point(29055, 881.1465)), linestring( point(3172,-16822), point(21886,23764), point(11664,-17634)), linestring( point(18030,1.483113e+307), point(-27569,-9581.0254), point(1626,-27973), point(-29679,1.755851e+308))))),(geometrycollection( multipoint( point(33554434,-2342), point(-8760,-183), point(24878,-4225), point(19407,-6426), point(2550,-7675), point(-15743,-281474976710657), point(-16122,-2796.4028), point(8967,1491), point(-5161.0127,-23190), point(15682,-28735)))),(linestring( point(-21116,-35184372088832), point(-272,1.731659e+308), point(4096,-9377.8945), point(-29494,-4371))),(point(-30805,-17556)),(multipolygon( polygon( linestring( point(18446744073709551615,-13718), point(-20299,-26616), point(21859,-22339), point(20951,8679)), linestring( point(32409,-18014398509481985), point(11079,-1037), point(-3031,1739), point(14800,-21969)), linestring( point(23842,-13640), point(30798,26248), point(-24736,-25053)), linestring( point(-137438953476, 4546.3857), point(6010,31626), point(438,-2091.5835))), polygon( linestring( point(2.945371e+307,-28998), point(11991,-27894), point(23685,-29004)), linestring( point(8564,-30906), point(9090,-12829), point(22267,5.162313e+307)), linestring( point(3989,2566), point(15578,7.199916e+307), point(26656,32695), point(-21505,65535))), polygon( linestring( point(-9223,15313), point(19200,7829), point(2082,-6632)), linestring( point(21720,-10531), point(7341,-21565), point(-32047,-4310), point(-9841,-30897)), linestring( point(26356,-18123), point(-7010,22463), point(-8054,7288)), linestring( point(8.171756e+306,-1235), point(-1125899906842627,-63), point( 8668.9922,11824), point(28,-24857))))),(linestring( point(-4779.6523,7.939429e+307), point(-28619,24984), point(-2838,23394))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:296
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-13055, 6640.3672), point(8796093022210,19700), point(-23953,-26824)), linestring( point(15522,-27301), point(16777213,36028797018963971), point(-18656,3.134873e+307), point(-30846,10904)), linestring( point(19482,-25624), point(4078,3.756676e+307), point(13021,8.283813e+307))), polygon( linestring( point(-18680,6477), point(-24262,-26259), point(-29357,2097148), point(4.013914e+307,-18041)), linestring( point(-16994,2524), point(27261,-1769), point(24044,14938), point(134217724,6.476114e+307)), linestring( point(-15622,2859), point(16808,-1937), point(8877,-24048), point(31981,17797))), polygon( linestring( point(-5853,-1237), point(-8256,6232), point(4740,18046)), linestring( point(-1243,-4132), point(19308,-4235), point(-20875,31356)), linestring( point(1.458396e+308,-420), point(8617,18725), point(9981,-6604), point(29982,28068))), polygon( linestring( point(3752,32770), point(9163,1.657242e+308), point(31938,29726)), linestring( point(-25232,7366), point(-15117,-6215), point(12864,956), point(21368,-9007199254740993)), linestring( point(-3450,-2045), point(7.648675e+307,9630), point(15528,-16713))))),(polygon( linestring( point(-17592186044420,-15653), point(-24752,-27067), point(-19398,-2298)), linestring( point(-32096,9093), point(17178,1.545416e+308), point(-28543,22232)), linestring( point(-31750,18867), point(-26057,5605), point(-28252,7409)), linestring( point(14356,-24999), point(-22312,-13988), point(21682,19596)))),(multilinestring( linestring( point(7600,-1984)), linestring( point(2315,30332), point(21110,-23711), point(6737,23084), point(18296,30279)), linestring( point(5823,-14096), point( 7781.8105,1099511627773), point(18537,11943), point(8.907391e+307,19475)), linestring( point(1.629646e+308,-17055), point(4.131351e+306,26686), point(25291,4487), point(10937,-4769), point(-31951,2.714040e+307), point(1.256205e+308,21727), point(2991,3.143255e+307), point(4503599627370499,11885)))),(linestring( point(-7178,14873))),(multipoint( point(-31440,15458), point(30313,-3887), point(7984,27275), point(4.141561e+307,-30994), point(31838,-19699), point(17408,-12106), point(-6648,16242), point(262140,5), point(27469,7.687699e+307))),(polygon( linestring( point(1.727923e+308,-29515), point(-20917,-4861), point(18503,-20547)), linestring( point(-1757,4099), point(32089,-29734), point(24368,5264)), linestring( point(-19095,-24089), point(-30447,29494), point(-23085,-11862), point(25828,-2225)))),(point(31122,8.466833e+307)),(geometrycollection( geometrycollection( multipolygon( polygon( linestring( point(7864,524292), point(-25860,-19800), point(-16812,24746), point(6685,30938)), linestring( point(17592186044420,26037), point(25389,17900), point(22729, 4140.0820), point(-15946,-29784)), linestring( point(10067,-3543), point(-2433,19770), point(7457,-18379))), polygon( linestring( point( 6141.3115,-19512), point(4.170035e+307,13919), point(-10508,-1099511627775)), linestring( point(-10950,16996), point(4398046511100,34359738370), point(2305843009213693948,-4072), point(-26157,-17257)), linestring( point(14251,2049), point(9.769083e+307,-12213), point(-2305843009213693953,24653)), linestring( point(27501,11148), point(-17270,131075), point(562949953421314,-7431), point(26643,6558))), polygon( linestring( point(8323,7354), point(32771,15272), point(-19148,22409), point(18287,29847)), linestring( point(17187, 3940.4639), point(18014398509481988,16387), point(21620,-26095), point(12044,27429)), linestring( point(-27315,-2243.7573), point(-24970,3744), point(-6370,10050)), linestring( point(1651,4431), point(-15028,-6498), point(-9410,-12766)))),geometrycollection( polygon( linestring( point(63,17256), point(3977,4503599627370497), point(816,23130)), linestring( point(-14595,-31712), point(4.712227e+307,14484), point(1.305092e+308,-15636), point(21365,13808)), linestring( point(1.502023e+308,4503599627370495), point(25693,-23836), point(4294967299,21597), point(29862,2004)), linestring( point(16294,8149), point(32261,-17089), point(21968,-223), point(-8194,-11338))),multipoint( point(28023,3), point(-24365,6.314360e+307), point(1.576549e+308,20482), point(1.084699e+308,-12915), point(29045,-67108867)))),polygon( linestring( point(21290,17402), point(15060,1.229356e+308), point(14382,18153)), linestring( point(30286,2279), point(21276,27645), point(19885,-5016)), linestring( point(-20598,18117), point(-3860,30), point(-3519,-10126))),linestring( point(-32768,-878)))),(linestring( point(-24512,-8617), point(30935,-974), point(-14740,24869), point(30389,-11187), point(-7938,-15487), point(8963,-18446), point(23285,4878), point(-18020,7.506097e+307))),(multipolygon( polygon( linestring( point(-8079,3965), point(26763,9351), point(-2050,15208)), linestring( point( 4361.5527,24082), point(-15176,-4503599627370496), point(15523,1977), point(14105,-7963)), linestring( point(15300,-26612), point(26385,-25092), point(-20902,-18774), point(-31587,5330))), polygon( linestring( point(-14386,-753), point(6.739287e+307,-9208), point(-9913,322)), linestring( point(-16605,30349), point(2265,-28301), point(1.879429e+305,26459), point(5.649171e+307,1.761165e+308)), linestring( point(3.583669e+307,-18535), point(12817,-3114.6152), point(-3736,23050), point(17592186044419,-11967)), linestring( point(-5594,1.487892e+307), point(-8548,-754), point(-7848,-7154), point(19553,-18862))), polygon( linestring( point(32539,1.785832e+308), point(-14360,-10313), point(27274,-6950)), linestring( point(6561,18079), point(29422,-9896), point(-30864,9.675174e+307), point(3151,-25066)), linestring( point(-24267,7.277878e+306), point(922,-7795), point(-18401,12174), point(12079,10384)), linestring( point(-30489,-6212), point(4351,-5823), point(27407,24477), point(14832,-19741))))),(point(-13816,3239)),(geometrycollection( geometrycollection( polygon( linestring( point(17632,5421), point(-24294,-25482), point(-1428,-11548)), linestring( point(-32651,26858), point(-29556,4198), point(-11886, 912.8662), point(-268435460,-137438953472)), linestring( point(-12764,-28041), point(-17177,-2595), point(-15388,26076), point(-27608,444)), linestring( point(1.566123e+308,-877), point(4829,-67108866), point(27556,-15051)))),linestring( point(-19703,30430), point(-21516,-14588), point(909,-7702), point(29421,-26914), point(21604,-30519)))),(multipolygon( polygon( linestring( point(-29487,29322), point(31199,-16386), point(28631,65), point(27466,17565)), linestring( point(12547,5.058669e+306), point(-8489,-14083), point(1.367145e+308,-28279), point(16888,-5017)), linestring( point(4294967299,-8438), point(-10467,17437), point(-4668,-1412.4023))), polygon( linestring( point(-16777213,5773), point(-14268,-12882), point(-10399,11722), point(3.145509e+307,-8928)), linestring( point(-16742,1.790993e+307), point(1609,-7706), point(-25589,-30595)), linestring( point(22779,24521), point(15025,6014), point(3.425297e+307,-268435459))), polygon( linestring( point(-4107.0029,23632), point(30523,7229), point(16492,8320)), linestring( point(-19403,-19660), point(-15848,-288230376151711741), point(3.974413e+307,24120)), linestring( point(27192,1099511627780), point(-1471,8.193838e+307), point(13418,-10940)), linestring( point(26108,22824), point(-31975,25824), point(19431,1125899906842622), point(9745,9498))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:298
insert into `test`.`t`(`a`) values (polygon( linestring( point(1028, 4990.2285), point(-67108862, 647.8711), point(-7271,1.550592e+308), point(24886,19612)), linestring( point(20524,5.388888e+307), point(5,-12630), point(20875,-1099511627778)), linestring( point(29418,23695), point(6375,-13743), point(16054,-18375), point(-4637,-5723)))),(linestring( point(8090,10139), point(1.668189e+308,6267), point(5824,-5406), point(9638,3.904956e+307), point(2.378392e+307,-5183), point(-22591,1.110223e+308), point(-644,-9083), point(-7213,12369), point(14983,-21012))),(point(7574,-17726)),(linestring( point(8388608,22418), point(17578,-20378), point(-22473,7201), point(19604,-23603), point(4398046511101,-726), point(-26466,-3883))),(multipoint( point(26935,15808), point(4891,1.077071e+308), point(-6216,2649), point(26898,12859), point(1763,30680))),(multipoint( point(-17279,11894), point(1,-10672), point(2097152,16381), point(10927,31271), point(17862,34359738369), point(19149,20058), point(1.142348e+308,8.908161e+307), point(1761,7.470401e+307))),(multipolygon( polygon( linestring( point(562949953421311,15042), point(-788,4221), point(-2794.1748,-8715), point(4.062765e+307,-6430.1758)), linestring( point(-6567,68719476732), point(-257,-30643), point(4194308,17596)), linestring( point(-3844,31221), point(13307,22151), point(17179869187,24), point(-5488,10603))), polygon( linestring( point(-3979,6.471221e+307), point(28138,4.191426e+307), point(23415, 4057.8154), point(-26979,15100)), linestring( point(1.786842e+307,1.778925e+308), point(28510,-30862), point(20353,-19334), point(7.931685e+307,19537)), linestring( point(-8196,10208), point(281474976710653,29561), point(6.992941e+307,262141)), linestring( point(7809,8.022366e+307), point(26644,1048577), point(29427,1.595221e+308))), polygon( linestring( point(-19910,1.045745e+308), point(-18140,19466), point(-9715.0879,26610), point(11862,29039)), linestring( point(-7658,-2686), point(-4095,-25662), point(33554433,1.769413e+307), point(-12009,-24604)), linestring( point(1.450934e+308,288230376151711740), point(22088,-3092), point(28690,29855))), polygon( linestring( point(6886,-13521), point(-24337,10704), point(27952,67108862)), linestring( point(-8956,17949), point(5.007450e+307,-8116), point(72057594037927940,1.134632e+308), point(24954,29490)), linestring( point(-1225,-16593), point(-27486,25534), point(1.581368e+308,7969)), linestring( point(-5171,-1983), point(-26478,4611686018427387900), point(-8589934588,1.188805e+308))))),(geometrycollection( multipoint( point(28698,17248), point(31,-11066), point(-631,1.203411e+308), point(11104,26841), point(-5938,-29827), point(-1728,-30367), point(12322,28354), point(13110,8796093022204), point(-30902,-22697)),geometrycollection( polygon( linestring( point(30451,-16382), point(8284, 2208.6992), point(31843,22761)), linestring( point(25629,2.564186e+307), point(-14214,-281474976710655), point(15586,31327), point(23421,8196)), linestring( point(1.611940e+308,7.892118e+307), point(2251799813685249,23610), point(-2454,1028), point(421,6161))),linestring( point(-15724,-20253), point(32241,-2574), point(-34,17057), point(22921,9711), point( 1452.1221,1.735674e+308), point(-22756,1.115589e+308), point(28692,-17521), point(1020,1.080554e+308), point(20375,27790))))),(linestring( point(-6074,19355), point(15,-11339), point(20113,21295))),(linestring( point(27058,28388), point(1.097415e+307,24877))),(geometrycollection( multilinestring( linestring( point(13470,-16679), point(8453, 810.2432), point(1.484403e+308,16652), point(14454,-28851)), linestring( point( 3565.7158,-19118), point(-25352,29417), point(1.496532e+308,-7762), point(2.444323e+307,11726), point(140737488355332,7.262339e+307), point(-27558,1152921504606846977))),polygon( linestring( point(-8796093022204,32), point(1.258843e+308,-21511), point(-12660,29826), point(-11894,-29056)), linestring( point(562,-22854), point( 7212.0098,-25781), point(24684,17317), point(-12501,12700)), linestring( point(-9734,6476), point(8753,1306), point(49,-29783)), linestring( point(-22847,7668), point(4,-17768), point( 9444.3418,27525), point(-12973,-22356))),linestring( point(6821,-31166), point(-4,4320), point(8.074697e+307,-12122), point(5.408773e+307,27685)))),(geometrycollection( geometrycollection( multilinestring( linestring( point(5987,-20364), point(-32634,18210), point(1.612930e+308,-10793), point(-2477,-16586), point(-12790,27428)), linestring( point(11383, 1546.3154), point(32330,-31477))),multipolygon( polygon( linestring( point(2305843009213693951, 8823.2871), point(28231,18989), point(31053,24365), point(-3143,-18059)), linestring( point(8608,1.618137e+308), point(10496,-29720), point(-12913,1.471196e+308), point(-7407.2891,10277)), linestring( point(-16051,-15), point(-20845,-6996), point(-9262,24790))), polygon( linestring( point(-5127,13952), point(-27189,-3800), point(-15049,-24306), point(17577,16895)), linestring( point(1.372072e+308,-24914), point(-15095,2491), point(1345,29360), point(-23246,10275)), linestring( point(-18722,1.605536e+308), point(9.896414e+307,-4921), point(-23980,5.674679e+307)))),polygon( linestring( point(1048578,8.273430e+307), point(11865,29491), point(-2669,68719476733), point(-9554.3906,25932)), linestring( point(696,-28947), point(9455,-26153), point(562949953421315,18046), point(-16223,-25904)), linestring( point(8.159261e+307,-23406), point(17179869186,-3479), point(-7204,21772)))),linestring( point(2305843009213693950,3572), point(294,27515), point(72057594037927939,3749), point(8,30299), point(536870913,8250), point(-3341,10405), point(-35184372088834,17167), point(29416,-20723), point(-18182,524289)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:299
insert into `test`.`t`(`a`) values (multipoint( point(18102,-5980), point(3455,-9007199254740990))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:301
insert into `test`.`t`(`a`) values (polygon( linestring( point(-2884,-1584), point(-7173,1.446314e+308), point(-13593,576460752303423491), point(-23153,20759)), linestring( point(-20063,20297), point(-27268,-7624), point(-3576,288230376151711745), point(-16654,22063)), linestring( point(-20842,16190), point(-19430,24607), point(12203,15019)), linestring( point(252,32491), point(-23774,1939), point(28810,-2097156), point(9.701130e+307,-28662)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:303
insert into `test`.`t`(`a`) values (polygon( linestring( point(-20423,1152921504606846979), point(-22282,22478), point(-576460752303423492,3311), point(-29071,1048573)), linestring( point(-19806,28906), point(-6456,1.795457e+308), point(-24810,281474976710656)), linestring( point(15957,-8311), point(1313,8267), point(-18515,15524)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:306
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(17077,-2309.9790), point(3.018674e+306,-6076.3564), point(-24080,-16070), point(-30397,-25334)), linestring( point(30582,1.589302e+308), point(23290,-28960), point(21994,-5617)), linestring( point(-10319,-17717), point(25550,-7792), point(-20866,-2971), point(-18301,28848)), linestring( point(26277,-7436), point(5,-18473), point(3.866955e+307,-11232)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:308
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(-22723,1.565282e+308), point(3733,1.755336e+308)), linestring( point(-509,4398046511102), point(3050,11046), point(2290,4611686018427387906), point(1.524786e+308,-16993), point(33554433,-16506), point(-22077,29699), point(1.175006e+308,-21653), point(10940,9.078833e+307), point(-21417,-16901), point(23815,22606)), linestring( point(8101,-4194308), point(1.561768e+308,-32332), point(30617, 3941.3770), point(17565,6663), point(28344,-27414), point(-22377,10297), point(-28521,1.576639e+308), point(14883,4476), point(-28414,4503599627370492), point(1.627357e+308,7075)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:310
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-11917,-17277), point(14854,2.894488e+307), point(-28806,-6999), point(3769,5034)), linestring( point(22023,15266), point(6473,-2320), point(-12878,-2176), point(10846,1.385510e+308)), linestring( point(23413,524290), point(2465,-25072), point(-17775,5350)), linestring( point(-24524,3834), point(11733,-10616), point(9383,-27656), point(6793,900))), polygon( linestring( point(14726,18476), point(5.931774e+307,10200), point(-27152,4878)), linestring( point(15619,-33554430), point(-19053,-14980), point(27157,-576460752303423486)), linestring( point( -245.9746,21632), point(-20117,-3943), point(-32767,1363))), polygon( linestring( point(-14764,-6158), point(-13535,8796093022204), point(5.379881e+307,-28668)), linestring( point(5291,5819), point(-19223,22349), point(25463, 5922.2910)), linestring( point(13401,24184), point(-8388611,-22715), point(1.204518e+308,9588)), linestring( point(5256,-16079), point(20203,23871), point(-21971,29111), point(44,17592186044414))), polygon( linestring( point(-22907,10246), point(6.060743e+307,9008), point(1.742905e+308,18335), point(-10480,3555)), linestring( point( -849.8154,23320), point(7986,23113), point(-126,-24656)), linestring( point(29694,-2297), point(-12188,5019), point(-20614,19264))))),(point(8376,18541)),(polygon( linestring( point(-4165,-3594), point(-28260,18250), point(-11104,15800), point(20158,-21792)), linestring( point(-9250,17733), point(-7060,1.778424e+308), point(5759,-2513), point(7311,-31935)), linestring( point(-22571,12898), point(-29302,-8046), point(13610,20971), point(-16452,6655)), linestring( point(-31028,4244), point(-5029,-10325), point(29981,8.379341e+307), point(-27283,86)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:312
insert into `test`.`t`(`a`) values (polygon( linestring( point(12540,6.930672e+307), point(-3999,15984), point(6002, 4032.1553)), linestring( point(-1340,-27062), point(9.309549e+307,31907), point(-24244,14701), point(34359738366, 7727.8281)), linestring( point(2199023255550,-6110), point(-2885,26475), point(-8660,-9996), point(13197,-15193)), linestring( point(-32129,11416), point(-15359,-14377), point(-20170,26805), point(-31655,7.936126e+307)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:313
select a from t where a =0 or a =1  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:316
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(8589934592,-9859), point(-8717,27055), point(9007199254740994,-16565), point(21395,5364), point(24548,2558), point(11536, 4050.1934), point(-8084.3457,27547), point(-25012,13042), point(15509,3988)), linestring( point(-21195,0), point(-16483,11055), point(-26005,21616), point(-6456,-6690), point(-18995,-8524), point(6.793121e+307,-16456), point(-4685,24344), point(-15540,-11040)), linestring( point(-27645,-22243), point(-14380,359)), linestring( point(16185,28994)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:318
replace into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-18519,-13092), point(-2252,11581), point(6.485496e+307,28651)), linestring( point(-3197,8796093022208), point(-18116,20969), point(16144,-17007)), linestring( point(-28947,26808), point(-3546,-11697), point(-1778,15655)), linestring( point(29829,1.653740e+308), point(-22701,3.020689e+307), point(-3848, 4170.0420), point(9442,-6914))), polygon( linestring( point(1.755767e+308,1.374375e+308), point(-32263, 5859.0918), point(-1673.8730,-14492), point(32144,-23363)), linestring( point(-14907,10609), point(3993,1.589560e+308), point(4.781241e+306,3918), point(-25149,-23763)), linestring( point(-8822,24487), point(11362,8584), point(-18984,28011)), linestring( point(8194,-32496), point(2980,1.289161e+308), point(-18687,-21906), point(-7441.0557,-21433))), polygon( linestring( point(-8926,17449), point(4194303,-19523), point(13339,-7285)), linestring( point( 3502.1699,-27876), point(10620,-24406), point(1262,20029)), linestring( point(3677,17245), point(6.861355e+307, 9486.7480), point(26497,-12014), point(1537,514)), linestring( point(11575,-15027), point(-6982,-31644), point(-29064,-15262), point(-2080,4349))), polygon( linestring( point(16380,549755813888), point(24522,-25370), point(14907,1.661533e+308)), linestring( point(1.737658e+308,-8519), point(10,-31096), point(231,11831)), linestring( point(-8926,-3348.6006), point(25424,-4084), point(20664,-17771)))))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:320
insert into `test`.`t`(`a`) values (point(2463,7195))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:322
insert into `test`.`t`(`a`) values (polygon( linestring( point( 4084.7559,7338), point(4503599627370496,29689), point(-12400,22304)), linestring( point(5300,1.468537e+308), point(4716,1.447280e+308), point(2464,-24559)), linestring( point(-32063,-25027), point(28071,-15917), point(3378,-2444.3018), point(-2632,-17082)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:323
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(-3956,20908), point(-3806,-14486), point(20385,4624), point(-15346,22382), point(-23828,13836), point(-15944,-26463), point(3.506726e+307,1.126403e+308), point(29665,-21931)), linestring( point(4.683385e+307,-3428.2485), point(-10355,-21209), point(20831,28339), point(-18187,-20219), point(8537,27835), point(-8709.1514,31494), point(-30420,-18444), point(3952,-3306), point(2763,-15957), point(-17036,14563)), linestring( point(1073741827,-18325), point(-7924,29642)))),(linestring( point(-20101,-26163), point(18252,17504), point(-3057,6491), point(1073741822,21247), point(17049,-8207), point(-25627,31469))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:324
insert into `test`.`t`(`a`) values (point(1.177831e+308,-23427)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:329
insert into `test`.`t`(`a`) values (multipoint( point(-9598,20355), point(-4503599627370500,-12292), point(-1050.6699,24186), point(26607,15534), point(9223372036854775806,6591))),(multipoint( point(-29571,-19430), point(-13948,23028))),(multilinestring( linestring( point(18936,-25875)), linestring( point(-4092,-23542), point(-36028797018963969,32290), point(21112,1565)))),(multilinestring( linestring( point(20459,-17869)), linestring( point(-16542,21524), point(65539,21561)), linestring( point(16332,-27109), point(5330,-18361), point(-9641.3213,-549755813891), point(258,31428), point(-13450,12451), point(-16181,19063), point(12288,26536), point(-5498, 9275.8574), point(14471,31890)), linestring( point(-3687,35184372088835), point(562949953421316,25403), point(-16081,29403), point(2.881064e+307,27896), point(9635,-1099511627774), point(32683,-7600), point(-22236,28187), point(-29500,30648)))),(polygon( linestring( point(-21064,-21837), point(7.500252e+307,-23402), point(-4611686018427387908,68719476738)), linestring( point(8309,13385), point(23611,-1468), point(-15340,-4), point(9095,-16044)), linestring( point(-11950,3318), point(-17404,-8886), point(31463,-9528)), linestring( point(29607,5887), point(14753,1.169182e+308), point(5288,6182)))),(multipoint( point(-14892,26561), point(271,140737488355330), point(5634,6.624660e+307), point(2320,21146), point(13712,7061), point(7617,-2147))),(point(-4207,-20044)),(multipolygon( polygon( linestring( point(-9672,22309), point(-31429,-29434), point(-29968,8611)), linestring( point(-72,16994), point(-22804,15211), point(6662,-14834), point(11157,-36028797018963967)), linestring( point(-11154,-13862), point(7.572911e+307,-29096), point(1.098624e+307,18374), point(9628,2147483649)), linestring( point(1.599021e+308,-23985), point(30034,1.576512e+308), point(4717,2199023255549), point(14029,21888))), polygon( linestring( point(-3614,-3595), point(-21695,-8375), point(14924,1099511627772), point(19770,-7124)), linestring( point(1.406299e+308,4275), point(-26618,-24244), point(27929,-4033)), linestring( point(-29999,22140), point(-784,11385), point(-31466,9.279237e+306), point(18522,144115188075855873))), polygon( linestring( point(23651,1.637413e+308), point(-28776,-11543), point(-16350,-1663)), linestring( point(6.004858e+307,18507), point(1.134815e+307,6.879049e+306), point(-25825,-27471)), linestring( point(-14993,-23252), point(9.750207e+307,5958), point(-31735,13938)), linestring( point(5315, -377.9580), point(257,20523), point(-14141,29655), point(29158,-13821))), polygon( linestring( point(-513,32585), point(-1317.3232,134217728), point(-24498,-8159), point(256,-16327)), linestring( point(6047,2914), point(3.607002e+307,-17592186044414), point(22266,8025), point(-27026,-31548)), linestring( point(1749,21572), point(12788,2564), point(23430,-1383), point(23631,1.275636e+308))))),(polygon( linestring( point(-11610,-12928), point( 1316.3623,8260), point(-20382,-26944)), linestring( point(28764,15151), point(-9919,25782), point(4754,-14829)), linestring( point(-26320,5.720545e+307), point(8.389087e+307,1672), point(16777217,15)))),(geometrycollection( point(8735,1099511627778))),(polygon( linestring( point(-14799,-1551.3467), point(2.014932e+307,19338), point(-1483,1.772249e+307)), linestring( point(-8167,131070), point(-268435454,-20848), point(14784,32127)), linestring( point(-16008,-18022), point(-32070,23645), point(18629, 2285.3242)), linestring( point(-18621,1860), point(-25128,-281474976710658), point(26837,32555)))),(geometrycollection( linestring( point(15278,-28973), point(28930,682), point(28525,-12447), point(7769,-2742), point(29418,-869), point(19871,17341), point(-144115188075855873,-18739), point(27937,396)),multipoint( point(-27418,28081), point(-30252,2.813187e+307)))),(multipolygon( polygon( linestring( point( 1127.9463,-26851), point(30610,29152), point(-8044,-17774)), linestring( point(-17505,32604), point(-2581,1.682682e+308), point(-5534.9189,-8065)), linestring( point(-10534,-26586), point(-35184372088828,-17734), point(22164,1.012898e+308))), polygon( linestring( point(120,14049), point(-22871,19), point(65,-9753), point(62,-8120)), linestring( point(-3871,1344), point(32767,13229), point(-2991,8062)), linestring( point(-8178,68719476734), point(-19037,10420), point(-20550,1966), point(31948,18446744073709551615)), linestring( point(22663,-24051), point(4398046511108,-9400.6113), point(1.306727e+307,-6207), point(25925,9766))))),(polygon( linestring( point(10687,11802), point(-2418,15511), point(14950,32276), point(23991,4929)), linestring( point(-20598,-5332), point(22375,3363), point(-308,-28030)), linestring( point(-8264,-9), point(-4939,19765), point(4159,29921), point(-29944,23712)))),(linestring( point(36028797018963965,20929), point(-6382,-13337), point(-7060,26392), point(3260,-25658), point(-4482.7329,-14224), point(-4510.8042,-16962), point(1.494345e+308,2199), point(254,3845))),(linestring( point(19889,-22608), point(536870915,1152921504606846974), point(-17179869185,20632), point(18231,1.430329e+308), point(1.937969e+307,6602), point(-16777213,-27434), point(14872,11381), point(2251799813685245,-14075))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:331
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(27554,28227), point(575,25487), point(-3580,32261), point(-7571,-1483)), linestring( point(6.459854e+307,-3071.7158), point(524288,4353), point(5.956127e+307,25434), point(-2305843009213693954,-915)), linestring( point(20876,-667), point(25122,-24351), point(-20036,-4523)), linestring( point(-5388,-1099511627778), point(6.346843e+307, 5815.6328), point(-31705,-16039), point(22138,9505)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:332
insert ignore into `test`.`t`(`a`) values (linestring( point(20961,14175), point(-10025,2.790979e+307), point(-30194,28394), point(9223372036854775809,-10964), point(-5998,23970))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:335
insert into `test`.`t`(`a`) values (polygon( linestring( point(-22950,9709), point(-4393,-6841), point(4.582500e+307,27877), point(3103,22395)), linestring( point(3.818834e+307,9.954455e+307), point(-125,1.980564e+307), point(1.534811e+307,-24400), point(26090,-8197)), linestring( point(14460,9497), point(29789,32397), point(-15425,25835), point(3.836603e+307,-28985)), linestring( point(-2884,-26184), point(-11717,31444), point(27244,13623)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:337
insert ignore into `test`.`t`(`a`) values (linestring( point(30684,-30503))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:340
insert into `test`.`t`(`a`) values (point(-32086,23241)),(linestring( point(11639,25284), point(-20236,-99), point(4569,32737), point(-1257,-266), point(-17746,-32672), point(-28686,8796093022208), point(-8943,11067), point(10201,12037), point(8762,31802))),(polygon( linestring( point(1.169885e+308,26551), point( 9915.3984,9340), point(2251799813685251,8966), point(-5738,2888)), linestring( point(-14498,1152921504606846977), point(26530,-29607), point(16777214,-8244), point(11610,-2399)), linestring( point(31881,4.207625e+307), point(-9767,-7666), point(-28492,-8894), point(-26824,22972)))),(point( 9791.6133,-2489)),(polygon( linestring( point(20956,-27053), point(1.045602e+308,4.439439e+307), point(31562,-2490)), linestring( point(-17520,-10218), point(-17489, 7820.6543), point(13129,14238)), linestring( point(9019,26025), point(-29629,-10614), point(20510,-12142)), linestring( point(19959,-27970), point(23511,28571), point(32453,-1)))),(polygon( linestring( point(-24823,26014), point(-134217731,-15697), point(-16590,3.128902e+307), point(18255,-15198)), linestring( point(1.747517e+308,4), point(-5497,1.390091e+308), point(13011,-24207)), linestring( point(2664,9442), point(18481,8), point(9007199254740993,21013)), linestring( point(15179,33554429), point(-2387.0171,-12061), point(11517,727), point(22498,-28969)))),(point(-13485,8190)),(multilinestring( linestring( point(10778,-13772), point( 1714.1406,-8488), point(7789,-29434), point(22870, -717.4316), point(-19873,268435460), point(-29346,-15396), point(-3655.4707,-21082), point(-2905,-28301)), linestring( point(19628,-5115), point(-25691, 5097.5635), point( 612.2334,18437), point(4.461465e+307,-5890), point(28677,-6060), point(-4418,-1996), point( 517.1670,1323), point(1874,70368744177666), point(-11933,7.318676e+307), point(9205,-9424)), linestring( point(22833,4194308), point(18041,30383)), linestring( point(973,-1376)))),(multipoint( point(18054,-14987), point(23687,22355), point(12536,-1506), point(-4837,-32715), point(26602,-10153), point(-31222,-18014398509481981), point(1.349705e+308,-19187), point(16777215,-14890))),(multipolygon( polygon( linestring( point(-6228,7015), point(1583,-9928), point(1048577,31)), linestring( point(1152921504606846973,3744), point(24297,4.112354e+307), point(9.733697e+307,1.606019e+307)), linestring( point( 5778.3369,20855), point(12649, 2763.9014), point(855,-5638), point(10926,-31382)), linestring( point(193,34359738370), point(14150,-35184372088834), point(6155,-4751), point(-20473,2))), polygon( linestring( point(-26992,8367), point(1.420933e+308,-21066), point(131070,21445)), linestring( point(21637,-8796093022205), point(19506,12954), point(-23372,9.192820e+307), point(34359738365,6763)), linestring( point(-27069,23313), point(-19285,-29027), point(657,4357), point(-27117,-13683)), linestring( point(-10963,24605), point(14570,-6529), point(524284,19614))), polygon( linestring( point(-14294,28804), point(-1008,7.911074e+307), point(-1396,13817)), linestring( point(14868,17179869183), point(-19366,-1703), point(-14001,-27651)), linestring( point( 3126.0518,-9947), point( 4296.3877,-4817), point(20589,7539), point(-31025,-15990))), polygon( linestring( point(1.473338e+308,-20481), point(5417,5.341772e+307), point(6.651093e+307,-18875), point(4525,1.623807e+308)), linestring( point(-3678.7388,-21710), point(1.759448e+307,-20809), point(-16616,35184372088829)), linestring( point(16555,-5817), point(27944,1.340596e+308), point(-8517,-20084), point(19175,-19918)), linestring( point(-1004,-28478), point(-3044,-30471), point(23729,5058))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:341
insert ignore into `test`.`t`(`a`) values (multipoint( point(9707,-19063), point(13235,2199023255553), point(-20867,1617))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:342
insert into `test`.`t`(`a`) values (geometrycollection( linestring( point(-11004,18592), point(26373,29536)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:344
insert into `test`.`t`(`a`) values (geometrycollection( geometrycollection( point(12118,8533),point(29274,-2213.1958),polygon( linestring( point(-14092,-8195), point(-9384,-16376), point(19863,4611686018427387902), point(16276,231)), linestring( point(18302,-222), point(3032,-29032), point(23037,-2872)), linestring( point(-3122,-6335), point(-13234,62), point(8581,27380)))),multipolygon( polygon( linestring( point(16786,-13171), point(-26664,18041), point(4.197947e+307,9412), point(274877906946,5615)), linestring( point(-20328,26876), point(549755813887,19311), point(-6004.3823,-17617), point(23541,17608)), linestring( point(2965,21603), point(-18952,1024), point(18494,17349)), linestring( point(6.477432e+307,31646), point(-5530.1851,2097149), point(1.116898e+308,16940), point(29178,-9464))), polygon( linestring( point(6516,7896), point(31210,9235), point(1.637470e+308,7.896369e+307), point(1759,-24240)), linestring( point(-9769,28706), point(4.869335e+307, 948.2803), point(-22191,-3678.3535)), linestring( point(549755813890,17004), point(4495,-3881), point(1.073369e+308,-4848), point(-3745,7497))), polygon( linestring( point(1.689801e+308,-2332), point(1.347939e+308,1.627667e+308), point(-25113,-10724)), linestring( point(-30805, 1957.9082), point(-2213,1469), point(1152921504606846973,-4398046511106)), linestring( point(17179869185,-1292), point(1455,19938), point(2.572877e+307,1.083816e+308), point(-31810,-1763)), linestring( point(-11359,13058), point(-8258,-14324), point(28881,4294967299))), polygon( linestring( point(-12553,-26266), point(22036,28602), point(5.478074e+306,30179)), linestring( point(2144,-16214), point(18942,1.232810e+308), point(1152921504606846975,28546), point(1.474261e+308,-25322)), linestring( point(6.030658e+307,1073741828), point(23032,3564), point(-32767,3.596379e+307), point(2804,-29814)))))),(point(17324,-25957)),(point(15940,8830)),(multipolygon( polygon( linestring( point(-15187,-2305843009213693952), point(1154,144115188075855871), point(12629,-17130)), linestring( point(1.218065e+308,3597), point(8153,-6307.4995), point(7405,31977)), linestring( point(5641,524291), point(1.341728e+308, 4560.2119), point(4347,-8384.7852), point(1.063868e+308,-10837))), polygon( linestring( point(-30222,13905), point(9809,4099), point(274877906945,19490), point(26634,1.270157e+308)), linestring( point(23425,12717), point(-4534,-6252), point(-28474,20354), point(-27073,-7580)), linestring( point(-6191,-31400), point(-19235,-3155), point(2045,1180))), polygon( linestring( point(4098,-4371), point(-19990,16124), point(-21621,19484), point(1.051453e+308,20709)), linestring( point(-18888,1.710989e+307), point(5,-30118), point(6376,31781), point(-16595,8.145831e+307)), linestring( point(-3696.4194,-12780), point(5109,12977), point(17652,148), point(-12952,31999)), linestring( point(-22715,17455), point(1874,259), point(23437,1307))), polygon( linestring( point(-27873,-23119), point(1.640105e+308,-21631), point(9531,-13321)), linestring( point(34359738364,22788), point(3101,144115188075855870), point(1.108842e+307,23431)), linestring( point(13608,-30787), point(-13879, 7110.4492), point(-19296,-11359))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:347
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point( 2576.6924,8236), point(2.389728e+307,4194308), point(-26035,7908), point(16384,32258), point(6.248007e+307,-25692), point(1017,-2945), point(-4662,15924), point(1.557537e+308,3150), point(-9101,-1858), point(1099511627775,1.527680e+308)), linestring( point(4194306,21784), point(18185,67108862), point(-30790,-3796), point(268435460,20360), point(9569,-32631), point(-4623.2275,23382), point(-28073,-5986)), linestring( point(-14063,14199)), linestring( point(13008,14107)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:348
insert ignore into `test`.`t`(`a`) values (multipoint( point(31194,-29687), point(-7560.7695,1.550275e+308), point(-893,72057594037927937), point(30845,-27447), point(-1775,-28791), point(-12308,15013))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:349
insert into `test`.`t`(`a`) values (multipoint( point(18321,12196), point(24842,-28857), point(-12385,1.653610e+308), point(26594,30063), point(26767,-5872.0317), point(30301,-17929), point(-317,25368), point( 2523.6211,-16203), point(-30635,23484), point(10316,1.718369e+308))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:351
insert into `test`.`t`(`a`) values (multipoint( point(-17097,34359738372), point(8.673485e+307,27513), point(17997,25259), point(1.931400e+307,-2199023255549), point(13092,27802), point(-3077,-4669), point(11218,-8512.5176))),(point(1.504479e+308,-10596)),(geometrycollection( linestring( point(-13074,5927), point(5.296146e+307,-813), point(-29131,14785), point(67108862,25112), point(-31768,-30346), point(-30648,20577), point(-32062,-12250), point(-31311,4463), point(-11730,-30862), point(18040,28134)),polygon( linestring( point(10984,-16612), point(1.625745e+308,-21925), point(6232,18002), point(-2251799813685251,-14427)), linestring( point(17425,21189), point(4.340233e+306,-25065), point(37,17829)), linestring( point(24522, 6585.5020), point(-11260,3117), point(-14449,6.009845e+307), point(1.758800e+308,-22256))),point(25883,-12107))),(multipoint( point(28911,6455), point(-32506,34), point(-10486,18294), point(17781,-13086), point(4.256859e+307,7061), point(29389,18155), point(-4196,1021), point(262140,17240), point(-2600,13652))),(geometrycollection( linestring( point(-26721,26478), point(10885,29778), point(3875,6.664051e+307), point(-27603,21585)),polygon( linestring( point(1.326072e+308,4098), point(5185,7988), point(31753,-25699), point(5.159443e+307,10923)), linestring( point(-1447,-7208), point(8968,5108), point(1.342786e+308,23776)), linestring( point(288230376151711742,-29957), point(1.245946e+307,23574), point(21725,15674))))),(geometrycollection( multipolygon( polygon( linestring( point(16814,1.758114e+308), point(20318,-3213.9585), point(-29459,17639), point(268435452,-5496)), linestring( point(-14637,-6711), point(31475,-14596), point(16068,15997)), linestring( point(-1828,-4937), point(19150,-24430), point(-19374,-12788))), polygon( linestring( point(-31566, 9751.9082), point(-7208,24522), point(-29233,-21290), point(549755813890,26007)), linestring( point( -519.0840,-14351), point(1349,2978), point(1.233908e+308,17943), point(-22775,-24475)), linestring( point(32438,4398046511107), point(-2360,10932), point(-19143,-7254), point(1021,563)))),point(20115,1.776930e+307),geometrycollection( polygon( linestring( point(23028,-11378), point(536870913,-10647), point(18769,0)), linestring( point(-20984,3625), point(2047,-24041), point(15805,3399), point(-10198,-16777216)), linestring( point(29070,-3925), point(-6926,2344), point(23341,-16604), point(18014398509481982,-17132)))))),(polygon( linestring( point(10967,1.238486e+308), point(1.271460e+308,19949), point(4196,30790)), linestring( point(1494,-31598), point(-15537,5.200868e+307), point(-18751,-11976), point(28421,-4045.4229)), linestring( point(-25767,7489), point( 3849.6904,5778), point( -973.1914,-24822), point(21071,-26669)))),(multipoint( point(-8248,16423), point(9441,28966), point(1.052256e+308,-10086), point(-13329,347), point(8.629506e+307,12792), point(-26368,-24418), point(-13717,-18384), point(8191,16816))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:353
insert ignore into `test`.`t`(`a`) values (geometrycollection( geometrycollection( point(13287,-20682),geometrycollection( multipoint( point(-11149,-4806), point(1.089874e+308,-24136), point(5.589241e+307,-19407), point( 4560.4121,-25951), point(-1099511627775,-9345.7031), point(3430,-27073), point(5773,2199023255551), point(6664,-16091), point(6340,11860), point(3260,-23098))),point(-8720.4473,10068)),polygon( linestring( point(-32693,-1435), point(27165,22172), point(15801,14377)), linestring( point(20413,-4249.6289), point(1073741820,-309), point(1.644526e+308,-21236)), linestring( point(-23528,5890), point(24230,-5850), point(-4896,15703))),multipoint( point(6760,-25860), point(67108862,32196), point(2264,-8346), point(27857,4398046511101), point(4398046511108,25056), point(1592,15201), point(1.842929e+307,21238)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:356
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-12896,1.136431e+308), point(1.126660e+308,-2596), point(-19172,-18427)), linestring( point(4.801125e+307,20013), point(-28518,17592186044414), point(-21614,21029)), linestring( point(-969,-12702), point(21596,-13418), point(-1622,2247), point(17102,2610)), linestring( point( 9677.5430,131073), point(-262141,32598), point(-6282, 2294.0928), point(1099511627776,7842))), polygon( linestring( point(-5425.5181,-1288), point(-21889,-25579), point(-7074,14415)), linestring( point(-24745,31973), point(5222,5.893571e+306), point(-5639,-25728), point(29735,-8512)), linestring( point(-26328,16756), point(-20177,-20162), point(-8217,-3527)), linestring( point(-20514,30921), point(12056,-30403), point(10349,-29316))), polygon( linestring( point(288230376151711747,-7835), point(524289,-23809), point(1.819342e+307,798)), linestring( point(-3246.8423,36028797018963968), point(8796093022211,-7044), point(7554,-17778), point(26003,-31680)), linestring( point(-11552,5839), point(12312,-17165), point(141,18987)), linestring( point(-5013,-19784), point(-10561,-7393.0298), point(17476,11047), point(-29461,-24251))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:357
insert into `test`.`t`(`a`) values (multipoint( point(3787,6472), point(8.805981e+307,-12090), point(32756,21515), point(-22841,27794), point(19627,268435456), point(30515,131076), point(26923,30326), point(-390,-8965), point(131074,1887))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:359
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-29243,581), point(1.396590e+308,13535), point(14622,-5855), point(13016,1.442023e+308)), linestring( point(1.300008e+308,8192), point(6.935118e+307,1.530740e+308), point(-12829,21260), point(6979,-11190)), linestring( point(1.422348e+308,24849), point( 8771.4941,10920), point(4.293202e+307,-15550))), polygon( linestring( point(31879,-31903), point(22653,1.508544e+308), point(4380,-31039)), linestring( point(1.074171e+308,-25960), point(-32732,26822), point(-2740,-30757), point(6022,16561)), linestring( point(-4617,36028797018963972), point(262145,-68719476737), point(29373,-19470)), linestring( point(-19065,13087), point(1073741824,15632), point(6294,-29968), point(-17855,25383))), polygon( linestring( point(4.801541e+307,16244), point(5.719961e+307,21098), point(16384,4.869525e+307)), linestring( point(-27802,19707), point(-32279,28557), point(29447,-6359.9521), point(-20666,-2769)), linestring( point(11152,-20181), point(-4258,31771), point(-28407,-1185), point(2671,-10034)), linestring( point(-14042,-20002), point(22510,22917), point(-24202,-3050))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:361
insert into `test`.`t`(`a`) values (multipoint( point(28741,-12016), point(-25624,-30164), point(4043,22809), point(18174,-4778), point(4965,-21595), point(-17922,-30125), point(9279,-579), point(-25016,7672))),(multipolygon( polygon( linestring( point(-13327,1152921504606846978), point(-31189,14575), point(-10367,-22748)), linestring( point(1.697308e+308,-12023), point(-23947,-3936.5752), point(6064,18543), point(29189,6245)), linestring( point(1138,-25353), point(-5825,8796093022208), point(1453,-9280)), linestring( point(-1843,20095), point(1550,11700), point(1.354482e+308,14938))), polygon( linestring( point(-16385,562949953421311), point(-19484,27808), point(6568, -127.7178), point(-7662,-14400)), linestring( point(3.649217e+307,28675), point(-18571,17766), point(-6544,1.322353e+308)), linestring( point(-24473,-29760), point(19280,-23317), point(-5559,-14356), point(-27448,18647))), polygon( linestring( point(-4779.0752,8.844080e+307), point(-14167,7094), point(15022,20213), point(21968,10651)), linestring( point(16852,-245), point(2097154,-6553), point(16707,-6917)), linestring( point(30925,3527), point(26685,329), point(-2206,-13107), point(-28459,26020)), linestring( point(-21781,-12704), point(28721,549755813889), point(-23334,-3667), point(26542,-21740))), polygon( linestring( point(31856,6.042901e+307), point(-27999,-29843), point(-5153,18309), point(-12979,1.718934e+308)), linestring( point(416,-27482), point(5976,30498), point(3.629160e+307,-14757)), linestring( point(3004,8106), point(11631,-1360), point(30458,-17664), point(562949953421308,-12560))))),(linestring( point(20488,1.662493e+308), point(20763,3319), point(14201,-20430), point(22105,22678), point(14806,24945), point(-8969,3962), point(28,-29840), point(18773,-4597.2666), point(21494,-21573))),(point(31344,30634)),(multilinestring( linestring( point(-1865,-12002), point(13577, 1214.5566)), linestring( point(-31088,-30971), point(10569,-30842), point(-13263,-14232), point(-3412,13385), point(-19294,16381), point(67108868,-7009), point(26266,-27219), point(19133,7.751802e+307), point(-2393,-21978), point(-14990,-13643)), linestring( point(4386,12384), point(-10274,12957), point(1352,-12299), point(19883,-1899), point(144115188075855870,1.198221e+308), point(27816,-27128), point(-19190,-23533), point(25444,65534), point(-15390,17627)))),(polygon( linestring( point(-22343,-5), point(3.001431e+307,4391), point(2137,-12021)), linestring( point(25532,-32487), point(-4491.9067,28427), point(14528,142)), linestring( point(26416,1.499971e+308), point(-25019,31853), point(-4701,15514)))),(multipoint( point(1152921504606846977,-8365), point(9686,12426), point(30996,-26336), point(-20673,22177), point(7.187039e+307,-1937), point(2294,1.213278e+308), point(14029,-7376), point(-13071,15800))),(multipoint( point(15134,-21991), point(-7945,28913), point(30396,3337), point(-4175.1167,29110))),(multipolygon( polygon( linestring( point(244,-17092), point(8796093022205,-3244.5073), point(-14065,-17888)), linestring( point(24310,4.243473e+307), point(-15302,16502), point(24116,-30308), point(6.771341e+306,-17150)), linestring( point(-7616,576460752303423492), point(-11394,-27602), point(12372,-28532)), linestring( point(-7771,31834), point(-576460752303423489,-1582), point(-10160,472), point(20962,16876))), polygon( linestring( point(-13901,-27030), point(-318,-17469), point(-23628,16324)), linestring( point(-3455,-19681), point(-1196.7422,31184), point(-22894,17901), point(7845,24669)), linestring( point(-4586,7435), point(-10177,-22075), point(20552,7324), point(-25695,5974))))),(multipoint( point(-14577,1.420341e+308), point(-2305843009213693955, 9004.8672), point(-26128,8013), point(14761,30281), point(8,-27569), point(2.733759e+307,-2913))),(linestring( point(-26091,10578), point(-7553.2861,21012), point(-1255,1.554315e+308), point(-25106,11793))),(polygon( linestring( point(-4631,27173), point(1.030957e+308,-15173), point(22110,-6954), point(-1081.7764,32167)), linestring( point(31356,-2040), point(6091, 6991.6777), point(24202,31267)), linestring( point(258,17179869186), point(14144,-1605), point(-29841,-9786), point(17282,-29583)), linestring( point(8.250443e+307,27570), point(4398046511108,-5497), point(-25440,64), point(2,10479)))),(multipoint( point(131068,-32090), point(-7161,-16915), point(1.614764e+308,29763), point(28664,-12682), point(21503,-23468), point(28528,137438953473), point(17672,20369))),(linestring( point(15183,-24798), point(-22824,-30299), point(-9595,-1781), point(-28131,-30068), point(7094,-8782))),(multilinestring( linestring( point(1.289523e+308,-30239), point(5465,-2270.9775), point(28939,23847), point(20983,2374), point(9798,-19958), point(1.895717e+306,18014398509481980), point(-2455,28532)), linestring( point(-5552,29163)), linestring( point(6177,886), point(4294967293,-16472), point(1960,3.262856e+307), point(-13389,-2366), point(-33554431,-7962), point(-6241,9.460625e+307), point(-19478,6.513166e+307), point(-32115,14577), point(29,4194305)), linestring( point(3395,6.505821e+307), point(23835,22782)))),(multipolygon( polygon( linestring( point(-28843,13061), point(-2928,-2848), point(30192,-28747), point(-17459,9.946078e+307)), linestring( point(14820,31509), point(5072,27146), point(-15747,-23241)), linestring( point(1.614973e+307,3), point(-20098,-1643), point(1.288321e+308,3159)), linestring( point(22091,-15814), point(-18319,-2076), point(13543,-22493), point(-1048573,13288))), polygon( linestring( point(-3329.8569,28096), point(-25432,19036), point(-9691,-15281), point(35184372088831,27570)), linestring( point(3555,29483), point(-24475,21039), point(-22555,131074)), linestring( point(6313,-8821), point(-15977,10151), point(-8265,5664), point(2,65538)), linestring( point(6928,32552), point(22703,14375), point(2420,-7774), point(4221,26816))))),(polygon( linestring( point(12078,32223), point(17592186044412,9.601460e+307), point(6855,-14903)), linestring( point(8188,-28407), point(5798,1.687660e+308), point(-12651,1.569275e+308), point(-9515,-1848)), linestring( point(-2916.9600,-28088), point(1.161623e+308,-31664), point(24135,18069), point(-19564,-12124)), linestring( point(-12914,20112), point(15304,-6494), point(8565,7.960632e+307)))),(polygon( linestring( point(17844, 1172.3164), point(27305,-28875), point(-633,1.408731e+308)), linestring( point(8496,8195), point(1.279723e+308,32756), point(21196,3.132991e+307)), linestring( point(28230,1073741825), point(4.440114e+307,-23819), point(5.014468e+307,5.854615e+307), point(-20226,11604)), linestring( point(27863,27827), point(-1555,-29885), point(16274,-10655)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:365
insert into `test`.`t`(`a`) values (multipoint( point(14580,1.512855e+307), point(-26350,-11991), point(131073,28289))),(linestring( point(3408,21394), point(10544,1.263192e+308), point(-677,12386), point(15059,-603), point(9683,30124), point(18291,17345), point(3068,2.622623e+307))),(polygon( linestring( point(-31784,-10103), point(131069,-27066), point(1.250095e+308,17315), point(-13070,-12040)), linestring( point(29070,21547), point(-29274,-17601), point(6304,27094)), linestring( point(-30014,6386), point(7950,24313), point(18863,-6706)))),(multipoint( point(9.944414e+307,7.471375e+307), point(-5181,5602))),(linestring( point(-20207,-17785), point(-2294,21287), point(-1649,18001), point(16570,-17714), point(-23430,-3189), point(20144,15589), point(11573,17397), point(24857,25389), point(494,-11988), point(-7063,-20982))),(multipoint( point(65533,-25521), point(-4194304,-8760), point(15390,-11045), point(32369,-27184), point(5585,9525), point(-16154,1.245859e+307), point( 7402.5586,-3950), point(18014398509481983,-28938), point(-7783,-16096), point(9223372036854775807,1.186499e+308))),(polygon( linestring( point(5.234701e+307, 4681.2080), point(-13354,11586), point(-3054,-21964)), linestring( point(-3498,-30531), point(-22651,-6146), point( 3049.5615,25292), point(11203,-21348)), linestring( point(-3459,4171), point(-3961,26820), point(9007199254740988,21710), point( 7576.9043,-5646)))),(geometrycollection( polygon( linestring( point(-9976,-27532), point(-2805.3955,17132), point(-7866,-22943)), linestring( point(-3397,16138), point(-2251799813685248,-4071), point(-4220.5000,-13365), point(31156,-14270)), linestring( point(-12325,-9682), point(14434,-21585), point(32590,549755813890), point(26220,3.107007e+306))))),(multipoint( point(21394,20830), point(20854,17434), point(-7033,70368744177661), point(18353,-6961), point(20933,17687), point(30820,14410), point(-27228,4827), point(-24474,6.264708e+307), point(-27426,-9376))),(multipoint( point(4493,12873), point(-25511,-20066), point(-8139,24238), point(-12315,9.856727e+307), point(-8308,-3193), point(24341,-70368744177665), point(30313,16756), point(-1560,-17709), point(10699,26043))),(multilinestring( linestring( point(-3579,-14824), point(-16302,8696), point(-19386,-19901), point(-4900,-5430)), linestring( point(9.896312e+307, 1708.4141), point(3232,22686), point(1.564873e+308,27811), point(11021,-857), point(32199,18835), point(1.696961e+308,2428), point(20325,-21250), point(-5313,28663), point(72057594037927935,-5469.5078)), linestring( point(19,13840), point(536870914,-12810)), linestring( point( 2402.2539,3217), point(2025,29102), point(1.746769e+308,-11306), point(31291,10058), point(32578,13075)))),(multipoint( point(23736,7645), point(-30458,-4526), point(11911,28655), point(-20576,-3604), point(-4754,-22739), point(10598,-13986), point(16877,-32770), point(-281474976710660,4.828982e+307), point(-6749,-2752))),(multilinestring( linestring( point(-23848,-19233), point(1.869800e+306,11014), point(14414,-8025), point(-26079,27156), point(25328,-10058), point(-24835,-12106)), linestring( point(2628,-32653), point(19419,1.699611e+308), point(10801,-18938), point(28912,11277), point(72057594037927940,1183)))),(geometrycollection( multipolygon( polygon( linestring( point(-7255,22939), point(-30414,-25292), point(6087,17343)), linestring( point(6693,-19710), point(-32751,15624), point(24284,6558), point(-20934,1.412649e+308)), linestring( point(1.190063e+308,1.744443e+308), point(1.273715e+308,-2038), point(1.182985e+308,-21129), point(-9295, 882.6250))), polygon( linestring( point(22277,-14682), point(30009,-2199023255552), point(-5299,-32009), point(1.711753e+308,28920)), linestring( point(-25181,-28476), point(8993,-8432), point(28916,4.083338e+307), point(15771,31899)), linestring( point(-14048,-11932), point(67,7.173994e+307), point(-6552,1.247055e+308), point(1.717270e+308,-29534)), linestring( point(-5899,-22763), point(2251799813685249,2.103566e+307), point(22395,-240))), polygon( linestring( point(16536,-21946), point(21497,-28343), point(31111,16434), point(30,15480)), linestring( point(-6075,1.287757e+308), point(14491, 8906.9707), point(-29907,-15775), point(13924,30453)), linestring( point(-4136.4863,27827), point(-10081,6925), point(-17263,-21283)))),polygon( linestring( point(-21610,17140), point(-17145,411), point(-30836,1.725729e+308)), linestring( point(3970,5620), point(20108,-17309), point(1602,4267), point(2.131579e+307,-21866)), linestring( point(1.489345e+308,6964), point(25192,6.474542e+307), point( 5133.4541,-5316.4609)), linestring( point(15506,16704), point(1.459212e+308,-23197), point(21448,-16252), point(-3284,-16895))))),(multipoint( point(-21068,-10577), point(-2049.6836,5671), point(-26838,134217728), point(-5012,-25954), point(-25880,72057594037927937), point(508,1.224865e+308), point(1.224952e+308,-18760), point(1978,5484), point( 65.3701,9.197146e+306))),(multipoint( point(-22131,2199023255551), point(14203,29934), point(4194305,-20291), point(15697,1134), point(8388609,11716), point(3.551440e+307,24751))),(multipolygon( polygon( linestring( point(-228,1.340906e+308), point(20235,65535), point(7.580771e+307,1152921504606846979)), linestring( point(-14638,20292), point(16386,10747), point(281474976710659,12828), point(5372,-27565)), linestring( point(4611686018427387903,24243), point(20582,-18539), point(-16749,288230376151711747), point(-29651,24479)), linestring( point(14923,29180), point(18688,-6528), point(1.254124e+308,19590), point(4578,-8686))), polygon( linestring( point(-26962,24637), point(-16851,515), point(-14984,1994)), linestring( point(900,1.241914e+307), point(23216,1.076013e+308), point(15528,1.123828e+308)), linestring( point(8589934596,1.647253e+307), point(-24826,27280), point(9.955551e+307,22084)), linestring( point(19147,-24330), point(-1205,-8751), point(-12337,24154))))),(polygon( linestring( point(65537,18681), point(30622,-11241), point(15583,-2771)), linestring( point(-17142,23796), point(3.926246e+307,-2438.7319), point(8345,5730)), linestring( point(1.635831e+308,5.630435e+307), point(-32768,-31913), point(-7528.8564,65533)))),(multipoint( point(70368744177660,1.798925e+307), point(27194,14231), point(21136,-7541), point(2338,-28498), point(6319,-8041))),(polygon( linestring( point(2863,-27964), point(32006,1.452386e+308), point(3906,-1587), point(-18572,3708)), linestring( point( 5017.9756,6.906577e+307), point( 7701.3262,-6490), point(8379, 8075.9082), point(-229,-11534)), linestring( point(14573,-2782), point(12081,8589934592), point(-8786.6777,-30842), point(16582,6.417318e+307)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:367
insert ignore into `test`.`t`(`a`) values (geometrycollection( geometrycollection( multipolygon( polygon( linestring( point(-13678,17179869185), point(8508,-27933), point(-25246,-16380)), linestring( point(25698,5.248700e+307), point(20037,19062), point(67108864,23448)), linestring( point(2673,-31511), point(-30241,12152), point(19253,-4288), point(-12576,29614)), linestring( point(1.034349e+308,7.671508e+306), point(-5389,-29878), point(5.115153e+307,1.052105e+308), point(-24027,-31722))), polygon( linestring( point(-19592,30564), point(-29615,2.747821e+307), point(925,3668)), linestring( point(-4398046511107,-18730), point(28689,-16893), point(536870908,-31179)), linestring( point(-24374,-11906), point(20795,9208), point(-9184,-20315)), linestring( point(7357,-21941), point(8.633743e+307, 5327.3672), point(1.171535e+308,17179869187), point(4348, -155.2373))))),geometrycollection( linestring( point(17895,4088), point(-14818,25614), point(-21047,-30174), point(-4353,-1593), point(21588,-8561), point(14746,-18335), point(-30430,256), point(-3471,-7299))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:370
insert into `test`.`t`(`a`) values (polygon( linestring( point(1.082794e+308,16429), point(4398046511100,1.531436e+308), point(10279,28445)), linestring( point(21035,-11669), point(-5877,8388609), point(5119,2046), point(10584,2778)), linestring( point(24302,-8895), point( 4108.9033,10847), point(-31941,-31550)), linestring( point(3356,-20263), point(61,24972), point(34,-4756)))),(linestring( point(-25922,-17897), point(23608,3446), point(125,68719476735), point(5.806059e+306,-4284), point(-17859,-27734), point(22180,8.814265e+307), point(4.843059e+307,-7910))),(linestring( point(4160,-11040), point(7.136498e+307,29072))),(multilinestring( linestring( point(30017,-11400)), linestring( point(30156,-16569), point(-16551,16221), point(2.464674e+307,-27824), point(-4766,-26950), point(-30475,1.003949e+308), point(29460,-1743)))),(multipoint( point(10031,7871), point(-6183,-6159), point(-15002, 8566.4902))),(geometrycollection( linestring( point(30617,17873), point(21645,2), point(941,-10309), point(22023,-28587), point(6373,-24052), point(10080,23646), point(22218,20459), point(-27861,-18697), point(32679,-20621)))),(polygon( linestring( point(14070,-253), point(-28814,-1840), point(16531,-5997)), linestring( point(-16123,31747), point(-30653,-24636), point(-11615,-8363), point(-425,-5111)), linestring( point(22554,16327), point(1.370955e+308,19786), point(-1481,-7233), point(-11246,5.318289e+307)), linestring( point(27016,8084), point(17573,-2052), point(18613,6.857181e+307)))),(geometrycollection( multilinestring( linestring( point(-22640,-13393), point(14172,32756), point(274877906947,-11439), point(28767,-709), point(-28165,10322), point(7901,1.175806e+308), point(1.505197e+308,-18666), point(-14559,28817), point(-7558,17607)), linestring( point(-4215.7075,-5770.9800))),multipolygon( polygon( linestring( point(21079,-31135), point(2226,-27779), point(-27182,144), point(-17243,17982)), linestring( point(134217729,20355), point(-17856,-12862), point(-7118,6187), point(-5828,-8381)), linestring( point(25550,5172), point(5.991406e+307,11883), point(-5126,1.380389e+308))), polygon( linestring( point(68719476737,-12476), point(2199023255551,1290), point(-22387,-14513), point(26929,13337)), linestring( point(4.155452e+305,-1073741820), point( 5641.7363,-23265), point(19449,8.873613e+307)), linestring( point(1.744609e+308,1.422730e+308), point(-9029.0889,29531), point(6.942245e+307,20548), point(22262,1.258418e+308))), polygon( linestring( point(-28648,-15247), point(12103,1.062862e+308), point(4291,536870914)), linestring( point(1.094807e+308,-13283), point(-1882.1162,562949953421311), point(-30493,13853)), linestring( point(-18893,18377), point(-1417,24651), point(-21233,5351))), polygon( linestring( point(-11720, 8612.2129), point(-25484, 744.2832), point(-20606,3.813145e+307), point(-27476,-22271)), linestring( point(15919,-10925), point(20373,29666), point(1021,1.466135e+308), point(20863,-25960)), linestring( point(144115188075855871,2202), point(-8258,30258), point(-22463,17492)), linestring( point(-5373.3613, 5531.8623), point(6564,14300), point(16960,5313), point(8882,-8040)))),point(15123,-19103))),(linestring( point(1.019586e+308,29867), point(-31223,-15945), point(13198,15562), point(-30032,-1099511627776), point(-1286,16123))),(multipoint( point(22035, 461.4307), point(27648,-11861), point(-16638,-20067), point(1.041945e+307,-15809), point(-424,21612), point(13438, 7690.4180))),(geometrycollection( polygon( linestring( point(-15918,-32710), point(-9351,28103), point(4008,19700)), linestring( point(-6211,-18697), point(-3930,1.304679e+308), point(1802,6.852891e+306), point(4398046511101,2621)), linestring( point(-8563,16657), point(15351,28524), point(-20812,9127)), linestring( point(25883,15176), point(13825,32295), point(1073741822,-2559.4116), point(-24601,1.265710e+308))))),(linestring( point(21523,8.450102e+307), point(-4320,-27877), point(21596,-5084), point(1.083136e+307,-7619), point(-14192,1.360608e+307), point(1.383688e+308,31353))),(multipoint( point(1.061801e+308,5994), point(29995,-5209))),(point(-15285,26763)),(multipoint( point(6.842956e+307,-32741), point(15366,-27721), point(4.062123e+307,15412), point(-3763,-28186), point(-1607,9.263664e+307), point(8828,-22565), point(6.994436e+307,-18783), point( 4675.8848,-7651), point(2925, -96.3271))),(multipoint( point(68,14511), point(23128,17036), point(2405,262143), point(8099,-32360), point(2491,-30296), point(25318,17247), point(2098,13393), point(26444,29693), point(7.144768e+307,-6709))),(geometrycollection( multipolygon( polygon( linestring( point(28913,2.618948e+307), point(-3738.5942,4194305), point(-10937,-31028), point(-1694, -623.9180)), linestring( point(11480,2.168619e+307), point(-6939,21902), point(-6148,6915)), linestring( point(30843,-5458), point(-6972,31493), point(-18787,7.053583e+307)), linestring( point(32148,-29107), point(32439,-26244), point(-20665,-9430), point(13648,-25909))), polygon( linestring( point(-7274, 373.2207), point(-7755,-25889), point(16777213,-2873)), linestring( point(-19429,32769), point(1.709149e+307,5694), point(-14993,32108)), linestring( point(-573,19012), point(7.920552e+306,3744), point(20638,-24625))), polygon( linestring( point(-824,5407), point(-2621.6641,30924), point(-2207,20084), point(30804,7694)), linestring( point(-2561,-11557), point(6570,-15153), point(1.107687e+308,-23369), point(29270,16160)), linestring( point(5.629663e+306,9007199254740995), point(-8931,4543), point(-21149,-5286), point(31515,18181)))))),(geometrycollection( multilinestring( linestring( point(-1210.3359,1.544466e+308)), linestring( point(-2402.3418, 5753.8936), point(10581,8107), point(14843,7402)), linestring( point(-24990,-4501), point(-23300,23577), point(24166,-61), point(-14528,2243))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:371
insert into `test`.`t`(`a`) values (linestring( point(24270, 6867.3105), point(3653,-1876), point(9102,-17976), point(274877906947,-1359), point(-10785,2389), point(11888,-1871))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:374
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(16411,36028797018963967), point(9550,3.969780e+307), point(28294,-31763), point(31122, 938.1992)), linestring( point(22293,-2060), point(-20616,13405), point(-20833,20060)), linestring( point(-31470,20749), point(14061,1.098602e+308), point(-13968,8430), point(5307,-3966), point(-21345,24067), point(-3761.5430,11852), point(21644,-7773), point(17592186044413,2085), point(1.559639e+308,-2863), point(-25925,24400)), linestring( point(959,-8110), point(1.663868e+308,6969)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:376
insert into `test`.`t`(`a`) values (polygon( linestring( point(30045,6756), point(1152921504606846972,26911), point(24553,-3323), point(-25632,6190)), linestring( point(18110,6347), point(140737488355324,1455), point(18312,5627), point(2130,4787)), linestring( point(10595,-549755813892), point(-24172,2305843009213693956), point(-27557,-25644)))),(polygon( linestring( point(25790,-29831), point(1343,-10384), point(-18821,3.795961e+307), point(7.795184e+306,17654)), linestring( point(5.300882e+306,29990), point(67108863,8196), point(12631,-14583)), linestring( point(13463,508), point(65538,-5751.7573), point(13499,-7395.7891), point(32459,-29870)))),(polygon( linestring( point(-9643,17119), point(-25758,2147483645), point(2.596995e+307,-17402)), linestring( point(28681,-27949), point(-9469,-32568), point(1073741822,-22784), point(15042,-12040)), linestring( point(262144,998), point(30626,-23397), point(18890,12658)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:377
select a from t where a =16383  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:379
insert into `test`.`t`(`a`) values (multilinestring( linestring( point( 6190.4023,6.976142e+307), point(1021,-30438), point(-32675,18329), point(-27766,-29780)), linestring( point(9561,24122), point(24078,-7052), point(-7376.2651,4570), point(6881,22603), point(-26162,-16769)), linestring( point(-23495,-2371), point(1042,28944), point(13291,5980), point(-13020,-744), point(-20415,-4499), point(-513,26374), point(2.835032e+307,9007199254740989), point(70368744177661,27994), point(-15104,8977), point(2229,4626)), linestring( point(8589934593,8590), point(9.110245e+307,1152921504606846980), point(-8705,-16989), point(16398,-18299), point(20779,12520), point(8.085610e+307,32736), point(27395,7691)))),(linestring( point(10253,-9119), point(-32353,72057594037927936), point(25955,-8777), point(13775,-5282), point(1.360284e+308,15844), point(18014398509481985,4214))),(linestring( point(20413,3489), point(2199023255551,-7812), point(27722,204), point(8012,32514), point(29172,16322), point(-27528,1.113416e+308))),(multipolygon( polygon( linestring( point(-3804,7022), point(-12670,12244), point(-632,1.379271e+308)), linestring( point(20408,260), point(1922,-12364), point(6.128378e+307,-21679), point(-15571,-20714)), linestring( point(5925,-67108866), point(17725,-24124), point(-6579,1913)), linestring( point(1448,-1099511627779), point(-29730,7412), point(-30505,-214))), polygon( linestring( point(533,-5425), point(-17973,-28013), point(562949953421314,30205), point(13876,1.418140e+308)), linestring( point(1.556414e+308,1.945484e+307), point(4.746082e+307,-1102.5391), point(-8754,-19339)), linestring( point(17906,7944), point(35184372088834,25103), point(-27815,5664))), polygon( linestring( point(14346,-8092), point( 7243.2422, 2767.4795), point(29277,-1222)), linestring( point(4448,-8161), point(25972,-28288), point(-26754,5007)), linestring( point(1420,25034), point(2794,-4492), point(-17641,11501), point(-14746,-2118)), linestring( point(20462,-18183), point(-7883,30536), point(-8615,20040))))),(multilinestring( linestring( point(-7299,1915), point(-21251,-22577)), linestring( point(-7950,26838), point(-6980,10437)), linestring( point(-2569,23478), point(25126,12230), point(21277,-14466), point(-4899,26288), point(-32485,27467), point(-31598,1.379697e+308), point(21767,6.257287e+307), point(1.371430e+308,31878)), linestring( point(7.914988e+307,-12759), point(-29899,-29780), point(32227,21769), point(17874,-32291)))),(multipoint( point(-17793,-26272), point(510,-18396), point( 6376.4648,-25539), point(23993,5592), point(-17279,21274))),(multipolygon( polygon( linestring( point(17182,6902), point(20207,2.713522e+307), point(-21867,-6500)), linestring( point(-14710,13394), point(-11127,24520), point(9.824243e+307,-3727), point(11600,-26462)), linestring( point(1.009088e+308,-7798), point(-19653,1.112502e+308), point(3489,-21836), point(8193,31232)), linestring( point(30372,30661), point(28014,1.661569e+308), point(12080,-15744), point(4901,-6618))), polygon( linestring( point(-12443, 1063.4746), point(-16931, 888.1455), point(-29427,849)), linestring( point(1152921504606846978,-31435), point(-27182,-1816.2744), point(-11064,-24344), point(-28828,22407)), linestring( point(2.151718e+307,-19363), point( 9677.0566,144115188075855869), point(-28566,-68719476739)), linestring( point(-25687,1.086221e+308), point(18014398509481982,32521), point(-23274,-23196), point(9679,-6286))))),(polygon( linestring( point(-7171.7324,-6469), point(35,-2436), point(12804,5.256752e+306), point(19519,22135)), linestring( point(8958,-12195), point(131073,10772), point(28765,-4071)), linestring( point(5.614380e+307,26677), point(24128,17), point(6717,18952)))),(geometrycollection( multipoint( point(-30945,1.325452e+305), point(22636,-24260), point(5390,-16685), point(8780,29969)))),(geometrycollection( polygon( linestring( point(-479,20281), point(21380,536870915), point(8589934593,14742)), linestring( point(7.208195e+307,-23027), point(18720,1.426023e+308), point(24441,-7378.1377), point(19084,6771)), linestring( point(-11603,1125899906842627), point(5,-20882), point(25822,-6285), point(14426,-14972)), linestring( point(18963,-10667), point(30117,10311), point(20594,549755813889), point(13789,1.749297e+308))))),(geometrycollection( polygon( linestring( point(9007199254740996,2734), point(-26396,32308), point(20860,-1919)), linestring( point(19777,-18604), point(29,-4775), point(1.668244e+308,30060), point(4793,-21919)), linestring( point(-5373.9448,34359738372), point(5200,-8822), point(32444,-1232.0322)), linestring( point(6.545866e+307,-18120), point(-7500,4294967295), point(-26125,-26529), point(-288230376151711740,1048577))),geometrycollection( polygon( linestring( point(549755813890,-31207), point(32543,-909), point(14823, 5659.7227), point(16142,28178)), linestring( point(-6,10570), point(3.106955e+307,-7352), point(-28519,67108867)), linestring( point(11626,24841), point(68,4.106908e+307), point( 2028.7041,22010), point(28170,23649)), linestring( point(-20366,5520), point(13963,24330), point(27471,32120), point(-6846,13373)))),polygon( linestring( point(1.684404e+308,-274877906941), point(-17179869184,-1125899906842623), point(27228,4748), point(-12500,22479)), linestring( point(1619,-6076), point(1.136878e+308,-26838), point(-9811,15528)), linestring( point(29856,15477), point(3338,-24161), point(-2162,17542)), linestring( point(26449,-31290), point(-3723,-6256), point(13321,-30557), point(1893,-27756))))),(multipolygon( polygon( linestring( point(-7425,-2147483644), point(4194300,-22961), point(9223372036854775807,6129), point(35184372088836,32315)), linestring( point(-8589934589,9.259586e+307), point(-22133,-6334), point(19385,16006), point(1.611285e+308,16267)), linestring( point(-10895,-12592), point(-1544.1016,-15459), point(7259,-32243))), polygon( linestring( point(12627,-5573.1836), point(21381,-23850), point(9999,21451)), linestring( point(-30836,-12677), point(12665,7.416968e+307), point(9.469779e+307,11065)), linestring( point(524284,-10648), point(-24418,562949953421308), point(4158,25239)), linestring( point(20199,28104), point(-21865,8811), point(7520,-32119), point(24097,-23832))), polygon( linestring( point(3320,-14575), point(-13192,-13088), point(-29439,6.878942e+307)), linestring( point(22529,21679), point(31131,31005), point(18244,14769), point(27953,-4793)), linestring( point(-125, 279.9063), point(1.704492e+308, 9008.1758), point(144115188075855869,9.295622e+307), point(-3162,-5112))), polygon( linestring( point(-23899,22309), point(-1187,27489), point( 1163.7549,18014398509481986)), linestring( point(441,5807), point(1.472378e+308,3110), point(-23781,-32593)), linestring( point(-13880,-22247), point(515,-16840), point(-6359,-8552), point(32000,-8208)), linestring( point(-1567.5840,24774), point(-10635,7.589936e+307), point(7907,12738))))),(linestring( point(13031, 6955.4707), point(-1740,2070), point(-6685.4546,927), point(-15159,-3363), point(14610,-18916), point(-15398,-26089), point(22225,866), point( 4776.8232,2046), point(4398046511105,-9049))),(point(30343,-3321)),(multilinestring( linestring( point(-23797,-18172), point(32166,1.191058e+308), point(-10013,31337), point(1649,1.274666e+308), point(-24934,10), point(31851,-19615), point(24087,27170), point(-5264,2563)), linestring( point(-24799,-29531)), linestring( point(3.018509e+307,-131068), point(-3014,19630), point( 6766.6523,-17188), point(-2050,-18297), point(-24169,29360), point(9377,1.038495e+308), point(27251,-32132), point(24624,-20880), point(31053,13534)), linestring( point(-134217732,30627)))),(multipoint( point(12746,6601), point(-20193,-27754), point(-28997,-9334), point(1.448829e+308,-5388.8477))),(point(30384,-12239)),(linestring( point( 7639.0938,3674), point(-4047,1073741828), point(11852,26781), point( 308.4453,24203), point(-1352,-7573.5400))),(point(-10289,-22156)),(multilinestring( linestring( point(-7977,6889), point(8158,-21010), point(-30171,-17270), point(2.085167e+307,6.605154e+307), point(-27670,2424)), linestring( point(16383,21879), point(24418,-7197)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:380
insert into `test`.`t`(`a`) values (geometrycollection( linestring( point(-2291,-21627), point(-27235,-12516), point(29991,-19554), point(-2544,3647), point(7948,4.915647e+307), point(-30159,-18285), point(-5587.7954,15018)),multilinestring( linestring( point(3.155714e+307,2305843009213693954), point(1.621420e+308,-22472), point(-6414,6.663671e+307), point(-23714,1351), point(-24757,1527), point(4611686018427387908,6645), point(-5182.1934,4174)), linestring( point(2082,-35184372088828), point(-7802,-10664), point( 6856.8281,33554433), point(-8620.2891,-1340), point(7911,14239)), linestring( point(-32439,2.883013e+307), point(-9194,-23910), point(-25897,-32501), point(27231,-22276), point(15637,8.991848e+306))),geometrycollection( linestring( point(5.958832e+307,-24626), point(-23470,4294967297), point(72057594037927939,-15129), point(27521,3769), point(20931,19726), point(17179869185,-21167), point(14892,-15280), point(6644,3))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:383
insert into `test`.`t`(`a`) values (linestring( point(35184372088833,-28068))),(multipolygon( polygon( linestring( point(25453,47), point(9007199254740989,-6841), point(1983,-25373), point(29529,-17713)), linestring( point(131074,-19887), point(-31530,-25868), point(-6270.6660,-281474976710659), point(18622,32439)), linestring( point(-13887,-9821), point(1922,-6457), point(26087,31444)), linestring( point(24175,9924), point(-31578,-28993), point(131075,524291))), polygon( linestring( point(15849,-22490), point(-18411,27113), point(25327,31908)), linestring( point(26841,4096), point(30187,-8686), point(8.343243e+307,-24726), point(-7228,-29046)), linestring( point(1.311895e+308,-13649), point(6862,32407), point(24439,7.041131e+307), point(-23677,262145)), linestring( point(7716,29687), point(-1428.4551,-4194300), point(-24741,8135))), polygon( linestring( point(4503599627370493,2097150), point(255,576460752303423491), point(2097149,10629), point(-12577,29200)), linestring( point(-5804.4678,32352), point(-2653,20614), point(-8419,-29142), point(1.319501e+308,-30148)), linestring( point(-3185,29201), point(-6854,-4503599627370494), point(29032,-24985), point(-26739,-10113))), polygon( linestring( point(24383,-26004), point(2730,657), point(-419,-20282), point(21061,16188)), linestring( point(-4223,2.592649e+307), point(-30887,2124), point(-19458,-9725), point(-19894,-18800)), linestring( point(14353, 5820.1875), point(2087,5500), point(-25042,2458), point(-20919,-24905))))),(point(-12400,-7053)),(multilinestring( linestring( point(731,-9278), point(14214,-23590), point(-17786,-23262)), linestring( point(-1048574,32103), point(18491,-26206), point(1.794701e+308,1073741820), point(19047,-4680), point(536870915,33554435), point(14822,-4097), point(5186,-31418), point(32589,15609)))),(multilinestring( linestring( point(26709,18187), point(-4759,-28505), point(-7023,-8694), point(-6481,-7786)), linestring( point(6585,16280), point(-4093,-68), point(17278,4.273329e+307), point(5.043006e+307,-11916), point(-31103,-7396), point(17592186044413,2901), point(-14053,1.677653e+308)), linestring( point(20960,-13709), point(4278,-25301), point(-32178,1516)))),(geometrycollection( multipolygon( polygon( linestring( point(14444,-10462), point(-2639,-2265.0674), point(31508,15226), point(-28070,-70368744177665)), linestring( point(-796,8632), point(6.808136e+307,2305843009213693948), point( -439.1318,1.157611e+308)), linestring( point(-8796093022211,-23971), point(1373,28203), point(524288,5474))), polygon( linestring( point(12918,21214), point(5641,24934), point(16777216,-23036), point(29525,31817)), linestring( point(-11862,28703), point(-10570,-14772), point(-5653,-3684), point(17179869180,-21283)), linestring( point(-8831,7296), point(-25313,-25358), point(15792,31970), point(-20250,-22571)), linestring( point(7.017777e+307,-16802), point(-13518,1.686722e+308), point(16452,599), point(14889,-20500))), polygon( linestring( point(2.746469e+307,-6016), point(-6057,-28582), point(30578,9.500348e+307), point(-13566,-25715)), linestring( point(20644,25121), point(10506,1152921504606846980), point(21726,-4158), point(-7679,-28533)), linestring( point(29616,21373), point(26459,30975), point(1.226628e+308,25799)), linestring( point(-15468,-28202), point(5.089872e+307,4205), point(-1740,10065), point(-25878,20904))), polygon( linestring( point(-18093,15103), point(2251799813685252,4294967293), point(-10546,-8489.4688)), linestring( point(2759,1099511627779), point(4164,31786), point(-2545,-3468)), linestring( point(-17259,-16299), point(-12790,16843), point(14610,-20869), point(1.394416e+308,30607)))),polygon( linestring( point(5013, 9646.9492), point(-5963,-19607), point(65533,17811), point(-30198,22804)), linestring( point(-8796093022209,12661), point(5.513951e+307,2162), point(-12955,-23263), point(-6400,-4508)), linestring( point(22427,17592186044413), point(1.628862e+308,18038), point(-3204,-31864), point(2.234458e+307,1.723607e+308)), linestring( point( 9584.3809,28260), point(-4611686018427387902,11913), point(27883,-1073741822))))),(geometrycollection( geometrycollection( multipolygon( polygon( linestring( point(-2582,-14550), point(-13189,-14116), point(-9661.2725,28353), point(4221,36028797018963964)), linestring( point(-1068,26710), point(-3145.6899,18888), point(-21396,14518), point(29543,23919)), linestring( point(-4535.6743,-14405), point(-22896,-16475), point(-8338,-25190), point(-20656,-3386))), polygon( linestring( point(16777218,13062), point(-29210,-4714), point(4205,-26913), point(7136,-8987)), linestring( point(-28305,-8617), point(-1152921504606846974,-29181), point(1.362948e+308,-31204)), linestring( point(8796093022209,-2701.2720), point(-18276,1.651769e+308), point(-24699,7544)), linestring( point(19244,-27843), point(-26638,-15405), point(8388606,-11368))))),geometrycollection( multipoint( point(-7847,1.346920e+308), point(-26339, 4094.2373), point(4054, 1534.9473), point(5721,9.367256e+307), point(-332,3222)),point(-13827,-6497),linestring( point(-8192,281474976710652), point(-12737,-31001), point(-28025,-6169.6045), point(-25507,1.279648e+307), point(-4489,1.115912e+308), point(14713,-3546), point(29758,32), point(-4563,-7389), point(-4550,24646), point(21609,31355))),multipolygon( polygon( linestring( point(1.362852e+308,1.014886e+308), point(-10039,5.782350e+307), point(-18873,-2334), point(-31688,7842)), linestring( point(28187,25207), point(-14169,9362), point( 8478.6797,6893)), linestring( point(-31793,12478), point(-3084,4614), point(61,127), point( 6057.2783,-6417))), polygon( linestring( point(34359738369,-21290), point(-16569,-11977), point(31944,-259)), linestring( point(26755,-15130), point(-18195,-6577.6411), point(-6424,-20777), point(26911,29657)), linestring( point( 713.8281,6.291730e+307), point(-8190, -135.9785), point(-7023.7324,22036)), linestring( point(-15963,19940), point(-929,14361), point(9007199254740990,-17463))), polygon( linestring( point(-3527,-289), point(-16816,2763), point( 3348.1201,-20512)), linestring( point(-6953,-20190), point(-4751,-3976), point( 9342.0215,-14224)), linestring( point(-16149,576460752303423491), point(26977,-21342), point(19018,-12596))), polygon( linestring( point(-30088,-1175), point(-25647,34359738371), point(5670,17045)), linestring( point(1.876058e+307,7180), point(-27121,-15036), point(31056,-24916), point(31307,1.176385e+307)), linestring( point(-32283,4833), point(-12667,16163), point(-30414,26095), point(-288230376151711744,72057594037927937)), linestring( point(13884,-6153), point(11598,29492), point(9291,18638), point(4.413956e+307,12937)))))),(multipolygon( polygon( linestring( point(-17713,-13613), point(-6455,-5741), point(14387,32545), point(-262142,-17882)), linestring( point(1048575, 2104.7021), point(1.759541e+308,23270), point(22901,2051)), linestring( point(17064,27780), point(-20361,-8669), point(-27724,-31495), point(1.637895e+308,1473)), linestring( point(-524292,-23109), point(2305843009213693955,-31734), point(19696,-25330), point(-15236,-16598))), polygon( linestring( point(-1497,-1126.3369), point(10097,13), point(27422,5.433534e+307), point(4194303,262144)), linestring( point(12469,-70368744177663), point(-32156,1732), point(-31077,-24838)), linestring( point(2916,20), point(-8948,16571), point(-28860,27926))))),(multipoint( point(9216,1604), point(6078,22510), point(26659,-17179869185), point(31996,1.283192e+308), point(6.409501e+307,-20621), point(17850,13730), point(9611,-9437), point(1.506126e+308,4.280758e+307), point(-27865, 2551.9727), point(-27327,-26735))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:385
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-7447,2361), point(-24939,15260), point(28892,4667)), linestring( point(32615,-23250), point(-36028797018963969,-22230), point(16390,-26822), point(-24320,-21087)), linestring( point(29181,134217726), point(1.097852e+308,-23646), point(6.761936e+307,1.525611e+308)), linestring( point(-30995,31093), point(4398046511101,23381), point( 3814.6982,-28068))), polygon( linestring( point(-19209,1.396221e+308), point(-17408,-9696), point(28910, 4833.7773)), linestring( point(6560,64), point(14686,12063), point(29060,31243)), linestring( point(20847,26205), point(-24846,-10), point(21934,-16994), point(-14004,27249))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:386
insert ignore into `test`.`t`(`a`) values (point(-1173,35184372088836)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:389
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(24329,-9706), point(65,-8075.1807), point(-2856,1125899906842621), point(26489,24965), point(-20547, 2035.0166)), linestring( point(-11206,-25044), point(9.855681e+307,9.027583e+306), point(-3919,-19441)), linestring( point(25101,70368744177661), point(1.554470e+308,-15852), point(-30855,17309), point(9519,1.248701e+308), point(-7938,2097154), point(9.544868e+306,28210), point(4.070182e+307,6.477674e+307)), linestring( point(-22177,30012)))),(polygon( linestring( point(3052,1.577311e+308), point(-262148,252), point( 6051.8369,-21343), point(29500,25825)), linestring( point(5.922170e+307,33554429), point(6424,0), point(281474976710653,14261), point(-10348,-1125899906842620)), linestring( point(-18616,31334), point(28831,12112), point(2.329508e+307,-21912)))),(polygon( linestring( point(-2243,2260), point(-3324,8187), point(20645,-27034), point(-7085,60)), linestring( point(31816,134217729), point(28838,-549755813889), point(4834,21417), point(6.769292e+307,-2598)), linestring( point(1.679194e+308,8298), point(1869,-2899), point(288230376151711741,-1867), point(20945,3.669555e+307)))),(geometrycollection( multilinestring( linestring( point(-7948,5362), point(-20307,-14955), point(-18752,3847), point(1125899906842627,-22898), point(3978,2), point(-18534,31459), point(9,-15246)), linestring( point(9248,23782), point(288230376151711744,-27532), point(35184372088832,-9036), point(-5424.7183,-4541))))),(point(-9144,32593)),(polygon( linestring( point(-26172,-24252), point(19038,17790), point(4294967297,8195)), linestring( point(-5044,-32694), point(252,9.988649e+307), point(-30703,-7332), point(26681,4605)), linestring( point(3.039554e+307,30553), point(-1269,-7595), point(-19871,-536870915), point(5935,-792)))),(polygon( linestring( point(-3802,-25237), point(-4171.6162,-25518), point(4085,-30174)), linestring( point(-9115,-26214), point(-7697.5898,28), point( 2326.2217,-21677)), linestring( point(-21165,-2052), point(32009,-7377), point(10673,30706), point( 3698.5371,-1099511627779)))),(multilinestring( linestring( point(1152921504606846978,253), point(12660,-4679.0264), point(24564,5386), point(11321,3.207937e+307), point(-31528,5.679396e+307), point(68719476737,-7504.1475), point(26751,-19728)), linestring( point( 2753.2129,30893), point(-5535.8071,-27459)), linestring( point(11287,-12415), point(25370,-21770), point(-26943,25391), point(30433,23115)), linestring( point(-12377,-1639), point(16682,-19437), point(-20781,4.558257e+306)))),(point(1.554810e+307,5.467156e+307)),(multilinestring( linestring( point(10,23172), point(10212,-26099), point(9568,2215), point(-8442,-31998), point(1.408501e+307,1.119064e+308), point(-1359.9619,-30432), point(-8589934589,10770)), linestring( point(29967,18246), point(34359738370,1.606854e+308), point( 6422.6270,10642), point(-27125,-11119)), linestring( point(67108866, 863.9531), point(12014,-5080), point(7659,-8796093022210), point(-12867,-10195), point(-20221,1083), point(8.831502e+307,-29440), point(15117,1.256428e+308), point(5479,-7827.1182), point(576460752303423486,3.654454e+307)))),(multipolygon( polygon( linestring( point(3.957785e+307,15479), point(-5945,22951), point(13019,10143), point(3.178589e+307,-28396)), linestring( point(16724,29710), point(1099511627774, 1434.8604), point(2.202900e+307,-507), point(-31652,14490)), linestring( point(6201,11518), point(2.432330e+307,16850), point(19085,-15469), point(4611686018427387900,16564))), polygon( linestring( point(-6099,-15231), point(2305843009213693949,-36028797018963968), point(25662,-3186), point(1048577,5.068397e+307)), linestring( point(9.505270e+307,-17296), point(24460,-29591), point(18593,20189), point(-12328,32413)), linestring( point(29123,-31243), point(-16248,30), point(29259,27285), point(-7792,-15387)), linestring( point(-131076,7950), point(31467,-20640), point(-190,70368744177662))), polygon( linestring( point(13086,-10308), point(255,524286), point(3958,-1198), point(7.291207e+307,22077)), linestring( point(-31082,-25398), point( -465.7676,-14369), point(-23819,31148), point(288230376151711747,144115188075855876)), linestring( point(-137438953474,27217), point(-31354,-25760), point(-20883,4318), point(-23664,25450)), linestring( point(11785,-6458), point(21566,1.778363e+308), point(-26562,21392))), polygon( linestring( point(30050,27226), point(19490,-1559.6787), point(-14908,-29688)), linestring( point(-1582,-17044), point(-28185,14329), point(-828,15909)), linestring( point(9.035266e+307,26268), point(-274877906945,137438953476), point(-2979, 6055.6172))))),(geometrycollection( multipoint( point(-31383,-9696), point(-30722,32031), point(1.772320e+308,26336), point( 8486.0117,4611686018427387900)),point(23753,25843))),(geometrycollection( linestring( point(4350,28202), point(8589934595,1107), point(4.635909e+307,1054), point(-5165,14296), point(22145,-16640), point(-20630,-15526), point(24402,32179), point(-13058,17754), point(3974,2965), point(31194, 4858.3232)),multipolygon( polygon( linestring( point(-19239,-19380), point(-9189,-32688), point(-18062,1099511627773)), linestring( point(-5331,10633), point(28577,-294), point(9340,19089), point(-23530,9477)), linestring( point(67,31254), point(-20049,2305843009213693949), point(1099511627775,137438953468), point(-12861,3404)), linestring( point(4503599627370495,-4808.0757), point(-14166,-9007199254740995), point(-10987,3805))), polygon( linestring( point(18249,23854), point(19071,32287), point(4194303,35184372088834), point(-10362,5.678499e+307)), linestring( point(5400,22069), point(-18404,-714), point(4,1.607754e+308)), linestring( point(15514,-18364), point( 3538.9033,-29311), point(-28873,-31946)), linestring( point(8589934590,2199023255550), point(-16806,-16565), point(-23242,27661)))))),(polygon( linestring( point(-12187,-18418), point(1.759383e+307,9142), point(-16856,1.341195e+308), point(-16934,15865)), linestring( point(24825, 1687.3564), point(2332,11537), point(20118,14965), point(-23666,-6528)), linestring( point(3259,11422), point(131,640), point(-3196,12713), point(25975,-30506)))),(multipoint( point(17234,28448), point(-30836,31778), point(-8970.8389,29995), point(29161,12872), point(-14765,6868), point(-7979,-1099511627775), point(-15515,23695), point(30579,-6808))),(geometrycollection( multipoint( point(30243,70368744177661), point(-4503599627370492,-5360)))),(multipoint( point(28364,-8831), point(2926,27382), point(26944,1.228266e+308), point(5.550805e+307,-15192))),(linestring( point(-15643,21715), point(17541,-32016), point( 2177.5635,-3040), point(35184372088829,2.421713e+307), point(-5892,-19017), point(22507,1.644038e+308), point(20220,-29391), point(-29500,-31833), point(-30688,2305843009213693951), point(-25661,21951))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:391
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(2097152,-5685), point(1.768167e+308,-23599), point(-7698.1924,6223), point(14072,8699), point(-24452,25601)), linestring( point(-29496,-10598), point(-25690,16779), point(18018,-30730), point(-17179869183,-14925), point(-26079,-562949953421315), point(-26891,5264), point(29678,24025)), linestring( point(-22756,-26804), point(-13355,20478), point(5.414238e+307,12387), point(-22561,2305843009213693956), point(1.688707e+308,1.385511e+308), point(5880,-11123)))),(multipoint( point(23696,30723), point(-9303,1.474437e+308), point(28651,-2367), point(16507,-2250), point(-26073,13139), point(1.274594e+308,-14582), point(-1027,1125899906842625), point(26446,22891), point(1.035522e+308,2251799813685251))),(multipoint( point(-20222,18861), point(13118,20570))),(polygon( linestring( point(10449,7795), point(-20167,11202), point(-10005,-27720)), linestring( point(12484,-2), point(34359738366,18224), point(134217732,31298), point(281474976710653,1.127034e+308)), linestring( point(1.716874e+308,-26493), point(-18451,-29279), point(-18187,-5339)), linestring( point(1.722364e+308,7838), point(27758,-3229), point(-5244.7817,31804)))),(multilinestring( linestring( point(-4207,-5464), point(-6635,68719476739), point(-6184,9.128152e+307), point(-4341,-10886), point(13471,-3464), point(-30369,-14147), point(4199,1.328120e+308), point(1054,27452), point(16620,-23710)), linestring( point(26457,31604), point(491,-23058), point(6159,511), point(-2097154,6102), point(24648,-12503), point(1.502212e+308,1.435618e+308), point(-18249,700)), linestring( point(-17396,-2305843009213693948), point(-7210,-29626), point(9420,10045), point(22587,1.090575e+308), point(2517,-2495)), linestring( point(31585,12218)))),(multipoint( point(-378, 8555.9941), point(34359738370,27360), point(-30498,1.048187e+308), point(36028797018963969,8892))),(geometrycollection( linestring( point(-3747,24280)))),(point(-15669,15720)),(point(-2201,8.417499e+307)),(multipolygon( polygon( linestring( point(30723,31657), point(4561,29301), point(10711,9674)), linestring( point(6712,-30034), point(12386,-27488), point(17,-1172)), linestring( point(-25206,2051), point(-26856,-12361), point(10640,-28328)), linestring( point(-22497,10286), point(-16299,-27722), point(30098,3372))), polygon( linestring( point(-30546,22180), point(1.033328e+308,-30843), point(19772,-1957), point(-19400,22517)), linestring( point(3955, 2341.5254), point(-5121.9932,576460752303423484), point(21464,5428)), linestring( point(13631,32727), point(6343,31488), point(134217726,-29853)), linestring( point(-4,30980), point(-30467,25518), point(-202,-6629), point(7409,-2165.2686))), polygon( linestring( point(-3972,1.756230e+308), point(23193,1024), point(-24197,2088)), linestring( point(23538,20014), point(28176,-26805), point(-15641,6.507824e+307), point(-16585,22747)), linestring( point(1.652971e+308,2.526287e+307), point(-10749,19231), point(-4275,1.725915e+308))))),(polygon( linestring( point(1.315837e+308,-17736), point(9007199254740994,-8471.1514), point(-30012,72057594037927939), point(-16344,5198)), linestring( point(16777219,-21180), point(274877906947,-13638), point(-18141,29670), point(16821,-1987)), linestring( point(20915,-20407), point(-10305,-30046), point(-27787,3199), point(4,1370)), linestring( point(-29252, 7056.4375), point(-27288,22300), point(23585,16414)))),(point(-27535,11377)),(linestring( point(-13846,6414), point(-28738,12349), point(7569,8385), point(6.424322e+307,32145), point(-7877,3.781004e+307), point( 6968.9707,-28478))),(linestring( point(-24890,7.358940e+306), point(-25663,1.603767e+308), point(-1836,28302), point(-8293,1.390299e+308), point(-15,-16691), point( 6042.5928,13711))),(multilinestring( linestring( point(-16222,-15583), point(5.916128e+307, 252.7949), point(1.033586e+308,-18289), point(-925,1.566371e+308), point(-8928,-26819), point(8.661065e+307,268), point(-27718,-2480), point(35184372088836,17033)), linestring( point(6323,17376), point(25200,1.684368e+308), point(10753,-13169)), linestring( point(65537,10081), point(-3456.1807,6.895428e+307), point(10367,-33554436), point(13569,-15325), point(19180,-15017), point(0,29747), point(29785,1.185566e+308), point(22169,1.577733e+307), point(3745,-11752), point(29035,137438953475)))),(multilinestring( linestring( point(32387,18683), point(9797,4020), point(5.936401e+307,-7902), point(4309,-22777), point(5895,1.129989e+308), point(12379,-10973), point(16388,20923)), linestring( point(268435459,17179869188), point(-18191,-31065), point(-10664,-27930)), linestring( point(-21570,67108861), point(-29429,4402), point(25184,1.059541e+308), point(10307,1.763078e+308), point(-1302.8369,-4490), point(6.946662e+307,-19771), point(-11391,-30694), point(-25379,-8694.7568), point(-23695,27184)))),(multilinestring( linestring( point(-14796,-1001), point( 6363.9756,5468)), linestring( point(35184372088832,19437), point(-9216,-12931), point(-5800,1.194257e+308), point(-18584,-2244), point(1.746577e+308,24564)), linestring( point(-21156,-1125899906842627), point(-1734,22746), point(1.791126e+308,-2538), point(15041,1.096167e+308), point(16552,2298), point(20782,-20151), point(-22095,9502), point(-27705,-3593), point(7053,16577), point(8.616761e+307,16212)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:393
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-16866,-253), point(26248,283), point(-32657,-12380), point(-3217,-19195)), linestring( point(-29394,-28317), point( 7393.1719,1.304386e+308), point(-20065,-4581)), linestring( point(29991,-28456), point(26059,3818), point(8303, 8954.6387), point(-3514,1890))), polygon( linestring( point(-2956,1.426782e+307), point(28606,-31085), point( 5479.5107,1.614992e+308), point(2.948697e+307,-3801)), linestring( point(4633,30209), point(-15457,-72057594037927936), point(-12159,1.692931e+308)), linestring( point(-10075,1.428399e+308), point(18446,9856), point(22581,18468), point(-27876,-8589))), polygon( linestring( point(2921,-17134), point(19378,-21029), point(562949953421313,24288), point(9940,8796093022210)), linestring( point(-31327, 2702.8447), point(-19615,26746), point(-14726,-22625)), linestring( point(-14073, 8318.8906), point(21945,9766), point(-15003,5304)), linestring( point(5249,14733), point(-24408,34359738366), point(-23924,-21028))), polygon( linestring( point(4611686018427387901,6432), point(6521,6278), point(-31939,25043), point(1,23560)), linestring( point(-65538,-6082), point(-7336,8.931738e+307), point(-30517,-32143)), linestring( point(3.070432e+307,-19473), point(13936,1.741231e+308), point(-24452,-23056))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:394
insert into `test`.`t`(`a`) values (linestring( point(7032,31341), point(20909,-19528))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:395
select a from t where a ='65525'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:397
insert ignore into `test`.`t`(`a`) values (point(21433,1279)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:399
insert into `test`.`t`(`a`) values (polygon( linestring( point(-6773.6123,12925), point(-27591,24816), point(-27100,-12259)), linestring( point(28601,0), point(28034,-24867), point(-31680,2.759266e+307), point(4615,3453)), linestring( point(-24501,4398046511108), point(1.481583e+308,128), point(12121,24963)))),(polygon( linestring( point(-3370,-3749), point(21807,14614), point(-10034,1376)), linestring( point(8.625179e+307,-345), point(-11167,24091), point(-19375,16383), point(1.593567e+308,-7056)), linestring( point(30480,9223372036854775806), point(-16579,-5102), point(-14443,-7480.9863)), linestring( point(8549,-13490), point(-10038,-8211), point(-713,-1117), point(17607,34359738369)))),(multipoint( point( 3267.8301,20298), point(1736,12199), point(-10462,7641), point(27127,24285), point(-251,-17207))),(multipolygon( polygon( linestring( point(-2314.1406,1845), point(31739,-31057), point(1.086797e+308,-15660), point(-16766,-8244)), linestring( point(26384,15377), point(-1073741821,-576460752303423489), point(-32041,1.083732e+308)), linestring( point(-10055,-5679), point( 8020.7930,-12060), point(-32371,24770)), linestring( point(4.084847e+307,-8932), point(5320,13698), point(16808,-12917), point(23609,31838))), polygon( linestring( point(12804,24186), point(-4308,1.359746e+308), point(6.762405e+307,-14756), point(-513,-20823)), linestring( point(-16765,12659), point(17783,925), point(1.619179e+308,-22526)), linestring( point(-17179869185,28765), point(-24253,-17092), point( 4723.6426,31603), point(-18681,-31503))), polygon( linestring( point(8693,-16039), point(1.000729e+308,32768), point(-2358,-8756.1611)), linestring( point(3918,-3111), point(29025,-6867), point(-10097,6013)), linestring( point(36028797018963967,8160), point(15326,-13634), point(13095,8.955007e+307)), linestring( point(24743,-13777), point(-26866,-18014398509481983), point(29445,32677), point(-28765,4576))))),(point(2147483644,-12446)),(multipolygon( polygon( linestring( point(-24359,23182), point(549755813891,9116), point(-20716,2147483651)), linestring( point(12172,-10229), point(1.636218e+308,12656), point(-5541,29042), point(15563,-24277)), linestring( point(10351,-4194302), point(32075,11731), point(-25884,-17335))), polygon( linestring( point(1433,-25712), point(-4563,22064), point(1.599283e+308,9710), point(-12632,-30121)), linestring( point(6533,-12227), point(9467,-12303), point(-3470.3081,-13289)), linestring( point(11884,-9087), point(30953,1073741822), point(-31385,1.564757e+308), point(8728,-12955)), linestring( point(10716,-16120), point(-7763.3306,-8397), point(-17818,4.580508e+306), point(21439,3881))), polygon( linestring( point(20667,18), point(30411,10081), point(8100,14), point(-6447,6.442219e+307)), linestring( point(2.907366e+307,-3995), point(-4723,-1378), point(9.170031e+306,28451)), linestring( point(-31013,-19943), point(-1659,22007), point(-5,27426), point(-30685,877)), linestring( point( 3489.9951,-26625), point(-14958,-29473), point(-19108,12327))), polygon( linestring( point(4296,24403), point(29620,-1077), point(-28991,-29624), point(2048,-28710)), linestring( point(-23271,-15599), point(9.430874e+307,21653), point(-7430.5259,1099511627777)), linestring( point(-10987,1.380803e+308), point(-12105,14292), point(-8383.9375,-6721))))),(point(18433,-16454)),(geometrycollection( multipoint( point(-2027,2097), point(-30752,20612)),geometrycollection( multipolygon( polygon( linestring( point(-13477,-14072), point(17902,1008), point(28445,15241), point(-27732,23910)), linestring( point( 8073.0625,-14301), point(23405,-26663), point(4194304,31646), point(-28118,28122)), linestring( point(32193,2.176481e+307), point(4599,-1253), point(-20928,-2352), point(6848,3.671056e+307)), linestring( point(-8026,25136), point(1073741826,16684), point(28024,28185))), polygon( linestring( point(8077,-11128), point(31721,9012), point(131073,5.844354e+307)), linestring( point(1.216948e+308,-11905), point(-4524,-29073), point(27186,-524291), point(-21149,4839)), linestring( point(30122,4.320138e+306), point(17886,-30459), point(2.601906e+307,22584), point(1.671776e+308,22569)))),polygon( linestring( point(67,-15726), point( 4700.0947,-2599.0659), point(1.061774e+308,31520)), linestring( point(-1876,-32338), point(34359738369,5.286566e+307), point(-9166,-32769)), linestring( point(-22179,-14635), point(-9598.2080,-26297), point(-6289,-27604))),polygon( linestring( point(5368,3853), point(5229,21618), point(-24535,-10822), point(1.724611e+308,-9968.9609)), linestring( point(9.583693e+307,15142), point(-22657,-32015), point(-13685,17656), point(-3428.8936,12169)), linestring( point(16283,1099511627777), point(4962,-15672), point(-31827,12639), point(-17979,1.173910e+308)))))),(geometrycollection( polygon( linestring( point(14030,25353), point(6924,-18544), point(7380,17699)), linestring( point(25150,-8892), point(19169,-29624), point(65540,-2300), point(11251,131)), linestring( point(1.905967e+307,26700), point(2.831959e+307,19744), point(-2962.7886,-23425)), linestring( point(-5923,-14650), point(2826,-11276), point(-31579,26213), point(11277,-3671))),geometrycollection( multipolygon( polygon( linestring( point(-27624,-28806), point(-30647,-6207.1958), point(-16434,14), point(-20708,5.454076e+307)), linestring( point(7668,-339), point(18904,-29284), point(-10188,-6648), point(31324,22614)), linestring( point(-30912,69), point(-24418,9643), point(-19398,1.189321e+308), point(-31107,-14628))), polygon( linestring( point(-16218,11026), point(31390,12566), point(1.304719e+308,12648)), linestring( point(144115188075855871,15001), point(-1199,-16811), point(19970,16337)), linestring( point(-260,-2), point(-17541,-31218), point(-24559,25087)), linestring( point(140737488355326,-10998), point(30290,14635), point(-8107,-624), point(24734,-23282))), polygon( linestring( point(28403,-22161), point(-8354.3066,2097151), point(2044,-15945), point(1.145074e+308,31974)), linestring( point(1048572,9544), point(1073741821, 1309.0605), point(1022,7.764386e+306), point(-11372,2518)), linestring( point(1.740544e+308,1.515093e+308), point(7.531695e+307,-29928), point(-11793,67108863)), linestring( point(-7446,16394), point(6087,-23809), point(27492,549755813892)))),multipolygon( polygon( linestring( point(-26388,-32129), point(10846,255), point(-9745,14493)), linestring( point(-17827,1.159033e+308), point(70368744177660,-7786), point(-17410,8238)), linestring( point(-5414,22067), point( 3999.2314,-19405), point(3045,-31146))), polygon( linestring( point(30492,-23462), point(-8041,24132), point(9063,-26904), point(576460752303423485,-26593)), linestring( point(35184372088830,12829), point(-23003,1.055611e+308), point(25262, 3474.7324), point(31474,-10644)), linestring( point(-25684,21898), point(-11042,-1842), point( 8747.2051,26584)))),point(8713,-27471)))),(geometrycollection( multipolygon( polygon( linestring( point(-4772,-24646), point(23366,-3968), point(4194301,-31298)), linestring( point(-18854,-4046), point(-15855,-7378), point(-460,15757)), linestring( point(28677,-19018), point(-160,-9652), point(-17927,0)), linestring( point(-384,-14390), point(29423,-27252), point(15577,-7477))), polygon( linestring( point(2.195459e+307,1.322492e+307), point(-10476,14336), point(9130,13535)), linestring( point(1.659085e+308,1.783326e+308), point(-10497,18446744073709551615), point(32560,30808), point(-16029,22180)), linestring( point(1.165376e+308,-536870910), point(15666,-4624.7036), point(8.687536e+307,29871), point( -390.1836,6.933258e+307)), linestring( point(1.645346e+308,-12670), point(1024,-26662), point(21543,17092))), polygon( linestring( point(23405,-72057594037927940), point(-29570,22781), point(-9223372036854775807,-2514)), linestring( point(4192,2.028500e+307), point(1743,19904), point(1266,16777220)), linestring( point(-17585,-28968), point(-4194302,30554), point(7894,19788))), polygon( linestring( point(-6131,1152), point(-1542,1092), point(-8663,-14173)), linestring( point(281474976710652,18676), point(-28543,-140737488355329), point(5862,7377), point(-21562,16993)), linestring( point(10919,6625), point(-68719476740,3114), point(-28615,8003), point(22888,-16556)))),point(281474976710655,6583))),(polygon( linestring( point(-25738,-27687), point(2.001334e+307,-3988), point(-5888,10734)), linestring( point(-19821,5195), point(1.613667e+308,-3159), point(-31077,-17179869180), point(32462,32243)), linestring( point(-323,2305843009213693956), point(-27179,11127), point(32448,8118)))),(point(-262141,60)),(multilinestring( linestring( point(27160,-2517), point(24029,-26381), point(-26078,-17913), point(21778,6194), point(1.339061e+308,17346), point(4.100978e+306,5.908047e+307), point(-4394,-31828), point(-13640,2560), point(-21102,21961)), linestring( point(131068,-7228), point(366,-9558), point(1.156250e+308,-10037), point(-23672,4954), point(-10078,2084), point(-2160,-2358), point(5.127249e+307,-17474), point(938,1.582508e+308), point(19783,-21161)))),(multipolygon( polygon( linestring( point(28580,-19268), point(9533,-8171), point(5683,3183), point(16777214,3.366647e+307)), linestring( point(-16170,1.643677e+308), point(17937,29697), point(-8642,-29430)), linestring( point(29312,2052), point(1.510347e+308,-3840), point(-6905,27382), point(-3020,28624))), polygon( linestring( point(-9223372036854775808,1.303592e+308), point(17315,-23474), point(-2357.7026,23544), point( 1773.3252,31356)), linestring( point(-16130,20109), point(-5801,20726), point(-12938,14804), point(-14225,28893)), linestring( point(131075,-30495), point(-7233,5507), point(17104,-21476), point(8306,8.331958e+307)), linestring( point(-20211,18460), point(1.527380e+308,-8978), point(-11531,-22685))))),(polygon( linestring( point(-30612,5987), point(-21435,-9108), point(4797,1.365796e+308)), linestring( point(-26541,-25117), point(30043,-5756), point(-25985,4611686018427387901), point(3.647607e+307,8189)), linestring( point(-7340,-4208), point(2964,-2305843009213693949), point(17731,31676)), linestring( point(-29881,18009), point(-5410,16536), point(-9817.4746,1685), point(4.384949e+307,-31345)))),(polygon( linestring( point(-1864.6836,30282), point(-1518,-7997), point(7683,14589)), linestring( point(26220,-2052), point(16043,14), point(1.724576e+308,16472)), linestring( point(-15440,19297), point(21601,281474976710659), point(1.518979e+308,-13263), point(-16529,23374)))),(polygon( linestring( point(129,13014), point(22005,-6413), point(5.638705e+307,26780), point(1.722410e+308,-15037)), linestring( point(1067,-11524), point(-23741,6548), point(-11296,-24118)), linestring( point( 9697.2227, 8902.6230), point(2199023255548,1170), point(7661,-22931), point( 6878.5723,3515)), linestring( point(-32534,-26206), point(-24824,2147483645), point(3087,975)))),(point(12383,-30197)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:402
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-26169,-2109), point(-32252,1.402077e+308), point(3.142940e+307,268435456)), linestring( point(24794,26719), point(678,562949953421312), point(17793,30255)), linestring( point(-14402,-2620), point(-17023,-6042), point(31117,-1537)), linestring( point(5314,8.242576e+307), point(-19461,-30760), point(-19997,-15812), point(-652,-29101))), polygon( linestring( point(-19972,10828), point(23181,-21255), point( 8552.0918,-18271), point(28079,-5930)), linestring( point(13194,26283), point(-4440,26063), point(-20867,-25387), point(-4503599627370495,-15984)), linestring( point(3344, 7352.6875), point(1.542443e+308,6861), point(33554435,-27897))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:404
insert into `test`.`t`(`a`) values (point(9985, 1277.7773)),(multipolygon( polygon( linestring( point(-21767,30838), point(24478,-15288), point(-4938,-18871), point(-15647,-4250.0483)), linestring( point(26813,22869), point(-18442,-10349), point(4978,4818)), linestring( point(20742,1.005141e+308), point(-4506,4531), point(31445,-28158)), linestring( point(-14654,-2634), point(1.526302e+308,21927), point(-19143,18033))), polygon( linestring( point(9.112213e+307,-18835), point(-12619,-21929), point(-3200,125), point(4398046511108,3921)), linestring( point(8588,14437), point(10289,-826), point(-4690.0332,3002)), linestring( point(-32575,-11149), point(-28527,515), point(1889,-4866), point(-12048, 9244.6328)), linestring( point(16777212,-32431), point(1.354629e+308,19844), point(-25145,8589934588))), polygon( linestring( point(24167,24766), point(1.161581e+308,13433), point(4331,32384), point(15305,1.309873e+308)), linestring( point(6.430517e+307,-31416), point(-30982,-10950), point(-25964,-6574)), linestring( point(23696,-14439), point(8388610, 6006.6475), point(7386,-16597), point(-25799,3523)), linestring( point(-16209,1.701115e+308), point(259,9906), point(-22809,70368744177667))), polygon( linestring( point(14108,1.709842e+308), point(21471,-15064), point(1.248099e+308,32390), point(1.322463e+308,2983)), linestring( point( 1062.3623,31234), point(10578,-26244), point(-10505,1023), point(1.938837e+307,68)), linestring( point(27647,-10281), point(4529,24221), point(11724,6881)), linestring( point(-4710,16643), point(2097155,-25587), point(17414,-4452), point(-14259,7.334276e+307))))),(polygon( linestring( point(288230376151711745,-23049), point(-10779,20149), point(-20866,1.151226e+308), point(-26654,21117)), linestring( point(-562949953421308,-20588), point(288230376151711746,1.308373e+308), point(-13060,-15687), point(-26106,-1125899906842624)), linestring( point(8299,-14345), point(33554435,-8528), point(7989,28593)))),(multipolygon( polygon( linestring( point(16777219,-11689), point(18872,-15383), point(12164,23543), point(9869,9.315791e+307)), linestring( point(1048573,28878), point(406,-7971), point(18014398509481987,-20215), point(-20058,16866)), linestring( point(1.533069e+307,-5545), point(-10554,-17318), point(22813,1.071947e+308)), linestring( point(34359738366,1.692437e+308), point(4503599627370499,-3501), point(-12182,8595), point(1.575496e+308,31684))), polygon( linestring( point(-25669,28851), point(536870912,14953), point(-7804,-320), point(-1560,17843)), linestring( point(-26819,-10871), point(-15929,31861), point(-18846,3769), point(7454,2155)), linestring( point(-26107,11), point(8589934593,1.771312e+308), point(-21467,-27136))), polygon( linestring( point(30216,-7835.9561), point(8,-3490), point(29721,-8874.6797), point(-25252,-32524)), linestring( point(27507,562949953421310), point(12437,-24110), point(11879,-1662)), linestring( point(7443,18446744073709551613), point(-6850.0459,-29477), point(1.353437e+308,30516))))),(polygon( linestring( point(22628,22007), point(-10723,-30258), point(-14742,-20992)), linestring( point(19521,-7386), point(-25558,274877906943), point(1152921504606846976,20166), point(-28011,25356)), linestring( point(-339,-8919.1963), point(28010,13384), point(-9621,-25577), point(2046,16918)))),(polygon( linestring( point(-12086,6.273466e+307), point(23651,-31760), point(-3584.4941,23577)), linestring( point(26336,-26628), point(-10575,-664), point(10297,21477), point(31830,7296)), linestring( point(-2251799813685247,-13394), point(15761,-30264), point(-22583,-10885)), linestring( point(-29052,5167), point(8763,-16219), point(8585,-25431)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:407
insert into `test`.`t`(`a`) values (point(18694,13660)),(point(-7534,-9771)),(polygon( linestring( point(-23052,9120), point( 2801.5205,8570), point(-22602,-28449)), linestring( point(28432,32597), point(29631,-29850), point(-28377,1.088807e+308), point(10106,21147)), linestring( point(21878,21609), point( 3599.5469,1.651725e+308), point(-23678,12814)))),(multilinestring( linestring( point(25521,18568), point(-29369,9.009059e+307), point(-18418,-4359), point(-27451,-6476), point(-25558,1.192980e+308), point(5946,1.203548e+308), point(-15903,31057)), linestring( point(288230376151711743,-23687), point(12182,1.733760e+308), point(11799,-26059), point(10027,-28835), point(1.624693e+308,31765), point(-2593.2544,-2451.6890), point(-4394,-19006), point(4.619509e+307,-2979), point(-8686,-886)))),(multilinestring( linestring( point(19434,-5697), point(-6996,-1260)), linestring( point(-22704,-7102), point(-140737488355330,10629), point(-2812,6138), point(-9553,26668), point(-13396,-8361.5244), point(-20373, 7324.3750), point(20080,-17108), point(14759,3031), point( 966.9023,30821), point(3130,14516)))),(multipolygon( polygon( linestring( point(22060,9209), point(23924,17656), point(959,-6539)), linestring( point(18629,-31770), point(9668,-22649), point(10219,-10688), point(-10642,-7638.4136)), linestring( point(-5399,11637), point(11200,16457), point(3215,-13838), point(2327,8894))), polygon( linestring( point(24017,-28138), point(12917,18830), point(-532,-16550)), linestring( point(-9467,-25195), point(16711,-6874), point(23734,-14360)), linestring( point(-1152921504606846974,26942), point(-31944,21929), point(-12213,7.895645e+307)), linestring( point(-15136,12083), point(10060,24843), point(-23025,9219))), polygon( linestring( point(-4981,19481), point(-20009,1), point(-16221,-21388)), linestring( point(72057594037927940,-14978), point(29862,29834), point(6.706131e+307,3631), point(-31362,1.422756e+308)), linestring( point(-32636,327), point(-10794,14463), point(7162,19978), point(19307,30083))), polygon( linestring( point(6.127257e+307,-144115188075855871), point(32668,274877906947), point(4.051730e+307,12053), point(-5081,-369)), linestring( point(32575,26924), point(-16897,24175), point(8455,1.194213e+308)), linestring( point(1.787935e+308,225), point(390,16925), point(-17881,3849), point(4840,-16181)), linestring( point(18419,17592186044420), point(252,18245), point(-11104,-27242), point(12001,-7394))))),(multipolygon( polygon( linestring( point(-17179869186,140737488355328), point(13698,-27178), point(-11905,-8210), point(26044,1125899906842622)), linestring( point(30701,31142), point(18665,3.062884e+306), point(-3222.5518,19464)), linestring( point(-19862,30009), point(4282,-41), point(6037,-24321))), polygon( linestring( point(-28569,-23612), point(-21189,4194304), point(-2251799813685252,20018)), linestring( point(2305843009213693949,3415), point(-17212,18014398509481982), point(1.209554e+308,19471)), linestring( point(25791,28059), point(-22310,3323), point(15971,-16200), point(31405,-10987))))),(multipolygon( polygon( linestring( point(1240,-26281), point(-17209,1497), point(-17626,15702)), linestring( point(14232,131), point(3.138395e+307,28667), point(-32684,-11262), point(-14286,31339)), linestring( point(1.175794e+308,4912), point(549755813888,-19929), point(-15293,12841), point(18715,-32531)), linestring( point(-8492.6582,28294), point(-1907,-32026), point(-19668,-6194), point(32339,1.351188e+308))), polygon( linestring( point(67,1.542547e+308), point(576460752303423488,16351), point(-17936,9.585732e+307), point(3.443030e+307,-17483)), linestring( point(7.525240e+307,-5367), point(10428,-32376), point(-9227,-18007)), linestring( point(11308,-3040), point(4457,-13389), point(7045,2.276455e+307)), linestring( point(-20871,13496), point(536870916,-3769), point(-3925.8159,-24982), point(-19544,-99))), polygon( linestring( point(15129,24217), point(2147483650,-2149), point(258,1.939708e+307)), linestring( point(9964,10388), point(-21900,13008), point(9226,26341), point(9199,-22546)), linestring( point(6.427423e+307,10303), point(23189,29596), point(17179869187,24145), point(29503,-16204))), polygon( linestring( point(6934,17766), point(9400,-7762), point(-19378,-23498), point(17887,-28389)), linestring( point(5.115534e+307,-1274), point( 8952.2324,-29511), point(-12111,22166), point(-790,-20531)), linestring( point(2103,-10453), point(1.263605e+308,-4294967299), point(-28945,-21355), point(6508,18014398509481986))))),(multilinestring( linestring( point(1152921504606846976,2981), point(-9379,-22469), point(-16591,-24736), point(-29448,17954), point(14338,1.001672e+308), point(3930,-1354)), linestring( point(3199,20196), point(7.803253e+307,-8589934593), point(-65533,-5546)), linestring( point(-5292,-26550), point(-2638,4736), point(21903,1.197466e+308), point(4398046511102,-13915), point(27407,1615), point( 4133.3906,-17294), point(8352,31580), point(-13858,9645), point(-14300,-21847)), linestring( point(4.498745e+306,-1033), point(24277,-30133), point(25700,-4398046511106), point(-30092,2301), point(-32770,9007199254740992), point(-13758,-19698), point(30831,70368744177661), point(11658,30026), point(-5052,-8491), point(-17213,673)))),(linestring( point(7.202287e+305,14850), point(20449,-12480))),(linestring( point(23716,-28753), point(5704,2402), point(-7440,3.116094e+307), point(10208,21251), point(4.405235e+307,34))),(linestring( point(-2416.2397,32043), point(22612,5.756035e+307))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:409
insert into `test`.`t`(`a`) values (geometrycollection( multipolygon( polygon( linestring( point(5.369927e+307,1024), point(16154,15016), point(-1152921504606846973,22084), point(-2104,65533)), linestring( point(31928,18917), point(3.337293e+307,4770), point(1.077732e+308,-396), point(-2611, 2949.4746)), linestring( point(17179869180,26594), point(25310,32766), point(9.006431e+307,-4390), point(-12014,-20709))), polygon( linestring( point(6549,-5043), point( -651.1826,13061), point(23032,12413), point(31249,-18310)), linestring( point(140737488355326, 8380.6113), point(-24831,28973), point(12205,-4653), point(-12663,1644)), linestring( point(-16022,-8796093022212), point(-2199023255551,26220), point(-16948,-20325))), polygon( linestring( point(6809,-437), point(-3713,-10633), point(-30874,-24028)), linestring( point(3378,6.245420e+307), point(-3066,11579), point(4068,6965), point(-1354,-27776)), linestring( point(6630,-26963), point(8607,19759), point(13589,-17959)), linestring( point(-70368744177662,-4188), point(16988,32560), point(562949953421311,17685), point(8417, 3596.1973))), polygon( linestring( point(1073741820,3038), point(-32514,-16777216), point(-9105,-2853), point(-17573,281474976710660)), linestring( point(20379,-28956), point(13982,1.231547e+306), point(27244,14841)), linestring( point(-10468,-6885), point(3.686804e+307,-16816), point(-281474976710660,-7440.1104), point(30690,25839)))))),(multipoint( point(-14989,20848), point(2.088787e+307,-21044), point(-15001,9), point(5.499131e+307,-4640), point(20238,6.637935e+307), point(8772,6189), point(-3167,6771), point(-70368744177665,31282), point(22453,16805))),(polygon( linestring( point(-8229,-23850), point(25119,-22556), point(-14869, 1231.5264), point(17793,6817)), linestring( point(15704,16946), point(16262,14334), point(-27523,-1570), point(27499, 4992.9033)), linestring( point(-15729,-13756), point(-17352,22304), point(-25730,-3807.8066)), linestring( point(-2175,-20351), point(6194,16203), point(-18286,-8346)))),(multipoint( point(-20345,7852), point(21936,2780), point(-24446,1.292330e+308), point(-26070,1152921504606846978), point(-20813,-28512), point(14519,3498), point(16000,-714), point(-8453,-11509), point(-7032,-11204), point(11144,28466))),(geometrycollection( geometrycollection( geometrycollection( multipoint( point(-20082,12726), point(1.539812e+308,1.411923e+308), point(25334,-15906), point(-11050,-31429), point(-18,-17761), point(-13034,-31730), point(6862,2045), point(2305843009213693952,5379), point(24379,4790), point(25588,16577)),polygon( linestring( point(33554435,7.165567e+307), point(-12912,-11862), point(17324,-24254)), linestring( point(-5748,18701), point(7,4294967293), point(18446744073709551614,-3668), point(10405,2594)), linestring( point(6253,-32680), point(-5433.9258,30051), point(-878,-20126)), linestring( point(-30179,-10473), point(-27447,8.324355e+307), point(14786,1.437252e+308))),point(12961,-23913)),multipoint( point(-17623,1048576), point(25759,7763), point( 7680.2520,26415), point(-13249,1.422952e+308), point(-25118,15607)),polygon( linestring( point(1.108361e+308,27948), point(-22782,-29127), point(-4744,1.008169e+308), point(-18300,1.755262e+308)), linestring( point(2796,-23935), point(20596,31236), point(1.719441e+308,-19797), point(6350,-19062)), linestring( point(-14779,9026), point(13491,-29892), point(25959,28734)))),multipolygon( polygon( linestring( point(32213,24197), point(1048574,1.236190e+308), point(8.098554e+306,1.321602e+308)), linestring( point(-24994,29836), point(15257,6672), point(29665,-2305843009213693954)), linestring( point(524292,1.642594e+308), point(134217729,11167), point(5,-22076), point(-19310,23588)), linestring( point(-16323,27121), point(4766,1.547098e+308), point(8631,5015))), polygon( linestring( point(-4579,-30649), point(-31623,-31759), point(8896,9.599242e+307)), linestring( point(-19356,-13194), point(562949953421311,18288), point(14405,-26958), point(22141,2515)), linestring( point(7332,-19013), point(-9320,1.128872e+308), point(-9588,-16198), point(-13468,-16892))), polygon( linestring( point(30437,-6298), point(25575,-7481), point(12851,23026), point(-29551,-22232)), linestring( point(-970,2762), point(-26807,1.490373e+308), point(-70368744177663,11300)), linestring( point(22238,-15295), point(1.672797e+308,-6360), point(1.112717e+308,-10333)))))),(geometrycollection( linestring( point(7073,-2384), point(-24814,-4153.0698), point(15945,-29487), point(-12652,-8020), point(26212,27409), point(-30945,10697), point(67108866,-3913), point(-5364,13851)),multipoint( point(21400,26189), point(27243,13367), point(-28879,24086), point(9803,22850), point(19102,4648)),geometrycollection( multipolygon( polygon( linestring( point(-21727,-27148), point(13144,-30275), point(2987,1.489141e+308), point(-32012,-15444)), linestring( point(4185,-32293), point(22431,29361), point(-6098.8760,-19037), point(-17757,23744)), linestring( point(8796093022208,-26356), point(562949953421309,2.178731e+307), point(1211,1.788815e+308))), polygon( linestring( point(18446744073709551615,25858), point(6264,2199023255548), point(23488,29268)), linestring( point(31214,13086), point(-7414,21877), point(-18428,-3353)), linestring( point(7700,576460752303423484), point(-20703,1.624790e+308), point(12884,7.047415e+307), point(3.518500e+307,22968))), polygon( linestring( point(-7336,-23508), point(23449,2013), point(-4005,19395), point(-6810,11209)), linestring( point(-17647,13854), point(22333,1.125123e+307), point(-26473,-6368)), linestring( point(-23273,20564), point(-17179869184,3845), point(7391,17592186044414), point(20099,1144))))))),(point(24971,-25267)),(multilinestring( linestring( point(-9007199254740990,70368744177668), point(-28590,23939), point(-32698,20549), point(25794,-3120), point(13603,-4637), point(-31490,-32237), point(-16495,2820), point(-32539,72057594037927936), point(25660,562949953421310), point(9390,11601)), linestring( point( 3562.5459,-1934), point(13142,-13833), point(16450,-5364), point(2439,-14052), point(28654,27391), point(10049,-18646), point(26697,-12837), point(-26597,288230376151711744), point(9.176921e+307,16313)))),(multipoint( point(1.137915e+308,-10216), point(26271,27029), point(6439,3.974938e+307), point(4.492378e+307,15549), point(7852,-8001))),(geometrycollection( geometrycollection( polygon( linestring( point(-27604,32389), point(7092,15266), point(-25648,26019), point(3537,9007199254740989)), linestring( point(-30935,21675), point(6.250413e+307,8392), point(6411,23408)), linestring( point(-22758,-17374), point(1672,7739), point(-21936,3.537465e+307)), linestring( point(-14728,-24963), point(28339,12521), point(23570,-562949953421309)))),multipolygon( polygon( linestring( point(3404,17551), point(20735,4219), point(30836,-31484)), linestring( point(-27113,-18189), point(-24158,1.006819e+308), point(10415,10655)), linestring( point(24069,1.100824e+308), point(1073741823,167), point(2778,20603), point(16201,1.453810e+308)), linestring( point(-10819,-7812), point(16828,-6775), point(-6968,288230376151711743))), polygon( linestring( point(1977,2.687419e+307), point(26222,1872), point(2.590364e+307,-25095)), linestring( point(-8950,-30673), point(-3303,-5772), point(13377,13345), point(18591,27607)), linestring( point(4194301,-26684), point(7.007814e+307,4398046511100), point(-8622,16504)), linestring( point(32144,1.369692e+308), point(21166, 4689.7441), point(562949953421315,8477))), polygon( linestring( point(-7959.2070,-12271), point(6318,27087), point(-18332,-16878), point(10019,8.829176e+307)), linestring( point(28960,-20216), point(-15332,-4013), point(7972,18581)), linestring( point(-11282,-7795), point(-20449,-25191), point(18014398509481980,-6018), point(1048575,14307))), polygon( linestring( point(8659,1.075253e+308), point(2063,1.158005e+308), point(65537,9996)), linestring( point(-31851,12942), point(-14915,8194), point(562949953421311,-9956.3213)), linestring( point(25679,-24512), point(-4001,-2871), point(-8182, 5004.0469)), linestring( point(1.159304e+308,-31289), point(-13850,-17098), point(7560,263), point(17871,3.800755e+307)))),linestring( point(14272,4301), point(36028797018963968,-19833), point(-29566, 1453.6211), point(-9678.6211,19670), point(988,-13494), point(1.326278e+308,131)))),(linestring( point(-27206,6522), point(-21929,22464), point(-30418,8195))),(multipoint( point(-9111,7.796295e+307), point(26185,281474976710652))),(multilinestring( linestring( point(20133,-14451), point(-12713,-8991), point(-26573,-21817)), linestring( point(-16382,-10784), point(-30865,31561), point(-16957,-31613), point(-1335,-17393), point(6662,3.436441e+307), point(9521,70368744177667), point(7,23718), point(-533,-5903), point(-13750,-20092), point(-32133,14008)), linestring( point(-6249,-30608), point(7495,-2195.0142), point(19857,-29216), point(17332,-20056), point(12151,8189), point(18165,-3735.7480), point(-2639,4315), point(-19953,-24254), point(30331,-5269)))),(multilinestring( linestring( point(-8826,13864), point(-20578,-24978), point(-15299,-13088), point(-20244,30558), point(16543,1152921504606846973), point(31471, 549.8428)), linestring( point(-3288, 5281.8779), point(-15660,-24755), point(-18668,9548), point( 4849.4980,27969), point(-31897,-19257), point(31808,-7885), point(1.412625e+308,29406)), linestring( point(3.244208e+307,-6749), point(20760,-23690), point(-1945,-18014398509481984), point(-9864,66), point(-12204,-22862), point(14525,21787), point(-14743,-19647)), linestring( point(-17609, 9804.9160), point(-6777, 2988.9941), point(1.146621e+308,31428), point(2097153,2212), point(-7361,27652), point(-24578,144115188075855876), point(-7741,-9666)))),(multipolygon( polygon( linestring( point(18014398509481980,-4272), point(-24985,-14674), point(30807,-6058)), linestring( point(-7116.8613,8962), point(-31757,-24393), point(21916,15082)), linestring( point(-25102,-10324), point(18446744073709551614,-8276.6152), point(8195,7.317766e+307)), linestring( point(4.581798e+307,1.795983e+308), point(-21155,4779), point(24404,3.779037e+307))), polygon( linestring( point(-34359738370,17287), point(524289,17402), point(-26186,1.434022e+308)), linestring( point(18032,31214), point(13798,19541), point(13248,-20407), point(-7812.0967,-20505)), linestring( point(-22106,18481), point(27719,-5971.2715), point(26, 5065.5361)), linestring( point(-2148,-28844), point(-11112,852), point(2.155094e+307,-17718), point(18923,-28300))))),(multilinestring( linestring( point(11877,-24772), point(-8473,29862), point(29061,-24131), point(1.690938e+308,15477), point(26799,1784), point(1099511627775,-14351), point( -942.4297,-26980), point(15131,10538)), linestring( point( 6461.8652,-18188), point(274877906947,-13331), point(26258,-14211), point(2424,-8589934594), point(2029,5577), point(20663,-1634.1123), point(1.291139e+308,9), point(18605,27036)), linestring( point(-31228,-25250), point(29072,-8510), point(1.773126e+308,-18836), point(11304,24075), point(7158,-15492), point(25351,-22733), point(32767,15888)))),(polygon( linestring( point(12729,1.062212e+308), point(11352,-10243), point(-20175,18623)), linestring( point(-13774,-23243), point(-17216,-68719476738), point(-6631,28896)), linestring( point(1.739047e+308,1.731999e+308), point(-16376,7890), point(-9371,9.705542e+307), point(21364,5.140977e+307)), linestring( point(24023,-14005), point(15421,-25730), point(-24427,24920)))),(linestring( point(28634,-1959.7666), point(-12302,13511), point(-9248,-8705.0898), point(4002,14002), point(-12590,-16527))),(multilinestring( linestring( point(-2038,260), point(-10869,-3737), point(-10553,-10623)), linestring( point(1.535146e+308,3652), point(-6015.5635,7.782081e+307), point(1868,36028797018963966), point(23362,-32293), point(18961,25929), point(2.519091e+307,3435), point(25977,-13067), point(-19659,-1092), point(-6773,-9007199254740995)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:411
insert ignore into `test`.`t`(`a`) values (linestring( point(20957,18896), point(-13254,4194304), point(1.243398e+308,-2097152), point(2305843009213693948,-7723), point(30587,-17649), point(914,5660), point(-23140,-9961.5898))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:415
insert into `test`.`t`(`a`) values (multilinestring( linestring( point(32695,-924), point(8646,29099), point(-2665,23764), point(-25867,-32767), point(-19937,-2537.9727), point(10527,-11595), point(-31026,1660), point(-199,1.322009e+308), point(-16685,878)), linestring( point(-5300,21243), point(-1554,3.354781e+307), point(-4038,-29649), point(-9330,-18950), point(14214,21080), point(19948,-2517), point(14352,-13554)), linestring( point(-21537,21303), point(-13180,890), point(13103,-29969), point(2147483645,23261)))),(multipolygon( polygon( linestring( point(-19735,7693), point(-30139,-18878), point(32215,-4692), point(-27084,131074)), linestring( point(20212,262144), point(-12092,2607), point(-19078,20662)), linestring( point(18017,288230376151711740), point(1.498405e+308,2516), point(-22319,5.143475e+307))), polygon( linestring( point(21675,1811), point(19107,1.720443e+308), point(21223,20648), point(-3868,-72057594037927937)), linestring( point(-23273,10923), point(-22164,27408), point(-18662,-18070)), linestring( point(-10089,471), point(2.052594e+307,-6584), point(1.855636e+307,19871))), polygon( linestring( point(15932,-3273.1504), point(2.467574e+307,17592186044412), point(-6233,-1204), point(14481,15979)), linestring( point(13276,1.786698e+308), point(4026, 2234.2979), point(1.372980e+307,8989), point(-16805,2)), linestring( point(14871,9984), point(-32526, 5976.5068), point(6.200449e+307,16901)), linestring( point(18446744073709551614,360), point(-26678,12363), point(-10765,29704), point(1073741824,-19636))))),(geometrycollection( polygon( linestring( point(-18228,-16450), point(8796093022207,3622), point(15984,11262)), linestring( point(-400,2.922569e+307), point(25027,-29618), point(-12996,-16465)), linestring( point(-25596,18559), point(3267,-16796), point(-11991,15374))),multipoint( point(-1027,30379), point(17928,13074)),polygon( linestring( point(134217727,-14190), point(29559,-30112), point(-22711,21104)), linestring( point(7146,-27007), point(9631,-31046), point(7668,-1323.0029)), linestring( point(-30003,18403), point(17711,29992), point(-28986,-14782)), linestring( point(23741,-28193), point(-8380,-10147), point(27656,-18023), point(6127,-7022))))),(point(28606,-12684)),(polygon( linestring( point(-16380,11389), point(-4468,19195), point(-26805,1.614245e+308)), linestring( point(18894,18579), point(25257,-1739), point(67108866,12696)), linestring( point(-27229,-28800), point(-6247.7148,-262141), point(30057,9893), point(-23696,-26604)))),(polygon( linestring( point(1.469671e+308,1355), point(5570,1.375937e+308), point(-27999,549755813890)), linestring( point(29579,2105), point(12941,18742), point(-5653,-15144)), linestring( point(31626,-24112), point(31566,19724), point(-47,2), point(12765,-25386)), linestring( point(26078,1.775368e+308), point(-26476,28917), point(-10225,-3672.9380)))),(multilinestring( linestring( point(-25427,6879), point(137438953473,-719), point(14124,28060)), linestring( point(-3958.3774,8188), point(19220,14043), point(18542,-18277), point( 9009.9473,30121), point(8013,20304), point(-32720,-10649), point(-18348,-22652)), linestring( point(-4467,-19383), point(-4759,-4713), point(13099,281474976710654), point(25878,-3294), point(4071,-10459), point(6.463346e+307,19779), point(7993,-16429), point(22912,-3233), point(-30116,25977)), linestring( point(-3849,8.577025e+307), point(-36,9223372036854775806), point(-18030,-5882.0801), point(-25850,-2097150), point(4294967299,1.976514e+307), point(-21034,3655), point(1099511627772,-13607), point(-23028,1138)))),(polygon( linestring( point(744,4940), point(-24935,-27691), point(-13616,-23526)), linestring( point(254,-27), point(6997,17259), point(-32493,1.364414e+308)), linestring( point( 4059.0908,4194307), point(3749,20195), point(17742,-6590), point(30969,15898)), linestring( point(-14697,2097155), point(-28558,17720), point(26290,-4490)))),(polygon( linestring( point(-19864,1152921504606846977), point(20622,-12681), point(-14397,31)), linestring( point(288230376151711741,18486), point( 9486.0156,-15949), point(1.218419e+308, 287.3086)), linestring( point(-28360,1173), point(-10604,-13510), point(3152,3340)), linestring( point(35184372088833,30809), point( 8279.8516,1.265218e+308), point(-26685,19316)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:416
select a from t where a =1  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:417
insert ignore into `test`.`t`(`a`) values (linestring( point(-18989,30360), point(479,23229), point(17297,-24156), point(12052,-21191), point(1.319742e+308,27653), point(-21687,-10159), point(-30775,3602))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:418
insert into `test`.`t`(`a`) values (point(-12177,5.295734e+307)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:419
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(-21652,-5046), point(25207,4.374446e+307), point(801,12623), point(-23030,21399)), linestring( point(1.034843e+308,6459), point(-8810,-9982), point(-30858,6963), point(22971,1.792678e+308), point(7.980556e+307,5234), point(-10998,-24708), point(-10107,1.396754e+308), point(23135,-32142), point(-25917,11336)), linestring( point(-30764,3385), point(-26662,-72057594037927936), point(-17531,-28685), point(-32459,-12648), point(22650,9569), point(24352,-23067), point(32002,22107), point(-8796093022211,13466), point(-3763,10591)), linestring( point(32036,-11157), point(-3096,-29226)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:422
insert ignore into `test`.`t`(`a`) values (geometrycollection( multipolygon( polygon( linestring( point(11851,22990), point(7.048338e+307,28484), point(-23628,5477)), linestring( point(8099,-30335), point(12330,28649), point(12233,29067)), linestring( point(-11851,-576460752303423485), point(252,32434), point(16470,-30061)), linestring( point(-8093,-1496), point(-1320,-21423), point(-26769,-22393))), polygon( linestring( point(-17114,-4521), point(562949953421308,32231), point(24152,28071), point(24691,1.545831e+308)), linestring( point(13415,19279), point(20149,2867), point(1073741825,-2248.8579), point(18806,-21053)), linestring( point(12002,25192), point(1.161480e+307,-9985), point(-6717,-16281)), linestring( point(7.785725e+307,-11855), point(12669,5985), point(10822,3.586007e+307)))),geometrycollection( point(28787,-618)),polygon( linestring( point(-7751,65540), point(29356,2.565387e+307), point(-29493,-2912), point(7.206003e+307,-3459)), linestring( point(-2693,30737), point(-17944,-9690), point(13744,14802), point(-31490,8.328057e+307)), linestring( point(1099511627777,2312), point(29602,1.633116e+308), point(4766,32772))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:425
insert ignore into `test`.`t`(`a`) values (multilinestring( linestring( point(11815,13999), point(-26914,27716), point(-20744,17), point(31777,5305), point(9007199254740993,10103), point(-25161,29250), point(25155,3.845220e+306), point(29500,13421)), linestring( point(-6056,12491)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:426
replace into `test`.`t`(`a`) values (point(-29050,-9902))  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:429
insert into `test`.`t`(`a`) values (multipoint( point(2305843009213693951,-11957), point(10572,26028), point(-68719476737,1301), point(-20118,-31562), point(-7079,-25400))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:432
insert into `test`.`t`(`a`) values (geometrycollection( point(17348,-4979),polygon( linestring( point(5106, 4332.5361), point(1.495623e+308,21160), point( 4642.2627,1.391735e+308), point(31610,13108)), linestring( point(12320,16741), point(10555,26423), point(3567,-173), point(24651,-14487)), linestring( point(23181,28072), point(-8850.8438,4820), point(2251799813685252,-18599))))),(multipolygon( polygon( linestring( point(18518,68719476734), point(284,28618), point(17912,-16754)), linestring( point(18894,20973), point(-22042,2958), point(-4187,-5547)), linestring( point(1.374647e+308,7302), point(-21115,-10749), point(2.595711e+307,-25209), point(-22670,-13426))), polygon( linestring( point(-17737,2.926880e+307), point(-6812.1719,28137), point(-18733,-6098), point(-7518,-4944)), linestring( point(-3127,-14447), point(19755,28901), point(1048580,16777217), point(-16349,1.005463e+308)), linestring( point(15995,2.572880e+307), point(-10204,29669), point(20190,22439), point(16859,-72057594037927938)), linestring( point(3885,25229), point(-21730,1.432126e+308), point(17538,31776))))),(polygon( linestring( point(1073741820,-5774), point(-24390,18503), point(-22042,1065)), linestring( point(10600,13163), point(-32505,16605), point(31019,6.067106e+305)), linestring( point(-4610,13944), point( 5313.5527,1481), point(-508,15023), point(-26716,-18402)))),(linestring( point(4707,-12014), point(12676,24600))),(geometrycollection( multipoint( point(2915,1073741824), point(-2425,8.367761e+307), point(-17734,19640), point(5898,1.452929e+308), point(-24695,-27331), point(-23272,9.701289e+307), point(-19367,-24877), point(-6293,1295), point(771,-1073741825), point(-12808,-6133)),point(-21046,27893))),(multipolygon( polygon( linestring( point(-4707.6060,-4400), point(-31369,3772), point(1.143877e+308,8558)), linestring( point(9655,30100), point(679,-15998), point(-7789,-27896)), linestring( point(21815,-9112), point(-14229,9.967487e+307), point(-24891,-29056), point(-31165,5032)), linestring( point(-28313,2.433443e+307), point(12960,-15725), point(8.470834e+307,22129))), polygon( linestring( point(7.242062e+307,-11482), point(20017,16625), point(-3351,24933)), linestring( point(6054,2.531241e+307), point(17774,-1331), point(-9036,23468), point(13545,1540)), linestring( point(-1048577,-25878), point(-6645.3418,27770), point(29507,16438), point(23477,17593)), linestring( point(-7630,-5743), point( -600.9551,4460), point(-30449,641))))),(linestring( point(-24575,12))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:433
insert into `test`.`t`(`a`) values (multipoint( point(0,8925), point(3111,-2251799813685249), point(16333,2.704856e+307))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:435
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(4398046511102,4691), point(5180,-30643), point(1073741825,27152), point(-274877906942,14382)), linestring( point(29798,-11417), point(27468,33554433), point(-28035,8.712110e+307)), linestring( point(14544,21723), point(-25244,-26393), point(12205,-7914.3955)), linestring( point(16787,-28060), point(-4650,15371), point(29720,-27354), point(-27507,24523))), polygon( linestring( point(-16443,10940), point(27108,20892), point(24805,19525), point(-6556,17031)), linestring( point(24756,-393), point(13305,7646), point(16056,-5842.2134), point(13600,-23163)), linestring( point(10427,125), point(134217730,18761), point(7272,-1489), point(11578,1766)), linestring( point(-3498,68719476740), point(9108,29206), point(144115188075855868,-32031), point(-31723,-8388607))), polygon( linestring( point(-21646,4439), point(-31549,-18352), point(22597,3.451591e+307), point(18222,1657)), linestring( point(-12996,1070), point(23874,-22205), point(29608,30488)), linestring( point(-27113, 8877.5059), point(7.889169e+307,4032), point(6746,-32728), point(9,-5212))), polygon( linestring( point(-9462,7985), point(-12008,31584), point(27661,-7861)), linestring( point(31813,11610), point(-18302,14140), point(30498,-5637)), linestring( point(21973,1.590958e+308), point(-10622,14195), point(-11612,-25706), point(2604,-23087))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:436
select a from t where a ='1'  ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:439
insert ignore into `test`.`t`(`a`) values (geometrycollection( point(-15467,8939),linestring( point(31267,12358), point(562949953421308,1.499059e+308), point(3.609253e+306,-22038)),polygon( linestring( point(-25708,18003), point(31588,19704), point(5,3155), point(22640,4.355073e+307)), linestring( point(-2395,22887), point(21267,4294967293), point(-25327,13856), point(-14346,18331)), linestring( point(-18378,23699), point(10974,-11265), point(14815,18689))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:441
insert into `test`.`t`(`a`) values (point(-20906,17975)),(polygon( linestring( point(16915,32447), point(1073741826,-13941), point(6,-30884)), linestring( point(5847,1.293478e+308), point(1.236285e+308,4339), point(18707,31001)), linestring( point( 9377.2773,17419), point(-8325.9961,-20023), point(65536,-22942), point(-22191,-7958.6211)), linestring( point(-4829,-1569.2295), point(-30191,-140737488355326), point(-18887,7.343768e+306)))),(multipoint( point(2251799813685250,22176), point(-24146,6705), point(-18694,-134217726), point(2097153,-27270), point(1.671880e+308,-29433), point(-13976,-2305843009213693950), point(28606,3.331966e+307), point(22713,-8892), point(-11204,6312), point(-23337,28229))),(multilinestring( linestring( point(-30188,-8869), point(1.679681e+308,30869), point(3.513146e+307,-4180), point(8820,-10056)), linestring( point(13407,-21443), point(-7976,-4580.3452), point(6.234685e+307,549755813892), point(10119,-24131), point(31089,28503), point(6271,-13490), point(6305,-2011), point(-19257,-1742), point(27218,-29149)), linestring( point(31814,13320), point(29179,-3990)))),(geometrycollection( polygon( linestring( point(-4503599627370494,11504), point(-25377,20996), point(-4059.4463,1.162368e+308)), linestring( point(-30139,1.567309e+308), point(-65535,23882), point(18057,-30342), point(9.930460e+307,-21900)), linestring( point(11528,18245), point(-18670,4032), point(-25948,-5656), point(-11473,-17179869187)), linestring( point(-28676,17349), point(-2219.5664,26993), point(26876,-29837))))),(multilinestring( linestring( point(-29481,-24811), point(-22512,5927), point(9.873752e+307,11), point(-4579,-17343), point(67108862,-6672), point( 439.3662,2717), point(-16341,-29662), point(9784,28868), point(8589934596,-13733), point(-19484,29290)), linestring( point(-15930,-21332), point( 4292.1240,17552), point(-13282,17654), point(1.495610e+308,7201), point(-28254,2305843009213693952), point(15539,-30252), point(-3796,-15275)), linestring( point(-9692,18014398509481982), point(-8504,22505), point(11575,-20844), point(9574,17259), point(4080,-5231), point(137438953476,4819), point(-29947,168), point(29113,35184372088836)))),(geometrycollection( point(16578,-7670),linestring( point(4366,10602), point(1955,8.490801e+307), point(-2100,25909), point(1.096674e+308,-2889), point(9281,-16169), point(28071,28615), point(8589934591,-21849), point(17426,-8388604), point(-16052,-31433), point(1.674696e+308,27899)),multipoint( point(-25522, 2930.2598), point(2.493031e+307,2.334761e+307), point(-29658,16381), point(-623,-11375)))),(multilinestring( linestring( point(-3695,11028), point(-16702,25076)), linestring( point(9104,7264), point(21361,-28803), point(1.296333e+308,-380), point(14653,-32151), point(3.108263e+307,16948), point(-5405,-13375), point(16238,9.879583e+307), point(4611686018427387905,-14078), point(27341,-9948)), linestring( point(1125899906842626,1.732648e+308), point(4.059889e+307,8388606), point(-2048.2822,27038), point(11844,1.480425e+308), point(-23472,-27132), point( -940.6191,16008)))),(multilinestring( linestring( point(-1314,-6042.6421), point(14353,-30451), point(-16783,-5244), point(-6135,1.508487e+308), point(-2721,801), point(134217732,3772)), linestring( point(-18894,-19765), point(-23588,578), point(-13259,8418), point(-15503,-2192), point(-7398,-2377), point(-27004,23514), point(-18617,836), point(9265,-20854), point(-4159,23453), point(30748,-13774)), linestring( point(20504,-19770), point( -753.5840,-6423), point(11193,23805), point(-10357,-27580), point(-28408,-20892), point(-14029,6.565759e+307), point(-7490,21965), point(2047,15269), point(17898,-30394)))),(linestring( point(1.215107e+308,-12758), point(18769, 1575.9893), point( 2405.2578,-2484), point(-6995,23081), point(1.277228e+308,1.260376e+308))),(polygon( linestring( point(-9420,-14039), point(3,-4901), point(17768,-2854), point(8.119368e+306,0)), linestring( point(26853,9742), point(-5244,10552), point(-7016,22815), point(6794,46)), linestring( point(1.470360e+308,9514), point(-3900,30182), point(29016,-22047)))),(multipolygon( polygon( linestring( point(19830,13985), point(-30590,18246), point(24583,-16234)), linestring( point(23797,31270), point(20404,18898), point(-6327.6045,27086)), linestring( point(29918,10260), point(-287,-8522.6133), point(6.057596e+307,-10615))), polygon( linestring( point(-31069,16714), point(-6650,137438953472), point(-29664,18465), point(-4075.8032,259)), linestring( point(-3675,-12771), point(13361,-7732), point(-19709,32733)), linestring( point(16313, 164.6406), point(7.253743e+307,28405), point(-2154.8237,31427), point(-1240,-19162))), polygon( linestring( point(274877906945,17307), point(-20701,28764), point(-13398,-25713), point(-28098,-18445)), linestring( point(9.515263e+307,-26319), point(13368,5384), point(1914,-29471), point(-17144,10676)), linestring( point(-4396,579), point(-22691,-6955), point(8.828508e+307,-11817))), polygon( linestring( point(1.533252e+308,4503599627370495), point(-13383,-18397), point(-13751,-9951), point(20266,17576)), linestring( point(-14954,25359), point(24421,-9205), point(17055,10)), linestring( point(1.095732e+308,-6873), point(19489,11717), point(5973,-18443))))),(point(-15396,-9811)),(linestring( point(8,-26318), point(35184372088834,-24747), point(-15988,17337))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:442
insert into `test`.`t`(`a`) values (point(-4744,-28612)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:444
insert into `test`.`t`(`a`) values (geometrycollection( geometrycollection( linestring( point(1.668452e+308,-1048579), point(-3950.1299,23815), point(-9095,20866), point(-16469,1.782825e+308), point(-23634,24324)),multipolygon( polygon( linestring( point(20909,1.133220e+308), point(25320,-17097), point(6945,25187)), linestring( point(-10139,7340), point(1211,-9674), point(-5826,7879), point(2199023255551,29)), linestring( point(-30459,18701), point(-24751,-31346), point( -24.0215,17712))), polygon( linestring( point(18664,-20140), point(-27866,-28396), point(10356,-4557), point(23910,31763)), linestring( point(8589934592,4677), point(-2839,-3627), point(-14387,-16704), point(1.280857e+308,1.016197e+308)), linestring( point(7515,3569), point(30790,28248), point(6.532564e+307, 284.2754), point(-6726,3758)), linestring( point(15244,22637), point(4101,28067), point(1.309921e+308,-35184372088828), point(27022,24464))), polygon( linestring( point(-13869,-32527), point(-2878,-13341), point(-5060,-23233)), linestring( point(-30831,62), point(5.393594e+307,4611686018427387902), point(-18966, -976.8193)), linestring( point(32644,2.640156e+306), point(-31535,33554431), point(-1581,262146))), polygon( linestring( point(9.058140e+307,-9223372036854775805), point(1.497453e+308,25780), point(-10111,1.671026e+307)), linestring( point(-26184,8975), point(253,-24563), point(-18332,-30041)), linestring( point( 8794.8613,-8984), point(-9815,1.442711e+308), point(-19191,-2563))))),point(12999,-19939))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:446
insert into `test`.`t`(`a`) values (multipoint( point(27383,-3696.7119), point(2.485196e+307,1.302941e+308))),(multipolygon( polygon( linestring( point(5.383798e+307,5173), point(8589934591,-31876), point(22994,23119), point(-1178,20251)), linestring( point(1.462520e+307,-19350), point(10360,-7469), point(-1976,-20771)), linestring( point(-20835,13540), point(62,4.602217e+307), point(4194305,21642), point(4,13969)), linestring( point(-22231,14264), point(-18828,13010), point(-30238,-16435))), polygon( linestring( point(2.000727e+307,-10306), point(252,-22125), point(-24799,8754)), linestring( point(25879,17969), point( 8595.9863,27807), point(15515,9522), point(-13381,-26686)), linestring( point(-6190.9722,-23525), point(4230,-15621), point(14357,-5337), point(23717, -695.4053)), linestring( point(4150,13856), point(23076,22807), point(2793,25044))), polygon( linestring( point(268435455,17423), point(4075,8961), point(-16277,-8874)), linestring( point(-27382,401), point(-12385,21849), point(7.787883e+307,-31438), point(-3553,17480)), linestring( point(10778,23512), point(1.699792e+308,-14070), point(-11978,21399), point(-246,4095)), linestring( point(2035,8195), point(12911,-4098), point(-4473,-2770))))),(multipolygon( polygon( linestring( point(-16402,-6330), point(1.662125e+308,29800), point(10517,-15120)), linestring( point(-14308,-16720), point(2097149,29316), point(32366,-21839), point(16057,-599)), linestring( point(-10249,-4153), point(20411,24236), point(23138,1.415368e+308)), linestring( point(-9805,1.785346e+308), point(29766,29541), point(15348,15893))), polygon( linestring( point(1.280324e+308,33554429), point(-1614.3008,17118), point(16780,27696)), linestring( point(3,17042), point(27926,-7222), point(12525,9)), linestring( point(28691,-8006), point( 6400.8105,-30469), point(-1375.1875,-4955)), linestring( point(-1670.2783,8.160203e+307), point(6885,61), point(8049,1.696796e+308))), polygon( linestring( point(17382,12696), point(-5826,7.529585e+306), point(-7786.0293,-8439)), linestring( point(9972,-21047), point(1.174050e+308,8618), point( 1434.2490,-1698), point(-31328,21174)), linestring( point(-21289,8514), point(-31762,-549755813886), point(-22296,24992))), polygon( linestring( point(8.196725e+307,2731), point(-18313,2.856759e+307), point(19286, 3847.9004), point(-126,-28866)), linestring( point(8323,1.126864e+308), point(-274877906945,-21611), point(29857,-3541), point( 4755.3066, 5445.3447)), linestring( point(-28589,17864), point(-28434,14739), point(-11256,-25886)), linestring( point(2339,11296), point(509,-11587), point(-29374, 5530.7412))))),(polygon( linestring( point(2.966497e+307, 5678.5313), point(-5704.3901,-31685), point(5921,-5507)), linestring( point(13443,-1296), point(32433,2.330378e+307), point(-24016,-4761), point(19603,-3154.8857)), linestring( point(1.634736e+308,-3960), point(11426,-30949), point(5498,-3966)))),(geometrycollection( multipoint( point(1.544168e+308,1.174761e+307), point(6053,19081), point(-6106,-1636), point(1753,26197), point(-9394.9404,7361), point(28079, 3553.7842), point(137438953469,14735), point(-9760,549755813890), point( 6565.5449,2212), point(-2125,-14048)),geometrycollection( linestring( point(13664,-15911), point(-25768,17099), point(6765,-31902), point(-21514,-16380)),geometrycollection( point(21024,15658)),geometrycollection( multipolygon( polygon( linestring( point(281474976710658,22875), point(12,-536870908), point(-18547,9.035047e+307)), linestring( point(-6572.5801,-67108867), point(25656,2147483649), point(-11502,-5176)), linestring( point(1322,9536), point(1.298052e+307,16470), point(-26953,7604), point(8796093022205,30883)), linestring( point(-29873,-220), point(11582,-17003), point(15567,-11), point(9159,-1192.7461))), polygon( linestring( point(-15206,-4620), point(2199023255550,29527), point(14716,17634)), linestring( point(6257,30862), point(-1698,30182), point(1.052100e+308,10656)), linestring( point(3634,1.200551e+308), point(30338,9809), point(-4513,28326), point(17592186044412,15362)), linestring( point(3.938839e+306,22781), point(-23045,1.572474e+308), point(-31913,-10766)))),linestring( point(3.887841e+307,27618), point( 6489.5371,5.362408e+307)))))),(linestring( point(-18828,19514), point(1.229698e+308,36028797018963965), point(30899,22157), point(15492,15672), point(-23457,-20055), point(7481,19363), point(-4137,15150), point(1.604930e+308,11608), point(7170,18188), point(2305843009213693954,1.765968e+308))),(point(1.037246e+308,-35184372088832)) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:448
insert ignore into `test`.`t`(`a`) values (polygon( linestring( point(-16132,-4398046511105), point(-24599,-12350), point(-7101,-6877), point(1679,12706)), linestring( point(14834,-24057), point(-16154,26236), point(28789,9497)), linestring( point( 3489.6865,31860), point(23097,2.364184e+307), point(-24089,-28580)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:449
insert ignore into `test`.`t`(`a`) values (multipoint( point(32607,5.984332e+307), point(-23398,6609), point(-17592186044413, 4402.2100))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:454
insert into `test`.`t`(`a`) values (point(28606, 1887.1396)),(linestring( point(1.254843e+307,1.778989e+307), point(1.298147e+308,1048579), point(-9068,4.505438e+307), point(20451,-9795), point(7.660183e+307,-23424), point(4542,9688), point(1.562260e+308,24237), point(5071,1.712304e+308))),(multipolygon( polygon( linestring( point(30633,-14621), point(1.415758e+308,1.391212e+308), point(-32382,1.777706e+308), point(-20894,-6457)), linestring( point(1.725971e+308,15602), point(2443,-1022), point(15127,24622)), linestring( point(-20378,28186), point( 6873.9004,-9918), point(6793,126), point(-19004,-9010.3584))), polygon( linestring( point(26931,-11100), point(23088,536870911), point(-3530,19865), point(4503599627370495,-25186)), linestring( point(-27092,-17153), point(16656,17088), point(19704,-32387), point(-21016,27010)), linestring( point(29118,28125), point(-9215,30062), point(7.108087e+307,31397), point(-29890,-2991)), linestring( point(6.932320e+307,-16986), point(20075,28043), point(1.888505e+306,-18370))), polygon( linestring( point(-16939,-7658), point(-30314,27441), point(31509,-9748)), linestring( point(131075,32425), point(29693,9007199254740994), point(10855,7284), point(9233,-3562)), linestring( point(-23545,-2900), point(16787,26763), point(6008, 7334.8027), point(19649,30520)), linestring( point(15038, 9915.0117), point(6085,1262), point(7.063082e+306,1.690120e+307), point(-842,11316))), polygon( linestring( point(-14017,-8576), point(3429,19154), point(-4406,-9572), point(-14263,1125899906842628)), linestring( point(-2710,12331), point(15418,12282), point(1.425181e+308,-17885)), linestring( point(-19054,-15054), point(-2964,-15714), point(-32058,-12187), point(-6078,1.478138e+308))))),(point(5.770519e+307,1.094453e+308)),(multipolygon( polygon( linestring( point(8429, 7053.4648), point(-22987,13515), point(-29156,1833)), linestring( point(28601,-9863), point( 5942.5967,17179869180), point(-3033,22640), point(-27598,-2939.8491)), linestring( point(18888,3.129763e+307), point(2.064057e+307,15036), point(7.529590e+307,-24241))), polygon( linestring( point(19985,9918), point(-16171,-30491), point(-8690,1.574288e+308)), linestring( point(-13057,-1015), point(23359,-13986), point(17592186044413,22764), point(18718,2097153)), linestring( point(16232,-15999), point(25058,4356), point(9223372036854775804,-24671)), linestring( point(-27994,3443), point(-26891,28989), point(-28707,17886))), polygon( linestring( point(20098,-22453), point(19490,1.014838e+307), point(17923,-15090), point(1.284245e+308,-26451)), linestring( point(14648,-25889), point(17296,3076), point(5104,6006)), linestring( point(26350, 8704.5684), point(-16729,19523), point(-11440,-15190))))),(linestring( point(1.656272e+307,1.321914e+308), point(-1440,9388), point(26216,18867), point(4520,-5107), point(258,19492), point(-29070,18313), point(1822,-711))),(polygon( linestring( point(10222, 7576.4766), point(-33554434,29143), point(-8385,1.495695e+307)), linestring( point(16175,0), point(8425,26912), point(-25952,24896)), linestring( point(-18737,-4155), point(8906,-27385), point(5563,-32189)))),(multilinestring( linestring( point(15830,18529), point(-34359738371,-3847), point(-3867.9512,23323), point(-2147483647,10326), point(35184372088834,20459), point(768,18483), point(23234,17554)), linestring( point(-3791,576460752303423489), point(18368,22655), point(9130,1.669043e+307), point(-13691,20032), point(2147483646,3.150349e+307), point(13053,2305843009213693952), point(20249,576460752303423484), point(-7572,14109), point(1.062690e+307,891), point(20132,17656)), linestring( point(21890,1259), point(-3472,9167), point(6740,8724)), linestring( point(12998,29451), point(15610,-19522), point(125,-31178)))),(geometrycollection( polygon( linestring( point(-12207,-6392), point(-14432,-17996), point(-22121,11190), point(-1438,-17776)), linestring( point(-22557,-28116), point(1336,11564), point(29938,-29741), point(19983,8.594007e+307)), linestring( point(1128,-10509), point(-15876,-30110), point(-256,-5438))))),(multipoint( point(28229,1.155500e+306), point(20674,12659), point(-10678,-21696), point(-25976,16029), point(31991,24508), point(-130,3.107205e+307), point(948,-14793), point(-8388607,1.587890e+308))),(multipolygon( polygon( linestring( point(18014398509481981, 5452.4268), point(27257,-19790), point(-10655,1.238484e+308)), linestring( point(-22050,6290), point(1.129212e+308,134217732), point(-8176.0762,-5212.5479), point(-25213, 3080.0908)), linestring( point(-10812,32451), point(16671,-11534), point(16090,2932), point(-7809,12070)), linestring( point(262147,23829), point(-31804,-22136), point(-8206,-28080), point(1125899906842626,8388604))), polygon( linestring( point(23730,-27315), point(-32152,-14725), point(-31351,5.071625e+307), point(549755813890,20547)), linestring( point(2.444379e+307,-2077.5210), point(14067,17684), point(1099511627774, 4366.1533)), linestring( point(9223372036854775807,22798), point(-10529,-14819), point( 8338.4141,-2339))), polygon( linestring( point(26339,9572), point(4194305,288230376151711740), point(-8487,32575), point(-3247,29558)), linestring( point(8191,-26468), point(1.221662e+308,17814), point( 4062.5898,6.093511e+307)), linestring( point(-29961,8594), point(24860,-22413), point(609,15163), point(-1035,-20660)), linestring( point(-25916,17138), point(28604,-19991), point(21079,-29259))), polygon( linestring( point(18043,-18403), point(-8838,25376), point(11234,-27433), point(20396,779)), linestring( point(32262, 7154.6016), point(1.158968e+308,19), point(29154,23360), point(-4396.8154, 4732.2275)), linestring( point(-17774,-20450), point(4599, 5607.0947), point( 1625.4492,17997), point(18772,27346))))),(multilinestring( linestring( point(-9223372036854775807,-23319), point(-23292,-18136), point(-20955,-4294967298), point(-19060,-5321), point(-9719,-16957), point(-8207,7.256367e+307)), linestring( point(8796093022211,27973), point(25794,-6664), point(-2262,3605), point(22307,19340), point(12719,7.916607e+307), point(36028797018963969,9.767857e+307), point(3566,-4196.4858)))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:458
insert into `test`.`t`(`a`) values (geometrycollection( point(-21880,29370),multipolygon( polygon( linestring( point(16048,-17794), point(-13554,12992), point(15094,26710)), linestring( point(24557,17171), point(3229,6871), point(-23947,13498)), linestring( point(-26388,-12561), point(-16702,26779), point(-25915,2816), point(3.409715e+307,7.192742e+307)), linestring( point(4060,10410), point(23538,-19322), point(15310,2047))), polygon( linestring( point(7392,-18430), point(22214,1.606313e+308), point(27754,7118)), linestring( point(1,4741), point(-6344,12643), point(31342,-19355)), linestring( point(-11745,4097), point(-21182,-14741), point(20190,-5388.3364), point(-21641,8725)))),multipolygon( polygon( linestring( point(1.071153e+308,14401), point(4.394162e+307,-5312), point( 3948.4082,23298), point(-13076,5.551021e+307)), linestring( point(24427,9833), point(1615,15559), point(1.402404e+308,-8388608)), linestring( point(3.518541e+307,3494), point(30874,22029), point(-11618,-29574), point(35184372088832,25796)), linestring( point(-19766,29564), point(27279,-16709), point( 1522.4072,-2337))), polygon( linestring( point(25763,12708), point(-5261,1492), point(1099511627780,-2127)), linestring( point(10099,17402), point(-16814,11387), point(-5646,-4478)), linestring( point(6.173048e+307,-20603), point(-31860,-17509), point(-21167,-21091), point(-13516,-15751))), polygon( linestring( point(-22854,29204), point(-10045,-18436), point(17704,-14519), point(29636,2.931059e+307)), linestring( point(-27704,9306), point(4.465174e+307,27953), point(-12474,18705), point(6.580152e+307,6816)), linestring( point(10688,22356), point(1073741825,7943), point(17283,22760)), linestring( point(22534,-1401), point(1027,-31284), point(1.091444e+308,-8589934590))), polygon( linestring( point(-16777214,6.664624e+307), point(1.107780e+307,-5822), point(-6629,4924), point(4398046511102,3369)), linestring( point(-30958,14478), point(-4653,-27998), point(-24493,23823)), linestring( point(2147483650,15871), point(2.378120e+307,456), point(31663,13940)), linestring( point(-22841,-23162), point(26792,28130), point(7442,9.061885e+307)))))),(multipoint( point(-12018,-31346), point(-16980,-28946), point(-27455,70368744177662), point(-5906,26944), point(31887,-2252), point(-12311,-8585), point( 6620.4395,-32736), point(32621,5686), point(-10622,-1495), point(14378,4194306))),(linestring( point(-21519,21923), point(10000.2871,32741), point(21027,-30308), point(5542,22189), point(-26129,-11342), point(-10130,-28726))),(linestring( point(3.280331e+307,-20118), point(28626,8190), point(-536870915,-23573), point(-1056,29331), point(-4636,12055), point(-1006,1.664325e+308), point(-27916,731), point(-8540,21793), point(-11733,-24806), point(17752,-4912))),(multipolygon( polygon( linestring( point(17911,-4503599627370492), point(25407,-31997), point(10378,288230376151711746)), linestring( point(21694,14153), point(-1279,-29003), point(-6124,17198)), linestring( point(-262143,32069), point(-11195,25366), point(-26125, 3654.6895), point(-8630,2471)), linestring( point(1.718851e+308,14124), point(8910,-23290), point(-9941,-22624))), polygon( linestring( point(6.473264e+307,5960), point(-1081,-11875), point( 6326.2412,13249)), linestring( point(1717,21157), point(-11592,3.203959e+307), point(1099511627772,-28605)), linestring( point(11518,-14312), point(20387,4295), point(8.761990e+307,7), point(-9058.5625,2.194936e+307)), linestring( point(4.093491e+307,5.052291e+307), point(8589934593,4289), point(27888,31846))))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:460
insert into `test`.`t`(`a`) values (linestring( point(-18816,-13157), point(19298,10173), point(21290,5744))),(point(-2241,1.210392e+308)),(linestring( point(-439,-19444), point(1.504625e+308,1.410414e+308))),(multipoint( point(21352,3.835753e+307), point(-25228,17773), point(11557,1.295892e+308))),(linestring( point(508,-7618), point(19890,17493), point(-17510,1125899906842628), point(8807, 2549.3955), point(5834,-7089), point(-12403,6.375429e+307))),(linestring( point(-24669,-2199), point( 493.3926,3.486936e+307), point(11158,1900), point(16114,-7036), point(-15169,8110))),(linestring( point(-3038,4184), point(-7732,14788), point(6970,-12130), point(-29672,-28313), point(-6678,24598), point( 4124.6777,14636), point(30395,4294967295))),(point(24265,3428)),(multipoint( point(-27272,1.527266e+308), point(27198,-17173), point(-11551,5502))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:461
insert ignore into `test`.`t`(`a`) values (linestring( point(1.125604e+308,-5422), point(-8413,4), point(8822,-1738), point(32413,-8704), point(-5663,19470))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:463
insert into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(8397,-4611686018427387906), point(-11468,-26877), point(1,-27449), point(-17592186044418,-286)), linestring( point(-2616,8494), point(4397,2.145571e+307), point(29507,3110), point(17180,68719476735)), linestring( point(-18613,658), point(-4053,68719476738), point(12126,-16698), point(7668,1152921504606846975)), linestring( point(15986,2281), point( -313.5996,17485), point(27982,-8394), point(15168,-32666))), polygon( linestring( point(-17105,-17906), point(-18014398509481986,-12232), point(-14061,22434)), linestring( point(-30604,-9890), point(23101,24593), point(17790,-18112)), linestring( point(1125899906842627,-58), point(-32573,34359738364), point(26940,-8700), point( -81.3955,14192))), polygon( linestring( point(-8190,1.304961e+308), point(5.740393e+307,8766), point(-11338,13414)), linestring( point(28278,-7414), point(5.352789e+307,-24302), point(17359,-272)), linestring( point(29783,-7023), point(21820,29950), point(2115,-7196.2432), point(8.546372e+307,-18663)), linestring( point(8.573737e+307, 9660.2031), point(15297,21638), point(-30102,-12420), point(5.955247e+307,-4030))))),(polygon( linestring( point(-6413,16988), point(-12422,21700), point(9547,-32251)), linestring( point(16553,-27626), point(-2051,20115), point(576460752303423489,10602), point(-4904,1.686937e+308)), linestring( point(3621,28972), point(-28252,9807), point(12157,-140737488355327), point(23735,1.699440e+308)), linestring( point(1.639202e+307,15766), point(-21555,1.937334e+307), point(23149,-20288), point(-29027,7.632429e+307)))),(geometrycollection( linestring( point(-10801,-15000), point(1.053879e+308,-5821), point(4.537315e+307,-14997), point(-4093,-9301), point(9.935730e+307,-14476), point(13248,-10964), point(30079,-31062), point(-30610,8.363150e+307)),multipolygon( polygon( linestring( point(-14568,-12434), point(7841,28213), point(4294967296,-2305843009213693952)), linestring( point(1.407857e+308,1.768402e+308), point(-23380,4.048324e+306), point(14512,29168)), linestring( point(-2896.5503,-2050), point(-23554,10932), point(1.648284e+308,-27146))), polygon( linestring( point(14275,-28234), point(10255,26948), point(2895,-28334), point(1.739116e+308,-18659)), linestring( point(-4410,6505), point(16635,-6919), point(-13454,26303)), linestring( point(21942,-26243), point(-1359,8.563653e+307), point(-7573,-9559)), linestring( point(1.050530e+307,23357), point(8.725878e+307,-8914), point(15677,8433))), polygon( linestring( point(-24219,18570), point(281474976710655, 6452.3457), point(15245,-1152)), linestring( point(13564, 8451.0410), point(868,-12283), point(7104,2605), point( 9027.8945,1.456937e+308)), linestring( point(23445,9.033563e+307), point(-20415,1099511627774), point(-17511,3059), point(-30033,25345)), linestring( point(-3521,-6507), point(-3482,-15286), point(-20200,32538), point(5290,6.501437e+307))), polygon( linestring( point(-30386,6.665706e+307), point(-27269,-20666), point(2.871052e+307,-20083)), linestring( point(7,-29638), point(-10646,1.501737e+308), point( 1937.4678,-22663), point(23628,29370)), linestring( point(2251799813685245,1.278936e+308), point(3202,-10232), point(1809,536870914)), linestring( point(4240,536870916), point(17528,26397), point(-16470,23988)))),polygon( linestring( point(-2053.5996,-1054), point(9811,1.544018e+308), point(-1181.6201,4358)), linestring( point(-20604,-11990), point(-24736,-5580), point(-31331,1.344124e+308)), linestring( point(1023,-8577.9170), point(14334,6820), point(15,-13424))))),(multipolygon( polygon( linestring( point(-3776,-27734), point(-15457,11442), point(70368744177660,14094)), linestring( point(-6944,-23404), point(-6667,16034), point(-7253, 9787.8965), point(7.423362e+307,1.003149e+308)), linestring( point(-16718,-18254), point(-572,10401), point(5474,5.851505e+307), point(1.551777e+307,-19888))), polygon( linestring( point(4855,-7629), point(6.219944e+307,-15066), point(-30278,18961), point(2044,61)), linestring( point(-23544,-28884), point(35184372088834,29687), point(3.804445e+307,13834)), linestring( point(137438953474,-5670), point( 9560.7969,-17435), point(-6006,-30690)), linestring( point(8335, 9878.4043), point(9.357043e+307,23060), point(2593,-7386), point(-18836,26871))), polygon( linestring( point(7.573108e+306,-31837), point(-8796093022206,1.319860e+308), point(1125899906842626,-32096)), linestring( point(-1700,28837), point(-24611,-22405), point(19538,536870909)), linestring( point(1073741822,2147483650), point(23348,6), point(20486,128), point(14959,17272)), linestring( point(1.512004e+308,-29315), point(-4449.0313,-717), point(-26974,9.579868e+306))))),(polygon( linestring( point(21906,21215), point(1.189838e+307,2305843009213693952), point(29610,6719)), linestring( point(-27105,-19047), point(-8233,-10610), point(3.274680e+306,-13743), point(2199023255556,-17772)), linestring( point(-22494,13167), point(13583,-30411), point(13693,-9507), point(-720,-16902)), linestring( point(478,6749), point(8.051191e+307,-5212), point(-1503,1.638377e+308)))),(geometrycollection( multipolygon( polygon( linestring( point(-9109,-31924), point(30984,-3011), point(-30456,15845)), linestring( point(1.214313e+308,9.014142e+307), point(12631,8.204547e+307), point(8.600822e+306,-31378), point(7.690446e+307,2894)), linestring( point(9606,-4025), point(-3750,8070), point(-9751,-14347)), linestring( point(28179,2.554693e+307), point(26093,32293), point(7767,4))), polygon( linestring( point(-35184372088832,-1021), point(-3582.4409,20078), point(-16460,131076), point(-11555,4611686018427387906)), linestring( point(11278,23643), point(24056,23143), point(-4398046511104,-13114)), linestring( point(28580,24037), point(508,-20570), point(-3386,-10652), point(-13038,-23932))), polygon( linestring( point(-3636.2324,1.616950e+308), point( 9240.3828,-24482), point(19215,-6563), point(-8156,10006)), linestring( point(-13613,15342), point(-9895,17850), point(25437,-13865)), linestring( point(-3808,17139), point(24436,68719476738), point(4.507240e+307,18165)), linestring( point(1.420666e+308,5.688899e+307), point(6101,-25990), point(31038,-12222), point(-1015,30175)))),linestring( point(-62,19488), point(-19624,-668), point(6504,-19104), point(-24685,-11144)),multipoint( point(-19415,10683), point(-25980,32139)))),(geometrycollection( polygon( linestring( point(1192,-11146), point(252,-16974), point(-30746,20614), point(3.035316e+307,-31636)), linestring( point( 2468.7617,1.366378e+308), point(2950,-131075), point(24781,7232), point(-1548,-20401)), linestring( point(-11273,-20407), point(9007199254740996,-19031), point(16216,28901), point(8780,-9457)), linestring( point(27865,24082), point(-67108867,4.648545e+307), point(18380,15214), point(-24636,21034))),point(25914,9938))),(multipolygon( polygon( linestring( point(3.486991e+307,16860), point(16031,-3104), point(20440,1.705533e+308), point(10706,5.383224e+307)), linestring( point(16210,21945), point(-159,1.403174e+308), point(31249,-32408)), linestring( point(-15036,18287), point(18422,15043), point(8.229798e+307,-19484), point(6698,30284)), linestring( point( 2814.8389,1.586567e+308), point(23899,1.176465e+308), point(-20851,2982), point(-15564,-6352))), polygon( linestring( point(-30545,-2969), point(-6306,15446), point(31346,22266)), linestring( point(11208,27346), point( -715.4385,-28906), point(-30879,10578)), linestring( point(17100,31359), point(15266,17213), point(-9223372036854775807,27234), point(-268435459,-11803)), linestring( point(-13577, 8034.3711), point(28578,20752), point(15399,-2507), point(5.576961e+307,-26135))))),(geometrycollection( geometrycollection( polygon( linestring( point(24865,1236), point(29612,1.436500e+308), point(-31246,11908)), linestring( point(26574,-3651), point(23568, 846.8389), point(20174,-23166), point(274877906948,2249)), linestring( point(-16623,-1541), point(-4124.8589,1.315759e+308), point(-7365,-19129), point(-21553,-2552)))),polygon( linestring( point(5753,14972), point(-24610,805), point(22414,16833), point(1.023507e+308,9.924610e+307)), linestring( point(-10820,26468), point(11634,3.194625e+307), point(1,-3163)), linestring( point(-7008.3364,2.414334e+307), point(10878,19929), point( 2588.4033,-3729), point(13038,60)), linestring( point(12051,-24912), point(4126,-31166), point(1.237800e+308,-1488), point(446,-21419))))),(linestring( point(-1152921504606846975,8796093022209), point(-14520,11961), point(68719476733,15725), point(-260,10858), point(-5092,3529), point(-32766,9634), point(129,7322), point(27710,-15203), point(1.768127e+306,22154), point(21802,22476))),(multipoint( point(21689,9459), point(-21699,3084), point(3991,6175), point(-27765,-10803), point(-3811,-27356), point(1.000810e+308,-14545), point(19037,15300), point(-18545,4611686018427387902), point(8.594300e+307,1.452770e+308))),(linestring( point(-16797,23660), point(-7004,4014), point(5325,11108), point(2923,-3404), point(-24950,1099511627774), point(19096, 7254.9824), point(-24550,8.160259e+307))),(multipoint( point(28315,-25272), point(31423,29900))),(linestring( point(24697,12848), point(7050,1.775950e+308), point(-5811,-524284), point( 5044.5762, 5645.5244), point(-11599,-2226.6172), point(-19235,1.308800e+308))),(multipoint( point(8383,2636), point(-288230376151711741,9.007476e+307), point(12615,262143), point(13888,-3970), point(-25953,15751), point(8388612, 7610.5039), point(9007199254740990,-3), point(21139,21128))) ;
--#
-- source: suite/innodb_gis/t/gis_split_inf.test:465
insert ignore into `test`.`t`(`a`) values (multipolygon( polygon( linestring( point(-3864,-11682), point(17387,-20271), point(1.507978e+308,-23195)), linestring( point(7408,17076), point(17289,17179869182), point(-17735,-17700)), linestring( point(-22049,-7620), point(-13984,19219), point(12680,67108868), point(-2912,-7373.1572))), polygon( linestring( point(20902,-1138.7539), point(10838,1.748969e+308), point(-3401,-2435)), linestring( point(1911,-9183), point(-28639,1059), point(-23134,-17725), point(1.239489e+308,3.988243e+307)), linestring( point(-17573,-4312.0391), point(21224,3780), point(27480,4086)), linestring( point(36028797018963971,29331), point(-31487,1.277729e+308), point(9.007370e+307,12980), point(-9356,-20534))), polygon( linestring( point(18129,1.503197e+308), point(11779,-9147.9990), point(-8603.1064, 373.0166), point(17477,-26994)), linestring( point(5.052122e+307,7.591186e+307), point(-19791,28034), point(8.490761e+307,-9501), point(-6185,-14807)), linestring( point(8589934590,-30710), point(-3474,-17539), point(-1099511627777,-25022), point(4856,28957))))) ;
