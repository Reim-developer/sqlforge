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
-- source: t/func_math.test:427
SELECT CAST(0 AS UNSIGNED) - 9223372036854775809;
--#
-- source: t/func_math.test:429
SELECT 9223372036854775808 - 9223372036854775809;
--#
-- source: t/func_math.test:431
SELECT CAST(1 AS UNSIGNED) - 2;
--#
-- source: t/func_math.test:433
SELECT 18446744073709551615 - (-1);
--#
-- source: t/func_math.test:435
SELECT -1 - 9223372036854775808;
--#
-- source: t/func_math.test:437
SELECT -1 - CAST(1 AS UNSIGNED);
--#
-- source: t/func_math.test:439
SELECT -9223372036854775808 - 1;
--#
-- source: t/func_math.test:441
SELECT 9223372036854775807 - -9223372036854775808;
--#
-- source: t/func_math.test:444
set SQL_MODE='NO_UNSIGNED_SUBTRACTION';
--#
-- source: t/func_math.test:446
SELECT 18446744073709551615 - 1;
--#
-- source: t/func_math.test:448
SELECT 18446744073709551615 - CAST(1 AS UNSIGNED);
--#
-- source: t/func_math.test:450
SELECT 18446744073709551614 - (-1);
--#
-- source: t/func_math.test:452
SELECT 9223372036854775807 - -1;
--#
-- source: t/func_math.test:453
set SQL_MODE=default;
--#
-- source: t/func_math.test:456
SELECT 4294967296 * 4294967296;
--#
-- source: t/func_math.test:458
SELECT 9223372036854775808 * 2;
--#
-- source: t/func_math.test:464
SELECT 7158278827 * 3221225472;
--#
-- source: t/func_math.test:466
SELECT 9223372036854775807 * (-2);
--#
-- source: t/func_math.test:468
SELECT CAST(1 as UNSIGNED) * (-1);
--#
-- source: t/func_math.test:470
SELECT 9223372036854775807 * 2;
--#
-- source: t/func_math.test:473
SELECT ABS(-9223372036854775808);
--#
-- source: t/func_math.test:478
SELECT 18446744073709551615 DIV -1;
--#
-- source: t/func_math.test:482
CREATE TABLE t1(a BIGINT, b BIGINT UNSIGNED);
--#
-- source: t/func_math.test:483
INSERT INTO t1 VALUES(-9223372036854775808, 9223372036854775809);
--#
-- source: t/func_math.test:486
SELECT -a FROM t1;
--#
-- source: t/func_math.test:488
SELECT -b FROM t1;
--#
-- source: t/func_math.test:495
SET @a:=999999999999999999999999999999999999999999999999999999999999999999999999999999999;
--#
-- source: t/func_math.test:497
SELECT @a + @a;
--#
-- source: t/func_math.test:499
SELECT @a * @a;
--#
-- source: t/func_math.test:501
SELECT -@a - @a;
--#
-- source: t/func_math.test:503
SELECT @a / 0.5;
--#
-- source: t/func_math.test:507
SELECT COT(1/0);
--#
-- source: t/func_math.test:508
SELECT -1 + 9223372036854775808;
--#
-- source: t/func_math.test:509
SELECT 2 DIV -2;
--#
-- source: t/func_math.test:510
SELECT -(1 DIV 0);
--#
-- source: t/func_math.test:517
SELECT floor(log10(format(concat_ws(5445796E25, 5306463, 30837), -358821)))
as foo;
--#
-- source: t/func_math.test:524
CREATE TABLE t1(a char(0));
--#
-- source: t/func_math.test:533
SELECT ((@a:=@b:=1.0) div (@b:=@a:=get_format(datetime, 'usa')));
--#
-- source: t/func_math.test:539
SELECT 1 div null;
--#
-- source: t/func_math.test:544
select (1.175494351E-37 div 1.7976931348623157E+308);
--#
-- source: t/func_math.test:550
select round(999999999, -9);
--#
-- source: t/func_math.test:551
select round(999999999.0, -9);
--#
-- source: t/func_math.test:552
select round(999999999999999999, -18);
--#
-- source: t/func_math.test:553
select round(999999999999999999.0, -18);
--#
-- source: t/func_math.test:562
999999999999999999999999999999999999999999999999999999999999999999999999999999999;
--#
-- source: t/func_math.test:572
select 5 div 2;
--#
-- source: t/func_math.test:573
select 5.0 div 2.0;
--#
-- source: t/func_math.test:574
select 5.0 div 2;
--#
-- source: t/func_math.test:575
select 5 div 2.0;
--#
-- source: t/func_math.test:576
select 5.9 div 2, 1.23456789e3 DIV 2, 1.23456789e9 DIV 2, 1.23456789e19 DIV 2;
--#
-- source: t/func_math.test:587
INSERT INTO t1 VALUES (ln(1));
--#
-- source: t/func_math.test:588
INSERT INTO t1 VALUES (ln(0));
--#
-- source: t/func_math.test:589
INSERT INTO t1 VALUES (ln(-1));
--#
-- source: t/func_math.test:590
INSERT INTO t1 VALUES (log(0));
--#
-- source: t/func_math.test:591
INSERT INTO t1 VALUES (log(1,0));
--#
-- source: t/func_math.test:592
INSERT INTO t1 VALUES (log2(0));
--#
-- source: t/func_math.test:593
INSERT INTO t1 VALUES (log10(0));
--#
-- source: t/func_math.test:613
UPDATE t1 SET a = ln(0);
--#
-- source: t/func_math.test:622
DELETE FROM t1 WHERE a <=> ln(0);
--#
-- source: t/func_math.test:636
do sqrt(weight_string(_eucjpms "0E+"));
--#
-- source: t/func_math.test:917
CREATE FUNCTION crc32_func(inputvar CHAR)
RETURNS BIGINT
BEGIN
  DECLARE crcval BIGINT;
  SELECT CRC32(inputvar) INTO crcval;
  RETURN crcval;
END|
DELIMITER ;|
SELECT crc32_func('a');
DROP FUNCTION crc32_func;


PREPARE stmt1 FROM 'SELECT CRC32(?)';
SET @val = 'a';
EXECUTE stmt1 USING @val;
DEALLOCATE PREPARE stmt;


SET NAMES utf8mb3;
CREATE TABLE t1 (a TEXT) CHARACTER SET = utf8mb3;
LOAD DATA INFILE '../../std_data/loaddata_utf8.dat' INTO TABLE t1 CHARACTER SET utf8mb3;
SELECT HEX(a), CRC32(a) from t1;
DROP TABLE t1;
SET NAMES default;

--echo 
--echo 
--echo 

SELECT truncate(
  0x123,
  -9223372036854775808
);

--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
select cast(pow(2,63) as signed) as pp;
select cast(pow(2,63)-1024 as signed) as pp;
select cast(1-pow(2,63) as signed) as qq;

--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
SELECT 9223372036854775809 * -1;
--error ER_DATA_OUT_OF_RANGE
SELECT -1 * 9223372036854775809;

--echo 
--echo 
--echo 

CREATE TABLE t(a int);
--error ER_WARN_DATA_OUT_OF_RANGE
INSERT INTO t VALUES(hex(rtrim(1.040739e+308)));
DROP TABLE t;

--echo 
--echo 
--echo 
--error ER_DATA_OUT_OF_RANGE
SELECT 1-CAST(POW(2,100) AS SIGNED);
--error ER_DATA_OUT_OF_RANGE
SELECT 1-CAST(POW(2,1000) AS SIGNED);

--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
do ((3273059463432352943 )* (-9223372036854775808 )) ;
--error ER_DATA_OUT_OF_RANGE
do ((-9223372036854775808)* ( 3273059463432352943)) ;

select -9223372036854775808 * 0 as result;
select 0 * -9223372036854775808 as result;

select -9223372036854775808 * 1 as result;
select 1 * -9223372036854775808 as result;

--error ER_DATA_OUT_OF_RANGE
select -9223372036854775808 * -1 as result;
--error ER_DATA_OUT_OF_RANGE
select -1 * -9223372036854775808 as result;

--error ER_DATA_OUT_OF_RANGE
select -9223372036854775808 * 2 as result;
--error ER_DATA_OUT_OF_RANGE
select 2 * -9223372036854775808 as result;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a BIGINT UNSIGNED);
SHOW CREATE TABLE t1;
INSERT INTO t1 VALUES(18446744073709551615);
CREATE TABLE t2 AS
SELECT CEILING(a) AS c, FLOOR(a) AS f FROM t1;
DESCRIBE t2;
SELECT * FROM t2;
DROP TABLE t1, t2;

--echo 
CREATE TABLE t AS
SELECT CEILING(18446744073709551615) AS c,
       FLOOR(18446744073709551615) AS f;
DESCRIBE t;
DROP TABLE t;

--echo 
CREATE TABLE t AS
SELECT CEILING(18446744073709551616) AS c,
       FLOOR(18446744073709551616) AS f;
DESCRIBE t;
DROP TABLE t;

--echo 
--echo 
CREATE TABLE t AS
SELECT CEILING(CAST(1844674407370955161 AS DECIMAL(19, 0))) AS c,
       FLOOR(CAST(1844674407370955161 AS DECIMAL(19, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

CREATE TABLE t AS
SELECT CEILING(CAST(-9223372036854775808 AS DECIMAL(19, 0))) AS c,
       FLOOR(CAST(-9223372036854775808 AS DECIMAL(19, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

--echo 
CREATE TABLE t AS
SELECT CEILING(CAST(184467440737095516 AS DECIMAL(18, 0))) AS c,
       FLOOR(CAST(184467440737095516 AS DECIMAL(18, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

CREATE TABLE t AS
SELECT CEILING(CAST(-922337203685477580 AS DECIMAL(18, 0))) AS c,
       FLOOR(CAST(-922337203685477580 AS DECIMAL(18, 0))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

--echo 
CREATE TABLE t AS
SELECT CEILING(CAST(99999999999999999.9 AS DECIMAL(18, 1))) AS c,
       FLOOR(CAST(-99999999999999999.9 AS DECIMAL(18, 1))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

CREATE TABLE t AS
SELECT CEILING(CAST(999999999999999999.9 AS DECIMAL(19, 1))) AS c,
       FLOOR(CAST(-999999999999999999.9 AS DECIMAL(19, 1))) AS f;
DESCRIBE t;
SELECT * FROM t;
DROP TABLE t;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t0(c0 BIGINT UNSIGNED);
INSERT INTO t0(c0) VALUES(NULL);
SELECT * FROM t0 WHERE CAST(COALESCE(t0.c0, -1) AS UNSIGNED);
SELECT * FROM t0 WHERE CAST(IFNULL(t0.c0, -1) AS UNSIGNED);
SELECT CAST(COALESCE(t0.c0, -1) AS UNSIGNED) IS TRUE FROM t0;
SELECT CAST(COALESCE(t0.c0, -1) AS UNSIGNED) FROM t0;

DROP TABLE t0;

SELECT CAST(-1.1 AS UNSIGNED);

--echo 
--echo 
--echo 
--echo 
--echo 

--error ER_DATA_OUT_OF_RANGE
select (round(-9223372036854775808, -4));

delimiter //;
CREATE PROCEDURE test_round(in arg bigint)
BEGIN
  DECLARE i int;
  SET i = 0;
  WHILE (i >= -20) DO
    BEGIN
      
      DECLARE CONTINUE HANDLER FOR SQLSTATE '22003' SHOW ERRORS;
      SELECT arg, i, round(arg, i);
    END;
    SET i = i - 1;
  END WHILE;
END//
delimiter ;//

delimiter //;
CREATE PROCEDURE test_round_unsigned(in arg bigint unsigned)
BEGIN
  DECLARE i int;
  SET i = 0;
  WHILE (i >= -20) DO
    BEGIN
      
      DECLARE CONTINUE HANDLER FOR SQLSTATE '22003' SHOW ERRORS;
      SELECT arg, i, round(arg, i);
    END;
    SET i = i - 1;
  END WHILE;
END//
delimiter ;//

CALL test_round(-123456);
CALL test_round(-9223372036854775807);
CALL test_round(-9223372036854775808);
CALL test_round(9223372036854775807);
--error ER_WARN_DATA_OUT_OF_RANGE
CALL test_round(9223372036854775808);

CALL test_round_unsigned(9223372036854775807);
CALL test_round_unsigned(9223372036854775808);
CALL test_round_unsigned(18446744073709551614);

DROP PROCEDURE test_round;
DROP PROCEDURE test_round_unsigned;

--echo 

CREATE TABLE t1(a INTEGER, b INTEGER);
INSERT INTO t1 VALUES(11, -1);
CREATE TABLE t2 AS SELECT a, ROUND(a, b) AS c FROM t1;
DESCRIBE t2;
DROP TABLE t1, t2;

--echo 
--echo 

CREATE TABLE t (a INTEGER);
--error ER_TRUNCATED_WRONG_VALUE
INSERT INTO t VALUES (1.0E+01+'a');

PREPARE st1 FROM "INSERT INTO t VALUES (? + ?)";
SET @a=1.0E+01;
SET @b='a';
--error ER_TRUNCATED_WRONG_VALUE
EXECUTE st1 USING @a,@b;

DROP TABLE t;

--echo 
--echo 
--echo 

SET sql_mode = '';
CREATE TABLE t1 (i INT, iu INT UNSIGNED,
                 b BIGINT, bu BIGINT UNSIGNED);

DELETE FROM t1;
INSERT INTO t1 (i,iu,b,bu)

VALUES ('1.2.3.4', '1.2.3.4', '1.2.3.4', '1.2.3.4');
SELECT i,iu,b,bu FROM t1;

DELETE FROM t1;
INSERT INTO t1 (b,bu) VALUES ('92233720368547758000e+', '92233720368547758000e+');
SELECT b,bu FROM t1;

DELETE FROM t1;
INSERT INTO t1 (b,bu) VALUES ('92233720368547758000', '92233720368547758000');
SELECT b,bu FROM t1;

DELETE FROM t1;
INSERT INTO t1 (i,b) VALUES ('0.9223372036854775807', '0.9223372036854775807');
INSERT INTO t1 (i,b) VALUES ('0.9223372036854775808', '0.9223372036854775808');
SELECT i,b FROM t1;

DELETE FROM t1;
INSERT INTO t1 (iu,bu) VALUES ('-1e19', '-1e19');
INSERT INTO t1 (iu,bu) VALUES ('-2e19', '-2e19');
INSERT INTO t1 (iu,bu) VALUES ('-18446744073709551615','-18446744073709551615');
INSERT INTO t1 (iu,bu) VALUES ('-18446744073709551616','-18446744073709551616');
SELECT iu,bu FROM t1;

DROP TABLE t1;
SET sql_mode = DEFAULT;

--echo 
--echo 
--echo 
--echo 

SELECT 5.0 + 96 DIV 1;
CREATE TABLE t1 SELECT
  5.0 + 96 DIV 1,                     
  5.0 + 96.1234 DIV 1,                
  5.0 + '96' DIV 1,                   
  5.0 + CAST('96' AS SIGNED) DIV 1,   
  5.0 + CAST('96' AS UNSIGNED) DIV 1;
SHOW CREATE TABLE t1;
DROP TABLE t1;

--echo 
--echo 
--echo 
--echo 

CREATE TABLE t1(a BIGINT);
INSERT INTO t1 VALUES (-9223372036854775808);

--error ER_DATA_OUT_OF_RANGE
SELECT a, 0-a FROM t1;

DELETE FROM t1;
INSERT INTO t1 VALUES (-9223372036854775807);

--error ER_DATA_OUT_OF_RANGE
SELECT a, 1-a FROM t1;

DROP TABLE t1;

--echo 

CREATE TABLE t1(c1 INTEGER, c2 INTEGER);
INSERT INTO t1 VALUES(97, 1);
SET SQL_MODE='';
SELECT 27 DIV (c2/c1) / 17 AS c1 FROM t1 GROUP BY c1;
SELECT 27 DIV CAST(c2/c1 AS CHAR) / 17 AS c1 FROM t1 GROUP BY c1;
SELECT 27 DIV CAST(c2/c1 AS DOUBLE) / 17 AS c1 FROM t1 GROUP BY c1;
SET SQL_MODE=DEFAULT;
DROP TABLE t1;

--echo 
--echo 

SELECT * FROM (SELECT -TRUE AS a, --TRUE AS b) AS dt;

--echo 

CREATE VIEW v AS SELECT -(1 NOT IN (0)) AS c;
SHOW CREATE TABLE v;
SELECT * FROM v;
DROP VIEW v;

--echo 
--echo 
--echo 

SELECT POW(2, NULL);
SELECT POW(2, NULL) IS NULL;
SELECT 1 WHERE POW(2, NULL);
SELECT COALESCE(POW(2, NULL), -99);
--#
-- source: t/func_misc.test:12
select format(1.5555,0),format(123.5555,1),format(1234.5555,2),format(12345.55555,3),format(123456.5555,4),format(1234567.5555,5),format("12345.2399",2);
--#
-- source: t/func_misc.test:14
select inet_ntoa(inet_aton("255.255.255.255.255.255.255.255"));
--#
-- source: t/func_misc.test:15
select inet_aton("255.255.255.255.255"),inet_aton("255.255.1.255"),inet_aton("0.1.255");
--#
-- source: t/func_misc.test:16
select inet_ntoa(1099511627775),inet_ntoa(4294902271),inet_ntoa(511);
--#
-- source: t/func_misc.test:18
select hex(inet_aton('127'));
--#
-- source: t/func_misc.test:19
select hex(inet_aton('127.1'));
--#
-- source: t/func_misc.test:20
select hex(inet_aton('127.1.1'));
--#
-- source: t/func_misc.test:22
select inet_aton("122.256");
--#
-- source: t/func_misc.test:23
select inet_aton("122.226.");
--#
-- source: t/func_misc.test:24
select inet_aton("");
--#
-- source: t/func_misc.test:25
explain select inet_aton("122.256"),inet_aton("122.226."),inet_aton("");
--#
-- source: t/func_misc.test:27
select length(uuid()), charset(uuid()), length(unhex(replace(uuid(),_utf8mb3'-',_utf8mb3'')));
--#
-- source: t/func_misc.test:31
set @a= uuid_short();
--#
-- source: t/func_misc.test:32
set @b= uuid_short();
--#
-- source: t/func_misc.test:33
select @b - @a;
--#
-- source: t/func_misc.test:38
select length(format('nan', 2)) > 0;
--#
-- source: t/func_misc.test:43
select concat("$",format(2500,2));
--#
-- source: t/func_misc.test:47
insert into t1 values ( '2004-01-06 12:34' );
--#
-- source: t/func_misc.test:48
select a from t1 where left(a+0,6) in ( left(20040106,6) );
--#
-- source: t/func_misc.test:49
select a from t1 where left(a+0,6) = ( left(20040106,6) );
--#
-- source: t/func_misc.test:51
select a from t1 where right(a+0,6) in ( right(20040106123400,6) );
--#
-- source: t/func_misc.test:52
select a from t1 where right(a+0,6) = ( right(20040106123400,6) );
--#
-- source: t/func_misc.test:54
select a from t1 where mid(a+0,6,3) in ( mid(20040106123400,6,3) );
--#
-- source: t/func_misc.test:55
select a from t1 where mid(a+0,6,3) = ( mid(20040106123400,6,3) );
--#
-- source: t/func_misc.test:63
select export_set(3, _latin1'foo', _utf8mb3'bar', ',', 4);
--#
-- source: t/func_misc.test:72
create table t1 as select uuid(), length(uuid());
--#
-- source: t/func_misc.test:157
SET @row_count = 4;
--#
-- source: t/func_misc.test:159
SET @sleep_time_per_result_row = 1;
--#
-- source: t/func_misc.test:161
SET @max_acceptable_delay = 2;
--#
-- source: t/func_misc.test:919
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 00:00:00");
--#
-- source: t/func_misc.test:923
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 01:02:03");
--#
-- source: t/func_misc.test:927
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 00:00:00");
--#
-- source: t/func_misc.test:931
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 01:02:03");
--#
-- source: t/func_misc.test:937
CREATE TABLE t(c0 TIME, KEY(c0));
--#
-- source: t/func_misc.test:939
set timestamp = UNIX_TIMESTAMP('2026-02-19 11:12:13');
--#
-- source: t/func_misc.test:943
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:13");
--#
-- source: t/func_misc.test:947
SELECT *
FROM t
WHERE c0 NOT IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:12");
--#
-- source: t/func_misc.test:951
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:13");
--#
-- source: t/func_misc.test:955
SELECT *
FROM t
WHERE c0 IN (FROM_UNIXTIME(71) ,"2026-02-19 11:12:12");
--#
-- source: t/func_misc.test:961
set timestamp = DEFAULT;
--#
-- source: t/func_misc.test:967
CREATE TABLE t0(c0 DECIMAL(1, 0));
--#
-- source: t/func_misc.test:968
INSERT INTO t0(c0) VALUES(0);
--#
-- source: t/func_misc.test:970
SELECT (NOT IFNULL(c0, c0)) AND 0.1 IN (c0) FROM t0;
--#
-- source: t/func_misc.test:972
SELECT * FROM t0 WHERE (NOT IFNULL(c0, c0)) AND 0.1 IN (c0);
--#
-- source: t/func_misc.test:974
SELECT * FROM t0 WHERE (NOT IFNULL(c0, c0)) AND 0. IN (c0);
--#
-- source: t/func_misc.test:976
SELECT * FROM t0 WHERE (NOT IFNULL(c0, c0)) AND 10. IN (c0);
--#
-- source: t/func_misc.test:985
CREATE TABLE t2(c0 INT);
--#
-- source: t/func_misc.test:987
INSERT INTO t0(c0) VALUES (NULL), (1);
--#
-- source: t/func_misc.test:988
INSERT INTO t2(c0) VALUES (0);
--#
-- source: t/func_misc.test:990
SELECT IFNULL(t0.c0, 1) IN (t0.c0)
FROM t0 RIGHT JOIN t2 ON 0.5 = t0.c0;
--#
-- source: t/func_misc.test:993
SELECT *
FROM t0 RIGHT JOIN t2 ON 0.5 = t0.c0
WHERE IFNULL(t0.c0, 1) IN (t0.c0);
--#
-- source: t/func_misc.test:997
DROP TABLE t0, t2;
--#
-- source: t/func_misc.test:1003
CREATE TABLE t (
  c0 datetime,
  my_id bigint
);
--#
-- source: t/func_misc.test:1011
SELECT * FROM t WHERE my_id NOT IN ('3544-04-19', c0);
--#
-- source: t/func_op.test:6
select 1+1,1-1,1+1*2,8/5,8%5,mod(8,5),mod(8,5)|0,-(1+1)*-2;
--#
-- source: t/func_op.test:7
explain select 1+1,1-1,1+1*2,8/5,8%5,mod(8,5),mod(8,5)|0,-(1+1)*-2;
--#
-- source: t/func_op.test:8
select 1 | (1+1),5 & 3,bit_count(7) ;
--#
-- source: t/func_op.test:9
explain select 1 | (1+1),5 & 3,bit_count(7) ;
--#
-- source: t/func_op.test:10
select 1 << 32,1 << 63, 1 << 64, 4 >> 2, 4 >> 63, 1<< 63 >> 60;
--#
-- source: t/func_op.test:14
select -1 | 0, -1 ^ 0, -1 & 0;
--#
-- source: t/func_op.test:15
select -1 | 1, -1 ^ 1, -1 & 1;
--#
-- source: t/func_op.test:16
select  1 | -1,  1 ^ -1,  1 & -1;
--#
-- source: t/func_op.test:17
select  0 | -1,  0 ^ -1,  0 & -1;
--#
-- source: t/func_op.test:18
select -1 >> 0, -1 << 0;
--#
-- source: t/func_op.test:19
select -1 >> 1, -1 << 1;
--#
-- source: t/func_op.test:29
create table t2(a int, b int);
--#
-- source: t/func_op.test:30
insert into t1 values (1), (2), (3);
--#
-- source: t/func_op.test:31
insert into t2 values (1, 7), (3, 7);
--#
-- source: t/func_op.test:33
select t1.a, t2.a, t2.b, bit_count(t2.b) from t1 left join t2 on t1.a=t2.a;
--#
-- source: t/func_prefix_key.test:1
CREATE TABLE t1(a int, b VARCHAR(5), PRIMARY KEY(a))ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:2
INSERT INTO t1 VALUES (1, 'a'), (2, 'ab'), (3, 'abc'), (4, 'abcd'), (5, 'abcde');
--#
-- source: t/func_prefix_key.test:3
ALTER TABLE t1 ADD KEY k2 (b(4));
--#
-- source: t/func_prefix_key.test:10
CREATE TABLE t1(a int, b VARCHAR(5), PRIMARY KEY(a))ENGINE=INNODB  DEFAULT CHARSET=latin1;
--#
-- source: t/func_prefix_key.test:19
CREATE TABLE t1(a int, b VARCHAR(5), PRIMARY KEY(a))ENGINE=INNODB  DEFAULT CHARSET=utf32;
--#
-- source: t/func_prefix_key.test:30
CREATE TABLE t1(a int, b TEXT, PRIMARY KEY(a))ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:42
INSERT INTO t1 VALUES (1, 'a'), (2, 'ab'), (3, 'abc'), (4, 'abcd'), (5, 'abcde'), (6, 'abcdf');
--#
-- source: t/func_prefix_key.test:44
ALTER TABLE t1 ADD KEY k3 (b(2));
--#
-- source: t/func_prefix_key.test:45
ALTER TABLE t1 ADD KEY k4 (a, b(3));
--#
-- source: t/func_prefix_key.test:49
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like 'abc%';
--#
-- source: t/func_prefix_key.test:50
SELECT COUNT(*) FROM t1 WHERE b like 'abc%';
--#
-- source: t/func_prefix_key.test:55
EXPLAIN SELECT   COUNT(*) FROM t1 WHERE a > 4 AND b like 'abc%';
--#
-- source: t/func_prefix_key.test:56
SELECT   COUNT(*) FROM t1 WHERE a > 4 AND b like 'abc%';
--#
-- source: t/func_prefix_key.test:59
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like 'ab%';
--#
-- source: t/func_prefix_key.test:60
SELECT COUNT(*) FROM t1 WHERE b like 'ab%';
--#
-- source: t/func_prefix_key.test:63
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcde%';
--#
-- source: t/func_prefix_key.test:64
SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcde%';
--#
-- source: t/func_prefix_key.test:67
EXPLAIN SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:68
SELECT COUNT(*) FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:71
EXPLAIN SELECT b like 'abcdf%'  FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:72
SELECT b like 'abcdf%'  FROM t1 WHERE a > 4 AND b like 'abcd%';
--#
-- source: t/func_prefix_key.test:75
EXPLAIN SELECT b like 'ab%'  FROM t1 WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:76
SELECT b like 'ab%'  FROM t1 WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:79
EXPLAIN SELECT b like 'ab%'  FROM t1 FORCE INDEX(k3) WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:80
SELECT b like 'ab%'  FROM t1 FORCE INDEX(k3) WHERE a > 4 AND b like 'a%';
--#
-- source: t/func_prefix_key.test:83
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like a;
--#
-- source: t/func_prefix_key.test:84
SELECT COUNT(*) FROM t1 WHERE b like a;
--#
-- source: t/func_prefix_key.test:88
CREATE TABLE t1(a int, b TEXT, c TEXT, PRIMARY KEY(a))ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:89
INSERT INTO t1 VALUES (1, 'a', 'a'), (2, 'ab', 'ab'), (3, 'abc', 'abc'), (4, 'abcd', 'abcd'), (5, 'abcde', 'abcde');
--#
-- source: t/func_prefix_key.test:90
ALTER TABLE t1 ADD KEY k2 (b(4), c(3));
--#
-- source: t/func_prefix_key.test:93
EXPLAIN SELECT COUNT(*) FROM t1 WHERE b like 'aaaa';
--#
-- source: t/func_prefix_key.test:100
CREATE TABLE t1(f1 BLOB, KEY(f1(1))) ENGINE=INNODB;
--#
-- source: t/func_prefix_key.test:101
INSERT INTO t1 VALUES ('ccc'), ('aa');
--#
-- source: t/func_prefix_key.test:104
SELECT (f1 LIKE null) from t1;
--#
-- source: t/func_prefix_key.test:106
SELECT 1 FROM t1 WHERE f1 NOT LIKE json_merge('' ,'+' );
--#
-- source: t/func_prefix_key.test:108
SELECT 1 FROM t1 WHERE f1 LIKE json_contains('key2' ,'key4' );
--#
-- source: t/func_prefix_key.test:109
SELECT 1 FROM t1 WHERE f1 LIKE json_depth(null);
--#
-- source: t/func_prefix_key.test:112
EXPLAIN SELECT (f1 LIKE null) from t1;
--#
-- source: t/func_prefix_key.test:113
EXPLAIN SELECT (f1 LIKE null) from t1 WHERE f1 LIKE 'a%';
--#
-- source: t/func_prefix_key.test:121
CREATE TABLE t1 (
  id INT(11) NOT NULL AUTO_INCREMENT,
  example VARCHAR(100) NOT NULL DEFAULT '',
  PRIMARY KEY (id),
  KEY example_key (example(9))
) ENGINE=InnoDB;
--#
-- source: t/func_prefix_key.test:128
CREATE TABLE t2 (
  id INT(11) NOT NULL AUTO_INCREMENT,
  example VARCHAR(100) NOT NULL DEFAULT '',
  PRIMARY KEY (id)
) ENGINE=InnoDB;
--#
-- source: t/func_prefix_key.test:134
INSERT INTO t1 (example) VALUES ('1234567890');
--#
-- source: t/func_prefix_key.test:135
INSERT INTO t2 (example) VALUES ('1234567890');
--#
-- source: t/func_prefix_key.test:137
EXPLAIN SELECT t2.example, t2.id FROM t2, t1 WHERE t1.example = LOWER(t2.example);
--#
-- source: t/func_prefix_key.test:138
SELECT t2.example, t2.id FROM t2, t1 WHERE t1.example = LOWER(t2.example);
--#
-- source: t/func_rand.test:7
EXPLAIN FORMAT=tree SELECT 1 WHERE RAND() < RAND();
--#
-- source: t/func_rand.test:14
CREATE TABLE t ( i1 INT, i2 INT);
--#
-- source: t/func_rand.test:23
INSERT INTO t VALUES (1,1),(2,2),(3,3);
--#
-- source: t/func_rand.test:33
+ EXTRACT(YEAR FROM NOW()) DIV 1000 FROM t;
--#
-- source: t/func_rand.test:49
+ EXTRACT(YEAR FROM NOW()) DIV 1000 FROM t GROUP BY i2;
--#
-- source: t/func_rand.test:56
SELECT i1 FROM t;
--#
-- source: t/func_rand.test:58
SELECT i2 FROM t;
--#
-- source: t/func_rand.test:73
SELECT r FROM t LEFT JOIN (SELECT RAND(0) AS r) AS dt ON TRUE;
--#
-- source: t/func_rand.test:88
INSERT INTO t VALUES (0), (1), (2), (0), (1), (2), (0), (1), (2),
                     (0), (1), (2), (0), (1), (2), (0), (1), (2),
                     (0), (1), (2), (0), (1), (2), (0), (1), (2),
                     (0), (1), (2), (0), (1), (2), (0), (1), (2);
--#
-- source: t/func_rand.test:93
SELECT * FROM t WHERE a IN (SELECT FLOOR(RAND(0) * 2) FROM t);
--#
-- source: t/func_regexp.test:17
create table t1 (xxx char(128));
--#
-- source: t/func_regexp.test:18
insert into t1 (xxx) values('this is a test of some long text to see what happens');
--#
-- source: t/func_regexp.test:20
select * from t1 where xxx regexp('is a test of some long text to');
--#
-- source: t/func_regexp.test:21
explain select * from t1 where xxx regexp('is a test of some long text to');
--#
-- source: t/func_regexp.test:22
select * from t1 where xxx regexp('is a test of some long text to ');
--#
-- source: t/func_regexp.test:23
select * from t1 where xxx regexp('is a test of some long text to s');
--#
-- source: t/func_regexp.test:24
select * from t1 where xxx regexp('is a test of some long text to se');
--#
-- source: t/func_regexp.test:28
insert into t1 (xxx) values('this is some text: to test - out.reg exp (22/45)');
--#
-- source: t/func_regexp.test:30
select * from t1 where xxx REGEXP '^this is some text: to test - out\\.reg exp [[(][0-9]+[/\\][0-9]+[])][ ]*$';
--#
-- source: t/func_regexp.test:48
select _latin1'a' regexp _latin1'A' collate latin1_general_ci;
--#
-- source: t/func_regexp.test:49
select _latin1'a' regexp _latin1'A' collate latin1_bin;
--#
-- source: t/func_regexp.test:54
create table t1 (a varchar(40));
--#
-- source: t/func_regexp.test:55
insert into t1 values ('C1'),('C2'),('R1'),('C3'),('R2'),('R3');
--#
-- source: t/func_regexp.test:56
prepare stmt1 from 'select a from t1 where a rlike ? order by a';
--#
-- source: t/func_regexp.test:57
set @a="^C.*";
--#
-- source: t/func_regexp.test:58
execute stmt1 using @a;
--#
-- source: t/func_regexp.test:59
set @a="^R.*";
--#
-- source: t/func_regexp.test:71
SELECT 1 REGEXP NULL;
--#
-- source: t/func_regexp.test:92
CREATE TABLE t1(a INT, b CHAR(4));
--#
-- source: t/func_regexp.test:93
INSERT INTO t1 VALUES (1, '6.1'), (1, '7.0'), (1, '8.0');
--#
-- source: t/func_regexp.test:94
PREPARE stmt1 FROM "SELECT a FROM t1 WHERE a=1 AND '7.0' REGEXP b LIMIT 1";
--#
-- source: t/func_regexp.test:95
EXECUTE stmt1;
--#
-- source: t/func_regexp.test:113
SELECT ' '  REGEXP '[[:blank:]]';
--#
-- source: t/func_regexp.test:114
SELECT '\t' REGEXP '[[:blank:]]';
--#
-- source: t/func_regexp.test:116
SELECT ' '  REGEXP '[[:space:]]';
--#
-- source: t/func_regexp.test:117
SELECT '\t' REGEXP '[[:space:]]';
--#
-- source: t/func_regexp.test:125
DO 1 regexp (multilinestring(point(1,1)));
--#
-- source: t/func_regexp.test:133
SELECT '1' RLIKE RPAD('1', 10000, '(');
--#
-- source: t/func_regexp.test:151
CREATE FUNCTION r_instr(input_text VARCHAR(255)) RETURNS INT DETERMINISTIC
    RETURN REGEXP_INSTR(input_text, 'pattern');
--#
-- source: t/func_regexp.test:153
SELECT r_instr('Find pattern');
--#
-- source: t/func_regexp.test:154
SELECT r_instr(NULL);
--#
-- source: t/func_regexp.test:156
DROP FUNCTION r_instr;
--#
-- source: t/func_regexp.test:158
CREATE FUNCTION r_like(input_text VARCHAR(255)) RETURNS BOOLEAN DETERMINISTIC
    RETURN REGEXP_LIKE(input_text, 'pattern');
--#
-- source: t/func_regexp.test:160
SELECT r_like('Find pattern');
--#
-- source: t/func_regexp.test:161
SELECT r_like(NULL);
--#
-- source: t/func_regexp.test:163
DROP FUNCTION r_like;
--#
-- source: t/func_regexp.test:165
CREATE FUNCTION r_replace(input_text VARCHAR(255))
RETURNS VARCHAR(255) DETERMINISTIC
    RETURN REGEXP_REPLACE(input_text, 'pattern', 'xyz');
--#
-- source: t/func_regexp.test:168
SELECT r_replace('Find pattern');
--#
-- source: t/func_regexp.test:169
SELECT r_replace(NULL);
--#
-- source: t/func_regexp.test:171
DROP FUNCTION r_replace;
--#
-- source: t/func_regexp.test:173
CREATE FUNCTION r_substr(input_text VARCHAR(255))
RETURNS VARCHAR(255) DETERMINISTIC
    RETURN REGEXP_SUBSTR(input_text, 'pattern');
--#
-- source: t/func_regexp.test:176
SELECT r_substr('Find pattern');
--#
-- source: t/func_regexp.test:177
SELECT r_substr(NULL);
--#
-- source: t/func_regexp.test:179
DROP FUNCTION r_substr;
--#
-- source: t/func_regexp.test:186
CREATE TABLE t1(f1 INT, f2 VARCHAR(512), PRIMARY KEY (f1));
--#
-- source: t/func_regexp.test:187
INSERT INTO t1 (f1, f2) VALUES (1, 'abcdef'), (2, 'abcdefghi'), (3, 'pqrstuv'), (4, 4), (5, 5), (6, 'pqrstuvwx');
--#
-- source: t/func_regexp.test:190
SET @q:="SELECT COUNT(*) FROM t1 WHERE f2 REGEXP ? ;";
--#
-- source: t/func_regexp.test:191
PREPARE stm1 FROM @q;
--#
-- source: t/func_regexp.test:193
SET @a:='^abcdef$';
--#
-- source: t/func_regexp.test:194
EXECUTE stm1 USING @a;
--#
-- source: t/func_regexp.test:196
SET @a:='psrabcd$';
--#
-- source: t/func_regexp.test:199
SET @a:='tuv';
--#
-- source: t/func_regexp.test:202
SELECT REGEXP_LIKE(f1, f2) FROM t1;
--#
-- source: t/func_regexp.test:204
DEALLOCATE PREPARE stm1;
--#
-- source: t/func_rollback.test:49
DROP TABLE IF EXISTS t1_select;
--#
-- source: t/func_rollback.test:50
DROP TABLE IF EXISTS t1_aux;
--#
-- source: t/func_rollback.test:51
DROP TABLE IF EXISTS t1_not_null;
--#
-- source: t/func_rollback.test:52
DROP VIEW IF EXISTS v1_not_null;
--#
-- source: t/func_rollback.test:53
DROP VIEW IF EXISTS v1_func;
--#
-- source: t/func_rollback.test:54
DROP TABLE IF EXISTS t1_fail;
--#
-- source: t/func_rollback.test:55
DROP FUNCTION IF EXISTS f1_simple_insert;
--#
-- source: t/func_rollback.test:56
DROP FUNCTION IF EXISTS f1_two_inserts;
--#
-- source: t/func_rollback.test:57
DROP FUNCTION IF EXISTS f1_insert_select;
--#
-- source: t/func_rollback.test:60
SET SESSION AUTOCOMMIT=0;
--#
-- source: t/func_rollback.test:61
SET SESSION sql_mode = '';
--#
-- source: t/func_rollback.test:63
CREATE TABLE t1_select (f1 BIGINT, f2 BIGINT) ENGINE = MEMORY;
--#
-- source: t/func_rollback.test:64
INSERT INTO t1_select(f1,f2) VALUES (1,-1),(2,NULL),(3,0),(4,1),(5,2);
--#
-- source: t/func_rollback.test:65
SELECT * FROM t1_select;
--#
-- source: t/func_rollback.test:71
SELECT * FROM t1_not_null;
--#
-- source: t/func_rollback.test:77
SELECT * FROM t1_aux;
--#
-- source: t/func_rollback.test:244
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t1_not_null SET f1 = 10, f2 = NULL;
   INSERT INTO t1_not_null SET f1 = 10, f2 = 10;
   RETURN 1;
END//
delimiter ;//
--error ER_BAD_NULL_ERROR
SELECT f1_two_inserts();
SELECT * FROM t1_not_null ORDER BY f1,f2;
ROLLBACK;
SELECT * FROM t1_not_null ORDER BY f1,f2;
DROP FUNCTION f1_two_inserts;

--echo
--echo 
--echo 
--echo 
delimiter;
--#
-- source: t/func_rollback.test:263
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t1_not_null SET f1 = 10, f2 = 10;
   INSERT INTO t1_not_null SET f1 = 10, f2 = NULL;
   RETURN 1;
END//
delimiter ;//
--error ER_BAD_NULL_ERROR
SELECT f1_two_inserts();
SELECT * FROM t1_not_null ORDER BY f1,f2;
ROLLBACK;
SELECT * FROM t1_not_null ORDER BY f1,f2;

--echo
--echo 
--echo 
--echo 
--echo 
--echo 
delimiter;
--#
-- source: t/func_rollback.test:470
CREATE FUNCTION f1_two_inserts() RETURNS INTEGER
BEGIN
   INSERT INTO t1_child SET f1 = 1, f2 = 1;
   INSERT INTO t1_child SET f1 = 2, f2 = 2;
   RETURN 1;
END//
delimiter ;//
--error ER_NO_REFERENCED_ROW_2
SELECT f1_two_inserts();
SELECT * FROM t1_child;
DROP TABLE t1_child;
DROP TABLE t1_parent;
DROP FUNCTION f1_two_inserts;


DROP TABLE t1_select;
DROP TABLE t1_aux;
DROP TABLE t1_not_null;
--#
-- source: t/func_sapdb.test:3
drop table if exists t1, test;
--#
-- source: t/func_sapdb.test:10
select extract(DAY_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:11
select extract(HOUR_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:12
select extract(MINUTE_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:13
select extract(SECOND_MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:14
select extract(MICROSECOND FROM "1999-01-02 10:11:12.000123");
--#
-- source: t/func_sapdb.test:15
select date_format("1997-12-31 23:59:59.000002", "%f");
--#
-- source: t/func_sapdb.test:17
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000 99:99:99.999999" DAY_MICROSECOND);
--#
-- source: t/func_sapdb.test:18
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000:99:99.999999" HOUR_MICROSECOND);
--#
-- source: t/func_sapdb.test:19
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000:99.999999" MINUTE_MICROSECOND);
--#
-- source: t/func_sapdb.test:20
select date_add("1997-12-31 23:59:59.000002",INTERVAL "10000.999999" SECOND_MICROSECOND);
--#
-- source: t/func_sapdb.test:21
select date_add("1997-12-31 23:59:59.000002",INTERVAL "999999" MICROSECOND);
--#
-- source: t/func_sapdb.test:23
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1 1:1:1.000002" DAY_MICROSECOND);
--#
-- source: t/func_sapdb.test:24
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1:1:1.000002" HOUR_MICROSECOND);
--#
-- source: t/func_sapdb.test:25
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1:1.000002" MINUTE_MICROSECOND);
--#
-- source: t/func_sapdb.test:26
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "1.000002" SECOND_MICROSECOND);
--#
-- source: t/func_sapdb.test:27
select date_sub("1998-01-01 00:00:00.000001",INTERVAL "000002" MICROSECOND);
--#
-- source: t/func_sapdb.test:30
select adddate("1997-12-31 23:59:59.000001", 10);
--#
-- source: t/func_sapdb.test:31
select subdate("1997-12-31 23:59:59.000001", 10);
--#
-- source: t/func_sapdb.test:33
select datediff("1997-12-31 23:59:59.000001","1997-12-30");
--#
-- source: t/func_sapdb.test:34
select datediff("1997-11-30 23:59:59.000001","1997-12-31");
--#
-- source: t/func_sapdb.test:35
SET @@SQL_MODE="ALLOW_INVALID_DATES";
--#
-- source: t/func_sapdb.test:36
select datediff("1997-11-31 23:59:59.000001","1997-12-31");
--#
-- source: t/func_sapdb.test:41
select datediff("1997-11-30 23:59:59.000001",null);
--#
-- source: t/func_sapdb.test:43
select weekofyear("1997-11-30 23:59:59.000001");
--#
-- source: t/func_sapdb.test:45
select makedate(03,1);
--#
-- source: t/func_sapdb.test:46
select makedate('0003',1);
--#
-- source: t/func_sapdb.test:47
select makedate(1997,1);
--#
-- source: t/func_sapdb.test:48
select makedate(1997,0);
--#
-- source: t/func_sapdb.test:49
select makedate(9999,365);
--#
-- source: t/func_sapdb.test:50
select makedate(9999,366);
--#
-- source: t/func_sapdb.test:51
select makedate(100,1);
--#
-- source: t/func_sapdb.test:55
select addtime("1997-12-31 23:59:59.999999", "1 1:1:1.000002");
--#
-- source: t/func_sapdb.test:56
select subtime("1997-12-31 23:59:59.000001", "1 1:1:1.000002");
--#
-- source: t/func_sapdb.test:57
select addtime("1997-12-31 23:59:59.999999", "1998-01-01 01:01:01.999999");
--#
-- source: t/func_sapdb.test:58
select subtime("1997-12-31 23:59:59.999999", "1998-01-01 01:01:01.999999");
--#
-- source: t/func_sapdb.test:59
select subtime("01:00:00.999999", "02:00:00.999998");
--#
-- source: t/func_sapdb.test:60
select subtime("02:01:01.999999", "01:01:01.999999");
--#
-- source: t/func_sapdb.test:62
select timediff("1997-01-01 23:59:59.000001","1995-12-31 23:59:59.000002");
--#
-- source: t/func_sapdb.test:63
select timediff("1997-12-31 23:59:59.000001","1997-12-30 01:01:01.000002");
--#
-- source: t/func_sapdb.test:64
select timediff("1997-12-30 23:59:59.000001","1997-12-31 23:59:59.000002");
--#
-- source: t/func_sapdb.test:65
select timediff("1997-12-31 23:59:59.000001","23:59:59.000001");
--#
-- source: t/func_sapdb.test:66
select timediff("2000:01:01 00:00:00", "2000:01:01 00:00:00.000001");
--#
-- source: t/func_sapdb.test:67
select timediff("2005-01-11 15:48:49.999999", "2005-01-11 15:48:50");
--#
-- source: t/func_sapdb.test:69
select maketime(10,11,12);
--#
-- source: t/func_sapdb.test:70
select maketime(25,11,12);
--#
-- source: t/func_sapdb.test:71
select maketime(-25,11,12);
--#
-- source: t/func_sapdb.test:75
select timestamp("2001-12-01", "01:01:01.999999");
--#
-- source: t/func_sapdb.test:76
select timestamp("2001-13-01", "01:01:01.000001");
--#
-- source: t/func_sapdb.test:77
select timestamp("2001-12-01", "25:01:01");
--#
-- source: t/func_sapdb.test:78
select timestamp("2001-12-01 01:01:01.000100");
--#
-- source: t/func_sapdb.test:79
select timestamp("2001-12-01");
--#
-- source: t/func_sapdb.test:80
select day("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:81
select date("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:82
select date("1997-13-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:83
select time("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:84
select time("1997-12-31 25:59:59.000001");
--#
-- source: t/func_sapdb.test:85
select microsecond("1997-12-31 23:59:59.000001");
--#
-- source: t/func_sapdb.test:87
create table t1 
select makedate(1997,1) as f1,
   addtime(cast("1997-12-31 23:59:59.000001" as datetime), "1 1:1:1.000002") as f2,
   addtime(cast("23:59:59.999999" as time) , "1 1:1:1.000002") as f3,
   timediff("1997-12-31 23:59:59.000001","1997-12-30 01:01:01.000002") as f4,
   timediff("1997-12-30 23:59:59.000001","1997-12-31 23:59:59.000002") as f5,
   maketime(10,11,12) as f6,
   timestamp(cast("2001-12-01" as date), "01:01:01") as f7,
   date("1997-12-31 23:59:59.000001") as f8,
   time("1997-12-31 23:59:59.000001") as f9;
--#
-- source: t/func_sapdb.test:100
create table test(t1 datetime, t2 time, t3 time, t4 datetime);
--#
-- source: t/func_sapdb.test:101
insert into test values 
('2001-01-01 01:01:01', '01:01:01', null, '2001-02-01 01:01:01'),
('2001-01-01 01:01:01', '-01:01:01', '-23:59:59', "1997-12-31 23:59:59.000001"),
('1997-12-31 23:59:59.000001', '-23:59:59', '-01:01:01', '2001-01-01 01:01:01'),
('2001-01-01 01:01:01', '01:01:01', '-1 01:01:01', null),
('2001-01-01 01:01:01', '-01:01:01', '1 01:01:01', '2001-01-01 01:01:01'),
('2001-01-01 01:01:01', null, '-1 01:01:01', null),
(null, null, null, null),
('2001-01-01 01:01:01', '01:01:01', '1 01:01:01', '2001-01-01 01:01:01');
--#
-- source: t/func_sapdb.test:111
SELECT ADDTIME(t1,t2) As ttt, ADDTIME(t2, t3) As qqq from test;
--#
-- source: t/func_sapdb.test:112
SELECT TIMEDIFF(t1, t4) As ttt, TIMEDIFF(t2, t3) As qqq,
       TIMEDIFF(t3, t2) As eee, TIMEDIFF(t2, t4) As rrr from test;
--#
-- source: t/func_sapdb.test:115
drop table t1, test;
--#
-- source: t/func_sapdb.test:117
select addtime("-01:01:01.01", "-23:59:59.1") as a;
--#
-- source: t/func_sapdb.test:118
select microsecond("1997-12-31 23:59:59.01") as a;
--#
-- source: t/func_sapdb.test:119
select microsecond(19971231235959.01) as a;
--#
-- source: t/func_sapdb.test:120
select date_add("1997-12-31",INTERVAL "10.09" SECOND_MICROSECOND) as a;
--#
-- source: t/func_sapdb.test:121
select str_to_date("2003-01-02 10:11:12.0012", "%Y-%m-%d %H:%i:%S.%f");
--#
-- source: t/func_sapdb.test:132
select timediff('2008-09-29 20:10:10','2008-09-30 20:10:10'),time('00:00:00');
--#
-- source: t/func_sapdb.test:133
select timediff('2008-09-29 20:10:10','2008-09-30 20:10:10')>time('00:00:00');
--#
-- source: t/func_sapdb.test:134
select timediff('2008-09-29 20:10:10','2008-09-30 20:10:10')<time('00:00:00');
--#
-- source: t/func_sapdb.test:137
SELECT CAST(time('-73:42:12') AS DECIMAL);
--#
-- source: t/func_sapdb.test:145
SELECT TIMEDIFF(TIME('17:00:00'),TIME('17:00:00'))=TIME('00:00:00') AS 1Eq,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00'))=TIME('00:00:00') AS 1NEq1,
       TIMEDIFF(TIME('18:00:00'),TIME('17:00:00'))=TIME('00:00:00') AS 1NEq2,
       TIMEDIFF(TIME('17:00:00'),TIME('17:00:00'))=     '00:00:00'  AS 2Eq,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00'))=     '00:00:00'  AS 2NEq1,
       TIMEDIFF(TIME('18:00:00'),TIME('17:00:00'))=     '00:00:00'  AS 2NEq2,
       TIMEDIFF(TIME('17:00:00'),TIME('17:00:00'))=TIME(0)          AS 3Eq,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00'))=TIME(0)          AS 3NEq1,
       TIMEDIFF(TIME('18:00:00'),TIME('17:00:00'))=TIME(0)          AS 3NEq2,
       TIME(0) AS Time0, TIME('00:00:00') AS Time00, '00:00:00' AS Literal0000,
       TIMEDIFF(TIME('17:59:00'),TIME('17:00:00')),
       TIMEDIFF(TIME('17:00:00'),TIME('17:59:00'));
--#
-- source: t/func_sapdb.test:162
SELECT sec_to_time(3020399)=TIME('838:59:59');
--#
-- source: t/func_sapdb.test:163
SELECT sec_to_time(-3020399)=TIME('-838:59:59');
--#
-- source: t/func_sapdb.test:164
SELECT sec_to_time(-3020399)='-838:59:59';
--#
-- source: t/func_sapdb.test:165
SELECT time(sec_to_time(-3020399))=TIME('-838:59:59');
--#
-- source: t/func_sapdb.test:166
SELECT time(sec_to_time(-3020399))=TIME('-838:59:58');
--#
-- source: t/func_sapdb.test:174
SELECT maketime(-1,0,1)='-01:00:01';
--#
-- source: t/func_sapdb.test:175
SELECT TIME(maketime(-1,0,1))=CAST('-01:00:01' AS TIME);
--#
-- source: t/func_sapdb.test:176
SELECT maketime(-1,0,1)=CAST('-01:00:01' AS TIME);
--#
-- source: t/func_sapdb.test:177
SELECT maketime(1,0,1)=CAST('01:00:01' AS TIME);
--#
-- source: t/func_sapdb.test:178
SELECT maketime(1,0,1)=CAST('01:00:02' AS TIME);
--#
-- source: t/func_set.test:6
select interval(55,10,20,30,40,50,60,70,80,90,100),interval(3,1,1+1,1+1+1+1),field("IBM","NCA","ICL","SUN","IBM","DIGITAL"),field("A","B","C"),elt(2,"ONE","TWO","THREE"),interval(0,1,2,3,4),elt(1,1,2,3)|0,elt(1,1.1,1.2,1.3)+0;
--#
-- source: t/func_set.test:7
explain select INTERVAL(55,10,20,30,40,50,60,70,80,90,100),interval(3,1,1+1,1+1+1+1),field("IBM","NCA","ICL","SUN","IBM","DIGITAL"),field("A","B","C"),elt(2,"ONE","TWO","THREE"),interval(0,1,2,3,4),elt(1,1,2,3)|0,elt(1,1.1,1.2,1.3)+0;
--#
-- source: t/func_set.test:9
SELECT INTERVAL(13, 7, 14, 21, 28, 35, 42, 49, 56);
--#
-- source: t/func_set.test:10
SELECT INTERVAL(13, 7, 14, 21, 28, 35, 42, 49, 56, 77);
--#
-- source: t/func_set.test:12
select find_in_set("b","a,b,c"),find_in_set("c","a,b,c"),find_in_set("dd","a,bbb,dd"),find_in_set("bbb","a,bbb,dd");
--#
-- source: t/func_set.test:13
select find_in_set("d","a,b,c"),find_in_set("dd","a,bbb,d"),find_in_set("bb","a,bbb,dd");
--#
-- source: t/func_set.test:14
select make_set(0,'a','b','c'),make_set(-1,'a','b','c'),make_set(1,'a','b','c'),make_set(2,'a','b','c'),make_set(1+2,concat('a','b'),'c');
--#
-- source: t/func_set.test:15
select make_set(NULL,'a','b','c'),make_set(1|4,'a',NULL,'c'),make_set(1+2,'a',NULL,'c');
--#
-- source: t/func_set.test:16
select export_set(9,"Y","N","-",5),export_set(9,"Y","N"),export_set(9,"Y","N","");
--#
-- source: t/func_set.test:21
select elt(2,1),field(NULL,"a","b","c");
--#
-- source: t/func_set.test:22
select field("b","a",NULL),field(1,0,NULL)+0,field(1.0,0.0,NULL)+0.0,field(1.0e1,0.0e1,NULL)+0.0e1;
--#
-- source: t/func_set.test:23
select field(NULL,"a",NULL),field(NULL,0,NULL)+0,field(NULL,0.0,NULL)+0.0,field(NULL,0.0e1,NULL)+0.0e1;
--#
-- source: t/func_set.test:24
select find_in_set("","a,b,c"),find_in_set("","a,b,c,"),find_in_set("",",a,b,c");
--#
-- source: t/func_set.test:25
select find_in_set("abc","abc"),find_in_set("ab","abc"),find_in_set("abcd","abc");
--#
-- source: t/func_set.test:26
select interval(null, 1, 10, 100);
--#
-- source: t/func_set.test:36
create  table t1 (id int(10) not null unique);
--#
-- source: t/func_set.test:37
create  table t2 (id int(10) not null primary key, val int(10) not null);
--#
-- source: t/func_set.test:38
insert into t1 values (1),(2),(4);
--#
-- source: t/func_set.test:39
insert into t2 values (1,1),(2,1),(3,1),(4,2);
--#
-- source: t/func_set.test:41
select one.id, elt(two.val,'one','two') from t1 one, t2 two where two.id=one.id;
--#
-- source: t/func_set.test:42
select one.id, elt(two.val,'one','two') from t1 one, t2 two where two.id=one.id order by one.id;
--#
-- source: t/func_set.test:56
select find_in_set('1','3,1,');
--#
-- source: t/func_set.test:63
SELECT INTERVAL(0.0, NULL);
--#
-- source: t/func_set.test:64
SELECT INTERVAL(0.0, CAST(NULL AS DECIMAL));
--#
-- source: t/func_set.test:65
SELECT INTERVAL(0.0, CAST(DATE(NULL) AS DECIMAL));
--#
-- source: t/func_set.test:66
SELECT INTERVAL(0.0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);
--#
-- source: t/func_set.test:67
SELECT INTERVAL(0.0, CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), 
  CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), 
  CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL), CAST(NULL AS DECIMAL));
--#
-- source: t/func_set.test:70
SELECT INTERVAL(0.0, CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL),
  CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL),
  CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL),
  CAST(DATE(NULL) AS DECIMAL), CAST(DATE(NULL) AS DECIMAL));
--#
-- source: t/func_set.test:83
create table t1 (f1 set('test1','test2','test3') character set utf8mb3 default null)
default charset=latin1;
--#
-- source: t/func_set.test:85
insert into t1 values (''),(null),(null),(''),(''),('');
--#
-- source: t/func_set.test:87
select find_in_set(f1,f1) as a from t1,(select find_in_set(f1,f1) as b from t1) a;
--#
-- source: t/func_set.test:92
CREATE TABLE t1( a SET('a', 'b', 'c') );
--#
-- source: t/func_set.test:93
CREATE TABLE t2( a SET('a', 'b', 'c') );
--#
-- source: t/func_set.test:95
INSERT IGNORE INTO t1 VALUES ('d');
--#
-- source: t/func_set.test:96
INSERT INTO t2 VALUES ('');
--#
-- source: t/func_set.test:107
CREATE TABLE t1(days set('1','2','3','4','5','6','7'));
--#
-- source: t/func_set.test:108
INSERT INTO t1 VALUES('1,2,3,4,5,6,7'), (NULL), ('1,2,3,4,5,6,7');
--#
-- source: t/func_set.test:115
SELECT * FROM t1 WHERE FIND_IN_SET(7, days);
--#
-- source: t/func_set.test:116
SELECT * FROM t1 WHERE FIND_IN_SET(8, days);
--#
-- source: t/func_set.test:117
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, days);
--#
-- source: t/func_set.test:118
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, days) IS UNKNOWN;
--#
-- source: t/func_set.test:119
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, NULL);
--#
-- source: t/func_set.test:120
SELECT * FROM t1 WHERE FIND_IN_SET(NULL, NULL) IS UNKNOWN;
--#
-- source: t/func_set.test:129
CREATE TABLE t1 (a INT, b CHAR NOT NULL);
--#
-- source: t/func_set.test:130
INSERT INTO t1 VALUES (NULL,'1'),(NULL,'1');
--#
-- source: t/func_set.test:131
SELECT COUNT(*) FROM t1 GROUP BY MAKE_SET(a,b);
--#
-- source: t/func_set.test:141
do
nullif( ( rtrim( make_set((cast(('%S') as unsigned)),
                          (point((0xaf),(''))))
               )
        ), (''))
;
--#
-- source: t/func_set.test:148
do
dayofmonth( ( not( trim( trailing( convert((''), binary(4)))
                   from( make_set( ('>>'), ('`'))))
                 )))
;
--#
-- source: t/func_set.test:154
do quote(make_set((''), (cast(('-2147483649.1') as binary(513)))));
--#
-- source: t/func_set.test:170
SELECT 1 IN (SELECT MAKE_SET(-1, 1, (SELECT 1 FROM t)) FROM t);
--#
-- source: t/func_set.test:178
select find_in_set(json_unquote(json_set('{}','$','')),1);
--#
-- source: t/func_set.test:182
CREATE TABLE t1 (
    c varchar(40),
    z varchar(40),
    s set('alpha','bravo','charlie','delta','echo','foxtrot','golf')
);
--#
-- source: t/func_set.test:187
INSERT INTO t1 VALUES
  ('foxtrot', 'zulu', 'bravo,delta,foxtrot'),
  ('foxtrot', 'zulu', 'foxtrot'),
  ('foxtrot', 'zulu', 'alpha');
--#
-- source: t/func_set.test:192
SET @a = 'foxtrot';
--#
-- source: t/func_set.test:193
SET @z = 'zulu';
--#
-- source: t/func_set.test:195
SELECT 'using string   ' as param, FIND_IN_SET('foxtrot', s) as f, s FROM t1
UNION
SELECT 'using variable', FIND_IN_SET(@a, s), s FROM t1
UNION
SELECT 'using column  ', FIND_IN_SET(c, s), s FROM t1;
--#
-- source: t/func_set.test:201
SELECT 'invalid string   ' as param, FIND_IN_SET('zulu', s) as f, s FROM t1
UNION
SELECT 'invalid variable', FIND_IN_SET(@z, s), s FROM t1
UNION
SELECT 'invalid column  ', FIND_IN_SET(z, s), s FROM t1;
--#
-- source: t/func_str.test:14
select 'hello',"'hello'",'""hello""','''h''e''l''l''o''',"hel""lo",'hel\'lo';
--#
-- source: t/func_str.test:15
select 'hello' 'monty';
--#
-- source: t/func_str.test:16
select length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:17
select bit_length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:18
select char_length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:19
select length(_latin1'\n\t\n\b\0\\_\\%\\');
--#
-- source: t/func_str.test:20
select concat('monty',' was here ','again'),length('hello'),char(ascii('h')),ord('h');
--#
-- source: t/func_str.test:21
select hex(char(256));
--#
-- source: t/func_str.test:22
select locate('he','hello'),locate('he','hello',2),locate('lo','hello',2) ;
--#
-- source: t/func_str.test:27
SELECT LOCATE('d', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:28
SELECT LOCATE(x'44', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:30
SELECT POSITION('d' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:31
SELECT POSITION(x'44' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:33
SELECT INSTR(_utf8mb4'abcdef', 'd');
--#
-- source: t/func_str.test:34
SELECT INSTR(_utf8mb4'abcdef', x'44');
--#
-- source: t/func_str.test:37
SELECT LOCATE(x'64', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:39
SELECT POSITION(x'64' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:41
SELECT INSTR(_utf8mb4'abcdef', x'64');
--#
-- source: t/func_str.test:45
SELECT LOCATE(x'ff', _utf8mb4'abcdef');
--#
-- source: t/func_str.test:48
SELECT POSITION(x'ff' IN _utf8mb4'abcdef');
--#
-- source: t/func_str.test:51
SELECT INSTR(_utf8mb4'abcdef', x'ff');
--#
-- source: t/func_str.test:57
select left('hello',null), right('hello',null);
--#
-- source: t/func_str.test:58
select left('hello',2),right('hello',2),substring('hello',2,2),mid('hello',1,5) ;
--#
-- source: t/func_str.test:59
select concat('',left(right(concat('what ',concat('is ','happening')),9),4),'',substring('monty',5,1)) ;
--#
-- source: t/func_str.test:60
select substring_index('www.tcx.se','.',-2),substring_index('www.tcx.se','.',1);
--#
-- source: t/func_str.test:61
select substring_index('www.tcx.se','tcx',1),substring_index('www.tcx.se','tcx',-1);
--#
-- source: t/func_str.test:62
select substring_index('.tcx.se','.',-2),substring_index('.tcx.se','.tcx',-1);
--#
-- source: t/func_str.test:63
select substring_index('aaaaaaaaa1','a',1);
--#
-- source: t/func_str.test:64
select substring_index('aaaaaaaaa1','aa',1);
--#
-- source: t/func_str.test:65
select substring_index('aaaaaaaaa1','aa',2);
--#
-- source: t/func_str.test:66
select substring_index('aaaaaaaaa1','aa',3);
--#
-- source: t/func_str.test:67
select substring_index('aaaaaaaaa1','aa',4);
--#
-- source: t/func_str.test:68
select substring_index('aaaaaaaaa1','aa',5);
--#
-- source: t/func_str.test:69
select substring_index('aaaaaaaaa1','aaa',1);
--#
-- source: t/func_str.test:70
select substring_index('aaaaaaaaa1','aaa',2);
--#
-- source: t/func_str.test:71
select substring_index('aaaaaaaaa1','aaa',3);
--#
-- source: t/func_str.test:72
select substring_index('aaaaaaaaa1','aaa',4);
--#
-- source: t/func_str.test:73
select substring_index('aaaaaaaaa1','aaaa',1);
--#
-- source: t/func_str.test:74
select substring_index('aaaaaaaaa1','aaaa',2);
--#
-- source: t/func_str.test:75
select substring_index('aaaaaaaaa1','1',1);
--#
-- source: t/func_str.test:76
select substring_index('aaaaaaaaa1','a',-1);
--#
-- source: t/func_str.test:77
select substring_index('aaaaaaaaa1','aa',-1);
--#
-- source: t/func_str.test:78
select substring_index('aaaaaaaaa1','aa',-2);
--#
-- source: t/func_str.test:79
select substring_index('aaaaaaaaa1','aa',-3);
--#
-- source: t/func_str.test:80
select substring_index('aaaaaaaaa1','aa',-4);
--#
-- source: t/func_str.test:81
select substring_index('aaaaaaaaa1','aa',-5);
--#
-- source: t/func_str.test:82
select substring_index('aaaaaaaaa1','aaa',-1);
--#
-- source: t/func_str.test:83
select substring_index('aaaaaaaaa1','aaa',-2);
--#
-- source: t/func_str.test:84
select substring_index('aaaaaaaaa1','aaa',-3);
--#
-- source: t/func_str.test:85
select substring_index('aaaaaaaaa1','aaa',-4);
--#
-- source: t/func_str.test:86
select substring_index('the king of thethe hill','the',-2);
--#
-- source: t/func_str.test:87
select substring_index('the king of the the hill','the',-2);
--#
-- source: t/func_str.test:89
select substring_index('the king of the  the hill',' the ',-1);
--#
-- source: t/func_str.test:90
select substring_index('the king of the  the hill',' the ',-2);
--#
-- source: t/func_str.test:91
select substring_index('the king of the  the hill',' ',-1);
--#
-- source: t/func_str.test:92
select substring_index('the king of the  the hill',' ',-2);
--#
-- source: t/func_str.test:93
select substring_index('the king of the  the hill',' ',-3);
--#
-- source: t/func_str.test:94
select substring_index('the king of the  the hill',' ',-4);
--#
-- source: t/func_str.test:95
select substring_index('the king of the  the hill',' ',-5);
--#
-- source: t/func_str.test:96
select substring_index('the king of the.the hill','the',-2);
--#
-- source: t/func_str.test:97
select substring_index('the king of thethethe.the hill','the',-3);
--#
-- source: t/func_str.test:98
select substring_index('the king of thethethe.the hill','the',-1);
--#
-- source: t/func_str.test:99
select substring_index('the king of the the hill','the',1);
--#
-- source: t/func_str.test:100
select substring_index('the king of the the hill','the',2);
--#
-- source: t/func_str.test:101
select substring_index('the king of the the hill','the',3);
--#
-- source: t/func_str.test:103
select concat(':',ltrim('  left  '),':',rtrim('  right  '),':');
--#
-- source: t/func_str.test:104
select concat(':',trim(leading from '  left  '),':',trim(trailing from '  right  '),':');
--#
-- source: t/func_str.test:105
select concat(':',trim(LEADING FROM ' left'),':',trim(TRAILING FROM ' right '),':');
--#
-- source: t/func_str.test:106
select concat(':',trim(' m '),':',trim(BOTH FROM ' y '),':',trim('*' FROM '*s*'),':');
--#
-- source: t/func_str.test:107
select concat(':',trim(BOTH 'ab' FROM 'ababmyabab'),':',trim(BOTH '*' FROM '***sql'),':');
--#
-- source: t/func_str.test:108
select concat(':',trim(LEADING '.*' FROM '.*my'),':',trim(TRAILING '.*' FROM 'sql.*.*'),':');
--#
-- source: t/func_str.test:109
select TRIM("foo" FROM "foo"), TRIM("foo" FROM "foook"), TRIM("foo" FROM "okfoo");
--#
-- source: t/func_str.test:111
select concat_ws(', ','monty','was here','again');
--#
-- source: t/func_str.test:112
select concat_ws(NULL,'a'),concat_ws(',',NULL,'');
--#
-- source: t/func_str.test:113
select concat_ws(',','',NULL,'a');
--#
-- source: t/func_str.test:114
SELECT CONCAT('"',CONCAT_WS('";"',repeat('a',60),repeat('b',60),repeat('c',60),repeat('d',100)), '"');
--#
-- source: t/func_str.test:117
select replace('aaaa','a','b'),replace('aaaa','aa','b'),replace('aaaa','a','bb'),replace('aaaa','','b'),replace('bbbb','a','c');
--#
-- source: t/func_str.test:118
select replace(concat(lcase(concat('THIS',' ','IS',' ','A',' ')),ucase('false'),' ','test'),'FALSE','REAL') ;
--#
-- source: t/func_str.test:121
select 'Glazgo' sounds like 'Liverpool';
--#
-- source: t/func_str.test:122
select null sounds like 'null';
--#
-- source: t/func_str.test:123
select 'null' sounds like null;
--#
-- source: t/func_str.test:124
select null sounds like null;
--#
-- source: t/func_str.test:125
select crc32("123");
--#
-- source: t/func_str.test:126
select aes_decrypt(aes_encrypt('abc','1'),'1');
--#
-- source: t/func_str.test:127
select aes_decrypt(aes_encrypt('abc','1'),1);
--#
-- source: t/func_str.test:128
select aes_encrypt(NULL,"a");
--#
-- source: t/func_str.test:129
select aes_encrypt("a",NULL);
--#
-- source: t/func_str.test:130
select aes_decrypt(NULL,"a");
--#
-- source: t/func_str.test:131
select aes_decrypt("a",NULL);
--#
-- source: t/func_str.test:132
select aes_decrypt("a","a");
--#
-- source: t/func_str.test:133
select aes_decrypt(aes_encrypt("","a"),"a");
--#
-- source: t/func_str.test:134
select repeat('monty',5),concat('*',space(5),'*');
--#
-- source: t/func_str.test:135
select reverse('abc'),reverse('abcd');
--#
-- source: t/func_str.test:136
select rpad('a',4,'1'),rpad('a',4,'12'),rpad('abcd',3,'12'), rpad(11, 10 , 22), rpad("ab", 10, 22);
--#
-- source: t/func_str.test:137
select lpad('a',4,'1'),lpad('a',4,'12'),lpad('abcd',3,'12'), lpad(11, 10 , 22);
--#
-- source: t/func_str.test:138
select rpad(741653838,17,'0'),lpad(741653838,17,'0');
--#
-- source: t/func_str.test:139
select rpad('abcd',7,'ab'),lpad('abcd',7,'ab');
--#
-- source: t/func_str.test:140
select rpad('abcd',1,'ab'),lpad('abcd',1,'ab');
--#
-- source: t/func_str.test:141
select rpad('STRING', 20, CONCAT('p','a','d') );
--#
-- source: t/func_str.test:142
select lpad('STRING', 20, CONCAT('p','a','d') );
--#
-- source: t/func_str.test:144
select LEAST(NULL,'HARRY','HARRIOT',NULL,'HAROLD'),GREATEST(NULL,'HARRY','HARRIOT',NULL,'HAROLD');
--#
-- source: t/func_str.test:145
select least(1,2,3) | greatest(16,32,8), least(5,4)*1,greatest(-1.0,1.0)*1,least(3,2,1)*1.0,greatest(1,1.1,1.0),least("10",9),greatest("A","B","0");
--#
-- source: t/func_str.test:147
select quote('\'\"\\test');
--#
-- source: t/func_str.test:148
select quote(concat('abc\'', '\\cba'));
--#
-- source: t/func_str.test:149
select quote(1/0), quote('\0\Z');
--#
-- source: t/func_str.test:150
select length(quote(concat(char(0),"test")));
--#
-- source: t/func_str.test:151
select hex(quote(concat(char(224),char(227),char(230),char(231),char(232),char(234),char(235))));
--#
-- source: t/func_str.test:152
select unhex(hex("foobar")), hex(unhex("1234567890ABCDEF")), unhex("345678"), unhex(NULL);
--#
-- source: t/func_str.test:153
select hex(unhex("1")), hex(unhex("12")), hex(unhex("123")), hex(unhex("1234")), hex(unhex("12345")), hex(unhex("123456"));
--#
-- source: t/func_str.test:159
select concat('a', quote(NULL));
--#
-- source: t/func_str.test:165
select reverse("");
--#
-- source: t/func_str.test:166
select insert("aa",100,1,"b"),insert("aa",1,3,"b"),left("aa",-1),substring("a",1,2);
--#
-- source: t/func_str.test:167
select elt(2,1),field(NULL,"a","b","c"),reverse("");
--#
-- source: t/func_str.test:168
select locate("a","b",2),locate("","a",1);
--#
-- source: t/func_str.test:169
select ltrim("a"),rtrim("a"),trim(BOTH "" from "a"),trim(BOTH " " from "a");
--#
-- source: t/func_str.test:170
select concat("1","2")|0,concat("1",".5")+0.0;
--#
-- source: t/func_str.test:171
select substring_index("www.tcx.se","",3);
--#
-- source: t/func_str.test:172
select length(repeat("a",100000000)),length(repeat("a",1000*64));
--#
-- source: t/func_str.test:173
select position("0" in "baaa" in (1)),position("0" in "1" in (1,2,3)),position("sql" in ("mysql"));
--#
-- source: t/func_str.test:175
select length(repeat("a",65500)),length(concat(repeat("a",32000),repeat("a",32000))),length(replace("aaaaa","a",concat(repeat("a",10000)))),length(insert(repeat("a",40000),1,30000,repeat("b",50000)));
--#
-- source: t/func_str.test:176
select length(repeat("a",1000000)),length(concat(repeat("a",32000),repeat("a",32000),repeat("a",32000))),length(replace("aaaaa","a",concat(repeat("a",32000)))),length(insert(repeat("a",48000),1,1000,repeat("a",48000)));
--#
-- source: t/func_str.test:182
create table t1 ( domain char(50) );
--#
-- source: t/func_str.test:183
insert into t1 VALUES ("hello.de" ), ("test.de" );
--#
-- source: t/func_str.test:184
select domain from t1 where concat('@', trim(leading '.' from concat('.', domain))) = '@hello.de';
--#
-- source: t/func_str.test:185
select domain from t1 where concat('@', trim(leading '.' from concat('.', domain))) = '@test.de';
--#
-- source: t/func_str.test:192
CREATE TABLE t1 (i int, j int);
--#
-- source: t/func_str.test:193
INSERT INTO t1 VALUES (1,1),(2,2);
--#
-- source: t/func_str.test:194
SELECT DISTINCT i, ELT(j, '345', '34') FROM t1;
--#
-- source: t/func_str.test:201
create table t1(a char(4));
--#
-- source: t/func_str.test:202
insert into t1 values ('one'),(NULL),('two'),('four');
--#
-- source: t/func_str.test:203
select a, quote(a), isnull(quote(a)), quote(a) is null, ifnull(quote(a), 'n') from t1;
--#
-- source: t/func_str.test:210
select trim(trailing 'foo' from 'foo');
--#
-- source: t/func_str.test:211
select trim(leading 'foo' from 'foo');
--#
-- source: t/func_str.test:218
select quote(ltrim(concat('    ', 'a')));
--#
-- source: t/func_str.test:219
select quote(trim(concat('    ', 'a')));
--#
-- source: t/func_str.test:222
CREATE TABLE t1 SELECT 1 UNION SELECT 2 UNION SELECT 3;
--#
-- source: t/func_str.test:223
SELECT QUOTE('A') FROM t1;
--#
-- source: t/func_str.test:232
SELECT '1' COLLATE latin1_swedish_ci = '1' COLLATE latin1_swedish_ci;
--#
-- source: t/func_str.test:233
SELECT CONCAT('1' COLLATE latin1_swedish_ci, '2' COLLATE latin1_swedish_ci);
--#
-- source: t/func_str.test:238
SELECT '1' COLLATE latin1_swedish_ci = '1' COLLATE latin1_general_ci;
--#
-- source: t/func_str.test:240
SELECT CONCAT('1' COLLATE latin1_swedish_ci, '2' COLLATE latin1_general_ci);
--#
-- source: t/func_str.test:244
SELECT '1' COLLATE latin1_swedish_ci = '1';
--#
-- source: t/func_str.test:245
SELECT CONCAT('1' COLLATE latin1_swedish_ci, '2');
--#
-- source: t/func_str.test:249
CREATE TABLE t1(
  b0 VARBINARY(10),
  c0 VARCHAR(10) COLLATE utf8mb4_bin,
  c1 VARCHAR(10) COLLATE utf8mb4_0900_ai_ci,
  c2 VARCHAR(10) COLLATE utf8mb4_0900_as_cs,
  c3 VARCHAR(10) COLLATE utf8mb3_general_ci,
  c4 VARCHAR(10) COLLATE utf16_general_ci,
  c5 VARCHAR(10) COLLATE utf32_unicode_ci,
  c6 VARCHAR(10) COLLATE ascii_general_ci,
  c7 VARCHAR(10) COLLATE latin1_swedish_ci,
  c8 VARCHAR(10) COLLATE latin2_general_ci
);
--#
-- source: t/func_str.test:267
SELECT c1 = b0 FROM t1;
--#
-- source: t/func_str.test:268
SELECT CONCAT(c1, b0) FROM t1;
--#
-- source: t/func_str.test:272
SELECT c1 = c0 FROM t1;
--#
-- source: t/func_str.test:273
SELECT CONCAT(c1, c0) FROM t1;
--#
-- source: t/func_str.test:278
SELECT c1 = c2 FROM t1;
--#
-- source: t/func_str.test:279
SELECT CONCAT(c1, c2) FROM t1;
--#
-- source: t/func_str.test:283
SELECT c1 = c3 FROM t1;
--#
-- source: t/func_str.test:284
SELECT CONCAT(c1, c3) FROM t1;
--#
-- source: t/func_str.test:286
SELECT c1 = c4 FROM t1;
--#
-- source: t/func_str.test:287
SELECT CONCAT(c1, c4) FROM t1;
--#
-- source: t/func_str.test:289
SELECT c1 = c5 FROM t1;
--#
-- source: t/func_str.test:290
SELECT CONCAT(c1, c5) FROM t1;
--#
-- source: t/func_str.test:294
SELECT c1 = c6 FROM t1;
--#
-- source: t/func_str.test:295
SELECT CONCAT(c1, c6) FROM t1;
--#
-- source: t/func_str.test:297
SELECT c1 = c7 FROM t1;
--#
-- source: t/func_str.test:298
SELECT CONCAT(c1, c7) FROM t1;
--#
-- source: t/func_str.test:300
SELECT c1 = c8 FROM t1;
--#
-- source: t/func_str.test:301
SELECT CONCAT(c1, c8) FROM t1;
--#
-- source: t/func_str.test:306
SELECT c7 = c8 FROM t1;
--#
-- source: t/func_str.test:308
SELECT CONCAT(c7, c8) FROM t1;
--#
-- source: t/func_str.test:324
select 1=_latin1'1';
--#
-- source: t/func_str.test:325
select _latin1'1'=1;
--#
-- source: t/func_str.test:326
select _latin2'1'=1;
--#
-- source: t/func_str.test:327
select 1=_latin2'1';
--#
-- source: t/func_str.test:329
select _latin1'1'=_latin2'1';
--#
-- source: t/func_str.test:330
select row('a','b','c') = row('a','b','c');
--#
-- source: t/func_str.test:331
select row('A','b','c') = row('a','b','c');
--#
-- source: t/func_str.test:332
select row('A' COLLATE latin1_bin,'b','c') = row('a','b','c');
--#
-- source: t/func_str.test:333
select row('A','b','c') = row('a' COLLATE latin1_bin,'b','c');
--#
-- source: t/func_str.test:335
select row('A' COLLATE latin1_general_ci,'b','c') = row('a' COLLATE latin1_bin,'b','c');
--#
-- source: t/func_str.test:338
select concat(_latin1'a',_latin2'a');
--#
-- source: t/func_str.test:340
select concat(_latin1'a',_latin2'a',_latin5'a');
--#
-- source: t/func_str.test:342
select concat(_latin1'a',_latin2'a',_latin5'a',_latin7'a');
--#
-- source: t/func_str.test:344
select concat_ws(_latin1'a',_latin2'a');
--#
-- source: t/func_str.test:370
SELECT c3 = CONCAT(c1, c2) FROM t1;
--#
-- source: t/func_str.test:371
SELECT GREATEST(c3, CONCAT(c1, c2)) FROM t1;
--#
-- source: t/func_str.test:373
SELECT COERCIBILITY(CONCAT(c1, c2)) FROM t1;
--#
-- source: t/func_str.test:379
SELECT CONCAT(c1, c2) = CONCAT(c1, c2) FROM t1;
--#
-- source: t/func_str.test:380
SELECT CONCAT(CONCAT(c1, c2), CONCAT(c1, c2)) FROM t1;
--#
-- source: t/func_str.test:387
select FIELD('b','A','B');
--#
-- source: t/func_str.test:388
select FIELD('B','A','B');
--#
-- source: t/func_str.test:389
select FIELD('b' COLLATE latin1_bin,'A','B');
--#
-- source: t/func_str.test:390
select FIELD('b','A' COLLATE latin1_bin,'B');
--#
-- source: t/func_str.test:391
select FIELD(_latin2'b','A','B');
--#
-- source: t/func_str.test:392
select FIELD('b',_latin2'A','B');
--#
-- source: t/func_str.test:393
select FIELD('1',_latin2'3','2',1);
--#
-- source: t/func_str.test:396
SELECT FIELD(_utf8mb4'abc', x'ff');
--#
-- source: t/func_str.test:398
select POSITION(_latin1'B' IN _latin1'abcd');
--#
-- source: t/func_str.test:399
select POSITION(_latin1'B' IN _latin1'abcd' COLLATE latin1_bin);
--#
-- source: t/func_str.test:400
select POSITION(_latin1'B' COLLATE latin1_bin IN _latin1'abcd');
--#
-- source: t/func_str.test:401
select POSITION(_latin1'B' COLLATE latin1_general_ci IN _latin1'abcd' COLLATE latin1_bin);
--#
-- source: t/func_str.test:402
select POSITION(_latin1'B' IN _latin2'abcd');
--#
-- source: t/func_str.test:404
select FIND_IN_SET(_latin1'B',_latin1'a,b,c,d');
--#
-- source: t/func_str.test:408
select FIND_IN_SET(_latin1'B',_latin1'a,b,c,d' COLLATE latin1_bin);
--#
-- source: t/func_str.test:409
select FIND_IN_SET(_latin1'B' COLLATE latin1_bin,_latin1'a,b,c,d');
--#
-- source: t/func_str.test:413
select FIND_IN_SET(_latin1'B' COLLATE latin1_general_ci,_latin1'a,b,c,d' COLLATE latin1_bin);
--#
-- source: t/func_str.test:415
select FIND_IN_SET(_latin1'B',_latin2'a,b,c,d');
--#
-- source: t/func_str.test:417
select SUBSTRING_INDEX(_latin1'abcdabcdabcd',_latin1'd',2);
--#
-- source: t/func_str.test:419
select SUBSTRING_INDEX(_latin1'abcdabcdabcd' COLLATE latin1_bin,_latin1'd',2);
--#
-- source: t/func_str.test:420
select SUBSTRING_INDEX(_latin1'abcdabcdabcd',_latin1'd' COLLATE latin1_bin,2);
--#
-- source: t/func_str.test:423
select SUBSTRING_INDEX(_latin1'abcdabcdabcd',_latin2'd',2);
--#
-- source: t/func_str.test:426
select SUBSTRING_INDEX(_latin1'abcdabcdabcd' COLLATE latin1_general_ci,_latin1'd' COLLATE latin1_bin,2);
--#
-- source: t/func_str.test:428
select _latin1'B' between _latin1'a' and _latin1'c';
--#
-- source: t/func_str.test:429
select _latin1'B' collate latin1_bin between _latin1'a' and _latin1'c';
--#
-- source: t/func_str.test:430
select _latin1'B' between _latin1'a' collate latin1_bin and _latin1'c';
--#
-- source: t/func_str.test:431
select _latin1'B' between _latin1'a' and _latin1'c' collate latin1_bin;
--#
-- source: t/func_str.test:433
select _latin2'B' between _latin1'a' and _latin1'b';
--#
-- source: t/func_str.test:435
select _latin1'B' between _latin2'a' and _latin1'b';
--#
-- source: t/func_str.test:437
select _latin1'B' between _latin1'a' and _latin2'b';
--#
-- source: t/func_str.test:439
select _latin1'B' collate latin1_general_ci between _latin1'a' collate latin1_bin and _latin1'b';
--#
-- source: t/func_str.test:441
select _latin1'B' in (_latin1'a',_latin1'b');
--#
-- source: t/func_str.test:442
select _latin1'B' collate latin1_bin in (_latin1'a',_latin1'b');
--#
-- source: t/func_str.test:443
select _latin1'B' in (_latin1'a' collate latin1_bin,_latin1'b');
--#
-- source: t/func_str.test:444
select _latin1'B' in (_latin1'a',_latin1'b' collate latin1_bin);
--#
-- source: t/func_str.test:446
select _latin2'B' in (_latin1'a',_latin1'b');
--#
-- source: t/func_str.test:448
select _latin1'B' in (_latin2'a',_latin1'b');
--#
-- source: t/func_str.test:450
select _latin1'B' in (_latin1'a',_latin2'b');
--#
-- source: t/func_str.test:452
select _latin1'B' COLLATE latin1_general_ci in (_latin1'a' COLLATE latin1_bin,_latin1'b');
--#
-- source: t/func_str.test:454
select _latin1'B' COLLATE latin1_general_ci in (_latin1'a',_latin1'b' COLLATE latin1_bin);
--#
-- source: t/func_str.test:456
select collation(bin(130)), coercibility(bin(130));
--#
-- source: t/func_str.test:457
select collation(oct(130)), coercibility(oct(130));
--#
-- source: t/func_str.test:458
select collation(conv(130,16,10)), coercibility(conv(130,16,10));
--#
-- source: t/func_str.test:459
select collation(hex(130)), coercibility(hex(130));
--#
-- source: t/func_str.test:460
select collation(char(130)), coercibility(hex(130));
--#
-- source: t/func_str.test:461
select collation(format(130,10)), coercibility(format(130,10));
--#
-- source: t/func_str.test:462
select collation(lcase(_latin2'a')), coercibility(lcase(_latin2'a'));
--#
-- source: t/func_str.test:463
select collation(ucase(_latin2'a')), coercibility(ucase(_latin2'a'));
--#
-- source: t/func_str.test:464
select collation(left(_latin2'a',1)), coercibility(left(_latin2'a',1));
--#
-- source: t/func_str.test:465
select collation(right(_latin2'a',1)), coercibility(right(_latin2'a',1));
--#
-- source: t/func_str.test:466
select collation(substring(_latin2'a',1,1)), coercibility(substring(_latin2'a',1,1));
--#
-- source: t/func_str.test:467
select collation(concat(_latin2'a',_latin2'b')), coercibility(concat(_latin2'a',_latin2'b'));
--#
-- source: t/func_str.test:468
select collation(lpad(_latin2'a',4,_latin2'b')), coercibility(lpad(_latin2'a',4,_latin2'b'));
--#
-- source: t/func_str.test:469
select collation(rpad(_latin2'a',4,_latin2'b')), coercibility(rpad(_latin2'a',4,_latin2'b'));
--#
-- source: t/func_str.test:470
select collation(concat_ws(_latin2'a',_latin2'b')), coercibility(concat_ws(_latin2'a',_latin2'b'));
--#
-- source: t/func_str.test:471
select collation(make_set(255,_latin2'a',_latin2'b',_latin2'c')), coercibility(make_set(255,_latin2'a',_latin2'b',_latin2'c'));
--#
-- source: t/func_str.test:472
select collation(export_set(255,_latin2'y',_latin2'n',_latin2' ')), coercibility(export_set(255,_latin2'y',_latin2'n',_latin2' '));
--#
-- source: t/func_str.test:473
select collation(trim(_latin2' a ')), coercibility(trim(_latin2' a '));
--#
-- source: t/func_str.test:474
select collation(ltrim(_latin2' a ')), coercibility(ltrim(_latin2' a '));
--#
-- source: t/func_str.test:475
select collation(rtrim(_latin2' a ')), coercibility(rtrim(_latin2' a '));
--#
-- source: t/func_str.test:476
select collation(trim(LEADING _latin2' ' FROM _latin2'a')), coercibility(trim(LEADING _latin2'a' FROM _latin2'a'));
--#
-- source: t/func_str.test:477
select collation(trim(TRAILING _latin2' ' FROM _latin2'a')), coercibility(trim(TRAILING _latin2'a' FROM _latin2'a'));
--#
-- source: t/func_str.test:478
select collation(trim(BOTH _latin2' ' FROM _latin2'a')), coercibility(trim(BOTH _latin2'a' FROM _latin2'a'));
--#
-- source: t/func_str.test:479
select collation(repeat(_latin2'a',10)), coercibility(repeat(_latin2'a',10));
--#
-- source: t/func_str.test:480
select collation(reverse(_latin2'ab')), coercibility(reverse(_latin2'ab'));
--#
-- source: t/func_str.test:481
select collation(quote(_latin2'ab')), coercibility(quote(_latin2'ab'));
--#
-- source: t/func_str.test:482
select collation(soundex(_latin2'ab')), coercibility(soundex(_latin2'ab'));
--#
-- source: t/func_str.test:483
select collation(substring(_latin2'ab',1)), coercibility(substring(_latin2'ab',1));
--#
-- source: t/func_str.test:484
select collation(insert(_latin2'abcd',2,3,_latin2'ef')), coercibility(insert(_latin2'abcd',2,3,_latin2'ef'));
--#
-- source: t/func_str.test:485
select collation(replace(_latin2'abcd',_latin2'b',_latin2'B')), coercibility(replace(_latin2'abcd',_latin2'b',_latin2'B'));
--#
-- source: t/func_str.test:490
create table t1 charset latin1
select
  bin(130),
  oct(130),
  conv(130,16,10),
  hex(130),
  char(130),
  format(130,10),
  left(_latin2'a',1),
  right(_latin2'a',1), 
  lcase(_latin2'a'), 
  ucase(_latin2'a'),
  substring(_latin2'a',1,1),
  concat(_latin2'a',_latin2'b'),
  lpad(_latin2'a',4,_latin2'b'),
  rpad(_latin2'a',4,_latin2'b'),
  concat_ws(_latin2'a',_latin2'b'),
  make_set(255,_latin2'a',_latin2'b',_latin2'c'),
  export_set(255,_latin2'y',_latin2'n',_latin2' '),
  trim(_latin2' a '),
  ltrim(_latin2' a '),
  rtrim(_latin2' a '),
  trim(LEADING _latin2' ' FROM _latin2' a '),
  trim(TRAILING _latin2' ' FROM _latin2' a '),
  trim(BOTH _latin2' ' FROM _latin2' a '),
  repeat(_latin2'a',10),
  reverse(_latin2'ab'),
  quote(_latin2'ab'),
  soundex(_latin2'ab'),
  substring(_latin2'ab',1),
  insert(_latin2'abcd',2,3,_latin2'ef'),
  replace(_latin2'abcd',_latin2'b',_latin2'B')
;
--#
-- source: t/func_str.test:531
select charset(a), collation(a), coercibility(a) from t1;
--#
-- source: t/func_str.test:533
select charset(null), collation(null), coercibility(null);
--#
-- source: t/func_str.test:540
INSERT INTO t2 VALUES (2,2),(3,3);
--#
-- source: t/func_str.test:541
select t1.*,t2.* from t1 left join t2 on (t1.b=t2.b)
where collation(t2.a) = _utf8mb3'binary' order by t1.a,t2.a;
--#
-- source: t/func_str.test:543
select t1.*,t2.* from t1 left join t2 on (t1.b=t2.b)
where charset(t2.a) = _utf8mb3'binary' order by t1.a,t2.a;
--#
-- source: t/func_str.test:545
select t1.*,t2.* from t1 left join t2 on (t1.b=t2.b)
where coercibility(t2.a) = 5 order by t1.a,t2.a;
--#
-- source: t/func_str.test:552
select SUBSTR('abcdefg',3,2);
--#
-- source: t/func_str.test:553
select SUBSTRING('abcdefg',3,2);
--#
-- source: t/func_str.test:554
select SUBSTR('abcdefg',-3,2) FROM DUAL;
--#
-- source: t/func_str.test:555
select SUBSTR('abcdefg',-1,5) FROM DUAL;
--#
-- source: t/func_str.test:556
select SUBSTR('abcdefg',0,0) FROM DUAL;
--#
-- source: t/func_str.test:557
select SUBSTR('abcdefg',-1,-1) FROM DUAL;
--#
-- source: t/func_str.test:558
select SUBSTR('abcdefg',1,-1) FROM DUAL;
--#
-- source: t/func_str.test:564
create table t7 (s1 char) charset latin1;
--#
-- source: t/func_str.test:566
select * from t7
where concat(s1 collate latin1_general_ci,s1 collate latin1_swedish_ci) = 'AA';
--#
-- source: t/func_str.test:568
drop table t7;
--#
-- source: t/func_str.test:570
select substring_index("1abcd;2abcd;3abcd;4abcd", ';', 2),substring_index("1abcd;2abcd;3abcd;4abcd", ';', -2);
--#
-- source: t/func_str.test:572
explain select soundex('');
--#
-- source: t/func_str.test:573
explain select 'mood' sounds like 'mud';
--#
-- source: t/func_str.test:574
explain select aes_decrypt(aes_encrypt('abc','1'),'1');
--#
-- source: t/func_str.test:575
explain select concat('*',space(5),'*');
--#
-- source: t/func_str.test:576
explain select reverse('abc');
--#
-- source: t/func_str.test:577
explain select rpad('a',4,'1');
--#
-- source: t/func_str.test:578
explain select lpad('a',4,'1');
--#
-- source: t/func_str.test:579
explain select concat_ws(',','',NULL,'a');
--#
-- source: t/func_str.test:580
explain select make_set(255,_latin2'a', _latin2'b', _latin2'c');
--#
-- source: t/func_str.test:581
explain select elt(2,1);
--#
-- source: t/func_str.test:582
explain select locate("a","b",2);
--#
-- source: t/func_str.test:583
explain select format(130,10);
--#
-- source: t/func_str.test:584
explain select char(0);
--#
-- source: t/func_str.test:585
explain select conv(130,16,10);
--#
-- source: t/func_str.test:586
explain select hex(130);
--#
-- source: t/func_str.test:588
explain select export_set(255,_latin2'y', _latin2'n', _latin2' ');
--#
-- source: t/func_str.test:589
explain select FIELD('b' COLLATE latin1_bin,'A','B');
--#
-- source: t/func_str.test:590
explain select FIND_IN_SET(_latin1'B', _latin1'a,b,c,d');
--#
-- source: t/func_str.test:591
explain select collation(conv(130,16,10));
--#
-- source: t/func_str.test:592
explain select coercibility(conv(130,16,10));
--#
-- source: t/func_str.test:593
explain select length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:594
explain select bit_length('\n\t\r\b\0\_\%\\');
--#
-- source: t/func_str.test:596
explain select concat('monty',' was here ','again');
--#
-- source: t/func_str.test:597
explain select length('hello');
--#
-- source: t/func_str.test:598
explain select char(ascii('h'));
--#
-- source: t/func_str.test:599
explain select ord('h');
--#
-- source: t/func_str.test:600
explain select quote(1/0);
--#
-- source: t/func_str.test:601
explain select crc32("123");
--#
-- source: t/func_str.test:602
explain select replace('aaaa','a','b');
--#
-- source: t/func_str.test:603
explain select insert('txs',2,1,'hi');
--#
-- source: t/func_str.test:604
explain select left(_latin2'a',1);
--#
-- source: t/func_str.test:605
explain select right(_latin2'a',1);
--#
-- source: t/func_str.test:606
explain select lcase(_latin2'a');
--#
-- source: t/func_str.test:607
explain select ucase(_latin2'a');
--#
-- source: t/func_str.test:608
explain select SUBSTR('abcdefg',3,2);
--#
-- source: t/func_str.test:609
explain select substring_index("1abcd;2abcd;3abcd;4abcd", ';', 2);
--#
-- source: t/func_str.test:610
explain select trim(_latin2' a ');
--#
-- source: t/func_str.test:611
explain select ltrim(_latin2' a ');
--#
-- source: t/func_str.test:612
explain select rtrim(_latin2' a ');
--#
-- source: t/func_str.test:618
SELECT lpad(12345, 5, "#");
--#
-- source: t/func_str.test:624
SELECT conv(71, 10, 36), conv('1Z', 36, 10);
--#
-- source: t/func_str.test:625
SELECT conv(71, 10, 37), conv('1Z', 37, 10), conv(0,1,10),conv(0,0,10), conv(0,-1,10);
--#
-- source: t/func_str.test:631
create table t1 (id int(1), str varchar(10)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/func_str.test:632
insert into t1 values (1,'aaaaaaaaaa'), (2,'bbbbbbbbbb');
--#
-- source: t/func_str.test:633
create table t2 (id int(1), str varchar(10)) DEFAULT CHARSET=utf8mb3;
--#
-- source: t/func_str.test:634
insert into t2 values (1,'cccccccccc'), (2,'dddddddddd');
--#
-- source: t/func_str.test:635
select substring(concat(t1.str, t2.str), 1, 15) "name" from t1, t2 
where t2.id=t1.id order by name;
--#
-- source: t/func_str.test:643
create table t1 (c1 INT, c2 INT UNSIGNED);
--#
-- source: t/func_str.test:644
insert ignore into t1 values ('21474836461','21474836461');
--#
-- source: t/func_str.test:645
insert ignore into t1 values ('-21474836461','-21474836461');
--#
-- source: t/func_str.test:654
select left(1234, 3) + 0;
--#
-- source: t/func_str.test:659
create table t1 (a int not null primary key, b varchar(40), c datetime);
--#
-- source: t/func_str.test:660
insert into t1 (a,b,c) values (1,'Tom','2004-12-10 12:13:14'),(2,'ball games','2004-12-10 12:13:14'), (3,'Basil','2004-12-10 12:13:14'), (4,'Dean','2004-12-10 12:13:14'),(5,'Ellis','2004-12-10 12:13:14'), (6,'Serg','2004-12-10 12:13:14'), (7,'Sergei','2004-12-10 12:13:14'),(8,'Georg','2004-12-10 12:13:14'),(9,'Salle','2004-12-10 12:13:14'),(10,'Sinisa','2004-12-10 12:13:14');
--#
-- source: t/func_str.test:661
select count(*) as total, left(c,10) as reg from t1 group by reg order by reg desc limit 0,12;
--#
-- source: t/func_str.test:669
select trim(null from 'kate') as "must_be_null";
--#
-- source: t/func_str.test:670
select trim('xyz' from null) as "must_be_null";
--#
-- source: t/func_str.test:671
select trim(leading NULL from 'kate') as "must_be_null";
--#
-- source: t/func_str.test:672
select trim(trailing NULL from 'xyz') as "must_be_null";
--#
-- source: t/func_str.test:677
SELECT CHAR(NULL,121,83,81,'76') as my_column;
--#
-- source: t/func_str.test:678
SELECT CHAR_LENGTH(CHAR(NULL,121,83,81,'76')) as my_column;
--#
-- source: t/func_str.test:683
CREATE TABLE t1 (id int PRIMARY KEY, str char(255) NOT NULL) charset latin1;
--#
-- source: t/func_str.test:684
CREATE TABLE t2 (id int NOT NULL UNIQUE);
--#
-- source: t/func_str.test:686
INSERT INTO t1 VALUES (1, aes_encrypt('foo', 'bar'));
--#
-- source: t/func_str.test:687
INSERT INTO t1 VALUES (2, 'not valid');
--#
-- source: t/func_str.test:689
SELECT t1.id, aes_decrypt(str, 'bar') FROM t1, t2 WHERE t1.id = t2.id;
--#
-- source: t/func_str.test:690
SELECT t1.id, aes_decrypt(str, 'bar') FROM t1, t2 WHERE t1.id = t2.id
 ORDER BY t1.id;
--#
-- source: t/func_str.test:698
select field(0,NULL,1,0), field("",NULL,"bar",""), field(0.0,NULL,1.0,0.0);
--#
-- source: t/func_str.test:699
select field(NULL,1,2,NULL), field(NULL,1,2,0);
--#
-- source: t/func_str.test:705
CREATE TABLE t1 (str varchar(20) PRIMARY KEY);
--#
-- source: t/func_str.test:706
CREATE TABLE t2 (num int primary key);
--#
-- source: t/func_str.test:707
INSERT INTO t1 VALUES ('notnumber');
--#
-- source: t/func_str.test:708
INSERT INTO t2 VALUES (0), (1);
--#
-- source: t/func_str.test:710
SELECT * FROM t1, t2 WHERE num=str;
--#
-- source: t/func_str.test:711
SELECT * FROM t1, t2 WHERE num=substring(str from 1 for 6);
--#
-- source: t/func_str.test:719
CREATE TABLE t1(
  id int(11) NOT NULL auto_increment,
  pc int(11) NOT NULL default '0',
  title varchar(20) default NULL,
  PRIMARY KEY (id)
);
--#
-- source: t/func_str.test:726
INSERT INTO t1 VALUES
  (1, 0, 'Main'),
  (2, 1, 'Toys'),
  (3, 1, 'Games');
--#
-- source: t/func_str.test:731
SELECT t1.id, CONCAT_WS('->', t3.title, t2.title, t1.title) as col1
  FROM t1 LEFT JOIN t1 AS t2 ON t1.pc=t2.id
          LEFT JOIN t1 AS t3 ON t2.pc=t3.id;
--#
-- source: t/func_str.test:734
SELECT t1.id, CONCAT_WS('->', t3.title, t2.title, t1.title) as col1
  FROM t1 LEFT JOIN t1 AS t2 ON t1.pc=t2.id
          LEFT JOIN t1 AS t3 ON t2.pc=t3.id
    WHERE CONCAT_WS('->', t3.title, t2.title, t1.title) LIKE '%Toys%';
--#
-- source: t/func_str.test:742
CREATE TABLE t1(
  trackid     int(10) unsigned NOT NULL auto_increment,
  trackname   varchar(100) NOT NULL default '',
  PRIMARY KEY (trackid)
);
--#
-- source: t/func_str.test:748
CREATE TABLE t2(
  artistid    int(10) unsigned NOT NULL auto_increment,
  artistname  varchar(100) NOT NULL default '',
  PRIMARY KEY (artistid)
);
--#
-- source: t/func_str.test:754
CREATE TABLE t3(
  trackid     int(10) unsigned NOT NULL,
  artistid    int(10) unsigned NOT NULL,
  PRIMARY KEY (trackid,artistid)
);
--#
-- source: t/func_str.test:760
INSERT INTO t1 VALUES (1, 'April In Paris'), (2, 'Autumn In New York');
--#
-- source: t/func_str.test:761
INSERT INTO t2 VALUES (1, 'Vernon Duke');
--#
-- source: t/func_str.test:762
INSERT INTO t3 VALUES (1,1);
--#
-- source: t/func_str.test:764
SELECT CONCAT_WS(' ', trackname, artistname) trackname, artistname
  FROM t1 LEFT JOIN t3 ON t1.trackid=t3.trackid
          LEFT JOIN t2 ON t2.artistid=t3.artistid
    WHERE CONCAT_WS(' ', trackname, artistname) LIKE '%In%';
--#
-- source: t/func_str.test:774
create table t1 (b varchar(5));
--#
-- source: t/func_str.test:775
insert t1 values ('ab'), ('abc'), ('abcd'), ('abcde');
--#
-- source: t/func_str.test:776
select *,substring(b,1),substring(b,-1),substring(b,-2),substring(b,-3),substring(b,-4),substring(b,-5) from t1;
--#
-- source: t/func_str.test:777
select * from (select *,substring(b,1),substring(b,-1),substring(b,-2),substring(b,-3),substring(b,-4),substring(b,-5) from t1) t;
--#
-- source: t/func_str.test:783
select hex(29223372036854775809) as hex_signed,
       hex(cast(29223372036854775809 as unsigned)) as hex_unsigned;
--#
-- source: t/func_str.test:785
select conv(29223372036854775809, -10, 16) as conv_signed,
       conv(29223372036854775809, 10, 16) as conv_unsigned;
--#
-- source: t/func_str.test:788
select hex(-29223372036854775809) as hex_signed,
       hex(cast(-29223372036854775809 as unsigned)) as hex_unsigned;
--#
-- source: t/func_str.test:790
select conv(-29223372036854775809, -10, 16) as conv_signed,
       conv(-29223372036854775809, 10, 16) as conv_unsigned;
--#
-- source: t/func_str.test:797
insert into t1 values (1000000000),(1);
--#
-- source: t/func_str.test:799
select lpad(i, 7, ' ') as t from t1;
--#
-- source: t/func_str.test:800
select rpad(i, 7, ' ') as t from t1;
--#
-- source: t/func_str.test:808
select load_file("lkjlkj");
--#
-- source: t/func_str.test:809
select ifnull(load_file("lkjlkj"),"it is null");
--#
-- source: t/func_str.test:815
CREATE TABLE t1 (a varchar(10));
--#
-- source: t/func_str.test:816
INSERT INTO t1 VALUES ('abc'), ('xyz');
--#
-- source: t/func_str.test:818
SELECT a, CONCAT(a,' ',a) AS c FROM t1
  HAVING LEFT(c,LENGTH(c)-INSTR(REVERSE(c)," ")) = a;
--#
-- source: t/func_str.test:821
SELECT a, CONCAT(a,' ',a) AS c FROM t1
  HAVING LEFT(CONCAT(a,' ',a),
              LENGTH(CONCAT(a,' ',a))-
                     INSTR(REVERSE(CONCAT(a,' ',a))," ")) = a;
--#
-- source: t/func_str.test:832
CREATE TABLE t1 (s varchar(10));
--#
-- source: t/func_str.test:833
INSERT INTO t1 VALUES ('yadda'), ('yaddy');
--#
-- source: t/func_str.test:835
EXPLAIN SELECT s FROM t1 WHERE TRIM(s) > 'ab';
--#
-- source: t/func_str.test:836
EXPLAIN SELECT s FROM t1 WHERE TRIM('y' FROM s) > 'ab';
--#
-- source: t/func_str.test:837
EXPLAIN SELECT s FROM t1 WHERE TRIM(LEADING 'y' FROM s) > 'ab';
--#
-- source: t/func_str.test:838
EXPLAIN SELECT s FROM t1 WHERE TRIM(TRAILING 'y' FROM s) > 'ab';
--#
-- source: t/func_str.test:839
EXPLAIN SELECT s FROM t1 WHERE TRIM(BOTH 'y' FROM s) > 'ab';
--#
-- source: t/func_str.test:845
create table t1 (d decimal default null);
--#
-- source: t/func_str.test:847
select format(d, 2) from t1;
--#
-- source: t/func_str.test:853
create table t1 (c varchar(40));
--#
-- source: t/func_str.test:854
insert into t1 values ('y,abc'),('y,abc');
--#
-- source: t/func_str.test:855
select c, substring_index(lcase(c), @q:=',', -1) as res from t1;
--#
-- source: t/func_str.test:861
select cast(rtrim('  20.06 ') as decimal(19,2));
--#
-- source: t/func_str.test:862
select cast(ltrim('  20.06 ') as decimal(19,2));
--#
-- source: t/func_str.test:863
select cast(rtrim(ltrim('  20.06 ')) as decimal(19,2));
--#
-- source: t/func_str.test:868
select conv("18383815659218730760",10,10) + 0;
--#
-- source: t/func_str.test:869
select "18383815659218730760" + 0;
--#
-- source: t/func_str.test:875
CREATE TABLE t1 (code varchar(10)) charset utf8mb4;
--#
-- source: t/func_str.test:876
INSERT INTO t1 VALUES ('a12'), ('A12'), ('a13');
--#
-- source: t/func_str.test:878
SELECT ASCII(code), code FROM t1 WHERE code='A12';
--#
-- source: t/func_str.test:879
SELECT ASCII(code), code FROM t1 WHERE code='A12' AND ASCII(code)=65;
--#
-- source: t/func_str.test:884
SELECT LENGTH(code), code FROM t1 WHERE code='A12';
--#
-- source: t/func_str.test:885
SELECT LENGTH(code), code FROM t1 WHERE code='A12' AND LENGTH(code)=5;
--#
-- source: t/func_str.test:887
ALTER TABLE t1 ADD INDEX (code);
--#
-- source: t/func_str.test:888
CREATE TABLE t2 (id varchar(10) PRIMARY KEY) charset utf8mb4;
--#
-- source: t/func_str.test:889
INSERT INTO t2 VALUES ('a11'), ('a12'), ('a13'), ('a14');
--#
-- source: t/func_str.test:891
SELECT * FROM t1 INNER JOIN t2 ON t1.code=t2.id 
  WHERE t2.id='a12' AND (LENGTH(code)=5 OR code < 'a00');
--#
-- source: t/func_str.test:893
EXPLAIN 
SELECT * FROM t1 INNER JOIN t2 ON code=id 
  WHERE id='a12' AND (LENGTH(code)=5 OR code < 'a00');
--#
-- source: t/func_str.test:903
select format(NULL, NULL);
--#
-- source: t/func_str.test:904
select format(pi(), NULL);
--#
-- source: t/func_str.test:905
select format(NULL, 2);
--#
-- source: t/func_str.test:926
set @dec=5;
--#
-- source: t/func_str.test:927
select format(pi(), (1+1));
--#
-- source: t/func_str.test:928
select format(pi(), (select 3 from dual));
--#
-- source: t/func_str.test:931
set @bench_count=10;
--#
-- source: t/func_str.test:942
select locate('he','hello',-2);
--#
-- source: t/func_str.test:943
select locate('lo','hello',-4294967295);
--#
-- source: t/func_str.test:944
select locate('lo','hello',4294967295);
--#
-- source: t/func_str.test:945
select locate('lo','hello',-4294967296);
--#
-- source: t/func_str.test:946
select locate('lo','hello',4294967296);
--#
-- source: t/func_str.test:947
select locate('lo','hello',-4294967297);
--#
-- source: t/func_str.test:948
select locate('lo','hello',4294967297);
--#
-- source: t/func_str.test:949
select locate('lo','hello',-18446744073709551615);
--#
-- source: t/func_str.test:950
select locate('lo','hello',18446744073709551615);
--#
-- source: t/func_str.test:951
select locate('lo','hello',-18446744073709551616);
--#
-- source: t/func_str.test:952
select locate('lo','hello',18446744073709551616);
--#
-- source: t/func_str.test:953
select locate('lo','hello',-18446744073709551617);
--#
-- source: t/func_str.test:954
select locate('lo','hello',18446744073709551617);
--#
-- source: t/func_str.test:956
select left('hello', 10);
--#
-- source: t/func_str.test:957
select left('hello', 0);
--#
-- source: t/func_str.test:958
select left('hello', -1);
--#
-- source: t/func_str.test:959
select left('hello', -4294967295);
--#
-- source: t/func_str.test:960
select left('hello', 4294967295);
--#
-- source: t/func_str.test:961
select left('hello', -4294967296);
--#
-- source: t/func_str.test:962
select left('hello', 4294967296);
--#
-- source: t/func_str.test:963
select left('hello', -4294967297);
--#
-- source: t/func_str.test:964
select left('hello', 4294967297);
--#
-- source: t/func_str.test:965
select left('hello', -18446744073709551615);
--#
-- source: t/func_str.test:966
select left('hello', 18446744073709551615);
--#
-- source: t/func_str.test:967
select left('hello', -18446744073709551616);
--#
-- source: t/func_str.test:968
select left('hello', 18446744073709551616);
--#
-- source: t/func_str.test:969
select left('hello', -18446744073709551617);
--#
-- source: t/func_str.test:970
select left('hello', 18446744073709551617);
--#
-- source: t/func_str.test:972
select right('hello', 10);
--#
-- source: t/func_str.test:973
select right('hello', 0);
--#
-- source: t/func_str.test:974
select right('hello', -1);
--#
-- source: t/func_str.test:975
select right('hello', -4294967295);
--#
-- source: t/func_str.test:976
select right('hello', 4294967295);
--#
-- source: t/func_str.test:977
select right('hello', -4294967296);
--#
-- source: t/func_str.test:978
select right('hello', 4294967296);
--#
-- source: t/func_str.test:979
select right('hello', -4294967297);
--#
-- source: t/func_str.test:980
select right('hello', 4294967297);
--#
-- source: t/func_str.test:981
select right('hello', -18446744073709551615);
--#
-- source: t/func_str.test:982
select right('hello', 18446744073709551615);
--#
-- source: t/func_str.test:983
select right('hello', -18446744073709551616);
--#
-- source: t/func_str.test:984
select right('hello', 18446744073709551616);
--#
-- source: t/func_str.test:985
select right('hello', -18446744073709551617);
--#
-- source: t/func_str.test:986
select right('hello', 18446744073709551617);
--#
-- source: t/func_str.test:988
select substring('hello', 2, -1);
--#
-- source: t/func_str.test:990
select substring('hello', -1, 1);
--#
-- source: t/func_str.test:991
select substring('hello', -2, 1);
--#
-- source: t/func_str.test:992
select substring('hello', -4294967295, 1);
--#
-- source: t/func_str.test:993
select substring('hello', 4294967295, 1);
--#
-- source: t/func_str.test:994
select substring('hello', -4294967296, 1);
--#
-- source: t/func_str.test:995
select substring('hello', 4294967296, 1);
--#
-- source: t/func_str.test:996
select substring('hello', -4294967297, 1);
--#
-- source: t/func_str.test:997
select substring('hello', 4294967297, 1);
--#
-- source: t/func_str.test:998
select substring('hello', -18446744073709551615, 1);
--#
-- source: t/func_str.test:999
select substring('hello', 18446744073709551615, 1);
--#
-- source: t/func_str.test:1000
select substring('hello', -18446744073709551616, 1);
--#
-- source: t/func_str.test:1001
select substring('hello', 18446744073709551616, 1);
--#
-- source: t/func_str.test:1002
select substring('hello', -18446744073709551617, 1);
--#
-- source: t/func_str.test:1003
select substring('hello', 18446744073709551617, 1);
--#
-- source: t/func_str.test:1004
select substring('hello', 1, -1);
--#
-- source: t/func_str.test:1005
select substring('hello', 1, -4294967295);
--#
-- source: t/func_str.test:1006
select substring('hello', 1, 4294967295);
--#
-- source: t/func_str.test:1007
select substring('hello', 1, -4294967296);
--#
-- source: t/func_str.test:1008
select substring('hello', 1, 4294967296);
--#
-- source: t/func_str.test:1009
select substring('hello', 1, -4294967297);
--#
-- source: t/func_str.test:1010
select substring('hello', 1, 4294967297);
--#
-- source: t/func_str.test:1011
select substring('hello', 1, -18446744073709551615);
--#
-- source: t/func_str.test:1012
select substring('hello', 1, 18446744073709551615);
--#
-- source: t/func_str.test:1013
select substring('hello', 1, -18446744073709551616);
--#
-- source: t/func_str.test:1014
select substring('hello', 1, 18446744073709551616);
--#
-- source: t/func_str.test:1015
select substring('hello', 1, -18446744073709551617);
--#
-- source: t/func_str.test:1016
select substring('hello', 1, 18446744073709551617);
--#
-- source: t/func_str.test:1017
select substring('hello', -1, -1);
--#
-- source: t/func_str.test:1018
select substring('hello', -4294967295, -4294967295);
--#
-- source: t/func_str.test:1019
select substring('hello', 4294967295, 4294967295);
--#
-- source: t/func_str.test:1020
select substring('hello', -4294967296, -4294967296);
--#
-- source: t/func_str.test:1021
select substring('hello', 4294967296, 4294967296);
--#
-- source: t/func_str.test:1022
select substring('hello', -4294967297, -4294967297);
--#
-- source: t/func_str.test:1023
select substring('hello', 4294967297, 4294967297);
--#
-- source: t/func_str.test:1024
select substring('hello', -18446744073709551615, -18446744073709551615);
--#
-- source: t/func_str.test:1025
select substring('hello', 18446744073709551615, 18446744073709551615);
--#
-- source: t/func_str.test:1026
select substring('hello', -18446744073709551616, -18446744073709551616);
--#
-- source: t/func_str.test:1027
select substring('hello', 18446744073709551616, 18446744073709551616);
--#
-- source: t/func_str.test:1028
select substring('hello', -18446744073709551617, -18446744073709551617);
--#
-- source: t/func_str.test:1029
select substring('hello', 18446744073709551617, 18446744073709551617);
--#
-- source: t/func_str.test:1031
select insert('hello', -1, 1, 'hi');
--#
-- source: t/func_str.test:1032
select insert('hello', -4294967295, 1, 'hi');
--#
-- source: t/func_str.test:1033
select insert('hello', 4294967295, 1, 'hi');
--#
-- source: t/func_str.test:1034
select insert('hello', -4294967296, 1, 'hi');
--#
-- source: t/func_str.test:1035
select insert('hello', 4294967296, 1, 'hi');
--#
-- source: t/func_str.test:1036
select insert('hello', -4294967297, 1, 'hi');
--#
-- source: t/func_str.test:1037
select insert('hello', 4294967297, 1, 'hi');
--#
-- source: t/func_str.test:1038
select insert('hello', -18446744073709551615, 1, 'hi');
--#
-- source: t/func_str.test:1039
select insert('hello', 18446744073709551615, 1, 'hi');
--#
-- source: t/func_str.test:1040
select insert('hello', -18446744073709551616, 1, 'hi');
--#
-- source: t/func_str.test:1041
select insert('hello', 18446744073709551616, 1, 'hi');
--#
-- source: t/func_str.test:1042
select insert('hello', -18446744073709551617, 1, 'hi');
--#
-- source: t/func_str.test:1043
select insert('hello', 18446744073709551617, 1, 'hi');
--#
-- source: t/func_str.test:1044
select insert('hello', 1, -1, 'hi');
--#
-- source: t/func_str.test:1045
select insert('hello', 1, -4294967295, 'hi');
--#
-- source: t/func_str.test:1046
select insert('hello', 1, 4294967295, 'hi');
--#
-- source: t/func_str.test:1047
select insert('hello', 1, -4294967296, 'hi');
--#
-- source: t/func_str.test:1048
select insert('hello', 1, 4294967296, 'hi');
--#
-- source: t/func_str.test:1049
select insert('hello', 1, -4294967297, 'hi');
--#
-- source: t/func_str.test:1050
select insert('hello', 1, 4294967297, 'hi');
--#
-- source: t/func_str.test:1051
select insert('hello', 1, -18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1052
select insert('hello', 1, 18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1053
select insert('hello', 1, -18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1054
select insert('hello', 1, 18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1055
select insert('hello', 1, -18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1056
select insert('hello', 1, 18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1057
select insert('hello', -1, -1, 'hi');
--#
-- source: t/func_str.test:1058
select insert('hello', -4294967295, -4294967295, 'hi');
--#
-- source: t/func_str.test:1059
select insert('hello', 4294967295, 4294967295, 'hi');
--#
-- source: t/func_str.test:1060
select insert('hello', -4294967296, -4294967296, 'hi');
--#
-- source: t/func_str.test:1061
select insert('hello', 4294967296, 4294967296, 'hi');
--#
-- source: t/func_str.test:1062
select insert('hello', -4294967297, -4294967297, 'hi');
--#
-- source: t/func_str.test:1063
select insert('hello', 4294967297, 4294967297, 'hi');
--#
-- source: t/func_str.test:1064
select insert('hello', -18446744073709551615, -18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1065
select insert('hello', 18446744073709551615, 18446744073709551615, 'hi');
--#
-- source: t/func_str.test:1066
select insert('hello', -18446744073709551616, -18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1067
select insert('hello', 18446744073709551616, 18446744073709551616, 'hi');
--#
-- source: t/func_str.test:1068
select insert('hello', -18446744073709551617, -18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1069
select insert('hello', 18446744073709551617, 18446744073709551617, 'hi');
--#
-- source: t/func_str.test:1071
select repeat('hello', -1);
--#
-- source: t/func_str.test:1072
select repeat('hello', -4294967295);
--#
-- source: t/func_str.test:1073
select repeat('hello', 4294967295);
--#
-- source: t/func_str.test:1074
select repeat('hello', -4294967296);
--#
-- source: t/func_str.test:1075
select repeat('hello', 4294967296);
--#
-- source: t/func_str.test:1076
select repeat('hello', -4294967297);
--#
-- source: t/func_str.test:1077
select repeat('hello', 4294967297);
--#
-- source: t/func_str.test:1078
select repeat('hello', -18446744073709551615);
--#
-- source: t/func_str.test:1079
select repeat('hello', 18446744073709551615);
--#
-- source: t/func_str.test:1080
select repeat('hello', -18446744073709551616);
--#
-- source: t/func_str.test:1081
select repeat('hello', 18446744073709551616);
--#
-- source: t/func_str.test:1082
select repeat('hello', -18446744073709551617);
--#
-- source: t/func_str.test:1083
select repeat('hello', 18446744073709551617);
--#
-- source: t/func_str.test:1085
select space(-1);
--#
-- source: t/func_str.test:1086
select space(-4294967295);
--#
-- source: t/func_str.test:1087
select space(4294967295);
--#
-- source: t/func_str.test:1088
select space(-4294967296);
--#
-- source: t/func_str.test:1089
select space(4294967296);
--#
-- source: t/func_str.test:1090
select space(-4294967297);
--#
-- source: t/func_str.test:1091
select space(4294967297);
--#
-- source: t/func_str.test:1092
select space(-18446744073709551615);
--#
-- source: t/func_str.test:1093
select space(18446744073709551615);
--#
-- source: t/func_str.test:1094
select space(-18446744073709551616);
--#
-- source: t/func_str.test:1095
select space(18446744073709551616);
--#
-- source: t/func_str.test:1096
select space(-18446744073709551617);
--#
-- source: t/func_str.test:1097
select space(18446744073709551617);
--#
-- source: t/func_str.test:1099
select rpad('hello', -1, '1');
--#
-- source: t/func_str.test:1100
select rpad('hello', -4294967295, '1');
--#
-- source: t/func_str.test:1101
select rpad('hello', 4294967295, '1');
--#
-- source: t/func_str.test:1102
select rpad('hello', -4294967296, '1');
--#
-- source: t/func_str.test:1103
select rpad('hello', 4294967296, '1');
--#
-- source: t/func_str.test:1104
select rpad('hello', -4294967297, '1');
--#
-- source: t/func_str.test:1105
select rpad('hello', 4294967297, '1');
--#
-- source: t/func_str.test:1106
select rpad('hello', -18446744073709551615, '1');
--#
-- source: t/func_str.test:1107
select rpad('hello', 18446744073709551615, '1');
--#
-- source: t/func_str.test:1108
select rpad('hello', -18446744073709551616, '1');
--#
-- source: t/func_str.test:1109
select rpad('hello', 18446744073709551616, '1');
--#
-- source: t/func_str.test:1110
select rpad('hello', -18446744073709551617, '1');
--#
-- source: t/func_str.test:1111
select rpad('hello', 18446744073709551617, '1');
--#
-- source: t/func_str.test:1113
select lpad('hello', -1, '1');
--#
-- source: t/func_str.test:1114
select lpad('hello', -4294967295, '1');
--#
-- source: t/func_str.test:1115
select lpad('hello', 4294967295, '1');
--#
-- source: t/func_str.test:1116
select lpad('hello', -4294967296, '1');
--#
-- source: t/func_str.test:1117
select lpad('hello', 4294967296, '1');
--#
-- source: t/func_str.test:1118
select lpad('hello', -4294967297, '1');
--#
-- source: t/func_str.test:1119
select lpad('hello', 4294967297, '1');
--#
-- source: t/func_str.test:1120
select lpad('hello', -18446744073709551615, '1');
--#
-- source: t/func_str.test:1121
select lpad('hello', 18446744073709551615, '1');
--#
-- source: t/func_str.test:1122
select lpad('hello', -18446744073709551616, '1');
--#
-- source: t/func_str.test:1123
select lpad('hello', 18446744073709551616, '1');
--#
-- source: t/func_str.test:1124
select lpad('hello', -18446744073709551617, '1');
--#
-- source: t/func_str.test:1125
select lpad('hello', 18446744073709551617, '1');
--#
-- source: t/func_str.test:1132
SET @orig_sql_mode = @@SQL_MODE;
--#
-- source: t/func_str.test:1133
SET SQL_MODE=traditional;
--#
-- source: t/func_str.test:1138
SET SQL_MODE=@orig_sql_mode;
--#
-- source: t/func_str.test:1144
select substring('abc', cast(2 as unsigned int));
--#
-- source: t/func_str.test:1145
select repeat('a', cast(2 as unsigned int));
--#
-- source: t/func_str.test:1146
select rpad('abc', cast(5 as unsigned integer), 'x');
--#
-- source: t/func_str.test:1147
select lpad('abc', cast(5 as unsigned integer), 'x');
--#
-- source: t/func_str.test:1152
create table t1(f1 longtext);
--#
-- source: t/func_str.test:1153
insert into t1 values ("123"),("456");
--#
-- source: t/func_str.test:1154
select substring(f1,1,1) from t1 group by 1;
--#
-- source: t/func_str.test:1155
create table t2(f1 varchar(3));
--#
-- source: t/func_str.test:1157
select substring(f1,4,1), substring(f1,-4,1) from t2;
--#
-- source: t/func_str.test:1168
CREATE TABLE `t1` (
  `id` varchar(20) NOT NULL,
  `tire` tinyint(3) unsigned NOT NULL,
  PRIMARY KEY (`id`)
);
--#
-- source: t/func_str.test:1174
INSERT INTO `t1` (`id`, `tire`) VALUES ('A', 0), ('B', 1),('C', 2);
--#
-- source: t/func_str.test:1176
SELECT REPEAT( '#', tire ) AS A,
       REPEAT( '#', tire % 999 ) AS B, tire FROM `t1`;
--#
-- source: t/func_str.test:1179
SELECT REPEAT('0', CAST(0 AS UNSIGNED));
--#
-- source: t/func_str.test:1180
SELECT REPEAT('0', -2);
--#
-- source: t/func_str.test:1181
SELECT REPEAT('0', 2);
--#
-- source: t/func_str.test:1188
SELECT UNHEX('G');
--#
-- source: t/func_str.test:1189
SELECT UNHEX('G') IS NULL;
--#
-- source: t/func_str.test:1194
DO UNHEX(-1);
--#
-- source: t/func_str.test:1195
SHOW warnings;
--#
-- source: t/func_str.test:1196
DO UNHEX(-182680438);
--#
-- source: t/func_str.test:1198
DO UNHEX(-2251799813685249);
--#
-- source: t/func_str.test:1204
select unhex('5078-04-25');
--#
-- source: t/func_str.test:1209
SELECT INSERT('abc', 3, 3, '1234');
--#
-- source: t/func_str.test:1210
SELECT INSERT('abc', 4, 3, '1234');
--#
-- source: t/func_str.test:1211
SELECT INSERT('abc', 5, 3, '1234');
--#
-- source: t/func_str.test:1212
SELECT INSERT('abc', 6, 3, '1234');
--#
-- source: t/func_str.test:1218
CREATE VIEW v1 AS SELECT CRC32(a) AS C FROM t1;
--#
-- source: t/func_str.test:1222
SELECT CRC32(a), COUNT(*) FROM t1 GROUP BY 1;
--#
-- source: t/func_str.test:1223
SELECT CRC32(a), COUNT(*) FROM t1 GROUP BY 1 ORDER BY 1;
--#
-- source: t/func_str.test:1225
SELECT * FROM (SELECT CRC32(a) FROM t1) t2;
--#
-- source: t/func_str.test:1226
CREATE TABLE t2 SELECT CRC32(a) FROM t1;
--#
-- source: t/func_str.test:1227
desc t2;
--#
-- source: t/func_str.test:1231
SELECT * FROM (SELECT * FROM v1) x;
--#
-- source: t/func_str.test:1240
SELECT LOCATE('foo', NULL) FROM DUAL;
--#
-- source: t/func_str.test:1241
SELECT LOCATE(NULL, 'o') FROM DUAL;
--#
-- source: t/func_str.test:1242
SELECT LOCATE(NULL, NULL) FROM DUAL;
--#
-- source: t/func_str.test:1243
SELECT LOCATE('foo', NULL) IS NULL FROM DUAL;
--#
-- source: t/func_str.test:1244
SELECT LOCATE(NULL, 'o') IS NULL FROM DUAL;
--#
-- source: t/func_str.test:1245
SELECT LOCATE(NULL, NULL) IS NULL FROM DUAL;
--#
-- source: t/func_str.test:1246
SELECT ISNULL(LOCATE('foo', NULL)) FROM DUAL;
--#
-- source: t/func_str.test:1247
SELECT ISNULL(LOCATE(NULL, 'o')) FROM DUAL;
--#
-- source: t/func_str.test:1248
SELECT ISNULL(LOCATE(NULL, NULL)) FROM DUAL;
--#
-- source: t/func_str.test:1249
SELECT LOCATE('foo', NULL) <=> NULL FROM DUAL;
--#
-- source: t/func_str.test:1250
SELECT LOCATE(NULL, 'o') <=> NULL FROM DUAL;
--#
-- source: t/func_str.test:1251
SELECT LOCATE(NULL, NULL) <=> NULL FROM DUAL;
--#
-- source: t/func_str.test:1253
CREATE TABLE t1 (id int NOT NULL PRIMARY KEY, a varchar(10), p varchar(10));
--#
-- source: t/func_str.test:1255
INSERT INTO t1 VALUES (1, 'foo', 'o');
--#
-- source: t/func_str.test:1256
INSERT INTO t1 VALUES (2, 'foo', NULL);
--#
-- source: t/func_str.test:1257
INSERT INTO t1 VALUES (3, NULL, 'o');
--#
-- source: t/func_str.test:1258
INSERT INTO t1 VALUES (4, NULL, NULL);
--#
-- source: t/func_str.test:1260
SELECT id, LOCATE(a,p) FROM t1;
--#
-- source: t/func_str.test:1261
SELECT id, LOCATE(a,p) IS NULL FROM t1;
--#
-- source: t/func_str.test:1262
SELECT id, ISNULL(LOCATE(a,p)) FROM t1;
--#
-- source: t/func_str.test:1263
SELECT id, LOCATE(a,p) <=> NULL FROM t1;
--#
-- source: t/func_str.test:1264
SELECT id FROM t1 WHERE LOCATE(a,p) IS NULL;
--#
-- source: t/func_str.test:1265
SELECT id FROM t1 WHERE LOCATE(a,p) <=> NULL;
--#
-- source: t/func_str.test:1273
SELECT SUBSTR('foo',1,0) FROM DUAL;
--#
-- source: t/func_str.test:1274
SELECT SUBSTR('foo',1,CAST(0 AS SIGNED)) FROM DUAL;
--#
-- source: t/func_str.test:1275
SELECT SUBSTR('foo',1,CAST(0 AS UNSIGNED)) FROM DUAL;
--#
-- source: t/func_str.test:1277
CREATE TABLE t1 (a varchar(10), len int unsigned);
--#
-- source: t/func_str.test:1278
INSERT INTO t1 VALUES ('bar', 2), ('foo', 0);
--#
-- source: t/func_str.test:1280
SELECT SUBSTR(a,1,len) FROM t1;
--#
-- source: t/func_str.test:1288
CREATE TABLE t1 AS SELECT CHAR(0x414243) as c1;
--#
-- source: t/func_str.test:1289
SELECT HEX(c1) from t1;
--#
-- source: t/func_str.test:1292
CREATE VIEW v1 AS SELECT CHAR(0x414243) as c1;
--#
-- source: t/func_str.test:1293
SELECT HEX(c1) from v1;
--#
-- source: t/func_str.test:1299
create table t1(a float);
--#
-- source: t/func_str.test:1300
insert into t1 values (1.33);
--#
-- source: t/func_str.test:1302
select format(a, 2) from t1;
--#
-- source: t/func_str.test:1310
CREATE TABLE t1 (c DATE, aa VARCHAR(30));
--#
-- source: t/func_str.test:1311
INSERT INTO t1 VALUES ('2008-12-31','aaaaaa');
--#
-- source: t/func_str.test:1312
SELECT DATE_FORMAT(c, GET_FORMAT(DATE, 'eur')) h, CONCAT(UPPER(aa),', ', aa) i FROM t1;
--#
-- source: t/func_str.test:1319
CREATE TABLE t1 (a TINYBLOB);
--#
-- source: t/func_str.test:1320
INSERT INTO t1 VALUES ('aaaaaaaa');
--#
-- source: t/func_str.test:1321
SELECT LOAD_FILE(a) FROM t1;
--#
-- source: t/func_str.test:1327
CREATE TABLE t1 (f2 VARCHAR(20));
--#
-- source: t/func_str.test:1328
CREATE TABLE t2 (f2 VARCHAR(20));
--#
-- source: t/func_str.test:1330
INSERT INTO t1 VALUES ('MIN'),('MAX');
--#
-- source: t/func_str.test:1331
INSERT INTO t2 VALUES ('LOAD');
--#
-- source: t/func_str.test:1333
SELECT CONCAT_WS('_', (SELECT t2.f2 FROM t2), t1.f2) AS concat_name FROM t1;
--#
-- source: t/func_str.test:1343
CREATE TABLE t1 (a LONGBLOB NOT NULL);
--#
-- source: t/func_str.test:1344
INSERT INTO t1 VALUES (''),('');
--#
-- source: t/func_str.test:1345
SELECT 1 FROM t1, t1 t2
ORDER BY QUOTE(t1.a);
--#
-- source: t/func_str.test:1353
SELECT '1' IN ('1', SUBSTRING(-9223372036854775809, 1));
--#
-- source: t/func_str.test:1354
SELECT CONVERT(('' IN (REVERSE(CAST(('') AS DECIMAL)), '')), CHAR(3));
--#
-- source: t/func_str.test:1360
CREATE TABLE t1 ( a TEXT );
--#
-- source: t/func_str.test:1363
SELECT insert( substring_index( 'a', 'a', 'b' ), 1, 0, 'x' );
--#
-- source: t/func_str.test:1374
SELECT SUBSTRING('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1375
SELECT LEFT('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1376
SELECT RIGHT('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1377
SELECT REPEAT('1', DAY(FROM_UNIXTIME(-1)));
--#
-- source: t/func_str.test:1378
SELECT RPAD('hi', DAY(FROM_UNIXTIME(-1)),'?');
--#
-- source: t/func_str.test:1379
SELECT LPAD('hi', DAY(FROM_UNIXTIME(-1)),'?');
--#
-- source: t/func_str.test:1381
CREATE TABLE t1 charset utf8mb4
SELECT SUBSTRING('1', DAY(FROM_UNIXTIME(-1))) AS f1,
       LEFT('1', DAY(FROM_UNIXTIME(-1))) AS f2,
       RIGHT('1', DAY(FROM_UNIXTIME(-1))) AS f3,
       REPEAT('1', DAY(FROM_UNIXTIME(-1))) AS f4,
       RPAD('hi', DAY(FROM_UNIXTIME(-1)),'?') AS f5,
       LPAD('hi', DAY(FROM_UNIXTIME(-1)),'?') AS f6;
--#
-- source: t/func_str.test:1395
CREATE TABLE t2(a INT, KEY(a));
--#
-- source: t/func_str.test:1397
CREATE TABLE t1(b INT, PRIMARY KEY(b));
--#
-- source: t/func_str.test:1398
INSERT INTO t1 VALUES (0),(254);
--#
-- source: t/func_str.test:1399
SELECT 1 FROM t2 WHERE a LIKE
(SELECT  EXPORT_SET(1, b, b, b, b) FROM t1 LIMIT 1);
--#
-- source: t/func_str.test:1409
SELECT format(12345678901234567890.123, 3);
--#
-- source: t/func_str.test:1410
SELECT format(12345678901234567890.123, 3, NULL);
--#
-- source: t/func_str.test:1411
SELECT format(12345678901234567890.123, 3, 'ar_AE');
--#
-- source: t/func_str.test:1412
SELECT format(12345678901234567890.123, 3, 'ar_SA');
--#
-- source: t/func_str.test:1413
SELECT format(12345678901234567890.123, 3, 'be_BY');
--#
-- source: t/func_str.test:1414
SELECT format(12345678901234567890.123, 3, 'de_DE');
--#
-- source: t/func_str.test:1415
SELECT format(12345678901234567890.123, 3, 'en_IN');
--#
-- source: t/func_str.test:1416
SELECT format(12345678901234567890.123, 3, 'en_US');
--#
-- source: t/func_str.test:1417
SELECT format(12345678901234567890.123, 3, 'it_CH');
--#
-- source: t/func_str.test:1418
SELECT format(12345678901234567890.123, 3, 'ru_RU');
--#
-- source: t/func_str.test:1419
SELECT format(12345678901234567890.123, 3, 'ta_IN');
--#
-- source: t/func_str.test:1421
CREATE TABLE t1 (fmt CHAR(5) NOT NULL);
--#
-- source: t/func_str.test:1422
INSERT INTO t1 VALUES ('ar_AE');
--#
-- source: t/func_str.test:1423
INSERT INTO t1 VALUES ('ar_SA');
--#
-- source: t/func_str.test:1424
INSERT INTO t1 VALUES ('be_BY');
--#
-- source: t/func_str.test:1425
INSERT INTO t1 VALUES ('de_DE');
--#
-- source: t/func_str.test:1426
INSERT INTO t1 VALUES ('en_IN');
--#
-- source: t/func_str.test:1427
INSERT INTO t1 VALUES ('en_US');
--#
-- source: t/func_str.test:1428
INSERT INTO t1 VALUES ('it_CH');
--#
-- source: t/func_str.test:1429
INSERT INTO t1 VALUES ('ru_RU');
--#
-- source: t/func_str.test:1430
INSERT INTO t1 VALUES ('ta_IN');
--#
-- source: t/func_str.test:1431
SELECT fmt, format(12345678901234567890.123, 3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1432
SELECT fmt, format(12345678901234567890.123, 0, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1433
SELECT fmt, format(12345678901234567890,     3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1434
SELECT fmt, format(-12345678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1435
SELECT fmt, format(-02345678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1436
SELECT fmt, format(-00345678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1437
SELECT fmt, format(-00045678901234567890,    3, fmt) FROM t1 ORDER BY fmt;
--#
-- source: t/func_str.test:1440
SELECT format(123, 1, 'Non-existent-locale');
--#
-- source: t/func_str.test:1451
SELECT FORMAT(123.33, 2, 'no_NO'), FORMAT(1123.33, 2, 'no_NO');
--#
-- source: t/func_str.test:1452
SELECT FORMAT(12333e-2, 2, 'no_NO'), FORMAT(112333e-2, 2, 'no_NO');
--#
-- source: t/func_str.test:1453
CREATE TABLE t1 charset utf8mb4 AS SELECT format(123,2,'no_NO');
--#
-- source: t/func_str.test:1461
SELECT CONV(1,-2147483648,-2147483648);
--#
-- source: t/func_str.test:1467
SELECT (rpad(1.0,2048,1)) IS NOT FALSE;
--#
-- source: t/func_str.test:1468
SELECT ((+0) IN
((0b111111111111111111111111111111111111111111111111111),(rpad(1.0,2048,1)),
(32767.1)));
--#
-- source: t/func_str.test:1471
SELECT ((rpad(1.0,2048,1)) = ('4(') ^ (0.1));
--#
-- source: t/func_str.test:1474
SELECT
pow((rpad(10.0,2048,1)),(b'1111111111111111111111111111111111111111111'));
--#
-- source: t/func_str.test:1476
SELECT ((rpad(1.0,2048,1)) + (0) ^ ('../'));
--#
-- source: t/func_str.test:1477
SELECT stddev_samp(rpad(1.0,2048,1));
--#
-- source: t/func_str.test:1478
SELECT ((127.1) not in ((rpad(1.0,2048,1)),(''),(-1.1)));
--#
-- source: t/func_str.test:1479
SELECT ((0xf3) * (rpad(1.0,2048,1)) << (0xcc));
--#
-- source: t/func_str.test:1487
SELECT @tmp_max:= @@global.max_allowed_packet;
--#
-- source: t/func_str.test:1492
SELECT @@global.max_allowed_packet;
--#
-- source: t/func_str.test:1494
do
format(rpad('111111111.1',
             1111111,
             '999999999999999999999999999999999999999999'),0,'be_BY')
;
--#
-- source: t/func_str.test:1540
SELECT to_base64, LENGTH(to_base64) FROM t1;
--#
-- source: t/func_str.test:1541
CREATE TABLE t2 charset utf8mb4 AS SELECT from_base64(to_base64) AS from_base64 FROM t1;
--#
-- source: t/func_str.test:1543
SELECT from_base64, LENGTH(from_base64) FROM t2;
--#
-- source: t/func_str.test:1548
CREATE TABLE t1 (a VARBINARY(64));
--#
-- source: t/func_str.test:1549
INSERT INTO t1 VALUES (0x00), (0x0000), (0x000000), (0x00000000);
--#
-- source: t/func_str.test:1550
INSERT INTO t1 VALUES (0x00010203040506070809);
--#
-- source: t/func_str.test:1551
SELECT TO_BASE64(a), hex(a) FROM t1 ORDER BY a;
--#
-- source: t/func_str.test:1557
SELECT TO_BASE64(NULL);
--#
-- source: t/func_str.test:1558
SELECT FROM_BASE64(NULL);
--#
-- source: t/func_str.test:1563
SELECT @b:= TO_BASE64(''), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1564
SELECT @b:= TO_BASE64('f'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1565
SELECT @b:= TO_BASE64('fo'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1566
SELECT @b:= TO_BASE64('foo'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1567
SELECT @b:= TO_BASE64('foob'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1568
SELECT @b:= TO_BASE64('fooba'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1569
SELECT @b:= TO_BASE64('foobar'), FROM_BASE64(@b);
--#
-- source: t/func_str.test:1575
SELECT hex(FROM_BASE64('#'));
--#
-- source: t/func_str.test:1576
SELECT hex(FROM_BASE64('A#'));
--#
-- source: t/func_str.test:1577
SELECT hex(FROM_BASE64('AB#'));
--#
-- source: t/func_str.test:1578
SELECT hex(FROM_BASE64('ABC#'));
--#
-- source: t/func_str.test:1579
SELECT hex(FROM_BASE64('ABCD#'));
--#
-- source: t/func_str.test:1584
SELECT hex(FROM_BASE64('='));
--#
-- source: t/func_str.test:1585
SELECT hex(FROM_BASE64('A='));
--#
-- source: t/func_str.test:1586
SELECT hex(FROM_BASE64('ABCD='));
--#
-- source: t/func_str.test:1587
SELECT hex(FROM_BASE64('ABCDE='));
--#
-- source: t/func_str.test:1592
SELECT hex(FROM_BASE64('A'));
--#
-- source: t/func_str.test:1593
SELECT hex(FROM_BASE64('AB'));
--#
-- source: t/func_str.test:1594
SELECT hex(FROM_BASE64('ABC'));
--#
-- source: t/func_str.test:1599
SELECT hex(FROM_BASE64('AAA=x'));
--#
-- source: t/func_str.test:1600
SELECT hex(FROM_BASE64('AA==x'));
--#
-- source: t/func_str.test:1606
SELECT hex(FROM_BASE64('  A B C D  '));
--#
-- source: t/func_str.test:1607
SELECT hex(FROM_BASE64('  A A = = '));
--#
-- source: t/func_str.test:1608
SELECT hex(FROM_BASE64('  A A A = '));
--#
-- source: t/func_str.test:1609
SELECT hex(FROM_BASE64('  A  \n  B  \r  C  \t D  '));
--#
-- source: t/func_str.test:1614
SELECT LENGTH(TO_BASE64(REPEAT('a', @@max_allowed_packet-10)));
--#
-- source: t/func_str.test:1619
CREATE TABLE t1 (
  i1 INT, 
  f1 FLOAT,
  dc1 DECIMAL(10,5),
  e1 ENUM('enum11','enum12','enum13'),
  s1 SET('set1','set2','set3'),
  t1 TIME,
  d1 DATE,
  dt1 DATETIME
);
--#
-- source: t/func_str.test:1629
INSERT INTO t1 VALUES
(-12345, -456.789, 123.45, 'enum13', 'set1,set3',
'01:02:03', '2010-01-01', '2011-01-01 02:03:04');
--#
-- source: t/func_str.test:1632
SELECT FROM_BASE64(TO_BASE64(i1)) FROM t1;
--#
-- source: t/func_str.test:1633
SELECT FROM_BASE64(TO_BASE64(f1)) FROM t1;
--#
-- source: t/func_str.test:1634
SELECT FROM_BASE64(TO_BASE64(dc1)) FROM t1;
--#
-- source: t/func_str.test:1635
SELECT FROM_BASE64(TO_BASE64(e1)) FROM t1;
--#
-- source: t/func_str.test:1636
SELECT FROM_BASE64(TO_BASE64(s1)) FROM t1;
--#
-- source: t/func_str.test:1637
SELECT FROM_BASE64(TO_BASE64(t1)) FROM t1;
--#
-- source: t/func_str.test:1638
SELECT FROM_BASE64(TO_BASE64(d1)) FROM t1;
--#
-- source: t/func_str.test:1639
SELECT FROM_BASE64(TO_BASE64(dt1)) FROM t1;
--#
-- source: t/func_str.test:1653
SELECT CHAR_LENGTH(EXPORT_SET(1,1,1,REPEAT(1,100000000)));
--#
-- source: t/func_str.test:1664
SELECT SPACE(@@global.max_allowed_packet*2);
--#
-- source: t/func_str.test:1672
PREPARE stmt FROM "SELECT COLLATION(space(2))";
--#
-- source: t/func_str.test:1682
SET @user_at_host = 'root@mytinyhost-PC.local';
--#
-- source: t/func_str.test:1683
SELECT LOWER(SUBSTRING_INDEX(@user_at_host, '@', -1));
--#
-- source: t/func_str.test:1691
CREATE TABLE t (i INT NOT NULL, c CHAR(255) NOT NULL);
--#
-- source: t/func_str.test:1692
INSERT INTO t VALUES (0,'.www.mysql.com'),(1,'.wwwmysqlcom');
--#
-- source: t/func_str.test:1693
SELECT i, SUBSTRING_INDEX(c, '.', -2) FROM t WHERE i = 1;
--#
-- source: t/func_str.test:1694
SELECT i, SUBSTRING_INDEX(c, '.', -2) FROM t;
--#
-- source: t/func_str.test:1704
CREATE TABLE t1 (a varchar(1));
--#
-- source: t/func_str.test:1705
SELECT * FROM t1 WHERE a=hex('a');
--#
-- source: t/func_str.test:1706
SELECT * FROM t1 WHERE a=to_base64('a');
--#
-- source: t/func_str.test:1712
create table t1(a varchar(20));
--#
-- source: t/func_str.test:1713
insert into t1 values(''), (' '), ('xxxxxxxxxxxxxxx');
--#
-- source: t/func_str.test:1715
insert into t2 values(0),(0),(1),(0),(10),(-2),(30),(NULL);
--#
-- source: t/func_str.test:1718
select t1.a as str, length(t1.a) as str_length, t2.a as pos, t2.a + 10 as length, insert(t1.a, t2.a, t2.a + 10, '1234567') as 'insert' from t1, t2;
--#
-- source: t/func_str.test:1724
CREATE TABLE t1(a TIMESTAMP(5)) ENGINE=INNODB;
--#
-- source: t/func_str.test:1725
INSERT INTO t1 VALUES('1978-01-03 00:00:00'),('2000-001-02 00:00:00');
--#
-- source: t/func_str.test:1726
SELECT 1 FROM t1 GROUP BY insert(a,'1','11','1');
--#
-- source: t/func_str.test:1727
SELECT insert(a,1,1,1) FROM t1;
--#
-- source: t/func_str.test:1735
do concat('a',concat_ws('a', 0x2859, 'a' ,
                        trim(period_add('a',1) from (1&''))
                        )
          );
--#
-- source: t/func_str.test:1754
select length(repeat("",1)) as a;
--#
-- source: t/func_str.test:1755
select length(repeat("",1024*1024*1024)) as a;
--#
-- source: t/func_str.test:1756
select length(repeat("1",1024*1024)) as a;
--#
-- source: t/func_str.test:1757
select length(repeat("1",1024*1024*1024)) as a;
--#
-- source: t/func_str.test:1770
do rpad(_utf16"33",1073741826,_latin1"44");
--#
-- source: t/func_str.test:1776
CREATE TABLE t1(a TIME);
--#
-- source: t/func_str.test:1778
SELECT (SELECT (SELECT 1 FROM t1 a WHERE t1.a <_ucs2'a')) AS d5 FROM t1 GROUP BY 1;
--#
-- source: t/func_str.test:1816
CREATE TABLE t1 (COUNTRY char(100));
--#
-- source: t/func_str.test:1817
INSERT INTO t1 VALUES ("Norway"), ("Australia");
--#
-- source: t/func_str.test:1819
SELECT COUNTRY FROM t1 
WHERE trim(leading 'A' FROM  COUNTRY) = 'ustralia';
--#
-- source: t/func_str.test:1822
SELECT  COUNTRY  FROM t1 
WHERE  trim(trailing 'a' FROM COUNTRY)= 'Australi';
--#
-- source: t/func_str.test:1825
SELECT COUNTRY FROM t1 
WHERE trim(leading  'A' FROM COUNTRY) = 'ustralia'  
  AND trim(trailing 'a' FROM COUNTRY) = 'Australi';
--#
-- source: t/func_str.test:1836
CREATE DATABASE testt CHARACTER SET utf8mb4;
--#
-- source: t/func_str.test:1837
USE testt;
--#
-- source: t/func_str.test:1839
CREATE TABLE t1(c1 CHAR(20));
--#
-- source: t/func_str.test:1840
INSERT INTO t1 VALUES('11');
--#
-- source: t/func_str.test:1841
SELECT c1 <=  REPEAT( SUBSTR( UPPER('Rdlpikti') , 1 , 2 ), 8 ) FROM t1;
--#
-- source: t/func_str.test:1842
SELECT * FROM t1 WHERE c1 <=  REPEAT( SUBSTR( UPPER('Rdlpikti') , 1 , 2 ), 8);
--#
-- source: t/func_str.test:1845
DROP DATABASE testt;
--#
-- source: t/func_str.test:1855
select hex(cast(9007199254740992 as decimal(30,0)));
--#
-- source: t/func_str.test:1856
select hex(cast(9007199254740993 as decimal(30,0)));
--#
-- source: t/func_str.test:1857
select hex(cast(9007199254740994 as decimal(30,0)));
--#
-- source: t/func_str.test:1859
select hex(cast(0x20000000000000 as unsigned) + 1);
--#
-- source: t/func_str.test:1860
select hex(cast(0x20000000000000 as decimal(30,0)) + 1);
--#
-- source: t/func_str.test:1861
select hex(cast(0x20000000000000 as decimal(30,0)) + 2);
--#
-- source: t/func_str.test:1871
SELECT REPLACE( 'a', 'b', NULL ) as xxx;
--#
-- source: t/func_str.test:1872
SELECT REPLACE( 'a', '', NULL ) as xxx;
--#
-- source: t/func_str.test:1874
SELECT REPLACE( NULL, 'b', 'bravo' ) as xxx;
--#
-- source: t/func_str.test:1875
SELECT REPLACE( NULL, '', 'bravo' ) as xxx;
--#
-- source: t/func_str.test:1877
SELECT REPLACE( 'a', NULL, 'bravo' ) as xxx;
--#
-- source: t/func_str.test:1885
CREATE TABLE t1(c1 CHAR(30));
--#
-- source: t/func_str.test:1886
INSERT INTO t1 VALUES('111'),('222');
--#
-- source: t/func_str.test:1888
SELECT DISTINCT substr(c1, 1, 2147483647) FROM t1;
--#
-- source: t/func_str.test:1889
SELECT DISTINCT substr(c1, 1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1890
SELECT DISTINCT substr(c1, -1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1891
SELECT DISTINCT substr(c1, -2147483647, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1892
SELECT DISTINCT substr(c1, 9223372036854775807, 23) FROM t1;
--#
-- source: t/func_str.test:1894
SELECT DISTINCT left(c1, 3) FROM t1;
--#
-- source: t/func_str.test:1895
SELECT DISTINCT left(c1, 2147483647) FROM t1;
--#
-- source: t/func_str.test:1896
SELECT DISTINCT left(c1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1898
SELECT DISTINCT right(c1, 3) FROM t1;
--#
-- source: t/func_str.test:1899
SELECT DISTINCT right(c1, 2147483647) FROM t1;
--#
-- source: t/func_str.test:1900
SELECT DISTINCT right(c1, 2147483648) FROM t1;
--#
-- source: t/func_str.test:1909
SELECT SUBSTRING_INDEX( 'xyz', 'abc', 9223372036854775807 );
--#
-- source: t/func_str.test:1910
SELECT SUBSTRING_INDEX( 'xyz', 'abc', 9223372036854775808 );
--#
-- source: t/func_str.test:1911
SELECT SUBSTRING_INDEX( 'xyz', 'abc', 18446744073709551615 );
--#
-- source: t/func_str.test:1918
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 1);
--#
-- source: t/func_str.test:1919
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -1);
--#
-- source: t/func_str.test:1920
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 100);
--#
-- source: t/func_str.test:1921
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -100);
--#
-- source: t/func_str.test:1922
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2147483647);
--#
-- source: t/func_str.test:1923
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2147483647);
--#
-- source: t/func_str.test:1924
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2147483648);
--#
-- source: t/func_str.test:1925
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2147483648);
--#
-- source: t/func_str.test:1926
SELECT SUBSTRING_INDEX('www.mysql.com', '.', 2147483649);
--#
-- source: t/func_str.test:1927
SELECT SUBSTRING_INDEX('www.mysql.com', '.', -2147483649);
--#
-- source: t/func_str.test:1934
SELECT BIN(MID(REPEAT('b',64),21,229));
--#
-- source: t/func_str.test:1935
SELECT BIN(MID(1.051098E+308,9,99));
--#
-- source: t/func_str.test:1936
SELECT BIN(RIGHT(REPEAT('b',64),30));
--#
-- source: t/func_str.test:1937
SELECT BIN(SUBSTRING(REPEAT('b',64),9));
--#
-- source: t/func_str.test:1938
SELECT OCT(LEFT(REPEAT('b',64),15));
--#
-- source: t/func_str.test:1944
do
from_base64(aes_encrypt(right(cast((0x5d44f4d736397d92c8267c12)as decimal),1),
                        rand(to_days('2028-12-04 15:50:01.284969'))));
--#
-- source: t/func_str.test:1948
do from_base64(cast(right(11,1)as binary(24)));
--#
-- source: t/func_str.test:1950
do from_base64(cast((left(collation(4097),((repeat('1',32))or((-18772)))))
                    as binary(40)));
--#
-- source: t/func_str.test:1953
do from_base64(cast((mid(17653,row('-688:20:12.162697',(null)) >=
row(('*.)$'),(0xc254b6)),1))as binary(34)));
--#
-- source: t/func_str.test:1956
do from_base64(cast((mid(uuid(),20,64)) as binary(55)));
--#
-- source: t/func_str.test:1957
set @e:=_latin1'77';
--#
-- source: t/func_str.test:1958
do inet_aton(aes_encrypt(left(@e,1),5));
--#
-- source: t/func_str.test:1966
CREATE TABLE t(a INT) engine=innodb;
--#
-- source: t/func_str.test:1968
SELECT 1 FROM t WHERE WEIGHT_STRING(CONCAT_WS('1',''));
--#
-- source: t/func_str.test:1969
SELECT 1 FROM t WHERE WEIGHT_STRING(CONCAT('',''));
--#
-- source: t/func_str.test:1976
CREATE TABLE dd_table (name VARCHAR(64) COLLATE utf8mb3_tolower_ci, UNIQUE KEY(name));
--#
-- source: t/func_str.test:1977
INSERT INTO dd_table VALUES('t1'), ('t2');
--#
-- source: t/func_str.test:1978
CREATE VIEW view1 AS SELECT name AS table_name FROM dd_table;
--#
-- source: t/func_str.test:1979
CREATE VIEW view2 AS SELECT name COLLATE utf8mb3_tolower_ci AS table_name FROM dd_table;
--#
-- source: t/func_str.test:1981
CREATE PROCEDURE sub1(id CHAR(10) CHARACTER SET utf8mb3)
BEGIN
SELECT * FROM view1 WHERE table_name=id COLLATE utf8mb3_tolower_ci;
EXPLAIN SELECT * FROM view1 WHERE table_name=id COLLATE utf8mb3_tolower_ci;
SELECT * FROM view2 WHERE table_name=id;
EXPLAIN SELECT * FROM view2 WHERE table_name=id;
SELECT * FROM dd_table WHERE name COLLATE utf8mb3_tolower_ci = id;
EXPLAIN SELECT * FROM dd_table WHERE name COLLATE utf8mb3_tolower_ci = id;
SELECT * FROM view1 WHERE id COLLATE utf8mb3_tolower_ci=table_name;
EXPLAIN SELECT * FROM view1 WHERE id COLLATE utf8mb3_tolower_ci=table_name;
SELECT * FROM view2 WHERE id=table_name;
EXPLAIN SELECT * FROM view2 WHERE id=table_name;
SELECT * FROM dd_table WHERE id = name COLLATE utf8mb3_tolower_ci;
EXPLAIN SELECT * FROM dd_table WHERE id = name COLLATE utf8mb3_tolower_ci;
SELECT * FROM view1 WHERE table_name COLLATE utf8mb3_tolower_ci = id;
EXPLAIN SELECT * FROM view1 WHERE table_name COLLATE utf8mb3_tolower_ci = id;
END |
DELIMITER ;|
CALL sub1('t1');
DROP PROCEDURE sub1;
DROP VIEW view1;
DROP VIEW view2;
DROP TABLE dd_table;

--echo 
--echo 
--echo 
select locate('he','hello',null),locate('he',null,2),locate(null,'hello',2);
select locate(null,'hello',null),locate('he',null,null);
select left('hello',null),left(null,1),left(null,null);
select right('hello',null),right(null,1),right(null,null);
select mid('hello',1,null),mid('hello',null,1),mid(null,1,1);
select substr('hello',null,2),substr('hello',2,null),substr(null,1,2);
select substr(null,null,null),mid(null,null,null);
select substring_index('the king of the the null','the',null);
select substring_index('the king of the the null',null,3);
select substring_index(null,'the',3);
select substring_index(null,null,3);
select substring_index(null,null,null);
select insert(null,2,1,'hi'),insert('txs',null,1,'hi');
select insert('txs',2,null,'hi'),insert('txs',2,1,null);
select insert('txs',null,null,'hi'),insert(null,null,null,null);

--echo 
--echo 
--echo 
SET @orig_sql_mode = @@SQL_MODE;
SET SQL_MODE='';
SELECT REPEAT(0x1111, 40000000) >> 1;
SELECT (~(REPEAT(0xb822, 0x5C9C380)));
SET SQL_MODE=@orig_sql_mode;

--echo 
--echo 
--echo 

set @max_allowed_packet=@@global.max_allowed_packet;
set global max_allowed_packet=2048;

--enable_connect_log
connect (con1,localhost,root,,);

set sql_mode="";
do concat(export_set(1,1,repeat('a',31),' $',213));

disconnect con1;
--source include/wait_until_disconnected.inc
connection default;
set global max_allowed_packet=@max_allowed_packet;
--disable_connect_log

--echo 
--echo 
--echo 
CREATE TABLE t(x VARCHAR(10) NOT NULL);

--source include/turn_off_only_full_group_by.inc


--source include/turn_off_strict_mode.inc
SELECT COUNT(*), CONCAT(x, 'x') FROM (SELECT * FROM t) AS tt;
--source include/restore_strict_mode.inc
--source include/restore_sql_mode_after_turn_off_only_full_group_by.inc
DROP TABLE t;


--echo 

SET NAMES latin1;
CREATE TABLE t1 AS SELECT quote('a');
SHOW CREATE TABLE t1;
SET NAMES utf8mb3;
CREATE TABLE t2 AS SELECT quote('a');
SHOW CREATE TABLE t2;
SET NAMES utf8mb4;
CREATE TABLE t3 AS SELECT quote('a');
SHOW CREATE TABLE t3;
SET NAMES DEFAULT;
DROP TABLE t1, t2, t3;

--echo 
--echo 
--echo 
--echo 
DELIMITER;
--#
-- source: t/func_str_debug.test:6
SET session debug='d,force_fake_uuid';
--#
-- source: t/func_str_debug.test:8
do concat('111','11111111111111111111111111',
          substring_index(uuid(),0,1.111111e+308));
--#
-- source: t/func_str_debug.test:11
do concat_ws(',','111','11111111111111111111111111',
             substring_index(uuid(),0,1.111111e+308));
--#
-- source: t/func_str_myisam.test:19
CREATE TABLE t1 (
  id int(10) unsigned NOT NULL,
  title varchar(255) default NULL,
  prio int(10) unsigned default NULL,
  category int(10) unsigned default NULL,
  program int(10) unsigned default NULL,
  bugdesc text,
  created datetime default NULL,
  modified timestamp NOT NULL,
  bugstatus int(10) unsigned default NULL,
  submitter int(10) unsigned default NULL
) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:32
INSERT INTO t1 VALUES (1,'Link',1,1,1,'aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa','2001-02-28 08:40:16',20010228084016,0,4);
--#
-- source: t/func_str_myisam.test:33
SELECT CONCAT('"',CONCAT_WS('";"',title,prio,category,program,bugdesc,created,modified+0,bugstatus,submitter), '"') FROM t1;
--#
-- source: t/func_str_myisam.test:34
SELECT CONCAT('"',CONCAT_WS('";"',title,prio,category,program,bugstatus,submitter), '"') FROM t1;
--#
-- source: t/func_str_myisam.test:35
SELECT CONCAT_WS('";"',title,prio,category,program,bugdesc,created,modified+0,bugstatus,submitter) FROM t1;
--#
-- source: t/func_str_myisam.test:36
SELECT bugdesc, REPLACE(bugdesc, 'xxxxxxxxxxxxxxxxxxxx', 'bbbbbbbbbbbbbbbbbbbb') from t1 group by bugdesc;
--#
-- source: t/func_str_myisam.test:43
CREATE TABLE t1 (id int(11) NOT NULL auto_increment, tmp text NOT NULL, KEY id (id)) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:44
INSERT INTO t1 VALUES (1, 'a545f661efdd1fb66fdee3aab79945bf');
--#
-- source: t/func_str_myisam.test:45
SELECT 1 FROM t1 WHERE tmp=AES_DECRYPT(tmp,"password");
--#
-- source: t/func_str_myisam.test:48
CREATE TABLE t1 (
  wid int(10) unsigned NOT NULL auto_increment,
  data_podp date default NULL,
  status_wnio enum('nowy','podp','real','arch') NOT NULL default 'nowy',
  PRIMARY KEY(wid)
);
--#
-- source: t/func_str_myisam.test:55
INSERT INTO t1 VALUES (8,NULL,'real');
--#
-- source: t/func_str_myisam.test:56
INSERT INTO t1 VALUES (9,NULL,'nowy');
--#
-- source: t/func_str_myisam.test:57
SELECT elt(status_wnio,data_podp) FROM t1 GROUP BY wid;
--#
-- source: t/func_str_myisam.test:63
CREATE TABLE t1 (title text) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:64
INSERT INTO t1 VALUES ('Congress reconvenes in September to debate welfare and adult education');
--#
-- source: t/func_str_myisam.test:65
INSERT INTO t1 VALUES ('House passes the CAREERS bill');
--#
-- source: t/func_str_myisam.test:66
SELECT CONCAT("</a>",RPAD("",(55 - LENGTH(title)),".")) from t1;
--#
-- source: t/func_str_myisam.test:73
CREATE TABLE t1 (
  id int(11) NOT NULL auto_increment,
  a bigint(20) unsigned default NULL,
  PRIMARY KEY  (id)
) ENGINE=MyISAM;
--#
-- source: t/func_str_myisam.test:79
INSERT INTO t1 VALUES
('0','16307858876001849059');
--#
-- source: t/func_str_myisam.test:82
SELECT CONV('e251273eb74a8ee3', 16, 10);
--#
-- source: t/func_str_myisam.test:84
EXPLAIN
SELECT id
  FROM t1
  WHERE a = 16307858876001849059;
--#
-- source: t/func_str_myisam.test:89
EXPLAIN
  SELECT id
  FROM t1
  WHERE a = CONV('e251273eb74a8ee3', 16, 10);
--#
-- source: t/func_str_myisam.test:99
create table t1 (a bigint not null)engine=myisam;
--#
-- source: t/func_str_myisam.test:100
insert into t1 set a = 1024*1024*1024*4;
--#
-- source: t/func_str_myisam.test:103
delete from t1 order by (inet_ntoa(a)) desc limit 10;
--#
-- source: t/func_str_myisam.test:106
create table t1 (a char(36) not null)engine=myisam;
--#
-- source: t/func_str_myisam.test:107
insert ignore into t1 set a = ' ';
--#
-- source: t/func_str_myisam.test:109
select * from t1 order by (oct(a));
--#
-- source: t/func_str_no_ps.test:9
do lcase(ltrim(from_unixtime(0,' %T ')));
--#
-- source: t/func_str_no_ps.test:10
do _cp852 "" <= lcase(trim(leading 1 from 12222)) not between '1' and '2';
--#
-- source: t/func_str_no_ps.test:11
do upper(substring(1.111111111111111111 from '2n'));
--#
-- source: t/func_str_no_ps.test:12
do nullif(1,'-' between lcase(right(11111111," 7,]" ))and '1');
--#
-- source: t/func_str_no_ps.test:13
do upper(right(198039009115594390000000000000000000000.000000,35));
--#
-- source: t/func_str_no_ps.test:16
do replace(ltrim(from_unixtime(0,' %T ')), '0', '1');
--#
-- source: t/func_str_no_ps.test:17
do insert(ltrim(from_unixtime(0,' %T ')), 2, 1, 'hi');
--#
-- source: t/func_str_no_ps.test:19
set @old_collation_connection=@@collation_connection;
--#
-- source: t/func_str_no_ps.test:20
set collation_connection="utf8mb3_general_ci";
--#
-- source: t/func_str_no_ps.test:22
set collation_connection=@old_collation_connection;
--#
-- source: t/func_system.test:9
select charset(database());
--#
-- source: t/func_system.test:10
select database() = "test";
--#
-- source: t/func_system.test:11
select database() = _utf8mb3"test";
--#
-- source: t/func_system.test:12
select database() = _latin1"test";
--#
-- source: t/func_system.test:14
select user() like "%@%";
--#
-- source: t/func_system.test:15
select user() like _utf8mb3"%@%";
--#
-- source: t/func_system.test:16
select user() like _latin1"%@%";
--#
-- source: t/func_system.test:17
select charset(user());
--#
-- source: t/func_system.test:19
select version()>="3.23.29";
--#
-- source: t/func_system.test:20
select version()>=_utf8mb3"3.23.29";
--#
-- source: t/func_system.test:21
select version()>=_latin1"3.23.29";
--#
-- source: t/func_system.test:22
select charset(version());
--#
-- source: t/func_system.test:23
explain select database(), user();
--#
-- source: t/func_system.test:32
select charset(charset(_utf8mb3'a')), charset(collation(_utf8mb3'a'));
--#
-- source: t/func_system.test:33
select collation(charset(_utf8mb3'a')), collation(collation(_utf8mb3'a'));
--#
-- source: t/func_system.test:34
create table t1 select charset(_utf8mb3'a'), collation(_utf8mb3'a');
--#
-- source: t/func_system.test:41
select TRUE,FALSE,NULL;
--#
-- source: t/func_system.test:47
create table t1 (c1 char(5)) character set=latin1;
--#
-- source: t/func_system.test:48
insert into t1 values('row 1');
--#
-- source: t/func_system.test:49
insert into t1 values('row 2');
--#
-- source: t/func_system.test:50
insert into t1 values('row 3');
--#
-- source: t/func_system.test:51
select concat(user(), '--', c1) from t1;
--#
-- source: t/func_system.test:52
select concat(database(), '--', c1) from t1;
--#
-- source: t/func_system.test:58
create table t1 (a char(10)) character set latin1;
--#
-- source: t/func_system.test:59
select * from t1 where a=version();
--#
-- source: t/func_system.test:60
select * from t1 where a=database();
--#
-- source: t/func_system.test:61
select * from t1 where a=user();
--#
-- source: t/func_system.test:63
select left(concat(a,version()),1) from t1;
--#
-- source: t/func_system.test:69
prepare s from "DO SHA2(DATABASE(),256);";
--#
-- source: t/func_system.test:77
CREATE DATABASE
db345678901234567890123456789012345678901234567890123456789012345;
--#
-- source: t/func_system.test:80
CREATE DATABASE
db34567890123456789012345678901234567890123456789012345678901234;
--#
-- source: t/func_system.test:83
USE db34567890123456789012345678901234567890123456789012345678901234;
--#
-- source: t/func_system.test:85
SELECT DATABASE();
--#
-- source: t/func_system.test:86
SELECT DATABASE() UNION SELECT DATABASE();
--#
-- source: t/func_system.test:87
SELECT DATABASE() UNION ALL SELECT DATABASE();
--#
-- source: t/func_system.test:91
DROP DATABASE db34567890123456789012345678901234567890123456789012345678901234;
--#
-- source: t/func_test.test:7
select 0=0,1>0,1>=1,1<0,1<=0,1!=0,strcmp("abc","abcd"),strcmp("b","a"),strcmp("a","a") ;
--#
-- source: t/func_test.test:8
select "a"<"b","a"<="b","b">="a","b">"a","a"="A","a"<>"b";
--#
-- source: t/func_test.test:9
select "a "="A", "A "="a", "a  " <= "A b";
--#
-- source: t/func_test.test:10
select "abc" like "a%", "abc" not like "%d%", "a%" like "a\%","abc%" like "a%\%","abcd" like "a%b_%d", "a" like "%%a","abcde" like "a%_e","abc" like "abc%";
--#
-- source: t/func_test.test:11
select "a" like "%%b","a" like "%%ab","ab" like "a\%", "ab" like "_", "ab" like "ab_", "abc" like "%_d", "abc" like "abc%d";
--#
-- source: t/func_test.test:12
select '?' like '|%', '?' like '|%' ESCAPE '|', '%' like '|%', '%' like '|%' ESCAPE '|', '%' like '%';
--#
-- source: t/func_test.test:13
select 'abc' like '%c','abcabc' like '%c',  "ab" like "", "ab" like "a", "ab" like "ab";
--#
-- source: t/func_test.test:15
select "aba" regexp concat("^","a");
--#
-- source: t/func_test.test:16
select !0,NOT 0=1,!(0=0),1 AND 1,1 && 0,0 OR 1,1 || NULL, 1=1 or 1=1 and 1=0;
--#
-- source: t/func_test.test:17
select 2 between 1 and 3, "monty" between "max" and "my",2=2 and "monty" between "max" and "my" and 3=3;
--#
-- source: t/func_test.test:18
select 'b' between 'a' and 'c', 'B' between 'a' and 'c';
--#
-- source: t/func_test.test:19
select 2 in (3,2,5,9,5,1),"monty" in ("david","monty","allan"), 1.2 in (1.4,1.2,1.0);
--#
-- source: t/func_test.test:20
select -1.49 or -1.49,0.6 or 0.6;
--#
-- source: t/func_test.test:21
select 3 ^ 11, 1 ^ 1, 1 ^ 0, 1 ^ NULL, NULL ^ 1;
--#
-- source: t/func_test.test:22
explain select 3 ^ 11, 1 ^ 1, 1 ^ 0, 1 ^ NULL, NULL ^ 1;
--#
-- source: t/func_test.test:23
select 1 XOR 1, 1 XOR 0, 0 XOR 1, 0 XOR 0, NULL XOR 1, 1 XOR NULL, 0 XOR NULL;
--#
-- source: t/func_test.test:24
select 1 like 2 xor 2 like 1;
--#
-- source: t/func_test.test:25
select 10 % 7, 10 mod 7, 10 div 3;
--#
-- source: t/func_test.test:26
explain select 10 % 7, 10 mod 7, 10 div 3;
--#
-- source: t/func_test.test:27
select 18446744073709551615, 18446744073709551615 DIV 1, 18446744073709551615 DIV 2;
--#
-- source: t/func_test.test:28
explain select (1 << 64)-1, ((1 << 64)-1) DIV 1, ((1 << 64)-1) DIV 2;
--#
-- source: t/func_test.test:33
select * from t1 where 1 xor 1;
--#
-- source: t/func_test.test:34
explain select * from t1 where 1 xor 1;
--#
-- source: t/func_test.test:35
select - a from t1;
--#
-- source: t/func_test.test:36
explain select - a from t1;
--#
-- source: t/func_test.test:43
select 5 between 0 and 10 between 0 and 1,(5 between 0 and 10) between 0 and 1;
--#
-- source: t/func_test.test:44
select 1 and 2 between 2 and 10, 2 between 2 and 10 and 1;
--#
-- source: t/func_test.test:45
select 1 and 0 or 2, 2 or 1 and 0;
--#
-- source: t/func_test.test:50
select _koi8r'a' = _koi8r'A';
--#
-- source: t/func_test.test:51
select _koi8r'a' = _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:52
explain select _koi8r'a' = _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:53
select _koi8r'a' = _koi8r'A' COLLATE koi8r_bin;
--#
-- source: t/func_test.test:54
select _koi8r'a' COLLATE koi8r_general_ci = _koi8r'A';
--#
-- source: t/func_test.test:55
select _koi8r'a' COLLATE koi8r_bin = _koi8r'A';
--#
-- source: t/func_test.test:57
select _koi8r'a' COLLATE koi8r_bin = _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:59
select _koi8r'a' = _latin1'A';
--#
-- source: t/func_test.test:61
select strcmp(_koi8r'a', _koi8r'A');
--#
-- source: t/func_test.test:62
select strcmp(_koi8r'a', _koi8r'A' COLLATE koi8r_general_ci);
--#
-- source: t/func_test.test:63
select strcmp(_koi8r'a', _koi8r'A' COLLATE koi8r_bin);
--#
-- source: t/func_test.test:64
select strcmp(_koi8r'a' COLLATE koi8r_general_ci, _koi8r'A');
--#
-- source: t/func_test.test:65
select strcmp(_koi8r'a' COLLATE koi8r_bin, _koi8r'A');
--#
-- source: t/func_test.test:67
select strcmp(_koi8r'a' COLLATE koi8r_general_ci, _koi8r'A' COLLATE koi8r_bin);
--#
-- source: t/func_test.test:69
select strcmp(_koi8r'a', _latin1'A');
--#
-- source: t/func_test.test:71
select _koi8r'a' LIKE _koi8r'A';
--#
-- source: t/func_test.test:72
select _koi8r'a' LIKE _koi8r'A' COLLATE koi8r_general_ci;
--#
-- source: t/func_test.test:73
select _koi8r'a' LIKE _koi8r'A' COLLATE koi8r_bin;
--#
-- source: t/func_test.test:74
select _koi8r'a' COLLATE koi8r_general_ci LIKE _koi8r'A';
--#
-- source: t/func_test.test:75
select _koi8r'a' COLLATE koi8r_bin LIKE _koi8r'A';
--#
-- source: t/func_test.test:77
select _koi8r'a' COLLATE koi8r_general_ci LIKE _koi8r'A' COLLATE koi8r_bin;
--#
-- source: t/func_test.test:79
select _koi8r'a' LIKE _latin1'A';
--#
-- source: t/func_test.test:88
INSERT INTO t2 VALUES (1,'Everyone',2),(2,'Help',3),(3,'Customer Support',1);
--#
-- source: t/func_test.test:89
SELECT f_acc.`rank`, a1.`rank`, a2.`rank`  FROM t1 LEFT JOIN t1 f1 ON  (f1.access_id=1 AND f1.faq_group_id = t1.faq_group_id) LEFT JOIN t2 a1 ON (a1.access_id =  f1.access_id) LEFT JOIN t1 f2 ON (f2.access_id=3 AND  f2.faq_group_id = t1.faq_group_id) LEFT  JOIN t2 a2 ON (a2.access_id = f2.access_id), t2 f_acc WHERE LEAST(a1.`rank`,a2.`rank`) =  f_acc.`rank`;
--#
-- source: t/func_test.test:95
CREATE TABLE t1 (d varchar(6), k int);
--#
-- source: t/func_test.test:96
INSERT INTO t1 VALUES (NULL, 2);
--#
-- source: t/func_test.test:97
SELECT GREATEST(d,d) FROM t1 WHERE k=2;
--#
-- source: t/func_test.test:104
select 1197.90 mod 50;
--#
-- source: t/func_test.test:105
select 5.1 mod 3, 5.1 mod -3, -5.1 mod 3, -5.1 mod -3;
--#
-- source: t/func_test.test:111
select 5 mod 3, 5 mod -3, -5 mod 3, -5 mod -3;
--#
-- source: t/func_test.test:117
select (12%0) <=> null      as '1';
--#
-- source: t/func_test.test:118
select (12%0) is null       as '1';
--#
-- source: t/func_test.test:119
select 12%0                 as 'NULL';
--#
-- source: t/func_test.test:120
select 12%2                 as '0';
--#
-- source: t/func_test.test:121
select 12%NULL              as 'NULL';
--#
-- source: t/func_test.test:122
select 12 % null            as 'NULL';
--#
-- source: t/func_test.test:123
select null % 12            as 'NULL';
--#
-- source: t/func_test.test:124
select null % 0             as 'NULL';
--#
-- source: t/func_test.test:125
select 0 % null             as 'NULL';
--#
-- source: t/func_test.test:126
select null % null          as 'NULL';
--#
-- source: t/func_test.test:128
select (12 mod 0) <=> null  as '1';
--#
-- source: t/func_test.test:129
select (12 mod 0) is null   as '1';
--#
-- source: t/func_test.test:130
select 12 mod 0             as 'NULL';
--#
-- source: t/func_test.test:131
select 12 mod 2             as '0';
--#
-- source: t/func_test.test:132
select 12 mod null          as 'NULL';
--#
-- source: t/func_test.test:133
select null mod 12          as 'NULL';
--#
-- source: t/func_test.test:134
select null mod 0           as 'NULL';
--#
-- source: t/func_test.test:135
select 0 mod null           as 'NULL';
--#
-- source: t/func_test.test:136
select null mod null        as 'NULL';
--#
-- source: t/func_test.test:138
select mod(12.0, 0)         as 'NULL';
--#
-- source: t/func_test.test:139
select mod(12, 0.0)         as 'NULL';
--#
-- source: t/func_test.test:140
select mod(12, NULL)        as 'NULL';
--#
-- source: t/func_test.test:141
select mod(12.0, NULL)      as 'NULL';
--#
-- source: t/func_test.test:142
select mod(NULL, 2)         as 'NULL';
--#
-- source: t/func_test.test:143
select mod(NULL, 2.0)       as 'NULL';
--#
-- source: t/func_test.test:150
insert into t1 values (1,2), (2,3), (3,4), (4,5);
--#
-- source: t/func_test.test:151
select * from t1 where a not between 1 and 2;
--#
-- source: t/func_test.test:152
select * from t1 where a not between 1 and 2 and b not between 3 and 4;
--#
-- source: t/func_test.test:159
SELECT GREATEST(1,NULL) FROM DUAL;
--#
-- source: t/func_test.test:160
SELECT LEAST('xxx','aaa',NULL,'yyy') FROM DUAL;
--#
-- source: t/func_test.test:161
SELECT LEAST(1.1,1.2,NULL,1.0) FROM DUAL;
--#
-- source: t/func_test.test:162
SELECT GREATEST(1.5E+2,1.3E+2,NULL) FROM DUAL;
--#
-- source: t/func_test.test:171
SELECT greatest( 9223372036854775807 , 9223372036854775808 ) as g;
--#
-- source: t/func_test.test:172
SELECT least   ( 9223372036854775807 , 9223372036854775808 ) as l;
--#
-- source: t/func_test.test:174
SELECT greatest (9223372036854775808, -1, 18446744073709551615 ) as g;
--#
-- source: t/func_test.test:175
SELECT least    (9223372036854775808, -1, 18446744073709551615 ) as l;
--#
-- source: t/func_test.test:177
SELECT greatest (9223372036854775808, 18446744073709551615) as g;
--#
-- source: t/func_test.test:178
SELECT least    (9223372036854775808, 18446744073709551615) as l;
--#
-- source: t/func_test.test:180
CREATE TABLE t1 AS SELECT greatest(-1, 9223372036854775808);
--#
-- source: t/func_test.test:181
CREATE TABLE t2 AS SELECT greatest(9223372036854775808, 9223372036854775808);
--#
-- source: t/func_test.test:193
select greatest(1,_utf16'.',_utf8mb3'');
--#
-- source: t/func_test.test:297
SELECT GREATEST('11', '5', '2');
--#
-- source: t/func_test.test:298
SELECT GREATEST('11', 5, 2);
--#
-- source: t/func_test.test:299
SELECT GREATEST(11, 5, 2);
--#
-- source: t/func_test.test:300
SELECT LEAST('11', '5', '2');
--#
-- source: t/func_test.test:301
SELECT LEAST('11', 5, 2);
--#
-- source: t/func_test.test:302
SELECT LEAST(11, 5, 2);
--#
-- source: t/func_test.test:323
SELECT GREATEST('11', '5', '2') + 0;
--#
-- source: t/func_test.test:324
SELECT GREATEST('11', 5, 2) + 0;
--#
-- source: t/func_test.test:325
SELECT GREATEST(11, 5, 2) + 0;
--#
-- source: t/func_test.test:331
SELECT GREATEST('11', '5', '2') + 0.00;
--#
-- source: t/func_test.test:332
SELECT GREATEST('11', 5, 2) + 0.00;
--#
-- source: t/func_test.test:333
SELECT GREATEST(11, 5, 2) + 0.00;
--#
-- source: t/func_test.test:347
CREATE TABLE t1 (a DATETIME, b BLOB, c TEXT, d CHAR(10), e BINARY(10),
f VARBINARY(10));
--#
-- source: t/func_test.test:349
SET @a='2017-01-01';
--#
-- source: t/func_test.test:350
INSERT INTO t1 VALUES ('2017-02-02 12:00:00', @a, @a, @a, @a, @a);
--#
-- source: t/func_test.test:351
SELECT GREATEST(a, b), GREATEST(a, c), GREATEST(a, d), GREATEST(a, e),
GREATEST(a, f) FROM t1;
--#
-- source: t/func_test.test:353
SET @a=NULL;
--#
-- source: t/func_test.test:360
CREATE TABLE t1 (a INT PRIMARY KEY, b BIGINT(20) UNSIGNED);
--#
-- source: t/func_test.test:361
INSERT INTO t1 VALUES (1, 13836376518955650385);
--#
-- source: t/func_test.test:362
INSERT INTO t1 VALUES (1, 13836376518955650385) ON DUPLICATE KEY UPDATE b=GREATEST(b, VALUES(b));
--#
-- source: t/func_test.test:370
SET @a:='11';
--#
-- source: t/func_test.test:371
DO GREATEST(RIGHT(@a,1),1);
--#
-- source: t/func_test.test:372
DO LEAST(RIGHT(@a,1),1);
--#
-- source: t/func_test.test:381
CREATE TABLE t0017 (
  c0002 bigint(20) NOT NULL
);
--#
-- source: t/func_test.test:385
INSERT INTO t0017 (c0002)
VALUES (0);
--#
-- source: t/func_test.test:388
SELECT greatest(18446744073709551615, NULL)
FROM t0017;
--#
-- source: t/func_test.test:391
SELECT
count(greatest(18446744073709551615, NULL))
FROM t0017;
--#
-- source: t/func_test.test:395
DROP TABLE t0017;
--#
-- source: t/func_test.test:403
CREATE TABLE t1 (c1 INT UNSIGNED, c2 INT UNSIGNED);
--#
-- source: t/func_test.test:404
INSERT INTO t1 VALUES (202, 1);
--#
-- source: t/func_test.test:405
SELECT * FROM t1 WHERE (GREATEST(c1, c2) = 42) AND (c2 = 1);
--#
-- source: t/func_test.test:412
DO NULLIF((GREATEST(FROM_UNIXTIME(1537024679) , _utf32 "*b!" )),
          (FROM_UNIXTIME(1537013301) )
	 );
--#
-- source: t/func_test.test:420
CREATE TABLE t1 (a DOUBLE, b DOUBLE);
--#
-- source: t/func_test.test:421
CREATE TABLE t2 (a INTEGER, b INTEGER);
--#
-- source: t/func_test.test:423
INSERT INTO t1 values(1, NULL), (1, 1);
--#
-- source: t/func_test.test:424
INSERT INTO t2 values(1, NULL), (1, 1);
--#
-- source: t/func_test.test:426
SELECT SUM(LEAST(a, b)) FROM t1;
--#
-- source: t/func_test.test:427
SELECT SUM(LEAST(a, b)) FROM t2;
--#
-- source: t/func_test.test:437
CREATE TABLE t1 (
c1 VARCHAR(10),
c2 VARCHAR(10),
c3 DATE NOT NULL,
c4 INT,
UNIQUE KEY ix (c1, c3 DESC, c4 DESC));
--#
-- source: t/func_test.test:444
EXPLAIN
SELECT c1 FROM t1
WHERE c1= 'abc' AND
      c2 IN ('def') AND
      c3 BETWEEN '2022-03-16' AND '2022-03-16'
ORDER BY c3 DESC;
--#
-- source: t/func_test.test:457
CREATE TABLE T4 (
  F1 DATE,
  F2 DATETIME,
  F3 TIMESTAMP,
  F4 INTEGER,
  F5 TIME
);
--#
-- source: t/func_test.test:465
INSERT INTO T4 VALUES
('2018-10-10', '2018-11-11 01:01:01', '2018-10-10 02:02:02', 19590425, '838:01:01'),
('2018-12-31', '2018-12-31 23:59:59', '2019-01-01 00:00:01', 19590425, '000:01:01'),
('1901-12-31', '1901-12-31 23:59:59', '1971-01-01 00:00:01', 20220801, '800:01:01'),
('2060-12-31', '2060-12-31 23:59:59', '2037-01-01 00:00:01', 12350101, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 12350101, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 20601231, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 20601231, '01:01:01'),
('2060-12-31', '2018-12-31 23:59:59', '2018-12-31 23:59:59', 20601231, '01:01:01');
--#
-- source: t/func_test.test:475
SELECT GREATEST(F4, F1) FROM T4;
--#
-- source: t/func_test.test:476
SELECT GREATEST(F1, F4) FROM T4;
--#
-- source: t/func_test.test:478
SELECT GREATEST(F1, F4, F3) FROM T4;
--#
-- source: t/func_test.test:479
SELECT GREATEST(F3, F4, F1) FROM T4;
--#
-- source: t/func_test.test:481
SELECT GREATEST(F1, F4, F2) FROM T4;
--#
-- source: t/func_test.test:483
DROP TABLE T4;
--#
-- source: t/func_test.test:490
CREATE TABLE t1 (
  c1 datetime NOT NULL,
  c2 varchar(7) NOT NULL
);
--#
-- source: t/func_test.test:495
INSERT INTO t1 VALUES
('1900-01-01 10:10:10','zgkt'),
('2000-08-19 10:10:10','yzgk'),
('2005-10-18 17:41:54','tyz'),
('2000-03-03 23:40:04','ityzg'),
('1900-01-01 10:10:10','wityzg');
--#
-- source: t/func_test.test:503
SELECT
  CONVERT(LEAST(c1,
                CASE (COT(c2)) WHEN c1 THEN c2 ELSE 0 END ),
          SIGNED)
FROM t1;
--#
-- source: t/func_test.test:515
SET SESSION sql_mode='';
--#
-- source: t/func_test.test:517
CREATE TABLE t1 (
  c1 datetime NOT NULL
) ;
--#
-- source: t/func_test.test:520
INSERT INTO t1 VALUES
('2007-05-16 19:15:59'),
('2004-10-19 22:37:33'),
('2000-08-16 05:05:15'),
('2001-11-04 19:07:55');
--#
-- source: t/func_test.test:527
SELECT
STD( c1 % '2006-08-23 21:41:12.036166' )
FROM t1
GROUP BY BIN_TO_UUID( c1 ),
         CAST( LEAST( c1, CONVERT(c1, UNSIGNED) ) AS DECIMAL );
--#
-- source: t/func_test.test:533
SET SESSION sql_mode=default;
--#
-- source: t/func_test.test:539
CREATE TABLE t(id INT PRIMARY KEY,
               set_col SET('a', 'b', 'c'),
               enum_col ENUM('d', 'e'));
--#
-- source: t/func_test.test:543
INSERT INTO t VALUES (1, 'a,b', 'd'), (2, 'b,c', 'e');
--#
-- source: t/func_test.test:546
SELECT LEAST(set_col, NULL) AS col1,
       LEAST(NULL, set_col) AS col2,
       LEAST(set_col, set_col) AS col3,
       LEAST(set_col, enum_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:553
SELECT GREATEST(set_col, NULL) AS col1,
       GREATEST(NULL, set_col) AS col2,
       GREATEST(set_col, set_col) AS col3,
       GREATEST(set_col, enum_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:560
SELECT LEAST(enum_col, NULL) AS col1,
       LEAST(NULL, enum_col) AS col2,
       LEAST(enum_col, enum_col) AS col3,
       LEAST(enum_col, set_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:567
SELECT GREATEST(enum_col, NULL) AS col1,
       GREATEST(NULL, enum_col) AS col2,
       GREATEST(enum_col, enum_col) AS col3,
       GREATEST(enum_col, set_col) AS col4
FROM t UNION SELECT 1, 2, 3, 4;
--#
-- source: t/func_test.test:585
INSERT INTO t VALUES('a', 'a', 'a', 'a');
--#
-- source: t/func_test.test:586
SELECT GREATEST(_utf8mb4 'a', a) FROM t;
--#
-- source: t/func_test.test:592
SELECT GREATEST(_utf8mb4 'a', b) FROM t;
--#
-- source: t/func_test.test:596
SELECT GREATEST(_utf8mb4 'a', c) FROM t;
--#
-- source: t/func_test.test:602
SELECT GREATEST(_utf8mb4 'a', d) FROM t;
--#
-- source: t/func_test.test:604
SELECT GREATEST(_latin1 'a', a) FROM t;
--#
-- source: t/func_test.test:610
SELECT GREATEST(_latin1 'a', c) FROM t;
--#
-- source: t/func_test.test:624
CREATE TABLE t1 (
  id INT UNSIGNED NOT NULL
);
--#
-- source: t/func_test.test:628
SELECT id FROM t1 WHERE LEAST(id, id) AND -1 = id;
--#
-- source: t/func_test.test:635
CREATE TABLE t1(t TIME, d DATE, y YEAR);
--#
-- source: t/func_test.test:639
SET TIMESTAMP = UNIX_TIMESTAMP('2025-01-01 00:00:00');
--#
-- source: t/func_test.test:641
SELECT FROM_UNIXTIME(GREATEST(d, t, y)) FROM t1;
--#
-- source: t/func_test.test:651
CREATE TABLE t0(c0 LONGTEXT);
--#
-- source: t/func_test.test:652
INSERT INTO t0(c0) VALUES(0.1);
--#
-- source: t/func_test.test:653
CREATE TABLE t1(c0 INT ZEROFILL PRIMARY KEY);
--#
-- source: t/func_test.test:654
INSERT IGNORE INTO t1(c0) VALUES(NULL);
--#
-- source: t/func_test.test:656
SELECT NOT (LEAST(t0.c0, t1.c0) OR t1.c0) AS c FROM t1, t0;
--#
-- source: t/func_test.test:657
SELECT * FROM t1, t0 WHERE NOT (LEAST(t0.c0, t1.c0) OR t1.c0);
--#
-- source: t/func_test.test:659
DROP TABLE t0, t1;
--#
-- source: t/func_time.test:9
set time_zone="+03:00";
--#
-- source: t/func_time.test:11
select from_days(to_days("960101")),to_days(960201)-to_days("19960101"),to_days(date_add(curdate(), interval 1 day))-to_days(curdate()),weekday("1997-11-29");
--#
-- source: t/func_time.test:12
select period_add("9602",-12),period_diff(199505,"9404") ;
--#
-- source: t/func_time.test:14
select now()-now(),weekday(curdate())-weekday(now()),unix_timestamp()-unix_timestamp(now());
--#
-- source: t/func_time.test:15
select from_unixtime(unix_timestamp("1994-03-02 10:11:12")),from_unixtime(unix_timestamp("1994-03-02 10:11:12"),"%Y-%m-%d %h:%i:%s"),from_unixtime(unix_timestamp("1994-03-02 10:11:12"))+0;
--#
-- source: t/func_time.test:16
select sec_to_time(9001),sec_to_time(9001)+0,time_to_sec("15:12:22"),
  sec_to_time(time_to_sec("0:30:47")/6.21);
--#
-- source: t/func_time.test:18
select sec_to_time(time_to_sec('-838:59:59'));
--#
-- source: t/func_time.test:19
select now()-curdate()*1000000-curtime();
--#
-- source: t/func_time.test:23
select date_format("1997-01-02 03:04:05", "%M %W %D %Y %y %m %d %h %i %s %w");
--#
-- source: t/func_time.test:24
select date_format("1997-01-02", concat("%M %W %D ","%Y %y %m %d %h %i %s %w"));
--#
-- source: t/func_time.test:25
select dayofmonth("1997-01-02"),dayofmonth(19970323);
--#
-- source: t/func_time.test:26
select month("1997-01-02"),year("98-02-03"),dayofyear("1997-12-31");
--#
-- source: t/func_time.test:27
select month("2001-02-00"),year("2001-00-00");
--#
-- source: t/func_time.test:28
select DAYOFYEAR("1997-03-03"), WEEK("1998-03-03"), QUARTER(980303);
--#
-- source: t/func_time.test:29
select HOUR("1997-03-03 23:03:22"), MINUTE("23:03:22"), SECOND(230322);
--#
-- source: t/func_time.test:32
select week(19980101),week(19970101),week(19980101,1),week(19970101,1);
--#
-- source: t/func_time.test:33
select week(19981231),week(19971231),week(19981231,1),week(19971231,1);
--#
-- source: t/func_time.test:34
select week(19950101),week(19950101,1);
--#
-- source: t/func_time.test:35
select yearweek('1981-12-31',1),yearweek('1982-01-01',1),yearweek('1982-12-31',1),yearweek('1983-01-01',1);
--#
-- source: t/func_time.test:36
select yearweek('1987-01-01',1),yearweek('1987-01-01');
--#
-- source: t/func_time.test:37
select week("2000-01-01",0) as '2000', week("2001-01-01",0) as '2001', week("2002-01-01",0) as '2002',week("2003-01-01",0) as '2003', week("2004-01-01",0) as '2004', week("2005-01-01",0) as '2005', week("2006-01-01",0) as '2006';
--#
-- source: t/func_time.test:38
select week("2000-01-06",0) as '2000', week("2001-01-06",0) as '2001', week("2002-01-06",0) as '2002',week("2003-01-06",0) as '2003', week("2004-01-06",0) as '2004', week("2005-01-06",0) as '2005', week("2006-01-06",0) as '2006';
--#
-- source: t/func_time.test:39
select week("2000-01-01",1) as '2000', week("2001-01-01",1) as '2001', week("2002-01-01",1) as '2002',week("2003-01-01",1) as '2003', week("2004-01-01",1) as '2004', week("2005-01-01",1) as '2005', week("2006-01-01",1) as '2006';
--#
-- source: t/func_time.test:40
select week("2000-01-06",1) as '2000', week("2001-01-06",1) as '2001', week("2002-01-06",1) as '2002',week("2003-01-06",1) as '2003', week("2004-01-06",1) as '2004', week("2005-01-06",1) as '2005', week("2006-01-06",1) as '2006';
--#
-- source: t/func_time.test:41
select yearweek("2000-01-01",0) as '2000', yearweek("2001-01-01",0) as '2001', yearweek("2002-01-01",0) as '2002',yearweek("2003-01-01",0) as '2003', yearweek("2004-01-01",0) as '2004', yearweek("2005-01-01",0) as '2005', yearweek("2006-01-01",0) as '2006';
--#
-- source: t/func_time.test:42
select yearweek("2000-01-06",0) as '2000', yearweek("2001-01-06",0) as '2001', yearweek("2002-01-06",0) as '2002',yearweek("2003-01-06",0) as '2003', yearweek("2004-01-06",0) as '2004', yearweek("2005-01-06",0) as '2005', yearweek("2006-01-06",0) as '2006';
--#
-- source: t/func_time.test:43
select yearweek("2000-01-01",1) as '2000', yearweek("2001-01-01",1) as '2001', yearweek("2002-01-01",1) as '2002',yearweek("2003-01-01",1) as '2003', yearweek("2004-01-01",1) as '2004', yearweek("2005-01-01",1) as '2005', yearweek("2006-01-01",1) as '2006';
--#
-- source: t/func_time.test:44
select yearweek("2000-01-06",1) as '2000', yearweek("2001-01-06",1) as '2001', yearweek("2002-01-06",1) as '2002',yearweek("2003-01-06",1) as '2003', yearweek("2004-01-06",1) as '2004', yearweek("2005-01-06",1) as '2005', yearweek("2006-01-06",1) as '2006';
--#
-- source: t/func_time.test:45
select week(19981231,2), week(19981231,3), week(20000101,2), week(20000101,3);
--#
-- source: t/func_time.test:46
select week(20001231,2),week(20001231,3);
--#
-- source: t/func_time.test:48
select week(19981231,0) as '0', week(19981231,1) as '1', week(19981231,2) as '2', week(19981231,3) as '3', week(19981231,4) as '4', week(19981231,5) as '5', week(19981231,6) as '6', week(19981231,7) as '7';
--#
-- source: t/func_time.test:49
select week(20000101,0) as '0', week(20000101,1) as '1', week(20000101,2) as '2', week(20000101,3) as '3', week(20000101,4) as '4', week(20000101,5) as '5', week(20000101,6) as '6', week(20000101,7) as '7';
--#
-- source: t/func_time.test:50
select week(20000106,0) as '0', week(20000106,1) as '1', week(20000106,2) as '2', week(20000106,3) as '3', week(20000106,4) as '4', week(20000106,5) as '5', week(20000106,6) as '6', week(20000106,7) as '7';
--#
-- source: t/func_time.test:51
select week(20001231,0) as '0', week(20001231,1) as '1', week(20001231,2) as '2', week(20001231,3) as '3', week(20001231,4) as '4', week(20001231,5) as '5', week(20001231,6) as '6', week(20001231,7) as '7';
--#
-- source: t/func_time.test:52
select week(20010101,0) as '0', week(20010101,1) as '1', week(20010101,2) as '2', week(20010101,3) as '3', week(20010101,4) as '4', week(20010101,5) as '5', week(20010101,6) as '6', week(20010101,7) as '7';
--#
-- source: t/func_time.test:54
select yearweek(20001231,0), yearweek(20001231,1), yearweek(20001231,2), yearweek(20001231,3), yearweek(20001231,4), yearweek(20001231,5), yearweek(20001231,6), yearweek(20001231,7);
--#
-- source: t/func_time.test:56
set default_week_format = 6;
--#
-- source: t/func_time.test:57
select week(20001231), week(20001231,6);
--#
-- source: t/func_time.test:58
set default_week_format = 0;
--#
-- source: t/func_time.test:60
set default_week_format = 2;
--#
-- source: t/func_time.test:61
select week(20001231),week(20001231,2),week(20001231,0);
--#
-- source: t/func_time.test:64
select date_format('1998-12-31','%x-%v'),date_format('1999-01-01','%x-%v');
--#
-- source: t/func_time.test:65
select date_format('1999-12-31','%x-%v'),date_format('2000-01-01','%x-%v');
--#
-- source: t/func_time.test:67
select dayname("1962-03-03"),dayname("1962-03-03")+0;
--#
-- source: t/func_time.test:68
select monthname("1972-03-04"),monthname("1972-03-04")+0;
--#
-- source: t/func_time.test:69
select time_format(19980131000000,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:70
select time_format(19980131010203,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:71
select time_format(19980131131415,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:72
select time_format(19980131010015,'%H|%I|%k|%l|%i|%p|%r|%S|%T');
--#
-- source: t/func_time.test:73
select date_format(concat('19980131',131415),'%H|%I|%k|%l|%i|%p|%r|%S|%T| %M|%W|%D|%Y|%y|%a|%b|%j|%m|%d|%h|%s|%w');
--#
-- source: t/func_time.test:74
select date_format(19980021000000,'%H|%I|%k|%l|%i|%p|%r|%S|%T| %M|%W|%D|%Y|%y|%a|%b|%j|%m|%d|%h|%s|%w');
--#
-- source: t/func_time.test:75
select date_add("1997-12-31 23:59:59",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:76
select date_add("1997-12-31 23:59:59",INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:77
select date_add("1997-12-31 23:59:59",INTERVAL 1 HOUR);
--#
-- source: t/func_time.test:78
select date_add("1997-12-31 23:59:59",INTERVAL 1 DAY);
--#
-- source: t/func_time.test:79
select date_add("1997-12-31 23:59:59",INTERVAL 1 MONTH);
--#
-- source: t/func_time.test:80
select date_add("1997-12-31 23:59:59",INTERVAL 1 YEAR);
--#
-- source: t/func_time.test:81
select date_add("1997-12-31 23:59:59",INTERVAL "1:1" MINUTE_SECOND);
--#
-- source: t/func_time.test:82
select date_add("1997-12-31 23:59:59",INTERVAL "1:1" HOUR_MINUTE);
--#
-- source: t/func_time.test:83
select date_add("1997-12-31 23:59:59",INTERVAL "1:1" DAY_HOUR);
--#
-- source: t/func_time.test:84
select date_add("1997-12-31 23:59:59",INTERVAL "1 1" YEAR_MONTH);
--#
-- source: t/func_time.test:85
select date_add("1997-12-31 23:59:59",INTERVAL "1:1:1" HOUR_SECOND);
--#
-- source: t/func_time.test:86
select date_add("1997-12-31 23:59:59",INTERVAL "1 1:1" DAY_MINUTE);
--#
-- source: t/func_time.test:87
select date_add("1997-12-31 23:59:59",INTERVAL "1 1:1:1" DAY_SECOND);
--#
-- source: t/func_time.test:89
select date_sub("1998-01-01 00:00:00",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:90
select date_sub("1998-01-01 00:00:00",INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:91
select date_sub("1998-01-01 00:00:00",INTERVAL 1 HOUR);
--#
-- source: t/func_time.test:92
select date_sub("1998-01-01 00:00:00",INTERVAL 1 DAY);
--#
-- source: t/func_time.test:93
select date_sub("1998-01-01 00:00:00",INTERVAL 1 MONTH);
--#
-- source: t/func_time.test:94
select date_sub("1998-01-01 00:00:00",INTERVAL 1 YEAR);
--#
-- source: t/func_time.test:95
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1" MINUTE_SECOND);
--#
-- source: t/func_time.test:96
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1" HOUR_MINUTE);
--#
-- source: t/func_time.test:97
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1" DAY_HOUR);
--#
-- source: t/func_time.test:98
select date_sub("1998-01-01 00:00:00",INTERVAL "1 1" YEAR_MONTH);
--#
-- source: t/func_time.test:99
select date_sub("1998-01-01 00:00:00",INTERVAL "1:1:1" HOUR_SECOND);
--#
-- source: t/func_time.test:100
select date_sub("1998-01-01 00:00:00",INTERVAL "1 1:1" DAY_MINUTE);
--#
-- source: t/func_time.test:101
select date_sub("1998-01-01 00:00:00",INTERVAL "1 1:1:1" DAY_SECOND);
--#
-- source: t/func_time.test:103
select date_add("1997-12-31 23:59:59",INTERVAL 100000 SECOND);
--#
-- source: t/func_time.test:104
select date_add("1997-12-31 23:59:59",INTERVAL -100000 MINUTE);
--#
-- source: t/func_time.test:105
select date_add("1997-12-31 23:59:59",INTERVAL 100000 HOUR);
--#
-- source: t/func_time.test:106
select date_add("1997-12-31 23:59:59",INTERVAL -100000 DAY);
--#
-- source: t/func_time.test:107
select date_add("1997-12-31 23:59:59",INTERVAL 100000 MONTH);
--#
-- source: t/func_time.test:108
select date_add("1997-12-31 23:59:59",INTERVAL -100000 YEAR);
--#
-- source: t/func_time.test:109
select date_add("1997-12-31 23:59:59",INTERVAL "10000:1" MINUTE_SECOND);
--#
-- source: t/func_time.test:110
select date_add("1997-12-31 23:59:59",INTERVAL "-10000:1" HOUR_MINUTE);
--#
-- source: t/func_time.test:111
select date_add("1997-12-31 23:59:59",INTERVAL "10000:1" DAY_HOUR);
--#
-- source: t/func_time.test:112
select date_add("1997-12-31 23:59:59",INTERVAL "-100 1" YEAR_MONTH);
--#
-- source: t/func_time.test:113
select date_add("1997-12-31 23:59:59",INTERVAL "10000:99:99" HOUR_SECOND);
--#
-- source: t/func_time.test:114
select date_add("1997-12-31 23:59:59",INTERVAL " -10000 99:99" DAY_MINUTE);
--#
-- source: t/func_time.test:115
select date_add("1997-12-31 23:59:59",INTERVAL "10000 99:99:99" DAY_SECOND);
--#
-- source: t/func_time.test:116
select "1997-12-31 23:59:59" + INTERVAL 1 SECOND;
--#
-- source: t/func_time.test:118
select "1998-01-01 00:00:00" - INTERVAL 1 SECOND;
--#
-- source: t/func_time.test:120
select date_sub("1998-01-02",INTERVAL 31 DAY);
--#
-- source: t/func_time.test:121
select date_add("1997-12-31",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:122
select date_add("1997-12-31",INTERVAL 1 DAY);
--#
-- source: t/func_time.test:123
select date_add(NULL,INTERVAL 100000 SECOND);
--#
-- source: t/func_time.test:124
select date_add("1997-12-31 23:59:59",INTERVAL NULL SECOND);
--#
-- source: t/func_time.test:125
select date_add("1997-12-31 23:59:59",INTERVAL NULL MINUTE_SECOND);
--#
-- source: t/func_time.test:126
select date_add("9999-12-31 23:59:59",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:127
select date_sub("0000-00-00 00:00:00",INTERVAL 1 SECOND);
--#
-- source: t/func_time.test:128
select date_add('1998-01-30',Interval 1 month);
--#
-- source: t/func_time.test:129
select date_add('1998-01-30',Interval '2:1' year_month);
--#
-- source: t/func_time.test:130
select date_add('1996-02-29',Interval '1' year);
--#
-- source: t/func_time.test:131
select extract(YEAR FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:132
select extract(YEAR_MONTH FROM "1999-01-02");
--#
-- source: t/func_time.test:133
select extract(DAY FROM "1999-01-02");
--#
-- source: t/func_time.test:134
select extract(DAY_HOUR FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:135
select extract(DAY_MINUTE FROM "02 10:11:12");
--#
-- source: t/func_time.test:136
select extract(DAY_SECOND FROM "225 10:11:12");
--#
-- source: t/func_time.test:137
select extract(HOUR FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:138
select extract(HOUR_MINUTE FROM "10:11:12");
--#
-- source: t/func_time.test:139
select extract(HOUR_SECOND FROM "10:11:12");
--#
-- source: t/func_time.test:140
select extract(MINUTE FROM "10:11:12");
--#
-- source: t/func_time.test:141
select extract(MINUTE_SECOND FROM "10:11:12");
--#
-- source: t/func_time.test:142
select extract(SECOND FROM "1999-01-02 10:11:12");
--#
-- source: t/func_time.test:143
select extract(MONTH FROM "2001-02-00");
--#
-- source: t/func_time.test:149
SELECT EXTRACT(QUARTER FROM '2004-01-15') AS quarter;
--#
-- source: t/func_time.test:150
SELECT EXTRACT(QUARTER FROM '2004-02-15') AS quarter;
--#
-- source: t/func_time.test:151
SELECT EXTRACT(QUARTER FROM '2004-03-15') AS quarter;
--#
-- source: t/func_time.test:152
SELECT EXTRACT(QUARTER FROM '2004-04-15') AS quarter;
--#
-- source: t/func_time.test:153
SELECT EXTRACT(QUARTER FROM '2004-05-15') AS quarter;
--#
-- source: t/func_time.test:154
SELECT EXTRACT(QUARTER FROM '2004-06-15') AS quarter;
--#
-- source: t/func_time.test:155
SELECT EXTRACT(QUARTER FROM '2004-07-15') AS quarter;
--#
-- source: t/func_time.test:156
SELECT EXTRACT(QUARTER FROM '2004-08-15') AS quarter;
--#
-- source: t/func_time.test:157
SELECT EXTRACT(QUARTER FROM '2004-09-15') AS quarter;
--#
-- source: t/func_time.test:158
SELECT EXTRACT(QUARTER FROM '2004-10-15') AS quarter;
--#
-- source: t/func_time.test:159
SELECT EXTRACT(QUARTER FROM '2004-11-15') AS quarter;
--#
-- source: t/func_time.test:160
SELECT EXTRACT(QUARTER FROM '2004-12-15') AS quarter;
--#
-- source: t/func_time.test:164
SELECT DATE_SUB(str_to_date('9999-12-31 00:01:00','%Y-%m-%d %H:%i:%s'), INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:165
SELECT DATE_ADD(str_to_date('9999-12-30 23:59:00','%Y-%m-%d %H:%i:%s'), INTERVAL 1 MINUTE);
--#
-- source: t/func_time.test:170
SELECT "1900-01-01 00:00:00" + INTERVAL 2147483648 SECOND;
--#
-- source: t/func_time.test:171
SELECT "1900-01-01 00:00:00" + INTERVAL "1:2147483647" MINUTE_SECOND;
--#
-- source: t/func_time.test:172
SELECT "1900-01-01 00:00:00" + INTERVAL "100000000:214748364700" MINUTE_SECOND;
--#
-- source: t/func_time.test:172
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<37 SECOND;
--#
-- source: t/func_time.test:173
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<31 MINUTE;
--#
-- source: t/func_time.test:174
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<20 HOUR;
--#
-- source: t/func_time.test:176
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<38 SECOND;
--#
-- source: t/func_time.test:177
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<33 MINUTE;
--#
-- source: t/func_time.test:178
SELECT "1900-01-01 00:00:00" + INTERVAL 1<<30 HOUR;
--#
-- source: t/func_time.test:179
SELECT "1900-01-01 00:00:00" + INTERVAL "1000000000:214748364700" MINUTE_SECOND;
--#
-- source: t/func_time.test:185
create table t1 (ctime varchar(20));
--#
-- source: t/func_time.test:186
insert into t1 values ('2001-01-12 12:23:40');
--#
-- source: t/func_time.test:187
select ctime, hour(ctime) from t1;
--#
-- source: t/func_time.test:188
select ctime from t1 where extract(MONTH FROM ctime) = 1 AND extract(YEAR FROM ctime) = 2001;
--#
-- source: t/func_time.test:196
create table t2 (id int, date date);
--#
-- source: t/func_time.test:198
insert ignore into t2 values (1, "0000-00-00");
--#
-- source: t/func_time.test:199
insert into t1 values (2);
--#
-- source: t/func_time.test:200
insert into t2 values (2, "2000-01-01");
--#
-- source: t/func_time.test:201
select monthname(date) from t1 inner join t2 on t1.id = t2.id;
--#
-- source: t/func_time.test:202
select monthname(date) from t1 inner join t2 on t1.id = t2.id order by t1.id;
--#
-- source: t/func_time.test:208
CREATE TABLE t1 (updated text) ENGINE=Innodb;
--#
-- source: t/func_time.test:210
SELECT month(updated) from t1;
--#
-- source: t/func_time.test:211
SELECT year(updated) from t1;
--#
-- source: t/func_time.test:219
create table t1 (d date, dt datetime, t timestamp, c char(10));
--#
-- source: t/func_time.test:220
insert ignore into t1 values ("0000-00-00", "0000-00-00", "0000-00-00", "0000-00-00");
--#
-- source: t/func_time.test:221
select dayofyear("0000-00-00"),dayofyear(d),dayofyear(dt),dayofyear(t),dayofyear(c) from t1;
--#
-- source: t/func_time.test:222
select dayofmonth("0000-00-00"),dayofmonth(d),dayofmonth(dt),dayofmonth(t),dayofmonth(c) from t1;
--#
-- source: t/func_time.test:223
select month("0000-00-00"),month(d),month(dt),month(t),month(c) from t1;
--#
-- source: t/func_time.test:224
select quarter("0000-00-00"),quarter(d),quarter(dt),quarter(t),quarter(c) from t1;
--#
-- source: t/func_time.test:225
select week("0000-00-00"),week(d),week(dt),week(t),week(c) from t1;
--#
-- source: t/func_time.test:226
select year("0000-00-00"),year(d),year(dt),year(t),year(c) from t1;
--#
-- source: t/func_time.test:227
select yearweek("0000-00-00"),yearweek(d),yearweek(dt),yearweek(t),yearweek(c) from t1;
--#
-- source: t/func_time.test:228
select to_days("0000-00-00"),to_days(d),to_days(dt),to_days(t),to_days(c) from t1;
--#
-- source: t/func_time.test:229
select extract(MONTH FROM "0000-00-00"),extract(MONTH FROM d),extract(MONTH FROM dt),extract(MONTH FROM t),extract(MONTH FROM c) from t1;
--#
-- source: t/func_time.test:237
CREATE TABLE t1 ( start datetime default NULL);
--#
-- source: t/func_time.test:238
INSERT INTO t1 VALUES ('2002-10-21 00:00:00'),('2002-10-28 00:00:00'),('2002-11-04 00:00:00');
--#
-- source: t/func_time.test:239
CREATE TABLE t2 ( ctime1 timestamp NOT NULL, ctime2 timestamp NOT NULL);
--#
-- source: t/func_time.test:240
INSERT INTO t2 VALUES (20021029165106,20021105164731);
--#
-- source: t/func_time.test:241
CREATE TABLE t3 (ctime1 char(19) NOT NULL, ctime2 char(19) NOT NULL);
--#
-- source: t/func_time.test:242
INSERT INTO t3 VALUES ("2002-10-29 16:51:06","2002-11-05 16:47:31");
--#
-- source: t/func_time.test:245
select * from t1, t2 where t1.start between t2.ctime1 and t2.ctime2;
--#
-- source: t/func_time.test:246
select * from t1, t2 where t1.start >= t2.ctime1 and t1.start <= t2.ctime2;
--#
-- source: t/func_time.test:247
select * from t1, t3 where t1.start between t3.ctime1 and t3.ctime2;
--#
-- source: t/func_time.test:253
select @a:=FROM_UNIXTIME(1);
--#
-- source: t/func_time.test:254
select unix_timestamp(@a);
--#
-- source: t/func_time.test:255
select unix_timestamp('1969-12-01 19:00:01');
--#
-- source: t/func_time.test:267
select from_unixtime(-1);
--#
-- source: t/func_time.test:268
SELECT FROM_UNIXTIME(-0.000001);
--#
-- source: t/func_time.test:271
select from_unixtime(0);
--#
-- source: t/func_time.test:282
SELECT COERCIBILITY(MONTHNAME('1970-01-01')),COERCIBILITY(DAYNAME('1970-01-01'));
--#
-- source: t/func_time.test:288
CREATE TABLE t1 (datetime datetime, timestamp timestamp, date date, time time);
--#
-- source: t/func_time.test:289
INSERT INTO t1 values ("2001-01-02 03:04:05", "2002-01-02 03:04:05", "2003-01-02", "06:07:08");
--#
-- source: t/func_time.test:292
select date_add("1997-12-31",INTERVAL "1 1" YEAR_MONTH);
--#
-- source: t/func_time.test:294
select date_add(datetime, INTERVAL 1 SECOND) from t1;
--#
-- source: t/func_time.test:295
select date_add(datetime, INTERVAL 1 YEAR) from t1;
--#
-- source: t/func_time.test:297
select date_add(date,INTERVAL 1 SECOND) from t1;
--#
-- source: t/func_time.test:298
select date_add(date,INTERVAL 1 MINUTE) from t1;
--#
-- source: t/func_time.test:299
select date_add(date,INTERVAL 1 HOUR) from t1;
--#
-- source: t/func_time.test:300
select date_add(date,INTERVAL 1 DAY) from t1;
--#
-- source: t/func_time.test:301
select date_add(date,INTERVAL 1 MONTH) from t1;
--#
-- source: t/func_time.test:302
select date_add(date,INTERVAL 1 YEAR) from t1;
--#
-- source: t/func_time.test:303
select date_add(date,INTERVAL "1:1" MINUTE_SECOND) from t1;
--#
-- source: t/func_time.test:304
select date_add(date,INTERVAL "1:1" HOUR_MINUTE) from t1;
--#
-- source: t/func_time.test:305
select date_add(date,INTERVAL "1:1" DAY_HOUR) from t1;
--#
-- source: t/func_time.test:306
select date_add(date,INTERVAL "1 1" YEAR_MONTH) from t1;
--#
-- source: t/func_time.test:307
select date_add(date,INTERVAL "1:1:1" HOUR_SECOND) from t1;
--#
-- source: t/func_time.test:308
select date_add(date,INTERVAL "1 1:1" DAY_MINUTE) from t1;
--#
-- source: t/func_time.test:309
select date_add(date,INTERVAL "1 1:1:1" DAY_SECOND) from t1;
--#
-- source: t/func_time.test:310
select date_add(date,INTERVAL "1" WEEK) from t1;
--#
-- source: t/func_time.test:311
select date_add(date,INTERVAL "1" QUARTER) from t1;
--#
-- source: t/func_time.test:312
select timestampadd(MINUTE, 1, date) from t1;
--#
-- source: t/func_time.test:313
select timestampadd(WEEK, 1, date) from t1;
--#
-- source: t/func_time.test:314
select timestampadd(SQL_TSI_SECOND, 1, date) from t1;
--#
-- source: t/func_time.test:316
select timestampdiff(MONTH, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:317
select timestampdiff(YEAR, '2002-05-01', '2001-01-01') as a;
--#
-- source: t/func_time.test:318
select timestampdiff(QUARTER, '2002-05-01', '2001-01-01') as a;
--#
-- source: t/func_time.test:319
select timestampdiff(MONTH, '2000-03-28', '2000-02-29') as a;
--#
-- source: t/func_time.test:320
select timestampdiff(MONTH, '1991-03-28', '2000-02-29') as a;
--#
-- source: t/func_time.test:321
select timestampdiff(SQL_TSI_WEEK, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:322
select timestampdiff(SQL_TSI_HOUR, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:323
select timestampdiff(SQL_TSI_DAY, '2001-02-01', '2001-05-01') as a;
--#
-- source: t/func_time.test:324
select timestampdiff(SQL_TSI_MINUTE, '2001-02-01 12:59:59', '2001-05-01 12:58:59') as a;
--#
-- source: t/func_time.test:325
select timestampdiff(SQL_TSI_SECOND, '2001-02-01 12:59:59', '2001-05-01 12:58:58') as a;
--#
-- source: t/func_time.test:327
select timestampdiff(SQL_TSI_DAY, '1986-02-01', '1986-03-01') as a1,
       timestampdiff(SQL_TSI_DAY, '1900-02-01', '1900-03-01') as a2,
       timestampdiff(SQL_TSI_DAY, '1996-02-01', '1996-03-01') as a3,
       timestampdiff(SQL_TSI_DAY, '2000-02-01', '2000-03-01') as a4;
--#
-- source: t/func_time.test:333
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-11 14:30:27');
--#
-- source: t/func_time.test:334
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-11 14:30:28');
--#
-- source: t/func_time.test:335
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-11 14:30:29');
--#
-- source: t/func_time.test:336
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-12 14:30:27');
--#
-- source: t/func_time.test:337
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-12 14:30:28');
--#
-- source: t/func_time.test:338
SELECT TIMESTAMPDIFF(day,'2006-01-10 14:30:28','2006-01-12 14:30:29');
--#
-- source: t/func_time.test:340
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-17 14:30:27');
--#
-- source: t/func_time.test:341
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-17 14:30:28');
--#
-- source: t/func_time.test:342
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-17 14:30:29');
--#
-- source: t/func_time.test:343
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-24 14:30:27');
--#
-- source: t/func_time.test:344
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-24 14:30:28');
--#
-- source: t/func_time.test:345
SELECT TIMESTAMPDIFF(week,'2006-01-10 14:30:28','2006-01-24 14:30:29');
--#
-- source: t/func_time.test:347
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-02-10 14:30:27');
--#
-- source: t/func_time.test:348
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-02-10 14:30:28');
--#
-- source: t/func_time.test:349
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-02-10 14:30:29');
--#
-- source: t/func_time.test:350
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-03-10 14:30:27');
--#
-- source: t/func_time.test:351
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-03-10 14:30:28');
--#
-- source: t/func_time.test:352
SELECT TIMESTAMPDIFF(month,'2006-01-10 14:30:28','2006-03-10 14:30:29');
--#
-- source: t/func_time.test:354
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2007-01-10 14:30:27');
--#
-- source: t/func_time.test:355
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2007-01-10 14:30:28');
--#
-- source: t/func_time.test:356
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2007-01-10 14:30:29');
--#
-- source: t/func_time.test:357
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2008-01-10 14:30:27');
--#
-- source: t/func_time.test:358
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2008-01-10 14:30:28');
--#
-- source: t/func_time.test:359
SELECT TIMESTAMPDIFF(year,'2006-01-10 14:30:28','2008-01-10 14:30:29');
--#
-- source: t/func_time.test:363
select date_add(time,INTERVAL 1 SECOND) from t1;
--#
-- source: t/func_time.test:367
select last_day('2000-02-05') as f1, last_day('2002-12-31') as f2,
       last_day('2003-03-32') as f3, last_day('2003-04-01') as f4,
       last_day('2001-01-01 01:01:01') as f5, last_day(NULL),
       last_day('2001-02-12');
--#
-- source: t/func_time.test:372
create table t1 select last_day('2000-02-05') as a,
                from_days(to_days("960101")) as b;
--#
-- source: t/func_time.test:377
select last_day('2000-02-05') as a,
       from_days(to_days("960101")) as b;
--#
-- source: t/func_time.test:380
select date_add(last_day("1997-12-1"), INTERVAL 1 DAY);
--#
-- source: t/func_time.test:381
select length(last_day("1997-12-1"));
--#
-- source: t/func_time.test:382
select last_day("1997-12-1")+0;
--#
-- source: t/func_time.test:383
select last_day("1997-12-1")+0.0;
--#
-- source: t/func_time.test:388
select strcmp(date_sub(localtimestamp(), interval 3 hour), utc_timestamp())=0;
--#
-- source: t/func_time.test:389
select strcmp(date_format(date_sub(localtimestamp(), interval 3 hour),"%T"), utc_time())=0;
--#
-- source: t/func_time.test:390
select strcmp(date_format(date_sub(localtimestamp(), interval 3 hour),"%Y-%m-%d"), utc_date())=0;
--#
-- source: t/func_time.test:391
select strcmp(date_format(utc_timestamp(),"%T"), utc_time())=0;
--#
-- source: t/func_time.test:392
select strcmp(date_format(utc_timestamp(),"%Y-%m-%d"), utc_date())=0;
--#
-- source: t/func_time.test:393
select strcmp(concat(utc_date(),' ',utc_time()),utc_timestamp())=0;
--#
-- source: t/func_time.test:397
SET @TMP='2007-08-01 12:22:49';
--#
-- source: t/func_time.test:398
CREATE TABLE t1 (d DATETIME);
--#
-- source: t/func_time.test:399
INSERT INTO t1 VALUES ('2007-08-01 12:22:59');
--#
-- source: t/func_time.test:400
INSERT INTO t1 VALUES ('2007-08-01 12:23:01');
--#
-- source: t/func_time.test:401
INSERT INTO t1 VALUES ('2007-08-01 12:23:20');
--#
-- source: t/func_time.test:402
SELECT count(*) FROM t1 WHERE d>FROM_DAYS(TO_DAYS(@TMP)) AND d<=FROM_DAYS(TO_DAYS(@TMP)+1);
--#
-- source: t/func_time.test:409
select last_day('2005-00-00');
--#
-- source: t/func_time.test:410
select last_day('2005-00-01');
--#
-- source: t/func_time.test:411
select last_day('2005-01-00');
--#
-- source: t/func_time.test:417
select monthname(str_to_date(null, '%m')), monthname(str_to_date(null, '%m')),
       monthname(str_to_date(1, '%m')), monthname(str_to_date(0, '%m'));
--#
-- source: t/func_time.test:424
set time_zone='-6:00';
--#
-- source: t/func_time.test:425
create table t1(a timestamp);
--#
-- source: t/func_time.test:426
insert into t1 values (19691231190001);
--#
-- source: t/func_time.test:434
create table t1(f1 date, f2 time, f3 datetime);
--#
-- source: t/func_time.test:435
insert into t1 values ("2006-01-01", "12:01:01", "2006-01-01 12:01:01");
--#
-- source: t/func_time.test:436
insert into t1 values ("2006-01-02", "12:01:02", "2006-01-02 12:01:02");
--#
-- source: t/func_time.test:437
select f1 from t1 where f1 between CAST("2006-1-1" as date) and CAST(20060101 as date);
--#
-- source: t/func_time.test:438
select f1 from t1 where f1 between cast("2006-1-1" as date) and cast("2006.1.1" as date);
--#
-- source: t/func_time.test:439
select f1 from t1 where date(f1) between cast("2006-1-1" as date) and cast("2006.1.1" as date);
--#
-- source: t/func_time.test:440
select f2 from t1 where f2 between cast("12:1:2" as time) and cast("12:2:2" as time);
--#
-- source: t/func_time.test:441
select f2 from t1 where time(f2) between cast("12:1:2" as time) and cast("12:2:2" as time);
--#
-- source: t/func_time.test:442
select f3 from t1 where f3 between cast("2006-1-1 12:1:1" as datetime) and cast("2006-1-1 12:1:2" as datetime);
--#
-- source: t/func_time.test:443
select f3 from t1 where timestamp(f3) between cast("2006-1-1 12:1:1" as datetime) and cast("2006-1-1 12:1:2" as datetime);
--#
-- source: t/func_time.test:444
select f1 from t1 where cast("2006-1-1" as date) between f1 and f3;
--#
-- source: t/func_time.test:445
select f1 from t1 where cast("2006-1-1" as date) between date(f1) and date(f3);
--#
-- source: t/func_time.test:446
select f1 from t1 where cast("2006-1-1" as date) between f1 and cast('zzz' as date);
--#
-- source: t/func_time.test:447
select f1 from t1 where makedate(2006,1) between date(f1) and date(f3);
--#
-- source: t/func_time.test:448
select f1 from t1 where makedate(2006,2) between date(f1) and date(f3);
--#
-- source: t/func_time.test:455
create table t1 select now() - now(), curtime() - curtime(), 
                       sec_to_time(1) + 0, from_unixtime(1) + 0;
--#
-- source: t/func_time.test:464
SELECT SEC_TO_TIME(3300000);
--#
-- source: t/func_time.test:465
SELECT SEC_TO_TIME(3300000)+0;
--#
-- source: t/func_time.test:466
SELECT SEC_TO_TIME(3600 * 4294967296);
--#
-- source: t/func_time.test:469
SELECT TIME_TO_SEC('916:40:00');
--#
-- source: t/func_time.test:472
SELECT ADDTIME('500:00:00', '416:40:00');
--#
-- source: t/func_time.test:473
SELECT ADDTIME('916:40:00', '416:40:00');
--#
-- source: t/func_time.test:476
SELECT SUBTIME('916:40:00', '416:40:00');
--#
-- source: t/func_time.test:477
SELECT SUBTIME('-916:40:00', '416:40:00');
--#
-- source: t/func_time.test:480
SELECT MAKETIME(916,0,0);
--#
-- source: t/func_time.test:481
SELECT MAKETIME(-916,0,0);
--#
-- source: t/func_time.test:482
SELECT MAKETIME(4294967296, 0, 0);
--#
-- source: t/func_time.test:483
SELECT MAKETIME(-4294967296, 0, 0);
--#
-- source: t/func_time.test:484
SELECT MAKETIME(0, 4294967296, 0);
--#
-- source: t/func_time.test:485
SELECT MAKETIME(0, 0, 4294967296);
--#
-- source: t/func_time.test:486
SELECT MAKETIME(CAST(-1 AS UNSIGNED), 0, 0);
--#
-- source: t/func_time.test:489
SELECT EXTRACT(HOUR FROM '100000:02:03');
--#
-- source: t/func_time.test:493
CREATE TABLE t1(f1 TIME);
--#
-- source: t/func_time.test:494
INSERT IGNORE INTO t1 VALUES('916:00:00 a');
--#
-- source: t/func_time.test:502
SELECT SEC_TO_TIME(CAST(-1 AS UNSIGNED));
--#
-- source: t/func_time.test:510
SET character_set_results = NULL;
--#
-- source: t/func_time.test:511
SHOW VARIABLES LIKE 'character_set_results';
--#
-- source: t/func_time.test:513
CREATE TABLE testBug8868 (field1 DATE, field2 VARCHAR(32) CHARACTER SET BINARY);
--#
-- source: t/func_time.test:514
INSERT INTO testBug8868 VALUES ('2006-09-04', 'abcd');
--#
-- source: t/func_time.test:516
SELECT DATE_FORMAT(field1,'%b-%e %l:%i%p') as fmtddate, field2 FROM testBug8868;
--#
-- source: t/func_time.test:518
DROP TABLE testBug8868;
--#
-- source: t/func_time.test:529
INSERT INTO t1 VALUES (now()), (now());
--#
-- source: t/func_time.test:530
SELECT 1 FROM t1 ORDER BY MAKETIME(1, 1, a);
--#
-- source: t/func_time.test:536
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%H') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%H') As H);
--#
-- source: t/func_time.test:539
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%k') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 DAY)),'%k') As H);
--#
-- source: t/func_time.test:542
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%H') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%H') As H);
--#
-- source: t/func_time.test:546
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%k') As H)
union
(select time_format(timediff(now(), DATE_SUB(now(),INTERVAL 5 HOUR)),'%k') As H);
--#
-- source: t/func_time.test:554
select last_day('0000-00-00');
--#
-- source: t/func_time.test:560
select isnull(week(now() + 0)), isnull(week(now() + 0.2)),
  week(20061108), week(20061108.01), week(20061108085411.000002);
--#
-- source: t/func_time.test:569
select time_format('100:00:00', '%H %k %h %I %l');
--#
-- source: t/func_time.test:575
SET @old_log_bin_trust_function_creators= @@global.log_bin_trust_function_creators;
--#
-- source: t/func_time.test:578
create table t1 (a timestamp default '2005-05-05 01:01:01',
                 b timestamp default '2005-05-05 01:01:01');
--#
-- source: t/func_timestamp.test:13
create table t1 (Zeit time, Tag tinyint not null, Monat tinyint not null,
Jahr smallint not null, index(Tag), index(Monat), index(Jahr) );
--#
-- source: t/func_timestamp.test:15
insert into t1 values ("09:26:00",16,9,1998),("09:26:00",16,9,1998);
--#
-- source: t/func_timestamp.test:16
SELECT CONCAT(Jahr,'-',Monat,'-',Tag,' ',Zeit) AS Date,
   UNIX_TIMESTAMP(CONCAT(Jahr,'-',Monat,'-',Tag,' ',Zeit)) AS Unix
FROM t1;
--#
-- source: t/func_timestamp.test:24
set time_zone= @@global.time_zone;
--#
-- source: t/func_unixtime.test:6
SET time_zone = UTC;
--#
-- source: t/func_unixtime.test:7
SELECT FROM_UNIXTIME(32536771199);
--#
-- source: t/func_unixtime.test:8
SELECT UNIX_TIMESTAMP('3001-01-18 23:59:59');
--#
-- source: t/func_unixtime.test:10
SELECT FROM_UNIXTIME(32536771200);
--#
-- source: t/func_unixtime.test:11
SELECT UNIX_TIMESTAMP('3001-01-19 00:00:00');
--#
-- source: t/func_unixtime.test:14
SET time_zone = "+00:00";
--#
-- source: t/func_unixtime.test:19
SET time_zone = "+01:00";
--#
-- source: t/func_unixtime.test:22
SELECT UNIX_TIMESTAMP('3001-01-19 00:59:59');
--#
-- source: t/func_unixtime.test:25
SELECT UNIX_TIMESTAMP('3001-01-19 01:00:00');
--#
-- source: t/func_unixtime.test:27
SET time_zone = "Japan";
--#
-- source: t/func_unixtime.test:29
SELECT UNIX_TIMESTAMP("3001-01-19 08:59:59");
--#
-- source: t/func_unixtime.test:31
SELECT UNIX_TIMESTAMP("3001-01-19 09:00:00");
--#
-- source: t/func_unixtime.test:33
SET time_zone = "-01:00";
--#
-- source: t/func_unixtime.test:36
SELECT UNIX_TIMESTAMP('3001-01-18 22:59:59');
--#
-- source: t/func_unixtime.test:41
SET TIME_ZONE = "US/Pacific";
--#
-- source: t/func_unixtime.test:43
SELECT UNIX_TIMESTAMP('3001-01-18 15:59:59');
--#
-- source: t/func_unixtime.test:45
SELECT UNIX_TIMESTAMP('3001-01-18 16:00:00');
--#
-- source: t/func_unixtime.test:48
SELECT FROM_UNIXTIME(9223372036854775807);
--#
-- source: t/func_unixtime.test:49
SELECT FROM_UNIXTIME(-9223372036854775808);
--#
-- source: t/func_unixtime.test:50
SELECT FROM_UNIXTIME(9223372036854775808);
--#
-- source: t/func_unixtime.test:52
SELECT FROM_UNIXTIME(99999999999999999999999999999999999999999999999999999999999999999);
--#
-- source: t/func_uuid.test:10
SELECT HEX(uuid_to_bin('{c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7}', TRUE)) AS a,
       HEX(uuid_to_bin('{e60c88ba-083f-4ceb-be59-f67636d718a2}', TRUE)) AS b;
--#
-- source: t/func_uuid.test:12
SELECT HEX(uuid_to_bin('c8eb4b15cb0948bbbbb2e6a0b6b4d5c7', TRUE)) AS a,
       HEX(uuid_to_bin('e60c88ba083f4cebbe59f67636d718a2', TRUE)) AS b;
--#
-- source: t/func_uuid.test:14
SELECT HEX(uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7', TRUE)) AS a,
       HEX(uuid_to_bin('e60c88ba-083f-4ceb-be59-f67636d718a2', TRUE)) AS b;
--#
-- source: t/func_uuid.test:19
SELECT uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5cc7', TRUE) AS a;
--#
-- source: t/func_uuid.test:22
SELECT uuid_to_bin('12345678123456Z81234567812345678', TRUE) AS a;
--#
-- source: t/func_uuid.test:24
SELECT uuid_to_bin('12345678-1234-5678-1234-56781234567Z', TRUE) AS a;
--#
-- source: t/func_uuid.test:26
SELECT uuid_to_bin('e60c88ba-083f-4ceb-be59-f67636d718aa2', TRUE) AS b;
--#
-- source: t/func_uuid.test:29
SELECT uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a04d5cc7', TRUE) AS a;
--#
-- source: t/func_uuid.test:31
SELECT uuid_to_bin('e60c88ba-083f-4ceb-be59-f676318aa2', TRUE) AS b;
--#
-- source: t/func_uuid.test:33
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac798ffcc984ab68')) AS a, bin_to_uuid(unhex('7f9d04ae61b34468ac898ffcc984ab68'),TRUE) AS b;
--#
-- source: t/func_uuid.test:36
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac798ffcc984ab668')) AS a;
--#
-- source: t/func_uuid.test:38
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac898ffcc984ab668'), TRUE) AS b;
--#
-- source: t/func_uuid.test:41
SELECT bin_to_uuid(unhex('7f9d04ae61b34468ac798ffcc98468')) AS a;
--#
-- source: t/func_uuid.test:43
SELECT bin_to_uuid(unhex('7f9d04ab34468ac898ffcc984ab668'), TRUE) AS b;
--#
-- source: t/func_uuid.test:45
SELECT uuid_to_bin('{c8eb4b15-CB09-48bb-bbb2-e6a0b6b4d5c7}') = x'c8eb4b15cb0948bbbbb2e6a0b6b4d5c7';
--#
-- source: t/func_uuid.test:46
SELECT uuid_to_bin('{c8eb4b15-CB09-48bb-bbb2-e6a0b6b4d5c7}', TRUE) = x'48bbcb09c8eb4b15bbb2e6a0b6b4d5c7';
--#
-- source: t/func_uuid.test:47
SELECT bin_to_uuid(x'7f9d04ae61b34468ac798ffcc984ab68') = '7f9d04ae-61b3-4468-ac79-8ffcc984ab68';
--#
-- source: t/func_uuid.test:48
SELECT bin_to_uuid(x'7f9d04ae61b34468ac798ffcc984ab68', TRUE) = '61b34468-04ae-7f9d-ac79-8ffcc984ab68';
--#
-- source: t/func_uuid.test:51
SELECT bin_to_uuid(NULL) AS a, bin_to_uuid(NULL, TRUE) AS b;
--#
-- source: t/func_uuid.test:52
SELECT uuid_to_bin(NULL) AS a, uuid_to_bin(NULL, TRUE) AS b;
--#
-- source: t/func_uuid.test:53
SELECT is_uuid(NULL);
--#
-- source: t/func_uuid.test:56
SELECT is_uuid('{12345678-1234-5678-1234-567812345678}');
--#
-- source: t/func_uuid.test:57
SELECT is_uuid('12345678123456781234567812345678');
--#
-- source: t/func_uuid.test:58
SELECT is_uuid('12345678-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:61
SELECT is_uuid('{2345678-1234-5678-1234-567812345678}');
--#
-- source: t/func_uuid.test:62
SELECT is_uuid('2345678123456781234567812345678');
--#
-- source: t/func_uuid.test:63
SELECT is_uuid('2345678-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:66
SELECT is_uuid('{9912345678-1234-5678-1234-567812345678}');
--#
-- source: t/func_uuid.test:67
SELECT is_uuid('9912345678123456781234567812345678');
--#
-- source: t/func_uuid.test:68
SELECT is_uuid('9912345678-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:71
SELECT is_uuid('{12345678-12345678-1234-567812345678}');
--#
-- source: t/func_uuid.test:72
SELECT is_uuid('1234567812345-6781234567812345678');
--#
-- source: t/func_uuid.test:73
SELECT is_uuid('12345678-12345678-1234-567812345678');
--#
-- source: t/func_uuid.test:76
SELECT is_uuid('{12345678-123456-78-1234-567812345678}');
--#
-- source: t/func_uuid.test:77
SELECT is_uuid('12345678-123456-78-1234-567812345678');
--#
-- source: t/func_uuid.test:80
CREATE TABLE t(a binary(16));
--#
-- source: t/func_uuid.test:81
INSERT into t VALUES(unhex('7f9d04ae61b34468ac798ffcc984ab68')),(unhex('d00653b290b940d193c2194456bd4f3d')),(unhex('e60c88ba083f4cebbe59f67636d718a2')),(unhex('c8eb4b15cb0948bbbbb2e6a0b6b4d5c7'));
--#
-- source: t/func_uuid.test:83
SELECT bin_to_uuid(a), bin_to_uuid(a,TRUE) FROM t;
--#
-- source: t/func_uuid.test:84
SELECT HEX(uuid_to_bin(bin_to_uuid(a))) AS c1,
       uuid_to_bin(bin_to_uuid(a)) = a AS c2,
       HEX(uuid_to_bin(bin_to_uuid(a, TRUE), TRUE)) AS c3,
       uuid_to_bin(bin_to_uuid(a, TRUE), TRUE) = a AS c4
FROM t;
--#
-- source: t/func_uuid.test:89
SELECT bin_to_uuid(uuid_to_bin(bin_to_uuid(a))), bin_to_uuid(uuid_to_bin(bin_to_uuid(a, TRUE), TRUE), TRUE) FROM t;
--#
-- source: t/func_uuid.test:91
SELECT bin_to_uuid(uuid_to_bin('{12345678-1234-5678-1234-567812345678}')), bin_to_uuid(uuid_to_bin('{12345678-1234-5678-1234-567812345678}')) = '12345678-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:92
SELECT bin_to_uuid(uuid_to_bin('12345678123456781234567812345678')),bin_to_uuid(uuid_to_bin('12345678123456781234567812345678')) = '12345678-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:93
SELECT bin_to_uuid(uuid_to_bin('12345678-1234-5678-1234-567812345678')), bin_to_uuid(uuid_to_bin('12345678-1234-5678-1234-567812345678')) = '12345678-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:97
CREATE TABLE at(_bin binary(16),
                _vbn varbinary(16),
                _tbl tinyblob,
                _ttx tinytext,
                _blb blob);
--#
-- source: t/func_uuid.test:103
INSERT into at VALUES(
x'12345678123456781234567812345678',
x'12345678123456781234567812345678',
x'12345678123456781234567812345678',
x'12345678123456781234567812345678',
x'12345678123456781234567812345678');
--#
-- source: t/func_uuid.test:111
SELECT
bin_to_uuid(_bin),
bin_to_uuid(_vbn),
bin_to_uuid(_tbl),
bin_to_uuid(_ttx),
bin_to_uuid(_blb)
FROM at;
--#
-- source: t/func_uuid.test:130
DELETE FROM at;
--#
-- source: t/func_uuid.test:131
INSERT into at(_bin,_blb) VALUES('c8eb4b15cb0948bb','c8eb4b15cb0948bb');
--#
-- source: t/func_uuid.test:132
CREATE TABLE t3 AS SELECT hex('c8eb4b15cb0948bb'),hex(_bin),hex(_blb) FROM at;
--#
-- source: t/func_uuid.test:138
CREATE TABLE t3 AS SELECT
uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7') AS a,
uuid_to_bin('c8eb4b15-cb09-48bb-bbb2-e6a0b6b4d5c7', true) AS b;
--#
-- source: t/func_uuid.test:145
CREATE TABLE t3 AS SELECT unhex(_bin) FROM at;
--#
-- source: t/func_uuid.test:153
SELECT bin_to_uuid(2);
--#
-- source: t/func_uuid.test:155
SELECT uuid_to_bin(2);
--#
-- source: t/func_uuid.test:158
SELECT bin_to_uuid();
--#
-- source: t/func_uuid.test:160
SELECT uuid_to_bin();
--#
-- source: t/func_uuid.test:163
SELECT bin_to_uuid(x'12345678123456781234567812345678', true, false);
--#
-- source: t/func_uuid.test:165
SELECT uuid_to_bin('12345678-1234-5678-1234-567812345678', true, false);
--#
-- source: t/func_uuid.test:168
SELECT bin_to_uuid(x'');
--#
-- source: t/func_uuid.test:170
SELECT bin_to_uuid(x'', true);
--#
-- source: t/func_uuid.test:172
SELECT uuid_to_bin('');
--#
-- source: t/func_uuid.test:174
SELECT uuid_to_bin('', true);
--#
-- source: t/func_uuid.test:176
set @a=uuid();
--#
-- source: t/func_uuid.test:177
SELECT bin_to_uuid(uuid_to_bin(@a)) = @a;
--#
-- source: t/func_uuid.test:180
PREPARE s FROM "SELECT bin_to_uuid(x'7f9d04ae61b34468ac798ffcc984ab68',true)";
--#
-- source: t/func_uuid.test:184
PREPARE s2 FROM "SELECT bin_to_uuid(uuid_to_bin('{12345678-1234-5678-1234-567812345678}', true), true)";
--#
-- source: t/func_uuid.test:190
CREATE TABLE t1(col1 varchar(100), gcol2 binary(16) AS (uuid_to_bin(col1)) virtual, index(gcol2));
--#
-- source: t/func_uuid.test:192
INSERT into t1(col1) VALUES
('{12345678-1234-5678-1234-567812345678}'),
('12345679123456781234567812345678'),
('12345670-1234-5678-1234-567812345678');
--#
-- source: t/func_uuid.test:197
EXPLAIN SELECT col1, HEX(gcol2) FROM t1 where gcol2=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:198
SELECT col1, HEX(gcol2) FROM t1 where gcol2=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:201
EXPLAIN SELECT col1, HEX(gcol2) FROM t1 where uuid_to_bin(col1)=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:202
SELECT col1, HEX(gcol2) FROM t1 where uuid_to_bin(col1)=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:204
CREATE TABLE t2(col1 binary(16), gcol2 varchar(36) AS (bin_to_uuid(col1)) virtual, index(col1), index(gcol2));
--#
-- source: t/func_uuid.test:206
INSERT into t2(col1) VALUES
(x'12345678123456781234567812345678'),
(x'12345679123456781234567812345678'),
(x'12345670123456781234567812345678');
--#
-- source: t/func_uuid.test:211
EXPLAIN SELECT HEX(col1), gcol2 FROM t2 where col1=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:212
SELECT HEX(col1), gcol2 FROM t2 where col1=x'12345679123456781234567812345678';
--#
-- source: t/func_uuid.test:214
EXPLAIN SELECT HEX(col1), gcol2 FROM t2 where gcol2='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:215
SELECT HEX(col1), gcol2 FROM t2 where gcol2='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:216
EXPLAIN SELECT HEX(col1), gcol2 FROM t2 where bin_to_uuid(col1)='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:217
SELECT HEX(col1), gcol2 FROM t2 where bin_to_uuid(col1)='12345679-1234-5678-1234-567812345678';
--#
-- source: t/func_uuid.test:225
CREATE TABLE t as SELECT replace(uuid(), '-', '=') as v from mysql.user;
--#
-- source: t/func_uuid.test:226
SELECT COUNT(DISTINCT v) FROM t;
--#
-- source: t/func_weight_string.test:14
select hex(weight_string(0x010203));
--#
-- source: t/func_weight_string.test:28
select hex(weight_string('a' as char(-1)));
--#
-- source: t/func_weight_string.test:30
select hex(weight_string('a' as char(0)));
--#
-- source: t/func_weight_string.test:42
select hex(weight_string('ab'));
--#
-- source: t/func_weight_string.test:49
select hex(weight_string(cast('aa' as binary(3))));
--#
-- source: t/func_weight_string.test:57
create table t1 charset latin1 select weight_string('test') as w;
--#
-- source: t/func_weight_string.test:63
create table t1 charset latin1 select weight_string(repeat('t',66000)) as w;
--#
-- source: t/func_weight_string.test:73
select weight_string(NULL);
--#
-- source: t/func_weight_string.test:78
select 1 as weight_string, 2 as reverse;
--#
-- source: t/func_weight_string.test:83
select coercibility(weight_string('test'));
--#
-- source: t/func_weight_string.test:84
select coercibility(weight_string('test' collate latin1_swedish_ci));
--#
-- source: t/func_weight_string.test:90
create table t1 (s1 varchar(5)) charset latin1;
--#
-- source: t/func_weight_string.test:91
insert into t1 values ('a'),(null);
--#
-- source: t/func_weight_string.test:92
select hex(weight_string(s1)) from t1 order by s1;
--#
-- source: t/func_weight_string.test:117
SET collation_connection=utf16_unicode_ci;
--#
-- source: t/func_weight_string.test:118
CREATE TABLE t1 (a VARCHAR(10) CHARACTER SET latin2 COLLATE latin2_czech_cs);
--#
-- source: t/func_weight_string.test:119
INSERT INTO t1 VALUES ('abcd');
--#
-- source: t/func_weight_string.test:120
INSERT INTO t1 VALUES ('dcba');
--#
-- source: t/func_weight_string.test:121
CREATE VIEW v1 AS SELECT WEIGHT_STRING(_latin1 'ab') AS b;
--#
-- source: t/func_weight_string.test:125
SHOW CREATE VIEW v5;
--#
-- source: t/func_weight_string.test:126
SHOW CREATE VIEW v6;
--#
-- source: t/func_weight_string.test:128
DROP VIEW v5;
--#
-- source: t/func_weight_string.test:129
DROP VIEW v6;
--#
-- source: t/func_weight_string.test:131
CREATE TABLE t1 (a VARCHAR(10)) charset latin1;
--#
-- source: t/func_weight_string.test:135
CREATE VIEW v2 AS SELECT WEIGHT_STRING(a) AS b FROM t1;
--#
-- source: t/func_weight_string.test:143
SHOW CREATE VIEW v4;
--#
-- source: t/func_weight_string.test:146
SELECT HEX(b) FROM v1;
--#
-- source: t/func_weight_string.test:147
SELECT HEX(WEIGHT_STRING(_latin1 'ab'));
--#
-- source: t/func_weight_string.test:148
SELECT HEX(b) FROM v2;
--#
-- source: t/func_weight_string.test:149
SELECT HEX(b) FROM v3;
--#
-- source: t/func_weight_string.test:150
SELECT HEX(b) FROM v4;
--#
-- source: t/func_weight_string.test:151
SELECT HEX(b) FROM v5;
--#
-- source: t/func_weight_string.test:153
SELECT HEX(b) FROM v6;
--#
-- source: t/func_weight_string.test:157
DROP VIEW v3;
--#
-- source: t/func_weight_string.test:158
DROP VIEW v4;
--#
-- source: t/func_weight_string.test:167
SELECT HEX(WEIGHT_STRING(JSON_UNQUOTE(JSON_SET('{}','$',''))));
--#
-- source: t/func_weight_string.test:173
CREATE TABLE t1 ( ch VARCHAR(1) COLLATE latin2_czech_cs );
--#
-- source: t/func_weight_string.test:174
INSERT INTO t1 VALUES (0x4F);
--#
-- source: t/func_weight_string.test:175
SELECT DISTINCT HEX(WEIGHT_STRING(ch)) FROM t1;
--#
-- source: t/func_weight_string.test:186
DO ltrim(weight_string(1));
--#
-- source: t/func_weight_string.test:188
DO rtrim(weight_string(1));
--#
-- source: t/function_defaults.test:10
set default_storage_engine=innodb;
--#
-- source: t/function_defaults_myisam.test:9
set default_storage_engine=myisam;
--#
-- source: t/functional_index.test:3
CREATE TABLE t1 (int_col INTEGER, string_col VARCHAR(255));
--#
-- source: t/functional_index.test:4
INSERT INTO t1 (int_col, string_col) VALUES (-1, "foo"), (1, "bar");
--#
-- source: t/functional_index.test:6
CREATE INDEX int_func_index ON t1 ((ABS(int_col)));
--#
-- source: t/functional_index.test:7
CREATE INDEX string_func_index ON t1 ((SUBSTRING(string_col, 1, 2)));
--#
-- source: t/functional_index.test:15
SELECT * FROM INFORMATION_SCHEMA.STATISTICS
WHERE INDEX_NAME IN ('int_func_index', 'string_func_index');
--#
-- source: t/functional_index.test:20
SELECT COUNT(*) AS should_be_2 FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = "t1";
--#
-- source: t/functional_index.test:25
SELECT COUNT(*) AS should_be_2 FROM INFORMATION_SCHEMA.INNODB_COLUMNS c
JOIN INFORMATION_SCHEMA.INNODB_TABLES t ON (c.TABLE_ID = t.TABLE_ID)
WHERE t.NAME = "test/t1";
--#
-- source: t/functional_index.test:32
EXPLAIN SELECT * FROM t1 WHERE SUBSTRING(string_col, 1, 2) = "fo";
