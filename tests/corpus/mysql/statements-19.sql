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
-- source: t/user_lock.test:545
SELECT IS_FREE_LOCK(REPEAT('a', 65));
--#
-- source: t/user_lock.test:547
SELECT RELEASE_LOCK(REPEAT('a', 65));
--#
-- source: t/user_lock.test:554
SELECT IS_USED_LOCK('a') = CONNECTION_ID();
--#
-- source: t/user_lock.test:555
SELECT IS_FREE_LOCK('a');
--#
-- source: t/user_lock.test:556
SELECT RELEASE_LOCK('a');
--#
-- source: t/user_lock.test:574
SELECT RELEASE_LOCK();
--#
-- source: t/user_lock.test:576
SELECT RELEASE_LOCK('test', 1);
--#
-- source: t/user_lock.test:578
SELECT RELEASE_ALL_LOCKS('test');
--#
-- source: t/user_lock.test:580
SELECT IS_USED_LOCK();
--#
-- source: t/user_lock.test:582
SELECT IS_USED_LOCK('test', 'test2');
--#
-- source: t/user_lock.test:584
SELECT IS_FREE_LOCK();
--#
-- source: t/user_lock.test:586
SELECT IS_FREE_LOCK('test', 'test2');
--#
-- source: t/user_lock.test:595
SELECT RELEASE_LOCK("test");
--#
-- source: t/user_lock.test:630
CREATE TABLE t1 (conn CHAR(7), connection_id INT);
--#
-- source: t/user_lock.test:631
INSERT INTO t1 VALUES ('default', CONNECTION_ID());
--#
-- source: t/user_lock.test:636
INSERT INTO t1 VALUES ('con1', CONNECTION_ID());
--#
-- source: t/user_lock.test:637
SELECT IS_USED_LOCK('bug16501') = connection_id
FROM t1
WHERE conn = 'default';
--#
-- source: t/user_lock.test:646
SELECT IS_USED_LOCK('bug16501') = CONNECTION_ID();
--#
-- source: t/user_lock.test:647
SELECT RELEASE_LOCK('bug16501');
--#
-- source: t/user_lock.test:652
SELECT IS_USED_LOCK('bug16501') = connection_id
FROM t1
WHERE conn = 'con1';
--#
-- source: t/user_lock.test:659
SELECT IS_USED_LOCK('bug16501');
--#
-- source: t/user_lock.test:679
select * from(SELECT MAX(RELEASE_LOCK(0) / 1 ^ 0)) as a;
--#
-- source: t/user_lock.test:680
select * from(SELECT MAX(RELEASE_ALL_LOCKS() / 1 ^ 0)) as a;
--#
-- source: t/user_password_history.test:12
SELECT Password_reuse_history, Password_reuse_time
  FROM mysql.user
  WHERE Host='localhost' AND User='no_pwd_history';
--#
-- source: t/user_password_history.test:17
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='no_pwd_history' AND Host='localhost';
--#
-- source: t/user_password_history.test:93
SELECT Password_reuse_history, Password_reuse_time FROM mysql.user
  WHERE User='no_pwd_history' AND Host='localhost';
--#
-- source: t/user_password_history.test:108
SELECT Password_reuse_history, Password_reuse_time FROM mysql.user
  WHERE User='default_def' AND Host='localhost';
--#
-- source: t/user_password_history.test:112
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='default_def' AND Host='localhost';
--#
-- source: t/user_password_history.test:162
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='method_alter' AND Host='localhost';
--#
-- source: t/user_password_history.test:166
SELECT COUNT(*) FROM mysql.password_history, mysql.user WHERE
  mysql.user.User='method_alter' AND mysql.user.host='localhost' AND
  mysql.user.User=mysql.password_history.user AND
  mysql.user.host=mysql.password_history.host;
--#
-- source: t/user_password_history.test:184
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='to_be_renamed' AND Host='localhost';
--#
-- source: t/user_password_history.test:195
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='now_renamed' AND Host='localhost';
--#
-- source: t/user_password_history.test:203
DELETE FROM mysql.password_history WHERE
  User='now_renamed' AND Host='localhost';
--#
-- source: t/user_password_history.test:254
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='dup_history' AND Host='localhost';
--#
-- source: t/user_password_history.test:264
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='dup_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:275
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='empty_pwd' AND Host='localhost';
--#
-- source: t/user_password_history.test:296
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='def_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:304
UPDATE mysql.password_history
  SET Password_timestamp = TIMESTAMPADD(DAY, -1, Password_timestamp)
  WHERE User='def_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:312
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='def_interval' AND Host='localhost' AND
  TO_DAYS(Password_timestamp)=TO_DAYS(NOW());
--#
-- source: t/user_password_history.test:324
UPDATE mysql.password_history
  SET Password_timestamp = TIMESTAMPADD(MONTH, -1, Password_timestamp)
  WHERE User='def_interval' AND Host='localhost';
--#
-- source: t/user_password_history.test:423
SELECT COUNT(*) FROM mysql.password_history WHERE
  User='amar' AND Host='localhost';
--#
-- source: t/user_var-binlog.test:6
create table t1 (a varchar(50));
--#
-- source: t/user_var-binlog.test:13
insert into t1 values (@var1),(@var2);
--#
-- source: t/user_var.test:9
select @a - connection_id();
--#
-- source: t/user_var.test:12
select @b;
--#
-- source: t/user_var.test:16
CREATE TABLE t1 ( i int not null, v int not null,index (i));
--#
-- source: t/user_var.test:17
insert into t1 values (1,1),(1,3),(2,1);
--#
-- source: t/user_var.test:18
create table t2 (i int not null, unique (i));
--#
-- source: t/user_var.test:19
insert into t2 select distinct i from t1;
--#
-- source: t/user_var.test:21
select distinct t2.i,@vv1:=if(sv1.i,1,0),@vv2:=if(sv2.i,1,0),@vv3:=if(sv3.i,1,0), @vv1+@vv2+@vv3 from t2 left join t1 as sv1 on sv1.i=t2.i and sv1.v=1 left join t1 as sv2 on sv2.i=t2.i and sv2.v=2 left join t1 as sv3 on sv3.i=t2.i and sv3.v=3;
--#
-- source: t/user_var.test:23
explain select * from t1 where i=@vv1;
--#
-- source: t/user_var.test:24
select @vv1,i,v from t1 where i=@vv1;
--#
-- source: t/user_var.test:25
explain select * from t1 where @vv1:=@vv1+1 and i=@vv1;
--#
-- source: t/user_var.test:26
explain select @vv1:=i from t1 where i=@vv1;
--#
-- source: t/user_var.test:32
select @a:=10,   @b:=1,   @a > @b, @a < @b;
--#
-- source: t/user_var.test:34
select @a:="10", @b:="1", @a > @b, @a < @b;
--#
-- source: t/user_var.test:36
select @a:=10,   @b:=2,   @a > @b, @a < @b;
--#
-- source: t/user_var.test:37
select @a:="10", @b:="2", @a > @b, @a < @b;
--#
-- source: t/user_var.test:40
select @a:=1;
--#
-- source: t/user_var.test:41
select @a, @a:=1;
--#
-- source: t/user_var.test:43
create table t1 (id int, d double, c char(10));
--#
-- source: t/user_var.test:44
insert into t1 values (1,2.0, "test");
--#
-- source: t/user_var.test:45
select @c:=0;
--#
-- source: t/user_var.test:46
update t1 SET id=(@c:=@c+1);
--#
-- source: t/user_var.test:47
select @c;
--#
-- source: t/user_var.test:49
update t1 set id=(@c:=@c+1);
--#
-- source: t/user_var.test:52
select @c:=@c+1;
--#
-- source: t/user_var.test:53
select @d,(@d:=id),@d from t1;
--#
-- source: t/user_var.test:54
select @e,(@e:=d),@e from t1;
--#
-- source: t/user_var.test:55
select @f,(@f:=c),@f from t1;
--#
-- source: t/user_var.test:57
select @g,(@g:=c),@g from t1;
--#
-- source: t/user_var.test:58
select @c, @d, @e, @f;
--#
-- source: t/user_var.test:59
select @d:=id, @e:=id, @f:=id, @g:=@id from t1;
--#
-- source: t/user_var.test:60
select @c, @d, @e, @f, @g;
--#
-- source: t/user_var.test:64
select @a:=10, @b:=2, @a>@b, @a:="10", @b:="2", @a>@b, @a:=10, @b:=2, @a>@b, @a:="10", @b:="2", @a>@b;
--#
-- source: t/user_var.test:70
create table t1 (i int not null);
--#
-- source: t/user_var.test:71
insert t1 values (1),(2),(2),(3),(3),(3);
--#
-- source: t/user_var.test:72
select @a:=0;
--#
-- source: t/user_var.test:74
select @a, @a:=@a+count(*), count(*), @a from t1 group by i;
--#
-- source: t/user_var.test:77
select @a+0, @a:=@a+0+count(*), count(*), @a+0 from t1 group by i;
--#
-- source: t/user_var.test:81
select @a,@a:="hello",@a,@a:=3,@a,@a:="hello again" from t1 group by i;
--#
-- source: t/user_var.test:92
select charset(@a),collation(@a),coercibility(@a);
--#
-- source: t/user_var.test:93
select @a=_latin2'TEST';
--#
-- source: t/user_var.test:94
select @a=_latin2'TEST' collate latin2_bin;
--#
-- source: t/user_var.test:104
select charset(@a:=_latin2'test');
--#
-- source: t/user_var.test:105
select collation(@a:=_latin2'test');
--#
-- source: t/user_var.test:106
select coercibility(@a:=_latin2'test');
--#
-- source: t/user_var.test:107
select collation(@a:=_latin2'test' collate latin2_bin);
--#
-- source: t/user_var.test:108
select coercibility(@a:=_latin2'test' collate latin2_bin);
--#
-- source: t/user_var.test:109
select (@a:=_latin2'test' collate latin2_bin) = _latin2'TEST';
--#
-- source: t/user_var.test:111
select (@a:=_latin2'test' collate latin2_bin) = _latin2'TEST' collate latin2_general_ci;
--#
-- source: t/user_var.test:118
select FIELD( @var,'1it','Hit') as my_column;
--#
-- source: t/user_var.test:123
select @v, coercibility(@v);
--#
-- source: t/user_var.test:125
select coercibility(@v1),coercibility(@v2),coercibility(@v3),coercibility(@v4);
--#
-- source: t/user_var.test:131
set session @honk=99;
--#
-- source: t/user_var.test:138
select @@local.max_allowed_packet;
--#
-- source: t/user_var.test:140
select @@session.max_allowed_packet;
--#
-- source: t/user_var.test:142
select @@global.max_allowed_packet;
--#
-- source: t/user_var.test:144
select @@max_allowed_packet;
--#
-- source: t/user_var.test:146
select @@Max_Allowed_Packet;
--#
-- source: t/user_var.test:148
select @@version;
--#
-- source: t/user_var.test:150
select @@global.version;
--#
-- source: t/user_var.test:158
create table t1 select @first_var;
--#
-- source: t/user_var.test:189
CREATE TABLE `bigfailure` (
  `afield` BIGINT UNSIGNED NOT NULL
);
--#
-- source: t/user_var.test:192
INSERT INTO `bigfailure` VALUES (18446744071710965857);
--#
-- source: t/user_var.test:193
SELECT * FROM bigfailure;
--#
-- source: t/user_var.test:194
select * from (SELECT afield FROM bigfailure) as b;
--#
-- source: t/user_var.test:195
select * from bigfailure where afield = (SELECT afield FROM bigfailure);
--#
-- source: t/user_var.test:196
select * from bigfailure where afield = 18446744071710965857;
--#
-- source: t/user_var.test:199
select * from bigfailure where afield = 18446744071710965856+1;
--#
-- source: t/user_var.test:208
drop table bigfailure;
--#
-- source: t/user_var.test:215
insert into t1 values (1,2),(2,3),(3,1);
--#
-- source: t/user_var.test:217
select @var:=f2 from t1 group by f1 order by f2 desc limit 1;
--#
-- source: t/user_var.test:219
create table t2 as select @var:=f2 from t1 group by f1 order by f2 desc limit 1;
--#
-- source: t/user_var.test:236
select sql_small_result @var:=(2*id2) from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:238
select sql_small_result @var:=id2, @var1:=(2*id2) from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:239
select @var, @var1;
--#
-- source: t/user_var.test:240
select sql_small_result @var:=id2, @var1:=(2*id2) from tb1 group by id2 limit 2;
--#
-- source: t/user_var.test:242
select sql_small_result @var:=id2, @var1:=(2*id2)
  from tb1 group by id2 order by -id2;
--#
-- source: t/user_var.test:245
select sql_small_result @var:=id2, @var1:=(2*id2)
  from tb1 group by id2 order by id2 desc limit 2;
--#
-- source: t/user_var.test:249
select sql_small_result @var:=(id2+avg(id)) from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:251
select sql_small_result @var:=avg(id), @var1:=id2 from tb1 group by id2 limit 1;
--#
-- source: t/user_var.test:254
select sql_small_result
  distinct @var:=id2, @var1:=cast((avg(id) over(partition by id2)) as signed)
  from tb1 order by 1 limit 1;
--#
-- source: t/user_var.test:264
insert into city 'blah';
--#
-- source: t/user_var.test:271
create table t1(f1 int, f2 varchar(2), f3 float, f4 decimal(2,1));
--#
-- source: t/user_var.test:272
insert into t1 values 
  (1, "a", 1.5, 1.6), (1, "a", 1.5, 1.6), (2, "b", 2.5, 2.6),
  (3, "c", 3.5, 3.6), (4, "d", 4.5, 4.6), (1, "a", 1.5, 1.6),
  (3, "c", 3.5, 3.6), (1, "a", 1.5, 1.6);
--#
-- source: t/user_var.test:276
select @a:=f1, count(f1) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:277
select @a:=f1, count(f1) from t1 group by 1 order by 1 asc;
--#
-- source: t/user_var.test:278
select @a:=f2, count(f2) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:279
select @a:=f3, count(f3) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:280
select @a:=f4, count(f4) from t1 group by 1 order by 1 desc;
--#
-- source: t/user_var.test:287
insert into t1 values (2), (1);
--#
-- source: t/user_var.test:288
select @i := f1 as j from t1 order by 1;
--#
-- source: t/user_var.test:293
insert into t1 values(5),(4),(4),(3),(2),(2),(2),(1);
--#
-- source: t/user_var.test:312
create table t1(b bigint);
--#
-- source: t/user_var.test:313
insert into t1 (b) values (10), (30), (10);
--#
-- source: t/user_var.test:315
select if(b=@var, 999, b) , @var := b from t1  order by b;
--#
-- source: t/user_var.test:318
create temporary table t1 (id int);
--#
-- source: t/user_var.test:319
insert into t1 values (2), (3), (3), (4);
--#
-- source: t/user_var.test:321
select @lastid != id, @lastid, @lastid := id from t1;
--#
-- source: t/user_var.test:324
create temporary table t1 (id bigint);
--#
-- source: t/user_var.test:334
INSERT INTO t1 VALUES (0, 0), (2, 1), (2, 3), (1, 1), (30, 20);
--#
-- source: t/user_var.test:335
SELECT a, b INTO @a, @b FROM t1 WHERE a=2 AND b=3 GROUP BY a, b;
--#
-- source: t/user_var.test:336
SELECT @a, @b;
--#
-- source: t/user_var.test:337
SELECT a, b FROM t1 WHERE a=2 AND b=3 GROUP BY a, b;
--#
-- source: t/user_var.test:343
CREATE TABLE t1 (f1 int(11) default NULL, f2 int(11) default NULL);
--#
-- source: t/user_var.test:344
CREATE TABLE t2 (f1 int(11) default NULL, f2 int(11) default NULL, foo int(11));
--#
-- source: t/user_var.test:345
CREATE TABLE t3 (f1 int(11) default NULL, f2 int(11) default NULL);
--#
-- source: t/user_var.test:347
INSERT INTO t1 VALUES(10, 10);
--#
-- source: t/user_var.test:349
INSERT INTO t2 VALUES(10, 10, 10);
--#
-- source: t/user_var.test:351
INSERT INTO t3 VALUES(10, 10);
--#
-- source: t/user_var.test:355
SELECT MIN(t2.f1),
@bar:= (SELECT MIN(t3.f2) FROM t3 WHERE t3.f2 > foo)
FROM t1,t2 WHERE t1.f1 = t2.f1 ORDER BY t2.f1;
--#
-- source: t/user_var.test:385
SELECT (@a:=(SELECT @a:=1 FROM t1 LIMIT 1)) AND COUNT(1) FROM t1 GROUP BY @a;
--#
-- source: t/user_var.test:387
SELECT IF(
  @v:=LEAST((SELECT 1 FROM t1 t2 LEFT JOIN t1 ON (@v) GROUP BY t1.a), a),
  count(*), 1) 
FROM t1 GROUP BY a LIMIT 1;
--#
-- source: t/user_var.test:399
select @v:=@v:=sum(1) from dual;
--#
-- source: t/user_var.test:406
CREATE TABLE t1(a DECIMAL(31,21));
--#
-- source: t/user_var.test:409
SELECT (@v:=a) <> (@v:=1) FROM t1;
--#
-- source: t/user_var.test:423
CREATE TABLE t1(f1 INT AUTO_INCREMENT, PRIMARY KEY(f1));
--#
-- source: t/user_var.test:425
INSERT INTO t1 SET f1 = NULL ;
--#
-- source: t/user_var.test:428
INSERT INTO t1 SET f1 = @aux ;
--#
-- source: t/user_var.test:432
INSERT INTO t1 SET f1 = @aux1 ;
--#
-- source: t/user_var.test:438
CREATE TABLE t1(f1 VARCHAR(257) , f2 INT, PRIMARY KEY(f2));
--#
-- source: t/user_var.test:443
INSERT INTO test.t1 (f1, f2) VALUES (1, 1), (@aux, 2);
--#
-- source: t/user_var.test:447
INSERT INTO t1(f1, f2) VALUES (1, 3), (@aux, 4);
--#
-- source: t/user_var.test:449
SELECT f1, f2 FROM t1 ORDER BY f2;
--#
-- source: t/user_var.test:461
SELECT GROUP_CONCAT(@bug12408412 ORDER BY 1) INTO @bug12408412;
--#
-- source: t/user_var.test:471
SELECT DISTINCT @a:=MIN(t1.a) FROM t1, t1 AS t2
GROUP BY @b:=(SELECT COUNT(*) > t2.a);
--#
-- source: t/user_var.test:482
SELECT DISTINCT POW(COUNT(*), @a:=(SELECT 1 FROM t1 LEFT JOIN t1 AS t2 ON @a))
AS b FROM t1 GROUP BY a;
--#
-- source: t/user_var.test:487
INSERT INTO t1 VALUES (1,2),(2,3),(3,1);
--#
-- source: t/user_var.test:492
SELECT @var:=(SELECT f2 FROM t2 WHERE @var) FROM t1 GROUP BY f1 ORDER BY f2 DESC
LIMIT 1;
--#
-- source: t/user_var.test:494
SELECT @var;
--#
-- source: t/user_var.test:506
INSERT INTO t2 VALUES (1), (3), (5), (7), (9);
--#
-- source: t/user_var.test:509
INSERT INTO t3 VALUES (1), (4), (7), (10);
--#
-- source: t/user_var.test:516
SELECT t1.a, t2.a, t3.a, (@var1:= @var1+0) AS var
FROM t1
     LEFT JOIN t2 ON t1.a=t2.a AND t2.a < @var1
     LEFT JOIN t3 ON t1.a=t3.a AND t3.a < @var1;
--#
-- source: t/user_var.test:538
select @X234567890123456789012345678901234567890123456789012345678901234;
--#
-- source: t/user_var.test:553
select @X2345678901234567890123456789012345678901234567890123456789012345;
--#
-- source: t/user_var.test:560
CREATE TABLE t1(a INT,KEY(a))ENGINE=INNODB;
--#
-- source: t/user_var.test:561
SELECT 1 NOT IN (SELECT 1 FROM t1 as t1 GROUP BY 1 LIKE (SELECT 1 FROM t1 as t2)) AS col;
--#
-- source: t/user_var.test:562
SELECT 1 NOT IN (SELECT 1 FROM t1 as t1 ORDER BY 1 LIKE (SELECT 1 FROM t1 as t2)) AS col;
--#
-- source: t/user_var.test:603
INSERT INTO t1 VALUES ('a', 'abcd');
--#
-- source: t/user_var.test:604
SELECT (@x:=b) FROM t1;
--#
-- source: t/user_var.test:605
SELECT * FROM t1 WHERE b = (SELECT (@x:=1) FROM t1) OR a = @x;
--#
-- source: t/user_var.test:606
SELECT (@x:=a) FROM t1;
--#
-- source: t/user_var.test:626
CREATE TABLE t1 (pk INTEGER PRIMARY KEY, d DATE);
--#
-- source: t/user_var.test:627
INSERT INTO t1 VALUES(1, '2017-01-01');
--#
-- source: t/user_var.test:629
SELECT d < 00010101000000.0 AS a FROM t1;
--#
-- source: t/user_var.test:632
SELECT d < @tsn AS a FROM t1;
--#
-- source: t/user_var.test:637
CREATE TABLE numbers
(pk INTEGER PRIMARY KEY,
 ui BIGINT UNSIGNED,
 si BIGINT
);
--#
-- source: t/user_var.test:643
INSERT INTO numbers VALUES
(0, 0, -9223372036854775808), (1, 18446744073709551615, 9223372036854775807);
--#
-- source: t/user_var.test:666
DROP TABLE numbers;
--#
-- source: t/user_var.test:670
CREATE TABLE strings
(pk INTEGER PRIMARY KEY,
 vc_ascii VARCHAR(20) COLLATE ascii_general_ci,
 vc_latin1 VARCHAR(20) COLLATE latin1_general_ci,
 vc_utf8mb4 VARCHAR(20) COLLATE utf8mb4_0900_ai_ci,
 vc_utf16 VARCHAR(20) COLLATE utf16_general_ci,
 vc_utf32 VARCHAR(20) COLLATE utf32_general_ci
);
--#
-- source: t/user_var.test:685
INSERT INTO strings VALUES
(0, @str_ascii, @str_ascii, @str_ascii, @str_ascii, @str_ascii),
(1, @str_ascii, @str_utf8mb4, @str_utf8mb4, @str_utf8mb4, @str_utf8mb4);
--#
-- source: t/user_var.test:731
DROP TABLE strings;
--#
-- source: t/user_var.test:737
SELECT @maxint + 0e0;
--#
-- source: t/user_var.test:738
SELECT 18446744073709551615 + 0e0;
--#
-- source: t/user_var.test:740
SELECT @maxint + 0.0;
--#
-- source: t/user_var.test:741
SELECT 18446744073709551615 + 0.0;
--#
-- source: t/user_var.test:773
INSERT INTO t1 VALUES ('2018-05-12 07:43:04'), ('2018-05-12 07:43:04');
--#
-- source: t/user_var.test:774
SELECT 1 FROM t1 WHERE @f<>'3761-03-28' XOR (@f:='5570-12-30') > a;
--#
-- source: t/user_var.test:779
CREATE TABLE t(a BIT(4), b INTEGER);
--#
-- source: t/user_var.test:780
SELECT AVG((@e:= a)) FROM t;
--#
-- source: t/user_var.test:781
SELECT AVG((@e:= a)) FROM t GROUP BY b;
--#
-- source: t/user_var.test:788
CREATE TABLE t1 (a TINYINT);
--#
-- source: t/user_var.test:790
SELECT (@a:=a) FROM t1 GROUP BY 1;
--#
-- source: t/using_hypergraph_optimizer.test:19
SELECT LOCATE('hypergraph_optimizer=on', @@session.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:22
SELECT LOCATE('hypergraph_optimizer=off', @@session.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:28
SELECT LOCATE('hypergraph_optimizer=on', @@global.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:31
SELECT LOCATE('hypergraph_optimizer=off', @@global.optimizer_switch) > 0;
--#
-- source: t/using_hypergraph_optimizer.test:183
INSERT INTO t1 VALUES ((SELECT COUNT(*) FROM t2));
--#
-- source: t/using_hypergraph_optimizer.test:186
SELECT x FROM t1;
--#
-- source: t/using_hypergraph_optimizer.test:189
INSERT INTO t1 VALUES (1 + (SELECT COUNT(*) FROM t2));
--#
-- source: t/using_hypergraph_optimizer.test:196
INSERT INTO t1 VALUES ((SELECT COUNT(*) FROM t2 WHERE x <= 2));
--#
-- source: t/using_hypergraph_optimizer.test:206
CREATE TABLE t3(x INT PRIMARY KEY);
--#
-- source: t/using_hypergraph_optimizer.test:208
INSERT INTO t3 VALUES (1) ON DUPLICATE KEY UPDATE x = (SELECT COUNT(*) FROM t1);
--#
-- source: t/using_hypergraph_optimizer.test:211
SELECT x FROM t3;
--#
-- source: t/using_hypergraph_optimizer.test:233
CREATE TABLE t (x INTEGER, y INTEGER);
--#
-- source: t/using_hypergraph_optimizer.test:235
DELETE t FROM t WHERE x > 0;
--#
-- source: t/using_hypergraph_optimizer.test:239
DELETE FROM t WHERE x > 0;
--#
-- source: t/using_hypergraph_optimizer.test:248
CREATE TABLE t1 (x INTEGER, y INTEGER);
--#
-- source: t/using_hypergraph_optimizer.test:249
CREATE TABLE t2 (z INTEGER);
--#
-- source: t/using_hypergraph_optimizer.test:250
INSERT INTO t1 VALUES (1, 2), (2, 3), (3, 4);
--#
-- source: t/using_hypergraph_optimizer.test:251
INSERT INTO t2 VALUES (1), (3), (5);
--#
-- source: t/using_hypergraph_optimizer.test:253
UPDATE t1, t2 SET y = y + 1 WHERE x = z;
--#
-- source: t/using_hypergraph_optimizer.test:257
UPDATE t1 SET y = y + 1;
--#
-- source: t/utf8_hugeid_ci.test:9
CREATE TABLE t1 (a VARCHAR(10)) COLLATE utf8mb3_hugeid_ci;
--#
-- source: t/utf8alias.test:53
CREATE TABLE
t1(f1 JSON, INDEX idx1 ((CAST(f1->>"$.name" AS CHAR(30)) COLLATE utf8_bin)));
--#
-- source: t/utf8alias.test:88
CREATE PROCEDURE p2()
BEGIN
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$
--enable_warnings

SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");

CALL p2();

DROP PROCEDURE p2;

SHOW CREATE TABLE t2;
DROP TABLE t2;

delimiter;
--#
-- source: t/utf8alias.test:105
CREATE PROCEDURE p2()
BEGIN
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

CALL p2();

DROP PROCEDURE p2;

SHOW CREATE TABLE t2;
DROP TABLE t2;

SET @@sql_mode=default;

--echo 
--echo 
--echo 

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

--disable_warnings
delimiter;
--#
-- source: t/utf8alias.test:130
CREATE PROCEDURE p2(in a TEXT CHARSET utf8)
BEGIN
  DECLARE str text CHARSET utf8;
  SET str := a;
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$
--enable_warnings

SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");

--disable_warnings
CALL p2('s s s s s s');
--enable_warnings
SHOW CREATE PROCEDURE p2;


SELECT ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES WHERE SPECIFIC_NAME = "p2";

DROP PROCEDURE p2;
SHOW CREATE TABLE t2;
DROP TABLE t2;

delimiter;
--#
-- source: t/utf8alias.test:154
CREATE PROCEDURE p2(in a TEXT CHARSET utf8)
BEGIN
  DECLARE str text CHARSET utf8;
  SET str := a;
  CREATE TABLE t2(a CHAR(1)) CHARACTER SET utf8;
END $
delimiter ;$

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

CALL p2('s s s s s s');
SHOW CREATE PROCEDURE p2;

SELECT ROUTINE_DEFINITION FROM INFORMATION_SCHEMA.ROUTINES WHERE SPECIFIC_NAME = "p2";

DROP PROCEDURE p2;
SHOW CREATE TABLE t2;
DROP TABLE t2;

SET @@sql_mode=default;

--echo 
--echo 
--echo 

SET @@sql_mode=REPLACE(@@sql_mode,'INTERPRET_UTF8_AS_UTF8MB4','');

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET utf8 collate utf8_tolower_ci,
  b CHAR(42) CHARACTER SET utf8
  GENERATED ALWAYS AS (regexp_like(a, _utf8'^[a-z0-9-]+$')) VIRTUAL
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET utf8 collate utf8_general_mysql500_ci,
  b CHAR(42) CHARACTER SET utf8
  GENERATED ALWAYS AS (regexp_like(a, _utf8'^[a-z0-9-]+$')) VIRTUAL
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

--error ER_INVALID_CHARACTER_STRING
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 DEFAULT _utf8 x'F09F8DA3'
  );

--disable_warnings
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 DEFAULT _utf8 '\u00DF'
  );
--enable_warnings

SHOW CREATE TABLE t1;
DROP TABLE t1;

SET @@sql_mode=CONCAT(@@sql_mode,",","INTERPRET_UTF8_AS_UTF8MB4");

CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );

SHOW CREATE TABLE t1;
DROP TABLE t1;

--error ER_UNKNOWN_COLLATION
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 COLLATE UTF8_TOLOWER_CI,
  b CHAR(42) CHARACTER SET UTF8
  GENERATED ALWAYS AS (regexp_like(a, _UTF8'^[a-z0-9-]+$')) VIRTUAL
  );
SHOW WARNINGS;

--error ER_UNKNOWN_COLLATION
CREATE TABLE t1(
  a CHAR(42) CHARACTER SET utf8 collate UTF8_GENERAL_MYSQL500_CI,
  b CHAR(42) CHARACTER SET utf8
  GENERATED ALWAYS AS (regexp_like(a, _utf8'^[a-z0-9-]+$')) VIRTUAL
  );
SHOW WARNINGS;

CREATE TABLE t1(
  a CHAR(42) CHARACTER SET UTF8 DEFAULT _utf8 x'F09F8DA3'
  );

SHOW CREATE TABLE t1;
DROP TABLE t1;

SET @@sql_mode=default;
--#
-- source: t/utility_warnings.test:6
CREATE TABLE t_25380000(a INT);
--#
-- source: t/utility_warnings.test:7
INSERT INTO t_25380000 VALUES(1);
--#
-- source: t/utility_warnings.test:96
DROP TABLE t_25380000;
--#
-- source: t/validate_password_component.test:155
SELECT VALIDATE_PASSWORD_STRENGTH('password', 0);
--#
-- source: t/validate_password_component.test:157
SELECT VALIDATE_PASSWORD_STRENGTH();
--#
-- source: t/validate_password_component.test:158
SELECT VALIDATE_PASSWORD_STRENGTH('');
--#
-- source: t/validate_password_component.test:159
SELECT VALIDATE_PASSWORD_STRENGTH('pass');
--#
-- source: t/validate_password_component.test:160
SELECT VALIDATE_PASSWORD_STRENGTH('password');
--#
-- source: t/validate_password_component.test:161
SELECT VALIDATE_PASSWORD_STRENGTH('password0000');
--#
-- source: t/validate_password_component.test:162
SELECT VALIDATE_PASSWORD_STRENGTH('password1A#');
--#
-- source: t/validate_password_component.test:163
SELECT VALIDATE_PASSWORD_STRENGTH('PA12wrd!#');
--#
-- source: t/validate_password_component.test:164
SELECT VALIDATE_PASSWORD_STRENGTH('PA00wrd!#');
--#
-- source: t/validate_password_component.test:208
SELECT @@validate_password.length,
       @@validate_password.number_count,
       @@validate_password.mixed_case_count,
       @@validate_password.special_char_count,
       @@validate_password.policy,
       @@validate_password.dictionary_file;
--#
-- source: t/validate_password_component.test:240
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'validate_password.dictionary_file_words_count';
--#
-- source: t/validate_password_component.test:243
SELECT VARIABLE_VALUE into @ts1 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password.dictionary_file_last_parsed";
--#
-- source: t/validate_password_component.test:248
SELECT @ts1;
--#
-- source: t/validate_password_component.test:251
SELECT LENGTH(@ts1);
--#
-- source: t/validate_password_component.test:263
SELECT VARIABLE_VALUE into @ts2 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password.dictionary_file_last_parsed";
--#
-- source: t/validate_password_component.test:267
SELECT @ts1 <> @ts2;
--#
-- source: t/validate_password_component.test:278
SELECT NAME FROM performance_schema.setup_instruments WHERE NAME LIKE '%validate%';
--#
-- source: t/validate_password_component.test:279
SELECT NAME FROM performance_schema.rwlock_instances WHERE NAME LIKE '%validate%';
--#
-- source: t/validate_password_component.test:326
SELECT VALIDATE_PASSWORD_STRENGTH(REPEAT("aA1#", 26));
--#
-- source: t/validate_password_component.test:333
SELECT VALIDATE_PASSWORD_STRENGTH(NULL);
--#
-- source: t/validate_password_component.test:334
SELECT VALIDATE_PASSWORD_STRENGTH('NULL');
--#
-- source: t/validate_password_component.test:397
SELECT @@GLOBAL.VALIDATE_PASSWORD.LENGTH;
--#
-- source: t/validate_password_component.test:398
SELECT @@GLOBAL.VALIDATE_PASSWORD.NUMBER_COUNT;
--#
-- source: t/validate_password_component.test:399
SELECT @@GLOBAL.VALIDATE_PASSWORD.MIXED_CASE_COUNT;
--#
-- source: t/validate_password_component.test:400
SELECT @@GLOBAL.VALIDATE_PASSWORD.SPECIAL_CHAR_COUNT;
--#
-- source: t/validate_password_component.test:445
SELECT VALIDATE_PASSWORD_STRENGTH(@a);
--#
-- source: t/validate_password_component.test:467
CREATE TABLE test.t1 (a int);
--#
-- source: t/validate_password_component.test:488
SELECT VALIDATE_PASSWORD_STRENGTH( 0x6E616E646F73617135234552 );
--#
-- source: t/validate_password_component.test:489
SELECT VALIDATE_PASSWORD_STRENGTH( 0xae4fb3774143790d0036033d6e );
--#
-- source: t/validate_password_component.test:563
SELECT VALIDATE_PASSWORD_STRENGTH(CAST(0xd2 AS CHAR(10)));
--#
-- source: t/validate_password_component.test:564
SELECT VALIDATE_PASSWORD_STRENGTH(CAST(0xd2 AS BINARY(10)));
--#
-- source: t/validate_password_component.test:574
SELECT export_set('a','a','a','a','a');
--#
-- source: t/validate_password_component.test:576
SELECT isnull(export_set('a','a','a','a','a'));
--#
-- source: t/validate_password_component_check_user.test:41
SELECT VALIDATE_PASSWORD_STRENGTH('root') = 0;
--#
-- source: t/validate_password_component_check_user.test:43
SELECT VALIDATE_PASSWORD_STRENGTH('toor') = 0;
--#
-- source: t/validate_password_component_check_user.test:45
SELECT VALIDATE_PASSWORD_STRENGTH('Root') <> 0;
--#
-- source: t/validate_password_component_check_user.test:47
SELECT VALIDATE_PASSWORD_STRENGTH('Toor') <> 0;
--#
-- source: t/validate_password_component_check_user.test:49
SELECT VALIDATE_PASSWORD_STRENGTH('fooHoHo%1') <> 0;
--#
-- source: t/validate_password_component_check_user.test:63
SELECT VALIDATE_PASSWORD_STRENGTH('base_user') = 0;
--#
-- source: t/validate_password_component_check_user.test:65
SELECT VALIDATE_PASSWORD_STRENGTH('resu_esab') = 0;
--#
-- source: t/validate_password_component_check_user.test:84
SELECT VALIDATE_PASSWORD_STRENGTH('login_user') = 0;
--#
-- source: t/validate_password_component_check_user.test:87
SELECT VALIDATE_PASSWORD_STRENGTH('resu_nigol') = 0;
--#
-- source: t/validate_password_plugin.test:184
SELECT @@validate_password_length,
       @@validate_password_number_count,
       @@validate_password_mixed_case_count,
       @@validate_password_special_char_count,
       @@validate_password_policy,
       @@validate_password_dictionary_file;
--#
-- source: t/validate_password_plugin.test:216
SELECT VARIABLE_VALUE FROM performance_schema.global_status
  WHERE VARIABLE_NAME = 'validate_password_dictionary_file_words_count';
--#
-- source: t/validate_password_plugin.test:219
SELECT VARIABLE_VALUE into @ts1 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password_dictionary_file_last_parsed";
--#
-- source: t/validate_password_plugin.test:239
SELECT VARIABLE_VALUE into @ts2 FROM performance_schema.global_status
  WHERE VARIABLE_NAME = "validate_password_dictionary_file_last_parsed";
--#
-- source: t/validate_password_plugin_check_user.test:7
SELECT @@global.validate_password_check_user_name;
--#
-- source: t/varbinary.test:13
select 0x41,0x41+0,0x41 | 0x7fffffffffffffff | 0,0xffffffffffffffff | 0 ;
--#
-- source: t/varbinary.test:14
select 0x31+1,concat(0x31)+1,-0xf;
--#
-- source: t/varbinary.test:15
select x'31',X'ffff'+0;
--#
-- source: t/varbinary.test:21
create table t1 (ID int(8) unsigned zerofill not null auto_increment,UNIQ bigint(21) unsigned zerofill not null,primary key (ID),unique (UNIQ) );
--#
-- source: t/varbinary.test:22
insert into t1 set UNIQ=0x38afba1d73e6a18a;
--#
-- source: t/varbinary.test:23
insert into t1 set UNIQ=123;
--#
-- source: t/varbinary.test:25
explain select * from t1 where UNIQ=0x38afba1d73e6a18a;
--#
-- source: t/varbinary.test:32
select x'hello';
--#
-- source: t/varbinary.test:39
create table t1 select 1 as x, 2 as xx;
--#
-- source: t/varbinary.test:40
select x,xx from t1;
--#
-- source: t/varbinary.test:50
drop table if exists table_28127_a;
--#
-- source: t/varbinary.test:51
drop table if exists table_28127_b;
--#
-- source: t/varbinary.test:60
drop table table_28127_a;
--#
-- source: t/varbinary.test:61
drop table table_28127_b;
--#
-- source: t/varbinary.test:67
select 0b01000001;
--#
-- source: t/varbinary.test:69
select 0x41;
--#
-- source: t/varbinary.test:71
select b'01000001';
--#
-- source: t/varbinary.test:73
select x'41', 0+x'41';
--#
-- source: t/varbinary.test:75
select N'abc', length(N'abc');
--#
-- source: t/varbinary.test:77
select N'', length(N'');
--#
-- source: t/varbinary.test:79
select '', length('');
--#
-- source: t/varbinary.test:81
select b'', 0+b'';
--#
-- source: t/varbinary.test:83
select x'', 0+x'';
--#
-- source: t/varbinary.test:86
select 0x;
--#
-- source: t/varbinary.test:89
select 0b;
--#
-- source: t/varbinary.test:92
create TABLE t1(a INT, b VARBINARY(4), c VARBINARY(4));
--#
-- source: t/varbinary.test:93
INSERT INTO t1 VALUES
(1, 0x31393831, 0x31303037),
(2, 0x31393832, 0x31303038),
(3, 0x31393833, 0x31303039),
(3, 0x31393834, 0x31393831),
(4, 0x31393835, 0x31393832),
(5, 0x31393836, 0x31303038);
--#
-- source: t/varbinary.test:105
SELECT
hex(b & c), hex(b & 0x31393838), b & NULL, hex(b & 0b00000000000000000000000000001011),
hex(0x31393838 & b), NULL & b, hex(0b00000000000000000000000000001011 & b)
FROM t1;
--#
-- source: t/varbinary.test:110
SELECT
hex(b | c), hex(b | 0x31393838), b | NULL, hex(b | 0b00000000000000000000000000001011),
hex(0x31393838 | b), NULL | b, hex(0b00000000000000000000000000001011 | b)
FROM t1;
--#
-- source: t/varbinary.test:115
SELECT
hex(b ^ c), hex(b ^ 0x31393838), b ^ NULL, hex(b ^ 0b00000000000000000000000000001011),
hex(0x31393838 ^ b), NULL ^ b, hex(0b00000000000000000000000000001011 ^ b)
FROM t1;
--#
-- source: t/varbinary.test:120
SELECT BIT_COUNT(b), HEX(~b), HEX(b << 1), HEX(b >> 1) from t1;
--#
-- source: t/varbinary.test:121
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/varbinary.test:187
CREATE VIEW v1 AS
SELECT
HEX(b & c), HEX(b & 0x31393838), b & NULL, HEX(b & 0b00000000000000000000000000001011),
HEX(0x31393838 & b), NULL & b, HEX(0b00000000000000000000000000001011 & b),
HEX(b | c), HEX(b | 0x31393838), b | NULL, HEX(b | 0b00000000000000000000000000001011),
HEX(0x31393838 | b), NULL | b, HEX(0b00000000000000000000000000001011 | b),
HEX(b ^ c), HEX(b ^ 0x31393838), b ^ NULL, HEX(b ^ 0b00000000000000000000000000001011),
HEX(0x31393838 ^ b), NULL ^ b, HEX(0b00000000000000000000000000001011 ^ b),
BIT_COUNT(b), HEX(~b), HEX(b << 1), HEX(b >> 1)
FROM t1;
--#
-- source: t/varbinary.test:197
SELECT * from v1;
--#
-- source: t/varbinary.test:200
CREATE VIEW v2 AS
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1 GROUP BY a;
--#
-- source: t/varbinary.test:202
SELECT * from v2;
--#
-- source: t/varbinary.test:205
CREATE VIEW v3 AS
SELECT HEX(BIT_AND(b)), HEX(BIT_OR(b)), HEX(BIT_XOR(b)) FROM t1;
--#
-- source: t/varbinary.test:207
SELECT * from v3;
--#
-- source: t/varbinary.test:216
SELECT
a & 0x31393838, 0x31393838 & a, 0x31393838 & 0x31393838, 0x31393838 & NULL,
0x31393838 & 0b1011, NULL & 0x31393838, 0b1011 & 0x31393838, NULL & NULL,
NULL & 0b1011, 0b1011 & NULL, 0b1011 & 0b1011, BIT_COUNT(a)
FROM t1;
--#
-- source: t/varbinary.test:222
SELECT
a | 0x31393838, 0x31393838 | a, 0x31393838 | 0x31393838, 0x31393838 | NULL,
0x31393838 | 0b1011, NULL | 0x31393838, 0b1011 | 0x31393838, NULL | NULL,
NULL | 0b1011, 0b1011 | NULL, 0b1011 | 0b1011
FROM t1;
--#
-- source: t/varbinary.test:228
SELECT
a ^ 0x31393838, 0x31393838 ^ a, 0x31393838 ^ 0x31393838, 0x31393838 ^ NULL,
0x31393838 ^ 0b1011, NULL ^ 0x31393838, 0b1011 ^ 0x31393838, NULL ^ NULL,
NULL ^ 0b1011, 0b1011 ^ NULL, 0b1011 ^ 0b1011
FROM t1;
--#
-- source: t/varbinary.test:234
SELECT a, BIT_AND(a), BIT_OR(a), BIT_XOR(a),
~NULL, NULL << 1, NULL >> 1, 1 << NULL, 1 >> NULL,
~0x31393838, 0x31393838 << 1, 0x31393838 >> 1,
~0b1011, 0b1011 << 1, 0b1011 >> 1
FROM t1
GROUP BY a;
--#
-- source: t/varbinary.test:248
SELECT '12' | '12';
--#
-- source: t/varbinary.test:249
SELECT _binary '12' | '12';
--#
-- source: t/varbinary.test:250
SELECT _binary '12' | _binary '12';
--#
-- source: t/varbinary.test:251
SELECT _binary '12' | 0x0001;
--#
-- source: t/varbinary.test:252
SELECT _binary '12' | 1;
--#
-- source: t/varbinary.test:257
SELECT '12' | 0x01;
--#
-- source: t/varbinary.test:258
SELECT '12' | 1;
--#
-- source: t/varbinary.test:259
SELECT CAST('12' AS binary) | 0x0001;
--#
-- source: t/varbinary.test:260
SELECT CAST('12' AS binary) | 1;
--#
-- source: t/varbinary.test:261
SELECT CAST(b AS char) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:262
SELECT (b + 0) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:263
SELECT CAST(0x01 AS char) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:264
SELECT 0x01 << 1;
--#
-- source: t/varbinary.test:265
SELECT _binary '12' << 1;
--#
-- source: t/varbinary.test:267
SELECT CAST('12' AS binary) << 1;
--#
-- source: t/varbinary.test:268
SELECT CAST(b AS char) << 1 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:269
SELECT CAST(b AS unsigned) << 1 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:270
SELECT (b + 0) << 1 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:271
SELECT CAST(b AS unsigned) | 0x31393838 FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:272
SELECT CAST(b AS unsigned) | CAST(c AS unsigned) FROM t1 LIMIT 1;
--#
-- source: t/varbinary.test:288
SELECT _binary '1' + 0;
--#
-- source: t/varbinary.test:291
SELECT 1.0 * (x'312E35' | x'312E35');
--#
-- source: t/varbinary.test:294
SELECT CONCAT("", (0x39 | NULL));
--#
-- source: t/varbinary.test:295
SELECT ~(CONCAT ("", NULL));
--#
-- source: t/varbinary.test:300
SELECT DATEDIFF((_binary '2012-05-19 09:06:07' | _binary '2012-05-19 09:06:07'), '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:301
SELECT DATEDIFF(20120519090607 | 20120519090607, '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:302
SELECT DATEDIFF(20120519090607, '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:303
SELECT SUBTIME((_binary '2012-05-19 09:06:07' | _binary '2012-05-19 09:06:07'),'1 1:1:1.000002');
--#
-- source: t/varbinary.test:304
SELECT SUBTIME(20120519090607 | 20120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:305
SELECT SUBTIME(20120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:310
SELECT DATEDIFF((_binary '12012-05-19 09:06:07' | _binary '12012-05-19 09:06:07'), '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:311
SELECT DATEDIFF(120120519090607 | 120120519090607, '2012-05-21 09:06:07');
--#
-- source: t/varbinary.test:312
SELECT DATEDIFF(120120519090607, '12012-05-21 09:06:07');
--#
-- source: t/varbinary.test:313
SELECT SUBTIME((_binary '12007-12-31 23:59:59.999999' | _binary '12007-12-31 23:59:59.999999'),'1 1:1:1.000002');
--#
-- source: t/varbinary.test:314
SELECT SUBTIME(120120519090607 | 120120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:315
SELECT SUBTIME(120120519090607 ,'1 1:1:1.000002');
--#
-- source: t/varbinary.test:317
CREATE TABLE t1(gid INT, a VARBINARY(20), b BIGINT);
--#
-- source: t/varbinary.test:318
INSERT INTO t1 VALUES(1, _binary '2012-05-19 09:06:07', 20120519090607),
(1, _binary '2012-05-19 09:06:07', 20120519090607),
(2, _binary '12012-05-19 09:06:07', 120120519090607),
(2, _binary '12012-05-19 09:06:07', 120120519090607);
--#
-- source: t/varbinary.test:323
SELECT DATEDIFF(BIT_OR(a), '2012-05-21 09:06:07') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:324
SELECT DATEDIFF(BIT_OR(b), '2012-05-21 09:06:07') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:326
SELECT DATEDIFF(BIT_OR(a), '2012-05-21 09:06:07') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:327
SELECT DATEDIFF(BIT_OR(b), '2012-05-21 09:06:07') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:329
SELECT DATEDIFF(BIT_OR(a), '2012-05-21 09:06:07') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:330
SELECT DATEDIFF(BIT_OR(b), '2012-05-21 09:06:07') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:332
SELECT SUBTIME(BIT_OR(a), '1 1:1:1.000002') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:333
SELECT SUBTIME(BIT_OR(b), '1 1:1:1.000002') FROM t1 GROUP BY gid;
--#
-- source: t/varbinary.test:335
SELECT SUBTIME(BIT_OR(a), '1 1:1:1.000002') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:336
SELECT SUBTIME(BIT_OR(b), '1 1:1:1.000002') FROM t1 WHERE gid = 1;
--#
-- source: t/varbinary.test:338
SELECT SUBTIME(BIT_OR(a), '1 1:1:1.000002') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:339
SELECT SUBTIME(BIT_OR(b), '1 1:1:1.000002') FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:346
CREATE TABLE t1(vb varbinary(10), i INT, d DECIMAL(5,2), f FLOAT(5,2), dd DOUBLE(5,2), gid INT);
--#
-- source: t/varbinary.test:348
INSERT INTO t1 VALUES (_binary "-98765.23", 98765, 0.0, 0.0, 0.0, 1);
--#
-- source: t/varbinary.test:349
INSERT INTO t1 VALUES (_binary "-98765.23", 98765, 1.0, 1.0, 1.0, 2);
--#
-- source: t/varbinary.test:351
SELECT
d + (vb | vb) , f + (vb | vb), dd + (vb | vb), CAST((vb | vb) AS DECIMAL(10,2)),
d + (i | i) , f + (i | i), dd + (i | i), CAST((i | i) AS DECIMAL(10,2))
FROM t1
WHERE gid = 1;
--#
-- source: t/varbinary.test:357
SELECT
d * (vb | vb) , f * (vb | vb), dd * (vb | vb),
(vb | vb) / d , (vb | vb) / f, (vb | vb) / dd,
d * (i | i) , f * (i | i), dd * (i | i),
(i | i) / d , (i | i) / f, (i | i) / dd
FROM t1 WHERE gid = 2;
--#
-- source: t/varbinary.test:365
SELECT
d + BIT_OR(vb), f + BIT_OR(vb), dd + BIT_OR(vb), CAST(BIT_OR(vb) AS DECIMAL(10,2)),
d + BIT_OR(i), f + BIT_OR(i), dd + BIT_OR(i), CAST(BIT_OR(i) AS DECIMAL(10,2))
FROM t1
WHERE gid= 1;
--#
-- source: t/varbinary.test:371
SELECT
d * BIT_OR(vb), f * BIT_OR(vb), dd * BIT_OR(vb), BIT_OR(vb) / d,
CAST(BIT_OR(vb) AS DECIMAL(10,2)), BIT_OR(vb) / f, BIT_OR(vb) / dd,
d * BIT_OR(i), f * BIT_OR(i), dd * BIT_OR(i), BIT_OR(i) / d,
CAST(BIT_OR(i) AS DECIMAL(10,2)), BIT_OR(i) / f, BIT_OR(i) / dd
FROM t1
WHERE gid= 2;
--#
-- source: t/varbinary.test:379
SELECT
d + BIT_OR(vb), f + BIT_OR(vb), dd + BIT_OR(vb),
d + BIT_OR(i), f + BIT_OR(i), dd + BIT_OR(i)
FROM t1
WHERE gid= 1
GROUP BY gid;
--#
-- source: t/varbinary.test:386
SELECT
d * BIT_OR(vb), f * BIT_OR(vb), dd * BIT_OR(vb),  BIT_OR(vb) / d,
BIT_OR(vb) / f, BIT_OR(vb) / dd,
d * BIT_OR(i), f * BIT_OR(i), dd * BIT_OR(i),  BIT_OR(i) / d,
BIT_OR(i) / f, BIT_OR(i) / dd
FROM t1
WHERE gid= 2
GROUP BY gid;
--#
-- source: t/variables-win.test:10
SELECT
  LOCATE('/', @@basedir) <> 0 AS have_slashes,
  LOCATE('\\', @@basedir) <> 0 AS have_backslashes;
--#
-- source: t/variables.test:63
select @test_int,@test_double,@test_string,@test_string2;
--#
-- source: t/variables.test:68
select @t1:=(@t2:=1)+@t3:=4,@t1,@t2,@t3;
--#
-- source: t/variables.test:69
explain select @t1:=(@t2:=1)+@t3:=4,@t1,@t2,@t3;
--#
-- source: t/variables.test:70
select @t5;
--#
-- source: t/variables.test:76
CREATE TABLE t1 (c_id INT(4) NOT NULL, c_name CHAR(20), c_country CHAR(3), PRIMARY KEY(c_id));
--#
-- source: t/variables.test:77
INSERT INTO t1 VALUES (1,'Bozo','USA'),(2,'Ronald','USA'),(3,'Kinko','IRE'),(4,'Mr. Floppy','GB');
--#
-- source: t/variables.test:78
SELECT @min_cid:=min(c_id), @max_cid:=max(c_id) from t1;
--#
-- source: t/variables.test:79
SELECT * FROM t1 WHERE c_id=@min_cid OR c_id=@max_cid;
--#
-- source: t/variables.test:80
SELECT * FROM t1 WHERE c_id=@min_cid OR c_id=@max_cid OR c_id=666;
--#
-- source: t/variables.test:82
select * from t1 where c_id=@min_cid OR c_id=@max_cid;
--#
-- source: t/variables.test:101
select * from performance_schema.session_variables where variable_name like 'max_join_size';
--#
-- source: t/variables.test:107
select * from performance_schema.global_variables where variable_name like 'max_join_size';
--#
-- source: t/variables.test:129
select @@local.max_join_size, @@global.max_join_size;
--#
-- source: t/variables.test:130
select @@identity,  length(@@version)>0;
--#
-- source: t/variables.test:131
select @@VERSION=version();
--#
-- source: t/variables.test:132
select last_insert_id(345);
--#
-- source: t/variables.test:133
explain select last_insert_id(345);
--#
-- source: t/variables.test:134
select @@IDENTITY,last_insert_id(), @@identity;
--#
-- source: t/variables.test:135
explain select @@IDENTITY,last_insert_id(), @@identity;
--#
-- source: t/variables.test:142
select * from performance_schema.session_variables where variable_name like 'concurrent_insert';
--#
-- source: t/variables.test:155
select @@concurrent_insert;
--#
-- source: t/variables.test:160
select * from performance_schema.session_variables where variable_name like 'default_storage_engine';
--#
-- source: t/variables.test:164
select * from performance_schema.global_variables where variable_name like 'default_storage_engine';
--#
-- source: t/variables.test:170
select * from performance_schema.global_variables where variable_name like 'myisam_max_sort_file_size';
--#
-- source: t/variables.test:185
select * from performance_schema.global_variables where variable_name like 'net_%' order by 1;
--#
-- source: t/variables.test:189
select * from performance_schema.session_variables where variable_name like 'net_%' order by 1;
--#
-- source: t/variables.test:199
select * from performance_schema.global_variables where variable_name like 'net_buffer_length';
--#
-- source: t/variables.test:211
select * from performance_schema.session_variables where variable_name like 'character_set_client';
--#
-- source: t/variables.test:213
select @@timestamp>0;
--#
-- source: t/variables.test:216
select ROUND(RAND(),5);
--#
-- source: t/variables.test:233
SELECT * FROM performance_schema.session_variables
WHERE variable_name IN ('range_alloc_block_size',
'query_alloc_block_size', 'query_prealloc_size',
'transaction_alloc_block_size', 'transaction_prealloc_size') ORDER BY 1;
--#
-- source: t/variables.test:245
select @@query_alloc_block_size;
--#
-- source: t/variables.test:293
SELECT @@version LIKE 'non-existent';
--#
-- source: t/variables.test:294
SELECT @@version_compile_os LIKE 'non-existent';
--#
-- source: t/variables.test:320
select @@global.timestamp;
--#
-- source: t/variables.test:334
select @@autocommit, @@big_tables;
--#
-- source: t/variables.test:341
select @@delay_key_write;
--#
-- source: t/variables.test:359
select @@long_query_time;
--#
-- source: t/variables.test:373
select @@max_user_connections;
--#
-- source: t/variables.test:385
select @@max_sp_recursion_depth;
--#
-- source: t/variables.test:389
select @@sql_auto_is_null;
--#
-- source: t/variables.test:416
select @@session.insert_id;
--#
-- source: t/variables.test:423
select @@session.last_insert_id;
--#
-- source: t/variables.test:433
create table t1 (a int not null auto_increment, primary key(a));
--#
-- source: t/variables.test:434
create table t2 (a int not null auto_increment, primary key(a));
--#
-- source: t/variables.test:435
insert into t1 values(null),(null),(null);
--#
-- source: t/variables.test:436
insert into t2 values(null),(null),(null);
--#
-- source: t/variables.test:439
select * from t1 where a=2;
--#
-- source: t/variables.test:440
select * from t2 where a=3;
--#
-- source: t/variables.test:442
select max(a) +1, max(a) +2 into @xx,@yy from t1;
--#
-- source: t/variables.test:450
select @@xxxxxxxxxx;
--#
-- source: t/variables.test:454
select @@session.key_buffer_size;
--#
-- source: t/variables.test:484
select @@global.max_user_connections,@@local.max_join_size;
--#
-- source: t/variables.test:521
create table t1 (
  c1 tinyint,
  c2 smallint,
  c3 mediumint,
  c4 int,
  c5 bigint);
--#
-- source: t/variables.test:532
create table t1 as select @arg00 as c1, @arg01 as c2, @arg02 as c3, @arg03 as c4;
--#
-- source: t/variables.test:548
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'MYISAM_DATA_POINTER_SIZE';
--#
-- source: t/variables.test:558
SELECT * FROM performance_schema.session_variables WHERE VARIABLE_NAME LIKE 'table_open_cache';
--#
-- source: t/variables.test:567
select ifnull(@@character_set_results,"really null");
--#
-- source: t/variables.test:579
select @@lc_time_names;
--#
-- source: t/variables.test:617
select @@global.lc_time_names, @@lc_time_names;
--#
-- source: t/variables.test:643
select @@query_prealloc_size = @test;
--#
-- source: t/variables.test:659
select a into @x from t1;
--#
-- source: t/variables.test:678
select @@max_heap_table_size > 0;
--#
-- source: t/variables.test:688
select @@character_set_system;
--#
-- source: t/variables.test:706
select @@global.character_set_filesystem;
--#
-- source: t/variables.test:715
select * from performance_schema.session_variables where variable_name like 'sql_big_selects';
--#
-- source: t/variables.test:726
select * from performance_schema.session_variables where variable_name like 'sql_notes';
--#
-- source: t/variables.test:730
select * from performance_schema.session_variables where variable_name like 'sql_warnings';
--#
-- source: t/variables.test:747
select @@system_time_zone;
--#
-- source: t/variables.test:754
select @@version, @@version_comment, @@version_compile_machine,
       @@version_compile_os;
--#
-- source: t/variables.test:763
select @@basedir, @@datadir, @@tmpdir;
--#
-- source: t/variables.test:768
select * from performance_schema.session_variables where variable_name like 'basedir';
--#
-- source: t/variables.test:774
select * from performance_schema.session_variables where variable_name like 'datadir';
--#
-- source: t/variables.test:780
select * from performance_schema.session_variables where variable_name like 'tmpdir';
--#
-- source: t/variables.test:788
select @@ssl_ca, @@ssl_capath, @@ssl_cert, @@ssl_cipher, @@ssl_key;
--#
-- source: t/variables.test:793
select * from performance_schema.session_variables where variable_name like 'ssl%' order by 1;
--#
-- source: t/variables.test:800
select @@log_queries_not_using_indexes;
--#
-- source: t/variables.test:803
select * from performance_schema.session_variables where variable_name like 'log_queries_not_using_indexes';
--#
-- source: t/variables.test:810
select @@"";
--#
-- source: t/variables.test:812
select @@&;
--#
-- source: t/variables.test:814
select @@@;
--#
-- source: t/variables.test:821
select @@hostname;
--#
-- source: t/variables.test:843
SELECT UTC_DATE();
--#
-- source: t/variables.test:929
SELECT @@session.ft_max_word_len;
--#
-- source: t/variables.test:930
SELECT @@global.ft_max_word_len;
--#
-- source: t/variables.test:939
SELECT @@session.ft_min_word_len;
--#
-- source: t/variables.test:940
SELECT @@global.ft_min_word_len;
--#
-- source: t/variables.test:949
SELECT @@session.ft_query_expansion_limit;
--#
-- source: t/variables.test:959
SELECT @@session.ft_stopword_file;
--#
-- source: t/variables.test:960
SELECT @@global.ft_stopword_file;
--#
-- source: t/variables.test:971
SELECT @@session.back_log;
--#
-- source: t/variables.test:982
SELECT @@session.large_files_support;
--#
-- source: t/variables.test:984
SELECT @@global.large_files_support;
--#
-- source: t/variables.test:994
SELECT @@session.character_sets_dir;
--#
-- source: t/variables.test:996
SELECT @@global.character_sets_dir;
--#
-- source: t/variables.test:1006
SELECT @@session.init_file;
--#
-- source: t/variables.test:1008
SELECT @@global.init_file;
--#
-- source: t/variables.test:1018
SELECT @@session.lc_messages_dir;
--#
-- source: t/variables.test:1020
SELECT @@global.lc_messages_dir;
--#
-- source: t/variables.test:1030
SELECT @@session.large_page_size;
--#
-- source: t/variables.test:1032
SELECT @@global.large_page_size;
--#
-- source: t/variables.test:1042
SELECT @@session.large_pages;
--#
-- source: t/variables.test:1044
SELECT @@global.large_pages;
--#
-- source: t/variables.test:1054
SELECT @@session.log_bin;
--#
-- source: t/variables.test:1056
SELECT @@global.log_bin;
--#
-- source: t/variables.test:1066
SELECT @@session.log_error;
--#
-- source: t/variables.test:1068
SELECT @@global.log_error;
--#
-- source: t/variables.test:1078
SELECT @@session.lower_case_file_system;
--#
-- source: t/variables.test:1080
SELECT @@global.lower_case_file_system;
--#
-- source: t/variables.test:1090
SELECT @@session.lower_case_table_names;
--#
-- source: t/variables.test:1092
SELECT @@global.lower_case_table_names;
--#
-- source: t/variables.test:1101
SELECT @@session.myisam_recover_options;
--#
-- source: t/variables.test:1112
SELECT @@session.open_files_limit;
--#
-- source: t/variables.test:1114
SELECT @@global.open_files_limit;
--#
-- source: t/variables.test:1124
SELECT @@session.pid_file;
--#
-- source: t/variables.test:1126
SELECT @@global.pid_file;
--#
-- source: t/variables.test:1136
SELECT @@session.plugin_dir;
--#
-- source: t/variables.test:1138
SELECT @@global.plugin_dir;
--#
-- source: t/variables.test:1148
SELECT @@session.port;
--#
-- source: t/variables.test:1150
SELECT @@global.port;
--#
-- source: t/variables.test:1159
SELECT @@session.protocol_version;
--#
-- source: t/variables.test:1160
SELECT @@global.protocol_version;
--#
-- source: t/variables.test:1169
SELECT @@session.skip_external_locking;
--#
-- source: t/variables.test:1170
SELECT @@global.skip_external_locking;
--#
-- source: t/variables.test:1179
SELECT @@session.skip_networking;
--#
-- source: t/variables.test:1180
SELECT @@global.skip_networking;
--#
-- source: t/variables.test:1189
SELECT @@session.skip_show_database;
--#
-- source: t/variables.test:1190
SELECT @@global.skip_show_database;
--#
-- source: t/variables.test:1200
SELECT @@session.thread_stack;
--#
-- source: t/variables.test:1202
SELECT @@global.thread_stack;
--#
-- source: t/variables.test:1219
select @@default_storage_engine;
--#
-- source: t/variables.test:1228
SELECT @@GLOBAL.server_id;
--#
-- source: t/variables.test:1244
SELECT @@GLOBAL.INIT_FILE, @@GLOBAL.INIT_FILE IS NULL;
--#
-- source: t/variables.test:1250
DELETE FROM t1 ORDER BY (@@GLOBAL.INIT_FILE) ASC LIMIT 10;
--#
-- source: t/variables.test:1262
SELECT @@GLOBAL.max_binlog_cache_size;
--#
-- source: t/variables.test:1314
CREATE TABLE t1(f1 DECIMAL(1,1) UNSIGNED);
--#
-- source: t/variables.test:1315
INSERT INTO t1 VALUES (0.2),(0.1);
--#
-- source: t/variables.test:1316
SELECT 1 FROM t1 GROUP BY @a:= (SELECT ROUND(f1) FROM t1 WHERE @a=f1);
--#
-- source: t/variables.test:1319
CREATE TABLE t1 AS SELECT @a:= CAST(1 AS UNSIGNED) AS a;
--#
-- source: t/variables.test:1346
SELECT @@sql_notes;
--#
-- source: t/variables.test:1350
SET @@sql_notes = OF;
--#
-- source: t/variables.test:1366
SELECT @@delay_key_write;
--#
-- source: t/variables.test:1395
SELECT @@sql_safe_updates;
--#
-- source: t/variables.test:1399
SET @@sql_safe_updates = OF;
--#
-- source: t/variables.test:1415
SELECT @@foreign_key_checks;
--#
-- source: t/variables.test:1419
SET @@foreign_key_checks = OF;
--#
-- source: t/variables.test:1435
SELECT @@unique_checks;
--#
-- source: t/variables.test:1439
SET @@unique_checks = OF;
--#
-- source: t/variables.test:1455
SELECT @@sql_buffer_result;
--#
-- source: t/variables.test:1459
SET @@sql_buffer_result = OF;
--#
-- source: t/variables.test:1475
SELECT @@sql_quote_show_create;
--#
-- source: t/variables.test:1479
SET @@sql_quote_show_create = OF;
--#
-- source: t/variables.test:1504
insert into t1(a) values (0), (1);
--#
-- source: t/variables.test:1507
select t1_min();
--#
-- source: t/variables.test:1508
select t1_max();
--#
-- source: t/variables.test:1586
select * from performance_schema.global_variables where variable_name like 'log_slow_admin_statements';
--#
-- source: t/variables.test:1591
select * from performance_schema.global_variables where variable_name like 'log_slow_replica_statements';
--#
-- source: t/variables.test:1647
SELECT @@session.log_replica_updates;
--#
-- source: t/variables.test:1658
SELECT @@session.relay_log;
--#
-- source: t/variables.test:1660
SELECT @@global.relay_log;
--#
-- source: t/variables.test:1670
SELECT @@session.relay_log_basename;
--#
-- source: t/variables.test:1672
SELECT @@global.relay_log_basename;
--#
-- source: t/variables.test:1682
SELECT @@session.log_bin_basename;
--#
-- source: t/variables.test:1684
SELECT @@global.log_bin_basename;
--#
-- source: t/variables.test:1694
SELECT @@session.relay_log_index;
--#
-- source: t/variables.test:1696
SELECT @@global.relay_log_index;
--#
-- source: t/variables.test:1706
SELECT @@session.log_bin_index;
--#
-- source: t/variables.test:1708
SELECT @@global.log_bin_index;
--#
-- source: t/variables.test:1717
SELECT @@session.relay_log_space_limit;
--#
-- source: t/variables.test:1718
SELECT @@global.relay_log_space_limit;
--#
-- source: t/variables.test:1728
SELECT @@session.replica_load_tmpdir;
--#
-- source: t/variables.test:1730
SELECT @@global.replica_load_tmpdir;
--#
-- source: t/variables.test:1739
SELECT @@session.replica_skip_errors;
--#
-- source: t/variables.test:1740
SELECT @@global.replica_skip_errors;
--#
-- source: t/variables.test:1752
CREATE TABLE t1 (a MEDIUMTEXT);
--#
-- source: t/variables.test:1761
INSERT INTO t1 VALUES ('123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890');
--#
-- source: t/variables.test:1766
SELECT LENGTH(a) FROM t1;
--#
-- source: t/variables.test:1786
CREATE TABLE all_vars (id INT PRIMARY KEY AUTO_INCREMENT, var_name VARCHAR(64), var_value VARCHAR(1024));
--#
-- source: t/variables.test:1788
INSERT INTO all_vars (var_name, var_value)
SELECT a.variable_name,a.variable_value
FROM performance_schema.session_variables a
LEFT JOIN performance_schema.global_variables b
ON a.variable_name=b.variable_name
WHERE b.variable_name IS NULL
AND a.variable_name NOT IN ('debug_sync')
ORDER BY a.variable_name;
--#
-- source: t/variables.test:1809
DROP TABLE all_vars;
--#
-- source: t/variables.test:1829
SELECT @@sql_log_off;
--#
-- source: t/variables.test:1839
CREATE PROCEDURE sp()
BEGIN
  SET sql_log_off = 1;
  SELECT @@sql_log_off;
END
//
delimiter ;//

SET sql_log_off = 0;

CALL sp;

DROP PROCEDURE sp;

SET sql_log_off = DEFAULT;

--echo 
--echo 
--echo 
--echo 
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'O';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'ONX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'ONN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFFF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'ONF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'OFN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = '1';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = '0';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'true';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL slow_query_log = 'false';

--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'O';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'ONX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'ONN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFFF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFFX';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'ONF';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'OFN';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = '1';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = '0';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'true';
--error ER_WRONG_VALUE_FOR_VAR
SET GLOBAL innodb_strict_mode = 'false';

--source include/rpl/set_gtid_mode_on.inc
--#
-- source: t/variables_debug.test:10
select @@debug;
--#
-- source: t/variables_debug.test:20
SELECT @@session.debug, @@global.debug;
--#
-- source: t/variables_debug.test:32
SELECT @@global.debug;
--#
-- source: t/variables_debug.test:45
SELECT @@debug;
--#
-- source: t/view.test:4
drop table if exists t1,t2,t3,t4,t9,`t1a``b`,v1,v2,v3,v4,v5,v6;
--#
-- source: t/view.test:5
drop view if exists t1,t2,`t1a``b`,v1,v2,v3,v4,v5,v6;
--#
-- source: t/view.test:19
create view v1 (c,d) as select a,b from t1;
--#
-- source: t/view.test:24
create view v1 (c) as select b+1 from t1;
--#
-- source: t/view.test:28
insert into t1 values (1,2), (1,3), (2,4), (2,5), (3,10);
--#
-- source: t/view.test:32
create view v1 (c,d) as select a,b+@@global.max_user_connections from t1;
--#
-- source: t/view.test:34
create view v1 (c,d) as select a,b from t1
  where a = @@global.max_user_connections;
--#
-- source: t/view.test:37
CREATE VIEW v1 AS SELECT @a=1 FROM DUAL;
--#
-- source: t/view.test:39
CREATE VIEW v1 AS SELECT 1 FROM DUAL WHERE @a>1;
--#
-- source: t/view.test:41
CREATE VIEW v1 AS SELECT (@a:= 1) AS one FROM DUAL;
--#
-- source: t/view.test:43
CREATE VIEW v1 AS SELECT 1 FROM DUAL WHERE (@a:= 1);
--#
-- source: t/view.test:47
select c from v1;
--#
-- source: t/view.test:48
select is_updatable from information_schema.views where table_name='v1';
--#
-- source: t/view.test:64
select a from v1;
--#
-- source: t/view.test:66
select v1.a from v1;
--#
-- source: t/view.test:68
select b from v1;
--#
-- source: t/view.test:70
select v1.b from v1;
--#
-- source: t/view.test:76
explain select c from v1;
--#
-- source: t/view.test:79
select c from v2;
--#
-- source: t/view.test:81
explain select c from v2;
--#
-- source: t/view.test:85
create view v3 (c) as select a+1 from v1;
--#
-- source: t/view.test:87
create view v3 (c) as select b+1 from v1;
--#
-- source: t/view.test:91
create view v3 (c) as select c+1 from v1;
--#
-- source: t/view.test:92
select c from v3;
--#
-- source: t/view.test:94
explain select c from v3;
--#
-- source: t/view.test:96
select c from v4;
--#
-- source: t/view.test:98
explain select c from v4;
--#
-- source: t/view.test:99
create view v5 (c) as select c+1 from v2;
--#
-- source: t/view.test:100
select c from v5;
--#
-- source: t/view.test:102
explain select c from v5;
--#
-- source: t/view.test:104
select c from v6;
--#
-- source: t/view.test:106
explain select c from v6;
--#
-- source: t/view.test:114
drop view v1,v2,v3,v4,v5,v6;
--#
-- source: t/view.test:123
create view v2 as select c, d from v1;
--#
-- source: t/view.test:125
select * from v2;
--#
-- source: t/view.test:140
create or replace view v2 as select c, d from v1;
--#
-- source: t/view.test:151
drop view v100;
--#
-- source: t/view.test:163
drop view v1,v2;
--#
-- source: t/view.test:172
create view v1 (a) as select a+1 from t1;
--#
-- source: t/view.test:173
create view v2 (a) as select a-1 from t1;
--#
-- source: t/view.test:176
select * from t1 natural left join v1;
--#
-- source: t/view.test:178
select * from v2 natural left join t1;
--#
-- source: t/view.test:180
select * from v2 natural left join v1;
--#
-- source: t/view.test:190
insert into t1 values (1), (2), (3), (1), (2), (3);
--#
-- source: t/view.test:192
create view v1 as select distinct a from t1;
--#
-- source: t/view.test:209
drop view v3 RESTRICT;
--#
-- source: t/view.test:210
drop view v2 CASCADE;
--#
-- source: t/view.test:220
select test.c from v1 test;
--#
-- source: t/view.test:222
select test.c from v2 test;
--#
-- source: t/view.test:223
select test1.* from v1 test1, v2 test2 where test1.c=test2.c;
--#
-- source: t/view.test:224
select test2.* from v1 test1, v2 test2 where test1.c=test2.c;
--#
-- source: t/view.test:234
create view v1 as select a+1 from t1 order by 1 desc limit 2;
--#
-- source: t/view.test:246
create view v1 as select a+1 from t1;
--#
-- source: t/view.test:247
create table t2 select * from v1;
--#
-- source: t/view.test:256
create table t1 (a int, b int, primary key(a));
--#
-- source: t/view.test:257
insert into t1 values (10,2), (20,3), (30,4), (40,5), (50,10);
--#
-- source: t/view.test:258
create view v1 (a,c) as select a, b+1 from t1;
--#
-- source: t/view.test:260
select is_updatable from information_schema.views where table_name='v2';
--#
-- source: t/view.test:264
update v1 set c=a+c;
--#
-- source: t/view.test:267
update v2 set a=a+c;
--#
-- source: t/view.test:269
update v1 set a=a+c;
--#
-- source: t/view.test:280
create table t2 (x int);
--#
-- source: t/view.test:281
insert into t2 values (10), (20);
--#
-- source: t/view.test:286
update t2,v1 set v1.c=v1.a+v1.c where t2.x=v1.a;
--#
-- source: t/view.test:289
update t2,v2 set v2.a=v2.a+c where t2.x=v2.a;
--#
-- source: t/view.test:291
update t2,v1 set v1.a=v1.a+v1.c where t2.x=v1.a;
--#
-- source: t/view.test:300
create table t1 (a int, b int, primary key(b));
--#
-- source: t/view.test:301
insert into t1 values (1,20), (2,30), (3,40), (4,50), (5,100);
--#
-- source: t/view.test:303
create view v1 (c) as select b from t1 where a<3;
--#
-- source: t/view.test:309
update v1 set c=c+1;
--#
-- source: t/view.test:312
create view v2 (c) as select b from t1 where a>=3;
--#
-- source: t/view.test:314
select * from v1, v2;
--#
-- source: t/view.test:322
insert into t1 values (1,2), (2,3), (3,4), (4,5), (5,10);
--#
-- source: t/view.test:327
delete from v2 where c < 4;
--#
-- source: t/view.test:329
delete from v1 where c < 4;
--#
-- source: t/view.test:341
insert into t2 values (1), (2), (3), (4);
--#
-- source: t/view.test:346
delete v2 from t2,v2 where t2.x=v2.a;
--#
-- source: t/view.test:348
delete v1 from t2,v1 where t2.x=v1.a;
--#
-- source: t/view.test:357
create table t1 (a int, b int, c int, primary key(a,b));
--#
-- source: t/view.test:358
insert into t1 values (10,2,-1), (20,3,-2), (30,4,-3), (40,5,-4), (50,10,-5);
--#
-- source: t/view.test:359
create view v1 (x,y) as select a, b from t1;
--#
-- source: t/view.test:360
create view v2 (x,y) as select a, c from t1;
--#
-- source: t/view.test:362
update v1 set x=x+1;
--#
-- source: t/view.test:363
update v2 set x=x+1;
--#
-- source: t/view.test:364
update v1 set x=x+1 limit 1;
--#
-- source: t/view.test:366
update v2 set x=x+1 limit 1;
--#
-- source: t/view.test:368
delete from v2 limit 1;
--#
-- source: t/view.test:382
insert into t1 values (10,2,-1), (20,3,-2);
--#
-- source: t/view.test:383
create view v1 (x,y,z) as select c, b, a from t1;
--#
-- source: t/view.test:384
create view v2 (x,y) as select b, a from t1;
--#
-- source: t/view.test:385
create view v3 (x,y,z) as select b, a, b from t1;
--#
-- source: t/view.test:386
create view v4 (x,y,z) as select c+1, b, a from t1;
--#
-- source: t/view.test:390
insert into v3 values (-60,4,30);
--#
-- source: t/view.test:393
insert into v4 values (-60,4,30);
--#
-- source: t/view.test:396
insert into v5 values (-60,4,30);
--#
-- source: t/view.test:397
insert into v1 values (-60,4,30);
--#
-- source: t/view.test:398
insert into v1 (z,y,x) values (50,6,-100);
--#
-- source: t/view.test:399
insert into v2 values (5,40);
--#
-- source: t/view.test:403
drop view v1,v2,v3,v4,v5;
--#
-- source: t/view.test:410
create table t2 (a int, b int, c int, primary key(a,b));
--#
-- source: t/view.test:411
insert into t2 values (30,4,-60);
--#
-- source: t/view.test:419
insert into v3 select c, b, a from t2;
--#
-- source: t/view.test:422
insert into v4 select c, b, a from t2;
--#
-- source: t/view.test:425
insert into v5 select c, b, a from t2;
--#
-- source: t/view.test:426
insert into v1 select c, b, a from t2;
--#
-- source: t/view.test:427
insert into v1 (z,y,x) select a+20,b+2,-100 from t2;
--#
-- source: t/view.test:428
insert into v2 select b+1, a+10 from t2;
--#
-- source: t/view.test:439
create view v1 (x) as select a from t1 where a > 1;
--#
-- source: t/view.test:440
select t1.a, v1.x from t1 left join v1 on (t1.a= v1.x);
--#
-- source: t/view.test:448
insert into t1 values (1), (2), (3), (200);
--#
-- source: t/view.test:450
create view v2 (y) as select x from v1 where x < 100;
--#
-- source: t/view.test:461
create view v2 (y) as select x from v1;
--#
-- source: t/view.test:463
update v2 set y=10 where y=2;
--#
-- source: t/view.test:470
create table t1 (a int not null auto_increment, b int not null, primary key(a), unique(b));
--#
-- source: t/view.test:471
create view v1 (x) as select b from t1;
--#
-- source: t/view.test:472
insert into v1 values (1);
--#
-- source: t/view.test:474
insert into t1 (b) values (2);
--#
-- source: t/view.test:484
create table t1 ("a*b" int);
--#
-- source: t/view.test:485
create view v1 as select "a*b" from t1;
--#
-- source: t/view.test:494
create table t1 (t_column int);
--#
-- source: t/view.test:495
create view v1 as select 'a';
--#
-- source: t/view.test:496
select * from v1, t1;
--#
-- source: t/view.test:503
create table `t1a``b` (col1 char(2));
--#
-- source: t/view.test:504
create view v1 as select * from `t1a``b`;
--#
-- source: t/view.test:508
drop table `t1a``b`;
--#
-- source: t/view.test:514
create table t1 (col1 char(5),col2 char(5));
--#
-- source: t/view.test:517
create table t1 (col1 char(5),newcol2 char(5));
--#
-- source: t/view.test:519
insert into v1 values('a','aa');
--#
-- source: t/view.test:529
create view v1 (a,a) as select 'a','a';
--#
-- source: t/view.test:534
create table t1 (col1 int,col2 char(22));
--#
-- source: t/view.test:535
insert into t1 values(5,'Hello, world of views');
--#
-- source: t/view.test:537
create view v2 as select * from v1;
--#
-- source: t/view.test:538
update v2 set col2='Hello, view world';
--#
-- source: t/view.test:539
select is_updatable from information_schema.views where
table_schema != 'sys' and table_schema != 'information_schema';
--#
-- source: t/view.test:549
create view v1 as select a, sum(b) from t1 group by a;
--#
-- source: t/view.test:551
select b from v1 use index (some_index) where b=1;
--#
-- source: t/view.test:559
create view v1 (col1,col2) as select col1,col2 from t1;
--#
-- source: t/view.test:560
insert into v1 values('s1','p1'),('s1','p2'),('s1','p3'),('s1','p4'),('s2','p1'),('s3','p2'),('s4','p4');
--#
-- source: t/view.test:561
select distinct first.col2 from t1 first where first.col2 in (select second.col2 from t1 second where second.col1<>first.col1);
--#
-- source: t/view.test:562
select distinct first.col2 from v1 first where first.col2 in (select second.col2 from t1 second where second.col1<>first.col1);
--#
-- source: t/view.test:600
CREATE VIEW v02 AS SELECT * FROM DUAL;
--#
-- source: t/view.test:606
CREATE VIEW v1 AS SELECT EXISTS (SELECT 1 UNION SELECT 2);
--#
-- source: t/view.test:616
create index i1 on v1 (col1);
--#
-- source: t/view.test:623
CREATE VIEW v1 (f1,f2,f3,f4) AS SELECT connection_id(), pi(), current_user(), version();
--#
-- source: t/view.test:631
create table t2 (s2 int);
--#
-- source: t/view.test:633
insert into t2 values (2), (3);
--#
-- source: t/view.test:634
create view v1 as select * from t1,t2 union all select * from t1,t2;
--#
-- source: t/view.test:645
create view v1 as select count(*) from t1;
--#
-- source: t/view.test:665
CREATE VIEW `v 1` AS select 5 AS `5`;
--#
-- source: t/view.test:667
drop view `v 1`;
--#
-- source: t/view.test:673
create table mysqltest.t1 (a int, b int);
--#
-- source: t/view.test:674
create view mysqltest.v1 as select a from mysqltest.t1;
--#
-- source: t/view.test:682
CREATE TABLE t1 (c1 int not null auto_increment primary key, c2 varchar(20), fulltext(c2));
--#
-- source: t/view.test:683
insert into t1 (c2) VALUES ('real Beer'),('Water'),('Kossu'),('Coca-Cola'),('Vodka'),('Wine'),('almost real Beer');
--#
-- source: t/view.test:694
insert into t1 values (1),(1),(2),(2),(3),(3);
--#
-- source: t/view.test:696
select distinct a from v1;
--#
-- source: t/view.test:697
select distinct a from v1 limit 2;
--#
-- source: t/view.test:698
select distinct a from t1 limit 2;
--#
-- source: t/view.test:709
create table t1 (tg_column bigint);
--#
-- source: t/view.test:710
create view v1 as select count(tg_column) as vg_column from t1;
--#
-- source: t/view.test:711
select avg(vg_column) from v1;
--#
-- source: t/view.test:718
create table t1 (col1 bigint not null, primary key (col1));
--#
-- source: t/view.test:719
create table t2 (col1 bigint not null, key (col1));
--#
-- source: t/view.test:721
create view v2 as select * from t2;
--#
-- source: t/view.test:723
insert into v2 values (1);
--#
-- source: t/view.test:724
create view v3 (a,b) as select v1.col1 as a, v2.col1 as b from v1, v2 where v1.col1 = v2.col1;
--#
-- source: t/view.test:725
select * from v3;
--#
-- source: t/view.test:727
drop view v3, v2, v1;
--#
-- source: t/view.test:744
create view v1 as select a();
--#
-- source: t/view.test:752
create table t2 (col1 char collate latin1_german2_ci);
--#
-- source: t/view.test:753
create view v2 as select col1 collate latin1_german1_ci from t2;
--#
-- source: t/view.test:764
create view v1 as select 5 from t1 order by 1;
--#
-- source: t/view.test:774
create view v1 as select x1() from t1;
--#
-- source: t/view.test:786
create view v1 as select 99999999999999999999999999999999999999999999999999999 as col1;
--#
-- source: t/view.test:815
create view v1(c) as select a+1 from t1 where b >= 4;
--#
-- source: t/view.test:816
select c from v1 where exists (select * from t1 where a=2 and b=c);
--#
-- source: t/view.test:823
create view v1 as select cast(1 as char(3));
--#
-- source: t/view.test:833
create view v3 as select a from t1;
--#
-- source: t/view.test:841
drop view v2,v3;
--#
-- source: t/view.test:847
create view v1 as select 'a',1;
--#
-- source: t/view.test:848
create view v2 as select * from v1 union all select * from v1;
--#
-- source: t/view.test:849
create view v3 as select * from v2 where 1 = (select `1` from v2);
--#
-- source: t/view.test:850
create view v4 as select * from v3;
--#
-- source: t/view.test:853
drop view v4, v3, v2, v1;
--#
-- source: t/view.test:859
create view v1 as select 5 into @w;
--#
-- source: t/view.test:863
create view v1 as select 1 from (select 1) as d1;
--#
-- source: t/view.test:870
create table t1 (s1 int, primary key (s1));
--#
-- source: t/view.test:872
insert into v1 values (1) on duplicate key update s1 = 7;
--#
-- source: t/view.test:883
create table t3 (col1 datetime not null);
--#
-- source: t/view.test:886
create view v3 as select v2.col1 from v2,t2 where v2.col1 = t2.col1;
--#
-- source: t/view.test:888
update v2 set col1 = (select max(col1) from v1);
--#
-- source: t/view.test:890
update v2 set col1 = (select max(col1) from t1);
--#
-- source: t/view.test:892
update v2 set col1 = (select max(col1) from v2);
--#
-- source: t/view.test:894
update v2,t2 set v2.col1 = (select max(col1) from v1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:896
update t1,t2 set t1.col1 = (select max(col1) from v1) where t1.col1 = t2.col1;
--#
-- source: t/view.test:898
update v1,t2 set v1.col1 = (select max(col1) from v1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:900
update t2,v2 set v2.col1 = (select max(col1) from v1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:902
update t2,t1 set t1.col1 = (select max(col1) from v1) where t1.col1 = t2.col1;
--#
-- source: t/view.test:904
update t2,v1 set v1.col1 = (select max(col1) from v1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:906
update v2,t2 set v2.col1 = (select max(col1) from t1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:910
update v1,t2 set v1.col1 = (select max(col1) from t1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:912
update t2,v2 set v2.col1 = (select max(col1) from t1) where v2.col1 = t2.col1;
--#
-- source: t/view.test:914
update t2,t1 set t1.col1 = (select max(col1) from t1) where t1.col1 = t2.col1;
--#
-- source: t/view.test:916
update t2,v1 set v1.col1 = (select max(col1) from t1) where v1.col1 = t2.col1;
--#
-- source: t/view.test:918
update v2,t2 set v2.col1 = (select max(col1) from v2) where v2.col1 = t2.col1;
--#
-- source: t/view.test:920
update t1,t2 set t1.col1 = (select max(col1) from v2) where t1.col1 = t2.col1;
--#
-- source: t/view.test:922
update v1,t2 set v1.col1 = (select max(col1) from v2) where v1.col1 = t2.col1;
--#
-- source: t/view.test:924
update t2,v2 set v2.col1 = (select max(col1) from v2) where v2.col1 = t2.col1;
--#
-- source: t/view.test:926
update t2,t1 set t1.col1 = (select max(col1) from v2) where t1.col1 = t2.col1;
--#
-- source: t/view.test:928
update t2,v1 set v1.col1 = (select max(col1) from v2) where v1.col1 = t2.col1;
--#
-- source: t/view.test:930
update v3 set v3.col1 = (select max(col1) from v1);
--#
-- source: t/view.test:932
update v3 set v3.col1 = (select max(col1) from t1);
--#
-- source: t/view.test:934
update v3 set v3.col1 = (select max(col1) from v2);
--#
-- source: t/view.test:936
update v3 set v3.col1 = (select max(col1) from v3);
--#
-- source: t/view.test:938
delete from v2 where col1 = (select max(col1) from v1);
--#
-- source: t/view.test:940
delete from v2 where col1 = (select max(col1) from t1);
--#
-- source: t/view.test:942
delete from v2 where col1 = (select max(col1) from v2);
--#
-- source: t/view.test:944
delete v2 from v2,t2 where (select max(col1) from v1) > 0 and v2.col1 = t2.col1;
--#
-- source: t/view.test:946
delete t1 from t1,t2 where (select max(col1) from v1) > 0 and t1.col1 = t2.col1;
--#
-- source: t/view.test:948
delete v1 from v1,t2 where (select max(col1) from v1) > 0 and v1.col1 = t2.col1;
--#
-- source: t/view.test:950
delete v2 from v2,t2 where (select max(col1) from t1) > 0 and v2.col1 = t2.col1;
--#
-- source: t/view.test:952
delete t1 from t1,t2 where (select max(col1) from t1) > 0 and t1.col1 = t2.col1;
--#
-- source: t/view.test:954
delete v1 from v1,t2 where (select max(col1) from t1) > 0 and v1.col1 = t2.col1;
--#
-- source: t/view.test:956
delete v2 from v2,t2 where (select max(col1) from v2) > 0 and v2.col1 = t2.col1;
--#
-- source: t/view.test:958
delete t1 from t1,t2 where (select max(col1) from v2) > 0 and t1.col1 = t2.col1;
--#
-- source: t/view.test:960
delete v1 from v1,t2 where (select max(col1) from v2) > 0 and v1.col1 = t2.col1;
--#
-- source: t/view.test:962
insert into v2 values ((select max(col1) from v1));
--#
-- source: t/view.test:964
insert into t1 values ((select max(col1) from v1));
--#
-- source: t/view.test:968
insert into v2 values ((select max(col1) from t1));
--#
-- source: t/view.test:970
insert into t1 values ((select max(col1) from t1));
--#
-- source: t/view.test:974
insert into v2 values ((select max(col1) from v2));
--#
-- source: t/view.test:976
insert into t1 values ((select max(col1) from v2));
--#
-- source: t/view.test:980
insert into v3 (col1) values ((select max(col1) from v1));
--#
-- source: t/view.test:982
insert into v3 (col1) values ((select max(col1) from t1));
--#
-- source: t/view.test:984
insert into v3 (col1) values ((select max(col1) from v2));
--#
-- source: t/view.test:987
insert into v3 (col1) values ((select CONVERT_TZ('20050101000000','UTC','MET') from v2));
--#
-- source: t/view.test:988
insert into v3 (col1) values ((select CONVERT_TZ('20050101000000','UTC','MET') from t2));
--#
-- source: t/view.test:990
insert into t3 values ((select CONVERT_TZ('20050101000000','UTC','MET') from t2));
--#
-- source: t/view.test:994
insert into t1 (col1) values ((select max(col1) from v4));
--#
-- source: t/view.test:997
drop view v4,v3,v2,v1;
--#
-- source: t/view.test:1016
insert into t2 select a from t1 where a > 1;
--#
-- source: t/view.test:1017
create view v1 as select a from t1 where a > 1;
--#
-- source: t/view.test:1019
select * from t1 left join (t2 as t, v1) on v1.a=t1.a;
--#
-- source: t/view.test:1021
select * from t1 left join (t2 as t, t2) on t2.a=t1.a;
--#
-- source: t/view.test:1028
create table t1 (s1 char) charset latin1;
--#
-- source: t/view.test:1029
create view v1 as select s1 collate latin1_german1_ci as s1 from t1;
--#
-- source: t/view.test:1030
insert into v1 values ('a');
--#
-- source: t/view.test:1032
update v1 set s1='b';
--#
-- source: t/view.test:1034
update v1,t1 set v1.s1='c' where t1.s1=v1.s1;
--#
-- source: t/view.test:1067
insert into v1 values(1);
--#
-- source: t/view.test:1069
insert into v1 values(3);
--#
-- source: t/view.test:1071
insert ignore into v1 values (2),(3),(0);
--#
-- source: t/view.test:1076
insert into v1 SELECT 1;
--#
-- source: t/view.test:1078
insert into v1 SELECT 3;
--#
-- source: t/view.test:1081
insert into t2 values (2),(3),(0);
--#
-- source: t/view.test:1083
insert ignore into v1 SELECT a from t2;
--#
-- source: t/view.test:1084
select * from t1 order by a desc;
--#
-- source: t/view.test:1086
update v1 set a=-1 where a=0;
--#
-- source: t/view.test:1088
update v1 set a=2 where a=1;
--#
-- source: t/view.test:1091
update v1 set a=0 where a=0;
--#
-- source: t/view.test:1094
update v1,t2 set v1.a=v1.a-1 where v1.a=t2.a;
--#
-- source: t/view.test:1097
update v1 set a=a+1;
--#
-- source: t/view.test:1099
update ignore v1,t2 set v1.a=v1.a+1 where v1.a=t2.a;
--#
-- source: t/view.test:1113
insert into v3 values (1);
--#
-- source: t/view.test:1115
insert into v2 values (0);
--#
-- source: t/view.test:1117
insert into v3 values (0);
--#
-- source: t/view.test:1119
insert into v2 values (2);
--#
-- source: t/view.test:1121
insert into v3 values (2);
--#
-- source: t/view.test:1123
drop view v3,v2,v1;
--#
-- source: t/view.test:1131
insert into v1 values (1) on duplicate key update a=2;
--#
-- source: t/view.test:1134
insert ignore into v1 values (1) on duplicate key update a=2;
--#
-- source: t/view.test:1150
create or replace view v1 as select * from v2;
--#
-- source: t/view.test:1152
create or replace view v1 as select * from v1;
--#
-- source: t/view.test:1153
drop view v2,v1;
--#
-- source: t/view.test:1175
create table t2 (s1 int);
--#
-- source: t/view.test:1176
create view v2 as select * from t2 where s1 in (select s1 from t1);
--#
-- source: t/view.test:1177
insert into v2 values (5);
--#
-- source: t/view.test:1180
update v2 set s1 = 0;
--#
-- source: t/view.test:1187
update v2 set s1 = 1;
--#
-- source: t/view.test:1206
create view v1 as select substring_index(t,':',2) as t from t1;
--#
-- source: t/view.test:1207
insert into t1 (t) values ('12:24:10');
--#
-- source: t/view.test:1208
select substring_index(t,':',2) from t1;
--#
-- source: t/view.test:1209
select substring_index(t,':',2) from v1;
--#
-- source: t/view.test:1216
create table t1 (s1 tinyint);
--#
-- source: t/view.test:1230
insert ignore into v1 values (6);
--#
-- source: t/view.test:1232
insert ignore into v1 values (6),(3);
--#
-- source: t/view.test:1245
insert into v1 values (0);
--#
-- source: t/view.test:1248
drop trigger t1_bi;
--#
-- source: t/view.test:1256
create view v1 as select * from t1 where s1 <> 0;
--#
-- source: t/view.test:1276
select concat('|',a,'|'), concat('|',b,'|') from v1;
--#
-- source: t/view.test:1301
create table t1 (a text, b text) ;
--#
-- source: t/view.test:1317
create table t1 (s1 smallint);
--#
-- source: t/view.test:1318
create view v1 as select * from t1 where 20 < (select (s1) from t1);
--#
-- source: t/view.test:1320
insert into v1 values (30);
--#
-- source: t/view.test:1322
create view v3 as select * from t1 where 20 < (select (s1) from v2);
--#
-- source: t/view.test:1324
insert into v3 values (30);
--#
-- source: t/view.test:1325
create view v4 as select * from v2 where 20 < (select (s1) from t1);
--#
-- source: t/view.test:1327
insert into v4 values (30);
--#
-- source: t/view.test:1349
insert into t2 values (1), (3);
--#
-- source: t/view.test:1350
insert into t3 values (1), (2), (4);
--#
-- source: t/view.test:1353
create view v3 (a,b) as select t1.a as a, t2.a as b from t1 left join t2 on (t1.a=t2.a);
--#
-- source: t/view.test:1354
select * from t3 left join v3 on (t3.a = v3.a);
--#
-- source: t/view.test:1356
explain select * from t3 left join v3 on (t3.a = v3.a);
--#
-- source: t/view.test:1358
create view v1 (a) as select a from t1;
--#
-- source: t/view.test:1359
create view v2 (a) as select a from t2;
--#
-- source: t/view.test:1360
create view v4 (a,b) as select v1.a as a, v2.a as b from v1 left join v2 on (v1.a=v2.a);
--#
-- source: t/view.test:1361
select * from t3 left join v4 on (t3.a = v4.a);
--#
-- source: t/view.test:1363
explain select * from t3 left join v4 on (t3.a = v4.a);
--#
-- source: t/view.test:1376
create table t1 (a int, primary key (a), b int);
--#
-- source: t/view.test:1378
insert into t1 values (1,100), (2,200);
--#
-- source: t/view.test:1381
create view v3 (a,b) as select t1.a as a, t2.a as b from t1, t2;
--#
-- source: t/view.test:1382
update v3 set a= 10 where a=1;
--#
-- source: t/view.test:1387
create view v2 (a,b) as select t1.b as a, t2.a as b from t1, t2;
--#
-- source: t/view.test:1391
update v2 set a= 10 where a=200 limit 1;
--#
-- source: t/view.test:1411
drop view v3,v2;
--#
-- source: t/view.test:1417
create table t2 (a int, primary key (a), b int);
--#
-- source: t/view.test:1418
insert into t2 values (1000, 2000);
--#
-- source: t/view.test:1422
insert into v3 values (1,2);
--#
-- source: t/view.test:1424
insert into v3 select * from t2;
--#
-- source: t/view.test:1427
insert into v3(a,b) values (1,2);
--#
-- source: t/view.test:1429
insert into v3(a,b) select * from t2;
--#
-- source: t/view.test:1431
update v3 set a=1,b=2;
--#
-- source: t/view.test:1433
insert into v3(a) values (1);
--#
-- source: t/view.test:1434
insert into v3(b) values (10);
--#
-- source: t/view.test:1435
insert into v3(a) select a from t2;
--#
-- source: t/view.test:1437
insert into v3(b) select b from t2;
--#
-- source: t/view.test:1438
insert into v3(a) values (1) on duplicate key update a=a+10000+VALUES(a);
--#
-- source: t/view.test:1445
delete from v3;
--#
-- source: t/view.test:1447
delete v3,t1 from v3,t1;
--#
-- source: t/view.test:1449
delete t1,v3 from t1,v3;
--#
-- source: t/view.test:1468
drop view v3;
--#
-- source: t/view.test:1475
create view v1 as select f1 from t1;
--#
-- source: t/view.test:1476
select * from v1 where F1 = 1;
--#
-- source: t/view.test:1484
create table t2(c2 int);
--#
-- source: t/view.test:1487
SELECT c1 FROM t1 WHERE c1 IN (SELECT c2 FROM t2);
--#
-- source: t/view.test:1488
SELECT c1 FROM t1 WHERE EXISTS (SELECT c2 FROM t2 WHERE c2 = c1);
--#
-- source: t/view.test:1489
create view v1 as SELECT c1 FROM t1 WHERE c1 IN (SELECT c2 FROM t2);
--#
-- source: t/view.test:1490
create view v2 as SELECT c1 FROM t1 WHERE EXISTS (SELECT c2 FROM t2 WHERE c2 = c1);
--#
-- source: t/view.test:1493
select * from (select c1 from v2) X;
--#
-- source: t/view.test:1500
CREATE TABLE t1 (C1 INT, C2 INT);
--#
-- source: t/view.test:1501
CREATE TABLE t2 (C2 INT);
--#
-- source: t/view.test:1502
CREATE VIEW v1 AS SELECT C2 FROM t2;
--#
-- source: t/view.test:1503
CREATE VIEW v2 AS SELECT C1 FROM t1 LEFT OUTER JOIN v1 USING (C2);
--#
-- source: t/view.test:1511
create table t1 (col1 char(5),col2 int,col3 int);
--#
-- source: t/view.test:1512
insert into t1 values ('one',10,25), ('two',10,50), ('two',10,50), ('one',20,25), ('one',30,25);
--#
-- source: t/view.test:1514
select col1,group_concat(col2,col3) from t1 group by col1;
--#
-- source: t/view.test:1515
select col1,group_concat(col2,col3) from v1 group by col1;
--#
-- source: t/view.test:1522
create table t1 (s1 int, s2 char);
--#
-- source: t/view.test:1523
create view v1 as select s1, s2 from t1;
--#
-- source: t/view.test:1525
select s2 from v1 vq1 where 2 = (select count(*) from v1 vq2 having vq1.s2 = vq2.s2);
--#
-- source: t/view.test:1526
select s2 from v1 vq1 where 2 = (select count(*) aa from v1 vq2 having vq1.s2 = aa);
--#
-- source: t/view.test:1533
CREATE TABLE t1 (a1 int);
--#
-- source: t/view.test:1537
CREATE VIEW v1(a,b) AS SELECT a1,a2 FROM t1 JOIN t2 ON a1=a2 WHERE a1>1;
--#
-- source: t/view.test:1540
CREATE TABLE t3 SELECT * FROM v1;
--#
-- source: t/view.test:1552
create view v1 as select t1.a x, t2.a y from t1 join t2 where t1.a=t2.a;
--#
-- source: t/view.test:1553
insert into t3 select x from v1;
--#
-- source: t/view.test:1554
insert into t2 select x from v1;
--#
-- source: t/view.test:1562
CREATE TABLE t1 (col1 int PRIMARY KEY, col2 varchar(10));
--#
-- source: t/view.test:1563
INSERT INTO t1 VALUES(1,'trudy');
--#
-- source: t/view.test:1564
INSERT INTO t1 VALUES(2,'peter');
--#
-- source: t/view.test:1565
INSERT INTO t1 VALUES(3,'sanja');
--#
-- source: t/view.test:1566
INSERT INTO t1 VALUES(4,'monty');
--#
-- source: t/view.test:1567
INSERT INTO t1 VALUES(5,'david');
--#
-- source: t/view.test:1568
INSERT INTO t1 VALUES(6,'kent');
--#
-- source: t/view.test:1569
INSERT INTO t1 VALUES(7,'carsten');
--#
-- source: t/view.test:1570
INSERT INTO t1 VALUES(8,'ranger');
--#
-- source: t/view.test:1571
INSERT INTO t1 VALUES(10,'matt');
--#
-- source: t/view.test:1572
CREATE TABLE t2 (col1 int, col2 int, col3 char(1));
--#
-- source: t/view.test:1573
INSERT INTO t2 VALUES (1,1,'y');
--#
-- source: t/view.test:1574
INSERT INTO t2 VALUES (1,2,'y');
--#
-- source: t/view.test:1575
INSERT INTO t2 VALUES (2,1,'n');
--#
-- source: t/view.test:1576
INSERT INTO t2 VALUES (3,1,'n');
--#
-- source: t/view.test:1577
INSERT INTO t2 VALUES (4,1,'y');
--#
-- source: t/view.test:1578
INSERT INTO t2 VALUES (4,2,'n');
--#
-- source: t/view.test:1579
INSERT INTO t2 VALUES (4,3,'n');
--#
-- source: t/view.test:1580
INSERT INTO t2 VALUES (6,1,'n');
--#
-- source: t/view.test:1581
INSERT INTO t2 VALUES (8,1,'y');
--#
-- source: t/view.test:1586
SELECT a.col1,a.col2,b.col2,b.col3
  FROM t1 a LEFT JOIN t2 b ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM t2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1592
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v1 a LEFT JOIN t2 b ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM t2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1600
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v2 b RIGHT JOIN v1 a ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM v2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1607
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v2 b RIGHT JOIN v1 a ON a.col1=b.col1
    WHERE a.col1 IN (1,5,9) AND
         (b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM v2 b WHERE b.col1=a.col1));
--#
-- source: t/view.test:1613
CREATE VIEW v3 AS SELECT * FROM t1 WHERE col1 IN (1,5,9);
--#
-- source: t/view.test:1615
SELECT a.col1,a.col2,b.col2,b.col3
  FROM v2 b RIGHT JOIN v3 a ON a.col1=b.col1
    WHERE b.col2 IS NULL OR
          b.col2=(SELECT MAX(col2) FROM v2 b WHERE b.col1=a.col1);
--#
-- source: t/view.test:1627
create table t1 as select 1 A union select 2 union select 3;
--#
-- source: t/view.test:1629
create view v1 as select * from t1 where a in (select * from t2);
--#
-- source: t/view.test:1630
select * from v1 A, v1 B where A.a = B.a;
--#
-- source: t/view.test:1631
create table t3 as select a a,a b from t2;
--#
-- source: t/view.test:1632
create view v2 as select * from t3 where
  a in (select * from t1) or b in (select * from t2);
--#
-- source: t/view.test:1634
select * from v2 A, v2 B where A.a = B.b;
--#
-- source: t/view.test:1644
INSERT INTO t2 VALUES (4), (2);
--#
-- source: t/view.test:1646
CREATE VIEW v1 AS SELECT * FROM t1,t2 WHERE t1.a=t2.b;
--#
-- source: t/view.test:1653
DROP VIEW v2,v1;
--#
-- source: t/view.test:1660
create view v1 as select sum(a) from t1 group by a;
--#
-- source: t/view.test:1662
create procedure p1()
begin
select * from v1;
end//
delimiter ;//
call p1();
call p1();
drop procedure p1;
drop view v1;
drop table t1;




CREATE TABLE t1(a char(2) primary key, b char(2));
CREATE TABLE t2(a char(2), b char(2), index i(a));
INSERT INTO t1 VALUES ('a','1'), ('b','2');
INSERT INTO t2 VALUES ('a','5'), ('a','6'), ('b','5'), ('b','6');
CREATE VIEW v1 AS
  SELECT t1.b as c, t2.b as d FROM t1,t2 WHERE t1.a=t2.a;
SELECT d, c FROM v1 ORDER BY d,c;
DROP VIEW v1;
DROP TABLE t1, t2;



create table t1 (s1 int);
create view  v1 as select sum(distinct s1) from t1;
select * from v1;
drop view v1;
create view  v1 as select avg(distinct s1) from t1;
select * from v1;
drop view v1;
drop table t1;




create view v1 as select cast(1 as decimal);
select * from v1;
drop view v1;




create table t1(f1 int);
create table t2(f2 int);
insert into t1 values(1),(2),(3);
insert into t2 values(1),(2),(3);
create view v1 as select * from t1,t2 where f1=f2;
create table t3 (f1 int, f2 int);
insert into t3 select * from v1 order by 1;
select * from t3;
drop view v1;
drop table t1,t2,t3;





create view v1 as select '\\','\\shazam';
select * from v1;
drop view v1;
create view v1 as select '\'','\shazam';
select * from v1;
drop view v1;

create view v1 as select 'k','K';
select * from v1;
drop view v1;
create table t1 (s1 int);

create view v1 as select s1, 's1' from t1;
select * from v1;
drop view v1;
create view v1 as select 's1', s1 from t1;
select * from v1;
drop view v1;

create view v1 as select 's1', s1, 1 as Name_exp_s1 from t1;
select * from v1;
drop view v1;
create view v1 as select 1 as Name_exp_s1, 's1', s1  from t1;
select * from v1;
drop view v1;

create view v1 as select 1 as s1, 's1', 's1' from t1;
select * from v1;
drop view v1;
create view v1 as select 's1', 's1', 1 as s1 from t1;
select * from v1;
drop view v1;

create view v1 as select s1, 's1', 's1' from t1;
select * from v1;
drop view v1;
create view v1 as select 's1', 's1', s1 from t1;
select * from v1;
drop view v1;


create view v1 as select 1 as s1, 's1', s1 from t1;

create view v1 as select 's1', s1, 1 as s1 from t1;
drop table t1;


create view v1(k, K) as select 1,2;




create view v1 as SELECT TIME_FORMAT(SEC_TO_TIME(3600),'%H:%i') as t;
select * from v1;
drop view v1;




create table t1 (a timestamp default now());
create table t2 (b timestamp default now());
create view v1 as select a,b,t1.a < now() from t1,t2 where t1.a < now();
SHOW CREATE VIEW v1;
drop view v1;
drop table t1, t2;
CREATE TABLE t1 ( a varchar(50) );
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a = CURRENT_USER();
SHOW CREATE VIEW v1;
DROP VIEW v1;
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a = VERSION();
SHOW CREATE VIEW v1;
DROP VIEW v1;
CREATE VIEW v1 AS SELECT * FROM t1 WHERE a = DATABASE();
SHOW CREATE VIEW v1;
DROP VIEW v1;
DROP TABLE t1;




CREATE TABLE t1 (col1 time);
CREATE TABLE t2 (col1 time);
CREATE VIEW v1 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t1;
CREATE VIEW v2 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t2;
CREATE VIEW v3 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t1;
CREATE VIEW v4 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t2;
CREATE VIEW v5 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t1;
CREATE VIEW v6 AS SELECT CONVERT_TZ(col1,'GMT','MET') FROM t2;
DROP TABLE t1;
CHECK TABLE v1, v2, v3, v4, v5, v6;
drop view v1, v2, v3, v4, v5, v6;
drop table t2;

--disable_warnings
drop function if exists f1;
drop function if exists f2;
--enable_warnings
CREATE TABLE t1 (col1 time);
CREATE TABLE t2 (col1 time);
CREATE TABLE t3 (col1 time);
create function f1 () returns int return (select max(col1) from t1);
create function f2 () returns int return (select max(col1) from t2);
CREATE VIEW v1 AS SELECT f1() FROM t3;
CREATE VIEW v2 AS SELECT f2() FROM t3;
CREATE VIEW v3 AS SELECT f1() FROM t3;
CREATE VIEW v4 AS SELECT f2() FROM t3;
CREATE VIEW v5 AS SELECT f1() FROM t3;
CREATE VIEW v6 AS SELECT f2() FROM t3;
drop function f1;
CHECK TABLE v1, v2, v3, v4, v5, v6;
create function f1 () returns int return (select max(col1) from t1);
DROP TABLE t1;
CHECK TABLE v1, v2, v3, v4, v5, v6;
drop function f1;
drop function f2;
drop view v1, v2, v3, v4, v5, v6;
drop table t2,t3;




create table t1 (f1 date);
insert into t1 values ('2005-01-01'),('2005-02-02');
create view v1 as select * from t1;
select * from v1 where f1='2005.02.02';
select * from v1 where '2005.02.02'=f1;
drop view v1;
drop table t1;




CREATE VIEW v1 AS SELECT SUBSTRING_INDEX("dkjhgd:kjhdjh", ":", 1);
SELECT * FROM v1;
drop view v1;




create table t1 (f59 int, f60 int, f61 int);
insert into t1 values (19,41,32);
create view v1 as select f59, f60 from t1 where f59 in
         (select f59 from t1);

update v1 set f60=2345;

update t1 set f60=(select max(f60) from v1);
drop view v1;
drop table t1;




create table t1 (s1 int);
create view v1 as select var_samp(s1) from t1;
show create view v1;
drop view v1;
drop table t1;






CREATE TABLE t1 (col1 INT NOT NULL, col2 INT NOT NULL);
CREATE VIEW v1 (vcol1) AS SELECT col1 FROM t1;
CREATE VIEW v2 (vcol1) AS SELECT col1 FROM t1 WHERE col2 > 2;

INSERT INTO t1 (col1) VALUES(12);

INSERT INTO v1 (vcol1) VALUES(12);

INSERT INTO v2 (vcol1) VALUES(12);
drop view v2,v1;
drop table t1;





create table t1 (f1 int);
insert into t1 values (1);
create view v1 as select f1 from t1;
select f1 as alias from v1;
drop view v1;
drop table t1;






CREATE TABLE t1 (s1 int, s2 int);
INSERT  INTO t1 VALUES (1,2);
CREATE VIEW v1 AS SELECT s2 AS s1, s1 AS s2 FROM t1;
SELECT * FROM v1;
CREATE PROCEDURE p1 () SELECT * FROM v1;
CALL p1();
ALTER VIEW v1 AS SELECT s1 AS s1, s2 AS s2 FROM t1;
CALL p1();
DROP VIEW v1;
CREATE VIEW v1 AS SELECT s2 AS s1, s1 AS s2 FROM t1;
CALL p1();

DROP PROCEDURE p1;
DROP VIEW v1;
DROP TABLE t1;





create table t1 (f1 int, f2 int);
create view v1 as select f1 as f3, f2 as f1 from t1;
insert into t1 values (1,3),(2,1),(3,2);
select * from v1 order by f1;
drop view v1;
drop table t1;





CREATE TABLE t1 (f1 char);
INSERT INTO t1 VALUES ('A');
CREATE VIEW  v1 AS SELECT * FROM t1;

INSERT INTO t1 VALUES('B');
SELECT * FROM v1;
SELECT * FROM t1;

DROP VIEW v1;
DROP TABLE t1;





CREATE TABLE t1 ( bug_table_seq   INTEGER NOT NULL);
CREATE OR REPLACE VIEW v1 AS SELECT * from t1;
DROP PROCEDURE IF EXISTS p1;
delimiter;
--#
-- source: t/view.test:1964
CREATE PROCEDURE p1 ( )
BEGIN
        DO (SELECT  @next := IFNULL(max(bug_table_seq),0) + 1 FROM v1);
        INSERT INTO t1 VALUES (1);
END //
delimiter ;//
CALL p1();
DROP PROCEDURE p1;
DROP VIEW v1;
DROP TABLE t1;





create table t1(f1 datetime);
insert into t1 values('2005.01.01 12:0:0');
create view v1 as select f1, subtime(f1, '1:1:1') as sb from t1;
select * from v1;
drop view v1;
drop table t1;





CREATE TABLE t1 (
  aid int PRIMARY KEY,
  fn varchar(20) NOT NULL,
  ln varchar(20) NOT NULL
);
CREATE TABLE t2 (
  aid int NOT NULL,
  pid int NOT NULL
);
INSERT INTO t1 VALUES(1,'a','b'), (2,'c','d');
INSERT INTO t2 values (1,1), (2,1), (2,2);

CREATE VIEW v1 AS SELECT t1.*,t2.pid FROM t1,t2 WHERE t1.aid = t2.aid;

SELECT pid,GROUP_CONCAT(CONCAT(fn,' ',ln) ORDER BY 1) FROM t1,t2
  WHERE t1.aid = t2.aid GROUP BY pid;
SELECT pid,GROUP_CONCAT(CONCAT(fn,' ',ln) ORDER BY 1) FROM v1 GROUP BY pid;

DROP VIEW v1;
DROP TABLE t1,t2;






CREATE TABLE t1 (id int PRIMARY KEY, f varchar(255));
CREATE VIEW v1 AS SELECT id, f FROM t1 WHERE id <= 2;
INSERT INTO t1 VALUES (2, 'foo2');
INSERT INTO t1 VALUES (1, 'foo1');

--sorted_result
SELECT * FROM v1;
--sorted_result
SELECT * FROM v1;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (pk int PRIMARY KEY, b int);
CREATE TABLE t2 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE TABLE t3 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE TABLE t4 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE TABLE t5 (pk int PRIMARY KEY, fk int, INDEX idx(fk));
CREATE VIEW v1 AS
  SELECT t1.pk as a FROM t1,t2,t3,t4,t5
    WHERE t1.b IS NULL AND
          t1.pk=t2.fk AND t2.pk=t3.fk AND t3.pk=t4.fk AND t4.pk=t5.fk;

SELECT a FROM v1;

DROP VIEW v1;
DROP TABLE t1,t2,t3,t4,t5;





create view v1 as select timestampdiff(day,'1997-01-01 00:00:00','1997-01-02 00:00:00') as f1;
select * from v1;
drop view v1;




create table t1(a int);
create procedure p1() create view v1 as select * from t1;
drop table t1;

call p1();

call p1();
drop procedure p1;





create table t1 (f1 int);
create table t2 (f1 int);
insert into t1 values (1);
insert into t2 values (2);
create view v1 as select * from t1 union select * from t2 union all select * from t2;
select * from v1;
drop view v1;
drop table t1,t2;






CREATE TEMPORARY TABLE t1 (a int);
CREATE FUNCTION f1 () RETURNS int RETURN (SELECT COUNT(*) FROM t1);

CREATE VIEW v1 AS SELECT f1();

DROP FUNCTION f1;
DROP TABLE t1;





--disable_warnings
DROP TABLE IF EXISTS t1;
DROP VIEW  IF EXISTS v1;
--enable_warnings

CREATE TABLE t1 (f4 CHAR(5));
CREATE VIEW v1 AS SELECT * FROM t1;
DESCRIBE v1;

ALTER TABLE t1 CHANGE COLUMN f4 f4x CHAR(5);
--error ER_VIEW_INVALID
DESCRIBE v1;
DROP TABLE t1;
DROP VIEW v1;





create table t1 (f1 char);
create view v1 as select strcmp(f1,'a') from t1;
select * from v1;
drop view v1;
drop table t1;





create table t1 (f1 int, f2 int,f3 int);
insert into t1 values (1,10,20),(2,0,0);
create view v1 as select * from t1;
--source include/turn_off_only_full_group_by.inc
select if(sum(f1)>1,f2,f3) from v1 group by f1;
--source include/restore_sql_mode_after_turn_off_only_full_group_by.inc
drop view v1;
drop table t1;




--disable_warnings
create table t1 (
  r_object_id char(16) NOT NULL,
  group_name varchar(32) NOT NULL
) engine = InnoDB;

create table t2 (
  r_object_id char(16) NOT NULL,
  i_position int(11) NOT NULL,
  users_names varchar(32) default NULL
) Engine = InnoDB;
--enable_warnings

create view v1 as select r_object_id, group_name from t1;
create view v2 as select r_object_id, i_position, users_names from t2;

create unique index r_object_id on t1(r_object_id);
create index group_name on t1(group_name);
create unique index r_object_id_i_position on t2(r_object_id,i_position);
create index users_names on t2(users_names);

insert into t1 values('120001a080000542','tstgroup1');
insert into t2 values('120001a080000542',-1, 'guser01');
insert into t2 values('120001a080000542',-2, 'guser02');

select v1.r_object_id, v2.users_names from v1, v2
where (v1.group_name='tstgroup1') and v2.r_object_id=v1.r_object_id
order by users_names;

drop view v1, v2;
drop table t1, t2;






create table t1 (s1 int);
create view abc as select * from t1 as abc;
drop table t1;
drop view abc;





create table t1(f1 char(1));
create view v1 as select * from t1;
select * from (select f1 as f2 from v1) v where v.f2='a';
drop view v1;
drop table t1;





create view v1 as SELECT CONVERT_TZ('2004-01-01 12:00:00','GMT','MET');
select * from v1;
drop view v1;






CREATE TABLE t1 (date DATE NOT NULL);
INSERT INTO  t1 VALUES ('2005-09-06');

CREATE VIEW v1 AS SELECT DAYNAME(date) FROM t1;
SHOW CREATE VIEW v1;

CREATE VIEW v2 AS SELECT DAYOFWEEK(date) FROM t1;
SHOW CREATE VIEW v2;

CREATE VIEW v3 AS SELECT WEEKDAY(date) FROM t1;
SHOW CREATE VIEW v3;

SELECT DAYNAME('2005-09-06');
SELECT DAYNAME(date) FROM t1;
SELECT * FROM v1;

SELECT DAYOFWEEK('2005-09-06');
SELECT DAYOFWEEK(date) FROM t1;
SELECT * FROM v2;

SELECT WEEKDAY('2005-09-06');
SELECT WEEKDAY(date) FROM t1;
SELECT * FROM v3;

DROP TABLE t1;
DROP VIEW  v1, v2, v3;






CREATE TABLE t1 ( a int, b int );
INSERT INTO t1 VALUES (1,1),(2,2),(3,3);
CREATE VIEW v1 AS SELECT a,b FROM t1;
SELECT t1.a FROM t1 GROUP BY t1.a HAVING a > 1;
SELECT v1.a FROM v1 GROUP BY v1.a HAVING a > 1;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 ( a int, b int );
INSERT INTO t1 VALUES (1,1),(2,2),(3,3);
CREATE VIEW v1 AS SELECT a,b FROM t1;
SELECT t1.a FROM t1 GROUP BY t1.a HAVING t1.a > 1;
SELECT v1.a FROM v1 GROUP BY v1.a HAVING v1.a > 1;
SELECT t_1.a FROM t1 AS t_1 GROUP BY t_1.a HAVING t_1.a IN (1,2,3);
SELECT v_1.a FROM v1 AS v_1 GROUP BY v_1.a HAVING v_1.a IN (1,2,3);

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (a INT, b INT, INDEX(a,b));
CREATE TABLE t2 LIKE t1;
CREATE TABLE t3 (a INT);
INSERT INTO t1 VALUES (1,1),(2,2),(3,3);
INSERT INTO t2 VALUES (1,1),(2,2),(3,3);
INSERT INTO t3 VALUES (1),(2),(3);
ANALYZE TABLE t1,t2,t3;
CREATE VIEW v1 AS SELECT t1.* FROM t1,t2 WHERE t1.a=t2.a AND t1.b=t2.b;
CREATE VIEW v2 AS SELECT t3.* FROM t1,t3 WHERE t1.a=t3.a;
--replace_column 10 
EXPLAIN SELECT t1.* FROM t1 JOIN t2 WHERE t1.a=t2.a AND t1.b=t2.b AND t1.a=1;
--replace_column 10 
EXPLAIN SELECT * FROM v1 WHERE a=1;
--replace_column 10 
EXPLAIN SELECT * FROM v2 WHERE a=1;
DROP VIEW v1,v2;
DROP TABLE t1,t2,t3;





create table t1 (f1 int);
create view v1 as select t1.f1 as '123
456' from t1;
select * from v1;
drop view v1;
drop table t1;




create table t1 (f1 int, f2 int);
insert into t1 values(1,1),(1,2),(1,3);
create view v1 as select f1 ,group_concat(f2 order by f2 asc) from t1 group by f1;
create view v2 as select f1 ,group_concat(f2 order by f2 desc) from t1 group by f1;
select * from v1;
select * from v2;
drop view v1,v2;
drop table t1;





create table t1 (x int, y int);
create table t2 (x int, y int, z int);
create table t3 (x int, y int, z int);
create table t4 (x int, y int, z int);

create view v1 as
select t1.x
from (
  (t1 join t2 on ((t1.y = t2.y)))
  join
  (t3 left join t4 on (t3.y = t4.y) and (t3.z = t4.z))
);

prepare stmt1 from "select count(*) from v1 where x = ?";
set @parm1=1;

execute stmt1 using @parm1;
execute stmt1 using @parm1;
drop view v1;
drop table t1,t2,t3,t4;






CREATE TABLE t1(id INT);
CREATE VIEW v1 AS SELECT id FROM t1;

OPTIMIZE TABLE v1;
ANALYZE TABLE v1;
REPAIR TABLE v1;

DROP TABLE t1;
OPTIMIZE TABLE v1;
ANALYZE TABLE v1;
REPAIR TABLE v1;

DROP VIEW v1;






create definer = current_user() sql security invoker view v1 as select 1;
show create view v1;
drop view v1;

create definer = current_user sql security invoker view v1 as select 1;
show create view v1;
drop view v1;





create table t1 (id INT, primary key(id));
insert into t1 values (1),(2);
analyze table t1;
create view v1 as select * from t1;
--replace_column 10 
explain select id from v1 order by id;
drop view v1;
drop table t1;





create table t1(f1 int, f2 int);
insert into t1 values (null, 10), (null,2);
select f1, sum(f2) from t1 group by f1;
create view v1 as select * from t1;
select f1, sum(f2) from v1 group by f1;
drop view v1;
drop table t1;






--disable_warnings
drop procedure if exists p1;
--enable_warnings
delimiter;
--#
-- source: t/view.test:2399
create procedure p1 () deterministic
begin
create view v1 as select 1;
end;
//
delimiter ;//
call p1();
show create view v1;
drop view v1;
drop procedure p1;





CREATE VIEW v1 AS SELECT 42 AS Meaning;
--disable_warnings
DROP FUNCTION IF EXISTS f1;
--enable_warnings
DELIMITER;
--#
-- source: t/view.test:2419
CREATE FUNCTION f1() RETURNS INTEGER
BEGIN
  DECLARE retn INTEGER;
  SELECT Meaning FROM v1 INTO retn;
  RETURN retn;
END
//
DELIMITER ;//
CREATE VIEW v2 AS SELECT f1();
select * from v2;
drop view v2,v1;
drop function f1;





create table t1 (id numeric, warehouse_id numeric);
create view v1 as select id from t1;
create view v2 as
select t1.warehouse_id, v1.id as receipt_id
from t1, v1 where t1.id = v1.id;

insert into t1 (id, warehouse_id) values(3, 2);
insert into t1 (id, warehouse_id) values(4, 2);
insert into t1 (id, warehouse_id) values(5, 1);

select v2.receipt_id as alias1, v2.receipt_id as alias2 from v2
order by v2.receipt_id;

drop view v2, v1;
drop table t1;






CREATE TABLE t1 (a int PRIMARY KEY, b int);
INSERT INTO t1 VALUES (2,20), (3,10), (1,10), (0,30), (5,10);

ANALYZE TABLE t1;

CREATE VIEW v1 AS SELECT * FROM t1;

SELECT MAX(a) FROM t1;
SELECT MAX(a) FROM v1;

EXPLAIN SELECT MAX(a) FROM t1;
EXPLAIN SELECT MAX(a) FROM v1;

SELECT MIN(a) FROM t1;
SELECT MIN(a) FROM v1;

EXPLAIN SELECT MIN(a) FROM t1;
EXPLAIN SELECT MIN(a) FROM v1;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (x varchar(10));
INSERT INTO t1 VALUES (null), ('foo'), ('bar'), (null);
CREATE VIEW v1 AS SELECT * FROM t1;

SELECT IF(x IS NULL, 'blank', 'not blank') FROM v1 GROUP BY x;
SELECT IF(x IS NULL, 'blank', 'not blank') AS x FROM t1 GROUP BY x;
SELECT IF(x IS NULL, 'blank', 'not blank') AS x FROM v1;
SELECT IF(x IS NULL, 'blank', 'not blank') AS y FROM v1 GROUP BY y;
SELECT IF(x IS NULL, 'blank', 'not blank') AS x FROM v1 GROUP BY x;

DROP VIEW v1;
DROP TABLE t1;






delimiter;
--#
-- source: t/view.test:2503
drop table if exists t1;
drop view if exists v1;
create table t1 (id int);
create view v1 as select * from t1;
drop table t1;
show create view v1;
drop view v1;
//
delimiter ;//





create table t1(f1 int, f2 int);
create view v1 as select ta.f1 as a, tb.f1 as b from t1 ta, t1 tb where ta.f1=tb
.f1 and ta.f2=tb.f2;
insert into t1 values(1,1),(2,2);
create view v2 as select * from v1 where a > 1 with local check option;
select * from v2;
update v2 set b=3 where a=2;
select * from v2;
drop view v2, v1;
drop table t1;






CREATE TABLE t1 (a int);
INSERT INTO t1 VALUES (1), (2);

CREATE VIEW v1 AS SELECT SQRT(a) my_sqrt FROM t1;

SELECT my_sqrt FROM v1 ORDER BY my_sqrt;

DROP VIEW v1;
DROP TABLE t1;






CREATE TABLE t1 (id int PRIMARY KEY);
CREATE TABLE t2 (id int PRIMARY KEY);

INSERT INTO t1 VALUES (1), (3);
INSERT INTO t2 VALUES (1), (2), (3);

CREATE VIEW v2 AS SELECT * FROM t2;

SELECT COUNT(*) FROM t1 LEFT JOIN t2 ON t1.id=t2.id;
SELECT * FROM t1 LEFT JOIN t2 ON t1.id=t2.id;

SELECT COUNT(*) FROM t1 LEFT JOIN v2 ON t1.id=v2.id;

DROP VIEW v2;

DROP TABLE t1, t2;







CREATE TABLE t1 (id int NOT NULL PRIMARY KEY,
                 td date DEFAULT NULL, KEY idx(td));

INSERT INTO t1 VALUES
 (1, '2005-01-01'), (2, '2005-01-02'), (3, '2005-01-02'),
 (4, '2005-01-03'), (5, '2005-01-04'), (6, '2005-01-05'),
 (7, '2005-01-05'), (8, '2005-01-05'), (9, '2005-01-06');

CREATE VIEW v1 AS SELECT * FROM t1;

--disable_warnings
--sorted_result
SELECT * FROM t1 WHERE td BETWEEN CAST('2005.01.02' AS DATE) AND CAST('2005.01.04' AS DATE);
--sorted_result
SELECT * FROM v1 WHERE td BETWEEN CAST('2005.01.02' AS DATE) AND CAST('2005.01.04' AS DATE);
--enable_warnings

DROP VIEW v1;
DROP TABLE t1;






create table t1 (a int);
create view v1 as select * from t1;
create view v2 as select * from v1;
drop table t1;
rename table v2 to t1;

select * from v1;
drop view t1, v1;

create table t1 (a int);
delimiter;
--#
-- source: t/view_alias.test:40
CREATE VIEW v1 AS SELECT '0000000000 1111111111 2222222222 3333333333 4444444444 5555555555';
--#
-- source: t/view_alias.test:47
CREATE VIEW v1 AS SELECT 'c1', 'c2 ', ' c3', ' c4 ';
--#
-- source: t/view_alias.test:54
CREATE VIEW v1 AS SELECT 'c1', 'c2 ', ' c3', ' c4 ', 'Name_exp_2';
--#
-- source: t/view_alias.test:61
CREATE VIEW v1 AS SELECT (SELECT ' c1 ');
--#
-- source: t/view_alias.test:71
CREATE VIEW v1 AS SELECT a FROM t1 WHERE EXISTS (SELECT 1 FROM t2 AS b WHERE b.a = 0);
--#
-- source: t/view_alias.test:78
CREATE VIEW v1 AS SELECT a FROM t1 WHERE EXISTS (SELECT a AS alias FROM t1 GROUP BY alias);
--#
-- source: t/view_alias.test:86
CREATE VIEW v1 AS SELECT a FROM t1 WHERE EXISTS (SELECT '  a   ' AS alias FROM t1 GROUP BY alias);
--#
-- source: t/view_alias_bug32695103.test:25
CREATE VIEW v1 AS
SELECT
  GROUPING(a2345678901234567890123456789012345678901234.a),
  GROUPING(a2345678901234567890123456789012345678901234.a),
  GROUPING(a2345678901234567890123456789012345678901234.a)
FROM t1 AS a2345678901234567890123456789012345678901234
GROUP BY a WITH ROLLUP;
--#
-- source: t/view_alias_bug32695103.test:35
CREATE VIEW v2 AS
SELECT
  GROUPING(a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx.a),
  GROUPING(a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx.a),
  GROUPING(a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx.a)
FROM t1 AS a2345678901234567890123456789012345678901234xxxxxxxxxxxxxxxx
GROUP BY a WITH ROLLUP;
--#
-- source: t/view_debug.test:8
CREATE TABLE test.t1(fld1 INT);
--#
-- source: t/view_debug.test:9
CREATE VIEW test.v1 AS SELECT * FROM test.t1;
--#
-- source: t/view_debug.test:22
DROP VIEW test.v1;
--#
-- source: t/view_debug.test:32
CREATE VIEW v1 AS SELECT 1 FROM DUAL;
--#
-- source: t/view_debug.test:33
CREATE TABLE t1(c INT,d INT,KEY(c));
--#
-- source: t/view_grant.test:10
drop view if exists v1,v2,v3;
--#
-- source: t/view_grant.test:29
create table mysqltest.t2 (a int, b int);
--#
-- source: t/view_grant.test:39
create view v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:44
create or replace view v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:47
create view mysqltest.v2  as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:50
create view v2 as select * from mysqltest.t2;
--#
-- source: t/view_grant.test:70
drop view test.v1;
--#
-- source: t/view_grant.test:79
create view mysqltest.v1 (c,d) as select a+1,b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:83
select c from mysqltest.v1;
--#
-- source: t/view_grant.test:86
select d from mysqltest.v1;
--#
-- source: t/view_grant.test:123
create view mysqltest.v3 (c,d) as select a+1,b+1 from mysqltest.t2;
--#
-- source: t/view_grant.test:126
create view mysqltest.v5 (c,d) as select a+1,b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:136
select c from mysqltest.v2;
--#
-- source: t/view_grant.test:137
select c from mysqltest.v3;
--#
-- source: t/view_grant.test:138
select c from mysqltest.v4;
--#
-- source: t/view_grant.test:140
select c from mysqltest.v5;
--#
-- source: t/view_grant.test:146
explain select c from mysqltest.v1;
--#
-- source: t/view_grant.test:150
explain select c from mysqltest.v2;
--#
-- source: t/view_grant.test:154
explain select c from mysqltest.v3;
--#
-- source: t/view_grant.test:158
explain select c from mysqltest.v4;
--#
-- source: t/view_grant.test:162
explain select c from mysqltest.v5;
--#
-- source: t/view_grant.test:234
create table mysqltest.t1 (a int, b int, primary key(a));
--#
-- source: t/view_grant.test:235
insert into mysqltest.t1 values (10,2), (20,3), (30,4), (40,5), (50,10);
--#
-- source: t/view_grant.test:236
create table mysqltest.t2 (x int);
--#
-- source: t/view_grant.test:237
insert into mysqltest.t2 values (3), (4), (5), (6);
--#
-- source: t/view_grant.test:238
create view mysqltest.v1 (a,c) as select a, b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:239
create view mysqltest.v2 (a,c) as select a, b from mysqltest.t1;
--#
-- source: t/view_grant.test:240
create view mysqltest.v3 (a,c) as select a, b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:249
update t2,v1 set v1.a=v1.a+v1.c where t2.x=v1.c;
--#
-- source: t/view_grant.test:254
update t2,v2 set v2.a=v2.a+v2.c where t2.x=v2.c;
--#
-- source: t/view_grant.test:260
update t2,v2 set v2.c=v2.a+v2.c where t2.x=v2.c;
--#
-- source: t/view_grant.test:262
update v2 set c=a+c;
--#
-- source: t/view_grant.test:265
update t2,v3 set v3.a=v3.a+v3.c where t2.x=v3.c;
--#
-- source: t/view_grant.test:267
update v3 set a=a+c;
--#
-- source: t/view_grant.test:281
insert into mysqltest.t1 values (1,2), (2,3), (3,4), (4,5), (5,10);
--#
-- source: t/view_grant.test:285
create view mysqltest.v2 (a,c) as select a, b+1 from mysqltest.t1;
--#
-- source: t/view_grant.test:295
delete v1 from t2,v1 where t2.x=v1.c;
--#
-- source: t/view_grant.test:299
delete v2 from t2,v2 where t2.x=v2.c;
--#
-- source: t/view_grant.test:315
insert into mysqltest.t1 values (1,2), (2,3);
--#
-- source: t/view_grant.test:316
create table mysqltest.t2 (x int, y int);
--#
-- source: t/view_grant.test:317
insert into mysqltest.t2 values (3,4);
--#
-- source: t/view_grant.test:318
create view mysqltest.v1 (a,c) as select a, b from mysqltest.t1;
--#
-- source: t/view_grant.test:327
insert into v1 values (5,6);
--#
-- source: t/view_grant.test:329
insert into v1 select x,y from t2;
--#
-- source: t/view_grant.test:333
insert into v2 values (5,6);
--#
-- source: t/view_grant.test:335
insert into v2 select x,y from t2;
--#
-- source: t/view_grant.test:358
create view v2 as select b from mysqltest.t2;
--#
-- source: t/view_grant.test:361
create view mysqltest.v1 as select * from mysqltest.t1;
--#
-- source: t/view_grant.test:364
create view v3 as select a from mysqltest.t2;
--#
-- source: t/view_grant.test:368
create table mysqltest.v3 (b int);
--#
-- source: t/view_grant.test:370
drop table mysqltest.v3;
--#
-- source: t/view_grant.test:372
create view mysqltest.v3 as select b from mysqltest.t2;
--#
-- source: t/view_grant.test:377
drop view mysqltest.v3;
--#
-- source: t/view_grant.test:384
create view v4 as select b+1 from mysqltest.t2;
--#
-- source: t/view_grant.test:400
drop view v1,v2,v4;
--#
-- source: t/view_grant.test:407
create table mysqltest.t1 (a int);
--#
-- source: t/view_grant.test:457
create function f2 () returns int begin declare v int; select s1 from t2
into v; return v; end//
delimiter ;//
create algorithm=TEMPTABLE view v1 as select f2() from t1;
create algorithm=MERGE view v2 as select f2() from t1;
create algorithm=TEMPTABLE SQL SECURITY INVOKER view v3 as select f2() from t1;
create algorithm=MERGE SQL SECURITY INVOKER view v4 as select f2() from t1;
create SQL SECURITY INVOKER view v5 as select * from v4;
grant select on v1 to mysqltest_1@localhost;
grant select on v2 to mysqltest_1@localhost;
grant select on v3 to mysqltest_1@localhost;
grant select on v4 to mysqltest_1@localhost;
grant select on v5 to mysqltest_1@localhost;

connection user1;
use mysqltest;
select * from v1;
select * from v2;
--error ER_VIEW_INVALID
select * from v3;
--error ER_VIEW_INVALID
select * from v4;
--error ER_VIEW_INVALID
select * from v5;
use test;

connection root;
drop view v1, v2, v3, v4, v5;
drop function f2;
drop table t1, t2;
use test;
REVOKE ALL PRIVILEGES, GRANT OPTION FROM mysqltest_1@localhost;
drop database mysqltest;






connection root;
create database mysqltest;

use mysqltest;
create table t1 (a int);
insert into t1 values (1);
create table t2 (s1 int);
delimiter;
--#
-- source: t/view_myisam.test:14
create table t1 (a int, b char(10)) charset latin1 engine=Myisam;
--#
-- source: t/view_myisam.test:23
select * from v1 order by a,b;
--#
-- source: t/view_myisam.test:33
create table t1 (a int, primary key (a), b int) engine=myisam;
--#
-- source: t/view_myisam.test:34
create table t2 (a int, primary key (a), b int) engine=myisam;
--#
-- source: t/view_myisam.test:54
select * from t1 ;
--#
-- source: t/view_myisam.test:80
select * from v3 ;
--#
-- source: t/view_myisam.test:92
DROP TABLE IF EXISTS t1, t2, t3, table_broken;
--#
-- source: t/view_myisam.test:93
DROP VIEW IF EXISTS view_broken;
--#
-- source: t/view_myisam.test:125
CREATE VIEW view_broken AS SELECT * FROM t1, t2, t3;
--#
-- source: t/view_myisam.test:129
CREATE TABLE table_broken AS SELECT * FROM t1, t2, t3;
--#
-- source: t/view_myisam.test:136
CREATE TABLE t3(c INT);
--#
-- source: t/view_myisam.test:137
CREATE TABLE t4(d INT);
--#
-- source: t/wait_for_disk_space.test:22
CREATE TABLE t1 (c1 INT, c2 LONGTEXT) ENGINE=MyISAM;
--#
-- source: t/wait_for_disk_space.test:23
INSERT INTO t1 VALUES (1, REPEAT("a", 8192));
--#
-- source: t/wait_for_disk_space.test:24
INSERT INTO t1 VALUES (2, REPEAT("b", 8192));
--#
-- source: t/wait_for_disk_space.test:25
INSERT INTO t1 VALUES (3, REPEAT("c", 8192));
--#
-- source: t/wait_timeout.test:70
SELECT 3;
--#
-- source: t/wait_timeout.test:187
SELECT "Check that we don't reconnect with reconnection disabled.";
--#
-- source: t/wait_timeout.test:197
SELECT COUNT(*) > 0 AS EXPECTED_LOG_MESSAGE_FOUND
FROM performance_schema.error_log
WHERE ERROR_CODE = 'MY-015123';
--#
-- source: t/warnings.test:20
create table t2(a int) default charset qwerty;
--#
-- source: t/warnings.test:28
insert ignore into t1 values ("hej");
--#
-- source: t/warnings.test:41
drop table if exists not_exists_table;
--#
-- source: t/warnings.test:46
create table if not exists t1(id int);
--#
-- source: t/warnings.test:55
create table t1(a tinyint, b int not null, c date, d char(5));
--#
-- source: t/warnings.test:67
create table t1(a tinyint NOT NULL, b tinyint unsigned, c char(5));
--#
-- source: t/warnings.test:68
insert ignore into t1 values(NULL,100,'mysql'),(10,-1,'mysql ab'),(500,256,'open source'),(20,NULL,'test');
--#
-- source: t/warnings.test:72
alter table t1 add d char(2);
--#
-- source: t/warnings.test:73
update ignore t1 set a=NULL where a=10;
--#
-- source: t/warnings.test:76
update ignore t1 set c='mysql ab' where c='test';
--#
-- source: t/warnings.test:77
update ignore t1 set d=c;
--#
-- source: t/warnings.test:78
create table t2(a tinyint NOT NULL, b char(3));
--#
-- source: t/warnings.test:79
insert ignore into t2 select b,c from t1;
--#
-- source: t/warnings.test:80
insert ignore into t2(b) values('mysqlab');
--#
-- source: t/warnings.test:90
create table t1(a char(10));
--#
-- source: t/warnings.test:99
alter table t1 add b char;
--#
-- source: t/warnings.test:101
update ignore t1 set b=a;
--#
-- source: t/warnings.test:109
update ignore t1 set b='hi';
--#
-- source: t/warnings.test:127
update ignore t1 set a='abc';
--#
-- source: t/warnings.test:139
select * from t1 limit 1, 0;
--#
-- source: t/warnings.test:140
select * from t1 limit 0, 0;
--#
-- source: t/warnings.test:149
CREATE TABLE t1( f1 CHAR(20) );
--#
-- source: t/warnings.test:150
CREATE TABLE t2( f1 CHAR(20), f2 CHAR(25) );
--#
-- source: t/warnings.test:151
CREATE TABLE t3( f1 CHAR(20), f2 CHAR(25), f3 DATE );
--#
-- source: t/warnings.test:153
INSERT INTO t1 VALUES ( 'a`' );
--#
-- source: t/warnings.test:154
INSERT INTO t2 VALUES ( 'a`', 'a`' );
--#
-- source: t/warnings.test:155
INSERT INTO t3 VALUES ( 'a`', 'a`', '1000-01-1' );
--#
-- source: t/warnings.test:162
CREATE PROCEDURE sp1()
BEGIN
   DECLARE x NUMERIC ZEROFILL;
   SELECT f1 INTO x FROM t1 LIMIT 1;
END//
CREATE PROCEDURE sp2()
BEGIN
   DECLARE x NUMERIC ZEROFILL;
   SELECT f1 INTO x FROM t2 LIMIT 1;
END//
CREATE PROCEDURE sp3()
BEGIN
   DECLARE x NUMERIC ZEROFILL;
   SELECT f1 INTO x FROM t3 LIMIT 1;
END//
delimiter ;//
CALL sp1();
CALL sp2();
CALL sp3();

DROP PROCEDURE IF EXISTS sp1;
delimiter;
--#
-- source: t/warnings.test:184
CREATE PROCEDURE sp1()
BEGIN
declare x numeric unsigned zerofill;
SELECT f1 into x from t2 limit 1;
END//
delimiter ;//
CALL sp1();
DROP TABLE t1;
DROP TABLE t2;
DROP TABLE t3;
DROP PROCEDURE sp1;
DROP PROCEDURE sp2;
DROP PROCEDURE sp3;
SET sql_mode = default;





create table t1 (c_char char(255), c_varchar varchar(255), c_tinytext tinytext);
create table t2 (c_tinyblob tinyblob); 
set @c = repeat(' ', 256);
set @q = repeat('q', 256);

set sql_mode = '';

insert into t1 values(@c, @c, @c);
insert into t2 values(@c);
insert into t1 values(@q, @q, @q);
insert into t2 values(@q);

set sql_mode = 'traditional';

insert into t1 values(@c, @c, @c);
--error 1406
insert into t2 values(@c);
--error 1406
insert into t1 values(@q, NULL, NULL);
--error 1406
insert into t1 values(NULL, @q, NULL);
--error 1406
insert into t1 values(NULL, NULL, @q);
--error 1406
insert into t2 values(@q);

drop table t1, t2;




--error ER_BAD_TABLE_ERROR
DROP TABLE t1;
SHOW ERRORS;

--echo End of 5.0 tests





--echo
--echo 
--echo

--disable_warnings
DROP TABLE IF EXISTS t1;
DROP FUNCTION IF EXISTS f1;
--enable_warnings

CREATE TABLE t1(a INT UNIQUE);

delimiter |;

CREATE FUNCTION f1(x INT) RETURNS INT
BEGIN
  INSERT INTO t1 VALUES(x);
  INSERT INTO t1 VALUES(x);
  RETURN x;
END|

delimiter ;|

--echo

--error ER_DUP_ENTRY
SHOW TABLES WHERE f1(11) = 11;

--echo

SHOW WARNINGS;

--echo

DROP TABLE t1;
DROP FUNCTION f1;
--#
-- source: t/warnings_engine_disabled.test:16
create table t1 (id int) engine=FEDERATED;
--#
-- source: t/warnings_engine_disabled.test:25
SELECT ENGINE, SUPPORT FROM INFORMATION_SCHEMA.ENGINES WHERE ENGINE='FEDERATED';
--#
-- source: t/warnings_engine_disabled.test:26
SELECT PLUGIN_NAME, PLUGIN_STATUS FROM INFORMATION_SCHEMA.PLUGINS WHERE
PLUGIN_NAME='FEDERATED';
--#
-- source: t/window_functions.test:13
select group_concat('3') over ();
--#
-- source: t/window_functions.test:16
CREATE TABLE t(i INT, j INT);
--#
-- source: t/window_functions.test:17
INSERT INTO t VALUES (1,1);
--#
-- source: t/window_functions.test:18
INSERT INTO t VALUES (1,4);
--#
-- source: t/window_functions.test:19
INSERT INTO t VALUES (1,2);
--#
-- source: t/window_functions.test:24
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:25
SELECT i, j, SUM(i+j) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) foo FROM t;
--#
-- source: t/window_functions.test:26
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions.test:27
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions.test:32
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY NULL DESC;
--#
-- source: t/window_functions.test:43
SELECT i, j, SUM(i+j) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC LIMIT 3;
--#
-- source: t/window_functions.test:45
CREATE TABLE t1 (i INT) ;
--#
-- source: t/window_functions.test:46
INSERT INTO t1 (i) VALUES (1);
--#
-- source: t/window_functions.test:47
INSERT INTO t1 (i) VALUES (2);
--#
-- source: t/window_functions.test:48
INSERT INTO t1 (i) VALUES (3);
--#
-- source: t/window_functions.test:49
INSERT INTO t1 (i) VALUES (4);
--#
-- source: t/window_functions.test:50
INSERT INTO t1 (i) VALUES (5);
--#
-- source: t/window_functions.test:51
SELECT i, SUM(i) OVER (ORDER BY i ROWS BETWEEN 2 PRECEDING AND 2 FOLLOWING) FROM t1 LIMIT 3;
--#
-- source: t/window_functions.test:57
SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:58
SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions.test:59
SELECT i, j, SUM(i+j) OVER (ORDER BY j ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions.test:61
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:63
SELECT i, j, SUM(i+j) OVER (ORDER BY jj DESC ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:66
CREATE VIEW v AS
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t;
--#
-- source: t/window_functions.test:72
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo;
--#
-- source: t/window_functions.test:73
SELECT i, j, SUM(i+j) OVER (ORDER BY j DESC ROWS UNBOUNDED PRECEDING) foo FROM t ORDER BY foo DESC;
--#
-- source: t/window_functions.test:79
SELECT SUM(i) OVER () FROM t;
--#
-- source: t/window_functions.test:84
CREATE TABLE t(i INT, j INT, k INT);
--#
-- source: t/window_functions.test:85
INSERT INTO t VALUES (1,1,1);
--#
-- source: t/window_functions.test:86
INSERT INTO t VALUES (1,4,1);
--#
-- source: t/window_functions.test:87
INSERT INTO t VALUES (1,2,1);
--#
-- source: t/window_functions.test:89
INSERT INTO t VALUES (1,1,2);
--#
-- source: t/window_functions.test:90
INSERT INTO t VALUES (1,4,2);
--#
-- source: t/window_functions.test:91
INSERT INTO t VALUES (1,2,2);
--#
-- source: t/window_functions.test:93
INSERT INTO t VALUES (1,1,3);
--#
-- source: t/window_functions.test:94
INSERT INTO t VALUES (1,4,3);
--#
-- source: t/window_functions.test:95
INSERT INTO t VALUES (1,2,3);
--#
-- source: t/window_functions.test:97
INSERT INTO t VALUES (1,1,4);
--#
-- source: t/window_functions.test:98
INSERT INTO t VALUES (1,4,4);
--#
-- source: t/window_functions.test:99
INSERT INTO t VALUES (1,2,4);
--#
-- source: t/window_functions.test:107
CREATE TABLE tb(a INT, b INT);
--#
-- source: t/window_functions.test:110
SELECT a, SUM(b) FROM tb GROUP BY a;
--#
-- source: t/window_functions.test:117
SELECT a, SUM(b) OVER () FROM tb GROUP BY a;
--#
-- source: t/window_functions.test:120
SELECT k, SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t;
--#
-- source: t/window_functions.test:121
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:122
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t GROUP BY (k) ORDER BY wf DESC;
--#
-- source: t/window_functions.test:124
SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:125
SELECT k, AVG(DISTINCT j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:126
SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k+1) OVER (ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:127
SELECT k, GROUP_CONCAT(j ORDER BY j), SUM(k+1) OVER (ORDER BY k DESC ROWS UNBOUNDED PRECEDING) foo FROM t GROUP BY (k);
--#
-- source: t/window_functions.test:130
SELECT i/SUM(j) OVER (PARTITION BY k) AS x FROM t GROUP BY x;
--#
-- source: t/window_functions.test:132
SELECT i/SUM(j) OVER (PARTITION BY kk) AS x FROM t;
--#
-- source: t/window_functions.test:134
SELECT i/SUM(j) OVER (PARTITION BY 1) AS x FROM t;
--#
-- source: t/window_functions.test:136
CREATE TABLE t1 (id INTEGER, sex CHAR(1));
--#
-- source: t/window_functions.test:137
INSERT INTO t1 VALUES (1, 'M');
--#
-- source: t/window_functions.test:138
INSERT INTO t1 VALUES (2, 'F');
--#
-- source: t/window_functions.test:139
INSERT INTO t1 VALUES (3, 'F');
--#
-- source: t/window_functions.test:140
INSERT INTO t1 VALUES (4, 'F');
--#
-- source: t/window_functions.test:141
INSERT INTO t1 VALUES (5, 'M');
--#
-- source: t/window_functions.test:142
INSERT INTO t1 VALUES (10, NULL);
--#
-- source: t/window_functions.test:143
INSERT INTO t1 VALUES (11, NULL);
--#
-- source: t/window_functions.test:145
CREATE TABLE ss(c CHAR(1));
--#
-- source: t/window_functions.test:146
INSERT INTO ss VALUES ('M');
--#
-- source: t/window_functions.test:149
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex
    WINDOW w AS () ORDER BY sex DESC;
--#
-- source: t/window_functions.test:152
SELECT sex, AVG(id), SUM(AVG(id)) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:170
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex HAVING sex='M' OR sex IS NULL
    WINDOW w AS () ORDER BY sex DESC;
--#
-- source: t/window_functions.test:174
SELECT sex, AVG(id), SUM(AVG(id)) OVER w FROM t1
    GROUP BY sex HAVING sex='M' OR sex='F' OR sex IS NULL
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:179
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex IS NULL
    WINDOW w AS () ORDER BY sex DESC;
--#
-- source: t/window_functions.test:183
SELECT sex, AVG(id), SUM(AVG(id)) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:189
SELECT sex, AVG(id), NTILE(2) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ORDER BY sex) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:193
SELECT sex, AVG(id), SUM(AVG(id)) OVER w, NTILE(2) OVER w FROM t1
    GROUP BY sex
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:199
SELECT sex, AVG(id), NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex IS NULL
    WINDOW w AS (ORDER BY sex) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:202
SELECT sex, AVG(id), SUM(AVG(id)) OVER w, NTILE(2) OVER w FROM t1
    GROUP BY sex HAVING sex=(SELECT c FROM ss LIMIT 1) OR sex='F' OR sex IS NULL
    WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING) ORDER BY sex DESC;
--#
-- source: t/window_functions.test:208
SELECT sex, NTILE(2) OVER w, SUM(ASCII(sex)) OVER w s FROM t1
   HAVING sex=(SELECT c FROM ss LIMIT 1)
   WINDOW w AS (ORDER BY sex ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:222
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
  GROUP BY (k) WITH ROLLUP;
--#
-- source: t/window_functions.test:224
SELECT    MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
  GROUP BY (k) WITH ROLLUP;
--#
-- source: t/window_functions.test:227
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
GROUP BY (k) WITH ROLLUP ORDER BY wf DESC;
--#
-- source: t/window_functions.test:230
SELECT k, MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
GROUP BY k,j WITH ROLLUP;
--#
-- source: t/window_functions.test:232
SELECT    MIN(i), SUM(j), SUM(k) OVER (ROWS UNBOUNDED PRECEDING) wf FROM t
GROUP BY k,j WITH ROLLUP;
--#
-- source: t/window_functions.test:240
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
GROUP BY sex WITH ROLLUP WINDOW w AS ();
--#
-- source: t/window_functions.test:242
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
GROUP BY sex WITH ROLLUP HAVING sex='M' OR sex IS NULL
WINDOW w AS ();
--#
-- source: t/window_functions.test:246
SELECT sex, AVG(id) FROM t1
   GROUP BY sex WITH ROLLUP
   HAVING (sex='M' OR sex IS NULL) AND AVG(id)=3.0
   ORDER BY GROUPING(sex), sex;
--#
-- source: t/window_functions.test:251
SELECT sex, AVG(id), ROW_NUMBER() OVER w FROM t1
   GROUP BY sex WITH ROLLUP
   HAVING (sex='M' OR sex IS NULL) AND AVG(id)=3.0
   WINDOW w AS ();
--#
-- source: t/window_functions.test:259
SELECT id, FIRST_VALUE(id) OVER w first, LAST_VALUE(id) OVER w last, sex FROM t1
   WINDOW w AS (PARTITION BY sex
                ORDER BY id ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:263
SELECT id, FIRST_VALUE(id) OVER w first, LAST_VALUE(id) OVER w last, sex FROM t1
   WINDOW w AS (PARTITION BY sex
                ORDER BY id RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:273
SELECT (SELECT SUM(t_b.a) OVER () FROM t_b WHERE t_b.a = t_a.a) aa, b FROM t_a GROUP BY aa, b;
--#
-- source: t/window_functions.test:291
SELECT sex, COUNT(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING and 2 PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:293
CREATE TABLE t_time(t TIME, ts TIMESTAMP);
--#
-- source: t/window_functions.test:294
INSERT INTO t_time VALUES ('12:30', '2016-07-05 08:30:42');
--#
-- source: t/window_functions.test:296
SELECT t, FIRST_VALUE(t) OVER (ORDER BY t ) FROM t_time;
--#
-- source: t/window_functions.test:388
DROP TABLE t, t1, ss, t_time;
--#
-- source: t/window_functions.test:399
CREATE TABLE t2 (user_id INTEGER NOT NULL, date DATE);
--#
-- source: t/window_functions.test:400
INSERT INTO t2 VALUES (1, '2002-06-09');
--#
-- source: t/window_functions.test:401
INSERT INTO t2 VALUES (2, '2002-06-09');
--#
-- source: t/window_functions.test:403
INSERT INTO t2 VALUES (3, '2002-06-09');
--#
-- source: t/window_functions.test:404
INSERT INTO t2 VALUES (4, '2002-06-09');
--#
-- source: t/window_functions.test:406
INSERT INTO t2 VALUES (5, '2002-06-09');
--#
-- source: t/window_functions.test:408
SELECT RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions.test:409
SELECT DENSE_RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions.test:410
SELECT PERCENT_RANK() OVER (ORDER BY user_id) r FROM t2;
--#
-- source: t/window_functions.test:411
SELECT CUME_DIST() OVER (ORDER BY user_id) cd FROM t2;
--#
-- source: t/window_functions.test:414
SELECT RANK() OVER () r FROM t2;
--#
-- source: t/window_functions.test:415
SELECT DENSE_RANK() OVER () r FROM t2;
--#
-- source: t/window_functions.test:416
SELECT PERCENT_RANK() OVER () r FROM t2;
--#
-- source: t/window_functions.test:417
SELECT CUME_DIST() OVER () cd FROM t2;
--#
-- source: t/window_functions.test:419
SELECT sex, SUM(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY uids;
--#
-- source: t/window_functions.test:423
SELECT id, sex, RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:424
SELECT id, sex, DENSE_RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:425
SELECT id, sex, PERCENT_RANK() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:426
SELECT id, sex, CUME_DIST() OVER (ORDER BY sex) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:429
SELECT sex, RANK() OVER (ORDER BY sex DESC) `rank`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:431
SELECT sex, PERCENT_RANK() OVER (ORDER BY sex DESC) `rank`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:433
SELECT sex, CUME_DIST() OVER (ORDER BY sex DESC) `cume_dist`, AVG(DISTINCT id) AS uids FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:437
SELECT  sex, AVG(id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions.test:440
SELECT  sex, AVG(id) AS uids, PERCENT_RANK() OVER w `p_rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions.test:443
SELECT  sex, AVG(id) AS uids, CUME_DIST() OVER w `c_dist` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id));
--#
-- source: t/window_functions.test:448
SELECT  sex, AVG(DISTINCT id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:451
SELECT  sex, AVG(DISTINCT id) AS uids, PERCENT_RANK() OVER w `p_rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:454
SELECT  sex, AVG(DISTINCT id) AS uids, CUME_DIST() OVER w `c_dist` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(DISTINCT id) DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:459
SELECT  sex, AVG(id) AS uids, RANK() OVER w `rank` FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id) DESC)
   ORDER BY `rank` DESC;
--#
-- source: t/window_functions.test:464
SELECT  sex, AVG(id) AS uids, PERCENT_RANK() OVER w `p_rank`, CUME_DIST() OVER w `c_dist`
   FROM t1 u, t2
   WHERE t2.user_id = u.id GROUP BY sex
   WINDOW w AS (ORDER BY AVG(id) DESC)
   ORDER BY `p_rank` DESC;
--#
-- source: t/window_functions.test:474
SELECT id, sex, RANK() OVER w, DENSE_RANK() OVER w FROM t1
   WINDOW w AS (ORDER BY sex) ORDER BY id;
--#
-- source: t/window_functions.test:476
SELECT id, sex, PERCENT_RANK() OVER w, CUME_DIST() OVER w FROM t1
   WINDOW w AS (ORDER BY sex) ORDER BY id;
--#
-- source: t/window_functions.test:478
SELECT id, sex, RANK() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:479
SELECT id, sex, PERCENT_RANK() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:480
SELECT id, sex, CUME_DIST() OVER (ORDER BY sex DESC) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:486
SELECT id value,
       SUM(id) OVER (ROWS UNBOUNDED PRECEDING)
       FROM t1 u LEFT JOIN t2 ON t2.user_id = u.id;
--#
-- source: t/window_functions.test:491
SELECT AVG(id) average,
       SUM(AVG(id)) OVER (ORDER BY sex DESC ROWS UNBOUNDED PRECEDING)
       FROM t1 u, t2 WHERE t2.user_id = u.id GROUP BY sex;
--#
-- source: t/window_functions.test:498
SELECT sex, AVG(id), RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:500
SELECT sex, PERCENT_RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:501
SELECT sex, CUME_DIST() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:502
SELECT sex, RANK() OVER (ORDER BY AVG(id) DESC) FROM t1 GROUP BY sex ORDER BY sex;
--#
-- source: t/window_functions.test:508
SELECT          RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:509
SELECT          PERCENT_RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:510
SELECT          CUME_DIST() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:511
SELECT AVG(id), RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:512
SELECT AVG(id), PERCENT_RANK() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:513
SELECT AVG(id), CUME_DIST() OVER (ORDER BY AVG(id)) FROM t1;
--#
-- source: t/window_functions.test:514
SELECT AVG(id), SUM(AVG(id)) OVER (ORDER BY AVG(id) ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:517
SELECT sex, id, RANK() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions.test:518
SELECT sex, id, PERCENT_RANK() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions.test:519
SELECT sex, id, CUME_DIST() OVER (PARTITION BY sex ORDER BY id DESC) FROM t1;
--#
-- source: t/window_functions.test:520
SELECT sex, id, RANK() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions.test:521
SELECT sex, id, PERCENT_RANK() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions.test:522
SELECT sex, id, CUME_DIST() OVER (PARTITION BY sex ORDER BY id ASC) FROM t1;
--#
-- source: t/window_functions.test:525
SELECT sex, id, SUM(id) OVER w summ, RANK() OVER w `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:527
SELECT sex, id, SUM(id) OVER w summ, PERCENT_RANK() OVER w `p_rank`,
       CUME_DIST() OVER w `c_dist` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:530
SELECT sex, id, SUM(id) OVER w summ, RANK() OVER w `rank` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING) ORDER BY summ;
--#
-- source: t/window_functions.test:532
SELECT sex, id, SUM(id) OVER w summ, PERCENT_RANK() OVER w `p_rank`,
       CUME_DIST() OVER w `c_dist` FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ASC ROWS UNBOUNDED PRECEDING) ORDER BY summ;
--#
-- source: t/window_functions.test:540
SELECT  sex, AVG(DISTINCT id),
             RANK() OVER w `uids`
    FROM t1 u, t2 WHERE t2.user_id = u.id GROUP BY sex
    WINDOW w AS (ORDER BY uids DESC) ORDER BY sex;
--#
-- source: t/window_functions.test:546
SELECT  sex, AVG(DISTINCT id),
             RANK() OVER (ORDER BY uids DESC) `uids`
    FROM t1 u, t2 WHERE t2.user_id = u.id
    GROUP BY sex  ORDER BY sex;
--#
-- source: t/window_functions.test:552
CREATE TABLE t(d decimal(10,2), date DATE);
--#
-- source: t/window_functions.test:554
INSERT INTO t values (10.4, '2002-06-09');
--#
-- source: t/window_functions.test:555
INSERT INTO t values (20.5, '2002-06-09');
--#
-- source: t/window_functions.test:556
INSERT INTO t values (10.4, '2002-06-10');
--#
-- source: t/window_functions.test:557
INSERT INTO t values (3,    '2002-06-09');
--#
-- source: t/window_functions.test:558
INSERT INTO t values (40.2, '2015-08-01');
--#
-- source: t/window_functions.test:559
INSERT INTO t values (40.2, '2002-06-09');
--#
-- source: t/window_functions.test:560
INSERT INTO t values (5,    '2015-08-01');
--#
-- source: t/window_functions.test:562
SELECT * FROM (SELECT  RANK() OVER (ORDER BY d) AS `rank`, d, date FROM t) alias ORDER BY `rank`, d, date;
--#
-- source: t/window_functions.test:563
SELECT * FROM (SELECT  PERCENT_RANK() OVER (ORDER BY d) AS `p_rank`, d, date FROM t) alias ORDER BY `p_rank`, d, date;
--#
-- source: t/window_functions.test:564
SELECT * FROM (SELECT  CUME_DIST() OVER (ORDER BY d) AS `c_dist`, d, date FROM t) alias ORDER BY `c_dist`, d, date;
--#
-- source: t/window_functions.test:565
SELECT * FROM (SELECT RANK() OVER (ORDER BY date) AS `rank`, date, d FROM t) alias ORDER BY `rank`, d DESC;
--#
-- source: t/window_functions.test:566
SELECT * FROM (SELECT PERCENT_RANK() OVER (ORDER BY date) AS `p_rank`, date, d FROM t) alias ORDER BY `p_rank`, d DESC;
--#
-- source: t/window_functions.test:567
SELECT * FROM (SELECT CUME_DIST() OVER (ORDER BY date) AS `c_dist`, date, d FROM t) alias ORDER BY `c_dist`, d DESC;
--#
-- source: t/window_functions.test:573
INSERT INTO t VALUES (1,NULL);
--#
-- source: t/window_functions.test:578
INSERT INTO t VALUES (2,1);
--#
-- source: t/window_functions.test:579
INSERT INTO t VALUES (2,2);
--#
-- source: t/window_functions.test:580
INSERT INTO t VALUES (2,NULL);
--#
-- source: t/window_functions.test:582
SELECT i, j, SUM(j) OVER (PARTITION BY i  ORDER BY j ROWS UNBOUNDED PRECEDING) FROM t;
--#
-- source: t/window_functions.test:584
SELECT SUM(id), SUM(SUM(id)) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions.test:586
SELECT id, SUM(SUM(id)) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions.test:588
SELECT SUM(id) OVER (ORDER BY sex ROWS UNBOUNDED PRECEDING) FROM t1,t2 WHERE t1.id=t2.user_id GROUP BY sex;
--#
-- source: t/window_functions.test:590
SELECT RANK() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:591
SELECT PERCENT_RANK() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:592
SELECT CUME_DIST() OVER w FROM t1,t2 WHERE t1.id=t2.user_id WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:593
SELECT RANK() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:594
SELECT PERCENT_RANK() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:595
SELECT CUME_DIST() OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:599
SELECT NTH_VALUE(id, id) OVER w FROM (SELECT * FROM t1,t2 WHERE t1.id=t2.user_id) t WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:605
SELECT  SUM(id) OVER (PARTITION BY sex ORDER BY id ROWS UNBOUNDED PRECEDING) summ, sex FROM t1;
--#
-- source: t/window_functions.test:607
CREATE TABLE t3(t3_id INT, k INT);
--#
-- source: t/window_functions.test:608
INSERT INTO t3 VALUES (0, 0);
--#
-- source: t/window_functions.test:610
INSERT INTO t3 VALUES (2, 0);
--#
-- source: t/window_functions.test:612
INSERT INTO t3 VALUES (4, 0);
--#
-- source: t/window_functions.test:614
INSERT INTO t3 VALUES (6, 0);
--#
-- source: t/window_functions.test:616
INSERT INTO t3 VALUES (8, 0);
--#
-- source: t/window_functions.test:618
INSERT INTO t3 VALUES (1, 1);
--#
-- source: t/window_functions.test:620
INSERT INTO t3 VALUES (3, 1);
--#
-- source: t/window_functions.test:622
INSERT INTO t3 VALUES (5, 1);
--#
-- source: t/window_functions.test:624
INSERT INTO t3 VALUES (7, 1);
--#
-- source: t/window_functions.test:626
INSERT INTO t3 VALUES (9, 1);
--#
-- source: t/window_functions.test:630
SELECT t3_id, AVG(t3_id) OVER w,
              CUME_DIST() OVER w,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id
                    RANGE BETWEEN 4 PRECEDING AND 2 PRECEDING);
--#
-- source: t/window_functions.test:637
SELECT t3_id, SUM(t3_id) OVER w,
              CUME_DIST() OVER w,
              LEAD(t3_id, 2) OVER w `lead2`,
              NTH_VALUE(t3_id, 3) OVER w `nth`,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id);
--#
-- source: t/window_functions.test:645
SELECT t3_id, SUM(t3_id) OVER w,
              CUME_DIST() OVER w,
              LEAD(t3_id, 2) OVER w `lead2`,
              NTH_VALUE(t3_id, 3) OVER w `nth`,
              k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:653
SELECT t3_id, LAST_VALUE(t3_id) OVER w, k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:656
SELECT t3_id, LAST_VALUE(t3_id) OVER w, k FROM t3
       WINDOW w AS (PARTITION BY k ORDER BY t3_id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:664
SELECT user_id, ROW_NUMBER() OVER (PARTITION BY user_id) FROM t2 t1;
--#
-- source: t/window_functions.test:667
SELECT * FROM t1,t2 WHERE t1.id=t2.user_id;
--#
-- source: t/window_functions.test:669
SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY id ORDER BY sex);
--#
-- source: t/window_functions.test:673
SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id);
--#
-- source: t/window_functions.test:678
SELECT CONCAT(ROW_NUMBER() OVER (), 1);
--#
-- source: t/window_functions.test:679
SELECT CONCAT(RANK() OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:680
SELECT CONCAT(CUME_DIST() OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:681
SELECT CONCAT(PERCENT_RANK() OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:682
SELECT CONCAT(NTILE(3) OVER (ORDER BY NULL), 1);
--#
-- source: t/window_functions.test:687
SELECT  date,id, RANK() OVER w AS `rank` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id);
--#
-- source: t/window_functions.test:688
SELECT * from (SELECT  date,id, RANK() OVER w AS `rank` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id)) t;
--#
-- source: t/window_functions.test:689
SELECT * from (SELECT  date,id, PERCENT_RANK() OVER w AS `p_rank`, CUME_DIST() OVER w as `c_dist` FROM t1,t2 WINDOW w AS (PARTITION BY date ORDER BY id)) t;
--#
-- source: t/window_functions.test:695
SELECT t.*, SUM(t.`rank`) OVER (ROWS UNBOUNDED PRECEDING) FROM
   (SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, RANK() OVER w AS `rank` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id)
   ) AS t;
--#
-- source: t/window_functions.test:701
SELECT t.*, SUM(t.`p_rank`) OVER (ROWS UNBOUNDED PRECEDING) FROM
   (SELECT sex, id, date, ROW_NUMBER() OVER w AS row_no, PERCENT_RANK() OVER w AS `p_rank`,
       CUME_DIST() OVER w as `c_dist` FROM t1,t2
       WHERE t1.id=t2.user_id
       WINDOW w AS (PARTITION BY date ORDER BY id)
   ) AS t;
--#
-- source: t/window_functions.test:710
SELECT t1.*, RANK() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:711
SELECT t1.*, PERCENT_RANK() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:712
SELECT t1.*, CUME_DIST() OVER (ORDER BY sex), SUM(id) OVER (ORDER BY sex,id ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:713
SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), RANK() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions.test:714
SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), PERCENT_RANK() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions.test:715
SELECT * from (SELECT t1.*, SUM(id) OVER (ROWS UNBOUNDED PRECEDING), CUME_DIST() OVER (ORDER BY sex) FROM t1) alias ORDER BY id;
--#
-- source: t/window_functions.test:718
SELECT t1.*, SUM(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING),
             RANK() OVER (ORDER BY sex,id),
             ROW_NUMBER() OVER (ORDER BY sex,id)
             FROM t1;
--#
-- source: t/window_functions.test:724
SELECT t1.*, SUM(id) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING),
             PERCENT_RANK() OVER (ORDER BY sex,id),
             CUME_DIST() OVER (ORDER BY sex,id),
             ROW_NUMBER() OVER (ORDER BY sex,id)
             FROM t1;
--#
-- source: t/window_functions.test:731
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex, id) AS r00,
       RANK() OVER (ORDER BY sex, id DESC) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex,id) AS r04,
       RANK() OVER (ORDER BY sex,id) AS r05,
       RANK() OVER (ORDER BY sex, id) AS r06,
       RANK() OVER (ORDER BY sex, id) AS r07,
       RANK() OVER (ORDER BY sex, id) AS r08,
       RANK() OVER (ORDER BY sex, id) AS r09,
       RANK() OVER (ORDER BY sex, id) AS r10,
       RANK() OVER (ORDER BY sex, id) AS r11,
       RANK() OVER (ORDER BY sex, id) AS r12,
       RANK() OVER (ORDER BY sex, id) AS r13,
       RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_functions.test:751
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER (ORDER BY sex, id) AS r00,
       RANK() OVER (ORDER BY sex DESC, id) AS r01,
       RANK() OVER (ORDER BY sex, id DESC) AS r02,
       RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       RANK() OVER (ORDER BY sex, id) AS r04,
       RANK() OVER (ORDER BY sex, id) AS r05,
       RANK() OVER (ORDER BY sex, id) AS r06,
       RANK() OVER (ORDER BY sex, id) AS r07,
       RANK() OVER (ORDER BY sex, id) AS r08,
       RANK() OVER (ORDER BY sex, id) AS r09,
       RANK() OVER (ORDER BY sex, id) AS r10,
       RANK() OVER (ORDER BY sex, id) AS r11,
       RANK() OVER (ORDER BY sex, id) AS r12,
       RANK() OVER (ORDER BY sex, id) AS r13,
       RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1 LIMIT 4) t;
--#
-- source: t/window_functions.test:770
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r00,
       PERCENT_RANK() OVER (ORDER BY sex DESC, id) AS r01,
       PERCENT_RANK() OVER (ORDER BY sex, id DESC) AS r02,
       PERCENT_RANK() OVER (PARTITION BY id ORDER BY sex) AS r03,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r04,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r05,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r06,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r07,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r08,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r09,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r10,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r11,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r12,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r13,
       PERCENT_RANK() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_functions.test:789
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       CUME_DIST() OVER (ORDER BY sex, id) AS r00,
       CUME_DIST() OVER (ORDER BY sex DESC, id) AS r01,
       CUME_DIST() OVER (ORDER BY sex, id DESC) AS r02,
       CUME_DIST() OVER (PARTITION BY id ORDER BY sex) AS r03,
       CUME_DIST() OVER (ORDER BY sex, id) AS r04,
       CUME_DIST() OVER (ORDER BY sex, id) AS r05,
       CUME_DIST() OVER (ORDER BY sex, id) AS r06,
       CUME_DIST() OVER (ORDER BY sex, id) AS r07,
       CUME_DIST() OVER (ORDER BY sex, id) AS r08,
       CUME_DIST() OVER (ORDER BY sex, id) AS r09,
       CUME_DIST() OVER (ORDER BY sex, id) AS r10,
       CUME_DIST() OVER (ORDER BY sex, id) AS r11,
       CUME_DIST() OVER (ORDER BY sex, id) AS r12,
       CUME_DIST() OVER (ORDER BY sex, id) AS r13,
       CUME_DIST() OVER (ORDER BY sex, id) AS r14
       FROM t1) t;
--#
-- source: t/window_functions.test:809
SELECT t.*, SUM(id + r00 + r01) OVER (ORDER BY id ROWS UNBOUNDED PRECEDING) AS s FROM (
   SELECT t1.*,
       RANK() OVER w00 AS r00,
       RANK() OVER w01 AS r01,
       RANK() OVER w02 AS r02,
       RANK() OVER w03 AS r03,
       RANK() OVER w04 AS r04,
       RANK() OVER w05 AS r05,
       RANK() OVER w06 AS r06,
       RANK() OVER w07 AS r07,
       RANK() OVER w08 AS r08,
       RANK() OVER w09 AS r09,
       RANK() OVER w10 AS r10,
       RANK() OVER w11 AS r11,
       RANK() OVER w12 AS r12,
       RANK() OVER w13 AS r13,
       RANK() OVER w14 AS r14
       FROM t1
       WINDOW w00 AS (ORDER BY sex),
              w01 AS (ORDER BY sex DESC),
              w02 AS (ORDER BY sex, id DESC),
              w03 AS (PARTITION BY id ORDER BY sex),
              w04 AS (ORDER BY sex),
              w05 AS (ORDER BY sex),
              w06 AS (ORDER BY sex),
              w07 AS (ORDER BY sex),
              w08 AS (ORDER BY sex),
              w09 AS (ORDER BY sex),
              w10 AS (ORDER BY sex),
              w11 AS (ORDER BY sex),
              w12 AS (ORDER BY sex),
              w13 AS (ORDER BY sex),
              w14 AS (ORDER BY sex)) t;
--#
-- source: t/window_functions.test:866
SELECT SUM(id) OVER w * 2, AVG(id) OVER w, COUNT(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_functions.test:869
SELECT * FROM (
SELECT id, SUM(id) OVER w, COUNT(*) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex)
       ) alias ORDER BY id;
--#
-- source: t/window_functions.test:874
SELECT SUM(id) OVER w FROM t1 WINDOW w AS (PARTITION BY sex);
--#
-- source: t/window_functions.test:876
SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:881
CREATE VIEW v AS
SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:889
SELECT SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:893
SELECT id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:897
SELECT SUM(id) OVER w, COUNT(*) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:901
SELECT id, AVG(id) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:903
SELECT id, AVG(id) OVER w, COUNT(id) OVER w FROM t1
       WINDOW w AS (ORDER BY id ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:907
CREATE TABLE td(d DOUBLE);
--#
-- source: t/window_functions.test:908
INSERT INTO td VALUES (2);
--#
-- source: t/window_functions.test:910
INSERT INTO td VALUES (3);
--#
-- source: t/window_functions.test:911
INSERT INTO td VALUES (1);
--#
-- source: t/window_functions.test:912
INSERT INTO td VALUES (1.2);
--#
-- source: t/window_functions.test:913
INSERT INTO td VALUES (NULL);
--#
-- source: t/window_functions.test:914
SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER (ORDER BY d) FROM td;
--#
-- source: t/window_functions.test:915
SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER () FROM td;
--#
-- source: t/window_functions.test:916
SELECT d, SUM(d) OVER (ORDER BY d), AVG(d) OVER (ORDER BY d ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM td;
--#
-- source: t/window_functions.test:920
INSERT INTO td VALUES (1.7976931348623157E+307);
--#
-- source: t/window_functions.test:925
SELECT d, SUM(d) OVER (ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING) FROM td;
--#
-- source: t/window_functions.test:934
INSERT INTO td VALUES (10);
--#
-- source: t/window_functions.test:938
INSERT INTO td VALUES (4);
--#
-- source: t/window_functions.test:939
INSERT INTO td VALUES (5);
--#
-- source: t/window_functions.test:940
INSERT INTO td VALUES (6);
--#
-- source: t/window_functions.test:941
INSERT INTO td VALUES (7);
--#
-- source: t/window_functions.test:942
INSERT INTO td VALUES (8);
--#
-- source: t/window_functions.test:943
INSERT INTO td VALUES (9);
--#
-- source: t/window_functions.test:944
SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:946
SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN 2 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:948
SELECT d, SUM(d) OVER w, AVG(d) OVER w FROM td
  WINDOW w AS (ORDER BY d RANGE BETWEEN CURRENT ROW AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:959
INSERT INTO td SELECT * FROM td;
--#
-- source: t/window_functions.test:975
DROP TABLE td;
--#
-- source: t/window_functions.test:983
SELECT id, NTILE(0) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:995
SELECT id, NTILE(@s) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:996
SELECT id, NTILE(1) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:997
SELECT id, NTILE(5) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:998
SELECT id, NTILE(1) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:999
SELECT id, NTILE(2) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1000
SELECT id, NTILE(5) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1001
SELECT id, NTILE(11) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1003
SELECT id, ROW_NUMBER() OVER w, NTILE(4) OVER w, SUM(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id ROWS 1 PRECEDING);
--#
-- source: t/window_functions.test:1006
DELETE FROM t1 WHERE id=11;
--#
-- source: t/window_functions.test:1007
SELECT id, NTILE(3) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1024
SELECT (ROW_NUMBER() OVER w1 * 5 - 1) DIV (COUNT(*) OVER w2) + 1 AS cnt
    FROM t1 WINDOW w1 AS (ORDER BY id ASC),
                   w2 AS ();
--#
-- source: t/window_functions.test:1028
SELECT  (ROW_NUMBER() OVER w1 * 5 - 1) DIV (COUNT(*) OVER w2) + 1 AS ntile_manually,
        COUNT(*) OVER w3
    FROM t1 WINDOW w1 AS (ORDER BY id ASC),
                   w2 AS (), w3 AS ();
--#
-- source: t/window_functions.test:1034
SELECT id, ROW_NUMBER() OVER w, SUM(id) OVER w, NTILE(5) OVER w FROM t1
    WINDOW w AS (ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING);
--#
-- source: t/window_functions.test:1042
SELECT ROW_NUMBER() OVER w, id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1045
SELECT ROW_NUMBER() OVER w, SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1051
SELECT RANK() OVER w, id, SUM(id) OVER w, sex FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1054
SELECT RANK() OVER w, SUM(id) OVER w FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id
                    ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1058
SELECT id, sex, SUM(id) OVER w,
                ROW_NUMBER() OVER w,
                RANK() OVER w  FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1063
SELECT id, sex, SUM(id) OVER w,
                ROW_NUMBER() OVER w,
                CUME_DIST() OVER w  FROM t1
       WINDOW w AS (PARTITION BY sex ORDER BY id ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1076
SELECT id+2, ROW_NUMBER() OVER () FROM t1;
--#
-- source: t/window_functions.test:1078
SELECT id+2, FIRST_VALUE(sex) OVER (ORDER BY sex ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t1;
--#
-- source: t/window_functions.test:1081
SELECT id+2, NTILE(2) OVER (ORDER BY sex) FROM t1;
--#
-- source: t/window_functions.test:1082
SELECT NTILE(2) OVER (ORDER BY sex) FROM t1 ORDER BY id+2 DESC;
--#
-- source: t/window_functions.test:1087
INSERT INTO t1 VALUES (NULL, 'M');
--#
-- source: t/window_functions.test:1090
SELECT FIRST_VALUE(6) OVER ();
--#
-- source: t/window_functions.test:1091
SELECT FIRST_VALUE(6.0) OVER ();
--#
-- source: t/window_functions.test:1092
SELECT FIRST_VALUE(CAST(6.0 AS DECIMAL(4,2))) OVER ();
--#
-- source: t/window_functions.test:1093
SELECT FIRST_VALUE('6') OVER ();
--#
-- source: t/window_functions.test:1094
SELECT FIRST_VALUE(NULL) OVER ();
--#
-- source: t/window_functions.test:1095
SELECT FIRST_VALUE(6)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1096
SELECT FIRST_VALUE(NULL) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1098
SELECT LAST_VALUE(6)    OVER ();
--#
-- source: t/window_functions.test:1099
SELECT LAST_VALUE(NULL) OVER ();
--#
-- source: t/window_functions.test:1100
SELECT LAST_VALUE(6)    OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1101
SELECT LAST_VALUE(NULL) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1104
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:1105
select id, FIRST_VALUE(id) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:1106
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1107
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1108
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1109
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1110
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1111
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1112
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1113
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1114
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1116
CREATE VIEW v AS
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1122
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1123
SELECT id, FIRST_VALUE(id) OVER w FROM t1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1125
CREATE TABLE td1 (id DOUBLE, sex CHAR(1));
--#
-- source: t/window_functions.test:1126
INSERT INTO td1 SELECT * FROM t1;
--#
-- source: t/window_functions.test:1128
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS ();
--#
-- source: t/window_functions.test:1129
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1130
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1131
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1132
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1133
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1134
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1135
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1136
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1137
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1138
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1139
SELECT id, FIRST_VALUE(id) OVER w, CUME_DIST() OVER w FROM td1 WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1140
SELECT id, FIRST_VALUE(id) OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1141
SELECT id, FIRST_VALUE(id) OVER w, CUME_DIST() OVER w FROM td1 WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1143
DROP TABLE td1;
--#
-- source: t/window_functions.test:1145
CREATE TABLE td_dec (id DECIMAL(10,2), sex CHAR(1));
--#
-- source: t/window_functions.test:1146
INSERT INTO td_dec SELECT * FROM t1;
--#
-- source: t/window_functions.test:1147
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS ();
--#
-- source: t/window_functions.test:1148
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1149
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1150
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1151
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1152
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1153
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1154
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1155
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1156
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1157
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1158
SELECT id, FIRST_VALUE(id) OVER w FROM td_dec WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1159
DROP TABLE td_dec;
--#
-- source: t/window_functions.test:1161
CREATE TABLE td_str (id VARCHAR(20), sex CHAR(1));
--#
-- source: t/window_functions.test:1162
INSERT INTO td_str SELECT * FROM t1;
--#
-- source: t/window_functions.test:1163
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS ();
--#
-- source: t/window_functions.test:1164
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1165
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (PARTITION BY sex ORDER BY id);
--#
-- source: t/window_functions.test:1166
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1167
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1169
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1170
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1172
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1173
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1174
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1175
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1177
SELECT id, FIRST_VALUE(id) OVER w FROM td_str WINDOW w AS (ORDER BY id RANGE BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1178
DROP TABLE td_str;
--#
-- source: t/window_functions.test:1180
CREATE TABLE t_date(id DATE);
--#
-- source: t/window_functions.test:1181
INSERT INTO t_date VALUES ('2002-06-09');
--#
-- source: t/window_functions.test:1183
INSERT INTO t_date VALUES ('2002-06-10');
--#
-- source: t/window_functions.test:1185
INSERT INTO t_date VALUES ('2015-08-01');
--#
-- source: t/window_functions.test:1189
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS ();
--#
-- source: t/window_functions.test:1190
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id);
--#
-- source: t/window_functions.test:1191
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id DESC);
--#
-- source: t/window_functions.test:1192
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1194
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1196
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1197
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1199
CREATE VIEW v AS
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1205
SELECT id, FIRST_VALUE(id) OVER w FROM t_date WINDOW w AS (ORDER BY id ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1214
DROP TABLE t_date;
--#
-- source: t/window_functions.test:1218
INSERT INTO t_time VALUES ('22:30', '2015-07-05 08:30:43');
--#
-- source: t/window_functions.test:1219
INSERT INTO t_time VALUES ('13:30', '2014-07-05 08:30:44');
--#
-- source: t/window_functions.test:1220
INSERT INTO t_time VALUES ('01:30', '2013-07-05 08:30:45');
--#
-- source: t/window_functions.test:1221
INSERT INTO t_time VALUES ('15:30', '2016-08-05 08:31:42');
--#
-- source: t/window_functions.test:1222
INSERT INTO t_time VALUES ('20:30', '2016-09-05 08:32:42');
--#
-- source: t/window_functions.test:1223
INSERT INTO t_time VALUES ('04:30', '2016-10-05 08:33:42');
--#
-- source: t/window_functions.test:1224
INSERT INTO t_time VALUES ('06:30', '2016-11-05 08:34:42');
--#
-- source: t/window_functions.test:1225
INSERT INTO t_time VALUES ('18:30', '2016-07-05 09:30:42');
--#
-- source: t/window_functions.test:1226
INSERT INTO t_time VALUES ('21:30', '2016-07-06 10:30:42');
--#
-- source: t/window_functions.test:1227
INSERT INTO t_time VALUES ('00:30', '2016-07-07 11:30:42');
--#
-- source: t/window_functions.test:1228
INSERT INTO t_time VALUES ('00:31', '2016-07-08 12:30:42');
--#
-- source: t/window_functions.test:1230
CREATE TABLE t_time2(t TIME, ts TIMESTAMP, p INTEGER DEFAULT 1);
--#
-- source: t/window_functions.test:1231
INSERT INTO t_time2(t, ts) SELECT * FROM t_time;
--#
-- source: t/window_functions.test:1232
UPDATE t_time2 SET p=p+1;
--#
-- source: t/window_functions.test:1235
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS ();
--#
-- source: t/window_functions.test:1236
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t);
--#
-- source: t/window_functions.test:1237
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t DESC);
--#
-- source: t/window_functions.test:1238
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1240
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1242
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1243
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1244
SELECT t, FIRST_VALUE(t) OVER w FROM t_time WINDOW w AS (ORDER BY t ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1247
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t);
--#
-- source: t/window_functions.test:1248
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t DESC);
--#
-- source: t/window_functions.test:1249
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  2 PRECEDING);
--#
-- source: t/window_functions.test:1251
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1253
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1254
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t RANGE BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING);
--#
-- source: t/window_functions.test:1255
SELECT p, t, FIRST_VALUE(t) OVER w FROM t_time2 WINDOW w AS (PARTITION by p ORDER BY t ROWS  BETWEEN 2 FOLLOWING AND 3 FOLLOWING);
--#
-- source: t/window_functions.test:1258
DROP TABLE t_time, t_time2;
--#
-- source: t/window_functions.test:1267
CREATE TABLE t11 (id INTEGER, sex CHAR(1), p INTEGER DEFAULT 1);
--#
-- source: t/window_functions.test:1268
INSERT INTO t11(id, sex) SELECT * FROM t1;
--#
-- source: t/window_functions.test:1269
UPDATE t11 SET p=p+1;
--#
-- source: t/window_functions.test:1273
CREATE TABLE t22 (user_id INTEGER NOT NULL, date DATE, p INTEGER DEFAULT 1);
--#
-- source: t/window_functions.test:1274
INSERT INTO t22(user_id, date) SELECT * FROM t2;
--#
-- source: t/window_functions.test:1275
UPDATE t22 SET p=p+1;
--#
-- source: t/window_functions.test:1280
SELECT id, SUM(id) OVER (ORDER BY id RANGE 2 PRECEDING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:1281
SELECT id, SUM(id) OVER (ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:1282
SELECT id, SUM(id) OVER (ORDER BY id RANGE UNBOUNDED PRECEDING) FROM t1 ORDER BY id;
--#
-- source: t/window_functions.test:1284
SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE 2 PRECEDING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions.test:1285
SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE BETWEEN 1 PRECEDING AND 1 FOLLOWING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions.test:1286
SELECT p, id, SUM(id) OVER (PARTITION BY p ORDER BY id RANGE UNBOUNDED PRECEDING) FROM t11 ORDER BY p,id;
--#
-- source: t/window_functions.test:1290
SELECT user_id, SUM(user_id) OVER w, AVG(user_id) OVER w FROM t2 WINDOW w AS (ORDER BY user_id);
--#
-- source: t/window_functions.test:1292
SELECT p, user_id, SUM(user_id) OVER w, AVG(user_id) OVER w FROM t22 WINDOW w AS (PARTITION BY p ORDER BY user_id) ORDER BY p;
--#
-- source: t/window_functions.test:1298
SELECT user_id, SUM(user_id) OVER w, AVG(user_id) OVER w1 FROM t2
    WINDOW w AS (ORDER BY user_id), w1 AS (ORDER BY user_id);
--#
-- source: t/window_functions.test:1303
SELECT NTILE(5) OVER w, ROW_NUMBER() OVER w, id, SUM(id) OVER w FROM t1
    WINDOW w AS (ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1305
SELECT p, NTILE(5) OVER w, ROW_NUMBER() OVER w, id, SUM(id) OVER w FROM t11
    WINDOW w AS (PARTITION BY p ORDER BY id DESC RANGE 2 PRECEDING);
--#
-- source: t/window_functions.test:1311
update t2 set date=date + user_id;
--#
-- source: t/window_functions.test:1314
SELECT user_id, date, COUNT(*) OVER (ORDER BY date RANGE 1 PRECEDING) FROM t2;
--#
-- source: t/window_functions.test:1316
CREATE TABLE t3(d DOUBLE);
--#
-- source: t/window_functions.test:1317
INSERT INTO t3 VALUES (1.1);
--#
-- source: t/window_functions.test:1318
INSERT INTO t3 VALUES (1.9);
--#
-- source: t/window_functions.test:1319
INSERT INTO t3 VALUES (4.0);
--#
-- source: t/window_functions.test:1320
INSERT INTO t3 VALUES (8.3);
--#
-- source: t/window_functions.test:1321
INSERT INTO t3 VALUES (16.0);
--#
-- source: t/window_functions.test:1322
INSERT INTO t3 VALUES (24.0);
--#
-- source: t/window_functions.test:1323
INSERT INTO t3 VALUES (20.1);
--#
-- source: t/window_functions.test:1324
INSERT INTO t3 VALUES (22.0);
--#
-- source: t/window_functions.test:1325
INSERT INTO t3 VALUES (23.0);
--#
-- source: t/window_functions.test:1327
SELECT d, SUM(d) OVER w, COUNT(*) OVER w FROM t3 WINDOW w AS (ORDER BY d RANGE BETWEEN 2.1 PRECEDING AND 1.1 FOLLOWING);
--#
-- source: t/window_functions.test:1330
CREATE TABLE t4(c VARCHAR(30), i INT, j INT);
--#
-- source: t/window_functions.test:1332
SELECT COUNT(*) OVER (ORDER BY c RANGE 3 PRECEDING) FROM t4;
--#
-- source: t/window_functions.test:1334
SELECT COUNT(*) OVER (ORDER BY i,j RANGE 3 PRECEDING) FROM t4;
--#
-- source: t/window_functions.test:1340
CREATE TABLE tj(j JSON, i INT DEFAULT 7);
--#
-- source: t/window_functions.test:1341
INSERT INTO tj(j) VALUES ('1');
--#
-- source: t/window_functions.test:1342
INSERT INTO tj(j) VALUES ('2');
--#
-- source: t/window_functions.test:1343
INSERT INTO tj(j) VALUES ('3');
--#
-- source: t/window_functions.test:1344
INSERT INTO tj(j) VALUES ('4');
--#
-- source: t/window_functions.test:1345
INSERT INTO tj(j) VALUES ('5');
--#
-- source: t/window_functions.test:1346
INSERT INTO tj(j) VALUES (NULL);
--#
-- source: t/window_functions.test:1347
INSERT INTO tj(j) VALUES ('3.14');
--#
-- source: t/window_functions.test:1348
INSERT INTO tj(j) VALUES ('[1,2,3]');
--#
-- source: t/window_functions.test:1349
SELECT CAST(SUM(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_functions.test:1355
SELECT DISTINCT i,COUNT(*) OVER () FROM tj;
--#
-- source: t/window_functions.test:1357
SELECT DISTINCT i,NTILE(3) OVER (ORDER BY i), SUM(i) OVER (), COUNT(*) OVER () FROM tj ORDER BY NTILE(3) OVER (ORDER BY i);
--#
-- source: t/window_functions.test:1359
UPDATE tj SET i=i+CASE WHEN JSON_TYPE(j) = 'ARRAY' THEN 1 ELSE j END;
--#
-- source: t/window_functions.test:1360
UPDATE tj SET i=7 where i=8 AND JSON_TYPE(j) != 'ARRAY';
--#
-- source: t/window_functions.test:1362
CREATE TABLE tj2 AS SELECT * FROM tj;
--#
-- source: t/window_functions.test:1363
UPDATE tj2 SET i=MOD(i,3);
--#
-- source: t/window_functions.test:1364
SELECT * FROM tj2;
--#
-- source: t/window_functions.test:1367
SELECT          COUNT(*) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1369
SELECT DISTINCT COUNT(*) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1373
SELECT i, SUM(i) OVER (), MOD(SUM(i),2) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1375
SELECT i, SUM(SUM(i)) OVER (), SUM(i) OVER (ORDER BY i), MOD(SUM(i),2), SUM(i) FROM tj2 GROUP BY i;
--#
-- source: t/window_functions.test:1377
DROP TABLE tj2;
--#
-- source: t/window_functions.test:1384
SELECT LAST_VALUE(j) OVER w, FIRST_VALUE(j) OVER w FROM tj WINDOW w AS (PARTITION BY i ORDER BY j ROWS UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:1386
SELECT i, LAST_VALUE((CAST(j AS UNSIGNED))) OVER w, FIRST_VALUE(CAST(j AS UNSIGNED)) OVER w FROM tj
    WINDOW w AS (PARTITION BY i ORDER BY CAST(j AS UNSIGNED) RANGE UNBOUNDED PRECEDING);
--#
-- source: t/window_functions.test:1390
SELECT j,CAST(SUM(j) OVER (PARTITION BY i) AS JSON), CAST(SUM(j) OVER () AS JSON) FROM tj;
--#
-- source: t/window_functions.test:1392
SELECT j,CAST(SUM(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON), CAST(SUM(j) OVER (PARTITION BY i ROWS UNBOUNDED PRECEDING) AS JSON) FROM tj;
--#
-- source: t/window_functions.test:1395
SELECT i, ROW_NUMBER() OVER () FROM tj UNION ALL SELECT i, ROW_NUMBER() OVER () FROM tj;
--#
-- source: t/window_functions.test:1396
SELECT * FROM (SELECT i, j, ROW_NUMBER() OVER (ORDER BY j) FROM tj UNION SELECT i, j, ROW_NUMBER() OVER (ORDER BY j) FROM tj) alias;
--#
-- source: t/window_functions.test:1400
SELECT i, RANK() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, RANK() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1401
SELECT i, DENSE_RANK() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, DENSE_RANK() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1402
SELECT i, CUME_DIST() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, CUME_DIST() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1403
SELECT i, PERCENT_RANK() OVER (ORDER BY i) FROM tj UNION ALL SELECT i, PERCENT_RANK() OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1404
SELECT i, NTILE(3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, NTILE(3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1405
SELECT i, SUM(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, SUM(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1406
SELECT i, NTH_VALUE(i,3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, NTH_VALUE(i, 3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1407
SELECT i, NTH_VALUE(i + 3,3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, NTH_VALUE(i + 3, 3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1408
SELECT i, LEAD(i,3) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, LEAD(i, 3) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1409
SELECT i, FIRST_VALUE(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, FIRST_VALUE(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1410
SELECT i, LAST_VALUE(i) OVER (ORDER BY i) FROM tj UNION ALL SELECT i, LAST_VALUE(i) OVER (ORDER BY i) FROM tj;
--#
-- source: t/window_functions.test:1413
DROP TABLE tj;
--#
-- source: t/window_functions.test:1418
CREATE TABLE tj(j JSON);
--#
-- source: t/window_functions.test:1419
INSERT INTO tj VALUES ('1');
--#
-- source: t/window_functions.test:1420
INSERT INTO tj VALUES ('2');
--#
-- source: t/window_functions.test:1421
INSERT INTO tj VALUES ('3');
--#
-- source: t/window_functions.test:1422
INSERT INTO tj VALUES ('4');
--#
-- source: t/window_functions.test:1423
INSERT INTO tj VALUES ('5');
--#
-- source: t/window_functions.test:1424
INSERT INTO tj VALUES (NULL);
--#
-- source: t/window_functions.test:1425
SELECT j, JSON_TYPE(j), SUM(j) OVER (ORDER BY j ROWS 3 PRECEDING) FROM tj;
--#
-- source: t/window_functions.test:1427
SELECT j, JSON_TYPE(j), SUM(j) OVER (ORDER BY j RANGE 3 PRECEDING) FROM tj;
--#
-- source: t/window_functions.test:1428
INSERT INTO tj VALUES ('3.14');
--#
-- source: t/window_functions.test:1430
INSERT INTO tj VALUES ('[1,2,3]');
--#
-- source: t/window_functions.test:1431
SELECT j,
       JSON_TYPE(j),
       SUM(CASE WHEN JSON_TYPE(j) = 'ARRAY' THEN j->"$[0]" ELSE j END)
         OVER (ORDER BY j ROWS 3 PRECEDING)
  FROM tj;
--#
-- source: t/window_functions.test:1438
CREATE TABLE t5(b BIGINT UNSIGNED);
--#
-- source: t/window_functions.test:1439
INSERT INTO t5 VALUES (1);
--#
-- source: t/window_functions.test:1440
INSERT INTO t5 VALUES (2);
--#
-- source: t/window_functions.test:1441
INSERT INTO t5 VALUES (3);
--#
-- source: t/window_functions.test:1442
INSERT INTO t5 VALUES (4);
--#
-- source: t/window_functions.test:1444
INSERT INTO t5 VALUES (6);
--#
-- source: t/window_functions.test:1447
SELECT b, COUNT(*) OVER (ORDER BY b RANGE BETWEEN 1 FOLLOWING AND  100 FOLLOWING) bb FROM t5;
--#
-- source: t/window_functions.test:1449
CREATE TABLE t6(t TIME, ts TIMESTAMP);
--#
-- source: t/window_functions.test:1450
INSERT INTO t6 VALUES ('12:30', '2016-07-05 08:30:42');
--#
-- source: t/window_functions.test:1451
INSERT INTO t6 VALUES ('22:30', '2015-07-05 08:30:43');
--#
-- source: t/window_functions.test:1452
INSERT INTO t6 VALUES ('13:30', '2014-07-05 08:30:44');
--#
-- source: t/window_functions.test:1453
INSERT INTO t6 VALUES ('01:30', '2013-07-05 08:30:45');
--#
-- source: t/window_functions.test:1454
INSERT INTO t6 VALUES ('15:30', '2016-08-05 08:31:42');
--#
-- source: t/window_functions.test:1455
INSERT INTO t6 VALUES ('20:30', '2016-09-05 08:32:42');
--#
-- source: t/window_functions.test:1456
INSERT INTO t6 VALUES ('04:30', '2016-10-05 08:33:42');
--#
-- source: t/window_functions.test:1457
INSERT INTO t6 VALUES ('06:30', '2016-11-05 08:34:42');
--#
-- source: t/window_functions.test:1458
INSERT INTO t6 VALUES ('18:30', '2016-07-05 09:30:42');
--#
-- source: t/window_functions.test:1459
INSERT INTO t6 VALUES ('21:30', '2016-07-06 10:30:42');
--#
-- source: t/window_functions.test:1460
INSERT INTO t6 VALUES ('00:30', '2016-07-07 11:30:42');
--#
-- source: t/window_functions.test:1461
INSERT INTO t6 VALUES ('00:31', '2016-07-08 12:30:42');
--#
-- source: t/window_functions.test:1480
SELECT t, COUNT(t) OVER w1 FROM t6
    WINDOW w1 AS (),
           w2 AS (w1 PARTITION BY t);
--#
-- source: t/window_functions.test:1485
SELECT t, COUNT(t) OVER w1 FROM t6
    WINDOW w1 AS (ORDER BY t),
           w2 AS (w1 ORDER BY t);
--#
-- source: t/window_functions.test:1513
SELECT id, AVG(id) OVER (PARTITION BY id) summ FROM t1;
--#
-- source: t/window_functions.test:1514
SELECT     AVG(id) OVER (PARTITION BY id) summ FROM t1;
--#
-- source: t/window_functions.test:1516
SELECT id, AVG(id) OVER (PARTITION BY id) summ,
           AVG(id) OVER (PARTITION BY id) summ2 FROM t1;
--#
-- source: t/window_functions.test:1519
SELECT     AVG(id) OVER (PARTITION BY id) summ,
           AVG(id) OVER (PARTITION BY id) summ2 FROM t1;
--#
-- source: t/window_functions.test:1524
INSERT INTO t1 VALUES (NULL, 'F');
--#
-- source: t/window_functions.test:1525
SELECT COUNT(id) OVER w, id, AVG(id) OVER w, SUM(id) OVER w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id RANGE 1 PRECEDING);
--#
-- source: t/window_functions.test:1529
CREATE TABLE t1r (id REAL, sex CHAR(1));
--#
-- source: t/window_functions.test:1530
INSERT INTO t1r VALUES (1.0, 'M');
--#
-- source: t/window_functions.test:1531
INSERT INTO t1r VALUES (2.0, 'F');
--#
-- source: t/window_functions.test:1532
INSERT INTO t1r VALUES (3.0, 'F');
--#
-- source: t/window_functions.test:1533
INSERT INTO t1r VALUES (4.0, 'F');
--#
-- source: t/window_functions.test:1534
INSERT INTO t1r VALUES (5.0, 'M');
--#
-- source: t/window_functions.test:1535
INSERT INTO t1r VALUES (10.0, NULL);
--#
-- source: t/window_functions.test:1536
INSERT INTO t1r VALUES (11.0, NULL);
--#
-- source: t/window_functions.test:1538
INSERT INTO t1r VALUES (NULL, 'M');
--#
-- source: t/window_functions.test:1539
INSERT INTO t1r VALUES (NULL, 'F');
--#
-- source: t/window_functions.test:1541
SELECT COUNT(id) OVER w, id, AVG(id) OVER w, SUM(id) OVER w, FIRST_VALUE(id) OVER w FROM t1r
  WINDOW w AS (ORDER BY id RANGE 1 PRECEDING);
--#
-- source: t/window_functions.test:1544
DROP TABLE t1r;
--#
-- source: t/window_functions.test:1548
SELECT id, count(id) over w, count(*) over w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id ASC  RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1551
SELECT id, count(id) over w, count(*) over w, FIRST_VALUE(id) OVER w FROM t1
  WINDOW w AS (ORDER BY id DESC RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING);
--#
-- source: t/window_functions.test:1555
DROP TABLE t1, t11, t2, t22, t3, t4, t5, t6, tj;
--#
-- source: t/window_functions.test:1562
INSERT INTO t VALUES (NULL), (NULL), (1), (2), (3), (4), (5);
--#
-- source: t/window_functions.test:1564
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1565
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1566
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 PRECEDING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1567
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1568
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1569
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1570
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1571
SELECT COUNT(*) OVER (ORDER BY i RANGE BETWEEN UNBOUNDED PRECEDING AND 2 FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1573
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 FOLLOWING AND UNBOUNDED FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1574
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1575
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 PRECEDING AND 2 FOLLOWING) FROM t;
--#
-- source: t/window_functions.test:1576
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 1 PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1577
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN 2 PRECEDING AND 1 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1578
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1579
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN UNBOUNDED PRECEDING AND 2 PRECEDING) FROM  t;
--#
-- source: t/window_functions.test:1580
SELECT COUNT(*) OVER (ORDER BY i DESC RANGE BETWEEN UNBOUNDED PRECEDING AND 2 FOLLOWING) FROM  t;
--#
-- source: t/window_functions.test:1594
INSERT INTO t VALUES (2,1,1);
--#
-- source: t/window_functions.test:1596
INSERT INTO t VALUES (2,1,2);
--#
-- source: t/window_functions.test:1597
INSERT INTO t VALUES (2,2,1);
--#
-- source: t/window_functions.test:1598
INSERT INTO t VALUES (2,2,2);
--#
-- source: t/window_functions.test:1599
SELECT *, RANK() OVER (ORDER BY i,j,k) AS O_IJK,
          RANK() OVER (ORDER BY j) AS O_J,
          RANK() OVER (ORDER BY k,j) AS O_KJ FROM t ORDER BY i,j,k;
--#
-- source: t/window_functions.test:1611
CREATE TABLE t1 (s1 INT, s2 CHAR(5));
--#
-- source: t/window_functions.test:1613
INSERT INTO t1 VALUES (NULL, NULL);
--#
-- source: t/window_functions.test:1616
INSERT INTO t1 VALUES (2, 'b');
--#
-- source: t/window_functions.test:1617
INSERT INTO t1 VALUES (-1, '');
--#
-- source: t/window_functions.test:1622
SELECT ROW_NUMBER() OVER ();
--#
-- source: t/window_functions.test:1624
SELECT 1 AS a, ROW_NUMBER() OVER (ORDER BY a) FROM dual;
--#
-- source: t/window_functions.test:1626
SELECT *, ABS(ROW_NUMBER() OVER (ORDER BY s1,s2))
 - ROW_NUMBER() OVER (ORDER BY s1,s2) AS X FROM t1;
--#
-- source: t/window_functions.test:1628
SELECT RANK() OVER (ORDER BY AVG(s1)) FROM t1;
--#
-- source: t/window_functions.test:1633
SELECT COUNT(*) OVER (ORDER BY s2) FROM t1 WHERE s2 IS NULL;
--#
-- source: t/window_functions.test:1635
SELECT * FROM (
  SELECT *,DENSE_RANK() OVER (ORDER BY s2 DESC),
           DENSE_RANK() OVER (ORDER BY s2) FROM t1
           ) alias ORDER BY s1,s2;
--#
-- source: t/window_functions.test:1640
SELECT * FROM (
  SELECT *, SUM(s1) OVER (ORDER BY s1) FROM t1 ORDER BY s1
         ) alias ORDER BY s1,s2;
--#
-- source: t/window_functions.test:1644
SELECT AVG(s1), RANK() OVER (ORDER BY s1) FROM t1;
--#
-- source: t/window_functions.test:1651
SELECT *, AVG(s1) OVER () FROM t1;
--#
-- source: t/window_functions.test:1652
SELECT *, AVG(s1) OVER (ROWS UNBOUNDED PRECEDING) FROM t1;
--#
-- source: t/window_functions.test:1657
CREATE TABLE t (a INT, b INT, c INT);
--#
-- source: t/window_functions.test:1664
INSERT INTO t VALUES (1,3,1);
--#
-- source: t/window_functions.test:1665
INSERT INTO t VALUES (1,3,2);
--#
-- source: t/window_functions.test:1666
INSERT INTO t VALUES (1,3,3);
--#
-- source: t/window_functions.test:1669
INSERT INTO t VALUES (2,1,3);
--#
-- source: t/window_functions.test:1672
INSERT INTO t VALUES (2,2,3);
--#
-- source: t/window_functions.test:1673
INSERT INTO t VALUES (2,3,1);
--#
-- source: t/window_functions.test:1674
INSERT INTO t VALUES (2,3,2);
--#
-- source: t/window_functions.test:1675
INSERT INTO t VALUES (2,3,3);
--#
-- source: t/window_functions.test:1679
SELECT * FROM t ORDER BY RANK() OVER (ORDER BY a DESC,b,c);
--#
-- source: t/window_functions.test:1681
SELECT *, RANK() OVER (ORDER BY a DESC,b,c) AS `rank` FROM t ORDER BY `rank`;
--#
-- source: t/window_functions.test:1684
SELECT * FROM t WHERE 1 = RANK() OVER (ORDER BY a);
--#
-- source: t/window_functions.test:1686
SELECT * FROM t HAVING 1 = rank() OVER (ORDER BY a);
--#
-- source: t/window_functions.test:1688
SELECT 1 FROM t HAVING 1=(SELECT 1 FROM (SELECT 1) foo) AND COUNT(a) OVER ();
--#
-- source: t/window_functions.test:1696
CREATE TABLE tb(a LONGBLOB NOT NULL);
--#
-- source: t/window_functions.test:1697
INSERT INTO tb VALUES ('1'), ('2'), ('3'), ('4'), ('5');
--#
-- source: t/window_functions.test:1699
SELECT (SELECT 1 FROM tb WHERE (SELECT 1 FROM tb WHERE FIRST_VALUE(a) OVER()));
--#
-- source: t/window_functions.test:1704
(select a from t) union (select a from t) order by (row_number() over ());
--#
-- source: t/window_functions.test:1706
(select a from t) union (select a from t) order by (1+row_number() over ());
--#
-- source: t/window_functions.test:1708
(select a from t) union (select a from t order by (row_number() over ()));
--#
-- source: t/window_functions.test:1718
SELECT count(*) OVER w FROM t WINDOW w AS (ORDER BY a), w AS (ORDER BY b);
--#
-- source: t/window_functions.test:1722
SELECT RANK() OVER (ORDER BY 1) FROM t;
--#
-- source: t/window_functions.test:1724
SELECT * FROM (
  SELECT a,b,c, RANK() OVER (ORDER BY 1*1) FROM t
  ) alias ORDER BY a,b,c;
--#
-- source: t/window_functions.test:1729
SELECT * FROM (SELECT count(*) OVER (), sum(c) OVER () AS sum1, a from t) as alias;
--#
-- source: t/window_functions.test:1732
SELECT * FROM (SELECT count(*) OVER () + sum(c) OVER () AS sum1, a from t) as alias;
--#
-- source: t/window_functions.test:1736
SELECT * FROM (SELECT SUM(b) OVER (), a FROM t) AS alias;
--#
-- source: t/window_functions.test:1738
SELECT * FROM (SELECT SUM(b) OVER (), b FROM t) AS alias;
--#
-- source: t/window_functions.test:1743
SELECT a, b, c, rank() OVER ( w  ORDER BY c DESC )  FROM t WINDOW w AS (ORDER BY a);
--#
-- source: t/window_functions.test:1747
SELECT SUM(DISTINCT b) OVER () FROM t;
--#
-- source: t/window_functions.test:1751
SELECT SUM(b) OVER (ORDER by a GROUPS 2 PRECEDING) FROM t;
--#
-- source: t/window_functions.test:1754
UPDATE t set a= SUM(b) OVER ();
--#
-- source: t/window_functions.test:1756
DELETE FROM t WHERE SUM(b) OVER () = 10;
--#
-- source: t/window_functions.test:1760
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE CURRENT ROW) FROM t;
--#
-- source: t/window_functions.test:1762
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE TIES) FROM t;
--#
-- source: t/window_functions.test:1764
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE GROUP) FROM t;
--#
-- source: t/window_functions.test:1766
SELECT SUM(b) OVER (ORDER by a ROWS 2 PRECEDING EXCLUDE NO OTHERS) FROM t;
--#
-- source: t/window_functions.test:1770
SELECT a, b, FIRST_VALUE(SUM(a+b) OVER()) OVER () AS sum FROM t;
--#
-- source: t/window_functions.test:1772
SELECT a, b, FIRST_VALUE(1+SUM(a+b) OVER()) OVER () AS sum FROM t;
--#
-- source: t/window_functions.test:1774
SELECT a, b, SUM(1+SUM(a+b) OVER()) OVER () AS sum FROM t;
--#
-- source: t/window_functions.test:1777
SELECT a, b, FIRST_VALUE(a) OVER (PARTITION BY ROW_NUMBER() OVER ()) AS sum FROM t;
--#
-- source: t/window_functions.test:1779
SELECT a, b, FIRST_VALUE(a) OVER (PARTITION BY 1+ROW_NUMBER() OVER ()) AS sum FROM t;
--#
-- source: t/window_functions.test:1781
SELECT a, b, FIRST_VALUE(a) OVER (ORDER BY ROW_NUMBER() OVER ()) AS sum FROM t;
--#
-- source: t/window_functions.test:1791
DROP TABLE t, t_time;
--#
-- source: t/window_functions.test:1794
CREATE TABLE t(a int, b int);
--#
-- source: t/window_functions.test:1797
INSERT INTO t VALUES (3,2);
--#
-- source: t/window_functions.test:1798
INSERT INTO t VALUES (4,2);
--#
-- source: t/window_functions.test:1799
INSERT INTO t VALUES (5,3);
--#
-- source: t/window_functions.test:1800
INSERT INTO t VALUES (6,3);
--#
-- source: t/window_functions.test:1802
SELECT SUM(a) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1803
SELECT COUNT(*) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1804
SELECT AVG(b) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1805
SELECT a,b,LAST_VALUE(a) OVER (ORDER BY b,a) FROM t;
--#
-- source: t/window_functions.test:1806
SELECT NTILE(2) OVER (ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:1815
SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) over w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1823
SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) OVER w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1829
SELECT a, b, COUNT(a) OVER w count,
             SUM(a) OVER w sum,
             AVG(a) OVER w average,
             LAST_VALUE(a) OVER w lastval FROM t1
   WINDOW w as (PARTITION BY a ORDER BY b ROWS BETWEEN 1 PRECEDING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1838
CREATE TABLE ta (a INT(11) DEFAULT NULL, b INT(11) DEFAULT NULL);
--#
-- source: t/window_functions.test:1839
INSERT INTO  ta VALUES (1,1);
--#
-- source: t/window_functions.test:1840
INSERT INTO  ta VALUES (1,2);
--#
-- source: t/window_functions.test:1841
INSERT INTO  ta VALUES (1,3);
--#
-- source: t/window_functions.test:1842
INSERT INTO  ta VALUES (2,1);
--#
-- source: t/window_functions.test:1843
INSERT INTO  ta VALUES (2,2);
--#
-- source: t/window_functions.test:1844
INSERT INTO  ta VALUES (2,3);
--#
-- source: t/window_functions.test:1845
SELECT last_value(b) OVER (ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING) FROM ta;
--#
-- source: t/window_functions.test:1849
CREATE TABLE t(d DOUBLE);
--#
-- source: t/window_functions.test:1850
INSERT INTO t VALUES (1.0);
--#
-- source: t/window_functions.test:1851
INSERT INTO t VALUES (2.0);
--#
-- source: t/window_functions.test:1852
INSERT INTO t VALUES (3.0);
--#
-- source: t/window_functions.test:1853
SELECT SUM(d) OVER w, COUNT(*) OVER w FROM t WINDOW W AS (ROWS BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1858
INSERT INTO t1(d, id, sex) VALUES (1.0, 1, 'M');
--#
-- source: t/window_functions.test:1859
INSERT INTO t1(d, id, sex) VALUES (2.0, 2, 'F');
--#
-- source: t/window_functions.test:1860
INSERT INTO t1(d, id, sex) VALUES (3.0, 3, 'F');
--#
-- source: t/window_functions.test:1861
INSERT INTO t1(d, id, sex) VALUES (4.0, 4, 'F');
--#
-- source: t/window_functions.test:1862
INSERT INTO t1(d, id, sex) VALUES (5.0, 5, 'M');
--#
-- source: t/window_functions.test:1863
INSERT INTO t1(d, id, sex) VALUES (NULL, NULL, 'M');
--#
-- source: t/window_functions.test:1864
INSERT INTO t1(d, id, sex) VALUES (10.0, 10, NULL);
--#
-- source: t/window_functions.test:1866
INSERT INTO t1(d, id, sex) VALUES (11.0, 11, NULL);
--#
-- source: t/window_functions.test:1868
SELECT id, AVG(id) over w `avg`, SUM(id) OVER w `sum`, COUNT(*) OVER w cnt FROM t1 WINDOW w as (ORDER BY id RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1870
SELECT d, AVG(d) over w `avg`, SUM(d) OVER w `sum`, COUNT(*) OVER w cnt FROM t1 WINDOW w as (ORDER BY d RANGE BETWEEN 1 FOLLOWING AND 2 FOLLOWING);
--#
-- source: t/window_functions.test:1877
CREATE TABLE t (i char(10), j int);
--#
-- source: t/window_functions.test:1878
INSERT INTO t VALUES('A', 1);
--#
-- source: t/window_functions.test:1879
INSERT INTO t VALUES('A', 3);
--#
-- source: t/window_functions.test:1880
INSERT INTO t VALUES('A', 5);
--#
-- source: t/window_functions.test:1881
INSERT INTO t VALUES('B', 1);
--#
-- source: t/window_functions.test:1882
INSERT INTO t VALUES('B', 7);
--#
-- source: t/window_functions.test:1883
SELECT i, j, SUM(j) OVER w FROM t
       WINDOW w AS (PARTITION BY i ORDER BY j
                    ROWS BETWEEN UNBOUNDED PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1890
CREATE TABLE t1 (t1_id INT) ;
--#
-- source: t/window_functions.test:1891
INSERT INTO t1 (t1_id) VALUES (1);
--#
-- source: t/window_functions.test:1892
INSERT INTO t1 (t1_id) VALUES (2);
--#
-- source: t/window_functions.test:1893
INSERT INTO t1 (t1_id) VALUES (3);
--#
-- source: t/window_functions.test:1894
INSERT INTO t1 (t1_id) VALUES (4);
--#
-- source: t/window_functions.test:1895
INSERT INTO t1 (t1_id) VALUES (5);
--#
-- source: t/window_functions.test:1899
SELECT t1_id, ROW_NUMBER() OVER () FROM t1;
--#
-- source: t/window_functions.test:1920
INSERT INTO t1 VALUES(1),(1),(2),(2);
--#
-- source: t/window_functions.test:1922
SELECT (SELECT COUNT(a) OVER (PARTITION BY a) FROM t1) FROM t1;
--#
-- source: t/window_functions.test:1925
SELECT SUM(1) OVER ();
--#
-- source: t/window_functions.test:1926
SELECT SUM(1.2) OVER ();
--#
-- source: t/window_functions.test:1927
SELECT SUM(CAST(4 as JSON)) OVER ();
--#
-- source: t/window_functions.test:1928
SELECT SUM('e') OVER ();
--#
-- source: t/window_functions.test:1929
SELECT SUM(1)   OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1930
SELECT SUM(1.2) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1931
SELECT SUM(CAST(4 as JSON)) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1932
SELECT SUM('e') OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1934
SELECT AVG(1) OVER ();
--#
-- source: t/window_functions.test:1935
SELECT AVG(1.2) OVER ();
--#
-- source: t/window_functions.test:1936
SELECT AVG(CAST(4 as JSON)) OVER ();
--#
-- source: t/window_functions.test:1937
SELECT AVG('e') OVER ();
--#
-- source: t/window_functions.test:1938
SELECT AVG(1)   OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1939
SELECT AVG(1.2) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1940
SELECT AVG(CAST(4 as JSON)) OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1941
SELECT AVG('e') OVER (ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:1946
SELECT i FROM t1 WHERE i IN ( SELECT CAST(  SUM(i) OVER (ROWS CURRENT ROW) AS UNSIGNED) FROM t1);
--#
-- source: t/window_functions.test:1947
SELECT i FROM t1 WHERE i IN ( SELECT CAST(0+SUM(i) OVER (ROWS CURRENT ROW) AS UNSIGNED) FROM t1);
--#
-- source: t/window_functions.test:1957
SELECT SUM(i) OVER w FROM t1
  WINDOW w AS (PARTITION BY j ORDER BY i ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING);
--#
-- source: t/window_functions.test:1963
CREATE TABLE t1 (pk INT, j INT, PRIMARY KEY (pk), KEY(j));
--#
-- source: t/window_functions.test:1964
INSERT INTO t1 values (1,2);
--#
-- source: t/window_functions.test:1965
SELECT LAST_VALUE(1) OVER (PARTITION BY t1.j), t2.pk FROM t1 LEFT JOIN
t1 as t2 ON t1.pk = t2.pk WHERE t1.pk=1;
--#
-- source: t/window_functions.test:1975
SELECT a, RANK() OVER (ORDER BY a) rank_asc,
RANK() OVER (ORDER BY a desc) rank_desc,
RANK() OVER (ORDER BY a) + RANK() OVER (ORDER BY a desc) rank_asc_desc FROM t1;
--#
-- source: t/window_functions.test:1987
INSERT INTO t VALUES(5);
--#
-- source: t/window_functions.test:1988
SELECT ROW_NUMBER () OVER (), COUNT(*) FROM t WHERE a < 5;
--#
-- source: t/window_functions.test:1993
CREATE TABLE t1(i INT, j INT, k INT);
--#
-- source: t/window_functions.test:1994
INSERT INTO t1 VALUES (1,1,1),(2,2,2),(3,3,3),(4,4,4);
--#
-- source: t/window_functions.test:1995
INSERT INTO t1 SELECT 10*i,j,5*j FROM t1 UNION SELECT 20*i,j,5*j FROM t1
UNION SELECT 30*i,j,5*j FROM t1;
--#
-- source: t/window_functions.test:1999
SELECT SUM(i) OVER W FROM t1 WINDOW w AS (PARTITION BY j ORDER BY i)
  ORDER BY SUM(i) OVER w;
--#
-- source: t/window_functions.test:2002
SELECT SUM(i) OVER W FROM t1 WINDOW w AS (PARTITION BY j ORDER BY i)
  ORDER BY 1+SUM(i) OVER w;
--#
-- source: t/window_functions.test:2005
SELECT SUM(SUM(i)) OVER W FROM t1 GROUP BY i WINDOW w AS (PARTITION BY i ORDER BY i)
  ORDER BY SUM(SUM(i)) OVER w;
--#
-- source: t/window_functions.test:2008
SELECT 1+SUM(SUM(i)) OVER W FROM t1 GROUP BY i WINDOW w AS (PARTITION BY i ORDER BY i)
  ORDER BY 1+SUM(SUM(i)) OVER w;
--#
-- source: t/window_functions.test:2011
SELECT 1+SUM(i) OVER W FROM t1 WINDOW w AS (PARTITION BY j ORDER BY i)
  ORDER BY SUM(i) OVER w;
--#
-- source: t/window_functions.test:2014
SELECT SUM(2+SUM(i)) OVER W FROM t1 GROUP BY j WINDOW w AS (PARTITION BY j ORDER BY j)
  ORDER BY SUM(2+SUM(i)) OVER w DESC;
--#
-- source: t/window_functions.test:2025
SELECT ROW_NUMBER() OVER () AS num FROM t HAVING (num = '2');
--#
-- source: t/window_functions.test:2027
SELECT ROW_NUMBER() OVER () FROM t HAVING ( ROW_NUMBER() OVER () = '2');
--#
-- source: t/window_functions.test:2034
INSERT INTO t1 VALUES (1,1),(2,2),(3,3),
                      (3,1),(2,2),(1,3);
--#
-- source: t/window_functions.test:2038
SELECT a,b, RANK() OVER (ORDER BY a), RANK() OVER (order BY a) FROM t1;
--#
-- source: t/window_functions.test:2044
SELECT a,b, RANK() OVER (ORDER BY a), RANK() OVER (ORDER BY b) FROM t1;
--#
-- source: t/window_functions.test:2064
SELECT * FROM t WHERE a IN (SELECT ROW_NUMBER() OVER () FROM t);
--#
-- source: t/window_functions.test:2065
SELECT * FROM t WHERE a IN (SELECT ROW_NUMBER() OVER () + 1 FROM t);
--#
-- source: t/window_functions.test:2074
SELECT * from t WHERE EXISTS(SELECT ROW_NUMBER() OVER () FROM t);
--#
-- source: t/window_functions.test:2079
SELECT * FROM t upper
    WHERE EXISTS(SELECT rn FROM (SELECT ROW_NUMBER() OVER () AS rn FROM t) ta
                 WHERE rn > upper.a);
--#
-- source: t/window_functions.test:2096
INSERT INTO t1 VALUES (1,1,1),(2,2,2);
--#
-- source: t/window_functions.test:2103
SELECT (SELECT ROW_NUMBER() OVER (ORDER BY upper.j) FROM t1 LIMIT 1)
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2107
SELECT (SELECT ROW_NUMBER() OVER (PARTITION BY upper.j) FROM t1 LIMIT 1)
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2110
SELECT (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.j DESC)
        FROM t1 LIMIT 1)
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2115
SELECT * FROM t1 AS upper
    WHERE (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
           FROM t1 LIMIT 1) = 1
           ;
--#
-- source: t/window_functions.test:2120
SELECT * FROM t1 AS upper
    WHERE (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
           FROM t1 LIMIT 1) = 2;
--#
-- source: t/window_functions.test:2127
SELECT FIRST_VALUE(j) OVER (ORDER BY 0 +
                            (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
                             FROM t1 LIMIT 1))
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2132
SELECT LAST_VALUE(j)  OVER (ORDER BY 0 +
                            (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
                             FROM t1 LIMIT 1))
    FROM t1 AS upper;
--#
-- source: t/window_functions.test:2137
SELECT * FROM t1 AS upper ORDER BY (0 + (SELECT FIRST_VALUE(upper.j) OVER (ORDER BY t1.i)
                                         FROM t1 LIMIT 1));
--#
-- source: t/window_functions.test:2147
SELECT LAST_VALUE((SELECT upper.j FROM t1 LIMIT 1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2150
SELECT FIRST_VALUE((SELECT upper.j FROM t1 LIMIT 1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2153
SELECT SUM(j + (SELECT upper.j FROM t1 LIMIT 1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2156
SELECT LAST_VALUE(1 IN (SELECT upper.j FROM t1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2159
SELECT LAST_VALUE(upper.j IN (SELECT 2 FROM t1)) OVER (ORDER BY i)
       FROM t1 AS upper;
--#
-- source: t/window_functions.test:2167
CREATE TABLE t(i INT, c VARCHAR(20));
--#
-- source: t/window_functions.test:2168
INSERT INTO t VALUES (1, 'abra'),(2, 'akaba'),(3, 'bravo'),(4, 'beg');
--#
-- source: t/window_functions.test:2169
SELECT i, SUBSTR(c,1,2), SUM(i) OVER (PARTITION BY SUBSTR(c,1,2)) `sum` FROM t;
--#
-- source: t/window_functions.test:2170
select I, substr(c,1,2), SUM(i) OVER (PARTITION BY SUBSTR(c,1,1)) `sum` FROM t;
--#
-- source: t/window_functions.test:2176
CREATE TABLE t1( i INT, j INT);
--#
-- source: t/window_functions.test:2177
INSERT INTO t1 VALUES (1,1),
                      (2,1),
                      (3,2),
                      (4,2),
                      (1,3),
                      (2,3),
                      (3,4),
                      (4,4);
--#
-- source: t/window_functions.test:2185
SELECT j AS Having_same_sum_of_i, SUM(i), SUM(SUM(i)) OVER (PARTITION BY SUM(i)) AS sum_sum
    FROM t1 GROUP BY j;
--#
-- source: t/window_functions.test:2193
CREATE TABLE t2(c INT, d INT);
--#
-- source: t/window_functions.test:2194
INSERT INTO t1 VALUES(1,1),(2,2);
--#
-- source: t/window_functions.test:2196
SELECT ROW_NUMBER() OVER (), c
FROM t1 LEFT JOIN t2 ON a = c GROUP BY c;
--#
-- source: t/window_functions.test:2198
SELECT ROW_NUMBER() OVER (), 'c'
FROM t1 LEFT JOIN t2 ON a = c GROUP BY 'c';
--#
-- source: t/window_functions.test:2207
INSERT INTO t VALUES (5,6), (1,7);
--#
-- source: t/window_functions.test:2208
SELECT (SELECT SUM(a) OVER ())  FROM t;
--#
-- source: t/window_functions.test:2209
SELECT (SELECT SUM(a) OVER () FROM t LIMIT 1)  FROM t;
--#
-- source: t/window_functions.test:2212
INSERT INTO t2 VALUES (10),(100);
--#
-- source: t/window_functions.test:2213
SELECT (SELECT SUM(a) OVER () FROM t2 LIMIT 1)  FROM t;
--#
-- source: t/window_functions.test:2215
DROP TABLE t, t2;
--#
-- source: t/window_functions.test:2218
INSERT INTO t VALUES (1,2), (4,5);
--#
-- source: t/window_functions.test:2224
SELECT AVG(SUM(a) OVER ()) FROM t;
--#
-- source: t/window_functions.test:2230
SELECT SUM(a) OVER () AS c, (SELECT SUM(c))  FROM t;
--#
-- source: t/window_functions.test:2235
SELECT SUM(a) OVER () AS c, SUM(c)  FROM t;
--#
-- source: t/window_functions.test:2238
SELECT SUM(a) OVER () AS c FROM t ORDER BY c;
--#
-- source: t/window_functions.test:2242
SELECT AVG(a+(SELECT SUM(a) OVER () FROM t LIMIT 1)) FROM t;
--#
-- source: t/window_functions.test:2246
SELECT SUM(a) OVER () AS c, (SELECT SUM(1 + (SELECT c FROM DUAL)))  FROM t;
--#
-- source: t/window_functions.test:2248
SELECT 1+SUM(a) OVER () AS c, (SELECT SUM(1 + (SELECT c FROM DUAL)))  FROM t;
--#
-- source: t/window_functions.test:2254
SELECT SUM(a) OVER () AS c, (SELECT 1 + (SELECT c FROM DUAL))  FROM t;
--#
-- source: t/window_functions.test:2256
SELECT 1+SUM(a) OVER () AS c, (SELECT 1 + (SELECT c FROM DUAL))  FROM t;
--#
-- source: t/window_functions.test:2263
CREATE TABLE t(a INT, b INT, c INT);
--#
-- source: t/window_functions.test:2264
INSERT INTO t VALUES (1,1,1),(1,2,3),(2,1,2),(2,2,3);
--#
-- source: t/window_functions.test:2267
SELECT RANK() OVER (PARTITION BY c ORDER BY c) FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2268
SELECT RANK() OVER (PARTITION BY c ORDER BY c) FROM t;
--#
-- source: t/window_functions.test:2269
SELECT RANK() OVER (PARTITION BY a ORDER BY b) FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2270
SELECT RANK() OVER (PARTITION BY a ORDER BY b) FROM t;
--#
-- source: t/window_functions.test:2271
SELECT RANK() OVER (PARTITION BY (a+b) ORDER BY (b+a)) FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2273
SELECT AVG(a), RANK() OVER (ORDER BY a) FROM t;
--#
-- source: t/window_functions.test:2275
SELECT AVG(a), SUM(AVG(a)) OVER (PARTITION BY a) FROM t;
--#
-- source: t/window_functions.test:2277
SELECT AVG(a), SUM(a) OVER () FROM t;
--#
-- source: t/window_functions.test:2288
SELECT i, SUM(i), 1+SUM(i), SUM(SUM(i)) OVER w, 1+SUM(SUM(i)) OVER w FROM t1
       GROUP BY i WINDOW w AS (PARTITION BY i);
--#
-- source: t/window_functions.test:2298
SELECT SUM(c/d), LAST_VALUE(SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2299
SELECT LAST_VALUE(SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2300
SELECT 1+FIRST_VALUE(SUM(c/d)) OVER (ORDER BY a)  FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2301
SELECT ROW_NUMBER() OVER () rn,
       1+FIRST_VALUE(SUM(c/d)) OVER (ORDER BY a) plus_fv,
       1+LAST_VALUE(SUM(c/d)) OVER (ORDER BY a) plus_lv FROM t GROUP BY a,b;
--#
-- source: t/window_functions.test:2310
INSERT INTO t1 VALUES (1,2),(3,4);
--#
-- source: t/window_functions.test:2311
SELECT a, SUM(b) FROM t1 GROUP BY a;
--#
-- source: t/window_functions.test:2312
SELECT a, SUM(b) FROM t1 GROUP BY a HAVING a=1;
--#
-- source: t/window_functions.test:2313
SELECT a, SUM(SUM(b)) OVER () FROM t1 GROUP BY a HAVING a=1;
--#
-- source: t/window_functions.test:2322
CREATE TABLE t (a INT , b INT as (ROW_NUMBER() OVER (ORDER BY a)));
--#
-- source: t/window_functions.test:2323
CREATE TABLE t (a INT DEFAULT NULL);
--#
-- source: t/window_functions.test:2324
INSERT INTO t VALUES (1),(2),(3),(4),(5);
--#
-- source: t/window_functions.test:2326
ALTER TABLE t ADD b INT AS (ROW_NUMBER() OVER (ORDER BY a));
--#
-- source: t/window_functions.test:2330
ALTER TABLE t ADD COLUMN b INT as (ROW_NUMBER() OVER (ORDER BY a));
--#
-- source: t/window_functions.test:2337
CREATE TABLE t1 (id INTEGER, sex CHAR(1), d DOUBLE);
--#
-- source: t/window_functions.test:2338
INSERT INTO t1 VALUES (1, 'M', 1.0);
--#
-- source: t/window_functions.test:2339
INSERT INTO t1 VALUES (2, 'F', 2.0);
--#
-- source: t/window_functions.test:2340
INSERT INTO t1 VALUES (3, 'F', 3.0);
--#
-- source: t/window_functions.test:2341
INSERT INTO t1 VALUES (4, 'F', 4.0);
--#
-- source: t/window_functions.test:2342
INSERT INTO t1 VALUES (5, 'M', 5.0);
--#
-- source: t/window_functions.test:2343
INSERT INTO t1 VALUES (10, NULL, 10.0);
--#
-- source: t/window_functions.test:2344
INSERT INTO t1 VALUES (11, NULL, 11.0);
--#
-- source: t/window_functions.test:2345
SELECT sex, id, PERCENT_RANK() OVER w, CUME_DIST() OVER w, SUM(d) OVER w
   FROM t1 WINDOW w AS (PARTITION BY sex ORDER BY id DESC ROWS
                        BETWEEN 1 PRECEDING AND CURRENT ROW);
--#
-- source: t/window_functions.test:2356
INSERT INTO t VALUES (1),(2);
--#
-- source: t/window_functions.test:2357
SELECT COUNT(*), ROW_NUMBER() OVER (ORDER BY a) AS rownum
    FROM t ORDER BY rownum;
--#
-- source: t/window_functions.test:2378
SELECT ROW_NUMBER() OVER ()
  FROM t1 AS alias1, t2 AS alias2
  WHERE alias1.a = 1
  ORDER BY alias2.a;
--#
-- source: t/window_functions.test:2391
SELECT alias1.a, alias2.a as ord_key_asc,
       ROW_NUMBER() OVER ()
  FROM t1 AS alias1, t2 AS alias2
  WHERE alias1.a = 1
  ORDER BY alias2.a;
--#
-- source: t/window_functions.test:2401
SELECT alias1.a, alias2.a as ord_key_asc,
       ROW_NUMBER() OVER (ORDER BY -alias2.a)
  FROM t1 AS alias1, t2 AS alias2
  WHERE alias1.a = 1
  ORDER BY alias2.a;
--#
-- source: t/window_functions.test:2416
CREATE TABLE t (
   col_date date
);
--#
-- source: t/window_functions.test:2420
INSERT INTO t VALUES ('2017-01-10'), ('2017-01-18');
--#
-- source: t/window_functions.test:2436
CREATE TABLE t (a INT PRIMARY KEY, b INT);
--#
-- source: t/window_functions.test:2437
INSERT INTO t VALUES(1, 1);
--#
-- source: t/window_functions.test:2438
SELECT NTILE (3) OVER (ORDER BY alias1.a), AVG(alias1.a)  OVER ()
   FROM t AS alias1 RIGHT JOIN t AS alias2 ON (alias1.a = alias2.b);
--#
-- source: t/window_functions.test:2444
INSERT INTO t2 VALUES(3);
--#
-- source: t/window_functions.test:2445
SELECT t1.a, t2.a FROM t1 LEFT JOIN t2 ON 0;
--#
-- source: t/window_functions.test:2446
SELECT t1.a, FIRST_VALUE(t2.a) OVER () FROM t1 LEFT JOIN t2 ON 0;
--#
-- source: t/window_functions.test:2448
DROP TABLE t, t1, t2;
--#
-- source: t/window_functions.test:2454
INSERT INTO t1 VALUES (1), (2), (3), (2);
--#
-- source: t/window_functions.test:2455
SELECT SUM(MAX(id)) OVER (ORDER BY MAX(id)) FROM t1;
--#
-- source: t/window_functions.test:2456
CREATE INDEX idx ON t1(id);
--#
-- source: t/window_functions.test:2458
SELECT SUM(MAX(id)) OVER (ORDER BY MAX(id)) AS ss FROM t1;
--#
-- source: t/window_functions.test:2466
SELECT NTILE(2) OVER (ORDER BY a) FROM t WHERE a = 1;
--#
-- source: t/window_functions.test:2467
SELECT CUME_DIST() OVER (ORDER BY a) FROM t WHERE a = 1;
--#
-- source: t/window_functions.test:2502
SELECT dt, FIRST_VALUE(dt) OVER w1 fv,
           CAST(FIRST_VALUE(ge) OVER w1 AS JSON) ge FROM test WHERE `pk` = 2 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2504
SELECT dt, FIRST_VALUE(dt) OVER w1,
           CAST(FIRST_VALUE(ge) OVER w1 AS JSON) ge FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2506
SELECT dt, FIRST_VALUE(CAST(dt AS TIME)) OVER w1 FROM test WHERE `pk` > 3 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2513
CREATE TABLE t(a int PRIMARY KEY, b date);
--#
-- source: t/window_functions.test:2514
INSERT INTO t VALUES (1, '1979-01-01');
--#
-- source: t/window_functions.test:2515
SELECT STRAIGHT_JOIN CUME_DIST() OVER (ORDER BY alias1.a)
   FROM t AS alias1 RIGHT JOIN t AS alias2 ON alias1.a = alias2.a
   WHERE  alias1.a = 1 ;
--#
-- source: t/window_functions.test:2518
INSERT INTO t VALUES (2, '1979-01-02'), (3, '1979-01-03');
--#
-- source: t/window_functions.test:2519
SELECT STRAIGHT_JOIN CUME_DIST() OVER (ORDER BY alias1.a)
   FROM t AS alias1 RIGHT JOIN t AS alias2 ON alias1.a = alias2.a
   WHERE  alias1.a > 1 ;
--#
-- source: t/window_functions.test:2531
SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn FROM t ORDER BY rn ;
--#
-- source: t/window_functions.test:2532
EXPLAIN             SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn FROM t ORDER BY rn ;
--#
-- source: t/window_functions.test:2537
SELECT ROW_NUMBER() OVER (ORDER BY AVG(a)) AS rn, SUM(AVG(a)) OVER (),
                           CUME_DIST() OVER (ORDER BY AVG(a)) FROM t ORDER BY rn;
--#
-- source: t/window_functions.test:2547
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w2), w1 AS (), w2 as (w1);
--#
-- source: t/window_functions.test:2551
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w2), w1 AS (w), w2 as (w1);
--#
-- source: t/window_functions.test:2555
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w1), w1 AS (w2), w2 as (w1);
--#
-- source: t/window_functions.test:2560
SELECT ROW_NUMBER() OVER w FROM t1 WINDOW w AS (w);
--#
-- source: t/window_functions.test:2563
SELECT ROW_NUMBER() OVER w
  FROM t1
  WINDOW w AS (w4), w5 AS (w4), w4 AS (), w3 AS (w2), w1 AS (w3), w2 as (w1);
--#
-- source: t/window_functions.test:2569
SELECT ROW_NUMBER() OVER w FROM t1 WINDOW w1 AS ();
--#
-- source: t/window_functions.test:2572
SELECT SUM(a) OVER w, ROW_NUMBER() OVER () FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:2575
SELECT SUM(a) OVER w2, ROW_NUMBER() OVER () FROM t1 WINDOW w AS ();
--#
-- source: t/window_functions.test:2579
SELECT SUM(a) OVER w1, ROW_NUMBER() OVER w2 FROM t1
  WINDOW w2 AS (),
         w1 AS (w2 ORDER BY a);
--#
-- source: t/window_functions.test:2584
SELECT SUM(a) OVER w1, ROW_NUMBER() OVER w2 FROM t1
  WINDOW w2 AS (),
         w1 AS (w22 ORDER BY a);
--#
-- source: t/window_functions.test:2589
CREATE TABLE tno (a INT);
--#
-- source: t/window_functions.test:2590
SELECT RANK() OVER () FROM tno;
--#
-- source: t/window_functions.test:2591
SELECT DENSE_RANK() OVER () FROM tno;
--#
-- source: t/window_functions.test:2592
SELECT PERCENT_RANK() OVER () FROM tno;
--#
-- source: t/window_functions.test:2593
SELECT CUME_DIST() OVER () FROM tno;
--#
-- source: t/window_functions.test:2594
INSERT INTO tno VALUES(20);
--#
-- source: t/window_functions.test:2599
INSERT INTO tno VALUES(20),(21),(21),(null);
--#
-- source: t/window_functions.test:2600
SELECT RANK() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2601
SELECT DENSE_RANK() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2602
SELECT PERCENT_RANK() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2603
SELECT CUME_DIST() OVER (PARTITION BY a) FROM tno;
--#
-- source: t/window_functions.test:2604
DROP TABLE tno;
--#
-- source: t/window_functions.test:2606
SELECT RANK() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2607
SELECT DENSE_RANK() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2608
SELECT PERCENT_RANK() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2609
SELECT CUME_DIST() OVER () FROM (SELECT 1) t;
--#
-- source: t/window_functions.test:2634
INSERT INTO t VALUES (1,2),(3,4);
--#
-- source: t/window_functions.test:2636
SELECT COUNT(*) AS count,
   ROW_NUMBER() OVER (ORDER BY b) AS rn
   FROM t ORDER BY b;
--#
-- source: t/window_functions.test:2639
SELECT 1 UNION
 (SELECT ROW_NUMBER() OVER ( ORDER BY b ) AS rn    FROM t ORDER BY b);
--#
-- source: t/window_functions.test:2648
CREATE TABLE AA (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_dec_key decimal(20,4) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_dec_key (col_dec_key),
  KEY col_varchar_key (col_varchar_key,pk)
) ENGINE=InnoDB AUTO_INCREMENT=11;
--#
-- source: t/window_functions.test:2657
INSERT INTO AA VALUES(10,6473.2230,'a');
--#
-- source: t/window_functions.test:2659
CREATE TABLE D (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) NOT NULL,
  col_int_key int(11) NOT NULL,
  col_dec decimal(20,4) NOT NULL,
  col_dec_key decimal(20,4) NOT NULL,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_int_key (col_int_key),
  KEY col_dec_key (col_dec_key),
  KEY col_varchar_key (col_varchar_key,col_int_key)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2673
INSERT INTO D VALUES
(1,5,4,4090.3920,5170.7060,'q','q'),(2,8,3,2634.3480,695.3360,'e','e');
--#
-- source: t/window_functions.test:2678
UPDATE
D AS OUTR1 LEFT JOIN D AS OUTR2
ON ( OUTR1 . pk = OUTR2 . col_int_key )
SET OUTR1.col_varchar_key = 0
WHERE OUTR1 . col_int_key < (
SELECT DISTINCT FIRST_VALUE(7) OVER (  ) AS y
FROM AA AS INNR1
WHERE OUTR2 . col_dec_key <= 6
ORDER BY INNR1 . col_varchar_key LIMIT 1);
--#
-- source: t/window_functions.test:2690
DROP TABLE AA, D;
--#
-- source: t/window_functions.test:2696
CREATE TABLE G (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=innodb AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2702
INSERT INTO G VALUES (1,7);
--#
-- source: t/window_functions.test:2704
CREATE TABLE H (
  col_varchar_10_utf8 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  col_varchar_10_latin1 varchar(10) DEFAULT NULL,
  pk int(11) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (pk)
) ENGINE=innodb AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2711
INSERT INTO H VALUES('RDDGR','so',1);
--#
-- source: t/window_functions.test:2713
SELECT
alias1 . col_varchar_10_latin1 AS field1,
NTH_VALUE(alias2.col_int, 4) OVER ( ORDER BY alias1.col_varchar_10_utf8 ASC )
AS field2
FROM  ( SELECT * FROM  H  ) AS  alias1  LEFT  JOIN ( SELECT * FROM  G  ) AS
alias2
ON  alias1 . pk =  alias2 . pk
WHERE  alias1 . pk = 1;
--#
-- source: t/window_functions.test:2722
DROP TABLE G,H;
--#
-- source: t/window_functions.test:2732
SELECT MAX(row_number() OVER ()) FROM t;
--#
-- source: t/window_functions.test:2734
SELECT MIN(rank() OVER (ORDER BY a)) FROM t;
--#
-- source: t/window_functions.test:2736
SELECT BIT_AND(rank() OVER (ORDER BY a)) FROM t;
--#
-- source: t/window_functions.test:2738
SELECT MIN(a),SUM(rank() OVER (ORDER BY a)) FROM t GROUP BY a;
--#
-- source: t/window_functions.test:2746
CREATE TABLE t(pk int PRIMARY KEY, col_int int, col_varchar varchar(10));
--#
-- source: t/window_functions.test:2762
CREATE TABLE t1 (a INT, d CHAR(1));
--#
-- source: t/window_functions.test:2779
CREATE TABLE t (a int, b int, c int);
--#
-- source: t/window_functions.test:2780
INSERT INTO t VALUES (5,6,1),(NULL,6,1),(4,6,1),(5,6,1),(NULL,6,1);
--#
-- source: t/window_functions.test:2782
SELECT  ROW_NUMBER() OVER ( ORDER BY a ) AS f1,
   RANK() OVER ( ORDER BY c ) AS f2,
   LEAD(c) OVER ( ORDER BY a ROWS UNBOUNDED PRECEDING ) AS f7
   FROM t;
--#
-- source: t/window_functions.test:2795
CREATE TABLE t (a int, b int);
--#
-- source: t/window_functions.test:2796
INSERT INTO t values (1,2),(3,4);
--#
-- source: t/window_functions.test:2797
SELECT RANK() OVER w1 AS rnk FROM t
   WINDOW w1 AS (ORDER BY AVG(a))
   ORDER BY b;
--#
-- source: t/window_functions.test:2807
CREATE TABLE t1(a int, b int);
--#
-- source: t/window_functions.test:2808
CREATE TABLE t2(a int, b int);
--#
-- source: t/window_functions.test:2810
SELECT ROW_NUMBER() OVER ( ORDER BY t1.a ) AS rn
FROM t1, t2 WHERE t1.a = 1 GROUP BY t1.a;
--#
-- source: t/window_functions.test:2837
CREATE TABLE t (a int, b varchar(10));
--#
-- source: t/window_functions.test:2838
INSERT INTO t VALUES (1, 'are'), (2, 'not'), (3, 'have');
--#
-- source: t/window_functions.test:2840
SELECT a AS field1, ROW_NUMBER() OVER () AS field2 FROM t
    HAVING field1 >= 2;
--#
-- source: t/window_functions.test:2844
SELECT a AS field1, ROW_NUMBER() OVER () AS field2 FROM t
    HAVING field1 >= 2 ORDER BY field1;
--#
-- source: t/window_functions.test:2852
CREATE TABLE a (pk int PRIMARY KEY, c varchar(10));
--#
-- source: t/window_functions.test:2853
INSERT INTO a VALUES (6, 's');
--#
-- source: t/window_functions.test:2855
CREATE TABLE b (pk int PRIMARY KEY,  c varchar(255));
--#
-- source: t/window_functions.test:2856
INSERT INTO b VALUES (9,'s');
--#
-- source: t/window_functions.test:2865
SELECT ROW_NUMBER() OVER (ORDER BY a.c)
FROM  a LEFT JOIN b
      ON a.c = b.c
      WHERE (b.pk IS NULL AND a.pk IN (6));
--#
-- source: t/window_functions.test:2880
CREATE TABLE `B` (
  `col_varchar_255_utf8_2` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_10_latin1_2` varchar(10) DEFAULT NULL,
  `col_datetime_2` datetime DEFAULT NULL,
  `col_varchar_255_utf8` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_date` date DEFAULT NULL,
  `col_varchar_10_utf8_2` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_date_2` date DEFAULT NULL,
  `col_varchar_255_latin1_2` varchar(255) DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_int` int(11) DEFAULT NULL,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_datetime` datetime DEFAULT NULL,
  `col_int_2` int(11) DEFAULT NULL,
  `col_varchar_10_latin1` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`pk`)
);
--#
-- source: t/window_functions.test:2899
INSERT INTO `B` VALUES ('HGEFW','q','0000-00-00 00:00:00','eejtkhpxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfclj','0000-00-00','LWMHN','2008-12-21','think',1,566820864,'had','ejtkhpxkwzyojewtgv','2004-12-22 11:23:12',NULL,'some'),('right','jtkhpxkwzy','2003-09-07 00:00:00','f','0000-00-00','COOVF','2007-02-11','FHOLA',2,2116878336,'MFLPA','tkhpxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejh','0000-00-00 00:00:00',NULL,'q'),('EYIBI','that','2005-06-13 00:00:00','NDQUO','0000-00-00','can','0000-00-00','but',3,1827930112,'khpxkwzyoj','t','2004-06-11 18:07:10',4,'SMAVA'),
('hpxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbp','because','2002-04-01 19:39:00','pxkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdf',NULL,'were','0000-00-00','c',4,1662451712,'was','k','2008-02-01 19:50:06',504299520,'QSKDM'),
('xkwzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxq','kwzyojewtg','2003-12-17 19:44:49','wzyojewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxr','0000-00-00','this',NULL,'was',5,8,'n','zyojewtgvasnskcrutdamugrogyzzsaemys','2005-01-01 09:01:55',9,'yojewtgvas');
--#
-- source: t/window_functions.test:2903
CREATE TABLE `C` (
  `col_varchar_10_latin1` varchar(10) DEFAULT NULL,
  `col_varchar_255_utf8` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_255_utf8_2` varchar(255) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_varchar_10_utf8` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_int_2` int(11) DEFAULT NULL,
  `col_datetime_2` datetime DEFAULT NULL,
  `col_datetime` datetime DEFAULT NULL,
  `col_int` int(11) DEFAULT NULL,
  `pk` int(11) NOT NULL AUTO_INCREMENT,
  `col_varchar_255_latin1_2` varchar(255) DEFAULT NULL,
  `col_varchar_10_latin1_2` varchar(10) DEFAULT NULL,
  `col_varchar_255_latin1` varchar(255) DEFAULT NULL,
  `col_varchar_10_utf8_2` varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  `col_date_2` date DEFAULT NULL,
  `col_date` date DEFAULT NULL,
  PRIMARY KEY (`pk`)
);
--#
-- source: t/window_functions.test:2922
INSERT INTO `C` VALUES ('k','really','why','ojewtgvasn',NULL,'0000-00-00 00:00:00','2001-05-24 20:56:12',NULL,1,'jewtgvasnskcrutd','ZUNYZ','ewtgvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabe','TXHCF','0000-00-00',NULL),('ZBNMG','XMXMV','n','SCNZH',NULL,'2000-09-17 13:22:44',NULL,NULL,2,'x','TFSXR','your','wtgvasnskc',NULL,'2002-11-15'),('you\'re','that','JGMQN','l',1459224576,'0000-00-00 00:00:00','0000-00-00 00:00:00',8,3,'DAGUZ','n','so','tgvasnskcr','2006-02-23',NULL),('m','p','gvasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtk','had',1,'2009-01-25 20:33:11','2007-06-19 00:00:00',NULL,4,'but','z','vasnskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyyb','ZDDNE',NULL,'0000-00-00'),
('asnskcrutd','snskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpboz','MBLMH','y',105709568,'0000-00-00 00:00:00','0000-00-00 00:00:00',8,5,'nskcrutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpboza','w','WKIYR','RPKKU','0000-00-00',NULL),('HEYZU','k','f','BUHCS',-2118909952,'2005-11-17 00:00:00','2006-05-16 08:41:57',NULL,6,'d','would','g','skcrutdamu','0000-00-00','0000-00-00'),
('kcrutdamug','z','crutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqj','JGBPK',-1850474496,NULL,'2005-05-04 18:27:48',NULL,7,'rutdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwc','l','utdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcu','d','0000-00-00','0000-00-00'),
('was','RSLDR','JXEJC','we',1694302208,'0000-00-00 00:00:00','2008-12-03 15:30:21',1471545344,8,'tdamugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcug','ZNFUY','OEMYE','n','2003-09-17','2003-05-16'),('QNZIQ','damugrogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcuge','e','WXMGG',NULL,'0000-00-00 00:00:00',NULL,1,9,'well','amugrogyzz','a','mugrogyzzs','0000-00-00','2002-12-16'),
('ugrogyzzsa','grogyzzsaemysmyzomflzilnslxzvupfxrajygqpclheykudxgaloqoaaeirdfcljrcqdrciywuiaapvivsmnlvcsfognnabeubyprqcfadvzrjzhaanyybmbhzwohfockjujddqwqjyzxeehuuwqvnyfejvjqzdvjjatukdbpiiabrdqveoesihupydtktqmkglyemowxmzkymvicqwnriwvvsarcpejhamxqxroligwvcpbozailwcugeoplt','so','GZONQ',-1601634304,'2009-01-13 17:43:56','2004-01-05 00:00:00',NULL,10,'would','because','of','rogyzzsaem','2009-03-07','0000-00-00');
--#
-- source: t/window_functions.test:2932
SELECT DISTINCT MAX( table2.`col_varchar_255_utf8` ) AS max1 ,
                MIN( table1.`col_date` ) AS min1 ,
                AVG( table2.`col_int` ) AS avg1 ,
                MAX( table1.`col_varchar_255_utf8_2` ) AS max2 ,
                table2.`col_varchar_255_utf8`  ,
                FIRST_VALUE( table1. `col_varchar_255_utf8` )  OVER (ORDER BY MAX( table2.`col_varchar_255_utf8` ),
                                                                              MIN( table1.`col_date` ),
                                                                              AVG( table2.`col_int` ),
                                                                              MAX( table1.`col_varchar_255_utf8_2` ),
                                                                              table2.`col_varchar_255_utf8` ) AS 1st_val
    FROM  C AS table1 LEFT JOIN
          B AS table2 ON  table1.`col_int_2` < table2.`col_int_2`
    GROUP BY  table2.`col_varchar_255_utf8`,  table1.`col_varchar_255_utf8`;
--#
-- source: t/window_functions.test:2947
DROP TABLE C,B;
--#
-- source: t/window_functions.test:2952
CREATE TABLE t (a int PRIMARY KEY, b varchar(10), KEY idx1 (b));
--#
-- source: t/window_functions.test:2953
INSERT INTO t VALUES (2,'b'),(1,'back'),(5,'think'),(4,'v'),(3,'y');
--#
-- source: t/window_functions.test:2955
SELECT  LAG(b) OVER () AS wf_lag,
        ROW_NUMBER() OVER () AS wf_rn
        FROM t
        WHERE b LIKE ('_') AND a=2;
--#
-- source: t/window_functions.test:2965
CREATE TABLE t1 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_int int(11) DEFAULT NULL,
  col_datetime datetime DEFAULT NULL,
  PRIMARY KEY (pk)
);
--#
-- source: t/window_functions.test:2972
INSERT INTO t1 VALUES (1,8,'2004-03-26 11:59:45'),(2,-692387840,'2000-11-03
14:56:50'),(3,8,'2008-04-11 14:04:45'),(4,-660865024,'2004-08-11
07:07:20'),(5,9,'2001-04-11 00:00:00');
--#
-- source: t/window_functions.test:2976
CREATE TEMPORARY TABLE t2 (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col1 varchar(10) CHARACTER SET utf8mb3 DEFAULT NULL,
  PRIMARY KEY (pk)
) ENGINE=Memory;
--#
-- source: t/window_functions.test:2982
INSERT INTO t2 VALUES (1,'ntdajwwdda');
--#
-- source: t/window_functions.test:2984
SELECT LEAD(t2.col1, 5)
 OVER ( ORDER BY t1.col_int DESC ) as lead1 ,
t1.pk, LEAD(t1.pk, 4) OVER ( PARTITION BY t1.col_int ORDER BY t1.col_int
 ) as lead2 FROM  t1 RIGHT JOIN t2 ON t1.pk=t2.pk
WHERE  t2.pk IS NOT NULL;
--#
-- source: t/window_functions.test:2992
CREATE TABLE t1 (
pk INTEGER NOT NULL AUTO_INCREMENT,
col1 varchar(255) DEFAULT NULL,
PRIMARY KEY (pk)
)DEFAULT CHARSET=latin1;
--#
-- source: t/window_functions.test:2997
INSERT INTO t1 VALUES (1,'I\'ll'),(2,'BORKU'),(3,'HZISF'),(4,'q'),(5,'o'),
       (6,'now'),(7,'WIBYB'),(8,'could'),(9,'were'),(10,'on'),(11,'HYADL'),
       (12,'l'),(13,'asdas'),(14,'n'),(16,'my'),(17,'NNTTK'),(18,'as'),
       (19,'TOAAB'),(20,'asdas'),(21,'well'),(22,'i'),(23,'u'),(24,'e'),
       (25,'o'),(26,'c'),(28,'YLZRI'),(29,'well'),(30,'want'),(31,'with'),
       (32,'VMVLI'),(33,'right'),(34,'llotd'),(35,'DNLWV'),(36,'SIPKW'),
       (37,'o'),(38,'mean'),(39,'asdas'),(40,'asdas');
--#
-- source: t/window_functions.test:3007
SELECT NTH_VALUE(view_t1.col1,2) OVER (), view_t1.col1, view_t1.pk FROM view_t1 LEFT JOIN t1
ON  view_t1.pk = t1.pk WHERE t1.pk BETWEEN 4 AND 10 AND t1.pk IN (4);
--#
-- source: t/window_functions.test:3022
SELECT  RANK() OVER ( ORDER BY a ) + 1 AS rank_expr FROM t1, t2;
--#
-- source: t/window_functions.test:3029
CREATE TABLE t1 (a int, b float);
--#
-- source: t/window_functions.test:3031
INSERT INTO t1 VALUES
   (4,12),(5,2),(9,14),(12,10),(6,8),(5,7),(2,15),(2,15),(15,11),(14,5),(14,240),
   (1,10),(14,5),(5,9),(1,11),(2,5),(11,9),(13,13),(6,187),(8,12),(10,12),(15,14),
   (50,4),(14,3),(166,2),(15,13),(10,12),(48,4),(13,3),(7,10);
--#
-- source: t/window_functions.test:3036
SELECT a, b, LEAD (b, 1) OVER (ORDER BY a,b ASC) AS c FROM t1 a ORDER BY a, b, c;
--#
-- source: t/window_functions.test:3037
SELECT a, b, LEAD (b, 1) OVER (PARTITION BY NULL ORDER BY a,b ASC) AS c FROM t1 a ORDER BY a, b, c;
--#
-- source: t/window_functions.test:3045
CREATE TABLE CC (
  pk int(11) NOT NULL AUTO_INCREMENT,
  col_varchar_key varchar(1) NOT NULL,
  col_varchar varchar(1) NOT NULL,
  PRIMARY KEY (pk),
  KEY col_varchar_key (col_varchar_key)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4;
--#
-- source: t/window_functions.test:3052
INSERT INTO CC VALUES
(10,'v','v'),(18,'a','a'),(19,'v','v'),(20,'u','u'),(21,'s','s'),(22,'y','y'),
(23,'z','z'),(28,'y','y');
--#
-- source: t/window_functions.test:3056
SELECT  MAX( col_varchar_key  )  AS field1  FROM CC  AS alias1
 HAVING field1 <>  5;
--#
-- source: t/window_functions.test:3059
CREATE OR REPLACE VIEW v1 AS
 SELECT  MAX( col_varchar_key  )  AS field1  FROM CC  AS alias1
  HAVING field1  <>  5;
--#
-- source: t/window_functions.test:3066
DROP TABLE CC;
--#
-- source: t/window_functions.test:3073
CREATE TABLE t(v INT);
--#
-- source: t/window_functions.test:3074
INSERT INTO t VALUES (NULL), (3);
--#
-- source: t/window_functions.test:3075
SELECT SUM((SELECT v FROM t LIMIT 1)) OVER ();
--#
-- source: t/window_functions.test:3086
CREATE TABLE t1(a DECIMAL(4,2));
--#
-- source: t/window_functions.test:3091
CREATE TABLE t1(a REAL);
--#
-- source: t/window_functions.test:3092
INSERT INTO t1 VALUES(1.0);
--#
-- source: t/window_functions.test:3097
INSERT INTO t1 VALUES('00:00:01');
--#
-- source: t/window_functions.test:3106
CREATE TABLE t1(a JSON);
--#
-- source: t/window_functions.test:3118
INSERT INTO t1 values (2);
--#
-- source: t/window_functions.test:3120
INSERT INTO t1 values (3);
--#
-- source: t/window_functions.test:3122
INSERT INTO t1 values (4);
--#
-- source: t/window_functions.test:3125
SELECT i, i+1, SUM(i) OVER () FROM t1 GROUP BY i WITH ROLLUP;
--#
-- source: t/window_functions.test:3134
INSERT INTO t VALUES (1,1), (1,2), (2,3), (2,4), (2,5), (2,6), (3,7), (3,11), (4,8);
--#
-- source: t/window_functions.test:3137
SELECT * FROM (SELECT b, RANK() OVER (ORDER BY b) AS c FROM t GROUP BY a,b) s1 UNION
              (SELECT b, MAX(a) AS c FROM t GROUP BY a,b ) ORDER BY b;
--#
-- source: t/window_functions.test:3144
CREATE TABLE t (col_int int) ;
