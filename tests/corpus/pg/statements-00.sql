-- PostgreSQL regression corpus shard.
-- Statements extracted from the PostgreSQL 16.2
-- regression suite (src/test/regress/sql, tag
-- REL_16_2) by tools/extract_pg_regress.py.
-- PostgreSQL License; see the PostgreSQL source
-- distribution for the license text.
-- Every statement here agrees with the PostgreSQL
-- 16.2 oracle verdict (both accept with round-trip,
-- or both reject). Known gaps live in
-- full_harvest.sql and tools/pg_known_gaps.txt.
--#
-- source: select.sql:8
SELECT * FROM onek
   WHERE onek.unique1 < 10
   ORDER BY onek.unique1;
--#
-- source: select.sql:65
ANALYZE onek2;
--#
-- source: select.sql:74
SELECT onek2.* FROM onek2 WHERE onek2.unique1 < 10;
--#
-- source: select.sql:86
SELECT onek2.unique1, onek2.stringu1 FROM onek2
   WHERE onek2.unique1 > 980;
--#
-- source: select.sql:114
select foo from (select 1 offset 0) as foo;
--#
-- source: select.sql:115
select foo from (select null offset 0) as foo;
--#
-- source: select.sql:116
select foo from (select 'xyzzy',1,null offset 0) as foo;
--#
-- source: select.sql:121
select * from onek, (values(147, 'RFAAAA'), (931, 'VJAAAA')) as v (i, j)
    WHERE onek.unique1 = v.i and onek.stringu1 = v.j;
--#
-- source: select.sql:126
select * from onek,
  (values ((select i from
    (values(10000), (2), (389), (1000), (2000), ((select 10029))) as foo(i)
    order by i asc limit 1))) bar (i)
  where onek.unique1 = bar.i;
--#
-- source: select.sql:133
select * from onek
    where (unique1,ten) in (values (1,1), (20,0), (99,9), (17,99))
    order by unique1;
--#
-- source: select.sql:138
VALUES (1,2), (3,4+4), (7,77.7);
--#
-- source: select.sql:140
VALUES (1,2), (3,4+4), (7,77.7)
UNION ALL
SELECT 2+2, 57
UNION ALL
TABLE int8_tbl;
--#
-- source: select.sql:148
INSERT INTO nocols DEFAULT VALUES;
--#
-- source: select.sql:155
CREATE TEMP TABLE foo (f1 int);
--#
-- source: select.sql:157
INSERT INTO foo VALUES (42),(3),(10),(7),(null),(null),(1);
--#
-- source: select.sql:159
SELECT * FROM foo ORDER BY f1;
--#
-- source: select.sql:160
SELECT * FROM foo ORDER BY f1 ASC;
--#
-- source: select.sql:161
SELECT * FROM foo ORDER BY f1 NULLS FIRST;
--#
-- source: select.sql:162
SELECT * FROM foo ORDER BY f1 DESC;
--#
-- source: select.sql:163
SELECT * FROM foo ORDER BY f1 DESC NULLS LAST;
--#
-- source: select.sql:166
CREATE INDEX fooi ON foo (f1);
--#
-- source: select.sql:174
DROP INDEX fooi;
--#
-- source: select.sql:175
CREATE INDEX fooi ON foo (f1 DESC);
--#
-- source: select.sql:183
CREATE INDEX fooi ON foo (f1 DESC NULLS LAST);
--#
-- source: select.sql:195
explain (costs off)
select * from onek2 where unique2 = 11 and stringu1 = 'ATAAAA';
--#
-- source: select.sql:197
select * from onek2 where unique2 = 11 and stringu1 = 'ATAAAA';
--#
-- source: select.sql:199
explain (costs off, analyze on, timing off, summary off)
select * from onek2 where unique2 = 11 and stringu1 = 'ATAAAA';
--#
-- source: select.sql:201
explain (costs off)
select unique2 from onek2 where unique2 = 11 and stringu1 = 'ATAAAA';
--#
-- source: select.sql:203
select unique2 from onek2 where unique2 = 11 and stringu1 = 'ATAAAA';
--#
-- source: select.sql:205
explain (costs off)
select * from onek2 where unique2 = 11 and stringu1 < 'B';
--#
-- source: select.sql:207
select * from onek2 where unique2 = 11 and stringu1 < 'B';
--#
-- source: select.sql:208
explain (costs off)
select unique2 from onek2 where unique2 = 11 and stringu1 < 'B';
--#
-- source: select.sql:210
select unique2 from onek2 where unique2 = 11 and stringu1 < 'B';
--#
-- source: select.sql:216
explain (costs off)
select unique2 from onek2 where unique2 = 11 and stringu1 < 'C';
--#
-- source: select.sql:218
select unique2 from onek2 where unique2 = 11 and stringu1 < 'C';
--#
-- source: select.sql:226
explain (costs off)
select unique1, unique2 from onek2
  where (unique2 = 11 or unique1 = 0) and stringu1 < 'B';
--#
-- source: select.sql:229
select unique1, unique2 from onek2
  where (unique2 = 11 or unique1 = 0) and stringu1 < 'B';
--#
-- source: select.sql:231
explain (costs off)
select unique1, unique2 from onek2
  where (unique2 = 11 and stringu1 < 'B') or unique1 = 0;
--#
-- source: select.sql:234
select unique1, unique2 from onek2
  where (unique2 = 11 and stringu1 < 'B') or unique1 = 0;
--#
-- source: select.sql:242
SELECT 1 AS x ORDER BY x;
--#
-- source: select.sql:248
select sillysrf(42);
--#
-- source: select.sql:249
select sillysrf(-1) order by 1;
--#
-- source: select.sql:255
select * from (values (2),(null),(1)) v(k) where k = k order by k;
--#
-- source: select.sql:256
select * from (values (2),(null),(1)) v(k) where k = k;
--#
-- source: select.sql:263
explain (costs off) select * from list_parted_tbl;
--#
-- source: select.sql:264
drop table list_parted_tbl;
--#
-- source: create_table.sql:6
CREATE TABLE unknowntab (
	u unknown    
);
--#
-- source: create_table.sql:18
CREATE TEMPORARY TABLE unlogged2 (a int primary key);
--#
-- source: create_table.sql:19
SELECT relname, relkind, relpersistence FROM pg_class WHERE relname ~ '^unlogged\d' ORDER BY relname;
--#
-- source: create_table.sql:23
DROP TABLE unlogged2;
--#
-- source: create_table.sql:24
INSERT INTO unlogged1 VALUES (42);
--#
-- source: create_table.sql:27
CREATE TABLE pg_temp.implicitly_temp (a int primary key);
--#
-- source: create_table.sql:28
CREATE TEMP TABLE explicitly_temp (a int primary key);
--#
-- source: create_table.sql:29
CREATE TEMP TABLE pg_temp.doubly_temp (a int primary key);
--#
-- source: create_table.sql:30
CREATE TEMP TABLE public.temp_to_perm (a int primary key);
--#
-- source: create_table.sql:31
DROP TABLE unlogged1, public.unlogged2;
--#
-- source: create_table.sql:33
CREATE TABLE as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
--#
-- source: create_table.sql:35
CREATE TABLE IF NOT EXISTS as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
--#
-- source: create_table.sql:36
DROP TABLE as_select1;
--#
-- source: create_table.sql:41
SELECT * FROM as_select1;
--#
-- source: create_table.sql:54
SELECT firstc, lastc FROM extra_wide_table;
--#
-- source: create_table.sql:57
CREATE TABLE withoid() WITH OIDS;
--#
-- source: create_table.sql:62
DROP TABLE withoutoid;
--#
-- source: create_table.sql:67
CREATE TABLE default_expr_column (id int DEFAULT (id));
--#
-- source: create_table.sql:68
CREATE TABLE default_expr_column (id int DEFAULT (bar.id));
--#
-- source: create_table.sql:69
CREATE TABLE default_expr_agg_column (id int DEFAULT (avg(id)));
--#
-- source: create_table.sql:71
CREATE TABLE default_expr_non_column (a int DEFAULT (avg(non_existent)));
--#
-- source: create_table.sql:73
CREATE TABLE default_expr_agg (a int DEFAULT (avg(1)));
--#
-- source: create_table.sql:77
CREATE TABLE default_expr_agg (a int DEFAULT (generate_series(1,3)));
--#
-- source: create_table.sql:80
BEGIN;
--#
-- source: create_table.sql:81
CREATE TABLE remember_create_subid (c int);
--#
-- source: create_table.sql:82
SAVEPOINT q;
--#
-- source: create_table.sql:82
DROP TABLE remember_create_subid;
--#
-- source: create_table.sql:82
ROLLBACK TO q;
--#
-- source: create_table.sql:83
COMMIT;
--#
-- source: create_table.sql:87
CREATE TABLE remember_node_subid (c int);
--#
-- source: create_table.sql:89
ALTER TABLE remember_node_subid ALTER c TYPE bigint;
--#
-- source: create_table.sql:90
DROP TABLE remember_node_subid;
--#
-- source: create_table.sql:208
SELECT relkind FROM pg_class WHERE relname = 'partitioned';
--#
-- source: create_table.sql:224
INSERT INTO partitioned2 VALUES (1, 'hello');
--#
-- source: create_table.sql:228
DROP TABLE partitioned, partitioned2;
--#
-- source: create_table.sql:237
explain (costs off)
select * from partitioned where row(a,b)::partitioned = '(1,2)'::partitioned;
--#
-- source: create_table.sql:239
drop table partitioned;
--#
-- source: create_table.sql:248
explain (costs off)
select * from partitioned where partitioned = '(1,2)'::partitioned;
--#
-- source: create_table.sql:261
alter table partitioned drop column a;
--#
-- source: create_table.sql:267
table partitioned;
--#
-- source: create_table.sql:313
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES IN ();
--#
-- source: create_table.sql:328
DROP TABLE bools;
--#
-- source: create_table.sql:337
DROP TABLE moneyp;
--#
-- source: create_table.sql:346
DROP TABLE bigintp;
--#
-- source: create_table.sql:410
CREATE TABLE unparted (
	a int
);
--#
-- source: create_table.sql:415
DROP TABLE unparted;
--#
-- source: create_table.sql:422
DROP TABLE temp_parted;
--#
-- source: create_table.sql:436
INSERT INTO list_parted2 VALUES('X');
--#
-- source: create_table.sql:465
INSERT INTO range_parted2 VALUES (85);
--#
-- source: create_table.sql:515
SELECT attname, attislocal, attinhcount FROM pg_attribute
  WHERE attrelid = 'part_a'::regclass and attnum > 0
  ORDER BY attnum;
--#
-- source: create_table.sql:535
SELECT conislocal, coninhcount FROM pg_constraint WHERE conrelid = 'part_b'::regclass ORDER BY conislocal, coninhcount;
--#
-- source: create_table.sql:538
ALTER TABLE parted ADD CONSTRAINT check_b CHECK (b >= 0);
--#
-- source: create_table.sql:539
SELECT conislocal, coninhcount FROM pg_constraint WHERE conrelid = 'part_b'::regclass;
--#
-- source: create_table.sql:542
ALTER TABLE part_b DROP CONSTRAINT check_a;
--#
-- source: create_table.sql:543
ALTER TABLE part_b DROP CONSTRAINT check_b;
--#
-- source: create_table.sql:548
ALTER TABLE parted DROP CONSTRAINT check_a, DROP CONSTRAINT check_b;
--#
-- source: create_table.sql:561
insert into parted_notnull_inh_test (b) values (null);
--#
-- source: create_table.sql:564
drop table parted_notnull_inh_test;
--#
-- source: create_table.sql:572
drop table parted_boolean_col;
--#
-- source: create_table.sql:583
drop table parted_collate_must_match;
--#
-- source: create_table.sql:598
drop table test_part_coll_posix;
--#
-- source: create_table.sql:620
DROP TABLE unbounded_range_part;
--#
-- source: create_table.sql:627
DROP TABLE range_parted4;
--#
-- source: create_table.sql:638
INSERT INTO partkey_t VALUES (100);
--#
-- source: create_table.sql:639
INSERT INTO partkey_t VALUES (200);
--#
-- source: create_table.sql:642
DROP TABLE parted, list_parted, range_parted, list_parted2, range_parted2, range_parted3;
--#
-- source: create_table.sql:643
DROP TABLE partkey_t, hash_parted, hash_parted2;
--#
-- source: create_table.sql:651
SELECT obj_description('parted_col_comment'::regclass);
--#
-- source: create_table.sql:653
DROP TABLE parted_col_comment;
--#
-- source: create_table.sql:662
DROP TABLE arrlp;
--#
-- source: create_table.sql:669
drop table boolspart;
--#
-- source: create_table.sql:677
drop table perm_parted cascade;
--#
-- source: create_table.sql:678
drop table temp_parted cascade;
--#
-- source: create_table.sql:688
create trigger trig_part_create before insert on tab_part_create
  for each statement execute procedure func_part_create();
--#
-- source: create_table.sql:690
insert into tab_part_create values (1);
--#
-- source: create_table.sql:691
drop table tab_part_create;
--#
-- source: create_table.sql:699
insert into volatile_partbound_test values (current_timestamp);
--#
-- source: create_table.sql:700
select tableoid::regclass from volatile_partbound_test;
--#
-- source: create_table.sql:701
drop table volatile_partbound_test;
--#
-- source: create_table.sql:706
create table defcheck_def (a int, c int, b int);
--#
-- source: create_table.sql:707
alter table defcheck_def drop c;
--#
-- source: create_table.sql:709
alter table defcheck_def add check (b <= 0 and b is not null);
--#
-- source: create_table.sql:713
insert into defcheck_def values (0, 0);
--#
-- source: create_table.sql:715
drop table defcheck;
--#
-- source: create_table.sql:727
alter table part_column_drop drop column useless_1;
--#
-- source: create_table.sql:728
alter table part_column_drop drop column useless_2;
--#
-- source: create_table.sql:729
alter table part_column_drop drop column useless_3;
--#
-- source: create_table.sql:730
create index part_column_drop_b_pred on part_column_drop(b) where b = 1;
--#
-- source: create_table.sql:731
create index part_column_drop_b_expr on part_column_drop((b = 1));
--#
-- source: create_table.sql:732
create index part_column_drop_d_pred on part_column_drop(d) where d = 2;
--#
-- source: create_table.sql:733
create index part_column_drop_d_expr on part_column_drop((d = 2));
--#
-- source: create_table.sql:738
drop table part_column_drop;
--#
-- source: insert.sql:4
create table inserttest (col1 int4, col2 int4 NOT NULL, col3 text default 'testing');
--#
-- source: insert.sql:5
insert into inserttest (col1, col2, col3) values (DEFAULT, DEFAULT, DEFAULT);
--#
-- source: insert.sql:6
insert into inserttest (col2, col3) values (3, DEFAULT);
--#
-- source: insert.sql:7
insert into inserttest (col1, col2, col3) values (DEFAULT, 5, DEFAULT);
--#
-- source: insert.sql:8
insert into inserttest values (DEFAULT, 5, 'test');
--#
-- source: insert.sql:9
insert into inserttest values (DEFAULT, 7);
--#
-- source: insert.sql:11
select * from inserttest;
--#
-- source: insert.sql:16
insert into inserttest (col1, col2, col3) values (DEFAULT, DEFAULT);
--#
-- source: insert.sql:17
insert into inserttest (col1, col2, col3) values (1, 2);
--#
-- source: insert.sql:18
insert into inserttest (col1) values (1, 2);
--#
-- source: insert.sql:19
insert into inserttest (col1) values (DEFAULT, DEFAULT);
--#
-- source: insert.sql:26
insert into inserttest values(10, 20, '40'), (-1, 2, DEFAULT),
    ((select 2), (select i from (values(3)) as foo (i)), 'values are fun!');
--#
-- source: insert.sql:34
insert into inserttest values(30, 50, repeat('x', 10000));
--#
-- source: insert.sql:36
select col1, col2, char_length(col3) from inserttest;
--#
-- source: insert.sql:38
drop table inserttest;
--#
-- source: insert.sql:47
INSERT INTO large_tuple_test (select 1, NULL);
--#
-- source: insert.sql:50
INSERT INTO large_tuple_test (select 2, repeat('a', 1000));
--#
-- source: insert.sql:51
SELECT pg_size_pretty(pg_relation_size('large_tuple_test'::regclass, 'main'));
--#
-- source: insert.sql:54
INSERT INTO large_tuple_test (select 3, NULL);
--#
-- source: insert.sql:58
INSERT INTO large_tuple_test (select 4, repeat('a', 8126));
--#
-- source: insert.sql:60
DROP TABLE large_tuple_test;
--#
-- source: insert.sql:70
create table inserttest (f1 int, f2 int[],
                         f3 insert_test_type, f4 insert_test_type[]);
--#
-- source: insert.sql:94
create table inserttest2 (f1 bigint, f2 text);
--#
-- source: insert.sql:106
drop table inserttest2;
--#
-- source: insert.sql:117
insert into range_parted values ('a', 11);
--#
-- source: insert.sql:125
insert into part1 values ('a', 11);
--#
-- source: insert.sql:126
insert into part1 values ('b', 1);
--#
-- source: insert.sql:128
insert into part1 values ('a', 1);
--#
-- source: insert.sql:130
insert into part4 values ('b', 21);
--#
-- source: insert.sql:131
insert into part4 values ('a', 10);
--#
-- source: insert.sql:133
insert into part4 values ('b', 10);
--#
-- source: insert.sql:136
insert into part1 values (null);
--#
-- source: insert.sql:138
insert into part1 values (1);
--#
-- source: insert.sql:149
insert into part_aa_bb values ('cc', 1);
--#
-- source: insert.sql:150
insert into part_aa_bb values ('AAa', 1);
--#
-- source: insert.sql:151
insert into part_aa_bb values (null);
--#
-- source: insert.sql:153
insert into part_cc_dd values ('cC', 1);
--#
-- source: insert.sql:154
insert into part_null values (null, 0);
--#
-- source: insert.sql:165
insert into part_default values ('aa', 2);
--#
-- source: insert.sql:166
insert into part_default values (null, 2);
--#
-- source: insert.sql:168
insert into part_default values ('Zz', 2);
--#
-- source: insert.sql:171
drop table part_default;
--#
-- source: insert.sql:180
insert into part_ee_ff1 values ('EE', 11);
--#
-- source: insert.sql:181
insert into part_default_p2 values ('gg', 43);
--#
-- source: insert.sql:183
insert into part_ee_ff1 values ('cc', 1);
--#
-- source: insert.sql:184
insert into part_default values ('gg', 43);
--#
-- source: insert.sql:186
insert into part_ee_ff1 values ('ff', 1);
--#
-- source: insert.sql:187
insert into part_ee_ff2 values ('ff', 11);
--#
-- source: insert.sql:188
insert into part_default_p1 values ('cd', 25);
--#
-- source: insert.sql:189
insert into part_default_p2 values ('de', 35);
--#
-- source: insert.sql:190
insert into list_parted values ('ab', 21);
--#
-- source: insert.sql:191
insert into list_parted values ('xx', 1);
--#
-- source: insert.sql:192
insert into list_parted values ('yy', 2);
--#
-- source: insert.sql:193
select tableoid::regclass, * from list_parted;
--#
-- source: insert.sql:198
insert into range_parted values ('a', 0);
--#
-- source: insert.sql:200
insert into range_parted values ('a', 1);
--#
-- source: insert.sql:201
insert into range_parted values ('a', 10);
--#
-- source: insert.sql:203
insert into range_parted values ('a', 20);
--#
-- source: insert.sql:205
insert into range_parted values ('b', 1);
--#
-- source: insert.sql:206
insert into range_parted values ('b', 10);
--#
-- source: insert.sql:208
insert into range_parted values ('a');
--#
-- source: insert.sql:213
insert into part_def values ('b', 10);
--#
-- source: insert.sql:215
insert into part_def values ('c', 10);
--#
-- source: insert.sql:216
insert into range_parted values (null, null);
--#
-- source: insert.sql:217
insert into range_parted values ('a', null);
--#
-- source: insert.sql:218
insert into range_parted values (null, 19);
--#
-- source: insert.sql:219
insert into range_parted values ('b', 20);
--#
-- source: insert.sql:221
select tableoid::regclass, * from range_parted;
--#
-- source: insert.sql:223
insert into list_parted values (null, 1);
--#
-- source: insert.sql:224
insert into list_parted (a) values ('aA');
--#
-- source: insert.sql:226
insert into list_parted values ('EE', 0);
--#
-- source: insert.sql:227
insert into part_ee_ff values ('EE', 0);
--#
-- source: insert.sql:229
insert into list_parted values ('EE', 1);
--#
-- source: insert.sql:230
insert into part_ee_ff values ('EE', 10);
--#
-- source: insert.sql:245
insert into list_parted values ('aa'), ('cc');
--#
-- source: insert.sql:246
insert into list_parted select 'Ff', s.a from generate_series(1, 29) s(a);
--#
-- source: insert.sql:247
insert into list_parted select 'gg', s.a from generate_series(1, 9) s(a);
--#
-- source: insert.sql:248
insert into list_parted (b) values (1);
--#
-- source: insert.sql:249
select tableoid::regclass::text, a, min(b) as min_b, max(b) as max_b from list_parted group by 1, 2 order by 1;
--#
-- source: insert.sql:261
insert into hash_parted values(generate_series(1,10));
--#
-- source: insert.sql:264
insert into hpart0 values(12),(16);
--#
-- source: insert.sql:266
insert into hpart0 values(11);
--#
-- source: insert.sql:268
insert into hpart3 values(11);
--#
-- source: insert.sql:271
select tableoid::regclass as part, a, a%4 as "remainder = a % 4"
from hash_parted order by part;
--#
-- source: insert.sql:279
drop table range_parted, list_parted;
--#
-- source: insert.sql:280
drop table hash_parted;
--#
-- source: insert.sql:287
insert into part_default values (null);
--#
-- source: insert.sql:288
insert into part_default values (1);
--#
-- source: insert.sql:289
insert into part_default values (-1);
--#
-- source: insert.sql:290
select tableoid::regclass, a from list_parted;
--#
-- source: insert.sql:292
drop table list_parted;
--#
-- source: insert.sql:297
create table mlparted11 (like mlparted1);
--#
-- source: insert.sql:298
alter table mlparted11 drop a;
--#
-- source: insert.sql:299
alter table mlparted11 add a int;
--#
-- source: insert.sql:301
alter table mlparted11 add a int not null;
--#
-- source: insert.sql:303
select attrelid::regclass, attname, attnum
from pg_attribute
where attname = 'a'
 and (attrelid = 'mlparted'::regclass
   or attrelid = 'mlparted1'::regclass
   or attrelid = 'mlparted11'::regclass)
order by attrelid::regclass::text;
--#
-- source: insert.sql:315
insert into mlparted values (1, 2);
--#
-- source: insert.sql:316
select tableoid::regclass, * from mlparted;
--#
-- source: insert.sql:319
insert into mlparted (a, b) values (1, 5);
--#
-- source: insert.sql:322
alter table mlparted add constraint check_b check (b = 3);
--#
-- source: insert.sql:334
create trigger mlparted11_trig before insert ON mlparted11
  for each row execute procedure mlparted11_trig_fn();
--#
-- source: insert.sql:341
drop trigger mlparted11_trig on mlparted11;
--#
-- source: insert.sql:347
insert into mlparted1 (a, b) values (2, 3);
--#
-- source: insert.sql:352
insert into lparted_nonullpart values (1);
--#
-- source: insert.sql:353
drop table lparted_nonullpart;
--#
-- source: insert.sql:356
alter table mlparted drop constraint check_b;
--#
-- source: insert.sql:358
create table mlparted2 (b int not null, a int not null);
--#
-- source: insert.sql:361
create table mlparted4 (like mlparted);
--#
-- source: insert.sql:362
alter table mlparted4 drop a;
--#
-- source: insert.sql:363
alter table mlparted4 add a int not null;
--#
-- source: insert.sql:365
with ins (a, b, c) as
  (insert into mlparted (b, a) select s.a, 1 from generate_series(2, 39) s(a) returning tableoid::regclass, *)
  select a, b, min(c), max(c) from ins group by a, b order by 1;
--#
-- source: insert.sql:369
alter table mlparted add c text;
--#
-- source: insert.sql:371
create table mlparted5a (a int not null, c text, b int not null);
--#
-- source: insert.sql:374
alter table mlparted add constraint check_b check (a = 1 and b < 45);
--#
-- source: insert.sql:375
insert into mlparted values (1, 45, 'a');
--#
-- source: insert.sql:377
create trigger mlparted5abrtrig before insert on mlparted5a for each row execute procedure mlparted5abrtrig_func();
--#
-- source: insert.sql:378
insert into mlparted5 (a, b, c) values (1, 40, 'a');
--#
-- source: insert.sql:379
drop table mlparted5;
--#
-- source: insert.sql:386
insert into mlparted values (40, 100);
--#
-- source: insert.sql:387
insert into mlparted_def1 values (42, 100);
--#
-- source: insert.sql:388
insert into mlparted_def2 values (54, 50);
--#
-- source: insert.sql:390
insert into mlparted values (70, 100);
--#
-- source: insert.sql:391
insert into mlparted_def1 values (52, 50);
--#
-- source: insert.sql:392
insert into mlparted_def2 values (34, 50);
--#
-- source: insert.sql:397
select tableoid::regclass, * from mlparted_def;
--#
-- source: insert.sql:401
alter table mlparted add d int, add e int;
--#
-- source: insert.sql:402
alter table mlparted drop e;
--#
-- source: insert.sql:411
create table mlparted5_b (d int, b int, c text, a int);
--#
-- source: insert.sql:414
insert into mlparted values (1, 2, 'a', 1);
--#
-- source: insert.sql:415
insert into mlparted values (1, 40, 'a', 1);
--#
-- source: insert.sql:416
insert into mlparted values (1, 45, 'b', 1);
--#
-- source: insert.sql:417
insert into mlparted values (1, 45, 'c', 1);
--#
-- source: insert.sql:418
insert into mlparted values (1, 45, 'f', 1);
--#
-- source: insert.sql:419
select tableoid::regclass, * from mlparted order by a, b, c, d;
--#
-- source: insert.sql:420
alter table mlparted drop d;
--#
-- source: insert.sql:423
alter table mlparted add e int, add d int;
--#
-- source: insert.sql:445
insert into key_desc values (1, 1);
--#
-- source: insert.sql:454
insert into key_desc values (2, 1);
--#
-- source: insert.sql:459
drop table key_desc, key_desc_1;
--#
-- source: insert.sql:477
insert into mcrparted values (null, null, null);
--#
-- source: insert.sql:480
insert into mcrparted values (0, 1, 1);
--#
-- source: insert.sql:481
insert into mcrparted0 values (0, 1, 1);
--#
-- source: insert.sql:484
insert into mcrparted values (9, 1000, 1);
--#
-- source: insert.sql:485
insert into mcrparted1 values (9, 1000, 1);
--#
-- source: insert.sql:486
insert into mcrparted values (10, 5, -1);
--#
-- source: insert.sql:487
insert into mcrparted1 values (10, 5, -1);
--#
-- source: insert.sql:488
insert into mcrparted values (2, 1, 0);
--#
-- source: insert.sql:489
insert into mcrparted1 values (2, 1, 0);
--#
-- source: insert.sql:492
insert into mcrparted values (10, 6, 1000);
--#
-- source: insert.sql:493
insert into mcrparted2 values (10, 6, 1000);
--#
-- source: insert.sql:494
insert into mcrparted values (10, 1000, 1000);
--#
-- source: insert.sql:495
insert into mcrparted2 values (10, 1000, 1000);
--#
-- source: insert.sql:498
insert into mcrparted values (11, 1, -1);
--#
-- source: insert.sql:499
insert into mcrparted3 values (11, 1, -1);
--#
-- source: insert.sql:502
insert into mcrparted values (30, 21, 20);
--#
-- source: insert.sql:503
insert into mcrparted5 values (30, 21, 20);
--#
-- source: insert.sql:504
insert into mcrparted4 values (30, 21, 20);
--#
-- source: insert.sql:507
select tableoid::regclass::text, * from mcrparted order by 1;
--#
-- source: insert.sql:510
drop table mcrparted;
--#
-- source: insert.sql:516
create trigger brtrigpartcon1trig before insert on brtrigpartcon1 for each row execute procedure brtrigpartcon1trigf();
--#
-- source: insert.sql:517
insert into brtrigpartcon values (1, 'hi there');
--#
-- source: insert.sql:518
insert into brtrigpartcon1 values (1, 'hi there');
--#
-- source: insert.sql:522
create table inserttest3 (f1 text default 'foo', f2 text default 'bar', f3 int);
--#
-- source: insert.sql:528
with result as (insert into brtrigpartcon values (1, 'hi there') returning 1)
  insert into inserttest3 (f3) select * from result;
--#
-- source: insert.sql:536
drop table inserttest3;
--#
-- source: insert.sql:537
drop table brtrigpartcon;
--#
-- source: insert.sql:542
create table donothingbrtrig_test1 (b text, a int);
--#
-- source: insert.sql:543
create table donothingbrtrig_test2 (c text, b text, a int);
--#
-- source: insert.sql:544
alter table donothingbrtrig_test2 drop column c;
--#
-- source: insert.sql:546
create trigger donothingbrtrig1 before insert on donothingbrtrig_test1 for each row execute procedure donothingbrtrig_func();
--#
-- source: insert.sql:547
create trigger donothingbrtrig2 before insert on donothingbrtrig_test2 for each row execute procedure donothingbrtrig_func();
--#
-- source: insert.sql:550
insert into donothingbrtrig_test values (1, 'foo'), (2, 'bar');
--#
-- source: insert.sql:552
1	baz
2	qux
\.
select tableoid::regclass, * from donothingbrtrig_test;
--#
-- source: insert.sql:558
drop table donothingbrtrig_test;
--#
-- source: insert.sql:582
insert into mcrparted values ('aaa', 0), ('b', 0), ('bz', 10), ('c', -10),
    ('comm', -10), ('common', -10), ('common', 0), ('common', 10),
    ('commons', 0), ('d', -10), ('e', 0);
--#
-- source: insert.sql:585
select tableoid::regclass, * from mcrparted order by a, b;
--#
-- source: insert.sql:591
insert into returningwrtest values (1) returning returningwrtest;
--#
-- source: insert.sql:594
alter table returningwrtest add b text;
--#
-- source: insert.sql:595
create table returningwrtest2 (b text, c int, a int);
--#
-- source: insert.sql:596
alter table returningwrtest2 drop c;
--#
-- source: insert.sql:598
insert into returningwrtest values (2, 'foo') returning returningwrtest;
--#
-- source: insert.sql:599
drop table returningwrtest;
--#
-- source: update.sql:5
CREATE TABLE update_test (
    a   INT DEFAULT 10,
    b   INT,
    c   TEXT
);
--#
-- source: update.sql:11
CREATE TABLE upsert_test (
    a   INT PRIMARY KEY,
    b   TEXT
);
--#
-- source: update.sql:16
INSERT INTO update_test VALUES (5, 10, 'foo');
--#
-- source: update.sql:17
INSERT INTO update_test(b, a) VALUES (15, 10);
--#
-- source: update.sql:19
SELECT * FROM update_test;
--#
-- source: update.sql:21
UPDATE update_test SET a = DEFAULT, b = DEFAULT;
--#
-- source: update.sql:26
UPDATE update_test AS t SET b = 10 WHERE t.a = 10;
--#
-- source: update.sql:30
UPDATE update_test t SET b = t.b + 10 WHERE t.a = 10;
--#
-- source: update.sql:38
UPDATE update_test SET a=v.i FROM (VALUES(100, 20)) AS v(i, j)
  WHERE update_test.b = v.j;
--#
-- source: update.sql:51
INSERT INTO update_test SELECT a,b+1,c FROM update_test;
--#
-- source: update.sql:54
UPDATE update_test SET (c,b,a) = ('bugle', b+11, DEFAULT) WHERE c = 'foo';
--#
-- source: update.sql:56
UPDATE update_test SET (c,b) = ('car', a+b), a = a + 1 WHERE a = 10;
--#
-- source: update.sql:59
UPDATE update_test SET (c,b) = ('car', a+b), b = a + 1 WHERE a = 10;
--#
-- source: update.sql:62
UPDATE update_test
  SET (b,a) = (select a,b from update_test where b = 41 and c = 'car')
  WHERE a = 100 AND b = 20;
--#
-- source: update.sql:67
UPDATE update_test o
  SET (b,a) = (select a+1,b from update_test i
               where i.a=o.a and i.b=o.b and i.c is not distinct from o.c);
--#
-- source: update.sql:72
UPDATE update_test SET (b,a) = (select a+1,b from update_test);
--#
-- source: update.sql:74
UPDATE update_test SET (b,a) = (select a+1,b from update_test where a = 1000)
  WHERE a = 11;
--#
-- source: update.sql:86
UPDATE update_test AS t SET b = update_test.b + 10 WHERE t.a = 10;
--#
-- source: update.sql:89
UPDATE update_test SET c = repeat('x', 10000) WHERE c = 'car';
--#
-- source: update.sql:90
SELECT a, b, char_length(c) FROM update_test;
--#
-- source: update.sql:93
EXPLAIN (VERBOSE, COSTS OFF)
UPDATE update_test t
  SET (a, b) = (SELECT b, a FROM update_test s WHERE s.a = t.a)
  WHERE CURRENT_USER = SESSION_USER;
--#
-- source: update.sql:97
UPDATE update_test t
  SET (a, b) = (SELECT b, a FROM update_test s WHERE s.a = t.a)
  WHERE CURRENT_USER = SESSION_USER;
--#
-- source: update.sql:104
INSERT INTO upsert_test VALUES(1, 'Boo'), (3, 'Zoo');
--#
-- source: update.sql:106
WITH aaa AS (SELECT 1 AS a, 'Foo' AS b) INSERT INTO upsert_test
  VALUES (1, 'Bar') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b, a FROM aaa) RETURNING *;
--#
-- source: update.sql:110
INSERT INTO upsert_test VALUES (1, 'Baz'), (3, 'Zaz') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Correlated', a from upsert_test i WHERE i.a = upsert_test.a)
  RETURNING *;
--#
-- source: update.sql:114
INSERT INTO upsert_test VALUES (1, 'Bat'), (3, 'Zot') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING *;
--#
-- source: update.sql:121
INSERT INTO upsert_test VALUES (2, 'Beeble') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING tableoid::regclass, xmin = pg_current_xact_id()::xid AS xmin_correct, xmax = 0 AS xmax_correct;
--#
-- source: update.sql:126
INSERT INTO upsert_test VALUES (2, 'Brox') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING tableoid::regclass, xmin = pg_current_xact_id()::xid AS xmin_correct, xmax = pg_current_xact_id()::xid AS xmax_correct;
--#
-- source: update.sql:130
DROP TABLE update_test;
--#
-- source: update.sql:131
DROP TABLE upsert_test;
--#
-- source: update.sql:141
CREATE TABLE upsert_test_2 (b TEXT, a INT PRIMARY KEY);
--#
-- source: update.sql:144
INSERT INTO upsert_test VALUES(1, 'Boo'), (2, 'Zoo');
--#
-- source: update.sql:150
WITH aaa AS (SELECT 1 AS ctea, ' Foo' AS cteb) INSERT INTO upsert_test
  VALUES (1, 'Bar'), (2, 'Baz') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT upsert_test.b||cteb, upsert_test.a FROM aaa) RETURNING *;
--#
-- source: update.sql:179
CREATE TABLE part_b_20_b_30 (e varchar, c numeric, a text, b bigint, d int);
--#
-- source: update.sql:189
UPDATE part_b_10_b_20 set b = b - 6;
--#
-- source: update.sql:195
ALTER TABLE part_c_100_200 DROP COLUMN e, DROP COLUMN c, DROP COLUMN a;
--#
-- source: update.sql:196
ALTER TABLE part_c_100_200 ADD COLUMN c numeric, ADD COLUMN e varchar, ADD COLUMN a text;
--#
-- source: update.sql:197
ALTER TABLE part_c_100_200 DROP COLUMN b;
--#
-- source: update.sql:198
ALTER TABLE part_c_100_200 ADD COLUMN b bigint;
--#
-- source: update.sql:204
CREATE TABLE part_c_1_100 (e varchar, d int, c numeric, b bigint, a text);
--#
-- source: update.sql:209
:init_range_parted;
--#
-- source: update.sql:210
:show_data;
--#
-- source: update.sql:213
EXPLAIN (costs off) UPDATE range_parted set c = c - 50 WHERE c > 97;
--#
-- source: update.sql:216
UPDATE part_c_100_200 set c = c - 20, d = c WHERE c = 105;
--#
-- source: update.sql:219
UPDATE part_b_10_b_20 set a = 'a';
--#
-- source: update.sql:221
UPDATE range_parted set d = d - 10 WHERE d > 10;
--#
-- source: update.sql:223
UPDATE range_parted set e = d;
--#
-- source: update.sql:225
UPDATE part_c_1_100 set c = c + 20 WHERE c = 98;
--#
-- source: update.sql:227
UPDATE part_b_10_b_20 set c = c + 20 returning c, b, a;
--#
-- source: update.sql:231
UPDATE part_b_10_b_20 set b = b - 6 WHERE c > 116 returning *;
--#
-- source: update.sql:233
UPDATE range_parted set b = b - 6 WHERE c > 116 returning a, b + c;
--#
-- source: update.sql:238
CREATE TABLE mintab(c1 int);
--#
-- source: update.sql:239
INSERT into mintab VALUES (120);
--#
-- source: update.sql:244
UPDATE upview set c = 199 WHERE b = 4;
--#
-- source: update.sql:246
UPDATE upview set c = 120 WHERE b = 4;
--#
-- source: update.sql:248
UPDATE upview set a = 'b', b = 15, c = 120 WHERE b = 4;
--#
-- source: update.sql:250
UPDATE upview set a = 'b', b = 15 WHERE b = 4;
--#
-- source: update.sql:255
DROP VIEW upview;
--#
-- source: update.sql:259
UPDATE range_parted set c = 95 WHERE a = 'b' and b > 10 and c > 100 returning (range_parted), *;
--#
-- source: update.sql:281
UPDATE range_parted set c = (case when c = 96 then 110 else c + 1 end ) WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:294
UPDATE range_parted set c = c + 50 WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:296
DROP TRIGGER trans_deletetrig ON range_parted;
--#
-- source: update.sql:297
DROP TRIGGER trans_inserttrig ON range_parted;
--#
-- source: update.sql:312
CREATE TRIGGER trig_c1_100 BEFORE UPDATE OR INSERT ON part_c_1_100
   FOR EACH ROW EXECUTE PROCEDURE func_parted_mod_b();
--#
-- source: update.sql:314
CREATE TRIGGER trig_d1_15 BEFORE UPDATE OR INSERT ON part_d_1_15
   FOR EACH ROW EXECUTE PROCEDURE func_parted_mod_b();
--#
-- source: update.sql:316
CREATE TRIGGER trig_d15_20 BEFORE UPDATE OR INSERT ON part_d_15_20
   FOR EACH ROW EXECUTE PROCEDURE func_parted_mod_b();
--#
-- source: update.sql:319
UPDATE range_parted set c = (case when c = 96 then 110 else c + 1 end) WHERE a = 'b' and b > 10 and c >= 96;
--#
-- source: update.sql:329
UPDATE range_parted set b = 15 WHERE b = 1;
--#
-- source: update.sql:332
DROP TRIGGER trans_updatetrig ON range_parted;
--#
-- source: update.sql:333
DROP TRIGGER trig_c1_100 ON part_c_1_100;
--#
-- source: update.sql:334
DROP TRIGGER trig_d1_15 ON part_d_1_15;
--#
-- source: update.sql:335
DROP TRIGGER trig_d15_20 ON part_d_15_20;
--#
-- source: update.sql:351
UPDATE range_parted set a = 'b', c = 151 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:360
CREATE TRIGGER trig_d_1_15 BEFORE INSERT ON part_d_1_15
   FOR EACH ROW EXECUTE PROCEDURE func_d_1_15();
--#
-- source: update.sql:377
UPDATE range_parted set a = 'b', c = 150 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:381
DROP TRIGGER trig_d_1_15 ON part_d_1_15;
--#
-- source: update.sql:392
UPDATE range_parted set a = 'b', c = 122 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:394
UPDATE range_parted set a = 'b', c = 120 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:404
UPDATE range_parted set a = 'b', c = 112 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:409
UPDATE range_parted set a = 'b', c = 116 WHERE a = 'a' and c = 200;
--#
-- source: update.sql:418
DROP TABLE mintab;
--#
-- source: update.sql:435
CREATE TRIGGER parent_delete_trig
  AFTER DELETE ON range_parted for each statement execute procedure trigfunc();
--#
-- source: update.sql:437
CREATE TRIGGER parent_update_trig
  AFTER UPDATE ON range_parted for each statement execute procedure trigfunc();
--#
-- source: update.sql:439
CREATE TRIGGER parent_insert_trig
  AFTER INSERT ON range_parted for each statement execute procedure trigfunc();
--#
-- source: update.sql:443
CREATE TRIGGER c1_delete_trig
  AFTER DELETE ON part_c_1_100 for each statement execute procedure trigfunc();
--#
-- source: update.sql:445
CREATE TRIGGER c1_update_trig
  AFTER UPDATE ON part_c_1_100 for each statement execute procedure trigfunc();
--#
-- source: update.sql:447
CREATE TRIGGER c1_insert_trig
  AFTER INSERT ON part_c_1_100 for each statement execute procedure trigfunc();
--#
-- source: update.sql:451
CREATE TRIGGER d1_delete_trig
  AFTER DELETE ON part_d_1_15 for each statement execute procedure trigfunc();
--#
-- source: update.sql:453
CREATE TRIGGER d1_update_trig
  AFTER UPDATE ON part_d_1_15 for each statement execute procedure trigfunc();
--#
-- source: update.sql:455
CREATE TRIGGER d1_insert_trig
  AFTER INSERT ON part_d_1_15 for each statement execute procedure trigfunc();
--#
-- source: update.sql:458
CREATE TRIGGER d15_delete_trig
  AFTER DELETE ON part_d_15_20 for each statement execute procedure trigfunc();
--#
-- source: update.sql:460
CREATE TRIGGER d15_update_trig
  AFTER UPDATE ON part_d_15_20 for each statement execute procedure trigfunc();
--#
-- source: update.sql:462
CREATE TRIGGER d15_insert_trig
  AFTER INSERT ON part_d_15_20 for each statement execute procedure trigfunc();
--#
-- source: update.sql:467
UPDATE range_parted set c = c - 50 WHERE c > 97;
--#
-- source: update.sql:470
DROP TRIGGER parent_delete_trig ON range_parted;
--#
-- source: update.sql:471
DROP TRIGGER parent_update_trig ON range_parted;
--#
-- source: update.sql:472
DROP TRIGGER parent_insert_trig ON range_parted;
--#
-- source: update.sql:473
DROP TRIGGER c1_delete_trig ON part_c_1_100;
--#
-- source: update.sql:474
DROP TRIGGER c1_update_trig ON part_c_1_100;
--#
-- source: update.sql:475
DROP TRIGGER c1_insert_trig ON part_c_1_100;
--#
-- source: update.sql:476
DROP TRIGGER d1_delete_trig ON part_d_1_15;
--#
-- source: update.sql:477
DROP TRIGGER d1_update_trig ON part_d_1_15;
--#
-- source: update.sql:478
DROP TRIGGER d1_insert_trig ON part_d_1_15;
--#
-- source: update.sql:479
DROP TRIGGER d15_delete_trig ON part_d_15_20;
--#
-- source: update.sql:480
DROP TRIGGER d15_update_trig ON part_d_15_20;
--#
-- source: update.sql:481
DROP TRIGGER d15_insert_trig ON part_d_15_20;
--#
-- source: update.sql:488
insert into range_parted values ('c', 9);
--#
-- source: update.sql:490
update part_def set a = 'd' where a = 'c';
--#
-- source: update.sql:492
update part_def set a = 'a' where a = 'd';
--#
-- source: update.sql:498
UPDATE part_a_10_a_20 set a = 'ad' WHERE a = 'a';
--#
-- source: update.sql:500
UPDATE range_parted set a = 'ad' WHERE a = 'a';
--#
-- source: update.sql:501
UPDATE range_parted set a = 'bd' WHERE a = 'b';
--#
-- source: update.sql:505
UPDATE range_parted set a = 'a' WHERE a = 'ad';
--#
-- source: update.sql:506
UPDATE range_parted set a = 'b' WHERE a = 'bd';
--#
-- source: update.sql:510
DROP TABLE range_parted;
--#
-- source: update.sql:518
INSERT into list_part1 VALUES ('a', 1);
--#
-- source: update.sql:519
INSERT into list_default VALUES ('d', 10);
--#
-- source: update.sql:522
UPDATE list_default set a = 'a' WHERE a = 'd';
--#
-- source: update.sql:524
UPDATE list_default set a = 'x' WHERE a = 'd';
--#
-- source: update.sql:526
DROP TABLE list_parted;
--#
-- source: update.sql:532
create table utr1 (a int check (a in (1)), q text, b text);
--#
-- source: update.sql:533
create table utr2 (a int check (a in (2)), b text);
--#
-- source: update.sql:534
alter table utr1 drop column q;
--#
-- source: update.sql:538
insert into utrtest values (1, 'foo')
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:540
insert into utrtest values (2, 'bar')
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:542
insert into utrtest values (2, 'bar')
  returning *, tableoid::regclass;
--#
-- source: update.sql:545
update utrtest set b = b || b from (values (1), (2)) s(x) where a = s.x
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:548
update utrtest set a = 3 - a from (values (1), (2)) s(x) where a = s.x
  returning *, tableoid::regclass, xmin = pg_current_xact_id()::xid as xmin_ok;
--#
-- source: update.sql:551
update utrtest set a = 3 - a from (values (1), (2)) s(x) where a = s.x
  returning *, tableoid::regclass;
--#
-- source: update.sql:554
delete from utrtest
  returning *, tableoid::regclass, xmax = pg_current_xact_id()::xid as xmax_ok;
--#
-- source: update.sql:557
drop table utrtest;
--#
-- source: update.sql:569
CREATE TABLE sub_part1(b int, c int8, a numeric);
--#
-- source: update.sql:571
CREATE TABLE sub_part2(b int, c int8, a numeric);
--#
-- source: update.sql:574
CREATE TABLE list_part1(a numeric, b int, c int8);
--#
-- source: update.sql:577
INSERT into list_parted VALUES (2,5,50);
--#
-- source: update.sql:578
INSERT into list_parted VALUES (3,6,60);
--#
-- source: update.sql:579
INSERT into sub_parted VALUES (1,1,60);
--#
-- source: update.sql:580
INSERT into sub_parted VALUES (1,2,10);
--#
-- source: update.sql:584
UPDATE sub_parted set a = 2 WHERE c = 10;
--#
-- source: update.sql:588
SELECT tableoid::regclass::text, * FROM list_parted WHERE a = 2 ORDER BY 1;
--#
-- source: update.sql:589
UPDATE list_parted set b = c + a WHERE a = 2;
--#
-- source: update.sql:599
CREATE TRIGGER parted_mod_b before update on sub_part1
   for each row execute procedure func_parted_mod_b();
--#
-- source: update.sql:602
SELECT tableoid::regclass::text, * FROM list_parted ORDER BY 1, 2, 3, 4;
--#
-- source: update.sql:606
UPDATE list_parted set c = 70 WHERE b  = 1;
--#
-- source: update.sql:609
DROP TRIGGER parted_mod_b ON sub_part1;
--#
-- source: update.sql:618
CREATE TRIGGER trig_skip_delete before delete on sub_part2
   for each row execute procedure func_parted_mod_b();
--#
-- source: update.sql:620
UPDATE list_parted set b = 1 WHERE c = 70;
--#
-- source: update.sql:623
DROP TRIGGER trig_skip_delete ON sub_part2;
--#
-- source: update.sql:631
CREATE TABLE non_parted (id int);
--#
-- source: update.sql:632
INSERT into non_parted VALUES (1), (1), (1), (2), (2), (2), (3), (3), (3);
--#
-- source: update.sql:633
UPDATE list_parted t1 set a = 2 FROM non_parted t2 WHERE t1.a = t2.id and a = 1;
--#
-- source: update.sql:635
DROP TABLE non_parted;
--#
-- source: update.sql:655
insert into hpart1 values (1, 1);
--#
-- source: update.sql:656
insert into hpart2 values (2, 5);
--#
-- source: update.sql:657
insert into hpart4 values (3, 4);
--#
-- source: update.sql:660
update hpart1 set a = 3, b=4 where a = 1;
--#
-- source: update.sql:662
update hash_parted set b = b - 1 where b = 1;
--#
-- source: update.sql:664
update hash_parted set b = b + 8 where b = 1;
--#
-- source: delete.sql:1
CREATE TABLE delete_test (
    id SERIAL PRIMARY KEY,
    a INT,
    b text
);
--#
-- source: delete.sql:7
INSERT INTO delete_test (a) VALUES (10);
--#
-- source: delete.sql:8
INSERT INTO delete_test (a, b) VALUES (50, repeat('x', 10000));
--#
-- source: delete.sql:9
INSERT INTO delete_test (a) VALUES (100);
--#
-- source: delete.sql:12
DELETE FROM delete_test AS dt WHERE dt.a > 75;
--#
-- source: delete.sql:16
DELETE FROM delete_test dt WHERE delete_test.a > 25;
--#
-- source: delete.sql:18
SELECT id, a, char_length(b) FROM delete_test;
--#
-- source: delete.sql:21
DELETE FROM delete_test WHERE a > 25;
--#
-- source: delete.sql:25
DROP TABLE delete_test;
--#
-- source: with.sql:6
WITH q1(x,y) AS (SELECT 1,2)
SELECT * FROM q1, q1 AS q2;
--#
-- source: with.sql:10
SELECT count(*) FROM (
  WITH q1(x) AS (SELECT random() FROM generate_series(1, 5))
    SELECT * FROM q1
  UNION
    SELECT * FROM q1
) ss;
--#
-- source: with.sql:20
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t WHERE n < 100
)
SELECT sum(n) FROM t;
--#
-- source: with.sql:27
WITH RECURSIVE t(n) AS (
    SELECT (VALUES(1))
UNION ALL
    SELECT n+1 FROM t WHERE n < 5
)
SELECT * FROM t;
--#
-- source: with.sql:35
WITH RECURSIVE t(n) AS (
    VALUES (1::money)
UNION
    SELECT n+1::money FROM t WHERE n < 100::money
)
SELECT sum(n) FROM t;
--#
-- source: with.sql:48
SELECT * FROM nums;
--#
-- source: with.sql:58
WITH RECURSIVE t(n) AS (
    SELECT 1
UNION
    SELECT 10-n FROM t)
SELECT * FROM t;
--#
-- source: with.sql:65
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t)
SELECT * FROM t LIMIT 10;
--#
-- source: with.sql:72
WITH RECURSIVE t(n) AS (
    SELECT 1
UNION
    SELECT n+1 FROM t)
SELECT * FROM t LIMIT 10;
--#
-- source: with.sql:79
WITH q AS (SELECT 'foo' AS x)
SELECT x, pg_typeof(x) FROM q;
--#
-- source: with.sql:82
WITH RECURSIVE t(n) AS (
    SELECT 'foo'
UNION ALL
    SELECT n || ' bar' FROM t WHERE length(n) < 20
)
SELECT n, pg_typeof(n) FROM t;
--#
-- source: with.sql:91
WITH RECURSIVE t(n) AS (
    SELECT '7'
UNION ALL
    SELECT n+1 FROM t WHERE n < 10
)
SELECT n, pg_typeof(n) FROM t;
--#
-- source: with.sql:100
WITH RECURSIVE w1(c1) AS
 (WITH w2(c2) AS
  (WITH w3(c3) AS
   (WITH w4(c4) AS
    (WITH w5(c5) AS
     (WITH RECURSIVE w6(c6) AS
      (WITH w6(c6) AS
       (WITH w8(c8) AS
        (SELECT 1)
        SELECT * FROM w8)
       SELECT * FROM w6)
      SELECT * FROM w6)
     SELECT * FROM w5)
    SELECT * FROM w4)
   SELECT * FROM w3)
  SELECT * FROM w2)
SELECT * FROM w1;
--#
-- source: with.sql:118
WITH RECURSIVE outermost(x) AS (
 SELECT 1
 UNION (WITH innermost1 AS (
  SELECT 2
  UNION (WITH innermost2 AS (
   SELECT 3
   UNION (WITH innermost3 AS (
    SELECT 4
    UNION (WITH innermost4 AS (
     SELECT 5
     UNION (WITH innermost5 AS (
      SELECT 6
      UNION (WITH innermost6 AS
       (SELECT 7)
       SELECT * FROM innermost6))
      SELECT * FROM innermost5))
     SELECT * FROM innermost4))
    SELECT * FROM innermost3))
   SELECT * FROM innermost2))
  SELECT * FROM outermost
  UNION SELECT * FROM innermost1)
 )
 SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:152
CREATE TEMP TABLE department (
	id INTEGER PRIMARY KEY,  
	parent_department INTEGER REFERENCES department, 
	name TEXT 
);
--#
-- source: with.sql:158
INSERT INTO department VALUES (0, NULL, 'ROOT');
--#
-- source: with.sql:159
INSERT INTO department VALUES (1, 0, 'A');
--#
-- source: with.sql:160
INSERT INTO department VALUES (2, 1, 'B');
--#
-- source: with.sql:161
INSERT INTO department VALUES (3, 2, 'C');
--#
-- source: with.sql:162
INSERT INTO department VALUES (4, 2, 'D');
--#
-- source: with.sql:163
INSERT INTO department VALUES (5, 0, 'E');
--#
-- source: with.sql:164
INSERT INTO department VALUES (6, 4, 'F');
--#
-- source: with.sql:165
INSERT INTO department VALUES (7, 5, 'G');
--#
-- source: with.sql:169
WITH RECURSIVE subdepartment AS
(
	
	SELECT name as root_name, * FROM department WHERE name = 'A'

	UNION ALL

	
	SELECT sd.root_name, d.* FROM department AS d, subdepartment AS sd
		WHERE d.parent_department = sd.id
)
SELECT * FROM subdepartment ORDER BY name;
--#
-- source: with.sql:183
WITH RECURSIVE subdepartment(level, id, parent_department, name) AS
(
	
	SELECT 1, * FROM department WHERE name = 'A'

	UNION ALL

	
	SELECT sd.level + 1, d.* FROM department AS d, subdepartment AS sd
		WHERE d.parent_department = sd.id
)
SELECT * FROM subdepartment ORDER BY name;
--#
-- source: with.sql:198
WITH RECURSIVE subdepartment(level, id, parent_department, name) AS
(
	
	SELECT 1, * FROM department WHERE name = 'A'

	UNION ALL

	
	SELECT sd.level + 1, d.* FROM department AS d, subdepartment AS sd
		WHERE d.parent_department = sd.id
)
SELECT * FROM subdepartment WHERE level >= 2 ORDER BY name;
--#
-- source: with.sql:212
WITH RECURSIVE subdepartment AS
(
	
	SELECT * FROM department WHERE name = 'A'
)
SELECT * FROM subdepartment ORDER BY name;
--#
-- source: with.sql:220
SELECT count(*) FROM (
    WITH RECURSIVE t(n) AS (
        SELECT 1 UNION ALL SELECT n + 1 FROM t WHERE n < 500
    )
    SELECT * FROM t) AS t WHERE n < (
        SELECT count(*) FROM (
            WITH RECURSIVE t(n) AS (
                   SELECT 1 UNION ALL SELECT n + 1 FROM t WHERE n < 100
                )
            SELECT * FROM t WHERE n < 50000
         ) AS t WHERE n < 100);
--#
-- source: with.sql:233
WITH q1(x,y) AS (
    SELECT hundred, sum(ten) FROM tenk1 GROUP BY hundred
  )
SELECT count(*) FROM q1 WHERE y > (SELECT sum(y)/100 FROM q1 qsub);
--#
-- source: with.sql:239
CREATE TEMPORARY VIEW vsubdepartment AS
	WITH RECURSIVE subdepartment AS
	(
		 
		SELECT * FROM department WHERE name = 'A'
		UNION ALL
		
		SELECT d.* FROM department AS d, subdepartment AS sd
			WHERE d.parent_department = sd.id
	)
	SELECT * FROM subdepartment;
--#
-- source: with.sql:251
SELECT * FROM vsubdepartment ORDER BY name;
--#
-- source: with.sql:254
SELECT pg_get_viewdef('vsubdepartment'::regclass);
--#
-- source: with.sql:255
SELECT pg_get_viewdef('vsubdepartment'::regclass, true);
--#
-- source: with.sql:258
CREATE VIEW sums_1_100 AS
WITH RECURSIVE t(n) AS (
    VALUES (1)
UNION ALL
    SELECT n+1 FROM t WHERE n < 100
)
SELECT sum(n) FROM t;
--#
-- source: with.sql:269
with recursive q as (
      select * from department
    union all
      (with x as (select * from q)
       select * from x)
    )
select * from q limit 24;
--#
-- source: with.sql:277
with recursive q as (
      select * from department
    union all
      (with recursive x as (
           select * from department
         union all
           (select * from q union all select * from x)
        )
       select * from x)
    )
select * from q limit 32;
--#
-- source: with.sql:290
WITH RECURSIVE t(i,j) AS (
	VALUES (1,2)
	UNION ALL
	SELECT t2.i, t.j+1 FROM
		(SELECT 2 AS i UNION ALL SELECT 3 AS i) AS t2
		JOIN t ON (t2.i = t.i+1))

	SELECT * FROM t;
--#
-- source: with.sql:302
CREATE TEMPORARY TABLE tree(
    id INTEGER PRIMARY KEY,
    parent_id INTEGER REFERENCES tree(id)
);
--#
-- source: with.sql:307
INSERT INTO tree
VALUES (1, NULL), (2, 1), (3,1), (4,2), (5,2), (6,2), (7,3), (8,3),
       (9,4), (10,4), (11,7), (12,7), (13,7), (14, 9), (15,11), (16,11);
--#
-- source: with.sql:314
WITH RECURSIVE t(id, path) AS (
    VALUES(1,ARRAY[]::integer[])
UNION ALL
    SELECT tree.id, t.path || tree.id
    FROM tree JOIN t ON (tree.parent_id = t.id)
)
SELECT t1.*, t2.* FROM t AS t1 JOIN t AS t2 ON
	(t1.path[1] = t2.path[1] AND
	array_upper(t1.path,1) = 1 AND
	array_upper(t2.path,1) > 1)
	ORDER BY t1.id, t2.id;
--#
-- source: with.sql:341
WITH RECURSIVE t(id, path) AS (
    VALUES(1,ARRAY[]::integer[])
UNION ALL
    SELECT tree.id, t.path || tree.id
    FROM tree JOIN t ON (tree.parent_id = t.id)
)
SELECT t1.id, t2.path, t2 FROM t AS t1 JOIN t AS t2 ON
(t1.id=t2.id);
--#
-- source: with.sql:352
create temp table graph0( f int, t int, label text );
--#
-- source: with.sql:354
insert into graph0 values
	(1, 2, 'arc 1 -> 2'),
	(1, 3, 'arc 1 -> 3'),
	(2, 3, 'arc 2 -> 3'),
	(1, 4, 'arc 1 -> 4'),
	(4, 5, 'arc 4 -> 5');
--#
-- source: with.sql:523
select pg_get_viewdef('v_search');
--#
-- source: with.sql:525
select * from v_search;
--#
-- source: with.sql:530
create temp table graph( f int, t int, label text );
--#
-- source: with.sql:532
insert into graph values
	(1, 2, 'arc 1 -> 2'),
	(1, 3, 'arc 1 -> 3'),
	(2, 3, 'arc 2 -> 3'),
	(1, 4, 'arc 1 -> 4'),
	(4, 5, 'arc 4 -> 5'),
	(5, 1, 'arc 5 -> 1');
--#
-- source: with.sql:540
with recursive search_graph(f, t, label, is_cycle, path) as (
	select *, false, array[row(g.f, g.t)] from graph g
	union all
	select g.*, row(g.f, g.t) = any(path), path || row(g.f, g.t)
	from graph g, search_graph sg
	where g.f = sg.t and not is_cycle
)
select * from search_graph;
--#
-- source: with.sql:550
with recursive search_graph(f, t, label, is_cycle, path) as (
	select *, false, array[row(g.f, g.t)] from graph g
	union distinct
	select g.*, row(g.f, g.t) = any(path), path || row(g.f, g.t)
	from graph g, search_graph sg
	where g.f = sg.t and not is_cycle
)
select * from search_graph;
--#
-- source: with.sql:560
with recursive search_graph(f, t, label, is_cycle, path) as (
	select *, false, array[row(g.f, g.t)] from graph g
	union all
	select g.*, row(g.f, g.t) = any(path), path || row(g.f, g.t)
	from graph g, search_graph sg
	where g.f = sg.t and not is_cycle
)
select * from search_graph order by path;
--#
-- source: with.sql:778
select pg_get_viewdef('v_cycle1');
--#
-- source: with.sql:779
select pg_get_viewdef('v_cycle2');
--#
-- source: with.sql:781
select * from v_cycle1;
--#
-- source: with.sql:782
select * from v_cycle2;
--#
-- source: with.sql:787
WITH RECURSIVE
  y (id) AS (VALUES (1)),
  x (id) AS (SELECT * FROM y UNION ALL SELECT id+1 FROM x WHERE id < 5)
SELECT * FROM x;
--#
-- source: with.sql:793
WITH RECURSIVE
    x(id) AS (SELECT * FROM y UNION ALL SELECT id+1 FROM x WHERE id < 5),
    y(id) AS (values (1))
 SELECT * FROM x;
--#
-- source: with.sql:798
WITH RECURSIVE
   x(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM x WHERE id < 5),
   y(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM y WHERE id < 10)
 SELECT y.*, x.* FROM y LEFT JOIN x USING (id);
--#
-- source: with.sql:805
WITH RECURSIVE
   x(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM x WHERE id < 5),
   y(id) AS
     (VALUES (1) UNION ALL SELECT id+1 FROM x WHERE id < 10)
 SELECT y.*, x.* FROM y LEFT JOIN x USING (id);
--#
-- source: with.sql:812
WITH RECURSIVE
   x(id) AS
     (SELECT 1 UNION ALL SELECT id+1 FROM x WHERE id < 3 ),
   y(id) AS
     (SELECT * FROM x UNION ALL SELECT * FROM x),
   z(id) AS
     (SELECT * FROM x UNION ALL SELECT id+1 FROM z WHERE id < 10)
 SELECT * FROM z;
--#
-- source: with.sql:821
WITH RECURSIVE
   x(id) AS
     (SELECT 1 UNION ALL SELECT id+1 FROM x WHERE id < 3 ),
   y(id) AS
     (SELECT * FROM x UNION ALL SELECT * FROM x),
   z(id) AS
     (SELECT * FROM y UNION ALL SELECT id+1 FROM z WHERE id < 10)
 SELECT * FROM z;
--#
-- source: with.sql:834
CREATE TEMPORARY TABLE y (a INTEGER);
--#
-- source: with.sql:835
INSERT INTO y SELECT generate_series(1, 10);
--#
-- source: with.sql:837
WITH t AS (
	SELECT a FROM y
)
INSERT INTO y
SELECT a+20 FROM t RETURNING *;
--#
-- source: with.sql:843
SELECT * FROM y;
--#
-- source: with.sql:845
WITH t AS (
	SELECT a FROM y
)
UPDATE y SET a = y.a-10 FROM t WHERE y.a > 20 AND t.a = y.a RETURNING y.a;
--#
-- source: with.sql:852
WITH RECURSIVE t(a) AS (
	SELECT 11
	UNION ALL
	SELECT a+1 FROM t WHERE a < 50
)
DELETE FROM y USING t WHERE t.a = y.a RETURNING y.a;
--#
-- source: with.sql:861
DROP TABLE y;
--#
-- source: with.sql:867
WITH x(n, b) AS (SELECT 1)
SELECT * FROM x;
--#
-- source: with.sql:871
WITH RECURSIVE x(n) AS (SELECT 1 INTERSECT SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:874
WITH RECURSIVE x(n) AS (SELECT 1 INTERSECT ALL SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:878
WITH RECURSIVE x(n) AS (SELECT 1 EXCEPT SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:881
WITH RECURSIVE x(n) AS (SELECT 1 EXCEPT ALL SELECT n+1 FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:885
WITH RECURSIVE x(n) AS (SELECT n FROM x)
	SELECT * FROM x;
--#
-- source: with.sql:889
WITH RECURSIVE x(n) AS (SELECT n FROM x UNION ALL SELECT 1)
	SELECT * FROM x;
--#
-- source: with.sql:897
WITH RECURSIVE x(n) AS (SELECT a FROM y WHERE a = 1
	UNION ALL
	SELECT x.n+1 FROM y LEFT JOIN x ON x.n = y.a WHERE n < 10)
SELECT * FROM x;
--#
-- source: with.sql:903
WITH RECURSIVE x(n) AS (SELECT a FROM y WHERE a = 1
	UNION ALL
	SELECT x.n+1 FROM x RIGHT JOIN y ON x.n = y.a WHERE n < 10)
SELECT * FROM x;
--#
-- source: with.sql:909
WITH RECURSIVE x(n) AS (SELECT a FROM y WHERE a = 1
	UNION ALL
	SELECT x.n+1 FROM x FULL JOIN y ON x.n = y.a WHERE n < 10)
SELECT * FROM x;
--#
-- source: with.sql:915
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x
                          WHERE n IN (SELECT * FROM x))
  SELECT * FROM x;
--#
-- source: with.sql:920
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT count(*) FROM x)
  SELECT * FROM x;
--#
-- source: with.sql:923
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT sum(n) FROM x)
  SELECT * FROM x;
--#
-- source: with.sql:927
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x ORDER BY 1)
  SELECT * FROM x;
--#
-- source: with.sql:931
WITH RECURSIVE x(n) AS (SELECT 1 UNION ALL SELECT n+1 FROM x LIMIT 10 OFFSET 1)
  SELECT * FROM x;
--#
-- source: with.sql:939
WITH RECURSIVE x(id) AS (values (1)
    UNION ALL
    SELECT (SELECT * FROM x) FROM x WHERE id < 5
) SELECT * FROM x;
--#
-- source: with.sql:945
WITH RECURSIVE
  x (id) AS (SELECT 1 UNION ALL SELECT id+1 FROM y WHERE id < 5),
  y (id) AS (SELECT 1 UNION ALL SELECT id+1 FROM x WHERE id < 5)
SELECT * FROM x;
--#
-- source: with.sql:951
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
       (SELECT i+1 FROM foo WHERE i < 10
          UNION ALL
       SELECT i+1 FROM foo WHERE i < 5)
) SELECT * FROM foo;
--#
-- source: with.sql:959
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
	   SELECT * FROM
       (SELECT i+1 FROM foo WHERE i < 10
          UNION ALL
       SELECT i+1 FROM foo WHERE i < 5) AS t
) SELECT * FROM foo;
--#
-- source: with.sql:968
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
       (SELECT i+1 FROM foo WHERE i < 10
          EXCEPT
       SELECT i+1 FROM foo WHERE i < 5)
) SELECT * FROM foo;
--#
-- source: with.sql:976
WITH RECURSIVE foo(i) AS
    (values (1)
    UNION ALL
       (SELECT i+1 FROM foo WHERE i < 10
          INTERSECT
       SELECT i+1 FROM foo WHERE i < 5)
) SELECT * FROM foo;
--#
-- source: with.sql:985
WITH RECURSIVE foo(i) AS
   (SELECT i FROM (VALUES(1),(2)) t(i)
   UNION ALL
   SELECT (i+1)::numeric(10,0) FROM foo WHERE i < 10)
SELECT * FROM foo;
--#
-- source: with.sql:992
WITH RECURSIVE foo(i) AS
   (SELECT i::numeric(3,0) FROM (VALUES(1),(2)) t(i)
   UNION ALL
   SELECT (i+1)::numeric(10,0) FROM foo WHERE i < 10)
SELECT * FROM foo;
--#
-- source: with.sql:999
CREATE TEMPORARY TABLE x (n integer);
--#
-- source: with.sql:1006
with cte(foo) as ( values(42) ) values((select foo from cte));
--#
-- source: with.sql:1007
with cte(foo) as ( select 42 ) select * from ((select foo from cte)) q;
--#
-- source: with.sql:1011
select ( with cte(foo) as ( values(f1) )
         select (select foo from cte) )
from int4_tbl;
--#
-- source: with.sql:1015
select ( with cte(foo) as ( values(f1) )
          values((select foo from cte)) )
from int4_tbl;
--#
-- source: with.sql:1022
WITH RECURSIVE t(j) AS (
    WITH RECURSIVE s(i) AS (
        VALUES (1)
        UNION ALL
        SELECT i+1 FROM s WHERE i < 10
    )
    SELECT i FROM s
    UNION ALL
    SELECT j+1 FROM t WHERE j < 10
)
SELECT * FROM t;
--#
-- source: with.sql:1038
WITH outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM innermost
         UNION SELECT 3)
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1046
WITH outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM outermost  
         UNION SELECT * FROM innermost)
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1054
WITH RECURSIVE outermost(x) AS (
  SELECT 1
  UNION (WITH innermost as (SELECT 2)
         SELECT * FROM outermost
         UNION SELECT * FROM innermost)
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1062
WITH RECURSIVE outermost(x) AS (
  WITH innermost as (SELECT 2 FROM outermost) 
    SELECT * FROM innermost
    UNION SELECT * from outermost
)
SELECT * FROM outermost ORDER BY 1;
--#
-- source: with.sql:1077
with
A as ( select q2 as id, (select q1) as x from int8_tbl ),
B as ( select id, row_number() over (partition by id) as r from A ),
C as ( select A.id, array(select B.id from B where B.id = A.id) from A )
select * from C;
--#
-- source: with.sql:1087
WITH RECURSIVE
  tab(id_key,link) AS (VALUES (1,17), (2,17), (3,17), (4,17), (6,17), (5,17)),
  iter (id_key, row_type, link) AS (
      SELECT 0, 'base', 17
    UNION ALL (
      WITH remaining(id_key, row_type, link, min) AS (
        SELECT tab.id_key, 'true'::text, iter.link, MIN(tab.id_key) OVER ()
        FROM tab INNER JOIN iter USING (link)
        WHERE tab.id_key > iter.id_key
      ),
      first_remaining AS (
        SELECT id_key, row_type, link
        FROM remaining
        WHERE id_key=min
      ),
      effect AS (
        SELECT tab.id_key, 'new'::text, tab.link
        FROM first_remaining e INNER JOIN tab ON e.id_key=tab.id_key
        WHERE e.row_type = 'false'
      )
      SELECT * FROM first_remaining
      UNION ALL SELECT * FROM effect
    )
  )
SELECT * FROM iter;
--#
-- source: with.sql:1113
WITH RECURSIVE
  tab(id_key,link) AS (VALUES (1,17), (2,17), (3,17), (4,17), (6,17), (5,17)),
  iter (id_key, row_type, link) AS (
      SELECT 0, 'base', 17
    UNION (
      WITH remaining(id_key, row_type, link, min) AS (
        SELECT tab.id_key, 'true'::text, iter.link, MIN(tab.id_key) OVER ()
        FROM tab INNER JOIN iter USING (link)
        WHERE tab.id_key > iter.id_key
      ),
      first_remaining AS (
        SELECT id_key, row_type, link
        FROM remaining
        WHERE id_key=min
      ),
      effect AS (
        SELECT tab.id_key, 'new'::text, tab.link
        FROM first_remaining e INNER JOIN tab ON e.id_key=tab.id_key
        WHERE e.row_type = 'false'
      )
      SELECT * FROM first_remaining
      UNION ALL SELECT * FROM effect
    )
  )
SELECT * FROM iter;
--#
-- source: with.sql:1144
WITH t AS (
    INSERT INTO y
    VALUES
        (11),
        (12),
        (13),
        (14),
        (15),
        (16),
        (17),
        (18),
        (19),
        (20)
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1164
WITH t AS (
    UPDATE y
    SET a=a+1
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1174
WITH t AS (
    DELETE FROM y
    WHERE a <= 10
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1184
WITH RECURSIVE t AS (
	INSERT INTO y
		SELECT a+5 FROM t2 WHERE a > 5
	RETURNING *
), t2 AS (
	UPDATE y SET a=a-11 RETURNING *
)
SELECT * FROM t
UNION ALL
SELECT * FROM t2;
--#
-- source: with.sql:1201
WITH t AS (
	DELETE FROM y RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1211
CREATE TEMP TABLE bug6051 AS
  select i from generate_series(1,3) as t(i);
--#
-- source: with.sql:1214
SELECT * FROM bug6051;
--#
-- source: with.sql:1216
WITH t1 AS ( DELETE FROM bug6051 RETURNING * )
INSERT INTO bug6051 SELECT * FROM t1;
--#
-- source: with.sql:1221
CREATE TEMP TABLE bug6051_2 (i int);
--#
-- source: with.sql:1231
SELECT * FROM bug6051_2;
--#
-- source: with.sql:1243
CREATE TEMP TABLE bug6051_3 AS
  SELECT a FROM generate_series(11,13) AS a;
--#
-- source: with.sql:1251
WITH t1 AS ( DELETE FROM bug6051_3 RETURNING * )
  INSERT INTO bug6051_3 SELECT * FROM t1;
--#
-- source: with.sql:1256
SELECT * FROM bug6051_3;
--#
-- source: with.sql:1259
EXPLAIN (VERBOSE, COSTS OFF)
SELECT q1 FROM
(
  WITH t_cte AS (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1267
SELECT q1 FROM
(
  WITH t_cte AS (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1274
EXPLAIN (VERBOSE, COSTS OFF)
SELECT q1 FROM
(
  WITH t_cte AS MATERIALIZED (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1282
SELECT q1 FROM
(
  WITH t_cte AS MATERIALIZED (SELECT * FROM int8_tbl t)
  SELECT q1, (SELECT q2 FROM t_cte WHERE t_cte.q1 = i8.q1) AS t_sub
  FROM int8_tbl i8
) ss;
--#
-- source: with.sql:1290
WITH RECURSIVE t(a) AS (
	SELECT 0
		UNION ALL
	SELECT a+1 FROM t WHERE a+1 < 5
), t2 as (
	INSERT INTO y
		SELECT * FROM t RETURNING *
)
SELECT * FROM t2 JOIN y USING (a) ORDER BY a;
--#
-- source: with.sql:1303
WITH t AS (
    DELETE FROM y
    WHERE a <= 10
    RETURNING *
)
INSERT INTO y SELECT -a FROM t RETURNING *;
--#
-- source: with.sql:1313
WITH t AS (
    UPDATE y SET a = a * 100 RETURNING *
)
SELECT * FROM t LIMIT 10;
--#
-- source: with.sql:1321
CREATE TABLE withz AS SELECT i AS k, (i || ' v')::text v FROM generate_series(1, 16, 3) i;
--#
-- source: with.sql:1322
ALTER TABLE withz ADD UNIQUE (k);
--#
-- source: with.sql:1333
WITH aa AS (
    INSERT INTO withz VALUES(1, 5) ON CONFLICT (k) DO UPDATE SET v = EXCLUDED.v
    WHERE withz.k != EXCLUDED.k
    RETURNING *
)
SELECT * FROM aa;
--#
-- source: with.sql:1341
SELECT * FROM withz ORDER BY k;
--#
-- source: with.sql:1347
WITH aa AS (SELECT 1 a, 2 b)
INSERT INTO withz VALUES(1, 'insert')
ON CONFLICT (k) DO UPDATE SET v = (SELECT b || ' update' FROM aa WHERE a = 1 LIMIT 1);
--#
-- source: with.sql:1350
WITH aa AS (SELECT 1 a, 2 b)
INSERT INTO withz VALUES(1, 'insert')
ON CONFLICT (k) DO UPDATE SET v = ' update' WHERE withz.k = (SELECT a FROM aa);
--#
-- source: with.sql:1356
WITH aa AS (SELECT 'a' a, 'b' b UNION ALL SELECT 'a' a, 'b' b)
INSERT INTO withz VALUES(1, 'insert')
ON CONFLICT (k) DO UPDATE SET v = (SELECT b || ' update' FROM aa WHERE a = 'a' LIMIT 1);
--#
-- source: with.sql:1359
WITH aa AS (SELECT 1 a, 2 b)
INSERT INTO withz VALUES(1, (SELECT b || ' insert' FROM aa WHERE a = 1 ))
ON CONFLICT (k) DO UPDATE SET v = (SELECT b || ' update' FROM aa WHERE a = 1 LIMIT 1);
--#
-- source: with.sql:1366
WITH simpletup AS (
  SELECT 2 k, 'Green' v),
upsert_cte AS (
  INSERT INTO withz VALUES(2, 'Blue') ON CONFLICT (k) DO
    UPDATE SET (k, v) = (SELECT k, v FROM simpletup WHERE simpletup.k = withz.k)
    RETURNING k, v)
INSERT INTO withz VALUES(2, 'Red') ON CONFLICT (k) DO
UPDATE SET (k, v) = (SELECT k, v FROM upsert_cte WHERE upsert_cte.k = withz.k)
RETURNING k, v;
--#
-- source: with.sql:1376
DROP TABLE withz;
--#
-- source: with.sql:1379
CREATE TABLE m AS SELECT i AS k, (i || ' v')::text v FROM generate_series(1, 16, 3) i;
--#
-- source: with.sql:1380
ALTER TABLE m ADD UNIQUE (k);
--#
-- source: with.sql:1382
WITH RECURSIVE cte_basic AS (SELECT 1 a, 'cte_basic val' b)
MERGE INTO m USING (select 0 k, 'merge source SubPlan' v) o ON m.k=o.k
WHEN MATCHED THEN UPDATE SET v = (SELECT b || ' merge update' FROM cte_basic WHERE cte_basic.a = m.k LIMIT 1)
WHEN NOT MATCHED THEN INSERT VALUES(o.k, o.v);
--#
-- source: with.sql:1393
SELECT * FROM m where k = 0;
--#
-- source: with.sql:1408
SELECT * FROM m where k = 1;
--#
-- source: with.sql:1423
SELECT * FROM m where k = 15;
--#
-- source: with.sql:1432
DROP TABLE m;
--#
-- source: with.sql:1437
INSERT INTO y SELECT generate_series(1, 3);
--#
-- source: with.sql:1438
CREATE TEMPORARY TABLE yy (a INTEGER);
--#
-- source: with.sql:1440
WITH RECURSIVE t1 AS (
  INSERT INTO y SELECT * FROM y RETURNING *
), t2 AS (
  INSERT INTO yy SELECT * FROM t1 RETURNING *
)
SELECT 1;
--#
-- source: with.sql:1448
SELECT * FROM yy;
--#
-- source: with.sql:1450
WITH RECURSIVE t1 AS (
  INSERT INTO yy SELECT * FROM t2 RETURNING *
), t2 AS (
  INSERT INTO y SELECT * FROM y RETURNING *
)
SELECT 1;
--#
-- source: with.sql:1472
CREATE TRIGGER y_trig BEFORE INSERT ON y FOR EACH ROW
    EXECUTE PROCEDURE y_trigger();
--#
-- source: with.sql:1475
WITH t AS (
    INSERT INTO y
    VALUES
        (21),
        (22),
        (23)
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1487
DROP TRIGGER y_trig ON y;
--#
-- source: with.sql:1489
CREATE TRIGGER y_trig AFTER INSERT ON y FOR EACH ROW
    EXECUTE PROCEDURE y_trigger();
--#
-- source: with.sql:1492
WITH t AS (
    INSERT INTO y
    VALUES
        (31),
        (32),
        (33)
    RETURNING *
)
SELECT * FROM t LIMIT 1;
--#
-- source: with.sql:1513
CREATE TRIGGER y_trig AFTER INSERT ON y FOR EACH STATEMENT
    EXECUTE PROCEDURE y_trigger();
--#
-- source: with.sql:1516
WITH t AS (
    INSERT INTO y
    VALUES
        (41),
        (42),
        (43)
    RETURNING *
)
SELECT * FROM t;
--#
-- source: with.sql:1533
CREATE TEMP TABLE parent ( id int, val text );
--#
-- source: with.sql:1537
INSERT INTO parent VALUES ( 1, 'p1' );
--#
-- source: with.sql:1538
INSERT INTO child1 VALUES ( 11, 'c11' ),( 12, 'c12' );
--#
-- source: with.sql:1539
INSERT INTO child2 VALUES ( 23, 'c21' ),( 24, 'c22' );
--#
-- source: with.sql:1541
WITH rcte AS ( SELECT sum(id) AS totalid FROM parent )
UPDATE parent SET id = id + totalid FROM rcte;
--#
-- source: with.sql:1544
SELECT * FROM parent;
--#
-- source: with.sql:1546
WITH wcte AS ( INSERT INTO child1 VALUES ( 42, 'new' ) RETURNING id AS newid )
UPDATE parent SET id = id + newid FROM wcte;
--#
-- source: with.sql:1551
WITH rcte AS ( SELECT max(id) AS maxid FROM parent )
DELETE FROM parent USING rcte WHERE id = maxid;
--#
-- source: with.sql:1556
WITH wcte AS ( INSERT INTO child2 VALUES ( 42, 'new2' ) RETURNING id AS newid )
DELETE FROM parent USING wcte WHERE id = newid;
--#
-- source: with.sql:1563
EXPLAIN (VERBOSE, COSTS OFF)
WITH wcte AS ( INSERT INTO int8_tbl VALUES ( 42, 47 ) RETURNING q2 )
DELETE FROM a_star USING wcte WHERE aa = q2;
--#
-- source: with.sql:1570
WITH RECURSIVE t AS (
	INSERT INTO y
		SELECT * FROM t
)
VALUES(FALSE);
--#
-- source: with.sql:1577
WITH t AS (
	INSERT INTO y VALUES(0)
)
SELECT * FROM t;
--#
-- source: with.sql:1583
SELECT * FROM (
	WITH t AS (UPDATE y SET a=a+1 RETURNING *)
	SELECT * FROM t
) ss;
--#
-- source: with.sql:1590
WITH t AS (
	INSERT INTO y VALUES(0)
)
VALUES(FALSE);
--#
-- source: with.sql:1609
CREATE OR REPLACE RULE y_rule AS ON INSERT TO y
  DO INSTEAD (NOTIFY foo;
--#
-- source: with.sql:1610
NOTIFY bar);
--#
-- source: with.sql:1620
with ordinality as (select 1 as x) select * from ordinality;
--#
-- source: with.sql:1623
WITH with_test AS (SELECT 42) INSERT INTO with_test VALUES (1);
--#
-- source: with.sql:1628
create temp table with_test (i int);
--#
-- source: with.sql:1629
with with_test as (select 42) insert into with_test select * from with_test;
--#
-- source: with.sql:1630
select * from with_test;
--#
-- source: with.sql:1631
drop table with_test;
--#
-- source: partition_join.sql:16
INSERT INTO prt1 SELECT i, i % 25, to_char(i, 'FM0000') FROM generate_series(0, 599) i WHERE i % 2 = 0;
--#
-- source: partition_join.sql:17
CREATE INDEX iprt1_p1_a on prt1_p1(a);
--#
-- source: partition_join.sql:18
CREATE INDEX iprt1_p2_a on prt1_p2(a);
--#
-- source: partition_join.sql:19
CREATE INDEX iprt1_p3_a on prt1_p3(a);
--#
-- source: partition_join.sql:20
ANALYZE prt1;
--#
-- source: partition_join.sql:26
INSERT INTO prt2 SELECT i % 25, i, to_char(i, 'FM0000') FROM generate_series(0, 599) i WHERE i % 3 = 0;
--#
-- source: partition_join.sql:27
CREATE INDEX iprt2_p1_b on prt2_p1(b);
--#
-- source: partition_join.sql:28
CREATE INDEX iprt2_p2_b on prt2_p2(b);
--#
-- source: partition_join.sql:29
CREATE INDEX iprt2_p3_b on prt2_p3(b);
--#
-- source: partition_join.sql:30
ANALYZE prt2;
--#
-- source: partition_join.sql:33
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:35
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:38
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1 t1
  LEFT JOIN prt1 t2 ON t1.a = t2.a
  LEFT JOIN prt1 t3 ON t2.a = t3.a;
--#
-- source: partition_join.sql:42
SELECT COUNT(*) FROM prt1 t1
  LEFT JOIN prt1 t2 ON t1.a = t2.a
  LEFT JOIN prt1 t3 ON t2.a = t3.a;
--#
-- source: partition_join.sql:47
EXPLAIN (COSTS OFF)
SELECT t1, t2 FROM prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:49
SELECT t1, t2 FROM prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:52
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 RIGHT JOIN prt2 t2 ON t1.a = t2.b WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:54
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 RIGHT JOIN prt2 t2 ON t1.a = t2.b WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:57
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:59
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b) WHERE t1.phv = t1.a OR t2.phv = t2.b ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:62
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.a < 450 AND t2.b > 250 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:64
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.a < 450 AND t2.b > 250 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:67
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:69
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:72
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 FULL JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 OR t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:74
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a < 450) t1 FULL JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 OR t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:77
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t2.b FROM prt2 t2 WHERE t2.a = 0) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:79
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t2.b FROM prt2 t2 WHERE t2.a = 0) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:82
EXPLAIN (COSTS OFF)
SELECT sum(t1.a), avg(t1.a), sum(t1.b), avg(t1.b) FROM prt1 t1 WHERE NOT EXISTS (SELECT 1 FROM prt2 t2 WHERE t1.a = t2.b);
--#
-- source: partition_join.sql:84
SELECT sum(t1.a), avg(t1.a), sum(t1.b), avg(t1.b) FROM prt1 t1 WHERE NOT EXISTS (SELECT 1 FROM prt2 t2 WHERE t1.a = t2.b);
--#
-- source: partition_join.sql:87
EXPLAIN (COSTS OFF)
SELECT * FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, least(t1.a,t2.a,t3.b) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.a = ss.t2a WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:91
SELECT * FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, least(t1.a,t2.a,t3.b) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.a = ss.t2a WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:95
EXPLAIN (COSTS OFF)
SELECT t1.a, ss.t2a, ss.t2c FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, t2.b t2b, t2.c t2c, least(t1.a,t2.a,t3.b) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.c = ss.t2c WHERE (t1.b + coalesce(ss.t2b, 0)) = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:99
SELECT t1.a, ss.t2a, ss.t2c FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t3.a AS t3a, t2.b t2b, t2.c t2c, least(t1.a,t2.a,t3.a) FROM prt1 t2 JOIN prt2 t3 ON (t2.a = t3.b)) ss
			  ON t1.c = ss.t2c WHERE (t1.b + coalesce(ss.t2b, 0)) = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:113
EXPLAIN (COSTS OFF)
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:117
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:121
EXPLAIN (COSTS OFF)
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.b;
--#
-- source: partition_join.sql:125
SELECT count(*) FROM prt1 t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2 t2) s
			  ON t1.a = s.b WHERE s.t1b = s.b;
--#
-- source: partition_join.sql:134
EXPLAIN (COSTS OFF)
SELECT a, b FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b)
  WHERE a BETWEEN 490 AND 510
  GROUP BY 1, 2 ORDER BY 1, 2;
--#
-- source: partition_join.sql:138
SELECT a, b FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b)
  WHERE a BETWEEN 490 AND 510
  GROUP BY 1, 2 ORDER BY 1, 2;
--#
-- source: partition_join.sql:152
INSERT INTO prt1_e SELECT i, i, i % 25 FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:153
CREATE INDEX iprt1_e_p1_ab2 on prt1_e_p1(((a+b)/2));
--#
-- source: partition_join.sql:154
CREATE INDEX iprt1_e_p2_ab2 on prt1_e_p2(((a+b)/2));
--#
-- source: partition_join.sql:155
CREATE INDEX iprt1_e_p3_ab2 on prt1_e_p3(((a+b)/2));
--#
-- source: partition_join.sql:156
ANALYZE prt1_e;
--#
-- source: partition_join.sql:162
INSERT INTO prt2_e SELECT i, i, i % 25 FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:163
ANALYZE prt2_e;
--#
-- source: partition_join.sql:165
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_e t1, prt2_e t2 WHERE (t1.a + t1.b)/2 = (t2.b + t2.a)/2 AND t1.c = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:167
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_e t1, prt2_e t2 WHERE (t1.a + t1.b)/2 = (t2.b + t2.a)/2 AND t1.c = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:172
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM prt1 t1, prt2 t2, prt1_e t3 WHERE t1.a = t2.b AND t1.a = (t3.a + t3.b)/2 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:174
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM prt1 t1, prt2 t2, prt1_e t3 WHERE t1.a = t2.b AND t1.a = (t3.a + t3.b)/2 AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:176
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) LEFT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:178
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) LEFT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.b = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:180
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) RIGHT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t3.c = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:182
SELECT t1.a, t1.c, t2.b, t2.c, t3.a + t3.b, t3.c FROM (prt1 t1 LEFT JOIN prt2 t2 ON t1.a = t2.b) RIGHT JOIN prt1_e t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t3.c = 0 ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:187
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:190
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:196
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b) FULL JOIN prt1 p4 (a,b,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:199
SELECT COUNT(*) FROM prt1 FULL JOIN prt2 p2(b,a,c) USING(a,b) FULL JOIN prt2 p3(b,a,c) USING (a, b) FULL JOIN prt1 p4 (a,b,c) USING (a, b)
  WHERE a BETWEEN 490 AND 510;
--#
-- source: partition_join.sql:204
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.phv, t2.b, t2.phv, t3.a + t3.b, t3.phv FROM ((SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b)) FULL JOIN (SELECT 50 phv, * FROM prt1_e WHERE prt1_e.c = 0) t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.a = t1.phv OR t2.b = t2.phv OR (t3.a + t3.b)/2 = t3.phv ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:206
SELECT t1.a, t1.phv, t2.b, t2.phv, t3.a + t3.b, t3.phv FROM ((SELECT 50 phv, * FROM prt1 WHERE prt1.b = 0) t1 FULL JOIN (SELECT 75 phv, * FROM prt2 WHERE prt2.a = 0) t2 ON (t1.a = t2.b)) FULL JOIN (SELECT 50 phv, * FROM prt1_e WHERE prt1_e.c = 0) t3 ON (t1.a = (t3.a + t3.b)/2) WHERE t1.a = t1.phv OR t2.b = t2.phv OR (t3.a + t3.b)/2 = t3.phv ORDER BY t1.a, t2.b, t3.a + t3.b;
--#
-- source: partition_join.sql:209
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1, prt1_e t2 WHERE t1.a = 0 AND t1.b = (t2.a + t2.b)/2) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:211
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1, prt1_e t2 WHERE t1.a = 0 AND t1.b = (t2.a + t2.b)/2) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:213
EXPLAIN (COSTS OFF)
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1 WHERE t1.b IN (SELECT (t1.a + t1.b)/2 FROM prt1_e t1 WHERE t1.c = 0)) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:215
SELECT t1.* FROM prt1 t1 WHERE t1.a IN (SELECT t1.b FROM prt2 t1 WHERE t1.b IN (SELECT (t1.a + t1.b)/2 FROM prt1_e t1 WHERE t1.c = 0)) AND t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:231
EXPLAIN (COSTS OFF)
SELECT t1.a, t2.b FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:233
SELECT t1.a, t2.b FROM (SELECT * FROM prt1 WHERE a < 450) t1 LEFT JOIN (SELECT * FROM prt2 WHERE b > 250) t2 ON t1.a = t2.b WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:237
EXPLAIN (COSTS OFF)
SELECT t1.a, t2.b FROM prt1 t1, prt2 t2 WHERE t1::text = t2::text AND t1.a = t2.b ORDER BY t1.a;
--#
-- source: partition_join.sql:239
SELECT t1.a, t2.b FROM prt1 t1, prt2 t2 WHERE t1::text = t2::text AND t1.a = t2.b ORDER BY t1.a;
--#
-- source: partition_join.sql:251
INSERT INTO prt1_m SELECT i, i, i % 25 FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:252
ANALYZE prt1_m;
--#
-- source: partition_join.sql:258
INSERT INTO prt2_m SELECT i, i, i % 25 FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:259
ANALYZE prt2_m;
--#
-- source: partition_join.sql:261
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_m WHERE prt1_m.c = 0) t1 FULL JOIN (SELECT * FROM prt2_m WHERE prt2_m.c = 0) t2 ON (t1.a = (t2.b + t2.a)/2 AND t2.b = (t1.a + t1.b)/2) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:263
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_m WHERE prt1_m.c = 0) t1 FULL JOIN (SELECT * FROM prt2_m WHERE prt2_m.c = 0) t2 ON (t1.a = (t2.b + t2.a)/2 AND t2.b = (t1.a + t1.b)/2) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:272
INSERT INTO plt1 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:273
ANALYZE plt1;
--#
-- source: partition_join.sql:279
INSERT INTO plt2 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:280
ANALYZE plt2;
--#
-- source: partition_join.sql:289
INSERT INTO plt1_e SELECT i, i, 'A' || to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:290
ANALYZE plt1_e;
--#
-- source: partition_join.sql:293
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM plt1 t1, plt2 t2, plt1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:295
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM plt1 t1, plt2 t2, plt1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:298
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt2 t2 WHERE t1.a = t2.b AND t1.a = 1 AND t1.a = 2;
--#
-- source: partition_join.sql:301
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 LEFT JOIN prt2 t2 ON t1.a = t2.b;
--#
-- source: partition_join.sql:304
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 RIGHT JOIN prt2 t2 ON t1.a = t2.b, prt1 t3 WHERE t2.b = t3.a;
--#
-- source: partition_join.sql:307
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1 WHERE a = 1 AND a = 2) t1 FULL JOIN prt2 t2 ON t1.a = t2.b WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:317
INSERT INTO pht1 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:318
ANALYZE pht1;
--#
-- source: partition_join.sql:324
INSERT INTO pht2 SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:325
ANALYZE pht2;
--#
-- source: partition_join.sql:334
INSERT INTO pht1_e SELECT i, i, 'A' || to_char(i/50, 'FM0000') FROM generate_series(0, 299, 2) i;
--#
-- source: partition_join.sql:335
ANALYZE pht1_e;
--#
-- source: partition_join.sql:338
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM pht1 t1, pht2 t2, pht1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:340
SELECT avg(t1.a), avg(t2.b), avg(t3.a + t3.b), t1.c, t2.c, t3.c FROM pht1 t1, pht2 t2, pht1_e t3 WHERE t1.b = t2.b AND t1.c = t2.c AND ltrim(t3.c, 'A') = t1.c GROUP BY t1.c, t2.c, t3.c ORDER BY t1.c, t2.c, t3.c;
--#
-- source: partition_join.sql:361
EXPLAIN (COSTS OFF)
SELECT avg(t1.a), avg(t2.b), t1.c, t2.c FROM plt1 t1 RIGHT JOIN plt2 t2 ON t1.c = t2.c WHERE t1.a % 25 = 0 GROUP BY t1.c, t2.c ORDER BY t1.c, t2.c;
--#
-- source: partition_join.sql:374
INSERT INTO prt1_l SELECT i, i % 25, to_char(i % 4, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:375
ANALYZE prt1_l;
--#
-- source: partition_join.sql:385
INSERT INTO prt2_l SELECT i % 25, i, to_char(i % 4, 'FM0000') FROM generate_series(0, 599, 3) i;
--#
-- source: partition_join.sql:386
ANALYZE prt2_l;
--#
-- source: partition_join.sql:389
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1, prt2_l t2 WHERE t1.a = t2.b AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:391
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1, prt2_l t2 WHERE t1.a = t2.b AND t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:394
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 LEFT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:396
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 LEFT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t1.b = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:399
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 RIGHT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:401
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_l t1 RIGHT JOIN prt2_l t2 ON t1.a = t2.b AND t1.c = t2.c WHERE t2.a = 0 ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:404
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_l WHERE prt1_l.b = 0) t1 FULL JOIN (SELECT * FROM prt2_l WHERE prt2_l.a = 0) t2 ON (t1.a = t2.b AND t1.c = t2.c) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:406
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_l WHERE prt1_l.b = 0) t1 FULL JOIN (SELECT * FROM prt2_l WHERE prt2_l.a = 0) t2 ON (t1.a = t2.b AND t1.c = t2.c) ORDER BY t1.a, t2.b;
--#
-- source: partition_join.sql:409
EXPLAIN (COSTS OFF)
SELECT * FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t2.c AS t2c, t2.b AS t2b, t3.b AS t3b, least(t1.a,t2.a,t3.b) FROM prt1_l t2 JOIN prt2_l t3 ON (t2.a = t3.b AND t2.c = t3.c)) ss
			  ON t1.a = ss.t2a AND t1.c = ss.t2c WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:413
SELECT * FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t2.a AS t2a, t2.c AS t2c, t2.b AS t2b, t3.b AS t3b, least(t1.a,t2.a,t3.b) FROM prt1_l t2 JOIN prt2_l t3 ON (t2.a = t3.b AND t2.c = t3.c)) ss
			  ON t1.a = ss.t2a AND t1.c = ss.t2c WHERE t1.b = 0 ORDER BY t1.a;
--#
-- source: partition_join.sql:427
EXPLAIN (COSTS OFF)
SELECT COUNT(*) FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2_l t2) s
			  ON t1.a = s.b AND t1.b = s.a AND t1.c = s.c
			  WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:432
SELECT COUNT(*) FROM prt1_l t1 LEFT JOIN LATERAL
			  (SELECT t1.b AS t1b, t2.* FROM prt2_l t2) s
			  ON t1.a = s.b AND t1.b = s.a AND t1.c = s.c
			  WHERE s.t1b = s.a;
--#
-- source: partition_join.sql:439
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM (SELECT * FROM prt1_l WHERE a = 1 AND a = 2) t1 RIGHT JOIN prt2_l t2 ON t1.a = t2.b AND t1.b = t2.a AND t1.c = t2.c;
--#
-- source: partition_join.sql:446
EXPLAIN (COSTS OFF)
DELETE FROM prt1_l
WHERE EXISTS (
  SELECT 1
    FROM int4_tbl,
         LATERAL (SELECT int4_tbl.f1 FROM int8_tbl LIMIT 2) ss
    WHERE prt1_l.c IS NULL);
--#
-- source: partition_join.sql:460
INSERT INTO prt1_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 499, 2) i;
--#
-- source: partition_join.sql:461
ANALYZE prt1_n;
--#
-- source: partition_join.sql:466
INSERT INTO prt2_n SELECT i, i, to_char(i/50, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:467
ANALYZE prt2_n;
--#
-- source: partition_join.sql:474
ANALYZE prt3_n;
--#
-- source: partition_join.sql:480
INSERT INTO prt4_n SELECT i, i, to_char(i, 'FM0000') FROM generate_series(0, 599, 2) i;
--#
-- source: partition_join.sql:481
ANALYZE prt4_n;
--#
-- source: partition_join.sql:484
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt4_n t2 WHERE t1.a = t2.a;
--#
-- source: partition_join.sql:486
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1, prt4_n t2, prt2 t3 WHERE t1.a = t2.a and t1.a = t3.b;
--#
-- source: partition_join.sql:491
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1 t1 LEFT JOIN prt2 t2 ON (t1.a < t2.b);
--#
-- source: partition_join.sql:496
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_m t1, prt2_m t2 WHERE t1.a = (t2.b + t2.a)/2;
--#
-- source: partition_join.sql:501
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_m t1 LEFT JOIN prt2_m t2 ON t1.a = t2.b;
--#
-- source: partition_join.sql:505
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_m t1 LEFT JOIN prt2_m t2 ON t1.c = t2.c;
--#
-- source: partition_join.sql:510
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 LEFT JOIN prt2_n t2 ON (t1.c = t2.c);
--#
-- source: partition_join.sql:515
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 JOIN prt2_n t2 ON (t1.c = t2.c) JOIN plt1 t3 ON (t1.c = t3.c);
--#
-- source: partition_join.sql:520
EXPLAIN (COSTS OFF)
SELECT t1.a, t1.c, t2.b, t2.c FROM prt1_n t1 FULL JOIN prt1 t2 ON (t1.c = t2.c);
--#
-- source: partition_join.sql:537
insert into prtx1 select 1 + i%30, i, i
  from generate_series(1,1000) i;
--#
-- source: partition_join.sql:539
insert into prtx2 select 1 + i%30, i, i
  from generate_series(1,500) i, generate_series(1,10) j;
--#
-- source: partition_join.sql:541
create index on prtx2 (b);
--#
-- source: partition_join.sql:542
create index on prtx2 (c);
--#
-- source: partition_join.sql:543
analyze prtx1;
--#
-- source: partition_join.sql:544
analyze prtx2;
--#
-- source: partition_join.sql:546
explain (costs off)
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and prtx2.b=prtx1.b and prtx2.c=123)
  and a<20 and c=120;
--#
-- source: partition_join.sql:552
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and prtx2.b=prtx1.b and prtx2.c=123)
  and a<20 and c=120;
--#
-- source: partition_join.sql:557
explain (costs off)
select * from prtx1
where not exists (select 1 from prtx2
                  where prtx2.a=prtx1.a and (prtx2.b=prtx1.b+1 or prtx2.c=99))
  and a<20 and c=91;
