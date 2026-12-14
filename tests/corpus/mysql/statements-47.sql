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
-- source: suite/json/t/json_conversions.test:5400
create table t_pol select DISTINCT(_pol) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5401
create table t_mpt select DISTINCT(_mpt) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5402
create table t_mls select DISTINCT(_mls) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5403
create table t_mpy select DISTINCT(_mpy) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5404
create table t_gco select DISTINCT(_gco) FROM at;
--#
-- source: suite/json/t/json_conversions.test:5406
CREATE TABLE jj (col JSON);
--#
-- source: suite/json/t/json_conversions.test:5407
INSERT INTO jj
SELECT CAST(_bit AS JSON) FROM t_bit UNION
SELECT CAST(_tin AS JSON) FROM t_tin UNION
SELECT CAST(_boo AS JSON) FROM t_boo UNION
SELECT CAST(_sms AS JSON) FROM t_sms UNION
SELECT CAST(_smu AS JSON) FROM t_smu UNION
SELECT CAST(_mes AS JSON) FROM t_mes UNION
SELECT CAST(_meu AS JSON) FROM t_meu UNION
SELECT CAST(_ins AS JSON) FROM t_ins UNION
SELECT CAST(_inu AS JSON) FROM t_inu UNION
SELECT CAST(_bis AS JSON) FROM t_bis UNION
SELECT CAST(_biu AS JSON) FROM t_biu UNION
SELECT CAST(_dec AS JSON) FROM t_dec UNION
SELECT CAST(_dou AS JSON) FROM t_dou UNION
SELECT CAST(_dat AS JSON) FROM t_dat UNION
SELECT CAST(_dtt AS JSON) FROM t_dtt UNION
SELECT CAST(_smp AS JSON) FROM t_smp UNION
SELECT CAST(_tim AS JSON) FROM t_tim UNION
SELECT CAST(_yea AS JSON) FROM t_yea UNION
SELECT CAST(_chr AS JSON) FROM t_chr UNION
SELECT CAST(_vch AS JSON) FROM t_vch UNION
SELECT CAST(_bin AS JSON) FROM t_bin UNION
SELECT CAST(_vbn AS JSON) FROM t_vbn UNION
SELECT CAST(_tbl AS JSON) FROM t_tbl UNION
SELECT CAST(_ttx AS JSON) FROM t_ttx UNION
SELECT CAST(_blb AS JSON) FROM t_blb UNION
SELECT CAST(_txt AS JSON) FROM t_txt UNION
SELECT CAST(_mbb AS JSON) FROM t_mbb UNION
SELECT CAST(_mtx AS JSON) FROM t_mtx UNION
SELECT CAST(_lbb AS JSON) FROM t_lbb UNION
SELECT CAST(_ltx AS JSON) FROM t_ltx UNION
SELECT CAST(_enu AS JSON) FROM t_enu UNION
SELECT CAST(_set AS JSON) FROM t_set UNION
SELECT CAST(_geo AS JSON) FROM t_geo UNION
SELECT CAST(_pnt AS JSON) FROM t_pnt UNION
SELECT CAST(_lst AS JSON) FROM t_lst UNION
SELECT CAST(_pol AS JSON) FROM t_pol UNION
SELECT CAST(_mpt AS JSON) FROM t_mpt UNION
SELECT CAST(_mls AS JSON) FROM t_mls UNION
SELECT CAST(_mpy AS JSON) FROM t_mpy UNION
SELECT CAST(_gco AS JSON) FROM t_gco UNION
SELECT CAST(_bit AS JSON) FROM t_bit UNION
SELECT CAST(_tin AS JSON) FROM t_tin UNION
SELECT CAST(_boo AS JSON) FROM t_boo UNION
SELECT CAST(_sms AS JSON) FROM t_sms UNION
SELECT CAST(_smu AS JSON) FROM t_smu UNION
SELECT CAST(_mes AS JSON) FROM t_mes UNION
SELECT CAST(_meu AS JSON) FROM t_meu UNION
SELECT CAST(_ins AS JSON) FROM t_ins UNION
SELECT CAST(_inu AS JSON) FROM t_inu UNION
SELECT CAST(_bis AS JSON) FROM t_bis UNION
SELECT CAST(_biu AS JSON) FROM t_biu UNION
SELECT CAST(_dec AS JSON) FROM t_dec UNION
SELECT CAST(_dou AS JSON) FROM t_dou UNION
SELECT CAST(_dat AS JSON) FROM t_dat UNION
SELECT CAST(_dtt AS JSON) FROM t_dtt UNION
SELECT CAST(_smp AS JSON) FROM t_smp UNION
SELECT CAST(_tim AS JSON) FROM t_tim UNION
SELECT CAST(_yea AS JSON) FROM t_yea UNION
SELECT CAST(_chr AS JSON) FROM t_chr UNION
SELECT CAST(_vch AS JSON) FROM t_vch UNION
SELECT CAST(_bin AS JSON) FROM t_bin UNION
SELECT CAST(_vbn AS JSON) FROM t_vbn UNION
SELECT CAST(_tbl AS JSON) FROM t_tbl UNION
SELECT CAST(_ttx AS JSON) FROM t_ttx UNION
SELECT CAST(_blb AS JSON) FROM t_blb UNION
SELECT CAST(_txt AS JSON) FROM t_txt UNION
SELECT CAST(_mbb AS JSON) FROM t_mbb UNION
SELECT CAST(_mtx AS JSON) FROM t_mtx UNION
SELECT CAST(_lbb AS JSON) FROM t_lbb UNION
SELECT CAST(_ltx AS JSON) FROM t_ltx UNION
SELECT CAST(_enu AS JSON) FROM t_enu UNION
SELECT CAST(_set AS JSON) FROM t_set UNION
SELECT CAST(_geo AS JSON) FROM t_geo UNION
SELECT CAST(_pnt AS JSON) FROM t_pnt UNION
SELECT CAST(_lst AS JSON) FROM t_lst UNION
SELECT CAST(_pol AS JSON) FROM t_pol UNION
SELECT CAST(_mpt AS JSON) FROM t_mpt UNION
SELECT CAST(_mls AS JSON) FROM t_mls UNION
SELECT CAST(_mpy AS JSON) FROM t_mpy UNION
SELECT CAST(_gco AS JSON) FROM t_gco UNION
SELECT _jsn FROM at;
--#
-- source: suite/json/t/json_conversions.test:5494
CREATE FUNCTION GET_JSON_WEIGHT(json_type VARCHAR(100))
RETURNS INT DETERMINISTIC
RETURN CASE json_type
WHEN 'NULL' THEN 1
WHEN 'DECIMAL' THEN 2
WHEN 'DOUBLE' THEN 2
WHEN 'UNSIGNED INTEGER' THEN 2
WHEN 'INTEGER' THEN 2
WHEN 'BLOB' THEN 3
WHEN 'STRING' THEN 3
WHEN 'OBJECT' THEN 4
WHEN 'ARRAY' THEN 5
WHEN 'BOOLEAN' THEN 6
WHEN 'DATE' THEN 7
WHEN 'TIME' THEN 8
WHEN 'DATETIME' THEN 9
WHEN 'TIMESTAMP' THEN 9
WHEN 'OPAQUE' THEN 10
END;
--#
-- source: suite/json/t/json_conversions.test:5532
drop table t_bit;
--#
-- source: suite/json/t/json_conversions.test:5533
drop table t_tin;
--#
-- source: suite/json/t/json_conversions.test:5534
drop table t_boo;
--#
-- source: suite/json/t/json_conversions.test:5535
drop table t_sms;
--#
-- source: suite/json/t/json_conversions.test:5536
drop table t_smu;
--#
-- source: suite/json/t/json_conversions.test:5537
drop table t_mes;
--#
-- source: suite/json/t/json_conversions.test:5538
drop table t_meu;
--#
-- source: suite/json/t/json_conversions.test:5539
drop table t_ins;
--#
-- source: suite/json/t/json_conversions.test:5540
drop table t_inu;
--#
-- source: suite/json/t/json_conversions.test:5541
drop table t_bis;
--#
-- source: suite/json/t/json_conversions.test:5542
drop table t_biu;
--#
-- source: suite/json/t/json_conversions.test:5543
drop table t_dec;
--#
-- source: suite/json/t/json_conversions.test:5544
drop table t_flo;
--#
-- source: suite/json/t/json_conversions.test:5545
drop table t_dou;
--#
-- source: suite/json/t/json_conversions.test:5546
drop table t_dat;
--#
-- source: suite/json/t/json_conversions.test:5547
drop table t_dtt;
--#
-- source: suite/json/t/json_conversions.test:5548
drop table t_smp;
--#
-- source: suite/json/t/json_conversions.test:5549
drop table t_tim;
--#
-- source: suite/json/t/json_conversions.test:5550
drop table t_yea;
--#
-- source: suite/json/t/json_conversions.test:5551
drop table t_chr;
--#
-- source: suite/json/t/json_conversions.test:5552
drop table t_vch;
--#
-- source: suite/json/t/json_conversions.test:5553
drop table t_bin;
--#
-- source: suite/json/t/json_conversions.test:5554
drop table t_vbn;
--#
-- source: suite/json/t/json_conversions.test:5555
drop table t_tbl;
--#
-- source: suite/json/t/json_conversions.test:5556
drop table t_ttx;
--#
-- source: suite/json/t/json_conversions.test:5557
drop table t_blb;
--#
-- source: suite/json/t/json_conversions.test:5558
drop table t_txt;
--#
-- source: suite/json/t/json_conversions.test:5559
drop table t_mbb;
--#
-- source: suite/json/t/json_conversions.test:5560
drop table t_mtx;
--#
-- source: suite/json/t/json_conversions.test:5561
drop table t_lbb;
--#
-- source: suite/json/t/json_conversions.test:5562
drop table t_ltx;
--#
-- source: suite/json/t/json_conversions.test:5563
drop table t_enu;
--#
-- source: suite/json/t/json_conversions.test:5564
drop table t_set;
--#
-- source: suite/json/t/json_conversions.test:5565
drop table t_geo;
--#
-- source: suite/json/t/json_conversions.test:5566
drop table t_pnt;
--#
-- source: suite/json/t/json_conversions.test:5567
drop table t_lst;
--#
-- source: suite/json/t/json_conversions.test:5568
drop table t_pol;
--#
-- source: suite/json/t/json_conversions.test:5569
drop table t_mpt;
--#
-- source: suite/json/t/json_conversions.test:5570
drop table t_mls;
--#
-- source: suite/json/t/json_conversions.test:5571
drop table t_mpy;
--#
-- source: suite/json/t/json_conversions.test:5572
drop table t_gco;
--#
-- source: suite/json/t/json_conversions.test:5573
drop table jj;
--#
-- source: suite/json/t/json_conversions.test:5575
drop table at;
--#
-- source: suite/json/t/json_conversions.test:5577
drop function get_json_weight;
--#
-- source: suite/json/t/json_conversions.test:5585
CREATE TABLE t (
  `a` DOUBLE,
  `b` DATETIME
) engine=innodb;
--#
-- source: suite/json/t/json_conversions.test:5614
SELECT MONTHNAME(CAST('"5480-11-13"' AS JSON));
--#
-- source: suite/json/t/json_conversions.test:5616
SELECT MONTHNAME(CAST('"5480-11-13 14:08:10.287786"' AS JSON));
--#
-- source: suite/json/t/json_conversions.test:5618
SELECT MONTHNAME(CAST('"14:08:10.287786"' AS JSON));
--#
-- source: suite/json/t/json_conversions.test:5624
CREATE TABLE t (d DATE, dt DATETIME);
--#
-- source: suite/json/t/json_conversions.test:5626
INSERT IGNORE INTO t VALUES('0000-00-00', '0000-00-00 00:00:00');
--#
-- source: suite/json/t/json_conversions.test:5628
SELECT DATEDIFF(
         JSON_REPLACE('{"a":[3],"a":"\'{a:[0,0],a:3}\'","a":false,"c":[0,4]}',
                      '$', d),
         CURRENT_DATE) AS col
FROM t;
--#
-- source: suite/json/t/json_conversions.test:5634
SELECT DATEDIFF(
         JSON_REPLACE('{"a":[3],"a":"\'{a:[0,0],a:3}\'","a":false,"c":[0,4]}',
                      '$', dt),
         CURRENT_TIMESTAMP) AS col
FROM t;
--#
-- source: suite/json/t/json_group_concat_innodb.test:11
create table t(j json, c varchar(20)) charset utf8mb4;
--#
-- source: suite/json/t/json_group_concat_innodb.test:13
insert into t values (cast('[1,2,3]' as json), '[a,b,c]');
--#
-- source: suite/json/t/json_group_concat_innodb.test:14
insert into t values (cast(7 as json), '7'),  (cast(2 as json), '2');
--#
-- source: suite/json/t/json_group_concat_innodb.test:17
select group_concat(j), group_concat(distinct j), group_concat(c) from t;
--#
-- source: suite/json/t/json_group_concat_innodb.test:18
select group_concat(j order by j), group_concat(distinct j order by j), group_concat(c order by c) from t;
--#
-- source: suite/json/t/json_group_concat_innodb.test:19
insert into t values (NULL, NULL);
--#
-- source: suite/json/t/json_group_concat_innodb.test:27
SELECT GROUP_CONCAT(j ORDER BY j) AS c1,
       GROUP_CONCAT(DISTINCT j ORDER BY j) AS c2,
       GROUP_CONCAT(c ORDER BY c) AS c3
FROM t;
--#
-- source: suite/json/t/json_innodb.test:9
CREATE TABLE D_21104470 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey json NOT NULL,
  col_int_key int(11) NOT NULL,
  col_date_key date NOT NULL,
  col_date_nokey json NOT NULL,
  col_time_key time NOT NULL,
  col_time_nokey json NOT NULL,
  col_datetime_key datetime NOT NULL,
  col_datetime_nokey json NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey json NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key_2 (col_int_key,col_date_key,col_time_key,col_datetime_key,col_varchar_key)
) AUTO_INCREMENT=11 DEFAULT CHARSET=latin1;
--#
-- source: suite/json/t/json_innodb.test:29
INSERT INTO D_21104470
VALUES
(1,'{"int1": "6"}',3,
  '2007-06-18','{"date": "2007-06-18"}',
  '00:00:00','{"time": null}',
  '2002-08-20 22:48:00','{"datetime": "2002-08-20 22:48:00.035785"}',
  'd','{"varc": "d"}'),
(2,'{"int1": "2"}',8,
  '2002-10-13','{"date": "2002-10-13"}',
  '00:00:00','{"time": "00:00:00"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  's','{"varc": "s"}'),
(3,'{"int1": "4"}',1,
  '1900-01-01','{"date": "1900-01-01"}',
  '15:57:25','{"time": "15:57:25.019666"}',
  '2005-08-15 00:00:00','{"datetime": "2005-08-15 00:00:00"}',
  'r','{"varc": "r"}'),
(4,'{"int1": "8"}',8,
  '1900-02-03','{"date": null}',
  '07:05:51','{"time": "07:05:51.006712"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  'm','{"varc": "m"}'),
(5,'{"int1": "4"}',8,
  '2006-03-09','{"date": "2006-03-09"}',
  '19:22:21','{"time": "19:22:21.057406"}',
  '2008-05-16 08:09:06','{"datetime": "2008-05-16 08:09:06.002924"}',
  'b','{"varc": "b"}'),
(6,'{"int1": "4"}',5,
  '2001-06-05','{"date": "2001-06-05"}',
  '03:53:16','{"time": "03:53:16.001370"}',
  '2001-01-20 12:47:23','{"datetime": "2001-01-20 12:47:23.022022"}',
  'x','{"varc": "x"}'),
(7,'{"int1": "7"}',7,
  '2006-05-28','{"date": "2006-05-28"}',
  '09:16:38','{"time": "09:16:38.034570"}',
  '2008-07-02 00:00:00','{"datetime": "2008-07-02 00:00:00"}',
  'g','{"varc": "g"}'),
(8,'{"int1": "4"}',5,
  '2001-04-19','{"date": "2001-04-19"}',
  '15:37:26','{"time": "15:37:26.028315"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  'p','{"varc": "p"}'),
(9,'{"int1": "1"}',1,
  '1900-01-01','{"date": "1900-01-01"}',
  '00:00:00','{"time": "00:00:00"}',
  '2002-12-08 11:34:58','{"datetime": "2002-12-08 11:34:58.001571"}',
  'q','{"varc": "q"}'),
(10,'{"int1": "9"}',6,
  '2004-08-20','{"date": "2004-08-20"}',
  '05:03:03','{"time": "05:03:03.047452"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  'w','{"varc": "w"}');
--#
-- source: suite/json/t/json_innodb.test:82
CREATE TABLE DD_21104470 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int_nokey json NOT NULL,
  col_int_key int(11) NOT NULL,
  col_date_key date NOT NULL,
  col_date_nokey json NOT NULL,
  col_time_key time NOT NULL,
  col_time_nokey json NOT NULL,
  col_datetime_key datetime NOT NULL,
  col_datetime_nokey json NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar_nokey json NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_date_key (col_date_key),
  KEY col_time_key (col_time_key),
  KEY col_datetime_key (col_datetime_key),
  KEY col_varchar_key (col_varchar_key),
  KEY col_int_key_2 (col_int_key,col_date_key,col_time_key,col_datetime_key,col_varchar_key)
) AUTO_INCREMENT=20 DEFAULT CHARSET=latin1;
--#
-- source: suite/json/t/json_innodb.test:102
INSERT INTO DD_21104470
VALUES
(10,'{"int1": "6"}',3,
  '2002-12-16','{"date": "2002-12-16"}',
  '17:54:20','{"time": "17:54:20.050299"}',
  '2007-04-06 06:20:37','{"datetime": "2007-04-06 06:20:37.035492"}',
  'i','{"varc": "i"}'),
(11,'{"int1": "1"}',1,
  '2005-08-08','{"date": "2005-08-08"}',
  '08:53:47','{"time": "08:53:47.064602"}',
  '2008-03-07 00:00:00','{"datetime": "2008-03-07 00:00:00"}',
  'x','{"varc": "x"}'),
(12,'{"int1": "5"}',2,
  '2004-11-16','{"date": "2004-11-16"}',
  '01:40:28','{"time": "01:40:28.015719"}',
  '2002-01-25 10:15:08','{"datetime": "2002-01-25 10:15:08.014682"}',
  'l','{"varc": "l"}'),
(13,'{"int1": "6"}',7,
  '1900-02-04','{"date": null}',
  '16:37:21','{"time": "16:37:21.055310"}',
  '2001-02-26 23:35:13','{"datetime": "2001-02-26 23:35:13.014897"}',
  'q','{"varc": "q"}'),
(14,'{"int1": "2"}',6,
  '2006-05-14','{"date": "2006-05-14"}',
  '01:00:33','{"time": "01:00:33.038177"}',
  '2001-06-23 13:47:43','{"datetime": "2001-06-23 13:47:43.001775"}',
  'n','{"varc": "n"}'),
(15,'{"int1": "4"}',1,
  '2005-01-19','{"date": "2005-01-19"}',
  '03:06:43','{"time": "03:06:43.059217"}',
  '2007-01-17 05:06:55','{"datetime": "2007-01-17 05:06:55.064405"}',
  'r','{"varc": "r"}'),
(16,'{"int1": "231"}',156,
  '1900-01-01','{"date": "1900-01-01"}',
  '00:00:00','{"time": null}',
  '2001-10-23 00:00:00','{"datetime": "2001-10-23 00:00:00"}',
  'c','{"varc": "c"}'),
(17,'{"int1": "4"}',8,
  '2004-06-25','{"date": "2004-06-25"}',
  '16:13:44','{"time": "16:13:44.008978"}',
  '2003-11-24 04:13:27','{"datetime": "2003-11-24 04:13:27.046820"}',
  'h','{"varc": "h"}'),
(18,'{"int1": "3"}',7,
  '2009-12-22','{"date": "2009-12-22"}',
  '14:09:13','{"time": "14:09:13.028533"}',
  '2007-09-19 14:33:09','{"datetime": "2007-09-19 14:33:09.017132"}',
  'k','{"varc": "k"}'),
(19,'{"int1": "3"}',2,
  '2004-06-25','{"date": "2004-06-25"}',
  '10:09:51','{"time": "10:09:51.017335"}',
  '1900-01-01 00:00:00','{"datetime": "1900-01-01 00:00:00"}',
  't','{"varc": "t"}');
--#
-- source: suite/json/t/json_innodb.test:175
DROP TABLE D_21104470;
--#
-- source: suite/json/t/json_innodb.test:176
DROP TABLE DD_21104470;
--#
-- source: suite/json/t/json_innodb.test:177
DROP TABLE insert_select_21104470;
--#
-- source: suite/json/t/json_innodb.test:188
SELECT 1 FROM t GROUP BY ST_ASGEOJSON(POINT(1, 1)) WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:190
SELECT JSON_EXTRACT('{"a":1}', '$.a') AS je, COUNT(DISTINCT a)
FROM t GROUP BY je WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:192
SELECT JSON_EXTRACT(NULL, '$.a') AS je, COUNT(DISTINCT a)
FROM t GROUP BY je WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:194
SELECT JSON_EXTRACT('{"a":1}', '$.a') AS je, a, COUNT(DISTINCT a)
FROM t GROUP BY je, a WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:196
SELECT JSON_EXTRACT('{"a":1}', '$.a') AS je, a, COUNT(DISTINCT a)
FROM t GROUP BY a, je WITH ROLLUP;
--#
-- source: suite/json/t/json_innodb.test:206
CREATE TABLE D (
col_varchar_10_latin1 varchar(10) CHARACTER SET latin1,
col_varchar_255_latin1_key varchar(255) CHARACTER SET latin1,
col_int_key int,
pk integer auto_increment,
col_varchar_255_utf8_key varchar(255) CHARACTER SET utf8mb3,
col_int int,
col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3,
col_varchar_255_latin1 varchar(255) CHARACTER SET latin1,
col_varchar_255_utf8 varchar(255) CHARACTER SET utf8mb3,
col_varchar_10_latin1_key varchar(10) CHARACTER SET latin1,
col_varchar_10_utf8_key varchar(10) CHARACTER SET utf8mb3,
 
key (col_varchar_255_latin1_key),
key (col_int_key),
primary key (pk),
key (col_varchar_255_utf8_key),
key (col_varchar_10_latin1_key),
key (col_varchar_10_utf8_key)
);
--#
-- source: suite/json/t/json_innodb.test:227
INSERT INTO D VALUES 
('have', 'say', NULL, NULL, 'who', NULL, 'JBIYP', 'he''s', 'VWJOC', 'your', 'VDMAE') ,  
('YQAHN', 'GIKYQ', 3, NULL, 'no', 1933049856,'got', 'icz', 'RMHUR', 'MPCRS', 'so') ,
('had', 'PASVH', 2144141312, NULL, 'look', 808058880, 'czstj', 'z', 'MRRVF', 'UHWEV', 'that') ,  
('BSXXI', 'DLIRG', NULL, NULL, 'zstjzfsu', 1562116096, 'is', 'WKDGV', 'stj', 'tjzf', 'with') ,  
('JFSGY', 'c', 98828288, NULL, 'n', 269418496, 'LDJWY', 'jzfsu', 'QPXVX', 'zfsunwdg', 'we');
--#
-- source: suite/json/t/json_innodb.test:234
ALTER TABLE D MODIFY COLUMN col_int JSON;
--#
-- source: suite/json/t/json_innodb.test:240
SELECT SUM(col_int), col_int FROM D AS table1 WHERE table1.pk = table1.pk;
--#
-- source: suite/json/t/json_innodb.test:242
CREATE OR REPLACE VIEW view1 AS SELECT SUM(col_int), col_int FROM D AS table1
WHERE table1.pk = table1.pk;
--#
-- source: suite/json/t/json_innodb.test:244
SELECT * FROM view1;
--#
-- source: suite/json/t/json_innodb.test:259
INSERT INTO t VALUES(1),(2);
--#
-- source: suite/json/t/json_innodb.test:261
WITH
  cte1 AS (SELECT STD(a) AS a1 FROM t ),
  cte2 AS (SELECT (JSON_INSERT('$.KEY3', NULL, NULL)) AS a2 FROM t)
  SELECT cte1.a1 FROM cte1,cte2 WHERE cte1.a1 LIKE cte2.a2;
--#
-- source: suite/json/t/json_innodb.test:271
SELECT JSON_ARRAY(_utf8mb4'abc') = JSON_ARRAY(_binary'abc');
--#
-- source: suite/json/t/json_innodb.test:272
CREATE TABLE t(j JSON);
--#
-- source: suite/json/t/json_innodb.test:273
INSERT INTO t VALUES (JSON_ARRAY('aaa'));
--#
-- source: suite/json/t/json_innodb.test:275
UPDATE t SET j = JSON_REPLACE(j, '$[0]', REPEAT(CHAR(97), 3));
--#
-- source: suite/json/t/json_innodb.test:276
SELECT j, JSON_TYPE(j->'$[0]') FROM t;
--#
-- source: suite/json/t/json_innodb.test:285
CREATE TABLE t0(a int, b GEOMETRY NOT NULL DEFAULT '');
--#
-- source: suite/json/t/json_innodb.test:287
CREATE TABLE t0(a int, b BLOB NOT NULL DEFAULT '');
--#
-- source: suite/json/t/json_innodb.test:289
CREATE TABLE t0(a int, b BLOB NOT NULL DEFAULT "a");
--#
-- source: suite/json/t/json_innodb.test:291
CREATE TABLE t0(a int, b JSON NOT NULL DEFAULT '');
--#
-- source: suite/json/t/json_innodb.test:293
CREATE TABLE t1(a int, b JSON NOT NULL DEFAULT 'null');
--#
-- source: suite/json/t/json_innodb.test:295
CREATE TABLE t1(b1 BLOB, b2 BLOB DEFAULT NULL,
                g1 GEOMETRY, g2 GEOMETRY DEFAULT NULL,
                j1 JSON, j2 JSON DEFAULT NULL);
--#
-- source: suite/json/t/json_innodb.test:301
SET @save_mode = @@sql_mode;
--#
-- source: suite/json/t/json_innodb.test:302
SET SESSION sql_mode = 'NO_ENGINE_SUBSTITUTION';
--#
-- source: suite/json/t/json_innodb.test:307
INSERT INTO t0(a) VALUES (1),(2);
--#
-- source: suite/json/t/json_innodb.test:309
SELECT * from t0;
--#
-- source: suite/json/t/json_innodb.test:318
SET SESSION sql_mode = @save_mode;
--#
-- source: suite/json/t/json_no_table.test:10
SELECT CAST(0.0e0 AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:11
SELECT CAST(CAST(0 AS DECIMAL) AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:12
SELECT CAST(0.0e0 AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:13
SELECT CAST(CAST(0 AS DECIMAL) AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:14
SELECT CAST(CAST(0 AS SIGNED) AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:15
SELECT CAST(CAST(0 AS SIGNED) AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:16
SELECT CAST(CAST(0 AS UNSIGNED) AS JSON) = -0.0e0;
--#
-- source: suite/json/t/json_no_table.test:17
SELECT CAST(CAST(0 AS UNSIGNED) AS JSON) = CAST(-0.0e0 AS DECIMAL);
--#
-- source: suite/json/t/json_no_table.test:22
select cast('"abc"' as json);
--#
-- source: suite/json/t/json_no_table.test:24
select cast('abc' as json);
--#
-- source: suite/json/t/json_no_table.test:28
select JSON_VALID('123');
--#
-- source: suite/json/t/json_no_table.test:29
select JSON_VALID('-123');
--#
-- source: suite/json/t/json_no_table.test:30
select JSON_VALID('5000000000');
--#
-- source: suite/json/t/json_no_table.test:31
select JSON_VALID('-5000000000');
--#
-- source: suite/json/t/json_no_table.test:32
select JSON_VALID('1.23');
--#
-- source: suite/json/t/json_no_table.test:33
select JSON_VALID('"123"');
--#
-- source: suite/json/t/json_no_table.test:34
select JSON_VALID('true');
--#
-- source: suite/json/t/json_no_table.test:35
select JSON_VALID('false');
--#
-- source: suite/json/t/json_no_table.test:36
select JSON_VALID('null');
--#
-- source: suite/json/t/json_no_table.test:37
select JSON_VALID('{"address": "Trondheim"}');
--#
-- source: suite/json/t/json_no_table.test:41
select JSON_VALID('12 3');
--#
-- source: suite/json/t/json_no_table.test:53
select JSON_VALID(cast('[123]' as JSON ));
--#
-- source: suite/json/t/json_no_table.test:57
select JSON_VALID(cast(NULL as JSON ));
--#
-- source: suite/json/t/json_no_table.test:61
select JSON_VALID( NULL );
--#
-- source: suite/json/t/json_no_table.test:65
select JSON_VALID( UPPER('"abc"') );
--#
-- source: suite/json/t/json_no_table.test:77
select JSON_VALID( CAST('2015-01-15' AS DATE) );
--#
-- source: suite/json/t/json_no_table.test:83
select JSON_VALID( CAST(CURDATE() as JSON) );
--#
-- source: suite/json/t/json_no_table.test:87
select JSON_VALID( UPPER(NULL) );
--#
-- source: suite/json/t/json_no_table.test:88
select JSON_VALID( UPPER(CAST(NULL as CHAR)) );
--#
-- source: suite/json/t/json_no_table.test:92
SELECT JSON_VALID( '{ "firstName" : "Fred", "lastName" : "Flintstone" }' );
--#
-- source: suite/json/t/json_no_table.test:95
SELECT JSON_VALID( '3' );
--#
-- source: suite/json/t/json_no_table.test:98
SELECT JSON_VALID( null );
--#
-- source: suite/json/t/json_no_table.test:106
select json_contains_path();
--#
-- source: suite/json/t/json_no_table.test:108
select json_contains_path('{ "a": true }' );
--#
-- source: suite/json/t/json_no_table.test:110
select json_contains_path('{ "a": true }', 'all' );
--#
-- source: suite/json/t/json_no_table.test:112
select json_contains_path('{ "a": tru }', 'all', '$' );
--#
-- source: suite/json/t/json_no_table.test:114
select json_contains_path('{ "a": true }', 'all', '$[' );
--#
-- source: suite/json/t/json_no_table.test:116
select json_contains_path('{ "a": true }', 'all', '$a.***[3]' );
--#
-- source: suite/json/t/json_no_table.test:118
select json_contains_path('{ "a": true }', 'foo', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:120
select json_contains_path('{}', 'all', cast('$' as binary));
--#
-- source: suite/json/t/json_no_table.test:122
select json_contains_path(null, 'all', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:123
select json_contains_path('{ "a": true }', null, '$.a' );
--#
-- source: suite/json/t/json_no_table.test:124
select json_contains_path('{ "a": true }', 'all', null );
--#
-- source: suite/json/t/json_no_table.test:127
select json_contains_path('{ "a": true }', 'all', '$' );
--#
-- source: suite/json/t/json_no_table.test:130
select json_contains_path('{ "a": true }', 'all', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:131
select json_contains_path('{ "a": true }', 'one', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:134
select json_contains_path('{ "a": true }', 'all', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:135
select json_contains_path('{ "a": true }', 'one', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:138
select json_contains_path('{ "a": true }', 'all', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:139
select json_contains_path('{ "a": true }', 'all', '$.b', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:140
select json_contains_path('{ "a": true }', 'ALL', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:141
select json_contains_path('{ "a": true }', 'aLl', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:144
select json_contains_path('{ "a": true }', 'one', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:145
select json_contains_path('{ "a": true }', 'one', '$.b', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:146
select json_contains_path('{ "a": true }', 'ONE', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:147
select json_contains_path('{ "a": true }', 'oNe', '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:150
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**[4]' );
--#
-- source: suite/json/t/json_no_table.test:151
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**[4]', '$**[5]' );
--#
-- source: suite/json/t/json_no_table.test:152
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**.c[2]' );
--#
-- source: suite/json/t/json_no_table.test:153
select json_contains_path('{ "a": true, "b": [ 1, 2, { "c": [ 4, 5, { "d": [ 6, 7, 8, 9, 10 ]} ] } ] }', 'all', '$**.c[3]' );
--#
-- source: suite/json/t/json_no_table.test:154
select json_contains_path('{"a":1, "b":2}', 'one', '$.*');
--#
-- source: suite/json/t/json_no_table.test:155
select json_contains_path('[1,2,3]', 'one', '$.*');
--#
-- source: suite/json/t/json_no_table.test:156
select json_contains_path('{}', 'one', '$[*]');
--#
-- source: suite/json/t/json_no_table.test:159
SELECT JSON_CONTAINS_PATH('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]',
                          'one', '$**.a.*');
--#
-- source: suite/json/t/json_no_table.test:161
SELECT JSON_CONTAINS_PATH('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]',
                          'all', '$**.a.*');
--#
-- source: suite/json/t/json_no_table.test:163
SELECT JSON_CONTAINS_PATH('[1,2,3]', 'one', '$**[*]');
--#
-- source: suite/json/t/json_no_table.test:164
SELECT JSON_CONTAINS_PATH('[1,2,3]', 'all', '$**[*]');
--#
-- source: suite/json/t/json_no_table.test:167
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'all', '$**[1]', '$.b[0]', '$.c' );
--#
-- source: suite/json/t/json_no_table.test:168
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'all', '$.c', '$**[1]', '$.b[0]' );
--#
-- source: suite/json/t/json_no_table.test:169
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'all', '$.b[0]', '$.c', '$**[1]' );
--#
-- source: suite/json/t/json_no_table.test:170
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'one', '$**[1]', '$.b[0]', '$.c' );
--#
-- source: suite/json/t/json_no_table.test:171
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'one', '$.c', '$**[1]', '$.b[0]' );
--#
-- source: suite/json/t/json_no_table.test:172
select json_contains_path('{ "a": true, "b": [ 1, 2 ] }', 'one', '$.b[0]', '$.c', '$**[1]' );
--#
-- source: suite/json/t/json_no_table.test:176
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'all',
  '$.a.c',
  '$.b[1]'
);
--#
-- source: suite/json/t/json_no_table.test:185
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'one',
  '$.a.c',
  '$.b[1]'
);
--#
-- source: suite/json/t/json_no_table.test:194
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'all',
  '$.c'
);
--#
-- source: suite/json/t/json_no_table.test:202
SELECT JSON_CONTAINS_PATH
(
  '{ "a" : 123, "b" : [ 123, { "c" : { "d" : true } } ] }',
  'all',
  '$.b[1].c.d'
);
--#
-- source: suite/json/t/json_no_table.test:209
select json_length( null );
--#
-- source: suite/json/t/json_no_table.test:210
select json_length( '1' );
--#
-- source: suite/json/t/json_no_table.test:214
select json_length( 'abc' );
--#
-- source: suite/json/t/json_no_table.test:215
select json_length( '"abc"' );
--#
-- source: suite/json/t/json_no_table.test:216
select json_length( 'true' );
--#
-- source: suite/json/t/json_no_table.test:217
select json_length( 'false' );
--#
-- source: suite/json/t/json_no_table.test:218
select json_length( 'null' );
--#
-- source: suite/json/t/json_no_table.test:220
select json_length( '{}' );
--#
-- source: suite/json/t/json_no_table.test:221
select json_length( '{ "a" : 100, "b" : 200 }' );
--#
-- source: suite/json/t/json_no_table.test:222
select json_length( '{ "a" : 100, "b" : [ 300, 400, 500 ] }' );
--#
-- source: suite/json/t/json_no_table.test:223
select json_length( '[]' );
--#
-- source: suite/json/t/json_no_table.test:224
select json_length( '[ null, "foo", true, 1.1 ]' );
--#
-- source: suite/json/t/json_no_table.test:225
select json_length( '[ null, "foo", true, { "a" : "b", "c" : "d" } ]' );
--#
-- source: suite/json/t/json_no_table.test:226
select json_length( '"foo"' );
--#
-- source: suite/json/t/json_no_table.test:227
select json_length( '1.2' );
--#
-- source: suite/json/t/json_no_table.test:234
select json_length( 'true', 'c$' );
--#
-- source: suite/json/t/json_no_table.test:238
select json_length( '{ "foo" : [ true, false ] }', '$.foo[bar]' );
--#
-- source: suite/json/t/json_no_table.test:243
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:245
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:247
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:249
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[2][0]' );
--#
-- source: suite/json/t/json_no_table.test:250
select json_length( '[ 1, [ 2, 3, 4 ], {"a": 1} ]', '$[2][0]' );
--#
-- source: suite/json/t/json_no_table.test:253
select json_length('{"a":1,"b":2}', '$.*');
--#
-- source: suite/json/t/json_no_table.test:254
select json_length('{"foo":[{"bar":1},{"bar":2}]}', '$.foo**.bar');
--#
-- source: suite/json/t/json_no_table.test:257
select json_length( '[ 1, [ 2, 3, 4 ], 5 ]', '$[2][1]' );
--#
-- source: suite/json/t/json_no_table.test:259
select json_length( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:263
SELECT JSON_LENGTH
(
  '{}'
);
--#
-- source: suite/json/t/json_no_table.test:269
SELECT JSON_LENGTH
(
  '3'
);
--#
-- source: suite/json/t/json_no_table.test:275
SELECT JSON_LENGTH
(
  '{ "a" : 123, "b" : [ 123, 456, 789 ] }'
);
--#
-- source: suite/json/t/json_no_table.test:281
SELECT JSON_LENGTH
(
  '{ "a" : 123, "b" : [ 123, 456, 789 ] }',
  '$.b'
);
--#
-- source: suite/json/t/json_no_table.test:288
SELECT JSON_LENGTH
(
  '{ "a" : 123, "b" : [ 123, 456, 789 ] }',
  '$.c'
);
--#
-- source: suite/json/t/json_no_table.test:297
select json_depth(null);
--#
-- source: suite/json/t/json_no_table.test:298
select json_depth(cast(null as json));
--#
-- source: suite/json/t/json_no_table.test:300
select json_depth(cast('[]' as json)),
       json_depth(cast('{}' as json)),
       json_depth(cast('null' as json)),
       json_depth(json_quote('foo'));
--#
-- source: suite/json/t/json_no_table.test:304
select json_depth(cast('[[2], 3, [[[4]]]]' as json));
--#
-- source: suite/json/t/json_no_table.test:305
select json_depth(cast('{"a": {"a1": [3]}, "b": {"b1": {"c": {"d": [5]}}}}' as json));
--#
-- source: suite/json/t/json_no_table.test:309
SELECT JSON_DEPTH
(
  '{}'
);
--#
-- source: suite/json/t/json_no_table.test:315
SELECT JSON_DEPTH
(
  '[]'
);
--#
-- source: suite/json/t/json_no_table.test:321
SELECT JSON_DEPTH( '"abc"' );
--#
-- source: suite/json/t/json_no_table.test:324
SELECT JSON_DEPTH( CAST( '"abc"' AS JSON ) );
--#
-- source: suite/json/t/json_no_table.test:327
SELECT JSON_DEPTH( 1 );
--#
-- source: suite/json/t/json_no_table.test:330
SELECT JSON_DEPTH( 'abc' );
--#
-- source: suite/json/t/json_no_table.test:333
SELECT JSON_DEPTH( CAST( 1 AS JSON ) );
--#
-- source: suite/json/t/json_no_table.test:336
SELECT JSON_DEPTH
(
  '{ "a" : true, "b" : false, "c" : null }'
);
--#
-- source: suite/json/t/json_no_table.test:342
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , false, "c" , null ]'
);
--#
-- source: suite/json/t/json_no_table.test:348
SELECT JSON_DEPTH
(
  '{ "a" : true, "b" : {}, "c" : null }'
);
--#
-- source: suite/json/t/json_no_table.test:354
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , {}, "c" , null ]'
);
--#
-- source: suite/json/t/json_no_table.test:360
SELECT JSON_DEPTH
(
  '{ "a" : true, "b" : { "e" : false }, "c" : null }'
);
--#
-- source: suite/json/t/json_no_table.test:366
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , { "e" : false }, "c" , null ]'
);
--#
-- source: suite/json/t/json_no_table.test:372
SELECT JSON_DEPTH
(
  '[ "a", true, "b" , { "e" : false }, "c" , null'
);
--#
-- source: suite/json/t/json_no_table.test:382
select json_remove( null, '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:383
select json_remove( null, '$[1]' ) is null;
--#
-- source: suite/json/t/json_no_table.test:384
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', null );
--#
-- source: suite/json/t/json_no_table.test:385
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', null ) is null;
--#
-- source: suite/json/t/json_no_table.test:386
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]', null );
--#
-- source: suite/json/t/json_no_table.test:387
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]', null ) is null;
--#
-- source: suite/json/t/json_no_table.test:394
select json_remove();
--#
-- source: suite/json/t/json_no_table.test:398
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]' );
--#
-- source: suite/json/t/json_no_table.test:402
select json_remove( '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:408
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ', '$[1]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:412
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:416
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]', '$[2' );
--#
-- source: suite/json/t/json_no_table.test:420
select json_remove( '[ 1, 2, 3 ]', '$' );
--#
-- source: suite/json/t/json_no_table.test:424
select json_remove( '[ 1, 2, 3 ]', '$', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:428
select json_remove( '[ 1, 2, 3 ]', '$[1]', '$' );
--#
-- source: suite/json/t/json_no_table.test:432
select json_remove( '[ 1, 2, 3 ]', '$[*]' );
--#
-- source: suite/json/t/json_no_table.test:434
select json_remove( '[ 1, 2, 3 ]', '$**[2]' );
--#
-- source: suite/json/t/json_no_table.test:436
select json_remove( '[ 1, 2, 3 ]', '$[2]', '$[*]' );
--#
-- source: suite/json/t/json_no_table.test:438
select json_remove( '[ 1, 2, 3 ]', '$[2]', '$**[2]' );
--#
-- source: suite/json/t/json_no_table.test:442
select json_remove( '[ 1, 2, 3 ]', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:443
select json_remove( '[ 1, 2, 3 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:444
select json_remove( '[ 1, 2, 3 ]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:445
select json_remove( '[ 1, 2, 3 ]', '$[3]' );
--#
-- source: suite/json/t/json_no_table.test:446
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:450
select json_remove( '[ { "a": { "a": true } } ]', '$**.a' );
--#
-- source: suite/json/t/json_no_table.test:453
select json_remove( '[ { "a": true }, { "b": false }, { "c": null }, { "a": null } ]', '$[0].a', '$[2].c' );
--#
-- source: suite/json/t/json_no_table.test:457
select json_remove( '[ { "a": true }, { "b": [ { "c": { "a": true } }  ] }, { "c": null }, { "a": null } ]', '$**.a' );
--#
-- source: suite/json/t/json_no_table.test:460
select json_remove( '{"id": 123, "name": "systemQA", "array": [1, 2, 3]}', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:464
SELECT JSON_REMOVE
(
  '{"a" : "foo", "b" : [true, {"c" : 123}]}',
  '$.b[ 1 ]'
);
--#
-- source: suite/json/t/json_no_table.test:471
SELECT JSON_REMOVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:478
SELECT JSON_REMOVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:485
SELECT JSON_REMOVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "d" : 456 } ] }',
  '$.b[ 1 ].e'
);
--#
-- source: suite/json/t/json_no_table.test:491
SELECT JSON_REMOVE('123', '$.a');
--#
-- source: suite/json/t/json_no_table.test:500
SELECT JSON_MERGE_PRESERVE();
--#
-- source: suite/json/t/json_no_table.test:504
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]');
--#
-- source: suite/json/t/json_no_table.test:507
SELECT JSON_MERGE_PRESERVE(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:508
SELECT JSON_MERGE_PRESERVE(NULL, '[ 1, 2, 3 ]');
--#
-- source: suite/json/t/json_no_table.test:509
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]', NULL);
--#
-- source: suite/json/t/json_no_table.test:510
SELECT JSON_MERGE_PRESERVE(NULL, '[ 1, 2, 3 ]', '[ 4, 5, 6 ]');
--#
-- source: suite/json/t/json_no_table.test:511
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]', NULL, '[ 4, 5, 6 ]');
--#
-- source: suite/json/t/json_no_table.test:512
SELECT JSON_MERGE_PRESERVE('[ 1, 2, 3 ]', '[ 4, 5, 6 ]', NULL);
--#
-- source: suite/json/t/json_no_table.test:515
SELECT JSON_MERGE_PRESERVE('[1, 2]', '[3, 4');
--#
-- source: suite/json/t/json_no_table.test:517
SELECT JSON_MERGE_PRESERVE('[1, 2', '[3, 4]');
--#
-- source: suite/json/t/json_no_table.test:520
SELECT JSON_MERGE_PRESERVE('1', '2');
--#
-- source: suite/json/t/json_no_table.test:521
SELECT JSON_MERGE_PRESERVE('1', '[2, 3]');
--#
-- source: suite/json/t/json_no_table.test:522
SELECT JSON_MERGE_PRESERVE('[1, 2]', '3');
--#
-- source: suite/json/t/json_no_table.test:523
SELECT JSON_MERGE_PRESERVE('1', '{ "a": 2 }');
--#
-- source: suite/json/t/json_no_table.test:524
SELECT JSON_MERGE_PRESERVE('{ "a": 2 }', '1');
--#
-- source: suite/json/t/json_no_table.test:525
SELECT JSON_MERGE_PRESERVE('[1, 2]', '[3, 4]');
--#
-- source: suite/json/t/json_no_table.test:526
SELECT JSON_MERGE_PRESERVE('{ "a": 2 }', '{ "b": 3}');
--#
-- source: suite/json/t/json_no_table.test:527
SELECT JSON_MERGE_PRESERVE('[1, 2]', '{ "a": 2 }');
--#
-- source: suite/json/t/json_no_table.test:528
SELECT JSON_MERGE_PRESERVE('{ "a": 2 }', '[1, 2]');
--#
-- source: suite/json/t/json_no_table.test:530
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": 2 }',
                           '{"b": 3, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:532
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": 2 }',
                           '{"b": [3, 4], "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:534
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": [2, 3] }', '{"b": 4, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:535
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": 2 }',
                           '{"b": {"e": 7, "f": 8}, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:537
SELECT JSON_MERGE_PRESERVE('{"b": {"e": 7, "f": 8}, "d": 4 }',
                           '{"a": 1, "b": 2 }');
--#
-- source: suite/json/t/json_no_table.test:539
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": [2, 9] }',
                           '{"b": [10, 11], "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:541
SELECT JSON_MERGE_PRESERVE('{"a": 1, "b": [2, 9] }',
                           '{"b": {"e": 7, "f": 8}, "d": 4 }');
--#
-- source: suite/json/t/json_no_table.test:543
SELECT JSON_MERGE_PRESERVE('{"b": {"e": 7, "f": 8}, "d": 4 }',
                           '{"a": 1, "b": [2, 9] }');
--#
-- source: suite/json/t/json_no_table.test:545
SELECT JSON_MERGE_PRESERVE('{"b": {"e": 7, "f": 8}, "d": 4 }',
                           '{ "a": 1, "b": {"e": 20, "g": 21 } }');
--#
-- source: suite/json/t/json_no_table.test:548
SELECT JSON_MERGE_PRESERVE('1', '2', '3');
--#
-- source: suite/json/t/json_no_table.test:549
SELECT JSON_MERGE_PRESERVE('[1, 2 ]', '3', '[4, 5]');
--#
-- source: suite/json/t/json_no_table.test:550
SELECT JSON_MERGE_PRESERVE
(
  '{ "a": true, "b": { "c": 3, "d": 4 }, "e": [ 1, 2 ] }',
  '{ "d": false, "b": { "g": 3, "d": 5 }, "f": [ 1, 2 ] }',
  '{ "m": true, "b": { "h": 8, "d": 4 }, "e": [ 3, 4 ] }'
);
--#
-- source: suite/json/t/json_no_table.test:559
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '[ 5, 6]'
);
--#
-- source: suite/json/t/json_no_table.test:566
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '{ "b": [ false, 34 ] }'
);
--#
-- source: suite/json/t/json_no_table.test:573
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '{ "b": "bar" }'
);
--#
-- source: suite/json/t/json_no_table.test:580
SELECT JSON_MERGE_PRESERVE
(
  '{ "a" : { "b" : 1 } }',
  '{ "a" : { "c" : 1 } }'
);
--#
-- source: suite/json/t/json_no_table.test:592
select json_type('abc');
--#
-- source: suite/json/t/json_no_table.test:595
select json_type('{"a": 2}');
--#
-- source: suite/json/t/json_no_table.test:596
select json_type('[1,2]');
--#
-- source: suite/json/t/json_no_table.test:597
select json_type('"scalar string"');
--#
-- source: suite/json/t/json_no_table.test:598
select json_type('true');
--#
-- source: suite/json/t/json_no_table.test:599
select json_type('false');
--#
-- source: suite/json/t/json_no_table.test:600
select json_type('null');
--#
-- source: suite/json/t/json_no_table.test:601
select json_type('1');
--#
-- source: suite/json/t/json_no_table.test:602
select json_type('-0');
--#
-- source: suite/json/t/json_no_table.test:603
select json_type('-0.0');
--#
-- source: suite/json/t/json_no_table.test:605
select json_type(-1);
--#
-- source: suite/json/t/json_no_table.test:607
select json_type(CAST(1 AS UNSIGNED));
--#
-- source: suite/json/t/json_no_table.test:608
select json_type('32767');
--#
-- source: suite/json/t/json_no_table.test:610
select json_type(PI());
--#
-- source: suite/json/t/json_no_table.test:611
select json_type('3.14');
--#
-- source: suite/json/t/json_no_table.test:619
select json_type(cast(cast('2014-11-25 18:00' as datetime) as json));
--#
-- source: suite/json/t/json_no_table.test:620
select json_type(cast(cast('2014-11-25' as date) as json));
--#
-- source: suite/json/t/json_no_table.test:621
select json_type(cast(cast('18:00:59' as time) as json));
--#
-- source: suite/json/t/json_no_table.test:625
select json_type(cast(127 as json));
--#
-- source: suite/json/t/json_no_table.test:626
select json_type(cast(255 as json));
--#
-- source: suite/json/t/json_no_table.test:627
select json_type(cast(32767 as json));
--#
-- source: suite/json/t/json_no_table.test:628
select json_type(cast(65535 as json));
--#
-- source: suite/json/t/json_no_table.test:629
select json_type(cast(8388607 as json));
--#
-- source: suite/json/t/json_no_table.test:630
select json_type(cast(16777215 as json));
--#
-- source: suite/json/t/json_no_table.test:631
select json_type(cast(2147483647 as json));
--#
-- source: suite/json/t/json_no_table.test:632
select json_type(cast(4294967295 as json));
--#
-- source: suite/json/t/json_no_table.test:633
select json_type(cast(9223372036854775807 as json));
--#
-- source: suite/json/t/json_no_table.test:634
select json_type(cast(18446744073709551615 as json));
--#
-- source: suite/json/t/json_no_table.test:635
select json_type(cast(true as json));
--#
-- source: suite/json/t/json_no_table.test:636
select json_type(cast(b'10101' as json));
--#
-- source: suite/json/t/json_no_table.test:638
select json_type(cast(cast(3.14 as decimal(5,2)) as json));
--#
-- source: suite/json/t/json_no_table.test:639
select json_type(cast(3.14 as json));
--#
-- source: suite/json/t/json_no_table.test:640
select json_type(cast(3.14E30 as json));
--#
-- source: suite/json/t/json_no_table.test:648
select json_type(cast(cast('10101abcde' as binary) as json));
--#
-- source: suite/json/t/json_no_table.test:653
select json_type(cast(ST_GeomFromText('POINT(1 1)') as json));
--#
-- source: suite/json/t/json_no_table.test:654
select json_type(cast(ST_GeomFromText('LINESTRING(0 0,1 1,2 2)') as json));
--#
-- source: suite/json/t/json_no_table.test:655
select json_type(cast(ST_GeomFromText('POLYGON((0 0,10 0,10 10,0 10,0 0),
                                     (5 5,7 5,7 7,5 7, 5 5))') as json));
--#
-- source: suite/json/t/json_no_table.test:657
select json_type(cast(null as json));
--#
-- source: suite/json/t/json_no_table.test:658
select json_type(cast(null as json)) is null;
--#
-- source: suite/json/t/json_no_table.test:659
select json_type(null) is null;
--#
-- source: suite/json/t/json_no_table.test:664
select cast(cast('2014-11-25 18:00' as datetime) as json);
--#
-- source: suite/json/t/json_no_table.test:665
select cast(cast('2014-11-25' as date) as json);
--#
-- source: suite/json/t/json_no_table.test:666
select cast(cast('18:00:59' as time) as json);
--#
-- source: suite/json/t/json_no_table.test:670
select cast(127 as json);
--#
-- source: suite/json/t/json_no_table.test:671
select cast(255 as json);
--#
-- source: suite/json/t/json_no_table.test:672
select cast(32767 as json);
--#
-- source: suite/json/t/json_no_table.test:673
select cast(65535 as json);
--#
-- source: suite/json/t/json_no_table.test:674
select cast(8388607 as json);
--#
-- source: suite/json/t/json_no_table.test:675
select cast(16777215 as json);
--#
-- source: suite/json/t/json_no_table.test:676
select cast(2147483647 as json);
--#
-- source: suite/json/t/json_no_table.test:677
select cast(4294967295 as json);
--#
-- source: suite/json/t/json_no_table.test:678
select cast(9223372036854775807 as json);
--#
-- source: suite/json/t/json_no_table.test:679
select cast(18446744073709551615 as json);
--#
-- source: suite/json/t/json_no_table.test:680
select cast(true as json);
--#
-- source: suite/json/t/json_no_table.test:681
select cast(b'10101' as json);
--#
-- source: suite/json/t/json_no_table.test:683
select cast(cast(3.14 as decimal(5,2)) as json);
--#
-- source: suite/json/t/json_no_table.test:684
select cast(3.14 as json);
--#
-- source: suite/json/t/json_no_table.test:685
select cast(3.14e0 as json);
--#
-- source: suite/json/t/json_no_table.test:693
select cast(cast('10101abcde' as binary) as json);
--#
-- source: suite/json/t/json_no_table.test:698
select cast(ST_GeomFromText('POINT(1 1)') as json);
--#
-- source: suite/json/t/json_no_table.test:699
select cast(ST_GeomFromText('LINESTRING(0 0,1 1,2 2)') as json);
--#
-- source: suite/json/t/json_no_table.test:700
select cast(ST_GeomFromText('POLYGON((0 0,10 0,10 10,0 10,0 0),
                                     (5 5,7 5,7 7,5 7, 5 5))') as json);
--#
-- source: suite/json/t/json_no_table.test:702
select cast(null as json);
--#
-- source: suite/json/t/json_no_table.test:703
select cast(null as json) is null;
--#
-- source: suite/json/t/json_no_table.test:709
select json_keys(NULL);
--#
-- source: suite/json/t/json_no_table.test:710
select json_keys(NULL, '$.b');
--#
-- source: suite/json/t/json_no_table.test:711
select json_keys(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:712
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a');
--#
-- source: suite/json/t/json_no_table.test:713
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', NULL);
--#
-- source: suite/json/t/json_no_table.test:716
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}');
--#
-- source: suite/json/t/json_no_table.test:717
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.b');
--#
-- source: suite/json/t/json_no_table.test:720
select json_keys('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.*.b');
--#
-- source: suite/json/t/json_no_table.test:724
SELECT JSON_KEYS('{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }');
--#
-- source: suite/json/t/json_no_table.test:727
SELECT JSON_KEYS('{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
                '$.b[1].c');
--#
-- source: suite/json/t/json_no_table.test:731
SELECT JSON_KEYS('{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
                '$.a.b[2]');
--#
-- source: suite/json/t/json_no_table.test:735
SELECT JSON_KEYS('{"a":1}', '1010');
--#
-- source: suite/json/t/json_no_table.test:737
SELECT JSON_KEYS('{"a":1}', '1010') IS NULL;
--#
-- source: suite/json/t/json_no_table.test:741
SELECT JSON_KEYS
(
  '{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }'
);
--#
-- source: suite/json/t/json_no_table.test:747
SELECT JSON_KEYS
(
  '{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
  '$.b[1].c'
);
--#
-- source: suite/json/t/json_no_table.test:754
SELECT JSON_KEYS
(
  '{ "a" : "foo", "b" : [ true, { "c" : {} } ] }',
  '$.a.b[2]'
);
--#
-- source: suite/json/t/json_no_table.test:761
SELECT JSON_KEYS();
--#
-- source: suite/json/t/json_no_table.test:763
SELECT JSON_KEYS('{}', '$', '$');
--#
-- source: suite/json/t/json_no_table.test:769
select cast(json_keys('{"a": 1}') as char);
--#
-- source: suite/json/t/json_no_table.test:770
select cast(cast(1 as json) as char);
--#
-- source: suite/json/t/json_no_table.test:771
select cast(json_keys(NULL) as char);
--#
-- source: suite/json/t/json_no_table.test:779
select json_extract( '{ "one potato" : 1 }', '$."one potato"' );
--#
-- source: suite/json/t/json_no_table.test:781
select json_extract( '{ "a.b" : 1 }', '$."a.b"' );
--#
-- source: suite/json/t/json_no_table.test:784
select json_extract( '{ "\\"a\\"": 1}', '$."a"' );
--#
-- source: suite/json/t/json_no_table.test:786
select json_extract( '{ "\\"a\\"": 1}', '$."\\"a\\""' );
--#
-- source: suite/json/t/json_no_table.test:788
select json_extract( '{ "a": 1}', '$."a"' );
--#
-- source: suite/json/t/json_no_table.test:790
select json_extract( '{ "a": 1}', '$.a' );
--#
-- source: suite/json/t/json_no_table.test:795
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[0]' );
--#
-- source: suite/json/t/json_no_table.test:797
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[0][1]' );
--#
-- source: suite/json/t/json_no_table.test:799
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[1]' );
--#
-- source: suite/json/t/json_no_table.test:801
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[1][0]' );
--#
-- source: suite/json/t/json_no_table.test:803
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.a[1][0].c' );
--#
-- source: suite/json/t/json_no_table.test:805
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$."one potato"' );
--#
-- source: suite/json/t/json_no_table.test:807
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$.b.c' );
--#
-- source: suite/json/t/json_no_table.test:809
select json_extract( '{ "a": [ [ 3, 2 ], [ { "c" : "d" }, 1 ] ], "b": { "c" : 6 }, "one potato": 7, "b.c" : 8 }', '$."b.c"' );
--#
-- source: suite/json/t/json_no_table.test:818
select json_extract(NULL);
--#
-- source: suite/json/t/json_no_table.test:820
select json_extract('$.b');
--#
-- source: suite/json/t/json_no_table.test:822
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}');
--#
-- source: suite/json/t/json_no_table.test:826
select json_extract('$.a', '{"a": 1, "b": {"e": "foo", "b": 3}}');
--#
-- source: suite/json/t/json_no_table.test:829
select json_extract(NULL, '$.b');
--#
-- source: suite/json/t/json_no_table.test:830
select json_extract(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:833
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a');
--#
-- source: suite/json/t/json_no_table.test:834
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.*');
--#
-- source: suite/json/t/json_no_table.test:835
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a', '$.b.e');
--#
-- source: suite/json/t/json_no_table.test:836
select json_extract('{"a": 1, "b": [1,2,3]}', '$.b[2]');
--#
-- source: suite/json/t/json_no_table.test:838
select json_extract('{"a": 1, "b": {"e": "foo", "b": 3}}', '$.a', NULL);
--#
-- source: suite/json/t/json_no_table.test:842
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:846
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:851
SELECT JSON_EXTRACT('{ "a" : [ }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:856
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].');
--#
-- source: suite/json/t/json_no_table.test:861
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].c[ 0 ]');
--#
-- source: suite/json/t/json_no_table.test:864
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : {"not array": 4} } ] }',
                   '$.b[ 1 ].c[ 0 ]');
--#
-- source: suite/json/t/json_no_table.test:868
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
                   '$.b[ 1 ].c[ 1 ]');
--#
-- source: suite/json/t/json_no_table.test:872
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
                   '$.b[ 1 ].c');
--#
-- source: suite/json/t/json_no_table.test:876
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
                   '$.a', '$.b[0]');
--#
-- source: suite/json/t/json_no_table.test:880
SELECT JSON_EXTRACT('{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
                   '$.d', '$.b[0]');
--#
-- source: suite/json/t/json_no_table.test:886
select json_extract( '[1]', '$[0][0]' );
--#
-- source: suite/json/t/json_no_table.test:887
select json_extract( '[1]', '$**[0]' );
--#
-- source: suite/json/t/json_no_table.test:888
select json_extract( '[1]', '$[last][last]' );
--#
-- source: suite/json/t/json_no_table.test:889
select json_extract( '[1]', '$**[last]' );
--#
-- source: suite/json/t/json_no_table.test:892
select json_extract( '{ "a": 1 }', '$**[0]' );
--#
-- source: suite/json/t/json_no_table.test:893
select json_extract( '{ "a": 1 }', '$[0]', '$.a[0]' );
--#
-- source: suite/json/t/json_no_table.test:894
select json_extract( '{ "a": 1 }', '$[0]', '$[0].a[0]' );
--#
-- source: suite/json/t/json_no_table.test:895
select json_extract( '{ "a": 1 }', '$**[last]' );
--#
-- source: suite/json/t/json_no_table.test:896
select json_extract( '{ "a": 1 }', '$[last]', '$.a[last]' );
--#
-- source: suite/json/t/json_no_table.test:899
select json_extract( '{ "a": 1 }', '$**.a' );
--#
-- source: suite/json/t/json_no_table.test:900
select json_extract( '{ "a": 1 }', '$[0].a' );
--#
-- source: suite/json/t/json_no_table.test:901
select json_extract( '{ "a": 1 }', '$[last].a' );
--#
-- source: suite/json/t/json_no_table.test:906
select json_extract( '{ "a": 1 }', '$[0][0].a' );
--#
-- source: suite/json/t/json_no_table.test:907
select json_extract( '{ "a": 1 }', '$[0][0][0].a' );
--#
-- source: suite/json/t/json_no_table.test:909
select json_extract( '{ "a": 1 }', '$[last][last].a' );
--#
-- source: suite/json/t/json_no_table.test:910
select json_extract( '{ "a": 1 }', '$[last][last][last].a' );
--#
-- source: suite/json/t/json_no_table.test:913
SELECT JSON_EXTRACT('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]', '$**.a.*');
--#
-- source: suite/json/t/json_no_table.test:914
SELECT JSON_EXTRACT('[1, [[{"x": [{"a":{"b":{"c":42}}}]}]]]',
                    '$[1][0][0].x[0].a.*');
--#
-- source: suite/json/t/json_no_table.test:917
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[0]');
--#
-- source: suite/json/t/json_no_table.test:918
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[1]');
--#
-- source: suite/json/t/json_no_table.test:919
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[2]');
--#
-- source: suite/json/t/json_no_table.test:920
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[3]');
--#
-- source: suite/json/t/json_no_table.test:921
SELECT JSON_EXTRACT('[[0,1],[2,3],[4,[5,6]]]', '$**[*]');
--#
-- source: suite/json/t/json_no_table.test:922
SELECT JSON_EXTRACT('[1,2,[3,4,[5,6,{"a":7}]]]', '$**[*]**[0]');
--#
-- source: suite/json/t/json_no_table.test:926
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : "123" } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:933
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:940
SELECT JSON_EXTRACT
(
  '{ "a" : [ }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:947
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].'
);
--#
-- source: suite/json/t/json_no_table.test:954
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c[ 0 ]'
);
--#
-- source: suite/json/t/json_no_table.test:961
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123 } ] }',
  '$.b[ 1 ].c[ 1 ]'
);
--#
-- source: suite/json/t/json_no_table.test:968
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.b[ 1 ].c'
);
--#
-- source: suite/json/t/json_no_table.test:975
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.a', '$.b[0]'
);
--#
-- source: suite/json/t/json_no_table.test:982
SELECT JSON_EXTRACT
(
  '{ "a" : "foo", "b" : [ true, { "c" : 123, "c" : 456 } ] }',
  '$.d', '$.b[0]'
);
--#
-- source: suite/json/t/json_no_table.test:989
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[*].b' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:992
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[0].b' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:995
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[0].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:998
select json_extract( '[ { "a": 1 }, { "a": 2 } ]', '$[*].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1001
select json_extract( '[ { "a": 1 }, { "b": 2 } ]', '$[*].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1004
select json_extract( '[ { "a": [3,4] }, { "b": 2 } ]', '$[0].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1007
select json_extract( '[ { "a": [3,4] }, { "b": 2 } ]', '$[*].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1010
select json_extract( '[ { "a": [3,4] }, { "b": 2 } ]', '$[0].a', '$[1].a' ) jdoc;
--#
-- source: suite/json/t/json_no_table.test:1017
select json_array_append(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1018
select json_array_append('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1019
select json_array_append('[1,2,3]', '$', NULL);
--#
-- source: suite/json/t/json_no_table.test:1023
select json_array_append(NULL);
--#
-- source: suite/json/t/json_no_table.test:1025
select json_array_append(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1027
select json_array_append(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1030
SELECT JSON_ARRAY_APPEND(cast('1' as json), '$', 3);
--#
-- source: suite/json/t/json_no_table.test:1031
SELECT JSON_ARRAY_APPEND(cast('{"a": 3}' as json), '$', 3);
--#
-- source: suite/json/t/json_no_table.test:1032
SELECT JSON_ARRAY_APPEND('1', '$[0]', 3);
--#
-- source: suite/json/t/json_no_table.test:1035
select json_array_append(cast('{"a": {"b": [3]}}' as json), '$**[0]', 6);
--#
-- source: suite/json/t/json_no_table.test:1037
SELECT JSON_ARRAY_APPEND('1', '$[0 to 1]', 3);
--#
-- source: suite/json/t/json_no_table.test:1043
SELECT JSON_ARRAY_APPEND('{"a": "foo", "b": "bar", "c": "wibble"}',
                  '$.b', cast(4 as json),
                  '$.c', cast('"grape"' as json));
--#
-- source: suite/json/t/json_no_table.test:1049
SELECT JSON_ARRAY_APPEND('{"a" : "foo","b": [1, 2, 3], "c": ["apple", "pear"]}',
                 '$.b', cast(4 as json),
                 '$.c', cast('"grape"' as json));
--#
-- source: suite/json/t/json_no_table.test:1054
SELECT JSON_ARRAY_APPEND('{"a" : "foo","b": [1, 2, 3], "c": ["apple", "pear"]}',
                 '$.b', 4,
                 '$.c', 'grape');
--#
-- source: suite/json/t/json_no_table.test:1060
select json_array_append( '[[], [], []]', '$[*]', 3, '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1062
select json_array_append( '[[], "not array", []]', '$[*]', 3, '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1066
SELECT JSON_ARRAY_APPEND
(
   '{ "a" : "foo", "b" : "bar", "c" : "wibble" }',
   '$.b', 4,
   '$.c', "grape"
);
--#
-- source: suite/json/t/json_no_table.test:1074
SELECT JSON_ARRAY_APPEND
(
   '{ "a" : "foo", "b" : [ 1, 2, 3 ], "c" : [ "apple", "pear" ] }',
   '$.b', 4,
   '$.c', "grape"
);
--#
-- source: suite/json/t/json_no_table.test:1085
select json_array_append('{"a":1}', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:1086
select json_array_append('3', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:1087
select json_array_append('3', '$[0][0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:1094
select json_insert(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1095
select json_insert('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1096
select json_insert('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1100
select json_insert(NULL);
--#
-- source: suite/json/t/json_no_table.test:1102
select json_insert(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1104
select json_insert(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1108
select json_insert('[1,2,3]', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1109
select json_insert('[1,2,3]', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1110
select json_insert('[1,2,3]', '$[2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1111
select json_insert('[1,2,3]', '$[3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1112
select json_insert('[1,2,3]', '$[10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1113
select json_insert('[1,2,3]', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1114
select json_insert('[1,2,3]', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1115
select json_insert('[1,2,3]', '$[last-2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1116
select json_insert('[1,2,3]', '$[last-3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1117
select json_insert('[1,2,3]', '$[last-10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1119
select json_insert('[]', '$[0]', 1);
--#
-- source: suite/json/t/json_no_table.test:1120
select json_insert('[]', '$[1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1121
select json_insert('[]', '$[last]', 1);
--#
-- source: suite/json/t/json_no_table.test:1122
select json_insert('[]', '$[last-1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1124
select json_insert('{"c":4}', '$.c', 4);
--#
-- source: suite/json/t/json_no_table.test:1125
select json_insert('{"c":4}', '$.a', 4);
--#
-- source: suite/json/t/json_no_table.test:1127
select json_insert('1', '$', 4);
--#
-- source: suite/json/t/json_no_table.test:1128
select json_insert('1', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1129
select json_insert('1', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1130
select json_insert('1', '$[10]', '4', '$[11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1131
select json_insert('1', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1132
select json_insert('1', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1133
select json_insert('1', '$[last-10]', '4', '$[last-11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1135
select json_insert('[1,2,3]', '$[2][0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1136
select json_insert('[1,2,3]', '$[2][1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1137
select json_insert('[1,2,3]', '$[2][2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1138
select json_insert('[1,2,3]', '$[2][last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1139
select json_insert('[1,2,3]', '$[2][last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1140
select json_insert('[1,2,3]', '$[2][last-2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1142
select json_insert('{"a": 3}', '$.a[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1143
select json_insert('{"a": 3}', '$.a[1]', 4, '$.a[2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1144
select json_insert('{"a": 3}', '$.a[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1145
select json_insert('{"a": 3}', '$.a[last-1]', 4, '$.a[last-2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1149
select json_insert(cast('{"a": [1], "b": 2}' as json), '$.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1151
select json_insert(cast('{"a": 1, "b": 2}' as json), '$.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1154
select json_insert(cast('{"a": {"b": 3}}' as json),   '$.a.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1156
select json_insert(cast('{"a": {"b": [3]}}' as json), '$.a.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1158
select json_insert(cast('{"a": {"b": 3}}' as json),   '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1160
select json_insert(cast('{"a": {"b": [3]}}' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1163
select json_insert(cast('[1]' as json), '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1165
select json_insert(cast('[1]' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1167
select json_insert(cast('[1, [2], 3]' as json), '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1169
select json_insert(cast('[1, [2], 3]' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1172
select json_insert(cast('[[1]]' as json), '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1174
select json_insert(cast('[[1]]' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1177
select json_insert(cast('[1, [2], 3]' as json), '$[1 to 2]', 6);
--#
-- source: suite/json/t/json_no_table.test:1180
select json_insert(cast('{"a": 3}' as json), '$[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1186
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.a', true);
--#
-- source: suite/json/t/json_no_table.test:1189
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.c', 123);
--#
-- source: suite/json/t/json_no_table.test:1192
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.c', '123');
--#
-- source: suite/json/t/json_no_table.test:1195
SELECT JSON_INSERT('{ "a" : "foo", "b" : [ 1, 2, 3 ] }', '$.a[1]', true);
--#
-- source: suite/json/t/json_no_table.test:1198
SELECT JSON_INSERT('{ "a" : "foo"}', '$.b', true, '$.b', false);
--#
-- source: suite/json/t/json_no_table.test:1202
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.a',
  true
);
--#
-- source: suite/json/t/json_no_table.test:1210
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  123
);
--#
-- source: suite/json/t/json_no_table.test:1218
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  '123'
);
--#
-- source: suite/json/t/json_no_table.test:1226
SELECT JSON_INSERT
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.a[1]',
  true
);
--#
-- source: suite/json/t/json_no_table.test:1234
SELECT JSON_INSERT
(
   '{ "a" : "foo"}',
   '$.b', true,
   '$.b', false
);
--#
-- source: suite/json/t/json_no_table.test:1246
select json_array_insert(NULL, '$.b[1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1247
select json_array_insert('[1,2,3]', NULL, 1);
--#
-- source: suite/json/t/json_no_table.test:1248
select json_array_insert('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1252
select json_array_insert(NULL);
--#
-- source: suite/json/t/json_no_table.test:1254
select json_array_insert(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1256
select json_array_insert(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1260
select json_array_insert('true', '$', 1);
--#
-- source: suite/json/t/json_no_table.test:1262
select json_array_insert('true', '$.a', 1);
--#
-- source: suite/json/t/json_no_table.test:1264
select json_array_insert('true', '$.a[1].b', 1);
--#
-- source: suite/json/t/json_no_table.test:1267
select json_array_insert( 'true', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1268
select json_array_insert( 'true', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1269
select json_array_insert( '{ "a": true }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1270
select json_array_insert( '{ "a": true }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1273
select json_array_insert( '[]', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1274
select json_array_insert( '[]', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1275
select json_array_insert( '[]', '$[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1276
select json_array_insert( '[]', '$[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1277
select json_array_insert( '[true]', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1278
select json_array_insert( '[true]', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1279
select json_array_insert( '[true]', '$[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1280
select json_array_insert( '{ "a": [] }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1281
select json_array_insert( '{ "a": [] }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1282
select json_array_insert( '{ "a": [true] }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1283
select json_array_insert( '{ "a": [true] }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1284
select json_array_insert( '{ "a": [true] }', '$.a[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1285
select json_array_insert( '{ "a": [true] }', '$.a[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1286
select json_array_insert( '{ "a": [true] }', '$.a[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1289
select json_array_insert( '[1, 2, 3, 4]', '$[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1290
select json_array_insert( '[1, 2, 3, 4]', '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1291
select json_array_insert( '[1, 2, 3, 4]', '$[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1292
select json_array_insert( '[1, 2, 3, 4]', '$[3]', false );
--#
-- source: suite/json/t/json_no_table.test:1293
select json_array_insert( '[1, 2, 3, 4]', '$[4]', false );
--#
-- source: suite/json/t/json_no_table.test:1294
select json_array_insert( '[1, 2, 3, 4]', '$[5]', false );
--#
-- source: suite/json/t/json_no_table.test:1295
select json_array_insert( '[1, 2, 3, 4]', '$[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1296
select json_array_insert( '[1, 2, 3, 4]', '$[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1297
select json_array_insert( '[1, 2, 3, 4]', '$[last-2]', false );
--#
-- source: suite/json/t/json_no_table.test:1298
select json_array_insert( '[1, 2, 3, 4]', '$[last-3]', false );
--#
-- source: suite/json/t/json_no_table.test:1299
select json_array_insert( '[1, 2, 3, 4]', '$[last-4]', false );
--#
-- source: suite/json/t/json_no_table.test:1301
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1302
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1303
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[2]', false );
--#
-- source: suite/json/t/json_no_table.test:1304
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[3]', false );
--#
-- source: suite/json/t/json_no_table.test:1305
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[4]', false );
--#
-- source: suite/json/t/json_no_table.test:1306
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[5]', false );
--#
-- source: suite/json/t/json_no_table.test:1307
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[last]', false );
--#
-- source: suite/json/t/json_no_table.test:1308
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[last-1]', false );
--#
-- source: suite/json/t/json_no_table.test:1309
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.a[last-4]', false );
--#
-- source: suite/json/t/json_no_table.test:1312
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.b[0]', false );
--#
-- source: suite/json/t/json_no_table.test:1313
select json_array_insert( '{ "a": [1, 2, 3, 4] }', '$.b[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1316
select json_array_insert( '"a"', '$[0]', true );
--#
-- source: suite/json/t/json_no_table.test:1317
select json_array_insert( '[ "a" ]', '$[0][0]', true );
--#
-- source: suite/json/t/json_no_table.test:1318
select json_array_insert( '"a"', '$[1]', true );
--#
-- source: suite/json/t/json_no_table.test:1321
select json_insert('[]', '$.a.*[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1323
select json_insert('[]', '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1325
select json_insert('[]', '$[*][1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1327
select json_insert('[]', '$[1 to 2]', 6);
--#
-- source: suite/json/t/json_no_table.test:1330
select json_array_insert( '[ 1, 2, 3 ]', '$[1]', true, '$[1]', false );
--#
-- source: suite/json/t/json_no_table.test:1331
select json_array_insert( '[ 1, 2, 3 ]', '$[1]',
       cast( '[ "a", "b", "c", "d" ]' as json ), '$[1][2]', false );
--#
-- source: suite/json/t/json_no_table.test:1336
SELECT JSON_ARRAY_INSERT(JSON_EXTRACT('[1', '$'), '$[0]', 1);
--#
-- source: suite/json/t/json_no_table.test:1340
select json_array_insert( '[ 1, 2, 3 ]', '$[1]', json_extract( '[', '$' ) );
--#
-- source: suite/json/t/json_no_table.test:1347
select json_set(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1348
select json_set('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1349
select json_set('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1353
select json_set(NULL);
--#
-- source: suite/json/t/json_no_table.test:1355
select json_set(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1357
select json_set(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1359
SELECT JSON_SET('[', '$[0]', 0);
--#
-- source: suite/json/t/json_no_table.test:1363
SELECT JSON_SET('{}', '$.name', JSON_EXTRACT('', '$'));
--#
-- source: suite/json/t/json_no_table.test:1367
select json_set('[1,2,3]', '$[2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1368
select json_set('[1,2,3]', '$[3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1369
select json_set('[1,2,3]', '$[10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1371
select json_set('[]', '$[0]', 1);
--#
-- source: suite/json/t/json_no_table.test:1372
select json_set('[]', '$[1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1373
select json_set('[]', '$[last]', 1);
--#
-- source: suite/json/t/json_no_table.test:1374
select json_set('[]', '$[last-1]', 1);
--#
-- source: suite/json/t/json_no_table.test:1376
select json_set('{"c":4}', '$.c', 5);
--#
-- source: suite/json/t/json_no_table.test:1377
select json_set('{"c":4}', '$.a', 5);
--#
-- source: suite/json/t/json_no_table.test:1379
select json_set('1', '$', 4);
--#
-- source: suite/json/t/json_no_table.test:1380
select json_set('1', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1381
select json_set('1', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1382
select json_set('1', '$[10]', '4', '$[11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1383
select json_set('1', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1384
select json_set('1', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1385
select json_set('1', '$[last-10]', '4', '$[last-11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1387
select json_set('[1,2,3]', '$[2][0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1388
select json_set('[1,2,3]', '$[2][2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1389
select json_set('[1,2,3]', '$[2][last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1390
select json_set('[1,2,3]', '$[2][last-2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1392
select json_set('{"a": 3}', '$.a[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1393
select json_set('{"a": 3}', '$.a[1]', 4, '$.a[2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1394
select json_set('{"a": 3}', '$.a[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1395
select json_set('{"a": 3}', '$.a[last-1]', 4, '$.a[last-2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1399
select json_set(cast('{"a": {"b": [3]}}' as json), '$**[1]', 6);
--#
-- source: suite/json/t/json_no_table.test:1401
SELECT JSON_SET('[1,2,3]', '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1403
SELECT JSON_SET('[1,2,3]', '$[1 to 2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1409
SELECT JSON_SET('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                '$.a',
                JSON_OBJECT());
--#
-- source: suite/json/t/json_no_table.test:1427
SELECT JSON_SET('{ "a" : "foo"}', '$.a',
                JSON_OBJECT( 'b', false ), '$.a.c', true);
--#
-- source: suite/json/t/json_no_table.test:1431
select json_set('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
               '$.a',
               cast('{}' as json));
--#
-- source: suite/json/t/json_no_table.test:1436
select json_set('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
               '$.c',
               cast('[true, false]' as json));
--#
-- source: suite/json/t/json_no_table.test:1441
select json_set('1', '$[3]', 2);
--#
-- source: suite/json/t/json_no_table.test:1444
select json_set('{ "a" : "foo"}', '$.a',
               cast('{"b": false}' as json), '$.a.c', true);
--#
-- source: suite/json/t/json_no_table.test:1449
SELECT JSON_SET
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.a',
  JSON_OBJECT()
);
--#
-- source: suite/json/t/json_no_table.test:1457
SELECT JSON_SET
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  JSON_ARRAY( true, false )
);
--#
-- source: suite/json/t/json_no_table.test:1465
SELECT JSON_SET
(
  '{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
  '$.c',
  JSON_ARRAY( CAST( 'true' AS JSON ), CAST( 'false' AS JSON ) )
);
--#
-- source: suite/json/t/json_no_table.test:1473
SELECT JSON_SET
(
  '1',
  '$[3]',
  2
);
--#
-- source: suite/json/t/json_no_table.test:1481
SELECT JSON_SET
(
   '{ "a" : "foo"}',
   '$.a', JSON_OBJECT( 'b', false ),
   '$.a.c', true
);
--#
-- source: suite/json/t/json_no_table.test:1493
select json_replace(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1494
select json_replace('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1495
select json_replace('[1,2,3]', '$[2]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1499
select json_replace(NULL);
--#
-- source: suite/json/t/json_no_table.test:1501
select json_replace(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1503
select json_replace(NULL, NULL, NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1507
select json_replace('[1,2,3]', '$[2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1508
select json_replace('[1,2,3]', '$[3]', 4);
--#
-- source: suite/json/t/json_no_table.test:1509
select json_replace('[1,2,3]', '$[10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1510
select json_replace('[1,2,3]', '$[last]', 4);
--#
-- source: suite/json/t/json_no_table.test:1511
select json_replace('[1,2,3]', '$[last-1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1512
select json_replace('[1,2,3]', '$[last-10]', 4);
--#
-- source: suite/json/t/json_no_table.test:1514
select json_replace('{"c":4}', '$.c', 5);
--#
-- source: suite/json/t/json_no_table.test:1515
select json_replace('{"c":4}', '$.a', 5);
--#
-- source: suite/json/t/json_no_table.test:1517
select json_replace('1', '$', 4);
--#
-- source: suite/json/t/json_no_table.test:1518
select json_replace('1', '$[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1519
select json_replace('1', '$[1]', 4);
--#
-- source: suite/json/t/json_no_table.test:1520
select json_replace('1', '$[10]', '4', '$[11]', 5);
--#
-- source: suite/json/t/json_no_table.test:1522
select json_replace('[1,2,3]', '$[2][0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1523
select json_replace('[1,2,3]', '$[2][2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1525
select json_replace('{"a": 3}', '$.a[0]', 4);
--#
-- source: suite/json/t/json_no_table.test:1526
select json_replace('{"a": 3}', '$.a[1]', 4, '$.a[2]', '5');
--#
-- source: suite/json/t/json_no_table.test:1530
SELECT JSON_REPLACE('[1,2,3]', '$**.a', 4);
--#
-- source: suite/json/t/json_no_table.test:1532
SELECT JSON_REPLACE('[1,2,3]', '$[*]', 4);
--#
-- source: suite/json/t/json_no_table.test:1534
SELECT JSON_REPLACE('[1,2,3]', '$[1 to 2]', 4);
--#
-- source: suite/json/t/json_no_table.test:1539
SELECT JSON_REPLACE('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                   '$.c',
                   true);
--#
-- source: suite/json/t/json_no_table.test:1544
SELECT JSON_REPLACE('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                   '$.a[0]',
                   true);
--#
-- source: suite/json/t/json_no_table.test:1549
SELECT JSON_REPLACE('{ "a" : "foo", "b" : [ 1, 2, 3 ] }',
                   '$.b[5]',
                   true);
--#
-- source: suite/json/t/json_no_table.test:1558
select json_array(NULL, '$.b', cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1559
select json_array('[1,2,3]', NULL, cast(1 as json));
--#
-- source: suite/json/t/json_no_table.test:1560
select json_array('[1,2,3]', '$[3]', NULL);
--#
-- source: suite/json/t/json_no_table.test:1564
select json_array();
--#
-- source: suite/json/t/json_no_table.test:1565
select json_array(3.14);
--#
-- source: suite/json/t/json_no_table.test:1566
select json_array('[1,2,3]');
--#
-- source: suite/json/t/json_no_table.test:1567
select json_array(cast('[1,2,3]' as json));
--#
-- source: suite/json/t/json_no_table.test:1568
select json_array(1,2,3);
--#
-- source: suite/json/t/json_no_table.test:1569
select json_array(b'0', b'1', b'10');
--#
-- source: suite/json/t/json_no_table.test:1572
SELECT JSON_ARRAY();
--#
-- source: suite/json/t/json_no_table.test:1580
select json_object( 'a' );
--#
-- source: suite/json/t/json_no_table.test:1582
select json_object( 'a', 1, 'b' );
--#
-- source: suite/json/t/json_no_table.test:1586
select json_object( null, 1 );
--#
-- source: suite/json/t/json_no_table.test:1589
select json_object();
--#
-- source: suite/json/t/json_no_table.test:1590
select json_object( 'a', null );
--#
-- source: suite/json/t/json_no_table.test:1591
select json_object( 'a', 1 );
--#
-- source: suite/json/t/json_no_table.test:1592
select json_object( 'a', 1, 'b', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1593
select json_object( 'a', 1, 'b', 'foo', 'c', cast( '{ "d": "wibble" }' as json ) );
--#
-- source: suite/json/t/json_no_table.test:1594
select json_object( 'a', true, 'b', false, 'c', cast( 'null' as json) );
--#
-- source: suite/json/t/json_no_table.test:1595
select json_valid( json_object( '"a"', 1 ) );
--#
-- source: suite/json/t/json_no_table.test:1598
select json_object( REPEAT('a', 64 * 1024), 1 );
--#
-- source: suite/json/t/json_no_table.test:1601
select json_object(json_array(), json_array());
--#
-- source: suite/json/t/json_no_table.test:1602
select json_object( cast(json_array() as char), json_array());
--#
-- source: suite/json/t/json_no_table.test:1604
select json_object( 1, json_array());
--#
-- source: suite/json/t/json_no_table.test:1605
select json_object( cast(1 as char), json_array());
--#
-- source: suite/json/t/json_no_table.test:1608
SELECT JSON_OBJECT('a', 1, 'b', 2, 'a', 3);
--#
-- source: suite/json/t/json_no_table.test:1611
SELECT JSON_OBJECT();
--#
-- source: suite/json/t/json_no_table.test:1619
select json_search();
--#
-- source: suite/json/t/json_no_table.test:1621
select json_search( '{ "a": true }' );
--#
-- source: suite/json/t/json_no_table.test:1623
select json_search( '{ "a": true }', 'one' );
--#
-- source: suite/json/t/json_no_table.test:1626
select json_search( null, 'one', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1627
select json_search( '{ "a": "foo" }', null, 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1630
select json_search( '{ "a": "foo" }', 'one', 'foo', null, null );
--#
-- source: suite/json/t/json_no_table.test:1631
select json_search( '{ "a": "foo" }', 'one', 'foo', null, '$.a', null );
--#
-- source: suite/json/t/json_no_table.test:1635
select json_search( '{ "a": "foo" }', 'twof', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1637
select json_search( '{ "a": "foo" }', 'two', 'foo' );
--#
-- source: suite/json/t/json_no_table.test:1641
select json_search( '{ "a": "foo" }', 'one', 'foo', 'ab' );
--#
-- source: suite/json/t/json_no_table.test:1645
select json_search( '{ "a": "foo" }', 'one', 'foo', null, '$a' );
--#
-- source: suite/json/t/json_no_table.test:1647
select json_search( '{ "a": "foo" }', 'all', 'foo', null, '$.a', '$b' );
--#
-- source: suite/json/t/json_no_table.test:1650
select json_search(a, b, c);
--#
-- source: suite/json/t/json_no_table.test:1653
select json_search( '{ "a": "foobar" }', 'one', 'foo%' );
--#
-- source: suite/json/t/json_no_table.test:1654
select json_search( '{ "a": "foobar", "b": "focus", "c": [ "arm", "foot", "shoulder" ] }', 'one', 'foo%' );
--#
-- source: suite/json/t/json_no_table.test:1655
select json_search( '{ "a": "foobar", "b": "focus", "c": [ "arm", "foot", "shoulder" ] }', 'all', 'foo%' );
--#
-- source: suite/json/t/json_no_table.test:1656
select json_search( '{ "a": "foobar", "b": "focus", "c": [ "arm", "foot", "shoulder" ] }', 'all', 'f__us' );
--#
-- source: suite/json/t/json_no_table.test:1658
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'all', 'foo%', null, '$.a' );
--#
-- source: suite/json/t/json_no_table.test:1659
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'all', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1660
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'one', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1662
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'ALL', 'foo%', null, '$.a' );
--#
-- source: suite/json/t/json_no_table.test:1663
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'aLl', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1664
select json_search( '{ "a": [ "foolish", "folly", "foolhardy"  ], "b" : "fool" }', 'ONE', 'foo%', null, '$.a', '$.b' );
--#
-- source: suite/json/t/json_no_table.test:1667
select json_search
(
  '[ { "a": { "b": { "c": "fool" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "food"} } ]',
  'all',
  'foo%',
  null,
  '$**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1676
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "shoe"} } ]',
  'all',
  'sho%',
  null,
  '$**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1685
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "shoe"} } ]',
  'all',
  'sho%e',
  null,
  '$**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1694
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, { "b": { "c": "shoulder" } }, { "c": { "c": "shoe"} } ]',
  'all',
  'sho%',
  null,
  '$[*].c'
);
--#
-- source: suite/json/t/json_no_table.test:1703
select json_search
(
  '[ { "a": { "b": { "c": "showtime" } } }, [ { "b": { "c": "shout" } }, { "c": { "c": "shoe"} } ] ]',
  'all',
  'sho%',
  null,
  '$[1]**.c'
);
--#
-- source: suite/json/t/json_no_table.test:1713
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo%bar' );
--#
-- source: suite/json/t/json_no_table.test:1714
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar' );
--#
-- source: suite/json/t/json_no_table.test:1715
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|' );
--#
-- source: suite/json/t/json_no_table.test:1716
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:1717
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[0]', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:1718
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[0]', '$[1]', '$[2]' );
--#
-- source: suite/json/t/json_no_table.test:1720
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar', null );
--#
-- source: suite/json/t/json_no_table.test:1721
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar', null, '$[0]' );
--#
-- source: suite/json/t/json_no_table.test:1722
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo\%bar', null, '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:1724
select json_search( '[ "footbar", "foo%bar" ]', 'all', 'foo|%bar', '|', '$[1]' );
--#
-- source: suite/json/t/json_no_table.test:1727
select json_search( '[ "abc", "ABC" ]', 'all', 'aBc' );
--#
-- source: suite/json/t/json_no_table.test:1728
select json_search( '[ "abc", "ABC" ]', 'all', 'abc' );
--#
-- source: suite/json/t/json_no_table.test:1729
select json_search( '[ "abc", "ABC" ]', 'all', 'ABC' );
--#
-- source: suite/json/t/json_no_table.test:1732
select json_search( '[ 10, "10", 1.0, "1.0" ]', 'all', '1%' );
--#
-- source: suite/json/t/json_no_table.test:1736
SELECT JSON_SEARCH
(
  '{ "a" : 123, "b" : [ 123, 456 ] }',
  'one',
  '123'
);
--#
-- source: suite/json/t/json_no_table.test:1744
SELECT JSON_SEARCH
(
  '{ "a" : "123", "b" : [ 123, "789", "123", "456", "123" ] }',
  'one',
  '123',
  null,
  '$.b'
);
--#
-- source: suite/json/t/json_no_table.test:1754
SELECT JSON_SEARCH
(
  '{ "a" : "123", "b" : { "key" : "123" } }',
  'one',
  '123'
);
--#
-- source: suite/json/t/json_no_table.test:1762
SELECT JSON_SEARCH
(
  '{ "a" : "1243", "b" : { "key" : "1234" } }',
  'one',
  '123%'
);
--#
-- source: suite/json/t/json_no_table.test:1770
SELECT JSON_SEARCH
(
  '{ "a" : "1243", "b" : { "key" : "1234", "c": "directorysub%directoryabc" } }',
  'one',
  'dir%torysub@%dir%',
  '@'
);
--#
-- source: suite/json/t/json_no_table.test:1779
SELECT JSON_SEARCH
(
  '{ "a" : "1243", "b" : { "key" : "1234" } }',
  'one',
  '123%',
  null,
  '$.c'
);
--#
-- source: suite/json/t/json_no_table.test:1789
SELECT JSON_UNQUOTE
(
  JSON_SEARCH
  (
    '{ "onepotato": "foot", "one potato": "food" , "one \\"potato": "fool" }',
    'all',
    'food'
  )
);
--#
-- source: suite/json/t/json_no_table.test:1799
select json_type(case (null is null) when 1 then
                cast('null' as json) else
                cast('[1,2,3]' as json) end);
--#
-- source: suite/json/t/json_no_table.test:1803
select json_type(case (null is not null) when 1 then
                cast('null' as json) else
                cast('[1,2,3]' as json) end);
--#
-- source: suite/json/t/json_no_table.test:1807
select json_type( if(null is null,
                    cast('null' as json),
                    cast('[1,2,3]' as json)) );
--#
-- source: suite/json/t/json_no_table.test:1811
select json_type( if(null is not null,
                    cast('null' as json),
                    cast('[1,2,3]' as json)));
--#
-- source: suite/json/t/json_no_table.test:1815
select cast(json_extract(cast(concat('[', cast('["A",2]' as json), ']') as json),
            '$[0][1]') as char) = 2;
--#
-- source: suite/json/t/json_no_table.test:1822
select max(cast('[1,2,3]' as json));
--#
-- source: suite/json/t/json_no_table.test:1829
select json_quote();
--#
-- source: suite/json/t/json_no_table.test:1831
select json_quote('abc', 'def');
--#
-- source: suite/json/t/json_no_table.test:1833
select json_quote(NULL, 'def');
--#
-- source: suite/json/t/json_no_table.test:1835
select json_quote('abc', NULL);
--#
-- source: suite/json/t/json_no_table.test:1838
select json_unquote();
--#
-- source: suite/json/t/json_no_table.test:1840
select json_unquote('"abc"', '"def"');
--#
-- source: suite/json/t/json_no_table.test:1842
select json_unquote(NULL, 'def');
--#
-- source: suite/json/t/json_no_table.test:1844
select json_unquote('"abc"', NULL);
--#
-- source: suite/json/t/json_no_table.test:1846
select json_quote(NULL);
--#
-- source: suite/json/t/json_no_table.test:1847
select json_unquote(NULL);
--#
-- source: suite/json/t/json_no_table.test:1849
select json_quote('abc');
--#
-- source: suite/json/t/json_no_table.test:1855
select json_unquote('abc');
--#
-- source: suite/json/t/json_no_table.test:1857
select json_unquote('"abc"');
--#
-- source: suite/json/t/json_no_table.test:1863
select json_quote('"');
--#
-- source: suite/json/t/json_no_table.test:1864
select json_unquote('"');
--#
-- source: suite/json/t/json_no_table.test:1867
select json_quote(123);
--#
-- source: suite/json/t/json_no_table.test:1869
select json_unquote(123);
--#
-- source: suite/json/t/json_no_table.test:1871
select json_unquote('""');
--#
-- source: suite/json/t/json_no_table.test:1872
select char_length(json_unquote('""'));
--#
-- source: suite/json/t/json_no_table.test:1873
select json_unquote('"" ');
--#
-- source: suite/json/t/json_no_table.test:1874
select json_unquote(cast(json_quote('abc') as json));
--#
-- source: suite/json/t/json_no_table.test:1877
select cast('{"abc": "foo"}' as json);
--#
-- source: suite/json/t/json_no_table.test:1878
select json_unquote(cast('{"abc": "foo"}' as json));
--#
-- source: suite/json/t/json_no_table.test:1881
select json_extract(cast('{"abc": "foo"}' as json), '$.abc');
--#
-- source: suite/json/t/json_no_table.test:1882
select json_unquote(json_extract(cast('{"abc": "foo"}' as json), '$.abc'));
--#
-- source: suite/json/t/json_no_table.test:1885
select json_unquote('["a", "b", "c"]');
--#
-- source: suite/json/t/json_no_table.test:1886
select json_unquote(cast('["a", "b", "c"]' as json));
--#
-- source: suite/json/t/json_no_table.test:1888
select charset(json_unquote('"abc"'));
--#
-- source: suite/json/t/json_no_table.test:1897
select  json_quote(json_quote(json_quote('abc')));
--#
-- source: suite/json/t/json_no_table.test:1898
select  json_unquote(json_unquote(json_unquote(        
          json_quote(json_quote(json_quote('abc'))))));
--#
-- source: suite/json/t/json_no_table.test:1902
select cast(cast('2015-01-15 23:24:25' as datetime) as json);
--#
-- source: suite/json/t/json_no_table.test:1903
select json_unquote(cast(cast('2015-01-15 23:24:25' as datetime) as json));
--#
-- source: suite/json/t/json_no_table.test:1906
select cast(st_geomfromtext('point(1 1)') as json);
--#
-- source: suite/json/t/json_no_table.test:1907
select json_unquote(cast(st_geomfromtext('point(1 1)') as json));
--#
-- source: suite/json/t/json_no_table.test:1911
SELECT JSON_UNQUOTE( '"abc"' );
--#
-- source: suite/json/t/json_no_table.test:1914
SELECT JSON_UNQUOTE( '"abc' );
--#
-- source: suite/json/t/json_no_table.test:1917
SELECT JSON_UNQUOTE( 123 );
--#
-- source: suite/json/t/json_no_table.test:1920
SELECT JSON_UNQUOTE
( CAST( CAST( '"abc"' AS JSON ) AS CHAR ) );
--#
-- source: suite/json/t/json_no_table.test:1924
SELECT JSON_UNQUOTE
(
  CAST(
    JSON_EXTRACT( '{ "userName" : "fred" }', '$.userName' )
    AS CHAR
  )
) = 'fred';
--#
-- source: suite/json/t/json_no_table.test:1933
SELECT
  CAST(
    JSON_EXTRACT( '{ "userName" : "fred" }', '$.userName' )
    AS CHAR
  ) = 'fred';
--#
-- source: suite/json/t/json_no_table.test:1940
SELECT JSON_QUOTE( 'abc' );
--#
-- source: suite/json/t/json_no_table.test:1943
SELECT JSON_QUOTE( 123 );
--#
-- source: suite/json/t/json_no_table.test:1946
SELECT CAST( JSON_QUOTE( '123' ) AS JSON );
--#
-- source: suite/json/t/json_no_table.test:1953
select json_contains(NULL, NULL);
--#
-- source: suite/json/t/json_no_table.test:1954
select json_contains(cast('{"a": 1, "b": 2}' as json), NULL);
--#
-- source: suite/json/t/json_no_table.test:1955
select json_contains(NULL, cast('null' as json));
--#
-- source: suite/json/t/json_no_table.test:1956
select json_contains(cast('[1]' as json), cast('[1]' as json), NULL);
--#
-- source: suite/json/t/json_no_table.test:1959
select json_contains(cast(3.14 as json), cast(3 as json));
--#
-- source: suite/json/t/json_no_table.test:1962
select json_contains(cast('{"a": {"b": 7}}' as json), cast('{"b": 7}' as json));
--#
-- source: suite/json/t/json_no_table.test:1965
select json_contains(cast('{"a": {"b": 7}}' as json), cast('{"b": 7}' as json), '$.a');
--#
-- source: suite/json/t/json_no_table.test:1968
select json_contains(cast('[1,[2.0, 3.0]]' as json), cast('[2.0]' as json));
--#
-- source: suite/json/t/json_no_table.test:1969
select json_contains(cast('[1, 2, [3, [4, 5]], 6, 7]' as json), cast('5' as json));
--#
-- source: suite/json/t/json_no_table.test:1972
select json_contains(cast('{"a": 1, "b": 2}' as json), cast('"a"' as json));
--#
-- source: suite/json/t/json_no_table.test:1975
select json_contains(cast('[1]' as json), cast('[1,2]' as json));
--#
-- source: suite/json/t/json_no_table.test:1978
select json_contains(cast('null' as json), cast('null' as json));
--#
-- source: suite/json/t/json_no_table.test:1980
select json_contains(cast('{"a": 1, "b": 2}' as json), cast( '{"a": 1}' as json));
--#
-- source: suite/json/t/json_no_table.test:1982
select json_contains(cast('[1, 2, 3]' as json), cast('[1, 3]' as json));
--#
-- source: suite/json/t/json_no_table.test:1984
select json_contains(cast('[1, 2, 3]' as json), cast(3 as json));
--#
-- source: suite/json/t/json_no_table.test:1986
select json_contains(cast('{"person": {"id": 1, "country": "norway"}}' as json),
                    cast('{"person": {"country": "norway"}}' as json));
--#
-- source: suite/json/t/json_no_table.test:1989
select json_contains(cast('[1,3,5]' as json), cast('[5,3,1,5]' as json));
--#
-- source: suite/json/t/json_no_table.test:1991
select json_contains(cast('[{"b": 4, "a":7}]' as json), cast('[{"a":7},{"b":4}]' as json));
--#
-- source: suite/json/t/json_no_table.test:1992
select json_contains(cast('[{"b": 4, "a":7}, 5]' as json), cast('[5, {"a":7, "b":4}]' as json));
--#
-- source: suite/json/t/json_no_table.test:1994
select json_contains(cast('[{"b": 4, "a":7}, 5.0]' as json), cast('[5, {"a":7.0E0, "b":4}]' as json));
--#
-- source: suite/json/t/json_no_table.test:1997
select json_contains( '{"customer": "cust3"}', '{"customer": "cust1"}' );
--#
-- source: suite/json/t/json_no_table.test:1999
SELECT JSON_CONTAINS('[null,1,[2,3],true,false]', '[null,1,[3],false]');
--#
-- source: suite/json/t/json_no_table.test:2000
SELECT JSON_CONTAINS('[null,1,[2,3],true,false]', '[null,1,[4],false]');
--#
-- source: suite/json/t/json_no_table.test:2001
SELECT JSON_CONTAINS('[true,false]', '[[true]]');
--#
-- source: suite/json/t/json_no_table.test:2002
SELECT JSON_CONTAINS('[1,2]', '[[1]]');
--#
-- source: suite/json/t/json_no_table.test:2003
SELECT JSON_CONTAINS('[1,2]', '1', '$.abc');
--#
-- source: suite/json/t/json_no_table.test:2004
SELECT JSON_CONTAINS('{}', '{}');
--#
-- source: suite/json/t/json_no_table.test:2005
SELECT JSON_CONTAINS('{}', '{"a":1}');
--#
-- source: suite/json/t/json_no_table.test:2006
SELECT JSON_CONTAINS('{"a":1}', '{"a":1,"b":2}');
--#
-- source: suite/json/t/json_no_table.test:2010
SELECT JSON_CONTAINS
(
   CAST('[1, 4, 6]' AS JSON),
   CAST('[1, 6]' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2017
SELECT JSON_CONTAINS
(
   CAST('{"person": {"id": 1, "country": "norway"}}' AS JSON),
   CAST('{"person": {"country": "norway"}}' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2024
SELECT JSON_CONTAINS
(
   CAST('[1,3,5]' AS JSON),
   CAST('[5,3,1,5]' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2031
SELECT JSON_CONTAINS
(
   CAST('[3.14]' AS JSON),
   CAST('[3]' AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2038
SELECT JSON_CONTAINS
(
   CAST('[1, 2, 3]' AS JSON),
   CAST(3 AS JSON)
);
--#
-- source: suite/json/t/json_no_table.test:2045
SELECT JSON_CONTAINS();
--#
-- source: suite/json/t/json_no_table.test:2047
SELECT JSON_CONTAINS('[1]');
--#
-- source: suite/json/t/json_no_table.test:2049
SELECT JSON_CONTAINS('[1]', '[1]', '$', '$[0]');
--#
-- source: suite/json/t/json_no_table.test:2056
select json_object("a", ifnull(json_quote('test'), cast('null' as json)));
--#
-- source: suite/json/t/json_no_table.test:2057
select cast(concat('[', json_quote('ab'), ']') as json);
--#
-- source: suite/json/t/json_no_table.test:2058
select cast(concat('[', json_unquote('"12"'), ']') as json);
--#
-- source: suite/json/t/json_no_table.test:2059
select cast(concat('["', json_type(cast(1 as json)), '"]') as json);
--#
-- source: suite/json/t/json_no_table.test:2064
(SELECT JSON_KEYS('{ "key80": "2015-04-20 11:53:55"}')) UNION ALL
(SELECT JSON_KEYS('{ "key80": "2015-04-20 11:53:55" }') LIMIT 0);
--#
-- source: suite/json/t/json_no_table.test:2066
SELECT CAST(1 AS JSON) UNION ALL SELECT CAST(1 AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2069
SELECT COUNT(*), CAST(NULL AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2071
SELECT COUNT(*), JSON_EXTRACT('not valid json!', '$');
--#
-- source: suite/json/t/json_no_table.test:2077
EXPLAIN SELECT COUNT(*), JSON_KEYS('{}');
--#
-- source: suite/json/t/json_no_table.test:2079
select json_search( '{ "a": "foo" }', 'one', 'foo', 'a' );
--#
-- source: suite/json/t/json_no_table.test:2080
select json_search( '{ "a": "foo" }', 'one', 'foo', null );
--#
-- source: suite/json/t/json_no_table.test:2094
prepare stmt1 from 'select json_remove( ''[ 1, { "a": true, "b": false, "c": null }, 5 ]'', null ) is null';
--#
-- source: suite/json/t/json_no_table.test:2098
select json_remove( '[ 1, { "a": true, "b": false, "c": null }, 5 ]', '$.' ) is null;
--#
-- source: suite/json/t/json_no_table.test:2101
prepare stmt1 from 'select json_remove( ''[ 1, { "a": true, "b": false, "c": null }, 5 ]'', ''$.'' ) is null';
--#
-- source: suite/json/t/json_no_table.test:2114
prepare json_stmt1 FROM 'select json_contains( ''{ "keyA": [1, 2, 3], "keyB": [4, 5, 6] }'', ''[2]'', ? )';
--#
-- source: suite/json/t/json_no_table.test:2115
set @mypath = '$.keyA';
--#
-- source: suite/json/t/json_no_table.test:2116
execute json_stmt1 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2117
set @mypath = '$.keyB';
--#
-- source: suite/json/t/json_no_table.test:2122
prepare json_stmt2 FROM 'select json_contains_path( ''{ "keyA": [1, 2, 3] }'', ''all'', ? )';
--#
-- source: suite/json/t/json_no_table.test:2124
execute json_stmt2 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2130
prepare json_stmt3 FROM 'select json_length( ''{ "keyA": [1, 2, 3], "keyB": [1, 2, 3, 4] }'', ? )';
--#
-- source: suite/json/t/json_no_table.test:2132
execute json_stmt3 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2138
prepare json_stmt4 FROM 'select json_keys( ''[ { "keyA": true }, { "keyB": false } ]'', ? )';
--#
-- source: suite/json/t/json_no_table.test:2139
set @mypath = '$[0]';
--#
-- source: suite/json/t/json_no_table.test:2140
execute json_stmt4 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2141
set @mypath = '$[1]';
--#
-- source: suite/json/t/json_no_table.test:2146
prepare json_stmt5 FROM 'select json_array_append( ''{ "keyA": [1, 2], "keyB": [3, 4] }'', ?, 5 )';
--#
-- source: suite/json/t/json_no_table.test:2148
execute json_stmt5 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2154
prepare json_stmt6 FROM 'select json_insert( ''{ "keyA": [1, 2], "keyB": [3, 4] }'', ?, 5 )';
--#
-- source: suite/json/t/json_no_table.test:2155
set @mypath = '$.keyA[2]';
--#
-- source: suite/json/t/json_no_table.test:2156
execute json_stmt6 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2157
set @mypath = '$.keyB[2]';
--#
-- source: suite/json/t/json_no_table.test:2162
prepare json_stmt7 FROM 'select json_set( ''{ "keyA": [1, 2], "keyB": [3, 4] }'', ?, 5 )';
--#
-- source: suite/json/t/json_no_table.test:2164
execute json_stmt7 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2170
prepare json_stmt8 FROM 'select json_replace( ''{ "keyA": [1, 2], "keyB": [3, 4] }'', ?, 5 )';
--#
-- source: suite/json/t/json_no_table.test:2171
set @mypath = '$.keyA[1]';
--#
-- source: suite/json/t/json_no_table.test:2172
execute json_stmt8 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2173
set @mypath = '$.keyB[1]';
--#
-- source: suite/json/t/json_no_table.test:2178
prepare json_stmt9 FROM 'select json_search( ''{ "keyA": [ "foot" ], "keyB": [ "food" ] }'', ''all'', ''foo%'', null, ? )';
--#
-- source: suite/json/t/json_no_table.test:2180
execute json_stmt9 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2186
prepare json_stmt10 FROM 'select json_remove( ''{ "keyA": [ "foot" ], "keyB": [ "food" ] }'', ? )';
--#
-- source: suite/json/t/json_no_table.test:2188
execute json_stmt10 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2194
prepare json_stmt11 FROM 'select json_contains_path( ''{ "keyA": true }'', ?, ''$.keyA'', ''$.keyB'' )';
--#
-- source: suite/json/t/json_no_table.test:2195
set @mypath = 'one';
--#
-- source: suite/json/t/json_no_table.test:2196
execute json_stmt11 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2197
set @mypath = 'all';
--#
-- source: suite/json/t/json_no_table.test:2200
prepare json_stmt12 FROM 'select json_search( ''{ "keyA": [ "foot" ], "keyB": [ "food" ] }'', ?, ''foo%'' )';
--#
-- source: suite/json/t/json_no_table.test:2202
execute json_stmt12 USING @mypath;
--#
-- source: suite/json/t/json_no_table.test:2210
select json_quote( json_type( json_object() ) );
--#
-- source: suite/json/t/json_no_table.test:2211
select json_quote( json_type( cast('{}' as json) ) );
--#
-- source: suite/json/t/json_no_table.test:2218
SELECT JSON_TYPE(JSON_OBJECT());
--#
-- source: suite/json/t/json_no_table.test:2219
CREATE VIEW v1 AS SELECT JSON_TYPE(JSON_OBJECT());
--#
-- source: suite/json/t/json_no_table.test:2222
SELECT JSON_TYPE(CAST(CAST('2015-05-25 11:23:55' AS DATETIME) AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2223
CREATE VIEW v2 AS SELECT JSON_TYPE(CAST(CAST('2015-05-25 11:23:55' AS
DATETIME) AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2234
SELECT MIN(JSON_EXTRACT('not json', '$'));
--#
-- source: suite/json/t/json_no_table.test:2240
SELECT JSON_QUOTE('This is a string that should not be truncated') AS field1;
--#
-- source: suite/json/t/json_no_table.test:2241
SELECT JSON_UNQUOTE(JSON_QUOTE('This is a string that should not be truncated')) AS field1;
--#
-- source: suite/json/t/json_no_table.test:2243
SELECT * FROM (SELECT JSON_QUOTE('This is a string that should not be truncated') AS field1) AS DERIVED_TABLE;
--#
-- source: suite/json/t/json_no_table.test:2244
SELECT * FROM (SELECT JSON_UNQUOTE("This is a string that should not be truncated") AS field1) AS DERIVED_TABLE;
--#
-- source: suite/json/t/json_no_table.test:2245
SELECT * FROM (SELECT JSON_UNQUOTE(JSON_QUOTE('This is a string that should not be truncated')) AS field1) AS DERIVED_TABLE;
--#
-- source: suite/json/t/json_no_table.test:2252
SELECT JSON_OBJECT('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2253
SELECT JSON_ARRAY('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2254
CREATE VIEW v1 AS SELECT JSON_OBJECT('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2256
CREATE VIEW v2 AS SELECT JSON_ARRAY('key1', false, 'key2', true);
--#
-- source: suite/json/t/json_no_table.test:2265
SELECT JSON_CONTAINS('[]', '{"a" : 1}');
--#
-- source: suite/json/t/json_no_table.test:2266
SELECT JSON_CONTAINS('[]', '[1, 2, 3, 4, 5]');
--#
-- source: suite/json/t/json_no_table.test:2267
SELECT JSON_CONTAINS('[]', '[1, 2, 3, 4, {"a" : 1}]');
--#
-- source: suite/json/t/json_no_table.test:2268
SELECT JSON_CONTAINS('[]', '{"a" : [1, 2, 3, 4, 5]}');
--#
-- source: suite/json/t/json_no_table.test:2269
SELECT JSON_CONTAINS('[]', '[]');
--#
-- source: suite/json/t/json_no_table.test:2275
SELECT JSON_VALID(REPEAT('[', 100000));
--#
-- source: suite/json/t/json_no_table.test:2277
SELECT JSON_VALID(REPEAT('{"a":', 100000));
--#
-- source: suite/json/t/json_no_table.test:2279
SELECT JSON_VALID(REPEAT('{"a":[', 100000));
--#
-- source: suite/json/t/json_no_table.test:2281
SELECT JSON_VALID(REPEAT('[{"a":', 100000));
--#
-- source: suite/json/t/json_no_table.test:2286
SELECT JSON_SET(CASE WHEN 1 THEN NULL ELSE NULL END, '{}', '{}');
--#
-- source: suite/json/t/json_no_table.test:2287
SELECT JSON_VALID(CASE WHEN 1 THEN NULL ELSE NULL END);
--#
-- source: suite/json/t/json_no_table.test:2288
SELECT JSON_ARRAY(CASE WHEN 1 THEN NULL ELSE NULL END);
--#
-- source: suite/json/t/json_no_table.test:2294
SELECT JSON_EXTRACT('-1E-36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2295
SELECT JSON_EXTRACT('1E-36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2296
SELECT JSON_EXTRACT('1E-325', '$');
--#
-- source: suite/json/t/json_no_table.test:2297
SELECT JSON_EXTRACT('1E-324', '$');
--#
-- source: suite/json/t/json_no_table.test:2298
SELECT JSON_EXTRACT('1E-323', '$');
--#
-- source: suite/json/t/json_no_table.test:2299
SELECT JSON_EXTRACT('1E+308', '$');
--#
-- source: suite/json/t/json_no_table.test:2301
SELECT JSON_EXTRACT('1E+309', '$');
--#
-- source: suite/json/t/json_no_table.test:2303
SELECT JSON_EXTRACT('1E+36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2305
SELECT JSON_EXTRACT('-1E+36181012216111515851075235238', '$');
--#
-- source: suite/json/t/json_no_table.test:2311
SELECT 1 FROM dual WHERE JSON_SEARCH('{}', 'one', 'foo', 'too-long-escape');
--#
-- source: suite/json/t/json_no_table.test:2313
SELECT 1 FROM dual WHERE JSON_SEARCH('{}', 'one', 'foo', JSON_EXTRACT('', '$'));
--#
-- source: suite/json/t/json_no_table.test:2319
SELECT JSON_SET('1', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2320
SELECT JSON_SET('1', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2321
SELECT JSON_SET('1', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2322
SELECT JSON_SET('1', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2324
SELECT JSON_SET('[]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2325
SELECT JSON_SET('[]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2326
SELECT JSON_SET('[]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2327
SELECT JSON_SET('[]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2329
SELECT JSON_SET('[1]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2330
SELECT JSON_SET('[1]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2331
SELECT JSON_SET('[1]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2332
SELECT JSON_SET('[1]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2334
SELECT JSON_SET('[[1]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2335
SELECT JSON_SET('[[1]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2336
SELECT JSON_SET('[[1]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2337
SELECT JSON_SET('[[1]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2339
SELECT JSON_SET('[[[1]]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2340
SELECT JSON_SET('[[[1]]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2341
SELECT JSON_SET('[[[1]]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2342
SELECT JSON_SET('[[[1]]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2344
SELECT JSON_REPLACE('1', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2345
SELECT JSON_REPLACE('1', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2346
SELECT JSON_REPLACE('1', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2347
SELECT JSON_REPLACE('1', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2349
SELECT JSON_REPLACE('[]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2350
SELECT JSON_REPLACE('[]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2351
SELECT JSON_REPLACE('[]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2352
SELECT JSON_REPLACE('[]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2354
SELECT JSON_REPLACE('[1]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2355
SELECT JSON_REPLACE('[1]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2356
SELECT JSON_REPLACE('[1]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2357
SELECT JSON_REPLACE('[1]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2359
SELECT JSON_REPLACE('[[1]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2360
SELECT JSON_REPLACE('[[1]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2361
SELECT JSON_REPLACE('[[1]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2362
SELECT JSON_REPLACE('[[1]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2364
SELECT JSON_REPLACE('[[[1]]]', '$', 100);
--#
-- source: suite/json/t/json_no_table.test:2365
SELECT JSON_REPLACE('[[[1]]]', '$[0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2366
SELECT JSON_REPLACE('[[[1]]]', '$[0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2367
SELECT JSON_REPLACE('[[[1]]]', '$[0][0][0]', 100);
--#
-- source: suite/json/t/json_no_table.test:2376
SELECT JSON_ARRAY(LEAST(NULL, NULL), GREATEST(NULL, NULL), LEAST(j1, NULL),
                  GREATEST(NULL, j2), LEAST(j1, j2), GREATEST(j1, j2)) AS j
FROM (SELECT CAST('1' AS JSON) AS j1, CAST('2' AS JSON) AS j2) t;
--#
-- source: suite/json/t/json_no_table.test:2383
SELECT JSON_SET(JSON_ARRAY(JSON_MERGE_PRESERVE('{"a":1}', '{"a":2}')),
                '$[0].a', 123);
--#
-- source: suite/json/t/json_no_table.test:2389
SELECT NULLIF(CASE WHEN 1 THEN NULL ELSE JSON_ARRAY() END, 1);
--#
-- source: suite/json/t/json_no_table.test:2390
SELECT JSON_TYPE(CASE WHEN 1 THEN NULL ELSE JSON_ARRAY() END);
--#
-- source: suite/json/t/json_no_table.test:2391
SELECT MIN(CASE 0 WHEN 1 THEN JSON_ARRAY() ELSE NULL END);
--#
-- source: suite/json/t/json_no_table.test:2399
DO BIT_COUNT(COMPRESS(1) << JSON_DEPTH(1));
--#
-- source: suite/json/t/json_no_table.test:2408
SELECT JSON_UNQUOTE(CAST('ABCD' AS BINARY));
--#
-- source: suite/json/t/json_no_table.test:2427
SELECT SUM(CAST('5.45' AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2434
SELECT CAST('2e308' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2436
SELECT CAST('-2e308' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2439
SELECT CAST('2e309' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2441
SELECT CAST('-2e309' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2446
SELECT JSON_EXTRACT(NULLIF(JSON_OBJECT('a', 123), JSON_ARRAY()), '$.a');
--#
-- source: suite/json/t/json_no_table.test:2447
SELECT JSON_EXTRACT(NULLIF('a', 'a'), '$');
--#
-- source: suite/json/t/json_no_table.test:2448
SELECT JSON_EXTRACT(NULLIF('1', '2'), '$');
--#
-- source: suite/json/t/json_no_table.test:2454
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 0]');
--#
-- source: suite/json/t/json_no_table.test:2455
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2456
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2457
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2458
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2459
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2460
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2461
SELECT JSON_EXTRACT('[1,2,3,4]', '$[0 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2462
SELECT JSON_EXTRACT('[1,2,3,4]', '$[99 to 100]');
--#
-- source: suite/json/t/json_no_table.test:2463
SELECT JSON_EXTRACT('[1,2,3,4]', '$[100 to 100]');
--#
-- source: suite/json/t/json_no_table.test:2464
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last to last]');
--#
-- source: suite/json/t/json_no_table.test:2465
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2466
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2467
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-3 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2468
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-4 to last]');
--#
-- source: suite/json/t/json_no_table.test:2469
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-4 to 5]');
--#
-- source: suite/json/t/json_no_table.test:2470
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last to 2]');
--#
-- source: suite/json/t/json_no_table.test:2471
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2472
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2473
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-100 to last-99]');
--#
-- source: suite/json/t/json_no_table.test:2474
SELECT JSON_EXTRACT('[1,2,3,4]', '$[last-100 to last-100]');
--#
-- source: suite/json/t/json_no_table.test:2475
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2476
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2 to last-2]');
--#
-- source: suite/json/t/json_no_table.test:2477
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2478
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2479
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2480
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[0 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2481
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[0 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2482
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[0 to 4]');
--#
-- source: suite/json/t/json_no_table.test:2483
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[99 to 100]');
--#
-- source: suite/json/t/json_no_table.test:2484
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2485
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-3 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2486
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-4 to last]');
--#
-- source: suite/json/t/json_no_table.test:2487
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-4 to 5]');
--#
-- source: suite/json/t/json_no_table.test:2488
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last to 2]');
--#
-- source: suite/json/t/json_no_table.test:2489
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-1 to 2]');
--#
-- source: suite/json/t/json_no_table.test:2490
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-1 to 3]');
--#
-- source: suite/json/t/json_no_table.test:2491
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[last-100 to last-99]');
--#
-- source: suite/json/t/json_no_table.test:2492
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[1 to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2493
SELECT JSON_EXTRACT('[1,2,3,4]', '$**[2 to last-2]');
--#
-- source: suite/json/t/json_no_table.test:2495
SELECT JSON_EXTRACT('[]', '$[0 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2496
SELECT JSON_EXTRACT('[]', '$[last-1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2498
SELECT JSON_CONTAINS_PATH('[1,2]', 'one', '$[0 to 2]') AS o,
       JSON_CONTAINS_PATH('[1,2]', 'all', '$[0 to 2]') AS a,
       JSON_CONTAINS_PATH('[1,2]', 'one', '$**[0 to 2]') AS o_e,
       JSON_CONTAINS_PATH('[1,2]', 'all', '$**[0 to 2]') AS a_e;
--#
-- source: suite/json/t/json_no_table.test:2503
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][0 to 10]');
--#
-- source: suite/json/t/json_no_table.test:2504
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][0 to last-2]');
--#
-- source: suite/json/t/json_no_table.test:2505
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][0 to last]');
--#
-- source: suite/json/t/json_no_table.test:2506
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][1 to last]');
--#
-- source: suite/json/t/json_no_table.test:2507
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][last-2 to last]');
--#
-- source: suite/json/t/json_no_table.test:2508
SELECT JSON_EXTRACT('[1,2,3,4]', '$[2][last-2 to 0]');
--#
-- source: suite/json/t/json_no_table.test:2509
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2][last]');
--#
-- source: suite/json/t/json_no_table.test:2510
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2][0 to 10]');
--#
-- source: suite/json/t/json_no_table.test:2511
SELECT JSON_EXTRACT('[1,2,3,4]', '$[1 to 2][last-10 to last]');
--#
-- source: suite/json/t/json_no_table.test:2513
SELECT JSON_REMOVE('[1,2,3]', '$[last]');
--#
-- source: suite/json/t/json_no_table.test:2514
SELECT JSON_REMOVE('[1,2,3]', '$[last-1]');
--#
-- source: suite/json/t/json_no_table.test:2515
SELECT JSON_REMOVE('[1,2,3]', '$[last-2]');
--#
-- source: suite/json/t/json_no_table.test:2516
SELECT JSON_REMOVE('[1,2,3]', '$[last-3]');
--#
-- source: suite/json/t/json_no_table.test:2519
SELECT JSON_EXTRACT('true', '$[2 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2521
SELECT JSON_EXTRACT('true', '$[last to last-1]');
--#
-- source: suite/json/t/json_no_table.test:2523
SELECT JSON_SET('[1,2,3]', '$[0 to 1]', 123);
--#
-- source: suite/json/t/json_no_table.test:2524
SELECT JSON_LENGTH('[1,2,3]', '$[0 to 1]');
--#
-- source: suite/json/t/json_no_table.test:2526
SELECT j->'$[last]', j->'$[last-1]', j->'$[last-2]',
       j->'$**[last]', j->'$**[last-1]', j->'$**[last-2]'
FROM (SELECT JSON_ARRAY(1,2) j) t;
--#
-- source: suite/json/t/json_no_table.test:2534
SELECT JSON_MERGE('{}', '{}');
--#
-- source: suite/json/t/json_no_table.test:2536
CREATE VIEW v AS SELECT JSON_MERGE('{}', '{}') AS col;
--#
-- source: suite/json/t/json_no_table.test:2545
SELECT CAST('{"a": [1,2,3], "a": [4,5,6]}' AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2550
SELECT JSON_INSERT('{"a":1}', '$.a[1]', 123) AS c1,
       JSON_INSERT('{"a":1}', '$[0].a[1]', 123) AS c2,
       JSON_INSERT('{"a":1}', '$.a[0][1]', 123) AS c3;
--#
-- source: suite/json/t/json_no_table.test:2559
SELECT JSON_INSERT('{"a":1}', '$[1]', 2) AS c1,
       JSON_INSERT('{"a":1}', '$[0][1]', 2) AS c2,
       JSON_INSERT('{"a":1}', '$[0][0][1]', 2) AS c3,
       JSON_INSERT('{"a":1}', '$[last][1]', 2) AS c4;
--#
-- source: suite/json/t/json_no_table.test:2570
SET @floating_points = '[0.0, -0.0, 1.0, -1.0, 3.14,
                         999999999999999.0, -999999999999999.0,
                         1000000000000000.0, -1000000000000000.0,
                         1e200, -1e200]';
--#
-- source: suite/json/t/json_no_table.test:2575
SELECT CAST(CAST(@floating_points AS JSON) AS CHAR) AS x;
--#
-- source: suite/json/t/json_no_table.test:2576
SELECT JSON_PRETTY(@floating_points);
--#
-- source: suite/json/t/json_no_table.test:2585
SELECT JSON_QUOTE(RIGHT(REPEAT(_utf8mb4'b', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2586
SELECT JSON_QUOTE(RIGHT(REPEAT(_utf8mb4'\n', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2587
SELECT JSON_QUOTE(RIGHT(REPEAT(_latin1'b', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2588
SELECT JSON_QUOTE(RIGHT(REPEAT(_latin1'\n', 64), 50));
--#
-- source: suite/json/t/json_no_table.test:2593
SELECT CAST(CAST(CAST(CAST(REPEAT('a', 100) AS BINARY) AS JSON) AS CHAR) AS JSON);
--#
-- source: suite/json/t/json_no_table.test:2598
DO ANY_VALUE(CAST(JSON_TYPE(1) AS JSON));
--#
-- source: suite/json/t/json_no_table.test:2600
DO ANY_VALUE(JSON_ARRAY(JSON_QUOTE(-1681986720))) ;
--#
-- source: suite/json/t/json_no_table.test:2602
CREATE TABLE sink(i INTEGER);
--#
-- source: suite/json/t/json_no_table.test:2604
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST(12345 AS CHAR(4)));
--#
-- source: suite/json/t/json_no_table.test:2606
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS SIGNED));
--#
-- source: suite/json/t/json_no_table.test:2608
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS DECIMAL(10,4)));
--#
-- source: suite/json/t/json_no_table.test:2610
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS DATE));
--#
-- source: suite/json/t/json_no_table.test:2612
INSERT INTO sink SELECT 'x'= JSON_ARRAY(CAST('bad' AS DOUBLE));
--#
-- source: suite/json/t/json_no_table.test:2614
INSERT INTO sink SELECT 'x'= JSON_ARRAY(ST_GEOMFROMTEXT('MULTIPOINT(1 2 3 4)'));
--#
-- source: suite/json/t/json_no_table.test:2616
DROP TABLE sink;
--#
-- source: suite/json/t/json_no_table.test:2623
SELECT JSON_OBJECT("a",1) IN (1,(LEAD(1,70) OVER()));
--#
-- source: suite/json/t/json_no_table.test:2631
DO NULLIF(FROM_BASE64(UUID_TO_BIN(0x339ed325) AND ST_ASGEOJSON(POINT(-10946,-1634))), 1);
--#
-- source: suite/json/t/json_no_table.test:2634
DO NULLIF(FROM_BASE64(UUID_TO_BIN(0x339ed325) OR ST_ASGEOJSON(POINT(-10946,-1634))), 1);
--#
-- source: suite/json/t/json_no_table.test:2637
DO NULLIF(FROM_BASE64(JSON_STORAGE_FREE('') XOR ST_ASGEOJSON(POINT(-10946,-1634))), 1);
--#
-- source: suite/json/t/json_no_table.test:2644
SELECT JSON_ARRAY(CAST('' AS JSON) = 1, 1);
--#
-- source: suite/json/t/json_no_table.test:2647
SELECT JSON_OBJECT(CAST('' AS JSON), '');
--#
-- source: suite/json/t/json_no_table.test:2653
SELECT JSON_ARRAY(CAST(CAST('' AS JSON) AS DATE), 1);
--#
-- source: suite/json/t/json_no_table.test:2656
SELECT JSON_ARRAY(JSON_SEARCH('{}', CAST('' AS JSON), 'abc'), 1);
--#
-- source: suite/json/t/json_no_table.test:2659
SELECT JSON_ARRAY(JSON_EXTRACT('{}', CAST('' AS JSON)), 1);
--#
-- source: suite/json/t/json_no_table.test:2665
CREATE TABLE t1(c1 JSON);
--#
-- source: suite/json/t/json_no_table.test:2666
INSERT INTO t1 VALUES ('["a", "b"]'), ('["b", "c"]'), ('["c", "a"]');
--#
-- source: suite/json/t/json_no_table.test:2668
prepare s1 from "SELECT * FROM t1 WHERE ? MEMBER OF (c1 -> '$')";
--#
-- source: suite/json/t/json_no_table.test:2669
set @x = 'a';
--#
-- source: suite/json/t/json_no_table.test:2670
execute s1 using @x 

DROP TABLE t1;
--#
-- source: suite/json/t/json_no_table.test:2676
SET @j = '["a", ["b", "c"], "d"]';
--#
-- source: suite/json/t/json_no_table.test:2677
SELECT JSON_ARRAY_APPEND(@j, '$[1]', 'z');
--#
-- source: suite/json/t/json_no_table.test:2678
SELECT JSON_ARRAY_APPEND(@j, '$[1]', '"z"');
--#
-- source: suite/json/t/json_no_table.test:2679
prepare s from "SELECT JSON_ARRAY_APPEND(@j, '$[1]', ?)";
--#
-- source: suite/json/t/json_no_table.test:2680
set @x='z';
--#
-- source: suite/json/t/json_no_table.test:2681
execute s using @x;
--#
-- source: suite/json/t/json_no_table.test:2682
set @x='"z"';
--#
-- source: suite/json/t/json_no_table.test:2688
SELECT JSON_ARRAY_INSERT(@j, '$[1]', 'z');
--#
-- source: suite/json/t/json_no_table.test:2689
SELECT JSON_ARRAY_INSERT(@j, '$[1]', '"z"');
--#
-- source: suite/json/t/json_no_table.test:2690
prepare s from "SELECT JSON_ARRAY_INSERT(@j, '$[1]', ?)";
--#
-- source: suite/json/t/json_no_table.test:2698
SELECT JSON_OVERLAPS("true","true");
--#
-- source: suite/json/t/json_no_table.test:2699
prepare s from "SELECT JSON_OVERLAPS('true',?)";
--#
-- source: suite/json/t/json_no_table.test:2700
set @jv='true';
--#
-- source: suite/json/t/json_no_table.test:2701
execute s using @jv;
--#
-- source: suite/json/t/json_no_table.test:2702
SELECT JSON_OVERLAPS('"abc"','"abc"');
--#
-- source: suite/json/t/json_no_table.test:2703
prepare s from "SELECT JSON_OVERLAPS('\"abc\"',?)";
--#
-- source: suite/json/t/json_no_table.test:2704
set @jv='"abc"';
--#
-- source: suite/json/t/json_no_table.test:2706
set @jv="abc";
--#
-- source: suite/json/t/json_no_table.test:2712
set @p1 = 1;
--#
-- source: suite/json/t/json_no_table.test:2713
set @p2 = 'abc';
--#
-- source: suite/json/t/json_no_table.test:2714
set @p3 = '"abc"';
--#
-- source: suite/json/t/json_no_table.test:2715
set @p4 = NULL;
--#
-- source: suite/json/t/json_no_table.test:2716
set @p5 = 'true';
--#
-- source: suite/json/t/json_no_table.test:2720
prepare s from "SELECT JSON_ARRAY(?, ?, ?, ?, ?, ?)";
--#
-- source: suite/json/t/json_no_table.test:2721
execute s using @p1, @p2, @p3, @p4, @p5, @p6;
--#
-- source: suite/json/t/json_no_table.test:2727
prepare s from "SELECT JSON_OBJECT('a', ?, 'b', ?, 'c', ?, 'd', ?,
                                   'e', ?, 'f', ?)";
--#
-- source: suite/json/t/json_no_table.test:2734
select JSON_CONTAINS('{"a": "x", "b": "y"}', 'x', '$.a');
--#
-- source: suite/json/t/json_no_table.test:2735
select JSON_CONTAINS('{"a": "x", "b": "y"}', '"x"', '$.a');
--#
-- source: suite/json/t/json_no_table.test:2737
prepare s from "SELECT JSON_CONTAINS('{""a"": ""x"", ""b"": ""y""}', ?, '$.a')";
--#
-- source: suite/json/t/json_no_table.test:2738
set @a='x';
--#
-- source: suite/json/t/json_no_table.test:2741
set @a='"x"';
--#
-- source: suite/json/t/json_no_table.test:2746
SET @j = '["abc", [{"k": "10"}, "def"], {"x":"abc"}, {"y":"bcd"}]';
--#
-- source: suite/json/t/json_no_table.test:2747
SELECT JSON_SEARCH(@j, 'one', 'abc');
--#
-- source: suite/json/t/json_no_table.test:2748
SELECT JSON_SEARCH(@j, 'one', '"abc"');
--#
-- source: suite/json/t/json_no_table.test:2750
prepare s from "SELECT JSON_SEARCH(@j, 'one', ?)";
--#
-- source: suite/json/t/json_no_table.test:2751
set @x='abc';
--#
-- source: suite/json/t/json_no_table.test:2753
set @x='"abc"';
--#
-- source: suite/json/t/json_no_table.test:2759
SELECT JSON_MERGE_PATCH('[1, 2]', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2760
SELECT JSON_MERGE_PATCH('[1, 2]', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2761
prepare s from "SELECT JSON_MERGE_PATCH('[1, 2]', ?)";
--#
-- source: suite/json/t/json_no_table.test:2762
set @x='xyz';
--#
-- source: suite/json/t/json_no_table.test:2765
set @x='"xyz"';
--#
-- source: suite/json/t/json_no_table.test:2771
SELECT JSON_MERGE_PRESERVE('[1, 2]', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2772
SELECT JSON_MERGE_PRESERVE('[1, 2]', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2773
prepare s from "SELECT JSON_MERGE_PRESERVE('[1, 2]', ?)";
--#
-- source: suite/json/t/json_no_table.test:2782
SELECT JSON_INSERT('{"a" : 1}', '$.b', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2783
SELECT JSON_INSERT('{"a" : 1}', '$.b', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2784
prepare s from "SELECT JSON_INSERT('{""a"" : 1}', '$.b', ?)";
--#
-- source: suite/json/t/json_no_table.test:2792
SELECT JSON_REPLACE('{"a" : 1}', '$.a', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2793
SELECT JSON_REPLACE('{"a" : 1}', '$.a', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2794
prepare s from "SELECT JSON_REPLACE('{""a"" : 1}', '$.a', ?)";
--#
-- source: suite/json/t/json_no_table.test:2802
SELECT JSON_SET('{"a" : 1}', '$.a', 'xyz');
--#
-- source: suite/json/t/json_no_table.test:2803
SELECT JSON_SET('{"a" : 1}', '$.a', '"xyz"');
--#
-- source: suite/json/t/json_no_table.test:2804
prepare s from "SELECT JSON_SET('{""a"" : 1}', '$.a', ?)";
--#
-- source: suite/json/t/json_no_table.test:2846
DO CAST(JSON_PRETTY('') AS SIGNED) + CAST(JSON_PRETTY('') AS SIGNED);
--#
-- source: suite/json/t/json_no_table.test:2848
DO CAST(JSON_PRETTY('') AS SIGNED) - CAST(JSON_PRETTY('') AS SIGNED);
--#
-- source: suite/json/t/json_no_table.test:2850
DO CAST(JSON_PRETTY('') AS SIGNED) * CAST(JSON_PRETTY('') AS SIGNED);
--#
-- source: suite/json/t/json_no_table.test:2852
DO CAST(JSON_PRETTY('') AS SIGNED) / CAST(JSON_PRETTY('') AS SIGNED);
--#
-- source: suite/json/t/json_no_table.test:2854
DO CAST(JSON_PRETTY('') AS SIGNED) % CAST(JSON_PRETTY('') AS SIGNED);
--#
-- source: suite/json/t/json_no_table.test:2861
do nullif((week(json_merge(88,1,'[false,1001892796]' ,8 ))),(0x4622ae3d ));
--#
-- source: suite/json/t/json_no_table.test:2863
do truncate(sum(1),json_pretty((not(1))));
--#
-- source: suite/json/t/json_no_table.test:2865
do ifnull((json_unquote(1)),(json_type(1)));
--#
-- source: suite/json/t/json_no_table.test:2867
do ((json_depth(from_unixtime(1536999222)))<=>(1));
--#
-- source: suite/json/t/json_no_table.test:2869
do ((json_length('key2','key1'))<=>(1));
--#
-- source: suite/json/t/json_no_table.test:2871
do ((1)not in((json_keys(4353)),(current_role())));
--#
-- source: suite/json/t/json_no_table.test:2873
do ((1)<=>(json_length(2,'key2')));
--#
-- source: suite/json/t/json_no_table.test:2875
do aes_decrypt(json_type(1),json_keys('-4*2c*'));
--#
-- source: suite/json/t/json_no_table.test:2877
do ((1)not in ((json_remove(19,'{}')),((not(1)))));
--#
-- source: suite/json/t/json_no_table.test:2879
do ((json_storage_size(1))<=(json_storage_size('')));
--#
-- source: suite/json/t/json_no_table.test:2881
do ((select(95))<=>(json_contains('{ }',' * }* ')));
--#
-- source: suite/json/t/json_no_table.test:2883
do truncate(exp(0xa701c3bc),(not(json_valid('{}'))));
--#
-- source: suite/json/t/json_no_table.test:2885
do ((' ')<=>(json_type(CURRENT_TIMESTAMP)));
--#
-- source: suite/json/t/json_no_table.test:2887
do ((cot(':-%%& 1*'))>>(json_keys('{ }')));
--#
-- source: suite/json/t/json_no_table.test:2889
do ((get_format(datetime,'JIS'))<=>(json_type('key3')));
--#
-- source: suite/json/t/json_no_table.test:2891
do strcmp(json_storage_size('*1'),json_valid(null));
--#
-- source: suite/json/t/json_no_table.test:2893
do sha2((!(json_keys(abs('')))),json_pretty(null));
--#
-- source: suite/json/t/json_no_table.test:2895
do ((period_diff(20259,1872))>((not(('{ }')))));
--#
-- source: suite/json/t/json_no_table.test:2897
do ((exp(4812))>>(year((!((not(degrees(''))))))));
--#
-- source: suite/json/t/json_no_table.test:2899
do pow(json_storage_size(':*'),(!(oct(1))));
--#
-- source: suite/json/t/json_no_table.test:2907
DO IF(JSON_DEPTH(''), JSON_OBJECT(), NULL);
--#
-- source: suite/json/t/json_no_table.test:2914
do if(json_replace(json_object(), '$[0]' ,'false', '$[*]', '{}'),
      42,
      (json_arrayagg("") and rtrim("")) <=> 0
);
--#
-- source: suite/json/t/json_no_table.test:2920
do if(json_replace(json_object(), '$[0]' ,'false', '$[*]', '{}'),
      cast(42 as float),
      (json_arrayagg("") and rtrim("")) <=> 0
);
--#
-- source: suite/json/t/json_no_table.test:2926
do if(json_replace(json_object(), '$[0]' ,'false', '$[*]', '{}'),
      cast(42 as decimal),
      (json_arrayagg("") and rtrim("")) <=> 0
);
--#
-- source: suite/json/t/json_no_table.test:2932
do if(json_replace(json_object(), '$[0]' ,'false', '$[*]', '{}'),
      localtimestamp(6),
      (json_arrayagg("") and rtrim("")) <=> 0
);
--#
-- source: suite/json/t/json_no_table.test:2947
DO NULLIF(NULLIF(JSON_OBJECTAGG('ab',' *. b$_ 7?C **c3'),
                 EXTRACT(MINUTE_MICROSECOND FROM json_storage_size('* .$B7$'))
                ), 1);
--#
-- source: suite/json/t/json_no_table.test:2955
do st_geometryn(st_astext(1, 'axis-order=srid-defined'),
                st_aswkt(least(not(json_arrayagg('aa')), connection_id())));
--#
-- source: suite/json/t/json_no_table.test:2965
do nullif(st_within(
         st_asbinary(st_aswkt(('B ~')) ,'axis-order=long-lat') ,
         st_aswkt('2031-05-29 01:40:44.878673' +
	          interval(!json_arrayagg('')) second_microsecond,
		  'axis-order=long-lat')), connection_id());
--#
-- source: suite/json/t/json_no_table.test:2976
DO 1 IN (JSON_PRETTY(''), ANY_VALUE(JSON_ARRAYAGG('')));
--#
-- source: suite/json/t/json_no_table.test:2990
SELECT CAST(5e36 AS JSON) AS v1, CAST('5e36' AS JSON) AS v2,
       CAST(5.0000000000000004e36 AS JSON) AS v3,
       CAST('5.0000000000000004e36' AS JSON) AS v4;
--#
-- source: suite/json/t/json_no_table.test:3000
DO COALESCE(JSON_SEARCH(JSON_ARRAY('{}', '$[0]', '{}'), 'all',
                        JSON_REMOVE('{}','{"a":1}')
                       )
           );
--#
-- source: suite/json/t/json_perfschema.test:6
SELECT CAST(123 AS JSON);
--#
-- source: suite/json/t/json_perfschema.test:9
SELECT event_name, count_alloc > 0, count_alloc = count_free,
sum_number_of_bytes_alloc > 0,
sum_number_of_bytes_alloc = sum_number_of_bytes_free
FROM performance_schema.memory_summary_global_by_event_name
WHERE event_name = 'memory/sql/JSON';
--#
-- source: suite/json/t/json_prep_stmts.test:6
set @int=123;
--#
-- source: suite/json/t/json_prep_stmts.test:7
set @dec=3.14;
--#
-- source: suite/json/t/json_prep_stmts.test:8
set @flt=3.14E1;
--#
-- source: suite/json/t/json_prep_stmts.test:9
set @intstr='123';
--#
-- source: suite/json/t/json_prep_stmts.test:10
set @quotint='"123"';
--#
-- source: suite/json/t/json_prep_stmts.test:11
set @decstr='3.14';
--#
-- source: suite/json/t/json_prep_stmts.test:12
set @fltstr='3.14E1';
--#
-- source: suite/json/t/json_prep_stmts.test:13
set @strstr='xyz';
--#
-- source: suite/json/t/json_prep_stmts.test:14
set @quotstr='"xyz"';
--#
-- source: suite/json/t/json_prep_stmts.test:15
set @ts='2010-12-01 18:44:25';
--#
-- source: suite/json/t/json_prep_stmts.test:16
set @null=null;
--#
-- source: suite/json/t/json_prep_stmts.test:17
set @json='{"int" : 123, "dec" : 3.14, "flt" : 3.14E1, "str" : "xyz", "array" : [1, 2, 4]}';
--#
-- source: suite/json/t/json_prep_stmts.test:23
prepare ps_insert from 'insert into t1 values (?)';
--#
-- source: suite/json/t/json_prep_stmts.test:24
prepare ps_insert_cast from 'insert into t1 values (cast(? as json))';
--#
-- source: suite/json/t/json_prep_stmts.test:32
execute ps_insert_cast using @int;
--#
-- source: suite/json/t/json_prep_stmts.test:35
execute ps_insert using @int;
--#
-- source: suite/json/t/json_prep_stmts.test:40
execute ps_insert_cast using @dec;
--#
-- source: suite/json/t/json_prep_stmts.test:43
execute ps_insert using @dec;
--#
-- source: suite/json/t/json_prep_stmts.test:48
execute ps_insert_cast using @flt;
--#
-- source: suite/json/t/json_prep_stmts.test:51
execute ps_insert using @flt;
--#
-- source: suite/json/t/json_prep_stmts.test:56
execute ps_insert_cast using @intstr;
--#
-- source: suite/json/t/json_prep_stmts.test:58
execute ps_insert using @intstr;
--#
-- source: suite/json/t/json_prep_stmts.test:63
execute ps_insert_cast using @decstr;
--#
-- source: suite/json/t/json_prep_stmts.test:65
execute ps_insert using @decstr;
--#
-- source: suite/json/t/json_prep_stmts.test:70
execute ps_insert_cast using @fltstr;
--#
-- source: suite/json/t/json_prep_stmts.test:72
execute ps_insert using @fltstr;
--#
-- source: suite/json/t/json_prep_stmts.test:78
execute ps_insert_cast using @strstr;
--#
-- source: suite/json/t/json_prep_stmts.test:81
execute ps_insert using @strstr;
--#
-- source: suite/json/t/json_prep_stmts.test:86
execute ps_insert_cast using @quotstr;
--#
-- source: suite/json/t/json_prep_stmts.test:88
execute ps_insert using @quotstr;
--#
-- source: suite/json/t/json_prep_stmts.test:94
execute ps_insert_cast using @ts;
--#
-- source: suite/json/t/json_prep_stmts.test:97
execute ps_insert using @ts;
--#
-- source: suite/json/t/json_prep_stmts.test:101
execute ps_insert_cast using @null;
--#
-- source: suite/json/t/json_prep_stmts.test:103
execute ps_insert using @null;
--#
-- source: suite/json/t/json_prep_stmts.test:107
execute ps_insert_cast using @json;
--#
-- source: suite/json/t/json_prep_stmts.test:109
execute ps_insert using @json;
--#
-- source: suite/json/t/json_prep_stmts.test:111
DEALLOCATE PREPARE ps_insert_cast;
--#
-- source: suite/json/t/json_prep_stmts.test:112
DEALLOCATE PREPARE ps_insert;
--#
-- source: suite/json/t/json_prep_stmts.test:119
prepare ps_get_int from "select * from t1 where json_extract(j, '$.int') = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:120
prepare ps_get_dec from "select * from t1 where json_extract(j, '$.dec') = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:121
prepare ps_get_flt from "select * from t1 where json_extract(j, '$.flt') = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:122
prepare ps_get_str from "select * from t1 where json_extract(j, '$.str') = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:124
execute ps_get_int using @int;
--#
-- source: suite/json/t/json_prep_stmts.test:125
execute ps_get_int using @intstr;
--#
-- source: suite/json/t/json_prep_stmts.test:126
execute ps_get_dec using @dec;
--#
-- source: suite/json/t/json_prep_stmts.test:128
execute ps_get_dec using @decstr;
--#
-- source: suite/json/t/json_prep_stmts.test:129
execute ps_get_flt using @flt;
--#
-- source: suite/json/t/json_prep_stmts.test:130
execute ps_get_flt using @fltstr;
--#
-- source: suite/json/t/json_prep_stmts.test:131
execute ps_get_str using @strstr;
--#
-- source: suite/json/t/json_prep_stmts.test:132
execute ps_get_str using @quotstr;
--#
-- source: suite/json/t/json_prep_stmts.test:134
DEALLOCATE PREPARE ps_get_int;
--#
-- source: suite/json/t/json_prep_stmts.test:135
DEALLOCATE PREPARE ps_get_flt;
--#
-- source: suite/json/t/json_prep_stmts.test:136
DEALLOCATE PREPARE ps_get_dec;
--#
-- source: suite/json/t/json_prep_stmts.test:137
DEALLOCATE PREPARE ps_get_str;
--#
-- source: suite/json/t/json_prep_stmts.test:141
prepare ps_get_int from "select * from t1 where j->'$.int' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:142
prepare ps_get_dec from "select * from t1 where j->'$.dec' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:143
prepare ps_get_flt from "select * from t1 where j->'$.flt' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:144
prepare ps_get_str from "select * from t1 where j->'$.str' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:152
execute ps_get_str using @intstr;
--#
-- source: suite/json/t/json_prep_stmts.test:166
prepare ps_get_int from "select * from t1 where j->>'$.int' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:167
prepare ps_get_dec from "select * from t1 where j->>'$.dec' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:168
prepare ps_get_flt from "select * from t1 where j->>'$.flt' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:169
prepare ps_get_str from "select * from t1 where j->>'$.str' = ?";
--#
-- source: suite/json/t/json_prep_stmts.test:189
PREPARE ps FROM 'SELECT CAST(? AS JSON)';
--#
-- source: suite/json/t/json_prep_stmts.test:190
EXECUTE ps USING @undefined_variable;
--#
-- source: suite/json/t/json_prep_stmts.test:191
SET @var = '{"a" : 1}';
--#
-- source: suite/json/t/json_prep_stmts.test:192
EXECUTE ps USING @var;
--#
-- source: suite/json/t/json_prep_stmts.test:199
INSERT INTO t VALUES (0),(1),(2);
--#
-- source: suite/json/t/json_prep_stmts.test:200
PREPARE s FROM 'SELECT * FROM t WHERE JSON_LENGTH(?, a BETWEEN ? AND ?)';
--#
-- source: suite/json/t/json_prep_stmts.test:201
EXECUTE s USING @undefined_variable, @undefined_variable, @undefined_variable;
--#
-- source: suite/json/t/json_prep_stmts.test:209
PREPARE ps FROM 'SELECT CAST(''"123"'' AS JSON) = JSON_EXTRACT(?, ''$'')';
--#
-- source: suite/json/t/json_prep_stmts.test:210
EXECUTE ps USING @intstr;
--#
-- source: suite/json/t/json_prep_stmts.test:211
EXECUTE ps USING @quotint;
--#
-- source: suite/json/t/json_prep_stmts.test:214
PREPARE ps FROM 'SELECT CAST(''"123"'' AS JSON) IN (?, ?)';
--#
-- source: suite/json/t/json_prep_stmts.test:215
EXECUTE ps USING @intstr, @intstr;
--#
-- source: suite/json/t/json_prep_stmts.test:216
EXECUTE ps USING @quotint, @quotint;
--#
-- source: suite/json/t/json_schema.test:2
SELECT JSON_SCHEMA_VALID(NULL, NULL);
--#
-- source: suite/json/t/json_schema.test:3
SELECT JSON_SCHEMA_VALID('{}', NULL);
--#
-- source: suite/json/t/json_schema.test:4
SELECT JSON_SCHEMA_VALID(NULL, '{}');
--#
-- source: suite/json/t/json_schema.test:11
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "latitude": {
      "type": "number",
      "minimum": 63
    },
    "longitude": {
      "type": "number"
    }
  },
  "required": ["latitude", "longitude"]
}','{
  "latitude": 63.444697,
  "longitude": 10.445118
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:28
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "latitude": {
      "type": "number",
      "minimum": 63
    },
    "longitude": {
      "type": "number"
    }
  },
  "required": ["latitude", "longitude"]
}','{
  "longitude": 10.445118
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:44
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "latitude": {
      "type": "number",
      "minimum": 63
    },
    "longitude": {
      "type": "number"
    }
  },
  "required": ["latitude", "longitude"]
}','{
  "latitude": 62,
  "longitude": 10.445118
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:61
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "8"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:73
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "4"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:86
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": { "$ref": "http://example.com" }
}','
{
  "latitude": 63.444697
}') AS invalid;
--#
-- source: suite/json/t/json_schema.test:95
SELECT JSON_SCHEMA_VALID(repeat('[', 100000), json_object());
--#
-- source: suite/json/t/json_schema.test:98
SELECT JSON_SCHEMA_VALID(json_object(), repeat('[', 100000));
--#
-- source: suite/json/t/json_schema.test:101
CREATE TABLE t1 (
  geometry JSON,
  CHECK(JSON_SCHEMA_VALID('{
      "type": "object",
      "properties": {
        "latitude": {
          "type": "number",
          "minimum": -90,
          "maximum": 90
        },
        "longitude": {
          "type": "number",
          "minimum": -180,
          "maximum": 180
        }
      },
      "required": ["latitude", "longitude"]
    }', geometry)
  )
);
--#
-- source: suite/json/t/json_schema.test:122
INSERT INTO t1 VALUES ('{"latitude": 0, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:123
INSERT INTO t1 VALUES ('{"latitude": -90, "longitude": -180}');
--#
-- source: suite/json/t/json_schema.test:124
INSERT INTO t1 VALUES ('{"latitude": 90, "longitude": 180}');
--#
-- source: suite/json/t/json_schema.test:126
SELECT geometry FROM t1;
--#
-- source: suite/json/t/json_schema.test:129
INSERT INTO t1  VALUES ('{"latitude": 0}');
--#
-- source: suite/json/t/json_schema.test:131
INSERT INTO t1 VALUES ('{"latitude": 181, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:137
SELECT JSON_SCHEMA_VALID();
--#
-- source: suite/json/t/json_schema.test:140
SELECT JSON_SCHEMA_VALID(NULL);
--#
-- source: suite/json/t/json_schema.test:143
SELECT JSON_SCHEMA_VALID(NULL, NULL, NULL);
--#
-- source: suite/json/t/json_schema.test:146
SET @invalid_json = '{"foo": "bar"';
--#
-- source: suite/json/t/json_schema.test:147
SET @valid_json = '{}';
--#
-- source: suite/json/t/json_schema.test:149
SELECT JSON_SCHEMA_VALID(@valid_json, @valid_json) AS should_be_true;
--#
-- source: suite/json/t/json_schema.test:152
SELECT JSON_SCHEMA_VALID(@invalid_json, @valid_json);
--#
-- source: suite/json/t/json_schema.test:155
SELECT JSON_SCHEMA_VALID(@valid_json, @invalid_json);
--#
-- source: suite/json/t/json_schema.test:158
SELECT JSON_SCHEMA_VALID(@invalid_json, @invalid_json);
--#
-- source: suite/json/t/json_schema.test:162
SELECT JSON_SCHEMA_VALID('{"type":"string","pattern":"("}', '"abc"') AS should_be_true;
--#
-- source: suite/json/t/json_schema.test:164
SELECT JSON_SCHEMA_VALID('{"type":"string","pattern":"[asdf@123"}', '"abc"') AS should_be_true;
--#
-- source: suite/json/t/json_schema.test:167
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "a8"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:179
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]"
    }
  }
}','{
  "a_string": "a8"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:191
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]"
    }
  }
}','{
  "a_string": "8a"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:203
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "[5-9]$"
    }
  }
}','{
  "a_string": "8a"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:215
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]$"
    }
  }
}','{
  "a_string": "8"
}') AS should_be_valid;
--#
-- source: suite/json/t/json_schema.test:227
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]$"
    }
  }
}','{
  "a_string": "a8"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:239
SELECT JSON_SCHEMA_VALID('{
  "type": "object",
  "properties": {
    "a_string": {
      "type": "string",
      "pattern": "^[5-9]$"
    }
  }
}','{
  "a_string": "8a"
}') AS should_be_invalid;
--#
-- source: suite/json/t/json_schema.test:255
SELECT JSON_SCHEMA_VALID('[]', '{}');
--#
-- source: suite/json/t/json_schema.test:258
SELECT JSON_SCHEMA_VALID(CAST('test' AS JSON), '{}');
--#
-- source: suite/json/t/json_schema.test:260
SELECT JSON_SCHEMA_VALID('{"type":"object"}', '{');
--#
-- source: suite/json/t/json_schema.test:267
INSERT INTO t1 VALUES ('[]');
--#
-- source: suite/json/t/json_schema.test:271
SELECT JSON_SCHEMA_VALID(NULL, col1) FROM t1;
--#
-- source: suite/json/t/json_schema.test:274
SELECT JSON_SCHEMA_VALID('{"type":"object"}', col1) AS valid FROM t1;
--#
-- source: suite/json/t/json_schema.test:278
SELECT JSON_SCHEMA_VALID(JSON_DEPTH(col1), col1) FROM t1;
--#
-- source: suite/json/t/json_schema.test:280
SELECT JSON_SCHEMA_VALID('{"type":"object"}', JSON_DEPTH(col1)) FROM t1;
--#
-- source: suite/json/t/json_schema.test:282
SELECT JSON_SCHEMA_VALID(123, col1) FROM t1;
--#
-- source: suite/json/t/json_schema.test:288
INSERT INTO t1 VALUES ('{"type":"object"}');
--#
-- source: suite/json/t/json_schema.test:289
INSERT INTO t1 VALUES ('{"type":"array"}');
--#
-- source: suite/json/t/json_schema.test:291
INSERT INTO t1 VALUES ('{"type":"string"}');
--#
-- source: suite/json/t/json_schema.test:294
SELECT JSON_SCHEMA_VALID(col1, NULL) FROM t1;
--#
-- source: suite/json/t/json_schema.test:297
SELECT JSON_SCHEMA_VALID(col1, '[]') AS valid FROM t1;
--#
-- source: suite/json/t/json_schema.test:301
CREATE TABLE t1(s VARCHAR(100), d VARCHAR(100));
--#
-- source: suite/json/t/json_schema.test:303
INSERT INTO t1 VALUES('{"type":"object"}', '{');
--#
-- source: suite/json/t/json_schema.test:305
SELECT JSON_SCHEMA_VALID(s, d) FROM t1;
--#
-- source: suite/json/t/json_schema.test:307
UPDATE t1 SET s = '{', d = '{}';
--#
-- source: suite/json/t/json_schema.test:314
PREPARE stmt FROM 'SELECT JSON_SCHEMA_VALID(?, ''{}'') FROM DUAL';
--#
-- source: suite/json/t/json_schema.test:315
SET @json_schema = '{"type":"object"}';
--#
-- source: suite/json/t/json_schema.test:317
EXECUTE stmt USING @json_schema;
--#
-- source: suite/json/t/json_schema.test:318
EXECUTE stmt USING @null;
--#
-- source: suite/json/t/json_schema.test:325
SELECT JSON_SCHEMA_VALID(CAST('NULL' AS JSON), CAST('NULL' AS JSON));
--#
-- source: suite/json/t/json_schema.test:329
SELECT JSON_SCHEMA_VALID(JSON_OBJECT(), 123);
--#
-- source: suite/json/t/json_schema.test:331
SELECT JSON_SCHEMA_VALID(JSON_OBJECT(), POINT(1, 1));
--#
-- source: suite/json/t/json_schema.test:333
SELECT JSON_SCHEMA_VALID(JSON_OBJECT(), true);
--#
-- source: suite/json/t/json_schema.test:336
SELECT JSON_SCHEMA_VALID(123, JSON_OBJECT());
--#
-- source: suite/json/t/json_schema.test:338
SELECT JSON_SCHEMA_VALID(POINT(1, 1), JSON_OBJECT());
--#
-- source: suite/json/t/json_schema.test:340
SELECT JSON_SCHEMA_VALID(true, JSON_OBJECT());
--#
-- source: suite/json/t/json_schema.test:347
CREATE TABLE t1 (pk INT PRIMARY KEY, j JSON);
--#
-- source: suite/json/t/json_schema.test:348
INSERT INTO t1 VALUES (1, '{"key": "foobar"}' );
--#
-- source: suite/json/t/json_schema.test:349
SELECT JSON_SCHEMA_VALID(j, j) FROM t1 WHERE pk = 1;
--#
-- source: suite/json/t/json_schema.test:350
SELECT JSON_SCHEMA_VALID(t2.j, t2.j)
FROM t1, (SELECT * FROM t1 WHERE pk = 1) t2;
--#
-- source: suite/json/t/json_schema.test:358
CREATE TABLE t1 (id INT,
  geometry JSON,
  CHECK(JSON_SCHEMA_VALID('{
      "type": "object",
      "properties": {
        "latitude": {
          "type": "number",
          "minimum": -90,
          "maximum": 90
        },
        "longitude": {
          "type": "number",
          "minimum": -180,
          "maximum": 180
        }
      },
      "required": ["latitude", "longitude"]
    }', geometry)
  )
);
--#
-- source: suite/json/t/json_schema.test:387
INSERT INTO t1 VALUES (1, '{"latitude": 0}');
--#
-- source: suite/json/t/json_schema.test:390
SELECT @p1, @p2;
--#
-- source: suite/json/t/json_schema.test:394
INSERT INTO t1 VALUES (1, '{"latitude": 181, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:402
INSERT INTO t1 VALUES (1, '{"latitude": 0, "longitude": 0}'),
                      (2, '{"latitude": -90, "longitude": -180}'),
                      (3, '{"latitude": 181, "longitude": 0}'),
                      (4, '{"latitude": 90, "longitude": 180}');
--#
-- source: suite/json/t/json_schema.test:410
INSERT INTO t1 VALUES (1, '{"latitude": 0, "longitude": 0}'),
                      (2, '{"latitude": -90, "longitude": -180}'),
                      (3, '{"latitude": 90, "longitude": 180}');
--#
-- source: suite/json/t/json_schema.test:416
UPDATE t1 SET geometry = '{"latitude": 90}';
--#
-- source: suite/json/t/json_schema.test:423
UPDATE t1 SET geometry = '{"latitude": 181, "longitude": 0}';
--#
-- source: suite/json/t/json_schema.test:431
UPDATE t1 SET geometry = IF (id = 3, '{"latitude": 181, "longitude": 0}',
                                     '{"latitude": 90, "longitude": 0}');
--#
-- source: suite/json/t/json_schema.test:440
CREATE TABLE t1 (id INT AUTO_INCREMENT PRIMARY KEY);
--#
-- source: suite/json/t/json_schema.test:475
INSERT INTO t1 ( jcol1 ) VALUES ('{"id": 2, "name": "shiva", "price": 1 }');
--#
-- source: suite/json/t/json_schema.test:490
INSERT INTO t1 ( jcol3 ) VALUES ('{"id": 3, "$ref": "http://example.com"}');
--#
-- source: suite/json/t/json_schema.test:498
CREATE TABLE t(j JSON, g GEOMETRY);
--#
-- source: suite/json/t/json_schema.test:500
PREPARE ps FROM 'SELECT * FROM t WHERE JSON_SCHEMA_VALID(j, g)';
--#
-- source: suite/json/t/json_schema.test:502
PREPARE ps FROM 'SELECT * FROM t WHERE JSON_SCHEMA_VALID(g, j)';
--#
-- source: suite/json/t/json_schema_validation_report.test:2
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL, NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:3
SELECT JSON_SCHEMA_VALIDATION_REPORT(JSON_OBJECT(), NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:4
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL, JSON_OBJECT());
--#
-- source: suite/json/t/json_schema_validation_report.test:7
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "object"}', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:8
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "array"}', '[]');
--#
-- source: suite/json/t/json_schema_validation_report.test:11
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "object"}', '[]');
--#
-- source: suite/json/t/json_schema_validation_report.test:12
SELECT JSON_SCHEMA_VALIDATION_REPORT('{
  "type": "object",
  "properties": {
    "geometry": {
      "type": "object",
      "properties": {
        "latitude": {
          "minimum": -90
        }
      }
    }
 }
}',
'{
  "geometry": {
    "longitude": -90,
    "latitude": -180
  }
}');
--#
-- source: suite/json/t/json_schema_validation_report.test:33
SELECT JSON_SCHEMA_VALIDATION_REPORT('{"type": "object-object"}', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:37
SELECT JSON_SCHEMA_VALIDATION_REPORT(POINT(1, 1), '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:39
SELECT JSON_SCHEMA_VALIDATION_REPORT('{ bar', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:43
SELECT JSON_SCHEMA_VALIDATION_REPORT('[]', '{}');
--#
-- source: suite/json/t/json_schema_validation_report.test:47
SELECT JSON_SCHEMA_VALIDATION_REPORT('{}', POINT(1, 1));
--#
-- source: suite/json/t/json_schema_validation_report.test:49
SELECT JSON_SCHEMA_VALIDATION_REPORT('{}', '{ bar');
--#
-- source: suite/json/t/json_schema_validation_report.test:53
SELECT JSON_SCHEMA_VALIDATION_REPORT();
--#
-- source: suite/json/t/json_schema_validation_report.test:55
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:57
SELECT JSON_SCHEMA_VALIDATION_REPORT(NULL, NULL, NULL);
--#
-- source: suite/json/t/json_schema_validation_report.test:62
PREPARE stmt FROM 'SELECT JSON_SCHEMA_VALIDATION_REPORT(?, ''{}'') FROM DUAL';
--#
-- source: suite/json/t/json_schema_validation_report.test:76
SELECT JSON_SCHEMA_VALIDATION_REPORT(j, j) FROM t1 WHERE pk = 1;
--#
-- source: suite/json/t/json_schema_validation_report.test:77
SELECT JSON_SCHEMA_VALIDATION_REPORT(t2.j, t2.j)
FROM t1, (SELECT * FROM t1 WHERE pk = 1) t2;
--#
-- source: suite/json/t/json_schema_validation_report.test:87
PREPARE ps FROM 'SELECT * FROM t WHERE JSON_SCHEMA_VALIDATION_REPORT(j, g)';
--#
-- source: suite/json/t/json_schema_validation_report.test:89
PREPARE ps FROM 'SELECT * FROM t WHERE JSON_SCHEMA_VALIDATION_REPORT(g, j)';
--#
-- source: suite/json/t/json_schema_validation_report.test:97
SELECT JSON_ARRAY(JSON_SCHEMA_VALIDATION_REPORT('{}', '{'), 1);
--#
-- source: suite/json/t/json_schema_validation_report.test:99
SELECT JSON_ARRAY(JSON_SCHEMA_VALIDATION_REPORT('{}', CAST('{' AS JSON)), 1);
--#
-- source: suite/json/t/json_schema_validation_report.test:101
SELECT JSON_ARRAY(JSON_SCHEMA_VALIDATION_REPORT(
                  CAST(CONCAT('{', RAND()) AS JSON), '{}'), 1);
--#
-- source: suite/json/t/json_table.test:8
json_table(
    '[{"a":"3"},{"a":2},{"b":1},{"a":0}]',
    '$[*]' columns (id for ordinality,
             jpath varchar(100) path '$.a',
             jexst int exists path '$.b')
  ) as tt;
--#
-- source: suite/json/t/json_table.test:29
json_table(
    '[{"x":"3"},{"a":2},{"b":1},{"a":0},{"a":[1,2]}]',
    '$[*]' columns (id for ordinality,
             jpath varchar(100) path '$.a'
                default '33' on empty
                default '66' on error,
             jsn_path json path '$.a' default '{"x":33}' on empty,
             jexst int exists path '$.b')
  ) as tt;
--#
-- source: suite/json/t/json_table.test:42
json_table(
    '[{"a":"3"},{"a":2},{"b":1},{"a":0.33},{"a":"asd"}]',
    '$[*]' columns (id for ordinality,
             jpath_i int path '$.a'
                default '33' on empty
                default '66' on error,
             jpath_r real path '$.a'
                default '33.3' on empty
                default '77.7' on error,
             jsn_path json path '$.a' default '{"x":33}' on empty,
             jexst int exists path '$.b')
  ) as tt;
--#
-- source: suite/json/t/json_table.test:80
json_table(
    '[{"a":"3"},{"a":2},{"b":1},{"a":0}]',
    '$[*]' columns (id for ordinality,
             jpath varchar(100) path '$.a',
             json_path json path '$.a',
             jexst int exists path '$.b')
  ) as tt
  where id = 3;
--#
-- source: suite/json/t/json_table.test:152
json_table(
    '[
      {"a":"3", "n": { "l": 1}},
      {"a":2, "n": { "l": 1}},
      {"b":1, "n": { "l": 1}},
      {"a":0, "n": { "l": 1}}
    ]',
    '$[*]' columns (
      id for ordinality,
      jpath varchar(100) path '$.a',
      jexst int exists path '$.b',
      nested path '$.n' columns (
        id_n for ordinality,
        jpath_n varchar(50) path '$.l')
    )
  ) as tt;
--#
-- source: suite/json/t/json_table.test:177
json_table(
    '[
      {"a":2, "n": [{ "l": 1}, {"l": 11}]},
      {"a":1, "n": [{ "l": 2}, {"l": 22}]}
    ]',
    '$[*]' columns (
      id for ordinality,
      jpath varchar(50) path '$.a',
      nested path '$.n[*]' columns (
        id_n for ordinality,
        jpath_n varchar(50) path '$.l'),
      nested path '$.n[*]' columns (
        id_m for ordinality,
        jpath_m varchar(50) path '$.l')
    )
  ) as tt;
--#
-- source: suite/json/t/json_table.test:235
'[
    {"a":"3", "n": [ {"ll":["b1","b2","b3"]}, {"ll": ["a1","a2"]},
    {"ll":["c"]} ]},
    {"a":2, "n": [{"ll":[1,11,111]},{"ll":[2]}]},
    {"b":1, "n": [{"ll":["zzz"]}]},
    {"a":0, "n": [{"ll":[0.1,0.01]}, {"ll":[0.02,0.002,0.0002]}]}
    ]',
  '$[*]' columns (
    id1 for ordinality,
    jpath varchar(100) path '$.a',
    jexst int exists path '$.b',
    nested path '$.n[*]' columns (
      id2 for ordinality,
      nested path '$.ll[*]' columns (
        id3 for ordinality,
        jpath_3 varchar(50) path '$')
      ),
    nested path '$.n[*]' columns (
      id4 for ordinality,
      jpath_4 json path '$')
    )
  ) as tt;
--#
-- source: suite/json/t/json_table.test:291
CREATE TABLE jt( i JSON );
--#
-- source: suite/json/t/json_table.test:363
CREATE TABLE t1(id int, jd JSON);
--#
-- source: suite/json/t/json_table.test:364
INSERT INTO t1 values (1, '[1,3,5]'),(2,'[2,4,6]');
--#
-- source: suite/json/t/json_table.test:443
SELECT * FROM
  JSON_TABLE('{}', '$' COLUMNS (x INT PATH '$.x' DEFAULT NULL ON EMPTY)) jt;
--#
-- source: suite/json/t/json_table.test:446
SELECT * FROM
  JSON_TABLE('{}', '$' COLUMNS (x INT PATH '$.x' DEFAULT NULL ON ERROR)) jt;
--#
-- source: suite/json/t/json_table.test:519
CREATE TABLE t1 (j JSON);
--#
-- source: suite/json/t/json_table.test:526
PREPARE STMT FROM 
  "SELECT * FROM   JSON_TABLE(
    \'[{\"a\":\"3\"},{\"a\":2},{\"b\":1},{\"a\":0}]\',
    \'$[*]\' COLUMNS (id
      FOR ORDINALITY,
      jpath VARCHAR(100) PATH \'$.a\',
      jexst INT EXISTS PATH \'$.b\')
    ) as tt";
--#
-- source: suite/json/t/json_table.test:534
EXECUTE STMT;
--#
-- source: suite/json/t/json_table.test:541
CREATE TABLE t1 (id INT, jc JSON);
--#
-- source: suite/json/t/json_table.test:608
INSERT INTO t1 VALUES(1,"1"),(2,"4"),(3,"3");
--#
-- source: suite/json/t/json_table.test:628
set @save_mem_se= @@internal_tmp_mem_storage_engine;
--#
-- source: suite/json/t/json_table.test:629
set @@internal_tmp_mem_storage_engine=MEMORY;
--#
-- source: suite/json/t/json_table.test:632
set @@max_heap_table_size= 16384;
--#
-- source: suite/json/t/json_table.test:646
SHOW STATUS LIKE '%tmp%';
--#
-- source: suite/json/t/json_table.test:648
set @@internal_tmp_mem_storage_engine= @save_mem_se;
--#
-- source: suite/json/t/json_table.test:792
CREATE TABLE t1(jd JSON);
--#
-- source: suite/json/t/json_table.test:793
INSERT INTO t1 VALUES('["asdf"]'),('["ghjk"]');
--#
-- source: suite/json/t/json_table.test:808
DELETE JSON_TABLE(t1.c1,'$[*]' COLUMNS (a INT PATH '$.a')) AS jt1
  FROM t1;
--#
-- source: suite/json/t/json_table.test:811
DELETE t1, JSON_TABLE(t1.c1,'$[*]' COLUMNS (a INT PATH '$.a')) AS jt1
  USING t1;
--#
-- source: suite/json/t/json_table.test:830
CREATE TABLE j1(j JSON);
--#
-- source: suite/json/t/json_table.test:831
INSERT INTO j1 VALUES('[1,2,3]'),('[1,2,4]');
--#
-- source: suite/json/t/json_table.test:835
DROP TABLE j1;
--#
-- source: suite/json/t/json_table.test:842
PREPARE stmt FROM "SELECT alias1.i AS field1 FROM (
  t1 AS alias1,
  (SELECT   * FROM
    JSON_TABLE ('[1,2,3]' ,
                '$[*]' COLUMNS (`col_varchar` FOR ORDINALITY)) AS SQ1_alias1
  ) AS alias2 )";
--#
-- source: suite/json/t/json_table.test:877
CREATE TABLE t1(c VARCHAR(10)) ENGINE=MEMORY;
--#
-- source: suite/json/t/json_table.test:878
INSERT INTO t1 VALUES('fiheife');
--#
-- source: suite/json/t/json_table.test:887
PREPARE stmt FROM 
  "SELECT * FROM JSON_TABLE ( '[1,2]', '$[*]' 
    COLUMNS (jtcol1 JSON PATH '$.*')) AS alias2";
--#
-- source: suite/json/t/json_table.test:898
SET @myjson = '{"k": 42}';
--#
-- source: suite/json/t/json_table.test:901
CREATE TABLE t1(
  txt TEXT, ty TINYTEXT, tm MEDIUMTEXT, tl LONGTEXT);
--#
-- source: suite/json/t/json_table.test:903
INSERT INTO t1 values (
  '{"k": "text"}','{"k": "tinytext"}','{"k": "mediumtext"}','{"k": "longtext"}');
--#
-- source: suite/json/t/json_table.test:958
PREPARE stmt FROM "SELECT * FROM
  JSON_TABLE('{\"a\":1}','$' COLUMNS (c1 CHAR(20) PATH '$.b' ERROR ON EMPTY)) jt";
--#
-- source: suite/json/t/json_table.test:970
INSERT INTO t1 VALUES(1),(2),(3),(4),(5),(6),(7);
--#
-- source: suite/json/t/json_table.test:972
PREPARE stmt FROM "SELECT * FROM  t1 AS alias1  LEFT  JOIN t1 AS alias2
LEFT  JOIN JSON_TABLE('[1,2,3]', '$[*]' COLUMNS (i FOR ORDINALITY )) AS
alias3 ON  alias2 . `i` =  alias3 . `i`  ON  alias1 . `i` =  alias2 . `i`";
--#
-- source: suite/json/t/json_table.test:985
CREATE TABLE t1 (
  col_varchar_key varchar(1) DEFAULT NULL
) ENGINE=InnoDB;
--#
-- source: suite/json/t/json_table.test:989
INSERT INTO t1 VALUES(1),(4);
--#
-- source: suite/json/t/json_table.test:1016
CREATE TABLE t(x int, y int);
--#
-- source: suite/json/t/json_table.test:1017
INSERT INTO t(x) VALUES (1);
--#
-- source: suite/json/t/json_table.test:1026
CREATE TABLE t1(id INT, f1 JSON);
--#
-- source: suite/json/t/json_table.test:1027
INSERT INTO t1 VALUES (1, '{\"1\": 1}'), (2, '{\"1\": 2}'), (3, '{\"1\": 3}'),
(4, '{\"1\": 4}'), (5, '{\"1\": 5}'), (6, '{\"1\": 6}');
--#
-- source: suite/json/t/json_table.test:1062
CREATE TABLE t (j JSON);
--#
-- source: suite/json/t/json_table.test:1063
INSERT INTO t VALUES
('[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]'),
('[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17]');
--#
-- source: suite/json/t/json_table.test:1067
PREPARE ps FROM
'SELECT COUNT(*) FROM t, JSON_TABLE(j, ''$[*]'' COLUMNS (i INT PATH ''$'')) AS jt';
--#
-- source: suite/json/t/json_table.test:1087
CREATE TABLE t2 (j JSON);
--#
-- source: suite/json/t/json_table.test:1088
INSERT INTO t2 (j) VALUES ('[1,2,3]');
--#
-- source: suite/json/t/json_table.test:1101
CREATE VIEW v2 AS SELECT * FROM t1 LIMIT 2;
--#
-- source: suite/json/t/json_table.test:1132
SHOW CREATE VIEW test.v;
--#
-- source: suite/json/t/json_table.test:1133
SELECT * FROM test.v;
--#
-- source: suite/json/t/json_table.test:1134
DROP VIEW test.v;
--#
-- source: suite/json/t/json_table.test:1143
CREATE TABLE t1 (col1 VARCHAR(255) CHARACTER SET ucs2,
                 col2 VARCHAR(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_as_cs);
--#
-- source: suite/json/t/json_table.test:1147
ANALYZE TABLE t1 UPDATE HISTOGRAM ON col1, col2;
--#
-- source: suite/json/t/json_table.test:1168
CREATE TABLE t1 (c JSON);
--#
-- source: suite/json/t/json_table.test:1169
INSERT INTO t1 VALUES('[1,2,3]');
--#
-- source: suite/json/t/json_table.test:1172
GRANT SELECT ON db2.t1 TO user1@localhost;
--#
-- source: suite/json/t/json_table.test:1177
SELECT t1.c FROM t1;
--#
-- source: suite/json/t/json_table.test:1238
SELECT * FROM foo.v;
--#
-- source: suite/json/t/json_table.test:1249
GRANT EXECUTE ON foo.* TO foo@localhost;
--#
-- source: suite/json/t/json_table.test:1263
GRANT EXECUTE ON my_schema.* TO foo@localhost;
--#
-- source: suite/json/t/json_table.test:1280
DROP SCHEMA my_schema;
--#
-- source: suite/json/t/json_table.test:1311
SET @@SESSION.character_set_connection = ascii;
--#
-- source: suite/json/t/json_table.test:1318
SET @@SESSION.collation_connection = latin1_bin;
--#
-- source: suite/json/t/json_table.test:1327
SET @@SESSION.character_set_connection = DEFAULT;
--#
-- source: suite/json/t/json_table.test:1338
SELECT FN_COUNT_ROWS('[1, 2]') CNT;
--#
-- source: suite/json/t/json_table.test:1339
SELECT FN_COUNT_ROWS('[1, 2, 3]') CNT;
--#
-- source: suite/json/t/json_table.test:1340
SELECT FN_COUNT_ROWS('[1, 2, 3, 4]') CNT;
--#
-- source: suite/json/t/json_table.test:1342
DROP FUNCTION FN_COUNT_ROWS;
--#
-- source: suite/json/t/json_table.test:1379
CREATE TABLE t (id INT PRIMARY KEY, j JSON);
--#
-- source: suite/json/t/json_table.test:1380
INSERT INTO t VALUES (1, '{"x":1}');
--#
-- source: suite/json/t/json_table.test:1406
CREATE TABLE t(id INT, a TINYINT, b VARCHAR(3), c DATE, d DECIMAL);
--#
-- source: suite/json/t/json_table.test:1438
SELECT VIEW_DEFINITION FROM INFORMATION_SCHEMA.VIEWS
  WHERE TABLE_SCHEMA = 'test' AND TABLE_NAME = 'v';
--#
-- source: suite/json/t/json_table.test:1479
SELECT x, y, z, COLLATION(x) c_x, COLLATION(y) c_y, COLLATION(z) c_z FROM v;
--#
-- source: suite/json/t/json_table.test:1556
CREATE TABLE t (c0 INT PRIMARY KEY);
--#
-- source: suite/json/t/json_table.test:1578
CREATE TABLE t(txt LONGTEXT);
--#
-- source: suite/json/t/json_table.test:1579
INSERT INTO t VALUES ('[1]'), ('[2]'), ('[3]');
--#
-- source: suite/json/t/json_value.test:14
SELECT JSON_VALUE('{"data": "asdf"}', '$.data') v;
--#
-- source: suite/json/t/json_value.test:15
SELECT JSON_VALUE('{"data": 123.45}', '$.data') v;
--#
-- source: suite/json/t/json_value.test:75
SELECT JSON_VALUE('{}', '$.x' DEFAULT NULL ON EMPTY);
--#
-- source: suite/json/t/json_value.test:77
SELECT JSON_VALUE('{}', '$.x' DEFAULT NULL ON ERROR);
--#
-- source: suite/json/t/json_value.test:79
SELECT JSON_VALUE(1, '$');
--#
-- source: suite/json/t/json_value.test:81
SELECT JSON_VALUE(CAST('[]' AS BINARY), '$');
--#
-- source: suite/json/t/json_value.test:85
SELECT JSON_VALUE('[1,2,3]', '$') v;
--#
-- source: suite/json/t/json_value.test:86
SELECT JSON_VALUE('{"a":"b"}', '$') v;
--#
-- source: suite/json/t/json_value.test:254
SELECT JSON_VALUE(CAST(JSON_EXTRACT('not json', '$') AS CHAR), '$') v;
--#
-- source: suite/json/t/json_value.test:259
SELECT JSON_VALUE(REPEAT('[', 200), '$') v;
--#
-- source: suite/json/t/json_value.test:275
CREATE TABLE json_value(json_value JSON);
--#
-- source: suite/json/t/json_value.test:276
SELECT JSON_VALUE(json_value, '$.a') AS json_value FROM json_value;
--#
-- source: suite/json/t/json_value.test:277
DROP TABLE json_value;
--#
-- source: suite/json/t/json_value.test:280
CREATE TABLE returning(returning JSON);
--#
-- source: suite/json/t/json_value.test:282
DROP TABLE returning;
--#
-- source: suite/json/t/json_value.test:295
SELECT JSON_VALUE('{"data": 123}',
                  '$.num' RETURNING SIGNED NULL ON EMPTY NULL ON EMPTY);
--#
-- source: suite/json/t/json_value.test:375
SELECT JSON_VALUE('{"data": "asd"}',
                  '$.data' RETURNING SIGNED NULL ON ERROR NULL ON ERROR);
--#
-- source: suite/json/t/json_value.test:468
SELECT JSON_VALUE('{"data": "asd"}',
                  '$.data' RETURNING SIGNED NULL ON ERROR NULL ON EMPTY);
--#
-- source: suite/json/t/json_value.test:479
SELECT JSON_VALUE('{"data": "asd"}', '$.data' RETURNING SIGNED ARRAY);
--#
-- source: suite/json/t/json_value.test:590
SET sql_mode = @saved_sql_mode;
--#
-- source: suite/json/t/json_value.test:639
SELECT JSON_VALUE('"1"', '$') + 1.0e0;
--#
-- source: suite/json/t/json_value.test:651
SELECT JSON_VALUE('"123"', '$') DIV 2;
--#
-- source: suite/json/t/json_value.test:665
SELECT CONCAT('x', JSON_VALUE('"1"', '$'));
--#
-- source: suite/json/t/json_value.test:675
SET TIMESTAMP=UNIX_TIMESTAMP('2019-01-01 12:00:00');
--#
-- source: suite/json/t/json_value.test:678
SELECT DATE_ADD(JSON_VALUE('"2000-01-02"', '$'), INTERVAL 1 DAY);
--#
-- source: suite/json/t/json_value.test:690
SELECT TIME_TO_SEC(JSON_VALUE('"12:13:14"', '$'));
--#
-- source: suite/json/t/json_value.test:706
SELECT TIMESTAMPADD(MINUTE, 1, JSON_VALUE('"2000-01-02 12:13:14"', '$'));
--#
-- source: suite/json/t/json_value.test:723
SELECT CAST(JSON_VALUE('"1234"', '$') AS SIGNED);
--#
-- source: suite/json/t/json_value.test:739
SELECT CAST(JSON_VALUE('"1234"', '$') AS UNSIGNED);
--#
-- source: suite/json/t/json_value.test:812
DESCRIBE v;
--#
-- source: suite/json/t/json_value.test:840
INSERT INTO t1 VALUES('1'),('2'),('-3'),('-4');
--#
-- source: suite/json/t/json_value.test:850
EXPLAIN SELECT * FROM t1 WHERE JSON_VALUE(j, '$') = -3;
--#
-- source: suite/json/t/json_value.test:860
INSERT INTO t1 VALUES('1'),('2'),('3'),('4');
--#
-- source: suite/json/t/json_value.test:865
INSERT INTO t1 VALUES('-1'),('-2');
--#
-- source: suite/json/t/json_value.test:870
INSERT INTO t1 VALUES('1.1'),('2.2'),('3.3'),('4.4');
--#
-- source: suite/json/t/json_value.test:914
INSERT INTO t1 VALUES('"asdf"'),('"dfgh"'),('"FghJ"'),('"fghj"'),('"hjkl"');
--#
-- source: suite/json/t/json_value.test:921
EXPLAIN SELECT * FROM t1 WHERE JSON_VALUE(j, '$') = 'fghj';
--#
-- source: suite/json/t/json_value.test:939
CREATE TABLE t1(j JSON, KEY i1((JSON_VALUE(j, '$'))));
--#
-- source: suite/json/t/json_value.test:941
INSERT INTO t1 VALUES('"asdf"'),('"dfgh"'),('"fghj"'),('"hjkl"');
--#
-- source: suite/json/t/json_value.test:950
INSERT INTO t1 VALUES('"2019-01-01 11:11:11"'),('"2019-01-01 11:11:12"'),
  ('"2019-01-01 11:11:13"'),('"2019-01-01 11:11:14"');
--#
-- source: suite/json/t/json_value.test:965
INSERT INTO t1 VALUES('"11:11:11"'),('"11:11:12"'),
  ('"11:11:13"'),('"11:11:14"');
--#
-- source: suite/json/t/json_value.test:976
INSERT INTO t1 VALUES('"2019-01-01"'),('"2019-01-02"'),
  ('"2019-01-03"'),('"2019-01-04"');
--#
-- source: suite/json/t/json_value.test:987
INSERT INTO t VALUES ('[1]'), (NULL), ('[2]'), (NULL), ('[3]');
--#
-- source: suite/json/t/json_value.test:993
CREATE TABLE t1(id INT PRIMARY KEY, vc VARCHAR(100));
--#
-- source: suite/json/t/json_value.test:994
INSERT INTO t1 VALUES
  (1, '{"a":"a very long string"}'),
  (2, '{invalid json}'),
  (3, '{"a":"good"}'),
  (4, '{"b":"xyz"}');
--#
-- source: suite/json/t/json_value.test:999
CREATE TABLE t2(id INT PRIMARY KEY, vc VARCHAR(100));
--#
-- source: suite/json/t/json_value.test:1013
INSERT INTO t VALUES ('["abcde"]');
--#
-- source: suite/json/t/json_value.test:1022
INSERT INTO t VALUES ('1'), ('2');
--#
-- source: suite/json/t/json_value.test:1031
INSERT INTO t VALUES
  ('"foobar"'),
  ('"Peh4UsNdzmNQbUhbXSK7L0uY0SP1U5F1PvIDDqbaUpR2Gu8NTnXnUmsDy"');
--#
-- source: suite/json/t/json_value.test:1094
CREATE TABLE test (id INT, j JSON);
--#
-- source: suite/json/t/json_value.test:1095
INSERT INTO test VALUES (1, '{"some_key": true}');
--#
-- source: suite/json/t/json_value.test:1096
INSERT INTO test VALUES (2, '{"some_key": false}');
--#
-- source: suite/json/t/json_value.test:1097
INSERT INTO test VALUES (3, '{"some_key": null}');
--#
-- source: suite/json/t/json_value.test:1098
INSERT INTO test VALUES (4, '{"some_key": "true"}');
--#
-- source: suite/json/t/json_value.test:1104
SELECT j, (j->'$.some_key' IS TRUE) AS ist,
          (j->'$.some_key' IS FALSE) AS isf,
          (j->'$.some_key' IS NULL) AS isn
FROM test;
--#
-- source: suite/json/t/json_value.test:1109
SELECT j FROM test
WHERE j->'$.some_key';
--#
-- source: suite/json/t/json_value.test:1112
SELECT j FROM test
WHERE NOT j->'$.some_key';
--#
-- source: suite/json/t/json_value.test:1131
SELECT json_extract(json_object( "a",FALSE),'$.a') IS TRUE;
--#
-- source: suite/json/t/json_value.test:1133
SELECT CAST(TRUE AS JSON) IS TRUE AS ist,
       CAST(TRUE AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1136
SELECT CAST(FALSE AS JSON) IS TRUE AS ist,
       CAST(FALSE AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1139
SELECT CAST(NULL AS JSON) IS TRUE AS ist,
       CAST(NULL AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1142
SELECT CAST(123 AS JSON) IS TRUE AS ist,
       CAST(123 AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1145
SELECT CAST('"ab"' AS JSON) IS TRUE AS ist,
       CAST('"ab"' AS JSON) IS FALSE AS isf;
--#
-- source: suite/json/t/json_value.test:1172
CREATE TABLE t(a JSON);
--#
-- source: suite/json/t/json_value.test:1173
INSERT INTO t VALUES('[1,2,3,null]');
--#
-- source: suite/json/t/json_value.test:1178
INSERT INTO t VALUES('{"k1":"xy", "k2":null}');
--#
-- source: suite/json/t/json_value.test:1183
INSERT INTO t VALUES('{"k1":"2020-05-12", "k2":null}');
--#
-- source: suite/json/t/json_value.test:1196
SELECT JSON_VALUE(JSON_OBJECT('a', 'value'), '$.a'),
       JSON_VALUE(JSON_OBJECT('a', NULL), '$.a');
--#
-- source: suite/json/t/json_value.test:1228
SET @x = JSON_VALUE('{"x": ""}', '$.x');
--#
-- source: suite/json_ndb/t/json_client_ndb.test:8
set default_storage_engine=ndb;
--#
-- source: suite/json_ndb/t/json_group_concat_ndb.test:13
create table t(j json, c varchar(20));
--#
-- source: suite/large_tests/t/alter_table.test:29
create table `t1` (`c1` tinyint unsigned not null, key `c1` (`c1`))
engine=myisam default charset=utf8mb3;
--#
-- source: suite/large_tests/t/alter_table.test:62
insert into t1 select * from t1 limit 2147483647;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:24
CREATE TABLE tab2(col_1 CHAR (255) ,
col_2 VARCHAR (255), col_3 longtext,
col_4 longtext,col_5 BLOB,
col_6 LONGBLOB , col_7 bigint)
engine = innodb ;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:67
SELECT COUNT(*) FROM tab2;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:83
SET @col_1 = repeat('A', 5);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:84
SET @col_2 = repeat('B', 20);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:85
SET @col_3 = repeat('D', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:86
SET @col_4 = repeat('E', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:87
SET @col_5 = repeat('F', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:88
SET @col_6 = repeat('G', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:96
SELECT COUNT(*) FROM tab2 where col_7=1000;
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:128
SET @col_1 = repeat('G', 5);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:129
SET @col_2 = repeat('H', 20);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:130
SET @col_3 = repeat('I', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:131
SET @col_4 = repeat('J', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:132
SET @col_5 = repeat('K', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:133
SET @col_6 = repeat('L', 100);
--#
-- source: suite/large_tests/t/innodb_innochecksum_3gb.test:141
SELECT COUNT(*) FROM tab2 where col_7=2000;
--#
-- source: suite/large_tests/t/lock_tables_big.test:15
create database many_tables;
--#
-- source: suite/large_tests/t/lock_tables_big.test:16
use many_tables;
--#
-- source: suite/large_tests/t/lock_tables_big.test:21
create table t (i int);
--#
-- source: suite/large_tests/t/lock_tables_big.test:38
drop database many_tables;
--#
-- source: suite/large_tests/t/rpl_replica_net_timeout.test:11
set @save_general_log = @@global.general_log;
--#
-- source: suite/large_tests/t/rpl_replica_net_timeout.test:12
set @save_log_output = @@global.log_output;
--#
-- source: suite/large_tests/t/rpl_replica_net_timeout.test:15
set @save_replica_net_timeout = @@global.replica_net_timeout;
--#
-- source: suite/large_tests/t/rpl_replica_net_timeout.test:39
SOURCE_USER = 'root', SOURCE_HEARTBEAT_PERIOD = 0;
--#
-- source: suite/lock_order/t/cycle.test:29
call mtr.add_suppression("Plugin Rewriter reported:");
--#
-- source: suite/lock_order/t/cycle.test:45
select "In SSL session";
--#
-- source: suite/lock_order/t/cycle.test:51
select "Dumping lock_order.txt file now" as title;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:73
SELECT * FROM t1 PARTITION (p0,p1,p2,p3,p4,p5,p6,p7,p8) ORDER BY i;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:91
SELECT COUNT(*) FROM t1 ORDER BY i;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:92
SELECT * FROM t1 WHERE i%1000 = 0 ORDER BY i;
--#
-- source: suite/max_parts/t/innodb-import-partition-1.test:96
call mtr.add_suppression("Cannot calculate statistics for table .* because the .ibd file is missing");
--#
-- source: suite/max_parts/t/innodb_partition_open_files_limit.test:8
CALL mtr.add_suppression("Cannot close file ./mysql/tables.ibd, because modification");
--#
-- source: suite/max_parts/t/innodb_partition_open_files_limit.test:9
CALL mtr.add_suppression("Open files .* exceeds the limit 1");
--#
-- source: suite/max_parts/t/innodb_partition_open_files_limit.test:10
CALL mtr.add_suppression("Cannot close file");
--#
-- source: suite/max_parts/t/partition_max_parts_hash_innodb.test:16
call mtr.add_suppression("A long semaphore wait");
--#
-- source: suite/max_parts/t/partition_max_parts_hash_innodb.test:17
call mtr.add_suppression("Could not increase number of max_open_files");
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:11
SELECT @@global.authentication_webauthn_rp_id;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:17
CREATE USER u1 IDENTIFIED BY 'pass';
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:33
SELECT user,plugin,user_attributes FROM mysql.user WHERE user='u1';
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:85
GRANT ALL ON *.* TO test_user;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:87
REVOKE PASSWORDLESS_USER_ADMIN ON *.* FROM test_user;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:93
CREATE USER u1 IDENTIFIED BY 'pass' AND IDENTIFIED WITH authentication_webauthn;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication.test:108
REVOKE AUTHENTICATION_POLICY_ADMIN ON *.* FROM test_user;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:17
CREATE DATABASE `mysql_option`;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:18
CREATE TABLE `mysql_option`.`option_usage` (
        `CLUSTER_ID` VARCHAR(36) NOT NULL COLLATE utf8mb4_general_ci,
        `SERVER_ID` VARCHAR(36) NOT NULL COLLATE utf8mb4_general_ci,
        `OPTION_NAME` VARCHAR(64) NOT NULL COLLATE utf8mb4_general_ci,
        `USAGE_DATA` JSON NOT NULL,
        PRIMARY KEY(`CLUSTER_ID`, `SERVER_ID`, `OPTION_NAME`)
) Engine=InnoDB;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:29
SELECT VARIABLE_VALUE > 0 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'option_tracker_usage:WebauthN authentication';
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:39
CREATE USER u1 IDENTIFIED WITH authentication_webauthn BY 'fooo';
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:48
DROP TABLE `mysql_option`.`option_usage`;
--#
-- source: suite/multi_factor_authentication/t/webauthn_authentication_option_tracker_usage.test:49
DROP DATABASE `mysql_option`;
--#
-- source: suite/ndb/t/apply_stored_grants.test:21
CREATE DATABASE auth_test_db;
--#
-- source: suite/ndb/t/apply_stored_grants.test:22
USE auth_test_db;
--#
-- source: suite/ndb/t/apply_stored_grants.test:23
CREATE TABLE t1 (i int primary key not null) engine = ndb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:24
CREATE TABLE t2 (i int primary key not null) engine = ndb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:25
CREATE TABLE t3 (i int primary key not null) engine = ndb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:28
INSERT INTO t3 VALUES(1),(2),(3);
--#
-- source: suite/ndb/t/apply_stored_grants.test:32
CREATE USER local_u1@a, local_u2@a, local_u3@a, local_u4@a, local_u5@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:33
CREATE ROLE L1, L2, L3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:34
CREATE USER ndb_u1@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:35
CREATE USER ndb_u2@a IDENTIFIED BY 'Helsinki';
--#
-- source: suite/ndb/t/apply_stored_grants.test:36
CREATE USER ndb_u3@a, ndb_u4@a, ndb_u5@a, ndb_u6@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:37
CREATE USER ndb_u7@a IDENTIFIED BY 'pass7';
--#
-- source: suite/ndb/t/apply_stored_grants.test:38
CREATE ROLE R1, R2, R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:39
GRANT NDB_STORED_USER ON *.* to ndb_u1@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:40
GRANT NDB_STORED_USER ON *.* to ndb_u2@a, ndb_u3@a, ndb_u4@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:41
GRANT ALL ON *.* TO ndb_u5@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:42
GRANT NDB_STORED_USER ON *.* to ndb_u6@a, ndb_u7@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:43
GRANT NDB_STORED_USER ON *.* TO R1, R2, R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:47
GRANT SELECT, INSERT, DELETE ON auth_test_db.t2 to R2;
--#
-- source: suite/ndb/t/apply_stored_grants.test:48
GRANT R3 to ndb_u3@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:49
GRANT L3 to local_u3@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:50
GRANT R2 TO ndb_u2@a, local_u2@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:51
GRANT SELECT,INSERT,DELETE ON auth_test_db.t2 to R3, L3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:52
GRANT SELECT ON auth_test_db.t1 to ndb_u1@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:53
GRANT SELECT ON auth_test_db.t1 to local_u1@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:54
GRANT SELECT ON auth_test_db.t1 to local_u2@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:55
GRANT SELECT,INSERT ON auth_test_db.t1 to ndb_u2@a,  ndb_u3@a, local_u3@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:56
GRANT ALL ON auth_test_db.* to ndb_u4@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:57
GRANT UPDATE ON auth_test_db.t2 to ndb_u2@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:62
ALTER USER ndb_u5@a IDENTIFIED BY 'pass5';
--#
-- source: suite/ndb/t/apply_stored_grants.test:63
ALTER USER local_u5@a IDENTIFIED BY 'pass5';
--#
-- source: suite/ndb/t/apply_stored_grants.test:64
ALTER USER ndb_u4@a IDENTIFIED BY 'pass4', local_u4@a IDENTIFIED BY 'pass4';
--#
-- source: suite/ndb/t/apply_stored_grants.test:72
ALTER USER ndb_u3@a DEFAULT ROLE R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:73
ALTER USER local_u3@a DEFAULT ROLE L3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:74
SET DEFAULT ROLE R2 TO ndb_u2@a, local_u2@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:92
REVOKE INSERT ON auth_test_db.t1 FROM local_u3@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:93
REVOKE INSERT ON t1 FROM ndb_u3@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:94
REVOKE SELECT ON auth_test_db.t1 FROM ndb_u2@a, local_u2@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:95
REVOKE ALL, GRANT OPTION FROM ndb_u1@a, local_u1@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:96
REVOKE NDB_STORED_USER ON *.* FROM ndb_u6@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:101
DROP ROLE R1;
--#
-- source: suite/ndb/t/apply_stored_grants.test:102
DROP ROLE L1;
--#
-- source: suite/ndb/t/apply_stored_grants.test:103
DROP ROLE R2, L2;
--#
-- source: suite/ndb/t/apply_stored_grants.test:104
DROP USER ndb_u1@a, ndb_u7@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:111
RENAME USER ndb_u3@a TO bob@a, ndb_u2@a TO Monty@localhost, bob@a TO ndb_u2@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:112
RENAME USER ndb_u2@a TO David@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:113
RENAME USER ndb_u4@a TO ndb_u4@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:114
RENAME USER local_u2@a TO local_u2@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:115
RENAME USER ndb_u5@a TO ndb_u5@localhost, local_u5@a TO local_u5@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:122
CREATE TABLE ib_table (pk INT PRIMARY KEY, a INT) engine = innodb;
--#
-- source: suite/ndb/t/apply_stored_grants.test:123
INSERT INTO ib_table VALUES(0,0),(1,1),(2,2);
--#
-- source: suite/ndb/t/apply_stored_grants.test:124
GRANT SELECT ON ib_table TO R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:125
REVOKE SELECT ON ib_table FROM R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:132
GRANT SELECT ON nonexistent_table TO R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:134
REVOKE SELECT ON nonexistent_table FROM R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:155
DELETE FROM t2 where i=3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:170
INSERT INTO t1 values (45);
--#
-- source: suite/ndb/t/apply_stored_grants.test:190
DROP USER local_u1@a, local_u3@a, local_u4@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:191
DROP USER local_u2@localhost, local_u5@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:192
DROP ROLE L3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:194
DROP USER Monty@localhost, David@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:195
DROP USER ndb_u4@localhost, ndb_u5@localhost;
--#
-- source: suite/ndb/t/apply_stored_grants.test:196
DROP USER ndb_u6@a;
--#
-- source: suite/ndb/t/apply_stored_grants.test:197
DROP ROLE R3;
--#
-- source: suite/ndb/t/apply_stored_grants.test:199
DROP DATABASE auth_test_db;
--#
-- source: suite/ndb/t/backup_passwords.test:168
DROP TABLE test  .   t_gis;
--#
-- source: suite/ndb/t/backup_passwords.test:169
DROP TABLE test  .   t_num;
--#
-- source: suite/ndb/t/backup_passwords.test:170
DROP TABLE test  .   t_string_1;
--#
-- source: suite/ndb/t/backup_passwords.test:171
DROP TABLE test  .   t_string_2;
--#
-- source: suite/ndb/t/backup_passwords.test:172
DROP TABLE test  .   t_string_3;
--#
-- source: suite/ndb/t/backup_passwords.test:173
DROP TABLE test  .   t_string_4;
--#
-- source: suite/ndb/t/backup_passwords.test:174
DROP TABLE test  .   t_string_5;
--#
-- source: suite/ndb/t/backup_passwords.test:175
DROP TABLE test  .   t_datetime;
--#
-- source: suite/ndb/t/backup_stored_grants.test:42
CREATE USER u@n;
--#
-- source: suite/ndb/t/backup_stored_grants.test:43
GRANT ndb_stored_user ON *.* to u@n;
--#
-- source: suite/ndb/t/backup_stored_grants.test:60
DROP USER u@n;
--#
-- source: suite/ndb/t/bug36547.test:6
SET NDB_EXTRA_LOGGING=1;
--#
-- source: suite/ndb/t/bug36547.test:8
SET @SAVE_NDB_EXTRA_LOGGING= @@NDB_EXTRA_LOGGING;
--#
-- source: suite/ndb/t/bug36547.test:10
SHOW VARIABLES LIKE 'ndb_extra_logging';
--#
-- source: suite/ndb/t/clusterj.test:51
DROP TABLE allprimitives;
--#
-- source: suite/ndb/t/clusterj.test:52
DROP TABLE autopkint;
--#
-- source: suite/ndb/t/clusterj.test:53
DROP TABLE autopkbigint;
--#
-- source: suite/ndb/t/clusterj.test:54
DROP TABLE autopkmediumint;
--#
-- source: suite/ndb/t/clusterj.test:55
DROP TABLE autopksmallint;
--#
-- source: suite/ndb/t/clusterj.test:56
DROP TABLE autopktinyint;
--#
-- source: suite/ndb/t/clusterj.test:57
DROP TABLE b0;
--#
-- source: suite/ndb/t/clusterj.test:58
DROP TABLE bigintegertypes;
--#
-- source: suite/ndb/t/clusterj.test:59
DROP TABLE binarypk;
--#
-- source: suite/ndb/t/clusterj.test:60
DROP TABLE binarytypes;
--#
-- source: suite/ndb/t/clusterj.test:61
DROP TABLE bittypes;
--#
-- source: suite/ndb/t/clusterj.test:62
DROP TABLE blobtypes;
--#
-- source: suite/ndb/t/clusterj.test:63
DROP TABLE bytepk;
--#
-- source: suite/ndb/t/clusterj.test:64
DROP TABLE bytestype;
--#
-- source: suite/ndb/t/clusterj.test:65
DROP TABLE cassandra_byte_array;
--#
-- source: suite/ndb/t/clusterj.test:66
DROP TABLE cassandra_string;
--#
-- source: suite/ndb/t/clusterj.test:67
DROP TABLE charsetbig5;
--#
-- source: suite/ndb/t/clusterj.test:68
DROP TABLE charsetlatin1;
--#
-- source: suite/ndb/t/clusterj.test:69
DROP TABLE charsetsjis;
--#
-- source: suite/ndb/t/clusterj.test:70
DROP TABLE charsetswedishutf8;
--#
-- source: suite/ndb/t/clusterj.test:71
DROP TABLE charsetutf8;
--#
-- source: suite/ndb/t/clusterj.test:72
DROP TABLE conversation_summary;
--#
-- source: suite/ndb/t/clusterj.test:73
DROP TABLE datetypes_pk;
--#
-- source: suite/ndb/t/clusterj.test:74
DROP TABLE datetimetypes;
--#
-- source: suite/ndb/t/clusterj.test:75
DROP TABLE datetypes;
--#
-- source: suite/ndb/t/clusterj.test:76
DROP TABLE decimaltypes;
--#
-- source: suite/ndb/t/clusterj.test:77
DROP TABLE dn2id;
--#
-- source: suite/ndb/t/clusterj.test:78
DROP TABLE doubletypes;
--#
-- source: suite/ndb/t/clusterj.test:79
DROP TABLE dynamicstringpks;
--#
-- source: suite/ndb/t/clusterj.test:80
DROP TABLE floattypes;
--#
-- source: suite/ndb/t/clusterj.test:81
DROP TABLE hashpk;
--#
-- source: suite/ndb/t/clusterj.test:82
DROP TABLE hope;
--#
-- source: suite/ndb/t/clusterj.test:83
DROP TABLE longintstringfk;
--#
-- source: suite/ndb/t/clusterj.test:84
DROP TABLE longintstringix;
--#
-- source: suite/ndb/t/clusterj.test:85
DROP TABLE longintstringpk;
--#
-- source: suite/ndb/t/clusterj.test:86
DROP TABLE longlongstringfk;
--#
-- source: suite/ndb/t/clusterj.test:87
DROP TABLE longlongstringpk;
--#
-- source: suite/ndb/t/clusterj.test:88
DROP TABLE longvarbinarypk;
--#
-- source: suite/ndb/t/clusterj.test:89
DROP TABLE longvarcharpk;
--#
-- source: suite/ndb/t/clusterj.test:90
DROP TABLE mediumintegertypes;
--#
-- source: suite/ndb/t/clusterj.test:91
DROP TABLE mediumunsignedtypes;
--#
-- source: suite/ndb/t/clusterj.test:92
DROP TABLE nullvalues;
--#
-- source: suite/ndb/t/clusterj.test:93
DROP TABLE same_table;
--#
-- source: suite/ndb/t/clusterj.test:94
DROP TABLE shortpk;
--#
-- source: suite/ndb/t/clusterj.test:95
DROP TABLE stress;
--#
-- source: suite/ndb/t/clusterj.test:96
DROP TABLE stringtype;
--#
-- source: suite/ndb/t/clusterj.test:97
DROP TABLE t_basic;
--#
-- source: suite/ndb/t/clusterj.test:98
DROP TABLE timestamptypes;
--#
-- source: suite/ndb/t/clusterj.test:99
DROP TABLE timestamp2types;
--#
-- source: suite/ndb/t/clusterj.test:100
DROP TABLE timetypes;
--#
-- source: suite/ndb/t/clusterj.test:101
DROP TABLE twopk;
--#
-- source: suite/ndb/t/clusterj.test:102
DROP TABLE yeartypes;
--#
-- source: suite/ndb/t/clusterj.test:103
DROP TABLE localetypes;
--#
-- source: suite/ndb/t/clusterj.test:104
DROP TABLE stringtypes;
--#
-- source: suite/ndb/t/clusterj.test:105
DROP TABLE subscriber;
--#
-- source: suite/ndb/t/clusterj.test:106
DROP TABLE hashonlylongintstringpk;
--#
-- source: suite/ndb/t/clusterj.test:107
DROP TABLE varbinarypk;
--#
-- source: suite/ndb/t/clusterj.test:108
DROP TABLE varbinarytypes;
--#
-- source: suite/ndb/t/clusterj.test:109
DROP TABLE varcharpk;
--#
-- source: suite/ndb/t/clusterj.test:110
DROP TABLE fgtest;
--#
-- source: suite/ndb/t/clusterj.test:111
DROP TABLE notnulltable;
--#
-- source: suite/ndb/t/clusterj.test:112
DROP TABLE IF EXISTS test2.t_basic2;
--#
-- source: suite/ndb/t/clusterj.test:113
DROP TABLE IF EXISTS test2.same_table;
--#
-- source: suite/ndb/t/clusterj.test:114
DROP DATABASE IF EXISTS test2;
--#
-- source: suite/ndb/t/clusterj.test:115
DROP TABLE IF EXISTS test3.t_basic3;
--#
-- source: suite/ndb/t/clusterj.test:116
DROP TABLE IF EXISTS test3.same_table;
--#
-- source: suite/ndb/t/clusterj.test:117
DROP DATABASE IF EXISTS test3;
--#
-- source: suite/ndb/t/concurrent_grants.test:17
CREATE TABLE t1 (pk INT PRIMARY KEY, a INT) engine = ndb;
--#
-- source: suite/ndb/t/concurrent_grants.test:18
CREATE USER 'priv_test_U'@'localhost' IDENTIFIED by 'priv_test_pass';
--#
-- source: suite/ndb/t/concurrent_grants.test:19
GRANT NDB_STORED_USER ON *.* to 'priv_test_U'@'localhost';
--#
-- source: suite/ndb/t/concurrent_grants.test:75
drop user priv_test_U@localhost;
--#
-- source: suite/ndb/t/distributed_grants.test:32
CREATE USER ndb_u3@a, ndb_u4@a, ndb_u5@a, ndb_u6@localhost;
--#
-- source: suite/ndb/t/distributed_grants.test:38
GRANT NDB_STORED_USER ON *.* to ndb_u6@localhost, ndb_u7@a;
--#
-- source: suite/ndb/t/distributed_grants.test:93
REVOKE NDB_STORED_USER ON *.* FROM ndb_u6@localhost;
--#
-- source: suite/ndb/t/distributed_grants.test:178
DROP USER ndb_u1@a, ndb_u6@localhost;
--#
-- source: suite/ndb/t/distributed_grants.test:192
DROP USER ndb_u6@localhost;
--#
-- source: suite/ndb/t/large_txn.test:13
create table t1 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/large_txn.test:14
create table t2 (a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/large_txn.test:19
create procedure do_insert(count int)
begin
  set @x = 0;
  repeat
    insert into t1 values
      (@x+0),  (@x+1),  (@x+2),  (@x+3),
      (@x+4),  (@x+5),  (@x+6),  (@x+7),
      (@x+8),  (@x+9),  (@x+10), (@x+11),
      (@x+12), (@x+13), (@x+14), (@x+15),
      (@x+16), (@x+17), (@x+18), (@x+19),
      (@x+20), (@x+21), (@x+22), (@x+23),
      (@x+24), (@x+25), (@x+26), (@x+27),
      (@x+28), (@x+29), (@x+30), (@x+31);
  set @x = @x + 32;
  until @x >= count
  end repeat;
end %


delimiter ;%


begin;
call do_insert(500000);
rollback;

begin;
call do_insert(500000);
commit;

begin;
insert into t2 select * from t1;
rollback;

begin;
insert into t2 select * from t1;
commit;

begin;
delete from t2;
commit;

begin;
delete from t1;
commit;

drop procedure do_insert;
drop table t1,t2;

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
--echo 
--echo 
--echo 
--echo 
--echo 

create table t (
  pk int primary key,
  uq int,
  i int,
  unique key (uq),
  key(i)
) engine = ndbcluster;

create table t100000 (
  i int
) engine = ndbcluster;

insert into t values
   (0,0,1), (1,1,1), (2,2,1), (3,3,1), (4,4,1),
   (5,5,1), (6,6,1), (7,7,1), (8,8,1), (9,9,1);


insert into t100000
select t1.i from
  t as t1
    straight_join t as t2 on t2.i=t1.i
    straight_join t as t3 on t3.i=t2.i
    straight_join t as t4 on t4.i=t3.i
    straight_join t as t5 on t5.i=t4.i;


set ndb_join_pushdown=off;



select   count(*) from
  t100000 as t1
    straight_join t on t.uq=t1.i;

set ndb_join_pushdown=default;

drop table t;
drop table t100000;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:16
create table t1(id int primary key, val int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:39
select * from t1 where id = 1 for update;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:44
select tc_node_id from ndbinfo.cluster_operations;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:47
select ndbinfo.cluster_transactions.state,
  ndbinfo.cluster_operations.operation_type, ndbinfo.cluster_operations.state,
  ndbinfo.cluster_locks.mode
from ndbinfo.cluster_transactions, ndbinfo.cluster_operations,
  ndbinfo.cluster_locks
where
  ndbinfo.cluster_transactions.transid = ndbinfo.cluster_locks.transid and
  ndbinfo.cluster_locks.transid = ndbinfo.cluster_operations.transid;
--#
-- source: suite/ndb/t/ndb_TCtakeover_stall.test:100
select Variable_value into @epoch
    from performance_schema.global_status
   where Variable_name like 'Ndb_last_commit_epoch_session';
--#
-- source: suite/ndb/t/ndb_add_partition.test:20
CREATE TABLE t1 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned not null,
                 primary key(a,c),
                 unique (b))
ENGINE = NDB
COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM"
partition by key(a);
--#
-- source: suite/ndb/t/ndb_add_partition.test:46
CREATE TABLE t3 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned not null,
                 primary key(a,b),
                 unique (b))
MAX_ROWS=50000000
ENGINE = NDB;
--#
-- source: suite/ndb/t/ndb_add_partition.test:57
CREATE TABLE t4 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned not null,
                 primary key(a,b),
                 unique (b))
ENGINE = NDB
COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_add_partition.test:65
CREATE TABLE t5 (a int unsigned not null,
                 b int unsigned not null,
                 c int unsigned null,
                 primary key(a,b),
                 unique (b),
                 unique (c))
ENGINE = NDB
partition by key(a) partitions 3;
--#
-- source: suite/ndb/t/ndb_add_partition.test:107
INSERT INTO t1 VALUES
(1,1,1),(2,2,2),(3,3,3),(4,4,4),(5,5,5),
(6,6,6),(7,7,7),(8,8,8),(9,9,9),(10,10,10),
(11,11,11),(12,12,12),(13,13,13),(14,14,14),(15,15,15),
(16,16,16),(17,17,17),(18,18,18),(19,19,19),(20,20,20),
(21,21,21),(22,22,22),(23,23,23),(24,24,24),(25,25,25),
(26,26,26),(27,27,27),(28,28,28),(29,29,29),(30,30,30),
(31,31,31),(32,32,32),(33,33,33),(34,34,34),(35,35,35),
(36,36,36),(37,37,37),(38,38,38),(39,39,39),(40,40,40),
(41,41,41),(42,42,42),(43,43,43),(44,44,44),(45,45,45),
(46,46,46),(47,47,47),(48,48,48),(49,49,49),(50,50,50),
(51,51,51),(52,52,52),(53,53,53),(54,54,54),(55,55,55),
(56,56,56),(57,57,57),(58,58,58),(59,59,59),(60,60,60),
(61,61,61),(62,62,62),(63,63,63),(64,64,64),(65,65,65),
(66,66,66),(67,67,67),(68,68,68),(69,69,69),(70,70,70),
(71,71,71),(72,72,72),(73,73,73),(74,74,74),(75,75,75),
(76,76,76),(77,77,77),(78,78,78),(79,79,79),(80,80,80),
(81,81,81),(82,82,82),(83,83,83),(84,84,84),(85,85,85),
(86,86,86),(87,87,87),(88,88,88),(89,89,89),(90,90,90),
(91,91,91),(92,92,92),(93,93,93),(94,94,94),(95,95,95),
(96,96,96),(97,97,97),(98,98,98),(99,99,99),(100,100,100);
--#
-- source: suite/ndb/t/ndb_add_partition.test:131
insert into t4 select * from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:132
insert into t5 (a,b,c) select a,b,if(a%2,b,NULL) as c from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:137
select count(*) from t4;
--#
-- source: suite/ndb/t/ndb_add_partition.test:138
select count(*) from t5;
--#
-- source: suite/ndb/t/ndb_add_partition.test:140
select * from t1 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:142
select * from t1 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:144
select * from t1 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:146
select * from t1 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:148
select * from t1 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:149
select * from t1 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:150
select * from t1 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:151
select * from t1 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:152
select * from t1 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:155
select * from t2 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:157
select * from t2 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:159
select * from t2 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:161
select * from t2 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:163
select * from t2 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:164
select * from t2 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:165
select * from t2 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:166
select * from t2 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:167
select * from t2 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:170
select * from t3 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:172
select * from t3 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:174
select * from t3 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:176
select * from t3 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:178
select * from t3 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:179
select * from t3 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:180
select * from t3 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:181
select * from t3 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:182
select * from t3 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:185
select * from t4 where a < 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:187
select * from t4 where a = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:189
select * from t4 where a = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:191
select * from t4 where a = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:193
select * from t4 where a = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:194
select * from t4 where b = 20;
--#
-- source: suite/ndb/t/ndb_add_partition.test:195
select * from t4 where b = 30;
--#
-- source: suite/ndb/t/ndb_add_partition.test:196
select * from t4 where b = 40;
--#
-- source: suite/ndb/t/ndb_add_partition.test:197
select * from t4 where b = 50;
--#
-- source: suite/ndb/t/ndb_add_partition.test:213
alter table t3 algorithm=inplace, max_rows=50000000;
--#
-- source: suite/ndb/t/ndb_add_partition.test:251
alter table t3 algorithm=inplace, max_rows=100000000;
--#
-- source: suite/ndb/t/ndb_add_partition.test:256
alter table t4 algorithm=inplace, max_rows=100000000;
--#
-- source: suite/ndb/t/ndb_add_partition.test:366
alter table t3 algorithm=inplace, max_rows=150000000;
--#
-- source: suite/ndb/t/ndb_add_partition.test:456
drop table t1,t2,t3,t5;
--#
-- source: suite/ndb/t/ndb_add_partition.test:461
create table t1 (a int primary key, b int, c int, d int, unique(b), unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_add_partition.test:465
insert into t1 select a+1, b+1, c+1, d+1 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:466
insert into t1 select a+2, b+2, c+2, d+2 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:467
insert into t1 select a+4, b+4, c+4, d+4 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:468
insert into t1 select a+8, b+8, c+8, d+8 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:469
insert into t1 select a+16, b+16, c+16, d+16 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:470
insert into t1 select a+32, b+32, c+32, d+32 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:471
insert into t1 select a+64, b+64, c+64, d+64 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:472
insert into t1 select a+128, b+128, c+128, d+128 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:473
insert into t1 select a+256, b+256, c+256, d+256 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:474
insert into t1 select a+512, b+512, c+512, d+512 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:475
insert into t1 select a+1024, b+1024, c+1024, d+1024 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:476
insert into t1 select a+2048, b+2048, c+2048, d+2048 from t1;
--#
-- source: suite/ndb/t/ndb_add_partition.test:481
create procedure scans (max_iterations int)
sp: begin
  DECLARE sum_d int;
  set @x=0;
  repeat
    select sum(d) into sum_d from t1;
    set @x = @x + 1;
    if sum_d = 0
    then
      leave sp;
    end if;
  until @x=max_iterations
  end repeat;
end%

delimiter ;%

--send call scans(20000);

--connection server1

alter table t1 algorithm=inplace, add partition partitions 1;

--echo Alter ok, run again

alter table t1 algorithm=inplace, add partition partitions 1;

--echo Second alter ok, finish scans
select sum(d) into @sum_d from t1;
insert into t1 values (20000,20000,20000, 0 - @sum_d);

--connection server2
--reap

drop procedure scans;

--connection server1
drop table t1;

alter tablespace ts1 drop datafile 'datafile.dat';
drop tablespace ts1;
drop logfile group lg1 engine = ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:34
create table t1(id int, data char(8), id2 binary(80), primary key (id, id2)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:38
create table t5(id int NOT NULL PRIMARY KEY, data char(8)) max_rows=50000000 engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:39
create table t6(id int not null primary key, dat blob, txt text) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode.test:40
create table t10 (id int primary key, data int, other int, unique(other)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:9
create table t_offset(a int primary key) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:10
create table t_orig(id int PRIMARY KEY, d1 bigint, d2 int, key(d1), key(d2)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:15
insert into t_orig values (1,1,1), (2,1,1);
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:20
set @b:=1;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:21
set @c:=@a+@b;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:28
set @a:=@b % (2 << 32);
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:29
set @b:=@c % (2 << 32);
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:39
analyze table test.t_orig;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:45
create table t_new(id int PRIMARY KEY, d1 bigint, d2 int, key(d1), key(d2)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:48
insert into t_new select * from t_orig;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:51
analyze table test.t_new;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:57
analyze table t_orig;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:58
analyze table t_new;
--#
-- source: suite/ndb/t/ndb_addnode_analyze.test:95
drop table t_offset,t_orig,t_new;
--#
-- source: suite/ndb/t/ndb_addnode_restart.test:11
call mtr.add_suppression("Failed to send result for schema operation");
--#
-- source: suite/ndb/t/ndb_addnode_restart2.test:13
call mtr.add_suppression("Node failure caused abort of transaction");
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:7
show variables like 'log_bin';
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:8
show variables like 'ndb_log_bin';
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:13
create table t1 (a int primary key, b varchar(100), c int, unique(c)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:17
insert into t1 values (1, repeat('C', 90),2);
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:18
insert into t1 select a+1, b, c+1 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:19
insert into t1 select a+2, b, c+2 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:20
insert into t1 select a+4, b, c+4 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:21
insert into t1 select a+8, b, c+8 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:22
insert into t1 select a+16, b, c+16 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:23
insert into t1 select a+32, b, c+32 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:24
insert into t1 select a+64, b, c+64 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:25
insert into t1 select a+128, b, c+128 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:26
insert into t1 select a+256, b, c+256 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:27
insert into t1 select a+512, b, c+512 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:28
insert into t1 select a+1024, b, c+1024 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:29
insert into t1 select a+2048, b, c+2048 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:30
insert into t1 select a+4096, b, c+4096 from t1;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:44
show binlog events;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:49
select count(1), sum(inserts), sum(updates), sum(deletes) from mysql.ndb_binlog_index;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:78
create table test.t1 (a int auto_increment primary key,
                      b text,
                      c text,
                      d int, unique(d)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:167
select count(epoch) > 100,  
       sum(inserts) > 1000, 
       sum(updates) > 1000, 
       sum(deletes) > 1000 
  from mysql.ndb_binlog_index;
--#
-- source: suite/ndb/t/ndb_addnode_withbinlog.test:174
drop table test.t1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:12
CREATE TABLE t1 (
  a INT NOT NULL,
  b INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table.test:19
ALTER TABLE t1 ADD COLUMN c int not null;
--#
-- source: suite/ndb/t/ndb_alter_table.test:28
USE mysqltest;
--#
-- source: suite/ndb/t/ndb_alter_table.test:33
RENAME TABLE t1 TO test.t1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:43
create table t1 (
col1 int not null auto_increment primary key,
col2 varchar(30) not null,
col3 varchar (20) not null,
col4 varchar(4) not null,
col5 enum('PENDING', 'ACTIVE', 'DISABLED') not null,
col6 int not null, to_be_deleted int)  ENGINE=ndbcluster charset=latin1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:53
insert into t1 values
(0,4,3,5,"PENDING",1,7),(NULL,4,3,5,"PENDING",1,7),(31,4,3,5,"PENDING",1,7), (7,4,3,5,"PENDING",1,7), (NULL,4,3,5,"PENDING",1,7), (100,4,3,5,"PENDING",1,7), (99,4,3,5,"PENDING",1,7), (8,4,3,5,"PENDING",1,7), (NULL,4,3,5,"PENDING",1,7);
--#
-- source: suite/ndb/t/ndb_alter_table.test:67
insert into t1 values (2, NULL,4,3,5,99,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:72
insert into t1 values (0,0,4,3,5,99,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:74
insert into t1 values (1,0,4,3,5,99,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:76
alter table t1 drop column col4_5;
--#
-- source: suite/ndb/t/ndb_alter_table.test:77
insert into t1 values (2,0,4,3,5,"PENDING","EXTRA",'2004-01-01 00:00:00');
--#
-- source: suite/ndb/t/ndb_alter_table.test:98
alter table t1 drop c;
--#
-- source: suite/ndb/t/ndb_alter_table.test:108
CREATE TABLE t1 (
  a INT NOT NULL PRIMARY KEY,
  b INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table.test:113
INSERT INTO t1 VALUES (0,1),(17,18);
--#
-- source: suite/ndb/t/ndb_alter_table.test:116
alter table  t1 modify column a int not null auto_increment;
--#
-- source: suite/ndb/t/ndb_alter_table.test:119
INSERT INTO t1 VALUES (0,19),(20,21);
--#
-- source: suite/ndb/t/ndb_alter_table.test:130
alter table  t1 add c int not null unique auto_increment;
--#
-- source: suite/ndb/t/ndb_alter_table.test:132
INSERT INTO t1 VALUES (1,2,0),(18,19,4),(20,21,0);
--#
-- source: suite/ndb/t/ndb_alter_table.test:200
create table t1 (
ai bigint auto_increment,
c001 int(11) not null,
c002 int(11) not null,
c003 int(11) not null,
c004 int(11) not null,
c005 int(11) not null,
c006 int(11) not null,
c007 int(11) not null,
c008 int(11) not null,
c009 int(11) not null,
c010 int(11) not null,
c011 int(11) not null,
c012 int(11) not null,
c013 int(11) not null,
c014 int(11) not null,
c015 int(11) not null,
c016 int(11) not null,
c017 int(11) not null,
c018 int(11) not null,
c019 int(11) not null,
c020 int(11) not null,
c021 int(11) not null,
c022 int(11) not null,
c023 int(11) not null,
c024 int(11) not null,
c025 int(11) not null,
c026 int(11) not null,
c027 int(11) not null,
c028 int(11) not null,
c029 int(11) not null,
c030 int(11) not null,
c031 int(11) not null,
c032 int(11) not null,
c033 int(11) not null,
c034 int(11) not null,
c035 int(11) not null,
c036 int(11) not null,
c037 int(11) not null,
c038 int(11) not null,
c039 int(11) not null,
c040 int(11) not null,
c041 int(11) not null,
c042 int(11) not null,
c043 int(11) not null,
c044 int(11) not null,
c045 int(11) not null,
c046 int(11) not null,
c047 int(11) not null,
c048 int(11) not null,
c049 int(11) not null,
c050 int(11) not null,
c051 int(11) not null,
c052 int(11) not null,
c053 int(11) not null,
c054 int(11) not null,
c055 int(11) not null,
c056 int(11) not null,
c057 int(11) not null,
c058 int(11) not null,
c059 int(11) not null,
c060 int(11) not null,
c061 int(11) not null,
c062 int(11) not null,
c063 int(11) not null,
c064 int(11) not null,
c065 int(11) not null,
c066 int(11) not null,
c067 int(11) not null,
c068 int(11) not null,
c069 int(11) not null,
c070 int(11) not null,
c071 int(11) not null,
c072 int(11) not null,
c073 int(11) not null,
c074 int(11) not null,
c075 int(11) not null,
c076 int(11) not null,
c077 int(11) not null,
c078 int(11) not null,
c079 int(11) not null,
c080 int(11) not null,
c081 int(11) not null,
c082 int(11) not null,
c083 int(11) not null,
c084 int(11) not null,
c085 int(11) not null,
c086 int(11) not null,
c087 int(11) not null,
c088 int(11) not null,
c089 int(11) not null,
c090 int(11) not null,
c091 int(11) not null,
c092 int(11) not null,
c093 int(11) not null,
c094 int(11) not null,
c095 int(11) not null,
c096 int(11) not null,
c097 int(11) not null,
c098 int(11) not null,
c099 int(11) not null,
c100 int(11) not null,
c101 int(11) not null,
c102 int(11) not null,
c103 int(11) not null,
c104 int(11) not null,
c105 int(11) not null,
c106 int(11) not null,
c107 int(11) not null,
c108 int(11) not null,
c109 int(11) not null,
primary key (ai),
unique key tx1 (c002, c003, c004, c005)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:314
create index tx2
on t1 (c010, c011, c012, c013);
--#
-- source: suite/ndb/t/ndb_alter_table.test:320
create table t1 (a int primary key auto_increment, b int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:321
insert into t1 (b) values (101),(102),(103);
--#
-- source: suite/ndb/t/ndb_alter_table.test:322
select * from t1 where a = 3;
--#
-- source: suite/ndb/t/ndb_alter_table.test:324
insert into t2 (b) values (201),(202),(203);
--#
-- source: suite/ndb/t/ndb_alter_table.test:325
select * from t2 where a = 6;
--#
-- source: suite/ndb/t/ndb_alter_table.test:326
alter table t2 add c int;
--#
-- source: suite/ndb/t/ndb_alter_table.test:327
insert into t2 (b) values (301),(302),(303);
--#
-- source: suite/ndb/t/ndb_alter_table.test:328
select * from t2 where a = 9;
--#
-- source: suite/ndb/t/ndb_alter_table.test:330
insert into t1 (b) values (401),(402),(403);
--#
-- source: suite/ndb/t/ndb_alter_table.test:331
select * from t1 where a = 12;
--#
-- source: suite/ndb/t/ndb_alter_table.test:336
create table t1(a int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:341
update t1 set a = 17 where a = 1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:345
update t1 set a = 1 where a = 17;
--#
-- source: suite/ndb/t/ndb_alter_table.test:353
create unique index pk on t1(a);
--#
-- source: suite/ndb/t/ndb_alter_table.test:357
alter table t1 drop index pk;
--#
-- source: suite/ndb/t/ndb_alter_table.test:364
create table t1 (a int not null primary key, b int not null default 0, c varchar(254)) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:368
alter table t1 alter b set default 1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:375
create table t1 (a int not null, b int not null) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:376
insert into t1 values (1, 300), (2, 200), (3, 100);
--#
-- source: suite/ndb/t/ndb_alter_table.test:378
alter table t1 order by b;
--#
-- source: suite/ndb/t/ndb_alter_table.test:395
CREATE TABLE t1
(a INT NOT NULL PRIMARY KEY, b VARCHAR(20), c VARCHAR(20))
ENGINE = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table.test:415
CREATE TABLE t1(id INT, PRIMARY KEY(id)) ENGINE=NDB CHARSET=latin1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:431
ALTER TABLE t1 PARTITION BY KEY(id);
--#
-- source: suite/ndb/t/ndb_alter_table.test:438
create table tbasic(
  id int not null,
  name varchar(20), age int
) engine=ndb charset=latin1;
--#
-- source: suite/ndb/t/ndb_alter_table.test:443
SELECT read_backup, fully_replicated from ndbinfo.dictionary_tables
  WHERE table_name = 'tbasic';
--#
-- source: suite/ndb/t/ndb_alter_table.test:446
alter table tbasic algorithm=copy, comment="NDB_TABLE=FULLY_REPLICATEd=1";
--#
-- source: suite/ndb/t/ndb_alter_table.test:451
drop table tbasic;
--#
-- source: suite/ndb/t/ndb_alter_table2.test:25
INSERT INTO t1 VALUES (9411,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:29
INSERT INTO t1 VALUES (9412,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:33
INSERT INTO t1 VALUES (9413,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:37
INSERT INTO t1 VALUES (9414,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:41
INSERT INTO t1 VALUES (9415,9412);
--#
-- source: suite/ndb/t/ndb_alter_table2.test:65
CREATE TABLE t1 (
  a INT NOT NULL PRIMARY KEY,
  b INT NOT NULL,
  c INT NOT NULL
) ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:8
create table t1 ( a int primary key, b varchar(10), c varchar(10), index (b) )
engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:10
insert into t1 values (1,'one','one'), (2,'two','two'), (3,'three','three');
--#
-- source: suite/ndb/t/ndb_alter_table3.test:11
create index c on t1(c);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:14
select * from t1 where c = 'two';
--#
-- source: suite/ndb/t/ndb_alter_table3.test:16
alter table t1 drop index c;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:24
create table t3 (a int primary key) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:30
alter table t3 rename t4;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:48
drop table if exists t6;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:50
create table t6 (a int primary key ,b int) engine=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:51
insert into t6 values(1,12), (2,12);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:53
alter table t6 add unique key ui_t(b);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:54
delete from t6;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:68
create table t1(
  a int primary key,
  b int unique key
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:74
create table t2(
  a int,
  b int,
  c int unique key,
  constraint fk1 foreign key (a) references t1(a),
  constraint fk2 foreign key (b) references t1(b)
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:88
create index id1 on t2(a);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:94
insert into t1 values (1,10), (2,20), (3,30), (4,40);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:95
insert into t2 values (1,10,100), (2,20,200);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:101
insert into t2 values (5,50,500);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:104
create table t3(
  a int,
  constraint fk3 foreign key (a) references t2(c)
)engine = ndb;
--#
-- source: suite/ndb/t/ndb_alter_table3.test:110
create unique index id2 on t2(b);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:118
insert into t2 values (3,30,300), (4,40,400);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:125
insert into t3 values (100), (200);
--#
-- source: suite/ndb/t/ndb_alter_table3.test:127
insert into t3 values (500);
--#
-- source: suite/ndb/t/ndb_alter_table_backup.test:23
call mtr.add_suppression("Table upgrade required");
--#
-- source: suite/ndb/t/ndb_alter_table_backup.test:24
call mtr.add_suppression("Table definition contains obsolete data types");
--#
-- source: suite/ndb/t/ndb_alter_table_backup.test:25
call mtr.add_suppression("Failed to create entry in DD");
--#
-- source: suite/ndb/t/ndb_alter_table_backup.test:26
call mtr.add_suppression("Failed to install table");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:14
CREATE VIEW ndb_show_tables_results AS
  SELECT
    id,
     
    'UserTable' AS type,
     
    CONCAT("'", CONCAT(SUBSTRING_INDEX(fq_name, "/", -1), "'")) AS name
  FROM ndbinfo.dict_obj_info WHERE type = 2  ;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:30
CREATE TABLE t1 (a INT UNSIGNED KEY, b INT UNSIGNED, e INT UNIQUE, f TEXT) ROW_FORMAT=DYNAMIC ENGINE NDB;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:31
INSERT INTO t1 values (1,1,1,"One");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:33
set @t1_id = (select id from ndb_show_tables_results where name like '%t1%' and type like '%UserTable%');
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:39
ALTER TABLE t1 CHANGE b c INT UNSIGNED ;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:41
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%' and type like '%UserTable%';
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:45
INSERT INTO t1 values (2,2,2,"Two");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:48
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE c D INT UNSIGNED;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:50
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%'

--source show_attributes.inc

INSERT INTO t1 values (3,3,3,"Three");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:57
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE D d INT UNSIGNED;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:59
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%'

--source show_attributes.inc

INSERT INTO t1 values (4,4,4,"Four");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:66
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE f t TEXT;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:68
select name from ndb_show_tables_results where id = @t1_id and name like '%t1%'

--source show_attributes.inc

INSERT INTO t1 values (5,5,5,"Five");
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:75
ALTER TABLE t1 ALGORITHM=INPLACE, ADD extra1 VARCHAR(10);
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:76
ALTER TABLE t1 ALGORITHM=INPLACE, ADD extra2 VARCHAR(10);
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:77
UPDATE t1 set extra1="XXXX", extra2="YYYY";
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:80
ALTER TABLE t1 ALGORITHM=INPLACE, RENAME COLUMN extra1 TO extra2, RENAME COLUMN extra2 TO extra1;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:129
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE d a INT UNSIGNED;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:133
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE a pk INT UNSIGNED;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:137
ALTER TABLE t1 ALGORITHM=INPLACE, CHANGE e ue INT;
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:141
ALTER TABLE t1 ALGORITHM=INPLACE, RENAME COLUMN D TO D2, ADD t2 CHAR(10);
--#
-- source: suite/ndb/t/ndb_alter_table_column_online.test:148
DROP VIEW ndb_show_tables_results;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:13
set @global_fully_replicated=@@global.ndb_fully_replicated;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:14
set @global_read_backup=@@global.ndb_read_backup;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:23
CREATE TABLE t (x int primary key)
  ENGINE=ndbcluster;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:26
ALTER TABLE t ALGORITHM=copy, ADD COLUMN y int;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:35
CREATE TABLE t (x int primary key)
  ENGINE=ndbcluster comment="A comment";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:39
ALTER TABLE t algorithm=copy, comment="NDB_TABLE=NOLOGGING=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:41
ALTER TABLE t algorithm=inplace, comment="NDB_TABLE=NOLOGGING=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:49
ALTER TABLE t ALGORITHM=copy, comment="NDB_TABLE=NOLOGGING=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:57
set session ndb_table_no_logging=1;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:59
ALTER TABLE t algorithm=copy, comment="NDB_TABLE=READ_BACKUP=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:60
set session ndb_table_no_logging=0;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:67
CREATE TABLE t30 (col1 int PRIMARY KEY, col2 int)
  ENGINE=ndb COMMENT="NDB_TABLE=NOLOGGING=1,READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:69
ALTER TABLE t30 ALGORITHM=inplace,
  COMMENT="NDB_TABLE=FULLY_REPLICATED=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:71
ALTER TABLE t30 ALGORITHM=COPY,
  COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_NODE";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:73
SHOW CREATE TABLE t30;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:80
ALTER TABLE t30 ALGORITHM=inplace, COMMENT="NDB_TABLE=FULLY_REPLICATED=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:82
ALTER TABLE t30 ALGORITHM=copy, COMMENT="NDB_TABLE=FULLY_REPLICATED=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:83
drop table t30;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:90
CREATE TABLE t30 (col1 int PRIMARY KEY, col2 int) ENGINE=ndb
COMMENT="NDB_TABLE=NOLOGGING=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:99
ALTER TABLE t30 algorithm=copy, comment="NDB_TABLE=READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:108
CREATE TABLE t30 (col1 int PRIMARY KEY, col2 int)
  ENGINE=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:111
ALTER TABLE t30 ALGORITHM=inplace, COMMENT="NDB_TABLE=NOLOGGING=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:112
ALTER TABLE t30 ALGORITHM=copy, COMMENT="NDB_TABLE=NOLOGGING=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:118
ALTER TABLE t30 ALGORITHM=COPY,
  COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:121
ALTER TABLE t30 ALGORITHM=COPY, COMMENT="NDB_TABLE=FULLY_REPLICATED=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:136
ALTER TABLE t ALGORITHM=inplace, comment="A comment";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:142
ALTER TABLE t ALGORITHM=inplace, comment="NDB_TABLE=READ_BACKUP=1";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:148
CREATE TABLE t (a int primary key)
 COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM" engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:150
ALTER TABLE t ALGORITHM=inplace,
 COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RP_BY_LDM";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:158
ALTER TABLE t ALGORITHM=inplace,
 COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:160
ALTER TABLE t ALGORITHM=copy,
 COMMENT="NDB_TABLE=PARTITION_BALANCE=FOR_RA_BY_LDM";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:173
CREATE TABLE t1 (a int PRIMARY KEY) engine=ndbcluster
  COMMENT="NDB_TABLE=NOLOGGING=1,READ_BACKUP=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:176
ALTER TABLE t1 ALGORITHM=inplace, COMMENT="NDB_TABLE=NOLOGGING=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:177
ALTER TABLE t1 COMMENT="NDB_TABLE=NOLOGGING=0";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:185
CREATE TABLE t1 (a int PRIMARY KEY) engine=ndbcluster
  COMMENT="NDB_TABLE=PARTITION_BALANCE=unknown_part_bal";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:188
ALTER TABLE t1 ALGORITHM=inplace,
  COMMENT="NDB_TABLE=PARTITION_BALANCE=unknown_part_bal";
--#
-- source: suite/ndb/t/ndb_alter_table_comment.test:190
ALTER TABLE t1 ALGORITHM=copy,
  COMMENT="NDB_TABLE=PARTITION_BALANCE=unknown_part_bal";
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:18
create table cambridge (a int primary key, b int, c int, d int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:19
insert into cambridge values (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:21
create table oxford(a int primary key, b int, c text, d int) engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:22
insert into oxford values 
  (1,1,repeat('B', 1000), 1),
  (2,2,repeat('B', 1000), 2),
  (3,3,repeat('B', 1000), 3),
  (4,4,repeat('B', 1000), 4),
  (5,5,repeat('B', 1000), 5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:79
update cambridge set b=a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:80
alter table cambridge add unique(b);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:83
create table bristol
  (a int primary key, b int, c int, 
   foreign key (b) references cambridge (b) on update cascade on delete cascade)
  engine=ndb;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:88
insert into bristol values (2,2,2), (3,3,3), (4,4,4), (5,5,5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:107
drop table bristol;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:141
alter table test.cambridge add column d int;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:162
alter table test.oxford add column d int;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:292
select a from cambridge order by a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:294
insert into bristol select a,a,a from cambridge;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:326
update cambridge set c=a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:327
select a,c from cambridge order by a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:329
set DEBUG_SYNC= 'ndb.after_commit_count_check SIGNAL alter_waiting WAIT_FOR alter_go';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:334
set DEBUG_SYNC= 'now WAIT_FOR alter_waiting';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:338
insert into test.cambridge values 
  (20,20,20,20),
  (21,21,21,21),
  (22,22,22,22),
  (23,23,23,23);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:344
update test.cambridge set c=1000;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:345
delete from test.cambridge where a=6;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:348
select a,c from test.cambridge order by a;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:351
set DEBUG_SYNC= 'now SIGNAL alter_go';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:361
set DEBUG_SYNC='RESET';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:365
drop table oxford;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:366
drop table cambridge;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:373
create table mab_rp (a int primary key, b int, c int, d int) engine=ndb COMMENT='NDB_TABLE=READ_BACKUP=0';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:374
create table mab_rb (a int primary key, b int, c int, d int) engine=ndb COMMENT='NDB_TABLE=READ_BACKUP=1';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:375
create table mab_fr (a int primary key, b int, c int, d int) engine=ndb COMMENT='NDB_TABLE=FULLY_REPLICATED=1';
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:378
insert into mab_rp values (1,1,1,1), (2,2,2,2), (3,3,3,3), (4,4,4,4), (5,5,5,5);
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:379
insert into mab_rp select a+5, b+5, c+5, d+5 from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:380
insert into mab_rp select a+10, b+10, c+10, d+10 from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:381
insert into mab_rp select a+20, b+20, c+20, d+20 from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:383
insert into mab_rb select * from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:384
insert into mab_fr select * from mab_rp;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:387
update mab_rp set b=b+1;
--#
-- source: suite/ndb/t/ndb_alter_table_copy_check.test:388
update mab_rb set b=b+1;
