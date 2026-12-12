-- PostgreSQL regression corpus shard.
-- Statements extracted from the PostgreSQL 19.0
-- regression suite (src/test/regress/sql, tag
-- REL_19_0) by tools/extract_pg_regress.py.
-- PostgreSQL License; see the PostgreSQL source
-- distribution for the license text.
-- Every statement here agrees with the PostgreSQL
-- 19.0 oracle verdict (both accept with round-trip,
-- or both reject). Known gaps live in
-- full_harvest.sql and tools/pg_known_gaps.txt.
--#
-- source: select.sql:8
SELECT * FROM onek
   WHERE onek.unique1 < 10
   ORDER BY onek.unique1;
--#
-- source: select.sql:15
SELECT onek.unique1, onek.stringu1 FROM onek
   WHERE onek.unique1 < 20
   ORDER BY unique1 using >;
--#
-- source: select.sql:22
SELECT onek.unique1, onek.stringu1 FROM onek
   WHERE onek.unique1 > 980
   ORDER BY stringu1 using <;
--#
-- source: select.sql:30
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 > 980
   ORDER BY string4 using <, unique1 using >;
--#
-- source: select.sql:38
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 > 980
   ORDER BY string4 using >, unique1 using <;
--#
-- source: select.sql:46
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 < 20
   ORDER BY unique1 using >, string4 using <;
--#
-- source: select.sql:54
SELECT onek.unique1, onek.string4 FROM onek
   WHERE onek.unique1 < 20
   ORDER BY unique1 using <, string4 using >;
--#
-- source: select.sql:65
ANALYZE onek2;
--#
-- source: select.sql:67
SET enable_seqscan TO off;
--#
-- source: select.sql:68
SET enable_bitmapscan TO off;
--#
-- source: select.sql:69
SET enable_sort TO off;
--#
-- source: select.sql:74
SELECT onek2.* FROM onek2 WHERE onek2.unique1 < 10;
--#
-- source: select.sql:79
SELECT onek2.unique1, onek2.stringu1 FROM onek2
    WHERE onek2.unique1 < 20
    ORDER BY unique1 using >;
--#
-- source: select.sql:86
SELECT onek2.unique1, onek2.stringu1 FROM onek2
   WHERE onek2.unique1 > 980;
--#
-- source: select.sql:89
RESET enable_seqscan;
--#
-- source: select.sql:90
RESET enable_bitmapscan;
--#
-- source: select.sql:91
RESET enable_sort;
--#
-- source: select.sql:100
SELECT p.name, p.age FROM person* p;
--#
-- source: select.sql:109
SELECT p.name, p.age FROM person* p ORDER BY age using >, name;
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
-- source: select.sql:147
CREATE TEMP TABLE nocols();
--#
-- source: select.sql:148
INSERT INTO nocols DEFAULT VALUES;
--#
-- source: select.sql:149
SELECT * FROM nocols n, LATERAL (VALUES(n.*)) v;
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
-- source: select.sql:167
SET enable_sort = false;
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
explain (costs off, analyze on, timing off, summary off, buffers off)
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
-- source: select.sql:212
explain (costs off)
select unique2 from onek2 where unique2 = 11 and stringu1 < 'B' for update;
--#
-- source: select.sql:214
select unique2 from onek2 where unique2 = 11 and stringu1 < 'B' for update;
--#
-- source: select.sql:216
explain (costs off)
select unique2 from onek2 where unique2 = 11 and stringu1 < 'C';
--#
-- source: select.sql:218
select unique2 from onek2 where unique2 = 11 and stringu1 < 'C';
--#
-- source: select.sql:220
SET enable_indexscan TO off;
--#
-- source: select.sql:225
explain (costs off)
select unique1, unique2 from onek2
  where (unique2 = 11 or unique1 = 0) and stringu1 < 'B';
--#
-- source: select.sql:228
select unique1, unique2 from onek2
  where (unique2 = 11 or unique1 = 0) and stringu1 < 'B';
--#
-- source: select.sql:230
explain (costs off)
select unique1, unique2 from onek2
  where (unique2 = 11 and stringu1 < 'B') or unique1 = 0;
--#
-- source: select.sql:233
select unique1, unique2 from onek2
  where (unique2 = 11 and stringu1 < 'B') or unique1 = 0;
--#
-- source: select.sql:235
RESET enable_indexscan;
--#
-- source: select.sql:239
begin;
--#
-- source: select.sql:240
create index onek2_index_full on onek2 (stringu1, unique2);
--#
-- source: select.sql:241
explain (costs off)
select unique2 from onek2
  where stringu1 < 'B'::name;
--#
-- source: select.sql:244
rollback;
--#
-- source: select.sql:251
SELECT 1 AS x ORDER BY x;
--#
-- source: select.sql:254
create function sillysrf(int) returns setof int as
  'values (1),(10),(2),($1)' language sql immutable;
--#
-- source: select.sql:257
select sillysrf(42);
--#
-- source: select.sql:258
select sillysrf(-1) order by 1;
--#
-- source: select.sql:260
drop function sillysrf(int);
--#
-- source: select.sql:264
select * from (values (2),(null),(1)) v(k) where k = k order by k;
--#
-- source: select.sql:265
select * from (values (2),(null),(1)) v(k) where k = k;
--#
-- source: select.sql:269
create table list_parted_tbl (a int,b int) partition by list (a);
--#
-- source: select.sql:270
create table list_parted_tbl1 partition of list_parted_tbl
  for values in (1) partition by list(b);
--#
-- source: select.sql:272
explain (costs off) select * from list_parted_tbl;
--#
-- source: select.sql:273
drop table list_parted_tbl;
--#
-- source: create_table.sql:6
CREATE TABLE unknowntab (
	u unknown    
);
--#
-- source: create_table.sql:10
CREATE TYPE unknown_comptype AS (
	u unknown    
);
--#
-- source: create_table.sql:15
CREATE TABLE tas_case WITH ("Fillfactor" = 10) AS SELECT 1 a;
--#
-- source: create_table.sql:17
CREATE UNLOGGED TABLE unlogged1 (a int primary key);
--#
-- source: create_table.sql:18
CREATE TEMPORARY TABLE unlogged2 (a int primary key);
--#
-- source: create_table.sql:19
SELECT relname, relkind, relpersistence FROM pg_class WHERE relname ~ '^unlogged\d' ORDER BY relname;
--#
-- source: create_table.sql:20
REINDEX INDEX unlogged1_pkey;
--#
-- source: create_table.sql:21
REINDEX INDEX unlogged2_pkey;
--#
-- source: create_table.sql:23
DROP TABLE unlogged2;
--#
-- source: create_table.sql:24
INSERT INTO unlogged1 VALUES (42);
--#
-- source: create_table.sql:25
CREATE UNLOGGED TABLE public.unlogged2 (a int primary key);
--#
-- source: create_table.sql:26
CREATE UNLOGGED TABLE pg_temp.unlogged3 (a int primary key);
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
CREATE UNLOGGED TABLE unlogged1 (a int) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:34
CREATE TABLE unlogged1 (a int) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:35
ALTER TABLE unlogged1 SET LOGGED;
--#
-- source: create_table.sql:36
ALTER TABLE unlogged1 SET UNLOGGED;
--#
-- source: create_table.sql:37
DROP TABLE unlogged1;
--#
-- source: create_table.sql:39
CREATE TABLE as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
--#
-- source: create_table.sql:41
CREATE TABLE IF NOT EXISTS as_select1 AS SELECT * FROM pg_class WHERE relkind = 'r';
--#
-- source: create_table.sql:42
DROP TABLE as_select1;
--#
-- source: create_table.sql:44
PREPARE select1 AS SELECT 1 as a;
--#
-- source: create_table.sql:45
CREATE TABLE as_select1 AS EXECUTE select1;
--#
-- source: create_table.sql:47
SELECT * FROM as_select1;
--#
-- source: create_table.sql:48
CREATE TABLE IF NOT EXISTS as_select1 AS EXECUTE select1;
--#
-- source: create_table.sql:50
DEALLOCATE select1;
--#
-- source: create_table.sql:60
SELECT firstc, lastc FROM extra_wide_table;
--#
-- source: create_table.sql:63
CREATE TABLE withoid() WITH OIDS;
--#
-- source: create_table.sql:64
CREATE TABLE withoid() WITH (oids);
--#
-- source: create_table.sql:65
CREATE TABLE withoid() WITH (oids = true);
--#
-- source: create_table.sql:68
CREATE TEMP TABLE withoutoid() WITHOUT OIDS;
--#
-- source: create_table.sql:68
DROP TABLE withoutoid;
--#
-- source: create_table.sql:69
CREATE TEMP TABLE withoutoid() WITH (oids = false);
--#
-- source: create_table.sql:72
CREATE TEMP TABLE relation_filenode_check(c1 int);
--#
-- source: create_table.sql:73
SELECT relpersistence,
  pg_filenode_relation (reltablespace, pg_relation_filenode(oid))
  FROM pg_class
  WHERE relname = 'relation_filenode_check';
--#
-- source: create_table.sql:77
DROP TABLE relation_filenode_check;
--#
-- source: create_table.sql:81
CREATE TABLE default_expr_column (id int DEFAULT (id));
--#
-- source: create_table.sql:82
CREATE TABLE default_expr_column (id int DEFAULT (bar.id));
--#
-- source: create_table.sql:83
CREATE TABLE default_expr_agg_column (id int DEFAULT (avg(id)));
--#
-- source: create_table.sql:85
CREATE TABLE default_expr_non_column (a int DEFAULT (avg(non_existent)));
--#
-- source: create_table.sql:87
CREATE TABLE default_expr_agg (a int DEFAULT (avg(1)));
--#
-- source: create_table.sql:89
CREATE TABLE default_expr_agg (a int DEFAULT (select 1));
--#
-- source: create_table.sql:91
CREATE TABLE default_expr_agg (a int DEFAULT (generate_series(1,3)));
--#
-- source: create_table.sql:94
BEGIN;
--#
-- source: create_table.sql:95
CREATE TABLE remember_create_subid (c int);
--#
-- source: create_table.sql:96
SAVEPOINT q;
--#
-- source: create_table.sql:96
DROP TABLE remember_create_subid;
--#
-- source: create_table.sql:96
ROLLBACK TO q;
--#
-- source: create_table.sql:97
COMMIT;
--#
-- source: create_table.sql:101
CREATE TABLE remember_node_subid (c int);
--#
-- source: create_table.sql:103
ALTER TABLE remember_node_subid ALTER c TYPE bigint;
--#
-- source: create_table.sql:104
DROP TABLE remember_node_subid;
--#
-- source: create_table.sql:109
CREATE TABLE two_not_null_constraints (
   col integer NOT NULL,
   CONSTRAINT two_not_null_constraints_col_not_null CHECK (col IS NOT NULL)
);
--#
-- source: create_table.sql:113
DROP TABLE two_not_null_constraints;
--#
-- source: create_table.sql:120
CREATE TABLE partitioned (
	a int
) INHERITS (some_table) PARTITION BY LIST (a);
--#
-- source: create_table.sql:125
CREATE TABLE partitioned (
	a1 int,
	a2 int
) PARTITION BY LIST (a1, a2);
--#
-- source: create_table.sql:131
CREATE FUNCTION retset (a int) RETURNS SETOF int AS $$ SELECT 1; $$ LANGUAGE SQL IMMUTABLE;
--#
-- source: create_table.sql:132
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (retset(a));
--#
-- source: create_table.sql:135
DROP FUNCTION retset(int);
--#
-- source: create_table.sql:137
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE ((avg(a)));
--#
-- source: create_table.sql:141
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE ((avg(a) OVER (PARTITION BY b)));
--#
-- source: create_table.sql:146
CREATE TABLE partitioned (
	a int
) PARTITION BY LIST ((a LIKE (SELECT 1)));
--#
-- source: create_table.sql:150
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE ((42));
--#
-- source: create_table.sql:154
CREATE FUNCTION const_func () RETURNS int AS $$ SELECT 1; $$ LANGUAGE SQL IMMUTABLE;
--#
-- source: create_table.sql:155
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (const_func());
--#
-- source: create_table.sql:158
DROP FUNCTION const_func();
--#
-- source: create_table.sql:161
CREATE TABLE partitioned (
    a int
) PARTITION BY MAGIC (a);
--#
-- source: create_table.sql:166
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (b);
--#
-- source: create_table.sql:171
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (xmin);
--#
-- source: create_table.sql:176
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE (((a, b)));
--#
-- source: create_table.sql:180
CREATE TABLE partitioned (
	a int,
	b int
) PARTITION BY RANGE (a, ('unknown'));
--#
-- source: create_table.sql:186
CREATE FUNCTION immut_func (a int) RETURNS int AS $$ SELECT a + random()::int; $$ LANGUAGE SQL;
--#
-- source: create_table.sql:187
CREATE TABLE partitioned (
	a int
) PARTITION BY RANGE (immut_func(a));
--#
-- source: create_table.sql:190
DROP FUNCTION immut_func(int);
--#
-- source: create_table.sql:193
CREATE TABLE partitioned (
	a point
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:196
CREATE TABLE partitioned (
	a point
) PARTITION BY LIST (a point_ops);
--#
-- source: create_table.sql:199
CREATE TABLE partitioned (
	a point
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:202
CREATE TABLE partitioned (
	a point
) PARTITION BY RANGE (a point_ops);
--#
-- source: create_table.sql:207
CREATE TABLE partitioned (
	a int,
	CONSTRAINT check_a CHECK (a > 0) NO INHERIT
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:213
CREATE FUNCTION plusone(a int) RETURNS INT AS $$ SELECT a+1; $$ LANGUAGE SQL;
--#
-- source: create_table.sql:215
CREATE TABLE partitioned (
	a int,
	b int,
	c text,
	d text
) PARTITION BY RANGE (a oid_ops, plusone(b), c collate "default", d collate "C");
--#
-- source: create_table.sql:223
SELECT relkind FROM pg_class WHERE relname = 'partitioned';
--#
-- source: create_table.sql:226
DROP FUNCTION plusone(int);
--#
-- source: create_table.sql:229
CREATE TABLE partitioned2 (
	a int,
	b text
) PARTITION BY RANGE ((a+1), substr(b, 1, 5));
--#
-- source: create_table.sql:233
CREATE TABLE fail () INHERITS (partitioned2);
--#
-- source: create_table.sql:239
INSERT INTO partitioned2 VALUES (1, 'hello');
--#
-- source: create_table.sql:240
CREATE TABLE part2_1 PARTITION OF partitioned2 FOR VALUES FROM (-1, 'aaaaa') TO (100, 'ccccc');
--#
-- source: create_table.sql:243
DROP TABLE partitioned, partitioned2;
--#
-- source: create_table.sql:246
create table partitioned (a int, b int)
  partition by list ((row(a, b)::partitioned));
--#
-- source: create_table.sql:248
create table partitioned1
  partition of partitioned for values in ('(1,2)'::partitioned);
--#
-- source: create_table.sql:250
create table partitioned2
  partition of partitioned for values in ('(2,4)'::partitioned);
--#
-- source: create_table.sql:252
explain (costs off)
select * from partitioned where row(a,b)::partitioned = '(1,2)'::partitioned;
--#
-- source: create_table.sql:254
drop table partitioned;
--#
-- source: create_table.sql:257
create table partitioned (a int, b int)
  partition by list ((partitioned));
--#
-- source: create_table.sql:259
create table partitioned1
  partition of partitioned for values in ('(1,2)');
--#
-- source: create_table.sql:261
create table partitioned2
  partition of partitioned for values in ('(2,4)');
--#
-- source: create_table.sql:263
explain (costs off)
select * from partitioned where partitioned = '(1,2)'::partitioned;
--#
-- source: create_table.sql:269
create domain intdom1 as int;
--#
-- source: create_table.sql:271
create table partitioned (
	a intdom1,
	b text
) partition by range (a);
--#
-- source: create_table.sql:276
alter table partitioned drop column a;
--#
-- source: create_table.sql:278
drop domain intdom1;
--#
-- source: create_table.sql:280
drop domain intdom1 cascade;
--#
-- source: create_table.sql:282
table partitioned;
--#
-- source: create_table.sql:287
create table partitioned (
	a intdom1,
	b text
) partition by range (plusone(a));
--#
-- source: create_table.sql:307
CREATE TABLE list_parted (
	a int
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:310
CREATE TABLE part_p1 PARTITION OF list_parted FOR VALUES IN ('1');
--#
-- source: create_table.sql:311
CREATE TABLE part_p2 PARTITION OF list_parted FOR VALUES IN (2);
--#
-- source: create_table.sql:312
CREATE TABLE part_p3 PARTITION OF list_parted FOR VALUES IN ((2+1));
--#
-- source: create_table.sql:313
CREATE TABLE part_null PARTITION OF list_parted FOR VALUES IN (null);
--#
-- source: create_table.sql:317
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (somename);
--#
-- source: create_table.sql:318
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (somename.somename);
--#
-- source: create_table.sql:319
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (a);
--#
-- source: create_table.sql:320
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (sum(a));
--#
-- source: create_table.sql:321
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (sum(somename));
--#
-- source: create_table.sql:322
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (sum(1));
--#
-- source: create_table.sql:323
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN ((select 1));
--#
-- source: create_table.sql:324
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN (generate_series(4, 6));
--#
-- source: create_table.sql:325
CREATE TABLE part_bogus_expr_fail PARTITION OF list_parted FOR VALUES IN ((1+1) collate "POSIX");
--#
-- source: create_table.sql:328
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES IN ();
--#
-- source: create_table.sql:330
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES FROM (1) TO (2);
--#
-- source: create_table.sql:332
CREATE TABLE fail_part PARTITION OF list_parted FOR VALUES WITH (MODULUS 10, REMAINDER 1);
--#
-- source: create_table.sql:335
CREATE TABLE part_default PARTITION OF list_parted DEFAULT;
--#
-- source: create_table.sql:336
CREATE TABLE fail_default_part PARTITION OF list_parted DEFAULT;
--#
-- source: create_table.sql:339
CREATE TABLE bools (
	a bool
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:342
CREATE TABLE bools_true PARTITION OF bools FOR VALUES IN (1);
--#
-- source: create_table.sql:343
DROP TABLE bools;
--#
-- source: create_table.sql:346
CREATE TABLE moneyp (
	a money
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:349
CREATE TABLE moneyp_10 PARTITION OF moneyp FOR VALUES IN (10);
--#
-- source: create_table.sql:350
CREATE TABLE moneyp_11 PARTITION OF moneyp FOR VALUES IN ('11');
--#
-- source: create_table.sql:351
CREATE TABLE moneyp_12 PARTITION OF moneyp FOR VALUES IN (to_char(12, '99')::int);
--#
-- source: create_table.sql:352
DROP TABLE moneyp;
--#
-- source: create_table.sql:355
CREATE TABLE bigintp (
	a bigint
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:358
CREATE TABLE bigintp_10 PARTITION OF bigintp FOR VALUES IN (10);
--#
-- source: create_table.sql:360
CREATE TABLE bigintp_10_2 PARTITION OF bigintp FOR VALUES IN ('10');
--#
-- source: create_table.sql:361
DROP TABLE bigintp;
--#
-- source: create_table.sql:363
CREATE TABLE range_parted (
	a date
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:368
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (somename) TO ('2019-01-01');
--#
-- source: create_table.sql:370
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (somename.somename) TO ('2019-01-01');
--#
-- source: create_table.sql:372
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (a) TO ('2019-01-01');
--#
-- source: create_table.sql:374
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (max(a)) TO ('2019-01-01');
--#
-- source: create_table.sql:376
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (max(somename)) TO ('2019-01-01');
--#
-- source: create_table.sql:378
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (max('2019-02-01'::date)) TO ('2019-01-01');
--#
-- source: create_table.sql:380
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM ((select 1)) TO ('2019-01-01');
--#
-- source: create_table.sql:382
CREATE TABLE part_bogus_expr_fail PARTITION OF range_parted
  FOR VALUES FROM (generate_series(1, 3)) TO ('2019-01-01');
--#
-- source: create_table.sql:386
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES IN ('a');
--#
-- source: create_table.sql:388
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES WITH (MODULUS 10, REMAINDER 1);
--#
-- source: create_table.sql:391
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES FROM ('a', 1) TO ('z');
--#
-- source: create_table.sql:392
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES FROM ('a') TO ('z', 1);
--#
-- source: create_table.sql:395
CREATE TABLE fail_part PARTITION OF range_parted FOR VALUES FROM (null) TO (maxvalue);
--#
-- source: create_table.sql:401
CREATE TABLE hash_parted (
	a int
) PARTITION BY HASH (a);
--#
-- source: create_table.sql:404
CREATE TABLE hpart_1 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 10, REMAINDER 0);
--#
-- source: create_table.sql:405
CREATE TABLE hpart_2 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 50, REMAINDER 1);
--#
-- source: create_table.sql:406
CREATE TABLE hpart_3 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 200, REMAINDER 2);
--#
-- source: create_table.sql:407
CREATE TABLE hpart_4 PARTITION OF hash_parted FOR VALUES WITH (MODULUS 10, REMAINDER 3);
--#
-- source: create_table.sql:409
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES WITH (MODULUS 25, REMAINDER 3);
--#
-- source: create_table.sql:411
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES WITH (MODULUS 150, REMAINDER 3);
--#
-- source: create_table.sql:413
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES WITH (MODULUS 100, REMAINDER 3);
--#
-- source: create_table.sql:415
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES FROM ('a', 1) TO ('z');
--#
-- source: create_table.sql:417
CREATE TABLE fail_part PARTITION OF hash_parted FOR VALUES IN (1000);
--#
-- source: create_table.sql:420
CREATE TABLE fail_default_part PARTITION OF hash_parted DEFAULT;
--#
-- source: create_table.sql:425
CREATE TABLE unparted (
	a int
);
--#
-- source: create_table.sql:428
CREATE TABLE fail_part PARTITION OF unparted FOR VALUES IN ('a');
--#
-- source: create_table.sql:429
CREATE TABLE fail_part PARTITION OF unparted FOR VALUES WITH (MODULUS 2, REMAINDER 1);
--#
-- source: create_table.sql:430
DROP TABLE unparted;
--#
-- source: create_table.sql:433
CREATE TEMP TABLE temp_parted (
	a int
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:436
CREATE TABLE fail_part PARTITION OF temp_parted FOR VALUES IN ('a');
--#
-- source: create_table.sql:437
DROP TABLE temp_parted;
--#
-- source: create_table.sql:441
CREATE TABLE list_parted2 (
	a varchar
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:444
CREATE TABLE part_null_z PARTITION OF list_parted2 FOR VALUES IN (null, 'z');
--#
-- source: create_table.sql:445
CREATE TABLE part_ab PARTITION OF list_parted2 FOR VALUES IN ('a', 'b');
--#
-- source: create_table.sql:446
CREATE TABLE list_parted2_def PARTITION OF list_parted2 DEFAULT;
--#
-- source: create_table.sql:448
CREATE TABLE fail_part PARTITION OF list_parted2 FOR VALUES IN (null);
--#
-- source: create_table.sql:449
CREATE TABLE fail_part PARTITION OF list_parted2 FOR VALUES IN ('b', 'c');
--#
-- source: create_table.sql:451
INSERT INTO list_parted2 VALUES('X');
--#
-- source: create_table.sql:452
CREATE TABLE fail_part PARTITION OF list_parted2 FOR VALUES IN ('W', 'X', 'Y');
--#
-- source: create_table.sql:454
CREATE TABLE range_parted2 (
	a int
) PARTITION BY RANGE (a);
--#
-- source: create_table.sql:459
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (1) TO (0);
--#
-- source: create_table.sql:461
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (1) TO (1);
--#
-- source: create_table.sql:463
CREATE TABLE part0 PARTITION OF range_parted2 FOR VALUES FROM (minvalue) TO (1);
--#
-- source: create_table.sql:464
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (minvalue) TO (2);
--#
-- source: create_table.sql:465
CREATE TABLE part1 PARTITION OF range_parted2 FOR VALUES FROM (1) TO (10);
--#
-- source: create_table.sql:466
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (-1) TO (1);
--#
-- source: create_table.sql:467
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (9) TO (maxvalue);
--#
-- source: create_table.sql:468
CREATE TABLE part2 PARTITION OF range_parted2 FOR VALUES FROM (20) TO (30);
--#
-- source: create_table.sql:469
CREATE TABLE part3 PARTITION OF range_parted2 FOR VALUES FROM (30) TO (40);
--#
-- source: create_table.sql:470
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (10) TO (30);
--#
-- source: create_table.sql:471
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (10) TO (50);
--#
-- source: create_table.sql:474
CREATE TABLE range2_default PARTITION OF range_parted2 DEFAULT;
--#
-- source: create_table.sql:477
CREATE TABLE fail_default_part PARTITION OF range_parted2 DEFAULT;
--#
-- source: create_table.sql:480
INSERT INTO range_parted2 VALUES (85);
--#
-- source: create_table.sql:481
CREATE TABLE fail_part PARTITION OF range_parted2 FOR VALUES FROM (80) TO (90);
--#
-- source: create_table.sql:482
CREATE TABLE part4 PARTITION OF range_parted2 FOR VALUES FROM (90) TO (100);
--#
-- source: create_table.sql:485
CREATE TABLE range_parted3 (
	a int,
	b int
) PARTITION BY RANGE (a, (b+1));
--#
-- source: create_table.sql:490
CREATE TABLE part00 PARTITION OF range_parted3 FOR VALUES FROM (0, minvalue) TO (0, maxvalue);
--#
-- source: create_table.sql:491
CREATE TABLE fail_part PARTITION OF range_parted3 FOR VALUES FROM (0, minvalue) TO (0, 1);
--#
-- source: create_table.sql:493
CREATE TABLE part10 PARTITION OF range_parted3 FOR VALUES FROM (1, minvalue) TO (1, 1);
--#
-- source: create_table.sql:494
CREATE TABLE part11 PARTITION OF range_parted3 FOR VALUES FROM (1, 1) TO (1, 10);
--#
-- source: create_table.sql:495
CREATE TABLE part12 PARTITION OF range_parted3 FOR VALUES FROM (1, 10) TO (1, maxvalue);
--#
-- source: create_table.sql:496
CREATE TABLE fail_part PARTITION OF range_parted3 FOR VALUES FROM (1, 10) TO (1, 20);
--#
-- source: create_table.sql:497
CREATE TABLE range3_default PARTITION OF range_parted3 DEFAULT;
--#
-- source: create_table.sql:502
CREATE TABLE fail_part PARTITION OF range_parted3 FOR VALUES FROM (1, minvalue) TO (1, maxvalue);
--#
-- source: create_table.sql:505
CREATE TABLE hash_parted2 (
	a varchar
) PARTITION BY HASH (a);
--#
-- source: create_table.sql:508
CREATE TABLE h2part_1 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 4, REMAINDER 2);
--#
-- source: create_table.sql:509
CREATE TABLE h2part_2 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 0);
--#
-- source: create_table.sql:510
CREATE TABLE h2part_3 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 4);
--#
-- source: create_table.sql:511
CREATE TABLE h2part_4 PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 5);
--#
-- source: create_table.sql:513
CREATE TABLE fail_part PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 2, REMAINDER 1);
--#
-- source: create_table.sql:515
CREATE TABLE fail_part PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 0, REMAINDER 1);
--#
-- source: create_table.sql:517
CREATE TABLE fail_part PARTITION OF hash_parted2 FOR VALUES WITH (MODULUS 8, REMAINDER 8);
--#
-- source: create_table.sql:521
CREATE TABLE parted (
	a text,
	b int NOT NULL DEFAULT 0,
	CONSTRAINT check_a CHECK (length(a) > 0)
) PARTITION BY LIST (a);
--#
-- source: create_table.sql:527
CREATE TABLE part_a PARTITION OF parted FOR VALUES IN ('a');
--#
-- source: create_table.sql:530
SELECT attname, attislocal, attinhcount FROM pg_attribute
  WHERE attrelid = 'part_a'::regclass and attnum > 0
  ORDER BY attnum;
--#
-- source: create_table.sql:537
CREATE TABLE part_b PARTITION OF parted (
	b NOT NULL,
	b DEFAULT 1,
	b CHECK (b >= 0),
	CONSTRAINT check_a CHECK (length(a) > 0)
) FOR VALUES IN ('b');
--#
-- source: create_table.sql:544
CREATE TABLE part_b PARTITION OF parted (
	b NOT NULL DEFAULT 1,
	CONSTRAINT check_a CHECK (length(a) > 0),
	CONSTRAINT check_b CHECK (b >= 0)
) FOR VALUES IN ('b');
--#
-- source: create_table.sql:550
SELECT conname, conislocal, coninhcount FROM pg_constraint WHERE conrelid = 'part_b'::regclass ORDER BY coninhcount DESC, conname;
--#
-- source: create_table.sql:553
ALTER TABLE parted ADD CONSTRAINT check_b CHECK (b >= 0);
--#
-- source: create_table.sql:557
ALTER TABLE part_b DROP CONSTRAINT check_a;
--#
-- source: create_table.sql:558
ALTER TABLE part_b DROP CONSTRAINT check_b;
--#
-- source: create_table.sql:563
ALTER TABLE parted DROP CONSTRAINT check_a, DROP CONSTRAINT check_b;
--#
-- source: create_table.sql:567
CREATE TABLE fail_part_col_not_found PARTITION OF parted FOR VALUES IN ('c') PARTITION BY RANGE (c);
--#
-- source: create_table.sql:568
CREATE TABLE part_c PARTITION OF parted (b WITH OPTIONS NOT NULL DEFAULT 0) FOR VALUES IN ('c') PARTITION BY RANGE ((b));
--#
-- source: create_table.sql:571
CREATE TABLE part_c_1_10 PARTITION OF part_c FOR VALUES FROM (1) TO (10);
--#
-- source: create_table.sql:574
create table parted_notnull_inh_test (a int default 1, b int not null default 0) partition by list (a);
--#
-- source: create_table.sql:575
create table parted_notnull_inh_test1 partition of parted_notnull_inh_test (a not null, b default 1) for values in (1);
--#
-- source: create_table.sql:576
insert into parted_notnull_inh_test (b) values (null);
--#
-- source: create_table.sql:579
drop table parted_notnull_inh_test;
--#
-- source: create_table.sql:582
create table parted_boolean_col (a bool, b text) partition by list(a);
--#
-- source: create_table.sql:583
create table parted_boolean_less partition of parted_boolean_col
  for values in ('foo' < 'bar');
--#
-- source: create_table.sql:585
create table parted_boolean_greater partition of parted_boolean_col
  for values in ('foo' > 'bar');
--#
-- source: create_table.sql:587
drop table parted_boolean_col;
--#
-- source: create_table.sql:590
create table parted_collate_must_match (a text collate "C", b text collate "C")
  partition by range (a);
--#
-- source: create_table.sql:593
create table parted_collate_must_match1 partition of parted_collate_must_match
  (a collate "POSIX") for values from ('a') to ('m');
--#
-- source: create_table.sql:596
create table parted_collate_must_match2 partition of parted_collate_must_match
  (b collate "POSIX") for values from ('m') to ('z');
--#
-- source: create_table.sql:598
drop table parted_collate_must_match;
--#
-- source: create_table.sql:603
create table test_part_coll_posix (a text) partition by range (a collate "POSIX");
--#
-- source: create_table.sql:605
create table test_part_coll partition of test_part_coll_posix for values from ('a' collate "C") to ('g');
--#
-- source: create_table.sql:607
create table test_part_coll2 partition of test_part_coll_posix for values from ('g') to ('m');
--#
-- source: create_table.sql:609
create table test_part_coll_cast partition of test_part_coll_posix for values from (name 'm' collate "C") to ('s');
--#
-- source: create_table.sql:611
create table test_part_coll_cast2 partition of test_part_coll_posix for values from (name 's') to ('z');
--#
-- source: create_table.sql:613
drop table test_part_coll_posix;
--#
-- source: create_table.sql:632
CREATE TABLE range_parted4 (a int, b int, c int) PARTITION BY RANGE (abs(a), abs(b), c);
--#
-- source: create_table.sql:633
CREATE TABLE unbounded_range_part PARTITION OF range_parted4 FOR VALUES FROM (MINVALUE, MINVALUE, MINVALUE) TO (MAXVALUE, MAXVALUE, MAXVALUE);
--#
-- source: create_table.sql:635
DROP TABLE unbounded_range_part;
--#
-- source: create_table.sql:636
CREATE TABLE range_parted4_1 PARTITION OF range_parted4 FOR VALUES FROM (MINVALUE, MINVALUE, MINVALUE) TO (1, MAXVALUE, MAXVALUE);
--#
-- source: create_table.sql:638
CREATE TABLE range_parted4_2 PARTITION OF range_parted4 FOR VALUES FROM (3, 4, 5) TO (6, 7, MAXVALUE);
--#
-- source: create_table.sql:640
CREATE TABLE range_parted4_3 PARTITION OF range_parted4 FOR VALUES FROM (6, 8, MINVALUE) TO (9, MAXVALUE, MAXVALUE);
--#
-- source: create_table.sql:642
DROP TABLE range_parted4;
--#
-- source: create_table.sql:645
CREATE FUNCTION my_int4_sort(int4,int4) RETURNS int LANGUAGE sql
  AS $$ SELECT CASE WHEN $1 = $2 THEN 0 WHEN $1 > $2 THEN 1 ELSE -1 END; $$;
--#
-- source: create_table.sql:647
CREATE OPERATOR CLASS test_int4_ops FOR TYPE int4 USING btree AS
  OPERATOR 1 < (int4,int4), OPERATOR 2 <= (int4,int4),
  OPERATOR 3 = (int4,int4), OPERATOR 4 >= (int4,int4),
  OPERATOR 5 > (int4,int4), FUNCTION 1 my_int4_sort(int4,int4);
--#
-- source: create_table.sql:651
CREATE TABLE partkey_t (a int4) PARTITION BY RANGE (a test_int4_ops);
--#
-- source: create_table.sql:652
CREATE TABLE partkey_t_1 PARTITION OF partkey_t FOR VALUES FROM (0) TO (1000);
--#
-- source: create_table.sql:653
INSERT INTO partkey_t VALUES (100);
--#
-- source: create_table.sql:654
INSERT INTO partkey_t VALUES (200);
--#
-- source: create_table.sql:657
DROP TABLE parted, list_parted, range_parted, list_parted2, range_parted2, range_parted3;
--#
-- source: create_table.sql:658
DROP TABLE partkey_t, hash_parted, hash_parted2;
--#
-- source: create_table.sql:659
DROP OPERATOR CLASS test_int4_ops USING btree;
--#
-- source: create_table.sql:660
DROP FUNCTION my_int4_sort(int4,int4);
--#
-- source: create_table.sql:663
CREATE TABLE parted_col_comment (a int, b text) PARTITION BY LIST (a);
--#
-- source: create_table.sql:664
COMMENT ON TABLE parted_col_comment IS 'Am partitioned table';
--#
-- source: create_table.sql:665
COMMENT ON COLUMN parted_col_comment.a IS 'Partition key';
--#
-- source: create_table.sql:666
SELECT obj_description('parted_col_comment'::regclass);
--#
-- source: create_table.sql:668
DROP TABLE parted_col_comment;
--#
-- source: create_table.sql:671
CREATE TABLE parted_col_comment (a int, b text) PARTITION BY LIST (a) WITH (fillfactor=100);
--#
-- source: create_table.sql:674
CREATE TABLE arrlp (a int[]) PARTITION BY LIST (a);
--#
-- source: create_table.sql:675
CREATE TABLE arrlp12 PARTITION OF arrlp FOR VALUES IN ('{1}', '{2}');
--#
-- source: create_table.sql:677
DROP TABLE arrlp;
--#
-- source: create_table.sql:680
create table boolspart (a bool) partition by list (a);
--#
-- source: create_table.sql:681
create table boolspart_t partition of boolspart for values in (true);
--#
-- source: create_table.sql:682
create table boolspart_f partition of boolspart for values in (false);
--#
-- source: create_table.sql:684
drop table boolspart;
--#
-- source: create_table.sql:687
create table perm_parted (a int) partition by list (a);
--#
-- source: create_table.sql:688
create temporary table temp_parted (a int) partition by list (a);
--#
-- source: create_table.sql:689
create table perm_part partition of temp_parted default;
--#
-- source: create_table.sql:690
create temp table temp_part partition of perm_parted default;
--#
-- source: create_table.sql:691
create temp table temp_part partition of temp_parted default;
--#
-- source: create_table.sql:692
drop table perm_parted cascade;
--#
-- source: create_table.sql:693
drop table temp_parted cascade;
--#
-- source: create_table.sql:696
create table tab_part_create (a int) partition by list (a);
--#
-- source: create_table.sql:697
create or replace function func_part_create() returns trigger
  language plpgsql as $$
  begin
    execute 'create table tab_part_create_1 partition of tab_part_create for values in (1)';
    return null;
  end $$;
--#
-- source: create_table.sql:703
create trigger trig_part_create before insert on tab_part_create
  for each statement execute procedure func_part_create();
--#
-- source: create_table.sql:705
insert into tab_part_create values (1);
--#
-- source: create_table.sql:706
drop table tab_part_create;
--#
-- source: create_table.sql:707
drop function func_part_create();
--#
-- source: create_table.sql:710
create table volatile_partbound_test (partkey timestamp) partition by range (partkey);
--#
-- source: create_table.sql:711
create table volatile_partbound_test1 partition of volatile_partbound_test for values from (minvalue) to (current_timestamp);
--#
-- source: create_table.sql:712
create table volatile_partbound_test2 partition of volatile_partbound_test for values from (current_timestamp) to (maxvalue);
--#
-- source: create_table.sql:714
insert into volatile_partbound_test values (current_timestamp);
--#
-- source: create_table.sql:715
select tableoid::regclass from volatile_partbound_test;
--#
-- source: create_table.sql:716
drop table volatile_partbound_test;
--#
-- source: create_table.sql:720
create table defcheck (a int, b int) partition by list (b);
--#
-- source: create_table.sql:721
create table defcheck_def (a int, c int, b int);
--#
-- source: create_table.sql:722
alter table defcheck_def drop c;
--#
-- source: create_table.sql:723
alter table defcheck attach partition defcheck_def default;
--#
-- source: create_table.sql:724
alter table defcheck_def add check (b <= 0 and b is not null);
--#
-- source: create_table.sql:725
create table defcheck_1 partition of defcheck for values in (1, null);
--#
-- source: create_table.sql:728
insert into defcheck_def values (0, 0);
--#
-- source: create_table.sql:729
create table defcheck_0 partition of defcheck for values in (0);
--#
-- source: create_table.sql:730
drop table defcheck;
--#
-- source: create_table.sql:734
create table part_column_drop (
  useless_1 int,
  id int,
  useless_2 int,
  d int,
  b int,
  useless_3 int
) partition by range (id);
--#
-- source: create_table.sql:742
alter table part_column_drop drop column useless_1;
--#
-- source: create_table.sql:743
alter table part_column_drop drop column useless_2;
--#
-- source: create_table.sql:744
alter table part_column_drop drop column useless_3;
--#
-- source: create_table.sql:745
create index part_column_drop_b_pred on part_column_drop(b) where b = 1;
--#
-- source: create_table.sql:746
create index part_column_drop_b_expr on part_column_drop((b = 1));
--#
-- source: create_table.sql:747
create index part_column_drop_d_pred on part_column_drop(d) where d = 2;
--#
-- source: create_table.sql:748
create index part_column_drop_d_expr on part_column_drop((d = 2));
--#
-- source: create_table.sql:749
create table part_column_drop_1_10 partition of
  part_column_drop for values from (1) to (10);
--#
-- source: create_table.sql:753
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
-- source: insert.sql:43
CREATE TABLE large_tuple_test (a int, b text) WITH (fillfactor = 10);
--#
-- source: insert.sql:44
ALTER TABLE large_tuple_test ALTER COLUMN b SET STORAGE plain;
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
-- source: insert.sql:68
create type insert_test_type as (if1 int, if2 text[]);
--#
-- source: insert.sql:70
create table inserttest (f1 int, f2 int[],
                         f3 insert_test_type, f4 insert_test_type[]);
--#
-- source: insert.sql:73
insert into inserttest (f2[1], f2[2]) values (1,2);
--#
-- source: insert.sql:74
insert into inserttest (f2[1], f2[2]) values (3,4), (5,6);
--#
-- source: insert.sql:75
insert into inserttest (f2[1], f2[2]) select 7,8;
--#
-- source: insert.sql:76
insert into inserttest (f2[1], f2[2]) values (1,default);
--#
-- source: insert.sql:79
insert into inserttest (f2[(select 1)], f2[(1 IS NOT NULL)::int + 1]) values (9,10), (11,12) RETURNING f2;
--#
-- source: insert.sql:82
insert into inserttest (f3.if1, f3.if2) values (1,array['foo']);
--#
-- source: insert.sql:83
insert into inserttest (f3.if1, f3.if2) values (1,'{foo}'), (2,'{bar}');
--#
-- source: insert.sql:84
insert into inserttest (f3.if1, f3.if2) select 3, '{baz,quux}';
--#
-- source: insert.sql:85
insert into inserttest (f3.if1, f3.if2) values (1,default);
--#
-- source: insert.sql:87
insert into inserttest (f3.if2[1], f3.if2[2]) values ('foo', 'bar');
--#
-- source: insert.sql:88
insert into inserttest (f3.if2[1], f3.if2[2]) values ('foo', 'bar'), ('baz', 'quux');
--#
-- source: insert.sql:89
insert into inserttest (f3.if2[1], f3.if2[2]) select 'bear', 'beer';
--#
-- source: insert.sql:91
insert into inserttest (f4[1].if2[1], f4[1].if2[2]) values ('foo', 'bar');
--#
-- source: insert.sql:92
insert into inserttest (f4[1].if2[1], f4[1].if2[2]) values ('foo', 'bar'), ('baz', 'quux');
--#
-- source: insert.sql:93
insert into inserttest (f4[1].if2[1], f4[1].if2[2]) select 'bear', 'beer';
--#
-- source: insert.sql:98
create table inserttest2 (f1 bigint, f2 text);
--#
-- source: insert.sql:99
create rule irule1 as on insert to inserttest2 do also
  insert into inserttest (f3.if2[1], f3.if2[2])
  values (new.f1,new.f2);
--#
-- source: insert.sql:102
create rule irule2 as on insert to inserttest2 do also
  insert into inserttest (f4[1].if1, f4[1].if2[2])
  values (1,'fool'),(new.f1,new.f2);
--#
-- source: insert.sql:105
create rule irule3 as on insert to inserttest2 do also
  insert into inserttest (f4[1].if1, f4[1].if2[2])
  select new.f1, new.f2;
--#
-- source: insert.sql:110
drop table inserttest2;
--#
-- source: insert.sql:115
create domain insert_pos_ints as int[] check (value[1] > 0);
--#
-- source: insert.sql:117
create domain insert_test_domain as insert_test_type
  check ((value).if2[1] is not null);
--#
-- source: insert.sql:120
create table inserttesta (f1 int, f2 insert_pos_ints);
--#
-- source: insert.sql:121
create table inserttestb (f3 insert_test_domain, f4 insert_test_domain[]);
--#
-- source: insert.sql:123
insert into inserttesta (f2[1], f2[2]) values (1,2);
--#
-- source: insert.sql:124
insert into inserttesta (f2[1], f2[2]) values (3,4), (5,6);
--#
-- source: insert.sql:125
insert into inserttesta (f2[1], f2[2]) select 7,8;
--#
-- source: insert.sql:126
insert into inserttesta (f2[1], f2[2]) values (1,default);
--#
-- source: insert.sql:127
insert into inserttesta (f2[1], f2[2]) values (0,2);
--#
-- source: insert.sql:128
insert into inserttesta (f2[1], f2[2]) values (3,4), (0,6);
--#
-- source: insert.sql:129
insert into inserttesta (f2[1], f2[2]) select 0,8;
--#
-- source: insert.sql:131
insert into inserttestb (f3.if1, f3.if2) values (1,array['foo']);
--#
-- source: insert.sql:132
insert into inserttestb (f3.if1, f3.if2) values (1,'{foo}'), (2,'{bar}');
--#
-- source: insert.sql:133
insert into inserttestb (f3.if1, f3.if2) select 3, '{baz,quux}';
--#
-- source: insert.sql:134
insert into inserttestb (f3.if1, f3.if2) values (1,default);
--#
-- source: insert.sql:135
insert into inserttestb (f3.if1, f3.if2) values (1,array[null]);
--#
-- source: insert.sql:136
insert into inserttestb (f3.if1, f3.if2) values (1,'{null}'), (2,'{bar}');
--#
-- source: insert.sql:137
insert into inserttestb (f3.if1, f3.if2) select 3, '{null,quux}';
--#
-- source: insert.sql:139
insert into inserttestb (f3.if2[1], f3.if2[2]) values ('foo', 'bar');
--#
-- source: insert.sql:140
insert into inserttestb (f3.if2[1], f3.if2[2]) values ('foo', 'bar'), ('baz', 'quux');
--#
-- source: insert.sql:141
insert into inserttestb (f3.if2[1], f3.if2[2]) select 'bear', 'beer';
--#
-- source: insert.sql:143
insert into inserttestb (f3, f4[1].if2[1], f4[1].if2[2]) values (row(1,'{x}'), 'foo', 'bar');
--#
-- source: insert.sql:144
insert into inserttestb (f3, f4[1].if2[1], f4[1].if2[2]) values (row(1,'{x}'), 'foo', 'bar'), (row(2,'{y}'), 'baz', 'quux');
--#
-- source: insert.sql:145
insert into inserttestb (f3, f4[1].if2[1], f4[1].if2[2]) select row(1,'{x}')::insert_test_domain, 'bear', 'beer';
--#
-- source: insert.sql:147
select * from inserttesta;
--#
-- source: insert.sql:148
select * from inserttestb;
--#
-- source: insert.sql:152
create rule irule1 as on insert to inserttest2 do also
  insert into inserttestb (f3.if2[1], f3.if2[2])
  values (new.f1,new.f2);
--#
-- source: insert.sql:155
create rule irule2 as on insert to inserttest2 do also
  insert into inserttestb (f4[1].if1, f4[1].if2[2])
  values (1,'fool'),(new.f1,new.f2);
--#
-- source: insert.sql:158
create rule irule3 as on insert to inserttest2 do also
  insert into inserttestb (f4[1].if1, f4[1].if2[2])
  select new.f1, new.f2;
--#
-- source: insert.sql:164
drop table inserttesta;
--#
-- source: insert.sql:165
drop table inserttestb;
--#
-- source: insert.sql:166
drop domain insert_pos_ints;
--#
-- source: insert.sql:167
drop domain insert_test_domain;
--#
-- source: insert.sql:172
create domain insert_nnarray as int[]
  check (value[1] is not null and value[2] is not null);
--#
-- source: insert.sql:175
create domain insert_test_domain as insert_test_type
  check ((value).if1 is not null and (value).if2 is not null);
--#
-- source: insert.sql:178
create table inserttesta (f1 insert_nnarray);
--#
-- source: insert.sql:179
insert into inserttesta (f1[1]) values (1);
--#
-- source: insert.sql:180
insert into inserttesta (f1[1], f1[2]) values (1, 2);
--#
-- source: insert.sql:182
create table inserttestb (f1 insert_test_domain);
--#
-- source: insert.sql:183
insert into inserttestb (f1.if1) values (1);
--#
-- source: insert.sql:184
insert into inserttestb (f1.if1, f1.if2) values (1, '{foo}');
--#
-- source: insert.sql:188
drop domain insert_nnarray;
--#
-- source: insert.sql:189
drop type insert_test_type cascade;
--#
-- source: insert.sql:192
create table range_parted (
	a text,
	b int
) partition by range (a, (b+0));
--#
-- source: insert.sql:198
insert into range_parted values ('a', 11);
--#
-- source: insert.sql:200
create table part1 partition of range_parted for values from ('a', 1) to ('a', 10);
--#
-- source: insert.sql:201
create table part2 partition of range_parted for values from ('a', 10) to ('a', 20);
--#
-- source: insert.sql:202
create table part3 partition of range_parted for values from ('b', 1) to ('b', 10);
--#
-- source: insert.sql:203
create table part4 partition of range_parted for values from ('b', 10) to ('b', 20);
--#
-- source: insert.sql:206
insert into part1 values ('a', 11);
--#
-- source: insert.sql:207
insert into part1 values ('b', 1);
--#
-- source: insert.sql:209
insert into part1 values ('a', 1);
--#
-- source: insert.sql:211
insert into part4 values ('b', 21);
--#
-- source: insert.sql:212
insert into part4 values ('a', 10);
--#
-- source: insert.sql:214
insert into part4 values ('b', 10);
--#
-- source: insert.sql:217
insert into part1 values (null);
--#
-- source: insert.sql:219
insert into part1 values (1);
--#
-- source: insert.sql:221
create table list_parted (
	a text,
	b int
) partition by list (lower(a));
--#
-- source: insert.sql:225
create table part_aa_bb partition of list_parted FOR VALUES IN ('aa', 'bb');
--#
-- source: insert.sql:226
create table part_cc_dd partition of list_parted FOR VALUES IN ('cc', 'dd');
--#
-- source: insert.sql:227
create table part_null partition of list_parted FOR VALUES IN (null);
--#
-- source: insert.sql:230
insert into part_aa_bb values ('cc', 1);
--#
-- source: insert.sql:231
insert into part_aa_bb values ('AAa', 1);
--#
-- source: insert.sql:232
insert into part_aa_bb values (null);
--#
-- source: insert.sql:234
insert into part_cc_dd values ('cC', 1);
--#
-- source: insert.sql:235
insert into part_null values (null, 0);
--#
-- source: insert.sql:238
create table part_ee_ff partition of list_parted for values in ('ee', 'ff') partition by range (b);
--#
-- source: insert.sql:239
create table part_ee_ff1 partition of part_ee_ff for values from (1) to (10);
--#
-- source: insert.sql:240
create table part_ee_ff2 partition of part_ee_ff for values from (10) to (20);
--#
-- source: insert.sql:243
create table part_default partition of list_parted default;
--#
-- source: insert.sql:246
insert into part_default values ('aa', 2);
--#
-- source: insert.sql:247
insert into part_default values (null, 2);
--#
-- source: insert.sql:249
insert into part_default values ('Zz', 2);
--#
-- source: insert.sql:252
drop table part_default;
--#
-- source: insert.sql:253
create table part_xx_yy partition of list_parted for values in ('xx', 'yy') partition by list (a);
--#
-- source: insert.sql:254
create table part_xx_yy_p1 partition of part_xx_yy for values in ('xx');
--#
-- source: insert.sql:255
create table part_xx_yy_defpart partition of part_xx_yy default;
--#
-- source: insert.sql:256
create table part_default partition of list_parted default partition by range(b);
--#
-- source: insert.sql:257
create table part_default_p1 partition of part_default for values from (20) to (30);
--#
-- source: insert.sql:258
create table part_default_p2 partition of part_default for values from (30) to (40);
--#
-- source: insert.sql:261
insert into part_ee_ff1 values ('EE', 11);
--#
-- source: insert.sql:262
insert into part_default_p2 values ('gg', 43);
--#
-- source: insert.sql:264
insert into part_ee_ff1 values ('cc', 1);
--#
-- source: insert.sql:265
insert into part_default values ('gg', 43);
--#
-- source: insert.sql:267
insert into part_ee_ff1 values ('ff', 1);
--#
-- source: insert.sql:268
insert into part_ee_ff2 values ('ff', 11);
--#
-- source: insert.sql:269
insert into part_default_p1 values ('cd', 25);
--#
-- source: insert.sql:270
insert into part_default_p2 values ('de', 35);
--#
-- source: insert.sql:271
insert into list_parted values ('ab', 21);
--#
-- source: insert.sql:272
insert into list_parted values ('xx', 1);
--#
-- source: insert.sql:273
insert into list_parted values ('yy', 2);
--#
-- source: insert.sql:274
select tableoid::regclass, * from list_parted;
--#
-- source: insert.sql:279
insert into range_parted values ('a', 0);
--#
-- source: insert.sql:281
insert into range_parted values ('a', 1);
--#
-- source: insert.sql:282
insert into range_parted values ('a', 10);
--#
-- source: insert.sql:284
insert into range_parted values ('a', 20);
--#
-- source: insert.sql:286
insert into range_parted values ('b', 1);
--#
-- source: insert.sql:287
insert into range_parted values ('b', 10);
--#
-- source: insert.sql:289
insert into range_parted values ('a');
--#
-- source: insert.sql:292
create table part_def partition of range_parted default;
--#
-- source: insert.sql:294
insert into part_def values ('b', 10);
--#
-- source: insert.sql:296
insert into part_def values ('c', 10);
--#
-- source: insert.sql:297
insert into range_parted values (null, null);
--#
-- source: insert.sql:298
insert into range_parted values ('a', null);
--#
-- source: insert.sql:299
insert into range_parted values (null, 19);
--#
-- source: insert.sql:300
insert into range_parted values ('b', 20);
--#
-- source: insert.sql:302
select tableoid::regclass, * from range_parted;
--#
-- source: insert.sql:304
insert into list_parted values (null, 1);
--#
-- source: insert.sql:305
insert into list_parted (a) values ('aA');
--#
-- source: insert.sql:307
insert into list_parted values ('EE', 0);
--#
-- source: insert.sql:308
insert into part_ee_ff values ('EE', 0);
--#
-- source: insert.sql:310
insert into list_parted values ('EE', 1);
--#
-- source: insert.sql:311
insert into part_ee_ff values ('EE', 10);
--#
-- source: insert.sql:315
create table part_gg partition of list_parted for values in ('gg') partition by range (b);
--#
-- source: insert.sql:316
create table part_gg1 partition of part_gg for values from (minvalue) to (1);
--#
-- source: insert.sql:317
create table part_gg2 partition of part_gg for values from (1) to (10) partition by range (b);
--#
-- source: insert.sql:318
create table part_gg2_1 partition of part_gg2 for values from (1) to (5);
--#
-- source: insert.sql:319
create table part_gg2_2 partition of part_gg2 for values from (5) to (10);
--#
-- source: insert.sql:321
create table part_ee_ff3 partition of part_ee_ff for values from (20) to (30) partition by range (b);
--#
-- source: insert.sql:322
create table part_ee_ff3_1 partition of part_ee_ff3 for values from (20) to (25);
--#
-- source: insert.sql:323
create table part_ee_ff3_2 partition of part_ee_ff3 for values from (25) to (30);
--#
-- source: insert.sql:325
truncate list_parted;
--#
-- source: insert.sql:326
insert into list_parted values ('aa'), ('cc');
--#
-- source: insert.sql:327
insert into list_parted select 'Ff', s.a from generate_series(1, 29) s(a);
--#
-- source: insert.sql:328
insert into list_parted select 'gg', s.a from generate_series(1, 9) s(a);
--#
-- source: insert.sql:329
insert into list_parted (b) values (1);
--#
-- source: insert.sql:330
select tableoid::regclass::text, a, min(b) as min_b, max(b) as max_b from list_parted group by 1, 2 order by 1;
--#
-- source: insert.sql:334
create table hash_parted (
	a int
) partition by hash (a part_test_int4_ops);
--#
-- source: insert.sql:337
create table hpart0 partition of hash_parted for values with (modulus 4, remainder 0);
--#
-- source: insert.sql:338
create table hpart1 partition of hash_parted for values with (modulus 4, remainder 1);
--#
-- source: insert.sql:339
create table hpart2 partition of hash_parted for values with (modulus 4, remainder 2);
--#
-- source: insert.sql:340
create table hpart3 partition of hash_parted for values with (modulus 4, remainder 3);
--#
-- source: insert.sql:342
insert into hash_parted values(generate_series(1,10));
--#
-- source: insert.sql:345
insert into hpart0 values(12),(16);
--#
-- source: insert.sql:347
insert into hpart0 values(11);
--#
-- source: insert.sql:349
insert into hpart3 values(11);
--#
-- source: insert.sql:352
select tableoid::regclass as part, a, a%4 as "remainder = a % 4"
from hash_parted order by part;
--#
-- source: insert.sql:360
drop table range_parted, list_parted;
--#
-- source: insert.sql:361
drop table hash_parted;
--#
-- source: insert.sql:365
create table list_parted (a int) partition by list (a);
--#
-- source: insert.sql:368
insert into part_default values (null);
--#
-- source: insert.sql:369
insert into part_default values (1);
--#
-- source: insert.sql:370
insert into part_default values (-1);
--#
-- source: insert.sql:371
select tableoid::regclass, a from list_parted;
--#
-- source: insert.sql:373
drop table list_parted;
--#
-- source: insert.sql:376
create table mlparted (a int, b int) partition by range (a, b);
--#
-- source: insert.sql:377
create table mlparted1 (b int not null, a int not null) partition by range ((b+0));
--#
-- source: insert.sql:378
create table mlparted11 (like mlparted1);
--#
-- source: insert.sql:379
alter table mlparted11 drop a;
--#
-- source: insert.sql:380
alter table mlparted11 add a int;
--#
-- source: insert.sql:382
alter table mlparted11 add a int not null;
--#
-- source: insert.sql:384
select attrelid::regclass, attname, attnum
from pg_attribute
where attname = 'a'
 and (attrelid = 'mlparted'::regclass
   or attrelid = 'mlparted1'::regclass
   or attrelid = 'mlparted11'::regclass)
order by attrelid::regclass::text;
--#
-- source: insert.sql:392
alter table mlparted1 attach partition mlparted11 for values from (2) to (5);
--#
-- source: insert.sql:393
alter table mlparted attach partition mlparted1 for values from (1, 2) to (1, 10);
--#
-- source: insert.sql:396
insert into mlparted values (1, 2);
--#
-- source: insert.sql:397
select tableoid::regclass, * from mlparted;
--#
-- source: insert.sql:400
insert into mlparted (a, b) values (1, 5);
--#
-- source: insert.sql:402
truncate mlparted;
--#
-- source: insert.sql:403
alter table mlparted add constraint check_b check (b = 3);
--#
-- source: insert.sql:406
create function mlparted11_trig_fn()
returns trigger AS
$$
begin
  NEW.b := 4;
  return NEW;
end;
$$
language plpgsql;
--#
-- source: insert.sql:415
create trigger mlparted11_trig before insert ON mlparted11
  for each row execute procedure mlparted11_trig_fn();
--#
-- source: insert.sql:422
drop trigger mlparted11_trig on mlparted11;
--#
-- source: insert.sql:423
drop function mlparted11_trig_fn();
--#
-- source: insert.sql:428
insert into mlparted1 (a, b) values (2, 3);
--#
-- source: insert.sql:431
create table lparted_nonullpart (a int, b char) partition by list (b);
--#
-- source: insert.sql:432
create table lparted_nonullpart_a partition of lparted_nonullpart for values in ('a');
--#
-- source: insert.sql:433
insert into lparted_nonullpart values (1);
--#
-- source: insert.sql:434
drop table lparted_nonullpart;
--#
-- source: insert.sql:437
alter table mlparted drop constraint check_b;
--#
-- source: insert.sql:438
create table mlparted12 partition of mlparted1 for values from (5) to (10);
--#
-- source: insert.sql:439
create table mlparted2 (b int not null, a int not null);
--#
-- source: insert.sql:440
alter table mlparted attach partition mlparted2 for values from (1, 10) to (1, 20);
--#
-- source: insert.sql:441
create table mlparted3 partition of mlparted for values from (1, 20) to (1, 30);
--#
-- source: insert.sql:442
create table mlparted4 (like mlparted);
--#
-- source: insert.sql:443
alter table mlparted4 drop a;
--#
-- source: insert.sql:444
alter table mlparted4 add a int not null;
--#
-- source: insert.sql:445
alter table mlparted attach partition mlparted4 for values from (1, 30) to (1, 40);
--#
-- source: insert.sql:446
with ins (a, b, c) as
  (insert into mlparted (b, a) select s.a, 1 from generate_series(2, 39) s(a) returning tableoid::regclass, *)
  select a, b, min(c), max(c) from ins group by a, b order by 1;
--#
-- source: insert.sql:450
alter table mlparted add c text;
--#
-- source: insert.sql:451
create table mlparted5 (c text, a int not null, b int not null) partition by list (c);
--#
-- source: insert.sql:452
create table mlparted5a (a int not null, c text, b int not null);
--#
-- source: insert.sql:453
alter table mlparted5 attach partition mlparted5a for values in ('a');
--#
-- source: insert.sql:454
alter table mlparted attach partition mlparted5 for values from (1, 40) to (1, 50);
--#
-- source: insert.sql:455
alter table mlparted add constraint check_b check (a = 1 and b < 45);
--#
-- source: insert.sql:456
insert into mlparted values (1, 45, 'a');
--#
-- source: insert.sql:457
create function mlparted5abrtrig_func() returns trigger as $$ begin new.c = 'b'; return new; end; $$ language plpgsql;
--#
-- source: insert.sql:458
create trigger mlparted5abrtrig before insert on mlparted5a for each row execute procedure mlparted5abrtrig_func();
--#
-- source: insert.sql:459
insert into mlparted5 (a, b, c) values (1, 40, 'a');
--#
-- source: insert.sql:460
drop table mlparted5;
--#
-- source: insert.sql:464
create table mlparted_def partition of mlparted default partition by range(a);
--#
-- source: insert.sql:465
create table mlparted_def1 partition of mlparted_def for values from (40) to (50);
--#
-- source: insert.sql:466
create table mlparted_def2 partition of mlparted_def for values from (50) to (60);
--#
-- source: insert.sql:467
insert into mlparted values (40, 100);
--#
-- source: insert.sql:468
insert into mlparted_def1 values (42, 100);
--#
-- source: insert.sql:469
insert into mlparted_def2 values (54, 50);
--#
-- source: insert.sql:471
insert into mlparted values (70, 100);
--#
-- source: insert.sql:472
insert into mlparted_def1 values (52, 50);
--#
-- source: insert.sql:473
insert into mlparted_def2 values (34, 50);
--#
-- source: insert.sql:475
create table mlparted_defd partition of mlparted_def default;
--#
-- source: insert.sql:478
select tableoid::regclass, * from mlparted_def;
--#
-- source: insert.sql:482
alter table mlparted add d int, add e int;
--#
-- source: insert.sql:483
alter table mlparted drop e;
--#
-- source: insert.sql:484
create table mlparted5 partition of mlparted
  for values from (1, 40) to (1, 50) partition by range (c);
--#
-- source: insert.sql:486
create table mlparted5_ab partition of mlparted5
  for values from ('a') to ('c') partition by list (c);
--#
-- source: insert.sql:489
create table mlparted5_cd partition of mlparted5
  for values from ('c') to ('e') partition by list (c);
--#
-- source: insert.sql:491
create table mlparted5_a partition of mlparted5_ab for values in ('a');
--#
-- source: insert.sql:492
create table mlparted5_b (d int, b int, c text, a int);
--#
-- source: insert.sql:493
alter table mlparted5_ab attach partition mlparted5_b for values in ('b');
--#
-- source: insert.sql:495
insert into mlparted values (1, 2, 'a', 1);
--#
-- source: insert.sql:496
insert into mlparted values (1, 40, 'a', 1);
--#
-- source: insert.sql:497
insert into mlparted values (1, 45, 'b', 1);
--#
-- source: insert.sql:498
insert into mlparted values (1, 45, 'c', 1);
--#
-- source: insert.sql:499
insert into mlparted values (1, 45, 'f', 1);
--#
-- source: insert.sql:500
select tableoid::regclass, * from mlparted order by a, b, c, d;
--#
-- source: insert.sql:501
alter table mlparted drop d;
--#
-- source: insert.sql:504
alter table mlparted add e int, add d int;
--#
-- source: insert.sql:517
create table key_desc (a int, b int) partition by list ((a+0));
--#
-- source: insert.sql:518
create table key_desc_1 partition of key_desc for values in (1) partition by range (b);
--#
-- source: insert.sql:520
create user regress_insert_other_user;
--#
-- source: insert.sql:521
grant select (a) on key_desc_1 to regress_insert_other_user;
--#
-- source: insert.sql:522
grant insert on key_desc to regress_insert_other_user;
--#
-- source: insert.sql:524
set role regress_insert_other_user;
--#
-- source: insert.sql:526
insert into key_desc values (1, 1);
--#
-- source: insert.sql:528
reset role;
--#
-- source: insert.sql:529
grant select (b) on key_desc_1 to regress_insert_other_user;
--#
-- source: insert.sql:535
insert into key_desc values (2, 1);
--#
-- source: insert.sql:537
revoke all on key_desc from regress_insert_other_user;
--#
-- source: insert.sql:538
revoke all on key_desc_1 from regress_insert_other_user;
--#
-- source: insert.sql:539
drop role regress_insert_other_user;
--#
-- source: insert.sql:540
drop table key_desc, key_desc_1;
--#
-- source: insert.sql:543
create table mcrparted (a int, b int, c int) partition by range (a, abs(b), c);
--#
-- source: insert.sql:544
create table mcrparted0 partition of mcrparted for values from (minvalue, 0, 0) to (1, maxvalue, maxvalue);
--#
-- source: insert.sql:545
create table mcrparted2 partition of mcrparted for values from (10, 6, minvalue) to (10, maxvalue, minvalue);
--#
-- source: insert.sql:546
create table mcrparted4 partition of mcrparted for values from (21, minvalue, 0) to (30, 20, minvalue);
--#
-- source: insert.sql:550
create table mcrparted0 partition of mcrparted for values from (minvalue, minvalue, minvalue) to (1, maxvalue, maxvalue);
--#
-- source: insert.sql:551
create table mcrparted1 partition of mcrparted for values from (2, 1, minvalue) to (10, 5, 10);
--#
-- source: insert.sql:552
create table mcrparted2 partition of mcrparted for values from (10, 6, minvalue) to (10, maxvalue, maxvalue);
--#
-- source: insert.sql:553
create table mcrparted3 partition of mcrparted for values from (11, 1, 1) to (20, 10, 10);
--#
-- source: insert.sql:554
create table mcrparted4 partition of mcrparted for values from (21, minvalue, minvalue) to (30, 20, maxvalue);
--#
-- source: insert.sql:555
create table mcrparted5 partition of mcrparted for values from (30, 21, 20) to (maxvalue, maxvalue, maxvalue);
--#
-- source: insert.sql:558
insert into mcrparted values (null, null, null);
--#
-- source: insert.sql:561
insert into mcrparted values (0, 1, 1);
--#
-- source: insert.sql:562
insert into mcrparted0 values (0, 1, 1);
--#
-- source: insert.sql:565
insert into mcrparted values (9, 1000, 1);
--#
-- source: insert.sql:566
insert into mcrparted1 values (9, 1000, 1);
--#
-- source: insert.sql:567
insert into mcrparted values (10, 5, -1);
--#
-- source: insert.sql:568
insert into mcrparted1 values (10, 5, -1);
--#
-- source: insert.sql:569
insert into mcrparted values (2, 1, 0);
--#
-- source: insert.sql:570
insert into mcrparted1 values (2, 1, 0);
--#
-- source: insert.sql:573
insert into mcrparted values (10, 6, 1000);
--#
-- source: insert.sql:574
insert into mcrparted2 values (10, 6, 1000);
--#
-- source: insert.sql:575
insert into mcrparted values (10, 1000, 1000);
--#
-- source: insert.sql:576
insert into mcrparted2 values (10, 1000, 1000);
--#
-- source: insert.sql:579
insert into mcrparted values (11, 1, -1);
--#
-- source: insert.sql:580
insert into mcrparted3 values (11, 1, -1);
--#
-- source: insert.sql:583
insert into mcrparted values (30, 21, 20);
--#
-- source: insert.sql:584
insert into mcrparted5 values (30, 21, 20);
--#
-- source: insert.sql:585
insert into mcrparted4 values (30, 21, 20);
--#
-- source: insert.sql:588
select tableoid::regclass::text, * from mcrparted order by 1;
--#
-- source: insert.sql:591
drop table mcrparted;
--#
-- source: insert.sql:594
create table brtrigpartcon (a int, b text) partition by list (a);
--#
-- source: insert.sql:595
create table brtrigpartcon1 partition of brtrigpartcon for values in (1);
--#
-- source: insert.sql:596
create or replace function brtrigpartcon1trigf() returns trigger as $$begin new.a := 2; return new; end$$ language plpgsql;
--#
-- source: insert.sql:597
create trigger brtrigpartcon1trig before insert on brtrigpartcon1 for each row execute procedure brtrigpartcon1trigf();
--#
-- source: insert.sql:598
insert into brtrigpartcon values (1, 'hi there');
--#
-- source: insert.sql:599
insert into brtrigpartcon1 values (1, 'hi there');
--#
-- source: insert.sql:603
create table inserttest3 (f1 text default 'foo', f2 text default 'bar', f3 int);
--#
-- source: insert.sql:604
create role regress_coldesc_role;
--#
-- source: insert.sql:605
grant insert on inserttest3 to regress_coldesc_role;
--#
-- source: insert.sql:606
grant insert on brtrigpartcon to regress_coldesc_role;
--#
-- source: insert.sql:607
revoke select on brtrigpartcon from regress_coldesc_role;
--#
-- source: insert.sql:608
set role regress_coldesc_role;
--#
-- source: insert.sql:609
with result as (insert into brtrigpartcon values (1, 'hi there') returning 1)
  insert into inserttest3 (f3) select * from result;
--#
-- source: insert.sql:614
revoke all on inserttest3 from regress_coldesc_role;
--#
-- source: insert.sql:615
revoke all on brtrigpartcon from regress_coldesc_role;
--#
-- source: insert.sql:616
drop role regress_coldesc_role;
--#
-- source: insert.sql:617
drop table inserttest3;
--#
-- source: insert.sql:618
drop table brtrigpartcon;
--#
-- source: insert.sql:619
drop function brtrigpartcon1trigf();
--#
-- source: insert.sql:622
create table donothingbrtrig_test (a int, b text) partition by list (a);
--#
-- source: insert.sql:623
create table donothingbrtrig_test1 (b text, a int);
--#
-- source: insert.sql:624
create table donothingbrtrig_test2 (c text, b text, a int);
--#
-- source: insert.sql:625
alter table donothingbrtrig_test2 drop column c;
--#
-- source: insert.sql:626
create or replace function donothingbrtrig_func() returns trigger as $$begin raise notice 'b: %', new.b; return NULL; end$$ language plpgsql;
--#
-- source: insert.sql:627
create trigger donothingbrtrig1 before insert on donothingbrtrig_test1 for each row execute procedure donothingbrtrig_func();
--#
-- source: insert.sql:628
create trigger donothingbrtrig2 before insert on donothingbrtrig_test2 for each row execute procedure donothingbrtrig_func();
--#
-- source: insert.sql:629
alter table donothingbrtrig_test attach partition donothingbrtrig_test1 for values in (1);
--#
-- source: insert.sql:630
alter table donothingbrtrig_test attach partition donothingbrtrig_test2 for values in (2);
--#
-- source: insert.sql:631
insert into donothingbrtrig_test values (1, 'foo'), (2, 'bar');
--#
-- source: insert.sql:633
1	baz
2	qux
\.
select tableoid::regclass, * from donothingbrtrig_test;
--#
-- source: insert.sql:639
drop table donothingbrtrig_test;
--#
-- source: insert.sql:640
drop function donothingbrtrig_func();
--#
-- source: insert.sql:643
create table mcrparted (a text, b int) partition by range(a, b);
--#
-- source: insert.sql:644
create table mcrparted1_lt_b partition of mcrparted for values from (minvalue, minvalue) to ('b', minvalue);
--#
-- source: insert.sql:645
create table mcrparted2_b partition of mcrparted for values from ('b', minvalue) to ('c', minvalue);
--#
-- source: insert.sql:646
create table mcrparted3_c_to_common partition of mcrparted for values from ('c', minvalue) to ('common', minvalue);
--#
-- source: insert.sql:647
create table mcrparted4_common_lt_0 partition of mcrparted for values from ('common', minvalue) to ('common', 0);
--#
-- source: insert.sql:648
create table mcrparted5_common_0_to_10 partition of mcrparted for values from ('common', 0) to ('common', 10);
--#
-- source: insert.sql:649
create table mcrparted6_common_ge_10 partition of mcrparted for values from ('common', 10) to ('common', maxvalue);
--#
-- source: insert.sql:650
create table mcrparted7_gt_common_lt_d partition of mcrparted for values from ('common', maxvalue) to ('d', minvalue);
--#
-- source: insert.sql:651
create table mcrparted8_ge_d partition of mcrparted for values from ('d', minvalue) to (maxvalue, maxvalue);
--#
-- source: insert.sql:663
insert into mcrparted values ('aaa', 0), ('b', 0), ('bz', 10), ('c', -10),
    ('comm', -10), ('common', -10), ('common', 0), ('common', 10),
    ('commons', 0), ('d', -10), ('e', 0);
--#
-- source: insert.sql:666
select tableoid::regclass, * from mcrparted order by a, b;
--#
-- source: insert.sql:670
create table returningwrtest (a int) partition by list (a);
--#
-- source: insert.sql:671
create table returningwrtest1 partition of returningwrtest for values in (1);
--#
-- source: insert.sql:672
insert into returningwrtest values (1) returning returningwrtest;
--#
-- source: insert.sql:675
alter table returningwrtest add b text;
--#
-- source: insert.sql:676
create table returningwrtest2 (b text, c int, a int);
--#
-- source: insert.sql:677
alter table returningwrtest2 drop c;
--#
-- source: insert.sql:678
alter table returningwrtest attach partition returningwrtest2 for values in (2);
--#
-- source: insert.sql:679
insert into returningwrtest values (2, 'foo') returning returningwrtest;
--#
-- source: insert.sql:680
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
-- source: update.sql:41
UPDATE update_test SET a=v.i FROM (VALUES(100, 20)) AS v(i, j)
  WHERE update_test.b = v.j;
--#
-- source: update.sql:47
UPDATE update_test SET a = v.* FROM (VALUES(100, 20)) AS v(i, j)
  WHERE update_test.b = v.j;
--#
-- source: update.sql:54
INSERT INTO update_test SELECT a,b+1,c FROM update_test;
--#
-- source: update.sql:57
UPDATE update_test SET (c,b,a) = ('bugle', b+11, DEFAULT) WHERE c = 'foo';
--#
-- source: update.sql:59
UPDATE update_test SET (c,b) = ('car', a+b), a = a + 1 WHERE a = 10;
--#
-- source: update.sql:62
UPDATE update_test SET (c,b) = ('car', a+b), b = a + 1 WHERE a = 10;
--#
-- source: update.sql:65
UPDATE update_test
  SET (b,a) = (select a,b from update_test where b = 41 and c = 'car')
  WHERE a = 100 AND b = 20;
--#
-- source: update.sql:70
UPDATE update_test o
  SET (b,a) = (select a+1,b from update_test i
               where i.a=o.a and i.b=o.b and i.c is not distinct from o.c);
--#
-- source: update.sql:75
UPDATE update_test SET (b,a) = (select a+1,b from update_test);
--#
-- source: update.sql:77
UPDATE update_test SET (b,a) = (select a+1,b from update_test where a = 1000)
  WHERE a = 11;
--#
-- source: update.sql:81
UPDATE update_test SET (a,b) = ROW(v.*) FROM (VALUES(21, 100)) AS v(i, j)
  WHERE update_test.a = v.i;
--#
-- source: update.sql:84
UPDATE update_test SET (a,b) = (v.*) FROM (VALUES(21, 101)) AS v(i, j)
  WHERE update_test.a = v.i;
--#
-- source: update.sql:89
UPDATE update_test AS t SET b = update_test.b + 10 WHERE t.a = 10;
--#
-- source: update.sql:92
UPDATE update_test SET c = repeat('x', 10000) WHERE c = 'car';
--#
-- source: update.sql:93
SELECT a, b, char_length(c) FROM update_test;
--#
-- source: update.sql:96
EXPLAIN (VERBOSE, COSTS OFF)
UPDATE update_test t
  SET (a, b) = (SELECT b, a FROM update_test s WHERE s.a = t.a)
  WHERE CURRENT_USER = SESSION_USER;
--#
-- source: update.sql:100
UPDATE update_test t
  SET (a, b) = (SELECT b, a FROM update_test s WHERE s.a = t.a)
  WHERE CURRENT_USER = SESSION_USER;
--#
-- source: update.sql:107
INSERT INTO upsert_test VALUES(1, 'Boo'), (3, 'Zoo');
--#
-- source: update.sql:109
WITH aaa AS (SELECT 1 AS a, 'Foo' AS b) INSERT INTO upsert_test
  VALUES (1, 'Bar') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b, a FROM aaa) RETURNING *;
--#
-- source: update.sql:113
INSERT INTO upsert_test VALUES (1, 'Baz'), (3, 'Zaz') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Correlated', a from upsert_test i WHERE i.a = upsert_test.a)
  RETURNING *;
--#
-- source: update.sql:117
INSERT INTO upsert_test VALUES (1, 'Bat'), (3, 'Zot') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING *;
--#
-- source: update.sql:124
INSERT INTO upsert_test VALUES (2, 'Beeble') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING tableoid::regclass, xmin = pg_current_xact_id()::xid AS xmin_correct, xmax = 0 AS xmax_correct;
--#
-- source: update.sql:129
INSERT INTO upsert_test VALUES (2, 'Brox') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT b || ', Excluded', a from upsert_test i WHERE i.a = excluded.a)
  RETURNING tableoid::regclass, xmin = pg_current_xact_id()::xid AS xmin_correct, xmax = pg_current_xact_id()::xid AS xmax_correct;
--#
-- source: update.sql:133
DROP TABLE update_test;
--#
-- source: update.sql:134
DROP TABLE upsert_test;
--#
-- source: update.sql:138
CREATE TABLE upsert_test (
    a   INT PRIMARY KEY,
    b   TEXT
) PARTITION BY LIST (a);
--#
-- source: update.sql:143
CREATE TABLE upsert_test_1 PARTITION OF upsert_test FOR VALUES IN (1);
--#
-- source: update.sql:144
CREATE TABLE upsert_test_2 (b TEXT, a INT PRIMARY KEY);
--#
-- source: update.sql:145
ALTER TABLE upsert_test ATTACH PARTITION upsert_test_2 FOR VALUES IN (2);
--#
-- source: update.sql:147
INSERT INTO upsert_test VALUES(1, 'Boo'), (2, 'Zoo');
--#
-- source: update.sql:153
WITH aaa AS (SELECT 1 AS ctea, ' Foo' AS cteb) INSERT INTO upsert_test
  VALUES (1, 'Bar'), (2, 'Baz') ON CONFLICT(a)
  DO UPDATE SET (b, a) = (SELECT upsert_test.b||cteb, upsert_test.a FROM aaa) RETURNING *;
--#
-- source: update.sql:172
CREATE TABLE range_parted (
	a text,
	b bigint,
	c numeric,
	d int,
	e varchar
) PARTITION BY RANGE (a, b);
--#
-- source: update.sql:182
CREATE TABLE part_b_20_b_30 (e varchar, c numeric, a text, b bigint, d int);
--#
-- source: update.sql:183
ALTER TABLE range_parted ATTACH PARTITION part_b_20_b_30 FOR VALUES FROM ('b', 20) TO ('b', 30);
--#
-- source: update.sql:184
CREATE TABLE part_b_10_b_20 (e varchar, c numeric, a text, b bigint, d int) PARTITION BY RANGE (c);
--#
-- source: update.sql:185
CREATE TABLE part_b_1_b_10 PARTITION OF range_parted FOR VALUES FROM ('b', 1) TO ('b', 10);
--#
-- source: update.sql:186
ALTER TABLE range_parted ATTACH PARTITION part_b_10_b_20 FOR VALUES FROM ('b', 10) TO ('b', 20);
--#
-- source: update.sql:187
CREATE TABLE part_a_10_a_20 PARTITION OF range_parted FOR VALUES FROM ('a', 10) TO ('a', 20);
--#
-- source: update.sql:188
CREATE TABLE part_a_1_a_10 PARTITION OF range_parted FOR VALUES FROM ('a', 1) TO ('a', 10);
--#
-- source: update.sql:192
UPDATE part_b_10_b_20 set b = b - 6;
--#
-- source: update.sql:197
CREATE TABLE part_c_100_200 (e varchar, c numeric, a text, b bigint, d int) PARTITION BY range (abs(d));
--#
-- source: update.sql:198
ALTER TABLE part_c_100_200 DROP COLUMN e, DROP COLUMN c, DROP COLUMN a;
--#
-- source: update.sql:199
ALTER TABLE part_c_100_200 ADD COLUMN c numeric, ADD COLUMN e varchar, ADD COLUMN a text;
--#
-- source: update.sql:200
ALTER TABLE part_c_100_200 DROP COLUMN b;
--#
-- source: update.sql:201
ALTER TABLE part_c_100_200 ADD COLUMN b bigint;
--#
-- source: update.sql:202
CREATE TABLE part_d_1_15 PARTITION OF part_c_100_200 FOR VALUES FROM (1) TO (15);
--#
-- source: update.sql:203
CREATE TABLE part_d_15_20 PARTITION OF part_c_100_200 FOR VALUES FROM (15) TO (20);
