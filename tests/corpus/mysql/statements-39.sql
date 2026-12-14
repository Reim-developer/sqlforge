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
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:34
INSERT INTO t1 (c) VALUES('ccc'),('dddd');
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:35
SELECT * FROM t1 ORDER BY c;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:41
INSERT IGNORE INTO t1 (b) VALUES (repeat('a',254)),(repeat('b',254)),(repeat('c',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:42
SELECT a,LEFT(b,10),LENGTH(b) = 254 FROM t1 ORDER BY a;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:45
SET DEBUG_SYNC = 'innodb_commit_inplace_alter_table_enter SIGNAL s1 WAIT_FOR s2';
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:53
INSERT INTO t1 (b) VALUES (repeat('d',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:57
UPDATE t1 SET b = repeat('y',300) WHERE b = repeat('a',254) ;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:61
DELETE FROM t1 WHERE b = repeat('y',254);
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:64
SET DEBUG_SYNC='now SIGNAL s2';
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:72
INSERT IGNORE INTO t1 (b) VALUES (repeat('d',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:74
UPDATE IGNORE t1 SET b = repeat('y',300) WHERE b = repeat('a',254) ;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:76
DELETE FROM t1 WHERE b = repeat('y',255);
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:84
INSERT IGNORE INTO t1 (a,b) VALUES (1,repeat('a',254)),(2,repeat('b',254)),(3,repeat('c',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:93
INSERT IGNORE INTO t1 (a,b) VALUES (4,repeat('d',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:107
INSERT IGNORE INTO t1 (a,b) VALUES (5,repeat('d',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:109
UPDATE IGNORE t1 SET b = repeat('y',300) WHERE b = repeat('b',254) ;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:118
CREATE TABLE t1 (a INT DEFAULT 100 , b VARCHAR(254) CHARACTER SET latin1,
c VARCHAR(254) CHARACTER SET utf8mb3) ENGINE=Innodb CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:120
CREATE INDEX c1 ON t1(c);
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:131
SELECT a,LEFT(b,10),LENGTH(b) = 254,c FROM t1 ORDER BY a;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:158
CREATE TABLE t1 (a INT DEFAULT 100 , b VARCHAR(254) CHARACTER SET latin1,
c VARCHAR(254) CHARACTER SET utf8mb3, d CHAR(10) DEFAULT 'test') ENGINE=Innodb CHARSET=utf8mb3;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:165
ALTER TABLE t1 ADD INDEX idx(b),CHANGE b b varchar(256) CHARACTER SET latin1,CHANGE c c varchar(256) CHARACTER SET utf8mb3,DROP INDEX c1 ,ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:168
ALTER TABLE t1 ADD INDEX idx(b),CHANGE d d char(100) ,ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:171
ALTER TABLE t1 ADD INDEX idx1(b),CHANGE d d VARCHAR(100) ,ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:172
ALTER TABLE t1 ADD INDEX idx(b),CHANGE b b varchar(355) CHARACTER SET latin1,CHANGE c c varchar(255) CHARACTER SET utf8mb3,DROP INDEX c1 ;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:183
INSERT IGNORE INTO t2 (a2,b2) VALUES (1,repeat('a',254)),(2,repeat('b',254)),(3,repeat('c',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:184
SELECT a,LEFT(b,10),LENGTH(b) = 254 FROM t1,t2 WHERE t1.a = t2.a2 ORDER BY a;
--#
-- source: suite/innodb/t/innodb-alter-varchar-debug.test:211
INSERT IGNORE INTO t1 (a,b) VALUES (5,repeat('k',300));
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:5
CREATE TABLE t1 (pk VARCHAR(2) PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:6
CREATE TABLE t2 (fk VARCHAR(2), FOREIGN KEY (fk) REFERENCES t1 (pk))
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:8
INSERT INTO t1 VALUES ('aa'), ('bb');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:9
INSERT INTO t2 VALUES ('aa'), ('bb');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:10
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE COLUMN pk pk VARCHAR(5);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:11
INSERT INTO t1 VALUES ('co');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:13
INSERT INTO t2 VALUES ('co');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:14
INSERT IGNORE INTO t2 VALUES ('code');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:15
ALTER TABLE t2 ALGORITHM=INPLACE, CHANGE COLUMN fk fk VARCHAR(7);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:17
INSERT INTO t2 VALUES ('code');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:19
INSERT INTO t2 VALUES ('coastal');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:21
INSERT INTO t2 VALUES ('coast');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:22
INSERT INTO t1 VALUES ('coast');
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:29
CREATE TABLE t1 (pk VARCHAR(2) PRIMARY KEY) ENGINE=InnoDB charset latin1;
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:30
CREATE TABLE t2 (fk VARCHAR(2),
CONSTRAINT fk FOREIGN KEY (fk) REFERENCES t1 (pk))
ENGINE=InnoDB charset latin1;
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:35
ALTER TABLE t2 ALGORITHM=INPLACE, CHANGE COLUMN fk fk VARCHAR(6);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:36
ALTER TABLE t2 ALGORITHM=INPLACE, CHANGE COLUMN fk fk VARCHAR(255);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:41
ALTER TABLE t2 ALGORITHM=INPLACE, CHANGE COLUMN fk fk VARCHAR(256);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:44
ALTER TABLE t2 CHANGE COLUMN fk fk VARCHAR(256);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:45
ALTER TABLE t2 ALGORITHM=INPLACE, DROP FOREIGN KEY fk;
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:47
ALTER TABLE t2 ALGORITHM=INPLACE, CHANGE COLUMN fk fk VARCHAR(300);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:50
ALTER TABLE t2 ALGORITHM=INPLACE, CHANGE COLUMN fk fk VARCHAR(99999);
--#
-- source: suite/innodb/t/innodb-alter-varchar.test:51
ALTER TABLE t2 ALGORITHM=INPLACE, DROP INDEX fk;
--#
-- source: suite/innodb/t/innodb-alter.test:8
CREATE TABLE t1 (
 c1 INT PRIMARY KEY, c2 INT DEFAULT 1, ct TEXT,
 INDEX(c2))
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter.test:22
CREATE TABLE t1c (c1 INT PRIMARY KEY, c2 INT, c3 INT, INDEX(c2), INDEX(c3),
                  CONSTRAINT t1c2 FOREIGN KEY (c2) REFERENCES t1(c2),
		  CONSTRAINT t1c3 FOREIGN KEY (c3) REFERENCES t1p(c2))
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter.test:156
CREATE TABLE t1p (c1 INT PRIMARY KEY, c2 INT, INDEX(c2)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter.test:208
ALTER TABLE t1o ADD COLUMN DB_TRX_ID INT;
--#
-- source: suite/innodb/t/innodb-alter.test:210
ALTER TABLE t1o ADD COLUMN db_roll_ptr INT;
--#
-- source: suite/innodb/t/innodb-alter.test:213
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), ADD COLUMN FTS_DOC_ID BIGINT;
--#
-- source: suite/innodb/t/innodb-alter.test:215
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED;
--#
-- source: suite/innodb/t/innodb-alter.test:217
ALTER TABLE t1o ADD FULLTEXT INDEX(ct),
ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED NOT NULL;
--#
-- source: suite/innodb/t/innodb-alter.test:221
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), ADD COLUMN FTS_DOC_ID INT;
--#
-- source: suite/innodb/t/innodb-alter.test:224
ALTER TABLE t1o DROP COLUMN FTS_DOC_ID, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:226
ALTER TABLE t1o DROP COLUMN FTS_DOC_ID, DROP INDEX ct, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:229
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), ADD COLUMN cu TEXT;
--#
-- source: suite/innodb/t/innodb-alter.test:232
ALTER TABLE t1o ADD FULLTEXT INDEX(cu), ADD COLUMN FTS_DOC_ID BIGINT,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:235
ALTER TABLE t1o ADD FULLTEXT INDEX(cu), ADD COLUMN FTS_DOC_ID BIGINT;
--#
-- source: suite/innodb/t/innodb-alter.test:237
ALTER TABLE t1o ADD FULLTEXT INDEX(cu), ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:240
ALTER TABLE t1o ADD FULLTEXT INDEX(cu), ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED;
--#
-- source: suite/innodb/t/innodb-alter.test:245
ALTER TABLE t1o ADD FULLTEXT INDEX(cu),
ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:253
ALTER TABLE t1o ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:255
ALTER TABLE t1o ADD COLUMN FTS_DOC_ID BIGINT UNSIGNED NOT NULL;
--#
-- source: suite/innodb/t/innodb-alter.test:260
ALTER TABLE t1o DROP COLUMN FTS_DOC_ID;
--#
-- source: suite/innodb/t/innodb-alter.test:313
ALTER TABLE t1o MODIFY c1 BIGINT UNSIGNED NOT NULL, DROP INDEX ct,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:317
ALTER TABLE t1o MODIFY c1 BIGINT UNSIGNED NOT NULL, DROP INDEX ct;
--#
-- source: suite/innodb/t/innodb-alter.test:319
ALTER TABLE t1o CHANGE c1 FTS_DOC_ID BIGINT UNSIGNED NOT NULL,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:322
ALTER TABLE t1o ADD FULLTEXT INDEX(ct), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:325
ALTER TABLE t1o CHANGE FTS_DOC_ID foo_id BIGINT UNSIGNED NOT NULL,
ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:336
ALTER TABLE t1o CHANGE FTS_DOC_ID foo_id BIGINT UNSIGNED NOT NULL,
DROP INDEX ct, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:356
ALTER TABLE t1o ADD UNIQUE INDEX FTS_DOC_ID_INDEX(FTS_DOC_ID),
ADD FULLTEXT INDEX(ct),
CHANGE foo_id FTS_DOC_ID BIGINT UNSIGNED NOT NULL;
--#
-- source: suite/innodb/t/innodb-alter.test:360
ALTER TABLE t1o DROP INDEX ct, DROP INDEX FTS_DOC_ID_INDEX,
CHANGE FTS_DOC_ID foo_id BIGINT UNSIGNED NOT NULL;
--#
-- source: suite/innodb/t/innodb-alter.test:380
CREATE TABLE t (t TEXT, FULLTEXT(t)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter.test:381
DROP INDEX t ON t;
--#
-- source: suite/innodb/t/innodb-alter.test:384
SELECT SUBSTRING(name, LOCATE('_', name) - 3, 5) AS prefix, name
FROM INFORMATION_SCHEMA.INNODB_TABLES
WHERE name LIKE '%FTS_%' ORDER BY 1, 2;
--#
-- source: suite/innodb/t/innodb-alter.test:388
SELECT sc.pos, sc.NAME FROM information_schema.innodb_columns sc
INNER JOIN information_schema.innodb_tables st
ON sc.TABLE_ID=st.TABLE_ID
WHERE st.NAME='test/t' ORDER BY sc.pos, sc.NAME;
--#
-- source: suite/innodb/t/innodb-alter.test:393
ALTER TABLE t ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-alter.test:400
ALTER TABLE t ADD FULLTEXT INDEX(t);
--#
-- source: suite/innodb/t/innodb-alter.test:418
CREATE TABLE t1(c1 INT NOT NULL, PRIMARY KEY(c1))ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-alter.test:419
CREATE TABLE t2(c2 INT NOT NULL, FOREIGN KEY(c2) REFERENCES t1(c1))ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-alter.test:422
ALTER TABLE t1 CHANGE COLUMN c1 C1 INT;
--#
-- source: suite/innodb/t/innodb-alter.test:425
ALTER TABLE t1 CHANGE COLUMN C1 c5 INT;
--#
-- source: suite/innodb/t/innodb-alter.test:441
id int(11) NOT NULL,
   age int(11) DEFAULT NULL,
   name varchar(20),
   PRIMARY KEY (id),
   KEY index1 (age)
   ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-alter.test:465
CREATE TABLE t1 (col1 INT, col2 TEXT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-alter.test:466
INSERT INTO t1 (col1, col2) VALUES (2 , 'A');
--#
-- source: suite/innodb/t/innodb-alter.test:467
ALTER TABLE t1 ADD KEY idx (col2(10));
--#
-- source: suite/innodb/t/innodb-alter.test:470
ALTER TABLE t1 DROP KEY idx, ADD UNIQUE KEY uidx (col1);
--#
-- source: suite/innodb/t/innodb-alter.test:471
DELETE FROM t1 WHERE col1 = 2;
--#
-- source: suite/innodb/t/innodb-analyze.test:17
SHOW VARIABLES LIKE 'innodb_stats_transient_sample_pages';
--#
-- source: suite/innodb/t/innodb-analyze.test:20
CREATE TABLE innodb_analyze (
	a INT,
	b INT,
	KEY(a),
	KEY(b,a)
) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-analyze.test:29
ANALYZE TABLE innodb_analyze;
--#
-- source: suite/innodb/t/innodb-analyze.test:43
INSERT INTO innodb_analyze VALUES
(1,1), (1,1), (1,2), (1,3), (1,4), (1,5),
(8,1), (8,8), (8,2), (7,1), (1,4), (3,5);
--#
-- source: suite/innodb/t/innodb-analyze.test:62
DROP TABLE innodb_analyze;
--#
-- source: suite/innodb/t/innodb-autoinc-18274.test:7
SET @@SESSION.AUTO_INCREMENT_INCREMENT=1, @@SESSION.AUTO_INCREMENT_OFFSET=1;
--#
-- source: suite/innodb/t/innodb-autoinc-18274.test:8
CREATE TABLE t1 (c1 INT PRIMARY KEY AUTO_INCREMENT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc-18274.test:9
INSERT INTO t1 VALUES (null);
--#
-- source: suite/innodb/t/innodb-autoinc-18274.test:14
INSERT INTO t1 VALUES(null);
--#
-- source: suite/innodb/t/innodb-autoinc-44030.test:9
ALTER TABLE t1 CHANGE c1 d1 INT NOT NULL AUTO_INCREMENT;
--#
-- source: suite/innodb/t/innodb-autoinc-44030.test:29
ALTER TABLE t1 AUTO_INCREMENT = 3;
--#
-- source: suite/innodb/t/innodb-autoinc-56228.test:5
DROP TABLE IF EXISTS t1_56228;
--#
-- source: suite/innodb/t/innodb-autoinc-56228.test:6
DROP TABLE IF EXISTS t2_56228;
--#
-- source: suite/innodb/t/innodb-autoinc-56228.test:7
DROP FUNCTION IF EXISTS bug56228;
--#
-- source: suite/innodb/t/innodb-autoinc-56228.test:9
CREATE TEMPORARY TABLE t1_56228(
	c1 iNT AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc-56228.test:11
CREATE TEMPORARY TABLE t2_56228(
	c1 iNT AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc-56228.test:16
CREATE FUNCTION bug56228() RETURNS INT DETERMINISTIC
BEGIN
 INSERT INTO t1_56228 VALUES(NULL);
 INSERT INTO t2_56228 VALUES(NULL);
 INSERT INTO t1_56228 VALUES(NULL);
 INSERT INTO t2_56228 VALUES(NULL);
 DROP TEMPORARY TABLE t1_56228;
 RETURN 42;
END //

DELIMITER ;//

SELECT bug56228();

DROP FUNCTION bug56228;
DROP TEMPORARY TABLE t2_56228;
DROP TEMPORARY TABLE IF EXISTS t1_56228;
--#
-- source: suite/innodb/t/innodb-autoinc-optimize.test:9
create table t1(a int not null auto_increment primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb-autoinc-optimize.test:10
insert into t1 set a = -1;
--#
-- source: suite/innodb/t/innodb-autoinc.test:8
CREATE TABLE t1 (c1 BIGINT PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:9
INSERT INTO t1 VALUES (9223372036854775807, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:11
INSERT INTO t1 (c2) VALUES ('innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:19
CREATE TABLE t1 (c1 TINYINT PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:20
INSERT INTO t1 VALUES (127, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:26
CREATE TABLE t1 (c1 TINYINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:27
INSERT INTO t1 VALUES (255, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:35
CREATE TABLE t1 (c1 SMALLINT PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:36
INSERT INTO t1 VALUES (32767, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:42
CREATE TABLE t1 (c1 SMALLINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:43
INSERT INTO t1 VALUES (65535, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:51
CREATE TABLE t1 (c1 MEDIUMINT PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:52
INSERT INTO t1 VALUES (8388607, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:58
CREATE TABLE t1 (c1 MEDIUMINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:59
INSERT INTO t1 VALUES (16777215, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:67
CREATE TABLE t1 (c1 INT PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:68
INSERT INTO t1 VALUES (2147483647, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:74
CREATE TABLE t1 (c1 INT UNSIGNED PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:75
INSERT INTO t1 VALUES (4294967295, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:90
CREATE TABLE t1 (c1 BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT, c2 VARCHAR(10)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:91
INSERT INTO t1 VALUES (18446744073709551615, null);
--#
-- source: suite/innodb/t/innodb-autoinc.test:101
CREATE TABLE t1(c1 INT PRIMARY KEY AUTO_INCREMENT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:135
CREATE TABLE t1 (c1 INT AUTO_INCREMENT, c2 INT, PRIMARY KEY(c1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:139
INSERT INTO t1 VALUES (NULL,8);
--#
-- source: suite/innodb/t/innodb-autoinc.test:147
INSERT INTO t1 VALUES (2,1), (NULL, 8);
--#
-- source: suite/innodb/t/innodb-autoinc.test:148
INSERT INTO t1 VALUES (NULL,9);
--#
-- source: suite/innodb/t/innodb-autoinc.test:154
SET @@SESSION.AUTO_INCREMENT_INCREMENT=100, @@SESSION.AUTO_INCREMENT_OFFSET=10;
--#
-- source: suite/innodb/t/innodb-autoinc.test:155
SHOW VARIABLES LIKE "%auto_inc%";
--#
-- source: suite/innodb/t/innodb-autoinc.test:157
CREATE TABLE t1 (c1 INT AUTO_INCREMENT, PRIMARY KEY(c1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:158
INSERT INTO t1 VALUES (NULL),(5),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:159
INSERT INTO t1 VALUES (250),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:162
SET @@INSERT_ID=400;
--#
-- source: suite/innodb/t/innodb-autoinc.test:171
SET @@INSERT_ID=1;
--#
-- source: suite/innodb/t/innodb-autoinc.test:178
INSERT INTO t1 VALUES (-1), (NULL),(2),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:195
INSERT INTO t1 VALUES(-1);
--#
-- source: suite/innodb/t/innodb-autoinc.test:199
INSERT INTO t1 VALUES (-2), (NULL),(2),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:215
CREATE TABLE t1 (c1 INT UNSIGNED AUTO_INCREMENT, PRIMARY KEY(c1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:220
INSERT IGNORE INTO t1 VALUES (-2);
--#
-- source: suite/innodb/t/innodb-autoinc.test:224
INSERT INTO t1 VALUES (250);
--#
-- source: suite/innodb/t/innodb-autoinc.test:246
INSERT IGNORE INTO t1 VALUES (-2),(NULL),(2),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:263
CREATE TABLE t1 (c1 BIGINT AUTO_INCREMENT, PRIMARY KEY(c1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:267
INSERT INTO t1 VALUES (9223372036854775794);
--#
-- source: suite/innodb/t/innodb-autoinc.test:269
SET @@SESSION.AUTO_INCREMENT_INCREMENT=2, @@SESSION.AUTO_INCREMENT_OFFSET=10;
--#
-- source: suite/innodb/t/innodb-autoinc.test:272
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL),(NULL),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:282
CREATE TABLE t1 (c1 BIGINT UNSIGNED AUTO_INCREMENT, PRIMARY KEY(c1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:286
INSERT INTO t1 VALUES (18446744073709551603);
--#
-- source: suite/innodb/t/innodb-autoinc.test:291
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:307
SET @@SESSION.AUTO_INCREMENT_INCREMENT=5, @@SESSION.AUTO_INCREMENT_OFFSET=7;
--#
-- source: suite/innodb/t/innodb-autoinc.test:310
INSERT INTO t1 VALUES (NULL),(NULL), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:324
INSERT INTO t1 VALUES(-9223372036854775806);
--#
-- source: suite/innodb/t/innodb-autoinc.test:325
INSERT INTO t1 VALUES(-9223372036854775807);
--#
-- source: suite/innodb/t/innodb-autoinc.test:326
INSERT INTO t1 VALUES(-9223372036854775808);
--#
-- source: suite/innodb/t/innodb-autoinc.test:328
SET @@SESSION.AUTO_INCREMENT_INCREMENT=3, @@SESSION.AUTO_INCREMENT_OFFSET=3;
--#
-- source: suite/innodb/t/innodb-autoinc.test:344
INSERT INTO t1 VALUES (18446744073709551610);
--#
-- source: suite/innodb/t/innodb-autoinc.test:346
SET @@SESSION.AUTO_INCREMENT_INCREMENT=1152921504606846976, @@SESSION.AUTO_INCREMENT_OFFSET=1152921504606846976;
--#
-- source: suite/innodb/t/innodb-autoinc.test:357
SET @@SESSION.AUTO_INCREMENT_INCREMENT=1, @@SESSION.AUTO_INCREMENT_OFFSET=5;
--#
-- source: suite/innodb/t/innodb-autoinc.test:360
CREATE TABLE t1 (
  a INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  b INT(10) UNSIGNED NOT NULL,
  c ENUM('FALSE','TRUE') DEFAULT NULL,
  PRIMARY KEY (a)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:365
CREATE TABLE t2 (
  m INT(11) UNSIGNED NOT NULL AUTO_INCREMENT,
  n INT(10) UNSIGNED NOT NULL,
  o enum('FALSE','TRUE') DEFAULT NULL,
  PRIMARY KEY (m)) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:370
INSERT INTO t2 (n,o) VALUES
  (1 , 'true'), (1 , 'false'), (2 , 'true'), (2 , 'false'), (3 , 'true'),
  (3 , 'false'), (4 , 'true'), (4 , 'false'), (5 , 'true'), (5 , 'false');
--#
-- source: suite/innodb/t/innodb-autoinc.test:374
INSERT INTO t1 (b,c) SELECT n,o FROM t2 ;
--#
-- source: suite/innodb/t/innodb-autoinc.test:379
INSERT INTO t1 (b,c) SELECT n,o FROM t2 WHERE o = 'false';
--#
-- source: suite/innodb/t/innodb-autoinc.test:400
CREATE TABLE t1(
   c1 INT(10) UNSIGNED NOT NULL AUTO_INCREMENT
   PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:403
INSERT INTO t1 VALUES (NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL),(NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:404
CREATE TABLE t2(
    c1 TINYINT(3) UNSIGNED NOT NULL AUTO_INCREMENT
    PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:412
INSERT INTO t2 SELECT NULL FROM t1;
--#
-- source: suite/innodb/t/innodb-autoinc.test:423
INSERT INTO t1 VALUES (-1, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:424
INSERT INTO t1 VALUES (-127, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:432
INSERT IGNORE INTO t1 VALUES (-1, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:433
INSERT IGNORE INTO t1 VALUES (-127, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:444
INSERT INTO t1 VALUES (-32767, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:453
INSERT IGNORE INTO t1 VALUES (-32757, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:464
INSERT INTO t1 VALUES (-8388607, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:473
INSERT IGNORE INTO t1 VALUES (-8388607, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:484
INSERT INTO t1 VALUES (-2147483647, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:493
INSERT IGNORE INTO t1 VALUES (-2147483647, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:504
INSERT INTO t1 VALUES (-9223372036854775807, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:513
INSERT IGNORE INTO t1 VALUES (-9223372036854775807, 'innodb');
--#
-- source: suite/innodb/t/innodb-autoinc.test:525
CREATE TABLE t1 (c1 INT AUTO_INCREMENT, c2 INT, PRIMARY KEY(c1)) AUTO_INCREMENT=10 ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:526
CREATE INDEX i1 on t1(c2);
--#
-- source: suite/innodb/t/innodb-autoinc.test:528
INSERT INTO t1 (c2) values (0);
--#
-- source: suite/innodb/t/innodb-autoinc.test:536
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:537
INSERT INTO t1 SET c1 = 1;
--#
-- source: suite/innodb/t/innodb-autoinc.test:539
INSERT INTO t1 SET c1 = 2;
--#
-- source: suite/innodb/t/innodb-autoinc.test:540
INSERT INTO t1 SET c1 = -1;
--#
-- source: suite/innodb/t/innodb-autoinc.test:545
REPLACE INTO t1 VALUES (-1);
--#
-- source: suite/innodb/t/innodb-autoinc.test:554
CREATE TABLE t1  (c1 INTEGER AUTO_INCREMENT, PRIMARY KEY (c1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:555
INSERT INTO  t1 VALUES (-685113344), (1), (NULL), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:560
INSERT INTO  t1 VALUES (-685113344), (2), (NULL), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:565
INSERT INTO  t1 VALUES (NULL), (2), (-685113344), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:566
INSERT INTO  t1 VALUES (4), (5), (6), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:571
INSERT INTO  t1 VALUES (NULL), (2), (-685113344), (5);
--#
-- source: suite/innodb/t/innodb-autoinc.test:576
INSERT INTO  t1 VALUES (1), (2), (-685113344), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:585
CREATE TABLE t1(c1 BIGINT UNSIGNED NOT NULL AUTO_INCREMENT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:587
INSERT INTO t1 VALUES (18446744073709551615);
--#
-- source: suite/innodb/t/innodb-autoinc.test:595
SET @@SESSION.AUTO_INCREMENT_INCREMENT=1, @@SESSION.AUTO_INCREMENT_OFFSET=256;
--#
-- source: suite/innodb/t/innodb-autoinc.test:611
INSERT INTO t1 VALUES (2147483648, 'a');
--#
-- source: suite/innodb/t/innodb-autoinc.test:615
ALTER TABLE t1 CHANGE c1 c1 INT;
--#
-- source: suite/innodb/t/innodb-autoinc.test:617
INSERT INTO t1(c2) VALUES('b');
--#
-- source: suite/innodb/t/innodb-autoinc.test:624
CREATE TABLE t1 (c1 INT AUTO_INCREMENT PRIMARY KEY, c2 INT) ENGINE = MyISAM;
--#
-- source: suite/innodb/t/innodb-autoinc.test:625
INSERT INTO t1 (c1) VALUES (NULL), (-290783232), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:631
REPLACE INTO t1 (c2 ) VALUES (0);
--#
-- source: suite/innodb/t/innodb-autoinc.test:639
CREATE TABLE t ( i INT AUTO_INCREMENT, KEY(i) ) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:640
SET auto_increment_increment = 300;
--#
-- source: suite/innodb/t/innodb-autoinc.test:641
INSERT INTO t VALUES (NULL), (NULL);
--#
-- source: suite/innodb/t/innodb-autoinc.test:643
SET auto_increment_increment = 50;
--#
-- source: suite/innodb/t/innodb-autoinc.test:662
CREATE TABLE t(
  a SERIAL PRIMARY KEY,
  b VARCHAR(200)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:665
SET SESSION auto_increment_increment=2;
--#
-- source: suite/innodb/t/innodb-autoinc.test:667
INSERT INTO t(b) VALUES('S1');
--#
-- source: suite/innodb/t/innodb-autoinc.test:668
SELECT a,b FROM t;
--#
-- source: suite/innodb/t/innodb-autoinc.test:675
INSERT INTO t(b) VALUES('S2');
--#
-- source: suite/innodb/t/innodb-autoinc.test:677
SET SESSION auto_increment_increment=1;
--#
-- source: suite/innodb/t/innodb-autoinc.test:692
CREATE TABLE t(
  a TINYINT AUTO_INCREMENT PRIMARY KEY,
  b VARCHAR(200)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-autoinc.test:695
SET SESSION auto_increment_increment=100;
--#
-- source: suite/innodb/t/innodb-autoinc.test:697
INSERT INTO t(b) VALUES('S0'),('S1');
--#
-- source: suite/innodb/t/innodb-autoinc.test:700
INSERT INTO t(a,b) VALUES(28,'S2');
--#
-- source: suite/innodb/t/innodb-autoinc.test:704
INSERT INTO t(b) VALUES('S3');
--#
-- source: suite/innodb/t/innodb-autoinc.test:708
INSERT INTO t(b) VALUES('S4');
--#
-- source: suite/innodb/t/innodb-autoinc.test:716
CREATE TABLE t1 (a BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, b CHAR(8))
ENGINE=innodb;
--#
-- source: suite/innodb/t/innodb-autoinc.test:718
INSERT INTO t1 VALUES (18446744073709551613, 'a');
--#
-- source: suite/innodb/t/innodb-autoinc.test:721
INSERT INTO t1 VALUES (NULL, 'b');
--#
-- source: suite/innodb/t/innodb-blob.test:15
CREATE TABLE t1 (a INT PRIMARY KEY, b TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-blob.test:16
CREATE TABLE t2 (a INT PRIMARY KEY) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-blob.test:17
CREATE TABLE t3 (a INT PRIMARY KEY, b TEXT, c TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-blob.test:19
INSERT INTO t1 VALUES (1,REPEAT('a',30000)),(2,REPEAT('b',40000));
--#
-- source: suite/innodb/t/innodb-blob.test:20
SET DEBUG_SYNC='before_row_upd_extern SIGNAL have_latch WAIT_FOR go1';
--#
-- source: suite/innodb/t/innodb-blob.test:23
UPDATE t1 SET a=a+2;
--#
-- source: suite/innodb/t/innodb-blob.test:27
UPDATE t1 SET b=CONCAT(b,'foo');
--#
-- source: suite/innodb/t/innodb-blob.test:30
SET DEBUG_SYNC='now WAIT_FOR have_latch';
--#
-- source: suite/innodb/t/innodb-blob.test:34
SELECT a, RIGHT(b,20) FROM t1;
--#
-- source: suite/innodb/t/innodb-blob.test:40
select count(*) = 1 from information_schema.processlist
  where state in ('executing', 'Opening tables') and
        info = 'SELECT a, RIGHT(b,20) FROM t1';
--#
-- source: suite/innodb/t/innodb-blob.test:51
SET DEBUG='+d,row_ins_extern_checkpoint';
--#
-- source: suite/innodb/t/innodb-blob.test:52
SET DEBUG_SYNC='before_row_ins_extern_latch SIGNAL rec_not_blob WAIT_FOR crash';
--#
-- source: suite/innodb/t/innodb-blob.test:56
INSERT INTO t1 VALUES (3,REPEAT('c',50000));
--#
-- source: suite/innodb/t/innodb-blob.test:59
SET DEBUG_SYNC='now WAIT_FOR rec_not_blob';
--#
-- source: suite/innodb/t/innodb-blob.test:68
SET DEBUG='+d,crash_commit_before';
--#
-- source: suite/innodb/t/innodb-blob.test:72
INSERT INTO t2 VALUES (42);
--#
-- source: suite/innodb/t/innodb-blob.test:85
INSERT INTO t3 VALUES
       (1,REPEAT('d',7000),REPEAT('e',100)),
       (2,REPEAT('g',7000),REPEAT('h',100));
--#
-- source: suite/innodb/t/innodb-blob.test:88
SET DEBUG_SYNC='blob_write_middle SIGNAL go_sel WAIT_FOR go_upd';
--#
-- source: suite/innodb/t/innodb-blob.test:91
UPDATE t3 SET c=REPEAT('f',3000) WHERE a=1;
--#
-- source: suite/innodb/t/innodb-blob.test:95
SET DEBUG_SYNC='now WAIT_FOR go_sel';
--#
-- source: suite/innodb/t/innodb-blob.test:98
SELECT a, RIGHT(b,20), RIGHT(c,20) FROM t3;
--#
-- source: suite/innodb/t/innodb-blob.test:113
CHECK TABLE t1,t2,t3;
--#
-- source: suite/innodb/t/innodb-blob.test:117
INSERT INTO t2 VALUES (347);
--#
-- source: suite/innodb/t/innodb-blob.test:125
SET DEBUG='+d,row_upd_extern_checkpoint';
--#
-- source: suite/innodb/t/innodb-blob.test:126
SET DEBUG_SYNC='before_row_upd_extern SIGNAL have_latch WAIT_FOR crash';
--#
-- source: suite/innodb/t/innodb-blob.test:129
UPDATE t3 SET c=REPEAT('i',3000) WHERE a=2;
--#
-- source: suite/innodb/t/innodb-blob.test:135
SELECT info FROM information_schema.processlist
WHERE state = 'debug sync point: before_row_upd_extern';
--#
-- source: suite/innodb/t/innodb-blob.test:155
SELECT a FROM t3;
--#
-- source: suite/innodb/t/innodb-blob.test:159
INSERT INTO t2 VALUES (33101);
--#
-- source: suite/innodb/t/innodb-blob.test:168
SET DEBUG_SYNC='after_row_upd_extern SIGNAL have_latch WAIT_FOR crash';
--#
-- source: suite/innodb/t/innodb-blob.test:171
UPDATE t3 SET c=REPEAT('j',3000) WHERE a=2;
--#
-- source: suite/innodb/t/innodb-blob.test:177
SELECT info FROM information_schema.processlist
WHERE state = 'debug sync point: after_row_upd_extern';
--#
-- source: suite/innodb/t/innodb-blob.test:208
CREATE TABLE t1 (
  id int(11) COLLATE utf8mb4_unicode_ci NOT NULL,
  data longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY unq_id (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
--#
-- source: suite/innodb/t/innodb-blob.test:216
SET @old_mode=@@sql_mode;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:5
CREATE DATABASE testdb_wl5522;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:7
CREATE TABLE testdb_wl5522.t1(col1 bit(1) , col2 boolean,col3 tinyint , col4 smallint , col5 mediumint ,col6 int , col7 bigint , col8 float (14,3) ,col9 double (14,3), col10 VARCHAR(20) CHARACTER SET utf8mb3 , col11 TEXT CHARACTER SET binary ,      col12 ENUM('a','b','c') CHARACTER SET binary  ,col13 TEXT CHARACTER SET latin1 COLLATE latin1_general_cs ,col14 CHAR(20) , col15 VARBINARY (400) , col16 BINARY(40), col17 BLOB (400) , col18 int not null primary key,col19 DATE ,col20 DATETIME , col21 TIMESTAMP ,col22 TIME , col23 YEAR ) ENGINE = Innodb;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:10
CREATE INDEX idx1 ON testdb_wl5522.t1(col18);
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:11
CREATE INDEX prefix_idx ON testdb_wl5522.t1(col14 (10));
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:12
CREATE UNIQUE INDEX idx2 ON testdb_wl5522.t1(col12);
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:13
CREATE UNIQUE INDEX idx3 ON testdb_wl5522.t1(col8);
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:15
INSERT INTO testdb_wl5522.t1 VALUES (1,1,-128,32767,-8388608,2147483647,-9223372036854775808, 92233720368.222,-92233720368.222,'aaa', 'aaaaaaaaaa','b','bbbbb','ccccc',REPEAT('d',40),REPEAT('d',40),REPEAT('d',40), 1,'1000-01-01','3000-12-31 23:59:59.99','1990-01-01 00:00:01.00','01:59:59.00','1901');
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:17
INSERT INTO testdb_wl5522.t1 VALUES (NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,NULL,NULL,NULL,NULL,NULL);
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:20
INSERT INTO  testdb_wl5522.t1 VALUES (NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:23
INSERT INTO  testdb_wl5522.t1 VALUES (NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL);
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:25
FLUSH TABLES testdb_wl5522.t1 WITH READ LOCK;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:26
SELECT COUNT(*) FROM testdb_wl5522.t1;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:33
DROP TABLE testdb_wl5522.t1;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:43
ALTER TABLE testdb_wl5522.t1 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:50
ALTER TABLE testdb_wl5522.t1 IMPORT TABLESPACE;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:52
CHECK TABLE testdb_wl5522.t1;
--#
-- source: suite/innodb/t/innodb-bug-14068765.test:58
DROP DATABASE testdb_wl5522;
--#
-- source: suite/innodb/t/innodb-bug-14084530.test:8
CREATE TABLE testdb_wl5522.t1 (c1 int ) engine = Innodb;
--#
-- source: suite/innodb/t/innodb-bug-14084530.test:11
INSERT INTO testdb_wl5522.t1 VALUES (1),(123),(331);
--#
-- source: suite/innodb/t/innodb-bug-14084530.test:14
SELECT c1 FROM testdb_wl5522.t1;
--#
-- source: suite/innodb/t/innodb-bug-14084530.test:16
FLUSH TABLES testdb_wl5522.t1 FOR EXPORT;
--#
-- source: suite/innodb/t/innodb-bug-14084530.test:25
CREATE TABLE testdb_wl5522.t1 (c1 int ) ENGINE = Innodb;
--#
-- source: suite/innodb/t/innodb-bug-14084530.test:38
SET AUTOCOMMIT = 1;
--#
-- source: suite/innodb/t/innodb-bug12552164.test:3
CREATE TABLE worklog5743 (col_1_CHAR CHAR(255) , col_2_CHAR CHAR(255) ,
PRIMARY KEY (col_1_CHAR)) engine = innodb STATS_PERSISTENT=0 charset latin1;
--#
-- source: suite/innodb/t/innodb-bug12552164.test:5
INSERT INTO worklog5743 VALUES(repeat("a", 200) , repeat("o", 200));
--#
-- source: suite/innodb/t/innodb-bug12552164.test:6
SELECT col_1_CHAR = repeat("a", 200) , col_2_CHAR  = repeat("o", 200) FROM
worklog5743;
--#
-- source: suite/innodb/t/innodb-bug12552164.test:13
SELECT COUNT(*) FROM worklog5743;
--#
-- source: suite/innodb/t/innodb-bug12552164.test:18
INSERT INTO worklog5743 VALUES(repeat("b", 200) , repeat("o", 200));
--#
-- source: suite/innodb/t/innodb-bug12552164.test:19
UPDATE worklog5743 SET col_1_CHAR = repeat("d", 200) WHERE col_1_CHAR =
repeat("a", 200) AND col_2_CHAR = repeat("o", 200);
--#
-- source: suite/innodb/t/innodb-bug12552164.test:26
SELECT col_1_CHAR = repeat("b", 200) , col_2_CHAR = repeat("o", 200) FROM
worklog5743;
--#
-- source: suite/innodb/t/innodb-bug12552164.test:53
DROP TABLE worklog5743;
--#
-- source: suite/innodb/t/innodb-bug14219515.test:17
CREATE TABLE t1(a INT NOT NULL, b INT) ENGINE = INNODB;
--#
-- source: suite/innodb/t/innodb-bug14219515.test:18
INSERT INTO t1 VALUES (1,1),(1,2),(1,3),(1,4);
--#
-- source: suite/innodb/t/innodb-bug14219515.test:20
ALTER TABLE t1 ADD PRIMARY KEY(b), ADD UNIQUE INDEX(a);
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:8
CREATE TABLE t1(
	a INT AUTO_INCREMENT PRIMARY KEY,
	b CHAR(16) CHARACTER SET latin1 COLLATE latin1_swedish_ci,
	c INT,
	INDEX(b))
ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:26
INSERT INTO t1 VALUES(0, REPEAT('X', 16), 1);
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:44
SELECT b FROM t1 LIMIT 3;
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:53
INSERT INTO t1 VALUES(1, REPEAT('x', 16), 1);
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:69
SELECT a, HEX(b) AS b_hex FROM t1 FORCE INDEX(b)
WHERE b = REPEAT('x', 16) AND a = 1;
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:75
INSERT INTO t1 VALUES(-1, REPEAT('x', 16), 2);
--#
-- source: suite/innodb/t/innodb-change-buffer-recovery.test:93
SELECT a, HEX(b) AS b_hex FROM t1 FORCE INDEX(b)
WHERE b = REPEAT('x', 16) AND a IN (-1, 1)
ORDER BY a;
--#
-- source: suite/innodb/t/innodb-consistent.test:13
create table t1(a int not null) engine=innodb DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb-consistent.test:15
insert into t2 values (1),(2),(3),(4),(5),(6),(7);
--#
-- source: suite/innodb/t/innodb-consistent.test:27
delete from t2 where a=5;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:13
CREATE TABLE t(a SERIAL, b INT, c INT, d INT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:14
INSERT INTO t(a) VALUES(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0);
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:15
INSERT INTO t(a) SELECT a+16 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:16
INSERT INTO t(a) SELECT a+33 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:17
INSERT INTO t(a) VALUES(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0);
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:18
INSERT INTO t(a) SELECT a+81 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:19
INSERT INTO t(a) SELECT a+162 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:20
INSERT INTO t(a) SELECT a+324 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:21
INSERT INTO t(a) SELECT a+648 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:22
INSERT INTO t(a) SELECT a+1296 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:23
INSERT INTO t(a) SELECT a+2592 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:24
INSERT INTO t(a) SELECT a+5186 FROM t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:25
INSERT INTO t(a) VALUES(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0),(0);
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:27
select count(*) from t;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:30
UPDATE t SET b=a%7, c=a%11, d=a%13;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:37
ALTER TABLE t ADD INDEX(b,c,d,a),ADD INDEX(b,c,a,d),ADD INDEX(b,a,c,d),ADD INDEX(b,a,d,c),
	      ADD INDEX(b,d,a,c),ADD INDEX(b,d,c,a),ADD INDEX(a,b,c,d),ADD INDEX(a,b,d,c),
	      ADD INDEX(a,c,b,d),ADD INDEX(a,c,d,b),ADD INDEX(a,d,b,c),ADD INDEX(a,d,c,b),
	      ADD INDEX(c,a,b,d),ADD INDEX(c,a,d,b),ADD INDEX(c,b,a,d),ADD INDEX(c,b,d,a),
	      ADD INDEX(c,d,a,b),ADD INDEX(c,d,b,a),ADD INDEX(d,a,b,c),ADD INDEX(d,a,c,b),
	      ADD INDEX(d,b,a,c),ADD INDEX(d,b,c,a),ADD INDEX(d,c,a,b),ADD INDEX(d,c,b,a),
	      ADD INDEX(a,b,c), ADD INDEX(a,c,b), ADD INDEX(a,c,d), ADD INDEX(a,d,c),
	      ADD INDEX(a,b,d), ADD INDEX(a,d,b), ADD INDEX(b,c,d), ADD INDEX(b,d,c),
	      ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:54
CREATE TABLE t1(a INT, b TEXT, c TEXT,
		FULLTEXT(b), FULLTEXT(c(3)), FULLTEXT(b,c))ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:56
INSERT INTO t1 VALUES(1, "This is a first b column", "This is a first c column");
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:57
INSERT INTO t1 VALUES(2, "This is a second b column", "This is a second c column");
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:58
INSERT INTO t1(a) VALUES(3);
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:59
INSERT INTO t1 VALUES(4, "This is a third b column", "This is a third c column");
--#
-- source: suite/innodb/t/innodb-copy-alter-debug.test:65
ALTER TABLE t1 FORCE, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:8
select @@lower_case_table_names;
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:11
CREATE TABLE t1 (c1 INT) ENGINE = InnoDB
PARTITION BY HASH (c1) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:13
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(6);
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:14
SELECT c1 FROM t1 ORDER BY c1;
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:55
insert into t1 values (90,10) ,(40,78) ,(5,76);
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:56
SELECT * from t1 order by f1;
--#
-- source: suite/innodb/t/innodb-import-lctn_1.test:136
INSERT INTO t1 VALUES (1),(2),(3),(4),(5),(8);
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:23
CREATE TABLE t1 ( i INT ) ENGINE = InnoDB  PARTITION BY HASH(i) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:24
CREATE TABLE t2 ( i INT ) ENGINE = InnoDB  PARTITION BY KEY(i) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:25
INSERT INTO t1 VALUES (1),(111),(321);
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:27
FLUSH TABLES t1,t2 FOR EXPORT;
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:100
call mtr.add_suppression("Got error -1 when reading table '.*'");
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:101
call mtr.add_suppression("Error: tablespace id and flags in file '.*'.*");
--#
-- source: suite/innodb/t/innodb-import-partition-rpl.test:102
call mtr.add_suppression("The table .* doesn't have a corresponding tablespace, it was discarded");
--#
-- source: suite/innodb/t/innodb-import-partition.test:32
INSERT INTO t1 VALUES (31), (32), (33);
--#
-- source: suite/innodb/t/innodb-import-partition.test:65
SELECT * FROM t1 PARTITION (p1) ORDER BY c1;
--#
-- source: suite/innodb/t/innodb-import-partition.test:72
ALTER TABLE t1 DISCARD PARTITION TABLESPACE;
--#
-- source: suite/innodb/t/innodb-import-partition.test:74
ALTER TABLE t1 IMPORT PARTITION TABLESPACE;
--#
-- source: suite/innodb/t/innodb-import-partition.test:101
INSERT INTO t1 VALUES (101),(102),(103),(104),(105),(106);
--#
-- source: suite/innodb/t/innodb-import-partition.test:121
INSERT INTO t1 VALUES (131), (132), (133);
--#
-- source: suite/innodb/t/innodb-import-partition.test:162
SELECT * FROM t1 PARTITION (p1sp2) ORDER BY c1;
--#
-- source: suite/innodb/t/innodb-import-partition.test:219
CREATE TABLE t1 (c1 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-import-partition.test:243
SELECT * FROM t1 PARTITION (p0sp0) ORDER BY c1;
--#
-- source: suite/innodb/t/innodb-import-partition.test:261
ALTER TABLE t1 REPAIR PARTITION p0sp0,p1;
--#
-- source: suite/innodb/t/innodb-import-partition.test:284
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT) PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb-import-partition.test:286
INSERT INTO t1 VALUES(1, 1), (2, 2), (11, 11), (12, 12), (21, 21), (22, 22), (26, 26), (27, 27);
--#
-- source: suite/innodb/t/innodb-import-partition.test:289
ALTER TABLE t1 ADD COLUMN c INT DEFAULT 100;
--#
-- source: suite/innodb/t/innodb-import-partition.test:293
INSERT INTO t1(a, b) VALUES(5, 5), (6, 6), (28, 28);
--#
-- source: suite/innodb/t/innodb-import-partition.test:296
ALTER TABLE t1 TRUNCATE PARTITION p2;
--#
-- source: suite/innodb/t/innodb-import-partition.test:301
ALTER TABLE t1 ADD COLUMN d INT DEFAULT 200;
--#
-- source: suite/innodb/t/innodb-import-partition.test:308
INSERT INTO t1(a, b) VALUES(3, 3), (4, 4);
--#
-- source: suite/innodb/t/innodb-import-partition.test:327
CREATE TABLE t1 (a INT NOT NULL PRIMARY KEY, b INT, c INT, d INT) PARTITION BY HASH (a) PARTITIONS 3;
--#
-- source: suite/innodb/t/innodb-import-partition.test:340
INSERT INTO t1(a, b) VALUES(8, 8), (9, 9), (13, 13), (14, 14), (23, 23), (24, 24);
--#
-- source: suite/innodb/t/innodb-import-partition.test:344
UPDATE t1 SET c = 90 WHERE a < 10;
--#
-- source: suite/innodb/t/innodb-import-partition.test:348
UPDATE t1 SET c = 110 WHERE a > 20;
--#
-- source: suite/innodb/t/innodb-import-partition.test:358
call mtr.add_suppression("Cannot calculate statistics for table .* because the \.ibd file is missing");
--#
-- source: suite/innodb/t/innodb-import-partition.test:359
call mtr.add_suppression("Cannot delete tablespace .* in DISCARD TABLESPACE. Tablespace not found");
--#
-- source: suite/innodb/t/innodb-import-partition.test:360
call mtr.add_suppression("Cannot delete tablespace .* because it is not found in the tablespace memory cache.");
--#
-- source: suite/innodb/t/innodb-import-partition.test:364
call mtr.add_suppression("Unable to import tablespace .* because it already exists.  Please DISCARD the tablespace before IMPORT.");
--#
-- source: suite/innodb/t/innodb-import-partition.test:365
call mtr.add_suppression("Missing \.ibd file for table .test...t1. .. Partition");
--#
-- source: suite/innodb/t/innodb-index-debug.test:17
CREATE TABLE t1(c1 INT NOT NULL, c2 INT, PRIMARY KEY(c1)) Engine=InnoDB;
--#
-- source: suite/innodb/t/innodb-index-debug.test:19
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),(4,4),(5,5);
--#
-- source: suite/innodb/t/innodb-index-debug.test:21
SET SESSION DEBUG='+d,ib_build_indexes_too_many_concurrent_trxs, ib_rename_indexes_too_many_concurrent_trxs, ib_drop_index_too_many_concurrent_trxs';
--#
-- source: suite/innodb/t/innodb-index-debug.test:24
SET SESSION DEBUG=DEFAULT;
--#
-- source: suite/innodb/t/innodb-index-debug.test:32
CREATE TABLE bug13861218 (c1 INT NOT NULL, c2 INT NOT NULL, INDEX(c2))
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index-debug.test:34
INSERT INTO bug13861218 VALUES (8, 0), (4, 0), (0, 0);
--#
-- source: suite/innodb/t/innodb-index-debug.test:38
CREATE UNIQUE INDEX ui ON bug13861218(c1);
--#
-- source: suite/innodb/t/innodb-index-debug.test:39
SET DEBUG='-d,ddl_buf_add_two';
--#
-- source: suite/innodb/t/innodb-index-debug.test:40
DROP TABLE bug13861218;
--#
-- source: suite/innodb/t/innodb-index-debug.test:42
CREATE TABLE bug13861218 (c1 INT NOT NULL, c2 INT UNIQUE) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index-debug.test:43
INSERT INTO bug13861218 VALUES (8, NULL), (4, NULL), (0, NULL);
--#
-- source: suite/innodb/t/innodb-index-debug.test:56
create table t480(a serial)engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-debug.test:60
insert into t480 select 0 from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:66
create table t1(f1 int auto_increment not null,
		f2 char(200) not null, f3 char(200) not null,
		primary key(f1,f2,f3), key(f1))engine=innodb charset latin1;
--#
-- source: suite/innodb/t/innodb-index-debug.test:69
insert into t1 select NULL,'aaa','bbb' from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:70
insert into t1 select NULL,'aaaa','bbbb' from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:71
insert into t1 select NULL,'aaaaa','bbbbb' from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:72
insert into t1 select NULL,'aaaaaa','bbbbbb' from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:73
SET DEBUG = '+d,ddl_write_failure';
--#
-- source: suite/innodb/t/innodb-index-debug.test:75
alter table t1 drop primary key,add primary key(f2,f1);
--#
-- source: suite/innodb/t/innodb-index-debug.test:76
SET DEBUG = '-d,ddl_write_failure';
--#
-- source: suite/innodb/t/innodb-index-debug.test:81
create table t1(k1 int auto_increment primary key,
k2 char(200),k3 char(200))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-debug.test:83
insert into t1 values(NULL,'a','b'), (NULL,'aa','bb');
--#
-- source: suite/innodb/t/innodb-index-debug.test:84
SET DEBUG_SYNC= 'ddl_after_scan
SIGNAL opened WAIT_FOR flushed';
--#
-- source: suite/innodb/t/innodb-index-debug.test:90
INSERT INTO t1 select NULL,'aaa','bbb' from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:91
SET DEBUG_SYNC= 'now SIGNAL flushed';
--#
-- source: suite/innodb/t/innodb-index-debug.test:97
SELECT COUNT(k1),k2,k3 FROM t1 GROUP BY k2,k3;
--#
-- source: suite/innodb/t/innodb-index-debug.test:109
SET debug = '+d,row_log_tmpfile_fail';
--#
-- source: suite/innodb/t/innodb-index-debug.test:111
INSERT INTO t1 select NULL,'aaaa','bbbb' from t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:113
SET debug = '-d,row_log_tmpfile_fail';
--#
-- source: suite/innodb/t/innodb-index-debug.test:156
drop table t480;
--#
-- source: suite/innodb/t/innodb-index-debug.test:164
SET debug="+d,innodb_alter_table_pk_assert_no_sort";
--#
-- source: suite/innodb/t/innodb-index-debug.test:168
SET debug="-d,innodb_alter_table_pk_assert_no_sort";
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:10
CREATE TABLE t (a INT PRIMARY KEY, b INT NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:13
SET DEBUG_SYNC='alter_table_inplace_after_lock_downgrade SIGNAL do WAIT_FOR m';
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:14
SET DEBUG_SYNC='innodb_after_inplace_alter_table SIGNAL scanned WAIT_FOR done';
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:16
CREATE INDEX tb ON t(b);
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:19
SET DEBUG_SYNC='now WAIT_FOR do';
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:20
SET DEBUG_SYNC='row_update_for_mysql_error SIGNAL m WAIT_FOR scanned';
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:22
UPDATE t SET a=2 WHERE a=1;
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:23
call mtr.add_suppression(' record in index .*tb was not found on rollback, trying to insert');
--#
-- source: suite/innodb/t/innodb-index-online-delete.test:24
SET DEBUG_SYNC='now SIGNAL done';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:4
CREATE TABLE parent (a INT PRIMARY KEY, b INT NOT NULL) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:5
INSERT INTO parent VALUES(1,2),(2,3);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:7
CREATE INDEX tb ON parent(b);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:9
INSERT INTO parent VALUES(10,20),(20,30);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:11
CREATE TABLE child (a1 INT PRIMARY KEY, a2 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:13
CREATE INDEX tb ON child(a2);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:15
INSERT INTO child VALUES(10,20);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:18
ALTER TABLE child ADD FOREIGN KEY(a2) REFERENCES parent(b),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:23
ALTER TABLE child ADD CONSTRAINT fk_1 FOREIGN KEY (a2)
REFERENCES parent(b) ON DELETE SET NULL ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:27
SELECT * FROM information_schema.INNODB_FOREIGN ORDER BY ID;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:29
SELECT * FROM information_schema.INNODB_FOREIGN_COLS ORDER BY ID, POS;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:39
INSERT INTO child VALUES(1,2),(2,3);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:42
INSERT INTO child VALUES(4,4);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:50
ALTER TABLE child ADD CONSTRAINT fk_20 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:58
CREATE INDEX idx1 on parent(a, b);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:60
ALTER TABLE child ADD CONSTRAINT fk_10 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:65
ALTER TABLE child ADD CONSTRAINT fk_2 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE, ADD INDEX idx1(a1,a2),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:69
ALTER TABLE child ADD CONSTRAINT fk_3 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:79
INSERT INTO child VALUES(5,4);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:83
DELETE FROM parent where a = 1;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:95
SET DEBUG = '+d,innodb_test_open_ref_fail';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:96
ALTER TABLE child ADD CONSTRAINT fk_4 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:99
SET DEBUG = '-d,innodb_test_open_ref_fail';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:105
SELECT t2.name, t1.name FROM information_schema.innodb_columns t1, information_schema.innodb_tables t2 WHERE t1.table_id = t2.table_id AND t2.name LIKE "%child" ORDER BY t1.name;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:107
SELECT NAME FROM information_schema.INNODB_TABLES WHERE NAME not like 'sys\/%'
  AND name NOT LIKE 'mysql\/%';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:116
INSERT INTO child VALUES(6,5);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:122
CREATE TABLE `#parent` (a INT PRIMARY KEY, b INT NOT NULL) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:124
CREATE INDEX tb ON `#parent`(a, b);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:126
CREATE TABLE `#child` (a1 INT PRIMARY KEY, a2 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:128
CREATE INDEX tb ON `#child`(a1, a2);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:131
SET DEBUG = '+d,innodb_test_no_foreign_idx';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:133
ALTER TABLE `#child` ADD CONSTRAINT fk_40 FOREIGN KEY (a1, a2)
REFERENCES `#parent`(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:139
SET DEBUG = '-d,innodb_test_no_foreign_idx';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:147
SET DEBUG = '+d,innodb_test_no_reference_idx';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:149
ALTER TABLE child ADD CONSTRAINT fk_42 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:155
SET DEBUG = '-d,innodb_test_no_reference_idx';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:159
SET DEBUG = '+d,innodb_test_wrong_fk_option';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:164
SET DEBUG = '-d,innodb_test_wrong_fk_option';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:172
SET DEBUG = '+d,innodb_test_cannot_add_fk_system';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:174
ALTER TABLE `#child` ADD CONSTRAINT fk_43 FOREIGN KEY (a1, a2)
REFERENCES `#parent`(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:180
SET DEBUG = '-d,innodb_test_cannot_add_fk_system';
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:182
DROP TABLE `#child`;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:183
DROP TABLE `#parent`;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:188
ALTER TABLE child ADD CONSTRAINT fk_5 FOREIGN KEY (a2) REFERENCES parent(b)
ON DELETE SET NULL ON UPDATE CASCADE,
ADD CONSTRAINT fk_6 FOREIGN KEY (a1, a2)
REFERENCES parent(a, b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:220
ALTER TABLE child DROP INDEX tb, ADD CONSTRAINT fk_4 FOREIGN KEY (a2)
REFERENCES parent(b) ON DELETE CASCADE ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:252
ALTER TABLE child CHANGE a2 a3 INT,
ADD CONSTRAINT fk_1 FOREIGN KEY (a2) REFERENCES parent(b)
ON DELETE SET NULL ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:257
ALTER TABLE child CHANGE a2 a3 INT,
ADD CONSTRAINT fk_1 FOREIGN KEY (a3) REFERENCES parent(b)
ON DELETE SET NULL ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:274
CREATE TABLE child (a1 INT NOT NULL, a2 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:290
SELECT * FROM INFORMATION_SCHEMA.INNODB_FOREIGN ORDER BY ID;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:322
SELECT * from information_schema.INNODB_FOREIGN ORDER BY ID;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:334
ALTER TABLE child CHANGE a1 a3 INT,
ADD CONSTRAINT fk_1 FOREIGN KEY (a3) REFERENCES parent(b)
ON DELETE SET NULL ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:361
CREATE TABLE parent (a INT PRIMARY KEY, b INT NOT NULL, c INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:362
INSERT INTO parent VALUES(1,2,3),(2,3,4);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:366
CREATE TABLE child (a1 INT NOT NULL, a2 INT, a3 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:369
ALTER TABLE child
ADD CONSTRAINT fk_a FOREIGN KEY (a2) REFERENCES parent(b)
ON DELETE SET NULL ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:374
ALTER TABLE child
ADD CONSTRAINT fk_b FOREIGN KEY (a1) REFERENCES parent(a),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:378
ALTER TABLE child CHANGE a2 a2_new INT, CHANGE a1 a1_new INT;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:387
ALTER TABLE child
ADD CONSTRAINT fk_new_1 FOREIGN KEY (a1_new) REFERENCES parent(b),
ADD CONSTRAINT fk_new_2 FOREIGN KEY (a2_new) REFERENCES parent(a),
ADD CONSTRAINT fk_new_3 FOREIGN KEY (a3) REFERENCES parent(c),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:401
ALTER TABLE child
ADD CONSTRAINT fk_new_1 FOREIGN KEY (a1_new) REFERENCES parent(b),
ADD CONSTRAINT fk_new_2 FOREIGN KEY (a2_new) REFERENCES parent(a),
ADD CONSTRAINT fk_new_3 FOREIGN KEY (a3) REFERENCES parent(a),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:452
CREATE TABLE Parent (a INT PRIMARY KEY, b INT NOT NULL) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:453
INSERT INTO Parent VALUES(1,2),(2,3);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:455
CREATE INDEX tb ON Parent(b);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:457
INSERT INTO Parent VALUES(10,20),(20,30);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:459
CREATE TABLE Child (a1 INT PRIMARY KEY, a2 INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:461
CREATE INDEX tb ON Child(a2);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:463
INSERT INTO Child VALUES(10,20);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:467
ALTER TABLE Child ADD CONSTRAINT fk_1 FOREIGN KEY (a2)
REFERENCES Parent(b) ON DELETE SET NULL ON UPDATE CASCADE,
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:471
DROP TABLE Child;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:472
DROP TABLE Parent;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:476
CREATE TABLE `t2`(a int,c int,d int) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:477
CREATE TABLE `t3`(a int,c int,d int) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:478
CREATE INDEX idx ON t3(a);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:480
ALTER TABLE `t2` ADD CONSTRAINT `fw` FOREIGN KEY (`c`) REFERENCES t3 (a);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:482
ALTER TABLE `t2` ADD CONSTRAINT `e` foreign key (`d`) REFERENCES t3(a);
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:485
ALTER TABLE `t3` ADD CONSTRAINT `e` foreign key (`c`) REFERENCES `t2`(`c`) ON UPDATE SET NULL;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:488
SELECT * FROM INFORMATION_SCHEMA.INNODB_FOREIGN_COLS ORDER BY ID, POS;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:499
create table t1(f1 int,primary key(f1))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:500
create table t2(f2 int,f3 int,key t(f2,f3),foreign key(f2) references t1(f1))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:503
drop index t on t2;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:508
create table t1(f1 int ,primary key(f1))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:509
create table t2(f2 int,f3 int, key t(f2),foreign key(f2) references t1(f1))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:512
alter table t2 drop key t,algorithm=inplace;
--#
-- source: suite/innodb/t/innodb-index-online-fk.test:518
create table t2(f2 int,f3 int, key t(f2),key t1(f2,f3),
foreign key(f2) references t1(f1))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:21
CREATE TABLE t (a INT PRIMARY KEY, c TEXT) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:22
CREATE TABLE u (a INT PRIMARY KEY, b INT, c INT NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:24
INSERT INTO t VALUES (1,'aa');
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:26
INSERT INTO u SET a=1, c=1;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:27
INSERT INTO u SELECT a+1,NULL,a+1 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:28
INSERT INTO u SELECT a+2,NULL,a+2 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:29
INSERT INTO u SELECT a+4,NULL,a+4 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:30
INSERT INTO u SELECT a+8,NULL,a+8 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:31
INSERT INTO u SELECT a+16,NULL,a+16 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:32
INSERT INTO u SELECT a+32,NULL,a+32 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:33
INSERT INTO u SELECT a+64,NULL,a+64 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:34
INSERT INTO u SELECT a+128,NULL,a+64 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:35
INSERT INTO u SELECT a+256,NULL,a+64 FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:39
DELETE FROM u;
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:42
SET DEBUG_SYNC='row_log_apply_before SIGNAL created_u WAIT_FOR dml_done_u';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:44
ALTER TABLE u ADD INDEX (c);
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:49
SELECT COUNT(*) = 1 from information_schema.processlist
  WHERE state = 'Waiting for table metadata lock' AND
        info = 'ALTER TABLE u ADD INDEX (c)';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:55
SET DEBUG_SYNC='now WAIT_FOR created_u';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:56
SELECT state FROM information_schema.processlist
WHERE info='ALTER TABLE u ADD INDEX (c)';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:60
SET DEBUG_SYNC='row_log_apply_before SIGNAL created_t WAIT_FOR dml_done_t';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:62
CREATE INDEX c1 ON t (c(1));
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:64
SET DEBUG_SYNC='now WAIT_FOR created_t';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:65
UPDATE t SET c='ab';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:69
SET DEBUG_SYNC='now SIGNAL dml_done_u';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:72
SET DEBUG_SYNC='now SIGNAL dml_done_t';
--#
-- source: suite/innodb/t/innodb-index-online-purge.test:79
DROP TABLE t,u;
--#
-- source: suite/innodb/t/innodb-index-online.test:15
SELECT name, count FROM INFORMATION_SCHEMA.INNODB_METRICS WHERE
subsystem = 'ddl' and count > 16;
--#
-- source: suite/innodb/t/innodb-index-online.test:19
SET @global_innodb_file_per_table_orig = @@global.innodb_file_per_table;
--#
-- source: suite/innodb/t/innodb-index-online.test:25
CREATE TABLE t1 (c1 INT PRIMARY KEY, c2 INT, c3 TEXT)
ENGINE=InnoDB STATS_PERSISTENT=0;
--#
-- source: suite/innodb/t/innodb-index-online.test:27
INSERT INTO t1 VALUES (1,1,''), (2,2,''), (3,3,''), (4,4,''), (5,5,'');
--#
-- source: suite/innodb/t/innodb-index-online.test:33
SET DEBUG_SYNC = 'write_row_noreplace SIGNAL have_handle WAIT_FOR go_ahead';
--#
-- source: suite/innodb/t/innodb-index-online.test:35
INSERT INTO t1 VALUES(1,2,3);
--#
-- source: suite/innodb/t/innodb-index-online.test:42
SET DEBUG_SYNC = 'now WAIT_FOR have_handle';
--#
-- source: suite/innodb/t/innodb-index-online.test:46
SET DEBUG_SYNC = 'now SIGNAL go_ahead';
--#
-- source: suite/innodb/t/innodb-index-online.test:55
SET SESSION DEBUG = '+d,innodb_OOM_prepare_inplace_alter';
--#
-- source: suite/innodb/t/innodb-index-online.test:58
SET SESSION DEBUG = '-d,innodb_OOM_prepare_inplace_alter';
--#
-- source: suite/innodb/t/innodb-index-online.test:59
SET SESSION DEBUG = '+d,innodb_OOM_inplace_alter';
--#
-- source: suite/innodb/t/innodb-index-online.test:61
CREATE UNIQUE INDEX c2 ON t1(c2);
--#
-- source: suite/innodb/t/innodb-index-online.test:62
SET SESSION DEBUG = '-d,innodb_OOM_inplace_alter';
--#
-- source: suite/innodb/t/innodb-index-online.test:64
DROP INDEX c2 ON t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:70
INSERT INTO t1 VALUES(7,4,2);
--#
-- source: suite/innodb/t/innodb-index-online.test:75
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL scanned WAIT_FOR rollback_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:86
DELETE FROM t1 WHERE c1 = 7;
--#
-- source: suite/innodb/t/innodb-index-online.test:92
ALTER TABLE t1 ADD FOREIGN KEY(c2) REFERENCES t1(c2), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online.test:96
ALTER TABLE t1 ADD UNIQUE INDEX(c2), LOCK = EXCLUSIVE, ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online.test:102
SET DEBUG_SYNC = 'now WAIT_FOR scanned';
--#
-- source: suite/innodb/t/innodb-index-online.test:110
SET DEBUG_SYNC = 'now SIGNAL rollback_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:130
INSERT INTO t1 VALUES(6,3,1);
--#
-- source: suite/innodb/t/innodb-index-online.test:136
DELETE FROM t1 WHERE c1=6;
--#
-- source: suite/innodb/t/innodb-index-online.test:146
ALTER TABLE t1 STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb-index-online.test:149
UPDATE mysql.innodb_index_stats SET stat_value = 5
WHERE database_name = 'test' AND table_name= 't1' AND index_name = 'PRIMARY'
AND stat_value = 6;
--#
-- source: suite/innodb/t/innodb-index-online.test:153
SELECT * FROM mysql.innodb_index_stats WHERE table_name IN ('t1');
--#
-- source: suite/innodb/t/innodb-index-online.test:154
CREATE TABLE t1_c2_stats SELECT * FROM mysql.innodb_index_stats
WHERE database_name = 'test' AND table_name = 't1' and index_name = 'c2';
--#
-- source: suite/innodb/t/innodb-index-online.test:157
ANALYZE TABLE t1_c2_stats;
--#
-- source: suite/innodb/t/innodb-index-online.test:159
SELECT * FROM mysql.innodb_index_stats WHERE table_name IN ('t1', 't1_c2_stats');
--#
-- source: suite/innodb/t/innodb-index-online.test:166
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL c2d_created WAIT_FOR kill_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:171
SET DEBUG_SYNC = 'now WAIT_FOR c2d_created';
--#
-- source: suite/innodb/t/innodb-index-online.test:176
SET DEBUG_SYNC = 'now SIGNAL kill_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:186
INSERT INTO t1 SELECT  5 + c1, c2,  c3 FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:187
INSERT INTO t1 SELECT 10 + c1, c2, c3 FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:188
INSERT INTO t1 SELECT 20 + c1, c2, c3 FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:189
INSERT INTO t1 SELECT 40 + c1, c2, c3 FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:192
EXPLAIN SELECT COUNT(*) FROM t1 WHERE c2 > 3;
--#
-- source: suite/innodb/t/innodb-index-online.test:197
UPDATE t1_c2_stats SET index_name = 'c2d';
--#
-- source: suite/innodb/t/innodb-index-online.test:199
UPDATE t1_c2_stats SET stat_value = 2 WHERE stat_name = 'n_diff_pfx01';
--#
-- source: suite/innodb/t/innodb-index-online.test:200
INSERT INTO t1_c2_stats
SELECT database_name, table_name, index_name, last_update, 'n_diff_pfx02', 80,
sample_size, 'c2,c1' FROM t1_c2_stats
WHERE stat_name = 'n_diff_pfx01' AND stat_description = 'c2';
--#
-- source: suite/innodb/t/innodb-index-online.test:204
INSERT INTO mysql.innodb_index_stats SELECT * FROM t1_c2_stats;
--#
-- source: suite/innodb/t/innodb-index-online.test:205
DROP TABLE t1_c2_stats;
--#
-- source: suite/innodb/t/innodb-index-online.test:221
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL c2e_created WAIT_FOR dml2_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:223
SET lock_wait_timeout = 10;
--#
-- source: suite/innodb/t/innodb-index-online.test:225
ALTER TABLE t1 CHANGE c2 c22 INT, DROP INDEX c2d, ADD INDEX c2e(c22),
ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online.test:232
INSERT INTO t1 SELECT  80 + c1, c2, c3 FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:233
INSERT INTO t1 SELECT 160 + c1, c2, c3 FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:234
UPDATE t1 SET c2 = c2 + 1;
--#
-- source: suite/innodb/t/innodb-index-online.test:235
SET DEBUG_SYNC = 'now WAIT_FOR c2e_created';
--#
-- source: suite/innodb/t/innodb-index-online.test:255
SELECT sf.name, sf.pos FROM INFORMATION_SCHEMA.INNODB_INDEXES si
INNER JOIN INFORMATION_SCHEMA.INNODB_FIELDS sf
ON si.index_id = sf.index_id WHERE si.name = '?c2e';
--#
-- source: suite/innodb/t/innodb-index-online.test:260
SET DEBUG_SYNC = 'now SIGNAL dml2_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:272
SELECT sf.name, sf.pos FROM INFORMATION_SCHEMA.INNODB_INDEXES si
INNER JOIN INFORMATION_SCHEMA.INNODB_FIELDS sf
ON si.index_id = sf.index_id WHERE si.name = 'c2e';
--#
-- source: suite/innodb/t/innodb-index-online.test:283
ALTER TABLE t1 COMMENT 'testing if c2e will be dropped';
--#
-- source: suite/innodb/t/innodb-index-online.test:291
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL c2f_created WAIT_FOR dml3_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:293
ALTER TABLE t1 ADD INDEX c2f(c22f), CHANGE c2 c22f INT;
--#
-- source: suite/innodb/t/innodb-index-online.test:296
SET DEBUG_SYNC = 'now WAIT_FOR c2f_created';
--#
-- source: suite/innodb/t/innodb-index-online.test:301
INSERT INTO t1 SELECT 320 + c1, c2, c3 FROM t1 WHERE c1 > 160;
--#
-- source: suite/innodb/t/innodb-index-online.test:302
DELETE FROM t1 WHERE c1 > 320;
--#
-- source: suite/innodb/t/innodb-index-online.test:311
SET DEBUG_SYNC = 'now SIGNAL dml3_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:317
SELECT COUNT(c22f) FROM t1;
--#
-- source: suite/innodb/t/innodb-index-online.test:322
ALTER TABLE t1 ADD UNIQUE INDEX c3p5(c3(5));
--#
-- source: suite/innodb/t/innodb-index-online.test:323
UPDATE t1 SET c3 = NULL WHERE c3 = '';
--#
-- source: suite/innodb/t/innodb-index-online.test:325
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL c3p5_created WAIT_FOR ins_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:330
SET DEBUG_SYNC = 'now WAIT_FOR c3p5_created';
--#
-- source: suite/innodb/t/innodb-index-online.test:333
SELECT sf.name, sf.pos FROM INFORMATION_SCHEMA.INNODB_INDEXES si
INNER JOIN INFORMATION_SCHEMA.INNODB_FIELDS sf
ON si.index_id = sf.index_id WHERE si.name = '?c3p5';
--#
-- source: suite/innodb/t/innodb-index-online.test:337
SET DEBUG_SYNC = 'ib_after_row_insert SIGNAL ins_done WAIT_FOR ddl_timed_out';
--#
-- source: suite/innodb/t/innodb-index-online.test:339
INSERT INTO t1 VALUES(347,33101,NULL);
--#
-- source: suite/innodb/t/innodb-index-online.test:344
SET DEBUG_SYNC = 'now SIGNAL ddl_timed_out';
--#
-- source: suite/innodb/t/innodb-index-online.test:348
SELECT sf.name, sf.pos FROM INFORMATION_SCHEMA.INNODB_INDEXES si
INNER JOIN INFORMATION_SCHEMA.INNODB_FIELDS sf
ON si.index_id = sf.index_id WHERE si.name = 'c3p5';
--#
-- source: suite/innodb/t/innodb-index-online.test:366
SET DEBUG_SYNC = 'row_log_apply_before SIGNAL c2g_created WAIT_FOR dml4_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:370
ALTER TABLE t1 DROP INDEX c2f, ADD INDEX c2g(c22f);
--#
-- source: suite/innodb/t/innodb-index-online.test:373
SET DEBUG_SYNC = 'now WAIT_FOR c2g_created';
--#
-- source: suite/innodb/t/innodb-index-online.test:385
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = 'Waiting for table level lock' and
        info = 'ALTER TABLE t1 DISCARD TABLESPACE';
--#
-- source: suite/innodb/t/innodb-index-online.test:390
SET DEBUG_SYNC = 'now SIGNAL dml4_done';
--#
-- source: suite/innodb/t/innodb-index-online.test:405
ALTER TABLE t1 DROP INDEX c2d, DROP INDEX c2f;
--#
-- source: suite/innodb/t/innodb-index-online.test:409
ALTER TABLE t1 ADD INDEX c2h(c22f), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-index-online.test:411
ALTER TABLE t1 ADD INDEX c2h(c22f), ALGORITHM = COPY;
--#
-- source: suite/innodb/t/innodb-index-online.test:414
SET DEBUG = '';
--#
-- source: suite/innodb/t/innodb-index.test:5
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS;
--#
-- source: suite/innodb/t/innodb-index.test:8
create table t1(a varchar(2) primary key) engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:9
insert into t1 values('');
--#
-- source: suite/innodb/t/innodb-index.test:11
create index t1a1 on t1(a(1));
--#
-- source: suite/innodb/t/innodb-index.test:15
create table t1(a int not null, b int, c char(10) not null, d varchar(20)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:16
insert into t1 values (5,5,'oo','oo'),(4,4,'tr','tr'),(3,4,'ad','ad'),(2,3,'ak','ak');
--#
-- source: suite/innodb/t/innodb-index.test:19
alter table t1 add index b (b), add index b (b);
--#
-- source: suite/innodb/t/innodb-index.test:21
alter table t1 add index (b,b);
--#
-- source: suite/innodb/t/innodb-index.test:23
alter table t1 add index d2 (d);
--#
-- source: suite/innodb/t/innodb-index.test:29
explain select * from t1 force index(d2) order by d;
--#
-- source: suite/innodb/t/innodb-index.test:30
select * from t1 force index (d2) order by d;
--#
-- source: suite/innodb/t/innodb-index.test:32
alter table t1 add unique index (b);
--#
-- source: suite/innodb/t/innodb-index.test:35
alter table t1 add index (b);
--#
-- source: suite/innodb/t/innodb-index.test:40
alter table t1 add unique index (c), add index (d);
--#
-- source: suite/innodb/t/innodb-index.test:44
explain select * from t1 force index(c) order by c;
--#
-- source: suite/innodb/t/innodb-index.test:46
alter table t1 add primary key (a), drop index c;
--#
-- source: suite/innodb/t/innodb-index.test:49
alter table t1 add primary key (c);
--#
-- source: suite/innodb/t/innodb-index.test:51
alter table t1 drop primary key, add primary key (b);
--#
-- source: suite/innodb/t/innodb-index.test:52
create unique index c on t1 (c);
--#
-- source: suite/innodb/t/innodb-index.test:57
select * from t1 force index(c) order by c;
--#
-- source: suite/innodb/t/innodb-index.test:59
alter table t1 drop index b, add index (b);
--#
-- source: suite/innodb/t/innodb-index.test:62
insert into t1 values(6,1,'ggg','ggg');
--#
-- source: suite/innodb/t/innodb-index.test:64
select * from t1 force index(b) order by b;
--#
-- source: suite/innodb/t/innodb-index.test:66
select * from t1 force index(d) order by d;
--#
-- source: suite/innodb/t/innodb-index.test:70
explain select * from t1 force index(b) order by b;
--#
-- source: suite/innodb/t/innodb-index.test:72
explain select * from t1 force index(d) order by d;
--#
-- source: suite/innodb/t/innodb-index.test:76
create table t1(a int not null, b int, c char(10), d varchar(20), primary key (a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:77
insert into t1 values (1,1,'ab','ab'),(2,2,'ac','ac'),(3,3,'ad','ad'),(4,4,'afe','afe');
--#
-- source: suite/innodb/t/innodb-index.test:80
alter table t1 add index (c(2));
--#
-- source: suite/innodb/t/innodb-index.test:82
alter table t1 add unique index (d(10));
--#
-- source: suite/innodb/t/innodb-index.test:85
insert into t1 values(5,1,'ggg','ggg');
--#
-- source: suite/innodb/t/innodb-index.test:97
alter table t1 drop index d;
--#
-- source: suite/innodb/t/innodb-index.test:99
insert into t1 values(8,9,'fff','fff');
--#
-- source: suite/innodb/t/innodb-index.test:107
explain select * from t1 order by d;
--#
-- source: suite/innodb/t/innodb-index.test:112
insert into t1 values (1,1,'ab','ab'),(2,2,'ac','ac'),(3,2,'ad','ad'),(4,4,'afe','afe');
--#
-- source: suite/innodb/t/innodb-index.test:115
alter table t1 add unique index (b,c);
--#
-- source: suite/innodb/t/innodb-index.test:126
alter table t1 add index (b,c);
--#
-- source: suite/innodb/t/innodb-index.test:128
insert into t1 values(11,11,'kkk','kkk');
--#
-- source: suite/innodb/t/innodb-index.test:137
alter table t1 add unique index (c,d);
--#
-- source: suite/innodb/t/innodb-index.test:139
insert into t1 values(13,13,'yyy','aaa');
--#
-- source: suite/innodb/t/innodb-index.test:152
create table t1(a int not null, b int not null, c int, primary key (a), key (b)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:153
create table t3(a int not null, c int not null, d int, primary key (a), key (c)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:154
create table t4(a int not null, d int not null, e int, primary key (a), key (d)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:155
create table t2(a int not null, b int, c int, d int, e int,
foreign key (b) references t1(b) on delete set null,
foreign key (c) references t3(c), foreign key (d) references t4(d) on update set null)
engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:160
alter table t1 drop index b;
--#
-- source: suite/innodb/t/innodb-index.test:162
alter table t3 drop index c;
--#
-- source: suite/innodb/t/innodb-index.test:164
alter table t4 drop index d;
--#
-- source: suite/innodb/t/innodb-index.test:166
alter table t2 drop index b;
--#
-- source: suite/innodb/t/innodb-index.test:168
alter table t2 drop index b, drop index c, drop index d;
--#
-- source: suite/innodb/t/innodb-index.test:170
alter table t2 MODIFY b INT NOT NULL, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:173
alter table t2 MODIFY b INT NOT NULL, ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-index.test:177
alter table t2 DROP COLUMN b, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:179
alter table t2 DROP COLUMN b;
--#
-- source: suite/innodb/t/innodb-index.test:181
alter table t1 DROP COLUMN b, ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:183
alter table t1 DROP COLUMN b;
--#
-- source: suite/innodb/t/innodb-index.test:184
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
--#
-- source: suite/innodb/t/innodb-index.test:188
create unique index dc on t2 (d,c);
--#
-- source: suite/innodb/t/innodb-index.test:189
create index dc on t1 (b,c);
--#
-- source: suite/innodb/t/innodb-index.test:196
alter table t2 add primary key (alpha), change a alpha int,
change b beta int not null, change c charlie int not null;
--#
-- source: suite/innodb/t/innodb-index.test:199
alter table t2 add primary key (alpha), change a alpha int,
change c charlie int not null, change d delta int not null;
--#
-- source: suite/innodb/t/innodb-index.test:201
alter table t2 add primary key (alpha), change a alpha int,
change b beta int, modify c int not null;
--#
-- source: suite/innodb/t/innodb-index.test:205
insert into t3 values (1,1,1);
--#
-- source: suite/innodb/t/innodb-index.test:206
insert into t4 values (1,1,1);
--#
-- source: suite/innodb/t/innodb-index.test:207
insert into t2 values (1,1,1,1,1);
--#
-- source: suite/innodb/t/innodb-index.test:210
alter table t4 add constraint dc foreign key (a) references t1(a);
--#
-- source: suite/innodb/t/innodb-index.test:215
alter table t3 add constraint dc foreign key (a) references t1(a);
--#
-- source: suite/innodb/t/innodb-index.test:222
alter table t2 drop index b, add index (beta);
--#
-- source: suite/innodb/t/innodb-index.test:228
drop index dc on t4;
--#
-- source: suite/innodb/t/innodb-index.test:231
alter table t3 drop foreign key dc;
--#
-- source: suite/innodb/t/innodb-index.test:232
alter table t4 drop foreign key dc;
--#
-- source: suite/innodb/t/innodb-index.test:238
drop table t2,t4,t3,t1;
--#
-- source: suite/innodb/t/innodb-index.test:244
create table t1(a int not null, b int) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:245
insert into t1 values (1,1),(1,1),(1,1),(1,1);
--#
-- source: suite/innodb/t/innodb-index.test:247
alter table t1 add unique index (a);
--#
-- source: suite/innodb/t/innodb-index.test:251
alter table t1 add unique index (a), add unique index(b);
--#
-- source: suite/innodb/t/innodb-index.test:255
create table t1(a int not null, c int not null,b int, primary key(a), unique key(c), key(b)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:256
alter table t1 drop index c, drop index b;
--#
-- source: suite/innodb/t/innodb-index.test:260
create table t1(a int not null, b int, primary key(a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:266
insert into t1 values (1,1,'ab','ab'),(2,2,'ac','ac'),(3,3,'ac','ac'),(4,4,'afe','afe'),(5,4,'affe','affe');
--#
-- source: suite/innodb/t/innodb-index.test:268
alter table t1 add unique index (b), add unique index (c), add unique index (d);
--#
-- source: suite/innodb/t/innodb-index.test:270
alter table t1 add unique index (c), add unique index (b), add index (d);
--#
-- source: suite/innodb/t/innodb-index.test:274
create table t1(a int not null, b int not null, c int, primary key (a), key(c)) engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:275
insert into t1 values (5,1,5),(4,2,4),(3,3,3),(2,4,2),(1,5,1);
--#
-- source: suite/innodb/t/innodb-index.test:279
insert into t1 values (10,20,20),(11,19,19),(12,18,18),(13,17,17);
--#
-- source: suite/innodb/t/innodb-index.test:293
create table t1(a int not null, b int not null) engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:296
alter table t1 add primary key(b);
--#
-- source: suite/innodb/t/innodb-index.test:309
create table t1(a int not null) engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:312
alter table t1 add primary key(a);
--#
-- source: suite/innodb/t/innodb-index.test:328
SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
--#
-- source: suite/innodb/t/innodb-index.test:331
CREATE TABLE t1(
  c1	BIGINT(12) NOT NULL,
  PRIMARY KEY (c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb-index.test:336
CREATE TABLE t2(
  c1	BIGINT(16) NOT NULL,
  c2	BIGINT(12) NOT NULL,
  c3	BIGINT(12) NOT NULL,
  PRIMARY KEY (c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb-index.test:343
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3) REFERENCES t1(c1);
--#
-- source: suite/innodb/t/innodb-index.test:347
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
--#
-- source: suite/innodb/t/innodb-index.test:351
CREATE INDEX i_t2_c3_c2 ON t2(c3, c2);
--#
-- source: suite/innodb/t/innodb-index.test:359
INSERT INTO t2 VALUES(0,0,0);
--#
-- source: suite/innodb/t/innodb-index.test:365
CREATE TABLE t2(
  c1	BIGINT(16) NOT NULL,
  c2	BIGINT(12) NOT NULL,
  c3	BIGINT(12) NOT NULL,
  PRIMARY KEY (c1,c2,c3)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb-index.test:383
INSERT INTO t2 VALUES(0,0,1);
--#
-- source: suite/innodb/t/innodb-index.test:393
CREATE TABLE t1(
  c1	BIGINT(12) NOT NULL,
  c2	INT(4) NOT NULL,
  PRIMARY KEY (c2,c1)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
--#
-- source: suite/innodb/t/innodb-index.test:410
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c1,c1), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:413
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c1,c1);
--#
-- source: suite/innodb/t/innodb-index.test:416
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c1,c2), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:419
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c1,c2);
--#
-- source: suite/innodb/t/innodb-index.test:423
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c2,c1), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-index.test:427
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c2,c1), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:430
ALTER TABLE t1 MODIFY COLUMN c2 BIGINT(12) NOT NULL;
--#
-- source: suite/innodb/t/innodb-index.test:438
ALTER TABLE t2 ADD CONSTRAINT fk_t2_ca
 FOREIGN KEY (c3,c2) REFERENCES t1(c2,c1);
--#
-- source: suite/innodb/t/innodb-index.test:446
CREATE INDEX i_t2_c2_c1 ON t2(c2, c1);
--#
-- source: suite/innodb/t/innodb-index.test:448
CREATE INDEX i_t2_c3_c1_c2 ON t2(c3, c1, c2);
--#
-- source: suite/innodb/t/innodb-index.test:460
CREATE TABLE t1 (a INT, b CHAR(1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index.test:461
INSERT INTO t1 VALUES (3,'a'),(3,'b'),(1,'c'),(0,'d'),(1,'e');
--#
-- source: suite/innodb/t/innodb-index.test:462
CREATE TABLE t2 (a INT, b CHAR(1)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index.test:463
CREATE TABLE t2i (a INT, b CHAR(1) NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index.test:464
CREATE TABLE t2c (a INT, b CHAR(1) NOT NULL) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-index.test:466
INSERT INTO t2i SELECT * FROM t1;
--#
-- source: suite/innodb/t/innodb-index.test:467
INSERT INTO t2c SELECT * FROM t1;
--#
-- source: suite/innodb/t/innodb-index.test:476
CREATE INDEX t1a ON t1(a);
--#
-- source: suite/innodb/t/innodb-index.test:478
CREATE INDEX t2a ON t2(a);
--#
-- source: suite/innodb/t/innodb-index.test:481
ALTER TABLE t2i ADD PRIMARY KEY(a,b), ADD INDEX t2a(a), ALGORITHM=INPLACE;
--#
-- source: suite/innodb/t/innodb-index.test:482
ALTER TABLE t2c ADD PRIMARY KEY(a,b), ADD INDEX t2a(a), ALGORITHM=COPY;
--#
-- source: suite/innodb/t/innodb-index.test:487
SELECT * FROM t2i;
--#
-- source: suite/innodb/t/innodb-index.test:489
SELECT * FROM t2i FORCE INDEX(t2a) ORDER BY a;
--#
-- source: suite/innodb/t/innodb-index.test:491
SELECT * FROM t2c;
--#
-- source: suite/innodb/t/innodb-index.test:493
SELECT * FROM t2c FORCE INDEX(t2a) ORDER BY a;
--#
-- source: suite/innodb/t/innodb-index.test:497
SELECT * FROM t2 FORCE INDEX(t2a) ORDER BY a;
--#
-- source: suite/innodb/t/innodb-index.test:512
alter table t2 add index t2a(b);
--#
-- source: suite/innodb/t/innodb-index.test:513
alter table t2 drop index t2a, add index t2a(b);
--#
-- source: suite/innodb/t/innodb-index.test:515
show create table t2i;
--#
-- source: suite/innodb/t/innodb-index.test:516
show create table t2c;
--#
-- source: suite/innodb/t/innodb-index.test:520
DROP TABLE t1,t2,t2c,t2i;
--#
-- source: suite/innodb/t/innodb-index.test:527
SELECT name, count_reset FROM INFORMATION_SCHEMA.INNODB_METRICS WHERE
subsystem = 'ddl' and count_reset > 0 AND count_reset > 16;
--#
-- source: suite/innodb/t/innodb-index.test:531
create table t1(f1 int not null, f2 blob)engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:532
insert into t1 values(1, repeat('a',20000));
--#
-- source: suite/innodb/t/innodb-index.test:536
alter table t1 force;
--#
-- source: suite/innodb/t/innodb-index.test:543
create table t1(f1 int not null, f2 int not null,
primary key(f1))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:545
insert into t1 values(1,2), (3,4);
--#
-- source: suite/innodb/t/innodb-index.test:549
alter table t1 add key(f2);
--#
-- source: suite/innodb/t/innodb-index.test:564
create table t1(f1 int auto_increment not null,
		f2 char(200) not null, f3 char(200) not null,
		f4 char(200) not null,primary key(f1))engine=innodb charset latin1;
--#
-- source: suite/innodb/t/innodb-index.test:567
insert into t1 select NULL,'aaa','bbb','ccc' from t480;
--#
-- source: suite/innodb/t/innodb-index.test:568
insert into t1 select NULL,'aaaa','bbbb','cccc' from t480;
--#
-- source: suite/innodb/t/innodb-index.test:569
insert into t1 select NULL,'aaaaa','bbbbb','ccccc' from t480;
--#
-- source: suite/innodb/t/innodb-index.test:570
insert into t1 select NULL,'aaaaaa','bbbbbb','cccccc' from t480;
--#
-- source: suite/innodb/t/innodb-index.test:571
insert into t1 select NULL,'aaaaaaa','bbbbbbb','ccccccc' from t480;
--#
-- source: suite/innodb/t/innodb-index.test:572
insert into t1 select NULL,'aaaaaaaa','bbbbbbbb','cccccccc' from t480;
--#
-- source: suite/innodb/t/innodb-index.test:578
alter table t1 drop primary key, add primary key(f1,f2,f3,f4);
--#
-- source: suite/innodb/t/innodb-index.test:590
alter table t1 drop primary key,add column f5 int not null,
add column f6 int not null,add primary key(f1,f2,f5,f6);
--#
-- source: suite/innodb/t/innodb-index.test:599
alter table t1 drop column f6;
--#
-- source: suite/innodb/t/innodb-index.test:607
alter table t1 add column f6 int;
--#
-- source: suite/innodb/t/innodb-index.test:623
alter table t1 drop column f2;
--#
-- source: suite/innodb/t/innodb-index.test:631
alter table t1 add column f2n int after f1, drop primary key, add
primary key (f1,f5,f2n);
--#
-- source: suite/innodb/t/innodb-index.test:640
alter table t1 change f5 f2n int not null,change f2n f5 int not null,
add column f8 int not null;
--#
-- source: suite/innodb/t/innodb-index.test:649
alter table t1 add column f7 int, drop primary key,
add primary key (f1,f5,f7,f2n);
--#
-- source: suite/innodb/t/innodb-index.test:666
alter table t1 row_format=compact;
--#
-- source: suite/innodb/t/innodb-index.test:689
alter table t1 drop primary key, add primary key(f1,f5,f7), add index
i(f3);
--#
-- source: suite/innodb/t/innodb-index.test:697
alter table t1 drop primary key, add primary key(f1,f5),drop index i;
--#
-- source: suite/innodb/t/innodb-index.test:705
alter table t1 drop primary key, add primary key(f1,f12),
drop column f5, add column f12 int not null;
--#
-- source: suite/innodb/t/innodb-index.test:714
alter table t1 drop primary key, add primary key(f1,f3);
--#
-- source: suite/innodb/t/innodb-index.test:722
alter table t1 drop primary key, add column f3n int,
add column f4n int, add primary key(f1,f3n,f3,f4n);
--#
-- source: suite/innodb/t/innodb-index.test:730
alter table t1 add key(f1);
--#
-- source: suite/innodb/t/innodb-index.test:738
alter table t1 drop primary key, add primary key(f4,f1);
--#
-- source: suite/innodb/t/innodb-index.test:747
alter table t1 drop primary key, add column f5n int,
add column f6n int, add primary key(f5n,f6n,f4,f1);
--#
-- source: suite/innodb/t/innodb-index.test:758
alter table t1 drop primary key, add column f7n int,
add column f8n int, add primary key(f7n,f5n,f8n,f6n,f4,f1);
--#
-- source: suite/innodb/t/innodb-index.test:778
SELECT @@innodb_sort_buffer_size;
--#
-- source: suite/innodb/t/innodb-index.test:779
create table t1(f1 int auto_increment not null,
		f2 char(200) not null, f3 char(200) not null,
		f4 char(200) not null,primary key(f1,f2,f3,f4)) charset latin1;
--#
-- source: suite/innodb/t/innodb-index.test:783
insert into t1 values(106, 'aaa','bbb','cccc');
--#
-- source: suite/innodb/t/innodb-index.test:788
alter table t1 drop primary key, add primary key(f1,f2,f3);
--#
-- source: suite/innodb/t/innodb-index.test:797
insert into t1 values(108,'aaa','bbb','cccc');
--#
-- source: suite/innodb/t/innodb-index.test:802
drop table t1, t480;
--#
-- source: suite/innodb/t/innodb-index.test:810
create table t1(a int not null, b varchar(30) not null,
		primary key (b(10), a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:812
insert into t1 values(0,'khdHps6UxW8Lwaoxa604oK6zkb'),(1,'khdHps6UxW8L');
--#
-- source: suite/innodb/t/innodb-index.test:814
alter table t1 drop primary key, add primary key (b(18),a);
--#
-- source: suite/innodb/t/innodb-index.test:820
insert into t1 values(0,'khdHps6UxW8Lwaoxa604oK6zkb'),(1,'khdHps6UtW8L');
--#
-- source: suite/innodb/t/innodb-index.test:822
alter table t1 drop primary key, add primary key (b(8),a);
--#
-- source: suite/innodb/t/innodb-index.test:833
create table t1(f1 int not null, f2 int not null,
		primary key (f1), unique key(f1, f2))engine=innodb;
--#
-- source: suite/innodb/t/innodb-index.test:835
insert into t1 values(1,3), (2,2);
--#
-- source: suite/innodb/t/innodb-index.test:836
alter table t1 drop column f1;
--#
-- source: suite/innodb/t/innodb-index.test:844
alter table t1 drop primary key, lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:854
create table t1(o1 int, o2 int, o3 int not null, primary key(o1,o2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:855
insert into t1 values(1,1,2),(1,2,1);
--#
-- source: suite/innodb/t/innodb-index.test:856
alter table t1 drop primary key, add primary key(o1,o3), drop o2, lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:862
alter table t1 drop o1, drop o2, add primary key(o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:868
alter table t1 drop primary key, add primary key(o1,o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:874
alter table t1 drop primary key, add primary key(o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:880
alter table t1 add column n1 int not null, drop primary key, add primary key(n1,o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:885
insert into t1 values(1,1,2),(2,2,1);
--#
-- source: suite/innodb/t/innodb-index.test:886
alter table t1 add column n1 int not null, drop primary key, add primary key(o3,n1), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:891
insert into t1 values(1,2,2),(2,1,1);
--#
-- source: suite/innodb/t/innodb-index.test:892
alter table t1 drop primary key, add primary key(o2, o1), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:898
alter table t1 drop primary key, add primary key(o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:904
alter table t1 drop primary key, add primary key(o2,o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:908
create table t1(o1 int, o2 int, o3 int not null, primary key(o2,o1)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:909
insert into t1 values(1,1,2),(2,1,1);
--#
-- source: suite/innodb/t/innodb-index.test:916
alter table t1 drop primary key, add primary key(o1,o3,o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:922
alter table t1 drop primary key, add primary key(o3,o1,o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:926
create table t1(o1 int, o2 int, o3 int, primary key(o1,o2,o3)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:934
alter table t1 drop o1, lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:940
alter table t1 drop o2, lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:946
alter table t1 drop o1, drop o2, lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:951
create table t1(o1 varchar(10), o2 int, o3 int not null, primary key(o1(2), o2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:952
insert into t1 values('abd', 1, 1), ('abc', 2, 2);
--#
-- source: suite/innodb/t/innodb-index.test:953
alter table t1 drop primary key, add primary key(o1(3), o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:959
alter table t1 drop primary key, add primary key(o1, o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:965
alter table t1 drop primary key, add primary key(o1(3), o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:971
alter table t1 drop primary key, add primary key(o1, o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:975
create table t1(o1 varchar(10), o2 int, o3 int not null, primary key(o1(3), o2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:976
insert into t1 values('abc', 2, 1), ('abd', 1, 2);
--#
-- source: suite/innodb/t/innodb-index.test:977
alter table t1 drop primary key, add primary key(o1(2), o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:981
create table t1(o1 varchar(10), o2 int, o3 int not null, primary key(o1, o2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:988
insert into t1 values('abc', 2, 2), ('abd', 1, 1);
--#
-- source: suite/innodb/t/innodb-index.test:989
alter table t1 drop primary key, add primary key(o1(2), o3), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:999
create table t1(o1 int, o2 varchar(10), o3 int, primary key(o1,o2(2),o3)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:1000
insert into t1 values(1, 'abd', 1), (1, 'abc', 2);
--#
-- source: suite/innodb/t/innodb-index.test:1001
alter table t1 drop primary key, add primary key(o1,o2(3)), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:1007
alter table t1 drop primary key, add primary key(o1,o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:1011
create table t1(o1 varchar(10), o2 varchar(10), primary key(o1(3),o2(3))) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:1012
insert into t1 values('abc', 'acd'), ('abd', 'abd');
--#
-- source: suite/innodb/t/innodb-index.test:1013
alter table t1 drop primary key, add primary key(o1(2),o2(3)), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:1017
create table t1(o1 varchar(10), o2 varchar(10), primary key(o1,o2)) engine = innodb;
--#
-- source: suite/innodb/t/innodb-index.test:1019
alter table t1 drop primary key, add primary key(o1(2),o2), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:1024
insert into t1 values('abd', 'acd'), ('acd', 'abd');
--#
-- source: suite/innodb/t/innodb-index.test:1025
alter table t1 drop primary key, add primary key(o2(3),o1(3)), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:1031
alter table t1 drop primary key, add primary key(o2,o1), lock=none;
--#
-- source: suite/innodb/t/innodb-index.test:1034
CREATE TABLE t1(a INT NOT NULL, b INT, PRIMARY KEY (a ASC)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-index.test:1036
INSERT INTO t1 VALUES(5,5), (4,4), (3,4), (2,3);
--#
-- source: suite/innodb/t/innodb-index.test:1037
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY (a DESC);
--#
-- source: suite/innodb/t/innodb-index.test:1040
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY (a ASC);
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
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:20
SET @old_innodb_stats_auto_recalc = @@innodb_stats_auto_recalc;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:26
SET @old_transaction_isolation = @@transaction_isolation;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:29
SET @old_innodb_lock_wait_timeout = @@innodb_lock_wait_timeout;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:43
SET debug_sync = 'row_ins_sec_index_entry_dup_locks_created SIGNAL
con1_locks_done WAIT_FOR con1_go';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:45
SET debug_sync = 'ha_commit_trans_after_acquire_commit_lock SIGNAL
con1_insert_done WAIT_FOR con1_finish';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:51
REPLACE INTO t1 VALUES (1,2);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:56
INSERT INTO t1 values (1,2) ON DUPLICATE KEY UPDATE a=2;
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:67
SET debug_sync = 'now WAIT_FOR con1_locks_done';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:68
SET debug_sync = 'lock_wait_suspend_thread_enter SIGNAL con2_blocked
WAIT_FOR con2_go';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:70
SET debug_sync = 'ha_commit_trans_after_acquire_commit_lock SIGNAL
con2_insert_done WAIT_FOR con2_finish';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:72
SET debug_sync = 'ib_after_row_insert SIGNAL con2_insert_done';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:75
REPLACE INTO t1 VALUES (1,3);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:78
SET debug_sync = 'now WAIT_FOR con2_blocked';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:85
SET debug_sync = 'now SIGNAL con2_go WAIT_FOR con2_insert_done';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:86
SET debug_sync = 'now SIGNAL con1_go WAIT_FOR con1_insert_done';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:87
SET debug_sync = 'now SIGNAL con1_finish';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:88
SET debug_sync = 'now SIGNAL con2_finish';
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:132
CREATE TABLE t1(a INT, b INT, primary key(a));
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:133
INSERT INTO t1 VALUES(101, 20);
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:134
SET DEBUG_SYNC="before_lock_trx_release_locks SIGNAL s3 WAIT_FOR s5";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:139
SET DEBUG_SYNC="before_lock_rec_convert_impl_to_expl_for_trx SIGNAL s2 WAIT_FOR s4";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:140
SET DEBUG_SYNC="before_lock_wait_suspend SIGNAL s5 WAIT_FOR s7";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:144
SET DEBUG_SYNC="now WAIT_FOR s2";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:148
SET DEBUG_SYNC="now WAIT_FOR s3";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:149
SET DEBUG_SYNC="after_lock_clust_rec_read_check_and_lock SIGNAL s4 WAIT_FOR s6";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:154
SET DEBUG_SYNC="now SIGNAL s6";
--#
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:158
SET DEBUG_SYNC="now SIGNAL s7";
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
-- source: suite/innodb/t/innodb-lock-inherit-read_commited.test:276
SET debug_sync = 'now SIGNAL con1_go';
--#
-- source: suite/innodb/t/innodb-lock.test:8
select @@innodb_table_locks;
--#
-- source: suite/innodb/t/innodb-lock.test:25
set @@innodb_table_locks=1;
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
-- source: suite/innodb/t/innodb-lock.test:69
set @@innodb_table_locks=0;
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
-- source: suite/innodb/t/innodb-lock.test:193
LOCK TABLES t1 WRITE,t1 AS t0 READ,t1 AS t2 READ;
--#
-- source: suite/innodb/t/innodb-lock.test:196
LOCK TABLES t1 READ,t1 AS t0 WRITE,t1 AS t2 READ;
--#
-- source: suite/innodb/t/innodb-lock.test:199
LOCK TABLES t1 READ,t1 AS t0 READ,t1 AS t2 READ;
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
-- source: suite/innodb/t/innodb-new-fk.test:23
SET DEBUG_SYNC = 'innodb_inplace_alter_table_enter SIGNAL start_create WAIT_FOR go_ahead';
--#
-- source: suite/innodb/t/innodb-new-fk.test:30
SET DEBUG_SYNC = 'now WAIT_FOR start_create';
--#
-- source: suite/innodb/t/innodb-new-fk.test:31
INSERT INTO parent VALUES(4, 2);
--#
-- source: suite/innodb/t/innodb-new-fk.test:37
SET DEBUG_SYNC = 'now SIGNAL conn_add_fk';
--#
-- source: suite/innodb/t/innodb-new-fk.test:40
SET DEBUG_SYNC = 'now WAIT_FOR conn_add_fk';
--#
-- source: suite/innodb/t/innodb-new-fk.test:42
ALTER TABLE child ADD CONSTRAINT cfx FOREIGN KEY (b) REFERENCES parent(b);
--#
-- source: suite/innodb/t/innodb-new-fk.test:61
CREATE INDEX idx on parent(b);
--#
-- source: suite/innodb/t/innodb-new-fk.test:64
INSERT INTO child VALUES (10, 3);
--#
-- source: suite/innodb/t/innodb-new-fk.test:66
SET DEBUG_SYNC = "innodb_ddl_log_before_enter SIGNAL start_create WAIT_FOR go_ahead";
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
-- source: suite/innodb/t/innodb-read-view.test:67
SET DEBUG_SYNC='row_search_for_mysql_before_return WAIT_FOR waiting1';
--#
-- source: suite/innodb/t/innodb-read-view.test:143
SET DEBUG_SYNC='row_select_wait WAIT_FOR waiting1';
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
-- source: suite/innodb/t/innodb-read-view.test:189
SET DEBUG_SYNC = 'after_trx_committed_in_memory SIGNAL s1 WAIT_FOR s2';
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
-- source: suite/innodb/t/innodb-replace-debug.test:10
set debug = '+d,row_ins_sec_index_entry_timeout';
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
-- source: suite/innodb/t/innodb-semi-consistent.test:98
show status like "created_tmp_tables";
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
-- source: suite/innodb/t/innodb-status-output.test:6
SHOW VARIABLES LIKE 'innodb_status_output%';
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
-- source: suite/innodb/t/innodb-table-online.test:40
ALTER TABLE t1 ROW_FORMAT=REDUNDANT;
--#
-- source: suite/innodb/t/innodb-table-online.test:53
ALTER TABLE t1 ROW_FORMAT=REDUNDANT, ALGORITHM=INPLACE, LOCK=NONE;
--#
-- source: suite/innodb/t/innodb-table-online.test:72
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL scanned WAIT_FOR insert_done';
--#
-- source: suite/innodb/t/innodb-table-online.test:76
ALTER TABLE t1 DROP PRIMARY KEY, ADD UNIQUE INDEX(c2);
--#
-- source: suite/innodb/t/innodb-table-online.test:93
ALTER TABLE t1 DROP PRIMARY KEY, ADD UNIQUE INDEX(c2), ROW_FORMAT=COMPACT,
LOCK = SHARED, ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-table-online.test:104
ALTER TABLE t1 DROP INDEX c2, ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-table-online.test:108
ALTER TABLE t1 DROP INDEX c2, ADD PRIMARY KEY(c1);
--#
-- source: suite/innodb/t/innodb-table-online.test:117
INSERT INTO t1 VALUES(4,7,2);
--#
-- source: suite/innodb/t/innodb-table-online.test:118
SET DEBUG_SYNC = 'now SIGNAL insert_done';
--#
-- source: suite/innodb/t/innodb-table-online.test:137
ALTER TABLE t1 DROP PRIMARY KEY, ADD UNIQUE INDEX(c2), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-table-online.test:138
ALTER TABLE t1 DROP INDEX c2, ADD PRIMARY KEY(c1), ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-table-online.test:147
DROP INDEX c2_2 ON t1;
--#
-- source: suite/innodb/t/innodb-table-online.test:158
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL rebuilt WAIT_FOR kill_done';
--#
-- source: suite/innodb/t/innodb-table-online.test:164
SET DEBUG_SYNC = 'now WAIT_FOR rebuilt';
--#
-- source: suite/innodb/t/innodb-table-online.test:195
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL rebuilt2 WAIT_FOR dml2_done';
--#
-- source: suite/innodb/t/innodb-table-online.test:199
ALTER TABLE t1 ROW_FORMAT=COMPACT, ALGORITHM = INPLACE;
--#
-- source: suite/innodb/t/innodb-table-online.test:209
SET DEBUG_SYNC = 'now WAIT_FOR rebuilt2';
--#
-- source: suite/innodb/t/innodb-table-online.test:243
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL rebuilt3 WAIT_FOR dml3_done';
--#
-- source: suite/innodb/t/innodb-table-online.test:245
ALTER TABLE t1 ADD PRIMARY KEY(c22f), CHANGE c2 c22f INT;
--#
-- source: suite/innodb/t/innodb-table-online.test:248
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY(c22f), CHANGE c2 c22f INT;
--#
-- source: suite/innodb/t/innodb-table-online.test:250
ALTER TABLE t1 DROP PRIMARY KEY, ADD PRIMARY KEY(c1,c22f,c4(5)),
CHANGE c2 c22f INT, CHANGE c3 c3 TEXT NULL, CHANGE c1 c1 INT AFTER c22f,
ADD COLUMN c4 VARCHAR(6) DEFAULT 'Online';
--#
-- source: suite/innodb/t/innodb-table-online.test:256
SET DEBUG_SYNC = 'now WAIT_FOR rebuilt3';
--#
-- source: suite/innodb/t/innodb-table-online.test:260
INSERT INTO t1 SELECT 320 + c1, c2, c3 FROM t1 WHERE c1 > 240;
--#
-- source: suite/innodb/t/innodb-table-online.test:292
ALTER TABLE t1 MODIFY c3 TEXT NOT NULL;
--#
-- source: suite/innodb/t/innodb-table-online.test:293
UPDATE t1 SET c3=CONCAT(c1,REPEAT('foo',c1)) WHERE c3 IS NULL;
--#
-- source: suite/innodb/t/innodb-table-online.test:295
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL c3p5_created0 WAIT_FOR ins_done0';
--#
-- source: suite/innodb/t/innodb-table-online.test:298
ALTER TABLE t1 MODIFY c3 TEXT NOT NULL, DROP COLUMN c22f,
ADD COLUMN c5 CHAR(5) DEFAULT 'tired' FIRST;
--#
-- source: suite/innodb/t/innodb-table-online.test:304
SET DEBUG_SYNC = 'now WAIT_FOR c3p5_created0';
--#
-- source: suite/innodb/t/innodb-table-online.test:306
INSERT INTO t1 VALUES(347,33101,'Pikku kakkosen posti','YLETV2');
--#
-- source: suite/innodb/t/innodb-table-online.test:307
INSERT INTO t1 VALUES(33101,347,NULL,'');
--#
-- source: suite/innodb/t/innodb-table-online.test:308
SET DEBUG_SYNC = 'now SIGNAL ins_done0';
--#
-- source: suite/innodb/t/innodb-table-online.test:322
SET DEBUG_SYNC = 'row_log_table_apply1_before SIGNAL c3p5_created WAIT_FOR ins_done';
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
-- source: suite/innodb/t/innodb-table-online.test:369
SET DEBUG='+d,innodb_trx_duplicates';
--#
-- source: suite/innodb/t/innodb-table-online.test:370
SET DEBUG_SYNC='row_log_table_apply1_before SIGNAL t1_ddl WAIT_FOR t1_dml';
--#
-- source: suite/innodb/t/innodb-table-online.test:377
SET DEBUG_SYNC='now WAIT_FOR t1_ddl';
--#
-- source: suite/innodb/t/innodb-table-online.test:378
INSERT INTO t1 VALUES(0, NULL), (0, NULL);
--#
-- source: suite/innodb/t/innodb-table-online.test:379
SET DEBUG_SYNC='now SIGNAL t1_dml';
--#
-- source: suite/innodb/t/innodb-timeout.test:9
select @@innodb_lock_wait_timeout;
--#
-- source: suite/innodb/t/innodb-timeout.test:10
set innodb_lock_wait_timeout=1;
--#
-- source: suite/innodb/t/innodb-timeout.test:18
set innodb_lock_wait_timeout=10;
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
-- source: suite/innodb/t/innodb-timeout.test:81
set innodb_lock_wait_timeout=3;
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
-- source: suite/innodb/t/innodb-truncate.test:28
SET @old_foreign_key_checks = @@SESSION.foreign_key_checks;
--#
-- source: suite/innodb/t/innodb-truncate.test:31
CREATE TABLE t3 (pk INT PRIMARY KEY, fk INT,
                 FOREIGN KEY (fk) REFERENCES t1 (pk)) ENGINE=INNODB;
--#
-- source: suite/innodb/t/innodb-truncate.test:33
SET @@SESSION.foreign_key_checks = 0;
--#
-- source: suite/innodb/t/innodb-truncate.test:37
SET @@SESSION.foreign_key_checks = 1;
--#
-- source: suite/innodb/t/innodb-truncate.test:50
SET @@SESSION.foreign_key_checks = @old_foreign_key_checks;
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
-- source: suite/innodb/t/innodb-truncate.test:76
ALTER TABLE t1 ADD INDEX(c2),ADD UNIQUE (c2);
--#
-- source: suite/innodb/t/innodb-truncate.test:82
CREATE  TABLE t1(c1 DOUBLE(1,0)ZEROFILL,c2 BLOB,c3 YEAR)
ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb-truncate.test:88
alter table t1 partition by key (c2) partitions 2;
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
-- source: suite/innodb/t/innodb.test:34
call mtr.add_suppression("Cannot create the table .* because the record size will exceed the maximum allowed size for a record.");
--#
-- source: suite/innodb/t/innodb.test:35
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* in ALTER TABLE `test`.`t1`");
--#
-- source: suite/innodb/t/innodb.test:36
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* in RENAME TABLE table `test`.`t1`");
--#
-- source: suite/innodb/t/innodb.test:37
call mtr.add_suppression("Cannot delete/update rows with cascading foreign key constraints that exceed max depth of 15. Please drop excessive foreign constraints and try again");
--#
-- source: suite/innodb/t/innodb.test:40
SET @innodb_thread_sleep_delay_orig = @@innodb_thread_sleep_delay;
--#
-- source: suite/innodb/t/innodb.test:42
SET @innodb_thread_concurrency_orig = @@innodb_thread_concurrency;
--#
-- source: suite/innodb/t/innodb.test:45
SET @innodb_rows_deleted_orig = (SELECT sum(variable_value) FROM performance_schema.global_status WHERE LOWER(variable_name) like 'innodb%_rows_deleted');
--#
-- source: suite/innodb/t/innodb.test:46
SET @innodb_rows_inserted_orig = (SELECT sum(variable_value) FROM performance_schema.global_status WHERE LOWER(variable_name) like 'innodb%_rows_inserted');
--#
-- source: suite/innodb/t/innodb.test:47
SET @innodb_rows_updated_orig = (SELECT sum(variable_value) FROM performance_schema.global_status WHERE LOWER(variable_name) like 'innodb%_rows_updated');
--#
-- source: suite/innodb/t/innodb.test:48
SET @innodb_row_lock_waits_orig = (SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_waits');
--#
-- source: suite/innodb/t/innodb.test:49
SET @innodb_row_lock_current_waits_orig = (SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_current_waits');
--#
-- source: suite/innodb/t/innodb.test:50
SET @innodb_row_lock_time_orig = (SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_time');
--#
-- source: suite/innodb/t/innodb.test:51
SET @innodb_row_lock_time_max_orig = (SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_time_max');
--#
-- source: suite/innodb/t/innodb.test:52
SET @innodb_row_lock_time_avg_orig = (SELECT variable_value FROM performance_schema.global_status WHERE LOWER(variable_name) = 'innodb_row_lock_time_avg');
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
-- source: suite/innodb/t/innodb.test:480
alter table t1 drop index sca_pic, add index sca_pic (cat_code, sca_pic);
--#
-- source: suite/innodb/t/innodb.test:481
select count(*) from t1 where sca_code='PD' and sca_pic is null;
--#
-- source: suite/innodb/t/innodb.test:482
select count(*) from t1 where cat_code='E';
--#
-- source: suite/innodb/t/innodb.test:484
alter table t1 drop index sca_pic, add index (sca_pic, cat_code);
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
-- source: suite/innodb/t/innodb.test:495
set @a:=now();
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
-- source: suite/innodb/t/innodb.test:613
set insert_id=5;
--#
-- source: suite/innodb/t/innodb.test:614
replace into t1 (value,name,uid) values ('other value','two',102);
--#
-- source: suite/innodb/t/innodb.test:615
delete from t1 where uid=102;
--#
-- source: suite/innodb/t/innodb.test:618
set insert_id=6;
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
-- source: suite/innodb/t/innodb.test:639
show tables from mysqltest;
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
-- source: suite/innodb/t/innodb.test:785
SET binlog_format='MIXED';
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
-- source: suite/innodb/t/innodb.test:819
create trigger trg_del_t2 after  delete on t2 for each row
       insert into t1 values (1);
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
-- source: suite/innodb/t/innodb.test:1189
checksum table t1, t2, t3, t4 quick;
--#
-- source: suite/innodb/t/innodb.test:1190
checksum table t1, t2, t3, t4;
--#
-- source: suite/innodb/t/innodb.test:1191
checksum table t1, t2, t3, t4 extended;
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
-- source: suite/innodb/t/innodb.test:1255
alter table t2 add index id_test (id), add index id_test2 (id,id2);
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
-- source: suite/innodb/t/innodb.test:1420
set default_storage_engine=INNODB;
--#
-- source: suite/innodb/t/innodb.test:1422
set session old_alter_table=1;
--#
-- source: suite/innodb/t/innodb.test:1424
set session old_alter_table=0;
--#
-- source: suite/innodb/t/innodb.test:1433
SET sql_mode = 'NO_ENGINE_SUBSTITUTION,STRICT_TRANS_TABLES';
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
-- source: suite/innodb/t/innodb.test:1673
set foreign_key_checks=0;
--#
-- source: suite/innodb/t/innodb.test:1674
create table t2 (a int primary key, b int, foreign key (b) references t1(a)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1676
create table t1(a char(10) primary key, b varchar(20)) engine = innodb;
--#
-- source: suite/innodb/t/innodb.test:1677
set foreign_key_checks=1;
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
-- source: suite/innodb/t/innodb.test:1696
alter table t1 modify column a int;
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
-- source: suite/innodb/t/innodb.test:1745
truncate t3;
--#
-- source: suite/innodb/t/innodb.test:1746
truncate t2;
--#
-- source: suite/innodb/t/innodb.test:1747
truncate t4;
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
-- source: suite/innodb/t/innodb.test:1840
ALTER TABLE t2 ADD FOREIGN KEY (a) REFERENCES t1(a);
--#
-- source: suite/innodb/t/innodb.test:1842
ALTER TABLE t2 ADD CONSTRAINT t2_ibfk_0 FOREIGN KEY (a) REFERENCES t1(a);
--#
-- source: suite/innodb/t/innodb.test:1843
ALTER TABLE t2 DROP FOREIGN KEY t2_ibfk_0;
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
-- source: suite/innodb/t/innodb.test:1989
alter table t1 add constraint c2_fk foreign key (c2)
  references t2(c1) on delete cascade;
--#
-- source: suite/innodb/t/innodb.test:1993
alter table t1 drop foreign key c2_fk;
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
-- source: suite/innodb/t/innodb.test:2037
set autocommit = 0;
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
-- source: suite/innodb/t/innodb.test:2330
ALTER TABLE t2 ADD FOREIGN KEY (f) REFERENCES t1 (f) ON
DELETE CASCADE ON UPDATE CASCADE;
--#
-- source: suite/innodb/t/innodb.test:2341
CREATE TABLE t1 (a INT, INDEX(a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2342
CREATE TABLE t2 (a INT, INDEX(a)) ENGINE=InnoDB;
--#
-- source: suite/innodb/t/innodb.test:2345
ALTER TABLE t2 ADD FOREIGN KEY (a) REFERENCES t1 (a) ON DELETE SET NULL;
--#
-- source: suite/innodb/t/innodb.test:2348
ALTER TABLE t2 MODIFY a INT NOT NULL;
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
-- source: suite/innodb/t/innodb.test:2380
ALTER TABLE t1 ADD CONSTRAINT t1_t2 FOREIGN KEY (id) REFERENCES t2(id);
--#
-- source: suite/innodb/t/innodb.test:2388
SET innodb_strict_mode=ON;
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
-- source: suite/innodb/t/innodb.test:2461
ALTER TABLE t2 ADD CONSTRAINT t1_t2_1 FOREIGN KEY(c1) REFERENCES t1(c1);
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
-- source: suite/innodb/t/innodb.test:2500
SHOW SESSION STATUS LIKE 'Handler_update%';
--#
-- source: suite/innodb/t/innodb.test:2501
SHOW SESSION STATUS LIKE 'Handler_delete%';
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
-- source: suite/innodb/t/innodb.test:2534
show status like "handler_read_key";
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
-- source: suite/innodb/t/innodb_autoextend_dml_1.test:140
SET DEBUG="+d, fsp_crash_before_space_extend";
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
-- source: suite/innodb/t/innodb_autoextend_import_export.test:10
call mtr.add_suppression("\\[Warning] .*MY-\\d+.* Cannot calculate statistics for table");
--#
-- source: suite/innodb/t/innodb_autoextend_import_export.test:20
CREATE DATABASE db_source;
--#
-- source: suite/innodb/t/innodb_autoextend_import_export.test:21
USE db_source;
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
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:28
SHOW CREATE TABLE mytable;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:30
ALTER TABLE mytable AUTOEXTEND_SIZE 0;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:50
CREATE TABLE mytable(c1 INT) AUTOEXTEND_SIZE=0;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:59
CREATE TABLE mytable (c1 INT) AUTOEXTEND_SIZE 4194304;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:63
ALTER TABLE mytable AUTOEXTEND_SIZE 8388608;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:75
CREATE TABLE mytable_copy LIKE mytable;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:76
SHOW CREATE TABLE mytable_copy;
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
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:143
ALTER TABLE mytable DROP COLUMN c3, AUTOEXTEND_SIZE=0;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:156
ALTER TABLE t1 ADD INDEX idx (c2), ALGORITHM=copy;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:178
SHOW CREATE TABLE tpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:180
ALTER TABLE tpart ADD PARTITION (PARTITION p2 VALUES LESS THAN (200));
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:184
ALTER TABLE tpart DROP PARTITION p1;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:237
CREATE TABLE tpart_copy LIKE tpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:238
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tpart_copy%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:241
SHOW CREATE TABLE tpart_copy;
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
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:285
SHOW CREATE TABLE tcopy_part;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:288
ALTER TABLE tcopy_part REMOVE PARTITIONING;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:290
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tcopy_part%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:294
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 'tpart' ORDER BY PARTITION_NAME;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:295
ALTER TABLE tpart EXCHANGE PARTITION p3 WITH TABLE tcopy_part;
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
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:324
SHOW CREATE TABLE tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:326
ALTER TABLE tsubpart DROP PARTITION p3;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:330
DROP TABLE tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:371
CREATE TABLE tsubpart_copy LIKE tsubpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:372
SHOW CREATE TABLE tsubpart_copy;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:374
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tsubpart_copy%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:377
DROP TABLE tsubpart_copy;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:384
ALTER TABLE tsubpart AUTOEXTEND_SIZE 0;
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
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:413
SHOW CREATE TABLE tcopy_subpart;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:416
ALTER TABLE tcopy_subpart REMOVE PARTITIONING;
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:418
SELECT NAME, FILE_SIZE, AUTOEXTEND_SIZE FROM information_schema.innodb_tablespaces
    WHERE NAME LIKE '%tcopy_subpart%';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:422
SELECT PARTITION_NAME, TABLE_ROWS FROM INFORMATION_SCHEMA.PARTITIONS WHERE TABLE_NAME = 'tsubpart';
--#
-- source: suite/innodb/t/innodb_autoextend_table_ddl.test:423
ALTER TABLE tsubpart EXCHANGE PARTITION p3sp0 WITH TABLE tcopy_subpart;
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
-- source: suite/innodb/t/innodb_autoextend_tbsp_ddl.test:9
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* InnoDB: Size of tablespace myspace is more than the maximum size allowed.");
--#
-- source: suite/innodb/t/innodb_autoextend_tbsp_ddl.test:10
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* The table 'tsp' is full");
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
-- source: suite/innodb/t/innodb_buffer_pool_chunk_size_rounding.test:14
SHOW VARIABLES
WHERE Variable_name IN
("innodb_buffer_pool_chunk_size","innodb_buffer_pool_instances","innodb_buffer_pool_size");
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
-- source: suite/innodb/t/innodb_buffer_pool_load.test:97
call mtr.add_suppression("Error parsing");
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
-- source: suite/innodb/t/innodb_buffer_pool_load.test:227
DROP DATABASE test;
--#
-- source: suite/innodb/t/innodb_buffer_pool_load_now.test:103
select count(*) from ib_bp_test where a = 1;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:10
SELECT SUBSTR(variable_value, 1, 34) = 'Completed resizing buffer pool at '
  FROM performance_schema.global_status
  WHERE LOWER(variable_name) = 'innodb_buffer_pool_resize_status';
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:15
set @old_innodb_buffer_pool_size = @@innodb_buffer_pool_size;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize.test:16
set @old_innodb_adaptive_hash_index = @@innodb_adaptive_hash_index;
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
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:11
set @old_innodb_file_per_table = @@innodb_file_per_table;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:12
set @old_innodb_thread_concurrency = @@innodb_thread_concurrency;
--#
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:13
set @old_innodb_thread_sleep_delay = @@innodb_thread_sleep_delay;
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
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:48
create database test2;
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
-- source: suite/innodb/t/innodb_buffer_pool_resize_debug.test:151
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* buffer pool 0 : failed to allocate new memory.");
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
-- source: suite/innodb/t/innodb_bug-13628249.test:7
call mtr.add_suppression(' Failed to find tablespace for table `mysql`\..* in the cache');
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:8
call mtr.add_suppression(' Failed to find tablespace for table `test`\.`t1` in the cache');
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:9
call mtr.add_suppression(' Allocated tablespace [0-9]+, old maximum was [0-9]+');
--#
-- source: suite/innodb/t/innodb_bug-13628249.test:13
call mtr.add_suppression("Unable to use user mysql.session account when connecting the server for internal plugin requests");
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
-- source: suite/innodb/t/innodb_bug115136.test:1
set @ori_parallel_read_threads = @@innodb_parallel_read_threads;
--#
-- source: suite/innodb/t/innodb_bug115136.test:2
set @ori_ddl_threads = @@innodb_ddl_threads;
--#
-- source: suite/innodb/t/innodb_bug115136.test:3
set @ori_ddl_buffer_size = @@innodb_ddl_buffer_size;
--#
-- source: suite/innodb/t/innodb_bug115136.test:5
create table a(a int, b int, primary key(a));
--#
-- source: suite/innodb/t/innodb_bug115136.test:6
set innodb_parallel_read_threads = 16;
--#
-- source: suite/innodb/t/innodb_bug115136.test:7
set innodb_ddl_threads = 16;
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
-- source: suite/innodb/t/innodb_bug11754376.test:11
SET SESSION DEBUG='+d,test_normalize_table_name';
--#
-- source: suite/innodb/t/innodb_bug11754376.test:13
DROP TABLE bug11754376;
--#
-- source: suite/innodb/t/innodb_bug11754376.test:15
SET SESSION DEBUG='-d,test_normalize_table_name';
--#
-- source: suite/innodb/t/innodb_bug11766634.test:18
show variables like 'innodb_file_per_table';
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
-- source: suite/innodb/t/innodb_bug11933790.test:9
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot save table statistics for table `test`\.`bug11933790`: Lock wait timeout");
--#
-- source: suite/innodb/t/innodb_bug11933790.test:12
CREATE TABLE bug11933790 (c INT) ENGINE=INNODB STATS_PERSISTENT=1;
--#
-- source: suite/innodb/t/innodb_bug11933790.test:15
ANALYZE TABLE bug11933790;
--#
-- source: suite/innodb/t/innodb_bug11933790.test:20
SELECT * FROM mysql.innodb_table_stats FOR UPDATE;
--#
-- source: suite/innodb/t/innodb_bug11933790.test:38
DROP TABLE bug11933790;
--#
-- source: suite/innodb/t/innodb_bug12400341.test:13
call mtr.add_suppression("\\[ERROR\\] .*MY-\\d+.* Cannot find a free slot for an undo log");
--#
-- source: suite/innodb/t/innodb_bug12400341.test:15
set @old_innodb_trx_rseg_n_slots_debug = @@innodb_trx_rseg_n_slots_debug;
--#
-- source: suite/innodb/t/innodb_bug12400341.test:19
set @old_innodb_rollback_segments = @@innodb_rollback_segments;
--#
-- source: suite/innodb/t/innodb_bug12400341.test:22
show variables like "max_connections";
--#
-- source: suite/innodb/t/innodb_bug12400341.test:23
show variables like "innodb_thread_concurrency";
--#
-- source: suite/innodb/t/innodb_bug12400341.test:24
show variables like "innodb_file_per_table";
--#
-- source: suite/innodb/t/innodb_bug12400341.test:25
show variables like "innodb_rollback_segments";
--#
-- source: suite/innodb/t/innodb_bug12400341.test:26
show variables like "innodb_trx_rseg_n_slots_debug";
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
-- source: suite/innodb/t/innodb_bug12429573.test:10
ANALYZE TABLE bug12429573;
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
-- source: suite/innodb/t/innodb_bug12661768.test:7
SET SESSION foreign_key_checks=0;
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
-- source: suite/innodb/t/innodb_bug12661768.test:46
SET SESSION foreign_key_checks=1;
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
-- source: suite/innodb/t/innodb_bug14006907.test:21
SET DEBUG_SYNC = 'innodb_after_inplace_alter_table SIGNAL drop WAIT_FOR fk';
--#
-- source: suite/innodb/t/innodb_bug14006907.test:31
SET DEBUG_SYNC = 'now WAIT_FOR drop';
--#
-- source: suite/innodb/t/innodb_bug14006907.test:45
SELECT COUNT(*) = 1 FROM information_schema.processlist
  WHERE state = "Waiting for table metadata lock" AND
        info LIKE "CREATE TABLE t2 %";
--#
-- source: suite/innodb/t/innodb_bug14006907.test:50
SET DEBUG_SYNC = 'now SIGNAL fk';
--#
-- source: suite/innodb/t/innodb_bug14007109.test:9
CREATE TABLE bug14007109 (
	a VARCHAR(512), PRIMARY KEY (a)
) ENGINE=INNODB STATS_PERSISTENT=1 charset latin1;
--#
-- source: suite/innodb/t/innodb_bug14007109.test:36
ANALYZE TABLE bug14007109;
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
-- source: suite/innodb/t/innodb_bug14007649.test:17
start transaction with consistent snapshot;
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
-- source: suite/innodb/t/innodb_bug14007649.test:38
SET SESSION debug="+d,bug14007649";
--#
-- source: suite/innodb/t/innodb_bug14007649.test:39
update t1 set f2 = 6 where f1 = 1 and f2 is null;
--#
-- source: suite/innodb/t/innodb_bug14147491.test:14
CALL mtr.add_suppression("\\[ERROR\\] .* Unable to read page \\[page id: space=.*, page number=.*\\] into the buffer pool after 100 attempts");
--#
-- source: suite/innodb/t/innodb_bug14147491.test:15
CALL mtr.add_suppression("\\[ERROR\\] .* Database page corruption on disk or a failed");
--#
-- source: suite/innodb/t/innodb_bug14147491.test:17
call mtr.add_suppression("\\[ERROR\\] .* Assertion failure: buf0buf\.cc:[0-9]+:ib::fatal triggered");
--#
-- source: suite/innodb/t/innodb_bug14147491.test:73
SET DEBUG = '+d,innodb_page_corruption_retries';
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
-- source: suite/innodb/t/innodb_bug14169459.test:27
SHOW CREATE TABLE t14169459_1;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:28
SHOW CREATE TABLE t14169459_2;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:36
FLUSH TABLES t14169459_2 FOR EXPORT;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:41
ALTER TABLE t14169459_2 DISCARD TABLESPACE;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:52
DROP TABLE t14169459_1;
--#
-- source: suite/innodb/t/innodb_bug14169459.test:53
DROP TABLE t14169459_2;
--#
-- source: suite/innodb/t/innodb_bug14676111.test:6
set @old_innodb_limit_optimistic_insert_debug = @@innodb_limit_optimistic_insert_debug;
--#
-- source: suite/innodb/t/innodb_bug14676111.test:7
set @old_innodb_stats_persistent = @@innodb_stats_persistent;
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
-- source: suite/innodb/t/innodb_bug19164038.test:39
SET SESSION debug="+d,ddl_instrument_log_check_flush";
--#
-- source: suite/innodb/t/innodb_bug19164038.test:41
SET SESSION debug="-d,ddl_instrument_log_check_flush";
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
-- source: suite/innodb/t/innodb_bug21704.test:29
ALTER TABLE t1 CHANGE a e INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:33
ALTER TABLE t1 CHANGE b c INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:39
ALTER TABLE t2 CHANGE a z INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:43
ALTER TABLE t2 CHANGE b c INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:49
ALTER TABLE t3 CHANGE a f INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:51
ALTER TABLE t3 CHANGE b g INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:55
ALTER TABLE t3 CHANGE c d INT;
--#
-- source: suite/innodb/t/innodb_bug21704.test:67
SELECT f.FOR_NAME, f.REF_NAME, f.N_COLS, f.TYPE, c.FOR_COL_NAME, c.REF_COL_NAME, c.POS
FROM INFORMATION_SCHEMA.INNODB_FOREIGN_COLS c
INNER JOIN INFORMATION_SCHEMA.INNODB_FOREIGN f
ON c.ID=f.ID
WHERE FOR_NAME LIKE 'test/t%';
--#
-- source: suite/innodb/t/innodb_bug26818787.test:14
SET DEBUG_SYNC='reset';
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
-- source: suite/innodb/t/innodb_bug26818787.test:40
SET DEBUG_SYNC='before_row_ins_upd_pessimistic SIGNAL s1 WAIT_FOR s2 TIMEOUT 10';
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
-- source: suite/innodb/t/innodb_bug29692250.test:12
CALL mtr.add_suppression("\\[ERROR\\] .* Assertion failure: buf0buf\.cc:[0-9]+:ib::fatal triggered");
--#
-- source: suite/innodb/t/innodb_bug29692250.test:13
CALL mtr.add_suppression("\\[ERROR\\] .* Trying to do I/O to a tablespace which exists without an \.ibd data file");
--#
-- source: suite/innodb/t/innodb_bug29692250.test:14
CALL mtr.add_suppression("\\[ERROR\\] .* trying to read page \\[page id: space=.*, page number=.*\\] in nonexisting or being-dropped tablespace");
--#
-- source: suite/innodb/t/innodb_bug29692250.test:29
SET DEBUG='+d,ib_create_table_fail_disk_full';
--#
-- source: suite/innodb/t/innodb_bug30113362.test:11
SET @old_innodb_adaptive_hash_index = @@innodb_adaptive_hash_index;
--#
-- source: suite/innodb/t/innodb_bug30113362.test:12
SET @old_innodb_stats_persistent = @@innodb_stats_persistent;
--#
-- source: suite/innodb/t/innodb_bug30113362.test:13
SET @old_innodb_flush_log_at_trx_commit = @@innodb_flush_log_at_trx_commit;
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
-- source: suite/innodb/t/innodb_bug30113362.test:40
DROP PROCEDURE IF EXISTS data_load_t1;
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
-- source: suite/innodb/t/innodb_bug30423.test:28
LOCK TABLES bug30243_1 WRITE;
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
-- source: suite/innodb/t/innodb_bug30423.test:108
analyze table bug30243_1;
--#
-- source: suite/innodb/t/innodb_bug30423.test:109
analyze table bug30243_2;
--#
-- source: suite/innodb/t/innodb_bug30423.test:110
analyze table bug30243_3;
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
-- source: suite/innodb/t/innodb_bug30423.test:199
analyze table table_bug30423;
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
-- source: suite/innodb/t/innodb_bug30594501.test:22
PREPARE s FROM 'SELECT * FROM `t1`';
--#
-- source: suite/innodb/t/innodb_bug30899683.test:11
SET SESSION innodb_strict_mode = OFF;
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
-- source: suite/innodb/t/innodb_bug31205266.test:32
set debug_sync='row_search_before_mtr_restart_for_extra_clust SIGNAL reached WAIT_FOR continue';
--#
-- source: suite/innodb/t/innodb_bug31205266.test:34
select * from t1 where ggid='test2';
--#
-- source: suite/innodb/t/innodb_bug31205266.test:37
set debug_sync='now WAIT_FOR reached';
--#
-- source: suite/innodb/t/innodb_bug31205266.test:40
update t1 set ggid='test0' where id=2;
--#
-- source: suite/innodb/t/innodb_bug31205266.test:41
insert into t1 (ggid,passwd) values ('test2','www');
--#
-- source: suite/innodb/t/innodb_bug31205266.test:43
set debug_sync='now SIGNAL continue';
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
-- source: suite/innodb/t/innodb_bug33405696.test:23
CREATE FUNCTION lock_page_no (engine_lock_id CHAR(100))
RETURNS CHAR(20) DETERMINISTIC
RETURN SUBSTRING_INDEX(SUBSTRING_INDEX(engine_lock_id, ':', 4), ':', -1);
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
-- source: suite/innodb/t/innodb_bug33405696.test:109
SET @@SESSION.innodb_lock_wait_timeout = 1;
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
-- source: suite/innodb/t/innodb_bug33405696.test:135
DROP FUNCTION lock_page_name;
--#
-- source: suite/innodb/t/innodb_bug33405696.test:136
DROP FUNCTION lock_page_no;
--#
-- source: suite/innodb/t/innodb_bug34053.test:14
CREATE USER 'shane'@'localhost' IDENTIFIED BY '12345';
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
-- source: suite/innodb/t/innodb_bug34053.test:53
DROP USER 'shane'@'localhost';
--#
-- source: suite/innodb/t/innodb_bug34300.test:7
call mtr.add_suppression("Warning: a long semaphore wait:");
--#
-- source: suite/innodb/t/innodb_bug34300.test:8
call mtr.add_suppression("The age of the last checkpoint is");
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
-- source: suite/innodb/t/innodb_bug34750489.test:7
show global variables like "innodb_sort_buffer_size";
--#
-- source: suite/innodb/t/innodb_bug34750489.test:14
CREATE TABLE t1(
  id INT,
  name VARCHAR(1000),
  g_col VARCHAR(20) GENERATED ALWAYS AS (concat(id, substr(`name`, 0, 10))) VIRTUAL,
  KEY idx_id_g_col(id, g_col));
--#
-- source: suite/innodb/t/innodb_bug34750489.test:30
SET debug_sync = 'alter_table_update_log signal send_concurrent WAIT_FOR concurrent_done';
--#
-- source: suite/innodb/t/innodb_bug34750489.test:35
SET debug_sync = 'now wait_for send_concurrent';
--#
-- source: suite/innodb/t/innodb_bug34750489.test:36
UPDATE t1 SET id = id + 1;
--#
-- source: suite/innodb/t/innodb_bug34750489.test:37
SET debug_sync = 'now signal concurrent_done';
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
-- source: suite/innodb/t/innodb_bug38231.test:36
TRUNCATE TABLE bug38231_1;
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
-- source: suite/innodb/t/innodb_bug39438.test:48
SHOW TABLE STATUS;
--#
-- source: suite/innodb/t/innodb_bug39438.test:50
DROP TABLE bug39438;
--#
-- source: suite/innodb/t/innodb_bug40360.test:6
SET TRANSACTION_ISOLATION='READ-COMMITTED';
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
-- source: suite/innodb/t/innodb_bug42419.test:13
SHOW VARIABLES LIKE 'innodb_lock_wait_timeout';
--#
-- source: suite/innodb/t/innodb_bug42419.test:23
CREATE TABLE t1 (a INT AUTO_INCREMENT PRIMARY KEY, b INT) ENGINE = InnoDB;
--#
-- source: suite/innodb/t/innodb_bug42419.test:29
CREATE TEMPORARY TABLE t1_tmp ( b INT );
