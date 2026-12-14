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
-- source: suite/jdv/t/jdv_quotes.test:9
INSERT INTO `p t1` VALUES (1, 2);
--#
-- source: suite/jdv/t/jdv_quotes.test:10
INSERT INTO `p t2` VALUES (1, 200);
--#
-- source: suite/jdv/t/jdv_quotes.test:12
INSERT INTO `p t1` VALUES (3, 4);
--#
-- source: suite/jdv/t/jdv_quotes.test:24
SELECT * FROM `p dv1`;
--#
-- source: suite/jdv/t/jdv_quotes.test:26
INSERT INTO `p dv1` VALUES (
' {
     "_id" : 3,
     "f 4" : 400,
     "ChildNode" : {
                      "f 1" : 3,
                      "f 2" : 4
                    }
  } ');
--#
-- source: suite/jdv/t/jdv_quotes.test:37
SELECT * FROM `p t1`;
--#
-- source: suite/jdv/t/jdv_quotes.test:38
SELECT * FROM `p t2`;
--#
-- source: suite/jdv/t/jdv_quotes.test:40
UPDATE `p dv1` SET data = '{
    "_id" : 3,
    "f 4" : 500,
    "_metadata": {"etag": "5473d3fc187e7164c79bf326c8aa3a0f"},
    "ChildNode" : {
                     "f 1" : 3,
                     "f 2" : 7
                   }}' WHERE JSON_EXTRACT(data, '$._id') = 3;
--#
-- source: suite/jdv/t/jdv_quotes.test:53
DROP VIEW `p dv1`;
--#
-- source: suite/jdv/t/jdv_quotes.test:54
DROP TABLE `p t2`;
--#
-- source: suite/jdv/t/jdv_quotes.test:55
DROP TABLE `p t1`;
--#
-- source: suite/jdv/t/jdv_racing_example.test:4
CREATE SCHEMA car_racing;
--#
-- source: suite/jdv/t/jdv_racing_example.test:6
USE car_racing;
--#
-- source: suite/jdv/t/jdv_racing_example.test:8
CREATE TABLE team (
    team_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    points INT NOT NULL
);
--#
-- source: suite/jdv/t/jdv_racing_example.test:14
CREATE TABLE driver (
    driver_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    points INT NOT NULL,
    team_id INT NULL,
    FOREIGN KEY (team_id) REFERENCES team(team_id)
);
--#
-- source: suite/jdv/t/jdv_racing_example.test:22
CREATE TABLE race (
    race_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    laps INT NOT NULL,
    race_date DATE
);
--#
-- source: suite/jdv/t/jdv_racing_example.test:29
CREATE TABLE driver_race_map (
    driver_race_map_id INT AUTO_INCREMENT PRIMARY KEY,
    race_id INT NOT NULL,
    driver_id INT NOT NULL,
    position INT NOT NULL,
    CONSTRAINT driver_race_map_uk UNIQUE (race_id, driver_id),
    FOREIGN KEY (race_id) REFERENCES race(race_id),
    FOREIGN KEY (driver_id) REFERENCES driver(driver_id)
);
--#
-- source: suite/jdv/t/jdv_racing_example.test:58
SHOW CREATE VIEW team_dv;
--#
-- source: suite/jdv/t/jdv_racing_example.test:95
SHOW CREATE VIEW driver_dv;
--#
-- source: suite/jdv/t/jdv_racing_example.test:125
SHOW CREATE VIEW race_dv;
--#
-- source: suite/jdv/t/jdv_racing_example.test:127
DROP VIEW team_dv;
--#
-- source: suite/jdv/t/jdv_racing_example.test:128
DROP VIEW driver_dv;
--#
-- source: suite/jdv/t/jdv_racing_example.test:129
DROP VIEW race_dv;
--#
-- source: suite/jdv/t/jdv_racing_example.test:131
DROP SCHEMA car_racing;
--#
-- source: suite/jdv/t/jdv_sp.test:10
CREATE TABLE t4 (f1 JSON);
--#
-- source: suite/jdv/t/jdv_sp.test:18
CREATE PROCEDURE p1()
BEGIN
  CREATE JSON DUALITY VIEW dv1 AS
        SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE)
                                   "_id" : f1,
                                   "f2"  : f2) FROM t1;
  CREATE OR REPLACE JSON DUALITY VIEW dv1 AS
         SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE)
                    "_id" : f11,
                    "f12" : f12,
                    "child" : (SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE)
                                                          "f1" : f1,
                                                          "f2" : f2
                                                         ) FROM t1 WHERE t1.f1 = t2.f11))
                    FROM t2;
   DROP VIEW dv1;
END;
$

DELIMITER ;$

CALL p1();
CALL p1();


--echo 
--echo 
--echo 

DROP TABLE t1;
DROP TABLE t2;
CREATE TABLE t1 (f1 INT, f2 INT);
CREATE TABLE t2 (f11 INT, f12 INT);

--error ER_JDV_INVALID_DEFINITION_TABLE_WITHOUT_PK_FOUND
CALL p1();

--error ER_JDV_INVALID_DEFINITION_TABLE_WITHOUT_PK_FOUND
CALL p1();

DROP TABLE t1;
DROP TABLE t2;
CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
CREATE TABLE t2 (f11 INT PRIMARY KEY, f12 INT);

CALL p1();
CALL p1();

DROP PROCEDURE p1;


--echo 
--echo 
--echo 
--echo 

CREATE OR REPLACE JSON DUALITY VIEW dv1 AS
       SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE)
                  "_id" : f11,
                  "f12" : f12,
                  "child" : (SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE)
                                                        "f1" : f1,
                                                        "f2" : f2
                                                       ) FROM t1 WHERE t1.f1 = t2.f11))
       FROM t2;

DELIMITER;
--#
-- source: suite/jdv/t/jdv_sp.test:85
CREATE PROCEDURE p1()
BEGIN
 INSERT INTO dv1 VALUES (' { "_id" : 1, "f12" : 1, "child" : {"f1" : 1, "f2" : 1}} ');
 SELECT * FROM dv1;
 UPDATE dv1 SET data = ' { "_id" : 1, "f12" : 2, "child" : { "f1" : 1, "f2" : 2} } ';
 SELECT * FROM dv1;
 DELETE FROM dv1 WHERE JSON_VALUE(data, '$._id') = 1;
END;
$

CREATE FUNCTION f1() RETURNS INT
BEGIN
 INSERT INTO dv1 VALUES (' { "_id" : 1, "f12" : 1, "child" : {"f1" : 1, "f2" : 1}} ');
 UPDATE dv1 SET data = ' { "_id" : 1, "f12" : 2, "child" : { "f1" : 1, "f2" : 2} } ';
 DELETE FROM dv1 WHERE JSON_VALUE(data, '$._id') = 1;
 RETURN 1;
END;
$

CREATE TRIGGER t3_trigger BEFORE INSERT ON t3
FOR EACH ROW
BEGIN
 INSERT INTO dv1 VALUES (' { "_id" : 1, "f12" : 1, "child" : {"f1" : 1, "f2" : 1}} ');
 UPDATE dv1 SET data = ' { "_id" : 1, "f12" : 2, "child" : { "f1" : 1, "f2" : 2} } ';
 INSERT INTO t4 SELECT * FROM dv1;
 DELETE FROM dv1 WHERE JSON_VALUE(data, '$._id') = 1;
END;
$
DELIMITER ;$

CALL p1();
CALL p1();

SELECT f1();
SELECT f1();

INSERT INTO t3 VALUES (1);
INSERT INTO t3 VALUES (1);
SELECT * FROM t4;
TRUNCATE TABLE t3;
TRUNCATE TABLE t4;


--echo 
--echo 
--echo 

RENAME TABLE t2 TO t2_copy;
RENAME TABLE t1 TO t1_copy;

--error ER_VIEW_INVALID
CALL p1();

--error ER_NO_SUCH_TABLE
SELECT f1();

--error ER_NO_SUCH_TABLE
INSERT INTO t3 VALUES (1);

RENAME TABLE t2_copy TO t2;
RENAME TABLE t1_copy TO t1;


--echo 
--echo 
--echo 

DROP TABLE t1, t2;

CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
CREATE TABLE t2 (f11 INT PRIMARY KEY, f12 INT);

CALL p1();
CALL p1();

SELECT f1();
SELECT f1();

INSERT INTO t3 VALUES (1);
INSERT INTO t3 VALUES (1);
SELECT * FROM t4;
TRUNCATE TABLE t3;
TRUNCATE TABLE t4;

DROP VIEW dv1;
DROP PROCEDURE p1;


--echo 
--echo 
--echo 
--echo 

DELIMITER;
--#
-- source: suite/jdv/t/jdv_sp.test:179
CREATE PROCEDURE p1()
BEGIN
  PREPARE create_dv_stmt FROM 'CREATE OR REPLACE JSON DUALITY VIEW dv1 AS SELECT
                               JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE, DELETE)
                                                "_id" : f11,
                                                "f12" : f12,
                                                "child" : (SELECT JSON_DUALITY_OBJECT(WITH (INSERT, UPDATE)
                                                                                      "f1" : f1,
                                                                                      "f2" : f2
                                                                                     ) FROM t1 WHERE t1.f1 = t2.f11))
                                                FROM t2';
  PREPARE drop_dv_stmt FROM 'DROP VIEW dv1';

  EXECUTE create_dv_stmt;
  EXECUTE drop_dv_stmt;
  EXECUTE create_dv_stmt;

  PREPARE insert_stmt FROM 'INSERT INTO dv1 VALUES (\' { "_id" : 1, "f12" : 1, "child" : {"f1" : 1, "f2" : 1}} \')';
  PREPARE update_stmt FROM 'UPDATE dv1 SET data = \' { "_id" : 1, "f12" : 2, "child" : { "f1" : 1, "f2" : 2} } \'';
  PREPARE delete_stmt FROM 'DELETE FROM dv1 WHERE JSON_VALUE(data, \'$._id\') = 1';

  EXECUTE insert_stmt;
  EXECUTE delete_stmt;
  EXECUTE insert_stmt;

  EXECUTE update_stmt;
  EXECUTE delete_stmt;
  EXECUTE insert_stmt;
  EXECUTE update_stmt;
  EXECUTE delete_stmt;

  EXECUTE drop_dv_stmt;

  DROP PREPARE create_dv_stmt;
  DROP PREPARE drop_dv_stmt;
  DROP PREPARE insert_stmt;
  DROP PREPARE update_stmt;
  DROP PREPARE delete_stmt;
END;
$
DELIMITER ;$

CALL p1();
CALL p1();

--echo 
DROP TABLE t1, t2;

CREATE TABLE t1 (f1 INT PRIMARY KEY, f2 INT);
CREATE TABLE t2 (f11 INT, f12 INT);
--error ER_JDV_INVALID_DEFINITION_TABLE_WITHOUT_PK_FOUND
CALL p1();
--error ER_JDV_INVALID_DEFINITION_TABLE_WITHOUT_PK_FOUND
CALL p1();

DROP TABLE t2;
CREATE TABLE t2 (f11 INT PRIMARY KEY, f12 INT);
CALL p1();
CALL p1();

DROP PROCEDURE p1;
DROP FUNCTION f1;
DROP TABLE t1, t2, t3, t4;
--#
-- source: suite/jdv/t/jdv_types.test:3
CREATE TABLE all_datatypes_table (
                    int_f             INT KEY,
                    bit_f             BIT(8),
                    tiny_f            TINYINT,
                    short_f           SMALLINT,
                    medium_f          MEDIUMINT,
                    longlong_f        BIGINT,
                    float_f           FLOAT,
                    double_f          DOUBLE,
                    timestamp_f       TIMESTAMP,
                    date_f            DATE,
                    time_f            TIME,
                    datetime_f        DATETIME,
                    year_f            YEAR,
                    binary_f          BINARY(250),
                    varbinary_f       VARBINARY(250),
                    blob_f            BLOB,
                    tinyblob_f        TINYBLOB,
                    mediumblob_f      MEDIUMBLOB,
                    longblob_f        LONGBLOB,
                    enum_f            ENUM('one', 'two', 'three'),
                    set_f             SET('one', 'two', 'three'),
                    decimal_f         DECIMAL(5,2),
                    numeric_f         NUMERIC(5,2),
                    str_f             CHAR(250),
                    varstr_f          VARCHAR(250),
                    text_f            TEXT,
                    tinytext_f        TINYTEXT,
                    mediumtext_f      MEDIUMTEXT,
                    longetext_f       LONGTEXT
                    
                    
                    );
--#
-- source: suite/jdv/t/jdv_types.test:74
INSERT INTO all_datatypes_table VALUES(
    1, 
    b'10101010', 
    127, 
    32767, 
    8388607, 
    9223372036854775807, 
    3.14159,             
    3.141592653589793,   
    '2024-11-28 10:30:00.499999', 
    '2024-11-28',                 
    '10:30:00',                   
    '2024-11-28 10:30:00',        
    2024,                         
    0x414243,                     
    0x444546,                     
    
    0xFFD8FFE000104A46494600010100000100010000FFDB004300000102030405060708090A0B0C0D0E0F10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    
    'tiny blob tiny blob tiny blob tiny blob tiny blob tiny blob tiny blob tiny blob ',
    
    'medium blob medium blob medium blob medium blob medium blob medium blob medium blob medium blob medium blob medium blob medium blob medium blob medium blob ',
    
    0xFFD8FFE000104A46494600010100000100010000FFDB004300000102030405060708090A0B0C0D0E0F10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000,
    'one',                        
    'one,two',                    
    12.34,                        
    12.34,                        
    'some character data',        
    
    'some variable length string',
    
    'some text data some text data some text data some text data some text data some text data some text data some text data some text data',
    
    'tiny text 12345678901234567890',
    
    'medium text medium text  medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text ',
    
    'This is a very long text string.
     It contains a significant amount of data,
     potentially exceeding the default maximum packet size for a single SQL statement.
     This text can include multiple lines, paragraphs,
     and even special characters like \n (newline) and \t (tab).
     The exact length of this string can vary depending on
     your specific requirements and the amount of data you need to store.'
     
     
);
--#
-- source: suite/jdv/t/jdv_types.test:123
SELECT * FROM all_datatypes_table;
--#
-- source: suite/jdv/t/jdv_types.test:125
SELECT * FROM all_datatypes_dv;
--#
-- source: suite/jdv/t/jdv_types.test:128
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     2,
  "tiny_f" :  127,
  "short_f" : 32767,
  "medium_f" :  8388607,
  "longlong_f": 9223372036854775807
 }
'
);
--#
-- source: suite/jdv/t/jdv_types.test:139
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 2;
--#
-- source: suite/jdv/t/jdv_types.test:143
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     3,
  "float_f" :   3.14159,
  "double_f" :  3.141592653589793,
  "decimal_f" : 12.34,
  "numeric_f" : 12.34
 }
'
);
--#
-- source: suite/jdv/t/jdv_types.test:154
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 3;
--#
-- source: suite/jdv/t/jdv_types.test:158
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     4,
  "timestamp_f" : "2024-11-28 10:30:00.499999",
  "date_f" :      "2024-11-28",
  "time_f" :      "10:30:00",
  "year_f" :      2024
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:168
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 4;
--#
-- source: suite/jdv/t/jdv_types.test:172
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     5,
  "str_f" :     "some character data",
  "varstr_f" :  "some variable length string",
  "text_f" :    "some text data some text data some text data some text data some text data some text data some text data some text data some text data",
  "tinytext_f" : "tiny text 12345678901234567890",
  "mediumtext_f" : "medium text medium text  medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text",
  "longtext_f" : "medium text medium text  medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text medium text"
  }
');
--#
-- source: suite/jdv/t/jdv_types.test:184
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 5;
--#
-- source: suite/jdv/t/jdv_types.test:187
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     6,
    "longtext_f" : "This is a very long text string. \\n     It contains a significant amount of data, \\n     potentially exceeding the default maximum packet size for a single SQL statement. \\n     This text can include multiple lines, paragraphs, \\n     and even special characters like \\n (newline) and \\t (tab). But remember to use two backslash characters when escaping sinc the string is both an SQL string literal and JSON \\n     The exact length of this string can vary depending on \\n     your specific requirements and the amount of data you need to store."
  }
');
--#
-- source: suite/jdv/t/jdv_types.test:194
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 6;
--#
-- source: suite/jdv/t/jdv_types.test:197
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     7,
  "tinyblob_f": "base64:type249:dGlueSBibG9iIHRpbnkgYmxvYiB0aW55IGJsb2IgdGlueSBibG9iIHRpbnkgYmxvYiB0aW55IGJs\\nb2IgdGlueSBibG9iIHRpbnkgYmxvYiA="
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:204
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 7;
--#
-- source: suite/jdv/t/jdv_types.test:206
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     8,
  "mediumblob_f": "base64:type250:bWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJs\\nb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVt\\nIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2Ig"
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:213
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 8;
--#
-- source: suite/jdv/t/jdv_types.test:216
INSERT INTO all_datatypes_dv VALUES(
'
 {
  "_id" :     9,
  "tinyblob_f" : "base64:typeX:dGlueSBibG9iIHRpbnkgYmxvYiB0aW55IGJsb2IgdGlueSBibG9iIHRpbnkgYmxvYiB0aW55IGJsb2IgdGlueSBibG9iIHRpbnkgYmxvYiA=",
  "mediumblob_f" :
  "base64:typeXX:bWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2IgbWVkaXVtIGJsb2Ig"
  }
');
--#
-- source: suite/jdv/t/jdv_types.test:225
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 9;
--#
-- source: suite/jdv/t/jdv_types.test:229
INSERT INTO all_datatypes_dv VALUES(
'
 {
   "_id" : 10,
   "bit_f" : "base64:type16:qg=="
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:236
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_types.test:240
INSERT INTO all_datatypes_dv VALUES(
'
 {
   "_id" : 11,
   "binary_f": "base64:type254:QUJDAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=="
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:251
INSERT INTO all_datatypes_dv VALUES(
'
 {
   "_id" : 12,
   "varbinary_f": "base64:type15:REVG"
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:262
INSERT INTO all_datatypes_dv VALUES(
'
 {
   "_id" : 13,
   "enum_f" : "one",
   "set_f" : "one,two"
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:274
INSERT INTO all_datatypes_dv VALUES(
'
 {
   "_id" : 14,
   "blob_f": "base64:type252:D/2P/gABBKRklGAAEBAAABAAEAAP/bAEMAAAECAwQFBgcICQoLDA0ODxAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:285
INSERT INTO all_datatypes_dv VALUES(
'
 {
   "_id" : 15,
  "longblob_f": "base64:type251:D/2P/gABBKRklGAAEBAAABAAEAAP/bAEMAAAECAwQFBgcICQoLDA0ODxAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA\\nAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="
 }
');
--#
-- source: suite/jdv/t/jdv_types.test:292
SELECT * FROM all_datatypes_dv WHERE JSON_EXTRACT(data, '$._id') = 11;
--#
-- source: suite/jdv/t/jdv_types.test:294
DROP VIEW all_datatypes_dv;
--#
-- source: suite/jdv/t/jdv_types.test:295
DROP TABLE all_datatypes_table;
--#
-- source: suite/jdv/t/jdv_update.test:22
UPDATE LOW_PRIORITY p_dv1 SET data =  ' { "_id" : 1, "f4" : 4 }';
--#
-- source: suite/jdv/t/jdv_update.test:25
UPDATE IGNORE p_dv1 SET data =  ' { "_id" : 1, "f4" : 4 }';
--#
-- source: suite/jdv/t/jdv_update.test:28
UPDATE p_dv1, p_t2 SET p_dv1.data = '{ "_id" : 1, "f4" : 4 }', p_t2.f4 = 4;
--#
-- source: suite/jdv/t/jdv_update.test:30
UPDATE p_dv1 SET data = JSON_SET(data, '$.f4', 3);
--#
-- source: suite/jdv/t/jdv_update.test:32
INSERT INTO p_t2 VALUES (2, 3);
--#
-- source: suite/jdv/t/jdv_update.test:34
UPDATE p_dv1 SET data = JSON_SET(data, '$.f4', 4);
--#
-- source: suite/jdv/t/jdv_update.test:61
UPDATE p_dv1 SET data = ' { "_id" : 1, "f4" : 4, "ChildNode" : {"f1" : 1, "f2" : 4 }, "_metadata": {"etag": "1ec721700727fedd824e5146fad497e5"} }';
--#
-- source: suite/jdv/t/jdv_update.test:64
UPDATE p_dv1 SET data = JSON_SET(data, '$.f4', 5);
--#
-- source: suite/jdv/t/jdv_update.test:69
UPDATE p_dv1 SET data = ' { "_id" : 1, "f4" : "123abcd", "ChildNode" : {"f1" : 1, "f2" : "123abcd" }, "_metadata": {"etag": "5b02ec9cc10b96a4e4d9cfa3fe12d718"} }';
--#
-- source: suite/jdv/t/jdv_update.test:93
UPDATE p_dv1 SET data = '{ "_id" : 1, "f2" : 1 } ';
--#
-- source: suite/jdv/t/jdv_update.test:113
UPDATE p_dv1 SET data = '{}';
--#
-- source: suite/jdv/t/jdv_update.test:117
UPDATE p_dv1 SET data = NULL;
--#
-- source: suite/jdv/t/jdv_update.test:121
UPDATE p_dv1 SET data = '{ "_id" : 1 } ';
--#
-- source: suite/jdv/t/jdv_update.test:123
UPDATE p_dv1 SET data = '{ "_id" : 1, "f2" : 1, "_metadata": {"etag": "c05bfee044e2572d142725a5bf6e8bf4"} } ';
--#
-- source: suite/jdv/t/jdv_update.test:155
UPDATE p_dv1 SET data = ' {
    "_id" : 4,
    "f12" : 2,
    "childN" : [{
                "f1" : 1,
                "f2" : 30
               }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:195
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f12" : 3,
    "childN" : {
                "f1" : 1,
                "f2" : 2
               },
    "_metadata": {"etag": "fc4814ef839b66d33df1a52c8dc67d60"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:236
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f12" : 3,
    "childN" : [{
                "f1" : 1,
                "f2" : 333
               }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:276
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f12" : 3,
    "childN" : [{
                "f1" : 1,
                "f2" : 333
               }],
    "_metadata": {"etag": "8a7cd20305686a6f0127bbf08749fcfe"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:299
CREATE TABLE p_t2 (f11 INT PRIMARY KEY, f12 INT);
--#
-- source: suite/jdv/t/jdv_update.test:316
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : {"f11" : 1, "f12" : 1 }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:351
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : {"f11" : 1, "f12" : 1 },
      "_metadata": {"etag": "6c529e2adb31bc08ce63c57af35ffae4"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:389
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 333,
      "childN" : [{"f11" : 1, "f12":2}],
      "_metadata": {"etag": "073a8c14e558c59d028bc2a64d9aad2d"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:427
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
     "f2" : 222,
     "childN" : [ {"f11" : 1, "f13":333} ]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:464
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
     "childN" : [ {"f11" : 1, "f13":333} ]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:469
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
     "f2" : 222,
     "childN" : [ {"f11" : 1, "f13":333} ],
     "_metadata": {"etag": "6c529e2adb31bc08ce63c57af35ffae4"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:508
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : [ {"f11" : 1, "f13":1 }, {"f11" : 2, "f13" : 2 } ],
      "_metadata": {"etag": "70237a28cb5ac90c8fef4f093eb6bd4d"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:533
INSERT INTO p_t2 VALUES (2, 1, 11);
--#
-- source: suite/jdv/t/jdv_update.test:534
INSERT INTO p_t2 VALUES (3, 1, 111);
--#
-- source: suite/jdv/t/jdv_update.test:548
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : [ {"f11" : 2, "f13":11}, {"f11" : 3, "f13":111}, {"f11" : 4, "f13" : 1111} ],
      "_metadata": {"etag": "e5cb81a89db490b991f6ac00d3755ef6"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:588
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : [ {"f11" : 2, "f13":99}, {"f11" : 3, "f13":111}, {"f11" : 4, "f13" : 1111} ],
      "_metadata": {"etag": "e5cb81a89db490b991f6ac00d3755ef6"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:627
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : [ {"f11" : 1, "f13":222}, {"f11" : 1, "f13":111} ]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:664
UPDATE p_dv1 SET data = ' {
     "_id" : 1,
      "f2" : 222,
      "childN" : [ {"f11" : 1, "f13":222}, {"f11" : 1, "f13":222} ],
      "_metadata": {"etag": "70237a28cb5ac90c8fef4f093eb6bd4d"}
} ';
--#
-- source: suite/jdv/t/jdv_update.test:697
CREATE TRIGGER p_t1_trigger1 BEFORE UPDATE ON p_t1
     FOR EACH ROW INSERT INTO p_t1_trigger_tbl VALUES("BEFORE UPDATE EVENT");
--#
-- source: suite/jdv/t/jdv_update.test:699
CREATE TRIGGER p_t1_trigger2 AFTER UPDATE ON p_t1
     FOR EACH ROW INSERT INTO p_t1_trigger_tbl VALUES("AFTER UPDATE EVENT");
--#
-- source: suite/jdv/t/jdv_update.test:707
CREATE TRIGGER p_t2_trigger3 BEFORE UPDATE ON p_t2
     FOR EACH ROW INSERT INTO p_t2_trigger_tbl VALUES("BEFORE UPDATE EVENT");
--#
-- source: suite/jdv/t/jdv_update.test:709
CREATE TRIGGER p_t2_trigger4 AFTER UPDATE ON p_t2
     FOR EACH ROW INSERT INTO p_t2_trigger_tbl VALUES("AFTER UPDATE EVENT");
--#
-- source: suite/jdv/t/jdv_update.test:711
CREATE TRIGGER p_t2_trigger5 BEFORE DELETE ON p_t2
     FOR EACH ROW INSERT INTO p_t2_trigger_tbl VALUES("BEFORE DELETE EVENT");
--#
-- source: suite/jdv/t/jdv_update.test:713
CREATE TRIGGER p_t2_trigger6 AFTER DELETE ON p_t2
     FOR EACH ROW INSERT INTO p_t2_trigger_tbl VALUES("AFTER DELETE EVENT");
--#
-- source: suite/jdv/t/jdv_update.test:750
CREATE TABLE p_department(dept_id INT PRIMARY KEY, dname VARCHAR(100));
--#
-- source: suite/jdv/t/jdv_update.test:751
CREATE TABLE p_student(suid INT PRIMARY KEY, sname VARCHAR(100), dept_id INT REFERENCES p_department(dept_id));
--#
-- source: suite/jdv/t/jdv_update.test:753
INSERT INTO p_department VALUES (1, 'ENGLISH');
--#
-- source: suite/jdv/t/jdv_update.test:754
INSERT INTO p_department VALUES (2, 'MATHS');
--#
-- source: suite/jdv/t/jdv_update.test:756
INSERT INTO p_student VALUES (101, 'Manu', 1);
--#
-- source: suite/jdv/t/jdv_update.test:769
SELECT * FROM p_student;
--#
-- source: suite/jdv/t/jdv_update.test:772
UPDATE p_dv1 SET data = '
 {
   "_id" : 101,
   "name" : "Manu",
   "_metadata": {"etag": "0e7e5ac91ef6886a02a3798ecb2dc3f2"},
   "department" : { "dept_id" : 2, "dname" : "MATHS" }
 } ';
--#
-- source: suite/jdv/t/jdv_update.test:838
INSERT INTO p_employee VALUES(1, "M1", NULL);
--#
-- source: suite/jdv/t/jdv_update.test:839
INSERT INTO p_employee VALUES(2, "Mgr", 1);
--#
-- source: suite/jdv/t/jdv_update.test:840
INSERT INTO p_employee VALUES(10, "FirstEmployee", 2);
--#
-- source: suite/jdv/t/jdv_update.test:858
UPDATE p_dv1 SET data = '
{
  "_id" : 10,
  "name"  : "Manu",
  "_metadata": {"etag": "c751d860368bbae08179c07e686f2d07"},
  "mgr"   : {
              "empid" : 2,
              "name"  : "Manager",
              "mgr"   : {
                           "empid" : 1,
                           "name"  : "SeniorManager"
                        }
            }
} ' WHERE JSON_EXTRACT(data, "$._id") = 10;
--#
-- source: suite/jdv/t/jdv_update.test:892
INSERT INTO p_department VALUES(888, 'IMPACT', 1);
--#
-- source: suite/jdv/t/jdv_update.test:893
INSERT INTO p_employee VALUES(1, "M1", NULL), (10, "FirstEmployee", 888);
--#
-- source: suite/jdv/t/jdv_update.test:914
UPDATE p_dv1 SET data =
' {
    "_id" : 10,
    "name" : "Manu",
    "dept" : { "deptid" : 888,
               "name"   : "ACT",
               "dept_mgr" : {
                              "empid" : 1,
                              "name"  : "SeniorManager"
                            }
              }
    }' WHERE JSON_EXTRACT(data, '$._id') = 10;
--#
-- source: suite/jdv/t/jdv_update.test:961
UPDATE p_dv1 SET data = ' {
    "_id" : 10,
    "f4" : 200,
    "ChildNode" : [ {
                    "f1" : 1,
                    "f2" : 1
                  }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:970
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 200,
    "_metadata": {"etag": "33863249072731430253fae08f2c9a7e"},
    "ChildNode" : [ {
                    "f1" : 10,
                    "f2" : 1
                  }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1011
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "33863249072731430253fae08f2c9a7e"},
    "ChildNode" : [{
                    "f1" : 1,
                    "f2" : 1
                  }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1092
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "8db031f6428efb0a1f8efda851919f4d"},
    "ChildNode" : [{
                    "f1" : 1,
                    "f2" : 1
                  }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1133
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "c9f3ba13ff2804c2097f68695316928a"},
    "ChildNode" : [{
                    "f1" : 2,
                    "f2" : 1
                   }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1217
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "ChildNode" : [{
                    "f1" : 3,
                    "f2" : 1
                   },
                   {
                    "f1" : 2,
                    "f2" : 1
                   },
                   {
                    "f1" : 4,
                    "f2" : 1
                   }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1266
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "3710d2dcdbdc9eb3af57a53dc3fd2a27"},
    "ChildNode" : [{
                    "f1" : 3,
                    "f2" : 1
                   },
                   {
                    "f1" : 2,
                    "f2" : 1
                   },
                   {
                    "f1" : 4,
                    "f2" : 1
                   }]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1316
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 222,
    "_metadata": {"etag": "3710d2dcdbdc9eb3af57a53dc3fd2a27"},
    "ChildNode" : [{
                    "f1" : 33,
                    "f2" : 1
                   },
                   {
                    "f1" : 4,
                    "f2" : 1
                   },
                   {
                    "f1" : 5,
                    "f2" : 1
                   }
                   ]
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1417
UPDATE p_dv1 SET data = ' {
    "_id" : 10,
    "f4" : 200,
    "ChildNode" : {
                    "f1" : 1,
                    "f2" : 1
                  }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1427
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 200,
    "ChildNode" : {
                    "f1" : 10,
                    "f2" : 1
                  }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1450
CREATE TABLE p_t2 (f3 INT PRIMARY KEY, f4 INT, f5 INT);
--#
-- source: suite/jdv/t/jdv_update.test:1468
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 1,
    "f5" : 111,
    "_metadata": {"etag": "26bda267a4b0d79a0f56c1a8dd88f9b4"},
    "ChildNode" : {
                    "f1" : 1,
                    "f2" : 1
                  }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1555
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 1,
    "f5" : 111,
    "_metadata": {"etag": "b4c0cac67b1be69177ca806527b12512"},
    "ChildNode" : {
                    "f1" : 1,
                    "f2" : 1
                  }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1642
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f4" : 1,
    "f5" : 5,
    "_metadata": {"etag": "26bda267a4b0d79a0f56c1a8dd88f9b4"},
    "ChildNode" : {
                    "f1" : 1,
                    "f2" : 22
                  }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1672
INSERT INTO p_t2 VALUES (2, 1);
--#
-- source: suite/jdv/t/jdv_update.test:1688
UPDATE p_dv1 SET data = ' {
    "_id" : 2,
    "f4" : 1,
    "ChildNode" : {
                    "f1" : 1,
                    "f2" : 22
                  }
} ';
--#
-- source: suite/jdv/t/jdv_update.test:1754
CREATE TABLE course (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(75) NOT NULL,
  address VARCHAR(75) NOT NULL,
  address2 VARCHAR(75) DEFAULT NULL,
  city VARCHAR(50) NOT NULL,
  state VARCHAR(2) NOT NULL,
  zip VARCHAR(10) NOT NULL,
  phone VARCHAR(14) NOT NULL,
  abbrev VARCHAR(6) DEFAULT NULL,
  PRIMARY KEY (id)
);
--#
-- source: suite/jdv/t/jdv_update.test:1767
CREATE TABLE hole_group (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  name VARCHAR(75) NOT NULL,
  sort_order INT NOT NULL DEFAULT '0',
  slope DECIMAL(10,2) NOT NULL DEFAULT '113.00',
  rating DECIMAL(10,2) NOT NULL DEFAULT '72.00',
  course_id INT UNSIGNED DEFAULT NULL,
  PRIMARY KEY (id),
  KEY holegroup_course_id_index (course_id),
  KEY holegroup_sort_order_index (sort_order),
  CONSTRAINT holegroup_course_id_fk FOREIGN KEY (course_id) REFERENCES course (id)
);
--#
-- source: suite/jdv/t/jdv_update.test:1780
CREATE TABLE hole (
  id INT UNSIGNED NOT NULL AUTO_INCREMENT,
  number INT NOT NULL DEFAULT '0',
  handicap INT NOT NULL DEFAULT '0',
  par INT NOT NULL DEFAULT '0',
  hole_group_id INT UNSIGNED DEFAULT NULL,
  PRIMARY KEY (id),
  KEY hole_hole_group_id_index (hole_group_id),
  KEY hole_number_index (number),
  CONSTRAINT hole_holegroup_id_fk FOREIGN KEY (hole_group_id) REFERENCES hole_group (id)
);
--#
-- source: suite/jdv/t/jdv_update.test:1830
INSERT INTO course_dv
VALUES (
  '{
    "name": "Rock Harbor Golf Course - Boulder Course",
    "address": "365 Rock Harbor Drive",
    "address2": null,
    "city": "Winchester",
    "state": "VA",
    "zip": "22602",
    "phone": "(540) 722-7111",
    "abbrev": "RHB",
    "holeGroups": [
      {
        "name": "Front Nine",
        "sort_order": 1,
        "slope": 136.00,
        "rating": 35.15,
        "holes": [
          { "number": 1, "handicap": 15, "par": 4 },
          { "number": 2, "handicap": 5, "par": 3 },
          { "number": 3, "handicap": 7, "par": 4 },
          { "number": 4, "handicap": 17, "par": 5 },
          { "number": 5, "handicap": 13, "par": 3 },
          { "number": 6, "handicap": 1, "par": 5 },
          { "number": 7, "handicap": 9, "par": 4 },
          { "number": 8, "handicap": 3, "par": 3 },
          { "number": 9, "handicap": 11, "par": 5 }
        ]
      },
      {
        "name": "Back Nine",
        "sort_order": 2,
        "slope": 136.00,
        "rating": 35.15,
        "holes": [
          { "number": 10, "handicap": 4, "par": 5 },
          { "number": 11, "handicap": 18, "par": 3 },
          { "number": 12, "handicap": 16, "par": 4 },
          { "number": 13, "handicap": 14, "par": 3 },
          { "number": 14, "handicap": 8, "par": 4 },
          { "number": 15, "handicap": 2, "par": 4 },
          { "number": 16, "handicap": 6, "par": 5 },
          { "number": 17, "handicap": 12, "par": 3 },
          { "number": 18, "handicap": 10, "par": 5 }
        ]
      }
    ]
  }'
);
--#
-- source: suite/jdv/t/jdv_update.test:1880
SELECT * FROM course_dv;
--#
-- source: suite/jdv/t/jdv_update.test:1881
SELECT * FROM course;
--#
-- source: suite/jdv/t/jdv_update.test:1882
SELECT * FROM hole_group;
--#
-- source: suite/jdv/t/jdv_update.test:1883
SELECT * FROM hole;
--#
-- source: suite/jdv/t/jdv_update.test:1889
UPDATE course_dv
SET data = '{
  "_id": 1,
  "name": "Rock Harbor Golf Course - Boulder Course",
  "address": "365 Rock Harbor Drive",
  "address2": null,
  "city": "Winchester",
  "state": "VA",
  "zip": "22602",
  "phone": "(540) 722-7111",
  "abbrev": "RHB",
  "holeGroups": [
    {
      "id": 13,
      "name": "First Nine",
      "sort_order": 1,
      "slope": 136.00,
      "rating": 35.15,
      "course_id": 1,
      "holes": [
        { "id": 109, "number": 1, "handicap": 15, "par": 4, "hole_group_id": 13 },
        { "id": 110, "number": 2, "handicap": 5, "par": 3, "hole_group_id": 13 },
        { "id": 111, "number": 3, "handicap": 7, "par": 4, "hole_group_id": 13 },
        { "id": 112, "number": 4, "handicap": 17, "par": 5, "hole_group_id": 13 },
        { "id": 113, "number": 5, "handicap": 13, "par": 3, "hole_group_id": 13 },
        { "id": 114, "number": 6, "handicap": 1, "par": 5, "hole_group_id": 13 },
        { "id": 115, "number": 7, "handicap": 9, "par": 4, "hole_group_id": 13 },
        { "id": 116, "number": 8, "handicap": 3, "par": 3, "hole_group_id": 13 },
        { "id": 117, "number": 9, "handicap": 11, "par": 5, "hole_group_id": 13 }
      ]
    },
    {
      "id": 14,
      "name": "Second Nine",
      "sort_order": 2,
      "slope": 136.00,
      "rating": 35.15,
      "course_id": 1,
      "holes": [
        { "id": 118, "number": 10, "handicap": 4, "par": 5, "hole_group_id": 14 },
        { "id": 119, "number": 11, "handicap": 18, "par": 3, "hole_group_id": 14 },
        { "id": 120, "number": 12, "handicap": 16, "par": 4, "hole_group_id": 14 },
        { "id": 121, "number": 13, "handicap": 14, "par": 3, "hole_group_id": 14 },
        { "id": 122, "number": 14, "handicap": 8, "par": 4, "hole_group_id": 14 },
        { "id": 123, "number": 15, "handicap": 2, "par": 4, "hole_group_id": 14 },
        { "id": 124, "number": 16, "handicap": 6, "par": 5, "hole_group_id": 14 },
        { "id": 125, "number": 17, "handicap": 12, "par": 3, "hole_group_id": 14 },
        { "id": 126, "number": 18, "handicap": 10, "par": 4, "hole_group_id": 14 }
      ]
    }
  ]
}'
WHERE JSON_VALUE(data, '$._id') = 1;
--#
-- source: suite/jdv/t/jdv_update.test:1948
DROP VIEW course_dv;
--#
-- source: suite/jdv/t/jdv_update.test:1949
DROP TABLE hole;
--#
-- source: suite/jdv/t/jdv_update.test:1950
DROP TABLE hole_group;
--#
-- source: suite/jdv/t/jdv_update.test:1951
DROP TABLE course;
--#
-- source: suite/jdv/t/jdv_update_granular_tags.test:274
UPDATE p_dv1 SET data = ' {
    "_id" : 1,
    "f12" : 2,
    "childN" : [{
                "f1" : 1,
                "f2" : 333
               }],
    "_metadata": {"etag": "8a7cd20305686a6f0127bbf08749fcfe"}
} ';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:11
CREATE TABLE t2 (f1 INT PRIMARY KEY, f2 INT, FOREIGN KEY(f1) REFERENCES t1(f1));
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:18
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEWS;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:19
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_TABLES;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:20
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_COLUMNS;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:21
SELECT * FROM INFORMATION_SCHEMA.JSON_DUALITY_VIEW_LINKS;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:30
CREATE TABLE t1 (pk INT PRIMARY KEY, c2 INT);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:31
CREATE TABLE t2 (pk INT PRIMARY KEY, c2 INT, FOREIGN KEY (pk) REFERENCES t1(pk));
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:32
CREATE TABLE t3 (pk INT PRIMARY KEY, c2 INT, FOREIGN KEY (pk) REFERENCES t2(pk));
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:94
DROP VIEW dv1, dv2, dv3, dv4;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:101
CREATE TABLE t1(pk INT,
  CONSTRAINT t1_pk PRIMARY KEY (pk));
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:104
CREATE TABLE t2(pk INT, fk int,
  CONSTRAINT t2_pk PRIMARY KEY (pk),
  CONSTRAINT t2_fk FOREIGN KEY (fk) REFERENCES t1 (pk));
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:109
INSERT INTO t2 VALUES (1, 2), (2, 2), (3, 3);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:162
CREATE TABLE t2(pk INT, i INT,
  CONSTRAINT t2_pk PRIMARY KEY (pk));
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:166
INSERT INTO t2 VALUES (1, 2), (3, 4), (5, 6);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:241
DROP VIEW dv1, dv2, dv3, dv4, dv5, dv6;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:253
INSERT INTO p_employee VALUES (0, 'M0', NULL);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:391
CREATE SCHEMA jdv;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:392
CREATE TABLE jdv.t1(c1 int primary key);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:393
CREATE TABLE jdv.t2(c2 int primary key);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:394
CREATE VIEW jdv.v1 AS SELECT * FROM jdv.t1, jdv.t2 WHERE jdv.t1.c1 = jdv.t2.c2;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:408
CREATE USER 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:423
GRANT ALL ON jdv.v1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:424
GRANT ALL ON jdv.dv1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:437
GRANT ALL ON jdv.t1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:452
GRANT ALL ON jdv.t2 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:468
REVOKE ALL ON jdv.t1 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:485
REVOKE ALL ON jdv.t2 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:486
REVOKE ALL ON jdv.v1 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:487
REVOKE ALL ON jdv.dv1 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:488
GRANT DROP ON jdv.t1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:489
GRANT DROP ON jdv.t2 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:490
GRANT DROP ON jdv.v1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:491
GRANT DROP ON jdv.dv1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:506
REVOKE DROP ON jdv.v1 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:507
REVOKE DROP ON jdv.dv1 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:523
GRANT SELECT(c1) ON jdv.t1 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:539
REVOKE SELECT(c1) ON jdv.t1 FROM 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:540
GRANT SELECT(c2) ON jdv.t2 TO 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:573
DROP VIEW jdv.dv1;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:574
DROP VIEW jdv.v1;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:575
DROP TABLE jdv.t2, jdv.t1;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:576
DROP SCHEMA jdv;
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:577
DROP USER 'jdvuser'@'localhost';
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:585
CREATE TABLE parent (i INT PRIMARY KEY);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:588
CREATE TABLE t3 (i INT PRIMARY KEY);
--#
-- source: suite/jdv/t/json_duality_view_i_s.test:608
SELECT TABLE_NAME, REFERENCED_TABLE_NAME, REFERENCED_TABLE_ID,
REFERENCED_TABLE_PARENT_ID, REFERENCED_TABLE_PARENT_RELATIONSHIP  FROM
INFORMATION_SCHEMA.JSON_DUALITY_VIEW_TABLES WHERE TABLE_NAME = 'dv2'
ORDER BY REFERENCED_TABLE_ID;
--#
-- source: suite/jp/t/jp_alter_sjis.test:3
SET character_set_database = sjis;
--#
-- source: suite/jp/t/jp_alter_ucs2.test:15
SET NAMES ujis;
--#
-- source: suite/jp/t/jp_alter_ucs2.test:16
SET character_set_database = ucs2;
--#
-- source: suite/jp/t/jp_alter_ucs2.test:17
SET collation_connection = ucs2_general_ci;
--#
-- source: suite/jp/t/jp_alter_ujis.test:16
SET character_set_database = ujis;
--#
-- source: suite/jp/t/jp_alter_utf8.test:15
SET character_set_database = utf8mb3;
--#
-- source: suite/jp/t/jp_create_db_sjis.test:18
SELECT schema_name from information_schema.schemata
  where schema_name <> 'mtr' order by schema_name;
--#
-- source: suite/jp/t/jp_create_db_ucs2.test:14
SET character_set_server = ucs2;
--#
-- source: suite/jp/t/jp_insert_ujis.test:20
SET collation_connection = ujis_japanese_ci;
--#
-- source: suite/jp/t/jp_ps_sjis.test:18
CREATE TABLE t1(c1 char(3)) DEFAULT CHARSET = sjis ENGINE = InnoDB;
--#
-- source: suite/jp/t/jp_ps_sjis.test:19
CREATE TABLE t2(c1 char(3)) DEFAULT CHARSET = sjis ENGINE = InnoDB;
--#
-- source: suite/jp/t/jp_ps_sjis.test:25
CREATE TABLE t4(c1 char(1)) DEFAULT CHARSET = sjis ENGINE = InnoDB;
--#
-- source: suite/jp/t/jp_ps_sjis.test:46
PREPARE stmt12 FROM 'SELECT RPAD(c1,10,?) FROM t1';
--#
-- source: suite/jp/t/jp_ps_ujis.test:17
CREATE TABLE t1(c1 char(3)) DEFAULT CHARSET = ujis ENGINE = InnoDB;
--#
-- source: suite/jp/t/jp_ps_ujis.test:18
CREATE TABLE t2(c1 char(3)) DEFAULT CHARSET = ujis ENGINE = InnoDB;
--#
-- source: suite/jp/t/jp_ps_ujis.test:24
CREATE TABLE t4(c1 char(1)) DEFAULT CHARSET = ujis ENGINE = InnoDB;
--#
-- source: suite/jp/t/jp_ps_ujis.test:28
INSERT INTO t3 VALUES ('x','x','x'),('x','x','x'),('y','y','y'),('y','y','y'),('z','z','z'),('z','z','z');
--#
-- source: suite/jp/t/jp_ps_ujis.test:128
CREATE TABLE t1(c1 char(3)) DEFAULT CHARSET = ujis ENGINE = MyISAM;
--#
-- source: suite/jp/t/jp_ps_ujis.test:129
CREATE TABLE t2(c1 char(3)) DEFAULT CHARSET = ujis ENGINE = MyISAM;
--#
-- source: suite/jp/t/jp_ps_ujis.test:135
CREATE TABLE t4(c1 char(1)) DEFAULT CHARSET = ujis ENGINE = MyISAM;
--#
-- source: suite/jp/t/jp_ps_ujis.test:238
CREATE TABLE t1(c1 char(3)) DEFAULT CHARSET = ujis ENGINE = MEMORY;
--#
-- source: suite/jp/t/jp_ps_ujis.test:239
CREATE TABLE t2(c1 char(3)) DEFAULT CHARSET = ujis ENGINE = MEMORY;
--#
-- source: suite/jp/t/jp_ps_ujis.test:245
CREATE TABLE t4(c1 char(1)) DEFAULT CHARSET = ujis ENGINE =MEMORY;
--#
-- source: suite/json/t/array_index.test:3
CREATE TABLE t1 (f1 json);
--#
-- source: suite/json/t/array_index.test:6
insert into t1(f1) values
  (cast(1 as json)),
  (cast('[2,3,4]' as json)),
  (cast('[3,4,3,4,2,2,2]' as json)),
  (cast('[5,5,6,6]' as json));
--#
-- source: suite/json/t/array_index.test:14
alter table t1 drop index i1;
--#
-- source: suite/json/t/array_index.test:16
drop index mv_idx2 on t1;
--#
-- source: suite/json/t/array_index.test:22
insert into t1(f1) values (cast("null" as json));
--#
-- source: suite/json/t/array_index.test:27
insert into t1(f1) values ('1111111111111111111111');
--#
-- source: suite/json/t/array_index.test:80
insert into t1 values('{"asd":1}');
--#
-- source: suite/json/t/array_index.test:82
insert into t1 values('true');
--#
-- source: suite/json/t/array_index.test:92
create function f() returns int deterministic return cast(json_array(1,2) as
unsigned array);
--#
-- source: suite/json/t/array_index.test:99
insert into t values ('[]');
--#
-- source: suite/json/t/array_index.test:111
set @A_VAR=json_array(1,2,3);
--#
-- source: suite/json/t/array_index.test:115
set @A_VAR=json_array(2,cast('{"A":1, "B":2}' as json),3);
--#
-- source: suite/json/t/array_index.test:120
set @A_VAR=json_array(2,cast('{"A":1, "B":2}' as json), NULL);
--#
-- source: suite/json/t/array_index.test:124
insert into t1(f1) values (cast('{}' as json));
--#
-- source: suite/json/t/array_index.test:133
create table t(f char(1));
--#
-- source: suite/json/t/array_index.test:134
insert into t values
('0'),('1'),('2'),('3'),('4'),('5'),('6'),('7'),('8'),('9'),('A'),('B'),('C'),('D'),('E'),('F');
--#
-- source: suite/json/t/array_index.test:137
set session group_concat_max_len = 1000000;
--#
-- source: suite/json/t/array_index.test:140
insert into t1 select concat('[',group_concat(val),']') from (
  select conv(concat(t1.f, t2.f, t3.f), 16, 10) val
    from t t1, t t2, t t3
    having val < 1605) tt;
--#
-- source: suite/json/t/array_index.test:145
insert into t1 select concat('[',group_concat(val),']') from (
  select conv(concat(t1.f, t2.f, t3.f), 16, 10) val
    from t t1, t t2, t t3
    having val < 1606) tt;
--#
-- source: suite/json/t/array_index.test:151
insert into t2 select concat('[',group_concat(val),']') from (
  select conv(concat(t1.f, t2.f, t3.f), 16, 10) dec_val,
      concat('"',
             repeat(t1.f,3),
             repeat(t2.f,3),
             repeat(t3.f,2),
             '"') val
    from t t1, t t2, t t3
    having dec_val < 1600) tt;
--#
-- source: suite/json/t/array_index.test:161
insert into t2 select concat('[',group_concat(val),']') from (
  select conv(concat(t1.f, t2.f, t3.f, t4.f), 16, 10) dec_val,
      concat('"',
             repeat(t1.f,3),
             repeat(t2.f,3),
             repeat(t3.f,2),
             repeat(t4.f,2),
             '"') val
    from t t1, t t2, t t3, t t4) tt;
--#
-- source: suite/json/t/array_index.test:171
explain select * from t1 ignore key(i1) where json_contains(doc->"$","[1,2,3]");
--#
-- source: suite/json/t/array_index.test:172
explain select * from t1 where json_contains(doc->"$","[1,2,3]");
--#
-- source: suite/json/t/array_index.test:173
explain select * from t1 where json_overlaps(doc->"$","[1,2,3]");
--#
-- source: suite/json/t/array_index.test:174
explain select * from t1 where json_overlaps("[1,2,3]", doc->"$");
--#
-- source: suite/json/t/array_index.test:175
drop table t2, t1, t;
--#
-- source: suite/json/t/array_index.test:178
insert into t2 values (json_array('abc')), (json_array('ABC'));
--#
-- source: suite/json/t/array_index.test:183
insert into t2 values('[]');
--#
-- source: suite/json/t/array_index.test:187
insert into t1 values('{"id":1}');
--#
-- source: suite/json/t/array_index.test:195
insert into t values ('1');
--#
-- source: suite/json/t/array_index.test:209
insert into t1 values ('{"a":1}');
--#
-- source: suite/json/t/array_index.test:211
insert into t1 values ('[1,2,3]');
--#
-- source: suite/json/t/array_index.test:215
create table t(j json);
--#
-- source: suite/json/t/array_index.test:216
insert into t values ('{"a":1}');
--#
-- source: suite/json/t/array_index.test:224
insert into t1(j) values
  ('{"data":[1,2,3]}'),
  ('{"other_data":[4,5,6]}'),
  ('"no data"');
--#
-- source: suite/json/t/array_index.test:235
insert into t values ('');
--#
-- source: suite/json/t/array_index.test:238
create table t(j json, key i1((cast(j->'$' as unsigned))));
--#
-- source: suite/json/t/array_index.test:239
insert into t values('1');
--#
-- source: suite/json/t/array_index.test:240
select * from t where json_contains(j->'$', '1');
--#
-- source: suite/json/t/array_index.test:241
explain select * from t where json_contains(j->'$', '1');
--#
-- source: suite/json/t/array_index.test:248
select * from t where json_contains(j->'$', '{"a":1}');
--#
-- source: suite/json/t/array_index.test:249
select * from t where j->'$'= 1;
--#
-- source: suite/json/t/array_index.test:250
explain select * from t where j->'$'= 1;
--#
-- source: suite/json/t/array_index.test:251
select * from t where j->'$'>= 1;
--#
-- source: suite/json/t/array_index.test:252
explain select * from t where j->'$'>= 1;
--#
-- source: suite/json/t/array_index.test:297
create table t1 (id int not null key auto_increment, f1 json);
--#
-- source: suite/json/t/array_index.test:300
insert into t1(f1) values
  (cast('[1,3]' as json)), (cast(2 as json)), (cast('[3,3,4,4,7]' as json)),
  (cast('[5,7]' as json)),
  (cast('[8,4,3,5]' as json)), (cast('[5,6,7]' as json)),
  (cast('[9,2,7]' as json)), (cast('[1,3]' as json)),
  (cast('[3,3,4,4,7]' as json)), (cast(4 as json)), (cast('[8,4,3,5]' as json)),
  (cast('[9,2,7]' as json)), (cast('[9,2,7]' as json)),
  (cast('[1,3]' as json)), 
  (cast('[3,3,4,4,7]' as json)), (cast(4 as json)),
  (cast(7 as json)), (cast('[8,4,3,5]' as json)), (cast('[9,2,7]' as json)),
  ('[98,99]');
--#
-- source: suite/json/t/array_index.test:313
insert into t1(f1) values (cast("[-2]" as json));
--#
-- source: suite/json/t/array_index.test:315
insert into t1(f1) values (cast('[1,-3]' as json));
--#
-- source: suite/json/t/array_index.test:323
select * from t1 force index(i1) where json_contains(f1->"$[*]", "[4,3]");
--#
-- source: suite/json/t/array_index.test:324
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", "[4,3]");
--#
-- source: suite/json/t/array_index.test:325
select * from t1 force index(i1) where json_contains(f1->"$[*]", "[5,7]");
--#
-- source: suite/json/t/array_index.test:326
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", "[5,7]");
--#
-- source: suite/json/t/array_index.test:327
select * from t1 force index(i1) where json_contains(f1->"$[*]", "[7]");
--#
-- source: suite/json/t/array_index.test:328
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", "[7]");
--#
-- source: suite/json/t/array_index.test:329
set @save_opt=@@optimizer_switch;
--#
-- source: suite/json/t/array_index.test:330
set @@optimizer_switch="mrr=off";
--#
-- source: suite/json/t/array_index.test:340
select * from t1 force index(i1) where json_contains(f1->"$[*]", "[100]");
--#
-- source: suite/json/t/array_index.test:341
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", "[100]");
--#
-- source: suite/json/t/array_index.test:343
set @@optimizer_switch=@save_opt;
--#
-- source: suite/json/t/array_index.test:346
explain select * from t1 force index(i1) where json_contains("[1,2,3,4]", "[4,3]");
--#
-- source: suite/json/t/array_index.test:347
explain select * from t1 force index(i1) where
  json_contains(concat("[1,2",",3,4]"), "[4,3]");
--#
-- source: suite/json/t/array_index.test:349
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", f1->"$[*]");
--#
-- source: suite/json/t/array_index.test:351
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", "[4,");
--#
-- source: suite/json/t/array_index.test:352
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", '{"a":4}');
--#
-- source: suite/json/t/array_index.test:353
explain select * from t1 force index(i1) where json_contains(f1->"$[*]", '[4,"a"]');
--#
-- source: suite/json/t/array_index.test:363
insert into t1(f1) values
  (cast('[1,3]' as json)),
  (cast(2 as json)),
  (cast('[3,3,4,4,7]' as json)),
  (cast(4 as json)),
  (cast('[5,7]' as json)),
  (cast(6 as json)),
  (cast(7 as json)),
  (cast('[8,5]' as json)),
  (cast('[9,2]' as json));
--#
-- source: suite/json/t/array_index.test:373
insert into t1(f1) values
  (cast('[1,-3]' as json)),
  (cast(-2 as json)), ('[98,99]');
--#
-- source: suite/json/t/array_index.test:391
create table t1 (f1 json);
--#
-- source: suite/json/t/array_index.test:394
insert into t1(f1) values(cast('"fgh"' as json));
--#
-- source: suite/json/t/array_index.test:395
insert into t1(f1) values(cast('["asd","qwe"]' as json));
--#
-- source: suite/json/t/array_index.test:396
insert into t1(f1) values(cast('["qe"]' as json));
--#
-- source: suite/json/t/array_index.test:397
insert into t1(f1) values(cast('["gfd","qwe"]' as json));
--#
-- source: suite/json/t/array_index.test:398
insert into t1(f1) values(cast('["ew","sdf"]' as json));
--#
-- source: suite/json/t/array_index.test:399
insert into t1(f1) values(cast('["xcv","cvb"]' as json));
--#
-- source: suite/json/t/array_index.test:400
insert into t1(f1) values(cast('["adf"]' as json));
--#
-- source: suite/json/t/array_index.test:401
insert into t1(f1) values(cast('["asd","sdfqwe"]' as json));
--#
-- source: suite/json/t/array_index.test:406
insert into t1(f1) values(cast('["bnm","sdfqwe"]' as json));
--#
-- source: suite/json/t/array_index.test:455
insert into t1(f1) values(cast(cast(0.0 as decimal) as json));
--#
-- source: suite/json/t/array_index.test:456
insert into t1(f1) values(cast(cast(1 as decimal) as json));
--#
-- source: suite/json/t/array_index.test:457
insert into t1(f1) values(cast(cast(-3 as decimal) as json));
--#
-- source: suite/json/t/array_index.test:461
insert into t1(f1) values(json_array(
    cast(1.33 as decimal(10,3)),
    cast(5 as decimal(10,3)),
    cast(1.33 as decimal(10,1))));
--#
-- source: suite/json/t/array_index.test:465
insert into t1(f1) values(json_array(
    cast(-1.33 as decimal(10,3)),
    cast(5 as decimal),
    cast(1.33 as decimal(10,4))));
--#
-- source: suite/json/t/array_index.test:469
insert into t1(f1) values(json_array(
    cast(98 as decimal(10,3)),
    cast(99 as decimal)));
--#
-- source: suite/json/t/array_index.test:500
insert into t1(f1) values(cast(cast('01-01-01' as date) as json));
--#
-- source: suite/json/t/array_index.test:501
insert into t1(f1) values(cast(cast('01-02-03' as date) as json));
--#
-- source: suite/json/t/array_index.test:502
insert into t1(f1) values(cast(cast('22.11.17' as date) as json));
--#
-- source: suite/json/t/array_index.test:503
insert into t1(f1) values(json_array(
    cast('01-02-03' as date),
    cast('03-03-03' as date),
    cast('01.01.17' as date)));
--#
-- source: suite/json/t/array_index.test:507
insert into t1(f1) values(json_array(
    cast('03-03-03' as date),
    cast('05-05-05' as date),
    cast('01-02-03' as date)));
--#
-- source: suite/json/t/array_index.test:511
insert into t1(f1) values(json_array(
    cast('01-01-12' as date),
    cast('01-01-13' as date)));
--#
-- source: suite/json/t/array_index.test:514
insert into t1(f1) values('["01-02-03","22.11.17"]');
--#
-- source: suite/json/t/array_index.test:537
insert into t1(f1) values(cast(cast('01:01:01' as time) as json));
--#
-- source: suite/json/t/array_index.test:544
insert into t1(f1) values(cast(cast('01:02:03' as time) as json));
--#
-- source: suite/json/t/array_index.test:545
insert into t1(f1) values(cast(cast('22:11:17' as time) as json));
--#
-- source: suite/json/t/array_index.test:546
insert into t1(f1) values(json_array(
    cast('01:02:03' as time),
    cast('03:03:03' as time),
    cast('01:01:17' as time)));
--#
-- source: suite/json/t/array_index.test:550
insert into t1(f1) values(json_array(
    cast('03:03:03' as time),
    cast('05:05:05' as time),
    cast('01:02:03' as time)));
--#
-- source: suite/json/t/array_index.test:554
insert into t1(f1) values(json_array(
    cast('01:12:54' as time),
    cast('01:12:55' as time)));
--#
-- source: suite/json/t/array_index.test:557
insert into t1(f1) values('["01:02:03","22:11:17"]');
--#
-- source: suite/json/t/array_index.test:580
insert into t1(f1) values(cast(cast('01-01-01 01:01:01' as datetime) as json));
--#
-- source: suite/json/t/array_index.test:587
insert into t1(f1) values(cast(cast('01-01-01 01:02:03' as datetime) as json));
--#
-- source: suite/json/t/array_index.test:588
insert into t1(f1) values(cast(cast('01-01-01 22:11:17' as datetime) as json));
--#
-- source: suite/json/t/array_index.test:589
insert into t1(f1) values(json_array(
    cast('01-01-01 01:02:03' as datetime),
    cast('01-01-01 03:03:03' as datetime),
    cast('01-01-01 01:01:17' as datetime)));
--#
-- source: suite/json/t/array_index.test:593
insert into t1(f1) values(json_array(
    cast('01-01-01 03:03:03' as datetime),
    cast('01-01-01 05:05:05' as datetime),
    cast('01-01-01 01:02:03' as datetime)));
--#
-- source: suite/json/t/array_index.test:597
insert into t1(f1) values(json_array(
    cast('01-01-01 01:12:54' as datetime),
    cast('01-01-01 01:12:55' as datetime)));
--#
-- source: suite/json/t/array_index.test:600
insert into t1(f1) values('["01-01-01 01:02:03","01-01-01 22:11:17"]');
--#
-- source: suite/json/t/array_index.test:621
select json_overlaps(cast('[1,2,3]' as json), cast('[3,4,5]' as json));
--#
-- source: suite/json/t/array_index.test:622
select json_overlaps(cast('[1,2,3]' as json), cast('[4,4,5]' as json));
--#
-- source: suite/json/t/array_index.test:623
select json_overlaps(cast('[1,2,3]' as json), cast('[4,5]' as json));
--#
-- source: suite/json/t/array_index.test:624
select json_overlaps(cast('[1,2]' as json), cast('[3,4,5]' as json));
--#
-- source: suite/json/t/array_index.test:625
select json_overlaps(cast('[1,2]' as json), cast('[2,4,5]' as json));
--#
-- source: suite/json/t/array_index.test:626
select json_overlaps(cast('1' as json), cast('[3,4,5]' as json));
--#
-- source: suite/json/t/array_index.test:627
select json_overlaps(cast('[3,4,5]' as json), cast('1' as json));
--#
-- source: suite/json/t/array_index.test:628
select json_overlaps(cast('[3,4,{"a":5}]' as json), cast('{"a":5}' as json));
--#
-- source: suite/json/t/array_index.test:629
select json_overlaps(cast('{"a":1, "b":2}' as json), cast('{"a":1,"c":3}' as json));
--#
-- source: suite/json/t/array_index.test:630
select json_overlaps(cast('{"a":1, "b":2}' as json), cast('{"a":2,"c":3}' as json));
--#
-- source: suite/json/t/array_index.test:631
select json_overlaps(cast('{"a":1, "b":null}' as json), cast('{"a":2,"c":3}' as json));
--#
-- source: suite/json/t/array_index.test:632
select json_overlaps(cast('{"a":1, "b":2}' as json), cast('{"a":null, "c":3}' as json));
--#
-- source: suite/json/t/array_index.test:633
select json_overlaps('null','[null]');
--#
-- source: suite/json/t/array_index.test:634
select json_overlaps('1234',NULL);
--#
-- source: suite/json/t/array_index.test:635
select json_overlaps('null',NULL);
--#
-- source: suite/json/t/array_index.test:637
select json_overlaps('asdasd',NULL);
--#
-- source: suite/json/t/array_index.test:638
select json_overlaps('[{"a":1}]', '{"a":1}') as c1,
  json_overlaps('[{"a":1}]', '[{"a":1}]') as c2;
--#
-- source: suite/json/t/array_index.test:640
select json_overlaps('[{}]', '{}') as c1;
--#
-- source: suite/json/t/array_index.test:641
select json_overlaps('{}', '[{}]') as c1;
--#
-- source: suite/json/t/array_index.test:642
select json_overlaps('[{}]', '{"a":1, "b":2}') as c1;
--#
-- source: suite/json/t/array_index.test:643
select json_overlaps('[{}]', '1') as c1;
--#
-- source: suite/json/t/array_index.test:644
select json_overlaps("1","1") as c1;
--#
-- source: suite/json/t/array_index.test:645
select json_overlaps("true","false") as c1;
--#
-- source: suite/json/t/array_index.test:646
select json_overlaps("null","null") as c1;
--#
-- source: suite/json/t/array_index.test:647
select json_overlaps("123",'{"asd":123}') as c1;
--#
-- source: suite/json/t/array_index.test:651
select * from t where json_overlaps('[]', j->'$[*]');
--#
-- source: suite/json/t/array_index.test:652
select * from t where json_contains(j->'$[*]', '[]');
--#
-- source: suite/json/t/array_index.test:658
insert into t1(f1) values
  (cast('[1,3]' as json)),
  (cast(2 as json)),
  (cast('[3,3,4,4,7]' as json)),
  (cast(4 as json)),
  (cast('[5,7]' as json)),
  (cast(6 as json)),
  (cast(7 as json)),
  (cast('[8,4,3,5]' as json)),
  (cast('[9,2,7]' as json)),
  (cast('null' as json));
--#
-- source: suite/json/t/array_index.test:671
select * from t1 where json_overlaps(cast('[4,6]' as json), f1->'$[*]');
--#
-- source: suite/json/t/array_index.test:672
explain select * from t1 where json_overlaps(cast('[4,6]' as json), f1->'$[*]');
--#
-- source: suite/json/t/array_index.test:673
select * from t1 where json_overlaps(f1->'$[*]', cast('[2,5]' as json));
--#
-- source: suite/json/t/array_index.test:674
explain select * from t1 where json_overlaps(f1->'$[*]', cast('[2,5]' as json));
--#
-- source: suite/json/t/array_index.test:679
create table t1 (f1 json, id varchar(255) as (f1->"$[0]") stored not null primary key );
--#
-- source: suite/json/t/array_index.test:682
insert into t1(f1) values
  (cast('[1,3]' as json)), (cast(2 as json)), (cast('[3,3,4,4,7]' as json)),
  (cast(4 as json)), (cast('[100,5,7]' as json)), (cast(6 as json)),
  (cast(7 as json)), (cast('[8,4,3,5]' as json)), (cast('[5,6,7]' as json)),
  (cast('[9,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:687
insert into t1(f1) values
  (cast('[11,3]' as json)), (cast(12 as json)), (cast('[13,3,4,4,7]' as json)),
  (cast(14 as json)), (cast('[0,5,7]' as json)), (cast(16 as json)),
  (cast(17 as json)), (cast('[18,4,3,5]' as json)), (cast('[15,6,7]' as json)),
  (cast('[19,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:692
insert into t1(f1) values
  (cast('[21,3]' as json)), (cast(22 as json)), (cast('[23,3,4,4,7]' as json)),
  (cast(24 as json)), (cast('[10,5,7]' as json)), (cast(26 as json)),
  (cast(27 as json)), (cast('[28,4,3,5]' as json)), (cast('[25,6,7]' as json)),
  (cast('[29,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:697
insert into t1(f1) values
  (cast('[31,3]' as json)), (cast(32 as json)), (cast('[33,3,4,4,7]' as json)),
  (cast(34 as json)), (cast('[20,5,7]' as json)), (cast(36 as json)),
  (cast(37 as json)), (cast('[38,4,3,5]' as json)), (cast('[35,6,7]' as json)),
  (cast('[39,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:702
insert into t1(f1) values
  (cast('[41,3]' as json)), (cast(42 as json)), (cast('[43,3,4,4,7]' as json)),
  (cast(44 as json)), (cast('[30,5,7]' as json)), (cast(46 as json)),
  (cast(47 as json)), (cast('[48,4,3,5]' as json)), (cast('[45,6,7]' as json)),
  (cast('[49,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:707
insert into t1(f1) values
  (cast('[51,3]' as json)), (cast(52 as json)), (cast('[53,3,4,4,7]' as json)),
  (cast(54 as json)), (cast('[40,5,7]' as json)), (cast(56 as json)),
  (cast(57 as json)), (cast('[58,4,3,5]' as json)), (cast('[55,6,7]' as json)),
  (cast('[59,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:714
set @save_sbs= @@sort_buffer_size;
--#
-- source: suite/json/t/array_index.test:715
set @@sort_buffer_size=32768;
--#
-- source: suite/json/t/array_index.test:752
set @@sort_buffer_size= @save_sbs;
--#
-- source: suite/json/t/array_index.test:755
set @save_opt_sw= @@optimizer_switch;
--#
-- source: suite/json/t/array_index.test:757
select * from t1 force index(i1)
  where json_overlaps(f1->"$[*]", "[4,3,7]") order by id;
--#
-- source: suite/json/t/array_index.test:759
explain select * from t1 force index(i1)
  where json_overlaps(f1->"$[*]", "[4,3,7]") order by id;
--#
-- source: suite/json/t/array_index.test:762
select count(*) from t1 force index(i1)
  where json_overlaps(f1->"$[*]", "[4,3,7]") order by id;
--#
-- source: suite/json/t/array_index.test:764
explain select count(*) from t1 force index(i1)
  where json_overlaps(f1->"$[*]", "[4,3,7]") order by id;
--#
-- source: suite/json/t/array_index.test:773
insert into t1(f1) values
      (cast('[1,3]' as json)), (cast(2 as json)), (cast('[3,3,4,4,7]' as json)),
      (cast(4 as json)), (cast('[0,5,7]' as json)), (cast(6 as json)),
      (cast(7 as json)), (cast('[8,4,3,5]' as json)), (cast('[5,6,7]' as json)),
      (cast('[9,2,7]' as json));
--#
-- source: suite/json/t/array_index.test:779
set @@optimizer_switch="mrr_cost_based=off";
--#
-- source: suite/json/t/array_index.test:787
insert into t values('[2,2,3]');
--#
-- source: suite/json/t/array_index.test:794
insert into t1(j) values("[ 1 ]") ;
--#
-- source: suite/json/t/array_index.test:803
create table t1 (j JSON DEFAULT( '["foobar"]' ));
--#
-- source: suite/json/t/array_index.test:811
insert into t1(j) values('["asdffggasdasdasdasd"]');
--#
-- source: suite/json/t/array_index.test:824
insert into t2(j) values('["asdffggasdasdasdasd"]');
--#
-- source: suite/json/t/array_index.test:827
create table t1(j json);
--#
-- source: suite/json/t/array_index.test:828
insert into t1 values (json_array(1,2,3));
--#
-- source: suite/json/t/array_index.test:829
insert into t1 values (json_array(1,2,3, null));
--#
-- source: suite/json/t/array_index.test:830
select * from t1 where json_overlaps(j->'$[*]', '[2,3,4]');
--#
-- source: suite/json/t/array_index.test:831
select * from t1 where json_overlaps(j->'$[*]', '[2,3,4, null]');
--#
-- source: suite/json/t/array_index.test:834
select * from t1 where json_overlaps(j->'$[*]', 'null');
--#
-- source: suite/json/t/array_index.test:835
explain select * from t1 where json_overlaps(j->'$[*]', 'null');
--#
-- source: suite/json/t/array_index.test:836
select * from t1 where json_overlaps(j->'$[*]', '[null]');
--#
-- source: suite/json/t/array_index.test:837
explain select * from t1 where json_overlaps(j->'$[*]', '[null]');
--#
-- source: suite/json/t/array_index.test:849
explain select * from t1 where json_overlaps(j->'$[*]', '[2,3,4, null]');
--#
-- source: suite/json/t/array_index.test:850
select * from t1 where json_overlaps(j->'$[*]', '[2,3,4, "asd"]');
--#
-- source: suite/json/t/array_index.test:851
explain select * from t1 where json_overlaps(j->'$[*]', '[2,3,4, "asd"]');
--#
-- source: suite/json/t/array_index.test:853
explain select * from t1 where json_overlaps(j->'$[*]', '{"a":1}');
--#
-- source: suite/json/t/array_index.test:854
explain select * from t1 where json_contains(j->'$[*]', '{"a":1}');
--#
-- source: suite/json/t/array_index.test:863
insert into t1(j3) values(cast('[ 1,2,3,4 ]' as json));
--#
-- source: suite/json/t/array_index.test:864
insert into t1(j2, j3) select j2, j3 from t1;
--#
-- source: suite/json/t/array_index.test:869
explain select count(*) from t1 force index(mv_idx_unsigned);
--#
-- source: suite/json/t/array_index.test:879
alter table t1 add column ttt int, algorithm = copy;
--#
-- source: suite/json/t/array_index.test:884
set @save_mode= @@sql_mode;
--#
-- source: suite/json/t/array_index.test:887
insert into t1 values(json_array(cast('2018-01-03' as date),
  cast( '2018-01-01' as date)));
--#
-- source: suite/json/t/array_index.test:896
set @@sql_mode= @save_mode;
--#
-- source: suite/json/t/array_index.test:917
INSERT INTO t1(f1) VALUES(CAST('["abc"]' AS JSON));
--#
-- source: suite/json/t/array_index.test:918
INSERT INTO t1(f1) VALUES(CAST('["abc "]' AS JSON));
--#
-- source: suite/json/t/array_index.test:948
INSERT INTO t1(j) VALUES ('[2,2,2]');
--#
-- source: suite/json/t/array_index.test:949
SELECT * FROM t1 WHERE JSON_OVERLAPS(CAST('[2,2]' AS JSON), j->'$[*]');
--#
-- source: suite/json/t/array_index.test:950
EXPLAIN SELECT * FROM t1 WHERE JSON_OVERLAPS(CAST('[2,2]' AS JSON), j->'$[*]');
--#
-- source: suite/json/t/array_index.test:956
CREATE TABLE t1 ( col_int INT) ;
--#
-- source: suite/json/t/array_index.test:970
INSERT INTO t1 VALUES ('i','[0]'), ('E','[0]'), ('l','[0]');
--#
-- source: suite/json/t/array_index.test:971
SELECT col_key FROM t1 WHERE
  (JSON_OVERLAPS(CAST(9444 AS JSON),col_jsn->'$[*]')) OR col_key = 't';
--#
-- source: suite/json/t/array_index.test:973
EXPLAIN SELECT col_key FROM t1 WHERE
  (JSON_OVERLAPS(CAST(9444 AS JSON),col_jsn->'$[*]')) OR col_key = 't';
--#
-- source: suite/json/t/array_index.test:980
CREATE TABLE C1 (
  pk int(11) NOT NULL AUTO_INCREMENT KEY,
  col_int int(11) DEFAULT NULL) ;
--#
-- source: suite/json/t/array_index.test:983
INSERT INTO C1 VALUES (1,2);
--#
-- source: suite/json/t/array_index.test:990
DROP TABLE C1;
--#
-- source: suite/json/t/array_index.test:1001
INSERT INTO t1 VALUES (NULL,'[1]'), (4,'[1]'), (1,'[2]');
--#
-- source: suite/json/t/array_index.test:1003
CREATE TABLE t2(col_int int(11));
--#
-- source: suite/json/t/array_index.test:1005
INSERT INTO t2 VALUES (1), (2), (3), (11), (12);
--#
-- source: suite/json/t/array_index.test:1030
INSERT INTO c1 VALUES (266852963,'[[1835802859, 1212466474, 1958770846],
[140577309, 37575131, 1480381571, 1610621995], ["6PivylM", "D4MJJ1N", "M0KX",
"0ELw", "sIgqeN", "HHOzYx8vo", "u7htig76J0", "SVd7N"], [1, 0, 0, 1],
["2027-03-28 09:30:48", "1981-12-19 07:23:59"], ["1992-02-21"], ["04:08:11",
"03:14:43", "16:15:47", "08:35:02", "01:54:19", "12:23:50", "23:19:54",
"03:19:05", "06:20:09"]]'),(827337874,'[[-289358475], [1365589563,
1136730961, 1355533008, 623792249, 1492351200], ["quU8k89", "b", "5",
"qUCBav5wm", "4qw", "48esnGIpJz", "OHFde8", "MvWemE3ON", "kfWRfhif"], [0],
["2029-08-21 11:07:49", "2010-12-30 13:23:27", "1982-08-13 20:37:26"],
["2003-08-19", "1996-06-18", "2010-12-29", "2023-02-26", "1994-03-09"],
["23:05:01"]]'),(1335355510,'[[-565849481, -24516610, -2120954195,
1161359986, -1413651589], [], ["G", "G", "G", "2h", "AjfPYjosm", "gq", "qwX",
"iap94E", "S", "BHLb3XfcD", "kyJSC"], [1, 1, 1, 1, 1, 1],
["2021-11-20 06:14:11"], ["1998-01-19", "2025-01-28", "2036-12-07",
"1992-01-10",
"1992-02-13", "2000-10-31", "1976-10-16", "1988-01-15"], ["07:24:55",
"18:26:39", "01:03:31", "10:01:50", "10:32:40"]]'),(717723030,'[[721357711,
443763172, 1346794776, 1228470359, 810183154, 1544293472, 182301524],
[1274610824, 1044052482, 1788179665, 1649506330, 969248599, 1368415902,
15095787], ["65h", "zCOtWhY", "vtIr", "9", "b7vckqds", "3RGQx", "jW1",
"r0CqU"], [1, 0, 1, 1, 1], ["2010-02-23 02:29:37", "2011-07-17 16:44:14",
"1987-08-17 03:47:04", "2012-05-24 09:09:40"], ["1997-01-12", "1992-10-26",
"1975-05-29", "1988-05-02", "1984-07-24", "2001-06-21"], ["01:16:30",
"12:10:12", "16:52:37", "11:15:48"]]'),(-1455798357,'[[1160950873,
-1845559138, -591619735], [1947296343, 1928779367, 2046082843, 1714804343,
1903096605, 230458028], ["8j8RNBGsci", "QWU2x", "b4a7", "uIcTSlagrr",
"rpCiT2w"], [0, 1, 1], ["1971-10-25 17:55:12", "2021-04-07 00:09:33",
"2015-06-11 05:08:07", "1981-08-25 16:50:38", "2035-10-19 05:23:43"],
["2016-03-08", "2034-05-14", "2026-11-18", "1988-12-08", "2027-03-26",
"2003-05-09"], ["01:45:07", "08:13:35",
"22:51:45"]]'),(-205841342,'[[-286383407, -2132945193, -1440807096,
712069046], [329306555, 927040824, 397088016, 951650479, 1320369164,
2135904858], ["d0", "lG2", "uY", "6K9"], [1, 0, 0, 0, 1, 1],
["1980-03-14 17:42:17", "2009-05-12 20:16:27", "1991-10-09 13:20:26",
"1973-08-03 01:28:46", "2027-02-28 14:26:25", "2014-07-24 05:46:40",
"2035-04-30 15:17:48"], [], ["06:32:03"]]');
--#
-- source: suite/json/t/array_index.test:1066
analyze table c1;
--#
-- source: suite/json/t/array_index.test:1068
SELECT  col_int FROM c1  WHERE
  (JSON_CONTAINS( col_jsonn-> '$[2][*]' , JSON_ARRAY( '2030-11-16' ) ) ) OR
  JSON_OVERLAPS(JSON_ARRAY('12:38:26', '17:42:23'), col_jsonn->'$[6][*]');
--#
-- source: suite/json/t/array_index.test:1071
EXPLAIN SELECT  col_int FROM c1  WHERE
  (JSON_CONTAINS( col_jsonn-> '$[2][*]' , JSON_ARRAY( '2030-11-16' ) ) ) OR
  JSON_OVERLAPS(JSON_ARRAY('12:38:26', '17:42:23'), col_jsonn->'$[6][*]');
--#
-- source: suite/json/t/array_index.test:1074
DROP TABLE c1;
--#
-- source: suite/json/t/array_index.test:1079
CREATE TABLE a (pk integer auto_increment key, col_varchar_key varchar(1));
--#
-- source: suite/json/t/array_index.test:1080
CREATE TABLE c (pk integer auto_increment key, col_varchar varchar(1) ,
                col_varchar_key varchar(1));
--#
-- source: suite/json/t/array_index.test:1083
ALTER TABLE a ADD COLUMN col_jsonn JSON;
--#
-- source: suite/json/t/array_index.test:1087
ALTER TABLE c ADD COLUMN col_jsonn JSON;
--#
-- source: suite/json/t/array_index.test:1095
analyze table c;
--#
-- source: suite/json/t/array_index.test:1098
SELECT alias1 . pk AS   field1 , alias2 . pk AS   field3
FROM ( c AS alias1 LEFT JOIN c AS alias2
  ON ( alias1 . col_varchar = alias2 . col_varchar_key  ) )
WHERE (
  EXISTS ( ( SELECT   sq2_alias2 .  col_varchar_key AS sq2_field1
  FROM a AS sq2_alias2
  WHERE JSON_OVERLAPS(CAST('TOoqLsu' AS JSON),sq2_alias2.col_jsonn->'$[*]'))))
  AND ( alias1 . pk = alias2 . pk AND alias1 . pk = 8 );
--#
-- source: suite/json/t/array_index.test:1107
SELECT alias1 . pk AS   field1 , alias2 . pk AS   field3
FROM ( c AS alias1 LEFT JOIN c AS alias2
  ON ( alias1 . col_varchar = alias2 . col_varchar_key  ) )
WHERE (
  EXISTS ( ( SELECT   sq2_alias2 .  col_varchar_key AS sq2_field1
  FROM a AS sq2_alias2
  WHERE JSON_OVERLAPS(CAST('"TOoqLsu"' AS JSON),sq2_alias2.col_jsonn->'$[*]'))))
  AND ( alias1 . pk = alias2 . pk AND alias1 . pk = 8 );
--#
-- source: suite/json/t/array_index.test:1116
EXPLAIN SELECT alias1 . pk AS   field1 , alias2 . pk AS   field3
FROM ( c AS alias1 LEFT JOIN c AS alias2
  ON ( alias1 . col_varchar = alias2 . col_varchar_key  ) )
WHERE (
  EXISTS ( ( SELECT   sq2_alias2 .  col_varchar_key AS sq2_field1
  FROM a AS sq2_alias2
  WHERE JSON_OVERLAPS(CAST('"TOoqLsu"' AS JSON),sq2_alias2.col_jsonn->'$[*]'))))
  AND ( alias1 . pk = alias2 . pk AND alias1 . pk = 8 );
--#
-- source: suite/json/t/array_index.test:1125
DROP TABLE a,c;
--#
-- source: suite/json/t/array_index.test:1131
insert into t values ('[1,"1"]');
--#
-- source: suite/json/t/array_index.test:1132
select * from t where json_overlaps('["1",1]', j->'$[*]');
--#
-- source: suite/json/t/array_index.test:1133
explain select * from t where json_overlaps('["1",1]', j->'$[*]');
--#
-- source: suite/json/t/array_index.test:1141
CREATE TABLE t2 (pk INT primary key, col_jsonn JSON);
--#
-- source: suite/json/t/array_index.test:1144
SELECT JSON_OVERLAPS( '0' , t1. col_jsonn-> '$[0][*]' ) FROM t1 LEFT JOIN t2
ON t1.pk = JSON_OVERLAPS( 'OJNRaUr' , JSON_ARRAY( 'Q' , 'qX' ) ) WHERE t2 .
pk = 1;
--#
-- source: suite/json/t/array_index.test:1152
CREATE TABLE t1 (doc JSON,_id VARBINARY(32)
GENERATED ALWAYS AS (JSON_UNQUOTE(JSON_EXTRACT(doc, '$._id'))) STORED PRIMARY
KEY);
--#
-- source: suite/json/t/array_index.test:1163
INSERT INTO t1 (doc) VALUES
('{"dateField":["2019-1-1","2019-2-1","2019-3-1"],
  "datetimeField":["2019-12-29 23:59:59","2019-12-30 23:59:59",
    "2019-12-31 23:59:59"],
  "timeField":["10:10","11:10","12:10"],
  "_id": "00005cd4075c0000000000000087"}'),
('{"dateField":["2019-1-2","2019-2-2","2019-3-2"],
  "datetimeField":["2018-12-29 23:59:59","2018-12-30 23:59:59",
    "2018-12-31 23:59:59"],
  "timeField":["10:11","11:11","12:11"],
  "_id": "00005cd4075c0000000000000088"}'),
('{"dateField":["2019-1-3","2019-2-3","2019-3-3"],
  "datetimeField":["2017-12-29 23:59:59","2017-12-30 23:59:59",
    "2017-12-31 23:59:59"],
  "timeField":["10:12","11:12","12:12"],
  "_id": "00005cd4075c0000000000000089"}');
--#
-- source: suite/json/t/array_index.test:1181
SELECT doc->'$.dateField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.dateField',JSON_QUOTE('2019-2-1'));
--#
-- source: suite/json/t/array_index.test:1184
SELECT doc->'$.dateField' FROM t1 IGNORE KEY(dateArrayIndex) WHERE
JSON_CONTAINS(doc->'$.dateField',JSON_QUOTE('2019-2-1'));
--#
-- source: suite/json/t/array_index.test:1188
SELECT doc->'$.dateField' FROM t1 IGNORE KEY(dateArrayIndex) WHERE
JSON_CONTAINS(doc->'$.dateField', CAST(CAST('2019-2-1' AS DATE) AS JSON));
--#
-- source: suite/json/t/array_index.test:1191
EXPLAIN SELECT doc->'$.dateField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.dateField',JSON_QUOTE('2019-2-1'));
--#
-- source: suite/json/t/array_index.test:1194
SELECT doc->'$.dateField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.dateField',JSON_ARRAY('2019-2-1','2019-3-1'));
--#
-- source: suite/json/t/array_index.test:1197
EXPLAIN SELECT doc->'$.dateField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.dateField',JSON_ARRAY('2019-2-1','2019-3-1'));
--#
-- source: suite/json/t/array_index.test:1219
SELECT doc->'$.datetimeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.datetimeField',JSON_QUOTE('2017-12-29 23:59:59'));
--#
-- source: suite/json/t/array_index.test:1222
SELECT doc->'$.datetimeField' FROM t1 IGNORE KEY(datetimeArrayIndex) WHERE
JSON_CONTAINS(doc->'$.datetimeField',JSON_QUOTE('2017-12-29 23:59:59'));
--#
-- source: suite/json/t/array_index.test:1226
SELECT doc->'$.datetimeField' FROM t1 IGNORE KEY(datetimeArrayIndex) WHERE
JSON_CONTAINS(doc->'$.datetimeField',
 CAST(CAST('2017-12-29 23:59:59' AS DATETIME) AS JSON));
--#
-- source: suite/json/t/array_index.test:1230
EXPLAIN SELECT doc->'$.datetimeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.datetimeField',JSON_QUOTE('2017-12-29 23:59:59'));
--#
-- source: suite/json/t/array_index.test:1233
SELECT doc->'$.datetimeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.datetimeField',
  JSON_ARRAY('2017-12-29 23:59:59','2017-12-30 23:59:59'));
--#
-- source: suite/json/t/array_index.test:1237
EXPLAIN SELECT doc->'$.datetimeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.datetimeField',
  JSON_ARRAY('2017-12-29 23:59:59','2017-12-30 23:59:59'));
--#
-- source: suite/json/t/array_index.test:1254
SELECT doc->'$.timeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.timeField',JSON_QUOTE('11:11'));
--#
-- source: suite/json/t/array_index.test:1257
SELECT doc->'$.timeField' FROM t1 IGNORE KEY(timeArrayIndex) WHERE
JSON_CONTAINS(doc->'$.timeField',JSON_QUOTE('11:11'));
--#
-- source: suite/json/t/array_index.test:1261
SELECT doc->'$.timeField' FROM t1 IGNORE KEY(timeArrayIndex) WHERE
JSON_CONTAINS(doc->'$.timeField', CAST(CAST('11:11' AS TIME) AS JSON));
--#
-- source: suite/json/t/array_index.test:1264
EXPLAIN SELECT doc->'$.timeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.timeField',JSON_QUOTE('11:11'));
--#
-- source: suite/json/t/array_index.test:1267
SELECT doc->'$.timeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.timeField',JSON_ARRAY('11:11','12:11'));
--#
-- source: suite/json/t/array_index.test:1270
EXPLAIN SELECT doc->'$.timeField' FROM t1 WHERE
JSON_CONTAINS(doc->'$.timeField',JSON_ARRAY('11:11','12:11'));
--#
-- source: suite/json/t/array_index.test:1287
CREATE TABLE t(i INT, j JSON);
--#
-- source: suite/json/t/array_index.test:1291
SELECT * FROM t WHERE j->'$' = '2019-1-1';
--#
-- source: suite/json/t/array_index.test:1293
SELECT * FROM t WHERE j->'$' = '2019-01-1';
--#
-- source: suite/json/t/array_index.test:1294
CREATE INDEX idx ON t((CAST(j->'$' AS DATE)));
--#
-- source: suite/json/t/array_index.test:1299
ALTER TABLE t DROP INDEX idx;
--#
-- source: suite/json/t/array_index.test:1303
SELECT * FROM t WHERE j->'$' = '1:1';
--#
-- source: suite/json/t/array_index.test:1305
SELECT * FROM t WHERE j->'$' = '1:01';
--#
-- source: suite/json/t/array_index.test:1306
CREATE INDEX idx ON t((CAST(j->'$' AS TIME)));
--#
-- source: suite/json/t/array_index.test:1324
SELECT * FROM performance_schema.memory_summary_global_by_event_name
WHERE event_name = 'memory/sql/JSON' AND
      (count_alloc <> count_free OR
       sum_number_of_bytes_alloc <> sum_number_of_bytes_free);
--#
-- source: suite/json/t/array_index.test:1333
ALTER TABLE t1 CONVERT TO CHARACTER SET latin1;
--#
-- source: suite/json/t/array_index.test:1342
INSERT INTO t(vc) VALUES ('[1,2,3]'), ('[2,3,4]'), ('[3,4,5]'), ('[4,5,6]');
--#
-- source: suite/json/t/array_index.test:1348
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE JSON_OVERLAPS('[2,3]', j);
--#
-- source: suite/json/t/array_index.test:1350
SELECT * FROM t WHERE JSON_OVERLAPS('[2,3]', j);
--#
-- source: suite/json/t/array_index.test:1353
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE JSON_CONTAINS(j, '[2,3]');
--#
-- source: suite/json/t/array_index.test:1355
SELECT * FROM t WHERE JSON_CONTAINS(j, '[2,3]');
--#
-- source: suite/json/t/array_index.test:1365
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE JSON_OVERLAPS('[2,3]', vc);
--#
-- source: suite/json/t/array_index.test:1367
SELECT * FROM t WHERE JSON_OVERLAPS('[2,3]', vc);
--#
-- source: suite/json/t/array_index.test:1370
EXPLAIN FORMAT=TREE SELECT * FROM t WHERE JSON_CONTAINS(vc, '[2,3]');
--#
-- source: suite/json/t/array_index.test:1372
SELECT * FROM t WHERE JSON_CONTAINS(vc, '[2,3]');
--#
-- source: suite/json/t/array_index.test:1394
INSERT INTO t1 VALUES ('foo', '["aa", "bb"]'), ('bar', '["xx", "yy"]');
--#
-- source: suite/json/t/array_index.test:1399
EXPLAIN SELECT * FROM t1 WHERE json_contains(f2, '"xx"');
--#
-- source: suite/json/t/array_index.test:1400
EXPLAIN SELECT * FROM t1 WHERE json_overlaps(f2, '["xx", "zz"]');
--#
-- source: suite/json/t/array_index.test:1403
EXPLAIN SELECT * FROM v1 WHERE json_contains(f2, '"xx"');
--#
-- source: suite/json/t/array_index.test:1404
EXPLAIN SELECT * FROM v1 WHERE json_overlaps(f2, '["xx", "zz"]');
--#
-- source: suite/json/t/array_index.test:1425
SELECT * FROM t1 WHERE json_contains(f2, '"xx"');
--#
-- source: suite/json/t/array_index.test:1426
SELECT * FROM t1 WHERE json_overlaps(f2, '["xx", "zz"]');
--#
-- source: suite/json/t/array_index.test:1429
SELECT * FROM v1 WHERE json_contains(f2, '"xx"');
--#
-- source: suite/json/t/array_index.test:1430
SELECT * FROM v1 WHERE json_overlaps(f2, '["xx", "zz"]');
--#
-- source: suite/json/t/array_index.test:1447
PREPARE stmt FROM 'EXPLAIN SELECT * FROM t1 WHERE ? MEMBER OF (f2)';
--#
-- source: suite/json/t/array_index.test:1448
SET @a='xx';
--#
-- source: suite/json/t/array_index.test:1451
PREPARE stmt FROM 'EXPLAIN SELECT * FROM t1 WHERE json_contains(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1452
SET @a='"xx"';
--#
-- source: suite/json/t/array_index.test:1455
PREPARE stmt FROM 'EXPLAIN SELECT * FROM t1 WHERE json_overlaps(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1456
SET @a='["xx", "cc"]';
--#
-- source: suite/json/t/array_index.test:1459
PREPARE stmt FROM 'EXPLAIN SELECT * FROM v1 WHERE ? MEMBER OF (f2)';
--#
-- source: suite/json/t/array_index.test:1463
PREPARE stmt FROM 'EXPLAIN SELECT * FROM v1 WHERE json_contains(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1467
PREPARE stmt FROM 'EXPLAIN SELECT * FROM v1 WHERE json_overlaps(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1471
PREPARE stmt FROM '
EXPLAIN
SELECT *
FROM t1, JSON_TABLE(f2, \'$[*]\'
                    COLUMNS(i FOR ORDINALITY, id VARCHAR(50) PATH \'$\')) AS ids
WHERE ? MEMBER OF (f2)';
--#
-- source: suite/json/t/array_index.test:1480
PREPARE stmt FROM '
EXPLAIN
SELECT *
FROM t1, JSON_TABLE(f2, \'$[*]\'
                    COLUMNS(i FOR ORDINALITY, id VARCHAR(50) PATH \'$\')) AS ids
WHERE json_contains(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1489
PREPARE stmt FROM '
EXPLAIN
SELECT *
FROM t1, JSON_TABLE(f2, \'$[*]\'
                    COLUMNS(i FOR ORDINALITY, id VARCHAR(50) PATH \'$\')) AS ids
WHERE json_overlaps(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1498
PREPARE stmt FROM 'SELECT * FROM t1 WHERE ? MEMBER OF (f2)';
--#
-- source: suite/json/t/array_index.test:1502
PREPARE stmt FROM 'SELECT * FROM t1 WHERE json_contains(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1506
PREPARE stmt FROM 'SELECT * FROM t1 WHERE json_overlaps(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1510
PREPARE stmt FROM 'SELECT * FROM v1 WHERE ? MEMBER OF (f2)';
--#
-- source: suite/json/t/array_index.test:1514
PREPARE stmt FROM 'SELECT * FROM v1 WHERE json_contains(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1518
PREPARE stmt FROM 'SELECT * FROM v1 WHERE json_overlaps(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1522
PREPARE stmt FROM '
SELECT *
FROM t1, JSON_TABLE(f2, \'$[*]\'
                    COLUMNS(i FOR ORDINALITY, id VARCHAR(50) PATH \'$\')) AS ids
WHERE ? MEMBER OF (f2)';
--#
-- source: suite/json/t/array_index.test:1530
PREPARE stmt FROM '
SELECT *
FROM t1, JSON_TABLE(f2, \'$[*]\'
                    COLUMNS(i FOR ORDINALITY, id VARCHAR(50) PATH \'$\')) AS ids
WHERE json_contains(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1538
PREPARE stmt FROM '
SELECT *
FROM t1, JSON_TABLE(f2, \'$[*]\'
                    COLUMNS(i FOR ORDINALITY, id VARCHAR(50) PATH \'$\')) AS ids
WHERE json_overlaps(f2, ?)';
--#
-- source: suite/json/t/array_index.test:1548
EXPLAIN
SELECT * FROM t1 WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"');
--#
-- source: suite/json/t/array_index.test:1551
EXPLAIN
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') AND json_overlaps(f2, '["yy", "zz"]');
--#
-- source: suite/json/t/array_index.test:1558
EXPLAIN
SELECT * FROM v1 WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"');
--#
-- source: suite/json/t/array_index.test:1561
EXPLAIN
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') AND json_overlaps(f2, '["yy", "zz"]');
--#
-- source: suite/json/t/array_index.test:1589
EXPLAIN
SELECT *
FROM t1
WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"') AND f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1594
EXPLAIN
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') AND
      json_overlaps(f2, '["yy", "zz"]') AND
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1606
EXPLAIN
SELECT *
FROM v1
WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"') AND f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1611
EXPLAIN
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') AND
      json_overlaps(f2, '["yy", "zz"]') AND
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1640
SELECT * FROM t1 WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"');
--#
-- source: suite/json/t/array_index.test:1642
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') AND json_overlaps(f2, '["yy", "zz"]');
--#
-- source: suite/json/t/array_index.test:1648
SELECT * FROM v1 WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"');
--#
-- source: suite/json/t/array_index.test:1650
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') AND json_overlaps(f2, '["yy", "zz"]');
--#
-- source: suite/json/t/array_index.test:1673
SELECT *
FROM t1
WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"') AND f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1677
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') AND
      json_overlaps(f2, '["yy", "zz"]') AND
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1687
SELECT *
FROM v1
WHERE json_contains(f2, '"xx"') AND json_contains(f2, '"yy"') AND f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1691
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') AND
      json_overlaps(f2, '["yy", "zz"]') AND
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1715
EXPLAIN SELECT * FROM t1 WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"');
--#
-- source: suite/json/t/array_index.test:1716
EXPLAIN SELECT * FROM t1 WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]');
--#
-- source: suite/json/t/array_index.test:1718
EXPLAIN SELECT * FROM v1 WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"');
--#
-- source: suite/json/t/array_index.test:1720
EXPLAIN
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]');
--#
-- source: suite/json/t/array_index.test:1744
INSERT INTO t1 VALUES
 ('k1', '["v1"]'), ('k2', '["v2"]'), ('k3', '["v3"]'),
 ('k4', '["v4"]'), ('k5', '["v5"]'), ('k6', '["v6"]'),
 ('k7', '["v7"]'), ('k8', '["v8"]'), ('k9', '["v9"]');
--#
-- source: suite/json/t/array_index.test:1756
EXPLAIN
SELECT *
FROM t1
WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"') OR f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1761
EXPLAIN
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]') OR
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1772
EXPLAIN
SELECT *
FROM v1
WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"') OR f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1777
EXPLAIN
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]') OR
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1803
SELECT * FROM t1 WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"');
--#
-- source: suite/json/t/array_index.test:1805
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]');
--#
-- source: suite/json/t/array_index.test:1810
SELECT * FROM v1 WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"');
--#
-- source: suite/json/t/array_index.test:1812
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]');
--#
-- source: suite/json/t/array_index.test:1833
SELECT *
FROM t1
WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"') OR f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1837
SELECT *
FROM t1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]') OR
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1844
SELECT *
FROM v1
WHERE json_contains(f2, '"xx"') OR json_contains(f2, '"zz"') OR f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1848
SELECT *
FROM v1
WHERE json_overlaps(f2, '["xx", "zz"]') OR json_overlaps(f2, '["zz"]') OR
      f1 = 'bar';
--#
-- source: suite/json/t/array_index.test:1880
INSERT INTO t VALUES (
'[{"name": "abc", "date": "2021-01-01"}, {"name": "def", "date": "2021-01-02"},
  {"name": "ghi", "date": "2021-01-03"}, {"name": "jkl", "date": "2021-01-04"}]'
);
--#
-- source: suite/json/t/array_index.test:1888
EXPLAIN FORMAT=TREE
SELECT * FROM t
WHERE JSON_OVERLAPS(doc->'$[*].name', '["abc", "xyz"]');
--#
-- source: suite/json/t/array_index.test:1893
EXPLAIN FORMAT=TREE
SELECT * FROM t
WHERE JSON_OVERLAPS(doc->'$[*].date', '["2020-01-01", "2021-01-01"]');
--#
-- source: suite/json/t/array_index.test:1906
INSERT INTO test VALUES (1,'[1, 2, 3, 4]');
--#
-- source: suite/json/t/array_index.test:1907
INSERT INTO test VALUES (2,'[4, 5, 6, 7]');
--#
-- source: suite/json/t/array_index.test:1908
INSERT INTO test VALUES (3,'[7, 8, 9, 1]');
--#
-- source: suite/json/t/array_index.test:1909
INSERT INTO test VALUES (4,'[9, 1, 2, 3]');
--#
-- source: suite/json/t/array_index.test:1910
INSERT INTO test VALUES (5,'[3, 4, 5, 6]');
--#
-- source: suite/json/t/array_index.test:1911
INSERT INTO test VALUES (6,'[6, 7, 8, 9]');
--#
-- source: suite/json/t/array_index.test:1912
ANALYZE TABLE test;
--#
-- source: suite/json/t/array_index.test:1926
INSERT INTO test VALUES (1, '["10"]'),
                        (2, '["9"]'),
                        (3, '["8", "10", "25"]'),
                        (4, '["7", "15" ,"3", "27"]'),
                        (5, '["6", "3", "10", "95"]'),
                        (6, '["5"]'),
                        (7, '["4"]'),
                        (8, '["3"]'),
                        (9, '["2"]'),
                        (10, '["1"]');
--#
-- source: suite/json/t/array_index.test:1954
INSERT t1 SET c1 = DEFAULT ;
--#
-- source: suite/json/t/array_index.test:1959
CREATE TABLE t2(vc VARCHAR(10), j JSON DEFAULT (vc));
--#
-- source: suite/json/t/array_index.test:1960
INSERT INTO t2(vc) VALUES ('[1,2,3]'), ('[2,3,4]'), ('[3,4,5]'), ('[4,5,6]');
--#
-- source: suite/json/t/array_index.test:1963
SELECT * from t2 WHERE CONVERT ( json_overlaps('1234', 42) , SIGNED INT ) ;
--#
-- source: suite/json/t/array_index.test:1972
CREATE TABLE t1 ( c1 INT );
--#
-- source: suite/json/t/array_index.test:1974
HANDLER t1 OPEN ;
--#
-- source: suite/json/t/array_index.test:1986
INSERT INTO t VALUES ('[1,2,3]'), ('[1]'), ('[2]'), ('[3]');
--#
-- source: suite/json/t/array_index.test:1987
INSERT INTO t SELECT '[]' FROM t;
--#
-- source: suite/json/t/array_index.test:2013
INSERT INTO t VALUES
(1, 2, '{"val":[1,2,3,4,5]}'), (2, 1, '{"val":[2,3,4,5]}'),
(3, 2, '{"val":[2]}'), (4, NULL, '{"val":[3,4,5]}'),
(5, 2, '{"val":[4,5]}'), (6, 3, '{"val":[1]}'),
(7, 4, '{"val":[2,3,4,5]}'),(9, NULL, '{"val":[3,4,5]}'),
(10, 4, '{"val":[4,5]}');
--#
-- source: suite/json/t/array_index.test:2049
INSERT INTO t1 VALUES (1, 'T2', 15, '[1, 3, 5, 7]');
--#
-- source: suite/json/t/array_index.test:2050
INSERT INTO t1 VALUES (2, 'T2', 25, '[10, 20, 30, 40]');
--#
-- source: suite/json/t/array_index.test:2051
INSERT INTO t1 VALUES (3, 'T2', 35, '[15, 25, 35, 45]');
--#
-- source: suite/json/t/array_index.test:2052
INSERT INTO t1 VALUES (4, 'T2', 45, '[100, 200, 300, 400]');
--#
-- source: suite/json/t/array_index.test:2053
INSERT INTO t1 VALUES (5, 'T2', 55, '[120, 220, 320, 420]');
--#
-- source: suite/json/t/array_index.test:2054
INSERT INTO t1 VALUES (6, 'T2', 65, '[140, 240, 340, 440]');
--#
-- source: suite/json/t/array_index.test:2055
INSERT INTO t1 VALUES (7, 'T2', 9, '[100, 200, 300, 400]');
--#
-- source: suite/json/t/array_index.test:2056
INSERT INTO t1 VALUES (8, 'T2', 9, '[100, 200, 300, 400]');
--#
-- source: suite/json/t/array_index.test:2057
INSERT INTO t1 VALUES (9, 'T2', 9, '[100, 200, 300, 400]');
--#
-- source: suite/json/t/array_index.test:2058
INSERT INTO t1 VALUES (10, 'T2', 9, '[100, 200, 300, 400]');
--#
-- source: suite/json/t/array_index.test:2071
SET @save_opt=@@optimizer_switch;
--#
-- source: suite/json/t/array_index.test:2072
SET @@optimizer_switch="mrr_cost_based=off";
--#
-- source: suite/json/t/array_index.test:2077
SET @@optimizer_switch=@save_opt;
--#
-- source: suite/json/t/array_index.test:2092
INSERT INTO `t1` VALUES (1,'[10]');
--#
-- source: suite/json/t/array_index.test:2093
INSERT INTO `t1` VALUES (2,'[10]');
--#
-- source: suite/json/t/array_index.test:2094
INSERT INTO `t1` VALUES (3,'[20]');
--#
-- source: suite/json/t/array_index.test:2095
INSERT INTO `t1` VALUES (4,'[30]');
--#
-- source: suite/json/t/array_index.test:2096
INSERT INTO `t1` VALUES (5,'[40]');
--#
-- source: suite/json/t/array_index.test:2097
INSERT INTO `t1` VALUES (6,'[50]');
--#
-- source: suite/json/t/array_index.test:2098
INSERT INTO `t1` VALUES (7,'[50]');
--#
-- source: suite/json/t/array_index.test:2099
INSERT INTO `t1` VALUES (8,'[50]');
--#
-- source: suite/json/t/array_index_debug.test:9
INSERT INTO t VALUES ('[1,2,3]');
--#
-- source: suite/json/t/array_index_debug.test:10
SET debug = '+d,show_hidden_columns';
--#
-- source: suite/json/t/array_index_debug.test:13
CREATE TABLE t_copy AS SELECT * FROM t;
--#
-- source: suite/json/t/array_index_debug.test:14
SET debug = '-d,show_hidden_columns';
--#
-- source: suite/json/t/json_agg.test:12
CREATE TABLE t1 (a int, k int, b VARCHAR(10)) CHARSET utf8mb4;
--#
-- source: suite/json/t/json_agg.test:13
INSERT INTO t1 VALUES
(1, 1, "alfa"),
(1, 2, null),
(2, 3, "doi"),
(1, 4, "unu"),
(3, 5, "trei"),
(4, 6, null),
(4, 7, null),
(1, 8, "one");
--#
-- source: suite/json/t/json_agg.test:28
SELECT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:30
SELECT SQL_BIG_RESULT  a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:31
SELECT SQL_SMALL_RESULT  a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:33
SELECT SQL_BUFFER_RESULT  a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:36
SELECT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:37
SELECT SQL_BIG_RESULT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:38
SELECT SQL_SMALL_RESULT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:39
SELECT SQL_BUFFER_RESULT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:41
PREPARE p1 FROM "SELECT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a";
--#
-- source: suite/json/t/json_agg.test:42
EXECUTE p1;
--#
-- source: suite/json/t/json_agg.test:44
deallocate prepare p1;
--#
-- source: suite/json/t/json_agg.test:46
PREPARE p3 FROM
"SELECT SQL_BUFFER_RESULT  a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a";
--#
-- source: suite/json/t/json_agg.test:48
EXECUTE p3;
--#
-- source: suite/json/t/json_agg.test:50
deallocate prepare p3;
--#
-- source: suite/json/t/json_agg.test:52
PREPARE p4 FROM "SELECT JSON_ARRAYAGG(b) FROM t1";
--#
-- source: suite/json/t/json_agg.test:53
EXECUTE p4;
--#
-- source: suite/json/t/json_agg.test:55
deallocate prepare p4;
--#
-- source: suite/json/t/json_agg.test:58
SELECT JSON_MERGE_PRESERVE(JSON_ARRAYAGG(b), '[true, false]') FROM t1;
--#
-- source: suite/json/t/json_agg.test:60
PREPARE p1 FROM
"SELECT a, JSON_MERGE_PRESERVE(JSON_ARRAYAGG(b), '[true, false]') FROM t1 GROUP BY a";
--#
-- source: suite/json/t/json_agg.test:67
PREPARE p4 FROM
"SELECT JSON_MERGE_PRESERVE(JSON_ARRAYAGG(b), '[true, false]') FROM t1";
--#
-- source: suite/json/t/json_agg.test:76
EXPLAIN SELECT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:77
EXPLAIN SELECT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:81
EXPLAIN FORMAT=json SELECT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:83
EXPLAIN FORMAT=json SELECT SQL_BIG_RESULT  a, JSON_ARRAYAGG(b)
FROM t1
GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:87
EXPLAIN FORMAT=json SELECT SQL_SMALL_RESULT  a, JSON_ARRAYAGG(b)
FROM t1
GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:91
EXPLAIN FORMAT=json SELECT SQL_BUFFER_RESULT  a, JSON_ARRAYAGG(b)
FROM t1
GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:96
EXPLAIN FORMAT=json SELECT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:98
EXPLAIN FORMAT=json SELECT SQL_BIG_RESULT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:100
EXPLAIN FORMAT=json SELECT SQL_SMALL_RESULT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:102
EXPLAIN FORMAT=json SELECT SQL_BUFFER_RESULT JSON_ARRAYAGG(b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:104
SELECT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: suite/json/t/json_agg.test:105
SELECT a, JSON_ARRAYAGG(b) as jarray
FROM t1
GROUP BY a
HAVING jarray= JSON_ARRAY("trei");
--#
-- source: suite/json/t/json_agg.test:115
SELECT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:117
SELECT JSON_OBJECTAGG(k, b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:120
PREPARE p1 FROM "SELECT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a";
--#
-- source: suite/json/t/json_agg.test:125
PREPARE p4 FROM "SELECT JSON_OBJECTAGG(k, b) FROM t1";
--#
-- source: suite/json/t/json_agg.test:130
SELECT a, JSON_MERGE_PRESERVE(JSON_OBJECTAGG(k, b), '[true, false]') FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:131
SELECT JSON_MERGE_PRESERVE(JSON_OBJECTAGG(k, b), '[true, false]') FROM t1;
--#
-- source: suite/json/t/json_agg.test:133
PREPARE p1 FROM
"SELECT a, JSON_MERGE_PRESERVE(JSON_OBJECTAGG(k, b), '[true, false]')
FROM t1
GROUP BY a";
--#
-- source: suite/json/t/json_agg.test:142
PREPARE p4 FROM
"SELECT JSON_MERGE_PRESERVE(JSON_OBJECTAGG(k, b), '[true, false]') FROM t1";
--#
-- source: suite/json/t/json_agg.test:150
EXPLAIN SELECT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:151
EXPLAIN SELECT JSON_OBJECTAGG(k, b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:154
EXPLAIN FORMAT=json SELECT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:156
EXPLAIN FORMAT=json SELECT JSON_OBJECTAGG(k, b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:158
SELECT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a WITH ROLLUP;
--#
-- source: suite/json/t/json_agg.test:159
SELECT a, JSON_OBJECTAGG(k, b) as jobject
FROM t1
GROUP BY a
HAVING jobject = JSON_OBJECT(3, "doi");
--#
-- source: suite/json/t/json_agg.test:168
SELECT a, JSON_ARRAYAGG(null) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:169
SELECT JSON_ARRAYAGG(null) FROM t1;
--#
-- source: suite/json/t/json_agg.test:171
SELECT a, JSON_OBJECTAGG(k, null) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:172
SELECT JSON_OBJECTAGG(k, null) FROM t1;
--#
-- source: suite/json/t/json_agg.test:176
SELECT a, JSON_OBJECTAGG(null, b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:179
SELECT JSON_OBJECTAGG(null, b) FROM t1;
--#
-- source: suite/json/t/json_agg.test:188
EXPLAIN format=json SELECT (SELECT 1 FROM t WHERE JSON_ARRAYAGG(1 IN (SELECT 1 FROM t)));
--#
-- source: suite/json/t/json_agg.test:189
SELECT (SELECT 1 FROM t WHERE JSON_ARRAYAGG(1 IN (SELECT 1 FROM t)));
--#
-- source: suite/json/t/json_agg.test:199
SELECT JSON_ARRAYAGG((SELECT 1, 1));
--#
-- source: suite/json/t/json_agg.test:207
SELECT JSON_ARRAYAGG(ST_PointFromText('POINT(10 10)')) FROM t2;
--#
-- source: suite/json/t/json_agg.test:214
SELECT (SELECT JSON_ARRAYAGG(COUNT(a)) FROM t2)  FROM t1;
--#
-- source: suite/json/t/json_agg.test:233
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT, x INT);
--#
-- source: suite/json/t/json_agg.test:234
INSERT INTO t(x) VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10);
--#
-- source: suite/json/t/json_agg.test:235
INSERT INTO t(x) SELECT t1.x from t t1, t t2, t t3;
--#
-- source: suite/json/t/json_agg.test:240
SELECT JSON_ARRAYAGG(x) FROM t;
--#
-- source: suite/json/t/json_agg.test:241
SELECT JSON_OBJECTAGG(id, x) FROM t;
--#
-- source: suite/json/t/json_agg.test:242
SELECT id % 2 AS i, JSON_ARRAYAGG(x) FROM t GROUP BY i;
--#
-- source: suite/json/t/json_agg.test:243
SELECT id % 2 AS i, JSON_OBJECTAGG(id, x) FROM t GROUP BY i;
--#
-- source: suite/json/t/json_agg.test:263
CREATE TABLE C(col_int int);
--#
-- source: suite/json/t/json_agg.test:264
CREATE TABLE CC(col_int int);
--#
-- source: suite/json/t/json_agg.test:265
INSERT INTO CC VALUES (1),(2),(3);
--#
-- source: suite/json/t/json_agg.test:284
CREATE TABLE BB (pk INT AUTO_INCREMENT PRIMARY KEY, col_varchar_key VARCHAR(1));
--#
-- source: suite/json/t/json_agg.test:285
INSERT INTO BB VALUES(1,'a');
--#
-- source: suite/json/t/json_agg.test:288
SELECT (SELECT JSON_ARRAYAGG(`pk`) FROM BB as t1
        WHERE t1.`col_varchar_key` <> t2.`col_varchar_key`) AS field2
FROM BB as t2
GROUP BY field2;
--#
-- source: suite/json/t/json_agg.test:294
SELECT (SELECT JSON_ARRAYAGG(`pk`) FROM BB as t1
        WHERE t1.`col_varchar_key` = t2.`col_varchar_key`) AS field2
FROM BB as t2
GROUP BY field2;
--#
-- source: suite/json/t/json_agg.test:306
CREATE TABLE C (col_int int);
--#
-- source: suite/json/t/json_agg.test:307
INSERT INTO C VALUES  (1);
--#
-- source: suite/json/t/json_agg.test:309
SELECT *
FROM C WHERE col_int < (SELECT JSON_ARRAYAGG(col_int) FROM C )
ORDER BY col_int ;
--#
-- source: suite/json/t/json_agg.test:321
CREATE TABLE CC(col_varchar_key varchar(1));
--#
-- source: suite/json/t/json_agg.test:322
INSERT INTO CC VALUES ('a');
--#
-- source: suite/json/t/json_agg.test:324
SELECT JSON_ARRAYAGG(col_varchar_key) AS field1 FROM CC HAVING field1 > 9;
--#
-- source: suite/json/t/json_agg.test:326
SELECT JSON_OBJECTAGG(col_varchar_key, col_varchar_key) AS field1 FROM  CC
HAVING (field1 <> 'a' AND field1 != 'e');
--#
-- source: suite/json/t/json_agg.test:335
CREATE TABLE tg (g1 int, g2 int, k int, b VARCHAR(10));
--#
-- source: suite/json/t/json_agg.test:336
INSERT INTO tg VALUES
(1, 1, 1, "alfa"),
(1, 2, 2, null),
(2, 3, 3, "doi"),
(1, 1, 4, "unu"),
(3, 2, 5, "trei"),
(4, 3, 6, null),
(4, 1, 7, null),
(1, 2, 8, "one");
--#
-- source: suite/json/t/json_agg.test:347
SELECT g1, g2, JSON_ARRAYAGG(g2) FROM tg GROUP BY g1, g2 with rollup;
--#
-- source: suite/json/t/json_agg.test:348
SELECT g1, g2, JSON_OBJECTAGG(k, g1) FROM tg GROUP BY g1, g2 with rollup;
--#
-- source: suite/json/t/json_agg.test:351
CREATE TABLE tg3 (g1 int, g2 int, g3 int, k int, b VARCHAR(10));
--#
-- source: suite/json/t/json_agg.test:352
INSERT INTO tg3 VALUES
(1, 1, 1, 1, "1.1.1"),
(1, 1, 2, 2, "1.1.2"),
(1, 1, 3, 3, "1.1.3"),
(1, 2, 1, 4, "1.2.1"),
(1, 2, 2, 5, "1.2.2"),
(1, 2, 3, 6, "1.2.3"),
(1, 3, 1, 7, "1.3.1"),
(1, 3, 2, 8, "1.3.2"),
(1, 3, 3, 9, "1.3.3"),
(2, 1, 1, 10, "2.1.1"),
(2, 1, 2, 11, "2.1.2"),
(2, 1, 3, 12, "2.1.3"),
(2, 2, 1, 13, "2.2.1"),
(2, 2, 2, 14, "2.2.2"),
(2, 2, 3, 15, "2.2.3"),
(2, 3, 1, 16, "2.3.1"),
(2, 3, 2, 17, "2.3.2"),
(2, 3, 3, 18, "2.3.3"),
(3, 1, 1, 19, "3.1.1"),
(3, 1, 2, 20, "3.1.2"),
(3, 1, 3, 21, "3.1.3"),
(3, 2, 1, 22, "3.2.1"),
(3, 2, 2, 23, "3.2.2"),
(3, 2, 3, 24, "3.2.3"),
(3, 3, 1, 25, "3.3.1"),
(3, 3, 2, 26, "3.3.2"),
(3, 3, 3, 27, "3.3.3");
--#
-- source: suite/json/t/json_agg.test:382
SELECT g1, g2, g3, JSON_ARRAYAGG(b) FROM tg3 GROUP BY g1, g2, g3 with rollup;
--#
-- source: suite/json/t/json_agg.test:383
SELECT g1, g2, g3, JSON_OBJECTAGG(k, b) FROM tg3 GROUP BY g1, g2, g3 with rollup;
--#
-- source: suite/json/t/json_agg.test:386
DROP TABLE tg;
--#
-- source: suite/json/t/json_agg.test:387
DROP TABLE tg3;
--#
-- source: suite/json/t/json_agg.test:393
CREATE TABLE t1 (a int, k int, b VARCHAR(10));
--#
-- source: suite/json/t/json_agg.test:394
INSERT INTO t1 VALUES
(1, 1, "1.1"),
(1, 1, "1.2"),
(1, 1, "1.3"),
(2, 2, "2.1"),
(2, 2, "2.2"),
(2, 2, "2.3");
--#
-- source: suite/json/t/json_agg.test:412
INSERT INTO t1 VALUES
(2, 8, "2.3"),
(1, 7, "1.1"),
(3, 6, "3.2"),
(2, 5, "2.2"),
(3, 9, "3.1"),
(1, 4, "1.2"),
(3, 3, "3.3"),
(2, 2, "2.1"),
(1, 1, "1.3");
--#
-- source: suite/json/t/json_agg.test:424
SELECT DISTINCT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:425
SELECT DISTINCT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a ORDER BY a ASC;
--#
-- source: suite/json/t/json_agg.test:426
SELECT DISTINCT a, JSON_ARRAYAGG(b) FROM t1 GROUP BY a ORDER BY a DESC;
--#
-- source: suite/json/t/json_agg.test:429
SELECT DISTINCT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a;
--#
-- source: suite/json/t/json_agg.test:430
SELECT DISTINCT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a ORDER BY a ASC;
--#
-- source: suite/json/t/json_agg.test:431
SELECT DISTINCT a, JSON_OBJECTAGG(k, b) FROM t1 GROUP BY a ORDER BY a DESC;
--#
-- source: suite/json/t/json_agg.test:439
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT, t1 INT, t2 INT);
--#
-- source: suite/json/t/json_agg.test:440
CREATE TABLE p(id INT PRIMARY KEY AUTO_INCREMENT, p1 INT, p2 INT);
--#
-- source: suite/json/t/json_agg.test:442
INSERT INTO t(t1, t2) VALUES (1, 1), (2, 1), (3,3), (1, 4);
--#
-- source: suite/json/t/json_agg.test:443
INSERT INTO p(p1, p2) VALUES (2, 1), (1, 1), (3,3), (2, 4);
--#
-- source: suite/json/t/json_agg.test:449
SELECT JSON_ARRAYAGG(t2) FROM t join p on t.t1=p.p1;
--#
-- source: suite/json/t/json_agg.test:453
SELECT t1, JSON_ARRAYAGG(t2) FROM t join p on t.t1=p.p1 group by t1;
--#
-- source: suite/json/t/json_agg.test:458
SELECT (SELECT 1 AS foo ORDER BY JSON_ARRAYAGG(t2)) AS x FROM t;
--#
-- source: suite/json/t/json_agg.test:460
SELECT t1 FROM t ORDER BY (SELECT JSON_ARRAYAGG(t1) FROM t AS t2);
--#
-- source: suite/json/t/json_agg.test:461
SELECT JSON_ARRAYAGG(t1) FROM t
ORDER BY (SELECT JSON_ARRAYAGG(t1) FROM t AS t2);
--#
-- source: suite/json/t/json_agg.test:464
SELECT (SELECT JSON_ARRAYAGG(t1_outer.t1) FROM t AS t1_inner LIMIT 1) as f
FROM t AS t1_outer GROUP BY t1_outer.t2;
--#
-- source: suite/json/t/json_agg.test:474
CREATE TABLE t(id INT PRIMARY KEY AUTO_INCREMENT, k INT, j JSON);
--#
-- source: suite/json/t/json_agg.test:475
INSERT INTO t(k, j) VALUES
(1, '[1,2,3,4]'),
(2, '{"prop1": 1}'),
(1, '[3]'),
(2, '{"prop2": 2, "prop10": 10}'),
(1, '[99]');
--#
-- source: suite/json/t/json_agg.test:483
SELECT k, JSON_ARRAYAGG(j) FROM t GROUP BY k;
--#
-- source: suite/json/t/json_agg.test:484
SELECT k, JSON_OBJECTAGG(id, j) FROM t GROUP BY k;
--#
-- source: suite/json/t/json_agg.test:495
SELECT gid, 1.0 * JSON_ARRAYAGG(a) FROM t2 GROUP BY gid;
--#
-- source: suite/json/t/json_agg.test:496
SELECT gid, 0x30 << JSON_ARRAYAGG(a) FROM t2 GROUP BY gid;
--#
-- source: suite/json/t/json_agg.test:497
SELECT gid, DATE_ADD(JSON_ARRAYAGG(a), INTERVAL 31 DAY)
FROM t2 GROUP BY gid;
--#
-- source: suite/json/t/json_agg.test:499
SELECT gid, ADDTIME(JSON_ARRAYAGG(a), '02:00:00.999998')
FROM t2 GROUP BY gid;
--#
-- source: suite/json/t/json_agg.test:501
SELECT gid, SEC_TO_TIME(JSON_ARRAYAGG(a)) FROM t2 GROUP BY gid;
--#
-- source: suite/json/t/json_agg.test:505
SELECT 1.0 * JSON_ARRAYAGG(a) FROM t2;
--#
-- source: suite/json/t/json_agg.test:506
SELECT 0x30 << JSON_ARRAYAGG(a) FROM t2;
--#
-- source: suite/json/t/json_agg.test:507
SELECT DATE_ADD(JSON_ARRAYAGG(a), INTERVAL 31 DAY) FROM t2;
--#
-- source: suite/json/t/json_agg.test:508
SELECT ADDTIME(JSON_ARRAYAGG(a), '02:00:00.999998') FROM t2;
--#
-- source: suite/json/t/json_agg.test:509
SELECT SEC_TO_TIME(JSON_ARRAYAGG(a)) FROM t2;
--#
-- source: suite/json/t/json_agg.test:516
CREATE TABLE t1 (a JSON);
--#
-- source: suite/json/t/json_agg.test:517
INSERT INTO t1 SELECT JSON_OBJECTAGG('a', b'01010101');
--#
-- source: suite/json/t/json_agg.test:518
SELECT JSON_TYPE(JSON_EXTRACT(a, '$.a')) FROM t1;
--#
-- source: suite/json/t/json_agg.test:519
SELECT JSON_TYPE(JSON_EXTRACT(JSON_OBJECT('a', b'01010101'), '$.a'));
--#
-- source: suite/json/t/json_agg.test:530
SELECT JSON_ARRAYAGG(JSON_OBJECT("f1" , f1, "f2" , f2)) FROM t1;
--#
-- source: suite/json/t/json_conversions.test:22
create table t(c varchar(30) not null, j json, key(c));
--#
-- source: suite/json/t/json_conversions.test:24
create table blobs(b blob);
--#
-- source: suite/json/t/json_conversions.test:24
insert into blobs values(x'cafebabe');
--#
-- source: suite/json/t/json_conversions.test:25
create table tinyblobs(b tinyblob);
--#
-- source: suite/json/t/json_conversions.test:25
insert into tinyblobs values(x'cafebabe');
--#
-- source: suite/json/t/json_conversions.test:26
create table mediumblobs(b mediumblob);
--#
-- source: suite/json/t/json_conversions.test:26
insert into mediumblobs values(x'cafebabe');
--#
-- source: suite/json/t/json_conversions.test:27
create table longblobs(b longblob);
--#
-- source: suite/json/t/json_conversions.test:27
insert into longblobs values(x'cafebabe');
--#
-- source: suite/json/t/json_conversions.test:28
create table year(y year);
--#
-- source: suite/json/t/json_conversions.test:28
insert into year values('1992');
--#
-- source: suite/json/t/json_conversions.test:29
create table varbin(b varbinary(40));
--#
-- source: suite/json/t/json_conversions.test:29
insert into varbin values(x'cafebabe');
--#
-- source: suite/json/t/json_conversions.test:30
create table bin(b binary(40));
--#
-- source: suite/json/t/json_conversions.test:31
create table enum(e enum('a', 'b', 'c'));
--#
-- source: suite/json/t/json_conversions.test:31
insert into enum values ('b');
--#
-- source: suite/json/t/json_conversions.test:32
create table sett(e set('a', 'b', 'c'));
--#
-- source: suite/json/t/json_conversions.test:32
insert into sett values ('b,c');
--#
-- source: suite/json/t/json_conversions.test:33
insert into varchar_binary values ('foo');
--#
-- source: suite/json/t/json_conversions.test:35
insert into t values ('null'            ,'null');
--#
-- source: suite/json/t/json_conversions.test:36
insert into t values ('bool'            ,'true');
--#
-- source: suite/json/t/json_conversions.test:37
insert into t values ('uint'            ,cast(cast(12 as unsigned) as json));
--#
-- source: suite/json/t/json_conversions.test:38
insert into t values ('int'             ,'12');
--#
-- source: suite/json/t/json_conversions.test:39
insert into t values ('double'          ,cast(3.14E0 as json));
--#
-- source: suite/json/t/json_conversions.test:40
insert into t values ('stringany'       ,'"a"');
--#
-- source: suite/json/t/json_conversions.test:41
insert into t values ('stringint'       ,'"1"');
--#
-- source: suite/json/t/json_conversions.test:42
insert into t values ('stringdecimal'   ,'"3.14"');
--#
-- source: suite/json/t/json_conversions.test:43
insert into t values ('object'          ,'{"a": 3}');
--#
-- source: suite/json/t/json_conversions.test:44
insert into t values ('array'           ,'[1,2]');
--#
-- source: suite/json/t/json_conversions.test:45
insert into t values ('opaque_mysql_type_decimal'  ,cast(3.14 as json));
--#
-- source: suite/json/t/json_conversions.test:46
insert into t(c,j) (select
                      'opaque_mysql_type_set'      ,cast(e as json) from sett);
--#
-- source: suite/json/t/json_conversions.test:49
insert into t(c,j) (select
                      'opaque_mysql_type_enum'     ,cast(e as json) from enum);
--#
-- source: suite/json/t/json_conversions.test:52
insert into t values ('opaque_mysql_type_date'     ,cast(cast('2015-01-15' as date) as json));
--#
-- source: suite/json/t/json_conversions.test:53
insert into t values ('opaque_mysql_type_time'     ,cast(cast('23:24:25' as time) as json));
--#
-- source: suite/json/t/json_conversions.test:54
insert into t values ('opaque_mysql_type_datetime' ,cast(cast('2015-01-15 23:24:25' as datetime) as json));
--#
-- source: suite/json/t/json_conversions.test:55
insert into t values ('opaque_mysql_type_geom'     ,cast(st_geomfromtext('point(1 1)') as json));
--#
-- source: suite/json/t/json_conversions.test:57
insert into t(c,j) (select
                     'opaque_mysql_type_bit'       ,cast(x'cafe' as json));
--#
-- source: suite/json/t/json_conversions.test:60
insert into t(c,j) (select
                     'opaque_mysql_type_year'        ,cast(y as json) from year);
--#
-- source: suite/json/t/json_conversions.test:64
insert into t(c,j) (select
                     'opaque_mysql_type_blob'        ,cast(b as json) from blobs);
--#
-- source: suite/json/t/json_conversions.test:67
insert into t(c,j) (select
                     'opaque_mysql_type_longblob'    ,cast(b as json) from longblobs);
--#
-- source: suite/json/t/json_conversions.test:70
insert into t(c,j) (select
                     'opaque_mysql_type_mediumblob'  ,cast(b as json) from mediumblobs);
--#
-- source: suite/json/t/json_conversions.test:73
insert into t(c,j) (select
                     'opaque_mysql_type_tinyblob'    ,cast(b as json) from tinyblobs);
--#
-- source: suite/json/t/json_conversions.test:79
insert into t(c,j) (select
                     'opaque_mysql_type_varbinary'   ,NULL);
--#
-- source: suite/json/t/json_conversions.test:82
insert into t(c,j) (select
                     'opaque_mysql_type_binary'      ,NULL);
--#
-- source: suite/json/t/json_conversions.test:85
insert into t(c,j) (select
                     'opaque_mysql_type_varchar'     ,cast(c as json) from varchar_binary);
--#
-- source: suite/json/t/json_conversions.test:88
insert into t(c,j) (select
                     'opaque_mysql_type_string'      ,NULL);
--#
-- source: suite/json/t/json_conversions.test:91
insert into t values ('opaque_mysql_type_var_string' ,NULL);
--#
-- source: suite/json/t/json_conversions.test:93
drop table blobs;
--#
-- source: suite/json/t/json_conversions.test:94
drop table tinyblobs;
--#
-- source: suite/json/t/json_conversions.test:95
drop table mediumblobs;
--#
-- source: suite/json/t/json_conversions.test:96
drop table longblobs;
--#
-- source: suite/json/t/json_conversions.test:97
drop table year;
--#
-- source: suite/json/t/json_conversions.test:98
drop table varbin;
--#
-- source: suite/json/t/json_conversions.test:99
drop table bin;
--#
-- source: suite/json/t/json_conversions.test:100
drop table enum;
--#
-- source: suite/json/t/json_conversions.test:101
drop table sett;
--#
-- source: suite/json/t/json_conversions.test:102
drop table varchar_binary;
--#
-- source: suite/json/t/json_conversions.test:104
select c, json_type(j), j from t;
--#
-- source: suite/json/t/json_conversions.test:107
create table at(c varchar(36),
                _bit bit(64),
                _tin tinyint(8),
                _boo bool,
                _sms smallint signed,
                _smu smallint unsigned,
                _mes mediumint signed,
                _meu mediumint unsigned,
                _ins int signed,
                _inu int unsigned,
                _bis bigint signed,
                _biu bigint unsigned,
                _dec decimal (5,2),
                _flo float,
                _dou double,
                _dat date default '2000-01-01',
                _dtt datetime default '2000-01-01 00:00:00',
                _smp timestamp default '2000-01-01 00:00:00',
                _tim time default' 00:00:00',
                _yea year,
                _jsn json,
                _chr char(255),
                _vch varchar(255),
                _bin binary(255),
                _vbn varbinary(255),
                _tbl tinyblob,
                _ttx tinytext,
                _blb blob,
                _txt text,
                _mbb mediumblob,
                _mtx mediumtext,
                _lbb longblob,
                _ltx longtext,
                _enu enum('a', 'b', 'c'),
                _set set('a', 'b', 'c'),
                _geo geometry,
                _pnt point,
                _lst linestring,
                _pol polygon,
                _mpt multipoint,
                _mls multilinestring,
                _mpy multipolygon,
                _gco geometrycollection);
--#
-- source: suite/json/t/json_conversions.test:154
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:155
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:156
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:157
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:158
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:159
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:160
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:161
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:162
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:163
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:164
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:165
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:166
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:168
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:170
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:172
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:174
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:176
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:177
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:179
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:181
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:183
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:185
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:186
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:187
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:189
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:190
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:191
insert into at(c,_bit) select concat('_bit: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:194
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:195
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:196
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:197
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:198
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:200
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:201
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:203
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:205
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:207
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:208
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:210
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:212
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:214
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:216
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:218
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:220
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:222
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:224
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:226
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:228
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:230
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:232
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:233
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:234
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:236
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:237
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:238
insert into at(c,_tin) select concat('_tin: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:241
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:242
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:243
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:244
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:245
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:247
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:248
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:250
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:252
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:254
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:255
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:257
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:259
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:261
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:263
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:265
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:267
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:269
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:271
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:273
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:275
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:277
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:279
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:280
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:281
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:283
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:284
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:285
insert into at(c,_boo) select concat('_boo: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:288
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:289
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:290
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:291
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:292
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:294
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:295
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:297
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:299
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:301
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:302
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:304
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:306
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:308
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:310
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:313
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:315
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:317
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:318
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:320
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:322
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:324
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:326
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:327
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:328
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:330
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:331
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:332
insert into at(c,_sms) select concat('_sms: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:335
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:336
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:337
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:338
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:339
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:341
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:342
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:344
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:346
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:348
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:349
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:351
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:353
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:355
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:357
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:359
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:361
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:363
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:364
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:366
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:368
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:370
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:372
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:373
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:374
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:376
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:377
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:378
insert into at(c,_smu) select concat('_smu: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:381
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:382
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:383
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:384
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:385
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:387
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:388
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:390
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:392
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:394
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:395
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:397
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:399
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:401
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:403
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:405
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:407
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:409
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:410
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:412
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:414
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:416
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:418
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:419
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:420
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:422
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:423
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:424
insert into at(c,_mes) select concat('_mes: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:427
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:428
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:429
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:430
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:431
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:433
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:434
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:436
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:438
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:440
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:441
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:443
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:445
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:447
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:449
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:451
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:453
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:455
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:456
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:458
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:460
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:462
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:464
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:465
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:466
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:468
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:469
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:470
insert into at(c,_meu) select concat('_meu: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:473
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:474
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:475
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:476
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:477
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:479
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:480
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:482
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:484
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:486
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:487
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:489
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:491
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:493
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:495
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:497
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:499
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:501
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:502
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:504
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:506
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:508
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:510
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:511
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:512
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:514
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:515
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:516
insert into at(c,_ins) select concat('_ins: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:519
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:520
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:521
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:522
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:523
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:525
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:526
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:528
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:530
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:532
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:533
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:535
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:537
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:539
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:541
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:543
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:545
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:547
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:548
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:550
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:552
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:554
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:556
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:557
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:558
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:560
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:561
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:562
insert into at(c,_inu) select concat('_inu: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:565
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:566
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:567
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:568
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:569
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:571
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:572
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:574
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:576
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:578
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:579
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:581
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:583
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:585
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:587
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:589
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:591
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:593
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:594
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:596
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:598
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:600
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:602
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:603
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:604
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:606
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:607
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:608
insert into at(c,_bis) select concat('_bis: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:611
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:612
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:613
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:614
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:615
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:617
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:618
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:620
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:622
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:624
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:625
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:627
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:629
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:631
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:633
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:635
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:637
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:639
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:640
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:642
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:644
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:646
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:648
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:649
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:650
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:652
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:653
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:654
insert into at(c,_biu) select concat('_biu: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:657
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:658
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:659
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:660
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:661
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:663
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:664
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:665
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:667
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:669
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:670
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:672
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:674
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:676
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:678
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:680
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:682
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:684
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:686
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:688
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:690
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:692
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:694
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:695
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:696
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:698
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:699
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:700
insert into at(c,_dec) select concat('_dec: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:703
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:704
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:705
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:706
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:707
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:709
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:710
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:711
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:713
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:715
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:716
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:718
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:720
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:722
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:724
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:726
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:728
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:730
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:731
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:733
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:735
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:737
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:739
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:740
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:741
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:743
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:744
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:745
insert into at(c,_flo) select concat('_flo: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:748
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:749
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:750
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:751
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:752
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:754
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:755
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:756
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:758
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:760
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:761
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:763
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:765
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:767
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:769
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:771
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:773
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:775
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:776
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:778
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:780
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:782
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:784
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:785
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:786
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:788
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:789
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:790
insert into at(c,_dou) select concat('_dou: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:793
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:795
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:797
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:799
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:801
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:803
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:805
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:807
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:809
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:811
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:813
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:815
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:817
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:818
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:820
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:821
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:823
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:825
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:827
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:829
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:831
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:833
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:835
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:836
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:837
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:839
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:840
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:841
insert into at(c,_dat) select concat('_dat: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:844
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:846
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:848
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:850
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:852
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:854
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:856
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:858
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:860
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:862
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:864
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:866
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:868
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:869
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:871
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:872
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:874
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:876
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:878
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:880
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:882
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:884
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:886
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:887
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:888
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:890
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:891
insert into at(c,_dtt) select concat('_dtt: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:895
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:897
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:899
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:901
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:903
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:905
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:907
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:909
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:911
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:913
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:915
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:917
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:919
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:920
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:922
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:923
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:925
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:927
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:929
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:931
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:933
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:935
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:937
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:938
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:939
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:941
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:942
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:943
insert into at(c,_smp) select concat('_smp: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:946
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:948
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:950
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:952
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:954
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:956
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:958
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:960
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:962
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:964
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:966
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:968
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:970
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:972
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:973
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:975
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:977
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:979
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:981
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:983
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:985
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:987
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:989
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:990
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:991
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:993
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:994
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:995
insert into at(c,_tim) select concat('_tim: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:998
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:999
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1000
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1001
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1002
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1004
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1005
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1007
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1009
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1011
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1012
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1014
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1016
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1018
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1020
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1022
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1024
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1026
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1027
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1029
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1031
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1033
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1035
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1036
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1037
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1039
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1040
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1041
insert into at(c,_yea) select concat('_yea: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1043
insert into at(c,_jsn) select concat('_jsn: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1045
insert into at(c,_chr) select concat('_chr: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1047
insert into at(c,_vch) select concat('_vch: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1049
insert into at(c,_bin) select concat('_bin: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1051
insert into at(c,_vbn) select concat('_vbn: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1053
insert into at(c,_tbl) select concat('_tbl: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1055
insert into at(c,_ttx) select concat('_ttx: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1057
insert into at(c,_blb) select concat('_blb: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1059
insert into at(c,_txt) select concat('_txt: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1061
insert into at(c,_mbb) select concat('_mbb: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1063
insert into at(c,_mtx) select concat('_mtx: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1065
insert into at(c,_lbb) select concat('_lbb: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1067
insert into at(c,_ltx) select concat('_ltx: ',c),j from t;
--#
-- source: suite/json/t/json_conversions.test:1078
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1080
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1082
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1084
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1086
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1088
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1090
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1092
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1094
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1096
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1098
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1100
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1102
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1104
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1106
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1108
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1110
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1112
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1114
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1115
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1116
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1118
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1119
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1120
insert into at(c,_enu) select concat('_enu: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1123
insert into at(c,_set) select concat('_set: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1125
insert into at(c,_set) select concat('_set: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1127
insert into at(c,_set) select concat('_set: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1129
insert into at(c,_set) select concat('_set: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1131
insert into at(c,_set) select concat('_set: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1133
insert into at(c,_set) select concat('_set: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1135
insert into at(c,_set) select concat('_set: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1137
insert into at(c,_set) select concat('_set: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1139
insert into at(c,_set) select concat('_set: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1141
insert into at(c,_set) select concat('_set: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1143
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1145
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1147
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1149
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1151
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1153
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1155
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1157
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1159
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1161
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1163
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1165
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1167
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1168
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1169
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1171
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1172
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1173
insert into at(c,_set) select concat('_set: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1176
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1178
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1180
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1182
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1184
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1186
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1188
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1190
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1192
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1194
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1196
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1198
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1200
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1202
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1204
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1206
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1208
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1210
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1212
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1214
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1216
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1218
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1220
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1221
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1222
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1224
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1225
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1226
insert into at(c,_geo) select concat('_geo: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1229
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1231
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1233
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1235
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1237
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1239
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1241
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1243
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1245
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1247
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1249
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1251
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1253
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1255
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1257
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1259
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1261
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1263
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1265
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1267
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1269
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1271
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1273
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1274
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1275
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1277
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1278
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1279
insert into at(c,_pnt) select concat('_pnt: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1282
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1284
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1286
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1288
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1290
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1292
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1294
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1296
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1298
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1300
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1302
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1304
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1306
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1308
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1310
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1312
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1314
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1316
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1318
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1320
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1322
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1324
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1326
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1327
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1328
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1330
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1331
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1332
insert into at(c,_lst) select concat('_lst: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1335
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1337
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1339
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1341
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1343
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1345
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1347
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1349
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1351
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1353
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1355
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1357
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1359
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1361
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1363
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1365
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1367
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1369
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1371
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1373
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1375
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1377
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1379
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1380
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1381
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1383
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1384
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1385
insert into at(c,_pol) select concat('_pol: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1388
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1390
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1392
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1394
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1396
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1398
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1400
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1402
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1404
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1406
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1408
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1410
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1412
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1414
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1416
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1418
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1420
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1422
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1424
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1426
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1428
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1430
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1432
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1433
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1434
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1436
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1437
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1438
insert into at(c,_mpt) select concat('_mpt: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1441
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1443
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1445
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1447
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1449
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1451
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1453
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1455
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1457
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1459
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1461
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1463
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1465
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1467
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1469
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1471
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1473
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1475
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1477
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1479
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1481
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1483
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1485
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1486
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1487
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1489
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1490
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1491
insert into at(c,_mls) select concat('_mls: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1494
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1496
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1498
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1500
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1502
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1504
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1506
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1508
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1510
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1512
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1514
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1516
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1518
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1520
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1522
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1524
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1526
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1528
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1530
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1532
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1534
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1536
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1538
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1539
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1540
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1542
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1543
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1544
insert into at(c,_mpy) select concat('_mpy: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1547
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1549
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1551
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1553
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1555
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1557
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1559
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1561
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1563
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1565
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1567
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1569
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1571
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1573
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1575
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1577
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1579
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1581
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1583
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1585
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1587
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1589
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1591
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1592
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1593
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1595
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1596
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1597
insert into at(c,_gco) select concat('_gco: ',c),j from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1602
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1603
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1604
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1605
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1606
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1607
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1608
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1609
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1610
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1611
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1612
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1613
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1614
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1616
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1618
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1620
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1622
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1624
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1625
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1627
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1629
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1631
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1633
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1634
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1635
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1637
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1638
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1639
insert into at(c,_bit) select concat('_bit: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1642
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1643
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1644
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1645
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1646
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1648
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1649
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1651
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1653
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1655
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1656
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1658
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1660
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1662
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1664
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1666
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1668
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1670
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1672
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1674
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1676
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1678
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1680
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1681
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1682
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1684
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1685
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1686
insert into at(c,_tin) select concat('_tin: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1689
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1690
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1691
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1692
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1693
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1695
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1696
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1698
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1700
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1702
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1703
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1705
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1707
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1709
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1711
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1713
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1715
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1717
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1719
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1721
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1723
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1725
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1727
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1728
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1729
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1731
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1732
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1733
insert into at(c,_boo) select concat('_boo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1736
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1737
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1738
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1739
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1740
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1742
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1743
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1745
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1747
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1749
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1750
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1752
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1754
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1756
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1758
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1761
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1763
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1765
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1766
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1768
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1770
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1772
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1774
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1775
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1776
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1778
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1779
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1780
insert into at(c,_sms) select concat('_sms: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1783
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1784
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1785
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1786
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1787
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1789
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1790
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1792
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1794
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1796
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1797
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1799
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1801
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1803
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1805
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1807
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1809
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1811
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1812
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1814
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1816
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1818
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1820
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1821
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1822
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1824
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1825
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1826
insert into at(c,_smu) select concat('_smu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1829
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1830
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1831
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1832
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1833
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1835
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1836
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1838
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1840
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1842
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1843
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1845
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1847
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1849
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1851
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1853
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1855
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1857
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1858
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1860
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1862
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1864
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1866
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1867
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1868
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1870
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1871
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1872
insert into at(c,_mes) select concat('_mes: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1875
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1876
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1877
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1878
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1879
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1881
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1882
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1884
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1886
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1888
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1889
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1891
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1893
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1895
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1897
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1899
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1901
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1903
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1904
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1906
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1908
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1910
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1912
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1913
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1914
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1916
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1917
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1918
insert into at(c,_meu) select concat('_meu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1921
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1922
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1923
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1924
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1925
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1927
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1928
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1930
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1932
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1934
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1935
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1937
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1939
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1941
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1943
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1945
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1947
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1949
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1950
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1952
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:1954
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:1956
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:1958
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:1959
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:1960
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:1962
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:1963
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:1964
insert into at(c,_ins) select concat('_ins: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:1967
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:1968
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:1969
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:1970
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:1971
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:1973
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:1974
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:1976
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:1978
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:1980
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:1981
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:1983
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:1985
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:1987
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:1989
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:1991
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:1993
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:1995
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:1996
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:1998
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2000
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2002
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2004
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2005
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2006
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2008
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2009
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2010
insert into at(c,_inu) select concat('_inu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2013
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2014
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2015
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2016
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2017
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2019
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2020
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2022
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2024
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2026
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2027
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2029
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2031
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2033
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2035
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2037
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2039
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2041
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2042
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2044
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2046
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2048
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2050
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2051
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2052
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2054
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2055
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2056
insert into at(c,_bis) select concat('_bis: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2059
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2060
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2061
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2062
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2063
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2065
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2066
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2068
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2070
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2072
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2073
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2075
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2077
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2079
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2081
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2083
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2085
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2087
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2088
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2090
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2092
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2094
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2096
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2097
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2098
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2100
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2101
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2102
insert into at(c,_biu) select concat('_biu: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2105
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2106
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2107
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2108
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2109
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2111
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2112
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2113
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2115
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2117
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2118
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2120
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2122
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2124
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2126
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2128
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2130
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2132
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2134
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2136
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2138
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2140
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2142
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2143
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2144
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2146
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2147
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2148
insert into at(c,_dec) select concat('_dec: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2151
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2152
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2153
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2154
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2155
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2157
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2158
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2159
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2161
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2163
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2164
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2166
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2168
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2170
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2172
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2174
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2176
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2178
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2179
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2181
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2183
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2185
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2187
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2188
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2189
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2191
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2192
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2193
insert into at(c,_flo) select concat('_flo: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2196
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2197
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2198
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2199
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2200
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2202
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2203
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2204
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2206
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2208
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2209
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2211
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2213
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2215
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2217
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2219
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2221
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2223
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2224
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2226
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2228
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2230
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2232
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2233
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2234
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2236
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2237
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2238
insert into at(c,_dou) select concat('_dou: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2241
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2243
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2245
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='uint';
--#
-- source: suite/json/t/json_conversions.test:2247
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='int';
--#
-- source: suite/json/t/json_conversions.test:2249
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='double';
--#
-- source: suite/json/t/json_conversions.test:2251
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='stringany';
--#
-- source: suite/json/t/json_conversions.test:2253
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='stringint';
--#
-- source: suite/json/t/json_conversions.test:2255
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='stringdecimal';
--#
-- source: suite/json/t/json_conversions.test:2257
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='object';
--#
-- source: suite/json/t/json_conversions.test:2259
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='array';
--#
-- source: suite/json/t/json_conversions.test:2261
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_decimal';
--#
-- source: suite/json/t/json_conversions.test:2263
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_set';
--#
-- source: suite/json/t/json_conversions.test:2265
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_enum';
--#
-- source: suite/json/t/json_conversions.test:2266
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_date';
--#
-- source: suite/json/t/json_conversions.test:2268
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_time';
--#
-- source: suite/json/t/json_conversions.test:2269
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_datetime';
--#
-- source: suite/json/t/json_conversions.test:2271
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_geom';
--#
-- source: suite/json/t/json_conversions.test:2273
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_bit';
--#
-- source: suite/json/t/json_conversions.test:2275
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_year';
--#
-- source: suite/json/t/json_conversions.test:2277
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_blob';
--#
-- source: suite/json/t/json_conversions.test:2279
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_longblob';
--#
-- source: suite/json/t/json_conversions.test:2281
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_mediumblob';
--#
-- source: suite/json/t/json_conversions.test:2283
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_tinyblob';
--#
-- source: suite/json/t/json_conversions.test:2284
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varbinary';
--#
-- source: suite/json/t/json_conversions.test:2285
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_binary';
--#
-- source: suite/json/t/json_conversions.test:2287
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_varchar';
--#
-- source: suite/json/t/json_conversions.test:2288
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_string';
--#
-- source: suite/json/t/json_conversions.test:2289
insert into at(c,_dat) select concat('_dat: ',c), json_extract(j, '$') from t where c='opaque_mysql_type_var_string';
--#
-- source: suite/json/t/json_conversions.test:2292
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='null';
--#
-- source: suite/json/t/json_conversions.test:2294
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='bool';
--#
-- source: suite/json/t/json_conversions.test:2296
insert into at(c,_dtt) select concat('_dtt: ',c), json_extract(j, '$') from t where c='uint';
