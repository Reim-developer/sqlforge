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
-- source: t/ps_11bugs.test:73
set @arg07= '1';
--#
-- source: t/ps_11bugs.test:73
set @arg08= 1.1;
--#
-- source: t/ps_11bugs.test:73
set @arg09= '100100100';
--#
-- source: t/ps_11bugs.test:73
set @arg10= '12:34:56';
--#
-- source: t/ps_11bugs.test:74
set @arg11= 'row_1';
--#
-- source: t/ps_11bugs.test:74
set @arg12= 1;
--#
-- source: t/ps_11bugs.test:74
set @arg13= 1.1;
--#
-- source: t/ps_11bugs.test:74
set @arg14= 111;
--#
-- source: t/ps_11bugs.test:74
set @arg15= 'row_one';
--#
-- source: t/ps_11bugs.test:75
set @arg16= '2004-10-12';
--#
-- source: t/ps_11bugs.test:75
set @arg17= '1';
--#
-- source: t/ps_11bugs.test:75
set @arg18= 1.1;
--#
-- source: t/ps_11bugs.test:75
set @arg19= '100100100';
--#
-- source: t/ps_11bugs.test:75
set @arg20= '12:34:56';
--#
-- source: t/ps_11bugs.test:76
execute st_1644 using @arg01, @arg02, @arg03, @arg04, @arg05, @arg06, @arg07, @arg08, @arg09, @arg10,
                      @arg11, @arg12, @arg13, @arg14, @arg15, @arg16, @arg17, @arg18, @arg19, @arg20;
--#
-- source: t/ps_11bugs.test:79
set @arg01= NULL;
--#
-- source: t/ps_11bugs.test:79
set @arg02= NULL;
--#
-- source: t/ps_11bugs.test:79
set @arg03= NULL;
--#
-- source: t/ps_11bugs.test:79
set @arg04= NULL;
--#
-- source: t/ps_11bugs.test:79
set @arg05= NULL;
--#
-- source: t/ps_11bugs.test:80
set @arg06= NULL;
--#
-- source: t/ps_11bugs.test:80
set @arg07= NULL;
--#
-- source: t/ps_11bugs.test:80
set @arg08= NULL;
--#
-- source: t/ps_11bugs.test:80
set @arg09= NULL;
--#
-- source: t/ps_11bugs.test:80
set @arg10= NULL;
--#
-- source: t/ps_11bugs.test:81
set @arg11= NULL;
--#
-- source: t/ps_11bugs.test:81
set @arg12= NULL;
--#
-- source: t/ps_11bugs.test:81
set @arg13= NULL;
--#
-- source: t/ps_11bugs.test:81
set @arg14= NULL;
--#
-- source: t/ps_11bugs.test:81
set @arg15= NULL;
--#
-- source: t/ps_11bugs.test:82
set @arg16= NULL;
--#
-- source: t/ps_11bugs.test:82
set @arg17= NULL;
--#
-- source: t/ps_11bugs.test:82
set @arg18= NULL;
--#
-- source: t/ps_11bugs.test:82
set @arg19= NULL;
--#
-- source: t/ps_11bugs.test:82
set @arg20= NULL;
--#
-- source: t/ps_11bugs.test:86
set @arg01= 'row_3';
--#
-- source: t/ps_11bugs.test:86
set @arg02= 3;
--#
-- source: t/ps_11bugs.test:86
set @arg03= 3.3;
--#
-- source: t/ps_11bugs.test:86
set @arg04= 333;
--#
-- source: t/ps_11bugs.test:86
set @arg05= 'row_three';
--#
-- source: t/ps_11bugs.test:87
set @arg07= '3';
--#
-- source: t/ps_11bugs.test:87
set @arg08= 3.3;
--#
-- source: t/ps_11bugs.test:87
set @arg09= '300300300';
--#
-- source: t/ps_11bugs.test:88
set @arg11= 'row_3';
--#
-- source: t/ps_11bugs.test:88
set @arg12= 3;
--#
-- source: t/ps_11bugs.test:88
set @arg13= 3.3;
--#
-- source: t/ps_11bugs.test:88
set @arg14= 333;
--#
-- source: t/ps_11bugs.test:88
set @arg15= 'row_three';
--#
-- source: t/ps_11bugs.test:89
set @arg17= '3';
--#
-- source: t/ps_11bugs.test:89
set @arg18= 3.3;
--#
-- source: t/ps_11bugs.test:89
set @arg19= '300300300';
--#
-- source: t/ps_11bugs.test:102
create table t1(
   cola varchar(50) not null,
   colb varchar(8) not null,
   colc varchar(12) not null,
   cold varchar(2) not null,
   primary key (cola, colb, cold));
--#
-- source: t/ps_11bugs.test:109
create table t2(
   cola varchar(50) not null,
   colb varchar(8) not null,
   colc varchar(2) not null,
   cold float,
   primary key (cold));
--#
-- source: t/ps_11bugs.test:116
insert into t1 values ('aaaa', 'yyyy', 'yyyy-dd-mm', 'R');
--#
-- source: t/ps_11bugs.test:118
insert into t2 values ('aaaa', 'yyyy', 'R', 203), ('bbbb', 'zzzz', 'C', 201);
--#
-- source: t/ps_11bugs.test:120
prepare st_1676 from 'select a.cola, a.colb, a.cold from t1 a, t2 b where a.cola = ? and a.colb = ? and a.cold = ? and b.cola = a.cola and b.colb = a.colb and b.colc = a.cold';
--#
-- source: t/ps_11bugs.test:122
set @arg0= "aaaa";
--#
-- source: t/ps_11bugs.test:123
set @arg1= "yyyy";
--#
-- source: t/ps_11bugs.test:124
set @arg2= "R";
--#
-- source: t/ps_11bugs.test:126
execute st_1676 using @arg0, @arg1, @arg2;
--#
-- source: t/ps_11bugs.test:139
explain select * from t1 where 3 in (select (1+1) union select 1);
--#
-- source: t/ps_11bugs.test:141
select * from t1 where 3 in (select (1+1) union select 1);
--#
-- source: t/ps_11bugs.test:143
prepare st_18492 from 'select * from t1 where 3 in (select (1+1) union select 1)';
--#
-- source: t/ps_11bugs.test:144
execute st_18492;
--#
-- source: t/ps_11bugs.test:151
create table t1 (a int, b varchar(4));
--#
-- source: t/ps_11bugs.test:152
create table t2 (a int, b varchar(4), primary key(a));
--#
-- source: t/ps_11bugs.test:154
prepare stmt1 from 'insert into t1 (a, b) values (?, ?)';
--#
-- source: t/ps_11bugs.test:155
prepare stmt2 from 'insert into t2 (a, b) values (?, ?)';
--#
-- source: t/ps_11bugs.test:157
set @intarg= 11;
--#
-- source: t/ps_11bugs.test:158
set @varchararg= '2222';
--#
-- source: t/ps_11bugs.test:159
execute stmt1 using @intarg, @varchararg;
--#
-- source: t/ps_11bugs.test:160
execute stmt2 using @intarg, @varchararg;
--#
-- source: t/ps_11bugs.test:161
set @intarg= 12;
--#
-- source: t/ps_11bugs.test:162
execute stmt1 using @intarg, @UNDEFINED;
--#
-- source: t/ps_11bugs.test:163
execute stmt2 using @intarg, @UNDEFINED;
--#
-- source: t/ps_11bugs.test:164
set @intarg= 13;
--#
-- source: t/ps_11bugs.test:165
execute stmt1 using @UNDEFINED, @varchararg;
--#
-- source: t/ps_11bugs.test:167
execute stmt2 using @UNDEFINED, @varchararg;
--#
-- source: t/ps_11bugs.test:168
set @intarg= 14;
--#
-- source: t/ps_11bugs.test:169
set @nullarg= Null;
--#
-- source: t/ps_11bugs.test:170
execute stmt1 using @UNDEFINED, @nullarg;
--#
-- source: t/ps_11bugs.test:172
execute stmt2 using @nullarg, @varchararg;
--#
-- source: t/ps_11bugs.test:186
PREPARE stmt FROM 'select 1 from `t1` where `a` = any (select (@@tmpdir))';
--#
-- source: t/ps_11bugs.test:192
INSERT INTO t2 VALUES (400000), (400001);
--#
-- source: t/ps_11bugs.test:194
SET @@sort_buffer_size=400000;
--#
-- source: t/ps_11bugs.test:198
CREATE FUNCTION p1(i INT) RETURNS INT
BEGIN
  SET @@sort_buffer_size= i;
  RETURN i + 1;
END|

DELIMITER ;|

SELECT * FROM t2 WHERE a = @@sort_buffer_size AND p1(@@sort_buffer_size + 1) > a - 1;

DROP TABLE t2;
DROP FUNCTION p1;


SELECT CONCAT(@@sort_buffer_size);
SELECT LEFT("12345", @@ft_boolean_syntax);

SET @@sort_buffer_size=DEFAULT;

--echo End of 5.0 tests.

--echo 
--echo 
--echo 

CREATE USER test_user1@'localhost';


PREPARE stmt FROM "SET PASSWORD FOR test_user1@'localhost' = 'SoSecret'";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;


--error ER_PARSE_ERROR
SET PASSWORD FOR @'localhost' = 'SoSecret';
--error ER_PARSE_ERROR
PREPARE stmt FROM "SET PASSWORD FOR @'localhost' = 'SoSecret'";


--error ER_PARSE_ERROR
SET PASSWORD FOR test_user1@'localhost' = NULL;
--error ER_PARSE_ERROR
PREPARE stmt FROM "SET PASSWORD FOR test_user1@'localhost' = NULL";


PREPARE stmt FROM "SET PASSWORD FOR test_user2@'localhost' = 'SoSecret'";
--error ER_PASSWORD_NO_MATCH
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

DROP USER test_user1@'localhost';

--echo 
--echo 
--echo 
--echo 

create table t6(a decimal(3,2));
prepare s from 'select a<cast(? as signed) from t6';
insert into t6 values(6.2);
set @a=8;
execute s using @a;
set @a=5;
execute s using @a;
drop table t6;

--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 
--echo 

SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
PREPARE stmt FROM "SELECT * FROM mysql.user LIMIT 0";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "CREATE TABLE t1 AS SELECT * FROM mysql.user LIMIT 0";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "INSERT INTO t1 SELECT * FROM mysql.user LIMIT 1";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "UPDATE t1 SET user='mno'
                   WHERE EXISTS (SELECT * FROM mysql.user LIMIT 1)";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

PREPARE stmt FROM "DELETE FROM t1
                   WHERE EXISTS (SELECT * FROM mysql.user LIMIT 1)";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
DROP TABLE t1;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

--echo 
--echo 
PREPARE stmt FROM "SELECT * FROM mysql.user LIMIT 0 LOCK IN SHARE MODE";
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

--echo End of 8.0 tests.
--#
-- source: t/ps_1general.test:21
drop table if exists t5, t6, t7, t8;
--#
-- source: t/ps_1general.test:22
drop database if exists mysqltest ;
--#
-- source: t/ps_1general.test:26
drop database if exists testtets;
--#
-- source: t/ps_1general.test:32
select '------ basic tests ------' as test_sequence ;
--#
-- source: t/ps_1general.test:54
PREPARE stmt FROM ' select * from t1 where a = ? ' ;
--#
-- source: t/ps_1general.test:65
SET @var= 2 ;
--#
-- source: t/ps_1general.test:66
EXECUTE stmt USING @var ;
--#
-- source: t/ps_1general.test:68
select * from t1 where a = @var ;
--#
-- source: t/ps_1general.test:74
DEALLOCATE PREPARE stmt ;
--#
-- source: t/ps_1general.test:78
prepare stmt1 from ' select 1 as my_col ' ;
--#
-- source: t/ps_1general.test:80
prepare stmt1 from ' select ? as my_col ' ;
--#
-- source: t/ps_1general.test:83
prepare ;
--#
-- source: t/ps_1general.test:85
prepare stmt1 ;
--#
-- source: t/ps_1general.test:87
prepare stmt1 from ;
--#
-- source: t/ps_1general.test:89
prepare_garbage stmt1 from ' select 1 ' ;
--#
-- source: t/ps_1general.test:91
prepare stmt1 from_garbage ' select 1 ' ;
--#
-- source: t/ps_1general.test:95
prepare from ' select 1 ' ;
--#
-- source: t/ps_1general.test:97
prepare stmt1 ' select 1 ' ;
--#
-- source: t/ps_1general.test:99
prepare ? from ' select ? as my_col ' ;
--#
-- source: t/ps_1general.test:101
set @arg00='select 1 as my_col';
--#
-- source: t/ps_1general.test:102
prepare stmt1 from @arg00;
--#
-- source: t/ps_1general.test:104
set @arg00='';
--#
-- source: t/ps_1general.test:107
set @arg00=NULL;
--#
-- source: t/ps_1general.test:112
prepare stmt1 from ' select * from t1 where a <= 2 ' ;
--#
-- source: t/ps_1general.test:115
prepare stmt1 from ' select * from t1 where x <= 2 ' ;
--#
-- source: t/ps_1general.test:119
prepare stmt1 from ' insert into t1(a,x) values(?,?) ' ;
--#
-- source: t/ps_1general.test:121
prepare stmt1 from ' insert into t1(x,a) values(?,?) ' ;
--#
-- source: t/ps_1general.test:123
drop table if exists not_exist ;
--#
-- source: t/ps_1general.test:127
prepare stmt1 from ' select * from not_exist where a <= 2 ' ;
--#
-- source: t/ps_1general.test:140
execute never_prepared ;
--#
-- source: t/ps_1general.test:150
create table t5
(
  a int primary key,
  b char(30),
  c int
);
--#
-- source: t/ps_1general.test:156
insert into t5( a, b, c) values( 1, 'original table', 1);
--#
-- source: t/ps_1general.test:157
prepare stmt2 from ' select * from t5 ' ;
--#
-- source: t/ps_1general.test:158
execute stmt2 ;
--#
-- source: t/ps_1general.test:159
drop table t5 ;
--#
-- source: t/ps_1general.test:172
insert into t5( a, b, c) values( 9, 'recreated table', 9);
--#
-- source: t/ps_1general.test:177
create table t5
(
  a int primary key,
  c int,
  b char(30)
);
--#
-- source: t/ps_1general.test:188
create table t5
(
  a int primary key,
  b char(30),
  c int,
  d timestamp default '2008-02-23 09:23:45'
);
--#
-- source: t/ps_1general.test:200
create table t5
(
  a int primary key,
  d timestamp default '2008-02-23 09:23:45',
  b char(30),
  c int
);
--#
-- source: t/ps_1general.test:212
create table t5
(
  a timestamp default '2004-02-29 18:01:59',
  b char(30),
  c int
);
--#
-- source: t/ps_1general.test:218
insert into t5( b, c) values( 'recreated table', 9);
--#
-- source: t/ps_1general.test:223
create table t5
(
  f1 int primary key,
  f2 char(30),
  f3 int
);
--#
-- source: t/ps_1general.test:229
insert into t5( f1, f2, f3) values( 9, 'recreated table', 9);
--#
-- source: t/ps_1general.test:238
set @arg01='two' ;
--#
-- source: t/ps_1general.test:239
prepare stmt1 from ' select * from t1 where a <= ? ' ;
--#
-- source: t/ps_1general.test:246
execute stmt1 using @arg00, @arg01;
--#
-- source: t/ps_1general.test:248
execute stmt1 using @not_set;
--#
-- source: t/ps_1general.test:253
deallocate prepare never_prepared ;
--#
-- source: t/ps_1general.test:261
create table t5
(
  a int primary key,
  b char(10)
);
--#
-- source: t/ps_1general.test:266
prepare stmt2 from ' select a,b from t5 where a <= 2 ' ;
--#
-- source: t/ps_1general.test:273
prepare stmt1 from ' select a from t1 where a <= 2 ' ;
--#
-- source: t/ps_1general.test:274
prepare stmt2 from ' select b from t1 where a <= 2 ' ;
--#
-- source: t/ps_1general.test:279
prepare stmt2 from ' select a from t1 where a <= 2 ' ;
--#
-- source: t/ps_1general.test:287
select '------ show and misc tests ------' as test_sequence ;
--#
-- source: t/ps_1general.test:293
create table t2 
(
  a int primary key, b char(10)
);
--#
-- source: t/ps_1general.test:299
prepare stmt4 from ' show databases like ''mysql'' ';
--#
-- source: t/ps_1general.test:301
prepare stmt4 from ' show tables from test like ''t2%'' ';
--#
-- source: t/ps_1general.test:303
prepare stmt4 from ' show columns from t2 where field in (select ?) ';
--#
-- source: t/ps_1general.test:304
SET @arg00="a";
--#
-- source: t/ps_1general.test:305
execute stmt4 using @arg00;
--#
-- source: t/ps_1general.test:306
SET @arg00="b";
--#
-- source: t/ps_1general.test:308
SET @arg00=1;
--#
-- source: t/ps_1general.test:313
prepare stmt4 from ' show columns from t2 from test like ''a%'' ';
--#
-- source: t/ps_1general.test:315
create index t2_idx on t2(b);
--#
-- source: t/ps_1general.test:317
prepare stmt4 from ' show index from t2 from test ';
--#
-- source: t/ps_1general.test:319
prepare stmt4 from ' show table status from test like ''t2%'' ';
--#
-- source: t/ps_1general.test:326
prepare stmt4 from ' show table status from test like ''t9%'' ';
--#
-- source: t/ps_1general.test:331
prepare stmt4 from ' show status like ''Threads_running'' ';
--#
-- source: t/ps_1general.test:334
prepare stmt4 from ' show variables like ''sql_mode'' ';
--#
-- source: t/ps_1general.test:336
prepare stmt4 from ' show engine myisam logs ';
--#
-- source: t/ps_1general.test:338
prepare stmt4 from ' show grants for user ';
--#
-- source: t/ps_1general.test:339
prepare stmt4 from ' show create table t2 ';
--#
-- source: t/ps_1general.test:340
prepare stmt4 from ' show binary log status ';
--#
-- source: t/ps_1general.test:341
prepare stmt4 from ' show binary logs ';
--#
-- source: t/ps_1general.test:342
prepare stmt4 from ' show replica status ';
--#
-- source: t/ps_1general.test:344
prepare stmt4 from ' show warnings limit 20 ';
--#
-- source: t/ps_1general.test:346
prepare stmt4 from ' show errors limit 20 ';
--#
-- source: t/ps_1general.test:347
prepare stmt4 from ' show storage engines ';
--#
-- source: t/ps_1general.test:358
drop table if exists t5;
--#
-- source: t/ps_1general.test:360
prepare stmt1 from ' drop table if exists t5 ' ;
--#
-- source: t/ps_1general.test:362
prepare stmt1 from ' drop table t5 ' ;
--#
-- source: t/ps_1general.test:376
prepare stmt1 from ' SELECT @@version ' ;
--#
-- source: t/ps_1general.test:384
prepare stmt_do from ' do @var:=  (1 in (select a from t1)) ' ;
--#
-- source: t/ps_1general.test:385
prepare stmt_set from ' set @var= (1 in (select a from t1)) ' ;
--#
-- source: t/ps_1general.test:389
execute stmt_do ;
--#
-- source: t/ps_1general.test:391
select @var as 'content of @var is:' ;
--#
-- source: t/ps_1general.test:393
execute stmt_set ;
--#
-- source: t/ps_1general.test:401
drop table if exists t5 ;
--#
-- source: t/ps_1general.test:403
create table t5 (a int) ;
--#
-- source: t/ps_1general.test:404
prepare stmt_do from ' do @var:=  (1 in (select a from t5)) ' ;
--#
-- source: t/ps_1general.test:405
prepare stmt_set from ' set @var= (1 in (select a from t5)) ' ;
--#
-- source: t/ps_1general.test:420
deallocate prepare stmt_do ;
--#
-- source: t/ps_1general.test:421
deallocate prepare stmt_set ;
--#
-- source: t/ps_1general.test:425
prepare stmt1 from ' prepare stmt2 from '' select 1 ''  ' ;
--#
-- source: t/ps_1general.test:427
prepare stmt1 from ' execute stmt2 ' ;
--#
-- source: t/ps_1general.test:429
prepare stmt1 from ' deallocate prepare never_prepared ' ;
--#
-- source: t/ps_1general.test:433
prepare stmt1 from 'alter view v1 as select 2';
--#
-- source: t/ps_1general.test:437
prepare stmt4 from ' use test ' ;
--#
-- source: t/ps_1general.test:440
prepare stmt3 from ' create database mysqltest ';
--#
-- source: t/ps_1general.test:441
create database mysqltest ;
--#
-- source: t/ps_1general.test:442
prepare stmt3 from ' drop database mysqltest ';
--#
-- source: t/ps_1general.test:443
drop database mysqltest ;
--#
-- source: t/ps_1general.test:447
prepare stmt3 from ' describe t2 ';
--#
-- source: t/ps_1general.test:448
execute stmt3;
--#
-- source: t/ps_1general.test:449
drop table t2 ;
--#
-- source: t/ps_1general.test:454
prepare stmt3 from ' lock tables t1 read ' ;
--#
-- source: t/ps_1general.test:456
prepare stmt3 from ' unlock tables ' ;
--#
-- source: t/ps_1general.test:555
prepare stmt_drop from ' drop table if exists t2 ' ;
--#
-- source: t/ps_1general.test:561
prepare stmt_create from ' create table t2 (
                             a int primary key, b char(10)) ';
--#
-- source: t/ps_1general.test:564
prepare stmt3 from ' create table t3 like t2 ';
--#
-- source: t/ps_1general.test:570
prepare stmt3 from ' create table t3 (m int) select ? as m ' ;
--#
-- source: t/ps_1general.test:572
execute stmt3 using @arg00;
--#
-- source: t/ps_1general.test:573
select m from t3;
--#
-- source: t/ps_1general.test:576
prepare stmt3 from ' create index t2_idx on t2(b) ';
--#
-- source: t/ps_1general.test:577
prepare stmt3 from ' drop index t2_idx on t2 ' ;
--#
-- source: t/ps_1general.test:578
prepare stmt3 from ' alter table t2 drop primary key ';
--#
-- source: t/ps_1general.test:582
drop table if exists new_t2;
--#
-- source: t/ps_1general.test:584
prepare stmt3 from ' rename table t2 to new_t2 ';
--#
-- source: t/ps_1general.test:588
rename table new_t2 to t2;
--#
-- source: t/ps_1general.test:592
prepare stmt1 from ' rename table t5 to t6, t7 to t8 ' ;
--#
-- source: t/ps_1general.test:597
create table t7 (a int) ;
--#
-- source: t/ps_1general.test:603
rename table t6 to t5, t8 to t7 ;
--#
-- source: t/ps_1general.test:606
drop table t6, t8 ;
--#
-- source: t/ps_1general.test:611
select '------ big statement tests ------' as test_sequence ;
--#
-- source: t/ps_1general.test:622
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 AND
1 = 1 ;
--#
-- source: t/ps_1general.test:679
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' AND
'1234567890123456789012345678901234567890123456789012345678901234567890'
= '1234567890123456789012345678901234567890123456789012345678901234567890' ;
--#
-- source: t/ps_1general.test:705
set @arg00= 1;
--#
-- source: t/ps_1general.test:706
set @arg01= 1;
--#
-- source: t/ps_1general.test:708
set @arg03= 1;
--#
-- source: t/ps_1general.test:709
set @arg04= 1;
--#
-- source: t/ps_1general.test:710
set @arg05= 1;
--#
-- source: t/ps_1general.test:711
set @arg06= 1;
--#
-- source: t/ps_1general.test:712
set @arg07= 1;
--#
-- source: t/ps_1general.test:713
set @arg10= 1;
--#
-- source: t/ps_1general.test:714
set @arg11= 1;
--#
-- source: t/ps_1general.test:716
set @arg13= 1;
--#
-- source: t/ps_1general.test:717
set @arg14= 1;
--#
-- source: t/ps_1general.test:718
set @arg15= 1;
--#
-- source: t/ps_1general.test:719
set @arg16= 1;
--#
-- source: t/ps_1general.test:720
set @arg17= 1;
--#
-- source: t/ps_1general.test:721
set @arg20= 1;
--#
-- source: t/ps_1general.test:722
set @arg21= 1;
--#
-- source: t/ps_1general.test:723
set @arg22= 1;
--#
-- source: t/ps_1general.test:724
set @arg23= 1;
--#
-- source: t/ps_1general.test:725
set @arg24= 1;
--#
-- source: t/ps_1general.test:726
set @arg25= 1;
--#
-- source: t/ps_1general.test:727
set @arg26= 1;
--#
-- source: t/ps_1general.test:728
set @arg27= 1;
--#
-- source: t/ps_1general.test:729
set @arg30= 1;
--#
-- source: t/ps_1general.test:730
set @arg31= 1;
--#
-- source: t/ps_1general.test:731
set @arg32= 1;
--#
-- source: t/ps_1general.test:732
set @arg33= 1;
--#
-- source: t/ps_1general.test:733
set @arg34= 1;
--#
-- source: t/ps_1general.test:734
set @arg35= 1;
--#
-- source: t/ps_1general.test:735
set @arg36= 1;
--#
-- source: t/ps_1general.test:736
set @arg37= 1;
--#
-- source: t/ps_1general.test:737
set @arg40= 1;
--#
-- source: t/ps_1general.test:738
set @arg41= 1;
--#
-- source: t/ps_1general.test:739
set @arg42= 1;
--#
-- source: t/ps_1general.test:740
set @arg43= 1;
--#
-- source: t/ps_1general.test:741
set @arg44= 1;
--#
-- source: t/ps_1general.test:742
set @arg45= 1;
--#
-- source: t/ps_1general.test:743
set @arg46= 1;
--#
-- source: t/ps_1general.test:744
set @arg47= 1;
--#
-- source: t/ps_1general.test:745
set @arg50= 1;
--#
-- source: t/ps_1general.test:746
set @arg51= 1;
--#
-- source: t/ps_1general.test:747
set @arg52= 1;
--#
-- source: t/ps_1general.test:748
set @arg53= 1;
--#
-- source: t/ps_1general.test:749
set @arg54= 1;
--#
-- source: t/ps_1general.test:750
set @arg55= 1;
--#
-- source: t/ps_1general.test:751
set @arg56= 1;
--#
-- source: t/ps_1general.test:752
set @arg57= 1;
--#
-- source: t/ps_1general.test:753
set @arg60= 1;
--#
-- source: t/ps_1general.test:754
set @arg61= 1;
--#
-- source: t/ps_1general.test:757
select 'ABC' as my_const_col FROM t1 WHERE
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and @arg00=@arg00 and
@arg00=@arg00 ;
--#
-- source: t/ps_1general.test:765
prepare stmt1 from ' select ''ABC'' as my_const_col FROM t1 WHERE
 ? = ?  and  ? = ?  and  ? = ?  and  ? = ?  and
 ? = ?  and  ? = ?  and  ? = ?  and  ? = ?  and
 ? = ?  and  ? = ?  and  ? = ?  and  ? = ?  and
 ? = ?  and  ? = ?  and  ? = ?  and  ? = ?  and
 ? = ?  and  ? = ?  and  ? = ?  and  ? = ?  and
 ? = ?  and  ? = ?  and  ? = ?  and  ? = ?  and
 ? = ?  ' ;
--#
-- source: t/ps_1general.test:773
execute stmt1 using 
@arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, 
@arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00,
@arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, 
@arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, 
@arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, 
@arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, @arg00, 
@arg00, @arg00;
--#
-- source: t/ps_1general.test:781
execute stmt1 using 
@arg00, @arg01, @arg02, @arg03, @arg04, @arg05, @arg06, @arg07, 
@arg10, @arg11, @arg12, @arg13, @arg14, @arg15, @arg16, @arg17,
@arg20, @arg21, @arg22, @arg23, @arg24, @arg25, @arg26, @arg27, 
@arg30, @arg31, @arg32, @arg33, @arg34, @arg35, @arg36, @arg37, 
@arg40, @arg41, @arg42, @arg43, @arg44, @arg45, @arg46, @arg47, 
@arg50, @arg51, @arg52, @arg53, @arg54, @arg55, @arg56, @arg57, 
@arg60, @arg61 ;
--#
-- source: t/ps_1general.test:795
set @col_num= 1000 ;
--#
-- source: t/ps_1general.test:798
set @string= 'create table t5( ' ;
--#
-- source: t/ps_1general.test:805
set @string= concat(@string, 'c0 int)' );
--#
-- source: t/ps_1general.test:807
select @string as "" ;
--#
-- source: t/ps_1general.test:808
prepare stmt1 from @string ;
--#
-- source: t/ps_1general.test:812
set @string= 'insert into t5 values(' ;
--#
-- source: t/ps_1general.test:825
prepare stmt1 from ' select * from t5 ' ;
--#
-- source: t/ps_1general.test:835
drop table t1, t5, t9;
--#
-- source: t/ps_1general.test:842
prepare stmt1 from "select 1 from t1 where 1=(select 1 from t1 having c1)";
--#
-- source: t/ps_1general.test:844
drop prepare stmt1;
--#
-- source: t/ps_2myisam.test:31
drop table if exists t2 ;
--#
-- source: t/ps_2myisam.test:35
insert into t2 values ('Gravedigger'), ('Greed'),('Hollow Dogs') ;
--#
-- source: t/ps_2myisam.test:36
commit ;
--#
-- source: t/ps_2myisam.test:38
prepare stmt1 from ' select s from t2 where match (s) against (?) ' ;
--#
-- source: t/ps_2myisam.test:39
set @arg00='Dogs' ;
--#
-- source: t/ps_2myisam.test:41
prepare stmt1 from ' SELECT s FROM t2
where match (s) against (concat(?,''digger'')) ';
--#
-- source: t/ps_2myisam.test:43
set @arg00='Grave' ;
--#
-- source: t/ps_2myisam.test:51
drop table t1, t9;
--#
-- source: t/ps_4heap.test:22
drop table if exists t1, t9 ;
--#
-- source: t/ps_4heap.test:31
drop table if exists t9;
--#
-- source: t/ps_5merge.test:18
drop table if exists t1, t1_1, t1_2,
     t9, t9_1, t9_2;
--#
-- source: t/ps_5merge.test:23
rename table t1 to t1_1, t9 to t9_1 ;
--#
-- source: t/ps_5merge.test:25
rename table t1 to t1_2, t9 to t9_2 ;
--#
-- source: t/ps_5merge.test:57
drop table t1, t9 ;
--#
-- source: t/ps_5merge.test:87
drop table t1, t1_1, t1_2, 
           t9_1, t9_2, t9;
--#
-- source: t/ps_ddl.test:57
drop procedure if exists p_verify_reprepare_count;
--#
-- source: t/ps_ddl1.test:31
drop view if exists t1;
--#
-- source: t/ps_ddl1.test:32
drop schema if exists mysqltest;
--#
-- source: t/ps_ddl1.test:275
create procedure p1()
begin
  drop temporary table t1;
end|
create function f1() returns int
begin
  call p1();
  return 1;
end|
delimiter ;|

prepare stmt from "select f1() as my_column, a from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

prepare stmt from "select a, f1() as my_column from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

prepare stmt from "select f1() as my_column, count(*) from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

prepare stmt from "select count(*), f1() as my_column from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;


--echo 
prepare stmt from "select 1 as my_column from (select 1) as t2
                   where exists (select f1() from t1)";
execute stmt;
call p_verify_reprepare_count(0);
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;

--echo 
prepare stmt from "select f1()";
execute stmt;
call p_verify_reprepare_count(0);
--error ER_BAD_TABLE_ERROR
execute stmt;
call p_verify_reprepare_count(0);

drop function f1;
drop procedure p1;
deallocate prepare stmt;

--echo 
create temporary table t1 as select 1 as a;
delimiter;
--#
-- source: t/ps_ddl1.test:335
create procedure p1()
begin
  drop temporary table t1;
  create temporary table t1 as select 'abc' as a;
end|
create function f1() returns int
begin
  call p1();
  return 1;
end|
delimiter ;|
prepare stmt from "select count(*), f1() as my_column from t1";
--error ER_CANT_REOPEN_TABLE
execute stmt;
call p_verify_reprepare_count(0);
select * from t1;
deallocate prepare stmt;

prepare stmt from "call p1";
execute stmt;
drop procedure p1;
create schema mysqltest;
delimiter;
--#
-- source: t/ps_ddl1.test:358
create procedure mysqltest.p1()
begin
   drop schema mysqltest;
   create schema mysqltest;
end|
delimiter ;|
--error ER_SP_DOES_NOT_EXIST
execute stmt;
call p_verify_reprepare_count(0);
--error ER_SP_DOES_NOT_EXIST
execute stmt;
call p_verify_reprepare_count(0);
deallocate prepare stmt;
drop schema mysqltest;
drop temporary table t1;




if (0)
{
create temporary table t1 as select 1 as a;
prepare stmt from "select 1 from t1 having count(*) = f1()";
execute stmt;
call p_verify_reprepare_count(0);
deallocate prepare stmt;
drop temporary table t1;
}


--echo 
--echo 
--disable_warnings
drop temporary table if exists t1;
drop table if exists t1, t2;
drop procedure if exists p_verify_reprepare_count;
drop procedure if exists p1;
drop function if exists f1;
drop view if exists t1;
drop schema if exists mysqltest;
--enable_warnings
--#
-- source: t/ps_ddl_myisam.test:5
create procedure p_verify_reprepare_count(expected int)
begin
  declare old_reprepare_count int default @reprepare_count;

  select variable_value from
  performance_schema.session_status where
  variable_name='com_stmt_reprepare'
  into @reprepare_count;

  if old_reprepare_count + expected <> @reprepare_count then
    select concat("Expected: ", expected,
                   ", actual: ", @reprepare_count - old_reprepare_count)
    as "ERROR";
  else
    select '' as "SUCCESS";
  end if;
end|
delimiter ;|
set @reprepare_count= 0;
flush status;


--echo 

create table t1 (a int) engine=MyISAM;

insert into t1 values (1), (2), (3);

prepare stmt from "repair table t1";

execute stmt;

drop table t1;
create table t1 (a1 int, a2 int) engine=myisam;
insert into t1 values (1, 10), (2, 20), (3, 30);

--echo 
execute stmt;

alter table t1 add column b varchar(50) default NULL;
execute stmt;
call p_verify_reprepare_count(0);

alter table t1 drop column b;
execute stmt;
call p_verify_reprepare_count(0);

--echo 

prepare stmt from "analyze table t1";
execute stmt;

drop table t1;
create table t1 (a1 int, a2 int) engine=myisam;
insert into t1 values (1, 10), (2, 20), (3, 30);
--echo 
execute stmt;

alter table t1 add column b varchar(50) default NULL;
execute stmt;

alter table t1 drop column b;
execute stmt;

call p_verify_reprepare_count(0);

--echo 

prepare stmt from "optimize table t1";
execute stmt;

drop table t1;
create table t1 (a1 int, a2 int) engine=myisam;
insert into t1 values (1, 10), (2, 20), (3, 30);

--echo 
execute stmt;

alter table t1 add column b varchar(50) default NULL;
execute stmt;

alter table t1 drop column b;
execute stmt;
call p_verify_reprepare_count(0);

drop table t1;
drop procedure p_verify_reprepare_count;
--#
-- source: t/ps_event.test:6
CREATE TABLE t1(
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user VARCHAR(288) DEFAULT (CURRENT_USER())
);
--#
-- source: t/ps_event.test:11
PREPARE ce FROM 'CREATE EVENT e1 ON SCHEDULE AT CURRENT_TIMESTAMP + INTERVAL 0 SECOND ENABLE DO BEGIN INSERT INTO t1 (id) VALUE (NULL); END';
--#
-- source: t/ps_event.test:12
EXECUTE ce;
--#
-- source: t/ps_event.test:19
DEALLOCATE PREPARE ce;
--#
-- source: t/ps_event.test:104
CREATE PROCEDURE p1()
BEGIN
   PREPARE stmt FROM 'CREATE EVENT e1 ON SCHEDULE EVERY 10 SECOND STARTS NOW() ENDS NOW() + INTERVAL 21 SECOND ON COMPLETION NOT PRESERVE DO SELECT * FROM  LIMIT 1';
END;
$
DELIMITER ;$

--echo 
--error ER_PARSE_ERROR
CALL p1();

DROP PROCEDURE p1;


--echo 

PREPARE ce FROM 'CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DO SELECT 1';
EXECUTE ce;
DROP EVENT IF EXISTS e1;
EXECUTE ce;
DROP EVENT IF EXISTS e1;
DEALLOCATE PREPARE ce;

DELIMITER;
--#
-- source: t/ps_event.test:128
CREATE PROCEDURE event_creator2()
BEGIN
DECLARE CONTINUE HANDLER FOR 1539 SELECT 'Event does not exist' AS 'Error handled:';
DECLARE CONTINUE HANDLER FOR 1537 SELECT 'Event already exists' AS 'Error handled:';

PREPARE ce FROM 'CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND DO SELECT 1';
PREPARE ae FROM 'ALTER EVENT e1 ON SCHEDULE EVERY 1 SECOND DO SELECT 2';
PREPARE de FROM 'DROP EVENT e1';


EXECUTE ae;

EXECUTE de;

EXECUTE ce;

EXECUTE ce;

EXECUTE ae;

EXECUTE de;

EXECUTE de;

DEALLOCATE PREPARE ce;
DEALLOCATE PREPARE ae;
DEALLOCATE PREPARE de;
END$
DELIMITER ;$

CALL event_creator2();

DROP PROCEDURE event_creator2;

--echo 

SET @event_statement = CONCAT(
       'CREATE EVENT e1 ON SCHEDULE EVERY 1 SECOND STARTS NOW() DO',
       ' BEGIN',
       ' INSERT INTO t2 SELECT * FROM t1;',
       ' END');
PREPARE ps FROM @event_statement;
EXECUTE ps;
--error ER_EVENT_ALREADY_EXISTS
EXECUTE ps;
DROP EVENT e1;

DEALLOCATE PREPARE ps;

--echo 
DELIMITER;
--#
-- source: t/ps_grant.test:8
select '------ grant/revoke/drop affects a parallel session test ------'
  as test_sequence ;
--#
-- source: t/ps_grant.test:29
show grants for second_user@localhost ;
--#
-- source: t/ps_grant.test:39
create user second_user@localhost
identified by 'looser' ;
--#
-- source: t/ps_grant.test:41
grant select on mysqltest.t9 to second_user@localhost;
--#
-- source: t/ps_grant.test:55
prepare s_t9 from 'select c1 as my_col 
                                 from t9 where c1= 1' ;
--#
-- source: t/ps_grant.test:57
execute s_t9 ;
--#
-- source: t/ps_grant.test:60
select a as my_col from t1;
--#
-- source: t/ps_grant.test:66
grant select on mysqltest.t1 to second_user@localhost;
--#
-- source: t/ps_grant.test:69
drop table mysqltest.t9 ;
--#
-- source: t/ps_grant.test:80
prepare s_t1 from 'select a as my_col from t1' ;
--#
-- source: t/ps_grant.test:81
execute s_t1 ;
--#
-- source: t/ps_grant.test:85
deallocate prepare s_t9;
--#
-- source: t/ps_grant.test:91
revoke all privileges on mysqltest.t1 from second_user@localhost;
--#
-- source: t/ps_grant.test:110
revoke all privileges, grant option from second_user@localhost ;
--#
-- source: t/ps_grant.test:113
drop user second_user@localhost ;
--#
-- source: t/ps_grant.test:125
create user drop_user@localhost identified by 'looser';
--#
-- source: t/ps_grant.test:126
prepare stmt3 from ' grant all on test.t1 to drop_user@localhost ';
--#
-- source: t/ps_grant.test:127
grant all on test.t1 to drop_user@localhost;
--#
-- source: t/ps_grant.test:128
prepare stmt3 from ' revoke all privileges on test.t1 from 
drop_user@localhost ';
--#
-- source: t/ps_grant.test:130
revoke all privileges on test.t1 from drop_user@localhost ;
--#
-- source: t/ps_grant.test:131
prepare stmt3 from ' drop user drop_user@localhost ';
--#
-- source: t/ps_not_windows.test:13
create procedure proc_1() install plugin my_plug soname '/root/some_plugin.so';
--#
-- source: t/ps_not_windows.test:15
call proc_1();
--#
-- source: t/ps_not_windows.test:20
drop procedure proc_1;
--#
-- source: t/ps_not_windows.test:22
prepare abc from "install plugin my_plug soname '/root/some_plugin.so'";
--#
-- source: t/ps_not_windows.test:24
execute abc;
--#
-- source: t/ps_not_windows.test:27
deallocate prepare abc;
--#
-- source: t/ps_sys_upgrade.test:12
CALL mtr.add_suppression('Found \\d+ sys .*, but expected \\d+. Re-installing the sys schema.');
--#
-- source: t/ps_sys_upgrade.test:27
DROP PROCEDURE sys.ps_setup_save;
--#
-- source: t/ps_sys_upgrade.test:28
DROP PROCEDURE sys.ps_setup_reload_saved;
--#
-- source: t/ps_sys_upgrade.test:35
SELECT ROUTINE_NAME FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'PROCEDURE';
--#
-- source: t/ps_sys_upgrade.test:43
SELECT ROUTINE_NAME FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_SCHEMA = 'sys' AND ROUTINE_TYPE = 'FUNCTION';
--#
-- source: t/ps_sys_upgrade.test:46
DROP VIEW sys.host_summary;
--#
-- source: t/ps_sys_upgrade.test:47
DROP VIEW sys.processlist;
--#
-- source: t/ps_sys_upgrade.test:57
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'VIEW' ORDER BY TABLE_NAME;
--#
-- source: t/ps_sys_upgrade.test:60
DROP TRIGGER sys.sys_config_insert_set_user;
--#
-- source: t/ps_sys_upgrade.test:61
DROP TRIGGER sys.sys_config_update_set_user;
--#
-- source: t/ps_sys_upgrade.test:68
SELECT TRIGGER_NAME FROM INFORMATION_SCHEMA.TRIGGERS WHERE TRIGGER_SCHEMA = 'sys';
--#
-- source: t/ps_sys_upgrade.test:71
DROP TABLE sys.sys_config;
--#
-- source: t/ps_sys_upgrade.test:78
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA = 'sys' AND TABLE_TYPE = 'BASE TABLE';
--#
-- source: t/ps_sys_upgrade.test:87
CALL mtr.add_suppression("'NO_ZERO_DATE', 'NO_ZERO_IN_DATE' and 'ERROR_FOR_DIVISION_BY_ZERO' sql modes should be used with strict mode. They will be merged with strict mode in a future release.");
--#
-- source: t/ps_sys_upgrade.test:88
SET sql_mode= (SELECT replace(@@sql_mode,'NO_ZERO_DATE',''));
--#
-- source: t/ps_sys_upgrade.test:89
SET sql_mode= (SELECT replace(@@sql_mode,'STRICT_TRANS_TABLES',''));
--#
-- source: t/ps_sys_upgrade.test:91
CREATE TABLE mysql.db_backup SELECT * FROM mysql.db;
--#
-- source: t/ps_sys_upgrade.test:93
ALTER TABLE mysql.tables_priv
  MODIFY User char(16) NOT NULL default '',
  MODIFY Grantor char(77) DEFAULT '' NOT NULL;
--#
-- source: t/ps_sys_upgrade.test:96
ALTER TABLE mysql.columns_priv
  MODIFY User char(16) NOT NULL default '';
--#
-- source: t/ps_sys_upgrade.test:98
ALTER TABLE mysql.user
  MODIFY User char(16) NOT NULL default '';
--#
-- source: t/ps_sys_upgrade.test:100
ALTER TABLE mysql.db
  MODIFY User char(16) NOT NULL default '';
--#
-- source: t/ps_sys_upgrade.test:102
ALTER TABLE mysql.procs_priv
  MODIFY User char(16) binary DEFAULT '' NOT NULL,
  MODIFY Grantor char(77) DEFAULT '' NOT NULL;
--#
-- source: t/ps_sys_upgrade.test:111
ALTER TABLE mysql.proxies_priv MODIFY User char(16) binary DEFAULT '' NOT NULL;
--#
-- source: t/ps_sys_upgrade.test:112
ALTER TABLE mysql.proxies_priv MODIFY Proxied_user char(16) binary DEFAULT '' NOT NULL;
--#
-- source: t/ps_sys_upgrade.test:113
ALTER TABLE mysql.proxies_priv MODIFY Grantor char(77) DEFAULT '' NOT NULL;
--#
-- source: t/ps_sys_upgrade.test:116
CALL mtr.add_suppression("Cannot load from .* The table is probably corrupted");
--#
-- source: t/ps_sys_upgrade.test:129
TRUNCATE TABLE mysql.db;
--#
-- source: t/ps_sys_upgrade.test:130
INSERT INTO mysql.db SELECT * FROM mysql.db_backup;
--#
-- source: t/ps_sys_upgrade.test:131
DROP TABLE mysql.db_backup;
--#
-- source: t/ps_type_deduction.test:10
select json_extract(trace,"$.steps[*].statement_parameters") from information_schema.optimizer_trace;
--#
-- source: t/ps_type_deduction.test:20
prepare s from "select ?+11.1";
--#
-- source: t/ps_type_deduction.test:23
prepare s from "select ?+11";
--#
-- source: t/ps_type_deduction.test:28
prepare s from "select ?+?";
--#
-- source: t/ps_type_deduction.test:31
execute s using @a,@a;
--#
-- source: t/ps_type_deduction.test:35
set @a=1e0;
--#
-- source: t/ps_type_deduction.test:38
show status like 'com_stmt_reprepare';
--#
-- source: t/ps_type_deduction.test:45
set @a=11;
--#
-- source: t/ps_type_deduction.test:54
set @a=11.1;
--#
-- source: t/ps_type_deduction.test:62
set @a=11e0;
--#
-- source: t/ps_type_deduction.test:69
set @a='11.1';
--#
-- source: t/ps_type_deduction.test:87
set @a='11.1garbage';
--#
-- source: t/ps_type_deduction.test:88
prepare s from "select 1.0+?";
--#
-- source: t/ps_type_deduction.test:92
prepare s from "select 1e0+?";
--#
-- source: t/ps_type_deduction.test:96
prepare s from "select date(?)";
--#
-- source: t/ps_type_deduction.test:104
prepare s from "select 11.1*(?+?)";
--#
-- source: t/ps_type_deduction.test:108
prepare s from 'select -(?)';
--#
-- source: t/ps_type_deduction.test:111
set @a='1.1';
--#
-- source: t/ps_type_deduction.test:114
set @a=2.2;
--#
-- source: t/ps_type_deduction.test:119
prepare s from 'select cast(? as time), ?+1';
--#
-- source: t/ps_type_deduction.test:120
set @a="14:15:16",@b=3;
--#
-- source: t/ps_type_deduction.test:121
execute s using @a,@b;
--#
-- source: t/ps_type_deduction.test:122
set @a="14:15:16",@b=3.1;
--#
-- source: t/ps_type_deduction.test:128
prepare s from 'select ABS(?)';
--#
-- source: t/ps_type_deduction.test:130
set @a='-5.2';
--#
-- source: t/ps_type_deduction.test:137
prepare s from 'select ?';
--#
-- source: t/ps_type_deduction.test:140
prepare s from 'select sum(1) over (order by ?)';
--#
-- source: t/ps_type_deduction.test:144
prepare s from 'select sum(1) over (order by ? range 2 preceding)';
--#
-- source: t/ps_type_deduction.test:147
prepare s from 'select sum(1) over (order by 1.1 range ? preceding)';
--#
-- source: t/ps_type_deduction.test:150
prepare s from 'select 1 where ? group by ? having ? order by ?';
--#
-- source: t/ps_type_deduction.test:153
prepare s from 'select 1 from t1 left join t2 on ?';
--#
-- source: t/ps_type_deduction.test:163
set @a="ab";
--#
-- source: t/ps_type_deduction.test:179
prepare s from 'select 1 where ?';
--#
-- source: t/ps_type_deduction.test:186
set @s='abc';
--#
-- source: t/ps_type_deduction.test:187
set @d='2000-01-01';
--#
-- source: t/ps_type_deduction.test:188
set @t='23:59:59.999999';
--#
-- source: t/ps_type_deduction.test:189
set @dt='2000-01-01 23:59:59.999999';
--#
-- source: t/ps_type_deduction.test:190
set @y='2000';
--#
-- source: t/ps_type_deduction.test:191
set @j='{"pi":3.14159}';
--#
-- source: t/ps_type_deduction.test:194
prepare s from 'select cast(? as unsigned)';
--#
-- source: t/ps_type_deduction.test:196
execute s using @y;
--#
-- source: t/ps_type_deduction.test:201
set @a=3.5;
--#
-- source: t/ps_type_deduction.test:206
prepare s from 'select cast(? as char(10))';
--#
-- source: t/ps_type_deduction.test:208
execute s using @s;
--#
-- source: t/ps_type_deduction.test:209
prepare s from 'select cast(? as binary(3))';
--#
-- source: t/ps_type_deduction.test:212
prepare s from 'select cast(? as date)';
--#
-- source: t/ps_type_deduction.test:215
prepare s from 'select cast(? as time(6))';
--#
-- source: t/ps_type_deduction.test:218
prepare s from 'select cast(? as datetime(6))';
--#
-- source: t/ps_type_deduction.test:220
execute s using @dt;
--#
-- source: t/ps_type_deduction.test:221
prepare s from 'select cast(? as year)';
--#
-- source: t/ps_type_deduction.test:224
prepare s from 'select cast(? as float)';
--#
-- source: t/ps_type_deduction.test:227
prepare s from 'select cast(? as double)';
--#
-- source: t/ps_type_deduction.test:230
prepare s from 'select cast(? as decimal(10))';
--#
-- source: t/ps_type_deduction.test:233
prepare s from 'select cast(? as json)';
--#
-- source: t/ps_type_deduction.test:235
execute s using @j;
--#
-- source: t/ps_type_deduction.test:238
prepare s from 'select convert(?, decimal(10))';
--#
-- source: t/ps_type_deduction.test:242
prepare s from 'select 1 where ? and ?';
--#
-- source: t/ps_type_deduction.test:250
prepare s from 'select ?=12, ?=?,
  1 BETWEEN ? AND 4.3, ? BETWEEN 1 AND 4.3, ? BETWEEN ? AND ?,
  ? >= 3, ? >= ?';
--#
-- source: t/ps_type_deduction.test:257
prepare s from 'select ifnull(?,?),ifnull(?,cast("2000" as date))';
--#
-- source: t/ps_type_deduction.test:262
prepare s from 'select if(?,?,?),if(?,cast("2000" as date),?)';
--#
-- source: t/ps_type_deduction.test:267
prepare s from 'select coalesce(?,?,?),coalesce(?,cast("2000" as date),?)';
--#
-- source: t/ps_type_deduction.test:272
prepare s from 'select ? in (?,?), ? in (2,?)';
--#
-- source: t/ps_type_deduction.test:277
prepare s from 'select ? not in (?,?), ? not in (2,?)';
--#
-- source: t/ps_type_deduction.test:284
prepare s from '
select case ? when 3 then 1e0 else 2e0 end,
case 3 when ? then 6 else 12 end,
case ? when ? then 6 else 12 end';
--#
-- source: t/ps_type_deduction.test:292
prepare s from '
select case 3 when 3 then ? else 2e0 end,
case 3 when 3 then 1e0 else ? end,
case 3 when 3 then ? else ? end,
case ? when ? then ? else ? end';
--#
-- source: t/ps_type_deduction.test:300
prepare s from '
select case ? when ? then ? else ? end';
--#
-- source: t/ps_type_deduction.test:305
prepare s from '
select case when 3=2 then ? else 2e0 end,
case when ? then 6 else 12 end,
case when ? then ? else ? end';
--#
-- source: t/ps_type_deduction.test:313
prepare s from '
select ? in (select a from t1),
       3 in (select ? from t1)';
--#
-- source: t/ps_type_deduction.test:318
prepare s from '
select ? >= ALL(select a from t1),
       ? = ALL (select a from t1),
       ? >= ANY (select a from t1),
       ? NOT IN (select a from t1)';
--#
-- source: t/ps_type_deduction.test:328
create table t3 (a mediumblob);
--#
-- source: t/ps_type_deduction.test:329
set @a=repeat("x",1000000);
--#
-- source: t/ps_type_deduction.test:330
set @b=repeat("y",1000000);
--#
-- source: t/ps_type_deduction.test:331
select length(@a),sha2(@a, 0);
--#
-- source: t/ps_type_deduction.test:333
prepare s from 'select length(?), sha2(?, 0)';
--#
-- source: t/ps_type_deduction.test:336
prepare s from 'insert into t3 values(?)';
--#
-- source: t/ps_type_deduction.test:339
select length(a), a=@a from t3;
--#
-- source: t/ps_type_deduction.test:340
prepare s from 'update t3 set a=?';
--#
-- source: t/ps_type_deduction.test:342
execute s using @b;
--#
-- source: t/ps_type_deduction.test:343
select length(a), a=@b from t3;
--#
-- source: t/ps_type_deduction.test:344
prepare s from 'delete from t3 where a=?';
--#
-- source: t/ps_type_deduction.test:347
select length(a), a from t3;
--#
-- source: t/ps_type_deduction.test:349
prepare s from 'insert into t3 select ?';
--#
-- source: t/ps_type_deduction.test:354
prepare s from 'insert into t3 select ? union select ?';
--#
-- source: t/ps_type_deduction.test:356
execute s using @a, @b;
--#
-- source: t/ps_type_deduction.test:357
select length(a), a=@a, a=@b from t3;
--#
-- source: t/ps_type_deduction.test:358
prepare s from 'insert into t3 select ? union all select ?';
--#
-- source: t/ps_type_deduction.test:362
prepare s from 'create table t4 as select ? as a from t3 limit 1';
--#
-- source: t/ps_type_deduction.test:367
prepare s from
 'create table t4 as select cast(? as binary(1000000)) as a from t3
  limit 1';
--#
-- source: t/ps_type_deduction.test:371
desc t4;
--#
-- source: t/ps_type_deduction.test:372
select length(a), a=@b from t4;
--#
-- source: t/ps_type_deduction.test:374
show status like "Com_stmt_reprepare";
--#
-- source: t/ps_type_deduction.test:383
prepare s from 'select ~ ?';
--#
-- source: t/ps_type_deduction.test:388
prepare s from 'select ? IS TRUE';
--#
-- source: t/ps_type_deduction.test:393
prepare s from 'select ? IS FALSE';
--#
-- source: t/ps_type_deduction.test:398
prepare s from 'select ? IS NOT TRUE';
--#
-- source: t/ps_type_deduction.test:403
prepare s from 'select ? IS NOT FALSE';
--#
-- source: t/ps_type_deduction.test:408
prepare s from 'select ? IS NULL';
--#
-- source: t/ps_type_deduction.test:413
prepare s from 'select ? IS NOT NULL';
--#
-- source: t/ps_type_deduction.test:418
prepare s from 'select - ?';
--#
-- source: t/ps_type_deduction.test:420
prepare s from 'select ? - ?';
--#
-- source: t/ps_type_deduction.test:425
prepare s from 'select ! ?';
--#
-- source: t/ps_type_deduction.test:430
prepare s from 'select NOT ?';
--#
-- source: t/ps_type_deduction.test:432
prepare s from 'select NOT(?)';
--#
-- source: t/ps_type_deduction.test:437
prepare s from 'select ? DIV ?';
--#
-- source: t/ps_type_deduction.test:442
prepare s from 'select ? AND ?';
--#
-- source: t/ps_type_deduction.test:447
prepare s from 'select ? OR ?';
--#
-- source: t/ps_type_deduction.test:452
prepare s from 'select ? XOR ?';
--#
-- source: t/ps_type_deduction.test:457
prepare s from 'select ? % ?';
--#
-- source: t/ps_type_deduction.test:462
prepare s from 'select ? MOD ?';
--#
-- source: t/ps_type_deduction.test:467
prepare s from 'select + ?';
--#
-- source: t/ps_type_deduction.test:469
prepare s from 'select ? + ?';
--#
-- source: t/ps_type_deduction.test:481
prepare s from 'select ? * ?';
--#
-- source: t/ps_type_deduction.test:486
prepare s from 'select ? / ?';
--#
-- source: t/ps_type_deduction.test:491
prepare s from 'select ? = ?';
--#
-- source: t/ps_type_deduction.test:499
prepare s from 'select hex(? & ?)';
--#
-- source: t/ps_type_deduction.test:502
set @a=0x1234;
--#
-- source: t/ps_type_deduction.test:506
prepare s from 'select ? & 2';
--#
-- source: t/ps_type_deduction.test:508
set @a='6';
--#
-- source: t/ps_type_deduction.test:515
prepare s from 'select ? | ?';
--#
-- source: t/ps_type_deduction.test:519
select '18446744073709551615' | 0;
--#
-- source: t/ps_type_deduction.test:523
prepare s from 'select ? ^ ?';
--#
-- source: t/ps_type_deduction.test:538
prepare s from 'select ? <=> ?';
--#
-- source: t/ps_type_deduction.test:543
prepare s from 'select ? > ?';
--#
-- source: t/ps_type_deduction.test:548
prepare s from 'select ? >= ?';
--#
-- source: t/ps_type_deduction.test:553
prepare s from 'select ? < ?';
--#
-- source: t/ps_type_deduction.test:558
prepare s from 'select ? <= ?';
--#
-- source: t/ps_type_deduction.test:563
prepare s from 'select ? <> ?';
--#
-- source: t/ps_type_deduction.test:568
prepare s from 'select ? != ?';
--#
-- source: t/ps_type_deduction.test:573
prepare s from 'select ? << ?';
--#
-- source: t/ps_type_deduction.test:578
prepare s from 'select ? >> ?';
--#
-- source: t/ps_type_deduction.test:583
prepare s from 'select ? LIKE ?';
--#
-- source: t/ps_type_deduction.test:588
prepare s from 'select ? NOT LIKE ?';
--#
-- source: t/ps_type_deduction.test:593
prepare s from 'select ? REGEXP ?';
--#
-- source: t/ps_type_deduction.test:598
prepare s from 'select ? RLIKE ?';
--#
-- source: t/ps_type_deduction.test:603
prepare s from 'select ? NOT REGEXP ?';
--#
-- source: t/ps_type_deduction.test:609
CREATE TABLE articles (
          title VARCHAR(200),
          body TEXT,
          FULLTEXT (title,body)
        );
--#
-- source: t/ps_type_deduction.test:614
prepare s from 'select 1 from articles where MATCH (title,body) AGAINST (?)';
--#
-- source: t/ps_type_deduction.test:616
DROP TABLE articles;
--#
-- source: t/ps_type_deduction.test:620
prepare s from 'select ? SOUNDS LIKE ?';
--#
-- source: t/ps_type_deduction.test:633
prepare s from 'select ACOS(?)';
--#
-- source: t/ps_type_deduction.test:638
prepare s from 'select ADDDATE(?,?)';
--#
-- source: t/ps_type_deduction.test:642
prepare s from 'select ADDDATE(?, INTERVAL ? MONTH)';
--#
-- source: t/ps_type_deduction.test:644
prepare s from 'select ADDDATE(?, INTERVAL ? SECOND)';
--#
-- source: t/ps_type_deduction.test:647
prepare s from "SELECT ADDDATE('2008-01-02', interval ? second)";
--#
-- source: t/ps_type_deduction.test:648
set @a=1.1;
--#
-- source: t/ps_type_deduction.test:653
prepare s from 'select ADDDATE(?, INTERVAL ? DAY_SECOND)';
--#
-- source: t/ps_type_deduction.test:657
prepare s from 'select ADDDATE(?, INTERVAL 1 MONTH)';
--#
-- source: t/ps_type_deduction.test:660
prepare s from 'select ADDDATE(CAST(? AS DATE), INTERVAL 1 MONTH)';
--#
-- source: t/ps_type_deduction.test:663
prepare s from 'select ADDDATE(CAST(? AS DATETIME), INTERVAL 1 SECOND)';
--#
-- source: t/ps_type_deduction.test:668
prepare s from 'select ADDTIME(?,?)';
--#
-- source: t/ps_type_deduction.test:670
prepare s from "select ADDTIME(?, time'01:01:01')";
--#
-- source: t/ps_type_deduction.test:675
prepare s from 'select AES_DECRYPT(?,?)';
--#
-- source: t/ps_type_deduction.test:677
prepare s from 'select AES_DECRYPT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:682
prepare s from 'select AES_ENCRYPT(?,?)';
--#
-- source: t/ps_type_deduction.test:684
prepare s from 'select AES_ENCRYPT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:689
prepare s from 'select ANY_VALUE(?)';
--#
-- source: t/ps_type_deduction.test:694
prepare s from 'select ASCII(?)';
--#
-- source: t/ps_type_deduction.test:699
prepare s from 'select ASIN(?)';
--#
-- source: t/ps_type_deduction.test:719
prepare s from 'select ATAN(?)';
--#
-- source: t/ps_type_deduction.test:721
prepare s from 'select ATAN(?,?)';
--#
-- source: t/ps_type_deduction.test:726
prepare s from 'select ATAN2(?)';
--#
-- source: t/ps_type_deduction.test:728
prepare s from 'select ATAN2(?,?)';
--#
-- source: t/ps_type_deduction.test:733
prepare s from 'select AVG(?)';
--#
-- source: t/ps_type_deduction.test:743
prepare s from 'select BIN(?)';
--#
-- source: t/ps_type_deduction.test:748
prepare s from 'select BIN_TO_UUID(?)';
--#
-- source: t/ps_type_deduction.test:750
prepare s from 'select BIN_TO_UUID(?,?)';
--#
-- source: t/ps_type_deduction.test:755
prepare s from 'select BINARY(?)';
--#
-- source: t/ps_type_deduction.test:760
prepare s from 'select BIT_AND(?)';
--#
-- source: t/ps_type_deduction.test:765
prepare s from 'select BIT_COUNT(?)';
--#
-- source: t/ps_type_deduction.test:768
prepare s from 'select bit_count(?),bit_count(?)';
--#
-- source: t/ps_type_deduction.test:772
set
@a=0b1111111111111111111111111111111111111111111111111111111111111111111111,
@b=0b1111111111111111111111111111111111111111111111111111111111111111111111;
--#
-- source: t/ps_type_deduction.test:776
set
@a=0b1111111111111111111111111111111111111111111111111111111111111111111111,
@b=31;
--#
-- source: t/ps_type_deduction.test:780
set
@a=31,
@b=31;
--#
-- source: t/ps_type_deduction.test:792
prepare s from 'select BIT_LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:797
prepare s from 'select BIT_OR(?)';
--#
-- source: t/ps_type_deduction.test:802
prepare s from 'select BIT_XOR(?)';
--#
-- source: t/ps_type_deduction.test:827
prepare s from 'select CEIL(?)';
--#
-- source: t/ps_type_deduction.test:832
prepare s from 'select CEILING(?)';
--#
-- source: t/ps_type_deduction.test:837
prepare s from 'select CHAR(?)';
--#
-- source: t/ps_type_deduction.test:839
prepare s from 'select CHAR(?,?)';
--#
-- source: t/ps_type_deduction.test:841
prepare s from 'select CHAR(?,?,?)';
--#
-- source: t/ps_type_deduction.test:843
prepare s from 'select CHAR(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:845
prepare s from 'select CHAR(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:850
prepare s from 'select CHAR_LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:855
prepare s from 'select CHARACTER_LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:860
prepare s from 'select CHARSET(?)';
--#
-- source: t/ps_type_deduction.test:865
prepare s from 'select COALESCE(?)';
--#
-- source: t/ps_type_deduction.test:867
prepare s from 'select COALESCE(?,?)';
--#
-- source: t/ps_type_deduction.test:869
prepare s from 'select COALESCE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:871
prepare s from 'select COALESCE(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:873
prepare s from 'select COALESCE(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:878
prepare s from 'select COERCIBILITY(?)';
--#
-- source: t/ps_type_deduction.test:883
prepare s from 'select COLLATION(?)';
--#
-- source: t/ps_type_deduction.test:888
prepare s from 'select COMPRESS(?)';
--#
-- source: t/ps_type_deduction.test:893
prepare s from 'select CONCAT(?)';
--#
-- source: t/ps_type_deduction.test:895
prepare s from 'select CONCAT(?,?)';
--#
-- source: t/ps_type_deduction.test:897
prepare s from 'select CONCAT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:899
prepare s from 'select CONCAT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:901
prepare s from 'select CONCAT(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:906
prepare s from 'select CONCAT_WS(?,?)';
--#
-- source: t/ps_type_deduction.test:908
prepare s from 'select CONCAT_WS(?,?,?)';
--#
-- source: t/ps_type_deduction.test:910
prepare s from 'select CONCAT_WS(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:912
prepare s from 'select CONCAT_WS(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:917
prepare s from 'select CONNECTION_ID()';
--#
-- source: t/ps_type_deduction.test:922
prepare s from 'select CONV(?,?,?)';
--#
-- source: t/ps_type_deduction.test:930
prepare s from 'select CONVERT_TZ(?,?,?)';
--#
-- source: t/ps_type_deduction.test:935
prepare s from 'select COS(?)';
--#
-- source: t/ps_type_deduction.test:940
prepare s from 'select COT(?)';
--#
-- source: t/ps_type_deduction.test:945
prepare s from 'select COUNT(?)';
--#
-- source: t/ps_type_deduction.test:950
prepare s from 'select COUNT(DISTINCT ?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:955
prepare s from 'select CRC32(?)';
--#
-- source: t/ps_type_deduction.test:975
prepare s from 'select CURDATE()';
--#
-- source: t/ps_type_deduction.test:980
prepare s from 'select CURRENT_DATE()';
--#
-- source: t/ps_type_deduction.test:985
prepare s from 'select CURRENT_ROLE()';
--#
-- source: t/ps_type_deduction.test:990
prepare s from 'select CURRENT_TIME()';
--#
-- source: t/ps_type_deduction.test:995
prepare s from 'select CURRENT_TIMESTAMP()';
--#
-- source: t/ps_type_deduction.test:1000
prepare s from 'select CURRENT_USER()';
--#
-- source: t/ps_type_deduction.test:1005
prepare s from 'select CURTIME()';
--#
-- source: t/ps_type_deduction.test:1010
prepare s from 'select DATABASE()';
--#
-- source: t/ps_type_deduction.test:1015
prepare s from 'select DATE(?)';
--#
-- source: t/ps_type_deduction.test:1033
prepare s from 'select DATE_FORMAT(?,?)';
--#
-- source: t/ps_type_deduction.test:1041
prepare s from 'select DATEDIFF(?,?)';
--#
-- source: t/ps_type_deduction.test:1046
prepare s from 'select DAY(?)';
--#
-- source: t/ps_type_deduction.test:1051
prepare s from 'select DAYNAME(?)';
--#
-- source: t/ps_type_deduction.test:1056
prepare s from 'select DAYOFMONTH(?)';
--#
-- source: t/ps_type_deduction.test:1061
prepare s from 'select DAYOFWEEK(?)';
--#
-- source: t/ps_type_deduction.test:1066
prepare s from 'select DAYOFYEAR(?)';
--#
-- source: t/ps_type_deduction.test:1077
prepare s from 'select DEGREES(?)';
--#
-- source: t/ps_type_deduction.test:1091
prepare s from 'select ELT(?,?)';
--#
-- source: t/ps_type_deduction.test:1093
prepare s from 'select ELT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1095
prepare s from 'select ELT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1097
prepare s from 'select ELT(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1108
prepare s from 'select EXP(?)';
--#
-- source: t/ps_type_deduction.test:1113
prepare s from 'select EXPORT_SET(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1115
prepare s from 'select EXPORT_SET(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1117
prepare s from 'select EXPORT_SET(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1122
prepare s from 'select EXTRACT(YEAR FROM ?)';
--#
-- source: t/ps_type_deduction.test:1127
prepare s from 'select ExtractValue(?,?)';
--#
-- source: t/ps_type_deduction.test:1132
prepare s from 'select FIELD(?,?)';
--#
-- source: t/ps_type_deduction.test:1134
prepare s from 'select FIELD(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1136
prepare s from 'select FIELD(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1138
prepare s from 'select FIELD(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1143
prepare s from 'select FIND_IN_SET(?,?)';
--#
-- source: t/ps_type_deduction.test:1149
prepare s from 'select FIRST_VALUE(?) over () from t1';
--#
-- source: t/ps_type_deduction.test:1154
prepare s from 'select FLOOR(?)';
--#
-- source: t/ps_type_deduction.test:1159
prepare s from 'select FORMAT(?,?)';
--#
-- source: t/ps_type_deduction.test:1161
prepare s from 'select FORMAT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1166
prepare s from 'select FOUND_ROWS()';
--#
-- source: t/ps_type_deduction.test:1171
prepare s from 'select FROM_BASE64(?)';
--#
-- source: t/ps_type_deduction.test:1176
prepare s from 'select FROM_DAYS(?)';
--#
-- source: t/ps_type_deduction.test:1181
prepare s from 'select FROM_UNIXTIME(?)';
--#
-- source: t/ps_type_deduction.test:1183
prepare s from 'select FROM_UNIXTIME(?,?)';
--#
-- source: t/ps_type_deduction.test:1189
prepare s from 'select GeomCollection(?, ?, ?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:1203
prepare s from 'select GET_FORMAT(DATE, ?)';
--#
-- source: t/ps_type_deduction.test:1213
prepare s from 'select GREATEST(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1221
prepare s from 'select GROUP_CONCAT(?)';
--#
-- source: t/ps_type_deduction.test:1223
prepare s from 'select GROUP_CONCAT(?,?)';
--#
-- source: t/ps_type_deduction.test:1225
prepare s from 'select GROUP_CONCAT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1227
prepare s from 'select GROUP_CONCAT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1229
prepare s from 'select GROUP_CONCAT(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1235
prepare s from 'select GROUP_CONCAT(DISTINCT ?,? ORDER BY ? SEPARATOR ",")';
--#
-- source: t/ps_type_deduction.test:1240
prepare s from 'select GTID_SUBSET(?,?)';
--#
-- source: t/ps_type_deduction.test:1245
prepare s from 'select GTID_SUBTRACT(?,?)';
--#
-- source: t/ps_type_deduction.test:1250
prepare s from 'select HEX(?)';
--#
-- source: t/ps_type_deduction.test:1255
prepare s from 'select HOUR(?)';
--#
-- source: t/ps_type_deduction.test:1270
prepare s from 'select ICU_VERSION()';
--#
-- source: t/ps_type_deduction.test:1275
prepare s from 'select IF(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1280
prepare s from 'select IFNULL(?,?)';
--#
-- source: t/ps_type_deduction.test:1285
prepare s from 'select INET_ATON(?)';
--#
-- source: t/ps_type_deduction.test:1290
prepare s from 'select INET_NTOA(?)';
--#
-- source: t/ps_type_deduction.test:1295
prepare s from 'select INET6_ATON(?)';
--#
-- source: t/ps_type_deduction.test:1300
prepare s from 'select INET6_NTOA(?)';
--#
-- source: t/ps_type_deduction.test:1308
set @a= 0xFDFE0000000000005A55CAFFFEFA9089;
--#
-- source: t/ps_type_deduction.test:1315
prepare s from 'select INSERT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1320
prepare s from 'select INSTR(?,?)';
--#
-- source: t/ps_type_deduction.test:1370
prepare s from 'select INTERVAL(?,?)';
--#
-- source: t/ps_type_deduction.test:1372
prepare s from 'select INTERVAL(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1374
prepare s from 'select INTERVAL(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1376
prepare s from 'select INTERVAL(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1381
prepare s from 'select IS_FREE_LOCK(?)';
--#
-- source: t/ps_type_deduction.test:1386
prepare s from 'select IS_IPV4(?)';
--#
-- source: t/ps_type_deduction.test:1391
prepare s from 'select IS_IPV4_COMPAT(?)';
--#
-- source: t/ps_type_deduction.test:1396
prepare s from 'select IS_IPV4_MAPPED(?)';
--#
-- source: t/ps_type_deduction.test:1401
prepare s from 'select IS_IPV6(?)';
--#
-- source: t/ps_type_deduction.test:1406
prepare s from 'select IS_USED_LOCK(?)';
--#
-- source: t/ps_type_deduction.test:1411
prepare s from 'select IS_UUID(?)';
--#
-- source: t/ps_type_deduction.test:1416
prepare s from 'select ISNULL(?)';
--#
-- source: t/ps_type_deduction.test:1421
prepare s from 'select JSON_ARRAY()';
--#
-- source: t/ps_type_deduction.test:1423
prepare s from 'select JSON_ARRAY(?)';
--#
-- source: t/ps_type_deduction.test:1425
prepare s from 'select JSON_ARRAY(?,?)';
--#
-- source: t/ps_type_deduction.test:1427
prepare s from 'select JSON_ARRAY(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1429
prepare s from 'select JSON_ARRAY(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1431
prepare s from 'select JSON_ARRAY(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1436
prepare s from 'select JSON_ARRAY_APPEND(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1438
prepare s from 'select JSON_ARRAY_APPEND(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1443
prepare s from 'select JSON_ARRAY_INSERT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1445
prepare s from 'select JSON_ARRAY_INSERT(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1450
prepare s from 'select JSON_ARRAYAGG(?)';
--#
-- source: t/ps_type_deduction.test:1455
prepare s from 'select JSON_CONTAINS(?,?)';
--#
-- source: t/ps_type_deduction.test:1457
prepare s from 'select JSON_CONTAINS(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1462
prepare s from 'select JSON_CONTAINS_PATH(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1464
prepare s from 'select JSON_CONTAINS_PATH(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1466
prepare s from 'select JSON_CONTAINS_PATH(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1471
prepare s from 'select JSON_DEPTH(?)';
--#
-- source: t/ps_type_deduction.test:1476
prepare s from 'select JSON_EXTRACT(?,?)';
--#
-- source: t/ps_type_deduction.test:1478
prepare s from 'select JSON_EXTRACT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1480
prepare s from 'select JSON_EXTRACT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1482
prepare s from 'select JSON_EXTRACT(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1487
prepare s from 'select JSON_INSERT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1489
prepare s from 'select JSON_INSERT(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1494
prepare s from 'select JSON_KEYS(?)';
--#
-- source: t/ps_type_deduction.test:1496
prepare s from 'select JSON_KEYS(?,?)';
--#
-- source: t/ps_type_deduction.test:1501
prepare s from 'select JSON_LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:1503
prepare s from 'select JSON_LENGTH(?,?)';
--#
-- source: t/ps_type_deduction.test:1511
prepare s from 'select JSON_MERGE_PATCH(?,?)';
--#
-- source: t/ps_type_deduction.test:1513
prepare s from 'select JSON_MERGE_PATCH(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1515
prepare s from 'select JSON_MERGE_PATCH(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1517
prepare s from 'select JSON_MERGE_PATCH(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1522
prepare s from 'select JSON_MERGE_PRESERVE(?,?)';
--#
-- source: t/ps_type_deduction.test:1524
prepare s from 'select JSON_MERGE_PRESERVE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1526
prepare s from 'select JSON_MERGE_PRESERVE(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1528
prepare s from 'select JSON_MERGE_PRESERVE(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1533
prepare s from 'select JSON_OBJECT()';
--#
-- source: t/ps_type_deduction.test:1535
prepare s from 'select JSON_OBJECT(?,?)';
--#
-- source: t/ps_type_deduction.test:1537
prepare s from 'select JSON_OBJECT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1542
prepare s from 'select JSON_OBJECTAGG(?,?)';
--#
-- source: t/ps_type_deduction.test:1547
prepare s from 'select JSON_PRETTY(?)';
--#
-- source: t/ps_type_deduction.test:1552
prepare s from 'select JSON_QUOTE(?)';
--#
-- source: t/ps_type_deduction.test:1557
prepare s from 'select JSON_REMOVE(?,?)';
--#
-- source: t/ps_type_deduction.test:1559
prepare s from 'select JSON_REMOVE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1561
prepare s from 'select JSON_REMOVE(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1563
prepare s from 'select JSON_REMOVE(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1568
prepare s from 'select JSON_REPLACE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1570
prepare s from 'select JSON_REPLACE(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1575
prepare s from 'select JSON_SEARCH(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1580
prepare s from 'select JSON_SEARCH(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1581
prepare s from 'select JSON_SEARCH(?,?,?,"x",?)';
--#
-- source: t/ps_type_deduction.test:1586
prepare s from 'select JSON_SET(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1588
prepare s from 'select JSON_SET(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1593
prepare s from 'select JSON_STORAGE_FREE(?)';
--#
-- source: t/ps_type_deduction.test:1598
prepare s from 'select JSON_STORAGE_SIZE(?)';
--#
-- source: t/ps_type_deduction.test:1604
prepare s from
'SELECT *
     FROM
       JSON_TABLE(
         ?,
         "$[*]"
         COLUMNS(
           rowid FOR ORDINALITY,
           ac VARCHAR(100) PATH "$.a" DEFAULT ''111'' ON EMPTY DEFAULT ''999'' ON ERROR,
           aj JSON PATH "$.a" DEFAULT ''{"x": 333}'' ON EMPTY,
           bx INT EXISTS PATH "$.b"
         )
       ) AS tt';
--#
-- source: t/ps_type_deduction.test:1619
set @a=
'[{"a":"3"},{"a":2},{"b":1},{"a":0},{"a":[1,2]}]';
--#
-- source: t/ps_type_deduction.test:1626
set @a=
cast('[{"a":"3"},{"a":2},{"b":1},{"a":0},{"a":[1,2]}]' as json);
--#
-- source: t/ps_type_deduction.test:1651
prepare s from 'select JSON_TYPE(?)';
--#
-- source: t/ps_type_deduction.test:1656
prepare s from 'select JSON_UNQUOTE(?)';
--#
-- source: t/ps_type_deduction.test:1661
prepare s from 'select JSON_VALID(?)';
--#
-- source: t/ps_type_deduction.test:1667
prepare s from 'select LAG(?,?,?) over () from t1';
--#
-- source: t/ps_type_deduction.test:1669
prepare s from 'select LAG(?,?,2.1) over () from t1';
--#
-- source: t/ps_type_deduction.test:1674
prepare s from 'select LAST_DAY(?)';
--#
-- source: t/ps_type_deduction.test:1679
prepare s from 'select LAST_INSERT_ID()';
--#
-- source: t/ps_type_deduction.test:1681
prepare s from 'select LAST_INSERT_ID(?)';
--#
-- source: t/ps_type_deduction.test:1687
prepare s from 'select LAST_VALUE(?) over () from t1';
--#
-- source: t/ps_type_deduction.test:1692
prepare s from 'select LCASE(?)';
--#
-- source: t/ps_type_deduction.test:1698
prepare s from 'select LEAD(?,?,?) over () from t1';
--#
-- source: t/ps_type_deduction.test:1700
prepare s from 'select LEAD(?,?,2.1) over () from t1';
--#
-- source: t/ps_type_deduction.test:1705
prepare s from 'select LEAST(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1710
prepare s from 'select LEFT(?,?)';
--#
-- source: t/ps_type_deduction.test:1715
prepare s from 'select LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:1720
prepare s from 'select LineString(?, ?, ?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:1725
prepare s from 'select LN(?)';
--#
-- source: t/ps_type_deduction.test:1730
prepare s from 'select LOAD_FILE(?)';
--#
-- source: t/ps_type_deduction.test:1735
prepare s from 'select LOCALTIME()';
--#
-- source: t/ps_type_deduction.test:1740
prepare s from 'select LOCALTIMESTAMP()';
--#
-- source: t/ps_type_deduction.test:1745
prepare s from 'select LOCATE(?,?)';
--#
-- source: t/ps_type_deduction.test:1747
prepare s from 'select LOCATE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1752
prepare s from 'select LOG(?)';
--#
-- source: t/ps_type_deduction.test:1754
prepare s from 'select LOG(?,?)';
--#
-- source: t/ps_type_deduction.test:1759
prepare s from 'select LOG10(?)';
--#
-- source: t/ps_type_deduction.test:1764
prepare s from 'select LOG2(?)';
--#
-- source: t/ps_type_deduction.test:1769
prepare s from 'select LOWER(?)';
--#
-- source: t/ps_type_deduction.test:1774
prepare s from 'select LPAD(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1779
prepare s from 'select LTRIM(?)';
--#
-- source: t/ps_type_deduction.test:1784
prepare s from 'select MAKE_SET(?,?)';
--#
-- source: t/ps_type_deduction.test:1786
prepare s from 'select MAKE_SET(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1788
prepare s from 'select MAKE_SET(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1790
prepare s from 'select MAKE_SET(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1795
prepare s from 'select MAKEDATE(?,?)';
--#
-- source: t/ps_type_deduction.test:1800
prepare s from 'select MAKETIME(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1805
prepare s from 'select SOURCE_POS_WAIT(?,?)';
--#
-- source: t/ps_type_deduction.test:1807
prepare s from 'select SOURCE_POS_WAIT(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1809
prepare s from 'select SOURCE_POS_WAIT(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:1814
prepare s from 'select MAX(?)';
--#
-- source: t/ps_type_deduction.test:1819
prepare s from 'select MBRContains(?,?)';
--#
-- source: t/ps_type_deduction.test:1824
prepare s from 'select MBRCoveredBy(?,?)';
--#
-- source: t/ps_type_deduction.test:1829
prepare s from 'select MBRCovers(?,?)';
--#
-- source: t/ps_type_deduction.test:1834
prepare s from 'select MBRDisjoint(?,?)';
--#
-- source: t/ps_type_deduction.test:1839
prepare s from 'select MBREquals(?,?)';
--#
-- source: t/ps_type_deduction.test:1844
prepare s from 'select MBRIntersects(?,?)';
--#
-- source: t/ps_type_deduction.test:1849
prepare s from 'select MBROverlaps(?,?)';
--#
-- source: t/ps_type_deduction.test:1854
prepare s from 'select MBRTouches(?,?)';
--#
-- source: t/ps_type_deduction.test:1859
prepare s from 'select MBRWithin(?,?)';
--#
-- source: t/ps_type_deduction.test:1864
prepare s from 'select MICROSECOND(?)';
--#
-- source: t/ps_type_deduction.test:1869
prepare s from 'select MID(?,?)';
--#
-- source: t/ps_type_deduction.test:1871
prepare s from 'select MID(?,?,?)';
--#
-- source: t/ps_type_deduction.test:1876
prepare s from 'select MIN(?)';
--#
-- source: t/ps_type_deduction.test:1881
prepare s from 'select MINUTE(?)';
--#
-- source: t/ps_type_deduction.test:1886
prepare s from 'select MOD(?,?)';
--#
-- source: t/ps_type_deduction.test:1891
prepare s from 'select MONTH(?)';
--#
-- source: t/ps_type_deduction.test:1896
prepare s from 'select MONTHNAME(?)';
--#
-- source: t/ps_type_deduction.test:1901
prepare s from 'select MultiLineString(?, ?, ?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:1906
prepare s from 'select MultiPoint(?, ?, ?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:1911
prepare s from 'select MultiPolygon(?, ?, ?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:1918
prepare s from 'select NOW()';
--#
-- source: t/ps_type_deduction.test:1924
prepare s from 'select NTH_VALUE(?,?) over () from t1';
--#
-- source: t/ps_type_deduction.test:1930
prepare s from 'select NTILE(?) over () from t1';
--#
-- source: t/ps_type_deduction.test:1935
prepare s from 'select NULLIF(?,?)';
--#
-- source: t/ps_type_deduction.test:1938
prepare s from 'select NULLIF(100,?)';
--#
-- source: t/ps_type_deduction.test:1941
prepare s from 'select NULLIF(?,100)';
--#
-- source: t/ps_type_deduction.test:1944
prepare s from 'select 200 + NULLIF(?,?)';
--#
-- source: t/ps_type_deduction.test:1947
prepare s from 'select 200 + NULLIF("100",?)';
--#
-- source: t/ps_type_deduction.test:1950
prepare s from 'select 200 + NULLIF(?,"100")';
--#
-- source: t/ps_type_deduction.test:1955
prepare s from 'select OCT(?)';
--#
-- source: t/ps_type_deduction.test:1960
prepare s from 'select OCTET_LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:1965
prepare s from 'select ORD(?)';
--#
-- source: t/ps_type_deduction.test:1976
prepare s from 'select PERIOD_ADD(?,?)';
--#
-- source: t/ps_type_deduction.test:1981
prepare s from 'select PERIOD_DIFF(?,?)';
--#
-- source: t/ps_type_deduction.test:1986
prepare s from 'select PI()';
--#
-- source: t/ps_type_deduction.test:1991
prepare s from 'select Point(?,?)';
--#
-- source: t/ps_type_deduction.test:1996
prepare s from 'select Polygon(?, ?, ?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:2004
prepare s from 'select POW(?,?)';
--#
-- source: t/ps_type_deduction.test:2009
prepare s from 'select POWER(?,?)';
--#
-- source: t/ps_type_deduction.test:2014
prepare s from 'select QUARTER(?)';
--#
-- source: t/ps_type_deduction.test:2019
prepare s from 'select QUOTE(?)';
--#
-- source: t/ps_type_deduction.test:2024
prepare s from 'select RADIANS(?)';
--#
-- source: t/ps_type_deduction.test:2029
prepare s from 'select RAND()';
--#
-- source: t/ps_type_deduction.test:2031
prepare s from 'select RAND(?)';
--#
-- source: t/ps_type_deduction.test:2036
prepare s from 'select RANDOM_BYTES(?)';
--#
-- source: t/ps_type_deduction.test:2044
prepare s from 'select REGEXP_INSTR(?,?)';
--#
-- source: t/ps_type_deduction.test:2046
prepare s from 'select REGEXP_INSTR(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2048
prepare s from 'select REGEXP_INSTR(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2053
prepare s from 'select REGEXP_INSTR(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2057
prepare s from 'select REGEXP_LIKE(?,?)';
--#
-- source: t/ps_type_deduction.test:2060
prepare s from 'select REGEXP_LIKE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2064
prepare s from 'select REGEXP_REPLACE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2066
prepare s from 'select REGEXP_REPLACE(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2068
prepare s from 'select REGEXP_REPLACE(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2073
prepare s from 'select REGEXP_SUBSTR(?,?)';
--#
-- source: t/ps_type_deduction.test:2075
prepare s from 'select REGEXP_SUBSTR(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2077
prepare s from 'select REGEXP_SUBSTR(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2080
prepare s from 'select REGEXP_SUBSTR(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2084
prepare s from 'select RELEASE_ALL_LOCKS()';
--#
-- source: t/ps_type_deduction.test:2089
prepare s from 'select RELEASE_LOCK(?)';
--#
-- source: t/ps_type_deduction.test:2094
prepare s from 'select REPEAT(?,?)';
--#
-- source: t/ps_type_deduction.test:2099
prepare s from 'select REPLACE(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2104
prepare s from 'select REVERSE(?)';
--#
-- source: t/ps_type_deduction.test:2109
prepare s from 'select RIGHT(?,?)';
--#
-- source: t/ps_type_deduction.test:2114
prepare s from 'select ROLES_GRAPHML()';
--#
-- source: t/ps_type_deduction.test:2119
prepare s from 'select ROUND(?)';
--#
-- source: t/ps_type_deduction.test:2121
prepare s from 'select ROUND(?,?)';
--#
-- source: t/ps_type_deduction.test:2126
prepare s from 'select ROW_COUNT()';
--#
-- source: t/ps_type_deduction.test:2134
prepare s from 'select RPAD(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2139
prepare s from 'select RTRIM(?)';
--#
-- source: t/ps_type_deduction.test:2144
prepare s from 'select SCHEMA()';
--#
-- source: t/ps_type_deduction.test:2149
prepare s from 'select SEC_TO_TIME(?)';
--#
-- source: t/ps_type_deduction.test:2154
prepare s from 'select SECOND(?)';
--#
-- source: t/ps_type_deduction.test:2159
prepare s from 'select SESSION_USER()';
--#
-- source: t/ps_type_deduction.test:2164
prepare s from 'select SHA2(?,?)';
--#
-- source: t/ps_type_deduction.test:2169
prepare s from 'select SIGN(?)';
--#
-- source: t/ps_type_deduction.test:2174
prepare s from 'select SIN(?)';
--#
-- source: t/ps_type_deduction.test:2184
prepare s from 'select SOUNDEX(?)';
--#
-- source: t/ps_type_deduction.test:2189
prepare s from 'select SPACE(?)';
--#
-- source: t/ps_type_deduction.test:2194
prepare s from 'select SQRT(?)';
--#
-- source: t/ps_type_deduction.test:2199
prepare s from 'select ST_Area(?)';
--#
-- source: t/ps_type_deduction.test:2204
prepare s from 'select ST_AsBinary(?)';
--#
-- source: t/ps_type_deduction.test:2206
prepare s from 'select ST_AsBinary(?,?)';
--#
-- source: t/ps_type_deduction.test:2211
prepare s from 'select ST_AsGeoJSON(?)';
--#
-- source: t/ps_type_deduction.test:2213
prepare s from 'select ST_AsGeoJSON(?,?)';
--#
-- source: t/ps_type_deduction.test:2215
prepare s from 'select ST_AsGeoJSON(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2220
prepare s from 'select ST_AsText(?)';
--#
-- source: t/ps_type_deduction.test:2222
prepare s from 'select ST_AsText(?,?)';
--#
-- source: t/ps_type_deduction.test:2227
prepare s from 'select ST_Buffer(?,?)';
--#
-- source: t/ps_type_deduction.test:2229
prepare s from 'select ST_Buffer(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2231
prepare s from 'select ST_Buffer(?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2233
prepare s from 'select ST_Buffer(?,?,?,?,?)';
--#
-- source: t/ps_type_deduction.test:2238
prepare s from 'select ST_Buffer_Strategy(?)';
--#
-- source: t/ps_type_deduction.test:2240
prepare s from 'select ST_Buffer_Strategy(?,?)';
--#
-- source: t/ps_type_deduction.test:2245
prepare s from 'select ST_Centroid(?)';
--#
-- source: t/ps_type_deduction.test:2250
prepare s from 'select ST_Contains(?,?)';
--#
-- source: t/ps_type_deduction.test:2255
prepare s from 'select ST_ConvexHull(?)';
--#
-- source: t/ps_type_deduction.test:2260
prepare s from 'select ST_Crosses(?,?)';
--#
-- source: t/ps_type_deduction.test:2265
prepare s from 'select ST_Difference(?,?)';
--#
-- source: t/ps_type_deduction.test:2270
prepare s from 'select ST_Dimension(?)';
--#
-- source: t/ps_type_deduction.test:2275
prepare s from 'select ST_Disjoint(?,?)';
--#
-- source: t/ps_type_deduction.test:2280
prepare s from 'select ST_Distance(?,?)';
--#
-- source: t/ps_type_deduction.test:2285
prepare s from 'select ST_Distance_Sphere(?,?)';
--#
-- source: t/ps_type_deduction.test:2287
prepare s from 'select ST_Distance_Sphere(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2292
prepare s from 'select ST_EndPoint(?)';
--#
-- source: t/ps_type_deduction.test:2297
prepare s from 'select ST_Envelope(?)';
--#
-- source: t/ps_type_deduction.test:2302
prepare s from 'select ST_Equals(?,?)';
--#
-- source: t/ps_type_deduction.test:2307
prepare s from 'select ST_ExteriorRing(?)';
--#
-- source: t/ps_type_deduction.test:2312
prepare s from 'select ST_GeoHash(?,?)';
--#
-- source: t/ps_type_deduction.test:2314
prepare s from 'select ST_GeoHash(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2319
prepare s from 'select ST_GeomCollFromText(?)';
--#
-- source: t/ps_type_deduction.test:2321
prepare s from 'select ST_GeomCollFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2323
prepare s from 'select ST_GeomCollFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2328
prepare s from 'select ST_GeomCollFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2330
prepare s from 'select ST_GeomCollFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2332
prepare s from 'select ST_GeomCollFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2337
prepare s from 'select ST_GeometryN(?,?)';
--#
-- source: t/ps_type_deduction.test:2342
prepare s from 'select ST_GeometryType(?)';
--#
-- source: t/ps_type_deduction.test:2347
prepare s from 'select ST_GeomFromGeoJSON(?)';
--#
-- source: t/ps_type_deduction.test:2349
prepare s from 'select ST_GeomFromGeoJSON(?,?)';
--#
-- source: t/ps_type_deduction.test:2351
prepare s from 'select ST_GeomFromGeoJSON(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2356
prepare s from 'select ST_GeomFromText(?)';
--#
-- source: t/ps_type_deduction.test:2358
prepare s from 'select ST_GeomFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2360
prepare s from 'select ST_GeomFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2365
prepare s from 'select ST_GeomFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2367
prepare s from 'select ST_GeomFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2369
prepare s from 'select ST_GeomFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2374
prepare s from 'select ST_InteriorRingN(?,?)';
--#
-- source: t/ps_type_deduction.test:2379
prepare s from 'select ST_Intersection(?,?)';
--#
-- source: t/ps_type_deduction.test:2384
prepare s from 'select ST_Intersects(?,?)';
--#
-- source: t/ps_type_deduction.test:2389
prepare s from 'select ST_IsClosed(?)';
--#
-- source: t/ps_type_deduction.test:2394
prepare s from 'select ST_IsEmpty(?)';
--#
-- source: t/ps_type_deduction.test:2399
prepare s from 'select ST_IsSimple(?)';
--#
-- source: t/ps_type_deduction.test:2404
prepare s from 'select ST_IsValid(?)';
--#
-- source: t/ps_type_deduction.test:2409
prepare s from 'select ST_LatFromGeoHash(?)';
--#
-- source: t/ps_type_deduction.test:2414
prepare s from 'select ST_Latitude(?)';
--#
-- source: t/ps_type_deduction.test:2416
prepare s from 'select ST_Latitude(?,?)';
--#
-- source: t/ps_type_deduction.test:2421
prepare s from 'select ST_Length(?)';
--#
-- source: t/ps_type_deduction.test:2426
prepare s from 'select ST_LineFromText(?)';
--#
-- source: t/ps_type_deduction.test:2428
prepare s from 'select ST_LineFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2430
prepare s from 'select ST_LineFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2435
prepare s from 'select ST_LineFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2437
prepare s from 'select ST_LineFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2439
prepare s from 'select ST_LineFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2444
prepare s from 'select ST_LongFromGeoHash(?)';
--#
-- source: t/ps_type_deduction.test:2449
prepare s from 'select ST_Longitude(?)';
--#
-- source: t/ps_type_deduction.test:2451
prepare s from 'select ST_Longitude(?,?)';
--#
-- source: t/ps_type_deduction.test:2456
prepare s from 'select ST_MakeEnvelope(?,?)';
--#
-- source: t/ps_type_deduction.test:2461
prepare s from 'select ST_MLineFromText(?)';
--#
-- source: t/ps_type_deduction.test:2463
prepare s from 'select ST_MLineFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2465
prepare s from 'select ST_MLineFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2470
prepare s from 'select ST_MLineFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2472
prepare s from 'select ST_MLineFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2474
prepare s from 'select ST_MLineFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2479
prepare s from 'select ST_MPointFromText(?)';
--#
-- source: t/ps_type_deduction.test:2481
prepare s from 'select ST_MPointFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2483
prepare s from 'select ST_MPointFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2488
prepare s from 'select ST_MPointFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2490
prepare s from 'select ST_MPointFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2492
prepare s from 'select ST_MPointFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2497
prepare s from 'select ST_MPolyFromText(?)';
--#
-- source: t/ps_type_deduction.test:2499
prepare s from 'select ST_MPolyFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2501
prepare s from 'select ST_MPolyFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2506
prepare s from 'select ST_MPolyFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2508
prepare s from 'select ST_MPolyFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2510
prepare s from 'select ST_MPolyFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2515
prepare s from 'select ST_NumGeometries(?)';
--#
-- source: t/ps_type_deduction.test:2520
prepare s from 'select ST_NumInteriorRing(?)';
--#
-- source: t/ps_type_deduction.test:2525
prepare s from 'select ST_NumPoints(?)';
--#
-- source: t/ps_type_deduction.test:2530
prepare s from 'select ST_Overlaps(?,?)';
--#
-- source: t/ps_type_deduction.test:2535
prepare s from 'select ST_PointFromGeoHash(?,?)';
--#
-- source: t/ps_type_deduction.test:2540
prepare s from 'select ST_PointFromText(?)';
--#
-- source: t/ps_type_deduction.test:2542
prepare s from 'select ST_PointFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2544
prepare s from 'select ST_PointFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2549
prepare s from 'select ST_PointFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2551
prepare s from 'select ST_PointFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2553
prepare s from 'select ST_PointFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2558
prepare s from 'select ST_PointN(?,?)';
--#
-- source: t/ps_type_deduction.test:2563
prepare s from 'select ST_PolyFromText(?)';
--#
-- source: t/ps_type_deduction.test:2565
prepare s from 'select ST_PolyFromText(?,?)';
--#
-- source: t/ps_type_deduction.test:2567
prepare s from 'select ST_PolyFromText(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2572
prepare s from 'select ST_PolyFromWKB(?)';
--#
-- source: t/ps_type_deduction.test:2574
prepare s from 'select ST_PolyFromWKB(?,?)';
--#
-- source: t/ps_type_deduction.test:2576
prepare s from 'select ST_PolyFromWKB(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2581
prepare s from 'select ST_Simplify(?,?)';
--#
-- source: t/ps_type_deduction.test:2586
prepare s from 'select ST_SRID(?)';
--#
-- source: t/ps_type_deduction.test:2588
prepare s from 'select ST_SRID(?,?)';
--#
-- source: t/ps_type_deduction.test:2593
prepare s from 'select ST_StartPoint(?)';
--#
-- source: t/ps_type_deduction.test:2598
prepare s from 'select ST_SwapXY(?)';
--#
-- source: t/ps_type_deduction.test:2603
prepare s from 'select ST_SymDifference(?,?)';
--#
-- source: t/ps_type_deduction.test:2608
prepare s from 'select ST_Touches(?,?)';
--#
-- source: t/ps_type_deduction.test:2613
prepare s from 'select ST_Union(?,?)';
--#
-- source: t/ps_type_deduction.test:2618
prepare s from 'select ST_Validate(?)';
--#
-- source: t/ps_type_deduction.test:2623
prepare s from 'select ST_Within(?,?)';
--#
-- source: t/ps_type_deduction.test:2628
prepare s from 'select ST_X(?)';
--#
-- source: t/ps_type_deduction.test:2630
prepare s from 'select ST_X(?,?)';
--#
-- source: t/ps_type_deduction.test:2635
prepare s from 'select ST_Y(?)';
--#
-- source: t/ps_type_deduction.test:2637
prepare s from 'select ST_Y(?,?)';
--#
-- source: t/ps_type_deduction.test:2642
prepare s from 'select STATEMENT_DIGEST(?)';
--#
-- source: t/ps_type_deduction.test:2647
prepare s from 'select STATEMENT_DIGEST_TEXT(?)';
--#
-- source: t/ps_type_deduction.test:2652
prepare s from 'select STD(?)';
--#
-- source: t/ps_type_deduction.test:2657
prepare s from 'select STDDEV(?)';
--#
-- source: t/ps_type_deduction.test:2662
prepare s from 'select STDDEV_POP(?)';
--#
-- source: t/ps_type_deduction.test:2667
prepare s from 'select STDDEV_SAMP(?)';
--#
-- source: t/ps_type_deduction.test:2672
prepare s from 'select STR_TO_DATE(?,?)';
--#
-- source: t/ps_type_deduction.test:2677
prepare s from 'select STRCMP(?,?)';
--#
-- source: t/ps_type_deduction.test:2682
prepare s from 'select SUBDATE(?,?)';
--#
-- source: t/ps_type_deduction.test:2686
prepare s from 'select SUBDATE(?, INTERVAL 1 MONTH)';
--#
-- source: t/ps_type_deduction.test:2689
prepare s from 'select SUBDATE(CAST(? AS DATE), INTERVAL 1 MONTH)';
--#
-- source: t/ps_type_deduction.test:2692
prepare s from 'select SUBDATE(CAST(? AS DATETIME), INTERVAL 1 SECOND)';
--#
-- source: t/ps_type_deduction.test:2697
prepare s from 'select SUBSTR(?,?)';
--#
-- source: t/ps_type_deduction.test:2699
prepare s from 'select SUBSTR(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2704
prepare s from 'select SUBSTRING(?,?)';
--#
-- source: t/ps_type_deduction.test:2706
prepare s from 'select SUBSTRING(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2711
prepare s from 'select SUBSTRING_INDEX(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2716
prepare s from 'select SUBTIME(?,?)';
--#
-- source: t/ps_type_deduction.test:2721
prepare s from 'select SUM(?)';
--#
-- source: t/ps_type_deduction.test:2726
prepare s from 'select SYSDATE()';
--#
-- source: t/ps_type_deduction.test:2731
prepare s from 'select SYSTEM_USER()';
--#
-- source: t/ps_type_deduction.test:2736
prepare s from 'select TAN(?)';
--#
-- source: t/ps_type_deduction.test:2741
prepare s from 'select TIME(?)';
--#
-- source: t/ps_type_deduction.test:2746
prepare s from 'select TIME_FORMAT(?,?)';
--#
-- source: t/ps_type_deduction.test:2751
prepare s from 'select TIME_TO_SEC(?)';
--#
-- source: t/ps_type_deduction.test:2756
prepare s from 'select TIMEDIFF(?,?)';
--#
-- source: t/ps_type_deduction.test:2760
prepare s from 'select TIMEDIFF(?,"01:02:03")';
--#
-- source: t/ps_type_deduction.test:2766
prepare s from 'select TIMEDIFF(?,"2001-01-01 01:02:03")';
--#
-- source: t/ps_type_deduction.test:2775
prepare s from 'select TIMESTAMP(?)';
--#
-- source: t/ps_type_deduction.test:2777
prepare s from 'select TIMESTAMP(?,?)';
--#
-- source: t/ps_type_deduction.test:2783
prepare s from 'select TIMESTAMPADD(HOUR,?,?)';
--#
-- source: t/ps_type_deduction.test:2789
prepare s from 'select TIMESTAMPDIFF(HOUR,?,?)';
--#
-- source: t/ps_type_deduction.test:2794
prepare s from 'select TO_BASE64(?)';
--#
-- source: t/ps_type_deduction.test:2799
prepare s from 'select TO_DAYS(?)';
--#
-- source: t/ps_type_deduction.test:2814
prepare s from 'select TO_SECONDS(?)';
--#
-- source: t/ps_type_deduction.test:2819
prepare s from 'select TRIM(?)';
--#
-- source: t/ps_type_deduction.test:2824
prepare s from 'select TRUNCATE(?,?)';
--#
-- source: t/ps_type_deduction.test:2829
prepare s from 'select UCASE(?)';
--#
-- source: t/ps_type_deduction.test:2834
prepare s from 'select UNCOMPRESS(?)';
--#
-- source: t/ps_type_deduction.test:2839
prepare s from 'select UNCOMPRESSED_LENGTH(?)';
--#
-- source: t/ps_type_deduction.test:2844
prepare s from 'select UNHEX(?)';
--#
-- source: t/ps_type_deduction.test:2849
prepare s from 'select UNIX_TIMESTAMP()';
--#
-- source: t/ps_type_deduction.test:2851
prepare s from 'select UNIX_TIMESTAMP(?)';
--#
-- source: t/ps_type_deduction.test:2856
prepare s from 'select UpdateXML(?,?,?)';
--#
-- source: t/ps_type_deduction.test:2861
prepare s from 'select UPPER(?)';
--#
-- source: t/ps_type_deduction.test:2866
prepare s from 'select USER()';
--#
-- source: t/ps_type_deduction.test:2871
prepare s from 'select UTC_DATE()';
--#
-- source: t/ps_type_deduction.test:2876
prepare s from 'select UTC_TIME()';
--#
-- source: t/ps_type_deduction.test:2881
prepare s from 'select UTC_TIMESTAMP()';
--#
-- source: t/ps_type_deduction.test:2886
prepare s from 'select UUID()';
--#
-- source: t/ps_type_deduction.test:2891
prepare s from 'select UUID_SHORT()';
--#
-- source: t/ps_type_deduction.test:2896
prepare s from 'select UUID_TO_BIN(?)';
--#
-- source: t/ps_type_deduction.test:2898
prepare s from 'select UUID_TO_BIN(?,?)';
--#
-- source: t/ps_type_deduction.test:2903
prepare s from 'select VALIDATE_PASSWORD_STRENGTH(?)';
--#
-- source: t/ps_type_deduction.test:2909
prepare s from 'INSERT INTO t3 VALUES(?,2.0+?)';
--#
-- source: t/ps_type_deduction.test:2915
prepare s from 'select VAR_POP(?)';
--#
-- source: t/ps_type_deduction.test:2920
prepare s from 'select VAR_SAMP(?)';
--#
-- source: t/ps_type_deduction.test:2925
prepare s from 'select VARIANCE(?)';
--#
-- source: t/ps_type_deduction.test:2930
prepare s from 'select VERSION()';
--#
-- source: t/ps_type_deduction.test:2942
prepare s from 'select WEEK(?)';
--#
-- source: t/ps_type_deduction.test:2944
prepare s from 'select WEEK(?,?)';
--#
-- source: t/ps_type_deduction.test:2949
prepare s from 'select WEEKDAY(?)';
--#
-- source: t/ps_type_deduction.test:2954
prepare s from 'select WEEKOFYEAR(?)';
--#
-- source: t/ps_type_deduction.test:2959
prepare s from 'select WEIGHT_STRING(?)';
--#
-- source: t/ps_type_deduction.test:2964
prepare s from 'select YEAR(?)';
--#
-- source: t/ps_type_deduction.test:2969
prepare s from 'select YEARWEEK(?)';
--#
-- source: t/ps_type_deduction.test:2971
prepare s from 'select YEARWEEK(?,?)';
--#
-- source: t/ps_type_deduction.test:2974
CREATE FUNCTION f(a INTEGER) RETURNS INTEGER DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:2977
prepare s from 'select f(?)';
--#
-- source: t/ps_type_deduction.test:2982
CREATE FUNCTION f(a INTEGER UNSIGNED) RETURNS INTEGER UNSIGNED DETERMINISTIC
  RETURN a + 1;
--#
-- source: t/ps_type_deduction.test:2990
CREATE FUNCTION f(a BIGINT) RETURNS BIGINT DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:2998
CREATE FUNCTION f(a MEDIUMINT) RETURNS MEDIUMINT DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3006
CREATE FUNCTION f(a SMALLINT) RETURNS SMALLINT DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3014
CREATE FUNCTION f(a TINYINT) RETURNS TINYINT DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3022
CREATE FUNCTION f(a DECIMAL(38,12)) RETURNS DECIMAL(38,12) DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3030
CREATE FUNCTION f(a FLOAT) RETURNS FLOAT DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3038
CREATE FUNCTION f(a DOUBLE) RETURNS DOUBLE DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3046
CREATE FUNCTION f(a DATE) RETURNS DATE DETERMINISTIC
  RETURN a;
--#
-- source: t/ps_type_deduction.test:3054
CREATE FUNCTION f(a TIME(6)) RETURNS TIME(6) DETERMINISTIC
  RETURN a;
--#
-- source: t/ps_type_deduction.test:3062
CREATE FUNCTION f(a DATETIME(6)) RETURNS DATETIME(6) DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3070
CREATE FUNCTION f(a TIMESTAMP(6)) RETURNS TIMESTAMP(6) DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3078
CREATE FUNCTION f(a YEAR) RETURNS YEAR DETERMINISTIC
  RETURN a;
--#
-- source: t/ps_type_deduction.test:3086
CREATE FUNCTION f(a CHAR(8)) RETURNS CHAR(8) DETERMINISTIC
  RETURN a;
--#
-- source: t/ps_type_deduction.test:3094
CREATE FUNCTION f(a VARCHAR(255)) RETURNS VARCHAR(255) DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3102
CREATE FUNCTION f(a BINARY(8)) RETURNS BINARY(8) DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3110
CREATE FUNCTION f(a VARBINARY(255)) RETURNS VARBINARY(255) DETERMINISTIC
  RETURN - a;
--#
-- source: t/ps_type_deduction.test:3118
CREATE FUNCTION f(a BIT(64)) RETURNS BIT(64) DETERMINISTIC
  RETURN a;
--#
-- source: t/ps_type_deduction.test:3126
CREATE FUNCTION f2(a INTEGER, b INTEGER) RETURNS INTEGER DETERMINISTIC
  RETURN a + b;
--#
-- source: t/ps_type_deduction.test:3129
CREATE FUNCTION f3(a INTEGER, b INTEGER, c VARCHAR(100)) RETURNS INTEGER
                                                         DETERMINISTIC
  RETURN a + b + CAST(c AS SIGNED);
--#
-- source: t/ps_type_deduction.test:3133
prepare s from 'select f2(?, ?)';
--#
-- source: t/ps_type_deduction.test:3136
prepare s from 'select f3(?, ?, ?)';
--#
-- source: t/ps_type_deduction.test:3144
CREATE TABLE t1
(i1 TINYINT,
 i2 SMALLINT,
 i3 MEDIUMINT,
 i4 INTEGER,
 i8 BIGINT,
 dc1 DECIMAL(6,0),
 dc2 DECIMAL(16,10)
);
--#
-- source: t/ps_type_deduction.test:3154
INSERT INTO t1 VALUES(1, 1, 1, 1, 1, 1, 1.1111111111);
--#
-- source: t/ps_type_deduction.test:3156
PREPARE s1 FROM "SELECT i1+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3157
PREPARE s2 FROM "SELECT i2+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3158
PREPARE s3 FROM "SELECT i3+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3159
PREPARE s4 FROM "SELECT i4+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3160
PREPARE s5 FROM "SELECT i8+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3161
PREPARE s6 FROM "SELECT dc1+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3162
PREPARE s7 FROM "SELECT dc2+? FROM t1";
--#
-- source: t/ps_type_deduction.test:3164
SET @i1_max=127;
--#
-- source: t/ps_type_deduction.test:3165
SET @i2_max=32767;
--#
-- source: t/ps_type_deduction.test:3166
SET @i3_max=8388607;
--#
-- source: t/ps_type_deduction.test:3167
SET @i4_max=2147483647;
--#
-- source: t/ps_type_deduction.test:3168
SET @i8_max=9223372036854775807;
--#
-- source: t/ps_type_deduction.test:3169
SET @dc1_max=999999;
--#
-- source: t/ps_type_deduction.test:3170
SET @dc2_max=999999.9999999999;
--#
-- source: t/ps_type_deduction.test:3171
SET @dc1_ext=1.1234;
--#
-- source: t/ps_type_deduction.test:3172
SET @dc2_ext=1.12345678901234;
--#
-- source: t/ps_type_deduction.test:3174
EXECUTE s1 USING @i1_max;
--#
-- source: t/ps_type_deduction.test:3175
EXECUTE s2 USING @i2_max;
--#
-- source: t/ps_type_deduction.test:3176
EXECUTE s3 USING @i3_max;
--#
-- source: t/ps_type_deduction.test:3177
EXECUTE s4 USING @i4_max;
--#
-- source: t/ps_type_deduction.test:3179
EXECUTE s5 USING @i8_max;
--#
-- source: t/ps_type_deduction.test:3180
EXECUTE s6 USING @dc1_max;
--#
-- source: t/ps_type_deduction.test:3181
EXECUTE s7 USING @dc2_max;
--#
-- source: t/ps_type_deduction.test:3182
EXECUTE s6 USING @dc1_ext;
--#
-- source: t/ps_type_deduction.test:3183
EXECUTE s7 USING @dc2_ext;
--#
-- source: t/ps_type_deduction.test:3191
DEALLOCATE PREPARE s7;
--#
-- source: t/ps_type_deduction.test:3197
CREATE TABLE t1
(pk INTEGER,
 i1 TINYINT,
 i2 SMALLINT,
 i3 MEDIUMINT,
 i4 INTEGER,
 i8 BIGINT,
 i1u TINYINT UNSIGNED,
 i2u SMALLINT UNSIGNED,
 i3u MEDIUMINT UNSIGNED,
 i4u INTEGER UNSIGNED,
 i8u BIGINT UNSIGNED,
 dc DECIMAL(16,10),
 f4 FLOAT,
 f8 DOUBLE,
 vc VARCHAR(10),
 fc CHAR(10),
 vb VARBINARY(10),
 fb BINARY(10),
 d DATE,
 t TIME(6),
 dt DATETIME(6),
 ts TIMESTAMP(6)
);
--#
-- source: t/ps_type_deduction.test:3222
PREPARE si FROM
"INSERT INTO t1 VALUES(1,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
--#
-- source: t/ps_type_deduction.test:3225
PREPARE su FROM
"UPDATE t1
 SET i1=?, i2=?, i3=?, i4=?, i8=?, i1u=?, i2u=?, i3u=?, i4u=?, i8u=?,
     dc=?, f4=?, f8=?, vc=?, fc=?, vb=?, fb=?, d=?, t=?, dt=?, ts=?
 WHERE pk=1";
--#
-- source: t/ps_type_deduction.test:3231
PREPARE siu FROM
"INSERT INTO t1 VALUES(1,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)
 ON DUPLICATE KEY
 UPDATE i1=?, i2=?, i3=?, i4=?, i8=?, i1u=?, i2u=?, i3u=?, i4u=?, i8u=?,
     dc=?, f4=?, f8=?, vc=?, fc=?, vb=?, fb=?, d=?, t=?, dt=?, ts=?";
--#
-- source: t/ps_type_deduction.test:3237
SET @i8=1;
--#
-- source: t/ps_type_deduction.test:3238
SET @i8u=CAST(1 AS UNSIGNED);
--#
-- source: t/ps_type_deduction.test:3239
SET @dc=3.14159;
--#
-- source: t/ps_type_deduction.test:3240
SET @f8=3.14159E2;
--#
-- source: t/ps_type_deduction.test:3241
SET @vc='abcxyz';
--#
-- source: t/ps_type_deduction.test:3243
SET @d='2018-01-01';
--#
-- source: t/ps_type_deduction.test:3244
SET @t='01:01:01.999999';
--#
-- source: t/ps_type_deduction.test:3245
SET @dt='2018-01-01 01:01:01.999999';
--#
-- source: t/ps_type_deduction.test:3249
EXECUTE si USING @i8, @i8, @i8, @i8, @i8, @i8u, @i8u, @i8u, @i8u, @i8u,
                 @dc, @f8, @f8, @vc, @vc, @vb, @vb, @d, @t, @dt, @dt;
--#
-- source: t/ps_type_deduction.test:3252
EXECUTE su USING @i8, @i8, @i8, @i8, @i8, @i8u, @i8u, @i8u, @i8u, @i8u,
                 @dc, @f8, @f8, @vc, @vc, @vb, @vb, @d, @t, @dt, @dt;
--#
-- source: t/ps_type_deduction.test:3255
EXECUTE siu USING @i8, @i8, @i8, @i8, @i8, @i8u, @i8u, @i8u, @i8u, @i8u,
                  @dc, @f8, @f8, @vc, @vc, @vb, @vb, @d, @t, @dt, @dt,
                  @i8, @i8, @i8, @i8, @i8, @i8u, @i8u, @i8u, @i8u, @i8u,
                  @dc, @f8, @f8, @vc, @vc, @vb, @vb, @d, @t, @dt, @dt;
--#
-- source: t/ps_type_deduction.test:3260
SHOW STATUS LIKE 'Com_stmt_reprepare';
--#
-- source: t/ps_type_deduction.test:3262
DEALLOCATE PREPARE si;
--#
-- source: t/ps_type_deduction.test:3263
DEALLOCATE PREPARE su;
--#
-- source: t/ps_type_deduction.test:3264
DEALLOCATE PREPARE siu;
--#
-- source: t/ps_type_deduction.test:3268
SET @i8=555;
--#
-- source: t/ps_type_deduction.test:3270
SET @r8=2.71828e0;
--#
-- source: t/ps_type_deduction.test:3271
SET @vc1='abc';
--#
-- source: t/ps_type_deduction.test:3272
SET @vc2='xyz';
--#
-- source: t/ps_type_deduction.test:3280
PREPARE s1 FROM "SELECT ? + ?";
--#
-- source: t/ps_type_deduction.test:3282
EXECUTE s1 USING @r8, @r8;
--#
-- source: t/ps_type_deduction.test:3286
EXECUTE s1 USING @i8, @i8;
--#
-- source: t/ps_type_deduction.test:3296
PREPARE s1 FROM "SELECT 666 + (? + ?)";
--#
-- source: t/ps_type_deduction.test:3312
PREPARE s1 FROM "SELECT -(?)";
--#
-- source: t/ps_type_deduction.test:3314
EXECUTE s1 USING @r8;
--#
-- source: t/ps_type_deduction.test:3318
EXECUTE s1 USING @i8;
--#
-- source: t/ps_type_deduction.test:3326
PREPARE s1 FROM "SELECT 666 + -(?)";
--#
-- source: t/ps_type_deduction.test:3344
PREPARE s1 FROM "SELECT GREATEST(?, ?), LEAST(?, ?)";
--#
-- source: t/ps_type_deduction.test:3346
EXECUTE s1 USING @vc1, @vc2, @vc1, @vc2;
--#
-- source: t/ps_type_deduction.test:3352
EXECUTE s1 USING @i8, @i8, @r8, @r8;
--#
-- source: t/ps_type_deduction.test:3362
PREPARE s1 FROM "SELECT 666 + GREATEST(?, ?), 3.14e0 + LEAST(?, ?)";
--#
-- source: t/ps_type_deduction.test:3370
EXECUTE s1 USING @r8, @r8, @i8, @i8;
--#
-- source: t/ps_type_deduction.test:3382
PREPARE s1 FROM "SELECT COALESCE(?, ?)";
--#
-- source: t/ps_type_deduction.test:3384
EXECUTE s1 USING @vc1, @vc2;
--#
-- source: t/ps_type_deduction.test:3400
PREPARE s1 FROM "SELECT 666 + COALESCE(?, ?)";
--#
-- source: t/ps_type_deduction.test:3420
PREPARE s1 FROM "SELECT CASE ? WHEN 1 THEN ? ELSE ? END";
--#
-- source: t/ps_type_deduction.test:3422
EXECUTE s1 USING @i8, @vc1, @vc2;
--#
-- source: t/ps_type_deduction.test:3428
EXECUTE s1 USING @i8, @r8, @r8;
--#
-- source: t/ps_type_deduction.test:3438
PREPARE s1 FROM "SELECT 666 + CASE ? WHEN 1 THEN ? ELSE ? END";
--#
-- source: t/ps_type_deduction.test:3440
EXECUTE s1 USING @i8, @i8, @i8;
--#
-- source: t/ps_type_deduction.test:3458
PREPARE s1 FROM "SELECT IFNULL(?, ?)";
--#
-- source: t/ps_type_deduction.test:3476
PREPARE s1 FROM "SELECT 666 + IFNULL(?, ?)";
--#
-- source: t/ps_type_deduction.test:3496
PREPARE s1 FROM "SELECT NULLIF(?, ?)";
--#
-- source: t/ps_type_deduction.test:3514
PREPARE s1 FROM "SELECT 666 + NULLIF(?, ?)";
--#
-- source: t/ps_type_deduction.test:3534
PREPARE s1 FROM "SELECT IF(?, ?, ?)";
--#
-- source: t/ps_type_deduction.test:3552
PREPARE s1 FROM "SELECT 666 + IF(?, ?, ?)";
--#
-- source: t/ps_type_deduction.test:3572
SET @var1 = 'a';
--#
-- source: t/ps_type_deduction.test:3573
SET @var2 = 'b';
--#
-- source: t/ps_type_deduction.test:3574
PREPARE s FROM "DELETE FROM t1 WHERE (?, ?) NOT IN (SELECT 'a', 'b' FROM t2)";
--#
-- source: t/ps_type_deduction.test:3575
EXECUTE s USING @var1, @var2;
--#
-- source: t/ps_type_deduction.test:3578
PREPARE s FROM "SELECT * FROM t1 WHERE (?, ?) NOT IN (SELECT 'a', 'b' FROM t2)";
--#
-- source: t/ps_type_deduction.test:3586
PREPARE s FROM "SELECT NULL";
--#
-- source: t/ps_type_deduction.test:3589
PREPARE s FROM "SELECT NULL + ? ";
--#
-- source: t/ps_type_deduction.test:3590
set @iv=5;
--#
-- source: t/ps_type_deduction.test:3591
EXECUTE s USING @iv;
--#
-- source: t/ps_type_deduction.test:3592
set @ic='55';
--#
-- source: t/ps_type_deduction.test:3593
EXECUTE s USING @ic;
--#
-- source: t/ps_type_deduction.test:3601
PREPARE s FROM 'DO ST_ENVELOPE(CEILING(?))';
--#
-- source: t/ps_type_deduction.test:3605
CREATE TABLE t1 (
  col1 VARCHAR(100) NOT NULL COLLATE latin1_swedish_ci,
  col2 VARCHAR(200) NOT NULL COLLATE utf8mb4_general_ci
);
--#
-- source: t/ps_type_deduction.test:3609
PREPARE stmt1 FROM 'SELECT * FROM t1 WHERE col1 LIKE ? OR col2 LIKE ?';
--#
-- source: t/ps_type_deduction.test:3615
CREATE TABLE t(c VARCHAR(32));
--#
-- source: t/ps_type_deduction.test:3617
INSERT INTO t VALUES('xyz');
--#
-- source: t/ps_type_deduction.test:3619
PREPARE ps FROM "SELECT * FROM t WHERE c LIKE ? COLLATE utf8mb4_lt_0900_ai_ci";
--#
-- source: t/ps_type_deduction.test:3621
EXECUTE ps USING @v;
--#
-- source: t/ps_type_deduction.test:3623
PREPARE ps FROM "SELECT CONCAT(c, ? COLLATE utf8mb4_lt_0900_ai_ci) FROM t;";
--#
-- source: t/ps_type_deduction.test:3632
PREPARE ps FROM "SELECT format_bytes(?)";
--#
-- source: t/ps_type_deduction.test:3635
PREPARE ps FROM "SELECT format_pico_time(?)";
--#
-- source: t/ps_type_deduction.test:3638
PREPARE ps FROM "SELECT ps_thread_id(?)";
--#
-- source: t/ps_w_max_indexes_64.test:15
PREPARE stmt1 FROM ' EXPLAIN SELECT a FROM t1 ORDER BY b ';
--#
-- source: t/ps_w_max_indexes_64.test:22
SET @arg00=1 ;
--#
-- source: t/ps_w_max_indexes_64.test:23
PREPARE stmt1 FROM ' EXPLAIN SELECT a FROM t1 WHERE a > ? ORDER BY b ';
--#
-- source: t/ps_w_max_indexes_64.test:25
EXECUTE stmt1 USING @arg00;
--#
-- source: t/ps_w_max_indexes_64.test:29
DROP TABLE t1, t9;
--#
-- source: t/ps_w_max_indexes_64.test:109
DROP TABLE IF EXISTS t1, t1_1, t1_2, t9, t9_1, t9_2;
--#
-- source: t/ps_w_max_indexes_64.test:113
RENAME TABLE t1 TO t1_1, t9 TO t9_1 ;
--#
-- source: t/ps_w_max_indexes_64.test:115
RENAME TABLE t1 TO t1_2, t9 TO t9_2 ;
--#
-- source: t/ps_w_max_indexes_64.test:148
DROP TABLE t1, t9 ;
--#
-- source: t/ps_w_max_indexes_64.test:174
DROP TABLE t1, t1_1, t1_2, t9_1, t9_2, t9;
--#
-- source: t/qualify.test:4
CREATE TABLE t1 (
  a int NOT NULL,
  b int NOT NULL,
  c double NOT NULL
);
--#
-- source: t/qualify.test:9
INSERT INTO t1 VALUES (1,1,5),(1,1,2),(1,2,5),(2,1,4),(2,1,1),(2,2,2),(2,2,3),
(2,3,1),(2,3,1),(3,3,3),(3,3,5),(3,4,5),(4,4,5),(4,4,3),(5,3,1);
--#
-- source: t/qualify_hypergraph.test:173
SET @@sql_mode     = '';
--#
-- source: t/qualify_hypergraph.test:221
SET @@sql_mode = @orig_sql_mode;
--#
-- source: t/qualify_hypergraph.test:228
CREATE TABLE sales (salesperson_id INT, sale_amount DECIMAL(10, 2));
--#
-- source: t/qualify_hypergraph.test:229
INSERT INTO sales (salesperson_id, sale_amount)
VALUES (1, 100.00), (2, 200.00), (1, 150.00),
       (3, 300.00),(2, 120.00), (3, 250.00);
--#
-- source: t/qualify_hypergraph.test:232
ANALYZE TABLE sales;
--#
-- source: t/qualify_hypergraph.test:253
SET @start_value_optimizer_switch = @@optimizer_switch;
--#
-- source: t/qualify_hypergraph.test:254
SET optimizer_switch="hypergraph_optimizer=off";
--#
-- source: t/qualify_hypergraph.test:273
SET @@optimizer_switch = @start_value_optimizer_switch;
--#
-- source: t/qualify_hypergraph.test:280
DROP TABLE sales;
--#
-- source: t/qualify_hypergraph.test:286
CREATE TABLE t1 (pk INT);
--#
-- source: t/qualify_hypergraph.test:287
CREATE TABLE t2 (pk INT, col_decimal_10_8 DECIMAL(10,8));
--#
-- source: t/qualify_hypergraph.test:290
SET optimizer_switch="subquery_to_derived=on,hypergraph_optimizer=on";
--#
-- source: t/qualify_hypergraph.test:306
CREATE TABLE t1 (col_varchar137 VARCHAR(137), col_float FLOAT);
--#
-- source: t/qualify_hypergraph.test:307
CREATE TABLE t2 (pk INT);
--#
-- source: t/qualify_hypergraph.test:321
CREATE TABLE t1 (pk INT, col_float_key FLOAT );
--#
-- source: t/qualify_hypergraph.test:322
CREATE TABLE t2 (col_varchar132 VARCHAR(132), col_timestamp_key TIMESTAMP);
--#
-- source: t/qualify_hypergraph.test:342
CREATE TABLE cc (col_time TIME, col_year YEAR, col_double_key DOUBLE,
                 col_char_255 CHAR(255));
--#
-- source: t/qualify_hypergraph.test:344
ANALYZE TABLE cc;
--#
-- source: t/qualify_hypergraph.test:368
CREATE TABLE t(id INT PRIMARY KEY, x INT, b BLOB);
--#
-- source: t/qualify_hypergraph.test:369
INSERT INTO t(id, x) VALUES (1,1),(2,1),(3,1),(4,1),(5,0);
--#
-- source: t/query_attributes.test:13
SELECT mysql_query_attribute_string('a');
--#
-- source: t/query_attributes.test:18
query_attributes a b;
--#
-- source: t/query_attributes.test:22
query_attributes a b c d;
--#
-- source: t/query_attributes.test:23
SELECT mysql_query_attribute_string('a'), mysql_query_attribute_string('c');
--#
-- source: t/query_attributes.test:26
query_attributes 'a' "b c";
--#
-- source: t/query_attributes.test:29
query_attributes '' 'a';
--#
-- source: t/query_attributes.test:30
SELECT mysql_query_attribute_string('');
--#
-- source: t/query_attributes.test:97
query_attributes 'a' 'b c';
--#
-- source: t/query_attributes.test:98
reset_connection;
--#
-- source: t/query_expression-bugs.test:14
CREATE TABLE t1(
  c1 TEXT,
  c2 CHAR(255) DEFAULT NULL
);
--#
-- source: t/query_expression-bugs.test:24
SELECT JSON_PRETTY(JSON_EXTRACT(trace,"$.steps[*].join_execution"))
   FROM information_schema.optimizer_trace;
--#
-- source: t/query_expression-bugs.test:36
SELECT MAX(c1) OVER (ORDER BY c2 ROWS CURRENT ROW) AS col FROM t1
INTERSECT DISTINCT
SELECT c2 = '' OR 447938560 FROM t1;
--#
-- source: t/query_expression-bugs.test:44
SET optimizer_trace=default;
--#
-- source: t/query_expression-bugs.test:54
PREPARE p0 FROM '(SELECT 3 AS three) EXCEPT (SELECT 1)';
--#
-- source: t/query_expression-bugs.test:55
SET SESSION optimizer_switch = 'hash_set_operations=off';
--#
-- source: t/query_expression-bugs.test:56
SET SESSION optimizer_trace = 'enabled=on';
--#
-- source: t/query_expression-bugs.test:57
EXECUTE p0;
--#
-- source: t/query_expression-bugs.test:59
SELECT JSON_PRETTY(JSON_EXTRACT(trace,
    '$.steps[*].join_execution.steps[*]."materialize for except"')) AS j
FROM information_schema.OPTIMIZER_TRACE;
--#
-- source: t/query_expression-bugs.test:63
SET SESSION optimizer_switch = 'hash_set_operations=on';
--#
-- source: t/query_expression-bugs.test:116
DROP PREPARE p0;
--#
-- source: t/query_expression-bugs.test:118
SET SESSION optimizer_trace = 'enabled=default';
--#
-- source: t/query_expression-bugs.test:119
SET SESSION optimizer_switch = 'hash_set_operations=default';
--#
-- source: t/query_expression-bugs.test:124
CREATE TABLE c (
  pk int NOT NULL AUTO_INCREMENT,
  col_datetime_key datetime DEFAULT NULL,
  col_varchar_key varchar(1) DEFAULT NULL,
  PRIMARY KEY (pk),
  KEY idx_c_col_datetime_key (col_datetime_key),
  KEY idx_c_col_varchar_key (col_varchar_key)
);
--#
-- source: t/query_expression-bugs.test:133
INSERT INTO c VALUES (1,'2022-10-30 08:18:58','o');
--#
-- source: t/query_expression-bugs.test:135
INSERT INTO c VALUES (3,'2015-09-01 16:34:18','X');
--#
-- source: t/query_expression-bugs.test:136
INSERT INTO c VALUES (4,'2020-08-29 15:09:33','m');
--#
-- source: t/query_expression-bugs.test:137
INSERT INTO c VALUES (5,'2018-07-01 22:36:45','d');
--#
-- source: t/query_expression-bugs.test:138
INSERT INTO c VALUES (6,'2028-02-07 02:02:10','q');
--#
-- source: t/query_expression-bugs.test:139
INSERT INTO c VALUES (7,'2016-02-04 17:29:46','8');
--#
-- source: t/query_expression-bugs.test:140
INSERT INTO c VALUES (8,'2037-07-02 21:02:05','0');
--#
-- source: t/query_expression-bugs.test:142
INSERT INTO c VALUES (10,'1973-07-18 13:38:35','v');
--#
-- source: t/query_expression-bugs.test:146
INSERT INTO c VALUES (14,'1992-10-24 00:44:20','L');
--#
-- source: t/query_expression-bugs.test:147
INSERT INTO c VALUES (15,'1995-05-04 07:35:45','W');
--#
-- source: t/query_expression-bugs.test:149
INSERT INTO c VALUES (17,'1998-02-15 07:48:55','V');
--#
-- source: t/query_expression-bugs.test:151
INSERT INTO c VALUES (19,'1991-03-04 15:36:40','D');
--#
-- source: t/query_expression-bugs.test:152
INSERT INTO c VALUES (20,'1973-06-24 15:12:44','O');
--#
-- source: t/query_expression-bugs.test:154
SELECT pk FROM c WHERE pk IN (SELECT 2 EXCEPT SELECT 4);
--#
-- source: t/query_expression-bugs.test:155
SELECT pk FROM c WHERE pk IN (SELECT 2 EXCEPT SELECT 4) ORDER BY pk;
--#
-- source: t/query_expression-bugs.test:157
DROP TABLE c;
--#
-- source: t/query_expression-bugs.test:163
INSERT INTO t VALUES (1), (2), (3), (4), (5);
--#
-- source: t/query_expression-bugs.test:167
(SELECT 2 AS two UNION ALL SELECT 2)
EXCEPT ALL
SELECT 2;
--#
-- source: t/query_expression-bugs.test:175
SELECT i FROM t WHERE i IN ( (SELECT 2 UNION ALL SELECT 2)
                             EXCEPT ALL
                             SELECT 2 );
--#
-- source: t/query_expression-bugs.test:184
SET optimizer_switch="hash_set_operations=off";
--#
-- source: t/query_expression-bugs.test:194
SET optimizer_switch="hash_set_operations=default";
--#
-- source: t/query_expression-bugs.test:202
CREATE TABLE t1 (c1 INT, c2 TIME);
--#
-- source: t/query_expression-bugs.test:204
INSERT INTO t1 VALUES (4,'09:29:08'), (NULL,'19:11:10'), (2,'11:57:26'),
                      (6,'00:39:46'), (6,'03:28:15'),    (8,'06:44:18'),
                      (2,'14:36:39'), (6,'18:42:45'),    (8,'02:57:29'),
                      (3,'16:46:13');
--#
-- source: t/query_expression-bugs.test:208
CREATE VIEW view_t1 AS SELECT * FROM t1;
--#
-- source: t/query_expression-bugs.test:212
SELECT SUBSTRING(t.rep, 1, 4) AS sub, LENGTH(t.rep) AS len
FROM
( SELECT REPEAT(c1, c2) AS rep FROM view_t1
  EXCEPT DISTINCT
  SELECT DISTINCT RANK() OVER () FROM t1 ) AS t
ORDER BY len;
--#
-- source: t/query_expression-bugs.test:219
DROP VIEW view_t1;
--#
-- source: t/query_expression-bugs.test:225
CREATE TABLE t(pka INT NOT NULL AUTO_INCREMENT, a1 INT, a2 INT, PRIMARY KEY(pka));
--#
-- source: t/query_expression-bugs.test:226
INSERT INTO t(a1,a2) VALUES (1,3), (2,5), (3,7), (4,8), (5,9), (6,10), (7,11);
--#
-- source: t/query_expression-bugs.test:227
INSERT INTO t(a1,a2) SELECT a1,a2 FROM t;
--#
-- source: t/query_expression-bugs.test:230
SELECT * FROM ( (SELECT a1,a2 FROM t ORDER BY a1,a2 ASC)
                ORDER BY a2/a1 DESC LIMIT 7 ) AS derived;
--#
-- source: t/query_expression-bugs.test:248
CREATE TABLE t(i int, b LONGTEXT);
--#
-- source: t/query_expression-bugs.test:249
INSERT INTO t VALUES (0, REPEAT('x', 120000)),
                      
                     (0, REPEAT('y', @@set_operations_buffer_size)),
                     (0, REPEAT('z', 12000));
--#
-- source: t/query_expression-bugs.test:259
SELECT LENGTH(b) FROM (SELECT * FROM t INTERSECT SELECT * FROM t) derived;
--#
-- source: t/query_expression-bugs.test:264
SELECT JSON_PRETTY(JSON_EXTRACT(
  trace,
  '$.steps[*].join_execution.steps[*]."materialize for intersect"')) AS info
FROM information_schema.OPTIMIZER_TRACE AS t;
--#
-- source: t/query_expression-bugs.test:269
TRUNCATE t;
--#
-- source: t/query_expression-bugs.test:270
INSERT INTO t VALUES (0, REPEAT('x', 12000)),
                      
                     (0, REPEAT('x', 140000)),
                     (0, REPEAT('z', 120000));
--#
-- source: t/query_expression-bugs.test:285
SET optimizer_trace='enabled=default';
--#
-- source: t/query_expression-bugs.test:291
SELECT 'a' AS f1, 'b' AS f2, 'c' AS f3
UNION
SELECT 'a' AS f1 , NULL AS f2, 'c' AS f3
ORDER BY f2, f3;
--#
-- source: t/query_expression-bugs.test:306
INSERT INTO t1 SELECT CONCAT('1', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:307
INSERT INTO t1 SELECT CONCAT('2', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:308
INSERT INTO t1 SELECT CONCAT('3', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:309
INSERT INTO t1 SELECT CONCAT('4', c1), c2 FROM t1;
--#
-- source: t/query_expression-bugs.test:312
SET set_operations_buffer_size = 16384;
--#
-- source: t/query_expression-bugs.test:337
SET set_operations_buffer_size= 131072;
--#
-- source: t/query_expression-bugs.test:351
SET set_operations_buffer_size= 131072*32;
--#
-- source: t/query_expression-bugs.test:361
SET set_operations_buffer_size= 131072*64;
--#
-- source: t/query_expression-bugs.test:371
SET set_operations_buffer_size=default;
--#
-- source: t/query_expression-bugs.test:390
CREATE TABLE t0(c0 INT) ;
--#
-- source: t/query_expression-bugs.test:391
CREATE TABLE t1(c1 INT PRIMARY KEY) ;
--#
-- source: t/query_expression-bugs.test:393
INSERT INTO t1(c1) VALUES(1);
--#
-- source: t/query_expression-bugs.test:394
SELECT DISTINCT *
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
INTERSECT
SELECT DISTINCT *
FROM t1 RIGHT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:402
SELECT c1 FROM t1 INTERSECT SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:403
SELECT c1 FROM t1 EXCEPT SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:405
SELECT c1 FROM t1 INTERSECT ALL SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:406
SELECT c1 FROM t1 EXCEPT ALL SELECT c0 FROM t0;
--#
-- source: t/query_expression-bugs.test:408
SELECT DISTINCT COUNT(*) AS c, SUM(t0.c0) AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
INTERSECT
SELECT DISTINCT 1, t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:413
SELECT DISTINCT COUNT(*) AS c, SUM(t0.c0) AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
GROUP BY t1.c1
INTERSECT
SELECT DISTINCT 1, t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:419
SELECT DISTINCT SUM(t0.c0) AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
GROUP BY ROLLUP(t1.c1)
INTERSECT
SELECT DISTINCT t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:425
SELECT SUM(t0.c0) OVER () AS s
FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0
INTERSECT
SELECT DISTINCT t1.c1 FROM t1 LEFT JOIN t0 ON t1.c1 = t0.c0;
--#
-- source: t/query_expression-bugs.test:430
SET optimizer_switch='hash_set_operations=off';
--#
-- source: t/query_expression-bugs.test:436
SET optimizer_switch='hash_set_operations=default';
--#
-- source: t/query_expression-bugs.test:440
SELECT null AS c1, null AS c2 INTERSECT SELECT 2,2;
--#
-- source: t/query_expression-bugs.test:441
SELECT c0 FROM t0 INTERSECT SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:451
TRUNCATE t0;
--#
-- source: t/query_expression-bugs.test:452
INSERT INTO t0 VALUES (NULL), (1), (1);
--#
-- source: t/query_expression-bugs.test:454
SELECT c0 FROM t0 INTERSECT ALL SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:457
SELECT c0 FROM t0 EXCEPT SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:458
SELECT c0 FROM t0 EXCEPT ALL SELECT c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:476
INSERT INTO t0(c0) VALUES(NULL), (NULL), (3), (5);
--#
-- source: t/query_expression-bugs.test:477
INSERT INTO t1(c1) VALUES(1), (3), (4);
--#
-- source: t/query_expression-bugs.test:479
SELECT AVG(c0), c0 FROM t0 GROUP BY c0
INTERSECT
SELECT c1, c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:483
SELECT AVG(c0) OVER (PARTITION BY c0), c0 FROM t0 GROUP BY c0
INTERSECT
SELECT c1, c1 FROM t1;
--#
-- source: t/query_expression-bugs.test:493
SELECT 62 INTERSECT SELECT NULL;
--#
-- source: t/query_expression-bugs.test:494
SELECT 62 EXCEPT SELECT NULL;
--#
-- source: t/query_expression-bugs.test:500
SELECT NULL INTERSECT SELECT 1;
--#
-- source: t/query_expression-bugs.test:501
SELECT 1 INTERSECT SELECT NULL;
--#
-- source: t/query_expression-bugs.test:508
CREATE TABLE t0(c0 FLOAT PRIMARY KEY, c1 FLOAT);
--#
-- source: t/query_expression-bugs.test:509
CREATE TABLE t1(c0 FLOAT, c1 FLOAT);
--#
-- source: t/query_expression-bugs.test:511
INSERT INTO t1(c0) VALUES(NULL);
--#
-- source: t/query_expression-bugs.test:513
SELECT * FROM t0 LEFT JOIN t1 ON t0.c1 > t1.c1
INTERSECT
SELECT * FROM t0 RIGHT JOIN t1 ON t0.c1 > t1.c1;
--#
-- source: t/query_expression-bugs.test:517
SELECT * FROM t0 LEFT JOIN t1 ON t0.c1 > t1.c1;
--#
-- source: t/query_expression-bugs.test:519
SELECT * FROM t0 RIGHT JOIN t1 ON t0.c1 > t1.c1;
--#
-- source: t/query_expression.test:32
CREATE TABLE t(i INT) ENGINE=innodb;
--#
-- source: t/query_expression.test:34
INSERT INTO t
   WITH RECURSIVE cte AS (
      SELECT 0 AS i
      UNION
      SELECT 1 AS i
      UNION
      SELECT i+2 FROM cte
      WHERE i+2 < 1024
   )
   SELECT i FROM cte;
--#
-- source: t/query_expression.test:46
INSERT INTO t select i FROM  t;
--#
-- source: t/query_expression.test:48
SET SESSION set_operations_buffer_size = 16384;
--#
-- source: t/query_expression.test:49
SELECT * FROM (SELECT * FROM t INTERSECT SELECT * FROM t) AS derived ORDER BY i LIMIT 2;
--#
-- source: t/query_expression.test:50
SET SESSION set_operations_buffer_size = default;
--#
-- source: t/range_debug.test:7
CREATE TABLE t(a INT, b INT, c INT, KEY (a), KEY (b));
--#
-- source: t/range_debug.test:8
INSERT INTO t VALUES (1,2,3), (2,3,4), (3,4,5), (4,5,6), (5,6,7);
--#
-- source: t/range_debug.test:12
SET debug = '+d,info';
--#
-- source: t/range_debug.test:13
SELECT * FROM t WHERE a = 1 AND b = 2;
--#
-- source: t/range_debug.test:14
SELECT * FROM t WHERE a = 1 OR b = 2;
--#
-- source: t/range_debug.test:15
SET debug = '-d,info';
--#
-- source: t/range_types.test:8
CREATE TABLE t1 (pk YEAR PRIMARY KEY);
--#
-- source: t/range_types.test:9
INSERT INTO t1 VALUES (2020), (2021), (2022), (2023), (2024);
--#
-- source: t/range_types.test:10
SELECT COUNT(*) FROM t1 WHERE pk > 2025;
--#
-- source: t/range_types.test:11
SELECT pk FROM t1 WHERE pk > 2025;
--#
-- source: t/range_types.test:12
SELECT COUNT(*) FROM t1 WHERE pk < 2030;
--#
-- source: t/range_types.test:13
SELECT pk FROM t1 WHERE pk < 2030;
--#
-- source: t/range_types.test:14
SELECT pk FROM t1 WHERE pk = 2025;
--#
-- source: t/range_types.test:15
SELECT pk FROM t1 WHERE pk = 2022;
--#
-- source: t/range_types.test:16
SELECT pk FROM t1 WHERE pk <> 2022;
--#
-- source: t/range_types.test:17
SELECT pk FROM t1 WHERE pk BETWEEN 2021 AND 2023;
--#
-- source: t/range_types.test:18
SELECT pk FROM t1 WHERE pk IN ('2025', '2026');
--#
-- source: t/range_types.test:19
SELECT pk FROM t1 WHERE pk IN ('2021', '2022');
--#
-- source: t/range_types.test:20
SELECT pk FROM t1 WHERE pk NOT IN ('2025', '2026');
--#
-- source: t/range_types.test:21
SELECT pk FROM t1 WHERE pk NOT IN ('2021', '2022');
--#
-- source: t/range_types.test:26
CREATE TABLE t1 (pk TIME PRIMARY KEY);
--#
-- source: t/range_types.test:31
SELECT COUNT(*) FROM t1 WHERE pk > '02:00:00';
--#
-- source: t/range_types.test:33
SELECT pk FROM t1 WHERE pk > '01:00:01';
--#
-- source: t/range_types.test:35
SELECT COUNT(*) FROM t1 WHERE pk < '03:00:00';
--#
-- source: t/range_types.test:37
SELECT pk FROM t1 WHERE pk < '03:00:00';
--#
-- source: t/range_types.test:39
SELECT pk FROM t1 WHERE pk = '03:00:00';
--#
-- source: t/range_types.test:41
SELECT pk FROM t1 WHERE pk = '01:00:01';
--#
-- source: t/range_types.test:43
SELECT pk FROM t1 WHERE pk <> '01:00:01';
--#
-- source: t/range_types.test:45
SELECT pk FROM t1 WHERE pk BETWEEN '01:00:01' AND '01:01:01';
--#
-- source: t/range_types.test:47
SELECT pk FROM t1 WHERE pk IN ('01:00:01', '01:01:01');
--#
-- source: t/range_types.test:49
SELECT pk FROM t1 WHERE pk IN ('03:00:01', '03:01:01');
--#
-- source: t/range_types.test:51
SELECT pk FROM t1 WHERE pk NOT IN ('01:00:01', '01:01:01');
--#
-- source: t/range_types.test:56
CREATE TABLE t1 (pk DATE PRIMARY KEY);
--#
-- source: t/range_types.test:61
SELECT COUNT(*) FROM t1 WHERE pk > '2022-12-10';
--#
-- source: t/range_types.test:63
SELECT pk FROM t1 WHERE pk > '2022-12-10';
--#
-- source: t/range_types.test:65
SELECT COUNT(*) FROM t1 WHERE pk < '2030-01-01';
--#
-- source: t/range_types.test:67
SELECT pk FROM t1 WHERE pk < '2030-01-01';
--#
-- source: t/range_types.test:69
SELECT pk FROM t1 WHERE pk = '2030-01-01';
--#
-- source: t/range_types.test:71
SELECT pk FROM t1 WHERE pk = '2020-02-27';
--#
-- source: t/range_types.test:73
SELECT pk FROM t1 WHERE pk <> '2020-02-27';
--#
-- source: t/range_types.test:75
SELECT pk FROM t1 WHERE pk BETWEEN '2020-02-27' AND '2021-02-11';
--#
-- source: t/range_types.test:77
SELECT pk FROM t1 WHERE pk IN ('2030-01-30', '2031-02-28');
--#
-- source: t/range_types.test:79
SELECT pk FROM t1 WHERE pk IN ('2020-01-31', '2020-02-27');
--#
-- source: t/range_types.test:81
SELECT pk FROM t1 WHERE pk NOT IN ('2020-01-30', '2020-02-28');
--#
-- source: t/range_types.test:86
CREATE TABLE t1 (pk DATETIME PRIMARY KEY);
--#
-- source: t/range_types.test:92
SELECT COUNT(*) FROM t1 WHERE pk > '2022-01-01 01:00:10';
--#
-- source: t/range_types.test:94
SELECT pk FROM t1 WHERE pk > '2022-01-01 01:00:10';
--#
-- source: t/range_types.test:96
SELECT COUNT(*) FROM t1 WHERE pk < '2022-01-01 01:00:00';
--#
-- source: t/range_types.test:98
SELECT pk FROM t1 WHERE pk < '2022-01-01 01:00:00';
--#
-- source: t/range_types.test:100
SELECT pk FROM t1 WHERE pk = '2022-02-01 01:00:10';
--#
-- source: t/range_types.test:102
SELECT pk FROM t1 WHERE pk = '2022-01-01 00:00:00';
--#
-- source: t/range_types.test:104
SELECT pk FROM t1 WHERE pk <> '2022-01-01 00:00:01';
--#
-- source: t/range_types.test:111
SELECT pk
FROM t1
WHERE pk BETWEEN '2022-01-01 00:00:01' AND '2022-01-01 01:00:00';
--#
-- source: t/range_types.test:119
SELECT pk FROM t1 WHERE pk IN ('2030-01-02 00:00:00', '2031-01-02 00:00:01');
--#
-- source: t/range_types.test:125
SELECT pk FROM t1 WHERE pk IN ('2022-01-01 00:00:00', '2022-01-01 00:00:01');
--#
-- source: t/range_types.test:132
SELECT pk
FROM t1
WHERE pk NOT IN ('2022-01-02 00:00:00', '2022-01-02 00:00:01');
--#
-- source: t/range_types.test:141
SELECT pk
FROM t1
WHERE pk NOT IN ('2022-01-01 00:00:00', '2022-01-01 00:00:01');
--#
-- source: t/range_types.test:149
CREATE TABLE t1 (pk TIMESTAMP PRIMARY KEY);
--#
-- source: t/read_only.test:28
create user test@localhost;
--#
-- source: t/read_only.test:29
grant CREATE, SELECT, DROP on *.* to test@localhost;
--#
-- source: t/read_only.test:61
select @@global.read_only;
--#
-- source: t/read_only.test:73
update t1 set a=1 where 1=0;
--#
-- source: t/read_only.test:77
update t1,t2 set t1.a=t2.a+1 where t1.a=t2.a;
--#
-- source: t/read_only.test:81
delete t1,t2 from t1,t2 where t1.a=t2.a;
--#
-- source: t/read_only.test:85
create temporary table t3 (a int);
--#
-- source: t/read_only.test:89
insert into t3 values(1);
--#
-- source: t/read_only.test:95
update t1,t3 set t1.a=t3.a+1 where t1.a=t3.a;
--#
-- source: t/read_only.test:98
update t1,t3 set t3.a=t1.a+1 where t1.a=t3.a;
--#
-- source: t/read_only.test:100
update t4,t3 set t4.a=t3.a+1 where t4.a=t3.a;
--#
-- source: t/read_only.test:103
delete t1 from t1,t3 where t1.a=t3.a;
--#
-- source: t/read_only.test:105
delete t3 from t1,t3 where t1.a=t3.a;
--#
-- source: t/read_only.test:107
delete t4 from t3,t4 where t4.a=t3.a;
--#
-- source: t/read_only.test:145
unlock tables ;
--#
-- source: t/read_only.test:281
delete from mysql.user where User like 'mysqltest_%';
--#
-- source: t/read_only.test:282
delete from mysql.db where User like 'mysqltest_%';
--#
-- source: t/read_only.test:283
delete from mysql.tables_priv where User like 'mysqltest_%';
--#
-- source: t/read_only.test:284
delete from mysql.columns_priv where User like 'mysqltest_%';
--#
-- source: t/read_only.test:287
create user `mysqltest_u1`@`%`;
--#
-- source: t/read_only.test:288
grant all on mysqltest_db2.* to `mysqltest_u1`@`%`;
--#
-- source: t/read_only.test:290
grant all on mysqltest_db1.* to `mysqltest_u1`@`%`;
--#
-- source: t/read_only.test:298
show databases like '%mysqltest_db2%';
--#
-- source: t/read_only.test:352
UPDATE t1 SET a= 1;
--#
-- source: t/read_only.test:372
set sql_mode= @orig_sql_mode;
--#
-- source: t/read_only.test:379
CREATE TEMPORARY TABLE t1(a1 INT);
--#
-- source: t/read_only.test:380
CREATE TEMPORARY TABLE t3(a3 INT);
--#
-- source: t/read_only.test:385
RENAME TABLE t1 to t3;
--#
-- source: t/read_only.test:397
SET @save_read_only= @@global.read_only;
--#
-- source: t/read_only.test:400
GRANT CREATE, DROP, INSERT, CREATE TABLESPACE, ALTER ROUTINE, FILE, RELOAD ON *.* TO test@localhost;
--#
-- source: t/read_only.test:414
CREATE DATABASE new;
--#
-- source: t/read_only.test:421
DROP DATABASE new;
--#
-- source: t/read_only.test:427
CREATE TABLE t1(fld1 INT);
--#
-- source: t/read_only.test:434
ALTER TABLE t1 RENAME COLUMN fld1 TO fld1;
--#
-- source: t/read_only.test:446
CREATE INDEX idx1 ON t1 (fld1) USING BTREE;
--#
-- source: t/read_only.test:449
DROP INDEX idx1 ON t1;
--#
-- source: t/read_only.test:460
CREATE TABLE t2(fld1 INT) ENGINE=MYISAM;
--#
-- source: t/read_only.test:472
FOR EACH ROW BEGIN END;
--#
-- source: t/read_only.test:503
ADD DATAFILE 'ts1.ibd' ENGINE=INNODB;
--#
-- source: t/read_only.test:515
CREATE FUNCTION f1() RETURNS INT RETURN 5;
--#
-- source: t/read_only.test:530
CREATE PROCEDURE p1() select 1;
--#
-- source: t/read_only.test:542
SET @saved_event_scheduler= @@global.event_scheduler;
--#
-- source: t/read_only.test:545
EVERY 10 HOUR DO SELECT 1;
--#
-- source: t/read_only.test:548
CREATE EVENT event1 ON SCHEDULE EVERY 10 HOUR DO SELECT 1;
--#
-- source: t/read_only.test:588
SET @save_super_read_only= @@global.super_read_only;
--#
-- source: t/read_only.test:594
GRANT ENCRYPTION_KEY_ADMIN ON *.* TO user1@localhost;
--#
-- source: t/read_only_ddl.test:8
create table t_alter(i int);
--#
-- source: t/read_only_ddl.test:9
insert into t_alter values(1);
--#
-- source: t/read_only_ddl.test:17
create user nonsuper@localhost;
--#
-- source: t/read_only_ddl.test:18
grant CREATE, SELECT, DROP on *.* to nonsuper@localhost;
--#
-- source: t/read_only_ddl.test:35
select * from t_create;
--#
-- source: t/read_only_ddl.test:36
drop table t_create;
--#
-- source: t/read_only_ddl.test:37
show create table t_alter;
--#
-- source: t/read_only_ddl.test:38
alter table t_alter comment = '';
--#
-- source: t/read_only_ddl.test:39
select @@innodb_read_only, @@transaction_read_only, @@read_only, @@super_read_only;
--#
-- source: t/read_only_ddl.test:47
create table t_create (a int);
--#
-- source: t/read_only_ddl.test:49
alter table t_alter comment = 'new comment';
--#
-- source: t/read_only_ddl.test:116
set @@session.transaction_read_only = 0;
--#
-- source: t/read_only_ddl.test:121
set @@session.transaction_read_only = 1;
--#
-- source: t/read_only_ddl.test:314
drop table t_alter;
--#
-- source: t/read_only_ddl.test:315
drop user nonsuper@localhost;
--#
-- source: t/read_only_innodb.test:10
DROP TABLE IF EXISTS table_11733 ;
--#
-- source: t/read_only_innodb.test:26
create table table_11733 (a int) engine=InnoDb;
--#
-- source: t/read_only_innodb.test:30
insert into table_11733 values(11733);
--#
-- source: t/read_only_innodb.test:37
select * from table_11733 ;
--#
-- source: t/read_only_innodb.test:43
drop table table_11733 ;
--#
-- source: t/read_only_innodb.test:53
GRANT CREATE, SELECT, DROP ON *.* TO test@localhost;
--#
-- source: t/read_only_innodb.test:99
CREATE USER bug33669@localhost;
--#
-- source: t/read_only_innodb.test:101
CREATE TABLE db1.t1 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:102
CREATE TABLE db1.t2 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:104
INSERT INTO db1.t2 VALUES (2);
--#
-- source: t/read_only_innodb.test:105
GRANT CREATE TEMPORARY TABLES, DROP, INSERT, DELETE, UPDATE,
      SELECT, LOCK TABLES ON db1.* TO bug33669@localhost;
--#
-- source: t/read_only_innodb.test:114
CREATE TEMPORARY TABLE temp (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:115
INSERT INTO temp VALUES (1);
--#
-- source: t/read_only_innodb.test:116
DROP TABLE temp;
--#
-- source: t/read_only_innodb.test:122
LOCK TABLES t1 READ, t2 READ;
--#
-- source: t/read_only_innodb.test:124
INSERT INTO temp values (1);
--#
-- source: t/read_only_innodb.test:140
SELECT * FROM temp;
--#
-- source: t/read_only_innodb.test:147
LOCK TABLES t1 READ, temp WRITE;
--#
-- source: t/read_only_innodb.test:159
CREATE TEMPORARY TABLE t1 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:169
CREATE TEMPORARY TABLE temp1 (a INT) ENGINE=INNODB;
--#
-- source: t/read_only_innodb.test:170
CREATE TEMPORARY TABLE temp2 LIKE temp1;
--#
-- source: t/read_only_innodb.test:172
INSERT INTO temp1 VALUES (10);
--#
-- source: t/read_only_innodb.test:173
INSERT INTO temp2 VALUES (10);
--#
-- source: t/read_only_innodb.test:174
INSERT INTO temp1 SELECT * FROM t1;
--#
-- source: t/read_only_innodb.test:175
INSERT INTO temp2 SELECT * FROM t2;
--#
-- source: t/read_only_innodb.test:176
SELECT * FROM temp1 ORDER BY a;
--#
-- source: t/read_only_innodb.test:177
SELECT * FROM temp2 ORDER BY a;
--#
-- source: t/read_only_innodb.test:179
SELECT * FROM temp1,temp2;
--#
-- source: t/read_only_innodb.test:188
DELETE temp1, temp2 FROM temp1, temp2;
--#
-- source: t/read_only_innodb.test:195
DROP TABLE temp1, temp2;
--#
-- source: t/read_only_innodb.test:201
INSERT INTO temp1 (a) VALUES ((SELECT MAX(a) FROM t1));
--#
-- source: t/read_only_innodb.test:203
INSERT INTO temp2 (a) VALUES ((SELECT MAX(a) FROM t2));
--#
-- source: t/read_only_innodb.test:206
INSERT INTO temp1 SELECT * FROM t1 WHERE a < (SELECT MAX(a) FROM t2);
--#
-- source: t/read_only_innodb.test:207
INSERT INTO temp2 SELECT * FROM t2 WHERE a > (SELECT MAX(a) FROM t1);
--#
-- source: t/read_only_innodb.test:221
INSERT INTO temp1 VALUES (1),(2);
--#
-- source: t/read_only_innodb.test:222
INSERT INTO temp2 VALUES (3),(4);
--#
-- source: t/read_only_innodb.test:223
UPDATE temp1,temp2 SET temp1.a = 5, temp2.a = 10;
--#
-- source: t/read_only_innodb.test:224
SELECT * FROM temp1, temp2;
--#
-- source: t/read_only_innodb.test:233
DROP USER bug33669@localhost;
--#
-- source: t/read_only_persisted_plugin_variables.test:23
call mtr.add_suppression("option 'thread_stack':");
--#
-- source: t/read_only_persisted_plugin_variables.test:26
CALL mtr.add_suppression("Could not increase number of max_open_files to more than *");
--#
-- source: t/read_only_persisted_plugin_variables.test:38
SELECT count(*) from performance_schema.persisted_variables;
--#
-- source: t/read_only_persisted_plugin_variables.test:47
CALL mtr.add_suppression("Plugin audit_log reported *");
--#
-- source: t/read_only_persisted_plugin_variables.test:50
SELECT * FROM performance_schema.persisted_variables ORDER BY VARIABLE_NAME;
--#
-- source: t/read_only_persisted_plugin_variables.test:51
SELECT VARIABLE_NAME FROM performance_schema.variables_info WHERE VARIABLE_SOURCE = 'PERSISTED' ORDER BY VARIABLE_NAME;
--#
-- source: t/read_only_persisted_variables.test:14
SET @@persist_only.max_execution_time=60000;
--#
-- source: t/read_only_persisted_variables.test:16
SET @@persist_only.max_user_connections=10, PERSIST_ONLY max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:17
SET @@persist_only.max_user_connections=10, @@persist_only.max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:22
SET @@persist_only.autocommit=0, @@global.max_user_connections=10;
--#
-- source: t/read_only_persisted_variables.test:28
SET @@persist_only.autocommit=0, @@session.auto_increment_offset=10;
--#
-- source: t/read_only_persisted_variables.test:29
SET SESSION auto_increment_offset=20, PERSIST_ONLY max_user_connections=10;
--#
-- source: t/read_only_persisted_variables.test:30
SET @@session.auto_increment_offset=20, @@persist_only.max_user_connections=10;
--#
-- source: t/read_only_persisted_variables.test:32
SET autocommit=0, PERSIST_ONLY auto_increment_offset=10;
--#
-- source: t/read_only_persisted_variables.test:36
SET SESSION autocommit=0, GLOBAL auto_increment_offset=10, PERSIST_ONLY max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:38
SET @@persist_only.autocommit=0, @@session.auto_increment_offset=10, @@global.max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:39
SET @@session.autocommit=0, @@global.auto_increment_offset=10, @@persist_only.max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:44
SET SESSION autocommit=0, GLOBAL auto_increment_offset=10, PERSIST_ONLY max_allowed_packet=8388608, PERSIST max_heap_table_size=999424;
--#
-- source: t/read_only_persisted_variables.test:46
SET @@persist_only.autocommit=0, @@session.auto_increment_offset=10, @@persist.max_execution_time=44000, @@global.max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:47
SET @@persist.concurrent_insert=ALWAYS, @@session.autocommit=0, @@global.auto_increment_offset=10, @@persist_only.max_allowed_packet=8388608;
--#
-- source: t/read_only_persisted_variables.test:60
CALL mtr.add_suppression("You need to use --log-bin to make --log-replica-updates work.");
--#
-- source: t/read_only_persisted_variables.test:63
SELECT @@global.binlog_gtid_simple_recovery;
--#
-- source: t/read_only_persisted_variables.test:81
SELECT @@global.ft_query_expansion_limit;
--#
-- source: t/read_only_persisted_variables.test:82
SELECT @@global.innodb_api_enable_mdl;
--#
-- source: t/read_only_persisted_variables.test:116
SELECT @@global.innodb_read_io_threads;
--#
-- source: t/read_only_persisted_variables.test:117
SELECT @@global.log_replica_updates;
--#
-- source: t/read_only_persisted_variables.test:138
SET @@persist_only.max_connections=99;
--#
-- source: t/read_only_persisted_variables.test:142
SELECT @@global.max_connections, @@global.session_track_system_variables;
--#
-- source: t/read_only_persisted_variables.test:143
SELECT @@global.transaction_isolation;
--#
-- source: t/read_only_persisted_variables.test:146
SET @@persist_only.transaction_isolation= 'READ-COMMITTED';
--#
-- source: t/read_only_persisted_variables.test:182
SET @@persist_only.relay_log_space_limit=4096;
--#
-- source: t/read_only_persisted_variables.test:202
SELECT @@global.relay_log_space_limit, @@global.replica_type_conversions;
--#
-- source: t/read_only_persisted_variables.test:207
CREATE USER wl9787;
--#
-- source: t/read_only_persisted_variables.test:220
GRANT SYSTEM_VARIABLES_ADMIN ON *.* TO wl9787;
--#
-- source: t/read_only_persisted_variables.test:229
GRANT PERSIST_RO_VARIABLES_ADMIN ON *.* TO wl9787;
--#
-- source: t/read_only_persisted_variables.test:236
REVOKE SYSTEM_VARIABLES_ADMIN ON *.* FROM wl9787;
--#
-- source: t/read_only_persisted_variables.test:245
REVOKE PERSIST_RO_VARIABLES_ADMIN  ON *.* FROM wl9787;
--#
-- source: t/read_only_persisted_variables.test:246
GRANT SUPER ON *.* TO wl9787;
--#
-- source: t/read_only_persisted_variables.test:258
SET @@persist_only.replica_type_conversions = ALL_UNSIGNED;
--#
-- source: t/read_only_persisted_variables.test:267
SELECT * FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME = 'replica_type_conversions';
--#
-- source: t/read_only_persisted_variables.test:270
SELECT * FROM performance_schema.persisted_variables
  WHERE VARIABLE_NAME IN ('auto_increment_increment')
  ORDER BY 1;
--#
-- source: t/read_only_persisted_variables.test:286
SET @@persist_only.basedir= "/";
--#
-- source: t/read_only_persisted_variables.test:288
SET @@persist_only.character_sets_dir= "/";
--#
-- source: t/read_only_persisted_variables.test:290
SET @@persist_only.ft_stopword_file= "/";
--#
-- source: t/read_only_persisted_variables.test:292
SET @@persist_only.lc_messages_dir= "/";
--#
-- source: t/read_only_persisted_variables.test:294
SET @@persist_only.log_error= "/";
--#
-- source: t/read_only_persisted_variables.test:296
SET @@persist_only.pid_file= "/";
--#
-- source: t/read_only_persisted_variables.test:298
SET @@persist_only.plugin_dir= "/";
--#
-- source: t/read_only_persisted_variables.test:300
SET @@persist_only.secure_file_priv= "/";
--#
-- source: t/read_only_persisted_variables.test:302
SET @@persist_only.replica_load_tmpdir= "/";
--#
-- source: t/read_only_persisted_variables.test:304
SET @@persist_only.tmpdir= "/";
--#
-- source: t/read_only_persisted_variables.test:306
SET @@persist_only.relay_log= "/";
--#
-- source: t/read_only_persisted_variables.test:308
SET @@persist_only.relay_log_index= "/";
--#
-- source: t/read_only_persisted_variables.test:310
SET @@persist_only.log_bin_basename= "/";
--#
-- source: t/read_only_persisted_variables.test:312
SET @@persist_only.log_bin_index= "/";
--#
-- source: t/read_only_persisted_variables.test:314
SET @@persist_only.bind_address= "";
--#
-- source: t/read_only_persisted_variables.test:316
SET @@persist_only.port= "";
--#
-- source: t/read_only_persisted_variables.test:318
SET @@persist_only.skip_networking= "";
--#
-- source: t/read_only_persisted_variables.test:320
SET @@persist_only.socket= "";
--#
-- source: t/read_only_persisted_variables.test:322
SET @@persist_only.core_file= "";
--#
-- source: t/read_only_persisted_variables.test:324
SET @@persist_only.innodb_read_only= "";
--#
-- source: t/read_only_persisted_variables.test:326
SET @@persist_only.persisted_globals_load= "";
--#
-- source: t/read_only_persisted_variables.test:328
SET @@persist_only.datadir= "";
--#
-- source: t/read_only_persisted_variables.test:331
SET @@persist_only.innodb_data_file_path= "";
--#
-- source: t/read_only_persisted_variables.test:333
SET @@persist_only.innodb_force_load_corrupted= "";
--#
-- source: t/read_only_persisted_variables.test:335
SET @@persist_only.innodb_page_size= "";
--#
-- source: t/read_only_persisted_variables.test:337
SET @@persist_only.version= "";
--#
-- source: t/read_only_persisted_variables.test:339
SET @@persist_only.version_comment= "";
--#
-- source: t/read_only_persisted_variables.test:341
SET @@persist_only.version_compile_machine= "";
--#
-- source: t/read_only_persisted_variables.test:343
SET @@persist_only.version_compile_os= "";
--#
-- source: t/read_only_persisted_variables.test:345
SET @@persist_only.have_compress= "";
--#
-- source: t/read_only_persisted_variables.test:347
SET @@persist_only.have_dynamic_loading= "";
--#
-- source: t/read_only_persisted_variables.test:350
SET @@persist_only.license= "";
--#
-- source: t/read_only_persisted_variables.test:352
SET @@persist_only.protocol_version= "";
--#
-- source: t/read_only_persisted_variables.test:354
SET @@persist_only.lower_case_file_system= "";
--#
-- source: t/read_only_persisted_variables.test:356
SET @@persist_only.innodb_buffer_pool_load_at_startup= "";
--#
-- source: t/read_only_persisted_variables.test:360
DROP USER wl9787;
--#
-- source: t/read_only_persisted_variables.test:367
SELECT VARIABLE_SOURCE, SET_USER, SET_HOST FROM performance_schema.variables_info
  WHERE VARIABLE_NAME = 'max_connections';
--#
-- source: t/read_only_persisted_variables.test:405
select @@global.log_replica_updates, @@global.super_read_only, @@global.end_markers_in_json;
--#
-- source: t/read_only_persisted_variables.test:433
SELECT FORMAT_BYTES(@@global.innodb_buffer_pool_size) AS Size, @@global.innodb_buffer_pool_instances AS Instances;
--#
-- source: t/regexp_bug38311161.test:2
CREATE PROCEDURE return_alpha_from_10k_uuids()
SQL SECURITY INVOKER
BEGIN
  DECLARE STRLEN int;
  DECLARE p1 int default 10;
  DECLARE p2 int default 0;
  DECLARE retval varchar(50) default '';
  DECLARE myuuid char(50) default '';

  label1: WHILE p1 > 0 DO
    SET p1 = p1 - 1;
    select uuid() into myuuid;
    set retval='';
    set p2 = 0;
    label2: WHILE p2 < 36 DO
      set p2 = p2 + 1;
      set retval = concat(retval,if(substring(myuuid, p2, 1) REGEXP '[[:alpha:]]', substring(myuuid, p2, 1), ''));
    END WHILE label2;
    
  END WHILE label1;
END$$
DELIMITER ;$$

call return_alpha_from_10k_uuids();

DROP PROCEDURE return_alpha_from_10k_uuids;
--#
-- source: t/regular_expressions_func.test:2
select regexp_like('abc','abc')  ;
--#
-- source: t/regular_expressions_func.test:3
select regexp_like('xbc','abc')  ;
--#
-- source: t/regular_expressions_func.test:4
select regexp_like('axc','abc')  ;
--#
-- source: t/regular_expressions_func.test:5
select regexp_like('abx','abc')  ;
--#
-- source: t/regular_expressions_func.test:6
select regexp_like('xabcy','abc')  ;
--#
-- source: t/regular_expressions_func.test:7
select regexp_like('ababc','abc')  ;
--#
-- source: t/regular_expressions_func.test:8
select regexp_like('abc','ab*c')  ;
--#
-- source: t/regular_expressions_func.test:9
select regexp_like('abc','ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:10
select regexp_like('abbc','ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:11
select regexp_like('abbbbc','ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:12
select regexp_like('abbbbc','.{1}')  ;
--#
-- source: t/regular_expressions_func.test:13
select regexp_like('abbbbc','.{3,4}')  ;
--#
-- source: t/regular_expressions_func.test:14
select regexp_like('abbbbc','ab{0,}bc')  ;
--#
-- source: t/regular_expressions_func.test:15
select regexp_like('abbc','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:16
select regexp_like('abc','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:17
select regexp_like('abq','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:18
select regexp_like('abq','ab{1,}bc')  ;
--#
-- source: t/regular_expressions_func.test:19
select regexp_like('abbbbc','ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:20
select regexp_like('abbbbc','ab{1,}bc')  ;
--#
-- source: t/regular_expressions_func.test:21
select regexp_like('abbbbc','ab{1,3}bc')  ;
--#
-- source: t/regular_expressions_func.test:22
select regexp_like('abbbbc','ab{3,4}bc')  ;
--#
-- source: t/regular_expressions_func.test:23
select regexp_like('abbbbc','ab{4,5}bc')  ;
--#
-- source: t/regular_expressions_func.test:24
select regexp_like('abbc','ab?bc')  ;
--#
-- source: t/regular_expressions_func.test:25
select regexp_like('abc','ab?bc')  ;
--#
-- source: t/regular_expressions_func.test:26
select regexp_like('abc','ab{0,1}bc')  ;
--#
-- source: t/regular_expressions_func.test:27
select regexp_like('abbbbc','ab?bc')  ;
--#
-- source: t/regular_expressions_func.test:28
select regexp_like('abc','ab?c')  ;
--#
-- source: t/regular_expressions_func.test:29
select regexp_like('abc','ab{0,1}c')  ;
--#
-- source: t/regular_expressions_func.test:30
select regexp_like('abc','^abc$')  ;
--#
-- source: t/regular_expressions_func.test:31
select regexp_like('abcc','^abc$')  ;
--#
-- source: t/regular_expressions_func.test:32
select regexp_like('abcc','^abc')  ;
--#
-- source: t/regular_expressions_func.test:33
select regexp_like('aabc','^abc$')  ;
--#
-- source: t/regular_expressions_func.test:34
select regexp_like('aabc','abc$')  ;
--#
-- source: t/regular_expressions_func.test:35
select regexp_like('aabcd','abc$')  ;
--#
-- source: t/regular_expressions_func.test:36
select regexp_like('abc','^')  ;
--#
-- source: t/regular_expressions_func.test:37
select regexp_like('abc','$')  ;
--#
-- source: t/regular_expressions_func.test:38
select regexp_like('abc','a.c')  ;
--#
-- source: t/regular_expressions_func.test:39
select regexp_like('axc','a.c')  ;
--#
-- source: t/regular_expressions_func.test:40
select regexp_like('axyzc','a.*c')  ;
--#
-- source: t/regular_expressions_func.test:41
select regexp_like('axyzd','a.*c')  ;
--#
-- source: t/regular_expressions_func.test:42
select regexp_like('abc','a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:43
select regexp_like('abd','a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:44
select regexp_like('abd','a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:45
select regexp_like('ace','a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:46
select regexp_like('aac','a[b-d]')  ;
--#
-- source: t/regular_expressions_func.test:47
select regexp_like('a-','a[-b]')  ;
--#
-- source: t/regular_expressions_func.test:48
select regexp_like('a-','a[b-]')  ;
--#
-- source: t/regular_expressions_func.test:50
select regexp_like('-','a[b-a]')  ;
--#
-- source: t/regular_expressions_func.test:52
select regexp_like('-','a[]b')  ;
--#
-- source: t/regular_expressions_func.test:54
select regexp_like('-','a[')  ;
--#
-- source: t/regular_expressions_func.test:55
select regexp_like('a]','a]')  ;
--#
-- source: t/regular_expressions_func.test:56
select regexp_like('a]b','a[]]b')  ;
--#
-- source: t/regular_expressions_func.test:57
select regexp_like('aed','a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:58
select regexp_like('abd','a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:59
select regexp_like('adc','a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:60
select regexp_like('a-c','a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:61
select regexp_like('a]c','a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:62
select regexp_like('adc','a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:63
select regexp_like('a-','\\ba\\b')  ;
--#
-- source: t/regular_expressions_func.test:64
select regexp_like('-a','\\ba\\b')  ;
--#
-- source: t/regular_expressions_func.test:65
select regexp_like('-a-','\\ba\\b')  ;
--#
-- source: t/regular_expressions_func.test:66
select regexp_like('xy','\\by\\b')  ;
--#
-- source: t/regular_expressions_func.test:67
select regexp_like('yz','\\by\\b')  ;
--#
-- source: t/regular_expressions_func.test:68
select regexp_like('xyz','\\by\\b')  ;
--#
-- source: t/regular_expressions_func.test:69
select regexp_like('a-','\\Ba\\B')  ;
--#
-- source: t/regular_expressions_func.test:70
select regexp_like('-a','\\Ba\\B')  ;
--#
-- source: t/regular_expressions_func.test:71
select regexp_like('-a-','\\Ba\\B')  ;
--#
-- source: t/regular_expressions_func.test:72
select regexp_like('xy','\\By\\b')  ;
--#
-- source: t/regular_expressions_func.test:73
select regexp_like('yz','\\by\\B')  ;
--#
-- source: t/regular_expressions_func.test:74
select regexp_like('xyz','\\By\\B')  ;
--#
-- source: t/regular_expressions_func.test:75
select regexp_like('a','\\w')  ;
--#
-- source: t/regular_expressions_func.test:76
select regexp_like('-','\\w')  ;
--#
-- source: t/regular_expressions_func.test:77
select regexp_like('a','\\W')  ;
--#
-- source: t/regular_expressions_func.test:78
select regexp_like('-','\\W')  ;
--#
-- source: t/regular_expressions_func.test:79
select regexp_like('a b','a\\sb')  ;
--#
-- source: t/regular_expressions_func.test:80
select regexp_like('a-b','a\\sb')  ;
--#
-- source: t/regular_expressions_func.test:81
select regexp_like('a b','a\\Sb')  ;
--#
-- source: t/regular_expressions_func.test:82
select regexp_like('a-b','a\\Sb')  ;
--#
-- source: t/regular_expressions_func.test:83
select regexp_like('1','\\d')  ;
--#
-- source: t/regular_expressions_func.test:84
select regexp_like('-','\\d')  ;
--#
-- source: t/regular_expressions_func.test:85
select regexp_like('1','\\D')  ;
--#
-- source: t/regular_expressions_func.test:86
select regexp_like('-','\\D')  ;
--#
-- source: t/regular_expressions_func.test:87
select regexp_like('a','[\\w]')  ;
--#
-- source: t/regular_expressions_func.test:88
select regexp_like('-','[\\w]')  ;
--#
-- source: t/regular_expressions_func.test:89
select regexp_like('a','[\\W]')  ;
--#
-- source: t/regular_expressions_func.test:90
select regexp_like('-','[\\W]')  ;
--#
-- source: t/regular_expressions_func.test:91
select regexp_like('a b','a[\\s]b')  ;
--#
-- source: t/regular_expressions_func.test:92
select regexp_like('a-b','a[\\s]b')  ;
--#
-- source: t/regular_expressions_func.test:93
select regexp_like('a b','a[\\S]b')  ;
--#
-- source: t/regular_expressions_func.test:94
select regexp_like('a-b','a[\\S]b')  ;
--#
-- source: t/regular_expressions_func.test:95
select regexp_like('1','[\\d]')  ;
--#
-- source: t/regular_expressions_func.test:96
select regexp_like('-','[\\d]')  ;
--#
-- source: t/regular_expressions_func.test:97
select regexp_like('1','[\\D]')  ;
--#
-- source: t/regular_expressions_func.test:98
select regexp_like('-','[\\D]')  ;
--#
-- source: t/regular_expressions_func.test:99
select regexp_like('abc','ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:100
select regexp_like('abcd','ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:101
select regexp_like('def','()ef')  ;
--#
-- source: t/regular_expressions_func.test:103
select regexp_like('-','*a')  ;
--#
-- source: t/regular_expressions_func.test:105
select regexp_like('-','(*)b')  ;
--#
-- source: t/regular_expressions_func.test:106
select regexp_like('b','$b')  ;
--#
-- source: t/regular_expressions_func.test:108
select regexp_like('-','a\\')  ;
--#
-- source: t/regular_expressions_func.test:109
select regexp_like('a(b','a\\(b')  ;
--#
-- source: t/regular_expressions_func.test:110
select regexp_like('ab','a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:111
select regexp_like('a((b','a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:112
select regexp_like('a\\b','a\\\\b')  ;
--#
-- source: t/regular_expressions_func.test:114
select regexp_like('-','abc)')  ;
--#
-- source: t/regular_expressions_func.test:116
select regexp_like('-','(abc')  ;
--#
-- source: t/regular_expressions_func.test:117
select regexp_like('abc','((a))')  ;
--#
-- source: t/regular_expressions_func.test:118
select regexp_like('abc','(a)b(c)')  ;
--#
-- source: t/regular_expressions_func.test:119
select regexp_like('aabbabc','a+b+c')  ;
--#
-- source: t/regular_expressions_func.test:120
select regexp_like('aabbabc','a{1,}b{1,}c')  ;
--#
-- source: t/regular_expressions_func.test:122
select regexp_like('-','a**')  ;
--#
-- source: t/regular_expressions_func.test:123
select regexp_like('abcabc','a.+?c')  ;
--#
-- source: t/regular_expressions_func.test:124
select regexp_like('ab','(a+|b)*')  ;
--#
-- source: t/regular_expressions_func.test:125
select regexp_like('ab','(a+|b){0,}')  ;
--#
-- source: t/regular_expressions_func.test:126
select regexp_like('ab','(a+|b)+')  ;
--#
-- source: t/regular_expressions_func.test:127
select regexp_like('ab','(a+|b){1,}')  ;
--#
-- source: t/regular_expressions_func.test:128
select regexp_like('ab','(a+|b)?')  ;
--#
-- source: t/regular_expressions_func.test:129
select regexp_like('ab','(a+|b){0,1}')  ;
--#
-- source: t/regular_expressions_func.test:131
select regexp_like('-',')(')  ;
--#
-- source: t/regular_expressions_func.test:132
select regexp_like('cde','[^ab]*')  ;
--#
-- source: t/regular_expressions_func.test:133
select regexp_like('','abc')  ;
--#
-- source: t/regular_expressions_func.test:134
select regexp_like('','a*')  ;
--#
-- source: t/regular_expressions_func.test:135
select regexp_like('abbbcd','([abc])*d')  ;
--#
-- source: t/regular_expressions_func.test:136
select regexp_like('abcd','([abc])*bcd')  ;
--#
-- source: t/regular_expressions_func.test:137
select regexp_like('e','a|b|c|d|e')  ;
--#
-- source: t/regular_expressions_func.test:138
select regexp_like('ef','(a|b|c|d|e)f')  ;
--#
-- source: t/regular_expressions_func.test:139
select regexp_like('abcdefg','abcd*efg')  ;
--#
-- source: t/regular_expressions_func.test:140
select regexp_like('xabyabbbz','ab*')  ;
--#
-- source: t/regular_expressions_func.test:141
select regexp_like('xayabbbz','ab*')  ;
--#
-- source: t/regular_expressions_func.test:142
select regexp_like('abcde','(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:143
select regexp_like('hij','[abhgefdc]ij')  ;
--#
-- source: t/regular_expressions_func.test:144
select regexp_like('abcde','^(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:145
select regexp_like('abcdef','(abc|)ef')  ;
--#
-- source: t/regular_expressions_func.test:146
select regexp_like('abcd','(a|b)c*d')  ;
--#
-- source: t/regular_expressions_func.test:147
select regexp_like('abc','(ab|ab*)bc')  ;
--#
-- source: t/regular_expressions_func.test:148
select regexp_like('abc','a([bc]*)c*')  ;
--#
-- source: t/regular_expressions_func.test:149
select regexp_like('abcd','a([bc]*)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:150
select regexp_like('abcd','a([bc]+)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:151
select regexp_like('abcd','a([bc]*)(c+d)')  ;
--#
-- source: t/regular_expressions_func.test:152
select regexp_like('adcdcde','a[bcd]*dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:153
select regexp_like('adcdcde','a[bcd]+dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:154
select regexp_like('abc','(ab|a)b*c')  ;
--#
-- source: t/regular_expressions_func.test:155
select regexp_like('abcd','((a)(b)c)(d)')  ;
--#
-- source: t/regular_expressions_func.test:156
select regexp_like('alpha','[a-zA-Z_][a-zA-Z0-9_]*')  ;
--#
-- source: t/regular_expressions_func.test:157
select regexp_like('abh','^a(bc+|b[eh])g|.h$')  ;
--#
-- source: t/regular_expressions_func.test:158
select regexp_like('effgz','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:159
select regexp_like('ij','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:160
select regexp_like('effg','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:161
select regexp_like('bcdd','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:162
select regexp_like('reffgz','(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:163
select regexp_like('a','((((((((((a))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:164
select regexp_like('aa','((((((((((a))))))))))\\10')  ;
--#
-- source: t/regular_expressions_func.test:165
select regexp_like('a','(((((((((a)))))))))')  ;
--#
-- source: t/regular_expressions_func.test:166
select regexp_like('uh-uh','multiple words of text')  ;
--#
-- source: t/regular_expressions_func.test:167
select regexp_like('multiple words, yeah','multiple words')  ;
--#
-- source: t/regular_expressions_func.test:168
select regexp_like('abcde','(.*)c(.*)')  ;
--#
-- source: t/regular_expressions_func.test:169
select regexp_like('(a, b)','\\((.*), (.*)\\)')  ;
--#
-- source: t/regular_expressions_func.test:170
select regexp_like('ab','[k]')  ;
--#
-- source: t/regular_expressions_func.test:171
select regexp_like('abcd','abcd')  ;
--#
-- source: t/regular_expressions_func.test:172
select regexp_like('abcd','a(bc)d')  ;
--#
-- source: t/regular_expressions_func.test:173
select regexp_like('ac','a[-]?c')  ;
--#
-- source: t/regular_expressions_func.test:174
select regexp_like('abcabc','(abc)\\1')  ;
--#
-- source: t/regular_expressions_func.test:175
select regexp_like('abcabc','([a-c]*)\\1')  ;
--#
-- source: t/regular_expressions_func.test:177
select regexp_like('-','\\1')  ;
--#
-- source: t/regular_expressions_func.test:179
select regexp_like('-','\\2')  ;
--#
-- source: t/regular_expressions_func.test:180
select regexp_like('a','(a)|\\1')  ;
--#
-- source: t/regular_expressions_func.test:181
select regexp_like('x','(a)|\\1')  ;
--#
-- source: t/regular_expressions_func.test:183
select regexp_like('-','(a)|\\2')  ;
--#
-- source: t/regular_expressions_func.test:184
select regexp_like('ababbbcbc','(([a-c])b*?\\2)*')  ;
--#
-- source: t/regular_expressions_func.test:185
select regexp_like('ababbbcbc','(([a-c])b*?\\2){3}')  ;
--#
-- source: t/regular_expressions_func.test:186
select regexp_like('aaxabxbaxbbx','((\\3|b)\\2(a)x)+')  ;
--#
-- source: t/regular_expressions_func.test:187
select regexp_like('aaaxabaxbaaxbbax','((\\3|b)\\2(a)x)+')  ;
--#
-- source: t/regular_expressions_func.test:188
select regexp_like('bbaababbabaaaaabbaaaabba','((\\3|b)\\2(a)){2,}')  ;
--#
-- source: t/regular_expressions_func.test:189
select regexp_like('b','(a)|(b)')  ;
--#
-- source: t/regular_expressions_func.test:190
select regexp_like('ABC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:191
select regexp_like('XBC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:192
select regexp_like('AXC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:193
select regexp_like('ABX','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:194
select regexp_like('XABCY','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:195
select regexp_like('ABABC','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:196
select regexp_like('ABC','(?i)ab*c')  ;
--#
-- source: t/regular_expressions_func.test:197
select regexp_like('ABC','(?i)ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:198
select regexp_like('ABBC','(?i)ab*bc')  ;
--#
-- source: t/regular_expressions_func.test:199
select regexp_like('ABBBBC','(?i)ab*?bc')  ;
--#
-- source: t/regular_expressions_func.test:200
select regexp_like('ABBBBC','(?i)ab{0,}?bc')  ;
--#
-- source: t/regular_expressions_func.test:201
select regexp_like('ABBC','(?i)ab+?bc')  ;
--#
-- source: t/regular_expressions_func.test:202
select regexp_like('ABC','(?i)ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:203
select regexp_like('ABQ','(?i)ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:204
select regexp_like('ABQ','(?i)ab{1,}bc')  ;
--#
-- source: t/regular_expressions_func.test:205
select regexp_like('ABBBBC','(?i)ab+bc')  ;
--#
-- source: t/regular_expressions_func.test:206
select regexp_like('ABBBBC','(?i)ab{1,}?bc')  ;
--#
-- source: t/regular_expressions_func.test:207
select regexp_like('ABBBBC','(?i)ab{1,3}?bc')  ;
--#
-- source: t/regular_expressions_func.test:208
select regexp_like('ABBBBC','(?i)ab{3,4}?bc')  ;
--#
-- source: t/regular_expressions_func.test:209
select regexp_like('ABBBBC','(?i)ab{4,5}?bc')  ;
--#
-- source: t/regular_expressions_func.test:210
select regexp_like('ABBC','(?i)ab??bc')  ;
--#
-- source: t/regular_expressions_func.test:211
select regexp_like('ABC','(?i)ab??bc')  ;
--#
-- source: t/regular_expressions_func.test:212
select regexp_like('ABC','(?i)ab{0,1}?bc')  ;
--#
-- source: t/regular_expressions_func.test:213
select regexp_like('ABBBBC','(?i)ab??bc')  ;
--#
-- source: t/regular_expressions_func.test:214
select regexp_like('ABC','(?i)ab??c')  ;
--#
-- source: t/regular_expressions_func.test:215
select regexp_like('ABC','(?i)ab{0,1}?c')  ;
--#
-- source: t/regular_expressions_func.test:216
select regexp_like('ABC','(?i)^abc$')  ;
--#
-- source: t/regular_expressions_func.test:217
select regexp_like('ABCC','(?i)^abc$')  ;
--#
-- source: t/regular_expressions_func.test:218
select regexp_like('ABCC','(?i)^abc')  ;
--#
-- source: t/regular_expressions_func.test:219
select regexp_like('AABC','(?i)^abc$')  ;
--#
-- source: t/regular_expressions_func.test:220
select regexp_like('AABC','(?i)abc$')  ;
--#
-- source: t/regular_expressions_func.test:221
select regexp_like('ABC','(?i)^')  ;
--#
-- source: t/regular_expressions_func.test:222
select regexp_like('ABC','(?i)$')  ;
--#
-- source: t/regular_expressions_func.test:223
select regexp_like('ABC','(?i)a.c')  ;
--#
-- source: t/regular_expressions_func.test:224
select regexp_like('AXC','(?i)a.c')  ;
--#
-- source: t/regular_expressions_func.test:225
select regexp_like('AXYZC','(?i)a.*?c')  ;
--#
-- source: t/regular_expressions_func.test:226
select regexp_like('AXYZD','(?i)a.*c')  ;
--#
-- source: t/regular_expressions_func.test:227
select regexp_like('ABC','(?i)a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:228
select regexp_like('ABD','(?i)a[bc]d')  ;
--#
-- source: t/regular_expressions_func.test:229
select regexp_like('ABD','(?i)a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:230
select regexp_like('ACE','(?i)a[b-d]e')  ;
--#
-- source: t/regular_expressions_func.test:231
select regexp_like('AAC','(?i)a[b-d]')  ;
--#
-- source: t/regular_expressions_func.test:232
select regexp_like('A-','(?i)a[-b]')  ;
--#
-- source: t/regular_expressions_func.test:233
select regexp_like('A-','(?i)a[b-]')  ;
--#
-- source: t/regular_expressions_func.test:235
select regexp_like('-','(?i)a[b-a]')  ;
--#
-- source: t/regular_expressions_func.test:237
select regexp_like('-','(?i)a[]b')  ;
--#
-- source: t/regular_expressions_func.test:239
select regexp_like('-','(?i)a[')  ;
--#
-- source: t/regular_expressions_func.test:240
select regexp_like('A]','(?i)a]')  ;
--#
-- source: t/regular_expressions_func.test:241
select regexp_like('A]B','(?i)a[]]b')  ;
--#
-- source: t/regular_expressions_func.test:242
select regexp_like('AED','(?i)a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:243
select regexp_like('ABD','(?i)a[^bc]d')  ;
--#
-- source: t/regular_expressions_func.test:244
select regexp_like('ADC','(?i)a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:245
select regexp_like('A-C','(?i)a[^-b]c')  ;
--#
-- source: t/regular_expressions_func.test:246
select regexp_like('A]C','(?i)a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:247
select regexp_like('ADC','(?i)a[^]b]c')  ;
--#
-- source: t/regular_expressions_func.test:248
select regexp_like('ABC','(?i)ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:249
select regexp_like('ABCD','(?i)ab|cd')  ;
--#
-- source: t/regular_expressions_func.test:250
select regexp_like('DEF','(?i)()ef')  ;
--#
-- source: t/regular_expressions_func.test:252
select regexp_like('-','(?i)*a')  ;
--#
-- source: t/regular_expressions_func.test:254
select regexp_like('-','(?i)(*)b')  ;
--#
-- source: t/regular_expressions_func.test:255
select regexp_like('B','(?i)$b')  ;
--#
-- source: t/regular_expressions_func.test:257
select regexp_like('-','(?i)a\\')  ;
--#
-- source: t/regular_expressions_func.test:258
select regexp_like('A(B','(?i)a\\(b')  ;
--#
-- source: t/regular_expressions_func.test:259
select regexp_like('AB','(?i)a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:260
select regexp_like('A((B','(?i)a\\(*b')  ;
--#
-- source: t/regular_expressions_func.test:261
select regexp_like('A\\B','(?i)a\\\\b')  ;
--#
-- source: t/regular_expressions_func.test:263
select regexp_like('-','(?i)abc)')  ;
--#
-- source: t/regular_expressions_func.test:265
select regexp_like('-','(?i)(abc')  ;
--#
-- source: t/regular_expressions_func.test:266
select regexp_like('ABC','(?i)((a))')  ;
--#
-- source: t/regular_expressions_func.test:267
select regexp_like('ABC','(?i)(a)b(c)')  ;
--#
-- source: t/regular_expressions_func.test:268
select regexp_like('AABBABC','(?i)a+b+c')  ;
--#
-- source: t/regular_expressions_func.test:269
select regexp_like('AABBABC','(?i)a{1,}b{1,}c')  ;
--#
-- source: t/regular_expressions_func.test:271
select regexp_like('-','(?i)a**')  ;
--#
-- source: t/regular_expressions_func.test:272
select regexp_like('ABCABC','(?i)a.+?c')  ;
--#
-- source: t/regular_expressions_func.test:273
select regexp_like('ABCABC','(?i)a.*?c')  ;
--#
-- source: t/regular_expressions_func.test:274
select regexp_like('ABCABC','(?i)a.{0,5}?c')  ;
--#
-- source: t/regular_expressions_func.test:275
select regexp_like('AB','(?i)(a+|b)*')  ;
--#
-- source: t/regular_expressions_func.test:276
select regexp_like('AB','(?i)(a+|b){0,}')  ;
--#
-- source: t/regular_expressions_func.test:277
select regexp_like('AB','(?i)(a+|b)+')  ;
--#
-- source: t/regular_expressions_func.test:278
select regexp_like('AB','(?i)(a+|b){1,}')  ;
--#
-- source: t/regular_expressions_func.test:279
select regexp_like('AB','(?i)(a+|b)?')  ;
--#
-- source: t/regular_expressions_func.test:280
select regexp_like('AB','(?i)(a+|b){0,1}')  ;
--#
-- source: t/regular_expressions_func.test:281
select regexp_like('AB','(?i)(a+|b){0,1}?')  ;
--#
-- source: t/regular_expressions_func.test:283
select regexp_like('-','(?i))(')  ;
--#
-- source: t/regular_expressions_func.test:284
select regexp_like('CDE','(?i)[^ab]*')  ;
--#
-- source: t/regular_expressions_func.test:285
select regexp_like('','(?i)abc')  ;
--#
-- source: t/regular_expressions_func.test:286
select regexp_like('','(?i)a*')  ;
--#
-- source: t/regular_expressions_func.test:287
select regexp_like('ABBBCD','(?i)([abc])*d')  ;
--#
-- source: t/regular_expressions_func.test:288
select regexp_like('ABCD','(?i)([abc])*bcd')  ;
--#
-- source: t/regular_expressions_func.test:289
select regexp_like('E','(?i)a|b|c|d|e')  ;
--#
-- source: t/regular_expressions_func.test:290
select regexp_like('EF','(?i)(a|b|c|d|e)f')  ;
--#
-- source: t/regular_expressions_func.test:291
select regexp_like('ABCDEFG','(?i)abcd*efg')  ;
--#
-- source: t/regular_expressions_func.test:292
select regexp_like('XABYABBBZ','(?i)ab*')  ;
--#
-- source: t/regular_expressions_func.test:293
select regexp_like('XAYABBBZ','(?i)ab*')  ;
--#
-- source: t/regular_expressions_func.test:294
select regexp_like('ABCDE','(?i)(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:295
select regexp_like('HIJ','(?i)[abhgefdc]ij')  ;
--#
-- source: t/regular_expressions_func.test:296
select regexp_like('ABCDE','(?i)^(ab|cd)e')  ;
--#
-- source: t/regular_expressions_func.test:297
select regexp_like('ABCDEF','(?i)(abc|)ef')  ;
--#
-- source: t/regular_expressions_func.test:298
select regexp_like('ABCD','(?i)(a|b)c*d')  ;
--#
-- source: t/regular_expressions_func.test:299
select regexp_like('ABC','(?i)(ab|ab*)bc')  ;
--#
-- source: t/regular_expressions_func.test:300
select regexp_like('ABC','(?i)a([bc]*)c*')  ;
--#
-- source: t/regular_expressions_func.test:301
select regexp_like('ABCD','(?i)a([bc]*)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:302
select regexp_like('ABCD','(?i)a([bc]+)(c*d)')  ;
--#
-- source: t/regular_expressions_func.test:303
select regexp_like('ABCD','(?i)a([bc]*)(c+d)')  ;
--#
-- source: t/regular_expressions_func.test:304
select regexp_like('ADCDCDE','(?i)a[bcd]*dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:305
select regexp_like('ADCDCDE','(?i)a[bcd]+dcdcde')  ;
--#
-- source: t/regular_expressions_func.test:306
select regexp_like('ABC','(?i)(ab|a)b*c')  ;
--#
-- source: t/regular_expressions_func.test:307
select regexp_like('ABCD','(?i)((a)(b)c)(d)')  ;
--#
-- source: t/regular_expressions_func.test:308
select regexp_like('ALPHA','(?i)[a-zA-Z_][a-zA-Z0-9_]*')  ;
--#
-- source: t/regular_expressions_func.test:309
select regexp_like('ABH','(?i)^a(bc+|b[eh])g|.h$')  ;
--#
-- source: t/regular_expressions_func.test:310
select regexp_like('EFFGZ','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:311
select regexp_like('IJ','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:312
select regexp_like('EFFG','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:313
select regexp_like('BCDD','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:314
select regexp_like('REFFGZ','(?i)(bc+d$|ef*g.|h?i(j|k))')  ;
--#
-- source: t/regular_expressions_func.test:315
select regexp_like('A','(?i)((((((((((a))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:316
select regexp_like('AA','(?i)((((((((((a))))))))))\\10')  ;
--#
-- source: t/regular_expressions_func.test:317
select regexp_like('A','(?i)(((((((((a)))))))))')  ;
--#
-- source: t/regular_expressions_func.test:318
select regexp_like('A','(?i)(?:(?:(?:(?:(?:(?:(?:(?:(?:(a))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:319
select regexp_like('C','(?i)(?:(?:(?:(?:(?:(?:(?:(?:(?:(a|b|c))))))))))')  ;
--#
-- source: t/regular_expressions_func.test:320
select regexp_like('UH-UH','(?i)multiple words of text')  ;
--#
-- source: t/regular_expressions_func.test:321
select regexp_like('MULTIPLE WORDS, YEAH','(?i)multiple words')  ;
--#
-- source: t/regular_expressions_func.test:322
select regexp_like('ABCDE','(?i)(.*)c(.*)')  ;
--#
-- source: t/regular_expressions_func.test:323
select regexp_like('(A, B)','(?i)\\((.*), (.*)\\)')  ;
--#
-- source: t/regular_expressions_func.test:324
select regexp_like('AB','(?i)[k]')  ;
--#
-- source: t/regular_expressions_func.test:325
select regexp_like('ABCD','(?i)abcd')  ;
--#
-- source: t/regular_expressions_func.test:326
select regexp_like('ABCD','(?i)a(bc)d')  ;
--#
-- source: t/regular_expressions_func.test:327
select regexp_like('AC','(?i)a[-]?c')  ;
--#
-- source: t/regular_expressions_func.test:328
select regexp_like('ABCABC','(?i)(abc)\\1')  ;
--#
-- source: t/regular_expressions_func.test:329
select regexp_like('ABCABC','(?i)([a-c]*)\\1')  ;
--#
-- source: t/regular_expressions_func.test:330
select regexp_like('abad','a(?!b).')  ;
--#
-- source: t/regular_expressions_func.test:331
select regexp_like('abad','a(?=d).')  ;
--#
-- source: t/regular_expressions_func.test:332
select regexp_like('abad','a(?=c|d).')  ;
--#
-- source: t/regular_expressions_func.test:333
select regexp_like('ace','a(?:b|c|d)(.)')  ;
--#
-- source: t/regular_expressions_func.test:334
select regexp_like('ace','a(?:b|c|d)*(.)')  ;
--#
-- source: t/regular_expressions_func.test:335
select regexp_like('ace','a(?:b|c|d)+?(.)')  ;
--#
-- source: t/regular_expressions_func.test:336
select regexp_like('acdbcdbe','a(?:b|c|d)+?(.)')  ;
--#
-- source: t/regular_expressions_func.test:337
select regexp_like('acdbcdbe','a(?:b|c|d)+(.)')  ;
--#
-- source: t/regular_expressions_func.test:338
select regexp_like('acdbcdbe','a(?:b|c|d){2}(.)')  ;
--#
-- source: t/regular_expressions_func.test:339
select regexp_like('acdbcdbe','a(?:b|c|d){4,5}(.)')  ;
--#
-- source: t/regular_expressions_func.test:340
select regexp_like('acdbcdbe','a(?:b|c|d){4,5}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:341
select regexp_like('foobar','((foo)|(bar))*')  ;
--#
-- source: t/regular_expressions_func.test:343
select regexp_like('-',':(?:')  ;
--#
-- source: t/regular_expressions_func.test:344
select regexp_like('acdbcdbe','a(?:b|c|d){6,7}(.)')  ;
--#
-- source: t/regular_expressions_func.test:345
select regexp_like('acdbcdbe','a(?:b|c|d){6,7}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:346
select regexp_like('acdbcdbe','a(?:b|c|d){5,6}(.)')  ;
--#
-- source: t/regular_expressions_func.test:347
select regexp_like('acdbcdbe','a(?:b|c|d){5,6}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:348
select regexp_like('acdbcdbe','a(?:b|c|d){5,7}(.)')  ;
--#
-- source: t/regular_expressions_func.test:349
select regexp_like('acdbcdbe','a(?:b|c|d){5,7}?(.)')  ;
--#
-- source: t/regular_expressions_func.test:350
select regexp_like('ace','a(?:b|(c|e){1,2}?|d)+?(.)')  ;
--#
-- source: t/regular_expressions_func.test:351
select regexp_like('AB','^(.+)?B')  ;
--#
-- source: t/regular_expressions_func.test:352
select regexp_like('.','^([^a-z])|(\\^)$')  ;
--#
-- source: t/regular_expressions_func.test:353
select regexp_like('<&OUT','^[<>]&')  ;
--#
-- source: t/regular_expressions_func.test:354
select regexp_like('aaaaaaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:355
select regexp_like('aaaaaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:356
select regexp_like('aaaaaaaaaaa','^(a\\1?){4}$')  ;
--#
-- source: t/regular_expressions_func.test:359
select regexp_like('aaaaaaaaaa','^(a(?(1)\\1)){4}$')  ;
--#
-- source: t/regular_expressions_func.test:362
select regexp_like('aaaaaaaaa','^(a(?(1)\\1)){4}$')  ;
--#
-- source: t/regular_expressions_func.test:365
select regexp_like('aaaaaaaaaaa','^(a(?(1)\\1)){4}$')  ;
--#
-- source: t/regular_expressions_func.test:366
select regexp_like('aaaaaaaaa','((a{4})+)')  ;
--#
-- source: t/regular_expressions_func.test:367
select regexp_like('aaaaaaaaaa','(((aa){2})+)')  ;
--#
-- source: t/regular_expressions_func.test:368
select regexp_like('aaaaaaaaaa','(((a{2}){2})+)')  ;
--#
-- source: t/regular_expressions_func.test:369
select regexp_like('foobar','(?:(f)(o)(o)|(b)(a)(r))*')  ;
--#
-- source: t/regular_expressions_func.test:370
select regexp_like('ab','(?<=a)b')  ;
--#
-- source: t/regular_expressions_func.test:371
select regexp_like('cb','(?<=a)b')  ;
--#
-- source: t/regular_expressions_func.test:372
select regexp_like('b','(?<=a)b')  ;
--#
-- source: t/regular_expressions_func.test:373
select regexp_like('ab','(?<!c)b')  ;
--#
-- source: t/regular_expressions_func.test:374
select regexp_like('cb','(?<!c)b')  ;
--#
-- source: t/regular_expressions_func.test:375
select regexp_like('b','(?<!c)b')  ;
--#
-- source: t/regular_expressions_func.test:377
select regexp_like('-','(?<%)b')  ;
--#
-- source: t/regular_expressions_func.test:378
select regexp_like('aba','(?:..)*a')  ;
--#
-- source: t/regular_expressions_func.test:379
select regexp_like('aba','(?:..)*?a')  ;
--#
-- source: t/regular_expressions_func.test:380
select regexp_like('abc','^(?:b|a(?=(.)))*\\1')  ;
--#
-- source: t/regular_expressions_func.test:381
select regexp_like('abc','^(){3,5}')  ;
--#
-- source: t/regular_expressions_func.test:382
select regexp_like('aax','^(a+)*ax')  ;
--#
-- source: t/regular_expressions_func.test:383
select regexp_like('aax','^((a|b)+)*ax')  ;
--#
-- source: t/regular_expressions_func.test:384
select regexp_like('aax','^((a|bc)+)*ax')  ;
--#
-- source: t/regular_expressions_func.test:385
select regexp_like('cab','(a|x)*ab')  ;
--#
-- source: t/regular_expressions_func.test:386
select regexp_like('cab','(a)*ab')  ;
--#
-- source: t/regular_expressions_func.test:387
select regexp_like('ab','(?:(?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:388
select regexp_like('ab','((?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:389
select regexp_like('Ab','(?:(?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:390
select regexp_like('Ab','((?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:391
select regexp_like('aB','(?:(?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:392
select regexp_like('aB','((?i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:393
select regexp_like('ab','(?i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:394
select regexp_like('ab','((?i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:395
select regexp_like('Ab','(?i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:396
select regexp_like('Ab','((?i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:397
select regexp_like('aB','(?i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:398
select regexp_like('aB','((?i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:399
select regexp_like('ab','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:400
select regexp_like('ab','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:401
select regexp_like('aB','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:402
select regexp_like('aB','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:403
select regexp_like('Ab','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:404
select regexp_like('Ab','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:405
select regexp_like('AB','(?i)(?:(?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:406
select regexp_like('AB','(?i)((?-i)a)b')  ;
--#
-- source: t/regular_expressions_func.test:407
select regexp_like('ab','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:408
select regexp_like('ab','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:409
select regexp_like('aB','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:410
select regexp_like('aB','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:411
select regexp_like('Ab','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:412
select regexp_like('Ab','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:413
select regexp_like('AB','(?i)(?-i:a)b')  ;
--#
-- source: t/regular_expressions_func.test:414
select regexp_like('AB','(?i)((?-i:a))b')  ;
--#
-- source: t/regular_expressions_func.test:415
select regexp_like('a\nB','(?i)((?-i:a.))b')  ;
--#
-- source: t/regular_expressions_func.test:416
select regexp_like('a\nB','(?i)((?s-i:a.))b')  ;
--#
-- source: t/regular_expressions_func.test:417
select regexp_like('B\nB','(?i)((?s-i:a.))b')  ;
--#
-- source: t/regular_expressions_func.test:418
select regexp_like('cabbbb','(?:c|d)(?:)(?:a(?:)(?:b)(?:b(?:))(?:b(?:)(?:b)))')  ;
--#
-- source: t/regular_expressions_func.test:419
select regexp_like('caaaaaaaabbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb','(?:c|d)(?:)(?:aaaaaaaa(?:)(?:bbbbbbbb)(?:bbbbbbbb(?:))(?:bbbbbbbb(?:)(?:bbbbbbbb)))')  ;
--#
-- source: t/regular_expressions_func.test:420
select regexp_like('Ab4ab','(?i)(ab)\\d\\1')  ;
--#
-- source: t/regular_expressions_func.test:421
select regexp_like('ab4Ab','(?i)(ab)\\d\\1')  ;
--#
-- source: t/regular_expressions_func.test:422
select regexp_like('foobar1234baz','foo\\w*\\d{4}baz')  ;
--#
-- source: t/regular_expressions_func.test:425
select regexp_like('cabd','a(?{})b')  ;
--#
-- source: t/regular_expressions_func.test:427
select regexp_like('-','a(?{)b')  ;
--#
-- source: t/regular_expressions_func.test:429
select regexp_like('-','a(?{{})b')  ;
--#
-- source: t/regular_expressions_func.test:431
select regexp_like('-','a(?{}})b')  ;
--#
-- source: t/regular_expressions_func.test:433
select regexp_like('-','a(?{"{"})b')  ;
--#
-- source: t/regular_expressions_func.test:436
select regexp_like('cabd','a(?{"\\{"})b')  ;
--#
-- source: t/regular_expressions_func.test:438
select regexp_like('-','a(?{"{"}})b')  ;
--#
-- source: t/regular_expressions_func.test:441
select regexp_like('caxbd','a(?{$bl="\\{"}).b')  ;
--#
-- source: t/regular_expressions_func.test:442
select regexp_like('x~~','x(~~)*(?:(?:F)?)?')  ;
--#
-- source: t/regular_expressions_func.test:443
select regexp_like('aaac','^a(?#xxx){3}c')  ;
--#
-- source: t/regular_expressions_func.test:444
select regexp_like('aaac','(?x)^a (?#xxx) (?#yyy) {3}c')  ;
--#
-- source: t/regular_expressions_func.test:445
select regexp_like('dbcb','(?<![cd])b')  ;
--#
-- source: t/regular_expressions_func.test:446
select regexp_like('dbaacb','(?<![cd])[ab]')  ;
--#
-- source: t/regular_expressions_func.test:447
select regexp_like('dbcb','(?<!(c|d))b')  ;
--#
-- source: t/regular_expressions_func.test:448
select regexp_like('dbaacb','(?<!(c|d))[ab]')  ;
--#
-- source: t/regular_expressions_func.test:449
select regexp_like('cdaccb','(?<!cd)[ab]')  ;
--#
-- source: t/regular_expressions_func.test:450
select regexp_like('a--','^(?:a?b?)*$')  ;
--#
-- source: t/regular_expressions_func.test:451
select regexp_like('a\nb\nc\n','((?s)^a(.))((?m)^b$)')  ;
--#
-- source: t/regular_expressions_func.test:452
select regexp_like('a\nb\nc\n','((?m)^b$)')  ;
--#
-- source: t/regular_expressions_func.test:453
select regexp_like('a\nb\n','(?m)^b')  ;
--#
-- source: t/regular_expressions_func.test:454
select regexp_like('a\nb\n','(?m)^(b)')  ;
--#
-- source: t/regular_expressions_func.test:455
select regexp_like('a\nb\n','((?m)^b)')  ;
--#
-- source: t/regular_expressions_func.test:456
select regexp_like('a\nb\n','\n((?m)^b)')  ;
--#
-- source: t/regular_expressions_func.test:457
select regexp_like('a\nb\nc\n','((?s).)c(?!.)')  ;
--#
-- source: t/regular_expressions_func.test:458
select regexp_like('a\nb\nc\n','((?s)b.)c(?!.)')  ;
--#
-- source: t/regular_expressions_func.test:459
select regexp_like('a\nb\nc\n','^b')  ;
--#
-- source: t/regular_expressions_func.test:460
select regexp_like('a\nb\nc\n','()^b')  ;
--#
-- source: t/regular_expressions_func.test:461
select regexp_like('a\nb\nc\n','((?m)^b)')  ;
--#
-- source: t/regular_expressions_func.test:464
select regexp_like('a','(?(1)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:467
select regexp_like('a','(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:470
select regexp_like('a','(x)?(?(1)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:473
select regexp_like('a','(x)?(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:476
select regexp_like('a','()?(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:479
select regexp_like('a','()(?(1)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:482
select regexp_like('a','()?(?(1)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:485
select regexp_like('(blah)','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:488
select regexp_like('blah','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:491
select regexp_like('blah)','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:494
select regexp_like('(blah','^(\\()?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:497
select regexp_like('(blah)','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:500
select regexp_like('blah','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:503
select regexp_like('blah)','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:506
select regexp_like('(blah','^(\\(+)?blah(?(1)(\\)))$')  ;
--#
-- source: t/regular_expressions_func.test:508
select regexp_like('a','(?(1?)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:510
select regexp_like('a','(?(1)a|b|c)')  ;
--#
-- source: t/regular_expressions_func.test:513
select regexp_like('a','(?(?{0})a|b)')  ;
--#
-- source: t/regular_expressions_func.test:516
select regexp_like('a','(?(?{0})b|a)')  ;
--#
-- source: t/regular_expressions_func.test:519
select regexp_like('a','(?(?{1})b|a)')  ;
--#
-- source: t/regular_expressions_func.test:522
select regexp_like('a','(?(?{1})a|b)')  ;
--#
-- source: t/regular_expressions_func.test:525
select regexp_like('a','(?(?!a)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:528
select regexp_like('a','(?(?!a)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:531
select regexp_like('a','(?(?=a)b|a)')  ;
--#
-- source: t/regular_expressions_func.test:534
select regexp_like('a','(?(?=a)a|b)')  ;
--#
-- source: t/regular_expressions_func.test:535
select regexp_like('aaab','(?=(a+?))(\\1ab)')  ;
--#
-- source: t/regular_expressions_func.test:536
select regexp_like('aaab','^(?=(a+?))\\1ab')  ;
--#
-- source: t/regular_expressions_func.test:537
select regexp_like('one:','(\\w+:)+')  ;
--#
-- source: t/regular_expressions_func.test:538
select regexp_like('a','$(?<=^(a))')  ;
--#
-- source: t/regular_expressions_func.test:539
select regexp_like('abcd:','([\\w:]+::)?(\\w+)$')  ;
--#
-- source: t/regular_expressions_func.test:540
select regexp_like('abcd','([\\w:]+::)?(\\w+)$')  ;
--#
-- source: t/regular_expressions_func.test:541
select regexp_like('xy:z:::abcd','([\\w:]+::)?(\\w+)$')  ;
--#
-- source: t/regular_expressions_func.test:542
select regexp_like('aexycd','^[^bcd]*(c+)')  ;
--#
-- source: t/regular_expressions_func.test:543
select regexp_like('caab','(a*)b+')  ;
--#
-- source: t/regular_expressions_func.test:546
select regexp_like('yaaxxaaaacd','(?{$a=2})a*aa(?{local$a=$a+1})k*c(?{$b=$a})')  ;
--#
-- source: t/regular_expressions_func.test:549
select regexp_like('yaaxxaaaacd','(?{$a=2})(a(?{local$a=$a+1}))*aak*c(?{$b=$a})')  ;
--#
-- source: t/regular_expressions_func.test:550
select regexp_like('aaab','(>a+)ab')  ;
--#
-- source: t/regular_expressions_func.test:551
select regexp_like('aaab','(?>a+)b')  ;
--#
-- source: t/regular_expressions_func.test:552
select regexp_like('a:[b]:','([\\[:]+)')  ;
--#
-- source: t/regular_expressions_func.test:553
select regexp_like('a=[b]=','([\\[=]+)')  ;
--#
-- source: t/regular_expressions_func.test:554
select regexp_like('a.[b].','([\\[.]+)')  ;
--#
-- source: t/regular_expressions_func.test:556
select regexp_like('-','[a[:xyz:')  ;
--#
-- source: t/regular_expressions_func.test:558
select regexp_like('-','[a[:xyz:]')  ;
--#
-- source: t/regular_expressions_func.test:559
select regexp_like('abc','[a\\[:]b[:c]')  ;
--#
-- source: t/regular_expressions_func.test:561
select regexp_like('pbaq','([a[:xyz:]b]+)')  ;
--#
-- source: t/regular_expressions_func.test:589
select regexp_like('-','[[:foo:]]')  ;
--#
-- source: t/regular_expressions_func.test:591
select regexp_like('-','[[:^foo:]]')  ;
--#
-- source: t/regular_expressions_func.test:592
select regexp_like('aaab','((?>a+)b)')  ;
--#
-- source: t/regular_expressions_func.test:593
select regexp_like('aaab','(?>(a+))b')  ;
--#
-- source: t/regular_expressions_func.test:594
select regexp_like('((abc(ade)ufh()()x','((?>[^()]+)|\\([^()]*\\))+')  ;
--#
-- source: t/regular_expressions_func.test:596
select regexp_like('-','(?<=x+)y')  ;
--#
-- source: t/regular_expressions_func.test:598
select regexp_like('-','a{37,17}')  ;
--#
-- source: t/regular_expressions_func.test:599
select regexp_like('a\nb\n','\\Z')  ;
--#
-- source: t/regular_expressions_func.test:600
select regexp_like('a\nb\n','\\z')  ;
--#
-- source: t/regular_expressions_func.test:601
select regexp_like('a\nb\n','$')  ;
--#
-- source: t/regular_expressions_func.test:602
select regexp_like('b\na\n','\\Z')  ;
--#
-- source: t/regular_expressions_func.test:603
select regexp_like('b\na\n','\\z')  ;
--#
-- source: t/regular_expressions_func.test:604
select regexp_like('b\na\n','$')  ;
--#
-- source: t/regular_expressions_func.test:605
select regexp_like('b\na','\\Z')  ;
--#
-- source: t/regular_expressions_func.test:606
select regexp_like('b\na','\\z')  ;
--#
-- source: t/regular_expressions_func.test:607
select regexp_like('b\na','$')  ;
--#
-- source: t/regular_expressions_func.test:608
select regexp_like('a\nb\n','(?m)\\Z')  ;
--#
-- source: t/regular_expressions_func.test:609
select regexp_like('a\nb\n','(?m)\\z')  ;
--#
-- source: t/regular_expressions_func.test:610
select regexp_like('a\nb\n','(?m)$')  ;
--#
-- source: t/regular_expressions_func.test:611
select regexp_like('b\na\n','(?m)\\Z')  ;
--#
-- source: t/regular_expressions_func.test:612
select regexp_like('b\na\n','(?m)\\z')  ;
--#
-- source: t/regular_expressions_func.test:613
select regexp_like('b\na\n','(?m)$')  ;
--#
-- source: t/regular_expressions_func.test:614
select regexp_like('b\na','(?m)\\Z')  ;
--#
-- source: t/regular_expressions_func.test:615
select regexp_like('b\na','(?m)\\z')  ;
--#
-- source: t/regular_expressions_func.test:616
select regexp_like('b\na','(?m)$')  ;
